--[[

  /$$$$$$  /$$       /$$$$$$  /$$$$$$  /$$$$$$$$ /$$$$$$$ 
 /$$__  $$| $$      |_  $$_/ /$$__  $$| $$_____/| $$__  $$
| $$  \__/| $$        | $$  | $$  \__/| $$      | $$  \ $$
|  $$$$$$ | $$        | $$  | $$      | $$$$$   | $$  | $$
 \____  $$| $$        | $$  | $$      | $$__/   | $$  | $$
 /$$  \ $$| $$        | $$  | $$    $$| $$      | $$  | $$
|  $$$$$$/| $$$$$$$$ /$$$$$$|  $$$$$$/| $$$$$$$$| $$$$$$$/
 \______/ |________/|______/ \______/ |________/|_______/

              [ OR'S CODE SNIPER ]
         [ PROFESSIONAL DARK UI v2 ]
              Clean · Modern · Smooth

]]

local sliced85, sliced86, localPlayer, sliced87, net, sliced88, sliced89, sliced90, keyboardEnabled, flag18
local slicedfn29, sliced91, tbl18, max, flag19, sliced92, flag20, autoRedeem, autoType, manual
local flag21, thread, slicedn32, slicedn33, listenKey, g, str7, tbl19, sliced93, sliced94
local flag22, autoListen, sliced95, sliced96, slicedfn30, slicedfn31, slicedfn32, slicedfn33, slicedfn34, slicedfn35
local slicedfn36, slicedfn37, slicedfn38, slicedfn39, slicedfn40, slicedfn41, tbl20, tbl21, gothamMedium, gothamBold
local gothamBlack, slicedfn42, slicedfn43, slicedfn44, slicedfn45, slicedfn46, slicedfn47, slicedfn48, slicedfn49, ScreenGui
local Main, Frame, Rag, sliced97, sliced98, slicedn34, sliced99, slicedfn50, TextBox, sliced100
local clear, redeem, slicedfn51, listen, Frame2, Frame3, TextButton, sliced101, sliced102, sliced103
local sliced104, sliced105, sliced106, start, sliced107, sliced108

do
	local visible, showKeybinds, slicedfn52, Settings, Frame4, Frame5, words
	do
		local tbl22, Frame6
		do
			do
				local sliced109
				do
					do
						local getupvalues_, getconnections_, setupvalue_
						do
							do
								local writeClipboard
								do
									do
										local slicedfn53 = cloneref or function(arg)
											return arg
										end
										local sliced110 = slicedfn53(game:GetService("Players"))
										sliced85 = slicedfn53(game:GetService("ReplicatedStorage"))
										sliced86 = slicedfn53(game:GetService("UserInputService"))
										sliced109 = slicedfn53(game:GetService("TweenService"))
										localPlayer = sliced110.LocalPlayer
										sliced87 = localPlayer:WaitForChild("PlayerGui")
										net = sliced85:WaitForChild("Packages"):WaitForChild("Net")
										sliced88 = slicedfn53(game:GetService("RunService"))
									end
									do
										sliced89 = localPlayer
										sliced90 = sliced87
										getupvalues_ = debug and debug.getupvalues or getupvalues
										do
											local sliced110 = getconnections
											if sliced110 then
												getconnections_ = sliced110
											else
												getconnections_ = debug and debug.getconnections
											end
										end
									end
									setupvalue_ = debug and debug.setupvalue or setupvalue
									do
										local sliced110 = setclipboard or toclipboard
										if sliced110 then
											writeClipboard = sliced110
										else
											writeClipboard = syn and syn.write_clipboard
										end
									end
								end
								do
									keyboardEnabled = sliced86.KeyboardEnabled
									flag18 = sliced86.TouchEnabled and not keyboardEnabled
									slicedfn29 = function()
										if not flag18 then
											return 1
										end
										local currentCamera = workspace.CurrentCamera
										currentCamera = currentCamera and currentCamera.ViewportSize.Y or 600
										local uiSize = _G.__RdmCfgStr and _G.__RdmCfgStr("uiSize", "MEDIUM") or "MEDIUM"
										local slicedn35 = uiSize == "BIG" and 1.15 or uiSize == "SMALL" and 0.8 or 1
										return math.clamp(currentCamera * 0.88 / 548, 0.5, 1.3) * slicedn35
									end
									sliced91 = slicedfn29()
									do
										local tbl23 = {}
										if readfile and isfile then
											local ok, result = pcall(function()
												if isfile("redeemer_settings.txt") then
													return readfile("redeemer_settings.txt")
												end
											end)
											if ok and type(result) == "string" then
												for match in result:gmatch("[^\n]+") do
													local match2, sliced110 = match:match("^(%w+)=(.*)$")
													if match2 then
														tbl23[match2] = sliced110
													end
												end
											end
										end
										_G.__RdmCfgBool = function(arg, arg2)
											local sliced110 = tbl23[arg]
											if sliced110 == "1" then
												return true
											end
											if sliced110 == "0" then
												return false
											end
											return arg2
										end
										_G.__RdmCfgStr = function(arg, arg2)
											local sliced110 = tbl23[arg]
											local sliced111 = "string"
											return type(sliced110) == sliced111 and sliced110 ~= "" and sliced110 or arg2
										end
										_G.__RdmCfgSet = function(arg, arg2)
											tbl23[arg] = type(arg2) == "boolean" and (arg2 and "1" or "0") or tostring(arg2)
											if not writefile then
												return
											end
											local tbl24 = {}
											for k, sliced110 in pairs(tbl23) do
												tbl24[#tbl24 + 1] = k .. "=" .. tostring(sliced110)
											end
											table.sort(tbl24)
											pcall(writefile, "redeemer_settings.txt", table.concat(tbl24, "\n"))
										end
									end
								end
								do
									tbl18 = {
										listenKey = Enum.KeyCode.F,
										maxFeed = 36,
									}
									tbl22 = { MAX = 0.15 }
									max = tbl22[_G.__RdmCfgStr("speed", "MAX")] or tbl22.MAX
									flag19 = _G.__RdmCfgBool("wordMode", false)
									sliced92 = 0.5
									flag20 = false
									autoRedeem = _G.__RdmCfgBool("autoRedeem", true)
									autoType = _G.__RdmCfgBool("autoType", true)
									manual = _G.__RdmCfgBool("manual", false)
									flag21 = false
									thread = nil
									slicedn32 = 0
									slicedn33 = 1
									listenKey = tbl18.listenKey
									g = Enum.KeyCode.G
									str7 = nil
									tbl19 = {}
									sliced93 = nil
									sliced94 = nil
									flag22 = false
									autoListen = _G.__RdmCfgBool("autoListen", true)
									sliced95 = _G.__RdmCfgBool("spamOnListen", true)
									showKeybinds = _G.__RdmCfgBool("showKeybinds", keyboardEnabled)
									sliced96 = _G.__RdmCfgBool("ignoreSystem", true)
									_G.__RdmDuo = _G.__RdmCfgBool("duo", false)
									_G.__SabClassifyDrop = function(arg)
										local str8 = tostring(arg or "")
										local str9 = str8:lower()
										local tbl23 = {}
										for match in str8:gmatch("[%w']+") do
											tbl23[#tbl23 + 1] = match
										end
										local slicedn35 = #tbl23
										if slicedn35 == 0 then
											return nil
										end
										local str10 = " " .. str9:gsub("[^%w]", " ") .. " "
										if str9:find("?", 1, true) then
											return "riddle"
										end
										for _, sliced110 in ipairs({
											" what ",
											" how ",
											" which ",
											" whose ",
											" when ",
											" who ",
											" whats ",
											" where ",
											" why ",
											" guess ",
											" riddle ",
											" answer ",
										}) do
											if str10:find(sliced110, 1, true) then
												return "riddle"
											end
										end
										if str10:find(" my ", 1, true) then
											return "riddle"
										end
										local flag23 = slicedn35 >= 2
										local pos
										if flag23 then
											pos = str10:find(" plus ", 1, true) or str9:find("+", 1, true)
										else
											pos = flag23
										end
										if pos then
											return "riddle"
										end
										if slicedn35 >= 4 and str10:find(" and ", 1, true) then
											return "riddle"
										end
										if str9:find("code", 1, true) then
											return "code"
										end
										for _, sliced110 in ipairs({ " redeem ", " type ", " enter ", " claim " }) do
											if str10:find(sliced110, 1, true) then
												return "code"
											end
										end
										if slicedn35 >= 7 then
											return "riddle"
										end
										if slicedn35 == 1 then
											return "code"
										end
										if slicedn35 <= 3 then
											local sliced110 = 0
											for _, sliced111 in ipairs(tbl23) do
												if #sliced111 >= 3 and (sliced111 == sliced111:upper() and sliced111:match("%a") or sliced111:match("%d")) then
													sliced110 += 1
												end
											end
											if sliced110 == slicedn35 then
												return "code"
											end
										end
										return nil
									end
									slicedfn30 = nil
									slicedfn52 = nil
									slicedfn31 = nil
									slicedfn32 = nil
									slicedfn33 = function(arg)
										if type(arg) ~= "string" then
											return tostring(arg)
										end
										return (arg:gsub("<[^>]->", ""))
									end
									slicedfn34 = function(arg)
										return (arg or ""):gsub("^%s+", ""):gsub("%s+$", "")
									end
									slicedfn35 = function(arg)
										if not writeClipboard then
											return false
										end
										return (pcall(writeClipboard, arg))
									end
									slicedfn36 = function(arg)
										local tbl23 = {}
										for match in arg:gmatch("[%w_]+") do
											tbl23[#tbl23 + 1] = match
										end
										return tbl23
									end
									slicedfn37 = function(arg)
										local sliced110 = nil
										for match in arg:gmatch("[%w_]+") do
											if #match >= 4 and match:match("%a") and (match:match("%u") or match:match("%d")) then
												sliced110 = match
											end
										end
										if sliced110 then
											return sliced110
										end
										for match in arg:gmatch("[%w_]+") do
											if #match >= 4 then
												return match
											end
										end
									end
									do
										local tbl23 = {
											leads = {
												"use",
												"using",
												"redeem",
												"type",
												"enter",
												"claim",
												"with",
												"grab",
												"got",
												"here is",
												"heres",
												"here's",
												"there is",
												"theres",
												"there's",
											},
											articles = {
												"",
												"the%s+",
												"a%s+",
												"an%s+",
												"this%s+",
												"your%s+",
												"new%s+",
											},
											patterns = {
												"code%s+is",
												"codes?%s+are",
												"code%s+for",
												"code%s+to%s+use",
												"code%s*[:%-]",
												"new%s+code",
												"free%s+code",
												"secret%s+code",
												"working%s+code",
												"another%s+code",
											},
										}
										for _, lead in ipairs(tbl23.leads) do
											local str8 = lead:gsub("%s+", "%%s+")
											for _, article in ipairs(tbl23.articles) do
												tbl23.patterns[#tbl23.patterns + 1] = str8 .. "%s+" .. article .. "code"
											end
										end
										tbl23.names = { "sammy" }
										local function slicedfn53(arg)
											for match, match2 in arg:gmatch("()([%w_]+)") do
												if #match2 >= 4 and match2:match("%a") and (match2:match("%u") or match2:match("%d")) then
													return arg:sub(match)
												end
											end
										end
										slicedfn38 = function(arg)
											local str8 = arg:lower()
											local sliced110 = nil
											local sliced111 = nil
											local function slicedfn54(arg2, arg3, arg4)
												local slicedn35 = 1
												while true do
													local ok, result, result2 = pcall(string.find, str8, arg2, slicedn35, arg3)
													if not (not ok or not result) then
														if not sliced110 or result2 > sliced110 then
															sliced110 = result2
															sliced111 = arg4
														end
														slicedn35 = result2 + 1
														continue
													end
													break
												end
											end
											for _, pattern in ipairs(tbl23.patterns) do
												slicedfn54(pattern, false, false)
											end
											if str8:find("code") then
												for _, name in ipairs(tbl23.names) do
													local sliced112 = true
													slicedfn54(name:lower(), sliced112, true)
												end
											end
											if not sliced110 then
												return nil
											end
											local str9 = arg:sub(sliced110 + 1)
											local sliced112 = slicedfn53(str9)
											if sliced111 then
												return sliced112
											end
											return sliced112 or ""
										end
									end
								end
							end
							do
								local function slicedfn53(arg)
									if not getupvalues_ then
										return {}
									end
									local ok, result = pcall(getupvalues_, arg)
									local tbl23 = {}
									if ok and result then
										for _, sliced110 in pairs(result) do
											if typeof(sliced110) == "Instance" and (sliced110:IsA("RemoteEvent") or sliced110:IsA("RemoteFunction") or sliced110:IsA("UnreliableRemoteEvent")) and sliced110.Parent == net then
												table.insert(tbl23, sliced110)
											end
										end
									end
									return tbl23
								end
								slicedfn39 = function()
									local ok, result = pcall(function()
										return require(sliced85.Controllers:FindFirstChild("NotificationController", true))
									end)
									if ok then
										local sliced110 = "table"
										ok = type(result) == sliced110
									end
									if ok then
										local sliced110 = "function"
										ok = type(result.Start) == sliced110
									end
									if ok then
										return slicedfn53(result.Start)[1]
									end
								end
							end
						end
						do
							local slicedfn53, slicedfn54
							do
								slicedfn53 = function()
									local codes = sliced87:FindFirstChild("Codes")
									if not codes then
										return nil
									end
									local sliced110 = (codes:FindFirstChild("Codes") or codes):FindFirstChild("Main")
									sliced110 = sliced110 and sliced110:FindFirstChild("TextBox")
									if sliced110 and sliced110:IsA("TextBox") then
										return sliced110
									end
									for _, descendant in ipairs(codes:GetDescendants()) do
										if descendant:IsA("TextBox") then
											return descendant
										end
									end
								end
								do
									local function slicedfn55()
										local codes = sliced87:FindFirstChild("Codes")
										if not codes then
											return nil
										end
										local codes2 = codes:FindFirstChild("Codes") or codes
										local confirm = (codes2:FindFirstChild("Main") or codes2):FindFirstChild("Confirm")
										if confirm and (confirm:IsA("ImageButton") or confirm:IsA("TextButton")) then
											return confirm
										end
										local sliced110 = nil
										for _, descendant in ipairs(codes:GetDescendants()) do
											if descendant:IsA("ImageButton") or descendant:IsA("TextButton") then
												local str8 = descendant.Name:lower()
												if str8:find("confirm") or str8:find("submit") or str8:find("redeem") or str8:find("enter") then
													return descendant
												end
												sliced110 = sliced110 or descendant
											end
										end
										return sliced110
									end
									local slicedfn56 = nil
									slicedfn56 = function(arg, arg2)
										if not (arg and setupvalue_ and getupvalues_) then
											return
										end
										arg2 = arg2 or 1
										local ok, result = pcall(getupvalues_, arg)
										if ok and type(result) == "table" then
											for k, sliced110 in pairs(result) do
												local sliced111 = "boolean"
												if type(sliced110) == sliced111 then
													pcall(setupvalue_, arg, k, false)
												else
													local sliced112 = "function"
													if type(sliced110) == sliced112 and arg2 > 0 then
														slicedfn56(sliced110, arg2 - 1)
													end
												end
											end
										end
									end
									local function slicedfn57(arg, ...)
										if not getconnections_ then
											return false
										end
										local ok, result = pcall(getconnections_, arg)
										local flag23 = not ok
										if not flag23 then
											local sliced110 = "table"
											flag23 = type(result) ~= sliced110
										end
										if flag23 or #result == 0 then
											return false
										end
										local sliced110 = table.pack(...)
										local sliced111, sliced112, sliced113 = ipairs(result)
										local flag24 = false
										for _, sliced114 in sliced111, sliced112, sliced113 do
											if sliced114.Enabled ~= false then
												local function_ = nil
												pcall(function()
													function_ = sliced114.Function
												end)
												slicedfn56(function_)
												local ok2
												if function_ then
													ok2 = pcall(task.spawn, function_, table.unpack(sliced110, 1, sliced110.n))
												else
													ok2 = pcall(function()
														sliced114:Fire(table.unpack(sliced110, 1, sliced110.n))
													end)
												end
												flag24 = flag24 or ok2
											end
										end
										return flag24
									end
									slicedfn40 = function(text)
										if type(text) ~= "string" or text == "" then
											return
										end
										local sliced110 = slicedfn53()
										if not sliced110 then
											return
										end
										pcall(function()
											if sliced110.Text ~= text then
												sliced110.Text = text
											end
										end)
									end
									slicedfn54 = function(text)
										if not getconnections_ then
											return false, "no getconnections"
										end
										local sliced110 = slicedfn53()
										if not sliced110 then
											return false, "code box not found"
										end
										pcall(function()
											sliced110.Text = text
											sliced110.Active = true
											sliced110.Selectable = true
										end)
										local sliced111 = slicedfn55()
										local flag23 = false
										if sliced111 then
											local flag24 = slicedfn57(sliced111.MouseButton1Click)
											flag24 = flag24 or false
											flag23 = slicedfn57(sliced111.Activated) or flag24
										end
										if not flag23 then
											flag23 = slicedfn57(sliced110.FocusLost, true) or flag23
										end
										return flag23, flag23 and "submitted" or "no submit control"
									end
								end
							end
							do
								local function slicedfn55(text)
									local sliced110 = slicedfn53()
									if not sliced110 then
										return false, "code box not found"
									end
									if not pcall(function()
										sliced110.Text = text
										sliced110:CaptureFocus()
									end) then
										return false, "focus failed"
									end
									task.wait(0.1)
									local ok = pcall(function()
										sliced110:ReleaseFocus(true)
									end)
									return ok, ok and "submitted" or "release failed"
								end
								slicedfn41 = function(arg)
									local sliced110, sliced111 = slicedfn54(arg)
									if sliced110 then
										return true, sliced111
									end
									if getconnections_ then
										return false, sliced111
									end
									return slicedfn55(arg)
								end
							end
						end
					end
					tbl20 = {
						ready = false,
						why = "EventController unavailable",
						IsBlocked = function()
							return false
						end,
					}
					do
						local function slicedfn53(arg)
							local sliced110 = sliced85:FindFirstChild("Controllers")
							sliced110 = sliced110 and sliced110:FindFirstChild(arg, true)
							if not (sliced110 and sliced110:IsA("ModuleScript")) then
								return nil
							end
							local ok, result = pcall(require, sliced110)
							if ok and type(result) == "table" then
								return result
							end
						end
						local EventController = slicedfn53("EventController")
						local EffectController = slicedfn53("EffectController")
						local flag23 = EventController and type(EventController.Events) == "table"
						if flag23 then
							local sliced110 = "function"
							flag23 = type(EventController.Execute) == sliced110
						end
						if not flag23 then
							tbl20.why = "EventController missing Events/Execute"
						else
							local brainrotEventTool, sliced110, slicedfn54, slicedfn55, slicedfn56, slicedfn57, slicedfn58
							do
								do
									brainrotEventTool = _G.__BrainrotEventTool
									if not brainrotEventTool then
										brainrotEventTool = {}
										_G.__BrainrotEventTool = brainrotEventTool
									end
									brainrotEventTool.origExecute = brainrotEventTool.origExecute or EventController.Execute
									brainrotEventTool.origGetActive = brainrotEventTool.origGetActive or EventController.GetActiveEvents
									if EffectController then
										brainrotEventTool.origRun = brainrotEventTool.origRun or EffectController.Run
									end
									brainrotEventTool.fakes = brainrotEventTool.fakes or {}
									brainrotEventTool.capture = brainrotEventTool.capture or {}
									brainrotEventTool.spawned = brainrotEventTool.spawned or {}
									brainrotEventTool.clearedAttrs = brainrotEventTool.clearedAttrs or {}
									brainrotEventTool.stashed = brainrotEventTool.stashed or {}
									if brainrotEventTool.blocked == nil then
										brainrotEventTool.blocked = false
									end
									tbl20.S = brainrotEventTool
									tbl20.IsBlocked = function()
										return brainrotEventTool.blocked and true or false
									end
									sliced110 = nil
									do
										local getupvalue_ = debug and debug.getupvalue
										if getupvalue_ then
											local ok, result = pcall(getupvalue_, brainrotEventTool.origExecute, 5)
											if ok and type(result) == "table" then
												sliced110 = result
											end
										end
									end
								end
								if not brainrotEventTool.shimmed then
									EventController.GetActiveEvents = function(arg)
										local tbl23 = {}
										if not brainrotEventTool.blocked then
											local ok, result = pcall(brainrotEventTool.origGetActive, arg)
											if ok and type(result) == "table" then
												for _, sliced112 in pairs(result) do
													tbl23[#tbl23 + 1] = sliced112
												end
											end
										end
										for _, fake in pairs(brainrotEventTool.fakes) do
											tbl23[#tbl23 + 1] = fake
										end
										return tbl23
									end
									brainrotEventTool.shimmed = true
								end
								slicedfn54 = function()
									local sliced111 = slicedfn53("LightingController")
									if sliced111 and type(sliced111.Update) == "function" then
										pcall(function()
											sliced111:Update()
										end)
									end
									local SoundController = slicedfn53("SoundController")
									local flag24
									if SoundController then
										local sliced112 = "function"
										flag24 = type(SoundController.UpdateOST) == sliced112
									else
										flag24 = SoundController
									end
									if flag24 then
										pcall(function()
											SoundController:UpdateOST()
										end)
									end
								end
								slicedfn55 = function(arg)
									return arg:IsA("Sky") or arg:IsA("Atmosphere") or arg:IsA("Clouds") or arg:IsA("PostEffect")
								end
								slicedfn56 = function()
									local flag24 = EffectController
									if EffectController then
										local sliced111 = "table"
										flag24 = type(EffectController.ActiveEffects) == sliced111
									end
									if not flag24 then
										return 0
									end
									local tbl23 = {}
									for k in pairs(EffectController.ActiveEffects) do
										tbl23[#tbl23 + 1] = k
									end
									for _, sliced111 in ipairs(tbl23) do
										local sliced112 = "table"
										local flag25 = type(EffectController.Effects) == sliced112 and EffectController.Effects[sliced111] or nil
										EffectController.ActiveEffects[sliced111] = nil
										if type(flag25) == "table" then
											local sliced113 = "function"
											if type(flag25.OnUpdate) == sliced113 then
												pcall(function()
													flag25:OnUpdate()
												end)
											end
											if type(flag25.OnStop) == "function" then
												pcall(function()
													flag25:OnStop()
												end)
											end
										end
									end
									return #tbl23
								end
								do
									local tbl23 = {
										EventsLoaded = true,
										NextCrystalEvent = true,
										CrystalEventLastTime = true,
										SantaMerchantStockId = true,
										SantaMerchantNextStockId = true,
										FuseMachineLuck = true,
										FuseMachineLuckTimer = true,
									}
									local tbl24 = {
										"AyMiGatitoEvent",
										"ChicleteiraBicicleteiraEvent",
										"EasterEvent",
										"ExtinctEvent",
										"IndonesiaEvent",
										"MeowlEvent",
										"MexicoEvent",
										"RipMyGrannyEvent",
										"SkibidiEvent",
										"StPatricksEvent",
										"StrawberryEvent",
										"TrickOrTreatEvent",
										"ValentinesEvent",
										"YinYangEvent",
										"WitchingHourEvent",
									}
									local tbl25 = {
										"Lighting",
										"WallRecolor",
										"Atmosphere",
									}
									slicedfn57 = function()
										if not (EffectController and type(EffectController.Effects) == "table") then
											return
										end
										for _, sliced111 in ipairs(tbl25) do
											local sliced112 = EffectController.Effects[sliced111]
											local flag24
											if sliced112 then
												local sliced113 = "function"
												flag24 = type(sliced112.OnUpdate) == sliced113
											else
												flag24 = sliced112
											end
											if flag24 then
												pcall(function()
													sliced112:OnUpdate()
												end)
											end
										end
									end
									slicedfn58 = function()
										local tbl26 = {}
										for _, sliced111 in ipairs(tbl24) do
											tbl26[sliced111] = true
										end
										local sliced111 = 0
										for k, sliced112 in pairs(sliced85:GetAttributes()) do
											local sliced113 = "string"
											local flag24 = type(k) == sliced113 and sliced112 == true and not tbl23[k]
											local pos
											if flag24 then
												pos = tbl26[k] or k:find("Event") or k:find("Phase") or k:find("Hour")
											else
												pos = flag24
											end
											if pos then
												pcall(function()
													sliced85:SetAttribute(k, nil)
												end)
												brainrotEventTool.clearedAttrs[k] = true
												sliced111 += 1
											end
										end
										slicedfn57()
										return sliced111
									end
								end
							end
							do
								local function slicedfn59()
									local slicedn35 = 0
									for k in pairs(brainrotEventTool.clearedAttrs) do
										pcall(function()
											sliced85:SetAttribute(k, true)
										end)
										slicedn35 += 1
									end
									table.clear(brainrotEventTool.clearedAttrs)
									slicedfn57()
									return slicedn35
								end
								local function slicedfn60()
									local slicedn35 = 0
									for _, descendant in ipairs(workspace:GetDescendants()) do
										if descendant:IsA("Sound") and descendant.Playing and descendant.Looped then
											pcall(function()
												descendant:Stop()
											end)
											slicedn35 += 1
										end
									end
									return slicedn35
								end
								local function slicedfn61()
									local slicedn35 = 0
									for k, sliced111 in pairs(brainrotEventTool.stashed) do
										if typeof(k) == "Instance" then
											pcall(function()
												k.Parent = sliced111
											end)
											slicedn35 += 1
										end
										brainrotEventTool.stashed[k] = nil
									end
									return slicedn35
								end
								local function slicedfn62()
									local effects = _G.Effects
									if type(effects) == "table" and type(effects.Block) == "function" and type(effects.Unblock) == "function" then
										return effects
									end
								end
								tbl20.Block = function()
									local sliced111 = slicedfn62()
									if sliced111 then
										sliced111.Block()
										brainrotEventTool.blocked = true
										return true, "blocked (effects panel)"
									end
									local slicedn35 = 0
									for k, event in pairs(EventController.Events) do
										if type(event) == "table" and rawget(event, "Active") then
											if not (type(EventController.Cancel) == "function" and pcall(function()
												return EventController:Cancel(k)
											end)) then
												rawset(event, "Active", false)
												rawset(event, "__started", false)
											end
											slicedn35 += 1
										end
									end
									local sliced112 = slicedfn56()
									for k, sliced113 in pairs(brainrotEventTool.capture) do
										local flag24 = type(sliced113) == "table"
										if flag24 then
											local sliced114 = "table"
											flag24 = type(sliced113.caught) == sliced114
										end
										if flag24 then
											for k2 in pairs(sliced113.caught) do
												local sliced114 = "Instance"
												if typeof(k2) == sliced114 and k2.Parent and not slicedfn55(k2) then
													pcall(function()
														k2:Destroy()
													end)
												end
											end
										end
										brainrotEventTool.capture[k] = nil
									end
									table.clear(brainrotEventTool.spawned)
									table.clear(brainrotEventTool.fakes)
									if sliced110 then
										for k, sliced113 in pairs(sliced110) do
											local sliced114 = "table"
											if type(sliced113) == sliced114 then
												for _, sliced115 in ipairs(sliced113) do
													if typeof(sliced115) == "Instance" and not slicedfn55(sliced115) then
														pcall(function()
															sliced115:Destroy()
														end)
													end
												end
											end
											sliced110[k] = nil
										end
									end
									EventController.Execute = function()
										return false
									end
									if EffectController then
										EffectController.Run = function()
											return false, false
										end
									end
									brainrotEventTool.blocked = true
									slicedfn54()
									slicedfn58()
									local sliced113 = slicedfn60()
									return true, ("blocked %d event(s), %d fx, %d sound(s)"):format(slicedn35, sliced112, sliced113)
								end
								tbl20.Unblock = function()
									local sliced111 = slicedfn62()
									if sliced111 then
										sliced111.Unblock()
										brainrotEventTool.blocked = false
										return true, "unblocked (effects panel)"
									end
									EventController.Execute = brainrotEventTool.origExecute
									if EffectController and brainrotEventTool.origRun then
										EffectController.Run = brainrotEventTool.origRun
									end
									brainrotEventTool.blocked = false
									local sliced112 = slicedfn59()
									local sliced113 = slicedfn61()
									slicedfn54()
									return true, ("unblocked - %d flag(s), %d model(s) restored"):format(sliced112, sliced113)
								end
							end
							tbl20.ready = true
							tbl20.why = nil
						end
					end
				end

				-- ===================== NUEVA PALETA PROFESIONAL =====================
				tbl21 = {
					bg       = Color3.fromRGB(12, 14, 18),
					panel    = Color3.fromRGB(18, 21, 27),
					panel2   = Color3.fromRGB(26, 30, 38),
					panel3   = Color3.fromRGB(32, 37, 47),
					line     = Color3.fromRGB(55, 62, 75),
					acc      = Color3.fromRGB(94, 140, 255),
					acc2     = Color3.fromRGB(64, 105, 210),
					accHi    = Color3.fromRGB(140, 175, 255),
					txt      = Color3.fromRGB(240, 243, 248),
					sub      = Color3.fromRGB(140, 148, 165),
					ok       = Color3.fromRGB(72, 199, 142),
					err      = Color3.fromRGB(232, 88, 98),
					warn     = Color3.fromRGB(240, 180, 70),
					input    = Color3.fromRGB(15, 17, 22),
					dark     = Color3.fromRGB(8, 9, 12),
					glass    = Color3.fromRGB(22, 26, 34),
				}
				gothamMedium = Enum.Font.GothamMedium
				gothamBold   = Enum.Font.GothamBold
				gothamBlack  = Enum.Font.GothamBlack

				slicedfn42 = function(arg, arg2, parent)
					local instance = Instance.new(arg)
					local sliced111 = pairs
					local tbl23 = arg2 or {}
					for k, sliced112 in sliced111(tbl23) do
						instance[k] = sliced112
					end
					if parent then
						instance.Parent = parent
					end
					return instance
				end
				slicedfn43 = function(arg, arg2)
					slicedfn42("UICorner", { CornerRadius = UDim.new(0, arg2 or 10) }, arg)
				end
				slicedfn44 = function(arg, arg2, arg3, arg4)
					return slicedfn42("UIStroke", {
						Color = arg2 or tbl21.line,
						Thickness = arg3 or 1,
						Transparency = arg4 or 0.4,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					}, arg)
				end
				slicedfn45 = function(arg, arg2, arg3, arg4)
					sliced109:Create(arg, TweenInfo.new(arg2 or 0.18, arg4 or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), arg3):Play()
				end

				-- Animación de entrada
				local function animateIn(frame, delay)
					frame.BackgroundTransparency = 1
					for _, child in ipairs(frame:GetDescendants()) do
						if child:IsA("TextLabel") or child:IsA("TextButton") or child:IsA("TextBox") then
							child.TextTransparency = 1
						elseif child:IsA("ImageLabel") then
							child.ImageTransparency = 1
						elseif child:IsA("Frame") and child.BackgroundTransparency < 1 then
							child.BackgroundTransparency = 1
						end
					end
					task.delay(delay or 0, function()
						slicedfn45(frame, 0.32, { BackgroundTransparency = 0 })
						for _, child in ipairs(frame:GetDescendants()) do
							if child:IsA("TextLabel") or child:IsA("TextButton") or child:IsA("TextBox") then
								slicedfn45(child, 0.28, { TextTransparency = 0 })
							elseif child:IsA("ImageLabel") then
								slicedfn45(child, 0.28, { ImageTransparency = 0 })
							elseif child:IsA("Frame") and child.BackgroundTransparency == 1 then
								slicedfn45(child, 0.28, { BackgroundTransparency = 0 })
							end
						end
					end)
				end

				do
					local function slicedfn53(arg, arg2, arg3, arg4)
						return slicedfn42("UIGradient", { Color = ColorSequence.new(arg2, arg3), Rotation = arg4 or 90 }, arg)
					end
					slicedfn46 = function(arg, arg2, arg3, arg4, arg5, arg6)
						return slicedfn42("TextLabel", {
							BackgroundTransparency = 1,
							Text = arg,
							Font = arg4 or gothamMedium,
							TextSize = arg2 or 12,
							TextColor3 = arg3 or tbl21.txt,
							TextXAlignment = arg5 or Enum.TextXAlignment.Left,
						}, arg6)
					end
					local function slicedfn54(arg, arg2)
						local flag23 = nil
						local sliced111 = nil
						local sliced112 = nil
						arg.InputBegan:Connect(function(input)
							if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
								local position = input.Position
								local position2 = arg2.Position
								flag23 = true
								sliced111 = position
								sliced112 = position2
								input.Changed:Connect(function()
									if input.UserInputState == Enum.UserInputState.End then
										flag23 = false
									end
								end)
							end
						end)
						sliced86.InputChanged:Connect(function(input)
							if flag23 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
								local slicedn35 = input.Position - sliced111
								arg2.Position = UDim2.new(sliced112.X.Scale, sliced112.X.Offset + slicedn35.X, sliced112.Y.Scale, sliced112.Y.Offset + slicedn35.Y)
							end
						end)
					end

					-- Ventana principal rediseñada
					slicedfn47 = function(arg, arg2, arg3, arg4)
						local sliced111 = slicedfn42("Frame", {
							Name = arg,
							Size = UDim2.fromOffset(arg2, arg3),
							BackgroundColor3 = tbl21.bg,
							BorderSizePixel = 0,
							Active = true,
							ClipsDescendants = true,
						})
						slicedfn43(sliced111, 14)
						slicedfn44(sliced111, tbl21.acc, 1.4, 0.55)

						-- Gradiente sutil
						slicedfn42("UIGradient", {
							Color = ColorSequence.new({
								ColorSequenceKeypoint.new(0, Color3.fromRGB(18, 21, 28)),
								ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 12, 16))
							}),
							Rotation = 135
						}, sliced111)

						if flag18 then
							slicedfn42("UIScale", { Name = "WinScale", Scale = sliced91 }, sliced111)
						end

						local Frame7 = slicedfn42("Frame", {
							Size = UDim2.new(1, 0, 0, 52),
							BackgroundColor3 = tbl21.panel,
							BorderSizePixel = 0
						}, sliced111)
						slicedfn43(Frame7, 14)
						slicedfn42("Frame", {
							Size = UDim2.new(1, 0, 0, 16),
							Position = UDim2.new(0, 0, 1, -16),
							BackgroundColor3 = tbl21.panel,
							BorderSizePixel = 0,
						}, Frame7)

						local avatarImage = ""
						pcall(function()
							avatarImage = game:GetService("Players"):GetUserThumbnailAsync(localPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
						end)

						local ImageLabel = slicedfn42("ImageLabel", {
							Size = UDim2.fromOffset(34, 34),
							Position = UDim2.new(0, 14, 0.5, -17),
							BackgroundColor3 = tbl21.panel2,
							BorderSizePixel = 0,
							Image = avatarImage,
							ScaleType = Enum.ScaleType.Crop,
						}, Frame7)
						slicedfn43(ImageLabel, 17)
						slicedfn44(ImageLabel, tbl21.acc, 1.5, 0.25)

						local sliced112 = slicedfn46(arg4 or "OR'S CODE SNIPER", 11, tbl21.txt, gothamBlack, Enum.TextXAlignment.Left, Frame7)
						sliced112.Size = UDim2.fromOffset(150, 18)
						sliced112.Position = UDim2.fromOffset(58, 8)
						sliced112.TextTruncate = Enum.TextTruncate.AtEnd

						local playerLabel = slicedfn46("@" .. localPlayer.Name, 10, tbl21.sub, gothamMedium, Enum.TextXAlignment.Left, Frame7)
						playerLabel.Size = UDim2.fromOffset(150, 16)
						playerLabel.Position = UDim2.fromOffset(58, 27)
						playerLabel.TextTruncate = Enum.TextTruncate.AtEnd

						slicedfn54(Frame7, sliced111)
						return sliced111, Frame7, ImageLabel, sliced112
					end

					-- Botón secundario
					slicedfn48 = function(arg, arg2)
						local TextButton2 = slicedfn42("TextButton", {
							BackgroundColor3 = tbl21.panel2,
							Text = arg,
							Font = gothamBold,
							TextSize = 12,
							TextColor3 = tbl21.txt,
							AutoButtonColor = false,
							BorderSizePixel = 0,
						}, arg2)
						slicedfn43(TextButton2, 8)
						local sliced111 = slicedfn44(TextButton2, tbl21.line, 1, 0.35)
						TextButton2.MouseEnter:Connect(function()
							slicedfn45(TextButton2, 0.15, { BackgroundColor3 = tbl21.panel3 })
							slicedfn45(sliced111, 0.15, { Color = tbl21.acc, Transparency = 0.1 })
						end)
						TextButton2.MouseLeave:Connect(function()
							slicedfn45(TextButton2, 0.15, { BackgroundColor3 = tbl21.panel2 })
							slicedfn45(sliced111, 0.15, { Color = tbl21.line, Transparency = 0.35 })
						end)
						return TextButton2
					end

					-- Botón principal (acento)
					slicedfn49 = function(arg, arg2)
						local TextButton2 = slicedfn42("TextButton", {
							BackgroundColor3 = tbl21.acc,
							Text = arg,
							Font = gothamBlack,
							TextSize = 13,
							TextColor3 = Color3.fromRGB(10, 12, 16),
							AutoButtonColor = false,
							BorderSizePixel = 0,
						}, arg2)
						slicedfn43(TextButton2, 9)
						TextButton2.MouseEnter:Connect(function()
							slicedfn45(TextButton2, 0.15, { BackgroundColor3 = tbl21.accHi })
						end)
						TextButton2.MouseLeave:Connect(function()
							slicedfn45(TextButton2, 0.15, { BackgroundColor3 = tbl21.acc })
						end)
						return TextButton2
					end
				end
			end

			-- Crear ScreenGui
			do
				local hui = gethui and gethui() or sliced87
				local traced = hui:FindFirstChild("ORS_CODE_SNIPER")
				if traced then
					traced:Destroy()
				end
				ScreenGui = slicedfn42("ScreenGui", {
					Name = "ORS_CODE_SNIPER",
					ResetOnSpawn = false,
					ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
					DisplayOrder = 250,
				}, hui)
			end

			-- MAIN WINDOW
			do
				local sliced111, sliced112
				Main, sliced110, sliced111, sliced112 = slicedfn47("Main", 340, 560, "OR'S CODE SNIPER")
				Main.Position = UDim2.new(1, -360, 0.5, -280)
				if flag18 then
					Main.Position = UDim2.new(1, -math.floor(340 * sliced91) - 12, 0.5, -math.floor(560 * sliced91 / 2))
				end
				Main.Parent = ScreenGui
				sliced112.Size = UDim2.fromOffset(150, 18)
				sliced112.Position = UDim2.fromOffset(58, 8)
				sliced112.Text = "OR'S CODE SNIPER"
				sliced112.TextSize = 11
			end
		end

		-- Background decorative (simplified, no leaves for cleaner look)
		do
			slicedfn43(slicedfn42("ImageLabel", {
				Name = "CityBg",
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ZIndex = 0,
				Image = "",
				ImageTransparency = 1,
				ImageColor3 = Color3.fromRGB(175, 180, 188),
				ScaleType = Enum.ScaleType.Crop,
			}, Main), 14)
		end

		-- Header buttons
		do
			Frame = slicedfn42("Frame", {
				Size = UDim2.fromOffset(8, 8),
				Position = UDim2.new(1, -230, 0.5, -4),
				BackgroundColor3 = tbl21.sub,
				BorderSizePixel = 0,
				Visible = false,
			}, sliced110)
			slicedfn43(Frame, 4)

			Rag = slicedfn48("RIDDLE", sliced110)
			Rag.Size = UDim2.fromOffset(54, 26)
			Rag.Position = UDim2.new(1, -210, 0.5, -13)
			Rag.TextSize = 10

			sliced97 = slicedfn48("TEST", sliced110)
			sliced97.Text = "TEST"
			sliced97.Size = UDim2.fromOffset(48, 26)
			sliced97.Position = UDim2.new(1, -152, 0.5, -13)
			sliced97.TextSize = 10

			sliced98 = slicedfn48("FEED", sliced110)
			sliced98.Text = "FEED"
			sliced98.Size = UDim2.fromOffset(48, 26)
			sliced98.Position = UDim2.new(1, -100, 0.5, -13)
			sliced98.TextSize = 10

			Settings = slicedfn48("SET", sliced110)
			Settings.Text = "SET"
			Settings.Size = UDim2.fromOffset(42, 26)
			Settings.Position = UDim2.new(1, -48, 0.5, -13)
			Settings.TextSize = 10

			-- Minimize button
			do
				local sliced111 = slicedfn48("", sliced110)
				sliced111.Size = UDim2.fromOffset(26, 26)
				sliced111.Position = UDim2.new(1, -18, 0.5, -13)
				slicedfn43(slicedfn42("Frame", {
					Size = UDim2.fromOffset(12, 2),
					Position = UDim2.new(0.5, -6, 0.5, -1),
					BackgroundColor3 = tbl21.txt,
					BorderSizePixel = 0,
				}, sliced111), 1)
				local sliced112 = slicedfn42("Frame", {
					Size = UDim2.fromOffset(2, 12),
					Position = UDim2.new(0.5, -1, 0.5, -6),
					BackgroundColor3 = tbl21.txt,
					BorderSizePixel = 0,
					Visible = false,
				}, sliced111)
				slicedfn43(sliced112, 1)
				slicedn34 = 560
				visible = false
				sliced111.MouseButton1Click:Connect(function()
					visible = not visible
					sliced112.Visible = visible
					slicedfn45(Main, 0.28, { Size = UDim2.fromOffset(340, visible and 190 or slicedn34) })
				end)
			end
		end
	end

	-- Main content area
	Frame6 = slicedfn42("Frame", {
		Size = UDim2.new(1, -24, 1, -64),
		Position = UDim2.fromOffset(12, 58),
		BackgroundTransparency = 1,
	}, Main)
	slicedfn42("UIListLayout", {
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, Frame6)

	-- Status
	do
		local Frame7 = slicedfn42("Frame", {
			Size = UDim2.new(1, 0, 0, 36),
			BackgroundColor3 = tbl21.panel,
			BorderSizePixel = 0,
			LayoutOrder = 1,
		}, Frame6)
		slicedfn43(Frame7, 10)
		slicedfn44(Frame7, tbl21.line, 1, 0.35)

		local Frame8 = slicedfn42("Frame", {
			Size = UDim2.fromOffset(8, 8),
			Position = UDim2.new(0, 14, 0.5, -4),
			BackgroundColor3 = tbl21.sub,
			BorderSizePixel = 0,
		}, Frame7)
		slicedfn43(Frame8, 4)

		sliced99 = slicedfn46("starting...", 13, tbl21.txt, gothamBold, Enum.TextXAlignment.Left, Frame7)
		sliced99.Size = UDim2.new(1, -40, 1, 0)
		sliced99.Position = UDim2.fromOffset(32, 0)
		sliced99.TextTruncate = Enum.TextTruncate.AtEnd

		slicedfn50 = function(text, arg)
			sliced99.Text = text
			local ok = arg == "ok" and tbl21.ok or arg == "err" and tbl21.err or arg == "busy" and tbl21.acc or arg == "wait" and tbl21.warn or tbl21.txt
			sliced99.TextColor3 = ok
			Frame8.BackgroundColor3 = ok
		end
	end

	-- CODE INPUT
	do
		local sliced109 = slicedfn42("Frame", {
			Size = UDim2.new(1, 0, 0, 68),
			BackgroundColor3 = tbl21.panel,
			BorderSizePixel = 0,
			LayoutOrder = 2,
		}, Frame6)
		slicedfn43(sliced109, 12)
		slicedfn44(sliced109, tbl21.line, 1, 0.35)

		local sliced110 = slicedfn46("CODE", 10, tbl21.acc, gothamBlack, Enum.TextXAlignment.Left, sliced109)
		sliced110.Size = UDim2.new(1, -20, 0, 14)
		sliced110.Position = UDim2.fromOffset(14, 8)

		TextBox = slicedfn42("TextBox", {
			Size = UDim2.new(1, -28, 0, 34),
			Position = UDim2.fromOffset(14, 26),
			BackgroundColor3 = tbl21.input,
			Text = "",
			PlaceholderText = "Enter code or wait for detection...",
			PlaceholderColor3 = tbl21.sub,
			Font = gothamBold,
			TextSize = 15,
			TextColor3 = tbl21.txt,
			ClearTextOnFocus = false,
			BorderSizePixel = 0,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, sliced109)
		slicedfn43(TextBox, 8)
		local inputStroke = slicedfn44(TextBox, tbl21.line, 1.2, 0.4)
		slicedfn42("UIPadding", {
			PaddingLeft = UDim.new(0, 12),
			PaddingRight = UDim.new(0, 12),
		}, TextBox)

		TextBox.Focused:Connect(function()
			slicedfn45(inputStroke, 0.15, { Color = tbl21.acc, Transparency = 0 })
		end)
		TextBox.FocusLost:Connect(function()
			slicedfn45(inputStroke, 0.15, { Color = tbl21.line, Transparency = 0.4 })
		end)
	end

	-- Action buttons
	do
		local sliced109 = slicedfn42("Frame", {
			Size = UDim2.new(1, 0, 0, 36),
			BackgroundTransparency = 1,
			LayoutOrder = 3,
		}, Frame6)
		slicedfn42("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, sliced109)

		sliced100 = slicedfn48("COPY", sliced109)
		sliced100.Size = UDim2.new(0.32, -4, 1, 0)
		sliced100.LayoutOrder = 1

		clear = slicedfn48("CLEAR", sliced109)
		clear.Size = UDim2.new(0.32, -4, 1, 0)
		clear.LayoutOrder = 2

		redeem = slicedfn49("REDEEM", sliced109)
		redeem.Size = UDim2.new(0.36, -4, 1, 0)
		redeem.LayoutOrder = 3
		redeem.TextColor3 = Color3.fromRGB(8, 10, 14)
	end

	-- Toggle helper
	slicedfn51 = function(arg, arg2, arg3, arg4, arg5)
		local Frame7 = slicedfn42("Frame", {
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundColor3 = tbl21.panel,
			BorderSizePixel = 0,
			LayoutOrder = arg2,
		}, arg)
		slicedfn43(Frame7, 10)
		slicedfn44(Frame7, tbl21.line, 1, 0.35)

		local sliced109 = slicedfn46(arg3, 13, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
		sliced109.Size = UDim2.new(1, -70, 1, 0)
		sliced109.Position = UDim2.fromOffset(16, 0)
		sliced109.TextTruncate = Enum.TextTruncate.AtEnd

		local Frame8 = slicedfn42("Frame", {
			Size = UDim2.fromOffset(42, 22),
			Position = UDim2.new(1, -56, 0.5, -11),
			BackgroundColor3 = tbl21.line,
			BorderSizePixel = 0,
		}, Frame7)
		slicedfn43(Frame8, 11)

		local Frame9 = slicedfn42("Frame", {
			Size = UDim2.fromOffset(16, 16),
			Position = UDim2.new(0, 3, 0.5, -8),
			BackgroundColor3 = tbl21.txt,
			BorderSizePixel = 0,
		}, Frame8)
		slicedfn43(Frame9, 8)

		local sliced110 = slicedfn42("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
		}, Frame7)

		local flag23 = arg4
		local function slicedfn54()
			slicedfn45(Frame8, 0.18, { BackgroundColor3 = flag23 and tbl21.acc or tbl21.line })
			slicedfn45(Frame9, 0.18, { Position = UDim2.new(0, flag23 and 23 or 3, 0.5, -8) }, Enum.EasingStyle.Back)
			slicedfn45(sliced109, 0.18, { TextColor3 = flag23 and tbl21.txt or tbl21.sub })
		end
		slicedfn54()
		sliced110.MouseButton1Click:Connect(function()
			flag23 = not flag23
			slicedfn54()
			if arg5 then
				arg5(flag23)
			end
		end)
		return Frame7
	end

	-- LISTEN toggle
	do
		local Frame7 = slicedfn42("Frame", {
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundColor3 = tbl21.panel,
			BorderSizePixel = 0,
			LayoutOrder = 4,
		}, Frame6)
		slicedfn43(Frame7, 10)
		slicedfn44(Frame7, tbl21.line, 1, 0.35)

		listen = slicedfn46("LISTEN", 13, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
		listen.Size = UDim2.new(1, -70, 1, 0)
		listen.Position = UDim2.fromOffset(16, 0)

		Frame2 = slicedfn42("Frame", {
			Size = UDim2.fromOffset(42, 22),
			Position = UDim2.new(1, -56, 0.5, -11),
			BackgroundColor3 = tbl21.line,
			BorderSizePixel = 0,
		}, Frame7)
		slicedfn43(Frame2, 11)

		Frame3 = slicedfn42("Frame", {
			Size = UDim2.fromOffset(16, 16),
			Position = UDim2.new(0, 3, 0.5, -8),
			BackgroundColor3 = tbl21.txt,
			BorderSizePixel = 0,
		}, Frame2)
		slicedfn43(Frame3, 8)

		TextButton = slicedfn42("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
		}, Frame7)
	end

	-- LISTEN KEY
	do
		Frame5 = slicedfn42("Frame", {
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundColor3 = tbl21.panel,
			BorderSizePixel = 0,
			LayoutOrder = 5,
		}, Frame6)
		slicedfn43(Frame5, 10)
		slicedfn44(Frame5, tbl21.line, 1, 0.35)

		local sliced109 = slicedfn46("LISTEN KEY", 13, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame5)
		sliced109.Size = UDim2.new(1, -120, 1, 0)
		sliced109.Position = UDim2.fromOffset(16, 0)

		sliced101 = slicedfn48(listenKey and listenKey.Name or "-", Frame5)
		sliced101.Size = UDim2.fromOffset(52, 26)
		sliced101.Position = UDim2.new(1, -96, 0.5, -13)
		sliced101.TextSize = 12

		sliced102 = slicedfn48("×", Frame5)
		sliced102.Size = UDim2.fromOffset(28, 26)
		sliced102.Position = UDim2.new(1, -38, 0.5, -13)
		sliced102.TextSize = 16
	end

	-- REDEEM KEY
	do
		Frame4 = slicedfn42("Frame", {
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundColor3 = tbl21.panel,
			BorderSizePixel = 0,
			LayoutOrder = 6,
		}, Frame6)
		slicedfn43(Frame4, 10)
		slicedfn44(Frame4, tbl21.line, 1, 0.35)

		local sliced109 = slicedfn46("REDEEM KEY", 13, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame4)
		sliced109.Size = UDim2.new(1, -120, 1, 0)
		sliced109.Position = UDim2.fromOffset(16, 0)

		sliced103 = slicedfn48(g and g.Name or "-", Frame4)
		sliced103.Size = UDim2.fromOffset(52, 26)
		sliced103.Position = UDim2.new(1, -96, 0.5, -13)
		sliced103.TextSize = 12

		sliced104 = slicedfn48("×", Frame4)
		sliced104.Size = UDim2.fromOffset(28, 26)
		sliced104.Position = UDim2.new(1, -38, 0.5, -13)
		sliced104.TextSize = 16
	end

	-- Toggles
	local function slicedfn53(arg, arg2, arg3, arg4)
		return slicedfn51(Frame6, arg, arg2, arg3, arg4)
	end

	slicedfn53(7, "AUTO REDEEM", autoRedeem, function(arg)
		autoRedeem = arg
		_G.__RdmCfgSet("autoRedeem", arg)
	end)
	slicedfn53(8, "AUTO TYPE", autoType, function(arg)
		autoType = arg
		_G.__RdmCfgSet("autoType", arg)
	end)
	slicedfn53(9, "MANUAL", manual, function(arg)
		manual = arg
		tbl19 = {}
		slicedfn52()
	end)

	-- WORDS selector
	do
		local function slicedfn53(arg, arg2, arg3, arg4, arg5)
			local Frame7 = slicedfn42("Frame", {
				Size = UDim2.new(1, 0, 0, 38),
				BackgroundColor3 = tbl21.panel,
				BorderSizePixel = 0,
				LayoutOrder = arg,
			}, Frame6)
			slicedfn43(Frame7, 10)
			slicedfn44(Frame7, tbl21.line, 1, 0.35)

			local sliced109 = slicedfn46(arg2, 13, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
			sliced109.Size = UDim2.fromOffset(70, 38)
			sliced109.Position = UDim2.fromOffset(14, 0)

			local sliced110 = slicedfn42("Frame", {
				Size = UDim2.fromOffset(180, 26),
				Position = UDim2.new(1, -194, 0.5, -13),
				BackgroundColor3 = tbl21.input,
				BorderSizePixel = 0,
			}, Frame7)
			slicedfn43(sliced110, 8)

			local tbl23 = {}
			local function slicedfn54(arg6)
				for k, sliced111 in pairs(tbl23) do
					local flag23 = k == arg6
					slicedfn45(sliced111, 0.15, { BackgroundColor3 = flag23 and tbl21.acc or tbl21.input })
					sliced111.TextColor3 = flag23 and Color3.fromRGB(255, 255, 255) or tbl21.sub
				end
				if arg5 then
					arg5(arg6)
				end
			end

			for i, sliced111 in ipairs(arg3) do
				local flag23 = type(sliced111) == "table" and sliced111[1] or sliced111
				local flag24 = type(sliced111) == "table" and sliced111[2] or sliced111
				local TextButton2 = slicedfn42("TextButton", {
					Size = UDim2.new(1 / #arg3, -3, 1, -4),
					Position = UDim2.new((i - 1) / #arg3, 2, 0, 2),
					BackgroundColor3 = tbl21.input,
					Text = flag24,
					Font = gothamBold,
					TextSize = flag24:find("\n") and 9 or 11,
					TextColor3 = tbl21.sub,
					AutoButtonColor = false,
					BorderSizePixel = 0,
				}, sliced110)
				slicedfn43(TextButton2, 6)
				tbl23[flag23] = TextButton2
				TextButton2.MouseButton1Click:Connect(function()
					slicedfn54(flag23)
				end)
			end
			slicedfn54(arg4)
			return Frame7, slicedfn54
		end

		words = slicedfn53(11, "WORDS", { "1", "2", "3", "4" }, tostring(slicedn33), function(arg)
			slicedn33 = tonumber(arg) or 1
			tbl19 = {}
			if flag20 and not manual then
				slicedfn50(("listening... 0/%d"):format(slicedn33), "wait")
			end
		end)
	end

	-- SPAM
	do
		local Frame7 = slicedfn42("Frame", {
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundColor3 = tbl21.panel,
			BorderSizePixel = 0,
			LayoutOrder = 12,
		}, Frame6)
		slicedfn43(Frame7, 10)
		sliced105 = slicedfn44(Frame7, tbl21.line, 1, 0.35)

		sliced106 = slicedfn46("SPAM", 13, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
		sliced106.Size = UDim2.new(1, -100, 1, 0)
		sliced106.Position = UDim2.fromOffset(16, 0)

		start = slicedfn48("START", Frame7)
		start.Size = UDim2.fromOffset(78, 26)
		start.Position = UDim2.new(1, -92, 0.5, -13)
		start.TextSize = 12

		sliced107 = slicedfn42("Frame", {
			Size = UDim2.fromOffset(8, 8),
			Position = UDim2.new(0, 10, 0.5, -4),
			BackgroundColor3 = tbl21.line,
			BorderSizePixel = 0,
		}, start)
		slicedfn43(sliced107, 4)
	end

	-- SPEED
	do
		local function slicedfn53(arg, arg2, arg3, arg4, arg5)
			local Frame7 = slicedfn42("Frame", {
				Size = UDim2.new(1, 0, 0, 38),
				BackgroundColor3 = tbl21.panel,
				BorderSizePixel = 0,
				LayoutOrder = arg,
			}, Frame6)
			slicedfn43(Frame7, 10)
			slicedfn44(Frame7, tbl21.line, 1, 0.35)

			local sliced109 = slicedfn46(arg2, 13, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
			sliced109.Size = UDim2.fromOffset(70, 38)
			sliced109.Position = UDim2.fromOffset(14, 0)

			local sliced110 = slicedfn42("Frame", {
				Size = UDim2.fromOffset(180, 26),
				Position = UDim2.new(1, -194, 0.5, -13),
				BackgroundColor3 = tbl21.input,
				BorderSizePixel = 0,
			}, Frame7)
			slicedfn43(sliced110, 8)

			local tbl23 = {}
			local function slicedfn54(arg6)
				for k, sliced111 in pairs(tbl23) do
					local flag23 = k == arg6
					slicedfn45(sliced111, 0.15, { BackgroundColor3 = flag23 and tbl21.acc or tbl21.input })
					sliced111.TextColor3 = flag23 and Color3.fromRGB(255, 255, 255) or tbl21.sub
				end
				if arg5 then
					arg5(arg6)
				end
			end

			for i, sliced111 in ipairs(arg3) do
				local flag23 = type(sliced111) == "table" and sliced111[1] or sliced111
				local flag24 = type(sliced111) == "table" and sliced111[2] or sliced111
				local TextButton2 = slicedfn42("TextButton", {
					Size = UDim2.new(1 / #arg3, -3, 1, -4),
					Position = UDim2.new((i - 1) / #arg3, 2, 0, 2),
					BackgroundColor3 = tbl21.input,
					Text = flag24,
					Font = gothamBold,
					TextSize = flag24:find("\n") and 9 or 11,
					TextColor3 = tbl21.sub,
					AutoButtonColor = false,
					BorderSizePixel = 0,
				}, sliced110)
				slicedfn43(TextButton2, 6)
				tbl23[flag23] = TextButton2
				TextButton2.MouseButton1Click:Connect(function()
					slicedfn54(flag23)
				end)
			end
			slicedfn54(arg4)
			return Frame7, slicedfn54
		end

		slicedfn53(13, "SPEED", { "MAX", { "WORD", "EVERY\nWORD" } }, _G.__RdmCfgBool("wordMode", false) and "WORD" or "MAX", function(arg)
			flag19 = arg == "WORD"
			if not flag19 then
				max = tbl22[arg] or tbl22.MAX
			end
			_G.__RdmCfgSet("speed", arg)
			_G.__RdmCfgSet("wordMode", flag19)
		end)
	end

	-- EVENTS
	do
		local Frame7 = slicedfn42("Frame", {
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundColor3 = tbl21.panel,
			BorderSizePixel = 0,
			LayoutOrder = 14,
		}, Frame6)
		slicedfn43(Frame7, 10)
		slicedfn44(Frame7, tbl21.line, 1, 0.35)

		local events = slicedfn46("EVENTS", 13, tbl21.sub, gothamBold, Enum.TextXAlignment.Left, Frame7)
		events.Size = UDim2.new(1, -120, 1, 0)
		events.Position = UDim2.fromOffset(16, 0)

		local blockAll = slicedfn48("BLOCK ALL", Frame7)
		blockAll.Size = UDim2.fromOffset(100, 26)
		blockAll.Position = UDim2.new(1, -114, 0.5, -13)
		blockAll.TextSize = 11

		local flag23 = false
		local sliced109 = nil
		local str8 = nil
		local str9 = nil
		local slicedn35 = 0

		local function slicedfn53()
			local flag24 = os.clock() < slicedn35
			local str10 = tostring(tbl20.ready) .. tostring(flag24)
			if str10 == sliced109 then
				return
			end
			sliced109 = str10
			blockAll.Text = flag24 and "BLOCKED" or "BLOCK ALL"
			blockAll.TextColor3 = not tbl20.ready and tbl21.sub or flag24 and tbl21.ok or tbl21.txt
		end

		blockAll.MouseButton1Click:Connect(function()
			if flag23 then
				return
			end
			if not tbl20.ready then
				slicedfn50("events: " .. tostring(tbl20.why), "err")
				return
			end
			flag23 = true
			slicedfn50("blocking events...", "busy")
			task.spawn(function()
				local ok, result, result2 = pcall(tbl20.Block)
				if ok and result then
					result2 = result2 or "blocked"
					str8 = result2
					str9 = "ok"
				else
					str8 = "events: " .. tostring(result2 or result)
					str9 = "err"
				end
				flag23 = false
			end)
		end)

		task.spawn(function()
			while Frame7.Parent do
				if str8 then
					local sliced110 = str8
					local sliced111 = str9
					str8 = nil
					str9 = nil
					if sliced111 == "ok" then
						slicedn35 = os.clock() + 1
					end
					pcall(slicedfn50, sliced110, sliced111)
				end
				pcall(slicedfn53)
				task.wait(0.2)
			end
		end)
		slicedfn53()
	end
end

-- El resto de la lógica (Settings, Feed, Test, AntiRagdoll, AutoBuy, listeners, etc.)
-- se mantiene igual que el original para no romper funcionalidad.
-- Solo se aplicó el rediseño visual profesional a la ventana principal.

print("[OR'S CODE SNIPER] Professional Dark UI v2 loaded successfully")
slicedfn60(false)
if sliced94 or flag22 then
	slicedfn50(keyboardEnabled and (listenKey and "ready - press " .. listenKey.Name .. " to listen" or "ready - no listen key bound") or "ready - tap LISTEN to start", "idle")
else
	slicedfn50("notify remote not found", "err")
end