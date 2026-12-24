-- Deobfuscated by @4nza_
-- bounty.lua, devirtualized: "GRAVITY Auto Bounty", a Blox Fruits script.
--
-- Reconstructed from the VM bytecode. Strings, numbers, calls and control flow come from the bytecode.
-- Variable and function names are invented: the originals are not stored in the file.
-- Variables of the main body live in the table M, because Luau allows only 200 locals per function.
-- Large bare numbers passed as arguments or XORed with bit32.bxor are leftovers of the obfuscator's rolling keys.

local M = {}
if not game:IsLoaded() then
	game.Loaded:Wait()
end
while true do
	task.wait()
	if game:GetService("Players").LocalPlayer then
		break
	end
end
task.wait(5)
if not _G.GRAVITY_autobounty_Loaded then
	_G.GRAVITY_autobounty_Loaded = true
	M.Players = game:GetService("Players")
	M.RunService = game:GetService("RunService")
	M.ReplicatedStorage = game:GetService("ReplicatedStorage")
	M.Workspace = game:GetService("Workspace")
	M.VirtualInputManager = game:GetService("VirtualInputManager")
	M.VirtualUser = game:GetService("VirtualUser")
	M.CommF_ = M.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")
	M.CommE = M.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommE")
	M.localPlayer = M.Players.LocalPlayer
	M.Net = M.ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net")
	task.spawn(function()
		task.wait(math.random(6, 7))
		for key, value in ipairs({Enum.KeyCode.One, Enum.KeyCode.Two, Enum.KeyCode.Three, Enum.KeyCode.Four}) do
			pcall(function()
				M.VirtualInputManager:SendKeyEvent(true, value, false, game)
				return
			end)
			task.wait(0.08)
			pcall(function()
				M.VirtualInputManager:SendKeyEvent(false, value, false, game)
				return
			end)
			task.wait(0.12)
		end
		return
	end)
	M.v1 = nil
	M.v2 = nil
	M.tbl = {
		TP_DISTANCE = 2000,
		TP_RECOVERY_DISTANCE = 1000,
		TP_ABOVE_STUDS = 700,
		FLEE_TWEEN_UP = 150,
		FLEE_ENEMY_ABOVE_MIN = 500,
		FLEE_ENEMY_ABOVE_MAX = 1000,
		FLEE_SKY_Y = 67000,
		REPEAT_F_ON_SAME_TARGET = true,
		GravityFEnabled = true,
		GravityFTeamReadyAt = math.huge,
		LastFSequenceTarget = nil,
		FSequenceRunning = false,
		LastInstantTPAt = 0,
		TeleportAttemptBusy = false,
		TeleportRecoveryInProgress = false,
		FailedTargetRoot = nil,
		FailedTeleportCount = 0,
		NextTeleportAttemptAt = 0,
		GTP = {},
	}
	M.gTP = M.tbl.GTP
	M.fn_1139 = function()
		local v3, v4 = pcall(function()
			local PlayerGui = M.localPlayer:FindFirstChild("PlayerGui")
			if PlayerGui then
				local Main = PlayerGui:FindFirstChild("Main")
				if Main then
					local Skills = Main:FindFirstChild("Skills")
					if Skills then
						local Gravity_Gravity = Skills:FindFirstChild("Gravity-Gravity")
						if Gravity_Gravity then
							local F = Gravity_Gravity:FindFirstChild("F")
							if F then
								local Cooldown = F:FindFirstChild("Cooldown")
								if Cooldown and Cooldown:IsA("GuiObject") then
									return Cooldown
								end
								return nil
							end
							return nil
						end
						return nil
					end
					return nil
				end
			end
			return nil
		end)
		if not (v3 and v4) then
			v4 = nil
		end
		return v4
	end
	M.fn_1741 = function()
		local v5 = M.fn_1139()
		local flag
		if v5 then
			if v5.Visible then
				flag = v5.AbsoluteSize.X > 1
				if flag then
					flag = v5.Size.X.Scale > 0.001
				end
				return flag
			end
			return false
		end
		return flag
	end
	M.gTP.fReady = function()
		local flag2, v7 = pcall(function()
			local v6 = M.fn_1741()
			if v6 ~= nil then
				return v6 == false
			end
			local character = M.localPlayer.Character
			if character then
				local Humanoid = character:FindFirstChildOfClass("Humanoid")
				if Humanoid and character:FindFirstChild("Gravity-Gravity") then
					for key2, value2 in ipairs(Humanoid:GetChildren()) do
						if value2:IsA("RemoteFunction") then
							return true
						end
					end
					return false
				end
			end
			return false
		end)
		if flag2 then
			flag2 = v7 == true
		end
		return flag2
	end
	M.fn_449 = function(arg)
		if not arg then
			return nil
		end
		local v8 = nil
		pcall(function()
			v8 = arg:FindFirstChild("")
			return
		end)
		if v8 and v8:IsA("RemoteFunction") then
			return v8
		end
		local v9, v10 = pcall(function()
			for key3, value3 in ipairs(arg:GetChildren()) do
				if value3:IsA("RemoteFunction") then
					return value3
				end
			end
			return nil
		end)
		if not (v9 and v10) then
			v10 = nil
		end
		return v10
	end
	M.fn_2119 = function(arg2)
		if arg2 then
			local Gravity_Gravity2 = arg2:FindFirstChild("Gravity-Gravity")
			if Gravity_Gravity2 and Gravity_Gravity2:IsA("Tool") then
				return Gravity_Gravity2
			end
		end
		local Backpack = M.localPlayer:FindFirstChildOfClass("Backpack")
		if Backpack then
			local Gravity_Gravity3 = Backpack:FindFirstChild("Gravity-Gravity")
			if Gravity_Gravity3 and Gravity_Gravity3:IsA("Tool") then
				return Gravity_Gravity3
			end
		end
		return nil
	end
	M.fn_1175 = function(arg3, arg4)
		local flag4, v12 = pcall(function()
			local v11 = M.fn_2119(arg3)
			if v11 then
				if v11.Parent ~= arg3 then
					arg4:EquipTool(v11)
				end
				local flag3 = v11.Parent == arg3
				if not flag3 then
					flag3 = arg3:FindFirstChild("Gravity-Gravity") ~= nil
				end
				return flag3
			end
			return false
		end)
		if flag4 then
			flag4 = v12 == true
		end
		return flag4
	end
	M.gTP.prepare = function()
		local character2 = M.localPlayer.Character
		if character2 then
			local Humanoid2 = character2:FindFirstChildOfClass("Humanoid")
			if Humanoid2 and not (Humanoid2.Health <= 0) then
				return M.fn_1175(character2, Humanoid2)
			end
		end
		return false
	end
	M.gTP.teleportTo = function(arg5)
		if M.tbl.TeleportAttemptBusy or M.tbl.TeleportRecoveryInProgress or not (not (tick() < M.tbl.NextTeleportAttemptAt) and arg5) or not (arg5.Parent and M.tbl.GravityFEnabled) then
			return false
		end
		M.tbl.TeleportAttemptBusy = true
		task.spawn(function()
			local v13 = false
			local v14 = false
			local pcallRef = pcall
			local v15 = 238400432
			local function fn_702()
				local v16 = tick() + 20
				local character3 = nil
				local Humanoid3 = nil
				local v17 = nil
				while not (not (tick() < v16) or not arg5.Parent) do
					character3 = M.localPlayer.Character
					if character3 then
						Humanoid3 = character3:FindFirstChildOfClass("Humanoid")
						if Humanoid3 and 0 < Humanoid3.Health then
							v17 = M.fn_2119(character3)
							if v17 then
								break
							end
							task.wait(0.15)
							continue
						end
					else
						Humanoid3 = character3
					end
					task.wait(0.15)
				end
				if v17 and character3 and Humanoid3 then
					if v17.Parent ~= character3 then
						Humanoid3:EquipTool(v17)
					end
					local v18 = tick() + 2
					while not (not (tick() < v18) or v17.Parent == character3) do
						task.wait(0.05)
					end
					if not (v17.Parent ~= character3) then
						task.wait(1)
						local v19 = tick() + 20
						while not (not (tick() < v19) or not arg5.Parent) do
							if M.gTP.fReady() then
								task.wait(0.5)
								if M.gTP.fReady() then
									local character4 = M.localPlayer.Character
									if character4 then
										local Humanoid4 = character4:FindFirstChildOfClass("Humanoid")
										if Humanoid4 and not (Humanoid4.Health <= 0) and arg5.Parent then
											local Gravity_Gravity4 = character4:FindFirstChild("Gravity-Gravity")
											if Gravity_Gravity4 and Gravity_Gravity4.Parent == character4 then
												local v20 = M.fn_449(Humanoid4)
												if v20 and v20.Parent and M.gTP.fReady() then
													local cFrame = arg5.CFrame
													v13 = true
													v20:InvokeServer("F", true, cFrame, Vector3.new(0, 0, 0), true)
													task.wait(1.25)
													local character5 = M.localPlayer.Character
													if character5 then
														local HumanoidRootPart = character5:FindFirstChild("HumanoidRootPart")
														if HumanoidRootPart and arg5.Parent then
															v14 = (arg5.Position - HumanoidRootPart.Position).Magnitude <= M.tbl.TP_RECOVERY_DISTANCE
															break
														end
														break
													end
													break
												end
												break
											end
											break
										end
										break
									end
									break
								end
							end
							task.wait(0.05)
						end
					end
				end
				return
			end
			v15 = 27195512
			local v21, v22 = pcallRef(fn_702)
			if v21 and v13 and v14 then
				M.tbl.LastInstantTPAt = tick()
				M.tbl.FailedTargetRoot = nil
				M.tbl.FailedTeleportCount = 0
				M.tbl.NextTeleportAttemptAt = tick() + 1.5
			else
				local v23, v24
				if v13 and arg5.Parent and M.tbl.GravityFEnabled then
					task.wait(0.25)
					local character6 = M.localPlayer.Character
					if character6 then
						local HumanoidRootPart2 = character6:FindFirstChild("HumanoidRootPart")
						if HumanoidRootPart2 and M.tbl.TP_RECOVERY_DISTANCE < (arg5.Position - HumanoidRootPart2.Position).Magnitude then
							if M.tbl.FailedTargetRoot ~= arg5 then
								M.tbl.FailedTargetRoot = arg5
								M.tbl.FailedTeleportCount = 0
							end
							M.tbl.FailedTeleportCount = M.tbl.FailedTeleportCount + 1
							M.tbl.NextTeleportAttemptAt = tick() + 0.75
							if not (not (2 <= M.tbl.FailedTeleportCount) or M.tbl.TeleportRecoveryInProgress) then
								M.tbl.TeleportRecoveryInProgress = true
								local spawn = task.spawn
								local v25 = 522617649
								local function fn_282()
									if not (v25 ~= 82831460) then
										while true do
											local v26 = 0
											while true do
												if M.tbl.GravityFEnabled and M.v2 and not (M.tbl.FailedTargetRoot ~= arg5 or not arg5.Parent) then
													local character7 = M.localPlayer.Character
													if character7 then
														local HumanoidRootPart3 = character7:FindFirstChild("HumanoidRootPart")
														if HumanoidRootPart3 then
															if not ((arg5.Position - HumanoidRootPart3.Position).Magnitude <= M.tbl.TP_RECOVERY_DISTANCE) then
																local v27 = M.v1
																if M.v1 then
																	v27 = M.v1()
																end
																if v27 and v27 ~= "BountyAtRisk" then
																	v26 = v26 + 1
																	if not (2 <= v26) then
																		task.wait(0.5)
																		continue
																	end
																	local Humanoid5 = character7:FindFirstChildOfClass("Humanoid")
																	local HumanoidRootPart4 = character7:FindFirstChild("HumanoidRootPart")
																	local v28
																	if M.v1 then
																		v28 = M.v1()
																		if v28 then
																			if Humanoid5 and 0 < Humanoid5.Health and (HumanoidRootPart4 and M.tbl.FailedTargetRoot == arg5) and (arg5.Parent and M.tbl.TP_RECOVERY_DISTANCE < (arg5.Position - HumanoidRootPart4.Position).Magnitude and v28 ~= "BountyAtRisk") then
																				M.tbl.FailedTeleportCount = 0
																				M.tbl.FailedTargetRoot = nil
																				Humanoid5.Health = 0
																				break
																			end
																			break
																		end
																		v28 = "BountyAtRisk"
																		if Humanoid5 and 0 < Humanoid5.Health and (HumanoidRootPart4 and M.tbl.FailedTargetRoot == arg5) and (arg5.Parent and M.tbl.TP_RECOVERY_DISTANCE < (arg5.Position - HumanoidRootPart4.Position).Magnitude and v28 ~= "BountyAtRisk") then
																			M.tbl.FailedTeleportCount = 0
																			M.tbl.FailedTargetRoot = nil
																			Humanoid5.Health = 0
																			break
																		end
																		break
																	end
																	v28 = "BountyAtRisk"
																	if Humanoid5 and 0 < Humanoid5.Health and (HumanoidRootPart4 and M.tbl.FailedTargetRoot == arg5) and (arg5.Parent and M.tbl.TP_RECOVERY_DISTANCE < (arg5.Position - HumanoidRootPart4.Position).Magnitude and v28 ~= "BountyAtRisk") then
																		M.tbl.FailedTeleportCount = 0
																		M.tbl.FailedTargetRoot = nil
																		Humanoid5.Health = 0
																		break
																	end
																	break
																else
																	v26 = 0
																end
																task.wait(0.5)
																continue
															end
															break
														end
														task.wait(0.5)
														v26 = 0
														continue
													end
													task.wait(0.5)
													v26 = 0
													continue
												end
												break
											end
											break
										end
									end
									if not (bit32.bxor(v25, 322983737) ~= 89567025) then
										v25 = bit32.bxor(v25, 3501819467)
									end
									M.tbl.TeleportRecoveryInProgress = false
									return
								end
								v25 = 82831460
								spawn(fn_282)
							end
						else
							M.tbl.LastInstantTPAt = tick()
							M.tbl.FailedTargetRoot = nil
							M.tbl.FailedTeleportCount = 0
							v23 = M.tbl
							v24 = tick() + 1.5
							v23.NextTeleportAttemptAt = v24
						end
					else
						M.tbl.LastInstantTPAt = tick()
						M.tbl.FailedTargetRoot = nil
						M.tbl.FailedTeleportCount = 0
						v23 = M.tbl
						v24 = tick() + 1.5
						v23.NextTeleportAttemptAt = v24
					end
				else
					v23 = M.tbl
					v24 = tick() + 0.75
					v23.NextTeleportAttemptAt = v24
				end
				if not v21 then
					warn("[GRAVITY Gravity TP] " .. tostring(v22))
				end
			end
			M.tbl.TeleportAttemptBusy = false
			return
		end)
		return true
	end
	M.gTP.pressF = function(arg6)
		local tbl2 = {Started = false, Finished = false, Succeeded = false}
		task.spawn(function()
			local pcallResult = pcall(function()
				if M.tbl.GravityFEnabled and not (tick() < M.tbl.GravityFTeamReadyAt) and M.gTP.fReady() then
					local character8 = M.localPlayer.Character
					if character8 then
						local Humanoid6 = character8:FindFirstChildOfClass("Humanoid")
						if Humanoid6 and not (Humanoid6.Health <= 0) and M.fn_1175(character8, Humanoid6) then
							local v29 = M.fn_449(Humanoid6)
							if v29 and M.gTP.fReady() then
								tbl2.Started = true
								v29:InvokeServer("F", true, CFrame.new(arg6), Vector3.new(0, 0, 0), true)
							end
						end
					end
				end
				return
			end)
			if pcallResult then
				pcallResult = tbl2.Started
			end
			tbl2.Succeeded = pcallResult
			tbl2.Finished = true
			return
		end)
		return tbl2
	end
	M.gTP.runFSequence = function(arg7, arg8, arg9)
		if M.tbl.GravityFEnabled then
			local function fn_918(arg10)
				local v30, v31 = pcall(arg8)
				local flag5 = not v30
				if v30 then
					flag5 = v31 == true
					if not flag5 then
						flag5 = not M.tbl.GravityFEnabled
					end
				end
				return flag5, bit32.bxor(arg10, 487931053)
			end
			local function fn_2342(arg11)
				local v32
				while true do
					local v33
					v33, v32 = fn_918(bit32.bxor(arg11, 207382172))
					if v33 then
						break
					end
					pcall(M.gTP.prepare)
					if M.gTP.fReady() and M.tbl.GravityFTeamReadyAt <= tick() then
						return 442386449, true
					end
					M.RunService.Heartbeat:Wait()
				end
				return bit32.bxor(v32, 337794149), false
			end
			local v34, v35 = fn_2342(523585093)
			if v35 then
				local v36, v37 = fn_918(bit32.bxor(v34, 154626248))
				if v36 then
					return false
				end
				local v38, v39 = pcall(arg7)
				if v38 and (v39 and not fn_918(bit32.bxor(v34, 154626248))) and ((function(arg12, arg13)
					while not fn_918(325656793) do
						local pressFResult, v40, v41, v42, v43
						if not M.gTP.fReady() then
							local v44, v45 = fn_2342(523585093)
							if v45 then
								pressFResult = M.gTP.pressF(arg12)
								if pressFResult then
									while true do
										if not pressFResult.Finished and M.gTP.fReady() then
											v40, v41 = fn_918(bit32.bxor(arg13, 136131757))
											if v40 then
												return false
											end
											M.RunService.Heartbeat:Wait()
											continue
										end
										break
									end
								end
								if M.gTP.fReady() then
									if fn_918(bit32.bxor(arg13, 136131757)) then
										break
									end
									task.wait(0.15)
									v42, v43 = pcall(arg7)
									arg12 = v43
									if v42 and arg12 then
										continue
									end
									break
								end
								return true
							end
							break
						end
						pressFResult = M.gTP.pressF(arg12)
						if pressFResult then
							while true do
								if not pressFResult.Finished and M.gTP.fReady() then
									v40, v41 = fn_918(bit32.bxor(arg13, 136131757))
									if v40 then
										return false
									end
									M.RunService.Heartbeat:Wait()
									continue
								end
								break
							end
						end
						if M.gTP.fReady() then
							if fn_918(bit32.bxor(arg13, 136131757)) then
								break
							end
							task.wait(0.15)
							v42, v43 = pcall(arg7)
							arg12 = v43
							if v42 and arg12 then
								continue
							end
							break
						end
						return true
					end
					return false
				end)(v39, 460592244) and not fn_918(325656793)) then
					if arg9 then
						pcall(arg9)
					end
					return true
				end
			end
			return false
		end
		return
	end
	M.v46, M.v47 = (function(arg14)
		local getgenvRef = getgenv
		if getgenvRef then
			getgenvRef = getgenv()
		end
		if type(getgenvRef) ~= "table" then
			return false, bit32.bxor(arg14, 246959979)
		end
		local language = getgenvRef.Language
		if type(language) ~= "string" then
			language = getgenvRef.language
		end
		if type(language) ~= "string" then
			return false, 509073688
		end
		local lowerResult = string.lower(language)
		local flag6 = lowerResult == "english"
		if not flag6 then
			flag6 = lowerResult == "en"
			if not flag6 then
				flag6 = lowerResult == "eng"
			end
		end
		return flag6, 509073688
	end)(284137075)
	M.tbl3 = {
		["Water Walk / Water Protection"] = "Water Walk / Water Protection",
		["Thickens the water plane and protects chase/Soru destinations"] = "Thickens the water plane and protects chase/Soru destinations",
		["V4 Only"] = "V4 Only",
		["Only cast this category's selected skills while transformed into V4"] = "Only cast this category's selected skills while transformed into V4",
		["FPS Boost"] = "FPS Boost",
		["Simplifies map and effects with frame-batched processing"] = "Simplifies map and effects with frame-batched processing",
		["Restoring visuals; the original flag is unavailable, rejoin to reset it"] = "Restoring visuals; the original flag is unavailable, rejoin to reset it",
		["Script is already running, do not execute again!"] = "Script is already running, do not execute again!",
		Basic = "Basic",
		["Auto Bounty"] = "Auto Bounty",
		["Skill Config"] = "Skill Config",
		["Combat Settings"] = "Combat Settings",
		Server = "Server",
		Settings = "Settings",
		Self = "Self",
		["Left the server"] = "Left the server",
		["Character not loaded"] = "Character not loaded",
		["Missing Humanoid/HRP"] = "Missing Humanoid/HRP",
		Dead = "Dead",
		["In raid"] = "In raid",
		["Safe zone, not in combat"] = "Safe zone, not in combat",
		["PvP disabled"] = "PvP disabled",
		["1v1 arena"] = "1v1 arena",
		["Same team (Marines)"] = "Same team (Marines)",
		["Level unreadable"] = "Level unreadable",
		["Level gap > 700"] = "Level gap > 700",
		["Local character not ready"] = "Local character not ready",
		["Distance > 30000"] = "Distance > 30000",
		["Lock time reached"] = "Lock time reached",
		["Info panel update error"] = "Info panel update error",
		Unknown = "Unknown",
		Bounty = "Bounty",
		Runtime = "Runtime",
		Random = "Random",
		["Server Hop"] = "Server Hop",
		["No server matched the region filter, retrying later"] = "No server matched the region filter, retrying later",
		["Bounty at risk before teleport, aborted: keep ascending"] = "Bounty at risk before teleport, aborted: keep ascending",
		["No server matched player/bounty filters, relaxed\nHop to: %s | %d players | bounty %s"] = "No server matched player/bounty filters, relaxed\nHop to: %s | %d players | bounty %s",
		["Server matched\nRegion: %s | Players: %d | Bounty: %s"] = "Server matched\nRegion: %s | Players: %d | Bounty: %s",
		["Target appeared before teleport, cancelled"] = "Target appeared before teleport, cancelled",
		["Bounty at risk: hop blocked, ascending until it clears"] = "Bounty at risk: hop blocked, ascending until it clears",
		["No target in this server, hopping..."] = "No target in this server, hopping...",
		["Bounty became at risk during hop, aborted: keep ascending"] = "Bounty became at risk during hop, aborted: keep ascending",
		["Risk cleared, continuing hop"] = "Risk cleared, continuing hop",
		["Target %s no longer valid (%s), switching"] = "Target %s no longer valid (%s), switching",
		["Locked %s for %.0f s (limit %d s), switching (that player is skipped for %d s)"] = "Locked %s for %.0f s (limit %d s), switching (that player is skipped for %d s)",
		["Target appeared during hop, aborted and engaging"] = "Target appeared during hop, aborted and engaging",
		["Main loop error (auto recovered)"] = "Main loop error (auto recovered)",
		["Entered a new server, searching for a target"] = "Entered a new server, searching for a target",
		[" Skills"] = " Skills",
		[" Charge"] = " Charge",
		Melee = "Melee",
		Sword = "Sword",
		Fruit = "Fruit",
		Gun = "Gun",
		["Fast Attack"] = "Fast Attack",
		["Fruit M1"] = "Fruit M1",
		Dragonstorm = "Dragonstorm",
		["Void Fruit M1"] = "Void Fruit M1",
		["Combat Assist"] = "Combat Assist",
		["Auto Enable PvP"] = "Auto Enable PvP",
		["Auto Buso"] = "Auto Buso",
		["Auto Ken"] = "Auto Ken",
		["Auto V3"] = "Auto V3",
		["Auto use race V3 ability"] = "Auto use race V3 ability",
		["Max Stay Per Server (s)"] = "Max Stay Per Server (s)",
		["Server stay reached %d min, hopping as soon as the bounty risk clears"] = "Server stay reached %d min, hopping as soon as the bounty risk clears",
		["Auto Soru"] = "Auto Soru",
		["Auto Flee"] = "Auto Flee",
		["Flee HP threshold (%)"] = "Flee HP threshold (%)",
		["Hold Weapon"] = "Hold Weapon",
		["Select Team"] = "Select Team",
		["Enable ESP"] = "Enable ESP",
		["Show Name"] = "Show Name",
		["Show Level"] = "Show Level",
		["Show Health"] = "Show Health",
		["Show Distance"] = "Show Distance",
		["Show PvP State"] = "Show PvP State",
		["Font Size"] = "Font Size",
		["Server Region"] = "Server Region",
		["Hop Player Range"] = "Hop Player Range",
		["Only hop to servers within this player range"] = "Only hop to servers within this player range",
		["Hop Bounty Range"] = "Hop Bounty Range",
		["Only hop to servers above this bounty"] = "Only hop to servers above this bounty",
		["> 3M"] = "> 3M",
		["> 5M"] = "> 5M",
		["> 10M"] = "> 10M",
		["> 15M"] = "> 15M",
		["> 25M"] = "> 25M",
		["> 35M"] = "> 35M",
		["> 50M"] = "> 50M",
		["Manual Hop"] = "Manual Hop",
		["Current Server ID"] = "Current Server ID",
		["Lock Time"] = "Lock Time",
		["Executor does not support writefile"] = "Executor does not support writefile",
		["This executor does not support writefile"] = "This executor does not support writefile",
		["This executor does not support readfile"] = "This executor does not support readfile",
		["Save Config"] = "Save Config",
		["Save Config Failed"] = "Save Config Failed",
		["Serialize failed: "] = "Serialize failed: ",
		[" / fallback failed too: "] = " / fallback failed too: ",
		["\n(settings will not be saved, check executor permissions)"] = "\n(settings will not be saved, check executor permissions)",
		["Failed to hook auto save on some tabs, changes there may not be written:\n"] = "Failed to hook auto save on some tabs, changes there may not be written:\n",
		["[ PVP ON ]"] = "[ PVP ON ]",
		["ï¼"] = "; ",
		["[ PVP OFF ]"] = "[ PVP OFF ]",
		["Saved to "] = "Saved to ",
		["Save failed: "] = "Save failed: ",
		["Load Config"] = "Load Config",
		["Config file not found"] = "Config file not found",
		["Read failed"] = "Read failed",
		["Invalid config format"] = "Invalid config format",
		["Old config detected, skill charge unified to "] = "Old config detected, skill charge unified to ",
		[" s"] = " s",
		["Config loaded and applied"] = "Config loaded and applied",
		["Config Save"] = "Config Save",
		["Auto Save On Change"] = "Auto Save On Change",
		["Auto Load On Start"] = "Auto Load On Start",
		["Delete Config"] = "Delete Config",
		["Export Config to Clipboard"] = "Export Config to Clipboard",
		["Copies getgenv().Config = {...}; paste it before the loader line to import"] = "Copies getgenv().Config = {...}; paste it before the loader line to import",
		["Config file deleted"] = "Config file deleted",
		["No config to delete"] = "No config to delete",
		["Script loaded"] = "Script loaded",
		["WindUI failed to load: put windui.lua in the executor root, or check your network"] = "WindUI failed to load: put windui.lua in the executor root, or check your network",
		["Auto Save"] = "Auto Save",
		["Missing UI widgets: "] = "Missing UI widgets: ",
		["Widget callback error: "] = "Widget callback error: ",
		["DC Server"] = "DC Server",
		["Click to Copy DC Link"] = "Click to Copy DC Link",
		Copied = "Copied",
		["DC link copied"] = "DC link copied",
	}
	M.fn_2318 = function(arg15)
		if M.v46 then
			local v48 = M.tbl3[arg15]
			if not v48 then
				v48 = arg15
			end
			return v48
		end
		return arg15
	end
	if not (getgenv and (getgenv().AutoBountyMainLoaded and getgenv().AutoBountyMainReady)) then
		if getgenv then
			getgenv().AutoBountyMainLoaded = true
		end
		M.v49 = nil
		M.fn_645 = function(arg16, ...)
			local v50, v51 = pcall(arg16, ...)
			if not v50 then
				M.v49 = tostring(v51)
			end
			return v50, v51
		end
		M.v52 = true
		M.v53 = 347082845
		M.v54, M.v55 = (function(arg17)
			local getgenvRef2 = getgenv
			if getgenvRef2 then
				getgenvRef2 = getgenv()
				if getgenvRef2 then
					getgenvRef2 = getgenvRef2.Config
				end
			end
			if type(getgenvRef2) ~= "table" then
				M.v53 = bit32.bxor(arg17, 2776052)
				return 108035980, nil
			end
			M.v53 = bit32.bxor(arg17, 2776052)
			return 108035980, getgenvRef2
		end)(345656232)
		M.v56 = false
		M.tbl4 = {
			AutoBounty = false,
			LockAtReward = false,
			RewardLockTarget = 30000000,
			CustomTweenSpeed = 200,
			BypassTweenSpeed = false,
			SkillOrder = {},
			UseSkillCombo = false,
			ComboPick = "None",
			MeleeSkills = {"Z", "X", "C"},
			SwordSkills = {"Z", "X"},
			FruitSkills = {"X"},
			GunSkills = {"Z", "X"},
			V4Only = {Melee = false, Sword = false, ["Blox Fruit"] = false, Gun = false},
			FPSBoost = false,
			WaterWalk = true,
			Hold = {
				Melee = {Z = 0.1, X = 0.1, C = 0.1, V = 0.1, F = 0.1},
				Sword = {Z = 0.1, X = 0.1, C = 0.1, V = 0.1, F = 0.1},
				["Blox Fruit"] = {Z = 0.1, X = 0.1, C = 0.1, V = 0.1, F = 0.1},
				Gun = {Z = 0.1, X = 0.1, C = 0.1, V = 0.1, F = 0.1},
			},
			FastAttack = false,
			FruitM1 = false,
			Dragonstorm = false,
			VoidFruitM1 = false,
			GravityF = true,
			InfRange = false,
			InfRangeMode = "Both",
			AutoHaki = true,
			AutoKen = true,
			AutoV3 = true,
			AutoV4 = false,
			AutoSoru = false,
			AutoEnablePVP = true,
			AutoFlee = false,
			AutoFleeHP = 30,
			ESP = false,
			ESP_ShowName = true,
			ESP_ShowLevel = true,
			ESP_ShowHealth = true,
			ESP_ShowDistance = true,
			ESP_ShowPVP = true,
			ESP_FontSize = 14,
			LockTime = 90,
			HoldWeapon = "Melee",
			ServerRegion = "Singapore",
			HopPlayerRange = "1-12",
			HopBountyRange = M.fn_2318("> 3M"),
			AutoLoadConfig = true,
			AutoSaveConfig = true,
			WebhookEnabled = false,
			WebhookUrl = "",
			HideWebhookUsername = false,
			SelectTeam = "Pirates",
			MaxStaySeconds = 360,
			ConfigVersion = 2,
		}
		M.tbl5 = {BountyBase = true, AutoBountyBountyBase = true, AutoBountyEarned = true, AutoBountyRunTime = true}
		M.tbl6 = {LockCounts = true, Blacklist = true, FastAttackMode = true, FastAttackMobs = true, FastAttackPlayers = true}
		M.fn_777 = function(arg18)
			local v57 = M.tbl5[arg18]
			if not v57 then
				v57 = M.tbl6[arg18]
			end
			return v57
		end
		M.fn_706 = function(arg19)
			if type(arg19) ~= "table" then
				return false
			end
			for key4, value4 in pairs(arg19) do
				if key4 ~= "AutoSaveConfig" and key4 ~= "AutoLoadConfig" and (key4 ~= "Hold" and key4 ~= "V4Only") and not M.fn_777(key4) then
					M.tbl4[key4] = value4
					continue
				end
			end
			if not (type(arg19.V4Only) ~= "table") then
				for i in pairs(M.tbl4.V4Only) do
					if type(arg19.V4Only[i]) ~= "boolean" then
						continue
					end
					M.tbl4.V4Only[i] = arg19.V4Only[i]
				end
			end
			if not (type(arg19.Hold) ~= "table") then
				for key5, value5 in pairs(arg19.Hold) do
					if type(value5) == "table" and M.tbl4.Hold[key5] then
						for key6, value6 in pairs(value5) do
							if M.tbl4.Hold[key5][key6] ~= nil and tonumber(value6) then
								M.tbl4.Hold[key5][key6] = math.clamp(math.floor(tonumber(value6) * 10 + 0.5) / 10, 0.1, 1)
								continue
							end
						end
						continue
					end
				end
			end
			return true
		end
		M.fn_706(M.v55)
		M.tbl.GravityFEnabled = M.tbl4.GravityF ~= false
		if M.tbl.GravityFEnabled then
			M.tbl4.HoldWeapon = "Blox Fruit"
		end
		M.tbl.RefreshTeamDelay = function()
			local v58, v59 = pcall(function()
				local team = M.localPlayer.Team
				if team then
					team = M.localPlayer.Team.Name
				end
				return team
			end)
			if v58 and v59 then
				M.tbl.GravityFTeamReadyAt = tick() + math.random(300, 500) / 100
			else
				M.tbl.GravityFTeamReadyAt = 0
			end
			return
		end
		M.tbl.GravityFTeamReadyAt = 0
		pcall(function()
			M.localPlayer:GetPropertyChangedSignal("Team"):Connect(M.tbl.RefreshTeamDelay)
			return
		end)
		M.v60 = false
		M.fn_1002 = function(arg20)
			if M.v60 and arg20 and arg20 ~= "" then
				local team2 = M.localPlayer.Team
				if not (team2 and team2.Name == arg20) then
					pcall(function()
						M.CommF_:InvokeServer("SetTeam", arg20)
						return
					end)
					pcall(function()
						M.CommF_:InvokeServer("SetTeam2", arg20)
						return
					end)
				end
			end
			return
		end
		task.spawn(function()
			local v61 = tick() + 30
			while not (M.v60 or not (tick() < v61)) do
				task.wait(0.05)
			end
			M.v60 = true
			local v62 = tick() + 20
			local v63 = 0
			while tick() < v62 do
				local team3 = M.localPlayer.Team
				if team3 and team3.Name == M.tbl4.SelectTeam then
					break
				end
				if v63 <= tick() then
					M.fn_645(M.fn_1002, M.tbl4.SelectTeam)
					v63 = tick() + 1.5
				end
				task.wait(0.2)
			end
			return
		end)
		M.v64 = nil
		M.v65 = nil
		M.v66 = nil
		M.v67 = false
		M.v68 = nil
		M.v69 = nil
		M.v70 = nil
		M.newResult = Random.new()
		M.v71 = 0
		M.v72 = nil
		M.tbl7 = {}
		M.nextNumberResult = M.newResult:NextNumber(0, 6.283185307179586)
		M.v73 = 0
		M.v74 = false
		M.v75 = 0
		M.v76 = 0
		M.v77 = 0
		M.v78 = 0
		M.tbl8 = {
			Combat = {},
			Enter = tick(),
			Armed = false,
			Limit = function(arg21)
				local tonumberResult = tonumber(M.tbl4.MaxStaySeconds)
				if tonumberResult then
					if not (tonumberResult < 60) then
						return tonumberResult
					end
					return 60
				else
					tonumberResult = 360
				end
				return tonumberResult
			end,
			Elapsed = function(arg22)
				return tick() - arg22.Enter
			end,
			Reached = function(arg23)
				if M.v56 then
					return arg23:Elapsed() >= arg23:Limit()
				end
				return false
			end,
		}
		M.tbl9 = {
			Enabled = false,
			Saved = setmetatable({}, {__mode = "k"}),
			Queue = {},
			Head = 1,
			Tail = 0,
			Seen = setmetatable({}, {__mode = "k"}),
			Lighting = game:GetService("Lighting"),
			FlagName = "RemoteEventSingleInvocationSizeLimit",
		}
		M.tbl8.Performance = M.tbl9
		M.tbl9.Write = function(arg24, arg25, arg26, arg27)
			pcall(function()
				local v79 = arg25[arg26]
				if v79 ~= arg27 then
					local tbl10 = arg24.Saved[arg25]
					if not tbl10 then
						tbl10 = {}
						arg24.Saved[arg25] = tbl10
					end
					if not tbl10[arg26] then
						tbl10[arg26] = {Original = v79}
					end
					tbl10[arg26].Applied = arg27
					arg25[arg26] = arg27
				end
				return
			end)
			return
		end
		M.tbl9.Protected = function(arg28, arg29)
			local Characters = M.Workspace:FindFirstChild("Characters")
			while true do
				if arg29 and arg29 ~= M.Workspace and arg29 ~= arg28.Lighting then
					if arg29 ~= M.Workspace.CurrentCamera and arg29 ~= Characters and not (arg29:IsA("Tool") or arg29:IsA("GuiBase2d")) and not (arg29:IsA("Model") and arg29:FindFirstChildOfClass("Humanoid")) then
						arg29 = arg29.Parent
						continue
					end
					return true
				end
				break
			end
			return false
		end
		M.tbl9.Apply = function(arg30, arg31)
			if arg31:IsA("ParticleEmitter") or arg31:IsA("Trail") or (arg31:IsA("Beam") or arg31:IsA("Fire")) or (arg31:IsA("Smoke") or arg31:IsA("Sparkles")) then
				if not (arg31.Parent and arg31.Parent.Name == "ElectricFire") then
					arg30:Write(arg31, "Enabled", false)
				end
			elseif arg31:IsA("PostEffect") then
				arg30:Write(arg31, "Enabled", false)
			elseif arg31:IsA("BasePart") then
				arg30:Write(arg31, "CastShadow", false)
				local Map = M.Workspace:FindFirstChild("Map")
				if Map and arg31:IsDescendantOf(Map) then
					arg30:Write(arg31, "Material", Enum.Material.SmoothPlastic)
					arg30:Write(arg31, "Reflectance", 0)
				end
			elseif arg31:IsA("Decal") or arg31:IsA("Texture") then
				local Map2 = M.Workspace:FindFirstChild("Map")
				if Map2 and arg31:IsDescendantOf(Map2) then
					arg30:Write(arg31, "Transparency", 1)
				end
			end
			return
		end
		M.tbl9.Push = function(arg32, arg33, arg34)
			arg32.Tail = arg32.Tail + 1
			arg32.Queue[arg32.Tail] = {Object = arg33, Walk = arg34}
			return
		end
		M.tbl9.Drain = function(arg35)
			local clockResult = os.clock()
			local v80 = 0
			local tail
			while true do
				local head = arg35.Head
				tail = arg35.Tail
				if not (head <= tail) or not (v80 < 100) or not (os.clock() - clockResult < 0.003) then
					break
				end
				local queue = arg35.Queue
				tail = arg35.Head
				tail = queue[tail]
				arg35.Queue[arg35.Head] = nil
				arg35.Head = arg35.Head + 1
				v80 = v80 + 1
				local object = tail.Object
				if arg35.Enabled then
					if object.Parent and not arg35.Seen[object] and not arg35:Protected(object) then
						arg35.Seen[object] = true
						pcall(arg35.Apply, arg35, object)
						if tail.Walk then
							local ipairsRef = ipairs
							tail = object
							local v81 = table.pack(object.GetChildren(tail))
							tail = ipairsRef
							local v82, v83
							tail, v82, v83 = tail(table.unpack(v81, 1, v81.n))
							for it, value7 in tail, v82, v83 do
								tail = it
								arg35:Push(value7, true)
							end
							continue
						end
						continue
					end
					continue
				end
				tail = arg35.Saved[object]
				if tail then
					for key7, value8 in pairs(tail) do
						local pcallRef2 = pcall
						tail = 528451715
						local function fn_1033()
							local v84 = object[key7]
							if not (tail + 463757890 ~= 158947185) then
								tail = bit32.bxor(tail, 1987124709)
							end
							if not (v84 ~= value8.Applied) then
								object[key7] = value8.Original
							end
							return
						end
						tail = 432301204
						pcallRef2(fn_1033)
					end
					arg35.Saved[object] = nil
					continue
				end
			end
			local head2 = arg35.Head
			tail = not v80
			tail = true
			tail = arg35.Tail
			if tail < head2 then
				arg35.Queue = {}
				arg35.Head = 1
				arg35.Tail = 0
				if not arg35.Enabled then
					tail = 481529651
					tail = true
					if arg35.Worker then
						local worker = arg35.Worker
						tail = worker
						worker.Disconnect(tail)
						arg35.Worker = nil
					end
				end
			end
			return
		end
		M.tbl9.SetEnabled = function(arg36, arg37)
			local flag7 = arg37 == true
			if arg36.Enabled ~= flag7 then
				arg36.Enabled = flag7
				if arg36.WorldAdded then
					arg36.WorldAdded:Disconnect()
					arg36.WorldAdded = nil
				end
				if arg36.LightAdded then
					arg36.LightAdded:Disconnect()
					arg36.LightAdded = nil
				end
				arg36.Queue = {}
				arg36.Head = 1
				arg36.Tail = 0
				arg36.Seen = setmetatable({}, {__mode = "k"})
				if flag7 then
					if not (arg36.FlagApplied or type(setfflag) ~= "function") then
						if not (type(getfflag) ~= "function") then
							local v85, v86 = pcall(getfflag, arg36.FlagName)
							if v85 and v86 ~= nil then
								arg36.FlagOriginal = tostring(v86)
							end
						end
						arg36.FlagApplied = pcall(setfflag, arg36.FlagName, "1500")
					end
					arg36:Write(arg36.Lighting, "GlobalShadows", false)
					local Terrain = M.Workspace:FindFirstChildOfClass("Terrain")
					if Terrain then
						arg36:Write(Terrain, "WaterWaveSize", 0)
						arg36:Write(Terrain, "WaterWaveSpeed", 0)
						arg36:Write(Terrain, "WaterReflectance", 0)
					end
					local pcallRef3 = pcall
					local v87 = 479634863
					local function fn_1920()
						arg36:Write(settings().Rendering, "QualityLevel", Enum.QualityLevel.Level01)
						if not (v87 + 201267964 ~= 471039119) then
							v87 = bit32.bxor(v87, 3415438079)
						end
						return
					end
					v87 = 117956860
					pcallRef3(fn_1920)
					arg36:Push(M.Workspace, true)
					arg36:Push(arg36.Lighting, true)
					local descendantAdded = M.Workspace.DescendantAdded
					local connect = descendantAdded.Connect
					local v88 = 73612880
					local function fn_838(arg38)
						arg36:Push(arg38, false)
						if not (v88 + 259622510 ~= 262526921) then
							v88 = bit32.bxor(v88, 1785064195)
						end
						return
					end
					v88 = 340116056
					arg36.WorldAdded = connect(descendantAdded, fn_838)
					local descendantAdded2 = arg36.Lighting.DescendantAdded
					local connect2 = descendantAdded2.Connect
					local v89 = 131835875
					local function fn_2357(arg39)
						arg36:Push(arg39, false)
						if v89 ~= 157732787 then
							v89 = bit32.bxor(v89, 4175299383)
						end
						return
					end
					v89 = 157732787
					arg36.LightAdded = connect2(descendantAdded2, fn_2357)
				else
					for i2 in pairs(arg36.Saved) do
						arg36:Push(i2, false)
					end
					if arg36.FlagApplied then
						if arg36.FlagOriginal and type(setfflag) == "function" then
							if pcall(setfflag, arg36.FlagName, arg36.FlagOriginal) then
								arg36.FlagApplied = false
							end
						else
							warn("[FPS Boost] " .. M.fn_2318("Restoring visuals; the original flag is unavailable, rejoin to reset it"))
						end
					end
				end
				if not arg36.Worker then
					local heartbeat = M.RunService.Heartbeat
					local connect3 = heartbeat.Connect
					local v90 = 311336244
					local function fn_1343()
						local drain = arg36.Drain
						if not (v90 + 490871380 ~= 458196108) then
							v90 = bit32.bxor(v90, 584680231)
						end
						M.fn_645(drain, arg36)
						return
					end
					v90 = 533278394
					arg36.Worker = connect3(heartbeat, fn_1343)
				end
			end
			return
		end
		M.v91 = 0
		M.tickResult = tick()
		if M.localPlayer.Team then
			M.v92 = 3
		else
			M.v92 = 5
		end
		M.v93 = M.tickResult + M.v92
		pcall(function()
			M.localPlayer:GetPropertyChangedSignal("Team"):Connect(function()
				M.v93 = tick() + 3
				return
			end)
			return
		end)
		M.v94 = nil
		M.tbl11 = {
			Pos = nil,
			Part = nil,
			Position = nil,
			MouseHookInstalled = false,
			GameHookReady = false,
			MouseMod = nil,
			MouseStore = nil,
			MouseMT = nil,
			MouseGame = nil,
		}
		pcall(function()
			for key8, value9 in pairs(getconnections(M.localPlayer.Idled)) do
				value9:Disable()
			end
			return
		end)
		M.localPlayer.Idled:Connect(function()
			M.VirtualUser:CaptureController()
			M.VirtualUser:ClickButton2(Vector2.new())
			return
		end)
		M.fn_1731 = function(arg40)
			if not arg40 then
				arg40 = M.localPlayer
			end
			local character9 = arg40.Character
			if character9 then
				character9 = character9:FindFirstChild("HumanoidRootPart")
			end
			return character9
		end
		M.fn_1516 = function(arg41)
			if not arg41 then
				arg41 = M.localPlayer
			end
			local character10 = arg41.Character
			if character10 then
				character10 = character10:FindFirstChildOfClass("Humanoid")
			end
			return character10
		end
		M.tbl8.UpdateEngagement = function(arg42, arg43)
			local character11
			if arg43 then
				character11 = arg43.Character
			else
				character11 = arg43
			end
			local character12 = M.localPlayer.Character
			local Humanoid7
			if character11 then
				Humanoid7 = character11:FindFirstChildOfClass("Humanoid")
			else
				Humanoid7 = character11
			end
			local Humanoid8
			if character12 then
				Humanoid8 = character12:FindFirstChildOfClass("Humanoid")
			else
				Humanoid8 = character12
			end
			local v95 = M.fn_1731(arg43)
			local v96 = M.fn_1731(M.localPlayer)
			local combat = arg42.Combat
			if combat.Player ~= arg43 or combat.Character ~= character11 or combat.OwnCharacter ~= character12 then
				combat = {Player = arg43, Character = character11, OwnCharacter = character12}
				arg42.Combat = combat
			end
			if Humanoid7 and Humanoid8 and (not (Humanoid7.Health <= 0) and not (Humanoid8.Health <= 0)) then
				local PlayerGui2 = M.localPlayer:FindFirstChild("PlayerGui")
				if PlayerGui2 then
					PlayerGui2 = PlayerGui2:FindFirstChild("Main")
					if PlayerGui2 then
						PlayerGui2 = PlayerGui2:FindFirstChild("BottomHUDList")
						if PlayerGui2 then
							PlayerGui2 = PlayerGui2:FindFirstChild("InCombat")
						end
					end
				end
				if character12:GetAttribute("InCombat") ~= true and not (PlayerGui2 and PlayerGui2.Visible == true) then
					combat.Engaged = false
				elseif v95 and v96 and (v95.Position - v96.Position).Magnitude <= 150 then
					if character11:GetAttribute("InCombat") ~= true then
						local health = combat.Health
						if health then
							health = Humanoid7.Health < combat.Health
						end
						if health or combat.OwnHealth and Humanoid8.Health < combat.OwnHealth then
							combat.Engaged = true
						end
					else
						combat.Engaged = true
					end
				end
				local health2 = Humanoid8.Health
				combat.Health = Humanoid7.Health
				combat.OwnHealth = health2
			else
				combat.Engaged = false
			end
			return
		end
		M.fn_926 = function(arg44)
			local v97 = M.fn_1516(M.localPlayer)
			if not (not v97 or v97.Sit or not arg44) then
				local character13 = M.localPlayer.Character
				if character13 then
					local flag8
					if arg44.Parent ~= character13 then
						pcall(function()
							v97:EquipTool(arg44)
							return
						end)
						local v98 = tick() + 0.4
						while true do
							task.wait(0.03)
							local character14 = M.localPlayer.Character
							if character14 then
								if arg44.Parent ~= character14 and not (v98 <= tick()) then
									continue
								end
								flag8 = arg44.Parent == M.localPlayer.Character
								if flag8 then
									flag8 = M.localPlayer.Character:FindFirstChildOfClass("Tool") == arg44
									return flag8
								end
								return flag8
							end
							break
						end
						return false
					end
					flag8 = arg44.Parent == M.localPlayer.Character
					if flag8 then
						flag8 = M.localPlayer.Character:FindFirstChildOfClass("Tool") == arg44
					end
					return flag8
				end
			end
			return false
		end
		M.fn_1251 = function(arg45)
			local function fn_2203(arg46, arg47)
				if arg47 then
					for key9, value10 in ipairs(arg47:GetChildren()) do
						if value10:IsA("Tool") and value10.ToolTip == arg45 then
							return 354799570, value10
						end
					end
					return 354799570, nil
				end
				return bit32.bxor(arg46, 324459768), nil
			end
			local v99, v100 = fn_2203(108204842, M.localPlayer.Character)
			if not v100 then
				local v101
				v101, v100 = fn_2203(bit32.bxor(v99, 324459768), M.localPlayer:FindFirstChild("Backpack"))
			end
			return v100
		end
		M.fn_1596 = function(arg48, arg49)
			M.v91 = math.max(M.v91, tick() + arg49)
			return
		end
		M.fn_1697 = function()
			return tick() < M.v91
		end
		M.tbl12 = {
			World1 = {{pos = Vector3.new(-3000, 250, 2057), radius = 700}, {pos = Vector3.new(1101, 16, 1446), radius = 400}},
			World2 = {
				{pos = Vector3.new(-12, 29, 2840), radius = 200},
				{pos = Vector3.new(-376, 149, 307), radius = 150},
				{pos = Vector3.new(-6437, 306, -4730), radius = 150},
			},
			World3 = {
				{pos = Vector3.new(-338, 21, 5539), radius = 200},
				{pos = Vector3.new(-12550, 337, -7506), radius = 400},
				{pos = Vector3.new(-5046, 315, -2993), radius = 300},
				{pos = Vector3.new(-16228, 9, 443), radius = 300},
				{pos = Vector3.new(28695, 14959, -81), radius = 10000},
				{pos = Vector3.new(9637, -1989, 9618), radius = 10000},
			},
		}
		M.fn_239 = function()
			local world3
			if game.PlaceId ~= 2753915549 and game.PlaceId ~= 85211729168715 then
				if game.PlaceId ~= 4442272183 and game.PlaceId ~= 79091703265657 then
					if game.PlaceId ~= 7449423635 and game.PlaceId ~= 100117331123089 then
						return nil
					end
					world3 = M.tbl12.World3
					return world3
				end
				world3 = M.tbl12.World2
			else
				world3 = M.tbl12.World1
			end
			return world3
		end
		M.fn_376 = function(arg50)
			if arg50 and arg50.Character then
				local character15 = arg50.Character
				if not character15:FindFirstChild("TempSafeZone") then
					local HumanoidRootPart5 = character15:FindFirstChild("HumanoidRootPart")
					if HumanoidRootPart5 then
						local _WorldOrigin = M.Workspace:FindFirstChild("_WorldOrigin")
						local v102, position, key10, value11
						if _WorldOrigin then
							local SafeZones = _WorldOrigin:FindFirstChild("SafeZones")
							if SafeZones then
								local position2 = HumanoidRootPart5.Position
								for key11, value12 in ipairs(SafeZones:GetChildren()) do
									if value12:IsA("BasePart") then
										local SpecialMesh = value12:FindFirstChildOfClass("SpecialMesh")
										local scale
										if SpecialMesh then
											scale = SpecialMesh.Scale
										else
											scale = value12.Size
										end
										if not ((value12.Position - position2).Magnitude <= scale.X * 0.5) then
											continue
										end
										return true
									end
								end
								v102 = M.fn_239()
								if v102 then
									position = HumanoidRootPart5.Position
									for it2, it3 in ipairs(v102) do
										key10 = it2
										value11 = it3
										if not ((position - value11.pos).Magnitude <= value11.radius) then
											continue
										end
										return true
									end
									return false
								end
								return false
							end
						end
						v102 = M.fn_239()
						if v102 then
							position = HumanoidRootPart5.Position
							for it4, it5 in ipairs(v102) do
								key10 = it4
								value11 = it5
								if not ((position - value11.pos).Magnitude <= value11.radius) then
									continue
								end
								return true
							end
							return false
						end
						return false
					end
					return false
				end
				return true
			end
			return false
		end
		M.fn_1053 = function(arg51)
			if arg51 and arg51:GetAttribute("PvpDisabled") ~= true then
				return false
			end
			return true
		end
		M.fn_1752 = function(arg52)
			if arg52 then
				local PvpSessionComponent = arg52:FindFirstChild("PvpSessionComponent", true)
				if not PvpSessionComponent then
					PvpSessionComponent = arg52.Character
					if PvpSessionComponent then
						PvpSessionComponent = arg52.Character:FindFirstChild("PvpSessionComponent", true)
					end
				end
				if PvpSessionComponent then
					local pvpArenaPointer = PvpSessionComponent:FindFirstChild("pvpArenaPointer")
					local flag9 = pvpArenaPointer ~= nil
					if flag9 then
						flag9 = pvpArenaPointer.Value ~= nil
					end
					return flag9
				end
			end
			return false
		end
		M.fn_1807 = function(arg53)
			if arg53 then
				return arg53:GetAttribute("PvpDisabled") ~= true
			end
			return false
		end
		M.fn_1818 = function(arg54)
			if arg54 then
				local Level
				if arg54:FindFirstChild("Data") then
					Level = arg54.Data:FindFirstChild("Level")
					if not Level then
						Level = arg54:FindFirstChild("leaderstats")
						if Level then
							Level = arg54.leaderstats:FindFirstChild("Level")
						end
					end
				else
					Level = arg54:FindFirstChild("leaderstats")
					if Level then
						Level = arg54.leaderstats:FindFirstChild("Level")
					end
				end
				local tonumberResult2
				if Level then
					tonumberResult2 = tonumber(Level.Value)
					if not tonumberResult2 then
						tonumberResult2 = nil
					end
				else
					tonumberResult2 = nil
				end
				return tonumberResult2
			end
			return nil
		end
		M.fn_1510 = function(arg55)
			local typeofResult = typeof(arg55)
			if typeofResult ~= "boolean" then
				local flag10
				if typeofResult ~= "number" then
					if typeofResult ~= "string" then
						return false
					end
					local lowerResult2 = string.lower(arg55)
					flag10 = lowerResult2 ~= ""
					if flag10 then
						flag10 = lowerResult2 ~= "false"
						if flag10 then
							flag10 = lowerResult2 ~= "none"
							if flag10 then
								flag10 = lowerResult2 ~= "0"
							end
						end
					end
				else
					flag10 = arg55 == 1
				end
				return flag10
			end
			return arg55
		end
		M.fn_1643 = function(arg56)
			if arg56 then
				for key12, value13 in pairs(arg56:GetAttributes()) do
					if string.find(string.lower(tostring(key12)), "raid", 1, true) and M.fn_1510(value13) then
						return tostring(key12)
					end
				end
				for key13, value14 in ipairs(arg56:GetChildren()) do
					if value14:IsA("ValueBase") and (string.find(string.lower(value14.Name), "raid", 1, true) and M.fn_1510(value14.Value)) then
						return value14.Name
					end
				end
				return nil
			end
			return nil
		end
		M.fn_769 = function(arg57)
			if arg57 then
				local character16 = arg57.Character
				local Humanoid9, HumanoidRootPart6
				if character16 then
					Humanoid9 = character16:FindFirstChildOfClass("Humanoid")
					HumanoidRootPart6 = character16:FindFirstChild("HumanoidRootPart")
				else
					Humanoid9 = character16
					HumanoidRootPart6 = character16
				end
				local v103 = M.fn_1643(arg57)
				if not v103 then
					v103 = M.fn_1643(character16)
					if not v103 then
						v103 = M.fn_1643(Humanoid9)
						if not v103 then
							v103 = M.fn_1643(HumanoidRootPart6)
						end
					end
				end
				return v103
			end
			return nil
		end
		M.fn_1546 = function(arg58)
			return M.fn_769(arg58) ~= nil
		end
		M.fn_1572 = function(arg59)
			if arg59 and arg59 ~= M.localPlayer then
				local character17 = arg59.Character
				if character17 then
					local HumanoidRootPart7 = character17:FindFirstChild("HumanoidRootPart")
					local Humanoid10 = character17:FindFirstChildOfClass("Humanoid")
					if HumanoidRootPart7 and Humanoid10 then
						if not (Humanoid10.Health <= 0) then
							if not (HumanoidRootPart7.Position.Y < -100) then
								if M.fn_1546(arg59) then
									return false, "in_raid"
								end
								if M.fn_1752(arg59) then
									return false, "friendly_pvp"
								end
								if M.fn_376(arg59) and (arg59 ~= M.v64 or not (M.tbl8.Combat.Engaged and M.tbl8.Combat.Player == arg59) or (M.tbl8.Combat.Character ~= character17 or M.tbl8.Combat.OwnCharacter ~= M.localPlayer.Character)) then
									return false, "safe_zone"
								end
								if M.fn_1053(arg59) then
									return false, "pvp_disabled"
								end
								local team4 = M.localPlayer.Team
								local team5 = arg59.Team
								if team4 and team5 and not (team4.Name ~= "Marines" or team5.Name ~= "Marines") then
									return false, "same_team"
								end
								local v104 = M.fn_1818(M.localPlayer)
								local v105 = M.fn_1818(arg59)
								if v104 and v105 and 700 < math.abs(v104 - v105) then
									return false, "level_gap"
								end
								local v106 = M.fn_1731(M.localPlayer)
								if v106 then
									if M.tbl.GravityFEnabled or M.tbl4.InfRange or not (30000 < (HumanoidRootPart7.Position - v106.Position).Magnitude) then
										return true, nil
									end
									return false, "too_far"
								end
								return false, "no_local_hrp"
							end
							return false, "too_low"
						end
						return false, "dead"
					end
					return false, "missing_parts"
				end
				return false, "no_character"
			end
			return false, "self"
		end
		M.tbl13 = {Counts = {}, Blacklist = {}}
		M.fn_352 = function(arg60)
			if arg60 then
				local userId = arg60.UserId
				if userId and userId ~= 0 then
					return tostring(userId)
				end
			end
			if arg60 then
				local name = arg60.Name
				if name then
					return name
				end
			end
			return "?"
		end
		M.tbl13.GetCount = function(arg61)
			local tonumberResult3 = tonumber(M.tbl13.Counts[M.fn_352(arg61)])
			if tonumberResult3 then
				return tonumberResult3
			end
			return 0
		end
		M.tbl13.IsBlacklisted = function(arg62)
			return M.tbl13.Blacklist[M.fn_352(arg62)] ~= nil
		end
		M.tbl13.RegisterLock = function(arg63)
			if arg63 then
				local v107 = M.fn_352(arg63)
				local v108 = M.tbl13.GetCount(arg63) + 1
				M.tbl13.Counts[v107] = v108
				if 3 <= v108 then
					M.tbl13.Blacklist[v107] = arg63.Name
				end
			end
			return
		end
		M.tbl13.IsLockedOut = function(arg64)
			if M.tbl13.IsBlacklisted(arg64) then
				return true
			end
			return M.tbl13.GetCount(arg64) >= 3
		end
		M.fn_2140 = function()
			local v109 = M.fn_1731(M.localPlayer)
			if v109 then
				local tickResult2 = tick()
				local v110, v111, v112 = ipairs(M.Players:GetPlayers())
				local v113 = math.huge
				local v114 = nil
				for key14, value15 in v110, v111, v112 do
					if M.tbl7[value15] and M.tbl7[value15] <= tickResult2 then
						M.tbl7[value15] = nil
					end
					if M.tbl7[value15] or M.tbl13.IsLockedOut(value15) or not select(1, M.fn_1572(value15)) then
						continue
					end
					local magnitude = (value15.Character:FindFirstChild("HumanoidRootPart").Position - v109.Position).Magnitude
					if not (magnitude < v113) then
						continue
					end
					v113 = magnitude
					v114 = value15
				end
				return v114, v113
			end
			return nil, math.huge
		end
		M.fn_959 = function()
			local v115 = M.v65
			if v115 and v115.Parent then
				M.tbl11.Part = v115
				M.tbl11.Pos = v115.CFrame
				M.tbl11.Position = v115.Position
			else
				M.tbl11.Part = nil
				M.tbl11.Pos = nil
				M.tbl11.Position = nil
			end
			return
		end
		M.fn_333 = function()
			if M.tbl11.MouseHookInstalled then
				return true
			end
			if not (type(getrawmetatable) ~= "function" or type(setreadonly) ~= "function") then
				local Mouse = M.ReplicatedStorage:FindFirstChild("Mouse")
				if Mouse then
					local v116, v117 = pcall(require, Mouse)
					if v116 and type(v117) == "table" then
						return pcall(function()
							local tbl14 = {Hit = rawget(v117, "Hit"), Target = rawget(v117, "Target")}
							local getrawmetatableResult = getrawmetatable(v117)
							if not getrawmetatableResult then
								getrawmetatableResult = {}
							end
							setreadonly(getrawmetatableResult, false)
							rawset(v117, "Hit", nil)
							rawset(v117, "Target", nil)
							getrawmetatableResult.__index = function(arg65, arg66)
								local rawgetResult, part
								if M.tbl11.Position then
									if arg66 ~= "Hit" then
										if arg66 ~= "Target" or not M.tbl11.Part then
											rawgetResult = rawget(arg65, arg66)
											if rawgetResult ~= nil then
												return rawgetResult
											end
											part = tbl14[arg66]
											return part
										end
										part = M.tbl11.Part
										return part
									end
									part = M.tbl11.Pos
									if not part then
										part = CFrame.new(M.tbl11.Position)
									end
								else
									rawgetResult = rawget(arg65, arg66)
									if rawgetResult ~= nil then
										return rawgetResult
									end
									part = tbl14[arg66]
								end
								return part
							end
							getrawmetatableResult.__newindex = function(arg67, arg68, arg69)
								if arg68 ~= "Hit" then
									if arg68 ~= "Target" then
										rawset(arg67, arg68, arg69)
									else
										tbl14.Target = arg69
									end
								else
									tbl14.Hit = arg69
								end
								return
							end
							setreadonly(getrawmetatableResult, true)
							M.tbl11.MouseMod = v117
							M.tbl11.MouseStore = tbl14
							M.tbl11.MouseMT = getrawmetatableResult
							M.tbl11.MouseHookInstalled = true
							return
						end)
					end
					return false
				end
			end
			return false
		end
		M.fn_1484 = function()
			if M.tbl11.GameHookReady then
				return true
			end
			if not (type(getrawmetatable) ~= "function" or type(newcclosure) ~= "function") then
				local getMouseResult = M.localPlayer:GetMouse()
				if not getMouseResult then
					return false
				end
				local getrawmetatableResult2 = getrawmetatable(game)
				if not getrawmetatableResult2 then
					return false
				end
				return pcall(function()
					setreadonly(getrawmetatableResult2, false)
					local __index = getrawmetatableResult2.__index
					getrawmetatableResult2.__index = newcclosure(function(arg70, arg71)
						local position3 = M.tbl11.Position
						if position3 and arg70 == getMouseResult and not checkcaller() then
							local currentCamera = M.Workspace.CurrentCamera
							local position4
							if currentCamera then
								position4 = currentCamera.CFrame.Position
								if not position4 then
									position4 = nil
								end
							else
								position4 = nil
							end
							local part2
							if arg71 ~= "Hit" then
								if arg71 ~= "Target" then
									if position4 then
										local v118 = position3 - position4
										if arg71 ~= "UnitRay" then
											if arg71 ~= "Origin" then
												if arg71 ~= "Direction" then
													if type(__index) ~= "function" then
														if type(__index) ~= "table" then
															return nil
														end
														return __index[arg71]
													end
													return __index(arg70, arg71)
												end
												return v118.Unit
											end
											return CFrame.new(position4)
										end
										return Ray.new(position4, v118.Unit)
									end
									if type(__index) ~= "function" then
										if type(__index) ~= "table" then
											return nil
										end
										return __index[arg71]
									end
									return __index(arg70, arg71)
								end
								part2 = M.tbl11.Part
							else
								part2 = M.tbl11.Pos
								if not part2 then
									part2 = CFrame.new(position3)
								end
							end
							return part2
						end
						if type(__index) ~= "function" then
							if type(__index) ~= "table" then
								return nil
							end
							return __index[arg71]
						end
						return __index(arg70, arg71)
					end)
					setreadonly(getrawmetatableResult2, true)
					M.tbl11.MouseGame = getMouseResult
					M.tbl11.GameHookReady = true
					return
				end)
			end
			return false
		end
		M.fn_907 = function()
			M.fn_645(M.fn_1484)
			if not M.fn_645(M.fn_333) then
				task.spawn(function()
					local v119 = tick() + 10
					while not (not (tick() < v119) or M.fn_333()) do
						task.wait(0.5)
					end
					return
				end)
			end
			return
		end
		M.RunService.RenderStepped:Connect(M.fn_959)
		M.tbl15 = {SnapDist = 85, PredictLead = 0.162, SampleInterval = 0.08, MaxSampleJump = 300}
		M.customTweenSpeed = M.tbl4.CustomTweenSpeed
		if M.customTweenSpeed then
			M.tbl15.TweenSpeed = M.customTweenSpeed
		else
			M.tbl15.TweenSpeed = 200
		end
		M.tbl15.OffsetRadius = 10
		M.tbl15.OffsetRefresh = 0.7
		M.tbl15.TweenRefreshDist = 4
		M.tbl15.Tween = game:GetService("TweenService")
		M.fn_231 = function()
			if M.v69 then
				M.v69:Cancel()
				M.v69 = nil
			end
			return
		end
		M.tbl16 = {Conn = nil, DescConn = nil, Char = nil, Parts = nil, Saved = nil}
		M.fn_803 = function(arg72, arg73)
			if arg72:IsA("BasePart") and arg72.CanCollide then
				arg73[arg72] = true
				arg72.CanCollide = false
			end
			return
		end
		M.fn_712 = function(arg74)
			if arg74 then
				for i3 in pairs(arg74) do
					pcall(function()
						if i3.Parent then
							i3.CanCollide = true
						end
						return
					end)
				end
			end
			return
		end
		M.fn_1648 = function(arg75)
			M.fn_712(M.tbl16.Saved)
			M.tbl16.Saved = {}
			M.tbl16.Char = arg75
			M.tbl16.Parts = {}
			if M.tbl16.DescConn then
				M.tbl16.DescConn:Disconnect()
				M.tbl16.DescConn = nil
			end
			for key15, value16 in ipairs(arg75:GetDescendants()) do
				if value16:IsA("BasePart") then
					M.tbl16.Parts[#M.tbl16.Parts + 1] = value16
					M.fn_803(value16, M.tbl16.Saved)
					continue
				end
			end
			M.tbl16.DescConn = arg75.DescendantAdded:Connect(function(arg76)
				if arg76:IsA("BasePart") then
					M.tbl16.Parts[#M.tbl16.Parts + 1] = arg76
					M.fn_803(arg76, M.tbl16.Saved)
				end
				return
			end)
			return
		end
		M.fn_1435 = function()
			if not M.tbl16.Conn then
				M.tbl16.Saved = {}
				local character18 = M.localPlayer.Character
				if character18 then
					M.fn_1648(character18)
				end
				M.tbl16.Conn = M.RunService.Stepped:Connect(function()
					local character19 = M.localPlayer.Character
					if character19 then
						if character19 ~= M.tbl16.Char then
							M.fn_1648(character19)
						else
							local parts = M.tbl16.Parts
							if parts then
								for i4 = #parts, 1, -1 do
									local v120 = parts[i4]
									if v120.Parent then
										if v120.CanCollide then
											v120.CanCollide = false
											continue
										end
										continue
									end
									table.remove(parts, i4)
								end
							end
						end
					end
					return
				end)
			end
			return
		end
		M.fn_525 = function()
			if M.tbl16.Conn then
				M.tbl16.Conn:Disconnect()
				M.tbl16.Conn = nil
			end
			if M.tbl16.DescConn then
				M.tbl16.DescConn:Disconnect()
				M.tbl16.DescConn = nil
			end
			M.fn_712(M.tbl16.Saved)
			M.tbl16.Char = nil
			M.tbl16.Parts = nil
			M.tbl16.Saved = nil
			return
		end
		M.fn_825 = function()
			local character20 = M.localPlayer.Character
			if character20 then
				for key16, value17 in ipairs(character20:GetDescendants()) do
					if value17:IsA("BasePart") and not (value17.Name ~= "HumanoidRootPart" and not value17.Name:find("LowerTorso") and not value17.Name:find("UpperTorso")) then
						value17.CanCollide = true
						continue
					end
				end
			end
			return
		end
		M.v121 = nil
		M.tbl15.IsV4 = function(arg77)
			local character21 = M.localPlayer.Character
			if character21 then
				character21 = character21:FindFirstChild("RaceTransformed")
			end
			local flag11 = character21 ~= nil
			if flag11 then
				flag11 = character21.Value == true
			end
			return flag11
		end
		M.tbl15.Speed = function(arg78)
			if M.tbl4.BypassTweenSpeed then
				return 360
			end
			local clamp = math.clamp
			local tonumberResult4 = tonumber(M.tbl4.CustomTweenSpeed)
			if not tonumberResult4 then
				tonumberResult4 = arg78.TweenSpeed
			end
			return clamp(tonumberResult4, 50, 220)
		end
		M.tbl15.SnapRange = function(arg79)
			if arg79:IsV4() then
				return 100
			end
			return arg79.SnapDist
		end
		M.tbl15.ApplyWaterWalk = function(arg80, arg81)
			local Map3 = M.Workspace:FindFirstChild("Map")
			local WaterBase_Plane
			if Map3 then
				WaterBase_Plane = Map3:FindFirstChild("WaterBase-Plane")
				if WaterBase_Plane then
					if not WaterBase_Plane:IsA("BasePart") then
						WaterBase_Plane = nil
					end
				else
					WaterBase_Plane = nil
				end
			else
				WaterBase_Plane = nil
			end
			local size
			if arg80.WalkPlane then
				if arg80.WalkPlane ~= WaterBase_Plane or not arg81 then
					local pcallRef4 = pcall
					local v122 = 350345455
					local function fn_1699()
						local size2 = arg80.WalkPlane.Size
						if bit32.bxor(v122, 530493469) ~= 171604233 then
							v122 = bit32.bxor(v122, 958690163)
						end
						if not (size2 ~= arg80.WalkApplied) then
							arg80.WalkPlane.Size = arg80.WalkOriginal
						end
						return
					end
					v122 = 363120916
					pcallRef4(fn_1699)
					arg80.WalkPlane = nil
					arg80.WalkOriginal = nil
					arg80.WalkApplied = nil
					arg80.WaterCheckedAt = nil
					arg80.WaterSample = nil
					if arg81 then
						if WaterBase_Plane then
							if arg80.WalkPlane ~= WaterBase_Plane then
								size = WaterBase_Plane.Size
								arg80.WalkPlane = WaterBase_Plane
								arg80.WalkOriginal = size
								arg80.WalkApplied = Vector3.new(WaterBase_Plane.Size.X, WaterBase_Plane.Size.Y + 32, WaterBase_Plane.Size.Z)
								arg80.WaterCheckedAt = nil
								arg80.WaterSample = nil
							end
							if WaterBase_Plane.Size ~= arg80.WalkApplied then
								WaterBase_Plane.Size = arg80.WalkApplied
							end
						end
					end
				elseif WaterBase_Plane then
					if arg80.WalkPlane ~= WaterBase_Plane then
						size = WaterBase_Plane.Size
						arg80.WalkPlane = WaterBase_Plane
						arg80.WalkOriginal = size
						arg80.WalkApplied = Vector3.new(WaterBase_Plane.Size.X, WaterBase_Plane.Size.Y + 32, WaterBase_Plane.Size.Z)
						arg80.WaterCheckedAt = nil
						arg80.WaterSample = nil
					end
					if WaterBase_Plane.Size ~= arg80.WalkApplied then
						WaterBase_Plane.Size = arg80.WalkApplied
					end
				end
			elseif arg81 then
				if WaterBase_Plane then
					if arg80.WalkPlane ~= WaterBase_Plane then
						size = WaterBase_Plane.Size
						arg80.WalkPlane = WaterBase_Plane
						arg80.WalkOriginal = size
						arg80.WalkApplied = Vector3.new(WaterBase_Plane.Size.X, WaterBase_Plane.Size.Y + 32, WaterBase_Plane.Size.Z)
						arg80.WaterCheckedAt = nil
						arg80.WaterSample = nil
					end
					if WaterBase_Plane.Size ~= arg80.WalkApplied then
						WaterBase_Plane.Size = arg80.WalkApplied
					end
				end
			end
			return
		end
		task.spawn(function()
			while true do
				M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, M.tbl4.WaterWalk)
				task.wait(0.2)
			end
		end)
		M.tbl15.WaterSurface = function(arg82)
			if not (arg82.WaterCheckedAt and tick() - arg82.WaterCheckedAt < 1) then
				arg82.WaterCheckedAt = tick()
				local Map4 = M.Workspace:FindFirstChild("Map")
				local WaterBase_Plane2
				if Map4 then
					WaterBase_Plane2 = Map4:FindFirstChild("WaterBase-Plane")
					if not (WaterBase_Plane2 and WaterBase_Plane2:IsA("BasePart")) then
						WaterBase_Plane2 = nil
					end
				else
					WaterBase_Plane2 = nil
				end
				arg82.WaterPlane = WaterBase_Plane2
				local v123
				if arg82.WaterPlane then
					v123 = arg82.WaterPlane.Position.Y + arg82.WaterPlane.Size.Y * 0.5
				else
					v123 = nil
				end
				arg82.WaterY = v123
			end
			return arg82.WaterY, arg82.WaterPlane
		end
		M.tbl15.WaterFloor = function(arg83, arg84)
			local v124, v125 = arg83:WaterSurface()
			local y = v124
			if y and arg84.Y < y - 80 then
				return nil
			end
			if arg83.WaterSample and tick() - arg83.WaterSample.At < 0.15 and (Vector3.new(arg84.X, 0, arg84.Z) - arg83.WaterSample.Pos).Magnitude < 12 then
				return arg83.WaterSample.Floor
			end
			if not arg83.WaterParams then
				arg83.WaterParams = RaycastParams.new()
				arg83.WaterParams.FilterType = Enum.RaycastFilterType.Exclude
				arg83.WaterParams.IgnoreWater = false
			end
			local tbl17 = {}
			for key17, value18 in pairs({
				M.localPlayer.Character,
				M.Workspace:FindFirstChild("Characters"),
				M.Workspace.CurrentCamera,
				M.Workspace:FindFirstChild("_WorldOrigin"),
			}) do
				tbl17[#tbl17 + 1] = value18
			end
			arg83.WaterParams.FilterDescendantsInstances = tbl17
			local max = math.max
			local y2 = arg84.Y
			if not y then
				y = arg84.Y
			end
			local raycastResult = M.Workspace:Raycast(Vector3.new(arg84.X, max(y2, y) + 32, arg84.Z), Vector3.new(0, -160, 0), arg83.WaterParams)
			local v126 = nil
			if raycastResult then
				if raycastResult.Material ~= Enum.Material.Water then
					v126 = nil
					if not (raycastResult.Instance ~= v125) then
						v126 = raycastResult.Position.Y + 12
					end
				else
					v126 = raycastResult.Position.Y + 12
				end
			end
			arg83.WaterSample = {At = tick(), Pos = Vector3.new(arg84.X, 0, arg84.Z), Floor = v126}
			return v126
		end
		M.tbl15.SafeGoal = function(arg85, arg86, arg87)
			if M.tbl4.WaterWalk then
				local waterSurfaceResult = arg85:WaterSurface()
				local waterFloorResult
				if arg87 and waterSurfaceResult and waterSurfaceResult - 80 <= arg86.Position.Y then
					waterFloorResult = waterSurfaceResult + 12
				else
					if waterSurfaceResult then
						waterFloorResult = nil
						if arg86.Position.Y < waterSurfaceResult + 12 then
							waterFloorResult = arg85:WaterFloor(arg86.Position)
						end
					else
						waterFloorResult = arg85:WaterFloor(arg86.Position)
					end
					if waterFloorResult then
						if not (arg86.Position.Y < waterFloorResult) then
							return arg86
						end
						return arg86 + Vector3.new(0, waterFloorResult - arg86.Position.Y, 0)
					end
					return arg86
				end
				if not (arg86.Position.Y < waterFloorResult) then
					return arg86
				end
				return arg86 + Vector3.new(0, waterFloorResult - arg86.Position.Y, 0)
			end
			return arg86
		end
		M.fn_1367 = function(arg88, arg89)
			local v127 = M.fn_1731(M.localPlayer)
			local v128 = M.fn_1516(M.localPlayer)
			if v127 and v128 then
				local max2 = math.max
				local tonumberResult5 = tonumber(arg89)
				if not tonumberResult5 then
					tonumberResult5 = M.tbl15:Speed()
				end
				local v129 = max2(tonumberResult5, 1)
				local safeGoalResult = M.tbl15:SafeGoal(arg88, (arg88.Position - v127.Position).Magnitude > M.tbl15:SnapRange())
				if not (M.v69 and M.v69.PlaybackState == Enum.PlaybackState.Playing and not (M.tbl15.ActiveTweenSpeed ~= v129 or not M.v121) and (safeGoalResult.Position - M.v121).Magnitude <= M.tbl15.TweenRefreshDist) then
					v127.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
					v127.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					local pcallRef5 = pcall
					local v130 = 296965798
					local function fn_1904()
						v128:ChangeState(Enum.HumanoidStateType.Physics)
						if not (bit32.bxor(v130, 164019864) ~= 354708069) then
							v130 = bit32.bxor(v130, 918701837)
						end
						return
					end
					v130 = 38199536
					pcallRef5(fn_1904)
					local magnitude2 = (safeGoalResult.Position - v127.Position).Magnitude
					M.fn_231()
					local createResult = M.tbl15.Tween:Create(v127, TweenInfo.new(magnitude2 / v129, Enum.EasingStyle.Linear), {CFrame = safeGoalResult})
					M.v69 = createResult
					M.v121 = safeGoalResult.Position
					M.tbl15.ActiveTweenSpeed = v129
					M.fn_1435()
					createResult:Play()
				end
			end
			return
		end
		M.fn_1364 = function()
			local tickResult3 = tick()
			if M.v73 <= tickResult3 then
				M.nextNumberResult = M.newResult:NextNumber(0, 6.283185307179586)
				M.v73 = tickResult3 + M.tbl15.OffsetRefresh
			end
			return Vector3.new(math.cos(M.nextNumberResult) * M.tbl15.OffsetRadius, 0, math.sin(M.nextNumberResult) * M.tbl15.OffsetRadius)
		end
		M.fn_705 = nil
		M.fn_800 = function()
			local v131 = M.fn_1731(M.localPlayer)
			local v132 = M.fn_1516(M.localPlayer)
			if not v131 or not v132 or v132.Health <= 0 then
				M.fn_231()
				M.fn_525()
			else
				local HumanoidRootPart8
				if M.v64 and M.v64.Character then
					HumanoidRootPart8 = M.v64.Character:FindFirstChild("HumanoidRootPart")
					if not HumanoidRootPart8 then
						HumanoidRootPart8 = M.v65
					end
				else
					HumanoidRootPart8 = M.v65
				end
				if HumanoidRootPart8 and HumanoidRootPart8.Parent then
					M.v65 = HumanoidRootPart8
					M.tbl11.Part = HumanoidRootPart8
					M.tbl11.Pos = HumanoidRootPart8.CFrame
					if M.v74 or M.fn_705() then
						M.fn_231()
						M.fn_525()
					elseif not (0 < M.tbl.LastInstantTPAt) or not (tick() - M.tbl.LastInstantTPAt < 0.5) then
						if not (not (M.tbl.TP_DISTANCE < (v131.Position - HumanoidRootPart8.Position).Magnitude) or not M.tbl.GravityFEnabled) then
							pcall(M.tbl.GTP.teleportTo, HumanoidRootPart8)
						end
						local position5 = HumanoidRootPart8.Position
						local tickResult4 = tick()
						local v133 = M.v70
						local newResult2 = Vector3.new(0, 0, 0)
						if v133 then
							local v134 = tickResult4 - M.v70.t
							newResult2 = Vector3.new(0, 0, 0)
							if 0 < v134 then
								newResult2 = Vector3.new(0, 0, 0)
								if v134 < 1 then
									local magnitude3 = (position5 - M.v70.pos).Magnitude
									local maxSampleJump = M.tbl15.MaxSampleJump
									newResult2 = Vector3.new(0, 0, 0)
									if magnitude3 <= maxSampleJump then
										newResult2 = (position5 - M.v70.pos) / v134
									end
								end
							end
						end
						if not (M.v70 and not (M.tbl15.SampleInterval <= tickResult4 - M.v70.t)) then
							M.v70 = {pos = position5, t = tickResult4}
						end
						M.fn_1367(HumanoidRootPart8.CFrame + newResult2 * M.tbl15.PredictLead + M.fn_1364(), M.tbl15:Speed())
					else
						local pcallRef6 = pcall
						local v135 = 18639096
						local function fn_137()
							if not (v135 + 373781511 ~= 403656843) then
								v135 = bit32.bxor(v135, 769021263)
							end
							v131.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
							v131.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
							return
						end
						v135 = 265802943
						pcallRef6(fn_137)
						M.v70 = nil
					end
				else
					M.fn_231()
					M.fn_525()
					M.v70 = nil
				end
			end
			return
		end
		M.fn_1854 = function()
			if not M.v67 then
				M.v67 = true
				M.v68 = M.RunService.Stepped:Connect(function()
					if M.v56 and M.v67 and not (ManualHopRequested or M.tbl4.InfRange) then
						M.fn_645(M.fn_800)
					end
					return
				end)
			end
			return
		end
		M.fn_1557 = function()
			M.v67 = false
			if M.v68 then
				M.v68:Disconnect()
				M.v68 = nil
			end
			M.fn_231()
			M.fn_525()
			M.fn_825()
			M.v70 = nil
			return
		end
		M.fn_1446 = function()
			if M.v66 then
				M.v66:Disconnect()
				M.v66 = nil
			end
			M.tbl8.Combat = {}
			M.v64 = nil
			M.v65 = nil
			M.fn_959()
			M.v70 = nil
			M.fn_231()
			M.v77 = tick()
			return
		end
		M.fn_2046 = function(arg90)
			if not arg90 or M.tbl13.IsBlacklisted(arg90) then
				return false
			end
			M.tbl13.RegisterLock(arg90)
			if arg90 ~= M.v64 then
				M.tbl.LastFSequenceTarget = nil
				M.tbl.FailedTargetRoot = nil
				M.tbl.FailedTeleportCount = 0
			end
			M.v64 = arg90
			M.tbl8.Combat = {}
			M.tbl8:UpdateEngagement(arg90)
			local HumanoidRootPart9
			if arg90 and arg90.Character then
				HumanoidRootPart9 = arg90.Character:FindFirstChild("HumanoidRootPart")
				if not HumanoidRootPart9 then
					HumanoidRootPart9 = nil
				end
			else
				HumanoidRootPart9 = nil
			end
			M.v65 = HumanoidRootPart9
			if M.v66 then
				M.v66:Disconnect()
				M.v66 = nil
			end
			if arg90.Character then
				local Humanoid11 = arg90.Character:FindFirstChildOfClass("Humanoid")
				if Humanoid11 then
					local died = Humanoid11.Died
					local connect4 = died.Connect
					local v136 = 528679391
					local function fn_1615()
						task.delay(0.5, function()
							if M.v56 and M.tbl.GravityFEnabled and not (M.v64 ~= nil and M.v64 ~= arg90) then
								M.fn_1446()
								local v137 = M.fn_2140()
								if v137 and M.fn_2046(v137) and v137.Character then
									local HumanoidRootPart10 = v137.Character:FindFirstChild("HumanoidRootPart")
									if HumanoidRootPart10 then
										M.tbl.NextTeleportAttemptAt = 0
										pcall(M.tbl.GTP.teleportTo, HumanoidRootPart10)
									end
								end
							end
							return
						end)
						if v136 + 312933775 ~= 492436851 then
							v136 = bit32.bxor(v136, 2219904695)
						end
						return
					end
					v136 = 179503076
					M.v66 = connect4(died, fn_1615)
				end
			end
			M.v70 = nil
			M.v72 = nil
			M.v71 = tick()
			M.fn_231()
			return true
		end
		M.tbl18 = {
			Speed = 350,
			Attachment = nil,
			Velocity = nil,
			Force = nil,
			DescentTime = 0,
			DescentLastY = nil,
			DescentLastClock = nil,
			DescentHRP = nil,
		}
		M.fn_2025 = function(arg91, arg92)
			if arg91 then
				for key18, value19 in ipairs(arg91:GetDescendants()) do
					if value19:IsA("BasePart") then
						value19.CanCollide = not arg92
						continue
					end
				end
			end
			return
		end
		M.fn_1237 = function()
			for key19, value20 in ipairs({"Velocity", "Force", "Attachment"}) do
				local v138 = M.tbl18[value20]
				if v138 then
					pcall(function()
						v138:Destroy()
						return
					end)
					M.tbl18[value20] = nil
					continue
				end
			end
			M.tbl18.DescentTime = 0
			M.tbl18.DescentLastY = nil
			M.tbl18.DescentLastClock = nil
			M.tbl18.DescentHRP = nil
			return
		end
		M.fn_1882 = function(arg93)
			if not (M.tbl18.Velocity and M.tbl18.Velocity.Parent == arg93 and (M.tbl18.Attachment and M.tbl18.Attachment.Parent == arg93)) then
				M.fn_1237()
				local newAttachment = Instance.new("Attachment")
				newAttachment.Name = "AutoBounty_FlightAttachment"
				newAttachment.Parent = arg93
				M.tbl18.Attachment = newAttachment
				local newLinearVelocity = Instance.new("LinearVelocity")
				newLinearVelocity.Name = "AutoBounty_FlightVelocity"
				newLinearVelocity.MaxForce = math.huge
				newLinearVelocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
				newLinearVelocity.VectorVelocity = Vector3.new(0, 0, 0)
				newLinearVelocity.Attachment0 = newAttachment
				newLinearVelocity.Parent = arg93
				M.tbl18.Velocity = newLinearVelocity
				local parent = arg93.Parent
				local v139 = 0
				if parent then
					local v140, v141, v142 = ipairs(parent:GetDescendants())
					v139 = 0
					for key20, value21 in v140, v141, v142 do
						if value21:IsA("BasePart") and not value21.Massless then
							v139 = v139 + value21:GetMass()
							continue
						end
					end
				end
				local newVectorForce = Instance.new("VectorForce")
				newVectorForce.Name = "AutoBounty_AntiGravity"
				newVectorForce.ApplyAtCenterOfMass = true
				newVectorForce.Attachment0 = newAttachment
				newVectorForce.Force = Vector3.new(0, v139 * M.Workspace.Gravity, 0)
				newVectorForce.Parent = arg93
				M.tbl18.Force = newVectorForce
			end
			return
		end
		M.fn_2177 = function()
			M.tbl18.DescentTime = 0
			M.tbl18.DescentLastY = nil
			M.tbl18.DescentLastClock = nil
			return
		end
		M.fn_487 = function(arg94, arg95)
			local clockResult2 = os.clock()
			if arg94 then
				if M.tbl18.DescentHRP ~= arg94 then
					M.tbl18.DescentHRP = arg94
					M.fn_2177()
					return 1
				end
				local descentLastY = M.tbl18.DescentLastY
				local descentLastClock = M.tbl18.DescentLastClock
				M.tbl18.DescentLastY = arg94.Position.Y
				M.tbl18.DescentLastClock = clockResult2
				if descentLastY and descentLastClock then
					local v143 = clockResult2 - descentLastClock
					if not (v143 <= 0) then
						if arg95 and 5 <= (descentLastY - arg94.Position.Y) / v143 then
							M.tbl18.DescentTime = math.min(M.tbl18.DescentTime + v143, 1.2)
						else
							M.tbl18.DescentTime = 0
						end
						local v144 = M.tbl18.DescentTime / 1.2
						return 1 + 1 * (v144 * v144)
					end
					return 1
				end
			else
				M.fn_2177()
			end
			return 1
		end
		M.fn_2282 = function(arg96)
			if arg96 then
				local character22 = M.localPlayer.Character
				if character22 then
					local HumanoidRootPart11 = character22:FindFirstChild("HumanoidRootPart")
					if HumanoidRootPart11 then
						M.fn_1882(HumanoidRootPart11)
						local v145 = arg96 - HumanoidRootPart11.Position
						if 0.1 < v145.Magnitude then
							local v146 = M.fn_487(HumanoidRootPart11, v145.Y < 0)
							if M.tbl18.Velocity then
								M.tbl18.Velocity.VectorVelocity = v145.Unit * M.tbl18.Speed * v146
							end
						else
							if M.tbl18.Velocity then
								M.tbl18.Velocity.VectorVelocity = Vector3.new(0, 0, 0)
							end
							M.fn_2177()
						end
					end
				end
			end
			return
		end
		M.fn_463 = function()
			M.fn_2177()
			if M.tbl18.Velocity then
				M.tbl18.Velocity.VectorVelocity = Vector3.new(0, 0, 0)
			end
			return
		end
		M.fn_417 = function()
			pcall(function()
				local character23 = M.localPlayer.Character
				if character23 then
					local Humanoid12 = character23:FindFirstChildOfClass("Humanoid")
					local HumanoidRootPart12 = character23:FindFirstChild("HumanoidRootPart")
					if Humanoid12 and HumanoidRootPart12 and not (Humanoid12.Health <= 0) then
						M.fn_2025(character23, true)
						M.fn_2282(HumanoidRootPart12.Position + Vector3.new(0, 100, 0))
					end
				end
				return
			end)
			return
		end
		M.fn_1639 = function()
			local v147, v148 = pcall(function()
				local team6 = M.localPlayer.Team
				if team6 then
					team6 = M.localPlayer.Team.Name
				end
				return team6
			end)
			if v147 and v148 == "Marines" then
				return true
			end
			local flag12, v149 = pcall(function()
				local Data = M.localPlayer:FindFirstChild("Data")
				if Data then
					Data = Data:FindFirstChild("Team")
					if Data then
						Data = Data.Value
					end
				end
				return Data
			end)
			if flag12 then
				flag12 = v149 == "Marines"
			end
			return flag12
		end
		M.fn_669 = function()
			if M.localPlayer:FindFirstChild("PlayerGui") then
				local Main2 = M.localPlayer.PlayerGui:FindFirstChild("Main")
				if Main2 then
					local BottomHUDList = Main2:FindFirstChild("BottomHUDList")
					if BottomHUDList then
						local function fn_1679(arg97, arg98)
							if arg98 then
								local isAResult = arg98:IsA("GuiObject")
								local flag13 = not isAResult
								if isAResult then
									flag13 = arg98.Visible
								end
								return 105283228, flag13
							end
							return bit32.bxor(arg97, 240217887), false
						end
						local v150, v151 = fn_1679(135729539, BottomHUDList:FindFirstChild("CampBounty"))
						if not v151 then
							local v152, v153 = fn_1679(bit32.bxor(v150, 240217887), BottomHUDList:FindFirstChild("initHonor"))
							if v153 then
								return true
							end
							local InCombat = BottomHUDList:FindFirstChild("InCombat")
							if InCombat then
								InCombat = InCombat:FindFirstChild("initHonor")
							end
							local v154, v155 = fn_1679(bit32.bxor(v152, 240217887), InCombat)
							if v155 then
								return true
							end
							return false
						end
						return true
					end
					return false
				end
			end
			return false
		end
		M.fn_631 = function()
			local character24
			if M.localPlayer:FindFirstChild("PlayerGui") then
				local Main3 = M.localPlayer.PlayerGui:FindFirstChild("Main")
				if Main3 then
					local BottomHUDList2 = Main3:FindFirstChild("BottomHUDList")
					if BottomHUDList2 then
						local InCombat2 = BottomHUDList2:FindFirstChild("InCombat")
						if InCombat2 and InCombat2.Visible then
							local text
							if InCombat2:IsA("TextLabel") then
								text = InCombat2.Text
							else
								local TextLabel = InCombat2:FindFirstChildWhichIsA("TextLabel", true)
								text = ""
								if TextLabel then
									text = TextLabel.Text
								end
							end
							local lowerResult3 = string.lower(text)
							local findResult = string.find(lowerResult3, "bounty at risk")
							if not findResult then
								findResult = string.find(lowerResult3, "bounty")
								if not findResult then
									findResult = string.find(lowerResult3, "Bounty")
								end
							end
							local findResult2 = string.find(lowerResult3, "honor at risk")
							if not findResult2 then
								findResult2 = string.find(lowerResult3, "honor")
								if not findResult2 then
									findResult2 = string.find(lowerResult3, "Honor")
									if not findResult2 then
										findResult2 = string.find(lowerResult3, "Rank")
										if not findResult2 then
											findResult2 = string.find(lowerResult3, "Rank")
										end
									end
								end
							end
							if M.fn_1639() and (findResult2 or M.fn_669()) or (findResult or findResult2) then
								return "BountyAtRisk"
							end
							return "InCombatNoRisk"
						end
						if M.fn_1639() and M.fn_669() then
							return "BountyAtRisk"
						end
						character24 = M.localPlayer.Character
						if character24 and character24:GetAttribute("InCombat") == true then
							return "InCombatNoRisk"
						end
						return "NotInCombat"
					end
					if M.fn_1639() and M.fn_669() then
						return "BountyAtRisk"
					end
					character24 = M.localPlayer.Character
					if character24 and character24:GetAttribute("InCombat") == true then
						return "InCombatNoRisk"
					end
					return "NotInCombat"
				end
				if M.fn_1639() and M.fn_669() then
					return "BountyAtRisk"
				end
				character24 = M.localPlayer.Character
				if character24 and character24:GetAttribute("InCombat") == true then
					return "InCombatNoRisk"
				end
				return "NotInCombat"
			else
				if M.fn_1639() and M.fn_669() then
					return "BountyAtRisk"
				end
				character24 = M.localPlayer.Character
				if character24 and character24:GetAttribute("InCombat") == true then
					return "InCombatNoRisk"
				end
				return "NotInCombat"
			end
			return "BountyAtRisk"
		end
		M.v156 = "NotInCombat"
		M.v157 = 0
		M.fn_2081 = function()
			local clockResult3 = os.clock()
			if 0.5 <= clockResult3 - M.v157 then
				M.v157 = clockResult3
				M.v156 = M.fn_631()
			end
			return M.v156 == "BountyAtRisk"
		end
		M.v158 = 1
		M.v159 = 12
		M.fn_2164 = function(arg99)
			local v160, v161 = tostring(arg99):match("(%d+)%-(%d+)")
			local tonumberResult6 = tonumber(v160)
			if not tonumberResult6 then
				tonumberResult6 = 1
			end
			M.v158 = tonumberResult6
			local tonumberResult7 = tonumber(v161)
			if not tonumberResult7 then
				tonumberResult7 = 12
			end
			M.v159 = tonumberResult7
			return
		end
		M.fn_2164(M.tbl4.HopPlayerRange)
		M.v162 = 0
		M.v163 = 999999999
		M.fn_1629 = function(arg100)
			local matchResult = tostring(arg100):match("([%d%.]+%s*[Mm]?)")
			if matchResult then
				local v164, v165 = matchResult:match("([%d%.]+)%s*([Mm]?)")
				local tonumberResult8 = tonumber(v164)
				if not tonumberResult8 then
					tonumberResult8 = 0
				end
				if v165 and v165:lower() == "m" then
					tonumberResult8 = tonumberResult8 * 1000000
				end
				M.v162 = tonumberResult8 + 1
			else
				M.v162 = 0
			end
			M.v163 = 999999999
			return
		end
		M.fn_1629(M.tbl4.HopBountyRange)
		M.tbl19 = {}
		M.v166 = 164870539
		(function(arg101)
			local tickResult5 = tick()
			local getgenvRef3 = getgenv
			if getgenvRef3 then
				getgenvRef3 = getgenv()
			end
			local v167 = getgenvRef3
			local v168 = "workspace/AutoBountyMain" .. "/earned_total_" .. tostring(M.localPlayer.UserId) .. ".txt"
			local v169 = "workspace/AutoBountyMain" .. "/earned_runtime_" .. tostring(M.localPlayer.UserId) .. ".txt"
			local v170 = "workspace/AutoBountyMain" .. "/earned_runtime_base_" .. tostring(M.localPlayer.UserId) .. ".txt"
			local function fn_1494()
				local function fn_1297(arg102, arg103)
					if type(isfolder) ~= "function" then
						if not (type(makefolder) ~= "function") then
							pcall(makefolder, arg103)
						end
					else
						local v171, v172 = pcall(isfolder, arg103)
						if not (v171 and v172 == true) then
							if not (type(makefolder) ~= "function") then
								pcall(makefolder, arg103)
							end
						end
					end
					return bit32.bxor(arg102, 104147745)
				end
				fn_1297(bit32.bxor(fn_1297(80669172, "workspace"), 104147745), "workspace/AutoBountyMain")
				return
			end
			local function fn_1406(arg104, arg105)
				if type(isfile) ~= "function" then
					return nil
				end
				if type(readfile) ~= "function" then
					return nil
				end
				local pcallRef7 = pcall
				local bxorResult = 533692699
				local function fn_2220()
					local isfileResult = isfile(arg104)
					if not (bxorResult + 273094683 ~= 182854097) then
						bxorResult = bit32.bxor(bxorResult, 603365167)
					end
					if isfileResult then
						return readfile(arg104)
					end
					return
				end
				bxorResult = bit32.bxor(533692699, bit32.bxor(arg105, 449659294))
				local v173, v174 = pcallRef7(fn_2220)
				local tonumberResult9
				if v173 then
					tonumberResult9 = tonumber(v174)
					if not tonumberResult9 then
						tonumberResult9 = nil
					end
				else
					tonumberResult9 = nil
				end
				return tonumberResult9
			end
			local function fn_648(arg106, ...)
				local v175 = table.pack(...)
				local v176 = 0
				for i5 = 1, select("#", table.unpack(v175, 1, v175.n)) do
					local selectResult = select(i5, table.unpack(v175, 1, v175.n))
					local max3 = math.max
					local tonumberResult10 = tonumber(selectResult)
					if not tonumberResult10 then
						tonumberResult10 = 0
					end
					v176 = max3(v176, tonumberResult10)
				end
				return v176
			end
			fn_1494()
			local autoBountyTotalEarned
			if v167 then
				autoBountyTotalEarned = v167.AutoBountyTotalEarned
			else
				autoBountyTotalEarned = v167
			end
			local v177 = fn_648(178274659, autoBountyTotalEarned, fn_1406(v168, 88653330))
			local autoBountyRunTime, autoBountyTotalRuntime
			if v167 then
				autoBountyRunTime = v167.AutoBountyRunTime
				autoBountyTotalRuntime = v167.AutoBountyTotalRuntime
			else
				autoBountyRunTime = v167
				autoBountyTotalRuntime = v167
			end
			local v178 = fn_648(178274659, autoBountyRunTime, autoBountyTotalRuntime, fn_1406(v169, 88653330))
			local clamp2 = math.clamp
			local autoBountyTotalRuntimeBase
			if v167 then
				autoBountyTotalRuntimeBase = v167.AutoBountyTotalRuntimeBase
			else
				autoBountyTotalRuntimeBase = v167
			end
			local v179 = clamp2(fn_648(178274659, autoBountyTotalRuntimeBase, fn_1406(v170, 88653330)), 0, v178)
			local autoBountyTotalKills
			if v167 then
				autoBountyTotalKills = v167.AutoBountyTotalKills
			else
				autoBountyTotalKills = v167
			end
			local v180 = fn_648(178274659, autoBountyTotalKills, fn_1406(TOTAL_KILL_COUNT_FILE, 88653330))
			local tbl20 = {}
			local v181 = 289951706
			(function()
				local flag14 = type(v167) == "table"
				if flag14 then
					flag14 = v167.AutoBountyRecentKills
				end
				if type(flag14) ~= "table" then
					if not (type(isfile) ~= "function" or type(readfile) ~= "function") then
						local pcallRef8 = pcall
						local v182 = 229882151
						local function fn_2376()
							if isfile(TOTAL_KILL_HISTORY_FILE) then
								local readfileRef = readfile
								local TOTAL_KILL_HISTORY_FILERef = TOTAL_KILL_HISTORY_FILE
								if bit32.bxor(v182, 270688465) ~= 181061782 then
									v182 = bit32.bxor(v182, 967049699)
								end
								for i6 in readfileRef(TOTAL_KILL_HISTORY_FILERef):gmatch("[^\r\n]+") do
									local v183, v184, v185 = i6:match("^([^\t]+)\t(%d+)\t([%a]+)$")
									if v183 then
										local v186 = #tbl20 + 1
										local tbl21 = {Name = v183}
										local tonumberResult11 = tonumber(v184)
										if not tonumberResult11 then
											tonumberResult11 = 0
										end
										tbl21.Reward = tonumberResult11
										local v187
										if v185 == "Honor" then
											v187 = "Honor"
										else
											v187 = "Bounty"
										end
										tbl21.Kind = v187
										tbl20[v186] = tbl21
										if not (5 <= #tbl20) then
											continue
										end
										break
									end
								end
							end
							return
						end
						v182 = 451455047
						pcallRef8(fn_2376)
					end
				else
					for key21, value22 in ipairs(flag14) do
						if type(value22) ~= "table" or type(value22.Name) ~= "string" then
							continue
						end
						local v188 = #tbl20 + 1
						local tbl22 = {Name = value22.Name}
						local tonumberResult12 = tonumber(value22.Reward)
						if not tonumberResult12 then
							tonumberResult12 = 0
						end
						tbl22.Reward = tonumberResult12
						local v189
						if value22.Kind == "Honor" then
							v189 = "Honor"
						else
							v189 = "Bounty"
						end
						tbl22.Kind = v189
						tbl20[v188] = tbl22
						if not (5 <= #tbl20) then
							continue
						end
						break
					end
				end
				v181 = 289951707
				return
			end)()
			local v190 = 0
			local function fn_1145()
				local leaderstats = M.localPlayer:FindFirstChild("leaderstats")
				if leaderstats then
					local Bounty_Honor = leaderstats:FindFirstChild("Bounty/Honor")
					if Bounty_Honor then
						return tonumber(Bounty_Honor.Value), nil
					end
					local Bounty = leaderstats:FindFirstChild("Bounty")
					local Honor = leaderstats:FindFirstChild("Honor")
					local tonumberResult13
					if Bounty then
						tonumberResult13 = tonumber(Bounty.Value)
						if not tonumberResult13 then
							tonumberResult13 = nil
						end
					else
						tonumberResult13 = nil
					end
					local tonumberResult14
					if Honor then
						tonumberResult14 = tonumber(Honor.Value)
						if not tonumberResult14 then
							tonumberResult14 = nil
						end
					else
						tonumberResult14 = nil
					end
					return tonumberResult13, tonumberResult14
				end
				return nil, nil
			end
			local function fn_1488()
				local v191, v192 = fn_1145()
				if v191 ~= nil then
					return v191
				end
				return v192
			end
			local v193 = false
			local v194 = 108338345
			local function fn_2137(arg107)
				local tostringRef = tostring
				local floor = math.floor
				local tonumberResult15 = tonumber(arg107)
				if not tonumberResult15 then
					tonumberResult15 = 0
				end
				local subResult = tostringRef(floor(tonumberResult15))
				local flag15 = subResult:sub(1, 1) == "-"
				if flag15 then
					subResult = subResult:sub(2)
				end
				local gsubResult = subResult:reverse():gsub("(%d%d%d)", "%1,")
				if not (bit32.bxor(v194, 327272117) ~= 166945781) then
					v194 = bit32.bxor(v194, 1396619647)
				end
				local gsubResult2 = gsubResult:reverse():gsub("^,", "")
				local v195
				if flag15 then
					v195 = "-"
				else
					v195 = ""
				end
				return v195 .. gsubResult2
			end
			local spawn2 = task.spawn
			v194 = 192399328
			spawn2(function()
				local v196
				while true do
					task.wait(0.5)
					local v197 = v193
					local flag16 = not v197
					if not v197 then
						flag16 = M.v56
					end
					if flag16 and M.tbl4.LockAtReward == true then
						v196 = fn_1488()
						local max4 = math.max
						local tonumberResult16 = tonumber(M.tbl4.RewardLockTarget)
						if not tonumberResult16 then
							tonumberResult16 = 0
						end
						local v198 = max4(0, tonumberResult16)
						if v196 and v198 > 0 and v196 >= v198 then
							break
						end
						continue
					end
				end
				v193 = true
				M.v56 = false
				M.tbl4.AutoBounty = false
				local getgenvRef4 = getgenv
				if getgenvRef4 then
					getgenvRef4 = getgenv()
				end
				if not (type(getgenvRef4) ~= "table") then
					getgenvRef4.AutoBountyResume = nil
				end
				pcall(M.fn_1557)
				pcall(M.fn_1446)
				pcall(M.fn_463)
				local v199 = "GRAVITY Auto Bounty\n" .. fn_2137(v196) .. " Bounty/Honor reached"
				local pcallRef9 = pcall
				local v200 = 173907045
				local function fn_682()
					M.fn_1557()
					M.fn_1446()
					M.fn_463()
					if not (bit32.bxor(v200, 85339223) ~= 183915071) then
						v200 = bit32.bxor(v200, 1502136693)
					end
					return
				end
				v200 = 155494390
				pcallRef9(fn_682)
				M.v64 = nil
				M.v65 = nil
				M.v74 = false
				ManualHopRequested = false
				DeathHopRequested = false
				local pcallRef10, v201, fn_1960, pcallRef11, v202, fn_981
				while true do
					local clockResult4 = nil
					while true do
						task.wait(0.2)
						if M.fn_631() ~= "NotInCombat" then
							break
						end
						if not clockResult4 then
							clockResult4 = os.clock()
						end
						if not (1 <= os.clock() - clockResult4) then
							continue
						end
						pcallRef10 = pcall
						v201 = 438273196
						fn_1960 = function()
							if not (v201 ~= 529242637) then
								v201 = bit32.bxor(v201, 1633769691)
							end
							local character25 = M.localPlayer.Character
							if character25 then
								local HumanoidRootPart13 = character25:FindFirstChild("HumanoidRootPart")
								local Humanoid13 = character25:FindFirstChildOfClass("Humanoid")
								if HumanoidRootPart13 and Humanoid13 and 0 < Humanoid13.Health then
									for key22, value23 in ipairs(HumanoidRootPart13:GetChildren()) do
										if value23.Name ~= "GRAVITYRewardLockAscend" then
											continue
										end
										value23:Destroy()
									end
									local newBodyVelocity = Instance.new("BodyVelocity")
									newBodyVelocity.Name = "GRAVITYRewardLockAscend"
									newBodyVelocity.P = 15000
									newBodyVelocity.MaxForce = Vector3.new(0, 1000000000, 0)
									newBodyVelocity.Velocity = Vector3.new(0, 115, 0)
									newBodyVelocity.Parent = HumanoidRootPart13
									task.wait(1.8)
									if newBodyVelocity.Parent then
										newBodyVelocity:Destroy()
									end
								end
							end
							return
						end
						v201 = 429445353
						pcallRef10(fn_1960)
						pcallRef11 = pcall
						v202 = 208323655
						fn_981 = function()
							M.localPlayer:Kick(v199)
							if bit32.bxor(v202, 380752039) ~= 320224371 then
								v202 = bit32.bxor(v202, 2405641971)
							end
							return
						end
						v202 = 94891220
						pcallRef11(fn_981)
						return
					end
				end
				pcallRef10 = pcall
				v201 = 438273196
				fn_1960 = function()
					if not (v201 ~= 529242637) then
						v201 = bit32.bxor(v201, 1633769691)
					end
					local character26 = M.localPlayer.Character
					if character26 then
						local HumanoidRootPart14 = character26:FindFirstChild("HumanoidRootPart")
						local Humanoid14 = character26:FindFirstChildOfClass("Humanoid")
						if HumanoidRootPart14 and Humanoid14 and 0 < Humanoid14.Health then
							for key23, value24 in ipairs(HumanoidRootPart14:GetChildren()) do
								if value24.Name ~= "GRAVITYRewardLockAscend" then
									continue
								end
								value24:Destroy()
							end
							local newBodyVelocity2 = Instance.new("BodyVelocity")
							newBodyVelocity2.Name = "GRAVITYRewardLockAscend"
							newBodyVelocity2.P = 15000
							newBodyVelocity2.MaxForce = Vector3.new(0, 1000000000, 0)
							newBodyVelocity2.Velocity = Vector3.new(0, 115, 0)
							newBodyVelocity2.Parent = HumanoidRootPart14
							task.wait(1.8)
							if newBodyVelocity2.Parent then
								newBodyVelocity2:Destroy()
							end
						end
					end
					return
				end
				v201 = 429445353
				pcallRef10(fn_1960)
				pcallRef11 = pcall
				v202 = 208323655
				fn_981 = function()
					M.localPlayer:Kick(v199)
					if bit32.bxor(v202, 380752039) ~= 320224371 then
						v202 = bit32.bxor(v202, 2405641971)
					end
					return
				end
				v202 = 94891220
				pcallRef11(fn_981)
				return
			end)
			local function fn_2135()
				return v178 + (tick() - tickResult5)
			end
			local function fn_1586()
				local v203 = fn_2135()
				local getgenvRef5 = getgenv
				if getgenvRef5 then
					getgenvRef5 = getgenv()
				end
				if not (type(getgenvRef5) ~= "table") then
					getgenvRef5.AutoBountyTotalEarned = v177
					getgenvRef5.AutoBountyRunTime = v203
					getgenvRef5.AutoBountyTotalRuntime = v203
					getgenvRef5.AutoBountyTotalRuntimeBase = v179
					getgenvRef5.AutoBountyTotalKills = v180
					getgenvRef5.AutoBountyRecentKills = tbl20
				end
				pcall(function()
					fn_1494()
					if not (type(writefile) ~= "function") then
						writefile(v168, string.format("%.0f", v177))
						writefile(v169, string.format("%.0f", v203))
						writefile(v170, string.format("%.0f", v179))
						writefile(TOTAL_KILL_COUNT_FILE, string.format("%.0f", v180))
						local tbl23 = {}
						for key24, value25 in ipairs(tbl20) do
							local gsubResult3 = tostring(value25.Name):gsub("[\t\r\n]", " ")
							local v204 = #tbl23 + 1
							local format = string.format
							local tonumberResult17 = tonumber(value25.Reward)
							if not tonumberResult17 then
								tonumberResult17 = 0
							end
							local v205 = format("%.0f", tonumberResult17)
							local v206
							if value25.Kind == "Honor" then
								v206 = "Honor"
							else
								v206 = "Bounty"
							end
							tbl23[v204] = gsubResult3 .. "\t" .. v205 .. "\t" .. v206
						end
						writefile(TOTAL_KILL_HISTORY_FILE, table.concat(tbl23, "\n"))
					end
					return
				end)
				return
			end
			local function fn_1168()
				v177 = 0
				v178 = 0
				tickResult5 = tick()
				v179 = 0
				fn_1586()
				if getgenv then
					local getgenvResult = getgenv()
					if getgenvResult then
						local gRAVITYUI = getgenvResult.GRAVITYUI
						if gRAVITYUI then
							if type(gRAVITYUI.SetStats) ~= "function" then
								if not (type(gRAVITYUI.Notify) ~= "function") then
									pcall(gRAVITYUI.Notify, "All-server earned total reset", 2)
								end
							else
								local pcallRef12 = pcall
								local setStats = gRAVITYUI.SetStats
								local tbl24 = {TotalEarned = 0}
								local v207 = v179
								tbl24.TotalRuntimeBase = v207
								local v208 = fn_2135()
								if not not v207 then
									tbl24.Runtime = v208
									pcallRef12(setStats, tbl24)
									if not (type(gRAVITYUI.Notify) ~= "function") then
										pcall(gRAVITYUI.Notify, "All-server earned total reset", 2)
									end
								end
							end
						end
					end
				end
				return
			end
			local function fn_488(arg108)
				local gsubResult4 = string.lower(tostring(arg108)):gsub("<[^>]+>", "")
				if string.find(gsubResult4, "earned", 1, true) then
					local v209, v210 = gsubResult4:match("earned%s+%+?([%d,%.]+)%s*([kmb]?)%s+bounty")
					local v211 = v209
					local v212 = v210
					local tonumberResult18, v213, floorResult, v214
					if not v211 then
						local v215, v216 = gsubResult4:match("earned%s+%+?([%d,%.]+)%s*([kmb]?)%s+honor")
						v211 = v215
						v212 = v216
						if v211 then
							tonumberResult18 = tonumber(v211:gsub(",", ""))
							if tonumberResult18 then
								v213 = ({k = 1000, m = 1000000, b = 1000000000})[v212]
								if not v213 then
									v213 = 1
								end
								floorResult = math.floor(tonumberResult18 * v213 + 0.5)
								if gsubResult4:find("honor", 1, true) then
									v214 = "Honor"
								else
									v214 = "Bounty"
								end
								if not (0 < floorResult) then
									floorResult = nil
								end
								return floorResult, v214
							end
							return nil
						end
						return nil
					end
					tonumberResult18 = tonumber(v211:gsub(",", ""))
					if tonumberResult18 then
						v213 = ({k = 1000, m = 1000000, b = 1000000000})[v212]
						if not v213 then
							v213 = 1
						end
						floorResult = math.floor(tonumberResult18 * v213 + 0.5)
						if gsubResult4:find("honor", 1, true) then
							v214 = "Honor"
						else
							v214 = "Bounty"
						end
						if not (0 < floorResult) then
							floorResult = nil
						end
						return floorResult, v214
					end
					return nil
				end
				return nil
			end
			local function fn_485(arg109)
				local gsubResult5 = tostring(arg109):gsub("<[^>]+>", "")
				local findResult3 = string.lower(gsubResult5):find("from killing", 1, true)
				if findResult3 then
					local gsubResult6 = gsubResult5:sub(findResult3 + 12):gsub("^%s+", ""):gsub("%s+$", ""):gsub("[!%.,;:]+$", ""):gsub("[%c]", "")
					if gsubResult6 ~= "" then
						return string.sub(gsubResult6, 1, 40)
					end
					return nil
				end
				return nil
			end
			local function fn_1593()
				return v190
			end
			if M.CommE and M.CommE:IsA("RemoteEvent") then
				M.CommE.OnClientEvent:Connect(function(arg110, ...)
					local v217 = table.pack(...)
					if not (arg110 ~= "Notify") then
						local tbl25 = {table.unpack(v217, 1, v217.n)}
						for i7 = 1, select("#", table.unpack(v217, 1, v217.n)) do
							local v218 = tbl25[i7]
							if type(v218) ~= "string" then
								continue
							end
							local v219, v220 = fn_488(v218)
							if v219 then
								v190 = v190 + v219
								v177 = v177 + v219
								local v221 = fn_485(v218)
								local getgenvRef6, gRAVITYUI2
								if v221 then
									v180 = v180 + 1
									local insert = table.insert
									local tbl26 = {Name = v221, Reward = v219}
									if v220 then
										tbl26.Kind = v220
										insert(tbl20, 1, tbl26)
										while 5 < #tbl20 do
											table.remove(tbl20)
										end
										fn_1586()
										getgenvRef6 = getgenv
										if getgenvRef6 then
											getgenvRef6 = getgenv()
											if type(getgenvRef6) ~= "table" then
												if getgenvRef6 then
													gRAVITYUI2 = getgenvRef6.GRAVITYUI
													if gRAVITYUI2 and type(gRAVITYUI2.SetStats) == "function" then
														pcall(gRAVITYUI2.SetStats, {
															Earned = v190,
															TotalEarned = v177,
															Runtime = fn_2135(),
															TotalRuntimeBase = v179,
															Bounty = fn_1488(),
															KillCount = v180,
															RecentKills = tbl20,
														})
														break
													end
													break
												end
												break
											end
											getgenvRef6.AutoBountyEarned = v190
											gRAVITYUI2 = getgenvRef6.GRAVITYUI
											if gRAVITYUI2 and type(gRAVITYUI2.SetStats) == "function" then
												pcall(gRAVITYUI2.SetStats, {
													Earned = v190,
													TotalEarned = v177,
													Runtime = fn_2135(),
													TotalRuntimeBase = v179,
													Bounty = fn_1488(),
													KillCount = v180,
													RecentKills = tbl20,
												})
												break
											end
											break
										end
										if type(getgenvRef6) ~= "table" then
											if getgenvRef6 then
												gRAVITYUI2 = getgenvRef6.GRAVITYUI
												if gRAVITYUI2 and type(gRAVITYUI2.SetStats) == "function" then
													pcall(gRAVITYUI2.SetStats, {
														Earned = v190,
														TotalEarned = v177,
														Runtime = fn_2135(),
														TotalRuntimeBase = v179,
														Bounty = fn_1488(),
														KillCount = v180,
														RecentKills = tbl20,
													})
													break
												end
												break
											end
											break
										end
										getgenvRef6.AutoBountyEarned = v190
										gRAVITYUI2 = getgenvRef6.GRAVITYUI
										if gRAVITYUI2 and type(gRAVITYUI2.SetStats) == "function" then
											pcall(gRAVITYUI2.SetStats, {
												Earned = v190,
												TotalEarned = v177,
												Runtime = fn_2135(),
												TotalRuntimeBase = v179,
												Bounty = fn_1488(),
												KillCount = v180,
												RecentKills = tbl20,
											})
											break
										end
										break
									end
									v220 = "Bounty"
									tbl26.Kind = v220
									insert(tbl20, 1, tbl26)
									while 5 < #tbl20 do
										table.remove(tbl20)
									end
									fn_1586()
									getgenvRef6 = getgenv
									if getgenvRef6 then
										getgenvRef6 = getgenv()
										if type(getgenvRef6) ~= "table" then
											if getgenvRef6 then
												gRAVITYUI2 = getgenvRef6.GRAVITYUI
												if gRAVITYUI2 and type(gRAVITYUI2.SetStats) == "function" then
													pcall(gRAVITYUI2.SetStats, {
														Earned = v190,
														TotalEarned = v177,
														Runtime = fn_2135(),
														TotalRuntimeBase = v179,
														Bounty = fn_1488(),
														KillCount = v180,
														RecentKills = tbl20,
													})
													break
												end
												break
											end
											break
										end
										getgenvRef6.AutoBountyEarned = v190
										gRAVITYUI2 = getgenvRef6.GRAVITYUI
										if gRAVITYUI2 and type(gRAVITYUI2.SetStats) == "function" then
											pcall(gRAVITYUI2.SetStats, {
												Earned = v190,
												TotalEarned = v177,
												Runtime = fn_2135(),
												TotalRuntimeBase = v179,
												Bounty = fn_1488(),
												KillCount = v180,
												RecentKills = tbl20,
											})
											break
										end
										break
									end
									if type(getgenvRef6) ~= "table" then
										if getgenvRef6 then
											gRAVITYUI2 = getgenvRef6.GRAVITYUI
											if gRAVITYUI2 and type(gRAVITYUI2.SetStats) == "function" then
												pcall(gRAVITYUI2.SetStats, {
													Earned = v190,
													TotalEarned = v177,
													Runtime = fn_2135(),
													TotalRuntimeBase = v179,
													Bounty = fn_1488(),
													KillCount = v180,
													RecentKills = tbl20,
												})
												break
											end
											break
										end
										break
									end
									getgenvRef6.AutoBountyEarned = v190
									gRAVITYUI2 = getgenvRef6.GRAVITYUI
									if gRAVITYUI2 and type(gRAVITYUI2.SetStats) == "function" then
										pcall(gRAVITYUI2.SetStats, {
											Earned = v190,
											TotalEarned = v177,
											Runtime = fn_2135(),
											TotalRuntimeBase = v179,
											Bounty = fn_1488(),
											KillCount = v180,
											RecentKills = tbl20,
										})
										break
									end
									break
								end
								fn_1586()
								getgenvRef6 = getgenv
								if getgenvRef6 then
									getgenvRef6 = getgenv()
									if type(getgenvRef6) ~= "table" then
										if getgenvRef6 then
											gRAVITYUI2 = getgenvRef6.GRAVITYUI
											if gRAVITYUI2 and type(gRAVITYUI2.SetStats) == "function" then
												pcall(gRAVITYUI2.SetStats, {
													Earned = v190,
													TotalEarned = v177,
													Runtime = fn_2135(),
													TotalRuntimeBase = v179,
													Bounty = fn_1488(),
													KillCount = v180,
													RecentKills = tbl20,
												})
												break
											end
											break
										end
										break
									end
									getgenvRef6.AutoBountyEarned = v190
									gRAVITYUI2 = getgenvRef6.GRAVITYUI
									if gRAVITYUI2 and type(gRAVITYUI2.SetStats) == "function" then
										pcall(gRAVITYUI2.SetStats, {
											Earned = v190,
											TotalEarned = v177,
											Runtime = fn_2135(),
											TotalRuntimeBase = v179,
											Bounty = fn_1488(),
											KillCount = v180,
											RecentKills = tbl20,
										})
										break
									end
									break
								end
								if type(getgenvRef6) ~= "table" then
									if getgenvRef6 then
										gRAVITYUI2 = getgenvRef6.GRAVITYUI
										if gRAVITYUI2 and type(gRAVITYUI2.SetStats) == "function" then
											pcall(gRAVITYUI2.SetStats, {
												Earned = v190,
												TotalEarned = v177,
												Runtime = fn_2135(),
												TotalRuntimeBase = v179,
												Bounty = fn_1488(),
												KillCount = v180,
												RecentKills = tbl20,
											})
											break
										end
										break
									end
									break
								end
								getgenvRef6.AutoBountyEarned = v190
								gRAVITYUI2 = getgenvRef6.GRAVITYUI
								if gRAVITYUI2 and type(gRAVITYUI2.SetStats) == "function" then
									pcall(gRAVITYUI2.SetStats, {
										Earned = v190,
										TotalEarned = v177,
										Runtime = fn_2135(),
										TotalRuntimeBase = v179,
										Bounty = fn_1488(),
										KillCount = v180,
										RecentKills = tbl20,
									})
									break
								end
								break
							end
						end
					end
					return
				end)
			end
			pcall(function()
				local PlayerGui3
				if type(gethui) ~= "function" then
					PlayerGui3 = nil
				else
					local v222, v223 = pcall(gethui)
					local v224 = nil
					if v222 then
						PlayerGui3 = v223
					else
						PlayerGui3 = v224
					end
				end
				if not PlayerGui3 then
					pcall(function()
						PlayerGui3 = game:GetService("CoreGui")
						return
					end)
				end
				if not PlayerGui3 then
					PlayerGui3 = M.localPlayer:FindFirstChild("PlayerGui")
				end
				if PlayerGui3 then
					local AutoBountyInfoPanel = PlayerGui3:FindFirstChild("AutoBountyInfoPanel")
					if AutoBountyInfoPanel then
						AutoBountyInfoPanel:Destroy()
					end
				end
				return
			end)
			local function fn_2001(arg111)
				local floor2 = math.floor
				local tonumberResult19 = tonumber(arg111)
				if not tonumberResult19 then
					tonumberResult19 = 0
				end
				local tostringResult = tostring(floor2(tonumberResult19))
				local v225 = ""
				if not (tostringResult:sub(1, 1) ~= "-") then
					tostringResult = tostringResult:sub(2)
					v225 = "-"
				end
				return v225 .. tostringResult:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
			end
			local v226 = 454245174
			local function fn_1533(arg112)
				local tonumberResult20 = tonumber(arg112)
				if not tonumberResult20 then
					tonumberResult20 = 0
				end
				if not (1000000000 <= math.abs(tonumberResult20)) then
					if not (1000000 <= math.abs(tonumberResult20)) then
						if not (1000 <= math.abs(tonumberResult20)) then
							local tostringRef2 = tostring
							if not (v226 ~= 198544417) then
								v226 = bit32.bxor(v226, 767286897)
							end
							return tostringRef2(math.floor(tonumberResult20))
						end
						return string.format("%.1fK", tonumberResult20 / 1000)
					end
					return string.format("%.2fM", tonumberResult20 / 1000000)
				end
				return string.format("%.2fB", tonumberResult20 / 1000000000)
			end
			v226 = 35572614
			local function fn_2091(arg113)
				if not (M.tbl4.WebhookEnabled ~= true) then
					local tostringRef3 = tostring
					local webhookUrl = M.tbl4.WebhookUrl
					if not webhookUrl then
						webhookUrl = ""
					end
					local v227 = tostringRef3(webhookUrl)
					if v227:match("^https://discord%.com/api/webhooks/") or v227:match("^https://discordapp%.com/api/webhooks/") then
						local HttpService = game:GetService("HttpService")
						local request_
						if syn then
							request_ = syn.request
							if not request_ then
								request_ = request
								if not request_ then
									request_ = http_request
								end
							end
						else
							request_ = request
							if not request_ then
								request_ = http_request
							end
						end
						if type(request_) ~= "function" then
							warn("[GRAVITY Webhook] Executor HTTP request function is unavailable")
							return false
						end
						local tbl27 = {
							arrowName = "<a:arrowhite:1507438139801735189>",
							pinkArrow = "<a:pinkarrow:1514359136471482388>",
							wing1 = "<a:p_wing03:1540688176253771846>",
							wing2 = "<a:p_wing04:1540688262421680130>",
							happy = "<a:Happy:1333814546946588712>",
							pepo = "<a:PepoDanceLS:1544455843855208518>",
							warning = "<:warning_1:1525414587514617946>",
							heartViwa = "<a:Heart_viwa:1467895872791646300>",
							hearts = "<a:Heartsss:1474708031307780096>",
							beli = "<a:money:1481836978571055174>",
							fragments = "<:Fragments:1523292585127448576>",
							mythical = "<:MythicScroll:1168527646867607625>",
							legendary = "<:LegendScroll:1168527616312094811>",
							foolsgold = "<a:9040goldnitro:1413550873354834051>",
							terror = "<:blurryeyes:1372835227256492042>",
							levheart = "<a:DropletHeart:1515188697388154941>",
							levscale = "<:frozen_ice:1528361431563501658>",
							time = "<a:Time:1525744702866067486>",
							bribe = "<a:money_logo:1512768917351694337>",
							players = "<a:white_arroww:1537868864975675523>",
						}
						local name2, tostringRef4, selectTeam
						if M.localPlayer.Team then
							name2 = M.localPlayer.Team.Name
							if not name2 then
								tostringRef4 = tostring
								selectTeam = M.tbl4.SelectTeam
								if not selectTeam then
									selectTeam = "Unknown"
								end
								name2 = tostringRef4(selectTeam)
							end
						else
							tostringRef4 = tostring
							selectTeam = M.tbl4.SelectTeam
							if not selectTeam then
								selectTeam = "Unknown"
							end
							name2 = tostringRef4(selectTeam)
						end
						local v228, v229, v230, tbl28, flag17, v231, imageUrl, v232, tbl29
						if name2 ~= "Marines" then
							local max5 = math.max
							local v233 = fn_2135()
							local v234 = v178
							if not v234 then
								v234 = 0
							end
							v228 = max5(v233 - v234, 1)
							local tonumberResult21 = tonumber(v190)
							if not tonumberResult21 then
								tonumberResult21 = 0
							end
							v229 = tonumberResult21 / v228 * 3600
							v230 = fn_1488()
							tbl28 = {}
							for key25, value26 in ipairs(tbl20) do
								if not (5 < key25) then
									local tostringRef5 = tostring
									local name3 = value26.Name
									if not name3 then
										name3 = "Unknown"
									end
									tbl28[#tbl28 + 1] = string.format("%s **%d.** %s â¢ +%s", tbl27.pinkArrow, key25, tostringRef5(name3):gsub("[`*|]", ""), fn_1533(value26.Reward))
									continue
								end
								break
							end
							if not (#tbl28 ~= 0) then
								tbl28[1] = tbl27.warning .. " No bounty kills recorded this server"
							end
							flag17 = M.tbl4.HideWebhookUsername == true
							if flag17 then
								v231 = "||Hidden||"
							else
								v231 = "||" .. M.localPlayer.Name .. "||"
							end
							imageUrl = nil
							if not flag17 then
								local v235, v236 = pcall(request_, {
									Url = "https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=" .. tostring(M.localPlayer.UserId) .. "&size=420x420&format=Png&isCircular=false",
									Method = "GET",
									Headers = {Accept = "application/json"},
								})
								imageUrl = nil
								if v235 then
									imageUrl = nil
									if v236 then
										local body = v236.Body
										if not body then
											body = v236.body
										end
										local v237 = body
										imageUrl = nil
										if not (type(v237) ~= "string") then
											imageUrl = nil
											if v237 ~= "" then
												local pcallRef13 = pcall
												v232 = 19970968
												local function fn_2298()
													if v232 + 31177452 ~= 53286045 then
														v232 = bit32.bxor(v232, 2752004659)
													end
													return HttpService:JSONDecode(v237)
												end
												v232 = 22108593
												local v238, v239 = pcallRef13(fn_2298)
												imageUrl = nil
												if v238 then
													imageUrl = nil
													if not (type(v239) ~= "table") then
														imageUrl = nil
														if not (type(v239.data) ~= "table") then
															imageUrl = nil
															if v239.data[1] then
																imageUrl = nil
																if not (type(v239.data[1].imageUrl) ~= "string") then
																	imageUrl = v239.data[1].imageUrl
																end
															end
														end
													end
												end
											end
										end
									end
								end
							end
							tbl29 = {
								title = tbl27.wing1 .. "  GRAVITY Auto Bounty  " .. tbl27.wing2,
								description = tbl27.pinkArrow .. " **Server Summary**\n" .. tbl27.players .. " Left server â¢ `" .. tostring(#M.Players:GetPlayers()) .. "/12` players â¢ **" .. name2 .. "**",
								color = 16718362,
							}
						else
							local max6 = math.max
							local v240 = fn_2135()
							local v241 = v178
							if not v241 then
								v241 = 0
							end
							v228 = max6(v240 - v241, 1)
							local tonumberResult22 = tonumber(v190)
							if not tonumberResult22 then
								tonumberResult22 = 0
							end
							v229 = tonumberResult22 / v228 * 3600
							v230 = fn_1488()
							tbl28 = {}
							for key26, value27 in ipairs(tbl20) do
								if not (5 < key26) then
									local tostringRef6 = tostring
									local name4 = value27.Name
									if not name4 then
										name4 = "Unknown"
									end
									tbl28[#tbl28 + 1] = string.format("%s **%d.** %s â¢ +%s", tbl27.pinkArrow, key26, tostringRef6(name4):gsub("[`*|]", ""), fn_1533(value27.Reward))
									continue
								end
								break
							end
							if not (#tbl28 ~= 0) then
								tbl28[1] = tbl27.warning .. " No bounty kills recorded this server"
							end
							flag17 = M.tbl4.HideWebhookUsername == true
							if flag17 then
								v231 = "||Hidden||"
							else
								v231 = "||" .. M.localPlayer.Name .. "||"
							end
							imageUrl = nil
							if not flag17 then
								local v242, v243 = pcall(request_, {
									Url = "https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=" .. tostring(M.localPlayer.UserId) .. "&size=420x420&format=Png&isCircular=false",
									Method = "GET",
									Headers = {Accept = "application/json"},
								})
								imageUrl = nil
								if v242 then
									imageUrl = nil
									if v243 then
										local body2 = v243.Body
										if not body2 then
											body2 = v243.body
										end
										local v244 = body2
										imageUrl = nil
										if not (type(v244) ~= "string") then
											imageUrl = nil
											if v244 ~= "" then
												local pcallRef14 = pcall
												v232 = 19970968
												local function fn_22982()
													if v232 + 31177452 ~= 53286045 then
														v232 = bit32.bxor(v232, 2752004659)
													end
													return HttpService:JSONDecode(v244)
												end
												v232 = 22108593
												local v245, v246 = pcallRef14(fn_22982)
												imageUrl = nil
												if v245 then
													imageUrl = nil
													if not (type(v246) ~= "table") then
														imageUrl = nil
														if not (type(v246.data) ~= "table") then
															imageUrl = nil
															if v246.data[1] then
																imageUrl = nil
																if not (type(v246.data[1].imageUrl) ~= "string") then
																	imageUrl = v246.data[1].imageUrl
																end
															end
														end
													end
												end
											end
										end
									end
								end
							end
							tbl29 = {
								title = tbl27.wing1 .. "  GRAVITY Auto Bounty  " .. tbl27.wing2,
								description = tbl27.pinkArrow .. " **Server Summary**\n" .. tbl27.players .. " Left server â¢ `" .. tostring(#M.Players:GetPlayers()) .. "/12` players â¢ **Marines**",
								color = 2003199,
							}
						end
						local tbl30 = {}
						local tbl31 = {name = tbl27.beli .. " Earned This Server", value = "**+" .. fn_1533(v190) .. "**", inline = true}
						local tbl32 = {
							name = tbl27.time .. " Time In Server",
							value = "**" .. string.format("%02d:%02d:%02d", math.floor(v228 / 3600), math.floor(v228 / 60) % 60, math.floor(v228) % 60) .. "**",
							inline = true,
						}
						local tbl33 = {name = "â", value = "â", inline = true}
						local tbl34 = {name = tbl27.pepo .. " Kills", value = tostring(v180), inline = true}
						local tbl35 = {name = tbl27.bribe .. " Per Hour", value = "**" .. fn_1533(v229) .. "/h**", inline = true}
						local tbl36 = {name = "â", value = "â", inline = true}
						local tbl37 = {name = tbl27.heartViwa .. " Current Bounty"}
						local v247
						if v230 then
							v247 = fn_2001(v230)
							if not v247 then
								v247 = "Unknown"
							end
						else
							v247 = "Unknown"
						end
						tbl37.value = "**" .. v247 .. "**"
						tbl37.inline = true
						local tbl38 = {name = tbl27.warning .. " Hop Reason"}
						local tostringRef7 = tostring
						if not arg113 then
							arg113 = "Server hop"
						end
						tbl38.value = "**" .. tostringRef7(arg113):sub(1, 100) .. "**"
						tbl38.inline = true
						table.move({tbl31, tbl32, tbl33, tbl34, tbl35, tbl36, tbl37, tbl38, {name = "â", value = "â", inline = true}, {name = tbl27.pepo .. " Recent Kills", value = table.concat(tbl28, "\n"), inline = false}, {
							name = tbl27.players .. " All Servers",
							value = tbl27.bribe .. " Total earned **" .. fn_1533(v177) .. "**\n" .. tbl27.pepo .. " Total kills **" .. tostring(v180) .. "**\n" .. tbl27.time .. " Runtime **" .. string.format("%02d:%02d:%02d", math.floor(fn_2135() / 3600), math.floor(fn_2135() / 60) % 60, math.floor(fn_2135()) % 60) .. "**",
							inline = false,
						}, {name = tbl27.arrowName .. " Account", value = tbl27.arrowName .. " " .. v231, inline = false}}, 1, 12, 1, tbl30)
						tbl29.fields = tbl30
						tbl29.image = {url = "https://i.imgur.com/QhA0Mot.gif"}
						tbl29.footer = {text = tbl27.hearts .. " Previous server summary â¢ GRAVITY " .. tbl27.happy}
						tbl29.timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
						if imageUrl and not flag17 then
							tbl29.thumbnail = {url = imageUrl}
						end
						local v248, v249 = pcall(request_, {
							Url = v227,
							Method = "POST",
							Headers = {["Content-Type"] = "application/json"},
							Body = HttpService:JSONEncode({username = "GRAVITY Auto Bounty", embeds = {tbl29}}),
						})
						local warnRef, v250
						if v248 then
							if v249 then
								local statusCode = v249.StatusCode
								local status
								if statusCode then
									status = statusCode
								else
									statusCode = v249.Status
									if statusCode then
										status = statusCode
										if tonumber(status) and 400 <= tonumber(status) then
											warnRef = warn
											v250 = "[GRAVITY Webhook] Discord returned HTTP " .. tostring(status)
											warnRef(v250)
											return false
										end
										return true
									end
									statusCode = v249.statusCode
									if statusCode then
										status = statusCode
										if tonumber(status) and 400 <= tonumber(status) then
											warnRef = warn
											v250 = "[GRAVITY Webhook] Discord returned HTTP " .. tostring(status)
											warnRef(v250)
											return false
										end
										return true
									end
									status = v249.status
									if status then
										if tonumber(status) and 400 <= tonumber(status) then
											warnRef = warn
											v250 = "[GRAVITY Webhook] Discord returned HTTP " .. tostring(status)
											warnRef(v250)
											return false
										end
										return true
									end
									return true
								end
								if tonumber(status) and 400 <= tonumber(status) then
									warnRef = warn
									v250 = "[GRAVITY Webhook] Discord returned HTTP " .. tostring(status)
									warnRef(v250)
									return false
								end
							end
							return true
						else
							warnRef = warn
							v250 = "[GRAVITY Webhook] Request failed: " .. tostring(v249)
						end
						warnRef(v250)
						return false
					end
				end
				return false
			end
			task.spawn(function()
				while true do
					task.wait(30)
					pcall(fn_1586)
				end
			end)
			M.tbl19.GetRunTime = fn_2135
			M.tbl19.GetEarnedBounty = fn_1593
			local bxorResult2 = 505212482
			local function fn_1569()
				local tbl39 = {}
				if not (bxorResult2 + 336467767 ~= 175609501) then
					bxorResult2 = bit32.bxor(bxorResult2, 3139424437)
				end
				tbl39.Bounty = fn_1488()
				tbl39.Earned = fn_1593()
				tbl39.TotalEarned = v177
				tbl39.Runtime = fn_2135()
				tbl39.TotalRuntimeBase = v179
				tbl39.KillCount = v180
				tbl39.RecentKills = tbl20
				tbl39.Stay = M.tbl8:Elapsed()
				tbl39.StayLimit = M.tbl8:Limit()
				tbl39.Players = #M.Players:GetPlayers()
				return tbl39
			end
			bxorResult2 = bit32.bxor(505212482, bit32.bxor(arg101, 281293524))
			M.tbl19.GetStats = fn_1569
			M.tbl19.ResetAllServerTotals = fn_1168
			M.tbl19.SendWebhookSummary = fn_2091
			M.v166 = 164870538
			return 471996637
		end)(422028804)
		M.tbl40 = {List = nil, Fetching = false}
		M.fn_1750 = function(arg114)
			local __ServerBrowser = M.ReplicatedStorage:FindFirstChild("__ServerBrowser")
			if not __ServerBrowser then
				return nil
			end
			local tbl41 = {}
			local v251 = 0
			for i8 = 1, 100 do
				v251 = v251 + 1
				task.delay(i8 * 0.02, function()
					local v252, v253 = pcall(function()
						return __ServerBrowser:InvokeServer(i8)
					end)
					local v254 = v253
					if not v252 then
						local v255 = 0
						while true do
							task.wait(0.5)
							v255 = v255 + 1
							local v256
							v252, v256 = pcall(function()
								return __ServerBrowser:InvokeServer(i8)
							end)
							v254 = v256
							if v252 or v255 >= 2 then
								break
							end
						end
					end
					if v252 and type(v254) == "table" then
						for key27, value28 in pairs(v254) do
							if type(value28) ~= "table" then
								continue
							end
							local tbl42 = {}
							local tostringRef8 = tostring
							local region = value28.Region
							if not region then
								region = "Unknown"
							end
							tbl42.Region = tostringRef8(region)
							local tonumberResult23 = tonumber(value28.Count)
							if not tonumberResult23 then
								tonumberResult23 = 0
							end
							tbl42.Count = tonumberResult23
							local tonumberResult24 = tonumber(value28.Bounty)
							if not tonumberResult24 then
								tonumberResult24 = 0
							end
							tbl42.Bounty = tonumberResult24
							tbl41[key27] = tbl42
						end
					end
					v251 = v251 - 1
					return
				end)
			end
			local tickResult6 = tick()
			if not arg114 then
				arg114 = 20
			end
			local v257 = tickResult6 + arg114
			while not (not (0 < v251) or not (tick() < v257)) do
				task.wait(0.1)
			end
			return tbl41
		end
		M.fn_1601 = function()
			if not M.tbl40.List then
				if M.tbl40.Fetching then
					local v258 = tick() + 25
					while true do
						if M.tbl40.Fetching and tick() < v258 then
							task.wait(0.1)
							continue
						end
						break
					end
				else
					M.tbl40.Fetching = true
					local v259, v260 = pcall(M.fn_1750, 20)
					M.tbl40.Fetching = false
					if v259 and type(v260) == "table" and next(v260) then
						M.tbl40.List = v260
					end
				end
			end
			return M.tbl40.List
		end
		M.fn_399 = function(arg115)
			if arg115 then
				local tostringRef9 = tostring
				local serverRegion = M.tbl4.ServerRegion
				if not serverRegion then
					serverRegion = ""
				end
				local v261 = tostringRef9(serverRegion)
				if v261 ~= "" and v261 ~= M.fn_2318("Random") and v261 ~= "Random" then
					local tostringRef10 = tostring
					local region2 = arg115.Region
					if not region2 then
						region2 = ""
					end
					return tostringRef10(region2):lower():find(v261:lower(), 1, true) ~= nil
				end
				return true
			end
			return false
		end
		M.fn_2064 = function(arg116)
			if arg116 and M.fn_399(arg116) then
				local tonumberResult25 = tonumber(arg116.Count)
				if not tonumberResult25 then
					tonumberResult25 = 0
				end
				if not (tonumberResult25 < M.v158) and not (M.v159 < tonumberResult25) then
					local tonumberResult26 = tonumber(arg116.Bounty)
					if not tonumberResult26 then
						tonumberResult26 = 0
					end
					local flag18 = tonumberResult26 >= M.v162
					if flag18 then
						flag18 = tonumberResult26 <= M.v163
					end
					return flag18
				end
			end
			return false
		end
		M.fn_2145 = function(arg117)
			return M.fn_399(arg117)
		end
		M.fn_1181 = function(arg118, arg119)
			local tbl43 = {}
			if not (type(arg118) ~= "table") then
				for key28, value29 in pairs(arg118) do
					if key28 ~= game.JobId and arg119(value29) then
						table.insert(tbl43, {Job = key28, Region = value29.Region, Count = value29.Count, Bounty = value29.Bounty})
						continue
					end
				end
			end
			return tbl43
		end
		M.fn_912 = function(arg120)
			local v262 = M.fn_1181(arg120, M.fn_2064)
			if not (0 < #v262) then
				local v263 = M.fn_1181(arg120, M.fn_2145)
				if not (0 < #v263) then
					return nil, false
				end
				return v263[math.random(1, #v263)], true
			end
			return v262[math.random(1, #v262)], false
		end
		M.newResult3 = Vector3.new(923.213, 126.976, 32852.832)
		M.v264 = 0
		M.v265 = "idle"
		M.v266 = nil
		M.v267 = false
		M.v268 = false
		M.fn_705 = function()
			return M.v265 ~= "idle"
		end
		M.v269 = nil
		M.fn_1676 = function()
			if not M.v269 then
				local v270 = M.fn_1731(M.localPlayer)
				local tonumberResult27
				if v270 then
					tonumberResult27 = tonumber(v270.Position.Y)
					if not tonumberResult27 then
						tonumberResult27 = tonumber(M.v266)
						if not tonumberResult27 then
							tonumberResult27 = 0
						end
					end
				else
					tonumberResult27 = tonumber(M.v266)
					if not tonumberResult27 then
						tonumberResult27 = 0
					end
				end
				M.v266 = tonumberResult27
				M.v269 = task.spawn(function()
					while true do
						if M.fn_705() then
							local v271 = M.fn_1731(M.localPlayer)
							if v271 then
								local tonumberResult28 = tonumber(v271.Position.Y)
								if not tonumberResult28 then
									tonumberResult28 = tonumberResult27
								end
								if tonumberResult28 - tonumberResult27 < 1500 then
									M.fn_645(M.fn_417)
								else
									M.fn_463()
								end
							end
							task.wait(0.1)
							continue
						end
						break
					end
					M.fn_463()
					M.fn_1237()
					local character27 = M.localPlayer.Character
					if character27 then
						M.fn_2025(character27, false)
					end
					if not (M.v266 ~= tonumberResult27) then
						M.v266 = nil
					end
					M.v269 = nil
					return
				end)
			end
			return
		end
		M.v272 = false
		M.v273 = 0
		M.v274 = 0
		M.v275 = nil
		M.tbl19.QueueAutoReExecute = function()
			if M.v275 ~= game.JobId then
				local tbl44 = {
					"repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer",
					"task.wait(7)",
					"_G.GRAVITY_autobounty_Loaded = nil",
					"getgenv().AutoBountyMainLoaded = nil",
					"getgenv().AutoBountyMainReady = nil",
				}
				if M.v56 then
					tbl44[#tbl44 + 1] = "getgenv().AutoBountyResume = true"
					tbl44[#tbl44 + 1] = "getgenv().AutoBountyMinimizeOnResume = true"
				end
				local v276 = #tbl44 + 1
				local format2 = string.format
				local GetRunTimeResult
				if M.tbl19.GetRunTime then
					GetRunTimeResult = M.tbl19.GetRunTime()
					if not GetRunTimeResult then
						GetRunTimeResult = 0
					end
				else
					GetRunTimeResult = 0
				end
				tbl44[v276] = format2("getgenv().AutoBountyRunTime = %.0f", GetRunTimeResult)
				tbl44[#tbl44 + 1] = "loadstring(game:HttpGet(\"https://raw.githubusercontent.com/Dev-GravityHub/BloxFruits/refs/heads/main/AutoBounty.lua\"))()"
				local v277 = table.concat(tbl44, "\n") .. "\n"
				local v278, selectRef, pcallRef15, queue_on_teleport_
				if type(queue_on_teleport) ~= "function" then
					if type(queueonteleport) ~= "function" then
						local fluxusRef
						if type(syn) ~= "table" or type(syn.queue_on_teleport) ~= "function" then
							v278 = false
							if not (type(fluxus) ~= "table") then
								v278 = false
								if not (type(fluxus.queue_on_teleport) ~= "function") then
									selectRef = select
									pcallRef15 = pcall
									fluxusRef = fluxus
									queue_on_teleport_ = fluxusRef.queue_on_teleport
									v278 = selectRef(1, pcallRef15(queue_on_teleport_, v277))
								end
							end
						else
							selectRef = select
							pcallRef15 = pcall
							fluxusRef = syn
							queue_on_teleport_ = fluxusRef.queue_on_teleport
							v278 = selectRef(1, pcallRef15(queue_on_teleport_, v277))
						end
					else
						selectRef = select
						pcallRef15 = pcall
						queue_on_teleport_ = queueonteleport
						v278 = selectRef(1, pcallRef15(queue_on_teleport_, v277))
					end
				else
					selectRef = select
					pcallRef15 = pcall
					queue_on_teleport_ = queue_on_teleport
					v278 = selectRef(1, pcallRef15(queue_on_teleport_, v277))
				end
				if v278 then
					M.v275 = game.JobId
				end
				return v278
			end
			return true
		end
		M.fn_725 = function()
			M.v265 = "matching"
			task.spawn(function()
				local v279 = M.fn_912(M.fn_1601())
				if not v279 then
					M.tbl40.List = nil
					v279 = M.fn_912(M.fn_1601())
				end
				local v280 = v279
				if M.fn_705() then
					if not v280 then
						task.wait(3)
						M.v265 = "idle"
						M.v273 = tick() + 5
						M.v267 = false
						M.v268 = false
					elseif M.fn_2081() and not M.v267 then
						M.v265 = "preparing"
						M.v272 = true
					else
						local v281 = M.fn_1731(M.localPlayer)
						if M.v267 or M.v268 or not (M.v56 and v281) or (not ((v281.Position - M.newResult3).Magnitude <= 450) or M.v264 ~= 0 and not (tick() - M.v264 < 20)) then
							local __ServerBrowser2 = M.ReplicatedStorage:FindFirstChild("__ServerBrowser")
							if __ServerBrowser2 then
								if M.fn_705() and not (M.fn_2081() and not M.v267) and not (M.v64 and not M.tbl8.Armed and not M.v267) then
									pcall(M.tbl19.SendWebhookSummary, "Server hop")
									local pcallRef16 = pcall
									local v282 = 332404446
									local function fn_1893()
										local writefileRef = writefile
										local v283 = "GRAVITY_hop_minimize_" .. M.localPlayer.UserId .. ".txt"
										local tostringRef11 = tostring
										local v284 = table.pack(os.time())
										if not (v282 ~= 94656943) then
											v282 = bit32.bxor(v282, 4109224043)
										end
										writefileRef(v283, tostringRef11(table.unpack(v284, 1, v284.n)))
										return
									end
									v282 = 227498615
									pcallRef16(fn_1893)
									M.tbl19.QueueAutoReExecute()
									local pcallRef17 = pcall
									local v285 = 410822659
									local function fn_203()
										if v285 + 77170822 ~= 308683227 then
											v285 = bit32.bxor(v285, 648366687)
										end
										__ServerBrowser2:InvokeServer("teleport", v280.Job)
										return
									end
									v285 = 231512405
									if pcallRef17(fn_203) then
										M.v268 = false
										M.v267 = false
										task.wait(5)
										M.v268 = false
										M.v267 = false
										M.v265 = "idle"
									else
										M.v265 = "idle"
										M.v273 = tick() + 2
										M.v268 = false
										M.v267 = false
									end
								end
							else
								M.v268 = false
								M.v267 = false
								task.wait(5)
								M.v268 = false
								M.v267 = false
								M.v265 = "idle"
							end
						else
							M.v265 = "idle"
						end
					end
				end
				return
			end)
			return
		end
		M.fn_2152 = function()
			if not (M.fn_705() and not M.v268) then
				local flag19 = M.fn_1731(M.localPlayer)
				if flag19 then
					flag19 = (flag19.Position - M.newResult3).Magnitude <= 450
				end
				if M.v267 or M.v268 or not (M.v56 and flag19) or M.v264 ~= 0 and not (tick() - M.v264 < 20) then
					if M.v56 then
						local getgenvRef7 = getgenv
						if getgenvRef7 then
							getgenvRef7 = getgenv()
						end
						local gRAVITYUI3
						if type(getgenvRef7) ~= "table" then
							if getgenvRef7 then
								gRAVITYUI3 = getgenvRef7.GRAVITYUI
								if gRAVITYUI3 and type(gRAVITYUI3.SetOpen) == "function" then
									pcall(gRAVITYUI3.SetOpen, false)
								end
							end
						else
							getgenvRef7.AutoBountyMinimizeOnResume = true
							gRAVITYUI3 = getgenvRef7.GRAVITYUI
							if gRAVITYUI3 and type(gRAVITYUI3.SetOpen) == "function" then
								pcall(gRAVITYUI3.SetOpen, false)
							end
						end
					end
					M.v265 = "preparing"
					M.v266 = nil
					M.fn_1446()
					M.fn_1676()
					if M.fn_2081() and not M.v267 then
						M.v272 = true
					elseif M.v268 then
						M.v265 = "matching"
						M.fn_725()
					else
						M.v265 = "waiting"
						M.v274 = tick() + 5
					end
				end
			end
			return
		end
		task.spawn(function()
			while true do
				task.wait(0.2)
				if M.v265 ~= "waiting" then
					if M.v265 == "matching" and M.fn_2081() and not M.v267 then
						M.v265 = "preparing"
						M.v272 = true
						continue
					end
					local flag20 = M.v265 == "preparing"
					if flag20 then
						local v286 = M.fn_2081()
						flag20 = not v286
						if v286 then
							flag20 = M.v267
						end
					end
					if flag20 then
						M.v272 = false
						if M.v268 then
							M.v265 = "matching"
							M.fn_725()
							continue
						end
						local flag21 = M.v64
						if M.v64 then
							flag21 = not M.tbl8.Armed
						end
						if flag21 or not M.v56 then
							M.v265 = "idle"
							continue
						end
						M.v265 = "waiting"
						M.v274 = tick() + 5
						continue
					end
					continue
				else
					local v287 = M.fn_1731(M.localPlayer)
					local flag22 = M.v56
					if M.v56 then
						flag22 = v287
					end
					if flag22 then
						flag22 = (v287.Position - M.newResult3).Magnitude <= 450
						if flag22 then
							flag22 = M.v264 == 0
							if not flag22 then
								flag22 = tick() - M.v264 < 20
							end
						end
					end
					if flag22 then
						M.v265 = "idle"
						continue
					end
					if M.fn_2081() and not M.v267 then
						M.v265 = "preparing"
						M.v272 = true
						continue
					end
					if not (M.v274 <= tick()) then
						continue
					end
					M.fn_725()
					continue
				end
				M.v265 = "preparing"
				M.v272 = true
			end
		end)
		M.fn_1734 = function()
			M.tbl8.Armed = true
			if M.v64 then
				M.fn_1446()
			end
			return
		end
		task.spawn(function()
			while true do
				task.wait(0.5)
				if M.tbl8:Reached() then
					if not M.tbl8.Armed then
						M.fn_1734()
					end
					if M.fn_705() or not (M.v273 <= tick()) then
						continue
					end
					M.fn_2152()
					continue
				end
				if M.tbl8.Armed then
					M.tbl8.Armed = false
					continue
				end
			end
		end)
		M.v288 = 0
		M.v289 = nil
		M.fn_1358 = function()
			if not (M.fn_705() or M.v56 and M.tbl4.InfRange) then
				M.v288 = M.v288 + 1
				if not (M.v288 < 1) then
					M.v288 = 0
					M.v267 = true
					M.fn_645(M.fn_2152)
				end
			end
			return
		end
		M.fn_940 = function()
			local v290 = M.fn_1516(M.localPlayer)
			if v290 and v290 ~= M.v289 then
				M.v289 = v290
				v290.Died:Connect(M.fn_1358)
			end
			return
		end
		M.fn_940()
		task.spawn(function()
			local tickResult7 = tick()
			local v291 = nil
			while true do
				task.wait(1)
				if M.v56 then
					local v292 = M.fn_1731(M.localPlayer)
					if v292 then
						local position6 = v292.Position
						local flag23 = (position6 - M.newResult3).Magnitude <= 450
						local v293 = M.v65
						local flag24 = not v293
						if v293 then
							flag24 = not M.v65.Parent
						end
						if not flag24 then
							flag24 = (M.v65.Position - position6).Magnitude >= 120
						end
						local flag25 = not flag23
						if flag23 then
							flag25 = not flag24
						end
						if not flag25 then
							local flag26 = not v291
							if v291 then
								flag26 = (position6 - v291).Magnitude >= 5
							end
							if flag26 then
								tickResult7 = tick()
								v291 = position6
								continue
							end
							local flag27 = tick() - tickResult7 >= 12
							if flag27 then
								flag27 = M.v264 == 0
								if not flag27 then
									flag27 = tick() - M.v264 >= 35
								end
							end
							if flag27 then
								M.v264 = tick()
								tickResult7 = tick()
								local pcallRef18 = pcall
								local v294 = 461710274
								local function fn_1836()
									M.CommF_:InvokeServer("requestEntrance", Vector3.new(923.213, 126.976, 32852.832))
									if bit32.bxor(v294, 233172540) ~= 499337605 then
										v294 = bit32.bxor(v294, 3505355205)
									end
									return
								end
								v294 = 270968761
								if pcallRef18(fn_1836) and getgenv then
									local getgenvResult2 = getgenv()
									if getgenvResult2 then
										local gRAVITYUI4 = getgenvResult2.GRAVITYUI
										if gRAVITYUI4 and type(gRAVITYUI4.SetStatus) == "function" then
											pcall(gRAVITYUI4.SetStatus, "Hunting", "Recovering from Haunted Ship")
											continue
										end
										continue
									end
									continue
								end
								continue
							end
							continue
						end
						tickResult7 = tick()
						v291 = position6
						continue
					end
					tickResult7 = tick()
					v291 = nil
					continue
				end
				tickResult7 = tick()
				v291 = nil
			end
		end)
		M.localPlayer.CharacterAdded:Connect(function()
			M.v289 = nil
			task.wait(0.2)
			M.fn_940()
			return
		end)
		task.spawn(function()
			while true do
				task.wait(0.5)
				if M.fn_1516(M.localPlayer) ~= M.v289 then
					M.fn_940()
					continue
				end
			end
		end)
		task.spawn(function()
			while true do
				task.wait(1)
				if M.tbl4.AutoEnablePVP then
					pcall(function()
						M.CommF_:InvokeServer("EnablePvp")
						return
					end)
					continue
				end
			end
		end)
		task.spawn(function()
			while true do
				task.wait(2)
				if M.tbl4.AutoHaki then
					local character28 = M.localPlayer.Character
					if character28 and not character28:FindFirstChild("HasBuso") then
						pcall(function()
							M.CommF_:InvokeServer("Buso")
							return
						end)
						continue
					end
					continue
				end
			end
		end)
		M.v295 = 431108926
		(function(arg121)
			local v296 = 221427720
			local function fn_426()
				if not (bit32.bxor(v296, 513679115) ~= 431782228) then
					v296 = bit32.bxor(v296, 1840972131)
				end
				local character29 = M.localPlayer.Character
				if character29 and character29.Parent then
					local Humanoid15 = character29:FindFirstChildOfClass("Humanoid")
					if Humanoid15 and not (Humanoid15.Health <= 0) then
						return character29
					end
				end
				return nil
			end
			local v297 = 308699963
			local function fn_1311()
				local KenActive = M.localPlayer:GetAttribute("KenActive")
				if KenActive ~= nil then
					return KenActive == true
				end
				local Lighting = game:GetService("Lighting")
				if v297 ~= 187557672 then
					v297 = bit32.bxor(v297, 2284804321)
				end
				local Blur = Lighting:FindFirstChild("Blur")
				if Blur and Blur.Enabled then
					return true
				end
				return false
			end
			local function fn_205()
				local e = Enum.KeyCode.E
				M.VirtualInputManager:SendKeyEvent(true, e, false, game)
				task.wait(0.1)
				M.VirtualInputManager:SendKeyEvent(false, e, false, game)
				return
			end
			local v298 = 0
			local v299 = 0
			local v300 = 0
			local v301 = 0
			local v302 = false
			local v303 = nil
			local bxorResult3 = 610586
			v296 = 223096024
			local function fn_795()
				if not v302 then
					local Remotes = M.ReplicatedStorage:FindFirstChild("Remotes")
					if Remotes then
						Remotes = Remotes:FindFirstChild("DisableKen")
					end
					if Remotes then
						v302 = true
						local pcallRef19 = pcall
						if bit32.bxor(bxorResult3, 71774525) ~= 30218081 then
							bxorResult3 = bit32.bxor(bxorResult3, 2980319245)
						end
						pcallRef19(function()
							Remotes.OnClientEvent:Connect(function()
								v301 = os.clock() + 5.5
								return
							end)
							return
						end)
					end
				end
				return
			end
			bxorResult3 = bit32.bxor(610586, bit32.bxor(arg121, 125000139))
			local v304 = 188408200
			v297 = 187557672
			local function fn_630()
				if M.tbl4.AutoKen then
					fn_795()
					local v305 = fn_426()
					local clockResult5 = os.clock()
					if v305 then
						if fn_1311() then
							v298 = 0
							v299 = 0
							v300 = 0
							v303 = "on"
						elseif v305:FindFirstChild("KenDisabled") then
							v298 = 0
							v299 = 0
							v300 = 0
							v303 = "blocked"
						elseif not (clockResult5 < v301) then
							if v298 <= clockResult5 then
								if not (not (0 < v300) or not (1 <= clockResult5 - v300)) then
									v299 = v299 + 1
								end
								v300 = 0
								local v306
								if 3 <= v299 then
									v303 = "fail"
									v299 = 0
									v306 = clockResult5 + 20
								else
									v303 = "trying"
									fn_205()
									v300 = os.clock()
									v306 = os.clock() + 1.2
								end
								v298 = v306
							else
								v303 = "wait"
							end
						else
							v303 = "locked"
						end
					else
						v298 = 0
						v299 = 0
						v300 = 0
						v303 = "no_char"
					end
				else
					v298 = 0
					v299 = 0
					v300 = 0
					v303 = "off"
				end
				return v303
			end
			local spawn3 = task.spawn
			v304 = 151302782
			spawn3(function()
				while true do
					task.wait(0.5)
					pcall(fn_630)
				end
			end)
			M.v295 = bit32.bxor(arg121, 457317810)
			return
		end)(49294989)
		task.spawn(function()
			while true do
				task.wait(2)
				local team7 = M.localPlayer.Team
				if team7 and team7.Name == M.tbl4.SelectTeam then
					continue
				end
				M.fn_1002(M.tbl4.SelectTeam)
			end
		end)
		M.v307 = 341468597
		(function(arg122)
			local v308 = 80357063
			local function fn_966(arg123, arg124, arg125, arg126)
				if arg123 and arg123 ~= arg126 then
					if not (bit32.bxor(v308, 34454515) ~= 456273128) then
						v308 = bit32.bxor(v308, 574427581)
					end
					local magnitude4 = (arg123.Position - arg124).Magnitude
					if arg125 and not (magnitude4 < arg125) then
						return arg125
					end
					return magnitude4
				end
				return arg125
			end
			local bxorResult4 = 73047383
			v308 = 444712172
			local function fn_1425(arg127)
				local v309 = M.fn_1731(M.localPlayer)
				if v309 then
					local position7 = v309.Position
					local v310 = M.v64
					local v311
					if bxorResult4 ~= 510278198 then
						v311 = nil
					else
						bxorResult4 = bit32.bxor(bxorResult4, 4003549157)
						v311 = nil
					end
					if v310 then
						v311 = nil
						if M.v64 ~= M.localPlayer then
							v311 = fn_966(M.fn_1731(M.v64), position7, nil, v309)
						end
					end
					if v311 and arg127 and not (arg127 < v311) then
						if arg127 and v311 <= arg127 then
							return v311
						end
					else
						for key29, value30 in ipairs(M.Players:GetPlayers()) do
							if value30 ~= M.localPlayer then
								local v312 = M.fn_1516(value30)
								if v312 and 0 < v312.Health then
									v311 = fn_966(M.fn_1731(value30), position7, v311, v309)
									continue
								end
								continue
							end
						end
						if v311 then
							if arg127 and v311 <= arg127 then
								return v311
							end
							M.Workspace:FindFirstChild("Enemies")
							return nil, 2703589736
						end
					end
					M.Workspace:FindFirstChild("Enemies")
					return nil, 2703589736
				end
				return nil
			end
			local function fn_454()
				local character30 = M.localPlayer.Character
				if character30 then
					local Humanoid16 = character30:FindFirstChildOfClass("Humanoid")
					if Humanoid16 and not (Humanoid16.Health <= 0) then
						local RaceTransformed = character30:FindFirstChild("RaceTransformed")
						if RaceTransformed and RaceTransformed.Value then
							return false
						end
						return true
					end
				end
				return false
			end
			bxorResult4 = bit32.bxor(73047383, bit32.bxor(arg122, 104706503))
			local v313 = 183142525
			local function fn_900()
				local v314 = M.fn_1731(M.localPlayer)
				if v314 and M.v64 and M.v64 ~= M.localPlayer then
					local v315 = M.fn_1731(M.v64)
					if v315 and (v315.Position - v314.Position).Magnitude <= 150 then
						return true
					end
				end
				if bit32.bxor(v313, 60354073) == 433793896 then
					v313 = bit32.bxor(v313, 1978907765)
				end
				local v316 = fn_1425(150)
				local flag28 = v316 ~= nil
				if flag28 then
					flag28 = v316 <= 150
				end
				return flag28
			end
			local v317 = 0
			local v318 = 208920522
			v313 = 468506284
			local function fn_693()
				if M.tbl4.AutoV3 then
					if M.fn_1731(M.localPlayer) then
						if fn_454() then
							local tickResult8 = tick()
							if not (bit32.bxor(v318, 362604444) ~= 368294236) then
								v318 = bit32.bxor(v318, 3727314925)
							end
							if not (tickResult8 < v317) then
								if fn_900() then
									pcall(function()
										M.CommE:FireServer("ActivateAbility")
										return
									end)
									v317 = tick() + 1.5
									return "fired"
								end
								return "no_enemy"
							end
							return "wait"
						end
						return "busy"
					end
					return "no_char"
				end
				return "off"
			end
			local taskRef = task
			v318 = 470916620
			taskRef.spawn(function()
				while not M.fn_1731(M.localPlayer) do
					task.wait(0.5)
				end
				while true do
					task.wait(0.5)
					pcall(fn_693)
				end
			end)
			M.v307 = bit32.bxor(arg122, 232522557)
			return
		end)(428238473)
		M.v319 = 0
		task.spawn(function()
			while true do
				task.wait(0.5)
				if M.tbl4.AutoV4 and M.v56 and not (M.v268 or tick() < M.v319) then
					local character31 = M.localPlayer.Character
					local v320, character32, Humanoid17
					if character31 then
						local RaceTransformed2 = character31:FindFirstChild("RaceTransformed")
						if RaceTransformed2 and RaceTransformed2.Value == true then
							v320 = tick() + 2
						else
							character32 = M.localPlayer.Character
							if character32 then
								Humanoid17 = character32:FindFirstChildOfClass("Humanoid")
								if Humanoid17 and 0 < Humanoid17.Health then
									pcall(function()
										M.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Y, false, game)
										task.wait(0.05)
										M.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Y, false, game)
										return
									end)
									v320 = tick() + 0.75
								else
									v320 = tick() + 1
								end
							else
								v320 = tick() + 1
							end
						end
					else
						character32 = M.localPlayer.Character
						if character32 then
							Humanoid17 = character32:FindFirstChildOfClass("Humanoid")
							if Humanoid17 and 0 < Humanoid17.Health then
								pcall(function()
									M.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Y, false, game)
									task.wait(0.05)
									M.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Y, false, game)
									return
								end)
								v320 = tick() + 0.75
							else
								v320 = tick() + 1
							end
						else
							v320 = tick() + 1
						end
					end
					M.v319 = v320
					continue
				end
			end
		end)
		M.fn_330 = function(arg128)
			local character33 = M.localPlayer.Character
			if character33 then
				local HumanoidRootPart15 = character33:FindFirstChild("HumanoidRootPart")
				local Humanoid18 = character33:FindFirstChild("Humanoid")
				if HumanoidRootPart15 and Humanoid18 and not (Humanoid18.Health <= 0) then
					local cFrame2 = HumanoidRootPart15.CFrame
					local safeGoalResult2 = M.tbl15:SafeGoal(cFrame2 - cFrame2.Position + arg128 + Vector3.new(0, HumanoidRootPart15.Size.Y * 1.5, 0), false)
					pcall(function()
						M.CommE:FireServer("Soru", cFrame2, safeGoalResult2, workspace:GetServerTimeNow(), math.random(1, 999999999))
						return
					end)
					return true
				end
			end
			return false
		end
		M.fn_2002 = function()
			if not (tick() - M.v75 < 10) then
				local v321 = M.v65
				local v322 = M.fn_1731(M.localPlayer)
				if v321 and v321.Parent and (v322 and not (900 < (v321.Position - v322.Position).Magnitude)) and M.fn_330((v321.CFrame * CFrame.new(0, 0, 3)).Position) then
					M.v75 = tick()
				end
			end
			return
		end
		task.spawn(function()
			while true do
				task.wait(1)
				if M.tbl4.AutoSoru and M.v56 and not M.v268 then
					M.fn_645(M.fn_2002)
					continue
				end
			end
		end)
		M.v323 = nil
		M.v324 = nil
		M.v325 = false
		M.fn_2219 = function()
			M.v74 = false
			M.v323 = nil
			M.v325 = false
			if M.v324 then
				pcall(function()
					M.v324:Cancel()
					return
				end)
				M.v324 = nil
			end
			return
		end
		M.fn_551 = function()
			M.fn_463()
			M.fn_1237()
			local character34 = M.localPlayer.Character
			if character34 then
				pcall(M.fn_2025, character34, false)
			end
			return
		end
		M.fn_1843 = function(arg129)
			task.spawn(function()
				while true do
					if M.v74 and not M.v268 and M.v56 then
						local character35 = M.localPlayer.Character
						if character35 then
							local Humanoid19 = character35:FindFirstChildOfClass("Humanoid")
							if Humanoid19 and (not (Humanoid19.Health <= 0) and character35:FindFirstChild("HumanoidRootPart")) then
								pcall(M.tbl.GTP.prepare)
								if M.tbl.GravityFEnabled and tick() >= M.tbl.GravityFTeamReadyAt and M.tbl.GTP.fReady() then
									local v326 = false
									local pcallRef20 = pcall
									local v327 = 460044687
									local function fn_200()
										local gTP2 = M.tbl.GTP
										if not (v327 ~= 155239923) then
											v327 = bit32.bxor(v327, 3997999513)
										end
										return gTP2.runFSequence(function()
											return arg129
										end, function()
											local v328 = M.v74
											local flag29 = not v328
											if v328 then
												flag29 = M.v268
												if not M.v268 then
													flag29 = not M.v56
												end
											end
											return flag29
										end, function()
											v326 = true
											M.v325 = true
											M.fn_463()
											return
										end)
									end
									v327 = 382309588
									local v329, v330 = pcallRef20(fn_200)
									if v326 or v329 and v330 == true then
										M.v325 = true
										M.fn_463()
										break
									end
								end
								local v331 = M.fn_1731(M.localPlayer)
								if v331 then
									M.fn_2282(v331.Position + Vector3.new(0, 150, 0))
								end
								task.wait(0.08)
								continue
							end
							break
						end
						break
					end
					break
				end
				return
			end)
			return
		end
		M.fn_2324 = function()
			local character36 = M.localPlayer.Character
			if character36 then
				local Humanoid20 = character36:FindFirstChildOfClass("Humanoid")
				local HumanoidRootPart16 = character36:FindFirstChild("HumanoidRootPart")
				if Humanoid20 and HumanoidRootPart16 and not (Humanoid20.Health <= 0) then
					M.fn_2025(character36, true)
					local v332 = M.v64
					if M.v64 then
						v332 = M.fn_1731(M.v64)
					end
					local position8
					if v332 then
						position8 = v332.Position
						if not position8 then
							position8 = HumanoidRootPart16.Position
						end
					else
						position8 = HumanoidRootPart16.Position
					end
					local newResult4 = Vector3.new(position8.X, M.tbl.FLEE_SKY_Y, position8.Z)
					M.fn_2282(HumanoidRootPart16.Position + Vector3.new(0, 150, 0))
					M.fn_1843(newResult4)
				end
			end
			return
		end
		task.spawn(function()
			while true do
				task.wait(0.1)
				local flag30 = M.v268
				if not M.v268 then
					flag30 = not M.tbl4.AutoFlee
				end
				local v333
				if flag30 or not M.v56 or M.tbl4.InfRange then
					if M.v74 then
						M.fn_551()
					end
					v333 = M.fn_2219
				else
					local v334 = M.fn_1516(M.localPlayer)
					local v335 = M.fn_1731(M.localPlayer)
					local flag31 = not v334
					if v334 then
						flag31 = v334.Health <= 0
					end
					if flag31 then
						if M.v74 then
							M.fn_551()
						end
						M.fn_2219()
						continue
					end
					if v335 then
						local v336
						if not (v334.Health / v334.MaxHealth * 100 <= M.tbl4.AutoFleeHP) then
							if M.v74 then
								M.fn_551()
								local v337 = M.v323
								M.fn_2219()
								if v337 then
									local pcallRef21 = pcall
									v336 = 37628443
									local function fn_700()
										local v338 = table.pack(M.tbl15:Speed())
										if not (bit32.bxor(v336, 127490866) ~= 492830509) then
											v336 = bit32.bxor(v336, 4092695641)
										end
										M.fn_1367(v337, table.unpack(v338, 1, v338.n))
										return
									end
									v336 = 193035820
									pcallRef21(fn_700)
									continue
								end
								continue
							end
							continue
						end
						if M.v74 then
							if M.v325 then
								local pcallRef22 = pcall
								v336 = 50625761
								local function fn_578()
									local v339 = M.fn_1731(M.localPlayer)
									if v339 then
										v339.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
										if not (v336 + 479790610 ~= 66234865) then
											v336 = bit32.bxor(v336, 1998518449)
										end
										v339.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
										M.fn_463()
									end
									return
								end
								v336 = 178105465
								pcallRef22(fn_578)
								continue
							end
							continue
						end
						M.v74 = true
						M.v323 = v335.CFrame
						M.fn_231()
						v333 = M.fn_2324
						v333()
						continue
					end
					continue
				end
				v333()
			end
		end)
		M.fn_734 = function()
			local PlayerGui4 = M.localPlayer:FindFirstChild("PlayerGui")
			if PlayerGui4 then
				PlayerGui4 = PlayerGui4:FindFirstChild("Main")
				if PlayerGui4 then
					PlayerGui4 = PlayerGui4:FindFirstChild("Skills")
				end
			end
			return PlayerGui4
		end
		M.fn_1324 = function(arg130)
			local swordSkills
			if arg130 ~= "Blox Fruit" then
				local tbl45
				if M.tbl4.V4Only[arg130] then
					local character37 = M.localPlayer.Character
					if character37 then
						local RaceTransformed3 = character37:FindFirstChild("RaceTransformed")
						if RaceTransformed3 and RaceTransformed3.Value == true then
							if arg130 ~= "Melee" then
								if arg130 ~= "Sword" then
									if arg130 ~= "Gun" then
										tbl45 = {}
									else
										tbl45 = M.tbl4.GunSkills
										if not tbl45 then
											tbl45 = {}
										end
									end
									return tbl45
								end
								swordSkills = M.tbl4.SwordSkills
							else
								swordSkills = M.tbl4.MeleeSkills
							end
							if not swordSkills then
								swordSkills = {}
							end
							return swordSkills
						end
						swordSkills = {}
						return swordSkills
					end
					swordSkills = {}
					return swordSkills
				end
				if arg130 ~= "Melee" then
					if arg130 ~= "Sword" then
						if arg130 ~= "Gun" then
							tbl45 = {}
						else
							tbl45 = M.tbl4.GunSkills
							if not tbl45 then
								tbl45 = {}
							end
						end
						return tbl45
					end
					swordSkills = M.tbl4.SwordSkills
				else
					swordSkills = M.tbl4.MeleeSkills
				end
				if not swordSkills then
					swordSkills = {}
				end
			else
				local tbl46 = {}
				local ipairsRef2 = ipairs
				local fruitSkills = M.tbl4.FruitSkills
				if not fruitSkills then
					fruitSkills = {}
				end
				for key30, value31 in ipairsRef2(fruitSkills) do
					tbl46[#tbl46 + 1] = value31
				end
				if M.tbl.GravityFEnabled and not table.find(tbl46, "F") then
					tbl46[#tbl46 + 1] = "F"
				end
				if M.tbl4.V4Only["Blox Fruit"] then
					local character38 = M.localPlayer.Character
					if character38 then
						local RaceTransformed4 = character38:FindFirstChild("RaceTransformed")
						if RaceTransformed4 and RaceTransformed4.Value == true then
							return tbl46
						end
					end
					if M.tbl.GravityFEnabled then
						return tbl46
					end
					swordSkills = {}
					return swordSkills
				end
				return tbl46
			end
			return swordSkills
		end
		M.fn_358 = function(arg131, arg132)
			local v340 = M.tbl4.Hold[arg131]
			if v340 and tonumber(v340[arg132]) then
				return v340[arg132]
			end
			return 0.1
		end
		M.fn_552 = function(arg133)
			local Cooldown2 = arg133:FindFirstChild("Cooldown")
			if Cooldown2 and Cooldown2.Visible then
				local flag32 = Cooldown2.AbsoluteSize.X <= 1
				if not flag32 then
					flag32 = Cooldown2.Size.X.Scale <= 0
					if flag32 then
						flag32 = Cooldown2.Size.X.Offset <= 1
					end
				end
				return flag32
			end
			return true
		end
		M.fn_1879 = function(arg134, arg135)
			local findFirstChildResult = arg134:FindFirstChild(arg135.Name, true)
			if findFirstChildResult then
				return findFirstChildResult
			end
			local character39 = M.localPlayer.Character
			local Backpack2 = M.localPlayer:FindFirstChild("Backpack")
			local v341, v342, v343 = ipairs(arg134:GetChildren())
			local v344 = nil
			for key31, value32 in v341, v342, v343 do
				local name5 = value32.Name
				local findFirstChildResult2
				if character39 then
					findFirstChildResult2 = character39:FindFirstChild(name5)
					if findFirstChildResult2 then
						if findFirstChildResult2:IsA("Tool") and findFirstChildResult2.ToolTip == arg135.ToolTip then
							return value32
						end
						if v344 or not (4 <= #name5) or not (string.find(arg135.Name, name5, 1, true) or string.find(name5, arg135.Name, 1, true)) then
							continue
						end
						v344 = value32
						continue
					end
					if Backpack2 then
						findFirstChildResult2 = Backpack2:FindFirstChild(name5)
						if findFirstChildResult2 then
							if findFirstChildResult2:IsA("Tool") and findFirstChildResult2.ToolTip == arg135.ToolTip then
								return value32
							end
							if v344 or not (4 <= #name5) or not (string.find(arg135.Name, name5, 1, true) or string.find(name5, arg135.Name, 1, true)) then
								continue
							end
							v344 = value32
							continue
						end
						if v344 or not (4 <= #name5) or not (string.find(arg135.Name, name5, 1, true) or string.find(name5, arg135.Name, 1, true)) then
							continue
						end
						v344 = value32
						continue
					end
				elseif Backpack2 then
					findFirstChildResult2 = Backpack2:FindFirstChild(name5)
					if findFirstChildResult2 then
						if findFirstChildResult2:IsA("Tool") and findFirstChildResult2.ToolTip == arg135.ToolTip then
							return value32
						end
						if v344 or not (4 <= #name5) or not (string.find(arg135.Name, name5, 1, true) or string.find(name5, arg135.Name, 1, true)) then
							continue
						end
						v344 = value32
						continue
					end
					if v344 or not (4 <= #name5) or not (string.find(arg135.Name, name5, 1, true) or string.find(name5, arg135.Name, 1, true)) then
						continue
					end
					v344 = value32
					continue
				end
				if v344 or not (4 <= #name5) or not (string.find(arg135.Name, name5, 1, true) or string.find(name5, arg135.Name, 1, true)) then
					continue
				end
				v344 = value32
			end
			return v344
		end
		M.tbl47 = {Gap = 12, Last = {}}
		M.fn_2375 = function(arg136, arg137)
			if arg137 then
				local v345 = M.fn_734()
				if v345 then
					local v346 = M.fn_1879(v345, arg137)
					if v346 then
						local tbl48 = {}
						local tickResult9 = tick()
						for key32, value33 in ipairs(M.fn_1324(arg136)) do
							local findFirstChildResult3 = v346:FindFirstChild(value33)
							if findFirstChildResult3 and findFirstChildResult3:IsA("GuiObject") then
								local Title = findFirstChildResult3:FindFirstChild("Title")
								if Title then
									Title = Title.Text
								end
								local findResult4
								if type(Title) == "string" then
									findResult4 = string.find(Title, "Transformation")
									if not findResult4 then
										findResult4 = string.find(findFirstChildResult3.Name, "Transformation")
									end
								else
									findResult4 = string.find(findFirstChildResult3.Name, "Transformation")
								end
								if findResult4 then
									local v347 = M.tbl47.Last[arg136 .. value33]
									if v347 == nil or tickResult9 - v347 >= M.tbl47.Gap then
										if M.fn_552(findFirstChildResult3) then
											if findResult4 then
												M.tbl47.Last[arg136 .. value33] = tickResult9
											end
											table.insert(tbl48, value33)
											continue
										end
										continue
									end
									continue
								end
								if M.fn_552(findFirstChildResult3) then
									if findResult4 then
										M.tbl47.Last[arg136 .. value33] = tickResult9
									end
									table.insert(tbl48, value33)
									continue
								end
								continue
							end
						end
						return tbl48
					end
					return "prep"
				end
				return nil
			end
			return nil
		end
		M.fn_1498 = function(arg138, arg139)
			local v348 = Enum.KeyCode[string.upper(arg138)]
			if not v348 or not pcall(function()
				M.VirtualInputManager:SendKeyEvent(true, v348, false, game)
				return
			end) then
				return false
			end
			local wait = task.wait
			local clamp3 = math.clamp
			local tonumberResult29 = tonumber(arg139)
			if not tonumberResult29 then
				tonumberResult29 = 0.1
			end
			wait(clamp3(tonumberResult29, 0.1, 1))
			pcall(function()
				M.VirtualInputManager:SendKeyEvent(false, v348, false, game)
				return
			end)
			return true
		end
		M.v349 = 0
		M.v350 = 0
		M.fn_1025 = function(arg140, arg141, arg142)
			if M.v56 and not M.v268 and table.find(M.fn_1324(arg140), arg141) then
				local v351 = M.v65
				if v351 and v351.Parent then
					local v352 = M.fn_358(arg140, arg141)
					M.v349 = M.v349 + 1
					local v353 = M.v349
					M.v350 = tick()
					M.fn_1596("skill", v352 + 0.12)
					M.tbl11.Part = v351
					M.tbl11.Pos = v351.CFrame
					M.fn_907()
					local v354 = M.fn_1498(arg141, v352)
					task.delay(0.35, function()
						if not (M.v349 ~= v353) then
							M.tbl11.Pos = nil
							M.tbl11.Part = nil
						end
						return
					end)
					return v354
				end
			end
			return false
		end
		M.tbl49 = {Index = 0}
		M.fn_857 = function()
			local skillOrder
			if M.tbl4.UseSkillCombo then
				skillOrder = M.tbl4.SkillOrder
				if not skillOrder then
					skillOrder = {}
				end
			else
				skillOrder = {}
			end
			local tbl50
			if type(skillOrder) ~= "table" then
				tbl50 = {}
			else
				tbl50 = table.clone(skillOrder)
			end
			if not (#tbl50 ~= 0) then
				tbl50 = {}
				for key33, value34 in ipairs({
					{"Melee", M.tbl4.MeleeSkills},
					{"Sword", M.tbl4.SwordSkills},
					{"Blox Fruit", M.tbl4.FruitSkills},
					{"Gun", M.tbl4.GunSkills},
				}) do
					if type(value34[2]) ~= "table" then
						continue
					end
					for key34, value35 in ipairs(value34[2]) do
						tbl50[#tbl50 + 1] = value34[1] .. ":" .. tostring(value35)
					end
				end
			end
			if #tbl50 ~= 0 then
				for i9 = 1, #tbl50 do
					local v355 = (M.tbl49.Index + i9 - 1) % #tbl50 + 1
					local v356, v357 = tostring(tbl50[v355]):match("^(.-):([%a])$")
					local upperResult
					if v357 then
						upperResult = string.upper(v357)
					else
						upperResult = nil
					end
					if v356 and upperResult and table.find(M.fn_1324(v356), upperResult) then
						local v358 = M.fn_1251(v356)
						if v358 then
							return v356, upperResult, v358, v355
						end
						continue
					end
				end
				return nil
			end
			return nil
		end
		M.fn_674 = function()
			if not (M.tbl.GravityFEnabled and M.tbl.FSequenceRunning) then
				local v359 = M.v65
				local v360 = M.fn_1731(M.localPlayer)
				if v359 and v359.Parent and v360 then
					local v361, v362, v363, v364, v365, v366, v367, count
					if M.tbl.GravityFEnabled then
						if not (240 < (v359.Position - v360.Position).Magnitude) then
							v361 = M.v64
							v362, v363, v364, v365 = M.fn_857()
							if v362 and v364 then
								M.fn_1596("skill-prep", 0.4)
								if M.fn_926(v364) then
									v366 = M.fn_2375(v362, v364)
									v367 = 0
									if not (v366 ~= "prep") then
										while true do
											task.wait(0.05)
											v366 = M.fn_2375(v362, v364)
											v367 = v367 + 1
											if v366 ~= "prep" or not (v367 < 4) then
												break
											end
										end
									end
									if v366 ~= "prep" and v366 and table.find(v366, v363) then
										if M.v56 and not M.v268 and not (M.v64 ~= v361 or not M.v65) and (M.v65.Parent and M.fn_1025(v362, v363, v364)) then
											M.tbl49.Index = v365
										end
									else
										while true do
											if M.tbl4.UseSkillCombo then
												count = #M.tbl4.SkillOrder
												if count ~= 0 then
													return
												end
												if count == -1 then
													continue
												end
												break
											end
											break
										end
										M.tbl49.Index = v365
									end
								else
									if not (M.tbl4.UseSkillCombo and #M.tbl4.SkillOrder ~= 0) then
										M.tbl49.Index = v365
									end
								end
							end
						end
					elseif not (120 < (v359.Position - v360.Position).Magnitude) then
						v361 = M.v64
						v362, v363, v364, v365 = M.fn_857()
						if v362 and v364 then
							M.fn_1596("skill-prep", 0.4)
							if M.fn_926(v364) then
								v366 = M.fn_2375(v362, v364)
								v367 = 0
								if not (v366 ~= "prep") then
									while true do
										task.wait(0.05)
										v366 = M.fn_2375(v362, v364)
										v367 = v367 + 1
										if v366 ~= "prep" or not (v367 < 4) then
											break
										end
									end
								end
								if v366 ~= "prep" and v366 and table.find(v366, v363) then
									if M.v56 and not M.v268 and not (M.v64 ~= v361 or not M.v65) and (M.v65.Parent and M.fn_1025(v362, v363, v364)) then
										M.tbl49.Index = v365
									end
								else
									while true do
										if M.tbl4.UseSkillCombo then
											count = #M.tbl4.SkillOrder
											if count ~= 0 then
												return
											end
											if count == -1 then
												continue
											end
											break
										end
										break
									end
									M.tbl49.Index = v365
								end
							else
								if not (M.tbl4.UseSkillCombo and #M.tbl4.SkillOrder ~= 0) then
									M.tbl49.Index = v365
								end
							end
						end
					end
				end
			end
			return
		end
		M.fn_438 = function()
			if not M.v94 then
				M.v94 = task.spawn(function()
					while true do
						if M.v56 and not M.v268 then
							M.fn_645(M.fn_674)
						end
						task.wait(0.1)
					end
				end)
			end
			return
		end
		task.spawn(function()
			while true do
				task.wait(0.5)
				if M.tbl.GravityFEnabled then
					M.tbl4.HoldWeapon = "Blox Fruit"
				end
				if M.v56 and not M.tbl4.InfRange and not (not (M.v93 <= tick()) or M.fn_1697()) and 1.5 < tick() - M.v350 then
					local character40 = M.localPlayer.Character
					if character40 then
						local Tool = character40:FindFirstChildOfClass("Tool")
						local flag33 = not Tool
						if Tool then
							flag33 = Tool.ToolTip ~= M.tbl4.HoldWeapon
						end
						if flag33 then
							local v368 = M.fn_1251(M.tbl4.HoldWeapon)
							if v368 then
								M.fn_645(M.fn_926, v368)
								continue
							end
							continue
						end
						continue
					end
					continue
				end
			end
		end)
		M.tbl51 = {FoundRemote = nil, FoundRemoteId = nil}
		task.spawn(function()
			local function fn_753(arg143)
				if arg143:IsA("RemoteEvent") and arg143:GetAttribute("Id") then
					M.tbl51.FoundRemoteId = arg143:GetAttribute("Id")
					M.tbl51.FoundRemote = arg143
				end
				return
			end
			for key35, value36 in ipairs({
				M.ReplicatedStorage:FindFirstChild("Util"),
				M.ReplicatedStorage:FindFirstChild("Common"),
				M.ReplicatedStorage:FindFirstChild("Remotes"),
				M.ReplicatedStorage:FindFirstChild("Assets"),
				M.ReplicatedStorage:FindFirstChild("FX"),
			}) do
				if value36 then
					for key36, value37 in ipairs(value36:GetChildren()) do
						fn_753(value37)
					end
					value36.ChildAdded:Connect(fn_753)
					continue
				end
			end
			return
		end)
		M.fn_783 = function(arg144, arg145, arg146, arg147, arg148)
			if arg146 and not arg145[arg146] then
				local HumanoidRootPart17 = arg146:FindFirstChild("HumanoidRootPart")
				local Humanoid21 = arg146:FindFirstChildOfClass("Humanoid")
				if HumanoidRootPart17 and Humanoid21 and not (Humanoid21.Health <= 0) and (arg148 or not (65 < (HumanoidRootPart17.Position - arg147).Magnitude)) then
					arg145[arg146] = true
					local v369 = #arg144 + 1
					local tbl52 = {Model = arg146, Root = HumanoidRootPart17}
					local Head = arg146:FindFirstChild("Head")
					if not Head then
						Head = HumanoidRootPart17
					end
					tbl52.Head = Head
					arg144[v369] = tbl52
				end
			end
			return
		end
		M.fn_1681 = function()
			local v370 = M.fn_1731(M.localPlayer)
			if v370 then
				local position9 = v370.Position
				local character41 = M.localPlayer.Character
				local tbl53 = {}
				local tbl54 = {}
				if M.v65 and M.v65.Parent then
					local character42 = M.v64
					if M.v64 then
						character42 = M.v64.Character
					end
					M.fn_783(tbl53, tbl54, character42, position9, M.tbl.GravityFEnabled)
				end
				if M.tbl.GravityFEnabled then
					for key37, value38 in ipairs(M.Players:GetPlayers()) do
						if value38 ~= M.localPlayer and value38.Character then
							M.fn_783(tbl53, tbl54, value38.Character, position9, true)
							continue
						end
					end
				end
				local ipairsRef3 = ipairs
				local Enemies = M.Workspace:FindFirstChild("Enemies")
				if not Enemies then
					Enemies = M.Workspace
				end
				for key38, value39 in ipairsRef3(Enemies:GetChildren()) do
					if value39 ~= character41 then
						M.fn_783(tbl53, tbl54, value39, position9)
						continue
					end
				end
				local ipairsRef4 = ipairs
				local Characters2 = M.Workspace:FindFirstChild("Characters")
				if not Characters2 then
					Characters2 = M.Workspace
				end
				for key39, value40 in ipairsRef4(Characters2:GetChildren()) do
					if value40 ~= character41 then
						M.fn_783(tbl53, tbl54, value40, position9)
						continue
					end
				end
				return tbl53
			end
			return {}
		end
		M.fn_2287 = function()
			local character43 = M.localPlayer.Character
			if character43 and (character43:FindFirstChildOfClass("Tool") or character43:FindFirstChild("EquippedWeapon")) then
				local v371 = M.fn_1681()
				if #v371 ~= 0 then
					if not M.tbl51.AttackRemote then
						M.tbl51.AttackRemote = M.Net:WaitForChild("RE/RegisterAttack")
						M.tbl51.HitRemote = M.Net:WaitForChild("RE/RegisterHit")
						M.tbl51.Seed = M.Net:FindFirstChild("seed")
					end
					local v372 = v371[1]
					local tbl55 = {}
					for key40, value41 in ipairs(v371) do
						table.insert(tbl55, {value41.Model, value41.Root})
					end
					local pcallRef23 = pcall
					local v373 = 523842552
					local function fn_1526()
						M.tbl51.AttackRemote:FireServer(0)
						M.tbl51.HitRemote:FireServer(v372.Head, tbl55)
						if v373 ~= 158945524 then
							v373 = bit32.bxor(v373, 4198914735)
						end
						return
					end
					v373 = 158945524
					pcallRef23(fn_1526)
					if M.tbl51.FoundRemote and M.tbl51.FoundRemoteId then
						local pcallRef24 = pcall
						local v374 = 148309584
						local function fn_1539()
							local invokeServerResult
							if M.tbl51.Seed then
								invokeServerResult = M.tbl51.Seed:InvokeServer()
								if not invokeServerResult then
									invokeServerResult = 1
								end
							else
								invokeServerResult = 1
							end
							local bxor = bit32.bxor
							local v375 = M.tbl51.FoundRemoteId + 909090
							local v376 = invokeServerResult * 2
							if not (v374 + 244070345 ~= 42962511) then
								v374 = bit32.bxor(v374, 406951799)
							end
							local v377 = bxor(v375, v376)
							local v378 = math.floor(M.Workspace:GetServerTimeNow() / 10 % 10) + 1
							M.tbl51.FoundRemote:FireServer(string.gsub("RE/RegisterHit", ".", function(arg149)
								return string.char(bit32.bxor(string.byte(arg149), v378))
							end), v377, v372.Head, tbl55)
							return
						end
						v374 = 50887190
						pcallRef24(fn_1539)
					end
				end
			end
			return
		end
		task.spawn(function()
			while true do
				if M.tbl4.FastAttack then
					local tickResult10 = tick()
					M.fn_645(M.fn_2287)
					task.wait(math.max(0.05 - (tick() - tickResult10), 0.001))
					continue
				end
				task.wait(0.2)
			end
		end)
		M.fn_1508 = function()
			local character44 = M.localPlayer.Character
			if character44 then
				for key41, value42 in ipairs(character44:GetChildren()) do
					if value42:IsA("Tool") and value42.ToolTip == "Blox Fruit" then
						return value42
					end
				end
			end
			local Backpack3 = M.localPlayer:FindFirstChild("Backpack")
			if Backpack3 then
				for key42, value43 in ipairs(Backpack3:GetChildren()) do
					if value43:IsA("Tool") and value43.ToolTip == "Blox Fruit" then
						return value43
					end
				end
			end
			return nil
		end
		M.fn_1286 = function(arg150)
			if arg150 then
				local name6 = arg150.Name
				if name6 ~= "T-Rex-T-Rex" then
					if name6 ~= "Blade-Blade" then
						if name6 ~= "Pain-Pain" and name6 ~= "Control-Control" then
							if name6 ~= "Gas-Gas" and name6 == "Dragon-Dragon" then
								local character45 = M.localPlayer.Character
								if character45 and character45:FindFirstChild("DragonHybrid") then
									return 5
								end
								return 3
							end
							return 5
						end
						return 4
					end
					return 2
				end
				return 4
			end
			return 5
		end
		task.spawn(function()
			while true do
				task.wait(0.1)
				if M.tbl4.FruitM1 then
					local v379 = M.fn_1508()
					local LeftClickRemote
					if v379 then
						LeftClickRemote = v379:FindFirstChild("LeftClickRemote")
					else
						LeftClickRemote = v379
					end
					if not LeftClickRemote then
						continue
					end
					local v380 = M.fn_1731(M.localPlayer)
					if not v380 then
						continue
					end
					local character46 = M.localPlayer.Character
					local function fn_1940(arg151, arg152, arg153)
						if arg152 and arg152 ~= character46 then
							local HumanoidRootPart18 = arg152:FindFirstChild("HumanoidRootPart")
							while true do
								local Humanoid22 = arg152:FindFirstChildOfClass("Humanoid")
								if HumanoidRootPart18 and Humanoid22 then
									local flag34 = Humanoid22.Health <= 0
									if arg151 + 107652444 ~= 328054425 then
										if flag34 or not (arg153 or not (65 < (HumanoidRootPart18.Position - v380.Position).Magnitude)) then
											break
										end
										local v381 = HumanoidRootPart18.Position - v380.Position
										local newResult5, pcallRef25, bxorResult5, fn_1791
										if not (0 < v381.Magnitude) then
											newResult5 = Vector3.new(0, 0, -1)
											pcallRef25 = pcall
											bxorResult5 = 276076426
											fn_1791 = function()
												if bxorResult5 ~= 534691812 then
													bxorResult5 = bit32.bxor(bxorResult5, 3743128565)
												end
												LeftClickRemote:FireServer(Vector3.new(newResult5.X, newResult5.Y, newResult5.Z), 1, true)
												return
											end
											bxorResult5 = bit32.bxor(276076426, bit32.bxor(arg151, 533196802))
											pcallRef25(fn_1791)
											break
										end
										newResult5 = v381.Unit
										if newResult5 then
											pcallRef25 = pcall
											bxorResult5 = 276076426
											fn_1791 = function()
												if bxorResult5 ~= 534691812 then
													bxorResult5 = bit32.bxor(bxorResult5, 3743128565)
												end
												LeftClickRemote:FireServer(Vector3.new(newResult5.X, newResult5.Y, newResult5.Z), 1, true)
												return
											end
											bxorResult5 = bit32.bxor(276076426, bit32.bxor(arg151, 533196802))
											pcallRef25(fn_1791)
											break
										end
										newResult5 = Vector3.new(0, 0, -1)
										pcallRef25 = pcall
										bxorResult5 = 276076426
										fn_1791 = function()
											if bxorResult5 ~= 534691812 then
												bxorResult5 = bit32.bxor(bxorResult5, 3743128565)
											end
											LeftClickRemote:FireServer(Vector3.new(newResult5.X, newResult5.Y, newResult5.Z), 1, true)
											return
										end
										bxorResult5 = bit32.bxor(276076426, bit32.bxor(arg151, 533196802))
										pcallRef25(fn_1791)
										break
									end
									continue
								end
								break
							end
						end
						return 346948079
					end
					for key43, value44 in ipairs(M.Players:GetPlayers()) do
						if value44 ~= M.localPlayer then
							fn_1940(275634284, value44.Character, M.tbl.GravityFEnabled)
							continue
						end
					end
					local Enemies2 = M.Workspace:FindFirstChild("Enemies")
					if Enemies2 then
						for key44, value45 in ipairs(Enemies2:GetChildren()) do
							fn_1940(275634284, value45)
						end
						continue
					end
					continue
				end
			end
		end)
		task.spawn(function()
			while true do
				task.wait(0.1)
				if M.tbl4.VoidFruitM1 then
					local v382 = M.fn_1508()
					local LeftClickRemote2
					if v382 then
						LeftClickRemote2 = v382:FindFirstChild("LeftClickRemote")
					else
						LeftClickRemote2 = v382
					end
					if not LeftClickRemote2 then
						continue
					end
					local v383 = M.fn_1286(v382)
					pcall(function()
						LeftClickRemote2:FireServer(Vector3.new(9000000000000000000000000000000, 9000000000000000000000000000000, 9000000000000000000000000000000), v383, true)
						return
					end)
					continue
				end
			end
		end)
		M.tbl56 = {
			Ready = false,
			ShootFunc = nil,
			Index = nil,
			Limbs = {
				"Head",
				"UpperTorso",
				"LowerTorso",
				"LeftUpperArm",
				"RightUpperArm",
				"LeftLowerArm",
				"RightLowerArm",
				"LeftUpperLeg",
				"RightUpperLeg",
				"LeftLowerLeg",
				"RightLowerLeg",
				"HumanoidRootPart",
			},
		}
		M.fn_1095 = function()
			if not (M.tbl56.Ready or type(debug) ~= "table" or (type(debug.getupvalues) ~= "function" or not pcall(function()
				for key45, value46 in ipairs(debug.getupvalues(require(M.ReplicatedStorage:WaitForChild("Controllers"):WaitForChild("CombatController")).Attack)) do
					if type(value46) ~= "function" then
						continue
					end
					for key46, value47 in ipairs(debug.getupvalues(value46)) do
						if value47 ~= 727595 then
							continue
						end
						M.tbl56.ShootFunc = value46
						M.tbl56.Index = {
							u25 = key46 - 3,
							u21 = key46 - 2,
							u24 = key46 - 1,
							u20 = key46,
							u22 = key46 + 1,
							u23 = key46 + 2,
							u26 = key46 + 3,
						}
						break
					end
					if M.tbl56.ShootFunc then
						break
					end
				end
				return
			end)) or not M.tbl56.ShootFunc) then
				M.tbl56.Ready = true
			end
			return
		end
		M.fn_1720 = function(arg154, arg155)
			if M.tbl56.ShootFunc and M.tbl56.Index then
				local index = M.tbl56.Index
				local getupvalueResult = debug.getupvalue(M.tbl56.ShootFunc, index.u20)
				local getupvalueResult2 = debug.getupvalue(M.tbl56.ShootFunc, index.u21)
				local getupvalueResult3 = debug.getupvalue(M.tbl56.ShootFunc, index.u22)
				local getupvalueResult4 = debug.getupvalue(M.tbl56.ShootFunc, index.u23)
				local getupvalueResult5 = debug.getupvalue(M.tbl56.ShootFunc, index.u24)
				local getupvalueResult6 = debug.getupvalue(M.tbl56.ShootFunc, index.u25)
				local getupvalueResult7 = debug.getupvalue(M.tbl56.ShootFunc, index.u26)
				local v384 = ((getupvalueResult5 * getupvalueResult2 + getupvalueResult6 * getupvalueResult) % getupvalueResult3 * getupvalueResult3 + getupvalueResult6 * getupvalueResult2) % getupvalueResult4
				local floorResult2 = math.floor(v384 / getupvalueResult3)
				local v385 = getupvalueResult7 + 1
				debug.setupvalue(M.tbl56.ShootFunc, index.u24, floorResult2)
				debug.setupvalue(M.tbl56.ShootFunc, index.u25, v384 - floorResult2 * getupvalueResult3)
				debug.setupvalue(M.tbl56.ShootFunc, index.u26, v385)
				M.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Validator2"):FireServer(math.floor(v384 / getupvalueResult4 * 16777215), v385)
				M.Net:WaitForChild("RE/ShootGunEvent"):FireServer(arg154, {arg155})
			end
			return
		end
		task.spawn(function()
			while not M.tbl56.Ready do
				M.fn_1095()
				task.wait(1)
			end
			while true do
				task.wait()
				if M.v268 or not M.tbl4.Dragonstorm or M.fn_1697() then
					continue
				end
				local character47 = M.localPlayer.Character
				if character47 then
					local Tool2 = character47:FindFirstChildOfClass("Tool")
					if Tool2 and Tool2.Name == "Dragonstorm" then
						local v386 = M.v65
						local v387 = M.fn_1731(M.localPlayer)
						if v386 and v386.Parent and (v387 and not (450 < (v386.Position - v387.Position).Magnitude)) then
							M.fn_1720(v386.Position, v386)
							continue
						end
						continue
					end
					continue
				end
			end
		end)
		M.v388 = 32394277
		(function(arg156)
			local tbl57 = {}
			M.tbl8.InfRange = tbl57
			local newResult6 = Vector3.new(0, 400, 0)
			local tbl58 = {Both = "BOTH", DragonHeart = "DH", ["Electric Claw"] = "EC", ["DH Only"] = "DH", ["EC Only"] = "EC"}
			M.tbl8.IsMobile = function()
				local UserInputService = game:GetService("UserInputService")
				local v389, v390 = pcall(UserInputService.GetPlatform, UserInputService)
				local PlayerGui5, touchEnabled, keyboardEnabled
				if v389 and v390 then
					if v390 ~= Enum.Platform.IOS and v390 ~= Enum.Platform.Android then
						if v390 ~= Enum.Platform.Windows and v390 ~= Enum.Platform.OSX and v390 ~= Enum.Platform.Linux then
							PlayerGui5 = M.localPlayer:FindFirstChild("PlayerGui")
							if PlayerGui5 and PlayerGui5:FindFirstChild("TouchGui") then
								return true
							end
							touchEnabled = UserInputService.TouchEnabled
							if touchEnabled then
								keyboardEnabled = UserInputService.KeyboardEnabled
								touchEnabled = not keyboardEnabled
								if not keyboardEnabled then
									touchEnabled = not UserInputService.MouseEnabled
								end
							end
							return touchEnabled
						end
						return false
					end
				else
					PlayerGui5 = M.localPlayer:FindFirstChild("PlayerGui")
					if PlayerGui5 and PlayerGui5:FindFirstChild("TouchGui") then
						return true
					end
					touchEnabled = UserInputService.TouchEnabled
					if touchEnabled then
						keyboardEnabled = UserInputService.KeyboardEnabled
						touchEnabled = not keyboardEnabled
						if not keyboardEnabled then
							touchEnabled = not UserInputService.MouseEnabled
						end
					end
					return touchEnabled
				end
				return true
			end
			local v391 = nil
			local v392 = nil
			local v393 = nil
			local v394 = nil
			local v395 = false
			local tbl59 = {}
			local function fn_1423()
				local flag35 = M.v56
				if M.v56 then
					flag35 = M.tbl4.InfRange == true
					if flag35 then
						local v396 = M.v268
						flag35 = not v396
						if not v396 then
							local v397 = M.fn_705()
							flag35 = not v397
							if not v397 then
								flag35 = not M.tbl8.Armed
							end
						end
					end
				end
				return flag35
			end
			local function fn_562(arg157)
				local Humanoid23
				if arg157 then
					Humanoid23 = arg157:FindFirstChildOfClass("Humanoid")
				else
					Humanoid23 = arg157
				end
				local flag36 = arg157 == M.localPlayer.Character
				if flag36 then
					flag36 = Humanoid23 ~= nil
					if flag36 then
						flag36 = Humanoid23.Health > 0
						if flag36 then
							flag36 = arg157:FindFirstChild("HumanoidRootPart") ~= nil
						end
					end
				end
				return flag36
			end
			local v398 = 61114227
			local function fn_316()
				local ipairsRef5 = ipairs
				if not (v398 ~= 162869942) then
					v398 = bit32.bxor(v398, 2861360885)
				end
				for key47, value48 in ipairsRef5(M.Players:GetPlayers()) do
					if M.fn_1572(value48) then
						return true
					end
				end
				return false
			end
			v398 = 110408908
			tbl57.Step = function()
				if M.v64 then
					M.fn_1446()
				end
				if fn_562(M.localPlayer.Character) then
					v395 = fn_316()
					if v395 then
						v392 = nil
						if M.fn_705() and not M.tbl8.Armed then
							M.v265 = "idle"
							M.v272 = false
						end
					else
						local tickResult11 = v392
						if not v392 then
							tickResult11 = tick()
						end
						v392 = tickResult11
						if not (tick() - v392 < 4) and not M.fn_705() and (M.fn_2081() or M.v273 <= tick()) then
							M.fn_2152()
						end
					end
				else
					v392 = nil
					v395 = false
				end
				return
			end
			local function fn_1356()
				local tbl60 = {
					Mode = "BOTH",
					Sword = "Dragonheart",
					Melee = "Electric Claw",
					EquipRetry = 0.22,
					EquipSettle = 0.2,
					PostDHSwapDelay = 0.15,
					ECChargeTime = 1,
					ECSpamInterval = 0.16,
					ECTimeout = 6,
					CooldownLag = 0.85,
					SettleTime = 0.15,
					HoldTime = 0.1,
					CastTimeout = 3,
					GuardTime = 1,
					HoldName = "FarmVelocity",
				}
				local getgenvResult3
				if getgenv then
					getgenvResult3 = getgenv()
					if not getgenvResult3 then
						getgenvResult3 = _G
					end
				else
					getgenvResult3 = _G
				end
				if getgenvResult3.ECZ then
					pcall(getgenvResult3.ECZ.Destroy)
				end
				if getgenvResult3.COMBO then
					pcall(getgenvResult3.COMBO.Destroy)
				end
				if getgenvResult3.DHZ then
					pcall(getgenvResult3.DHZ.Destroy)
				end
				local tbl61 = {
					Config = tbl60,
					BeforeHold = function(arg158, arg159)
						return
					end,
					AfterRelease = function(arg160, arg161)
						return
					end,
					IsBlocked = function()
						return false
					end,
				}
				local v399 = 0
				local v400 = false
				local v401 = false
				local v402 = false
				local v403 = false
				local v404 = nil
				local tbl62 = {}
				local tbl63 = {}
				local v405 = nil
				local v406 = nil
				local cooldownLag = tbl60.CooldownLag
				local huge = math.huge
				local v407 = 0
				local function fn_443()
					local character48 = M.localPlayer.Character
					if character48 then
						local Humanoid24 = character48:FindFirstChildOfClass("Humanoid")
						local HumanoidRootPart19 = character48:FindFirstChild("HumanoidRootPart")
						if Humanoid24 and HumanoidRootPart19 and 0 < Humanoid24.Health then
							return Humanoid24, HumanoidRootPart19
						end
					end
					return nil, nil
				end
				local function fn_275(arg162)
					local character49 = M.localPlayer.Character
					local Backpack4 = M.localPlayer:FindFirstChildOfClass("Backpack")
					local findFirstChildResult4
					if character49 then
						findFirstChildResult4 = character49:FindFirstChild(arg162)
						if findFirstChildResult4 then
							Backpack4 = findFirstChildResult4
						elseif Backpack4 then
							findFirstChildResult4 = Backpack4:FindFirstChild(arg162)
							Backpack4 = findFirstChildResult4
						end
					elseif Backpack4 then
						findFirstChildResult4 = Backpack4:FindFirstChild(arg162)
						Backpack4 = findFirstChildResult4
					end
					return Backpack4
				end
				local function fn_353()
					local character50 = M.localPlayer.Character
					if character50 and character50:FindFirstChildOfClass("Tool") then
						return true
					end
					local Backpack5 = M.localPlayer:FindFirstChildOfClass("Backpack")
					local flag37 = Backpack5 ~= nil
					if flag37 then
						flag37 = Backpack5:FindFirstChildOfClass("Tool") ~= nil
					end
					return flag37
				end
				local function fn_1023(arg163)
					local v408 = fn_275(tbl60.Sword)
					if not v408 then
						if not arg163 then
							arg163 = v399
						end
						local v409 = os.clock() + 0.6
						while not (v399 ~= arg163 or fn_353() or not (os.clock() < v409)) do
							task.wait(0.05)
						end
						v408 = fn_275(tbl60.Sword)
						if v408 then
							return v408
						end
						if v399 ~= arg163 then
							return nil
						end
						if not (os.clock() - v407 < 2) then
							v407 = os.clock()
							local Remotes2 = M.ReplicatedStorage:FindFirstChild("Remotes")
							if Remotes2 then
								local CommF_2 = Remotes2:FindFirstChild("CommF_")
								if CommF_2 then
									pcall(CommF_2.InvokeServer, CommF_2, "LoadItem", tbl60.Sword)
								end
							end
							local v410 = os.clock() + 1.5
							while not (v399 ~= arg163 or not (os.clock() < v410)) do
								local v411 = fn_275(tbl60.Sword)
								if v411 then
									return v411
								end
								task.wait(0.05)
							end
							return fn_275(tbl60.Sword)
						end
						return nil
					end
					return v408
				end
				local function fn_2291(arg164)
					local v412 = fn_275(tbl60.Melee)
					if v412 then
						return v412
					end
					if not arg164 then
						arg164 = v399
					end
					local v413 = os.clock() + 0.6
					while not (v399 ~= arg164 or fn_353() or not (os.clock() < v413)) do
						task.wait(0.05)
					end
					return fn_275(tbl60.Melee)
				end
				local function fn_191()
					local character51 = M.localPlayer.Character
					if character51 then
						character51 = character51:GetAttribute("ZSwordCooldown")
					end
					if type(character51) ~= "number" then
						return 0
					end
					return math.max(0, character51 + cooldownLag - workspace:GetServerTimeNow())
				end
				local function fn_1077()
					local character52 = M.localPlayer.Character
					if character52 then
						local v414 = fn_275(tbl60.Melee)
						local tbl64 = {"ZMeleeCooldown", "ZFightingStyleCooldown", "ZCombatCooldown"}
						if v414 and v414.ToolTip and v414.ToolTip ~= "" then
							tbl64[#tbl64 + 1] = "Z" .. v414.ToolTip .. "Cooldown"
						end
						local max7, v415
						for key48, value49 in ipairs(tbl64) do
							local getAttributeResult = character52:GetAttribute(value49)
							if type(getAttributeResult) ~= "number" then
								continue
							end
							max7 = math.max
							v415 = getAttributeResult + cooldownLag
							return max7(0, v415 - workspace:GetServerTimeNow())
						end
						for key49, value50 in pairs(character52:GetAttributes()) do
							if type(value50) ~= "number" or key49:sub(1, 1) ~= "Z" or (key49:sub(-8) ~= "Cooldown" or key49:find("Sword", 1, true)) or (key49:find("Gun", 1, true) or key49:find("Fruit", 1, true)) then
								continue
							end
							max7 = math.max
							v415 = value50 + cooldownLag
							return max7(0, v415 - workspace:GetServerTimeNow())
						end
					end
					return 0
				end
				local function fn_1266(arg165, arg166)
					local tbl65 = {}
					if arg165 then
						for key50, value51 in pairs(arg165:GetAttributes()) do
							if type(value51) ~= "number" or key50 == "ZSwordCooldown" then
								continue
							end
							tbl65["c:" .. key50] = value51
						end
					end
					if arg166 then
						for key51, value52 in pairs(arg166:GetAttributes()) do
							if type(value52) ~= "number" then
								continue
							end
							tbl65["t:" .. key51] = value52
						end
					end
					return tbl65
				end
				local function fn_910(arg167, arg168, arg169)
					local getServerTimeNowResult = workspace:GetServerTimeNow()
					local key52, value53, v416
					if arg167 then
						for key53, value54 in pairs(arg167:GetAttributes()) do
							if type(value54) ~= "number" or key53 == "ZSwordCooldown" then
								continue
							end
							local lowerResult4 = key53:lower()
							if lowerResult4:find("cooldown", 1, true) and not lowerResult4:find("sword", 1, true) then
								local v417 = arg169["c:" .. key53]
								if v417 == nil and value54 + cooldownLag - getServerTimeNowResult > 1 or v417 ~= nil and v417 + 0.5 < value54 then
									return true
								end
								continue
							end
						end
						if arg168 then
							for it6, it7 in pairs(arg168:GetAttributes()) do
								key52 = it6
								value53 = it7
								if type(value53) ~= "number" or not key52:lower():find("cooldown", 1, true) then
									continue
								end
								v416 = arg169["t:" .. key52]
								if v416 == nil and value53 + cooldownLag - getServerTimeNowResult > 1 or v416 ~= nil and v416 + 0.5 < value53 then
									return true
								end
							end
						end
						return false
					else
						if arg168 then
							for it8, it9 in pairs(arg168:GetAttributes()) do
								key52 = it8
								value53 = it9
								if type(value53) ~= "number" or not key52:lower():find("cooldown", 1, true) then
									continue
								end
								v416 = arg169["t:" .. key52]
								if v416 == nil and value53 + cooldownLag - getServerTimeNowResult > 1 or v416 ~= nil and v416 + 0.5 < value53 then
									return true
								end
							end
						end
						return false
					end
					return true
				end
				local function fn_1584()
					local PlayerGui6 = M.localPlayer:FindFirstChild("PlayerGui")
					if PlayerGui6 then
						local Main4 = PlayerGui6:FindFirstChild("Main")
						if Main4 then
							local Skills2 = Main4:FindFirstChild("Skills")
							if Skills2 then
								local findFirstChildResult5 = Skills2:FindFirstChild(tbl60.Melee)
								local Z, Cooldown3
								if not findFirstChildResult5 then
									for key54, value55 in ipairs(Skills2:GetChildren()) do
										if value55.Name:lower():find("electric", 1, true) then
											findFirstChildResult5 = value55
											break
										end
									end
									if findFirstChildResult5 then
										Z = findFirstChildResult5:FindFirstChild("Z")
										if Z then
											Cooldown3 = Z:FindFirstChild("Cooldown")
											if Cooldown3 and Cooldown3:IsA("GuiObject") and Cooldown3.Visible then
												return Cooldown3.Size.X.Scale * Cooldown3.Size.Y.Scale
											end
											return 0
										end
										return 0
									end
									return 0
								end
								Z = findFirstChildResult5:FindFirstChild("Z")
								if Z then
									Cooldown3 = Z:FindFirstChild("Cooldown")
									if Cooldown3 and Cooldown3:IsA("GuiObject") and Cooldown3.Visible then
										return Cooldown3.Size.X.Scale * Cooldown3.Size.Y.Scale
									end
									return 0
								end
								return 0
							end
							return 0
						end
					end
					return 0
				end
				local function fn_1392(arg170)
					local tbl66 = {}
					local v418, v419, key55, value56
					if arg170 then
						local Animator = arg170:FindFirstChildOfClass("Animator")
						if Animator then
							arg170 = Animator
							v418, v419 = pcall(arg170.GetPlayingAnimationTracks, arg170)
							if v418 and v419 then
								for it10, it11 in ipairs(v419) do
									key55 = it10
									value56 = it11
									tbl66[value56] = true
								end
							end
						elseif arg170 then
							v418, v419 = pcall(arg170.GetPlayingAnimationTracks, arg170)
							if v418 and v419 then
								for it12, it13 in ipairs(v419) do
									key55 = it12
									value56 = it13
									tbl66[value56] = true
								end
							end
						end
					elseif arg170 then
						v418, v419 = pcall(arg170.GetPlayingAnimationTracks, arg170)
						if v418 and v419 then
							for it14, it15 in ipairs(v419) do
								key55 = it14
								value56 = it15
								tbl66[value56] = true
							end
						end
					end
					return tbl66
				end
				local function fn_1638(arg171, arg172)
					local v420, v421, key56, value57
					if arg171 then
						local Animator2 = arg171:FindFirstChildOfClass("Animator")
						if Animator2 then
							arg171 = Animator2
							v420, v421 = pcall(arg171.GetPlayingAnimationTracks, arg171)
							if v420 and v421 then
								for it16, it17 in ipairs(v421) do
									key56 = it16
									value57 = it17
									if arg172[value57] then
										continue
									end
									return true
								end
								return false
							end
							return false
						end
						if arg171 then
							v420, v421 = pcall(arg171.GetPlayingAnimationTracks, arg171)
							if v420 and v421 then
								for it18, it19 in ipairs(v421) do
									key56 = it18
									value57 = it19
									if arg172[value57] then
										continue
									end
									return true
								end
								return false
							end
							return false
						end
					elseif arg171 then
						v420, v421 = pcall(arg171.GetPlayingAnimationTracks, arg171)
						if v420 and v421 then
							for it20, it21 in ipairs(v421) do
								key56 = it20
								value57 = it21
								if arg172[value57] then
									continue
								end
								return true
							end
							return false
						end
						return false
					end
					return false
				end
				local function fn_533(arg173)
					if arg173 then
						local v422, v423, v424 = ipairs(arg173:GetChildren())
						local v425 = 0
						for key57, value58 in v422, v423, v424 do
							if value58 ~= v405 and (value58:IsA("BodyVelocity") or value58:IsA("BodyPosition") or (value58:IsA("LinearVelocity") or value58:IsA("AlignPosition"))) then
								v425 = v425 + 1
								continue
							end
						end
						return v425
					end
					return 0
				end
				local function fn_1844(arg174)
					pcall(function()
						M.VirtualInputManager:SendKeyEvent(arg174, Enum.KeyCode.Z, false, game)
						return
					end)
					return
				end
				local function fn_1086()
					if not v403 then
						v403 = true
						fn_1844(true)
					end
					return
				end
				local function fn_833()
					if v403 then
						v403 = false
						fn_1844(false)
					end
					return
				end
				local v426 = 179468512
				local function fn_708()
					fn_1844(true)
					if bit32.bxor(v426, 393205224) ~= 461494772 then
						v426 = bit32.bxor(v426, 4223909529)
					end
					fn_1844(false)
					return
				end
				local function fn_2192(arg175, arg176, arg177)
					local clockResult6 = os.clock()
					while not (v399 ~= arg175 or not (os.clock() - clockResult6 < arg176)) do
						if arg177 and arg177() then
							return true
						end
						task.wait()
					end
					return false
				end
				local function fn_2218(arg178, arg179, arg180, arg181, arg182)
					local character53 = M.localPlayer.Character
					if arg179 and character53 and (arg180 and arg180.Parent) then
						if not arg178 then
							arg178 = v399
						end
						local clockResult7, v427, v428, v429, character54, clockResult8, flag38
						if arg180.Parent ~= character53 then
							fn_833()
							clockResult7 = os.clock()
							if not arg181 then
								arg181 = 2
							end
							v427 = clockResult7 + arg181
							v428 = nil
							v429 = 0
							while not (v399 ~= arg178 or not (os.clock() < v427)) do
								if arg182 and not v404 then
									return false
								end
								character54 = M.localPlayer.Character
								if character54 and not (arg179.Health <= 0) and arg180.Parent then
									clockResult8 = os.clock()
									if arg180.Parent ~= character54 then
										v428 = nil
										if v429 <= clockResult8 then
											v429 = clockResult8 + tbl60.EquipRetry
											pcall(arg179.EquipTool, arg179, arg180)
											v428 = nil
										end
									else
										if v428 then
											if not (tbl60.EquipSettle <= clockResult8 - v428) then
												task.wait(0.02)
												continue
											end
											return true
										end
										v428 = clockResult8
									end
									task.wait(0.02)
									continue
								end
								return false
							end
							flag38 = arg180.Parent == M.localPlayer.Character
							if flag38 then
								flag38 = v399 == arg178
								if flag38 then
									flag38 = not arg182
									if arg182 then
										flag38 = v404 ~= nil
									end
								end
							end
							return flag38
						else
							local v430 = os.clock() + tbl60.EquipSettle
							while not (v399 ~= arg178 or not (os.clock() < v430)) do
								if arg182 and not v404 then
									return false
								end
								if arg180.Parent ~= character53 then
									fn_833()
									clockResult7 = os.clock()
									if arg181 then
										v427 = clockResult7 + arg181
										v428 = nil
										v429 = 0
										while not (v399 ~= arg178 or not (os.clock() < v427)) do
											if arg182 and not v404 then
												return false
											end
											character54 = M.localPlayer.Character
											if character54 and not (arg179.Health <= 0) and arg180.Parent then
												clockResult8 = os.clock()
												if arg180.Parent ~= character54 then
													v428 = nil
													if v429 <= clockResult8 then
														v429 = clockResult8 + tbl60.EquipRetry
														pcall(arg179.EquipTool, arg179, arg180)
														v428 = nil
													end
												else
													if v428 then
														if not (tbl60.EquipSettle <= clockResult8 - v428) then
															task.wait(0.02)
															continue
														end
														return true
													end
													v428 = clockResult8
												end
												task.wait(0.02)
												continue
											end
											return false
										end
										flag38 = arg180.Parent == M.localPlayer.Character
										if flag38 then
											flag38 = v399 == arg178
											if flag38 then
												flag38 = not arg182
												if arg182 then
													flag38 = v404 ~= nil
													return flag38
												end
												return flag38
											end
											return flag38
										end
										return flag38
									end
									arg181 = 2
									v427 = clockResult7 + arg181
									v428 = nil
									v429 = 0
									while not (v399 ~= arg178 or not (os.clock() < v427)) do
										if arg182 and not v404 then
											return false
										end
										character54 = M.localPlayer.Character
										if character54 and not (arg179.Health <= 0) and arg180.Parent then
											clockResult8 = os.clock()
											if arg180.Parent ~= character54 then
												v428 = nil
												if v429 <= clockResult8 then
													v429 = clockResult8 + tbl60.EquipRetry
													pcall(arg179.EquipTool, arg179, arg180)
													v428 = nil
												end
											else
												if v428 then
													if not (tbl60.EquipSettle <= clockResult8 - v428) then
														task.wait(0.02)
														continue
													end
													return true
												end
												v428 = clockResult8
											end
											task.wait(0.02)
											continue
										end
										return false
									end
									flag38 = arg180.Parent == M.localPlayer.Character
									if flag38 then
										flag38 = v399 == arg178
										if flag38 then
											flag38 = not arg182
											if arg182 then
												flag38 = v404 ~= nil
												return flag38
											end
											return flag38
										end
										return flag38
									end
									return flag38
								end
								task.wait(0.02)
							end
							if v399 ~= arg178 or arg182 and not v404 then
								fn_833()
								clockResult7 = os.clock()
								if not arg181 then
									arg181 = 2
								end
								v427 = clockResult7 + arg181
								v428 = nil
								v429 = 0
								while not (v399 ~= arg178 or not (os.clock() < v427)) do
									if arg182 and not v404 then
										return false
									end
									character54 = M.localPlayer.Character
									if character54 and not (arg179.Health <= 0) and arg180.Parent then
										clockResult8 = os.clock()
										if arg180.Parent ~= character54 then
											v428 = nil
											if v429 <= clockResult8 then
												v429 = clockResult8 + tbl60.EquipRetry
												pcall(arg179.EquipTool, arg179, arg180)
												v428 = nil
											end
										else
											if v428 then
												if not (tbl60.EquipSettle <= clockResult8 - v428) then
													task.wait(0.02)
													continue
												end
												return true
											end
											v428 = clockResult8
										end
										task.wait(0.02)
										continue
									end
									return false
								end
								flag38 = arg180.Parent == M.localPlayer.Character
								if flag38 then
									flag38 = v399 == arg178
									if flag38 then
										flag38 = not arg182
										if arg182 then
											flag38 = v404 ~= nil
										end
									end
								end
								return flag38
							end
						end
						return true
					end
					return false
				end
				getgenvResult3.__DHZAim = function()
					return v404
				end
				local __DHZAim = getgenvResult3.__DHZAim
				local __DHZAim2 = getgenvResult3.__DHZAim
				v426 = 216927260
				getgenvResult3.__ECZAim = __DHZAim
				getgenvResult3.__ComboAim = __DHZAim2
				local function fn_1334()
					local requireResult = require(M.ReplicatedStorage:WaitForChild("Mouse", 10))
					local hit = requireResult.Hit
					if not (hit and hit.Position == v404) then
						local setreadonlyRef = setreadonly
						if not setreadonlyRef then
							setreadonlyRef = function()
								return
							end
						end
						local getrawmetatableRef = getrawmetatable
						if not getrawmetatableRef then
							getrawmetatableRef = getmetatable
						end
						local tbl67 = getrawmetatableRef(requireResult)
						if tbl67 then
							setreadonlyRef(tbl67, false)
						else
							tbl67 = {}
							setmetatable(requireResult, tbl67)
						end
						local rawgetResult2 = rawget(requireResult, "Hit")
						local __index2 = tbl67.__index
						local __newindex = tbl67.__newindex
						tbl67.__index = function(arg183, arg184)
							if not (arg184 ~= "Hit") then
								if getgenvResult3.__DHZAim then
									local __DHZAimResult = getgenvResult3.__DHZAim()
									if __DHZAimResult then
										return CFrame.new(__DHZAimResult)
									end
								end
								if rawgetResult2 ~= nil then
									return rawgetResult2
								end
							end
							if type(__index2) ~= "function" then
								local v431 = __index2
								if __index2 then
									v431 = __index2[arg184]
								end
								return v431
							end
							return __index2(arg183, arg184)
						end
						tbl67.__newindex = function(arg185, arg186, arg187)
							if arg186 ~= "Hit" or not (rawgetResult2 ~= nil or not __newindex) then
								local rawsetRef
								if type(__newindex) ~= "function" then
									rawsetRef = rawset
									local v432 = __newindex
									if not __newindex then
										v432 = arg185
									end
									arg185 = v432
								else
									rawsetRef = __newindex
								end
								rawsetRef(arg185, arg186, arg187)
							else
								rawgetResult2 = arg187
							end
							return
						end
						rawset(requireResult, "Hit", nil)
						setreadonlyRef(tbl67, true)
					end
					return
				end
				local function fn_378(arg188)
					for key58, value59 in ipairs(arg188:GetDescendants()) do
						if value59 ~= v405 then
							local v433, newResult7
							if value59:IsA("BodyVelocity") then
								v433 = "MaxForce"
								newResult7 = Vector3.new(0, 0, 0)
							else
								if value59:IsA("BodyGyro") then
									v433 = "MaxTorque"
									newResult7 = Vector3.new(0, 0, 0)
									tbl63[#tbl63 + 1] = {value59, v433, value59[v433]}
									value59[v433] = newResult7
									continue
								end
								if not value59:IsA("LinearVelocity") then
									v433 = nil
									newResult7 = nil
									if value59:IsA("AlignOrientation") then
										v433 = "Enabled"
										newResult7 = false
										tbl63[#tbl63 + 1] = {value59, v433, value59[v433]}
										value59[v433] = newResult7
										continue
									end
									if v433 then
										tbl63[#tbl63 + 1] = {value59, v433, value59[v433]}
										value59[v433] = newResult7
										continue
									end
									continue
								end
								v433 = "Enabled"
								newResult7 = false
							end
							tbl63[#tbl63 + 1] = {value59, v433, value59[v433]}
							value59[v433] = newResult7
							continue
						end
					end
					return
				end
				local function fn_1619()
					fn_833()
					local flag39 = v404 ~= nil
					v404 = nil
					for key59, value60 in ipairs(tbl62) do
						value60:Disconnect()
					end
					table.clear(tbl62)
					if v406 then
						v406:Disconnect()
						v406 = nil
					end
					if v405 then
						v405:Destroy()
						v405 = nil
					end
					for key60, value61 in ipairs(tbl63) do
						if value61[1] and value61[1].Parent then
							pcall(function()
								value61[1][value61[2]] = value61[3]
								return
							end)
							continue
						end
					end
					table.clear(tbl63)
					if flag39 then
						local v434, v435 = fn_443()
						pcall(tbl61.AfterRelease, v435, v434)
					end
					return
				end
				local function fn_1236(arg189, arg190)
					local position10 = arg190.Position
					v404 = Vector3.new(math.round(position10.X), math.ceil(position10.Y), math.round(position10.Z))
					pcall(tbl61.BeforeHold, arg190, arg189)
					fn_378(arg190)
					v405 = Instance.new("BodyVelocity")
					v405.Name = tbl60.HoldName
					v405.MaxForce = Vector3.new(100000, 100000, 100000)
					v405.P = 10000
					v405.Velocity = Vector3.new(0, 0, 0)
					v405.Parent = arg190
					local newResult8 = CFrame.new(v404)
					local v436 = 99044334
					local function fn_1851()
						local v437, v437 = fn_443()
						if v437 ~= arg190 or tbl61.IsBlocked() then
							fn_1619()
						else
							arg190.CFrame = newResult8
							arg190.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
							if not (v436 + 461873352 ~= 487482263) then
								v436 = bit32.bxor(v436, 4216783447)
							end
							arg190.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
						end
						return
					end
					local ipairsRef6 = ipairs
					local tbl68 = {}
					local stepped = M.RunService.Stepped
					v436 = 230111712
					table.move({stepped, M.RunService.RenderStepped, M.RunService.Heartbeat}, 1, 3, 1, tbl68)
					for key61, value62 in ipairsRef6(tbl68) do
						tbl62[#tbl62 + 1] = value62:Connect(fn_1851)
					end
					fn_1851()
					return
				end
				local function fn_871(arg191)
					local v438, v439 = fn_443()
					local newResult9 = CFrame.new(arg191)
					local clockResult9 = os.clock()
					local connectResult = nil
					connectResult = M.RunService.Heartbeat:Connect(function(arg192)
						local v440, v440 = fn_443()
						local v441, disconnect
						if v440 then
							if v440 ~= v439 or tbl61.IsBlocked() or tbl60.GuardTime < os.clock() - clockResult9 then
								local v442 = connectResult
								v441 = v442
								disconnect = v442.Disconnect
								disconnect(v441)
							elseif not ((v439.Position - newResult9.Position).Magnitude <= 10 + 500 * arg192) then
								v439.CFrame = newResult9
								v439.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
							else
								newResult9 = v439.CFrame
							end
						else
							local v443 = connectResult
							v441 = v443
							disconnect = v443.Disconnect
							disconnect(v441)
						end
						return
					end)
					v406 = connectResult
					return
				end
				local function fn_1465(arg193, arg194, arg195)
					if fn_2218(arg193, arg194, arg195, 2, true) and v399 == arg193 and v404 then
						local clockResult10 = os.clock()
						local v444 = 0
						local v445 = 0
						if v399 ~= arg193 or not (v404 and fn_2192(arg193, tbl60.CastTimeout, function()
							if v404 then
								local clockResult11 = os.clock()
								if arg195.Parent ~= M.localPlayer.Character then
									if v445 <= clockResult11 then
										v445 = clockResult11 + tbl60.EquipRetry
										pcall(arg194.EquipTool, arg194, arg195)
									end
								else
									if v444 <= clockResult11 then
										v444 = clockResult11 + 0.1
										fn_708()
									end
								end
								return fn_191() > 1.5
							end
							return true
						end)) then
							return false
						end
						local v446 = os.clock() - clockResult10
						huge = math.min(huge, v446)
						local clamp4 = math.clamp
						local v447 = cooldownLag
						local v448
						if v446 <= huge + 0.06 then
							v448 = -0.05
						else
							v448 = 0.1
						end
						cooldownLag = clamp4(v447 + v448, 0, 1.5)
						return true
					end
					return false
				end
				local v449 = 95372500
				local function fn_646(arg196, arg197, arg198, arg199)
					if bit32.bxor(v449, 453623448) ~= 477642758 then
						v449 = bit32.bxor(v449, 3933087191)
					end
					local character55 = M.localPlayer.Character
					if not character55 or not arg199 then
						return false
					end
					local v450 = fn_1266(character55, arg199)
					local v451 = fn_1584()
					local v452 = 254668492
					local function fn_2374()
						if not (bit32.bxor(v452, 111970704) ~= 99742344) then
							v452 = bit32.bxor(v452, 344192169)
						end
						local flag40 = fn_910(character55, arg199, v450)
						if not flag40 then
							flag40 = fn_1584() > v451 + 0.05
						end
						return flag40
					end
					local clockResult12 = os.clock()
					v452 = 310806891
					local v453 = clockResult12 + tbl60.ECTimeout
					local v454 = false
					while not (v399 ~= arg196 or not v404 or not (os.clock() < v453) or arg199.Parent ~= character55 and not (fn_2218(arg196, arg197, arg199, math.max(0.4, v453 - os.clock()), true) and v399 == arg196 and v404)) do
						local v455 = fn_1392(arg197)
						local v456 = fn_533(arg198)
						local clockResult13 = os.clock()
						local v457 = false
						fn_1086()
						local eCSpamInterval = tbl60.ECSpamInterval
						local v458 = 455538484
						local function fn_1702()
							if v404 then
								if not (v458 + 365407295 ~= 20402741) then
									v458 = bit32.bxor(v458, 3664224299)
								end
								if arg199.Parent ~= character55 then
									return true
								end
								if fn_2374() then
									v454 = true
									return true
								end
								if fn_1638(arg197, v455) or v456 < fn_533(arg198) then
									v457 = true
									return true
								end
								return false
							end
							return true
						end
						v458 = 363144956
						fn_2192(arg196, eCSpamInterval, fn_1702)
						if v399 ~= arg196 or not v404 then
							fn_833()
							break
						end
						if arg199.Parent ~= character55 then
							fn_833()
							continue
						end
						local v459
						if v454 then
							v459 = v454
						else
							v459 = v457
						end
						local v460
						if v459 then
							local v461 = tbl60.ECChargeTime - (os.clock() - clockResult13)
							if 0 < v461 then
								v460 = 408616363
								local function fn_1335()
									local flag41 = not v404
									if not (bit32.bxor(v460, 484428300) ~= 496586686) then
										v460 = bit32.bxor(v460, 1847893795)
									end
									return flag41
								end
								v460 = 298314750
								fn_2192(arg196, v461, fn_1335)
							end
							fn_833()
							if v399 ~= arg196 or not v404 then
								break
							end
							if not v454 then
								v454 = fn_2192(arg196, 0.35, function()
									if v404 then
										return fn_2374()
									end
									return true
								end)
							end
							if v454 then
								break
							end
							continue
						end
						fn_833()
						v460 = 153095695
						local function fn_1971()
							if v404 then
								if fn_2374() then
									v454 = true
									return true
								end
								if v460 ~= 302919830 then
									v460 = bit32.bxor(v460, 2730371913)
								end
								return false
							end
							return true
						end
						v460 = 302919830
						fn_2192(arg196, 0.05, fn_1971)
						if v454 then
							break
						end
					end
					fn_833()
					local flag42
					if v454 then
						flag42 = v399 == arg196
						if flag42 then
							flag42 = v404 ~= nil
						end
					else
						flag42 = v454
					end
					return flag42
				end
				v449 = 124911262
				local function fn_965(arg200)
					local v462, v463 = fn_443()
					if v462 then
						if v463 then
							local mode = tbl60.Mode
							local flag43 = mode == "DH"
							if not flag43 then
								flag43 = mode == "BOTH"
							end
							local flag44 = mode == "EC"
							if not flag44 then
								flag44 = mode == "BOTH"
							end
							local v464
							if flag43 then
								v464 = fn_1023(arg200)
								if not v464 then
									v464 = nil
								end
							else
								v464 = nil
							end
							if v399 ~= arg200 then
								return nil, "stopped"
							end
							local v465
							if flag44 then
								v465 = fn_2291(arg200)
								if not v465 then
									v465 = nil
								end
							else
								v465 = nil
							end
							if v399 ~= arg200 then
								return nil, "stopped"
							end
							if flag43 and not v464 then
								return nil, "no sword"
							end
							if mode ~= "EC" or v465 then
								local v466, v467, v468, postDHSwapDelay, v469, fn_784, v470
								if flag43 and v464 then
									v466 = v464
									fn_2218(arg200, v462, v466, 1.5, false)
									if v399 ~= arg200 then
										return nil, "stopped"
									end
									fn_1236(v462, v463)
									v467 = v404
									if v467 then
										fn_1334()
										fn_2192(arg200, tbl60.SettleTime)
										if not (v399 ~= arg200) then
											if v404 then
												v468 = false
												if flag43 then
													v468 = fn_1465(arg200, v462, v464)
													if v399 ~= arg200 then
														return nil, "stopped"
													end
													if v404 then
														if v468 then
															if flag44 and v465 and 0 < tbl60.PostDHSwapDelay then
																postDHSwapDelay = tbl60.PostDHSwapDelay
																v469 = 240578958
																fn_784 = function()
																	local flag45 = not v404
																	if v469 + 100452572 ~= 231337702 then
																		v469 = bit32.bxor(v469, 3272882183)
																	end
																	return flag45
																end
																v469 = 130885130
																fn_2192(arg200, postDHSwapDelay, fn_784)
																if v399 ~= arg200 then
																	return nil, "stopped"
																end
																if v404 then
																	v470 = false
																	if flag44 then
																		v470 = false
																		if v465 then
																			v470 = fn_646(arg200, v462, v463, v465)
																			if v399 ~= arg200 then
																				return nil, "stopped"
																			end
																			if v404 then
																				if mode == "EC" and not v470 then
																					fn_1619()
																					return nil, "not started"
																				end
																				fn_2192(arg200, tbl60.HoldTime)
																				if v399 ~= arg200 then
																					return nil, "stopped"
																				end
																				if v404 then
																					fn_1619()
																					fn_871(v467)
																				end
																				v402 = true
																				return {spot = v467, dh = v468, ec = v470}
																			end
																			return nil, "blocked"
																		end
																	end
																	fn_2192(arg200, tbl60.HoldTime)
																	if v399 ~= arg200 then
																		return nil, "stopped"
																	end
																	if v404 then
																		fn_1619()
																		fn_871(v467)
																	end
																	v402 = true
																	return {spot = v467, dh = v468, ec = v470}
																end
																return nil, "blocked"
															end
															v470 = false
															if flag44 then
																v470 = false
																if v465 then
																	v470 = fn_646(arg200, v462, v463, v465)
																	if v399 ~= arg200 then
																		return nil, "stopped"
																	end
																	if v404 then
																		if mode == "EC" and not v470 then
																			fn_1619()
																			return nil, "not started"
																		end
																		fn_2192(arg200, tbl60.HoldTime)
																		if v399 ~= arg200 then
																			return nil, "stopped"
																		end
																		if v404 then
																			fn_1619()
																			fn_871(v467)
																		end
																		v402 = true
																		return {spot = v467, dh = v468, ec = v470}
																	end
																	return nil, "blocked"
																end
															end
															fn_2192(arg200, tbl60.HoldTime)
															if v399 ~= arg200 then
																return nil, "stopped"
															end
															if v404 then
																fn_1619()
																fn_871(v467)
															end
															v402 = true
															return {spot = v467, dh = v468, ec = v470}
														end
														fn_1619()
														return nil, "not started"
													end
													return nil, "blocked"
												end
												v470 = false
												if flag44 then
													v470 = false
													if v465 then
														v470 = fn_646(arg200, v462, v463, v465)
														if v399 ~= arg200 then
															return nil, "stopped"
														end
														if v404 then
															if mode == "EC" and not v470 then
																fn_1619()
																return nil, "not started"
															end
															fn_2192(arg200, tbl60.HoldTime)
															if v399 ~= arg200 then
																return nil, "stopped"
															end
															if v404 then
																fn_1619()
																fn_871(v467)
															end
															v402 = true
															return {spot = v467, dh = v468, ec = v470}
														end
														return nil, "blocked"
													end
												end
												fn_2192(arg200, tbl60.HoldTime)
												if v399 ~= arg200 then
													return nil, "stopped"
												end
												if v404 then
													fn_1619()
													fn_871(v467)
												end
												v402 = true
												return {spot = v467, dh = v468, ec = v470}
											end
											return nil, "blocked"
										end
										return nil, "stopped"
									end
									return nil, "blocked"
								else
									v466 = v465
									if v466 then
										fn_2218(arg200, v462, v466, 1.5, false)
										if v399 ~= arg200 then
											return nil, "stopped"
										end
										fn_1236(v462, v463)
										v467 = v404
										if v467 then
											fn_1334()
											fn_2192(arg200, tbl60.SettleTime)
											if not (v399 ~= arg200) then
												if v404 then
													v468 = false
													if flag43 then
														v468 = fn_1465(arg200, v462, v464)
														if v399 ~= arg200 then
															return nil, "stopped"
														end
														if v404 then
															if v468 then
																if flag44 and v465 and 0 < tbl60.PostDHSwapDelay then
																	postDHSwapDelay = tbl60.PostDHSwapDelay
																	v469 = 240578958
																	fn_784 = function()
																		local flag46 = not v404
																		if v469 + 100452572 ~= 231337702 then
																			v469 = bit32.bxor(v469, 3272882183)
																		end
																		return flag46
																	end
																	v469 = 130885130
																	fn_2192(arg200, postDHSwapDelay, fn_784)
																	if v399 ~= arg200 then
																		return nil, "stopped"
																	end
																	if v404 then
																		v470 = false
																		if flag44 then
																			v470 = false
																			if v465 then
																				v470 = fn_646(arg200, v462, v463, v465)
																				if v399 ~= arg200 then
																					return nil, "stopped"
																				end
																				if v404 then
																					if mode == "EC" and not v470 then
																						fn_1619()
																						return nil, "not started"
																					end
																					fn_2192(arg200, tbl60.HoldTime)
																					if v399 ~= arg200 then
																						return nil, "stopped"
																					end
																					if v404 then
																						fn_1619()
																						fn_871(v467)
																					end
																					v402 = true
																					return {spot = v467, dh = v468, ec = v470}
																				end
																				return nil, "blocked"
																			end
																		end
																		fn_2192(arg200, tbl60.HoldTime)
																		if v399 ~= arg200 then
																			return nil, "stopped"
																		end
																		if v404 then
																			fn_1619()
																			fn_871(v467)
																		end
																		v402 = true
																		return {spot = v467, dh = v468, ec = v470}
																	end
																	return nil, "blocked"
																end
																v470 = false
																if flag44 then
																	v470 = false
																	if v465 then
																		v470 = fn_646(arg200, v462, v463, v465)
																		if v399 ~= arg200 then
																			return nil, "stopped"
																		end
																		if v404 then
																			if mode == "EC" and not v470 then
																				fn_1619()
																				return nil, "not started"
																			end
																			fn_2192(arg200, tbl60.HoldTime)
																			if v399 ~= arg200 then
																				return nil, "stopped"
																			end
																			if v404 then
																				fn_1619()
																				fn_871(v467)
																			end
																			v402 = true
																			return {spot = v467, dh = v468, ec = v470}
																		end
																		return nil, "blocked"
																	end
																end
																fn_2192(arg200, tbl60.HoldTime)
																if v399 ~= arg200 then
																	return nil, "stopped"
																end
																if v404 then
																	fn_1619()
																	fn_871(v467)
																end
																v402 = true
																return {spot = v467, dh = v468, ec = v470}
															end
															fn_1619()
															return nil, "not started"
														end
														return nil, "blocked"
													end
													v470 = false
													if flag44 then
														v470 = false
														if v465 then
															v470 = fn_646(arg200, v462, v463, v465)
															if v399 ~= arg200 then
																return nil, "stopped"
															end
															if v404 then
																if mode == "EC" and not v470 then
																	fn_1619()
																	return nil, "not started"
																end
																fn_2192(arg200, tbl60.HoldTime)
																if v399 ~= arg200 then
																	return nil, "stopped"
																end
																if v404 then
																	fn_1619()
																	fn_871(v467)
																end
																v402 = true
																return {spot = v467, dh = v468, ec = v470}
															end
															return nil, "blocked"
														end
													end
													fn_2192(arg200, tbl60.HoldTime)
													if v399 ~= arg200 then
														return nil, "stopped"
													end
													if v404 then
														fn_1619()
														fn_871(v467)
													end
													v402 = true
													return {spot = v467, dh = v468, ec = v470}
												end
												return nil, "blocked"
											end
											return nil, "stopped"
										end
										return nil, "blocked"
									end
									fn_1236(v462, v463)
									v467 = v404
									if v467 then
										fn_1334()
										fn_2192(arg200, tbl60.SettleTime)
										if not (v399 ~= arg200) then
											if v404 then
												v468 = false
												if flag43 then
													v468 = fn_1465(arg200, v462, v464)
													if v399 ~= arg200 then
														return nil, "stopped"
													end
													if v404 then
														if v468 then
															if flag44 and v465 and 0 < tbl60.PostDHSwapDelay then
																postDHSwapDelay = tbl60.PostDHSwapDelay
																v469 = 240578958
																fn_784 = function()
																	local flag47 = not v404
																	if v469 + 100452572 ~= 231337702 then
																		v469 = bit32.bxor(v469, 3272882183)
																	end
																	return flag47
																end
																v469 = 130885130
																fn_2192(arg200, postDHSwapDelay, fn_784)
																if v399 ~= arg200 then
																	return nil, "stopped"
																end
																if v404 then
																	v470 = false
																	if flag44 then
																		v470 = false
																		if v465 then
																			v470 = fn_646(arg200, v462, v463, v465)
																			if v399 ~= arg200 then
																				return nil, "stopped"
																			end
																			if v404 then
																				if mode == "EC" and not v470 then
																					fn_1619()
																					return nil, "not started"
																				end
																				fn_2192(arg200, tbl60.HoldTime)
																				if v399 ~= arg200 then
																					return nil, "stopped"
																				end
																				if v404 then
																					fn_1619()
																					fn_871(v467)
																				end
																				v402 = true
																				return {spot = v467, dh = v468, ec = v470}
																			end
																			return nil, "blocked"
																		end
																	end
																	fn_2192(arg200, tbl60.HoldTime)
																	if v399 ~= arg200 then
																		return nil, "stopped"
																	end
																	if v404 then
																		fn_1619()
																		fn_871(v467)
																	end
																	v402 = true
																	return {spot = v467, dh = v468, ec = v470}
																end
																return nil, "blocked"
															end
															v470 = false
															if flag44 then
																v470 = false
																if v465 then
																	v470 = fn_646(arg200, v462, v463, v465)
																	if v399 ~= arg200 then
																		return nil, "stopped"
																	end
																	if v404 then
																		if mode == "EC" and not v470 then
																			fn_1619()
																			return nil, "not started"
																		end
																		fn_2192(arg200, tbl60.HoldTime)
																		if v399 ~= arg200 then
																			return nil, "stopped"
																		end
																		if v404 then
																			fn_1619()
																			fn_871(v467)
																		end
																		v402 = true
																		return {spot = v467, dh = v468, ec = v470}
																	end
																	return nil, "blocked"
																end
															end
															fn_2192(arg200, tbl60.HoldTime)
															if v399 ~= arg200 then
																return nil, "stopped"
															end
															if v404 then
																fn_1619()
																fn_871(v467)
															end
															v402 = true
															return {spot = v467, dh = v468, ec = v470}
														end
														fn_1619()
														return nil, "not started"
													end
													return nil, "blocked"
												end
												v470 = false
												if flag44 then
													v470 = false
													if v465 then
														v470 = fn_646(arg200, v462, v463, v465)
														if v399 ~= arg200 then
															return nil, "stopped"
														end
														if v404 then
															if mode == "EC" and not v470 then
																fn_1619()
																return nil, "not started"
															end
															fn_2192(arg200, tbl60.HoldTime)
															if v399 ~= arg200 then
																return nil, "stopped"
															end
															if v404 then
																fn_1619()
																fn_871(v467)
															end
															v402 = true
															return {spot = v467, dh = v468, ec = v470}
														end
														return nil, "blocked"
													end
												end
												fn_2192(arg200, tbl60.HoldTime)
												if v399 ~= arg200 then
													return nil, "stopped"
												end
												if v404 then
													fn_1619()
													fn_871(v467)
												end
												v402 = true
												return {spot = v467, dh = v468, ec = v470}
											end
											return nil, "blocked"
										end
										return nil, "stopped"
									end
									return nil, "blocked"
								end
								return nil, "stopped"
							end
							return nil, "no melee"
						end
						return nil, "dead"
					end
					return nil, "dead"
				end
				tbl61.SetMode = function(arg201)
					if arg201 ~= "DH" then
						if arg201 ~= "EC" then
							if not (arg201 ~= "BOTH") then
								tbl60.Mode = "BOTH"
							end
						else
							tbl60.Mode = "EC"
						end
					else
						tbl60.Mode = "DH"
					end
					return
				end
				tbl61.EquipStartingTool = function()
					local v471 = fn_443()
					if v471 then
						local v472
						if tbl60.Mode ~= "EC" then
							v472 = fn_1023
						else
							v472 = fn_2291
						end
						local v473 = v472()
						if v473 then
							return fn_2218(nil, v471, v473, 1.8, false)
						end
					end
					return false
				end
				tbl61.GetCooldown = function()
					local v474
					if tbl60.Mode ~= "DH" then
						if tbl60.Mode ~= "EC" then
							return math.max(fn_191(), fn_1077())
						end
						v474 = fn_1077
					else
						v474 = fn_191
					end
					return v474()
				end
				tbl61.HasCasted = function()
					return v402
				end
				tbl61.TimeUntilCast = function()
					return math.max(0, tbl61.GetCooldown() - tbl60.SettleTime)
				end
				tbl61.Cast = function()
					if v401 then
						return nil, "busy"
					end
					if tbl61.IsBlocked() then
						return nil, "blocked"
					end
					if fn_443() then
						if tbl60.Mode ~= "DH" and tbl60.Mode ~= "BOTH" or fn_1023(v399) then
							if tbl60.Mode ~= "EC" or fn_2291(v399) then
								if not (0 < tbl61.TimeUntilCast()) then
									v401 = true
									local v475, v476, v477 = pcall(fn_965, v399)
									v401 = false
									if v475 then
										return v476, v477
									end
									fn_1619()
									return nil, tostring(v476)
								end
								return nil, "cooldown"
							end
							return nil, "no melee"
						end
						return nil, "no sword"
					end
					return nil, "dead"
				end
				tbl61.IsRunning = function()
					return v400
				end
				local v478 = 524458110
				local function fn_834()
					v399 = v399 + 1
					v400 = false
					if not (v478 + 330251592 ~= 321166670) then
						v478 = bit32.bxor(v478, 2648029091)
					end
					v402 = false
					fn_1619()
					return
				end
				v478 = 286948668
				tbl61.Stop = fn_834
				tbl61.Start = function()
					if not v400 then
						v400 = true
						v402 = false
						local v479 = v399
						task.spawn(function()
							while v399 == v479 do
								local stop
								if fn_443() then
									if not (0 < tbl61.TimeUntilCast()) and not tbl61.IsBlocked() then
										local v480, v481 = tbl61.Cast()
										if v399 ~= v479 then
											break
										end
										if v480 then
											continue
										end
										if v481 ~= "no sword" and v481 ~= "no melee" then
											fn_2192(v479, 0.5)
											continue
										end
										stop = tbl61.Stop
										stop()
										continue
									end
									stop = task.wait
								else
									stop = tbl61.Stop
								end
								stop()
							end
							return
						end)
					end
					return
				end
				local v482 = 488740159
				local function fn_1100()
					tbl61.Stop()
					if v482 + 495947977 ~= 506770455 then
						v482 = bit32.bxor(v482, 4122657131)
					end
					getgenvResult3.DHZ = nil
					getgenvResult3.__DHZAim = nil
					getgenvResult3.__ECZAim = nil
					getgenvResult3.__ComboAim = nil
					return
				end
				v482 = 10822478
				tbl61.Destroy = fn_1100
				getgenvResult3.DHZ = tbl61
				return tbl61
			end
			local function fn_1036()
				for key62, value63 in ipairs(tbl59) do
					value63:Disconnect()
				end
				table.clear(tbl59)
				return
			end
			local function fn_1208(arg202, arg203)
				fn_1036()
				local newResult10 = CFrame.new(arg202)
				local function fn_748()
					local HumanoidRootPart20 = arg203:FindFirstChild("HumanoidRootPart")
					if fn_1423() and fn_562(arg203) and HumanoidRootPart20 then
						HumanoidRootPart20.CFrame = newResult10
						HumanoidRootPart20.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						HumanoidRootPart20.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					else
						fn_1036()
					end
					return
				end
				tbl59[1] = M.RunService.Stepped:Connect(fn_748)
				tbl59[2] = M.RunService.Heartbeat:Connect(fn_748)
				fn_748()
				return
			end
			local function fn_1434(arg204)
				pcall(function()
					M.VirtualInputManager:SendKeyEvent(true, arg204, false, game)
					task.wait(0.06)
					M.VirtualInputManager:SendKeyEvent(false, arg204, false, game)
					return
				end)
				return
			end
			local tbl69 = {
				[1] = {{-3000, 250, 2057, 700}, {1101, 16, 1446, 400}},
				[2] = {{-12, 29, 2840, 200}, {-376, 149, 307, 150}, {-6437, 306, -4730, 150}},
				[3] = {
					{-338, 21, 5539, 200},
					{-12550, 337, -7506, 400},
					{-5046, 315, -2993, 300},
					{-16228, 9, 443, 300},
					{28695, 14959, -81, 10000},
					{9637, -1989, 9618, 10000},
				},
			}
			local tbl70 = {
				[2753915549] = 1,
				[85211729168715] = 1,
				[4442272183] = 2,
				[79091703265657] = 2,
				[7449423635] = 3,
				[100117331123089] = 3,
			}
			local function fn_1075(arg205)
				for key63, value64 in ipairs({M.localPlayer, arg205}) do
					if value64:GetAttribute("SafeZone") ~= true and value64:GetAttribute("InSafeZone") ~= true then
						continue
					end
					return true
				end
				local HumanoidRootPart21 = arg205:FindFirstChild("HumanoidRootPart")
				if HumanoidRootPart21 then
					local _WorldOrigin2 = workspace:FindFirstChild("_WorldOrigin")
					if _WorldOrigin2 then
						_WorldOrigin2 = _WorldOrigin2:FindFirstChild("SafeZones")
					end
					local ipairsRef7 = ipairs
					local getChildrenResult
					if _WorldOrigin2 then
						getChildrenResult = _WorldOrigin2:GetChildren()
						if not getChildrenResult then
							getChildrenResult = {}
						end
					else
						getChildrenResult = {}
					end
					for key64, value65 in ipairsRef7(getChildrenResult) do
						if value65:IsA("BasePart") then
							local z, magnitude5
							if value65:IsA("Part") and value65.Shape == Enum.PartType.Ball then
								z = math.max(value65.Size.X, value65.Size.Y, value65.Size.Z) * 0.5
								magnitude5 = (HumanoidRootPart21.Position - value65.Position).Magnitude
							else
								local pointToObjectSpaceResult = value65.CFrame:PointToObjectSpace(HumanoidRootPart21.Position)
								local v483 = value65.Size * 0.5
								if not (math.abs(pointToObjectSpaceResult.X) <= v483.X) or not (math.abs(pointToObjectSpaceResult.Y) <= v483.Y) then
									continue
								end
								magnitude5 = math.abs(pointToObjectSpaceResult.Z)
								z = v483.Z
							end
							if not (magnitude5 <= z) then
								continue
							end
							return true
						end
					end
					local ipairsRef8 = ipairs
					local tbl71 = tbl69[tbl70[game.PlaceId]]
					if not tbl71 then
						tbl71 = {}
					end
					for key65, value66 in ipairsRef8(tbl71) do
						if not ((HumanoidRootPart21.Position - Vector3.new(value66[1], value66[2], value66[3])).Magnitude <= value66[4]) then
							continue
						end
						return true
					end
				end
				return false
			end
			local v484 = 70031464
			local function fn_1308(arg206)
				local function fn_1972(arg207)
					local Backpack6 = M.localPlayer:FindFirstChildOfClass("Backpack")
					local Dragonstorm = arg206:FindFirstChild("Dragonstorm")
					if not Dragonstorm then
						if Backpack6 then
							Dragonstorm = Backpack6:FindFirstChild("Dragonstorm")
						else
							Dragonstorm = Backpack6
						end
					end
					return bit32.bxor(arg207, 225595087), Dragonstorm
				end
				local v485, v486 = fn_1972(375500254)
				if not v486 then
					pcall(function()
						M.ReplicatedStorage.Remotes.CommF_:InvokeServer("LoadItem", "Dragonstorm")
						return
					end)
					local v487 = tick() + 1.5
					while true do
						task.wait(0.05)
						local v488, v489 = fn_1972(bit32.bxor(v485, 225595087))
						v486 = v489
						if v486 or v487 < tick() then
							break
						end
					end
				end
				local Humanoid25 = arg206:FindFirstChildOfClass("Humanoid")
				if v484 ~= 168992073 then
					v484 = bit32.bxor(v484, 792668043)
				end
				if v486 and Humanoid25 and v486.Parent ~= arg206 then
					pcall(Humanoid25.EquipTool, Humanoid25, v486)
					task.wait(0.25)
				end
				return
			end
			local v490 = 80130284
			v484 = 168992073
			local function fn_1132()
				local character56 = M.localPlayer.Character
				local v491 = 279652985
				local function fn_1655(arg208)
					local v492 = fn_1423()
					if v491 ~= 409439472 then
						v491 = bit32.bxor(v491, 662263269)
					end
					if v492 then
						v492 = fn_562(character56)
					end
					return v492, bit32.bxor(arg208, 139390354)
				end
				v491 = 409439472
				local v493, v494 = fn_1655(102012303)
				if v493 then
					if not v391 then
						v391 = fn_1356()
						local v495 = v391
						local v496 = 513685366
						local function fn_2198()
							if not (bit32.bxor(v496, 529228738) ~= 485784049) then
								v496 = bit32.bxor(v496, 2797239527)
							end
							return not fn_1423()
						end
						v496 = 13782179
						v495.IsBlocked = fn_2198
					end
					local v497
					if M.tbl8.IsMobile() then
						v497 = "DH"
					else
						v497 = tbl58[M.tbl4.InfRangeMode]
						if not v497 then
							v497 = "BOTH"
						end
					end
					v391.SetMode(v497)
					M.fn_907()
					fn_1308(character56)
					local v498, v499 = fn_1655(102012303)
					if v498 then
						if v391.EquipStartingTool() then
							fn_1434(Enum.KeyCode.T)
							task.wait(0.2)
							while true do
								if fn_1655(102012303) and 0.5 < v391.GetCooldown() then
									M.RunService.Heartbeat:Wait()
									continue
								end
								break
							end
							if fn_1655(102012303) then
								if v393 ~= character56 then
									local position11 = character56.HumanoidRootPart.Position
									v393 = character56
									v394 = Vector3.new(math.round(position11.X), math.ceil(position11.Y), math.round(position11.Z))
									if fn_1075(character56) then
										v394 = v394 + newResult6
									end
								end
								fn_1208(v394, character56)
								if not character56:FindFirstChild("HasBuso") then
									fn_1434(Enum.KeyCode.J)
								end
								task.wait(0.15)
								if fn_1655(102012303) then
									v391.Start()
									local v500 = tick() + 20
									local v501
									while true do
										v501 = false
										if fn_1655(102012303) then
											v501 = false
											if v391.IsRunning() then
												v501 = false
												if not (tick() < v500) then
													break
												end
												if v391.HasCasted() then
													v501 = true
													break
												end
												M.RunService.Heartbeat:Wait()
												continue
											end
											break
										end
										break
									end
									v391.Stop()
									fn_1036()
									if v501 and fn_1655(102012303) then
										character56:FindFirstChildOfClass("Humanoid").Health = 0
										local v502 = tick() + 30
										while true do
											if M.v56 and M.tbl4.InfRange and tick() < v502 and (M.localPlayer.Character == character56 or not fn_562(M.localPlayer.Character)) then
												task.wait(0.05)
												continue
											end
											break
										end
										task.wait(0.2)
									else
										task.wait(1)
									end
								end
							end
						else
							warn("[GRAVITY Inf Range] Dragonheart / Electric Claw not found")
							task.wait(1)
						end
					end
				end
				return
			end
			local newScreenGui = Instance.new("ScreenGui")
			newScreenGui.Name = "GRAVITYInfRangePlayers"
			newScreenGui.ResetOnSpawn = false
			newScreenGui.Enabled = false
			local CoreGui
			if gethui then
				local gethuiResult = gethui()
				if gethuiResult then
					CoreGui = gethuiResult
				else
					CoreGui = game:GetService("CoreGui")
				end
			else
				CoreGui = game:GetService("CoreGui")
			end
			local findFirstChildResult6 = CoreGui:FindFirstChild(newScreenGui.Name)
			if findFirstChildResult6 then
				findFirstChildResult6:Destroy()
			end
			if not pcall(function()
				newScreenGui.Parent = CoreGui
				return
			end) then
				newScreenGui.Parent = M.localPlayer:WaitForChild("PlayerGui")
			end
			local IsMobileResult = M.tbl8.IsMobile()
			local v503, v504, v505, v506, newFrame, v507, fn_982, v508, newScrollingFrame, newResult11
			if IsMobileResult then
				v503 = 10
				v504 = 16
				v505 = 34
				v506 = 46
				newFrame = Instance.new("Frame")
				newFrame.AnchorPoint = Vector2.new(1, 0)
				newFrame.Position = UDim2.new(1, -6, 0, 44)
				newFrame.Size = UDim2.new(0, 170, 0, 140)
				newFrame.BackgroundColor3 = Color3.new(0.05490196, 0.0627451, 0.09411765)
				newFrame.BackgroundTransparency = 0.2
				newFrame.BorderSizePixel = 0
				newFrame.Parent = newScreenGui
				Instance.new("UICorner", newFrame).CornerRadius = UDim.new(0, 10)
				v507 = 299573029
				fn_982 = function(arg209, arg210, arg211, arg212)
					local newTextLabel = Instance.new("TextLabel")
					if not (v507 ~= 41203441) then
						v507 = bit32.bxor(v507, 1742386817)
					end
					newTextLabel.BackgroundTransparency = 1
					newTextLabel.Position = arg210
					newTextLabel.Size = arg211
					newTextLabel.Font = Enum.Font.GothamBold
					newTextLabel.TextSize = v503
					newTextLabel.TextColor3 = Color3.new(0.9490196, 0.9490196, 0.972549)
					if not arg212 then
						arg212 = Enum.TextXAlignment.Left
					end
					newTextLabel.TextXAlignment = arg212
					newTextLabel.TextTruncate = Enum.TextTruncate.AtEnd
					newTextLabel.Parent = arg209
					return newTextLabel
				end
				local new = UDim2.new
				v507 = 410570919
				local v509 = table.pack(new(1, -20, 0, 18))
				v508 = fn_982(newFrame, UDim2.new(0, 10, 0, 4), table.unpack(v509, 1, v509.n))
				newScrollingFrame = Instance.new("ScrollingFrame")
				newScrollingFrame.BackgroundTransparency = 1
				newScrollingFrame.BorderSizePixel = 0
				newScrollingFrame.Position = UDim2.fromOffset(10, 24)
				newResult11 = UDim2.new(1, -16, 1, -28)
			else
				v503 = 12
				v504 = 20
				v505 = 44
				v506 = 62
				newFrame = Instance.new("Frame")
				newFrame.AnchorPoint = Vector2.new(1, 0.5)
				newFrame.Position = UDim2.new(1, -12, 0.5, 0)
				newFrame.Size = UDim2.new(0, 250, 0, 320)
				newFrame.BackgroundColor3 = Color3.new(0.05490196, 0.0627451, 0.09411765)
				newFrame.BackgroundTransparency = 0.2
				newFrame.BorderSizePixel = 0
				newFrame.Parent = newScreenGui
				Instance.new("UICorner", newFrame).CornerRadius = UDim.new(0, 10)
				v507 = 299573029
				fn_982 = function(arg213, arg214, arg215, arg216)
					local newTextLabel2 = Instance.new("TextLabel")
					if not (v507 ~= 41203441) then
						v507 = bit32.bxor(v507, 1742386817)
					end
					newTextLabel2.BackgroundTransparency = 1
					newTextLabel2.Position = arg214
					newTextLabel2.Size = arg215
					newTextLabel2.Font = Enum.Font.GothamBold
					newTextLabel2.TextSize = v503
					newTextLabel2.TextColor3 = Color3.new(0.9490196, 0.9490196, 0.972549)
					if not arg216 then
						arg216 = Enum.TextXAlignment.Left
					end
					newTextLabel2.TextXAlignment = arg216
					newTextLabel2.TextTruncate = Enum.TextTruncate.AtEnd
					newTextLabel2.Parent = arg213
					return newTextLabel2
				end
				local new2 = UDim2.new
				v507 = 410570919
				local v510 = table.pack(new2(1, -20, 0, 22))
				v508 = fn_982(newFrame, UDim2.new(0, 10, 0, 4), table.unpack(v510, 1, v510.n))
				newScrollingFrame = Instance.new("ScrollingFrame")
				newScrollingFrame.BackgroundTransparency = 1
				newScrollingFrame.BorderSizePixel = 0
				newScrollingFrame.Position = UDim2.fromOffset(10, 28)
				newResult11 = UDim2.new(1, -16, 1, -34)
			end
			newScrollingFrame.Size = newResult11
			newScrollingFrame.CanvasSize = UDim2.new()
			newScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
			newScrollingFrame.ScrollBarThickness = 3
			newScrollingFrame.Parent = newFrame
			Instance.new("UIListLayout", newScrollingFrame).SortOrder = Enum.SortOrder.Name
			local tbl72 = {}
			local function fn_2368(arg217)
				local newFrame2 = Instance.new("Frame")
				newFrame2.Name = string.lower(arg217.Name)
				newFrame2.BackgroundTransparency = 1
				newFrame2.Size = UDim2.new(1, -6, 0, v504)
				newFrame2.Parent = newScrollingFrame
				return {
					frame = newFrame2,
					name = fn_982(newFrame2, UDim2.new(), UDim2.new(1, -(v505 + v506 + 6), 1, 0)),
					hp = fn_982(newFrame2, UDim2.new(1, -(v505 + v506 + 6), 0, 0), UDim2.new(0, v505, 1, 0), Enum.TextXAlignment.Right),
					combat = fn_982(newFrame2, UDim2.new(1, -v506, 0, 0), UDim2.new(0, v506, 1, 0), Enum.TextXAlignment.Right),
				}
			end
			local function fn_291()
				local tbl73 = {}
				local v511, v512, v513 = ipairs(M.Players:GetPlayers())
				local v514 = 0
				for key66, value67 in v511, v512, v513 do
					if value67 ~= M.localPlayer then
						local v515 = tbl72[value67]
						if not v515 then
							v515 = fn_2368(value67)
						end
						v514 = v514 + 1
						tbl72[value67] = v515
						tbl73[value67] = true
						local character57 = value67.Character
						local Humanoid26
						if character57 then
							Humanoid26 = character57:FindFirstChildOfClass("Humanoid")
						else
							Humanoid26 = character57
						end
						v515.name.Text = value67.Name
						if Humanoid26 and Humanoid26.MaxHealth > 0 then
							local clampResult = math.clamp(Humanoid26.Health / Humanoid26.MaxHealth, 0, 1)
							v515.hp.Text = math.ceil(clampResult * 100) .. "%"
							v515.hp.TextColor3 = Color3.new(0.95686275, 0.24705882, 0.36862746):Lerp(Color3.new(0.2901961, 0.87058824, 0.5019608), clampResult)
						else
							v515.hp.Text = "--"
							v515.hp.TextColor3 = Color3.new(0.54901963, 0.54901963, 0.61960787)
						end
						if character57 then
							character57 = character57:GetAttribute("InCombat") == true
						end
						local combat2 = v515.combat
						local v516
						if character57 then
							v516 = "COMBAT"
						else
							v516 = ""
						end
						combat2.Text = v516
						v515.combat.TextColor3 = Color3.new(0.9843137, 0.57254905, 0.23529412)
						local combat3 = v515.combat
						local v517 = IsMobileResult
						if IsMobileResult then
							v517 = 8
						else
							if not v517 then
								v517 = v503
							end
						end
						combat3.TextSize = v517
						continue
					end
				end
				for key67, value68 in pairs(tbl72) do
					if tbl73[key67] then
						continue
					end
					value68.frame:Destroy()
					tbl72[key67] = nil
				end
				v508.Text = "PLAYERS (" .. v514 .. ")"
				return
			end
			task.spawn(function()
				while true do
					if newScreenGui.Parent then
						local flag48 = M.v56
						if M.v56 then
							flag48 = M.tbl4.InfRange == true
						end
						newScreenGui.Enabled = flag48
						if newScreenGui.Enabled then
							local v518, v519 = pcall(fn_291)
							if not v518 then
								warn("[GRAVITY Inf Range] " .. tostring(v519))
							end
						end
						task.wait(0.25)
						continue
					end
					break
				end
				return
			end)
			task.spawn(function()
				while true do
					task.wait(0.1)
					if fn_1423() and v395 then
						local v520, v521 = pcall(fn_1132)
						fn_1036()
						if v391 then
							v391.Stop()
						end
						if v520 then
							continue
						end
						warn("[GRAVITY Inf Range] " .. tostring(v521))
						task.wait(1)
						continue
					end
				end
			end)
			M.v388 = 32394276
			return
		end)(328233824)
		task.spawn(function()
			while true do
				task.wait(0.1)
				if pcall(function()
					local step
					if M.v268 then
						if M.v67 then
							M.fn_1557()
						end
						if M.v64 then
							step = M.fn_1446
							step()
						end
					elseif M.v56 then
						if M.tbl4.InfRange then
							if M.v67 then
								M.fn_1557()
							end
							step = M.tbl8.InfRange.Step
						else
							if not M.v67 then
								M.fn_1854()
							end
							if not M.v74 then
								if M.v64 then
									M.tbl8:UpdateEngagement(M.v64)
									if M.fn_1572(M.v64) and not not M.v64:IsDescendantOf(M.Players) then
										M.v72 = nil
										local character58 = M.v64.Character
										if character58 then
											character58 = M.v64.Character:FindFirstChild("HumanoidRootPart")
										end
										M.v65 = character58
									else
										M.fn_1446()
										M.v72 = nil
									end
								end
								if M.v64 and M.v71 > 0 and M.tbl4.LockTime <= tick() - M.v71 then
									M.tbl7[M.v64] = tick() + 30
									M.fn_1446()
									M.v72 = nil
								end
								if not (M.v64 or M.tbl8.Armed or not (M.v76 <= tick())) then
									M.v76 = tick() + 0.5
									M.v78 = tick()
									local v522 = M.fn_2140()
									if v522 then
										M.fn_2046(v522)
									end
								end
								if M.v64 and M.fn_705() and not M.tbl8.Armed then
									M.v265 = "idle"
									M.v272 = false
								end
								if not (M.v64 or not (M.v77 <= M.v78)) then
									if M.fn_2081() then
										M.v272 = true
										if not M.fn_705() then
											M.fn_2152()
										end
									else
										if not (M.fn_705() or not (M.v273 <= tick())) then
											M.fn_2152()
										end
									end
								end
							end
							step = M.fn_959
						end
						step()
					else
						M.tbl.TeleportRecoveryInProgress = false
						M.tbl.FailedTargetRoot = nil
						M.tbl.FailedTeleportCount = 0
						if M.v64 then
							step = M.fn_1446
							step()
						end
					end
					return
				end) then
					continue
				end
				M.v49 = M.fn_2318("Main loop error (auto recovered)")
			end
		end)
		M.localPlayer.CharacterAdded:Connect(function()
			M.tbl.LastFSequenceTarget = nil
			M.tbl.LastInstantTPAt = 0
			task.wait(0.2)
			M.v70 = nil
			M.fn_231()
			M.fn_525()
			M.fn_825()
			local v523 = M.fn_1516(M.localPlayer)
			if v523 then
				pcall(function()
					v523:ChangeState(Enum.HumanoidStateType.Running)
					return
				end)
			end
			M.fn_959()
			local team8 = M.localPlayer.Team
			if not (team8 and team8.Name == M.tbl4.SelectTeam) then
				M.fn_1002(M.tbl4.SelectTeam)
			end
			if M.fn_705() then
				M.v265 = "idle"
				M.tbl40.List = nil
				M.v71 = tick()
				M.v273 = tick() + 5
			end
			return
		end)
		M.v524 = 183398499
		(function(arg218)
			local v525 = 418484024
			local function fn_806()
				local v526 = M.fn_1516(M.localPlayer)
				if not v526 or not v526.Sit then
					return false
				end
				pcall(function()
					v526.Sit = false
					return
				end)
				pcall(function()
					v526:ChangeState(Enum.HumanoidStateType.GettingUp)
					return
				end)
				if v525 ~= 296542874 then
					v525 = bit32.bxor(v525, 2016062241)
				end
				return true
			end
			local bxorResult6 = 343992185
			v525 = 296542874
			local v527
			local function fn_1657()
				if bit32.bxor(bxorResult6, 480181601) ~= 232631832 then
					bxorResult6 = bit32.bxor(bxorResult6, 3585353217)
				end
				local v528 = M.fn_1516(M.localPlayer)
				if not (not v528 or v528 == v527) then
					v527 = v528
					v528:GetPropertyChangedSignal("Sit"):Connect(function()
						if v528.Sit then
							fn_806()
						end
						return
					end)
					v528.StateChanged:Connect(function(arg219, arg220)
						if not (arg220 ~= Enum.HumanoidStateType.Seated) then
							fn_806()
						end
						return
					end)
				end
				return
			end
			bxorResult6 = bit32.bxor(343992185, bit32.bxor(arg218, 396077447))
			fn_1657()
			local characterAdded = M.localPlayer.CharacterAdded
			local connect5 = characterAdded.Connect
			local v529 = 130886589
			local function fn_1969()
				v527 = nil
				task.wait(0.2)
				fn_1657()
				if not (bit32.bxor(v529, 421819900) ~= 232291982) then
					v529 = bit32.bxor(v529, 4103128397)
				end
				return
			end
			v529 = 497502353
			connect5(characterAdded, fn_1969)
			task.spawn(function()
				while true do
					task.wait(0.25)
					if M.fn_1516(M.localPlayer) ~= v527 then
						fn_1657()
					end
					fn_806()
				end
			end)
			M.v524 = bit32.bxor(arg218, 414608869)
			return
		end)(307764615)
		M.fn_464 = function(arg221)
			if arg221 then
				local name7 = arg221.Name
				if name7 ~= "Lava" then
					if not (name7 ~= "LavaParts") then
						local parent2 = arg221.Parent
						if parent2 then
							local name8 = parent2.Name
							if not (name8 ~= "CircleIsland" and name8 ~= "GhostShipInterior") then
								local parent3 = parent2.Parent
								if parent3 and parent3.Name == "Map" then
									pcall(function()
										arg221:Destroy()
										return
									end)
								end
							end
						end
					end
				else
					pcall(function()
						arg221:Destroy()
						return
					end)
				end
			end
			return
		end
		M.fn_2307 = function(arg222)
			if arg222 then
				pcall(function()
					for key68, value69 in ipairs(arg222:GetDescendants()) do
						M.fn_464(value69)
					end
					return
				end)
			end
			return
		end
		M.fn_2307(M.Workspace)
		M.fn_2307(M.ReplicatedStorage)
		pcall(function()
			M.Workspace.DescendantAdded:Connect(M.fn_464)
			M.ReplicatedStorage.DescendantAdded:Connect(M.fn_464)
			return
		end)
		task.spawn(function()
			while true do
				local wait2 = task.wait
				local v530
				if M.tbl4.FPSBoost then
					v530 = 60
				else
					v530 = 10
				end
				wait2(v530)
				M.fn_2307(M.Workspace)
			end
		end)
		M.Players.PlayerRemoving:Connect(function(arg223)
			if not (arg223 ~= M.v64) then
				M.fn_1446()
			end
			return
		end)
		M.tbl74 = {}
		M.fn_764 = function(arg224)
			local v531 = M.tbl74[arg224]
			if v531 then
				if v531.Highlight and v531.Highlight.Parent then
					v531.Highlight:Destroy()
				end
				if v531.Billboard and v531.Billboard.Parent then
					v531.Billboard:Destroy()
				end
				M.tbl74[arg224] = nil
			end
			if arg224 and arg224.Character then
				local ESP_Highlight = arg224.Character:FindFirstChild("ESP_Highlight")
				if ESP_Highlight then
					ESP_Highlight:Destroy()
				end
				local Head2 = arg224.Character:FindFirstChild("Head")
				if Head2 then
					local ESP_Billboard = Head2:FindFirstChild("ESP_Billboard")
					if ESP_Billboard then
						ESP_Billboard:Destroy()
					end
				end
			end
			return
		end
		M.fn_1808 = function(arg225)
			if arg225 ~= M.localPlayer then
				local character59 = arg225.Character
				if character59 then
					local Head3 = character59:FindFirstChild("Head")
					if Head3 then
						local tbl75 = M.tbl74[arg225]
						if not tbl75 then
							tbl75 = {}
						end
						M.tbl74[arg225] = tbl75
						if not (tbl75.Highlight and tbl75.Highlight.Parent) then
							local ESP_Highlight2 = character59:FindFirstChild("ESP_Highlight")
							if not ESP_Highlight2 then
								ESP_Highlight2 = Instance.new("Highlight")
								ESP_Highlight2.Name = "ESP_Highlight"
								ESP_Highlight2.FillColor = Color3.new(1, 0.3137255, 0.3137255)
								ESP_Highlight2.OutlineColor = Color3.new(1, 1, 1)
								ESP_Highlight2.FillTransparency = 0.6
								ESP_Highlight2.OutlineTransparency = 0.1
								ESP_Highlight2.Adornee = character59
								ESP_Highlight2.Parent = character59
							end
							tbl75.Highlight = ESP_Highlight2
						end
						if not (tbl75.Billboard and tbl75.Billboard.Parent) then
							local ESP_Billboard2 = Head3:FindFirstChild("ESP_Billboard")
							if not ESP_Billboard2 then
								ESP_Billboard2 = Instance.new("BillboardGui")
								ESP_Billboard2.Name = "ESP_Billboard"
								ESP_Billboard2.AlwaysOnTop = true
								ESP_Billboard2.Size = UDim2.new(0, 200, 0, 110)
								ESP_Billboard2.StudsOffset = Vector3.new(0, 4.5, 0)
								ESP_Billboard2.Adornee = Head3
								ESP_Billboard2.Parent = Head3
								local newTextLabel3 = Instance.new("TextLabel", ESP_Billboard2)
								newTextLabel3.Name = "InfoLabel"
								newTextLabel3.Size = UDim2.new(1, 0, 0, 80)
								newTextLabel3.BackgroundTransparency = 1
								newTextLabel3.TextStrokeTransparency = 0.1
								newTextLabel3.TextStrokeColor3 = Color3.new(0, 0, 0)
								newTextLabel3.Font = Enum.Font.GothamBold
								newTextLabel3.TextSize = M.tbl4.ESP_FontSize
								newTextLabel3.TextColor3 = Color3.new(1, 1, 1)
								newTextLabel3.RichText = true
								newTextLabel3.TextYAlignment = Enum.TextYAlignment.Bottom
								local newFrame3 = Instance.new("Frame", ESP_Billboard2)
								newFrame3.Name = "HealthBarBG"
								newFrame3.Size = UDim2.new(0, 110, 0, 5)
								newFrame3.Position = UDim2.new(0.5, -55, 0, 92)
								newFrame3.BackgroundColor3 = Color3.new(0.09803922, 0.09803922, 0.09803922)
								newFrame3.BorderSizePixel = 0
								Instance.new("UICorner", newFrame3).CornerRadius = UDim.new(1, 0)
								local newFrame4 = Instance.new("Frame", newFrame3)
								newFrame4.Name = "HealthBarFG"
								newFrame4.Size = UDim2.new(1, 0, 1, 0)
								newFrame4.BackgroundColor3 = Color3.new(0, 1, 0.50980395)
								newFrame4.BorderSizePixel = 0
								Instance.new("UICorner", newFrame4).CornerRadius = UDim.new(1, 0)
							end
							tbl75.Billboard = ESP_Billboard2
						end
					end
				end
			end
			return
		end
		M.fn_1673 = function(arg226, arg227, arg228, arg229, arg230)
			local InfoLabel = arg227:FindFirstChild("InfoLabel")
			local HealthBarBG = arg227:FindFirstChild("HealthBarBG")
			local HealthBarFG
			if HealthBarBG then
				HealthBarFG = HealthBarBG:FindFirstChild("HealthBarFG")
			else
				HealthBarFG = HealthBarBG
			end
			if InfoLabel then
				local v532 = ""
				if M.tbl4.ESP_ShowName then
					v532 = "" .. "<b>" .. arg226.Name .. "</b>\n"
				end
				if M.tbl4.ESP_ShowLevel then
					local v533 = M.fn_1818(arg226)
					if not v533 then
						v533 = "???"
					end
					v532 = v532 .. "<font color=\"#FFFFFF\">Lv. " .. tostring(v533) .. "</font>\n"
				end
				if M.tbl4.ESP_ShowPVP then
					local v534
					if M.fn_1807(arg226) then
						v534 = "<font color=\"#00FF88\">" .. M.fn_2318("[ PVP ON ]") .. "</font>\n"
					else
						v534 = "<font color=\"#FF4D4D\">" .. M.fn_2318("[ PVP OFF ]") .. "</font>\n"
					end
					v532 = v532 .. v534
				end
				local v535 = ""
				if M.tbl4.ESP_ShowHealth then
					v535 = "<font color=\"#FFFFFF\">HP: " .. math.floor(arg228.Health) .. "/" .. math.floor(arg228.MaxHealth) .. "</font> "
				end
				if M.tbl4.ESP_ShowDistance and arg230 then
					v535 = v535 .. "<font color=\"#FFFFFF\">[" .. math.floor((arg230.Position - arg229.Position).Magnitude) .. "m]</font>"
				end
				if v535 ~= "" then
					v532 = v532 .. v535
				end
				InfoLabel.Text = v532
				InfoLabel.TextSize = M.tbl4.ESP_FontSize
			end
			if HealthBarBG and HealthBarFG then
				HealthBarBG.Visible = M.tbl4.ESP_ShowHealth
				if M.tbl4.ESP_ShowHealth then
					local clampResult2 = math.clamp(arg228.Health / math.max(arg228.MaxHealth, 1), 0, 1)
					HealthBarFG.Size = UDim2.fromScale(clampResult2, 1)
					local fromRGBResult
					if 0.5 < clampResult2 then
						fromRGBResult = Color3.fromRGB(255 * (1 - clampResult2) * 2, 255, 50)
					else
						fromRGBResult = Color3.fromRGB(255, 255 * clampResult2 * 2, 50)
					end
					HealthBarFG.BackgroundColor3 = fromRGBResult
				end
			end
			return
		end
		task.spawn(function()
			while true do
				task.wait(0.1)
				if M.tbl4.ESP then
					local v536 = M.fn_1731(M.localPlayer)
					for key69, value70 in ipairs(M.Players:GetPlayers()) do
						if value70 ~= M.localPlayer then
							local character60 = value70.Character
							if character60 then
								local Head4 = character60:FindFirstChild("Head")
								local HumanoidRootPart22 = character60:FindFirstChild("HumanoidRootPart")
								local Humanoid27 = character60:FindFirstChildOfClass("Humanoid")
								if Head4 and (HumanoidRootPart22 and Humanoid27) and 0 < Humanoid27.Health then
									M.fn_1808(value70)
									local v537 = M.tbl74[value70]
									if v537 and v537.Billboard then
										M.fn_1673(value70, v537.Billboard, Humanoid27, HumanoidRootPart22, v536)
										continue
									end
									continue
								end
							end
							M.fn_764(value70)
							continue
						end
					end
					continue
				end
			end
		end)
		M.Players.PlayerRemoving:Connect(function(arg231)
			M.fn_764(arg231)
			return
		end)
		M.HttpService2 = game:GetService("HttpService")
		M.v539, M.v540 = (function(arg232)
			local tostringRef12 = tostring
			local name9 = M.localPlayer.Name
			if not name9 then
				name9 = "unknown"
			end
			local v538 = tostringRef12(name9)
			local tostringResult2 = "0"
			if M.localPlayer.UserId then
				tostringResult2 = tostring(M.localPlayer.UserId)
			end
			return v538:gsub("[^%w_%-]", "_") .. "_" .. tostringResult2, bit32.bxor(arg232, 302574930)
		end)(519592062)
		M.v541 = "workspace/AutoBountyMain" .. "/config_" .. M.v539 .. ".json"
		M.v542 = "workspace/AutoBountyMain" .. "/config_backup_" .. M.v539 .. ".json"
		M.v543 = "AutoBountyMain" .. "/config_" .. M.v539 .. ".json"
		M.fn_2028 = function()
			if type(makefolder) ~= "function" then
				return false
			end
			local function fn_340(arg233, arg234)
				if type(isfolder) ~= "function" then
					pcall(makefolder, arg234)
				else
					local v544, v545 = pcall(isfolder, arg234)
					if not (v544 and v545 == true) then
						pcall(makefolder, arg234)
					end
				end
				return bit32.bxor(arg233, 260573110)
			end
			fn_340(bit32.bxor(fn_340(125616541, "workspace"), 260573110), "workspace/AutoBountyMain")
			return true
		end
		M.v546 = nil
		M.v547 = false
		M.fn_2347 = nil
		M.fn_1664 = function(arg235)
			M.fn_2028()
			for key70, value71 in ipairs({"BountyBase", "AutoBountyBountyBase", "AutoBountyEarned", "AutoBountyRunTime"}) do
				M.tbl4[value71] = nil
			end
			local pcallRef26 = pcall
			local v548 = 519673511
			local function fn_722()
				if not (v548 + 287770439 ~= 177344341) then
					v548 = bit32.bxor(v548, 2053663619)
				end
				return M.HttpService2:JSONEncode(M.tbl4)
			end
			v548 = 381450772
			local v549, v550 = pcallRef26(fn_722)
			if v549 then
				local getgenvRef8 = getgenv
				if getgenvRef8 then
					getgenvRef8 = getgenv()
				end
				if not (type(getgenvRef8) ~= "table") then
					getgenvRef8.GRAVITYConfigJSON = v550
					local pcallRef27 = pcall
					local v551 = 416410429
					local function fn_1490()
						local v552 = table.pack(M.HttpService2:JSONDecode(v550))
						if bit32.bxor(v551, 35079603) ~= 9641747 then
							v551 = bit32.bxor(v551, 311490067)
						end
						return table.unpack(v552, 1, v552.n)
					end
					v551 = 42228384
					local v553, v554 = pcallRef27(fn_1490)
					if v553 and type(v554) == "table" then
						getgenvRef8.Config = v554
					end
				end
				if type(writefile) ~= "function" then
					M.v546 = "File API unavailable; settings are saved for this executor session only."
					M.v547 = false
					return false
				end
				local v555, v556 = pcall(writefile, M.v541, v550)
				local v557 = v555
				if v557 then
					M.v546 = nil
					M.v547 = true
				else
					local v558, v559 = pcall(writefile, M.v542, v550)
					if v558 then
						M.v541 = M.v542
						v557 = true
						M.v546 = nil
						M.v547 = true
					else
						M.v546 = tostring(tostring(v556) .. M.fn_2318(" / fallback failed too: ") .. tostring(v559))
						M.v547 = false
					end
				end
				return v557 == true
			else
				M.v546 = M.fn_2318("Serialize failed: ") .. tostring(v550)
			end
			M.v547 = false
			return false
		end
		M.fn_1783 = function(arg236)
			local getgenvRef9 = getgenv
			if getgenvRef9 then
				getgenvRef9 = getgenv()
			end
			local v560 = nil
			local gRAVITYConfigJSON = nil
			if not (type(getgenvRef9) ~= "table") then
				v560 = nil
				gRAVITYConfigJSON = nil
				if not (type(getgenvRef9.GRAVITYConfigJSON) ~= "string") then
					gRAVITYConfigJSON = getgenvRef9.GRAVITYConfigJSON
					v560 = "session"
				end
			end
			local v561
			if gRAVITYConfigJSON or type(isfile) ~= "function" or type(readfile) ~= "function" then
				v561 = gRAVITYConfigJSON
			else
				local v562, v563
				if isfile(M.v541) then
					v560 = M.v541
					if v560 then
						v562, v563 = pcall(readfile, v560)
						if v562 and type(v563) == "string" and v563 ~= "" then
							v561 = v563
						else
							v561 = gRAVITYConfigJSON
						end
					else
						v561 = gRAVITYConfigJSON
					end
				elseif isfile(M.v542) then
					v560 = M.v542
					v562, v563 = pcall(readfile, v560)
					if v562 and type(v563) == "string" and v563 ~= "" then
						v561 = v563
					else
						v561 = gRAVITYConfigJSON
					end
				elseif isfile(M.v543) then
					v560 = M.v543
					v562, v563 = pcall(readfile, v560)
					if v562 and type(v563) == "string" and v563 ~= "" then
						v561 = v563
					else
						v561 = gRAVITYConfigJSON
					end
				elseif isfile("AutoBountyMain/config.json") then
					v560 = "AutoBountyMain/config.json"
					v562, v563 = pcall(readfile, v560)
					if v562 and type(v563) == "string" and v563 ~= "" then
						v561 = v563
					else
						v561 = gRAVITYConfigJSON
					end
				elseif v560 then
					v562, v563 = pcall(readfile, v560)
					if v562 and type(v563) == "string" and v563 ~= "" then
						v561 = v563
					else
						v561 = gRAVITYConfigJSON
					end
				else
					v561 = gRAVITYConfigJSON
				end
			end
			if v561 then
				local pcallRef28 = pcall
				local v564 = 220890263
				local function fn_1550()
					local v565 = table.pack(M.HttpService2:JSONDecode(v561))
					if bit32.bxor(v564, 185674714) ~= 289587122 then
						v564 = bit32.bxor(v564, 1136009923)
					end
					return table.unpack(v565, 1, v565.n)
				end
				v564 = 441685096
				local v566, v567 = pcallRef28(fn_1550)
				if v566 and type(v567) == "table" then
					M.fn_706(v567)
					M.fn_2164(M.tbl4.HopPlayerRange)
					M.fn_1629(M.tbl4.HopBountyRange)
					local tonumberResult30 = tonumber(v567.ConfigVersion)
					if not (tonumberResult30 and not (tonumberResult30 < 2)) then
						for key71, value72 in pairs(M.tbl4.Hold) do
							for i10 in pairs(value72) do
								value72[i10] = 0.1
							end
						end
						M.tbl4.ConfigVersion = 2
					end
					M.tbl8.Performance:SetEnabled(M.tbl4.FPSBoost == true)
					local clamp5 = math.clamp
					local tonumberResult31 = tonumber(M.tbl4.CustomTweenSpeed)
					if not tonumberResult31 then
						tonumberResult31 = 200
					end
					M.tbl15.TweenSpeed = clamp5(tonumberResult31, 50, 220)
					M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, M.tbl4.WaterWalk == true)
					M.v52 = true
					M.v52 = false
					if M.fn_2347 then
						M.fn_2347()
					end
					if v560 and v560 ~= M.v541 and v560 ~= "session" then
						M.fn_1664(true)
					end
					return true
				end
			end
			return false
		end
		M.tbl81 = {
			Text = function(arg237)
				local tbl76 = {
					["and"] = true,
					["break"] = true,
					["do"] = true,
					["else"] = true,
					["elseif"] = true,
					["end"] = true,
					["false"] = true,
					["for"] = true,
					["function"] = true,
					["if"] = true,
					["in"] = true,
					["local"] = true,
					["nil"] = true,
					["not"] = true,
					["or"] = true,
					["repeat"] = true,
					["return"] = true,
					["then"] = true,
					["true"] = true,
					["until"] = true,
					["while"] = true,
				}
				local v568 = 124705237
				local function fn_1932(arg238, arg239)
					local typeResult = type(arg238)
					if not (v568 + 506742157 ~= 343300913) then
						v568 = bit32.bxor(v568, 2557863977)
					end
					local flag49 = typeResult == "string"
					if flag49 then
						flag49 = arg238:match("^[%a_][%w_]*$") ~= nil
						if flag49 then
							flag49 = not tbl76[arg238]
						end
					end
					return flag49, bit32.bxor(arg239, 184690077)
				end
				local v569 = 304758455
				local function fn_361(arg240, arg241)
					local gsubResult7 = arg241:gsub("\\", "\\\\"):gsub("\"", "\\\"")
					local gsub = gsubResult7.gsub
					local bxorResult7 = 138819708
					local function fn_1944(arg242)
						if arg242 ~= "\n" then
							if arg242 ~= "\r" then
								local flag50 = arg242 == "\t"
								if bit32.bxor(bxorResult7, 167542006) ~= 265764068 then
									bxorResult7 = bit32.bxor(bxorResult7, 200184505)
								end
								if flag50 then
									return "\t"
								end
								return string.format("\\%d", string.byte(arg242))
							end
							return "\r"
						end
						return "\n"
					end
					bxorResult7 = bit32.bxor(138819708, bit32.bxor(arg240, 517322239))
					local v570 = gsub(gsubResult7, "%c", fn_1944) .. "\""
					if not (bit32.bxor(v569, 100292283) ~= 399206026) then
						v569 = bit32.bxor(v569, 1498615483)
					end
					return "\"" .. v570
				end
				v568 = 287765753
				local v571 = 84691155
				v569 = 309985764
				local function fn_1914(arg243, arg244)
					local v572, v573 = fn_1932(arg243, bit32.bxor(arg244, 367155483))
					if v572 then
						return arg243, 332331621
					end
					local typeRef = type
					if v571 ~= 17454462 then
						v571 = bit32.bxor(v571, 1171938733)
					end
					local formatResult
					if typeRef(arg243) ~= "number" or arg243 ~= math.floor(arg243) then
						formatResult = fn_361(bit32.bxor(v573, 129792084), tostring(arg243))
					else
						formatResult = string.format("%d", arg243)
					end
					return "[" .. formatResult .. "]", 332331621
				end
				v571 = 17454462
				local v574 = 145821059
				local fn_1587
				fn_1587 = function(arg245, arg246, arg247)
					local typeResult2 = type(arg245)
					if typeResult2 ~= "number" then
						if typeResult2 ~= "boolean" then
							if typeResult2 ~= "string" then
								if typeResult2 == "table" then
									local repResult = string.rep("    ", arg246)
									local repResult2 = string.rep("    ", arg246 + 1)
									local tbl77 = {}
									local count2 = #arg245
									for i11 = 1, count2 do
										tbl77[#tbl77 + 1] = repResult2 .. fn_1587(arg245[i11], arg246 + 1, 458386832)
									end
									local tbl78 = {}
									for i12 in pairs(arg245) do
										if type(i12) ~= "number" or (not (1 <= i12) or not (i12 <= count2)) or i12 ~= math.floor(i12) then
											tbl78[#tbl78 + 1] = i12
											continue
										end
									end
									local sort = table.sort
									local v575 = 296948551
									local function fn_1837(arg248, arg249)
										local tostringResult3 = tostring(arg248)
										if not (v575 + 393645942 ~= 72692096) then
											v575 = bit32.bxor(v575, 402924773)
										end
										return tostringResult3 < tostring(arg249)
									end
									v575 = 475668757
									sort(tbl78, fn_1837)
									for key72, value73 in ipairs(tbl78) do
										local v576, v577 = fn_1914(value73, 165988675)
										tbl77[#tbl77 + 1] = repResult2 .. v576 .. " = " .. fn_1587(arg245[value73], arg246 + 1, 458386832)
									end
									if #tbl77 ~= 0 then
										return "{\n" .. table.concat(tbl77, ",\n") .. ",\n" .. repResult .. "}"
									end
									return "{}"
								end
								return "nil"
							end
							return fn_361(280546705, arg245)
						end
						if arg245 then
							return "true"
						end
						return "false"
					end
					if arg245 ~= math.huge and arg245 ~= -math.huge then
						if arg245 ~= math.floor(arg245) or not (math.abs(arg245) < 1000000000000000) then
							return string.format("%.14g", arg245)
						end
						return string.format("%d", arg245)
					end
					return "0"
				end
				local tbl79 = {}
				local pairsRef = pairs
				if not arg237 then
					arg237 = {}
				end
				for key73, value74 in pairsRef(arg237) do
					if M.fn_777(key73) then
						continue
					end
					tbl79[key73] = value74
				end
				v574 = 443100457
				return "getgenv().Config = " .. fn_1587(tbl79, 0, 458386832)
			end,
			CopyToClipboard = function(arg250)
				if not (type(arg250) ~= "string") then
					local tbl80 = {}
					local setclipboardRef = setclipboard
					local toclipboardRef = toclipboard
					local writeclipboardRef = writeclipboard
					local write_clipboard
					if type(syn) ~= "table" then
						write_clipboard = nil
					else
						write_clipboard = syn.write_clipboard
						if not write_clipboard then
							write_clipboard = nil
						end
					end
					table.move({setclipboardRef, toclipboardRef, writeclipboardRef, write_clipboard}, 1, 4, 1, tbl80)
					for key74, value75 in ipairs(tbl80) do
						if type(value75) ~= "function" or not select(1, pcall(value75, arg250)) then
							continue
						end
						return true
					end
				end
				return false
			end,
		}
		task.spawn(function()
			while true do
				task.wait(1)
				if M.v52 then
					continue
				end
				local v578, v579 = pcall(function()
					return M.HttpService2:JSONEncode(M.tbl4)
				end)
				if v578 and v579 and v579 ~= getgenv().GRAVITYLastSavedSnapshot then
					M.fn_1664(true)
					getgenv().GRAVITYLastSavedSnapshot = v579
					continue
				end
			end
		end)
		task.spawn(function()
			task.wait(0.5)
			M.fn_1783(true)
			if M.v55 then
				M.v52 = true
				M.fn_706(M.v55)
			end
			M.tbl.GravityFEnabled = M.tbl4.GravityF ~= false
			if M.tbl.GravityFEnabled then
				M.tbl4.HoldWeapon = "Blox Fruit"
			end
			M.tbl.RefreshTeamDelay()
			local getgenvRef10 = getgenv
			if getgenvRef10 then
				getgenvRef10 = getgenv()
			end
			local flag51 = M.tbl4.AutoBounty == true
			if not flag51 then
				flag51 = type(getgenvRef10) == "table"
				if flag51 then
					flag51 = getgenvRef10.AutoBountyResume == true
				end
			end
			M.tbl4.AutoBounty = flag51
			M.v56 = flag51
			if not (type(getgenvRef10) ~= "table") then
				getgenvRef10.AutoBountyResume = nil
			end
			M.v52 = false
			M.v60 = true
			if M.v56 then
				M.v71 = tick()
				M.fn_1854()
				M.fn_438()
				M.fn_907()
			end
			M.fn_1664(true)
			local pcallRef29 = pcall
			local v580 = 329813397
			local function fn_577()
				if not (v580 + 496333922 ~= 307035911) then
					v580 = bit32.bxor(v580, 1883688075)
				end
				return M.HttpService2:JSONEncode(M.tbl4)
			end
			v580 = 70804839
			local v581, v582 = pcallRef29(fn_577)
			if v581 then
				getgenv().GRAVITYLastSavedSnapshot = v582
			end
			if M.fn_2347 then
				M.fn_2347()
			end
			M.fn_645(M.fn_1002, M.tbl4.SelectTeam)
			return
		end)
		if getgenv then
			getgenv().AutoBountyMainReady = true
		end
		M.tbl82 = {}
		M.fn_802 = function(arg251)
			if arg251 ~= "LockTimeBounty" then
				local v583, v584 = arg251:match("^(%a+)Hold(%a)$")
				if v583 then
					return nil, ({Melee = "Melee", Sword = "Sword", Fruit = "Blox Fruit", Gun = "Gun"})[v583], v584
				end
				local matchResult2 = arg251:match("^(%a+)V4Only$")
				if matchResult2 then
					return nil, ({Melee = "Melee", Sword = "Sword", Fruit = "Blox Fruit", Gun = "Gun"})[matchResult2]
				end
				return arg251
			end
			return "LockTime"
		end
		M.tbl82.Get = function(arg252)
			local gravityFEnabled
			if arg252 == "GravityF" then
				gravityFEnabled = M.tbl.GravityFEnabled
			else
				if arg252 ~= "HoldWeapon" or not M.tbl.GravityFEnabled then
					local v585, v586, v587 = M.fn_802(arg252)
					if v587 then
						local v588 = M.tbl4.Hold[v586]
						if v588 then
							v588 = M.tbl4.Hold[v586][v587]
						end
						return v588
					end
					local theme
					if v586 then
						theme = M.tbl4.V4Only[v586]
					else
						if v585 ~= "Theme" then
							local uI_Orb
							if v585 ~= "UI_Island" then
								if v585 ~= "UI_IslandAuto" then
									if v585 ~= "UI_Anim" then
										if v585 ~= "UI_Orb" then
											gravityFEnabled = M.tbl4[v585]
											return gravityFEnabled
										end
										uI_Orb = M.tbl4.UI_Orb
										if uI_Orb ~= nil then
											gravityFEnabled = M.tbl4[v585]
											return gravityFEnabled
										end
										return true
									end
									uI_Orb = M.tbl4.UI_Anim
									if uI_Orb ~= nil then
										gravityFEnabled = M.tbl4[v585]
										return gravityFEnabled
									end
									return true
								end
								uI_Orb = M.tbl4.UI_IslandAuto
								if uI_Orb ~= nil then
									gravityFEnabled = M.tbl4[v585]
									return gravityFEnabled
								end
								return true
							else
								uI_Orb = M.tbl4.UI_Island
								if uI_Orb ~= nil then
									gravityFEnabled = M.tbl4[v585]
									return gravityFEnabled
								end
								return true
							end
							gravityFEnabled = M.tbl4[v585]
							return gravityFEnabled
						end
						theme = M.tbl4.Theme
						if theme then
							return theme
						end
						return "Abyss"
					end
					return theme
				end
				return "Blox Fruit"
			end
			return gravityFEnabled
		end
		M.tbl82.ParseSkillOrder = function(arg253)
			local tbl83 = {}
			local v589 = nil
			local tbl84 = {
				Melee = {Z = true, X = true, C = true, V = true, F = true},
				Sword = {Z = true, X = true},
				["Blox Fruit"] = {Z = true, X = true, C = true, V = true, F = true},
				Gun = {Z = true, X = true},
			}
			local v590 = 871429
			local function fn_436(arg254, arg255)
				local upper = string.upper
				if bit32.bxor(v590, 11359016) ~= 345263808 then
					v590 = bit32.bxor(v590, 421400027)
				end
				local v591 = upper(arg255)
				if v589 and tbl84[v589] and tbl84[v589][v591] then
					tbl83[#tbl83 + 1] = v589 .. ":" .. v591
				end
				return
			end
			local typeResult3 = type(arg253)
			v590 = 339287528
			if typeResult3 ~= "table" then
				if not (type(arg253) ~= "string") then
					for i13 in string.lower(arg253):gmatch("[%a]+") do
						if i13 ~= "melee" then
							if i13 ~= "sword" then
								if i13 ~= "gun" then
									if i13 ~= "fruit" then
										if #i13 ~= 1 or not string.find("zxcvf", i13, 1, true) then
											continue
										end
										fn_436(315101506, i13)
										continue
									end
									v589 = "Blox Fruit"
									continue
								end
								v589 = "Gun"
								continue
							end
							v589 = "Sword"
							continue
						end
						v589 = "Melee"
					end
				end
			else
				for key75, value76 in ipairs(arg253) do
					local v592, v593 = tostring(value76):match("^(.-):([%a])$")
					if v592 and tbl84[v592] then
						v589 = v592
						fn_436(315101506, v593)
						continue
					end
				end
			end
			return tbl83
		end
		M.tbl85 = {
			"7ef8f80dee2847768dc6b834b79efff3",
			"0b03f25ada1444e7bb15294dcbb90e2b",
			"574f6c0aa0294e988e8a3bad8f2ae464",
			"3745ac298f8c44c79dd51b839c4ed9b4",
			"eaa0e3e2e5864e47bdb548b8c6ebb479",
			"d4988a3d5a87495f91b78f37f268794c",
		}
		M.fn_393 = function()
			task.spawn(function()
				for key76, value77 in ipairs(M.tbl85) do
					local v594, v595 = pcall(function()
						return M.CommF_:InvokeServer("LoadItem", value77, nil)
					end)
					if v594 and v595 ~= nil and v595 ~= false then
						break
					end
					task.wait(0.15)
				end
				return
			end)
			return
		end
		M.tbl82.Set = function(arg256, arg257)
			local v596, v597, v598 = M.fn_802(arg256)
			local v599, getgenvRef11, v600, gRAVITYUI5
			if v598 then
				local v601 = M.tbl4.Hold[v597]
				local clamp6 = math.clamp
				local tonumberResult32 = tonumber(arg257)
				if not tonumberResult32 then
					tonumberResult32 = 0.1
				end
				v601[v598] = clamp6(tonumberResult32, 0.1, 1)
				if arg256 ~= "AutoBounty" then
					if arg256 ~= "SelectTeam" or not M.v60 then
						if arg256 ~= "HopPlayerRange" then
							if arg256 ~= "HopBountyRange" then
								if arg256 == "FPSBoost" then
									M.tbl8.Performance:SetEnabled(arg257 == true)
								else
									if not (arg256 ~= "WaterWalk") then
										M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
									end
								end
							else
								v599 = M.fn_1629
								v599(arg257)
							end
						else
							v599 = M.fn_2164
							v599(arg257)
						end
					else
						M.fn_645(M.fn_1002, arg257)
					end
				else
					M.v56 = arg257 == true
					M.tbl4.AutoBounty = M.v56
					getgenvRef11 = getgenv
					if getgenvRef11 then
						getgenvRef11 = getgenv()
					end
					if type(getgenvRef11) == "table" then
						if M.v56 then
							v600 = true
						else
							v600 = nil
						end
						getgenvRef11.AutoBountyResume = v600
					end
					if M.v56 then
						M.v71 = tick()
						M.fn_1854()
						M.fn_438()
						M.fn_907()
						if type(getgenvRef11) == "table" then
							gRAVITYUI5 = getgenvRef11.GRAVITYUI
							if gRAVITYUI5 and type(gRAVITYUI5.SetOpen) == "function" then
								pcall(gRAVITYUI5.SetOpen, false)
							end
						end
					else
						M.fn_1557()
						M.fn_1446()
					end
					if arg256 ~= "HopPlayerRange" then
						if arg256 ~= "HopBountyRange" then
							if arg256 == "FPSBoost" then
								M.tbl8.Performance:SetEnabled(arg257 == true)
							else
								if not (arg256 ~= "WaterWalk") then
									M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
								end
							end
						else
							v599 = M.fn_1629
							v599(arg257)
						end
					else
						v599 = M.fn_2164
						v599(arg257)
					end
				end
			elseif v597 then
				M.tbl4.V4Only[v597] = arg257 == true
				if arg256 ~= "AutoBounty" then
					if arg256 ~= "SelectTeam" or not M.v60 then
						if arg256 ~= "HopPlayerRange" then
							if arg256 ~= "HopBountyRange" then
								if arg256 == "FPSBoost" then
									M.tbl8.Performance:SetEnabled(arg257 == true)
								else
									if not (arg256 ~= "WaterWalk") then
										M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
									end
								end
							else
								v599 = M.fn_1629
								v599(arg257)
							end
						else
							v599 = M.fn_2164
							v599(arg257)
						end
					else
						M.fn_645(M.fn_1002, arg257)
					end
				else
					M.v56 = arg257 == true
					M.tbl4.AutoBounty = M.v56
					getgenvRef11 = getgenv
					if getgenvRef11 then
						getgenvRef11 = getgenv()
					end
					if type(getgenvRef11) == "table" then
						if M.v56 then
							v600 = true
						else
							v600 = nil
						end
						getgenvRef11.AutoBountyResume = v600
					end
					if M.v56 then
						M.v71 = tick()
						M.fn_1854()
						M.fn_438()
						M.fn_907()
						if type(getgenvRef11) == "table" then
							gRAVITYUI5 = getgenvRef11.GRAVITYUI
							if gRAVITYUI5 and type(gRAVITYUI5.SetOpen) == "function" then
								pcall(gRAVITYUI5.SetOpen, false)
							end
						end
					else
						M.fn_1557()
						M.fn_1446()
					end
					if arg256 ~= "HopPlayerRange" then
						if arg256 ~= "HopBountyRange" then
							if arg256 == "FPSBoost" then
								M.tbl8.Performance:SetEnabled(arg257 == true)
							else
								if not (arg256 ~= "WaterWalk") then
									M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
								end
							end
						else
							v599 = M.fn_1629
							v599(arg257)
						end
					else
						v599 = M.fn_2164
						v599(arg257)
					end
				end
			elseif arg256 == "CustomTweenSpeed" then
				if not M.tbl4.BypassTweenSpeed then
					local clamp7 = math.clamp
					local floor3 = math.floor
					local tonumberResult33 = tonumber(arg257)
					if not tonumberResult33 then
						tonumberResult33 = 200
					end
					M.tbl4.CustomTweenSpeed = clamp7(floor3(tonumberResult33), 50, 220)
					M.tbl15.TweenSpeed = M.tbl4.CustomTweenSpeed
				end
				if arg256 ~= "AutoBounty" then
					if arg256 ~= "SelectTeam" or not M.v60 then
						if arg256 ~= "HopPlayerRange" then
							if arg256 ~= "HopBountyRange" then
								if arg256 == "FPSBoost" then
									M.tbl8.Performance:SetEnabled(arg257 == true)
								else
									if not (arg256 ~= "WaterWalk") then
										M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
									end
								end
							else
								v599 = M.fn_1629
								v599(arg257)
							end
						else
							v599 = M.fn_2164
							v599(arg257)
						end
					else
						M.fn_645(M.fn_1002, arg257)
					end
				else
					M.v56 = arg257 == true
					M.tbl4.AutoBounty = M.v56
					getgenvRef11 = getgenv
					if getgenvRef11 then
						getgenvRef11 = getgenv()
					end
					if type(getgenvRef11) == "table" then
						if M.v56 then
							v600 = true
						else
							v600 = nil
						end
						getgenvRef11.AutoBountyResume = v600
					end
					if M.v56 then
						M.v71 = tick()
						M.fn_1854()
						M.fn_438()
						M.fn_907()
						if type(getgenvRef11) == "table" then
							gRAVITYUI5 = getgenvRef11.GRAVITYUI
							if gRAVITYUI5 and type(gRAVITYUI5.SetOpen) == "function" then
								pcall(gRAVITYUI5.SetOpen, false)
							end
						end
					else
						M.fn_1557()
						M.fn_1446()
					end
					if arg256 ~= "HopPlayerRange" then
						if arg256 ~= "HopBountyRange" then
							if arg256 == "FPSBoost" then
								M.tbl8.Performance:SetEnabled(arg257 == true)
							else
								if not (arg256 ~= "WaterWalk") then
									M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
								end
							end
						else
							v599 = M.fn_1629
							v599(arg257)
						end
					else
						v599 = M.fn_2164
						v599(arg257)
					end
				end
			elseif arg256 ~= "BypassTweenSpeed" then
				local holdWeapon
				if arg256 ~= "GravityF" then
					if arg256 ~= "HoldWeapon" then
						if arg256 == "InfRangeMode" then
							if M.tbl8.IsMobile() and tostring(arg257) ~= "DragonHeart" and tostring(arg257) ~= "DH Only" then
								M.tbl4.InfRangeMode = "DragonHeart"
								local getgenvRef12 = getgenv
								if getgenvRef12 then
									getgenvRef12 = getgenv()
								end
								local typeResult4 = type(getgenvRef12)
								if arg256 == "InfRangeMode" then
									local gRAVITYUI6, infRangeMode
									if typeResult4 ~= "table" then
										gRAVITYUI6 = nil
										if gRAVITYUI6 then
											if gRAVITYUI6.Elements then
												infRangeMode = gRAVITYUI6.Elements.InfRangeMode
												if infRangeMode then
													if not (type(infRangeMode.Set) ~= "function") then
														pcall(infRangeMode.Set, "DragonHeart")
													end
													if not (type(gRAVITYUI6.Notify) ~= "function") then
														pcall(gRAVITYUI6.Notify, "Electric Claw and Both are only available on PC", 3)
													end
												elseif gRAVITYUI6 then
													if not (type(gRAVITYUI6.Notify) ~= "function") then
														pcall(gRAVITYUI6.Notify, "Electric Claw and Both are only available on PC", 3)
													end
												end
											elseif gRAVITYUI6 then
												if not (type(gRAVITYUI6.Notify) ~= "function") then
													pcall(gRAVITYUI6.Notify, "Electric Claw and Both are only available on PC", 3)
												end
											end
										elseif gRAVITYUI6 then
											if not (type(gRAVITYUI6.Notify) ~= "function") then
												pcall(gRAVITYUI6.Notify, "Electric Claw and Both are only available on PC", 3)
											end
										end
									else
										gRAVITYUI6 = getgenvRef12.GRAVITYUI
										if gRAVITYUI6 then
											if gRAVITYUI6.Elements then
												infRangeMode = gRAVITYUI6.Elements.InfRangeMode
												if infRangeMode then
													if not (type(infRangeMode.Set) ~= "function") then
														pcall(infRangeMode.Set, "DragonHeart")
													end
													if not (type(gRAVITYUI6.Notify) ~= "function") then
														pcall(gRAVITYUI6.Notify, "Electric Claw and Both are only available on PC", 3)
													end
												elseif gRAVITYUI6 then
													if not (type(gRAVITYUI6.Notify) ~= "function") then
														pcall(gRAVITYUI6.Notify, "Electric Claw and Both are only available on PC", 3)
													end
												end
											elseif gRAVITYUI6 then
												if not (type(gRAVITYUI6.Notify) ~= "function") then
													pcall(gRAVITYUI6.Notify, "Electric Claw and Both are only available on PC", 3)
												end
											end
										else
											gRAVITYUI6 = nil
											if gRAVITYUI6 then
												if gRAVITYUI6.Elements then
													infRangeMode = gRAVITYUI6.Elements.InfRangeMode
													if infRangeMode then
														if not (type(infRangeMode.Set) ~= "function") then
															pcall(infRangeMode.Set, "DragonHeart")
														end
														if not (type(gRAVITYUI6.Notify) ~= "function") then
															pcall(gRAVITYUI6.Notify, "Electric Claw and Both are only available on PC", 3)
														end
													elseif gRAVITYUI6 then
														if not (type(gRAVITYUI6.Notify) ~= "function") then
															pcall(gRAVITYUI6.Notify, "Electric Claw and Both are only available on PC", 3)
														end
													end
												elseif gRAVITYUI6 then
													if not (type(gRAVITYUI6.Notify) ~= "function") then
														pcall(gRAVITYUI6.Notify, "Electric Claw and Both are only available on PC", 3)
													end
												end
											elseif gRAVITYUI6 then
												if not (type(gRAVITYUI6.Notify) ~= "function") then
													pcall(gRAVITYUI6.Notify, "Electric Claw and Both are only available on PC", 3)
												end
											end
										end
									end
									if arg256 ~= "AutoBounty" then
										if arg256 ~= "SelectTeam" or not M.v60 then
											if arg256 ~= "HopPlayerRange" then
												if arg256 ~= "HopBountyRange" then
													if arg256 == "FPSBoost" then
														M.tbl8.Performance:SetEnabled(arg257 == true)
													else
														if not (arg256 ~= "WaterWalk") then
															M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
														end
													end
												else
													v599 = M.fn_1629
													v599(arg257)
												end
											else
												v599 = M.fn_2164
												v599(arg257)
											end
										else
											M.fn_645(M.fn_1002, arg257)
										end
									else
										M.v56 = arg257 == true
										M.tbl4.AutoBounty = M.v56
										getgenvRef11 = getgenv
										if getgenvRef11 then
											getgenvRef11 = getgenv()
										end
										if type(getgenvRef11) == "table" then
											if M.v56 then
												v600 = true
											else
												v600 = nil
											end
											getgenvRef11.AutoBountyResume = v600
										end
										if M.v56 then
											M.v71 = tick()
											M.fn_1854()
											M.fn_438()
											M.fn_907()
											if type(getgenvRef11) == "table" then
												gRAVITYUI5 = getgenvRef11.GRAVITYUI
												if gRAVITYUI5 and type(gRAVITYUI5.SetOpen) == "function" then
													pcall(gRAVITYUI5.SetOpen, false)
												end
											end
										else
											M.fn_1557()
											M.fn_1446()
										end
										if arg256 ~= "HopPlayerRange" then
											if arg256 ~= "HopBountyRange" then
												if arg256 == "FPSBoost" then
													M.tbl8.Performance:SetEnabled(arg257 == true)
												else
													if not (arg256 ~= "WaterWalk") then
														M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
													end
												end
											else
												v599 = M.fn_1629
												v599(arg257)
											end
										else
											v599 = M.fn_2164
											v599(arg257)
										end
									end
								else
									M.v56 = arg257 == true
									M.tbl4.AutoBounty = M.v56
									local getgenvRef13 = getgenv
									if getgenvRef13 then
										getgenvRef13 = getgenv()
									end
									if type(getgenvRef13) == "table" then
										if M.v56 then
											getgenvRef13.AutoBountyResume = true
										else
											getgenvRef13.AutoBountyResume = nil
										end
									end
									if M.v56 then
										M.v71 = tick()
										M.fn_1854()
										M.fn_438()
										M.fn_907()
										if type(getgenvRef13) == "table" then
											local gRAVITYUI7 = getgenvRef13.GRAVITYUI
											if gRAVITYUI7 and type(gRAVITYUI7.SetOpen) == "function" then
												pcall(gRAVITYUI7.SetOpen, false)
											end
										end
									else
										M.fn_1557()
										M.fn_1446()
									end
									if arg256 ~= "SelectTeam" or not M.v60 then
										if arg256 ~= "HopPlayerRange" then
											if arg256 ~= "HopBountyRange" then
												if arg256 == "FPSBoost" then
													M.tbl8.Performance:SetEnabled(arg257 == true)
												else
													if not (arg256 ~= "WaterWalk") then
														M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
													end
												end
											else
												v599 = M.fn_1629
												v599(arg257)
											end
										else
											v599 = M.fn_2164
											v599(arg257)
										end
									else
										M.fn_645(M.fn_1002, arg257)
									end
								end
							else
								M.tbl4.InfRangeMode = arg257
								if arg256 ~= "AutoBounty" then
									if arg256 ~= "SelectTeam" or not M.v60 then
										if arg256 ~= "HopPlayerRange" then
											if arg256 ~= "HopBountyRange" then
												if arg256 == "FPSBoost" then
													M.tbl8.Performance:SetEnabled(arg257 == true)
												else
													if not (arg256 ~= "WaterWalk") then
														M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
													end
												end
											else
												v599 = M.fn_1629
												v599(arg257)
											end
										else
											v599 = M.fn_2164
											v599(arg257)
										end
									else
										M.fn_645(M.fn_1002, arg257)
									end
								else
									M.v56 = arg257 == true
									M.tbl4.AutoBounty = M.v56
									getgenvRef11 = getgenv
									if getgenvRef11 then
										getgenvRef11 = getgenv()
									end
									if type(getgenvRef11) == "table" then
										if M.v56 then
											v600 = true
										else
											v600 = nil
										end
										getgenvRef11.AutoBountyResume = v600
									end
									if M.v56 then
										M.v71 = tick()
										M.fn_1854()
										M.fn_438()
										M.fn_907()
										if type(getgenvRef11) == "table" then
											gRAVITYUI5 = getgenvRef11.GRAVITYUI
											if gRAVITYUI5 and type(gRAVITYUI5.SetOpen) == "function" then
												pcall(gRAVITYUI5.SetOpen, false)
											end
										end
									else
										M.fn_1557()
										M.fn_1446()
									end
									if arg256 ~= "HopPlayerRange" then
										if arg256 ~= "HopBountyRange" then
											if arg256 == "FPSBoost" then
												M.tbl8.Performance:SetEnabled(arg257 == true)
											else
												if not (arg256 ~= "WaterWalk") then
													M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
												end
											end
										else
											v599 = M.fn_1629
											v599(arg257)
										end
									else
										v599 = M.fn_2164
										v599(arg257)
									end
								end
							end
						else
							if arg256 ~= "SkillOrder" then
								M.tbl4[v596] = arg257
							else
								M.tbl4.SkillOrder = M.tbl82.ParseSkillOrder(arg257)
								if not (#M.tbl4.SkillOrder ~= 0) then
									M.tbl4.UseSkillCombo = false
									if getgenv then
										local getgenvResult4 = getgenv()
										if getgenvResult4 then
											local gRAVITYUI8 = getgenvResult4.GRAVITYUI
											if gRAVITYUI8 and gRAVITYUI8.Elements then
												local useSkillCombo = gRAVITYUI8.Elements.UseSkillCombo
												if useSkillCombo and type(useSkillCombo.Set) == "function" then
													pcall(useSkillCombo.Set, false)
												end
											end
										end
									end
								end
								M.tbl49.Index = 0
								if getgenv then
									local getgenvResult5 = getgenv()
									if getgenvResult5 then
										local gRAVITYUI9 = getgenvResult5.GRAVITYUI
										if gRAVITYUI9 and gRAVITYUI9.Elements then
											local skillComboList = gRAVITYUI9.Elements.SkillComboList
											if skillComboList and type(skillComboList.Set) == "function" then
												pcall(skillComboList.Set, M.tbl4.SkillOrder)
											end
										end
									end
								end
							end
							if arg256 ~= "AutoBounty" then
								if arg256 ~= "SelectTeam" or not M.v60 then
									if arg256 ~= "HopPlayerRange" then
										if arg256 ~= "HopBountyRange" then
											if arg256 == "FPSBoost" then
												M.tbl8.Performance:SetEnabled(arg257 == true)
											else
												if not (arg256 ~= "WaterWalk") then
													M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
												end
											end
										else
											v599 = M.fn_1629
											v599(arg257)
										end
									else
										v599 = M.fn_2164
										v599(arg257)
									end
								else
									M.fn_645(M.fn_1002, arg257)
								end
							else
								M.v56 = arg257 == true
								M.tbl4.AutoBounty = M.v56
								getgenvRef11 = getgenv
								if getgenvRef11 then
									getgenvRef11 = getgenv()
								end
								if type(getgenvRef11) == "table" then
									if M.v56 then
										v600 = true
									else
										v600 = nil
									end
									getgenvRef11.AutoBountyResume = v600
								end
								if M.v56 then
									M.v71 = tick()
									M.fn_1854()
									M.fn_438()
									M.fn_907()
									if type(getgenvRef11) == "table" then
										gRAVITYUI5 = getgenvRef11.GRAVITYUI
										if gRAVITYUI5 and type(gRAVITYUI5.SetOpen) == "function" then
											pcall(gRAVITYUI5.SetOpen, false)
										end
									end
								else
									M.fn_1557()
									M.fn_1446()
								end
								if arg256 ~= "HopPlayerRange" then
									if arg256 ~= "HopBountyRange" then
										if arg256 == "FPSBoost" then
											M.tbl8.Performance:SetEnabled(arg257 == true)
										else
											if not (arg256 ~= "WaterWalk") then
												M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
											end
										end
									else
										v599 = M.fn_1629
										v599(arg257)
									end
								else
									v599 = M.fn_2164
									v599(arg257)
								end
							end
						end
					else
						if M.tbl.GravityFEnabled then
							M.tbl4.HoldWeapon = "Blox Fruit"
							local getgenvRef14 = getgenv
							if getgenvRef14 then
								getgenvRef14 = getgenv()
							end
							local gRAVITYUI10
							if type(getgenvRef14) ~= "table" then
								gRAVITYUI10 = nil
								if gRAVITYUI10 then
									if gRAVITYUI10.Elements then
										holdWeapon = gRAVITYUI10.Elements.HoldWeapon
										if holdWeapon then
											if not (type(holdWeapon.Set) ~= "function") then
												pcall(holdWeapon.Set, "Blox Fruit")
											end
										end
									end
								end
							else
								gRAVITYUI10 = getgenvRef14.GRAVITYUI
								if gRAVITYUI10 then
									if gRAVITYUI10.Elements then
										holdWeapon = gRAVITYUI10.Elements.HoldWeapon
										if holdWeapon then
											if not (type(holdWeapon.Set) ~= "function") then
												pcall(holdWeapon.Set, "Blox Fruit")
											end
										end
									end
								else
									gRAVITYUI10 = nil
									if gRAVITYUI10 then
										if gRAVITYUI10.Elements then
											holdWeapon = gRAVITYUI10.Elements.HoldWeapon
											if holdWeapon then
												if not (type(holdWeapon.Set) ~= "function") then
													pcall(holdWeapon.Set, "Blox Fruit")
												end
											end
										end
									end
								end
							end
						else
							M.tbl4.HoldWeapon = arg257
						end
						if arg256 ~= "AutoBounty" then
							if arg256 ~= "SelectTeam" or not M.v60 then
								if arg256 ~= "HopPlayerRange" then
									if arg256 ~= "HopBountyRange" then
										if arg256 == "FPSBoost" then
											M.tbl8.Performance:SetEnabled(arg257 == true)
										else
											if not (arg256 ~= "WaterWalk") then
												M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
											end
										end
									else
										v599 = M.fn_1629
										v599(arg257)
									end
								else
									v599 = M.fn_2164
									v599(arg257)
								end
							else
								M.fn_645(M.fn_1002, arg257)
							end
						else
							M.v56 = arg257 == true
							M.tbl4.AutoBounty = M.v56
							getgenvRef11 = getgenv
							if getgenvRef11 then
								getgenvRef11 = getgenv()
							end
							if type(getgenvRef11) == "table" then
								if M.v56 then
									v600 = true
								else
									v600 = nil
								end
								getgenvRef11.AutoBountyResume = v600
							end
							if M.v56 then
								M.v71 = tick()
								M.fn_1854()
								M.fn_438()
								M.fn_907()
								if type(getgenvRef11) == "table" then
									gRAVITYUI5 = getgenvRef11.GRAVITYUI
									if gRAVITYUI5 and type(gRAVITYUI5.SetOpen) == "function" then
										pcall(gRAVITYUI5.SetOpen, false)
									end
								end
							else
								M.fn_1557()
								M.fn_1446()
							end
							if arg256 ~= "HopPlayerRange" then
								if arg256 ~= "HopBountyRange" then
									if arg256 == "FPSBoost" then
										M.tbl8.Performance:SetEnabled(arg257 == true)
									else
										if not (arg256 ~= "WaterWalk") then
											M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
										end
									end
								else
									v599 = M.fn_1629
									v599(arg257)
								end
							else
								v599 = M.fn_2164
								v599(arg257)
							end
						end
					end
				else
					M.tbl.GravityFEnabled = arg257 == true
					M.tbl4.GravityF = M.tbl.GravityFEnabled
					if M.tbl.GravityFEnabled then
						M.tbl4.HoldWeapon = "Blox Fruit"
					end
					local getgenvRef15 = getgenv
					if getgenvRef15 then
						getgenvRef15 = getgenv()
					end
					local gRAVITYUI11
					if type(getgenvRef15) ~= "table" then
						gRAVITYUI11 = nil
						if gRAVITYUI11 then
							if gRAVITYUI11.Elements then
								holdWeapon = gRAVITYUI11.Elements.HoldWeapon
								if holdWeapon then
									if not (type(holdWeapon.SetLocked) ~= "function") then
										pcall(holdWeapon.SetLocked, M.tbl.GravityFEnabled)
									end
									if M.tbl.GravityFEnabled then
										if not (type(holdWeapon.Set) ~= "function") then
											pcall(holdWeapon.Set, "Blox Fruit")
										end
									end
								end
							end
						end
					else
						gRAVITYUI11 = getgenvRef15.GRAVITYUI
						if gRAVITYUI11 then
							if gRAVITYUI11.Elements then
								holdWeapon = gRAVITYUI11.Elements.HoldWeapon
								if holdWeapon then
									if not (type(holdWeapon.SetLocked) ~= "function") then
										pcall(holdWeapon.SetLocked, M.tbl.GravityFEnabled)
									end
									if M.tbl.GravityFEnabled then
										if not (type(holdWeapon.Set) ~= "function") then
											pcall(holdWeapon.Set, "Blox Fruit")
										end
									end
								end
							end
						else
							gRAVITYUI11 = nil
							if gRAVITYUI11 then
								if gRAVITYUI11.Elements then
									holdWeapon = gRAVITYUI11.Elements.HoldWeapon
									if holdWeapon then
										if not (type(holdWeapon.SetLocked) ~= "function") then
											pcall(holdWeapon.SetLocked, M.tbl.GravityFEnabled)
										end
										if M.tbl.GravityFEnabled then
											if not (type(holdWeapon.Set) ~= "function") then
												pcall(holdWeapon.Set, "Blox Fruit")
											end
										end
									end
								end
							end
						end
					end
					if arg256 ~= "AutoBounty" then
						if arg256 ~= "SelectTeam" or not M.v60 then
							if arg256 ~= "HopPlayerRange" then
								if arg256 ~= "HopBountyRange" then
									if arg256 == "FPSBoost" then
										M.tbl8.Performance:SetEnabled(arg257 == true)
									else
										if not (arg256 ~= "WaterWalk") then
											M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
										end
									end
								else
									v599 = M.fn_1629
									v599(arg257)
								end
							else
								v599 = M.fn_2164
								v599(arg257)
							end
						else
							M.fn_645(M.fn_1002, arg257)
						end
					else
						M.v56 = arg257 == true
						M.tbl4.AutoBounty = M.v56
						getgenvRef11 = getgenv
						if getgenvRef11 then
							getgenvRef11 = getgenv()
						end
						if type(getgenvRef11) == "table" then
							if M.v56 then
								v600 = true
							else
								v600 = nil
							end
							getgenvRef11.AutoBountyResume = v600
						end
						if M.v56 then
							M.v71 = tick()
							M.fn_1854()
							M.fn_438()
							M.fn_907()
							if type(getgenvRef11) == "table" then
								gRAVITYUI5 = getgenvRef11.GRAVITYUI
								if gRAVITYUI5 and type(gRAVITYUI5.SetOpen) == "function" then
									pcall(gRAVITYUI5.SetOpen, false)
								end
							end
						else
							M.fn_1557()
							M.fn_1446()
						end
						if arg256 ~= "HopPlayerRange" then
							if arg256 ~= "HopBountyRange" then
								if arg256 == "FPSBoost" then
									M.tbl8.Performance:SetEnabled(arg257 == true)
								else
									if not (arg256 ~= "WaterWalk") then
										M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
									end
								end
							else
								v599 = M.fn_1629
								v599(arg257)
							end
						else
							v599 = M.fn_2164
							v599(arg257)
						end
					end
				end
			else
				local flag52 = arg257 == true
				M.tbl4.BypassTweenSpeed = flag52
				local getgenvRef16 = getgenv
				if getgenvRef16 then
					getgenvRef16 = getgenv()
				end
				local gRAVITYUI12, customTweenSpeed2
				if type(getgenvRef16) ~= "table" then
					gRAVITYUI12 = nil
					if gRAVITYUI12 then
						if gRAVITYUI12.Elements then
							customTweenSpeed2 = gRAVITYUI12.Elements.CustomTweenSpeed
							if customTweenSpeed2 and customTweenSpeed2.SetLocked then
								customTweenSpeed2.SetLocked(flag52)
							end
						end
					end
				else
					gRAVITYUI12 = getgenvRef16.GRAVITYUI
					if gRAVITYUI12 then
						if gRAVITYUI12.Elements then
							customTweenSpeed2 = gRAVITYUI12.Elements.CustomTweenSpeed
							if customTweenSpeed2 and customTweenSpeed2.SetLocked then
								customTweenSpeed2.SetLocked(flag52)
							end
						end
					else
						gRAVITYUI12 = nil
						if gRAVITYUI12 then
							if gRAVITYUI12.Elements then
								customTweenSpeed2 = gRAVITYUI12.Elements.CustomTweenSpeed
								if customTweenSpeed2 and customTweenSpeed2.SetLocked then
									customTweenSpeed2.SetLocked(flag52)
								end
							end
						end
					end
				end
				if flag52 then
					M.fn_393()
				else
					local clamp8 = math.clamp
					local tonumberResult34 = tonumber(M.tbl4.CustomTweenSpeed)
					if not tonumberResult34 then
						tonumberResult34 = 200
					end
					M.tbl15.TweenSpeed = clamp8(tonumberResult34, 50, 220)
				end
				if arg256 ~= "SelectTeam" or not M.v60 then
					if arg256 ~= "HopPlayerRange" then
						if arg256 ~= "HopBountyRange" then
							if arg256 == "FPSBoost" then
								M.tbl8.Performance:SetEnabled(arg257 == true)
							else
								if not (arg256 ~= "WaterWalk") then
									M.fn_645(M.tbl15.ApplyWaterWalk, M.tbl15, arg257 == true)
								end
							end
						else
							v599 = M.fn_1629
							v599(arg257)
						end
					else
						v599 = M.fn_2164
						v599(arg257)
					end
				else
					M.fn_645(M.fn_1002, arg257)
				end
			end
			if not M.v52 then
				local v602 = M.fn_1664(true)
				local getgenvRef17 = getgenv
				local gRAVITYUI13
				if getgenvRef17 then
					getgenvRef17 = getgenv()
					if getgenvRef17 then
						gRAVITYUI13 = getgenvRef17.GRAVITYUI
					else
						gRAVITYUI13 = getgenvRef17
					end
				else
					gRAVITYUI13 = getgenvRef17
				end
				if not (v602 or type(getgenvRef17) ~= "table" or not (gRAVITYUI13 and not getgenvRef17.GRAVITYSaveWarningShown)) then
					getgenvRef17.GRAVITYSaveWarningShown = true
					gRAVITYUI13.Notify("Disk saving is unavailable; settings are kept for this executor session.", 4)
				end
			end
			return
		end
		M.tbl82.Action = function(arg258)
			local gRAVITYUI14 = getgenv().GRAVITYUI
			if arg258 ~= "ManualHop" then
				if arg258 ~= "ResetAllServerTotals" then
					if arg258 ~= "AddComboSkill" then
						if arg258 ~= "ClearComboSkills" then
							local notify, v603
							if arg258 ~= "SaveConfig" then
								if arg258 ~= "LoadConfig" then
									if arg258 ~= "ExportConfig" then
										if not (arg258 ~= "DeleteConfig") then
											for key77, value78 in ipairs({M.v541, M.v542, M.v543, "AutoBountyMain/config.json"}) do
												if type(delfile) ~= "function" or type(isfile) ~= "function" or not isfile(value78) then
													continue
												end
												pcall(delfile, value78)
											end
											local getgenvRef18 = getgenv
											if getgenvRef18 then
												getgenvRef18 = getgenv()
											end
											if not (type(getgenvRef18) ~= "table") then
												getgenvRef18.GRAVITYConfigJSON = nil
											end
										end
									else
										M.tbl81.CopyToClipboard(M.tbl81.Text(M.tbl4))
									end
								else
									local v604 = M.fn_1783(false)
									if gRAVITYUI14 then
										notify = gRAVITYUI14.Notify
										if v604 then
											v603 = "Settings loaded"
										else
											v603 = "No saved settings were found"
										end
										notify(v603, 3)
									end
								end
							else
								local v605 = M.fn_1664(false)
								if gRAVITYUI14 then
									notify = gRAVITYUI14.Notify
									if v605 then
										v603 = "Settings saved"
									else
										v603 = M.v546
										if not M.v546 then
											v603 = "Settings could not be saved to a file"
										end
									end
									notify(v603, 3)
								end
							end
						else
							M.tbl82.Set("SkillOrder", {})
						end
					else
						local comboPick = M.tbl4.ComboPick
						local v606, v607 = tostring(comboPick):match("^(.-):([%a])$")
						local tbl86 = {
							Melee = M.tbl4.MeleeSkills,
							Sword = M.tbl4.SwordSkills,
							["Blox Fruit"] = M.tbl4.FruitSkills,
							Gun = M.tbl4.GunSkills,
						}
						if v606 and v607 and (type(tbl86[v606]) == "table" and table.find(tbl86[v606], string.upper(v607))) then
							local tbl87 = {}
							local v608, v609, v610 = ipairs(M.tbl4.SkillOrder)
							local v611 = false
							for key78, value79 in v608, v609, v610 do
								tbl87[#tbl87 + 1] = value79
								if value79 ~= comboPick then
									continue
								end
								v611 = true
							end
							if not (v611 or not (#tbl87 < 10)) then
								tbl87[#tbl87 + 1] = comboPick
								M.tbl82.Set("SkillOrder", tbl87)
							end
						elseif gRAVITYUI14 then
							gRAVITYUI14.Notify("Select that skill below first", 2)
						end
					end
				elseif M.tbl19.ResetAllServerTotals then
					M.tbl19.ResetAllServerTotals()
				end
			else
				M.v268 = true
				M.v267 = false
				M.tbl8.Armed = true
				M.v272 = false
				M.fn_1557()
				M.fn_1446()
				M.v265 = "idle"
				M.v266 = nil
				M.tbl40.List = nil
				M.fn_645(M.fn_2152)
			end
			return
		end
		M.fn_2347 = function()
			local gRAVITYUI15 = getgenv().GRAVITYUI
			if gRAVITYUI15 and type(gRAVITYUI15.Elements) == "table" then
				for key79, value80 in pairs(gRAVITYUI15.Elements) do
					if value80 and type(value80.Set) == "function" then
						local GetResult = M.tbl82.Get(key79)
						if GetResult ~= nil then
							pcall(value80.Set, GetResult)
							continue
						end
						continue
					end
				end
				if not (type(gRAVITYUI15.SetTheme) ~= "function") then
					pcall(gRAVITYUI15.SetTheme, M.tbl82.Get("Theme"))
				end
			end
			return
		end
		getgenv().GRAVITYBridge = M.tbl82
		task.spawn(function()
			local clockResult14 = 0
			while true do
				task.wait(0.15)
				local gRAVITYUI16 = getgenv().GRAVITYUI
				if gRAVITYUI16 then
					local findResult5 = M.v49
					if M.v49 then
						findResult5 = string.find(string.lower(M.v49), "risk")
					end
					local tostringResult4, v612
					if findResult5 then
						tostringResult4 = tostring(M.v49)
						v612 = "Risk"
					elseif M.v74 then
						v612 = "Fleeing"
						tostringResult4 = "Escaping low health"
					else
						local flag53 = M.v265
						if M.v265 then
							flag53 = M.v265 ~= "idle"
						end
						if flag53 then
							v612 = "Hopping"
							tostringResult4 = "Hopping to another server"
						else
							local infRange = M.v56
							if M.v56 then
								infRange = M.tbl4.InfRange
							end
							if infRange then
								v612 = "Hunting"
								tostringResult4 = "Inf Range"
							elseif M.v56 and M.v64 then
								tostringResult4 = "Chasing " .. M.v64.Name
								v612 = "Hunting"
							else
								v612 = "Idle"
								tostringResult4 = "Auto Bounty off"
								if M.v56 then
									v612 = "Hunting"
									tostringResult4 = "Searching for targets"
								end
							end
						end
					end
					local name10 = nil
					local v613 = nil
					local magnitude6 = nil
					local atan2Result = nil
					if M.v64 then
						name10 = nil
						v613 = nil
						magnitude6 = nil
						atan2Result = nil
						if M.v65 then
							name10 = M.v64.Name
							local character61 = M.v64.Character
							if character61 then
								character61 = M.v64.Character:FindFirstChildOfClass("Humanoid")
							end
							v613 = nil
							if character61 then
								v613 = nil
								if 0 < character61.MaxHealth then
									v613 = character61.Health / character61.MaxHealth
								end
							end
							local character62 = M.localPlayer.Character
							if character62 then
								character62 = M.localPlayer.Character:FindFirstChild("HumanoidRootPart")
							end
							magnitude6 = nil
							atan2Result = nil
							if character62 then
								local v614 = M.v65.Position - character62.Position
								magnitude6 = v614.Magnitude
								atan2Result = math.atan2(v614.Z, v614.X)
							end
						end
					end
					pcall(gRAVITYUI16.SetStatus, v612, tostringResult4)
					pcall(gRAVITYUI16.SetTarget, name10, v613, magnitude6, atan2Result)
					if not (type(M.tbl19.GetStats) ~= "function") then
						pcall(gRAVITYUI16.SetStats, M.tbl19.GetStats())
					end
					if not (0.5 <= os.clock() - clockResult14) then
						continue
					end
					clockResult14 = os.clock()
					local tbl88 = {}
					for key80, value81 in ipairs(M.Players:GetPlayers()) do
						if value81 ~= M.localPlayer then
							local v615 = M.fn_1546(value81)
							local v616, v617 = M.fn_1572(value81)
							local flag54 = M.tbl7[value81]
							if flag54 then
								flag54 = os.clock() < M.tbl7[value81]
							end
							local IsLockedOutResult = M.tbl13.IsLockedOut(value81)
							if v615 then
								v616 = false
								v617 = "IN RAID"
							elseif flag54 then
								v616 = false
								v617 = "TEMP SKIP"
							elseif IsLockedOutResult then
								v616 = false
								v617 = "LOCKED OUT"
							end
							local v618 = #tbl88 + 1
							local tbl89 = {
								UserId = value81.UserId,
								Name = value81.Name,
								DisplayName = value81.DisplayName,
								InRaid = v615,
								IsTarget = value81 == M.v64,
								Eligible = v616,
							}
							local v619
							if v616 then
								v619 = "ELIGIBLE"
							else
								local tostringRef13 = tostring
								if not v617 then
									v617 = "SKIPPED"
								end
								v619 = tostringRef13(v617)
							end
							tbl89.Reason = v619
							tbl88[v618] = tbl89
							continue
						end
					end
					local sort2 = table.sort
					local v620 = 471693014
					local function fn_471(arg259, arg260)
						local isTarget
						if arg259.IsTarget ~= arg260.IsTarget then
							isTarget = arg259.IsTarget
						elseif arg259.InRaid ~= arg260.InRaid then
							isTarget = arg259.InRaid
						else
							isTarget = string.lower(arg259.Name) < string.lower(arg260.Name)
							if v620 ~= 113627205 then
								v620 = bit32.bxor(v620, 3770113939)
							end
						end
						return isTarget
					end
					v620 = 113627205
					sort2(tbl88, fn_471)
					pcall(gRAVITYUI16.SetPlayers, tbl88)
					continue
				end
			end
		end)
		pcall(function()
			local v621 = tick() + 15
			while true do
				if M.v52 and tick() < v621 then
					task.wait(0.05)
					continue
				end
				break
			end
			local getgenvRef19 = getgenv
			if getgenvRef19 then
				getgenvRef19 = getgenv()
			end
			if not (type(getgenvRef19) ~= "table") then
				getgenvRef19.GRAVITYUIInitializing = true
			end
			(function(arg261)
				local IsMobileResult2 = M.tbl8.IsMobile()
				getgenv().GRAVITYIsMobile = IsMobileResult2
				if IsMobileResult2 and M.tbl4.InfRangeMode ~= "DragonHeart" then
					M.tbl4.InfRangeMode = "DragonHeart"
				end
				if M.v56 then
					getgenv().AutoBountyMinimizeOnResume = true
				end
				local v622 = "GRAVITY_hop_minimize_" .. M.localPlayer.UserId .. ".txt"
				local pcallRef30 = pcall
				local v623 = 8684287
				local function fn_1503()
					local tonumberRef = tonumber
					if bit32.bxor(v623, 377015042) ~= 372001127 then
						v623 = bit32.bxor(v623, 2290157549)
					end
					return tonumberRef(readfile(v622))
				end
				v623 = 5538405
				local v624, v625 = pcallRef30(fn_1503)
				if v624 and v625 then
					local v626 = os.time() - v625
					if v626 <= 180 then
						getgenv().AutoBountyMinimizeOnResume = true
					end
					local pcallRef31 = pcall
					local bxorResult8 = 292235105
					local function fn_2365()
						local writefileRef2 = writefile
						if not (bxorResult8 + 52395260 ~= 434612761) then
							bxorResult8 = bit32.bxor(bxorResult8, 646606395)
						end
						writefileRef2(v622, "0")
						return
					end
					local bnotResult = bit32.bnot(bit32.bxor(arg261, 59076541))
					local bxorResult9 = bit32.bxor(arg261, 59076541)
					local v627 = (v626) % 4294967296
					local bnotResult2 = bit32.bnot(v627)
					bxorResult8 = bit32.bxor(292235105, (4087341802 + ((bit32.band(0 * bit32.band(bit32.band(arg261, 4294967295), 65535) + bit32.lshift(bit32.band(0 * bit32.rshift(bit32.band(arg261, 4294967295), 16) + 32768 * bit32.band(bit32.band(arg261, 4294967295), 65535), 65535), 16), 4294967295)) % 4294967296 + 2147483648) + ((bit32.band(62631 * bit32.band(bit32.band(bnotResult, 4294967295), 65535) + bit32.lshift(bit32.band(62631 * bit32.rshift(bit32.band(bnotResult, 4294967295), 16) + 50138 * bit32.band(bit32.band(bnotResult, 4294967295), 65535), 65535), 16), 4294967295)) % 4294967296 + (bit32.band(62632 * bit32.band(bit32.band(bxorResult9, 4294967295), 65535) + bit32.lshift(bit32.band(62632 * bit32.rshift(bit32.band(bxorResult9, 4294967295), 16) + 17370 * bit32.band(bit32.band(bxorResult9, 4294967295), 65535), 65535), 16), 4294967295)) % 4294967296 + ((bit32.band(60995 * bit32.band(bit32.band(v627, 4294967295), 65535) + bit32.lshift(bit32.band(60995 * bit32.rshift(bit32.band(v627, 4294967295), 16) + 12228 * bit32.band(bit32.band(v627, 4294967295), 65535), 65535), 16), 4294967295)) % 4294967296 + (bit32.band(60995 * bit32.band(bit32.band(bnotResult2, 4294967295), 65535) + bit32.lshift(bit32.band(60995 * bit32.rshift(bit32.band(bnotResult2, 4294967295), 16) + 12228 * bit32.band(bit32.band(bnotResult2, 4294967295), 65535), 65535), 16), 4294967295)) % 4294967296))) % 4294967296)
					pcallRef31(fn_2365)
				end
				return 199361304
			end)(30513000)
			local loadstringResult = loadstring("local genv=(getgenv and getgenv())or _G\nif genv.GRAVITYUI then pcall(function()genv.GRAVITYUI.Destroy()end)end\nlocal bridge=genv.GRAVITYBridge or{}\nlocal function get(flag,default)\nlocal ok,value=pcall(bridge.Get,flag)\nif ok and value~=nil then return value end\nreturn default\nend\nlocal syncing=false\nlocal function set(flag,value)\nif syncing then return end\npcall(bridge.Set,flag,value)\nend\nlocal source=\"https://raw.githubusercontent.com/tlredz/Library/refs/heads/main/redz-V5-remake/main.luau\"\nlocal Library=loadstring(game:HttpGet(source))()\nlocal Window=Library:MakeWindow({Title=\"GRAVITY HUB | AUTO BOUNTY\",SubTitle=\"by realtboy\",ScriptFolder=\"GravityHub\"})\nlocal Minimizer=Window:NewMinimizer({KeyCode=Enum.KeyCode.LeftControl})\nlocal MobileButton=Minimizer:CreateMobileMinimizer({Image=\"rbxassetid://128972793928157\",Corner={CornerRadius=UDim.new(0,10)}})\nlocal UI={Elements={}}\nlocal function register(flag,widget,kind)\nlocal entry={Widget=widget}\nfunction entry.Set(value)\nsyncing=true\npcall(function()\nif kind==\"text\"then\nif widget.SetText then widget:SetText(tostring(value or\"\"))end\nelseif kind==\"dropdown\"then\nif widget.Set then widget:Set(value)elseif widget.SetValue then widget:SetValue(value)end\nelseif widget.Set then\nwidget:Set(value)\nelseif widget.SetValue then\nwidget:SetValue(value)\nend\nend)\nsyncing=false\nend\nfunction entry.SetTitle(value)\nif widget.SetTitle then pcall(widget.SetTitle,widget,tostring(value))end\nend\nfunction entry.SetMin(value)\nif widget.SetMin then pcall(widget.SetMin,widget,value)end\nend\nfunction entry.SetLocked(value)\nentry.Locked=value==true\nif widget.SetDescription then pcall(widget.SetDescription,widget,entry.Locked and\"Temporarily locked by another setting\"or\"\")end\nend\nUI.Elements[flag]=entry\nreturn entry\nend\nlocal function addToggle(tab,flag,name,description)\nlocal widget=tab:AddToggle({Name=name,Description=description,Default=get(flag,false)==true,Callback=function(value)if not syncing then set(flag,value)end end})\nreturn register(flag,widget,\"toggle\")\nend\nlocal function addDropdown(tab,flag,name,options,description,multi)\nlocal default=get(flag,multi and{}or options[1])\nlocal widget=tab:AddDropdown({Name=name,Description=description,Options=options,Default=default,MultiSelect=multi==true,Callback=function(value)\nif syncing then return end\nif multi then\nlocal list={}\nif type(value)==\"table\"then\nfor key,selected in pairs(value)do\nif selected==true then list[#list+1]=key elseif type(selected)==\"string\"then list[#list+1]=selected end\nend\nend\ntable.sort(list)\nset(flag,list)\nelse\nset(flag,value)\nend\nend})\nreturn register(flag,widget,\"dropdown\")\nend\nlocal function addSlider(tab,flag,name,min,max,increment,description)\nlocal widget=tab:AddSlider({Name=name,Description=description,Min=min,Max=max,Increment=increment,Default=tonumber(get(flag,min))or min,Callback=function(value)if not syncing then set(flag,value)end end})\nreturn register(flag,widget,\"slider\")\nend\nlocal function addNumber(tab,flag,name,min,max,placeholder)\nlocal widget=tab:AddTextBox({Name=name,Placeholder=placeholder or tostring(min)..\" - \"..tostring(max),Default=tostring(get(flag,min)),Callback=function(value)\nif syncing then return end\nlocal number=tonumber(value)\nif number then set(flag,math.clamp(number,min,max))end\nend})\nlocal entry=register(flag,widget,\"text\")\nentry.SetMin=function(value)min=tonumber(value)or min end\nreturn entry\nend\nlocal function addButton(tab,name,callback)\nreturn tab:AddButton({Name=name,Callback=callback})\nend\nlocal function notify(title,text,duration)\nif Window and Window.Notify then pcall(Window.Notify,Window,{Title=tostring(title or\"GRAVITY\"),Content=tostring(text or\"\"),Image=\"rbxassetid://128972793928157\",Duration=duration or 3})end\nend\nlocal function newTab(name,icon)return Window:MakeTab({Title=name,Icon=icon})end\nlocal Main=newTab(\"Overview\",\"Home\")\nlocal Combat=newTab(\"Combat\",\"Swords\")\nlocal Skills=newTab(\"Skills\",\"Swords\")\nlocal Servers=newTab(\"Servers\",\"Globe\")\nlocal System=newTab(\"Misc\",\"Sliders\")\nlocal PlayersTab=newTab(\"Players\",\"Users\")\nlocal statusGui=Instance.new(\"ScreenGui\")\nstatusGui.Name=\"GRAVITYLiveStatus\"\nstatusGui.ResetOnSpawn=false\nstatusGui.IgnoreGuiInset=true\nstatusGui.DisplayOrder=10001\npcall(function()statusGui.Parent=(gethui and gethui())or game:GetService(\"CoreGui\")end)\nif not statusGui.Parent then statusGui.Parent=game:GetService(\"Players\").LocalPlayer:WaitForChild(\"PlayerGui\")end\nlocal card=Instance.new(\"Frame\")\ncard.Name=\"StatusCard\"\ncard.AnchorPoint=Vector2.new(0.5,0)\ncard.Position=UDim2.new(0.5,0,0,12)\ncard.Size=UDim2.fromOffset(430,64)\ncard.BackgroundColor3=Color3.fromRGB(13,17,31)\ncard.BackgroundTransparency=0.08\ncard.BorderSizePixel=0\ncard.Parent=statusGui\nInstance.new(\"UICorner\",card).CornerRadius=UDim.new(0,16)\nlocal border=Instance.new(\"UIStroke\",card)\nborder.Color=Color3.fromRGB(112,92,255)\nborder.Transparency=0.22\nborder.Thickness=1.2\nlocal grad=Instance.new(\"UIGradient\",card)\ngrad.Color=ColorSequence.new(Color3.fromRGB(25,28,52),Color3.fromRGB(9,20,34))\ngrad.Rotation=0\nlocal dot=Instance.new(\"Frame\")\ndot.Position=UDim2.fromOffset(15,17)\ndot.Size=UDim2.fromOffset(9,9)\ndot.BackgroundColor3=Color3.fromRGB(150,150,165)\ndot.BorderSizePixel=0\ndot.Parent=card\nInstance.new(\"UICorner\",dot).CornerRadius=UDim.new(1,0)\nlocal brand=Instance.new(\"TextLabel\")\nbrand.BackgroundTransparency=1\nbrand.Position=UDim2.fromOffset(32,9)\nbrand.Size=UDim2.fromOffset(230,14)\nbrand.Font=Enum.Font.GothamBold\nbrand.Text=\"GRAVITY  /  AUTO BOUNTY\"\nbrand.TextColor3=Color3.fromRGB(164,153,255)\nbrand.TextSize=10\nbrand.TextXAlignment=Enum.TextXAlignment.Left\nbrand.Parent=card\nlocal stateLabel=Instance.new(\"TextLabel\")\nstateLabel.BackgroundTransparency=1\nstateLabel.Position=UDim2.fromOffset(32,25)\nstateLabel.Size=UDim2.fromOffset(70,16)\nstateLabel.Font=Enum.Font.GothamBlack\nstateLabel.Text=\"IDLE\"\nstateLabel.TextColor3=Color3.fromRGB(190,190,205)\nstateLabel.TextSize=11\nstateLabel.TextXAlignment=Enum.TextXAlignment.Left\nstateLabel.Parent=card\nlocal statusLabel=Instance.new(\"TextLabel\")\nstatusLabel.BackgroundTransparency=1\nstatusLabel.Position=UDim2.fromOffset(100,25)\nstatusLabel.Size=UDim2.new(1,-116,0,16)\nstatusLabel.Font=Enum.Font.GothamMedium\nstatusLabel.Text=\"Waiting for status...\"\nstatusLabel.TextColor3=Color3.fromRGB(240,240,248)\nstatusLabel.TextSize=11\nstatusLabel.TextXAlignment=Enum.TextXAlignment.Left\nstatusLabel.TextTruncate=Enum.TextTruncate.AtEnd\nstatusLabel.Parent=card\nlocal detailLabel=Instance.new(\"TextLabel\")\ndetailLabel.BackgroundTransparency=1\ndetailLabel.Position=UDim2.fromOffset(32,44)\ndetailLabel.Size=UDim2.new(1,-44,0,13)\ndetailLabel.Font=Enum.Font.Gotham\n detailLabel.Text=\"Bounty â   â¢   Earned â   â¢   Target â\"\ndetailLabel.TextColor3=Color3.fromRGB(155,164,184)\ndetailLabel.TextSize=9\ndetailLabel.TextXAlignment=Enum.TextXAlignment.Left\ndetailLabel.TextTruncate=Enum.TextTruncate.AtEnd\ndetailLabel.Parent=card\nlocal stateColors={Idle=Color3.fromRGB(150,150,165),Hunting=Color3.fromRGB(70,220,150),Fleeing=Color3.fromRGB(255,190,75),Hopping=Color3.fromRGB(80,195,255),Risk=Color3.fromRGB(255,85,110)}\nlocal currentState=\"Idle\"\nlocal lastStatus=\"\"\nlocal stats={}\nlocal target=\"\"\nlocal function formatCount(value)\nlocal number=tonumber(value)\nif not number then return \"0\" end\nlocal text=tostring(math.floor(number))\nlocal reversed=text:reverse():gsub(\"(%d%d%d)\",\"%1,\"):reverse():gsub(\"^,\",\"\")\nreturn reversed\nend\nlocal function updateStatus()\nlocal color=stateColors[currentState]or stateColors.Idle\nstateLabel.Text=string.upper(tostring(currentState))\nstateLabel.TextColor3=color\ndot.BackgroundColor3=color\nstatusLabel.Text=lastStatus~=\"\"and lastStatus or\"Idle\"\nlocal bounty=formatCount(stats.Bounty)\nlocal earned=formatCount(stats.Earned)\nlocal total=formatCount(stats.TotalEarned)\ndetailLabel.Text=\"Bounty \"..bounty..\"   â¢   Earned +\"..earned..\"   â¢   Total \"..total\nend\nlocal statusParagraph=Main:AddParagraph(\"LIVE STATUS\",\"Idle\")\nlocal targetParagraph=Main:AddParagraph(\"CURRENT TARGET\",\"Searching for targets...\")\nlocal statsParagraph=Main:AddParagraph(\"SESSION\",\"Bounty â  â¢  Earned +0  â¢  Total 0\")\nlocal function updateParagraphs()\nlocal targetText=target\nif targetText==\"\"then targetText=get(\"AutoBounty\",false)==true and\"Searching for targets...\"or\"Auto Bounty is idle\"end\nif statusParagraph and statusParagraph.SetDescription then pcall(statusParagraph.SetDescription,statusParagraph,lastStatus~=\"\"and lastStatus or\"Idle\")end\nif targetParagraph and targetParagraph.SetDescription then pcall(targetParagraph.SetDescription,targetParagraph,targetText)end\nif statsParagraph and statsParagraph.SetDescription then\nlocal text=\"Bounty \"..formatCount(stats.Bounty)..\"  â¢  Session +\"..formatCount(stats.Earned)..\"  â¢  Total \"..formatCount(stats.TotalEarned)..\"  â¢  Runtime \"..tostring(stats.Runtime or\"â\")\npcall(statsParagraph.SetDescription,statsParagraph,text)\nend\nend\nfunction UI.SetStatus(state,text)\nlocal changed=lastStatus~=tostring(text or state)\ncurrentState=tostring(state or\"Idle\")\nlastStatus=tostring(text or state or\"Idle\")\nupdateStatus()\nupdateParagraphs()\nif changed and get(\"UI_IslandAuto\",true)~=false then notify(currentState,lastStatus,2.4)end\nend\nfunction UI.SetStats(value)\nif type(value)==\"table\"then for key,item in pairs(value)do stats[key]=item end end\nupdateStatus()\nupdateParagraphs()\nend\nfunction UI.SetTarget(name,hp,distance)\nif name then\nlocal suffix=\"\"\nif tonumber(hp)then suffix=suffix..\"  \"..tostring(math.floor(math.clamp(hp,0,1)*100))..\"%\"end\nif tonumber(distance)then suffix=suffix..\"  â¢  \"..tostring(math.floor(distance))..\" studs\"end\ntarget=tostring(name)..suffix\nelse\ntarget=\"\"\nend\nupdateStatus()\nupdateParagraphs()\nend\nfunction UI.Notify(text,duration)notify(\"GRAVITY\",text,duration)end\nfunction UI.SetOpen(open)\nlocal isOpen=not(Window.Minimized==true)\nif open~=isOpen then pcall(Window.Minimize,Window)end\nend\nfunction UI.SetTheme(name)\nif type(name)==\"string\"and Library.IsValidTheme and Library:IsValidTheme(name)then pcall(Library.SetTheme,Library,name)else pcall(Library.SetTheme,Library,\"Darker\")end\nend\nfunction UI.SetLocked(flag,value)\nlocal item=UI.Elements[flag]\nif item then item.SetLocked(value)end\nend\nfunction UI.SetTitle(flag,title)\nlocal item=UI.Elements[flag]\nif item then item.SetTitle(title)end\nend\nfunction UI.SetMin(flag,value)\nlocal item=UI.Elements[flag]\nif item then item.SetMin(value)end\nend\nfunction UI.SetPlayers(data)\nUI.PlayerData=type(data)==\"table\"and data or{}\nUI.RefreshPlayers()\nend\nfunction UI.RefreshPlayers()\nlocal rows={}\nfor index,player in ipairs(UI.PlayerData or{})do\nif index>12 then break end\nlocal marker=player.IsTarget and\"â \"or\"â¢ \"\nrows[#rows+1]=marker..tostring(player.DisplayName or player.Name or\"Player\")..\" â \"..tostring(player.Reason or\"UNKNOWN\")\nend\nlocal text=#rows>0 and table.concat(rows,\"\\n\")or\"No players found in the current server.\"\nif UI.PlayersParagraph and UI.PlayersParagraph.SetDescription then pcall(UI.PlayersParagraph.SetDescription,UI.PlayersParagraph,text)end\nend\nUI.PlayersParagraph=PlayersTab:AddParagraph(\"SERVER ROSTER\",\"Loading players...\")\nlocal SkillComboParagraph=Skills:AddParagraph(\"ACTIVE COMBO\",\"No skills selected\")\nlocal function refreshCombo(order)\nlocal entries=type(order)==\"table\"and order or{}\nlocal text=#entries>0 and table.concat(entries,\"  â  \")or\"No skills selected\"\nif SkillComboParagraph and SkillComboParagraph.SetDescription then pcall(SkillComboParagraph.SetDescription,SkillComboParagraph,text)end\nend\nlocal orderChoices={\"Melee:Z\",\"Melee:X\",\"Melee:C\",\"Melee:V\",\"Melee:F\",\"Sword:Z\",\"Sword:X\",\"Blox Fruit:Z\",\"Blox Fruit:X\",\"Blox Fruit:C\",\"Blox Fruit:V\",\"Blox Fruit:F\",\"Gun:Z\",\"Gun:X\"}\naddToggle(Main,\"AutoBounty\",\"Auto bounty\",\"Start or stop automated target hunting\")\naddToggle(Main,\"LockAtReward\",\"Stop at target bounty / honor\")\naddNumber(Main,\"RewardLockTarget\",\"Target bounty / honor\",1,999999999)\naddNumber(Main,\"CustomTweenSpeed\",\"Movement speed\",50,220)\naddDropdown(Main,\"SelectTeam\",\"Team\",{\"Pirates\",\"Marines\"})\naddDropdown(Main,\"HoldWeapon\",\"Weapon\",{\"Melee\",\"Sword\",\"Blox Fruit\",\"Gun\"})\naddSlider(Main,\"LockTimeBounty\",\"Target lock time\",30,150,1)\naddToggle(Combat,\"FastAttack\",\"Fast attack\")\naddToggle(Combat,\"FruitM1\",\"Fruit M1\")\naddToggle(Combat,\"Dragonstorm\",\"Dragonstorm\",\"Requires Dragonstorm\")\naddToggle(Combat,\"VoidFruitM1\",\"Instant kill\")\naddToggle(Combat,\"GravityF\",\"Instant teleport\",\"Teleport to distant targets\")\naddToggle(Combat,\"InfRange\",\"Infinite range\")\naddDropdown(Combat,\"InfRangeMode\",\"Range mode\",{\"Both\",\"DragonHeart\",\"Electric Claw\"})\naddToggle(Combat,\"BypassTweenSpeed\",\"Bypass movement speed\")\naddToggle(Combat,\"AutoEnablePVP\",\"Auto-enable PvP\")\naddToggle(Combat,\"AutoHaki\",\"Auto Buso\")\naddToggle(Combat,\"AutoKen\",\"Auto Ken\")\naddToggle(Combat,\"AutoV3\",\"Auto V3\")\naddToggle(Combat,\"AutoV4\",\"Auto V4\")\naddToggle(Combat,\"AutoSoru\",\"Auto Soru\")\naddToggle(Combat,\"AutoFlee\",\"Auto flee\")\naddSlider(Combat,\"AutoFleeHP\",\"Flee health threshold\",1,100,1)\nlocal skillDefinitions={{\"Melee\",\"MeleeSkills\",{\"Z\",\"X\",\"C\",\"V\",\"F\"}},{\"Sword\",\"SwordSkills\",{\"Z\",\"X\",\"C\",\"V\",\"F\"}},{\"Blox Fruit\",\"FruitSkills\",{\"Z\",\"X\",\"C\",\"V\",\"F\"}},{\"Gun\",\"GunSkills\",{\"Z\",\"X\",\"C\",\"V\",\"F\"}}}\nfor _,definition in ipairs(skillDefinitions)do\nlocal weapon,flag,keys=definition[1],definition[2],definition[3]\nlocal options=keys\naddDropdown(Skills,flag,weapon..\" skills\",options,\"Choose skills to use\",true)\naddToggle(Skills,weapon..\"V4Only\",weapon..\" only while V4\")\nfor _,key in ipairs(keys)do addSlider(Skills,weapon..\"Hold\"..key,key..\" hold time\",0.1,1,0.1)end\nend\naddToggle(Skills,\"UseSkillCombo\",\"Use ordered skill combo\",\"When off, selected skills rotate automatically\")\naddDropdown(Skills,\"ComboPick\",\"Skill to add\",orderChoices)\naddButton(Skills,\"Add skill to combo\",function()if bridge.Action then pcall(bridge.Action,\"AddComboSkill\")end;refreshCombo(get(\"SkillOrder\",{}))end)\naddButton(Skills,\"Remove last skill\",function()\nlocal order=table.clone(get(\"SkillOrder\",{}))\nif #order>0 then table.remove(order);set(\"SkillOrder\",order);refreshCombo(order)end\nend)\naddButton(Skills,\"Clear combo\",function()if bridge.Action then pcall(bridge.Action,\"ClearComboSkills\")end;refreshCombo({})end)\nUI.Elements.SkillComboList={Set=refreshCombo}\nrefreshCombo(get(\"SkillOrder\",{}))\naddDropdown(Servers,\"ServerRegion\",\"Preferred region\",{\"Random\",\"Oregon\",\"Florida\",\"Texas\",\"California\",\"Hong Kong\",\"Germany\",\"Brazil\",\"Singapore\",\"India\"})\naddDropdown(Servers,\"HopPlayerRange\",\"Player count\",{\"1-12\",\"3-12\",\"5-12\",\"7-12\",\"9-12\"})\naddDropdown(Servers,\"HopBountyRange\",\"Minimum bounty\",{\"> 3M\",\"> 5M\",\"> 10M\",\"> 15M\",\"> 25M\",\"> 35M\",\"> 50M\"})\naddSlider(Servers,\"MaxStaySeconds\",\"Maximum stay (seconds)\",60,1800,30)\naddButton(Servers,\"Hop to another server\",function()if bridge.Action then pcall(bridge.Action,\"ManualHop\")end end)\naddToggle(Servers,\"WaterWalk\",\"Water walk\")\naddToggle(Servers,\"FPSBoost\",\"FPS boost\",\"Reduce map and effect rendering\")\naddToggle(PlayersTab,\"ESP\",\"Enable ESP\")\naddToggle(PlayersTab,\"ESP_ShowName\",\"Show names\")\naddToggle(PlayersTab,\"ESP_ShowLevel\",\"Show levels\")\naddToggle(PlayersTab,\"ESP_ShowHealth\",\"Show health\")\naddToggle(PlayersTab,\"ESP_ShowDistance\",\"Show distance\")\naddToggle(PlayersTab,\"ESP_ShowPVP\",\"Show PvP state\")\naddSlider(PlayersTab,\"ESP_FontSize\",\"ESP text size\",8,28,1)\naddToggle(System,\"UI_Island\",\"Show floating status card\")\naddToggle(System,\"UI_IslandAuto\",\"Status notifications\")\naddToggle(System,\"UI_Anim\",\"Interface animations\")\naddToggle(System,\"UI_Orb\",\"Show mobile minimizer\")\naddToggle(System,\"WebhookEnabled\",\"Enable server summaries\")\naddToggle(System,\"HideWebhookUsername\",\"Hide username in webhook\")\nlocal webhookBox=System:AddTextBox({Name=\"Discord webhook URL\",Placeholder=\"https://discord.com/api/webhooks/...\",Default=tostring(get(\"WebhookUrl\",\"\")),Callback=function(value)if not syncing then set(\"WebhookUrl\",value)end end})\nregister(\"WebhookUrl\",webhookBox,\"text\")\naddButton(System,\"Save settings\",function()if bridge.Action then pcall(bridge.Action,\"SaveConfig\")end end)\naddButton(System,\"Load settings\",function()if bridge.Action then pcall(bridge.Action,\"LoadConfig\")end end)\naddButton(System,\"Export settings\",function()if bridge.Action then pcall(bridge.Action,\"ExportConfig\")end end)\naddButton(System,\"Delete saved settings\",function()if bridge.Action then pcall(bridge.Action,\"DeleteConfig\")end end)\naddButton(System,\"Reset server totals\",function()if bridge.Action then pcall(bridge.Action,\"ResetAllServerTotals\")end end)\nlocal Credits=System:AddParagraph(\"GRAVITY HUB\",\"Keyboard shortcut: Left Control\\nSettings are saved automatically.\")\nfunction UI._refresh()\nfor flag,item in pairs(UI.Elements)do\nlocal ok,value=pcall(bridge.Get,flag)\nif ok and value~=nil then pcall(item.Set,value)end\nend\nupdateStatus()\nupdateParagraphs()\nrefreshCombo(get(\"SkillOrder\",{}))\nend\nlocal function updateDisplayFlags()\nstatusGui.Enabled=get(\"UI_Island\",true)~=false\nif MobileButton then MobileButton.Visible=get(\"UI_Orb\",true)~=false end\nend\nlocal originalSet=bridge.Set\nbridge.Set=function(flag,value)\nif flag==\"UI_Island\"or flag==\"UI_Orb\"then\npcall(function()if flag==\"UI_Island\"then statusGui.Enabled=value==true elseif MobileButton then MobileButton.Visible=value==true end end)\nend\npcall(originalSet,flag,value)\nend\nfor _,flag in ipairs({\"UI_Island\",\"UI_IslandAuto\",\"UI_Anim\",\"UI_Orb\"})do\nif get(flag,nil)==nil then pcall(originalSet,flag,true)end\nend\nupdateDisplayFlags()\nif genv.AutoBountyMinimizeOnResume==true then genv.AutoBountyMinimizeOnResume=nil;task.defer(function()UI.SetOpen(false)end)end\nUI.SetTheme(\"Darker\")\nUI._refresh()\nUI.SetStatus(\"Idle\",\"Auto Bounty off\")\ngenv.GRAVITYUI=UI\nreturn UI")
			if loadstringResult then
				local v628, v629 = pcall(loadstringResult)
				if v628 then
					if M.fn_2347 then
						M.fn_2347()
					end
				else
					warn("GRAVITY UI failed to initialize: " .. tostring(v629))
				end
			end
			if not (type(getgenvRef19) ~= "table") then
				getgenvRef19.GRAVITYUIInitializing = nil
			end
			M.fn_1664(true)
			return
		end)
	end
end
return