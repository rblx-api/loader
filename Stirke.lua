--[[
    ===================================================
    STRIKE BETA CODE MOTOR  |  v0.1.0-BETA
    DC:discord.gg/XaDYCb3BdM
    ===================================================
]]
do
    local okGenv, strikeEnv = pcall(function()
        return type(getgenv) == "function" and getgenv() or nil
    end)
    if not okGenv or type(strikeEnv) ~= "table" then
        strikeEnv = _G
    end
    if strikeEnv._StrikeSourceExecuted or _G._StrikeSourceExecuted or _G._StrikeGen ~= nil then
        warn("[Strike] El script ya fue ejecutado una vez. No se volvera a ejecutar.")
        return
    end
    strikeEnv._StrikeSourceExecuted = true
    _G._StrikeSourceExecuted = true
end
_G._StrikeRuntimeErrors = {}
local function strikeRunModule(name, callback)
    local ok, result = pcall(callback)
    if not ok then
        _G._StrikeRuntimeErrors[name] = tostring(result)
        warn("[Strike runtime] " .. tostring(name) .. " failed: " .. tostring(result))
    else
        _G._StrikeRuntimeErrors[name] = nil
    end
    return ok, result
end
local function tween(instance, duration, properties)
    local ok, result = pcall(function()
        return game:GetService("TweenService"):Create(instance, TweenInfo.new(duration), properties)
    end)
    if ok and result then
        result:Play()
        return result
    end
    return nil
end
local Players, RunService, UserInputService, TweenService, Lighting, HttpService, localPlayer, fn26, scale
local tbl17, strikeIsGamepadInput, strikeIsBindableInput, tbl18, tbl19, tbl20, tbl21, tbl22, tbl23, strikeSpd
local flag14, flag15, flag16, flag18, n31, v77, v78, v79
local v80, v81, v82, vezyEnableInfJump, vezyDisableInfJump, fn27, fn28, v83, v84, v85
local v86, v87, v88, v91, v92, v93
local fn31, color
do
	local fn32, flag19, strikeDeviceScale, fn33, baseNormal, baseCarry, laggerSpeed, fovValue
	do
		do
			local TextService
			do
				repeat
					task.wait()
				until game:IsLoaded()
				Players = game:GetService("Players")
				RunService = game:GetService("RunService")
				UserInputService = game:GetService("UserInputService")
				TweenService = game:GetService("TweenService")
				TextService = game:GetService("TextService")
				game:GetService("SoundService")
				Lighting = game:GetService("Lighting")
				HttpService = game:GetService("HttpService")
				localPlayer = Players.LocalPlayer
				_G._StrikeGen = (_G._StrikeGen or 0) + 1
				do
					local strikeGen = _G._StrikeGen
					fn26 = function()
						return _G._StrikeGen ~= strikeGen
					end
				end
			end
			for _, v94 in ipairs({
				"_StrikeCompatibilityRuntime",
				"_StrikeSpeedESPRuntime",
				"_StrikeVisualESPRuntime",
				"_StrikeAutoSpeedRuntime",
				"_StrikeAntiRagdollRuntime",
				"_StrikeAutoStealRuntime",
				"_StrikeAnimPackRuntime",
				"_StrikeBatAimbotRuntime",
				"_StrikeTPBatRuntime",
				"_StrikeDropRuntime",
				"_StrikeTPDownRuntime",
				"_StrikeGuardsRuntime",
				"_StrikeAutoPathRuntime",
				"_StrikeVisualRuntime",
				"_StrikeAutoSaveRuntime",
				"_StrikeAvatarESPRuntime",
				"_StrikeRagdollCDRuntime",
				"_StrikeCosmeticsRuntime",
				"_StrikeWeaponSkinsRuntime",
				"_StrikeSkinGalleryRuntime",
				"_StrikeAntiTpEspRuntime",
				"_StrikeLockEnemyRuntime",
				"_StrikeCountersRuntime",
			}) do
				local v95 = _G[v94]
				if type(v95) == "table" and type(v95.Destroy) == "function" then
					pcall(v95.Destroy)
				end
			end
			if _G._StrikeResetPanels then
				pcall(_G._StrikeResetPanels)
			end
			do
				local tbl24 = {}
				pcall(function()
					if type(gethui) == "function" then
						tbl24[#tbl24 + 1] = gethui()
					end
				end)
				pcall(function()
					tbl24[#tbl24 + 1] = game:GetService("CoreGui")
				end)
				pcall(function()
					tbl24[#tbl24 + 1] = localPlayer:FindFirstChild("PlayerGui")
				end)
				local tbl25 = {
					StrikeHubGUI = true,
					StrikeCustomIntro = true,
					StrikeAvatarESP = true,
					StrikePanel_duelLagger = true,
					StrikePanel_pingLagger = true,
					StrikePanel_speedBypass = true,
					StrikePanel_antiAnti = true,
					StrikeMobileButtons = true,
					StrikeWordmarkBanner = true,
					StrikeAvatarCatalog = true,
					StrikeSpatialMusicUI = true,
				}
				for _, v94 in ipairs(tbl24) do
					if v94 then
						for _, child in ipairs(v94:GetChildren()) do
							if tbl25[child.Name] or child.Name:sub(1, 11) == "StrikePanel" then
								pcall(function()
									child:Destroy()
								end)
							end
						end
					end
				end
			end
			pcall(function()
				local introBlur = Lighting:FindFirstChild("StrikeCustomIntroBlur")
				if introBlur then
					introBlur:Destroy()
				end
			end)
			if _G._StrikeIntroCleanup then
				pcall(_G._StrikeIntroCleanup)
			end
			if _G._StrikeStopIntroSong then
				pcall(_G._StrikeStopIntroSong)
			end
			_G._StrikeIntroCleanup = nil
			_G._StrikeIntroSound = nil
			_G._StrikeIntroSongToken = (_G._StrikeIntroSongToken or 0) + 1
			pcall(function()
				_G._StrikeMusicCtrl = nil
				local ss = game:GetService("SoundService")
				for _, ch in ipairs(ss:GetChildren()) do
					if ch:IsA("Sound") and (
						ch.Name == "StrikeCompactMusicSound"
						or ch.Name == "StrikeIntroMusic"
						or ch.Name == "StrikeIntroPreview"
						or ch:GetAttribute("StrikeIntroAudio") == true
					) then
						ch:Stop()
						ch:Destroy()
					end
				end
			end)
			_G._StrikeNormalizeIntroSong = function(val)
				if type(val) ~= "string" then
					if type(val) == "number" then
						val = "Song " .. tostring(math.floor(val))
					else
						return nil
					end
				end
				local trimmed = val:match("^%s*(.-)%s*$") or ""
				local lower = trimmed:lower()
				if lower == "" then
					return nil
				end
				if lower == "off" or lower == "none" then
					return "None"
				end
				local introNum = lower:match("^intro%s*(%d+)$")
				if introNum and tonumber(introNum) == 1 then
					return "Song 1"
				end
				if lower == "viper" then
					return "Song 1"
				end
				local num = lower:match("^song%s*(%d+)$") or lower:match("^(%d+)$")
				if num then
					local idx = tonumber(num)
					if idx and idx >= 1 and idx <= 12 then
						return "Song " .. tostring(idx)
					end
				end
				return nil
			end
			_G._StrikeIntroSong = _G._StrikeNormalizeIntroSong(_G._StrikeIntroSong) or "Song 1"
			pcall(function()
				if isfile and readfile and isfile("StrikeHub_Auto.json") then
					local data = HttpService:JSONDecode(readfile("StrikeHub_Auto.json"))
					if type(data) == "table" and type(data.globals) == "table" then
						if data.globals._StrikeIntroSong ~= nil then
							local norm = _G._StrikeNormalizeIntroSong(data.globals._StrikeIntroSong)
							if norm then
								_G._StrikeIntroSong = norm
							end
						end
						if type(data.globals._StrikeSkipIntro) == "boolean" then
							_G._StrikeSkipIntro = data.globals._StrikeSkipIntro
						end
					end
				end
			end)
			fn32 = function(arg, arg2, arg3)
				local ok, result = pcall(function()
					return TextService:GetTextSize(arg, arg2, arg3, Vector2.new(10000, 100)).X
				end)
				if ok and result and result > 0 then
					return math.ceil(result)
				end
				return math.ceil(#arg * arg2 * 0.5) + 2
			end
		end
		do
			local n32, n33
			do
				local currentCamera = workspace.CurrentCamera
				currentCamera = currentCamera and currentCamera.ViewportSize or Vector2.new(1280, 720)
				n32 = math.min(currentCamera.X, currentCamera.Y)
				n33 = math.max(currentCamera.X, currentCamera.Y)
			end
			flag19 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
			do
				local flag20 = flag19 and (n32 >= 700 or n33 >= 1100)
				strikeDeviceScale = 1
				if flag19 then
					strikeDeviceScale = flag20 and 0.7 or 0.8
				end
				_G._StrikeDeviceScale = strikeDeviceScale
				fn33 = function(arg, arg2)
					if flag19 and not flag20 then
						return arg2
					end
					return arg
				end
			end
		end
		do
			baseNormal = 60
			baseCarry = 29
			laggerSpeed = 50
			fovValue = 100
			scale = 0.85
			_G._BASE_NORMAL = baseNormal
			_G._BASE_CARRY = baseCarry
			tbl17 = {
				AutoBat = Enum.KeyCode.Unknown,
				BatBypass = Enum.KeyCode.Unknown,
				SpeedToggle = Enum.KeyCode.Unknown,
				LaggerToggle = Enum.KeyCode.Unknown,
				InfiniteJump = Enum.KeyCode.Unknown,
				UIToggle = Enum.KeyCode.Unknown,
				DropBrainrot = Enum.KeyCode.Unknown,
				TPDown = Enum.KeyCode.Unknown,
				TPBat = Enum.KeyCode.Unknown,
				AntiDie = Enum.KeyCode.Unknown,
				InstaReset = Enum.KeyCode.Unknown,
				LaggerSpeed = Enum.KeyCode.Unknown,
				DesyncSpeed = Enum.KeyCode.Unknown,
				NormalSpeed = Enum.KeyCode.Unknown,
				AutoLeft = Enum.KeyCode.Unknown,
				AutoRight = Enum.KeyCode.Unknown,
			}
			do
				local function fn34(arg)
					return ({
						AutoBat = "Aimbot",
						BatBypass = "Bat Bypass",
						SpeedToggle = "Carry Mode",
						LaggerToggle = "Lagger Mode",
						InfiniteJump = "Infinite Jump",
						UIToggle = "UI Toggle",
						DropBrainrot = "Drop Brainrot",
						TPDown = "TP Down",
						LaggerSpeed = "Lagger Speed",
						DesyncSpeed = "Custom Speed",
						NormalSpeed = "Normal Speed",
						TPBat = "TP Bat",
						AntiDie = "Anti Die",
						InstaReset = "Insta Reset",
						AutoLeft = "Auto Left",
						AutoRight = "Auto Right",
					})[arg] or arg
				end
				_G._AdaptKeybindConflict = function(arg, arg2)
					if not arg or arg == Enum.KeyCode.Unknown then
						return nil
					end
					for k, v94 in pairs(tbl17) do
						if k ~= arg2 and v94 == arg then
							return fn34(k)
						end
					end
					local adaptAPKeybinds = _G._AdaptAPKeybinds
					if type(adaptAPKeybinds) == "table" then
						for k, adaptAPKeybind in pairs(adaptAPKeybinds) do
							if k ~= arg2 and adaptAPKeybind == arg then
								return fn34(k)
							end
						end
					end
					if arg2 ~= "InstaReset" and _G._StrikeInstaResetKey == arg.Name then
						return fn34("InstaReset")
					end
					return nil
				end
			end
		end
		do
			local tbl24 = {
				[Enum.UserInputType.Gamepad1] = true,
				[Enum.UserInputType.Gamepad2] = true,
				[Enum.UserInputType.Gamepad3] = true,
				[Enum.UserInputType.Gamepad4] = true,
				[Enum.UserInputType.Gamepad5] = true,
				[Enum.UserInputType.Gamepad6] = true,
				[Enum.UserInputType.Gamepad7] = true,
				[Enum.UserInputType.Gamepad8] = true,
			}
			strikeIsGamepadInput = function(arg)
				return arg ~= nil and tbl24[arg.UserInputType] == true
			end
		end
		strikeIsBindableInput = function(arg)
			if arg == nil then
				return false
			end
			return arg.UserInputType == Enum.UserInputType.Keyboard or strikeIsGamepadInput(arg)
		end
		_G._StrikeIsGamepadInput = strikeIsGamepadInput
		_G._StrikeIsBindableInput = strikeIsBindableInput
		do
			local strikeGamepadLabels = {
				ButtonA = "A (X)",
				ButtonB = "B (O)",
				ButtonX = "X (SQ)",
				ButtonY = "Y (TRI)",
				ButtonL1 = "LB (L1)",
				ButtonR1 = "RB (R1)",
				ButtonL2 = "LT (L2)",
				ButtonR2 = "RT (R2)",
				ButtonL3 = "LS (L3)",
				ButtonR3 = "RS (R3)",
				ButtonStart = "Start",
				ButtonSelect = "Select",
				DPadLeft = "D-Left",
				DPadRight = "D-Right",
				DPadUp = "D-Up",
				DPadDown = "D-Down",
				ButtonCross = "X (A)",
				ButtonCircle = "O (B)",
				ButtonSquare = "SQ (X)",
				ButtonTriangle = "TRI (Y)",
				Thumbstick1 = "LS",
				Thumbstick2 = "RS",
			}
			_G._StrikeKeyName = function(arg)
				if typeof(arg) ~= "EnumItem" or arg == Enum.KeyCode.Unknown then
					return "None"
				end
				return strikeGamepadLabels[arg.Name] or arg.Name
			end
			_G._StrikeGamepadLabels = strikeGamepadLabels
		end
	end
	local flag20, flag21, fastestSteal, flag22, flag23, tpAutoEnabled, str9, fn34, v94
	local frame, v95, v96, v97
	do
		tbl18 = { AutoStealEnabled = false, StealRadius = 61, StealDuration = 1.3, TriggerRadius = 14, StealDelay = 0.25 }
		tbl19 = { STEAL_RADIUS = 61, STEAL_DURATION = 1.3, TRIGGER_RADIUS = 14 }
		tbl20 = {
			AntiRagdoll = false,
			AutoSteal = false,
			InfiniteJump = false,
			ShinyGraphics = false,
			Optimizer = false,
			Unwalk = false,
			RemoveAccessories = false,
		}
		tbl21 = {}
		tbl22 = { enabled = false, followMode = false }
		tbl23 = {}
		_G._StrikeKeyCaptureUntil = 0
		_G._StrikeBeginKeyCapture = function()
			_G._StrikeKeyCapture = true
			local v98 = 1
			_G._StrikeKeyCaptureUntil = tick() + v98
		end
		_G._StrikeEndKeyCapture = function()
			_G._StrikeKeyCapture = false
			_G._StrikeKeyCaptureUntil = tick() + 0.25
		end
		_G._StrikeKeyCaptureActive = function()
			local flag25 = _G._StrikeKeyCapture == true
			local flag26
			if flag25 then
				flag26 = flag25
			else
				flag26 = (tonumber(_G._StrikeKeyCaptureUntil) or 0) > tick()
			end
			return flag26
		end
		strikeSpd = { family = "normal", carry = false }
		_G._StrikeSpd = strikeSpd
		strikeSpd.Refresh = function()
		end
		strikeSpd.Method = function()
			return _G._StrikeSpeedMethod == "V2" and "V2" or "V1"
		end
		local strikeSpeedMethodKeys = {
			"NormalSpeed_Normal",
			"NormalSpeed_Carry",
			"LaggerSpeed_Normal",
			"LaggerSpeed_Carry",
			"DesyncSpeed_Normal",
			"DesyncSpeed_Carry",
		}
		local strikeSpeedDefaults = {
			NormalSpeed_Normal = 60,
			NormalSpeed_Carry = 29,
			LaggerSpeed_Normal = 50,
			LaggerSpeed_Carry = 25,
			DesyncSpeed_Normal = 65,
			DesyncSpeed_Carry = 33,
		}
		local function strikeEnsureSpeedByMethod()
			_G._StrikeSpeedByMethod = _G._StrikeSpeedByMethod or {}
			for _, m in ipairs({ "V1", "V2" }) do
				if type(_G._StrikeSpeedByMethod[m]) ~= "table" then
					_G._StrikeSpeedByMethod[m] = {}
				end
				for _, k in ipairs(strikeSpeedMethodKeys) do
					local savedVal = tonumber(_G[k .. "_" .. m])
					if savedVal ~= nil then
						_G._StrikeSpeedByMethod[m][k] = savedVal
					elseif tonumber(_G._StrikeSpeedByMethod[m][k]) == nil then
						_G._StrikeSpeedByMethod[m][k] = strikeSpeedDefaults[k]
					end
					_G[k .. "_" .. m] = _G._StrikeSpeedByMethod[m][k]
				end
			end
			return _G._StrikeSpeedByMethod
		end
		strikeSpd.SyncFromMethod = function(method)
			local m = (method == "V2") and "V2" or "V1"
			local store = strikeEnsureSpeedByMethod()
			local profile = store[m]
			for _, k in ipairs(strikeSpeedMethodKeys) do
				_G[k] = tonumber(profile[k]) or strikeSpeedDefaults[k]
			end
			if type(_G._StrikeRefreshSpeedInputs) == "function" then
				pcall(_G._StrikeRefreshSpeedInputs)
			end
		end
		strikeSpd.SetMethodValue = function(key, val)
			local m = strikeSpd.Method()
			local store = strikeEnsureSpeedByMethod()
			store[m][key] = val
			_G[key .. "_" .. m] = val
			_G[key] = val
		end
		strikeSpd.LoadSavedMethodTables = function()
			strikeEnsureSpeedByMethod()
			strikeSpd.SyncFromMethod(strikeSpd.Method())
		end
		strikeSpd.ResetMethodTables = function()
			_G._StrikeSpeedByMethod = { V1 = {}, V2 = {} }
			for _, m in ipairs({ "V1", "V2" }) do
				for _, k in ipairs(strikeSpeedMethodKeys) do
					_G._StrikeSpeedByMethod[m][k] = strikeSpeedDefaults[k]
					_G[k .. "_" .. m] = strikeSpeedDefaults[k]
				end
			end
			strikeSpd.SyncFromMethod(strikeSpd.Method())
		end
		strikeSpd.Values = function()
			if strikeSpd.family == "lagger" then
				return tonumber(_G.LaggerSpeed_Normal) or 50, tonumber(_G.LaggerSpeed_Carry) or 25
			end
			if strikeSpd.family == "custom" then
				return tonumber(_G.DesyncSpeed_Normal) or 65, tonumber(_G.DesyncSpeed_Carry) or 33
			end
			return tonumber(_G.NormalSpeed_Normal) or 60, tonumber(_G.NormalSpeed_Carry) or 29
		end
		strikeSpd.SetProfile = function(arg, arg2)
			if arg == "desync" then
				arg = "custom"
			end
			strikeSpd.family = (arg == "lagger" or arg == "custom") and arg or "normal"
			strikeSpd.carry = arg2 and true or false
			local character = localPlayer and localPlayer.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			character = character and character:FindFirstChild("HumanoidRootPart")
			if humanoid then
				humanoid.PlatformStand = false
				humanoid.AutoRotate = true
			end
			if character then
				character.AssemblyAngularVelocity = Vector3.zero
			end
			strikeSpd.Refresh()
			if _G.KRIXSaveNow then
				pcall(_G.KRIXSaveNow)
			end
		end
		strikeSpd.Carry = function()
			_G._StrikeCarryUserOverride = true
			if strikeSpd.Method() == "V2" then
				return strikeSpd.SetProfile(strikeSpd.family, not strikeSpd.carry)
			end
			if strikeSpd.family ~= "normal" then
				return strikeSpd.SetProfile("normal", true)
			end
			return strikeSpd.SetProfile("normal", not strikeSpd.carry)
		end
		strikeSpd.Family = function(arg)
			_G._StrikeCarryUserOverride = true
			if strikeSpd.Method() == "V2" then
				if strikeSpd.family == arg then
					return strikeSpd.SetProfile("normal", false)
				end
				return strikeSpd.SetProfile(arg, false)
			end
			if strikeSpd.family ~= arg then
				return strikeSpd.SetProfile(arg, strikeSpd.carry)
			end
			return strikeSpd.SetProfile(arg, not strikeSpd.carry)
		end
		strikeSpd.Lagger = function()
			return strikeSpd.Family("lagger")
		end
		strikeSpd.Custom = function()
			return strikeSpd.Family("custom")
		end
		strikeSpd.Normal = function()
			_G._StrikeCarryUserOverride = true
			if strikeSpd.Method() == "V2" then
				return strikeSpd.SetProfile(strikeSpd.family, not strikeSpd.carry)
			end
			if strikeSpd.family ~= "normal" then
				return strikeSpd.SetProfile("normal", strikeSpd.carry)
			end
			return strikeSpd.SetProfile("normal", not strikeSpd.carry)
		end
		strikeSpd.Button = function(arg, arg2)
			_G._StrikeCarryUserOverride = true
			if arg == "desync" then
				arg = "custom"
			end
			arg2 = arg2 and true or false
			local flag25 = strikeSpd.family == arg and strikeSpd.carry == arg2
			if flag25 then
				flag25 = not (arg == "normal" and not arg2)
			end
			if flag25 then
				return strikeSpd.SetProfile("normal", false)
			end
			return strikeSpd.SetProfile(arg, arg2)
		end
		_G._StrikeSetSpeedProfile = strikeSpd.SetProfile
		_G._StrikeToggleCarry = strikeSpd.Carry
		_G._StrikeToggleLagger = strikeSpd.Lagger
		_G._StrikeToggleCustom = strikeSpd.Custom
		_G._StrikeToggleDesync = strikeSpd.Custom
		_G._StrikeToggleNormal = strikeSpd.Normal
		_G._StrikeSpeedButton = strikeSpd.Button
		flag14 = false
		flag15 = true
		flag20 = false
		flag16 = false
		flag21 = false
		flag18 = false
		fastestSteal = false
		flag22 = false
		flag23 = false
		_G._StrikeGetSpeed = function()
			local strikeGetAimbotSpeed = _G._StrikeGetAimbotSpeed and _G._StrikeGetAimbotSpeed()
			if strikeGetAimbotSpeed then
				return strikeGetAimbotSpeed
			end
			local v98, v99 = strikeSpd.Values()
			return strikeSpd.carry and v99 or v98
		end
		_G._StrikeAutoPathActive = function()
			return false
		end
		tpAutoEnabled = false
		str9 = "Manuel"
		n31 = 0.1
		fn34 = nil
		v77 = nil
		v94 = nil
		frame = nil
		v95 = nil
		v96 = nil
		v78 = nil
		do
			local function vezyStartBatAimbot()
			end
			v79 = vezyStartBatAimbot
			v80 = vezyStartBatAimbot
			v81 = vezyStartBatAimbot
			v82 = vezyStartBatAimbot
			vezyEnableInfJump = vezyStartBatAimbot
			vezyDisableInfJump = vezyStartBatAimbot
			fn27 = vezyStartBatAimbot
			fn28 = vezyStartBatAimbot
			v83 = vezyStartBatAimbot
			v84 = vezyStartBatAimbot
			v85 = vezyStartBatAimbot
			v86 = vezyStartBatAimbot
			v87 = vezyStartBatAimbot
			v88 = vezyStartBatAimbot
			v91 = vezyStartBatAimbot
			v97 = vezyStartBatAimbot
			v92 = vezyStartBatAimbot
			v93 = vezyStartBatAimbot
			_G.VezyStartBatAimbot = vezyStartBatAimbot
			_G.VezyStopBatAimbot = vezyStartBatAimbot
			_G.VezyStartBatAimbotDispatch = vezyStartBatAimbot
			_G.VezyEnableInfJump = vezyStartBatAimbot
			_G.VezyDisableInfJump = vezyStartBatAimbot
			_G.VezyEnableFOV = vezyStartBatAimbot
			_G.VezyDisableFOV = vezyStartBatAimbot
			_G.VezyEnableCustomFont = vezyStartBatAimbot
			_G.VezyDisableCustomFont = vezyStartBatAimbot
			_G.VezyApplyCustomSky = vezyStartBatAimbot
			_G._StrikeEnableStretchRez = vezyStartBatAimbot
			_G._StrikeDisableStretchRez = vezyStartBatAimbot
			_G._StrikeApplyDesync = vezyStartBatAimbot
			_G._StrikeRunTPDown = vezyStartBatAimbot
			_G.StrikeEmergencyUnlock = vezyStartBatAimbot
			_G.VezySetupRagdollTimer = vezyStartBatAimbot
			_G._VezyBatAimbotSpeed = 60
			_G._VezyBatAimbotSpeedLagger = 40
			_G._VezyBatAimbotMode = "V1"
			if _G._StrikeAntiDie == nil then
				_G._StrikeAntiDie = true
			end
			_G._VezyBatAimbotOn = false
			if _G._VezyAutoSwingEnabled == nil then
				_G._VezyAutoSwingEnabled = true
			end
			_G._StrikeBatBypassOn = false
			_G._StrikeBatBypassMode = _G._StrikeBatBypassMode or "V1"
			_G._StrikeBatBypassSpeed = tonumber(_G._StrikeBatBypassSpeed) or 60
			_G._StrikeBatBypassHitDist = tonumber(_G._StrikeBatBypassHitDist) or 13
			_G._VezyCustomFOV = 70
			_G._StrikeStretchAmount = 0
			_G._VezyStretchFOV = 120
			_G._VezyCustomSkyMode = "None"
			_G._VezyJumpMode = "Hold"
			_G._VezyRotateLockRange = 50
			_G._StrikeDropType = "Jump Drop"
			_G._StrikeRagdollMode = "V2"
			_G._StrikeAutoStealMode = "V1"
			_G._StrikeChupaStealRadius = tonumber(_G._StrikeChupaStealRadius) or 61
			_G._StrikeChupaTriggerRadius = tonumber(_G._StrikeChupaTriggerRadius) or 14
			_G._StrikeSpeedMethod = _G._StrikeSpeedMethod == "V2" and "V2" or "V1"
			_G._StrikeMirrorTPDown = true
			_G._StrikeAutoTPDownEnabled = false
			_G._StrikeAutoTPDownHeightTrigger = 20
			_G._StrikeSwordSkin = "Off"
			_G._StrikeMobileBtnScale = math.clamp(tonumber(_G._StrikeMobileBtnScale) or 1, 0.7, 2)
			_G._StrikeInstaResetKey = nil
			_G.NormalSpeed_Normal = 60
			_G.NormalSpeed_Carry = 29
			_G.LaggerSpeed_Normal = 50
			_G.LaggerSpeed_Carry = 25
			_G.DesyncSpeed_Normal = 65
			_G.DesyncSpeed_Carry = 33
			strikeSpd.ResetMethodTables()
			_G.NormalSpeedActive = false
			_G.LaggerSpeedActive = false
			_G.DesyncSpeedActive = false
			fn31 = function()
			end
			_G.KRIXSaveNow = vezyStartBatAimbot
			_G.KRIXSaveNowInstant = vezyStartBatAimbot
			_G.VezyResetAllToDefaults = vezyStartBatAimbot
			_G.VezySaveUserConfigs = vezyStartBatAimbot
			_G.VezyLoadUserConfigs = vezyStartBatAimbot
		end
	end
	color = Color3.fromRGB(135, 135, 235)
	do
		local function fn35()
			local color2, color3, color4, color5, color6, color7, screenGui, frame2, frame3
			do
				local color8 = Color3.fromRGB(10, 10, 12)
				color2 = Color3.fromRGB(15, 15, 19)
				color3 = Color3.fromRGB(14, 14, 17)
				color4 = Color3.fromRGB(24, 24, 30)
				color = Color3.fromRGB(235, 236, 240)
				color5 = Color3.fromRGB(54, 56, 64)
				color6 = Color3.fromRGB(255, 255, 255)
				color7 = Color3.fromRGB(160, 163, 172)
				local function strikeMountOnTop(arg, displayOrder)
					arg.ResetOnSpawn = false
					arg.DisplayOrder = displayOrder or 1000000
					arg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
					pcall(function()
						arg.OnTopOfCoreBlur = true
					end)
					pcall(function()
						if type(gethui) == "function" then
							arg.Parent = gethui()
						end
					end)
					if not arg.Parent then
						pcall(function()
							arg.Parent = game:GetService("CoreGui")
						end)
					end
					if not arg.Parent then
						arg.Parent = localPlayer:WaitForChild("PlayerGui")
					end
					return arg
				end
				_G._StrikeMountOnTop = strikeMountOnTop
				screenGui = Instance.new("ScreenGui")
				screenGui.Name = "StrikeHubGUI"
				strikeMountOnTop(screenGui, 1000000)
				frame2 = Instance.new("Frame", screenGui)
				frame2.Name = "Outer"
				frame2.Size = UDim2.new(0, 320, 0, 470)
				frame2.Position = UDim2.new(0, 20, 0, 110)
				frame2.BackgroundTransparency = 1
				frame2.BorderSizePixel = 0
				frame2.Active = true
				frame2.ClipsDescendants = false
				frame2.Visible = false
				_G.StrikeOuterRef = frame2
				frame3 = Instance.new("Frame", frame2)
				frame3.Name = "Inner"
				frame3.Size = UDim2.new(1, 0, 1, 0)
				frame3.AnchorPoint = Vector2.new(0.5, 0.5)
				frame3.Position = UDim2.new(0.5, 0, 0.5, 0)
				frame3.BackgroundColor3 = color8
			end
			frame3.BackgroundTransparency = 1
			frame3.BorderSizePixel = 0
			frame3.ClipsDescendants = true
			frame3.ZIndex = 1
			Instance.new("UICorner", frame3).CornerRadius = UDim.new(0, 22)
			local innerBorder = Instance.new("UIStroke", frame3)
			innerBorder.Color = Color3.fromRGB(34, 34, 40)
			innerBorder.Thickness = 1
			innerBorder.Transparency = 0.25
			local flag25, textButton, strikeSetHubVisible
			do
				local uiScale = Instance.new("UIScale", frame3)
				uiScale.Name = "PanelPop"
				uiScale.Scale = 1
				local n32 = 0
				flag25 = false
				textButton = nil
				strikeSetHubVisible = function(arg)
					n32 += 1
					local v98 = n32
					arg = arg and true or false
					flag25 = arg
					if textButton and textButton.Parent then
						textButton.TextColor3 = _G._StrikeAccent or color
						textButton.Visible = not arg
					end
					if arg then
						frame2.Visible = true
						uiScale.Scale = 0.92
						TweenService:Create(uiScale, TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
					else
						TweenService:Create(uiScale, TweenInfo.new(0.13, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.92 }):Play()
						task.delay(0.13, function()
							if v98 == n32 then
								frame2.Visible = false
							end
						end)
					end
				end
			end
			_G._StrikeSetHubVisible = strikeSetHubVisible
			_G._StrikeHubShown = function()
				return flag25
			end
			_G._VezyBgOpacity = _G._VezyBgOpacity or 1
			_G._VezyBtnOpacity = _G._VezyBtnOpacity or 0.5
			_G._VezyBgImageId = _G._VezyBgImageId or ""
			do
				local frame4 = Instance.new("Frame", frame3)
				frame4.Name = "BgGradient"
				frame4.Size = UDim2.new(1, 0, 1, 0)
				frame4.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
				frame4.BorderSizePixel = 0
				frame4.ZIndex = 0
				Instance.new("UICorner", frame4).CornerRadius = UDim.new(0, 22)
				local uiGradient = Instance.new("UIGradient", frame4)
				uiGradient.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.fromRGB(11, 11, 14)),
					ColorSequenceKeypoint.new(0.5, Color3.fromRGB(10, 10, 12)),
					ColorSequenceKeypoint.new(1, Color3.fromRGB(13, 13, 16)),
				})
				uiGradient.Rotation = 135
			end
			local imageLabel = Instance.new("ImageLabel", frame3)
			imageLabel.Name = "BackgroundImage"
			imageLabel.Size = UDim2.new(1, 0, 1, 0)
			imageLabel.Position = UDim2.new(0, 0, 0, 0)
			imageLabel.BackgroundColor3 = Color3.fromRGB(14, 10, 18)
			imageLabel.BackgroundTransparency = 1
			imageLabel.Image = ""
			imageLabel.ImageColor3 = Color3.fromRGB(255, 255, 255)
			imageLabel.ScaleType = Enum.ScaleType.Stretch
			imageLabel.ImageTransparency = 1 - _G._VezyBgOpacity
			imageLabel.Visible = false
			imageLabel.ZIndex = 2
			Instance.new("UICorner", imageLabel).CornerRadius = UDim.new(0, 24)
			_G._VezyBgImageRef = imageLabel
			_G._StrikeBgTextureCache = _G._StrikeBgTextureCache or {}
			_G._StrikeBgTexturePending = _G._StrikeBgTexturePending or {}
			_G._StrikeApplyBgFocusRect = function(imgObj, bgId, isSquareThumb)
				if typeof(imgObj) ~= "Instance" or not (imgObj:IsA("ImageLabel") or imgObj:IsA("ImageButton")) then
					return
				end
				local cleanId = tostring(bgId or ""):match("(%d+)") or ""
				local isPortraitMain = (not isSquareThumb) and (imgObj == _G._VezyBgImageRef)
				imgObj.ImageRectOffset = Vector2.new(0, 0)
				imgObj.ImageRectSize = Vector2.new(0, 0)
				if cleanId == "85695271150518" then
					imgObj.ScaleType = Enum.ScaleType.Crop
				elseif isPortraitMain then
					imgObj.ScaleType = Enum.ScaleType.Stretch
				end
				if cleanId == "" then
					pcall(function() imgObj:SetAttribute("StrikeBgAssetId", "") end)
					return
				end
				pcall(function() imgObj:SetAttribute("StrikeBgAssetId", cleanId) end)
				local cachedTex = _G._StrikeBgTextureCache[cleanId]
				if type(cachedTex) == "string" and cachedTex ~= "" then
					if imgObj.Image ~= cachedTex then
						imgObj.Image = cachedTex
					end
					return
				elseif cachedTex == false then
					return
				end
				local pending = _G._StrikeBgTexturePending[cleanId]
				if pending then
					pending[#pending + 1] = imgObj
					return
				end
				_G._StrikeBgTexturePending[cleanId] = { imgObj }
				task.spawn(function()
					local resolvedTex = nil
					local ok, objs = pcall(function()
						return game:GetObjects("rbxassetid://" .. cleanId)
					end)
					if ok and type(objs) == "table" then
						for _, obj in ipairs(objs) do
							if (obj:IsA("Decal") or obj:IsA("Texture")) and obj.Texture ~= "" then
								resolvedTex = obj.Texture
							elseif (obj:IsA("ImageLabel") or obj:IsA("ImageButton")) and obj.Image ~= "" then
								resolvedTex = obj.Image
							end
							pcall(function() obj:Destroy() end)
							if resolvedTex then break end
						end
					end
					if not resolvedTex then
						local ok2, model = pcall(function()
							return game:GetService("InsertService"):LoadAsset(tonumber(cleanId))
						end)
						if ok2 and model then
							for _, desc in ipairs(model:GetDescendants()) do
								if (desc:IsA("Decal") or desc:IsA("Texture")) and desc.Texture ~= "" then
									resolvedTex = desc.Texture
									break
								end
							end
							pcall(function() model:Destroy() end)
						end
					end
					local waiters = _G._StrikeBgTexturePending[cleanId]
					_G._StrikeBgTexturePending[cleanId] = nil
					if resolvedTex and resolvedTex ~= "" then
						_G._StrikeBgTextureCache[cleanId] = resolvedTex
						if type(waiters) == "table" then
							for _, targetImg in ipairs(waiters) do
								if typeof(targetImg) == "Instance" and targetImg.Parent then
									local okAttr, currentAttr = pcall(function()
										return targetImg:GetAttribute("StrikeBgAssetId")
									end)
									if (not okAttr) or currentAttr == cleanId then
										targetImg.Image = resolvedTex
									end
								end
							end
						end
					else
						_G._StrikeBgTextureCache[cleanId] = false
					end
				end)
			end
			_G.VezySetBgOpacity = function(arg)
				local vezyBgOpacity = math.clamp(arg, 0, 1)
				_G._VezyBgOpacity = vezyBgOpacity
				if _G._VezyBgImageRef then
					_G._VezyBgImageRef.ImageTransparency = 1 - vezyBgOpacity
				end
				if type(_G._StrikeRefreshPanelBackgrounds) == "function" then
					pcall(_G._StrikeRefreshPanelBackgrounds)
				end
			end
			_G.VezySetBgImage = function(arg)
				if not _G._VezyBgImageRef then
					warn("[EUGENE] No _VezyBgImageRef")
					return
				end
				if arg == nil or arg == "" then
					_G._VezyBgImageRef.Visible = false
					_G._VezyBgImageRef.Image = ""
					_G._VezyBgImageId = ""
					if type(_G._StrikeApplyBgFocusRect) == "function" then
						pcall(_G._StrikeApplyBgFocusRect, _G._VezyBgImageRef, "", false)
					end
					if type(_G._StrikeRefreshPanelBackgrounds) == "function" then
						pcall(_G._StrikeRefreshPanelBackgrounds)
					end
					if type(_G._StrikeSyncAccentToBg) == "function" then
						pcall(_G._StrikeSyncAccentToBg)
					end
					print("[EUGENE] BG image cleared")
					return
				end
				local vezyBgImageId = tostring(arg):gsub("rbxassetid://", ""):gsub("rbxasset://", ""):gsub("%s+", "")
				if vezyBgImageId == "" or not tonumber(vezyBgImageId) then
					_G._VezyBgImageRef.Visible = false
					warn("[EUGENE] Bad BG ID: " .. tostring(arg))
					return
				end
				_G._VezyBgImageId = vezyBgImageId
				_G._VezyBgImageRef.Image = "rbxthumb://type=Asset&id=" .. vezyBgImageId .. "&w=420&h=420"
				if type(_G._StrikeApplyBgFocusRect) == "function" then
					pcall(_G._StrikeApplyBgFocusRect, _G._VezyBgImageRef, vezyBgImageId, false)
				end
				_G._VezyBgImageRef.Visible = true
				_G._VezyBgImageRef.ImageTransparency = 1 - math.clamp(tonumber(_G._VezyBgOpacity) or 1, 0, 1)
				if type(_G._StrikeRefreshPanelBackgrounds) == "function" then
					pcall(_G._StrikeRefreshPanelBackgrounds)
				end
				if type(_G._StrikeSyncAccentToBg) == "function" then
					pcall(_G._StrikeSyncAccentToBg)
				end
				print("[Strike] BG image set: " .. vezyBgImageId)
			end
			do
				local tbl24 = {}
				local tbl25 = {
					BackgroundImage = true,
					BgBacking = true,
					BgTint = true,
					BgGradient = true,
					SliderKnob = true,
					SkySwatch = true,
					SkyOffBtn = true,
					StrikeResetActionBtn = true,
					StrikeSpeedSpine = true,
					StrikeSpeedChip = true,
					StrikeSpeedChipBar = true,
				}
				local tbl26 = {}
				_G._VezyBtnColor = _G._VezyBtnColor or Color3.fromRGB(20, 20, 26)
				_G.VezySetBtnOpacity = function(arg)
					local vezyBtnOpacity = math.clamp(arg or 1, 0, 1)
					_G._VezyBtnOpacity = vezyBtnOpacity
					if not frame3 then
						return
					end
					for _, descendant in ipairs(frame3:GetDescendants()) do
						local flag26 = not tbl25[descendant.Name]
						if flag26 then
							flag26 = descendant:IsA("Frame") or descendant:IsA("TextButton") or descendant:IsA("ImageButton")
						end
						if flag26 then
							if tbl24[descendant] == nil then
								tbl24[descendant] = descendant.BackgroundTransparency
							end
							local v98 = tbl24[descendant]
							if v98 < 0.95 then
								descendant.BackgroundTransparency = v98 + (1 - v98) * (1 - vezyBtnOpacity)
							end
						end
					end
				end
				_G.VezySetBtnColor = function(vezyBtnColor)
					_G._VezyBtnColor = vezyBtnColor
					if not frame3 then
						return
					end
					for _, descendant in ipairs(frame3:GetDescendants()) do
						if not tbl25[descendant.Name] and descendant:IsA("Frame") and not descendant:IsA("ScrollingFrame") and descendant.Parent ~= frame3 then
							if tbl26[descendant] == nil then
								tbl26[descendant] = descendant.BackgroundColor3
							end
							local v98 = tbl26[descendant]
							if (v98.R + v98.G + v98.B) / 3 < 0.25 then
								descendant.BackgroundColor3 = vezyBtnColor
							end
						end
					end
				end
			end
			do
				local flag26 = false
				local position = nil
				local position2 = nil
				frame2.InputBegan:Connect(function(input)
					if _G._StrikeUILocked then
						flag26 = false
						return
					end
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						flag26 = true
						position = input.Position
						position2 = frame2.Position
						input.Changed:Connect(function()
							if input.UserInputState == Enum.UserInputState.End then
								flag26 = false
							end
						end)
					end
				end)
				UserInputService.InputChanged:Connect(function(input)
					if _G._StrikeUILocked then
						flag26 = false
						return
					end
					if flag26 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
						local n32 = input.Position - position
						frame2.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n32.X, position2.Y.Scale, position2.Y.Offset + n32.Y)
					end
				end)
			end
			local v98
			v98 = fn33(62, 54)
			local tbl24, instance
			do
				local frame4 = Instance.new("Frame", frame3)
				frame4.Size = UDim2.new(1, 0, 0, v98)
				frame4.Position = UDim2.new(0, 0, 0, 0)
				frame4.BackgroundTransparency = 1
				frame4.BorderSizePixel = 0
				frame4.ZIndex = 5
				local instance2 = Instance.new("Frame", frame3)
				instance2.Name = "HeaderSeparator"
				instance2.Visible = false
				instance2.Size = UDim2.new(1, -28, 0, 1)
				instance2.Position = UDim2.new(0, 14, 0, v98)
				instance2.BackgroundTransparency = 1
				local headerTitle = Instance.new("ImageLabel", frame4)
				headerTitle.Name = "StrikeTitle"
				headerTitle.AnchorPoint = Vector2.new(0.5, 0.5)
				headerTitle.Size = UDim2.new(1, -86, 0, fn33(58, 50))
				headerTitle.Position = UDim2.new(0.5, -4, 0.5, 0)
				headerTitle.BackgroundTransparency = 1
				headerTitle.BorderSizePixel = 0
				headerTitle.Image = "rbxassetid://110597760764632"
				headerTitle.ImageColor3 = typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent or color or Color3.fromRGB(255, 255, 255)
				headerTitle.ScaleType = Enum.ScaleType.Fit
				headerTitle.ZIndex = 7
				tbl24 = { headerTitle }
				instance = Instance.new("TextButton", frame4)
				instance.Size = UDim2.new(0, 28, 0, 28)
				instance.Position = UDim2.new(1, -40, 0.5, -14)
				instance.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
				instance.BorderSizePixel = 0
				instance.AutoButtonColor = false
				instance.Text = "-"
				instance.TextColor3 = Color3.fromRGB(240, 240, 245)
				instance.Font = Enum.Font.GothamBlack
				instance.TextSize = 18
				instance.ZIndex = 6
				Instance.new("UICorner", instance).CornerRadius = UDim.new(0, 10)
				local closeStroke = Instance.new("UIStroke", instance)
				closeStroke.Color = Color3.fromRGB(40, 40, 48)
				closeStroke.Thickness = 1
				local instance4 = Instance.new("TextButton", frame4)
				instance4.Name = "HdrLock"
				instance4.Visible = false
				instance4.Size = UDim2.new(0, 28, 0, 28)
				instance4.Position = UDim2.new(1, -80, 0.5, -14)
				instance4.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
				instance4.BorderSizePixel = 0
				instance4.AutoButtonColor = false
				instance4.Text = ""
				instance4.ZIndex = 6
				_G._StrikeRefreshHdrLockIcon = function()
					if instance4 and instance4.Parent then
						instance4.Text = _G._StrikeUILocked == true and utf8.char(128274) or utf8.char(128275)
					end
				end
				_G._StrikeRefreshHdrLockIcon()
				local frame5 = Instance.new("Frame", frame4)
				frame5.Size = UDim2.new(0, 0, 0, 0)
				frame5.BackgroundTransparency = 1
				frame5.BorderSizePixel = 0
				frame5.ZIndex = 6
			end
			local createFrame, fn36, fn37, fn38, fn39, fn40, adaptMakeDropdown, fn41, fn42, v99
			local fn43, tbl25, v100, fn44, createFrame2, fn45, fn46, fn47, Steal, Movement
			local v101, Visual, Settings, v102, v103, v104, v105, v106, v107, v108
			local v109, v110
			local strikeAccentToggles = {}
			_G._StrikeAccentToggles = strikeAccentToggles
			local strikeAccentDropdowns = {}
			_G._StrikeAccentDropdowns = strikeAccentDropdowns
			local function strikeIsNeutralWhite(acc)
				if typeof(acc) ~= "Color3" then
					return true
				end
				local maxC = math.max(acc.R, acc.G, acc.B)
				local minC = math.min(acc.R, acc.G, acc.B)
				local lum = (acc.R + acc.G + acc.B) / 3
				return lum > 0.85 and (maxC - minC) < 0.08
			end
			local function strikeGetToggleColors(acc)
				local c = typeof(acc) == "Color3" and acc or (typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent) or color
				if typeof(c) ~= "Color3" or strikeIsNeutralWhite(c) then
					return Color3.fromRGB(154, 158, 168), Color3.fromRGB(178, 182, 192)
				end
				return c:Lerp(Color3.fromRGB(16, 16, 22), 0.16), c:Lerp(Color3.fromRGB(255, 255, 255), 0.28)
			end
			do
				local scrollingFrame = Instance.new("ScrollingFrame", frame3)
				scrollingFrame.Name = "BottomTabBar"
				scrollingFrame.Visible = true
				scrollingFrame.Size = UDim2.new(1, -12, 0, 34)
				scrollingFrame.Position = UDim2.new(0, 6, 1, -37)
				scrollingFrame.BackgroundTransparency = 1
				scrollingFrame.BorderSizePixel = 0
				scrollingFrame.ZIndex = 6
				scrollingFrame.ScrollBarThickness = 0
				scrollingFrame.ScrollingDirection = Enum.ScrollingDirection.X
				scrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.X
				scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
				scrollingFrame.ClipsDescendants = true
				scrollingFrame.ElasticBehavior = Enum.ElasticBehavior.Never
				local frame4 = Instance.new("Frame", frame3)
				frame4.Name = "BottomDivider"
				frame4.Visible = true
				frame4.Size = UDim2.new(1, -24, 0, 1)
				frame4.Position = UDim2.new(0, 12, 1, -40)
				frame4.BackgroundColor3 = Color3.fromRGB(232, 232, 238)
				frame4.BackgroundTransparency = 0.12
				frame4.BorderSizePixel = 0
				frame4.ZIndex = 6
				pcall(function()
					frame4:SetAttribute("StrikeAccentDivider", true)
				end)
				local frame5 = Instance.new("Frame", frame3)
				frame5.Size = UDim2.new(0, 0, 0, 0)
				frame5.BackgroundTransparency = 1
				frame5.Visible = false
				local tbl27 = {}
				local tbl28 = {}
				local str10 = "Speed"
				local uiListLayout = Instance.new("UIListLayout", scrollingFrame)
				uiListLayout.FillDirection = Enum.FillDirection.Horizontal
				uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
				uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
				uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
				uiListLayout.Padding = UDim.new(0, 4)
				local uiPadding = Instance.new("UIPadding", scrollingFrame)
				uiPadding.PaddingLeft = UDim.new(0, 2)
				uiPadding.PaddingRight = UDim.new(0, 2)
				uiPadding.PaddingTop = UDim.new(0, 2)
				uiPadding.PaddingBottom = UDim.new(0, 2)
				local function fn48(text, layoutOrder)
					local tabFontSize = fn33(10, 9)
					local pillWidth = math.max(fn33(54, 46), fn32(text, tabFontSize, Enum.Font.GothamBold) + fn33(12, 10))
					local instance2 = Instance.new("TextButton", scrollingFrame)
					instance2.Size = UDim2.new(0, pillWidth, 0, 26)
					instance2.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
					instance2.BackgroundTransparency = 0
					instance2.BorderSizePixel = 0
					instance2.Text = ""
					instance2.AutoButtonColor = false
					instance2.LayoutOrder = layoutOrder
					instance2.ZIndex = 7
					Instance.new("UICorner", instance2).CornerRadius = UDim.new(0, 8)
					local tabStroke = Instance.new("UIStroke", instance2)
					tabStroke.Name = "TabStroke"
					tabStroke.Color = Color3.fromRGB(36, 36, 44)
					tabStroke.Thickness = 1
					tabStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					local instance3 = Instance.new("TextLabel", instance2)
					instance3.Size = UDim2.new(1, -4, 1, 0)
					instance3.Position = UDim2.new(0, 2, 0, 0)
					instance3.BackgroundTransparency = 1
					instance3.Text = text
					instance3.TextColor3 = Color3.fromRGB(172, 175, 184)
					instance3.Font = Enum.Font.GothamBold
					instance3.TextSize = tabFontSize
					instance3.TextXAlignment = Enum.TextXAlignment.Center
					instance3.TextTruncate = Enum.TextTruncate.AtEnd
					instance3.ZIndex = 8
					instance3.Name = "Label"
					local frame6 = Instance.new("Frame", instance2)
					frame6.Size = UDim2.new(0, 0, 0, 0)
					frame6.Visible = false
					frame6.BackgroundTransparency = 1
					frame6.BorderSizePixel = 0
					frame6.Name = "Underline"
					instance2.MouseEnter:Connect(function()
						if str10 ~= text then
							TweenService:Create(instance2, TweenInfo.new(0.12), { BackgroundColor3 = Color3.fromRGB(22, 22, 27) }):Play()
							TweenService:Create(instance3, TweenInfo.new(0.12), { TextColor3 = Color3.fromRGB(235, 236, 240) }):Play()
						end
					end)
					instance2.MouseLeave:Connect(function()
						if str10 ~= text then
							TweenService:Create(instance2, TweenInfo.new(0.12), { BackgroundColor3 = Color3.fromRGB(16, 16, 20) }):Play()
							TweenService:Create(instance3, TweenInfo.new(0.12), { TextColor3 = Color3.fromRGB(172, 175, 184) }):Play()
						end
					end)
					tbl27[text] = instance2
					return instance2
				end
				local function strikeGetTabStyle(isSel)
					if not isSel then
						return Color3.fromRGB(16, 16, 20), Color3.fromRGB(36, 36, 44), Color3.fromRGB(172, 175, 184)
					end
					local acc = typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent or color
					if typeof(acc) == "Color3" then
						local maxC = math.max(acc.R, acc.G, acc.B)
						local minC = math.min(acc.R, acc.G, acc.B)
						local lum = (acc.R + acc.G + acc.B) / 3
						if not (lum > 0.85 and (maxC - minC) < 0.08) then
							return Color3.fromRGB(22, 22, 28):Lerp(acc, 0.14), acc:Lerp(Color3.fromRGB(255, 255, 255), 0.12), Color3.fromRGB(255, 255, 255)
						end
					end
					return Color3.fromRGB(28, 28, 35), Color3.fromRGB(92, 95, 108), Color3.fromRGB(255, 255, 255)
				end
				_G._StrikeRepaintTabs = function()
					for k, v116 in pairs(tbl27) do
						local label = v116:FindFirstChild("Label")
						local stroke = v116:FindFirstChild("TabStroke")
						local isSel = k == str10
						local bgCol, strokeCol, txtCol = strikeGetTabStyle(isSel)
						v116.BackgroundColor3 = bgCol
						if stroke then
							stroke.Color = strokeCol
						end
						if label then
							label.TextColor3 = txtCol
						end
					end
				end
				local scrollingFrame2 = Instance.new("ScrollingFrame", frame3)
				scrollingFrame2.Size = UDim2.new(1, 0, 1, -v98 - 43)
				scrollingFrame2.Position = UDim2.new(0, 0, 0, v98)
				scrollingFrame2.BackgroundTransparency = 1
				scrollingFrame2.BorderSizePixel = 0
				scrollingFrame2.ClipsDescendants = true
				scrollingFrame2.ZIndex = 3
				scrollingFrame2.ScrollBarThickness = 2
				scrollingFrame2.ScrollBarImageColor3 = Color3.fromRGB(145, 148, 158)
				scrollingFrame2.ScrollBarImageTransparency = 0.35
				pcall(function()
					scrollingFrame2:SetAttribute("StrikeAccentScroll", true)
				end)
				scrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y
				scrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, 0)
				scrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.Y
				local uiListLayout2 = Instance.new("UIListLayout", scrollingFrame2)
				uiListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
				uiListLayout2.Padding = UDim.new(0, 0)
				uiListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
				local uiPadding2 = Instance.new("UIPadding", scrollingFrame2)
				uiPadding2.PaddingTop = UDim.new(0, 2)
				uiPadding2.PaddingBottom = UDim.new(0, 10)
				uiPadding2.PaddingLeft = UDim.new(0, 4)
				uiPadding2.PaddingRight = UDim.new(0, 4)
				local n32 = 0
				local function fn49(arg)
					n32 += 1
					local instance2 = Instance.new("Frame", scrollingFrame2)
					instance2.Name = "Page_" .. arg
					instance2.Size = UDim2.new(1, 0, 0, 0)
					instance2.AutomaticSize = Enum.AutomaticSize.Y
					instance2.BackgroundTransparency = 1
					instance2.BorderSizePixel = 0
					instance2.Visible = (arg == str10)
					instance2.ZIndex = 3
					instance2.LayoutOrder = n32 * 10 + 1
					local uiListLayout3 = Instance.new("UIListLayout", instance2)
					uiListLayout3.Padding = UDim.new(0, 5)
					uiListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
					local uiPadding3 = Instance.new("UIPadding", instance2)
					uiPadding3.PaddingLeft = UDim.new(0, 10)
					uiPadding3.PaddingRight = UDim.new(0, 10)
					uiPadding3.PaddingTop = UDim.new(0, 2)
					uiPadding3.PaddingBottom = UDim.new(0, 0)
					tbl28[arg] = instance2
					return instance2
				end
				local function fn50(arg)
					arg = arg or str10 or "Speed"
					str10 = arg
					for k, v116 in pairs(tbl28) do
						v116.Visible = (k == arg)
					end
					scrollingFrame2.CanvasPosition = Vector2.new(0, 0)
					for k, v116 in pairs(tbl27) do
						local label = v116:FindFirstChild("Label")
						local stroke = v116:FindFirstChild("TabStroke")
						local bgCol, strokeCol, txtCol = strikeGetTabStyle(k == arg)
						TweenService:Create(v116, TweenInfo.new(0.16), { BackgroundColor3 = bgCol }):Play()
						if stroke then
							TweenService:Create(stroke, TweenInfo.new(0.16), { Color = strokeCol }):Play()
						end
						if label then
							TweenService:Create(label, TweenInfo.new(0.16), { TextColor3 = txtCol }):Play()
						end
					end
				end
				local flag26 = false
				createFrame = function(arg, arg2, layoutOrder)
					local n33 = flag26 and 6 or 2
					flag26 = true
					local frame6 = Instance.new("Frame", arg)
					frame6.Size = UDim2.new(1, 0, 0, n33 + 14)
					frame6.BackgroundTransparency = 1
					frame6.BorderSizePixel = 0
					frame6.LayoutOrder = layoutOrder or 1
					local textLabel = Instance.new("TextLabel", frame6)
					textLabel.Size = UDim2.new(1, 0, 0, 14)
					textLabel.Position = UDim2.new(0, 2, 0, n33)
					textLabel.BackgroundTransparency = 1
					textLabel.Text = arg2:upper()
					textLabel.TextColor3 = Color3.fromRGB(152, 154, 162)
					textLabel.Font = Enum.Font.GothamBold
					textLabel.TextSize = fn33(10, 9)
					textLabel.TextXAlignment = Enum.TextXAlignment.Left
					textLabel.TextTruncate = Enum.TextTruncate.AtEnd
					textLabel.ZIndex = 4
					local frame7 = Instance.new("Frame", frame6)
					frame7.Size = UDim2.new(0, 0, 0, 0)
					frame7.Visible = false
					frame7.BackgroundTransparency = 1
					frame7.BorderSizePixel = 0
					return frame6
				end
				fn36 = function(arg, arg2)
					if not arg or not arg2 then
						return
					end
					local uiScale = arg:FindFirstChild("PressPop")
					if not uiScale then
						uiScale = Instance.new("UIScale", arg)
						uiScale.Name = "PressPop"
						uiScale.Scale = 1
					end
					arg2.MouseButton1Down:Connect(function()
						TweenService:Create(uiScale, TweenInfo.new(0.08, Enum.EasingStyle.Quad), { Scale = 0.98 }):Play()
					end)
					local function fn51()
						local tbl29 = { Scale = 1 }
						TweenService:Create(uiScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), tbl29):Play()
					end
					arg2.MouseButton1Up:Connect(fn51)
					arg2.MouseLeave:Connect(fn51)
				end
				fn37 = function(arg, layoutOrder)
					local frame6 = Instance.new("Frame", arg)
					frame6.Size = UDim2.new(1, 0, 0, fn33(34, 30))
					frame6.BackgroundColor3 = color3
					frame6.BorderSizePixel = 0
					frame6.LayoutOrder = layoutOrder or 1
					frame6.ZIndex = 4
					Instance.new("UICorner", frame6).CornerRadius = UDim.new(0, 10)
					local uiStroke = Instance.new("UIStroke", frame6)
					uiStroke.Color = Color3.fromRGB(34, 34, 40)
					uiStroke.Thickness = 1
					uiStroke.Transparency = 0.15
					frame6.MouseEnter:Connect(function()
						TweenService:Create(uiStroke, TweenInfo.new(0.15), { Color = Color3.fromRGB(58, 60, 70) }):Play()
					end)
					frame6.MouseLeave:Connect(function()
						TweenService:Create(uiStroke, TweenInfo.new(0.15), { Color = Color3.fromRGB(34, 34, 40) }):Play()
					end)
					return frame6, uiStroke
				end
				fn38 = function(arg, text)
					local textLabel = Instance.new("TextLabel", arg)
					textLabel.Size = UDim2.new(0.54, 0, 0, 16)
					textLabel.Position = UDim2.new(0, 11, 0.5, -8)
					textLabel.BackgroundTransparency = 1
					textLabel.Text = text
					textLabel.TextColor3 = color6
					textLabel.Font = Enum.Font.GothamBold
					textLabel.TextSize = fn33(11, 10)
					textLabel.TextXAlignment = Enum.TextXAlignment.Left
					textLabel.TextTruncate = Enum.TextTruncate.AtEnd
					textLabel.ZIndex = 5
					local instance2 = Instance.new("Frame", arg)
					instance2.Size = UDim2.new(0, 0, 0, 0)
					instance2.Visible = false
					instance2.BackgroundTransparency = 1
					instance2.BorderSizePixel = 0
					return textLabel, instance2
				end
				fn39 = function(arg)
					local instance2 = arg:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", arg)
					instance2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					instance2.Thickness = 1
					instance2.Color = Color3.fromRGB(40, 42, 50)
					instance2.Transparency = 0.15
					local uiGradient2 = instance2:FindFirstChildOfClass("UIGradient")
					if uiGradient2 then
						uiGradient2:Destroy()
					end
				end
				fn40 = function(arg, arg2)
					local backgroundColor3 = arg.BackgroundColor3
					local textColor3 = arg2 and arg2.TextColor3
					local usesAccentText = arg2 and (textColor3 == color or textColor3 == _G._StrikeAccent)
					local function fn51(arg3)
						local activeAccent = _G._StrikeAccent or color
						TweenService:Create(arg, TweenInfo.new(0.14), { BackgroundColor3 = arg3 and activeAccent or backgroundColor3 }):Play()
						if arg2 then
							arg2.TextColor3 = arg3 and Color3.fromRGB(0, 0, 0) or (usesAccentText and activeAccent or textColor3)
							arg2.ZIndex = (arg.ZIndex or 1) + 6
						end
					end
					local function fn52()
						if not arg:GetAttribute("Held") and not arg:GetAttribute("Open") then
							fn51(false)
						end
					end
					arg.MouseEnter:Connect(function()
						fn51(true)
					end)
					arg.MouseLeave:Connect(fn52)
					arg.MouseButton1Down:Connect(function()
						arg:SetAttribute("Held", true)
						fn51(true)
					end)
					arg.MouseButton1Up:Connect(function()
						arg:SetAttribute("Held", false)
						fn52()
					end)
					return fn51
				end
				local v116 = nil
				adaptMakeDropdown = function(arg, arg2, arg3, arg4, arg5, arg6, text, arg7)
					local hasShift = arg6 and arg6 > 12
					local pillW = hasShift and 28 or 96
					local instance2 = Instance.new("TextButton", arg)
					instance2.Size = UDim2.new(0, pillW, 0, 22)
					instance2.Position = UDim2.new(1, -(pillW + (arg6 or 10)), 0.5, -11)
					instance2.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
					instance2.BorderSizePixel = 0
					instance2.AutoButtonColor = false
					instance2.Text = ""
					instance2.ZIndex = 12
					Instance.new("UICorner", instance2).CornerRadius = UDim.new(0, 8)
					local uiStroke = Instance.new("UIStroke", instance2)
					uiStroke.Color = Color3.fromRGB(40, 42, 50)
					uiStroke.Thickness = 1
					uiStroke.Transparency = 0.1
					uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					local textLabel = Instance.new("TextLabel", instance2)
					textLabel.Size = UDim2.new(1, -8, 1, 0)
					textLabel.Position = UDim2.new(0, 4, 0, 0)
					textLabel.BackgroundTransparency = 1
					textLabel.Text = hasShift and utf8.char(9660) or (tostring(arg2[1] or "Select") .. " " .. utf8.char(9660))
					textLabel.TextColor3 = Color3.fromRGB(235, 236, 240)
					textLabel.Font = Enum.Font.GothamBold
					textLabel.TextSize = 10
					textLabel.TextTruncate = Enum.TextTruncate.AtEnd
					textLabel.ZIndex = 20
					local v117 = fn40(instance2, textLabel)
					local isEspGrid = (text == "ESP Type")
					local frame6 = Instance.new("Frame", arg.Parent)
					frame6.Name = "DropdownPanel"
					frame6.Size = UDim2.new(1, 0, 0, fn33(38, 34))
					frame6.BackgroundColor3 = color3
					frame6.BackgroundTransparency = isEspGrid and 1 or 0
					frame6.BorderSizePixel = 0
					frame6.LayoutOrder = (arg.LayoutOrder or 1) + 1
					frame6.ZIndex = 4
					frame6.Visible = false
					local uiStroke2 = nil
					local leftBar = nil
					if not isEspGrid then
						Instance.new("UICorner", frame6).CornerRadius = UDim.new(0, 12)
						uiStroke2 = Instance.new("UIStroke", frame6)
						uiStroke2.Color = typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent or color
						uiStroke2.Thickness = 1
						uiStroke2.Transparency = 0.5
						uiStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					end
					if not text then
						for _, child in ipairs(arg:GetChildren()) do
							if child:IsA("TextLabel") and child.Text ~= "" then
								text = child.Text
								break
							end
						end
					end
					if text and text ~= "" and not isEspGrid then
						local instance3 = Instance.new("TextLabel", frame6)
						instance3.Size = UDim2.new(0.5, 0, 0, 16)
						instance3.Position = UDim2.new(0, 12, 0.5, -9)
						instance3.BackgroundTransparency = 1
						instance3.Text = text
						instance3.TextColor3 = color6
						instance3.Font = Enum.Font.GothamBold
						instance3.TextSize = fn33(12, 11)
						instance3.TextXAlignment = Enum.TextXAlignment.Left
						instance3.ZIndex = 5
						local frame7 = Instance.new("Frame", frame6)
						local v118 = 1
						frame7.Size = UDim2.new(0, fn32(text, instance3.TextSize, instance3.Font), 0, v118)
						frame7.Visible = false
						frame7.Position = UDim2.new(0, 12, 0.5, 7)
						frame7.BackgroundColor3 = color
						frame7.BorderSizePixel = 0
						frame7.ZIndex = 5
					end
					local tbl29 = {}
					local tblEspGrid = {}
					arg5 = arg5 or 62
					local v118 = fn33(38, 34)
					local n33 = math.max(1, math.floor(202 / (arg5 + 6)))
					if #arg2 < n33 then
						n33 = #arg2
					end
					local v119 = math.ceil(#arg2 / n33)
					if isEspGrid then
						local espRows = math.ceil(#arg2 / 2)
						local cardH = fn33(32, 28)
						local rowGap = 5
						frame6.Size = UDim2.new(1, 0, 0, espRows * cardH + (espRows - 1) * rowGap)
						leftBar = Instance.new("Frame", frame6)
						leftBar.Size = UDim2.new(0, 2, 1, -4)
						leftBar.Position = UDim2.new(0, 1, 0, 2)
						leftBar.BackgroundColor3 = Color3.fromRGB(232, 234, 240)
						leftBar.BorderSizePixel = 0
						leftBar.ZIndex = 6
						Instance.new("UICorner", leftBar).CornerRadius = UDim.new(1, 0)
					elseif v119 > 1 then
						frame6.Size = UDim2.new(1, 0, 0, v118 + (v119 - 1) * 30)
					end
					local function fn51()
						local activeAccent = typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent or color
						local neutralAcc = strikeIsNeutralWhite(activeAccent)
						local pillOnBg = neutralAcc and Color3.fromRGB(235, 236, 240) or activeAccent
						if uiStroke2 and uiStroke2.Parent then
							uiStroke2.Color = activeAccent
						end
						if leftBar and leftBar.Parent then
							leftBar.BackgroundColor3 = neutralAcc and Color3.fromRGB(232, 234, 240) or activeAccent
						end
						if textLabel and textLabel.Parent then
							textLabel.TextColor3 = instance2:GetAttribute("Open") == true and Color3.fromRGB(0, 0, 0) or (neutralAcc and Color3.fromRGB(235, 236, 240) or activeAccent)
						end
						local flag27 = not arg7 and arg3() or nil
						if not hasShift then
							if arg7 then
								local activeList = {}
								for _, opt in ipairs(arg2) do
									if arg3(opt) == true then
										table.insert(activeList, tostring(opt))
									end
								end
								textLabel.Text = (#activeList > 0 and table.concat(activeList, ", ") or "None") .. " " .. utf8.char(9660)
							else
								textLabel.Text = tostring(flag27 or arg2[1] or "Select") .. " " .. utf8.char(9660)
							end
						end
						for _, v120 in ipairs(arg2) do
							local v121 = tbl29[v120]
							if v121 then
								local textColor3
								if arg7 then
									textColor3 = arg3(v120) == true
								else
									textColor3 = v120 == flag27
								end
								local gridMeta = tblEspGrid[v120]
								if gridMeta then
									v121.BackgroundColor3 = textColor3 and (neutralAcc and Color3.fromRGB(54, 56, 64) or Color3.fromRGB(28, 28, 36):Lerp(activeAccent, 0.28)) or Color3.fromRGB(16, 16, 20)
									v121.BackgroundTransparency = textColor3 and 0.12 or 0.25
									gridMeta.stroke.Color = textColor3 and (neutralAcc and Color3.fromRGB(224, 226, 234) or activeAccent) or Color3.fromRGB(62, 64, 74)
									gridMeta.stroke.Transparency = textColor3 and 0.15 or 0.45
									gridMeta.dot.BackgroundColor3 = textColor3 and (neutralAcc and Color3.fromRGB(255, 255, 255) or activeAccent) or Color3.fromRGB(82, 86, 98)
									gridMeta.lbl.TextColor3 = textColor3 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(178, 182, 192)
								else
									v121.BackgroundColor3 = textColor3 and pillOnBg or Color3.fromRGB(24, 24, 30)
									v121.TextColor3 = textColor3 and Color3.fromRGB(10, 10, 12) or Color3.fromRGB(165, 168, 176)
								end
							end
						end
					end
					for i, v120 in ipairs(arg2) do
						local textButton2 = Instance.new("TextButton", frame6)
						if isEspGrid then
							local col = (i - 1) % 2
							local row = math.floor((i - 1) / 2)
							local cardH = fn33(32, 28)
							textButton2.Size = UDim2.new(0.5, -7, 0, cardH)
							textButton2.Position = col == 0 and UDim2.new(0, 8, 0, row * (cardH + 5)) or UDim2.new(0.5, 4, 0, row * (cardH + 5))
							textButton2.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
							textButton2.BackgroundTransparency = 0.25
							textButton2.BorderSizePixel = 0
							textButton2.AutoButtonColor = false
							textButton2.Text = ""
							textButton2.ZIndex = 5
							Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 9)
							local cardStroke = Instance.new("UIStroke", textButton2)
							cardStroke.Color = Color3.fromRGB(62, 64, 74)
							cardStroke.Thickness = 1
							cardStroke.Transparency = 0.45
							cardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							local dot = Instance.new("Frame", textButton2)
							dot.Size = UDim2.new(0, 5, 0, 9)
							dot.Position = UDim2.new(0, 9, 0.5, -4.5)
							dot.BackgroundColor3 = Color3.fromRGB(82, 86, 98)
							dot.BorderSizePixel = 0
							dot.ZIndex = 5 + 1
							Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
							local lbl = Instance.new("TextLabel", textButton2)
							lbl.Size = UDim2.new(1, -22, 1, 0)
							lbl.Position = UDim2.new(0, 18, 0, 0)
							lbl.BackgroundTransparency = 1
							lbl.Text = tostring(v120)
							lbl.TextColor3 = Color3.fromRGB(178, 182, 192)
							lbl.Font = Enum.Font.GothamBold
							lbl.TextSize = fn33(11, 10)
							lbl.TextXAlignment = Enum.TextXAlignment.Center
							lbl.ZIndex = 5 + 1
							tblEspGrid[v120] = { stroke = cardStroke, dot = dot, lbl = lbl }
						else
							local n34 = math.floor((i - 1) / n33)
							local n35 = (i - 1) % n33
							local n36 = math.min(n33, #arg2 - n34 * n33)
							textButton2.Size = UDim2.new(0, arg5, 0, 24)
							textButton2.Position = UDim2.new(1, -(n36 * arg5 + (n36 - 1) * 6 + 12) + n35 * (arg5 + 6), 0, (v118 - 24) / 2 + n34 * 30)
							textButton2.BackgroundColor3 = color4
							textButton2.BorderSizePixel = 0
							textButton2.AutoButtonColor = false
							textButton2.Text = tostring(v120)
							textButton2.TextColor3 = color7
							textButton2.Font = Enum.Font.GothamBold
							textButton2.TextSize = fn33(11, 10)
							textButton2.ZIndex = 5
							Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 8)
						end
						tbl29[v120] = textButton2
						textButton2.MouseButton1Click:Connect(function()
							arg4(v120)
							fn51()
							if _G.KRIXSaveNowInstant then
								pcall(_G.KRIXSaveNowInstant)
							end
							if _G.KRIXSaveNow then
								pcall(_G.KRIXSaveNow)
							end
						end)
					end
					local fn52 = nil
					fn52 = function()
						frame6.Visible = false
						if hasShift then
							textLabel.Rotation = 0
						end
						instance2:SetAttribute("Open", false)
						v117(false)
						if v116 == fn52 then
							v116 = nil
						end
					end
					instance2.MouseButton1Click:Connect(function()
						if frame6.Visible then
							fn52()
						else
							if v116 then
								v116()
							end
							frame6.Visible = true
							if hasShift then
								textLabel.Rotation = 180
							end
							v116 = fn52
							instance2:SetAttribute("Open", true)
							v117(true)
						end
					end)
					fn51()
					strikeAccentDropdowns[#strikeAccentDropdowns + 1] = fn51
					return fn51, frame6
				end
				_G._AdaptMakeDropdown = adaptMakeDropdown
				fn41 = function(arg, layoutOrder, text, arg2, arg3, arg4, arg5, arg6)
					local v117 = arg6 or 1
					local n33 = v117 < 1 and 1 or 0
					local frame6 = Instance.new("Frame", arg)
					frame6.Size = UDim2.new(1, 0, 0, fn33(54, 50))
					frame6.BackgroundColor3 = color3
					frame6.BorderSizePixel = 0
					frame6.LayoutOrder = layoutOrder
					frame6.ZIndex = 4
					Instance.new("UICorner", frame6).CornerRadius = UDim.new(0, 10)
					local uiStroke = Instance.new("UIStroke", frame6)
					uiStroke.Color = Color3.fromRGB(35, 35, 45)
					uiStroke.Thickness = 1
					uiStroke.Transparency = 0.4
					local textLabel = Instance.new("TextLabel", frame6)
					textLabel.Size = UDim2.new(0.6, 0, 0, 16)
					textLabel.Position = UDim2.new(0, 12, 0, 11)
					textLabel.BackgroundTransparency = 1
					textLabel.Text = text
					textLabel.TextColor3 = color6
					textLabel.Font = Enum.Font.GothamBold
					textLabel.TextSize = fn33(12, 11)
					textLabel.TextXAlignment = Enum.TextXAlignment.Left
					textLabel.ZIndex = 5
					local instance2 = Instance.new("Frame", frame6)
					local v118 = 0
					instance2.Size = UDim2.new(0, fn32(text, textLabel.TextSize, textLabel.Font), v118, 1)
					instance2.Visible = false
					instance2.Position = UDim2.new(0, 12, 0, 10)
					instance2.BackgroundColor3 = color
					instance2.BorderSizePixel = 0
					instance2.ZIndex = 5
					local frame7 = Instance.new("Frame", frame6)
					frame7.Size = UDim2.new(0, 52, 0, 24)
					frame7.Position = UDim2.new(1, -64, 0, 9)
					frame7.BackgroundColor3 = color2
					frame7.BorderSizePixel = 0
					frame7.ZIndex = 5
					Instance.new("UICorner", frame7).CornerRadius = UDim.new(0, 8)
					local instance3 = Instance.new("UIStroke", frame7)
					instance3.Color = color
					instance3.Thickness = 1
					instance3.Transparency = 0.45
					fn39(frame7)
					instance3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					local textLabel2 = Instance.new("TextLabel", frame7)
					textLabel2.Size = UDim2.new(1, 0, 1, 0)
					textLabel2.BackgroundTransparency = 1
					textLabel2.TextColor3 = color6
					textLabel2.Font = Enum.Font.GothamBold
					textLabel2.TextSize = fn33(12, 11)
					textLabel2.ZIndex = 6
					local frame8 = Instance.new("Frame", frame6)
					frame8.Size = UDim2.new(1, -24, 0, 6)
					frame8.Position = UDim2.new(0, 12, 1, -18)
					frame8.BackgroundColor3 = color2
					frame8.BorderSizePixel = 0
					frame8.ZIndex = 5
					Instance.new("UICorner", frame8).CornerRadius = UDim.new(1, 0)
					local instance4 = Instance.new("UIStroke", frame8)
					instance4.Color = color
					instance4.Thickness = 1
					instance4.Transparency = 0.75
					instance4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					local frame9 = Instance.new("Frame", frame8)
					frame9.Size = UDim2.new(0, 0, 1, 0)
					frame9.BackgroundColor3 = color
					frame9.BorderSizePixel = 0
					frame9.ZIndex = 6
					Instance.new("UICorner", frame9).CornerRadius = UDim.new(1, 0)
					local instance5 = Instance.new("Frame", frame8)
					instance5.Name = "SliderKnob"
					instance5.Size = UDim2.new(0, 16, 0, 18)
					instance5.AnchorPoint = Vector2.new(0.5, 0.5)
					instance5.Position = UDim2.new(0, 0, 0.5, 0)
					instance5.BackgroundColor3 = color6
					instance5.BorderSizePixel = 0
					instance5.ZIndex = 6
					Instance.new("UICorner", instance5).CornerRadius = UDim.new(1, 0)
					local uiStroke2 = Instance.new("UIStroke", instance5)
					uiStroke2.Color = color
					uiStroke2.Thickness = 2
					uiStroke2.Transparency = 0.2
					uiStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					local function fn51(arg7)
						local v119 = 0.5
						return math.clamp(math.floor((math.floor((math.clamp(arg7, arg2, arg3) - arg2) / v117 + v119) * v117 + arg2) * 100 + 0.5) / 100, arg2, arg3)
					end
					local function fn52()
						local v119 = fn51(arg4() or arg2)
						local n34 = arg3 > arg2 and (v119 - arg2) / (arg3 - arg2) or 0
						frame9.Size = UDim2.new(n34, 0, 1, 0)
						instance5.Position = UDim2.new(n34, 0, 0.5, 0)
						textLabel2.Text = string.format("%." .. n33 .. "f", v119)
					end
					local instance6 = Instance.new("TextButton", frame6)
					instance6.Size = UDim2.new(1, -24, 0, 26)
					instance6.Position = UDim2.new(0, 12, 1, -28)
					instance6.BackgroundTransparency = 1
					instance6.Text = ""
					instance6.AutoButtonColor = false
					instance6.ZIndex = 9
					local flag27 = false
					local function fn53(arg7)
						local x = frame8.AbsoluteSize.X
						if x <= 0 then
							return
						end
						local n34 = arg3 - arg2
						arg5(fn51(arg2 + math.clamp((arg7 - frame8.AbsolutePosition.X) / x, 0, 1) * n34))
						fn52()
					end
					instance6.InputBegan:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							flag27 = true
							fn53(input.Position.X)
						end
					end)
					instance6.InputEnded:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							flag27 = false
							if _G.KRIXSaveNow then
								pcall(_G.KRIXSaveNow)
							end
						end
					end)
					UserInputService.InputChanged:Connect(function(input)
						if flag27 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
							fn53(input.Position.X)
						end
					end)
					fn52()
					return fn52, frame6
				end
				fn42 = function(arg, arg2, arg3, arg4, arg5, arg6, arg7)
					local v117 = 6
					local n33 = 28 * 2 + 50 + v117 * 2
					local frame6 = Instance.new("Frame", arg)
					frame6.Size = UDim2.new(0, n33, 0, 24)
					frame6.Position = UDim2.new(1, -(n33 + 10), 0.5, -12)
					frame6.BackgroundTransparency = 1
					frame6.ZIndex = 5
					local instance2 = Instance.new("Frame", frame6)
					instance2.Size = UDim2.new(0, 50, 0, 24)
					instance2.Position = UDim2.new(0, 28 + v117, 0, 0)
					instance2.BackgroundColor3 = color2
					instance2.BorderSizePixel = 0
					instance2.ZIndex = 6
					Instance.new("UICorner", instance2).CornerRadius = UDim.new(0, 8)
					local uiStroke = Instance.new("UIStroke", instance2)
					uiStroke.Color = color
					uiStroke.Thickness = 1
					uiStroke.Transparency = 0.45
					fn39(instance2)
					local textLabel = Instance.new("TextBox", instance2)
					textLabel.Size = UDim2.new(1, -4, 1, 0)
					textLabel.Position = UDim2.new(0, 2, 0, 0)
					textLabel.BackgroundTransparency = 1
					textLabel.BorderSizePixel = 0
					textLabel.TextColor3 = color6
					textLabel.Font = Enum.Font.GothamBlack
					textLabel.TextSize = fn33(12, 11)
					textLabel.ClearTextOnFocus = false
					textLabel.TextXAlignment = Enum.TextXAlignment.Center
					textLabel.ZIndex = 7
					local function fn51()
						local n34 = arg2() or 1
						if arg7 == "%d" then
							n34 = math.floor(n34 + 0.5)
						end
						local v118 = textLabel
						local format = string.format
						local v119 = arg7
						local str11
						if arg7 then
							str11 = v119
						else
							str11 = "%.2f"
						end
						v118.Text = format(str11, n34)
					end
					textLabel.FocusLost:Connect(function()
						local parsed = tonumber((tostring(textLabel.Text):gsub(",", "."):match("%-?%d+%.?%d*") or ""))
						if parsed then
							local clamped = math.clamp(parsed, arg4, arg5)
							if arg7 == "%d" then
								clamped = math.floor(clamped + 0.5)
							else
								clamped = math.floor(clamped * 100 + 0.5) / 100
							end
							arg3(clamped)
						end
						fn51()
					end)
					local function fn52(text, arg8, arg9)
						local textButton2 = Instance.new("TextButton", frame6)
						textButton2.Size = UDim2.new(0, 28, 0, 24)
						textButton2.Position = UDim2.new(0, arg8, 0, 0)
						textButton2.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
						textButton2.BorderSizePixel = 0
						textButton2.AutoButtonColor = false
						textButton2.Text = text
						textButton2.TextColor3 = Color3.fromRGB(235, 236, 240)
						textButton2.Font = Enum.Font.GothamBlack
						textButton2.TextSize = fn33(15, 14)
						textButton2.ZIndex = 6
						Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 8)
						local uiStroke2 = Instance.new("UIStroke", textButton2)
						uiStroke2.Color = color
						uiStroke2.Thickness = 1
						uiStroke2.Transparency = 0.45
						uiStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
						fn39(textButton2)
						local v118 = 0
						textButton2.MouseButton1Click:Connect(function()
							local now2 = os.clock()
							if now2 - v118 < 0.2 then
								return
							end
							v118 = now2
							local v119 = arg2() or arg4
							local v120 = 100
							arg3(math.floor(math.clamp(math.floor((v119 - arg4) / arg6 + 0.5) * arg6 + arg4 + arg9, arg4, arg5) * 100 + 0.5) / v120)
							fn51()
						end)
					end
					fn52("-", 0, -arg6)
					fn52("+", 78 + v117 * 2, arg6)
					fn51()
					return fn51, textLabel
				end
				v99 = fn33(38, 34)
				local v117 = fn33(20, 18)
				local v118 = fn33(16, 14)
				_G._StrikeToggleTweens = _G._StrikeToggleTweens or setmetatable({}, { __mode = "k" })
				fn43 = function(arg, arg2)
					local isOnState = arg2 and true or false
					local trackOn, strokeOn = strikeGetToggleColors()
					local trackOff = Color3.fromRGB(54, 56, 64)
					local frame6 = Instance.new("Frame", arg)
					frame6.Size = UDim2.new(0, v99, 0, v117)
					frame6.Position = UDim2.new(1, -(v99 + 10), 0.5, -v117 / 2)
					frame6.BackgroundColor3 = isOnState and trackOn or trackOff
					frame6.BorderSizePixel = 0
					frame6.ZIndex = 6
					pcall(function()
						frame6:SetAttribute("StrikeAccentToggle", true)
						frame6:SetAttribute("StrikeToggleOn", isOnState)
					end)
					Instance.new("UICorner", frame6).CornerRadius = UDim.new(1, 0)
					local uiStroke = Instance.new("UIStroke", frame6)
					uiStroke.Color = isOnState and strokeOn or Color3.fromRGB(68, 70, 78)
					uiStroke.Thickness = 1
					uiStroke.Transparency = 0.25
					local frame7 = Instance.new("Frame", frame6)
					frame7.Size = UDim2.new(0, v118, 0, v118)
					frame7.Position = isOnState and UDim2.new(0, v99 - v118 - 2, 0.5, -v118 / 2) or UDim2.new(0, 2, 0.5, -v118 / 2)
					frame7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					frame7.BorderSizePixel = 0
					frame7.ZIndex = 7
					Instance.new("UICorner", frame7).CornerRadius = UDim.new(1, 0)
					strikeAccentToggles[#strikeAccentToggles + 1] = {
						frame = frame6,
						stroke = uiStroke,
						getOn = function()
							return isOnState
						end,
					}
					return function(arg3)
						isOnState = arg3 and true or false
						local curOn, curStrokeOn = strikeGetToggleColors()
						pcall(function()
							frame6:SetAttribute("StrikeToggleOn", isOnState)
						end)
						local prevTw = _G._StrikeToggleTweens and _G._StrikeToggleTweens[frame6]
						if prevTw then
							pcall(function() prevTw:Cancel() end)
							_G._StrikeToggleTweens[frame6] = nil
						end
						local bgTween = TweenService:Create(frame6, TweenInfo.new(0.18, Enum.EasingStyle.Quint), { BackgroundColor3 = isOnState and curOn or trackOff })
						if _G._StrikeToggleTweens then
							_G._StrikeToggleTweens[frame6] = bgTween
						end
						bgTween:Play()
						TweenService:Create(uiStroke, TweenInfo.new(0.18), {
							Color = isOnState and curStrokeOn or Color3.fromRGB(68, 70, 78),
							Thickness = 1,
							Transparency = 0.25,
						}):Play()
						TweenService:Create(frame7, TweenInfo.new(0.18, Enum.EasingStyle.Quint), { BackgroundColor3 = Color3.fromRGB(255, 255, 255) }):Play()
						TweenService:Create(frame7, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
							Position = isOnState and UDim2.new(0, v99 - v118 - 2, 0.5, -v118 / 2) or UDim2.new(0, 2, 0.5, -v118 / 2),
						}):Play()
					end
				end
				local function fn51(arg, arg2)
					local instance2 = Instance.new("Frame", arg)
					instance2.Size = UDim2.new(0, fn33(50, 44), 0, fn33(22, 20))
					instance2.Position = UDim2.new(1, -fn33(60, 54), 0.5, -fn33(11, 10))
					instance2.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
					instance2.BorderSizePixel = 0
					instance2.ZIndex = 6
					Instance.new("UICorner", instance2).CornerRadius = UDim.new(0, 8)
					local uiStroke = Instance.new("UIStroke", instance2)
					uiStroke.Color = Color3.fromRGB(40, 42, 50)
					uiStroke.Thickness = 1
					uiStroke.Transparency = 0.1
					uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					local instance3 = Instance.new("TextBox", instance2)
					instance3.Size = UDim2.new(1, 0, 1, 0)
					instance3.BackgroundTransparency = 1
					instance3.Text = type(arg2) == "number" and arg2 == math.floor(arg2) and tostring(math.floor(arg2)) or tostring(arg2)
					instance3.TextColor3 = color6
					instance3.Font = Enum.Font.GothamBold
					instance3.TextSize = fn33(12, 11)
					instance3.TextXAlignment = Enum.TextXAlignment.Center
					instance3.ClearTextOnFocus = false
					instance3.ZIndex = 7
					instance3.Focused:Connect(function()
						TweenService:Create(uiStroke, TweenInfo.new(0.15), { Transparency = 0 }):Play()
					end)
					instance3.FocusLost:Connect(function()
						TweenService:Create(uiStroke, TweenInfo.new(0.2), { Transparency = 0.45 }):Play()
					end)
					return instance3
				end
				tbl25 = {}
				v100 = nil
				local function adaptKeybindSteal(arg, arg2)
					if not arg or arg == Enum.KeyCode.Unknown then
						return false
					end
					local flag27 = false
					for k, v119 in pairs(tbl17) do
						if k ~= arg2 and v119 == arg then
							tbl17[k] = Enum.KeyCode.Unknown
							local v120 = tbl25[k]
							if v120 and v120.Parent then
								v120.Text = "None"
							end
							flag27 = true
						end
					end
					local adaptAPKeybinds = _G._AdaptAPKeybinds
					local v119 = "table"
					if type(adaptAPKeybinds) == v119 then
						for k, adaptAPKeybind in pairs(adaptAPKeybinds) do
							if k ~= arg2 and adaptAPKeybind == arg then
								adaptAPKeybinds[k] = Enum.KeyCode.Unknown
								flag27 = true
							end
						end
					end
					if arg2 ~= "InstaReset" and _G._StrikeInstaResetKey == arg.Name then
						_G._StrikeInstaResetKey = nil
						if _G._StrikeRefreshInstaResetKey then
							pcall(_G._StrikeRefreshInstaResetKey)
						end
						flag27 = true
					end
					for k, v120 in pairs({
						["panel:duelLagger"] = _G._StrikeDuelLagger,
						["panel:pingLagger"] = _G._StrikePingLagger,
						["panel:speedBypass"] = _G._StrikeSpeedBypass,
						["panel:antiAnti"] = _G._StrikeAntiAnti,
					}) do
						if k ~= arg2 and type(v120) == "table" and v120.key == arg.Name then
							v120.key = nil
							flag27 = true
						end
					end
					if _G._StrikeRefreshAllPanelKeys then
						pcall(_G._StrikeRefreshAllPanelKeys)
					end
					if _G._StrikeRefreshDuelLaggerKey then
						pcall(_G._StrikeRefreshDuelLaggerKey)
					end
					return flag27
				end
				_G._AdaptKeybindSteal = adaptKeybindSteal
				fn44 = function(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
					local v119 = fn37(arg, arg2)
					fn38(v119, arg3)
					local v120 = nil
					local fn52 = arg8 and function(arg9)
						if v120 then
							v120.BackgroundTransparency = arg9 and 0 or 0.65
							local textLabel = v120:FindFirstChildOfClass("TextLabel")
							if textLabel then
								textLabel.TextColor3 = arg9 and Color3.fromRGB(0, 0, 0) or color6
							end
						end
					end or fn43(v119, arg6)
					local flag27 = arg6 or false
					local flag28 = false
					local function fn53(arg9, skipCallback)
						local nextVal = arg9 and true or false
						if flag28 then
							flag27 = nextVal
							fn52(nextVal)
							if arg5 then
								tbl20[arg5] = flag27
							end
							return
						end
						flag28 = true
						local v121 = flag27
						flag27 = nextVal
						fn52(nextVal)
						if arg5 then
							tbl20[arg5] = flag27
						end
						if not skipCallback and v121 ~= flag27 and arg7 then
							pcall(arg7, flag27)
						end
						flag28 = false
					end
					if arg5 then
						tbl21[arg5] = fn53
					end
					local instance2 = nil
					if arg4 and arg4 ~= "" then
						local v121 = arg8 and v99 or fn33(38, 34)
						local n33 = arg8 and 20 or fn33(16, 18)
						local frame6 = Instance.new("Frame", v119)
						frame6.Size = UDim2.new(0, v121, 0, n33)
						frame6.Position = arg8 and UDim2.new(1, -(v121 + 10), 0.5, -n33 / 2) or UDim2.new(1, -(v99 + 16 + v121), 0.5, -n33 / 2)
						frame6.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
						frame6.BackgroundTransparency = 0
						frame6.BorderSizePixel = 0
						frame6.ZIndex = 9
						Instance.new("UICorner", frame6).CornerRadius = UDim.new(0, arg8 and 10 or 8)
						local kbStroke = Instance.new("UIStroke", frame6)
						kbStroke.Color = Color3.fromRGB(48, 50, 60)
						kbStroke.Thickness = 1
						instance2 = Instance.new("TextLabel", frame6)
						instance2.Size = UDim2.new(1, 0, 1, 0)
						instance2.BackgroundTransparency = 1
						instance2.Text = tbl17[arg4] and tbl17[arg4] ~= Enum.KeyCode.Unknown and _G._StrikeKeyName(tbl17[arg4]) or "None"
						v120 = frame6
						if arg8 then
							frame6.BackgroundTransparency = arg6 and 0 or 0.65
						end
						instance2.TextColor3 = color6
						instance2.Font = Enum.Font.GothamBold
						instance2.TextSize = fn33(11, 10)
						instance2.ZIndex = 10
						instance2.TextScaled = true
						local uiTextSizeConstraint = Instance.new("UITextSizeConstraint", instance2)
						uiTextSizeConstraint.MaxTextSize = fn33(11, 10)
						uiTextSizeConstraint.MinTextSize = 6
						frame6.ClipsDescendants = true
						if arg8 and arg6 then
							instance2.TextColor3 = Color3.fromRGB(0, 0, 0)
						end
						tbl25[arg4] = instance2
					end
					local function fn54()
						if not arg4 or not instance2 then
							return
						end
						v100 = arg4
						instance2.Text = "..."
						_G._StrikeBeginKeyCapture()
						local connection = nil
						connection = UserInputService.InputBegan:Connect(function(input)
							if v100 ~= arg4 then
								connection:Disconnect()
								return
							end
							if input.UserInputType ~= Enum.UserInputType.Keyboard and not strikeIsGamepadInput(input) then
								return
							end
							local keyCode = input.KeyCode
							if keyCode == Enum.KeyCode.Escape then
								instance2.Text = tbl17[arg4] ~= Enum.KeyCode.Unknown and _G._StrikeKeyName(tbl17[arg4]) or "None"
								v100 = nil
								_G._StrikeEndKeyCapture()
								connection:Disconnect()
								return
							end
							if keyCode == Enum.KeyCode.Backspace then
								tbl17[arg4] = Enum.KeyCode.Unknown
								instance2.Text = "None"
								v100 = nil
								_G._StrikeEndKeyCapture()
								connection:Disconnect()
								if _G.KRIXSaveNowInstant then
									pcall(_G.KRIXSaveNowInstant)
								end
								if _G.KRIXSaveNow then
									pcall(_G.KRIXSaveNow)
								end
								return
							end
							if keyCode == Enum.KeyCode.Unknown then
								return
							end
							adaptKeybindSteal(keyCode, arg4)
							tbl17[arg4] = keyCode
							instance2.Text = _G._StrikeKeyName(keyCode)
							if _G._StrikeRefreshAPKeys then
								pcall(_G._StrikeRefreshAPKeys)
							end
							v100 = nil
							_G._StrikeEndKeyCapture()
							connection:Disconnect()
							if _G.KRIXSaveNowInstant then
								pcall(_G.KRIXSaveNowInstant)
							end
							if _G.KRIXSaveNow then
								pcall(_G.KRIXSaveNow)
							end
						end)
					end
					local textButton2 = Instance.new("TextButton", v119)
					textButton2.Size = UDim2.new(1, 0, 1, 0)
					textButton2.BackgroundTransparency = 1
					textButton2.Text = ""
					textButton2.ZIndex = 8
					fn36(v119, textButton2)
					local flag29 = false
					local n33 = 0
					textButton2.MouseButton1Click:Connect(function()
						if not flag29 then
							fn53(not flag27)
							if _G.KRIXSaveNowInstant then
								pcall(_G.KRIXSaveNowInstant)
							end
							if _G.KRIXSaveNow then
								pcall(_G.KRIXSaveNow)
							end
						end
						flag29 = false
						n33 = 0
					end)
					textButton2.MouseButton2Click:Connect(fn54)
					textButton2.MouseButton1Down:Connect(function()
						flag29 = false
						n33 = tick()
						task.delay(0.6, function()
							if n33 > 0 and tick() - n33 >= 0.6 then
								flag29 = true
								fn54()
							end
						end)
					end)
					textButton2.MouseButton1Up:Connect(function()
						if tick() - n33 < 0.6 then
							n33 = 0
						end
					end)
					if instance2 then
						local instance3 = Instance.new("TextButton", instance2.Parent)
						instance3.Size = UDim2.new(1, 0, 1, 0)
						instance3.BackgroundTransparency = 1
						instance3.Text = ""
						instance3.ZIndex = 11
						instance3.MouseButton1Click:Connect(fn54)
						instance3.MouseButton2Click:Connect(fn54)
					end
					return fn53, v119
				end
				createFrame2 = function(arg, layoutOrder, arg2)
					local frame6 = Instance.new("Frame", arg)
					frame6.Size = UDim2.new(1, 0, 0, fn33(34, 30))
					frame6.BackgroundColor3 = color3
					frame6.BorderSizePixel = 0
					frame6.LayoutOrder = layoutOrder
					frame6.ZIndex = 4
					Instance.new("UICorner", frame6).CornerRadius = UDim.new(0, 10)
					local uiStroke = Instance.new("UIStroke", frame6)
					uiStroke.Color = Color3.fromRGB(34, 34, 40)
					uiStroke.Thickness = 1
					uiStroke.Transparency = 0.15
					fn38(frame6, arg2)
					return frame6
				end
				fn45 = function(arg, arg2, arg3, arg4, arg5)
					local v119 = fn37(arg, arg2)
					fn38(v119, arg3)
					arg5 = arg5 or 76
					local instance2 = Instance.new("Frame", v119)
					local kbHeight45 = fn33(22, 20)
					instance2.Size = UDim2.new(0, arg5, 0, kbHeight45)
					instance2.Position = UDim2.new(1, -(arg5 + 10), 0.5, -math.floor(kbHeight45 / 2))
					instance2.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
					instance2.BackgroundTransparency = 0
					instance2.BorderSizePixel = 0
					instance2.ZIndex = 9
					Instance.new("UICorner", instance2).CornerRadius = UDim.new(0, 8)
					local kbStroke45 = Instance.new("UIStroke", instance2)
					kbStroke45.Color = Color3.fromRGB(54, 56, 68)
					kbStroke45.Thickness = 1
					local textLabel = Instance.new("TextLabel", instance2)
					textLabel.Size = UDim2.new(1, -6, 1, 0)
					textLabel.Position = UDim2.new(0, 3, 0, 0)
					textLabel.BackgroundTransparency = 1
					textLabel.Text = tbl17[arg4] and tbl17[arg4] ~= Enum.KeyCode.Unknown and _G._StrikeKeyName(tbl17[arg4]) or "None"
					textLabel.TextColor3 = color6
					textLabel.Font = Enum.Font.GothamBold
					textLabel.TextSize = fn33(11, 10)
					textLabel.ZIndex = 10
					textLabel.TextScaled = false
					textLabel.TextTruncate = Enum.TextTruncate.AtEnd
					instance2.ClipsDescendants = true
					tbl25[arg4] = textLabel
					local function fn52()
						v100 = arg4
						textLabel.Text = "..."
						_G._StrikeBeginKeyCapture()
						local connection = nil
						connection = UserInputService.InputBegan:Connect(function(input)
							if v100 ~= arg4 then
								connection:Disconnect()
								return
							end
							if input.UserInputType ~= Enum.UserInputType.Keyboard and not strikeIsGamepadInput(input) then
								return
							end
							local keyCode = input.KeyCode
							if keyCode == Enum.KeyCode.Escape then
								textLabel.Text = tbl17[arg4] and tbl17[arg4] ~= Enum.KeyCode.Unknown and _G._StrikeKeyName(tbl17[arg4]) or "None"
								v100 = nil
								_G._StrikeEndKeyCapture()
								connection:Disconnect()
								return
							end
							if keyCode == Enum.KeyCode.Backspace then
								tbl17[arg4] = Enum.KeyCode.Unknown
								textLabel.Text = "None"
								v100 = nil
								_G._StrikeEndKeyCapture()
								connection:Disconnect()
								if _G._StrikeRefreshAPKeys then
									pcall(_G._StrikeRefreshAPKeys)
								end
								if _G.KRIXSaveNowInstant then
									pcall(_G.KRIXSaveNowInstant)
								end
								if _G.KRIXSaveNow then
									pcall(_G.KRIXSaveNow)
								end
								return
							end
							if keyCode == Enum.KeyCode.Unknown then
								return
							end
							adaptKeybindSteal(keyCode, arg4)
							tbl17[arg4] = keyCode
							textLabel.Text = _G._StrikeKeyName(keyCode)
							if _G._StrikeRefreshAPKeys then
								pcall(_G._StrikeRefreshAPKeys)
							end
							v100 = nil
							_G._StrikeEndKeyCapture()
							connection:Disconnect()
							if _G.KRIXSaveNowInstant then
								pcall(_G.KRIXSaveNowInstant)
							end
							if _G.KRIXSaveNow then
								pcall(_G.KRIXSaveNow)
							end
						end)
					end
					local textButton2 = Instance.new("TextButton", instance2)
					textButton2.Size = UDim2.new(1, 0, 1, 0)
					textButton2.BackgroundTransparency = 1
					textButton2.Text = ""
					textButton2.AutoButtonColor = false
					textButton2.ZIndex = 11
					textButton2.MouseButton1Click:Connect(fn52)
					textButton2.MouseButton2Click:Connect(fn52)
					return v119
				end
				fn46 = function(arg, arg2, arg3, arg4, arg5)
					local v119 = fn37(arg, arg2)
					fn38(v119, arg3)
					local v120 = fn51(v119, arg4)
					v120.FocusLost:Connect(function()
						if arg5 then
							arg5(v120.Text, v120)
						end
						if _G.KRIXSaveNowInstant then
							pcall(_G.KRIXSaveNowInstant)
						end
						if _G.KRIXSaveNow then
							pcall(_G.KRIXSaveNow)
						end
					end)
					return v120, v119
				end
				fn47 = function(arg, layoutOrder, text, arg2, arg3, arg4)
					local frame6 = Instance.new("Frame", arg)
					frame6.Size = UDim2.new(1, 0, 0, fn33(34, 30))
					frame6.BackgroundColor3 = color3
					frame6.BorderSizePixel = 0
					frame6.LayoutOrder = layoutOrder
					frame6.ZIndex = 4
					Instance.new("UICorner", frame6).CornerRadius = UDim.new(0, 10)
					local uiStroke = Instance.new("UIStroke", frame6)
					uiStroke.Color = Color3.fromRGB(34, 34, 40)
					uiStroke.Thickness = 1
					uiStroke.Transparency = 0.15
					local textLabel = Instance.new("TextLabel", frame6)
					textLabel.Size = UDim2.new(0.5, 0, 0, 16)
					textLabel.Position = UDim2.new(0, 11, 0.5, -8)
					textLabel.BackgroundTransparency = 1
					textLabel.Text = text
					textLabel.TextColor3 = color6
					textLabel.Font = Enum.Font.GothamBold
					textLabel.TextSize = fn33(11, 10)
					textLabel.TextXAlignment = Enum.TextXAlignment.Left
					textLabel.TextTruncate = Enum.TextTruncate.AtEnd
					textLabel.ZIndex = 5
					local pillBtn = Instance.new("TextButton", frame6)
					pillBtn.Size = UDim2.new(0, fn33(104, 92), 0, fn33(22, 20))
					pillBtn.Position = UDim2.new(1, -fn33(114, 102), 0.5, -fn33(11, 10))
					pillBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
					pillBtn.BorderSizePixel = 0
					pillBtn.AutoButtonColor = false
					pillBtn.Text = ""
					pillBtn.ZIndex = 7
					Instance.new("UICorner", pillBtn).CornerRadius = UDim.new(0, 8)
					local pillStroke = Instance.new("UIStroke", pillBtn)
					pillStroke.Color = Color3.fromRGB(40, 42, 50)
					pillStroke.Thickness = 1
					pillStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					local noArrow = (text == "Intro Song" or text == "Custom Sky" or text == "Anim Pack")
					local instance2 = Instance.new("TextLabel", pillBtn)
					instance2.Size = noArrow and UDim2.new(1, -12, 1, 0) or UDim2.new(1, -20, 1, 0)
					instance2.Position = UDim2.new(0, 6, 0, 0)
					instance2.BackgroundTransparency = 1
					instance2.Text = tostring(arg2)
					instance2.TextColor3 = Color3.fromRGB(235, 236, 240)
					instance2.Font = Enum.Font.GothamBold
					instance2.TextSize = fn33(10, 9)
					instance2.TextXAlignment = Enum.TextXAlignment.Center
					instance2.TextTruncate = Enum.TextTruncate.AtEnd
					instance2.ZIndex = 8
					if not noArrow then
						local arrowLbl = Instance.new("TextLabel", pillBtn)
						arrowLbl.Size = UDim2.new(0, 12, 1, 0)
						arrowLbl.Position = UDim2.new(1, -15, 0, 0)
						arrowLbl.BackgroundTransparency = 1
						arrowLbl.Text = utf8.char(9660)
						arrowLbl.TextColor3 = Color3.fromRGB(190, 194, 204)
						arrowLbl.Font = Enum.Font.GothamBold
						arrowLbl.TextSize = 9
						arrowLbl.ZIndex = 8
					end
					local function fn52(arg5)
						local curText = instance2.Text:upper()
						local n33 = 1
						for i, v120 in ipairs(arg3) do
							if tostring(v120):upper() == curText then
								n33 = i
								break
							end
						end
						local nextIdx = (n33 - 1 + arg5) % #arg3 + 1
						local nextVal = arg3[nextIdx]
						instance2.Text = tostring(nextVal)
						if arg4 then
							arg4(nextVal)
						end
						if _G.KRIXSaveNowInstant then
							pcall(_G.KRIXSaveNowInstant)
						end
						if _G.KRIXSaveNow then
							pcall(_G.KRIXSaveNow)
						end
					end
					pillBtn.MouseButton1Click:Connect(function()
						fn52(1)
					end)
					pillBtn.MouseButton2Click:Connect(function()
						fn52(-1)
					end)
					return instance2
				end
				fn48("Speed", 1)
				fn48("Steal", 2)
				fn48("Combat", 3)
				fn48("Visual", 4)
				fn48("Settings", 5)
				Movement = fn49("Combat")
				local Combat = Instance.new("Frame")
				Combat.Name = "CombatHidden"
				Combat.Visible = false
				Steal = fn49("Steal")
				local Speed = fn49("Speed")
				Visual = fn49("Visual")
				v101 = Speed
				Settings = fn49("Settings")
				for k, v119 in pairs(tbl27) do
					v119.MouseButton1Click:Connect(function()
						local tabPop = v119:FindFirstChild("TabPop")
						if not tabPop then
							local uiScale = Instance.new("UIScale", v119)
							uiScale.Name = "TabPop"
							tabPop = uiScale
						end
						tabPop.Scale = 0.88
						local tbl29 = { Scale = 1 }
						TweenService:Create(tabPop, TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out), tbl29):Play()
						fn50(k)
					end)
				end
				v102 = nil
				v103 = nil
				v104 = nil
				local v119 = nil
				local v120 = nil
				local v121 = nil
				createFrame(Speed, "SPEED CONFIGURATION", 8)
				local function fn52(arg)
					return arg == math.floor(arg) and tostring(math.floor(arg)) or string.format("%.1f", arg)
				end
				local function strikeApplyLaggerSpeed()
					strikeSpd.Lagger()
				end
				_G._StrikeApplyLaggerSpeed = strikeApplyLaggerSpeed
				local function strikeApplyDesyncSpeed()
					strikeSpd.Custom()
				end
				_G._StrikeApplyDesyncSpeed = strikeApplyDesyncSpeed
				local function strikeApplyNormalSpeed()
					strikeSpd.Normal()
				end
				_G._StrikeApplyNormalSpeed = strikeApplyNormalSpeed
				local function fn53(arg, layoutOrder, text, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
					local frame6 = Instance.new("Frame", arg)
					frame6.Size = UDim2.new(1, 0, 0, fn33(46, 44))
					frame6.BackgroundColor3 = color3
					frame6.BorderSizePixel = 0
					frame6.LayoutOrder = layoutOrder
					frame6.ZIndex = 4
					Instance.new("UICorner", frame6).CornerRadius = UDim.new(0, 12)
					local instance2 = Instance.new("UIStroke", frame6)
					instance2.Color = Color3.fromRGB(38, 38, 38)
					instance2.Thickness = 1
					instance2.Transparency = 0.5
					local textLabel = Instance.new("TextLabel", frame6)
					textLabel.Size = UDim2.new(1, -148, 0, 18)
					textLabel.Position = UDim2.new(0, 10, 0.5, -9)
					textLabel.BackgroundTransparency = 1
					textLabel.Text = text
					textLabel.TextColor3 = color6
					textLabel.Font = Enum.Font.GothamBold
					textLabel.TextSize = fn33(12, 11)
					textLabel.TextXAlignment = Enum.TextXAlignment.Left
					textLabel.TextTruncate = Enum.TextTruncate.AtEnd
					textLabel.ZIndex = 5
					local frame7 = Instance.new("Frame", frame6)
					frame7.Name = "StrikeSpeedSpine"
					frame7.Size = UDim2.new(0, 3, 0, 22)
					frame7.Visible = false
					frame7.Position = UDim2.new(0, 6, 0.5, -11)
					frame7.BackgroundColor3 = _G._StrikeAccent or color
					frame7.BorderSizePixel = 0
					frame7.ZIndex = 6
					Instance.new("UICorner", frame7).CornerRadius = UDim.new(1, 0)
					local function fn54(arg10, arg11, arg12, arg13)
						local frame8 = Instance.new("Frame", frame6)
						frame8.Name = "StrikeSpeedChip"
						frame8.Size = UDim2.new(0, 42, 0, 26)
						frame8.Position = UDim2.new(1, arg10, 0.5, -13)
						frame8.BackgroundColor3 = color2
						frame8.BorderSizePixel = 0
						frame8.ZIndex = 6
						Instance.new("UICorner", frame8).CornerRadius = UDim.new(0, 8)
						local uiStroke = Instance.new("UIStroke", frame8)
						uiStroke.Color = color
						uiStroke.Thickness = 1
						uiStroke.Transparency = 0.5
						uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
						local chipBar = Instance.new("Frame", frame8)
						chipBar.Name = "StrikeSpeedChipBar"
						chipBar.AnchorPoint = Vector2.new(0.5, 1)
						chipBar.Position = UDim2.new(0.5, 0, 1, -2)
						chipBar.Size = UDim2.new(0, 18, 0, 2)
						chipBar.BackgroundColor3 = _G._StrikeAccent or color
						chipBar.BorderSizePixel = 0
						chipBar.Visible = false
						chipBar.ZIndex = 7
						Instance.new("UICorner", chipBar).CornerRadius = UDim.new(1, 0)
						fn39(frame8)
						local textBox = Instance.new("TextBox", frame8)
						textBox.Size = UDim2.new(1, 0, 1, 0)
						textBox.Position = UDim2.new(0, 0, 0, 0)
						textBox.BackgroundTransparency = 1
						textBox.Text = type(arg11) == "number" and arg11 == math.floor(arg11) and tostring(math.floor(arg11)) or tostring(arg11)
						textBox.TextColor3 = color6
						textBox.Font = Enum.Font.GothamBold
						textBox.TextSize = fn33(12, 10)
						textBox.TextXAlignment = Enum.TextXAlignment.Center
						textBox.ClearTextOnFocus = false
						textBox.ZIndex = 7
						textBox.FocusLost:Connect(function()
							if arg13 then
								arg13(textBox.Text, textBox)
							end
							if _G.KRIXSaveNow then
								_G.KRIXSaveNow()
							end
						end)
						return textBox, uiStroke, frame8, chipBar
					end
					local v122, v123, chipCarry, barCarry = fn54(-50, arg6(), "carry", function(arg10, arg11)
						local num = tonumber(arg10)
						if num then
							arg7(num)
							arg11.Text = num == math.floor(num) and tostring(math.floor(num)) or string.format("%.1f", num)
							if _G.KRIXSaveNow then
								pcall(_G.KRIXSaveNow)
							end
						else
							local v122 = arg6()
							arg11.Text = v122 == math.floor(v122) and tostring(math.floor(v122)) or string.format("%.1f", v122)
						end
					end)
					local v124, v125, chipNormal, barNormal = fn54(-96, arg4(), "normal", function(arg10, arg11)
						local num = tonumber(arg10)
						if num then
							arg5(num)
							arg11.Text = num == math.floor(num) and tostring(math.floor(num)) or string.format("%.1f", num)
							if _G.KRIXSaveNow then
								pcall(_G.KRIXSaveNow)
							end
						else
							local v124 = arg4()
							arg11.Text = v124 == math.floor(v124) and tostring(math.floor(v124)) or string.format("%.1f", v124)
						end
					end)
					local textButton2 = Instance.new("TextButton", frame6)
					textButton2.Size = UDim2.new(1, 0, 1, 0)
					textButton2.BackgroundTransparency = 1
					textButton2.Position = UDim2.new(0, 0, 0, 0)
					textButton2.Text = ""
					textButton2.AutoButtonColor = false
					textButton2.ZIndex = 4
					local function fn55(arg10, arg11)
						local activeAcc = typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent or color
						local rowFillOn = activeAcc:Lerp(Color3.fromRGB(16, 17, 24), 0.84)
						local chipFillOn = activeAcc:Lerp(Color3.fromRGB(16, 17, 24), 0.72)
						local barCol = strikeIsNeutralWhite(activeAcc) and Color3.fromRGB(220, 224, 234) or activeAcc:Lerp(Color3.fromRGB(255, 255, 255), 0.22)
						if arg10 then
							TweenService:Create(frame6, TweenInfo.new(0.15), { BackgroundColor3 = rowFillOn }):Play()
							TweenService:Create(instance2, TweenInfo.new(0.18), { Transparency = 0.25, Color = activeAcc, Thickness = 1.6 }):Play()
							TweenService:Create(textLabel, TweenInfo.new(0.15), { Position = UDim2.new(0, 15, 0.5, -9), TextColor3 = Color3.fromRGB(255, 255, 255) }):Play()
						else
							TweenService:Create(frame6, TweenInfo.new(0.15), { BackgroundColor3 = color3 }):Play()
							TweenService:Create(instance2, TweenInfo.new(0.18), { Transparency = 0.5, Color = Color3.fromRGB(38, 38, 38), Thickness = 1 }):Play()
							TweenService:Create(textLabel, TweenInfo.new(0.15), { Position = UDim2.new(0, 10, 0.5, -9), TextColor3 = color6 }):Play()
						end
						frame7.BackgroundColor3 = barCol
						frame7.Visible = arg10 and true or false
						local function fn56(arg12, chipBox, chipBar, boxInput, arg13)
							if arg12 then
								TweenService:Create(arg12, TweenInfo.new(0.15), { Color = arg13 and activeAcc or Color3.fromRGB(58, 60, 72), Transparency = arg13 and 0.08 or 0.55, Thickness = arg13 and 1.6 or 1 }):Play()
							end
							if chipBox then
								TweenService:Create(chipBox, TweenInfo.new(0.15), { BackgroundColor3 = arg13 and chipFillOn or color2 }):Play()
							end
							if chipBar then
								chipBar.BackgroundColor3 = barCol
								chipBar.Visible = arg13 == true
							end
							if boxInput then
								boxInput.TextColor3 = arg13 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(190, 194, 206)
							end
						end
						fn56(v125, chipNormal, barNormal, v124, arg10 and not arg11)
						fn56(v123, chipCarry, barCarry, v122, arg10 and arg11 == true)
					end
					local instance3 = Instance.new("Frame", frame6)
					instance3.Size = UDim2.new(0, 38, 0, 24)
					instance3.Position = UDim2.new(1, -138, 0.5, -12)
					instance3.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
					instance3.BackgroundTransparency = 0
					local spdKbStroke = Instance.new("UIStroke", instance3)
					spdKbStroke.Color = Color3.fromRGB(48, 50, 60)
					spdKbStroke.Thickness = 1
					instance3.BorderSizePixel = 0
					instance3.ZIndex = 6
					Instance.new("UICorner", instance3).CornerRadius = UDim.new(0, 8)
					if arg3 and not tbl17[arg3] then
						if arg3 == "NormalSpeed" then
							tbl17[arg3] = Enum.KeyCode.K
						elseif arg3 == "LaggerSpeed" then
							tbl17[arg3] = Enum.KeyCode.B
						elseif arg3 == "DesyncSpeed" then
							tbl17[arg3] = Enum.KeyCode.N
						end
					end
					local instance4 = Instance.new("TextLabel", instance3)
					instance4.Size = UDim2.new(1, 0, 1, 0)
					instance4.BackgroundTransparency = 1
					instance4.Text = tbl17[arg3] and tbl17[arg3] ~= Enum.KeyCode.Unknown and _G._StrikeKeyName(tbl17[arg3]) or "None"
					instance4.TextColor3 = color6
					instance4.Font = Enum.Font.GothamBold
					instance4.TextSize = 12
					instance4.ZIndex = 9
					instance4.TextScaled = true
					local uiTextSizeConstraint = Instance.new("UITextSizeConstraint", instance4)
					uiTextSizeConstraint.MaxTextSize = 12
					uiTextSizeConstraint.MinTextSize = 6
					instance3.ClipsDescendants = true
					tbl25[arg3] = instance4
					local instance5 = Instance.new("TextButton", instance3)
					instance5.Size = UDim2.new(1, 4, 1, 4)
					instance5.Position = UDim2.new(0, -2, 0, -2)
					instance5.BackgroundTransparency = 1
					instance5.Text = ""
					instance5.ZIndex = 10
					instance5.AutoButtonColor = false
					local function fn56()
						v100 = arg3
						_G._StrikeBeginKeyCapture()
						instance4.Text = "..."
						local connection = nil
						connection = UserInputService.InputBegan:Connect(function(input)
							if v100 ~= arg3 then
								connection:Disconnect()
								return
							end
							if input.UserInputType ~= Enum.UserInputType.Keyboard and not strikeIsGamepadInput(input) then
								return
							end
							local keyCode = input.KeyCode
							if keyCode == Enum.KeyCode.Escape then
								instance4.Text = tbl17[arg3] ~= Enum.KeyCode.Unknown and _G._StrikeKeyName(tbl17[arg3]) or "None"
								v100 = nil
								_G._StrikeEndKeyCapture()
								connection:Disconnect()
								return
							end
							if keyCode == Enum.KeyCode.Backspace then
								tbl17[arg3] = Enum.KeyCode.Unknown
								instance4.Text = "None"
								v100 = nil
								_G._StrikeEndKeyCapture()
								connection:Disconnect()
								if _G._StrikeRefreshAPKeys then
									pcall(_G._StrikeRefreshAPKeys)
								end
								if _G.KRIXSaveNowInstant then
									pcall(_G.KRIXSaveNowInstant)
								end
								if _G.KRIXSaveNow then
									pcall(_G.KRIXSaveNow)
								end
								if fn31 then
									pcall(fn31)
								end
								return
							end
							if keyCode == Enum.KeyCode.Unknown then
								return
							end
							adaptKeybindSteal(keyCode, arg3)
							tbl17[arg3] = keyCode
							instance4.Text = _G._StrikeKeyName(keyCode)
							if _G._StrikeRefreshAPKeys then
								pcall(_G._StrikeRefreshAPKeys)
							end
							v100 = nil
							_G._StrikeEndKeyCapture()
							connection:Disconnect()
							if _G.KRIXSaveNowInstant then
								pcall(_G.KRIXSaveNowInstant)
							end
							if _G.KRIXSaveNow then
								pcall(_G.KRIXSaveNow)
							end
							if fn31 then
								pcall(fn31)
							end
						end)
					end
					local flag27 = false
					local n33 = 0
					textButton2.MouseButton1Click:Connect(function()
						if not flag27 then
							local flag28 = not (arg8 and arg8() or false)
							if arg9 then
								arg9(flag28)
							end
						end
						flag27 = false
						n33 = 0
					end)
					textButton2.MouseButton2Click:Connect(fn56)
					textButton2.MouseButton1Down:Connect(function()
						flag27 = false
						n33 = tick()
						task.delay(0.6, function()
							if n33 > 0 and tick() - n33 >= 0.6 then
								flag27 = true
								fn56()
							end
						end)
					end)
					textButton2.MouseButton1Up:Connect(function()
						if tick() - n33 < 0.6 then
							n33 = 0
						end
					end)
					instance5.MouseButton1Click:Connect(fn56)
					return fn55, v122, v124
				end
				local laggerSpeed2
				laggerSpeed2, v105, v106 = fn53(Speed, 12, "Lagger Speed", "use again lagger", "LaggerSpeed", function()
					return _G.LaggerSpeed_Normal
				end, function(arg)
					strikeSpd.SetMethodValue("LaggerSpeed_Normal", math.clamp(arg, 1, 9999))
					strikeSpd.Refresh()
					if _G.KRIXSaveNow then
						_G.KRIXSaveNow()
					end
				end, function()
					return _G.LaggerSpeed_Carry
				end, function(arg)
					strikeSpd.SetMethodValue("LaggerSpeed_Carry", math.clamp(arg, 1, 9999))
					strikeSpd.Refresh()
					if _G.KRIXSaveNow then
						_G.KRIXSaveNow()
					end
				end, function()
					return strikeSpd.family == "lagger"
				end, function(arg)
					strikeApplyLaggerSpeed(arg)
				end)
				local normalSpeed
				normalSpeed, v109, v110 = fn53(Speed, 10, "Normal Speed", "use normal speed", "NormalSpeed", function()
					return _G.NormalSpeed_Normal
				end, function(arg)
					strikeSpd.SetMethodValue("NormalSpeed_Normal", math.clamp(arg, 0.1, 100))
					strikeSpd.Refresh()
					if _G.KRIXSaveNow then
						_G.KRIXSaveNow()
					end
				end, function()
					return _G.NormalSpeed_Carry
				end, function(arg)
					strikeSpd.SetMethodValue("NormalSpeed_Carry", math.clamp(arg, 0.1, 9999))
					strikeSpd.Refresh()
					if _G.KRIXSaveNow then
						_G.KRIXSaveNow()
					end
				end, function()
					return strikeSpd.family == "normal"
				end, function(arg)
					strikeApplyNormalSpeed(arg)
				end)
				tbl21.LaggerSpeed = laggerSpeed2
				strikeSpd.Refresh = function()
					local v122, v123 = strikeSpd.Values()
					baseNormal = v122
					baseCarry = v123
					laggerSpeed = tonumber(_G.LaggerSpeed_Normal) or laggerSpeed
					_G.NormalSpeedActive = strikeSpd.family == "normal"
					_G.LaggerSpeedActive = strikeSpd.family == "lagger"
					_G.DesyncSpeedActive = false
					if normalSpeed then
						pcall(normalSpeed, _G.NormalSpeedActive, strikeSpd.carry)
					end
					if laggerSpeed2 then
						pcall(laggerSpeed2, _G.LaggerSpeedActive, strikeSpd.carry)
					end
					if v102 then
						v102.Text = fn52(baseNormal)
					end
					if v103 then
						v103.Text = fn52(baseCarry)
					end
					if v104 then
						v104.Text = fn52(laggerSpeed)
					end
					if v119 then
						pcall(nil, strikeSpd.carry)
					end
					if v120 then
						pcall(nil, strikeSpd.family == "lagger")
					end
					if v121 then
						local str11 = strikeSpd.family == "lagger" and "Lagger" or strikeSpd.family == "custom" and "Custom" or "Normal"
						v121.Text = strikeSpd.carry and str11 .. " Carry" or str11
					end
					if _G._StrikeSyncMobileSpeedBtns then
						pcall(_G._StrikeSyncMobileSpeedBtns)
					end
				end
				_G._StrikeRefreshSpeedModes = strikeSpd.Refresh
				_G._StrikeRefreshSpeedModes = strikeSpd.Refresh
				_G._StrikeRefreshSpeedInputs = function()
					local function fn54(arg)
						local v122 = "number"
						if type(arg) ~= v122 then
							return ""
						end
						return arg == math.floor(arg) and tostring(math.floor(arg)) or string.format("%.1f", arg)
					end
					if v106 then
						v106.Text = fn54(_G.LaggerSpeed_Normal)
					end
					if v105 then
						v105.Text = fn54(_G.LaggerSpeed_Carry)
					end
					if v108 then
						v108.Text = fn54(_G.DesyncSpeed_Normal)
					end
					if v107 then
						v107.Text = fn54(_G.DesyncSpeed_Carry)
					end
					if v110 then
						v110.Text = fn54(_G.NormalSpeed_Normal)
					end
					if v109 then
						v109.Text = fn54(_G.NormalSpeed_Carry)
					end
				end
				strikeSpd.Refresh()
				_G._StrikeSpeedMethod = _G._StrikeSpeedMethod == "V2" and "V2" or "V1"
				local speedChangeMethod = createFrame2(Speed, 9, "Speed Change")
				local tbl29 = {}
				local v122 = fn33(46, 40)
				local v123 = 24
				local tbl30 = { "V1", "V2" }
				local n33 = #tbl30 * v122 + (#tbl30 - 1) * 6
				local textLabel = speedChangeMethod:FindFirstChildOfClass("TextLabel")
				if textLabel then
					textLabel.Size = UDim2.new(1, -(n33 + 30), 0, 16)
					textLabel.TextTruncate = Enum.TextTruncate.AtEnd
				end
				local function strikeRefreshSpeedMethod()
					local activeAccent = _G._StrikeAccent or color
					for k, v124 in pairs(tbl29) do
						local flag27 = k == _G._StrikeSpeedMethod
						TweenService:Create(v124, TweenInfo.new(0.15), {
							BackgroundColor3 = flag27 and activeAccent or Color3.fromRGB(30, 30, 30),
							TextColor3 = flag27 and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(165, 165, 170),
						}):Play()
					end
				end
				for i, v124 in ipairs(tbl30) do
					local textButton2 = Instance.new("TextButton", speedChangeMethod)
					textButton2.Size = UDim2.new(0, v122, 0, v123)
					textButton2.Position = UDim2.new(1, -(n33 + 12) + (i - 1) * (v122 + 6), 0.5, -v123 / 2)
					textButton2.BackgroundColor3 = color4
					textButton2.BorderSizePixel = 0
					textButton2.AutoButtonColor = false
					textButton2.Text = v124
					textButton2.TextColor3 = color7
					textButton2.Font = Enum.Font.GothamBold
					textButton2.TextSize = fn33(11, 10)
					textButton2.ZIndex = 5
					Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 8)
					tbl29[v124] = textButton2
					textButton2.MouseButton1Click:Connect(function()
						_G._StrikeSpeedMethod = v124
						strikeSpd.SyncFromMethod(v124)
						strikeSpd.Refresh()
						strikeRefreshSpeedMethod()
						if _G.KRIXSaveNowInstant then
							pcall(_G.KRIXSaveNowInstant)
						end
						if _G.KRIXSaveNow then
							pcall(_G.KRIXSaveNow)
						end
					end)
				end
				_G._StrikeRefreshSpeedMethod = function()
					strikeSpd.SyncFromMethod(strikeSpd.Method())
					strikeRefreshSpeedMethod()
				end
				strikeSpd.SyncFromMethod(strikeSpd.Method())
				strikeRefreshSpeedMethod()
				tbl21.NormalSpeed = normalSpeed
				if _G._StrikeAutoSpeedMode == "On Carry" then
					_G._StrikeAutoSpeedMode = "On Pick Up"
				end
				if _G._StrikeAutoSpeedMode ~= "On Pick Up" and _G._StrikeAutoSpeedMode ~= "Soft Steal" then
					_G._StrikeAutoSpeedMode = "On Pick Up"
				end
				_G._StrikeAutoSpeedRange = math.clamp(math.floor((tonumber(_G._StrikeAutoSpeedRange) or 15) + 0.5), 1, 100)
				_G._StrikeAutoSpeedOn = _G._StrikeAutoSpeedOn or false
				local v124 = fn44(Speed, 16, "Auto Speed", "", nil, _G._StrikeAutoSpeedOn, function(strikeAutoSpeedOn)
					_G._StrikeAutoSpeedOn = strikeAutoSpeedOn
					if _G.KRIXSaveNow then
						_G.KRIXSaveNow()
					end
				end)
				tbl21.AutoSpeed = v124

				local autoModeCard = Instance.new("Frame", Speed)
				autoModeCard.Size = UDim2.new(1, 0, 0, fn33(84, 78))
				autoModeCard.BackgroundColor3 = color3
				autoModeCard.BorderSizePixel = 0
				autoModeCard.LayoutOrder = 17
				autoModeCard.ZIndex = 4
				Instance.new("UICorner", autoModeCard).CornerRadius = UDim.new(0, 10)
				local autoModeStroke = Instance.new("UIStroke", autoModeCard)
				autoModeStroke.Color = Color3.fromRGB(34, 34, 40)
				autoModeStroke.Thickness = 1
				autoModeStroke.Transparency = 0.15
				autoModeCard.MouseEnter:Connect(function()
					TweenService:Create(autoModeStroke, TweenInfo.new(0.15), { Color = Color3.fromRGB(58, 60, 70) }):Play()
				end)
				autoModeCard.MouseLeave:Connect(function()
					TweenService:Create(autoModeStroke, TweenInfo.new(0.15), { Color = Color3.fromRGB(34, 34, 40) }):Play()
				end)

				local autoModeTitle = Instance.new("TextLabel", autoModeCard)
				autoModeTitle.Size = UDim2.new(1, -22, 0, 16)
				autoModeTitle.Position = UDim2.new(0, 11, 0, 7)
				autoModeTitle.BackgroundTransparency = 1
				autoModeTitle.Text = "Mode"
				autoModeTitle.TextColor3 = color6
				autoModeTitle.Font = Enum.Font.GothamBold
				autoModeTitle.TextSize = fn33(11, 10)
				autoModeTitle.TextXAlignment = Enum.TextXAlignment.Left
				autoModeTitle.ZIndex = 5

				local autoModeBtns = {}
				local autoModeDesc = Instance.new("TextLabel", autoModeCard)
				autoModeDesc.Size = UDim2.new(1, -22, 0, 15)
				autoModeDesc.Position = UDim2.new(0, 11, 0, fn33(62, 57))
				autoModeDesc.BackgroundTransparency = 1
				autoModeDesc.Text = "Switches to Carry near enemy podiums."
				autoModeDesc.TextColor3 = Color3.fromRGB(145, 148, 158)
				autoModeDesc.Font = Enum.Font.Gotham
				autoModeDesc.TextSize = fn33(9.5, 9)
				autoModeDesc.TextXAlignment = Enum.TextXAlignment.Left
				autoModeDesc.TextTruncate = Enum.TextTruncate.AtEnd
				autoModeDesc.ZIndex = 5

				local softRangeCard = Instance.new("Frame", Speed)
				softRangeCard.Size = UDim2.new(1, 0, 0, fn33(48, 44))
				softRangeCard.BackgroundColor3 = color3
				softRangeCard.BorderSizePixel = 0
				softRangeCard.LayoutOrder = 18
				softRangeCard.ZIndex = 4
				Instance.new("UICorner", softRangeCard).CornerRadius = UDim.new(0, 10)
				local softRangeStroke = Instance.new("UIStroke", softRangeCard)
				softRangeStroke.Color = Color3.fromRGB(34, 34, 40)
				softRangeStroke.Thickness = 1
				softRangeStroke.Transparency = 0.15
				softRangeCard.MouseEnter:Connect(function()
					TweenService:Create(softRangeStroke, TweenInfo.new(0.15), { Color = Color3.fromRGB(58, 60, 70) }):Play()
				end)
				softRangeCard.MouseLeave:Connect(function()
					TweenService:Create(softRangeStroke, TweenInfo.new(0.15), { Color = Color3.fromRGB(34, 34, 40) }):Play()
				end)

				local softRangeTitle = Instance.new("TextLabel", softRangeCard)
				softRangeTitle.Size = UDim2.new(1, -78, 0, 15)
				softRangeTitle.Position = UDim2.new(0, 11, 0, fn33(8, 7))
				softRangeTitle.BackgroundTransparency = 1
				softRangeTitle.Text = "Soft Steal Range"
				softRangeTitle.TextColor3 = color6
				softRangeTitle.Font = Enum.Font.GothamBold
				softRangeTitle.TextSize = fn33(11, 10)
				softRangeTitle.TextXAlignment = Enum.TextXAlignment.Left
				softRangeTitle.ZIndex = 5

				local softRangeSub = Instance.new("TextLabel", softRangeCard)
				softRangeSub.Size = UDim2.new(1, -78, 0, 13)
				softRangeSub.Position = UDim2.new(0, 11, 0, fn33(25, 23))
				softRangeSub.BackgroundTransparency = 1
				softRangeSub.Text = "1-100 studs " .. utf8.char(183) .. " Soft Steal only"
				softRangeSub.TextColor3 = Color3.fromRGB(130, 134, 144)
				softRangeSub.Font = Enum.Font.Gotham
				softRangeSub.TextSize = fn33(9.5, 8.5)
				softRangeSub.TextXAlignment = Enum.TextXAlignment.Left
				softRangeSub.TextTruncate = Enum.TextTruncate.AtEnd
				softRangeSub.ZIndex = 5

				local softRangeBox = Instance.new("TextBox", softRangeCard)
				softRangeBox.Size = UDim2.new(0, fn33(50, 46), 0, fn33(26, 24))
				softRangeBox.Position = UDim2.new(1, -fn33(60, 56), 0.5, -fn33(13, 12))
				softRangeBox.BackgroundColor3 = color4
				softRangeBox.BorderSizePixel = 0
				softRangeBox.Text = tostring(_G._StrikeAutoSpeedRange)
				softRangeBox.TextColor3 = color6
				softRangeBox.Font = Enum.Font.GothamBlack
				softRangeBox.TextSize = fn33(12, 11)
				softRangeBox.ClearTextOnFocus = false
				softRangeBox.ZIndex = 6
				Instance.new("UICorner", softRangeBox).CornerRadius = UDim.new(0, 8)
				local softRangeBoxStroke = Instance.new("UIStroke", softRangeBox)
				softRangeBoxStroke.Color = Color3.fromRGB(40, 42, 50)
				softRangeBoxStroke.Thickness = 1
				softRangeBoxStroke.Transparency = 0.25
				softRangeBoxStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

				local function refreshAutoModeUI()
					if _G._StrikeAutoSpeedMode ~= "On Pick Up" and _G._StrikeAutoSpeedMode ~= "Soft Steal" then
						_G._StrikeAutoSpeedMode = "On Pick Up"
					end
					local activeAccent = _G._StrikeAccent or color
					local curMode = _G._StrikeAutoSpeedMode
					for label, btn in pairs(autoModeBtns) do
						local isOn = (label == curMode)
						TweenService:Create(btn, TweenInfo.new(0.15), {
							BackgroundColor3 = isOn and activeAccent or Color3.fromRGB(24, 26, 32),
							TextColor3 = isOn and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(165, 168, 178),
						}):Play()
					end
					autoModeDesc.Text = (curMode == "Soft Steal") and "Switches to Carry near enemy podiums." or "Switches to Carry on brainrot pick up."
					local isSoft = (curMode == "Soft Steal")
					softRangeTitle.TextTransparency = isSoft and 0 or 0.25
					softRangeSub.TextTransparency = isSoft and 0 or 0.35
					softRangeBox.TextTransparency = isSoft and 0 or 0.35
				end

				for idx, modeName in ipairs({ "On Pick Up", "Soft Steal" }) do
					local modeBtn = Instance.new("TextButton", autoModeCard)
					modeBtn.Size = UDim2.new(0.5, -14, 0, fn33(28, 25))
					modeBtn.Position = (idx == 1) and UDim2.new(0, 10, 0, fn33(28, 26)) or UDim2.new(0.5, 4, 0, fn33(28, 26))
					modeBtn.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
					modeBtn.BorderSizePixel = 0
					modeBtn.AutoButtonColor = false
					modeBtn.Text = modeName
					modeBtn.TextColor3 = Color3.fromRGB(165, 168, 178)
					modeBtn.Font = Enum.Font.GothamBold
					modeBtn.TextSize = fn33(11, 10)
					modeBtn.ZIndex = 5
					Instance.new("UICorner", modeBtn).CornerRadius = UDim.new(0, 8)
					autoModeBtns[modeName] = modeBtn
					modeBtn.MouseButton1Click:Connect(function()
						_G._StrikeAutoSpeedMode = modeName
						refreshAutoModeUI()
						if _G.KRIXSaveNowInstant then
							pcall(_G.KRIXSaveNowInstant)
						end
						if _G.KRIXSaveNow then
							pcall(_G.KRIXSaveNow)
						end
					end)
				end

				softRangeBox.FocusLost:Connect(function()
					local parsed = tonumber((tostring(softRangeBox.Text):gsub(",", "."):match("%-?%d+%.?%d*") or ""))
					local nextRange = math.clamp(math.floor((parsed or _G._StrikeAutoSpeedRange or 15) + 0.5), 1, 100)
					_G._StrikeAutoSpeedRange = nextRange
					softRangeBox.Text = tostring(nextRange)
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end)

				_G._StrikeRefreshAutoSpeedRange = function()
					local nextRange = math.clamp(math.floor((tonumber(_G._StrikeAutoSpeedRange) or 15) + 0.5), 1, 100)
					_G._StrikeAutoSpeedRange = nextRange
					if softRangeBox and softRangeBox.Parent then
						softRangeBox.Text = tostring(nextRange)
					end
				end
				_G._StrikeRefreshAutoSpeedMode = function()
					refreshAutoModeUI()
					if _G._StrikeRefreshAutoSpeedRange then
						pcall(_G._StrikeRefreshAutoSpeedRange)
					end
				end
				refreshAutoModeUI()
			end
			_aimRows = {}
			_aimNormalRows = {}
			_aimBypassRows = {}
			_aimPanels = {}
			_G._StrikeAimbotDropdownOpen = false
			do
				local mAim = type(_G._VezyBatAimbotMode) == "string" and _G._VezyBatAimbotMode:upper() or ""
				_G._VezyBatAimbotMode = (mAim == "V2") and "V2" or "V1"
			end
			if _G._StrikeAimbotAutoSwing == nil then
				_G._StrikeAimbotAutoSwing = true
			end
			_tpRows = {}
			_tpPanels = {}
			_G._StrikeRemoveCamShake = _G._StrikeRemoveCamShake or false
			createFrame(Movement, "TP BAT", 30)
			do
				local removeCameraShake, v112 = fn44(Movement, 34, "Remove Camera Shake", "", nil, _G._StrikeRemoveCamShake, function(strikeRemoveCamShake)
					_G._StrikeRemoveCamShake = strikeRemoveCamShake
					if _G.KRIXSaveNow then
						_G.KRIXSaveNow()
					end
				end)
				sCamShake = removeCameraShake
				_camShakeRow = v112
			end
			tbl21.RemoveCamShake = sCamShake
			_camShakeRow.Visible = false
			table.insert(_tpRows, _camShakeRow)
			_G._StrikeTpBatOffAfterHit = _G._StrikeTpBatOffAfterHit == true
			do
				local turnOffAfterHit, v112 = fn44(Movement, 35, "Turn Off After Hit", "", nil, _G._StrikeTpBatOffAfterHit, function(arg)
					_G._StrikeTpBatOffAfterHit = arg and true or false
					if _G.KRIXSaveNow then
						_G.KRIXSaveNow()
					end
				end)
				sTpOffAfterHit = turnOffAfterHit
				_tpOffHitRow = v112
			end
			tbl21.TpBatOffAfterHit = sTpOffAfterHit
			_tpOffHitRow.Visible = false
			table.insert(_tpRows, _tpOffHitRow)
			local function normTPBatMode(m)
				local s = type(m) == "string" and m:upper() or ""
				if s == "V3" then
					return "V3"
				elseif s == "V2" then
					return "V2"
				end
				return "V1"
			end
			_G._StrikeTPBatMode = normTPBatMode(_G._StrikeTPBatMode)
			_G.__ZeyHubbTPBatVersion = _G._StrikeTPBatMode:lower()
			do
				local tpBatSetter, tpBatRow = fn44(Movement, 31, "TP Bat", "TPBat", nil, _G._StrikeTPBatOn == true, function(on)
					if on then
						if _G._StrikeTPBatOn ~= true and _G._StrikeStartTPBat then
							pcall(_G._StrikeStartTPBat)
						end
					elseif _G._StrikeTPBatOn == true and _G._StrikeStopTPBat then
						pcall(_G._StrikeStopTPBat)
					end
					if _G._StrikeSetMobileBtnState then
						pcall(_G._StrikeSetMobileBtnState, "tpBat", _G._StrikeTPBatOn == true)
					end
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end)
				_tpBatRow = tpBatRow
				tbl21.TPBat = tpBatSetter
			end
			do
				local v112 = createFrame2(Movement, 32, "TP Mode")
				local tbl26 = {}
				local v113 = fn33(34, 40)
				local v114 = 24
				local v115 = 5
				local n32 = 3 * v113 + 2 * v115
				local textLabel = v112:FindFirstChildOfClass("TextLabel")
				if textLabel then
					textLabel.Size = UDim2.new(1, -(n32 + 24), 0, 16)
					textLabel.TextTruncate = Enum.TextTruncate.AtEnd
				end
				local function strikeRefreshTPBatMode()
					local activeAccent = _G._StrikeAccent or color
					local curMode = normTPBatMode(_G._StrikeTPBatMode)
					_G._StrikeTPBatMode = curMode
					_G.__ZeyHubbTPBatVersion = curMode:lower()
					for k, v116 in pairs(tbl26) do
						local flag26 = k == curMode
						v116.BackgroundColor3 = flag26 and activeAccent or Color3.fromRGB(30, 30, 30)
						v116.TextColor3 = flag26 and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(165, 165, 170)
					end
				end
				for i, v116 in ipairs({ "V1", "V2", "V3" }) do
					local textButton2 = Instance.new("TextButton", v112)
					textButton2.Size = UDim2.new(0, v113, 0, v114)
					textButton2.Position = UDim2.new(1, -(n32 + 12) + (i - 1) * (v113 + v115), 0.5, -v114 / 2)
					textButton2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
					textButton2.BorderSizePixel = 0
					textButton2.AutoButtonColor = false
					textButton2.Text = v116
					textButton2.TextColor3 = Color3.fromRGB(165, 165, 170)
					textButton2.Font = Enum.Font.GothamBold
					textButton2.TextSize = fn33(11, 10)
					textButton2.ZIndex = 5
					Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 8)
					tbl26[v116] = textButton2
					textButton2.MouseButton1Click:Connect(function()
						_G._StrikeTPBatMode = v116
						_G.__ZeyHubbTPBatVersion = v116:lower()
						if _G._StrikeTPBatState then
							_G._StrikeTPBatState.version = v116:lower()
							if _G._StrikeTPBatState.enabled then
								_G._StrikeTPBatState.lockedTarget = nil
							end
						end
						strikeRefreshTPBatMode()
						if _G.KRIXSaveNowInstant then
							pcall(_G.KRIXSaveNowInstant)
						end
						if _G.KRIXSaveNow then
							pcall(_G.KRIXSaveNow)
						end
					end)
				end
				_G._StrikeRefreshTPBatMode = strikeRefreshTPBatMode
				strikeRefreshTPBatMode()
				v112.Visible = false
				table.insert(_tpRows, v112)
			end
			do
				local textButton2 = Instance.new("TextButton", _tpBatRow)
				textButton2.Size = UDim2.new(0, 26, 0, 22)
				textButton2.Position = UDim2.new(1, -(2 * v99 + 48), 0.5, -11)
				textButton2.BackgroundColor3 = color2
				textButton2.BorderSizePixel = 0
				textButton2.AutoButtonColor = false
				textButton2.Text = ""
				textButton2.ZIndex = 12
				Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 6)
				local instance2 = Instance.new("UIStroke", textButton2)
				instance2.Color = color
				instance2.Thickness = 1
				instance2.Transparency = 0.5
				instance2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				fn39(textButton2)
				local instance3 = Instance.new("TextLabel", textButton2)
				instance3.Size = UDim2.new(1, 0, 1, 0)
				instance3.BackgroundTransparency = 1
				instance3.Text = utf8.char(9660)
				instance3.TextColor3 = color
				instance3.Font = Enum.Font.GothamBlack
				instance3.TextSize = 14
				instance3.ZIndex = 20
				local v113 = fn40(textButton2, instance3)
				local visible = false
				textButton2.MouseButton1Click:Connect(function()
					visible = not visible
					instance3.Rotation = visible and 180 or 0
					textButton2:SetAttribute("Open", visible)
					v113(visible)
					for _, v114 in ipairs(_tpRows) do
						v114.Visible = visible
					end
					if not visible then
						for _, v114 in ipairs(_tpPanels) do
							v114.Visible = false
						end
					end
				end)
			end
			do
				if _G._VezyAutoSwingEnabled == nil then
					_G._VezyAutoSwingEnabled = true
				end
				flag15 = (_G._VezyAutoSwingEnabled ~= false)
				local autoSwing, v112 = fn44(Movement, 33, "Auto Swing", "", nil, flag15 == true, function(vezyAutoSwingEnabled)
					flag15 = vezyAutoSwingEnabled
					_G._VezyAutoSwingEnabled = vezyAutoSwingEnabled
					if _G.KRIXSaveNow then
						_G.KRIXSaveNow()
					end
				end)
				sAS = autoSwing
				_asRow = v112
			end
			tbl21.AutoSwing = sAS
			_asRow.Visible = false
			table.insert(_tpRows, _asRow)
			_G._StrikeMirrorTPDown = _G._StrikeMirrorTPDown or false
			do
				local mirrorTpDown, v112 = fn44(Combat, 30, "Mirror TP Down", "", nil, _G._StrikeMirrorTPDown, function(strikeMirrorTPDown)
					_G._StrikeMirrorTPDown = strikeMirrorTPDown
					if _G.KRIXSaveNow then
						_G.KRIXSaveNow()
					end
				end)
				sMTP = mirrorTpDown
				_mtpRow = v112
			end
			tbl21.MirrorTPDown = sMTP
			_mtpRow.Visible = false
			_G._VezyRotateLockOn = false
			_G._VezyRotateLockRange = 50
			_G._VezyRotateLockConn = nil
			_G.VezyStartRotateLock = function()
			end
			_G.VezyStopRotateLock = function()
				if _G._VezyRotateLockConn then
					_G._VezyRotateLockConn:Disconnect()
					_G._VezyRotateLockConn = nil
				end
			end
			sRL = fn44(Combat, 40, "Rotate Lock", "", nil, false, function(vezyRotateLockOn)
				_G._VezyRotateLockOn = vezyRotateLockOn
				if vezyRotateLockOn then
					_G.VezyStartRotateLock()
				else
					_G.VezyStopRotateLock()
				end
				if _G.KRIXSaveNow then
					_G.KRIXSaveNow()
				end
			end)
			tbl21.RotateLock = sRL
			task.defer(function()
				for _, child in ipairs(Combat:GetChildren()) do
					if child:IsA("Frame") then
						for _, descendant in ipairs(child:GetDescendants()) do
							if descendant:IsA("TextLabel") and descendant.Text == "Rotate Lock" then
								child:Destroy()
								return
							end
						end
					end
				end
			end)
			do
				local frame4 = Instance.new("Frame", Combat)
				frame4.Size = UDim2.new(1, 0, 0, fn33(38, 34))
				frame4.BackgroundColor3 = color3
				frame4.BorderSizePixel = 0
				frame4.LayoutOrder = 59
				frame4.ZIndex = 4
				frame4.Visible = false
				Instance.new("UICorner", frame4).CornerRadius = UDim.new(0, 12)
				local uiStroke = Instance.new("UIStroke", frame4)
				uiStroke.Color = Color3.fromRGB(35, 35, 45)
				uiStroke.Thickness = 1
				uiStroke.Transparency = 0.4
				local textLabel = Instance.new("TextLabel", frame4)
				textLabel.Size = UDim2.new(0.55, 0, 1, 0)
				textLabel.Position = UDim2.new(0, 12, 0, 0)
				textLabel.BackgroundTransparency = 1
				textLabel.Text = "Rotate Lock Range"
				textLabel.TextColor3 = color6
				textLabel.Font = Enum.Font.GothamBold
				textLabel.TextSize = fn33(12, 11)
				textLabel.TextXAlignment = Enum.TextXAlignment.Left
				textLabel.ZIndex = 5
				local textBox = Instance.new("TextBox", frame4)
				textBox.Size = UDim2.new(0, 70, 0, 24)
				textBox.Position = UDim2.new(1, -82, 0.5, -12)
				textBox.BackgroundColor3 = color2
				textBox.BorderSizePixel = 0
				textBox.Text = tostring(_G._VezyRotateLockRange or 50)
				textBox.TextColor3 = color6
				textBox.Font = Enum.Font.GothamBold
				textBox.TextSize = 12
				textBox.PlaceholderText = "50"
				textBox.ClearTextOnFocus = false
				textBox.ZIndex = 5
				Instance.new("UICorner", textBox).CornerRadius = UDim.new(0, 6)
				local uiStroke2 = Instance.new("UIStroke", textBox)
				uiStroke2.Color = color
				uiStroke2.Thickness = 1
				uiStroke2.Transparency = 0.45
				uiStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				fn39(textBox)
				textBox.FocusLost:Connect(function()
					local vezyRotateLockRange = tonumber(textBox.Text)
					if vezyRotateLockRange and vezyRotateLockRange > 0 and vezyRotateLockRange <= 500 then
						_G._VezyRotateLockRange = vezyRotateLockRange
						textBox.Text = tostring(vezyRotateLockRange)
					else
						textBox.Text = tostring(_G._VezyRotateLockRange or 50)
					end
					if _G.KRIXSaveNow then
						_G.KRIXSaveNow()
					end
				end)
			end
			tbl22.followMode = false
			tbl21.CBMode = function()
				tbl22.followMode = false
			end
			do
				local function brainrotL()
				end
				local function brainrotR()
				end
				tbl21.BrainrotL = brainrotL
				tbl21.BrainrotR = brainrotR
				tbl21.FastestSteal = function()
				end
				_G.V7BRSetters = { left = brainrotL, right = brainrotR }
			end
			createFrame(Steal, "AUTO STEAL", 1)
			_G._StrikeNormalizeStealMode = function()
				local modeStr = type(_G._StrikeAutoStealMode) == "string" and _G._StrikeAutoStealMode:upper() or "V1"
				local normalized = (modeStr == "V2") and "V2" or "V1"
				_G._StrikeAutoStealMode = normalized
				return normalized
			end
			_G._StrikeNormalizeStealMode()
			do
				_G._StrikeChupaStealRadius = math.clamp(tonumber(_G._StrikeChupaStealRadius) or tonumber(tbl18.StealRadius) or 61, 1, 150)
				_G._StrikeChupaTriggerRadius = math.clamp(tonumber(_G._StrikeChupaTriggerRadius) or tonumber(tbl18.TriggerRadius) or 14, 1, 150)
				tbl18.StealRadius = _G._StrikeChupaStealRadius
				tbl18.StealDuration = 1.3
				tbl18.TriggerRadius = _G._StrikeChupaTriggerRadius
				tbl18.StealDelay = 0.25
				tbl19.STEAL_RADIUS = _G._StrikeChupaStealRadius
				tbl19.STEAL_DURATION = 1.3
				tbl19.TRIGGER_RADIUS = _G._StrikeChupaTriggerRadius
				local v112 = fn37(Steal, 10)
				fn38(v112, "Auto Steal")
				local v113 = fn43(v112, tbl20.AutoSteal)
				_G._KRIXAutoStealSet = function(arg)
					v113(arg == true)
				end
				tbl21.AutoSteal = function(arg)
					v113(arg == true)
				end
				_G._StrikeRefreshAutoSteal = function()
					v113(tbl20.AutoSteal == true)
				end
				local textButton2 = Instance.new("TextButton", v112)
				textButton2.Size = UDim2.new(1, 0, 1, 0)
				textButton2.BackgroundTransparency = 1
				textButton2.Text = ""
				textButton2.ZIndex = 8
				fn36(v112, textButton2)
				textButton2.MouseButton1Click:Connect(function()
					tbl20.AutoSteal = not tbl20.AutoSteal
					tbl18.AutoStealEnabled = tbl20.AutoSteal
					v113(tbl20.AutoSteal)
					if tbl20.AutoSteal then
						v79()
					else
						v80()
					end
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end)
				local stealModeRow = createFrame2(Steal, 12, "Steal Mode")
				local stealModeBtns = {}
				local modeBtnW = fn33(46, 40)
				local modeBtnH = 24
				local modeNames = { "V1", "V2" }
				local modeTotalW = #modeNames * modeBtnW + (#modeNames - 1) * 6
				local modeRowLbl = stealModeRow:FindFirstChildOfClass("TextLabel")
				if modeRowLbl then
					modeRowLbl.Size = UDim2.new(1, -(modeTotalW + 30), 0, 16)
					modeRowLbl.TextTruncate = Enum.TextTruncate.AtEnd
				end
				local function strikeRefreshAutoStealMode()
					local activeAccent = _G._StrikeAccent or color
					local curMode = _G._StrikeNormalizeStealMode()
					for k, btn in pairs(stealModeBtns) do
						local isSel = (k == curMode)
						TweenService:Create(btn, TweenInfo.new(0.15), {
							BackgroundColor3 = isSel and activeAccent or Color3.fromRGB(30, 30, 30),
							TextColor3 = isSel and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(165, 165, 170),
						}):Play()
					end
				end
				for i, modeName in ipairs(modeNames) do
					local modeBtn = Instance.new("TextButton", stealModeRow)
					modeBtn.Size = UDim2.new(0, modeBtnW, 0, modeBtnH)
					modeBtn.Position = UDim2.new(1, -(modeTotalW + 12) + (i - 1) * (modeBtnW + 6), 0.5, -modeBtnH / 2)
					modeBtn.BackgroundColor3 = color4
					modeBtn.BorderSizePixel = 0
					modeBtn.AutoButtonColor = false
					modeBtn.Text = modeName
					modeBtn.TextColor3 = color7
					modeBtn.Font = Enum.Font.GothamBold
					modeBtn.TextSize = fn33(11, 10)
					modeBtn.ZIndex = 5
					Instance.new("UICorner", modeBtn).CornerRadius = UDim.new(0, 8)
					stealModeBtns[modeName] = modeBtn
					modeBtn.MouseButton1Click:Connect(function()
						_G._StrikeAutoStealMode = modeName
						strikeRefreshAutoStealMode()
						if _G._StrikeSyncAutoStealMode then
							pcall(_G._StrikeSyncAutoStealMode, modeName)
						end
						if _G.KRIXSaveNowInstant then
							pcall(_G.KRIXSaveNowInstant)
						end
						if _G.KRIXSaveNow then
							pcall(_G.KRIXSaveNow)
						end
					end)
				end
				_G._StrikeRefreshAutoStealMode = strikeRefreshAutoStealMode
				strikeRefreshAutoStealMode()

				local stealRadiusRow = fn37(Steal, 14)
				fn38(stealRadiusRow, "Steal Radius")
				local refreshStealRadiusStepper, stealRadiusLbl = fn42(stealRadiusRow, function()
					return math.clamp(tonumber(_G._StrikeChupaStealRadius) or tonumber(tbl18.StealRadius) or 61, 1, 150)
				end, function(arg)
					local nextRadius = math.clamp(math.floor((tonumber(arg) or 61) * 10 + 0.5) / 10, 1, 150)
					_G._StrikeChupaStealRadius = nextRadius
					tbl18.StealRadius = nextRadius
					tbl19.STEAL_RADIUS = nextRadius
					if _G._StrikeSyncAutoStealRadius then
						pcall(_G._StrikeSyncAutoStealRadius, nextRadius)
					end
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end, 1, 150, 1, "%g")
				_G._StrikeRefreshAutoStealRadius = function()
					if refreshStealRadiusStepper then
						pcall(refreshStealRadiusStepper)
					elseif stealRadiusLbl then
						stealRadiusLbl.Text = tostring(math.clamp(tonumber(_G._StrikeChupaStealRadius) or 61, 1, 150))
					end
				end

				local triggerRadiusRow = fn37(Steal, 15)
				fn38(triggerRadiusRow, "V2 Trigger Radius")
				local refreshTriggerRadiusStepper, triggerRadiusLbl = fn42(triggerRadiusRow, function()
					return math.clamp(tonumber(_G._StrikeChupaTriggerRadius) or tonumber(tbl18.TriggerRadius) or 14, 1, 150)
				end, function(arg)
					local nextTrigger = math.clamp(math.floor((tonumber(arg) or 14) * 10 + 0.5) / 10, 1, 150)
					_G._StrikeChupaTriggerRadius = nextTrigger
					tbl18.TriggerRadius = nextTrigger
					tbl19.TRIGGER_RADIUS = nextTrigger
					if _G._StrikeSyncAutoStealTriggerRadius then
						pcall(_G._StrikeSyncAutoStealTriggerRadius, nextTrigger)
					end
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end, 1, 150, 1, "%g")
				_G._StrikeRefreshAutoStealTriggerRadius = function()
					if refreshTriggerRadiusStepper then
						pcall(refreshTriggerRadiusStepper)
					elseif triggerRadiusLbl then
						triggerRadiusLbl.Text = tostring(math.clamp(tonumber(_G._StrikeChupaTriggerRadius) or 14, 1, 150))
					end
				end
			end
			createFrame(Movement, "DISPLACEMENT", 1)
			do
				local v112, v113 = fn44(Movement, 10, "Infinite Jump", "", "InfiniteJump", tbl20.InfiniteJump, function(infiniteJump)
					tbl20.InfiniteJump = infiniteJump
					if infiniteJump then
						_G.VezyEnableInfJump()
					else
						_G.VezyDisableInfJump()
					end
				end)
				_ijSet = v112
				_ijRow = v113
			end
			_G._VezyRefreshJumpModeBtns = adaptMakeDropdown(_ijRow, { "Hold", "Manual" }, function()
				if _G._VezyJumpMode == "Single" then
					_G._VezyJumpMode = "Manual"
				end
				return _G._VezyJumpMode or "Hold"
			end, function(vezyJumpMode)
				_G._VezyJumpMode = vezyJumpMode
				if _G._StrikeSyncInfiniteJumpMode then
					pcall(_G._StrikeSyncInfiniteJumpMode, vezyJumpMode)
				end
			end, nil, v99 + 20, "Jump Mode")
			do
				local antiRagdoll, v112 = fn44(Movement, 12, "Anti Ragdoll", "", "AntiRagdoll", tbl20.AntiRagdoll, function(arg)
					if arg then
						v81()
					else
						v82()
					end
				end)
				_arSet = antiRagdoll
				_arRow = v112
			end
			_G._StrikeRagdollMode = _G._StrikeRagdollMode or "V1"
			_G._StrikeRefreshRagdollMode = adaptMakeDropdown(_arRow, { "V1", "V2" }, function()
				return _G._StrikeRagdollMode or "V1"
			end, function(strikeRagdollMode)
				_G._StrikeRagdollMode = strikeRagdollMode
				if tbl20.AntiRagdoll then
					pcall(v81)
				end
				if _G.KRIXSaveNow then
					pcall(_G.KRIXSaveNow)
				end
			end, nil, v99 + 20, "Ragdoll Mode")
			if _G._StrikeAnimPack == "None" or _G._StrikeAnimPack == nil then
				_G._StrikeAnimPack = "Off"
			end
			do
				local strikeAnimPackList = {
					"Off",
					"Unwalk",
					"Try Hard",
					"Adidas Sports",
					"Adidas Community",
					"Adidas Aura",
					"Amazon Unboxed",
					"Astronaut",
					"Bubbly",
					"Cartoon",
					"Catwalk Glam",
					"Dancing Through Life",
					"Elder",
					"Knight",
					"Levitation",
					"Mage",
					"NFL",
					"Ninja",
					"No Boundaries",
					"Pirate",
					"Robot",
					"Rthro",
					"Stylish",
					"Superhero",
					"Toy",
					"Vampire",
					"Werewolf",
					"Wicked Popular",
					"Zombie",
				}
				_G._StrikeAnimPackList = strikeAnimPackList
			end
			do
				local function normBBMode(m)
					if m == "V2" or m == "V3" then
						return m
					end
					return "V1"
				end
				_G._StrikeBatBypassMode = normBBMode(_G._StrikeBatBypassMode)
				_G._StrikeBatBypassSpeed = math.clamp(tonumber(_G._StrikeBatBypassSpeed) or 60, 1, 200)
				local bbSetter, bbRow = fn44(Movement, 15, "Bat Bypass", "BatBypass", nil, _G._StrikeBatBypassOn == true, function(on)
					if on then
						if _G._StrikeStartBatBypass then
							pcall(_G._StrikeStartBatBypass)
						end
					elseif _G._StrikeStopBatBypass then
						pcall(_G._StrikeStopBatBypass)
					end
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end)
				tbl21.BatBypass = bbSetter
				_G._StrikeSetBatBypassToggle = bbSetter
				local bbVerRow = Instance.new("Frame", Movement)
				bbVerRow.Name = "BatBypassVersionsRow"
				bbVerRow.Size = UDim2.new(1, 0, 0, fn33(34, 30))
				bbVerRow.BackgroundTransparency = 1
				bbVerRow.BorderSizePixel = 0
				bbVerRow.LayoutOrder = 16
				bbVerRow.ZIndex = 4
				local bbVerLayout = Instance.new("UIListLayout", bbVerRow)
				bbVerLayout.FillDirection = Enum.FillDirection.Horizontal
				bbVerLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
				bbVerLayout.VerticalAlignment = Enum.VerticalAlignment.Center
				bbVerLayout.Padding = UDim.new(0, 6)
				local bbVerBtns = {}
				local bbVerStrokes = {}
				local bbModes = { "V1", "V2", "V3" }
				local function refreshBatBypassModeUI()
					local cur = normBBMode(_G._StrikeBatBypassMode)
					local activeAccent = _G._StrikeAccent or color
					for _, m in ipairs(bbModes) do
						local b = bbVerBtns[m]
						local st = bbVerStrokes[m]
						local active = (m == cur)
						if b then
							b.BackgroundColor3 = active and activeAccent or Color3.fromRGB(22, 22, 28)
							b.TextColor3 = active and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(220, 222, 230)
						end
						if st then
							st.Color = active and activeAccent or Color3.fromRGB(48, 50, 60)
							st.Transparency = active and 0.15 or 0.35
						end
					end
				end
				_G._StrikeRefreshBatBypassMode = refreshBatBypassModeUI
				for _, m in ipairs(bbModes) do
					local b = Instance.new("TextButton", bbVerRow)
					b.Name = "BatBypass_" .. m
					b.Size = UDim2.new(1 / 3, -4, 0, fn33(26, 24))
					b.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
					b.BorderSizePixel = 0
					b.Text = m
					b.TextColor3 = Color3.fromRGB(220, 222, 230)
					b.Font = Enum.Font.GothamBold
					b.TextSize = fn33(11, 10)
					b.AutoButtonColor = false
					b.ZIndex = 6
					Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
					local st = Instance.new("UIStroke", b)
					st.Color = Color3.fromRGB(48, 50, 60)
					st.Thickness = 1
					st.Transparency = 0.35
					st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					bbVerBtns[m] = b
					bbVerStrokes[m] = st
					b.MouseButton1Click:Connect(function()
						if _G._StrikeSetBatBypassMode then
							pcall(_G._StrikeSetBatBypassMode, m)
						else
							_G._StrikeBatBypassMode = normBBMode(m)
							refreshBatBypassModeUI()
						end
						if _G.KRIXSaveNowInstant then
							pcall(_G.KRIXSaveNowInstant)
						end
						if _G.KRIXSaveNow then
							pcall(_G.KRIXSaveNow)
						end
					end)
				end
				refreshBatBypassModeUI()
				local bbSpeedBox, bbSpeedRow = fn46(Movement, 17, "Bat Bypass Speed", _G._StrikeBatBypassSpeed, function(txt, box)
					local num = tonumber(txt)
					if num and num > 0 and num <= 200 then
						_G._StrikeBatBypassSpeed = num
						if _G._StrikeSetBatBypassSpeed then
							pcall(_G._StrikeSetBatBypassSpeed, num)
						end
						box.Text = tostring(num)
					else
						box.Text = tostring(_G._StrikeBatBypassSpeed or 60)
					end
				end)
				bbSpeedRow.Visible = false
				_G._StrikeRefreshBatBypassSpeed = function()
					if bbSpeedBox and bbSpeedBox.Parent then
						bbSpeedBox.Text = tostring(_G._StrikeBatBypassSpeed or 60)
					end
				end
				local arrowBtn = Instance.new("TextButton", bbRow)
				arrowBtn.Size = UDim2.new(0, 26, 0, 22)
				arrowBtn.Position = UDim2.new(1, -(2 * v99 + 48), 0.5, -11)
				arrowBtn.BackgroundColor3 = color2
				arrowBtn.BorderSizePixel = 0
				arrowBtn.AutoButtonColor = false
				arrowBtn.Text = ""
				arrowBtn.ZIndex = 12
				Instance.new("UICorner", arrowBtn).CornerRadius = UDim.new(0, 6)
				local arrowStroke = Instance.new("UIStroke", arrowBtn)
				arrowStroke.Color = color
				arrowStroke.Thickness = 1
				arrowStroke.Transparency = 0.5
				arrowStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				fn39(arrowBtn)
				local arrowLbl = Instance.new("TextLabel", arrowBtn)
				arrowLbl.Size = UDim2.new(1, 0, 1, 0)
				arrowLbl.BackgroundTransparency = 1
				arrowLbl.Text = utf8.char(9660)
				arrowLbl.TextColor3 = color
				arrowLbl.Font = Enum.Font.GothamBlack
				arrowLbl.TextSize = 14
				arrowLbl.ZIndex = 20
				local setArrowOpen = fn40(arrowBtn, arrowLbl)
				local bbOpen = false
				arrowBtn.MouseButton1Click:Connect(function()
					bbOpen = not bbOpen
					arrowLbl.Rotation = bbOpen and 180 or 0
					arrowBtn:SetAttribute("Open", bbOpen)
					setArrowOpen(bbOpen)
					bbSpeedRow.Visible = bbOpen
				end)
			end
			createFrame(Movement, "AIMBOT", 20)
			do
				local function normAimbotMode(m)
					local s = type(m) == "string" and m:upper() or ""
					if s == "V2" then
						return "V2"
					end
					return "V1"
				end
				_G._VezyBatAimbotMode = normAimbotMode(_G._VezyBatAimbotMode)
				batClk = function(arg)
					local on = arg and true or false
					if (_G._VezyBatAimbotOn == true) == on then
						return
					end
					flag14 = on
					_G._VezyBatAimbotOn = on
					if on then
						if _G.VezyStartBatAimbotDispatch then
							_G.VezyStartBatAimbotDispatch()
						elseif _G.VezyStartBatAimbot then
							_G.VezyStartBatAimbot()
						end
					elseif _G.VezyStopBatAimbot then
						_G.VezyStopBatAimbot()
					end
				end
				local aimSetter, aimRow = fn44(Movement, 21, "Aimbot", "AutoBat", nil, _G._VezyBatAimbotOn == true, batClk)
				_batRow = aimRow
				tbl21.AutoBat = aimSetter
				_G._StrikeSetAimbotToggle = aimSetter
				local aimVerRow = Instance.new("Frame", Movement)
				aimVerRow.Name = "AimbotVersionsRow"
				aimVerRow.Size = UDim2.new(1, 0, 0, fn33(34, 30))
				aimVerRow.BackgroundTransparency = 1
				aimVerRow.BorderSizePixel = 0
				aimVerRow.LayoutOrder = 22
				aimVerRow.ZIndex = 4
				local aimVerLayout = Instance.new("UIListLayout", aimVerRow)
				aimVerLayout.FillDirection = Enum.FillDirection.Horizontal
				aimVerLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
				aimVerLayout.VerticalAlignment = Enum.VerticalAlignment.Center
				aimVerLayout.Padding = UDim.new(0, 6)
				local aimVerBtns = {}
				local aimVerStrokes = {}
				local aimModes = { "V1", "V2" }
				local aimLabels = { V1 = "V1 (Strike)", V2 = "V2" }
				local function makeAimSpeedBox(layoutOrder, labelText, getter, setterFn)
					local box, row = fn46(Movement, layoutOrder, labelText, getter(), function(txt, tb)
						local num = tonumber(txt)
						if num and num > 0 and num < 200 then
							setterFn(num)
							tb.Text = tostring(num)
						else
							tb.Text = tostring(getter())
						end
					end)
					row.Visible = false
					table.insert(_aimNormalRows, row)
					table.insert(_aimRows, row)
					return box
				end
				_G._VezyAimbotSpeedInputRef = makeAimSpeedBox(23, "Aimbot Normal Speed", function()
					return _G._VezyBatAimbotSpeed or 60
				end, function(val)
					_G._VezyBatAimbotSpeed = val
				end)
				_G._VezyAimbotLaggerInputRef = makeAimSpeedBox(24, "Aimbot Lagger Speed", function()
					return _G._VezyBatAimbotSpeedLagger or 40
				end, function(val)
					_G._VezyBatAimbotSpeedLagger = val
				end)
				local autoSwingSetter, autoSwingRow = fn44(Movement, 25, "Auto Swing", "", nil, _G._StrikeAimbotAutoSwing ~= false, function(on)
					_G._StrikeAimbotAutoSwing = on and true or false
					if _G.KRIXSaveNow then
						_G.KRIXSaveNow()
					end
				end)
				tbl21.AimbotAutoSwing = autoSwingSetter
				autoSwingRow.Visible = false
				table.insert(_aimRows, autoSwingRow)
				_G._StrikeRefreshAimbotModeBtns = function()
					local cur = normAimbotMode(_G._VezyBatAimbotMode)
					_G._VezyBatAimbotMode = cur
					local activeAccent = _G._StrikeAccent or color
					for _, m in ipairs(aimModes) do
						local b = aimVerBtns[m]
						local st = aimVerStrokes[m]
						local active = (m == cur)
						if b then
							b.BackgroundColor3 = active and activeAccent or Color3.fromRGB(22, 22, 28)
							b.TextColor3 = active and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(220, 222, 230)
						end
						if st then
							st.Color = active and activeAccent or Color3.fromRGB(48, 50, 60)
							st.Transparency = active and 0.15 or 0.35
						end
					end
					local open = _G._StrikeAimbotDropdownOpen == true
					for _, r in ipairs(_aimRows) do
						r.Visible = open
					end
					if _G._VezyAimbotSpeedInputRef and _G._VezyAimbotSpeedInputRef.Parent then
						_G._VezyAimbotSpeedInputRef.Text = tostring(_G._VezyBatAimbotSpeed or 60)
					end
					if _G._VezyAimbotLaggerInputRef and _G._VezyAimbotLaggerInputRef.Parent then
						_G._VezyAimbotLaggerInputRef.Text = tostring(_G._VezyBatAimbotSpeedLagger or 40)
					end
				end
				for _, m in ipairs(aimModes) do
					local b = Instance.new("TextButton", aimVerRow)
					b.Name = "Aimbot_" .. m
					b.Size = UDim2.new(0.5, -3, 0, fn33(26, 24))
					b.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
					b.BorderSizePixel = 0
					b.Text = aimLabels[m] or m
					b.TextColor3 = Color3.fromRGB(220, 222, 230)
					b.Font = Enum.Font.GothamBold
					b.TextSize = fn33(11, 10)
					b.AutoButtonColor = false
					b.ZIndex = 6
					Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
					local st = Instance.new("UIStroke", b)
					st.Color = Color3.fromRGB(48, 50, 60)
					st.Thickness = 1
					st.Transparency = 0.35
					st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					aimVerBtns[m] = b
					aimVerStrokes[m] = st
					b.MouseButton1Click:Connect(function()
						if _G._StrikeSetBatAimbotMode then
							pcall(_G._StrikeSetBatAimbotMode, m)
						else
							local nextMode = normAimbotMode(m)
							_G._VezyBatAimbotMode = nextMode
							_G._StrikeRefreshAimbotModeBtns()
							if nextMode == "V1" and _G._StrikeEnsureV1AntiDie then
								pcall(_G._StrikeEnsureV1AntiDie)
							end
						end
						if _G.KRIXSaveNowInstant then
							pcall(_G.KRIXSaveNowInstant)
						end
						if _G.KRIXSaveNow then
							pcall(_G.KRIXSaveNow)
						end
					end)
				end
				_G._StrikeRefreshAimbotModeBtns()
				local aimArrow = Instance.new("TextButton", aimRow)
				aimArrow.Size = UDim2.new(0, 26, 0, 22)
				aimArrow.Position = UDim2.new(1, -(2 * v99 + 48), 0.5, -11)
				aimArrow.BackgroundColor3 = color2
				aimArrow.BorderSizePixel = 0
				aimArrow.AutoButtonColor = false
				aimArrow.Text = ""
				aimArrow.ZIndex = 12
				Instance.new("UICorner", aimArrow).CornerRadius = UDim.new(0, 6)
				local aimArrowStroke = Instance.new("UIStroke", aimArrow)
				aimArrowStroke.Color = color
				aimArrowStroke.Thickness = 1
				aimArrowStroke.Transparency = 0.5
				aimArrowStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				fn39(aimArrow)
				local aimArrowLbl = Instance.new("TextLabel", aimArrow)
				aimArrowLbl.Size = UDim2.new(1, 0, 1, 0)
				aimArrowLbl.BackgroundTransparency = 1
				aimArrowLbl.Text = utf8.char(9660)
				aimArrowLbl.TextColor3 = color
				aimArrowLbl.Font = Enum.Font.GothamBlack
				aimArrowLbl.TextSize = 14
				aimArrowLbl.ZIndex = 20
				local setAimArrowOpen = fn40(aimArrow, aimArrowLbl)
				local aimOpen = false
				aimArrow.MouseButton1Click:Connect(function()
					aimOpen = not aimOpen
					_G._StrikeAimbotDropdownOpen = aimOpen
					aimArrowLbl.Rotation = aimOpen and 180 or 0
					aimArrow:SetAttribute("Open", aimOpen)
					setAimArrowOpen(aimOpen)
					_G._StrikeRefreshAimbotModeBtns()
				end)
			end
			createFrame(Movement, "TELEPORT", 40)
			fn34 = function()
			end
			_G.StrikeEmergencyUnlock = function()
			end
			tbl21.TPDown = function()
			end
			tbl21.TPDownReset = function()
			end
			do
				local autoTpDown, v112 = fn44(Movement, 46, "Auto TP Down", "", nil, _G._StrikeAutoTPDownEnabled, function(strikeAutoTPDownEnabled)
					_G._StrikeAutoTPDownEnabled = strikeAutoTPDownEnabled == true
					if _G._StrikeAutoTPDownEnabled then
						if _G._StrikeStartAutoTPDown then
							pcall(_G._StrikeStartAutoTPDown)
						end
					else
						if _G._StrikeStopAutoTPDown then
							pcall(_G._StrikeStopAutoTPDown)
						end
					end
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end)
				sAutoTPD = autoTpDown
				_atpRow = v112
			end
			tbl21.AutoTPDown = sAutoTPD
			do
				local triggerHeight, v112 = fn46(Movement, 47, "TP Height", _G._StrikeAutoTPDownHeightTrigger or 20, function(arg)
					local strikeAutoTPDownHeightTrigger = tonumber(arg)
					if strikeAutoTPDownHeightTrigger then
						strikeAutoTPDownHeightTrigger = math.clamp(math.floor(strikeAutoTPDownHeightTrigger + 0.5), 1, 500)
						_G._StrikeAutoTPDownHeightTrigger = strikeAutoTPDownHeightTrigger
						if _atpBox and _atpBox.Text ~= tostring(strikeAutoTPDownHeightTrigger) then
							_atpBox.Text = tostring(strikeAutoTPDownHeightTrigger)
						end
						if _G.KRIXSaveNow then
							pcall(_G.KRIXSaveNow)
						end
					end
				end)
				_atpBox = triggerHeight
				_atpThRow = v112
			end
			_atpThRow.Visible = false
			do
				local v112 = 26
				local textButton2 = Instance.new("TextButton", _atpRow)
				textButton2.Size = UDim2.new(0, 32, 0, v112)
				textButton2.Position = UDim2.new(1, -(32 + v99 + 20), 0.5, -v112 / 2)
				textButton2.BackgroundColor3 = color2
				textButton2.BorderSizePixel = 0
				textButton2.AutoButtonColor = false
				textButton2.Text = ""
				textButton2.ZIndex = 12
				Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 6)
				local uiStroke = Instance.new("UIStroke", textButton2)
				uiStroke.Color = color
				uiStroke.Thickness = 1
				uiStroke.Transparency = 0.5
				uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				fn39(textButton2)
				local instance2 = Instance.new("TextLabel", textButton2)
				instance2.Size = UDim2.new(1, 0, 1, 0)
				instance2.BackgroundTransparency = 1
				instance2.Text = utf8.char(9660)
				instance2.TextColor3 = color
				instance2.Font = Enum.Font.GothamBlack
				instance2.TextSize = 15
				instance2.ZIndex = 20
				local v113 = fn40(textButton2, instance2)
				local visible = false
				textButton2.MouseButton1Click:Connect(function()
					visible = not visible
					instance2.Rotation = visible and 180 or 0
					textButton2:SetAttribute("Open", visible)
					v113(visible)
					_atpThRow.Visible = visible
				end)
			end
			tbl21.AutoTPDownY = function(arg)
				local val = tonumber(arg)
				if val then
					val = math.clamp(math.floor(val + 0.5), 1, 500)
					_G._StrikeAutoTPDownHeightTrigger = val
					if _atpBox then
						_atpBox.Text = tostring(val)
					end
				elseif _atpBox then
					_atpBox.Text = tostring(_G._StrikeAutoTPDownHeightTrigger or 20)
				end
			end
			createFrame(Movement, "LOCKER ENEMIGO", 48)
			_G._StrikeBodyLockOn = _G._StrikeBodyLockOn == true
			_G._StrikeBodyLockRange = math.clamp(math.floor((tonumber(_G._StrikeBodyLockRange) or 20) + 0.5), 5, 200)
			do
				local lockEnemySetter = fn44(Movement, 49, "Lock Enemy", "", nil, _G._StrikeBodyLockOn == true, function(on)
					local wanted = on == true
					_G._StrikeBodyLockOn = wanted
					if _G._StrikeSetBodyLock then
						pcall(_G._StrikeSetBodyLock, wanted)
					end
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end)
				tbl21.LockEnemy = lockEnemySetter
				_G._StrikeSetLockEnemyToggle = lockEnemySetter
			end
			do
				local lockEnemyRangeRow = fn37(Movement, 50)
				fn38(lockEnemyRangeRow, "Lock Enemy Range")
				local refreshLockEnemyRangeStepper, lockEnemyRangeLbl = fn42(lockEnemyRangeRow, function()
					return math.clamp(math.floor((tonumber(_G._StrikeBodyLockRange) or 20) + 0.5), 5, 200)
				end, function(arg)
					local v = math.clamp(math.floor((tonumber(arg) or 20) + 0.5), 5, 200)
					_G._StrikeBodyLockRange = v
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end, 5, 200, 1, "%d")
				_G._StrikeRefreshLockEnemyRange = function()
					if refreshLockEnemyRangeStepper then
						pcall(refreshLockEnemyRangeStepper)
					elseif lockEnemyRangeLbl then
						lockEnemyRangeLbl.Text = tostring(math.clamp(math.floor((tonumber(_G._StrikeBodyLockRange) or 20) + 0.5), 5, 200))
					end
				end
			end
			createFrame(Movement, "COUNTERS", 52)
			_G._StrikeBatCounterOn = _G._StrikeBatCounterOn == true
			tbl21.BatCounter = fn44(Movement, 53, "Bat Counter", "", nil, _G._StrikeBatCounterOn, function(on)
				_G._StrikeBatCounterOn = on == true
				if _G._StrikeSetBatCounter then
					pcall(_G._StrikeSetBatCounter, _G._StrikeBatCounterOn)
				end
				if _G.KRIXSaveNowInstant then
					pcall(_G.KRIXSaveNowInstant)
				end
				if _G.KRIXSaveNow then
					pcall(_G.KRIXSaveNow)
				end
			end)
			_G._StrikeMedusaCounterOn = _G._StrikeMedusaCounterOn == true
			tbl21.MedusaCounter = fn44(Movement, 54, "Medusa Counter", "", nil, _G._StrikeMedusaCounterOn, function(on)
				_G._StrikeMedusaCounterOn = on == true
				if _G._StrikeSetMedusaCounter then
					pcall(_G._StrikeSetMedusaCounter, _G._StrikeMedusaCounterOn)
				end
				if _G.KRIXSaveNowInstant then
					pcall(_G.KRIXSaveNowInstant)
				end
				if _G.KRIXSaveNow then
					pcall(_G.KRIXSaveNow)
				end
			end)
			createFrame(Movement, "DEFENSE", 58)
			_G._StrikeAntiBat = _G._StrikeAntiBat == true
			tbl21.AntiBat = fn44(Movement, 60, "Anti Bat", "", nil, _G._StrikeAntiBat, function(strikeAntiBat)
				_G._StrikeAntiBat = strikeAntiBat == true
				if _G._StrikeAntiBat then
					if type(_G.startAntiBat) == "function" then
						pcall(_G.startAntiBat)
					end
				else
					if type(_G.stopAntiBat) == "function" then
						pcall(_G.stopAntiBat)
					end
				end
				if _G.KRIXSaveNow then
					_G.KRIXSaveNow()
				end
			end)
			if _G._StrikeAntiDie == nil then
				_G._StrikeAntiDie = not (type(_G._VezyBatAimbotMode) == "string" and _G._VezyBatAimbotMode:upper() == "V2")
			end
			tbl21.AntiDie = fn44(Movement, 62, "Anti Die", "AntiDie", nil, _G._StrikeAntiDie, function(strikeAntiDie)
				_G._StrikeAntiDie = strikeAntiDie == true
				if _G._StrikeAntiDie then
					if type(_G.startAntiDie) == "function" then
						pcall(_G.startAntiDie)
					end
				else
					if type(_G.stopAntiDie) == "function" then
						pcall(_G.stopAntiDie)
					end
				end
				if _G.KRIXSaveNow then
					_G.KRIXSaveNow()
				end
			end)
			_G._StrikeEnsureV1AntiDie = function()
				if _G._StrikeAntiDie ~= true then
					_G._StrikeAntiDie = true
					if tbl21.AntiDie then
						pcall(tbl21.AntiDie, true)
					end
					if type(_G.startAntiDie) == "function" then
						pcall(_G.startAntiDie)
					end
				elseif type(_G.startAntiDie) == "function" and not (_G.AntiDie and _G.AntiDie.enabled) then
					pcall(_G.startAntiDie)
				end
			end
			_G._StrikeAntiFling = _G._StrikeAntiFling or false
			tbl21.AntiFling = fn44(Movement, 64, "Anti Fling", "", nil, _G._StrikeAntiFling, function(strikeAntiFling)
				_G._StrikeAntiFling = strikeAntiFling == true
				if _G._StrikeAntiFling then
					if type(_G._StrikeStartAntiFling) == "function" then
						pcall(_G._StrikeStartAntiFling)
					end
				else
					if type(_G._StrikeStopAntiFling) == "function" then
						pcall(_G._StrikeStopAntiFling)
					end
				end
				if _G.KRIXSaveNow then
					_G.KRIXSaveNow()
				end
			end)
			createFrame(Visual, "SKY THEME", 1)
			createFrame(Visual, "VISUAL", 20)
			createFrame(Visual, "PERFORMANCE", 40)
			do
				local tbl27 = {
					{ key = "off", label = "None", id = "" },
					{ key = "bg1", label = "BG 1", id = "74156462832327" },
					{ key = "bg2", label = "BG 2", id = "117401573285993" },
					{ key = "bg3", label = "BG 3", id = "137295063929020" },
					{ key = "bg4", label = "BG 4", id = "85695271150518" },
					{ key = "bg5", label = "BG 5", id = "88423129151310" },
					{ key = "bg6", label = "BG 6", id = "122904965777718" },
				}
				local tbl28 = {
					off = Color3.fromRGB(254, 254, 254),
					bg1 = Color3.fromRGB(254, 254, 254),
					bg2 = Color3.fromRGB(175, 95, 255),
					bg3 = Color3.fromRGB(60, 110, 255),
					bg4 = Color3.fromRGB(255, 55, 55),
					bg5 = Color3.fromRGB(255, 220, 40),
					bg6 = Color3.fromRGB(165, 170, 182),
				}
				_G._StrikeAccent = color
				local function strikeApplyAccent(color8)
					if typeof(color8) ~= "Color3" then
						return
					end
					local strikeAccent = _G._StrikeAccent or color
					color = color8
					_G._StrikeAccent = color8
					if _G._StrikeToggleTweens then
						for toggleFrame, tw in pairs(_G._StrikeToggleTweens) do
							pcall(function() tw:Cancel() end)
							_G._StrikeToggleTweens[toggleFrame] = nil
						end
					end
					local function colorNear(a, b, tol)
						return math.abs(a.R - b.R) <= tol and math.abs(a.G - b.G) <= tol and math.abs(a.B - b.B) <= tol
					end
					local pureWhite = Color3.fromRGB(255, 255, 255)
					local pureBlack = Color3.fromRGB(0, 0, 0)
					local defaultColorA = Color3.fromRGB(235, 236, 240)
					local defaultColorB = Color3.fromRGB(235, 238, 244)
					local function fn48(arg)
						if colorNear(arg, pureWhite, 0.002) or colorNear(arg, pureBlack, 0.002) then
							return false
						end
						if arg == strikeAccent or colorNear(arg, strikeAccent, 0.005) then
							return true
						end
						if colorNear(arg, defaultColorA, 0.005) or colorNear(arg, defaultColorB, 0.005) or colorNear(arg, tbl28.off, 0.003) then
							return true
						end
						for _, presetColor in pairs(tbl28) do
							if not colorNear(presetColor, tbl28.off, 0.002) and colorNear(arg, presetColor, 0.012) then
								return true
							end
						end
						return false
					end
					local onFill, onStroke = strikeGetToggleColors(color8)
					local neutralAcc = strikeIsNeutralWhite(color8)
					local dividerCol = neutralAcc and Color3.fromRGB(232, 232, 238) or color8:Lerp(pureWhite, 0.22)
					local scrollCol = neutralAcc and Color3.fromRGB(145, 148, 158) or color8
					for _, entry in ipairs(strikeAccentToggles) do
						pcall(function()
							if entry.frame and entry.frame.Parent then
								local isOn = entry.getOn()
								entry.frame.BackgroundColor3 = isOn and onFill or Color3.fromRGB(54, 56, 64)
								if entry.stroke and entry.stroke.Parent then
									entry.stroke.Color = isOn and onStroke or Color3.fromRGB(68, 70, 78)
								end
							end
						end)
					end
					for _, descendant in ipairs(screenGui:GetDescendants()) do
						pcall(function()
							if descendant:GetAttribute("StrikeAccentToggle") == true then
								local isOn = descendant:GetAttribute("StrikeToggleOn") == true
								descendant.BackgroundColor3 = isOn and onFill or Color3.fromRGB(54, 56, 64)
								local togStroke = descendant:FindFirstChildOfClass("UIStroke")
								if togStroke then
									togStroke.Color = isOn and onStroke or Color3.fromRGB(68, 70, 78)
								end
							elseif descendant:GetAttribute("StrikeAccentDivider") == true then
								descendant.BackgroundColor3 = dividerCol
							elseif descendant:GetAttribute("StrikeAccentScroll") == true and descendant:IsA("ScrollingFrame") then
								descendant.ScrollBarImageColor3 = scrollCol
							elseif descendant:GetAttribute("StrikeStealBarFill") == true then
								return
							elseif descendant:IsA("UIStroke") then
								local parentObj = descendant.Parent
								if parentObj and (parentObj:GetAttribute("StrikeAccentToggle") == true or parentObj.Name == "StrikeResetActionBtn" or descendant.Name == "TabStroke") then
									return
								end
								if fn48(descendant.Color) then
									descendant.Color = color8
								end
							elseif descendant:IsA("UIGradient") then
								local p = descendant.Parent
								if p and p:GetAttribute("StrikeStealBarFill") == true then
									return
								end
								local flag26 = false
								local tbl29 = {}
								for _, keypoint in ipairs(descendant.Color.Keypoints) do
									if fn48(keypoint.Value) then
										tbl29[#tbl29 + 1] = ColorSequenceKeypoint.new(keypoint.Time, color8)
										flag26 = true
									else
										tbl29[#tbl29 + 1] = ColorSequenceKeypoint.new(keypoint.Time, keypoint.Value)
									end
								end
								if flag26 then
									descendant.Color = ColorSequence.new(tbl29)
								end
							else
								if descendant.Name ~= "StrikeResetActionBtn" and not descendant.Name:match("^MB_") and (descendant:IsA("Frame") or descendant:IsA("TextButton") or descendant:IsA("ImageButton")) and fn48(descendant.BackgroundColor3) then
									descendant.BackgroundColor3 = color8
								end
								if descendant.Name ~= "StrikeResetActionBtn" and descendant.Name ~= "StrikeReopen" and not descendant.Name:match("^MB_") and (descendant:IsA("TextLabel") or descendant:IsA("TextButton") or descendant:IsA("TextBox")) and fn48(descendant.TextColor3) then
									descendant.TextColor3 = color8
								end
							end
						end)
					end
					for _, v112 in ipairs(tbl24) do
						if v112 and v112.Parent then
							v112.ImageColor3 = color8
						end
					end
					if _G._StrikeRepaintTabs then
						pcall(_G._StrikeRepaintTabs)
					end
					if _G._StrikeSetTagColor then
						pcall(_G._StrikeSetTagColor, color8)
					end
					if _G._StrikeRefreshAvatarESPColor then
						pcall(_G._StrikeRefreshAvatarESPColor)
					end
					if _G._StrikeRefreshRagdollCDColor then
						pcall(_G._StrikeRefreshRagdollCDColor)
					end
					if _G._AdaptRefreshESPColor then
						pcall(_G._AdaptRefreshESPColor, color8)
					end
					if _G._StrikeRefreshPanels then
						pcall(_G._StrikeRefreshPanels)
					end
					if _G._StrikeRefreshSpeedMethod then
						pcall(_G._StrikeRefreshSpeedMethod)
					end
					if _G._VezyRefreshDisplayMode then
						pcall(_G._VezyRefreshDisplayMode)
					end
					if _G._StrikeRefreshMobileBtnColors then
						pcall(_G._StrikeRefreshMobileBtnColors)
					end
					if _G._StrikeRefreshStealBarColor then
						pcall(_G._StrikeRefreshStealBarColor, color8)
					end
					if _G._StrikeRefreshResetButtonsTheme then
						pcall(_G._StrikeRefreshResetButtonsTheme, color8)
					end
					if _G._StrikeRefreshSpeedModes then
						pcall(_G._StrikeRefreshSpeedModes)
					end
					if _G._StrikeRefreshPanelWindowColors then
						pcall(_G._StrikeRefreshPanelWindowColors)
					end
					if _G._StrikeRefreshGalleryCards then
						pcall(_G._StrikeRefreshGalleryCards)
					end
					if _G._StrikeRefreshTPBatMode then
						pcall(_G._StrikeRefreshTPBatMode)
					end
					if _G._StrikeRefreshBatBypassMode then
						pcall(_G._StrikeRefreshBatBypassMode)
					end
					if _G._StrikeRefreshAutoStealMode then
						pcall(_G._StrikeRefreshAutoStealMode)
					end
					if _G._StrikeRefreshAimbotModeBtns then
						pcall(_G._StrikeRefreshAimbotModeBtns)
					end
					if _G._StrikeRefreshAutoSpeedMode then
						pcall(_G._StrikeRefreshAutoSpeedMode)
					end
					for _, ddRefresh in ipairs(strikeAccentDropdowns) do
						pcall(ddRefresh)
					end
					if _G._StrikeRefreshMusicTheme then
						pcall(_G._StrikeRefreshMusicTheme, color8)
					end
					if _G._StrikeSyncE01Theme then
						pcall(_G._StrikeSyncE01Theme, color8)
					end
					if _G._StrikeRefreshTronColor then
						pcall(_G._StrikeRefreshTronColor, color8)
					end
					if _G._StrikeRefreshAntiTpColor then
						pcall(_G._StrikeRefreshAntiTpColor, color8)
					end
					if textButton and textButton.Parent then
						textButton.TextColor3 = color8
					end
				end
				_G._StrikeApplyAccent = strikeApplyAccent
				_G._StrikeAccentForBg = function(arg)
					return tbl28[arg or "off"] or tbl28.off
				end
				_G._StrikeAccentForBgId = function(bgId)
					local cleanId = tostring(bgId or ""):match("(%d+)") or ""
					for _, item in ipairs(tbl27) do
						if cleanId ~= "" and item.id == cleanId then
							return tbl28[item.key] or tbl28.off, item.key
						end
					end
					return tbl28.off, "off"
				end
				local instance2 = Instance.new("Frame", Settings)
				instance2.Size = UDim2.new(1, 0, 0, fn33(110, 104))
				instance2.BackgroundColor3 = color3
				instance2.BorderSizePixel = 0
				instance2.LayoutOrder = 11
				instance2.ZIndex = 4
				Instance.new("UICorner", instance2).CornerRadius = UDim.new(0, 12)
				local instance3 = Instance.new("UIStroke", instance2)
				instance3.Color = Color3.fromRGB(40, 44, 56)
				instance3.Thickness = 1
				instance3.Transparency = 0.5
				local instance4 = Instance.new("TextLabel", instance2)
				instance4.Size = UDim2.new(1, -24, 0, 20)
				instance4.Position = UDim2.new(0, 12, 0, 6)
				instance4.BackgroundTransparency = 1
				instance4.Text = "Background Image"
				instance4.TextColor3 = color6
				instance4.Font = Enum.Font.GothamBold
				instance4.TextSize = fn33(13, 12)
				instance4.TextXAlignment = Enum.TextXAlignment.Left
				instance4.ZIndex = 5
				local instance5 = Instance.new("Frame", instance2)
				instance5.Size = UDim2.new(0, fn32("Background Image", instance4.TextSize, instance4.Font), 0, 1)
				instance5.Visible = false
				instance5.Position = UDim2.new(0, 12, 0, 26)
				instance5.BackgroundColor3 = color
				instance5.BorderSizePixel = 0
				instance5.ZIndex = 5
				local v112 = 26
				local n32 = 56
				local n33 = 8
				local scrollingFrame = Instance.new("ScrollingFrame", instance2)
				scrollingFrame.Size = UDim2.new(1, -(24 + v112 * 2 + 16), 0, 64)
				scrollingFrame.Position = UDim2.new(0, 12 + v112 + 8, 0, 34)
				scrollingFrame.BackgroundTransparency = 1
				scrollingFrame.BorderSizePixel = 0
				scrollingFrame.ScrollBarThickness = 0
				scrollingFrame.ScrollingDirection = Enum.ScrollingDirection.X
				scrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.X
				scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
				scrollingFrame.ClipsDescendants = true
				scrollingFrame.ZIndex = 5
				local uiListLayout = Instance.new("UIListLayout", scrollingFrame)
				uiListLayout.FillDirection = Enum.FillDirection.Horizontal
				uiListLayout.Padding = UDim.new(0, 8)
				uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
				uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
				local instance6 = Instance.new("UIPadding", scrollingFrame)
				instance6.PaddingLeft = UDim.new(0, 4)
				instance6.PaddingRight = UDim.new(0, 4)
				local function createTextButton(text, arg)
					local textButton2 = Instance.new("TextButton", instance2)
					textButton2.Size = UDim2.new(0, v112, 0, 40)
					textButton2.Position = UDim2.new(arg, arg == 0 and 12 or -(v112 + 12), 0, 43)
					textButton2.BackgroundColor3 = color2
					textButton2.BorderSizePixel = 0
					textButton2.AutoButtonColor = false
					textButton2.Text = text
					textButton2.TextColor3 = color
					textButton2.Font = Enum.Font.GothamBlack
					textButton2.TextSize = fn33(14, 13)
					textButton2.ZIndex = 6
					Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 8)
					fn40(textButton2, textButton2)
					local uiStroke = Instance.new("UIStroke", textButton2)
					uiStroke.Color = color
					uiStroke.Thickness = 1
					uiStroke.Transparency = 0.5
					uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					fn39(textButton2)
					return textButton2
				end
				local v113 = createTextButton("<", 0)
				local v114 = createTextButton(">", 1)
				local function fn48(arg)
					local n34 = (n32 + n33) * 2
					local n35 = math.max(0, scrollingFrame.AbsoluteCanvasSize.X - scrollingFrame.AbsoluteSize.X)
					local n36 = math.clamp(scrollingFrame.CanvasPosition.X + arg * n34, 0, n35)
					TweenService:Create(scrollingFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad), { CanvasPosition = Vector2.new(n36, 0) }):Play()
				end
				v113.MouseButton1Click:Connect(function()
					fn48(-1)
				end)
				v114.MouseButton1Click:Connect(function()
					fn48(1)
				end)
				local tbl29 = {}
				local function fn49()
					for _, v115 in ipairs(tbl27) do
						if (_G._VezyBgImageId or "") == v115.id and v115.id ~= "" then
							return v115.key
						end
					end
					return "off"
				end
				local function fn50(arg)
					local strikeAccent = _G._StrikeAccent or color
					for k, v115 in pairs(tbl29) do
						local visible = k == arg
						local v116 = v115:FindFirstChildOfClass("UIStroke")
						if v116 then
							v116.Color = visible and strikeAccent or Color3.fromRGB(50, 52, 60)
							TweenService:Create(v116, TweenInfo.new(0.25), { Thickness = visible and 2 or 1, Transparency = visible and 0 or 0.4 }):Play()
						end
						local tick_ = v115:FindFirstChild("Tick")
						if tick_ then
							tick_.Visible = visible
							tick_.TextColor3 = strikeAccent
						end
						TweenService:Create(v115, TweenInfo.new(0.15), { ImageTransparency = visible and 0 or 0.25 }):Play()
					end
				end
				for i, v115 in ipairs(tbl27) do
					local imageButton = Instance.new("ImageButton", scrollingFrame)
					imageButton.Size = UDim2.new(0, 56, 0, 56)
					imageButton.BackgroundColor3 = color2
					imageButton.BorderSizePixel = 0
					imageButton.AutoButtonColor = false
					imageButton.Image = v115.id ~= "" and ("rbxthumb://type=Asset&id=" .. v115.id .. "&w=420&h=420") or ""
					imageButton.ImageColor3 = Color3.fromRGB(255, 255, 255)
					imageButton.ImageTransparency = 0.25
					imageButton.ScaleType = Enum.ScaleType.Crop
					if type(_G._StrikeApplyBgFocusRect) == "function" and v115.id ~= "" then
						pcall(_G._StrikeApplyBgFocusRect, imageButton, v115.id, true)
					end
					imageButton.LayoutOrder = i
					imageButton.ZIndex = 6
					Instance.new("UICorner", imageButton).CornerRadius = UDim.new(0, 6)
					local uiStroke = Instance.new("UIStroke", imageButton)
					uiStroke.Color = Color3.fromRGB(50, 52, 60)
					uiStroke.Thickness = 1
					uiStroke.Transparency = 0.4
					if v115.id == "" then
						local textLabel = Instance.new("TextLabel", imageButton)
						textLabel.Size = UDim2.new(1, 0, 1, 0)
						textLabel.BackgroundTransparency = 1
						textLabel.Text = v115.label
						textLabel.TextColor3 = color7
						textLabel.Font = Enum.Font.GothamBold
						textLabel.TextSize = fn33(10, 9)
						textLabel.ZIndex = 7
					end
					local textLabel = Instance.new("TextLabel", imageButton)
					textLabel.Name = "Tick"
					textLabel.Size = UDim2.new(0, 16, 0, 16)
					textLabel.Position = UDim2.new(1, -18, 0, 2)
					textLabel.BackgroundTransparency = 1
					textLabel.Text = utf8.char(10003)
					textLabel.TextColor3 = color
					textLabel.Font = Enum.Font.GothamBlack
					textLabel.TextSize = 13
					textLabel.Visible = false
					textLabel.ZIndex = 8
					imageButton.MouseButton1Click:Connect(function()
						_G.VezySetBgImage(v115.id)
						strikeApplyAccent(tbl28[v115.key] or tbl28.off)
						fn50(v115.key)
						if _G.KRIXSaveNow then
							pcall(_G.KRIXSaveNow)
						end
					end)
					tbl29[v115.key] = imageButton
				end
				_G._StrikeSyncAccentToBg = function()
					local bgKey = fn49()
					local nextAccent = tbl28[bgKey] or tbl28.off
					strikeApplyAccent(nextAccent)
					fn50(bgKey)
				end
				task.defer(function()
					pcall(_G._StrikeSyncAccentToBg)
				end)
				pcall(_G._StrikeSyncAccentToBg)
				tbl21.BgImage = function(arg)
					if type(arg) == "boolean" then
						_G.VezySetBgImage(arg and tbl27[2].id or "")
						_G._StrikeSyncAccentToBg()
					end
				end
				_G.VezySyncBgPicker = function()
					_G._StrikeSyncAccentToBg()
				end
			end
			_G._VezyCustomSkyMode = (_G._VezyCustomSkyMode == "Off" or _G._VezyCustomSkyMode == "" or not _G._VezyCustomSkyMode) and "None" or _G._VezyCustomSkyMode
			_G.VezyApplyCustomSky = function(vezyCustomSkyMode)
				local m = tostring(vezyCustomSkyMode or "None")
				if m:lower() == "off" or m:lower() == "none" or m == "" then m = "None" end
				_G._VezyCustomSkyMode = m
			end
			do
				local vezySkyThemeNames = {
					"None",
					"Purple Dream",
					"Neon City",
					"Purple Nebula",
					"Frosted Sky",
					"Frost Moon",
					"Crimson Sky",
					"Abyss",
					"Matrix",
					"Candy",
					"Retro Sun",
					"Night",
					"Aurora",
					"Sunset",
					"Galaxy",
					"Cyber",
					"Sakura",
					"Pink Night",
					"Blood Moon",
					"Emerald Dawn",
					"Golden Hour",
					"Arctic",
					"Midnight Ocean",
					"Vaporwave",
					"Toxic",
					"Neon Storm",
					"Hellscape",
					"Heaven",
					"Storm",
					"Sunrise",
					"Deep Space",
					"Lavender Dream",
					"Inferno",
					"Mint Sky",
				}
				_G._VezySkyThemeNames = vezySkyThemeNames
				do
					local skyColorMap = {
						None = Color3.fromRGB(115, 120, 134),
						["Purple Dream"] = Color3.fromRGB(170, 110, 255),
						["Neon City"] = Color3.fromRGB(90, 240, 255),
						["Purple Nebula"] = Color3.fromRGB(145, 95, 250),
						["Frosted Sky"] = Color3.fromRGB(185, 225, 255),
						["Frost Moon"] = Color3.fromRGB(150, 200, 255),
						["Crimson Sky"] = Color3.fromRGB(235, 65, 80),
						Abyss = Color3.fromRGB(60, 115, 195),
						Matrix = Color3.fromRGB(45, 225, 85),
						Candy = Color3.fromRGB(255, 165, 225),
						["Retro Sun"] = Color3.fromRGB(255, 95, 145),
						Night = Color3.fromRGB(140, 90, 215),
						Aurora = Color3.fromRGB(255, 90, 205),
						Sunset = Color3.fromRGB(255, 135, 65),
						Galaxy = Color3.fromRGB(125, 85, 210),
						Cyber = Color3.fromRGB(0, 205, 255),
						Sakura = Color3.fromRGB(255, 190, 220),
						["Pink Night"] = Color3.fromRGB(255, 85, 185),
						["Blood Moon"] = Color3.fromRGB(225, 45, 45),
						["Emerald Dawn"] = Color3.fromRGB(80, 215, 150),
						["Golden Hour"] = Color3.fromRGB(255, 205, 85),
						Arctic = Color3.fromRGB(205, 235, 255),
						["Midnight Ocean"] = Color3.fromRGB(65, 135, 235),
						Vaporwave = Color3.fromRGB(255, 105, 220),
						Toxic = Color3.fromRGB(125, 235, 55),
						["Neon Storm"] = Color3.fromRGB(255, 150, 55),
						Hellscape = Color3.fromRGB(255, 60, 25),
						Heaven = Color3.fromRGB(255, 245, 205),
						Storm = Color3.fromRGB(120, 135, 175),
						Sunrise = Color3.fromRGB(255, 180, 95),
						["Deep Space"] = Color3.fromRGB(100, 80, 185),
						["Lavender Dream"] = Color3.fromRGB(205, 165, 255),
						Inferno = Color3.fromRGB(255, 100, 30),
						["Mint Sky"] = Color3.fromRGB(145, 255, 210),
					}
					local rowH = fn33(34, 30)
					local pillW = fn33(154, 138)
					local pillH = fn33(22, 20)
					local skyRow = Instance.new("Frame", Visual)
					skyRow.Name = "CustomSkyRow"
					skyRow.Size = UDim2.new(1, 0, 0, rowH)
					skyRow.BackgroundColor3 = color3
					skyRow.BorderSizePixel = 0
					skyRow.LayoutOrder = 2
					skyRow.ZIndex = 4
					Instance.new("UICorner", skyRow).CornerRadius = UDim.new(0, 10)
					local rowStroke = Instance.new("UIStroke", skyRow)
					rowStroke.Color = Color3.fromRGB(34, 34, 40)
					rowStroke.Thickness = 1
					rowStroke.Transparency = 0.15

					local orb = Instance.new("Frame", skyRow)
					orb.Name = "SkySwatch"
					orb.Size = UDim2.new(0, 7, 0, 7)
					orb.Position = UDim2.new(0, 11, 0.5, -3)
					orb.BackgroundColor3 = Color3.fromRGB(115, 120, 134)
					orb.BorderSizePixel = 0
					orb.ZIndex = 6
					Instance.new("UICorner", orb).CornerRadius = UDim.new(1, 0)

					local titleLbl = Instance.new("TextLabel", skyRow)
					titleLbl.Size = UDim2.new(1, -(pillW + 32), 1, 0)
					titleLbl.Position = UDim2.new(0, 24, 0, 0)
					titleLbl.BackgroundTransparency = 1
					titleLbl.Text = "Custom Sky"
					titleLbl.TextColor3 = color6
					titleLbl.Font = Enum.Font.GothamBold
					titleLbl.TextSize = fn33(11, 10)
					titleLbl.TextXAlignment = Enum.TextXAlignment.Left
					titleLbl.ZIndex = 6

					local pill = Instance.new("TextButton", skyRow)
					pill.Size = UDim2.new(0, pillW, 0, pillH)
					pill.Position = UDim2.new(1, -(pillW + 8), 0.5, -math.floor(pillH / 2))
					pill.BackgroundColor3 = Color3.fromRGB(20, 21, 27)
					pill.BorderSizePixel = 0
					pill.Text = ""
					pill.AutoButtonColor = false
					pill.ClipsDescendants = true
					pill.ZIndex = 6
					Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 7)
					local pillStroke = Instance.new("UIStroke", pill)
					pillStroke.Color = Color3.fromRGB(48, 51, 62)
					pillStroke.Thickness = 1
					pillStroke.Transparency = 0.25
					pillStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

					local pillLbl = Instance.new("TextLabel", pill)
					pillLbl.Size = UDim2.new(1, -12, 1, -2)
					pillLbl.Position = UDim2.new(0, 6, 0, 0)
					pillLbl.BackgroundTransparency = 1
					pillLbl.Text = tostring((_G._VezyCustomSkyMode == "Off" or not _G._VezyCustomSkyMode) and "None" or _G._VezyCustomSkyMode)
					pillLbl.TextColor3 = Color3.fromRGB(170, 174, 186)
					pillLbl.Font = Enum.Font.GothamBold
					pillLbl.TextSize = fn33(10.5, 9.5)
					pillLbl.TextXAlignment = Enum.TextXAlignment.Center
					pillLbl.TextTruncate = Enum.TextTruncate.AtEnd
					pillLbl.ZIndex = 7

					local trackBg = Instance.new("Frame", pill)
					trackBg.Size = UDim2.new(1, -10, 0, 2)
					trackBg.Position = UDim2.new(0, 5, 1, -3)
					trackBg.BackgroundColor3 = Color3.fromRGB(38, 40, 50)
					trackBg.BorderSizePixel = 0
					trackBg.ZIndex = 7
					Instance.new("UICorner", trackBg).CornerRadius = UDim.new(1, 0)

					local trackFill = Instance.new("Frame", trackBg)
					trackFill.Name = "SkySwatch"
					trackFill.Size = UDim2.new(0, 0, 1, 0)
					trackFill.BackgroundColor3 = Color3.fromRGB(170, 110, 255)
					trackFill.BorderSizePixel = 0
					trackFill.ZIndex = 8
					Instance.new("UICorner", trackFill).CornerRadius = UDim.new(1, 0)

					local function getSkyIndex(name)
						local target = tostring(name or "None"):lower()
						if target == "off" or target == "none" or target == "" then
							return 1
						end
						for i, t in ipairs(vezySkyThemeNames) do
							if t:lower() == target then
								return i
							end
						end
						return 1
					end

					local function refreshSkyCapsuleUI()
						local cur = tostring(_G._VezyCustomSkyMode or "None")
						if cur:lower() == "off" or cur == "" then
							cur = "None"
						end
						local idx = getSkyIndex(cur)
						local skyCol = skyColorMap[vezySkyThemeNames[idx]] or Color3.fromRGB(150, 154, 166)
						local isOff = idx == 1 or cur == "None"
						pillLbl.Text = vezySkyThemeNames[idx] or cur
						orb.BackgroundColor3 = isOff and Color3.fromRGB(85, 89, 102) or skyCol
						trackFill.BackgroundColor3 = skyCol
						trackFill.Size = UDim2.new(isOff and 0 or math.clamp((idx - 1) / math.max(#vezySkyThemeNames - 1, 1), 0.06, 1), 0, 1, 0)
						if isOff then
							pillLbl.TextColor3 = Color3.fromRGB(148, 152, 164)
							pillStroke.Color = Color3.fromRGB(48, 51, 62)
							rowStroke.Color = Color3.fromRGB(34, 34, 40)
						else
							pillLbl.TextColor3 = Color3.fromRGB(244, 246, 252)
							pillStroke.Color = skyCol:Lerp(Color3.fromRGB(52, 55, 66), 0.45)
							rowStroke.Color = skyCol:Lerp(Color3.fromRGB(34, 34, 40), 0.55)
						end
					end

					local function selectSkyByIndex(newIdx)
						local clamped = ((newIdx - 1) % #vezySkyThemeNames) + 1
						local nextName = vezySkyThemeNames[clamped]
						if nextName == _G._VezyCustomSkyMode then
							return
						end
						_G._VezyCustomSkyMode = nextName
						pcall(_G.VezyApplyCustomSky, nextName)
						refreshSkyCapsuleUI()
						if _G.KRIXSaveNowInstant then
							pcall(_G.KRIXSaveNowInstant)
						end
						if _G.KRIXSaveNow then
							pcall(_G.KRIXSaveNow)
						end
					end

					local draggingSky = false
					local draggedSkyMoved = false
					local dragStartX = 0
					pill.InputBegan:Connect(function(inp)
						if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
							draggingSky = true
							draggedSkyMoved = false
							dragStartX = inp.Position.X
						elseif inp.UserInputType == Enum.UserInputType.MouseButton2 then
							selectSkyByIndex(getSkyIndex(_G._VezyCustomSkyMode) - 1)
						end
					end)
					UserInputService.InputChanged:Connect(function(inp)
						if draggingSky and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
							if math.abs(inp.Position.X - dragStartX) >= 5 then
								draggedSkyMoved = true
								local absW = math.max(pill.AbsoluteSize.X, 1)
								local rel = math.clamp((inp.Position.X - pill.AbsolutePosition.X) / absW, 0, 1)
								local targetIdx = math.clamp(math.floor(rel * (#vezySkyThemeNames - 1) + 0.5) + 1, 1, #vezySkyThemeNames)
								selectSkyByIndex(targetIdx)
							end
						end
					end)
					UserInputService.InputEnded:Connect(function(inp)
						if draggingSky and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
							draggingSky = false
							if not draggedSkyMoved then
								selectSkyByIndex(getSkyIndex(_G._VezyCustomSkyMode) + 1)
							end
						end
					end)
					pill.MouseEnter:Connect(function()
						TweenService:Create(pill, TweenInfo.new(0.14), { BackgroundColor3 = Color3.fromRGB(27, 29, 37) }):Play()
					end)
					pill.MouseLeave:Connect(function()
						TweenService:Create(pill, TweenInfo.new(0.14), { BackgroundColor3 = Color3.fromRGB(20, 21, 27) }):Play()
					end)
					fn36(pill, pill)
					_G._VezyRefreshSkyTheme = refreshSkyCapsuleUI
					refreshSkyCapsuleUI()
				end
			end
			_G._VezyStretchFOV = _G._VezyStretchFOV or 120
			do
				local function createVisualStepperRow(layoutOrder, text)
					local frame5 = Instance.new("Frame", Visual)
					frame5.Size = UDim2.new(1, 0, 0, fn33(38, 34))
					frame5.BackgroundColor3 = color3
					frame5.BorderSizePixel = 0
					frame5.LayoutOrder = layoutOrder
					frame5.ZIndex = 4
					frame5.Visible = true
					Instance.new("UICorner", frame5).CornerRadius = UDim.new(0, 12)
					local uiStroke2 = Instance.new("UIStroke", frame5)
					uiStroke2.Color = Color3.fromRGB(35, 35, 45)
					uiStroke2.Thickness = 1
					uiStroke2.Transparency = 0.4
					local instance3 = Instance.new("TextLabel", frame5)
					instance3.Size = UDim2.new(0.5, 0, 1, 0)
					instance3.Position = UDim2.new(0, 12, 0, 0)
					instance3.BackgroundTransparency = 1
					instance3.Text = text
					instance3.TextColor3 = color6
					instance3.Font = Enum.Font.GothamBold
					instance3.TextSize = fn33(12, 11)
					instance3.TextXAlignment = Enum.TextXAlignment.Left
					instance3.ZIndex = 5
					return frame5
				end
				local function clampFOV(arg)
					return math.clamp(math.floor((tonumber(arg) or 70) + 0.5), 20, 120)
				end
				local function clampStretch(arg)
					local num = tonumber(arg)
					if not num then
						return 0
					end
					return math.clamp(math.floor(num + 0.5), 0, 60)
				end
				if _G._StrikeStretchAmount == nil and tonumber(_G._StrikeStretchValue) and tonumber(_G._StrikeStretchValue) < 0.999 then
					_G._StrikeStretchAmount = clampStretch((1 - tonumber(_G._StrikeStretchValue)) * 100)
				end
				_G._StrikeStretchAmount = clampStretch(_G._StrikeStretchAmount)
				_G._VezyCustomFOV = clampFOV(_G._VezyCustomFOV)
				local function applyStretchState()
					local amt = clampStretch(_G._StrikeStretchAmount)
					_G._StrikeStretchAmount = amt
					if amt > 0 then
						flag21 = true
						if _G._StrikeEnableStretchRez then
							pcall(_G._StrikeEnableStretchRez)
						end
					else
						flag21 = false
						if _G._StrikeDisableStretchRez then
							pcall(_G._StrikeDisableStretchRez)
						end
					end
				end
				local function applyFOVState()
					local fovVal = clampFOV(_G._VezyCustomFOV)
					_G._VezyCustomFOV = fovVal
					_G._VezyStretchFOV = fovVal
					if fovVal ~= 70 then
						if _G.VezyEnableFOV then
							pcall(_G.VezyEnableFOV)
						end
					elseif _G.VezyDisableFOV then
						pcall(_G.VezyDisableFOV)
					end
				end
				local stretchRow = createVisualStepperRow(22, "Stretch Rez")
				local refreshStretchStepper = fn42(stretchRow, function()
					return clampStretch(_G._StrikeStretchAmount)
				end, function(arg)
					_G._StrikeStretchAmount = clampStretch(arg)
					applyStretchState()
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end, 0, 60, 5, "%d")
				local fovRow = createVisualStepperRow(23, "FOV")
				local refreshFOVStepper = fn42(fovRow, function()
					return clampFOV(_G._VezyCustomFOV)
				end, function(arg)
					local nextFov = clampFOV(arg)
					if _G.VezySetCustomFOV then
						_G.VezySetCustomFOV(nextFov)
					else
						_G._VezyCustomFOV = nextFov
					end
					applyFOVState()
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end, 20, 120, 5, "%d")
				_G._VezyRefreshCustomFOV = refreshFOVStepper
				_G._VezyRefreshStretchFOV = refreshStretchStepper
				_G._VezyRefreshDisplayMode = function()
					if refreshStretchStepper then
						pcall(refreshStretchStepper)
					end
					if refreshFOVStepper then
						pcall(refreshFOVStepper)
					end
				end
				tbl21.StretchRez = function(arg)
					if type(arg) == "number" then
						_G._StrikeStretchAmount = clampStretch(arg)
					else
						_G._StrikeStretchAmount = arg and 30 or 0
					end
					applyStretchState()
					if refreshStretchStepper then
						pcall(refreshStretchStepper)
					end
				end
				tbl21.CustomFOV = function(arg)
					if type(arg) == "number" then
						_G._VezyCustomFOV = clampFOV(arg)
					else
						_G._VezyCustomFOV = arg and 85 or 70
					end
					applyFOVState()
					if refreshFOVStepper then
						pcall(refreshFOVStepper)
					end
				end
			end
			createFrame(Visual, "ESP", 27)
			_G._StrikeAuraESP = _G._StrikeAuraESP or false
			_G._StrikeBoxedESP = _G._StrikeBoxedESP or false
			_G._StrikeShowTracker = _G._StrikeShowTracker or false
			_G._StrikeAvatarESP = _G._StrikeAvatarESP or false
			_G._StrikeRagdollCountdown = _G._StrikeRagdollCountdown or false
			_G._StrikeAntiTpESP = _G._StrikeAntiTpESP or false
			do
				local tbl27 = { "Tracker", "Avatar", "Timer", "Anti TP" }
				local tbl28 = {
					["Tracker"] = { key = "_StrikeShowTracker", setter = "ShowTracker" },
					Avatar = { key = "_StrikeAvatarESP", setter = "AvatarESP" },
					Timer = { key = "_StrikeRagdollCountdown", setter = "RagdollCountdown" },
					["Anti TP"] = { key = "_StrikeAntiTPESP", setter = "AntiTpESP" },
				}
				local function fn48(arg)
					local v112 = tbl28[arg]
					if arg == "Tracker" then
						return _G._StrikeShowTracker == true or _G._StrikeAuraESP == true or _G._StrikeBoxedESP == true
					end
					return v112 ~= nil and _G[v112.key] == true
				end
				local function fn49(arg, arg2)
					local v112 = tbl28[arg]
					if not v112 then
						return
					end
					local isOn = arg2 and true or false
					_G[v112.key] = isOn
					if arg == "Avatar" and _G._StrikeSetAvatarESP then
						pcall(_G._StrikeSetAvatarESP, isOn)
					end
					if arg == "Tracker" then
						_G._StrikeAuraESP = isOn
						_G._StrikeBoxedESP = isOn
						_G._AdaptESPEnabled = isOn
						_G._AdaptESPShowBox = isOn
						_G._AdaptESPShowTracer = isOn
						if _G._AdaptESPSetEnabled then
							pcall(_G._AdaptESPSetEnabled, isOn)
						end
					end
					if tbl21[v112.setter] then
						pcall(tbl21[v112.setter], isOn)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end
				local function fn50()
					for _, v112 in ipairs(tbl27) do
						if fn48(v112) then
							return true
						end
					end
					return false
				end
				local tbl29 = {}
				local function fn51()
					for _, v112 in ipairs(tbl27) do
						if tbl29[v112] then
							return true
						end
					end
					return false
				end
				local function fn52()
					local tbl30 = {}
					for _, v112 in ipairs(tbl27) do
						if tbl29[v112] then
							tbl30[#tbl30 + 1] = v112
						end
					end
					_G._StrikeESPSelection = table.concat(tbl30, ",")
				end
				local function fn53()
					for _, v112 in ipairs(tbl27) do
						tbl29[v112] = nil
					end
					local strikeESPSelection = _G._StrikeESPSelection
					local v112 = "string"
					if type(strikeESPSelection) == v112 and strikeESPSelection ~= "" then
						for match in string.gmatch(strikeESPSelection, "[^,]+") do
							if match == "Aura" or match == "Box" or match == "Tracker" then
								tbl29.Tracker = true
							elseif tbl28[match] then
								tbl29[match] = true
							end
						end
					elseif type(strikeESPSelection) ~= "string" then
						for _, v113 in ipairs(tbl27) do
							if fn48(v113) then
								tbl29[v113] = true
							end
						end
						fn52()
					end
				end
				fn53()
				if _G._StrikeESPOn == nil then
					_G._StrikeESPOn = fn50()
				end
				local function fn54()
				end
				local flag26 = false
				local function fn55()
					flag26 = true
					for _, v112 in ipairs(tbl27) do
						fn49(v112, _G._StrikeESPOn and tbl29[v112] or false)
					end
					flag26 = false
					fn52()
					fn54()
				end
				local v112, v113 = fn44(Visual, 32, "ESP", "", nil, _G._StrikeESPOn, function(arg)
					_G._StrikeESPOn = arg and true or false
					if _G._StrikeESPOn and not fn51() then
						tbl29.Tracker = true
					end
					fn55()
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end)
				tbl21.ESPMain = v112
				_G._StrikeRefreshESPKind = adaptMakeDropdown(v113, tbl27, function(arg)
					return tbl29[arg] == true
				end, function(arg)
					tbl29[arg] = not tbl29[arg] or nil
					if tbl29[arg] and not _G._StrikeESPOn then
						_G._StrikeESPOn = true
						pcall(v112, true)
					end
					fn55()
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end, 95, v99 + 20, "ESP Type", true)
				fn54 = _G._StrikeRefreshESPKind
				for _, v114 in ipairs(tbl27) do
					tbl21[tbl28[v114].setter] = function(arg)
						if flag26 then
							return
						end
						if arg ~= nil then
							tbl29[v114] = arg and true or nil
							if arg then
								_G._StrikeESPOn = true
							end
							fn52()
						end
						fn54()
						pcall(v112, _G._StrikeESPOn)
					end
				end
				tbl21.AuraESP = function(arg)
					if arg == true and tbl21.ShowTracker then
						tbl21.ShowTracker(true)
					end
				end
				tbl21.BoxedESP = function(arg)
					if arg == true and tbl21.ShowTracker then
						tbl21.ShowTracker(true)
					end
				end
				_G._StrikeSyncESPRow = function()
					fn53()
					if _G._StrikeESPOn == nil then
						_G._StrikeESPOn = fn50()
					end
					fn55()
					pcall(v112, _G._StrikeESPOn)
				end
			end
			createFrame(Visual, "EFFECTS", 34)
			_G._StrikeTronTrail = _G._StrikeTronTrail == true
			tbl21.TronTrail = fn44(Visual, 36, "Tron Trail", "", nil, _G._StrikeTronTrail, function(on)
				_G._StrikeTronTrail = on == true
				if _G._StrikeSetTronTrail then
					pcall(_G._StrikeSetTronTrail, _G._StrikeTronTrail)
				end
				if _G.KRIXSaveNowInstant then
					pcall(_G.KRIXSaveNowInstant)
				end
				if _G.KRIXSaveNow then
					pcall(_G.KRIXSaveNow)
				end
			end)
			tbl21.Optimizer = fn44(Visual, 42, "Anti Lag", "", "Optimizer", tbl20.Optimizer, function(arg)
				tbl20.Optimizer = arg == true
				local handler = arg and _G._AdaptStartAntiLag or _G._AdaptStopAntiLag
				if type(handler) == "function" then
					pcall(handler)
				end
				if _G.KRIXSaveNow then
					_G.KRIXSaveNow()
				end
			end)
			sUM = fn44(Visual, 44, "Ultra Mode", "", nil, false, function(arg)
				flag18 = arg
				local handler = arg and _G._StrikeStartShinyGraphics or _G._StrikeStopShinyGraphics
				if type(handler) == "function" then
					pcall(handler)
				end
				if _G.KRIXSaveNow then
					_G.KRIXSaveNow()
				end
			end)
			tbl21.UltraMode = sUM
			fn44(Visual, 46, "Shiny Mode", "", "RemoveAccessories", tbl20.RemoveAccessories, function(arg)
				local handler = arg and _G._AdaptStartVisualStrip or _G._AdaptStopVisualStrip
				if type(handler) == "function" then
					pcall(handler)
				end
			end)
			createFrame(Visual, "ANTI EO1", 47)
			_G._StrikeShowE01Warning = _G._StrikeShowE01Warning == true
			tbl21.ShowE01Warning = fn44(Visual, 48, "Show E01 Warning", "", nil, _G._StrikeShowE01Warning, function(on)
				_G._StrikeShowE01Warning = on == true
				if not _G._StrikeShowE01Warning then
					_G._StrikeE01StartedAt = nil
					if _G._StrikeE01Gui then
						_G._StrikeE01Gui.Enabled = false
					end
				end
				if _G.KRIXSaveNowInstant then
					pcall(_G.KRIXSaveNowInstant)
				end
				if _G.KRIXSaveNow then
					pcall(_G.KRIXSaveNow)
				end
			end)
			do
				(function()
				local function makeVisualPreviewHeader(parent, title, layoutOrder)
					local hdr = Instance.new("Frame", parent)
					hdr.Size = UDim2.new(1, 0, 0, fn33(22, 19))
					hdr.BackgroundTransparency = 1
					hdr.BorderSizePixel = 0
					hdr.LayoutOrder = layoutOrder
					hdr.ZIndex = 4
					local lbl = Instance.new("TextLabel", hdr)
					lbl.Size = UDim2.new(1, -4, 0, fn33(14, 12))
					lbl.Position = UDim2.new(0, 2, 0, fn33(2, 1))
					lbl.BackgroundTransparency = 1
					lbl.Text = title:upper()
					lbl.TextColor3 = Color3.fromRGB(245, 246, 250)
					lbl.Font = Enum.Font.GothamBlack
					lbl.TextSize = fn33(11, 10)
					lbl.TextXAlignment = Enum.TextXAlignment.Left
					lbl.TextTruncate = Enum.TextTruncate.AtEnd
					lbl.ZIndex = 5
					local line = Instance.new("Frame", hdr)
					line.Size = UDim2.new(1, -4, 0, 1)
					line.Position = UDim2.new(0, 2, 1, -2)
					line.BackgroundColor3 = Color3.fromRGB(220, 224, 235)
					line.BackgroundTransparency = 0.72
					line.BorderSizePixel = 0
					line.ZIndex = 5
					return hdr
				end

				local function makeMiniArrowBtn(parent, txt, pos)
					local btn = Instance.new("TextButton", parent)
					btn.Size = UDim2.new(0, fn33(34, 30), 0, fn33(26, 23))
					btn.Position = pos
					btn.BackgroundColor3 = Color3.fromRGB(22, 23, 29)
					btn.BorderSizePixel = 0
					btn.Text = txt
					btn.TextColor3 = Color3.fromRGB(240, 242, 248)
					btn.Font = Enum.Font.GothamBold
					btn.TextSize = fn33(15, 13)
					btn.AutoButtonColor = false
					btn.ZIndex = 7
					Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
					local st = Instance.new("UIStroke", btn)
					st.Color = Color3.fromRGB(52, 55, 66)
					st.Thickness = 1
					st.Transparency = 0.25
					st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					btn.MouseEnter:Connect(function()
						TweenService:Create(btn, TweenInfo.new(0.14), { BackgroundColor3 = Color3.fromRGB(32, 34, 42) }):Play()
					end)
					btn.MouseLeave:Connect(function()
						TweenService:Create(btn, TweenInfo.new(0.14), { BackgroundColor3 = Color3.fromRGB(22, 23, 29) }):Play()
					end)
					fn36(btn, btn)
					return btn
				end

				--// ANIM PACK CARD ABOVE SKINS //--
				do
					local strikeAnimPackList = _G._StrikeAnimPackList or {
						"Off", "Unwalk", "Try Hard", "Adidas Sports", "Adidas Community", "Adidas Aura",
						"Amazon Unboxed", "Astronaut", "Bubbly", "Cartoon", "Catwalk Glam", "Dancing Through Life",
						"Elder", "Knight", "Levitation", "Mage", "NFL", "Ninja", "No Boundaries", "Pirate",
						"Robot", "Rthro", "Stylish", "Superhero", "Toy", "Vampire", "Werewolf", "Wicked Popular", "Zombie",
					}
					_G._StrikeAnimPackList = strikeAnimPackList
					local cardH = fn33(42, 38)
					local arrowW = fn33(34, 30)
					local arrowH = fn33(26, 23)
					local card = Instance.new("Frame", Visual)
					card.Name = "AnimPackCard"
					card.Size = UDim2.new(1, 0, 0, cardH)
					card.BackgroundColor3 = color3
					card.BorderSizePixel = 0
					card.LayoutOrder = 58
					card.ZIndex = 4
					Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
					local cardStroke = Instance.new("UIStroke", card)
					cardStroke.Color = Color3.fromRGB(34, 34, 40)
					cardStroke.Thickness = 1
					cardStroke.Transparency = 0.15
					local rightReserved = arrowW * 2 + 24
					local titleLbl = Instance.new("TextLabel", card)
					titleLbl.Size = UDim2.new(1, -rightReserved, 0, 14)
					titleLbl.Position = UDim2.new(0, 11, 0, fn33(5, 4))
					titleLbl.BackgroundTransparency = 1
					titleLbl.Text = "Anim Pack"
					titleLbl.TextColor3 = color6
					titleLbl.Font = Enum.Font.GothamBold
					titleLbl.TextSize = fn33(11, 10)
					titleLbl.TextXAlignment = Enum.TextXAlignment.Left
					titleLbl.ZIndex = 6
					local valLbl = Instance.new("TextLabel", card)
					valLbl.Size = UDim2.new(1, -rightReserved, 0, 14)
					valLbl.Position = UDim2.new(0, 11, 0, fn33(21, 19))
					valLbl.BackgroundTransparency = 1
					valLbl.Text = tostring(_G._StrikeAnimPack or "Off")
					valLbl.TextColor3 = Color3.fromRGB(170, 174, 186)
					valLbl.Font = Enum.Font.GothamBold
					valLbl.TextSize = fn33(10.5, 9.5)
					valLbl.TextXAlignment = Enum.TextXAlignment.Left
					valLbl.TextTruncate = Enum.TextTruncate.AtEnd
					valLbl.ZIndex = 6
					local function makeArrow(txt, xOffset)
						local btn = Instance.new("TextButton", card)
						btn.Size = UDim2.new(0, arrowW, 0, arrowH)
						btn.Position = UDim2.new(1, xOffset, 0.5, -math.floor(arrowH / 2))
						btn.BackgroundColor3 = Color3.fromRGB(22, 23, 29)
						btn.BorderSizePixel = 0
						btn.Text = txt
						btn.TextColor3 = Color3.fromRGB(240, 242, 248)
						btn.Font = Enum.Font.GothamBold
						btn.TextSize = fn33(15, 13)
						btn.AutoButtonColor = false
						btn.ZIndex = 7
						Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
						local st = Instance.new("UIStroke", btn)
						st.Color = Color3.fromRGB(52, 55, 66)
						st.Thickness = 1
						st.Transparency = 0.25
						st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
						btn.MouseEnter:Connect(function()
							TweenService:Create(btn, TweenInfo.new(0.14), { BackgroundColor3 = Color3.fromRGB(32, 34, 42) }):Play()
						end)
						btn.MouseLeave:Connect(function()
							TweenService:Create(btn, TweenInfo.new(0.14), { BackgroundColor3 = Color3.fromRGB(22, 23, 29) }):Play()
						end)
						fn36(btn, btn)
						return btn, st
					end
					local prevBtn, prevSt = makeArrow("<", -(arrowW * 2 + 14))
					local nextBtn, nextSt = makeArrow(">", -(arrowW + 9))
					local function refreshAnimPackUI()
						local cur = tostring(_G._StrikeAnimPack or "Off")
						local activeAccent = typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent or color
						local neutralAcc = strikeIsNeutralWhite(activeAccent)
						local onCol = neutralAcc and Color3.fromRGB(245, 246, 250) or activeAccent
						valLbl.Text = cur
						if cur == "Off" then
							valLbl.TextColor3 = Color3.fromRGB(150, 154, 166)
							cardStroke.Color = Color3.fromRGB(34, 34, 40)
							prevSt.Color = Color3.fromRGB(52, 55, 66)
							nextSt.Color = Color3.fromRGB(52, 55, 66)
						else
							valLbl.TextColor3 = onCol
							cardStroke.Color = neutralAcc and Color3.fromRGB(72, 75, 88) or activeAccent:Lerp(Color3.fromRGB(34, 34, 40), 0.35)
							prevSt.Color = neutralAcc and Color3.fromRGB(64, 68, 82) or activeAccent:Lerp(Color3.fromRGB(52, 55, 66), 0.5)
							nextSt.Color = neutralAcc and Color3.fromRGB(64, 68, 82) or activeAccent:Lerp(Color3.fromRGB(52, 55, 66), 0.5)
						end
					end
					local function stepAnimPack(dir)
						local cur = tostring(_G._StrikeAnimPack or "Off"):upper()
						local idx = 1
						for i, p in ipairs(strikeAnimPackList) do
							if p:upper() == cur then
								idx = i
								break
							end
						end
						local nextIdx = (idx - 1 + dir) % #strikeAnimPackList + 1
						local nextName = strikeAnimPackList[nextIdx]
						_G._StrikeAnimPack = nextName
						if _G._RaVeApplySelectedAnimation then
							pcall(_G._RaVeApplySelectedAnimation, nextName)
						end
						refreshAnimPackUI()
						if _G._StrikeRefreshSkinPreviewAnim then
							pcall(_G._StrikeRefreshSkinPreviewAnim)
						end
						if _G.KRIXSaveNowInstant then
							pcall(_G.KRIXSaveNowInstant)
						end
						if _G.KRIXSaveNow then
							pcall(_G.KRIXSaveNow)
						end
					end
					prevBtn.MouseButton1Click:Connect(function()
						stepAnimPack(-1)
					end)
					nextBtn.MouseButton1Click:Connect(function()
						stepAnimPack(1)
					end)
					_G._StrikeRefreshAnimPack = function()
						refreshAnimPackUI()
						if _G._StrikeRefreshSkinPreviewAnim then
							pcall(_G._StrikeRefreshSkinPreviewAnim)
						end
					end
					strikeAccentDropdowns[#strikeAccentDropdowns + 1] = function()
						refreshAnimPackUI()
					end
					refreshAnimPackUI()
				end

				--// SKINS 3D MINIATURE + ACTIVE ANIMATION SYNC //--
				makeVisualPreviewHeader(Visual, "SKINS", 60)
				local skinChoices = {
					"None", "PURPLE", "BLUE", "RED", "BLACK", "GREEN", "WHITE",
					"BLEED 1", "BLEED 2", "BLEED 3", "BLEED 4", "BLEED 5", "BRUJO", "NAVIDAD",
				}
				local function resolveSavedSkinChoice()
					local ds = _G._StrikeDisplaySkin
					if type(ds) == "string" and ds ~= "" and ds ~= "Off" and table.find(skinChoices, ds) then
						return ds
					end
					if _G._StrikeCustomSkin == true and type(_G._StrikeSkinColor) == "string" and table.find(skinChoices, _G._StrikeSkinColor) then
						return _G._StrikeSkinColor
					end
					return "None"
				end
				local skinIndex = table.find(skinChoices, resolveSavedSkinChoice()) or 1
				_G._StrikeDisplaySkin = skinChoices[skinIndex] == "None" and "Off" or skinChoices[skinIndex]
				_G._StrikeCustomSkin = _G._StrikeDisplaySkin ~= "Off"
				if _G._StrikeDisplaySkin ~= "Off" then
					_G._StrikeLastDisplaySkin = _G._StrikeDisplaySkin
				end

				local skinRow = Instance.new("Frame", Visual)
				skinRow.Name = "StrikeSkinPreviewCard"
				skinRow.Size = UDim2.new(1, 0, 0, fn33(94, 84))
				skinRow.BackgroundColor3 = color3
				skinRow.BorderSizePixel = 0
				skinRow.LayoutOrder = 62
				skinRow.ZIndex = 4
				Instance.new("UICorner", skinRow).CornerRadius = UDim.new(0, 12)
				local skinRowStroke = Instance.new("UIStroke", skinRow)
				skinRowStroke.Color = Color3.fromRGB(38, 40, 50)
				skinRowStroke.Thickness = 1
				skinRowStroke.Transparency = 0.25
				skinRowStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

				local vpSize = fn33(74, 66)
				local rightX = vpSize + 22
				local skinVp = Instance.new("ViewportFrame", skinRow)
				skinVp.Name = "SkinViewport"
				skinVp.Size = UDim2.new(0, vpSize, 0, vpSize)
				skinVp.Position = UDim2.new(0, 10, 0.5, -math.floor(vpSize / 2))
				skinVp.BackgroundColor3 = Color3.fromRGB(20, 21, 27)
				skinVp.BorderSizePixel = 0
				skinVp.Ambient = Color3.fromRGB(225, 228, 238)
				skinVp.LightColor = Color3.fromRGB(255, 255, 255)
				skinVp.LightDirection = Vector3.new(-0.35, -0.65, -0.75)
				skinVp.ZIndex = 6
				Instance.new("UICorner", skinVp).CornerRadius = UDim.new(0, 10)
				local skinVpStroke = Instance.new("UIStroke", skinVp)
				skinVpStroke.Color = Color3.fromRGB(48, 50, 62)
				skinVpStroke.Thickness = 1
				skinVpStroke.Transparency = 0.2

				local skinWorld = Instance.new("WorldModel", skinVp)
				local skinCam = Instance.new("Camera", skinVp)
				skinCam.FieldOfView = 36
				skinCam.CFrame = CFrame.lookAt(Vector3.new(0, 0.4, 5.8), Vector3.new(0, 0.35, 0))
				skinVp.CurrentCamera = skinCam

				local skinLoading = Instance.new("TextLabel", skinVp)
				skinLoading.Size = UDim2.fromScale(1, 1)
				skinLoading.BackgroundTransparency = 1
				skinLoading.Text = "..."
				skinLoading.Font = Enum.Font.GothamBold
				skinLoading.TextSize = 11
				skinLoading.TextColor3 = Color3.fromRGB(150, 154, 168)
				skinLoading.ZIndex = 7

				local skinTitle = Instance.new("TextLabel", skinRow)
				skinTitle.Size = UDim2.new(0, fn33(62, 54), 0, fn33(18, 16))
				skinTitle.Position = UDim2.new(0, rightX, 0, fn33(10, 8))
				skinTitle.BackgroundTransparency = 1
				skinTitle.Text = "Skin 3D"
				skinTitle.TextColor3 = Color3.fromRGB(246, 247, 252)
				skinTitle.Font = Enum.Font.GothamBold
				skinTitle.TextSize = fn33(14, 12)
				skinTitle.TextXAlignment = Enum.TextXAlignment.Left
				skinTitle.ZIndex = 6

				local skinStateLbl = Instance.new("TextLabel", skinRow)
				skinStateLbl.Size = UDim2.new(0, fn33(40, 34), 0, fn33(16, 14))
				skinStateLbl.Position = UDim2.new(0, rightX + fn33(60, 52), 0, fn33(11, 9))
				skinStateLbl.BackgroundTransparency = 1
				skinStateLbl.Text = "OFF"
				skinStateLbl.TextColor3 = Color3.fromRGB(145, 149, 162)
				skinStateLbl.Font = Enum.Font.GothamBold
				skinStateLbl.TextSize = fn33(11, 10)
				skinStateLbl.TextXAlignment = Enum.TextXAlignment.Left
				skinStateLbl.ZIndex = 6

				local skinLabel = Instance.new("TextLabel", skinRow)
				skinLabel.Size = UDim2.new(1, -(rightX + fn33(60, 54)), 0, fn33(16, 14))
				skinLabel.Position = UDim2.new(0, rightX, 0, fn33(29, 25))
				skinLabel.BackgroundTransparency = 1
				skinLabel.Text = skinChoices[skinIndex]
				skinLabel.TextColor3 = Color3.fromRGB(178, 182, 196)
				skinLabel.Font = Enum.Font.GothamMedium
				skinLabel.TextSize = fn33(11, 10)
				skinLabel.TextXAlignment = Enum.TextXAlignment.Left
				skinLabel.TextTruncate = Enum.TextTruncate.AtEnd
				skinLabel.ZIndex = 6

				local skinLeftBtn = makeMiniArrowBtn(skinRow, "<", UDim2.new(0, rightX, 1, -fn33(34, 30)))
				local skinRightBtn = makeMiniArrowBtn(skinRow, ">", UDim2.new(0, rightX + fn33(40, 36), 1, -fn33(34, 30)))

				local skinAnimLbl = Instance.new("TextLabel", skinRow)
				skinAnimLbl.Size = UDim2.new(1, -(rightX + fn33(84, 74)), 0, fn33(16, 14))
				skinAnimLbl.Position = UDim2.new(0, rightX + fn33(78, 70), 1, -fn33(29, 25))
				skinAnimLbl.BackgroundTransparency = 1
				skinAnimLbl.Text = "Anim: Default"
				skinAnimLbl.TextColor3 = Color3.fromRGB(132, 136, 150)
				skinAnimLbl.Font = Enum.Font.GothamMedium
				skinAnimLbl.TextSize = fn33(9, 8)
				skinAnimLbl.TextXAlignment = Enum.TextXAlignment.Right
				skinAnimLbl.TextTruncate = Enum.TextTruncate.AtEnd
				skinAnimLbl.ZIndex = 6

				local skinToggleSetter = fn43(skinRow, _G._StrikeDisplaySkin ~= "Off")
				local skinToggleHit = Instance.new("TextButton", skinRow)
				skinToggleHit.Name = "SkinToggleHit"
				skinToggleHit.Size = UDim2.new(0, fn33(56, 50), 0, fn33(34, 30))
				skinToggleHit.Position = UDim2.new(1, -fn33(60, 54), 0.5, -fn33(17, 15))
				skinToggleHit.BackgroundTransparency = 1
				skinToggleHit.Text = ""
				skinToggleHit.AutoButtonColor = false
				skinToggleHit.ZIndex = 10

				local skinPreviewRig = nil
				local skinPreviewAnimTrack = nil
				local skinPreviewAnimObj = nil
				local skinPreviewCenterY = 0.35
				local skinPreviewDist = 5.6
				local skinPreviewBuildToken = 0
				local lastBuiltSkinChoice = nil

				local function stopSkinPreviewAnim()
					if skinPreviewAnimTrack then
						pcall(function() skinPreviewAnimTrack:Stop(0) end)
						pcall(function() skinPreviewAnimTrack:Destroy() end)
						skinPreviewAnimTrack = nil
					end
					if skinPreviewAnimObj then
						pcall(function() skinPreviewAnimObj:Destroy() end)
						skinPreviewAnimObj = nil
					end
				end

				local function resolveActivePreviewAnim()
					local pack = tostring(_G._StrikeAnimPack or "Off")
					if (tbl20 and tbl20.Unwalk == true) or (_G._AdaptUnwalk and _G._AdaptUnwalk.enabled) then
						pack = "Unwalk"
					end
					if skinAnimLbl and skinAnimLbl.Parent then
						skinAnimLbl.Text = (pack == "Off" or pack == "") and "Anim: Default" or ("Anim: " .. pack)
					end
					if pack == "Unwalk" then
						return nil, pack
					end
					if pack == "Try Hard" then
						return "rbxassetid://133806214992291", pack
					end
					local packs = _G._RaVeAnimationPacks
					local packData = packs and (packs[pack] or (pack == "Levitation" and packs.Levitate))
					if type(packData) == "table" and packData[1] and packData[1][1] then
						return "rbxassetid://" .. tostring(packData[1][1]), pack
					end
					local ch = localPlayer and localPlayer.Character
					local animate = ch and ch:FindFirstChild("Animate")
					local idleFolder = animate and animate:FindFirstChild("idle")
					local anim1 = idleFolder and idleFolder:FindFirstChild("Animation1")
					if anim1 and type(anim1.AnimationId) == "string" and anim1.AnimationId ~= "" then
						return anim1.AnimationId, pack
					end
					return "rbxassetid://507766388", pack
				end

				local function applySkinPreviewAnimation()
					stopSkinPreviewAnim()
					local animId = resolveActivePreviewAnim()
					if not animId or not skinPreviewRig or not skinPreviewRig.Parent then
						return
					end
					local hum = skinPreviewRig:FindFirstChildOfClass("Humanoid")
					if not hum then
						return
					end
					local animator = hum:FindFirstChildOfClass("Animator") or Instance.new("Animator", hum)
					local anim = Instance.new("Animation")
					anim.Name = "StrikePreviewAnim"
					anim.AnimationId = animId
					skinPreviewAnimObj = anim
					local okTrack, track = pcall(function()
						return animator:LoadAnimation(anim)
					end)
					if okTrack and track then
						skinPreviewAnimTrack = track
						pcall(function()
							track.Looped = true
							track.Priority = Enum.AnimationPriority.Action
							track:Play(0.08)
						end)
					end
				end

				local function attachPreviewAccessory(rig, acc)
					local handle = acc:FindFirstChild("Handle", true)
					local hum = rig:FindFirstChildOfClass("Humanoid")
					if hum then
						pcall(function() hum:AddAccessory(acc) end)
					end
					if not acc.Parent then
						acc.Parent = rig
					end
					if handle and handle:IsA("BasePart") then
						handle.Anchored = false
						handle.CanCollide = false
						handle.CanTouch = false
						handle.CanQuery = false
						handle.Massless = true
						handle.CastShadow = false
						local hAtt = handle:FindFirstChildWhichIsA("Attachment")
						local tAtt = nil
						if hAtt then
							for _, d in ipairs(rig:GetDescendants()) do
								if d:IsA("Attachment") and d.Name == hAtt.Name and not d:IsDescendantOf(acc) then
									tAtt = d
									break
								end
							end
						end
						if tAtt and tAtt.Parent and tAtt.Parent:IsA("BasePart") then
							handle.CFrame = tAtt.Parent.CFrame * tAtt.CFrame * hAtt.CFrame:Inverse()
							if not handle:FindFirstChild("StrikePreviewWeld") then
								local w = Instance.new("WeldConstraint", handle)
								w.Name = "StrikePreviewWeld"
								w.Part0 = tAtt.Parent
								w.Part1 = handle
							end
						end
					end
				end

				local function buildSkinPreviewRig(choice)
					skinPreviewBuildToken = skinPreviewBuildToken + 1
					local tok = skinPreviewBuildToken
					skinLoading.Visible = true
					skinLoading.Text = "..."
					task.spawn(function()
						local isNone = (choice == nil or choice == "" or choice == "None" or choice == "Off")
						if not isNone then
							for _ = 1, 30 do
								if tok ~= skinPreviewBuildToken or fn26() then return end
								if _G._StrikeBuildSetDescription and _G._StrikeSkinSets then break end
								task.wait(0.1)
							end
						end
						if tok ~= skinPreviewBuildToken or fn26() or not skinWorld or not skinWorld.Parent then
							return
						end

						local rig = nil
						local setData = (not isNone and _G._StrikeSkinSets) and _G._StrikeSkinSets[choice] or nil
						local desc = nil

						if isNone then
							pcall(function()
								local chHum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
								if chHum then desc = chHum:GetAppliedDescription():Clone() end
							end)
							if not desc then
								pcall(function()
									desc = Players:GetHumanoidDescriptionFromUserIdAsync(localPlayer.UserId)
								end)
							end
							if not desc then
								pcall(function()
									desc = Players:GetHumanoidDescriptionFromUserId(localPlayer.UserId)
								end)
							end
						elseif _G._StrikeBuildSetDescription then
							desc = _G._StrikeBuildSetDescription(choice)
						end

						if desc then
							if not pcall(function()
								rig = Players:CreateHumanoidModelFromDescriptionAsync(desc, Enum.HumanoidRigType.R15)
							end) or not rig then
								pcall(function()
									rig = Players:CreateHumanoidModelFromDescription(desc, Enum.HumanoidRigType.R15)
								end)
							end
							pcall(function() desc:Destroy() end)
						end

						if not rig and isNone and localPlayer.Character then
							pcall(function()
								local prevArch = localPlayer.Character.Archivable
								localPlayer.Character.Archivable = true
								rig = localPlayer.Character:Clone()
								localPlayer.Character.Archivable = prevArch
							end)
						end

						if tok ~= skinPreviewBuildToken or fn26() or not skinWorld or not skinWorld.Parent then
							if rig then pcall(function() rig:Destroy() end) end
							return
						end

						if not rig then
							skinLoading.Text = "N/A"
							return
						end

						for _, d in ipairs(rig:GetDescendants()) do
							if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("Sound") or d:IsA("ForceField") or d:IsA("Highlight") then
								pcall(function() d:Destroy() end)
							end
						end

						local hum = rig:FindFirstChildOfClass("Humanoid")
						if hum then
							hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
							hum.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
							hum.AutoRotate = false
							for _, st in ipairs({
								Enum.HumanoidStateType.FallingDown,
								Enum.HumanoidStateType.Ragdoll,
								Enum.HumanoidStateType.GettingUp,
								Enum.HumanoidStateType.Climbing,
								Enum.HumanoidStateType.Swimming,
								Enum.HumanoidStateType.Seated,
								Enum.HumanoidStateType.PlatformStanding,
							}) do
								pcall(function() hum:SetStateEnabled(st, false) end)
							end
						end

						if setData then
							if setData.shirtTemplate then
								for _, c in ipairs(rig:GetChildren()) do
									if c:IsA("Shirt") or c:IsA("Pants") then c:Destroy() end
								end
								local sh = Instance.new("Shirt", rig)
								sh.ShirtTemplate = setData.shirtTemplate
								local pn = Instance.new("Pants", rig)
								pn.PantsTemplate = setData.pantsTemplate
							end
							local head = rig:FindFirstChild("Head")
							local hMesh = head and head:FindFirstChildOfClass("SpecialMesh")
							if setData.headMesh and hMesh then
								hMesh.MeshId = setData.headMesh
								hMesh.TextureId = setData.headTexture or ""
							end
							if setData.headless == true and head then
								head.Transparency = 1
								for _, c in ipairs(head:GetChildren()) do
									if c:IsA("Decal") or c:IsA("Texture") then c.Transparency = 1 end
								end
							end
							if setData.color then
								for _, d in ipairs(rig:GetDescendants()) do
									if d:IsA("BasePart") and d:FindFirstAncestorOfClass("Accessory") then
										d.Color = setData.color
										if d:IsA("UnionOperation") then d.UsePartColor = true end
									end
								end
							end
						end

						rig.PrimaryPart = rig:FindFirstChild("HumanoidRootPart") or rig.PrimaryPart
						for _, d in ipairs(rig:GetDescendants()) do
							if d:IsA("BasePart") then
								d.CanCollide = false
								d.CanTouch = false
								d.CanQuery = false
								d.CastShadow = false
								d.Massless = true
								d.Anchored = (d == rig.PrimaryPart)
							end
						end

						stopSkinPreviewAnim()
						if skinPreviewRig then
							pcall(function() skinPreviewRig:Destroy() end)
							skinPreviewRig = nil
						end
						pcall(function() rig:PivotTo(CFrame.new()) end)
						rig.Parent = skinWorld
						skinPreviewRig = rig
						lastBuiltSkinChoice = isNone and "None" or choice
						task.wait()
						if tok ~= skinPreviewBuildToken or fn26() or not rig.Parent then
							return
						end
						for _, acc in ipairs(rig:GetChildren()) do
							if acc:IsA("Accessory") then
								attachPreviewAccessory(rig, acc)
							end
						end
						local okBox, cf, sz = pcall(function() return rig:GetBoundingBox() end)
						if okBox and sz then
							skinPreviewCenterY = cf.Position.Y + 0.15
							skinPreviewDist = math.clamp(math.max(sz.X, sz.Y, sz.Z) * 1.18, 4.6, 8.2)
						else
							skinPreviewCenterY = 0.35
							skinPreviewDist = 5.6
						end
						skinLoading.Visible = false
						applySkinPreviewAnimation()
					end)
				end

				local function renderSkinCard(sel)
					skinIndex = table.find(skinChoices, sel) or 1
					local normalized = skinChoices[skinIndex]
					local isOff = normalized == "None"
					local accentCol = (_G._StrikeSkinColors and _G._StrikeSkinColors[normalized]) or Color3.fromRGB(215, 220, 232)
					skinLabel.Text = isOff and "Tu Avatar" or normalized
					skinLabel.TextColor3 = isOff and Color3.fromRGB(142, 146, 160) or accentCol
					skinStateLbl.Text = isOff and "OFF" or "ON"
					skinStateLbl.TextColor3 = isOff and Color3.fromRGB(142, 146, 160) or Color3.fromRGB(246, 247, 252)
					skinRowStroke.Color = isOff and Color3.fromRGB(38, 40, 50) or accentCol
					skinRowStroke.Transparency = isOff and 0.25 or 0.45
					skinVp.ImageColor3 = isOff and Color3.fromRGB(175, 178, 190) or Color3.new(1, 1, 1)
					skinToggleSetter(not isOff)
					if lastBuiltSkinChoice ~= normalized then
						buildSkinPreviewRig(normalized)
					end
					resolveActivePreviewAnim()
				end

				local function applySelectedSkinChoice(sel, shouldSave)
					skinIndex = table.find(skinChoices, sel) or 1
					local normalized = skinChoices[skinIndex]
					local target = normalized == "None" and "Off" or normalized
					_G._StrikeDisplaySkin = target
					_G._StrikeCustomSkin = target ~= "Off"
					if target ~= "Off" then
						_G._StrikeSkinColor = target
						_G._StrikeLastDisplaySkin = target
					end
					renderSkinCard(normalized)
					if _G.StrikeDisplaySkin and type(_G.StrikeDisplaySkin.setSkin) == "function" then
						pcall(_G.StrikeDisplaySkin.setSkin, target, false)
					elseif type(_G._StrikeSetCustomSkin) == "function" then
						pcall(_G._StrikeSetCustomSkin, _G._StrikeCustomSkin)
					end
					if shouldSave then
						if _G.KRIXSaveNowInstant then pcall(_G.KRIXSaveNowInstant) end
						if _G.KRIXSaveNow then pcall(_G.KRIXSaveNow) end
					end
				end

				skinLeftBtn.MouseButton1Click:Connect(function()
					local nextIdx = ((skinIndex - 2) % #skinChoices) + 1
					applySelectedSkinChoice(skinChoices[nextIdx], true)
				end)
				skinRightBtn.MouseButton1Click:Connect(function()
					local nextIdx = (skinIndex % #skinChoices) + 1
					applySelectedSkinChoice(skinChoices[nextIdx], true)
				end)
				skinToggleHit.MouseButton1Click:Connect(function()
					if skinChoices[skinIndex] == "None" then
						local pick = (_G._StrikeLastDisplaySkin and _G._StrikeLastDisplaySkin ~= "Off" and table.find(skinChoices, _G._StrikeLastDisplaySkin)) and _G._StrikeLastDisplaySkin
							or (_G._StrikeSkinColor and _G._StrikeSkinColor ~= "Off" and table.find(skinChoices, _G._StrikeSkinColor) and _G._StrikeSkinColor)
							or "PURPLE"
						applySelectedSkinChoice(pick, true)
					else
						applySelectedSkinChoice("None", true)
					end
				end)

				_G.StrikeDisplaySkinSelectorRefresh = function(name)
					local sel = (name == nil or name == "" or name == "Off") and "None" or name
					renderSkinCard(sel)
				end
				_G._StrikeRefreshCustomSkin = function()
					local sel = (_G._StrikeDisplaySkin == nil or _G._StrikeDisplaySkin == "" or _G._StrikeDisplaySkin == "Off") and "None" or _G._StrikeDisplaySkin
					_G.StrikeDisplaySkinSelectorRefresh(sel)
				end
				_G._StrikeRefreshSkinPreviewRig = function()
					local sel = (_G._StrikeDisplaySkin == nil or _G._StrikeDisplaySkin == "" or _G._StrikeDisplaySkin == "Off") and "None" or _G._StrikeDisplaySkin
					lastBuiltSkinChoice = nil
					renderSkinCard(sel)
				end
				_G._StrikeRefreshSkinPreviewAnim = function()
					applySkinPreviewAnimation()
				end
				tbl21.CustomSkin = function(arg)
					if type(arg) == "string" then
						local sel = (arg == "Off" or arg == "") and "None" or arg
						applySelectedSkinChoice(sel, false)
					elseif arg == true then
						local pick = (_G._StrikeDisplaySkin and _G._StrikeDisplaySkin ~= "Off") and _G._StrikeDisplaySkin or (_G._StrikeSkinColor or "PURPLE")
						applySelectedSkinChoice(pick, false)
					else
						applySelectedSkinChoice("None", false)
					end
				end
				_G._StrikeOnSetPicked = function(strikeSkinColor)
					applySelectedSkinChoice(strikeSkinColor or "PURPLE", true)
				end

				--// MINECRAFT (BAT 3D) MINIATURE CARD //--
				makeVisualPreviewHeader(Visual, "MINECRAFT", 63)
				local swordChoices = {
					"Off",
					"Default",
					"Abyss Blue",
					"Venom Green",
					"Royal Gold",
					"Velvet Rose",
					"Crimson Night",
					"RGB",
				}
				local swordAccentMap = {
					Off = Color3.fromRGB(138, 142, 156),
					Default = Color3.fromRGB(92, 206, 232),
					["Abyss Blue"] = Color3.fromRGB(48, 115, 255),
					["Venom Green"] = Color3.fromRGB(35, 240, 95),
					["Royal Gold"] = Color3.fromRGB(255, 205, 45),
					["Velvet Rose"] = Color3.fromRGB(240, 60, 130),
					["Crimson Night"] = Color3.fromRGB(210, 35, 60),
					RGB = Color3.fromRGB(190, 120, 255),
				}
				local swordPartColorMap = {
					["Abyss Blue"] = Color3.fromRGB(0, 40, 150),
					["Venom Green"] = Color3.fromRGB(20, 255, 50),
					["Royal Gold"] = Color3.fromRGB(255, 200, 0),
					["Velvet Rose"] = Color3.fromRGB(220, 20, 100),
					["Crimson Night"] = Color3.fromRGB(90, 0, 20),
				}
				local function resolveSavedSwordChoice()
					local saved = _G._StrikeSwordSkin
					if type(saved) == "string" and table.find(swordChoices, saved) then
						return saved
					end
					return "Off"
				end
				local swordIndex = table.find(swordChoices, resolveSavedSwordChoice()) or 1
				_G._StrikeSwordSkin = swordChoices[swordIndex]
				if _G._StrikeSwordSkin ~= "Off" then
					_G._StrikeLastSwordSkin = _G._StrikeSwordSkin
				end

				local swordRow = Instance.new("Frame", Visual)
				swordRow.Name = "StrikeSwordSkinCard"
				swordRow.Size = UDim2.new(1, 0, 0, fn33(94, 84))
				swordRow.BackgroundColor3 = color3
				swordRow.BorderSizePixel = 0
				swordRow.LayoutOrder = 64
				swordRow.ZIndex = 4
				Instance.new("UICorner", swordRow).CornerRadius = UDim.new(0, 12)
				local swordRowStroke = Instance.new("UIStroke", swordRow)
				swordRowStroke.Color = Color3.fromRGB(38, 40, 50)
				swordRowStroke.Thickness = 1
				swordRowStroke.Transparency = 0.25
				swordRowStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

				local swordVp = Instance.new("ViewportFrame", swordRow)
				swordVp.Name = "SwordViewport"
				swordVp.Size = UDim2.new(0, vpSize, 0, vpSize)
				swordVp.Position = UDim2.new(0, 10, 0.5, -math.floor(vpSize / 2))
				swordVp.BackgroundColor3 = Color3.fromRGB(20, 21, 27)
				swordVp.BorderSizePixel = 0
				swordVp.Ambient = Color3.fromRGB(235, 238, 245)
				swordVp.LightColor = Color3.fromRGB(255, 255, 255)
				swordVp.LightDirection = Vector3.new(-0.35, -0.65, -0.75)
				swordVp.ZIndex = 6
				Instance.new("UICorner", swordVp).CornerRadius = UDim.new(0, 10)
				local swordVpStroke = Instance.new("UIStroke", swordVp)
				swordVpStroke.Color = Color3.fromRGB(48, 50, 62)
				swordVpStroke.Thickness = 1
				swordVpStroke.Transparency = 0.2

				local swordWorld = Instance.new("WorldModel", swordVp)
				local swordCam = Instance.new("Camera", swordVp)
				swordCam.FieldOfView = 38
				swordCam.CFrame = CFrame.lookAt(Vector3.new(0, 0.45, 3.2), Vector3.new(0, 0, 0))
				swordVp.CurrentCamera = swordCam

				local swordTitle = Instance.new("TextLabel", swordRow)
				swordTitle.Name = "SwordTitle"
				swordTitle.Size = UDim2.new(0, fn33(62, 54), 0, fn33(18, 16))
				swordTitle.Position = UDim2.new(0, rightX, 0, fn33(10, 8))
				swordTitle.BackgroundTransparency = 1
				swordTitle.Text = "Bat 3D"
				swordTitle.TextColor3 = Color3.fromRGB(246, 247, 252)
				swordTitle.Font = Enum.Font.GothamBold
				swordTitle.TextSize = fn33(14, 12)
				swordTitle.TextXAlignment = Enum.TextXAlignment.Left
				swordTitle.ZIndex = 6

				local swordStateLbl = Instance.new("TextLabel", swordRow)
				swordStateLbl.Name = "SwordState"
				swordStateLbl.Size = UDim2.new(0, fn33(40, 34), 0, fn33(16, 14))
				swordStateLbl.Position = UDim2.new(0, rightX + fn33(60, 52), 0, fn33(11, 9))
				swordStateLbl.BackgroundTransparency = 1
				swordStateLbl.Text = "OFF"
				swordStateLbl.TextColor3 = Color3.fromRGB(145, 149, 162)
				swordStateLbl.Font = Enum.Font.GothamBold
				swordStateLbl.TextSize = fn33(11, 10)
				swordStateLbl.TextXAlignment = Enum.TextXAlignment.Left
				swordStateLbl.ZIndex = 6

				local swordSubtitle = Instance.new("TextLabel", swordRow)
				swordSubtitle.Name = "SwordSkinName"
				swordSubtitle.Size = UDim2.new(1, -(rightX + fn33(60, 54)), 0, fn33(16, 14))
				swordSubtitle.Position = UDim2.new(0, rightX, 0, fn33(29, 25))
				swordSubtitle.BackgroundTransparency = 1
				swordSubtitle.Text = "No skin"
				swordSubtitle.TextColor3 = Color3.fromRGB(130, 134, 146)
				swordSubtitle.Font = Enum.Font.GothamMedium
				swordSubtitle.TextSize = fn33(11, 10)
				swordSubtitle.TextXAlignment = Enum.TextXAlignment.Left
				swordSubtitle.TextTruncate = Enum.TextTruncate.AtEnd
				swordSubtitle.ZIndex = 6

				local swordLeftBtn = makeMiniArrowBtn(swordRow, "<", UDim2.new(0, rightX, 1, -fn33(34, 30)))
				swordLeftBtn.Name = "PrevSwordBtn"
				local swordRightBtn = makeMiniArrowBtn(swordRow, ">", UDim2.new(0, rightX + fn33(40, 36), 1, -fn33(34, 30)))
				swordRightBtn.Name = "NextSwordBtn"

				local swordToggleSetter = fn43(swordRow, _G._StrikeSwordSkin ~= "Off")
				local swordToggleHit = Instance.new("TextButton", swordRow)
				swordToggleHit.Name = "SwordQuickToggle"
				swordToggleHit.Size = UDim2.new(0, fn33(56, 50), 0, fn33(34, 30))
				swordToggleHit.Position = UDim2.new(1, -fn33(60, 54), 0.5, -fn33(17, 15))
				swordToggleHit.BackgroundTransparency = 1
				swordToggleHit.Text = ""
				swordToggleHit.AutoButtonColor = false
				swordToggleHit.ZIndex = 10

				local swordPreviewPart = nil
				local swordOrigColor = nil
				local swordOrigVertexColor = nil
				local swordOrigUsePartColor = nil
				local swordSpinRadius = 3.2

				local function applySwordPreviewColor(col)
					if not swordPreviewPart or not swordPreviewPart.Parent then
						return
					end
					if col then
						swordPreviewPart.Color = col
						if swordPreviewPart:IsA("UnionOperation") then
							swordPreviewPart.UsePartColor = true
						end
						local sm = swordPreviewPart:FindFirstChildWhichIsA("SpecialMesh")
						if sm then
							sm.VertexColor = Vector3.new(col.R, col.G, col.B)
						end
					else
						if swordOrigColor then swordPreviewPart.Color = swordOrigColor end
						if swordPreviewPart:IsA("UnionOperation") and swordOrigUsePartColor ~= nil then
							swordPreviewPart.UsePartColor = swordOrigUsePartColor
						end
						local sm = swordPreviewPart:FindFirstChildWhichIsA("SpecialMesh")
						if sm and swordOrigVertexColor then
							sm.VertexColor = swordOrigVertexColor
						end
					end
				end

				task.spawn(function()
					local InsertSvc = game:GetService("InsertService")
					local tpl = nil
					for _ = 1, 5 do
						if fn26() or not swordWorld or not swordWorld.Parent then return end
						pcall(function()
							local objects = game:GetObjects("rbxassetid://18566246244")
							if type(objects) ~= "table" or #objects == 0 then
								local loaded = InsertSvc:LoadAsset(18566246244)
								if loaded then objects = { loaded } end
							end
							if type(objects) == "table" and #objects > 0 then
								local m = objects[1]
								local part = m:IsA("BasePart") and m or m:FindFirstChildWhichIsA("BasePart", true)
								if part then
									tpl = part:Clone()
								end
								pcall(function() m:Destroy() end)
							end
						end)
						if tpl then break end
						task.wait(0.8)
					end
					if not tpl or fn26() or not swordWorld or not swordWorld.Parent then return end
					for _, c in ipairs(tpl:GetChildren()) do
						if c:IsA("Weld") or c:IsA("WeldConstraint") or c:IsA("Sound") then c:Destroy() end
					end
					tpl.Name = "SwordPreviewMesh"
					tpl.Anchored = true
					tpl.CanCollide = false
					tpl.CastShadow = false
					tpl.Transparency = 0
					tpl.LocalTransparencyModifier = 0
					swordOrigColor = tpl.Color
					swordOrigUsePartColor = tpl:IsA("UnionOperation") and tpl.UsePartColor or nil
					local sm = tpl:FindFirstChildWhichIsA("SpecialMesh")
					swordOrigVertexColor = sm and sm.VertexColor or nil
					local sz = tpl.Size
					local maxDim = math.max(sz.X, sz.Y, sz.Z, 1.5)
					swordSpinRadius = math.clamp(maxDim * 1.48, 2.4, 7.5)
					swordCam.CFrame = CFrame.lookAt(Vector3.new(0, swordSpinRadius * 0.16, swordSpinRadius), Vector3.new(0, 0, 0))
					tpl.CFrame = CFrame.Angles(math.rad(-20), 0, math.rad(36))
					tpl.Parent = swordWorld
					swordPreviewPart = tpl
					local curChoice = _G._StrikeSwordSkin or "Off"
					if curChoice == "RGB" then
						applySwordPreviewColor(Color3.fromHSV((tick() % 3) / 3, 1, 1))
					else
						applySwordPreviewColor(swordPartColorMap[curChoice])
					end
				end)

				local function renderSwordCard(choice)
					local idx = table.find(swordChoices, choice) or 1
					swordIndex = idx
					local resolved = swordChoices[idx]
					local isOff = resolved == "Off"
					local accentCol = swordAccentMap[resolved] or Color3.fromRGB(220, 224, 235)
					swordStateLbl.Text = isOff and "OFF" or "ON"
					swordStateLbl.TextColor3 = isOff and Color3.fromRGB(145, 149, 162) or Color3.fromRGB(246, 247, 252)
					swordSubtitle.Text = isOff and "No skin" or (resolved == "Default" and "Diamond Sword" or resolved)
					swordSubtitle.TextColor3 = isOff and Color3.fromRGB(128, 132, 144) or accentCol
					swordRowStroke.Color = isOff and Color3.fromRGB(38, 40, 50) or accentCol
					swordRowStroke.Transparency = isOff and 0.25 or 0.45
					swordVp.ImageColor3 = isOff and Color3.fromRGB(140, 144, 158) or Color3.new(1, 1, 1)
					swordToggleSetter(not isOff)
					if resolved == "RGB" then
						applySwordPreviewColor(Color3.fromHSV((tick() % 3) / 3, 1, 1))
					else
						applySwordPreviewColor(swordPartColorMap[resolved])
					end
				end

				local function applySelectedSwordChoice(sel, shouldSave)
					local idx = table.find(swordChoices, sel) or 1
					local resolved = swordChoices[idx]
					_G._StrikeSwordSkin = resolved
					if resolved ~= "Off" then
						_G._StrikeLastSwordSkin = resolved
					end
					renderSwordCard(resolved)
					if _G.StrikeWeaponSkins and type(_G.StrikeWeaponSkins.Set) == "function" then
						pcall(_G.StrikeWeaponSkins.Set, resolved, false)
					end
					if shouldSave then
						if _G.KRIXSaveNowInstant then pcall(_G.KRIXSaveNowInstant) end
						if _G.KRIXSaveNow then pcall(_G.KRIXSaveNow) end
					end
				end

				swordLeftBtn.MouseButton1Click:Connect(function()
					local nextIdx = ((swordIndex - 2) % #swordChoices) + 1
					applySelectedSwordChoice(swordChoices[nextIdx], true)
				end)
				swordRightBtn.MouseButton1Click:Connect(function()
					local nextIdx = (swordIndex % #swordChoices) + 1
					applySelectedSwordChoice(swordChoices[nextIdx], true)
				end)
				swordToggleHit.MouseButton1Click:Connect(function()
					if swordChoices[swordIndex] == "Off" then
						local target = (_G._StrikeLastSwordSkin and _G._StrikeLastSwordSkin ~= "Off" and table.find(swordChoices, _G._StrikeLastSwordSkin)) and _G._StrikeLastSwordSkin or "Default"
						applySelectedSwordChoice(target, true)
					else
						applySelectedSwordChoice("Off", true)
					end
				end)

				_G._StrikeSwordSkinUpdateRGB = function(hsvColor)
					if _G._StrikeSwordSkin == "RGB" and swordRowStroke and swordRowStroke.Parent then
						swordRowStroke.Color = hsvColor
						swordSubtitle.TextColor3 = hsvColor
						applySwordPreviewColor(hsvColor)
					end
				end
				_G.StrikeSwordSkinSelectorRefresh = function(name)
					local sel = (type(name) == "string" and table.find(swordChoices, name)) and name or "Off"
					renderSwordCard(sel)
				end
				_G._StrikeRefreshSwordSkin = function()
					local sel = (type(_G._StrikeSwordSkin) == "string" and table.find(swordChoices, _G._StrikeSwordSkin)) and _G._StrikeSwordSkin or "Off"
					renderSwordCard(sel)
				end
				tbl21.SwordSkin = function(arg)
					if type(arg) == "string" then
						applySelectedSwordChoice(arg, false)
					elseif arg == true then
						local target = (_G._StrikeSwordSkin and _G._StrikeSwordSkin ~= "Off") and _G._StrikeSwordSkin or (_G._StrikeLastSwordSkin or "Default")
						applySelectedSwordChoice(target, false)
					else
						applySelectedSwordChoice("Off", false)
					end
				end

				local previewSpinConn = nil
				previewSpinConn = RunService.RenderStepped:Connect(function()
					if fn26() or not screenGui or not screenGui.Parent then
						if previewSpinConn then previewSpinConn:Disconnect() previewSpinConn = nil end
						stopSkinPreviewAnim()
						return
					end
					if not frame2.Visible or not Visual.Visible then
						return
					end
					local now = os.clock()
					if skinCam and skinCam.Parent then
						local spinSpeed = (_G._StrikeDisplaySkin ~= "Off") and 0.95 or 0.55
						local angle = now * spinSpeed
						skinCam.CFrame = CFrame.lookAt(
							Vector3.new(math.sin(angle) * skinPreviewDist, skinPreviewCenterY + 0.12, math.cos(angle) * skinPreviewDist),
							Vector3.new(0, skinPreviewCenterY, 0)
						)
					end
					if swordPreviewPart and swordPreviewPart.Parent then
						local swSpeed = (_G._StrikeSwordSkin ~= "Off") and 1.25 or 0.65
						swordPreviewPart.CFrame = CFrame.Angles(0, now * swSpeed, 0) * CFrame.Angles(math.rad(-20), 0, math.rad(36))
						if _G._StrikeSwordSkin == "RGB" then
							local hsvColor = Color3.fromHSV((tick() % 3) / 3, 1, 1)
							applySwordPreviewColor(hsvColor)
							if swordRowStroke and swordRowStroke.Parent then
								swordRowStroke.Color = hsvColor
								swordSubtitle.TextColor3 = hsvColor
							end
						end
					end
				end)

				localPlayer.CharacterAdded:Connect(function()
					if fn26() or not screenGui or not screenGui.Parent then return end
					task.wait(0.35)
					if (_G._StrikeDisplaySkin == nil or _G._StrikeDisplaySkin == "Off") then
						buildSkinPreviewRig("None")
					else
						applySkinPreviewAnimation()
					end
				end)

				renderSkinCard(skinChoices[skinIndex])
				renderSwordCard(_G._StrikeSwordSkin)
				end)()
			end
			createFrame(v101, "AUTO MOVEMENT", 20)
			fn45(v101, 21, "Auto Left", "AutoLeft", v99)
			fn45(v101, 22, "Auto Right", "AutoRight", v99)
			do
				local wideKbW = fn33(80, 70)
				local function makeSectionHeader(title, layoutOrder)
					local hdr = Instance.new("Frame", v101)
					hdr.Size = UDim2.new(1, 0, 0, fn33(22, 19))
					hdr.BackgroundTransparency = 1
					hdr.BorderSizePixel = 0
					hdr.LayoutOrder = layoutOrder
					hdr.ZIndex = 5
					local lbl = Instance.new("TextLabel", hdr)
					lbl.Size = UDim2.new(1, -4, 0, fn33(14, 12))
					lbl.Position = UDim2.new(0, 2, 0, fn33(2, 1))
					lbl.BackgroundTransparency = 1
					lbl.Text = title:upper()
					lbl.TextColor3 = Color3.fromRGB(245, 246, 250)
					lbl.Font = Enum.Font.GothamBold
					lbl.TextSize = fn33(11, 10)
					lbl.TextXAlignment = Enum.TextXAlignment.Left
					lbl.TextTruncate = Enum.TextTruncate.AtEnd
					lbl.ZIndex = 6
					local line = Instance.new("Frame", hdr)
					line.Size = UDim2.new(1, -4, 0, 1)
					line.Position = UDim2.new(0, 2, 1, -2)
					line.BackgroundColor3 = Color3.fromRGB(220, 224, 235)
					line.BackgroundTransparency = 0.72
					line.BorderSizePixel = 0
					line.ZIndex = 5
					return hdr
				end
				local function styleWideKeyRow(row, labelRightReserve)
					row.Size = UDim2.new(1, 0, 0, fn33(40, 35))
					local rowCorner = row:FindFirstChildOfClass("UICorner")
					if rowCorner then
						rowCorner.CornerRadius = UDim.new(0, 10)
					end
					local rowStroke = row:FindFirstChildOfClass("UIStroke")
					if rowStroke then
						rowStroke.Color = Color3.fromRGB(48, 50, 62)
						rowStroke.Transparency = 0.1
					end
					for _, child in ipairs(row:GetChildren()) do
						if child:IsA("TextLabel") then
							child.Position = UDim2.new(0, 10, 0, 0)
							child.Size = UDim2.new(1, -(labelRightReserve or (wideKbW + 20)), 1, 0)
							child.TextSize = fn33(13, 11.5)
							child.Font = Enum.Font.GothamBold
							child.TextXAlignment = Enum.TextXAlignment.Center
						elseif child:IsA("Frame") and child.Visible then
							local pillH = fn33(26, 22)
							child.Size = UDim2.new(0, wideKbW, 0, pillH)
							child.Position = UDim2.new(1, -(wideKbW + 10), 0.5, -math.floor(pillH / 2))
							child.BackgroundColor3 = Color3.fromRGB(22, 23, 30)
							local kbStroke = child:FindFirstChildOfClass("UIStroke")
							if kbStroke then
								kbStroke.Color = Color3.fromRGB(58, 60, 74)
							end
							local kbLbl = child:FindFirstChildOfClass("TextLabel")
							if kbLbl then
								kbLbl.TextSize = fn33(12, 10.5)
							end
						end
					end
				end
				makeSectionHeader("TP & RESET", 23)
				styleWideKeyRow(fn45(v101, 24, "TP Down", "TPDown", wideKbW))
				makeSectionHeader("DROP", 25)
				local tbl26 = { "Jump Drop", "Fling" }
				local dropRow = fn45(v101, 26, "Drop Brainrot", "DropBrainrot", wideKbW)
				_G._StrikeRefreshDropType = adaptMakeDropdown(dropRow, tbl26, function()
					local mode = _G._StrikeDropType
					if mode == "Stand Drop" or mode == "STAND" then
						mode = "Fling"
						_G._StrikeDropType = mode
					elseif mode ~= "Fling" and mode ~= "Jump Drop" then
						mode = "Jump Drop"
						_G._StrikeDropType = mode
					end
					return mode
				end, function(strikeDropType)
					_G._StrikeDropType = (strikeDropType == "Fling") and "Fling" or "Jump Drop"
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end, 70, wideKbW + 16, "Drop Mode")
				styleWideKeyRow(dropRow, wideKbW + 54)
				makeSectionHeader("RESET", 28)
				styleWideKeyRow(fn45(v101, 29, "Insta Reset", "InstaReset", wideKbW))
			end
			_G._StrikePanelOpen = {}
			_G._StrikeSyncPanelBtn = function() end
			_G._StrikeRefreshPanelBtns = function() end
			createFrame(Settings, "MUSIC PLAYER", 1)
			do
				local musicRow = fn37(Settings, 2)
				fn38(musicRow, "Music")
				local musicOpenBtn = Instance.new("TextButton", musicRow)
				local pillW = fn33(98, 88)
				local pillH = fn33(24, 21)
				musicOpenBtn.Size = UDim2.new(0, pillW, 0, pillH)
				musicOpenBtn.Position = UDim2.new(1, -(pillW + 10), 0.5, -math.floor(pillH / 2))
				musicOpenBtn.BackgroundColor3 = Color3.fromRGB(10, 11, 15)
				musicOpenBtn.BorderSizePixel = 0
				musicOpenBtn.AutoButtonColor = false
				musicOpenBtn.Text = ""
				musicOpenBtn.ZIndex = 9
				Instance.new("UICorner", musicOpenBtn).CornerRadius = UDim.new(0, 8)
				local musicOpenStroke = Instance.new("UIStroke", musicOpenBtn)
				musicOpenStroke.Color = Color3.fromRGB(40, 42, 50)
				musicOpenStroke.Thickness = 1
				musicOpenStroke.Transparency = 0.2
				musicOpenStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				local musicOpenLbl = Instance.new("TextLabel", musicOpenBtn)
				musicOpenLbl.Size = UDim2.fromScale(1, 1)
				musicOpenLbl.BackgroundTransparency = 1
				musicOpenLbl.Text = "Music Open"
				musicOpenLbl.TextColor3 = color6
				musicOpenLbl.Font = Enum.Font.GothamBold
				musicOpenLbl.TextSize = fn33(11, 10)
				musicOpenLbl.ZIndex = 10
				fn36(musicRow, musicOpenBtn)
				local function refreshMusicOpenRow(isOpen, themeCol)
					local openFlag = isOpen == true
					local acc = themeCol or _G._StrikeAccent or color
					musicOpenBtn.BackgroundColor3 = openFlag and Color3.fromRGB(18, 20, 27) or Color3.fromRGB(10, 11, 15)
					musicOpenStroke.Color = openFlag and acc or Color3.fromRGB(40, 42, 50)
					musicOpenStroke.Transparency = openFlag and 0.15 or 0.2
					musicOpenLbl.TextColor3 = openFlag and acc or color6
				end
				_G._StrikeRefreshMusicTheme = function(col)
					local ctrl = _G._StrikeMusicCtrl
					local isOpen = ctrl and type(ctrl.isOpen) == "function" and ctrl.isOpen() or false
					refreshMusicOpenRow(isOpen, col)
					if ctrl and type(ctrl.setTheme) == "function" then
						pcall(ctrl.setTheme, col)
					end
				end
				musicOpenBtn.MouseEnter:Connect(function()
					local acc = _G._StrikeAccent or color
					TweenService:Create(musicOpenStroke, TweenInfo.new(0.14), { Color = acc, Transparency = 0.08 }):Play()
				end)
				musicOpenBtn.MouseLeave:Connect(function()
					local ctrl = _G._StrikeMusicCtrl
					local isOpen = ctrl and type(ctrl.isOpen) == "function" and ctrl.isOpen() or false
					refreshMusicOpenRow(isOpen)
				end)
				musicOpenBtn.MouseButton1Click:Connect(function()
					local ctrl = _G._StrikeMusicCtrl
					if not ctrl then
						if type(_G._StrikeCreateMusicPlayer) == "function" then
							local ok, newCtrl = pcall(_G._StrikeCreateMusicPlayer, function(isOpen)
								refreshMusicOpenRow(isOpen)
							end)
							if ok and type(newCtrl) == "table" then
								_G._StrikeMusicCtrl = newCtrl
								refreshMusicOpenRow(type(newCtrl.isOpen) == "function" and newCtrl.isOpen() or true)
							end
						end
					else
						if type(ctrl.toggle) == "function" then
							pcall(ctrl.toggle)
						end
					end
				end)
			end
			createFrame(Settings, "INTERFACE", 3)
			_G._StrikeUILocked = _G._StrikeUILocked or false
			tbl21.LockUI = fn44(Settings, 4, "Lock UI", "", nil, _G._StrikeUILocked, function(strikeUILocked)
				_G._StrikeUILocked = strikeUILocked
				if _G._StrikeRefreshHdrLockIcon then
					pcall(_G._StrikeRefreshHdrLockIcon)
				end
				if _G.KRIXSaveNowInstant then
					pcall(_G.KRIXSaveNowInstant)
				end
				if _G.KRIXSaveNow then
					_G.KRIXSaveNow()
				end
			end)
			_G._StrikeIntroSong = (_G._StrikeNormalizeIntroSong and _G._StrikeNormalizeIntroSong(_G._StrikeIntroSong)) or "Song 1"
			local introSong = fn47(Settings, 5, "Intro Song", _G._StrikeIntroSong, {
				"None",
				"Song 1",
				"Song 2",
				"Song 3",
				"Song 4",
				"Song 5",
				"Song 6",
				"Song 7",
				"Song 8",
				"Song 9",
				"Song 10",
				"Song 11",
				"Song 12",
			}, function(strikeIntroSong)
				local normSong = (_G._StrikeNormalizeIntroSong and _G._StrikeNormalizeIntroSong(strikeIntroSong)) or strikeIntroSong
				_G._StrikeIntroSong = normSong
				if _G._StrikePlayIntroSong then
					pcall(_G._StrikePlayIntroSong, normSong, true)
				end
				if _G.KRIXSaveNow then
					pcall(_G.KRIXSaveNow)
				end
			end)
			_G._StrikeRefreshIntroSong = function()
				local normSong = (_G._StrikeNormalizeIntroSong and _G._StrikeNormalizeIntroSong(_G._StrikeIntroSong)) or "Song 1"
				_G._StrikeIntroSong = normSong
				if introSong then
					introSong.Text = tostring(normSong)
				end
			end
			_G._StrikeRefreshUIToggleKey = function() end
			createFrame(Settings, "UI SETTINGS", 10)
			local v113 = fn37(Settings, 12)
			fn38(v113, "UI Size")
			_G._StrikeRefreshUISizeButtons = fn42(v113, function()
				return scale or 0.85
			end, function(arg)
				scale = arg
				if _G._StrikeApplyUIScale then
					pcall(_G._StrikeApplyUIScale, arg)
				end
				if _G.KRIXSaveNowInstant then
					pcall(_G.KRIXSaveNowInstant)
				end
				if _G.KRIXSaveNow then
					pcall(_G.KRIXSaveNow)
				end
			end, 0.5, 2, 0.05)
			_G._AdaptStealBarScale = _G._AdaptStealBarScale or 0.85
			local v114 = fn37(Settings, 13)
			fn38(v114, "Bart Scale")
			_G._StrikeRefreshStealBarScale = fn42(v114, function()
				return _G._AdaptStealBarScale or 0.85
			end, function(adaptStealBarScale)
				_G._AdaptStealBarScale = adaptStealBarScale
				if _G._RaVeSetStealBarScale then
					pcall(_G._RaVeSetStealBarScale, adaptStealBarScale * 100 * strikeDeviceScale)
				end
				if _G.KRIXSaveNowInstant then
					pcall(_G.KRIXSaveNowInstant)
				end
				if _G.KRIXSaveNow then
					pcall(_G.KRIXSaveNow)
				end
			end, 0.5, 2, 0.05)
			local v115 = fn37(Settings, 14)
			fn38(v115, "Button Size")
			_G._StrikeRefreshMobileBtnSizeButtons = fn42(v115, function()
				return _G._StrikeMobileBtnScale or 1
			end, function(strikeMobileBtnScale)
				_G._StrikeMobileBtnScale = strikeMobileBtnScale
				if _G._StrikeApplyMobileBtnScale then
					pcall(_G._StrikeApplyMobileBtnScale, strikeMobileBtnScale)
				end
				if _G.KRIXSaveNowInstant then
					pcall(_G.KRIXSaveNowInstant)
				end
				if _G.KRIXSaveNow then
					pcall(_G.KRIXSaveNow)
				end
			end, 0.7, 2, 0.05)
			_G._StrikeMobileCircle = _G._StrikeMobileCircle or false
			_G._StrikeMobileShown = _G._StrikeMobileShown or {}
			_G._VezyHideSideBtns = false
			do
				local function strikeApplyHideMobile()
					_G._VezyHideSideBtns = false
					if _G._StrikeRefreshMobileButtons then
						pcall(_G._StrikeRefreshMobileButtons)
					else
						for _, child in ipairs(screenGui:GetChildren()) do
							if child:IsA("TextButton") and child.Name:sub(1, 3) == "MB_" then
								child.Visible = true
							end
						end
					end
					local vezyMobileButtonsFrame = _G._StrikeMobileButtonsFrame or screenGui:FindFirstChild("StrikeMobileButtons")
					if vezyMobileButtonsFrame then
						vezyMobileButtonsFrame.Visible = true
					end
				end
				_G._StrikeApplyHideMobile = strikeApplyHideMobile
				tbl21.HideSideBtns = function() end
				task.defer(function()
					strikeApplyHideMobile()
				end)
				_G._StrikeRefreshMobilePickRows = function()
					if _G._StrikeRefreshMobileButtons then
						pcall(_G._StrikeRefreshMobileButtons)
					end
				end
				local mobileCircleSetter = fn44(Settings, 15, "Circle Buttons", "", nil, _G._StrikeMobileCircle, function(strikeMobileCircle)
					_G._StrikeMobileCircle = strikeMobileCircle
					if _G._StrikeSetMobileCircle then
						pcall(_G._StrikeSetMobileCircle, strikeMobileCircle)
					end
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end)
				tbl21.MobileCircle = mobileCircleSetter
			end
			local strikeResetRefreshers = {}
			_G._StrikeRefreshResetButtonsTheme = function(accOverride)
				for _, refreshFn in ipairs(strikeResetRefreshers) do
					pcall(refreshFn, accOverride)
				end
			end
			local function strikeGetResetThemePalette(acc)
				local c = typeof(acc) == "Color3" and acc or (typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent) or color
				if typeof(c) ~= "Color3" or strikeIsNeutralWhite(c) then
					return {
						idleFill = Color3.fromRGB(48, 52, 62),
						hoverFill = Color3.fromRGB(64, 68, 80),
						confirmFill = Color3.fromRGB(80, 86, 102),
						doneFill = Color3.fromRGB(24, 118, 66),
						idleStroke = Color3.fromRGB(220, 224, 234),
						confirmStroke = Color3.fromRGB(255, 255, 255),
						doneStroke = Color3.fromRGB(115, 240, 155),
						idleText = Color3.fromRGB(255, 255, 255),
						confirmText = Color3.fromRGB(255, 255, 255),
					}
				end
				local idleFill = c:Lerp(Color3.fromRGB(14, 14, 18), 0.34)
				local hoverFill = c:Lerp(Color3.fromRGB(14, 14, 18), 0.20)
				local confirmFill = c:Lerp(Color3.fromRGB(10, 10, 14), 0.08)
				local function contrastText(bgCol)
					local lum = 0.299 * bgCol.R + 0.587 * bgCol.G + 0.114 * bgCol.B
					return lum > 0.58 and Color3.fromRGB(16, 16, 20) or Color3.fromRGB(255, 255, 255)
				end
				return {
					idleFill = idleFill,
					hoverFill = hoverFill,
					confirmFill = confirmFill,
					doneFill = Color3.fromRGB(24, 118, 66),
					idleStroke = c:Lerp(Color3.fromRGB(255, 255, 255), 0.16),
					confirmStroke = c:Lerp(Color3.fromRGB(255, 255, 255), 0.45),
					doneStroke = Color3.fromRGB(115, 240, 155),
					idleText = contrastText(idleFill),
					confirmText = contrastText(confirmFill),
				}
			end
			local function strikeBuildConfirmResetRow(layoutOrder, titleText, onConfirm)
				local rowFrame = fn37(Settings, layoutOrder)
				rowFrame.Size = UDim2.new(1, 0, 0, fn33(38, 34))
				local rowLabel = fn38(rowFrame, titleText)
				rowLabel.Size = UDim2.new(1, -112, 0, 16)
				local palette = strikeGetResetThemePalette()
				local btnH = fn33(24, 22)
				local actionBtn = Instance.new("TextButton", rowFrame)
				actionBtn.Name = "StrikeResetActionBtn"
				actionBtn.Size = UDim2.new(0, 86, 0, btnH)
				actionBtn.Position = UDim2.new(1, -96, 0.5, -math.floor(btnH / 2))
				actionBtn.BackgroundColor3 = palette.idleFill
				actionBtn.BorderSizePixel = 0
				actionBtn.AutoButtonColor = false
				actionBtn.Text = "Reset"
				actionBtn.TextColor3 = palette.idleText
				actionBtn.Font = Enum.Font.GothamBlack
				actionBtn.TextSize = fn33(11, 10)
				actionBtn.ZIndex = 7
				Instance.new("UICorner", actionBtn).CornerRadius = UDim.new(0, 8)
				local btnStroke = Instance.new("UIStroke", actionBtn)
				btnStroke.Color = palette.idleStroke
				btnStroke.Thickness = 1
				btnStroke.Transparency = 0.2
				btnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				fn36(actionBtn, actionBtn)
				local state = "idle"
				local resetThread = nil
				local function cancelPending()
					if resetThread then
						pcall(task.cancel, resetThread)
						resetThread = nil
					end
				end
				local function setVisual(nextState, labelText)
					state = nextState
					actionBtn.Text = labelText
					if nextState == "confirm" then
						actionBtn.TextColor3 = palette.confirmText
						TweenService:Create(actionBtn, TweenInfo.new(0.14), { BackgroundColor3 = palette.confirmFill }):Play()
						TweenService:Create(btnStroke, TweenInfo.new(0.14), { Color = palette.confirmStroke, Transparency = 0.05 }):Play()
					elseif nextState == "done" then
						actionBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
						TweenService:Create(actionBtn, TweenInfo.new(0.14), { BackgroundColor3 = palette.doneFill }):Play()
						TweenService:Create(btnStroke, TweenInfo.new(0.14), { Color = palette.doneStroke, Transparency = 0.1 }):Play()
					else
						actionBtn.TextColor3 = palette.idleText
						TweenService:Create(actionBtn, TweenInfo.new(0.14), { BackgroundColor3 = palette.idleFill }):Play()
						TweenService:Create(btnStroke, TweenInfo.new(0.14), { Color = palette.idleStroke, Transparency = 0.2 }):Play()
					end
				end
				strikeResetRefreshers[#strikeResetRefreshers + 1] = function(accOverride)
					if not actionBtn.Parent then
						return
					end
					palette = strikeGetResetThemePalette(accOverride)
					if state == "confirm" then
						actionBtn.BackgroundColor3 = palette.confirmFill
						actionBtn.TextColor3 = palette.confirmText
						btnStroke.Color = palette.confirmStroke
					elseif state == "done" then
						actionBtn.BackgroundColor3 = palette.doneFill
						actionBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
						btnStroke.Color = palette.doneStroke
					else
						actionBtn.BackgroundColor3 = palette.idleFill
						actionBtn.TextColor3 = palette.idleText
						btnStroke.Color = palette.idleStroke
					end
				end
				actionBtn.MouseEnter:Connect(function()
					if state == "idle" then
						TweenService:Create(actionBtn, TweenInfo.new(0.12), { BackgroundColor3 = palette.hoverFill }):Play()
					end
				end)
				actionBtn.MouseLeave:Connect(function()
					if state == "idle" then
						TweenService:Create(actionBtn, TweenInfo.new(0.12), { BackgroundColor3 = palette.idleFill }):Play()
					end
				end)
				actionBtn.MouseButton1Click:Connect(function()
					if state == "busy" or state == "done" then
						return
					end
					if state == "idle" then
						cancelPending()
						setVisual("confirm", "Reset?")
						resetThread = task.delay(3.2, function()
							resetThread = nil
							if actionBtn.Parent and state == "confirm" then
								setVisual("idle", "Reset")
							end
						end)
						return
					end
					cancelPending()
					state = "busy"
					actionBtn.Text = "..."
					pcall(onConfirm)
					if actionBtn.Parent then
						setVisual("done", "Done")
						resetThread = task.delay(1.4, function()
							resetThread = nil
							if actionBtn.Parent then
								setVisual("idle", "Reset")
							end
						end)
					end
				end)
				return rowFrame, actionBtn
			end
			createFrame(Settings, "UI RESET", 28)
			strikeBuildConfirmResetRow(29, "Reset Mobile Buttons", function()
				if _G._StrikeResetMobileBtnPos then
					pcall(_G._StrikeResetMobileBtnPos)
				end
				_G._StrikeMobileBtnScale = 1
				if _G._StrikeApplyMobileBtnScale then
					pcall(_G._StrikeApplyMobileBtnScale, 1)
				end
				if _G._StrikeRefreshMobileBtnSizeButtons then
					pcall(_G._StrikeRefreshMobileBtnSizeButtons)
				end
			end)
			strikeBuildConfirmResetRow(200, "Reset All Config", function()
				pcall(function()
					for _, v127 in ipairs({
						"StrikeHub_Auto.json",
						"StrikeHub.json",
						"StrikeHubConfig.json",
						"StrikeAutoPathWaypoints.json",
						"StrikeUserConfigs.json",
						"StrikeDesync_settings.json",
					}) do
						pcall(function()
							if isfile and isfile(v127) and delfile then
								delfile(v127)
							end
						end)
					end
				end)
				pcall(function()
					if _G.VezyResetAllToDefaults then
						_G.VezyResetAllToDefaults()
					end
				end)
				task.wait(0.3)
			end)
			if not (isfile or syn and syn.isfile) then
				if getgenv then
					local isfile_ = getgenv().isfile
				end
			end
			if not (readfile or syn and syn.readfile) then
				if getgenv then
					local readfile_ = getgenv().readfile
				end
			end
			_G._VezyUserConfigs = _G._VezyUserConfigs or {}
			_G._VezyUserConfigButtons = _G._VezyUserConfigButtons or {}
			_G._VezyUserConfigOrder = _G._VezyUserConfigOrder or 50
			_G.VezyBuildConfigSnapshot = function()
				if type(_G._StrikeCollectConfig) == "function" then
					local ok, result = pcall(_G._StrikeCollectConfig)
					if ok and type(result) == "table" then
						return result
					end
				end
				local tbl27 = {}
				pcall(function()
					tbl27.StealRadius = tbl18.StealRadius
					tbl27.TriggerRadius = tbl18.TriggerRadius
					tbl27.StealDuration = tbl18.StealDuration
					tbl27.StealMode = _G._StrikeAutoStealMode == "V2" and "V2" or "V1"
					tbl27.LAGGER_SPEED = laggerSpeed
					tbl27.SpeedFamily = strikeSpd.family
					tbl27.SpeedCarry = strikeSpd.carry
					tbl27.SpeedMethod = _G._StrikeSpeedMethod
					tbl27.LaggerSpeed_Normal = _G.LaggerSpeed_Normal
					tbl27.LaggerSpeed_Carry = _G.LaggerSpeed_Carry
					tbl27.DesyncSpeed_Normal = _G.DesyncSpeed_Normal
					tbl27.DesyncSpeed_Carry = _G.DesyncSpeed_Carry
					tbl27.NormalSpeed_Normal = _G.NormalSpeed_Normal
					tbl27.NormalSpeed_Carry = _G.NormalSpeed_Carry
					tbl27.SpeedToggleKey = tbl17.SpeedToggle.Name
					tbl27.LaggerToggleKey = tbl17.LaggerToggle.Name
					tbl27.AutoBatKey = tbl17.AutoBat.Name
					tbl27.DropBrainrotKey = tbl17.DropBrainrot.Name
					tbl27.TPDownKey = tbl17.TPDown.Name
					tbl27.LaggerSpeedKey = tbl17.LaggerSpeed and tbl17.LaggerSpeed.Name or "B"
					tbl27.DesyncSpeedKey = tbl17.DesyncSpeed and tbl17.DesyncSpeed.Name or "N"
					tbl27.NormalSpeedKey = tbl17.NormalSpeed and tbl17.NormalSpeed.Name or "K"
					tbl27.InstaResetKey = _G._StrikeInstaResetKey
					tbl27.AntiRagdoll = tbl20.AntiRagdoll
					tbl27.InfiniteJump = tbl20.InfiniteJump
					tbl27.Unwalk = tbl20.Unwalk
				end)
				return tbl27
			end
			_G.VezyApplyConfig = function(arg)
				if not arg then
					return
				end
				if type(arg.globals) == "table" and type(_G._StrikeApplyConfig) == "function" then
					pcall(_G._StrikeApplyConfig, arg)
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
					return
				end
				if _G.VezyResetAllToDefaults then
					pcall(_G.VezyResetAllToDefaults)
				end
				task.wait(0.05)
				pcall(function()
					local nextStealRadius = math.clamp(tonumber(arg.StealRadius) or 61, 1, 150)
					local nextTriggerRadius = math.clamp(tonumber(arg.TriggerRadius) or 14, 1, 150)
					_G._StrikeChupaStealRadius = nextStealRadius
					_G._StrikeChupaTriggerRadius = nextTriggerRadius
					tbl18.StealRadius = nextStealRadius
					tbl18.StealDuration = 1.3
					tbl18.TriggerRadius = nextTriggerRadius
					tbl19.STEAL_RADIUS = nextStealRadius
					tbl19.STEAL_DURATION = 1.3
					tbl19.TRIGGER_RADIUS = nextTriggerRadius
					if _G._StrikeRefreshAutoStealRadius then
						pcall(_G._StrikeRefreshAutoStealRadius)
					end
					if _G._StrikeRefreshAutoStealTriggerRadius then
						pcall(_G._StrikeRefreshAutoStealTriggerRadius)
					end
					if _G._StrikeSyncAutoStealRadius then
						pcall(_G._StrikeSyncAutoStealRadius, nextStealRadius)
					end
					if _G._StrikeSyncAutoStealTriggerRadius then
						pcall(_G._StrikeSyncAutoStealTriggerRadius, nextTriggerRadius)
					end
					if arg.StealMode == "V1" or arg.StealMode == "V2" then
						_G._StrikeAutoStealMode = arg.StealMode
						if _G._StrikeRefreshAutoStealMode then
							pcall(_G._StrikeRefreshAutoStealMode)
						end
						if _G._StrikeSyncAutoStealMode then
							pcall(_G._StrikeSyncAutoStealMode, arg.StealMode)
						end
					end
					if arg.LAGGER_SPEED then
						laggerSpeed = arg.LAGGER_SPEED
						if v104 then
							v104.Text = tostring(arg.LAGGER_SPEED)
						end
					end
					if arg.SpeedMethod == "V1" or arg.SpeedMethod == "V2" then
						_G._StrikeSpeedMethod = arg.SpeedMethod
					end
					local targetMethod = _G._StrikeSpeedMethod == "V2" and "V2" or "V1"
					if arg.LaggerSpeed_Normal then
						_G["LaggerSpeed_Normal_" .. targetMethod] = arg.LaggerSpeed_Normal
					end
					if arg.LaggerSpeed_Carry then
						_G["LaggerSpeed_Carry_" .. targetMethod] = arg.LaggerSpeed_Carry
					end
					if arg.DesyncSpeed_Normal then
						_G["DesyncSpeed_Normal_" .. targetMethod] = arg.DesyncSpeed_Normal
					end
					if arg.DesyncSpeed_Carry then
						_G["DesyncSpeed_Carry_" .. targetMethod] = arg.DesyncSpeed_Carry
					end
					if arg.NormalSpeed_Normal then
						_G["NormalSpeed_Normal_" .. targetMethod] = arg.NormalSpeed_Normal
					end
					if arg.NormalSpeed_Carry then
						_G["NormalSpeed_Carry_" .. targetMethod] = arg.NormalSpeed_Carry
					end
					strikeSpd.LoadSavedMethodTables()
					if _G._StrikeRefreshSpeedMethod then
						pcall(_G._StrikeRefreshSpeedMethod)
					end
					strikeSpd.SetProfile(arg.SpeedFamily or "normal", arg.SpeedCarry == true)
					local function fn48(arg2)
						return arg2 == math.floor(arg2) and tostring(math.floor(arg2)) or string.format("%.1f", arg2)
					end
					if v106 then
						v106.Text = fn48(_G.LaggerSpeed_Normal)
					end
					if v105 then
						v105.Text = fn48(_G.LaggerSpeed_Carry)
					end
					if v108 then
						v108.Text = fn48(_G.DesyncSpeed_Normal)
					end
					if v107 then
						v107.Text = fn48(_G.DesyncSpeed_Carry)
					end
					if v110 then
						v110.Text = fn48(_G.NormalSpeed_Normal)
					end
					if v109 then
						v109.Text = fn48(_G.NormalSpeed_Carry)
					end
					if arg.SpeedToggleKey and Enum.KeyCode[arg.SpeedToggleKey] then
						tbl17.SpeedToggle = Enum.KeyCode[arg.SpeedToggleKey]
					end
					if arg.LaggerToggleKey and Enum.KeyCode[arg.LaggerToggleKey] then
						tbl17.LaggerToggle = Enum.KeyCode[arg.LaggerToggleKey]
					end
					if arg.AutoBatKey and Enum.KeyCode[arg.AutoBatKey] then
						tbl17.AutoBat = Enum.KeyCode[arg.AutoBatKey]
					end
					if arg.DropBrainrotKey and Enum.KeyCode[arg.DropBrainrotKey] then
						tbl17.DropBrainrot = Enum.KeyCode[arg.DropBrainrotKey]
					end
					if arg.TPDownKey and Enum.KeyCode[arg.TPDownKey] then
						tbl17.TPDown = Enum.KeyCode[arg.TPDownKey]
					end
					if arg.LaggerSpeedKey and Enum.KeyCode[arg.LaggerSpeedKey] then
						tbl17.LaggerSpeed = Enum.KeyCode[arg.LaggerSpeedKey]
					end
					if arg.DesyncSpeedKey and Enum.KeyCode[arg.DesyncSpeedKey] then
						tbl17.DesyncSpeed = Enum.KeyCode[arg.DesyncSpeedKey]
					end
					if arg.NormalSpeedKey and Enum.KeyCode[arg.NormalSpeedKey] then
						tbl17.NormalSpeed = Enum.KeyCode[arg.NormalSpeedKey]
					end
					if arg.InstaResetKey then
						_G._StrikeInstaResetKey = arg.InstaResetKey
					end
					for k, v116 in pairs(tbl25) do
						if tbl17[k] and v116 and v116.Parent then
							v116.Text = _G._StrikeKeyName(tbl17[k])
						end
					end
				end)
				if _G.KRIXSaveNow then
					_G.KRIXSaveNow()
				end
			end
			_G.VezyResetAllToDefaults = function()
					_G._StrikeSettingsReset = true
					pcall(function()
						for k in pairs(tbl17) do
							tbl17[k] = Enum.KeyCode.Unknown
						end
						if type(_G._AdaptAPKeybinds) == "table" then
							for k in pairs(_G._AdaptAPKeybinds) do
								_G._AdaptAPKeybinds[k] = Enum.KeyCode.Unknown
							end
						end
						_G._StrikeInstaResetKey = nil
						for _, v116 in pairs(tbl25) do
							if typeof(v116) == "Instance" and v116:IsA("TextLabel") then
								v116.Text = "..."
							end
						end
						baseNormal = 60
						baseCarry = 25
						laggerSpeed = 50
						_G._BASE_NORMAL = 60
						_G._BASE_CARRY = 29
						_G._StrikeSpeedMethod = "V1"
						strikeSpd.ResetMethodTables()
						if _G._StrikeRefreshSpeedMethod then
							pcall(_G._StrikeRefreshSpeedMethod)
						end
						strikeSpd.SetProfile("normal", false)
						_G._StrikeChupaStealRadius = 61
						_G._StrikeChupaTriggerRadius = 14
						tbl18.StealRadius = 61
						tbl18.StealDuration = 1.3
						tbl18.TriggerRadius = 14
						tbl19.STEAL_RADIUS = 61
						tbl19.STEAL_DURATION = 1.3
						tbl19.TRIGGER_RADIUS = 14
						_G._StrikeAutoStealMode = "V1"
						if _G._StrikeRefreshAutoStealMode then
							pcall(_G._StrikeRefreshAutoStealMode)
						end
						if _G._StrikeRefreshAutoStealRadius then
							pcall(_G._StrikeRefreshAutoStealRadius)
						end
						if _G._StrikeRefreshAutoStealTriggerRadius then
							pcall(_G._StrikeRefreshAutoStealTriggerRadius)
						end
						if _G._StrikeSyncAutoStealMode then
							pcall(_G._StrikeSyncAutoStealMode, "V1")
						end
						if _G._StrikeSyncAutoStealRadius then
							pcall(_G._StrikeSyncAutoStealRadius, 61)
						end
						if _G._StrikeSyncAutoStealTriggerRadius then
							pcall(_G._StrikeSyncAutoStealTriggerRadius, 14)
						end
						if v102 then
							v102.Text = tostring(baseNormal)
						end
						if v103 then
							v103.Text = tostring(baseCarry)
						end
						if v104 then
							v104.Text = tostring(laggerSpeed)
						end
						local function fn48(arg)
							return arg == math.floor(arg) and tostring(math.floor(arg)) or string.format("%.1f", arg)
						end
						if v106 then
							v106.Text = fn48(_G.LaggerSpeed_Normal)
						end
						if v105 then
							v105.Text = fn48(_G.LaggerSpeed_Carry)
						end
						if v108 then
							v108.Text = fn48(_G.DesyncSpeed_Normal)
						end
						if v107 then
							v107.Text = fn48(_G.DesyncSpeed_Carry)
						end
						if v110 then
							v110.Text = fn48(_G.NormalSpeed_Normal)
						end
						if v109 then
							v109.Text = fn48(_G.NormalSpeed_Carry)
						end
						tbl20.AutoSteal = false
						tbl18.AutoStealEnabled = false
						if v80 then
							pcall(v80)
						end
						if tbl21.AutoSteal then
							pcall(tbl21.AutoSteal, false)
						end
						tbl20.AutoBat = false
						flag14 = false
						if tbl21.AutoBat then
							pcall(tbl21.AutoBat, false)
						end
						flag15 = true
						_G._VezyAutoSwingEnabled = true
						if tbl21.AutoSwing then
							pcall(tbl21.AutoSwing, true)
						end
						if tbl21.HarderHitAnim then
							pcall(tbl21.HarderHitAnim, false)
						end
						if tbl22 then
							tbl22.enabled = false
						end
						if tbl21.FastestSteal then
							pcall(tbl21.FastestSteal, false)
						end
						if tbl21.Desync then
							pcall(tbl21.Desync, false)
						end
						if tbl21.BrainrotReturnL then
							pcall(tbl21.BrainrotReturnL, false)
						end
						if tbl21.BrainrotReturnR then
							pcall(tbl21.BrainrotReturnR, false)
						end
						tbl20.InfiniteJump = false
						if tbl21.InfiniteJump then
							pcall(tbl21.InfiniteJump, false)
						end
						tbl20.AntiRagdoll = false
						if tbl21.AntiRagdoll then
							pcall(tbl21.AntiRagdoll, false)
						end
						tbl20.Unwalk = false
						if tbl21.Unwalk then
							pcall(tbl21.Unwalk, false)
						end
						if tbl21.StretchRez then
							pcall(tbl21.StretchRez, false)
						end
						if tbl21.CustomFOV then
							pcall(tbl21.CustomFOV, false)
						end
						if tbl21.CustomSkin then
							pcall(tbl21.CustomSkin, "Off")
						end
						if tbl21.AntiLag then
							pcall(tbl21.AntiLag, false)
						end
						if tbl21.Optimizer then
							pcall(tbl21.Optimizer, false)
						end
						if type(_G._AdaptStopAntiLag) == "function" then
							pcall(_G._AdaptStopAntiLag)
						end
						if tbl21.UltraMode then
							pcall(tbl21.UltraMode, false)
						end
						tbl20.RemoveAccessories = false
						if tbl21.RemoveAccessories then
							pcall(tbl21.RemoveAccessories, false)
						end
						tbl20.Optimizer = false
						_G._VezyJumpMode = "Hold"
						if _G._StrikeSyncInfiniteJumpMode then
							pcall(_G._StrikeSyncInfiniteJumpMode, "Hold")
						end
						if _G._VezyRefreshJumpModeBtns then
							pcall(_G._VezyRefreshJumpModeBtns)
						end
						_G._StrikeAutoSpeedOn = false
						_G._StrikeAutoSpeedMode = "On Pick Up"
						_G._StrikeAutoSpeedRange = 15
						if _G._StrikeRefreshAutoSpeedMode then
							pcall(_G._StrikeRefreshAutoSpeedMode)
						end
						if _G._StrikeRefreshAutoSpeedRange then
							pcall(_G._StrikeRefreshAutoSpeedRange)
						end
						_G._StrikeDropType = "Jump Drop"
						if _G._StrikeRefreshDropType then
							pcall(_G._StrikeRefreshDropType)
						end
						if _G._VezyCustomFontOn then
							_G._VezyCustomFontOn = false
							if _G.VezyDisableCustomFont then
								pcall(_G.VezyDisableCustomFont)
							end
						end
						_G._StrikeStretchAmount = 0
						_G._VezyCustomFOV = 70
						_G._VezyStretchFOV = 70
						_G._VezyCustomSkyMode = "None"
						if _G.VezyApplyCustomSky then
							pcall(_G.VezyApplyCustomSky, "None")
						end
						_G._StrikeDisplaySkin = "Off"
						_G._StrikeCustomSkin = false
						_G._StrikeSwordSkin = "Off"
						_G._StrikeShowE01Warning = false
						_G._StrikeE01StartedAt = nil
						if _G._StrikeE01Gui then
							_G._StrikeE01Gui.Enabled = false
						end
						_G._StrikeAutoTPDownEnabled = false
						_G._StrikeAutoTPDownHeightTrigger = 20
						if _atpBox and _atpBox.Parent then
							_atpBox.Text = "20"
						end
						_G._VezyBatAimbotSpeed = 60
						_G._VezyBatAimbotSpeedLagger = 40
						_G._VezyBatAimbotMode = "V1"
						_G._VezyBatAimbotOn = false
						_G._StrikeBatBypassOn = false
						_G._StrikeBatBypassMode = "V1"
						_G._StrikeBatBypassSpeed = 60
						_G._StrikeBodyLockOn = false
						_G._StrikeBodyLockRange = 20
						_G._StrikeBatCounterOn = false
						_G._StrikeMedusaCounterOn = false
						if _G._StrikeSetBodyLock then
							pcall(_G._StrikeSetBodyLock, false)
						end
						if _G._StrikeSetBatCounter then
							pcall(_G._StrikeSetBatCounter, false)
						end
						if _G._StrikeSetMedusaCounter then
							pcall(_G._StrikeSetMedusaCounter, false)
						end
						if _G._StrikeRefreshLockEnemyRange then
							pcall(_G._StrikeRefreshLockEnemyRange)
						end
						if _G.VezyStopBatAimbot then
							pcall(_G.VezyStopBatAimbot)
						end
						if _G._StrikeRefreshAimbotModeBtns then
							pcall(_G._StrikeRefreshAimbotModeBtns)
						end
						if _G._StrikeStopBatBypass then
							pcall(_G._StrikeStopBatBypass)
						end
						if _G._StrikeRefreshBatBypassMode then
							pcall(_G._StrikeRefreshBatBypassMode)
						end
						if _G._StrikeRefreshBatBypassSpeed then
							pcall(_G._StrikeRefreshBatBypassSpeed)
						end
						for _, v116 in pairs(tbl21) do
							pcall(v116, false)
						end
						for k in pairs(tbl20) do
							tbl20[k] = false
						end
						if not (type(_G._VezyBatAimbotMode) == "string" and _G._VezyBatAimbotMode:upper() == "V2") then
							_G._StrikeAntiDie = true
							if tbl21.AntiDie then
								pcall(tbl21.AntiDie, true)
							end
							if type(_G.startAntiDie) == "function" then
								pcall(_G.startAntiDie)
							end
						end
						flag15 = true
						_G._VezyAutoSwingEnabled = true
						if tbl21.AutoSwing then
							pcall(tbl21.AutoSwing, true)
						end
						_G._StrikeAimbotAutoSwing = true
						if tbl21.AimbotAutoSwing then
							pcall(tbl21.AimbotAutoSwing, true)
						end
						for k, v116 in pairs(tbl25) do
							if v116 and v116.Parent then
								v116.Text = _G._StrikeKeyName(tbl17[k])
							end
						end
						if _G._StrikeRefreshDuelLaggerKey then
							pcall(_G._StrikeRefreshDuelLaggerKey)
						end
						if _G._StrikeRefreshInstaResetKey then
							pcall(_G._StrikeRefreshInstaResetKey)
						end
						pcall(function()
							_G._VezyMobileBtnPos = {}
							_G._StrikeMobileBtnScale = 1
							if _G._StrikeResetMobileBtnPos then
								_G._StrikeResetMobileBtnPos()
							end
							if _G._StrikeApplyMobileBtnScale then
								_G._StrikeApplyMobileBtnScale(1)
							end
							if _G._StrikeRefreshMobileBtnSizeButtons then
								_G._StrikeRefreshMobileBtnSizeButtons()
							end
						end)
						pcall(function()
							_G._AdaptStealBarScale = 0.85
							if _G._StrikeResetStealBarPos then
								_G._StrikeResetStealBarPos()
							end
							if _G._RaVeSetStealBarScale then
								_G._RaVeSetStealBarScale(85 * (_G._StrikeDeviceScale or 1))
							end
							if _G._StrikeRefreshStealBarScale then
								pcall(_G._StrikeRefreshStealBarScale)
							end
						end)
						pcall(function()
							if _G._StrikeResetPanels then
								_G._StrikeResetPanels()
							end
							for _, v116 in ipairs({ _G._StrikeDuelLagger, _G._StrikePingLagger, _G._StrikeSpeedBypass, _G._StrikeAntiAnti }) do
								if type(v116) == "table" then
									v116.key = nil
								end
							end
							if _G._StrikeRefreshAllPanelKeys then
								pcall(_G._StrikeRefreshAllPanelKeys)
							end
						end)
						pcall(function()
							local strikeOuterRef = _G.StrikeOuterRef
							if strikeOuterRef and strikeOuterRef.Parent then
								strikeOuterRef.Position = UDim2.new(0, 20, 0, 110)
								strikeOuterRef.Size = UDim2.new(0, 320, 0, 470)
							end
							scale = 0.85
							if _G._StrikeApplyUIScale then
								_G._StrikeApplyUIScale(0.85)
							end
							if _G._StrikeRefreshUISizeButtons then
								pcall(_G._StrikeRefreshUISizeButtons)
							end
						end)
						_G._StrikeIntroSong = "Song 1"
						_G._StrikeSkipIntro = false
						if _G._StrikeStopIntroSong then
							pcall(_G._StrikeStopIntroSong)
						end
						if _G._StrikeRefreshIntroSong then
							pcall(_G._StrikeRefreshIntroSong)
						end
						if tbl21.SkipIntro then
							pcall(tbl21.SkipIntro, false)
						end
					end)
					_G._StrikeSettingsReset = false
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					return
			end
			_G.VezySaveUserConfigs = function()
				if not writefile then
					return
				end
				pcall(function()
					local json = HttpService:JSONEncode(_G._VezyUserConfigs)
					writefile("StrikeUserConfigs.json", json)
				end)
			end
			_G.VezyLoadUserConfigs = function()
				if not readfile then
					return
				end
				pcall(function()
					if isfile and isfile("StrikeUserConfigs.json") then
						local json = readfile("StrikeUserConfigs.json")
						local ok, vezyUserConfigs = pcall(function()
							return HttpService:JSONDecode(json)
						end)
						if ok and type(vezyUserConfigs) == "table" then
							_G._VezyUserConfigs = vezyUserConfigs
						end
					end
				end)
			end
			if false then
				local function createFrame3(arg)
					local frame4 = Instance.new("Frame", Settings)
					frame4.Name = "UserConfig_" .. arg
					frame4.Size = UDim2.new(1, 0, 0, fn33(38, 34))
					frame4.BackgroundColor3 = color3
					frame4.BorderSizePixel = 0
					_G._VezyUserConfigOrder = _G._VezyUserConfigOrder + 1
					frame4.LayoutOrder = _G._VezyUserConfigOrder
					frame4.ZIndex = 4
					Instance.new("UICorner", frame4).CornerRadius = UDim.new(0, 12)
					local instance3 = Instance.new("UIStroke", frame4)
					instance3.Color = color
					instance3.Thickness = 1
					instance3.Transparency = 0.5
					local textButton2 = Instance.new("TextButton", frame4)
					textButton2.Size = UDim2.new(1, -42, 1, 0)
					textButton2.Position = UDim2.new(0, 0, 0, 0)
					textButton2.BackgroundTransparency = 1
					textButton2.Text = string.upper(arg)
					textButton2.TextColor3 = color6
					textButton2.Font = Enum.Font.GothamBold
					textButton2.TextSize = fn33(11, 10)
					textButton2.AutoButtonColor = false
					textButton2.ZIndex = 5
					local textButton3 = Instance.new("TextButton", frame4)
					textButton3.Size = UDim2.new(0, 30, 0, 26)
					textButton3.Position = UDim2.new(1, -36, 0.5, -11)
					textButton3.BackgroundColor3 = Color3.fromRGB(35, 22, 22)
					textButton3.BorderSizePixel = 0
					textButton3.Text = "x"
					textButton3.TextColor3 = Color3.fromRGB(230, 110, 110)
					textButton3.Font = Enum.Font.GothamBold
					textButton3.TextSize = 12
					textButton3.AutoButtonColor = false
					textButton3.ZIndex = 6
					Instance.new("UICorner", textButton3).CornerRadius = UDim.new(0, 6)
					frame4.MouseEnter:Connect(function()
						local tbl27 = { BackgroundColor3 = color4 }
						TweenService:Create(frame4, TweenInfo.new(0.15), tbl27):Play()
						TweenService:Create(instance3, TweenInfo.new(0.15), { Transparency = 0.1 }):Play()
					end)
					frame4.MouseLeave:Connect(function()
						local tbl27 = { BackgroundColor3 = color3 }
						TweenService:Create(frame4, TweenInfo.new(0.15), tbl27):Play()
						local tbl28 = { Transparency = 0.5 }
						TweenService:Create(instance3, TweenInfo.new(0.15), tbl28):Play()
					end)
					textButton2.MouseButton1Click:Connect(function()
						if _G._VezyUserConfigs[arg] then
							_G.VezyApplyConfig(_G._VezyUserConfigs[arg])
							local tbl27 = { BackgroundColor3 = color }
							TweenService:Create(frame4, TweenInfo.new(0.1), tbl27):Play()
							textButton2.Text = "LOADED!"
							textButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
							task.delay(1.2, function()
								if frame4 and frame4.Parent then
									local tbl28 = { BackgroundColor3 = color3 }
									TweenService:Create(frame4, TweenInfo.new(0.3), tbl28):Play()
									textButton2.Text = string.upper(arg)
									textButton2.TextColor3 = color6
								end
							end)
						end
					end)
					textButton3.MouseEnter:Connect(function()
						TweenService:Create(textButton3, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(70, 30, 30) }):Play()
					end)
					textButton3.MouseLeave:Connect(function()
						TweenService:Create(textButton3, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(35, 22, 22) }):Play()
					end)
					textButton3.MouseButton1Click:Connect(function()
						_G._VezyUserConfigs[arg] = nil
						_G._VezyUserConfigButtons[arg] = nil
						if _G.VezySaveUserConfigs then
							_G.VezySaveUserConfigs()
						end
						TweenService:Create(frame4, TweenInfo.new(0.15), { Size = UDim2.new(1, 0, 0, 0) }):Play()
						task.delay(0.25, function()
							if frame4 and frame4.Parent then
								frame4:Destroy()
							end
						end)
					end)
					_G._VezyUserConfigButtons[arg] = frame4
					return frame4
				end
				local frame4 = Instance.new("Frame", Settings)
				frame4.Size = UDim2.new(1, 0, 0, fn33(38, 34))
				frame4.BackgroundTransparency = 1
				frame4.BorderSizePixel = 0
				frame4.LayoutOrder = 31
				frame4.ZIndex = 4
				local frame5 = Instance.new("Frame", frame4)
				frame5.Size = UDim2.new(0.65, -4, 1, 0)
				frame5.Position = UDim2.new(0, 0, 0, 0)
				frame5.BackgroundColor3 = color3
				frame5.BorderSizePixel = 0
				Instance.new("UICorner", frame5).CornerRadius = UDim.new(0, 12)
				local uiStroke = Instance.new("UIStroke", frame5)
				uiStroke.Color = color
				uiStroke.Thickness = 1
				uiStroke.Transparency = 0.5
				local textBox = Instance.new("TextBox", frame5)
				textBox.Size = UDim2.new(1, -16, 1, 0)
				textBox.Position = UDim2.new(0, 8, 0, 0)
				textBox.BackgroundTransparency = 1
				textBox.Text = ""
				textBox.PlaceholderText = "Config name..."
				textBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 140)
				textBox.TextColor3 = color6
				textBox.Font = Enum.Font.GothamBold
				textBox.TextSize = fn33(11, 10)
				textBox.TextXAlignment = Enum.TextXAlignment.Left
				textBox.ClearTextOnFocus = false
				textBox.ZIndex = 5
				textBox.Focused:Connect(function()
					local tbl27 = { Color = color, Transparency = 0 }
					TweenService:Create(uiStroke, TweenInfo.new(0.15), tbl27):Play()
				end)
				textBox.FocusLost:Connect(function()
					local tbl27 = { Color = color, Transparency = 0.5 }
					TweenService:Create(uiStroke, TweenInfo.new(0.15), tbl27):Play()
				end)
				local instance3 = Instance.new("TextButton", frame4)
				instance3.Size = UDim2.new(0.35, -4, 1, 0)
				instance3.Position = UDim2.new(0.65, 4, 0, 0)
				instance3.BackgroundColor3 = color
				instance3.BorderSizePixel = 0
				instance3.Text = "SAVE"
				instance3.TextColor3 = Color3.fromRGB(0, 0, 0)
				instance3.Font = Enum.Font.GothamBlack
				instance3.TextSize = fn33(11, 10)
				instance3.AutoButtonColor = false
				instance3.ZIndex = 5
				Instance.new("UICorner", instance3).CornerRadius = UDim.new(0, 12)
				instance3.MouseEnter:Connect(function()
					TweenService:Create(instance3, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(225, 225, 225) }):Play()
				end)
				instance3.MouseLeave:Connect(function()
					local tbl27 = { BackgroundColor3 = color }
					TweenService:Create(instance3, TweenInfo.new(0.25), tbl27):Play()
				end)
				instance3.MouseButton1Click:Connect(function()
					local str10 = (textBox.Text or ""):gsub("^%s*(.-)%s*$", "%1")
					if str10 == "" then
						local position = frame5.Position
						for i = 1, 3 do
							TweenService:Create(frame5, TweenInfo.new(0.04), { Position = UDim2.new(position.X.Scale, position.X.Offset + 6, position.Y.Scale, position.Y.Offset) }):Play()
							task.wait(0.05)
							TweenService:Create(frame5, TweenInfo.new(0.04), { Position = UDim2.new(position.X.Scale, position.X.Offset - 6, position.Y.Scale, position.Y.Offset) }):Play()
							task.wait(0.05)
						end
						TweenService:Create(frame5, TweenInfo.new(0.05), { Position = position }):Play()
						return
					end
					if #str10 > 20 then
						str10 = str10:sub(1, 20)
					end
					_G._VezyUserConfigs[str10] = _G.VezyBuildConfigSnapshot()
					if _G.VezySaveUserConfigs then
						_G.VezySaveUserConfigs()
					end
					if not _G._VezyUserConfigButtons[str10] then
						createFrame3(str10)
					end
					textBox.Text = ""
					TweenService:Create(instance3, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(235, 135, 235) }):Play()
					instance3.Text = "SAVED!"
					task.delay(1, function()
						if instance3 and instance3.Parent then
							local tbl27 = { BackgroundColor3 = color }
							TweenService:Create(instance3, TweenInfo.new(0.3), tbl27):Play()
							instance3.Text = "SAVE"
						end
					end)
				end)
				task.spawn(function()
					task.wait(0.5)
					pcall(function()
						_G.VezyLoadUserConfigs()
					end)
					if _G._VezyUserConfigs then
						for k in pairs(_G._VezyUserConfigs) do
							if not _G._VezyUserConfigButtons[k] then
								pcall(function()
									createFrame3(k)
								end)
							end
						end
					end
				end)
			end
			do
				local v116 = fn33(152, 134)
				local v117 = fn33(44, 38)
				textButton = Instance.new("TextButton", screenGui)
				textButton.Name = "StrikeReopen"
				textButton.Size = UDim2.new(0, v116, 0, v117)
			end
			textButton.AnchorPoint = Vector2.new(0.5, 0)
			textButton.Position = UDim2.new(0, 144, 0, 8)
			textButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			textButton.BackgroundTransparency = 0
			textButton.BorderSizePixel = 0
			textButton.AutoButtonColor = false
			textButton.Text = "STRIKE DUELS"
			textButton.TextColor3 = typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent or color or Color3.fromRGB(255, 255, 255)
			textButton.Font = Enum.Font.GothamBlack
			textButton.TextSize = fn33(14, 12)
			textButton.Active = true
			textButton.Visible = false
			textButton.ZIndex = 40
			Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, fn33(16, 14))
			do
				local flag26 = nil
				local v116 = nil
				local v117 = nil
				local flag27 = nil
				local v118 = nil
				textButton.InputBegan:Connect(function(input)
					if _G._StrikeUILocked then
						return
					end
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						local position = input.Position
						local position2 = textButton.Position
						flag26 = true
						v116 = position
						v117 = position2
						flag27 = false
						v118 = input
						textButton:SetAttribute("_Moved", false)
					end
				end)
				UserInputService.InputChanged:Connect(function(input)
					if not flag26 then
						return
					end
					if input.UserInputType ~= Enum.UserInputType.MouseMovement and input ~= v118 then
						return
					end
					local n32 = input.Position - v116
					local v119 = 5
					if math.abs(n32.X) > v119 or math.abs(n32.Y) > 5 then
						flag27 = true
						textButton:SetAttribute("_Moved", true)
					end
					textButton.Position = UDim2.new(v117.X.Scale, v117.X.Offset + n32.X, v117.Y.Scale, v117.Y.Offset + n32.Y)
				end)
				UserInputService.InputEnded:Connect(function(input)
					if not flag26 then
						return
					end
					if input == v118 or input.UserInputType == Enum.UserInputType.MouseButton1 then
						flag26 = false
						v118 = nil
						if flag27 then
							task.delay(0.15, function()
								textButton:SetAttribute("_Moved", false)
							end)
						end
					end
				end)
			end
			_G._StrikeMobileBtnScale = _G._StrikeMobileBtnScale or 1
			do
				local function fn48()
					return math.clamp(_G._StrikeMobileBtnScale or 1, 0.7, 2) * strikeDeviceScale
				end
				local n32 = 64
				local n33 = 64
				local n34 = 70
				local v116 = 70
				local n35 = math.floor(n32 * fn48() + 0.5)
				local v117 = 0.5
				local n36 = math.floor(n33 * fn48() + v117)
				local n37 = math.floor(n34 * fn48() + 0.5)
				local n38 = math.floor(v116 * fn48() + 0.5)
				local color8 = Color3.fromRGB(0, 0, 0)
				local color9 = Color3.fromRGB(0, 0, 0)
				local color10 = Color3.fromRGB(255, 255, 255)
				local color11 = Color3.fromRGB(170, 225, 255)
				local function getMobileAccent()
					return typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent or color or color10
				end
				local n39 = n37 + n35
				local n40 = n38 * 4 + n36
				local frame4 = Instance.new("Frame", screenGui)
				frame4.Name = "StrikeMobileButtons"
				frame4.Size = UDim2.new(0, n39, 0, n40)
				frame4.Position = UDim2.new(1, -(n39 + 18), 0.5, -n40 / 2)
				frame4.BackgroundTransparency = 1
				frame4.Active = false
				frame4.Selectable = false
				frame4.ZIndex = 100
				_G._StrikeMobileButtonsFrame = frame4
				if _G._StrikeMobileAppliedLayoutVersion ~= 9 then
					_G._VezyMobileBtnPos = nil
					_G._StrikeMobileAppliedLayoutVersion = 9
				end
				if type(_G._VezyMobileBtnPos) == "table" then
					_G._VezyMobileBtnPos.customSpeed = nil
					_G._VezyMobileBtnPos.customCarry = nil
				end
				_G._StrikeMobileLayoutVersion = 9
				local tbl27 = {
					{ name = "AUTO\nLEFT", key = "autoLeft", col = 0, row = 0 },
					{ name = "DROP", key = "drop", col = 1, row = 0 },
					{ name = "AUTO\nRIGHT", key = "autoRight", col = 0, row = 1 },
					{ name = "AIMBOT", key = "batLock", col = 1, row = 1 },
					{ name = "CARRY\nSPEED", key = "carry", col = 0, row = 2 },
					{ name = "TP DOWN", key = "tpDown", col = 1, row = 2 },
					{ name = "LAGGER\nSPEED", key = "laggerSpeed", col = 0, row = 3 },
					{ name = "LAGGER\nCARRY", key = "laggerCarry", col = 1, row = 3 },
					{ name = "INSTA\nRESET", key = "reset", col = 0, row = 4 },
					{ name = "TP BAT", key = "tpBat", col = 1, row = 4 },
					{ name = "BAT\nBYPASS", key = "batBypass", col = 0, row = 5 },
				}
				local n41 = 1
				for _, v118 in ipairs(tbl27) do
					if n41 < v118.row + 1 then
						n41 = v118.row + 1
					end
				end
				local tbl28 = {}
				local mobileBtnTweens = setmetatable({}, { __mode = "k" })
				local function setMobileBtnVisual(btn, bgCol, txtCol, tweenDuration)
					if not btn or not btn.Parent then
						return
					end
					local prevTw = mobileBtnTweens[btn]
					if prevTw then
						pcall(function()
							prevTw:Cancel()
						end)
						mobileBtnTweens[btn] = nil
					end
					if not tweenDuration or tweenDuration <= 0 then
						btn.BackgroundColor3 = bgCol
						if txtCol then
							btn.TextColor3 = txtCol
						end
						btn.TextStrokeTransparency = 1
						return
					end
					local props = { BackgroundColor3 = bgCol, TextStrokeTransparency = 1 }
					if txtCol then
						props.TextColor3 = txtCol
					end
					local tw = TweenService:Create(btn, TweenInfo.new(tweenDuration), props)
					mobileBtnTweens[btn] = tw
					tw:Play()
				end
				local function strikeDecodeMobilePosition(data)
					if type(data) ~= "table" then
						return nil
					end
					local xs = tonumber(data.xs)
					local xo = tonumber(data.xo)
					local ys = tonumber(data.ys)
					local yo = tonumber(data.yo)
					if not (xs and xo and ys and yo) then
						return nil
					end
					return UDim2.new(xs, xo, ys, yo)
				end
				local function strikeClampMobilePosition(button, position)
					local camera = workspace.CurrentCamera
					if not (camera and button and position) then
						return position
					end
					local viewport = camera.ViewportSize
					if viewport.X <= 0 or viewport.Y <= 0 then
						return position
					end
					local absoluteSize = button.AbsoluteSize
					local width = absoluteSize.X > 0 and absoluteSize.X or button.Size.X.Offset
					local height = absoluteSize.Y > 0 and absoluteSize.Y or button.Size.Y.Offset
					local margin = 8
					local absoluteX = position.X.Scale * viewport.X + position.X.Offset
					local absoluteY = position.Y.Scale * viewport.Y + position.Y.Offset
					absoluteX = math.clamp(absoluteX, margin, math.max(margin, viewport.X - width - margin))
					absoluteY = math.clamp(absoluteY, margin, math.max(margin, viewport.Y - height - margin))
					return UDim2.new(
						position.X.Scale,
						absoluteX - position.X.Scale * viewport.X,
						position.Y.Scale,
						absoluteY - position.Y.Scale * viewport.Y
					)
				end
				for _, v118 in ipairs(tbl27) do
					local textButton2 = Instance.new("TextButton", screenGui)
					textButton2.Name = "MB_" .. v118.key
					textButton2.Size = UDim2.new(0, n35, 0, n36)
					local n42 = -((v118.col + 1) * n35 + v118.col * 6 + 12)
					local n43 = (v118.row - (n41 - 1) / 2) * (n36 + 6) - n36 / 2
					local savedPosition = strikeDecodeMobilePosition(_G._VezyMobileBtnPos and _G._VezyMobileBtnPos[v118.key])
					local defaultPosition = UDim2.new(1, n42, 0.5, n43)
					textButton2.Position = strikeClampMobilePosition(textButton2, savedPosition or defaultPosition)
					if _G._VezyMobileBtnPos and _G._VezyMobileBtnPos[v118.key] and not savedPosition then
						_G._VezyMobileBtnPos[v118.key] = nil
					end
					textButton2.BackgroundColor3 = color8
					textButton2.BackgroundTransparency = 0
					textButton2.BorderSizePixel = 0
					textButton2.Text = v118.name
					textButton2.TextColor3 = color10
					textButton2.Font = Enum.Font.GothamBold
					textButton2.TextSize = math.max(9, math.floor(11 * fn48() + 0.5))
					textButton2.TextWrapped = true
					textButton2.AutoButtonColor = false
					textButton2.ZIndex = 101
					local instance4 = Instance.new("UICorner", textButton2)
					instance4.CornerRadius = UDim.new(0, 10)
					textButton2.TextStrokeTransparency = 1
					tbl28[v118.key] = { btn = textButton2, stroke = nil, corner = instance4, active = false, dragGuard = false }
					textButton2.MouseEnter:Connect(function()
						if tbl28[v118.key].active then
							return
						end
						setMobileBtnVisual(textButton2, color9, nil, v118.key == "tpDown" and 0 or 0.12)
					end)
					textButton2.MouseLeave:Connect(function()
						if v118.key == "tpDown" then
							tbl28[v118.key].active = false
							setMobileBtnVisual(textButton2, color8, color10, 0)
							return
						end
						if tbl28[v118.key].active then
							return
						end
						setMobileBtnVisual(textButton2, color8, color10, 0.12)
					end)
					textButton2.MouseButton1Down:Connect(function()
						setMobileBtnVisual(textButton2, getMobileAccent(), color8, v118.key == "tpDown" and 0 or 0.08)
					end)
					textButton2.MouseButton1Up:Connect(function()
						if v118.key == "tpDown" then
							tbl28[v118.key].active = false
							setMobileBtnVisual(textButton2, color8, color10, 0)
							return
						end
						local isActive = tbl28[v118.key].active
						setMobileBtnVisual(textButton2, isActive and getMobileAccent() or color8, isActive and color8 or color10, 0.1)
					end)
					local v120 = tbl28[v118.key]
					local flag26 = false
					local flag27 = false
					local position = nil
					local position2 = nil
					local dragInput = nil
					textButton2.InputBegan:Connect(function(input)
						if _G._StrikeUILocked or flag26 then
							return
						end
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							flag26 = true
							flag27 = false
							dragInput = input
							position = input.Position
							position2 = textButton2.Position
						end
					end)
					UserInputService.InputEnded:Connect(function(input)
						if not (flag26 and dragInput) then
							return
						end
						local sameInput = input == dragInput
						if not sameInput and dragInput.UserInputType == Enum.UserInputType.MouseButton1 then
							sameInput = input.UserInputType == Enum.UserInputType.MouseButton1
						end
						if not sameInput then
							return
						end
						flag26 = false
						dragInput = nil
						textButton2.Position = strikeClampMobilePosition(textButton2, textButton2.Position)
						if v118.key == "tpDown" then
							v120.active = false
							setMobileBtnVisual(textButton2, color8, color10, 0)
						end
						if flag27 then
							flag27 = false
							_G._VezyMobileBtnPos = _G._VezyMobileBtnPos or {}
							_G._VezyMobileBtnPos[v118.key] = {
								xs = textButton2.Position.X.Scale,
								xo = textButton2.Position.X.Offset,
								ys = textButton2.Position.Y.Scale,
								yo = textButton2.Position.Y.Offset,
							}
							if _G.KRIXSaveNow then
								pcall(_G.KRIXSaveNow)
							end
							task.delay(0.15, function()
								v120.dragGuard = false
							end)
						end
					end)
					UserInputService.InputChanged:Connect(function(input)
						if not (flag26 and dragInput and position and position2) then
							return
						end
						local mouseDrag = dragInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement
						local touchDrag = dragInput.UserInputType == Enum.UserInputType.Touch and input == dragInput
						if not (mouseDrag or touchDrag) then
							return
						end
						local n44 = input.Position - position
						if not flag27 then
							local v121 = 6
							if math.abs(n44.X) > v121 or math.abs(n44.Y) > 6 then
								flag27 = true
								v120.dragGuard = true
							end
						end
						if flag27 then
							local nextPosition = UDim2.new(position2.X.Scale, position2.X.Offset + n44.X, position2.Y.Scale, position2.Y.Offset + n44.Y)
							textButton2.Position = strikeClampMobilePosition(textButton2, nextPosition)
						end
					end)
				end
				local function strikeSetMobileBtnState(arg, active, instant)
					local v118 = tbl28[arg]
					if not v118 then
						return
					end
					local isOn = active == true
					v118.active = isOn
					local activeBg = getMobileAccent()
					local dur = (instant or arg == "tpDown") and 0 or 0.12
					setMobileBtnVisual(v118.btn, isOn and activeBg or color8, isOn and color8 or color10, dur)
					if v118.stroke and v118.stroke.Parent then
						v118.stroke.Transparency = 1
						v118.stroke.Thickness = 0
					end
				end
				_G._StrikeSetMobileBtnState = strikeSetMobileBtnState
				local mobileFlashTokens = {}
				local mobileFlashTimes = {}
				local function strikeClearMobileFlash(arg)
					mobileFlashTokens[arg] = (mobileFlashTokens[arg] or 0) + 1
					mobileFlashTimes[arg] = nil
					strikeSetMobileBtnState(arg, false, true)
				end
				_G._StrikeClearMobileFlash = strikeClearMobileFlash
				local function strikeFlashMobileBtn(arg, duration)
					local tok = (mobileFlashTokens[arg] or 0) + 1
					mobileFlashTokens[arg] = tok
					mobileFlashTimes[arg] = os.clock()
					local dur = duration or (arg == "tpDown" and 0.045 or 0.22)
					local snap = arg == "tpDown"
					strikeSetMobileBtnState(arg, true, snap)
					task.delay(dur, function()
						if mobileFlashTokens[arg] == tok then
							mobileFlashTimes[arg] = nil
							strikeSetMobileBtnState(arg, false, snap)
						end
					end)
				end
				_G._StrikeFlashMobileBtn = strikeFlashMobileBtn
				_G._StrikeRefreshMobileBtnColors = function()
					local activeBg = getMobileAccent()
					for _, v118 in pairs(tbl28) do
						if v118.btn and v118.btn.Parent then
							v118.btn.BackgroundColor3 = v118.active and activeBg or color8
							v118.btn.TextColor3 = v118.active and color8 or color10
							if v118.stroke and v118.stroke.Parent then
								v118.stroke.Transparency = 1
								v118.stroke.Thickness = 0
							end
						end
					end
				end
				_G._StrikeMobileDropBR = function()
					if v91 then
						task.spawn(v91)
					end
				end
				local function fn49()
					local autoPath = _G._AutoPath
					return (autoPath and autoPath.L) == true, (autoPath and autoPath.R) == true
				end
				_G._StrikeMobileAutoLeft = function()
					fn49()
					if _G._StrikeToggleAutoLeft then
						pcall(_G._StrikeToggleAutoLeft)
					end
					local v118, v119 = fn49()
					strikeSetMobileBtnState("autoLeft", v118)
					strikeSetMobileBtnState("autoRight", v119)
				end
				_G._StrikeMobileAutoRight = function()
					fn49()
					if _G._StrikeToggleAutoRight then
						pcall(_G._StrikeToggleAutoRight)
					end
					local v118, v119 = fn49()
					strikeSetMobileBtnState("autoLeft", v118)
					strikeSetMobileBtnState("autoRight", v119)
				end
				_G._StrikeMobileTPDown = function()
					if _G._StrikeRunTPDown then
						_G._StrikeRunTPDown(true)
					else
						strikeClearMobileFlash("tpDown")
					end
				end
				_G._StrikeMobileCarry = function()
					strikeSpd.Button("normal", true)
				end
				_G._StrikeMobileBatBot = function()
					local flag26 = not (_G._VezyBatAimbotOn or false)
					local autoBat = tbl21.AutoBat
					if autoBat then
						pcall(autoBat, flag26)
					end
					strikeSetMobileBtnState("batLock", _G._VezyBatAimbotOn == true)
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end
				_G._StrikeMobileLagger = function()
					strikeSpd.Button("lagger", true)
				end
				_G._StrikeMobileReset = function()
					if _G.StrikeDoInstaReset then
						pcall(_G.StrikeDoInstaReset)
					end
					strikeFlashMobileBtn("reset", 0.22)
				end
				_G._StrikeMobileTPBat = function()
					local strikeTPBatOn = not (_G._StrikeTPBatOn or false)
					_G._StrikeTPBatOn = strikeTPBatOn
					if strikeTPBatOn then
						if _G._StrikeStartTPBat then
							pcall(_G._StrikeStartTPBat)
						end
					elseif _G._StrikeStopTPBat then
						pcall(_G._StrikeStopTPBat)
					end
					if tbl21 and tbl21.TPBat then
						pcall(tbl21.TPBat, strikeTPBatOn)
					end
					strikeSetMobileBtnState("tpBat", strikeTPBatOn)
				end
				_G._StrikeMobileBatBypass = function()
					local nextOn = not (_G._StrikeBatBypassOn == true)
					if tbl21 and tbl21.BatBypass then
						pcall(tbl21.BatBypass, nextOn)
					elseif nextOn and _G._StrikeStartBatBypass then
						pcall(_G._StrikeStartBatBypass)
					elseif not nextOn and _G._StrikeStopBatBypass then
						pcall(_G._StrikeStopBatBypass)
					end
					strikeSetMobileBtnState("batBypass", _G._StrikeBatBypassOn == true)
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end
				_G._StrikeMobileLaggerSpeed = function()
					strikeSpd.Button("lagger", false)
				end
				_G._StrikeSyncMobileSpeedBtns = function()
					local tbl29 = {
						carry = strikeSpd.family == "normal" and strikeSpd.carry,
						laggerCarry = strikeSpd.family == "lagger" and strikeSpd.carry,
						laggerSpeed = strikeSpd.family == "lagger" and not strikeSpd.carry,
					}
					for k, v118 in pairs(tbl29) do
						local flag26 = tbl28[k]
						if flag26 then
							flag26 = flag26.active ~= (v118 and true or false)
						end
						if flag26 then
							local v119 = strikeSetMobileBtnState
							v118 = v118 and true or false
							v119(k, v118)
						end
					end
				end
				for k, v118 in pairs({
					tpBat = function()
						_G._StrikeMobileTPBat()
					end,
					drop = function()
						_G._StrikeMobileDropBR()
					end,
					autoLeft = function()
						_G._StrikeMobileAutoLeft()
					end,
					reset = function()
						_G._StrikeMobileReset()
					end,
					batLock = function()
						_G._StrikeMobileBatBot()
					end,
					autoRight = function()
						_G._StrikeMobileAutoRight()
					end,
					tpDown = function()
						_G._StrikeMobileTPDown()
					end,
					carry = function()
						_G._StrikeMobileCarry()
					end,
					laggerCarry = function()
						_G._StrikeMobileLagger()
					end,
					laggerSpeed = function()
						_G._StrikeMobileLaggerSpeed()
					end,
					batBypass = function()
						_G._StrikeMobileBatBypass()
					end,
				}) do
					local v119 = tbl28[k]
					if v119 then
						v119.btn.MouseButton1Click:Connect(function()
							if v119.dragGuard or not v119.btn.Active then
								return
							end
							local ok, err = pcall(v118)
							if not ok then
								warn("[Strike mobile] " .. tostring(k) .. " failed: " .. tostring(err))
							end
						end)
					end
				end
				task.spawn(function()
					while task.wait(0.15) do
						if not fn26() then
							local autoPath = _G._AutoPath
							local flag26 = (autoPath and autoPath.L) == true
							local flag27 = (autoPath and autoPath.R) == true
							if tbl28.autoLeft and tbl28.autoLeft.active ~= flag26 then
								strikeSetMobileBtnState("autoLeft", flag26)
							end
							if tbl28.autoRight and tbl28.autoRight.active ~= flag27 then
								strikeSetMobileBtnState("autoRight", flag27)
							end
							_G._StrikeSyncMobileSpeedBtns()
							local batLock = tbl28.batLock
							if batLock then
								batLock = tbl28.batLock.active ~= (_G._VezyBatAimbotOn or false)
							end
							if batLock then
								strikeSetMobileBtnState("batLock", _G._VezyBatAimbotOn or false)
							end
							local tpBat = tbl28.tpBat
							if tpBat then
								tpBat = tbl28.tpBat.active ~= (_G._StrikeTPBatOn or false)
							end
							if tpBat then
								strikeSetMobileBtnState("tpBat", _G._StrikeTPBatOn or false)
							end
							local batBypassBtn = tbl28.batBypass
							if batBypassBtn and batBypassBtn.active ~= (_G._StrikeBatBypassOn == true) then
								strikeSetMobileBtnState("batBypass", _G._StrikeBatBypassOn == true)
							end
							local tpDownBtn = tbl28.tpDown
							if tpDownBtn and tpDownBtn.active and (os.clock() - (mobileFlashTimes.tpDown or 0)) > 0.08 then
								strikeClearMobileFlash("tpDown")
							end
							continue
						end
						break
					end
				end)
				local n42 = n34 - n32
				local function fn50(arg)
					local flag26 = _G._StrikeMobileCircle == true
					local n43 = math.floor(n32 * arg + 0.5)
					local n44 = flag26 and n43 or math.floor(n33 * arg + 0.5)
					local n45 = math.floor(n42 * arg + 0.5)
					return n43, n44, flag26 and n43 + n45 or math.floor(n34 * arg + 0.5), flag26 and n44 + n45 or math.floor(v116 * arg + 0.5)
				end
				local function fn51(arg, arg2)
					local v118, v119 = fn50(arg2)
					return UDim2.new(1, -((arg.col + 1) * v118 + arg.col * 6 + 12), 0.5, (arg.row - (n41 - 1) / 2) * (v119 + 6) - v119 / 2)
				end
				_G._StrikeResetMobileBtnPos = function()
					_G._VezyMobileBtnPos = {}
					local n43 = math.clamp(tonumber(_G._StrikeMobileBtnScale) or 1, 0.7, 2) * strikeDeviceScale
					for _, v118 in ipairs(tbl27) do
						local v119 = tbl28[v118.key]
						if v119 and v119.btn then
							local resetPosition = strikeClampMobilePosition(v119.btn, fn51(v118, n43))
							TweenService:Create(v119.btn, TweenInfo.new(0.18), { Position = resetPosition }):Play()
						end
					end
					if _G.KRIXSaveNowInstant then
						pcall(_G.KRIXSaveNowInstant)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end
				_G._StrikeMobileCircle = _G._StrikeMobileCircle or false
				_G._StrikeMobileShown = _G._StrikeMobileShown or {}
				_G._StrikeMobileButtonList = {}
				for _, v118 in ipairs(tbl27) do
					table.insert(_G._StrikeMobileButtonList, { key = v118.key, label = v118.name:gsub("\n", " ") })
				end
				local function fn52(arg)
					if _G._VezyHideSideBtns == true then
						return false
					end
					return _G._StrikeMobileShown[arg] ~= false
				end
				_G._StrikeApplyMobileBtnScale = function(arg)
					_G._StrikeMobileBtnScale = math.clamp(tonumber(arg) or 1, 0.7, 2)
					local n43 = _G._StrikeMobileBtnScale * strikeDeviceScale
					local flag26 = _G._StrikeMobileCircle == true
					local v118, v119 = fn50(n43)
					local textSize = math.max(9, math.floor((flag26 and 10 or 11) * n43 + 0.5))
					frame4.Visible = _G._VezyHideSideBtns ~= true
					for _, v120 in ipairs(tbl27) do
						local v121 = tbl28[v120.key]
						if v121 and v121.btn then
							v121.btn.Size = UDim2.new(0, v118, 0, v119)
							v121.btn.TextSize = textSize
							v121.btn.Visible = fn52(v120.key)
							v121.btn.Active = v121.btn.Visible
							if v121.corner then
								v121.corner.CornerRadius = flag26 and UDim.new(1, 0) or UDim.new(0, 10)
							end
							local saved = strikeDecodeMobilePosition(_G._VezyMobileBtnPos and _G._VezyMobileBtnPos[v120.key])
							local nextPosition = saved or fn51(v120, n43)
							v121.btn.Position = strikeClampMobilePosition(v121.btn, nextPosition)
							if saved then
								_G._VezyMobileBtnPos[v120.key] = {
									xs = v121.btn.Position.X.Scale,
									xo = v121.btn.Position.X.Offset,
									ys = v121.btn.Position.Y.Scale,
									yo = v121.btn.Position.Y.Offset,
								}
							elseif _G._VezyMobileBtnPos then
								_G._VezyMobileBtnPos[v120.key] = nil
							end
						end
					end
				end
				_G._StrikeSetMobileCircle = function(arg)
					_G._StrikeMobileCircle = arg and true or false
					_G._StrikeApplyMobileBtnScale(_G._StrikeMobileBtnScale)
				end
				_G._StrikeSetMobileButtonShown = function(arg, arg2)
					_G._StrikeMobileShown[arg] = arg2 ~= false and true or false
					local v118 = tbl28[arg]
					if v118 and v118.btn then
						v118.btn.Visible = fn52(arg)
						v118.btn.Active = v118.btn.Visible
					end
				end
				if _G._StrikeMobileViewportConn then
					pcall(function()
						_G._StrikeMobileViewportConn:Disconnect()
					end)
				end
				local mobileCamera = workspace.CurrentCamera
				if mobileCamera then
					_G._StrikeMobileViewportConn = mobileCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
						task.defer(function()
							if not fn26() and _G._StrikeApplyMobileBtnScale then
								_G._StrikeApplyMobileBtnScale(_G._StrikeMobileBtnScale)
							end
						end)
					end)
				end
			end
			_G._StrikeRefreshMobileButtons = function()
				_G._StrikeApplyMobileBtnScale(_G._StrikeMobileBtnScale)
			end
			_G._StrikeApplyMobileBtnScale(_G._StrikeMobileBtnScale)
			textButton.MouseButton1Click:Connect(function()
				if textButton:GetAttribute("_Moved") then
					return
				end
				strikeSetHubVisible(true)
				if _G.KRIXSaveNow then
					pcall(_G.KRIXSaveNow)
				end
			end)
			instance.MouseButton1Click:Connect(function()
				strikeSetHubVisible(false)
				if _G.KRIXSaveNow then
					pcall(_G.KRIXSaveNow)
				end
			end)
			_G._StrikeSetMinimized = function(arg)
				strikeSetHubVisible(not arg)
			end
			UserInputService.InputBegan:Connect(function(input, gameProcessed)
				if fn26() then
					return
				end
				if gameProcessed then
					return
				end
				if _G._StrikeKeyCaptureActive and _G._StrikeKeyCaptureActive() then
					return
				end
				if input.UserInputType == Enum.UserInputType.Keyboard then
					if input.KeyCode == tbl17.UIToggle then
						strikeSetHubVisible(not flag25)
					end
				elseif strikeIsGamepadInput(input) then
					if input.KeyCode == Enum.KeyCode.ButtonStart then
						strikeSetHubVisible(not flag25)
					end
				end
			end)
			local initAcc = typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent or Color3.fromRGB(235, 238, 244)
			local frame4
			frame4 = Instance.new("Frame", screenGui)
			frame4.Name = "StealBar"
			frame4:SetAttribute("StrikeStealBarFill", true)
			frame4.Size = UDim2.new(0, fn33(450, 376), 0, fn33(62, 54))
			frame4.AnchorPoint = Vector2.new(0.5, 1)
			frame4.Position = UDim2.new(0.5, 0, 1, -24)
			frame4.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			frame4.BackgroundTransparency = 0
			frame4.BorderSizePixel = 0
			frame4.Active = true
			frame4.ClipsDescendants = true
			frame4.ZIndex = 50
			Instance.new("UICorner", frame4).CornerRadius = UDim.new(1, 0)
			local outerStroke = Instance.new("UIStroke", frame4)
			outerStroke:SetAttribute("StrikeStealBarFill", true)
			outerStroke.Color = Color3.fromRGB(255, 255, 255)
			outerStroke.Thickness = 1.2
			outerStroke.Transparency = 1
			local uiScale = Instance.new("UIScale", frame4)
			uiScale.Scale = math.clamp(_G._AdaptStealBarScale or 0.85, 0.5, 2) * strikeDeviceScale
			_G._RaVeSetStealBarScale = function(arg)
				uiScale.Scale = math.clamp(tonumber(arg) or 85, 50, 200) / 100
			end
			_G._StrikeResetStealBarPos = function()
				frame4.Position = UDim2.new(0.5, 0, 1, -24)
				_G._VlPbPos = nil
				if _G.KRIXSaveNow then
					pcall(_G.KRIXSaveNow)
				end
			end
			do
				local frame6 = Instance.new("Frame", frame4)
				frame6.Name = "StealBarTrack"
				frame6.Size = UDim2.new(0.68, -6, 1, -6)
				frame6.Position = UDim2.new(0, 3, 0, 3)
				frame6.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				frame6.BackgroundTransparency = 0
				frame6.BorderSizePixel = 0
				frame6.ZIndex = 51
				frame6.ClipsDescendants = true
				Instance.new("UICorner", frame6).CornerRadius = UDim.new(1, 0)
				local trackStroke = Instance.new("UIStroke", frame6)
				trackStroke:SetAttribute("StrikeStealBarFill", true)
				trackStroke.Color = Color3.fromRGB(255, 255, 255)
				trackStroke.Thickness = 1
				trackStroke.Transparency = 1
				frame = Instance.new("Frame", frame6)
				frame.Name = "Fill"
				frame:SetAttribute("StrikeStealBarFill", true)
				frame.Size = UDim2.fromScale(0, 1)
				frame.BackgroundColor3 = initAcc
				frame.BackgroundTransparency = 0
				frame.BorderSizePixel = 0
				frame.ZIndex = 52
				local uiGradient = Instance.new("UIGradient", frame)
				uiGradient.Rotation = 0
				uiGradient.Color = ColorSequence.new(Color3.new(1, 1, 1))
				uiGradient.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1),
					NumberSequenceKeypoint.new(0.55, 0.68),
					NumberSequenceKeypoint.new(0.92, 0.24),
					NumberSequenceKeypoint.new(1, 0.14),
				})
				local edgeGlow = Instance.new("Frame", frame)
				edgeGlow.Name = "StealEdgeGlow"
				edgeGlow:SetAttribute("StrikeStealBarFill", true)
				edgeGlow.Size = UDim2.new(0, 18, 1, 0)
				edgeGlow.Position = UDim2.new(1, -18, 0, 0)
				edgeGlow.BackgroundColor3 = initAcc
				edgeGlow.BackgroundTransparency = 0
				edgeGlow.BorderSizePixel = 0
				edgeGlow.ZIndex = 52
				edgeGlow.Visible = false
				local edgeGlowGrad = Instance.new("UIGradient", edgeGlow)
				edgeGlowGrad.Rotation = 0
				edgeGlowGrad.Color = ColorSequence.new(Color3.new(1, 1, 1))
				edgeGlowGrad.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1),
					NumberSequenceKeypoint.new(1, 0.35),
				})
				local edgeBeam = Instance.new("Frame", frame)
				edgeBeam.Name = "StealEdgeBeam"
				edgeBeam:SetAttribute("StrikeStealBarFill", true)
				edgeBeam.Size = UDim2.new(0, 3, 1, 0)
				edgeBeam.Position = UDim2.new(1, -3, 0, 0)
				edgeBeam.BackgroundColor3 = initAcc:Lerp(Color3.new(1, 1, 1), 0.32)
				edgeBeam.BackgroundTransparency = 0
				edgeBeam.BorderSizePixel = 0
				edgeBeam.ZIndex = 53
				edgeBeam.Visible = false
				local stealTitleLabel = Instance.new("TextLabel", frame6)
				stealTitleLabel.Name = "StealTitle"
				stealTitleLabel:SetAttribute("StrikeStealBarFill", true)
				stealTitleLabel.Size = UDim2.new(0, 130, 1, 0)
				stealTitleLabel.Position = UDim2.new(0, 22, 0, 0)
				stealTitleLabel.BackgroundTransparency = 1
				stealTitleLabel.Text = "AUTO STEAL"
				stealTitleLabel.TextColor3 = Color3.fromRGB(246, 248, 252)
				stealTitleLabel.Font = Enum.Font.GothamBlack
				stealTitleLabel.TextSize = fn33(13, 11)
				stealTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
				stealTitleLabel.ZIndex = 55
				local textLabel = Instance.new("TextLabel", frame6)
				textLabel.Name = "StealPercent"
				textLabel:SetAttribute("StrikeStealBarFill", true)
				textLabel.Size = UDim2.new(0, 62, 1, 0)
				textLabel.Position = UDim2.new(1, -82, 0, 0)
				textLabel.BackgroundTransparency = 1
				textLabel.Text = "0%"
				textLabel.TextColor3 = initAcc:Lerp(Color3.fromRGB(255, 255, 255), 0.22)
				textLabel.Font = Enum.Font.GothamBlack
				textLabel.TextSize = fn33(14, 12)
				textLabel.TextXAlignment = Enum.TextXAlignment.Right
				textLabel.ZIndex = 55
				local barDivider = Instance.new("Frame", frame4)
				barDivider.Name = "StealDivider"
				barDivider.Position = UDim2.new(0.68, 0, 0.5, -fn33(16, 14))
				barDivider.Size = UDim2.new(0, 1, 0, fn33(32, 28))
				barDivider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				barDivider.BackgroundTransparency = 0.86
				barDivider.BorderSizePixel = 0
				barDivider.ZIndex = 52
				local instance4 = Instance.new("TextLabel", frame4)
				instance4.Name = "StealStats"
				instance4:SetAttribute("StrikeStealBarFill", true)
				instance4.Size = UDim2.new(0.32, -10, 1, 0)
				instance4.Position = UDim2.new(0.68, 4, 0, 0)
				instance4.BackgroundTransparency = 1
				instance4.Text = "FPS 60 PING 0ms"
				instance4.TextColor3 = Color3.fromRGB(228, 232, 242)
				instance4.Font = Enum.Font.GothamBold
				instance4.TextSize = fn33(11, 10)
				instance4.TextXAlignment = Enum.TextXAlignment.Center
				instance4.ZIndex = 54
				local instance5 = instance4
				local instance6 = instance4
				v96 = textLabel
				v95 = instance4
				_G._StrikeApplyStealBarPos = function()
					local vlPbPos = _G._VlPbPos
					if type(vlPbPos) ~= "table" or #vlPbPos ~= 4 then
						return
					end
					pcall(function()
						frame4.Position = UDim2.new(vlPbPos[1], vlPbPos[2], vlPbPos[3], vlPbPos[4])
					end)
				end
				_G._StrikeApplyStealBarPos()
				local function fn48(arg)
					return (string.format("%.1f", tonumber(arg) or 0):gsub("%.0$", ""))
				end
				local function fn49()
					local family = strikeSpd and strikeSpd.family
					if family == "lagger" then
						return tonumber(_G._VezyBatAimbotSpeedLagger) or 40
					end
					return tonumber(_G._VezyBatAimbotSpeed) or 60
				end
				local function fn50()
					if _G._StrikeBatBypassOn == true then
						return "BYPASS " .. fn48(tonumber(_G._StrikeBatBypassSpeed) or 60) .. " SPEED"
					end
					if _G._VezyBatAimbotOn == true then
						return "AIMBOT " .. fn48(fn49()) .. " SPEED"
					end
					if _G._StrikeAutoStealMode == "V2" then
						return "V2 " .. fn48(tonumber(tbl18.TriggerRadius) or 14) .. " RADIUS"
					end
					return "V1 " .. fn48(tonumber(tbl18.StealRadius) or 61) .. " RADIUS"
				end
				local Stats = game:GetService("Stats")
				task.spawn(function()
					tick()
					local frameCount = 0
					local sampleStarted = os.clock()
					while frame4.Parent and not fn26() do
					    RunService.RenderStepped:Wait()
					    frameCount += 1
					    local now = os.clock()
					    local elapsed = now - sampleStarted
					    if elapsed >= 0.5 then
					        local fpsVal = math.floor(frameCount / elapsed + 0.5)
					        local ping = 0
					        pcall(function()
					            local network = Stats:FindFirstChild("Network")
					            local serverStats = network and network:FindFirstChild("ServerStatsItem")
					            local dataPing = serverStats and serverStats:FindFirstChild("Data Ping")
					            if dataPing then
					                ping = tonumber(dataPing:GetValue()) or 0
					            end
					        end)
					        instance4.Text = "FPS " .. tostring(fpsVal) .. " PING " .. tostring(math.floor(ping + 0.5)) .. "ms"
					        frameCount = 0
					        sampleStarted = now
					    end
					end
				end)
				local flag26 = nil
				local position = nil
				local position2 = nil
				local v120 = nil
				frame4.InputBegan:Connect(function(input)
					if _G._StrikeUILocked then
						return
					end
					if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
						flag26 = true
						position = input.Position
						position2 = frame4.Position
						v120 = input
					end
				end)
				UserInputService.InputChanged:Connect(function(input)
					if not flag26 then
						return
					end
					if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch and input == v120 then
						local n32 = input.Position - position
						frame4.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n32.X, position2.Y.Scale, position2.Y.Offset + n32.Y)
					end
				end)
				UserInputService.InputEnded:Connect(function(input)
					if not flag26 then
						return
					end
					if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
						return
					end
					flag26 = false
					v120 = nil
					local position3 = frame4.Position
					_G._VlPbPos = { position3.X.Scale, position3.X.Offset, position3.Y.Scale, position3.Y.Offset }
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end)
				local v121 = nil
				local tween_ = nil
				local function fn51()
					textLabel.Text = "0%"
					if edgeBeam then edgeBeam.Visible = false end
					if edgeGlow then edgeGlow.Visible = false end
					if v121 then
						pcall(function()
							v121:Cancel()
						end)
						v121 = nil
					end
					if tween_ then
						pcall(function()
							tween_:Cancel()
						end)
					end
					tween_ = TweenService:Create(frame, TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = UDim2.fromScale(0, 1) })
					tween_:Play()
				end
				_G.StealBar = {
					SetProgress = function(arg)
						local n32 = math.clamp(tonumber(arg) or 0, 0, 1)
						if v121 then
							pcall(function()
								v121:Cancel()
							end)
							v121 = nil
						end
						frame.Size = UDim2.fromScale(n32, 1)
						local acc = typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent or Color3.fromRGB(235, 238, 244)
						frame.BackgroundColor3 = acc
						local showBeam = n32 > 0.015
						if edgeBeam then edgeBeam.Visible = showBeam end
						if edgeGlow then edgeGlow.Visible = showBeam end
						textLabel.Text = math.floor(n32 * 100 + 0.5) .. "%"
					end,
					SetState = function()
					end,
					Reset = function()
						fn51()
					end,
				}
				_G._StrikeRefreshStealBarColor = function(col)
					local acc = typeof(col) == "Color3" and col or (typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent) or Color3.fromRGB(235, 238, 244)
					if frame and frame.Parent then
						frame.BackgroundColor3 = acc
					end
					if uiGradient and uiGradient.Parent then
						uiGradient.Color = ColorSequence.new(Color3.new(1, 1, 1))
					end
					if edgeGlow and edgeGlow.Parent then
						edgeGlow.BackgroundColor3 = acc
					end
					if edgeGlowGrad and edgeGlowGrad.Parent then
						edgeGlowGrad.Color = ColorSequence.new(Color3.new(1, 1, 1))
					end
					if edgeBeam and edgeBeam.Parent then
						edgeBeam.BackgroundColor3 = acc:Lerp(Color3.new(1, 1, 1), 0.32)
					end
					if textLabel and textLabel.Parent then
						textLabel.TextColor3 = acc:Lerp(Color3.fromRGB(255, 255, 255), 0.22)
					end
				end
			end
			local function fn48(arg)
				if _G._StrikeKeyCaptureActive and _G._StrikeKeyCaptureActive() then
					return
				end
				if v100 then
					return
				end
				if arg == Enum.KeyCode.Unknown then
					return
				end
				local strikeInstaResetKey = _G._StrikeInstaResetKey
				if tbl17.InstaReset and tbl17.InstaReset ~= Enum.KeyCode.Unknown and arg == tbl17.InstaReset or strikeInstaResetKey and arg.Name == strikeInstaResetKey then
					if _G.StrikeDoInstaReset then
						_G.StrikeDoInstaReset()
					end
					if _G._StrikeFlashMobileBtn then
						pcall(_G._StrikeFlashMobileBtn, "reset", 0.22)
					end
					return
				end
				if tbl17.AntiDie and tbl17.AntiDie ~= Enum.KeyCode.Unknown and arg == tbl17.AntiDie then
					_G._StrikeAntiDie = not (_G._StrikeAntiDie == true)
					if tbl21.AntiDie then
						pcall(tbl21.AntiDie, _G._StrikeAntiDie)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
					return
				end
				if arg == tbl17.SpeedToggle then
					strikeSpd.Carry()
					if _G._StrikeSyncMobileSpeedBtns then
						pcall(_G._StrikeSyncMobileSpeedBtns)
					end
				elseif arg == tbl17.LaggerToggle or arg == tbl17.LaggerSpeed then
					strikeSpd.Lagger()
					if _G._StrikeSyncMobileSpeedBtns then
						pcall(_G._StrikeSyncMobileSpeedBtns)
					end
				elseif arg == tbl17.NormalSpeed then
					strikeSpd.Normal()
					if _G._StrikeSyncMobileSpeedBtns then
						pcall(_G._StrikeSyncMobileSpeedBtns)
					end
				end
				if arg == tbl17.AutoBat then
					local nextOn = not (_G._VezyBatAimbotOn == true)
					if tbl21.AutoBat then
						tbl21.AutoBat(nextOn)
					elseif batClk then
						batClk(nextOn)
					end
					if _G._StrikeSetMobileBtnState then
						pcall(_G._StrikeSetMobileBtnState, "batLock", _G._VezyBatAimbotOn == true)
					end
					if _G.KRIXSaveNow then
						_G.KRIXSaveNow()
					end
				end
				if tbl17.BatBypass and tbl17.BatBypass ~= Enum.KeyCode.Unknown and arg == tbl17.BatBypass then
					local nextOn = not (_G._StrikeBatBypassOn == true)
					if tbl21.BatBypass then
						tbl21.BatBypass(nextOn)
					elseif nextOn and _G._StrikeStartBatBypass then
						pcall(_G._StrikeStartBatBypass)
					elseif not nextOn and _G._StrikeStopBatBypass then
						pcall(_G._StrikeStopBatBypass)
					end
					if _G._StrikeSetMobileBtnState then
						pcall(_G._StrikeSetMobileBtnState, "batBypass", _G._StrikeBatBypassOn == true)
					end
					if _G.KRIXSaveNow then
						_G.KRIXSaveNow()
					end
				end
				if arg == tbl17.InfiniteJump then
					tbl20.InfiniteJump = not tbl20.InfiniteJump
					if tbl21.InfiniteJump then
						tbl21.InfiniteJump(tbl20.InfiniteJump)
					end
					if tbl20.InfiniteJump then
						vezyEnableInfJump()
					else
						vezyDisableInfJump()
					end
					if _G.KRIXSaveNow then
						_G.KRIXSaveNow()
					end
				end
				if arg == tbl17.DropBrainrot then
					if v91 then
						task.spawn(v91)
					elseif _G._StrikeFlashMobileBtn then
						pcall(_G._StrikeFlashMobileBtn, "drop", 0.22)
					end
				end
				if arg == tbl17.TPDown then
					if _G._StrikeRunTPDown then
						pcall(_G._StrikeRunTPDown, false)
					elseif _G._StrikeFlashMobileBtn then
						pcall(_G._StrikeFlashMobileBtn, "tpDown", 0.045)
					end
				end
			end
			UserInputService.InputBegan:Connect(function(input, gameProcessed)
				if fn26() then
					return
				end
				if gameProcessed then
					return
				end
				if input.UserInputType == Enum.UserInputType.Keyboard then
					fn48(input.KeyCode)
				elseif strikeIsGamepadInput(input) then
					fn48(input.KeyCode)
				end
			end)
			UserInputService.InputEnded:Connect(function(input)
				if fn26() then
					return
				end
				if tbl17.TPDown and tbl17.TPDown ~= Enum.KeyCode.Unknown and input.KeyCode == tbl17.TPDown then
					if _G._StrikeClearMobileFlash then
						pcall(_G._StrikeClearMobileFlash, "tpDown")
					elseif _G._StrikeSetMobileBtnState then
						pcall(_G._StrikeSetMobileBtnState, "tpDown", false, true)
					end
				end
			end)
			print("v LazerDim loaded")
			local function fn49()
				local function strikeApplyUIScale(arg)
					local n32 = (scale or 0.85) * strikeDeviceScale
					scale = math.clamp(arg, 0.5, 2)
					local n33 = scale * strikeDeviceScale
					local function fn50()
						if not frame2 or n32 == n33 then
							return
						end
						local currentCamera = workspace.CurrentCamera
						currentCamera = currentCamera and currentCamera.ViewportSize or Vector2.new(1280, 720)
						local offset = frame2.Size.X.Offset
						local offset2 = frame2.Size.Y.Offset
						if offset <= 0 or offset2 <= 0 then
							return
						end
						local position = frame2.Position
						local n34 = position.X.Offset - offset * (n33 - n32) / 2
						local n35 = position.Y.Offset - offset2 * (n33 - n32) / 2
						local n36 = offset * n33
						local n37 = offset2 * n33
						local n38 = 6 - position.X.Scale * currentCamera.X
						local n39 = 6 - position.Y.Scale * currentCamera.Y
						local n40 = math.clamp(n34, n38, math.max(n38, currentCamera.X - n36 - 8 - position.X.Scale * currentCamera.X))
						local n41 = math.clamp(n35, n39, math.max(n39, currentCamera.Y - n37 - 8 - position.Y.Scale * currentCamera.Y))
						frame2.Position = UDim2.new(position.X.Scale, n40, position.Y.Scale, n41)
					end
					local function fn51(parent)
						if not parent then
							return
						end
						local uiScale2 = parent:FindFirstChildOfClass("UIScale")
						if not uiScale2 then
							uiScale2 = Instance.new("UIScale")
							uiScale2.Parent = parent
						end
						uiScale2.Scale = scale * strikeDeviceScale
					end
					local function fn52()
						fn51(frame2)
						fn50()
						if not v78 then
							return
						end
						if v78:IsDescendantOf(frame2) then
							local uiScale2 = v78:FindFirstChildOfClass("UIScale")
							if uiScale2 then
								uiScale2.Scale = 1
							end
						else
							fn51(v78)
						end
					end
					if frame2 then
						fn52()
					else
						task.spawn(function()
							while true do
								task.wait(0.05)
								if not (frame2 and v78) then
									continue
								end
								break
							end
							fn52()
						end)
					end
				end
				_G._StrikeApplyUIScale = strikeApplyUIScale
				if scale then
					pcall(strikeApplyUIScale, scale)
				end
				local function fn50()
					local str10 = nil
					if isfile and isfile("StrikeHubConfig.json") then
						str10 = "StrikeHubConfig.json"
					end
					if not str10 then
						return
					end
					local ok, result = pcall(function()
						return HttpService:JSONDecode(readfile(str10))
					end)
					if not ok or not result then
						warn("[StrikeHub] loadConfig failed to decode: " .. tostring(result))
						return
					end
					print("[StrikeHub] Config loaded from " .. str10)
					baseNormal = 59.5
					baseCarry = 28.5
					if result.laggerSpeed then
						laggerSpeed = result.laggerSpeed
					end
					if result.fovValue then
						fovValue = result.fovValue
					end
					local uiScalePercent = result.uiScalePercent
					local flag26
					if uiScalePercent then
						local v116 = "number"
						flag26 = type(result.uiScalePercent) == v116
					else
						flag26 = uiScalePercent
					end
					if flag26 then
						local n32 = math.clamp(result.uiScalePercent / 100, 0.5, 2)
						scale = n32
						strikeApplyUIScale(n32)
					else
						scale = 0.85
						strikeApplyUIScale(0.85)
					end
					local mobileBtnScale = result.mobileBtnScale
					if mobileBtnScale then
						local v116 = "number"
						mobileBtnScale = type(result.mobileBtnScale) == v116
					end
					if mobileBtnScale then
						_G._StrikeMobileBtnScale = math.clamp(result.mobileBtnScale, 0.7, 2)
						if _G._StrikeApplyMobileBtnScale then
							pcall(_G._StrikeApplyMobileBtnScale, _G._StrikeMobileBtnScale)
						end
						if _G._StrikeRefreshMobileBtnSizeButtons then
							pcall(_G._StrikeRefreshMobileBtnSizeButtons)
						end
					end
					do
						local loadedAimMode = type(result.batAimbotMode) == "string" and result.batAimbotMode:upper() or ""
						_G._VezyBatAimbotMode = (loadedAimMode == "V2") and "V2" or "V1"
						if _G._StrikeRefreshAimbotModeBtns then
							pcall(_G._StrikeRefreshAimbotModeBtns)
						end
					end
					if result.customFOVOn ~= nil then
						if tbl21.CustomFOV then
							pcall(tbl21.CustomFOV, result.customFOVOn, true)
						end
						if result.customFOVOn then
							if _G.VezyEnableFOV then
								pcall(_G.VezyEnableFOV)
							end
						elseif _G.VezyDisableFOV then
							pcall(_G.VezyDisableFOV)
						end
					end
					if result.autoBatKey and Enum.KeyCode[result.autoBatKey] then
						tbl17.AutoBat = Enum.KeyCode[result.autoBatKey]
					end
					if result.speedToggleKey and Enum.KeyCode[result.speedToggleKey] then
						tbl17.SpeedToggle = Enum.KeyCode[result.speedToggleKey]
					end
					if result.laggerToggleKey and Enum.KeyCode[result.laggerToggleKey] then
						tbl17.LaggerToggle = Enum.KeyCode[result.laggerToggleKey]
					end
					if result.infiniteJumpKey and Enum.KeyCode[result.infiniteJumpKey] then
						tbl17.InfiniteJump = Enum.KeyCode[result.infiniteJumpKey]
					end
					if result.uiToggle and Enum.KeyCode[result.uiToggle] then
						tbl17.UIToggle = Enum.KeyCode[result.uiToggle]
					end
					tbl18.StealRadius = 61
					tbl18.StealDuration = 1.3
					tbl18.TriggerRadius = 14
					tbl19.STEAL_RADIUS = 61
					tbl19.STEAL_DURATION = 1.3
					tbl19.TRIGGER_RADIUS = 14
					if result.antiRagdoll ~= nil then
						tbl20.AntiRagdoll = result.antiRagdoll
					end
					if result.autoStealEnabled ~= nil then
						tbl20.AutoSteal = result.autoStealEnabled
						tbl18.AutoStealEnabled = result.autoStealEnabled
					else
						tbl20.AutoSteal = false
						tbl18.AutoStealEnabled = false
					end
					if result.infiniteJump ~= nil then
						tbl20.InfiniteJump = result.infiniteJump
					end
					if result.optimizer ~= nil then
						tbl20.Optimizer = result.optimizer
					end
					if result.unwalk ~= nil then
						tbl20.Unwalk = result.unwalk
					end
					if result.removeAccessories ~= nil then
						tbl20.RemoveAccessories = result.removeAccessories
					end
					if result.galaxyGravity then
						tbl19.GalaxyGravityPercent = result.galaxyGravity
					end
					if result.hopPower then
						tbl19.HOP_POWER = result.hopPower
					end
					if result.dropBrainrotKey and Enum.KeyCode[result.dropBrainrotKey] then
						tbl17.DropBrainrot = Enum.KeyCode[result.dropBrainrotKey]
					end
					if result.tpDownKey and Enum.KeyCode[result.tpDownKey] then
						tbl17.TPDown = Enum.KeyCode[result.tpDownKey]
					end
					if result.laggerSpeedKey and Enum.KeyCode[result.laggerSpeedKey] then
						tbl17.LaggerSpeed = Enum.KeyCode[result.laggerSpeedKey]
					end
					if result.desyncSpeedKey and Enum.KeyCode[result.desyncSpeedKey] then
						tbl17.DesyncSpeed = Enum.KeyCode[result.desyncSpeedKey]
					end
					if result.normalSpeedKey and Enum.KeyCode[result.normalSpeedKey] then
						tbl17.NormalSpeed = Enum.KeyCode[result.normalSpeedKey]
					end
					if result.laggerSpeedNormal then
						strikeSpd.SetMethodValue("LaggerSpeed_Normal", result.laggerSpeedNormal)
					end
					if result.laggerSpeedCarry then
						strikeSpd.SetMethodValue("LaggerSpeed_Carry", result.laggerSpeedCarry)
					end
					if result.desyncSpeedNormal then
						strikeSpd.SetMethodValue("DesyncSpeed_Normal", result.desyncSpeedNormal)
					end
					if result.desyncSpeedCarry then
						strikeSpd.SetMethodValue("DesyncSpeed_Carry", result.desyncSpeedCarry)
					end
					if result.normalSpeedPresetNormal then
						strikeSpd.SetMethodValue("NormalSpeed_Normal", result.normalSpeedPresetNormal)
					end
					if result.normalSpeedPresetCarry then
						strikeSpd.SetMethodValue("NormalSpeed_Carry", result.normalSpeedPresetCarry)
					end
					if result.tpDownOffset then
						n31 = result.tpDownOffset
					end
					if result.autoTpDown ~= nil then
						_G._StrikeAutoTPDownEnabled = result.autoTpDown
						if tbl21.AutoTPDown then
							pcall(tbl21.AutoTPDown, result.autoTpDown)
						end
					end
					if result.autoTpDownY and type(result.autoTpDownY) == "number" then
						_G._StrikeAutoTPDownHeightTrigger = result.autoTpDownY
						if tbl21.AutoTPDownY then
							pcall(tbl21.AutoTPDownY, result.autoTpDownY)
						end
					end
					strikeSpd.Refresh()
					task.spawn(function()
						task.wait(0.8)
						if result.autoStealEnabled ~= nil then
							tbl20.AutoSteal = result.autoStealEnabled
							tbl18.AutoStealEnabled = result.autoStealEnabled
							if _G._KRIXAutoStealSet then
								_G._KRIXAutoStealSet(result.autoStealEnabled)
							end
							if result.autoStealEnabled then
								v79()
							end
						end
						if result.antiRagdoll ~= nil then
							tbl20.AntiRagdoll = result.antiRagdoll
							if tbl21.AntiRagdoll then
								tbl21.AntiRagdoll(result.antiRagdoll)
							end
							if result.antiRagdoll then
								v81()
							end
						end
						if result.infiniteJump ~= nil then
							tbl20.InfiniteJump = result.infiniteJump
							if tbl21.InfiniteJump then
								tbl21.InfiniteJump(result.infiniteJump)
							end
							if result.infiniteJump then
								task.spawn(function()
									for i = 1, 20 do
										if not (localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")) then
											task.wait(0.2)
											continue
										end
										break
									end
									pcall(vezyEnableInfJump)
								end)
							end
						end
						if result.optimizer ~= nil then
							tbl20.Optimizer = result.optimizer
							if tbl21.Optimizer then
								tbl21.Optimizer(result.optimizer)
							end
							if result.optimizer and type(_G._AdaptStartAntiLag) == "function" then
								pcall(_G._AdaptStartAntiLag)
							end
						end
						if result.unwalk ~= nil then
							tbl20.Unwalk = result.unwalk
							if tbl21.Unwalk then
								tbl21.Unwalk(result.unwalk)
							end
							if result.unwalk then
								fn27()
							end
						end
						if result.removeAccessories ~= nil then
							tbl20.RemoveAccessories = result.removeAccessories
							if tbl21.RemoveAccessories then
								tbl21.RemoveAccessories(result.removeAccessories)
							end
							if result.removeAccessories and type(_G._AdaptStartVisualStrip) == "function" then
								pcall(_G._AdaptStartVisualStrip)
							end
						end
						if result.ultraMode ~= nil then
							flag18 = result.ultraMode
							if tbl21.UltraMode then
								tbl21.UltraMode(result.ultraMode)
							end
							if result.ultraMode and type(_G._StrikeStartShinyGraphics) == "function" then
								pcall(_G._StrikeStartShinyGraphics)
							end
						end
						if result.harderHitAnim ~= nil then
							flag20 = result.harderHitAnim
							if tbl21.HarderHitAnim then
								tbl21.HarderHitAnim(result.harderHitAnim)
							end
							flag20 = false
						end
						if result.fastestSteal ~= nil then
							fastestSteal = result.fastestSteal
							if tbl21.FastestSteal then
								tbl21.FastestSteal(result.fastestSteal)
							end
						end
						if result.autoSwing ~= nil then
							flag15 = result.autoSwing
							_G._VezyAutoSwingEnabled = result.autoSwing
							if tbl21.AutoSwing then
								tbl21.AutoSwing(result.autoSwing)
							end
						end
						if result.tpAutoEnabled ~= nil then
							tpAutoEnabled = result.tpAutoEnabled
							if tbl21.AutoTP then
								tbl21.AutoTP(result.tpAutoEnabled)
							end
							if result.tpAutoEnabled then
								task.spawn(v97)
							end
						end
						if result.brainrotReturnLeft ~= nil then
							flag22 = result.brainrotReturnLeft
							if tbl21.BrainrotL then
								tbl21.BrainrotL(result.brainrotReturnLeft)
							end
							if _G.V7BRSetters and _G.V7BRSetters.left then
								_G.V7BRSetters.left(result.brainrotReturnLeft)
							end
						end
						if result.brainrotReturnRight ~= nil then
							flag23 = result.brainrotReturnRight
							if tbl21.BrainrotR then
								tbl21.BrainrotR(result.brainrotReturnRight)
							end
							if _G.V7BRSetters and _G.V7BRSetters.right then
								_G.V7BRSetters.right(result.brainrotReturnRight)
							end
						end
						if result.tpMode and (result.tpMode == "Manuel" or result.tpMode == "Semi" or result.tpMode == "Medusa") then
							str9 = result.tpMode
						end
						if result.stretchRez ~= nil then
							flag21 = result.stretchRez
							if tbl21.StretchRez then
								tbl21.StretchRez(result.stretchRez)
							end
							if result.stretchRez then
								if _G._StrikeEnableStretchRez then
									_G._StrikeEnableStretchRez()
								end
							end
						end
						if result.desyncEnabled ~= nil then
							flag16 = result.desyncEnabled
							if tbl21.Desync then
								tbl21.Desync(result.desyncEnabled)
							end
							if _G._StrikeApplyDesync then
								_G._StrikeApplyDesync(result.desyncEnabled)
							end
						end
						if result.autoBatEnabled ~= nil then
							flag14 = result.autoBatEnabled
							if tbl21.AutoBat then
								tbl21.AutoBat(result.autoBatEnabled)
							end
						end
						if result.instaResetKey then
							_G._StrikeInstaResetKey = result.instaResetKey
						end
						if result.jumpMode then
							local jm = result.jumpMode
							if jm == "Single" or jm == "single" or jm == "manual" or jm == "MANUAL" or jm == "TAP" then
								jm = "Manual"
							elseif jm == "hold" or jm == "HOLD" then
								jm = "Hold"
							end
							_G._VezyJumpMode = jm
							if _G._StrikeSyncInfiniteJumpMode then
								pcall(_G._StrikeSyncInfiniteJumpMode, jm)
							end
						end
						if result.dropType then
							if result.dropType == "Fling" or result.dropType == "Stand Drop" or result.dropType == "STAND" then
								_G._StrikeDropType = "Fling"
							else
								_G._StrikeDropType = "Jump Drop"
							end
							if _G._StrikeRefreshDropType then
								pcall(_G._StrikeRefreshDropType)
							end
						end
						_G._VezyCustomFontOn = false
						if result.stretchFOV then
							_G._VezyStretchFOV = result.stretchFOV
						end
						if result.hitDist and type(result.hitDist) == "number" then
							_G._VezyHitDist = result.hitDist
						end
						if result.batAimbotOn ~= nil then
							_G._VezyBatAimbotOn = result.batAimbotOn
							if result.batAimbotOn then
								task.delay(0.5, function()
									if _G.VezyStartBatAimbotDispatch then
										pcall(_G.VezyStartBatAimbotDispatch)
									elseif _G.VezyStartBatAimbot then
										pcall(_G.VezyStartBatAimbot)
									end
								end)
							end
						end
						if result.aimbotSpeed and type(result.aimbotSpeed) == "number" then
							_G._VezyBatAimbotSpeed = result.aimbotSpeed
							if _G._VezyAimbotSpeedInputRef then
								pcall(function()
									_G._VezyAimbotSpeedInputRef.Text = tostring(result.aimbotSpeed)
								end)
							end
						end
						local btnOpacity = result.btnOpacity
						if btnOpacity then
							local v116 = "number"
							btnOpacity = type(result.btnOpacity) == v116
						end
						if btnOpacity then
							_G._VezyBtnOpacity = result.btnOpacity
						end
						if result.bgOpacity and type(result.bgOpacity) == "number" then
							_G._VezyBgOpacity = result.bgOpacity
							if _G._VezyBgImageRef then
								_G._VezyBgImageRef.ImageTransparency = 1 - result.bgOpacity
							end
						end
						if result.bgImageId and type(result.bgImageId) == "string" then
							_G._VezyBgImageId = result.bgImageId
							task.delay(0.3, function()
								if _G.VezySetBgImage then
									pcall(_G.VezySetBgImage, result.bgImageId)
								end
								if _G.VezySyncBgPicker then
									pcall(_G.VezySyncBgPicker)
								end
							end)
						end
						if result.uiLocked ~= nil then
							_G._StrikeUILocked = result.uiLocked
							task.delay(0.5, function()
								if tbl21.LockUI then
									pcall(tbl21.LockUI, result.uiLocked)
								end
							end)
						end
						_G._VezyHideSideBtns = false
						if _G._StrikeApplyHideMobile then
							task.delay(0.5, function()
								pcall(_G._StrikeApplyHideMobile)
							end)
						end
						if result.customSky and type(result.customSky) == "string" then
							local skyName = result.customSky
							if skyName:lower() == "off" or skyName:lower() == "none" or skyName == "" then
								skyName = "None"
							end
							_G._VezyCustomSkyMode = skyName
							task.delay(0.5, function()
								if _G.VezyApplyCustomSky then
									pcall(_G.VezyApplyCustomSky, skyName)
								end
							end)
						end
						if result.controllerBinds and type(result.controllerBinds) == "table" then
							_G._StrikeControllerBinds = _G._StrikeControllerBinds or {}
							for k, controllerBind in pairs(result.controllerBinds) do
								if type(controllerBind) == "string" and Enum.KeyCode[controllerBind] then
									_G._StrikeControllerBinds[k] = Enum.KeyCode[controllerBind]
								end
							end
						end
						local mobileBtnPos = result.mobileBtnPos
						local flag27
						if mobileBtnPos then
							local v116 = "table"
							flag27 = type(result.mobileBtnPos) == v116
						else
							flag27 = mobileBtnPos
						end
						if flag27 and result.mobileBtnLayout == _G._StrikeMobileLayoutVersion then
							_G._VezyMobileBtnPos = result.mobileBtnPos
							task.delay(0.3, function()
								if _G._StrikeRefreshMobileButtons then
									pcall(_G._StrikeRefreshMobileButtons)
								end
							end)
						end
						task.delay(0.5, function()
							if _G.VezySetBtnOpacity and _G._VezyBtnOpacity then
								pcall(_G.VezySetBtnOpacity, _G._VezyBtnOpacity)
							end
						end)
						if _G._StrikeRefreshDuelLaggerKey then
							pcall(_G._StrikeRefreshDuelLaggerKey)
						end
						if _G._StrikeRefreshInstaResetKey then
							pcall(_G._StrikeRefreshInstaResetKey)
						end
						if v94 then
							v94.Text = string.format("%.2f", tbl18.StealDuration)
						end
						if v102 then
							v102.Text = tostring(baseNormal)
						end
						if v103 then
							v103.Text = tostring(baseCarry)
						end
						if v104 then
							v104.Text = tostring(laggerSpeed)
						end
						local function fn51(arg)
							return arg == math.floor(arg) and tostring(math.floor(arg)) or string.format("%.1f", arg)
						end
						if v106 then
							v106.Text = fn51(_G.LaggerSpeed_Normal)
						end
						if v105 then
							v105.Text = fn51(_G.LaggerSpeed_Carry)
						end
						if v108 then
							v108.Text = fn51(_G.DesyncSpeed_Normal)
						end
						if v107 then
							v107.Text = fn51(_G.DesyncSpeed_Carry)
						end
						if v110 then
							v110.Text = fn51(_G.NormalSpeed_Normal)
						end
						if v109 then
							v109.Text = fn51(_G.NormalSpeed_Carry)
						end
						for k, v116 in pairs(tbl25) do
							if tbl17[k] and v116 and v116.Parent then
								v116.Text = _G._StrikeKeyName(tbl17[k])
							end
						end
					end)
				end
				fn50("Speed")
				task.spawn(function()
					for _, v116 in ipairs({ 0.3, 0.8, 2, 3, 5 }) do
						task.wait(v116)
						pcall(function()
							for k, v117 in pairs(tbl25) do
								if tbl17[k] and v117 and v117.Parent then
									v117.Text = _G._StrikeKeyName(tbl17[k])
								end
							end
							if _G._StrikeRefreshDuelLaggerKey then
								pcall(_G._StrikeRefreshDuelLaggerKey)
							end
							if _G._StrikeRefreshInstaResetKey then
								pcall(_G._StrikeRefreshInstaResetKey)
							end
						end)
					end
				end)
				task.spawn(function()
					for _, v116 in ipairs({ 0.3, 0.8, 1.5, 3, 5 }) do
						task.wait(v116)
						if _G.VezySetBtnOpacity then
							pcall(_G.VezySetBtnOpacity, _G._VezyBtnOpacity or 0.5)
						end
						if _G.VezySetBgOpacity then
							pcall(_G.VezySetBgOpacity, _G._VezyBgOpacity or 1)
						end
						if _G._VezyBgImageId and _G._VezyBgImageId ~= "" and _G.VezySetBgImage then
							pcall(_G.VezySetBgImage, _G._VezyBgImageId)
						end
					end
				end)
			end
			fn49()
		end
		fn35()
	end
end
do
	do
		do
			do
				local function fn32()
					local UserInputService2 = game:GetService("UserInputService")
					local TweenService2 = game:GetService("TweenService")
					local CoreGui = game:GetService("CoreGui")
					local Players2 = game:GetService("Players")
					game:GetService("HttpService")
					local flag19 = false
					local function fn33(arg)
						flag19 = arg and true or false
					end
					local flag20 = false
					local y = Enum.KeyCode.Y
					local flag21 = false
					local v94 = nil
					local udim2 = UDim2.new(0, 20, 1, -195)
					local function fn34()
						pcall(function()
							local tbl24 = {}
							for k, v95 in pairs({
								hotkey = y.Name,
								winX = udim2.X.Offset,
								winY = udim2.Y.Offset,
								winXS = udim2.X.Scale,
								winYS = udim2.Y.Scale,
							}) do
								table.insert(tbl24, "\"" .. k .. "\":" .. (type(v95) == "string" and "\"" .. v95 .. "\"" or tostring(v95)))
							end
							writefile("StrikeDesync_settings.json", "{" .. table.concat(tbl24, ",") .. "}")
						end)
					end
					local function fn35()
						pcall(function()
							local ok, result = pcall(readfile, "StrikeDesync_settings.json")
							if not ok or not result or result == "" then
								return
							end
							local function fn36(arg)
								local match = arg:match("^%s*(.-)%s*$")
								if match:sub(1, 1) == "\"" then
									return match:sub(2, -2)
								end
								return tonumber(match)
							end
							for match, match2 in result:gmatch("\"([^\"]+)\"%s*:%s*(\"?[^\",}]+\"?)") do
								local v95 = fn36(match2)
								local flag22 = match == "hotkey"
								if flag22 then
									local v96 = "string"
									flag22 = type(v95) == v96
								end
								if flag22 then
									local v96 = Enum.KeyCode[v95]
									if v96 then
										y = v96
									end
								elseif match == "winX" then
									udim2 = UDim2.new(udim2.X.Scale, v95, udim2.Y.Scale, udim2.Y.Offset)
								elseif match == "winY" then
									udim2 = UDim2.new(udim2.X.Scale, udim2.X.Offset, udim2.Y.Scale, v95)
								elseif match == "winXS" then
									udim2 = UDim2.new(v95, udim2.X.Offset, udim2.Y.Scale, udim2.Y.Offset)
								elseif match == "winYS" then
									udim2 = UDim2.new(udim2.X.Scale, udim2.X.Offset, v95, udim2.Y.Offset)
								end
							end
						end)
					end
					fn35()
					local function fn36()
					end
					local function fn37(arg, arg2)
						if arg then
							flag21 = true
							fn36()
							if arg2 then
								tween(arg2, 0.25, {
									BackgroundColor3 = Color3.fromRGB(235, 235, 235),
									TextColor3 = Color3.fromRGB(0, 0, 0),
								})
								arg2.Text = "UNWALK: ON"
							end
						else
							flag21 = false
							if v94 then
								v94:Disconnect()
								v94 = nil
							end
							if arg2 then
								tween(arg2, 0.25, {
									BackgroundColor3 = Color3.fromRGB(35, 35, 35),
									TextColor3 = Color3.fromRGB(240, 240, 240),
								})
								arg2.Text = "UNWALK: OFF"
							end
						end
					end
					local fn38 = nil
					local function fn39()
						local krixDesyncUI = CoreGui:FindFirstChild("KrixDesyncUI")
						if krixDesyncUI then
							krixDesyncUI:Destroy()
						end
						local screenGui = Instance.new("ScreenGui")
						screenGui.Name = "KrixDesyncUI"
						screenGui.IgnoreGuiInset = true
						if _G._StrikeMountOnTop then
							_G._StrikeMountOnTop(screenGui, 1000002)
						else
							screenGui.ResetOnSpawn = false
							screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							screenGui.Parent = CoreGui
						end
						local color2 = Color3.fromRGB(10, 10, 10)
						local color3 = Color3.fromRGB(22, 22, 22)
						local color4 = Color3.fromRGB(30, 30, 30)
						local color5 = Color3.fromRGB(220, 220, 220)
						local color6 = Color3.fromRGB(100, 100, 100)
						local color7 = Color3.fromRGB(35, 35, 35)
						local color8 = Color3.fromRGB(245, 245, 245)
						local color9 = Color3.fromRGB(150, 150, 200)
						local color10 = Color3.fromRGB(110, 110, 110)
						local color11 = Color3.fromRGB(45, 45, 45)
						local frame = Instance.new("Frame", screenGui)
						frame.Size = UDim2.new(0, 230, 0, 200)
						frame.Position = udim2
						frame.BackgroundColor3 = color2
						frame.BorderSizePixel = 0
						frame.Active = true
						frame.ClipsDescendants = false
						frame.Visible = false
						Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
						local uiGradient = Instance.new("UIGradient", frame)
						local new = ColorSequenceKeypoint.new
						local v95 = 1
						local color12 = Color3.fromRGB
						local v96 = 6
						local v97 = 6
						uiGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(18, 22, 18)), new(v95, color12(8, v96, v97)) })
						uiGradient.Rotation = 135
						local uiStroke = Instance.new("UIStroke", frame)
						uiStroke.Thickness = 1.2
						uiStroke.Transparency = 0.25
						uiStroke.Color = color5
						uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
						local uiGradient2 = Instance.new("UIGradient", uiStroke)
						local colorSequence = ColorSequence.new
						local tbl24 = {}
						local v98 = ColorSequenceKeypoint.new(0, color7)
						local v99 = ColorSequenceKeypoint.new(0.3, color6)
						local v100 = ColorSequenceKeypoint.new(0.5, color5)
						local v101 = ColorSequenceKeypoint.new(0.7, color6)
						local new2 = ColorSequenceKeypoint.new
						tbl24[1] = v98
						tbl24[2] = v99
						tbl24[3] = v100
						tbl24[4] = v101
						do
							local values = table.pack(new2(1, color7))
							table.move(values, 1, values.n, 5, tbl24)
						end
						uiGradient2.Color = colorSequence(tbl24)
						local imageLabel = Instance.new("ImageLabel", frame)
						imageLabel.Size = UDim2.new(1, 24, 1, 24)
						imageLabel.Position = UDim2.new(0, -12, 0, -12)
						imageLabel.BackgroundTransparency = 1
						imageLabel.Image = "rbxassetid://5028857084"
						imageLabel.ImageColor3 = color5
						imageLabel.ImageTransparency = 0.85
						imageLabel.ScaleType = Enum.ScaleType.Slice
						imageLabel.SliceCenter = Rect.new(24, 24, 276, 276)
						imageLabel.ZIndex = 0
						imageLabel.ImageTransparency = 0.85
						imageLabel.ImageColor3 = color5
						local frame2 = Instance.new("Frame", frame)
						frame2.Size = UDim2.new(1, 0, 0, 36)
						frame2.BackgroundTransparency = 1
						local textButton = Instance.new("TextButton", frame2)
						textButton.Size = UDim2.new(1, 0, 1, 0)
						textButton.BackgroundTransparency = 1
						textButton.Text = ""
						textButton.AutoButtonColor = false
						textButton.ZIndex = 2
						local imageLabel2 = Instance.new("ImageLabel", frame2)
						imageLabel2.Size = UDim2.new(0, 18, 0, 22)
						imageLabel2.Position = UDim2.new(0, 8, 0.5, -9)
						imageLabel2.BackgroundTransparency = 1
						imageLabel2.Image = "rbxassetid://139397937948846"
						imageLabel2.ScaleType = Enum.ScaleType.Fit
						imageLabel2.ZIndex = 3
						local uiStroke2 = Instance.new("UIStroke", imageLabel2)
						uiStroke2.Color = color5
						uiStroke2.Thickness = 0
						uiStroke2.Transparency = 1
						local textLabel = Instance.new("TextLabel", frame2)
						textLabel.Size = UDim2.new(1, -70, 1, 0)
						textLabel.Position = UDim2.new(0, 30, 0, 0)
						textLabel.BackgroundTransparency = 1
						textLabel.Text = "DESYNC"
						textLabel.Font = Enum.Font.GothamBlack
						textLabel.TextSize = 13
						textLabel.TextColor3 = color8
						textLabel.TextXAlignment = Enum.TextXAlignment.Left
						textLabel.ZIndex = 3
						local uiGradient3 = Instance.new("UIGradient", textLabel)
						local colorSequence2 = ColorSequence.new
						local tbl25 = {}
						local v102 = ColorSequenceKeypoint.new(0, color5)
						local v103 = ColorSequenceKeypoint.new(0.5, color8)
						local new3 = ColorSequenceKeypoint.new
						local v104 = 1
						tbl25[1] = v102
						tbl25[2] = v103
						do
							local values = table.pack(new3(v104, color5))
							table.move(values, 1, values.n, 3, tbl25)
						end
						uiGradient3.Color = colorSequence2(tbl25)
						local textButton2 = Instance.new("TextButton", frame2)
						textButton2.Size = UDim2.new(0, 20, 0, 20)
						textButton2.Position = UDim2.new(1, -28, 0.5, -10)
						textButton2.BackgroundColor3 = color3
						textButton2.Text = "—"
						textButton2.TextColor3 = color9
						textButton2.Font = Enum.Font.GothamBold
						textButton2.TextSize = 12
						textButton2.AutoButtonColor = false
						textButton2.BorderSizePixel = 0
						textButton2.ZIndex = 3
						Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 5)
						local flag22 = false
						local position = nil
						local position2 = nil
						textButton.InputBegan:Connect(function(input)
							if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
								flag22 = true
								position = input.Position
								position2 = frame.Position
							end
						end)
						textButton.InputEnded:Connect(function(input)
							if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
								if flag22 then
									flag22 = false
									fn34()
								end
							end
						end)
						UserInputService2.InputChanged:Connect(function(input)
							if flag22 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
								local n32 = input.Position - position
								udim2 = UDim2.new(position2.X.Scale, position2.X.Offset + n32.X, position2.Y.Scale, position2.Y.Offset + n32.Y)
								frame.Position = udim2
							end
						end)
						local frame3 = Instance.new("Frame", frame)
						frame3.Size = UDim2.new(1, -24, 0, 30)
						frame3.Position = UDim2.new(0, 12, 0, 44)
						frame3.BackgroundColor3 = color3
						frame3.BorderSizePixel = 0
						Instance.new("UICorner", frame3).CornerRadius = UDim.new(0, 6)
						local uiStroke3 = Instance.new("UIStroke", frame3)
						uiStroke3.Color = color11
						uiStroke3.Thickness = 1
						uiStroke3.Transparency = 0.55
						local frame4 = Instance.new("Frame", frame3)
						frame4.Size = UDim2.new(0, 6, 0, 6)
						frame4.Position = UDim2.new(0, 12, 0.5, -3)
						frame4.BackgroundColor3 = color10
						frame4.BorderSizePixel = 0
						Instance.new("UICorner", frame4).CornerRadius = UDim.new(1, 0)
						local textLabel2 = Instance.new("TextLabel", frame3)
						textLabel2.Size = UDim2.new(0.6, -22, 1, 0)
						textLabel2.Position = UDim2.new(0, 24, 0, 0)
						textLabel2.BackgroundTransparency = 1
						textLabel2.Text = "Inactive"
						textLabel2.Font = Enum.Font.GothamBold
						textLabel2.TextSize = 11
						textLabel2.TextColor3 = color9
						textLabel2.TextXAlignment = Enum.TextXAlignment.Left
						local textLabel3 = Instance.new("TextLabel", frame3)
						textLabel3.Size = UDim2.new(0.4, -10, 1, 0)
						textLabel3.Position = UDim2.new(0.6, 0, 0, 0)
						textLabel3.BackgroundTransparency = 1
						textLabel3.Text = "[" .. y.Name .. "]"
						textLabel3.Font = Enum.Font.GothamBold
						textLabel3.TextSize = 10
						textLabel3.TextColor3 = color5
						textLabel3.TextXAlignment = Enum.TextXAlignment.Right
						local textButton3 = Instance.new("TextButton", frame)
						textButton3.Size = UDim2.new(1, -24, 0, 34)
						textButton3.Position = UDim2.new(0, 12, 0, 82)
						textButton3.BackgroundColor3 = color3
						textButton3.Text = "ACTIVATE"
						textButton3.Font = Enum.Font.GothamBlack
						textButton3.TextSize = 12
						textButton3.TextColor3 = color8
						textButton3.AutoButtonColor = false
						textButton3.BorderSizePixel = 0
						Instance.new("UICorner", textButton3).CornerRadius = UDim.new(0, 8)
						local uiStroke4 = Instance.new("UIStroke", textButton3)
						uiStroke4.Color = color6
						uiStroke4.Thickness = 1.2
						uiStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
						uiStroke4.Transparency = 0.4
						local instance = Instance.new("TextButton", frame)
						instance.Size = UDim2.new(1, -24, 0, 28)
						instance.Position = UDim2.new(0, 12, 0, 124)
						instance.BackgroundColor3 = color3
						instance.Text = "UNWALK    OFF"
						instance.Font = Enum.Font.GothamBold
						instance.TextSize = 10
						instance.TextColor3 = color9
						instance.AutoButtonColor = false
						instance.BorderSizePixel = 0
						Instance.new("UICorner", instance).CornerRadius = UDim.new(0, 6)
						local uiStroke5 = Instance.new("UIStroke", instance)
						uiStroke5.Color = color11
						uiStroke5.Thickness = 1
						uiStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
						uiStroke5.Transparency = 0.55
						local frame5 = Instance.new("Frame", frame)
						frame5.Size = UDim2.new(1, -24, 0, 24)
						frame5.Position = UDim2.new(0, 12, 0, 160)
						frame5.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
						frame5.BorderSizePixel = 0
						Instance.new("UICorner", frame5).CornerRadius = UDim.new(0, 6)
						local instance2 = Instance.new("UIStroke", frame5)
						instance2.Color = color11
						instance2.Thickness = 1
						instance2.Transparency = 0.6
						local textLabel4 = Instance.new("TextLabel", frame5)
						textLabel4.Size = UDim2.new(0.6, 0, 1, 0)
						textLabel4.Position = UDim2.new(0, 10, 0, 0)
						textLabel4.BackgroundTransparency = 1
						textLabel4.Text = "Hotkey"
						textLabel4.Font = Enum.Font.Gotham
						textLabel4.TextSize = 9
						textLabel4.TextColor3 = color10
						textLabel4.TextXAlignment = Enum.TextXAlignment.Left
						local textButton4 = Instance.new("TextButton", frame5)
						textButton4.Size = UDim2.new(0, 50, 0, 18)
						textButton4.Position = UDim2.new(1, -56, 0.5, -9)
						textButton4.BackgroundColor3 = color3
						textButton4.Text = y.Name
						textButton4.Font = Enum.Font.GothamBold
						textButton4.TextSize = 9
						textButton4.TextColor3 = color5
						textButton4.AutoButtonColor = false
						textButton4.BorderSizePixel = 0
						Instance.new("UICorner", textButton4).CornerRadius = UDim.new(0, 4)
						local uiStroke6 = Instance.new("UIStroke", textButton4)
						uiStroke6.Color = color6
						uiStroke6.Thickness = 1
						uiStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
						uiStroke6.Transparency = 0.4
						textButton4.MouseButton1Click:Connect(function()
							flag20 = true
							textButton4.Text = "..."
							tween(uiStroke6, 0.2, { Color = color8, Transparency = 0.1, Thickness = 2 })
						end)
						fn38 = function()
							if flag19 then
								tween(frame4, 0.25, { BackgroundColor3 = color5 })
								tween(textLabel2, 0.25, { TextColor3 = color8 })
								textLabel2.Text = "Active"
								tween(textButton3, 0.25, { BackgroundColor3 = color6, TextColor3 = color8 })
								tween(uiStroke4, 0.25, { Color = color5, Transparency = 0.15 })
								tween(uiStroke3, 0.25, { Color = color5, Transparency = 0.4 })
								textButton3.Text = "DEACTIVATE"
								tween(uiStroke2, 0.25, { Transparency = 0.3 })
							else
								tween(frame4, 0.25, { BackgroundColor3 = color10 })
								tween(textLabel2, 0.25, { TextColor3 = color9 })
								textLabel2.Text = "Inactive"
								tween(textButton3, 0.25, { BackgroundColor3 = color3, TextColor3 = color8 })
								tween(uiStroke4, 0.25, { Color = color6, Transparency = 0.4 })
								tween(uiStroke3, 0.25, { Color = color11, Transparency = 0.5 })
								textButton3.Text = "ACTIVATE"
								tween(uiStroke2, 0.25, { Transparency = 0.55 })
							end
						end
						textButton3.MouseButton1Click:Connect(function()
							fn33(not flag19)
							if fn38 then
								fn38()
							end
						end)
						instance.MouseButton1Click:Connect(function()
							local flag23 = not flag21
							fn37(flag23, nil)
							if flag23 then
								tween(instance, 0.25, { BackgroundColor3 = color6, TextColor3 = color8 })
								tween(uiStroke5, 0.25, { Color = color5, Transparency = 0.25 })
								instance.Text = "UNWALK    ON"
							else
								tween(instance, 0.25, { BackgroundColor3 = color3, TextColor3 = color9 })
								tween(uiStroke5, 0.25, { Color = color11, Transparency = 0.55 })
								instance.Text = "UNWALK    OFF"
							end
						end)
						textButton3.MouseEnter:Connect(function()
							if not flag19 then
								tween(textButton3, 0.15, { BackgroundColor3 = color4 })
							end
						end)
						textButton3.MouseLeave:Connect(function()
							if not flag19 then
								tween(textButton3, 0.25, { BackgroundColor3 = color3 })
							end
						end)
						instance.MouseEnter:Connect(function()
							if not flag21 then
								tween(instance, 0.15, { BackgroundColor3 = color4 })
							end
						end)
						instance.MouseLeave:Connect(function()
							if not flag21 then
								tween(instance, 0.15, { BackgroundColor3 = color3 })
							end
						end)
						textButton2.MouseEnter:Connect(function()
							tween(textButton2, 0.15, { BackgroundColor3 = color4 })
						end)
						textButton2.MouseLeave:Connect(function()
							tween(textButton2, 0.15, { BackgroundColor3 = color3 })
						end)
						textButton4.MouseEnter:Connect(function()
							tween(textButton4, 0.15, { BackgroundColor3 = color4 })
						end)
						textButton4.MouseLeave:Connect(function()
							tween(textButton4, 0.15, { BackgroundColor3 = color3 })
						end)
						frame.Size = UDim2.new(0, 230, 0, 200)
						frame.Position = udim2
						frame.Visible = false
						return screenGui, frame, textButton4, uiStroke6, instance, 230, 200
					end
					local v95, v96, v97, v98, v99, v100, v101 = fn39()
					UserInputService2.InputBegan:Connect(function(input, gameProcessed)
						if fn26() then
							return
						end
						if input.UserInputType ~= Enum.UserInputType.Keyboard and not strikeIsGamepadInput(input) then
							return
						end
						if flag20 then
							if gameProcessed then
								return
							end
							y = input.KeyCode
							if v97 then
								v97.Text = "[ " .. y.Name .. " ]"
							end
							if v98 then
								tween(v98, 0.2, { Color = Color3.fromRGB(60, 60, 60), Thickness = 1 })
							end
							flag20 = false
							fn34()
							return
						end
						if gameProcessed then
							return
						end
						if _G._StrikeKeyCaptureActive and _G._StrikeKeyCaptureActive() then
							return
						end
						if input.KeyCode == y then
							fn33(not flag19)
							if fn38 then
								fn38()
							end
						end
					end)
					_G.KrixDesyncToggle = function(arg)
						fn33(arg and true or false)
						if fn38 then
							fn38()
						end
					end
					_G.KrixDesyncShowPanel = function()
						v96.Visible = true
						v96.Size = UDim2.new(0, v100, 0, 0)
						v96.Position = UDim2.new(udim2.X.Scale, udim2.X.Offset, udim2.Y.Scale, udim2.Y.Offset + v101 / 2)
						TweenService2:Create(v96, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.new(0, v100, 0, v101), Position = udim2 }):Play()
					end
					_G.KrixDesyncHidePanel = function()
						TweenService2:Create(v96, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Size = UDim2.new(0, v100, 0, 0) }):Play()
						task.delay(0.27, function()
							v96.Visible = false
						end)
					end
					_G.KrixDesyncTogglePanel = function()
						if v96.Visible then
							_G.KrixDesyncHidePanel()
						else
							_G.KrixDesyncShowPanel()
						end
					end
					print("[LazerDim DESYNC] loaded - press " .. y.Name .. " to toggle")
				end
				strikeRunModule("module@9891", fn32)
			end
			do
				local function fn32(arg)
					if _G._StrikeIntroCleanup then
						pcall(_G._StrikeIntroCleanup)
					end
					local startSong = (_G._StrikeNormalizeIntroSong and _G._StrikeNormalizeIntroSong(_G._StrikeIntroSong)) or _G._StrikeIntroSong or "Song 1"
					if startSong == "" or startSong == "Off" then
						startSong = (startSong == "Off") and "None" or "Song 1"
					end
					_G._StrikeIntroSong = startSong
					_G._StrikeIntroToken = (_G._StrikeIntroToken or 0) + 1
					local introToken = _G._StrikeIntroToken
					local flagMobile = (_G._StrikeTouchDevice == true) or (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled)
					local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui") or localPlayer:WaitForChild("PlayerGui")
					local accent = _G._StrikeAccent or Color3.fromRGB(140, 175, 255)
					local whiteCol = Color3.fromRGB(255, 255, 255)
					pcall(function()
						if type(gethui) == "function" then
							local g = gethui():FindFirstChild("StrikeCustomIntro")
							if g then g:Destroy() end
						end
					end)
					pcall(function()
						local g = game:GetService("CoreGui"):FindFirstChild("StrikeCustomIntro")
						if g then g:Destroy() end
					end)
					local oldGui = playerGui:FindFirstChild("StrikeCustomIntro")
					if oldGui then
						oldGui:Destroy()
					end
					local oldBlur = Lighting:FindFirstChild("StrikeCustomIntroBlur")
					if oldBlur then
						oldBlur:Destroy()
					end
					local introGui = Instance.new("ScreenGui")
					introGui.Name = "StrikeCustomIntro"
					introGui.IgnoreGuiInset = true
					introGui.ResetOnSpawn = false
					introGui.DisplayOrder = 2147483647
					introGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
					if _G._StrikeMountOnTop then
						_G._StrikeMountOnTop(introGui, 2147483647)
					else
						introGui.Parent = playerGui
					end
					local blurEffect = Instance.new("BlurEffect")
					blurEffect.Name = "StrikeCustomIntroBlur"
					blurEffect.Size = 0
					blurEffect.Parent = Lighting
					local backdrop = Instance.new("Frame")
					backdrop.Name = "IntroBackdrop"
					backdrop.Size = UDim2.fromScale(1, 1)
					backdrop.BackgroundColor3 = Color3.fromRGB(2, 2, 4)
					backdrop.BackgroundTransparency = 0.12
					backdrop.BorderSizePixel = 0
					backdrop.Parent = introGui
					local bgGrad = Instance.new("UIGradient", backdrop)
					bgGrad.Rotation = 125
					bgGrad.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(4, 5, 9)),
						ColorSequenceKeypoint.new(0.5, Color3.fromRGB(2, 2, 4)),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(1, 1, 2)),
					})
					local cardW = flagMobile and 350 or 560
					local cardH = flagMobile and 220 or 308
					local card = Instance.new("Frame")
					card.Name = "IntroGlassCard"
					card.AnchorPoint = Vector2.new(0.5, 0.5)
					card.Position = UDim2.new(0.5, 0, 0.49, 24)
					card.Size = UDim2.fromOffset(cardW, cardH)
					card.BackgroundColor3 = Color3.fromRGB(9, 10, 15)
					card.BackgroundTransparency = 1
					card.BorderSizePixel = 0
					card.ClipsDescendants = true
					card.ZIndex = 15
					card.Parent = backdrop
					Instance.new("UICorner", card).CornerRadius = UDim.new(0, 24)
					local cardScale = Instance.new("UIScale", card)
					cardScale.Scale = 0.9
					local cardStroke = Instance.new("UIStroke", card)
					cardStroke.Thickness = 1.4
					cardStroke.Color = whiteCol
					cardStroke.Transparency = 1
					local strokeGrad = Instance.new("UIGradient", cardStroke)
					strokeGrad.Rotation = 0
					strokeGrad.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(36, 40, 54)),
						ColorSequenceKeypoint.new(0.32, accent),
						ColorSequenceKeypoint.new(0.5, whiteCol),
						ColorSequenceKeypoint.new(0.68, accent),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 40, 54)),
					})
					local innerGlow = Instance.new("Frame", card)
					innerGlow.Size = UDim2.new(1, 0, 0.58, 0)
					innerGlow.Position = UDim2.new(0, 0, 0, 0)
					innerGlow.BackgroundColor3 = accent
					innerGlow.BackgroundTransparency = 1
					innerGlow.BorderSizePixel = 0
					innerGlow.ZIndex = 16
					local innerGlowGrad = Instance.new("UIGradient", innerGlow)
					innerGlowGrad.Rotation = 90
					innerGlowGrad.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0.72),
						NumberSequenceKeypoint.new(0.55, 0.94),
						NumberSequenceKeypoint.new(1, 1),
					})
					local topAccent = Instance.new("Frame", card)
					topAccent.AnchorPoint = Vector2.new(0.5, 0)
					topAccent.Position = UDim2.new(0.5, 0, 0, 0)
					topAccent.Size = UDim2.new(0, 0, 0, 2)
					topAccent.BackgroundColor3 = whiteCol
					topAccent.BackgroundTransparency = 1
					topAccent.BorderSizePixel = 0
					topAccent.ZIndex = 20
					local topAccentGrad = Instance.new("UIGradient", topAccent)
					topAccentGrad.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(12, 14, 20)),
						ColorSequenceKeypoint.new(0.25, accent),
						ColorSequenceKeypoint.new(0.5, whiteCol),
						ColorSequenceKeypoint.new(0.75, accent),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 14, 20)),
					})
					local topMeta = Instance.new("Frame", card)
					topMeta.Size = UDim2.new(1, -48, 0, 20)
					topMeta.Position = UDim2.fromOffset(24, 18)
					topMeta.BackgroundTransparency = 1
					topMeta.ZIndex = 18
					local liveDot = Instance.new("Frame", topMeta)
					liveDot.AnchorPoint = Vector2.new(0, 0.5)
					liveDot.Position = UDim2.new(0, 0, 0.5, 0)
					liveDot.Size = UDim2.fromOffset(7, 7)
					liveDot.BackgroundColor3 = accent:Lerp(whiteCol, 0.3)
					liveDot.BackgroundTransparency = 1
					liveDot.BorderSizePixel = 0
					liveDot.ZIndex = 19
					Instance.new("UICorner", liveDot).CornerRadius = UDim.new(1, 0)
					local brandTag = Instance.new("TextLabel", topMeta)
					brandTag.Size = UDim2.new(0.6, 0, 1, 0)
					brandTag.Position = UDim2.fromOffset(15, 0)
					brandTag.BackgroundTransparency = 1
					brandTag.Text = "DUELS HUB"
					brandTag.Font = Enum.Font.GothamBold
					brandTag.TextSize = flagMobile and 10 or 11
					brandTag.TextColor3 = Color3.fromRGB(190, 198, 218)
					brandTag.TextTransparency = 1
					brandTag.TextXAlignment = Enum.TextXAlignment.Left
					brandTag.ZIndex = 18
					local buildTag = Instance.new("TextLabel", topMeta)
					buildTag.Size = UDim2.new(0.4, 0, 1, 0)
					buildTag.Position = UDim2.new(0.6, 0, 0, 0)
					buildTag.BackgroundTransparency = 1
					buildTag.Text = "PREMIUM"
					buildTag.Font = Enum.Font.GothamMedium
					buildTag.TextSize = flagMobile and 10 or 11
					buildTag.TextColor3 = accent:Lerp(whiteCol, 0.45)
					buildTag.TextTransparency = 1
					buildTag.TextXAlignment = Enum.TextXAlignment.Right
					buildTag.ZIndex = 18
					local logoImg = Instance.new("ImageLabel", card)
					logoImg.Name = "StrikeElegantLogo"
					logoImg.AnchorPoint = Vector2.new(0.5, 0.5)
					logoImg.Position = UDim2.new(0.5, 0, 0.43, 8)
					logoImg.Size = UDim2.new(0.88, 0, 0, flagMobile and 88 or 124)
					logoImg.BackgroundTransparency = 1
					logoImg.BorderSizePixel = 0
					logoImg.Image = "rbxassetid://110597760764632"
					logoImg.ImageColor3 = accent:Lerp(whiteCol, 0.35)
					logoImg.ImageTransparency = 1
					logoImg.ScaleType = Enum.ScaleType.Fit
					logoImg.ZIndex = 19
					local logoScale = Instance.new("UIScale", logoImg)
					logoScale.Scale = 0.92
					local logoGrad = Instance.new("UIGradient", logoImg)
					logoGrad.Rotation = 16
					logoGrad.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(205, 210, 224)),
						ColorSequenceKeypoint.new(0.42, whiteCol),
						ColorSequenceKeypoint.new(0.5, whiteCol),
						ColorSequenceKeypoint.new(0.58, Color3.fromRGB(220, 224, 238)),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(185, 192, 208)),
					})
					logoGrad.Offset = Vector2.new(-1, 0)
					local divider = Instance.new("Frame", card)
					divider.AnchorPoint = Vector2.new(0.5, 0.5)
					divider.Position = UDim2.new(0.5, 0, 0.68, 0)
					divider.Size = UDim2.new(0, 0, 0, 1)
					divider.BackgroundColor3 = whiteCol
					divider.BackgroundTransparency = 1
					divider.BorderSizePixel = 0
					divider.ZIndex = 18
					local divGrad = Instance.new("UIGradient", divider)
					divGrad.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(16, 18, 26)),
						ColorSequenceKeypoint.new(0.3, accent),
						ColorSequenceKeypoint.new(0.5, whiteCol),
						ColorSequenceKeypoint.new(0.7, accent),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(16, 18, 26)),
					})
					local barTrack = Instance.new("Frame", card)
					barTrack.AnchorPoint = Vector2.new(0.5, 0.5)
					barTrack.Position = UDim2.new(0.5, 0, 0.79, 0)
					barTrack.Size = UDim2.new(1, -56, 0, 5)
					barTrack.BackgroundColor3 = Color3.fromRGB(24, 26, 36)
					barTrack.BackgroundTransparency = 1
					barTrack.BorderSizePixel = 0
					barTrack.ZIndex = 18
					Instance.new("UICorner", barTrack).CornerRadius = UDim.new(1, 0)
					local barFill = Instance.new("Frame", barTrack)
					barFill.Size = UDim2.new(0, 0, 1, 0)
					barFill.BackgroundColor3 = whiteCol
					barFill.BackgroundTransparency = 1
					barFill.BorderSizePixel = 0
					barFill.ZIndex = 19
					Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)
					local barGrad = Instance.new("UIGradient", barFill)
					barGrad.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, accent),
						ColorSequenceKeypoint.new(1, whiteCol),
					})
					local metaRow = Instance.new("Frame", card)
					metaRow.AnchorPoint = Vector2.new(0.5, 0.5)
					metaRow.Position = UDim2.new(0.5, 0, 0.89, 0)
					metaRow.Size = UDim2.new(1, -56, 0, 18)
					metaRow.BackgroundTransparency = 1
					metaRow.ZIndex = 18
					local statusLbl = Instance.new("TextLabel", metaRow)
					statusLbl.Size = UDim2.new(0.72, 0, 1, 0)
					statusLbl.BackgroundTransparency = 1
					statusLbl.Text = "PREPARING ENVIRONMENT"
					statusLbl.TextColor3 = Color3.fromRGB(148, 156, 174)
					statusLbl.TextTransparency = 1
					statusLbl.Font = Enum.Font.GothamMedium
					statusLbl.TextSize = flagMobile and 10 or 11
					statusLbl.TextXAlignment = Enum.TextXAlignment.Left
					statusLbl.ZIndex = 18
					local pctLbl = Instance.new("TextLabel", metaRow)
					pctLbl.Size = UDim2.new(0.28, 0, 1, 0)
					pctLbl.Position = UDim2.new(0.72, 0, 0, 0)
					pctLbl.BackgroundTransparency = 1
					pctLbl.Text = "0%"
					pctLbl.TextColor3 = accent:Lerp(whiteCol, 0.55)
					pctLbl.TextTransparency = 1
					pctLbl.Font = Enum.Font.GothamBold
					pctLbl.TextSize = flagMobile and 10 or 11
					pctLbl.TextXAlignment = Enum.TextXAlignment.Right
					pctLbl.ZIndex = 18
					local skipLabel = Instance.new("TextLabel")
					skipLabel.BackgroundTransparency = 1
					skipLabel.AnchorPoint = Vector2.new(0.5, 0.5)
					skipLabel.Position = UDim2.new(0.5, 0, 0.49, (cardH / 2) + (flagMobile and 42 or 54))
					skipLabel.Size = UDim2.new(0.85, 0, 0, flagMobile and 28 or 34)
					skipLabel.Text = flagMobile and "TAP ANYWHERE TO SKIP" or "CLICK ANYWHERE TO SKIP"
					skipLabel.TextColor3 = whiteCol
					skipLabel.TextTransparency = 1
					skipLabel.Font = Enum.Font.GothamBold
					skipLabel.TextSize = flagMobile and 14 or 16
					skipLabel.ZIndex = 30
					skipLabel.Parent = backdrop
					local skipBtn = Instance.new("TextButton")
					skipBtn.BackgroundTransparency = 1
					skipBtn.Text = ""
					skipBtn.AutoButtonColor = false
					skipBtn.Size = UDim2.fromScale(1, 1)
					skipBtn.ZIndex = 40
					skipBtn.Parent = backdrop
					local alive = true
					local function isAlive()
						return alive and introToken == _G._StrikeIntroToken
					end
					local function closeIntro()
						if not alive then
							return
						end
						alive = false
						_G._StrikeIntroToken = (_G._StrikeIntroToken or 0) + 1
						if _G._StrikeFadeIntroSong then
							pcall(_G._StrikeFadeIntroSong, 0.85)
						end
						local fadeOut = TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
						TweenService:Create(backdrop, fadeOut, { BackgroundTransparency = 1 }):Play()
						TweenService:Create(blurEffect, fadeOut, { Size = 0 }):Play()
						TweenService:Create(card, fadeOut, {
							BackgroundTransparency = 1,
							Position = UDim2.new(0.5, 0, 0.49, -16),
						}):Play()
						TweenService:Create(cardScale, fadeOut, { Scale = 0.94 }):Play()
						TweenService:Create(cardStroke, fadeOut, { Transparency = 1 }):Play()
						TweenService:Create(innerGlow, fadeOut, { BackgroundTransparency = 1 }):Play()
						TweenService:Create(topAccent, fadeOut, { BackgroundTransparency = 1 }):Play()
						TweenService:Create(liveDot, fadeOut, { BackgroundTransparency = 1 }):Play()
						TweenService:Create(brandTag, fadeOut, { TextTransparency = 1 }):Play()
						TweenService:Create(buildTag, fadeOut, { TextTransparency = 1 }):Play()
						TweenService:Create(logoImg, fadeOut, { ImageTransparency = 1 }):Play()
						TweenService:Create(divider, fadeOut, { BackgroundTransparency = 1 }):Play()
						TweenService:Create(barTrack, fadeOut, { BackgroundTransparency = 1 }):Play()
						TweenService:Create(barFill, fadeOut, { BackgroundTransparency = 1 }):Play()
						TweenService:Create(statusLbl, fadeOut, { TextTransparency = 1 }):Play()
						TweenService:Create(pctLbl, fadeOut, { TextTransparency = 1 }):Play()
						TweenService:Create(skipLabel, fadeOut, { TextTransparency = 1 }):Play()
						task.delay(0.42, function()
							if introGui and introGui.Parent then
								introGui:Destroy()
							end
							if blurEffect and blurEffect.Parent then
								blurEffect:Destroy()
							end
							_G._StrikeIntroCleanup = nil
							if arg then
								arg()
							end
						end)
					end
					_G._StrikeIntroCleanup = function()
						alive = false
						_G._StrikeIntroToken = (_G._StrikeIntroToken or 0) + 1
						if _G._StrikeStopIntroSong then
							pcall(_G._StrikeStopIntroSong)
						end
						if introGui and introGui.Parent then
							introGui:Destroy()
						end
						if blurEffect and blurEffect.Parent then
							blurEffect:Destroy()
						end
					end
					skipBtn.Activated:Connect(closeIntro)
					TweenService:Create(backdrop, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0 }):Play()
					TweenService:Create(blurEffect, TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { Size = flagMobile and 14 or 18 }):Play()
					task.spawn(function()
						-- Esperar brevemente a que Song 1 quede lista y posicionada en startTime antes de lanzar la tarjeta y barra de progreso
						if startSong ~= "None" and _G._StrikePlayIntroSong then
							local audioDone = false
							pcall(_G._StrikePlayIntroSong, startSong, false, function()
								audioDone = true
							end)
							local waitStart = os.clock()
							while not audioDone and isAlive() and (os.clock() - waitStart < 2.8) do
								task.wait(0.03)
							end
						end
						if not isAlive() then
							return
						end
						TweenService:Create(card, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
							BackgroundTransparency = 0.06,
							Position = UDim2.new(0.5, 0, 0.49, 0),
						}):Play()
						TweenService:Create(cardScale, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), { Scale = 1 }):Play()
						TweenService:Create(cardStroke, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 0.22 }):Play()
						TweenService:Create(innerGlow, TweenInfo.new(0.65, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { BackgroundTransparency = 0.85 }):Play()
						task.spawn(function()
							local rotTween = TweenService:Create(strokeGrad, TweenInfo.new(3.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), { Rotation = 360 })
							rotTween:Play()
							while isAlive() do
								logoGrad.Offset = Vector2.new(-1, 0)
								TweenService:Create(logoGrad, TweenInfo.new(1.35, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Offset = Vector2.new(1, 0) }):Play()
								task.wait(1.6)
							end
							rotTween:Cancel()
						end)
						task.wait(0.2)
						if not isAlive() then return end
						TweenService:Create(topAccent, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
							Size = UDim2.new(0.65, 0, 0, 2),
							BackgroundTransparency = 0.1,
						}):Play()
						TweenService:Create(liveDot, TweenInfo.new(0.4), { BackgroundTransparency = 0 }):Play()
						TweenService:Create(brandTag, TweenInfo.new(0.42), { TextTransparency = 0.12 }):Play()
						TweenService:Create(buildTag, TweenInfo.new(0.42), { TextTransparency = 0.15 }):Play()
						TweenService:Create(logoImg, TweenInfo.new(0.58, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
							ImageTransparency = 0,
							Position = UDim2.new(0.5, 0, 0.43, 0),
						}):Play()
						TweenService:Create(logoScale, TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Scale = 1 }):Play()
						task.wait(0.38)
						if not isAlive() then return end
						TweenService:Create(divider, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
							Size = UDim2.new(1, -56, 0, 1),
							BackgroundTransparency = 0.35,
						}):Play()
						TweenService:Create(barTrack, TweenInfo.new(0.32), { BackgroundTransparency = 0.25 }):Play()
						TweenService:Create(barFill, TweenInfo.new(0.32), { BackgroundTransparency = 0 }):Play()
						TweenService:Create(statusLbl, TweenInfo.new(0.32), { TextTransparency = 0.16 }):Play()
						TweenService:Create(pctLbl, TweenInfo.new(0.32), { TextTransparency = 0.06 }):Play()
						TweenService:Create(skipLabel, TweenInfo.new(0.5), { TextTransparency = 0.05 }):Play()
						local steps = 68
						local totalTime = 3.85
						for s = 1, steps do
							if not isAlive() then return end
							local ratio = s / steps
							local eased = 1 - math.pow(1 - ratio, 2.2)
							barFill.Size = UDim2.new(eased, 0, 1, 0)
							local pct = math.floor(eased * 100 + 0.5)
							pctLbl.Text = tostring(pct) .. "%"
							if pct >= 80 then
								statusLbl.Text = "LAUNCHING HUB"
							elseif pct >= 52 then
								statusLbl.Text = "VERIFYING MODULES"
							elseif pct >= 24 then
								statusLbl.Text = "LOADING INTERFACE"
							end
							task.wait(totalTime / steps)
						end
						if not isAlive() then return end
						barFill.Size = UDim2.new(1, 0, 1, 0)
						pctLbl.Text = "100%"
						statusLbl.Text = "READY"
						TweenService:Create(cardStroke, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 0 }):Play()
						task.wait(0.65)
						if isAlive() then
							closeIntro()
						end
					end)
					task.delay(11.5, function()
						if introToken == _G._StrikeIntroToken then
							closeIntro()
						end
					end)
				end
				task.defer(function()
					local v94 = screenGui
					local function fn33()
						_G._StrikeIntroActive = false
						if v94 then
							v94.Enabled = true
						end
						if _G._StrikeWantMinimized and _G._StrikeSetMinimized then
							_G._StrikeSetMinimized(true)
						else
							local strikeOuterRef = _G.StrikeOuterRef
							if strikeOuterRef and strikeOuterRef.Parent then
								if _G._StrikeSetHubVisible then
									_G._StrikeSetHubVisible(true)
								else
									strikeOuterRef.Visible = true
								end
							end
						end
						if _G._StrikeRevealPanels then
							pcall(_G._StrikeRevealPanels)
						end
					end
					if _G._StrikeSkipIntro == true then
						if _G._StrikeStopIntroSong then
							pcall(_G._StrikeStopIntroSong)
						end
						fn33()
						return
					end
					_G._StrikeIntroActive = true
					if v94 then
						v94.Enabled = false
					end
					for _, v95 in ipairs({ "duelLagger", "pingLagger", "speedBypass", "antiAnti" }) do
						if _G._StrikeShowPanel then
							pcall(_G._StrikeShowPanel, v95, false)
						end
					end
					local syncStart = os.clock()
					while not _G._StrikePlayIntroSong and (os.clock() - syncStart < 0.5) do
						task.wait(0.02)
					end
					local okIntro = pcall(fn32, fn33)
					if not okIntro then
						fn33()
					end
				end)
			end
		end
		do
			do
				local function fn32()
					local Players2 = game:GetService("Players")
					local RunService = game:GetService("RunService")
					local localPlayer2 = Players2.LocalPlayer
					if _G._StrikeSpeedESPRuntime and _G._StrikeSpeedESPRuntime.Destroy then
					    pcall(_G._StrikeSpeedESPRuntime.Destroy)
					end
					local color2 = Color3.fromRGB(255, 255, 255)
					local v94 = nil
					local tbl24 = {}
					local function fn33(arg)
						if not arg then
							return
						end
						local head = arg:FindFirstChild("Head") or arg:WaitForChild("Head", 5)
						if not head then
							return
						end
						local strikeHeadBB = head:FindFirstChild("StrikeHeadBB")
						if strikeHeadBB then
							strikeHeadBB:Destroy()
						end
						local billboardGui = Instance.new("BillboardGui", head)
						billboardGui.Name = "StrikeHeadBB"
						billboardGui.Size = UDim2.fromScale(4.6, 2.05)
						billboardGui.StudsOffset = Vector3.new(0, 2.2, 0)
						billboardGui.AlwaysOnTop = true
						billboardGui.ResetOnSpawn = false
						billboardGui.LightInfluence = 0
						billboardGui.MaxDistance = 200
						local titleLabel = Instance.new("TextLabel", billboardGui)
						titleLabel.Name = "Title"
						titleLabel.Size = UDim2.new(1, 0, 0.35, 0)
						titleLabel.Position = UDim2.new(0, 0, 0, 0)
						titleLabel.BackgroundTransparency = 1
						titleLabel.Text = "STRIKE DUELS"
						titleLabel.Font = Enum.Font.GothamBlack
						titleLabel.TextScaled = true
						titleLabel.TextColor3 = _G._StrikeAccent or color2
						titleLabel.TextStrokeTransparency = 0
						titleLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
						local titleTextSizeConstraint = Instance.new("UITextSizeConstraint", titleLabel)
						titleTextSizeConstraint.MinTextSize = 6
						titleTextSizeConstraint.MaxTextSize = 16
						local instance = Instance.new("TextLabel", billboardGui)
						instance.Name = "Discord"
						instance.Size = UDim2.new(0.76, 0, 0.24, 0)
						instance.Position = UDim2.new(0.12, 0, 0.36, 0)
						instance.BackgroundTransparency = 1
						instance.Text = "discord.gg/78Kbb4F9Xd"
						instance.Font = Enum.Font.GothamBlack
						instance.TextScaled = true
						instance.TextColor3 = _G._StrikeAccent or color2
						instance.TextStrokeTransparency = 0
						instance.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
						local uiTextSizeConstraint = Instance.new("UITextSizeConstraint", instance)
						uiTextSizeConstraint.MinTextSize = 5
						uiTextSizeConstraint.MaxTextSize = 11
						local textLabel = Instance.new("TextLabel", billboardGui)
						textLabel.Name = "Speed"
						textLabel.Size = UDim2.new(1, 0, 0.38, 0)
						textLabel.Position = UDim2.new(0, 0, 0.61, 0)
						textLabel.BackgroundTransparency = 1
						textLabel.Text = "0"
						textLabel.Font = Enum.Font.GothamBlack
						textLabel.TextScaled = true
						textLabel.TextColor3 = _G._StrikeAccent or color2
						textLabel.TextStrokeTransparency = 0
						textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
						local uiTextSizeConstraint2 = Instance.new("UITextSizeConstraint", textLabel)
						uiTextSizeConstraint2.MinTextSize = 6
						uiTextSizeConstraint2.MaxTextSize = 18
						v94 = textLabel
					end
					local function fn34(arg)
						local character = arg.Character
						if not character then
							return
						end
						local head = character:FindFirstChild("Head")
						if not head then
							return
						end
						local strikeSpeedBB = head:FindFirstChild("StrikeSpeedBB")
						if strikeSpeedBB then
							strikeSpeedBB:Destroy()
						end
						local humanoid = character:FindFirstChildOfClass("Humanoid")
						if humanoid then
							pcall(function()
								humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
								humanoid.NameDisplayDistance = 0
								humanoid.HealthDisplayDistance = 0
							end)
						end
						local billboardGui = Instance.new("BillboardGui", head)
						billboardGui.Name = "StrikeSpeedBB"
						billboardGui.Size = UDim2.fromScale(2.5, 1.02)
						billboardGui.StudsOffset = Vector3.new(0, 2.6, 0)
						billboardGui.AlwaysOnTop = true
						billboardGui.ResetOnSpawn = false
						billboardGui.LightInfluence = 0
						billboardGui.MaxDistance = 220
						local textLabel = Instance.new("TextLabel", billboardGui)
						textLabel.Name = "Speed"
						textLabel.Size = UDim2.new(1, 0, 1, 0)
						textLabel.BackgroundTransparency = 1
						textLabel.Text = "0"
						textLabel.Font = Enum.Font.GothamBlack
						textLabel.TextScaled = true
						textLabel.TextColor3 = color2
						textLabel.TextStrokeTransparency = 0
						textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
						local uiTextSizeConstraint = Instance.new("UITextSizeConstraint", textLabel)
						uiTextSizeConstraint.MinTextSize = 7
						uiTextSizeConstraint.MaxTextSize = 21
						tbl24[arg] = textLabel
					end
					local function fn35(player)
						if player == localPlayer2 then
							return
						end
						if player.Character then
							task.spawn(function()
								task.wait(0.3)
								pcall(fn34, player)
							end)
						end
						player.CharacterAdded:Connect(function()
							task.wait(0.4)
							pcall(fn34, player)
						end)
					end
					for _, player in ipairs(Players2:GetPlayers()) do
						fn35(player)
					end
					Players2.PlayerAdded:Connect(fn35)
					Players2.PlayerRemoving:Connect(function(player)
						tbl24[player] = nil
					end)
					if localPlayer2.Character then
						task.spawn(function()
							task.wait(0.3)
							pcall(fn33, localPlayer2.Character)
						end)
					end
					localPlayer2.CharacterAdded:Connect(function(character)
						task.wait(0.3)
						pcall(fn33, character)
					end)
					task.spawn(function()
						while task.wait(1) do
							local character = localPlayer2.Character
							local head = character and character:FindFirstChild("Head")
							if head and not head:FindFirstChild("StrikeHeadBB") then
								pcall(fn33, character)
							end
							for _, player in ipairs(Players2:GetPlayers()) do
								if player ~= localPlayer2 then
									local character2 = player.Character
									local head2 = character2 and character2:FindFirstChild("Head")
									if head2 and not head2:FindFirstChild("StrikeSpeedBB") then
										pcall(fn34, player)
									elseif character2 then
										local humanoid = character2:FindFirstChildOfClass("Humanoid")
										if humanoid and humanoid.DisplayDistanceType ~= Enum.HumanoidDisplayDistanceType.None then
											pcall(function()
												humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
												humanoid.NameDisplayDistance = 0
												humanoid.HealthDisplayDistance = 0
											end)
										end
									end
								end
							end
						end
					end)
					local speedSamples = setmetatable({}, { __mode = "k" })
					local elapsed = 0
					local speedConnection
					local function updateSpeed(player, label, dt)
					    if not (label and label.Parent) then
					        return
					    end
					    local character = player.Character
					    local root = character and character:FindFirstChild("HumanoidRootPart")
					    if not root then
					        label.Text = "0.0"
					        speedSamples[player] = nil
					        return
					    end
					    local position = root.Position
					    local previous = speedSamples[player]
					    local velocity = root.AssemblyLinearVelocity
					    local measured = Vector3.new(velocity.X, 0, velocity.Z).Magnitude
					    if previous and dt > 0 then
					        local delta = position - previous
					        local positional = Vector3.new(delta.X, 0, delta.Z).Magnitude / dt
					        if positional > 0.05 then
					            measured = positional
					        end
					    end
					    speedSamples[player] = position
					    label.Text = string.format("%.1f", math.clamp(measured, 0, 9999))
					end
					speedConnection = RunService.Heartbeat:Connect(function(deltaTime)
					    elapsed += deltaTime
					    if elapsed < 0.1 then
					        return
					    end
					    local sampleTime = elapsed
					    elapsed = 0
					    updateSpeed(localPlayer2, v94, sampleTime)
					    for player, label in pairs(tbl24) do
					        updateSpeed(player, label, sampleTime)
					    end
					end)
					_G._StrikeSpeedESPRuntime = { Destroy = function()
					    if speedConnection then
					        speedConnection:Disconnect()
					        speedConnection = nil
					    end
					    _G._StrikeSpeedESPRuntime = nil
					end }
				end
				strikeRunModule("module@10514", fn32)
			end
			do
				local function fn32()
					_G._StrikeFakeSpeed = tonumber(_G._StrikeFakeSpeed) or 16
					local velHijackStore = _G._VelHijackStore
					if type(velHijackStore) ~= "table" then
						velHijackStore = { v = Vector3.zero }
						_G._VelHijackStore = velHijackStore
					end
					velHijackStore.v = Vector3.zero
					local v94 = localPlayer
					if not _G._VelHijackInstalled then
						_G._VelHijackInstalled = pcall(function()
							setreadonly(getrawmetatable(game), false)
							local function fn33(arg, arg2)
								local str9 = tostring(arg2)
								if str9 ~= "AssemblyLinearVelocity" and str9 ~= "Velocity" then
									return false
								end
								if typeof(arg) ~= "Instance" or not arg:IsA("BasePart") then
									return false
								end
								local name = arg.Name
								if name ~= "HumanoidRootPart" and name ~= "Torso" and name ~= "UpperTorso" then
									return false
								end
								local character = v94.Character
								return character ~= nil and arg:IsDescendantOf(character)
							end
							local mt = getrawmetatable(game)
							local oldIndex = mt.__index
							local function spoofedIndex(instance, key)
							    if fn33(instance, key) and not (checkcaller and checkcaller()) then
							        return velHijackStore.v
							    end
							    if type(oldIndex) == "function" then
							        return oldIndex(instance, key)
							    end
							    return oldIndex[key]
							end
							mt.__index = newcclosure and newcclosure(spoofedIndex) or spoofedIndex
							setreadonly(mt, true)
						end)
					end
					local v95 = Random.new()
					local lastJumpAt = 0
					UserInputService.JumpRequest:Connect(function()
						lastJumpAt = os.clock()
					end)
					local function fn33()
						local character = v94.Character
						if character then
							local humanoid = character:FindFirstChildOfClass("Humanoid")
							local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
							if humanoid and humanoid.Health > 0 and humanoidRootPart then
								return character, humanoid, humanoidRootPart
							end
							return nil, nil, nil
						end
					end
					RunService.Heartbeat:Connect(function()
						local v96, v97, v98 = fn33()
						if not v96 or not v97 or not v98 then
							return
						end
						local state = v97:GetState()
						local curVel = v98.AssemblyLinearVelocity
						if v97.PlatformStand or state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown then
							velHijackStore.v = Vector3.new(0, curVel.Y, 0)
							return
						end
						local externalMotion = (_G._VezyBatAimbotOn == true)
							or (_G._StrikeBatBypassOn == true)
							or (_G._StrikeTPBatMoving == true)
							or (_G._AdaptDrop and _G._AdaptDrop.active == true)
							or (_G._StrikeAutoPathActive and _G._StrikeAutoPathActive() == true)
						if externalMotion then
							velHijackStore.v = Vector3.new(curVel.X, curVel.Y, curVel.Z)
							return
						end
						if v97.Jump or state == Enum.HumanoidStateType.Jumping or (os.clock() - lastJumpAt) < 0.1 then
							velHijackStore.v = Vector3.new(curVel.X, curVel.Y, curVel.Z)
							return
						end
						local moveDirection = v97.MoveDirection
						if moveDirection.Magnitude > 0.05 then
							local unit = moveDirection.Unit
							local n33 = tonumber(_G._StrikeFakeSpeed) or 16
							local n34 = math.clamp(tonumber(_G._StrikeGetSpeed and _G._StrikeGetSpeed()) or 0, 0, 10000)
							local v99 = v95:NextNumber(-0.003, 0.003)
							local v100 = v95:NextNumber(-0.003, 0.003)
							local y = curVel.Y
							velHijackStore.v = Vector3.new(unit.X * n33 + v99, y, unit.Z * n33 + v100)
							v98.AssemblyLinearVelocity = Vector3.new(unit.X * n34 + v99, y, unit.Z * n34 + v100)
							_G._RaVeLiveSpeed = { t = os.clock(), v = n34 }
						else
							velHijackStore.v = Vector3.new(0, curVel.Y, 0)
						end
					end)
				end
				strikeRunModule("module@10636", fn32)
			end
		end
		do
			local function fn32()
				local v94 = localPlayer
				local tbl24 = {}
				local function safeDisconnect(conn)
					if conn then
						pcall(function()
							conn:Disconnect()
						end)
					end
				end
				local function cleanupLegacyInfJump(root)
					if not root then
						return
					end
					local lv = root:FindFirstChild("InfJumpLinearVelocity")
					if lv and lv:IsA("LinearVelocity") then
						pcall(function()
							lv.Enabled = false
							lv.LineVelocity = 0
							lv:Destroy()
						end)
					end
					local att = root:FindFirstChild("InfJumpAttachment")
					if att and att:IsA("Attachment") then
						pcall(function()
							att:Destroy()
						end)
					end
				end
				local function resolveStrikeJumpMode(explicitMode)
					local m = explicitMode or _G._VezyJumpMode
					if m == "Hold" or m == "Hold" or m == "hold" or m == "HOLD" then
						return "hold"
					end
					if m == "Manual" or m == "Single" or m == "single" or m == "manual" or m == "MANUAL" or m == "TAP" then
						return "manual"
					end
					if _G._AdaptInfJumpMode == "TAP" or _G._AdaptInfJumpMode == "MANUAL" then
						return "manual"
					end
					return "hold"
				end
				if _G.VX7InfinityJump and _G.VX7InfinityJump.Destroy then
					pcall(_G.VX7InfinityJump.Destroy)
				end
				local InfiniteJump = {
					enabled = false,
					mode = resolveStrikeJumpMode(),
					jumpPower = 55,
					minVelocity = 35,
					fallClamp = -120,
					jumpConn = nil,
					inputConn = nil,
					presimConn = nil,
					singleTapUntil = 0,
					lastSingleTrigger = 0,
					wasJumpHeld = false,
				}
				local vX7InfinityJump = {}
				vX7InfinityJump.Enabled = false
				function InfiniteJump.setMode(mode)
					InfiniteJump.mode = (mode == "manual") and "manual" or "hold"
					_G._AdaptInfJumpMode = (InfiniteJump.mode == "hold") and "HOLD" or "TAP"
				end
				local function triggerSingleJump()
					if not InfiniteJump.enabled or InfiniteJump.mode ~= "manual" then
						return
					end
					local now = os.clock()
					if now - InfiniteJump.lastSingleTrigger < 0.08 then
						return
					end
					InfiniteJump.lastSingleTrigger = now
					InfiniteJump.singleTapUntil = now + 0.055
					local root = v94.Character and v94.Character:FindFirstChild("HumanoidRootPart")
					if root then
						pcall(function()
							local v = root.AssemblyLinearVelocity
							root.AssemblyLinearVelocity = Vector3.new(v.X, InfiniteJump.jumpPower, v.Z)
						end)
					end
				end
				function InfiniteJump.start()
					if InfiniteJump.enabled then
						return
					end
					InfiniteJump.setMode(resolveStrikeJumpMode())
					InfiniteJump.enabled = true
					InfiniteJump.singleTapUntil = 0
					InfiniteJump.lastSingleTrigger = 0
					InfiniteJump.wasJumpHeld = false
					safeDisconnect(InfiniteJump.jumpConn)
					safeDisconnect(InfiniteJump.inputConn)
					safeDisconnect(InfiniteJump.presimConn)
					local charNow = v94.Character
					cleanupLegacyInfJump(charNow and charNow:FindFirstChild("HumanoidRootPart"))
					InfiniteJump.jumpConn = UserInputService.JumpRequest:Connect(function()
						if not InfiniteJump.enabled then
							return
						end
						if InfiniteJump.mode == "manual" then
							triggerSingleJump()
						else
							local root = v94.Character and v94.Character:FindFirstChild("HumanoidRootPart")
							if root then
								pcall(function()
									local v = root.AssemblyLinearVelocity
									root.AssemblyLinearVelocity = Vector3.new(v.X, InfiniteJump.jumpPower, v.Z)
								end)
							end
						end
					end)
					InfiniteJump.inputConn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
						if gameProcessed or not InfiniteJump.enabled or InfiniteJump.mode ~= "manual" then
							return
						end
						if input.KeyCode == Enum.KeyCode.Space or input.KeyCode == Enum.KeyCode.ButtonA then
							triggerSingleJump()
						end
					end)
					InfiniteJump.presimConn = RunService.PreSimulation:Connect(function()
						if not InfiniteJump.enabled then
							return
						end
						local char = v94.Character
						local hum = char and char:FindFirstChildOfClass("Humanoid")
						local root = char and char:FindFirstChild("HumanoidRootPart")
						if not hum or not root then
							return
						end
						local held = UserInputService:IsKeyDown(Enum.KeyCode.Space) or UserInputService:IsKeyDown(Enum.KeyCode.ButtonA) or hum.Jump == true
						local v = root.AssemblyLinearVelocity
						if InfiniteJump.mode == "hold" then
							if held then
								if v.Y < InfiniteJump.minVelocity then
									root.AssemblyLinearVelocity = Vector3.new(v.X, InfiniteJump.jumpPower, v.Z)
								end
							elseif v.Y < InfiniteJump.fallClamp then
								root.AssemblyLinearVelocity = Vector3.new(v.X, InfiniteJump.fallClamp, v.Z)
							end
						else
							if held and not InfiniteJump.wasJumpHeld then
								triggerSingleJump()
							end
							InfiniteJump.wasJumpHeld = held
							if os.clock() <= InfiniteJump.singleTapUntil then
								if v.Y < InfiniteJump.jumpPower then
									root.AssemblyLinearVelocity = Vector3.new(v.X, InfiniteJump.jumpPower, v.Z)
								end
							elseif v.Y < InfiniteJump.fallClamp then
								root.AssemblyLinearVelocity = Vector3.new(v.X, InfiniteJump.fallClamp, v.Z)
							end
						end
					end)
				end
				function InfiniteJump.stop()
					InfiniteJump.enabled = false
					InfiniteJump.singleTapUntil = 0
					InfiniteJump.lastSingleTrigger = 0
					InfiniteJump.wasJumpHeld = false
					safeDisconnect(InfiniteJump.jumpConn)
					InfiniteJump.jumpConn = nil
					safeDisconnect(InfiniteJump.inputConn)
					InfiniteJump.inputConn = nil
					safeDisconnect(InfiniteJump.presimConn)
					InfiniteJump.presimConn = nil
					local char = v94.Character
					cleanupLegacyInfJump(char and char:FindFirstChild("HumanoidRootPart"))
				end
				local function setEnabled(arg)
					local on = arg == true
					vX7InfinityJump.Enabled = on
					tbl20.InfiniteJump = on
					if on then
						InfiniteJump.setMode(resolveStrikeJumpMode())
						InfiniteJump.start()
					else
						InfiniteJump.stop()
					end
				end
				vX7InfinityJump.SetEnabled = function(arg)
					setEnabled(arg == true)
					return vX7InfinityJump.Enabled
				end
				vX7InfinityJump.GetEnabled = function()
					return vX7InfinityJump.Enabled == true
				end
				vX7InfinityJump.Toggle = function()
					vX7InfinityJump.SetEnabled(not vX7InfinityJump.Enabled)
					return vX7InfinityJump.Enabled
				end
				vX7InfinityJump.SetMode = function(mode)
					InfiniteJump.setMode(resolveStrikeJumpMode(mode))
					if InfiniteJump.enabled then
						InfiniteJump.stop()
						InfiniteJump.start()
					end
					return InfiniteJump.mode
				end
				vX7InfinityJump.ClearVelocity = function()
					local char = v94.Character
					cleanupLegacyInfJump(char and char:FindFirstChild("HumanoidRootPart"))
				end
				vX7InfinityJump.Destroy = function()
					setEnabled(false)
					for _, conn in ipairs(tbl24) do
						safeDisconnect(conn)
					end
					tbl24 = {}
					if _G.VX7InfinityJump == vX7InfinityJump then
						_G.VX7InfinityJump = nil
					end
					if _G._CandyInfinityJump == vX7InfinityJump then
						_G._CandyInfinityJump = nil
					end
					if _G.HoldInfJump and _G.HoldInfJump.cfg == InfiniteJump then
						_G.HoldInfJump = nil
					end
					if _G._StrikeSyncInfiniteJumpMode == vX7InfinityJump.SetMode then
						_G._StrikeSyncInfiniteJumpMode = nil
					end
				end
				_G.VX7InfinityJump = vX7InfinityJump
				_G._CandyInfinityJump = vX7InfinityJump
				_G.HoldInfJump = { cfg = InfiniteJump, start = InfiniteJump.start, stop = InfiniteJump.stop }
				_G._StrikeSyncInfiniteJumpMode = vX7InfinityJump.SetMode
				vezyEnableInfJump = function()
					setEnabled(true)
				end
				vezyDisableInfJump = function()
					setEnabled(false)
				end
				_G.VezyEnableInfJump = vezyEnableInfJump
				_G.VezyDisableInfJump = vezyDisableInfJump
				_G._VezyJumpMode = _G._VezyJumpMode or "Hold"
				InfiniteJump.setMode(resolveStrikeJumpMode())
				setEnabled(tbl20.InfiniteJump == true)
			end
			strikeRunModule("module@11036", fn32)
		end
		do
			local function fn32()
				local v94 = localPlayer
				if _G._StrikeNoPlayerCollision and _G._StrikeNoPlayerCollision.Destroy then
					pcall(_G._StrikeNoPlayerCollision.Destroy)
				end
				local tbl24 = {}
				local function fn33(arg)
					tbl24[#tbl24 + 1] = arg
					return arg
				end
				local function fn34(arg)
					if not arg then
						return
					end
					for _, child in ipairs(arg:GetChildren()) do
						if child:IsA("BasePart") and child.CanCollide then
							child.CanCollide = false
						end
					end
				end
				local function fn35()
					for _, player in ipairs(Players:GetPlayers()) do
						if player ~= v94 and player.Character then
							fn34(player.Character)
						end
					end
				end
				local function fn36(character)
					task.spawn(function()
						for i = 1, 12 do
							if not character.Parent then
								return
							end
							fn34(character)
							task.wait(0.1)
						end
					end)
				end
				local function fn37(player)
					if player == v94 then
						return
					end
					if player.Character then
						fn36(player.Character)
					end
					fn33(player.CharacterAdded:Connect(fn36))
				end
				for _, player in ipairs(Players:GetPlayers()) do
					fn37(player)
				end
				fn33(Players.PlayerAdded:Connect(fn37))
				fn33(RunService.Stepped:Connect(fn35))
				_G._StrikeNoPlayerCollision = { Destroy = function()
				    for _, connection in ipairs(tbl24) do
				        pcall(function()
				            connection:Disconnect()
				        end)
				    end
				    tbl24 = {}
				    _G._StrikeNoPlayerCollision = nil
				end }
			end
			strikeRunModule("module@11116", fn32)
		end
	end
	do
		do
			do
				local function fn32()
					local v94 = localPlayer
					if _G._StrikeAutoSpeedRuntime and _G._StrikeAutoSpeedRuntime.Destroy then
						pcall(_G._StrikeAutoSpeedRuntime.Destroy)
					end
					local tbl24 = {}
					local function fn33(arg, arg2)
						local connection = arg:Connect(arg2)
						tbl24[#tbl24 + 1] = connection
						return connection
					end
					_G._StrikeAutoSpeedRange = math.clamp(math.floor((tonumber(_G._StrikeAutoSpeedRange) or 15) + 0.5), 1, 100)
					local tbl25 = { active = false, previous = nil, graceUntil = 0, conn = nil }
					local function fn34()
						pcall(strikeSpd.Refresh)
						if _G._StrikeSyncMobileSpeedBtns then
							pcall(_G._StrikeSyncMobileSpeedBtns)
						end
					end
					local function fn35(arg)
						local str9 = tostring(arg or ""):lower()
						return str9:find("bat") or str9:find("slap") or str9:find("medusa") or str9:find("head") or str9:find("stone")
					end
					local function candyIsCarrying(arg)
						if not arg then
							return false
						end
						local flag19 = v94:GetAttribute("Stealing") == true
						local flag20
						if flag19 then
							flag20 = flag19
						else
							local v95 = true
							flag20 = v94:GetAttribute("AntiKick") == v95
						end
						if flag20 or arg:GetAttribute("Stealing") == true then
							return true
						end
						for _, v95 in ipairs({ "Carrying", "IsCarrying", "Grabbed", "Holding", "StealHold", "HasGrab" }) do
							local flag21 = arg:FindFirstChild(v95, true)
							if flag21 then
								local value = flag21:IsA("BoolValue") and flag21.Value or flag21:IsA("ObjectValue") and flag21.Value
								if value then
									flag21 = value
								else
									flag21 = flag21:IsA("StringValue") and flag21.Value ~= ""
								end
							end
							if flag21 then
								return true
							end
						end
						for _, child in ipairs(arg:GetChildren()) do
							local str9 = child.Name:lower()
							if child:IsA("Tool") and not fn35(str9) then
								return true
							end
							local basePart = child:IsA("Model") and child:FindFirstChildWhichIsA("BasePart", true)
							local pos
							if basePart then
								pos = str9:find("brainrot") or str9:find("animal") or str9:find("carry") or str9:find("grab") or str9:find("steal") or str9:find("hold")
							else
								pos = basePart
							end
							if pos then
								return true
							end
						end
						return false
					end
					local function fn36()
						if tbl25.active then
							tbl25.graceUntil = tick() + 0.75
							return
						end
						tbl25.previous = { family = strikeSpd.family, carry = strikeSpd.carry }
						tbl25.active = true
						tbl25.graceUntil = tick() + 0.75
						strikeSpd.carry = true
						fn34()
					end
					local function fn37()
						if not tbl25.active then
							return
						end
						local previous = tbl25.previous
						local v95 = tbl25
						tbl25.active = false
						v95.previous = nil
						if previous then
							local v96 = strikeSpd
							local family = previous.family
							local carry = previous.carry
							strikeSpd.family = family
							v96.carry = carry
						end
						fn34()
					end
					local tbl26 = { spots = {}, nextScan = 0, latched = false, held = false, armed = true }
					local function fn38()
						local spots = {}
						local plots = workspace:FindFirstChild("Plots")
						if not plots then
							tbl26.spots = spots
							return
						end
						for _, child in ipairs(plots:GetChildren()) do
							local plotSign = child:FindFirstChild("PlotSign")
							plotSign = plotSign and plotSign:FindFirstChild("YourBase")
							if not (plotSign and plotSign:IsA("BillboardGui") and plotSign.Enabled == true) then
								local animalPodiums = child:FindFirstChild("AnimalPodiums")
								if animalPodiums then
									for _, child2 in ipairs(animalPodiums:GetChildren()) do
										local base = child2:FindFirstChild("Base")
										local spawnPart = base and (base:FindFirstChild("Spawn") or (base:IsA("BasePart") and base))
										if spawnPart then
											spots[#spots + 1] = spawnPart.Position
										end
									end
								end
							end
						end
						tbl26.spots = spots
					end
					local function fn39()
						if not tbl25.active then
							tbl25.previous = { family = strikeSpd.family, carry = strikeSpd.carry }
							tbl25.active = true
						end
						tbl25.graceUntil = tick() + 0.75
						strikeSpd.carry = true
						fn34()
					end
					local function fn40(arg)
						arg = arg and arg:FindFirstChild("HumanoidRootPart")
						if not arg then
							return false
						end
						local n32 = math.clamp(tonumber(_G._StrikeAutoSpeedRange) or 15, 1, 100)
						local strikeStealTargetPos = _G._StrikeStealTargetPos or _G._RaVeStealTargetPos
						if typeof(strikeStealTargetPos) == "Vector3" and (arg.Position - strikeStealTargetPos).Magnitude <= n32 then
							return true
						end
						local now2 = tick()
						if tbl26.nextScan <= now2 then
							tbl26.nextScan = now2 + 0.5
							fn38()
						end
						for _, spot in ipairs(tbl26.spots) do
							if (arg.Position - spot).Magnitude <= n32 then
								return true
							end
						end
						return false
					end
					local function strikeStartAutoSpeed()
						if tbl25.conn then
							tbl25.conn:Disconnect()
						end
						tbl25.conn = RunService.Heartbeat:Connect(function()
						    if _G._StrikeAutoSpeedOn ~= true then
						        fn37()
						        return
						    end
						    local character = v94.Character
						    if not character then
						        return
						    end
						    local carrying = candyIsCarrying(character)
						    local mode = tostring(_G._StrikeAutoSpeedMode or "On Pick Up")
						    if carrying then
						        tbl26.latched = true
						        tbl26.held = true
						        fn36()
						    elseif mode == "Soft Steal" and fn40(character) then
						        tbl26.armed = false
						        tbl26.held = true
						        fn39()
						    else
						        tbl26.held = false
						        if not fn40(character) then
						            tbl26.armed = true
						        end
						        if tick() >= tbl25.graceUntil then
						            fn37()
						        end
						    end
						end)
					end
					local function strikeStopAutoSpeed()
						if tbl25.conn then
							tbl25.conn:Disconnect()
							tbl25.conn = nil
						end
						local v95 = tbl26
						local v96 = tbl26
						tbl26.latched = false
						v95.held = false
						v96.armed = true
						fn37()
					end
					fn33(v94.CharacterAdded, function()
						local v95 = tbl26
						local v96 = tbl26
						local v97 = true
						tbl26.latched = false
						v95.held = false
						v96.armed = v97
					end)
					_G._StrikeStartAutoSpeed = strikeStartAutoSpeed
					_G._StrikeStopAutoSpeed = strikeStopAutoSpeed
					_G._AdaptStartAutoCarry = strikeStartAutoSpeed
					_G._AdaptStopAutoCarry = strikeStopAutoSpeed
					_G._CandyIsCarrying = candyIsCarrying
					_G.AutoCarrySpeed = { IsCarryingBrainrot = candyIsCarrying, Enable = fn36, Disable = fn37 }
					_G._StrikeAutoSpeedRuntime = { Destroy = function()
						strikeStopAutoSpeed()
						for _, v95 in ipairs(tbl24) do
							pcall(function()
								v95:Disconnect()
							end)
						end
						tbl24 = {}
						_G._StrikeAutoSpeedRuntime = nil
					end }
					strikeStartAutoSpeed()
				end
				strikeRunModule("module@11398", fn32)
			end
			do
				local function fn32()
					local v94 = localPlayer
					if _G._StrikeAntiRagdollRuntime and _G._StrikeAntiRagdollRuntime.Destroy then
						pcall(_G._StrikeAntiRagdollRuntime.Destroy)
					end
					local activeMode = nil
					local v1Conns = {}
					local v1Boosting = false
					local v1Cached = nil
					local v2Conn = nil
					local v2ResetCooldown = 0
					local v2Enabled = false
					local function isRagdollState(humanoid)
						if not humanoid then
							return false
						end
						local st = humanoid:GetState()
						return st == Enum.HumanoidStateType.Physics
							or st == Enum.HumanoidStateType.Ragdoll
							or st == Enum.HumanoidStateType.FallingDown
					end
					local function cacheCharV1()
						local char = v94.Character
						local hum = char and char:FindFirstChildOfClass("Humanoid")
						local root = char and char:FindFirstChild("HumanoidRootPart")
						if not hum or not root then
							v1Cached = nil
							_G._StrikeRagdollCache = {}
							return false
						end
						v1Cached = { character = char, humanoid = hum, root = root }
						_G._StrikeRagdollCache = v1Cached
						return true
					end
					local function stopV1()
						if v1Boosting and v1Cached and v1Cached.humanoid and v1Cached.humanoid.Parent then
							pcall(function()
								v1Cached.humanoid.WalkSpeed = 16
							end)
						end
						v1Boosting = false
						for _, conn in ipairs(v1Conns) do
							pcall(function()
								conn:Disconnect()
							end)
						end
						v1Conns = {}
						v1Cached = nil
						_G._StrikeRagdollCache = {}
					end
					local function stopV2()
						v2Enabled = false
						if v2Conn then
							pcall(function()
								v2Conn:Disconnect()
							end)
							v2Conn = nil
						end
						v2ResetCooldown = 0
					end
					local function startV1()
						stopV1()
						cacheCharV1()
						table.insert(v1Conns, RunService.RenderStepped:Connect(function()
							if activeMode ~= "v1" then
								return
							end
							local cam = workspace.CurrentCamera
							local hum = v1Cached and v1Cached.humanoid
							if cam and hum and hum.Parent and cam.CameraSubject ~= hum then
								cam.CameraSubject = hum
							end
						end))
						table.insert(v1Conns, v94.CharacterAdded:Connect(function()
							v1Boosting = false
							task.wait(0.5)
							if activeMode == "v1" then
								cacheCharV1()
							end
						end))
						task.spawn(function()
							while activeMode == "v1" do
								task.wait()
								if activeMode ~= "v1" then
									break
								end
								if not (v1Cached and v1Cached.character and v1Cached.character.Parent and v1Cached.humanoid and v1Cached.humanoid.Parent and v1Cached.root and v1Cached.root.Parent) then
									cacheCharV1()
								end
								local c = v1Cached
								local rag = c and c.humanoid and isRagdollState(c.humanoid)
								if rag then
									pcall(function()
										v94:SetAttribute("RagdollEndTime", workspace:GetServerTimeNow())
									end)
									for _, d in ipairs(c.character:GetDescendants()) do
										if d:IsA("BallSocketConstraint") or (d:IsA("Attachment") and d.Name:find("RagdollAttachment", 1, true)) then
											pcall(function()
												d:Destroy()
											end)
										elseif d:IsA("Motor6D") then
											d.Enabled = true
										end
									end
									if not v1Boosting then
										v1Boosting = true
										c.humanoid.WalkSpeed = 400
									end
									if c.humanoid.Health > 0 then
										c.humanoid:ChangeState(Enum.HumanoidStateType.Running)
									end
									c.humanoid.PlatformStand = false
									c.root.Anchored = false
								elseif v1Boosting and c and c.humanoid and c.humanoid.Parent then
									v1Boosting = false
									c.humanoid.WalkSpeed = 16
								end
							end
						end)
					end
					local function startV2()
						stopV2()
						v2Enabled = true
						v2Conn = RunService.Heartbeat:Connect(function()
							if not v2Enabled or activeMode ~= "v2" then
								return
							end
							local char = v94.Character
							local hum = char and char:FindFirstChildOfClass("Humanoid")
							local root = char and char:FindFirstChild("HumanoidRootPart")
							if not hum or not root or hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then
								return
							end
							local now = os.clock()
							if isRagdollState(hum) and now - v2ResetCooldown > 0.15 then
								v2ResetCooldown = now
								pcall(function()
									if hum:GetState() == Enum.HumanoidStateType.GettingUp or hum.Health <= 0 then
										return
									end
									hum:ChangeState(Enum.HumanoidStateType.GettingUp)
									local curVel = root.AssemblyLinearVelocity
									root.AssemblyLinearVelocity = Vector3.new(0, math.min(curVel.Y, 0), 0)
									root.AssemblyAngularVelocity = Vector3.zero
									for _, obj in ipairs(char:GetDescendants()) do
										if obj:IsA("Motor6D") or obj:IsA("Constraint") then
											obj.Enabled = true
										end
									end
									if workspace.CurrentCamera then
										workspace.CurrentCamera.CameraSubject = hum
									end
									local ps = v94:FindFirstChild("PlayerScripts")
									local pm = ps and ps:FindFirstChild("PlayerModule")
									local cm = pm and pm:FindFirstChild("ControlModule")
									if cm then
										local ok, mod = pcall(require, cm)
										if ok and mod and mod.Enable then
											mod:Enable()
										end
									end
									hum.AutoRotate = true
									hum.PlatformStand = false
									hum.Sit = false
								end)
							end
						end)
					end
					local function strikeStartAntiRagdoll()
						tbl20.AntiRagdoll = true
						local mode = _G._StrikeRagdollMode == "V2" and "v2" or "v1"
						if activeMode == mode then
							return
						end
						activeMode = nil
						stopV1()
						stopV2()
						activeMode = mode
						if mode == "v2" then
							startV2()
						else
							startV1()
						end
					end
					local function strikeStopAntiRagdoll()
						tbl20.AntiRagdoll = false
						activeMode = nil
						stopV1()
						stopV2()
					end
					local connection = v94.CharacterAdded:Connect(function()
						if not tbl20.AntiRagdoll then
							return
						end
						task.wait(0.25)
						if not tbl20.AntiRagdoll then
							return
						end
						activeMode = nil
						strikeStartAntiRagdoll()
					end)
					v81 = strikeStartAntiRagdoll
					v82 = strikeStopAntiRagdoll
					_G._StrikeStartAntiRagdoll = strikeStartAntiRagdoll
					_G._StrikeStopAntiRagdoll = strikeStopAntiRagdoll
					_G._StrikeAntiRagdollRuntime = {
						IsRagdolled = function()
							local char = v94.Character
							local hum = char and char:FindFirstChildOfClass("Humanoid")
							return isRagdollState(hum)
						end,
						Destroy = function()
							strikeStopAntiRagdoll()
							pcall(function()
								connection:Disconnect()
							end)
							_G._StrikeAntiRagdollRuntime = nil
						end,
					}
					if tbl20.AntiRagdoll then
						strikeStartAntiRagdoll()
					end
				end
				strikeRunModule("module@11650", fn32)
			end
		end
		do
			local function fn32()
				local v94 = localPlayer
				if _G._StrikeAnimPackRuntime and _G._StrikeAnimPackRuntime.Destroy then
					pcall(_G._StrikeAnimPackRuntime.Destroy)
				end
				local tbl24 = {}
				local function fn33(arg, arg2)
					local connection = arg:Connect(arg2)
					tbl24[#tbl24 + 1] = connection
					return connection
				end
				_G._StrikeAnimPack = _G._StrikeAnimPack or "Off"
				_G._AdaptAnimPack = _G._StrikeAnimPack
				_G._AdaptUnwalk = _G._AdaptUnwalk or { enabled = false, savedAnimate = nil }
				_G._AdaptStartUnwalk = function()
					local character = v94.Character
					if not character then
						return
					end
					local humanoid = character:FindFirstChildOfClass("Humanoid")
					if humanoid then
						for _, v95 in ipairs(humanoid:GetPlayingAnimationTracks()) do
							pcall(function()
								v95:Stop()
							end)
						end
					end
					local animate = character:FindFirstChild("Animate")
					if animate then
						_G._AdaptUnwalk.savedAnimate = animate:Clone()
						animate:Destroy()
					end
				end
				_G._AdaptStopUnwalk = function()
					_G._AdaptUnwalk.enabled = false
					local character = v94.Character
					if character and _G._AdaptUnwalk.savedAnimate then
						_G._AdaptUnwalk.savedAnimate:Clone().Parent = character
						_G._AdaptUnwalk.savedAnimate = nil
					end
				end
				_G._AdaptTryHard = _G._AdaptTryHard or { enabled = false, conn = nil, originalAnims = nil }
				_G._AdaptApplyTryHard = function()
					local tbl25 = {
						idle1 = "rbxassetid://133806214992291",
						idle2 = "rbxassetid://94970088341563",
						walk = "rbxassetid://707897309",
						run = "rbxassetid://707861613",
						jump = "rbxassetid://116936326516985",
						fall = "rbxassetid://116936326516985",
						climb = "rbxassetid://116936326516985",
						swim = "rbxassetid://116936326516985",
						swimidle = "rbxassetid://116936326516985",
					}
					local function fn34(arg)
						if not arg then
							return false
						end
						for _, v95 in pairs(tbl25) do
							if v95 == arg then
								return true
							end
						end
						return false
					end
					local function fn35(arg)
						arg = arg and arg:FindFirstChild("Animate")
						if not arg then
							return
						end
						local function fn36(arg2)
							return arg2 and arg2.AnimationId or nil
						end
						local originalAnims = {
							idle1 = fn36(arg.idle and arg.idle.Animation1),
							idle2 = fn36(arg.idle and arg.idle.Animation2),
							walk = fn36(arg.walk and arg.walk.WalkAnim),
							run = fn36(arg.run and arg.run.RunAnim),
							jump = fn36(arg.jump and arg.jump.JumpAnim),
							fall = fn36(arg.fall and arg.fall.FallAnim),
							climb = fn36(arg.climb and arg.climb.ClimbAnim),
							swim = fn36(arg.swim and arg.swim.Swim),
							swimidle = fn36(arg.swimidle and arg.swimidle.SwimIdle),
						}
						if not fn34(originalAnims.walk) then
							_G._AdaptTryHard.originalAnims = originalAnims
						end
					end
					local function fn36(arg)
						local animate = arg and arg:FindFirstChild("Animate")
						if not animate then
							return
						end
						local function fn37(arg2, animationId)
							if arg2 then
								arg2.AnimationId = animationId
							end
						end
						fn37(animate.idle and animate.idle.Animation1, tbl25.idle1)
						fn37(animate.idle and animate.idle.Animation2, tbl25.idle2)
						fn37(animate.walk and animate.walk.WalkAnim, tbl25.walk)
						fn37(animate.run and animate.run.RunAnim, tbl25.run)
						fn37(animate.jump and animate.jump.JumpAnim, tbl25.jump)
						fn37(animate.fall and animate.fall.FallAnim, tbl25.fall)
						fn37(animate.climb and animate.climb.ClimbAnim, tbl25.climb)
						fn37(animate.swim and animate.swim.Swim, tbl25.swim)
						fn37(animate.swimidle and animate.swimidle.SwimIdle, tbl25.swimidle)
					end
					if _G._AdaptTryHard.conn then
						_G._AdaptTryHard.conn:Disconnect()
						_G._AdaptTryHard.conn = nil
					end
					local character = v94.Character
					if character then
						fn35(character)
						fn36(character)
						local humanoid = character:FindFirstChildOfClass("Humanoid")
						if humanoid then
							for _, v95 in ipairs(humanoid:GetPlayingAnimationTracks()) do
								pcall(function()
									v95:Stop(0)
								end)
							end
							pcall(function()
								humanoid:ChangeState(Enum.HumanoidStateType.Running)
							end)
						end
					end
					_G._AdaptTryHard.enabled = true
					_G._AdaptTryHard.conn = v94.CharacterAdded:Connect(function(newCharacter)
					    if not _G._AdaptTryHard.enabled then
					        return
					    end
					    task.wait(0.4)
					    fn35(newCharacter)
					    fn36(newCharacter)
					end)
				end
				_G._AdaptStopTryHard = function()
					_G._AdaptTryHard.enabled = false
					if _G._AdaptTryHard.conn then
						_G._AdaptTryHard.conn:Disconnect()
						_G._AdaptTryHard.conn = nil
					end
					local character = v94.Character
					local animate = character and character:FindFirstChild("Animate")
					local originalAnims = _G._AdaptTryHard.originalAnims
					if animate and originalAnims then
						local function fn34(arg, animationId)
							if arg and animationId then
								arg.AnimationId = animationId
							end
						end
						fn34(animate.idle and animate.idle.Animation1, originalAnims.idle1)
						fn34(animate.idle and animate.idle.Animation2, originalAnims.idle2)
						fn34(animate.walk and animate.walk.WalkAnim, originalAnims.walk)
						fn34(animate.run and animate.run.RunAnim, originalAnims.run)
						fn34(animate.jump and animate.jump.JumpAnim, originalAnims.jump)
						fn34(animate.fall and animate.fall.FallAnim, originalAnims.fall)
						fn34(animate.climb and animate.climb.ClimbAnim, originalAnims.climb)
						fn34(animate.swim and animate.swim.Swim, originalAnims.swim)
						fn34(animate.swimidle and animate.swimidle.SwimIdle, originalAnims.swimidle)
					end
					character = character and character:FindFirstChildOfClass("Humanoid")
					if character then
						for _, v95 in ipairs(character:GetPlayingAnimationTracks()) do
							pcall(function()
								v95:Stop(0)
							end)
						end
					end
				end
				_G._RaVeAnimationPackList = _G._StrikeAnimPackList or {
					"Off",
					"Unwalk",
					"Try Hard",
					"Adidas Sports",
					"Adidas Community",
					"Adidas Aura",
					"Amazon Unboxed",
					"Astronaut",
					"Bubbly",
					"Cartoon",
					"Catwalk Glam",
					"Dancing Through Life",
					"Elder",
					"Knight",
					"Levitation",
					"Mage",
					"NFL",
					"Ninja",
					"No Boundaries",
					"Pirate",
					"Robot",
					"Rthro",
					"Stylish",
					"Superhero",
					"Toy",
					"Vampire",
					"Werewolf",
					"Wicked Popular",
					"Zombie",
				}
				_G._RaVeAnimationPacks = {
					Zombie = { { 616158929, 616158929 }, 616168032, 616163682, 616161997, 616157476, 616156119 },
					Knight = { { 657595757, 657595757 }, 657552124, 657564596, 658409194, 657600338, 658360781 },
					Elder = { { 845397899, 845397899 }, 845403856, 845386501, 845398858, 845397673, 845392038 },
					Astronaut = { { 891621366, 891621366 }, 891636393, 891636393, 891627522, 891617961, 891609353 },
					Pirate = { { 750781874, 750781874 }, 750785693, 750783738, 750782230, 750780242, 750779899 },
					Toy = { { 782841498, 782841498 }, 782843345, 782842708, 782847020, 782846423, 782843869 },
					Vampire = { { 1083445855, 1083445855 }, 1083473930, 1083462077, 1083455352, 1083443587, 1083439238 },
					Werewolf = { { 1083195517, 1083195517 }, 1083178339, 1083216690, 1083218792, 1083189019, 1083182000 },
					Rthro = { { 2510196951, 2510196951 }, 2510202577, 2510198475, 2510197830, 2510195892, 2510192778 },
					Stylish = {
						{ 616136790, 616136790 },
						616146177,
						616140816,
						616139451,
						616134815,
						616133594,
						616143378,
						616144772,
					},
					["Adidas Sports"] = {
						{ 18537376492, 18537371272 },
						18537392113,
						18537384940,
						18537380791,
						18537367238,
						18537363391,
						18537389531,
						18537387180,
					},
					["Adidas Community"] = {
						{ 122257458498464, 102357151005774 },
						122150855457006,
						82598234841035,
						75290611992385,
						98600215928904,
						88763136693023,
						133308483266208,
						109346520324160,
					},
					["Adidas Aura"] = {
						{ 110211186840347, 114191137265065 },
						83842218823011,
						118320322718866,
						109996626521204,
						95603166884636,
						97824616490448,
						134530128383903,
						94922130551805,
					},
					["Wicked Popular"] = {
						{ 118832222982049, 76049494037641 },
						92072849924640,
						72301599441680,
						104325245285198,
						121152442762481,
						131326830509784,
						99384245425157,
						113199415118199,
					},
					["Dancing Through Life"] = {
						{ 92849173543269, 132238900951109 },
						73718308412641,
						135515454877967,
						78508480717326,
						78147885297412,
						129447497744818,
						110657013921774,
						129183123083281,
					},
					["Catwalk Glam"] = {
						{ 133806214992291, 94970088341563 },
						109168724482748,
						81024476153754,
						116936326516985,
						92294537340807,
						119377220967554,
						134591743181628,
						98854111361360,
					},
					["No Boundaries"] = {
						{ 18747067405, 18747063918 },
						18747074203,
						18747070484,
						18747069148,
						18747062535,
						18747060903,
						18747073181,
						18747071682,
					},
					["Amazon Unboxed"] = {
						{ 98281136301627, 98281136301627 },
						90478085024465,
						134824450619865,
						121454505477205,
						94788218468396,
						121145883950231,
						105962919001086,
						129126268464847,
					},
					NFL = {
						{ 92080889861410, 74451233229259 },
						110358958299415,
						117333533048078,
						119846112151352,
						129773241321032,
						134630013742019,
						132697394189921,
						79090109939093,
					},
					Mage = {
						{ 10921144709, 10921145797 },
						10921152678,
						10921148209,
						10921149743,
						10921148939,
						10921143404,
						10921150788,
						10921151661,
					},
					Superhero = {
						{ 10921288909, 10921290167 },
						10921298616,
						10921291831,
						10921294559,
						10921293373,
						10921286911,
						10921295495,
						10921297391,
					},
					Robot = {
						{ 616088211, 616089559 },
						616095330,
						616091570,
						616090535,
						616087089,
						616086039,
						616092998,
						616094091,
					},
					Bubbly = {
						{ 910004836, 910009958 },
						910034870,
						910025107,
						910016857,
						910001910,
						909997997,
						910028158,
						910030921,
					},
					Cartoon = {
						{ 742637544, 742638445 },
						742640026,
						742638842,
						742637942,
						742637151,
						742636889,
						742639220,
						742639812,
					},
					Ninja = {
						{ 656117400, 656117400 },
						656121766,
						656118852,
						656117878,
						656115606,
						656114359,
						656119721,
						656121397,
					},
					Levitate = {
						{ 616006778, 616006778 },
						616013216,
						616013216,
						616008936,
						616005863,
						616003713,
						616011509,
						616012453,
					},
				}
				_G._RaVeAnimationPacks.Levitation = _G._RaVeAnimationPacks.Levitate
				_G._RaVeAnimationOriginals = _G._RaVeAnimationOriginals or setmetatable({}, { __mode = "k" })
				_G._RaVeApplyAnimationPack = function(arg)
					local adaptAnimPack = arg or "Off"
					_G._AdaptAnimPack = adaptAnimPack
					_G._StrikeAnimPack = adaptAnimPack
					local character = v94.Character
					local animate = character and character:FindFirstChild("Animate")
					if not animate then
						return
					end
					local function fn34(arg2, arg3)
						local v95 = animate:FindFirstChild(arg2)
						return v95 and v95:FindFirstChild(arg3)
					end
					local tbl25 = {}
					local idle = fn34("idle", "Animation1")
					local idle2 = fn34("idle", "Animation2")
					local walk = fn34("walk", "WalkAnim")
					local run = fn34("run", "RunAnim")
					local jump = fn34("jump", "JumpAnim")
					local fall = fn34("fall", "FallAnim")
					local climb = fn34("climb", "ClimbAnim")
					tbl25[1] = idle
					tbl25[2] = idle2
					tbl25[3] = walk
					tbl25[4] = run
					tbl25[5] = jump
					tbl25[6] = fall
					tbl25[7] = climb
					if not _G._RaVeAnimationOriginals[character] then
						local tbl26 = {}
						for i, v95 in ipairs(tbl25) do
							v95 = v95 and v95.AnimationId or nil
							tbl26[i] = v95
						end
						_G._RaVeAnimationOriginals[character] = tbl26
					end
					local tbl26 = _G._RaVeAnimationOriginals[character]
					local v95 = _G._RaVeAnimationPacks[adaptAnimPack]
					if v95 then
						tbl26 = {
							"rbxassetid://" .. v95[1][1],
							"rbxassetid://" .. v95[1][2],
							"rbxassetid://" .. v95[2],
							"rbxassetid://" .. v95[3],
							"rbxassetid://" .. v95[4],
							"rbxassetid://" .. v95[5],
							"rbxassetid://" .. v95[6],
						}
					end
					local humanoid = character:FindFirstChildOfClass("Humanoid")
					if humanoid then
						for _, v96 in ipairs(humanoid:GetPlayingAnimationTracks()) do
							pcall(function()
								v96:Stop(0)
							end)
						end
					end
					for i, v96 in ipairs(tbl25) do
						if v96 and tbl26 and tbl26[i] then
							v96.AnimationId = tbl26[i]
						end
					end
					pcall(function()
						animate.Disabled = true
						task.wait()
						animate.Disabled = false
					end)
				end
				_G._RaVeApplySelectedAnimation = function(arg)
					local str9 = arg or "Off"
					if _G._AdaptUnwalk and _G._AdaptUnwalk.enabled and str9 ~= "Unwalk" then
						_G._AdaptUnwalk.enabled = false
						pcall(_G._AdaptStopUnwalk)
					end
					if _G._AdaptTryHard and _G._AdaptTryHard.enabled and str9 ~= "Try Hard" then
						_G._AdaptTryHard.enabled = false
						pcall(_G._AdaptStopTryHard)
					end
					if str9 == "Unwalk" then
						_G._AdaptAnimPack = "Unwalk"
						_G._StrikeAnimPack = "Unwalk"
						tbl20.Unwalk = true
						if _G._AdaptUnwalk then
							_G._AdaptUnwalk.enabled = true
						end
						task.spawn(function()
							pcall(_G._AdaptStartUnwalk)
						end)
						if _G._StrikeRefreshSkinPreviewAnim then
							pcall(_G._StrikeRefreshSkinPreviewAnim)
						end
						return
					end
					tbl20.Unwalk = false
					if str9 == "Try Hard" then
						_G._AdaptAnimPack = "Try Hard"
						_G._StrikeAnimPack = "Try Hard"
						if _G._AdaptTryHard then
							_G._AdaptTryHard.enabled = true
						end
						task.spawn(function()
							pcall(_G._AdaptApplyTryHard)
						end)
						if _G._StrikeRefreshSkinPreviewAnim then
							pcall(_G._StrikeRefreshSkinPreviewAnim)
						end
						return
					end
					pcall(_G._RaVeApplyAnimationPack, str9)
					if _G._StrikeRefreshSkinPreviewAnim then
						pcall(_G._StrikeRefreshSkinPreviewAnim)
					end
				end
				fn33(v94.CharacterAdded, function(arg)
					if _G._AdaptUnwalk.enabled then
						task.wait(0.5)
						pcall(_G._AdaptStartUnwalk)
					end
					local strikeAnimPack = _G._StrikeAnimPack
					if strikeAnimPack and strikeAnimPack ~= "Off" and strikeAnimPack ~= "Unwalk" and strikeAnimPack ~= "Try Hard" then
						task.wait(0.2)
						pcall(_G._RaVeApplyAnimationPack, strikeAnimPack)
					end
				end)
				fn27 = function()
					tbl20.Unwalk = true
					_G._AdaptUnwalk.enabled = true
					_G._StrikeAnimPack = "Unwalk"
					_G._AdaptAnimPack = "Unwalk"
					if _G._StrikeRefreshAnimPack then
						pcall(_G._StrikeRefreshAnimPack)
					end
					pcall(_G._AdaptStartUnwalk)
				end
				fn28 = function()
					tbl20.Unwalk = false
					pcall(_G._AdaptStopUnwalk)
					if _G._StrikeRefreshSkinPreviewAnim then
						pcall(_G._StrikeRefreshSkinPreviewAnim)
					end
					if _G._StrikeAnimPack == "Unwalk" then
						_G._StrikeAnimPack = "Off"
						_G._AdaptAnimPack = "Off"
						if _G._StrikeRefreshAnimPack then
							pcall(_G._StrikeRefreshAnimPack)
						end
					end
				end
				_G._StrikeAnimPackRuntime = { Destroy = function()
					pcall(_G._AdaptStopTryHard)
					for _, v95 in ipairs(tbl24) do
						pcall(function()
							v95:Disconnect()
						end)
					end
					tbl24 = {}
					_G._StrikeAnimPackRuntime = nil
				end }
				if _G._StrikeAnimPack and _G._StrikeAnimPack ~= "Off" then
					task.spawn(function()
						pcall(_G._RaVeApplySelectedAnimation, _G._StrikeAnimPack)
					end)
				elseif _G._StrikeRefreshSkinPreviewAnim then
					task.defer(function() pcall(_G._StrikeRefreshSkinPreviewAnim) end)
				end
			end
			strikeRunModule("module@13451", fn32)
		end
	end
	do
		do
			local function fn32()
				local LP = localPlayer
				local Workspace = workspace
				if _G._StrikeTPBatRuntime and _G._StrikeTPBatRuntime.Destroy then
					pcall(_G._StrikeTPBatRuntime.Destroy)
				end
				if _G._CandyAntiVoid and type(_G._CandyAntiVoid.Destroy) == "function" then
					pcall(_G._CandyAntiVoid.Destroy)
				end
				if _G.AdaptAntiVoid and _G.AdaptAntiVoid.Stop then
					pcall(_G.AdaptAntiVoid.Stop)
				end
				_G._CandyAntiVoid = nil
				_G.AdaptAntiVoid = nil
				_G._AdaptStartTpBatAntiVoid = nil
				_G._AdaptStopTpBatAntiVoid = nil
				_G._AdaptSuspendAntiVoid = nil
				_G._AdaptAntiVoidBusy = nil
				local tbl24 = {}
				local function fn33(sig, cb)
					local conn = sig:Connect(cb)
					tbl24[#tbl24 + 1] = conn
					return conn
				end
				local TPBatState = _G._StrikeTPBatState
					or { enabled = false, connection = nil, hitCooldown = false, antiDieConnections = {}, lockedTarget = nil, version = "v1" }
				_G._StrikeTPBatState = TPBatState
				TPBatState.enabled = false
				TPBatState.hitCooldown = false
				TPBatState.lockedTarget = nil
				local v3CollideBackup = {}
				local hitTrack = nil
				local hitTriggered = false
				local function restoreV3Collide()
					for part, wasCollide in pairs(v3CollideBackup) do
						pcall(function()
							if part and part.Parent then
								part.CanCollide = wasCollide
							end
						end)
					end
					v3CollideBackup = {}
				end
				local function tpBatGetVersion()
					local uiMode = _G._StrikeTPBatMode
					if type(uiMode) == "string" then
						local upper = uiMode:upper()
						if upper == "V3" then
							return "v3"
						elseif upper == "V2" then
							return "v2"
						elseif upper == "V1" then
							return "v1"
						end
					end
					local v = _G.__ZeyHubbTPBatVersion or TPBatState.version or "v1"
					v = type(v) == "string" and v:lower() or "v1"
					if v == "v3" or v == "v2" then
						return v
					end
					return "v1"
				end
				TPBatState.version = tpBatGetVersion()
				_G.__ZeyHubbTPBatVersion = TPBatState.version
				local function tpBatDisconnectAntiDie()
					for _, conn in ipairs(TPBatState.antiDieConnections) do
						pcall(function()
							conn:Disconnect()
						end)
					end
					TPBatState.antiDieConnections = {}
					if _G._StrikeAntiDie ~= true then
						local character = LP.Character
						local humanoid = character and character:FindFirstChildOfClass("Humanoid")
						if humanoid and humanoid.Parent then
							pcall(function()
								humanoid.BreakJointsOnDeath = true
								humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
								humanoid:SetStateEnabled(Enum.HumanoidStateType.Dying, true)
							end)
						end
					end
				end
				local function tpBatHookAntiDie(character)
					tpBatDisconnectAntiDie()
					if not TPBatState.enabled or not character then
						return
					end
					local humanoid = character:FindFirstChildOfClass("Humanoid")
					if not humanoid then
						return
					end
					pcall(function()
						humanoid.BreakJointsOnDeath = false
						humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
						humanoid:SetStateEnabled(Enum.HumanoidStateType.Dying, false)
					end)
					local cooldown = false
					table.insert(
						TPBatState.antiDieConnections,
						humanoid:GetPropertyChangedSignal("Health"):Connect(function()
							if cooldown or not TPBatState.enabled or not humanoid.Parent or humanoid.Health > 0 then
								return
							end
							cooldown = true
							task.defer(function()
								pcall(function()
									if humanoid and humanoid.Parent then
										humanoid.Health = humanoid.MaxHealth
										humanoid:ChangeState(Enum.HumanoidStateType.Running)
									end
								end)
								task.wait(0.5)
								cooldown = false
							end)
						end)
					)
				end
				_G._AdaptTpBatAntiDie = {
					start = function()
						tpBatHookAntiDie(LP.Character)
					end,
					stop = tpBatDisconnectAntiDie,
					destroy = tpBatDisconnectAntiDie,
				}
				local function tpBatFindBat()
					local character = LP.Character
					if not character then
						return nil
					end
					local function isBat(tool)
						if not tool:IsA("Tool") then
							return false
						end
						local name = string.lower(tool.Name)
						return string.find(name, "bat", 1, true) ~= nil or string.find(name, "slap", 1, true) ~= nil
					end
					for _, child in ipairs(character:GetChildren()) do
						if isBat(child) then
							return child
						end
					end
					local backpack = LP:FindFirstChildOfClass("Backpack")
					if not backpack then
						return nil
					end
					for _, child in ipairs(backpack:GetChildren()) do
						if isBat(child) then
							local humanoid = character:FindFirstChildOfClass("Humanoid")
							if humanoid then
								pcall(function()
									humanoid:EquipTool(child)
								end)
							end
							return child
						end
					end
					return nil
				end
				local function tpBatSwing()
					if TPBatState.hitCooldown then
						return
					end
					TPBatState.hitCooldown = true
					pcall(function()
						local bat = tpBatFindBat()
						if not bat then
							return
						end
						bat:Activate()
						local remote = bat:FindFirstChildWhichIsA("RemoteEvent", true)
						if remote then
							pcall(function()
								remote:FireServer()
							end)
						end
					end)
					task.delay(0.05, function()
						TPBatState.hitCooldown = false
					end)
				end
				local function isRagdolled(hum)
					if not hum then
						return false
					end
					if hum.PlatformStand then
						return true
					end
					local st = hum:GetState()
					return st == Enum.HumanoidStateType.Physics
						or st == Enum.HumanoidStateType.Ragdoll
						or st == Enum.HumanoidStateType.FallingDown
				end
				local function checkOffAfterHit(targetRoot)
					if _G._StrikeTpBatOffAfterHit ~= true or hitTriggered then
						return
					end
					local tHum = targetRoot and targetRoot.Parent and targetRoot.Parent:FindFirstChildOfClass("Humanoid")
					if not tHum then
						return
					end
					if not hitTrack or hitTrack.hum ~= tHum then
						hitTrack = {
							hum = tHum,
							health = tHum.Health,
							ragdolled = isRagdolled(tHum),
							expires = os.clock() + 2.5,
						}
						return
					end
					if not hitTrack.hum or not hitTrack.hum.Parent or os.clock() > hitTrack.expires then
						hitTrack = nil
						return
					end
					local didHit = tHum.Health < hitTrack.health - 0.01
					if not didHit and not hitTrack.ragdolled and isRagdolled(tHum) then
						didHit = true
					end
					if didHit then
						hitTriggered = true
						hitTrack = nil
						task.defer(function()
							if _G._AdaptTpBatForceOff then
								pcall(_G._AdaptTpBatForceOff)
							end
						end)
					end
				end
				local function tpBatTick()
					_G._StrikeTPBatMoving = false
					if not TPBatState.enabled then
						return
					end
					local character = LP.Character
					if not character then
						return
					end
					local root = character:FindFirstChild("HumanoidRootPart")
					local humanoid = character:FindFirstChildOfClass("Humanoid")
					if not root or not humanoid or humanoid.Health <= 0 then
						return
					end
					local version = tpBatGetVersion()
					TPBatState.version = version
					local removeCamShake = _G._StrikeRemoveCamShake == true
					local function isValidTarget(player)
						if not player or player == LP or not player.Character then
							return false
						end
						local tr = player.Character:FindFirstChild("HumanoidRootPart")
						local th = player.Character:FindFirstChildOfClass("Humanoid")
						return tr and th and th.Health > 0
					end
					if version == "v3" then
						local closestPlayer, closestDistance = nil, math.huge
						for _, player in ipairs(Players:GetPlayers()) do
							if player ~= LP and player.Character then
								local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
								local targetHumanoid = player.Character:FindFirstChildOfClass("Humanoid")
								if targetRoot and targetHumanoid and targetHumanoid.Health > 0 then
									local distance = (root.Position - targetRoot.Position).Magnitude
									if distance < closestDistance then
										closestDistance, closestPlayer = distance, player
									end
								end
							end
						end
						if not closestPlayer then
							return
						end
						local targetCharacter = closestPlayer.Character
						local targetRoot = targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart")
						if not targetRoot then
							return
						end
						_G._StrikeTPBatMoving = true
						root.CFrame = CFrame.new(targetRoot.Position + Vector3.new(0, 0.9, 0))
						root.AssemblyLinearVelocity = targetRoot.AssemblyLinearVelocity
						if not removeCamShake then
							local cam = Workspace.CurrentCamera
							if cam then
								cam.CFrame = CFrame.new(cam.CFrame.Position, targetRoot.Position)
							end
						end
						checkOffAfterHit(targetRoot)
						tpBatSwing()
						for _, part in ipairs(character:GetDescendants()) do
							if part:IsA("BasePart") then
								if v3CollideBackup[part] == nil then
									v3CollideBackup[part] = part.CanCollide
								end
								part.CanCollide = false
							end
						end
					elseif version == "v2" then
						local locked = TPBatState.lockedTarget
						if locked and not isValidTarget(locked) then
							TPBatState.lockedTarget = nil
							locked = nil
						end
						local closestPlayer, closestDistance = locked, math.huge
						if locked then
							local tr = locked.Character:FindFirstChild("HumanoidRootPart")
							closestDistance = (root.Position - tr.Position).Magnitude
						end
						if not closestPlayer then
							for _, player in ipairs(Players:GetPlayers()) do
								if isValidTarget(player) then
									local tr = player.Character:FindFirstChild("HumanoidRootPart")
									local distance = (root.Position - tr.Position).Magnitude
									if distance < closestDistance then
										closestDistance, closestPlayer = distance, player
									end
								end
							end
							if closestPlayer then
								TPBatState.lockedTarget = closestPlayer
							end
						end
						if not closestPlayer then
							return
						end
						local targetRoot = closestPlayer.Character:FindFirstChild("HumanoidRootPart")
						if not targetRoot then
							return
						end
						_G._StrikeTPBatMoving = true
						local look = targetRoot.CFrame.LookVector
						local behind = targetRoot.Position - look * 3.2 + Vector3.new(0, 0.5, 0)
						if closestDistance > 4 then
							root.CFrame = CFrame.new(behind, targetRoot.Position)
						elseif closestDistance > 1.5 then
							root.CFrame = CFrame.new(root.Position:Lerp(behind, 0.55), targetRoot.Position)
						else
							root.CFrame = CFrame.new(root.Position, targetRoot.Position)
						end
						pcall(function()
							root.AssemblyLinearVelocity = Vector3.zero
							root.AssemblyAngularVelocity = Vector3.zero
						end)
						if not removeCamShake then
							local cam = Workspace.CurrentCamera
							if cam then
								cam.CFrame = CFrame.new(cam.CFrame.Position, targetRoot.Position + Vector3.new(0, 0.6, 0))
							end
						end
						checkOffAfterHit(targetRoot)
						tpBatSwing()
					else
						local closestPlayer, closestDistance = nil, math.huge
						for _, player in ipairs(Players:GetPlayers()) do
							if player ~= LP and player.Character then
								local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
								local targetHumanoid = player.Character:FindFirstChildOfClass("Humanoid")
								if targetRoot and targetHumanoid and targetHumanoid.Health > 0 then
									local distance = (root.Position - targetRoot.Position).Magnitude
									if distance < closestDistance then
										closestDistance, closestPlayer = distance, player
									end
								end
							end
						end
						if not closestPlayer then
							return
						end
						local targetRoot = closestPlayer.Character and closestPlayer.Character:FindFirstChild("HumanoidRootPart")
						if not targetRoot then
							return
						end
						_G._StrikeTPBatMoving = true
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
						if not removeCamShake then
							local cam = Workspace.CurrentCamera
							if cam then
								cam.CFrame = CFrame.new(cam.CFrame.Position, targetRoot.Position + Vector3.new(0, 0.5, 0))
							end
						end
						checkOffAfterHit(targetRoot)
						tpBatSwing()
					end
				end
				local function tpBatSetEnabled(value)
					local enable = value == true
					local wasActive = TPBatState.enabled == true
					if enable and _G._StrikeBatBypassOn == true then
						if type(_G._StrikeSetBatBypassToggle) == "function" then
							pcall(_G._StrikeSetBatBypassToggle, false)
						elseif type(_G._StrikeStopBatBypass) == "function" then
							pcall(_G._StrikeStopBatBypass)
						end
						if type(_G._StrikeSetMobileBtnState) == "function" then
							pcall(_G._StrikeSetMobileBtnState, "batBypass", false)
						end
					end
					if enable then
						if _G._StrikeSuppressBodyLock then
							pcall(_G._StrikeSuppressBodyLock, "tpBat")
						end
					end
					TPBatState.enabled = enable
					_G._StrikeTPBatOn = enable
					flag16 = enable
					_G._AdaptTpBatActive = enable
					if not enable then
						_G._StrikeTPBatMoving = false
					end
					hitTrack = nil
					hitTriggered = false
					if not enable then
						TPBatState.lockedTarget = nil
					end
					if enable then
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
						restoreV3Collide()
						local character = LP.Character
						local root = character and character:FindFirstChild("HumanoidRootPart")
						if root then
							pcall(function()
								if root.SetNetworkOwner then
									root:SetNetworkOwner(LP)
								end
							end)
						end
						if wasActive and _G._StrikeUnsuppressBodyLock then
							pcall(_G._StrikeUnsuppressBodyLock, true, "tpBat")
						end
					end
					if _G._StrikeSetMobileBtnState then
						pcall(_G._StrikeSetMobileBtnState, "tpBat", enable)
					end
					if _G._StrikeSyncMobileBtns then
						pcall(_G._StrikeSyncMobileBtns)
					end
					return enable
				end
				local function strikeStartTPBat()
					return tpBatSetEnabled(true)
				end
				local function strikeStopTPBat()
					return tpBatSetEnabled(false)
				end
				_G._StrikeStartTPBat = strikeStartTPBat
				_G._StrikeStopTPBat = strikeStopTPBat
				_G._AdaptStartTpBat = strikeStartTPBat
				_G._AdaptStopTpBat = strikeStopTPBat
				_G._AdaptTpBatForceOff = function()
					tpBatSetEnabled(false)
					if tbl21 and tbl21.TPBat then
						pcall(tbl21.TPBat, false)
					end
					if _G._StrikeSetMobileBtnState then
						pcall(_G._StrikeSetMobileBtnState, "tpBat", false)
					end
					if _G._StrikeSyncMobileBtns then
						pcall(_G._StrikeSyncMobileBtns)
					end
					if _G.KRIXSaveNow then
						pcall(_G.KRIXSaveNow)
					end
				end
				local function strikeToggleTPBat()
					local nextState = tpBatSetEnabled(not TPBatState.enabled)
					if tbl21 and tbl21.TPBat then
						pcall(tbl21.TPBat, nextState)
					end
					return nextState
				end
				_G._StrikeToggleTPBat = strikeToggleTPBat
				fn33(LP.CharacterAdded, function(character)
					if TPBatState.enabled then
						task.wait(0.1)
						if TPBatState.enabled then
							tpBatHookAntiDie(character)
						end
					end
				end)
				fn33(UserInputService.InputBegan, function(arg, arg2)
					if arg2 then
						return
					end
					if not strikeIsBindableInput(arg) then
						return
					end
					if _G._StrikeKeyCaptureActive and _G._StrikeKeyCaptureActive() then
						return
					end
					if tbl17.TPBat and tbl17.TPBat ~= Enum.KeyCode.Unknown and arg.KeyCode == tbl17.TPBat then
						strikeToggleTPBat()
					end
				end)
				_G._StrikeTPBatRuntime = {
					Destroy = function()
						_G._StrikeTPBatMoving = false
						tpBatSetEnabled(false)
						for _, connection in ipairs(tbl24) do
							pcall(function()
								connection:Disconnect()
							end)
						end
						tbl24 = {}
						_G._StrikeTPBatRuntime = nil
					end,
				}
				if _G._StrikeTPBatOn then
					_G._StrikeTPBatOn = false
					tpBatSetEnabled(true)
				end
			end
			strikeRunModule("module@14811", fn32)
		end
	end
	do
		local function fn32()
			local v94 = localPlayer
			local RunService = game:GetService("RunService")
			if _G._StrikeDropRuntime and _G._StrikeDropRuntime.Destroy then
				pcall(_G._StrikeDropRuntime.Destroy)
			end
			local adaptDrop = _G._AdaptDrop or { active = false }
			_G._AdaptDrop = adaptDrop
			local _tick, _V3new, _V3zero = tick, Vector3.new, Vector3.zero
			local _CFnew, _RayParams_new = CFrame.new, RaycastParams.new
			local sourceTask, pendingTasks = task, {}
			local taskTracker = setmetatable({
				spawn = function(fn, ...)
					local thread = sourceTask.spawn(fn, ...)
					pendingTasks[#pendingTasks + 1] = thread
					return thread
				end,
				delay = function(delaySec, fn, ...)
					local thread = sourceTask.delay(delaySec, fn, ...)
					pendingTasks[#pendingTasks + 1] = thread
					return thread
				end,
			}, { __index = sourceTask })
			local function cancelPending()
				local current = coroutine.running()
				local retained = {}
				for _, thread in ipairs(pendingTasks) do
					if thread ~= current then
						pcall(sourceTask.cancel, thread)
					else
						retained[#retained + 1] = thread
					end
				end
				pendingTasks = retained
			end
			local DROP_ASCEND_DURATION = 0.2
			local DROP_ASCEND_SPEED = 150
			local dropActive = false
			local lastDropTime = 0
			local dropConnections = {}
			local _dropConn = nil
			local function syncDropActiveState(on)
				local isOn = on == true
				dropActive = isOn
				_G.dropActive = isOn
				_G.IsDropping = isOn
				adaptDrop.active = isOn
				if _G._StrikeSetMobileBtnState then
					pcall(_G._StrikeSetMobileBtnState, "drop", isOn)
				end
			end
			local function getKillHubDropMode()
				local mode = _G._StrikeDropType
				if mode == "Fling" or mode == "Stand Drop" or mode == "STAND" then
					return 1
				end
				return 2
			end
			local function isAutoBatCurrentlyOn()
				return _G._VezyBatAimbotOn == true or flag14 == true or flag14 == true
			end
			local function pauseAutoBatForDrop()
				if _G._StrikeSetAimbotToggle then
					pcall(_G._StrikeSetAimbotToggle, false)
				end
				flag14 = false
				_G._VezyBatAimbotOn = false
				if _G.VezyStopBatAimbot then
					pcall(_G.VezyStopBatAimbot)
				end
				if _G._StrikeSetMobileBtnState then
					pcall(_G._StrikeSetMobileBtnState, "batLock", false)
				end
			end
			local function resumeAutoBatAfterDrop()
				if _G._StrikeSetAimbotToggle then
					pcall(_G._StrikeSetAimbotToggle, true)
				end
				flag14 = true
				_G._VezyBatAimbotOn = true
				if _G.VezyStartBatAimbotDispatch then
					pcall(_G.VezyStartBatAimbotDispatch)
				elseif _G.VezyStartBatAimbot then
					pcall(_G.VezyStartBatAimbot)
				end
				if _G._StrikeSetMobileBtnState then
					pcall(_G._StrikeSetMobileBtnState, "batLock", true)
				end
			end
			local function stopDropBrainrot()
				syncDropActiveState(false)
				if _dropConn then
					pcall(function()
						_dropConn:Disconnect()
					end)
					_dropConn = nil
				end
				for _, t in ipairs(dropConnections) do
					if type(t) == "thread" then
						pcall(sourceTask.cancel, t)
					elseif typeof(t) == "RBXScriptConnection" or type(t) == "userdata" then
						pcall(function()
							t:Disconnect()
						end)
					end
				end
				dropConnections = {}
				cancelPending()
				local c = v94.Character
				if c then
					local root = c:FindFirstChild("HumanoidRootPart")
					if root then
						root.AssemblyLinearVelocity = _V3zero
					end
				end
			end
			local function executeKillHubDrop()
				if dropActive then
					return
				end
				local char = v94.Character
				local root = char and char:FindFirstChild("HumanoidRootPart")
				local hum = char and char:FindFirstChildOfClass("Humanoid")
				if not root or not hum then
					return
				end
				local dropMode = getKillHubDropMode()
				if dropMode == 1 then
					local speedH = 0
					if root then
						local vel = root.AssemblyLinearVelocity
						speedH = _V3new(vel.X, 0, vel.Z).Magnitude
					end
					local cooldown = (speedH > 5) and 0.6 or 0.25
					if _tick() - lastDropTime < cooldown then
						return
					end
					lastDropTime = _tick()
					syncDropActiveState(true)
					local wasAutoBat = false
					if isAutoBatCurrentlyOn() then
						wasAutoBat = true
						pauseAutoBatForDrop()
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
						syncDropActiveState(false)
						local c = v94.Character
						if c then
							local r = c:FindFirstChild("HumanoidRootPart")
							local h = c:FindFirstChildOfClass("Humanoid")
							if r then
								r.AssemblyLinearVelocity = _V3zero
								r.AssemblyAngularVelocity = _V3zero
								if r.Position.Y < -100 then
									r.CFrame = _CFnew(r.Position.X, 5, r.Position.Z)
								end
								local rp = _RayParams_new()
								rp.FilterDescendantsInstances = { c }
								rp.FilterType = Enum.RaycastFilterType.Exclude
								local rr = workspace:Raycast(r.Position, _V3new(0, -2000, 0), rp)
								if rr then
									local off = ((h and h.HipHeight) or 2) + (r.Size.Y / 2)
									r.CFrame = _CFnew(r.Position.X, rr.Position.Y + off, r.Position.Z)
								end
								if h and h.Health > 0 then
									pcall(function()
										h:ChangeState(Enum.HumanoidStateType.Running)
									end)
								end
							end
						end
						if wasAutoBat then
							resumeAutoBatAfterDrop()
						end
					end
					local flingThread = nil
					flingThread = taskTracker.spawn(function()
						local startTime = _tick()
						while dropActive and (_tick() - startTime) < 0.25 do
							RunService.Heartbeat:Wait()
							local c = v94.Character
							local r = c and c:FindFirstChild("HumanoidRootPart")
							if not r then
								break
							end
							local vel = r.AssemblyLinearVelocity
							vel = _V3new(0, vel.Y, 0)
							r.AssemblyLinearVelocity = vel * 10000 + _V3new(0, 10000, 0)
							RunService.RenderStepped:Wait()
							if r and r.Parent then
								r.AssemblyLinearVelocity = vel
							end
							RunService.Stepped:Wait()
							if r and r.Parent then
								r.AssemblyLinearVelocity = vel + _V3new(0, 0.1, 0)
							end
						end
						finishDrop(flingThread)
					end)
					table.insert(dropConnections, flingThread)
					taskTracker.delay(0.35, function()
						if dropActive then
							finishDrop(flingThread)
						end
					end)
					return
				end
				if isAutoBatCurrentlyOn() then
					pauseAutoBatForDrop()
				end
				syncDropActiveState(true)
				local t0 = _tick()
				if _dropConn then
					_dropConn:Disconnect()
					_dropConn = nil
				end
				_dropConn = RunService.Heartbeat:Connect(function()
					local r = char and char:FindFirstChild("HumanoidRootPart")
					if not r then
						if _dropConn then
							_dropConn:Disconnect()
							_dropConn = nil
						end
						syncDropActiveState(false)
						return
					end
					if _tick() - t0 >= DROP_ASCEND_DURATION then
						if _dropConn then
							_dropConn:Disconnect()
							_dropConn = nil
						end
						local rp = _RayParams_new()
						rp.FilterDescendantsInstances = { char }
						rp.FilterType = Enum.RaycastFilterType.Exclude
						local rr = workspace:Raycast(r.Position, _V3new(0, -2000, 0), rp)
						if rr then
							local hum2 = char:FindFirstChildOfClass("Humanoid")
							local off = ((hum2 and hum2.HipHeight) or 2) + (r.Size.Y / 2)
							r.CFrame = _CFnew(r.Position.X, rr.Position.Y + off, r.Position.Z)
							r.AssemblyLinearVelocity = _V3zero
						end
						syncDropActiveState(false)
						return
					end
					r.AssemblyLinearVelocity = _V3new(r.AssemblyLinearVelocity.X, DROP_ASCEND_SPEED, r.AssemblyLinearVelocity.Z)
				end)
			end
			local function runDropBrainrot(setVisual)
				if dropActive then
					return false
				end
				cancelPending()
				if _G._StrikeStopAutoTPForAction then
					pcall(_G._StrikeStopAutoTPForAction)
				end
				executeKillHubDrop()
				if setVisual then
					pcall(setVisual, dropActive == true)
				end
				return dropActive == true
			end
			v91 = runDropBrainrot
			_G.doDrop = runDropBrainrot
			_G._AdaptRunDrop = runDropBrainrot
			_G._StrikeRunDrop = runDropBrainrot
			_G._StrikeStopDrop = stopDropBrainrot
			_G._AdaptSetDropMode = function(arg)
				if arg == "Fling" or arg == "STAND" or arg == "Stand Drop" then
					_G._StrikeDropType = "Fling"
				else
					_G._StrikeDropType = "Jump Drop"
				end
				if _G._StrikeRefreshDropType then
					pcall(_G._StrikeRefreshDropType)
				end
			end
			_G._StrikeDropRuntime = { Destroy = function()
				stopDropBrainrot()
				_G._StrikeDropRuntime = nil
			end }
		end
		strikeRunModule("module@15088", fn32)
	end
	do
		local function fn32()
			local v94 = localPlayer
			if _G._StrikeTPDownRuntime and _G._StrikeTPDownRuntime.Destroy then
				pcall(_G._StrikeTPDownRuntime.Destroy)
			end
			local tbl24 = {}
			local autoTPConn = nil
			local _strikeAutoTPPauseToken = 0
			local function fn33(arg, arg2)
				local connection = arg:Connect(arg2)
				tbl24[#tbl24 + 1] = connection
				return connection
			end
			local function doAutoTPDown(force)
				local char = v94.Character
				if not char then
					return
				end
				local hrp = char:FindFirstChild("HumanoidRootPart")
				if not hrp then
					return
				end
				local hum = char:FindFirstChildOfClass("Humanoid")
				if not hum then
					return
				end
				if not force then
					if hum.FloorMaterial ~= Enum.Material.Air then
						return
					end
					local triggerHeight = math.clamp(tonumber(_G._StrikeAutoTPDownHeightTrigger) or 20, 1, 500)
					if hrp.Position.Y < triggerHeight then
						return
					end
				end
				hrp.CFrame = CFrame.new(hrp.Position.X, -7, hrp.Position.Z)
					* CFrame.Angles(0, select(2, hrp.CFrame:ToEulerAnglesYXZ()), 0)
				hrp.AssemblyLinearVelocity = Vector3.zero
			end
			local function startAutoTPDown()
				if autoTPConn then
					pcall(task.cancel, autoTPConn)
					autoTPConn = nil
				end
				_G._StrikeAutoTPDownEnabled = true
				autoTPConn = task.spawn(function()
					while _G._StrikeAutoTPDownEnabled and not fn26() do
						task.wait(0.1)
						pcall(function()
							doAutoTPDown(false)
						end)
					end
					autoTPConn = nil
				end)
			end
			local function stopAutoTPDown()
				_G._StrikeAutoTPDownEnabled = false
				_strikeAutoTPPauseToken = _strikeAutoTPPauseToken + 1
				if autoTPConn then
					pcall(task.cancel, autoTPConn)
					autoTPConn = nil
				end
			end
			local function stopAutoTPForAction()
				if not _G._StrikeAutoTPDownEnabled then
					return
				end
				_strikeAutoTPPauseToken = _strikeAutoTPPauseToken + 1
				local pauseToken = _strikeAutoTPPauseToken
				if autoTPConn then
					pcall(task.cancel, autoTPConn)
					autoTPConn = nil
				end
				task.spawn(function()
					task.wait(0.75)
					while _G._StrikeAutoTPDownEnabled
						and not fn26()
						and pauseToken == _strikeAutoTPPauseToken
						and _G._AdaptDrop and _G._AdaptDrop.active == true do
						task.wait(0.1)
					end
					if _G._StrikeAutoTPDownEnabled
						and not fn26()
						and pauseToken == _strikeAutoTPPauseToken
						and not autoTPConn then
						startAutoTPDown()
					end
				end)
			end
			local function runTPDown(fromButton)
				pcall(function()
					doAutoTPDown(true)
				end)
				if fromButton then
					if _G._StrikeClearMobileFlash then
						pcall(_G._StrikeClearMobileFlash, "tpDown")
					elseif _G._StrikeSetMobileBtnState then
						pcall(_G._StrikeSetMobileBtnState, "tpDown", false, true)
					end
				elseif _G._StrikeFlashMobileBtn then
					pcall(_G._StrikeFlashMobileBtn, "tpDown", 0.045)
				elseif _G._StrikeSetMobileBtnState then
					pcall(_G._StrikeSetMobileBtnState, "tpDown", false, true)
				end
			end
			_G._StrikeStartAutoTPDown = startAutoTPDown
			_G._StrikeStopAutoTPDown = stopAutoTPDown
			_G._StrikeStopAutoTPForAction = stopAutoTPForAction
			_G._StrikeRunTPDown = runTPDown
			_G.StrikeRunTPDown = runTPDown
			_G._StrikeTPDownRuntime = { Destroy = function()
				stopAutoTPDown()
				for _, connection in ipairs(tbl24) do
					pcall(function()
						connection:Disconnect()
					end)
				end
				tbl24 = {}
				if _G._StrikeRunTPDown == runTPDown then
					_G._StrikeRunTPDown = nil
				end
				if _G.StrikeRunTPDown == runTPDown then
					_G.StrikeRunTPDown = nil
				end
				if _G._StrikeStartAutoTPDown == startAutoTPDown then
					_G._StrikeStartAutoTPDown = nil
				end
				if _G._StrikeStopAutoTPDown == stopAutoTPDown then
					_G._StrikeStopAutoTPDown = nil
				end
				if _G._StrikeStopAutoTPForAction == stopAutoTPForAction then
					_G._StrikeStopAutoTPForAction = nil
				end
				_G._StrikeTPDownRuntime = nil
			end }
			if _G._StrikeAutoTPDownEnabled == true then
				startAutoTPDown()
			end
		end
		strikeRunModule("module@15229", fn32)
	end
end
do
	do
		do
			local function fn32()
				if _G._StrikeGuardsRuntime and _G._StrikeGuardsRuntime.Destroy then
					pcall(_G._StrikeGuardsRuntime.Destroy)
				end
				local function safeDisconnectGuard(conn)
					if conn then
						pcall(function()
							conn:Disconnect()
						end)
					end
				end
				local AntiDieModule = { enabled = false, healthConn = nil, diedConn = nil, charConn = nil, humanoid = nil, _reviving = false }
				local function disconnectAntiDieHum()
					safeDisconnectGuard(AntiDieModule.healthConn)
					AntiDieModule.healthConn = nil
					safeDisconnectGuard(AntiDieModule.diedConn)
					AntiDieModule.diedConn = nil
					AntiDieModule.humanoid = nil
				end
				local function activateOnCharacter(char)
					if not AntiDieModule.enabled then
						return
					end
					char = char or localPlayer.Character or localPlayer.CharacterAdded:Wait()
					local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 3)
					if not hum or not AntiDieModule.enabled then
						return
					end
					disconnectAntiDieHum()
					AntiDieModule.humanoid = hum
					pcall(function()
						hum.BreakJointsOnDeath = false
						hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
						hum:SetStateEnabled(Enum.HumanoidStateType.Dying, false)
					end)
					local function revive()
						if not AntiDieModule.enabled or not char.Parent or not hum.Parent or AntiDieModule._reviving then
							return
						end
						AntiDieModule._reviving = true
						pcall(function()
							hum.Health = hum.MaxHealth
							hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
							if hum.Health > 0 then
								hum:ChangeState(Enum.HumanoidStateType.Running)
							end
						end)
						task.delay(0.2, function()
							AntiDieModule._reviving = false
						end)
					end
					AntiDieModule.healthConn = hum:GetPropertyChangedSignal("Health"):Connect(function()
						if hum.Health <= 0 then
							revive()
						end
					end)
					AntiDieModule.diedConn = hum.Died:Connect(function()
						task.defer(revive)
					end)
				end
				function AntiDieModule.start()
					AntiDieModule.enabled = true
					_G._StrikeAntiDie = true
					safeDisconnectGuard(AntiDieModule.charConn)
					AntiDieModule.charConn = localPlayer.CharacterAdded:Connect(function(char)
						if AntiDieModule.enabled then
							task.defer(activateOnCharacter, char)
						end
					end)
					task.defer(activateOnCharacter, localPlayer.Character)
				end
				function AntiDieModule.stop()
					AntiDieModule.enabled = false
					_G._StrikeAntiDie = false
					safeDisconnectGuard(AntiDieModule.charConn)
					AntiDieModule.charConn = nil
					local hum = AntiDieModule.humanoid
					disconnectAntiDieHum()
					if hum and hum.Parent then
						pcall(function()
							hum.BreakJointsOnDeath = true
							hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
							hum:SetStateEnabled(Enum.HumanoidStateType.Dying, true)
						end)
					end
				end
				_G.AntiDie = AntiDieModule
				_G.startAntiDie = AntiDieModule.start
				_G.stopAntiDie = AntiDieModule.stop
				local AntiBatModule = { enabled = false, hbConn = nil, rsConn = nil, charConn = nil, diedConn = nil, healthConn = nil, spiking = false, savedVel = nil, deadPaused = false }
				local ANTIBAT_RANGE = 4000
				local AntiFlingModule = { enabled = false, connection = nil, threshold = 80, spinThreshold = 40 }
				function AntiFlingModule.start()
					AntiFlingModule.enabled = true
					_G._StrikeAntiFling = true
					safeDisconnectGuard(AntiFlingModule.connection)
					AntiFlingModule.connection = RunService.Heartbeat:Connect(function()
						if not AntiFlingModule.enabled or _G._StrikeResetting == true then
							return
						end
						if AntiBatModule.spiking or _G._StrikeAntiBat == true then
							return
						end
						local live = _G._RaVeLiveSpeed
						if type(live) == "table" and tonumber(live.t) and (os.clock() - tonumber(live.t)) <= 0.3 then
							return
						end
						local char = localPlayer.Character
						local root = char and char:FindFirstChild("HumanoidRootPart")
						local hum = char and char:FindFirstChildOfClass("Humanoid")
						if not root or (hum and (hum.Health <= 0 or hum.SeatPart)) then
							return
						end
						local vel = root.AssemblyLinearVelocity
						if Vector3.new(vel.X, 0, vel.Z).Magnitude > AntiFlingModule.threshold then
							pcall(function()
								root.AssemblyLinearVelocity = Vector3.new(0, vel.Y, 0)
								root.AssemblyAngularVelocity = Vector3.zero
							end)
						elseif root.AssemblyAngularVelocity.Magnitude > AntiFlingModule.spinThreshold then
							pcall(function()
								root.AssemblyAngularVelocity = Vector3.zero
							end)
						end
					end)
				end
				function AntiFlingModule.stop()
					AntiFlingModule.enabled = false
					_G._StrikeAntiFling = false
					safeDisconnectGuard(AntiFlingModule.connection)
					AntiFlingModule.connection = nil
				end
				_G._StrikeAntiFlingModule = AntiFlingModule
				_G._StrikeStartAntiFling = AntiFlingModule.start
				_G._StrikeStopAntiFling = AntiFlingModule.stop
				local function restoreAntiBatVelocity()
					if not AntiBatModule.spiking then
						return
					end
					AntiBatModule.spiking = false
					local saved = AntiBatModule.savedVel
					AntiBatModule.savedVel = nil
					local character = localPlayer.Character
					local hrp = character and character:FindFirstChild("HumanoidRootPart")
					local hum = character and character:FindFirstChildOfClass("Humanoid")
					if not hrp or not hrp.Parent then
						return
					end
					if _G._StrikeResetting == true or (hum and (hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead)) then
						if hrp.AssemblyLinearVelocity.Magnitude > 250 then
							hrp.AssemblyLinearVelocity = saved or Vector3.zero
						end
						return
					end
					local externalMotion = (_G._VezyBatAimbotOn == true)
						or (_G._StrikeBatBypassOn == true)
						or (_G._StrikeTPBatMoving == true)
						or (_G._AdaptDrop and _G._AdaptDrop.active == true)
						or (_G._StrikeAutoPathActive and _G._StrikeAutoPathActive() == true)
					if not externalMotion and hum and hum.Health > 0 and not hum.PlatformStand and hum.MoveDirection.Magnitude > 0.05 then
						local st = hum:GetState()
						if st ~= Enum.HumanoidStateType.Physics and st ~= Enum.HumanoidStateType.Ragdoll and st ~= Enum.HumanoidStateType.FallingDown then
							local live = _G._RaVeLiveSpeed
							local liveSpd = (type(live) == "table" and tonumber(live.t) and (os.clock() - tonumber(live.t)) <= 0.15) and tonumber(live.v) or nil
							if not liveSpd or liveSpd <= 0 then
								liveSpd = tonumber(_G._StrikeGetSpeed and _G._StrikeGetSpeed()) or 0
							end
							if liveSpd > 0 then
								local u = hum.MoveDirection.Unit
								local curY = saved and saved.Y or hrp.AssemblyLinearVelocity.Y
								hrp.AssemblyLinearVelocity = Vector3.new(u.X * liveSpd, curY, u.Z * liveSpd)
								return
							end
						end
					end
					if saved then
						hrp.AssemblyLinearVelocity = saved
					end
				end
				local function pauseAntiBatForDeath()
					AntiBatModule.deadPaused = true
					AntiBatModule.spiking = false
					local saved = AntiBatModule.savedVel
					AntiBatModule.savedVel = nil
					local character = localPlayer.Character
					local hrp = character and character:FindFirstChild("HumanoidRootPart")
					if hrp and hrp.Parent and hrp.AssemblyLinearVelocity.Magnitude > 250 then
						hrp.AssemblyLinearVelocity = saved or Vector3.zero
					end
				end
				local function hookAntiBatDeathWatcher()
					safeDisconnectGuard(AntiBatModule.diedConn)
					AntiBatModule.diedConn = nil
					safeDisconnectGuard(AntiBatModule.healthConn)
					AntiBatModule.healthConn = nil
					local char = localPlayer.Character
					local hum = char and char:FindFirstChildOfClass("Humanoid")
					if not hum then
						return
					end
					AntiBatModule.diedConn = hum.Died:Connect(function()
						if _G._StrikeAntiDie ~= true and _G._StrikeTPBatOn ~= true then
							pauseAntiBatForDeath()
						end
					end)
					AntiBatModule.healthConn = hum:GetPropertyChangedSignal("Health"):Connect(function()
						if hum.Health <= 0 and _G._StrikeAntiDie ~= true and _G._StrikeTPBatOn ~= true then
							pauseAntiBatForDeath()
						end
					end)
				end
				function AntiBatModule.stop()
					AntiBatModule.enabled = false
					AntiBatModule.deadPaused = false
					_G._StrikeAntiBat = false
					safeDisconnectGuard(AntiBatModule.hbConn)
					AntiBatModule.hbConn = nil
					safeDisconnectGuard(AntiBatModule.rsConn)
					AntiBatModule.rsConn = nil
					safeDisconnectGuard(AntiBatModule.diedConn)
					AntiBatModule.diedConn = nil
					safeDisconnectGuard(AntiBatModule.healthConn)
					AntiBatModule.healthConn = nil
					restoreAntiBatVelocity()
				end
				function AntiBatModule.start()
					AntiBatModule.stop()
					AntiBatModule.enabled = true
					AntiBatModule.deadPaused = false
					_G._StrikeAntiBat = true
					hookAntiBatDeathWatcher()
					AntiBatModule.rsConn = RunService.RenderStepped:Connect(function()
						if AntiBatModule.spiking then
							restoreAntiBatVelocity()
						end
					end)
					AntiBatModule.hbConn = RunService.Heartbeat:Connect(function()
						if not AntiBatModule.enabled or AntiBatModule.deadPaused or _G._StrikeResetting == true then
							return
						end
						task.defer(function()
							if not AntiBatModule.enabled or AntiBatModule.deadPaused or AntiBatModule.spiking or _G._StrikeResetting == true then
								return
							end
							if (_G._VezyBatAimbotOn == true)
								or (_G._StrikeBatBypassOn == true)
								or (_G._StrikeTPBatMoving == true)
								or (_G._AdaptDrop and _G._AdaptDrop.active == true)
								or (_G._StrikeAutoPathActive and _G._StrikeAutoPathActive() == true) then
								return
							end
							local character = localPlayer.Character
							local hrp = character and character:FindFirstChild("HumanoidRootPart")
							local hum = character and character:FindFirstChildOfClass("Humanoid")
							if not hrp or (hum and (hum.Health <= 0 or hum.SeatPart or hum.PlatformStand)) then
								return
							end
							if hum then
								local st = hum:GetState()
								if st == Enum.HumanoidStateType.Dead or st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown then
									return
								end
							end
							local v = hrp.AssemblyLinearVelocity
							AntiBatModule.savedVel = v
							AntiBatModule.spiking = true
							hrp.AssemblyLinearVelocity = Vector3.new(
								math.random(-ANTIBAT_RANGE, ANTIBAT_RANGE),
								v.Y,
								math.random(-ANTIBAT_RANGE, ANTIBAT_RANGE)
							)
						end)
					end)
				end
				AntiBatModule.charConn = localPlayer.CharacterAdded:Connect(function()
					AntiBatModule.spiking = false
					AntiBatModule.savedVel = nil
					AntiBatModule.deadPaused = false
					task.wait(0.3)
					if AntiBatModule.enabled then
						AntiBatModule.start()
					end
				end)
				_G._StrikeAntiBatModule = AntiBatModule
				_G.startAntiBat = AntiBatModule.start
				_G.stopAntiBat = AntiBatModule.stop
				if _G._StrikeAntiBat == true then
					AntiBatModule.start()
				end
				if _G._StrikeAntiDie == true then
					AntiDieModule.start()
				end
				if _G._StrikeAntiFling == true then
					AntiFlingModule.start()
				end
				_G._StrikeGuardsRuntime = { Destroy = function()
					safeDisconnectGuard(AntiBatModule.charConn)
					AntiBatModule.charConn = nil
					AntiBatModule.stop()
					AntiDieModule.stop()
					AntiFlingModule.stop()
					_G._StrikeGuardsRuntime = nil
				end }
			end
			strikeRunModule("module@16225", fn32)
		end
	end
	do
		do
			local function fn32()
				if _G._StrikeTronTrailRuntime and _G._StrikeTronTrailRuntime.Destroy then
					pcall(_G._StrikeTronTrailRuntime.Destroy)
				end
				local _tron = { objects = {}, trails = {}, moving = false }
				local _tronHB = nil
				local charRemConn = nil
				local function getThemeAccent()
					if typeof(_G._StrikeAccent) == "Color3" then
						return _G._StrikeAccent
					end
					if typeof(color) == "Color3" then
						return color
					end
					return Color3.fromRGB(235, 236, 240)
				end
				local function clearTronTrail()
					_tron.root, _tron.humanoid, _tron.position, _tron.color = nil, nil, nil, nil
					_tron.moving = false
					for _, object in ipairs(_tron.objects) do
						pcall(function()
							object:Destroy()
						end)
					end
					_tron.objects, _tron.trails = {}, {}
				end
				local function buildTronTrail(root, humanoid)
					clearTronTrail()
					_tron.root, _tron.humanoid, _tron.position = root, humanoid, root.Position
					for _, object in ipairs(root:GetChildren()) do
						if object:GetAttribute("ZeyTronEffect") == true then
							object:Destroy()
						end
					end
					local layers = {
						{ name = "Aurora", top = 0.90, bottom = -1.10, alpha = 0.68, lifetime = 0.50 },
						{ name = "Blade", top = 0.12, bottom = -0.12, alpha = 0.05, lifetime = 0.44 },
						{ name = "Edge", top = 0.045, bottom = -0.045, alpha = 0, lifetime = 0.36 },
					}
					for index, layer in ipairs(layers) do
						local attachments = {}
						for i, height in ipairs({ layer.top, layer.bottom }) do
							local attachment = Instance.new("Attachment")
							attachment.Name = "ZeyTron" .. layer.name .. i
							attachment.Position = Vector3.new(0, height, root.Size.Z * 0.5 + 0.35)
							attachment:SetAttribute("ZeyTronEffect", true)
							attachment.Parent = root
							attachments[i] = attachment
							_tron.objects[#_tron.objects + 1] = attachment
						end
						local object = Instance.new("Trail")
						_tron.objects[#_tron.objects + 1] = object
						object.Name = "ZeyTron" .. layer.name
						object:SetAttribute("ZeyTronEffect", true)
						object.Attachment0, object.Attachment1 = attachments[1], attachments[2]
						object.Enabled = false
						object.FaceCamera = true
						object.Lifetime = layer.lifetime
						object.MinLength = 0.03
						object.MaxLength = 28
						object.LightEmission = 1
						object.LightInfluence = 0
						object.WidthScale = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 1),
							NumberSequenceKeypoint.new(0.35, 0.9),
							NumberSequenceKeypoint.new(0.80, 0.32),
							NumberSequenceKeypoint.new(1, 0),
						})
						object.Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, layer.alpha),
							NumberSequenceKeypoint.new(0.35, math.min(0.95, layer.alpha + 0.13)),
							NumberSequenceKeypoint.new(0.8, 0.83),
							NumberSequenceKeypoint.new(1, 1),
						})
						object.Parent = root
						_tron.trails[index] = object
					end
				end
				local function refreshTronColor(forcedColor)
					local accent = typeof(forcedColor) == "Color3" and forcedColor or getThemeAccent()
					if accent == _tron.color then
						return
					end
					_tron.color = accent
					for index, object in ipairs(_tron.trails) do
						local light = accent:Lerp(Color3.new(1, 1, 1), index == 3 and 0.68 or 0.24)
						object.Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0, light),
							ColorSequenceKeypoint.new(0.28, accent),
							ColorSequenceKeypoint.new(1, accent:Lerp(Color3.new(0, 0, 0), 0.22)),
						})
					end
				end
				local function stepTronTrail(dt)
					if _G._StrikeTronTrail ~= true then
						return
					end
					local character = localPlayer.Character
					local root = character and character:FindFirstChild("HumanoidRootPart")
					local humanoid = character and character:FindFirstChildOfClass("Humanoid")
					if not root or not humanoid or humanoid.Health <= 0 then
						if _tron.root then
							clearTronTrail()
						end
						return
					end
					if _tron.root ~= root or not _tron.trails[1] or not _tron.trails[1].Parent then
						buildTronTrail(root, humanoid)
					end
					refreshTronColor()
					local position = root.Position
					local delta = position - (_tron.position or position)
					_tron.position = position
					local distance = Vector3.new(delta.X, 0, delta.Z).Magnitude
					local teleported = dt <= 0 or dt > 0.25 or delta.Magnitude > math.max(24, dt * 600)
					local moving = not teleported and distance / math.max(dt, 0.001) > 2.5 and not humanoid.Sit
					if teleported then
						for _, object in ipairs(_tron.trails) do
							object:Clear()
						end
					end
					if _tron.moving ~= moving then
						_tron.moving = moving
						for _, object in ipairs(_tron.trails) do
							if moving then
								object:Clear()
							end
							object.Enabled = moving
						end
					end
				end
				local function setTronTrail(on)
					_G._StrikeTronTrail = on == true
					if _G._StrikeTronTrail then
						if not _tronHB then
							_tronHB = RunService.Heartbeat:Connect(stepTronTrail)
						end
					else
						if _tronHB then
							_tronHB:Disconnect()
							_tronHB = nil
						end
						clearTronTrail()
					end
				end
				_G._StrikeSetTronTrail = setTronTrail
				_G._StrikeRefreshTronColor = refreshTronColor
				charRemConn = localPlayer.CharacterRemoving:Connect(function()
					clearTronTrail()
				end)
				_G._StrikeTronTrailRuntime = {
					Destroy = function()
						if _tronHB then
							_tronHB:Disconnect()
							_tronHB = nil
						end
						if charRemConn then
							charRemConn:Disconnect()
							charRemConn = nil
						end
						clearTronTrail()
						_G._StrikeTronTrailRuntime = nil
					end,
				}
				if _G._StrikeTronTrail == true then
					setTronTrail(true)
				end
			end
			strikeRunModule("module@tron", fn32)
		end
	end
	do
		do
			local function fn32()
				_G._AdaptSkyOrder = _G._VezySkyThemeNames or {
					"None",
					"Purple Dream",
					"Neon City",
					"Amethyst",
					"Golden Hour",
					"Frost Moon",
					"Rose Gold",
					"Abyss",
					"Matrix",
					"Candy",
					"Retro Sun",
					"Night",
					"Aurora",
					"Sunset",
					"Galaxy",
					"Cyber",
					"Sakura",
					"Pink Night",
					"Blood Moon",
					"Emerald Dawn",
					"Volcanic",
					"Arctic",
					"Midnight Ocean",
					"Vaporwave",
					"Toxic",
					"Solar Eclipse",
					"Hellscape",
					"Heaven",
					"Storm",
					"Sunrise",
					"Deep Space",
					"Lavender Dream",
					"Inferno",
					"Mint Sky",
				}
				_G._AdaptSkyPresets = {
					None = { kind = "off" },
					Off = { kind = "off" },
					Crimson = {
						clock = 20.5,
						brightness = 2.1,
						ambient = { 160, 50, 60 },
						outAmb = { 180, 60, 100 },
						sky = { stars = 2500, moon = 16, sun = 0, moonTex = true },
						atm = { dens = 0.55, color = { 232, 52, 68 }, decay = { 130, 20, 35 }, glare = 1.6, haze = 2.2 },
						clouds = { cover = 0.45, dens = 0.6, color = { 150, 40, 55 } },
					},
					["Neon City"] = {
						clock = 21.5,
						brightness = 2.3,
						ambient = { 110, 90, 170 },
						outAmb = { 120, 100, 180 },
						sky = { stars = 3000, moon = 14 },
						atm = { dens = 0.5, color = { 90, 240, 255 }, decay = { 255, 40, 180 }, glare = 2.4, haze = 2.6 },
						clouds = { cover = 0.35, dens = 0.55, color = { 130, 110, 220 } },
					},
					Amethyst = {
						clock = 19,
						brightness = 2.4,
						ambient = { 150, 110, 200 },
						outAmb = { 160, 120, 210 },
						sky = { stars = 1800, moon = 18, sun = 0 },
						atm = {
							dens = 0.45,
							color = { 170, 110, 255 },
							decay = { 90, 50, 170 },
							glare = 1.5,
							haze = 1.9,
						},
						clouds = { cover = 0.5, dens = 0.5, color = { 190, 150, 255 } },
					},
					["Golden Hour"] = {
						clock = 17.6,
						brightness = 3,
						ambient = { 230, 180, 110 },
						outAmb = { 240, 190, 120 },
						sky = { sun = 24, stars = 0, moon = 0 },
						atm = {
							dens = 0.42,
							color = { 255, 200, 90 },
							decay = { 255, 200, 60 },
							glare = 2.6,
							haze = 2,
						},
						clouds = { cover = 0.45, dens = 0.45, color = { 255, 225, 170 } },
					},
					["Frost Moon"] = {
						clock = 23.5,
						brightness = 1.9,
						ambient = { 140, 170, 210 },
						outAmb = { 150, 180, 220 },
						sky = { stars = 5500, moon = 26, sun = 0, moonTex = true },
						atm = { dens = 0.4, color = { 150, 200, 255 }, decay = { 70, 110, 180 }, glare = 0.8, haze = 1.4 },
					},
					["Rose Gold"] = {
						clock = 7,
						brightness = 2.9,
						ambient = { 230, 170, 150 },
						outAmb = { 240, 180, 200 },
						sky = { sun = 18, stars = 0, moon = 0 },
						atm = {
							dens = 0.38,
							color = { 255, 170, 200 },
							decay = { 230, 130, 110 },
							glare = 2,
							haze = 1.8,
						},
						clouds = { cover = 0.5, dens = 0.4, color = { 255, 215, 200 } },
					},
					Abyss = {
						clock = 0.5,
						brightness = 1.1,
						ambient = { 40, 50, 70 },
						outAmb = { 50, 60, 80 },
						sky = { stars = 9000, moon = 10, sun = 0 },
						atm = { dens = 0.7, color = { 10, 25, 50 }, decay = { 0, 10, 30 }, glare = 0.2, haze = 2.8 },
					},
					Matrix = {
						clock = 22,
						brightness = 1.8,
						ambient = { 70, 200, 80 },
						outAmb = { 80, 200, 90 },
						sky = { stars = 4000, moon = 12, sun = 0 },
						atm = {
							dens = 0.55,
							color = { 30, 220, 70 },
							decay = { 10, 110, 30 },
							glare = 1.2,
							haze = 2.4,
						},
						clouds = { cover = 0.55, dens = 0.7, color = { 40, 110, 55 } },
					},
					Candy = {
						clock = 12.5,
						brightness = 3.4,
						ambient = { 220, 170, 210 },
						outAmb = { 230, 180, 220 },
						sky = { sun = 12, stars = 0 },
						atm = {
							dens = 0.35,
							color = { 255, 170, 230 },
							decay = { 170, 200, 255 },
							glare = 1.8,
							haze = 1.7,
						},
						clouds = { cover = 0.65, dens = 0.45, color = { 255, 235, 250 } },
					},
					["Retro Sun"] = {
						clock = 18.2,
						brightness = 2.5,
						ambient = { 210, 110, 150 },
						outAmb = { 220, 120, 200 },
						sky = { sun = 30, stars = 800, moon = 0 },
						atm = { dens = 0.5, color = { 255, 90, 140 }, decay = { 120, 40, 200 }, glare = 3, haze = 2.6 },
						clouds = { cover = 0.3, dens = 0.5, color = { 255, 150, 190 } },
					},
					Night = {
						clock = 26,
						brightness = 2,
						ambient = { 110, 100, 130 },
						outAmb = { 120, 110, 140 },
						sky = { stars = 4000, moon = 22, sun = 0, moonTex = true },
						atm = {
							dens = 0.45,
							color = { 120, 60, 180 },
							decay = { 60, 20, 100 },
							glare = 0.5,
							haze = 1.2,
						},
					},
					Aurora = {
						clock = 14,
						brightness = 3,
						ambient = { 150, 120, 200 },
						outAmb = { 200, 140, 200 },
						atm = {
							dens = 0.55,
							color = { 255, 80, 200 },
							decay = { 255, 20, 150 },
							glare = 2.5,
							haze = 3,
						},
						clouds = { cover = 0.7, dens = 0.7, color = { 255, 240, 250 } },
					},
					Sunset = {
						clock = 17.2,
						brightness = 2.5,
						ambient = { 170, 120, 100 },
						outAmb = { 180, 130, 110 },
						sky = { stars = 0, sun = 25, moon = 0 },
						atm = { dens = 0.5, color = { 255, 130, 60 }, decay = { 255, 80, 30 }, glare = 2, haze = 2.5 },
						clouds = { cover = 0.55, dens = 0.55, color = { 255, 200, 140 } },
					},
					Galaxy = {
						clock = 0,
						brightness = 1.5,
						ambient = { 70, 60, 100 },
						outAmb = { 80, 100, 110 },
						sky = { stars = 10000, moon = 30, sun = 0 },
						atm = {
							dens = 0.25,
							color = { 40, 20, 80 },
							decay = { 20, 10, 50 },
							glare = 0.3,
							haze = 0.5,
						},
					},
					Cyber = {
						clock = 21,
						brightness = 2.2,
						ambient = { 90, 130, 170 },
						outAmb = { 100, 140, 180 },
						sky = { stars = 2000, moon = 12 },
						atm = {
							dens = 0.4,
							color = { 0, 200, 255 },
							decay = { 150, 0, 255 },
							glare = 2,
							haze = 2,
						},
						clouds = { cover = 0.4, dens = 0.6, color = { 100, 200, 255 } },
					},
					Sakura = {
						clock = 11,
						brightness = 3.5,
						ambient = { 170, 150, 200 },
						outAmb = { 180, 160, 170 },
						sky = { sun = 6 },
						atm = {
							dens = 0.3,
							color = { 255, 200, 220 },
							decay = { 255, 170, 200 },
							glare = 1,
							haze = 1.5,
						},
						clouds = { cover = 0.6, dens = 0.4, color = { 255, 250, 252 } },
					},
					["Pink Night"] = {
						clock = 23,
						brightness = 2.2,
						ambient = { 120, 60, 110 },
						outAmb = { 140, 100, 120 },
						sky = { stars = 5000, moon = 22, sun = 0, moonTex = true },
						atm = { dens = 0.5, color = { 255, 80, 180 }, decay = { 140, 30, 100 }, glare = 0.7, haze = 1.4 },
						clouds = { cover = 0.3, dens = 0.5, color = { 180, 90, 150 } },
					},
					["Blood Moon"] = {
						clock = 22.5,
						brightness = 1.6,
						ambient = { 130, 40, 40 },
						outAmb = { 150, 50, 50 },
						sky = { stars = 1500, moon = 28, sun = 0, moonTex = true },
						atm = {
							dens = 0.6,
							color = { 220, 30, 30 },
							decay = { 120, 10, 10 },
							glare = 1.4,
							haze = 2,
						},
						clouds = { cover = 0.5, dens = 0.7, color = { 120, 30, 30 } },
					},
					["Emerald Dawn"] = {
						clock = 6.5,
						brightness = 2.8,
						ambient = { 140, 170, 140 },
						outAmb = { 140, 180, 150 },
						sky = { sun = 18, moon = 0, stars = 0 },
						atm = {
							dens = 0.4,
							color = { 80, 200, 140 },
							decay = { 40, 150, 90 },
							glare = 1.8,
							haze = 2.2,
						},
						clouds = { cover = 0.5, dens = 0.5, color = { 200, 255, 220 } },
					},
					Volcanic = {
						clock = 19,
						brightness = 2,
						ambient = { 180, 80, 40 },
						outAmb = { 200, 90, 50 },
						sky = { stars = 200, sun = 12, moon = 0 },
						atm = { dens = 0.75, color = { 255, 60, 0 }, decay = { 180, 20, 0 }, glare = 3, haze = 3.5 },
						clouds = { cover = 0.8, dens = 0.7, color = { 120, 40, 20 } },
					},
					Arctic = {
						clock = 9,
						brightness = 3.2,
						ambient = { 200, 220, 235 },
						outAmb = { 210, 230, 245 },
						sky = { sun = 10, stars = 0, moon = 0 },
						atm = {
							dens = 0.3,
							color = { 180, 220, 255 },
							decay = { 140, 200, 240 },
							glare = 2,
							haze = 1.8,
						},
						clouds = { cover = 0.7, dens = 0.6, color = { 250, 253, 255 } },
					},
					["Midnight Ocean"] = {
						clock = 1.5,
						brightness = 1.7,
						ambient = { 60, 90, 140 },
						outAmb = { 70, 100, 140 },
						sky = { stars = 6000, moon = 24, sun = 0, moonTex = true },
						atm = { dens = 0.5, color = { 20, 60, 140 }, decay = { 10, 30, 90 }, glare = 0.6, haze = 1.5 },
					},
					Vaporwave = {
						clock = 19.5,
						brightness = 2.4,
						ambient = { 180, 120, 200 },
						outAmb = { 190, 130, 210 },
						sky = { stars = 10, moon = 14 },
						atm = {
							dens = 0.4,
							color = { 255, 100, 220 },
							decay = { 120, 60, 255 },
							glare = 2.2,
							haze = 2.4,
						},
						clouds = { cover = 0.5, dens = 0.5, color = { 200, 150, 255 } },
					},
					Toxic = {
						clock = 13,
						brightness = 2.5,
						ambient = { 140, 180, 80 },
						outAmb = { 200, 190, 90 },
						atm = { dens = 0.55, color = { 100, 220, 40 }, decay = { 60, 150, 20 }, glare = 1.8, haze = 2.6 },
						clouds = { cover = 0.65, dens = 0.7, color = { 180, 255, 120 } },
					},
					["Solar Eclipse"] = {
						clock = 12,
						brightness = 0.9,
						ambient = { 50, 40, 60 },
						outAmb = { 60, 50, 70 },
						sky = { stars = 3500, sun = 22, moon = 0 },
						atm = {
							dens = 0.5,
							color = { 255, 140, 40 },
							decay = { 30, 20, 40 },
							glare = 2.8,
							haze = 1.8,
						},
					},
					Hellscape = {
						clock = 18,
						brightness = 1.8,
						ambient = { 200, 60, 30 },
						outAmb = { 220, 100, 40 },
						sky = { stars = 100, sun = 30, moon = 0 },
						atm = {
							dens = 0.85,
							color = { 255, 30, 0 },
							decay = { 120, 0, 0 },
							glare = 3.5,
							haze = 4,
						},
						clouds = { cover = 0.95, dens = 0.95, color = { 80, 20, 10 } },
					},
					Heaven = {
						clock = 12,
						brightness = 4,
						ambient = { 240, 135, 210 },
						outAmb = { 250, 245, 220 },
						sky = { sun = 16, moon = 0, stars = 0 },
						atm = {
							dens = 0.25,
							color = { 255, 250, 220 },
							decay = { 255, 240, 200 },
							glare = 3,
							haze = 1.5,
						},
						clouds = { cover = 0.85, dens = 0.5, color = { 255, 255, 255 } },
					},
					Storm = {
						clock = 15,
						brightness = 1.4,
						ambient = { 90, 90, 110 },
						outAmb = { 100, 100, 120 },
						sky = { stars = 0, sun = 6, moon = 0 },
						atm = {
							dens = 0.65,
							color = { 80, 90, 120 },
							decay = { 40, 50, 80 },
							glare = 0.5,
							haze = 3,
						},
						clouds = { cover = 0.95, dens = 0.95, color = { 60, 65, 80 } },
					},
					Sunrise = {
						clock = 6.2,
						brightness = 2.8,
						ambient = { 220, 180, 130 },
						outAmb = { 230, 190, 140 },
						sky = { sun = 22, stars = 0, moon = 0 },
						atm = {
							dens = 0.45,
							color = { 255, 180, 100 },
							decay = { 255, 140, 80 },
							glare = 2.4,
							haze = 2.2,
						},
						clouds = { cover = 0.4, dens = 0.4, color = { 255, 220, 180 } },
					},
					["Deep Space"] = {
						clock = 0,
						brightness = 1,
						ambient = { 30, 25, 50 },
						outAmb = { 40, 35, 60 },
						sky = { stars = 15000, moon = 0, sun = 0 },
						atm = { dens = 0.08, color = { 15, 5, 40 }, decay = { 5, 0, 20 }, glare = 0.2, haze = 0.3 },
					},
					["Lavender Dream"] = {
						clock = 18.5,
						brightness = 2.6,
						ambient = { 180, 160, 220 },
						outAmb = { 190, 170, 230 },
						sky = { stars = 800, moon = 16, sun = 0 },
						atm = {
							dens = 0.4,
							color = { 200, 160, 255 },
							decay = { 200, 120, 220 },
							glare = 1.4,
							haze = 1.8,
						},
						clouds = { cover = 0.55, dens = 0.5, color = { 220, 200, 255 } },
					},
					Inferno = {
						clock = 17.5,
						brightness = 2.2,
						ambient = { 220, 100, 40 },
						outAmb = { 135, 110, 50 },
						sky = { sun = 20, moon = 0, stars = 0 },
						atm = { dens = 0.6, color = { 255, 90, 20 }, decay = { 200, 40, 0 }, glare = 3, haze = 3.2 },
						clouds = { cover = 0.7, dens = 0.7, color = { 200, 80, 40 } },
					},
					["Mint Sky"] = {
						clock = 10,
						brightness = 3.2,
						ambient = { 180, 230, 210 },
						outAmb = { 190, 240, 220 },
						sky = { sun = 10 },
						atm = {
							dens = 0.32,
							color = { 150, 255, 210 },
							decay = { 100, 220, 180 },
							glare = 1.6,
							haze = 1.6,
						},
						clouds = { cover = 0.5, dens = 0.45, color = { 240, 255, 250 } },
					},
				}
				_G._AdaptSkyMode = _G._VezyCustomSkyMode or _G._AdaptSkyMode or "None"
				if type(_G._AdaptSkyMode) == "string" and (_G._AdaptSkyMode:lower() == "off" or _G._AdaptSkyMode == "") then
					_G._AdaptSkyMode = "None"
				end
				_G._AdaptClearSky = function()
					for _, child in ipairs(Lighting:GetChildren()) do
						if child:GetAttribute("_AdaptSky") then
							pcall(function()
								child:Destroy()
							end)
						end
					end
					local terrain = workspace:FindFirstChildOfClass("Terrain")
					if terrain then
						for _, child in ipairs(terrain:GetChildren()) do
							if child:GetAttribute("_AdaptSky") then
								pcall(function()
									child:Destroy()
								end)
							end
						end
					end
				end
				_G._AdaptStartSky = function(adaptSkyMode)
					_G._AdaptClearSky()
					local v94 = Lighting
					adaptSkyMode = adaptSkyMode or _G._AdaptSkyMode or "None"
					if type(adaptSkyMode) == "string" and (adaptSkyMode:lower() == "off" or adaptSkyMode:lower() == "none" or adaptSkyMode == "") then
						adaptSkyMode = "None"
					end
					local v95 = _G._AdaptSkyPresets[adaptSkyMode]
					local function fn33(arg)
						return Color3.fromRGB(arg[1], arg[2], arg[3])
					end
					if not v95 or v95.kind == "off" then
						pcall(function()
							v94.FogEnd = 100000
							v94.FogStart = 0
							v94.FogColor = Color3.fromRGB(192, 192, 192)
							v94.Brightness = 2
							v94.ClockTime = 14
							v94.GlobalShadows = true
							v94.Ambient = Color3.fromRGB(0, 0, 0)
							v94.OutdoorAmbient = Color3.fromRGB(127, 127, 127)
						end)
						_G._AdaptSkyMode = "None"
						_G._VezyCustomSkyMode = "None"
						return
					end
					pcall(function()
						v94.FogEnd = 100000
						v94.FogStart = 0
						v94.FogColor = Color3.fromRGB(200, 200, 200)
						v94.ColorShift_Top = Color3.fromRGB(0, 0, 0)
						v94.ColorShift_Bottom = Color3.fromRGB(0, 0, 0)
						v94.GlobalShadows = true
						v94.ClockTime = v95.clock or 14
						v94.Brightness = v95.brightness or 2
						if v95.outAmb then
							v94.OutdoorAmbient = fn33(v95.outAmb)
						end
						if v95.ambient then
							v94.Ambient = fn33(v95.ambient)
						end
					end)
					if v95.sky then
						pcall(function()
							local sky = Instance.new("Sky")
							sky:SetAttribute("_AdaptSky", true)
							if v95.sky.stars then
								sky.StarCount = v95.sky.stars
							end
							if v95.sky.moon then
								sky.MoonAngularSize = v95.sky.moon
							end
							if v95.sky.sun then
								sky.SunAngularSize = v95.sky.sun
							end
							if v95.sky.moonTex then
								sky.MoonTextureId = "rbxasset://sky/moon.jpg"
							end
							sky.Parent = v94
						end)
					end
					if v95.atm then
						pcall(function()
							local atmosphere = Instance.new("Atmosphere")
							atmosphere:SetAttribute("_AdaptSky", true)
							atmosphere.Density = v95.atm.dens or 0.3
							atmosphere.Color = fn33(v95.atm.color)
							atmosphere.Decay = fn33(v95.atm.decay)
							atmosphere.Glare = v95.atm.glare or 1
							atmosphere.Haze = v95.atm.haze or 1
							atmosphere.Parent = v94
						end)
					end
					local terrain = workspace:FindFirstChildOfClass("Terrain")
					if v95.clouds and terrain then
						pcall(function()
							local clouds = Instance.new("Clouds")
							clouds:SetAttribute("_AdaptSky", true)
							clouds.Cover = v95.clouds.cover or 0.5
							clouds.Density = v95.clouds.dens or 0.5
							clouds.Color = fn33(v95.clouds.color)
							clouds.Parent = terrain
						end)
					end
					_G._AdaptSkyMode = adaptSkyMode
					_G._VezyCustomSkyMode = adaptSkyMode
				end
				_G._AdaptStopSky = function()
					_G._AdaptClearSky()
					pcall(function()
						Lighting.ClockTime = 14
						Lighting.Brightness = 2
						Lighting.Ambient = Color3.fromRGB(0, 0, 0)
						Lighting.OutdoorAmbient = Color3.fromRGB(127, 127, 127)
					end)
					_G._AdaptSkyMode = "None"
					_G._VezyCustomSkyMode = "None"
				end
				_G._AdaptSkyApply = _G._AdaptStartSky
				_G._AdaptSkyClear = _G._AdaptStopSky
				_G.VezyApplyCustomSky = function(vezyCustomSkyMode)
					local m = tostring(vezyCustomSkyMode or "None")
					if m:lower() == "off" or m:lower() == "none" or m == "" then m = "None" end
					_G._VezyCustomSkyMode = m
					_G._AdaptStartSky(_G._VezyCustomSkyMode)
					if _G._VezyRefreshSkyTheme then
						pcall(_G._VezyRefreshSkyTheme)
					end
				end
				if _G._VezyCustomSkyMode and _G._VezyCustomSkyMode ~= "None" and _G._VezyCustomSkyMode ~= "Off" then
					pcall(_G._AdaptStartSky, _G._VezyCustomSkyMode)
				end
			end
			strikeRunModule("module@16843", fn32)
		end
		do
			local function fn32()
				local v94 = localPlayer
				if _G._StrikeVisualRuntime and _G._StrikeVisualRuntime.Destroy then
					pcall(_G._StrikeVisualRuntime.Destroy)
				end
				local tbl24 = {}
				local function fn33(arg, arg2)
					local connection = arg:Connect(arg2)
					tbl24[#tbl24 + 1] = connection
					return connection
				end
				local adaptUtil = _G._AdaptUtil or { antilag = false, potato = false, shiny = false, stretch = false, fov = false }
				_G._AdaptUtil = adaptUtil
				if _G._AdaptAntiLagDescConn then
					pcall(function()
						_G._AdaptAntiLagDescConn:Disconnect()
					end)
				end
				_G._AdaptAntiLagDescConn = nil
				local s2RemoveAccessoriesEnabled = false
				local s2AntiLagEnabled = false
				local defLightBrightness, defLightClock, defLightAmbient, defGlobalShadows, defFogEnd, defEnvDiffuse, defEnvSpecular = nil, nil, nil, nil, nil, nil, nil
				local defFogStart = nil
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
						elseif obj:IsA("AnimationController") or obj:IsA("Animator") then
							for _, t in ipairs(obj:GetPlayingAnimationTracks()) do
								pcall(function()
									t:Stop(0)
								end)
							end
						end
					end)
				end
				_G._AdaptStartAntiLag = function()
					s2RemoveAccessoriesEnabled = true
					s2AntiLagEnabled = true
					adaptUtil.antilag = true
					defLightBrightness = defLightBrightness or Lighting.Brightness
					defLightClock = defLightClock or Lighting.ClockTime
					defLightAmbient = defLightAmbient or Lighting.OutdoorAmbient
					if defGlobalShadows == nil then
						defGlobalShadows = Lighting.GlobalShadows
					end
					if defFogEnd == nil then
						defFogEnd = Lighting.FogEnd
					end
					if defFogStart == nil then
						defFogStart = Lighting.FogStart
					end
					if defEnvDiffuse == nil then
						defEnvDiffuse = Lighting.EnvironmentDiffuseScale
					end
					if defEnvSpecular == nil then
						defEnvSpecular = Lighting.EnvironmentSpecularScale
					end
					pcall(function()
						Lighting.GlobalShadows = false
						Lighting.FogStart = 0
						Lighting.FogEnd = 1e10
						Lighting.Brightness = 1
						Lighting.EnvironmentDiffuseScale = 0
						Lighting.EnvironmentSpecularScale = 0
					end)
					for _, e in pairs(Lighting:GetChildren()) do
						pcall(function()
							if e:IsA("BlurEffect") or e:IsA("SunRaysEffect") or e:IsA("ColorCorrectionEffect") or e:IsA("BloomEffect") or e:IsA("DepthOfFieldEffect") then
								e.Enabled = false
							end
						end)
					end
					for _, obj in ipairs(workspace:GetDescendants()) do
						applyAntiLagDerender(obj)
					end
					if _G._AdaptAntiLagDescConn then
						pcall(function()
							_G._AdaptAntiLagDescConn:Disconnect()
						end)
					end
					_G._AdaptAntiLagDescConn = workspace.DescendantAdded:Connect(function(obj)
						if s2RemoveAccessoriesEnabled and s2AntiLagEnabled then
							applyAntiLagDerender(obj)
						end
					end)
				end
				_G._AdaptStopAntiLag = function()
					s2RemoveAccessoriesEnabled = false
					s2AntiLagEnabled = false
					adaptUtil.antilag = false
					if _G._AdaptAntiLagDescConn then
						pcall(function()
							_G._AdaptAntiLagDescConn:Disconnect()
						end)
						_G._AdaptAntiLagDescConn = nil
					end
					pcall(function()
						if defLightBrightness then
							Lighting.Brightness = defLightBrightness
						end
						if defLightClock then
							Lighting.ClockTime = defLightClock
						end
						if defLightAmbient then
							Lighting.OutdoorAmbient = defLightAmbient
						end
						if defGlobalShadows ~= nil then
							Lighting.GlobalShadows = defGlobalShadows
						end
						if defFogEnd then
							Lighting.FogEnd = defFogEnd
						end
						if defFogStart then
							Lighting.FogStart = defFogStart
						end
						if Lighting.FogStart >= Lighting.FogEnd then
							Lighting.FogStart = 0
						end
						if defEnvDiffuse then
							Lighting.EnvironmentDiffuseScale = defEnvDiffuse
						end
						if defEnvSpecular then
							Lighting.EnvironmentSpecularScale = defEnvSpecular
						end
						Lighting.ExposureCompensation = 0
					end)
				end
				_G._AdaptStartVisualStrip = function()
					if _G._AdaptVisualStripOn then
						return
					end
					_G._AdaptVisualStripOn = true
					_G._AdaptVisualStripConnections = _G._AdaptVisualStripConnections or {}
					for _, adaptVisualStripConnection in ipairs(_G._AdaptVisualStripConnections) do
						pcall(function()
							adaptVisualStripConnection:Disconnect()
						end)
					end
					_G._AdaptVisualStripConnections = {}
					local function fn37(arg)
						if arg:FindFirstAncestorOfClass("Tool") and v94.Character and arg:IsDescendantOf(v94.Character) and v94:GetAttribute("Stealing") == true then
							return true
						end
						for _, player in ipairs(Players:GetPlayers()) do
							if player.Character and arg:IsDescendantOf(player.Character) then
								return false
							end
						end
						local flag21 = false
						local flag22 = false
						for i = 1, 10 do
							if not arg then
								break
							end
							local v95 = string.lower(arg.Name or "")
							if string.find(v95, "brainrot", 1, true) then
								return true
							end
							if v95 == "animalpodiums" then
								flag21 = true
							end
							if arg:IsA("Model") and (arg:FindFirstChildOfClass("AnimationController") or arg:FindFirstChildOfClass("Animator")) then
								flag22 = true
							end
							arg = arg.Parent
						end
						return flag21 and flag22
					end
					local function fn38(arg)
						if not _G._AdaptVisualStripOn then
							return
						end
						pcall(function()
							local v95 = fn37(arg)
							if arg:IsA("BasePart") then
								if not v95 then
									arg.Material = Enum.Material.SmoothPlastic
									arg.MaterialVariant = ""
								end
								arg.Reflectance = 0
								arg.CastShadow = false
								local v96 = string.lower(arg.Name or "")
								if arg:FindFirstChildWhichIsA("Light", true) or string.find(v96, "light", 1, true) or string.find(v96, "lamp", 1, true) then
									arg.LocalTransparencyModifier = 1
								end
								if arg:FindFirstAncestorOfClass("Accessory") then
									arg.LocalTransparencyModifier = 1
								end
							elseif arg:IsA("Shirt") or arg:IsA("Pants") or arg:IsA("ShirtGraphic") or arg:IsA("CharacterMesh") then
								arg:Destroy()
							elseif arg:IsA("FaceControls") then
								arg:Destroy()
							elseif arg:IsA("Decal") or arg:IsA("Texture") or arg:IsA("SurfaceAppearance") then
								if not v95 then
									arg:Destroy()
								end
							elseif arg:IsA("SpecialMesh") then
								if not v95 then
									arg.TextureId = ""
								end
							elseif arg:IsA("Animator") then
								local model = arg:FindFirstAncestorOfClass("Model")
								if not (model and Players:GetPlayerFromCharacter(model)) then
									for _, v96 in ipairs(arg:GetPlayingAnimationTracks()) do
										pcall(function()
											v96:Stop(0)
											v96:AdjustSpeed(0)
										end)
									end
									table.insert(_G._AdaptVisualStripConnections, arg.AnimationPlayed:Connect(function(arg2)
										if _G._AdaptVisualStripOn then
											pcall(function()
												arg2:Stop(0)
												arg2:AdjustSpeed(0)
											end)
										end
									end))
								end
							elseif arg:IsA("ParticleEmitter") or arg:IsA("Trail") or arg:IsA("Beam") or arg:IsA("Smoke") or arg:IsA("Fire") or arg:IsA("Sparkles") or arg:IsA("Highlight") then
								if arg.Name ~= "AdaptESP_HL" then
									arg:Destroy()
								end
							elseif arg:IsA("Light") then
								local basePart = arg:FindFirstAncestorWhichIsA("BasePart")
								if basePart then
									basePart.LocalTransparencyModifier = 1
								end
								arg:Destroy()
							elseif arg:IsA("ImageLabel") or arg:IsA("ImageButton") then
								arg.Image = ""
							elseif arg:IsA("Sky") or arg:IsA("Atmosphere") or arg:IsA("Clouds") or arg:IsA("PostEffect") then
								if not arg:GetAttribute("_AdaptSky") then
									arg:Destroy()
								end
							end
						end)
					end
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
						for _, descendant in ipairs(Lighting:GetDescendants()) do
							fn38(descendant)
						end
					end)
					task.spawn(function()
						for i, descendant in ipairs(workspace:GetDescendants()) do
							if not _G._AdaptVisualStripOn then
								return
							end
							fn38(descendant)
							if i % 200 == 0 then
								task.wait()
							end
						end
					end)
					table.insert(_G._AdaptVisualStripConnections, workspace.DescendantAdded:Connect(function(descendant)
						task.defer(fn38, descendant)
					end))
					table.insert(_G._AdaptVisualStripConnections, Lighting.DescendantAdded:Connect(function(descendant)
						task.defer(fn38, descendant)
					end))
				end
				_G._AdaptStopVisualStrip = function()
					_G._AdaptVisualStripOn = false
					local v95 = ipairs
					local adaptVisualStripConnections = _G._AdaptVisualStripConnections or {}
					for _, adaptVisualStripConnection in v95(adaptVisualStripConnections) do
						pcall(function()
							adaptVisualStripConnection:Disconnect()
						end)
					end
					_G._AdaptVisualStripConnections = {}
				end
				do
					local CUSTOM_FOV_BIND = "StrikeCustomFOV"
					local origFOV = nil
					local stretchConn = _G._StrikeStretchConn
					local customFovConn = _G._StrikeFOVConn
					if stretchConn then
						pcall(function() stretchConn:Disconnect() end)
						stretchConn = nil
					end
					if customFovConn then
						pcall(function() customFovConn:Disconnect() end)
						customFovConn = nil
					end
					pcall(function() RunService:UnbindFromRenderStep(CUSTOM_FOV_BIND) end)
					local function strikeEnableStretchRez()
						adaptUtil.stretch = true
						local amt = math.clamp(math.floor((tonumber(_G._StrikeStretchAmount) or 0) + 0.5), 0, 60)
						if amt <= 0 then
							amt = 30
							_G._StrikeStretchAmount = 30
						end
						if stretchConn then
							return
						end
						stretchConn = RunService.RenderStepped:Connect(function()
							local curAmt = math.clamp(math.floor((tonumber(_G._StrikeStretchAmount) or 0) + 0.5), 0, 60)
							if not adaptUtil.stretch or curAmt <= 0 then
								if stretchConn then
									pcall(function() stretchConn:Disconnect() end)
									stretchConn = nil
									_G._StrikeStretchConn = nil
								end
								return
							end
							local c = workspace.CurrentCamera
							if c then
								local yScale = math.clamp(1 - (curAmt / 100), 0.35, 1)
								c.CFrame = c.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, yScale, 0, 0, 0, 1)
							end
						end)
						_G._StrikeStretchConn = stretchConn
					end
					local function strikeDisableStretchRez()
						adaptUtil.stretch = false
						if stretchConn then
							pcall(function() stretchConn:Disconnect() end)
							stretchConn = nil
							_G._StrikeStretchConn = nil
						end
					end
					local function vezyEnableFOV()
						local cam = workspace.CurrentCamera
						if cam and origFOV == nil then
							origFOV = cam.FieldOfView
						end
						local fovVal = math.clamp(math.floor((tonumber(_G._VezyCustomFOV) or 70) + 0.5), 20, 120)
						_G._VezyCustomFOV = fovVal
						adaptUtil.fov = true
						if cam then
							pcall(function() cam.FieldOfViewMode = Enum.FieldOfViewMode.Diagonal end)
							pcall(function() cam.FieldOfView = fovVal end)
						end
						if customFovConn then
							pcall(function() customFovConn:Disconnect() end)
							customFovConn = nil
							_G._StrikeFOVConn = nil
						end
						pcall(function() RunService:UnbindFromRenderStep(CUSTOM_FOV_BIND) end)
						local prio = 200
						pcall(function() prio = Enum.RenderPriority.Camera.Value + 10 end)
						local ok = pcall(function()
							RunService:BindToRenderStep(CUSTOM_FOV_BIND, prio, function()
								if not adaptUtil.fov then
									return
								end
								local c = workspace.CurrentCamera
								local targetFov = math.clamp(math.floor((tonumber(_G._VezyCustomFOV) or 70) + 0.5), 20, 120)
								if c and c.FieldOfView ~= targetFov then
									c.FieldOfView = targetFov
								end
							end)
						end)
						if not ok then
							customFovConn = RunService.RenderStepped:Connect(function()
								local c = workspace.CurrentCamera
								if c and adaptUtil.fov then
									c.FieldOfView = math.clamp(math.floor((tonumber(_G._VezyCustomFOV) or 70) + 0.5), 20, 120)
								end
							end)
							_G._StrikeFOVConn = customFovConn
						end
					end
					local function vezyDisableFOV()
						adaptUtil.fov = false
						pcall(function() RunService:UnbindFromRenderStep(CUSTOM_FOV_BIND) end)
						if customFovConn then
							pcall(function() customFovConn:Disconnect() end)
							customFovConn = nil
							_G._StrikeFOVConn = nil
						end
						local cam = workspace.CurrentCamera
						if cam then
							pcall(function() cam.FieldOfViewMode = Enum.FieldOfViewMode.Vertical end)
							pcall(function() cam.FieldOfView = origFOV or 70 end)
						end
					end
					_G.VezySetCustomFOV = function(val)
						local fovVal = math.clamp(math.floor((tonumber(val) or 70) + 0.5), 20, 120)
						_G._VezyCustomFOV = fovVal
						if fovVal == 70 then
							vezyDisableFOV()
						else
							vezyEnableFOV()
						end
					end
					_G.VezyEnableFOV = vezyEnableFOV
					_G.VezyDisableFOV = vezyDisableFOV
					_G._StrikeEnableStretchRez = strikeEnableStretchRez
					_G._StrikeDisableStretchRez = strikeDisableStretchRez
				end
				_G._RaVeKorbloxAssets = {
					["Left Leg"] = {
						id = "rbxassetid://139607673",
						targetBodyPart = "LeftUpperLeg",
						partsToHide = { "LeftUpperLeg", "LeftLowerLeg", "LeftFoot" },
						scale = Vector3.new(1, 1, 1),
						audio = "rbxassetid://87998522263554",
						offset = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0),
					},
					["Right Leg"] = {
						id = "rbxassetid://139607718",
						targetBodyPart = "RightUpperLeg",
						partsToHide = { "RightUpperLeg", "RightLowerLeg", "RightFoot" },
						scale = Vector3.new(1, 1, 1),
						audio = "rbxassetid://135315310485417",
						offset = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0),
					},
				}
				_G.StrikeShinyGraphics = _G.StrikeShinyGraphics or { shinyEnabled = false, runtimeOn = false, shinyConns = {}, shinyOriginals = {} }
				local strikeShinyGraphics = _G.StrikeShinyGraphics
				local v97 = ipairs
				local shinyConns = strikeShinyGraphics.shinyConns or {}
				for _, shinyConn in v97(shinyConns) do
					pcall(function()
						shinyConn:Disconnect()
					end)
				end
				strikeShinyGraphics.shinyConns = {}
				strikeShinyGraphics.shinyOriginals = strikeShinyGraphics.shinyOriginals or {}
				strikeShinyGraphics.runtimeOn = false
				strikeShinyGraphics.shinyEnabled = false
				local function fn38(arg)
					pcall(function()
						if arg:IsA("BasePart") then
							strikeShinyGraphics.shinyOriginals[arg] = strikeShinyGraphics.shinyOriginals[arg] or { Material = arg.Material, Reflectance = arg.Reflectance, CastShadow = arg.CastShadow }
							arg.Material = Enum.Material.SmoothPlastic
							arg.Reflectance = 0.75
							arg.CastShadow = false
						end
					end)
				end
				local function fn39(arg, name)
					local instance = Lighting:FindFirstChild(name)
					if instance and not instance:IsA(arg) then
						pcall(function()
							instance:Destroy()
						end)
						instance = nil
					end
					if not instance then
						instance = Instance.new(arg)
						instance.Name = name
						instance.Parent = Lighting
					end
					return instance
				end
				local function fn40()
					local BloomEffect = fn39("BloomEffect", "StrikeShinyBloom")
					local v98 = 95
					BloomEffect.Intensity = 1.6
					BloomEffect.Size = v98
					BloomEffect.Threshold = 0.75
					BloomEffect.Enabled = true
					local SunRaysEffect = fn39("SunRaysEffect", "StrikeShinySunRays")
					SunRaysEffect.Intensity = 0.55
					SunRaysEffect.Spread = 1
					SunRaysEffect.Enabled = true
					local ColorCorrectionEffect = fn39("ColorCorrectionEffect", "StrikeShinyColorCorrection")
					ColorCorrectionEffect.Saturation = 0.9
					ColorCorrectionEffect.Contrast = 0.22
					ColorCorrectionEffect.Brightness = 0.07
					ColorCorrectionEffect.Enabled = true
				end
				local function fn41()
					adaptUtil.shiny = true
					strikeShinyGraphics.shinyEnabled = true
					if strikeShinyGraphics.runtimeOn then
						pcall(fn40)
						return
					end
					strikeShinyGraphics.runtimeOn = true
					for _, descendant in ipairs(workspace:GetDescendants()) do
						fn38(descendant)
					end
					for _, shinyConn in ipairs(strikeShinyGraphics.shinyConns) do
						pcall(function()
							shinyConn:Disconnect()
						end)
					end
					strikeShinyGraphics.shinyConns = {}
					table.insert(strikeShinyGraphics.shinyConns, workspace.DescendantAdded:Connect(function(descendant)
						if strikeShinyGraphics.shinyEnabled then
							fn38(descendant)
						end
					end))
					pcall(fn40)
				end
				local function fn42()
					adaptUtil.shiny = false
					strikeShinyGraphics.shinyEnabled = false
					strikeShinyGraphics.runtimeOn = false
					for _, shinyConn in ipairs(strikeShinyGraphics.shinyConns) do
						pcall(function()
							shinyConn:Disconnect()
						end)
					end
					strikeShinyGraphics.shinyConns = {}
					for k, shinyOriginal in pairs(strikeShinyGraphics.shinyOriginals) do
						pcall(function()
							k.Material = shinyOriginal.Material
							k.Reflectance = shinyOriginal.Reflectance
							k.CastShadow = shinyOriginal.CastShadow
						end)
					end
					strikeShinyGraphics.shinyOriginals = {}
					for _, v98 in ipairs({ "StrikeShinyBloom", "StrikeShinySunRays", "StrikeShinyColorCorrection" }) do
						local v99 = Lighting:FindFirstChild(v98)
						if v99 then
							pcall(function()
								v99:Destroy()
							end)
						end
					end
				end
				v83 = _G._AdaptStartVisualStrip
				v84 = _G._AdaptStopVisualStrip
				v85 = _G._AdaptStartAntiLag
				v86 = _G._AdaptStopAntiLag
				v87 = fn41
				v88 = fn42
				_G._StrikeStartShinyGraphics = fn41
				_G._StrikeStopShinyGraphics = fn42
				_G._AdaptESPColor = _G._StrikeAccent or color
				_G._AdaptESPEnabled = _G._StrikeAuraESP == true
				_G._AdaptESPShowBox = _G._StrikeBoxedESP == true
				if type(_G._AdaptESPBoxFill) ~= "number" then
					_G._AdaptESPBoxFill = 0.72
				end
				_G._AdaptESPShowTracer = _G._StrikeShowTracker == true
				local tbl28 = {}
				local screenGui = Instance.new("ScreenGui")
				screenGui.Name = "AdaptESP_Visual"
				screenGui.ResetOnSpawn = false
				screenGui.IgnoreGuiInset = true
				screenGui.DisplayOrder = -1000
				pcall(function()
					screenGui.Parent = gethui and gethui() or game:GetService("CoreGui")
				end)
				if not screenGui.Parent then
					screenGui.Parent = v94:WaitForChild("PlayerGui")
				end
				local function createHighlight(arg, adornee)
					if not adornee then
						return
					end
					local adaptESPHl = adornee:FindFirstChild("AdaptESP_HL")
					if adaptESPHl then
						adaptESPHl:Destroy()
					end
					local adaptESPColor = _G._AdaptESPColor
					local highlight = Instance.new("Highlight")
					highlight.Name = "AdaptESP_HL"
					highlight.FillColor = adaptESPColor
					highlight.OutlineColor = adaptESPColor
					highlight.FillTransparency = 0.4
					highlight.OutlineTransparency = 1
					highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					highlight.Enabled = _G._AdaptESPEnabled
					highlight.Adornee = adornee
					highlight.Parent = adornee
					return highlight
				end
				local function fn43(arg)
					local adaptESPColor = _G._AdaptESPColor
					local frame = Instance.new("Frame", screenGui)
					frame.Name = "ESP_BOX_" .. arg.Name
					frame.BackgroundColor3 = adaptESPColor
					frame.BackgroundTransparency = math.clamp(tonumber(_G._AdaptESPBoxFill) or 0.46, 0, 1)
					frame.BorderSizePixel = 0
					frame.Visible = false
					frame.ZIndex = 9999
					local uiStroke = Instance.new("UIStroke", frame)
					uiStroke.Color = adaptESPColor
					uiStroke.Thickness = 1.2
					uiStroke.Transparency = 0.1
					uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					local instance = Instance.new("Frame", screenGui)
					instance.Name = "ESP_TRACER_" .. arg.Name
					instance.AnchorPoint = Vector2.new(0.5, 0.5)
					instance.BackgroundColor3 = adaptESPColor
					instance.BackgroundTransparency = 0.05
					instance.BorderSizePixel = 0
					instance.Visible = false
					instance.ZIndex = 9998
					return frame, instance
				end
				_G._AdaptRefreshESPColor = function(adaptESPColor)
					_G._AdaptESPColor = adaptESPColor
					for _, v98 in pairs(tbl28) do
						if v98.box then
							local v99 = v98.box:FindFirstChildOfClass("UIStroke")
							if v99 then
								v99.Color = adaptESPColor
							end
							v98.box.BackgroundColor3 = adaptESPColor
						end
						if v98.tracer then
							v98.tracer.BackgroundColor3 = adaptESPColor
						end
						if v98.hl then
							v98.hl.FillColor = adaptESPColor
							v98.hl.OutlineColor = adaptESPColor
						end
					end
				end
				local function fn44(arg)
					if arg == v94 then
						return
					end
					if tbl28[arg] then
						return
					end
					local v98, v99 = fn43(arg)
					local tbl29 = { box = v98, tracer = v99, hl = nil }
					tbl28[arg] = tbl29
					if arg.Character then
						tbl29.hl = createHighlight(arg, arg.Character)
					end
					tbl29.charConn = arg.CharacterAdded:Connect(function(character)
						task.wait(0.4)
						tbl29.hl = createHighlight(arg, character)
					end)
				end
				local function fn45(arg)
					local v98 = tbl28[arg]
					if not v98 then
						return
					end
					if v98.charConn then
						pcall(function()
							v98.charConn:Disconnect()
						end)
					end
					for _, v99 in ipairs({ "box", "tracer", "hl" }) do
						if v98[v99] then
							pcall(function()
								v98[v99]:Destroy()
							end)
						end
					end
					tbl28[arg] = nil
				end
				fn33(Players.PlayerAdded, fn44)
				fn33(Players.PlayerRemoving, fn45)
				task.spawn(function()
					while screenGui.Parent do
						task.wait(2)
						for _, player in ipairs(Players:GetPlayers()) do
							if player ~= v94 then
								if not tbl28[player] then
									pcall(fn44, player)
								else
									local v98 = tbl28[player]
									local character = player.Character
									if character and (not v98.hl or v98.hl.Parent ~= character) then
										pcall(function()
											if v98.hl then
												v98.hl:Destroy()
											end
										end)
										v98.hl = createHighlight(player, character)
									end
								end
							end
						end
					end
				end)
				for _, player in ipairs(Players:GetPlayers()) do
				    if player ~= v94 then
				        pcall(fn44, player)
				    end
				end
				local renderConnection = fn33(RunService.RenderStepped, function()
				    local camera = workspace.CurrentCamera
				    if not camera then
				        return
				    end
    local trackerCombined = _G._StrikeShowTracker == true
    _G._AdaptESPEnabled = (_G._StrikeAuraESP == true) or trackerCombined
    _G._AdaptESPShowBox = (_G._StrikeBoxedESP == true) or trackerCombined
    _G._AdaptESPShowTracer = trackerCombined
    local anyESPEnabled = _G._AdaptESPEnabled or _G._AdaptESPShowBox or _G._AdaptESPShowTracer
    local viewport = camera.ViewportSize
    for player, data in pairs(tbl28) do
        local character = player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local valid = anyESPEnabled and root and humanoid and humanoid.Health > 0
        if data.hl then
            data.hl.Enabled = _G._AdaptESPEnabled and root ~= nil and humanoid ~= nil and humanoid.Health > 0
            data.hl.FillTransparency = math.clamp(tonumber(_G._AdaptESPBoxFill) or 0.72, 0, 1)
        end
        if not valid then
            data.box.Visible = false
            data.tracer.Visible = false
            continue
        end
        local point, onScreen = camera:WorldToViewportPoint(root.Position)
        local inFront = point.Z > 0
        onScreen = onScreen and inFront
				        if onScreen then
				            local top = camera:WorldToViewportPoint(root.Position + Vector3.new(0, 3.2, 0))
				            local bottom = camera:WorldToViewportPoint(root.Position - Vector3.new(0, 3.2, 0))
				            local height = math.max(18, math.abs(bottom.Y - top.Y))
				            local width = height * 0.55
				            data.box.Size = UDim2.fromOffset(width, height)
				            data.box.Position = UDim2.fromOffset(point.X - width * 0.5, top.Y)
				            data.box.BackgroundColor3 = _G._StrikeAccent or _G._AdaptESPColor or Color3.fromRGB(255, 255, 255)
				            data.box.BackgroundTransparency = math.clamp(tonumber(_G._AdaptESPBoxFill) or 0.46, 0, 1)
				            data.box.Visible = _G._AdaptESPShowBox
				            if _G._AdaptESPShowTracer then
				                local from = Vector2.new(viewport.X * 0.5, viewport.Y - 2)
				                local to = Vector2.new(point.X, point.Y)
				                local delta = to - from
				                data.tracer.Size = UDim2.fromOffset(delta.Magnitude, 1)
				                data.tracer.Position = UDim2.fromOffset((from.X + to.X) * 0.5, (from.Y + to.Y) * 0.5)
				                data.tracer.Rotation = math.deg(math.atan2(delta.Y, delta.X))
				                data.tracer.Visible = true
				            else
				                data.tracer.Visible = false
				            end
				        else
				            data.box.Visible = false
				            data.tracer.Visible = false
				        end
				    end
				end)
				_G._AdaptESPSetEnabled = function(enabled)
				    _G._StrikeAuraESP = enabled == true
				    _G._AdaptESPEnabled = enabled == true
				end
				_G._StrikeVisualESPRuntime = { Destroy = function()
				    for player in pairs(tbl28) do
				        fn45(player)
				    end
				    for _, connection in ipairs(tbl24) do
				        pcall(function()
				            connection:Disconnect()
				        end)
				    end
				    tbl24 = {}
				    pcall(function()
				        screenGui:Destroy()
				    end)
				    _G._StrikeVisualESPRuntime = nil
				end }
			end
			strikeRunModule("module@18078", fn32)
		end
	end
	do
		local function fn32()
			local v94 = localPlayer
			if _G._StrikeAutoSaveRuntime and _G._StrikeAutoSaveRuntime.Destroy then
				pcall(_G._StrikeAutoSaveRuntime.Destroy)
			end
			local tbl24 = {}
			local function fn33(arg, arg2)
				local connection = arg:Connect(arg2)
				tbl24[#tbl24 + 1] = connection
				return connection
			end
			local flag19 = writefile ~= nil
			if readfile ~= nil then
			end
			local tbl25 = {
				"_StrikeSpeedMethod",
				"NormalSpeed_Normal",
				"NormalSpeed_Carry",
				"LaggerSpeed_Normal",
				"LaggerSpeed_Carry",
				"DesyncSpeed_Normal",
				"DesyncSpeed_Carry",
				"NormalSpeed_Normal_V1",
				"NormalSpeed_Carry_V1",
				"LaggerSpeed_Normal_V1",
				"LaggerSpeed_Carry_V1",
				"DesyncSpeed_Normal_V1",
				"DesyncSpeed_Carry_V1",
				"NormalSpeed_Normal_V2",
				"NormalSpeed_Carry_V2",
				"LaggerSpeed_Normal_V2",
				"LaggerSpeed_Carry_V2",
				"DesyncSpeed_Normal_V2",
				"DesyncSpeed_Carry_V2",
				"_StrikeAutoSpeedOn",
				"_StrikeAutoSpeedMode",
				"_StrikeAutoSpeedRange",
				"_StrikeFakeSpeed",
				"_StrikeAutoStealMode",
				"_StrikeChupaStealRadius",
				"_StrikeChupaTriggerRadius",
				"_AdaptStealBarScale",
				"_VezyBatAimbotSpeed",
				"_VezyBatAimbotSpeedLagger",
				"_VezyBatAimbotMode",
				"_VezyBatAimbotOn",
				"_StrikeBatBypassMode",
				"_StrikeBatBypassSpeed",
				"_StrikeBatBypassOn",
				"_VezyAutoSwingEnabled",
				"_StrikeAimbotAutoSwing",
				"_StrikeTPBatMode",
				"_StrikeTPBatOn",
				"_StrikeBodyLockOn",
				"_StrikeBodyLockRange",
				"_StrikeBatCounterOn",
				"_StrikeMedusaCounterOn",
				"_StrikeMirrorTPDown",
				"_StrikeRemoveCamShake",
				"_StrikeTpBatDist",
				"_StrikeTpBatSwingDelay",
				"_StrikeTpBatOffAfterHit",
				"_VezyJumpMode",
				"_AdaptInfJumpMode",
				"_StrikeRagdollMode",
				"_StrikeDropType",
				"_StrikeTPDownMode",
				"_StrikeAutoTPDownEnabled",
				"_StrikeAutoTPDownHeightTrigger",
				"_StrikeAnimPack",
				"_AdaptAnimPack",
				"_StrikeIntroSong",
				"_StrikeSkipIntro",
				"_StrikeUILocked",
				"_StrikeAntiBat",
				"_StrikeAntiDie",
				"_StrikeAntiFling",
				"_StrikeTronTrail",
				"_VezyDisplayMode",
				"_VezyCustomFOV",
				"_VezyStretchFOV",
				"_StrikeStretchValue",
				"_StrikeStretchAmount",
				"_VezyCustomSkyMode",
				"_StrikeAuraESP",
				"_StrikeBoxedESP",
				"_StrikeShowTracker",
				"_StrikeCustomSkin",
				"_StrikeSkinColor",
				"_StrikeDisplaySkin",
				"_StrikeSwordSkin",
				"_StrikeAvatarESP",
				"_StrikeRagdollCountdown",
				"_StrikeAntiTpESP",
				"_StrikeESPSelection",
				"_StrikeESPOn",
				"_StrikeMobileBtnScale",
				"_StrikeMobileCircle",
				"_VezyHideSideBtns",
				"_VezyBgOpacity",
				"_VezyBtnOpacity",
				"_VezyBgImageId",
				"_StrikeShowE01Warning",
				"_StrikeInstaResetKey",
			}
			local function fn34(arg)
				local kind = type(arg)
				return kind == "string" or kind == "number" or kind == "boolean"
			end
			local function strikeCollectConfig()
				local tbl26 = { version = 1, globals = {} }
				for _, v95 in ipairs(tbl25) do
					local v96 = _G[v95]
					if fn34(v96) then
						tbl26.globals[v95] = v96
					end
				end
				tbl26.keybinds = {}
				pcall(function()
					for k, v95 in pairs(tbl17) do
						if typeof(v95) == "EnumItem" then
							tbl26.keybinds[k] = v95.Name
						end
					end
				end)
				tbl26.enabled = {}
				pcall(function()
					for k, v95 in pairs(tbl20) do
						tbl26.enabled[k] = v95 == true
					end
				end)
				tbl26.settings = {}
				pcall(function()
					tbl26.settings.AutoStealEnabled = tbl18.AutoStealEnabled == true
					tbl26.settings.StealMode = (_G._StrikeAutoStealMode == "V2") and "V2" or "V1"
					tbl26.settings.StealRadius = math.clamp(tonumber(_G._StrikeChupaStealRadius) or tonumber(tbl18.StealRadius) or 61, 1, 150)
					tbl26.settings.TriggerRadius = math.clamp(tonumber(_G._StrikeChupaTriggerRadius) or tonumber(tbl18.TriggerRadius) or 14, 1, 150)
				end)
				pcall(function()
					tbl26.speed = { family = strikeSpd.family, carry = strikeSpd.carry == true }
				end)
				tbl26.flags = {}
				pcall(function()
					tbl26.flags.autoBat = flag14 == true
					tbl26.flags.autoSwing = flag15 == true
					tbl26.flags.ultraMode = flag18 == true
					tbl26.flags.desync = flag16 == true
				end)
				pcall(function()
					local strikeAccent = _G._StrikeAccent
					if typeof(strikeAccent) == "Color3" then
						local v95 = tbl26
						local accent = {}
						local n32 = math.floor(strikeAccent.R * 255 + 0.5)
						local n33 = math.floor(strikeAccent.G * 255 + 0.5)
						local floor2 = math.floor
						local n34 = strikeAccent.B * 255 + 0.5
						accent[1] = n32
						accent[2] = n33
						do
							local values = table.pack(floor2(n34))
							table.move(values, 1, values.n, 3, accent)
						end
						v95.accent = accent
					end
				end)
				tbl26.ui = {}
				pcall(function()
					tbl26.ui.scale = scale
				end)
				pcall(function()
					local strikeOuterRef = _G.StrikeOuterRef
					if strikeOuterRef and strikeOuterRef.Parent then
						local position = strikeOuterRef.Position
						local size = strikeOuterRef.Size
						tbl26.ui.winPos = { position.X.Scale, position.X.Offset, position.Y.Scale, position.Y.Offset }
						tbl26.ui.winSize = { size.X.Scale, size.X.Offset, size.Y.Scale, size.Y.Offset }
						tbl26.ui.winVisible = _G._StrikeHubShown and _G._StrikeHubShown() or strikeOuterRef.Visible == true
					end
				end)
				pcall(function()
					if type(_G._VlPbPos) == "table" and #_G._VlPbPos == 4 then
						tbl26.stealBarPos = _G._VlPbPos
					end
					tbl26.stealBarScale = tonumber(_G._AdaptStealBarScale) or 0.85
				end)
				pcall(function()
					local vezyMobileButtonsFrame = _G._StrikeMobileButtonsFrame
					local parent = vezyMobileButtonsFrame and vezyMobileButtonsFrame.Parent
					if parent then
						local mobileBtnPos = {}
						for _, child in ipairs(parent:GetChildren()) do
							if child:IsA("TextButton") and child.Name:sub(1, 3) == "MB_" then
								local position = child.Position
								local tbl27 = { xs = position.X.Scale, xo = position.X.Offset, ys = position.Y.Scale, yo = position.Y.Offset }
								mobileBtnPos[child.Name:sub(4)] = tbl27
							end
						end
						if next(mobileBtnPos) then
							tbl26.mobileBtnPos = mobileBtnPos
							tbl26.mobileBtnLayout = _G._StrikeMobileLayoutVersion
						end
						if type(_G._StrikeMobileShown) == "table" then
							local mobileBtnShown = {}
							for k, v95 in pairs(_G._StrikeMobileShown) do
								if v95 == false then
									mobileBtnShown[k] = false
								end
							end
							if next(mobileBtnShown) then
								tbl26.mobileBtnShown = mobileBtnShown
							end
						end
						if vezyMobileButtonsFrame then
							tbl26.ui.mobileVisible = vezyMobileButtonsFrame.Visible == true
						end
					end
				end)
				pcall(function()
					if _G._StrikeCollectPanels then
						tbl26.panels = _G._StrikeCollectPanels()
					end
				end)
				return tbl26
			end
			local function strikeApplyConfig(arg)
				if type(arg) ~= "table" then
					return
				end
				if type(arg.globals) == "table" then
					for k, global in pairs(arg.globals) do
						if fn34(global) then
							_G[k] = global
						end
					end
					if _G._StrikeNormalizeIntroSong then
						_G._StrikeIntroSong = _G._StrikeNormalizeIntroSong(_G._StrikeIntroSong) or "Song 1"
					end
					if _G._StrikeRefreshIntroSong then
						pcall(_G._StrikeRefreshIntroSong)
					end
					if type(_G._VezyCustomSkyMode) == "string" and (_G._VezyCustomSkyMode:lower() == "off" or _G._VezyCustomSkyMode == "") then
						_G._VezyCustomSkyMode = "None"
					end
					do
						local mAim = type(_G._VezyBatAimbotMode) == "string" and _G._VezyBatAimbotMode:upper() or ""
						_G._VezyBatAimbotMode = (mAim == "V2") and "V2" or "V1"
					end
					if _G._StrikeSpd and type(_G._StrikeSpd.LoadSavedMethodTables) == "function" then
						pcall(_G._StrikeSpd.LoadSavedMethodTables)
					end
				end
				local v95 = "table"
				if type(arg.keybinds) == v95 then
					pcall(function()
						for k, keybind in pairs(arg.keybinds) do
							if tbl17[k] ~= nil and type(keybind) == "string" and Enum.KeyCode[keybind] then
								tbl17[k] = Enum.KeyCode[keybind]
							end
						end
					end)
				end
				if type(arg.settings) == "table" then
					pcall(function()
						local loadedRadius = tonumber(arg.settings.StealRadius) or tonumber(_G._StrikeChupaStealRadius) or 61
						local loadedTrigger = tonumber(arg.settings.TriggerRadius) or tonumber(_G._StrikeChupaTriggerRadius) or 14
						loadedRadius = math.clamp(loadedRadius, 1, 150)
						loadedTrigger = math.clamp(loadedTrigger, 1, 150)
						_G._StrikeChupaStealRadius = loadedRadius
						_G._StrikeChupaTriggerRadius = loadedTrigger
						tbl18.StealRadius = loadedRadius
						tbl18.StealDuration = 1.3
						tbl18.TriggerRadius = loadedTrigger
						tbl19.STEAL_RADIUS = loadedRadius
						tbl19.STEAL_DURATION = 1.3
						tbl19.TRIGGER_RADIUS = loadedTrigger
						if arg.settings.StealMode == "V1" or arg.settings.StealMode == "V2" then
							_G._StrikeAutoStealMode = arg.settings.StealMode
						end
						if arg.settings.AutoStealEnabled ~= nil then
							tbl18.AutoStealEnabled = arg.settings.AutoStealEnabled == true
						end
					end)
				end
				do
					local mSteal = type(_G._StrikeAutoStealMode) == "string" and _G._StrikeAutoStealMode:upper() or ""
					_G._StrikeAutoStealMode = (mSteal == "V2") and "V2" or "V1"
					_G._StrikeChupaStealRadius = math.clamp(tonumber(_G._StrikeChupaStealRadius) or 61, 1, 150)
					_G._StrikeChupaTriggerRadius = math.clamp(tonumber(_G._StrikeChupaTriggerRadius) or 14, 1, 150)
					tbl18.StealRadius = _G._StrikeChupaStealRadius
					tbl18.TriggerRadius = _G._StrikeChupaTriggerRadius
					tbl19.STEAL_RADIUS = _G._StrikeChupaStealRadius
					tbl19.TRIGGER_RADIUS = _G._StrikeChupaTriggerRadius
					if _G._StrikeSyncAutoStealMode then
						pcall(_G._StrikeSyncAutoStealMode, _G._StrikeAutoStealMode)
					end
					if _G._StrikeSyncAutoStealRadius then
						pcall(_G._StrikeSyncAutoStealRadius, _G._StrikeChupaStealRadius)
					end
					if _G._StrikeSyncAutoStealTriggerRadius then
						pcall(_G._StrikeSyncAutoStealTriggerRadius, _G._StrikeChupaTriggerRadius)
					end
				end
				if _G._VezyBgImageId and _G._VezyBgImageId ~= "" and _G._StrikeSyncAccentToBg then
					pcall(_G._StrikeSyncAccentToBg)
				elseif type(arg.accent) == "table" and #arg.accent == 3 then
					pcall(function()
						local color2 = Color3.fromRGB(arg.accent[1], arg.accent[2], arg.accent[3])
						if _G._StrikeApplyAccent then
							_G._StrikeApplyAccent(color2)
						elseif _G._StrikeSetTagColor then
							_G._StrikeSetTagColor(color2)
						end
					end)
				end
				if type(arg.ui) == "table" then
					pcall(function()
						if tonumber(arg.ui.scale) and _G._StrikeApplyUIScale then
							local v96 = 0.5
							_G._StrikeApplyUIScale(math.clamp(tonumber(arg.ui.scale), v96, 2))
						end
					end)
					pcall(function()
						local strikeOuterRef = _G.StrikeOuterRef
						if not (strikeOuterRef and strikeOuterRef.Parent) then
							return
						end
						local winPos = arg.ui.winPos
						local winSize = arg.ui.winSize
						if type(winPos) == "table" and #winPos == 4 then
							strikeOuterRef.Position = UDim2.new(winPos[1], winPos[2], winPos[3], winPos[4])
						end
						if type(winSize) == "table" and #winSize == 4 and (winSize[2] > 0 or winSize[4] > 0) then
							strikeOuterRef.Size = UDim2.new(0, 320, 0, math.clamp(tonumber(winSize[4]) or 470, 420, 500))
						end
					end)
					pcall(function()
						if arg.ui.winVisible ~= nil then
							_G._StrikeWantMinimized = arg.ui.winVisible == false
							if _G._StrikeSetMinimized then
								_G._StrikeSetMinimized(_G._StrikeWantMinimized)
							end
						end
					end)
				end
				pcall(function()
					local v96 = "table"
					if type(arg.stealBarPos) == v96 and #arg.stealBarPos == 4 then
						_G._VlPbPos = arg.stealBarPos
						if _G._StrikeApplyStealBarPos then
							_G._StrikeApplyStealBarPos()
						end
					end
					local adaptStealBarScale = tonumber(arg.stealBarScale)
					if adaptStealBarScale then
						_G._AdaptStealBarScale = adaptStealBarScale
						if _G._RaVeSetStealBarScale then
							_G._RaVeSetStealBarScale(adaptStealBarScale * 100 * (_G._StrikeDeviceScale or 1))
						end
						if _G._StrikeRefreshStealBarScale then
							pcall(_G._StrikeRefreshStealBarScale)
						end
					end
				end)
				pcall(function()
					if type(arg.mobileBtnPos) ~= "table" then
						return
					end
					if arg.mobileBtnLayout ~= _G._StrikeMobileLayoutVersion then
						_G._VezyMobileBtnPos = nil
						return
					end
					_G._VezyMobileBtnPos = arg.mobileBtnPos
					local vezyMobileButtonsFrame = _G._StrikeMobileButtonsFrame
					vezyMobileButtonsFrame = vezyMobileButtonsFrame and vezyMobileButtonsFrame.Parent
					if not vezyMobileButtonsFrame then
						return
					end
					for k, mobileBtnPo in pairs(arg.mobileBtnPos) do
						local v96 = vezyMobileButtonsFrame:FindFirstChild("MB_" .. k)
						if v96 and tonumber(mobileBtnPo.xs) then
							v96.Position = UDim2.new(mobileBtnPo.xs, mobileBtnPo.xo, mobileBtnPo.ys, mobileBtnPo.yo)
						end
					end
				end)
				pcall(function()
					if arg.ui and arg.ui.mobileVisible ~= nil and _G._StrikeMobileButtonsFrame then
						_G._StrikeMobileButtonsFrame.Visible = arg.ui.mobileVisible == true
					end
					_G._StrikeMobileShown = _G._StrikeMobileShown or {}
					if type(arg.mobileBtnShown) == "table" then
						for k, v96 in pairs(arg.mobileBtnShown) do
							if v96 == false then
								_G._StrikeMobileShown[k] = false
							end
						end
					end
					if _G._StrikeApplyMobileBtnScale and tonumber(_G._StrikeMobileBtnScale) then
						_G._StrikeApplyMobileBtnScale(_G._StrikeMobileBtnScale)
					end
					if tbl21.MobileCircle then
						pcall(tbl21.MobileCircle, _G._StrikeMobileCircle == true)
					end
					if _G._StrikeApplyHideMobile then
						pcall(_G._StrikeApplyHideMobile, _G._VezyHideSideBtns == true)
					end
					if tbl21.HideSideBtns then
						pcall(tbl21.HideSideBtns, _G._VezyHideSideBtns == true)
					end
					if tbl21.SkipIntro then
						pcall(tbl21.SkipIntro, _G._StrikeSkipIntro == true)
					end
					if tbl21.LockUI then
						pcall(tbl21.LockUI, _G._StrikeUILocked == true)
					end
					if _G._StrikeRefreshHdrLockIcon then
						pcall(_G._StrikeRefreshHdrLockIcon)
					end
					if _G._StrikeRefreshMobilePickRows then
						pcall(_G._StrikeRefreshMobilePickRows)
					end
				end)
				pcall(function()
					if type(arg.speed) == "table" then
						strikeSpd.SetProfile(arg.speed.family or "normal", arg.speed.carry == true)
					end
				end)
				local enabled = type(arg.enabled) == "table" and arg.enabled or {}
				local flags = type(arg.flags) == "table" and arg.flags or {}
				pcall(function()
					for k, v96 in pairs(enabled) do
						tbl20[k] = v96 == true
					end
				end)
				pcall(function()
					if enabled.InfiniteJump then
						_G.VezyEnableInfJump()
					end
					if enabled.AntiRagdoll then
						v81()
					end
					if enabled.AutoSteal then
						v79()
					end
					if enabled.Optimizer and type(_G._AdaptStartAntiLag) == "function" then
						pcall(_G._AdaptStartAntiLag)
					end
					if flags.ultraMode and type(_G._StrikeStartShinyGraphics) == "function" then
						pcall(_G._StrikeStartShinyGraphics)
					end
					if (enabled.RemoveAccessories or enabled.ShinyGraphics) and type(_G._AdaptStartVisualStrip) == "function" then
						pcall(_G._AdaptStartVisualStrip)
					end
					if enabled.Unwalk then
						fn27()
					end
					if _G._StrikeSetAvatarESP then
						_G._StrikeSetAvatarESP(_G._StrikeAvatarESP == true)
					end
					if flags.autoSwing == false then
						flag15 = false
						_G._VezyAutoSwingEnabled = false
					else
						flag15 = true
						_G._VezyAutoSwingEnabled = true
					end
					if flags.autoBat then
						flag14 = true
						_G._VezyBatAimbotOn = true
						if _G.VezyStartBatAimbotDispatch then
							_G.VezyStartBatAimbotDispatch()
						end
					end
					if _G._StrikeTPBatOn then
						_G._StrikeTPBatOn = false
						if _G._StrikeStartTPBat then
							_G._StrikeStartTPBat()
						end
					end
				end)
				pcall(function()
					for k, v96 in pairs(enabled) do
						local v97 = tbl21[k]
						if v97 then
							pcall(v97, v96 == true)
						end
					end
					if tbl21.AutoBat then
						pcall(tbl21.AutoBat, flags.autoBat == true)
					end
					if tbl21.BatBypass then
						pcall(tbl21.BatBypass, _G._StrikeBatBypassOn == true)
					end
					if tbl21.AutoSwing then
						pcall(tbl21.AutoSwing, flag15 == true)
					end
					if tbl21.AimbotAutoSwing then
						pcall(tbl21.AimbotAutoSwing, _G._StrikeAimbotAutoSwing ~= false)
					end
					if tbl21.UltraMode then
						pcall(tbl21.UltraMode, flags.ultraMode == true)
					end
					if tbl21.TPBat then
						pcall(tbl21.TPBat, _G._StrikeTPBatOn == true)
					end
					if not (type(_G._VezyBatAimbotMode) == "string" and _G._VezyBatAimbotMode:upper() == "V2") then
						if _G._StrikeEnsureV1AntiDie then
							pcall(_G._StrikeEnsureV1AntiDie)
						else
							_G._StrikeAntiDie = true
							if tbl21.AntiDie then
								pcall(tbl21.AntiDie, true)
							end
							if type(_G.startAntiDie) == "function" then
								pcall(_G.startAntiDie)
							end
						end
					else
						if tbl21.AntiDie then
							pcall(tbl21.AntiDie, _G._StrikeAntiDie == true)
						end
						if _G._StrikeAntiDie == true and type(_G.startAntiDie) == "function" then
							pcall(_G.startAntiDie)
						elseif _G._StrikeAntiDie ~= true and type(_G.stopAntiDie) == "function" then
							pcall(_G.stopAntiDie)
						end
					end
					if tbl21.AntiFling then
						pcall(tbl21.AntiFling, _G._StrikeAntiFling == true)
					end
					if _G._StrikeAntiFling == true and type(_G._StrikeStartAntiFling) == "function" then
						pcall(_G._StrikeStartAntiFling)
					elseif _G._StrikeAntiFling ~= true and type(_G._StrikeStopAntiFling) == "function" then
						pcall(_G._StrikeStopAntiFling)
					end
					if tbl21.AntiBat then
						pcall(tbl21.AntiBat, _G._StrikeAntiBat == true)
					end
					if _G._StrikeAntiBat == true and type(_G.startAntiBat) == "function" then
						pcall(_G.startAntiBat)
					elseif _G._StrikeAntiBat ~= true and type(_G.stopAntiBat) == "function" then
						pcall(_G.stopAntiBat)
					end
					if _G._StrikeBodyLockRange ~= nil then
						_G._StrikeBodyLockRange = math.clamp(math.floor((tonumber(_G._StrikeBodyLockRange) or 20) + 0.5), 5, 200)
					end
					if tbl21.LockEnemy then
						pcall(tbl21.LockEnemy, _G._StrikeBodyLockOn == true)
					end
					if type(_G._StrikeSetBodyLock) == "function" then
						pcall(_G._StrikeSetBodyLock, _G._StrikeBodyLockOn == true)
					end
					if tbl21.BatCounter then
						pcall(tbl21.BatCounter, _G._StrikeBatCounterOn == true)
					end
					if type(_G._StrikeSetBatCounter) == "function" then
						pcall(_G._StrikeSetBatCounter, _G._StrikeBatCounterOn == true)
					end
					if tbl21.MedusaCounter then
						pcall(tbl21.MedusaCounter, _G._StrikeMedusaCounterOn == true)
					end
					if type(_G._StrikeSetMedusaCounter) == "function" then
						pcall(_G._StrikeSetMedusaCounter, _G._StrikeMedusaCounterOn == true)
					end
					if tbl21.TronTrail then
						pcall(tbl21.TronTrail, _G._StrikeTronTrail == true)
					end
					if _G._StrikeSetTronTrail then
						pcall(_G._StrikeSetTronTrail, _G._StrikeTronTrail == true)
					end
					if tbl21.MirrorTPDown then
						pcall(tbl21.MirrorTPDown, _G._StrikeMirrorTPDown == true)
					end
					if tbl21.RemoveCamShake then
						pcall(tbl21.RemoveCamShake, _G._StrikeRemoveCamShake == true)
					end
					if tbl21.TpBatOffAfterHit then
						pcall(tbl21.TpBatOffAfterHit, _G._StrikeTpBatOffAfterHit == true)
					end
					if _G._StrikeAutoSpeedMode ~= "On Pick Up" and _G._StrikeAutoSpeedMode ~= "Soft Steal" then
						_G._StrikeAutoSpeedMode = "On Pick Up"
					end
					_G._StrikeAutoSpeedRange = math.clamp(math.floor((tonumber(_G._StrikeAutoSpeedRange) or 15) + 0.5), 1, 100)
					if tbl21.AutoSpeed then
						pcall(tbl21.AutoSpeed, _G._StrikeAutoSpeedOn == true)
					end
					local loadedSkin = _G._StrikeDisplaySkin
					if (type(loadedSkin) ~= "string" or loadedSkin == "") and _G._StrikeCustomSkin == true then
						loadedSkin = _G._StrikeSkinColor or "PURPLE"
					end
					if type(loadedSkin) ~= "string" or loadedSkin == "" or loadedSkin == "None" then
						loadedSkin = "Off"
					end
					_G._StrikeDisplaySkin = loadedSkin
					_G._StrikeCustomSkin = loadedSkin ~= "Off"
					if tbl21.CustomSkin then
						pcall(tbl21.CustomSkin, loadedSkin)
					end
					if tbl21.SwordSkin then
						pcall(tbl21.SwordSkin, _G._StrikeSwordSkin or "Off")
					end
					if tbl21.AutoTPDown then
						pcall(tbl21.AutoTPDown, _G._StrikeAutoTPDownEnabled == true)
					end
					if tbl21.AutoTPDownY and _G._StrikeAutoTPDownHeightTrigger then
						pcall(tbl21.AutoTPDownY, _G._StrikeAutoTPDownHeightTrigger)
					end
					if tbl21.ShowE01Warning then
						pcall(tbl21.ShowE01Warning, _G._StrikeShowE01Warning == true)
					end
					if _G._StrikeShowE01Warning ~= true then
						_G._StrikeE01StartedAt = nil
						if _G._StrikeE01Gui then
							_G._StrikeE01Gui.Enabled = false
						end
					end
				end)
				pcall(function()
					for k, v96 in pairs(tbl23) do
						local v97 = tbl17[k]
						if v96 and v96.Parent then
							v96.Text = _G._StrikeKeyName(v97)
						end
					end
				end)
				for _, v96 in ipairs({
					"_StrikeRefreshSpeedModes",
					"_StrikeRefreshSpeedMethod",
					"_StrikeRefreshAutoSpeedMode",
					"_StrikeRefreshAutoSpeedRange",
					"_StrikeRefreshAutoStealMode",
					"_StrikeRefreshTPBatMode",
					"_StrikeRefreshRagdollMode",
					"_StrikeRefreshAimbotModeBtns",
					"_StrikeRefreshBatBypassMode",
					"_StrikeRefreshBatBypassSpeed",
					"_VezyRefreshJumpModeBtns",
					"_StrikeRefreshDropType",
					"_StrikeRefreshAnimPack",
					"_StrikeRefreshIntroSong",
					"_VezyRefreshSkyTheme",
					"_VezyRefreshDisplayMode",
					"_VezyRefreshCustomFOV",
					"_VezyRefreshStretchFOV",
					"_StrikeRefreshESPKind",
					"_StrikeSyncESPRow",
					"_StrikeRefreshCustomSkin",
					"_StrikeRefreshSwordSkin",
					"_StrikeRefreshHdrLockIcon",
					"_StrikeRefreshInstaResetKey",
					"_StrikeRefreshDuelLaggerKey",
					"_VezyRefreshStealBarScale",
					"_StrikeSyncMobileSpeedBtns",
					"_StrikeSyncMobileBtns",
					"_StrikeRefreshSpeedInputs",
					"_StrikeRefreshUISizeButtons",
					"_StrikeRefreshMobileBtnSizeButtons",
					"_StrikeRefreshUIToggleKey",
					"VezySyncBgPicker",
					"_StrikeRefreshAutoSteal",
					"_StrikeRefreshAutoStealRadius",
					"_StrikeRefreshAutoStealTriggerRadius",
					"_StrikeRefreshLockEnemyRange",
				}) do
					if type(_G[v96]) == "function" then
						pcall(_G[v96])
					end
				end
				task.delay(0.6, function()
					pcall(function()
						if _G.VezyApplyCustomSky and _G._VezyCustomSkyMode then
							_G.VezyApplyCustomSky(_G._VezyCustomSkyMode)
						end
						if _G._RaVeApplySelectedAnimation and _G._StrikeAnimPack then
							_G._RaVeApplySelectedAnimation(_G._StrikeAnimPack)
						end
						if _G._StrikeStretchAmount == nil and tonumber(_G._StrikeStretchValue) and tonumber(_G._StrikeStretchValue) < 0.999 then
							_G._StrikeStretchAmount = math.clamp(math.floor((1 - tonumber(_G._StrikeStretchValue)) * 100 + 0.5), 0, 60)
						end
						if (tonumber(_G._StrikeStretchAmount) or 0) > 0 and _G._StrikeEnableStretchRez then
							_G._StrikeEnableStretchRez()
						elseif _G._StrikeDisableStretchRez then
							_G._StrikeDisableStretchRez()
						end
						if (tonumber(_G._VezyCustomFOV) or 70) ~= 70 and _G.VezyEnableFOV then
							_G.VezyEnableFOV()
						elseif _G.VezyDisableFOV then
							_G.VezyDisableFOV()
						end
						if _G._StrikeRestorePanels then
							_G._StrikeRestorePanels(arg.panels)
						else
							_G._StrikePendingPanelRestore = arg.panels
						end
						if _G._StrikeRefreshPanelBtns then
							_G._StrikeRefreshPanelBtns()
						end
					end)
				end)
			end
			local v95 = nil
			local flag20 = false
			_G._StrikeBootDone = false
			local function krixSaveNowInstant()
				if not flag19 then
					return
				end
				if not _G._StrikeBootDone then
					return
				end
				if _G._StrikeSettingsReset == true then
					return
				end
				flag20 = false
				local ok, result = pcall(function()
					return HttpService:JSONEncode(strikeCollectConfig())
				end)
				if not ok or type(result) ~= "string" then
					return
				end
				if result == v95 then
					return
				end
				v95 = result
				pcall(writefile, "StrikeHub_Auto.json", result)
			end
			local function krixSaveNow()
				if flag20 then
					return
				end
				flag20 = true
				task.delay(0.6, function()
					if flag20 then
						krixSaveNowInstant()
					end
				end)
			end
			_G.KRIXSaveNow = krixSaveNow
			_G.KRIXSaveNowInstant = krixSaveNowInstant
			fn31 = krixSaveNow
			_G._StrikeSaveNow = krixSaveNowInstant
			_G._StrikeCollectConfig = strikeCollectConfig
			_G._StrikeApplyConfig = strikeApplyConfig
			local autoSaveRuntime = { active = true }
			_G._StrikeAutoSaveRuntime = autoSaveRuntime
			task.spawn(function()
			    if readfile and isfile and isfile("StrikeHub_Auto.json") then
			        local ok, decoded = pcall(function()
			            return HttpService:JSONDecode(readfile("StrikeHub_Auto.json"))
			        end)
			        if ok and type(decoded) == "table" then
			            pcall(strikeApplyConfig, decoded)
			        end
			    end
			    _G._StrikeBootDone = true
			    while autoSaveRuntime.active do
			        task.wait(30)
			        if autoSaveRuntime.active and flag19 then
			            pcall(krixSaveNowInstant)
			        end
			    end
			end)
			autoSaveRuntime.Destroy = function()
			    autoSaveRuntime.active = false
			    if flag19 then
			        pcall(krixSaveNowInstant)
			    end
			    for _, connection in ipairs(tbl24) do
			        pcall(function()
			            connection:Disconnect()
			        end)
			    end
			    tbl24 = {}
			    _G._StrikeAutoSaveRuntime = nil
			end
		end
		strikeRunModule("module@18884", fn32)
	end
	do
		local function fn32()
			local v94 = localPlayer
			if _G._StrikeAvatarESPRuntime and _G._StrikeAvatarESPRuntime.Destroy then
				pcall(_G._StrikeAvatarESPRuntime.Destroy)
			end
			local tbl24 = {}
			local function fn33(arg, arg2)
				local connection = arg:Connect(arg2)
				tbl24[#tbl24 + 1] = connection
				return connection
			end
			local tbl25 = {}
			local screenGui = Instance.new("ScreenGui")
			screenGui.Name = "StrikeAvatarESP"
			screenGui.ResetOnSpawn = false
			screenGui.IgnoreGuiInset = true
			screenGui.DisplayOrder = -999
			pcall(function()
				screenGui.Parent = gethui and gethui() or game:GetService("CoreGui")
			end)
			if not screenGui.Parent then
				screenGui.Parent = v94:WaitForChild("PlayerGui")
			end
			local function fn34()
				return _G._StrikeAccent or _G._AdaptESPColor or Color3.fromRGB(46, 166, 255)
			end
			local function createBillboardGui(arg)
				if tbl25[arg] and tbl25[arg].Parent then
					return tbl25[arg]
				end
				local accent = fn34()
				local billboardGui = Instance.new("BillboardGui")
				billboardGui.Name = "AvatarCrest_" .. arg.Name
				billboardGui.Size = UDim2.fromScale(2.45, 2.45)
				billboardGui.StudsOffset = Vector3.new(3.4, 2.2, 0)
				billboardGui.AlwaysOnTop = true
				billboardGui.Enabled = false
				billboardGui.Parent = screenGui

				local frame = Instance.new("Frame")
				frame.Size = UDim2.new(1, 0, 1, 0)
				frame.BackgroundTransparency = 1
				frame.Parent = billboardGui

				local function buildWingSide(isLeft)
					local wing = Instance.new("Frame")
					wing.Name = isLeft and "WingLeft" or "WingRight"
					wing.AnchorPoint = Vector2.new(isLeft and 1 or 0, 0.5)
					wing.Position = UDim2.fromScale(isLeft and 0.27 or 0.73, 0.44)
					wing.Size = UDim2.fromScale(0.24, 0.40)
					wing.BackgroundTransparency = 1
					wing.BorderSizePixel = 0
					wing.ZIndex = 1
					wing.Parent = frame

					local dir = isLeft and 1 or -1
					local specs = {
						{ ax = isLeft and 1 or 0, px = isLeft and 1 or 0, py = 0.36, sx = 0.92, sy = 0.28, rot = 32 * dir, tr = 0.08 },
						{ ax = 0.5, px = isLeft and 0.18 or 0.82, py = 0.14, sx = 0.32, sy = 0.26, rot = 52 * dir, tr = 0.08 },
						{ ax = isLeft and 1 or 0, px = isLeft and 1 or 0, py = 0.68, sx = 0.80, sy = 0.26, rot = 14 * dir, tr = 0.12 },
						{ ax = 0.5, px = isLeft and 0.24 or 0.76, py = 0.64, sx = 0.26, sy = 0.24, rot = 42 * dir, tr = 0.12 },
						{ ax = isLeft and 1 or 0, px = isLeft and 1.02 or -0.02, py = 0.52, sx = 0.45, sy = 0.44, rot = 0, tr = 0.08 },
					}
					for _, sp in ipairs(specs) do
						local part = Instance.new("Frame")
						part.AnchorPoint = Vector2.new(sp.ax, 0.5)
						part.Position = UDim2.fromScale(sp.px, sp.py)
						part.Size = UDim2.fromScale(sp.sx, sp.sy)
						part.Rotation = sp.rot
						part.BackgroundColor3 = accent
						part.BackgroundTransparency = sp.tr
						part.BorderSizePixel = 0
						part.ZIndex = 1
						part.Parent = wing
					end
				end

				buildWingSide(true)
				buildWingSide(false)

				local shieldBorderTop = Instance.new("Frame")
				shieldBorderTop.Name = "ShieldBorderTop"
				shieldBorderTop.AnchorPoint = Vector2.new(0.5, 0.5)
				shieldBorderTop.Position = UDim2.fromScale(0.5, 0.415)
				shieldBorderTop.Size = UDim2.fromScale(0.54, 0.43)
				shieldBorderTop.BackgroundColor3 = accent
				shieldBorderTop.BorderSizePixel = 0
				shieldBorderTop.ZIndex = 2
				shieldBorderTop.Parent = frame

				local shieldBorderBottom = Instance.new("Frame")
				shieldBorderBottom.Name = "ShieldBorderBottom"
				shieldBorderBottom.AnchorPoint = Vector2.new(0.5, 0.5)
				shieldBorderBottom.Position = UDim2.fromScale(0.5, 0.625)
				shieldBorderBottom.Size = UDim2.fromScale(0.3818, 0.3818)
				shieldBorderBottom.Rotation = 45
				shieldBorderBottom.BackgroundColor3 = accent
				shieldBorderBottom.BorderSizePixel = 0
				shieldBorderBottom.ZIndex = 2
				shieldBorderBottom.Parent = frame

				local shieldFillTop = Instance.new("Frame")
				shieldFillTop.Name = "ShieldFillTop"
				shieldFillTop.AnchorPoint = Vector2.new(0.5, 0.5)
				shieldFillTop.Position = UDim2.fromScale(0.5, 0.418)
				shieldFillTop.Size = UDim2.fromScale(0.49, 0.395)
				shieldFillTop.BackgroundColor3 = Color3.fromRGB(11, 15, 25)
				shieldFillTop.BorderSizePixel = 0
				shieldFillTop.ZIndex = 3
				shieldFillTop.Parent = frame

				local shieldFillBottom = Instance.new("Frame")
				shieldFillBottom.Name = "ShieldFillBottom"
				shieldFillBottom.AnchorPoint = Vector2.new(0.5, 0.5)
				shieldFillBottom.Position = UDim2.fromScale(0.5, 0.622)
				shieldFillBottom.Size = UDim2.fromScale(0.3465, 0.3465)
				shieldFillBottom.Rotation = 45
				shieldFillBottom.BackgroundColor3 = Color3.fromRGB(11, 15, 25)
				shieldFillBottom.BorderSizePixel = 0
				shieldFillBottom.ZIndex = 3
				shieldFillBottom.Parent = frame

				local imageLabel = Instance.new("ImageLabel")
				imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
				imageLabel.Size = UDim2.fromScale(0.39, 0.39)
				imageLabel.Position = UDim2.fromScale(0.5, 0.49)
				imageLabel.BackgroundColor3 = Color3.fromRGB(22, 29, 47)
				imageLabel.BackgroundTransparency = 0.08
				imageLabel.Image = "rbxthumb://type=AvatarHeadShot&id=" .. arg.UserId .. "&w=150&h=150"
				imageLabel.ZIndex = 5
				imageLabel.Parent = frame
				local uiCorner2 = Instance.new("UICorner")
				uiCorner2.CornerRadius = UDim.new(1, 0)
				uiCorner2.Parent = imageLabel
				local imgStroke = Instance.new("UIStroke")
				imgStroke.Color = accent
				imgStroke.Thickness = 1.6
				imgStroke.Transparency = 0.12
				imgStroke.Parent = imageLabel

				tbl25[arg] = billboardGui
				return billboardGui
			end
			local function fn35(arg)
				local v95 = tbl25[arg]
				if v95 then
					pcall(function()
						v95:Destroy()
					end)
				end
				tbl25[arg] = nil
			end
			fn33(Players.PlayerAdded, function(arg)
				if arg ~= v94 then
					pcall(createBillboardGui, arg)
				end
			end)
			fn33(Players.PlayerRemoving, fn35)
			local function setAvatarESP(enabled)
			    _G._StrikeAvatarESP = enabled == true
			    for player, billboard in pairs(tbl25) do
			        local character = player.Character
			        local head = character and character:FindFirstChild("Head")
			        billboard.Adornee = head
			        billboard.Enabled = enabled == true and head ~= nil
			    end
			end
			for _, player in ipairs(Players:GetPlayers()) do
			    if player ~= v94 then
			        local billboard = createBillboardGui(player)
			        local head = player.Character and player.Character:FindFirstChild("Head")
			        billboard.Adornee = head
			    end
			end
			fn33(RunService.Heartbeat, function()
			    for player, billboard in pairs(tbl25) do
			        local character = player.Character
			        local head = character and character:FindFirstChild("Head")
			        billboard.Adornee = head
			        billboard.Enabled = _G._StrikeAvatarESP == true and head ~= nil
			    end
			end)
			_G._StrikeSetAvatarESP = setAvatarESP
			_G._StrikeAvatarESPRuntime = { Destroy = function()
			    for _, connection in ipairs(tbl24) do
			        pcall(function()
			            connection:Disconnect()
			        end)
			    end
			    tbl24 = {}
			    pcall(function()
			        screenGui:Destroy()
			    end)
			    _G._StrikeAvatarESPRuntime = nil
			end }
			setAvatarESP(_G._StrikeAvatarESP == true)
		end
		strikeRunModule("module@19026", fn32)
	end
end
do
	do
		do
			local function fn32()
				local Players2 = game:GetService("Players")
				local RunService = game:GetService("RunService")
				if _G._StrikeAntiTpEspRuntime and _G._StrikeAntiTpEspRuntime.Destroy then
					pcall(_G._StrikeAntiTpEspRuntime.Destroy)
				end
				local strikeAntiTpEsp = {
					Settings = {
						Color = Color3.fromRGB(190, 100, 255),
						MaxDistance = 300,
						MaxAcceptedSpeed = 300,
						GhostShowDistance = 6,
						GhostHideDistance = 3,
					},
					Connections = {},
					Ghosts = {},
				}
				_G._StrikeAntiTpEsp = strikeAntiTpEsp
				local function fn33()
					return _G._StrikeAntiTpESP == true
				end
				local function fn34(arg)
					table.insert(strikeAntiTpEsp.Connections, arg)
					return arg
				end
				local function fn35(arg)
					return typeof(arg) == "Vector3" and arg.X == arg.X and arg.Y == arg.Y and arg.Z == arg.Z and math.abs(arg.X) < 1000000 and math.abs(arg.Y) < 1000000 and math.abs(arg.Z) < 1000000
				end
				local strikeAntiTpGhosts = workspace:FindFirstChild("StrikeAntiTpGhosts")
				if strikeAntiTpGhosts then
					strikeAntiTpGhosts:Destroy()
				end
				local folder = Instance.new("Folder")
				folder.Name = "StrikeAntiTpGhosts"
				folder.Parent = workspace
				setmetatable({}, { __mode = "k" })
				local function getAccentColor()
					return typeof(_G._StrikeAccent) == "Color3" and _G._StrikeAccent or strikeAntiTpEsp.Settings.Color
				end
				strikeAntiTpEsp.Settings.Color = getAccentColor()
				local function removeGhost(player)
				    local state = strikeAntiTpEsp.Ghosts[player]
				    if state and state.marker then
				        state.marker:Destroy()
				    end
				    strikeAntiTpEsp.Ghosts[player] = nil
				end
				local function getState(player)
				    local state = strikeAntiTpEsp.Ghosts[player]
				    if state then
				        return state
				    end
				    local marker = Instance.new("Part")
				    marker.Name = "AntiTP_" .. player.Name
				    marker.Size = Vector3.new(2, 5, 1)
				    marker.Anchored = true
				    marker.CanCollide = false
				    marker.CanQuery = false
				    marker.CanTouch = false
				    marker.Material = Enum.Material.Neon
				    marker.Color = getAccentColor()
				    marker.Transparency = 1
				    marker.Parent = folder
				    state = { marker = marker, lastPosition = nil, lastTime = os.clock(), expires = 0 }
				    strikeAntiTpEsp.Ghosts[player] = state
				    return state
				end
				local function refreshAntiTpColor(newColor)
				    local col = typeof(newColor) == "Color3" and newColor or getAccentColor()
				    strikeAntiTpEsp.Settings.Color = col
				    for _, state in pairs(strikeAntiTpEsp.Ghosts) do
				        if state and state.marker and state.marker.Parent then
				            state.marker.Color = col
				        end
				    end
				end
				_G._StrikeRefreshAntiTpColor = refreshAntiTpColor
				fn34(Players2.PlayerRemoving:Connect(removeGhost))
				for _, player in ipairs(Players2:GetPlayers()) do
				    if player ~= Players2.LocalPlayer then
				        getState(player)
				    end
				end
				fn34(RunService.Heartbeat:Connect(function()
				    local localCharacter = Players2.LocalPlayer.Character
				    local localRoot = localCharacter and localCharacter:FindFirstChild("HumanoidRootPart")
				    local now = os.clock()
				    local currentAccent = getAccentColor()
				    for _, player in ipairs(Players2:GetPlayers()) do
				        if player ~= Players2.LocalPlayer then
				            local state = getState(player)
				            if state.marker.Color ~= currentAccent then
				                state.marker.Color = currentAccent
				            end
				            local character = player.Character
				            local root = character and character:FindFirstChild("HumanoidRootPart")
				            if root then
				                local position = root.Position
				                if state.lastPosition then
				                    local dt = math.max(now - state.lastTime, 1 / 240)
				                    local distance = (position - state.lastPosition).Magnitude
				                    local speed = distance / dt
				                    if fn33() and speed > strikeAntiTpEsp.Settings.MaxAcceptedSpeed and distance > strikeAntiTpEsp.Settings.GhostShowDistance then
				                        state.marker.CFrame = CFrame.new(state.lastPosition)
				                        state.marker.Transparency = 0.55
				                        state.expires = now + 1.5
				                    end
				                end
				                state.lastPosition = position
				                state.lastTime = now
				                local farAway = localRoot and (state.marker.Position - localRoot.Position).Magnitude > strikeAntiTpEsp.Settings.MaxDistance
				                if not fn33() or now > state.expires or farAway then
				                    state.marker.Transparency = 1
				                end
				            else
				                state.marker.Transparency = 1
				                state.lastPosition = nil
				                state.lastTime = now
				            end
				        end
				    end
				end))
				_G._StrikeAntiTpEspRuntime = { Destroy = function()
				    if _G._StrikeRefreshAntiTpColor == refreshAntiTpColor then
				        _G._StrikeRefreshAntiTpColor = nil
				    end
				    for _, connection in ipairs(strikeAntiTpEsp.Connections) do
				        pcall(function()
				            connection:Disconnect()
				        end)
				    end
				    strikeAntiTpEsp.Connections = {}
				    for player in pairs(strikeAntiTpEsp.Ghosts) do
				        removeGhost(player)
				    end
				    pcall(function()
				        folder:Destroy()
				    end)
				    _G._StrikeAntiTpEspRuntime = nil
				end }
			end
			strikeRunModule("module@19169", fn32)
		end
	end
	do
		local function fn32()
			local v94 = localPlayer
			local v95 = UserInputService
			if _G._StrikeAutoPathRuntime and _G._StrikeAutoPathRuntime.Destroy then
				pcall(_G._StrikeAutoPathRuntime.Destroy)
			end
			local tbl24 = {}
			local function fn33(arg, arg2)
				local connection = arg:Connect(arg2)
				tbl24[#tbl24 + 1] = connection
				return connection
			end
			local autoPath = { L = false, R = false, lRef = nil, rRef = nil }
			_G._AutoPath = autoPath
			local tbl25 = { "L1", "LEND", "LFINAL", "R1", "REND", "RFINAL" }
			local tbl26 = {
				L1 = Vector3.new(-474.92, -7.29, 94.61),
				LEND = Vector3.new(-481.07, -5.33, 94.88),
				LFINAL = Vector3.new(-471.56, -6.83, 6.73),
				R1 = Vector3.new(-474.75, -7.29, 25.36),
				REND = Vector3.new(-481.09, -5.33, 25.49),
				RFINAL = Vector3.new(-470.93, -6.83, 113.65),
			}
			local vector = Vector3.new(-476.48, -6.28, 92.73)
			local vector2 = Vector3.new(-483.12, -4.95, 94.8)
			local vector3 = Vector3.new(-476.16, -6.52, 25.62)
			local vector4 = Vector3.new(-483.06, -5.03, 25.48)
			local normalFaceL = Vector3.new(-482.25, -4.96, 92.09)
			local normalFaceR = Vector3.new(-482.06, -6.93, 35.47)
			local function fn35()
				local character = v94.Character
				return character and character:FindFirstChild("HumanoidRootPart")
			end
			local function fn36()
				local character = v94.Character
				return character and character:FindFirstChildOfClass("Humanoid")
			end
			local function fn37(arg, arg2)
				return Vector3.new(arg2.X - arg.Position.X, 0, arg2.Z - arg.Position.Z)
			end
			local function fn38()
				local v96, v97 = strikeSpd.Values()
				return tonumber(v96) or 60, tonumber(v97) or 29
			end
			local function fn39()
				return (fn38())
			end
			local function fn40()
				return (fn38())
			end
			local function fn41()
				local v96
				v96, v96 = fn38()
				return v96
			end
			local function fn42(arg)
				local character = v94.Character
				local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
				character = character and character:FindFirstChildOfClass("Humanoid")
				if not humanoidRootPart or not character or character.Health <= 0 then
					return false, nil
				end
				local vector5 = Vector3.new(arg.X - humanoidRootPart.Position.X, 0, arg.Z - humanoidRootPart.Position.Z)
				if vector5.Magnitude <= 1 then
					return true, humanoidRootPart
				end
				local unit = vector5.Unit
				local v96 = fn39()
				_G._RaVeLiveSpeed = { v = v96, t = os.clock() }
				local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity
				character:Move(unit, false)
				humanoidRootPart.AssemblyLinearVelocity = Vector3.new(unit.X * v96, assemblyLinearVelocity.Y, unit.Z * v96)
				return false, humanoidRootPart
			end
			local function fn43()
				local raVeTryAutoRouteSteal = _G._RaVeTryAutoRouteSteal
				if type(raVeTryAutoRouteSteal) == "function" then
					pcall(raVeTryAutoRouteSteal)
				end
			end
			local function fn44()
				local character = v94.Character
				local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
				character = character and character:FindFirstChildOfClass("Humanoid")
				if character then
					character:Move(Vector3.zero, false)
				end
				if humanoidRootPart then
					local curVel = humanoidRootPart.AssemblyLinearVelocity
					humanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, curVel.Y, 0)
					humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
				end
			end
			local strikeAutoPathWaypoints = {}
			for k, v96 in pairs(tbl26) do
				strikeAutoPathWaypoints[k] = v96
			end
			_G._StrikeAutoPathWaypoints = strikeAutoPathWaypoints
			local function fn45()
				if not writefile then
					return
				end
				local tbl27 = {}
				for _, v96 in ipairs(tbl25) do
					local v97 = strikeAutoPathWaypoints[v96]
					tbl27[v96] = { x = v97.X, y = v97.Y, z = v97.Z }
				end
				local ok, result = pcall(function()
					return HttpService:JSONEncode(tbl27)
				end)
				if ok then
					pcall(writefile, "StrikeAutoPathWaypoints.json", result)
				end
			end
			pcall(function()
				if not (isfile and isfile("StrikeAutoPathWaypoints.json")) then
					return
				end
				local ok, result = pcall(readfile, "StrikeAutoPathWaypoints.json")
				if not ok then
					return
				end
				local ok2, result2 = pcall(function()
					return HttpService:JSONDecode(result)
				end)
				if not (ok2 and type(result2) == "table") then
					return
				end
				for _, v96 in ipairs(tbl25) do
					local v97 = result2[v96]
					if type(v97) == "table" and tonumber(v97.x) and tonumber(v97.y) and tonumber(v97.z) then
						strikeAutoPathWaypoints[v96] = Vector3.new(tonumber(v97.x), tonumber(v97.y), tonumber(v97.z))
					end
				end
			end)
			_G._StrikeAutoPathSetWaypoint = function(arg, arg2)
				if not strikeAutoPathWaypoints[arg] then
					return false
				end
				arg2 = arg2 or fn35() and fn35().Position
				if not arg2 then
					return false
				end
				strikeAutoPathWaypoints[arg] = arg2
				fn45()
				return true
			end
			_G._StrikeAutoPathResetWaypoints = function()
				for k, v96 in pairs(tbl26) do
					strikeAutoPathWaypoints[k] = v96
				end
				fn45()
			end
			local vilonPathLinearVelocity = nil
			local vilonPathAttachment = nil
			local vector22 = Vector2.zero
			local n32 = 0
			local function fn46()
				if vilonPathLinearVelocity then
					pcall(function()
						vilonPathLinearVelocity.PlaneVelocity = Vector2.zero
						vilonPathLinearVelocity.Enabled = false
						vilonPathLinearVelocity:Destroy()
					end)
				end
				if vilonPathAttachment then
					pcall(function()
						vilonPathAttachment:Destroy()
					end)
				end
				vilonPathLinearVelocity = nil
				vilonPathAttachment = nil
				vector22 = Vector2.zero
				n32 = 0
			end
			local function fn47(parent)
				if not (parent and parent.Parent) then
					return nil
				end
				if not (vilonPathLinearVelocity and vilonPathLinearVelocity.Parent == parent) then
					fn46()
					vilonPathAttachment = parent:FindFirstChild("VilonPathAttachment")
					if not (vilonPathAttachment and vilonPathAttachment:IsA("Attachment")) then
						vilonPathAttachment = Instance.new("Attachment")
						vilonPathAttachment.Name = "VilonPathAttachment"
						vilonPathAttachment.Parent = parent
					end
					vilonPathLinearVelocity = parent:FindFirstChild("VilonPathLinearVelocity")
					if not (vilonPathLinearVelocity and vilonPathLinearVelocity:IsA("LinearVelocity")) then
						vilonPathLinearVelocity = Instance.new("LinearVelocity")
						vilonPathLinearVelocity.Name = "VilonPathLinearVelocity"
						vilonPathLinearVelocity.Parent = parent
					end
					vilonPathLinearVelocity.Attachment0 = vilonPathAttachment
					vilonPathLinearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
					vilonPathLinearVelocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Plane
					vilonPathLinearVelocity.PrimaryTangentAxis = Vector3.new(1, 0, 0)
					vilonPathLinearVelocity.SecondaryTangentAxis = Vector3.new(0, 0, 1)
					vilonPathLinearVelocity.ForceLimitsEnabled = true
					vilonPathLinearVelocity.ForceLimitMode = Enum.ForceLimitMode.PerAxis
					vilonPathLinearVelocity.PlaneVelocity = Vector2.zero
				end
				local n33 = math.max(parent.AssemblyMass, 1) * 1600
				vilonPathLinearVelocity.MaxPlanarAxesForce = Vector2.new(n33, n33)
				return vilonPathLinearVelocity
			end
			local function fn48(arg, arg2, arg3, arg4, arg5)
				local v96 = fn47(arg)
				if not v96 then
					return
				end
				local n33 = math.clamp(arg5 or 0.016666666666666666, 0.0041666666666666666, 0.033333333333333333)
				local vector23 = Vector2.new(arg3.X * arg4, arg3.Z * arg4)
				local magnitude = vector23.Magnitude
				if magnitude > n32 + 0.01 or magnitude >= 0.01 and vector22.Magnitude < 0.01 then
					vector22 = vector23
				else
					local n34 = 24
					if magnitude >= 0.01 and vector22.Magnitude >= 0.01 then
						n34 = vector22.Unit:Dot(vector23.Unit) < 0.96 and 34 or 24
					end
					vector22 = vector22:Lerp(vector23, 1 - math.exp(-n34 * n33))
				end
				n32 = magnitude
				_G._RaVeLiveSpeed = { v = arg4, t = os.clock() }
				pcall(function()
					arg2:Move(Vector3.zero, false)
				end)
				v96.Enabled = true
				v96.PlaneVelocity = vector22
			end
			local function fn49(arg, arg2)
				vector22 = Vector2.zero
				n32 = 0
				if arg2 then
					pcall(function()
						arg2:Move(Vector3.zero, false)
					end)
				end
				if vilonPathLinearVelocity and vilonPathLinearVelocity.Parent then
					pcall(function()
						vilonPathLinearVelocity.PlaneVelocity = Vector2.zero
						vilonPathLinearVelocity.Enabled = false
					end)
				end
			end
			local tbl27 = {
				active = false,
				controls = nil,
				jumpConn = nil,
				watchdog = nil,
				originalMoveFunction = nil,
				usedDisableFallback = false,
			}
			local function moveFunction()
			end
			local function fn50()
				local ok, result = pcall(function()
					local playerScripts = v94:FindFirstChild("PlayerScripts")
					playerScripts = playerScripts and playerScripts:FindFirstChild("PlayerModule")
					if not playerScripts then
						return nil
					end
					return require(playerScripts):GetControls()
				end)
				return ok and result or nil
			end
			local function fn51(arg)
				if not arg then
					return false
				end
				if arg.moveFunction == nil then
					return false
				end
				if arg.moveFunction ~= moveFunction then
					tbl27.originalMoveFunction = arg.moveFunction
				end
				arg.moveFunction = moveFunction
				return true
			end
			local function fn52()
				if not tbl27.active then
					return
				end
				tbl27.active = false
				if tbl27.jumpConn then
					tbl27.jumpConn:Disconnect()
					tbl27.jumpConn = nil
				end
				tbl27.watchdog = nil
				local controls = tbl27.controls or fn50()
				if controls then
					pcall(function()
						if controls.moveFunction == moveFunction then
							controls.moveFunction = tbl27.originalMoveFunction or v94.Move
						end
						if tbl27.usedDisableFallback then
							controls:Enable()
						end
					end)
				end
				tbl27.originalMoveFunction = nil
				tbl27.usedDisableFallback = false
				tbl27.controls = nil
			end
			local function fn53()
				if tbl27.active then
					return
				end
				tbl27.active = true
				tbl27.controls = fn50()
				tbl27.usedDisableFallback = false
				local flag19 = true
				if tbl27.controls then
					flag19 = false
					pcall(function()
						flag19 = fn51(tbl27.controls)
					end)
				end
				if not flag19 then
					tbl27.usedDisableFallback = true
					if tbl27.controls then
						pcall(function()
							tbl27.controls:Disable()
						end)
					end
					tbl27.jumpConn = v95.JumpRequest:Connect(function()
						if not tbl27.active then
							return
						end
						local v96 = fn36()
						if v96 and v96.Health > 0 then
							v96.Jump = true
						end
					end)
				end
				local watchdog = {}
				tbl27.watchdog = watchdog
				task.spawn(function()
					while true do
						if tbl27.active and tbl27.watchdog == watchdog then
							if not (autoPath.L or autoPath.R) then
								fn52()
								break
							else
								local controls = tbl27.controls
								if not controls then
									controls = fn50()
									tbl27.controls = controls
								end
								if controls then
									pcall(function()
										if tbl27.usedDisableFallback then
											controls:Disable()
										else
											fn51(controls)
										end
									end)
								end
								task.wait(0.15)
								continue
							end
						end
						break
					end
				end)
			end
			local tbl28 = {
				hiddenPart = nil,
				targetAttach = nil,
				alignOrient = nil,
				charAttach = nil,
				charAttachOwned = false,
				originalAutoRotate = true,
			}
			local function fn54()
				if tbl28.hiddenPart then
					pcall(function()
						tbl28.hiddenPart:Destroy()
					end)
				end
				if tbl28.charAttachOwned and tbl28.charAttach and tbl28.charAttach.Parent then
					pcall(function()
						tbl28.charAttach:Destroy()
					end)
				end
				local v96 = fn36()
				if v96 and tbl28.originalAutoRotate ~= nil then
					pcall(function()
						v96.AutoRotate = tbl28.originalAutoRotate
					end)
				end
				tbl28.originalAutoRotate = nil
				tbl28.alignOrient = nil
				tbl28.targetAttach = nil
				tbl28.hiddenPart = nil
				tbl28.charAttach = nil
				tbl28.charAttachOwned = false
			end
			local function fn55()
				local v96 = fn35()
				local v97 = fn36()
				if not v96 or not v97 then
					return
				end
				fn54()
				local part = Instance.new("Part")
				part.Name = "TerrainHelper"
				part.Anchored = true
				part.CanCollide = false
				part.CanQuery = false
				part.CanTouch = false
				part.Transparency = 1
				part.Size = Vector3.new(0.1, 0.1, 1)
				part.CFrame = CFrame.new(0, -10, 0)
				part.Parent = workspace:FindFirstChild("Terrain") or workspace
				local attachment = Instance.new("Attachment")
				attachment.Name = "RootAttachment"
				attachment.Parent = part
				local rootRigAttachment = v96:FindFirstChild("RootRigAttachment")
				local charAttachOwned = false
				if not rootRigAttachment then
					rootRigAttachment = Instance.new("Attachment")
					rootRigAttachment.Name = "RootRigAttachment"
					rootRigAttachment.Parent = v96
					charAttachOwned = true
				end
				local alignOrientation = Instance.new("AlignOrientation")
				alignOrientation.Name = "PhysicsConstraint"
				alignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
				alignOrientation.Attachment0 = rootRigAttachment
				alignOrientation.CFrame = CFrame.lookAt(v96.Position, v96.Position + Vector3.new(-1, 0, 0))
				alignOrientation.MaxTorque = math.huge
				alignOrientation.MaxAngularVelocity = 90
				alignOrientation.Responsiveness = 10
				alignOrientation.RigidityEnabled = false
				alignOrientation.PrimaryAxisOnly = false
				alignOrientation.Parent = part
				tbl28.hiddenPart = part
				tbl28.targetAttach = attachment
				tbl28.charAttach = rootRigAttachment
				tbl28.charAttachOwned = charAttachOwned
				tbl28.alignOrient = alignOrientation
				tbl28.originalAutoRotate = v97.AutoRotate
				v97.AutoRotate = false
			end
			local function fn56(arg)
				local alignOrient = tbl28.alignOrient
				if alignOrient and alignOrient.Parent and arg then
					alignOrient.CFrame = CFrame.lookAt(arg.Position, arg.Position + Vector3.new(-1, 0, 0))
				end
			end
			local function fn57()
				fn53()
				if not pcall(fn55) then
					pcall(fn54)
					fn52()
					return false
				end
				return true
			end
			local function fn58()
				fn52()
				fn54()
			end
			fn33(v94.CharacterRemoving, function()
				if autoPath.L then
					pcall(function()
						autoPath.stopL()
					end)
				end
				if autoPath.R then
					pcall(function()
						autoPath.stopR()
					end)
				end
				pcall(fn58)
			end)
			fn33(v94.CharacterAdded, function()
				fn46()
				if not (autoPath.L or autoPath.R) then
					pcall(fn58)
				end
			end)
			local v96 = nil
			local v97 = nil
			local n33 = 1
			local n34 = 1
			autoPath.stopL = function()
				local wasRunning = autoPath.L == true
				if v96 then
					v96:Disconnect()
					v96 = nil
				end
				n33 = 1
				autoPath.L = false
				fn49(fn35(), fn36())
				fn44()
				fn46()
				if not autoPath.R then
					fn58()
					if wasRunning and _G._StrikeUnsuppressBodyLock then
						pcall(_G._StrikeUnsuppressBodyLock, true, "autoPath")
					end
				end
				if autoPath.lRef and autoPath.lRef.SetVisual then
					autoPath.lRef.SetVisual(false)
				end
			end
			autoPath.stopR = function()
				local wasRunning = autoPath.R == true
				if v97 then
					v97:Disconnect()
					v97 = nil
				end
				n34 = 1
				autoPath.R = false
				fn49(fn35(), fn36())
				fn44()
				fn46()
				if not autoPath.L then
					fn58()
					if wasRunning and _G._StrikeUnsuppressBodyLock then
						pcall(_G._StrikeUnsuppressBodyLock, true, "autoPath")
					end
				end
				if autoPath.rRef and autoPath.rRef.SetVisual then
					autoPath.rRef.SetVisual(false)
				end
			end
			autoPath.startL = function()
				if _G._StrikeSuppressBodyLock then
					pcall(_G._StrikeSuppressBodyLock, "autoPath")
				end
				if v96 then
					v96:Disconnect()
					v96 = nil
				end
				n33 = 1
				autoPath.L = true
				fn58()
				fn46()
				if autoPath.lRef and autoPath.lRef.SetVisual then
					autoPath.lRef.SetVisual(true)
				end
				local normalRoute = { vector, vector2 }
				v96 = RunService.Heartbeat:Connect(function()
					if not autoPath.L then
						return
					end
					local root = fn35()
					local hum = fn36()
					if not root or not hum or hum.Health <= 0 then
						return
					end
					local target = normalRoute[n33]
					if not target then
						autoPath.stopL()
						return
					end
					local flatTarget = Vector3.new(target.X, root.Position.Y, target.Z)
					if (flatTarget - root.Position).Magnitude < 1 then
						if n33 == 1 then
							n33 = 2
							target = normalRoute[2]
						else
							autoPath.stopL()
							local facePos = Vector3.new(normalFaceL.X, root.Position.Y, normalFaceL.Z)
							if (facePos - root.Position).Magnitude > 0.01 then
								root.CFrame = CFrame.new(root.Position, facePos)
							end
							return
						end
					end
					local direction = fn37(root, target)
					if direction.Magnitude <= 0.01 then
						return
					end
					local carrying = false
					if _G._CandyIsCarrying then
						local ok, result = pcall(_G._CandyIsCarrying, v94.Character)
						carrying = ok and result == true
					end
					local speed = carrying and fn41() or fn39()
					local mv = direction.Unit
					_G._RaVeLiveSpeed = { v = speed, t = os.clock() }
					hum:Move(mv, false)
					root.AssemblyLinearVelocity = Vector3.new(mv.X * speed, root.AssemblyLinearVelocity.Y, mv.Z * speed)
				end)
			end
			autoPath.startR = function()
				if _G._StrikeSuppressBodyLock then
					pcall(_G._StrikeSuppressBodyLock, "autoPath")
				end
				if v97 then
					v97:Disconnect()
					v97 = nil
				end
				n34 = 1
				autoPath.R = true
				fn58()
				fn46()
				if autoPath.rRef and autoPath.rRef.SetVisual then
					autoPath.rRef.SetVisual(true)
				end
				local normalRoute = { vector3, vector4 }
				v97 = RunService.Heartbeat:Connect(function()
					if not autoPath.R then
						return
					end
					local root = fn35()
					local hum = fn36()
					if not root or not hum or hum.Health <= 0 then
						return
					end
					local target = normalRoute[n34]
					if not target then
						autoPath.stopR()
						return
					end
					local flatTarget = Vector3.new(target.X, root.Position.Y, target.Z)
					if (flatTarget - root.Position).Magnitude < 1 then
						if n34 == 1 then
							n34 = 2
							target = normalRoute[2]
						else
							autoPath.stopR()
							local facePos = Vector3.new(normalFaceR.X, root.Position.Y, normalFaceR.Z)
							if (facePos - root.Position).Magnitude > 0.01 then
								root.CFrame = CFrame.new(root.Position, facePos)
							end
							return
						end
					end
					local direction = fn37(root, target)
					if direction.Magnitude <= 0.01 then
						return
					end
					local carrying = false
					if _G._CandyIsCarrying then
						local ok, result = pcall(_G._CandyIsCarrying, v94.Character)
						carrying = ok and result == true
					end
					local speed = carrying and fn41() or fn40()
					local mv = direction.Unit
					_G._RaVeLiveSpeed = { v = speed, t = os.clock() }
					hum:Move(mv, false)
					root.AssemblyLinearVelocity = Vector3.new(mv.X * speed, root.AssemblyLinearVelocity.Y, mv.Z * speed)
				end)
			end
			local function adaptSetAutoLeft(arg)
				if arg then
					if autoPath.R then
						autoPath.stopR()
					end
					autoPath.startL()
				else
					autoPath.stopL()
				end
				if _G._StrikeSetMobileBtnState then
					pcall(_G._StrikeSetMobileBtnState, "autoLeft", autoPath.L == true)
					pcall(_G._StrikeSetMobileBtnState, "autoRight", autoPath.R == true)
				end
			end
			local function adaptSetAutoRight(arg)
				if arg then
					if autoPath.L then
						autoPath.stopL()
					end
					autoPath.startR()
				else
					autoPath.stopR()
				end
				if _G._StrikeSetMobileBtnState then
					pcall(_G._StrikeSetMobileBtnState, "autoLeft", autoPath.L == true)
					pcall(_G._StrikeSetMobileBtnState, "autoRight", autoPath.R == true)
				end
			end
			_G._StrikeStartFullAutoLeft = function()
				adaptSetAutoLeft(true)
			end
			_G._StrikeStopFullAutoLeft = function()
				adaptSetAutoLeft(false)
			end
			_G._StrikeStartFullAutoRight = function()
				adaptSetAutoRight(true)
			end
			_G._StrikeStopFullAutoRight = function()
				adaptSetAutoRight(false)
			end
			_G._StrikeToggleAutoLeft = function()
				adaptSetAutoLeft(not autoPath.L)
			end
			_G._StrikeToggleAutoRight = function()
				adaptSetAutoRight(not autoPath.R)
			end
			_G._AdaptSetAutoLeft = adaptSetAutoLeft
			_G._AdaptSetAutoRight = adaptSetAutoRight
			_G._StrikeOnPathModeChanged = function()
				adaptSetAutoLeft(false)
				adaptSetAutoRight(false)
				fn34()
			end
			fn33(v95.InputBegan, function(arg, arg2)
				if arg2 then
					return
				end
				if not strikeIsBindableInput(arg) then
					return
				end
				local keyCode = arg.KeyCode
				if tbl17.AutoLeft and tbl17.AutoLeft ~= Enum.KeyCode.Unknown and keyCode == tbl17.AutoLeft then
					adaptSetAutoLeft(not autoPath.L)
				elseif tbl17.AutoRight and tbl17.AutoRight ~= Enum.KeyCode.Unknown and keyCode == tbl17.AutoRight then
					adaptSetAutoRight(not autoPath.R)
				end
			end)
			_G._StrikeAutoPathActive = function()
				return autoPath.L == true or autoPath.R == true
			end
			_G._StrikeAutoPathRuntime = { Destroy = function()
				pcall(autoPath.stopL)
				pcall(autoPath.stopR)
				pcall(fn58)
				fn46()
				for _, v98 in ipairs(tbl24) do
					pcall(function()
						v98:Disconnect()
					end)
				end
				tbl24 = {}
				_G._StrikeAutoPathRuntime = nil
			end }
		end
		strikeRunModule("module@20225", fn32)
	end
	do
		local function fn32()
			local v94 = localPlayer
			if _G._StrikeRagdollCDRuntime and _G._StrikeRagdollCDRuntime.Destroy then
				pcall(_G._StrikeRagdollCDRuntime.Destroy)
			end
			local tbl24 = {}
			local function fn33(arg, arg2)
				local connection = arg:Connect(arg2)
				tbl24[#tbl24 + 1] = connection
				return connection
			end
			local n32 = 2.6
			local v95 = nil
			local function fn34()
				return _G._StrikeAccent or _G._AdaptESPColor or Color3.fromRGB(135, 166, 255)
			end
			local function fn35(arg)
				if not arg then
					return
				end
				local head = arg:FindFirstChild("Head") or arg:WaitForChild("Head", 5)
				if not head then
					return
				end
				local raVeRagdollBB = head:FindFirstChild("RaVeRagdollBB")
				if raVeRagdollBB then
					raVeRagdollBB:Destroy()
				end
				local billboardGui = Instance.new("BillboardGui", head)
				billboardGui.Name = "RaVeRagdollBB"
				billboardGui.Size = UDim2.new(0, 120, 0, 44)
				billboardGui.StudsOffset = Vector3.new(0, 4.4, 0)
				billboardGui.AlwaysOnTop = true
				billboardGui.ResetOnSpawn = false
				billboardGui.LightInfluence = 0
				local textLabel = Instance.new("TextLabel", billboardGui)
				textLabel.Size = UDim2.new(1, 0, 1, 0)
				textLabel.BackgroundTransparency = 1
				textLabel.Text = ""
				textLabel.Font = Enum.Font.GothamBlack
				textLabel.TextScaled = true
				textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
				textLabel.TextStrokeTransparency = 0
				textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
				local uiGradient = Instance.new("UIGradient", textLabel)
				uiGradient.Name = "CDTint"
				uiGradient.Color = ColorSequence.new(fn34())
				v95 = textLabel
			end
			if v94.Character then
				fn35(v94.Character)
			end
			fn33(v94.CharacterAdded, function(arg)
				task.wait(0.3)
				pcall(function()
					fn35(arg)
				end)
			end)
			_G._StrikeRefreshRagdollCDColor = function()
				if v95 and v95.Parent then
					local cdTint = v95:FindFirstChild("CDTint")
					if cdTint then
						cdTint.Color = ColorSequence.new(fn34())
					end
				end
			end
			local function fn36(arg)
				if not arg then
					return false
				end
				for _, descendant in ipairs(arg:GetDescendants()) do
					if descendant:IsA("BasePart") and descendant.Anchored and (descendant.Name == "HumanoidRootPart" or descendant.Transparency == 1) then
						return true
					end
				end
				return false
			end
			local function fn37(arg)
				if not arg then
					return false
				end
				local state = arg:GetState()
				return arg.PlatformStand or state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown
			end
			local function fn38(arg, arg2)
				if fn37(arg2) then
					return true
				end
				for _, v96 in ipairs({ arg, arg2 }) do
					for _, v97 in ipairs({ "Ragdoll", "Ragdolled", "IsRagdolled", "Stun", "Stunned" }) do
						local attribute = v96:GetAttribute(v97)
						if attribute == true or type(attribute) == "number" and attribute > 0 then
							return true
						end
						local v98 = v96:FindFirstChild(v97, true)
						if v98 and v98:IsA("BoolValue") and v98.Value then
							return true
						end
						local isNumberValue
						if v98 then
							isNumberValue = v98:IsA("NumberValue") or v98:IsA("IntValue")
						else
							isNumberValue = v98
						end
						isNumberValue = isNumberValue and v98.Value > 0
						if isNumberValue then
							return true
						end
					end
				end
				local attribute = v94:GetAttribute("RagdollEndTime")
				if attribute and attribute - workspace:GetServerTimeNow() > 0 then
					return true
				end
				return false
			end
			local ragdollStartedAt = nil
			local ragdollConnection = fn33(RunService.Heartbeat, function()
			    if not v95 or not v95.Parent then
			        return
			    end
    if _G._StrikeRagdollCountdown ~= true then
        v95.Text = ""
        ragdollStartedAt = nil
        return
    end
			    local character = v94.Character
			    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			    if not character or not humanoid then
			        v95.Text = ""
			        ragdollStartedAt = nil
			        return
			    end
			    local ragdolled = fn36(character) or fn38(character, humanoid)
			    if ragdolled then
			        ragdollStartedAt = ragdollStartedAt or tick()
			        local endTime = v94:GetAttribute("RagdollEndTime")
			        local remaining
			        if type(endTime) == "number" then
			            remaining = math.max(0, endTime - workspace:GetServerTimeNow())
			        else
			            remaining = math.max(0, n32 - (tick() - ragdollStartedAt))
			        end
			        v95.Text = string.format("%.1fs", remaining)
			    else
			        ragdollStartedAt = nil
			        v95.Text = ""
			    end
			end)
			_G._StrikeRagdollCDRuntime = { Destroy = function()
			    for _, connection in ipairs(tbl24) do
			        pcall(function()
			            connection:Disconnect()
			        end)
			    end
			    tbl24 = {}
			    if v95 and v95.Parent then
			        pcall(function()
			            v95.Parent:Destroy()
			        end)
			    end
			    _G._StrikeRagdollCDRuntime = nil
			end }
		end
		strikeRunModule("module@20420", fn32)
	end
end
do
	do
		local function fn32()
			local SoundService = game:GetService("SoundService")
			local TweenService2 = game:GetService("TweenService")
			_G._StrikeIntroSongOrder = {
				"None",
				"Song 1",
				"Song 2",
				"Song 3",
				"Song 4",
				"Song 5",
				"Song 6",
				"Song 7",
				"Song 8",
				"Song 9",
				"Song 10",
				"Song 11",
				"Song 12",
			}
			_G._StrikeIntroSongs = {
				["Song 1"] = { url = "https://files.catbox.moe/a76lre.mp3", file = "StrikeIntroSong_a76lre.mp3", startTime = 12.5 },
				["Song 2"] = { url = "https://files.catbox.moe/pza10u.mp3", file = "StrikeIntroSong_pza10u.mp3" },
				["Song 3"] = { url = "https://files.catbox.moe/rcgr9f.mp3", file = "StrikeIntroSong_rcgr9f.mp3" },
				["Song 4"] = { url = "https://files.catbox.moe/2obj4i.mp3", file = "StrikeIntroSong_2obj4i.mp3" },
				["Song 5"] = { url = "https://files.catbox.moe/dqcahr.mp3", file = "StrikeIntroSong_dqcahr.mp3" },
				["Song 6"] = { url = "https://files.catbox.moe/18dpz9.mp3", file = "StrikeIntroSong_18dpz9.mp3" },
				["Song 7"] = { url = "https://files.catbox.moe/ul7tt5.mp3", file = "StrikeIntroSong_ul7tt5.mp3" },
				["Song 8"] = { url = "https://files.catbox.moe/fhwgff.mp3", file = "StrikeIntroSong_fhwgff.mp3" },
				["Song 9"] = { url = "https://files.catbox.moe/kq5dc7.mp3", file = "StrikeIntroSong_kq5dc7.mp3" },
				["Song 10"] = { url = "https://files.catbox.moe/9tcnu0.mp3", file = "StrikeIntroSong_9tcnu0.mp3" },
				["Song 11"] = { url = "https://files.catbox.moe/fri8xn.mp3", file = "StrikeIntroSong_fri8xn.mp3" },
				["Song 12"] = { url = "https://files.catbox.moe/jrppsj.mp3", file = "StrikeIntroSong_jrppsj.mp3" },
			}
			if type(_G._StrikeNormalizeIntroSong) ~= "function" then
				_G._StrikeNormalizeIntroSong = function(val)
					if type(val) ~= "string" then
						if type(val) == "number" then
							val = "Song " .. tostring(math.floor(val))
						else
							return nil
						end
					end
					local trimmed = val:match("^%s*(.-)%s*$") or ""
					local lower = trimmed:lower()
					if lower == "" then
						return nil
					end
					if lower == "off" or lower == "none" then
						return "None"
					end
					local introNum = lower:match("^intro%s*(%d+)$")
					if introNum and tonumber(introNum) == 1 then
						return "Song 1"
					end
					if lower == "viper" then
						return "Song 1"
					end
					local num = lower:match("^song%s*(%d+)$") or lower:match("^(%d+)$")
					if num then
						local idx = tonumber(num)
						if idx and idx >= 1 and idx <= 12 then
							return "Song " .. tostring(idx)
						end
					end
					return nil
				end
			end
			do
				local normInit = _G._StrikeNormalizeIntroSong(_G._StrikeIntroSong)
				if normInit and (_G._StrikeIntroSongs[normInit] or normInit == "None") then
					_G._StrikeIntroSong = normInit
				else
					_G._StrikeIntroSong = "Song 1"
				end
			end
			_G._StrikeIntroSongCache = {}
			_G._StrikeIntroSongToken = _G._StrikeIntroSongToken or 0
			local activeIntroSounds = {}
			local activeIntroTweens = {}
			local function cleanupIntroSoundInstance(snd)
				if not snd then
					return
				end
				local tw = activeIntroTweens[snd]
				if tw then
					activeIntroTweens[snd] = nil
					pcall(function()
						tw:Cancel()
					end)
				end
				activeIntroSounds[snd] = nil
				pcall(function()
					snd:Stop()
				end)
				pcall(function()
					snd:Destroy()
				end)
			end
			_G._StrikeStopIntroSong = function()
				_G._StrikeIntroSongToken = (_G._StrikeIntroSongToken or 0) + 1
				local strikeIntroSound = _G._StrikeIntroSound
				_G._StrikeIntroSound = nil
				cleanupIntroSoundInstance(strikeIntroSound)
				local snapshot = {}
				for snd in pairs(activeIntroSounds) do
					snapshot[#snapshot + 1] = snd
				end
				for _, snd in ipairs(snapshot) do
					cleanupIntroSoundInstance(snd)
				end
				pcall(function()
					for _, ch in ipairs(SoundService:GetChildren()) do
						if ch:IsA("Sound") and (
							ch.Name == "StrikeIntroMusic"
							or ch.Name == "StrikeIntroPreview"
							or ch:GetAttribute("StrikeIntroAudio") == true
						) then
							cleanupIntroSoundInstance(ch)
						end
					end
				end)
			end
			_G._StrikeFadeIntroSong = function(arg)
				local n32 = tonumber(arg) or 0.42
				local strikeIntroSound = _G._StrikeIntroSound
				_G._StrikeIntroSongToken = (_G._StrikeIntroSongToken or 0) + 1
				_G._StrikeIntroSound = nil
				if not strikeIntroSound or not strikeIntroSound.Parent then
					cleanupIntroSoundInstance(strikeIntroSound)
					return
				end
				activeIntroSounds[strikeIntroSound] = true
				local okTw, fadeTw = pcall(function()
					local tw = TweenService2:Create(strikeIntroSound, TweenInfo.new(n32, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Volume = 0 })
					tw:Play()
					return tw
				end)
				if okTw and fadeTw then
					activeIntroTweens[strikeIntroSound] = fadeTw
				end
				task.delay(n32 + 0.05, function()
					cleanupIntroSoundInstance(strikeIntroSound)
				end)
			end
			local introRequestAsync = request or http_request or syn_request or (syn and syn.request) or (http and http.request) or (fluxus and fluxus.request) or (getgenv and getgenv().request) or (http and http.request_async)
			local function isValidIntroAudioBytes(bin)
				if type(bin) ~= "string" or #bin < 1024 then
					return false
				end
				local head = bin:sub(1, 32):gsub("^%s+", ""):lower()
				if head:sub(1, 1) == "<" or head:find("<!doctype", 1, true) or head:find("<html", 1, true) then
					return false
				end
				return true
			end
			local function fetchIntroSongBytes(url)
				local ok, result = pcall(function()
					return game:HttpGet(url)
				end)
				if ok and isValidIntroAudioBytes(result) then
					return result
				end
				if type(introRequestAsync) == "function" then
					local okReq, res = pcall(function()
						return introRequestAsync({ Url = url, Method = "GET" })
					end)
					local body = okReq and type(res) == "table" and (res.Body or res.body) or nil
					if isValidIntroAudioBytes(body) then
						return body
					end
				end
				return nil
			end
			_G._StrikeGetIntroSongAsset = function(arg)
				local normKey = _G._StrikeNormalizeIntroSong(arg) or arg
				local v94 = _G._StrikeIntroSongs[normKey]
				if not v94 then
					return nil
				end
				if _G._StrikeIntroSongCache[normKey] then
					return _G._StrikeIntroSongCache[normKey]
				end
				local v95 = getcustomasset or getsynasset
				if type(v95) ~= "function" or type(writefile) ~= "function" then
					return nil
				end
				local hasCachedFile = false
				pcall(function()
					hasCachedFile = type(isfile) == "function" and isfile(v94.file) and true or false
				end)
				if hasCachedFile and type(readfile) == "function" then
					local okRead, existingBytes = pcall(readfile, v94.file)
					if not okRead or not isValidIntroAudioBytes(existingBytes) then
						hasCachedFile = false
						if type(delfile) == "function" then
							pcall(delfile, v94.file)
						end
					end
				end
				if not hasCachedFile then
					local result = fetchIntroSongBytes(v94.url)
					if not result then
						return nil
					end
					if not pcall(writefile, v94.file, result) then
						return nil
					end
				end
				local ok, asset = pcall(v95, v94.file)
				if (not ok or not asset) and hasCachedFile then
					if type(delfile) == "function" then
						pcall(delfile, v94.file)
					end
					local freshBytes = fetchIntroSongBytes(v94.url)
					if freshBytes and pcall(writefile, v94.file, freshBytes) then
						ok, asset = pcall(v95, v94.file)
					end
				end
				if not ok or not asset then
					return nil
				end
				_G._StrikeIntroSongCache[normKey] = asset
				return asset
			end
			_G._StrikePlayIntroSong = function(strikeIntroSong, arg, onReady)
				_G._StrikeStopIntroSong()
				local readyFired = false
				local function signalReady(okPlay)
					if readyFired then
						return
					end
					readyFired = true
					if type(onReady) == "function" then
						pcall(onReady, okPlay == true)
					end
				end
				if strikeIntroSong == nil then
					strikeIntroSong = _G._StrikeIntroSong
				end
				local normSong = (_G._StrikeNormalizeIntroSong and _G._StrikeNormalizeIntroSong(strikeIntroSong)) or strikeIntroSong
				if normSong == "None" then
					_G._StrikeIntroSong = "None"
					signalReady(false)
					return
				end
				if not _G._StrikeIntroSongs[normSong] then
					normSong = "Song 1"
				end
				_G._StrikeIntroSong = normSong
				pcall(function()
					for _, ch in ipairs(SoundService:GetChildren()) do
						if ch:IsA("Sound") and ch.Name == "StrikeCompactMusicSound" and ch.IsPlaying then
							ch:Pause()
						end
					end
				end)
				local strikeIntroSongToken = _G._StrikeIntroSongToken
				task.spawn(function()
					local songCfg = _G._StrikeIntroSongs[normSong]
					local v94 = _G._StrikeGetIntroSongAsset(normSong)
					if strikeIntroSongToken ~= _G._StrikeIntroSongToken or not v94 then
						signalReady(false)
						return
					end
					local sound = Instance.new("Sound")
					sound.Name = arg and "StrikeIntroPreview" or "StrikeIntroMusic"
					sound:SetAttribute("StrikeIntroAudio", true)
					sound.SoundId = v94
					sound.Volume = 0.65
					sound.Looped = false
					sound.Parent = SoundService
					activeIntroSounds[sound] = true
					_G._StrikeIntroSound = sound
					sound.Ended:Connect(function()
						if _G._StrikeIntroSound == sound then
							_G._StrikeIntroSound = nil
						end
						cleanupIntroSoundInstance(sound)
					end)
					local startPos = songCfg and tonumber(songCfg.startTime)
					if startPos and startPos > 0 then
						local t0 = os.clock()
						while not sound.IsLoaded and (os.clock() - t0 < 2.2) do
							if strikeIntroSongToken ~= _G._StrikeIntroSongToken or _G._StrikeIntroSound ~= sound or not sound.Parent then
								cleanupIntroSoundInstance(sound)
								signalReady(false)
								return
							end
							task.wait(0.03)
						end
						if strikeIntroSongToken ~= _G._StrikeIntroSongToken or _G._StrikeIntroSound ~= sound or not sound.Parent then
							cleanupIntroSoundInstance(sound)
							signalReady(false)
							return
						end
						pcall(function()
							if sound.TimeLength == 0 or startPos < sound.TimeLength then
								sound.TimePosition = startPos
							end
						end)
						sound.Loaded:Once(function()
							if strikeIntroSongToken == _G._StrikeIntroSongToken and _G._StrikeIntroSound == sound and sound.Parent then
								pcall(function()
									if (sound.TimeLength == 0 or startPos < sound.TimeLength) and sound.TimePosition < startPos - 1 then
										sound.TimePosition = startPos
									end
								end)
							end
						end)
					end
					if strikeIntroSongToken ~= _G._StrikeIntroSongToken or _G._StrikeIntroSound ~= sound or not sound.Parent then
						cleanupIntroSoundInstance(sound)
						signalReady(false)
						return
					end
					pcall(function()
						sound:Play()
					end)
					if startPos and startPos > 0 then
						task.wait(0.06)
						if strikeIntroSongToken ~= _G._StrikeIntroSongToken or _G._StrikeIntroSound ~= sound or not sound.Parent then
							cleanupIntroSoundInstance(sound)
							signalReady(false)
							return
						end
						pcall(function()
							if (sound.TimeLength == 0 or startPos < sound.TimeLength) and sound.TimePosition < startPos - 1 then
								sound.TimePosition = startPos
							end
							if not sound.IsPlaying then
								sound:Play()
							end
						end)
					end
					signalReady(true)
					task.delay(arg and 9 or 14, function()
						if strikeIntroSongToken == _G._StrikeIntroSongToken and _G._StrikeIntroSound == sound then
							_G._StrikeFadeIntroSong(1)
						end
					end)
				end)
			end
		end
		strikeRunModule("module@20608", fn32)
	end
	do
		local function fn32()
			local function safeDisconnect(conn)
				if conn then
					pcall(function() conn:Disconnect() end)
				end
			end
			local function getThemeColor()
				return _G._StrikeAccent or Color3.fromRGB(228, 231, 239)
			end
			local function createStrikeSpatialMusicPlayer(onVisChange)
			    local _env = (type(getgenv) == "function" and getgenv()) or _G
			    _env.StrikeMusic = true
			    pcall(function() math.randomseed(os.time() + math.floor((os.clock() % 1) * 10000)) end)
			    local fn = cloneref or function(arg) return arg end
			    local HttpService = fn(game:GetService("HttpService"))
			    local LocalCoreGui = fn(game:GetService("CoreGui"))
			    local LocalPlayers = fn(game:GetService("Players"))
			    local LocalSoundService = fn(game:GetService("SoundService"))
			    local LocalWorkspace = fn(game:GetService("Workspace"))
			    local LocalUIS = fn(game:GetService("UserInputService"))
			    local LocalPlayer = LocalPlayers.LocalPlayer
			    local cam = LocalWorkspace.CurrentCamera
			    local requestAsync = request or http_request or syn_request or (syn and syn.request) or (http and http.request) or (fluxus and fluxus.request) or (getgenv and getgenv().request) or (http and http.request_async)
			    local hasFileAPIs = true
			    for _, fname in ipairs({ "writefile", "readfile", "isfile", "delfile", "listfiles", "makefolder", "isfolder", "getcustomasset" }) do
			        if type(_G[fname] or _env[fname]) ~= "function" then
			            hasFileAPIs = false
			            break
			        end
			    end
			    if hasFileAPIs then
			        for _, dir in ipairs({
			            "StrikeMusic",
			            "StrikeMusic/Musics",
			            "StrikeMusic/Local Audios",
			            "StrikeMusic/Internal",
			            "StrikeMusic/Internal/Cache",
			        }) do
			            pcall(function()
			                if not isfolder(dir) then makefolder(dir) end
			            end)
			        end
			        pcall(function()
			            if not isfile("StrikeMusic/Internal/Data.json") then
			                writefile("StrikeMusic/Internal/Data.json", '[{"Favorites":[]}]')
			            end
			        end)
			    end
			    local currentTheme = (type(getThemeColor) == "function" and getThemeColor()) or Color3.fromRGB(228, 231, 239)
			    local WHITE_COL = Color3.new(1, 1, 1)
			    local function Corner(parent, radius)
			        local c = parent:FindFirstChildOfClass("UICorner") or Instance.new("UICorner")
			        c.CornerRadius = UDim.new(0, radius)
			        c.Parent = parent
			        return c
			    end
			    local function Stroke(parent, color, thickness, transparency)
			        local s = parent:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke")
			        s.Color = color
			        s.Thickness = thickness or 1
			        s.Transparency = transparency ~= nil and transparency or 0.35
			        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			        s.Parent = parent
			        return s
			    end
			    local function applyGrad(obj, c0, c1, cMid, midPos, rot)
			        local g = obj:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient")
			        g.Rotation = rot ~= nil and rot or 90
			        if cMid then
			            g.Color = ColorSequence.new({
			                ColorSequenceKeypoint.new(0, c0),
			                ColorSequenceKeypoint.new(midPos or 0.35, cMid),
			                ColorSequenceKeypoint.new(1, c1),
			            })
			        else
			            g.Color = ColorSequence.new({
			                ColorSequenceKeypoint.new(0, c0),
			                ColorSequenceKeypoint.new(1, c1),
			            })
			        end
			        g.Parent = obj
			        return g
			    end
			    local function applyActivePillGrad(obj, col)
			        local accent = (col or currentTheme):Lerp(WHITE_COL, 0.12)
			        return applyGrad(obj, WHITE_COL, accent, nil, nil, 90)
			    end
			    local function setBtnLabel(btn, txt, col, font, sz)
			        if btn:IsA("TextButton") then btn.Text = "" end
			        local l = btn:FindFirstChild("BtnLabel")
			        if not l then
			            l = Instance.new("TextLabel", btn)
			            l.Name = "BtnLabel"
			            l.Size = UDim2.fromScale(1, 1)
			            l.BackgroundTransparency = 1
			            l.ZIndex = (btn.ZIndex or 1) + 1
			        end
			        l.Text = txt
			        l.TextColor3 = col or Color3.fromRGB(245, 248, 255)
			        l.Font = font or Enum.Font.GothamBold
			        l.TextSize = sz or 12
			        l.Visible = true
			        return l
			    end
			    local cachedAssets = {}
			    local function cacheIcon(url, cacheName, imgLbl, hideLbl, onReady)
			        if cachedAssets[cacheName] then
			            if imgLbl and imgLbl.Parent then
			                imgLbl.Image = cachedAssets[cacheName]
			                imgLbl.Visible = true
			                if hideLbl then
			                    if hideLbl:IsA("TextButton") then hideLbl.Text = "" elseif hideLbl:IsA("TextLabel") then hideLbl.Visible = false end
			                end
			            end
			            if onReady then pcall(onReady, cachedAssets[cacheName]) end
			            return
			        end
			        if not hasFileAPIs then return end
			        task.spawn(function()
			            local p = "StrikeMusic/Internal/Cache/" .. cacheName
			            pcall(function()
			                if not isfile(p) then
			                    local okH, bin = pcall(function() return game:HttpGet(url) end)
			                    if (not okH or type(bin) ~= "string" or #bin < 80) and requestAsync then
			                        local okR, res = pcall(function() return requestAsync({ Url = url, Method = "GET" }) end)
			                        bin = okR and type(res) == "table" and (res.Body or res.body) or nil
			                    end
			                    if type(bin) == "string" and #bin >= 80 then
			                        local b1, b2, b3 = string.byte(bin, 1, 3)
			                        if b1 == 137 and b2 == 80 and b3 == 78 then writefile(p, bin) end
			                    end
			                end
			                if isfile(p) then
			                    local okA, asset = pcall(getcustomasset, p)
			                    if okA and type(asset) == "string" and asset ~= "" then
			                        cachedAssets[cacheName] = asset
			                        if imgLbl and imgLbl.Parent then
			                            imgLbl.Image = asset
			                            imgLbl.Visible = true
			                            if hideLbl then
			                                if hideLbl:IsA("TextButton") then hideLbl.Text = "" elseif hideLbl:IsA("TextLabel") then hideLbl.Visible = false end
			                            end
			                        end
			                        if onReady then pcall(onReady, asset) end
			                    end
			                end
			            end)
			        end)
			    end
			    local function setPlayPauseVisual(parentObj, isPlaying, color, iconPx, fallbackSize)
			        local szPx = iconPx or 15
			        local lbl = setBtnLabel(parentObj, "▶", color, Enum.Font.GothamBold, fallbackSize or 15)
			        lbl.Position = UDim2.new(0, 1, 0, 0)
			        local playImg = parentObj:FindFirstChild("PlayIcon")
			        if not playImg then
			            playImg = Instance.new("ImageLabel", parentObj)
			            playImg.Name = "PlayIcon"
			            playImg.AnchorPoint = Vector2.new(0.5, 0.5)
			            playImg.Position = UDim2.new(0.5, 1, 0.5, 0)
			            playImg.Size = UDim2.new(0, szPx, 0, szPx)
			            playImg.BackgroundTransparency = 1
			            playImg.ScaleType = Enum.ScaleType.Fit
			            playImg.ZIndex = (parentObj.ZIndex or 1) + 2
			            playImg.Visible = false
			        end
			        playImg.Size = UDim2.new(0, szPx, 0, szPx)
			        playImg.ImageColor3 = color
			        local pBars = parentObj:FindFirstChild("PauseBars")
			        if not pBars then
			            pBars = Instance.new("Frame", parentObj)
			            pBars.Name = "PauseBars"
			            pBars.AnchorPoint = Vector2.new(0.5, 0.5)
			            pBars.Position = UDim2.fromScale(0.5, 0.5)
			            pBars.Size = UDim2.new(0, math.floor(szPx * 0.8), 0, math.floor(szPx * 0.88))
			            pBars.BackgroundTransparency = 1
			            pBars.ZIndex = (parentObj.ZIndex or 1) + 2
			            local b1 = Instance.new("Frame", pBars)
			            b1.Name = "B1"
			            b1.Position = UDim2.new(0, 1, 0, 0)
			            b1.Size = UDim2.new(0, 4, 1, 0)
			            b1.BorderSizePixel = 0
			            Corner(b1, 1)
			            local b2 = Instance.new("Frame", pBars)
			            b2.Name = "B2"
			            b2.Position = UDim2.new(1, -5, 0, 0)
			            b2.Size = UDim2.new(0, 4, 1, 0)
			            b2.BorderSizePixel = 0
			            Corner(b2, 1)
			        end
			        local b1 = pBars:FindFirstChild("B1")
			        local b2 = pBars:FindFirstChild("B2")
			        if b1 then b1.BackgroundColor3 = color end
			        if b2 then b2.BackgroundColor3 = color end
			        if isPlaying then
			            pBars.Visible = true
			            playImg.Visible = false
			            lbl.Visible = false
			        else
			            pBars.Visible = false
			            if cachedAssets["ico_play_compact.png"] then
			                playImg.Image = cachedAssets["ico_play_compact.png"]
			                playImg.Visible = true
			                lbl.Visible = false
			            else
			                playImg.Visible = false
			                lbl.Visible = true
			                cacheIcon("https://img.icons8.com/ios-filled/64/ffffff/play--v1.png", "ico_play_compact.png", playImg, lbl, function()
			                    if pBars and pBars.Parent and not pBars.Visible then
			                        playImg.Visible = true
			                        lbl.Visible = false
			                    end
			                end)
			            end
			        end
			    end
			    local function applyShimmer(strokeObj, col)
			        local g = strokeObj:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient")
			        local c = col or currentTheme
			        local hi = c:Lerp(WHITE_COL, 0.85)
			        g.Color = ColorSequence.new({
			            ColorSequenceKeypoint.new(0, c),
			            ColorSequenceKeypoint.new(0.42, hi),
			            ColorSequenceKeypoint.new(0.5, WHITE_COL),
			            ColorSequenceKeypoint.new(0.58, hi),
			            ColorSequenceKeypoint.new(1, c),
			        })
			        g.Rotation = 35
			        g.Parent = strokeObj
			        if not strokeObj:GetAttribute("StrikeShimmerRun") then
			            strokeObj:SetAttribute("StrikeShimmerRun", true)
			            task.spawn(function()
			                local t = 0
			                while g and g.Parent do
			                    local host = strokeObj.Parent
			                    if host and host:IsA("GuiObject") and not host.Visible then
			                        task.wait(0.25)
			                    else
			                        t += 0.025
			                        g.Offset = Vector2.new(math.sin(t * 0.8) * 0.45, 0)
			                        task.wait(0.04)
			                    end
			                end
			            end)
			        end
			        return g
			    end
			    local function fmtSec(s)
			        s = math.max(0, math.floor(tonumber(s) or 0))
			        return string.format("%d:%02d", math.floor(s / 60), s % 60)
			    end
			    local function Draggable(obj)
			        local dragging, dragInput, dragKind, startPos, startObjPos = false, nil, nil, nil, nil
			        local function stopDrag()
			            dragging = false
			            dragInput = nil
			            dragKind = nil
			        end
			        obj.InputBegan:Connect(function(input)
			            if _G._StrikeUILocked or dragging then return end
			            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			                dragging = true
			                dragInput = input
			                dragKind = input.UserInputType
			                startPos = input.Position
			                startObjPos = obj.Position
			                local conn
			                conn = input.Changed:Connect(function()
			                    if input.UserInputState == Enum.UserInputState.End then
			                        stopDrag()
			                        if conn then conn:Disconnect() end
			                    end
			                end)
			            end
			        end)
			        local cChanged, cEnded
			        cChanged = LocalUIS.InputChanged:Connect(function(input)
			            if not obj or not obj.Parent then stopDrag(); safeDisconnect(cChanged); safeDisconnect(cEnded); return end
			            if _G._StrikeUILocked then stopDrag(); return end
			            if not dragging then return end
			            local isMatch = false
			            if dragKind == Enum.UserInputType.MouseButton1 then
			                isMatch = (input.UserInputType == Enum.UserInputType.MouseMovement)
			            elseif dragKind == Enum.UserInputType.Touch then
			                isMatch = (input == dragInput)
			            end
			            if not isMatch then return end
			            local delta = input.Position - startPos
			            local sg = obj:FindFirstAncestorWhichIsA("ScreenGui")
			            local vs = (sg and sg.AbsoluteSize.X > 0) and sg.AbsoluteSize or (cam and cam.ViewportSize) or Vector2.new(1280, 720)
			            local as = obj.AbsoluteSize
			            local ap = obj.AnchorPoint
			            local nx = math.clamp(
			                startObjPos.X.Offset + delta.X,
			                -startObjPos.X.Scale * vs.X + ap.X * as.X + 6,
			                (1 - startObjPos.X.Scale) * vs.X - (1 - ap.X) * as.X - 6
			            )
			            local ny = math.clamp(
			                startObjPos.Y.Offset + delta.Y,
			                -startObjPos.Y.Scale * vs.Y + ap.Y * as.Y + 6,
			                (1 - startObjPos.Y.Scale) * vs.Y - (1 - ap.Y) * as.Y - 6
			            )
			            obj.Position = UDim2.new(startObjPos.X.Scale, nx, startObjPos.Y.Scale, ny)
			        end)
			        cEnded = LocalUIS.InputEnded:Connect(function(input)
			            if not obj or not obj.Parent then stopDrag(); safeDisconnect(cChanged); safeDisconnect(cEnded); return end
			            if not dragging then return end
			            if (dragKind == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1)
			                or (dragKind == Enum.UserInputType.Touch and input == dragInput) then
			                stopDrag()
			            end
			        end)
			    end
			    local API_BASE = "https://ymp-api.ddns.net"
			    local META_FILE = "StrikeMusic/Internal/TrackMeta.json"
			    local TrackMetaCache = {}
			    local favoritesList = {}
			    if hasFileAPIs then
			        pcall(function()
			            local d = HttpService:JSONDecode(readfile("StrikeMusic/Internal/Data.json"))
			            if type(d) == "table" and d[1] and type(d[1].Favorites) == "table" then
			                favoritesList = d[1].Favorites
			            end
			        end)
			        pcall(function()
			            if isfile(META_FILE) then
			                local decoded = HttpService:JSONDecode(readfile(META_FILE))
			                if type(decoded) == "table" then TrackMetaCache = decoded end
			            end
			        end)
			    end
			    local function SaveFavorites()
			        if not hasFileAPIs then return end
			        local snap = {}
			        for i, v in ipairs(favoritesList) do snap[i] = v end
			        task.spawn(function()
			            pcall(function()
			                local d = { { Favorites = snap } }
			                if isfile("StrikeMusic/Internal/Data.json") then
			                    local ok, dec = pcall(function() return HttpService:JSONDecode(readfile("StrikeMusic/Internal/Data.json")) end)
			                    if ok and type(dec) == "table" and dec[1] then
			                        d = dec
			                        d[1].Favorites = snap
			                    end
			                end
			                writefile("StrikeMusic/Internal/Data.json", HttpService:JSONEncode(d))
			            end)
			        end)
			    end
			    local function SaveTrackMeta(id, name, author, dur, isRobloxId)
			        if not hasFileAPIs then return end
			        id = tostring(id or "")
			        if id == "" then return end
			        local ex = TrackMetaCache[id] or {}
			        if name and name ~= "" and name ~= id then ex.name = tostring(name) end
			        if author and author ~= "" then ex.author = tostring(author) end
			        if dur and dur ~= "" then ex.dur = tostring(dur) end
			        if isRobloxId ~= nil then ex.isRobloxId = isRobloxId == true end
			        TrackMetaCache[id] = ex
			        local encoded = HttpService:JSONEncode(TrackMetaCache)
			        task.spawn(function()
			            pcall(function() writefile(META_FILE, encoded) end)
			        end)
			    end
			    local function IsFavorite(id)
			        id = tostring(id or "")
			        for _, v in ipairs(favoritesList) do
			            if tostring(v) == id then return true end
			        end
			        return false
			    end
			    local function FindLocalMP3(id)
			        if not hasFileAPIs then return nil end
			        id = tostring(id or "")
			        if id == "" then return nil end
			        local p1 = "StrikeMusic/Musics/" .. id .. ".mp3"
			        if isfile(p1) then return p1 end
			        local p2 = "StrikeMusic/Local Audios/" .. id .. ".mp3"
			        if isfile(p2) then return p2 end
			        return nil
			    end
			    local savedItemsCache = nil
			    local savedItemsDirty = true
			    local function invalidateSavedCache()
			        savedItemsDirty = true
			        savedItemsCache = nil
			    end
			    local function BuildSavedItems()
			        local items = {}
			        local seen = {}
			        if not hasFileAPIs then return items end
			        for _, folder in ipairs({ "StrikeMusic/Musics", "StrikeMusic/Local Audios" }) do
			            pcall(function()
			                if not isfolder(folder) then return end
			                for _, fp in ipairs(listfiles(folder)) do
			                    local norm = tostring(fp):gsub("\\", "/")
			                    local base = norm:match("([^/]+)$") or norm
			                    local id = base:match("^(.+)%.mp3$")
			                    if id and id ~= "" and not seen[id] then
			                        seen[id] = true
			                        local meta = TrackMetaCache[id] or {}
			                        table.insert(items, {
			                            id = id,
			                            name = (meta.name and meta.name ~= "") and meta.name or id,
			                            author = (meta.author and meta.author ~= "") and meta.author or "MP3 Guardado",
			                            dur = meta.dur or "",
			                            isRobloxId = false,
			                            path = norm,
			                        })
			                    end
			                end
			            end)
			        end
			        return items
			    end
			    local function GetSavedItems(forceRefresh)
			        if forceRefresh or savedItemsDirty or not savedItemsCache then
			            savedItemsCache = BuildSavedItems()
			            savedItemsDirty = false
			        end
			        return savedItemsCache
			    end
			    for _, ch in ipairs(LocalSoundService:GetChildren()) do
			        if ch:IsA("Sound") and ch.Name == "StrikeCompactMusicSound" then
			            pcall(function() ch:Stop(); ch:Destroy() end)
			        end
			    end
			    local musicSound = Instance.new("Sound")
			    musicSound.Name = "StrikeCompactMusicSound"
			    musicSound.Volume = 0.68
			    musicSound.Looped = false
			    musicSound.Parent = LocalSoundService
			    local screenGui = Instance.new("ScreenGui")
			    screenGui.Name = "StrikeSpatialMusicUI"
			    screenGui.ResetOnSpawn = false
			    screenGui.IgnoreGuiInset = false
			    screenGui.DisplayOrder = 50
			    pcall(function()
			        if type(gethui) == "function" then
			            local h = gethui()
			            if h and h:FindFirstChild("StrikeSpatialMusicUI") then h:FindFirstChild("StrikeSpatialMusicUI"):Destroy() end
			        end
			        if LocalCoreGui and LocalCoreGui:FindFirstChild("StrikeSpatialMusicUI") then LocalCoreGui:FindFirstChild("StrikeSpatialMusicUI"):Destroy() end
			        local pg = LocalPlayer:FindFirstChild("PlayerGui")
			        if pg and pg:FindFirstChild("StrikeSpatialMusicUI") then pg:FindFirstChild("StrikeSpatialMusicUI"):Destroy() end
			    end)
			    pcall(function() if syn and syn.protect_gui then syn.protect_gui(screenGui) end end)
			    if type(gethui) == "function" then
			        pcall(function() screenGui.Parent = gethui() end)
			    end
			    if not screenGui.Parent and not pcall(function() screenGui.Parent = LocalCoreGui end) then
			        screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
			    end
			    local frame = Instance.new("Frame")
			    frame.Name = "StrikeMusicCompact"
			    frame.AnchorPoint = Vector2.new(0, 0)
			    frame.Position = UDim2.new(0.5, 0, 0.5, 0)
			    frame.Size = UDim2.new(0, 368, 0, 470)
			    frame.BackgroundColor3 = WHITE_COL
			    frame.BackgroundTransparency = 0.02
			    frame.BorderSizePixel = 0
			    frame.Active = true
			    frame.ClipsDescendants = true
			    frame.Parent = screenGui
			    Corner(frame, 15)
			    applyGrad(frame, Color3.fromRGB(34, 37, 46), Color3.fromRGB(7, 8, 11), Color3.fromRGB(15, 17, 22), 0.28, 90)
			    local frameStroke = Stroke(frame, currentTheme:Lerp(WHITE_COL, 0.3), 1.45, 0.08)
			    applyShimmer(frameStroke, currentTheme)
			    local uiScale = Instance.new("UIScale", frame)
			    local dockConnPos, dockConnAbs, dockConnSize, dockConnVis, dockConnScale, dockConnChild, dockConnGuiInset, dockMenuRef = nil, nil, nil, nil, nil, nil, nil, nil
			    local function dockMusicToMenu()
			        if not frame or not frame.Parent then return end
			        local menu = _G.StrikeOuterRef
			        local menuGui = (menu and menu.Parent) and menu:FindFirstAncestorOfClass("ScreenGui") or nil
			        if menuGui and screenGui and screenGui.IgnoreGuiInset ~= menuGui.IgnoreGuiInset then
			            screenGui.IgnoreGuiInset = menuGui.IgnoreGuiInset
			        end
			        local vs = (screenGui and screenGui.AbsoluteSize.X > 0 and screenGui.AbsoluteSize.Y > 0) and screenGui.AbsoluteSize or (cam and cam.ViewportSize) or Vector2.new(1280, 720)
			        local mScale
			        if menu and menu.Parent then
			            local menuUis = menu:FindFirstChildOfClass("UIScale")
			            if menuUis then
			                mScale = menuUis.Scale
			            elseif menu.AbsoluteSize.Y > 0 and menu.Size.Y.Offset > 0 then
			                mScale = menu.AbsoluteSize.Y / menu.Size.Y.Offset
			            else
			                mScale = 1
			            end
			            local maxFitScale = math.min((vs.X - 24) / 368, (vs.Y - 12) / 470)
			            if maxFitScale > 0 then
			                mScale = math.clamp(mScale, 0.5, math.max(0.5, math.min(2, maxFitScale)))
			            else
			                mScale = math.clamp(mScale, 0.5, 2)
			            end
			        else
			            local sx = (vs.X - 24) / 368
			            local sy = (vs.Y - 24) / 470
			            mScale = math.clamp(math.min(sx, sy, 1), 0.62, 1)
			        end
			        if uiScale then
			            uiScale.Scale = mScale
			        end
			        local musicW = 368 * mScale
			        local musicH = 470 * mScale
			        if menu and menu.Parent then
			            local guiOrigin = (screenGui and screenGui.AbsolutePosition) or Vector2.new(0, 0)
			            local mSize = menu.AbsoluteSize
			            local menuRelPos
			            if mSize.X > 0 and mSize.Y > 0 then
			                menuRelPos = menu.AbsolutePosition - guiOrigin
			            else
			                local baseW = (menu.Size.X.Offset > 0) and menu.Size.X.Offset or 320
			                local baseH = (menu.Size.Y.Offset > 0) and menu.Size.Y.Offset or 470
			                mSize = Vector2.new(baseW * mScale, baseH * mScale)
			                menuRelPos = Vector2.new(
			                    menu.Position.X.Scale * vs.X + menu.Position.X.Offset - menu.AnchorPoint.X * mSize.X,
			                    menu.Position.Y.Scale * vs.Y + menu.Position.Y.Offset - menu.AnchorPoint.Y * mSize.Y
			                )
			            end
			            local gap = 12
			            local rightX = menuRelPos.X + mSize.X + gap
			            local leftX = menuRelPos.X - gap - musicW
			            local targetX
			            if rightX + musicW <= vs.X - 6 then
			                targetX = rightX
			            elseif leftX >= 6 then
			                targetX = leftX
			            else
			                targetX = math.clamp(rightX, 6, math.max(6, vs.X - musicW - 6))
			            end
			            local targetY = math.clamp(menuRelPos.Y + (mSize.Y - musicH) * 0.5, 6, math.max(6, vs.Y - musicH - 6))
			            frame.AnchorPoint = Vector2.new(0, 0)
			            frame.Position = UDim2.fromOffset(math.floor(targetX + 0.5), math.floor(targetY + 0.5))
			        else
			            frame.AnchorPoint = Vector2.new(0, 0)
			            frame.Position = UDim2.fromOffset(math.floor((vs.X - musicW) * 0.5), math.floor((vs.Y - musicH) * 0.5))
			        end
			    end
			    local function bindMenuScaleSignal(menu)
			        safeDisconnect(dockConnScale); dockConnScale = nil
			        local uis = menu and menu:FindFirstChildOfClass("UIScale")
			        if uis then
			            dockConnScale = uis:GetPropertyChangedSignal("Scale"):Connect(dockMusicToMenu)
			        end
			    end
			    local function bindMenuDock()
			        local menu = _G.StrikeOuterRef
			        if menu == dockMenuRef then
			            dockMusicToMenu()
			            return
			        end
			        safeDisconnect(dockConnPos); dockConnPos = nil
			        safeDisconnect(dockConnAbs); dockConnAbs = nil
			        safeDisconnect(dockConnSize); dockConnSize = nil
			        safeDisconnect(dockConnVis); dockConnVis = nil
			        safeDisconnect(dockConnScale); dockConnScale = nil
			        safeDisconnect(dockConnChild); dockConnChild = nil
			        safeDisconnect(dockConnGuiInset); dockConnGuiInset = nil
			        dockMenuRef = menu
			        if menu and menu.Parent then
			            dockConnPos = menu:GetPropertyChangedSignal("Position"):Connect(dockMusicToMenu)
			            dockConnAbs = menu:GetPropertyChangedSignal("AbsolutePosition"):Connect(dockMusicToMenu)
			            dockConnSize = menu:GetPropertyChangedSignal("AbsoluteSize"):Connect(dockMusicToMenu)
			            dockConnVis = menu:GetPropertyChangedSignal("Visible"):Connect(dockMusicToMenu)
			            bindMenuScaleSignal(menu)
			            dockConnChild = menu.ChildAdded:Connect(function(ch)
			                if ch:IsA("UIScale") then
			                    bindMenuScaleSignal(menu)
			                    dockMusicToMenu()
			                end
			            end)
			            local menuGui = menu:FindFirstAncestorOfClass("ScreenGui")
			            if menuGui then
			                dockConnGuiInset = menuGui:GetPropertyChangedSignal("IgnoreGuiInset"):Connect(dockMusicToMenu)
			            end
			        end
			        dockMusicToMenu()
			    end
			    local function updateScale()
			        dockMusicToMenu()
			    end
			    if cam then cam:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale) end
			    updateScale()
			    bindMenuDock()
			    local header = Instance.new("Frame", frame)
			    header.Size = UDim2.new(1, 0, 0, 48)
			    header.BackgroundColor3 = WHITE_COL
			    header.BackgroundTransparency = 0.94
			    header.BorderSizePixel = 0
			    local hGloss = applyGrad(header, WHITE_COL, Color3.fromRGB(12, 14, 18), nil, nil, 90)
			    hGloss.Transparency = NumberSequence.new({
			        NumberSequenceKeypoint.new(0, 0.3),
			        NumberSequenceKeypoint.new(1, 1),
			    })
			    local iconBadge = Instance.new("Frame", header)
			    iconBadge.Position = UDim2.new(0, 14, 0.5, -12)
			    iconBadge.Size = UDim2.new(0, 24, 0, 24)
			    iconBadge.BackgroundColor3 = WHITE_COL
			    iconBadge.BorderSizePixel = 0
			    Corner(iconBadge, 7)
			    local iconBadgeGrad = applyGrad(iconBadge, currentTheme:Lerp(Color3.fromRGB(36, 40, 50), 0.62), Color3.fromRGB(12, 13, 18), nil, nil, 90)
			    Stroke(iconBadge, WHITE_COL, 1, 0.78)
			    local iconGlyph = Instance.new("TextLabel", iconBadge)
			    iconGlyph.Size = UDim2.fromScale(1, 1)
			    iconGlyph.BackgroundTransparency = 1
			    iconGlyph.Text = "♫"
			    iconGlyph.TextColor3 = Color3.fromRGB(248, 249, 252)
			    iconGlyph.Font = Enum.Font.GothamBold
			    iconGlyph.TextSize = 13
			    local headerTitle = Instance.new("TextLabel", header)
			    headerTitle.Position = UDim2.new(0, 46, 0, 0)
			    headerTitle.Size = UDim2.new(0, 102, 1, 0)
			    headerTitle.BackgroundTransparency = 1
			    headerTitle.Text = "STRIKE MUSIC"
			    headerTitle.TextColor3 = Color3.fromRGB(248, 249, 252)
			    headerTitle.Font = Enum.Font.GothamBlack
			    headerTitle.TextSize = 13
			    headerTitle.TextXAlignment = Enum.TextXAlignment.Left
			    local liveBadge = Instance.new("TextLabel", header)
			    liveBadge.Position = UDim2.new(0, 152, 0.5, -9)
			    liveBadge.Size = UDim2.new(0, 38, 0, 18)
			    liveBadge.BackgroundColor3 = currentTheme
			    liveBadge.BackgroundTransparency = 0.84
			    liveBadge.Text = "LIVE"
			    liveBadge.TextColor3 = currentTheme:Lerp(WHITE_COL, 0.35)
			    liveBadge.Font = Enum.Font.GothamBold
			    liveBadge.TextSize = 9
			    liveBadge.Visible = false
			    Corner(liveBadge, 5)
			    local liveStroke = Stroke(liveBadge, currentTheme, 1, 0.45)
			    local closeBtn = Instance.new("TextButton", header)
			    closeBtn.Position = UDim2.new(1, -42, 0.5, -14)
			    closeBtn.Size = UDim2.new(0, 28, 0, 28)
			    closeBtn.BackgroundColor3 = WHITE_COL
			    closeBtn.AutoButtonColor = false
			    Corner(closeBtn, 8)
			    applyGrad(closeBtn, Color3.fromRGB(54, 58, 70), Color3.fromRGB(16, 18, 24), nil, nil, 90)
			    Stroke(closeBtn, WHITE_COL, 1, 0.72)
			    setBtnLabel(closeBtn, "×", Color3.fromRGB(246, 248, 255), Enum.Font.GothamBold, 17)
			    local div = Instance.new("Frame", frame)
			    div.Position = UDim2.new(0, 0, 0, 48)
			    div.Size = UDim2.new(1, 0, 0, 1)
			    div.BackgroundColor3 = WHITE_COL
			    div.BackgroundTransparency = 0.88
			    div.BorderSizePixel = 0
			    local searchWrap = Instance.new("Frame", frame)
			    searchWrap.Position = UDim2.new(0, 14, 0, 60)
			    searchWrap.Size = UDim2.new(1, -28, 0, 36)
			    searchWrap.BackgroundColor3 = WHITE_COL
			    searchWrap.BorderSizePixel = 0
			    Corner(searchWrap, 11)
			    applyGrad(searchWrap, Color3.fromRGB(22, 24, 31), Color3.fromRGB(10, 11, 15), nil, nil, 90)
			    Stroke(searchWrap, WHITE_COL, 1, 0.82)
			    local searchBox = Instance.new("TextBox", searchWrap)
			    searchBox.Position = UDim2.new(0, 12, 0, 0)
			    searchBox.Size = UDim2.new(1, -44, 1, 0)
			    searchBox.BackgroundTransparency = 1
			    searchBox.Text = ""
			    searchBox.PlaceholderText = "Canción, enlace o ID..."
			    searchBox.PlaceholderColor3 = Color3.fromRGB(145, 150, 162)
			    searchBox.TextColor3 = Color3.fromRGB(246, 248, 252)
			    searchBox.Font = Enum.Font.GothamMedium
			    searchBox.TextSize = 12
			    searchBox.TextXAlignment = Enum.TextXAlignment.Center
			    searchBox.ClearTextOnFocus = false
			    local searchBtn = Instance.new("TextButton", searchWrap)
			    searchBtn.Position = UDim2.new(1, -32, 0.5, -13)
			    searchBtn.Size = UDim2.new(0, 26, 0, 26)
			    searchBtn.BackgroundTransparency = 1
			    searchBtn.Text = "Ir"
			    searchBtn.TextColor3 = Color3.fromRGB(224, 228, 236)
			    searchBtn.Font = Enum.Font.GothamBold
			    searchBtn.TextSize = 10
			    local searchIco = Instance.new("ImageLabel", searchBtn)
			    searchIco.AnchorPoint = Vector2.new(0.5, 0.5)
			    searchIco.Position = UDim2.fromScale(0.5, 0.5)
			    searchIco.Size = UDim2.new(0, 15, 0, 15)
			    searchIco.BackgroundTransparency = 1
			    searchIco.ScaleType = Enum.ScaleType.Fit
			    searchIco.ImageColor3 = Color3.fromRGB(224, 228, 236)
			    cacheIcon("https://img.icons8.com/ios-filled/96/ffffff/search.png", "ico_search_compact.png", searchIco, searchBtn)
			    local tabRow = Instance.new("Frame", frame)
			    tabRow.Position = UDim2.new(0, 14, 0, 104)
			    tabRow.Size = UDim2.new(1, -28, 0, 32)
			    tabRow.BackgroundTransparency = 1
			    local tabBuscar = Instance.new("TextButton", tabRow)
			    tabBuscar.Position = UDim2.new(0, 0, 0, 0)
			    tabBuscar.Size = UDim2.new(0.32, -3, 1, 0)
			    tabBuscar.BackgroundColor3 = WHITE_COL
			    tabBuscar.AutoButtonColor = false
			    Corner(tabBuscar, 10)
			    local tabBuscarStroke = Stroke(tabBuscar, WHITE_COL, 1, 0.25)
			    applyActivePillGrad(tabBuscar, currentTheme)
			    local tabBuscarLbl = setBtnLabel(tabBuscar, "BUSCAR", Color3.fromRGB(9, 10, 13), Enum.Font.GothamBlack, 10)
			    local tabLikes = Instance.new("TextButton", tabRow)
			    tabLikes.Position = UDim2.new(0.32, 3, 0, 0)
			    tabLikes.Size = UDim2.new(0.32, -3, 1, 0)
			    tabLikes.BackgroundColor3 = WHITE_COL
			    tabLikes.AutoButtonColor = false
			    Corner(tabLikes, 10)
			    local tabLikesStroke = Stroke(tabLikes, WHITE_COL, 1, 0.82)
			    applyGrad(tabLikes, Color3.fromRGB(34, 38, 48), Color3.fromRGB(12, 13, 18), nil, nil, 90)
			    local tabLikesLbl = setBtnLabel(tabLikes, "♥ LIKES  0", Color3.fromRGB(235, 240, 248), Enum.Font.GothamBlack, 10)
			    local tabSaved = Instance.new("TextButton", tabRow)
			    tabSaved.Position = UDim2.new(0.64, 6, 0, 0)
			    tabSaved.Size = UDim2.new(0.36, -6, 1, 0)
			    tabSaved.BackgroundColor3 = WHITE_COL
			    tabSaved.AutoButtonColor = false
			    Corner(tabSaved, 10)
			    local tabSavedStroke = Stroke(tabSaved, WHITE_COL, 1, 0.82)
			    applyGrad(tabSaved, Color3.fromRGB(34, 38, 48), Color3.fromRGB(12, 13, 18), nil, nil, 90)
			    local tabSavedLbl = setBtnLabel(tabSaved, "↓ MP3  0", Color3.fromRGB(235, 240, 248), Enum.Font.GothamBlack, 10)
			    local listScroll = Instance.new("ScrollingFrame", frame)
			    listScroll.Position = UDim2.new(0, 14, 0, 144)
			    listScroll.Size = UDim2.new(1, -28, 1, -276)
			    listScroll.BackgroundTransparency = 1
			    listScroll.BorderSizePixel = 0
			    listScroll.ScrollBarThickness = 4
			    listScroll.ScrollBarImageColor3 = Color3.fromRGB(155, 160, 172)
			    listScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
			    listScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
			    listScroll.ScrollingDirection = Enum.ScrollingDirection.Y
			    local listLayout = Instance.new("UIListLayout", listScroll)
			    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
			    listLayout.Padding = UDim.new(0, 7)
			    local emptyLbl = Instance.new("TextLabel", listScroll)
			    emptyLbl.LayoutOrder = 0
			    emptyLbl.Size = UDim2.new(1, 0, 0, 48)
			    emptyLbl.BackgroundTransparency = 1
			    emptyLbl.Text = "Cargando canciones..."
			    emptyLbl.TextColor3 = Color3.fromRGB(150, 155, 166)
			    emptyLbl.Font = Enum.Font.GothamMedium
			    emptyLbl.TextSize = 12
			    emptyLbl.TextWrapped = true
			    emptyLbl.Visible = false
			    local loadMoreBtn = Instance.new("TextButton", listScroll)
			    loadMoreBtn.LayoutOrder = 999999
			    loadMoreBtn.Size = UDim2.new(1, -6, 0, 32)
			    loadMoreBtn.BackgroundColor3 = WHITE_COL
			    loadMoreBtn.AutoButtonColor = false
			    loadMoreBtn.Visible = false
			    Corner(loadMoreBtn, 9)
			    applyGrad(loadMoreBtn, Color3.fromRGB(32, 36, 46), Color3.fromRGB(12, 13, 18), nil, nil, 90)
			    Stroke(loadMoreBtn, WHITE_COL, 1, 0.80)
			    local loadMoreLbl = setBtnLabel(loadMoreBtn, "Cargar más canciones ↓", Color3.fromRGB(220, 226, 238), Enum.Font.GothamBold, 11)
			    local playerCard = Instance.new("Frame", frame)
			    playerCard.Position = UDim2.new(0, 14, 1, -124)
			    playerCard.Size = UDim2.new(1, -28, 0, 112)
			    playerCard.BackgroundColor3 = WHITE_COL
			    playerCard.BorderSizePixel = 0
			    Corner(playerCard, 12)
			    applyGrad(playerCard, Color3.fromRGB(32, 35, 44), Color3.fromRGB(7, 8, 11), Color3.fromRGB(12, 13, 18), 0.55, 90)
			    local playerStroke = Stroke(playerCard, currentTheme, 1.1, 0.5)
			    local npTitle = Instance.new("TextLabel", playerCard)
			    npTitle.Position = UDim2.new(0, 12, 0, 9)
			    npTitle.Size = UDim2.new(1, -96, 0, 17)
			    npTitle.BackgroundTransparency = 1
			    npTitle.Text = "Sin reproducción"
			    npTitle.TextColor3 = Color3.fromRGB(246, 248, 252)
			    npTitle.Font = Enum.Font.GothamBold
			    npTitle.TextSize = 12
			    npTitle.TextTruncate = Enum.TextTruncate.AtEnd
			    npTitle.TextXAlignment = Enum.TextXAlignment.Left
			    local npTime = Instance.new("TextLabel", playerCard)
			    npTime.Position = UDim2.new(1, -84, 0, 9)
			    npTime.Size = UDim2.new(0, 72, 0, 17)
			    npTime.BackgroundTransparency = 1
			    npTime.Text = "0:00 / 0:00"
			    npTime.TextColor3 = Color3.fromRGB(165, 170, 184)
			    npTime.Font = Enum.Font.GothamMedium
			    npTime.TextSize = 10
			    npTime.TextXAlignment = Enum.TextXAlignment.Right
			    local npSub = Instance.new("TextLabel", playerCard)
			    npSub.Position = UDim2.new(0, 12, 0, 26)
			    npSub.Size = UDim2.new(1, -24, 0, 15)
			    npSub.BackgroundTransparency = 1
			    npSub.Text = "Elige una canción"
			    npSub.TextColor3 = Color3.fromRGB(154, 160, 174)
			    npSub.Font = Enum.Font.Gotham
			    npSub.TextSize = 10
			    npSub.TextTruncate = Enum.TextTruncate.AtEnd
			    npSub.TextXAlignment = Enum.TextXAlignment.Left
			    local ctrlRow = Instance.new("Frame", playerCard)
			    ctrlRow.Position = UDim2.new(0, 12, 0, 48)
			    ctrlRow.Size = UDim2.new(1, -24, 0, 32)
			    ctrlRow.BackgroundTransparency = 1
			    local function mkCtrlBtn(txt, x, w, isActive, txtSz)
			        local b = Instance.new("TextButton", ctrlRow)
			        b.Position = UDim2.new(0, x, 0, 0)
			        b.Size = UDim2.new(0, w, 1, 0)
			        b.BackgroundColor3 = WHITE_COL
			        b.AutoButtonColor = false
			        Corner(b, 8)
			        if isActive then
			            applyActivePillGrad(b, currentTheme)
			            Stroke(b, WHITE_COL, 1, 0.25)
			            setBtnLabel(b, txt, Color3.fromRGB(10, 11, 14), Enum.Font.GothamBold, txtSz or 15)
			        else
			            applyGrad(b, Color3.fromRGB(38, 42, 52), Color3.fromRGB(14, 15, 20), nil, nil, 90)
			            Stroke(b, WHITE_COL, 1, 0.80)
			            setBtnLabel(b, txt, Color3.fromRGB(238, 242, 250), Enum.Font.GothamBold, txtSz or 12)
			        end
			        return b
			    end
			    local function attachCtrlIcon(btn, url, cacheName, px, tint)
			        local lbl = btn:FindFirstChild("BtnLabel")
			        local img = Instance.new("ImageLabel", btn)
			        img.Name = "BtnIcon"
			        img.AnchorPoint = Vector2.new(0.5, 0.5)
			        img.Position = UDim2.fromScale(0.5, 0.5)
			        img.Size = UDim2.new(0, px, 0, px)
			        img.BackgroundTransparency = 1
			        img.ScaleType = Enum.ScaleType.Fit
			        img.ImageColor3 = tint or Color3.fromRGB(235, 240, 248)
			        img.ZIndex = (btn.ZIndex or 1) + 2
			        img.Visible = false
			        cacheIcon(url, cacheName, img, lbl)
			        return img
			    end
			    local shuffleBtn = mkCtrlBtn("SHF", 0, 25, false, 8)
			    local shuffleIco = attachCtrlIcon(shuffleBtn, "https://img.icons8.com/ios-filled/64/ffffff/shuffle.png", "ico_shuffle_compact.png", 14, Color3.fromRGB(205, 212, 224))
			    local prevBtn = mkCtrlBtn("|<", 28, 28, false, 12)
			    attachCtrlIcon(prevBtn, "https://img.icons8.com/ios-filled/64/ffffff/skip-to-start.png", "ico_prev_compact.png", 15, Color3.fromRGB(238, 242, 250))
			    local playBtn = mkCtrlBtn("▶", 59, 40, true, 16)
			    local nextBtn = mkCtrlBtn(">|", 102, 28, false, 12)
			    attachCtrlIcon(nextBtn, "https://img.icons8.com/ios-filled/64/ffffff/end.png", "ico_next_compact.png", 15, Color3.fromRGB(238, 242, 250))
			    local loopBtn = mkCtrlBtn("RPT", 133, 25, false, 8)
			    local loopIco = attachCtrlIcon(loopBtn, "https://img.icons8.com/ios-filled/64/ffffff/repeat.png", "ico_repeat_compact.png", 14, Color3.fromRGB(205, 212, 224))
			    local volLbl = Instance.new("TextLabel", ctrlRow)
			    volLbl.Position = UDim2.new(0, 163, 0, 0)
			    volLbl.Size = UDim2.new(0, 21, 1, 0)
			    volLbl.BackgroundTransparency = 1
			    volLbl.Text = "VOL"
			    volLbl.TextColor3 = Color3.fromRGB(162, 168, 182)
			    volLbl.Font = Enum.Font.GothamBold
			    volLbl.TextSize = 9
			    volLbl.TextXAlignment = Enum.TextXAlignment.Left
			    local volHit = Instance.new("TextButton", ctrlRow)
			    volHit.Position = UDim2.new(0, 186, 0.5, -10)
			    volHit.Size = UDim2.new(1, -250, 0, 20)
			    volHit.BackgroundTransparency = 1
			    volHit.Text = ""
			    local volTrack = Instance.new("Frame", volHit)
			    volTrack.AnchorPoint = Vector2.new(0, 0.5)
			    volTrack.Position = UDim2.new(0, 0, 0.5, 0)
			    volTrack.Size = UDim2.new(1, 0, 0, 4)
			    volTrack.BackgroundColor3 = Color3.fromRGB(52, 55, 64)
			    volTrack.BorderSizePixel = 0
			    Corner(volTrack, 2)
			    local volFill = Instance.new("Frame", volTrack)
			    volFill.Size = UDim2.new(musicSound.Volume, 0, 1, 0)
			    volFill.BackgroundColor3 = WHITE_COL
			    volFill.BorderSizePixel = 0
			    Corner(volFill, 2)
			    local volFillGrad = applyGrad(volFill, currentTheme, WHITE_COL, nil, nil, 0)
			    local volKnob = Instance.new("Frame", volTrack)
			    volKnob.AnchorPoint = Vector2.new(0.5, 0.5)
			    volKnob.Position = UDim2.new(musicSound.Volume, 0, 0.5, 0)
			    volKnob.Size = UDim2.new(0, 11, 0, 11)
			    volKnob.BackgroundColor3 = WHITE_COL
			    volKnob.BorderSizePixel = 0
			    Corner(volKnob, 6)
			    local npDlBtn = mkCtrlBtn("↓", 0, 28, false, 14)
			    npDlBtn.Position = UDim2.new(1, -60, 0, 0)
			    local npDlIco = attachCtrlIcon(npDlBtn, "https://img.icons8.com/ios-filled/64/ffffff/download--v1.png", "ico_dl_compact.png", 14, Color3.fromRGB(238, 242, 250))
			    local npHeartBtn = mkCtrlBtn("♡", 0, 28, false, 15)
			    npHeartBtn.Position = UDim2.new(1, -28, 0, 0)
			    local progHit = Instance.new("TextButton", playerCard)
			    progHit.Position = UDim2.new(0, 12, 1, -18)
			    progHit.Size = UDim2.new(1, -24, 0, 12)
			    progHit.BackgroundTransparency = 1
			    progHit.Text = ""
			    local progTrack = Instance.new("Frame", progHit)
			    progTrack.AnchorPoint = Vector2.new(0, 0.5)
			    progTrack.Position = UDim2.new(0, 0, 0.5, 0)
			    progTrack.Size = UDim2.new(1, 0, 0, 4)
			    progTrack.BackgroundColor3 = Color3.fromRGB(40, 42, 50)
			    progTrack.BorderSizePixel = 0
			    Corner(progTrack, 2)
			    local progFill = Instance.new("Frame", progTrack)
			    progFill.Size = UDim2.new(0, 0, 1, 0)
			    progFill.BackgroundColor3 = WHITE_COL
			    progFill.BorderSizePixel = 0
			    Corner(progFill, 2)
			    local progFillGrad = applyGrad(progFill, currentTheme, WHITE_COL, nil, nil, 0)
			    local progKnob = Instance.new("Frame", progTrack)
			    progKnob.AnchorPoint = Vector2.new(0.5, 0.5)
			    progKnob.Position = UDim2.new(0, 0, 0.5, 0)
			    progKnob.Size = UDim2.new(0, 8, 0, 8)
			    progKnob.BackgroundColor3 = WHITE_COL
			    progKnob.BorderSizePixel = 0
			    Corner(progKnob, 4)
			    local st = {
			        activeTab = "BUSCAR",
			        shuffle = false,
			        loop = false,
			        isRandomFeed = true,
			        activeQuery = "",
			        lastSearchText = "",
			        page = 1,
			        isFetchingMore = false,
			        searchSeq = 0,
			        currentIdx = 0,
			        currentSong = nil,
			        seenIds = {},
			        usedTopics = {},
			        activeDownloads = {},
			    }
			    local searchResults = {}
			    local currentQueue = {}
			    local trackRowRefs = {}
			    local renderList
			    local DISCOVER_TOPICS = {
			        "trending pop hits", "latin urban reggaeton hits", "phonk drift bass",
			        "electronic synthwave mix", "hip hop top tracks", "corridos tumbados hits",
			        "brazilian phonk mix", "rock classics hits", "chill lofi beats",
			        "top music hits", "r&b hits playlist", "trap latino hits",
			        "dance club remix", "indie pop hits",
			    }
			    local DISCOVER_SUFFIXES = {
			        "official audio", "remix", "hits", "live", "bass boosted", "slowed reverb", "acoustic", "mix",
			    }
			    local function pickRandomTopic()
			        local pool = {}
			        for _, t in ipairs(DISCOVER_TOPICS) do
			            if not st.usedTopics[t] then table.insert(pool, t) end
			        end
			        if #pool == 0 then
			            st.usedTopics = {}
			            pool = DISCOVER_TOPICS
			        end
			        local chosen = pool[math.random(1, #pool)]
			        st.usedTopics[chosen] = true
			        return chosen
			    end
			    local shaConstants = {
			        1116352408, 1899447441, 3049323471, 3921009573, 961987163, 1508970993, 2453635748, 2870763221,
			        3624381080, 310598401, 607225278, 1426881987, 1925078388, 2162078206, 2614888103, 3248222580,
			        3835390401, 4022224774, 264347078, 604807628, 770255983, 1249150122, 1555081692, 1996064986,
			        2554220882, 2821834349, 2952996808, 3210313671, 3336571891, 3584528711, 113926993, 338241895,
			        666307205, 773529912, 1294757372, 1396182291, 1695183700, 1986661051, 2177026350, 2456956037,
			        2730485921, 2820302411, 3259730800, 3345764771, 3516065817, 3600352804, 4094571909, 275423344,
			        430227734, 506948616, 659060556, 883997877, 958139571, 1322822218, 1537002063, 1747873779,
			        1955562222, 2024104815, 2227730452, 2361852424, 2428436474, 2756734187, 3204031479, 3329325298,
			    }
			    local shaW = table.create(64, 0)
			    local shaBytes = table.create(128, 0)
			    local band, bor, bxor, bnot, rshift, lshift, rrotate =
			        bit32.band, bit32.bor, bit32.bxor, bit32.bnot, bit32.rshift, bit32.lshift, bit32.rrotate
			    local function sha256(str)
			        local n = #str
			        for i = 1, n do
			            shaBytes[i] = string.byte(str, i)
			        end
			        local blen = n + 1
			        shaBytes[blen] = 128
			        while blen % 64 ~= 56 do
			            blen += 1
			            shaBytes[blen] = 0
			        end
			        local bits = n * 8
			        local hi, lo = math.floor(bits / 4294967296), bits % 4294967296
			        for i = 24, 0, -8 do
			            blen += 1
			            shaBytes[blen] = band(rshift(hi, i), 255)
			        end
			        for i = 24, 0, -8 do
			            blen += 1
			            shaBytes[blen] = band(rshift(lo, i), 255)
			        end
			        local h0, h1, h2, h3, h4, h5, h6, h7 = 1779033703, 3144134277, 1013904242, 2773480762, 1359893119, 2600822924, 528734635, 1541459225
			        for i = 1, blen, 64 do
			            for j = 0, 15 do
			                local o = i + j * 4
			                shaW[j + 1] = bor(lshift(shaBytes[o], 24), lshift(shaBytes[o + 1], 16), lshift(shaBytes[o + 2], 8), shaBytes[o + 3])
			            end
			            for j = 17, 64 do
			                local v1, v2 = shaW[j - 15], shaW[j - 2]
			                local s0 = bxor(rrotate(v1, 7), rrotate(v1, 18), rshift(v1, 3))
			                local s1 = bxor(rrotate(v2, 17), rrotate(v2, 19), rshift(v2, 10))
			                shaW[j] = band(shaW[j - 16] + s0 + shaW[j - 7] + s1, 4294967295)
			            end
			            local a, b, c, d, e, f, g, h = h0, h1, h2, h3, h4, h5, h6, h7
			            for j = 1, 64 do
			                local S1 = bxor(rrotate(e, 6), rrotate(e, 11), rrotate(e, 25))
			                local ch = bxor(band(e, f), band(bnot(e), g))
			                local temp1 = band(h + S1 + ch + shaConstants[j] + shaW[j], 4294967295)
			                local S0 = bxor(rrotate(a, 2), rrotate(a, 13), rrotate(a, 22))
			                local maj = bxor(band(a, b), band(a, c), band(b, c))
			                local temp2 = band(S0 + maj, 4294967295)
			                h, g, f, e, d, c, b, a = g, f, e, band(d + temp1, 4294967295), c, b, a, band(temp1 + temp2, 4294967295)
			            end
			            h0 = band(h0 + a, 4294967295); h1 = band(h1 + b, 4294967295); h2 = band(h2 + c, 4294967295); h3 = band(h3 + d, 4294967295)
			            h4 = band(h4 + e, 4294967295); h5 = band(h5 + f, 4294967295); h6 = band(h6 + g, 4294967295); h7 = band(h7 + h, 4294967295)
			        end
			        return string.format("%08x%08x%08x%08x%08x%08x%08x%08x", h0, h1, h2, h3, h4, h5, h6, h7)
			    end
			    local powToken, powExp, powFetching = nil, 0, false
			    local function GetPowToken()
			        while powFetching do
			            task.wait(0.05)
			        end
			        if powToken and os.time() < powExp - 30 then return powToken end
			        if not requestAsync then return nil end
			        powFetching = true
			        local ok, res, exp = pcall(function()
			            local chRes = requestAsync({ Url = "https://p.savenow.to/api/pow/challenge", Method = "GET", Headers = { accept = "*/*", referer = "https://en.loader.to/" } })
			            local ch = HttpService:JSONDecode(chRes.Body or chRes.body)
			            local target = string.rep("0", tonumber(ch.difficulty))
			            local saltPrefix = tostring(ch.salt) .. ":"
			            local targetLen = #target
			            local nonce, clock = 0, os.clock()
			            while sha256(saltPrefix .. tostring(nonce)):sub(1, targetLen) ~= target do
			                nonce += 1
			                if nonce % 64 == 0 and os.clock() - clock >= 0.0012 then
			                    task.wait()
			                    clock = os.clock()
			                end
			            end
			            local verRes = requestAsync({
			                Url = "https://p.savenow.to/api/pow/verify",
			                Method = "POST",
			                Headers = { accept = "*/*", ["content-type"] = "application/json", referer = "https://en.loader.to/" },
			                Body = HttpService:JSONEncode({ salt = ch.salt, difficulty = ch.difficulty, expires_at = ch.expires_at, signature = ch.signature, nonce = tostring(nonce) }),
			            })
			            local ver = HttpService:JSONDecode(verRes.Body or verRes.body)
			            return ver.token, tonumber(ver.expires_at) or (os.time() + 300)
			        end)
			        if ok and type(res) == "string" then
			            powToken, powExp = res, exp or (os.time() + 300)
			            powFetching = false
			            return powToken
			        end
			        powFetching = false
			        return nil
			    end
			    local function UpdateTabsUI()
			        local savedCount = #GetSavedItems()
			        local defs = {
			            { btn = tabBuscar, lbl = tabBuscarLbl, st = tabBuscarStroke, key = "BUSCAR", text = "BUSCAR" },
			            { btn = tabLikes, lbl = tabLikesLbl, st = tabLikesStroke, key = "LIKES", text = "♥ LIKES  " .. tostring(#favoritesList) },
			            { btn = tabSaved, lbl = tabSavedLbl, st = tabSavedStroke, key = "SAVED", text = "↓ MP3  " .. tostring(savedCount) },
			        }
			        for _, d in ipairs(defs) do
			            local isAct = (st.activeTab == d.key)
			            d.lbl.Text = d.text
			            if isAct then
			                applyActivePillGrad(d.btn, currentTheme)
			                d.lbl.TextColor3 = Color3.fromRGB(9, 10, 13)
			                d.st.Color = WHITE_COL
			                d.st.Transparency = 0.25
			            else
			                applyGrad(d.btn, Color3.fromRGB(34, 38, 48), Color3.fromRGB(12, 13, 18), nil, nil, 90)
			                d.lbl.TextColor3 = Color3.fromRGB(235, 240, 248)
			                d.st.Color = WHITE_COL
			                d.st.Transparency = 0.82
			            end
			        end
			    end
			    local function UpdateModeButtons()
			        local shfStroke = shuffleBtn:FindFirstChildOfClass("UIStroke")
			        if shfStroke then
			            shfStroke.Color = st.shuffle and currentTheme or WHITE_COL
			            shfStroke.Transparency = st.shuffle and 0.3 or 0.80
			        end
			        local shfLbl = shuffleBtn:FindFirstChild("BtnLabel")
			        if shfLbl then shfLbl.TextColor3 = st.shuffle and currentTheme:Lerp(WHITE_COL, 0.25) or Color3.fromRGB(220, 226, 236) end
			        shuffleIco.ImageColor3 = st.shuffle and currentTheme:Lerp(WHITE_COL, 0.25) or Color3.fromRGB(210, 216, 228)
			        local rptStroke = loopBtn:FindFirstChildOfClass("UIStroke")
			        if rptStroke then
			            rptStroke.Color = st.loop and currentTheme or WHITE_COL
			            rptStroke.Transparency = st.loop and 0.3 or 0.80
			        end
			        local rptLbl = loopBtn:FindFirstChild("BtnLabel")
			        if rptLbl then rptLbl.TextColor3 = st.loop and currentTheme:Lerp(WHITE_COL, 0.25) or Color3.fromRGB(220, 226, 236) end
			        loopIco.ImageColor3 = st.loop and currentTheme:Lerp(WHITE_COL, 0.25) or Color3.fromRGB(210, 216, 228)
			    end
			    local function UpdatePlayerCardUI()
			        setPlayPauseVisual(playBtn, musicSound.IsPlaying, Color3.fromRGB(10, 11, 14), 17, 16)
			        liveBadge.Visible = musicSound.IsPlaying or (next(st.activeDownloads) ~= nil)
			        local dlLbl = npDlBtn:FindFirstChild("BtnLabel")
			        local dlStroke = npDlBtn:FindFirstChildOfClass("UIStroke")
			        local heartLbl = npHeartBtn:FindFirstChild("BtnLabel")
			        local hStroke = npHeartBtn:FindFirstChildOfClass("UIStroke")
			        local cs = st.currentSong
			        if cs then
			            local sid = tostring(cs.id)
			            local dlPct = st.activeDownloads[sid]
			            local isSaved = (not cs.isRobloxId) and ((cs.path and isfile and isfile(cs.path)) or FindLocalMP3(sid) ~= nil)
			            npTitle.Text = tostring(cs.name or sid)
			            if dlPct then
			                npSub.Text = "Descargando MP3 (" .. tostring(dlPct) .. ")..."
			            elseif (not cs.isRobloxId) and (not isSaved) then
			                npSub.Text = tostring(cs.author or "Strike Music") .. "  ·  Toca ↓ para descargar"
			            else
			                npSub.Text = tostring(cs.author or "Strike Music")
			            end
			            local len = (musicSound.TimeLength and musicSound.TimeLength > 0) and musicSound.TimeLength or 0
			            local pos = (musicSound.TimePosition and musicSound.TimePosition > 0) and musicSound.TimePosition or 0
			            npTime.Text = len > 0 and (fmtSec(pos) .. " / " .. fmtSec(len)) or (fmtSec(pos) .. " / " .. (cs.dur ~= "" and cs.dur or "0:00"))
			            if dlLbl then
			                if cs.isRobloxId then
			                    npDlIco.Visible = false; dlLbl.Visible = true
			                    dlLbl.Text = "ID"; dlLbl.TextSize = 9; dlLbl.TextColor3 = Color3.fromRGB(170, 178, 192)
			                elseif dlPct then
			                    npDlIco.Visible = false; dlLbl.Visible = true
			                    dlLbl.Text = tostring(dlPct); dlLbl.TextSize = 8; dlLbl.TextColor3 = currentTheme:Lerp(WHITE_COL, 0.3)
			                elseif isSaved then
			                    npDlIco.Visible = false; dlLbl.Visible = true
			                    dlLbl.Text = "✓"; dlLbl.TextSize = 14; dlLbl.TextColor3 = Color3.fromRGB(115, 240, 155)
			                else
			                    if cachedAssets["ico_dl_compact.png"] then
			                        npDlIco.Image = cachedAssets["ico_dl_compact.png"]
			                        npDlIco.Visible = true
			                        dlLbl.Visible = false
			                    else
			                        npDlIco.Visible = false; dlLbl.Visible = true
			                        dlLbl.Text = "↓"; dlLbl.TextSize = 14; dlLbl.TextColor3 = Color3.fromRGB(242, 246, 255)
			                    end
			                end
			            end
			            if dlStroke then
			                dlStroke.Color = isSaved and Color3.fromRGB(115, 240, 155) or (dlPct and currentTheme or WHITE_COL)
			                dlStroke.Transparency = (isSaved or dlPct) and 0.4 or 0.80
			            end
			            local liked = IsFavorite(sid)
			            if heartLbl then
			                heartLbl.Text = liked and "♥" or "♡"
			                heartLbl.TextColor3 = liked and currentTheme:Lerp(WHITE_COL, 0.25) or Color3.fromRGB(220, 226, 236)
			            end
			            if hStroke then
			                hStroke.Color = liked and currentTheme or WHITE_COL
			                hStroke.Transparency = liked and 0.35 or 0.80
			            end
			        else
			            npTitle.Text = "Sin reproducción"
			            npSub.Text = "Elige una canción"
			            npTime.Text = "0:00 / 0:00"
			            if dlLbl then
			                if cachedAssets["ico_dl_compact.png"] then
			                    npDlIco.Image = cachedAssets["ico_dl_compact.png"]
			                    npDlIco.Visible = true; dlLbl.Visible = false
			                else
			                    npDlIco.Visible = false; dlLbl.Visible = true
			                    dlLbl.Text = "↓"; dlLbl.TextSize = 14; dlLbl.TextColor3 = Color3.fromRGB(190, 198, 212)
			                end
			            end
			            if dlStroke then dlStroke.Color = WHITE_COL; dlStroke.Transparency = 0.80 end
			            if heartLbl then heartLbl.Text = "♡"; heartLbl.TextColor3 = Color3.fromRGB(220, 226, 236) end
			            if hStroke then hStroke.Color = WHITE_COL; hStroke.Transparency = 0.80 end
			        end
			        UpdateModeButtons()
			    end
			    local function ApplyThemeToMusicUI(col)
			        currentTheme = col or (type(getThemeColor) == "function" and getThemeColor()) or currentTheme
			        frameStroke.Color = currentTheme:Lerp(WHITE_COL, 0.3)
			        applyShimmer(frameStroke, currentTheme)
			        iconBadgeGrad.Color = ColorSequence.new({
			            ColorSequenceKeypoint.new(0, currentTheme:Lerp(Color3.fromRGB(36, 40, 50), 0.62)),
			            ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 13, 18)),
			        })
			        liveBadge.BackgroundColor3 = currentTheme
			        liveBadge.TextColor3 = currentTheme:Lerp(WHITE_COL, 0.35)
			        liveStroke.Color = currentTheme
			        playerStroke.Color = currentTheme
			        applyActivePillGrad(playBtn, currentTheme)
			        volFillGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, currentTheme), ColorSequenceKeypoint.new(1, WHITE_COL) })
			        progFillGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, currentTheme), ColorSequenceKeypoint.new(1, WHITE_COL) })
			        UpdateTabsUI()
			        UpdatePlayerCardUI()
			        if renderList then renderList() end
			    end
			    local function UpdateTrackRowUI(songId)
			        local refs = trackRowRefs[tostring(songId or "")]
			        if not refs then return end
			        for _, ref in ipairs(refs) do
			            if ref.row and ref.row.Parent then
			                local item = ref.item
			                local sid = tostring(item.id)
			                local dlPct = st.activeDownloads[sid]
			                local isSaved = (not item.isRobloxId) and ((item.path and isfile and isfile(item.path)) or FindLocalMP3(sid) ~= nil)
			                local tagTxt = item.isRobloxId and "ID" or (isSaved and "MP3" or "YT")
			                if dlPct then
			                    ref.aLbl.Text = "Descargando " .. tostring(dlPct) .. "..."
			                else
			                    ref.aLbl.Text = ref.defaultAuthor
			                end
			                ref.aLbl.TextColor3 = dlPct and currentTheme:Lerp(WHITE_COL, 0.3) or Color3.fromRGB(154, 160, 172)
			                if ref.tagBadge then
			                    ref.tagBadge.Text = tagTxt
			                    ref.tagBadge.BackgroundColor3 = (tagTxt == "MP3") and currentTheme or WHITE_COL
			                    ref.tagBadge.BackgroundTransparency = (tagTxt == "MP3") and 0.86 or 0.92
			                    ref.tagBadge.TextColor3 = (tagTxt == "MP3") and currentTheme:Lerp(WHITE_COL, 0.3) or Color3.fromRGB(202, 208, 220)
			                    local tbStroke = ref.tagBadge:FindFirstChildOfClass("UIStroke")
			                    if tbStroke then
			                        tbStroke.Color = (tagTxt == "MP3") and currentTheme or WHITE_COL
			                        tbStroke.Transparency = (tagTxt == "MP3") and 0.5 or 0.80
			                    end
			                end
			                local dlBtn = ref.dlBtn
			                local dlStroke = dlBtn:FindFirstChildOfClass("UIStroke")
			                local dlIcon = dlBtn:FindFirstChild("BtnIcon")
			                if st.activeTab == "SAVED" and isSaved then
			                    if dlIcon then dlIcon.Visible = false end
			                    if dlStroke then dlStroke.Color = Color3.fromRGB(244, 92, 108); dlStroke.Transparency = 0.45 end
			                    setBtnLabel(dlBtn, "×", Color3.fromRGB(255, 135, 145), Enum.Font.GothamBold, 15)
			                elseif item.isRobloxId then
			                    if dlIcon then dlIcon.Visible = false end
			                    if dlStroke then dlStroke.Color = WHITE_COL; dlStroke.Transparency = 0.84 end
			                    setBtnLabel(dlBtn, "ID", Color3.fromRGB(175, 182, 196), Enum.Font.GothamBold, 9)
			                elseif dlPct then
			                    if dlIcon then dlIcon.Visible = false end
			                    if dlStroke then dlStroke.Color = currentTheme; dlStroke.Transparency = 0.35 end
			                    setBtnLabel(dlBtn, tostring(dlPct), currentTheme:Lerp(WHITE_COL, 0.3), Enum.Font.GothamBold, 8)
			                elseif isSaved then
			                    if dlIcon then dlIcon.Visible = false end
			                    if dlStroke then dlStroke.Color = Color3.fromRGB(115, 240, 155); dlStroke.Transparency = 0.42 end
			                    setBtnLabel(dlBtn, "✓", Color3.fromRGB(115, 240, 155), Enum.Font.GothamBold, 14)
			                else
			                    if dlStroke then dlStroke.Color = WHITE_COL; dlStroke.Transparency = 0.78 end
			                    local lbl = setBtnLabel(dlBtn, "↓", Color3.fromRGB(242, 246, 255), Enum.Font.GothamBold, 14)
			                    if dlIcon and cachedAssets["ico_dl_compact.png"] then
			                        dlIcon.Image = cachedAssets["ico_dl_compact.png"]
			                        dlIcon.Visible = true
			                        lbl.Visible = false
			                    elseif dlIcon then
			                        dlIcon.Visible = false
			                    end
			                end
			            end
			        end
			    end
			    local MAX_PARALLEL_DOWNLOADS = 4
			    local function countActiveDownloads()
			        local n = 0
			        for _ in pairs(st.activeDownloads) do
			            n += 1
			        end
			        return n
			    end
			    local function startParallelDownload(item, autoPlayAfter)
			        local songId = tostring(item.id)
			        st.activeDownloads[songId] = "0%"
			        UpdatePlayerCardUI()
			        UpdateTrackRowUI(songId)
			        task.spawn(function()
			            local outPath = "StrikeMusic/Musics/" .. songId .. ".mp3"
			            local okFile = isfile(outPath)
			            if not okFile then
			                pcall(function()
			                    local token = GetPowToken()
			                    local headers = { accept = "*/*", referer = "https://en.loader.to/" }
			                    if token then headers.authorization = "Bearer " .. token end
			                    local dlUrl = "https://p.savenow.to/api/v2/download?format=mp3&url=" .. HttpService:UrlEncode("https://youtu.be/" .. songId) .. "&apikey=dfcb6d76f2f6a9894gjkege8a4ab232222"
			                    local initRes = requestAsync({ Url = dlUrl, Method = "GET", Headers = headers })
			                    local initData = HttpService:JSONDecode(initRes.Body or initRes.body)
			                    if initData and initData.progress_url then
			                        local started = os.clock()
			                        while os.clock() - started < 120 do
			                            task.wait(1.4)
			                            local pRes = requestAsync({ Url = initData.progress_url, Method = "GET", Headers = headers })
			                            local pData = HttpService:JSONDecode(pRes.Body or pRes.body)
			                            if pData and tonumber(pData.progress) then
			                                local pct = math.clamp(math.floor(tonumber(pData.progress) / 10), 0, 99)
			                                st.activeDownloads[songId] = tostring(pct) .. "%"
			                                UpdatePlayerCardUI()
			                                UpdateTrackRowUI(songId)
			                            end
			                            if pData and tonumber(pData.progress) and tonumber(pData.progress) >= 1000 and type(pData.download_url) == "string" then
			                                st.activeDownloads[songId] = "99%"
			                                UpdatePlayerCardUI()
			                                UpdateTrackRowUI(songId)
			                                local okDl, bin = pcall(function() return game:HttpGet(pData.download_url) end)
			                                if not okDl or type(bin) ~= "string" or #bin <= 512 then
			                                    local reqRes = requestAsync({ Url = pData.download_url, Method = "GET", Headers = headers })
			                                    bin = type(reqRes) == "table" and (reqRes.Body or reqRes.body) or nil
			                                end
			                                if type(bin) == "string" and #bin > 512 then
			                                    task.wait()
			                                    writefile(outPath, bin)
			                                    task.wait()
			                                    okFile = true
			                                end
			                                break
			                            end
			                        end
			                    end
			                end)
			            end
			            st.activeDownloads[songId] = nil
			            if okFile and isfile(outPath) then
			                invalidateSavedCache()
			                item.path = outPath
			                for _, qIt in ipairs(searchResults) do
			                    if tostring(qIt.id) == songId then qIt.path = outPath end
			                end
			                if autoPlayAfter and st.currentSong and tostring(st.currentSong.id) == songId then
			                    if _G._StrikeStopIntroSong then pcall(_G._StrikeStopIntroSong) end
			                    musicSound:Stop()
			                    musicSound.TimePosition = 0
			                    musicSound.SoundId = getcustomasset(outPath)
			                    musicSound:SetAttribute("StrikeTrackPath", outPath)
			                    musicSound:Play()
			                elseif st.currentSong and tostring(st.currentSong.id) == songId then
			                    npSub.Text = "Guardada en MP3 ✓"
			                end
			            elseif st.currentSong and tostring(st.currentSong.id) == songId then
			                npSub.Text = "Error al descargar MP3"
			            end
			            UpdateTabsUI()
			            UpdatePlayerCardUI()
			            if st.activeTab == "SAVED" then
			                if renderList then renderList() end
			            else
			                UpdateTrackRowUI(songId)
			            end
			        end)
			    end
			    local function DownloadTrackMP3(item, autoPlayAfter)
			        if not item or item.isRobloxId then return end
			        local songId = tostring(item.id or "")
			        if songId == "" then return end
			        local existing = item.path or FindLocalMP3(songId)
			        if existing then
			            item.path = existing
			            if autoPlayAfter then
			                if _G._StrikeStopIntroSong then pcall(_G._StrikeStopIntroSong) end
			                musicSound:Stop()
			                musicSound.TimePosition = 0
			                musicSound.SoundId = getcustomasset(existing)
			                musicSound:SetAttribute("StrikeTrackPath", existing)
			                musicSound:Play()
			            end
			            UpdatePlayerCardUI()
			            UpdateTrackRowUI(songId)
			            return
			        end
			        if not hasFileAPIs or not requestAsync then
			            npSub.Text = "Descarga no disponible (pega Sound ID)"
			            return
			        end
			        if st.activeDownloads[songId] then return end
			        if countActiveDownloads() >= MAX_PARALLEL_DOWNLOADS then
			            npSub.Text = "Máx. 4 descargas a la vez"
			            return
			        end
			        SaveTrackMeta(songId, item.name, item.author, item.dur, false)
			        startParallelDownload(item, autoPlayAfter == true)
			    end
			    local function PlayTrackItem(item, idx)
			        if not item then return end
			        st.currentSong = item
			        if idx then st.currentIdx = idx end
			        SaveTrackMeta(item.id, item.name, item.author, item.dur, item.isRobloxId)
			        if item.isRobloxId then
			            if _G._StrikeStopIntroSong then pcall(_G._StrikeStopIntroSong) end
			            musicSound:Stop()
			            musicSound.TimePosition = 0
			            musicSound.SoundId = "rbxassetid://" .. tostring(item.id)
			            musicSound:Play()
			            UpdatePlayerCardUI()
			            if renderList then renderList() end
			            return
			        end
			        local localPath = item.path or FindLocalMP3(item.id)
			        if localPath then
			            item.path = localPath
			            if musicSound:GetAttribute("StrikeTrackPath") == localPath and musicSound.SoundId ~= "" then
			                if musicSound.IsPlaying then
			                    musicSound:Pause()
			                else
			                    if _G._StrikeStopIntroSong then pcall(_G._StrikeStopIntroSong) end
			                    musicSound:Resume()
			                end
			            else
			                if _G._StrikeStopIntroSong then pcall(_G._StrikeStopIntroSong) end
			                musicSound:Stop()
			                musicSound.TimePosition = 0
			                musicSound.SoundId = getcustomasset(localPath)
			                musicSound:SetAttribute("StrikeTrackPath", localPath)
			                musicSound:Play()
			            end
			            UpdatePlayerCardUI()
			            if renderList then renderList() end
			            return
			        end
			        UpdatePlayerCardUI()
			        if renderList then renderList() end
			        if st.activeDownloads[tostring(item.id)] == nil then
			            npSub.Text = "Toca ↓ para descargar y escuchar"
			        end
			    end
			    local function ToggleFavorite(item)
			        if not item or tostring(item.id or "") == "" then return end
			        local id = tostring(item.id)
			        local removed = false
			        for i, v in ipairs(favoritesList) do
			            if tostring(v) == id then
			                table.remove(favoritesList, i)
			                removed = true
			                break
			            end
			        end
			        if not removed then
			            table.insert(favoritesList, id)
			            SaveTrackMeta(id, item.name, item.author, item.dur, item.isRobloxId)
			        end
			        SaveFavorites()
			        UpdateTabsUI()
			        UpdatePlayerCardUI()
			        if renderList then renderList() end
			    end
			    local function BuildLikesItems()
			        local items = {}
			        local seen = {}
			        for _, rawId in ipairs(favoritesList) do
			            local id = tostring(rawId or "")
			            if id ~= "" and not seen[id] then
			                seen[id] = true
			                local meta = TrackMetaCache[id] or {}
			                local lp = FindLocalMP3(id)
			                table.insert(items, {
			                    id = id,
			                    name = (meta.name and meta.name ~= "") and meta.name or id,
			                    author = (meta.author and meta.author ~= "") and meta.author or "Favorito",
			                    dur = meta.dur or "",
			                    isRobloxId = meta.isRobloxId == true,
			                    path = lp,
			                })
			            end
			        end
			        return items
			    end
			    local function createTrackRow(idx, item)
			        local sid = tostring(item.id)
			        local isCurrent = st.currentSong and tostring(st.currentSong.id) == sid
			        local isPlayingThis = isCurrent and musicSound.IsPlaying
			        local dlPct = st.activeDownloads[sid]
			        local savedPath = item.path or FindLocalMP3(sid)
			        local isSaved = (not item.isRobloxId) and (savedPath ~= nil)
			        local tagTxt = item.isRobloxId and "ID" or (isSaved and "MP3" or "YT")
			        local row = Instance.new("Frame", listScroll)
			        row.LayoutOrder = idx
			        row.Size = UDim2.new(1, -6, 0, 56)
			        row.BackgroundColor3 = WHITE_COL
			        row.BorderSizePixel = 0
			        Corner(row, 11)
			        applyGrad(
			            row,
			            isCurrent and Color3.fromRGB(46, 50, 62) or Color3.fromRGB(22, 24, 31),
			            isCurrent and Color3.fromRGB(14, 16, 22) or Color3.fromRGB(10, 11, 15),
			            nil, nil, 90
			        )
			        Stroke(row, isCurrent and currentTheme or WHITE_COL, isCurrent and 1.25 or 1, isCurrent and 0.25 or 0.86)
			        local coverBox = Instance.new("Frame", row)
			        coverBox.Position = UDim2.new(0, 8, 0.5, -18)
			        coverBox.Size = UDim2.new(0, 36, 0, 36)
			        coverBox.BackgroundColor3 = WHITE_COL
			        coverBox.BorderSizePixel = 0
			        Corner(coverBox, 8)
			        if isCurrent then
			            applyActivePillGrad(coverBox, currentTheme)
			            Stroke(coverBox, WHITE_COL, 1, 0.3)
			        else
			            applyGrad(coverBox, Color3.fromRGB(42, 46, 56), Color3.fromRGB(14, 15, 20), nil, nil, 90)
			            Stroke(coverBox, WHITE_COL, 1, 0.82)
			        end
			        setPlayPauseVisual(coverBox, isPlayingThis, isCurrent and Color3.fromRGB(10, 11, 14) or Color3.fromRGB(238, 242, 250), 15, 15)
			        local tLbl = Instance.new("TextLabel", row)
			        tLbl.Position = UDim2.new(0, 52, 0, 9)
			        tLbl.Size = UDim2.new(1, -132, 0, 17)
			        tLbl.BackgroundTransparency = 1
			        tLbl.Text = tostring(item.name or sid)
			        tLbl.TextColor3 = Color3.fromRGB(246, 248, 252)
			        tLbl.Font = Enum.Font.GothamBold
			        tLbl.TextSize = 12
			        tLbl.TextTruncate = Enum.TextTruncate.AtEnd
			        tLbl.TextXAlignment = Enum.TextXAlignment.Left
			        local aLbl = Instance.new("TextLabel", row)
			        aLbl.Position = UDim2.new(0, 52, 0, 29)
			        aLbl.Size = UDim2.new(1, -200, 0, 16)
			        aLbl.BackgroundTransparency = 1
			        if dlPct then
			            aLbl.Text = "Descargando " .. tostring(dlPct) .. "..."
			        else
			            aLbl.Text = tostring(item.author or "Strike Music")
			        end
			        aLbl.TextColor3 = dlPct and currentTheme:Lerp(WHITE_COL, 0.3) or Color3.fromRGB(154, 160, 172)
			        aLbl.Font = Enum.Font.Gotham
			        aLbl.TextSize = 10
			        aLbl.TextTruncate = Enum.TextTruncate.AtEnd
			        aLbl.TextXAlignment = Enum.TextXAlignment.Left
			        local tagBadge = Instance.new("TextLabel", row)
			        tagBadge.Position = UDim2.new(1, -144, 0, 30)
			        tagBadge.Size = UDim2.new(0, 28, 0, 15)
			        tagBadge.BackgroundColor3 = (tagTxt == "MP3") and currentTheme or WHITE_COL
			        tagBadge.BackgroundTransparency = (tagTxt == "MP3") and 0.86 or 0.92
			        tagBadge.Text = tagTxt
			        tagBadge.TextColor3 = (tagTxt == "MP3") and currentTheme:Lerp(WHITE_COL, 0.3) or Color3.fromRGB(202, 208, 220)
			        tagBadge.Font = Enum.Font.GothamBold
			        tagBadge.TextSize = 8
			        Corner(tagBadge, 4)
			        Stroke(tagBadge, (tagTxt == "MP3") and currentTheme or WHITE_COL, 1, (tagTxt == "MP3") and 0.5 or 0.80)
			        local durLbl = Instance.new("TextLabel", row)
			        durLbl.Position = UDim2.new(1, -114, 0, 29)
			        durLbl.Size = UDim2.new(0, 32, 0, 16)
			        durLbl.BackgroundTransparency = 1
			        durLbl.Text = tostring(item.dur or "")
			        durLbl.TextColor3 = Color3.fromRGB(145, 152, 166)
			        durLbl.Font = Enum.Font.GothamMedium
			        durLbl.TextSize = 10
			        durLbl.TextXAlignment = Enum.TextXAlignment.Right
			        local clickBtn = Instance.new("TextButton", row)
			        clickBtn.Size = UDim2.new(1, -80, 1, 0)
			        clickBtn.BackgroundTransparency = 1
			        clickBtn.Text = ""
			        clickBtn.MouseButton1Click:Connect(function()
			            PlayTrackItem(item, idx)
			        end)
			        local dlBtn = Instance.new("TextButton", row)
			        dlBtn.Position = UDim2.new(1, -74, 0.5, -15)
			        dlBtn.Size = UDim2.new(0, 30, 0, 30)
			        dlBtn.BackgroundColor3 = WHITE_COL
			        dlBtn.AutoButtonColor = false
			        Corner(dlBtn, 8)
			        applyGrad(dlBtn, Color3.fromRGB(36, 40, 50), Color3.fromRGB(12, 13, 18), nil, nil, 90)
			        if st.activeTab == "SAVED" and isSaved then
			            Stroke(dlBtn, Color3.fromRGB(244, 92, 108), 1, 0.45)
			            setBtnLabel(dlBtn, "×", Color3.fromRGB(255, 135, 145), Enum.Font.GothamBold, 15)
			        elseif item.isRobloxId then
			            Stroke(dlBtn, WHITE_COL, 1, 0.84)
			            setBtnLabel(dlBtn, "ID", Color3.fromRGB(175, 182, 196), Enum.Font.GothamBold, 9)
			        elseif dlPct then
			            Stroke(dlBtn, currentTheme, 1, 0.35)
			            setBtnLabel(dlBtn, tostring(dlPct), currentTheme:Lerp(WHITE_COL, 0.3), Enum.Font.GothamBold, 8)
			        elseif isSaved then
			            Stroke(dlBtn, Color3.fromRGB(115, 240, 155), 1, 0.42)
			            setBtnLabel(dlBtn, "✓", Color3.fromRGB(115, 240, 155), Enum.Font.GothamBold, 14)
			        else
			            Stroke(dlBtn, WHITE_COL, 1, 0.78)
			            setBtnLabel(dlBtn, "↓", Color3.fromRGB(242, 246, 255), Enum.Font.GothamBold, 14)
			            attachCtrlIcon(dlBtn, "https://img.icons8.com/ios-filled/64/ffffff/download--v1.png", "ico_dl_compact.png", 14, Color3.fromRGB(242, 246, 255))
			        end
			        dlBtn.MouseButton1Click:Connect(function()
			            local curPath = item.path or FindLocalMP3(sid)
			            local curSaved = (not item.isRobloxId) and (curPath ~= nil)
			            if st.activeTab == "SAVED" and curSaved then
			                if hasFileAPIs and curPath and isfile(curPath) then
			                    local normSaved = tostring(curPath):gsub("\\", "/")
			                    local activePath = tostring(musicSound:GetAttribute("StrikeTrackPath") or ""):gsub("\\", "/")
			                    local isLoadedOrPlaying = (st.currentSong and tostring(st.currentSong.id) == sid)
			                        or (activePath ~= "" and activePath == normSaved)
			                    if isLoadedOrPlaying then
			                        musicSound:Stop()
			                        musicSound.TimePosition = 0
			                        musicSound.SoundId = ""
			                        musicSound:SetAttribute("StrikeTrackPath", nil)
			                        progFill.Size = UDim2.new(0, 0, 1, 0)
			                        progKnob.Position = UDim2.new(0, 0, 0.5, 0)
			                        if st.currentSong and tostring(st.currentSong.id) == sid then
			                            st.currentSong = nil
			                            st.currentIdx = 0
			                        end
			                    end
			                    pcall(delfile, curPath)
			                    invalidateSavedCache()
			                    item.path = nil
			                    for _, sIt in ipairs(searchResults) do
			                        if tostring(sIt.id) == sid then sIt.path = nil end
			                    end
			                    UpdateTabsUI()
			                    UpdatePlayerCardUI()
			                    renderList()
			                end
			            elseif item.isRobloxId or st.activeDownloads[sid] then
			                return
			            elseif curSaved then
			                PlayTrackItem(item, idx)
			            else
			                DownloadTrackMP3(item, false)
			            end
			        end)
			        local liked = IsFavorite(sid)
			        local hBtn = Instance.new("TextButton", row)
			        hBtn.Position = UDim2.new(1, -38, 0.5, -15)
			        hBtn.Size = UDim2.new(0, 30, 0, 30)
			        hBtn.BackgroundColor3 = WHITE_COL
			        hBtn.AutoButtonColor = false
			        Corner(hBtn, 8)
			        applyGrad(hBtn, Color3.fromRGB(36, 40, 50), Color3.fromRGB(12, 13, 18), nil, nil, 90)
			        Stroke(hBtn, liked and currentTheme or WHITE_COL, 1, liked and 0.42 or 0.80)
			        setBtnLabel(hBtn, liked and "♥" or "♡", liked and currentTheme:Lerp(WHITE_COL, 0.25) or Color3.fromRGB(220, 226, 236), Enum.Font.GothamBold, 15)
			        hBtn.MouseButton1Click:Connect(function()
			            ToggleFavorite(item)
			        end)
			        trackRowRefs[sid] = trackRowRefs[sid] or {}
			        table.insert(trackRowRefs[sid], {
			            row = row,
			            item = item,
			            idx = idx,
			            aLbl = aLbl,
			            tagBadge = tagBadge,
			            dlBtn = dlBtn,
			            defaultAuthor = tostring(item.author or "Strike Music"),
			        })
			    end
			    renderList = function()
			        trackRowRefs = {}
			        for _, ch in ipairs(listScroll:GetChildren()) do
			            if ch:IsA("Frame") then ch:Destroy() end
			        end
			        local items = (st.activeTab == "LIKES") and BuildLikesItems() or ((st.activeTab == "SAVED") and GetSavedItems() or searchResults)
			        currentQueue = items
			        UpdateTabsUI()
			        if #items == 0 then
			            loadMoreBtn.Visible = false
			            emptyLbl.Visible = true
			            if st.activeTab == "LIKES" then
			                emptyLbl.Text = "Aún no tienes canciones en Likes."
			            elseif st.activeTab == "SAVED" then
			                emptyLbl.Text = "No tienes canciones descargadas todavía. Usa ↓ para guardar MP3."
			            else
			                emptyLbl.Text = "Escribe una canción, enlace o toca BUSCAR para descubrir música."
			            end
			            return
			        end
			        emptyLbl.Visible = false
			        for idx, item in ipairs(items) do
			            createTrackRow(idx, item)
			        end
			        loadMoreBtn.Visible = (st.activeTab == "BUSCAR" and #items > 0)
			        loadMoreLbl.Text = st.isFetchingMore and "Cargando más canciones..." or "Cargar más canciones ↓"
			    end
			    local function ApiSearchFree(query)
			        local url = API_BASE .. "/search/youtube/free/" .. HttpService:UrlEncode(query)
			        local ok, res = pcall(function() return game:HttpGet(url) end)
			        if (not ok or type(res) ~= "string" or res == "") and requestAsync then
			            local okReq, reqRes = pcall(function() return requestAsync({ Url = url, Method = "GET" }) end)
			            res = okReq and type(reqRes) == "table" and (reqRes.Body or reqRes.body) or nil
			        end
			        if type(res) ~= "string" or res == "" then return nil end
			        local okJ, dec = pcall(function() return HttpService:JSONDecode(res) end)
			        if okJ and type(dec) == "table" and type(dec.results) == "table" then
			            return dec.results
			        end
			        return nil
			    end
			    local function formatApiBatch(results, onlyUndownloaded, shuffleOrder)
			        local out = {}
			        if type(results) == "table" then
			            for _, r in ipairs(results) do
			                if type(r) == "table" and r.id and r.type ~= "roblox" then
			                    local sid = tostring(r.id)
			                    if not st.seenIds[sid] then
			                        local lp = FindLocalMP3(sid)
			                        if (not onlyUndownloaded) or (lp == nil) then
			                            st.seenIds[sid] = true
			                            table.insert(out, {
			                                id = sid,
			                                name = tostring(r.name or sid),
			                                author = tostring(r.author or "YouTube Music"),
			                                dur = tostring(r.duration or ""),
			                                isRobloxId = false,
			                                path = lp,
			                            })
			                        end
			                    end
			                end
			            end
			        end
			        if shuffleOrder and #out > 1 then
			            for k = #out, 2, -1 do
			                local j = math.random(1, k)
			                out[k], out[j] = out[j], out[k]
			            end
			        end
			        return out
			    end
			    local function LoadMoreTracks()
			        if st.activeTab ~= "BUSCAR" or st.isFetchingMore then return end
			        st.isFetchingMore = true
			        local mySeq = st.searchSeq
			        loadMoreLbl.Text = "Cargando más canciones..."
			        loadMoreBtn.Visible = true
			        task.spawn(function()
			            local totalAdded = 0
			            local attempts = 0
			            while attempts < 3 and totalAdded == 0 and mySeq == st.searchSeq and st.activeTab == "BUSCAR" do
			                attempts += 1
			                st.page += 1
			                local nextQ = st.isRandomFeed and pickRandomTopic()
			                    or (st.activeQuery .. " " .. DISCOVER_SUFFIXES[((st.page - 2) % #DISCOVER_SUFFIXES) + 1])
			                local raw = ApiSearchFree(nextQ)
			                if mySeq ~= st.searchSeq then
			                    st.isFetchingMore = false
			                    return
			                end
			                local batch = formatApiBatch(raw, st.isRandomFeed, st.isRandomFeed)
			                for _, item in ipairs(batch) do
			                    table.insert(searchResults, item)
			                    if st.activeTab == "BUSCAR" then
			                        createTrackRow(#searchResults, item)
			                    end
			                    totalAdded += 1
			                end
			            end
			            if mySeq == st.searchSeq then
			                currentQueue = (st.activeTab == "BUSCAR") and searchResults or currentQueue
			                loadMoreLbl.Text = totalAdded > 0 and "Cargar más canciones ↓" or "Toca para cargar otras canciones ↓"
			                loadMoreBtn.Visible = (st.activeTab == "BUSCAR" and #searchResults > 0)
			            end
			            st.isFetchingMore = false
			        end)
			    end
			    local function RunSearch(rawQuery)
			        local q = tostring(rawQuery or ""):match("^%s*(.-)%s*$")
			        local rbxId = q:match("^rbxassetid://(%d+)$") or q:match("^(%d+)$")
			        if rbxId then
			            st.activeTab = "BUSCAR"
			            st.isRandomFeed = false
			            st.lastSearchText = q
			            local customItem = {
			                id = rbxId,
			                name = "Roblox Audio " .. rbxId,
			                author = "Sound ID",
			                dur = "",
			                isRobloxId = true,
			            }
			            searchResults = { customItem }
			            renderList()
			            PlayTrackItem(customItem, 1)
			            return
			        end
			        st.searchSeq += 1
			        local mySeq = st.searchSeq
			        st.activeTab = "BUSCAR"
			        st.isRandomFeed = (q == "")
			        st.lastSearchText = q
			        st.activeQuery = st.isRandomFeed and pickRandomTopic() or q
			        st.page = 1
			        st.isFetchingMore = false
			        st.seenIds = {}
			        listScroll.CanvasPosition = Vector2.new(0, 0)
			        emptyLbl.Visible = true
			        emptyLbl.Text = st.isRandomFeed and "Cargando canciones..." or ('Buscando "' .. st.activeQuery .. '"...')
			        loadMoreBtn.Visible = false
			        trackRowRefs = {}
			        for _, ch in ipairs(listScroll:GetChildren()) do
			            if ch:IsA("Frame") then ch:Destroy() end
			        end
			        UpdateTabsUI()
			        task.spawn(function()
			            local out = {}
			            if st.isRandomFeed then
			                for t = 1, 3 do
			                    local queryToRun = (t == 1) and st.activeQuery or pickRandomTopic()
			                    local raw = ApiSearchFree(queryToRun)
			                    if mySeq ~= st.searchSeq then return end
			                    local batch = formatApiBatch(raw, true, true)
			                    for _, it in ipairs(batch) do table.insert(out, it) end
			                    if #out >= 8 then break end
			                end
			            else
			                local raw = ApiSearchFree(st.activeQuery)
			                if mySeq ~= st.searchSeq then return end
			                out = formatApiBatch(raw, false, false)
			            end
			            searchResults = out
			            renderList()
			        end)
			    end
			    listScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
			        if st.activeTab ~= "BUSCAR" or st.isFetchingMore or #searchResults == 0 then return end
			        local maxY = math.max(0, listScroll.AbsoluteCanvasSize.Y - listScroll.AbsoluteWindowSize.Y)
			        if maxY > 5 and listScroll.CanvasPosition.Y >= maxY - 90 then
			            LoadMoreTracks()
			        end
			    end)
			    loadMoreBtn.MouseButton1Click:Connect(LoadMoreTracks)
			    tabBuscar.MouseButton1Click:Connect(function()
			        local q = tostring(searchBox.Text or ""):match("^%s*(.-)%s*$")
			        if q ~= "" and (q ~= st.lastSearchText or st.isRandomFeed) then
			            RunSearch(q)
			        elseif st.activeTab == "BUSCAR" then
			            searchBox.Text = ""
			            RunSearch("")
			        else
			            st.activeTab = "BUSCAR"
			            renderList()
			        end
			    end)
			    tabLikes.MouseButton1Click:Connect(function()
			        st.activeTab = "LIKES"
			        renderList()
			    end)
			    tabSaved.MouseButton1Click:Connect(function()
			        st.activeTab = "SAVED"
			        invalidateSavedCache()
			        renderList()
			    end)
			    searchBtn.MouseButton1Click:Connect(function()
			        RunSearch(searchBox.Text)
			    end)
			    searchBox.FocusLost:Connect(function(enterPressed)
			        if enterPressed then
			            RunSearch(searchBox.Text)
			        end
			    end)
			    shuffleBtn.MouseButton1Click:Connect(function()
			        st.shuffle = not st.shuffle
			        UpdateModeButtons()
			    end)
			    loopBtn.MouseButton1Click:Connect(function()
			        st.loop = not st.loop
			        musicSound.Looped = st.loop
			        UpdateModeButtons()
			    end)
			    playBtn.MouseButton1Click:Connect(function()
			        if st.currentSong then
			            local lp = st.currentSong.path or FindLocalMP3(st.currentSong.id)
			            local loadedThis = (st.currentSong.isRobloxId and musicSound.SoundId == ("rbxassetid://" .. tostring(st.currentSong.id)))
			                or (lp and musicSound:GetAttribute("StrikeTrackPath") == lp and musicSound.SoundId ~= "")
			            if loadedThis then
			                if musicSound.IsPlaying then
			                    musicSound:Pause()
			                else
			                    if _G._StrikeStopIntroSong then pcall(_G._StrikeStopIntroSong) end
			                    musicSound:Resume()
			                    if not musicSound.IsPlaying then musicSound:Play() end
			                end
			                UpdatePlayerCardUI()
			                renderList()
			            else
			                PlayTrackItem(st.currentSong, st.currentIdx)
			            end
			        elseif #currentQueue > 0 then
			            PlayTrackItem(currentQueue[1], 1)
			        end
			    end)
			    local function stepQueue(dir)
			        if #currentQueue == 0 then return end
			        local nextI
			        if st.shuffle and #currentQueue > 1 then
			            repeat
			                nextI = math.random(1, #currentQueue)
			            until nextI ~= st.currentIdx
			        else
			            nextI = ((math.max(1, st.currentIdx) - 1 + dir) % #currentQueue) + 1
			        end
			        PlayTrackItem(currentQueue[nextI], nextI)
			    end
			    prevBtn.MouseButton1Click:Connect(function() stepQueue(-1) end)
			    nextBtn.MouseButton1Click:Connect(function() stepQueue(1) end)
			    npDlBtn.MouseButton1Click:Connect(function()
			        if st.currentSong and not st.currentSong.isRobloxId then
			            DownloadTrackMP3(st.currentSong, false)
			        end
			    end)
			    npHeartBtn.MouseButton1Click:Connect(function()
			        if st.currentSong then ToggleFavorite(st.currentSong) end
			    end)
			    musicSound:GetPropertyChangedSignal("IsPlaying"):Connect(function()
			        UpdatePlayerCardUI()
			        if renderList then renderList() end
			    end)
			    musicSound.Ended:Connect(function()
			        if st.loop then
			            musicSound.TimePosition = 0
			            musicSound:Play()
			            UpdatePlayerCardUI()
			        elseif #currentQueue > 1 then
			            stepQueue(1)
			        else
			            UpdatePlayerCardUI()
			            renderList()
			        end
			    end)
			    local dragVol, dragProg = false, false
			    local function setVolFromX(px)
			        local r = math.clamp((px - volTrack.AbsolutePosition.X) / math.max(1, volTrack.AbsoluteSize.X), 0, 1)
			        musicSound.Volume = r
			        volFill.Size = UDim2.new(r, 0, 1, 0)
			        volKnob.Position = UDim2.new(r, 0, 0.5, 0)
			    end
			    volHit.InputBegan:Connect(function(i)
			        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			            dragVol = true
			            setVolFromX(i.Position.X)
			        end
			    end)
			    progHit.InputBegan:Connect(function(i)
			        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			            if musicSound.TimeLength > 0 then
			                dragProg = true
			                local r = math.clamp((i.Position.X - progTrack.AbsolutePosition.X) / math.max(1, progTrack.AbsoluteSize.X), 0, 0.999)
			                progFill.Size = UDim2.new(r, 0, 1, 0)
			                progKnob.Position = UDim2.new(r, 0, 0.5, 0)
			                musicSound.TimePosition = r * musicSound.TimeLength
			            end
			        end
			    end)
			    do
			        local uisCh = LocalUIS.InputChanged:Connect(function(i)
			            if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
			                if dragVol then
			                    setVolFromX(i.Position.X)
			                elseif dragProg and musicSound.TimeLength > 0 then
			                    local r = math.clamp((i.Position.X - progTrack.AbsolutePosition.X) / math.max(1, progTrack.AbsoluteSize.X), 0, 0.999)
			                    progFill.Size = UDim2.new(r, 0, 1, 0)
			                    progKnob.Position = UDim2.new(r, 0, 0.5, 0)
			                end
			            end
			        end)
			        local uisEnd = LocalUIS.InputEnded:Connect(function(i)
			            if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			                if dragProg and musicSound.TimeLength > 0 then
			                    local r = math.clamp((i.Position.X - progTrack.AbsolutePosition.X) / math.max(1, progTrack.AbsoluteSize.X), 0, 0.999)
			                    musicSound.TimePosition = r * musicSound.TimeLength
			                end
			                dragVol = false
			                dragProg = false
			            end
			        end)
			        screenGui.Destroying:Connect(function()
			            safeDisconnect(uisCh)
			            safeDisconnect(uisEnd)
			            safeDisconnect(dockConnPos)
			            safeDisconnect(dockConnAbs)
			            safeDisconnect(dockConnSize)
			        end)
			    end
			    task.spawn(function()
			        while screenGui and screenGui.Parent do
			            if frame.Visible then
			                liveBadge.Visible = musicSound.IsPlaying or (next(st.activeDownloads) ~= nil)
			                if not dragProg and musicSound and musicSound.TimeLength > 0 then
			                    local ratio = math.clamp(musicSound.TimePosition / musicSound.TimeLength, 0, 1)
			                    progFill.Size = UDim2.new(ratio, 0, 1, 0)
			                    progKnob.Position = UDim2.new(ratio, 0, 0.5, 0)
			                    npTime.Text = fmtSec(musicSound.TimePosition) .. " / " .. fmtSec(musicSound.TimeLength)
			                end
			            end
			            task.wait(0.2)
			        end
			    end)
			    closeBtn.MouseButton1Click:Connect(function()
			        frame.Visible = false
			        if onVisChange then pcall(onVisChange, false) end
			    end)
			    UpdateTabsUI()
			    UpdatePlayerCardUI()
			    RunSearch("")
			    bindMenuDock()
			    frame.Visible = true
			    task.defer(dockMusicToMenu)
			    if onVisChange then pcall(onVisChange, true) end
			    return {
			        open = function()
			            bindMenuDock()
			            frame.Visible = true
			            task.defer(dockMusicToMenu)
			            if onVisChange then pcall(onVisChange, true) end
			        end,
			        close = function()
			            frame.Visible = false
			            if onVisChange then pcall(onVisChange, false) end
			        end,
			        toggle = function()
			            local nextVis = not frame.Visible
			            if nextVis then bindMenuDock() end
			            frame.Visible = nextVis
			            if nextVis then task.defer(dockMusicToMenu) end
			            if onVisChange then pcall(onVisChange, frame.Visible) end
			        end,
			        isOpen = function()
			            return frame ~= nil and frame.Parent ~= nil and frame.Visible == true
			        end,
			        setTheme = function(col)
			            ApplyThemeToMusicUI(col)
			        end,
			    }
			end
			_G._StrikeCreateMusicPlayer = createStrikeSpatialMusicPlayer
		end
		strikeRunModule("module@StrikeMusic", fn32)
	end
	do
		local function fn32()
			local Players2 = game:GetService("Players")
			local RunService = game:GetService("RunService")
			local UserInputService2 = game:GetService("UserInputService")
			game:GetService("TweenService")
			local NetworkClient = nil
			pcall(function()
			    NetworkClient = game:GetService("NetworkClient")
			end)
			local function setOutgoingLimit(value)
			    if not NetworkClient then
			        return false
			    end
			    return pcall(function()
			        NetworkClient:SetOutgoingKBPSLimit(value)
			    end)
			end
			local flag19 = UserInputService2.TouchEnabled and not UserInputService2.KeyboardEnabled
			local currentCamera = workspace.CurrentCamera
			currentCamera = currentCamera and currentCamera.ViewportSize or Vector2.new(1280, 720)
			if flag19 then
				local flag20 = math.min(currentCamera.X, currentCamera.Y) < 600
			end
			local function fn33()
				return _G._StrikeAccent or Color3.fromRGB(235, 235, 235)
			end
			local function fn34(arg)
				local userInputType = arg.UserInputType
				return userInputType == Enum.UserInputType.Gamepad1 or userInputType == Enum.UserInputType.Gamepad2 or userInputType == Enum.UserInputType.Gamepad3 or userInputType == Enum.UserInputType.Gamepad4
			end
			Color3.fromRGB(15, 15, 19)
			Color3.fromRGB(27, 27, 33)
			Color3.fromRGB(22, 22, 27)
			Color3.fromRGB(46, 46, 52)
			Color3.fromRGB(150, 150, 160)
			Color3.fromRGB(238, 238, 242)
			_G._StrikeDuelLagger = _G._StrikeDuelLagger or { enabled = false, mode = "LOW", key = "T", scale = 1, minimized = false, locked = false }
			if not _G._StrikeDuelLagger.mode then
				_G._StrikeDuelLagger.mode = "LOW"
			end
			if not tonumber(_G._StrikeDuelLagger.scale) then
				_G._StrikeDuelLagger.scale = 1
			end
			_G._StrikeSpeedBypass = _G._StrikeSpeedBypass or { enabled = false, power = 100000, key = nil }
			if not tonumber(_G._StrikeSpeedBypass.power) then
				_G._StrikeSpeedBypass.power = 100000
			end
			_G._StrikeSpeedBypass.power = math.clamp(math.floor(_G._StrikeSpeedBypass.power), 10000, 150000)
			_G._StrikePingLagger = _G._StrikePingLagger or { enabled = false, speed = 100000, interval = 0.125, autoBrainrot = false, key = nil }
			_G._StrikeAntiAnti = _G._StrikeAntiAnti or { enabled = false, mode = "Normal", key = nil }
			_G._StrikePanelOpen = _G._StrikePanelOpen or {}
			_G._StrikePanelPos = _G._StrikePanelPos or {}
			local function fn35()
				local robloxReplicatedStorage = game:FindFirstChild("RobloxReplicatedStorage")
				if not robloxReplicatedStorage then
					pcall(function()
						robloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
					end)
				end
				if not robloxReplicatedStorage then
					return nil
				end
				for _, v94 in ipairs({ "SetPlayerBlockList", "UpdatePlayerBlockList", "SetBlockList", "UpdateBlockList" }) do
					local v95 = robloxReplicatedStorage:FindFirstChild(v94, true)
					if v95 and v95:IsA("RemoteEvent") then
						return v95
					end
				end
				for _, child in ipairs(robloxReplicatedStorage:GetDescendants()) do
					if child:IsA("RemoteEvent") and child.Name:lower():find("block", 1, true) then
						return child
					end
				end
				return nil
			end
			local function fn36(arg)
				local v94 = fn35()
				if not v94 then
					return false
				end
				return pcall(function()
					v94:FireServer(arg)
				end)
			end
			local tbl24 = { running = false, thread = nil, bomb = nil }
			local function fn37(arg, arg2)
				local tbl25 = {}
				local tbl26 = { {} }
				local v94 = tbl26[1]
				for i = 1, arg2 do
					local tbl27 = {}
					table.insert(v94, tbl27)
					v94 = tbl27
				end
				local floor2 = math.floor
				local n32 = arg or 100000
				for i = 1, floor2(n32 / (arg2 + 2)) do
					table.insert(tbl25, tbl26)
				end
				return tbl25
			end
			local function fn38(arg)
				local robloxReplicatedStorage = game:FindFirstChild("RobloxReplicatedStorage")
				local setPlayerBlockList = robloxReplicatedStorage and robloxReplicatedStorage:FindFirstChild("SetPlayerBlockList")
				if setPlayerBlockList then
					pcall(function()
						setPlayerBlockList:FireServer(arg)
					end)
				else
					fn36(arg)
				end
			end
			local function fn39()
				if not tbl24.running then
					return
				end
				tbl24.running = false
				if tbl24.thread then
					pcall(function()
						task.cancel(tbl24.thread)
					end)
					tbl24.thread = nil
				end
				tbl24.bomb = nil
				setOutgoingLimit(0)
			end
			local function fn40()
				if tbl24.running then
					return
				end
				tbl24.running = true
				setOutgoingLimit(math.huge)
				tbl24.bomb = fn37(math.clamp(tonumber(_G._StrikeSpeedBypass and _G._StrikeSpeedBypass.power) or 100000, 10000, 150000), 90)
				tbl24.thread = task.spawn(function()
					while tbl24.running do
						if tbl24.bomb then
							fn38(tbl24.bomb)
						end
						task.wait(0.12)
					end
				end)
			end
			_G._StrikeSpeedBypassApply = function(arg)
				if arg then
					fn40()
				else
					fn39()
				end
			end
			local flag20 = UserInputService2.KeyboardEnabled and UserInputService2.MouseEnabled and not UserInputService2.TouchEnabled
			local tbl25 = {
				ULTRA = { amt = 270, waitTime = 0.25 },
				HIGH = { amt = 210, waitTime = 0.3 },
				MID = { amt = 140, waitTime = 0.42 },
				LOW = { amt = 100, waitTime = 0.5 },
			}
			local tbl26 = {
				ULTRA = { power = 115, waitTime = 0.14 },
				HIGH = { power = 48, waitTime = 0.15 },
				MID = { power = 38, waitTime = 0.16 },
				LOW = { power = 28, waitTime = 0.18 },
			}
			local thread = nil
			local function fn41(arg)
				local tbl27 = {}
				local tbl28 = { {} }
				local v94 = tbl28[1]
				for i = 1, arg do
					local tbl29 = {}
					table.insert(v94, tbl29)
					v94 = tbl29
				end
				for i = 1, math.min(499999 / (arg + 2), 1500) do
					table.insert(tbl27, tbl28)
				end
				fn36(tbl27)
			end
			local function fn42(arg)
				local tbl27 = {}
				local tbl28 = { {} }
				local v94 = tbl28[1]
				for i = 1, 25 do
					local tbl29 = {}
					table.insert(v94, tbl29)
					v94 = tbl29
				end
				for i = 1, math.min(16000, arg * 60) do
					table.insert(tbl27, tbl28)
				end
				fn36(tbl27)
			end
			local function fn43()
				if thread then
					pcall(function()
						task.cancel(thread)
					end)
					thread = nil
				end
				setOutgoingLimit(0)
			end
			local function fn44()
				fn43()
				thread = task.spawn(function()
					while _G._StrikeDuelLagger.enabled do
						local mode = _G._StrikeDuelLagger.mode or "LOW"
						if flag20 then
							local low = tbl25[mode] or tbl25.LOW
							setOutgoingLimit(math.huge)
							fn41(math.max(1, math.floor(low.amt * math.clamp(tonumber(_G._StrikeDuelLagger.scale) or 1, 0.25, 4))))
							task.wait(low.waitTime)
						else
							local low = tbl26[mode] or tbl26.LOW
							setOutgoingLimit(80000)
							fn42(math.max(0.01, low.power * math.clamp(tonumber(_G._StrikeDuelLagger.scale) or 1, 0.25, 4)))
							task.wait(low.waitTime)
						end
					end
					thread = nil
				end)
			end
			_G._StrikeDuelLaggerApply = function(arg)
				if arg then
					fn44()
				else
					fn43()
				end
			end
			local tbl27 = { running = false, remote = nil }
			local flag21 = false
			local flag22 = false
			local function fn45()
				return fn35()
			end
			local function fn46(arg)
				local tbl28 = {}
				local tbl29 = { {} }
				local v94 = tbl29[1]
				for i = 1, 186 do
					local tbl30 = {}
					table.insert(v94, tbl30)
					v94 = tbl30
				end
				local min = math.min
				local floor2 = math.floor
				local n32 = arg or 100000
				for i = 1, min(floor2(n32 / 188), 10000) do
					table.insert(tbl28, tbl29)
				end
				return tbl28
			end
			local function fn47()
				local strikePingLagger = _G._StrikePingLagger
				local n32 = tonumber(strikePingLagger and strikePingLagger.interval) or 0.125
				while tbl27.running do
					if not (tbl27.remote and tbl27.remote.Parent) then
						tbl27.remote = fn45()
					end
					if tbl27.remote then
						setOutgoingLimit(0)
						pcall(function()
							settings().Network.IncomingReplicationLag = 0
						end)
						if pcall(function()
							tbl27.remote:FireServer(fn46(tonumber(strikePingLagger and strikePingLagger.speed) or 100000))
						end) then
							n32 = math.max(n32 * 0.995, 0.05)
						else
							n32 = math.min(n32 * 1.5, 0.5)
						end
						task.wait(n32)
						continue
					end
					setOutgoingLimit(1)
					pcall(function()
						settings().Network.IncomingReplicationLag = math.clamp((tonumber(strikePingLagger and strikePingLagger.speed) or 100000) / 500000, 0.05, 1)
					end)
					task.wait(math.clamp(tonumber(strikePingLagger and strikePingLagger.interval) or 0.125, 0.03, 2))
				end
				tbl27.running = false
			end
			local function fn48()
				if tbl27.running then
					return
				end
				tbl27.remote = fn45()
				tbl27.running = true
				task.spawn(fn47)
				return true
			end
			local function fn49()
				tbl27.running = false
				setOutgoingLimit(0)
				pcall(function()
					settings().Network.IncomingReplicationLag = 0
				end)
			end
			_G._StrikePingLaggerFlip = function(arg, arg2)
				local enabled = arg == true
				local strikePingLagger = _G._StrikePingLagger
				if arg2 then
					flag22 = flag21 and not enabled or false
				end
				strikePingLagger.enabled = enabled
				if enabled then
					if fn48() == false then
						strikePingLagger.enabled = false
					end
				else
					fn49()
				end
				if _G._StrikePingLaggerRefresh then
					pcall(_G._StrikePingLaggerRefresh)
				end
			end
			_G._StrikePingLaggerApply = function(arg)
				_G._StrikePingLaggerFlip(arg, false)
			end
			if _G._StrikePanelsRuntime and _G._StrikePanelsRuntime.Destroy then
			    pcall(_G._StrikePanelsRuntime.Destroy)
			end
			local panelGui = Instance.new("ScreenGui")
			panelGui.Name = "StrikePanelRoot"
			panelGui.Enabled = false
			panelGui.ResetOnSpawn = false
			panelGui.IgnoreGuiInset = true
			panelGui.DisplayOrder = 1000010
			panelGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			pcall(function()
			    panelGui.Parent = gethui and gethui() or game:GetService("CoreGui")
			end)
			if not panelGui.Parent then
			    panelGui.Parent = Players2.LocalPlayer:WaitForChild("PlayerGui")
			end
			local panelConnections = {}
			local panels = {}
			local panelOrder = { "duelLagger", "pingLagger", "speedBypass", "antiAnti" }
			local panelTitles = {
			    duelLagger = "Duel Lagger",
			    pingLagger = "Ping Lagger",
			    speedBypass = "Speed Bypass",
			    antiAnti = "Anti TP/Bat",
			}
			local panelHeights = {
			    duelLagger = 174,
			    pingLagger = 258,
			    speedBypass = 174,
			    antiAnti = 216,
			}
			local defaultPositions = {
			    duelLagger = UDim2.new(0, 24, 0.5, -94),
			    pingLagger = UDim2.new(0, 286, 0.5, -136),
			    speedBypass = UDim2.new(1, -548, 0.5, -94),
			    antiAnti = UDim2.new(1, -286, 0.5, -115),
			}
			if flag19 then
			    for _, key in ipairs(panelOrder) do
			        defaultPositions[key] = UDim2.new(0.5, -124, 0.5, -95)
			    end
			end
			local function clampPanelToViewport(frame)
			    local camera = workspace.CurrentCamera
			    local viewport = camera and camera.ViewportSize or Vector2.new(1280, 720)
			    local size = frame.AbsoluteSize
			    if size.X <= 0 or size.Y <= 0 then
			        size = Vector2.new(248, 190)
			    end
			    local position = frame.AbsolutePosition
			    local x = math.clamp(position.X, 6, math.max(6, viewport.X - size.X - 6))
			    local y = math.clamp(position.Y, 6, math.max(6, viewport.Y - size.Y - 6))
			    if math.abs(position.X - x) > 1 or math.abs(position.Y - y) > 1 then
			        frame.Position = UDim2.fromOffset(x, y)
			    end
			end
			local function track(connection)
			    panelConnections[#panelConnections + 1] = connection
			    return connection
			end
			local function accent()
			    return _G._StrikeAccent or Color3.fromRGB(165, 115, 255)
			end
			local panelBackgrounds = {}
			local function refreshPanelBackgrounds()
			    local source = tostring(_G._VezyBgImageId or "")
			    local assetId = source:match("[?&]id=(%d+)") or source:match("(%d+)") or ""
			    local visible = assetId ~= ""
			    local url = visible and ("rbxthumb://type=Asset&id=" .. assetId .. "&w=420&h=420") or ""
			    local transparency = 1 - math.clamp(tonumber(_G._VezyBgOpacity) or 1, 0, 1)
			    for image in pairs(panelBackgrounds) do
			        if not image.Parent then
			            panelBackgrounds[image] = nil
			        else
			            image.Image = url
			            if type(_G._StrikeApplyBgFocusRect) == "function" then
			                pcall(_G._StrikeApplyBgFocusRect, image, assetId, true)
			            end
			            image.ImageTransparency = transparency
			            image.Visible = visible
			        end
			    end
			    if type(_G._StrikeSyncE01Theme) == "function" then
			        pcall(_G._StrikeSyncE01Theme)
			    end
			end
			_G._StrikeRefreshPanelBackgrounds = refreshPanelBackgrounds
			local function configFor(key)
			    if key == "duelLagger" then
			        return _G._StrikeDuelLagger
			    elseif key == "pingLagger" then
			        return _G._StrikePingLagger
			    elseif key == "speedBypass" then
			        return _G._StrikeSpeedBypass
			    end
			    return _G._StrikeAntiAnti
			end
			local antiAntiConnection = nil
			local antiAntiLastSafe = nil
			local antiAntiRestore = nil
			local function applyAntiAnti()
			    local config = _G._StrikeAntiAnti
			    local enabled = config and config.enabled == true
			    if enabled then
			        if not antiAntiRestore then
			            antiAntiRestore = {
			                antiFling = _G._StrikeAntiFling,
			                antiTP = _G._StrikeAntiTPESP,
			                antiDie = _G._StrikeAntiDie,
			            }
			        end
			        _G._StrikeAntiFling = true
			        if type(_G._StrikeStartAntiFling) == "function" then
			            pcall(_G._StrikeStartAntiFling)
			        end
			        _G._StrikeAntiTPESP = true
			        _G._StrikeAntiDie = config.mode == "Strict" and true or antiAntiRestore.antiDie
			        if _G._StrikeAntiDie == true and type(_G.startAntiDie) == "function" then
			            pcall(_G.startAntiDie)
			        end
			        if antiAntiConnection then
			            antiAntiConnection:Disconnect()
			        end
			        antiAntiConnection = RunService.Heartbeat:Connect(function()
			            if _G._StrikeResetting == true then
			                antiAntiLastSafe = nil
			                return
			            end
			            local character = Players2.LocalPlayer.Character
			            local root = character and character:FindFirstChild("HumanoidRootPart")
			            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			            if not root or not humanoid or humanoid.Health <= 0 then
			                antiAntiLastSafe = nil
			                return
			            end
			            local isCarrying = false
			            if type(_G._CandyIsCarrying) == "function" then
			                local okCarry, resCarry = pcall(_G._CandyIsCarrying, character)
			                isCarrying = okCarry and resCarry == true
			            end
			            if isCarrying or _G._StrikeStealBusy == true then
			                if humanoid.FloorMaterial ~= Enum.Material.Air then
			                    antiAntiLastSafe = root.CFrame
			                end
			                return
			            end
			            if antiAntiLastSafe then
			                local threshold = config.mode == "Strict" and 45 or 120
			                if (root.Position - antiAntiLastSafe.Position).Magnitude > threshold then
			                    local curVel = root.AssemblyLinearVelocity
			                    root.CFrame = antiAntiLastSafe
			                    root.AssemblyLinearVelocity = Vector3.new(0, math.min(curVel.Y, 0), 0)
			                    root.AssemblyAngularVelocity = Vector3.zero
			                    return
			                end
			            end
			            if humanoid.FloorMaterial ~= Enum.Material.Air and root.AssemblyLinearVelocity.Magnitude < 90 then
			                antiAntiLastSafe = root.CFrame
			            end
			        end)
			    else
			        if antiAntiConnection then
			            antiAntiConnection:Disconnect()
			            antiAntiConnection = nil
			        end
			        antiAntiLastSafe = nil
			        if antiAntiRestore then
			            _G._StrikeAntiFling = antiAntiRestore.antiFling
			            if _G._StrikeAntiFling == true and type(_G._StrikeStartAntiFling) == "function" then
			                pcall(_G._StrikeStartAntiFling)
			            elseif _G._StrikeAntiFling ~= true and type(_G._StrikeStopAntiFling) == "function" then
			                pcall(_G._StrikeStopAntiFling)
			            end
			            _G._StrikeAntiTPESP = antiAntiRestore.antiTP
			            _G._StrikeAntiDie = antiAntiRestore.antiDie
			            if _G._StrikeAntiDie == true and type(_G.startAntiDie) == "function" then
			                pcall(_G.startAntiDie)
			            elseif _G._StrikeAntiDie ~= true and type(_G.stopAntiDie) == "function" then
			                pcall(_G.stopAntiDie)
			            end
			            antiAntiRestore = nil
			        end
			    end
			end
			_G._StrikeAntiAntiApply = applyAntiAnti
			local function applyFeature(key, enabled)
			    local config = configFor(key)
			    if not config then
			        return
			    end
			    config.enabled = enabled == true
			    if key == "duelLagger" and _G._StrikeDuelLaggerApply then
			        pcall(_G._StrikeDuelLaggerApply, config.enabled)
			    elseif key == "pingLagger" and _G._StrikePingLaggerFlip then
			        pcall(_G._StrikePingLaggerFlip, config.enabled, false)
			    elseif key == "speedBypass" and _G._StrikeSpeedBypassApply then
			        pcall(_G._StrikeSpeedBypassApply, config.enabled)
			    elseif key == "antiAnti" and _G._StrikeAntiAntiApply then
			        pcall(_G._StrikeAntiAntiApply)
			    end
			    if _G._StrikeSyncPanelBtn then
			        pcall(_G._StrikeSyncPanelBtn, key)
			    end
			    return config.enabled == true
			end
			_G._StrikePanelFeatureEnabled = function(key)
			    local config = configFor(key)
			    return config and config.enabled == true or false
			end
			_G._StrikeTogglePanelFeature = function(key, enabled)
			    local config = configFor(key)
			    if not config then
			        return false
			    end
			    if enabled == nil then
			        enabled = not config.enabled
			    end
			    local result = applyFeature(key, enabled == true)
			    local panel = panels[key]
			    if panel and panel.refresh then
			        panel.refresh()
			    end
			    return result
			end
			local capturingPanelKey = nil
			local function formatPanelKey(keyName)
			    if not keyName or keyName == "" or keyName == "Unknown" then
			        return "None"
			    end
			    local ok, kc = pcall(function()
			        return Enum.KeyCode[tostring(keyName)]
			    end)
			    if ok and kc and type(_G._StrikeKeyName) == "function" then
			        return _G._StrikeKeyName(kc)
			    end
			    return tostring(keyName)
			end
			local function makeRowFrame(parent, order)
			    local row = Instance.new("Frame")
			    row.Size = UDim2.new(1, -24, 0, 34)
			    row.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
			    row.BorderSizePixel = 0
			    row.LayoutOrder = order
			    row.ZIndex = 302
			    row.Parent = parent
			    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 10)
			    return row
			end
			local function makeRowLabel(row, caption)
			    local label = Instance.new("TextLabel")
			    label.Size = UDim2.new(0.56, -12, 1, 0)
			    label.Position = UDim2.fromOffset(12, 0)
			    label.BackgroundTransparency = 1
			    label.Text = caption
			    label.TextColor3 = Color3.fromRGB(220, 220, 228)
			    label.Font = Enum.Font.GothamMedium
			    label.TextSize = 12
			    label.TextXAlignment = Enum.TextXAlignment.Left
			    label.ZIndex = 303
			    label.Parent = row
			    return label
			end
			local function makePillButton(parent, caption, order, initialText, onClick)
			    local row = makeRowFrame(parent, order)
			    makeRowLabel(row, caption)
			    local pill = Instance.new("TextButton")
			    pill.Size = UDim2.new(0, 76, 0, 24)
			    pill.Position = UDim2.new(1, -82, 0.5, -12)
			    pill.BackgroundColor3 = accent()
			    pill.BorderSizePixel = 0
			    pill.AutoButtonColor = false
			    pill.Text = tostring(initialText)
			    pill.TextColor3 = Color3.fromRGB(10, 10, 14)
			    pill.Font = Enum.Font.GothamBold
			    pill.TextSize = 11
			    pill.ZIndex = 304
			    pill.Parent = row
			    Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 8)
			    track(pill.MouseButton1Click:Connect(function()
			        onClick(pill)
			    end))
			    return pill
			end
			local function makeNumberRow(parent, caption, order, getter, setter, minimum, maximum, isInteger)
			    local row = makeRowFrame(parent, order)
			    makeRowLabel(row, caption)
			    local box = Instance.new("TextBox")
			    box.Size = UDim2.new(0, 76, 0, 24)
			    box.Position = UDim2.new(1, -82, 0.5, -12)
			    box.BackgroundColor3 = accent()
			    box.BorderSizePixel = 0
			    box.ClearTextOnFocus = false
			    box.Text = tostring(getter())
			    box.TextColor3 = Color3.fromRGB(10, 10, 14)
			    box.Font = Enum.Font.GothamBold
			    box.TextSize = 11
			    box.ZIndex = 304
			    box.Parent = row
			    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)
			    track(box.FocusLost:Connect(function()
			        local value = tonumber(box.Text)
			        if value then
			            value = math.clamp(value, minimum, maximum)
			            if isInteger then
			                value = math.floor(value + 0.5)
			            end
			            setter(value)
			        end
			        box.Text = tostring(getter())
			        if _G.KRIXSaveNow then
			            pcall(_G.KRIXSaveNow)
			        end
			    end))
			    return box
			end
			local function installDrag(frame, handle, key)
			    local dragging = false
			    local dragInput
			    local startPosition
			    local startFrame
			    track(handle.InputBegan:Connect(function(input)
			        if _G._StrikeUILocked then
			            return
			        end
			        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			            dragging = true
			            dragInput = input
			            startPosition = input.Position
			            startFrame = frame.Position
			        end
			    end))
			    track(UserInputService2.InputChanged:Connect(function(input)
			        if not dragging then
			            return
			        end
			        if input.UserInputType == Enum.UserInputType.MouseMovement or input == dragInput then
			            local delta = input.Position - startPosition
			            frame.Position = UDim2.new(startFrame.X.Scale, startFrame.X.Offset + delta.X, startFrame.Y.Scale, startFrame.Y.Offset + delta.Y)
			        end
			    end))
			    track(UserInputService2.InputEnded:Connect(function(input)
			        if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.MouseButton1) then
			            dragging = false
			            dragInput = nil
			            local position = frame.Position
			            _G._StrikePanelPos[key] = { position.X.Scale, position.X.Offset, position.Y.Scale, position.Y.Offset }
			            if _G.KRIXSaveNow then
			                pcall(_G.KRIXSaveNow)
			            end
			        end
			    end))
			end
			local function createPanel(key)
			    local config = configFor(key)
			    local fullHeight = panelHeights[key] or 200
			    local isMinimized = config and config.minimized == true
			    local frame = Instance.new("Frame")
			    frame.Name = "StrikePanel_" .. key
			    frame.Size = UDim2.fromOffset(248, isMinimized and 42 or fullHeight)
			    frame.Position = defaultPositions[key]
			    frame.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
			    frame.BorderSizePixel = 0
			    frame.Visible = false
			    frame.Active = true
			    frame.ClipsDescendants = true
			    frame.ZIndex = 300
			    frame.Parent = panelGui
			    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 16)
			    local border = Instance.new("UIStroke", frame)
			    border.Color = Color3.fromRGB(32, 32, 40)
			    border.Thickness = 1
			    border.Transparency = 0.2
			    local savedPosition = _G._StrikePanelPos[key]
			    if type(savedPosition) == "table" and #savedPosition == 4 then
			        frame.Position = UDim2.new(savedPosition[1], savedPosition[2], savedPosition[3], savedPosition[4])
			    end
			    local header = Instance.new("Frame")
			    header.Size = UDim2.new(1, 0, 0, 40)
			    header.BackgroundTransparency = 1
			    header.BorderSizePixel = 0
			    header.Active = true
			    header.ZIndex = 301
			    header.Parent = frame
			    local minBtn = Instance.new("TextButton")
			    minBtn.Size = UDim2.fromOffset(24, 24)
			    minBtn.Position = UDim2.new(0, 12, 0.5, -12)
			    minBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
			    minBtn.BorderSizePixel = 0
			    minBtn.AutoButtonColor = false
			    minBtn.Text = isMinimized and "+" or "-"
			    minBtn.TextColor3 = accent()
			    minBtn.Font = Enum.Font.GothamBlack
			    minBtn.TextSize = 16
			    minBtn.ZIndex = 303
			    minBtn.Parent = header
			    Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 8)
			    local title = Instance.new("TextLabel")
			    title.Size = UDim2.new(1, -88, 1, 0)
			    title.Position = UDim2.fromOffset(44, 0)
			    title.BackgroundTransparency = 1
			    title.Text = panelTitles[key]
			    title.TextColor3 = Color3.fromRGB(245, 245, 248)
			    title.Font = Enum.Font.GothamBlack
			    title.TextSize = 14
			    title.TextXAlignment = Enum.TextXAlignment.Center
			    title.ZIndex = 302
			    title.Parent = header
			    local close = Instance.new("TextButton")
			    close.Size = UDim2.fromOffset(24, 24)
			    close.Position = UDim2.new(1, -36, 0.5, -12)
			    close.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
			    close.BorderSizePixel = 0
			    close.AutoButtonColor = false
			    close.Text = "x"
			    close.TextColor3 = Color3.fromRGB(220, 220, 228)
			    close.Font = Enum.Font.GothamBold
			    close.TextSize = 13
			    close.ZIndex = 303
			    close.Parent = header
			    Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)
			    local content = Instance.new("Frame")
			    content.Size = UDim2.new(1, 0, 1, -44)
			    content.Position = UDim2.fromOffset(0, 42)
			    content.BackgroundTransparency = 1
			    content.Visible = not isMinimized
			    content.ZIndex = 301
			    content.Parent = frame
			    local layout = Instance.new("UIListLayout", content)
			    layout.Padding = UDim.new(0, 8)
			    layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
			    layout.SortOrder = Enum.SortOrder.LayoutOrder
			    local enableBtn = Instance.new("TextButton")
			    enableBtn.Size = UDim2.new(1, -24, 0, 34)
			    enableBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
			    enableBtn.BorderSizePixel = 0
			    enableBtn.AutoButtonColor = false
			    enableBtn.Text = "Enable"
			    enableBtn.TextColor3 = Color3.fromRGB(155, 155, 165)
			    enableBtn.Font = Enum.Font.GothamBold
			    enableBtn.TextSize = 13
			    enableBtn.LayoutOrder = 1
			    enableBtn.ZIndex = 303
			    enableBtn.Parent = content
			    Instance.new("UICorner", enableBtn).CornerRadius = UDim.new(0, 10)
			    local enableStroke = Instance.new("UIStroke", enableBtn)
			    enableStroke.Color = Color3.fromRGB(36, 36, 44)
			    enableStroke.Thickness = 1
			    enableStroke.Transparency = 0.25
			    local accentPills = {}
			    local accentBoxes = {}
			    local duelModeButtons = {}
			    local modePill = nil
			    local autoBrainrotPill = nil
			    local antiBatPill = nil
			    local keyPill = nil
			    local powerBox = nil
			    local delayBox = nil
			    local function makeKeybindRow(order)
			        local pill = makePillButton(content, "Keybind", order, formatPanelKey(config and config.key), function(btn)
			            if capturingPanelKey == key then
			                capturingPanelKey = nil
			                btn.Text = formatPanelKey(config and config.key)
			                return
			            end
			            capturingPanelKey = key
			            btn.Text = "..."
			            if _G._StrikeBeginKeyCapture then
			                pcall(_G._StrikeBeginKeyCapture)
			            end
			            local conn
			            conn = UserInputService2.InputBegan:Connect(function(input)
			                if capturingPanelKey ~= key then
			                    conn:Disconnect()
			                    return
			                end
			                if input.UserInputType ~= Enum.UserInputType.Keyboard then
			                    return
			                end
			                local kc = input.KeyCode
			                if kc == Enum.KeyCode.Escape then
			                    capturingPanelKey = nil
			                    if _G._StrikeEndKeyCapture then
			                        pcall(_G._StrikeEndKeyCapture)
			                    end
			                    btn.Text = formatPanelKey(config and config.key)
			                    conn:Disconnect()
			                    return
			                end
			                if kc == Enum.KeyCode.Backspace or kc == Enum.KeyCode.Delete then
			                    config.key = nil
			                    capturingPanelKey = nil
			                    if _G._StrikeEndKeyCapture then
			                        pcall(_G._StrikeEndKeyCapture)
			                    end
			                    btn.Text = "None"
			                    conn:Disconnect()
			                    if _G.KRIXSaveNow then
			                        pcall(_G.KRIXSaveNow)
			                    end
			                    return
			                end
			                if kc == Enum.KeyCode.Unknown then
			                    return
			                end
			                if _G._AdaptKeybindSteal then
			                    pcall(_G._AdaptKeybindSteal, kc, "panel:" .. key)
			                end
			                config.key = kc.Name
			                capturingPanelKey = nil
			                if _G._StrikeEndKeyCapture then
			                    pcall(_G._StrikeEndKeyCapture)
			                end
			                btn.Text = formatPanelKey(config.key)
			                conn:Disconnect()
			                if _G.KRIXSaveNow then
			                    pcall(_G.KRIXSaveNow)
			                end
			            end)
			            track(conn)
			        end)
			        accentPills[#accentPills + 1] = pill
			        return pill
			    end
			    if key == "duelLagger" then
			        local segRow = Instance.new("Frame")
			        segRow.Size = UDim2.new(1, -24, 0, 34)
			        segRow.BackgroundTransparency = 1
			        segRow.BorderSizePixel = 0
			        segRow.LayoutOrder = 2
			        segRow.ZIndex = 302
			        segRow.Parent = content
			        local segLayout = Instance.new("UIListLayout", segRow)
			        segLayout.FillDirection = Enum.FillDirection.Horizontal
			        segLayout.Padding = UDim.new(0, 6)
			        segLayout.VerticalAlignment = Enum.VerticalAlignment.Center
			        segLayout.SortOrder = Enum.SortOrder.LayoutOrder
			        local modes = { "LOW", "MID", "HIGH", "ULTRA" }
			        for idx, modeName in ipairs(modes) do
			            local mBtn = Instance.new("TextButton")
			            mBtn.Size = UDim2.new(0.25, -4.5, 1, 0)
			            mBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
			            mBtn.BorderSizePixel = 0
			            mBtn.AutoButtonColor = false
			            mBtn.Text = modeName
			            mBtn.TextColor3 = Color3.fromRGB(155, 155, 165)
			            mBtn.Font = Enum.Font.GothamBold
			            mBtn.TextSize = 11
			            mBtn.LayoutOrder = idx
			            mBtn.ZIndex = 304
			            mBtn.Parent = segRow
			            Instance.new("UICorner", mBtn).CornerRadius = UDim.new(0, 10)
			            duelModeButtons[modeName] = mBtn
			            track(mBtn.MouseButton1Click:Connect(function()
			                config.mode = modeName
			                if config.enabled and _G._StrikeDuelLaggerApply then
			                    pcall(_G._StrikeDuelLaggerApply, false)
			                    pcall(_G._StrikeDuelLaggerApply, true)
			                end
			                if panels[key] and panels[key].refresh then
			                    panels[key].refresh()
			                end
			                if _G.KRIXSaveNow then
			                    pcall(_G.KRIXSaveNow)
			                end
			            end))
			        end
			        keyPill = makeKeybindRow(3)
			    elseif key == "pingLagger" then
			        powerBox = makeNumberRow(content, "Power", 2, function()
			            return math.floor(tonumber(config.speed) or 100000)
			        end, function(value)
			            config.speed = math.floor(value)
			        end, 1000, 500000, true)
			        accentBoxes[#accentBoxes + 1] = powerBox
			        delayBox = makeNumberRow(content, "Delay", 3, function()
			            return tonumber(config.interval) or 0.125
			        end, function(value)
			            config.interval = value
			            if config.enabled and _G._StrikePingLaggerFlip then
			                pcall(_G._StrikePingLaggerFlip, false, false)
			                pcall(_G._StrikePingLaggerFlip, true, false)
			            end
			        end, 0.03, 2, false)
			        accentBoxes[#accentBoxes + 1] = delayBox
			        autoBrainrotPill = makePillButton(content, "Auto Brainrot", 4, config.autoBrainrot and "ON" or "OFF", function()
			            config.autoBrainrot = not (config.autoBrainrot == true)
			            if panels[key] and panels[key].refresh then
			                panels[key].refresh()
			            end
			            if _G.KRIXSaveNow then
			                pcall(_G.KRIXSaveNow)
			            end
			        end)
			        accentPills[#accentPills + 1] = autoBrainrotPill
			        keyPill = makeKeybindRow(5)
			    elseif key == "speedBypass" then
			        powerBox = makeNumberRow(content, "Power", 2, function()
			            return math.floor(tonumber(config.power) or 100000)
			        end, function(value)
			            config.power = math.floor(value)
			            if config.enabled and _G._StrikeSpeedBypassApply then
			                pcall(_G._StrikeSpeedBypassApply, false)
			                pcall(_G._StrikeSpeedBypassApply, true)
			            end
			        end, 10000, 150000, true)
			        accentBoxes[#accentBoxes + 1] = powerBox
			        keyPill = makeKeybindRow(3)
			    else
			        modePill = makePillButton(content, "Mode", 2, tostring(config.mode or "Normal"), function()
			            config.mode = config.mode == "Normal" and "Strict" or "Normal"
			            if config.enabled and _G._StrikeAntiAntiApply then
			                pcall(_G._StrikeAntiAntiApply)
			            end
			            if panels[key] and panels[key].refresh then
			                panels[key].refresh()
			            end
			            if _G.KRIXSaveNow then
			                pcall(_G.KRIXSaveNow)
			            end
			        end)
			        accentPills[#accentPills + 1] = modePill
			        keyPill = makeKeybindRow(3)
			        local antiBatRow = makeRowFrame(content, 4)
			        makeRowLabel(antiBatRow, "Anti Bat")
			        local antiBatBtn = Instance.new("TextButton")
			        antiBatBtn.Size = UDim2.new(0, 76, 0, 24)
			        antiBatBtn.Position = UDim2.new(1, -82, 0.5, -12)
			        antiBatBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
			        antiBatBtn.BackgroundTransparency = 1
			        antiBatBtn.BorderSizePixel = 0
			        antiBatBtn.AutoButtonColor = false
			        antiBatBtn.Text = config.antiBat and "ON" or "OFF"
			        antiBatBtn.TextColor3 = Color3.fromRGB(150, 150, 160)
			        antiBatBtn.Font = Enum.Font.GothamBold
			        antiBatBtn.TextSize = 11
			        antiBatBtn.ZIndex = 304
			        antiBatBtn.Parent = antiBatRow
			        Instance.new("UICorner", antiBatBtn).CornerRadius = UDim.new(0, 8)
			        antiBatPill = antiBatBtn
			        track(antiBatBtn.MouseButton1Click:Connect(function()
			            config.antiBat = not (config.antiBat == true)
			            if config.antiBat then
			                _G._StrikeAntiTPESP = true
			            end
			            if panels[key] and panels[key].refresh then
			                panels[key].refresh()
			            end
			            if _G.KRIXSaveNow then
			                pcall(_G.KRIXSaveNow)
			            end
			        end))
			    end
			    local function refresh()
			        local activeAccent = accent()
			        local darkText = Color3.fromRGB(10, 10, 14)
			        minBtn.TextColor3 = activeAccent
			        minBtn.Text = (config and config.minimized == true) and "+" or "-"
			        content.Visible = not (config and config.minimized == true)
			        frame.Size = UDim2.fromOffset(248, (config and config.minimized == true) and 42 or fullHeight)
			        local enabled = config and config.enabled == true
			        enableBtn.Text = enabled and "Enabled" or "Enable"
			        enableBtn.BackgroundColor3 = enabled and activeAccent or Color3.fromRGB(20, 20, 26)
			        enableBtn.TextColor3 = enabled and darkText or Color3.fromRGB(155, 155, 165)
			        enableStroke.Color = enabled and activeAccent or Color3.fromRGB(36, 36, 44)
			        for _, pill in ipairs(accentPills) do
			            pill.BackgroundColor3 = activeAccent
			            pill.TextColor3 = darkText
			        end
			        for _, box in ipairs(accentBoxes) do
			            box.BackgroundColor3 = activeAccent
			            box.TextColor3 = darkText
			        end
			        if key == "duelLagger" then
			            local currentMode = tostring(config.mode or "LOW")
			            for modeName, mBtn in pairs(duelModeButtons) do
			                local selected = modeName == currentMode
			                mBtn.BackgroundColor3 = selected and activeAccent or Color3.fromRGB(20, 20, 26)
			                mBtn.TextColor3 = selected and darkText or Color3.fromRGB(155, 155, 165)
			            end
			        elseif key == "pingLagger" then
			            if powerBox and not powerBox:IsFocused() then
			                powerBox.Text = tostring(math.floor(tonumber(config.speed) or 100000))
			            end
			            if delayBox and not delayBox:IsFocused() then
			                delayBox.Text = tostring(tonumber(config.interval) or 0.125)
			            end
			            if autoBrainrotPill then
			                autoBrainrotPill.Text = (config.autoBrainrot == true) and "ON" or "OFF"
			            end
			        elseif key == "speedBypass" then
			            if powerBox and not powerBox:IsFocused() then
			                powerBox.Text = tostring(math.floor(tonumber(config.power) or 100000))
			            end
			        else
			            if modePill then
			                modePill.Text = tostring(config.mode or "Normal")
			            end
			            if antiBatPill then
			                local batOn = config.antiBat == true
			                antiBatPill.Text = batOn and "ON" or "OFF"
			                antiBatPill.BackgroundTransparency = batOn and 0 or 1
			                antiBatPill.BackgroundColor3 = batOn and activeAccent or Color3.fromRGB(20, 20, 26)
			                antiBatPill.TextColor3 = batOn and darkText or Color3.fromRGB(150, 150, 160)
			            end
			        end
			        if keyPill and capturingPanelKey ~= key then
			            keyPill.Text = formatPanelKey(config and config.key)
			        end
			    end
			    track(enableBtn.MouseButton1Click:Connect(function()
			        applyFeature(key, not (config and config.enabled == true))
			        refresh()
			        if _G.KRIXSaveNow then
			            pcall(_G.KRIXSaveNow)
			        end
			    end))
			    track(minBtn.MouseButton1Click:Connect(function()
			        if config then
			            config.minimized = not (config.minimized == true)
			        end
			        refresh()
			        if _G.KRIXSaveNow then
			            pcall(_G.KRIXSaveNow)
			        end
			    end))
			    track(close.MouseButton1Click:Connect(function()
			        _G._StrikePanelOpen[key] = false
			        frame.Visible = false
			        if _G._StrikeSyncPanelBtn then
			            pcall(_G._StrikeSyncPanelBtn, key)
			        end
			        if _G.KRIXSaveNow then
			            pcall(_G.KRIXSaveNow)
			        end
			    end))
			    installDrag(frame, header, key)
			    refresh()
			    panels[key] = { frame = frame, refresh = refresh }
			    return panels[key]
			end
			for _, key in ipairs(panelOrder) do
			    createPanel(key)
			end
			refreshPanelBackgrounds()
			track(UserInputService2.InputBegan:Connect(function(input, gameProcessed)
			    if gameProcessed or capturingPanelKey then
			        return
			    end
			    if _G._StrikeKeyCaptureActive and _G._StrikeKeyCaptureActive() then
			        return
			    end
			    if UserInputService2:GetFocusedTextBox() then
			        return
			    end
			    if input.UserInputType ~= Enum.UserInputType.Keyboard or input.KeyCode == Enum.KeyCode.Unknown then
			        return
			    end
			    for _, key in ipairs(panelOrder) do
			        local cfg = configFor(key)
			        if cfg and cfg.key and cfg.key == input.KeyCode.Name then
			            _G._StrikeTogglePanelFeature(key)
			        end
			    end
			end))
			_G._StrikeShowPanel = function(key, visible)
			    local panel = panels[key]
			    if not panel then
			        return false
			    end
			    _G._StrikePanelOpen[key] = false
			    panel.frame.Visible = false
			    panel.refresh()
			    if panel.frame.Visible then
			        task.defer(clampPanelToViewport, panel.frame)
			    end
			    if _G._StrikeSyncPanelBtn then
			        pcall(_G._StrikeSyncPanelBtn, key)
			    end
			    return true
			end
			_G._StrikeRevealPanels = function()
			    for _, key in ipairs(panelOrder) do
			        _G._StrikeShowPanel(key, _G._StrikePanelOpen[key] == true)
			    end
			end
			_G._StrikeDuelLaggerRefresh = panels.duelLagger.refresh
			_G._StrikeRefreshDuelLaggerKey = panels.duelLagger.refresh
			_G._StrikePingLaggerRefresh = panels.pingLagger.refresh
			_G._StrikeSpeedBypassRefresh = panels.speedBypass.refresh
			_G._StrikeAntiAntiRefresh = panels.antiAnti.refresh
			_G._StrikeRefreshAllPanelKeys = function()
			    for _, panel in pairs(panels) do
			        if panel and panel.refresh then
			            pcall(panel.refresh)
			        end
			    end
			end
			_G._StrikeRefreshPanelWindowColors = function()
			    _G._StrikeRefreshAllPanelKeys()
			    if _G._StrikeSyncPanelBtn then
			        for _, key in ipairs(panelOrder) do
			            pcall(_G._StrikeSyncPanelBtn, key)
			        end
			    end
			end
			_G._StrikeCollectPanels = function()
			    local result = {}
			    for _, key in ipairs(panelOrder) do
			        local panel = panels[key]
			        local position = panel.frame.Position
			        local config = configFor(key)
			        result[key] = {
			            open = _G._StrikePanelOpen[key] == true,
			            position = { position.X.Scale, position.X.Offset, position.Y.Scale, position.Y.Offset },
			            enabled = config and config.enabled == true,
			            minimized = config and config.minimized == true or false,
			            mode = config and config.mode or nil,
			            key = config and config.key or nil,
			            scale = config and config.scale or nil,
			            speed = config and config.speed or nil,
			            interval = config and config.interval or nil,
			            power = config and config.power or nil,
			            autoBrainrot = config and config.autoBrainrot == true or nil,
			            antiBat = config and config.antiBat == true or nil,
			        }
			    end
			    return result
			end
			_G._StrikeRestorePanels = function(saved)
			    if type(saved) ~= "table" then
			        return
			    end
			    for _, key in ipairs(panelOrder) do
			        local state = saved[key]
			        local panel = panels[key]
			        local config = configFor(key)
			        if type(state) == "table" and panel and config then
			            if type(state.position) == "table" and #state.position == 4 then
			                panel.frame.Position = UDim2.new(state.position[1], state.position[2], state.position[3], state.position[4])
			                _G._StrikePanelPos[key] = state.position
			            end
			            if state.minimized ~= nil then config.minimized = state.minimized == true end
			            if state.mode ~= nil then config.mode = state.mode end
			            if state.key ~= nil then config.key = state.key end
			            if tonumber(state.scale) then config.scale = tonumber(state.scale) end
			            if tonumber(state.speed) then config.speed = tonumber(state.speed) end
			            if tonumber(state.interval) then config.interval = tonumber(state.interval) end
			            if tonumber(state.power) then config.power = tonumber(state.power) end
			            if state.autoBrainrot ~= nil then config.autoBrainrot = state.autoBrainrot == true end
			            if state.antiBat ~= nil then
			                config.antiBat = state.antiBat == true
			                if config.antiBat then
			                    _G._StrikeAntiTPESP = true
			                end
			            end
			            if state.enabled ~= nil then applyFeature(key, state.enabled == true) end
			            _G._StrikeShowPanel(key, state.open == true)
			        end
			    end
			end
			local function destroyPanels()
			    pcall(fn39)
			    pcall(fn43)
			    pcall(fn49)
			    local antiWasEnabled = _G._StrikeAntiAnti and _G._StrikeAntiAnti.enabled == true
			    if antiWasEnabled then
			        _G._StrikeAntiAnti.enabled = false
			        pcall(applyAntiAnti)
			        _G._StrikeAntiAnti.enabled = true
			    end
			    for _, connection in ipairs(panelConnections) do
			        pcall(function()
			            connection:Disconnect()
			        end)
			    end
			    panelConnections = {}
			    if antiAntiConnection then
			        pcall(function()
			            antiAntiConnection:Disconnect()
			        end)
			        antiAntiConnection = nil
			    end
			    if panelGui then
			        pcall(function()
			            panelGui:Destroy()
			        end)
			    end
			    panelBackgrounds = {}
			    _G._StrikeRefreshPanelBackgrounds = nil
			    _G._StrikeTogglePanelFeature = nil
			    _G._StrikePanelFeatureEnabled = nil
			    _G._StrikePanelsRuntime = nil
			end
			_G._StrikeResetPanels = function()
			    if fn26() then
			        destroyPanels()
			        return
			    end
			    for _, key in ipairs(panelOrder) do
			        _G._StrikePanelOpen[key] = false
			        _G._StrikePanelPos[key] = nil
			        local panel = panels[key]
			        if panel then
			            panel.frame.Visible = false
			            panel.frame.Position = defaultPositions[key]
			            panel.refresh()
			        end
			    end
			    if _G._StrikeRefreshPanelBtns then
			        pcall(_G._StrikeRefreshPanelBtns)
			    end
			end
			track(UserInputService2.InputBegan:Connect(function(input, processed)
			    if processed or fn26() or UserInputService2:GetFocusedTextBox() then
			        return
			    end
			    for _, key in ipairs(panelOrder) do
			        local config = configFor(key)
			        local bound = config and config.key
			        if type(bound) == "string" and Enum.KeyCode[bound] and input.KeyCode == Enum.KeyCode[bound] then
			            applyFeature(key, not config.enabled)
			            panels[key].refresh()
			            break
			        end
			    end
			end))
			_G._StrikePanelsRuntime = { Destroy = destroyPanels }
			if type(_G._StrikePendingPanelRestore) == "table" then
			    local pending = _G._StrikePendingPanelRestore
			    _G._StrikePendingPanelRestore = nil
			    pcall(_G._StrikeRestorePanels, pending)
			end
			if type(_G._StrikePendingPanelToggle) == "table" then
			    local pending = _G._StrikePendingPanelToggle
			    _G._StrikePendingPanelToggle = nil
			    for key, enabled in pairs(pending) do
			        applyFeature(key, enabled == true)
			    end
			end
			for _, key in ipairs(panelOrder) do
			    local config = configFor(key)
			    if config and config.enabled then
			        applyFeature(key, true)
			    end
			end
			if _G._StrikeRefreshPanelBtns then
			    pcall(_G._StrikeRefreshPanelBtns)
			end
		end
		strikeRunModule("module@21458", fn32)
	end
end
do
	local function fn32()
		local PlayersSvc = game:GetService("Players")
		local MarketplaceSvc = game:GetService("MarketplaceService")
		local InsertSvc = game:GetService("InsertService")
		local lp = localPlayer
		if _G._StrikeCosmeticsRuntime and _G._StrikeCosmeticsRuntime.Destroy then
			pcall(_G._StrikeCosmeticsRuntime.Destroy)
		end
		local function safeDestroySkinObj(obj)
			if obj then
				pcall(function()
					obj:Destroy()
				end)
			end
		end
		_G.StrikeDisplaySkinState = _G.StrikeDisplaySkinState or { _skinApplyToken = 0, displaySkin = "Off", customSkinEnabled = false }
		local S = _G.StrikeDisplaySkinState
		if type(_G._StrikeDisplaySkin) == "string" and _G._StrikeDisplaySkin ~= "" and _G._StrikeDisplaySkin ~= "None" then
			S.displaySkin = _G._StrikeDisplaySkin
			S.customSkinEnabled = S.displaySkin ~= "Off"
		elseif _G._StrikeCustomSkin == true and type(_G._StrikeSkinColor) == "string" and _G._StrikeSkinColor ~= "" then
			S.displaySkin = _G._StrikeSkinColor
			S.customSkinEnabled = true
		else
			S.displaySkin = "Off"
			S.customSkinEnabled = false
		end
		local StrikeDisplaySkin = {}
		local STRIKE_DISPLAY_SKIN_ORDER = {
			"Off", "PURPLE", "BLUE", "RED", "BLACK", "GREEN", "WHITE",
			"BLEED 1", "BLEED 2", "BLEED 3", "BLEED 4", "BLEED 5", "BRUJO", "NAVIDAD",
		}
		local STRIKE_DISPLAY_SKIN_SETS = {
			NAVIDAD = { accessories = { 92378521480641 }, clothing = { 11752836582, 11372689045 }, color = Color3.fromRGB(220, 48, 56) },
			["BLEED 1"] = { accessories = { 306969564 },       shirtTemplate = "rbxassetid://10632503795",   pantsTemplate = "rbxassetid://123161592384863", headMesh = "rbxassetid://134079402",   headTexture = "rbxassetid://133940918", color = Color3.new(1, 1, 1) },
			["BLEED 2"] = { accessories = { 1744060292 },      shirtTemplate = "rbxassetid://11526718530",   pantsTemplate = "rbxassetid://93710523210027",  headMesh = "rbxassetid://134079402",   headTexture = "rbxassetid://133940918", color = Color3.new(1, 1, 1) },
			["BLEED 3"] = { accessories = { 112564966849233 }, shirtTemplate = "rbxassetid://11849088376",   pantsTemplate = "rbxassetid://16534673928",     headMesh = "rbxassetid://134079402",   headTexture = "rbxassetid://133940918", color = Color3.new(1, 1, 1) },
			["BLEED 4"] = { accessories = { 10159600649 },     shirtTemplate = "rbxassetid://9683332638",    pantsTemplate = "rbxassetid://93182020184041",  headMesh = "rbxassetid://134079402",   headTexture = "rbxassetid://133940918", color = Color3.new(1, 1, 1) },
			["BLEED 5"] = { accessories = { 8349240186 },      shirtTemplate = "rbxassetid://11926549070",   pantsTemplate = "rbxassetid://13189494471",     headMesh = "rbxassetid://16673245747", headTexture = nil,                       color = Color3.new(1, 1, 1) },
			BRUJO   = { accessories = { 76067749357172 }, clothing = { 103269443513306, 88270342307378 }, color = Color3.fromRGB(132, 74, 210) },
			PURPLE = { hats = "1744060292,439945661,1125510,1029025", hair = "", headless = true, accessories = { 1744060292, 439945661, 1125510, 1029025, 11748356, 8465506143, 11444217173 }, clothing = { 7424637509, 7689651773 }, color = Color3.fromRGB(200, 200, 200) },
			BLUE   = { hats = "74891470", hair = "16630147,6346833550,6594911228,6594919952,6823338112,7097747842", headless = true, accessories = { 74891470, 16630147, 6346833550, 6594911228, 6594919952, 6823338112, 7097747842 }, clothing = { 18423061209, 18423154566 }, color = Color3.fromRGB(55, 145, 255) },
			RED    = { hats = "215718515,439945661", hair = "7183785281", headless = true, accessories = { 215718515, 439945661, 7183785281 }, clothing = { 15998365201, 7689651773 }, color = Color3.fromRGB(235, 62, 72) },
			BLACK  = { hats = "10159600649,439946249,17798262442,92482095662016", hair = "139101716417676", headless = true, accessories = { 10159600649, 439946249, 17798262442, 92482095662016, 139101716417676, 12490213797 }, clothing = { 18766106994, 13925390578 }, color = Color3.fromRGB(24, 24, 30) },
			GREEN  = { hats = "553970961,1744060292", hair = "93268856876777", headless = true, accessories = { 553970961, 1744060292, 93268856876777 }, clothing = { 9478068776, 6348682339 }, color = Color3.fromRGB(62, 210, 112) },
			WHITE  = { hats = "74891470,215718515,439945661,1016143686,1744060292,10159600649,89012651581593,88365652378427", hair = "126447390530523", headless = true, accessories = { 74891470, 215718515, 439945661, 1016143686, 1744060292, 10159600649, 89012651581593, 126447390530523 }, clothing = { 88032876921227, 108259950755140 }, color = Color3.fromRGB(238, 238, 244) },
		}
		local STRIKE_DISPLAY_ASSET_PROPERTIES = {
			[1744060292]="HatAccessory",[439945661]="HatAccessory",[1125510]="HatAccessory",[1029025]="HatAccessory",[8465506143]="HatAccessory",[74891470]="HatAccessory",[215718515]="HatAccessory",[10159600649]="HatAccessory",[439946249]="HatAccessory",[17798262442]="HatAccessory",[92482095662016]="HatAccessory",[553970961]="HatAccessory",[1016143686]="HatAccessory",[89012651581593]="HatAccessory",[88365652378427]="HatAccessory",
			[16630147]="HairAccessory",[6346833550]="HairAccessory",[6594911228]="HairAccessory",[6594919952]="HairAccessory",[6823338112]="HairAccessory",[7097747842]="HairAccessory",[7183785281]="HairAccessory",[139101716417676]="HairAccessory",[93268856876777]="HairAccessory",[126447390530523]="HairAccessory",
			[11748356]="FaceAccessory",[12490213797]="FaceAccessory",[11444217173]="NeckAccessory",
			[7424637509]="Shirt",[18423061209]="Shirt",[15998365201]="Shirt",[18766106994]="Shirt",[9478068776]="Shirt",[88032876921227]="Shirt",
			[7689651773]="Pants",[18423154566]="Pants",[13925390578]="Pants",[6348682339]="Pants",[108259950755140]="Pants",
		}
		local STRIKE_ASSET_TYPE_TO_PROP = {
			[11] = "Shirt", [12] = "Pants", [2] = "GraphicTShirt",
			[8] = "HatAccessory", [41] = "HairAccessory", [42] = "FaceAccessory",
			[43] = "NeckAccessory", [44] = "ShouldersAccessory", [45] = "FrontAccessory",
			[46] = "BackAccessory", [47] = "WaistAccessory", [64] = "TShirtAccessory",
			[65] = "ShirtAccessory", [66] = "PantsAccessory", [67] = "JacketAccessory",
			[68] = "SweaterAccessory", [69] = "ShortsAccessory", [70] = "LeftShoeAccessory",
			[71] = "RightShoeAccessory", [72] = "DressSkirtAccessory",
		}
		local function resolveAssetProp(assetId)
			local numId = tonumber(assetId)
			if not numId then return nil end
			if STRIKE_DISPLAY_ASSET_PROPERTIES[numId] then return STRIKE_DISPLAY_ASSET_PROPERTIES[numId] end
			local ok, info = pcall(function()
				return MarketplaceSvc:GetProductInfo(numId, Enum.InfoType.Asset)
			end)
			local prop = ok and info and STRIKE_ASSET_TYPE_TO_PROP[tonumber(info.AssetTypeId)]
			if prop then STRIKE_DISPLAY_ASSET_PROPERTIES[numId] = prop end
			return prop
		end
		_G._StrikeSkinSets = STRIKE_DISPLAY_SKIN_SETS
		_G._StrikeSkinSetOrder = { "PURPLE", "BLUE", "RED", "BLACK", "GREEN", "WHITE", "BLEED 1", "BLEED 2", "BLEED 3", "BLEED 4", "BLEED 5", "BRUJO", "NAVIDAD" }
		_G._StrikeSkinColors = {}
		for setName, setInfo in pairs(STRIKE_DISPLAY_SKIN_SETS) do
			_G._StrikeSkinColors[setName] = setInfo.color or Color3.fromRGB(220, 220, 230)
		end
		_G._StrikeKnownSkinAssetProperties = STRIKE_DISPLAY_ASSET_PROPERTIES
		local origDesc = setmetatable({}, { __mode = "k" })
		local origOutfits = setmetatable({}, { __mode = "k" })
		local function isSkinItem(c)
			return c:IsA("Accessory") or c:IsA("Accoutrement") or c:IsA("Shirt") or c:IsA("Pants") or c:IsA("ShirtGraphic")
		end
		local function attachAcc(ch, hum, acc)
			local handle = acc:FindFirstChild("Handle", true)
			pcall(function() hum:AddAccessory(acc) end)
			if not acc.Parent then acc.Parent = ch end
			if not handle or not handle:IsA("BasePart") then return acc.Parent == ch end
			local hAtt = handle:FindFirstChildWhichIsA("Attachment")
			if not hAtt then return acc.Parent == ch end
			local tAtt
			for _, d in ipairs(ch:GetDescendants()) do
				if d:IsA("Attachment") and d.Name == hAtt.Name and not d:IsDescendantOf(acc) then
					tAtt = d
					break
				end
			end
			if tAtt and tAtt.Parent and tAtt.Parent:IsA("BasePart") then
				handle.Anchored = false
				handle.CanCollide = false
				handle.CanTouch = false
				handle.CanQuery = false
				handle.Massless = true
				handle.CFrame = tAtt.Parent.CFrame * tAtt.CFrame * hAtt.CFrame:Inverse()
				if not handle:FindFirstChild("StrikeAccessoryWeld") then
					local w = Instance.new("WeldConstraint", handle)
					w.Name = "StrikeAccessoryWeld"
					w.Part0 = tAtt.Parent
					w.Part1 = handle
				end
			end
			return acc.Parent == ch
		end
		local function applyDesc(hum, desc)
			for _, mName in ipairs({ "ApplyDescriptionClientServer", "ApplyDescriptionReset", "ApplyDescription" }) do
				local okM, method = pcall(function() return hum[mName] end)
				if okM and type(method) == "function" then
					local copy = desc:Clone()
					local ok = pcall(method, hum, copy)
					copy:Destroy()
					if ok then return true end
				end
			end
			return false
		end
		local function setHeadless(ch, on)
			local head = ch and ch:FindFirstChild("Head")
			if not head then return end
			local tr = on and 1 or 0
			head.Transparency = tr
			head.LocalTransparencyModifier = tr
			for _, c in ipairs(head:GetChildren()) do
				if c:IsA("Decal") or c:IsA("Texture") then
					c.Transparency = tr
				end
			end
		end
		local function addAsset(ch, hum, assetId)
			assetId = tonumber(assetId)
			if not assetId then return false end
			for _, c in ipairs(ch:GetChildren()) do
				local sid
				pcall(function() sid = tonumber(c.SourceAssetId) end)
				if sid == assetId or tonumber(c:GetAttribute("StrikeSkinAssetId")) == assetId then
					return true
				end
			end
			local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(assetId)) end)
			if not ok or type(objs) ~= "table" or #objs == 0 then
				local loaded
				pcall(function() loaded = InsertSvc:LoadAsset(assetId) end)
				objs = loaded and { loaded } or {}
			end
			local added = false
			for _, root in ipairs(objs) do
				local list = {}
				if root:IsA("Accessory") or root:IsA("Shirt") or root:IsA("Pants") or root:IsA("ShirtGraphic") then
					list[#list + 1] = root
				end
				for _, d in ipairs(root:GetDescendants()) do
					if d:IsA("Accessory") or d:IsA("Shirt") or d:IsA("Pants") or d:IsA("ShirtGraphic") then
						list[#list + 1] = d
					end
				end
				for _, src in ipairs(list) do
					local cl = src:Clone()
					cl:SetAttribute("StrikeCompleteSkin", true)
					cl:SetAttribute("StrikeSkinAssetId", assetId)
					if cl:IsA("Accessory") then
						if attachAcc(ch, hum, cl) then added = true end
					else
						for _, old in ipairs(ch:GetChildren()) do
							if old.ClassName == cl.ClassName and old:GetAttribute("StrikeCompleteSkin") then
								old:Destroy()
							end
						end
						cl.Parent = ch
						added = true
					end
				end
				safeDestroySkinObj(root)
			end
			return added
		end
		local function markAndColor(ch, setData)
			local setLookup = {}
			for _, id in ipairs(setData.accessories or {}) do setLookup[id] = true end
			for _, id in ipairs(setData.clothing or {}) do setLookup[id] = true end
			for _, c in ipairs(ch:GetChildren()) do
				if isSkinItem(c) then
					local id
					pcall(function() id = tonumber(c.SourceAssetId) end)
					if id and setLookup[id] then
						c:SetAttribute("StrikeCompleteSkin", true)
					end
				end
			end
			for _, d in ipairs(ch:GetDescendants()) do
				if d:IsA("BasePart") then
					local p = d
					while p and p ~= ch do
						if p:GetAttribute("StrikeCompleteSkin") then
							if setData.color then d.Color = setData.color end
							break
						end
						p = p.Parent
					end
				end
			end
		end
		local descClearProps = {
			"HatAccessory", "HairAccessory", "FaceAccessory", "NeckAccessory",
			"ShouldersAccessory", "FrontAccessory", "BackAccessory", "WaistAccessory",
			"ShirtAccessory", "PantsAccessory", "JacketAccessory", "SweaterAccessory",
			"ShortsAccessory", "TShirtAccessory", "DressSkirtAccessory",
		}
		local function buildSetDescription(setName)
			local setData = STRIKE_DISPLAY_SKIN_SETS[setName]
			if not setData then return nil end
			local desc
			pcall(function()
				local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
				if hum then desc = hum:GetAppliedDescription():Clone() end
			end)
			if not desc then
				pcall(function() desc = PlayersSvc:GetHumanoidDescriptionFromUserId(lp.UserId) end)
			end
			if not desc then desc = Instance.new("HumanoidDescription") end
			for _, prop in ipairs(descClearProps) do
				pcall(function() desc[prop] = "" end)
			end
			pcall(function()
				desc.Shirt = 0
				desc.Pants = 0
				desc.GraphicTShirt = 0
				desc.HatAccessory = setData.hats or ""
				desc.HairAccessory = setData.hair or ""
			end)
			for _, list in ipairs({ setData.accessories or {}, setData.clothing or {} }) do
				for _, id in ipairs(list) do
					local prop = resolveAssetProp(id)
					if prop == "Shirt" or prop == "Pants" or prop == "GraphicTShirt" then
						desc[prop] = tonumber(id)
					elseif prop then
						local old = tostring(desc[prop] or "")
						if not old:find(tostring(id), 1, true) then
							desc[prop] = old == "" and tostring(id) or (old .. "," .. tostring(id))
						end
					end
				end
			end
			return desc
		end
		_G._StrikeBuildSetDescription = buildSetDescription
		function StrikeDisplaySkin.apply(token)
			token = token or S._skinApplyToken
			local ch, setName = lp.Character, S.displaySkin
			if token ~= S._skinApplyToken or not ch or setName == "Off" or not S.customSkinEnabled then
				return
			end
			local hum = ch:FindFirstChildOfClass("Humanoid")
			local setData = STRIKE_DISPLAY_SKIN_SETS[setName]
			if not hum or not setData then return end
			if not origDesc[ch] then
				pcall(function() origDesc[ch] = hum:GetAppliedDescription():Clone() end)
			end
			if not origOutfits[ch] then
				local saved = {}
				for _, c in ipairs(ch:GetChildren()) do
					if isSkinItem(c) then
						local ok, cl = pcall(function() return c:Clone() end)
						if ok and cl then saved[#saved + 1] = cl end
					end
				end
				origOutfits[ch] = saved
			end
			local head = ch:FindFirstChild("Head")
			local hMesh = head and head:FindFirstChildOfClass("SpecialMesh")
			if hMesh and head:GetAttribute("StrikeOrigHeadMesh") ~= nil then
				hMesh.MeshId = head:GetAttribute("StrikeOrigHeadMesh")
				hMesh.TextureId = head:GetAttribute("StrikeOrigHeadTex") or ""
			end
			for _, c in ipairs(ch:GetChildren()) do
				if c:IsA("Accessory") or c:IsA("Accoutrement") then
					pcall(function() c:Destroy() end)
				end
			end
			local desc = buildSetDescription(setName) or Instance.new("HumanoidDescription")
			applyDesc(hum, desc)
			task.wait(0.18)
			if token ~= S._skinApplyToken then
				desc:Destroy()
				return
			end
			for _, id in ipairs(setData.accessories or {}) do addAsset(ch, hum, id) end
			for _, id in ipairs(setData.clothing or {}) do addAsset(ch, hum, id) end
			task.wait(0.35)
			if token ~= S._skinApplyToken then
				desc:Destroy()
				return
			end
			local srcModel
			pcall(function()
				srcModel = PlayersSvc:CreateHumanoidModelFromDescriptionAsync(desc, Enum.HumanoidRigType.R15)
			end)
			if srcModel then
				for _, c in ipairs(srcModel:GetChildren()) do
					if c:IsA("Accessory") then
						local cl = c:Clone()
						cl:SetAttribute("StrikeCompleteSkin", true)
						attachAcc(ch, hum, cl)
					elseif c:IsA("Shirt") or c:IsA("Pants") or c:IsA("ShirtGraphic") then
						for _, cur in ipairs(ch:GetChildren()) do
							if cur.ClassName == c.ClassName then safeDestroySkinObj(cur) end
						end
						local cl = c:Clone()
						cl:SetAttribute("StrikeCompleteSkin", true)
						cl.Parent = ch
					end
				end
				srcModel:Destroy()
			end
			desc:Destroy()
			markAndColor(ch, setData)
			if setData.shirtTemplate then
				for _, item in ipairs(ch:GetChildren()) do
					if item:IsA("Shirt") or item:IsA("Pants") then item:Destroy() end
				end
				local sh = Instance.new("Shirt", ch)
				sh.ShirtTemplate = setData.shirtTemplate
				sh:SetAttribute("StrikeCompleteSkin", true)
				local pn = Instance.new("Pants", ch)
				pn.PantsTemplate = setData.pantsTemplate
				pn:SetAttribute("StrikeCompleteSkin", true)
			end
			if setData.headMesh and hMesh then
				if head:GetAttribute("StrikeOrigHeadMesh") == nil then
					head:SetAttribute("StrikeOrigHeadMesh", hMesh.MeshId)
					head:SetAttribute("StrikeOrigHeadTex", hMesh.TextureId)
				end
				hMesh.MeshId = setData.headMesh
				hMesh.TextureId = setData.headTexture or ""
			end
			setHeadless(ch, setData.headless == true or _G._VlonEStandaloneHeadless == true)
		end
		function StrikeDisplaySkin.off()
			local ch = lp.Character
			if not ch then return end
			local hum = ch:FindFirstChildOfClass("Humanoid")
			local head = ch:FindFirstChild("Head")
			local hMesh = head and head:FindFirstChildOfClass("SpecialMesh")
			if hMesh and head:GetAttribute("StrikeOrigHeadMesh") ~= nil then
				hMesh.MeshId = head:GetAttribute("StrikeOrigHeadMesh")
				hMesh.TextureId = head:GetAttribute("StrikeOrigHeadTex") or ""
				head:SetAttribute("StrikeOrigHeadMesh", nil)
				head:SetAttribute("StrikeOrigHeadTex", nil)
			end
			for _, c in ipairs(ch:GetChildren()) do
				if c:GetAttribute("StrikeCompleteSkin") then safeDestroySkinObj(c) end
			end
			if hum and origDesc[ch] then
				applyDesc(hum, origDesc[ch]:Clone())
				task.wait(0.2)
			end
			if origOutfits[ch] then
				for _, c in ipairs(ch:GetChildren()) do
					if isSkinItem(c) then safeDestroySkinObj(c) end
				end
				for _, cl in ipairs(origOutfits[ch]) do
					local cp = cl:Clone()
					if cp:IsA("Accessory") and hum then
						attachAcc(ch, hum, cp)
					else
						cp.Parent = ch
					end
				end
			end
			setHeadless(ch, _G._VlonEStandaloneHeadless == true)
		end
		function StrikeDisplaySkin.setSkin(name, save)
			S._skinApplyToken = S._skinApplyToken + 1
			local tok = S._skinApplyToken
			local resolved = table.find(STRIKE_DISPLAY_SKIN_ORDER, name) and name or "Off"
			S.displaySkin = resolved
			_G._StrikeDisplaySkin = resolved
			if resolved == "Off" then
				S.customSkinEnabled = false
				_G._StrikeCustomSkin = false
				_G._StrikeCustomSkinStatus = "OFF"
				task.spawn(function() pcall(StrikeDisplaySkin.off) end)
			else
				S.customSkinEnabled = true
				_G._StrikeCustomSkin = true
				_G._StrikeSkinColor = resolved
				_G._StrikeCustomSkinStatus = "APPLIED"
				task.spawn(function() pcall(StrikeDisplaySkin.apply, tok) end)
			end
			if _G.StrikeDisplaySkinSelectorRefresh then
				pcall(_G.StrikeDisplaySkinSelectorRefresh, resolved)
			end
			if save then
				if _G.KRIXSaveNowInstant then pcall(_G.KRIXSaveNowInstant) end
				if _G.KRIXSaveNow then pcall(_G.KRIXSaveNow) end
			end
		end
		local charConn = lp.CharacterAdded:Connect(function(ch)
			task.wait(0.4)
			origDesc[ch] = nil
			origOutfits[ch] = nil
			if S.customSkinEnabled and S.displaySkin ~= "Off" then
				task.spawn(StrikeDisplaySkin.apply)
			end
		end)
		_G.StrikeDisplaySkin = StrikeDisplaySkin
		_G._StrikeSetCustomSkin = function(arg)
			if type(arg) == "string" then
				StrikeDisplaySkin.setSkin(arg == "None" and "Off" or arg, false)
			elseif arg == true then
				local target = (_G._StrikeDisplaySkin and _G._StrikeDisplaySkin ~= "Off" and _G._StrikeDisplaySkin ~= "None") and _G._StrikeDisplaySkin or (_G._StrikeSkinColor or "PURPLE")
				StrikeDisplaySkin.setSkin(target, false)
			else
				StrikeDisplaySkin.setSkin("Off", false)
			end
		end
		_G._StrikeCosmeticsRuntime = { Destroy = function()
			S._skinApplyToken = S._skinApplyToken + 1
			S.customSkinEnabled = false
			if charConn then
				pcall(function() charConn:Disconnect() end)
				charConn = nil
			end
			_G._StrikeCosmeticsRuntime = nil
		end }
		if S.customSkinEnabled and S.displaySkin ~= "Off" then
			task.defer(function()
				StrikeDisplaySkin.setSkin(S.displaySkin, false)
			end)
		else
			_G._StrikeCustomSkinStatus = "OFF"
		end
		if _G._StrikeRefreshSkinPreviewRig then
			task.defer(function() pcall(_G._StrikeRefreshSkinPreviewRig) end)
		end
	end
	strikeRunModule("module@22667", fn32)
end
do
	local function fn32()
		local InsertSvc = game:GetService("InsertService")
		local RunSvc = RunService
		local lp = localPlayer
		if _G._StrikeWeaponSkinsRuntime and _G._StrikeWeaponSkinsRuntime.Destroy then
			pcall(_G._StrikeWeaponSkinsRuntime.Destroy)
		end
		local SWORD_SKIN_ORDER = {
			"Off", "Default", "Abyss Blue", "Venom Green",
			"Royal Gold", "Velvet Rose", "Crimson Night", "RGB",
		}
		local LEGACY_SWORD_SET = {
			Default = true,
			["Abyss Blue"] = true,
			["Venom Green"] = true,
			["Royal Gold"] = true,
			["Velvet Rose"] = true,
			["Crimson Night"] = true,
			RGB = true,
		}
		local SWORD_SKIN_ASSET_ID = "rbxassetid://18566246244"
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
		local cachedSwordVisualPart = nil
		local swordAssetRetryAt = 0
		local function loadSwordAsset()
			if cachedSwordVisualPart then
				return true
			end
			if tick() < swordAssetRetryAt then
				return false
			end
			swordAssetRetryAt = tick() + 2
			pcall(function()
				local objects = game:GetObjects(SWORD_SKIN_ASSET_ID)
				if type(objects) ~= "table" or #objects == 0 then
					local loaded = InsertSvc:LoadAsset(18566246244)
					if loaded then
						objects = { loaded }
					end
				end
				if type(objects) == "table" and #objects > 0 then
					local model = objects[1]
					cachedSwordVisualPart = model:IsA("BasePart") and model or model:FindFirstChildWhichIsA("BasePart", true)
				end
			end)
			return cachedSwordVisualPart ~= nil
		end
		task.spawn(loadSwordAsset)
		local function isBatTool(tool)
			if not tool or not tool:IsA("Tool") then
				return false
			end
			local lower = tool.Name:lower()
			return lower:find("bat", 1, true) ~= nil or lower:find("slap", 1, true) ~= nil
		end
		local function setSwordPartColor(visual, col)
			if not visual or not col then
				return
			end
			visual.Color = col
			if visual:IsA("UnionOperation") then
				visual.UsePartColor = true
			end
			local sm = visual:FindFirstChildWhichIsA("SpecialMesh")
			if sm then
				sm.VertexColor = Vector3.new(col.R, col.G, col.B)
			end
		end
		local S = {
			sword = "Off",
			generation = 0,
			options = SWORD_SKIN_ORDER,
		}
		local records, connections, containers = {}, {}, {}
		local legacySkinConnections = {}
		local currentLegacySwordSkin = "Off"
		local stopped, elapsed = true, 0
		local function connect(signal, callback, list)
			local connection = signal:Connect(callback)
			table.insert(list or connections, connection)
			return connection
		end
		local function disconnect(list)
			for _, connection in ipairs(list) do
				pcall(function()
					connection:Disconnect()
				end)
			end
			table.clear(list)
		end
		local function owned(object)
			while object do
				if object:GetAttribute("StrikeWeaponSkin") then
					return true
				end
				if object:IsA("Tool") then
					break
				end
				object = object.Parent
			end
			return false
		end
		local function belongs(tool)
			return tool.Parent == lp.Character or tool.Parent == lp:FindFirstChildOfClass("Backpack")
		end
		local function handleOf(tool)
			local handle = tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart", true)
			if handle and handle:IsA("BasePart") and not owned(handle) then
				return handle
			end
			return nil
		end
		local function clearLegacySwordVisual(tool)
			if not tool then
				return
			end
			local conns = legacySkinConnections[tool]
			if conns then
				if type(conns) == "table" then
					for _, conn in ipairs(conns) do
						pcall(function()
							conn:Disconnect()
						end)
					end
				else
					pcall(function()
						conns:Disconnect()
					end)
				end
				legacySkinConnections[tool] = nil
			end
			for _, name in ipairs({ "StrikeMinecraftSword", "StrikeSwordAuraVisual" }) do
				local old = tool:FindFirstChild(name)
				if old then
					old:Destroy()
				end
			end
			local handle = tool:FindFirstChild("Handle")
			if handle and handle:GetAttribute("StrikeSwordOldTransparency") ~= nil then
				handle.Transparency = handle:GetAttribute("StrikeSwordOldTransparency")
				handle.LocalTransparencyModifier = handle:GetAttribute("StrikeSwordOldLocalTransparency") or 0
				handle:SetAttribute("StrikeSwordOldTransparency", nil)
				handle:SetAttribute("StrikeSwordOldLocalTransparency", nil)
			end
		end
		local function prepareLegacyHandle(tool)
			local handle = tool and tool:FindFirstChild("Handle")
			if not handle or not handle:IsA("BasePart") then
				return nil
			end
			if handle:GetAttribute("StrikeSwordOldTransparency") == nil then
				handle:SetAttribute("StrikeSwordOldTransparency", handle.Transparency)
				handle:SetAttribute("StrikeSwordOldLocalTransparency", handle.LocalTransparencyModifier)
			end
			return handle
		end
		local function applyAuraSwordVisual(tool, handle)
			if not cachedSwordVisualPart and not loadSwordAsset() then
				return false
			end
			local newVisual = cachedSwordVisualPart:Clone()
			newVisual.Transparency = 0
			newVisual.LocalTransparencyModifier = 0
			newVisual.Name = "StrikeSwordAuraVisual"
			newVisual:SetAttribute("StrikeWeaponSkin", true)
			newVisual.CanCollide = false
			newVisual.CanTouch = false
			newVisual.CanQuery = false
			newVisual.Massless = true
			newVisual.Anchored = false
			local tempModel = Instance.new("Model")
			newVisual.Parent = tempModel
			tempModel.PrimaryPart = newVisual
			pcall(function()
				tempModel:ScaleTo(SWORD_FINAL_SCALE)
			end)
			newVisual.Parent = nil
			tempModel:Destroy()
			if currentLegacySwordSkin == "RGB" then
				setSwordPartColor(newVisual, Color3.fromHSV((tick() % 3) / 3, 1, 1))
			elseif SWORD_COLORS[currentLegacySwordSkin] then
				setSwordPartColor(newVisual, SWORD_COLORS[currentLegacySwordSkin])
			end
			for _, child in ipairs(newVisual:GetChildren()) do
				if child:IsA("Weld") or child:IsA("WeldConstraint") then
					child:Destroy()
				end
			end
			for _, descendant in ipairs(newVisual:GetDescendants()) do
				if descendant:IsA("Sound") then
					descendant:Destroy()
				end
			end
			newVisual.CFrame = handle.CFrame * SWORD_POSITION_OFFSET * SWORD_ROTATION_OFFSET
			newVisual.Parent = tool
			local weld = Instance.new("WeldConstraint")
			weld.Part0 = handle
			weld.Part1 = newVisual
			weld.Parent = newVisual
			return true
		end
		local function applyLegacySwordSkin(tool)
			if currentLegacySwordSkin == "Off" or not isBatTool(tool) then
				return
			end
			clearLegacySwordVisual(tool)
			local handle = prepareLegacyHandle(tool)
			if not handle then
				return
			end
			local applied = applyAuraSwordVisual(tool, handle)
			if not applied then
				clearLegacySwordVisual(tool)
				return
			end
			handle.Transparency = 1
			handle.LocalTransparencyModifier = 1
			legacySkinConnections[tool] = {}
		end
		local function refreshLegacyContainers()
			local trackedTools = {}
			for tool in pairs(legacySkinConnections) do
				table.insert(trackedTools, tool)
			end
			for _, tool in ipairs(trackedTools) do
				clearLegacySwordVisual(tool)
			end
			local function refreshContainer(container)
				if not container then
					return
				end
				for _, tool in ipairs(container:GetChildren()) do
					if tool:IsA("Tool") then
						clearLegacySwordVisual(tool)
						if currentLegacySwordSkin ~= "Off" then
							applyLegacySwordSkin(tool)
						end
					end
				end
			end
			refreshContainer(lp.Character)
			refreshContainer(lp:FindFirstChildOfClass("Backpack"))
		end
		local function restore(record)
			record.restoring = true
			if record.visual then
				record.visual:Destroy()
				record.visual = nil
			end
			for object, properties in pairs(record.original) do
				if object.Parent then
					for key, value in pairs(properties) do
						pcall(function()
							object[key] = value
						end)
					end
				end
			end
			record.original, record.parts, record.key, record.handle = {}, {}, nil, nil
			record.restoring = false
		end
		local function refreshLegacy(record)
			local tool = record.tool
			local visual = tool:FindFirstChild("StrikeMinecraftSword") or tool:FindFirstChild("StrikeSwordAuraVisual")
			local handle = handleOf(tool)
			if currentLegacySwordSkin ~= "Off" and (not visual or record.legacyHandle ~= handle or not legacySkinConnections[tool]) then
				applyLegacySwordSkin(tool)
				record.legacyHandle = handle
				visual = tool:FindFirstChild("StrikeMinecraftSword") or tool:FindFirstChild("StrikeSwordAuraVisual")
			end
			record.legacyParts = {}
			if visual then
				if visual:IsA("BasePart") then
					table.insert(record.legacyParts, visual)
				end
				for _, part in ipairs(visual:GetDescendants()) do
					if part:IsA("BasePart") then
						table.insert(record.legacyParts, part)
					end
				end
			end
		end
		function S.Sync(tool)
			local record = records[tool]
			if stopped or not record or record.busy or not belongs(tool) then
				return
			end
			if record.visual then
				restore(record)
			end
			refreshLegacy(record)
		end
		local function watchTool(tool)
			if not isBatTool(tool) then
				return
			end
			if not records[tool] then
				local record = {
					tool = tool,
					original = {},
					parts = {},
					legacyParts = {},
					connections = {},
					retryAt = 0,
				}
				records[tool] = record
				local function changed()
					record.retryAt = 0
					task.defer(S.Sync, tool)
				end
				connect(tool.Equipped, changed, record.connections)
				connect(tool.Unequipped, changed, record.connections)
				connect(tool.DescendantAdded, function(object)
					if not owned(object) then
						changed()
					end
				end, record.connections)
			end
			S.Sync(tool)
		end
		local function watchContainer(container)
			if not container then
				return
			end
			if not containers[container] then
				containers[container] = true
				connect(container.ChildAdded, function(tool)
					task.defer(watchTool, tool)
				end)
			end
			for _, tool in ipairs(container:GetChildren()) do
				watchTool(tool)
			end
		end
		function S.Step()
			if stopped or fn26() then
				return
			end
			watchContainer(lp.Character)
			watchContainer(lp:FindFirstChildOfClass("Backpack"))
			for tool, record in pairs(records) do
				if not belongs(tool) then
					restore(record)
					disconnect(record.connections)
					records[tool] = nil
				end
			end
		end
		function S.Render()
			if stopped or fn26() then
				return
			end
			if currentLegacySwordSkin == "RGB" then
				local hsvColor = Color3.fromHSV((tick() % 3) / 3, 1, 1)
				local char = lp.Character
				local equippedTool = char and char:FindFirstChildOfClass("Tool")
				local auraVisual = equippedTool and equippedTool:FindFirstChild("StrikeSwordAuraVisual")
				if auraVisual and auraVisual:IsA("BasePart") then
					setSwordPartColor(auraVisual, hsvColor)
				end
				if _G._StrikeSwordSkinUpdateRGB then
					_G._StrikeSwordSkinUpdateRGB(hsvColor)
				end
			end
			for _, record in pairs(records) do
				for _, part in ipairs(record.legacyParts) do
					if part.Parent then
						part.Transparency, part.LocalTransparencyModifier = 0, 0
					end
				end
			end
		end
		function S.Start()
			if not stopped then
				S.Step()
				return
			end
			stopped = false
			connect(lp.CharacterAdded, function(character)
				watchContainer(character)
			end)
			connect(lp.ChildAdded, function(child)
				if child:IsA("Backpack") then
					watchContainer(child)
				end
			end)
			connect(RunSvc.Heartbeat, function(dt)
				elapsed = elapsed + dt
				if elapsed >= 0.5 then
					elapsed = 0
					S.Step()
				end
			end)
			connect(RunSvc.RenderStepped, S.Render)
			S.Step()
		end
		function S.Stop()
			stopped = true
			S.generation = S.generation + 1
			currentLegacySwordSkin = "Off"
			S.sword = "Off"
			disconnect(connections)
			local tracked = {}
			for tool in pairs(legacySkinConnections) do
				table.insert(tracked, tool)
			end
			for _, tool in ipairs(tracked) do
				clearLegacySwordVisual(tool)
			end
			for _, record in pairs(records) do
				restore(record)
				disconnect(record.connections)
			end
			table.clear(records)
			table.clear(containers)
		end
		function S.Set(choice, shouldSave)
			local valid = table.find(SWORD_SKIN_ORDER, choice) ~= nil
			local resolved = valid and choice or "Off"
			_G._StrikeSwordSkin = resolved
			if resolved ~= "Off" then
				_G._StrikeLastSwordSkin = resolved
			end
			S.generation = S.generation + 1
			S.sword = "Off"
			currentLegacySwordSkin = "Off"
			for _, record in pairs(records) do
				restore(record)
				record.legacyParts = {}
				record.retryAt = 0
			end
			refreshLegacyContainers()
			if LEGACY_SWORD_SET[resolved] then
				currentLegacySwordSkin = resolved
				refreshLegacyContainers()
			end
			if _G.StrikeSwordSkinSelectorRefresh then
				pcall(_G.StrikeSwordSkinSelectorRefresh, resolved)
			end
			if resolved == "Off" then
				S.Step()
			else
				S.Start()
			end
			if shouldSave then
				if _G.KRIXSaveNowInstant then
					pcall(_G.KRIXSaveNowInstant)
				end
				if _G.KRIXSaveNow then
					pcall(_G.KRIXSaveNow)
				end
			end
		end
		_G.StrikeWeaponSkins = S
		_G._StrikeWeaponSkinsRuntime = {
			Destroy = function()
				S.Stop()
				_G._StrikeWeaponSkinsRuntime = nil
			end,
		}
		local initialSword = (type(_G._StrikeSwordSkin) == "string" and table.find(SWORD_SKIN_ORDER, _G._StrikeSwordSkin)) and _G._StrikeSwordSkin or "Off"
		S.Set(initialSword, false)
	end
	strikeRunModule("module@22900_sword", fn32)
end
do
	local function fn32()
		local v94 = localPlayer
		local v95 = UserInputService
		if _G._StrikeSkinGalleryRuntime and _G._StrikeSkinGalleryRuntime.Destroy then
			pcall(_G._StrikeSkinGalleryRuntime.Destroy)
		end
		local tbl24 = {}
		local function fn33(arg, arg2)
			local connection = arg:Connect(arg2)
			tbl24[#tbl24 + 1] = connection
			return connection
		end
		local function fn34()
			local function fn35(arg, arg2, arg3)
				local instance = Instance.new(arg)
				local v96 = pairs
				local tbl25 = arg2 or {}
				for k, v97 in v96(tbl25) do
					instance[k] = v97
				end
				local v97 = ipairs
				arg3 = arg3 or {}
				for _, v98 in v97(arg3) do
					v98.Parent = instance
				end
				return instance
			end
			local function fn36(arg)
				return fn35("UICorner", { CornerRadius = UDim.new(0, arg) })
			end
			local function fn37(arg, arg2, arg3)
				return fn35("UIStroke", {
					Color = arg,
					Thickness = arg2 or 1,
					Transparency = arg3 or 0,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				})
			end
			local tweenInfo = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			local function fn38(arg, arg2, arg3)
				if typeof(arg) ~= "Instance" then
					return
				end
				TweenService:Create(arg, arg2, arg3):Play()
			end
			local color2 = Color3.fromRGB(254, 254, 254)
			local color3 = Color3.fromRGB(18, 18, 22)
			local color4 = Color3.fromRGB(32, 32, 32)
			local color5 = Color3.fromRGB(10, 10, 10)
			local color6 = Color3.fromRGB(28, 32, 34)
			local color7 = Color3.fromRGB(48, 52, 52)
			local color8 = Color3.fromRGB(0, 0, 0)
			local color9 = Color3.fromRGB(255, 255, 255)
			local color10 = Color3.fromRGB(150, 150, 155)
			local function fn39()
				local strikeAccent = _G._StrikeAccent
				return typeof(strikeAccent) == "Color3" and strikeAccent or color2
			end
			for _, v96 in ipairs({ game:GetService("CoreGui"), v94:FindFirstChild("PlayerGui") }) do
				if v96 then
					local strikeAvatarCatalog = v96:FindFirstChild("StrikeAvatarCatalog")
					if strikeAvatarCatalog then
						pcall(function()
							strikeAvatarCatalog:Destroy()
						end)
					end
				end
			end
			local ScreenGui = fn35("ScreenGui", {
				Name = "StrikeAvatarCatalog",
				ResetOnSpawn = false,
				IgnoreGuiInset = true,
				ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
				DisplayOrder = 1000020,
			})
			pcall(function()
				ScreenGui.Parent = gethui and gethui() or game:GetService("CoreGui")
			end)
			if not ScreenGui.Parent then
				ScreenGui.Parent = v94:WaitForChild("PlayerGui")
			end
			ScreenGui.Archivable = false
			pcall(function()
				ScreenGui:SetAttribute("_VlonEProtected", true)
			end)
			local flag19 = v95.TouchEnabled and not v95.KeyboardEnabled
			local n32 = flag19 and 424 or 616
			local n33 = flag19 and 456 or 632
			local n34 = flag19 and 122 or 184
			local n35 = flag19 and 184 or 272
			local n36 = flag19 and 2 or 5
			local n37 = flag19 and 3 or 6
			local Frame = fn35("Frame", {
				Parent = fn35("TextButton", {
					Parent = ScreenGui,
					Name = "CatalogBackdrop",
					Size = UDim2.fromScale(1, 1),
					BackgroundColor3 = Color3.fromRGB(0, 0, 0),
					BackgroundTransparency = 1,
					Text = "",
					AutoButtonColor = false,
					BorderSizePixel = 0,
					Visible = false,
					ZIndex = 200,
				}),
				Name = "CatalogPanel",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(n32, n33),
				BackgroundColor3 = color3,
				BorderSizePixel = 0,
				Active = true,
				ZIndex = 201,
			}, { fn36(14) })
			local v96 = fn37(fn39(), 1.2, 0.55)
			v96.Parent = Frame
			fn35("UIScale", { Parent = Frame, Scale = 1 })
			fn35("UIGradient", { Parent = Frame, Rotation = 35, Color = ColorSequence.new(color3, color4) })
			local Frame2 = fn35("Frame", {
				Parent = Frame,
				BackgroundTransparency = 1,
				Active = true,
				Position = UDim2.fromOffset(14, 8),
				Size = UDim2.new(1, -28, 0, 46),
				ZIndex = 202,
			})
			fn35("TextLabel", {
				Parent = Frame2,
				Size = UDim2.new(1, -40, 0, 22),
				Position = UDim2.fromOffset(0, 2),
				BackgroundTransparency = 1,
				Text = "AVATAR CATALOG",
				Font = Enum.Font.GothamBlack,
				TextSize = flag19 and 16 or 18,
				TextColor3 = color9,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 203,
			})
			local TextLabel = fn35("TextLabel", {
				Parent = Frame2,
				Size = UDim2.new(1, -40, 0, 12),
				Position = UDim2.fromOffset(0, 24),
				BackgroundTransparency = 1,
				Text = "PICK A SET",
				Font = Enum.Font.GothamBold,
				TextSize = 9,
				TextColor3 = fn39(),
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 203,
			})
			fn35("TextButton", {
				Parent = Frame2,
				Name = "CloseCatalog",
				BackgroundTransparency = 1,
				Text = "×",
				TextSize = 20,
				TextColor3 = color9,
				Font = Enum.Font.GothamMedium,
				AutoButtonColor = false,
				Position = UDim2.new(1, -30, 0, 2),
				Size = UDim2.fromOffset(30, 30),
				ZIndex = 204,
			})
			local ScrollingFrame = fn35("ScrollingFrame", {
				Parent = Frame,
				Name = "SetCards",
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Position = UDim2.fromOffset(14, 40),
				Size = UDim2.new(1, -32, 1, -72),
				CanvasSize = UDim2.new(),
				ScrollBarThickness = 0,
				ZIndex = 202,
			})
			fn35("UIPadding", {
				Parent = ScrollingFrame,
				PaddingTop = UDim.new(0, 5),
				PaddingBottom = UDim.new(0, 5),
				PaddingLeft = UDim.new(0, 4),
				PaddingRight = UDim.new(0, 4),
			})
			local UIGridLayout = fn35("UIGridLayout", {
				Parent = ScrollingFrame,
				CellSize = UDim2.fromOffset(n34, n35),
				CellPadding = UDim2.fromOffset(n36, n37),
				FillDirection = Enum.FillDirection.Horizontal,
				FillDirectionMaxCells = 3,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
			})
			UIGridLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				ScrollingFrame.CanvasSize = UDim2.fromOffset(0, UIGridLayout.AbsoluteContentSize.Y + 12)
			end)
			local tbl25 = {}
			local tbl26 = {}
			local strikeRefreshGalleryCards = nil
			local function fn40(parent, arg)
				parent.PrimaryPart = parent:FindFirstChild("HumanoidRootPart") or parent.PrimaryPart
				for _, descendant in ipairs(parent:GetDescendants()) do
					if descendant:IsA("BasePart") then
						descendant.CanCollide = false
						descendant.CastShadow = false
						if arg.color and descendant:FindFirstAncestorOfClass("Accessory") then
							descendant.Color = arg.color
						end
					elseif descendant:IsA("Script") or descendant:IsA("LocalScript") then
						descendant:Destroy()
					end
				end
				if arg.headless ~= false then
					local head = parent:FindFirstChild("Head")
					if head then
						head.Transparency = 1
						for _, child in ipairs(head:GetChildren()) do
							if child:IsA("Decal") or child:IsA("Texture") then
								child.Transparency = 1
							end
						end
					end
				end
				local korblox = arg.korblox or "Off"
				for _, v97 in ipairs({ { "Left", "Left Leg" }, { "Right", "Right Leg" } }) do
					if korblox == "Both" or korblox == v97[1] then
						local raVeKorbloxAssets = _G._RaVeKorbloxAssets and _G._RaVeKorbloxAssets[v97[2]]
						local v98 = raVeKorbloxAssets and parent:FindFirstChild(raVeKorbloxAssets.targetBodyPart)
						if v98 then
							for _, v99 in ipairs(raVeKorbloxAssets.partsToHide) do
								local v100 = parent:FindFirstChild(v99)
								if v100 and v100:IsA("BasePart") then
									v100.Transparency = 1
								end
							end
							local ok, result = pcall(function()
								return game:GetObjects(raVeKorbloxAssets.id)
							end)
							local v99 = ok and result and result[1]
							local isBasePart = v99 and (v99:IsA("BasePart") and v99 or v99:FindFirstChildWhichIsA("BasePart", true))
							if isBasePart then
								isBasePart.CanCollide = false
								isBasePart.CastShadow = false
								isBasePart.CFrame = v98.CFrame * (raVeKorbloxAssets.offset or CFrame.new())
								local weldConstraint = Instance.new("WeldConstraint")
								weldConstraint.Part0 = v98
								weldConstraint.Part1 = isBasePart
								weldConstraint.Parent = isBasePart
								isBasePart.Parent = parent
							end
							if v99 and v99 ~= isBasePart and v99.Parent ~= parent then
								pcall(function()
									v99:Destroy()
								end)
							end
						end
					end
				end
			end
			local function fn41(arg)
				local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")
				if not humanoidRootPart then
					return
				end
				for _, child in ipairs(arg:GetChildren()) do
					if child:IsA("Accessory") then
						pcall(function()
							local handle = child:FindFirstChild("Handle")
							if not (handle and handle:IsA("BasePart")) then
								return
							end
							if (handle.Position - humanoidRootPart.Position).Magnitude <= 6 then
								return
							end
							local attachment = handle:FindFirstChildWhichIsA("Attachment")
							local v97 = nil
							if attachment then
								v97 = nil
								for _, descendant in ipairs(arg:GetDescendants()) do
									if descendant:IsA("Attachment") and descendant.Name == attachment.Name and not descendant:IsDescendantOf(child) then
										v97 = descendant
										break
									else
										v97 = nil
									end
								end
							end
							local parent = v97 and v97.Parent
							if parent and parent:IsA("BasePart") then
								handle.CFrame = parent.CFrame * v97.CFrame * attachment.CFrame:Inverse()
							else
								local head = arg:FindFirstChild("Head")
								if head then
									handle.CFrame = head.CFrame
								end
							end
						end)
					end
				end
			end
			local function fn42(arg, arg2)
				task.spawn(function()
					local strikeBuildSetDescription = _G._StrikeBuildSetDescription and _G._StrikeBuildSetDescription(arg)
					if not strikeBuildSetDescription then
						arg2.loading.Text = "N/A"
						return
					end
					local v97 = nil
					if not pcall(function()
						v97 = Players:CreateHumanoidModelFromDescriptionAsync(strikeBuildSetDescription, Enum.HumanoidRigType.R15)
					end) or not v97 then
						pcall(function()
							v97 = Players:CreateHumanoidModelFromDescription(strikeBuildSetDescription, Enum.HumanoidRigType.R15)
						end)
					end
					pcall(function()
						strikeBuildSetDescription:Destroy()
					end)
					local flag20 = not v97
					if not flag20 then
						flag20 = not (v97:FindFirstChild("UpperTorso") or v97:FindFirstChild("Torso"))
					end
					if flag20 then
						if v97 then
							pcall(function()
								v97:Destroy()
							end)
						end
						arg2.loading.Text = "N/A"
						return
					end
					pcall(fn40, v97, _G._StrikeSkinSets[arg])
					v97.Parent = arg2.world
					task.wait()
					pcall(fn41, v97)
					for _, descendant in ipairs(v97:GetDescendants()) do
						if descendant:IsA("BasePart") then
							descendant.Anchored = true
						end
					end
					pcall(function()
						v97:PivotTo(CFrame.new())
					end)
					arg2.shot.rig = v97
					if arg2.preview then
						arg2.preview.Visible = false
					end
					arg2.loading.Visible = false
				end)
			end
			local function fn43(strikeSkinColor)
				_G._StrikeSkinColor = strikeSkinColor
				if _G._StrikeOnSetPicked then
					pcall(_G._StrikeOnSetPicked, strikeSkinColor)
				end
				if strikeRefreshGalleryCards then
					strikeRefreshGalleryCards()
				end
			end
			local v97 = ipairs
			local strikeSkinSetOrder = _G._StrikeSkinSetOrder or {}
			for k, v98 in v97(strikeSkinSetOrder) do
				local v99 = fn35("TextButton", {
					Parent = ScrollingFrame,
					Name = v98 .. "Preview",
					LayoutOrder = k,
					BackgroundColor3 = color5,
					BackgroundTransparency = 0,
					BorderSizePixel = 0,
					Text = "",
					AutoButtonColor = false,
					ZIndex = 203,
				}, { fn36(10) })
				local v100 = fn37(color6, 1, 0)
				v100.Parent = v99
				local ViewportFrame = fn35("ViewportFrame", {
					Parent = v99,
					Name = "AvatarPreview",
					BackgroundColor3 = color8,
					BackgroundTransparency = 0,
					BorderSizePixel = 0,
					Position = UDim2.fromOffset(7, 7),
					Size = UDim2.new(1, -14, 1, -34),
					Ambient = Color3.fromRGB(255, 255, 255),
					LightColor = Color3.fromRGB(255, 255, 255),
					LightDirection = Vector3.new(-0.25, -0.5, -0.83),
					ZIndex = 204,
				}, { fn36(6) })
				local setData = _G._StrikeSkinSets and _G._StrikeSkinSets[v98] or {}
				local previewId = tonumber(setData.previewId)
					or tonumber(setData.accessories and setData.accessories[1])
					or tonumber(setData.clothing and setData.clothing[1])
				local PreviewImage = fn35("ImageLabel", {
					Parent = ViewportFrame,
					Name = "AssetFallbackPreview",
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Image = previewId and ("rbxthumb://type=Asset&id=" .. tostring(previewId) .. "&w=420&h=420") or "",
					ImageTransparency = 0.12,
					ScaleType = Enum.ScaleType.Crop,
					Visible = previewId ~= nil,
					ZIndex = 204,
				}, { fn36(6) })
				local WorldModel = fn35("WorldModel", { Parent = ViewportFrame })
				local vector = Vector3.new
				local Camera = fn35("Camera", {
					Parent = ViewportFrame,
					FieldOfView = 42,
					CFrame = CFrame.lookAt(Vector3.new(0, 0.5, 9.6), vector(0, 0.5, 0)),
				})
				ViewportFrame.CurrentCamera = Camera
				local TextLabel2 = fn35("TextLabel", {
					Parent = ViewportFrame,
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Text = "LOADING",
					Font = Enum.Font.GothamBold,
					TextSize = 9,
					TextColor3 = color10,
					ZIndex = 205,
				})
				local TextLabel3 = fn35("TextLabel", {
					Parent = v99,
					Position = UDim2.new(0, 8, 1, -24),
					Size = UDim2.new(1, -18, 0, 19),
					BackgroundTransparency = 1,
					Text = v98,
					Font = Enum.Font.GothamBlack,
					TextSize = 10,
					TextColor3 = color10,
					TextXAlignment = Enum.TextXAlignment.Center,
					ZIndex = 204,
				})
				local tbl27 = { camera = Camera, rig = nil, phase = k * 0.47, distance = 9.6, current = 9.6, target = 9.6 }
				tbl26[#tbl26 + 1] = tbl27
				v99.Activated:Connect(function()
					fn43(v98)
				end)
				v99.MouseEnter:Connect(function()
					tbl27.target = tbl27.distance * 0.86
					if _G._StrikeSkinColor ~= v98 then
						fn38(v100, tweenInfo, { Color = color7, Transparency = 0 })
						fn38(TextLabel3, tweenInfo, { TextColor3 = color9 })
					end
				end)
				v99.MouseLeave:Connect(function()
					tbl27.target = tbl27.distance
					if strikeRefreshGalleryCards then
						strikeRefreshGalleryCards()
					end
				end)
				tbl25[v98] = {
					card = v99,
					stroke = v100,
					viewport = ViewportFrame,
					preview = PreviewImage,
					world = WorldModel,
					camera = Camera,
					label = TextLabel3,
					loading = TextLabel2,
					shot = tbl27,
				}
			end
			strikeRefreshGalleryCards = function()
				local v98 = fn39()
				v96.Color = v98
				TextLabel.TextColor3 = v98
				for k, v99 in pairs(tbl25) do
					local flag20 = k == _G._StrikeSkinColor
					fn38(v99.stroke, tweenInfo, { Color = flag20 and v98 or color6, Thickness = flag20 and 2 or 1, Transparency = 0 })
					fn38(v99.label, tweenInfo, { TextColor3 = flag20 and color9 or color10 })
				end
			end
			strikeRefreshGalleryCards()
			_G._StrikeRefreshGalleryCards = strikeRefreshGalleryCards
			for setName, card in pairs(tbl25) do
			    fn42(setName, card)
			end
			local backdrop = Frame.Parent
			local closeButton = Frame2:FindFirstChild("CloseCatalog")
			local function setOpen(open)
			    backdrop.Visible = open == true
			    if open then
			        strikeRefreshGalleryCards()
			        local scale = Frame:FindFirstChildOfClass("UIScale")
			        if scale then
			            scale.Scale = 0.94
			            fn38(scale, tweenInfo, { Scale = 1 })
			        end
			    end
			end
			if closeButton then
			    fn33(closeButton.Activated, function()
			        setOpen(false)
			    end)
			end
			fn33(backdrop.Activated, function()
			    setOpen(false)
			end)
			local dragging = false
			local dragStart = nil
			local startPosition = nil
			fn33(Frame2.InputBegan, function(input)
			    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			        dragging = true
			        dragStart = input.Position
			        startPosition = Frame.Position
			    end
			end)
			fn33(v95.InputChanged, function(input)
			    if not dragging or not dragStart or not startPosition then
			        return
			    end
			    if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
			        return
			    end
			    local delta = input.Position - dragStart
			    Frame.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
			end)
			fn33(v95.InputEnded, function(input)
			    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			        dragging = false
			    end
			end)
			fn33(RunService.RenderStepped, function(deltaTime)
			    local now = os.clock()
			    for _, shot in ipairs(tbl26) do
			        shot.current += (shot.target - shot.current) * math.clamp(deltaTime * 10, 0, 1)
			        local angle = now * 0.24 + shot.phase
			        shot.camera.CFrame = CFrame.lookAt(
			            Vector3.new(math.sin(angle) * shot.current, 0.5, math.cos(angle) * shot.current),
			            Vector3.new(0, 0.5, 0)
			        )
			    end
			end)
			_G._StrikeOpenSkinGallery = function()
			    setOpen(true)
			end
			_G._StrikeCloseSkinGallery = function()
			    setOpen(false)
			end
			_G._StrikeToggleSkinGallery = function()
			    setOpen(not backdrop.Visible)
			end
			_G._StrikeSkinGalleryGui = ScreenGui
		end
		fn34()
	_G._StrikeSkinGalleryRuntime = { Destroy = function()
		for _, v96 in ipairs(tbl24) do
			pcall(function()
				v96:Disconnect()
			end)
		end
		tbl24 = {}
		if _G._StrikeSkinGalleryGui then
			pcall(function()
				_G._StrikeSkinGalleryGui:Destroy()
			end)
			_G._StrikeSkinGalleryGui = nil
		end
		_G._StrikeOpenSkinGallery = nil
		_G._StrikeCloseSkinGallery = nil
		_G._StrikeToggleSkinGallery = nil
		_G._StrikeSkinGalleryRuntime = nil
	end }
	end
	strikeRunModule("module@23306", fn32)
end
do
    if _G._StrikeCompatibilityRuntime and type(_G._StrikeCompatibilityRuntime.Destroy) == "function" then
        pcall(_G._StrikeCompatibilityRuntime.Destroy)
    end
    local Players3 = game:GetService("Players")
    local RunService3 = game:GetService("RunService")
    local ContentProvider3 = game:GetService("ContentProvider")
    local LocalPlayer3 = Players3.LocalPlayer
    local hotfixConnections = {}
    local hotfixInstances = {}
    local destroyed = false
    local function keepConnection(connection)
        if connection then
            hotfixConnections[#hotfixConnections + 1] = connection
        end
        return connection
    end
    local function keepInstance(instance)
        if instance then
            hotfixInstances[#hotfixInstances + 1] = instance
        end
        return instance
    end
    local function disconnect(connection)
        if connection then
            pcall(function()
                connection:Disconnect()
            end)
        end
    end
    local function mountScreenGui(gui)
        gui.ResetOnSpawn = false
        gui.IgnoreGuiInset = true
        gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        pcall(function()
            if type(gethui) == "function" then
                gui.Parent = gethui()
            end
        end)
        if not gui.Parent then
            pcall(function()
                gui.Parent = game:GetService("CoreGui")
            end)
        end
        if not gui.Parent then
            gui.Parent = LocalPlayer3:WaitForChild("PlayerGui")
        end
        return gui
    end
    local knownBackgroundIds = {
        ["74156462832327"] = true,
        ["117401573285993"] = true,
        ["137295063929020"] = true,
        ["85695271150518"] = true,
        ["88423129151310"] = true,
        ["122904965777718"] = true,
    }
    local function cleanAssetId(value)
        local source = tostring(value or "")
        local id = source:match("[?&]id=(%d+)") or source:match("(%d+)") or ""
        return tonumber(id) and id or ""
    end
    local function thumbnailUrl(id)
        return "rbxthumb://type=Asset&id=" .. id .. "&w=420&h=420"
    end
    local function setImageObject(imageObject, id)
        if not imageObject or not imageObject.Parent then
            return false
        end
        id = cleanAssetId(id)
        if id == "" then
            imageObject.Image = ""
            imageObject.Visible = false
            return false
        end
        imageObject.Visible = true
        imageObject.Image = thumbnailUrl(id)
        if type(_G._StrikeApplyBgFocusRect) == "function" then
            pcall(_G._StrikeApplyBgFocusRect, imageObject, id, imageObject ~= _G._VezyBgImageRef)
        end
        task.spawn(function()
            pcall(function()
                ContentProvider3:PreloadAsync({ imageObject })
            end)
        end)
        return true
    end
    _G.VezySetBgImage = function(value)
        local image = _G._VezyBgImageRef
        if not image or not image.Parent then
            return false
        end
        local id = cleanAssetId(value)
        if id == "" then
            _G._VezyBgImageId = ""
            image.Image = ""
            if type(_G._StrikeApplyBgFocusRect) == "function" then
                pcall(_G._StrikeApplyBgFocusRect, image, "", false)
            end
            image.Visible = false
            if type(_G._StrikeRefreshPanelBackgrounds) == "function" then
                pcall(_G._StrikeRefreshPanelBackgrounds)
            end
            if type(_G._StrikeSyncAccentToBg) == "function" then
                pcall(_G._StrikeSyncAccentToBg)
            end
            return true
        end
        _G._VezyBgImageId = id
        image.ImageColor3 = Color3.fromRGB(255, 255, 255)
        image.ImageTransparency = 1 - math.clamp(tonumber(_G._VezyBgOpacity) or 1, 0, 1)
        local applied = setImageObject(image, id)
        if type(_G._StrikeRefreshPanelBackgrounds) == "function" then
            pcall(_G._StrikeRefreshPanelBackgrounds)
        end
        if type(_G._StrikeSyncAccentToBg) == "function" then
            pcall(_G._StrikeSyncAccentToBg)
        end
        return applied
    end
    _G.VezySetBgOpacity = function(value)
        _G._VezyBgOpacity = math.clamp(tonumber(value) or 1, 0, 1)
        local image = _G._VezyBgImageRef
        if image then
            image.ImageTransparency = 1 - _G._VezyBgOpacity
        end
        if type(_G._StrikeRefreshPanelBackgrounds) == "function" then
            pcall(_G._StrikeRefreshPanelBackgrounds)
        end
    end
    task.defer(function()
        if destroyed then
            return
        end
        local gui = _G.StrikeOuterRef and _G.StrikeOuterRef:FindFirstAncestorOfClass("ScreenGui")
        if gui then
            for _, descendant in ipairs(gui:GetDescendants()) do
                if descendant:IsA("ImageButton") or descendant:IsA("ImageLabel") then
                    local id = cleanAssetId(descendant.Image)
                    if knownBackgroundIds[id] then
                        setImageObject(descendant, id)
                    end
                end
            end
        end
        if _G._VezyBgImageId and _G._VezyBgImageId ~= "" then
            _G.VezySetBgImage(_G._VezyBgImageId)
        end
    end)
    if type(_G._AdaptSkyPresets) == "table" then
        local presets = _G._AdaptSkyPresets
        presets["Purple Dream"] = presets["Purple Dream"] or presets.Amethyst or presets.Crimson
        presets["Purple Nebula"] = presets["Purple Nebula"] or presets.Galaxy or presets.Amethyst
        presets["Frosted Sky"] = presets["Frosted Sky"] or presets.Arctic or presets["Frost Moon"]
        presets["Crimson Sky"] = presets["Crimson Sky"] or presets.Crimson or presets["Blood Moon"]
        presets["Neon Storm"] = presets["Neon Storm"] or presets["Solar Eclipse"] or presets.Cyber
    end
    if _G._StrikeSpeedESPRuntime and type(_G._StrikeSpeedESPRuntime.Destroy) == "function" then
        pcall(_G._StrikeSpeedESPRuntime.Destroy)
    end
    local speedRuntime = { connections = {}, labels = {}, samples = setmetatable({}, { __mode = "k" }) }
    local speedColor = _G._StrikeAccent or Color3.fromRGB(255, 255, 255)
    local function createSpeedLabel(player)
        local character = player.Character
        local head = character and character:FindFirstChild("Head")
        if not head then
            return nil
        end
        local localPlayer = player == LocalPlayer3
        local billboardName = localPlayer and "StrikeHeadBB" or "StrikeSpeedBB"
        local billboard = head:FindFirstChild(billboardName)
        if not billboard or not billboard:IsA("BillboardGui") then
            if billboard then
                billboard:Destroy()
            end
            billboard = Instance.new("BillboardGui")
            billboard.Name = billboardName
            billboard.AlwaysOnTop = true
            billboard.LightInfluence = 0
            billboard.MaxDistance = 500
            billboard.Adornee = head
            billboard.Parent = head
        end
        billboard.Size = localPlayer and UDim2.fromOffset(190, 70) or UDim2.fromOffset(120, 32)
        billboard.StudsOffset = Vector3.new(0, localPlayer and 3.05 or 2.6, 0)
        if localPlayer then
            local titleLabel = billboard:FindFirstChild("Title")
            if not titleLabel or not titleLabel:IsA("TextLabel") then
                if titleLabel then
                    titleLabel:Destroy()
                end
                titleLabel = Instance.new("TextLabel")
                titleLabel.Name = "Title"
                titleLabel.BackgroundTransparency = 1
                titleLabel.Text = "STRIKE DUELS"
                titleLabel.Font = Enum.Font.GothamBlack
                titleLabel.TextScaled = true
                titleLabel.TextStrokeTransparency = 0
                titleLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                local titleConstraint = Instance.new("UITextSizeConstraint", titleLabel)
                titleConstraint.MinTextSize = 6
                titleConstraint.MaxTextSize = 16
                titleLabel.Parent = billboard
            end
            local existingTitleConstraint = titleLabel:FindFirstChildOfClass("UITextSizeConstraint")
            if existingTitleConstraint then
                existingTitleConstraint.MinTextSize = 6
                existingTitleConstraint.MaxTextSize = 16
            end
            titleLabel.Size = UDim2.new(1, 0, 0.35, 0)
            titleLabel.Position = UDim2.new(0, 0, 0, 0)
            titleLabel.TextColor3 = _G._StrikeAccent or speedColor
            local discordLabel = billboard:FindFirstChild("Discord")
            if not discordLabel or not discordLabel:IsA("TextLabel") then
                if discordLabel then
                    discordLabel:Destroy()
                end
                discordLabel = Instance.new("TextLabel")
                discordLabel.Name = "Discord"
                discordLabel.BackgroundTransparency = 1
                discordLabel.Text = "discord.gg/78Kbb4F9Xd"
                discordLabel.Font = Enum.Font.GothamBlack
                discordLabel.TextScaled = true
                discordLabel.TextStrokeTransparency = 0
                discordLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                local discordConstraint = Instance.new("UITextSizeConstraint", discordLabel)
                discordConstraint.MinTextSize = 5
                discordConstraint.MaxTextSize = 11
                discordLabel.Parent = billboard
            end
            local existingDiscordConstraint = discordLabel:FindFirstChildOfClass("UITextSizeConstraint")
            if existingDiscordConstraint then
                existingDiscordConstraint.MinTextSize = 5
                existingDiscordConstraint.MaxTextSize = 11
            end
            discordLabel.Size = UDim2.new(0.76, 0, 0.24, 0)
            discordLabel.Position = UDim2.new(0.12, 0, 0.36, 0)
            discordLabel.TextColor3 = _G._StrikeAccent or speedColor
        end
        local label = billboard:FindFirstChild("Speed")
        if not label or not label:IsA("TextLabel") then
            if label then
                label:Destroy()
            end
            label = Instance.new("TextLabel")
            label.Name = "Speed"
            label.BackgroundTransparency = 1
            label.Font = Enum.Font.GothamBlack
            label.TextScaled = true
            label.TextStrokeTransparency = 0
            label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            label.Parent = billboard
        end
        local existingSpeedConstraint = label:FindFirstChildOfClass("UITextSizeConstraint")
        if localPlayer and existingSpeedConstraint then
            existingSpeedConstraint.MinTextSize = 6
            existingSpeedConstraint.MaxTextSize = 18
        end
        label.Size = localPlayer and UDim2.new(1, 0, 0.38, 0) or UDim2.fromScale(1, 1)
        label.Position = localPlayer and UDim2.new(0, 0, 0.61, 0) or UDim2.new()
        label.TextColor3 = _G._StrikeAccent or speedColor
        label.Text = "0.0"
        speedRuntime.labels[player] = label
        speedRuntime.samples[player] = nil
        return label
    end
    local function ensureSpeedLabel(player)
        local label = speedRuntime.labels[player]
        local character = player.Character
        local head = character and character:FindFirstChild("Head")
        if not head then
            speedRuntime.labels[player] = nil
            speedRuntime.samples[player] = nil
            return nil
        end
        if not label or not label.Parent or not label:IsDescendantOf(head) then
            return createSpeedLabel(player)
        end
        return label
    end
    local function readHorizontalVelocity(root)
        local velocity = Vector3.zero
        pcall(function()
            velocity = root:GetVelocityAtPosition(root.Position)
        end)
        if velocity.Magnitude <= 0.01 then
            pcall(function()
                velocity = root.AssemblyLinearVelocity
            end)
        end
        return Vector3.new(velocity.X, 0, velocity.Z).Magnitude
    end
    local function updateSpeed(player, now)
        local label = ensureSpeedLabel(player)
        if not label then
            return
        end
        local character = player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not root then
            label.Text = "0.0"
            speedRuntime.samples[player] = nil
            return
        end
        local position = root.CFrame.Position
        local sample = speedRuntime.samples[player]
        local measured = readHorizontalVelocity(root)
        if sample then
            local dt = math.max(now - sample.time, 1 / 240)
            local delta = position - sample.position
            local positional = Vector3.new(delta.X, 0, delta.Z).Magnitude / dt
            if positional > 0.03 and positional < 5000 then
                measured = positional
            end
        end
        local exactConfiguredSpeed = false
        local isMoving = measured > 0.1 or (humanoid and humanoid.MoveDirection.Magnitude > 0.03)
        if player == LocalPlayer3 then
            local configured
            local live = _G._RaVeLiveSpeed
            if type(live) == "table" and now - (tonumber(live.t) or 0) < 0.5 then
                configured = tonumber(live.v)
                isMoving = isMoving or (configured ~= nil and configured > 0)
            end
            if isMoving and (not configured or configured <= 0) and type(_G._StrikeGetSpeed) == "function" then
                local ok, value = pcall(_G._StrikeGetSpeed)
                if ok then
                    configured = tonumber(value)
                end
            end
            if isMoving and configured and configured > 0 then
                measured = configured
                exactConfiguredSpeed = true
            end
        elseif humanoid and humanoid.MoveDirection.Magnitude > 0.03 and measured < 0.1 then
            measured = tonumber(humanoid.WalkSpeed) or 16
        end
        measured = math.clamp(measured, 0, 9999)
        local shown
        if exactConfiguredSpeed then
            shown = measured
        else
            shown = sample and (sample.shown + (measured - sample.shown) * 0.55) or measured
        end
        speedRuntime.samples[player] = { position = position, time = now, shown = shown }
        local accent = _G._StrikeAccent or speedColor
        label.Text = string.format("%.1f", shown)
        label.TextColor3 = accent
        if player == LocalPlayer3 and label.Parent then
            local titleLabel = label.Parent:FindFirstChild("Title")
            if titleLabel and titleLabel:IsA("TextLabel") then
                titleLabel.TextColor3 = accent
            end
            local discordLabel = label.Parent:FindFirstChild("Discord")
            if discordLabel and discordLabel:IsA("TextLabel") then
                discordLabel.TextColor3 = accent
            end
        end
    end
    _G._StrikeSetTagColor = function(accentColor)
        if typeof(accentColor) ~= "Color3" then
            return
        end
        speedColor = accentColor
        for _, label in pairs(speedRuntime.labels) do
            if label and label.Parent then
                label.TextColor3 = accentColor
                local titleLabel = label.Parent:FindFirstChild("Title")
                if titleLabel and titleLabel:IsA("TextLabel") then
                    titleLabel.TextColor3 = accentColor
                end
                local discordLabel = label.Parent:FindFirstChild("Discord")
                if discordLabel and discordLabel:IsA("TextLabel") then
                    discordLabel.TextColor3 = accentColor
                end
            end
        end
        local localChar = LocalPlayer3.Character
        local localHead = localChar and localChar:FindFirstChild("Head")
        local headBB = localHead and localHead:FindFirstChild("StrikeHeadBB")
        local titleLabel = headBB and headBB:FindFirstChild("Title")
        if titleLabel and titleLabel:IsA("TextLabel") then
            titleLabel.TextColor3 = accentColor
        end
        local discordLabel = headBB and headBB:FindFirstChild("Discord")
        if discordLabel and discordLabel:IsA("TextLabel") then
            discordLabel.TextColor3 = accentColor
        end
    end
    for _, player in ipairs(Players3:GetPlayers()) do
        task.defer(createSpeedLabel, player)
    end
    speedRuntime.connections[#speedRuntime.connections + 1] = Players3.PlayerAdded:Connect(function(player)
        speedRuntime.connections[#speedRuntime.connections + 1] = player.CharacterAdded:Connect(function()
            task.wait(0.15)
            createSpeedLabel(player)
        end)
    end)
    speedRuntime.connections[#speedRuntime.connections + 1] = Players3.PlayerRemoving:Connect(function(player)
        speedRuntime.labels[player] = nil
        speedRuntime.samples[player] = nil
    end)
    speedRuntime.connections[#speedRuntime.connections + 1] = LocalPlayer3.CharacterAdded:Connect(function()
        task.wait(0.15)
        createSpeedLabel(LocalPlayer3)
    end)
    local speedElapsed = 0
    speedRuntime.connections[#speedRuntime.connections + 1] = RunService3.RenderStepped:Connect(function(dt)
        speedElapsed += dt
        if speedElapsed < 0.075 then
            return
        end
        speedElapsed = 0
        local now = os.clock()
        for _, player in ipairs(Players3:GetPlayers()) do
            pcall(updateSpeed, player, now)
        end
    end)
    speedRuntime.Destroy = function()
        for _, connection in ipairs(speedRuntime.connections) do
            disconnect(connection)
        end
        speedRuntime.connections = {}
        speedRuntime.labels = {}
        speedRuntime.samples = {}
        if _G._StrikeSpeedESPRuntime == speedRuntime then
            _G._StrikeSpeedESPRuntime = nil
        end
    end
    _G._StrikeSpeedESPRuntime = speedRuntime
    local wantedAimbot = _G._VezyBatAimbotOn == true
    local wantedBatBypass = _G._StrikeBatBypassOn == true
    if _G._StrikeBatAimbotRuntime and type(_G._StrikeBatAimbotRuntime.Destroy) == "function" then
        pcall(_G._StrikeBatAimbotRuntime.Destroy)
    end
    if _G._StrikeBatBypassRuntime and type(_G._StrikeBatBypassRuntime.Destroy) == "function" then
        pcall(_G._StrikeBatBypassRuntime.Destroy)
    end
    local BAT_COUNTER_SLAP_LIST = {
        "Bat", "Slap", "Iron Slap", "Gold Slap", "Diamond Slap", "Emerald Slap",
        "Ruby Slap", "Dark Matter Slap", "Flame Slap", "Nuclear Slap", "Galaxy Slap", "Glitched Slap",
    }
    local function isBatTool(tool)
        if not tool then
            return false
        end
        for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
            if tool.Name == name then
                return true
            end
        end
        local low = tool.Name:lower()
        return low:find("bat", 1, true) ~= nil or low:find("slap", 1, true) ~= nil
    end
    local function findBat(autoEquip)
        local char = LocalPlayer3.Character
        if not char then
            return nil
        end
        for _, ch in ipairs(char:GetChildren()) do
            if ch:IsA("Tool") and isBatTool(ch) then
                return ch
            end
        end
        local bp = LocalPlayer3:FindFirstChildOfClass("Backpack") or LocalPlayer3:FindFirstChild("Backpack")
        if bp then
            for _, ch in ipairs(bp:GetChildren()) do
                if ch:IsA("Tool") and isBatTool(ch) then
                    if autoEquip ~= false then
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        if hum then
                            pcall(function()
                                hum:EquipTool(ch)
                            end)
                        end
                    end
                    return ch
                end
            end
        end
        return nil
    end
    local function getBatTool(char)
        local eq = char and char:FindFirstChildOfClass("Tool")
        if eq then
            local n = eq.Name:lower()
            if n:find("bat") or n:find("slap") then
                return eq
            end
        end
        local bp = LocalPlayer3:FindFirstChildOfClass("Backpack") or LocalPlayer3:FindFirstChild("Backpack")
        if bp then
            for _, t in ipairs(bp:GetChildren()) do
                if t:IsA("Tool") then
                    local n = t.Name:lower()
                    if n:find("bat") or n:find("slap") then
                        return t
                    end
                end
            end
        end
        return nil
    end
    local function getClosestTarget(maxDist)
        local root = LocalPlayer3.Character and LocalPlayer3.Character:FindFirstChild("HumanoidRootPart")
        if not root then
            return nil, nil
        end
        local rpos = root.Position
        local closestRoot, closestPlr, minDist = nil, nil, maxDist or math.huge
        for _, plr in ipairs(Players3:GetPlayers()) do
            if plr ~= LocalPlayer3 and plr.Character then
                local tRoot = plr.Character:FindFirstChild("HumanoidRootPart")
                local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                if tRoot and hum and hum.Health > 0 then
                    local d = (tRoot.Position - rpos).Magnitude
                    if d < minDist then
                        minDist, closestRoot, closestPlr = d, tRoot, plr
                    end
                end
            end
        end
        return closestRoot, closestPlr
    end
    local function pickTargetPart(currentRoot)
        local best, bestD = nil, math.huge
        for _, p in ipairs(Players3:GetPlayers()) do
            if p ~= LocalPlayer3 and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                if hrp and hum and hum.Health > 0 then
                    local d = (hrp.Position - currentRoot.Position).Magnitude
                    if d < bestD then
                        bestD = d
                        best = hrp
                    end
                end
            end
        end
        return best, bestD
    end
    local function pickTargetPlayer(currentRoot)
        local bestPlayer, bestDist = nil, math.huge
        for _, p in ipairs(Players3:GetPlayers()) do
            if p ~= LocalPlayer3 and p.Character then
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

    local _V3zero = Vector3.zero
    local _V3new = Vector3.new
    local _CFlookAt = CFrame.lookAt
    local _clamp = math.clamp
    local _huge = math.huge
    local _tick = tick
    local function normAimbotMode(mode)
        local s = type(mode) == "string" and mode:upper() or ""
        if s == "V2" then
            return "V2"
        end
        return "V1"
    end
    _G._VezyBatAimbotMode = normAimbotMode(_G._VezyBatAimbotMode)

    local _aimbotConn = nil
    local _aimbotRespawnConn = nil
    local _prevAutoRotate = nil
    local _lastBatSwingV2 = 0
    local _lastTargetHRPV2 = nil
    local _lastTargetPosV2 = nil
    local _lastTargetTickV2 = 0
    local _targetAnchorPosV2 = nil
    local _targetAnchorTimeV2 = 0
    local _targetAnchorPlayerV2 = nil
    local _aimbotPatchTokenV2 = 0
    local _v2LastChaseSpeed = tonumber(_G._VezyBatAimbotSpeed) or 58

    local function getBatV1Speed()
        local speed = tonumber(_G._VezyBatAimbotSpeed) or 58
        if _G._StrikeSpd and _G._StrikeSpd.family == "lagger" then
            speed = tonumber(_G._VezyBatAimbotSpeedLagger) or 40
        end
        return _clamp(speed, 1, 500)
    end
    local function batV1GetClosestTarget()
        local char = LocalPlayer3.Character
        if not char then return nil end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return nil end
        local rpos = root.Position
        local closest, minDist = nil, _huge
        local plist = Players3:GetPlayers()
        for i = 1, #plist do
            local plr = plist[i]
            if plr ~= LocalPlayer3 then
                local c = plr.Character
                if c then
                    local tRoot = c:FindFirstChild("HumanoidRootPart")
                    if tRoot then
                        local hum = c:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 then
                            local dx = tRoot.Position.X - rpos.X
                            local dy = tRoot.Position.Y - rpos.Y
                            local dz = tRoot.Position.Z - rpos.Z
                            local d = dx * dx + dy * dy + dz * dz
                            if d < minDist then
                                minDist = d
                                closest = tRoot
                            end
                        end
                    end
                end
            end
        end
        return closest
    end
    local function batV1TrySwing()
        pcall(function()
            local char = LocalPlayer3.Character
            if not char then return end
            local currentTool = char:FindFirstChildOfClass("Tool")
            if currentTool and not isBatTool(currentTool) then return end
            local bat = findBat(true)
            if bat then
                if bat.Parent ~= char then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    if hum then pcall(function() hum:EquipTool(bat) end) end
                end
                pcall(function() bat:Activate() end)
            end
        end)
    end
    local function _quickPatchAntiBatV2()
        pcall(function()
            local pg = LocalPlayer3:FindFirstChild("PlayerGui")
            if not pg then return end
            for _, child in ipairs(pg:GetChildren()) do
                local n = (child.Name or ""):lower()
                if n:find("antibat") or n:find("irish") or n:find("cryptic") then
                    child:Destroy()
                end
            end
        end)
    end
    local function batV2GetClosestTarget()
        local char = LocalPlayer3.Character
        if not char then return nil end
        local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
        if not root then return nil end
        local rpos = root.Position
        local closest, minDist = nil, _huge
        local plist = Players3:GetPlayers()
        for i = 1, #plist do
            local plr = plist[i]
            if plr ~= LocalPlayer3 then
                local c = plr.Character
                if c then
                    local tRoot = c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Torso") or c:FindFirstChild("UpperTorso")
                    if tRoot then
                        local hum = c:FindFirstChildOfClass("Humanoid")
                        if not hum or hum.Health > 0 then
                            local dx = tRoot.Position.X - rpos.X
                            local dy = tRoot.Position.Y - rpos.Y
                            local dz = tRoot.Position.Z - rpos.Z
                            local d = dx * dx + dy * dy + dz * dz
                            if d < minDist then
                                minDist = d
                                closest = tRoot
                            end
                        end
                    end
                end
            end
        end
        return closest
    end
    local function batV2TrySwing(target, optionalBat)
        pcall(function()
            local char = LocalPlayer3.Character
            if not char then return end
            local bat = optionalBat
            if not bat or bat.Parent ~= char then
                local currentTool = char:FindFirstChildOfClass("Tool")
                if currentTool and isBatTool(currentTool) then
                    bat = currentTool
                else
                    bat = findBat(true)
                end
            end
            if not bat then return end
            if bat.Parent ~= char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then pcall(function() hum:EquipTool(bat) end) end
            end
            local handle = bat:FindFirstChild("Handle")
            if handle then
                handle.Massless = true
                handle.CanCollide = false
            end
            pcall(function() bat:Activate() end)
            local targetHRP = target and (target:IsA("BasePart") and target or target:FindFirstChild("HumanoidRootPart"))
            local ev = bat:FindFirstChildWhichIsA("RemoteEvent")
            if ev then
                ev:FireServer()
                if targetHRP then
                    ev:FireServer(targetHRP)
                    ev:FireServer(targetHRP.Parent, targetHRP)
                end
            else
                for _, ch in ipairs(bat:GetChildren()) do
                    if ch:IsA("RemoteEvent") and not ch.Name:lower():find("drop") and not ch.Name:lower():find("unequip") then
                        ch:FireServer()
                        if targetHRP then
                            ch:FireServer(targetHRP)
                        end
                    end
                end
            end
        end)
    end
    local function _resetV2Tracking()
        _lastTargetHRPV2 = nil
        _lastTargetPosV2 = nil
        _lastTargetTickV2 = 0
        _targetAnchorPosV2 = nil
        _targetAnchorTimeV2 = 0
        _targetAnchorPlayerV2 = nil
        _G.__AimbotTargetPlayer = nil
        _G.__AimbotTargetHRP = nil
    end
    local function _stopAimbotEngineOnly(shouldUnsuppress)
        _aimbotPatchTokenV2 = _aimbotPatchTokenV2 + 1
        pcall(function()
            if _G.__CrystalAntiDieSource then
                _G.__CrystalAntiDieSource("autobat", false)
            end
        end)
        if _aimbotConn then
            pcall(function() _aimbotConn:Disconnect() end)
            _aimbotConn = nil
        end
        _resetV2Tracking()
        local char = LocalPlayer3.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.AutoRotate = (_prevAutoRotate == nil) and true or _prevAutoRotate
            hum.PlatformStand = false
            pcall(function() hum:Move(_V3zero, false) end)
            pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
        end
        if root then
            root.AssemblyLinearVelocity = _V3new(0, -0.1, 0)
            root.AssemblyAngularVelocity = _V3zero
        end
        if shouldUnsuppress ~= false then
            _prevAutoRotate = nil
            if _G._StrikeUnsuppressBodyLock then
                pcall(_G._StrikeUnsuppressBodyLock, true, "aimbot")
            end
        end
    end
    local function _batV1Stop()
        _G._VezyBatAimbotOn = false
        _stopAimbotEngineOnly(true)
        return false
    end
    local function _prepareAimbotStart()
        if _G._StrikeSuppressBodyLock then
            pcall(_G._StrikeSuppressBodyLock, "aimbot")
        end
        if _G._StrikeBatBypassOn == true then
            if type(_G._StrikeSetBatBypassToggle) == "function" then
                pcall(_G._StrikeSetBatBypassToggle, false)
            end
            if _G._StrikeBatBypassOn == true and type(_G._StrikeStopBatBypass) == "function" then
                pcall(_G._StrikeStopBatBypass)
            end
            if type(_G._StrikeSetMobileBtnState) == "function" then
                pcall(_G._StrikeSetMobileBtnState, "batBypass", false)
            end
        end
    end
    local function _batV1Start()
        _prepareAimbotStart()
        _G._VezyBatAimbotOn = true
        if _aimbotConn then
            return true
        end
        local hum0 = LocalPlayer3.Character and LocalPlayer3.Character:FindFirstChildOfClass("Humanoid")
        if hum0 then
            if _prevAutoRotate == nil then
                _prevAutoRotate = hum0.AutoRotate
            end
            hum0.AutoRotate = false
        end
        _aimbotConn = RunService3.RenderStepped:Connect(function()
            if _G._VezyBatAimbotOn ~= true then return end
            local char = LocalPlayer3.Character
            if not char then return end
            local root = char:FindFirstChild("HumanoidRootPart")
            local hum = char:FindFirstChildOfClass("Humanoid")
            if not root or not hum then return end
            if not char:FindFirstChildOfClass("Tool") then
                local bat = findBat(true)
                if bat then pcall(function() hum:EquipTool(bat) end) end
            end
            local target = batV1GetClosestTarget()
            if not target then return end
            local targetVel = target.AssemblyLinearVelocity
            local myPos = root.Position
            local targetPos = target.Position
            local predictPos = targetPos + targetVel * 0.14
            predictPos = predictPos + target.CFrame.LookVector * 0.3
            local direction = predictPos - myPos
            local flatDir = _V3new(direction.X, 0, direction.Z)
            if flatDir.Magnitude > 0 then flatDir = flatDir.Unit else flatDir = _V3new(0, 0, 0) end
            local desiredHeight = targetPos.Y + 3.7
            local yVel = (desiredHeight - myPos.Y) * 19.5 + targetVel.Y * 0.8
            if hum.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 13) end
            yVel = _clamp(yVel, -70, 110)
            local batSpeed = getBatV1Speed()
            local desiredVel = _V3new(flatDir.X * batSpeed, yVel, flatDir.Z * batSpeed)
            root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(desiredVel, 0.8)
            local speed3 = targetVel.Magnitude
            local predictTime = _clamp(speed3 / 150, 0.05, 0.2)
            local predictedPos = targetPos + targetVel * predictTime
            local toPredict = predictedPos - myPos
            if toPredict.Magnitude > 0.1 then
                local goalCF = _CFlookAt(myPos, predictedPos)
                local diffCF = root.CFrame:Inverse() * goalCF
                local rx, ry, rz = diffCF:ToEulerAnglesXYZ()
                rx = _clamp(rx, -2.5, 2.5)
                ry = _clamp(ry, -2.5, 2.5)
                rz = _clamp(rz, -2.5, 2.5)
                root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(_V3new(rx * 42, ry * 42, rz * 42))
            end
            local distToTarget = (root.Position - target.Position).Magnitude
            if _G._StrikeAimbotAutoSwing ~= false and distToTarget <= 8 then
                batV1TrySwing()
            end
        end)
        return true
    end
    local function _batV2Start()
        _prepareAimbotStart()
        _G._VezyBatAimbotOn = true
        if _aimbotConn then
            return true
        end
        pcall(function()
            if _G.__CrystalAntiDieSource then
                _G.__CrystalAntiDieSource("autobat", true)
            end
        end)
        pcall(function()
            local char = LocalPlayer3.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local bat = findBat(true)
            if bat and hum then
                hum:EquipTool(bat)
                local handle = bat:FindFirstChild("Handle")
                if handle then
                    handle.Massless = true
                    handle.CanCollide = false
                end
            end
        end)
        local hum0 = LocalPlayer3.Character and LocalPlayer3.Character:FindFirstChildOfClass("Humanoid")
        if hum0 then
            if _prevAutoRotate == nil then
                _prevAutoRotate = hum0.AutoRotate
            end
            hum0.AutoRotate = false
        end
        _quickPatchAntiBatV2()
        _aimbotPatchTokenV2 = _aimbotPatchTokenV2 + 1
        local token = _aimbotPatchTokenV2
        task.spawn(function()
            while _G._VezyBatAimbotOn == true and normAimbotMode(_G._VezyBatAimbotMode) == "V1" and _aimbotPatchTokenV2 == token do
                task.wait(4)
                if _G._VezyBatAimbotOn == true and normAimbotMode(_G._VezyBatAimbotMode) == "V1" and _aimbotPatchTokenV2 == token then
                    _quickPatchAntiBatV2()
                end
            end
        end)
        _aimbotConn = RunService3.RenderStepped:Connect(function(dt)
            if _G._VezyBatAimbotOn ~= true then return end
            dt = math.max(dt or 0.0166, 0.004)
            local char = LocalPlayer3.Character
            if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            local hum = char:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum then return end

            local maxH = hum.MaxHealth
            if maxH <= 0 or maxH == _huge then maxH = 100 end
            if hum.Health <= 0 or hum.Health < maxH then
                pcall(function()
                    hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
                    hum.Health = maxH
                    if hum.MaxHealth < maxH then hum.MaxHealth = maxH end
                end)
            end

            local myPos = hrp.Position
            hum.AutoRotate = false

            local currentTool = char:FindFirstChildOfClass("Tool")
            if currentTool and isBatTool(currentTool) then
                local handle = currentTool:FindFirstChild("Handle")
                if handle and handle.CanCollide then
                    handle.Massless = true
                    handle.CanCollide = false
                end
            end

            local targetHRP = batV2GetClosestTarget()
            if not targetHRP or not targetHRP.Parent then
                _lastTargetHRPV2 = nil
                _lastTargetPosV2 = nil
                _G.__AimbotTargetPlayer = nil
                _G.__AimbotTargetHRP = nil
                hrp.AssemblyAngularVelocity = _V3zero
                return
            end

            local targetChar = targetHRP.Parent
            local targetHum = targetChar:FindFirstChildOfClass("Humanoid")
            local targetPlr = Players3:GetPlayerFromCharacter(targetChar)
            if not targetHum or targetHum.Health <= 0 then
                _lastTargetHRPV2 = nil
                _lastTargetPosV2 = nil
                hrp.AssemblyAngularVelocity = _V3zero
                return
            end

            _G.__AimbotTargetPlayer = targetPlr
            _G.__AimbotTargetHRP = targetHRP

            local targetPos = targetHRP.Position
            local rawVel = targetHRP.AssemblyLinearVelocity
            local nowTick = _tick()

            local actualVel = rawVel
            local isAntiBatDesync = (rawVel.Magnitude > 60) or (math.abs(rawVel.X) > 250 or math.abs(rawVel.Z) > 250)
            if isAntiBatDesync then
                if _lastTargetHRPV2 == targetHRP and _lastTargetPosV2 and (nowTick - _lastTargetTickV2) > 0.001 then
                    local deltaVel = (targetPos - _lastTargetPosV2) / (nowTick - _lastTargetTickV2)
                    if deltaVel.Magnitude < 65 then
                        actualVel = deltaVel
                    else
                        actualVel = _V3zero
                    end
                elseif targetHum and targetHum.MoveDirection.Magnitude > 0.05 then
                    local rSpd = (targetHum.WalkSpeed > 0 and targetHum.WalkSpeed <= 120) and targetHum.WalkSpeed or 16
                    actualVel = _V3new(targetHum.MoveDirection.X * rSpd, _clamp(rawVel.Y, -35, 35), targetHum.MoveDirection.Z * rSpd)
                else
                    actualVel = _V3zero
                end
            end

            if actualVel.Magnitude > 65 then
                actualVel = actualVel.Unit * 65
            end

            _lastTargetHRPV2 = targetHRP
            _lastTargetPosV2 = targetPos
            _lastTargetTickV2 = nowTick

            local distToTarget = (targetPos - myPos).Magnitude
            if _G._StrikeAimbotAutoSwing ~= false and distToTarget <= 16 and (nowTick - _lastBatSwingV2 >= 0.02) then
                _lastBatSwingV2 = nowTick
                batV2TrySwing(targetHRP, (currentTool and isBatTool(currentTool)) and currentTool or nil)
            end

            local moveDir2D = _V3new(actualVel.X, 0, actualVel.Z)
            local isTargetTraveling = (moveDir2D.Magnitude > 0.8)
                or (targetHum and targetHum.MoveDirection.Magnitude > 0.05)
                or (math.abs(actualVel.Y) > 3.0)
                or (targetHum and targetHum.FloorMaterial == Enum.Material.Air and actualVel.Magnitude > 1.2)
            local predictPos = targetPos

            local targetSpeed = math.max(actualVel.Magnitude, moveDir2D.Magnitude)
            if targetHum and targetHum.MoveDirection.Magnitude > 0.1 then
                targetSpeed = math.max(targetSpeed, targetHum.WalkSpeed)
            end

            if _targetAnchorPlayerV2 ~= targetPlr or not _targetAnchorPosV2 then
                _targetAnchorPlayerV2 = targetPlr
                _targetAnchorPosV2 = targetPos
                _targetAnchorTimeV2 = nowTick
            end

            local flatDistFromAnchor = _V3new(targetPos.X - _targetAnchorPosV2.X, 0, targetPos.Z - _targetAnchorPosV2.Z).Magnitude
            local isStationaryInBubble = false
            if flatDistFromAnchor <= 1.55 then
                if (nowTick - _targetAnchorTimeV2) >= 0.8 then
                    isStationaryInBubble = true
                end
            else
                _targetAnchorPosV2 = targetPos
                _targetAnchorTimeV2 = nowTick
            end

            local isActuallyMoving = isTargetTraveling and not isStationaryInBubble

            local fwdUnit = nil
            if targetHum and targetHum.MoveDirection.Magnitude > 0.05 then
                local flatH = _V3new(targetHum.MoveDirection.X, 0, targetHum.MoveDirection.Z)
                if flatH.Magnitude > 0.01 then fwdUnit = flatH.Unit end
            elseif moveDir2D.Magnitude > 0.5 then
                local flatM = _V3new(moveDir2D.X, 0, moveDir2D.Z)
                if flatM.Magnitude > 0.01 then fwdUnit = flatM.Unit end
            elseif actualVel.Magnitude > 0.5 then
                local flatV = _V3new(actualVel.X, 0, actualVel.Z)
                if flatV.Magnitude > 0.01 then fwdUnit = flatV.Unit end
            else
                local look = targetHRP.CFrame.LookVector
                local flatL = _V3new(look.X, 0, look.Z)
                if flatL.Magnitude > 0.01 then fwdUnit = flatL.Unit end
            end

            if not fwdUnit or fwdUnit.Magnitude < 0.01 then
                fwdUnit = _V3new(0, 0, -1)
            end

            local isLagger = (_G._StrikeSpd and _G._StrikeSpd.family == "lagger") == true
            if isLagger then
                local LAGGER_STUD = 7.0
                if isActuallyMoving then
                    local pingSec = 0.08
                    local okP, pVal = pcall(function() return LocalPlayer3:GetNetworkPing() end)
                    if okP and type(pVal) == "number" and pVal > 0 then
                        pingSec = _clamp(pVal * 0.5, 0.03, 0.12)
                    end
                    local velComp = _clamp(targetSpeed * pingSec, 0, 2.0)
                    predictPos = targetPos + fwdUnit * (LAGGER_STUD + velComp)
                else
                    predictPos = targetPos
                end
            else
                local NORMAL_STUD = 4.0
                if isActuallyMoving then
                    predictPos = targetPos + actualVel * 0.14 + fwdUnit * NORMAL_STUD
                else
                    predictPos = targetPos
                end
            end

            local direction = predictPos - myPos
            local flatDir = _V3new(direction.X, 0, direction.Z)
            flatDir = flatDir.Magnitude > 0.01 and flatDir.Unit or fwdUnit

            local chaseSpeed = 58
            if isLagger then
                chaseSpeed = tonumber(_G._VezyBatAimbotSpeedLagger) or 40
            else
                chaseSpeed = tonumber(_G._VezyBatAimbotSpeed) or 58
            end
            chaseSpeed = _clamp(chaseSpeed, 1, 500)

            if isActuallyMoving and targetSpeed > 25 then
                chaseSpeed = math.max(chaseSpeed, targetSpeed + 16)
            end
            _v2LastChaseSpeed = chaseSpeed

            local desiredHeight = isActuallyMoving and (targetPos.Y + 3.7) or (targetPos.Y + 1.2)
            local yVel = (desiredHeight - myPos.Y) * 19.5 + actualVel.Y * 0.8
            if hum.FloorMaterial ~= Enum.Material.Air then
                yVel = math.max(yVel, 13)
            end
            yVel = _clamp(yVel, -70, 110)

            hrp.AssemblyLinearVelocity = _V3new(flatDir.X * chaseSpeed, yVel, flatDir.Z * chaseSpeed)
            pcall(function() hum:Move(flatDir, false) end)

            if isActuallyMoving then
                local lookPos = myPos + fwdUnit * 25
                hrp.CFrame = _CFlookAt(myPos, lookPos)
                hrp.AssemblyAngularVelocity = _V3zero
            else
                local flatTargetPos = _V3new(targetPos.X, myPos.Y, targetPos.Z)
                if (flatTargetPos - myPos).Magnitude > 0.1 then
                    hrp.CFrame = _CFlookAt(myPos, flatTargetPos)
                    local goalCF = _CFlookAt(myPos, flatTargetPos)
                    local diffCF = hrp.CFrame:Inverse() * goalCF
                    local _, ry, _ = diffCF:ToEulerAnglesXYZ()
                    hrp.AssemblyAngularVelocity = hrp.CFrame:VectorToWorldSpace(_V3new(0, _clamp(ry, -2.5, 2.5) * 42, 0))
                else
                    hrp.AssemblyAngularVelocity = _V3zero
                end
            end

            local st = hum:GetState()
            if hum.PlatformStand or st == Enum.HumanoidStateType.Physics
               or st == Enum.HumanoidStateType.Ragdoll
               or st == Enum.HumanoidStateType.FallingDown then
                pcall(function()
                    hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                    hum:ChangeState(Enum.HumanoidStateType.Running)
                    hum.PlatformStand = false
                end)
            end
        end)
        return true
    end
    local function _startSelectedAimbot()
        _stopAimbotEngineOnly(false)
        local mode = normAimbotMode(_G._VezyBatAimbotMode)
        _G._VezyBatAimbotMode = mode
        if mode == "V1" and _G._StrikeEnsureV1AntiDie then
            pcall(_G._StrikeEnsureV1AntiDie)
        end
        if mode == "V2" then
            return _batV1Start()
        end
        return _batV2Start()
    end
    _G._StrikeSetBatAimbotMode = function(mode)
        local norm = normAimbotMode(mode)
        _G._VezyBatAimbotMode = norm
        if _G._StrikeRefreshAimbotModeBtns then
            pcall(_G._StrikeRefreshAimbotModeBtns)
        end
        if norm == "V1" and _G._StrikeEnsureV1AntiDie then
            pcall(_G._StrikeEnsureV1AntiDie)
        end
        if _G._VezyBatAimbotOn == true then
            _startSelectedAimbot()
        end
    end
    _aimbotRespawnConn = keepConnection(LocalPlayer3.CharacterAdded:Connect(function()
        _prevAutoRotate = nil
        _resetV2Tracking()
        if _G._VezyBatAimbotOn == true then
            task.wait(0.15)
            local char = LocalPlayer3.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum and _G._VezyBatAimbotOn == true then
                if _prevAutoRotate == nil then
                    _prevAutoRotate = hum.AutoRotate
                end
                hum.AutoRotate = false
            end
        end
    end))
    local aimbotRuntime = {}
    _G.VezyStartBatAimbot = _startSelectedAimbot
    _G.VezyStartBatAimbotDispatch = _startSelectedAimbot
    _G.VezyStopBatAimbot = _batV1Stop
    _G._StrikeStartBatAimbot = _startSelectedAimbot
    _G._StrikeStopBatAimbot = _batV1Stop
    _G._StrikeToggleBatAimbot = function()
        if _G._VezyBatAimbotOn == true then
            return _batV1Stop()
        end
        return _startSelectedAimbot()
    end
    _G._StrikeGetAimbotSpeed = function()
        if _G._VezyBatAimbotOn ~= true or not _aimbotConn then
            return nil
        end
        if normAimbotMode(_G._VezyBatAimbotMode) == "V2" then
            return getBatV1Speed()
        end
        return _v2LastChaseSpeed
    end
    aimbotRuntime.Destroy = function()
        _batV1Stop()
        disconnect(_aimbotRespawnConn)
        _aimbotRespawnConn = nil
        if _G._StrikeBatAimbotRuntime == aimbotRuntime then
            _G._StrikeBatAimbotRuntime = nil
        end
    end
    _G._StrikeBatAimbotRuntime = aimbotRuntime
    if wantedAimbot then
        _startSelectedAimbot()
    end
    do
        local _V3zero = Vector3.zero
        local _V3new = Vector3.new
        local _CFnew = CFrame.new
        local _CFlookAt = CFrame.lookAt
        local _clamp = math.clamp
        local _tick = tick
        local _RayParams_new = RaycastParams.new
        local function safeDisconnect(conn)
            if conn then
                pcall(function()
                    conn:Disconnect()
                end)
            end
        end
        local function safeDestroy(inst)
            if inst then
                pcall(function()
                    inst:Destroy()
                end)
            end
        end
        local function normalizeBatBypassMode(mode)
            if mode == "V2" or mode == "V3" then
                return mode
            end
            return "V1"
        end
        local BatBypass = {
            on = false,
            mode = normalizeBatBypassMode(_G._StrikeBatBypassMode),
            speed = tonumber(_G._StrikeBatBypassSpeed) or 60,
            hitDist = tonumber(_G._StrikeBatBypassHitDist) or 13,
            predictAhead = 3,
            conn = nil,
            safetyConn = nil,
            respawnConn = nil,
            pingToken = 0,
            sphere = nil,
            attachment = nil,
            angularVelocity = nil,
            target = nil,
            targetPlayer = nil,
            equipped = false,
            intendedVelocity = _V3zero,
            lastActivationTime = 0,
            swingRange = 12,
        }
        local C = {
            targetPlayer = nil, lastTargetPos = nil, targetVelocity = _V3zero, smoothedVelocity = _V3zero,
            velocityHistory = {}, accelerationHistory = {}, aerialVelocityHistory = {}, verticalVelocityHistory = {},
            pingHistory = {}, currentPing = 0.1, realPingMs = 0, airborneTime = 0, highYVelocityTime = 0,
            lastActivationTime = 0, lastDirectionChangeTime = 0, previousDirection = nil, lastYVelocity = 0,
            peakHeight = 0, groundHeight = 0, lastJumpTime = 0, aerialSmoothVelocity = _V3zero,
        }
        local CFG = {
            MIN_FOLLOW_DISTANCE = 1, PREDICTION_TIME = 0.22, ACTIVATION_DELAY = 0.2,
            AIRBORNE_THRESHOLD = 0.15, FLOAT_Y_THRESHOLD = 3, FALLING_THRESHOLD = -8, RISING_THRESHOLD = 8,
            VERTICAL_OFFSET_MULTIPLIER = 0.15, JUMPBOOST_Y_THRESHOLD = 35, EXTREME_JUMPBOOST_THRESHOLD = 50,
            JUMPBOOST_SUSTAINED_TIME = 0.15, MAX_VELOCITY_CHANGE = 150, VELOCITY_SMOOTHING = 0.2,
            MAX_HORIZONTAL_VELOCITY = 80, ERRATIC_MOVEMENT_THRESHOLD = 3, SERVER_TICKRATE = 1 / 60,
            PING_SAMPLE_SIZE = 10, MIN_PING_COMPENSATION = 0.03, MAX_PING_COMPENSATION = 0.25,
            ACCELERATION_PREDICTION_WEIGHT = 0.3, DIRECTION_CHANGE_DETECTION_TIME = 0.12, QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5,
            GRAVITY = 196.2, AIR_CONTROL_FACTOR = 0.8, AERIAL_VELOCITY_DECAY = 0.95,
            AERIAL_DIRECTION_CHANGE_WEIGHT = 0.6, MIN_AIRBORNE_TIME = 0.08, AERIAL_SMOOTHING = 0.15,
            STRAFE_DETECTION_THRESHOLD = 0.7, HIGH_JUMP_THRESHOLD = 20, FALLING_SPEED_THRESHOLD = -15,
            UPWARD_VELOCITY_RESET_THRESHOLD = 10,
            VERTICAL_POSITION_LEAD = 2.5, FALLING_VERTICAL_LEAD = 3.5, SPHERE_SMOOTH_SPEED = 15,
        }
        local function resetV1State()
            C.targetPlayer, C.lastTargetPos, C.previousDirection = nil, nil, nil
            C.targetVelocity, C.smoothedVelocity, C.aerialSmoothVelocity = _V3zero, _V3zero, _V3zero
            C.velocityHistory, C.accelerationHistory, C.aerialVelocityHistory, C.verticalVelocityHistory = {}, {}, {}, {}
            C.airborneTime, C.highYVelocityTime, C.lastYVelocity, C.peakHeight, C.groundHeight, C.lastActivationTime = 0, 0, 0, 0, 0, 0
        end
        local function avgVec(list, flatOnly)
            if #list == 0 then return _V3zero end
            local sum = _V3zero
            for _, v in ipairs(list) do
                sum = sum + (flatOnly and _V3new(v.X, 0, v.Z) or v)
            end
            return sum / #list
        end
        local function avgNum(list)
            if #list == 0 then return 0 end
            local sum = 0
            for _, v in ipairs(list) do sum = sum + v end
            return sum / #list
        end
        local function pushCap(list, val, cap)
            table.insert(list, val)
            if #list > cap then table.remove(list, 1) end
        end
        local function createSphere()
            safeDestroy(BatBypass.sphere)
            local s = Instance.new("Part")
            s.Name, s.Shape, s.Size = "PredictionSphere", Enum.PartType.Ball, _V3new(2, 2, 2)
            s.Anchored, s.CanCollide, s.Material, s.Transparency = true, false, Enum.Material.Neon, 0.4
            local accent = _G._StrikeAccent or Color3.fromRGB(255, 255, 255)
            s.Color = accent
            local light = Instance.new("PointLight", s)
            light.Color, light.Range, light.Brightness = accent, 8, 2
            local outline = Instance.new("Highlight", s)
            outline.FillTransparency, outline.OutlineColor, outline.OutlineTransparency = 1, accent, 0
            s.Parent = workspace
            BatBypass.sphere = s
        end
        local function predictAerial(pos, vel, dt, isStrafing, isFastFalling, isMultiJump)
            local horizVel = (isStrafing and avgVec(C.aerialVelocityHistory, true) or _V3new(vel.X, 0, vel.Z)) * CFG.AIR_CONTROL_FACTOR * CFG.AERIAL_VELOCITY_DECAY
            local vertVel = vel.Y
            local g = CFG.GRAVITY
            if isMultiJump then g = g * 0.3; vertVel = vertVel * 0.9 end
            local dy = isFastFalling and ((vertVel * dt) - (0.5 * g * 1.2 * dt * dt) - (CFG.FALLING_VERTICAL_LEAD * dt))
                or ((vertVel * dt) - (0.5 * g * dt * dt))
            if vertVel > CFG.RISING_THRESHOLD and not isMultiJump then dy = dy + (CFG.VERTICAL_POSITION_LEAD * dt) end
            return pos + horizVel * dt + _V3new(0, dy, 0)
        end
        local function startBypassLoopV3(char)
            local hum = char:FindFirstChildOfClass("Humanoid")
            local root = char:FindFirstChild("HumanoidRootPart")
            if not hum or not root then return end
            hum.AutoRotate = false
            if not char:FindFirstChildOfClass("Tool") then findBat(true) end
            if not BatBypass.sphere then createSphere() end
            safeDisconnect(BatBypass.conn)
            BatBypass.conn = RunService3.RenderStepped:Connect(function(dt)
                if not BatBypass.on or BatBypass.mode ~= "V3" or hum.Health <= 0 or hum.PlatformStand then return end
                local _, nearestPlr = getClosestTarget()
                C.targetPlayer = nearestPlr
                local targetRoot = nearestPlr and nearestPlr.Character and nearestPlr.Character:FindFirstChild("HumanoidRootPart")
                if not targetRoot then resetV1State(); return end
                local targetPos, myPos = targetRoot.Position, root.Position
                if C.lastTargetPos then
                    local rawVel = (targetPos - C.lastTargetPos) / dt
                    local dv = rawVel - C.targetVelocity
                    if dv.Magnitude > CFG.MAX_VELOCITY_CHANGE then rawVel = C.targetVelocity + dv.Unit * CFG.MAX_VELOCITY_CHANGE end
                    local hVel = _V3new(rawVel.X, 0, rawVel.Z)
                    if hVel.Magnitude > CFG.MAX_HORIZONTAL_VELOCITY then
                        hVel = hVel.Unit * CFG.MAX_HORIZONTAL_VELOCITY
                        rawVel = _V3new(hVel.X, rawVel.Y, hVel.Z)
                    end
                    pushCap(C.accelerationHistory, (rawVel - C.targetVelocity) / dt, 4)
                    pushCap(C.verticalVelocityHistory, rawVel.Y, 5)
                    C.targetVelocity = rawVel
                    C.smoothedVelocity = C.smoothedVelocity:Lerp(rawVel, CFG.VELOCITY_SMOOTHING)
                    pushCap(C.velocityHistory, rawVel, 8)
                end
                C.lastTargetPos = targetPos
                C.highYVelocityTime = math.abs(C.targetVelocity.Y) > CFG.JUMPBOOST_Y_THRESHOLD and (C.highYVelocityTime + dt) or 0
                local rp = _RayParams_new()
                rp.FilterType = Enum.RaycastFilterType.Exclude
                rp.FilterDescendantsInstances = { nearestPlr.Character, char }
                local groundRay = workspace:Raycast(targetRoot.Position, _V3new(0, -100, 0), rp)
                if groundRay then C.groundHeight = groundRay.Position.Y end
                local isAirborne = not groundRay
                if isAirborne then
                    C.airborneTime = C.airborneTime + dt
                    if targetPos.Y > C.peakHeight then C.peakHeight = targetPos.Y end
                    if C.airborneTime >= CFG.MIN_AIRBORNE_TIME then
                        pushCap(C.aerialVelocityHistory, C.targetVelocity, 6)
                        C.aerialSmoothVelocity = C.aerialSmoothVelocity:Lerp(C.targetVelocity, CFG.AERIAL_SMOOTHING)
                    end
                else
                    C.airborneTime, C.peakHeight = 0, 0
                    C.aerialVelocityHistory, C.aerialSmoothVelocity = {}, _V3zero
                end
                local yc, changes, dc = 0, 0, 0
                for i = 2, #C.velocityHistory do
                    local v1, v2 = C.velocityHistory[i - 1], C.velocityHistory[i]
                    if math.abs(v2.Y - v1.Y) > 15 then yc = yc + 1 end
                    local h1, h2 = _V3new(v1.X, 0, v1.Z), _V3new(v2.X, 0, v2.Z)
                    if h1.Magnitude > 5 and h2.Magnitude > 5 and h1.Unit:Dot(h2.Unit) < 0.3 then changes = changes + 1 end
                end
                for i = 2, #C.aerialVelocityHistory do
                    local h1 = _V3new(C.aerialVelocityHistory[i - 1].X, 0, C.aerialVelocityHistory[i - 1].Z)
                    local h2 = _V3new(C.aerialVelocityHistory[i].X, 0, C.aerialVelocityHistory[i].Z)
                    if h1.Magnitude > 3 and h2.Magnitude > 3 and h1.Unit:Dot(h2.Unit) < CFG.STRAFE_DETECTION_THRESHOLD then dc = dc + 1 end
                end
                local isInfJump, isErratic, isStrafing = yc >= 2, changes >= CFG.ERRATIC_MOVEMENT_THRESHOLD, dc >= 2
                local isFloater = C.airborneTime > CFG.AIRBORNE_THRESHOLD and math.abs(C.targetVelocity.Y) > CFG.FLOAT_Y_THRESHOLD
                local isJumpBoost = math.abs(C.targetVelocity.Y) > CFG.JUMPBOOST_Y_THRESHOLD and C.highYVelocityTime > CFG.JUMPBOOST_SUSTAINED_TIME
                local isExtremeBoost = math.abs(C.targetVelocity.Y) > CFG.EXTREME_JUMPBOOST_THRESHOLD
                local isTrulyAirborne = isAirborne and C.airborneTime >= CFG.MIN_AIRBORNE_TIME
                local isFastFalling = (targetPos.Y - C.groundHeight > CFG.HIGH_JUMP_THRESHOLD) and C.targetVelocity.Y < CFG.FALLING_SPEED_THRESHOLD
                local isMultiJump = false
                if C.lastYVelocity < -5 and C.targetVelocity.Y > CFG.UPWARD_VELOCITY_RESET_THRESHOLD then
                    C.lastJumpTime, isMultiJump = _tick(), true
                end
                C.lastYVelocity = C.targetVelocity.Y
                local isQuickTurn = false
                local horizCur = _V3new(C.targetVelocity.X, 0, C.targetVelocity.Z)
                if horizCur.Magnitude >= 5 then
                    if C.previousDirection and C.previousDirection:Dot(horizCur.Unit) < 0.5 then
                        local t = _tick()
                        if t - C.lastDirectionChangeTime < CFG.DIRECTION_CHANGE_DETECTION_TIME then isQuickTurn = true end
                        C.lastDirectionChangeTime = t
                    end
                    C.previousDirection = horizCur.Unit
                end
                local avgVel, avgAccel, avgYVel = avgVec(C.velocityHistory), avgVec(C.accelerationHistory), avgNum(C.verticalVelocityHistory)
                local predVel, predAccel, useCurrentPos = C.targetVelocity, avgAccel, false
                if isExtremeBoost then
                    useCurrentPos, predVel, predAccel = true, _V3new(avgVel.X, 0, avgVel.Z), _V3zero
                elseif isJumpBoost then
                    predVel = _V3new(avgVel.X, C.targetVelocity.Y * 0.15, avgVel.Z)
                    predAccel = _V3new(avgAccel.X, 0, avgAccel.Z)
                elseif isInfJump or isFloater then
                    predVel = _V3new(avgVel.X, C.targetVelocity.Y * 0.5, avgVel.Z)
                    predAccel = _V3new(avgAccel.X * 0.5, 0, avgAccel.Z * 0.5)
                elseif isTrulyAirborne and isStrafing then
                    local avgAerial = avgVec(C.aerialVelocityHistory, true)
                    local w = CFG.AERIAL_DIRECTION_CHANGE_WEIGHT
                    predVel = _V3new(C.aerialSmoothVelocity.X * w + avgAerial.X * (1 - w), avgYVel, C.aerialSmoothVelocity.Z * w + avgAerial.Z * (1 - w))
                    predAccel = _V3new(avgAccel.X * 0.3, 0, avgAccel.Z * 0.3)
                elseif isTrulyAirborne then
                    predVel, predAccel = _V3new(C.aerialSmoothVelocity.X, avgYVel, C.aerialSmoothVelocity.Z), _V3zero
                elseif isErratic then
                    predVel = _V3new(C.smoothedVelocity.X, C.targetVelocity.Y, C.smoothedVelocity.Z)
                    predAccel = _V3new(avgAccel.X * 0.7, 0, avgAccel.Z * 0.7)
                end
                local serverDelay = C.currentPing + CFG.SERVER_TICKRATE
                if isQuickTurn then serverDelay = serverDelay * CFG.QUICK_DIRECTION_CHANGE_MULTIPLIER end
                local serverPos = useCurrentPos and targetPos or (isTrulyAirborne and predictAerial(targetPos, predVel, serverDelay, isStrafing, isFastFalling, isMultiJump)
                    or (targetPos + predVel * serverDelay + (predAccel.Magnitude > 1 and (predAccel * CFG.ACCELERATION_PREDICTION_WEIGHT) * (serverDelay * serverDelay * 0.5) or _V3zero)))
                local predTime = CFG.PREDICTION_TIME * 1.1
                if isErratic then predTime = predTime * 0.6
                elseif isQuickTurn then predTime = predTime * 1.2
                elseif isTrulyAirborne then predTime = predTime * (isStrafing and 0.7 or (isFastFalling and 1.3 or 0.85)) end
                local predictedPos = isTrulyAirborne and predictAerial(serverPos, predVel, predTime, isStrafing, isFastFalling, isMultiJump) or (serverPos + predVel * predTime)
                if not isTrulyAirborne and not isExtremeBoost and not isJumpBoost and not isInfJump then
                    if C.targetVelocity.Y < CFG.FALLING_THRESHOLD or C.targetVelocity.Y > CFG.RISING_THRESHOLD then
                        predictedPos = predictedPos + _V3new(0, C.targetVelocity.Y * CFG.VERTICAL_OFFSET_MULTIPLIER, 0)
                    end
                end
                local hPred = _V3new(predVel.X, 0, predVel.Z)
                local interceptPoint = predictedPos + ((hPred.Magnitude > 1 and not useCurrentPos) and (hPred.Unit * BatBypass.predictAhead) or _V3zero)
                if BatBypass.sphere then
                    BatBypass.sphere.CFrame = BatBypass.sphere.CFrame:Lerp(_CFnew(interceptPoint), math.min(1, dt * CFG.SPHERE_SMOOTH_SPEED))
                end
                local toTarget = interceptPoint - myPos
                if toTarget.Magnitude >= 0.01 then
                    local axis = root.CFrame.LookVector:Cross(toTarget.Unit)
                    if axis.Magnitude > 0.01 then
                        root.AssemblyAngularVelocity = axis.Unit * math.asin(_clamp(axis.Magnitude, -1, 1)) * 80
                    else
                        root.AssemblyAngularVelocity = _V3zero
                    end
                end
                if (targetPos - myPos).Magnitude <= BatBypass.hitDist and (_tick() - C.lastActivationTime) >= 0.3 then
                    interceptPoint = (useCurrentPos or (isErratic and not isTrulyAirborne)) and serverPos
                        or (isTrulyAirborne and predictAerial(serverPos, predVel, CFG.ACTIVATION_DELAY, isStrafing, isFastFalling, isMultiJump) or (serverPos + predVel * CFG.ACTIVATION_DELAY))
                    local tool = char:FindFirstChildOfClass("Tool")
                    if tool then pcall(tool.Activate, tool) end
                    C.lastActivationTime = _tick()
                end
                local dir = interceptPoint - myPos
                local liveSpd = tonumber(_G._StrikeBatBypassSpeed) or tonumber(BatBypass.speed) or 60
                if dir.Magnitude > CFG.MIN_FOLLOW_DISTANCE then
                    local clampedSpd = _clamp(liveSpd, 1, 120)
                    root.AssemblyLinearVelocity = dir.Unit * clampedSpd
                    _G._RaVeLiveSpeed = { v = clampedSpd, t = os.clock() }
                else
                    root.AssemblyLinearVelocity = _V3new(0, root.AssemblyLinearVelocity.Y * 0.5, 0)
                end
            end)
        end
        local function startModeV3()
            BatBypass.pingToken = BatBypass.pingToken + 1
            local tok = BatBypass.pingToken
            task.spawn(function()
                while tok == BatBypass.pingToken do
                    pcall(function()
                        local val = LocalPlayer3:GetNetworkPing() * 1000
                        if type(val) == "number" and val > 0 then C.realPingMs = val end
                    end)
                    pushCap(C.pingHistory, C.realPingMs / 1000, CFG.PING_SAMPLE_SIZE)
                    C.currentPing = _clamp(avgNum(C.pingHistory), CFG.MIN_PING_COMPENSATION, CFG.MAX_PING_COMPENSATION)
                    task.wait(0.5)
                end
            end)
            if LocalPlayer3.Character then startBypassLoopV3(LocalPlayer3.Character) end
            safeDisconnect(BatBypass.respawnConn)
            BatBypass.respawnConn = LocalPlayer3.CharacterAdded:Connect(function(ch)
                task.wait(0.5)
                if BatBypass.on and BatBypass.mode == "V3" then startBypassLoopV3(ch) end
            end)
        end
        local BAV2_ANG = "_GB_AngV"
        local BAV2_ATT = "_GB_Att"
        local BAV2_CLEAN = {
            "LockBAV", "LockAngVel", "LockBodyAtt", "BatLock", "LockBAVAtt",
            "AutoBatAtt", "AutoBatAV", "AntiBatDet", "AntiAim", "VelocityLock"
        }
        local V3_ATT = "VynxAimbotV2Attachment"
        local V3_MOVER = "VynxAimbotV2Velocity"
        local v3Pred = setmetatable({}, { __mode = "k" })
        local function cleanV2Movers(root)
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
        local function ensureV2Angular(root)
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
            angV.AngularVelocity = _V3zero
            angV.Parent = root
            BatBypass.attachment = att
            BatBypass.angularVelocity = angV
        end
        local function removeV2Angular(root)
            pcall(function() if BatBypass.angularVelocity and BatBypass.angularVelocity.Parent then BatBypass.angularVelocity:Destroy() end end)
            pcall(function() if BatBypass.attachment and BatBypass.attachment.Parent then BatBypass.attachment:Destroy() end end)
            if root then
                pcall(function()
                    local a = root:FindFirstChild(BAV2_ANG); if a then a:Destroy() end
                    local b = root:FindFirstChild(BAV2_ATT); if b then b:Destroy() end
                end)
            end
            BatBypass.angularVelocity = nil
            BatBypass.attachment = nil
        end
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
                lv.VectorVelocity = _V3zero
                lv.Parent = root
            end
            local f = _clamp(root.AssemblyMass * math.max(speed * 220, 6000), 1000000, 50000000)
            lv.MaxAxesForce = _V3new(f, f, f)
            lv.Enabled = true
            return lv
        end
        local function stopBatBypassEngine()
            BatBypass.on = false
            BatBypass.pingToken = BatBypass.pingToken + 1
            BatBypass.equipped = false
            BatBypass.target = nil
            BatBypass.targetPlayer = nil
            BatBypass.intendedVelocity = _V3zero
            safeDisconnect(BatBypass.conn); BatBypass.conn = nil
            safeDisconnect(BatBypass.safetyConn); BatBypass.safetyConn = nil
            safeDisconnect(BatBypass.respawnConn); BatBypass.respawnConn = nil
            safeDestroy(BatBypass.sphere); BatBypass.sphere = nil
            resetV1State()
            table.clear(v3Pred)
            local c = LocalPlayer3.Character
            local hum = c and c:FindFirstChildOfClass("Humanoid")
            local root = c and c:FindFirstChild("HumanoidRootPart")
            if hum then hum.AutoRotate = true end
            if BatBypass.angularVelocity then
                pcall(function() BatBypass.angularVelocity.AngularVelocity = _V3zero end)
            end
            removeV2Angular(root)
            clearV3Mover(root)
            if root then
                root.AssemblyAngularVelocity = _V3zero
                root.AssemblyLinearVelocity = root.AssemblyLinearVelocity * 0.25
            end
        end
        local function startModeV1()
            local c = LocalPlayer3.Character
            local root = c and c:FindFirstChild("HumanoidRootPart")
            if root then
                cleanV2Movers(root)
                ensureV2Angular(root)
            end
            BatBypass.conn = RunService3.Heartbeat:Connect(function()
                if not BatBypass.on or BatBypass.mode ~= "V1" then return end
                local char = LocalPlayer3.Character
                local hum  = char and char:FindFirstChildOfClass("Humanoid")
                local hrp  = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp or not hum or hum.Health <= 0 then return end
                cleanV2Movers(hrp)
                if not BatBypass.angularVelocity or not BatBypass.angularVelocity.Parent then
                    ensureV2Angular(hrp)
                end
                if not BatBypass.equipped then
                    BatBypass.equipped = true
                    if not char:FindFirstChildOfClass("Tool") then
                        local b = getBatTool(char)
                        if b then pcall(function() hum:EquipTool(b) end) end
                    end
                end
                local target, dist = pickTargetPart(hrp)
                if not target then
                    BatBypass.target = nil
                    hum.AutoRotate = true
                    if BatBypass.angularVelocity then
                        BatBypass.angularVelocity.AngularVelocity = _V3zero
                    end
                    return
                end
                BatBypass.target = target
                local aimPos = target.Position
                    + target.CFrame.LookVector * (target.AssemblyLinearVelocity.Magnitude < 0.1 and 1.5 or 5)
                local delta = aimPos - hrp.Position
                local flat  = _V3new(delta.X, 0, delta.Z)
                hum.AutoRotate = false
                if delta.Magnitude > 0.01 and flat.Magnitude > 0.01 then
                    local curY   = hrp.Orientation.Y
                    local yawD   = (math.deg(math.atan2(-flat.X, -flat.Z)) - curY + 180) % 360 - 180
                    local curX   = hrp.Orientation.X
                    local pitchD = (math.deg(math.atan2(delta.Y, flat.Magnitude)) - curX + 180) % 360 - 180
                    local rotY   = _clamp(math.rad(yawD)   * 40, -28, 28)
                    local rotX   = _clamp(math.rad(pitchD) * 40, -28, 28)
                    local yawR   = math.rad(hrp.Orientation.Y)
                    local fwd    = _V3new(math.cos(yawR), 0, -math.sin(yawR))
                    BatBypass.angularVelocity.AngularVelocity = _V3new(0, rotY, 0) + fwd * rotX
                else
                    BatBypass.angularVelocity.AngularVelocity = _V3zero
                end
                local spd = tonumber(_G._StrikeBatBypassSpeed) or tonumber(BatBypass.speed) or 60
                BatBypass.intendedVelocity =
                    (flat.Magnitude > 0.1 and flat.Unit * spd or _V3zero)
                    + (math.abs(delta.Y) > 0.8
                        and _V3new(0, math.sign(delta.Y) * spd, 0)
                        or  _V3new(0, -2, 0))
                hrp.AssemblyLinearVelocity = BatBypass.intendedVelocity
                _G._RaVeLiveSpeed = { v = spd, t = os.clock() }
                if flat.Magnitude > 0.3 then
                    pcall(function() hum:Move(flat.Unit, false) end)
                else
                    pcall(function() hum:Move(_V3zero, false) end)
                end
                if dist <= (BatBypass.swingRange or 12) then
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
            BatBypass.safetyConn = RunService3.RenderStepped:Connect(function()
                if not BatBypass.on or BatBypass.mode ~= "V1" then return end
                local char = LocalPlayer3.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if not hrp or not hum then return end
                if BatBypass.target and BatBypass.target.Parent then
                    local delta = BatBypass.target.Position - hrp.Position
                    local flat = _V3new(delta.X, 0, delta.Z)
                    if flat.Magnitude > 0.3 then
                        pcall(function() hum:Move(flat.Unit, false) end)
                    end
                    if math.abs(hrp.AssemblyLinearVelocity.X - BatBypass.intendedVelocity.X) > 30
                       or math.abs(hrp.AssemblyLinearVelocity.Z - BatBypass.intendedVelocity.Z) > 30 then
                        hrp.AssemblyLinearVelocity = BatBypass.intendedVelocity
                    end
                end
                local v = hrp.AssemblyLinearVelocity
                if math.abs(v.X) > 350 or math.abs(v.Z) > 350 then
                    hrp.AssemblyLinearVelocity = BatBypass.intendedVelocity
                end
                cleanV2Movers(hrp)
            end)
        end
        local function startModeV2()
            BatBypass.conn = RunService3.RenderStepped:Connect(function(deltaTime)
                if not BatBypass.on or BatBypass.mode ~= "V2" then return end
                local currentCharacter = LocalPlayer3.Character
                local currentRoot = currentCharacter and currentCharacter:FindFirstChild("HumanoidRootPart")
                local currentHumanoid = currentCharacter and currentCharacter:FindFirstChildOfClass("Humanoid")
                if not currentRoot or not currentHumanoid or currentHumanoid.Health <= 0 then return end
                if not BatBypass.equipped then
                    BatBypass.equipped = true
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
                    currentRoot.AssemblyAngularVelocity = _V3zero
                    clearV3Mover(currentRoot)
                    return
                end
                BatBypass.targetPlayer = targetPlayer
                local speed = _clamp(tonumber(_G._StrikeBatBypassSpeed) or tonumber(BatBypass.speed) or 60, 1, 500)
                currentHumanoid.AutoRotate = false
                local now = _tick()
                local tPos = tRoot.Position
                local rec = v3Pred[tRoot]
                local vel
                if not rec then
                    v3Pred[tRoot] = { pos = tPos, time = now, vel = _V3zero }
                    vel = _V3zero
                else
                    local dt = _clamp(now - rec.time, 1 / 120, 0.25)
                    local raw = (tPos - rec.pos) / dt
                    rec.vel = rec.vel:Lerp(raw.Magnitude > 80 and raw.Unit * 80 or raw, 0.25)
                    rec.pos, rec.time = tPos, now
                    vel = rec.vel
                end
                local aim = tPos + vel * _clamp(vel.Magnitude / 130, 0.05, 0.12) + _V3new(0, 1, 0)
                local d = aim - currentRoot.Position
                local dirUnit = d.Magnitude > 0.01 and d.Unit or _V3zero
                local flat = _V3new(d.X, 0, d.Z)
                if d.Magnitude > 0.01 and flat.Magnitude > 0.01 then
                    local yawErr = (math.deg(math.atan2(-flat.X, -flat.Z)) - currentRoot.Orientation.Y + 180) % 360 - 180
                    local pitchErr = (math.deg(math.atan2(d.Y, flat.Magnitude)) - currentRoot.Orientation.X + 180) % 360 - 180
                    local yawRate = _clamp(math.rad(yawErr) * 285, -28, 28)
                    local pitchRate = _clamp(math.rad(pitchErr) * 285, -28, 28)
                    local yawRad = math.rad(currentRoot.Orientation.Y)
                    local axis = _V3new(math.cos(yawRad), 0, -math.sin(yawRad))
                    currentRoot.AssemblyAngularVelocity = _V3new(0, yawRate, 0) + axis * pitchRate
                else
                    currentRoot.AssemblyAngularVelocity = _V3zero
                end
                local off = aim + dirUnit * 2.8 + _V3new(0, 4.75, 0) - currentRoot.Position
                local hOff = _V3new(off.X, 0, off.Z)
                local hVel = hOff.Magnitude > 0.1 and hOff.Unit * speed or _V3zero
                local vVel = math.abs(off.Y) > 0.1 and _V3new(0, math.sign(off.Y) * 52, 0) or _V3new(0, -2, 0)
                local lv = ensureV3Mover(currentRoot, speed)
                local k = 1 - math.exp(-math.max(deltaTime or 1 / 60, 0) * 26)
                lv.VectorVelocity = lv.VectorVelocity:Lerp(hVel + vVel, k)
                _G._RaVeLiveSpeed = { v = speed, t = os.clock() }
                if hOff.Magnitude > 0.5 then currentHumanoid:Move(hOff.Unit, false) end
                local tool = currentCharacter:FindFirstChildOfClass("Tool")
                if tool and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap")) then
                    if now - (BatBypass.lastActivationTime or 0) >= 0.08 then
                        BatBypass.lastActivationTime = now
                        pcall(tool.Activate, tool)
                        local re = tool:FindFirstChildWhichIsA("RemoteEvent")
                        if re then re:FireServer() end
                    end
                end
            end)
        end
        local function startBatBypassEngine(mode)
            stopBatBypassEngine()
            local norm = normalizeBatBypassMode(mode)
            BatBypass.mode = norm
            BatBypass.on = true
            BatBypass.equipped = false
            BatBypass.target = nil
            BatBypass.targetPlayer = nil
            BatBypass.intendedVelocity = _V3zero
            BatBypass.lastActivationTime = 0
            BatBypass.speed = tonumber(_G._StrikeBatBypassSpeed) or 60
            BatBypass.hitDist = tonumber(_G._StrikeBatBypassHitDist) or 13
            if norm == "V1" then
                startModeV1()
            elseif norm == "V2" then
                startModeV2()
            else
                startModeV3()
            end
        end
        local function startBatBypass()
            if _G._StrikeSuppressBodyLock then
                pcall(_G._StrikeSuppressBodyLock, "batBypass")
            end
            if _G._VezyBatAimbotOn == true then
                if type(_G._StrikeSetAimbotToggle) == "function" then
                    pcall(_G._StrikeSetAimbotToggle, false)
                end
                if _G._VezyBatAimbotOn == true and _G.VezyStopBatAimbot then
                    pcall(_G.VezyStopBatAimbot)
                end
                if type(_G._StrikeSetMobileBtnState) == "function" then
                    pcall(_G._StrikeSetMobileBtnState, "batLock", false)
                end
            end
            if _G._StrikeTPBatOn == true then
                if _G._AdaptTpBatForceOff then
                    pcall(_G._AdaptTpBatForceOff)
                elseif _G._StrikeStopTPBat then
                    pcall(_G._StrikeStopTPBat)
                end
            end
            _G._StrikeBatBypassOn = true
            startBatBypassEngine(_G._StrikeBatBypassMode)
            return true
        end
        local function stopBatBypass()
            _G._StrikeBatBypassOn = false
            stopBatBypassEngine()
            if _G._StrikeUnsuppressBodyLock then
                pcall(_G._StrikeUnsuppressBodyLock, false, "batBypass")
            end
            return false
        end
        _G._StrikeStartBatBypass = startBatBypass
        _G._StrikeStopBatBypass = stopBatBypass
        _G._StrikeToggleBatBypass = function()
            if _G._StrikeBatBypassOn == true then
                return stopBatBypass()
            end
            return startBatBypass()
        end
        _G._StrikeSetBatBypassMode = function(mode)
            local norm = normalizeBatBypassMode(mode)
            _G._StrikeBatBypassMode = norm
            BatBypass.mode = norm
            if _G._StrikeRefreshBatBypassMode then
                pcall(_G._StrikeRefreshBatBypassMode)
            end
            if _G._StrikeBatBypassOn == true then
                startBatBypassEngine(norm)
            end
        end
        _G._StrikeSetBatBypassSpeed = function(spd)
            local num = _clamp(tonumber(spd) or 60, 1, 200)
            _G._StrikeBatBypassSpeed = num
            BatBypass.speed = num
        end
        _G._StrikeBatBypassRuntime = {
            Destroy = function()
                stopBatBypass()
                if _G._StrikeBatBypassRuntime then
                    _G._StrikeBatBypassRuntime = nil
                end
            end,
        }
        if wantedBatBypass then
            startBatBypass()
        end
    end
    do
        if _G._StrikeLockEnemyRuntime and type(_G._StrikeLockEnemyRuntime.Destroy) == "function" then
            pcall(_G._StrikeLockEnemyRuntime.Destroy)
        end
        if _G._StrikeCountersRuntime and type(_G._StrikeCountersRuntime.Destroy) == "function" then
            pcall(_G._StrikeCountersRuntime.Destroy)
        end
        local _V3zero = Vector3.zero
        local _V3new = Vector3.new
        local _CFlookAt = CFrame.lookAt
        local _clamp = math.clamp
        local _huge = math.huge
        local _tick = tick
        local MEDUSA_COOLDOWN = 25
        _G._StrikeBodyLockOn = _G._StrikeBodyLockOn == true
        _G._StrikeBodyLockRange = _clamp(math.floor((tonumber(_G._StrikeBodyLockRange) or 20) + 0.5), 5, 200)
        _G._StrikeBatCounterOn = _G._StrikeBatCounterOn == true
        _G._StrikeMedusaCounterOn = _G._StrikeMedusaCounterOn == true
        local _destroyed = false
        local _bodyLockConn = nil
        local _bodyLockToken = 0
        local _bodyLockActive = false
        local _blSuppressCount = 0
        local _blSuppressSources = {}
        local _blWasEnabled = false
        local _blRestoreTimer = nil
        local _batCounterConn = nil
        local _batCounterDebounce = false
        local _medusaConns = {}
        local _medusaDebounce = false
        local _medusaLastUsed = 0
        local function isRagdollType(st)
            return st == Enum.HumanoidStateType.Physics
                or st == Enum.HumanoidStateType.Ragdoll
                or st == Enum.HumanoidStateType.FallingDown
        end
        local function _hasActiveAimbotOrBlocker()
            local ap = _G._AutoPath
            return _G._VezyBatAimbotOn == true
                or _G._StrikeBatBypassOn == true
                or _G._StrikeTPBatOn == true
                or (type(ap) == "table" and (ap.L == true or ap.R == true))
        end
        local function _cancelRestoreTimer()
            if _blRestoreTimer then
                pcall(task.cancel, _blRestoreTimer)
                _blRestoreTimer = nil
            end
        end
        local function _syncLockEnemyVisual(state)
            if type(_G._StrikeSetLockEnemyToggle) == "function" then
                pcall(_G._StrikeSetLockEnemyToggle, state == true, true)
            end
        end
        local function _recountSuppressSources()
            local count = 0
            for _, active in pairs(_blSuppressSources) do
                if active then
                    count = count + 1
                end
            end
            _blSuppressCount = count
            return count
        end
        if _G._VezyBatAimbotOn == true then
            _blSuppressSources["aimbot"] = true
        end
        if _G._StrikeBatBypassOn == true then
            _blSuppressSources["batBypass"] = true
        end
        if _G._StrikeTPBatOn == true then
            _blSuppressSources["tpBat"] = true
        end
        if type(_G._AutoPath) == "table" and (_G._AutoPath.L == true or _G._AutoPath.R == true) then
            _blSuppressSources["autoPath"] = true
        end
        _recountSuppressSources()
        local function getClosestTargetBody()
            local char = LocalPlayer3.Character
            if not char then return nil end
            local root = char:FindFirstChild("HumanoidRootPart")
            if not root then return nil end
            local rpos = root.Position
            local closest, minDist = nil, _huge
            for _, plr in ipairs(Players3:GetPlayers()) do
                if plr ~= LocalPlayer3 then
                    local c = plr.Character
                    if c then
                        local tRoot = c:FindFirstChild("HumanoidRootPart")
                        if tRoot then
                            local hum = c:FindFirstChildOfClass("Humanoid")
                            if hum and hum.Health > 0 then
                                local dx = tRoot.Position.X - rpos.X
                                local dy = tRoot.Position.Y - rpos.Y
                                local dz = tRoot.Position.Z - rpos.Z
                                local d = dx * dx + dy * dy + dz * dz
                                if d < minDist then
                                    minDist = d
                                    closest = tRoot
                                end
                            end
                        end
                    end
                end
            end
            return closest
        end
        local function _bodyLockTick()
            local char = LocalPlayer3.Character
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
            local bodyLockRange = _clamp(tonumber(_G._StrikeBodyLockRange) or 20, 5, 200)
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
        local function startBodyLock()
            if _destroyed then return end
            _bodyLockToken = _bodyLockToken + 1
            local myToken = _bodyLockToken
            _bodyLockActive = true
            disconnect(_bodyLockConn)
            _bodyLockConn = nil
            local acc = 0
            local conn = nil
            conn = RunService3.Heartbeat:Connect(function(dt)
                if _destroyed or not _bodyLockActive or _bodyLockToken ~= myToken or _G._StrikeBodyLockOn ~= true then
                    disconnect(conn)
                    if _bodyLockConn == conn then
                        _bodyLockConn = nil
                    end
                    return
                end
                if _blSuppressCount > 0 or _hasActiveAimbotOrBlocker() then
                    return
                end
                acc = acc + dt
                if acc < 0.033 then return end
                acc = 0
                _bodyLockTick()
            end)
            _bodyLockConn = conn
        end
        local function stopBodyLock()
            _bodyLockToken = _bodyLockToken + 1
            _bodyLockActive = false
            disconnect(_bodyLockConn)
            _bodyLockConn = nil
            local c = LocalPlayer3.Character
            local root = c and c:FindFirstChild("HumanoidRootPart")
            if root then
                root.AssemblyAngularVelocity = _V3zero
                if not _hasActiveAimbotOrBlocker() then
                    root.AssemblyLinearVelocity = _V3new(root.AssemblyLinearVelocity.X, -0.1, root.AssemblyLinearVelocity.Z)
                end
            end
            local hum2 = c and c:FindFirstChildOfClass("Humanoid")
            if hum2 and not _hasActiveAimbotOrBlocker() then
                hum2.AutoRotate = true
            end
        end
        local function _suppressBodyLock(source)
            if _destroyed then return end
            source = source or "__default"
            if _blSuppressSources[source] then
                return
            end
            _blSuppressSources[source] = true
            _recountSuppressSources()
            _cancelRestoreTimer()
            if _G._StrikeBodyLockOn == true then
                _blWasEnabled = true
            end
            _G._StrikeBodyLockOn = false
            stopBodyLock()
            _syncLockEnemyVisual(false)
        end
        local function _unsuppressBodyLock(delayed, source)
            if _destroyed then return end
            source = source or "__default"
            if not _blSuppressSources[source] then
                return
            end
            _blSuppressSources[source] = nil
            _recountSuppressSources()
            if _blSuppressCount == 0 and not _hasActiveAimbotOrBlocker() and (_G._StrikeBodyLockOn == true or _blWasEnabled) then
                _cancelRestoreTimer()
                local function restore()
                    _blRestoreTimer = nil
                    if not _destroyed and _blSuppressCount == 0 and not _hasActiveAimbotOrBlocker() and (_G._StrikeBodyLockOn == true or _blWasEnabled) then
                        _blWasEnabled = false
                        _G._StrikeBodyLockOn = true
                        startBodyLock()
                        _syncLockEnemyVisual(true)
                    end
                end
                if delayed then
                    _blRestoreTimer = task.delay(1, restore)
                else
                    restore()
                end
            end
        end
        _G._StrikeSuppressBodyLock = _suppressBodyLock
        _G._StrikeUnsuppressBodyLock = _unsuppressBodyLock
        _G._StrikeSetBodyLock = function(on)
            if _destroyed then return end
            local wanted = on == true
            if wanted then
                if _blSuppressCount == 0 and not _hasActiveAimbotOrBlocker() then
                    _blWasEnabled = false
                    _cancelRestoreTimer()
                    _G._StrikeBodyLockOn = true
                    startBodyLock()
                    _syncLockEnemyVisual(true)
                else
                    _blWasEnabled = true
                    _G._StrikeBodyLockOn = false
                    stopBodyLock()
                    _syncLockEnemyVisual(false)
                end
            else
                _blWasEnabled = false
                _cancelRestoreTimer()
                _G._StrikeBodyLockOn = false
                stopBodyLock()
                _syncLockEnemyVisual(false)
            end
        end
        local function stopBatCounter()
            local wasSwinging = _batCounterDebounce
            disconnect(_batCounterConn)
            _batCounterConn = nil
            _batCounterDebounce = false
            if wasSwinging then
                _unsuppressBodyLock(false, "batCounter")
            end
        end
        local function startBatCounter()
            if _batCounterConn then return end
            _batCounterConn = RunService3.Heartbeat:Connect(function()
                if _G._StrikeBatCounterOn ~= true or _batCounterDebounce then return end
                local char = LocalPlayer3.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if hum and isRagdollType(hum:GetState()) then
                    _batCounterDebounce = true
                    _suppressBodyLock("batCounter")
                    task.spawn(function()
                        task.wait(0.15)
                        local bat = findBat(false)
                        if bat and char.Parent then
                            if bat.Parent ~= char then
                                pcall(function() hum:EquipTool(bat) end)
                                task.wait(0.05)
                            end
                            local remote = bat:FindFirstChildOfClass("RemoteEvent")
                            if remote then
                                pcall(function() remote:FireServer() end)
                                task.wait(0.1)
                                pcall(function() remote:FireServer() end)
                            else
                                pcall(function() bat:Activate() end)
                                task.wait(0.1)
                                pcall(function() bat:Activate() end)
                            end
                        end
                        task.wait(0.3)
                        _batCounterDebounce = false
                        _unsuppressBodyLock(true, "batCounter")
                    end)
                end
            end)
        end
        local function stopMedusaCounter()
            for _, c in ipairs(_medusaConns) do
                disconnect(c)
            end
            _medusaConns = {}
        end
        local function useMedusaCounter()
            if _medusaDebounce or (_tick() - _medusaLastUsed < MEDUSA_COOLDOWN) then return end
            local char = LocalPlayer3.Character
            if not char then return end
            _medusaDebounce = true
            local med = nil
            local bp = LocalPlayer3:FindFirstChildOfClass("Backpack") or LocalPlayer3:FindFirstChild("Backpack")
            for _, container in ipairs({ char, bp }) do
                if container and not med then
                    for _, t in ipairs(container:GetChildren()) do
                        if t:IsA("Tool") then
                            local n = t.Name:lower()
                            if n:find("medusa", 1, true) or n:find("head", 1, true) or n:find("stone", 1, true) then
                                med = t
                                break
                            end
                        end
                    end
                end
            end
            if med then
                if med.Parent ~= char then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    if hum then
                        pcall(function() hum:EquipTool(med) end)
                    end
                end
                pcall(function() med:Activate() end)
                _medusaLastUsed = _tick()
            end
            _medusaDebounce = false
        end
        local function setupMedusaCounter(char)
            stopMedusaCounter()
            if not char or _G._StrikeMedusaCounterOn ~= true then return end
            local function watchPart(part)
                if part:IsA("BasePart") then
                    table.insert(_medusaConns, part:GetPropertyChangedSignal("Anchored"):Connect(function()
                        if _G._StrikeMedusaCounterOn == true and part.Anchored and part.Transparency == 1 then
                            useMedusaCounter()
                        end
                    end))
                end
            end
            for _, p in ipairs(char:GetDescendants()) do
                watchPart(p)
            end
            table.insert(_medusaConns, char.DescendantAdded:Connect(watchPart))
        end
        _G._StrikeSetBatCounter = function(on)
            _G._StrikeBatCounterOn = on == true
            if _G._StrikeBatCounterOn then
                startBatCounter()
            else
                stopBatCounter()
            end
        end
        _G._StrikeSetMedusaCounter = function(on)
            _G._StrikeMedusaCounterOn = on == true
            if _G._StrikeMedusaCounterOn and LocalPlayer3.Character then
                setupMedusaCounter(LocalPlayer3.Character)
            else
                stopMedusaCounter()
            end
        end
        keepConnection(LocalPlayer3.CharacterRemoving:Connect(function()
            stopBatCounter()
            stopMedusaCounter()
            stopBodyLock()
        end))
        keepConnection(LocalPlayer3.CharacterAdded:Connect(function(char)
            task.wait(0.2)
            if _destroyed then return end
            if _G._StrikeBodyLockOn == true and _blSuppressCount == 0 and not _hasActiveAimbotOrBlocker() then
                startBodyLock()
                _syncLockEnemyVisual(true)
            end
            if _G._StrikeMedusaCounterOn == true then
                setupMedusaCounter(char)
            else
                stopMedusaCounter()
            end
            if _G._StrikeBatCounterOn == true then
                startBatCounter()
            end
        end))
        _G._StrikeLockEnemyRuntime = {
            Destroy = function()
                _destroyed = true
                _cancelRestoreTimer()
                _blSuppressSources = {}
                _blSuppressCount = 0
                _blWasEnabled = false
                stopBodyLock()
                if _G._StrikeLockEnemyRuntime then
                    _G._StrikeLockEnemyRuntime = nil
                end
            end,
        }
        _G._StrikeCountersRuntime = {
            Destroy = function()
                stopBatCounter()
                stopMedusaCounter()
                _medusaDebounce = false
                _medusaLastUsed = 0
                if _G._StrikeCountersRuntime then
                    _G._StrikeCountersRuntime = nil
                end
            end,
        }
        if _G._StrikeBodyLockOn == true then
            _G._StrikeSetBodyLock(true)
        end
        if _G._StrikeBatCounterOn == true then
            startBatCounter()
        end
        if _G._StrikeMedusaCounterOn == true and LocalPlayer3.Character then
            setupMedusaCounter(LocalPlayer3.Character)
        end
    end
    if _G._StrikeE01Gui and _G._StrikeE01Gui.Parent then
        pcall(function()
            _G._StrikeE01Gui:Destroy()
        end)
    end
    _G._StrikeE01Gui = nil
    _G._StrikeE01StartedAt = nil
    _G._StrikeShowE01Warning = _G._StrikeShowE01Warning == true
    local function StrikeIsCarrying()
        local char = LocalPlayer3.Character
        if not char then
            return false
        end
        if type(_G._CandyIsCarrying) == "function" then
            local okCarry, resCarry = pcall(_G._CandyIsCarrying, char)
            if okCarry and resCarry == true then
                return true
            end
        end
        for _, child in ipairs(char:GetChildren()) do
            local name = child.Name:lower()
            if name:find("brain", 1, true) or name:find("animal", 1, true) or name:find("carry", 1, true) or name:find("steal", 1, true) then
                return true
            end
        end
        local hum = char:FindFirstChildOfClass("Humanoid")
        return hum and hum.WalkSpeed > 0 and hum.WalkSpeed <= 25 and hum.WalkSpeed ~= 16
    end
    local function StrikeSyncE01Theme(col)
        local sg = _G._StrikeE01Gui
        if not sg then
            return
        end
        local bar = sg:FindFirstChild("Bar")
        if not bar then
            return
        end
        local themeCol = col or _G._StrikeAccent or Color3.fromRGB(180, 180, 190)
        local stroke = bar:FindFirstChild("BarStroke") or bar:FindFirstChildOfClass("UIStroke")
        if stroke then
            stroke.Color = themeCol
        end
        local bgImg = bar:FindFirstChild("BgImage")
        local overlay = bar:FindFirstChild("BgOverlay")
        local bgId = cleanAssetId(_G._VezyBgImageId)
        if bgImg and bgImg:IsA("ImageLabel") then
            if bgId ~= "" then
                bgImg.Image = thumbnailUrl(bgId)
                if type(_G._StrikeApplyBgFocusRect) == "function" then
                    pcall(_G._StrikeApplyBgFocusRect, bgImg, bgId, true)
                end
                bgImg.ImageTransparency = 1 - math.clamp(tonumber(_G._VezyBgOpacity) or 1, 0, 1)
                bgImg.BackgroundTransparency = 1
                bgImg.Visible = true
            else
                bgImg.Image = ""
                bgImg.Visible = false
            end
        end
        if overlay and overlay:IsA("Frame") then
            overlay.BackgroundTransparency = (bgId ~= "") and 0.42 or 1
        end
    end
    _G._StrikeSyncE01Theme = StrikeSyncE01Theme
    local function StrikeCreateE01Gui()
        if _G._StrikeE01Gui and _G._StrikeE01Gui.Parent then
            return _G._StrikeE01Gui
        end
        local sg = Instance.new("ScreenGui")
        sg.Name = "StrikeE01Warning"
        sg.DisplayOrder = 2000000000
        mountScreenGui(sg)
        keepInstance(sg)
        local bar = Instance.new("Frame")
        bar.Name, bar.AnchorPoint, bar.Position, bar.Size = "Bar", Vector2.new(0.5, 0), UDim2.new(0.5, 0, 0, 24), UDim2.new(0, 250, 0, 58)
        bar.BackgroundColor3, bar.BackgroundTransparency, bar.BorderSizePixel, bar.ClipsDescendants, bar.Parent = Color3.fromRGB(10, 10, 14), 0.05, 0, true, sg
        Instance.new("UIScale", bar).Scale = 0.9
        Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 16)
        local stroke = Instance.new("UIStroke", bar)
        stroke.Name, stroke.Color, stroke.Thickness, stroke.Transparency = "BarStroke", _G._StrikeAccent or Color3.fromRGB(180, 180, 190), 1.6, 0.15
        local bgImg = Instance.new("ImageLabel", bar)
        bgImg.Name, bgImg.Size, bgImg.ScaleType, bgImg.ZIndex, bgImg.ClipsDescendants = "BgImage", UDim2.fromScale(1, 1), Enum.ScaleType.Crop, 1, true
        bgImg.BackgroundColor3, bgImg.BorderSizePixel = Color3.fromRGB(10, 10, 14), 0
        Instance.new("UICorner", bgImg).CornerRadius = UDim.new(0, 16)
        local overlay = Instance.new("Frame", bar)
        overlay.Name, overlay.Size, overlay.BackgroundColor3, overlay.BackgroundTransparency, overlay.BorderSizePixel, overlay.ZIndex = "BgOverlay", UDim2.fromScale(1, 1), Color3.new(0, 0, 0), 0.42, 0, 2
        Instance.new("UICorner", overlay).CornerRadius = UDim.new(0, 16)
        local textFrame = Instance.new("Frame", bar)
        textFrame.Name, textFrame.AnchorPoint, textFrame.Position, textFrame.Size = "TextFrame", Vector2.new(0.5, 0.5), UDim2.new(0.5, 0, 0.5, 0), UDim2.new(1, -20, 0, 42)
        textFrame.BackgroundTransparency, textFrame.ZIndex = 1, 5
        local title = Instance.new("TextLabel", textFrame)
        title.Name, title.Size, title.BackgroundTransparency, title.Font, title.Text, title.TextSize = "Title", UDim2.new(1, 0, 0.5, -1), 1, Enum.Font.GothamBlack, "WARNING E01", 14
        title.TextColor3, title.TextXAlignment, title.TextYAlignment, title.ZIndex = Color3.new(1, 1, 1), Enum.TextXAlignment.Center, Enum.TextYAlignment.Bottom, 6
        title.TextStrokeColor3, title.TextStrokeTransparency = Color3.new(0, 0, 0), 0.25
        local sub = Instance.new("TextLabel", textFrame)
        sub.Name, sub.Position, sub.Size, sub.BackgroundTransparency, sub.Font, sub.Text, sub.TextSize = "Sub", UDim2.new(0, 0, 0.5, 1), UDim2.new(1, 0, 0.5, -1), 1, Enum.Font.GothamBold, "SAFE IN 3.00s", 13
        sub.TextColor3, sub.TextXAlignment, sub.TextYAlignment, sub.ZIndex = Color3.fromRGB(235, 235, 240), Enum.TextXAlignment.Center, Enum.TextYAlignment.Top, 6
        sub.TextStrokeColor3, sub.TextStrokeTransparency = Color3.new(0, 0, 0), 0.25
        _G._StrikeE01Gui = sg
        StrikeSyncE01Theme()
        return sg
    end
    keepConnection(RunService3.Heartbeat:Connect(function()
        if not _G._StrikeShowE01Warning or not StrikeIsCarrying() then
            if _G._StrikeE01Gui then
                _G._StrikeE01Gui.Enabled = false
            end
            _G._StrikeE01StartedAt = nil
            return
        end
        _G._StrikeE01StartedAt = _G._StrikeE01StartedAt or tick()
        local duration = 3.0
        local remaining = math.max(0, duration - (tick() - _G._StrikeE01StartedAt))
        local sg = StrikeCreateE01Gui()
        if not sg then
            return
        end
        sg.Enabled = true
        local finished = remaining <= 0
        local bar = sg:FindFirstChild("Bar")
        if not bar then
            return
        end
        local textFrame = bar:FindFirstChild("TextFrame")
        local title = textFrame and textFrame:FindFirstChild("Title")
        local sub = textFrame and textFrame:FindFirstChild("Sub")
        local green, white = Color3.fromRGB(85, 255, 125), Color3.fromRGB(235, 235, 240)
        if title then
            title.Text = "WARNING E01"
            title.TextColor3 = Color3.new(1, 1, 1)
        end
        if sub then
            sub.Text = finished and "READY TO STEAL" or string.format("SAFE IN %.2fs", remaining)
            sub.TextColor3 = finished and green or white
        end
    end))
    do
        local resetCooldown, resetThread, stopResetSequence, cameraLocked, lockedCamCF, lastReq = false, nil, false, false, nil, 0
        local function instaReset()
            local now = os.clock()
            if now - lastReq < 0.75 or resetCooldown then return end
            lastReq, resetCooldown, stopResetSequence = now, true, false
            local char = LocalPlayer3.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not hum then resetCooldown = false; return end
            local cam = workspace.CurrentCamera
            if cam then lockedCamCF = cam.CFrame; cameraLocked = true; cam.CFrame = lockedCamCF end
            resetThread = task.spawn(function()
                local origHH = hum.HipHeight
                local okReset = false
                for _ = 1, 40 do
                    if not char.Parent or hum.Health <= 0 or LocalPlayer3.Character ~= char or stopResetSequence then
                        okReset = true; break
                    end
                    pcall(function()
                        hum.HipHeight, hum.AutoRotate = 1e30, true
                        for _, part in ipairs(char:GetChildren()) do
                            if part:IsA("BasePart") then part.CanCollide = false end
                        end
                    end)
                    task.wait(0.05)
                end
                if not okReset and char.Parent and hum.Health > 0 then
                    pcall(function() hum.Health = 0 end)
                    task.wait(0.1)
                    okReset = (not char.Parent or hum.Health <= 0)
                end
                if not okReset and char.Parent and hum then
                    pcall(function()
                        hum.HipHeight = origHH
                        for _, part in ipairs(char:GetChildren()) do
                            if part:IsA("BasePart") then part.CanCollide = true end
                        end
                    end)
                end
                cameraLocked, resetCooldown, resetThread, stopResetSequence = false, false, nil, false
            end)
        end
        keepConnection(LocalPlayer3.CharacterAdded:Connect(function()
            stopResetSequence = true
            if resetThread then pcall(task.cancel, resetThread); resetThread = nil end
            resetCooldown, cameraLocked = false, false
        end))
        keepConnection(RunService3.RenderStepped:Connect(function()
            local cam = workspace.CurrentCamera
            if cameraLocked and lockedCamCF and cam then cam.CFrame = lockedCamCF end
        end))
        _G.InstaResetLoaded = true
        _G.InstaReset = { Trigger = instaReset }
        _G._StrikeInstaReset = instaReset
        _G._CandyInstaReset = instaReset
        _G.StrikeDoInstaReset = instaReset
    end
    if _G._StrikeVisualESPRuntime and type(_G._StrikeVisualESPRuntime.Destroy) == "function" then
        pcall(_G._StrikeVisualESPRuntime.Destroy)
    end
    if _G._StrikeAvatarESPRuntime and type(_G._StrikeAvatarESPRuntime.Destroy) == "function" then
        pcall(_G._StrikeAvatarESPRuntime.Destroy)
    end
    local visualGui = Instance.new("ScreenGui")
    visualGui.Name = "StrikeRuntime3ESP"
    visualGui.DisplayOrder = 999900
    mountScreenGui(visualGui)
    keepInstance(visualGui)
    local visualEntries = {}
    local visualRuntime = { connections = {} }
    local function removeVisual(player)
        local entry = visualEntries[player]
        if not entry then
            return
        end
        for _, object in pairs(entry) do
            if typeof(object) == "Instance" then
                pcall(function()
                    object:Destroy()
                end)
            end
        end
        visualEntries[player] = nil
    end
    local function makeVisual(player)
        if player == LocalPlayer3 then
            return nil
        end
        removeVisual(player)
        local accent = _G._StrikeAccent or Color3.fromRGB(255, 255, 255)
        local box = Instance.new("Frame")
        box.Name = "Box_" .. player.Name
        box.BackgroundColor3 = accent
        box.BackgroundTransparency = math.clamp(tonumber(_G._AdaptESPBoxFill) or 0.46, 0, 1)
        box.BorderSizePixel = 0
        box.Visible = false
        box.ZIndex = 30
        box.Parent = visualGui
        local stroke = Instance.new("UIStroke")
        stroke.Color = accent
        stroke.Thickness = 1.2
        stroke.Parent = box
        local tracer = Instance.new("Frame")
        tracer.Name = "Tracer_" .. player.Name
        tracer.AnchorPoint = Vector2.new(0.5, 0.5)
        tracer.BackgroundColor3 = accent
        tracer.BorderSizePixel = 0
        tracer.Visible = false
        tracer.ZIndex = 29
        tracer.Parent = visualGui
        local entry = { box = box, stroke = stroke, tracer = tracer, character = nil, highlight = nil, avatar = nil }
        visualEntries[player] = entry
        return entry
    end
    local function ensureCharacterVisuals(player, entry, character)
        if entry.character == character and entry.highlight and entry.highlight.Parent and entry.avatar and entry.avatar.Parent then
            return
        end
        if entry.highlight then
            entry.highlight:Destroy()
        end
        if entry.avatar then
            entry.avatar:Destroy()
        end
        entry.character = character
        entry.highlight = nil
        entry.avatar = nil
        if not character then
            return
        end
        local highlight = Instance.new("Highlight")
        highlight.Name = "StrikeRuntime3Highlight"
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.FillTransparency = 0.55
        highlight.OutlineTransparency = 0
        highlight.Adornee = character
        highlight.Parent = character
        entry.highlight = highlight
        local head = character:FindFirstChild("Head")
        if head then
            local accent = _G._StrikeAccent or Color3.fromRGB(255, 255, 255)
            local avatar = Instance.new("BillboardGui")
            avatar.Name = "StrikeRuntime3Avatar"
            avatar.Size = UDim2.fromOffset(68, 68)
            avatar.StudsOffset = Vector3.new(3.2, 2.2, 0)
            avatar.AlwaysOnTop = true
            avatar.LightInfluence = 0
            avatar.Adornee = head
            avatar.Parent = head

            local rootFrame = Instance.new("Frame")
            rootFrame.Size = UDim2.fromScale(1, 1)
            rootFrame.BackgroundTransparency = 1
            rootFrame.Parent = avatar

            local accentParts = {}

            local function buildWingSide(isLeft)
                local wing = Instance.new("Frame")
                wing.Name = isLeft and "WingLeft" or "WingRight"
                wing.AnchorPoint = Vector2.new(isLeft and 1 or 0, 0.5)
                wing.Position = UDim2.fromScale(isLeft and 0.27 or 0.73, 0.44)
                wing.Size = UDim2.fromScale(0.24, 0.40)
                wing.BackgroundTransparency = 1
                wing.BorderSizePixel = 0
                wing.ZIndex = 1
                wing.Parent = rootFrame

                local dir = isLeft and 1 or -1
                local specs = {
                    { ax = isLeft and 1 or 0, px = isLeft and 1 or 0, py = 0.36, sx = 0.92, sy = 0.28, rot = 32 * dir, tr = 0.08 },
                    { ax = 0.5, px = isLeft and 0.18 or 0.82, py = 0.14, sx = 0.32, sy = 0.26, rot = 52 * dir, tr = 0.08 },
                    { ax = isLeft and 1 or 0, px = isLeft and 1 or 0, py = 0.68, sx = 0.80, sy = 0.26, rot = 14 * dir, tr = 0.12 },
                    { ax = 0.5, px = isLeft and 0.24 or 0.76, py = 0.64, sx = 0.26, sy = 0.24, rot = 42 * dir, tr = 0.12 },
                    { ax = isLeft and 1 or 0, px = isLeft and 1.02 or -0.02, py = 0.52, sx = 0.45, sy = 0.44, rot = 0, tr = 0.08 },
                }
                for _, sp in ipairs(specs) do
                    local part = Instance.new("Frame")
                    part.AnchorPoint = Vector2.new(sp.ax, 0.5)
                    part.Position = UDim2.fromScale(sp.px, sp.py)
                    part.Size = UDim2.fromScale(sp.sx, sp.sy)
                    part.Rotation = sp.rot
                    part.BackgroundColor3 = accent
                    part.BackgroundTransparency = sp.tr
                    part.BorderSizePixel = 0
                    part.ZIndex = 1
                    part.Parent = wing
                    accentParts[#accentParts + 1] = part
                end
                return wing
            end

            local wingLeft = buildWingSide(true)
            local wingRight = buildWingSide(false)

            local shieldBorderTop = Instance.new("Frame")
            shieldBorderTop.Name = "ShieldBorderTop"
            shieldBorderTop.AnchorPoint = Vector2.new(0.5, 0.5)
            shieldBorderTop.Position = UDim2.fromScale(0.5, 0.415)
            shieldBorderTop.Size = UDim2.fromScale(0.54, 0.43)
            shieldBorderTop.BackgroundColor3 = accent
            shieldBorderTop.BorderSizePixel = 0
            shieldBorderTop.ZIndex = 2
            shieldBorderTop.Parent = rootFrame
            accentParts[#accentParts + 1] = shieldBorderTop

            local shieldBorderBottom = Instance.new("Frame")
            shieldBorderBottom.Name = "ShieldBorderBottom"
            shieldBorderBottom.AnchorPoint = Vector2.new(0.5, 0.5)
            shieldBorderBottom.Position = UDim2.fromScale(0.5, 0.625)
            shieldBorderBottom.Size = UDim2.fromScale(0.3818, 0.3818)
            shieldBorderBottom.Rotation = 45
            shieldBorderBottom.BackgroundColor3 = accent
            shieldBorderBottom.BorderSizePixel = 0
            shieldBorderBottom.ZIndex = 2
            shieldBorderBottom.Parent = rootFrame
            accentParts[#accentParts + 1] = shieldBorderBottom

            local shieldFillTop = Instance.new("Frame")
            shieldFillTop.Name = "ShieldFillTop"
            shieldFillTop.AnchorPoint = Vector2.new(0.5, 0.5)
            shieldFillTop.Position = UDim2.fromScale(0.5, 0.418)
            shieldFillTop.Size = UDim2.fromScale(0.49, 0.395)
            shieldFillTop.BackgroundColor3 = Color3.fromRGB(11, 15, 25)
            shieldFillTop.BorderSizePixel = 0
            shieldFillTop.ZIndex = 3
            shieldFillTop.Parent = rootFrame

            local shieldFillBottom = Instance.new("Frame")
            shieldFillBottom.Name = "ShieldFillBottom"
            shieldFillBottom.AnchorPoint = Vector2.new(0.5, 0.5)
            shieldFillBottom.Position = UDim2.fromScale(0.5, 0.622)
            shieldFillBottom.Size = UDim2.fromScale(0.3465, 0.3465)
            shieldFillBottom.Rotation = 45
            shieldFillBottom.BackgroundColor3 = Color3.fromRGB(11, 15, 25)
            shieldFillBottom.BorderSizePixel = 0
            shieldFillBottom.ZIndex = 3
            shieldFillBottom.Parent = rootFrame

            local image = Instance.new("ImageLabel")
            image.AnchorPoint = Vector2.new(0.5, 0.5)
            image.Size = UDim2.fromScale(0.39, 0.39)
            image.Position = UDim2.fromScale(0.5, 0.49)
            image.BackgroundColor3 = Color3.fromRGB(22, 29, 47)
            image.BackgroundTransparency = 0.08
            image.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(player.UserId) .. "&w=150&h=150"
            image.ZIndex = 5
            image.Parent = rootFrame
            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(1, 0)
            corner.Parent = image
            local avatarStroke = Instance.new("UIStroke")
            avatarStroke.Thickness = 1.6
            avatarStroke.Color = accent
            avatarStroke.Transparency = 0.12
            avatarStroke.Parent = image

            entry.avatar = avatar
            entry.avatarStroke = avatarStroke
            entry.avatarWingLeft = wingLeft
            entry.avatarWingRight = wingRight
            entry.avatarAccentParts = accentParts
            entry.avatarLastAccent = accent
        end
    end
    local function updateVisual(player, entry, camera)
        local tracker = _G._StrikeShowTracker == true
        local aura = (_G._StrikeAuraESP == true) or tracker
        local boxed = (_G._StrikeBoxedESP == true) or tracker
        local avatarEnabled = _G._StrikeAvatarESP == true
        local character = player.Character
        local root = character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso"))
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        ensureCharacterVisuals(player, entry, character)
        local accent = _G._StrikeAccent or Color3.fromRGB(255, 255, 255)
        entry.box.BackgroundColor3 = accent
        entry.box.BackgroundTransparency = math.clamp(tonumber(_G._AdaptESPBoxFill) or 0.46, 0, 1)
        entry.stroke.Color = accent
        entry.tracer.BackgroundColor3 = accent
        if entry.highlight then
            entry.highlight.FillColor = accent
            entry.highlight.OutlineColor = accent
            entry.highlight.Enabled = aura and root ~= nil and humanoid ~= nil and humanoid.Health > 0
        end
        if entry.avatar then
            local showAvatar = avatarEnabled and root ~= nil and humanoid ~= nil and humanoid.Health > 0
            entry.avatar.Enabled = showAvatar
            if showAvatar then
                local sway = math.sin(tick() * 2.4) * 2.2
                if entry.avatarWingLeft then
                    entry.avatarWingLeft.Rotation = sway
                end
                if entry.avatarWingRight then
                    entry.avatarWingRight.Rotation = -sway
                end
                if entry.avatarLastAccent ~= accent then
                    entry.avatarLastAccent = accent
                    if entry.avatarStroke then
                        entry.avatarStroke.Color = accent
                    end
                    if entry.avatarAccentParts then
                        for _, part in ipairs(entry.avatarAccentParts) do
                            part.BackgroundColor3 = accent
                        end
                    end
                end
            end
        end
        if not root or not humanoid or humanoid.Health <= 0 or not (boxed or tracker) then
            entry.box.Visible = false
            entry.tracer.Visible = false
            return
        end
        local viewport = camera.ViewportSize
        local point, onScreen = camera:WorldToViewportPoint(root.Position)
        onScreen = onScreen and point.Z > 0
        if onScreen then
            local top = camera:WorldToViewportPoint(root.Position + Vector3.new(0, 3.5, 0))
            local bottom = camera:WorldToViewportPoint(root.Position - Vector3.new(0, 3.5, 0))
            local height = math.max(20, math.abs(bottom.Y - top.Y))
            local width = height * 0.58
            entry.box.Size = UDim2.fromOffset(width, height)
            entry.box.Position = UDim2.fromOffset(point.X - width * 0.5, top.Y)
            entry.box.Visible = boxed
            if tracker then
                local from = Vector2.new(viewport.X * 0.5, viewport.Y - 4)
                local to = Vector2.new(point.X, point.Y)
                local delta = to - from
                entry.tracer.Size = UDim2.fromOffset(delta.Magnitude, 1)
                entry.tracer.Position = UDim2.fromOffset((from.X + to.X) * 0.5, (from.Y + to.Y) * 0.5)
                entry.tracer.Rotation = math.deg(math.atan2(delta.Y, delta.X))
                entry.tracer.Visible = true
            else
                entry.tracer.Visible = false
            end
        else
            entry.box.Visible = false
            entry.tracer.Visible = false
        end
    end
    for _, player in ipairs(Players3:GetPlayers()) do
        if player ~= LocalPlayer3 then
            makeVisual(player)
        end
    end
    local antiTpState
    if _G._StrikeAntiTPESP == nil then
        antiTpState = _G._StrikeAntiTpESP == true
    else
        antiTpState = _G._StrikeAntiTPESP == true
    end
    _G._StrikeAntiTPESP = antiTpState
    _G._StrikeAntiTpESP = antiTpState
    local antiTpLastUpper = antiTpState
    local antiTpLastLower = antiTpState
    visualRuntime.connections[#visualRuntime.connections + 1] = Players3.PlayerAdded:Connect(makeVisual)
    visualRuntime.connections[#visualRuntime.connections + 1] = Players3.PlayerRemoving:Connect(removeVisual)
    visualRuntime.connections[#visualRuntime.connections + 1] = RunService3.RenderStepped:Connect(function()
        if destroyed then
            return
        end
        local antiTpUpper = _G._StrikeAntiTPESP == true
        local antiTpLower = _G._StrikeAntiTpESP == true
        if antiTpUpper ~= antiTpLastUpper then
            antiTpState = antiTpUpper
        elseif antiTpLower ~= antiTpLastLower then
            antiTpState = antiTpLower
        end
        _G._StrikeAntiTPESP = antiTpState
        _G._StrikeAntiTpESP = antiTpState
        antiTpLastUpper = antiTpState
        antiTpLastLower = antiTpState
        local camera = workspace.CurrentCamera
        if not camera then
            return
        end
        for _, player in ipairs(Players3:GetPlayers()) do
            if player ~= LocalPlayer3 then
                local entry = visualEntries[player] or makeVisual(player)
                if entry then
                    pcall(updateVisual, player, entry, camera)
                end
            end
        end
    end)
    _G._AdaptESPSetEnabled = function(enabled)
        _G._StrikeAuraESP = enabled == true
        _G._AdaptESPEnabled = enabled == true
    end
    _G._StrikeSetAvatarESP = function(enabled)
        _G._StrikeAvatarESP = enabled == true
    end
    visualRuntime.Destroy = function()
        for _, connection in ipairs(visualRuntime.connections) do
            disconnect(connection)
        end
        visualRuntime.connections = {}
        for player in pairs(visualEntries) do
            removeVisual(player)
        end
        pcall(function()
            visualGui:Destroy()
        end)
        if _G._StrikeVisualESPRuntime == visualRuntime then
            _G._StrikeVisualESPRuntime = nil
        end
    end
    _G._StrikeVisualESPRuntime = visualRuntime
    _G._StrikeAvatarESPRuntime = visualRuntime
    if _G._StrikeAutoStealRuntime and type(_G._StrikeAutoStealRuntime.Destroy) == "function" then
        pcall(_G._StrikeAutoStealRuntime.Destroy)
    end
    local ReplicatedStorage3 = game:GetService("ReplicatedStorage")
    local stealConnection, isStealing = nil, false
    local autoGrabSetDelayRadius = 9
    local autoGrabStopTime = 0.96
    local autoGrabStopEnabled = true
    local function getStealMode()
        return (_G._StrikeAutoStealMode == "V2") and "V2" or "V1"
    end
    local function getStealRadius()
        return math.clamp(tonumber(_G._StrikeChupaStealRadius) or tonumber(tbl18 and tbl18.StealRadius) or 61, 1, 150)
    end
    local function getTriggerRadius()
        return math.clamp(tonumber(_G._StrikeChupaTriggerRadius) or tonumber(tbl18 and tbl18.TriggerRadius) or 14, 1, 150)
    end
    local Steal = {
        AutoStealEnabled = tbl20 and tbl20.AutoSteal == true or false,
        StealRadius = getStealRadius(),
        StealDuration = 1.3,
        StealDelay = 0.25,
        Mode = getStealMode(),
        TriggerRadius = getTriggerRadius(),
        Data = {},
    }
    local stealRuntime = {
        enabled = Steal.AutoStealEnabled,
    }
    local function isMyPlotByName(plotName)
        local plots = workspace:FindFirstChild("Plots")
        if not plots then
            return false
        end
        local plot = plots:FindFirstChild(plotName)
        if not plot then
            return false
        end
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
        local char = LocalPlayer3.Character
        if not char then
            return nil, nil
        end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then
            return nil, nil
        end
        local plots = workspace:FindFirstChild("Plots")
        if not plots then
            return nil, nil
        end
        Steal.Mode = getStealMode()
        Steal.StealRadius = getStealRadius()
        Steal.TriggerRadius = getTriggerRadius()
        local nearestPrompt, nearestDist, nearestName = nil, math.huge, nil
        for _, plot in ipairs(plots:GetChildren()) do
            if not isMyPlotByName(plot.Name) then
                local pods = plot:FindFirstChild("AnimalPodiums")
                if pods then
                    for _, pod in ipairs(pods:GetChildren()) do
                        pcall(function()
                            local base = pod:FindFirstChild("Base")
                            local spawn = base and base:FindFirstChild("Spawn")
                            if spawn then
                                local dist = (spawn.Position - root.Position).Magnitude
                                local maxDetectDist = (Steal.Mode == "V2") and Steal.TriggerRadius or Steal.StealRadius
                                if dist < nearestDist and dist <= maxDetectDist then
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
    local function setStealProgressUI(p)
        pcall(function()
            if _G.StealBar then
                local clamped = math.clamp(tonumber(p) or 0, 0, 1)
                if clamped <= 0 then
                    _G.StealBar.Reset()
                else
                    _G.StealBar.SetState("STEALING")
                    _G.StealBar.SetProgress(clamped)
                end
            end
        end)
    end
    local function executeSteal(prompt, podName)
        if isStealing then
            return
        end
        if math.random(30) == 1 then
            for p in pairs(Steal.Data) do
                if not p.Parent then
                    Steal.Data[p] = nil
                end
            end
        end
        if not Steal.Data[prompt] then
            Steal.Data[prompt] = { hold = {}, trigger = {}, ready = true }
            pcall(function()
                if getconnections then
                    for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                        if c.Function then
                            table.insert(Steal.Data[prompt].hold, c.Function)
                        end
                    end
                    for _, c in ipairs(getconnections(prompt.Triggered)) do
                        if c.Function then
                            table.insert(Steal.Data[prompt].trigger, c.Function)
                        end
                    end
                end
            end)
        end
        local data = Steal.Data[prompt]
        if not data.ready then
            return
        end
        data.ready = false
        isStealing = true
        _G._StrikeStealBusy = true
        setStealProgressUI(0)
        task.spawn(function()
            for _, f in ipairs(data.hold) do
                task.spawn(f)
            end
            local startTime = tick()
            local duration = Steal.StealDuration
            local promptFired = false
            if autoGrabStopEnabled then
                while isStealing and Steal.AutoStealEnabled do
                    local elapsed = tick() - startTime
                    if elapsed >= autoGrabStopTime then
                        break
                    end
                    setStealProgressUI(math.clamp(elapsed / duration, 0, 1))
                    if not prompt.Parent or not prompt.Parent.Parent then
                        break
                    end
                    local char = LocalPlayer3.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then
                        break
                    end
                    task.wait()
                end
                Steal.Mode = getStealMode()
                local stopProgress = (Steal.Mode == "V2") and 0.80 or math.clamp(autoGrabStopTime / duration, 0, 1)
                setStealProgressUI(stopProgress)
                local phase2Timeout = math.max(2.99 - autoGrabStopTime - math.max(duration - autoGrabStopTime, 0), 0.05)
                local phase2Start = tick()
                while isStealing and Steal.AutoStealEnabled do
                    if tick() - phase2Start >= phase2Timeout then
                        setStealProgressUI(0)
                        data.ready = true
                        isStealing = false
                        _G._StrikeStealBusy = false
                        task.wait()
                        local newPrompt, newName = findNearestPrompt()
                        if newPrompt then
                            executeSteal(newPrompt, newName)
                        end
                        return
                    end
                    if not prompt.Parent or not prompt.Parent.Parent then
                        isStealing = false
                        _G._StrikeStealBusy = false
                        setStealProgressUI(0)
                        data.ready = true
                        return
                    end
                    local char = LocalPlayer3.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local dist = (hrp.Position - prompt.Parent.Parent.Position).Magnitude
                        if dist <= autoGrabSetDelayRadius then
                            break
                        elseif dist > Steal.StealRadius then
                            isStealing = false
                            _G._StrikeStealBusy = false
                            setStealProgressUI(0)
                            data.ready = true
                            return
                        end
                    end
                    task.wait()
                end
                if isStealing and Steal.AutoStealEnabled then
                    local fillStart = tick()
                    local fillDuration = math.max(duration - autoGrabStopTime, 0.05)
                    while true do
                        local fp = math.clamp((tick() - fillStart) / fillDuration, 0, 1)
                        setStealProgressUI(stopProgress + fp * (1 - stopProgress))
                        if fp >= 1 and not promptFired then
                            promptFired = true
                            pcall(function()
                                for _, f in ipairs(data.trigger) do
                                    task.spawn(f)
                                end
                                local remote = ReplicatedStorage3:FindFirstChild("StealAnimal")
                                if remote and podName then
                                    remote:FireServer(podName)
                                end
                                if prompt then
                                    prompt:Fire()
                                end
                            end)
                            break
                        end
                        task.wait()
                    end
                end
            else
                while isStealing and Steal.AutoStealEnabled do
                    local elapsed = tick() - startTime
                    local progress = math.clamp(elapsed / duration, 0, 1)
                    setStealProgressUI(progress)
                    if not prompt.Parent or not prompt.Parent.Parent then
                        break
                    end
                    local char = LocalPlayer3.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.StealRadius then
                        break
                    end
                    if elapsed >= duration and not promptFired then
                        promptFired = true
                        pcall(function()
                            for _, f in ipairs(data.trigger) do
                                task.spawn(f)
                            end
                            local remote = ReplicatedStorage3:FindFirstChild("StealAnimal")
                            if remote and podName then
                                remote:FireServer(podName)
                            end
                            if prompt then
                                prompt:Fire()
                            end
                        end)
                        break
                    end
                    task.wait()
                end
            end
            setStealProgressUI(0)
            data.ready = true
            isStealing = false
            _G._StrikeStealBusy = false
        end)
    end
    local function startAutoSteal()
        Steal.Mode = getStealMode()
        Steal.StealRadius = getStealRadius()
        Steal.TriggerRadius = getTriggerRadius()
        Steal.AutoStealEnabled = true
        stealRuntime.enabled = true
        if tbl20 then
            tbl20.AutoSteal = true
        end
        if tbl18 then
            tbl18.AutoStealEnabled = true
        end
        if stealConnection then
            local connected = false
            pcall(function()
                connected = stealConnection.Connected == true
            end)
            if connected then
                return true
            end
            disconnect(stealConnection)
            stealConnection = nil
        end
        stealConnection = keepConnection(RunService3.Heartbeat:Connect(function()
            if not Steal.AutoStealEnabled or isStealing then
                return
            end
            local p, n = findNearestPrompt()
            if p then
                executeSteal(p, n)
            end
        end))
        return true
    end
    local function stopAutoSteal()
        disconnect(stealConnection)
        stealConnection = nil
        isStealing = false
        _G._StrikeStealBusy = false
        Steal.AutoStealEnabled = false
        stealRuntime.enabled = false
        if tbl20 then
            tbl20.AutoSteal = false
        end
        if tbl18 then
            tbl18.AutoStealEnabled = false
        end
        setStealProgressUI(0)
        return false
    end
    _G._StrikeSyncAutoStealMode = function(mode)
        if mode == "V2" or mode == "V1" then
            _G._StrikeAutoStealMode = mode
        end
        Steal.Mode = getStealMode()
    end
    _G._StrikeSyncAutoStealRadius = function(val)
        local r = math.clamp(tonumber(val) or tonumber(_G._StrikeChupaStealRadius) or 61, 1, 150)
        _G._StrikeChupaStealRadius = r
        Steal.StealRadius = r
    end
    _G._StrikeSyncAutoStealTriggerRadius = function(val)
        local r = math.clamp(tonumber(val) or tonumber(_G._StrikeChupaTriggerRadius) or 14, 1, 150)
        _G._StrikeChupaTriggerRadius = r
        Steal.TriggerRadius = r
    end
    v79 = startAutoSteal
    v80 = stopAutoSteal
    _G._StrikeSyncAutoSteal = function()
        if tbl20 and tbl20.AutoSteal == true then
            return startAutoSteal()
        end
        return stopAutoSteal()
    end
    _G._StrikeStopAutoSteal = stopAutoSteal
    _G._StrikeStartAutoSteal = startAutoSteal
    stealRuntime.Destroy = function()
        stopAutoSteal()
        Steal.Data = {}
        if _G._StrikeAutoStealRuntime == stealRuntime then
            _G._StrikeAutoStealRuntime = nil
        end
    end
    _G._StrikeAutoStealRuntime = stealRuntime
    if tbl20 and tbl20.AutoSteal == true then
        startAutoSteal()
    end
    task.defer(function()
        if tbl20 and tbl20.Optimizer and type(_G._AdaptStartAntiLag) == "function" then
            pcall(_G._AdaptStartAntiLag)
        end
        if tbl20 and (tbl20.RemoveAccessories or tbl20.ShinyGraphics) and type(_G._AdaptStartVisualStrip) == "function" then
            pcall(_G._AdaptStartVisualStrip)
        end
        if flag18 and type(_G._StrikeStartShinyGraphics) == "function" then
            pcall(_G._StrikeStartShinyGraphics)
        end
    end)
    local compatibilityRuntime = {}
    compatibilityRuntime.Destroy = function()
        destroyed = true
        for _, connection in ipairs(hotfixConnections) do
            disconnect(connection)
        end
        hotfixConnections = {}
        for _, instance in ipairs(hotfixInstances) do
            if instance and instance.Parent then
                pcall(function()
                    instance:Destroy()
                end)
            end
        end
        hotfixInstances = {}
        if _G._StrikeSpeedESPRuntime == speedRuntime then
            speedRuntime.Destroy()
        end
        if _G._StrikeBatAimbotRuntime == aimbotRuntime then
            aimbotRuntime.Destroy()
        end
        if _G._StrikeVisualESPRuntime == visualRuntime then
            visualRuntime.Destroy()
        end
        if _G._StrikeAutoStealRuntime == stealRuntime then
            stealRuntime.Destroy()
        end
        if _G._StrikeLockEnemyRuntime and type(_G._StrikeLockEnemyRuntime.Destroy) == "function" then
            pcall(_G._StrikeLockEnemyRuntime.Destroy)
        end
        if _G._StrikeCountersRuntime and type(_G._StrikeCountersRuntime.Destroy) == "function" then
            pcall(_G._StrikeCountersRuntime.Destroy)
        end
        _G._StrikeE01Gui = nil
        _G._StrikeE01StartedAt = nil
        if _G._StrikeCompatibilityRuntime == compatibilityRuntime then
            _G._StrikeCompatibilityRuntime = nil
        end
    end
    _G._StrikeCompatibilityRuntime = compatibilityRuntime
end
print("Welcome to Real")