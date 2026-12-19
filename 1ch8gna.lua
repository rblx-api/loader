loadstring([[function LPH_NO_VIRTUALIZE(f) return f end;]])(); _G._RaVeSettingsReset = false
_G._RaVeBootBands = { fast = { at = 0, start = 0.1, gap = 0.05 }, main = { at = 0, start = 0.3, gap = 0.08 }, late = { at = 0, start = 1.2, gap = 0.15 } }
_G._RaVeBootFirst = { ["Anti Ragdoll"] = true, ["Infinite Jump"] = true, ["Auto Carry Speed"] = true }
_G._RaVeBootSpread = function(band, fn)
local b = _G._RaVeBootBands[band] or _G._RaVeBootBands.main
b.at = math.max(b.at + b.gap, b.start)
local at = b.at
task.delay(at, function()
pcall(fn) end)
return at end
if not game:IsLoaded() then game.Loaded:Wait() end
local a = game:GetService("Players")
local b = game:GetService("UserInputService")
local c = game:GetService("TweenService")
local d = game:GetService("RunService")
NUL = game:GetService("Stats")
local RaVeControllerBindLabels = { ButtonA = "A", ButtonB = "B", ButtonX = "X", ButtonY = "Y", ButtonL1 = "LB", ButtonR1 = "RB", ButtonL2 = "LT", ButtonR2 = "RT", ButtonL3 = "LS", ButtonR3 = "RS",
ButtonStart = "MENU", ButtonSelect = "VIEW", DPadUp = "D-PAD UP", DPadDown = "D-PAD DOWN", DPadLeft = "D-PAD LEFT", DPadRight = "D-PAD RIGHT", }
local function RaVeIsControllerBindInput(input)
local inputType = input and input.UserInputType
if inputType == nil then return false end
if inputType == Enum.UserInputType.Gamepad1 or inputType == Enum.UserInputType.Gamepad2
or inputType == Enum.UserInputType.Gamepad3 or inputType == Enum.UserInputType.Gamepad4
or inputType == Enum.UserInputType.Gamepad5 or inputType == Enum.UserInputType.Gamepad6
or inputType == Enum.UserInputType.Gamepad7 or inputType == Enum.UserInputType.Gamepad8 then return true end
return inputType.Name:match("^Gamepad") ~= nil end
local function RaVeIsBindableInput(input, keyCode)
if not input or not keyCode or keyCode == Enum.KeyCode.Unknown then return false end
local inputType = input.UserInputType
local isKeyboard = inputType == Enum.UserInputType.Keyboard
if not (isKeyboard or RaVeIsControllerBindInput(input)) then return false end
if input.KeyCode == keyCode then return true end
local inputName = input.KeyCode and input.KeyCode.Name
local bindName = keyCode.Name
if inputName == bindName then return true end
local dpadAliases = {
DPadUp = { DPadUp = true, ButtonDPadUp = true },
DPadDown = { DPadDown = true, ButtonDPadDown = true },
DPadLeft = { DPadLeft = true, ButtonDPadLeft = true },
DPadRight = { DPadRight = true, ButtonDPadRight = true },
}
return dpadAliases[bindName] ~= nil and dpadAliases[bindName][inputName] == true end
local RaVePlayStationBindLabels = { ButtonA = "CROSS", ButtonB = "CIRCLE", ButtonX = "SQUARE", ButtonY = "TRIANGLE", ButtonL1 = "L1", ButtonR1 = "R1", ButtonL2 = "L2", ButtonR2 = "R2",
ButtonL3 = "L3", ButtonR3 = "R3", ButtonStart = "OPTIONS", ButtonSelect = "SHARE", DPadUp = "D-PAD UP", DPadDown = "D-PAD DOWN", DPadLeft = "D-PAD LEFT", DPadRight = "D-PAD RIGHT", }
local RaVeControllerLayouts = { XBOX = RaVeControllerBindLabels, PLAYSTATION = RaVePlayStationBindLabels, }
_G._RaVeControllerLayout = _G._RaVeControllerLayout == "PLAYSTATION" and "PLAYSTATION" or "XBOX"
local function RaVeFeatureBindLabel(keyCode)
if not keyCode then return "None" end
local labels = RaVeControllerLayouts[_G._RaVeControllerLayout] or RaVeControllerBindLabels
return labels[keyCode.Name] or RaVeControllerBindLabels[keyCode.Name] or keyCode.Name end
local RaVeBindChips = {}
local function RaVeTrackBindChip(button, getKeyCode)
table.insert(RaVeBindChips, { button = button, get = getKeyCode }) end
local function RaVeTrackBindRefresher(button, redraw)
table.insert(RaVeBindChips, { button = button, redraw = redraw }) end
_G._RaVeSetControllerLayout = function(layout)
layout = (layout == "PLAYSTATION" or layout == true) and "PLAYSTATION" or "XBOX"
_G._RaVeControllerLayout = layout
for index = #RaVeBindChips, 1, -1 do local entry = RaVeBindChips[index]
if not (entry.button and entry.button.Parent) then table.remove(RaVeBindChips, index) elseif entry.redraw then pcall(entry.redraw) else local ok, keyCode = pcall(entry.get)
if ok then entry.button.Text = RaVeFeatureBindLabel(keyCode) end end end
return layout end
do local RaVeLP = a.LocalPlayer
if not RaVeLP then repeat a:GetPropertyChangedSignal("LocalPlayer"):Wait()
RaVeLP = a.LocalPlayer until RaVeLP end
local previous = _G._CandyDuelsSession
if type(previous) == "table" then previous.alive = false
for _, fn in ipairs(previous.teardown or {}) do pcall(fn) end
for _, connection in ipairs(previous.connections or {}) do pcall(function()
connection:Disconnect() end) end end
for _, name in ipairs({ "VX7InfinityJump", "_CandyInfinityJump", "HoldInfJump", "VX7BatCounter", "VX7MedusaCounter",
"_CandyAntiVoid", "AdaptAntiVoid", "_CandyMovementPack", "_CandyAntiDie", "_AceAntiFling", "_AdaptOptimizer",
"_AdaptTpBatAntiDie", "VlonESpeedLogic", "BootswareSpeedLogic" }) do
local api = _G[name]
if type(api) == "table" then pcall(function()
if api.Destroy then api:Destroy() elseif api.destroy then api:destroy()
elseif api.Stop then api:Stop() elseif api.stop then api:stop() end end) end end
for _, name in ipairs({ "_AdaptStopAntiLag", "_AdaptStopVisualStrip", "_AdaptStopTpBatAntiVoid", "_AdaptStopAutoCarry",
"_AdaptStopSky", "_AdaptStopUnwalk", "_AdaptStopAntiBat", "_AdaptStopAntiDie", "stopAntiDie",
"_RaVeClearSpeedMover", "_CandyClearAimbotMover", "_AceClearAimbotMover" }) do
local fn = _G[name]
if type(fn) == "function" then pcall(fn) end end
local bag = _G._AdaptVisualStripConnections
if type(bag) == "table" then for _, connection in ipairs(bag) do pcall(function()
connection:Disconnect() end) end end
_G._AdaptVisualStripConnections = {}
for _, name in ipairs({ "_AdaptAntiLagDescConn", "_AdaptOptimizerConn", "_RaVeThemeConn" }) do
local connection = _G[name]
if typeof(connection) == "RBXScriptConnection" then pcall(function()
connection:Disconnect() end) end
_G[name] = nil end
for _, name in ipairs({ "_CandyNoPlayerCollisionState", "_CandyAntiCollisionState", "_AceAntiFlingState",
"_AdaptAntiBat", "_AdaptUnwalk", "_AdaptTryHard", "_AdaptAntiDie" }) do
local st = _G[name]
if type(st) == "table" then
if type(st.connections) == "table" then for _, connection in ipairs(st.connections) do pcall(function()
connection:Disconnect() end) end
st.connections = {} end
if type(st.conns) == "table" then for _, connection in pairs(st.conns) do pcall(function()
connection:Disconnect() end) end
st.conns = {} end
for _, key in ipairs({ "connection", "conn", "loop", "heartbeat", "healthConn", "charConn" }) do
local connection = st[key]
if typeof(connection) == "RBXScriptConnection" then pcall(function()
connection:Disconnect() end)
st[key] = nil end end
st.enabled = false
st.running = false end end
_G._OSHASpeedControllerSession = nil
_G._AdaptVisualStripOn = false
_G._AdaptAntiLagOn = false
_G._AdaptPotatoOn = false
_G._AdaptTpBatActive = false
_G._AdaptTpBatHitCooldown = false
_G._AdaptTpBatSwingCooldown = false
_G._AdaptTPMirrorEnabled = false
_G._AdaptAutoCarry = false
_G._AdaptAntiLagScanToken = {}
_G.CandyNoPlayerCollisionEnabled = false
if type(_G._CandySpeedSpoofState) == "table" then _G._CandySpeedSpoofState.active = false
_G._CandySpeedSpoofState.velocity = Vector3.zero end
local EXACT = { "CandyDuels", "CandyStealHUD", "CandyDuelsIntro", "CandyESPVisual", "CandyESPTracerUnderlay", "CandyMobileButtons", "CandyLaggerPanel", "CandyPingLaggerPanel", "CandyBypassPanel" }
local PREFIXES = { "Candy", "ACE", "Ace", "RaVe", "Vlon", "Vilon", "Bootsware", "Adapt", "OSHA", "VX7", "Kawatan" }
local hiddenRoots = { game:GetService("CoreGui") }
if type(gethui) == "function" then local ok, hidden = pcall(gethui)
if ok and hidden then table.insert(hiddenRoots, hidden) end end
for _, root in ipairs(hiddenRoots) do pcall(function()
for _, child in ipairs(root:GetChildren()) do
if child:IsA("ScreenGui") then local nm = child.Name or ""
for _, prefix in ipairs(PREFIXES) do
if nm:sub(1, #prefix) == prefix then pcall(function()
child:Destroy() end)
break end end end end end) end
local allRoots = { game:GetService("CoreGui") }
for _, root in ipairs(hiddenRoots) do if root ~= allRoots[1] then table.insert(allRoots, root) end end
local pg = RaVeLP:FindFirstChildOfClass("PlayerGui") or RaVeLP:WaitForChild("PlayerGui", 5)
if pg then table.insert(allRoots, pg) end
for _, root in ipairs(allRoots) do
for _, name in ipairs(EXACT) do
for _ = 1, 8 do
local existing = root:FindFirstChild(name)
if not existing then break end
pcall(function() existing:Destroy() end)
if root:FindFirstChild(name) == existing then break end end end end
_G._CandyDuelsSession = { alive = true, connections = {}, teardown = {} } end
local g = a.LocalPlayer
if not g then repeat a:GetPropertyChangedSignal("LocalPlayer"):Wait()
g = a.LocalPlayer until g end
NUL = g do _G._CandyAntiCollisionState = _G._CandyAntiCollisionState or { connections = {} }
local candyAntiCollisionState = _G._CandyAntiCollisionState
for _, connection in ipairs(candyAntiCollisionState.connections or {}) do pcall(function()
connection:Disconnect() end) end
candyAntiCollisionState.connections = {}
candyAntiCollisionState.running = true
local function candyDisableOtherPlayerCollision()
for _, player in ipairs(a:GetPlayers()) do if player ~= g and player.Character then for _, part in ipairs(player.Character:GetDescendants()) do if part:IsA("BasePart") then pcall(function()
part.CanCollide = false end) end end end end end
local function candyTrackAntiCollisionPlayer(player)
if player == g then return end
table.insert(candyAntiCollisionState.connections, player.CharacterAdded:Connect(function()
task.wait(0.5)
candyDisableOtherPlayerCollision() end)) end
candyDisableOtherPlayerCollision()
table.insert(candyAntiCollisionState.connections, g.CharacterAdded:Connect(function()
task.wait(0.5)
candyDisableOtherPlayerCollision() end))
for _, player in ipairs(a:GetPlayers()) do candyTrackAntiCollisionPlayer(player) end
table.insert(candyAntiCollisionState.connections, a.PlayerAdded:Connect(candyTrackAntiCollisionPlayer))
local candyCollisionScanElapsed = 0
table.insert(candyAntiCollisionState.connections, d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function(dt)
candyCollisionScanElapsed = candyCollisionScanElapsed + (dt or 0)
if candyCollisionScanElapsed < 0.25 then return end
candyCollisionScanElapsed = 0
for _, player in ipairs(a:GetPlayers()) do if player ~= g and player.Character then for _, part in ipairs(player.Character:GetDescendants()) do if part:IsA("BasePart") and part.CanCollide == true then
pcall(function()
part.CanCollide = false end) end end end end end))) end do _G._CandyAntiFlingState = _G._CandyAntiFlingState or {}
local candyAntiFlingState = _G._CandyAntiFlingState
if candyAntiFlingState.connection then pcall(function()
candyAntiFlingState.connection:Disconnect() end)
candyAntiFlingState.connection = nil end
candyAntiFlingState.enabled = true
candyAntiFlingState.threshold = tonumber(candyAntiFlingState.threshold) or 80
candyAntiFlingState.spinThreshold = tonumber(candyAntiFlingState.spinThreshold) or 40
local CANDY_ANTIFLING_DRIVE_GRACE = 0.3
local function candyAntiFlingHubSpeedLive()
local live = _G._RaVeLiveSpeed
if type(live) ~= "table" then return false end
local stamp, speed = tonumber(live.t), tonumber(live.v)
if not stamp or not speed or speed <= 0 then return false end
return (os.clock() - stamp) <= CANDY_ANTIFLING_DRIVE_GRACE end
local function candyAntiFlingIsHubMover(child)
local name = child.Name
if not (name:match("^Candy") or name:match("^RaVe") or name:match("^VlonE") or name:match("^InfJump")) then return false end
if child:IsA("LinearVelocity") then if child.Enabled == false then return false end
local ok, magnitude = pcall(function()
if child.VelocityConstraintMode == Enum.VelocityConstraintMode.Vector then return child.VectorVelocity.Magnitude end
return child.PlaneVelocity.Magnitude end)
return ok and (tonumber(magnitude) or 0) > 1 end
return child:IsA("BodyVelocity") or child:IsA("BodyPosition") or child:IsA("BodyGyro") or child:IsA("AlignPosition") or child:IsA("AlignOrientation") or child:IsA("AngularVelocity")
or child:IsA("VectorForce") end
local function candyAntiFlingHubMoverActive(root)
for _, child in ipairs(root:GetChildren()) do local ok, active = pcall(candyAntiFlingIsHubMover, child)
if ok and active then return true end end
return false end
candyAntiFlingState.connection = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
if not candyAntiFlingState.enabled then return end
local character = g.Character
local root = character and character:FindFirstChild("HumanoidRootPart")
if not root then return end
local humanoid = character:FindFirstChildOfClass("Humanoid")
if humanoid and (humanoid.Health <= 0 or humanoid.SeatPart) then return end
if candyAntiFlingHubSpeedLive() or candyAntiFlingHubMoverActive(root) then return end
local velocity = root.AssemblyLinearVelocity
local flat = Vector3.new(velocity.X, 0, velocity.Z)
if flat.Magnitude > candyAntiFlingState.threshold then pcall(function()
root.AssemblyLinearVelocity = Vector3.new(0, velocity.Y, 0)
root.AssemblyAngularVelocity = Vector3.zero end)
return end
if root.AssemblyAngularVelocity.Magnitude > candyAntiFlingState.spinThreshold then pcall(function()
root.AssemblyAngularVelocity = Vector3.zero end) end end))
_G._CandyAntiFling = { SetEnabled = function(enabled)
candyAntiFlingState.enabled = enabled ~= false end, IsEnabled = function()
return candyAntiFlingState.enabled == true end, SetThreshold = function(value)
candyAntiFlingState.threshold = tonumber(value) or candyAntiFlingState.threshold end, SetSpinThreshold = function(value)
candyAntiFlingState.spinThreshold = tonumber(value) or candyAntiFlingState.spinThreshold end, Destroy = function()
if candyAntiFlingState.connection then candyAntiFlingState.connection:Disconnect()
candyAntiFlingState.connection = nil end
candyAntiFlingState.enabled = false end, } end
do local RS, LP = d, g
local AntiDie = { enabled = false, loop = nil, healthConn = nil, charConn = nil, lastHealTime = 0, invincibleUntil = 0,
config = { healthThreshold = 50, invincibilityFrames = 0.75, fallDamageProtection = false, ragdollProtection = true, autoRevive = true, }, }
local function _adSuperHeal(hum)
if not hum or not hum.Parent then return end
local maxHealth = hum.MaxHealth or 100
if maxHealth <= 0 or maxHealth == math.huge then maxHealth = 100 end
pcall(function()
hum.Health = maxHealth
if hum.MaxHealth < maxHealth then hum.MaxHealth = maxHealth end end)
AntiDie.invincibleUntil = tick() + AntiDie.config.invincibilityFrames
AntiDie.lastHealTime = tick()
pcall(function()
local char = hum.Parent
if not char then return end
for _, child in ipairs(char:GetChildren()) do if child:IsA("NumberValue") then local name = child.Name:lower()
if name:find("health") or name:find("hp") or name:find("life") then child.Value = maxHealth end end
if child:IsA("BoolValue") and child.Name:lower():find("dead") then child.Value = false end end end) end
local function _adPreventDamage(root, hum)
if not hum then return end
if hum.Health < (hum.MaxHealth or 100) then _adSuperHeal(hum) end
if tick() < AntiDie.invincibleUntil then if hum.Health < (hum.MaxHealth or 100) then hum.Health = hum.MaxHealth or 100 end end
if AntiDie.config.ragdollProtection then local state = hum:GetState()
if state == Enum.HumanoidStateType.Physics
or state == Enum.HumanoidStateType.Ragdoll
or state == Enum.HumanoidStateType.FallingDown
or state == Enum.HumanoidStateType.Dead then pcall(function()
hum:ChangeState(Enum.HumanoidStateType.GettingUp)
hum:ChangeState(Enum.HumanoidStateType.Running) end)
_adSuperHeal(hum)
if root then pcall(function()
root.AssemblyAngularVelocity = Vector3.zero end) end end end
if hum.Health <= 0 then _adSuperHeal(hum)
pcall(function()
hum:ChangeState(Enum.HumanoidStateType.GettingUp)
hum:ChangeState(Enum.HumanoidStateType.Running) end)
if root then pcall(function()
root.CFrame = CFrame.new(root.Position + Vector3.new(0, 2, 0))
root.AssemblyLinearVelocity = Vector3.zero end) end end end
local function _adAutoRevive()
if not AntiDie.config.autoRevive then return end
local char = LP.Character
if not char then return end
local hum = char:FindFirstChildOfClass("Humanoid")
local root = char:FindFirstChild("HumanoidRootPart")
if not hum then return end
if hum.Health <= 0 then _adSuperHeal(hum)
pcall(function()
hum:ChangeState(Enum.HumanoidStateType.GettingUp)
hum:ChangeState(Enum.HumanoidStateType.Running) end)
if root then pcall(function()
root.CFrame = CFrame.new(root.Position + Vector3.new(0, 3, 0))
root.AssemblyLinearVelocity = Vector3.zero end) end end end
local function _adAttachHealth(char)
if AntiDie.healthConn then AntiDie.healthConn:Disconnect()
AntiDie.healthConn = nil end
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not hum then hum = char and char:WaitForChild("Humanoid", 3) end
if not hum then return end
AntiDie.healthConn = hum:GetPropertyChangedSignal("Health"):Connect(function()
if not AntiDie.enabled then return end
if hum.Health < (hum.MaxHealth or 100) then _adSuperHeal(hum) end
if hum.Health <= 0 then _adAutoRevive() end end)
if hum.Health < (hum.MaxHealth or 100) then _adSuperHeal(hum) end end
function startAntiDie()
if AntiDie.enabled and AntiDie.loop then return end
AntiDie.enabled = true
if AntiDie.loop then AntiDie.loop:Disconnect()
AntiDie.loop = nil end
if AntiDie.healthConn then AntiDie.healthConn:Disconnect()
AntiDie.healthConn = nil end
AntiDie.loop = RS.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
if not AntiDie.enabled then return end
local char = LP.Character
if not char then return end
local hum = char:FindFirstChildOfClass("Humanoid")
local root = char:FindFirstChild("HumanoidRootPart")
if not hum then return end
if hum.Health <= 0 then _adAutoRevive() elseif hum.Health <= AntiDie.config.healthThreshold then _adSuperHeal(hum) elseif hum.Health < (hum.MaxHealth or 100) then _adSuperHeal(hum) end
_adPreventDamage(root, hum) end))
if LP.Character then _adAttachHealth(LP.Character) end
if AntiDie.charConn then AntiDie.charConn:Disconnect()
AntiDie.charConn = nil end
AntiDie.charConn = LP.CharacterAdded:Connect(function(char)
if not AntiDie.enabled then return end
task.wait(0.05)
_adAttachHealth(char)
local hum = char:FindFirstChildOfClass("Humanoid")
if hum then _adSuperHeal(hum) end end) end
function stopAntiDie()
AntiDie.enabled = false
if AntiDie.loop then AntiDie.loop:Disconnect()
AntiDie.loop = nil end
if AntiDie.healthConn then AntiDie.healthConn:Disconnect()
AntiDie.healthConn = nil end
if AntiDie.charConn then AntiDie.charConn:Disconnect()
AntiDie.charConn = nil end
pcall(function()
local char = LP.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not hum then return end
hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
hum.BreakJointsOnDeath = true
if hum.MaxHealth == math.huge or hum.MaxHealth <= 0 then hum.MaxHealth = 100
hum.Health = math.min(hum.Health, 100) end end) end
_G._CandyAntiDie = AntiDie
_G.startAntiDie = startAntiDie
_G.stopAntiDie = stopAntiDie
startAntiDie() end
do
_G._AceInstaResetState = _G._AceInstaResetState or {}
local aceInstaResetState = _G._AceInstaResetState
for _, connection in ipairs(aceInstaResetState.connections or {}) do pcall(function()
connection:Disconnect() end) end
if aceInstaResetState.cameraConnection then pcall(function()
aceInstaResetState.cameraConnection:Disconnect() end)
aceInstaResetState.cameraConnection = nil end
aceInstaResetState.connections = {}
aceInstaResetState.busy = false
aceInstaResetState.busyAt = 0
aceInstaResetState.queued = false
aceInstaResetState.queuedUntil = 0
aceInstaResetState.token = 0
aceInstaResetState.cameraHeld = false
aceInstaResetState.cameraHeldAt = 0
aceInstaResetState.wantDie = nil
aceInstaResetState.wantFling = nil
aceInstaResetState.suspendAt = nil
aceInstaResetState.speed = tonumber(aceInstaResetState.speed) or 1000000
local ACE_RESET_HOLD = 1.5
local ACE_RESET_FALLBACK = 1.2
local ACE_RESET_WAIT = 8
local aceResetStepOk, aceResetStepSignal = pcall(function()
return d.PreSimulation end)
local aceResetStep = (aceResetStepOk and aceResetStepSignal) or d.Heartbeat
local function aceResetTrack(connection)
table.insert(aceInstaResetState.connections, connection)
return connection end
local function aceResetFlingApi()
return _G._CandyAntiFling or _G._AceAntiFling end
local function aceResetSyncGuardVisuals()
local AG = _G._CandyGuards or _G._AceGuards
if not AG then return end
if AG.tglDie and AG.tglDie.SetVisual and type(AG.DieIsOn) == "function" then pcall(AG.tglDie.SetVisual, AG.DieIsOn()) end
if AG.tglFling and AG.tglFling.SetVisual and type(AG.FlingIsOn) == "function" then pcall(AG.tglFling.SetVisual, AG.FlingIsOn()) end end
local function aceResetSuspendGuards()
local antiDie = _G._CandyAntiDie
if antiDie and antiDie.enabled then aceInstaResetState.wantDie = true
if type(_G.stopAntiDie) == "function" then pcall(_G.stopAntiDie) else antiDie.enabled = false end end
local antiFling = aceResetFlingApi()
if antiFling and type(antiFling.IsEnabled) == "function" and antiFling.IsEnabled() then aceInstaResetState.wantFling = true
pcall(antiFling.SetEnabled, false) end
if _G._CandyAntiVoid and type(_G._CandyAntiVoid.Suspend) == "function" then pcall(_G._CandyAntiVoid.Suspend, 6) end
aceInstaResetState.suspendAt = os.clock()
aceResetSyncGuardVisuals()
return { antiDie = aceInstaResetState.wantDie == true, antiFling = aceInstaResetState.wantFling == true } end
local function aceResetRestoreGuards(restore)
local wantDie = aceInstaResetState.wantDie == true or (restore and restore.antiDie == true) or false
local wantFling = aceInstaResetState.wantFling == true or (restore and restore.antiFling == true) or false
aceInstaResetState.wantDie = nil
aceInstaResetState.wantFling = nil
aceInstaResetState.suspendAt = nil
local flingApi = aceResetFlingApi()
if wantFling and flingApi and type(flingApi.SetEnabled) == "function" then pcall(flingApi.SetEnabled, true) end
if wantDie then if type(_G.startAntiDie) == "function" then pcall(_G.startAntiDie)
elseif _G._CandyAntiDie then _G._CandyAntiDie.enabled = true end end
aceResetSyncGuardVisuals() end
local function aceResetHoldCamera(oldCharacter)
local camera = workspace.CurrentCamera
if not camera then return end
if aceInstaResetState.cameraHeld and (os.clock() - (aceInstaResetState.cameraHeldAt or 0)) < 5 then return end
aceInstaResetState.cameraHeld = true
aceInstaResetState.cameraHeldAt = os.clock()
local heldCFrame, heldFocus = camera.CFrame, camera.Focus
local function aceResetReleaseCamera(newCharacter)
if aceInstaResetState.cameraConnection then pcall(function()
aceInstaResetState.cameraConnection:Disconnect() end)
aceInstaResetState.cameraConnection = nil end
local active = workspace.CurrentCamera or camera
if active then pcall(function()
active.CameraType = Enum.CameraType.Custom
local humanoid = newCharacter and newCharacter:FindFirstChildOfClass("Humanoid")
if humanoid then active.CameraSubject = humanoid end end) end
aceInstaResetState.cameraHeld = false end
pcall(function()
camera.CameraType = Enum.CameraType.Scriptable
camera.CFrame = heldCFrame
camera.Focus = heldFocus end)
aceInstaResetState.cameraConnection = d.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
if workspace.CurrentCamera ~= camera then return end
camera.CameraType = Enum.CameraType.Scriptable
camera.CFrame = heldCFrame
camera.Focus = heldFocus end))
task.spawn(function()
local elapsed = 0
while g.Character == oldCharacter and elapsed < 3 do elapsed = elapsed + task.wait() end
local replacement = g.Character
if replacement == oldCharacter then replacement = nil end
aceResetReleaseCamera(replacement)
if not replacement then return end
local humanoid = replacement:FindFirstChildOfClass("Humanoid") or replacement:WaitForChild("Humanoid", 3)
local active = workspace.CurrentCamera
if active then pcall(function()
active.CameraType = Enum.CameraType.Custom
if humanoid then active.CameraSubject = humanoid end end) end end) end
local function aceResetFling(character)
local root = character and character:FindFirstChild("HumanoidRootPart")
if not (root and root:IsA("BasePart")) then return false end
local humanoid = character:FindFirstChildOfClass("Humanoid")
if humanoid then pcall(function()
humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
humanoid.BreakJointsOnDeath = true
humanoid.PlatformStand = true
humanoid:ChangeState(Enum.HumanoidStateType.Freefall) end) end
local velocity = Vector3.new(0, math.clamp(aceInstaResetState.speed, 1000, 10000000), 0)
local function aceResetPulse()
if not root.Parent then return false end
return (pcall(function()
root.AssemblyAngularVelocity = Vector3.zero
root.AssemblyLinearVelocity = velocity end)) end
if not aceResetPulse() then return false end
task.spawn(function()
local elapsed = 0
while elapsed < ACE_RESET_HOLD do elapsed = elapsed + aceResetStep:Wait()
if not root.Parent then return end
if g.Character ~= character then return end
aceResetPulse() end end)
return true end
local function aceResetHardKill(character)
local hum = character and character:FindFirstChildOfClass("Humanoid")
if not hum then return end
pcall(function()
hum.PlatformStand = false
hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
hum.BreakJointsOnDeath = true
if hum.MaxHealth == math.huge or hum.MaxHealth <= 0 then hum.MaxHealth = 100 end
hum.Health = 0 end)
pcall(function()
character:BreakJoints() end) end
local aceInstaReset
local function aceResetQueue()
aceInstaResetState.queued = true
aceInstaResetState.queuedUntil = os.clock() + 12 end
aceInstaReset = function()
local character = g.Character
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
local root = character and character:FindFirstChild("HumanoidRootPart")
if not (character and humanoid and root and root:IsA("BasePart")) then aceResetQueue()
return end
if aceInstaResetState.busy and (os.clock() - (aceInstaResetState.busyAt or 0)) < 5 then return end
aceInstaResetState.busy = true
aceInstaResetState.busyAt = os.clock()
aceInstaResetState.token = aceInstaResetState.token + 1
local token = aceInstaResetState.token
local restore = aceResetSuspendGuards()
task.spawn(function()
aceResetHoldCamera(character)
if not aceResetFling(character) then aceResetHardKill(character) end
local elapsed = 0
while g.Character == character and elapsed < ACE_RESET_FALLBACK do elapsed = elapsed + task.wait() end
if g.Character == character then local hum = character:FindFirstChildOfClass("Humanoid")
if hum and hum.Health > 0 then aceResetHardKill(character) end end
local waited = 0
while g.Character == character and waited < ACE_RESET_WAIT do waited = waited + task.wait() end
if aceInstaResetState.token ~= token then return end
aceInstaResetState.busy = false
aceResetRestoreGuards(restore) end) end
aceResetTrack(aceResetStep:Connect(function()
local st = aceInstaResetState
if not (st.wantDie or st.wantFling) then return end
if st.busy and (os.clock() - (st.busyAt or 0)) < 10 then return end
if (os.clock() - (st.suspendAt or 0)) < 12 then return end
st.busy = false
aceResetRestoreGuards(nil) end))
aceResetTrack(g.CharacterAdded:Connect(function(character)
if not aceInstaResetState.queued then return end
if os.clock() > (aceInstaResetState.queuedUntil or 0) then aceInstaResetState.queued = false
return end
aceInstaResetState.queued = false
task.spawn(function()
local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 5)
local root = character:FindFirstChild("HumanoidRootPart") or character:WaitForChild("HumanoidRootPart", 5)
task.wait(0.15)
if humanoid and root and humanoid.Health > 0 and g.Character == character then aceInstaReset() end end) end))
_G._AceInstaReset = aceInstaReset
_G._CandyInstaReset = aceInstaReset
_G._AceInstaResetTune = function(speed)
local parsed = tonumber(speed)
if parsed then aceInstaResetState.speed = math.clamp(math.abs(parsed), 1000, 10000000) end
return aceInstaResetState.speed end
_G._CandyInstaResetTune = _G._AceInstaResetTune
end
local i = g:WaitForChild("PlayerGui")
local j = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
local k = b.TouchEnabled and not b.KeyboardEnabled
local l = k and math.min(j.X, j.Y) < 600
local m = k and not l
_G._CandyTouchDevice, _G._CandyPhoneDevice, _G._CandyTabletDevice = k, l, m do local RaVeReps = cloneref and cloneref(game:GetService("ReplicatedStorage")) or game:GetService("ReplicatedStorage")
_G._RaVeNet = { reps = RaVeReps, layers = 2, bypass = nil, buildFailedAt = nil, buildRetryGap = 15, blocked = false, allowProtectedBuild = false, cache = {}, pending = {}, sentinel = "068a6294", }
local RaVeNet = _G._RaVeNet
local NetExecGlobals = { getgenv = true, getrenv = true, getsenv = true, getreg = true, getgc = true, filtergc = true,
cloneref = true, compareinstances = true, gethui = true, loadstring = true, newcclosure = true, hookfunction = true, hookmetamethod = true, replaceclosure = true, restorefunction = true,
checkcaller = true, isexecutorclosure = true, isourclosure = true, islclosure = true, iscclosure = true,
clonefunction = true, getcallingscript = true, getscriptclosure = true, getscriptbytecode = true, getconnections = true, firesignal = true, fireproximityprompt = true, firetouchinterest = true,
getnamecallmethod = true, setnamecallmethod = true, setthreadidentity = true, getthreadidentity = true, setidentity = true, getidentity = true, identifyexecutor = true, getexecutorname = true,
writefile = true, readfile = true, appendfile = true, isfile = true, delfile = true, listfiles = true, makefolder = true, isfolder = true, delfolder = true, getcustomasset = true, saveinstance = true,
request = true, http_request = true, setclipboard = true, queue_on_teleport = true, decompile = true, syn = true, crypt = true, WebSocket = true, Drawing = true, }
local function NetCleanEnv(Src, Mask)
local Env = {}
for Key, Value in pairs(Src) do if NetExecGlobals[Key] then continue end
if type(Value) == "function" and isexecutorclosure and isexecutorclosure(Value) then continue end
Env[Key] = Value end
rawset(Env, "script", Mask)
rawset(Env, "shared", shared)
return Env end
local function NetGrabEnv(Mask)
if typeof(Mask) ~= "Instance" or not getsenv then return nil end
if Mask:IsA("ModuleScript") then pcall(require, Mask) end
local Ok, Senv = pcall(getsenv, Mask)
if Ok and type(Senv) == "table" and typeof(rawget(Senv, "script")) == "Instance" then return Senv end
return nil end
function RaVeNet:PickEnv()
local Reps = self.reps
local Controllers = Reps:FindFirstChild("Controllers")
local Shared = Reps:FindFirstChild("Shared")
local Masks = { Controllers and Controllers:FindFirstChild("PlotController"), Controllers and Controllers:FindFirstChild("AnimalController"), Shared and Shared:FindFirstChild("Animals"), }
local First
for Index = 1, #Masks do local Mask = Masks[Index]
if typeof(Mask) == "Instance" then First = First or Mask
local Senv = NetGrabEnv(Mask)
if Senv then return Senv, Mask end end end
if not First then return nil, nil end
return NetCleanEnv(getrenv(), First), First end
function RaVeNet:Build()
if self.blocked then return nil end
if not self.allowProtectedBuild then return nil end
if self.bypass then return self.bypass end
if self.buildFailedAt and os.clock() - self.buildFailedAt < (self.buildRetryGap or 15) then return nil end
local Built = nil
pcall(function()
local Raw = require(self.reps.Packages.Net)
local Env, Mask = self:PickEnv()
if not Env or not Mask then error("no usable mask env", 0) end
local Layers = self.layers or 2
local Lines = { "return function(__env, __out, __func, ...)", "\tsetfenv(0, __env)", ("\tlocal function l%d(...) return __func(...) end"):format(Layers), }
for Count = Layers - 1, 1, -1 do Lines[#Lines + 1] = ("\tlocal function l%d(...) return l%d(...) end"):format(Count, Count + 1) end
Lines[#Lines + 1] = "\t__out.result = table.pack(pcall(l1, ...))"
Lines[#Lines + 1] = "\t__out.done = true"
Lines[#Lines + 1] = "end"
local Template = table.concat(Lines, "\n")
local Loader, LoadErr = loadstring(Template, "=" .. Mask:GetFullName())
if not Loader then error(LoadErr or "failed to build Net route", 0) end
setfenv(Loader, Env)
local Sentinel = Loader()
local GetId = getthreadidentity or getidentity
local SetId = setthreadidentity or setidentity
if not GetId or not SetId then error("thread identity functions unavailable", 0) end
local function Route(Fn, ...)
local Out = {}
local Level = GetId()
SetId(2)
local Co = coroutine.create(Sentinel)
local Started, StartErr = coroutine.resume(Co, Env, Out, Fn, ...)
SetId(Level)
if not Started then error(StartErr, 3) end
local Deadline = os.clock() + 15
while not Out.done and coroutine.status(Co) ~= "dead" and os.clock() < Deadline do task.wait() end
local Result = Out.result
if not Result then error("net route timed out", 3) end
if not Result[1] then error(Result[2], 3) end
return table.unpack(Result, 2, Result.n) end
local Cache = {}
Built = setmetatable({}, { __index = LPH_NO_VIRTUALIZE(function(Self, Key)
local Hit = Cache[Key]
if Hit ~= nil then return Hit end
local Value = Raw[Key]
if type(Value) ~= "function" then Cache[Key] = Value
return Value end
local Wrapper = function(First, ...)
if First == Self or First == Raw then return Route(Value, Raw, ...) end
return Route(Value, Raw, First, ...) end
Cache[Key] = Wrapper
return Wrapper end), __metatable = "Instance", }) end)
self.bypass = Built
if Built then self.buildFailedAt = nil else self.buildFailedAt = os.clock() end
_G.GreenDuelsNetBypass = Built
return Built end
function RaVeNet:Trip(Reason)
self.blocked = true
self.bypass = nil
self.buildFailedAt = os.clock()
_G.GreenDuelsNetBypass = nil
_G._RaVeNetBlockReason = Reason end
function RaVeNet:IsSentinel(Value)
return type(Value) == "string" and Value:find(self.sentinel, 1, true) ~= nil end
function RaVeNet:Resolve(kind, name, timeout)
local key = kind .. "|" .. name
local hit = self.cache[key]
if hit and typeof(hit) == "Instance" and hit.Parent then return hit end
if self.blocked or not self:Build() then return nil end
local job = self.pending[key]
if not job then job = { done = false, found = nil }
self.pending[key] = job
task.spawn(function()
local ok, remote = pcall(function()
return self.bypass[kind](self.bypass, name) end)
if ok and typeof(remote) == "Instance" then if self:IsSentinel(remote.Name) then self:Trip("sentinel") else job.found = remote end elseif not ok and self:IsSentinel(tostring(remote)) then
self:Trip("sentinel") end
job.done = true
self.pending[key] = nil end) end
local waited, limit = 0, timeout or 5
while not job.done and waited < limit do task.wait(0.05)
waited = waited + 0.05 end
if job.found then self.cache[key] = job.found end
return job.found end end
local s do local CANDY_PHONE_SCALE_BASE, CANDY_TABLET_SCALE_BASE, CANDY_PC_SCALE_BASE = 0.60, 0.82, 1
local function CandyScaleBase()
if l then return CANDY_PHONE_SCALE_BASE elseif m then return CANDY_TABLET_SCALE_BASE end
return CANDY_PC_SCALE_BASE end
function s(t)
return math.clamp(tonumber(t) or 100, 50, 150) / 100 * CandyScaleBase() end end
_G._RaVeMountScreenGuiOnTop = function(u, v)
if not u then return end
u.DisplayOrder = v or 1000000
u.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function()
u.OnTopOfCoreBlur = true end)
pcall(function()
if type(gethui) == "function" then u.Parent = gethui() end end)
if not u.Parent then pcall(function()
u.Parent = game:GetService("CoreGui") end) end
if not u.Parent then u.Parent = i end
return u end
_G._AdaptStealBarScale = math.clamp(tonumber(_G._AdaptStealBarScale) or 100, 50, 150)
local w = Font.fromEnum(Enum.Font.GothamBold)
local x = { StealRadius = 62, StealDuration = 1.30 }
local y = { AutoSteal = false }
local z = {}
local A
local D = false
_G._RaVeThemeOrder = { "1", "2", "3", "4", "5" }
_G._RaVeThemePalettes = { ["1"] = { accent = Color3.fromRGB(58, 134, 255), accent2 = Color3.fromRGB(138, 200, 255), pale = Color3.fromRGB(198, 226, 255), dark = Color3.fromRGB(36, 96, 200),
deep = Color3.fromRGB(22, 64, 150), shade = Color3.fromRGB(13, 40, 98), shadow = Color3.fromRGB(8, 24, 64), dim = Color3.fromRGB(136, 152, 176), line = Color3.fromRGB(26, 42, 68),
hover = Color3.fromRGB(13, 20, 33), cardAlt = Color3.fromRGB(10, 16, 27), control = Color3.fromRGB(11, 17, 29), gradTop = Color3.fromRGB(4, 7, 13), key = Color3.fromRGB(12, 18, 30),
card = Color3.fromRGB(8, 13, 22), gradBottom = Color3.fromRGB(0, 0, 0), bg = Color3.fromRGB(0, 0, 0), tab = Color3.fromRGB(2, 4, 8), esp = Color3.fromRGB(58, 134, 255), titleHex = "#3A86FF", },
["2"] = { accent = Color3.fromRGB(255, 105, 190), accent2 = Color3.fromRGB(255, 172, 222), pale = Color3.fromRGB(255, 212, 238), dark = Color3.fromRGB(205, 62, 146),
deep = Color3.fromRGB(158, 38, 108), shade = Color3.fromRGB(108, 22, 74), shadow = Color3.fromRGB(72, 12, 48), dim = Color3.fromRGB(172, 146, 160), line = Color3.fromRGB(52, 28, 43),
hover = Color3.fromRGB(26, 15, 22), cardAlt = Color3.fromRGB(21, 12, 18), control = Color3.fromRGB(23, 13, 19), gradTop = Color3.fromRGB(11, 5, 9), key = Color3.fromRGB(24, 14, 20),
card = Color3.fromRGB(17, 10, 15), gradBottom = Color3.fromRGB(0, 0, 0), bg = Color3.fromRGB(0, 0, 0), tab = Color3.fromRGB(6, 3, 5), esp = Color3.fromRGB(255, 105, 190), titleHex = "#FF69BE", },
["3"] = { accent = Color3.fromRGB(0, 170, 255), accent2 = Color3.fromRGB(120, 225, 255), pale = Color3.fromRGB(190, 240, 255), dark = Color3.fromRGB(0, 122, 190), deep = Color3.fromRGB(0, 88, 140),
shade = Color3.fromRGB(0, 58, 95), shadow = Color3.fromRGB(0, 36, 62), dim = Color3.fromRGB(132, 156, 172), line = Color3.fromRGB(18, 46, 64), hover = Color3.fromRGB(10, 22, 30),
cardAlt = Color3.fromRGB(8, 18, 25), control = Color3.fromRGB(9, 19, 27), gradTop = Color3.fromRGB(3, 8, 12), key = Color3.fromRGB(10, 20, 28), card = Color3.fromRGB(6, 15, 21),
gradBottom = Color3.fromRGB(0, 0, 0), bg = Color3.fromRGB(0, 0, 0), tab = Color3.fromRGB(2, 5, 8), esp = Color3.fromRGB(0, 170, 255), titleHex = "#00AAFF", }, ["4"] = {
accent = Color3.fromRGB(255, 32, 170), accent2 = Color3.fromRGB(255, 130, 215), pale = Color3.fromRGB(255, 190, 235), dark = Color3.fromRGB(205, 0, 130), deep = Color3.fromRGB(155, 0, 98),
shade = Color3.fromRGB(105, 0, 66), shadow = Color3.fromRGB(70, 0, 44), dim = Color3.fromRGB(168, 140, 158), line = Color3.fromRGB(52, 18, 40), hover = Color3.fromRGB(26, 10, 20),
cardAlt = Color3.fromRGB(21, 8, 16), control = Color3.fromRGB(23, 9, 18), gradTop = Color3.fromRGB(11, 4, 9), key = Color3.fromRGB(24, 10, 19), card = Color3.fromRGB(17, 6, 13),
gradBottom = Color3.fromRGB(0, 0, 0), bg = Color3.fromRGB(0, 0, 0), tab = Color3.fromRGB(6, 2, 5), esp = Color3.fromRGB(255, 32, 170), titleHex = "#FF20AA", }, ["5"] = {
accent = Color3.fromRGB(255, 40, 150), accent2 = Color3.fromRGB(0, 150, 245), pale = Color3.fromRGB(255, 175, 215), dark = Color3.fromRGB(200, 25, 115), deep = Color3.fromRGB(150, 18, 86),
shade = Color3.fromRGB(100, 12, 58), shadow = Color3.fromRGB(66, 8, 38), dim = Color3.fromRGB(150, 145, 165), line = Color3.fromRGB(40, 30, 55), hover = Color3.fromRGB(20, 14, 28),
cardAlt = Color3.fromRGB(16, 11, 23), control = Color3.fromRGB(17, 12, 25), gradTop = Color3.fromRGB(8, 5, 12), key = Color3.fromRGB(18, 13, 26), card = Color3.fromRGB(13, 9, 19),
gradBottom = Color3.fromRGB(0, 0, 0), bg = Color3.fromRGB(0, 0, 0), tab = Color3.fromRGB(4, 3, 7), esp = Color3.fromRGB(255, 40, 150), titleHex = "#FF2896", }, }
_G._RaVeNormalizeThemeSet = function(H)
local L = tostring(H or ""):match("%d")
if L and _G._RaVeThemePalettes[L] then return L end
return "1" end
_G._RaVeThemeSet = _G._RaVeNormalizeThemeSet(_G._RaVeThemeSet or "5")
_G._RaVeChromeTheme = false
_G._RaVeGetThemePalette = function(H)
return _G._RaVeThemePalettes[_G._RaVeNormalizeThemeSet(H or _G._RaVeThemeSet)] end
_G._RaVeThemeColor = function(I, H)
local J = _G._RaVeGetThemePalette(H)
return J[I] or J.accent end
_G._RaVeMapThemeColor = function(K, L)
if typeof(K) ~= "Color3" then return K end
local N = _G._RaVeGetThemePalette(L)
local O = math.floor(K.R * 255 + 0.5)
local P = math.floor(K.G * 255 + 0.5)
local Q = math.floor(K.B * 255 + 0.5)
for I, R in pairs(N) do if I ~= "esp" and typeof(R) == "Color3" then for o, J in pairs(_G._RaVeThemePalettes) do local S = J[I]
if typeof(S) == "Color3"
and math.floor(S.R * 255 + 0.5) == O
and math.floor(S.G * 255 + 0.5) == P
and math.floor(S.B * 255 + 0.5) == Q then return R end end end end
local T, U = math.max(O, P, Q), math.min(O, P, Q)
if T >= 55 and T - U >= 18 then if T >= 225 then return N.pale end
if T >= 165 then return N.accent2 end
if T >= 105 then return N.accent end
return N.dark end
return K end
_G._RaVeApplyThemeToRoot = function(V, L)
if typeof(V) ~= "Instance" then return end
for o, W in ipairs(V:GetDescendants()) do pcall(function()
if W:IsA("GuiObject") then W.BackgroundColor3 = _G._RaVeMapThemeColor(W.BackgroundColor3, L)
if W:IsA("TextLabel") or W:IsA("TextButton") or W:IsA("TextBox") then W.TextColor3 = _G._RaVeMapThemeColor(W.TextColor3, L)
W.TextStrokeColor3 = _G._RaVeMapThemeColor(W.TextStrokeColor3, L) end
if W:IsA("ImageLabel") or W:IsA("ImageButton") then W.ImageColor3 = _G._RaVeMapThemeColor(W.ImageColor3, L) end
if W:IsA("ScrollingFrame") then W.ScrollBarImageColor3 = _G._RaVeMapThemeColor(W.ScrollBarImageColor3, L) end elseif W:IsA("UIStroke") then W.Color = _G._RaVeMapThemeColor(W.Color, L)
elseif W:IsA("UIGradient") then local X = {}
for Y, Z in ipairs(W.Color.Keypoints) do X[Y] = ColorSequenceKeypoint.new(Z.Time, _G._RaVeMapThemeColor(Z.Value, L)) end
W.Color = ColorSequence.new(X) end end) end end
local VlonESpeed = { Normal = 59.5, Carry = 28.8, LaggerNormal = 15, LaggerCarry = 24.5, PingLagger = 70, Family = "normal", Carrying = false, Enabled = true, Gate = nil, }
local CandyMovement = {} do local Speed = VlonESpeed
local WALK_SPEED = 16
local LEGACY_NAMES = { "VlonEHorizontalVelocity", "VlonEHorizontalAttachment", "AdaptSpeedLinearVelocity", "AdaptSpeedForce", "AdaptSpeedAttachment",
"CandySpeedLinearVelocity", "CandySpeedAttachment", "CandyStepLinearVelocity", "CandyStepAttachment", "CandyRoofGuardLinearVelocity", "CandyRoofGuardAttachment",
"CandyCollisionGuardLinearVelocity", "CandyCollisionGuardAttachment", "VilonHorizontalMoveVelocity", "VilonHorizontalMoveAttachment",
"VilonPathLinearVelocity", "VilonPathAttachment", }
local State = { AntiRagdoll = false, }
CandyMovement.State = State
local character, humanoid, root
local connections = {}
local namedActuators = {}
local pulseTokens = setmetatable({}, { __mode = "k" })
local ragdollRecoveringUntil = 0
local ragdollCooldown = 0
local ownedRoot = nil
local sessionToken = {}
local SpoofState = _G._CandySpeedSpoofState
if type(SpoofState) ~= "table" then SpoofState = { active = false, velocity = Vector3.zero }
_G._CandySpeedSpoofState = SpoofState end
SpoofState.active = false
SpoofState.velocity = Vector3.zero
local function currentSpeed()
if Speed.Family == "lagger" then return Speed.Carrying and Speed.LaggerCarry or Speed.LaggerNormal elseif Speed.Family == "pinglagger" then return Speed.PingLagger end
return Speed.Carrying and Speed.Carry or Speed.Normal end
local function alive(candidate)
if not (candidate and candidate.Parent and candidate.Parent == g.Character) then return false end
local hum = candidate.Parent:FindFirstChildOfClass("Humanoid")
return hum ~= nil and hum.Health > 0 and hum:GetState() ~= Enum.HumanoidStateType.Dead end
local function readVelocity(candidate)
if not (candidate and candidate.Parent) then return Vector3.zero end
local ok, velocity = pcall(function()
return candidate:GetVelocityAtPosition(candidate.Position) end)
return ok and velocity or Vector3.zero end
local function actuatorKey(candidate, prefix)
return tostring(candidate) .. "::" .. prefix end
local function stopNamed(candidate, prefix)
if not candidate then return end
local key = actuatorKey(candidate, prefix)
local cached = namedActuators[key]
namedActuators[key] = nil
local linearVelocity = cached and cached.Velocity or candidate:FindFirstChild(prefix .. "LinearVelocity")
if linearVelocity and linearVelocity:IsA("LinearVelocity") then pulseTokens[linearVelocity] = nil
pcall(function()
linearVelocity.Enabled = false
linearVelocity.VectorVelocity = Vector3.zero
linearVelocity.LineVelocity = 0
linearVelocity:Destroy() end) end
local attachment = cached and cached.Attachment or candidate:FindFirstChild(prefix .. "Attachment")
if attachment and attachment:IsA("Attachment") then pcall(function()
attachment:Destroy() end) end end
local function getNamed(candidate, prefix, mode)
if not alive(candidate) then return nil end
local key = actuatorKey(candidate, prefix)
local cached = namedActuators[key]
if cached and cached.Attachment.Parent == candidate and cached.Velocity.Parent == candidate then return cached.Velocity end
local attachment = candidate:FindFirstChild(prefix .. "Attachment")
if not (attachment and attachment:IsA("Attachment")) then attachment = Instance.new("Attachment")
attachment.Name = prefix .. "Attachment"
attachment.Parent = candidate end
local linearVelocity = candidate:FindFirstChild(prefix .. "LinearVelocity")
if not (linearVelocity and linearVelocity:IsA("LinearVelocity")) then linearVelocity = Instance.new("LinearVelocity")
linearVelocity.Name = prefix .. "LinearVelocity"
linearVelocity.Parent = candidate end
linearVelocity.Attachment0 = attachment
linearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
linearVelocity.ForceLimitsEnabled = false
if mode == "Line" then linearVelocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Line
linearVelocity.LineDirection = Vector3.new(0, 1, 0) else linearVelocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector end
namedActuators[key] = { Attachment = attachment, Velocity = linearVelocity }
return linearVelocity end
local function pulseVector(candidate, prefix, velocity, duration)
local linearVelocity = getNamed(candidate, prefix, "Vector")
if not linearVelocity then return end
local token = {}
pulseTokens[linearVelocity] = token
linearVelocity.VectorVelocity = velocity or Vector3.zero
linearVelocity.Enabled = true
task.delay(duration or 0.1, function()
if pulseTokens[linearVelocity] ~= token then return end
pulseTokens[linearVelocity] = nil
if linearVelocity.Parent then stopNamed(candidate, prefix) end end) end
local function clearLegacy(candidate)
if not candidate then local char = g.Character
candidate = char and char:FindFirstChild("HumanoidRootPart") end
if not candidate then return end
for o, name in ipairs(LEGACY_NAMES) do local object = candidate:FindFirstChild(name)
if object then pcall(function()
object:Destroy() end) end end end
local spoofRandom = Random.new()
local function speedSpoofRelease()
SpoofState.active = false
-- keep reporting a natural walking velocity instead of the real one (never leak the boosted value)
local r = root
if r and r.Parent then
local okv, v = pcall(function() return r.AssemblyLinearVelocity end)
if okv and v then
local flat = Vector3.new(v.X, 0, v.Z)
if flat.Magnitude > WALK_SPEED then flat = flat.Unit * WALK_SPEED end
SpoofState.velocity = Vector3.new(flat.X, v.Y, flat.Z)
return end end
SpoofState.velocity = Vector3.zero end
local function clear(candidate)
candidate = candidate or root
speedSpoofRelease()
ownedRoot = nil
if candidate then stopNamed(candidate, "CandyBrake") end
clearLegacy(candidate) end
local function isSpoofedRead(self, key)
if key ~= "AssemblyLinearVelocity" and key ~= "Velocity" then return false end
if typeof(self) ~= "Instance" then return false end
local char = g.Character
if not char then return false end
if not self:IsA("BasePart") then return false end
local nm = self.Name
if nm ~= "HumanoidRootPart" and nm ~= "Torso" and nm ~= "UpperTorso" then return false end
return self:IsDescendantOf(char) end
-- Debug: run `_G._CandySkipHook = true` before executing to skip the velocity hook (to test whether it causes the kick)
if not _G._CandySpeedSpoofHooked and not _G._CandySkipHook and newcclosure and checkcaller then
-- Same install method Violette uses (swap the metatable entries directly instead of hookmetamethod)
if getrawmetatable and setreadonly then
local installed = pcall(function()
local mt = getrawmetatable(game)
setreadonly(mt, false)
local oldIndex, oldNewIndex = mt.__index, mt.__newindex
mt.__index = newcclosure(LPH_NO_VIRTUALIZE(function(self, key)
if not checkcaller() then local good, mine = pcall(isSpoofedRead, self, key)
if good and mine then return SpoofState.velocity end end
return oldIndex(self, key) end))
mt.__newindex = newcclosure(LPH_NO_VIRTUALIZE(function(self, key, value)
if not checkcaller() then local good, mine = pcall(isSpoofedRead, self, key)
if good and mine then SpoofState.velocity = value
return end end
return oldNewIndex(self, key, value) end))
setreadonly(mt, true) end)
_G._CandySpeedSpoofHooked = installed
elseif hookmetamethod then
local oldIndex, oldNewIndex
local okI = pcall(function()
oldIndex = hookmetamethod(game, "__index", newcclosure(LPH_NO_VIRTUALIZE(function(self, key)
if not checkcaller() then local good, mine = pcall(isSpoofedRead, self, key)
if good and mine then return SpoofState.velocity end end
return oldIndex(self, key) end))) end)
local okN = pcall(function()
oldNewIndex = hookmetamethod(game, "__newindex", newcclosure(LPH_NO_VIRTUALIZE(function(self, key, value)
if not checkcaller() then local good, mine = pcall(isSpoofedRead, self, key)
if good and mine then SpoofState.velocity = value
return end end
return oldNewIndex(self, key, value) end))) end)
if (okI and oldIndex) or (okN and oldNewIndex) then _G._CandySpeedSpoofHooked = true end end end
local function speedSpoofDrive(hum, rt)
if rt ~= ownedRoot then ownedRoot = rt
clearLegacy(rt)
pcall(function()
rt:SetNetworkOwner(g) end) end
local direction = hum.MoveDirection
direction = Vector3.new(direction.X, 0, direction.Z)
local vertical = rt.AssemblyLinearVelocity.Y
if direction.Magnitude <= 0.05 then SpoofState.velocity = Vector3.new(0, vertical, 0)
SpoofState.active = true
return end
local speed = math.clamp(tonumber(currentSpeed()) or 0, 0, 10000)
if speed <= 0 then speedSpoofRelease()
return end
local unit = direction.Unit
local fake = tonumber(_G._CandyFakeSpeed) or WALK_SPEED
local jx, jz = spoofRandom:NextNumber(-0.003, 0.003), spoofRandom:NextNumber(-0.003, 0.003)
SpoofState.velocity = Vector3.new(unit.X * fake + jx, vertical, unit.Z * fake + jz)
SpoofState.active = true
rt.AssemblyLinearVelocity = Vector3.new(unit.X * speed + jx, vertical, unit.Z * speed + jz)
_G._RaVeLiveSpeed = { v = speed, t = os.clock() } end
local function antiRagdollStep()
if not State.AntiRagdoll or not (humanoid and root and alive(root)) then return end
local state = humanoid:GetState()
if state ~= Enum.HumanoidStateType.Physics
and state ~= Enum.HumanoidStateType.Ragdoll
and state ~= Enum.HumanoidStateType.FallingDown then return end
local now = os.clock()
if now - ragdollCooldown <= 0.15 then return end
ragdollCooldown = now
ragdollRecoveringUntil = now + 0.24
pulseVector(root, "CandyBrake", Vector3.zero, 0.12)
pcall(function()
root.AssemblyAngularVelocity = Vector3.zero end)
pcall(function()
humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
pulseVector(root, "CandyBrake", Vector3.zero, 0.12)
root.AssemblyAngularVelocity = Vector3.zero
for o, object in ipairs(character:GetDescendants()) do if object:IsA("Motor6D") then object.Enabled = true elseif object:IsA("Constraint") then local objectName = object.Name:lower()
local parentName = object.Parent and object.Parent.Name:lower() or ""
local ragdollConstraint = object:IsA("BallSocketConstraint")
or objectName:find("ragdoll", 1, true) ~= nil
or parentName:find("ragdoll", 1, true) ~= nil
object.Enabled = not ragdollConstraint end end
workspace.CurrentCamera.CameraSubject = humanoid
humanoid.AutoRotate = true end)
pcall(function()
humanoid.PlatformStand = false
humanoid.Sit = false
humanoid.AutoRotate = true
humanoid:ChangeState(Enum.HumanoidStateType.GettingUp) end)
pcall(function()
workspace.CurrentCamera.CameraSubject = humanoid end)
pcall(function()
local playerModule = g.PlayerScripts:FindFirstChild("PlayerModule")
local controlModule = playerModule and playerModule:FindFirstChild("ControlModule")
if controlModule then local controls = require(controlModule)
if controls and controls.Enable then controls:Enable() end end end) end
local function attach(newCharacter)
character = newCharacter
humanoid = newCharacter:WaitForChild("Humanoid", 5) or newCharacter:FindFirstChildOfClass("Humanoid")
root = newCharacter:WaitForChild("HumanoidRootPart", 5)
ownedRoot = nil
speedSpoofRelease()
clearLegacy(root)
ragdollCooldown = 0
ragdollRecoveringUntil = 0 end
local function speedAllowed()
if not Speed.Enabled then return false end
if Speed.Gate then local ok, allowed = pcall(Speed.Gate)
if ok and not allowed then return false end end
return true end
local preSimulationStep = LPH_NO_VIRTUALIZE(function()
if _G._OSHASpeedControllerSession ~= sessionToken then return end
if not (humanoid and root and alive(root)) then speedSpoofRelease()
return end
if humanoid.Health <= 0 then speedSpoofRelease()
return end
if not speedAllowed() then speedSpoofRelease()
return end
local humState = humanoid:GetState()
if humanoid.PlatformStand
or humState == Enum.HumanoidStateType.Physics
or humState == Enum.HumanoidStateType.Ragdoll
or humState == Enum.HumanoidStateType.FallingDown then speedSpoofRelease()
return end
local brake = root:FindFirstChild("CandyBrakeLinearVelocity")
if brake and brake.Enabled then speedSpoofRelease()
return end
speedSpoofDrive(humanoid, root) end)
local heartbeatStep = LPH_NO_VIRTUALIZE(function()
antiRagdollStep() end)
local function disconnectAll()
for name, connection in pairs(connections) do pcall(function()
connection:Disconnect() end)
connections[name] = nil end end
function Speed:SetProfile(family, carrying)
if family ~= "normal" and family ~= "lagger" and family ~= "pinglagger" then return false end
self.Family = family
self.Carrying = carrying == true
return true end
function Speed:SetEnabled(enabled)
self.Enabled = enabled == true
if not self.Enabled then clear() end end
function Speed:GetSpeed()
return currentSpeed() end
function Speed:Start()
if connections.PreSimulation then return end
_G._OSHASpeedControllerSession = sessionToken
if d.PreSimulation then connections.PreSimulation = d.PreSimulation:Connect(preSimulationStep) else connections.PreSimulation = d.Stepped:Connect(LPH_NO_VIRTUALIZE(function()
preSimulationStep() end)) end
connections.Heartbeat = d.Heartbeat:Connect(heartbeatStep) end
function Speed:Stop()
disconnectAll()
clear() end
CandyMovement.SetAntiRagdoll = function(enabled)
State.AntiRagdoll = enabled == true
if not State.AntiRagdoll then ragdollRecoveringUntil = 0 end end
CandyMovement.GetAntiRagdoll = function()
return State.AntiRagdoll == true end
CandyMovement.Destroy = function()
disconnectAll()
clear() end
g.CharacterAdded:Connect(function(newCharacter)
task.defer(attach, newCharacter) end)
if g.Character then task.spawn(attach, g.Character) end
_G._RaVeClearSpeedMover = function()
clear() end
_G.VlonESpeedLogic = Speed
_G._CandyMovementPack = CandyMovement end
do local Controller = {}
if _G.VX7InfinityJump and _G.VX7InfinityJump.Destroy then pcall(_G.VX7InfinityJump.Destroy) end
Controller.Enabled = false
local CFG = { jumpPower = 37, maxJumpHeight = 55, roofClearance = 4.2, }
local JUMP_COOLDOWN = 0.08
local INF_JUMP_PULSE = 0.06
local HOLD_JUMP_REFRESH = 0.12
if _G._AdaptInfJumpMode ~= "TAP" then _G._AdaptInfJumpMode = "HOLD" end
local infJumpEnabled = false
local _groundY = nil
local _roofBlockUntil = 0
local _lastJumpTime = 0
local _jumpWasGrounded = true
local _holdStall = 0
local _padJumpHeld = false
local _hic = {}
local _pulseTokens = setmetatable({}, { __mode = "k" })
local _ownedConns = {}
local function hubConnect(signal, fn)
local connection = signal:Connect(fn)
_ownedConns[#_ownedConns + 1] = connection
return connection end
local function isAliveRoot(root)
if not (root and root.Parent) then return false end
local char = root.Parent
if char ~= g.Character then return false end
local hum = char:FindFirstChildOfClass("Humanoid")
return hum ~= nil and hum.Health > 0 end
local function stopNamed(root, prefix)
if not root then return end
local lv = root:FindFirstChild(prefix .. "LinearVelocity")
if lv and lv:IsA("LinearVelocity") then _pulseTokens[lv] = nil
pcall(function()
lv.Enabled = false
lv.LineVelocity = 0
lv:Destroy() end) end
local att = root:FindFirstChild(prefix .. "Attachment")
if att and att:IsA("Attachment") then pcall(function()
att:Destroy() end) end end
local function getVertical(root, prefix)
if not isAliveRoot(root) then return nil end
local attName, lvName = prefix .. "Attachment", prefix .. "LinearVelocity"
local att = root:FindFirstChild(attName)
if not (att and att:IsA("Attachment")) then att = Instance.new("Attachment")
att.Name = attName
att.Parent = root end
local lv = root:FindFirstChild(lvName)
if not (lv and lv:IsA("LinearVelocity")) then lv = Instance.new("LinearVelocity")
lv.Name = lvName
lv.Parent = root end
lv.Attachment0 = att
lv.RelativeTo = Enum.ActuatorRelativeTo.World
lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Line
lv.LineDirection = Vector3.new(0, 1, 0)
pcall(function()
lv.ForceLimitsEnabled = false end)
return lv end
local function pulseVertical(root, prefix, speed, duration)
local lv = getVertical(root, prefix)
if not lv then return nil end
local token = {}
_pulseTokens[lv] = token
lv.LineVelocity = speed or 0
lv.Enabled = true
task.delay(duration or 0.1, function()
if _pulseTokens[lv] ~= token then return end
_pulseTokens[lv] = nil
if lv.Parent then stopNamed(root, prefix) end end)
return lv end
local function readRootVelocity(root)
if not (root and root.Parent) then return Vector3.zero end
local ok, v = pcall(function()
return root:GetVelocityAtPosition(root.Position) end)
return ok and v or Vector3.zero end
local _roofParams = RaycastParams.new()
_roofParams.FilterType = Enum.RaycastFilterType.Exclude
pcall(function()
_roofParams.RespectCanCollide = true end)
local function checkRoofCollision(root, dt)
local char = g.Character
if not (char and root and root.Parent) then return false end
_roofParams.FilterDescendantsInstances = { char }
local upwardSpeed = math.max(readRootVelocity(root).Y, 0)
if upwardSpeed <= 0.25 then return false end
local frameTime = math.clamp(dt or (1 / 60), 1 / 240, 1 / 15)
local roofDistance = (CFG.roofClearance or 4.2) + math.min(upwardSpeed * frameTime, 0.9)
local roofHit = workspace:Raycast(root.Position, Vector3.new(0, roofDistance, 0), _roofParams)
if not roofHit then return false end
local hum = char:FindFirstChildOfClass("Humanoid")
if hum then hum.Jump = false end
local roofVel = root.AssemblyLinearVelocity
local infJumpActive = root:FindFirstChild("InfJumpLinearVelocity") ~= nil
if roofVel.Y > 0 and (infJumpActive or roofVel.Y > 60) then root.AssemblyLinearVelocity = Vector3.new(roofVel.X, 0, roofVel.Z) end
_roofBlockUntil = tick() + 0.12
return true end
local function jumpPower()
return math.clamp(tonumber(CFG.jumpPower) or 37, 35, 48) end
local function jumpCapped(root)
if not root or not _groundY then return false end
return (root.Position.Y - _groundY) >= (tonumber(CFG.maxJumpHeight) or 55) end
local function tryPulse(root, hum, manualRequest)
if not (root and hum) or not isAliveRoot(root) then return false end
local now = tick()
if now < _roofBlockUntil then return false end
if jumpCapped(root) then if root:FindFirstChild("InfJumpLinearVelocity") then stopNamed(root, "InfJump") end
return false end
if hum.FloorMaterial ~= Enum.Material.Air then _jumpWasGrounded = true
_lastJumpTime = 0
_groundY = root.Position.Y
return false end
if _jumpWasGrounded then _jumpWasGrounded = false
return false end
if now - _lastJumpTime < JUMP_COOLDOWN then return false end
if not manualRequest and readRootVelocity(root).Y > 32 then return false end
_lastJumpTime = now
pulseVertical(root, "InfJump", jumpPower(), INF_JUMP_PULSE)
return true end
local function isGamepad(input)
return input.UserInputType.Name:sub(1, 7) == "Gamepad" end
local function textInputFocused()
return b:GetFocusedTextBox() ~= nil end
local function startHoldInfJump()
if _hic.loop then return end
_hic.padDown = hubConnect(b.InputBegan, function(input)
if input.KeyCode == Enum.KeyCode.ButtonA and isGamepad(input) then _padJumpHeld = true end end)
_hic.padUp = hubConnect(b.InputEnded, function(input)
if input.KeyCode == Enum.KeyCode.ButtonA and isGamepad(input) then _padJumpHeld = false end end)
_hic.jumpReq = hubConnect(b.JumpRequest, LPH_NO_VIRTUALIZE(function()
if not infJumpEnabled or textInputFocused() then return end
local char = g.Character
if not char then return end
local root = char:FindFirstChild("HumanoidRootPart")
local hum = char:FindFirstChildOfClass("Humanoid")
if root and hum then tryPulse(root, hum, true) end end))
_hic.loop = hubConnect(d.Heartbeat, LPH_NO_VIRTUALIZE(function(dt)
if not infJumpEnabled then return end
if textInputFocused() then _padJumpHeld = false
return end
local char = g.Character
if not char then return end
local root = char:FindFirstChild("HumanoidRootPart")
if not root then return end
local hum = char:FindFirstChildOfClass("Humanoid")
if not hum then return end
checkRoofCollision(root, dt)
if hum.FloorMaterial ~= Enum.Material.Air then _jumpWasGrounded = true
_lastJumpTime = 0
_groundY = root.Position.Y
_holdStall = 0
if root:FindFirstChild("InfJumpLinearVelocity") then stopNamed(root, "InfJump") end
return end
if _jumpWasGrounded then _jumpWasGrounded = false end
local jumpHeld = _G._AdaptInfJumpMode == "HOLD"
and (b:IsKeyDown(Enum.KeyCode.Space) or _padJumpHeld or hum.Jump == true)
local currentY = readRootVelocity(root).Y
if currentY < -120 then _holdStall = 0
pulseVertical(root, "InfJump", -120, 0.08) elseif jumpHeld then local blocked = (tick() < _roofBlockUntil) or jumpCapped(root)
if not blocked then local cmd = jumpPower()
if currentY < cmd * 0.35 then _holdStall = _holdStall + 1 else _holdStall = 0 end
if _holdStall >= 4 then blocked = true
_roofBlockUntil = tick() + 0.45
_holdStall = 0 end end
if blocked then if root:FindFirstChild("InfJumpLinearVelocity") then stopNamed(root, "InfJump") end else _lastJumpTime = tick()
pulseVertical(root, "InfJump", jumpPower(), HOLD_JUMP_REFRESH) end else _holdStall = 0
if root:FindFirstChild("InfJumpLinearVelocity") then stopNamed(root, "InfJump") end end end)) end
local function stopHoldInfJump()
for o, key in ipairs({ "jumpReq", "loop", "padDown", "padUp" }) do local connection = _hic[key]
if connection then pcall(function()
connection:Disconnect() end) end end
local char = g.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
if root then stopNamed(root, "InfJump") end
_hic = {}
_lastJumpTime = 0
_jumpWasGrounded = true
_holdStall = 0
_roofBlockUntil = 0
_padJumpHeld = false end
local function setInfJumpEnabled(on)
infJumpEnabled = on and true or false
Controller.Enabled = infJumpEnabled
if infJumpEnabled then startHoldInfJump() else stopHoldInfJump() end end
hubConnect(g.CharacterAdded, function()
_groundY = nil
_jumpWasGrounded = true
_lastJumpTime = 0
_holdStall = 0
_roofBlockUntil = 0
_padJumpHeld = false end)
function Controller.SetEnabled(enabled)
setInfJumpEnabled(enabled == true)
return Controller.Enabled end
function Controller.GetEnabled()
return Controller.Enabled == true end
function Controller.Toggle()
Controller.SetEnabled(not Controller.Enabled)
return Controller.Enabled end
function Controller.ClearVelocity()
local char = g.Character
stopNamed(char and char:FindFirstChild("HumanoidRootPart"), "InfJump") end
function Controller.Destroy()
setInfJumpEnabled(false)
for o, connection in ipairs(_ownedConns) do pcall(function()
connection:Disconnect() end) end
table.clear(_ownedConns)
if _G.VX7InfinityJump == Controller then _G.VX7InfinityJump = nil end
if _G._CandyInfinityJump == Controller then _G._CandyInfinityJump = nil end
if _G.HoldInfJump and _G.HoldInfJump.cfg == CFG then _G.HoldInfJump = nil end end
_G.VX7InfinityJump = Controller
_G._CandyInfinityJump = Controller
_G.HoldInfJump = { cfg = CFG, start = startHoldInfJump, stop = stopHoldInfJump, } end
local _ = setmetatable({}, { __index = LPH_NO_VIRTUALIZE(function(oT, oK)
if oK == "NS" then return VlonESpeed.Normal elseif oK == "CS" then return VlonESpeed.Carry elseif oK == "LG_N" then return VlonESpeed.LaggerNormal elseif oK == "LG_C" then
return VlonESpeed.LaggerCarry elseif oK == "PL" then return VlonESpeed.PingLagger elseif oK == "family" then return VlonESpeed.Family elseif oK == "carry" then return VlonESpeed.Carrying end
return nil end), __newindex = function(oT, oK, oV)
if oK == "NS" then VlonESpeed.Normal = tonumber(oV) or VlonESpeed.Normal elseif oK == "CS" then VlonESpeed.Carry = tonumber(oV) or VlonESpeed.Carry elseif oK == "LG_N" then
VlonESpeed.LaggerNormal = tonumber(oV) or VlonESpeed.LaggerNormal elseif oK == "LG_C" then VlonESpeed.LaggerCarry = tonumber(oV) or VlonESpeed.LaggerCarry elseif oK == "PL" then
VlonESpeed.PingLagger = tonumber(oV) or VlonESpeed.PingLagger elseif oK == "family" then VlonESpeed:SetProfile(oV, VlonESpeed.Carrying) elseif oK == "carry" then VlonESpeed.Carrying = oV == true end
end, })
NUL = { power = 50, mode = "HOLD" }
local a1 = { aimbot = false, aimSpd = 58, laggerAimSpd = 40, bypassAimSpd = 58, bypassLaggerAimSpd = 40, swing = false, desync = false, desyncSwing = false, antiMode = false, tpMirror = false, -- Default-only aimbot (Mommy V2 port)
desyncTpDist = 8, desyncSwingDelay = 0.08, desyncNoCam = false, desyncOffAfterHit = false, }
local a2 = { antilag = false, potato = false, shiny = false, sky = false, stretch = false, fov = false, fovVal = 120, stretchValue = 0.7, noCam = false, }
local a3 = { auto = true }
setmetatable(a3, { __newindex = function(a4, a5, a6)
if a5 == "auto" then rawset(a4, a5, true) else rawset(a4, a5, a6) end end, })
local a7 = function() end
local a8 = { on = {}, keys = {}, uiKey = nil, uiHidden = false }
if _G._RaVeSpeedMethod ~= "V2" then _G._RaVeSpeedMethod = "V1" end
local a9 = { hidden = false, circle = false, scale = 1, positions = {}, locked = false, layout = 0, buttons = {} }
_G._CandyGuiLocked = a9.locked
local aa = { active = false }
local ab = { active = false, packets = 270, delay = 0.25, thread = nil, key = nil, gpKey = nil }
NUL = {}
local ad = {}
local ae, af, ag
local function ai()
local aj = _.family == "lagger"
if a1.antiMode then return aj and a1.bypassLaggerAimSpd or a1.bypassAimSpd end
return aj and a1.laggerAimSpd or a1.aimSpd end
if not fireproximityprompt then fireproximityprompt = getgenv and getgenv().fireproximityprompt
or function(ak)
pcall(function()
ak:InputHoldBegin()
task.wait(0.05)
ak:InputHoldEnd() end) end end
local al = { i }
pcall(function()
local am = type(gethui) == "function" and gethui() or nil
if am and am ~= i then table.insert(al, am) end end)
pcall(function()
table.insert(al, game:GetService("CoreGui")) end)
for o, V in ipairs(al) do for o, an in ipairs({ "CandyDuels", "CandyStealHUD", "CandyMobileButtons", "Ace", "AceStealHUD", "AceMobileButtons", "RaVe", "Adapt", "RaVeStealHUD", "RitualStealHUD" }) do
local P = V:FindFirstChild(an)
if P then P:Destroy() end end end
_G._RvStrokeIdle = _G._RaVeThemeColor("line")
_G._RvStrokeActive = Color3.fromRGB(255, 255, 255)
local ao = Instance.new("ScreenGui")
ao.Name = "CandyStealHUD"
ao.ResetOnSpawn = false
ao.IgnoreGuiInset = true
ao.Enabled = false
_G._RaVeMountScreenGuiOnTop(ao, 1000001)
local function ap()
local J = _G._RaVeGetThemePalette()
return ColorSequence.new({ ColorSequenceKeypoint.new(0, J.shade), ColorSequenceKeypoint.new(0.48, J.pale), ColorSequenceKeypoint.new(1, J.dark), }) end
local aq = Instance.new("Frame", ao)
aq.Name = "StealBar"
aq.Size = UDim2.new(0, 260, 0, 52)
aq.AnchorPoint = Vector2.new(0.5, 1)
aq.Position = UDim2.new(0.5, 0, 1, -24)
aq.BackgroundColor3 = _G._RaVeThemeColor("bg")
aq.BackgroundTransparency = 0.02
aq.BorderSizePixel = 0
aq.Active = true
aq.ZIndex = 50
_G._RaVeStealBarUIScale = Instance.new("UIScale", aq)
_G._RaVeStealBarUIScale.Name = "StealBarUIScale"
_G._RaVeStealBarUIScale.Scale = _G._AdaptStealBarScale / 100
_G._RaVeSetStealBarScale = function(t)
t = math.clamp(tonumber(t) or 100, 50, 150)
_G._AdaptStealBarScale = t
if _G._RaVeStealBarUIScale and _G._RaVeStealBarUIScale.Parent then _G._RaVeStealBarUIScale.Scale = t / 100 end end
Instance.new("UICorner", aq).CornerRadius = UDim.new(0, 11)
local ar = Instance.new("UIGradient", aq)
ar.Rotation = 90
ar.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, _G._RaVeThemeColor("gradTop")), ColorSequenceKeypoint.new(1, _G._RaVeThemeColor("gradBottom")), })
local as = Instance.new("UIStroke", aq)
as.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
as.Thickness = 1.4
as.Color = _G._RaVeThemeColor("accent")
as.Transparency = 0.25
local at = Instance.new("UIGradient", as)
at.Color = ap()
local au = Instance.new("TextLabel", aq)
au.Size = UDim2.new(0, 40, 1, 0)
au.Position = UDim2.new(0, 4, 0, 0)
au.BackgroundTransparency = 1
au.Text = "R"
au.Font = Enum.Font.GothamBlack
au.TextSize = 34
au.TextColor3 = Color3.fromRGB(255, 255, 255)
au.ZIndex = 52
au.Visible = false
local av = Instance.new("UIGradient", au)
av.Color = ap()
av.Rotation = 90
local aw = Instance.new("Frame", aq)
aw.Size = UDim2.new(0, 1, 0, 30)
aw.Position = UDim2.new(0, 42, 0.5, -15)
aw.BackgroundColor3 = Color3.fromRGB(45, 48, 55)
aw.BorderSizePixel = 0
aw.ZIndex = 51
aw.Visible = false
_G._RaVeStealBarIconStroke = nil
_G._RaVeStealBarStars = {}
do
for aC = 1, 14 do
local aD = Instance.new("Frame", aq)
aD.Name = "CandyStar" .. aC
local aE = aC % 5 == 0 and 3 or (aC % 2 == 0 and 2 or 1)
aD.Size = UDim2.fromOffset(aE, aE)
local aF2 = aC % 2 ~= 0
aD.BackgroundColor3 = aF2 and _G._RaVeThemeColor("accent") or Color3.fromRGB(255, 255, 255)
aD.BackgroundTransparency = 0.54 + aC % 4 * 0.07
aD.BorderSizePixel = 0
aD.ZIndex = 51
aD:SetAttribute("Lane", aC)
Instance.new("UICorner", aD).CornerRadius = UDim.new(1, 0)
table.insert(_G._RaVeStealBarStars, { frame = aD, tinted = aF2 })
end
end
local aF = Instance.new("TextLabel", aq)
aF.Size = UDim2.new(0, 60, 0, 20)
aF.Position = UDim2.new(0, 12, 0, 4)
aF.BackgroundTransparency = 1
aF.Text = "0%"
aF.TextColor3 = Color3.fromRGB(255, 255, 255)
aF.FontFace = w
aF.TextSize = 17
aF.TextXAlignment = Enum.TextXAlignment.Left
aF.ZIndex = 51
local aG = Instance.new("TextLabel", aq)
aG.Size = UDim2.new(0, 140, 0, 14)
aG.Position = UDim2.new(1, -152, 0, 8)
aG.BackgroundTransparency = 1
aG.RichText = true
aG.Text = "<b>FPS 0</b>   |   <b>PING 0 ms</b>"
aG.TextColor3 = _G._RaVeThemeColor("dim")
aG.TextStrokeTransparency = 1
aG.FontFace = w
aG.TextSize = 10
aG.TextXAlignment = Enum.TextXAlignment.Right
aG.ZIndex = 51
local aH = Instance.new("TextLabel", aq)
aH.Size = UDim2.new(0, 130, 0, 14)
aH.Position = UDim2.new(1, -138, 0, 6)
aH.BackgroundTransparency = 1
aH.Text = ""
aH.TextColor3 = Color3.fromRGB(245, 245, 245)
aH.FontFace = w
aH.TextSize = 13
aH.TextXAlignment = Enum.TextXAlignment.Right
aH.ZIndex = 51
aH.Visible = false
local aI = Instance.new("Frame", aq)
aI.Size = UDim2.new(1, -24, 0, 16)
aI.Position = UDim2.new(0, 12, 1, -22)
aI.BackgroundColor3 = _G._RaVeThemeColor("key")
aI.BorderSizePixel = 0
aI.ZIndex = 51
aI.ClipsDescendants = true
Instance.new("UICorner", aI).CornerRadius = UDim.new(1, 0)
A = Instance.new("Frame", aI)
A.Size = UDim2.fromScale(0, 1)
A.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
A.BorderSizePixel = 0
A.ZIndex = 52
Instance.new("UICorner", A).CornerRadius = UDim.new(1, 0)
local aJ = Instance.new("UIGradient", A)
aJ.Color = ap()
local aM, aN, aO, aP = tick(), 0, 0, 0
local aFPSSignal = d.PreRender or d.RenderStepped
aFPSSignal:Connect(LPH_NO_VIRTUALIZE(function(deltaTime)
aN = aN + 1
local frameTime = tonumber(deltaTime)
if frameTime and frameTime > 0 then
if aP <= 0 then aP = frameTime else aP = aP + (frameTime - aP) * 0.18 end end end))
task.spawn(function()
while aq.Parent do at.Rotation = (at.Rotation + 2) % 360
av.Offset = Vector2.new(0, tick() * 0.5 % 2 - 1)
aJ.Offset = Vector2.new(tick() * 0.4 % 2 - 1, 0)
for o, aD in ipairs(aq:GetChildren()) do local aQ = aD:GetAttribute("Lane")
if aQ then local aR = tick()
local aS = 4 + (aR * (10 + aQ * 1.15) + aQ * 31) % 332
local aT = math.sin(aR * (1.15 + aQ * 0.045) + aQ * 1.7)
local aU = math.sin(aR * 0.42 + aQ * 2.3) * 5
local aV = math.clamp(26 + aT * 17 + aU, 4, 48)
aD.Position = UDim2.fromOffset(aS, aV)
aD.BackgroundTransparency = 0.57 + (math.sin(aR * 2.2 + aQ) + 1) * 0.1 end end
local aR = tick()
if aR - aM >= 0.35 then
local measuredFps = (aP > 0 and (1 / aP)) or (aN / math.max(aR - aM, 0.001))
aO = math.clamp(math.floor(measuredFps + 0.5), 1, 999)
local az, aW = pcall(function()
return g:GetNetworkPing() * 1000 end)
local aX = az and aW and math.floor(aW) or 0
aG.Text = string.format("<b>FPS %d</b>   |   <b>PING %d ms</b>", aO, aX)
aN = 0
aM = aR end
task.wait(0.03) end end)
local STEAL_BAR_DEFAULT_POS = UDim2.new(0.5, 0, 1, -24)
_G._RaVeApplyStealBarPos = function()
local bp = _G._VlPbPos
pcall(function()
if type(bp) == "table" and #bp == 4 then aq.Position = UDim2.new(bp[1], bp[2], bp[3], bp[4]) else aq.Position = STEAL_BAR_DEFAULT_POS end end) end
_G._RaVeApplyStealBarPos() do local aY, aZ, a_, b0
aq.InputBegan:Connect(function(p)
local b1 = p.UserInputType
if not _G._CandyGuiLocked and (b1 == Enum.UserInputType.MouseButton1 or b1 == Enum.UserInputType.Touch) then aY = true
aZ = p.Position
a_ = aq.Position
b0 = p end end)
b.InputEnded:Connect(function(p)
if not aY or p ~= b0 then return end
aY = false
b0 = nil
local la = aq.Position
_G._VlPbPos = { la.X.Scale, la.X.Offset, la.Y.Scale, la.Y.Offset }
pcall(a7) end)
b.InputChanged:Connect(function(p)
if not aY or _G._CandyGuiLocked then return end
if p.UserInputType == Enum.UserInputType.MouseMovement or p == b0 then local b2 = p.Position - aZ
aq.Position = UDim2.new(a_.X.Scale, a_.X.Offset + b2.X, a_.Y.Scale, a_.Y.Offset + b2.Y) end end) end
local function b3(H)
local b4 = math.clamp(tonumber(H) or 0, 0, 1)
if z.progressResetTween then z.progressResetTween:Cancel()
z.progressResetTween = nil end
if z.progressFillTween then z.progressFillTween:Cancel()
z.progressFillTween = nil end
A.Size = UDim2.fromScale(b4, 1)
aF.Text = math.floor(b4 * 100) .. "%"
as.Color = _G._RvStrokeActive end
local function b5()
aF.Text = "0%"
if z.progressFillTween then z.progressFillTween:Cancel()
z.progressFillTween = nil end
if z.progressResetTween then z.progressResetTween:Cancel() end
z.progressResetTween = c:Create( A, TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = UDim2.fromScale(0, 1) } )
z.progressResetTween:Play()
as.Color = _G._RvStrokeIdle end
_G._AdaptStealMode = _G._AdaptStealMode or "NORMAL" -- ragdoll steal is primary; semi kept for stop-percent stability
_G._AdaptSemiVersion = _G._AdaptSemiVersion or "V1"
local bK = { CFG = { HOLD_MIN = 1.3, HOLD_MAX = 2.6, ENTRY_DELAY = 0.3, COOLDOWN = 0.05, STEAL_RANGE = 9, PRIME_RANGE = 80 }, plotSync = { caches = {}, connections = {} }, allAnimalsCache = {},
PromptMemoryCache = {}, InternalStealCache = {}, StealState = { active = false, ready = true, phase = "idle", label = "", lastResult = "", lastResultTime = 0 }, enabled = false, stealConn = nil,
scanThread = nil, syncReady = false, initted = false, syncRemotes = nil, AnimalsData = nil, plots = nil, }
_G._AdaptNormalVersion = (_G._AdaptNormalVersion == "V2" or _G._AdaptNormalVersion == "V3")
and _G._AdaptNormalVersion
or "V1"
local bH, bJ, cB, cC do local PLOT_CACHE_DURATION = 2
local PROMPT_CACHE_REFRESH = 0.15
local STEAL_COOLDOWN = 0.1
local SCAN_INTERVAL = k and 0.06 or 0.03
local NORMAL_V1_HOLD = 1.45
local NORMAL_V2_HOLD = 1.35
local NORMAL_V2_WAIT = 1.5
local NORMAL_V2_TRIGGER_RANGE = 9
local NORMAL_V3_HOLD_MIN = 1.3
local NORMAL_V3_HOLD_MAX = 2.6
local NORMAL_V3_ENTRY_DELAY = 0.3
local NORMAL_V3_FIRE_RANGE = 10
_G._AdaptNormalV2StopAt = tonumber(_G._AdaptNormalV2StopAt) or 75
local normal = _G.CandyNormalSteal
if type(normal) ~= "table" then normal = {}
_G.CandyNormalSteal = normal end
if normal.stealConn then pcall(function()
normal.stealConn:Disconnect() end) end
normal.enabled = false
normal.isStealing = false
normal.stealConn = nil
normal.radius = tonumber(normal.radius) or x.StealRadius or 62
normal.duration = 1.3
_G.CandySemiSteal = bK
if bK.stealConn then pcall(function()
bK.stealConn:Disconnect() end) end
bK.enabled = false
bK.stealConn = nil
bK.CFG.STEAL_RANGE = tonumber(bK.CFG.STEAL_RANGE) or 9
bK.CFG.PRIME_RANGE = tonumber(bK.CFG.PRIME_RANGE) or 80
bK.CFG.HOLD_MIN = tonumber(bK.CFG.HOLD_MIN) or 1.3
bK.CFG.HOLD_MAX = tonumber(bK.CFG.HOLD_MAX) or 2.6
bK.CFG.ENTRY_DELAY = tonumber(bK.CFG.ENTRY_DELAY) or 0.3
bK.CFG.COOLDOWN = tonumber(bK.CFG.COOLDOWN) or 0.05
local callbackCache = setmetatable({}, { __mode = "k" })
local plotCache = setmetatable({}, { __mode = "k" })
local promptCache = {}
local promptCacheTime = 0
local lastStealTime = 0
local activePrompt = nil
local activeFallback = false
local runToken = 0
local stealActive = false
local lastProgress = 0
local function rootPart()
local bz = g.Character
return bz and (bz:FindFirstChild("HumanoidRootPart") or bz:FindFirstChild("UpperTorso")) or nil end
local function stealDuration()
local dur = tonumber(x.StealDuration) or 1.3
if dur <= 0 then dur = 1.3 end
x.StealDuration = dur
return math.clamp(dur, 0.01, 5) end
local function isOwnPlot(plot)
local now = os.clock()
local cached = plotCache[plot]
if cached and now - cached.Time < PLOT_CACHE_DURATION then return cached.Value end
local own = false
local sign = plot and plot:FindFirstChild("PlotSign")
local yourBase = sign and sign:FindFirstChild("YourBase")
if yourBase and yourBase:IsA("BillboardGui") then own = yourBase.Enabled == true end
plotCache[plot] = { Value = own, Time = now }
return own end
local function scanPrompts(force)
local now = os.clock()
if not force and now - promptCacheTime < PROMPT_CACHE_REFRESH and #promptCache > 0 then return promptCache end
promptCache = {}
promptCacheTime = now
local plots = workspace:FindFirstChild("Plots")
if not plots then return promptCache end
for o, plot in ipairs(plots:GetChildren()) do if not isOwnPlot(plot) then local podiums = plot:FindFirstChild("AnimalPodiums")
if podiums then for o, podium in ipairs(podiums:GetChildren()) do local base = podium:FindFirstChild("Base")
local spawnPart = base and base:FindFirstChild("Spawn")
local attachment = spawnPart and spawnPart:FindFirstChild("PromptAttachment")
if spawnPart and spawnPart:IsA("BasePart") and attachment then for o, object in ipairs(attachment:GetChildren()) do if object:IsA("ProximityPrompt") then table.insert(promptCache, { Prompt = object,
Spawn = spawnPart, Podium = podium, Plot = plot, })
break end end end end end end end
return promptCache end
local function distanceTo(data)
local bA = rootPart()
if not (bA and data and data.Spawn and data.Spawn.Parent) then return math.huge end
return (bA.Position - data.Spawn.Position).Magnitude end
local function closestPrompt(radius)
local bA = rootPart()
if not bA then return nil end
local best, bestDistance = nil, math.huge
for o, data in ipairs(scanPrompts(false)) do if data.Prompt.Parent and data.Spawn.Parent then local distance = (bA.Position - data.Spawn.Position).Magnitude
if distance <= radius and distance < bestDistance then best = data
bestDistance = distance end end end
return best end
local function buildCallbacks(prompt)
local cached = callbackCache[prompt]
if cached then return cached end
local data = { Hold = {}, Trigger = {}, Ready = true, Fallback = true }
if getconnections then local success = pcall(function()
for o, connection in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do if type(connection.Function) == "function" then table.insert(data.Hold, connection.Function) end end
for o, connection in ipairs(getconnections(prompt.Triggered)) do if type(connection.Function) == "function" then table.insert(data.Trigger, connection.Function) end end end)
data.Fallback = not success or (#data.Hold == 0 and #data.Trigger == 0) end
callbackCache[prompt] = data
return data end
local function runCallbacks(callbacks)
for o, callback in ipairs(callbacks) do task.spawn(function()
pcall(callback) end) end end
local function beginHold(prompt, data)
local success = pcall(function()
if data.Fallback then prompt:InputHoldBegin()
activePrompt = prompt
activeFallback = true else runCallbacks(data.Hold) end end)
return success end
local function endHold(prompt, data)
local success = pcall(function()
if data.Fallback then prompt:InputHoldEnd()
activePrompt = nil
activeFallback = false else runCallbacks(data.Trigger) end end)
if not success and fireproximityprompt then success = pcall(fireproximityprompt, prompt) end
if success then pcall(function()
if _G.AutoCarrySpeed and _G.AutoCarrySpeed.WatchPickup then _G.AutoCarrySpeed.WatchPickup(1.25) end end) end
return success end
local function releaseActiveFallback()
if activePrompt and activeFallback and activePrompt.Parent then pcall(function()
activePrompt:InputHoldEnd() end) end
activePrompt = nil
activeFallback = false end
local function setProgress(value, phase, token)
if token ~= nil and token ~= runToken then return end
local barValue = math.clamp(tonumber(value) or 0, 0, 1)
if barValue < lastProgress then return end
lastProgress = barValue
if phase then bK.StealState.phase = phase end
b3(barValue) end
local function beginAttempt(data)
data.Ready = false
stealActive = true
normal.isStealing = true
bK.StealState.active = true
bK.StealState.phase = "holding"
D = true
if z.progressResetTween then z.progressResetTween:Cancel()
z.progressResetTween = nil end
if z.progressFillTween then z.progressFillTween:Cancel()
z.progressFillTween = nil end
lastProgress = 0
b3(0) end
local function finishAttempt(data, result, token)
data.Ready = true
if token ~= nil and token ~= runToken then return end
lastProgress = 0
stealActive = false
normal.isStealing = false
bK.StealState.active = false
bK.StealState.phase = "idle"
bK.StealState.lastResult = result or ""
bK.StealState.lastResultTime = tick()
D = false
b5() end
local function releaseAllReady()
for prompt, data in pairs(callbackCache) do data.Ready = true end end
local function normalLive()
return normal.enabled == true and y.AutoSteal == true and _G._AdaptStealMode == "NORMAL" end
local function semiLive()
return bK.enabled == true and y.AutoSteal == true and _G._AdaptStealMode == "SEMI" end
local function canContinue(token, prompt, live)
return live() and runToken == token and prompt ~= nil and prompt.Parent ~= nil end
local function executeNormal(target)
local prompt = target and target.Prompt
if not prompt or not prompt.Parent or stealActive then return end
local now = os.clock()
if now - lastStealTime < STEAL_COOLDOWN then return end
local data = buildCallbacks(prompt)
if not data.Ready then return end
beginAttempt(data)
lastStealTime = now
local token = runToken
task.spawn(function()
if not beginHold(prompt, data) then finishAttempt(data, "Hold failed", token)
return end
local started = os.clock()
local duration = NORMAL_V1_HOLD
while canContinue(token, prompt, normalLive) and os.clock() - started < duration do setProgress((os.clock() - started) / duration, "holding", token)
d.Heartbeat:Wait() end
if not canContinue(token, prompt, normalLive) then releaseActiveFallback()
finishAttempt(data, "Cancelled", token)
return end
local success = endHold(prompt, data)
if success then setProgress(1, "done", token)
task.wait(math.max(duration * 0.08, 0.08)) end
finishAttempt(data, success and "Stole" or "Failed", token) end) end
local function executeNormalV2(target)
local prompt = target and target.Prompt
if not prompt or not prompt.Parent or stealActive then return end
local now = os.clock()
if now - lastStealTime < STEAL_COOLDOWN then return end
local data = buildCallbacks(prompt)
if not data.Ready then return end
beginAttempt(data)
lastStealTime = now
local token = runToken
task.spawn(function()
if not beginHold(prompt, data) then finishAttempt(data, "Hold failed", token)
return end
local duration = NORMAL_V2_HOLD
local stopFraction = math.clamp((tonumber(_G._AdaptNormalV2StopAt) or 75) / 100, 0.75, 0.9)
local firstDuration = duration * stopFraction
local finalDuration = duration * (1 - stopFraction)
local firstStart = os.clock()
while canContinue(token, prompt, normalLive) and os.clock() - firstStart < firstDuration do setProgress(math.clamp((os.clock() - firstStart) / duration, 0, stopFraction), "holding", token)
d.Heartbeat:Wait() end
setProgress(stopFraction, "waitingRange", token)
local waitStart = os.clock()
while canContinue(token, prompt, normalLive)
and distanceTo(target) > NORMAL_V2_TRIGGER_RANGE
and os.clock() - waitStart < NORMAL_V2_WAIT do d.Heartbeat:Wait() end
if not canContinue(token, prompt, normalLive) then releaseActiveFallback()
finishAttempt(data, "Cancelled", token)
return end
local resumeStart = os.clock()
while canContinue(token, prompt, normalLive) and os.clock() - resumeStart < finalDuration do setProgress( math.clamp(stopFraction + (os.clock() - resumeStart) / duration, stopFraction, 1),
"finishing", token )
d.Heartbeat:Wait() end
local success = canContinue(token, prompt, normalLive) and endHold(prompt, data)
if not success then releaseActiveFallback() else setProgress(1, "done", token)
task.wait(math.max(duration * 0.08, 0.08)) end
finishAttempt(data, success and "Stole" or "Failed", token) end) end
local function executeNormalV3(target)
local prompt = target and target.Prompt
if not prompt or not prompt.Parent or stealActive then return end
local now = os.clock()
if now - lastStealTime < STEAL_COOLDOWN then return end
local data = buildCallbacks(prompt)
if not data.Ready then return end
beginAttempt(data)
lastStealTime = now
local token = runToken
task.spawn(function()
if not beginHold(prompt, data) then finishAttempt(data, "Hold failed", token)
return end
local started = os.clock()
local holdMin = math.max(NORMAL_V3_HOLD_MIN, 0.01)
local holdMax = math.max(NORMAL_V3_HOLD_MAX, holdMin)
local fireRange = NORMAL_V3_FIRE_RANGE
while canContinue(token, prompt, normalLive) and os.clock() - started < holdMin do setProgress((os.clock() - started) / holdMin, "holding", token)
d.Heartbeat:Wait() end
if not canContinue(token, prompt, normalLive) then releaseActiveFallback()
finishAttempt(data, "Cancelled", token)
return end
setProgress(1, "waitingRange", token)
local alreadyInRange = distanceTo(target) <= fireRange
local fired = false
while canContinue(token, prompt, normalLive) and os.clock() - started <= holdMax do if distanceTo(target) <= fireRange then if not alreadyInRange then task.wait(NORMAL_V3_ENTRY_DELAY) end
if canContinue(token, prompt, normalLive) then fired = endHold(prompt, data) end
break end
d.Heartbeat:Wait() end
if not fired then releaseActiveFallback() else setProgress(1, "done", token) end
task.wait(0.05)
finishAttempt(data, fired and "Stole" or "Missed window", token) end) end
local function executeSemi(target)
local prompt = target and target.Prompt
if not prompt or not prompt.Parent or stealActive then return end
local data = buildCallbacks(prompt)
if not data.Ready then return end
beginAttempt(data)
local token = runToken
task.spawn(function()
if not beginHold(prompt, data) then finishAttempt(data, "Hold failed", token)
return end
local started = os.clock()
local holdMin = math.max(tonumber(bK.CFG.HOLD_MIN) or 1.3, 0.01)
local holdMax = math.max(tonumber(bK.CFG.HOLD_MAX) or 2.6, holdMin)
local radius = tonumber(bK.CFG.STEAL_RANGE) or 9
local alreadyInRange = distanceTo(target) <= radius
while canContinue(token, prompt, semiLive) and os.clock() - started < holdMin do setProgress((os.clock() - started) / holdMax, "holding", token)
d.Heartbeat:Wait() end
bK.StealState.phase = "waitingRange"
local fired = false
while canContinue(token, prompt, semiLive) and os.clock() - started <= holdMax do local elapsed = os.clock() - started
setProgress(elapsed / holdMax, "waitingRange", token)
if distanceTo(target) <= radius then if not alreadyInRange then task.wait(tonumber(bK.CFG.ENTRY_DELAY) or 0.3) end
if canContinue(token, prompt, semiLive) then fired = endHold(prompt, data) end
break end
d.Heartbeat:Wait() end
if not fired then releaseActiveFallback() else setProgress(1, "done", token) end
task.wait(tonumber(bK.CFG.COOLDOWN) or 0.05)
finishAttempt(data, fired and "Stole" or "Missed window", token) end) end
bJ = function()
normal.enabled = false
normal.isStealing = false
z.normalEnabled = false
runToken = runToken + 1
if normal.stealConn then normal.stealConn:Disconnect()
normal.stealConn = nil end
z.autoSteal = nil
releaseActiveFallback()
releaseAllReady()
lastProgress = 0
stealActive = false
bK.StealState.active = false
bK.StealState.phase = "idle"
D = false
b5() end
bH = function()
normal.enabled = true
z.normalEnabled = true
normal.radius = tonumber(x.StealRadius) or normal.radius or 62
stealDuration()
if normal.stealConn then normal.stealConn:Disconnect()
normal.stealConn = nil end
local elapsed = 0
normal.stealConn = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function(deltaTime)
if not normal.enabled or not y.AutoSteal then return end
if _G._AdaptStealMode ~= "NORMAL" then bJ()
return end
elapsed = elapsed + (deltaTime or 0)
if elapsed < SCAN_INTERVAL then return end
elapsed = 0
normal.radius = tonumber(x.StealRadius) or normal.radius or 62
local target = closestPrompt(normal.radius)
_G._RaVeStealTargetPos = target and target.Spawn and target.Spawn.Position or nil
if stealActive or not target then return end
if _G._AdaptNormalVersion == "V3" then executeNormalV3(target) elseif _G._AdaptNormalVersion == "V2" then executeNormalV2(target) else executeNormal(target) end end))
z.autoSteal = normal.stealConn end
cC = function()
bK.enabled = false
runToken = runToken + 1
if bK.stealConn then bK.stealConn:Disconnect()
bK.stealConn = nil end
releaseActiveFallback()
releaseAllReady()
lastProgress = 0
stealActive = false
normal.isStealing = false
bK.StealState.active = false
bK.StealState.phase = "idle"
D = false
b5() end
cB = function()
bK.enabled = true
if bK.stealConn then bK.stealConn:Disconnect()
bK.stealConn = nil end
local elapsed = 0
bK.stealConn = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function(deltaTime)
if not bK.enabled or not y.AutoSteal then return end
if _G._AdaptStealMode ~= "SEMI" then cC()
return end
elapsed = elapsed + (deltaTime or 0)
if elapsed < SCAN_INTERVAL then return end
elapsed = 0
local target = closestPrompt(tonumber(bK.CFG.PRIME_RANGE) or 80)
_G._RaVeStealTargetPos = target and target.Spawn and target.Spawn.Position or nil
if stealActive or not target then return end
executeSemi(target) end)) end
bK.Rescan = function()
scanPrompts(true) end
_G.CandyNormalAutoStealSetRadius = function(H)
normal.radius = tonumber(H) or normal.radius or 62 end
_G.CandyNormalAutoStealStop = function()
bJ() end
_G.CandyNormalAutoStealStart = function()
bH() end
_G.CandySemiAutoStealSetRadius = function(H)
local n = tonumber(H)
if n then bK.CFG.STEAL_RANGE = n end end
_G.CandySemiAutoStealStop = function()
cC() end
_G.CandySemiAutoStealStart = function()
cB() end
_G._CandyStealSetNormalV2StopAt = function(value)
value = tonumber(value)
if value == 75 or value == 80 or value == 85 or value == 90 then _G._AdaptNormalV2StopAt = value
return true end
return false end end do local HOLD_MIN, HOLD_MAX, ENTRY_DELAY, PRIME_RANGE, COOLDOWN = 1.3, 2.6, 0.3, 80, 0.05
local PROMPT_CACHE_REFRESH = 0.15
local cachedPrompts, promptCacheTime = {}, 0
local semiData = {}
local semiState = { active = false, startTime = 0, phase = "idle", lastResultTime = 0, success = false, fill = 0 }
local semiStealConn, semiStealRenderConn = nil, nil
local function isSemiV2Live()
return y.AutoSteal and _G._AdaptStealMode == "SEMI" and _G._AdaptSemiVersion == "V2" end
local function semiRadius()
return tonumber(bK.CFG.STEAL_RANGE) or 9 end
local function isMyPlotByName(plotName)
local b8 = workspace:FindFirstChild("Plots")
if not b8 then return false end
local b9 = b8:FindFirstChild(plotName)
if not b9 then return false end
local ba = b9:FindFirstChild("PlotSign")
if ba then local bb = ba:FindFirstChild("YourBase")
if bb and bb:IsA("BillboardGui") then return bb.Enabled == true end end
return false end
local function findNearestPrompt(radiusOverride)
local bz = g.Character
if not bz then return nil, math.huge end
local bA = bz:FindFirstChild("HumanoidRootPart")
if not bA then return nil, math.huge end
local searchRadius = radiusOverride or semiRadius()
local ct = tick()
if ct - promptCacheTime < PROMPT_CACHE_REFRESH and #cachedPrompts > 0 then local np, nd = nil, math.huge
for o, bs in ipairs(cachedPrompts) do if bs.spawn and bs.spawn.Parent and bs.prompt and bs.prompt.Parent then local bI = (bs.spawn.Position - bA.Position).Magnitude
if bI <= searchRadius and bI < nd then np = bs.prompt
nd = bI end end end
if np then return np, nd end end
cachedPrompts = {}
promptCacheTime = ct
local b8 = workspace:FindFirstChild("Plots")
if not b8 then return nil, math.huge end
local np, nd = nil, math.huge
for o, b9 in ipairs(b8:GetChildren()) do if not isMyPlotByName(b9.Name) then local bd = b9:FindFirstChild("AnimalPodiums")
if bd then for o, be in ipairs(bd:GetChildren()) do pcall(function()
local bf = be:FindFirstChild("Base")
local bg = bf and bf:FindFirstChild("Spawn")
if bg then local cj = bg:FindFirstChild("PromptAttachment")
if cj then for o, ak in ipairs(cj:GetChildren()) do if ak:IsA("ProximityPrompt") then local bI = (bg.Position - bA.Position).Magnitude
table.insert(cachedPrompts, { prompt = ak, spawn = bg })
if bI <= searchRadius and bI < nd then np = ak
nd = bI end
break end end end end end) end end end end
return np, nd end
local function getPromptDistance(ak)
local bz = g.Character
local bA = bz and bz:FindFirstChild("HumanoidRootPart")
if not bA or not ak or not ak.Parent then return math.huge end
local holder = ak.Parent
local cm
if holder:IsA("Attachment") then cm = holder.WorldPosition elseif holder:IsA("BasePart") then cm = holder.Position else local bT = holder:FindFirstAncestorWhichIsA("BasePart")
if bT then cm = bT.Position end end
return cm and (bA.Position - cm).Magnitude or math.huge end
local function getSemiCallbacks(ak)
local bs = semiData[ak]
if bs then return bs end
bs = { hold = {}, trigger = {}, ready = true }
semiData[ak] = bs
pcall(function()
if getconnections then for o, bv in ipairs(getconnections(ak.PromptButtonHoldBegan)) do if bv.Function then table.insert(bs.hold, bv.Function) end end
for o, bv in ipairs(getconnections(ak.Triggered)) do if bv.Function then table.insert(bs.trigger, bv.Function) end end end end)
return bs end
local function beginSemiSteal(ak)
local bs = getSemiCallbacks(ak)
if not bs.ready or #bs.hold == 0 or #bs.trigger == 0 then return end
bs.ready = false
semiState.active = true
semiState.startTime = tick()
semiState.fill = 0
semiState.lastResultTime = 0
semiState.phase = "holding"
D = true
task.spawn(function()
for o, bF in ipairs(bs.hold) do task.spawn(function()
pcall(bF) end) end
task.wait(HOLD_MIN)
semiState.phase = "waitingRange"
local wasInRange = getPromptDistance(ak) <= semiRadius()
local fired = false
while isSemiV2Live() and tick() - semiState.startTime <= HOLD_MAX and ak.Parent do if getPromptDistance(ak) <= semiRadius() then if not wasInRange then task.wait(ENTRY_DELAY) end
for o, bF in ipairs(bs.trigger) do task.spawn(function()
pcall(bF) end) end
pcall(function()
if _G.AutoCarrySpeed and _G.AutoCarrySpeed.WatchPickup then _G.AutoCarrySpeed.WatchPickup(1.25) end end)
fired = true
break end
task.wait() end
semiState.success = fired
semiState.phase = fired and "success" or "failed"
semiState.active = false
semiState.lastResultTime = tick()
D = false
task.wait(COOLDOWN)
bs.ready = true end) end
local updateSemiBar = LPH_NO_VIRTUALIZE(function(dt)
if not (_G._AdaptStealMode == "SEMI" and _G._AdaptSemiVersion == "V2") then return end
local recent = semiState.lastResultTime > 0 and tick() - semiState.lastResultTime < 0.75
local target = 0
if semiState.active then target = math.clamp((tick() - semiState.startTime) / HOLD_MIN, 0, 1) elseif recent then target = 1 end
semiState.fill = semiState.fill + (target - semiState.fill) * math.min((dt or 0.016) * 14, 1)
b3(math.clamp(semiState.fill, 0, 1)) end)
_G._AdaptSemiV2Start = function()
if semiStealConn then return end
semiState.fill = 0
semiState.active = false
semiState.phase = "idle"
b5()
semiStealRenderConn = d.RenderStepped:Connect(updateSemiBar)
semiStealConn = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
if not (_G._AdaptStealMode == "SEMI" and _G._AdaptSemiVersion == "V2") then if not semiState.active then pcall(_G._AdaptSemiV2Stop) end
return end
if not isSemiV2Live() or semiState.active then return end
local ak = findNearestPrompt(PRIME_RANGE)
if ak then beginSemiSteal(ak) end end)) end
_G._AdaptSemiV2Running = function()
return semiStealConn ~= nil end
_G._AdaptSemiV2Stop = function(resetBar)
if semiStealConn then semiStealConn:Disconnect()
semiStealConn = nil end
if semiStealRenderConn then semiStealRenderConn:Disconnect()
semiStealRenderConn = nil end
semiState.active = false
semiState.phase = "idle"
semiState.fill = 0
cachedPrompts = {}
promptCacheTime = 0
D = false
if resetBar ~= false then b5() end end end
local function cSemiV2Running()
return _G._AdaptSemiV2Running ~= nil and _G._AdaptSemiV2Running() == true end
local function cWantedEngine()
if _G._AdaptStealMode == "SEMI" then return _G._AdaptSemiVersion == "V2" and "semiV2" or "semiV1" end
return "normal" end
_G._CandyStealEngine = function()
local nRunning = {}
if z.autoSteal ~= nil then table.insert(nRunning, "normal") end
if bK.stealConn ~= nil then table.insert(nRunning, "semiV1") end
if cSemiV2Running() then table.insert(nRunning, "semiV2") end
return nRunning end
local function cD()
local want = cWantedEngine()
if want ~= "normal" and z.autoSteal ~= nil then bJ() end
if want ~= "semiV1" and bK.stealConn ~= nil then cC() end
if want ~= "semiV2" and cSemiV2Running() then pcall(_G._AdaptSemiV2Stop) end
if not y.AutoSteal then return end
if want == "semiV2" then if not cSemiV2Running() and _G._AdaptSemiV2Start then pcall(_G._AdaptSemiV2Start) end elseif want == "semiV1" then if bK.stealConn == nil then cB() end else
if z.autoSteal == nil then bH() end end end
local function cE()
pcall(_G._AdaptSemiV2Stop)
bJ()
cC() end do _G._RaVeRagdollStealState = _G._RaVeRagdollStealState or {}
local cF = _G._RaVeRagdollStealState
if _G._CandyRagdollStealEnabled == nil then _G._CandyRagdollStealEnabled = true end
-- Primary steal path (Mommy-style stability: single path, no dual normal/semi race)
cF.enabled = _G._CandyRagdollStealEnabled ~= false
cF.active = false
cF.triggered = false
cF.startTime = 0
cF.savedAutoSteal = nil
cF.autoStealPaused = false
local function cSyncStealRow()
local cRow = _G._CandyAutoStealToggle
if cRow and cRow.SetVisual then pcall(cRow.SetVisual, true) end end
local function cG()
y.AutoSteal = false
pcall(_G._AdaptSemiV2Stop)
pcall(bJ)
pcall(cC) end
local function cH()
y.AutoSteal = true
pcall(_G._AdaptSemiV2Stop)
pcall(bJ)
pcall(cC)
pcall(cD)
cSyncStealRow() end
local function cI(cJ)
if cJ and cF.savedAutoSteal and cF.autoStealPaused then cH() end
cF.active = false
cF.triggered = false
cF.startTime = 0
cF.savedAutoSteal = nil
cF.autoStealPaused = false end
_G._CandyAutoStealIntent = function()
if cF.autoStealPaused and cF.savedAutoSteal then return true end
return y.AutoSteal == true end
_G._CandyRagdollStealUserSet = function(cWant)
if cWant == false then cF.savedAutoSteal = false
cF.autoStealPaused = false elseif cF.active and cF.autoStealPaused then cF.savedAutoSteal = true end end
_G._CandyRagdollStealSet = function(cOn)
local cWant = cOn ~= false
_G._CandyRagdollStealEnabled = cWant
cF.enabled = cWant
if not cWant and cF.active then cI(true) end
return cWant end
_G._CandyRagdollStealGet = function()
return _G._CandyRagdollStealEnabled ~= false end
if _G._RaVeRagdollStealConnection then pcall(function()
_G._RaVeRagdollStealConnection:Disconnect() end)
_G._RaVeRagdollStealConnection = nil end
_G._CandyRagdollDelays = { normalV1 = 1.35, normalV2 = 1.5, normalV3 = 1.35, semiV1 = 1.4, semiV2 = 1.4, }
local function cRagdollDelay()
local cRt = _G._CandyRagdollDelays
if _G._AdaptStealMode == "SEMI" then if _G._AdaptSemiVersion == "V2" then return tonumber(cRt.semiV2) or 1.4 end
return tonumber(cRt.semiV1) or 1.4 end
if _G._AdaptNormalVersion == "V3" then return tonumber(cRt.normalV3) or 1.35 end
if _G._AdaptNormalVersion == "V2" then return tonumber(cRt.normalV2) or 1.5 end
return tonumber(cRt.normalV1) or 1.35 end
local function cRagdollModeOk()
return true end
_G._RaVeRagdollStealConnection = d.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
if not cF.enabled or not cRagdollModeOk() then if cF.active then cI(true) end
return end
local bz = g.Character
local cK = bz and bz:FindFirstChildOfClass("Humanoid")
if not cK then cI(true)
return end
local cL = cK:GetState()
local cM = cL == Enum.HumanoidStateType.Physics
or cL == Enum.HumanoidStateType.Ragdoll
or cL == Enum.HumanoidStateType.FallingDown
if cM and not cF.active then cF.active = true
cF.triggered = false
cF.startTime = tick()
cF.savedAutoSteal = y.AutoSteal == true
if cF.savedAutoSteal then cF.autoStealPaused = true
cG() end end
if not cF.active then return end
local cv = tick() - cF.startTime
local cRd = cRagdollDelay()
if cv >= cRd and not cF.triggered then cF.triggered = true
if cF.savedAutoSteal then cH()
cF.autoStealPaused = false end elseif cv >= cRd + 1.25 and not cM then cI(false) end end)) end
NUL = { [Enum.KeyCode.W] = true, [Enum.KeyCode.A] = true, [Enum.KeyCode.S] = true, [Enum.KeyCode.D] = true, [Enum.KeyCode.Up] = true, [Enum.KeyCode.Left] = true, [Enum.KeyCode.Down] = true,
[Enum.KeyCode.Right] = true, }
local cP = { L = false, R = false, lRef = nil, rRef = nil, startL = nil, stopL = nil, startR = nil, stopR = nil } do local cQ = { active = false, previous = nil, graceUntil = 0, conn = nil }
local function cR(cS)
local an = tostring(cS or ""):lower()
return an:find("bat") or an:find("slap") or an:find("medusa") or an:find("head") or an:find("stone") end
local function cT(bz)
if not bz then return false end
if g:GetAttribute("Stealing") == true
or g:GetAttribute("AntiKick") == true
or bz:GetAttribute("Stealing") == true then return true end
for o, cS in ipairs({ "Carrying", "IsCarrying", "Grabbed", "Holding", "StealHold", "HasGrab" }) do local H = bz:FindFirstChild(cS, true)
if H
and ( H:IsA("BoolValue") and H.Value
or H:IsA("ObjectValue") and H.Value
or H:IsA("StringValue") and H.Value ~= "" ) then return true end end
for o, c7 in ipairs(bz:GetChildren()) do local an = c7.Name:lower()
if c7:IsA("Tool") and not cR(an) then return true end
if c7:IsA("Model")
and c7:FindFirstChildWhichIsA("BasePart", true)
and ( an:find("brainrot")
or an:find("animal")
or an:find("carry")
or an:find("grab")
or an:find("steal")
or an:find("hold") ) then return true end end
return false end
_G._CandyIsCarrying = cT
local function cU()
if _G._RvRefreshSpeedModes then pcall(_G._RvRefreshSpeedModes) end
if _G._RaVeAPI and _G._RaVeAPI.carry and _G._RaVeAPI.carry.SetVisual then pcall(_G._RaVeAPI.carry.SetVisual, _.family == "normal" and _.carry) end end
local function cV()
if cQ.active then cQ.graceUntil = tick() + 0.75
return end
cQ.previous = { family = _.family, carry = _.carry }
cQ.active = true
cQ.graceUntil = tick() + 0.75
_.carry = true
cU() end
local function cW()
if not cQ.active then return end
local cX = cQ.previous
cQ.active, cQ.previous = false, nil
if cX then _.family, _.carry = cX.family, cX.carry end
cU() end
_G._AdaptAutoCarry = _G._AdaptAutoCarry or false
_G._AdaptAutoCarryVersion = _G._AdaptAutoCarryVersion == "V2" and "V2" or "V1"
_G._AdaptAutoCarryV2Range = tonumber(_G._AdaptAutoCarryV2Range) or 15
local cQ2 = { spots = {}, nextScan = 0, latched = false, held = false, armed = true }
local function cQ2Scan()
local spots = {}
local b8 = workspace:FindFirstChild("Plots")
if not b8 then cQ2.spots = spots
return end
for o, b9 in ipairs(b8:GetChildren()) do local ba = b9:FindFirstChild("PlotSign")
local bb = ba and ba:FindFirstChild("YourBase")
local mine = bb and bb:IsA("BillboardGui") and bb.Enabled == true
if not mine then local bd = b9:FindFirstChild("AnimalPodiums")
if bd then for o, be in ipairs(bd:GetChildren()) do local bf = be:FindFirstChild("Base")
local bg = bf and bf:FindFirstChild("Spawn")
if bg then spots[#spots + 1] = bg.Position end end end end end
cQ2.spots = spots end
local function cV2Apply()
if not cQ.active then cQ.previous = { family = _.family, carry = _.carry }
cQ.active = true end
cQ.graceUntil = tick() + 0.75
_.carry = true
cU() end
local function cT2(bz)
local bA = bz and bz:FindFirstChild("HumanoidRootPart")
if not bA then return false end
local range = tonumber(_G._AdaptAutoCarryV2Range) or 15
local cm = _G._RaVeStealTargetPos
if typeof(cm) == "Vector3" and (bA.Position - cm).Magnitude <= range then return true end
local now = tick()
if now >= cQ2.nextScan then cQ2.nextScan = now + 0.5
cQ2Scan() end
for o, spot in ipairs(cQ2.spots) do if (bA.Position - spot).Magnitude <= range then return true end end
return false end
_G._AdaptStartAutoCarry = function()
if cQ.conn then cQ.conn:Disconnect() end
cQ.conn = d.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
if not _G._AdaptAutoCarry then cW()
return end
local bz = g.Character
local cY = bz and bz:FindFirstChildOfClass("Humanoid")
if not bz or not cY or cY.Health <= 0 then cW()
return end
local cZ
if _G._AdaptAutoCarryVersion == "V2" then local inRange = cT2(bz)
local carrying = cT(bz)
if not inRange then cQ2.armed = true end
if not inRange or _.carry ~= true then cQ2.latched = false end
if inRange and cQ2.armed and not cQ2.latched then cQ2.latched = true
cQ2.held = false
cV2Apply() end
if cQ.active then if carrying then cQ2.held = true
cQ.graceUntil = tick() + 0.75 elseif cQ2.held then cQ2.held = false
cQ2.latched = false
cQ2.armed = false
cW() elseif not inRange and tick() > cQ.graceUntil then cQ2.latched = false
cW() end end
return end
cZ = cT(bz)
if cZ then cV() elseif cQ.active then cW() end end)) end
g.CharacterAdded:Connect(function()
cQ2.latched, cQ2.held, cQ2.armed = false, false, true end)
_G._AdaptStopAutoCarry = function()
if cQ.conn then cQ.conn:Disconnect()
cQ.conn = nil end
cQ2.latched, cQ2.held, cQ2.armed = false, false, true
cW() end
_G.AutoCarrySpeed = { IsCarryingBrainrot = cT, Enable = cV, Disable = cW } end do local AP_L1, AP_L2 = Vector3.new(-476.48, -6.28, 92.73), Vector3.new(-483.12, -4.95, 94.80)
local AP_R1, AP_R2 = Vector3.new(-476.16, -6.52, 25.62), Vector3.new(-483.06, -5.03, 25.48)
local alConn, arConn = nil, nil
local alPhase, arPhase = 1, 1
local function autoRouteSpeed()
if _.family == "lagger" then return _.LG_N end
if _.family == "pinglagger" then return _.PL end
return _.NS end
local function BootswareAutoRouteStep(target)
local character = g.Character
local root = character and character:FindFirstChild("HumanoidRootPart")
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
if not root or not humanoid or humanoid.Health <= 0 then return false, nil end
local offset = Vector3.new(target.X - root.Position.X, 0, target.Z - root.Position.Z)
if offset.Magnitude <= 1 then return true, root end
local direction = offset.Unit
local NS = autoRouteSpeed()
_G._RaVeLiveSpeed = { v = NS, t = os.clock() }
local velocity = root.AssemblyLinearVelocity
humanoid:Move(direction, false)
root.AssemblyLinearVelocity = Vector3.new(direction.X * NS, velocity.Y, direction.Z * NS)
return false, root end
local function tryAutoRouteSteal()
local hook = _G._RaVeTryAutoRouteSteal
if type(hook) == "function" then pcall(hook) end end
local function clearAutoRouteMotion()
local character = g.Character
local root = character and character:FindFirstChild("HumanoidRootPart")
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
if humanoid then humanoid:Move(Vector3.zero, false) end
if root then root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero end end
local function resetL()
cP.L = false
if alConn then alConn:Disconnect()
alConn = nil end
alPhase = 1
clearAutoRouteMotion() end
local function resetR()
cP.R = false
if arConn then arConn:Disconnect()
arConn = nil end
arPhase = 1
clearAutoRouteMotion() end
cP.stopL = function()
resetL()
if cP.lRef and cP.lRef.SetVisual then cP.lRef.SetVisual(false) end end
cP.stopR = function()
resetR()
if cP.rRef and cP.rRef.SetVisual then cP.rRef.SetVisual(false) end end
cP.startL = function()
resetL()
cP.L = true
alConn = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
if not cP.L then return end
local reached, root = BootswareAutoRouteStep(alPhase == 1 and AP_L1 or AP_L2)
if not reached then return end
if alPhase == 1 then alPhase = 2
return end
if root then root.CFrame = CFrame.new(root.Position) end
tryAutoRouteSteal()
cP.stopL() end)) end
cP.startR = function()
resetR()
cP.R = true
arConn = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
if not cP.R then return end
local reached, root = BootswareAutoRouteStep(arPhase == 1 and AP_R1 or AP_R2)
if not reached then return end
if arPhase == 1 then arPhase = 2
return end
if root then root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, math.rad(180), 0) end
tryAutoRouteSteal()
cP.stopR() end)) end end do VlonESpeed.Gate = function()
return not (a1.aimbot or a1.desync or cP.L or cP.R) end
VlonESpeed:Start() end
local df = false
local dl = function(dm)
df = dm == true
local nInfJump = _G._CandyInfinityJump
if nInfJump then pcall(nInfJump.SetEnabled, df) end end
local dn = { enabled = false, conn = nil, ResetCooldown = 0 }
local function dp()
dn.enabled = true
pcall(CandyMovement.SetAntiRagdoll, true) end
local function dt()
dn.enabled = false
pcall(CandyMovement.SetAntiRagdoll, false) end
-- ========== ANTI BAT V1 (Mommy / Batman Hub engine) ==========
_G.AmbitiousAntiBatEnabled = _G.AmbitiousAntiBatEnabled == true
_G._AdaptAntiBat = _G._AdaptAntiBat or { enabled = false, conn = nil }
do
    local antiBatMode = "V1"
    local AB_MIN_POWER, AB_MAX_POWER, AB_RAGDOLL_POWER = 10000, 20000, 100
    local abCurrentPower = math.random(AB_MIN_POWER, AB_MAX_POWER)
    local abRagdollPowerUntil = 0
    local abAngle = 0
    local abPendingRestore = nil
    local AntiBatConn = nil
    local abRestoreBinding = "CandyAntiBatRestore"

    local function antiBatIsRagdolled()
        local character = g.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not humanoid then return false end
        if humanoid.PlatformStand then return true end
        local state = humanoid:GetState()
        if state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.FallingDown then return true end
        if character:GetAttribute("Ragdolled") or character:GetAttribute("Ragdoll") then return true end
        local endT = g:GetAttribute("RagdollEndTime") or character:GetAttribute("RagdollEndTime")
        if endT then
            local ok, now = pcall(function() return workspace:GetServerTimeNow() end)
            if ok and tonumber(endT) and tonumber(endT) - now > 0 then return true end
        end
        return false
    end

    _G.__CANDY_AB_GEN = (_G.__CANDY_AB_GEN or 0) + 1
    local abGen = _G.__CANDY_AB_GEN
    task.spawn(function()
        while abGen == _G.__CANDY_AB_GEN do
            task.wait(0.1)
            if not _G.AmbitiousAntiBatEnabled then continue end
            if antiBatIsRagdolled() then abRagdollPowerUntil = os.clock() + 1 end
            if os.clock() < abRagdollPowerUntil then
                abCurrentPower = AB_RAGDOLL_POWER
            else
                abCurrentPower = math.random(AB_MIN_POWER, AB_MAX_POWER)
            end
        end
    end)

    local function restoreAntiBatVelocity()
        local pending = abPendingRestore
        abPendingRestore = nil
        if not pending or not pending.root or not pending.root.Parent then return end
        pcall(function()
            local current = pending.root.AssemblyLinearVelocity
            if current.Magnitude < 50 then
                pending.root.AssemblyLinearVelocity = pending.saved or Vector3.zero
            end
        end)
    end

    local function stopAntiBat()
        if AntiBatConn then pcall(function() AntiBatConn:Disconnect() end) AntiBatConn = nil end
        pcall(function()
            if d and d.UnbindFromRenderStep then d:UnbindFromRenderStep(abRestoreBinding) end
        end)
        restoreAntiBatVelocity()
        _G._AmbitiousAntiBatHookRoot = nil
        _G._AmbitiousAntiBatSpiking = false
        _G._AdaptAntiBat.enabled = false
        _G._AdaptAntiBat.conn = nil
    end

    local function startAntiBat()
        stopAntiBat()
        _G._AdaptAntiBat.enabled = true
        pcall(function()
            if d and d.BindToRenderStep then
                d:BindToRenderStep(abRestoreBinding, Enum.RenderPriority.First.Value - 1, restoreAntiBatVelocity)
            end
        end)
        AntiBatConn = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
            restoreAntiBatVelocity()
            if not _G.AmbitiousAntiBatEnabled then return end
            local character = g.Character
            local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            if not humanoidRootPart or not humanoid or humanoid.Health <= 0 then return end
            abAngle = (abAngle + 0.35) % (math.pi * 2)
            local power = abCurrentPower
            local fakeVelocity = Vector3.new(math.cos(abAngle) * power, 0, math.sin(abAngle) * power)
            _G._AmbitiousAntiBatFakeLinear = fakeVelocity
            _G._AmbitiousAntiBatHookRoot = humanoidRootPart
            _G._AmbitiousAntiBatSpiking = true
            abPendingRestore = {
                root = humanoidRootPart,
                saved = humanoidRootPart.AssemblyLinearVelocity,
            }
            pcall(function()
                humanoidRootPart.AssemblyLinearVelocity = fakeVelocity
            end)
            task.defer(function()
                _G._AmbitiousAntiBatSpiking = false
            end)
        end))
        _G._AdaptAntiBat.conn = AntiBatConn

        -- Metamethod velocity spoof so server/other scripts see fake velocity
        pcall(function()
            local mt = getrawmetatable and getrawmetatable(game)
            if not mt then return end
            local oldIndex, oldNewIndex = mt.__index, mt.__newindex
            local setreadonly = setreadonly or (make_writeable and function(t, r)
                if r then make_readonly(t) else make_writeable(t) end
            end)
            local checkcaller = checkcaller or function() return false end
            local isEqual = rawequal or function(a, b) return a == b end
            if setreadonly then pcall(setreadonly, mt, false) end
            mt.__index = newcclosure and newcclosure(function(obj, key)
                if (key == "AssemblyLinearVelocity" or key == "Velocity" or key == "AssemblyAngularVelocity" or key == "RotVelocity")
                    and _G.AmbitiousAntiBatEnabled and not checkcaller()
                    and _G._AmbitiousAntiBatHookRoot and isEqual(obj, _G._AmbitiousAntiBatHookRoot)
                then
                    if key == "AssemblyLinearVelocity" or key == "Velocity" then
                        return _G._AmbitiousAntiBatFakeLinear or Vector3.zero
                    end
                    return _G._AmbitiousAntiBatFakeAngular or Vector3.zero
                end
                if type(oldIndex) == "function" then return oldIndex(obj, key) end
                if type(oldIndex) == "table" then return oldIndex[key] end
                return nil
            end) or function(obj, key)
                if (key == "AssemblyLinearVelocity" or key == "Velocity")
                    and _G.AmbitiousAntiBatEnabled and not checkcaller()
                    and _G._AmbitiousAntiBatHookRoot and isEqual(obj, _G._AmbitiousAntiBatHookRoot)
                then
                    return _G._AmbitiousAntiBatFakeLinear or Vector3.zero
                end
                if type(oldIndex) == "function" then return oldIndex(obj, key) end
                return nil
            end
            mt.__newindex = newcclosure and newcclosure(function(obj, key, val)
                if (key == "AssemblyLinearVelocity" or key == "Velocity" or key == "AssemblyAngularVelocity" or key == "RotVelocity")
                    and _G.AmbitiousAntiBatEnabled and not checkcaller()
                    and _G._AmbitiousAntiBatHookRoot and isEqual(obj, _G._AmbitiousAntiBatHookRoot)
                then
                    if key == "AssemblyLinearVelocity" or key == "Velocity" then
                        _G._AmbitiousAntiBatFakeLinear = val
                    else
                        _G._AmbitiousAntiBatFakeAngular = val
                    end
                    return
                end
                if type(oldNewIndex) == "function" then return oldNewIndex(obj, key, val) end
                if type(oldNewIndex) == "table" then oldNewIndex[key] = val end
            end) or function(obj, key, val)
                if type(oldNewIndex) == "function" then return oldNewIndex(obj, key, val) end
            end
            if setreadonly then pcall(setreadonly, mt, true) end
        end)
    end

    _G._AmbitiousAntiBatFakeLinear = Vector3.zero
    _G._AmbitiousAntiBatFakeAngular = Vector3.zero
    _G.AmbitiousAntiBat = {
        setEnabled = function(on)
            on = on == true
            _G.AmbitiousAntiBatEnabled = on
            if on then startAntiBat() else stopAntiBat() end
        end,
        isEnabled = function() return _G.AmbitiousAntiBatEnabled == true end,
    }
    _G._AdaptStartAntiBat = function()
        _G.AmbitiousAntiBatEnabled = true
        startAntiBat()
    end
    _G._AdaptStopAntiBat = function()
        _G.AmbitiousAntiBatEnabled = false
        stopAntiBat()
    end
    if _G.AmbitiousAntiBatEnabled then startAntiBat() end
    g.CharacterAdded:Connect(function()
        if _G.AmbitiousAntiBatEnabled then startAntiBat() else stopAntiBat() end
    end)
end
_G._AdaptUnwalk = _G._AdaptUnwalk or { enabled = false, savedAnimate = nil }
_G._AdaptStartUnwalk = function()
local dv = g.Character
if not dv then return end
local cY = dv:FindFirstChildOfClass("Humanoid")
if cY then for o, a4 in ipairs(cY:GetPlayingAnimationTracks()) do pcall(function()
a4:Stop() end) end end
local dw = dv:FindFirstChild("Animate")
if dw then _G._AdaptUnwalk.savedAnimate = dw:Clone()
dw:Destroy() end end
_G._AdaptStopUnwalk = function()
_G._AdaptUnwalk.enabled = false
local dv = g.Character
if dv and _G._AdaptUnwalk.savedAnimate then _G._AdaptUnwalk.savedAnimate:Clone().Parent = dv
_G._AdaptUnwalk.savedAnimate = nil end end
_G._AdaptTryHard = _G._AdaptTryHard or { enabled = false, conn = nil, originalAnims = nil }
_G._AdaptApplyTryHard = function()
local dx = { idle1 = "rbxassetid://133806214992291", idle2 = "rbxassetid://94970088341563", walk = "rbxassetid://707897309", run = "rbxassetid://707861613", jump = "rbxassetid://116936326516985",
fall = "rbxassetid://116936326516985", climb = "rbxassetid://116936326516985", swim = "rbxassetid://116936326516985", swimidle = "rbxassetid://116936326516985", }
local function dy(dz)
if not dz then return false end
for o, a6 in pairs(dx) do if a6 == dz then return true end end
return false end
local function dA(bz)
local dB = bz:FindFirstChild("Animate")
if not dB then return end
local function P(dq)
return dq and dq.AnimationId or nil end
local dC = { idle1 = P(dB.idle and dB.idle.Animation1), idle2 = P(dB.idle and dB.idle.Animation2), walk = P(dB.walk and dB.walk.WalkAnim), run = P(dB.run and dB.run.RunAnim),
jump = P(dB.jump and dB.jump.JumpAnim), fall = P(dB.fall and dB.fall.FallAnim), climb = P(dB.climb and dB.climb.ClimbAnim), swim = P(dB.swim and dB.swim.Swim),
swimidle = P(dB.swimidle and dB.swimidle.SwimIdle), }
if not dy(dC.walk) then _G._AdaptTryHard.originalAnims = dC end end
local function dD(bz)
local dB = bz:FindFirstChild("Animate")
if not dB then return end
local function dE(dq, dz)
if dq then dq.AnimationId = dz end end
dE(dB.idle and dB.idle.Animation1, dx.idle1)
dE(dB.idle and dB.idle.Animation2, dx.idle2)
dE(dB.walk and dB.walk.WalkAnim, dx.walk)
dE(dB.run and dB.run.RunAnim, dx.run)
dE(dB.jump and dB.jump.JumpAnim, dx.jump)
dE(dB.fall and dB.fall.FallAnim, dx.fall)
dE(dB.climb and dB.climb.ClimbAnim, dx.climb)
dE(dB.swim and dB.swim.Swim, dx.swim)
dE(dB.swimidle and dB.swimidle.SwimIdle, dx.swimidle) end
if _G._AdaptTryHard.conn then _G._AdaptTryHard.conn:Disconnect()
_G._AdaptTryHard.conn = nil end
local bz = g.Character
if bz then dA(bz)
dD(bz)
local dF = bz:FindFirstChildOfClass("Humanoid")
if dF then for o, dG in ipairs(dF:GetPlayingAnimationTracks()) do pcall(function()
dG:Stop(0) end) end
pcall(function()
dF:ChangeState(Enum.HumanoidStateType.Running) end) end end
_G._AdaptTryHard.conn = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
local dv = g.Character
if dv then dD(dv) end end))
_G._AdaptTryHardSave = dA
_G._AdaptTryHardApplyPack = dD end
_G._AdaptStopTryHard = function()
_G._AdaptTryHard.enabled = false
if _G._AdaptTryHard.conn then _G._AdaptTryHard.conn:Disconnect()
_G._AdaptTryHard.conn = nil end
local bz = g.Character
local dB = bz and bz:FindFirstChild("Animate")
local dH = _G._AdaptTryHard.originalAnims
if dB and dH then local function dE(dq, dz)
if dq and dz then dq.AnimationId = dz end end
dE(dB.idle and dB.idle.Animation1, dH.idle1)
dE(dB.idle and dB.idle.Animation2, dH.idle2)
dE(dB.walk and dB.walk.WalkAnim, dH.walk)
dE(dB.run and dB.run.RunAnim, dH.run)
dE(dB.jump and dB.jump.JumpAnim, dH.jump)
dE(dB.fall and dB.fall.FallAnim, dH.fall)
dE(dB.climb and dB.climb.ClimbAnim, dH.climb)
dE(dB.swim and dB.swim.Swim, dH.swim)
dE(dB.swimidle and dB.swimidle.SwimIdle, dH.swimidle) end
_G._AdaptTryHard.originalAnims = nil
local cY = bz and bz:FindFirstChildOfClass("Humanoid")
if cY then for o, a4 in ipairs(cY:GetPlayingAnimationTracks()) do pcall(function()
a4:Stop(0) end) end end end
_G._RaVeAnimationPackList = {
"Off",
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
"Levitate",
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
Ninja = { { 656117400, 656117400 }, 656121766, 656118852, 656117878, 656115606, 656114359, 656119721, 656121397 },
Knight = { { 657595757, 657595757 }, 657552124, 657564596, 658409194, 657600338, 658360781 },
Elder = { { 845397899, 845397899 }, 845403856, 845386501, 845398858, 845397673, 845392038 },
Levitate = { { 616006778, 616006778 }, 616013216, 616013216, 616008936, 616005863, 616003713, 616011509, 616012453 },
Astronaut = { { 891621366, 891621366 }, 891636393, 891636393, 891627522, 891617961, 891609353 },
Pirate = { { 750781874, 750781874 }, 750785693, 750783738, 750782230, 750780242, 750779899 },
Toy = { { 782841498, 782841498 }, 782843345, 782842708, 782847020, 782846423, 782843869 },
Vampire = { { 1083445855, 1083445855 }, 1083473930, 1083462077, 1083455352, 1083443587, 1083439238 },
Werewolf = { { 1083195517, 1083195517 }, 1083178339, 1083216690, 1083218792, 1083189019, 1083182000 },
Rthro = { { 2510196951, 2510196951 }, 2510202577, 2510198475, 2510197830, 2510195892, 2510192778 },
Stylish = { { 616136790, 616136790 }, 616146177, 616140816, 616139451, 616134815, 616133594, 616143378, 616144772 },
["Adidas Sports"] = { { 18537376492, 18537371272 }, 18537392113, 18537384940, 18537380791, 18537367238, 18537363391, 18537389531, 18537387180 },
["Adidas Community"] = { { 122257458498464, 102357151005774 }, 122150855457006, 82598234841035, 75290611992385, 98600215928904, 88763136693023, 133308483266208, 109346520324160 },
["Adidas Aura"] = { { 110211186840347, 114191137265065 }, 83842218823011, 118320322718866, 109996626521204, 95603166884636, 97824616490448, 134530128383903, 94922130551805 },
["Wicked Popular"] = { { 118832222982049, 76049494037641 }, 92072849924640, 72301599441680, 104325245285198, 121152442762481, 131326830509784, 99384245425157, 113199415118199 },
["Dancing Through Life"] = { { 92849173543269, 132238900951109 }, 73718308412641, 135515454877967, 78508480717326, 78147885297412, 129447497744818, 110657013921774, 129183123083281 },
["Catwalk Glam"] = { { 133806214992291, 94970088341563 }, 109168724482748, 81024476153754, 116936326516985, 92294537340807, 119377220967554, 134591743181628, 98854111361360 },
["No Boundaries"] = { { 18747067405, 18747063918 }, 18747074203, 18747070484, 18747069148, 18747062535, 18747060903, 18747073181, 18747071682 },
["Amazon Unboxed"] = { { 98281136301627, 98281136301627 }, 90478085024465, 134824450619865, 121454505477205, 94788218468396, 121145883950231, 105962919001086, 129126268464847 },
NFL = { { 92080889861410, 74451233229259 }, 110358958299415, 117333533048078, 119846112151352, 129773241321032, 134630013742019, 132697394189921, 79090109939093 },
Mage = { { 10921144709, 10921145797 }, 10921152678, 10921148209, 10921149743, 10921148939, 10921143404, 10921150788, 10921151661 },
Superhero = { { 10921288909, 10921290167 }, 10921298616, 10921291831, 10921294559, 10921293373, 10921286911, 10921295495, 10921297391 },
Robot = { { 616088211, 616089559 }, 616095330, 616091570, 616090535, 616087089, 616086039, 616092998, 616094091 },
Bubbly = { { 910004836, 910009958 }, 910034870, 910025107, 910016857, 910001910, 909997997, 910028158, 910030921 },
Cartoon = { { 742637544, 742638445 }, 742640026, 742638842, 742637942, 742637151, 742636889, 742639220, 742639812 },
}
_G._RaVeAnimationOriginals = _G._RaVeAnimationOriginals or setmetatable({}, { __mode = "k" })
_G._RaVeEnsureAnimObj = function(dJ, c7)
if not dJ then
return nil
end
local dq = dJ:FindFirstChild(c7)
if not dq then
pcall(function()
local dr = Instance.new("Animation")
dr.Name = c7
dr.Parent = dJ
dq = dr
end)
end
return dq
end
_G._RaVeWaitAnimate = function(dWait)
local bz = g.Character
if not bz and dWait then
bz = g.CharacterAdded:Wait()
end
if not bz then
return nil, nil
end
local dB = bz:FindFirstChild("Animate")
local function dOk(dz)
return dz ~= nil
and dz:FindFirstChild("idle") ~= nil
and dz:FindFirstChild("walk") ~= nil
and dz:FindFirstChild("run") ~= nil
and dz:FindFirstChild("jump") ~= nil
end
if not dOk(dB) and dWait then
for o = 1, 100 do
bz = g.Character or bz
dB = bz and bz:FindFirstChild("Animate")
if dOk(dB) then
break
end
task.wait(0.1)
end
end
return bz, dB
end
_G._RaVeApplyAnimationPack = function(cS, dWait)
cS = cS or "Off"
_G._AdaptAnimPack = cS
_G._RaVeAnimPackSeq = (_G._RaVeAnimPackSeq or 0) + 1
local bz, dB = _G._RaVeWaitAnimate(dWait == true)
if not bz or not dB then
return false
end
local function dI(bP, c7)
return _G._RaVeEnsureAnimObj(dB:FindFirstChild(bP), c7)
end
local dK = {
dI("idle", "Animation1"),
dI("idle", "Animation2"),
dI("walk", "WalkAnim"),
dI("run", "RunAnim"),
dI("jump", "JumpAnim"),
dI("fall", "FallAnim"),
dI("climb", "ClimbAnim"),
dI("swim", "Swim"),
dI("swimidle", "SwimIdle"),
}
if not _G._RaVeAnimationOriginals[bz] then
local dL = {}
for aC = 1, 9 do
local c2 = dK[aC]
dL[aC] = c2 and c2.AnimationId or nil
end
_G._RaVeAnimationOriginals[bz] = dL
end
local dM = _G._RaVeAnimationOriginals[bz]
local dN = _G._RaVeAnimationPacks[cS]
if dN then
local function dY(dq)
if type(dq) == "number" and dq > 0 then
return "rbxassetid://" .. string.format("%.0f", dq)
end
return nil
end
local dZ = dN[1] or {}
local d1 = dY(dZ[1]) or dY(dZ[2])
local d2 = dY(dZ[2]) or d1
local d3 = dY(dN[7])
dM = {
d1,
d2,
dY(dN[2]),
dY(dN[3]),
dY(dN[4]),
dY(dN[5]),
dY(dN[6]),
d3,
dY(dN[8]) or d3,
}
end
local cY = bz:FindFirstChildOfClass("Humanoid")
if cY then
for o, dG in ipairs(cY:GetPlayingAnimationTracks()) do
pcall(function()
dG:Stop(0)
end)
end
end
for aC = 1, 9 do
local c2 = dK[aC]
if c2 and dM and dM[aC] then
pcall(function()
c2.AnimationId = dM[aC]
end)
end
end
pcall(function()
dB.Disabled = true
task.wait()
dB.Disabled = false
end)
if cY then
pcall(function()
cY:ChangeState(Enum.HumanoidStateType.Landed)
task.wait(0.03)
cY:ChangeState(Enum.HumanoidStateType.Running)
end)
end
return true
end
_G._RaVeAnimPackApplied = function(cS)
local dN = _G._RaVeAnimationPacks[cS]
if not dN then
return true
end
local bz = g.Character
local dB = bz and bz:FindFirstChild("Animate")
local dJ = dB and dB:FindFirstChild("walk")
local dq = dJ and dJ:FindFirstChild("WalkAnim")
if not dq then
return false
end
if type(dN[2]) ~= "number" then return true end
return dq.AnimationId == ("rbxassetid://" .. string.format("%.0f", dN[2]))
end
_G._RaVeRestoreAnimPack = function()
local cS = _G._AdaptAnimPack
if type(cS) ~= "string" or cS == "" or cS == "Off" then
return
end
if not _G._RaVeAnimationPacks[cS] then
return
end
if _G._RaVeAnimRestoring then
return
end
_G._RaVeAnimRestoring = true
task.spawn(function()
local d4 = nil
for o = 1, 12 do
if _G._AdaptAnimPack ~= cS then
break
end
if d4 ~= nil and _G._RaVeAnimPackSeq ~= d4 then
break
end
pcall(_G._RaVeApplyAnimationPack, cS, true)
d4 = _G._RaVeAnimPackSeq
task.wait(0.6)
if _G._AdaptAnimPack ~= cS or _G._RaVeAnimPackSeq ~= d4 then
break
end
local dOk = false
pcall(function()
dOk = _G._RaVeAnimPackApplied(cS)
end)
if dOk then
break
end
task.wait(0.9)
end
_G._RaVeAnimRestoring = false
end)
end
_G.CandyNoPlayerCollisionEnabled = true
_G.CandyNoPlayerCollisionState = _G.CandyNoPlayerCollisionState or { connections = {} }
_G.CandySetOtherPlayerCollision = function(cF)
for o, dO in ipairs(a:GetPlayers()) do if dO ~= g and dO.Character then for o, bT in ipairs(dO.Character:GetDescendants()) do if bT:IsA("BasePart") then pcall(function()
bT.CanCollide = cF end) end end end end end
local function dP()
if _G.CandyNoPlayerCollisionState.running then return end
_G.CandyNoPlayerCollisionEnabled = true
_G.CandyNoPlayerCollisionState.running = true
for o, bv in ipairs(_G.CandyNoPlayerCollisionState.connections or {}) do pcall(function()
bv:Disconnect() end) end
_G.CandyNoPlayerCollisionState.connections = {}
_G.CandySetOtherPlayerCollision(false)
table.insert( _G.CandyNoPlayerCollisionState.connections, g.CharacterAdded:Connect(function()
task.wait(0.5)
if _G.CandyNoPlayerCollisionEnabled then _G.CandySetOtherPlayerCollision(false) end end) )
table.insert( _G.CandyNoPlayerCollisionState.connections, a.PlayerAdded:Connect(function(dO)
local dQ = dO.CharacterAdded:Connect(function()
task.wait(0.5)
if _G.CandyNoPlayerCollisionEnabled then _G.CandySetOtherPlayerCollision(false) end end)
table.insert(_G.CandyNoPlayerCollisionState.connections, dQ) end) )
local dR = 0
table.insert( _G.CandyNoPlayerCollisionState.connections, d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function(dS)
dR = dR + (dS or 0)
if dR < 0.25 then return end
dR = 0
_G.CandyNoPlayerCollisionEnabled = true
for o, dO in ipairs(a:GetPlayers()) do if dO ~= g and dO.Character then for o, bT in ipairs(dO.Character:GetDescendants()) do if bT:IsA("BasePart") and bT.CanCollide then pcall(function()
bT.CanCollide = false end) end end end end end)) ) end
dP()
g.CharacterAdded:Connect(function(bz)
if _G._AdaptUnwalk.enabled then task.wait(0.5)
_G._AdaptStartUnwalk() end
if _G._AdaptTryHard.enabled then task.wait(0.5)
if _G._AdaptTryHardSave then _G._AdaptTryHardSave(bz) end
if _G._AdaptTryHardApplyPack then _G._AdaptTryHardApplyPack(bz) end end
if _G._AdaptAntiBat and _G._AdaptAntiBat.enabled then task.wait(0.3)
_G._AdaptStopAntiBat()
_G._AdaptStartAntiBat() end
if _G._AdaptAnimPack and _G._AdaptAnimPack ~= "Off" then task.wait(0.2)
pcall(_G._RaVeRestoreAnimPack) end end)
local dT = game:GetService("Lighting")
local dU
local function dV()
if _G._AdaptAntiLagDescConn then pcall(function()
_G._AdaptAntiLagDescConn:Disconnect() end) end
_G._AdaptAntiLagDescConn = nil
_G._AdaptAntiLagScanToken = {}
if type(_G._AdaptAntiLagHiddenObstacleVolumes) == "table" then for part in pairs(_G._AdaptAntiLagHiddenObstacleVolumes) do pcall(function()
if part and part.Parent then part.LocalTransparencyModifier = 0 end end) end end
local defaults, terrainDefaults = _G._AdaptAntiLagDefaults, _G._AdaptAntiLagTerrainDefaults
if type(defaults) ~= "table" then defaults = {}
_G._AdaptAntiLagDefaults = defaults end
if type(terrainDefaults) ~= "table" then terrainDefaults = {}
_G._AdaptAntiLagTerrainDefaults = terrainDefaults end
local hiddenObstacleVolumes = {}
_G._AdaptAntiLagHiddenObstacleVolumes = hiddenObstacleVolumes
local queue, queueHead, queueTail, queueRunning = {}, 1, 0, false
local function isBaseObstacleVolume(obj)
if not obj:IsA("BasePart") then return false end
local events = workspace:FindFirstChild("Events")
if not events or not obj:IsDescendantOf(events) then return false end
local parent = obj.Parent
while parent and parent ~= events do if parent.Name == "ObstacleVolumes" then return true end
parent = parent.Parent end
return false end
local function apply(obj)
pcall(function()
if obj:IsA("BasePart") then if isBaseObstacleVolume(obj) then if hiddenObstacleVolumes[obj] == nil then hiddenObstacleVolumes[obj] = obj.LocalTransparencyModifier end
obj.LocalTransparencyModifier = 1 end
obj.Material = Enum.Material.Plastic
obj.Reflectance = 0
obj.CastShadow = false elseif obj:IsA("Decal") or obj:IsA("Texture") then obj.Transparency = 1
elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam")
or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then obj.Enabled = false
elseif obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then obj.Enabled = false
elseif obj:IsA("AnimationController") or obj:IsA("Animator") then for o, track in ipairs(obj:GetPlayingAnimationTracks()) do pcall(function()
track:Stop(0) end) end end end) end
local function queueObject(obj)
if not _G._AdaptAntiLagOn or not obj then return end
queueTail = queueTail + 1
queue[queueTail] = obj
if queueRunning then return end
queueRunning = true
local token = _G._AdaptAntiLagScanToken
task.spawn(function()
while _G._AdaptAntiLagOn and token == _G._AdaptAntiLagScanToken and queueHead <= queueTail do local remaining = queueTail - queueHead + 1
for oStep = 1, math.min(80, remaining) do local nextObject = queue[queueHead]
queue[queueHead] = nil
queueHead = queueHead + 1
if nextObject then apply(nextObject) end end
task.wait() end
if queueHead > queueTail then queue, queueHead, queueTail = {}, 1, 0 end
queueRunning = false end) end
_G._AdaptAntiLagOn = true
queue, queueHead, queueTail = {}, 1, 0
_G._AdaptAntiLagScanToken = {}
local scanToken = _G._AdaptAntiLagScanToken
defaults.Brightness = defaults.Brightness or dT.Brightness
defaults.FogEnd = defaults.FogEnd or dT.FogEnd
defaults.FogStart = defaults.FogStart or dT.FogStart
defaults.Diffuse = defaults.Diffuse or dT.EnvironmentDiffuseScale
defaults.Specular = defaults.Specular or dT.EnvironmentSpecularScale
defaults.Ambient = defaults.Ambient or dT.Ambient
dT.GlobalShadows = false
dT.FogEnd = 1e10
dT.FogStart = 1e10
dT.EnvironmentDiffuseScale = 0
dT.EnvironmentSpecularScale = 0
dT.Brightness = 1.5
dT.Ambient = Color3.fromRGB(60, 60, 60)
pcall(function()
local terrain = workspace.Terrain
terrainDefaults.Decoration = terrainDefaults.Decoration ~= nil and terrainDefaults.Decoration or terrain.Decoration
terrainDefaults.WaterWaveSize = terrainDefaults.WaterWaveSize or terrain.WaterWaveSize
terrainDefaults.WaterWaveSpeed = terrainDefaults.WaterWaveSpeed or terrain.WaterWaveSpeed
terrainDefaults.WaterReflectance = terrainDefaults.WaterReflectance or terrain.WaterReflectance
terrainDefaults.WaterTransparency = terrainDefaults.WaterTransparency or terrain.WaterTransparency
terrain.Decoration = false
terrain.WaterWaveSize = 0
terrain.WaterWaveSpeed = 0
terrain.WaterReflectance = 0
terrain.WaterTransparency = 1 end)
pcall(function()
settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01 end)
for o, effect in ipairs(dT:GetChildren()) do pcall(function()
if effect:IsA("BlurEffect") or effect:IsA("SunRaysEffect") or effect:IsA("ColorCorrectionEffect")
or effect:IsA("BloomEffect") or effect:IsA("DepthOfFieldEffect") then effect.Enabled = false end end) end
task.spawn(function()
for index, obj in ipairs(workspace:GetDescendants()) do if not _G._AdaptAntiLagOn or scanToken ~= _G._AdaptAntiLagScanToken then return end
apply(obj)
if index % 200 == 0 then task.wait() end end end)
if dU then dU:Disconnect() end
dU = workspace.DescendantAdded:Connect(LPH_NO_VIRTUALIZE(function(obj)
if _G._AdaptAntiLagOn then queueObject(obj) end end))
_G._AdaptAntiLagDescConn = dU end
local function dX()
_G._AdaptAntiLagOn = false
_G._AdaptAntiLagScanToken = {}
if dU then dU:Disconnect()
dU = nil end
_G._AdaptAntiLagDescConn = nil
if type(_G._AdaptAntiLagHiddenObstacleVolumes) == "table" then for part, originalTransparency in pairs(_G._AdaptAntiLagHiddenObstacleVolumes) do pcall(function()
if part and part.Parent then part.LocalTransparencyModifier = originalTransparency end end) end
table.clear(_G._AdaptAntiLagHiddenObstacleVolumes) end
local defaults = _G._AdaptAntiLagDefaults or {}
local terrainDefaults = _G._AdaptAntiLagTerrainDefaults or {}
pcall(function()
dT.GlobalShadows = true
if defaults.Brightness ~= nil then dT.Brightness = defaults.Brightness end
if defaults.FogEnd ~= nil then dT.FogEnd = defaults.FogEnd end
if defaults.FogStart ~= nil then dT.FogStart = defaults.FogStart end
if defaults.Diffuse ~= nil then dT.EnvironmentDiffuseScale = defaults.Diffuse end
if defaults.Specular ~= nil then dT.EnvironmentSpecularScale = defaults.Specular end
if defaults.Ambient ~= nil then dT.Ambient = defaults.Ambient end
local terrain = workspace.Terrain
if terrainDefaults.Decoration ~= nil then terrain.Decoration = terrainDefaults.Decoration end
if terrainDefaults.WaterWaveSize ~= nil then terrain.WaterWaveSize = terrainDefaults.WaterWaveSize end
if terrainDefaults.WaterWaveSpeed ~= nil then terrain.WaterWaveSpeed = terrainDefaults.WaterWaveSpeed end
if terrainDefaults.WaterReflectance ~= nil then terrain.WaterReflectance = terrainDefaults.WaterReflectance end
if terrainDefaults.WaterTransparency ~= nil then terrain.WaterTransparency = terrainDefaults.WaterTransparency end
for o, effect in ipairs(dT:GetChildren()) do pcall(function()
if effect:IsA("BlurEffect") or effect:IsA("SunRaysEffect") or effect:IsA("ColorCorrectionEffect")
or effect:IsA("BloomEffect") or effect:IsA("DepthOfFieldEffect") then effect.Enabled = true end end) end end) end
_G._AdaptStartAntiLag = dV
_G._AdaptStopAntiLag = dX
local dY
local function dZ()
if _G._AdaptVisualStripOn then return end
_G._AdaptVisualStripOn = true
_G._AdaptPotatoOn = true
_G._AdaptVisualStripConnections = _G._AdaptVisualStripConnections or {}
for o, conn in ipairs(_G._AdaptVisualStripConnections) do pcall(function()
conn:Disconnect() end) end
_G._AdaptVisualStripConnections = {}
local function isBrainrotVisual(obj)
local heldTool = obj:FindFirstAncestorOfClass("Tool")
if heldTool and g.Character and obj:IsDescendantOf(g.Character)
and g:GetAttribute("Stealing") == true then return true end
for o, player in ipairs(a:GetPlayers()) do if player.Character and obj:IsDescendantOf(player.Character) then return false end end
local current = obj
local inAnimalPodiums, animatedModel = false, false
for oStep = 1, 10 do if not current then break end
local name = string.lower(current.Name or "")
if string.find(name, "brainrot", 1, true) then return true end
if name == "animalpodiums" then inAnimalPodiums = true end
if current:IsA("Model") and (current:FindFirstChildOfClass("AnimationController")
or current:FindFirstChildOfClass("Animator")) then animatedModel = true end
current = current.Parent end
return inAnimalPodiums and animatedModel end
local function strip(obj)
if not _G._AdaptVisualStripOn then return end
pcall(function()
local brainrotVisual = isBrainrotVisual(obj)
if obj:IsA("BasePart") then if not brainrotVisual then obj.Material = Enum.Material.SmoothPlastic
obj.MaterialVariant = "" end
obj.Reflectance = 0
obj.CastShadow = false
local partName = string.lower(obj.Name or "")
if obj:FindFirstChildWhichIsA("Light", true) or string.find(partName, "light", 1, true)
or string.find(partName, "lamp", 1, true) then obj.LocalTransparencyModifier = 1 end
if obj:FindFirstAncestorOfClass("Accessory") then obj.LocalTransparencyModifier = 1 end
elseif obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") or obj:IsA("CharacterMesh") then obj:Destroy()
elseif obj:IsA("FaceControls") then obj:Destroy()
elseif obj:IsA("Decal") or obj:IsA("Texture") or obj:IsA("SurfaceAppearance") then if not brainrotVisual then obj:Destroy() end
elseif obj:IsA("SpecialMesh") then if not brainrotVisual then obj.TextureId = "" end
elseif obj:IsA("Animator") then local model = obj:FindFirstAncestorOfClass("Model")
if not (model and a:GetPlayerFromCharacter(model)) then for o, track in ipairs(obj:GetPlayingAnimationTracks()) do pcall(function()
track:Stop(0)
track:AdjustSpeed(0) end) end
table.insert(_G._AdaptVisualStripConnections, obj.AnimationPlayed:Connect(function(track)
if _G._AdaptVisualStripOn then pcall(function()
track:Stop(0)
track:AdjustSpeed(0) end) end end)) end
elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Smoke")
or obj:IsA("Fire") or obj:IsA("Sparkles") or obj:IsA("Highlight") then obj:Destroy()
elseif obj:IsA("Light") then local sourcePart = obj:FindFirstAncestorWhichIsA("BasePart")
if sourcePart then sourcePart.LocalTransparencyModifier = 1 end
obj:Destroy()
elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then obj.Image = ""
elseif obj:IsA("Sky") or obj:IsA("Atmosphere") or obj:IsA("Clouds") or obj:IsA("PostEffect") then obj:Destroy() end end) end
pcall(function()
dT.GlobalShadows = false
dT.EnvironmentDiffuseScale = 0
dT.EnvironmentSpecularScale = 0
dT.FogStart = 1e9
dT.FogEnd = 1e9
local terrain = workspace:FindFirstChildOfClass("Terrain")
if terrain then terrain.Decoration = false
terrain.WaterWaveSize = 0
terrain.WaterWaveSpeed = 0
terrain.WaterReflectance = 0
terrain.WaterTransparency = 1 end
for o, effect in ipairs(dT:GetDescendants()) do strip(effect) end end)
task.spawn(function()
for index, obj in ipairs(workspace:GetDescendants()) do if not _G._AdaptVisualStripOn then return end
strip(obj)
if index % 200 == 0 then task.wait() end end end)
if dY then dY:Disconnect() end
dY = workspace.DescendantAdded:Connect(LPH_NO_VIRTUALIZE(function(obj)
task.defer(strip, obj) end))
table.insert(_G._AdaptVisualStripConnections, dY)
table.insert(_G._AdaptVisualStripConnections, dT.DescendantAdded:Connect(LPH_NO_VIRTUALIZE(function(obj)
task.defer(strip, obj) end))) end
local function e0()
_G._AdaptVisualStripOn = false
_G._AdaptPotatoOn = false
for o, conn in ipairs(_G._AdaptVisualStripConnections or {}) do pcall(function()
conn:Disconnect() end) end
_G._AdaptVisualStripConnections = {}
dY = nil end
_G._AdaptStartVisualStrip = dZ
_G._AdaptStopVisualStrip = e0

-- ========== X-RAY SUITE (Mommy / Ambitious): Plot + Brainrot ==========
-- One master toggle drives Plot X-Ray + Brainrot X-Ray
local xraySuiteEnabled = false
_G.AmbitiousBrainrotXRayEnabled = false

_G._AmbitiousXRayFolders = {
    "Base", "PlotSign", "FriendPanel", "Cash", "Laser",
    "Decorations", "Skin", "Unlock", "Purchases"
}
_G._AmbitiousXRayOrigTrans = {}
_G._AmbitiousXRayConns = {}
_G._AmbitiousXRayLoopId = 0

local function setXRayTargetTransparency(instance, alphaPercent, loopId)
    if not instance then return end
    if loopId and loopId ~= _G._AmbitiousXRayLoopId then return end
    local function apply(obj)
        if not obj or not obj.Parent then return end
        if obj:IsA("BasePart") then
            if _G._AmbitiousXRayOrigTrans[obj] == nil then
                _G._AmbitiousXRayOrigTrans[obj] = obj.Transparency
            end
            local orig = _G._AmbitiousXRayOrigTrans[obj]
            if type(orig) == "number" and orig < 1 then
                local target = orig + (1 - orig) * alphaPercent
                if math.abs(obj.Transparency - target) > 0.01 then obj.Transparency = target end
            end
        elseif obj:IsA("TextLabel") or obj:IsA("TextButton") then
            if _G._AmbitiousXRayOrigTrans[obj] == nil then
                _G._AmbitiousXRayOrigTrans[obj] = { text = obj.TextTransparency, bg = obj.BackgroundTransparency }
            end
            local orig = _G._AmbitiousXRayOrigTrans[obj]
            if type(orig) == "table" then
                if orig.text and orig.text < 1 then
                    local t = orig.text + (1 - orig.text) * alphaPercent
                    if math.abs(obj.TextTransparency - t) > 0.01 then obj.TextTransparency = t end
                end
                if orig.bg and orig.bg < 1 then
                    local t = orig.bg + (1 - orig.bg) * alphaPercent
                    if math.abs(obj.BackgroundTransparency - t) > 0.01 then obj.BackgroundTransparency = t end
                end
            end
        elseif obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
            if _G._AmbitiousXRayOrigTrans[obj] == nil then
                _G._AmbitiousXRayOrigTrans[obj] = obj.BackgroundTransparency
            end
            local orig = _G._AmbitiousXRayOrigTrans[obj]
            if type(orig) == "number" and orig < 1 then
                local t = orig + (1 - orig) * alphaPercent
                if math.abs(obj.BackgroundTransparency - t) > 0.01 then obj.BackgroundTransparency = t end
            end
        elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
            if _G._AmbitiousXRayOrigTrans[obj] == nil then
                _G._AmbitiousXRayOrigTrans[obj] = { img = obj.ImageTransparency, bg = obj.BackgroundTransparency }
            end
            local orig = _G._AmbitiousXRayOrigTrans[obj]
            if type(orig) == "table" then
                if orig.img and orig.img < 1 then
                    local t = orig.img + (1 - orig.img) * alphaPercent
                    if math.abs(obj.ImageTransparency - t) > 0.01 then obj.ImageTransparency = t end
                end
            end
        elseif obj:IsA("MeshPart") or obj:IsA("UnionOperation") then
            if _G._AmbitiousXRayOrigTrans[obj] == nil then
                _G._AmbitiousXRayOrigTrans[obj] = obj.Transparency
            end
            local orig = _G._AmbitiousXRayOrigTrans[obj]
            if type(orig) == "number" and orig < 1 then
                local target = orig + (1 - orig) * alphaPercent
                if math.abs(obj.Transparency - target) > 0.01 then obj.Transparency = target end
            end
        end
    end
    apply(instance)
    for _, d in ipairs(instance:GetDescendants()) do
        if loopId and loopId ~= _G._AmbitiousXRayLoopId then return end
        apply(d)
    end
end

local function trackXRaySubtree(root, alphaPercent, loopId)
    if not root then return end
    if loopId ~= _G._AmbitiousXRayLoopId then return end
    setXRayTargetTransparency(root, alphaPercent, loopId)
    table.insert(_G._AmbitiousXRayConns, root.DescendantAdded:Connect(function(obj)
        if loopId ~= _G._AmbitiousXRayLoopId then return end
        setXRayTargetTransparency(obj, alphaPercent, loopId)
    end))
end

local function processPlotXRay(plot, alphaPercent, loopId)
    if not plot or loopId ~= _G._AmbitiousXRayLoopId then return end
    for _, fname in ipairs(_G._AmbitiousXRayFolders) do
        if loopId ~= _G._AmbitiousXRayLoopId then return end
        trackXRaySubtree(plot:FindFirstChild(fname), alphaPercent, loopId)
    end
    local animalPodiums = plot:FindFirstChild("AnimalPodiums")
    if animalPodiums then
        for _, child in ipairs(animalPodiums:GetChildren()) do
            if loopId ~= _G._AmbitiousXRayLoopId then return end
            trackXRaySubtree(child:FindFirstChild("Base"), alphaPercent, loopId)
            trackXRaySubtree(child:FindFirstChild("Decorations"), alphaPercent, loopId)
            trackXRaySubtree(child:FindFirstChild("Spawn"), alphaPercent, loopId)
        end
        table.insert(_G._AmbitiousXRayConns, animalPodiums.ChildAdded:Connect(function(podium)
            if loopId ~= _G._AmbitiousXRayLoopId then return end
            trackXRaySubtree(podium:FindFirstChild("Base"), alphaPercent, loopId)
            trackXRaySubtree(podium:FindFirstChild("Decorations"), alphaPercent, loopId)
        end))
    end
end

local function applyTransparencyToAllPlotsXRay(alphaPercent, loopId)
    local plotsFolder = workspace:FindFirstChild("Plots")
    if not plotsFolder then return end
    for _, plot in ipairs(plotsFolder:GetChildren()) do
        if loopId ~= _G._AmbitiousXRayLoopId then return end
        processPlotXRay(plot, alphaPercent, loopId)
    end
    table.insert(_G._AmbitiousXRayConns, plotsFolder.ChildAdded:Connect(function(plot)
        if loopId ~= _G._AmbitiousXRayLoopId then return end
        task.wait(0.2)
        processPlotXRay(plot, alphaPercent, loopId)
    end))
end

local function clearXRayConns()
    for _, c in ipairs(_G._AmbitiousXRayConns) do pcall(function() c:Disconnect() end) end
    _G._AmbitiousXRayConns = {}
end

local function restoreXRayTransparency()
    for obj, orig in pairs(_G._AmbitiousXRayOrigTrans) do
        pcall(function()
            if not obj or not obj.Parent then return end
            if type(orig) == "number" then
                if obj:IsA("BasePart") or obj:IsA("MeshPart") or obj:IsA("UnionOperation") then
                    obj.Transparency = orig
                elseif obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
                    obj.BackgroundTransparency = orig
                end
            elseif type(orig) == "table" then
                if orig.text and (obj:IsA("TextLabel") or obj:IsA("TextButton")) then
                    obj.TextTransparency = orig.text
                    if orig.bg then obj.BackgroundTransparency = orig.bg end
                elseif orig.img and (obj:IsA("ImageLabel") or obj:IsA("ImageButton")) then
                    obj.ImageTransparency = orig.img
                    if orig.bg then obj.BackgroundTransparency = orig.bg end
                end
            end
        end)
    end
    _G._AmbitiousXRayOrigTrans = {}
end

local function setPlotXRay(enabled)
    clearXRayConns()
    restoreXRayTransparency()
    if not enabled then return end
    _G._AmbitiousXRayLoopId = (_G._AmbitiousXRayLoopId or 0) + 1
    local currentLoopId = _G._AmbitiousXRayLoopId
    local alphaPercent = 0.85
    task.spawn(function()
        while currentLoopId == _G._AmbitiousXRayLoopId and not workspace:FindFirstChild("Plots") do
            task.wait(0.5)
        end
        if currentLoopId ~= _G._AmbitiousXRayLoopId then return end
        pcall(applyTransparencyToAllPlotsXRay, alphaPercent, currentLoopId)
    end)
end

-- Brainrot X-Ray
_G._AmbitiousBrainrotXRay = {
    orig = {},
    conns = {},
    names = {},
}
_G._AmbitiousBrainrotXRay.loadNames = function()
    local BRX = _G._AmbitiousBrainrotXRay
    BRX.names = {}
    local function addName(n)
        if type(n) == "string" and #n > 0 then BRX.names[n:lower()] = true end
    end
    pcall(function()
        local rs = game:GetService("ReplicatedStorage")
        local shared = rs:FindFirstChild("Shared")
        local animals = shared and shared:FindFirstChild("Animals")
        if animals and animals:IsA("ModuleScript") then
            local ok, data = pcall(require, animals)
            if ok and type(data) == "table" then
                for k, v in pairs(data) do
                    addName(tostring(k))
                    if type(v) == "table" and v.Name then addName(tostring(v.Name)) end
                end
            end
        end
    end)
    for _, n in ipairs({"brainrot", "animal", "pet", "steal", "carry"}) do addName(n) end
end

_G._AmbitiousBrainrotXRay.isHitbox = function(o)
    if not o then return false end
    local n = (o.Name or ""):lower()
    return n:find("hitbox", 1, true) or n:find("collision", 1, true) or n == "handle"
end

_G._AmbitiousBrainrotXRay.applyOne = function(o)
    local BRX = _G._AmbitiousBrainrotXRay
    if not o or not o.Parent then return end
    if o:IsA("BasePart") or o:IsA("MeshPart") then
        if BRX.orig[o] == nil then BRX.orig[o] = o.Transparency end
        if not BRX.isHitbox(o) then
            o.Transparency = math.max(o.Transparency, 0.75)
            o.CanCollide = false
        end
    end
end

_G._AmbitiousBrainrotXRay.applyModel = function(m)
    if not m then return end
    for _, o in ipairs(m:GetDescendants()) do
        _G._AmbitiousBrainrotXRay.applyOne(o)
    end
    _G._AmbitiousBrainrotXRay.applyOne(m)
end

_G._AmbitiousBrainrotXRay.isAnimal = function(m)
    if not m or not m:IsA("Model") then return false end
    local BRX = _G._AmbitiousBrainrotXRay
    local n = (m.Name or ""):lower()
    if BRX.names[n] then return true end
    if n:find("brainrot", 1, true) or n:find("animal", 1, true) then return true end
    if m:GetAttribute("Brainrot") or m:GetAttribute("IsAnimal") then return true end
    return false
end

_G._AmbitiousBrainrotXRay.restoreAll = function()
    local BRX = _G._AmbitiousBrainrotXRay
    for o, t in pairs(BRX.orig) do
        pcall(function()
            if o and o.Parent and (o:IsA("BasePart") or o:IsA("MeshPart")) then
                o.Transparency = t
            end
        end)
    end
    BRX.orig = {}
    for _, c in ipairs(BRX.conns) do pcall(function() c:Disconnect() end) end
    BRX.conns = {}
end

function _G.AmbitiousSetBrainrotXRay(on)
    on = on == true
    _G.AmbitiousBrainrotXRayEnabled = on
    local BRX = _G._AmbitiousBrainrotXRay
    BRX.restoreAll()
    if not on then return end
    BRX.loadNames()
    local function scan(root)
        if not root then return end
        for _, m in ipairs(root:GetDescendants()) do
            if BRX.isAnimal(m) then BRX.applyModel(m) end
        end
        table.insert(BRX.conns, root.DescendantAdded:Connect(function(obj)
            if not _G.AmbitiousBrainrotXRayEnabled then return end
            if BRX.isAnimal(obj) then
                task.defer(function() BRX.applyModel(obj) end)
            elseif obj:IsA("BasePart") then
                local anc = obj
                while anc and anc ~= workspace do
                    if BRX.isAnimal(anc) then BRX.applyOne(obj) break end
                    anc = anc.Parent
                end
            end
        end))
    end
    scan(workspace:FindFirstChild("Plots"))
    scan(workspace)
end

function setXRaySuite(on)
    xraySuiteEnabled = on == true
    _G._CandyXRaySuiteEnabled = xraySuiteEnabled
    setPlotXRay(xraySuiteEnabled)
    if _G.AmbitiousSetBrainrotXRay then _G.AmbitiousSetBrainrotXRay(xraySuiteEnabled) end
end
_G.setXRaySuite = setXRaySuite
_G._CandySetXRaySuite = setXRaySuite

local e1 = {}
NUL = function()
for o, e3 in ipairs(e1) do pcall(function()
e3:Destroy() end) end
e1 = {}
for o, dv in ipairs(dT:GetChildren()) do if dv:GetAttribute("_AdaptSky") then pcall(function()
dv:Destroy() end) end end
local d_ = workspace:FindFirstChildOfClass("Terrain")
if d_ then for o, dv in ipairs(d_:GetChildren()) do if dv:GetAttribute("_AdaptSky") then pcall(function()
dv:Destroy() end) end end end end
_G._AdaptSkyOrder = { "Off", "Violet", "Blood Red", "Hot Pink", "Blush", "Cotton Candy", "Magenta", "Sunset Pink", "Neon Cyan", "Electric Blue", "Matrix Green", "Toxic Lime", "Deep Purple",
"Void Black", "Aurora Pink", "Ice Blue", "Frost White", "Deep Navy", "Abyss Blue", "Storm Grey", "Eclipse Orange", "Sunrise Orange", "Sunset Orange", "Gold", "Rose Gold", "Lavender",
"Amethyst Purple", "Emerald Green", "Mint Green", "Pearl White", "Crimson", "Lava Orange", "Ember Orange", "Hell Red", }
_G._AdaptSkyPresets = _G._AdaptSkyPresets
or (function()
return { ["Off"] = { kind = "off" }, ["Crimson"] = { clock = 20.5, brightness = 2.1, ambient = { 160, 50, 60 }, outAmb = { 180, 60, 70 }, sky = { stars = 2500, moon = 16, sun = 0, moonTex = true },
atm = { dens = 0.55, color = { 232, 52, 68 }, decay = { 130, 20, 35 }, glare = 1.6, haze = 2.2 }, clouds = { cover = 0.45, dens = 0.6, color = { 150, 40, 55 } }, }, ["Neon Cyan"] = { clock = 21.5,
brightness = 2.3, ambient = { 110, 90, 170 }, outAmb = { 120, 100, 180 }, sky = { stars = 3000, moon = 14 },
atm = { dens = 0.5, color = { 90, 240, 255 }, decay = { 255, 40, 180 }, glare = 2.4, haze = 2.6 }, clouds = { cover = 0.35, dens = 0.55, color = { 130, 110, 220 } }, }, ["Amethyst Purple"] = {
clock = 19, brightness = 2.4, ambient = { 150, 110, 200 }, outAmb = { 160, 120, 210 }, sky = { stars = 1800, moon = 18, sun = 0 },
atm = { dens = 0.45, color = { 170, 110, 255 }, decay = { 90, 50, 170 }, glare = 1.5, haze = 1.9 }, clouds = { cover = 0.5, dens = 0.5, color = { 190, 150, 255 } }, }, ["Gold"] = { clock = 17.6,
brightness = 3, ambient = { 230, 180, 110 }, outAmb = { 240, 190, 120 }, sky = { sun = 24, stars = 0, moon = 0 },
atm = { dens = 0.42, color = { 255, 200, 90 }, decay = { 255, 150, 60 }, glare = 2.6, haze = 2 }, clouds = { cover = 0.45, dens = 0.45, color = { 255, 225, 170 } }, }, ["Ice Blue"] = { clock = 23.5,
brightness = 1.9, ambient = { 140, 170, 210 }, outAmb = { 150, 180, 220 }, sky = { stars = 5500, moon = 26, sun = 0, moonTex = true },
atm = { dens = 0.4, color = { 150, 200, 255 }, decay = { 70, 110, 180 }, glare = 0.8, haze = 1.4 }, }, ["Rose Gold"] = { clock = 7, brightness = 2.9, ambient = { 230, 170, 150 },
outAmb = { 240, 180, 160 }, sky = { sun = 18, stars = 0, moon = 0 }, atm = { dens = 0.38, color = { 255, 170, 150 }, decay = { 230, 130, 110 }, glare = 2, haze = 1.8 },
clouds = { cover = 0.5, dens = 0.4, color = { 255, 215, 200 } }, }, ["Abyss Blue"] = { clock = 0.5, brightness = 1.1, ambient = { 40, 50, 70 }, outAmb = { 50, 60, 80 },
sky = { stars = 9000, moon = 10, sun = 0 }, atm = { dens = 0.7, color = { 10, 25, 50 }, decay = { 0, 10, 30 }, glare = 0.2, haze = 2.8 }, }, ["Matrix Green"] = { clock = 22, brightness = 1.8,
ambient = { 70, 150, 80 }, outAmb = { 80, 160, 90 }, sky = { stars = 4000, moon = 12, sun = 0 }, atm = { dens = 0.55, color = { 30, 220, 70 }, decay = { 10, 110, 30 }, glare = 1.2, haze = 2.4 },
clouds = { cover = 0.55, dens = 0.7, color = { 40, 110, 55 } }, }, ["Cotton Candy"] = { clock = 12.5, brightness = 3.4, ambient = { 220, 170, 210 }, outAmb = { 230, 180, 220 },
sky = { sun = 12, stars = 0 }, atm = { dens = 0.35, color = { 255, 170, 230 }, decay = { 170, 200, 255 }, glare = 1.8, haze = 1.7 }, clouds = { cover = 0.65, dens = 0.45, color = { 255, 235, 250 } },
}, ["Sunset Pink"] = { clock = 18.2, brightness = 2.5, ambient = { 210, 110, 150 }, outAmb = { 220, 120, 160 }, sky = { sun = 30, stars = 800, moon = 0 },
atm = { dens = 0.5, color = { 255, 90, 140 }, decay = { 120, 40, 200 }, glare = 3, haze = 2.6 }, clouds = { cover = 0.3, dens = 0.5, color = { 255, 150, 190 } }, }, ["Violet"] = { clock = 22,
brightness = 2, ambient = { 110, 100, 130 }, outAmb = { 120, 110, 140 }, sky = { stars = 4000, moon = 18, sun = 0, moonTex = true },
atm = { dens = 0.45, color = { 120, 60, 180 }, decay = { 60, 20, 100 }, glare = 0.5, haze = 1.2 }, }, ["Aurora Pink"] = { clock = 14, brightness = 3, ambient = { 150, 120, 150 },
outAmb = { 160, 130, 160 }, atm = { dens = 0.55, color = { 255, 80, 200 }, decay = { 255, 20, 150 }, glare = 2.5, haze = 3 }, clouds = { cover = 0.7, dens = 0.7, color = { 255, 240, 250 } }, },
["Sunset Orange"] = { clock = 17.2, brightness = 2.5, ambient = { 170, 120, 100 }, outAmb = { 180, 130, 110 }, sky = { stars = 0, sun = 25, moon = 0 },
atm = { dens = 0.5, color = { 255, 130, 60 }, decay = { 255, 80, 30 }, glare = 2, haze = 2.5 }, clouds = { cover = 0.55, dens = 0.55, color = { 255, 200, 140 } }, }, ["Deep Purple"] = { clock = 0,
brightness = 1.5, ambient = { 70, 60, 100 }, outAmb = { 80, 70, 110 }, sky = { stars = 10000, moon = 30, sun = 0 },
atm = { dens = 0.15, color = { 40, 20, 80 }, decay = { 20, 10, 50 }, glare = 0.3, haze = 0.5 }, }, ["Electric Blue"] = { clock = 21, brightness = 2.2, ambient = { 90, 130, 170 },
outAmb = { 100, 140, 180 }, sky = { stars = 2000, moon = 12 }, atm = { dens = 0.4, color = { 0, 200, 255 }, decay = { 150, 0, 255 }, glare = 2, haze = 2 },
clouds = { cover = 0.4, dens = 0.6, color = { 100, 200, 255 } }, }, ["Blush"] = { clock = 11, brightness = 3.5, ambient = { 170, 150, 160 }, outAmb = { 180, 160, 170 }, sky = { sun = 8 },
atm = { dens = 0.3, color = { 255, 200, 220 }, decay = { 255, 170, 200 }, glare = 1, haze = 1.5 }, clouds = { cover = 0.6, dens = 0.4, color = { 255, 250, 252 } }, }, ["Hot Pink"] = { clock = 23,
brightness = 2.2, ambient = { 120, 60, 110 }, outAmb = { 140, 70, 120 }, sky = { stars = 5000, moon = 22, sun = 0, moonTex = true },
atm = { dens = 0.5, color = { 255, 80, 180 }, decay = { 140, 30, 100 }, glare = 0.7, haze = 1.4 }, clouds = { cover = 0.3, dens = 0.5, color = { 180, 90, 150 } }, }, ["Blood Red"] = { clock = 22.5,
brightness = 1.6, ambient = { 130, 40, 40 }, outAmb = { 150, 50, 50 }, sky = { stars = 1500, moon = 28, sun = 0, moonTex = true },
atm = { dens = 0.6, color = { 220, 30, 30 }, decay = { 120, 10, 10 }, glare = 1.4, haze = 2 }, clouds = { cover = 0.5, dens = 0.7, color = { 120, 30, 30 } }, }, ["Emerald Green"] = { clock = 6.5,
brightness = 2.8, ambient = { 130, 170, 140 }, outAmb = { 140, 180, 150 }, sky = { sun = 18, moon = 0, stars = 0 },
atm = { dens = 0.4, color = { 80, 200, 140 }, decay = { 40, 150, 90 }, glare = 1.8, haze = 2.2 }, clouds = { cover = 0.5, dens = 0.5, color = { 200, 255, 220 } }, }, ["Lava Orange"] = { clock = 19,
brightness = 2, ambient = { 180, 80, 40 }, outAmb = { 200, 90, 50 }, sky = { stars = 200, sun = 12, moon = 0 },
atm = { dens = 0.75, color = { 255, 60, 0 }, decay = { 180, 20, 0 }, glare = 3, haze = 3.5 }, clouds = { cover = 0.8, dens = 0.9, color = { 120, 40, 20 } }, }, ["Frost White"] = { clock = 9,
brightness = 3.2, ambient = { 200, 220, 235 }, outAmb = { 210, 230, 245 }, sky = { sun = 10, stars = 0, moon = 0 },
atm = { dens = 0.3, color = { 180, 220, 255 }, decay = { 140, 200, 240 }, glare = 1.5, haze = 1.8 }, clouds = { cover = 0.7, dens = 0.6, color = { 250, 253, 255 } }, }, ["Deep Navy"] = { clock = 1.5,
brightness = 1.7, ambient = { 60, 90, 130 }, outAmb = { 70, 100, 140 }, sky = { stars = 6000, moon = 24, sun = 0, moonTex = true },
atm = { dens = 0.5, color = { 20, 60, 140 }, decay = { 10, 30, 90 }, glare = 0.6, haze = 1.5 }, }, ["Magenta"] = { clock = 19.5, brightness = 2.4, ambient = { 180, 120, 200 },
outAmb = { 190, 130, 210 }, sky = { stars = 1000, moon = 14 }, atm = { dens = 0.45, color = { 255, 100, 220 }, decay = { 120, 60, 255 }, glare = 2.2, haze = 2.4 },
clouds = { cover = 0.5, dens = 0.55, color = { 200, 150, 255 } }, }, ["Toxic Lime"] = { clock = 13, brightness = 2.5, ambient = { 140, 180, 80 }, outAmb = { 150, 190, 90 },
atm = { dens = 0.55, color = { 100, 220, 40 }, decay = { 60, 150, 20 }, glare = 1.8, haze = 2.6 }, clouds = { cover = 0.65, dens = 0.7, color = { 180, 255, 120 } }, }, ["Eclipse Orange"] = {
clock = 12, brightness = 0.9, ambient = { 50, 40, 60 }, outAmb = { 60, 50, 70 }, sky = { stars = 3500, sun = 22, moon = 0 },
atm = { dens = 0.5, color = { 255, 140, 40 }, decay = { 30, 20, 40 }, glare = 2.8, haze = 1.8 }, }, ["Hell Red"] = { clock = 18, brightness = 1.8, ambient = { 200, 60, 30 }, outAmb = { 220, 70, 40 },
sky = { stars = 100, sun = 30, moon = 0 }, atm = { dens = 0.85, color = { 255, 30, 0 }, decay = { 120, 0, 0 }, glare = 3.5, haze = 4 }, clouds = { cover = 0.95, dens = 0.95, color = { 80, 20, 10 } },
}, ["Pearl White"] = { clock = 12, brightness = 4, ambient = { 240, 235, 210 }, outAmb = { 250, 245, 220 }, sky = { sun = 16, moon = 0, stars = 0 },
atm = { dens = 0.25, color = { 255, 250, 220 }, decay = { 255, 240, 200 }, glare = 3, haze = 1.5 }, clouds = { cover = 0.85, dens = 0.5, color = { 255, 255, 255 } }, }, ["Storm Grey"] = { clock = 15,
brightness = 1.4, ambient = { 90, 90, 110 }, outAmb = { 100, 100, 120 }, sky = { stars = 0, sun = 6, moon = 0 },
atm = { dens = 0.65, color = { 80, 90, 120 }, decay = { 40, 50, 80 }, glare = 0.5, haze = 3 }, clouds = { cover = 0.95, dens = 0.95, color = { 60, 65, 80 } }, }, ["Sunrise Orange"] = { clock = 6.2,
brightness = 2.8, ambient = { 220, 180, 130 }, outAmb = { 230, 190, 140 }, sky = { sun = 22, stars = 0, moon = 0 },
atm = { dens = 0.45, color = { 255, 180, 100 }, decay = { 255, 140, 80 }, glare = 2.4, haze = 2.2 }, clouds = { cover = 0.4, dens = 0.4, color = { 255, 220, 180 } }, }, ["Void Black"] = { clock = 0,
brightness = 1, ambient = { 30, 25, 50 }, outAmb = { 40, 35, 60 }, sky = { stars = 15000, moon = 0, sun = 0 },
atm = { dens = 0.08, color = { 15, 5, 40 }, decay = { 5, 0, 20 }, glare = 0.2, haze = 0.3 }, }, ["Lavender"] = { clock = 18.5, brightness = 2.6, ambient = { 180, 160, 220 },
outAmb = { 190, 170, 230 }, sky = { stars = 800, moon = 16, sun = 0 }, atm = { dens = 0.4, color = { 200, 160, 255 }, decay = { 160, 120, 220 }, glare = 1.4, haze = 1.8 },
clouds = { cover = 0.55, dens = 0.5, color = { 220, 200, 255 } }, }, ["Ember Orange"] = { clock = 17.5, brightness = 2.2, ambient = { 220, 100, 40 }, outAmb = { 235, 110, 50 },
sky = { sun = 26, moon = 0, stars = 0 }, atm = { dens = 0.6, color = { 255, 90, 20 }, decay = { 200, 40, 0 }, glare = 3, haze = 3.2 }, clouds = { cover = 0.7, dens = 0.7, color = { 200, 80, 40 } }, },
["Mint Green"] = { clock = 10, brightness = 3.2, ambient = { 180, 230, 210 }, outAmb = { 190, 240, 220 }, sky = { sun = 10 },
atm = { dens = 0.32, color = { 150, 255, 210 }, decay = { 100, 220, 180 }, glare = 1.6, haze = 1.6 }, clouds = { cover = 0.55, dens = 0.45, color = { 240, 255, 250 } }, }, } end)()
_G._AdaptSkyMode = _G._AdaptSkyMode or "Off"
_G._AdaptClearSky = _G._AdaptClearSky
or function()
for o, a6 in ipairs(game:GetService("Lighting"):GetChildren()) do if a6:GetAttribute("_AdaptSky") then pcall(function()
a6:Destroy() end) end end
local d_ = workspace:FindFirstChildOfClass("Terrain")
if d_ then for o, a6 in ipairs(d_:GetChildren()) do if a6:GetAttribute("_AdaptSky") then pcall(function()
a6:Destroy() end) end end end end
_G._AdaptStartSky = _G._AdaptStartSky
or function(e4)
_G._AdaptClearSky()
local e5 = game:GetService("Lighting")
e4 = e4 or _G._AdaptSkyMode or "Off"
local e6 = _G._AdaptSkyPresets[e4]
local e7 = function(a4)
return Color3.fromRGB(a4[1], a4[2], a4[3]) end
if not e6 or e6.kind == "off" then pcall(function()
e5.FogEnd = 100000
e5.FogStart = 0
e5.FogColor = Color3.fromRGB(192, 192, 192)
e5.Brightness = 2
e5.ClockTime = 14
e5.GlobalShadows = true
e5.Ambient = Color3.fromRGB(0, 0, 0)
e5.OutdoorAmbient = Color3.fromRGB(127, 127, 127) end)
_G._AdaptSkyMode = "Off"
return end
e5.FogEnd = 100000
e5.FogStart = 0
e5.FogColor = Color3.fromRGB(200, 200, 200)
e5.ColorShift_Top = Color3.fromRGB(0, 0, 0)
e5.ColorShift_Bottom = Color3.fromRGB(0, 0, 0)
e5.GlobalShadows = true
e5.ClockTime = e6.clock or 14
e5.Brightness = e6.brightness or 2
if e6.outAmb then e5.OutdoorAmbient = e7(e6.outAmb) end
if e6.ambient then e5.Ambient = e7(e6.ambient) end
if e6.sky then local e8 = Instance.new("Sky")
e8:SetAttribute("_AdaptSky", true)
if e6.sky.stars then e8.StarCount = e6.sky.stars end
if e6.sky.moon then e8.MoonAngularSize = e6.sky.moon end
if e6.sky.sun then e8.SunAngularSize = e6.sky.sun end
if e6.sky.moonTex then e8.MoonTextureId = "rbxasset://sky/moon.jpg" end
e8.Parent = e5 end
if e6.atm then local e9 = Instance.new("Atmosphere")
e9:SetAttribute("_AdaptSky", true)
e9.Density = e6.atm.dens or 0.3
e9.Color = e7(e6.atm.color)
e9.Decay = e7(e6.atm.decay)
e9.Glare = e6.atm.glare or 1
e9.Haze = e6.atm.haze or 1
e9.Parent = e5 end
local d_ = workspace:FindFirstChildOfClass("Terrain")
if e6.clouds and d_ then local ea = Instance.new("Clouds")
ea:SetAttribute("_AdaptSky", true)
ea.Cover = e6.clouds.cover or 0.5
ea.Density = e6.clouds.dens or 0.5
ea.Color = e7(e6.clouds.color)
ea.Parent = d_ end
_G._AdaptSkyMode = e4 end
_G._AdaptStopSky = _G._AdaptStopSky
or function()
_G._AdaptClearSky()
pcall(function()
local e5 = game:GetService("Lighting")
e5.ClockTime = 14
e5.Brightness = 2
e5.Ambient = Color3.fromRGB(0, 0, 0)
e5.OutdoorAmbient = Color3.fromRGB(127, 127, 127) end)
_G._AdaptSkyMode = "Off" end
_G._RaVeDarkMode = _G._RaVeDarkMode or { enabled = false, saved = nil }
if type(_G._RaVeDarkLevel) ~= "number" then _G._RaVeDarkLevel = 2 end
_G._RaVeSetDarkLevel = function(dq)
_G._RaVeDarkLevel = math.clamp(tonumber(dq) or 2, 0.5, 6)
if _G._RaVeDarkMode and _G._RaVeDarkMode.enabled then pcall(function()
game:GetService("Lighting").ExposureCompensation = -_G._RaVeDarkLevel end) end end
_G._RaVeSetDarkMode = function(dm)
local e5 = game:GetService("Lighting")
local cF = _G._RaVeDarkMode
if dm == true then if not cF.saved then cF.saved = { brightness = e5.Brightness, clock = e5.ClockTime, outdoor = e5.OutdoorAmbient, exposure = e5.ExposureCompensation, } end
cF.enabled = true
pcall(function()
local e8 = e5:FindFirstChild("RaVeDarkModeSky")
if not e8 or not e8:IsA("Sky") then if e8 then e8:Destroy() end
e8 = Instance.new("Sky")
e8.Name = "RaVeDarkModeSky" end
e8.SkyboxBk = "rbxassetid://159454299"
e8.SkyboxDn = "rbxassetid://159454296"
e8.SkyboxFt = "rbxassetid://159454293"
e8.SkyboxLf = "rbxassetid://159454286"
e8.SkyboxRt = "rbxassetid://159454289"
e8.SkyboxUp = "rbxassetid://159454291"
e8.Parent = e5
e5.Brightness = 0
e5.ClockTime = 0
e5.ExposureCompensation = -(_G._RaVeDarkLevel or 2)
e5.OutdoorAmbient = Color3.fromRGB(0, 0, 0) end)
return end
cF.enabled = false
pcall(function()
local e8 = e5:FindFirstChild("RaVeDarkModeSky")
if e8 then e8:Destroy() end
local dL = cF.saved
if dL then e5.Brightness = dL.brightness
e5.ClockTime = dL.clock
e5.ExposureCompensation = dL.exposure
e5.OutdoorAmbient = dL.outdoor end end)
cF.saved = nil
if _G._AdaptSkyMode and _G._AdaptSkyMode ~= "Off" then pcall(_G._AdaptStartSky, _G._AdaptSkyMode) end end
NUL = function(ec)
_G._AdaptStartSky(ec) end
NUL = function()
_G._AdaptStopSky() end
local ee, ef
local function eg()
a2.stretch = true
local eh = workspace.CurrentCamera
if not eh then return end
if ee then ee:Disconnect()
ee = nil end
if ef then ef:Disconnect()
ef = nil end
ee = d.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
if not a2.stretch then if ee then ee:Disconnect()
ee = nil end
return end
local dv = workspace.CurrentCamera
if not dv then return end
local eVal = tonumber(a2.stretchValue) or 0.7
pcall(function()
dv.CFrame = dv.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, eVal, 0, 0, 0, 1) end) end)) end
local function ei()
a2.stretch = false
if ee then ee:Disconnect()
ee = nil end
if ef then ef:Disconnect()
ef = nil end end
local ej
local function ek()
if ej then ej:Disconnect() end
ej = d.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
if not a2.fov then return end
local dv = workspace.CurrentCamera
if dv and dv.FieldOfView ~= a2.fovVal then pcall(function()
dv.FieldOfView = a2.fovVal end) end end)) end
local function el()
if ej then ej:Disconnect()
ej = nil end
pcall(function()
workspace.CurrentCamera.FieldOfView = 70 end) end
_G.CandyShinyGraphics = _G.CandyShinyGraphics
or { shinyEnabled = false, runtimeOn = false, shinyConns = {}, shinyOriginals = {} }
local eM = _G.CandyShinyGraphics
for o, dQ in ipairs(eM.shinyConns or {}) do pcall(function()
dQ:Disconnect() end) end
eM.shinyConns = {}
eM.shinyOriginals = eM.shinyOriginals or {}
eM.runtimeOn = false
eM.shinyEnabled = false
local function eN(dq)
pcall(function()
if dq:IsA("BasePart") then eM.shinyOriginals[dq] = eM.shinyOriginals[dq]
or { Material = dq.Material, Reflectance = dq.Reflectance, CastShadow = dq.CastShadow }
dq.Material = Enum.Material.SmoothPlastic
dq.Reflectance = 0.75
dq.CastShadow = false end end) end
local function eO(ex, cS)
local eI = dT:FindFirstChild(cS)
if eI and not eI:IsA(ex) then pcall(function()
eI:Destroy() end)
eI = nil end
if not eI then eI = Instance.new(ex)
eI.Name = cS
eI.Parent = dT end
return eI end
local function eP()
local eQ = eO("BloomEffect", "CandyShinyBloom")
eQ.Intensity = 1.6
eQ.Size = 52
eQ.Threshold = 0.75
eQ.Enabled = true
local eR = eO("SunRaysEffect", "CandyShinySunRays")
eR.Intensity = 0.55
eR.Spread = 1
eR.Enabled = true
local eS = eO("ColorCorrectionEffect", "CandyShinyColorCorrection")
eS.Saturation = 0.9
eS.Contrast = 0.22
eS.Brightness = 0.07
eS.Enabled = true end
local function eT()
a2.shiny = true
eM.shinyEnabled = true
if eM.runtimeOn then pcall(eP)
return end
eM.runtimeOn = true
for o, dq in ipairs(workspace:GetDescendants()) do eN(dq) end
for o, dQ in ipairs(eM.shinyConns) do pcall(function()
dQ:Disconnect() end) end
eM.shinyConns = {}
table.insert( eM.shinyConns, workspace.DescendantAdded:Connect(LPH_NO_VIRTUALIZE(function(dq)
if eM.shinyEnabled then eN(dq) end end)) )
pcall(eP) end
local function eU()
a2.shiny = false
eM.shinyEnabled = false
eM.runtimeOn = false
for o, dQ in ipairs(eM.shinyConns) do pcall(function()
dQ:Disconnect() end) end
eM.shinyConns = {}
for dq, dL in pairs(eM.shinyOriginals) do pcall(function()
dq.Material = dL.Material
dq.Reflectance = dL.Reflectance
dq.CastShadow = dL.CastShadow end) end
eM.shinyOriginals = {}
for o, cS in ipairs({ "CandyShinyBloom", "CandyShinySunRays", "CandyShinyColorCorrection" }) do local eI = dT:FindFirstChild(cS)
if eI then pcall(function()
eI.Enabled = false end) end end end
local eV = false
local eW
local eX = {}
local function eY()
eV = true
a2.noCam = true
if eW then eW:Disconnect() end
eW = d.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
if not eV then return end
local eh = workspace.CurrentCamera
local bz = g.Character
if not eh or not bz then return end
local bA = bz:FindFirstChild("HumanoidRootPart")
if not bA then return end
local eZ = eh.CFrame.Position
local e_ = bA.Position + Vector3.new(0, 1.5, 0)
local f0 = e_ - eZ
if f0.Magnitude < 0.3 then return end
local f1 = RaycastParams.new()
f1.FilterType = Enum.RaycastFilterType.Exclude
f1.FilterDescendantsInstances = { bz }
f1.IgnoreWater = true
local f2 = {}
local f3 = eZ
local f4 = f0
for o = 1, 12 do if f4.Magnitude < 0.2 then break end
local f5 = workspace:Raycast(f3, f4, f1)
if not f5 then break end
local bT = f5.Instance
if bT and bT:IsA("BasePart") and not bT:IsDescendantOf(bz) then f2[bT] = true
if eX[bT] == nil then eX[bT] = bT.LocalTransparencyModifier end
bT.LocalTransparencyModifier = 1 end
f3 = f5.Position + f4.Unit * 0.02
f4 = e_ - f3 end
for bT, dL in pairs(eX) do if not f2[bT] then pcall(function()
if bT and bT.Parent then bT.LocalTransparencyModifier = dL end end)
eX[bT] = nil end end end)) end
local function f6()
eV = false
a2.noCam = false
if eW then eW:Disconnect()
eW = nil end
for bT, dL in pairs(eX) do pcall(function()
if bT and bT.Parent then bT.LocalTransparencyModifier = dL end end) end
eX = {} end
_G._RaVeKorbloxMode = _G._RaVeKorbloxMode or "Off"
_G._RaVeKorbloxAssets = { ["Left Leg"] = { id = "rbxassetid://139607673", targetBodyPart = "LeftUpperLeg", partsToHide = { "LeftUpperLeg", "LeftLowerLeg", "LeftFoot" }, scale = Vector3.new(1, 1, 1),
audio = "rbxassetid://87998522263554", offset = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0), }, ["Right Leg"] = { id = "rbxassetid://139607718", targetBodyPart = "RightUpperLeg",
partsToHide = { "RightUpperLeg", "RightLowerLeg", "RightFoot" }, scale = Vector3.new(1, 1, 1), audio = "rbxassetid://135315310485417", offset = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0), }, }
_G._RaVeClearKorblox = function()
local f7 = g.Character
if not f7 then return end
for o, cS in ipairs({ "Korblox_LeftLeg", "Korblox_RightLeg", "RaVeKorblox_Left", "RaVeKorblox_Right" }) do local f8 = f7:FindFirstChild(cS)
if f8 then pcall(function()
f8:Destroy() end) end end
for o, cS in ipairs({ "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot" }) do local f9 = f7:FindFirstChild(cS)
if f9 and f9:IsA("BasePart") then f9.Transparency = 0
f9.LocalTransparencyModifier = 0 end end end
_G._RaVeAttachKorblox = function(fa)
local fb = _G._RaVeKorbloxAssets[fa]
local f7 = g.Character
if not fb or not f7 then return false, "No character" end
local fc = f7:FindFirstChild(fb.targetBodyPart)
if not fc then return false, "Target part missing" end
local fd = f7:FindFirstChild("Korblox_" .. fa:gsub("%s+", ""))
if fd then fd:Destroy() end
for o, fe in ipairs(fb.partsToHide) do local f9 = f7:FindFirstChild(fe)
if f9 and f9:IsA("BasePart") then f9.Transparency = 1 end end
local ff, fg = pcall(function()
return game:GetObjects(fb.id) end)
if not ff or not fg or #fg == 0 then return false, "Asset fetch failed" end
local fh = fg[1]
fh.Name = "Korblox_" .. fa:gsub("%s+", "")
local fi = fh:IsA("BasePart") and fh or fh:FindFirstChildWhichIsA("BasePart", true)
if not fi then pcall(function()
fh:Destroy() end)
return false, "No MeshPart in asset" end
fi.Size = fi.Size * fb.scale
fi.CanCollide = false
fi.CanTouch = false
fi.CanQuery = false
fi.Massless = true
fi.CFrame = fc.CFrame * fb.offset
local fj = Instance.new("WeldConstraint")
fj.Part0 = fc
fj.Part1 = fi
fj.Parent = fi
fh.Parent = f7
if fb.audio then local fk = Instance.new("Sound")
fk.SoundId = fb.audio
fk.Volume = 0.5
fk.Parent = fi
fk:Play()
game:GetService("Debris"):AddItem(fk, 3) end
return true, nil end
_G._RaVeApplyKorblox = function(e4)
e4 = (e4 == "Left" or e4 == "Right" or e4 == "Both") and e4 or "Off"
_G._RaVeClearKorblox()
_G._RaVeKorbloxMode = e4
if e4 == "Left" or e4 == "Both" then local fl, az, fm = pcall(_G._RaVeAttachKorblox, "Left Leg") end
if e4 == "Right" or e4 == "Both" then local fl, az, fm = pcall(_G._RaVeAttachKorblox, "Right Leg") end end
g.CharacterAdded:Connect(function()
task.wait(0.6)
if _G._RaVeKorbloxMode ~= "Off" then pcall(_G._RaVeApplyKorblox, _G._RaVeKorbloxMode) end end)
_G._RaVeHornMode = _G._RaVeHornMode or "Off"
_G._RaVeHornOrder = { "Off", "8-Bit Royal Crown", "Purple Sparkle", "Pink Sparkle", "Red Sparkle", "Midnight Sparkle", "Green Sparkle", "Black Sparkle", "Fiery", "Bluesteel", "Frozen", "Poisoned", "Stormbreak" }
_G._RaVeHornAssets =
{ ["8-Bit Royal Crown"] = 10159600649, ["Purple Sparkle"] = 63043890, ["Pink Sparkle"] = 334663683, ["Red Sparkle"] = 72082328, ["Midnight Sparkle"] = 119916949, ["Green Sparkle"] = 100929604, ["Black Sparkle"] = 259423244, Fiery = 215718515, Bluesteel = 233705354, Frozen = 74891470, Poisoned = 1744060292, Stormbreak = 76479271580913 }
_G._RaVeHornApplyToken = _G._RaVeHornApplyToken or 0
_G._RaVeClearHorns = function(f7)
local bz = f7 or g.Character
if not bz then return end
for o, c7 in ipairs(bz:GetChildren()) do if c7.Name:sub(1, 9) == "CandyHorns_"
or c7.Name:sub(1, 10) == "RaVeHorns_"
or c7:GetAttribute("RaVeHornSet") == true then pcall(function()
c7:Destroy() end) end end end
_G._RaVeAttachHorns = function(e4, f7, fn)
local fo = _G._RaVeHornAssets[e4]
local bz = f7 or g.Character
if not fo or not bz or bz ~= g.Character then return false end
if type(game.GetObjects) ~= "function" then return false end
local az, fg = pcall(function()
return game:GetObjects("rbxassetid://" .. tostring(fo)) end)
if not az or type(fg) ~= "table" or #fg == 0 then return false end
local fp = fg[1]
local fq = Instance.new("Model")
fq.Name = "CandyHorns_" .. e4
fq:SetAttribute("RaVeHornSet", true)
if fp:IsA("BasePart") then fp.Parent = fq else for o, c7 in ipairs(fp:GetChildren()) do c7.Parent = fq end
pcall(function()
fp:Destroy() end) end
local fr = fq:FindFirstChild("Handle") or fq:FindFirstChildWhichIsA("BasePart", true)
if not fr then fq:Destroy()
return false end
for o, bT in ipairs(fq:GetDescendants()) do if bT:IsA("BasePart") then bT.CanCollide = false
bT.CanTouch = false
bT.CanQuery = false
bT.Massless = true
bT.Anchored = false end end
local fs = fr:FindFirstChildWhichIsA("Attachment")
local fc, ft
if fs then for o, bT in ipairs(bz:GetChildren()) do if bT:IsA("BasePart") then local fu = bT:FindFirstChild(fs.Name)
if fu and fu:IsA("Attachment") then fc, ft = bT, fu
break end end end end
if not fc then fc = bz:FindFirstChild("Head")
ft = fc and fc:FindFirstChild("HatAttachment") end
if not fc then fq:Destroy()
return false end
if fs and ft then fr.CFrame = fc.CFrame * ft.CFrame * fs.CFrame:Inverse() else fr.CFrame = fc.CFrame * CFrame.new(0, 0.55, 0) end
for o, bT in ipairs(fq:GetDescendants()) do if bT:IsA("BasePart") and bT ~= fr then local fj = Instance.new("WeldConstraint")
fj.Part0 = fr
fj.Part1 = bT
fj.Parent = bT end end
local fv = Instance.new("WeldConstraint")
fv.Part0 = fc
fv.Part1 = fr
fv.Parent = fr
if fn ~= _G._RaVeHornApplyToken or e4 ~= _G._RaVeHornMode or bz ~= g.Character then fq:Destroy()
return false end
fq.Parent = bz
return true end
_G._RaVeApplyHorns = function(e4, f7)
e4 = _G._RaVeHornAssets[e4] and e4 or "Off"
_G._RaVeHornApplyToken = (_G._RaVeHornApplyToken or 0) + 1
local fn = _G._RaVeHornApplyToken
_G._RaVeHornMode = e4
_G._RaVeClearHorns(f7)
if e4 ~= "Off" then return _G._RaVeAttachHorns(e4, f7, fn) end
return true end
g.CharacterAdded:Connect(function(f7)
task.spawn(function()
if not f7:WaitForChild("Head", 10) then return end
task.wait(0.9)
if f7 == g.Character and _G._RaVeHornMode ~= "Off" then pcall(_G._RaVeApplyHorns, _G._RaVeHornMode, f7) end end) end)
_G._RaVeSkipIntro = false
_G._RaVeIntroSong = _G._RaVeIntroSong or "Song 1"
_G._RaVeIntroSongOrder = { "Song 1", "Song 2", "Song 3", "Song 4", "Song 5", "Song 6", "Song 7", }
_G._RaVeIntroSongs = { ["Song 1"] = { url = "https://files.catbox.moe/k3loa6.mp3", file = "CandyDuelsIntroSong_k3loa6.mp3" },
["Song 2"] = { url = "https://files.catbox.moe/fri8xn.mp3", file = "CandyDuelsIntroSong_fri8xn.mp3" },
["Song 3"] = { url = "https://files.catbox.moe/d3krby.mp3", file = "CandyDuelsIntroSong_d3krby.mp3" },
["Song 4"] = { url = "https://files.catbox.moe/pvx0up.mp3", file = "CandyDuelsIntroSong_pvx0up.mp3" },
["Song 5"] = { url = "https://files.catbox.moe/bsnqf4.mp3", file = "CandyDuelsIntroSong_bsnqf4.mp3" },
["Song 6"] = { url = "https://files.catbox.moe/ob69m0.mp3", file = "CandyDuelsIntroSong_ob69m0.mp3" },
["Song 7"] = { url = "https://files.catbox.moe/jrppsj.mp3", file = "CandyDuelsIntroSong_jrppsj.mp3" }, }
_G._RaVeIntroSongCache = _G._RaVeIntroSongCache or {}
_G._RaVeIntroSoundToken = _G._RaVeIntroSoundToken or 0
_G._RaVeStopIntroSong = function()
_G._RaVeIntroSoundToken = (_G._RaVeIntroSoundToken or 0) + 1
if _G._RaVeIntroSound then pcall(function()
_G._RaVeIntroSound:Stop() end)
pcall(function()
_G._RaVeIntroSound:Destroy() end)
_G._RaVeIntroSound = nil end end

-- Xmas Mode background: download once from URL, cache to disk, instant load after
-- Note: kommodo.ai/i/... is an HTML page; the real image is the og:image CDN jpg below.
_G._RaVeXmasBgPageUrl = "https://kommodo.ai/i/hd1jNtcUk55g8unGiEAG"
_G._RaVeXmasBgUrl = "https://plain-weur-prod-public.komododecks.com/202611/03/hd1jNtcUk55g8unGiEAG/image.jpg"
_G._RaVeXmasBgFile = "CandyXmasBg_v3.jpg"
_G._RaVeXmasBgAsset = _G._RaVeXmasBgAsset or nil
_G._RaVeXmasBgDownloading = false
_G._RaVeXmasBgWaiters = _G._RaVeXmasBgWaiters or {}

local function RaVeXmasHttpGet(url)
	local reqFn = (syn and syn.request) or http_request or request or (http and http.request)
	if type(reqFn) == "function" then
		local ok, res = pcall(reqFn, {
			Url = url,
			Method = "GET",
			Headers = {
				["User-Agent"] = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36",
				["Accept"] = "image/avif,image/webp,image/apng,image/jpeg,image/png,image/*,*/*;q=0.8",
			},
		})
		if ok and type(res) == "table" then
			local code = tonumber(res.StatusCode) or tonumber(res.Status) or 0
			local body = res.Body
			if (res.Success == true or code == 200) and type(body) == "string" and #body > 64 then
				return body
			end
		end
	end
	local ok2, data = pcall(function()
		return game:HttpGet(url)
	end)
	if ok2 and type(data) == "string" and #data > 64 then
		return data
	end
	return nil
end

local function RaVeXmasLooksLikeImage(body)
	if type(body) ~= "string" or #body < 16 then return false end
	local b1, b2, b3, b4 = body:byte(1, 4)
	-- JPEG
	if b1 == 0xFF and b2 == 0xD8 and b3 == 0xFF then return true end
	-- PNG
	if b1 == 0x89 and b2 == 0x50 and b3 == 0x4E and b4 == 0x47 then return true end
	-- GIF
	if body:sub(1, 3) == "GIF" then return true end
	-- WEBP (RIFF....WEBP)
	if body:sub(1, 4) == "RIFF" and body:sub(9, 12) == "WEBP" then return true end
	return false
end

local function RaVeXmasResolveImageUrl()
	-- Prefer known direct CDN url
	if type(_G._RaVeXmasBgUrl) == "string" and #_G._RaVeXmasBgUrl > 8 then
		return _G._RaVeXmasBgUrl
	end
	-- Fallback: scrape og:image from the page url
	local html = RaVeXmasHttpGet(_G._RaVeXmasBgPageUrl)
	if type(html) ~= "string" then return nil end
	local og = html:match('property="og:image"%s+content="(https://[^"]+)"')
		or html:match('content="(https://[^"]+)"%s+property="og:image"')
		or html:match('og:image"%s+content="(https://[^"]+)"')
		or html:match('"(https://plain%-weur%-prod%-public%.komododecks%.com[^"]+)"')
	if og and #og > 8 then
		_G._RaVeXmasBgUrl = og
		return og
	end
	return nil
end

_G._RaVeGetXmasBackground = function()
	if type(_G._RaVeXmasBgAsset) == "string" and #_G._RaVeXmasBgAsset > 0 then
		return _G._RaVeXmasBgAsset
	end
	local fy = getcustomasset or getsynasset
	if type(fy) ~= "function" then
		warn("[XmasBG] getcustomasset/getsynasset missing")
		return nil
	end
	local fileName = _G._RaVeXmasBgFile
	local onDisk = false
	pcall(function()
		onDisk = type(isfile) == "function" and isfile(fileName) == true
	end)
	if onDisk then
		local ok, asset = pcall(fy, fileName)
		if ok and type(asset) == "string" and #asset > 0 then
			_G._RaVeXmasBgAsset = asset
			return asset
		end
	end
	if _G._RaVeXmasBgDownloading then
		return nil
	end
	if type(writefile) ~= "function" then
		warn("[XmasBG] writefile missing")
		return nil
	end
	_G._RaVeXmasBgDownloading = true
	local imgUrl = RaVeXmasResolveImageUrl()
	local body = imgUrl and RaVeXmasHttpGet(imgUrl) or nil
	-- If we accidentally got HTML, try resolving again from page
	if body and not RaVeXmasLooksLikeImage(body) then
		local resolved = RaVeXmasResolveImageUrl()
		if resolved then
			body = RaVeXmasHttpGet(resolved)
		end
	end
	_G._RaVeXmasBgDownloading = false
	if not RaVeXmasLooksLikeImage(body) then
		warn("[XmasBG] download failed or not an image")
		return nil
	end
	local okWrite = pcall(writefile, fileName, body)
	if not okWrite then
		warn("[XmasBG] writefile failed")
		return nil
	end
	local okAsset, asset = pcall(fy, fileName)
	if okAsset and type(asset) == "string" and #asset > 0 then
		_G._RaVeXmasBgAsset = asset
		for _, fn in ipairs(_G._RaVeXmasBgWaiters) do
			pcall(fn, asset)
		end
		table.clear(_G._RaVeXmasBgWaiters)
		return asset
	end
	warn("[XmasBG] getcustomasset failed")
	return nil
end

_G._RaVeWhenXmasBackgroundReady = function(cb)
	if type(cb) ~= "function" then return end
	local asset = nil
	pcall(function()
		asset = _G._RaVeGetXmasBackground()
	end)
	if type(asset) == "string" and #asset > 0 then
		pcall(cb, asset)
		return
	end
	table.insert(_G._RaVeXmasBgWaiters, cb)
	task.spawn(function()
		local a = nil
		pcall(function()
			a = _G._RaVeGetXmasBackground()
		end)
		if type(a) == "string" and #a > 0 then
			pcall(cb, a)
		end
	end)
end

_G._RaVePreloadXmasBackground = function()
	task.defer(function()
		task.wait(0.75)
		pcall(_G._RaVeGetXmasBackground)
	end)
end

_G._RaVeApplyXmasBackgroundTo = function(imageLabel)
	if not imageLabel then return end
	_G._RaVeWhenXmasBackgroundReady(function(asset)
		if type(asset) ~= "string" or #asset == 0 then return end
		pcall(function()
			imageLabel.Image = asset
			imageLabel.ImageTransparency = 0
			imageLabel.BackgroundTransparency = 1
			imageLabel.ScaleType = Enum.ScaleType.Crop
			imageLabel.ImageColor3 = Color3.new(1, 1, 1)
			imageLabel.Visible = true
			imageLabel.ZIndex = 0
		end)
	end)
end

_G._RaVeGetIntroSongAsset = function(fw)
local fx = _G._RaVeIntroSongs[fw]
if not fx then return nil end
if _G._RaVeIntroSongCache[fw] then return _G._RaVeIntroSongCache[fw] end
local fy = getcustomasset or getsynasset
if type(fy) ~= "function" or type(writefile) ~= "function" then return nil end
local fz = false
pcall(function()
fz = type(isfile) == "function" and isfile(fx.file) end)
if not fz then local az, bs = pcall(function()
return game:HttpGet(fx.url) end)
if not az or type(bs) ~= "string" or #bs == 0 then return nil end
local fA = pcall(writefile, fx.file, bs)
if not fA then return nil end end
local az, fo = pcall(fy, fx.file)
if not az or not fo then return nil end
_G._RaVeIntroSongCache[fw] = fo
return fo end
_G._RaVePlayIntroSong = function(fw, fB)
_G._RaVeStopIntroSong()
_G._RaVeIntroSong = _G._RaVeIntroSongs[fw] and fw or "Song 1"
local I = _G._RaVeIntroSoundToken
task.spawn(function()
local fC = _G._RaVeGetIntroSongAsset(_G._RaVeIntroSong)
if I ~= _G._RaVeIntroSoundToken or not fC then return end
local fk = Instance.new("Sound")
fk.Name = fB and "CandyDuelsIntroPreview" or "CandyDuelsIntroMusic"
fk.SoundId = fC
fk.Volume = 0.65
fk.Looped = false
fk.Parent = game:GetService("SoundService")
_G._RaVeIntroSound = fk
pcall(function()
fk:Play() end)
task.delay(15, function()
if I == _G._RaVeIntroSoundToken then _G._RaVeStopIntroSong() end end) end) end

-- Xmas soundtrack uses a verified direct MP3 URL, cached as an executor asset like intro music.
_G._RaVeXmasSongUrl = "https://s33.aconvert.com/convert/p3r68-cdx67/r5fma-qbmfw.mp3"
_G._RaVeXmasSongFile = "CandyXmasSong_r5fma-qbmfw.mp3"
_G._RaVeXmasSongVolume = math.clamp(tonumber(_G._RaVeXmasSongVolume) or 1, 0, 3)
_G._RaVeXmasSongState = _G._RaVeXmasSongState or { token = 0, sound = nil, asset = nil }
_G._RaVeGetXmasSongAsset = function()
 local state = _G._RaVeXmasSongState
 if type(state.asset) == "string" and #state.asset > 0 then return state.asset end
 local assetFn = getcustomasset or getsynasset
 if type(assetFn) ~= "function" or type(writefile) ~= "function" then return nil end
 local fileName = _G._RaVeXmasSongFile
 local onDisk = false
 pcall(function() onDisk = type(isfile) == "function" and isfile(fileName) == true end)
 if not onDisk then
  local body = RaVeXmasHttpGet(_G._RaVeXmasSongUrl)
  if type(body) ~= "string" or #body < 128 then return nil end
  local isMp3 = body:sub(1, 3) == "ID3"
  if not isMp3 then
   local first, second = body:byte(1, 2)
   isMp3 = first == 0xFF and second ~= nil and second >= 0xE0
  end
  if not isMp3 then return nil end
  local okWrite = pcall(writefile, fileName, body)
  if not okWrite then return nil end
 end
 local okAsset, asset = pcall(assetFn, fileName)
 if not okAsset or type(asset) ~= "string" or #asset == 0 then return nil end
 state.asset = asset
 return asset
end
_G._RaVeSetXmasSong = function(enabled)
 local state = _G._RaVeXmasSongState
 state.token = (state.token or 0) + 1
 local token = state.token
 if state.sound then
  pcall(function() state.sound:Stop(); state.sound:Destroy() end)
  state.sound = nil
 end
 if enabled ~= true then return false end
 if _G._RaVeStopIntroSong then pcall(_G._RaVeStopIntroSong) end
 task.spawn(function()
  local asset = _G._RaVeGetXmasSongAsset()
  if token ~= state.token or not asset then return end
  local sound = Instance.new("Sound")
  sound.Name = "CandyDuelsXmasSong"
  sound.SoundId = asset
  sound.Volume = math.clamp(tonumber(_G._RaVeXmasSongVolume) or 1, 0, 3)
  -- This Sound is created by the client in SoundService, so only this player hears it.
  -- Start immediately; waiting for IsLoaded can hang on executor-provided local assets.
  sound.Looped = false
  sound.Parent = game:GetService("SoundService")
  state.sound = sound
  sound.Ended:Connect(function()
   if token == state.token and state.sound == sound then
    task.defer(function()
     if token == state.token and state.sound == sound and sound.Parent then
      pcall(function() sound.TimePosition = 0; sound:Play() end)
     end
    end)
  end end)
  local okPlay = pcall(function() sound:Play() end)
  if not okPlay then
   if state.sound == sound then state.sound = nil end
   pcall(function() sound:Destroy() end)
   return
  end
  -- Recovery path for executors that stop a local stream without firing Ended.
  task.spawn(function()
   task.wait(1.5)
   while token == state.token and state.sound == sound and sound.Parent do
    task.wait(1)
    if token == state.token and state.sound == sound and sound.Parent and not sound.IsPlaying then
     pcall(function()
      sound.TimePosition = 0
      sound:Play()
     end)
    end
   end
  end)
 end)
 return true
end
_G._RaVeCardIntroToken = _G._RaVeCardIntroToken or 0
_G._RaVeHideCardIntro = function()
_G._RaVeCardIntroToken = (_G._RaVeCardIntroToken or 0) + 1
_G._RaVeIntroPlaying = false
if _G._RaVeCardIntroGui then pcall(function()
_G._RaVeCardIntroGui:Destroy() end)
_G._RaVeCardIntroGui = nil end
pcall(function()
local fZ = game:GetService("Lighting"):FindFirstChild("CandyDuelsCardIntroBlur")
if fZ then fZ:Destroy() end end) end
_G._RaVeShowCardIntro = function()
_G._RaVeHideCardIntro()
local introToken = _G._RaVeCardIntroToken
local Lighting = game:GetService("Lighting")
local MOBILE = k
local rng = Random.new()
local CANDY_PALETTE = { light = Color3.fromRGB(255, 215, 235), pale = Color3.fromRGB(255, 175, 215), accent = Color3.fromRGB(255, 40, 150), dark = Color3.fromRGB(200, 25, 115),
deep = Color3.fromRGB(150, 18, 86), edge = Color3.fromRGB(66, 8, 38), }
local HUB_PALETTE = { light = Color3.fromRGB(205, 240, 255), pale = Color3.fromRGB(140, 210, 255), accent = Color3.fromRGB(0, 150, 245), dark = Color3.fromRGB(0, 110, 185),
deep = Color3.fromRGB(0, 78, 135), edge = Color3.fromRGB(0, 36, 62), }
local WORD_GAP = MOBILE and 58 or 132
local CANDY_Y = -WORD_GAP / 2
local HUB_Y = CANDY_Y + WORD_GAP
local gui = Instance.new("ScreenGui")
gui.Name = "CandyDuelsIntro"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 2000000
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
if type(_G._RaVeMountScreenGuiOnTop) == "function" then pcall(_G._RaVeMountScreenGuiOnTop, gui, 2000000) end
if not gui.Parent then gui.Parent = i end
_G._RaVeCardIntroGui = gui
local root = Instance.new("Frame")
root.BackgroundColor3 = Color3.fromRGB(3, 5, 12)
root.BackgroundTransparency = 1
root.BorderSizePixel = 0
root.Size = UDim2.fromScale(1, 1)
root.Parent = gui
local introScale = Instance.new("UIScale")
introScale.Name = "IntroScale"
introScale.Scale = 1.08
introScale.Parent = root
local function playIntroSfx(soundId, volume, playbackSpeed)
if not soundId then return end
local sound = Instance.new("Sound")
sound.Name = "CandyDuelsIntroSFX"
sound.SoundId = soundId
sound.Volume = volume or 0.35
sound.PlaybackSpeed = playbackSpeed or 1
sound.Parent = game:GetService("SoundService")
pcall(function() sound:Play() end)
game:GetService("Debris"):AddItem(sound, 3) end
local blur = Instance.new("BlurEffect")
blur.Name = "CandyDuelsCardIntroBlur"
blur.Size = 0
blur.Parent = Lighting
local candyLayer = Instance.new("Frame")
candyLayer.Name = "CandyField"
candyLayer.BackgroundTransparency = 1
candyLayer.BorderSizePixel = 0
candyLayer.Size = UDim2.fromScale(1, 1)
candyLayer.ZIndex = 4
candyLayer.Parent = root
local CANDY_COLORS = { { Color3.fromRGB(255, 55, 150), Color3.fromRGB(255, 235, 246) }, { Color3.fromRGB(0, 158, 250), Color3.fromRGB(226, 246, 255) },
{ Color3.fromRGB(255, 148, 40), Color3.fromRGB(255, 240, 205) }, { Color3.fromRGB(110, 228, 148), Color3.fromRGB(238, 255, 242) }, { Color3.fromRGB(172, 112, 255), Color3.fromRGB(240, 231, 255) },
{ Color3.fromRGB(255, 220, 62), Color3.fromRGB(255, 250, 220) }, }
local function stripeSequence(colorA, colorB, bands)
local keys = {}
local step = 1 / bands
for idx = 0, bands - 1 do local color = (idx % 2 == 0) and colorA or colorB
local startT = (idx == 0) and 0 or (idx * step)
local endT = (idx == bands - 1) and 1 or ((idx + 1) * step - 0.001)
table.insert(keys, ColorSequenceKeypoint.new(startT, color))
table.insert(keys, ColorSequenceKeypoint.new(endT, color)) end
return ColorSequence.new(keys) end
local function addGloss(parentFrame, z)
local gloss = Instance.new("Frame", parentFrame)
gloss.Name = "Gloss"
gloss.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
gloss.BackgroundTransparency = 0.52
gloss.BorderSizePixel = 0
gloss.AnchorPoint = Vector2.new(0.5, 0.5)
gloss.Position = UDim2.fromScale(0.34, 0.28)
gloss.Size = UDim2.fromScale(0.36, 0.24)
gloss.Rotation = -20
gloss.ZIndex = z
Instance.new("UICorner", gloss).CornerRadius = UDim.new(1, 0) end
local function newPiece(width, height, z)
local piece = Instance.new("Frame")
piece.Name = "CandyPiece"
piece.BackgroundTransparency = 1
piece.BorderSizePixel = 0
piece.AnchorPoint = Vector2.new(0.5, 0.5)
piece.Size = UDim2.fromOffset(width, height)
piece.ZIndex = z
return piece end
local function buildTaffy(colors, z)
local piece = newPiece(54, 30, z)
for o, side in ipairs({ -1, 1 }) do local wing = Instance.new("Frame", piece)
wing.Name = "Wrapper"
wing.BackgroundColor3 = colors[2]
wing.BorderSizePixel = 0
wing.AnchorPoint = Vector2.new(0.5, 0.5)
wing.Position = UDim2.fromScale(side < 0 and 0.13 or 0.87, 0.5)
wing.Size = UDim2.fromOffset(17, 23)
wing.Rotation = side * 22
wing.ZIndex = z + 1
Instance.new("UICorner", wing).CornerRadius = UDim.new(0, 5)
local wingStripes = Instance.new("UIGradient", wing)
wingStripes.Color = stripeSequence(colors[1], colors[2], 4)
wingStripes.Rotation = 90 end
local body = Instance.new("Frame", piece)
body.Name = "Body"
body.BackgroundColor3 = colors[2]
body.BorderSizePixel = 0
body.AnchorPoint = Vector2.new(0.5, 0.5)
body.Position = UDim2.fromScale(0.5, 0.5)
body.Size = UDim2.fromOffset(32, 30)
body.ZIndex = z + 2
Instance.new("UICorner", body).CornerRadius = UDim.new(1, 0)
local bodyStripes = Instance.new("UIGradient", body)
bodyStripes.Color = stripeSequence(colors[1], colors[2], 5)
bodyStripes.Rotation = 62
addGloss(body, z + 3)
return piece end
local function buildLollipop(colors, z)
local piece = newPiece(32, 50, z)
local stick = Instance.new("Frame", piece)
stick.Name = "Stick"
stick.BackgroundColor3 = Color3.fromRGB(246, 240, 226)
stick.BorderSizePixel = 0
stick.AnchorPoint = Vector2.new(0.5, 1)
stick.Position = UDim2.fromScale(0.5, 1)
stick.Size = UDim2.fromOffset(5, 26)
stick.ZIndex = z + 1
Instance.new("UICorner", stick).CornerRadius = UDim.new(1, 0)
local head = Instance.new("Frame", piece)
head.Name = "Head"
head.BackgroundColor3 = colors[2]
head.BorderSizePixel = 0
head.AnchorPoint = Vector2.new(0.5, 0)
head.Position = UDim2.fromScale(0.5, 0)
head.Size = UDim2.fromOffset(30, 30)
head.ZIndex = z + 2
Instance.new("UICorner", head).CornerRadius = UDim.new(1, 0)
local headStripes = Instance.new("UIGradient", head)
headStripes.Color = stripeSequence(colors[1], colors[2], 5)
headStripes.Rotation = 34
local rim = Instance.new("UIStroke", head)
rim.Color = colors[2]
rim.Thickness = 1.5
rim.Transparency = 0.25
local swirl = Instance.new("Frame", head)
swirl.Name = "Swirl"
swirl.BackgroundColor3 = colors[1]
swirl.BackgroundTransparency = 0.45
swirl.BorderSizePixel = 0
swirl.AnchorPoint = Vector2.new(0.5, 0.5)
swirl.Position = UDim2.fromScale(0.5, 0.5)
swirl.Size = UDim2.fromScale(0.62, 0.62)
swirl.ZIndex = z + 3
Instance.new("UICorner", swirl).CornerRadius = UDim.new(1, 0)
local swirlStripes = Instance.new("UIGradient", swirl)
swirlStripes.Color = stripeSequence(colors[2], colors[1], 4)
swirlStripes.Rotation = -48
addGloss(head, z + 4)
return piece end
local function buildGumdrop(colors, z)
local piece = newPiece(30, 30, z)
local body = Instance.new("Frame", piece)
body.Name = "Body"
body.BackgroundColor3 = colors[1]
body.BorderSizePixel = 0
body.Size = UDim2.fromScale(1, 1)
body.ZIndex = z + 1
Instance.new("UICorner", body).CornerRadius = UDim.new(1, 0)
local shade = Instance.new("UIGradient", body)
shade.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, colors[2]), ColorSequenceKeypoint.new(0.45, colors[1]), ColorSequenceKeypoint.new(1, colors[1]:Lerp(Color3.fromRGB(0, 0, 0), 0.35)), })
shade.Rotation = 78
local sugar = Instance.new("UIStroke", body)
sugar.Color = colors[2]
sugar.Thickness = 1.5
sugar.Transparency = 0.3
addGloss(body, z + 2)
return piece end
local function buildSprinkle(colors, z)
local piece = newPiece(24, 10, z)
local body = Instance.new("Frame", piece)
body.Name = "Body"
body.BackgroundColor3 = colors[1]
body.BorderSizePixel = 0
body.Size = UDim2.fromScale(1, 1)
body.ZIndex = z + 1
Instance.new("UICorner", body).CornerRadius = UDim.new(1, 0)
local sheen = Instance.new("UIGradient", body)
sheen.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, colors[2]), ColorSequenceKeypoint.new(0.55, colors[1]), ColorSequenceKeypoint.new(1, colors[1]:Lerp(Color3.fromRGB(0, 0, 0), 0.3)), })
sheen.Rotation = 90
return piece end
local CANDY_BUILDERS = { buildTaffy, buildLollipop, buildGumdrop, buildSprinkle }
local function capturePiece(piece)
local record = {}
for o, child in ipairs(piece:GetDescendants()) do if child:IsA("GuiObject") then table.insert(record, { frame = child, base = child.BackgroundTransparency }) elseif child:IsA("UIStroke") then
table.insert(record, { stroke = child, base = child.Transparency }) end end
return record end
local function applyPieceFade(record, alpha)
for o, entry in ipairs(record) do if entry.frame then entry.frame.BackgroundTransparency = entry.base + (1 - entry.base) * alpha else entry.stroke.Transparency = entry.base + (1 - entry.base) * alpha
end end end
local pieces = {}
local function makePiece(colors, depth)
local builder = CANDY_BUILDERS[rng:NextInteger(1, #CANDY_BUILDERS)]
local piece = builder(colors, 4 + math.floor(depth * 3))
local scale = Instance.new("UIScale", piece)
scale.Scale = depth
piece.Parent = candyLayer
return piece end
local AMBIENT_COUNT = MOBILE and 13 or 22
local function spawnAmbientCandy()
local bounds = candyLayer.AbsoluteSize
local width = bounds.X > 1 and bounds.X or 1280
local height = bounds.Y > 1 and bounds.Y or 720
for o = 1, AMBIENT_COUNT do local depth = rng:NextNumber(MOBILE and 0.4 or 0.5, MOBILE and 0.95 or 1.2)
local colors = CANDY_COLORS[rng:NextInteger(1, #CANDY_COLORS)]
local piece = makePiece(colors, depth)
local angle = rng:NextNumber(0, math.pi * 2)
local speed = (MOBILE and 42 or 58) * depth + rng:NextNumber(18, 96) * depth
local record = capturePiece(piece)
applyPieceFade(record, 1)
table.insert(pieces, { frame = piece, record = record, x = rng:NextNumber(0, width), y = rng:NextNumber(0, height), vx = math.cos(angle) * speed, vy = math.sin(angle) * speed,
rot = rng:NextNumber(0, 360), spin = rng:NextNumber(-95, 95), alpha = 1, base = math.clamp(0.62 - depth * 0.5, 0, 0.5), target = math.clamp(0.62 - depth * 0.5, 0, 0.5), }) end end
local function burstCandy(originX, originY, palette)
local count = MOBILE and 3 or 4
for o = 1, count do local depth = rng:NextNumber(0.35, 0.7)
local piece = makePiece({ palette.accent, palette.light }, depth)
local angle = rng:NextNumber(0, math.pi * 2)
local speed = rng:NextNumber(190, 430)
local record = capturePiece(piece)
applyPieceFade(record, 0)
table.insert(pieces, { frame = piece, record = record, x = originX, y = originY, vx = math.cos(angle) * speed, vy = math.sin(angle) * speed - 120, rot = rng:NextNumber(0, 360),
spin = rng:NextNumber(-460, 460), alpha = 0, base = 0, target = 0, burst = true, age = 0, life = rng:NextNumber(0.75, 1.05), }) end end
spawnAmbientCandy()
local fieldConnection
fieldConnection = d.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function(dt)
if not gui.Parent then fieldConnection:Disconnect()
return end
local bounds = candyLayer.AbsoluteSize
if bounds.X < 1 then return end
local margin = 100
for index = #pieces, 1, -1 do local piece = pieces[index]
local expired = false
if piece.burst then piece.age = piece.age + dt
piece.vy = piece.vy + 470 * dt
piece.vx = piece.vx - piece.vx * math.min(dt * 1.1, 1)
if piece.age >= piece.life then expired = true elseif piece.age > piece.life * 0.5 then piece.target = 1 end end
if expired then piece.frame:Destroy()
table.remove(pieces, index) else piece.x = piece.x + piece.vx * dt
piece.y = piece.y + piece.vy * dt
piece.rot = piece.rot + piece.spin * dt
if not piece.burst then if piece.x < -margin then piece.x = bounds.X + margin elseif piece.x > bounds.X + margin then piece.x = -margin end
if piece.y < -margin then piece.y = bounds.Y + margin elseif piece.y > bounds.Y + margin then piece.y = -margin end end
piece.frame.Position = UDim2.fromOffset(piece.x, piece.y)
piece.frame.Rotation = piece.rot
if math.abs(piece.target - piece.alpha) > 0.002 then piece.alpha = piece.alpha + (piece.target - piece.alpha) * math.min(dt * 5, 1)
applyPieceFade(piece.record, piece.alpha) end end end end))
local function metalStops(palette)
return ColorSequence.new({ ColorSequenceKeypoint.new(0.00, palette.dark), ColorSequenceKeypoint.new(0.18, palette.pale), ColorSequenceKeypoint.new(0.36, palette.light),
ColorSequenceKeypoint.new(0.52, palette.accent), ColorSequenceKeypoint.new(0.72, palette.pale), ColorSequenceKeypoint.new(1.00, palette.deep), }) end
local sweepTransparency = NumberSequence.new({ NumberSequenceKeypoint.new(0.00, 1), NumberSequenceKeypoint.new(0.42, 1), NumberSequenceKeypoint.new(0.50, 0.05), NumberSequenceKeypoint.new(0.58, 1),
NumberSequenceKeypoint.new(1.00, 1), })
local function buildWord(config)
local word = {}
local count = #config.text
for index = 1, count do local glyph = string.sub(config.text, index, index)
local restX = (index - (count + 1) / 2) * config.spacing
local restPos = UDim2.new(0.5, restX, 0.45, config.y)
local swing = index % 2 == 1 and -1 or 1
local startPos
if config.throwFrom == "below" then startPos = UDim2.new( 0.5, restX + swing * (MOBILE and 40 or 90), 0.45, config.y + (MOBILE and 190 or 420) ) else startPos = UDim2.new( 0.5,
restX + swing * (MOBILE and 520 or 1080), 0.45, config.y - (MOBILE and 90 or 210) + index * (MOBILE and 12 or 26) ) end
local label = Instance.new("TextLabel")
label.Name = config.name .. "Letter" .. index
label.BackgroundTransparency = 1
label.AnchorPoint = Vector2.new(0.5, 0.5)
label.Position = startPos
label.Size = UDim2.fromOffset(config.width, config.height)
label.Text = glyph
label.TextColor3 = Color3.fromRGB(255, 255, 255)
label.TextTransparency = 1
label.FontFace = Font.fromEnum(Enum.Font.Fondamento)
label.TextScaled = true
label.TextXAlignment = Enum.TextXAlignment.Center
label.TextYAlignment = Enum.TextYAlignment.Center
label.Rotation = swing * config.spin
label.ZIndex = 30
label.Parent = root
local sizeCap = Instance.new("UITextSizeConstraint", label)
sizeCap.MaxTextSize = config.textSize
sizeCap.MinTextSize = 1
local letterScale = Instance.new("UIScale", label)
letterScale.Scale = MOBILE and 1.7 or 1.9
local metal = Instance.new("UIGradient", label)
metal.Name = "ThemeMetal"
metal.Color = metalStops(config.palette)
metal.Rotation = 90
local edge = Instance.new("UIStroke", label)
edge.Name = "LetterEdge"
edge.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
edge.Color = config.palette.edge
edge.Thickness = config.strokeThickness
edge.Transparency = 1
local shineLabel = Instance.new("TextLabel")
shineLabel.Name = config.name .. "Shine" .. index
shineLabel.BackgroundTransparency = 1
shineLabel.AnchorPoint = Vector2.new(0.5, 0.5)
shineLabel.Position = restPos
shineLabel.Size = UDim2.fromOffset(config.width, config.height)
shineLabel.Text = glyph
shineLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
shineLabel.TextTransparency = 0
shineLabel.FontFace = Font.fromEnum(Enum.Font.Fondamento)
shineLabel.TextScaled = true
shineLabel.TextXAlignment = Enum.TextXAlignment.Center
shineLabel.TextYAlignment = Enum.TextYAlignment.Center
shineLabel.Visible = false
shineLabel.ZIndex = 31
shineLabel.Parent = root
local shineCap = Instance.new("UITextSizeConstraint", shineLabel)
shineCap.MaxTextSize = config.textSize
shineCap.MinTextSize = 1
local shineGradient = Instance.new("UIGradient", shineLabel)
shineGradient.Rotation = 18
shineGradient.Offset = Vector2.new(-1.2, 0)
shineGradient.Transparency = sweepTransparency
word[index] = { label = label, scale = letterScale, edge = edge, rest = restPos, shine = shineLabel, shineGradient = shineGradient, palette = config.palette, } end
return word end
local presenter = Instance.new("TextLabel")
presenter.Name = "Presenter"
presenter.BackgroundTransparency = 1
presenter.AnchorPoint = Vector2.new(0.5, 0.5)
presenter.Position = UDim2.fromScale(0.5, MOBILE and 0.40 or 0.38)
presenter.Size = UDim2.new(0.9, 0, 0, MOBILE and 36 or 68)
presenter.Text = ""
presenter.TextColor3 = Color3.fromRGB(255, 255, 255)
presenter.TextTransparency = 1
presenter.Font = Enum.Font.GothamBlack
presenter.TextSize = MOBILE and 19 or 42
presenter.ZIndex = 30
presenter.Parent = root
local presenterStroke = Instance.new("UIStroke", presenter)
presenterStroke.Color = CANDY_PALETTE.accent
presenterStroke.Thickness = MOBILE and 0.8 or 1.4
presenterStroke.Transparency = 1
local presenterScale = Instance.new("UIScale", presenter)
presenterScale.Scale = 0.9
local presents = Instance.new("TextLabel")
presents.Name = "Presents"
presents.BackgroundTransparency = 1
presents.AnchorPoint = Vector2.new(0.5, 0.5)
presents.Position = UDim2.fromScale(0.5, MOBILE and 0.47 or 0.45)
presents.Size = UDim2.new(0.8, 0, 0, MOBILE and 20 or 34)
presents.Text = "P R E S E N T S"
presents.TextColor3 = CANDY_PALETTE.pale
presents.TextTransparency = 1
presents.Font = Enum.Font.GothamMedium
presents.TextSize = MOBILE and 9 or 16
presents.ZIndex = 30
presents.Parent = root
local presentsScale = Instance.new("UIScale", presents)
presentsScale.Scale = 0.88
local bigCandy = buildTaffy({ CANDY_PALETTE.accent, CANDY_PALETTE.light }, 24)
bigCandy.Name = "CandyPop"
bigCandy.Position = UDim2.fromScale(0.5, MOBILE and 0.50 or 0.48)
bigCandy.Rotation = -28
bigCandy.Parent = root
local bigScale = Instance.new("UIScale", bigCandy)
bigScale.Scale = 0
local coverLayer = Instance.new("Frame", root)
coverLayer.Name = "CandyCoverLayer"
coverLayer.Size = UDim2.fromScale(1, 1)
coverLayer.BackgroundTransparency = 1
coverLayer.BorderSizePixel = 0
coverLayer.ZIndex = 55
local coverBase = Instance.new("Frame", coverLayer)
coverBase.Name = "CandyCoverBase"
coverBase.Size = UDim2.fromScale(1, 1)
coverBase.BackgroundColor3 = Color3.fromRGB(12, 4, 18)
coverBase.BackgroundTransparency = 1
coverBase.BorderSizePixel = 0
coverBase.ZIndex = 55
local coverGradient = Instance.new("UIGradient", coverBase)
coverGradient.Rotation = 35
coverGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, CANDY_PALETTE.deep), ColorSequenceKeypoint.new(0.5, HUB_PALETTE.accent), ColorSequenceKeypoint.new(1, CANDY_PALETTE.accent), })
local coverPieces = {}
local function prepareCandyCover()
local bounds = coverLayer.AbsoluteSize
local width = bounds.X > 1 and bounds.X or 1280
local height = bounds.Y > 1 and bounds.Y or 720
for index = 1, (MOBILE and 34 or 62) do
local depth = MOBILE and 0.55 or 0.72
local colors = CANDY_COLORS[((index - 1) % #CANDY_COLORS) + 1]
local builder = CANDY_BUILDERS[((index - 1) % #CANDY_BUILDERS) + 1]
local piece = builder(colors, 57 + (index % 3))
piece.Parent = coverLayer
piece.Position = UDim2.fromOffset(width * 0.5, height * 0.5)
piece.Rotation = rng:NextNumber(-180, 180)
local pieceScale = Instance.new("UIScale", piece)
pieceScale.Scale = depth
local record = capturePiece(piece)
applyPieceFade(record, 1)
table.insert(coverPieces, { frame = piece, record = record, scale = pieceScale, x = rng:NextNumber(-80, width + 80), y = rng:NextNumber(-60, height + 60), rotation = rng:NextNumber(-180, 180) }) end end
prepareCandyCover()
local candyLetters = buildWord({ name = "Candy", text = "CANDY", palette = CANDY_PALETTE, y = CANDY_Y, spacing = MOBILE and 40 or 96, width = MOBILE and 62 or 148, height = MOBILE and 80 or 192,
textSize = MOBILE and 52 or 128, spin = 168, strokeThickness = MOBILE and 1.2 or 2.5, throwFrom = "sides", })
local hubLetters = buildWord({ name = "Hub", text = "HUB", palette = HUB_PALETTE, y = HUB_Y, spacing = MOBILE and 30 or 72, width = MOBILE and 48 or 112, height = MOBILE and 58 or 136,
textSize = MOBILE and 36 or 88, spin = 120, strokeThickness = MOBILE and 1 or 2, throwFrom = "below", })
local allLetters = {}
for o, letter in ipairs(candyLetters) do table.insert(allLetters, letter) end
for o, letter in ipairs(hubLetters) do table.insert(allLetters, letter) end
local skipText = Instance.new("TextLabel")
skipText.BackgroundTransparency = 1
skipText.AnchorPoint = Vector2.new(0.5, 0.5)
skipText.Position = MOBILE and UDim2.fromScale(0.5, 0.82) or UDim2.fromScale(0.5, 0.90)
skipText.Size = UDim2.new(0.8, 0, 0, MOBILE and 22 or 54)
skipText.Text = "TAP TO ENTER   •   CANDY / DUELS"
skipText.TextColor3 = Color3.fromRGB(255, 255, 255)
skipText.TextTransparency = 1
skipText.Font = Enum.Font.GothamBlack
skipText.TextSize = MOBILE and 12 or 38
skipText.ZIndex = 30
skipText.Parent = root
local skip = Instance.new("TextButton")
skip.BackgroundTransparency = 1
skip.Text = ""
skip.AutoButtonColor = false
skip.Size = UDim2.fromScale(1, 1)
skip.ZIndex = 40
skip.Parent = root
local open = true
local function alive()
return open and introToken == _G._RaVeCardIntroToken and gui.Parent ~= nil end
local function hideLetterShines()
for o, letter in ipairs(allLetters) do letter.shine.Visible = false end end
local function throwLetter(letter)
if not letter or not alive() then return end
letter.label.TextTransparency = 0
c:Create(letter.edge, TweenInfo.new(0.18), { Transparency = 0.42 }):Play()
c:Create(letter.label, TweenInfo.new(0.44, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = letter.rest, Rotation = 0, }):Play()
c:Create(letter.scale, TweenInfo.new(0.44, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Scale = 1, }):Play()
task.delay(0.44, function()
if not alive() then return end
local center = letter.label.AbsolutePosition
+ letter.label.AbsoluteSize / 2
- candyLayer.AbsolutePosition
burstCandy(center.X, center.Y, letter.palette)
c:Create(letter.scale, TweenInfo.new(0.09, Enum.EasingStyle.Sine), { Scale = 1.07 }):Play()
task.wait(0.09)
if not alive() then return end
c:Create(letter.scale, TweenInfo.new(0.15, Enum.EasingStyle.Sine), { Scale = 1 }):Play() end) end
local function sweepWord(word, startDelay)
for index, letter in ipairs(word) do task.delay(startDelay + (index - 1) * 0.06, function()
if not alive() then return end
letter.shine.Visible = true
letter.shineGradient.Offset = Vector2.new(-1.2, 0)
c:Create( letter.shineGradient, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Offset = Vector2.new(1.2, 0) } ):Play() end) end end
local function close(fromSkip)
if not open then return end
open = false
playIntroSfx("rbxassetid://6026984224", 0.22, 0.82)
_G._RaVeIntroPlaying = false
if fromSkip then pcall(_G._RaVeStopIntroSong) end
hideLetterShines()
local info = TweenInfo.new(0.48, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
c:Create(root, info, { BackgroundTransparency = 1 }):Play()
c:Create(introScale, info, { Scale = 0.94 }):Play()
c:Create(presenter, info, { TextTransparency = 1 }):Play()
c:Create(presenterStroke, info, { Transparency = 1 }):Play()
c:Create(presenterScale, info, { Scale = 0.96 }):Play()
c:Create(presents, info, { TextTransparency = 1 }):Play()
c:Create(presentsScale, info, { Scale = 0.94 }):Play()
c:Create(bigScale, info, { Scale = 0 }):Play()
c:Create(coverBase, info, { BackgroundTransparency = 1 }):Play()
c:Create(skipText, info, { TextTransparency = 1 }):Play()
c:Create(blur, info, { Size = 0 }):Play()
for o, letter in ipairs(allLetters) do c:Create(letter.label, info, { TextTransparency = 1 }):Play()
c:Create(letter.edge, info, { Transparency = 1 }):Play() end
for o, piece in ipairs(pieces) do piece.target = 1
piece.burst = false end
task.delay(0.54, function()
if fieldConnection then fieldConnection:Disconnect() end
if gui then gui:Destroy() end
if blur then blur:Destroy() end
if _G._RaVeCardIntroGui == gui then _G._RaVeCardIntroGui = nil end
_G._RaVeIntroPlaying = false
if _G._RaVeRevealWindow then pcall(_G._RaVeRevealWindow) else _G._RaVeRevealPending = true end end) end
skip.InputBegan:Connect(function(input)
local inputType = input.UserInputType
if inputType == Enum.UserInputType.MouseButton1 or inputType == Enum.UserInputType.Touch then close(true) end end)
local openInfo = TweenInfo.new(0.62, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
c:Create(root, openInfo, { BackgroundTransparency = 0.22 }):Play()
c:Create(introScale, openInfo, { Scale = 1 }):Play()
c:Create(blur, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = 9 }):Play()
c:Create(skipText, TweenInfo.new(0.25), { TextTransparency = 0.05 }):Play()
task.spawn(function()
task.wait(0.34)
if not alive() then return end
playIntroSfx("rbxassetid://6026984224", 0.28, 1.08)
c:Create(presenter, TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { TextTransparency = 0 }):Play()
c:Create(presenterStroke, TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Transparency = 0.25 }):Play()
c:Create(presenterScale, TweenInfo.new(0.48, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
task.wait(0.16)
c:Create(presents, TweenInfo.new(0.38, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0 }):Play()
c:Create(presentsScale, TweenInfo.new(0.44, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
task.wait(1.18)
if not alive() then return end
c:Create(presenter, TweenInfo.new(0.34, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { TextTransparency = 1 }):Play()
c:Create(presenterStroke, TweenInfo.new(0.34, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Transparency = 1 }):Play()
c:Create(presenterScale, TweenInfo.new(0.34, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.96 }):Play()
c:Create(presents, TweenInfo.new(0.34, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { TextTransparency = 1 }):Play()
c:Create(presentsScale, TweenInfo.new(0.34, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.94 }):Play()
task.wait(0.30)
if not alive() then return end
local POP_SCALE = MOBILE and 2.4 or 3.8
local centerY = MOBILE and 0.50 or 0.48
local function shockRing(delayTime, endSize, thickness)
task.delay(delayTime, function()
if not alive() then return end
local ring = Instance.new("Frame")
ring.Name = "PopRing"
ring.BackgroundTransparency = 1
ring.AnchorPoint = Vector2.new(0.5, 0.5)
ring.Position = UDim2.fromScale(0.5, centerY)
ring.Size = UDim2.fromOffset(40, 40)
ring.ZIndex = 26
ring.Parent = root
Instance.new("UICorner", ring).CornerRadius = UDim.new(1, 0)
local ringStroke = Instance.new("UIStroke", ring)
ringStroke.Color = CANDY_PALETTE.pale
ringStroke.Thickness = thickness
ringStroke.Transparency = 0.1
local ringInfo = TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
c:Create(ring, ringInfo, { Size = UDim2.fromOffset(endSize, endSize) }):Play()
c:Create(ringStroke, ringInfo, { Transparency = 1, Thickness = 0.5 }):Play()
task.delay(0.75, function() ring:Destroy() end) end) end
-- 1) the wrapped candy spins in
playIntroSfx("rbxassetid://6026984224", 0.30, 1.0)
local candyIn = TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
c:Create(bigScale, candyIn, { Scale = POP_SCALE }):Play()
c:Create(bigCandy, candyIn, { Rotation = 0 }):Play()
task.wait(0.62)
if not alive() then return end
-- 2) charge-up wobble
local wobble = TweenInfo.new(0.07, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
for step = 1, 4 do
c:Create(bigCandy, wobble, { Rotation = (step % 2 == 0) and 9 or -9 }):Play()
c:Create(bigScale, wobble, { Scale = POP_SCALE * (1 + step * 0.05) }):Play()
task.wait(0.075)
if not alive() then return end end
-- 3) POP: shockwave rings, flash, screen punch and a candy burst from the centre
playIntroSfx("rbxassetid://6026984224", 0.40, 1.24)
c:Create(bigScale, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = POP_SCALE * 1.45 }):Play()
task.delay(0.07, function()
c:Create(bigScale, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.In), { Scale = 0 }):Play() end)
shockRing(0, MOBILE and 520 or 1100, MOBILE and 5 or 9)
shockRing(0.1, MOBILE and 360 or 760, MOBILE and 3 or 5)
local flash = Instance.new("Frame")
flash.Name = "PopFlash"
flash.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
flash.BackgroundTransparency = 0.55
flash.BorderSizePixel = 0
flash.Size = UDim2.fromScale(1, 1)
flash.ZIndex = 60
flash.Parent = root
c:Create(flash, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 1 }):Play()
task.delay(0.4, function() flash:Destroy() end)
c:Create(introScale, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { Scale = 1.035 }):Play()
task.delay(0.08, function()
if alive() then c:Create(introScale, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Scale = 1 }):Play() end end)
local burstX, burstY = candyLayer.AbsoluteSize.X * 0.5, candyLayer.AbsoluteSize.Y * centerY
for burstIndex = 1, 5 do burstCandy(burstX, burstY, burstIndex % 2 == 0 and HUB_PALETTE or CANDY_PALETTE) end
c:Create(coverBase, TweenInfo.new(0.58, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { BackgroundTransparency = 0.08 }):Play()
for index, item in ipairs(coverPieces) do
local delayTime = (index % 9) * 0.012
local moveInfo = TweenInfo.new(0.62 + (index % 5) * 0.035, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, delayTime)
c:Create(item.frame, moveInfo, { Position = UDim2.fromOffset(item.x, item.y), Rotation = item.rotation }):Play()
c:Create(item.scale, moveInfo, { Scale = 0.9 + (index % 4) * 0.08 }):Play()
for _, entry in ipairs(item.record) do
if entry.frame then c:Create(entry.frame, moveInfo, { BackgroundTransparency = entry.base }):Play() elseif entry.stroke then c:Create(entry.stroke, moveInfo, { Transparency = entry.base }):Play() end end end
task.wait(0.72)
if not alive() then return end
playIntroSfx("rbxassetid://6026984224", 0.34, 1.22)
c:Create(coverBase, TweenInfo.new(0.62, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), { BackgroundTransparency = 1 }):Play()
for _, item in ipairs(coverPieces) do
c:Create(item.frame, TweenInfo.new(0.52, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Position = UDim2.fromOffset(item.x + rng:NextNumber(-80, 80), item.y + rng:NextNumber(-80, 80)) }):Play()
for _, entry in ipairs(item.record) do
if entry.frame then c:Create(entry.frame, TweenInfo.new(0.42), { BackgroundTransparency = 1 }):Play() elseif entry.stroke then c:Create(entry.stroke, TweenInfo.new(0.42), { Transparency = 1 }):Play() end end end
for index, letter in ipairs(candyLetters) do task.delay((index - 1) * 0.09, function()
throwLetter(letter) end) end
local candyFinish = (#candyLetters - 1) * 0.09 + 0.44
local hubStart = candyFinish - 0.18
for index, letter in ipairs(hubLetters) do task.delay(hubStart + (index - 1) * 0.08, function()
throwLetter(letter) end) end
local hubFinish = hubStart + (#hubLetters - 1) * 0.08 + 0.44
task.delay(hubFinish + 0.12, function()
if not alive() then return end
sweepWord(candyLetters, 0)
sweepWord(hubLetters, #candyLetters * 0.06)
task.delay((#candyLetters + #hubLetters) * 0.06 + 0.55, hideLetterShines) end) end)
task.delay(8.2, function()
close() end) end
_G._adaptLoadedUnwalk = false
_G._adaptLoadedTryHard = false
local fD = false
local fE = game:GetService("HttpService")
local fF = "CandyDuelsV2.json"
local fG, fH = nil, false
a7 = function()
if _G._RaVeSettingsReset then return false end
if not _G._AdaptBootDone then return false end
fG = nil
if not writefile then fG = "no writefile"
fH = false
return false end

-- sync panel keybinds into their state tables so they persist in candy* blobs too
do
local keys = a8.keys or {}
if _G._CandyLagger then _G._CandyLagger.key = keys["Duel Lagger"] or _G._CandyLagger.key end
if _G._CandyBypass then _G._CandyBypass.key = keys["Speed Bypass"] or _G._CandyBypass.key end
if _G._CandyPingLagger then _G._CandyPingLagger.key = keys["Ping Lagger"] or _G._CandyPingLagger.key end
if _G._CandyAntiAntiDesync then _G._CandyAntiAntiDesync.key = keys["Anti Anti Desync"] or _G._CandyAntiAntiDesync.key end
end
local fI = { NS = _.NS, CS = _.CS, LG_N = _.LG_N, LG_C = _.LG_C, PL = _.PL, speedMethod = _G._RaVeSpeedMethod, darkLevel = _G._RaVeDarkLevel, family = _.family, carry = _.carry, aimSpd = a1.aimSpd, laggerAimSpd = a1.laggerAimSpd, bypassAimSpd = a1.bypassAimSpd,
bypassLaggerAimSpd = a1.bypassLaggerAimSpd, desyncTpDist = a1.desyncTpDist, desyncSwingDelay = a1.desyncSwingDelay, fovVal = a2.fovVal, stretchValue = a2.stretchValue, autoTPHeight = ae.height, stealRadius = x.StealRadius,
stealRadii = _G._RaVeStealRadii or nil, candyLagger = _G._CandyLagger or nil, candyBypass = _G._CandyBypass or nil, candyPingLagger = _G._CandyPingLagger or nil,
candyAntiAnti = _G._CandyAntiAntiDesync and { mode = _G._CandyAntiAntiDesync.mode == "Spam" and "Spam" or "Normal", key = _G._CandyAntiAntiDesync.key or false, } or nil,
candyPanelPos = _G._CandyPanelPos or nil, candyPanelOpen = { bypass = _G._CandySpeedBypassPanel == true, lagger = _G._CandyLaggerPanel == true, ping = _G._CandyPingLaggerPanel == true,
antiAnti = _G._CandyAntiAntiPanel == true, }, stealDuration = x.StealDuration, laggerKey = ab.key and typeof(ab.key) == "EnumItem" and ab.key.Name or nil, lagPackets = ab.packets, lagDelay = ab.delay,
skyMode = _G._AdaptSkyMode or "Off", korbloxMode = _G._RaVeKorbloxMode or "Off", hornMode = _G._RaVeHornMode or "Off", skipIntro = _G._RaVeSkipIntro == true, introSong = _G._RaVeIntroSong or "Song 1", xmasSongVolume = _G._RaVeXmasSongVolume or 1,
animPack = _G._AdaptAnimPack or "Off", keys = a8.keys or {}, uiKey = a8.uiKey, uiHidden = a8.uiHidden == true, toggleStates = a8.on or {}, mobile = { hidden = a9.hidden, circle = a9.circle,
scale = a9.scale, positions = a9.positions, buttons = a9.buttons or {}, locked = a9.locked, layout = a9.layout, }, ctrlKeys = _G._AdaptCtrlSave or {}, dropMode = ag, tpMode = af, batMode = _G._AdaptBatMode or "DEFAULT",
tpBatMode = _G._AdaptTpBatMode or "HIGH PING", stealMode = _G._AdaptStealMode or "NORMAL", controllerLayout = _G._RaVeControllerLayout or "XBOX", semiVersion = _G._AdaptSemiVersion or "V1",
normalVersion = _G._AdaptNormalVersion or "V1", normalV2StopAt = _G._AdaptNormalV2StopAt or 75, autoCarryVersion = _G._AdaptAutoCarryVersion or "V1",
semiRange = bK and bK.CFG and bK.CFG.STEAL_RANGE or 9, semiPrime = bK and bK.CFG and bK.CFG.PRIME_RANGE or 80, autoSave = a3.auto, uiScale = _G._AdaptUIScale or 100,
stealBarScale = _G._AdaptStealBarScale or 100, layoutMode = "TOP", identityMode = _G._KuRuIdentityMode or "PLAYER", backgroundSet = _G._KuRuBackgroundSet or "1", mainPos = _G._AdaptMainPos or nil,
pbPos = _G._VlPbPos or nil, theme = _G._AdaptTheme or "ORIGINAL", bgIdx = _G._AdaptBgIdx or 1, themeIdx = _G._AviceThemeIdx or 1, bgTint = _G._AdaptBgTint and true or false, on = {
antiRag = dn.enabled or false, autoTP = ae.enabled or false, autoSteal = (_G._CandyAutoStealIntent and _G._CandyAutoStealIntent()) or y.AutoSteal or false, batAimbot = a1.aimbot or false,
tpBat = a1.desync or false, autoLeft = cP.L or false, autoRight = cP.R or false, autoSwing = a1.swing or false, desyncSwing = a1.desyncSwing or false, mirrorTP = a1.tpMirror or false,
fov = a2.fov or false, stretch = a2.stretch or false, antiLag = a2.antilag or false, potato = a2.potato or false, infJump = df or false, autoCarry = _G._AdaptAutoCarry or false,
unwalk = _G._AdaptUnwalk and _G._AdaptUnwalk.enabled or false, tryHard = _G._AdaptTryHard and _G._AdaptTryHard.enabled or false, antiBat = _G._AdaptAntiBat and _G._AdaptAntiBat.enabled or false,
batCounter = _G._VezyBatCounterOn or false, medusaCounter = fD or false, esp = _G._AdaptESPEnabled or false, showTracer = _G._AdaptESPShowTracer == true, logoMode = _G._RaVeLogoMode or false,
xmasMode = (a8.on and a8.on["Xmas Mode"] == true) or false,
panelBg = _G._RaVePanelBg or 0, tabsBg = _G._RaVeTabsBg or 0, }, }
local az, fm = pcall(function()
local fJ = fE:JSONEncode(fI)
writefile(fF, fJ) end)
if not az then fG = tostring(fm):sub(1, 60)
fH = false
return false end
fH = true
if _G._AdaptShowSaveToast then task.spawn(_G._AdaptShowSaveToast) end
return true end
local function fK()
if not readfile then return end
if isfile and not isfile(fF) then return end
local az, fL = pcall(readfile, fF)
if not az or not fL or fL == "" then return end
local bw, fM = pcall(function()
return fE:JSONDecode(fL) end)
if not bw or type(fM) ~= "table" then return end
if type(fM.NS) == "number" then _.NS = fM.NS end
if type(fM.CS) == "number" then _.CS = fM.CS end
if type(fM.LG_N) == "number" then _.LG_N = fM.LG_N end
if type(fM.LG_C) == "number" then _.LG_C = fM.LG_C end
if type(fM.PL) == "number" then _.PL = fM.PL end
if fM.speedMethod == "V1" or fM.speedMethod == "V2" then _G._RaVeSpeedMethod = fM.speedMethod end
if type(fM.darkLevel) == "number" then _G._RaVeDarkLevel = math.clamp(fM.darkLevel, 0.5, 6) end
if type(fM.carry) == "boolean" then _.carry = fM.carry end
if fM.family == "normal" or fM.family == "lagger" or fM.family == "pinglagger" then _.family = fM.family end
if type(fM.aimSpd) == "number" then a1.aimSpd = math.clamp(fM.aimSpd, 1, 250) end
if type(fM.laggerAimSpd) == "number" then a1.laggerAimSpd = math.clamp(fM.laggerAimSpd, 1, 250) end
if type(fM.bypassAimSpd) == "number" then a1.bypassAimSpd = math.clamp(fM.bypassAimSpd, 1, 250) end
if type(fM.bypassLaggerAimSpd) == "number" then a1.bypassLaggerAimSpd = math.clamp(fM.bypassLaggerAimSpd, 1, 250) end
if type(fM.desyncTpDist) == "number" then a1.desyncTpDist = math.clamp(fM.desyncTpDist, 1, 30) end
if type(fM.desyncSwingDelay) == "number" then a1.desyncSwingDelay = math.clamp(fM.desyncSwingDelay, 0.03, 1) end
if type(fM.fovVal) == "number" then a2.fovVal = fM.fovVal end
if type(fM.stretchValue) == "number" then a2.stretchValue = math.clamp(fM.stretchValue, 0.3, 1.5) end
if type(fM.autoTPHeight) == "number" then ae.height = fM.autoTPHeight end
if type(fM.stealRadius) == "number" then x.StealRadius = fM.stealRadius end
if type(fM.candyLagger) == "table" then _G._CandyLagger = _G._CandyLagger or {}
_G._CandyLagger.enabled = fM.candyLagger.enabled == true
if type(fM.candyLagger.key) == "string" and Enum.KeyCode[fM.candyLagger.key] then
_G._CandyLagger.key = fM.candyLagger.key
a8.keys = a8.keys or {}
a8.keys["Duel Lagger"] = fM.candyLagger.key
end end
if type(fM.candyBypass) == "table" then _G._CandyBypass = _G._CandyBypass or {}
_G._CandyBypass.enabled = false
_G._CandyBypass.power = tonumber(fM.candyBypass.power) or (k and 72000 or 97000)
if type(fM.candyBypass.key) == "string" and Enum.KeyCode[fM.candyBypass.key] then
_G._CandyBypass.key = fM.candyBypass.key
a8.keys = a8.keys or {}
a8.keys["Speed Bypass"] = fM.candyBypass.key
end end
if type(fM.candyPingLagger) == "table" then _G._CandyPingLagger = _G._CandyPingLagger or {}
_G._CandyPingLagger.enabled = false
_G._CandyPingLagger.speed = tonumber(fM.candyPingLagger.speed) or 100000
_G._CandyPingLagger.interval = tonumber(fM.candyPingLagger.interval) or 0.125
_G._CandyPingLagger.autoBrainrot = fM.candyPingLagger.autoBrainrot == true
if type(fM.candyPingLagger.key) == "string" and Enum.KeyCode[fM.candyPingLagger.key] then
_G._CandyPingLagger.key = fM.candyPingLagger.key
a8.keys = a8.keys or {}
a8.keys["Ping Lagger"] = fM.candyPingLagger.key
end end
if type(fM.candyAntiAnti) == "table" then _G._CandyAntiAntiDesync = _G._CandyAntiAntiDesync or {}
_G._CandyAntiAntiDesync.enabled = false
_G._CandyAntiAntiDesync.spamActive = false
_G._CandyAntiAntiDesync.mode = fM.candyAntiAnti.mode == "Spam" and "Spam" or "Normal"
if fM.candyAntiAnti.key == false then _G._CandyAntiAntiDesync.key = false elseif type(fM.candyAntiAnti.key) == "string" and Enum.KeyCode[fM.candyAntiAnti.key] then
_G._CandyAntiAntiDesync.key = fM.candyAntiAnti.key
a8.keys = a8.keys or {}
a8.keys["Anti Anti Desync"] = fM.candyAntiAnti.key
else _G._CandyAntiAntiDesync.key = "L" end end
if type(fM.candyPanelPos) == "table" then _G._CandyPanelPos = fM.candyPanelPos end
if type(fM.candyPanelOpen) == "table" then _G._CandySpeedBypassPanel, _G._CandyLaggerPanel, _G._CandyPingLaggerPanel, _G._CandyAntiAntiPanel = false, false, false, false end
if type(fM.stealRadii) == "table" then _G._RaVeStealRadii = _G._RaVeStealRadii or {}
for o, bX in ipairs({ "normalV1", "normalV2", "normalV3", "semiV1", "semiV2" }) do if type(fM.stealRadii[bX]) == "number" then _G._RaVeStealRadii[bX] = fM.stealRadii[bX] end end end
if type(fM.stealDuration) == "number" then x.StealDuration = fM.stealDuration end
if type(fM.laggerKey) == "string" and Enum.KeyCode[fM.laggerKey] then ab.key = Enum.KeyCode[fM.laggerKey] end
if type(fM.lagPackets) == "number" then ab.packets = fM.lagPackets end
if type(fM.lagDelay) == "number" then ab.delay = fM.lagDelay end
if type(fM.skyMode) == "string" then _G._AdaptSkyMode = fM.skyMode end
if fM.korbloxMode == "Off" or fM.korbloxMode == "Left" or fM.korbloxMode == "Right" or fM.korbloxMode == "Both" then _G._RaVeKorbloxMode = fM.korbloxMode end
if fM.hornMode == "Off" or _G._RaVeHornAssets[fM.hornMode] then _G._RaVeHornMode = fM.hornMode end
if type(fM.skipIntro) == "boolean" then _G._RaVeSkipIntro = fM.skipIntro == true end
if type(fM.introSong) == "string" and _G._RaVeIntroSongs[fM.introSong] then _G._RaVeIntroSong = fM.introSong end
if type(fM.xmasSongVolume) == "number" then _G._RaVeXmasSongVolume = math.clamp(fM.xmasSongVolume, 0, 3) end
if type(fM.animPack) == "string" then _G._AdaptAnimPack = fM.animPack end
if type(fM.keys) == "table" then
local mergedKeys = {}
for keyName, keyCode in pairs(a8.keys or {}) do mergedKeys[keyName] = keyCode end
for keyName, keyCode in pairs(fM.keys) do mergedKeys[keyName] = keyCode end
a8.keys = mergedKeys
_G._AdaptKbSave = mergedKeys
end
if type(fM.uiKey) == "string" and Enum.KeyCode[fM.uiKey] then a8.uiKey = fM.uiKey end
if type(fM.uiHidden) == "boolean" then a8.uiHidden = fM.uiHidden end
if type(fM.toggleStates) == "table" then a8.on = fM.toggleStates end
if type(fM.mobile) == "table" then if type(fM.mobile.hidden) == "boolean" then a9.hidden = fM.mobile.hidden end
if type(fM.mobile.circle) == "boolean" then a9.circle = fM.mobile.circle end
if type(fM.mobile.scale) == "number" then a9.scale = math.clamp(fM.mobile.scale, 0.6, 1.5) end
if type(fM.mobile.positions) == "table" then a9.positions = fM.mobile.positions end
if type(fM.mobile.buttons) == "table" then a9.buttons = fM.mobile.buttons end
if type(fM.mobile.locked) == "boolean" then a9.locked = fM.mobile.locked end
if type(fM.mobile.layout) == "number" then a9.layout = fM.mobile.layout end end
if a9.layout ~= 2 then a9.positions = {}
a9.layout = 2 end
_G._CandyGuiLocked = a9.locked
if type(a8.on["Bat Aimbot"]) == "boolean" then a1.aimbot = a8.on["Bat Aimbot"] end
if type(a8.on["Auto Steal"]) == "boolean" then y.AutoSteal = a8.on["Auto Steal"] end
if type(fM.ctrlKeys) == "table" then _G._AdaptCtrlSave = fM.ctrlKeys end
if fM.dropMode == "JUMP" or fM.dropMode == "STAND" then ag = fM.dropMode end
if fM.tpMode == "half" or fM.tpMode == "full" then af = fM.tpMode end
if fM.batMode == "DEFAULT" or fM.batMode == "BYPASS" or fM.batMode == "CANDY_BYPASS" then _G._AdaptBatMode = fM.batMode == "BYPASS" and "CANDY_BYPASS" or fM.batMode end
if fM.tpBatMode == "SURE HIT" or fM.tpBatMode == "HIGH PING" then _G._AdaptTpBatMode = fM.tpBatMode end
if fM.stealMode == "NORMAL" or fM.stealMode == "SEMI" then _G._AdaptStealMode = fM.stealMode end
if fM.controllerLayout == "XBOX" or fM.controllerLayout == "PLAYSTATION" then _G._RaVeSetControllerLayout(fM.controllerLayout)
if _G._RaVeControllerLayoutRow and _G._RaVeControllerLayoutRow.Set then pcall(_G._RaVeControllerLayoutRow.Set, fM.controllerLayout == "PLAYSTATION") end end
if fM.semiVersion == "V1" or fM.semiVersion == "V2" then _G._AdaptSemiVersion = fM.semiVersion
if _G._AdaptSemiVersionRow and _G._AdaptSemiVersionRow.Set then pcall(_G._AdaptSemiVersionRow.Set, fM.semiVersion == "V2") end end
if fM.autoCarryVersion == "V1" or fM.autoCarryVersion == "V2" then _G._AdaptAutoCarryVersion = fM.autoCarryVersion
if _G._AdaptAutoCarryVersionRow and _G._AdaptAutoCarryVersionRow.Set then pcall(_G._AdaptAutoCarryVersionRow.Set, fM.autoCarryVersion == "V2") end end
if fM.normalVersion == "V1" or fM.normalVersion == "V2" or fM.normalVersion == "V3" then _G._AdaptNormalVersion = fM.normalVersion
if _G._AdaptNormalVersionRow and _G._AdaptNormalVersionRow.Set then pcall(_G._AdaptNormalVersionRow.Set, fM.normalVersion, false) end end
if type(fM.normalV2StopAt) == "number" then local fStop = math.floor(fM.normalV2StopAt + 0.5)
if fStop == 75 or fStop == 80 or fStop == 85 or fStop == 90 then _G._AdaptNormalV2StopAt = fStop end end
if _G._CandyRefreshStealRows then pcall(_G._CandyRefreshStealRows) end
if type(fM.semiRange) == "number" and bK and bK.CFG then bK.CFG.STEAL_RANGE = fM.semiRange end
if type(fM.semiPrime) == "number" and bK and bK.CFG then bK.CFG.PRIME_RANGE = fM.semiPrime end
a3.auto = true
if type(fM.uiScale) == "number" then _G._AdaptUIScale = math.clamp(fM.uiScale, 50, 150) end
if type(fM.stealBarScale) == "number" then _G._RaVeSetStealBarScale(fM.stealBarScale) end
_G._KuRuLayoutMode = "TOP"
if fM.identityMode == "PLAYER" or fM.identityMode == "KURU" then _G._KuRuIdentityMode = fM.identityMode end
local fN = tostring(fM.backgroundSet or "1"):match("%d") or "1"
if not _G._RaVeThemePalettes[fN] then fN = "1" end
_G._KuRuBackgroundSet = fN
_G._KuRuTabBackground = fN
_G._KuRuContentBackground = fN
_G._RaVeThemeSet = fN
if type(fM.mainPos) == "table" then _G._AdaptMainPos = fM.mainPos end
if type(fM.pbPos) == "table" then _G._VlPbPos = fM.pbPos
if _G._RaVeApplyStealBarPos then pcall(_G._RaVeApplyStealBarPos) end end
if fM.theme == "AVICE" or fM.theme == "ORIGINAL" or fM.theme == "TOP" or fM.theme == "SCROLL" then _G._AdaptTheme = fM.theme end
if type(fM.bgIdx) == "number" and fM.bgIdx >= 1 and fM.bgIdx <= 10 then _G._AdaptBgIdx = math.floor(fM.bgIdx) end
if type(fM.themeIdx) == "number" and fM.themeIdx >= 1 and fM.themeIdx <= 1 then _G._AviceThemeIdx = math.floor(fM.themeIdx) end
if type(fM.bgTint) == "boolean" then _G._AdaptBgTint = fM.bgTint end
if type(fM.on) == "table" then local dm = fM.on
if type(dm.antiRag) == "boolean" then _G._loadedOn_antiRag = dm.antiRag end
if type(dm.autoTP) == "boolean" then _G._loadedOn_autoTP = dm.autoTP end
if type(dm.autoSteal) == "boolean" then _G._loadedOn_autoSteal = dm.autoSteal end
if type(dm.batAimbot) == "boolean" then _G._loadedOn_batAimbot = dm.batAimbot end
local fO = dm.tpBat
if type(fO) ~= "boolean" then fO = dm.desyncAimbot end
if type(fO) == "boolean" then _G._loadedOn_tpBat = fO end
if type(dm.autoLeft) == "boolean" then _G._loadedOn_autoLeft = dm.autoLeft end
if type(dm.autoRight) == "boolean" then _G._loadedOn_autoRight = dm.autoRight end
if type(dm.autoSwing) == "boolean" then _G._loadedOn_autoSwing = dm.autoSwing
a8.on["Auto Swing"] = dm.autoSwing
a1.swing = dm.autoSwing end
if type(dm.xmasMode) == "boolean" then
a8.on["Xmas Mode"] = dm.xmasMode
_G._loadedOn_xmasMode = dm.xmasMode
end
if type(dm.desyncSwing) == "boolean" then _G._loadedOn_desyncSwing = dm.desyncSwing end
if type(dm.mirrorTP) == "boolean" then a1.tpMirror = dm.mirrorTP end
if type(dm.fov) == "boolean" then _G._loadedOn_fov = dm.fov end
if type(dm.stretch) == "boolean" then _G._loadedOn_stretch = dm.stretch end
if type(dm.antiLag) == "boolean" then _G._loadedOn_antiLag = dm.antiLag end
if type(dm.potato) == "boolean" then _G._loadedOn_potato = dm.potato end
if type(dm.infJump) == "boolean" then _G._loadedOn_infJump = dm.infJump end
if type(dm.autoCarry) == "boolean" then _G._loadedOn_autoCarry = dm.autoCarry end
if type(dm.unwalk) == "boolean" then _G._adaptLoadedUnwalk = dm.unwalk end
if type(dm.tryHard) == "boolean" then _G._adaptLoadedTryHard = dm.tryHard end
if type(dm.antiBat) == "boolean" then _G._adaptLoadedAntiBat = dm.antiBat end
if type(dm.batCounter) == "boolean" then _G._loadedOn_batCounter = dm.batCounter end
if type(dm.medusaCounter) == "boolean" then _G._loadedOn_medusa = dm.medusaCounter end
if type(dm.esp) == "boolean" then _G._loadedOn_esp = dm.esp end
if type(dm.showTracer) == "boolean" then _G._loadedOn_showTracer = dm.showTracer end
if type(dm.logoMode) == "boolean" then _G._RaVeLogoMode = dm.logoMode end
if type(dm.panelBg) == "number" then _G._RaVePanelBg = math.floor(dm.panelBg) end
if type(dm.tabsBg) == "number" then _G._RaVeTabsBg = math.floor(dm.tabsBg) end end
if _G._AdaptSkyMode and _G._AdaptSkyMode ~= "Off" then _G._RaVeBootSpread("late", function()
_G._AdaptStartSky(_G._AdaptSkyMode) end) end
if _G._RaVeKorbloxMode and _G._RaVeKorbloxMode ~= "Off" then _G._RaVeBootSpread("late", function()
_G._RaVeApplyKorblox(_G._RaVeKorbloxMode) end) end
if _G._RaVeHornMode and _G._RaVeHornMode ~= "Off" then _G._RaVeBootSpread("late", function()
_G._RaVeApplyHorns(_G._RaVeHornMode) end) end end
_G._AdaptBootDone = false
task.delay(8, function()
_G._AdaptBootDone = true end)
task.spawn(function()
while task.wait(5) do if _G._AdaptBootDone then pcall(a7) end end end)
if _G._AdaptStopTpBatAntiVoid then pcall(_G._AdaptStopTpBatAntiVoid) elseif _G._AdaptTpBatAntiVoid then for o, bv in pairs(_G._AdaptTpBatAntiVoid) do if typeof(bv) == "RBXScriptConnection" then
pcall(function()
bv:Disconnect() end) end end end
_G._AdaptTpBatAntiVoid = nil
_G._AdaptStopTpBatAntiVoid = nil
_G._AdaptStartTpBatAntiVoid = nil
_G._AdaptApplyTpBatAntiVoid = nil
_G._AdaptTpBatRescueFromVoid = nil
_G._AdaptTpBatIsGrounded = nil
if _G._CandyAntiVoid and type(_G._CandyAntiVoid.Destroy) == "function" then pcall(_G._CandyAntiVoid.Destroy) end
if _G.AdaptAntiVoid and _G.AdaptAntiVoid.Stop then pcall(_G.AdaptAntiVoid.Stop) end
_G._CandyAntiVoid = nil do local state = { enabled = false, safeCFrame = nil, safePosition = nil, connection = nil, characterConnection = nil, healthConnection = nil,
humanoid = nil, originalBreakJoints = nil, originalDeadEnabled = nil, suspendUntil = 0, rescueUntil = 0, invincibleUntil = 0, }
local SETTLE_TIME = 0.4
local FLING_SPEED = 90
local FLING_VERTICAL = 80
local FLING_SPIN = 40
local SAFE_MAX_SPEED = 50
local SAFE_MIN_Y = -30
local SAFE_MAX_Y = 400
local VOID_Y = -100
local SKY_Y = 900
local SNAP_BACK_DISTANCE = 35
local HEAL_THRESHOLD = 25
local function heal(cY)
if not cY then return end
local maxHealth = cY.MaxHealth or 100
if cY.Health < maxHealth then cY.Health = maxHealth end
state.invincibleUntil = os.clock() + 0.5 end
local function setDeathBlocked(blocked)
local cY = state.humanoid
if not (cY and cY.Parent) then return end
pcall(function()
if blocked then cY.BreakJointsOnDeath = false
cY:SetStateEnabled(Enum.HumanoidStateType.Dead, false) else
if state.originalBreakJoints ~= nil then cY.BreakJointsOnDeath = state.originalBreakJoints end
if state.originalDeadEnabled ~= nil then cY:SetStateEnabled(Enum.HumanoidStateType.Dead, state.originalDeadEnabled) end end end) end
local function restoreHumanoid()
setDeathBlocked(false)
local cY = state.humanoid
if cY and cY.Parent then pcall(function()
cY.PlatformStand = false end) end
state.humanoid = nil
state.originalBreakJoints = nil
state.originalDeadEnabled = nil end
local function applyCharacter(bz)
if not state.enabled or not bz then return end
if state.healthConnection then pcall(function()
state.healthConnection:Disconnect() end)
state.healthConnection = nil end
restoreHumanoid()
local cY = bz:FindFirstChildOfClass("Humanoid")
if not state.enabled or not cY then return end
local V = bz:FindFirstChild("HumanoidRootPart")
state.humanoid = cY
state.originalBreakJoints = cY.BreakJointsOnDeath
pcall(function()
state.originalDeadEnabled = cY:GetStateEnabled(Enum.HumanoidStateType.Dead) end)
setDeathBlocked(true)
if V then state.safeCFrame = V.CFrame
state.safePosition = V.Position end
state.healthConnection = cY:GetPropertyChangedSignal("Health"):Connect(function()
if not state.enabled then return end
if os.clock() < state.suspendUntil then return end
if cY.Health <= HEAL_THRESHOLD then heal(cY)
pcall(function()
cY:ChangeState(Enum.HumanoidStateType.GettingUp) end) end end) end
local function stop()
state.enabled = false
if state.connection then state.connection:Disconnect()
state.connection = nil end
if state.characterConnection then state.characterConnection:Disconnect()
state.characterConnection = nil end
if state.healthConnection then pcall(function()
state.healthConnection:Disconnect() end)
state.healthConnection = nil end
restoreHumanoid()
state.safeCFrame = nil
state.safePosition = nil
state.rescueUntil = 0
state.invincibleUntil = 0 end
local function start()
if state.enabled then return end
state.enabled = true
state.rescueUntil = 0
state.invincibleUntil = 0
applyCharacter(g.Character)
state.characterConnection = g.CharacterAdded:Connect(function(bz)
task.wait(0.1)
if state.enabled then applyCharacter(bz) end end)
state.connection = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
if not state.enabled then return end
if os.clock() < state.suspendUntil then return end
local bz = g.Character
local cY = bz and bz:FindFirstChildOfClass("Humanoid")
local V = bz and bz:FindFirstChild("HumanoidRootPart")
if not cY or not V then return end
if state.humanoid ~= cY then applyCharacter(bz) end
setDeathBlocked(true)
local now = os.clock()
local velocity = V.AssemblyLinearVelocity
local angular = V.AssemblyAngularVelocity
local speed = velocity.Magnitude
local position = V.Position
if speed < SAFE_MAX_SPEED and position.Y > SAFE_MIN_Y and position.Y < SAFE_MAX_Y then state.safeCFrame = V.CFrame
state.safePosition = position end
if not aa.active and (speed >= FLING_SPEED or math.abs(velocity.Y) >= FLING_VERTICAL or angular.Magnitude >= FLING_SPIN) then pcall(function()
V.AssemblyLinearVelocity = Vector3.zero
V.AssemblyAngularVelocity = Vector3.zero end)
if state.safePosition and (position - state.safePosition).Magnitude > SNAP_BACK_DISTANCE then local look = V.CFrame.LookVector
pcall(function()
V.CFrame = CFrame.new(state.safePosition, state.safePosition + look) end)
state.rescueUntil = now + SETTLE_TIME end end
if state.safeCFrame and (position.Y < VOID_Y or position.Y > SKY_Y) then pcall(function()
V.AssemblyLinearVelocity = Vector3.zero
V.AssemblyAngularVelocity = Vector3.zero
V.CFrame = state.safeCFrame end)
state.rescueUntil = now + SETTLE_TIME
pcall(function()
g:RequestStreamAroundAsync(state.safeCFrame.Position) end) end
local humanoidState = cY:GetState()
if cY.PlatformStand
or humanoidState == Enum.HumanoidStateType.Physics
or humanoidState == Enum.HumanoidStateType.Ragdoll
or humanoidState == Enum.HumanoidStateType.FallingDown then pcall(function()
cY.PlatformStand = false
cY:ChangeState(Enum.HumanoidStateType.GettingUp) end) end
if cY.Health <= HEAL_THRESHOLD or (now < state.invincibleUntil and cY.Health < (cY.MaxHealth or 100)) then heal(cY) end end)) end
local API = {}
API.Start = start
API.Stop = stop
API.IsEnabled = function()
return state.enabled end
API.IsBusy = function()
return state.enabled and os.clock() < state.rescueUntil end
API.Suspend = function(seconds)
local duration = math.max(tonumber(seconds) or 0.85, 0)
state.suspendUntil = math.max(state.suspendUntil, os.clock() + duration)
state.rescueUntil = 0
setDeathBlocked(false) end
API.SetIntentionalMovement = function(enabled)
if enabled ~= true then API.Suspend(0.85) end end
API.Destroy = function()
stop()
if _G._CandyAntiVoid == API then _G._CandyAntiVoid = nil end
if _G.AdaptAntiVoid == API then _G.AdaptAntiVoid = nil end end
_G._CandyAntiVoid = API
_G.AdaptAntiVoid = API
_G._AdaptStartTpBatAntiVoid = start
_G._AdaptStopTpBatAntiVoid = stop
_G._AdaptSuspendAntiVoid = API.Suspend
_G._AdaptAntiVoidBusy = API.IsBusy end
local function gA()
local bz = g.Character
if not bz then return nil end
for o, a4 in ipairs(bz:GetChildren()) do if a4:IsA("Tool") and (a4.Name:lower():find("bat") or a4.Name:lower():find("slap")) then return a4 end end
local gB = g:FindFirstChild("Backpack")
if gB then for o, a4 in ipairs(gB:GetChildren()) do if a4:IsA("Tool") and (a4.Name:lower():find("bat") or a4.Name:lower():find("slap")) then return a4 end end end
return nil end
local function gC()
local V = g.Character and g.Character:FindFirstChild("HumanoidRootPart")
if not V then return nil end
local bB, gD = nil, math.huge
for o, aW in ipairs(a:GetPlayers()) do if aW ~= g and aW.Character then local gE = aW.Character:FindFirstChild("HumanoidRootPart")
local gF = aW.Character:FindFirstChildOfClass("Humanoid")
if gE and gF and gF.Health > 0 then local b2 = (gE.Position - V.Position).Magnitude
if b2 < gD then gD = b2
bB = gE end end end end
return bB end
_G._KuRuV3Prediction = setmetatable({}, { __mode = "k" })
_G._KuRuV3PredictedPoint = function(N, f3, gG)
local aR = time()
local gH = _G._KuRuV3Prediction[N]
local gI = N.AssemblyLinearVelocity
if gI.Magnitude > 95 then gI = gI.Unit * 95 end
if not gH then gH = { position = N.Position, velocity = gI, stamp = aR }
_G._KuRuV3Prediction[N] = gH end
local dS = math.clamp(aR - gH.stamp, 1 / 120, 0.2)
local gJ = (N.Position - gH.position) / dS
if gJ.Magnitude > 95 then gJ = gJ.Unit * 95 end
local gK = gH.velocity
local gL = gK:Lerp((gI + gJ) * 0.5, 0.42)
local gM = (gL - gK) / dS
if gM.Magnitude > 140 then gM = gM.Unit * 140 end
gH.position, gH.velocity, gH.stamp = N.Position, gL, aR
local gN = (N.Position - f3).Magnitude
local gO = math.clamp(0.075 + gN / 520 + gL.Magnitude / 1100, 0.075, gG or 0.19)
local gP = gL * gO + gM * gO * gO * 0.16
if gP.Magnitude > 8 then gP = gP.Unit * 8 end
return N.Position + gP end

-- BAT AIMBOT V1 — BloodHounds Bypass engine (integrated for CANDY BAT BYPASS mode)
-- Velocity chase @ 61 | seat = front + on top + body pull | auto swing
do
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer

local SPEED              = 61
local FRONT_LEAD         = 2.0
local FRONT_LEAD_CLOSE   = 1.25
local SEAT_Y             = 3.25
local SEAT_Y_CLOSE       = 2.85
local BODY_PULL          = 1.05
local CLOSE_DIST         = 9
local ACTIVATE_DISTANCE  = 14
local HIT_CONTACT        = 9.5
local SWING_COOLDOWN     = 0.04
local PREDICT_MIN        = 0.05
local PREDICT_MAX        = 0.16
local MAX_PREDICT        = 110
local ROT_YAW_GAIN       = 320
local ROT_PITCH_GAIN     = 300
local ROT_YAW_MAX        = 36
local ROT_PITCH_MAX      = 30
local PATH_LOOK          = 8
local LIVE_BLEND         = 0.55
local SAMPLE_LERP        = 0.48
local VERT_MATCH         = 0.82

local FLING_CLAMP        = 350
local FLING_HOLD_FRAMES  = 2
local SPOOF_VEL_ABS      = 200
local SPOOF_RATIO        = 0.40
local STANDOFF_DIST      = 2.8
local STANDOFF_HEIGHT    = 4.75
local BYPASS_STANDOFF    = false

local enabled            = false
local conn               = nil
local prevAutoRotate     = nil
local targetPlr          = nil
local lastTargetPos      = nil
local targetVelocity     = Vector3.zero
local smoothedVelocity   = Vector3.zero
local velocityHistory    = {}
local accelHistory       = {}
local previousDirection  = nil
local lastActivationTime = 0
local currentPing        = 0.1
local intendedVelocity   = Vector3.zero
local wasFlung           = false
local flingHoldLeft      = 0
local flingRecoveries    = 0

local function isBatTool(tool)
    if not tool or not tool:IsA("Tool") then return false end
    local n = tool.Name:lower()
    return n:find("bat", 1, true) ~= nil
        or n:find("slap", 1, true) ~= nil
end

local function findBat()
    local char = LP.Character
    if not char then return nil end
    local eq = char:FindFirstChildOfClass("Tool")
    if eq and isBatTool(eq) then return eq end
    local bp = LP:FindFirstChildOfClass("Backpack")
    if bp then
        for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") and isBatTool(t) then return t end
        end
    end
    return nil
end

local function selectTarget(root)
    if targetPlr and targetPlr.Parent and targetPlr.Character then
        local r = targetPlr.Character:FindFirstChild("HumanoidRootPart")
        local h = targetPlr.Character:FindFirstChildOfClass("Humanoid")
        if r and h and h.Health > 0 then
            return targetPlr, r
        end
    end
    local bestPlr, bestRoot, bestD = nil, nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local r = p.Character:FindFirstChild("HumanoidRootPart")
            local h = p.Character:FindFirstChildOfClass("Humanoid")
            if r and h and h.Health > 0 then
                local d = (root.Position - r.Position).Magnitude
                if d < bestD then
                    bestD, bestPlr, bestRoot = d, p, r
                end
            end
        end
    end
    targetPlr = bestPlr
    return bestPlr, bestRoot
end

local function push(hist, v, maxn)
    table.insert(hist, v)
    if #hist > maxn then table.remove(hist, 1) end
end

local function avg(hist)
    if #hist == 0 then return Vector3.zero end
    local t = Vector3.zero
    for _, v in ipairs(hist) do t = t + v end
    return t / #hist
end

local function samplePing()
    local ok, v = pcall(function()
        return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    if ok and type(v) == "number" then
        currentPing = math.clamp(v / 1000, 0.03, 0.28)
    end
end

local function stop()
    enabled = false
    if conn then pcall(function() conn:Disconnect() end); conn = nil end
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if hum and prevAutoRotate ~= nil then
        hum.AutoRotate = prevAutoRotate
    end
    prevAutoRotate = nil
    if root then
        root.AssemblyAngularVelocity = Vector3.zero
    end
    targetPlr = nil
    lastTargetPos = nil
    targetVelocity = Vector3.zero
    smoothedVelocity = Vector3.zero
    velocityHistory = {}
    accelHistory = {}
    previousDirection = nil
    intendedVelocity = Vector3.zero
    wasFlung = false
    flingHoldLeft = 0
end

local function start()
    if conn then return end
    local char = LP.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or humanoid.Health <= 0 then
        return
    end

    enabled = true
    prevAutoRotate = humanoid.AutoRotate
    humanoid.AutoRotate = false

    local bat = findBat()
    if bat and bat.Parent ~= char and not char:FindFirstChildOfClass("Tool") then
        pcall(function() humanoid:EquipTool(bat) end)
    end

    conn = RunService.RenderStepped:Connect(function(dt)
        if not enabled then stop(); return end

        local currentChar = LP.Character
        local currentRoot = currentChar and currentChar:FindFirstChild("HumanoidRootPart")
        local currentHum  = currentChar and currentChar:FindFirstChildOfClass("Humanoid")
        if not currentRoot or not currentHum or currentHum.Health <= 0 then return end
        currentHum.AutoRotate = false
        root, humanoid = currentRoot, currentHum

        local equipped = currentChar:FindFirstChildOfClass("Tool")
        bat = (equipped and isBatTool(equipped)) and equipped or nil
        if not bat then
            bat = findBat()
            if bat and bat.Parent ~= currentChar then
                pcall(function() currentHum:EquipTool(bat) end)
                equipped = currentChar:FindFirstChildOfClass("Tool")
                bat = (equipped and isBatTool(equipped)) and equipped or nil
            end
        end

        local plr, targetRoot = selectTarget(root)
        if not targetRoot then
            root.AssemblyLinearVelocity = Vector3.new(
                root.AssemblyLinearVelocity.X * 0.7,
                root.AssemblyLinearVelocity.Y,
                root.AssemblyLinearVelocity.Z * 0.7
            )
            root.AssemblyAngularVelocity = Vector3.zero
            return
        end

        local now       = tick()
        local targetPos = targetRoot.Position
        local targetCF  = targetRoot.CFrame
        local liveDist  = (targetPos - root.Position).Magnitude
        local liveVel   = targetRoot.AssemblyLinearVelocity
        local safeDt    = math.max(dt, 1/240)

        local rawVel = liveVel
        if lastTargetPos then
            local measured = (targetPos - lastTargetPos) / safeDt
            if measured.Magnitude > MAX_PREDICT then
                measured = measured.Unit * MAX_PREDICT
            end

            local spoofed = false
            if liveVel.Magnitude > SPOOF_VEL_ABS then
                if measured.Magnitude < liveVel.Magnitude * SPOOF_RATIO then
                    spoofed = true
                end
            end
            if spoofed then
                rawVel = measured
            else
                rawVel = measured:Lerp(liveVel, LIVE_BLEND)
            end

            if rawVel.Magnitude > MAX_PREDICT then
                rawVel = rawVel.Unit * MAX_PREDICT
            end
            push(accelHistory, (rawVel - targetVelocity) / safeDt, 6)
            push(velocityHistory, rawVel, 12)
            targetVelocity = rawVel
            smoothedVelocity = smoothedVelocity:Lerp(rawVel, SAMPLE_LERP)
        else
            targetVelocity = liveVel
            smoothedVelocity = liveVel
        end
        lastTargetPos = targetPos

        local predictedVelocity = smoothedVelocity
        if #velocityHistory > 2 then
            predictedVelocity = avg(velocityHistory):Lerp(smoothedVelocity, 0.45)
        end

        local horizVel = Vector3.new(predictedVelocity.X, 0, predictedVelocity.Z)
        if horizVel.Magnitude > 2.5 then
            previousDirection = horizVel.Unit
        end

        local predT = math.clamp(horizVel.Magnitude / 125, PREDICT_MIN, PREDICT_MAX)
        predT = math.clamp(predT + currentPing * 0.5, PREDICT_MIN, PREDICT_MAX + 0.08)
        local accel = avg(accelHistory)
        local predicted = targetPos
            + predictedVelocity * predT
            + accel * 0.35 * (predT * predT * 0.5)

        local frontDir
        if horizVel.Magnitude > 2.0 then
            frontDir = horizVel.Unit
        else
            local look = Vector3.new(targetCF.LookVector.X, 0, targetCF.LookVector.Z)
            if look.Magnitude > 0.1 then
                frontDir = look.Unit
            else
                local to = Vector3.new(predicted.X - root.Position.X, 0, predicted.Z - root.Position.Z)
                frontDir = to.Magnitude > 0.1 and to.Unit or Vector3.new(0, 0, -1)
            end
        end

        local seat
        if BYPASS_STANDOFF then
            local aimPoint = predicted + frontDir * FRONT_LEAD + Vector3.new(0, SEAT_Y, 0)
            local toAim = aimPoint - root.Position
            local unit = toAim.Magnitude > 0.01 and toAim.Unit or Vector3.zero
            seat = aimPoint - unit * STANDOFF_DIST + Vector3.new(0, STANDOFF_HEIGHT, 0)
        else
            local close    = liveDist < CLOSE_DIST
            local frontLead = close and FRONT_LEAD_CLOSE or FRONT_LEAD
            local seatY     = close and SEAT_Y_CLOSE     or SEAT_Y
            local toBody    = Vector3.new(predicted.X - root.Position.X, 0, predicted.Z - root.Position.Z)
            local bodyPull  = toBody.Magnitude > 0.1 and toBody.Unit * BODY_PULL or Vector3.zero
            seat = predicted + frontDir * frontLead + bodyPull + Vector3.new(0, seatY, 0)
        end

        local chaseDelta = seat - root.Position
        local chaseFlat  = Vector3.new(chaseDelta.X, 0, chaseDelta.Z)

        local faceDelta
        if horizVel.Magnitude > 2.5 then
            faceDelta = (predicted + frontDir * PATH_LOOK + Vector3.new(0, 1.2, 0)) - root.Position
        else
            faceDelta = chaseDelta
        end
        local faceFlat = Vector3.new(faceDelta.X, 0, faceDelta.Z)
        if faceFlat.Magnitude > 0.08 then
            local yawError = (math.deg(math.atan2(-faceFlat.X, -faceFlat.Z)) - root.Orientation.Y + 180) % 360 - 180
            local pitchError = (math.deg(math.atan2(faceDelta.Y, math.max(faceFlat.Magnitude, 0.01))) - root.Orientation.X + 180) % 360 - 180
            local yaw   = math.clamp(math.rad(yawError)   * ROT_YAW_GAIN,   -ROT_YAW_MAX,   ROT_YAW_MAX)
            local pitch = math.clamp(math.rad(pitchError) * ROT_PITCH_GAIN, -ROT_PITCH_MAX, ROT_PITCH_MAX)
            local facingYaw = math.rad(root.Orientation.Y)
            local facing    = Vector3.new(math.cos(facingYaw), 0, -math.sin(facingYaw))
            root.AssemblyAngularVelocity = Vector3.new(0, yaw, 0) + facing * pitch
        else
            root.AssemblyAngularVelocity = Vector3.zero
        end

        local matchVel = horizVel
        if matchVel.Magnitude > SPEED then matchVel = matchVel.Unit * SPEED end
        local toward
        if chaseFlat.Magnitude > 0.2 then
            toward = chaseFlat.Unit * SPEED
        else
            toward = frontDir * SPEED
        end
        local horizontal = toward:Lerp(matchVel, 0.32)
        if horizontal.Magnitude > 0.05 then
            if chaseFlat.Magnitude > 0.2 then
                horizontal = horizontal.Unit * SPEED
            elseif horizontal.Magnitude > SPEED then
                horizontal = horizontal.Unit * SPEED
            end
        end

        local verticalY
        if math.abs(chaseDelta.Y) > 0.12 then
            verticalY = math.clamp(math.sign(chaseDelta.Y) * SPEED + predictedVelocity.Y * VERT_MATCH, -SPEED, SPEED)
        else
            verticalY = predictedVelocity.Y * VERT_MATCH - 1.2
        end

        intendedVelocity = Vector3.new(horizontal.X, verticalY, horizontal.Z)
        root.AssemblyLinearVelocity = intendedVelocity

        if chaseFlat.Magnitude > 0.3 then
            pcall(function() humanoid:Move(chaseFlat.Unit, false) end)
        end

        if bat and bat.Parent == currentChar and liveDist <= ACTIVATE_DISTANCE
            and (now - lastActivationTime) >= SWING_COOLDOWN then
            pcall(function() bat:Activate() end)
            pcall(function()
                for _, d in ipairs(bat:GetDescendants()) do
                    if d:IsA("RemoteEvent") then
                        pcall(function() d:FireServer() end)
                        break
                    end
                end
            end)
            lastActivationTime = now
        end

        local curVel   = root.AssemblyLinearVelocity
        local horizMag = math.sqrt(curVel.X * curVel.X + curVel.Z * curVel.Z)

        if horizMag > FLING_CLAMP then
            root.AssemblyLinearVelocity = intendedVelocity
            root.AssemblyAngularVelocity = Vector3.zero
            wasFlung = true
            flingHoldLeft = FLING_HOLD_FRAMES
            flingRecoveries = flingRecoveries + 1
        elseif wasFlung then
            if flingHoldLeft > 0 then
                root.AssemblyLinearVelocity = intendedVelocity
                flingHoldLeft = flingHoldLeft - 1
            else
                wasFlung = false
            end
        end

        _G._aimbotTarget = targetRoot
        _G._aimbotTargetPlr = plr
    end)
end

task.spawn(function()
    while true do
        pcall(samplePing)
        task.wait(0.5)
    end
end)

LP.CharacterAdded:Connect(function()
    if enabled then
        local old = enabled
        stop()
        task.wait(0.5)
        if old then start() end
    end
end)

_G.BatAimbotV1 = {
    start    = start,
    stop     = stop,
    toggle   = function() if enabled then stop() else start() end return enabled end,
    isEnabled = function() return enabled end,
    setBypass = function(on)
        BYPASS_STANDOFF = on == true
        return BYPASS_STANDOFF
    end,
    isBypass  = function() return BYPASS_STANDOFF end,
    getRecoveries = function() return flingRecoveries end,
    resetRecoveries = function() flingRecoveries = 0 end,
}
end

local AIMBOT_ATTACHMENT_NAME = "CandyAimbotMoveAttachment"
local AIMBOT_MOVER_NAME = "CandyAimbotMoveVelocity"
local AIMBOT_MIN_FORCE = 1000000
local AIMBOT_MAX_FORCE = 50000000
local function gQ0(V)
local mover = V and V:FindFirstChild(AIMBOT_MOVER_NAME)
if mover and mover:IsA("LinearVelocity") then mover:Destroy() end
local attachment = V and V:FindFirstChild(AIMBOT_ATTACHMENT_NAME)
if attachment and attachment:IsA("Attachment") then attachment:Destroy() end end
_G._CandyClearAimbotMover = function()
local bz = g.Character
gQ0(bz and bz:FindFirstChild("HumanoidRootPart")) end
local function gQ1(V)
local mover = V:FindFirstChild(AIMBOT_MOVER_NAME)
if mover and not mover:IsA("LinearVelocity") then mover:Destroy()
mover = nil end
local attachment = V:FindFirstChild(AIMBOT_ATTACHMENT_NAME)
if attachment and not attachment:IsA("Attachment") then attachment:Destroy()
attachment = nil end
if not attachment then attachment = Instance.new("Attachment")
attachment.Name = AIMBOT_ATTACHMENT_NAME
attachment.Parent = V end
if not mover then mover = Instance.new("LinearVelocity")
mover.Name = AIMBOT_MOVER_NAME
mover.Attachment0 = attachment
mover.RelativeTo = Enum.ActuatorRelativeTo.World
mover.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
mover.ForceLimitsEnabled = true
mover.ForceLimitMode = Enum.ForceLimitMode.PerAxis
mover.VectorVelocity = V.AssemblyLinearVelocity
mover.Parent = V end
return mover end
local function gQ2(V, desired, speed, deltaTime)
local mover = gQ1(V)
local force = math.clamp( V.AssemblyMass * math.max((tonumber(speed) or 0) * 220, 6000), AIMBOT_MIN_FORCE, AIMBOT_MAX_FORCE )
mover.Enabled = true
mover.MaxAxesForce = Vector3.new(force, force, force)
local blend = 1 - math.exp(-math.max(deltaTime or (1 / 60), 0) * 26)
mover.VectorVelocity = mover.VectorVelocity:Lerp(desired, blend) end
local ZBAT_SPEED = 56
local ZBAT_VERT_SPEED = 52
local ZBAT_DIST = -2.8
local ZBAT_HEIGHT = 4.75
local ZBAT_VERT_OFFSET = 1
local ZBAT_TURN_SPEED = 285
local ZBAT_MAX_TURN_RATE = 28
local function aimbotUsesNewLoop()
return a1.antiMode ~= true end
local function aimbotGateBlocked()
return _G._CandySafeGateBlocked ~= nil and _G._CandySafeGateBlocked() == true end
local function gQ()
_G._AdaptTPMirrorEnabled = true
if ad.aimbot then ad.aimbot:Disconnect()
ad.aimbot = nil end
if ad.aimbotNew then ad.aimbotNew:Disconnect()
ad.aimbotNew = nil end
_G._adaptBatPred = {}
_G._AdaptNormalAimbot = _G._AdaptNormalAimbot or { target = nil, swingCooldown = false }
local aimbotState = _G._AdaptNormalAimbot
aimbotState.target = nil
aimbotState.swingCooldown = false
aimbotState.equipped = false
ad.aimbotNewEquipped = false
ad.aimbotSwingCooldown = false
local hum0 = g.Character and g.Character:FindFirstChildOfClass("Humanoid")
if hum0 then hum0.AutoRotate = false end
-- CANDY BAT BYPASS uses BatAimbotV1 (BloodHounds engine)
if a1.antiMode then
pcall(function()
if _G.BatAimbotV1 and _G.BatAimbotV1.stop then _G.BatAimbotV1.stop() end
end)
pcall(function()
if _G.BatAimbotV1 and _G.BatAimbotV1.start then _G.BatAimbotV1.start() end
end)
return
end

ad.aimbot = d.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
if not a1.aimbot or aimbotUsesNewLoop() then return end
if aimbotGateBlocked() then pcall(_G._CandyClearAimbotMover)
return end
local bz = g.Character
if not bz then return end
local V = bz:FindFirstChild("HumanoidRootPart")
if not V then return end
local cY = bz:FindFirstChildOfClass("Humanoid")
if not cY then return end
local gR = bz:FindFirstChildOfClass("Tool") or gA()
if gR and gR.Parent ~= bz then pcall(function()
cY:EquipTool(gR) end) end
local N = gC()
aimbotState.target = N
if not N then return end
cY.AutoRotate = false
local gS = N.AssemblyLinearVelocity or Vector3.zero
local hb = V.Position
local hc = N.Position
local hd = hc + gS * 0.14 + N.CFrame.LookVector * 0.3
local h4 = hd - hb
if h4.Magnitude < 0.01 then return end
local gW = Vector3.new(h4.X, 0, h4.Z)
if gW.Magnitude < 0.01 then return end
gW = gW.Unit
local he = ai()
local hf = hc.Y + 3.7
local hg = (hf - hb.Y) * 19.5 + gS.Y * 0.8
if cY.FloorMaterial ~= Enum.Material.Air then hg = math.max(hg, 13) end
hg = math.clamp(hg, -70, 110)
V.AssemblyLinearVelocity = V.AssemblyLinearVelocity:Lerp(Vector3.new(gW.X * he, hg, gW.Z * he), 0.8)
local hj = math.clamp(gS.Magnitude / 150, 0.05, 0.2)
local hk = hc + gS * hj
if (hk - hb).Magnitude > 0.1 then local hm = CFrame.lookAt(hb, hk)
local hn = V.CFrame:Inverse() * hm
local ho, hp, hq = hn:ToEulerAnglesXYZ()
V.AssemblyAngularVelocity = V.CFrame:VectorToWorldSpace(Vector3.new(
math.clamp(ho, -2.5, 2.5) * 42,
math.clamp(hp, -2.5, 2.5) * 42,
math.clamp(hq, -2.5, 2.5) * 42)) end
if a1.swing and gR and gR.Parent == bz and not aimbotState.swingCooldown then aimbotState.swingCooldown = true
pcall(function()
gR:Activate() end)
task.delay(0.08, function()
if _G._AdaptNormalAimbot == aimbotState then aimbotState.swingCooldown = false end end) end end))
local roseTarget = nil
local roseLastScan = 0
ad.aimbotNew = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
if not a1.aimbot then return end
if aimbotGateBlocked() then pcall(_G._CandyClearAimbotMover)
return end
local bz = g.Character
local V = bz and bz:FindFirstChild("HumanoidRootPart")
local cY = bz and bz:FindFirstChildOfClass("Humanoid")
if not bz or not V or not cY or cY.Health <= 0 then return end
if not bz:FindFirstChildOfClass("Tool") then local gR = gA()
if gR then pcall(function() cY:EquipTool(gR) end) end end
local now = time()
if now - roseLastScan > 0.1 or not roseTarget or not roseTarget.Parent then
roseLastScan = now
roseTarget = gC()
else
local targetHum = roseTarget.Parent and roseTarget.Parent:FindFirstChildOfClass("Humanoid")
if not targetHum or targetHum.Health <= 0 then roseTarget = nil end end
aimbotState.target = roseTarget
local N = roseTarget
if not N then cY.AutoRotate = true
V.AssemblyAngularVelocity = Vector3.zero
return end
cY.AutoRotate = false
local targetVel = N.AssemblyLinearVelocity
local myPos = V.Position
local targetPos = N.Position
local predictPos = targetPos + targetVel * 0.14 + N.CFrame.LookVector * 0.3
local direction = predictPos - myPos
local flatDir = Vector3.new(direction.X, 0, direction.Z)
if flatDir.Magnitude > 0.01 then flatDir = flatDir.Unit else flatDir = Vector3.new(0, 0, 1) end
local chaseSpeed = ai()
local desiredHeight = targetPos.Y + 3.7
local yVel = (desiredHeight - myPos.Y) * 19.5 + targetVel.Y * 0.8
if cY.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 13) end
yVel = math.clamp(yVel, -70, 110)
local desiredVel = Vector3.new(flatDir.X * chaseSpeed, yVel, flatDir.Z * chaseSpeed)
V.AssemblyLinearVelocity = V.AssemblyLinearVelocity:Lerp(desiredVel, 0.8)
local predictTime = math.clamp(targetVel.Magnitude / 150, 0.05, 0.2)
local predictedPos = targetPos + targetVel * predictTime
if (predictedPos - myPos).Magnitude > 0.1 then
local goalCF = CFrame.lookAt(myPos, predictedPos)
local diffCF = V.CFrame:Inverse() * goalCF
local rx, ry, rz = diffCF:ToEulerAnglesXYZ()
rx = math.clamp(rx, -2.5, 2.5)
ry = math.clamp(ry, -2.5, 2.5)
rz = math.clamp(rz, -2.5, 2.5)
V.AssemblyAngularVelocity = V.CFrame:VectorToWorldSpace(Vector3.new(rx * 42, ry * 42, rz * 42)) end
local gR = bz:FindFirstChildOfClass("Tool") or gA()
if a1.swing and gR and gR.Parent == bz and not aimbotState.swingCooldown then
aimbotState.swingCooldown = true
pcall(function() gR:Activate() end)
task.delay(0.08, function()
if _G._AdaptNormalAimbot == aimbotState then aimbotState.swingCooldown = false end end) end end))
end
local function hr()
_G._AdaptTPMirrorEnabled = false
pcall(function()
if _G.BatAimbotV1 and _G.BatAimbotV1.stop then _G.BatAimbotV1.stop() end
end)

if ad.aimbot then ad.aimbot:Disconnect()
ad.aimbot = nil end
if ad.aimbotNew then ad.aimbotNew:Disconnect()
ad.aimbotNew = nil end
if _G._AdaptNormalAimbot then _G._AdaptNormalAimbot.target = nil
_G._AdaptNormalAimbot.swingCooldown = false
_G._AdaptNormalAimbot.equipped = false end
ad.aimbotNewEquipped = false
ad.aimbotSwingCooldown = false
local dv = g.Character
if not dv then return end
local O = dv:FindFirstChild("HumanoidRootPart")
local hs = dv:FindFirstChildOfClass("Humanoid")
if hs then hs.AutoRotate = true
hs.PlatformStand = false
pcall(function()
hs:Move(Vector3.zero, false) end)
pcall(function()
hs:ChangeState(Enum.HumanoidStateType.Running) end) end
if O then gQ0(O)
O.Anchored = false
O.AssemblyLinearVelocity = Vector3.zero
O.AssemblyAngularVelocity = Vector3.zero
if sethiddenproperty then pcall(sethiddenproperty, O, "PhysicsRepRootPart", nil) end
local ht = O.CFrame
local gV = ht.LookVector
local hu = Vector3.new(gV.X, 0, gV.Z)
if hu.Magnitude < 0.01 then hu = Vector3.new(0, 0, -1) else hu = hu.Unit end
O.CFrame = CFrame.lookAt(ht.Position, ht.Position + hu)
O.AssemblyLinearVelocity = Vector3.zero
O.AssemblyAngularVelocity = Vector3.zero end
task.spawn(function()
for aC = 1, 12 do task.wait(0.05)
local bx = g.Character
if not bx then return end
local hv = bx:FindFirstChild("HumanoidRootPart")
local hw = bx:FindFirstChildOfClass("Humanoid")
if hw then hw.AutoRotate = true
hw.PlatformStand = false end
if hv then hv.AssemblyAngularVelocity = Vector3.zero end end end) end
local hx = false
local function hy(hz)
if not ((a1.desync and a1.desyncSwing) or (a1.aimbot and a1.swing)) then return end
if hx then return end
hx = true
pcall(function()
local gR = hz or gA()
if gR then gR:Activate()
local hA = gR:FindFirstChildWhichIsA("RemoteEvent")
if hA then hA:FireServer() end end end)
task.delay(a1.desyncSwingDelay or 0.08, function()
hx = false end) end
local hB = {}
local hC = false
local function hD(bA)
if hC then return end
if not a1.aimbot then return end
hC = true
task.spawn(function()
if _G._RaVeTpDownTo then _G._RaVeTpDownTo(_G._AdaptTpDownFullY or -7.00) end
task.wait(0.08)
hC = false end) end
local function hF(N, bA)
if hC then return end
local hG = N.Position.Y
local bs = hB[N]
if not bs then hB[N] = { prevY = hG }
return end
local hH = bs.prevY - hG
bs.prevY = hG
if hH >= 3 then hD(bA) end end
d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
if not _G._AdaptTPMirrorEnabled or not a1.aimbot then if next(hB) then hB = {} end
return end
if _G._CandySafeGateBlocked and _G._CandySafeGateBlocked() then if next(hB) then hB = {} end
return end
local bz = g.Character
if not bz then return end
local bA = bz:FindFirstChild("HumanoidRootPart")
if not bA then return end
for o, hI in ipairs(a:GetPlayers()) do if hI ~= g and hI.Character then local N = hI.Character:FindFirstChild("HumanoidRootPart")
local cK = hI.Character:FindFirstChildOfClass("Humanoid")
if N and cK and cK.Health > 0 then local hJ = N.Position.X - bA.Position.X
local hK = N.Position.Z - bA.Position.Z
if hJ * hJ + hK * hK <= 64 then hF(N, bA) else hB[N] = nil end end end end end))
_G._AdaptTpBatMode = _G._AdaptTpBatMode or "HIGH PING"
_G._AdaptTpBatSource = "VIOLETTE_TP_BAT_V3_DESYNC"
local hS = {}
hS.collide = {}
hS.noclip = function(bz)
if not bz then return end
for o, a4 in ipairs(bz:GetDescendants()) do if a4:IsA("BasePart") and a4.CanCollide then if hS.collide[a4] == nil then hS.collide[a4] = true end
a4.CanCollide = false end end end
hS.reclip = function()
for a4, bv in pairs(hS.collide) do pcall(function()
if a4 and a4.Parent then a4.CanCollide = bv end end) end
hS.collide = {} end
hS.stopAnims = function(cY)
if not cY then return end
local hW = cY:FindFirstChildOfClass("Animator")
if not hW then return end
pcall(function()
local hX = hW:GetPlayingAnimationTracks()
for hZ = #hX, 1, -1 do hX[hZ]:Stop() end end) end
hS.bat = function(cY)
local bz = g.Character
if not bz then return nil end
local gR = bz:FindFirstChild("Bat")
if gR then return gR end
local hM = g:FindFirstChild("Backpack")
if hM then gR = hM:FindFirstChild("Bat")
if gR then if cY then pcall(function()
cY:EquipTool(gR) end) else pcall(function()
gR.Parent = bz end) end
return gR end end
return gA() end
hS.hit = function(gR)
if not gR then return end
pcall(function()
gR:Activate() end) end
hS.ragdolled = function(cY)
if not cY then return false end
if cY.PlatformStand then return true end
local st = cY:GetState()
return st == Enum.HumanoidStateType.Physics
or st == Enum.HumanoidStateType.Ragdoll
or st == Enum.HumanoidStateType.FallingDown end
hS.target = function()
local bz = g.Character
if not bz then return nil end
local bA = bz:FindFirstChild("HumanoidRootPart")
if not bA then return nil end
local N, hN = nil, math.huge
for o, hI in ipairs(a:GetPlayers()) do if hI ~= g and hI.Character then local hO = hI.Character:FindFirstChild("HumanoidRootPart")
if hO then local gN = (hO.Position - bA.Position).Magnitude
if gN < hN then N, hN = hO, gN end end end end
return N end
local function tpBatSwing(useFunction)
local bz = g.Character
if not bz then return end
local cY = bz:FindFirstChildOfClass("Humanoid")
if not cY then return end
if _G._AdaptTpBatHitCooldown then return end
_G._AdaptTpBatHitCooldown = true
pcall(function()
local gR = bz:FindFirstChild("Bat") or gA()
if gR then if gR.Parent ~= bz then pcall(function()
cY:EquipTool(gR) end) end
if gR.Parent == bz then pcall(function()
gR:Activate() end) end
local hA = gR:FindFirstChildWhichIsA("RemoteEvent")
if hA then pcall(function()
hA:FireServer() end) end
if useFunction then local hAf = gR:FindFirstChildWhichIsA("RemoteFunction")
if hAf then pcall(function()
hAf:InvokeServer() end) end end end end)
task.delay(a1.desyncSwingDelay or 0.08, function()
_G._AdaptTpBatHitCooldown = false end) end
local function hL()
local hitWatch = nil
local hitOffDone = false
_G._AdaptTPMirrorEnabled = false
_G._AdaptTpBatActive = true
_G._AdaptTpBatSwingCooldown = false
_G._AdaptTpBatHitCooldown = false
hB = {}
if ad.desync then ad.desync:Disconnect()
ad.desync = nil end
if ad.desyncLowPing then ad.desyncLowPing:Disconnect()
ad.desyncLowPing = nil end
pcall(_G._AdaptStartTpBatAntiVoid)
local function watchHitOff(N)
if not a1.desyncOffAfterHit or hitOffDone then return end
local tHum = N and N.Parent and N.Parent:FindFirstChildOfClass("Humanoid")
if tHum and (not hitWatch or hitWatch.hum ~= tHum) then hitWatch = { hum = tHum, health = tHum.Health, ragdolled = hS.ragdolled(tHum), expires = os.clock() + 2.5 } end end
local function resolveHitOff()
if not a1.desyncOffAfterHit or hitOffDone or not hitWatch then return false end
local tHum = hitWatch.hum
if not tHum or not tHum.Parent or os.clock() > hitWatch.expires then hitWatch = nil
return false end
local landed = false
if tHum.Health < hitWatch.health - 0.01 then landed = true end
if not landed and not hitWatch.ragdolled and hS.ragdolled(tHum) then landed = true end
if not landed then return false end
hitOffDone = true
hitWatch = nil
a1.desync = false
a1.desyncSwing = false
task.defer(function()
if _G._AdaptTpBatForceOff then pcall(_G._AdaptTpBatForceOff) end end)
return true end
ad.desync = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
if not a1.desync then return end
if _G._CandySafeGateBlocked and _G._CandySafeGateBlocked() then return end
if _G._AdaptAntiVoidBusy and _G._AdaptAntiVoidBusy() then return end
local bz = g.Character
if not bz then return end
local bA = bz:FindFirstChild("HumanoidRootPart")
local cY = bz:FindFirstChildOfClass("Humanoid")
if not bA or not cY then return end
if a1.desyncSwing and _G._AdaptTpBatMode ~= "HIGH PING" and not _G._AdaptTpBatSwingCooldown then _G._AdaptTpBatSwingCooldown = true
local sb = gA()
if sb then if sb.Parent ~= bz then pcall(function()
cY:EquipTool(sb) end) end
if sb.Parent == bz then pcall(function()
sb:Activate() end) end end
task.delay(a1.desyncSwingDelay or 0.08, function()
_G._AdaptTpBatSwingCooldown = false end) end
local N = hS.target()
if not N then hS.noclip(bz)
return end
if _G._AdaptTpBatMode == "HIGH PING" then if (bA.Position - N.Position).Magnitude > 100 then hS.noclip(bz)
return end
if sethiddenproperty then pcall(sethiddenproperty, bA, "PhysicsRepRootPart", N) end
local hP = N.Position + Vector3.new(0, 0.9, 0)
if (bA.Position - hP).Magnitude > (a1.desyncTpDist or 8) then pcall(function()
bA.AssemblyLinearVelocity = Vector3.zero
bA.AssemblyAngularVelocity = Vector3.zero
bA.CFrame = CFrame.new(hP)
bA.AssemblyLinearVelocity = Vector3.zero
bA.AssemblyAngularVelocity = Vector3.zero end) end
if not a1.desyncNoCam then local hQ = workspace.CurrentCamera
if hQ then hQ.CFrame = CFrame.new(hQ.CFrame.Position, N.Position) end end
watchHitOff(N)
if a1.desyncSwing then tpBatSwing(false) end else
if sethiddenproperty then pcall(sethiddenproperty, bA, "PhysicsRepRootPart", N) end
local hP = N.Position + Vector3.new(0, 0.9, 0)
if (bA.Position - hP).Magnitude > 5 then bA.CFrame = CFrame.new(hP) end
if not a1.desyncNoCam then local hQ = workspace.CurrentCamera
if hQ then hQ.CFrame = CFrame.new(hQ.CFrame.Position, N.Position) end end
watchHitOff(N)
if a1.desyncSwing then tpBatSwing(true) end end
if resolveHitOff() then return end
hS.noclip(bz) end))
ad.desyncLowPing = d.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
if not a1.desync or _G._AdaptTpBatMode == "HIGH PING" then return end
if _G._CandySafeGateBlocked and _G._CandySafeGateBlocked() then return end
if _G._AdaptAntiVoidBusy and _G._AdaptAntiVoidBusy() then return end
local bz = g.Character
if not bz then return end
local bA = bz:FindFirstChild("HumanoidRootPart")
local cY = bz:FindFirstChildOfClass("Humanoid")
if not bA or not cY then return end
local N = hS.target()
if not N then return end
if not a1.desyncNoCam then local hQ = workspace.CurrentCamera
if hQ then hQ.CFrame = CFrame.new(hQ.CFrame.Position, N.Position) end end
watchHitOff(N)
if a1.desyncSwing then tpBatSwing(true) end
resolveHitOff() end)) end
local function hR()
_G._AdaptTpBatActive = false
pcall(_G._AdaptStopTpBatAntiVoid)
if ad.desync then ad.desync:Disconnect()
ad.desync = nil end
if ad.desyncLowPing then ad.desyncLowPing:Disconnect()
ad.desyncLowPing = nil end
hx = false
hB = {}
hC = false
_G._AdaptTpBatHitCooldown = false
_G._AdaptTpBatSwingCooldown = false
pcall(hS.reclip)
local bz = g.Character
local bA = bz and bz:FindFirstChild("HumanoidRootPart")
local cY = bz and bz:FindFirstChildOfClass("Humanoid")
if bA then if sethiddenproperty then pcall(sethiddenproperty, bA, "PhysicsRepRootPart", nil) end
pcall(function()
bA.AssemblyLinearVelocity = Vector3.zero
bA.AssemblyAngularVelocity = Vector3.zero end) end
if cY then cY.AutoRotate = true
cY.PlatformStand = false
pcall(function()
cY:ChangeState(Enum.HumanoidStateType.GettingUp) end) end end
ag = "JUMP"
local i1, i2 = 0.18, 155
local function i3()
if aa.active then return end
aa.active = true
_G._RaVeDropToken = (_G._RaVeDropToken or 0) + 1
local dropToken = _G._RaVeDropToken
local bz = g.Character
local V = bz and bz:FindFirstChild("HumanoidRootPart")
if not bz or not V then aa.active = false
return end
local rayParams = _G._RaVeDropRayParams
if not rayParams then rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.RespectCanCollide = true
_G._RaVeDropRayParams = rayParams end
rayParams.FilterDescendantsInstances = { bz }
local initialFloor = workspace:Raycast(V.Position + Vector3.new(0, 0.35, 0), Vector3.new(0, -2000, 0), rayParams)
if not initialFloor then aa.active = false
return end
local savedRotation = V.CFrame.Rotation
local savedX, savedZ = V.Position.X, V.Position.Z
local startedAt = tick()
local i5
i5 = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
local O = bz and bz:FindFirstChild("HumanoidRootPart")
local dF = bz and bz:FindFirstChildOfClass("Humanoid")
if dropToken ~= _G._RaVeDropToken or not O or not dF or dF.Health <= 0 then i5:Disconnect()
aa.active = false
return end
if tick() - startedAt >= i1 then i5:Disconnect()
rayParams.FilterDescendantsInstances = { bz }
local rayResult = workspace:Raycast(O.Position + Vector3.new(0, 0.35, 0), Vector3.new(0, -2000, 0), rayParams)
local surface = rayResult or initialFloor
if surface then local offset = dF.HipHeight + (O.Size.Y * 0.5) + 0.20
O.CFrame = CFrame.new(savedX, surface.Position.Y + offset, savedZ) * savedRotation
O.AssemblyLinearVelocity = Vector3.zero
O.AssemblyAngularVelocity = Vector3.zero end
aa.active = false
return end
O.AssemblyLinearVelocity = Vector3.new(0, i2, 0) end)) end
local i9 = {}
local function ia()
if aa.active then return end
aa.active = true
local ib = d.Stepped:Connect(LPH_NO_VIRTUALIZE(function()
if not aa.active then return end
for o, aW in ipairs(a:GetPlayers()) do if aW ~= g and aW.Character then for o, bT in ipairs(aW.Character:GetChildren()) do if bT:IsA("BasePart") then bT.CanCollide = false end end end end end))
table.insert(i9, ib)
local ic = coroutine.create(function()
while aa.active do d.Heartbeat:Wait()
local dv = g.Character
local V = dv and dv:FindFirstChild("HumanoidRootPart")
if not V then break end
local id = V.Velocity
V.Velocity = id * 10000 + Vector3.new(0, 10000, 0)
d.RenderStepped:Wait()
if V and V.Parent then V.Velocity = id end
d.Stepped:Wait()
if V and V.Parent then V.Velocity = id + Vector3.new(0, 0.1, 0) end end end)
table.insert(i9, ic)
coroutine.resume(ic)
task.delay(0.1, function()
aa.active = false
for o, dv in ipairs(i9) do if typeof(dv) == "RBXScriptConnection" then pcall(function()
dv:Disconnect() end) elseif type(dv) == "thread" then pcall(coroutine.close, dv) end end
i9 = {} end) end
local function ie()
local ig = ae and ae.enabled == true
if ig then ae.enabled = false end
task.delay(0.35, function()
if ig and ae then ae.enabled = true end end)
if ag == "STAND" then ia() else i3() end
local N = gC()
if N and (a1.desync or a1.aimbot) then task.spawn(function()
task.wait(0.06)
local dv = g.Character
if not dv then return end
local O = dv:FindFirstChild("HumanoidRootPart")
if not O then return end
O.AssemblyAngularVelocity = Vector3.zero
O.CFrame = CFrame.new(N.Position + Vector3.new(0, 0.9, 0))
O.AssemblyLinearVelocity = Vector3.new(0, -200, 0)
O.AssemblyAngularVelocity = Vector3.zero
hy()
task.wait(0.08)
hy() end) end end
af = "half"
local iH, iI do local batApi = { Enabled = false, Connection = nil, }
if _G.VX7BatCounter and type(_G.VX7BatCounter.Stop) == "function" then pcall(_G.VX7BatCounter.Stop) end
_G._VezyBatCounterOn = false
local batDebounce = false
local batLastTrigger = 0
local BAT_TRIGGER_COOLDOWN = 0.1
local BAT_NAMES = { "Bat", "Slap", "Iron Slap", "Gold Slap", "Diamond Slap", "Emerald Slap", "Ruby Slap", "Dark Matter Slap", "Flame Slap", "Nuclear Slap", "Galaxy Slap", "Glitched Slap", }
local function batFind()
local bz = g.Character
if not bz then return nil end
local hM = g:FindFirstChildOfClass("Backpack")
for o, cS in ipairs(BAT_NAMES) do local ha = bz:FindFirstChild(cS) or (hM and hM:FindFirstChild(cS))
if ha then return ha end end
for o, ha in ipairs(bz:GetChildren()) do if ha:IsA("Tool") and ha.Name:lower():find("bat") then return ha end end
if hM then for o, ha in ipairs(hM:GetChildren()) do if ha:IsA("Tool") and ha.Name:lower():find("bat") then return ha end end end
return nil end
local function batNearest(gS)
local ii, ij = nil, math.huge
for o, ik in ipairs(a:GetPlayers()) do if ik ~= g and ik.Character then local il = ik.Character:FindFirstChild("HumanoidRootPart")
local im = ik.Character:FindFirstChildOfClass("Humanoid")
if il and im and im.Health > 0 then local gN = (il.Position - gS).Magnitude
if gN < ij then ij = gN
ii = ik end end end end
return ii end
local function batTrigger()
if not batApi.Enabled or batDebounce then return end
local gT = os.clock()
if gT - batLastTrigger < BAT_TRIGGER_COOLDOWN then return end
batDebounce = true
batLastTrigger = gT
task.spawn(function()
local bz = g.Character
local V = bz and bz:FindFirstChild("HumanoidRootPart")
local cY = bz and bz:FindFirstChildOfClass("Humanoid")
if not bz or not V or not cY then batDebounce = false
return end
local ik = batNearest(V.Position)
if not ik then batDebounce = false
return end
local ha = batFind()
if ha then if ha.Parent ~= bz then pcall(function()
cY:EquipTool(ha) end) end
task.wait(0.02) end
bz = g.Character
V = bz and bz:FindFirstChild("HumanoidRootPart")
cY = bz and bz:FindFirstChildOfClass("Humanoid")
local iq = ik.Character
local il = iq and iq:FindFirstChild("HumanoidRootPart")
if not bz or not V or not cY or not il then batDebounce = false
return end
cY.AutoRotate = false
local cm = il.Position
local ix = Vector3.new(cm.X, V.Position.Y, cm.Z)
if (ix - V.Position).Magnitude > 0.001 then pcall(function()
V.RotVelocity = Vector3.zero
V.AssemblyAngularVelocity = Vector3.zero
V.CFrame = CFrame.lookAt(V.Position, ix) end) end
task.wait(0.03)
local gR = batFind()
if gR and gR.Parent == bz then pcall(function()
gR:Activate()
local ir = gR:FindFirstChildWhichIsA("RemoteEvent")
if ir then ir:FireServer() end end) end
task.wait(0.2)
if V and V.Parent then V.RotVelocity = Vector3.zero
V.AssemblyAngularVelocity = Vector3.zero end
if cY and cY.Parent then cY.AutoRotate = true end
batDebounce = false end) end
function batApi.Start()
batApi.Enabled = true
if batApi.Connection then return end
local iu = false
batApi.Connection = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
if not batApi.Enabled then iu = false
return end
local bz = g.Character
local cY = bz and bz:FindFirstChildOfClass("Humanoid")
if not cY then iu = false
return end
local iv = cY:GetState() == Enum.HumanoidStateType.Physics
if iv and not iu and not batDebounce then batTrigger() end
iu = iv end)) end
function batApi.Stop()
batApi.Enabled = false
batDebounce = false
if batApi.Connection then batApi.Connection:Disconnect()
batApi.Connection = nil end end
function batApi.SetEnabled(iw)
if iw then batApi.Start() else batApi.Stop() end end
iH = function()
_G._VezyBatCounterOn = true
batApi.Start() end
iI = function()
_G._VezyBatCounterOn = false
batApi.Stop() end
_G.VX7BatCounter = batApi end
local iU, iV do local medApi = { Enabled = false, Cooldown = 25, MinimumStoneParts = 3, }
if _G.VX7MedusaCounter and type(_G.VX7MedusaCounter.Destroy) == "function" then pcall(_G.VX7MedusaCounter.Destroy) end
local medLastUsed = 0
local medDebounce = false
local medFireGuard = 0
local medCharConn
local medConns = {}
fD = false
local function medDisconnectAll()
for o, dv in ipairs(medConns) do pcall(function()
dv:Disconnect() end) end
medConns = {} end
local function medIsStoned(bz, medMin)
if not bz then return false end
local medNeed = medMin or medApi.MinimumStoneParts
local medCount = 0
for o, bT in ipairs(bz:GetDescendants()) do if bT:IsA("BasePart") and bT.Anchored and bT.Transparency == 1 then medCount += 1
if medCount >= medNeed then return true end end end
return false end
local function medIsTool(ha)
if not ha:IsA("Tool") then return false end
local iQ = ha.Name:lower()
return iQ:find("medusa") ~= nil or iQ:find("head") ~= nil or iQ:find("stone") ~= nil end
local function medFind()
local bz = g.Character
if not bz then return nil end
for o, ha in ipairs(bz:GetChildren()) do if medIsTool(ha) then return ha end end
local gB = g:FindFirstChild("Backpack")
if gB then for o, ha in ipairs(gB:GetChildren()) do if medIsTool(ha) then return ha end end end
return nil end
local function medUse()
if medDebounce then return false end
if os.clock() - medLastUsed < medApi.Cooldown then return false end
local bz = g.Character
if not bz then return false end
medDebounce = true
local iS = medFind()
if not iS then medDebounce = false
return false end
if iS.Parent ~= bz then local dF = bz:FindFirstChildOfClass("Humanoid")
if dF then dF:EquipTool(iS) end end
local medFired = pcall(function()
iS:Activate() end)
medLastUsed = os.clock()
medDebounce = false
return medFired end
local function medWatch(bT)
return bT:GetPropertyChangedSignal("Anchored"):Connect(function()
if not bT.Anchored or bT.Transparency ~= 1 then return end
if not fD then return end
local bz = g.Character
if not bz or not bT:IsDescendantOf(bz) then return end
if os.clock() - medFireGuard < 1 then return end
if not medIsStoned(bz) then return end
medFireGuard = os.clock()
medUse() end) end
local function medSetup(bz)
medDisconnectAll()
if not bz or not fD then return end
for o, bT in ipairs(bz:GetDescendants()) do if bT:IsA("BasePart") then table.insert(medConns, medWatch(bT)) end end
table.insert( medConns, bz.DescendantAdded:Connect(LPH_NO_VIRTUALIZE(function(bT)
if bT:IsA("BasePart") and fD then table.insert(medConns, medWatch(bT)) end end)) ) end
iU = function()
fD = true
medApi.Enabled = true
medSetup(g.Character) end
iV = function()
fD = false
medApi.Enabled = false
medDisconnectAll()
medDebounce = false end
function medApi.SetEnabled(medOn)
if medOn == true then iU() else iV() end
return medApi.Enabled end
function medApi.SetCooldown(medSeconds)
local medValue = tonumber(medSeconds)
if medValue and medValue >= 0 then medApi.Cooldown = medValue end
return medApi.Cooldown end
function medApi.IsStoned()
return medIsStoned(g.Character) end
function medApi.UseNow()
return medUse() end
function medApi.Destroy()
iV()
if medCharConn then medCharConn:Disconnect()
medCharConn = nil end
if _G.VX7MedusaCounter == medApi then _G.VX7MedusaCounter = nil end end
medCharConn = g.CharacterAdded:Connect(function(bz)
if fD then task.defer(medSetup, bz) end end)
_G.VX7MedusaCounter = medApi end
_G._AdaptTpDownFullY = tonumber(_G._AdaptTpDownFullY) or -7.00
_G._AdaptTpDownHalfY = tonumber(_G._AdaptTpDownHalfY) or -3.50
local function iW(iY)
pcall(function()
local dv = g.Character
if not dv then return end
local bA = dv:FindFirstChild("HumanoidRootPart")
if not bA then return end
bA.CFrame = CFrame.new(bA.Position.X, iY, bA.Position.Z)
* CFrame.Angles(0, select(2, bA.CFrame:ToEulerAnglesYXZ()), 0)
bA.AssemblyLinearVelocity = Vector3.zero end) end
_G._RaVeTpDownTo = iW
local function _runTPDownOld()
pcall(function()
local dv = g.Character
if not dv then return end
local bA = dv:FindFirstChild("HumanoidRootPart")
if not bA then return end
local hum = dv:FindFirstChildOfClass("Humanoid")
if not hum then return end
local rp = RaycastParams.new()
rp.FilterDescendantsInstances = { dv }
rp.FilterType = Enum.RaycastFilterType.Exclude
local hit = workspace:Raycast(bA.Position, Vector3.new(0, -500, 0), rp)
if hit then bA.AssemblyLinearVelocity = Vector3.zero
bA.AssemblyAngularVelocity = Vector3.zero
local hh = hum.HipHeight or 2
local hy = bA.Size.Y / 2
bA.CFrame = CFrame.new(hit.Position.X, hit.Position.Y + hh + hy + 0.1, hit.Position.Z)
bA.AssemblyLinearVelocity = Vector3.zero end end) end
local function _runTPDownNew()
iW(_G._AdaptTpDownFullY or -7.00) end
_G._RaVeRunTPDownV1 = _runTPDownOld
_G._RaVeRunTPDownV2 = _runTPDownNew
local function i_()
if af == "full" then _runTPDownNew() else _runTPDownOld() end end
_G._RaVeRunTPDown = i_
ae = { enabled = false, height = 15 }
local j0
local function j1()
if j0 then j0:Disconnect() end
j0 = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
if not ae.enabled then return end
local bz = g.Character
if not bz then return end
if not (_G._CandyIsCarrying and _G._CandyIsCarrying(bz)) then return end
local V = bz:FindFirstChild("HumanoidRootPart")
if not V then return end
local i6 = RaycastParams.new()
i6.FilterDescendantsInstances = { bz }
i6.FilterType = Enum.RaycastFilterType.Exclude
local f2 = workspace:Raycast(V.Position, Vector3.new(0, -2000, 0), i6)
if not f2 then return end
if V.Position.Y - f2.Position.Y > ae.height then i_() end end)) end
local function j2()
if j0 then j0:Disconnect()
j0 = nil end end
(function()
local j3 = game:GetService("Players")
local j4 = game:GetService("RunService")
local j5 = game:GetService("Workspace")
local j6 = j3.LocalPlayer
_G._AdaptESPColor = _G._RaVeThemeColor("esp")
local j7 = _G._AdaptESPColor
_G._AdaptESPEnabled = false
if _G._AdaptESPShowHeader == nil then _G._AdaptESPShowHeader = true end
_G._AdaptESPShowTracer = false
_G._AdaptESPShowBox = false
if type(_G._AdaptESPBoxFill) ~= "number" then _G._AdaptESPBoxFill = 0.72 end
local j8 = {}
for o, V in ipairs(al) do for o, an in ipairs({ "CandyESPVisual", "CandyESPTracerUnderlay", "AdaptESP_TracerUnderlay" }) do local P = V:FindFirstChild(an)
if P then P:Destroy() end end end
local j9 = Instance.new("ScreenGui")
j9.Name = "CandyESPVisual"
j9.ResetOnSpawn = false
j9.IgnoreGuiInset = true
j9.DisplayOrder = -1000
j9.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
-- keep the ESP layers out of PlayerGui (the game can scan it); use the protected container
local espHost = nil
pcall(function() if type(gethui) == "function" then espHost = gethui() end end)
if not espHost then pcall(function() espHost = game:GetService("CoreGui") end) end
local function mountEspGui(gui)
if espHost then pcall(function() gui.Parent = espHost end) end
if not gui.Parent then gui.Parent = i end end
mountEspGui(j9)
local ja = i:FindFirstChild("CandyESPTracerUnderlay") or i:FindFirstChild("AdaptESP_TracerUnderlay")
if ja then ja:Destroy() end
local jb = Instance.new("ScreenGui")
jb.Name = "CandyESPTracerUnderlay"
jb.ResetOnSpawn = false
jb.IgnoreGuiInset = true
jb.DisplayOrder = -1100
jb.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
mountEspGui(jb)
local function jc(hI, bz)
if not bz then return end
local f8 = bz:FindFirstChild("CandyESPHighlight") or bz:FindFirstChild("AdaptESP_HL")
if f8 then f8:Destroy() end
local jd = _G._AdaptESPColor or j7
local je = Instance.new("Highlight")
je.Name = "CandyESPHighlight"
je.FillColor = jd
je.OutlineColor = jd
je.FillTransparency = 0.4
je.OutlineTransparency = 1
je.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
je.Enabled = _G._AdaptESPEnabled
je.Adornee = bz
je.Parent = bz
return je end
local function jf(hI)
local jd = _G._AdaptESPColor or j7
local jg = Instance.new("Frame", j9)
jg.Name = "ESP_BOX_" .. hI.Name
jg.BackgroundColor3 = jd
jg.BackgroundTransparency = _G._AdaptESPBoxFill or 0.72
jg.BorderSizePixel = 0
jg.Visible = false
jg.ZIndex = 9999
local jh = Instance.new("UIStroke", jg)
jh.Color = jd
jh.Thickness = 1.6
jh.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
jh.Enabled = _G._AdaptESPShowBox
local ji = Instance.new("Frame", jb)
ji.Name = "ESP_TRACER_" .. hI.Name
ji.AnchorPoint = Vector2.new(0.5, 0.5)
ji.BackgroundColor3 = jd
ji.BackgroundTransparency = 0.05
ji.BorderSizePixel = 0
ji.Visible = false
ji.ZIndex = 1
local jj = Instance.new("TextLabel", j9)
jj.Name = "ESP_DIRECTION_" .. hI.Name
jj.AnchorPoint = Vector2.new(0.5, 0.5)
jj.Size = UDim2.fromOffset(24, 24)
jj.BackgroundTransparency = 1
jj.Text = "\u{25B2}"
jj.TextColor3 = jd
jj.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
jj.TextStrokeTransparency = 0.1
jj.Font = Enum.Font.GothamBlack
jj.TextSize = 21
jj.Visible = false
jj.ZIndex = 10002
local jk = Instance.new("Frame", j9)
jk.Name = "Header"
jk.AnchorPoint = Vector2.new(0.5, 0.5)
jk.Position = UDim2.new(0, 0, 0, 0)
jk.Size = UDim2.new(0, 200, 0, 26)
jk.BackgroundTransparency = 1
jk.ZIndex = 10000
local jl = Instance.new("TextLabel", jk)
jl.Size = UDim2.new(1, 0, 1, 0)
jl.BackgroundTransparency = 1
jl.Text = "Speed: 0"
jl.TextColor3 = jd
jl.FontFace = w
jl.TextSize = 19
jl.TextStrokeTransparency = 0
jl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
jl.ZIndex = 10001
jl.TextColor3 = Color3.fromRGB(255, 255, 255)
local jlg = Instance.new("UIGradient", jl)
jlg.Name = "SpeedGradient"
local J = _G._RaVeGetThemePalette()
jlg.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, J.pale), ColorSequenceKeypoint.new(0.5, J.accent), ColorSequenceKeypoint.new(1, J.accent2), })
return jg, jl, ji, jk, jj end
local function jm(jn)
_G._AdaptESPColor = jn
j7 = jn
for o, b2 in pairs(j8) do if b2.box then b2.box.BackgroundColor3 = jn
local d9 = b2.box:FindFirstChildOfClass("UIStroke")
if d9 then d9.Color = jn end end
if b2.tracer then b2.tracer.BackgroundColor3 = jn end
if b2.offscreen then b2.offscreen.TextColor3 = jn end
if b2.speedLbl then b2.speedLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
local jlg = b2.speedLbl:FindFirstChild("SpeedGradient")
if jlg then local J = _G._RaVeGetThemePalette()
jlg.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, J.pale), ColorSequenceKeypoint.new(0.5, J.accent), ColorSequenceKeypoint.new(1, J.accent2), }) end end
if b2.hl then b2.hl.FillColor = jn
b2.hl.OutlineColor = jn end end end
_G._AdaptRefreshESPColor = jm
local function jo(hI)
if hI == j6 then return end
if j8[hI] then return end
local jg, jl, ji, jk, jj = jf(hI)
local b2 = { box = jg, speedLbl = jl, tracer = ji, header = jk, offscreen = jj, hl = nil }
j8[hI] = b2
if hI.Character then b2.hl = jc(hI, hI.Character) end
b2.charConn = hI.CharacterAdded:Connect(function(bz)
task.wait(0.4)
b2.hl = jc(hI, bz) end) end
local function jp(hI)
local b2 = j8[hI]
if not b2 then return end
if b2.charConn then pcall(function()
b2.charConn:Disconnect() end) end
if b2.box then pcall(function()
b2.box:Destroy() end) end
if b2.tracer then pcall(function()
b2.tracer:Destroy() end) end
if b2.offscreen then pcall(function()
b2.offscreen:Destroy() end) end
if b2.hl then pcall(function()
b2.hl:Destroy() end) end
j8[hI] = nil end
j3.PlayerAdded:Connect(function(aW)
jo(aW) end)
j3.PlayerRemoving:Connect(jp)
task.spawn(function()
while task.wait(2) do for o, aW in ipairs(j3:GetPlayers()) do if aW ~= j6 then if not j8[aW] then pcall(jo, aW) else local b2 = j8[aW]
local bz = aW.Character
if bz and (not b2.hl or b2.hl.Parent ~= bz) then pcall(function()
if b2.hl then b2.hl:Destroy() end end)
b2.hl = jc(aW, bz) end end end end end end)
j4.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
local jq = _G._RaVeThemeColor("esp")
if j7 ~= jq then jm(jq) end
local eh = j5.CurrentCamera
if not eh then return end
local jr = eh.ViewportSize
local js, jt
local ju = j6.Character
local jv = ju and ju:FindFirstChild("HumanoidRootPart")
if jv then local jw = jv.Position + Vector3.new(0, -0.5, 0)
local jx = eh:WorldToViewportPoint(jw)
if jx.Z > 0 then js = math.clamp(jx.X, 10, jr.X - 10)
jt = math.clamp(jx.Y, 10, jr.Y - 10) end end
if not js then js = jr.X / 2
jt = jr.Y * 0.85 end
for hI, b2 in pairs(j8) do local bz = hI.Character
local bA = bz and bz:FindFirstChild("HumanoidRootPart")
local cY = bz and bz:FindFirstChildOfClass("Humanoid")
if not bA or not cY or cY.Health <= 0 then b2.box.Visible = false
b2.tracer.Visible = false
b2.offscreen.Visible = false else local jy = bA.Position + Vector3.new(0, 3.2, 0)
local jz = bA.Position + Vector3.new(0, -3.0, 0)
local jA = eh:WorldToViewportPoint(jy)
local jB = eh:WorldToViewportPoint(jz)
if jA.Z > 0 then local jC = math.abs(jB.Y - jA.Y)
local jD = jC * 0.55
local jE = (jA.X + jB.X) / 2
local jF = (jA.Y + jB.Y) / 2
b2.box.Position = UDim2.new(0, jE - jD / 2, 0, jF - jC / 2)
b2.box.Size = UDim2.new(0, jD, 0, jC)
b2.box.Visible = _G._AdaptESPShowBox
b2.header.Position = UDim2.new(0, jE, 0, jF - jC / 2 - 6)
local jG, jH = jE, jF
local hJ, jI = jG - js, jH - jt
local jJ = math.sqrt(hJ * hJ + jI * jI)
b2.tracer.Position = UDim2.new(0, (js + jG) / 2, 0, (jt + jH) / 2)
b2.tracer.Size = UDim2.new(0, jJ, 0, 1)
b2.tracer.Rotation = math.deg(math.atan2(jI, hJ))
b2.tracer.Visible = _G._AdaptESPShowTracer
b2.offscreen.Visible = false
b2.speedLbl.Text = string.format("Speed: %.1f", bA.AssemblyLinearVelocity.Magnitude)
b2.header.Visible = _G._AdaptESPShowHeader else b2.box.Visible = false
b2.header.Visible = false
local jK = eh:WorldToViewportPoint(bA.Position)
local jL, jM = jr.X * 0.5, jr.Y * 0.5
local jN, jO = jK.X, jK.Y
if jK.Z <= 0 then jN = jr.X - jN
jO = jr.Y - jO end
local hJ, jI = jN - jL, jO - jM
if math.abs(hJ) < 0.001 and math.abs(jI) < 0.001 then jI = -1 end
local jP = 30
local jQ = (jL - jP) / math.max(math.abs(hJ), 0.001)
local jR = (jM - jP) / math.max(math.abs(jI), 0.001)
local jS = math.min(jQ, jR)
local jT = jL + hJ * jS
local jU = jM + jI * jS
local jV, jW = jT - js, jU - jt
local jJ = math.sqrt(jV * jV + jW * jW)
b2.tracer.Position = UDim2.fromOffset((js + jT) * 0.5, (jt + jU) * 0.5)
b2.tracer.Size = UDim2.fromOffset(jJ, 1)
b2.tracer.Rotation = math.deg(math.atan2(jW, jV))
b2.tracer.Visible = _G._AdaptESPShowTracer
b2.offscreen.Position = UDim2.fromOffset(jT, jU)
b2.offscreen.Rotation = math.deg(math.atan2(jI, hJ)) + 90
b2.offscreen.Visible = false end end end end))
_G._AdaptESPSetEnabled = function(dm)
_G._AdaptESPEnabled = dm and true or false
if _G._AdaptESPEnabled then for o, aW in ipairs(j3:GetPlayers()) do if aW ~= j6 and not j8[aW] then jo(aW) end end end
for o, b2 in pairs(j8) do if b2.hl then b2.hl.Enabled = _G._AdaptESPEnabled end end end
_G._AdaptESPSetShowHeader = function(dm)
_G._AdaptESPShowHeader = dm and true or false end
_G._AdaptESPSetShowTracer = function(dm)
_G._AdaptESPShowTracer = dm and true or false end
_G._AdaptESPSetShowBox = function(dm)
_G._AdaptESPShowBox = dm and true or false
for o, b2 in pairs(j8) do local jX = b2.box and b2.box:FindFirstChildOfClass("UIStroke")
if jX then jX.Enabled = _G._AdaptESPShowBox end end end
_G._AdaptESPSetEnabled(false) end)()
local function jY(jZ)
local j_, k0 = {}, { {} }
local k1 = k0[1]
for aC = 1, jZ do local a4 = {}
table.insert(k1, a4)
k1 = a4 end
local k2 = math.min(499999 / (jZ + 2), 1500)
for aC = 1, k2 do table.insert(j_, k0) end
pcall(function()
game:GetService("RobloxReplicatedStorage").SetPlayerBlockList:FireServer(j_) end) end
NUL = function()
ab.active = true
ab.thread = task.spawn(function()
while ab.active do pcall(function()
game:GetService("NetworkClient"):SetOutgoingKBPSLimit(math.huge) end)
jY(ab.packets or 270)
task.wait(ab.delay or 0.25) end end) end
NUL = function()
ab.active = false
if ab.thread then pcall(function()
task.cancel(ab.thread) end)
ab.thread = nil end end
fK()
_G._RaVeBootReady = false
_G._RaVeRevealPending = false
_G._RaVeUIRevealed = false
_G._RaVeIntroPlaying = false
if not _G._RaVeSkipIntro then pcall(_G._RaVePlayIntroSong, _G._RaVeIntroSong or "Song 1", false)
pcall(_G._RaVeShowCardIntro)
_G._RaVeIntroPlaying = _G._RaVeCardIntroGui ~= nil end
task.spawn(function()
task.wait(0.35)
if _G._AdaptAnimPack and _G._AdaptAnimPack ~= "Off" then pcall(_G._RaVeRestoreAnimPack) end end)
local hI = g do local function k9(cS, ka)
local H = a8.on[cS]
if type(H) == "boolean" then return H end
return ka == true end
local kb = k9("Unwalk", _G._adaptLoadedUnwalk)
local kc = k9("Try Hard Animation", _G._adaptLoadedTryHard)
if _G._AdaptAnimPack and _G._AdaptAnimPack ~= "Off" then kb, kc = false, false elseif kb then kc = false end
if not kb then pcall(_G._AdaptStopUnwalk) elseif _G._AdaptUnwalk then _G._AdaptUnwalk.enabled = true end
if not kc then pcall(_G._AdaptStopTryHard) elseif _G._AdaptTryHard then _G._AdaptTryHard.enabled = true end
a8.on["Unwalk"] = kb
a8.on["Try Hard Animation"] = kc
_G._adaptLoadedUnwalk = kb
_G._adaptLoadedTryHard = kc
if kb or kc then task.spawn(function()
local bz = g.Character or g.CharacterAdded:Wait()
for o = 1, 80 do bz = g.Character or bz
if bz and bz:FindFirstChild("Animate") and bz:FindFirstChildOfClass("Humanoid") then break end
task.wait(0.1) end
task.wait(0.4)
if kb then pcall(_G._AdaptStartUnwalk) elseif kc then pcall(_G._AdaptApplyTryHard) end end) end end
_G._KuRuIdentityMode = "PLAYER"
local function kd(cS, ke)
local a6 = a8.on[cS]
if type(a6) == "boolean" then return a6 end
return ke or false end
local kf = false
_G._VlSave1 = a7
a7 = function()
if _G._RaVeSettingsReset then return false end
if kf then return end
kf = true
task.defer(function()
kf = false
if _G._RaVeSettingsReset then return end
pcall(_G._VlSave1) end)
return true end
task.spawn(function()
while task.wait(8) do pcall(a7) end end)
local kg = (function()
local kh = _G._RaVeThemeColor("bg")
local ki = _G._RaVeThemeColor("card")
local kj = _G._RaVeThemeColor("hover")
local kk = _G._RaVeThemeColor("line")
local kl = Color3.fromRGB(238, 238, 238)
local km = _G._RaVeThemeColor("dim")
local kn = _G._RaVeThemeColor("gradTop")
local ko = {}
local kp = 0
local function kq(i8)
local aP = (math.sin((i8 or 0) * math.pi * 2) + 1) * 0.5
local J = _G._RaVeGetThemePalette()
return J.accent:Lerp(J.pale, aP * 0.4) end
local function kr(e3, ks, kt, aT)
table.insert(ko, { inst = e3, prop = ks, cond = kt, wave = aT ~= false }) end
local function ku()
local J = _G._RaVeGetThemePalette()
return ColorSequence.new({ ColorSequenceKeypoint.new(0, J.shade), ColorSequenceKeypoint.new(0.48, J.accent2), ColorSequenceKeypoint.new(1, J.dark), }) end
local function kv(kw, kx, ky)
local kz = Instance.new(kw)
for a5, a6 in pairs(kx or {}) do kz[a5] = a6 end
for o, dv in ipairs(ky or {}) do dv.Parent = kz end
return kz end
local function kA(O)
return kv("UICorner", { CornerRadius = UDim.new(0, O) }) end
local function kB(dv, a4, gE)
return kv( "UIStroke", { Color = dv, Thickness = a4 or 1, Transparency = gE or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border } ) end
local function kC(kz, kD, aW)
if typeof(kz) == "Instance" then c:Create(kz, kD, aW):Play() end end
local kE = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local kF = TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local kG = {}
function kG:CreateWindow(fM)
fM = fM or {}
local kH = fM.Sub or "discord.gg/candyduels  |   Executor"
local kI = fM.ToggleKey
if kI == nil then kI = Enum.KeyCode.RightShift end
local kJ, kK = 348, 540
local kL = s(_G._AdaptUIScale or 100)
local kM = l and UDim2.new(0, 8, 0.5, -kK * kL * 0.5) or UDim2.new(0, 22, 0.5, -kK / 2)
local kN = kv("ScreenGui", { Name = "CandyDuels", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling })
_G._RaVeMountScreenGuiOnTop(kN, 1000000)
local j_ = kv("Frame", { Parent = kN, Size = UDim2.fromOffset(kJ, kK), Position = kM, BackgroundColor3 = kh, BackgroundTransparency = 0.035, BorderSizePixel = 0, ClipsDescendants = true, Visible = false, }, { kA(18) })
local kO = { Gui = kN, Main = j_ }
kv("UIScale", { Parent = j_, Name = "CandyUIScale", Scale = kL })
kv("UIGradient", { Parent = j_, Name = "MainThemeGradient", Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, _G._RaVeThemeColor("gradTop")),
ColorSequenceKeypoint.new(0.5, _G._RaVeThemeColor("tab")), ColorSequenceKeypoint.new(1, _G._RaVeThemeColor("gradBottom")), }), })
if type(_G._AdaptMainPos) == "table" and #_G._AdaptMainPos == 4 then pcall(function()
j_.Position = UDim2.new(_G._AdaptMainPos[1], _G._AdaptMainPos[2], _G._AdaptMainPos[3], _G._AdaptMainPos[4]) end) end
local kP = kB(_G._RaVeThemeColor("accent"), 1.5, 1)
kP.Parent = j_
kP.Enabled = true
kP.Transparency = 0.18
local kQ = kv("UIGradient", { Parent = kP, Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, _G._RaVeThemeColor("accent")),
ColorSequenceKeypoint.new(1, _G._RaVeThemeColor("shade")), }), })
local kR = kv("ImageLabel", { Parent = j_, AnchorPoint = Vector2.new(0, 0), Size = UDim2.fromOffset(360, 360), Position = UDim2.new(0, -18, 0, 30), BackgroundTransparency = 1,
Image = "rbxassetid://108037416708175", ImageColor3 = _G._RaVeThemeColor("accent"), ImageTransparency = 0.93, ScaleType = Enum.ScaleType.Fit, ZIndex = 0, Visible = false, })
local kS = kv("ImageLabel", { Parent = j_, AnchorPoint = Vector2.new(0, 0), Size = UDim2.fromOffset(330, 330), Position = UDim2.new(0, -4, 0, 44), BackgroundTransparency = 1,
Image = "rbxassetid://108037416708175", ImageTransparency = 0.86, ScaleType = Enum.ScaleType.Fit, ZIndex = 0, Visible = false, })
local kT = kv("ImageLabel", { Parent = j_, AnchorPoint = Vector2.new(1, 1), Size = UDim2.fromOffset(360, 360), Position = UDim2.new(1, -2, 1, -30), BackgroundTransparency = 1,
Image = "rbxassetid://108037416708175", ImageColor3 = _G._RaVeThemeColor("accent"), ImageTransparency = 0.93, ScaleType = Enum.ScaleType.Fit, Rotation = 180, ZIndex = 0, Visible = false, })
local kU = kv("ImageLabel", { Parent = j_, AnchorPoint = Vector2.new(1, 1), Size = UDim2.fromOffset(330, 330), Position = UDim2.new(1, -2, 1, -44), BackgroundTransparency = 1,
Image = "rbxassetid://108037416708175", ImageTransparency = 0.86, ScaleType = Enum.ScaleType.Fit, Rotation = 180, ZIndex = 0, Visible = false, })
local jk = kv("Frame", { Parent = j_, Size = UDim2.new(1, 0, 0, 68), BackgroundTransparency = 1, Active = k, ZIndex = 2, })
local headerGlow = kv("Frame", { Parent = jk, Name = "HeaderGlow", Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = _G._RaVeThemeColor("accent"), BackgroundTransparency = 0.94, BorderSizePixel = 0, ZIndex = 1, }, { kA(12) })
kv("UIGradient", { Parent = headerGlow, Rotation = 0, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, _G._RaVeThemeColor("accent")), ColorSequenceKeypoint.new(0.45, _G._RaVeThemeColor("shade")), ColorSequenceKeypoint.new(1, _G._RaVeThemeColor("card")), }), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 0.8), }), })
local headerAccent = kv("Frame", { Parent = jk, Name = "HeaderAccent", Position = UDim2.fromOffset(16, 63), Size = UDim2.new(1, -32, 0, 2), BackgroundColor3 = _G._RaVeThemeColor("accent"), BackgroundTransparency = 0.18, BorderSizePixel = 0, ZIndex = 4, }, { kA(2) })
if k then pcall(function()
jk.InputSink = Enum.InputSink.All end) end
local kUi = kv("ImageLabel", { Parent = jk, Name = "HeaderPlayerIcon", Size = UDim2.fromOffset(38, 38), Position = UDim2.fromOffset(16, 15), BackgroundColor3 = Color3.fromRGB(8, 9, 11),
BorderSizePixel = 0, ScaleType = Enum.ScaleType.Crop, ZIndex = 3, }, { kA(19) })
kO._HeaderIconStroke = kB(_G._RaVeThemeColor("accent"), 1.5, 0.2)
kO._HeaderIconStroke.Parent = kUi
kO._HeaderPlayerIcon = kUi
task.spawn(function()
local az, aA = pcall(function()
return a:GetUserThumbnailAsync(g.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) end)
kUi.Image = az and aA or "" end)
local kVShadow = kv("TextLabel", { Parent = jk, Size = UDim2.new(1, -190, 0, 50), Position = UDim2.fromOffset(66, 13), BackgroundTransparency = 1, RichText = true,
Text = 'CANDY <font color="#000000">DUELS</font>', Font = Enum.Font.Fondamento, TextSize = 33, TextColor3 = Color3.fromRGB(0, 0, 0), TextTransparency = 0.15, TextStrokeColor3 = Color3.fromRGB(0, 0, 0), TextStrokeTransparency = 0.05,
TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 2, })
local kV = kv("TextLabel", { Parent = jk, Size = UDim2.new(1, -190, 0, 50), Position = UDim2.fromOffset(63, 9), BackgroundTransparency = 1, RichText = true,
Text = 'CANDY <font color="' .. _G._RaVeGetThemePalette().titleHex .. '">DUELS</font>', Font = Enum.Font.Fondamento, TextSize = 33, TextColor3 = Color3.fromRGB(255, 253, 247), TextStrokeColor3 = Color3.fromRGB(4, 4, 8), TextStrokeTransparency = 0.08,
TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center, ZIndex = 3, })
local kW = kv("UIGradient", { Parent = kV, Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(0.18, Color3.fromRGB(226, 229, 236)), ColorSequenceKeypoint.new(0.38, Color3.fromRGB(110, 116, 130)), ColorSequenceKeypoint.new(0.52, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(0.72, _G._RaVeThemeColor("pale")), ColorSequenceKeypoint.new(1, _G._RaVeThemeColor("accent")), }) })
local kX = kv("Frame", { Parent = j_, Size = UDim2.new(1, -32, 0, 1), Position = UDim2.fromOffset(16, 64), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, })
kv("UIGradient", { Parent = kX, Color = ku(), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 0.85), }), })
local function kY(kZ, aS, k_)
k_ = k_ or 26
local Q = kv("TextButton", { Parent = jk, Size = UDim2.fromOffset(k_, 26), Position = UDim2.new(1, aS, 0, 21), BackgroundColor3 = _G._RaVeThemeColor("control"), Text = kZ, Font = Enum.Font.GothamBold,
TextSize = k_ > 30 and 9 or 12, TextColor3 = kl, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 3, }, { kA(7), kB(kk, 1, 0.4) })
Q.MouseEnter:Connect(function()
kC(Q, kE, { BackgroundColor3 = _G._RaVeThemeColor("hover") }) end)
Q.MouseLeave:Connect(function()
kC(Q, kE, { BackgroundColor3 = _G._RaVeThemeColor("control") }) end)
return Q end
local l0 = kY("-", -34)
local l1 = k and kY(a9.locked and "LOCKED" or "UNLOCKED", -104, 64) or nil
local l2 = l1 and l1:FindFirstChildOfClass("UIStroke") or nil
local function l3(H, l4)
a9.locked = k and H == true or false
_G._CandyGuiLocked = a9.locked
if l1 then l1.Text = a9.locked and "LOCKED" or "UNLOCKED" end
if l2 then l2.Color = a9.locked and _G._RaVeGetThemePalette().accent or kk
l2.Transparency = a9.locked and 0.05 or 0.4 end
if kO._MobileLockToggle and kO._MobileLockToggle.SetVisual then kO._MobileLockToggle.SetVisual(a9.locked) end
if l4 ~= false then pcall(a7) end end
kO.SetLocked = l3
kO.GetLocked = function()
return a9.locked end
if l1 then l1.MouseButton1Click:Connect(function()
l3(not a9.locked) end) end
l3(a9.locked, false) do local aY, l5, l6, l7, l8
local l9 = k and game:GetService("ContextActionService") or nil
local la = "CandyMainGuiDrag_" .. tostring(g.UserId)
local function lb()
if l9 then pcall(function()
l9:UnbindAction(la) end) end end
local function lc()
if not l9 then return end
lb()
pcall(function()
l9:BindActionAtPriority(la, function(o, ld, le)
if aY and le == l8 and ld == Enum.UserInputState.Change then return Enum.ContextActionResult.Sink end
return Enum.ContextActionResult.Pass end, false, 10001, Enum.UserInputType.Touch) end) end
lb()
jk.InputBegan:Connect(function(l9)
local b1 = l9.UserInputType
if not _G._CandyGuiLocked and (b1 == Enum.UserInputType.MouseButton1 or b1 == Enum.UserInputType.Touch) then aY, l5, l6, l7, l8 = true, false, l9.Position, j_.Position, l9
if b1 == Enum.UserInputType.Touch then lc() end end end)
b.InputChanged:Connect(function(l9)
local b1 = l9.UserInputType
if aY and not _G._CandyGuiLocked and (b1 == Enum.UserInputType.MouseMovement or l9 == l8) then local b2 = l9.Position - l6
if math.abs(b2.X) >= 6 or math.abs(b2.Y) >= 6 then l5 = true
j_.Position = UDim2.new(l7.X.Scale, l7.X.Offset + b2.X, l7.Y.Scale, l7.Y.Offset + b2.Y) end end end)
b.InputEnded:Connect(function(l9)
if l9 == l8 or l9.UserInputType == Enum.UserInputType.MouseButton1 then if l9.UserInputType == Enum.UserInputType.Touch then lb() end
if aY and l5 then local la = j_.Position
_G._AdaptMainPos = { la.X.Scale, la.X.Offset, la.Y.Scale, la.Y.Offset }
pcall(a7) end
aY, l5, l8 = false, false, nil end end)
jk.AncestryChanged:Connect(function(o, ld)
if not ld then lb() end end) end
local lb = kv("ScrollingFrame", { Parent = j_, Name = "MainScroll", Size = UDim2.new(1, -26, 1, -86), Position = UDim2.fromOffset(13, 72), BackgroundTransparency = 1, BorderSizePixel = 0,
ScrollBarThickness = 2, ScrollBarImageColor3 = kq(0), ScrollBarImageTransparency = 0.12, VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar, CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y, }, { kv("UIListLayout", { Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder }),
kv("UIPadding", { PaddingRight = UDim.new(0, 7), PaddingBottom = UDim.new(0, 12) }), })
local xmasOn = false
local xmasSongEnabled = kd("Xmas Song", true)
local xmasCards = setmetatable({}, { __mode = "k" })
kO._CurrentContainer = lb do local lc = { "MAIN", "STEAL", "KEYS", "VISUALS", "SETTINGS" }
local ld, le = {}, {}
local lf = {}
local lg = "MAIN"
local lh = "TOP"
kO.RefreshScrollPages = function()
if lh ~= "SCROLL" then return end
for o, li in ipairs(lc) do local lj = ld[li]
if lj then local lk = (li == "MAIN" and 0 or 18) + 10
local ll = 0
for o, c7 in ipairs(lj:GetChildren()) do if c7:IsA("GuiObject") and c7.Visible then if ll > 0 then lk = lk + 7 end
lk = lk + c7.Size.Y.Offset
ll = ll + 1 end end
lj.Size = UDim2.new(1, 0, 0, lk) end end end
local lm = kv("Frame", { Parent = j_, Name = "PagedContent", BackgroundTransparency = 1, Position = UDim2.fromOffset(13, 110), Size = UDim2.new(1, -26, 1, -124), Visible = false, })
local lo = { ["1"] = "rbxassetid://94680144182829", ["2"] = "rbxassetid://93659744087262", ["3"] = "rbxassetid://115622428636678", ["4"] = "rbxassetid://127317395744414",
["5"] = "rbxassetid://138343989654861", }
local ln = tostring(_G._KuRuBackgroundSet or "1"):match("%d") or "1"
if not lo[ln] then ln = "1" end
_G._KuRuBackgroundSet = ln
_G._RaVeThemeSet = ln
local lp = kv("ImageLabel", { Parent = j_, Name = "GeneralBackground", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0.2, BorderSizePixel = 0,
Image = lo[ln], ImageTransparency = 0.32, ScaleType = Enum.ScaleType.Crop, Visible = true, ZIndex = 0, }, { kA(18) })
-- Xmas Mode decorates the interface without changing the user's selected theme.
local xmasDecor = kv("Frame", { Parent = jk, Name = "XmasDecorations", BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 5, Active = false })
local xmasColors = { Color3.fromRGB(247, 250, 255), Color3.fromRGB(164, 215, 255), Color3.fromRGB(232, 104, 130), Color3.fromRGB(255, 190, 207) }
for i = 1, 17 do
local bulb = kv("Frame", { Parent = xmasDecor, Name = "FestiveLight", Size = UDim2.fromOffset(6, 6),
Position = UDim2.new((i - 1) / 16, -3, 0, 2 + math.floor(3 * math.sin((i - 1) * math.pi / 4))),
BackgroundColor3 = xmasColors[(i - 1) % #xmasColors + 1], BorderSizePixel = 0, ZIndex = 6, Active = false }, { kA(3) })
end
for _, item in ipairs({ {"❄", 0, 7}, {"❄", 1, -21} }) do
kv("TextLabel", { Parent = xmasDecor, Size = UDim2.fromOffset(16, 16), Position = UDim2.new(item[2], item[3], 0, 45),
BackgroundTransparency = 1, Text = item[1], TextColor3 = Color3.fromRGB(246, 251, 255), TextStrokeColor3 = Color3.fromRGB(116, 167, 214), TextStrokeTransparency = 0.3,
Font = Enum.Font.GothamBold, TextSize = 15, ZIndex = 6, Active = false }) end
-- Xmas snow and edge accents are built once below, with the active window-sized layers.
local xmasSnowLayer = kv("Frame", { Parent = j_, Name = "XmasSnowfall", BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 3, Active = false })
local xmasSnowflakes = {}
local snowRandom = Random.new()
for i = 1, 36 do
local size = snowRandom:NextInteger(8, 12)
local flake = kv("TextLabel", { Parent = xmasSnowLayer, Name = "Snowflake", AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.fromOffset(size, size), Position = UDim2.fromScale(snowRandom:NextNumber(), snowRandom:NextNumber()),
BackgroundTransparency = 1, Text = "❄", TextColor3 = Color3.fromRGB(246, 251, 255),
TextTransparency = snowRandom:NextNumber(0.02, 0.16), TextStrokeColor3 = Color3.fromRGB(116, 167, 214), TextStrokeTransparency = 0.3, Font = Enum.Font.GothamBold, TextSize = size, ZIndex = 3, Active = false })
table.insert(xmasSnowflakes, { label = flake, x = snowRandom:NextNumber(), y = snowRandom:NextNumber(),
phase = snowRandom:NextNumber(0, math.pi * 2), drift = snowRandom:NextNumber(0.012, 0.03), speed = snowRandom:NextNumber(0.04, 0.08) })
end
task.spawn(function()
local last = os.clock()
while xmasSnowLayer.Parent do
local now = os.clock()
local dt = math.min(now - last, 0.05)
last = now
if xmasSnowLayer.Visible then
for _, snow in ipairs(xmasSnowflakes) do
snow.y = snow.y + snow.speed * dt
snow.x = snow.x + math.sin(now * 0.7 + snow.phase) * snow.drift * dt
if snow.y > 1.04 then snow.y = -0.04; snow.x = snowRandom:NextNumber() end
if snow.x < -0.04 then snow.x = 1.04 elseif snow.x > 1.04 then snow.x = -0.04 end
snow.label.Position = UDim2.fromScale(snow.x, snow.y)
end
end
task.wait(0.08)
end
end)
-- A slim garland and snowy border stay clear of the buttons and labels.
local xmasBorder = kv("Frame", { Parent = j_, Name = "XmasBorder", Position = UDim2.fromOffset(8, 8),
Size = UDim2.new(1, -16, 1, -16), BackgroundTransparency = 1, Visible = false, ZIndex = 4, Active = false, ClipsDescendants = true })
do
local edgeStroke = Instance.new("UIStroke")
edgeStroke.Name = "XmasEdgeStroke"
edgeStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
edgeStroke.Thickness = 1.25
edgeStroke.Transparency = 0.42
edgeStroke.Color = Color3.fromRGB(255, 120, 140)
edgeStroke.Parent = xmasBorder
local edgeCorner = Instance.new("UICorner")
edgeCorner.CornerRadius = UDim.new(0, 12)
edgeCorner.Parent = xmasBorder
end
for i = 1, 18 do
for _, side in ipairs({0, 1}) do
kv("Frame", { Parent = xmasBorder, Name = "BorderLight", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(4, 4),
Position = UDim2.new(side, 0, (i - 1) / 17, 0),
BackgroundColor3 = xmasColors[(i + side) % #xmasColors + 1], BorderSizePixel = 0, ZIndex = 5, Active = false }, { kA(2) })
end end
for i = 1, 13 do
kv("Frame", { Parent = xmasBorder, Name = "BottomLight", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(4, 4),
Position = UDim2.new((i - 1) / 12, 0, 1, 0), BackgroundColor3 = xmasColors[(i - 1) % #xmasColors + 1],
BorderSizePixel = 0, ZIndex = 5, Active = false }, { kA(2) }) end
for _, spec in ipairs({ {"❄", 0, 8}, {"✦", 0.25, 0}, {"❄", 0.5, 0}, {"✦", 0.75, 0}, {"❄", 1, -24} }) do
kv("TextLabel", { Parent = xmasBorder, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(12, 12),
Position = UDim2.new(spec[2], spec[3], 1, 0), BackgroundTransparency = 1,
Text = spec[1], TextColor3 = Color3.fromRGB(235, 250, 255), TextStrokeTransparency = 0.3,
Font = Enum.Font.GothamBold, TextSize = 14, ZIndex = 5, Active = false }) end
kO.SetXmasMode = function(enabled)
xmasOn = enabled == true
a8.on["Xmas Mode"] = xmasOn
if _G._RaVeSetXmasSong then pcall(_G._RaVeSetXmasSong, xmasOn and xmasSongEnabled) end
xmasBorder.Visible = xmasOn
xmasDecor.Visible = xmasOn
xmasSnowLayer.Visible = xmasOn
-- make window body see-through so the background image is actually visible
pcall(function()
j_.BackgroundTransparency = xmasOn and 1 or 0.035
end)
pcall(function()
if lb then lb.BackgroundTransparency = xmasOn and 1 or 1 end
end)
pcall(function()
if jk and jk:IsA("GuiObject") then
-- keep header readable
end
end)
for card, original in pairs(xmasCards) do
if card.Parent then
card.BackgroundTransparency = xmasOn and 0.72 or original
end
end
if xmasOn then
lp.BackgroundTransparency = 1
lp.ImageTransparency = 0
lp.ImageColor3 = Color3.new(1, 1, 1)
lp.ScaleType = Enum.ScaleType.Crop
lp.Position = UDim2.fromOffset(0, 0)
lp.Size = UDim2.fromScale(1, 1)
lp.Visible = true
lp.ZIndex = 0
-- apply cached/custom asset (downloads once if needed)
lp.Image = ""
if type(_G._RaVeXmasBgAsset) == "string" and #_G._RaVeXmasBgAsset > 0 then
lp.Image = _G._RaVeXmasBgAsset
end
if _G._RaVeApplyXmasBackgroundTo then
pcall(_G._RaVeApplyXmasBackgroundTo, lp)
else
task.spawn(function()
local a = _G._RaVeGetXmasBackground and _G._RaVeGetXmasBackground()
if type(a) == "string" and #a > 0 and xmasOn then
lp.Image = a
end
end)
end
else
lp.Image = lo[ln]
lp.ImageTransparency = 0.32
lp.BackgroundTransparency = 0.2
lp.ScaleType = Enum.ScaleType.Crop
lp.ImageColor3 = Color3.new(1, 1, 1)
lp.Visible = true
end
end
local lq = kv( "Frame", { Parent = j_, Name = "LayoutTabs", BackgroundTransparency = 1, Visible = false, ClipsDescendants = false, ZIndex = 8, } )
local lr = ln
local ls = { ["1"] = "rbxassetid://90828308794279", ["2"] = "rbxassetid://101215645091243", ["3"] = "rbxassetid://80485976014266", ["4"] = "rbxassetid://81876139395308",
["5"] = "rbxassetid://102724236704123", }
local lt = kv("Frame", { Parent = lq, Name = "SideTabBackgroundClip", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 5, }, { kA(10) })
local lu = kv("ImageLabel", { Parent = lt, Name = "SideTabBackground", Position = UDim2.new(0, lr == "2" and -58 or lr == "4" and -81 or 0, 0, 0), Size = lr == "1" and UDim2.new(1.24, 0, 1, 0)
or UDim2.new(1, lr == "2" and 58 or lr == "4" and 81 or 0, 1, 0), BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, Image = "", ImageTransparency = 1,
ScaleType = Enum.ScaleType.Crop, Visible = false, ZIndex = 5, }, { kA(10) })
local lG = kv( "Frame", { Parent = lq, BackgroundColor3 = kq(0), BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 8, }, { kA(7), kB(kq(0), 1, 0) } )
local lH = _G._KuRuIdentityMode or "PLAYER"
local lI = kv("Frame", { Parent = lq, Name = "SideIdentity", Position = UDim2.new(0, 0, 0, 150), Size = UDim2.new(1, 0, 0, 132), BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false,
ZIndex = 10, })
local lJ = kv("ImageLabel", { Parent = lI, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Size = UDim2.fromOffset(72, 72), BackgroundColor3 = Color3.fromRGB(8, 9, 11),
BorderSizePixel = 0, ScaleType = Enum.ScaleType.Crop, ZIndex = 11, }, { kA(33) })
kO._IdentityImageStroke = kB( _G._RaVeStealBarIconStroke and _G._RaVeStealBarIconStroke.Color or _G._RaVeThemeColor("accent"), 2, 0 )
kO._IdentityImageStroke.Parent = lJ
local lK = kv("TextLabel", { Parent = lI, Position = UDim2.new(0, 0, 0, 83), Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, TextColor3 = kl, Font = Enum.Font.GothamBold, TextSize = 12,
TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 11, })
kv("TextLabel", { Parent = lI, Position = UDim2.new(0, 0, 0, 102), Size = UDim2.new(1, 0, 0, 11), BackgroundTransparency = 1, Text = "CANDYDUELS", TextColor3 = kq(0), Font = Enum.Font.GothamBold,
TextSize = 8, ZIndex = 11, })
local function lL(e4)
lH = e4 == "KURU" and "KURU" or "PLAYER"
_G._KuRuIdentityMode = lH
if lH == "KURU" then lJ.Image = "rbxassetid://117426016547749"
lK.Text = "CANDYDUELS" else local az, aA = pcall(function()
return a:GetUserThumbnailAsync( g.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150 ) end)
lJ.Image = az and aA or ""
lK.Text = g.DisplayName end end
lL(lH)
for Y, cS in ipairs(lc) do local lj = kv("ScrollingFrame", { Parent = lb, Name = "CandyPage_" .. cS, BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
ScrollBarImageColor3 = kq(0), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingEnabled = false, Visible = true, LayoutOrder = Y, Size = UDim2.new(1, 0, 0, 10),
AutomaticSize = Enum.AutomaticSize.None, })
kv("UIListLayout", { Parent = lj, Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder })
kv("UIPadding", { Parent = lj, PaddingTop = UDim.new(0, cS == "MAIN" and 0 or 18), PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 4), PaddingBottom = UDim.new(0, 10), })
ld[cS] = lj
lj.ChildAdded:Connect(function(c7)
if c7:IsA("GuiObject") then c7:GetPropertyChangedSignal("Visible"):Connect(kO.RefreshScrollPages)
c7:GetPropertyChangedSignal("Size"):Connect(kO.RefreshScrollPages) end
task.defer(kO.RefreshScrollPages) end)
lj.ChildRemoved:Connect(function()
task.defer(kO.RefreshScrollPages) end)
local lM = kv("TextButton", { Parent = lq, Name = "Tab_" .. cS, BackgroundColor3 = _G._RaVeThemeColor("cardAlt"), BackgroundTransparency = cS == lg and 0.12 or 0.48, BorderSizePixel = 0,
AutoButtonColor = false, Text = cS, TextColor3 = cS == lg and Color3.fromRGB(255, 255, 255) or km, Font = Enum.Font.GothamBlack, TextSize = 10, ZIndex = 9,
}, { kA(7), kB(cS == lg and kq(0) or kk, 1, 0.25) })
le[cS] = lM end
local lNDir = 1
local function lN(cS)
if not ld[cS] then return end
local lNFrom, lNTo = 0, 0
for aC, li in ipairs(lc) do if li == lg then lNFrom = aC end
if li == cS then lNTo = aC end end
lNDir = lNTo < lNFrom and -1 or 1
local lNSame = cS == lg
lg = cS
if lh ~= "SCROLL" then for li, lj in pairs(ld) do lj.Visible = li == cS
if li == cS then lj.CanvasPosition = Vector2.new(0, 0)
if not lNSame then lj.Position = UDim2.fromOffset(0, 16)
kC( lj, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(0, 0) } ) end end end end
for lO, lM in pairs(le) do local lP = lO == cS
kC( lM, kE, { BackgroundTransparency = lP and 0.12 or 0.48, TextColor3 = lP and Color3.fromRGB(255, 255, 255) or km, } )
local lQ = lM:FindFirstChildOfClass("UIStroke")
if lQ then lQ.Color = lP and kq(0) or kk
kC(lQ, kE, { Transparency = lP and 0.05 or 0.25 }) end end
local lR = le[cS]
if lR and lh ~= "SCROLL" then kC( lG, TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = lR.Position, Size = lR.Size } ) end end
for cS, lM in pairs(le) do lM.MouseButton1Click:Connect(function()
lN(cS) end) end
local function lU(e4)
local lV = e4 == "SIDE"
for Y, cS in ipairs(lc) do local lM = le[cS]
if lV then lM.Size = UDim2.new(1, 0, 0, 30)
if Y <= 3 then lM.Position = UDim2.new(0, 0, 0, (Y - 1) * 40) else lM.Position = UDim2.new(0, 0, 1, -78 + (Y - 4) * 40) end else lM.Size = UDim2.new(0.2, -3, 1, 0)
lM.Position = UDim2.new((Y - 1) * 0.2, 2, 0, 0) end end end
local function lW(e4)
e4 = "TOP"
lh, _G._KuRuLayoutMode = e4, e4
j_.Size = UDim2.fromOffset(kJ, kK)
lb.Visible = e4 == "SCROLL"
lb.ScrollBarImageColor3 = kq(0)
lm.Visible = e4 ~= "SCROLL"
lq.Visible = e4 ~= "SCROLL"
lI.Visible = e4 == "SIDE"
lu.Visible = e4 == "SIDE"
if e4 == "SIDE" then lp.Position = UDim2.fromOffset(13, 72)
lp.Size = UDim2.new(1, -128, 1, -86) else lp.Position = UDim2.fromOffset(0, 0)
lp.Size = UDim2.fromScale(1, 1) end
lp.Visible = true
for o, lX in ipairs(lf) do lX.Visible = e4 == "SIDE" end
if e4 == "SCROLL" then lb.Position = UDim2.fromOffset(13, 72)
lb.Size = UDim2.new(1, -26, 1, -86)
for o, cS in ipairs(lc) do local lj = ld[cS]
lj.Parent = lb
lj.Visible = true
lj.ScrollingEnabled = false
lj.ScrollBarThickness = 0
lj.CanvasPosition = Vector2.new(0, 0)
lj.AutomaticCanvasSize = Enum.AutomaticSize.None
lj.CanvasSize = UDim2.new()
lj.ClipsDescendants = false
lj.AutomaticSize = Enum.AutomaticSize.None end
kO.RefreshScrollPages() else lb.Visible = false
for o, cS in ipairs(lc) do local lj = ld[cS]
lj.Parent = lm
lj.Position = UDim2.fromOffset(0, 0)
lj.AutomaticSize = Enum.AutomaticSize.None
lj.Size = UDim2.fromScale(1, 1)
lj.ScrollBarThickness = 2
lj.ScrollBarImageColor3 = kq(0)
lj.ScrollBarImageTransparency = 0
lj.AutomaticCanvasSize = Enum.AutomaticSize.Y
lj.ClipsDescendants = true
lj.ScrollingEnabled = true
lj.Visible = cS == lg end
if e4 == "SIDE" then lm.Position = UDim2.fromOffset(13, 72)
lm.Size = UDim2.new(1, -128, 1, -86)
lq.Position = UDim2.new(1, -106, 0, 72)
lq.Size = UDim2.new(0, 88, 1, -86) elseif e4 == "TOP" then lq.Position = UDim2.fromOffset(13, 72)
lq.Size = UDim2.new(1, -26, 0, 30)
lm.Position = UDim2.fromOffset(13, 110)
lm.Size = UDim2.new(1, -26, 1, -124) else lm.Position = UDim2.fromOffset(13, 72)
lm.Size = UDim2.new(1, -26, 1, -126)
lq.Position = UDim2.new(0, 13, 1, -43)
lq.Size = UDim2.new(1, -26, 0, 30) end
lU(e4) end
lN(lg) end
kO.SetCategory = function(cS)
kO._CurrentContainer = ld[cS] or ld.MAIN end
kO.SetLayoutMode = lW
kO.GetLayoutMode = function()
return lh end
kO.GetWindowSize = function()
return kJ, kK end
kO.SetIdentityMode = lL
kO.GetIdentityMode = function()
return lH end
kO.ApplyBackgroundTheme = function(H)
local L = _G._RaVeNormalizeThemeSet(H)
_G._RaVeThemeSet = L
_G._RaVeChromeTheme = false
local J = _G._RaVeGetThemePalette(L)
kh, ki, kj = J.bg, J.card, J.hover
kk, km = J.line, J.dim
_G._RaVeApplyThemeToRoot(kN, L)
_G._RaVeApplyThemeToRoot(ao, L)
if g.Character then _G._RaVeApplyThemeToRoot(g.Character, L) end
kV.Text = 'CANDY <font color="' .. J.titleHex .. '">DUELS</font>'
kVShadow.Text = 'CANDY <font color="#000000">DUELS</font>'
kV.TextStrokeColor3 = Color3.fromRGB(4, 4, 8)
kVShadow.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
if kO._HeaderIconStroke and kO._HeaderIconStroke.Parent then kO._HeaderIconStroke.Color = J.accent end
local lY = j_:FindFirstChild("MainThemeGradient")
if lY then lY.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, J.gradTop), ColorSequenceKeypoint.new(0.5, J.tab), ColorSequenceKeypoint.new(1, J.gradBottom), }) end
lW(lh)
_G._RaVeApplyThemeToRoot(kN, L)
if _G._RaVeStealBarIconStroke and _G._RaVeStealBarIconStroke.Parent then _G._RaVeStealBarIconStroke.Color = J.accent end
if _G._RaVeStealBarStars then for o, nStar in ipairs(_G._RaVeStealBarStars) do if nStar.tinted and nStar.frame and nStar.frame.Parent then nStar.frame.BackgroundColor3 = J.accent end end end
if kO._IdentityImageStroke and kO._IdentityImageStroke.Parent then kO._IdentityImageStroke.Color = _G._RaVeStealBarIconStroke and _G._RaVeStealBarIconStroke.Color
or J.accent end
if l2 then l2.Color = a9.locked and J.accent or J.line
l2.Transparency = a9.locked and 0.05 or 0.4 end
if _G._CandyRefreshMobileTheme then pcall(_G._CandyRefreshMobileTheme) end
if _G._CandyRefreshPanels then pcall(_G._CandyRefreshPanels) end
if _G._AdaptRefreshESPColor then pcall(_G._AdaptRefreshESPColor, J.esp) end
if _G._RaVeRefreshSpeedBillboard then pcall(_G._RaVeRefreshSpeedBillboard) end end
kO.SetBackgroundSet = function(H)
local e4 = tostring(H or ln):match("%d") or "1"
if not lo[e4] then e4 = "1" end
ln = e4
lr = e4
_G._KuRuBackgroundSet = e4
_G._KuRuTabBackground = e4
_G._KuRuContentBackground = e4
if xmasOn then
local xa = _G._RaVeXmasBgAsset
if type(xa) == "string" and #xa > 0 then
lp.Image = xa
else
lp.Image = ""
if _G._RaVeApplyXmasBackgroundTo then pcall(_G._RaVeApplyXmasBackgroundTo, lp) end
end
lp.ImageTransparency = 0
lp.ScaleType = Enum.ScaleType.Crop
else
lp.Image = lo[e4]
lp.ImageTransparency = 0.32
lp.ScaleType = Enum.ScaleType.Crop
end
lp.ImageColor3 = Color3.new(1, 1, 1)
lp.ImageRectOffset = Vector2.new(0, 0)
lp.ImageRectSize = Vector2.new(0, 0)
lp.Position = UDim2.new(0, 0, 0, 0)
lp.Size = UDim2.new(1, 0, 1, 0)
lp.Visible = true
lu.Visible = false
kO.ApplyBackgroundTheme(e4) end
kO.GetBackgroundSet = function()
return ln end
kO.SetTabBackground = kO.SetBackgroundSet
kO.GetTabBackground = function()
return lr end
kO.SetContentBackground = kO.SetBackgroundSet
kO.GetContentBackground = function()
return ln end
kO.RegisterSideOnly = function(lX)
table.insert(lf, lX)
lX.Visible = lh == "SIDE" end
lW(lh) end
kO.SetUIScale = function(t)
t = math.clamp(tonumber(t) or 100, 20, 200)
local lZ = j_:FindFirstChild("CandyUIScale")
if lZ then lZ.Scale = s(t) end end
local l_ = kv( "Frame", { Parent = kN, Size = UDim2.fromOffset(250, 380), Position = UDim2.new(1, -262, 1, -396), BackgroundTransparency = 1, }, { kv("UIListLayout", { Padding = UDim.new(0, 8),
VerticalAlignment = Enum.VerticalAlignment.Bottom, SortOrder = Enum.SortOrder.LayoutOrder, }), } )
function kO:Notify(hU, m0)
local m1 = kv( "Frame", { Parent = l_, Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = ki, BorderSizePixel = 0, BackgroundTransparency = 1, }, { kA(10) } )
local d9 = kB(Color3.fromRGB(255, 255, 255), 1.2, 1)
d9.Parent = m1
kv("UIGradient", { Parent = d9, Color = ku() })
local m2 = kv("Frame", { Parent = m1, Size = UDim2.fromOffset(3, 22), Position = UDim2.new(0, 0, 0.5, -11), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0,
BackgroundTransparency = 1, }, { kA(2) })
kr(m2, "BackgroundColor3")
local m3 = kv("TextLabel", { Parent = m1, Size = UDim2.new(1, -20, 1, 0), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1, Text = hU, Font = Enum.Font.GothamMedium, TextSize = 12,
TextColor3 = kl, TextTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true, })
kC(m1, kE, { BackgroundTransparency = 0.08 })
kC(d9, kE, { Transparency = 0.35 })
kC(m2, kE, { BackgroundTransparency = 0 })
kC(m3, kE, { TextTransparency = 0 })
task.delay(m0 or 3, function()
kC(m1, kE, { BackgroundTransparency = 1 })
kC(d9, kE, { Transparency = 1 })
kC(m2, kE, { BackgroundTransparency = 1 })
kC(m3, kE, { TextTransparency = 1 })
task.wait(0.25)
m1:Destroy() end) end
function kO:Section(hU)
local m4 = string.upper(hU)
local cc = kv("TextLabel", { Parent = kO._CurrentContainer or lb, Name = m4, BackgroundTransparency = 1, Text = m4, TextColor3 = _G._RaVeThemeColor("accent2"),
TextStrokeColor3 = Color3.fromRGB(0, 0, 0), TextStrokeTransparency = 0.22, TextSize = 11, Font = Enum.Font.GothamBlack, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, -6, 0, 15),
ZIndex = 8, })
return cc end
local function m1(da)
local dv = kv("Frame", { Parent = kO._CurrentContainer or lb, Size = UDim2.new(1, 0, 0, da), BackgroundColor3 = ki, BackgroundTransparency = 0.03, BorderSizePixel = 0, ClipsDescendants = true,
}, { kA(9), kB(kk, 1, 0.4) })
xmasCards[dv] = 0.03
if xmasOn then dv.BackgroundTransparency = 0.55 end
kv("UIGradient", { Parent = dv, Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, _G._RaVeThemeColor("cardAlt")), ColorSequenceKeypoint.new(1, _G._RaVeThemeColor("card")), }),
Transparency = NumberSequence.new(0.08), })
dv.MouseEnter:Connect(function()
kC(dv, kE, { BackgroundColor3 = kj }) end)
dv.MouseLeave:Connect(function()
kC(dv, kE, { BackgroundColor3 = ki }) end)
return dv end
function kO:Toggle(hU, m5, m6, m7, m8)
local cF = m5 or false
local dv = m1(46)
local m9 = dv:FindFirstChildOfClass("UIStroke")
if m9 then m9.Transparency = cF and 0.1 or 0.4
if cF then m9.Color = _G._RaVeThemeColor("accent") end end
local ma = -74
if m7 then ma = ma - 46 end
if m8 then ma = ma - 34 end
kv("TextLabel", { Parent = dv, Size = UDim2.new(1, ma, 1, 0), Position = UDim2.fromOffset(14, 0), BackgroundTransparency = 1, Text = hU, Font = Enum.Font.GothamMedium, TextSize = 14, TextColor3 = kl,
TextXAlignment = Enum.TextXAlignment.Left, })
local mb = kv("TextButton", { Parent = dv, Size = UDim2.fromOffset(44, 22), Position = UDim2.new(1, -54, 0.5, -11),
BackgroundColor3 = cF and _G._RaVeThemeColor("accent") or _G._RaVeThemeColor("line"), Text = "", AutoButtonColor = false, BorderSizePixel = 0, }, { kA(11) })
kr(mb, "BackgroundColor3", function()
return cF end)
local lz = kv("Frame", { Parent = mb, Size = UDim2.fromOffset(16, 16), Position = cF and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
BackgroundColor3 = cF and Color3.fromRGB(255, 255, 255) or _G._RaVeThemeColor("dim"), BorderSizePixel = 0, }, { kA(8) })
local function mc(dE)
cF = dE
if not dE then if m9 then m9.Color = kk
kC(m9, kE, { Transparency = 0.4 }) end
kC(mb, kE, { BackgroundColor3 = _G._RaVeThemeColor("line") }) else kC(mb, kE, { BackgroundColor3 = _G._RaVeThemeColor("accent") })
if m9 then m9.Color = _G._RaVeThemeColor("accent")
kC(m9, kE, { Transparency = 0.1 }) end end
kC(lz, kF, { Position = dE and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8), BackgroundColor3 = dE and Color3.fromRGB(255, 255, 255) or _G._RaVeThemeColor("dim"), }) end
local function md(dE)
if dE and kO._IsToggleBlocked and kO._IsToggleBlocked(hU) then if cF then mc(false) end
if kO._OnToggleBlocked then pcall(kO._OnToggleBlocked, hU) end
return end
mc(dE)
if m6 then task.spawn(m6, dE) end end
mb.MouseButton1Click:Connect(function()
md(not cF) end)
local h_ = { Set = md, SetVisual = mc, Get = function()
return cF end, Card = dv, }
kO._AllToggles = kO._AllToggles or {}
kO._AllToggles[hU] = h_
if cF and m6 then _G._RaVeBootSpread(_G._RaVeBootFirst[hU] and "fast" or "main", function()
if _G._RaVeSettingsReset then return end
if kO._IsToggleBlocked and kO._IsToggleBlocked(hU) then mc(false)
return end
m6(true) end) end
local me = -88
if m7 then local mDefaultBind = true
if kO._GetSavedKey then local mf = kO._GetSavedKey(hU)
if mf and Enum.KeyCode[mf] then m7 = mf
mDefaultBind = false end end
local mg = Enum.KeyCode[m7]
local mh = kv("TextButton", { Parent = dv, Size = UDim2.fromOffset(40, 23), Position = UDim2.new(1, -101, 0.5, -11.5), BackgroundColor3 = Color3.fromRGB(18, 14, 18), Text = RaVeFeatureBindLabel(mg),
Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = km, AutoButtonColor = false, BorderSizePixel = 0, }, { kA(6), kB(kk, 1, 0.5) })
local mi = false
RaVeTrackBindChip(mh, function() return mg end)
mh.MouseButton1Click:Connect(function()
if kO._BeginBindListen then kO._BeginBindListen(function()
mi = false
mh.Text = RaVeFeatureBindLabel(mg)
mh.TextColor3 = km end) end
mi = true
mh.Text = "..."
mh.TextColor3 = Color3.fromRGB(255, 255, 255)
kr(mh, "TextColor3", function()
return mi end, false) end)
if kO._RegisterBind then kO._RegisterBind(hU, mg and mg.Name or nil, function()
mg = nil
mh.Text = "None"
mh.TextColor3 = _G._RaVeThemeColor("accent2") end, mDefaultBind) end
b.InputBegan:Connect(function(l9, mj)
local mk = l9.UserInputType
local ml = RaVeIsControllerBindInput(l9)
if mj and not ml then return end
if mi and (mk == Enum.UserInputType.Keyboard or ml) then mi = false
mg = l9.KeyCode
mh.Text = RaVeFeatureBindLabel(mg)
mh.TextColor3 = km
if kO._EndBindListen then kO._EndBindListen() end
if kO._OnRebind then kO._OnRebind(hU, mg.Name) end elseif not mi
and not kO._BindingInProgress
and RaVeIsBindableInput(l9, mg) then md(not cF) end end)
me = -132 end
if m8 then local kH = {}
local mm = false
local mn = kB(kq(0), 1.2, 0.15)
local mo = kv("TextButton", { Parent = dv, Size = UDim2.fromOffset(26, 22), Position = UDim2.new(1, me - 2, 0.5, -11), BackgroundColor3 = _G._RaVeThemeColor("control"), Text = "\u{25BC}",
Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = kq(0), AutoButtonColor = false, BorderSizePixel = 0, }, { kA(6), mn })
mo.MouseEnter:Connect(function()
kC(mo, kE, { BackgroundColor3 = kq(0) })
mo.TextColor3 = Color3.fromRGB(255, 255, 255) end)
mo.MouseLeave:Connect(function()
kC(mo, kE, { BackgroundColor3 = _G._RaVeThemeColor("control") })
mo.TextColor3 = kq(0) end)
local function mp()
for o, dW in ipairs(kH) do local mq = mm and (not dW.pred or dW.pred())
if dW.el then dW.el.Visible = mq end end end
h_.AddSub = function(mr, ms)
table.insert(kH, { el = mr, pred = ms })
if mr then mr.Visible = mm and (not ms or ms()) end end
h_.Refresh = mp
h_.Expander = mo
h_.HideExpander = function()
mm = true
if mo then mo.Visible = false end
mp() end
h_.SetExpanded = function(dB)
mm = dB ~= false
if mo then mo.Text = mm and "\u{25B2}" or "\u{25BC}" end
mp() end
mo.MouseButton1Click:Connect(function()
mm = not mm
mo.Text = mm and "\u{25B2}" or "\u{25BC}"
mp() end) end
return h_ end
function kO:Slider(hU, mt, k2, m5, m6, mu)
mu = mu or 0.1
local mv = m5 or mt
local dv = m1(44)
local cc = kv("TextLabel", { Parent = dv, Size = UDim2.new(1, -84, 1, 0), Position = UDim2.fromOffset(13, 0), BackgroundTransparency = 1, Text = hU, Font = Enum.Font.GothamMedium, TextSize = 13,
TextColor3 = kl, TextXAlignment = Enum.TextXAlignment.Left, })
local mw = kv("TextBox", { Parent = dv, Size = UDim2.fromOffset(56, 25), Position = UDim2.new(1, -66, 0.5, -12.5), BackgroundColor3 = _G._RaVeThemeColor("control"), Text = tostring(mv),
Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.fromRGB(255, 255, 255), ClearTextOnFocus = true, BorderSizePixel = 0, }, { kA(6), kB(kk, 1, 0.5) })
kr(mw, "TextColor3")
local function mx(a6, my, mz)
local an = tonumber(a6)
if not an then mw.Text = tostring(mv)
return end
an = math.clamp(an, mt, k2)
an = math.floor(an / mu + 0.5) * mu
an = math.floor(an * 1000 + 0.5) / 1000
mv = an
mw.Text = tostring(an)
if m6 and not mz then task.spawn(m6, an) end end
mw.FocusLost:Connect(function()
mx(mw.Text, true) end)
return { Set = mx, SetVisual = function(a6)
mx(a6, false, true) end, SetRange = function(mNewMin, mNewMax, mNewStep)
mt = tonumber(mNewMin) or mt
k2 = tonumber(mNewMax) or k2
mu = tonumber(mNewStep) or mu end, Get = function()
return mv end, Card = dv, Label = cc, } end
function kO:Stepper(hU, mt, k2, m5, m6, mu)
mu = mu or 0.05
local H = math.clamp(tonumber(m5) or 0.90, mt, k2)
local dv = m1(42)
kv("TextLabel", { Parent = dv, BackgroundTransparency = 1, Text = hU, TextColor3 = Color3.fromRGB(245, 245, 255), TextStrokeColor3 = Color3.fromRGB(0, 0, 0), TextStrokeTransparency = 0.25,
TextSize = 11, Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.new(0, 12, 0, 0), Size = UDim2.new(1, -155, 1, 0), ZIndex = 5, })
local mA = kv("TextButton", { Parent = dv, Name = "Minus", BackgroundColor3 = _G._RaVeThemeColor("key"), BackgroundTransparency = 0.1, BorderSizePixel = 0, Text = "-",
TextColor3 = Color3.fromRGB(245, 245, 255), TextSize = 14, Font = Enum.Font.GothamBlack, AutoButtonColor = false, Size = UDim2.fromOffset(28, 26), Position = UDim2.new(1, -118, 0.5, -13), ZIndex = 6,
}, { kA(7), kB(kk, 1, 0.5) })
local mB = kv("TextLabel", { Parent = dv, Name = "Value", BackgroundColor3 = _G._RaVeThemeColor("key"), BackgroundTransparency = 0.05, BorderSizePixel = 0, Text = string.format("%.2f", H),
TextColor3 = _G._RaVeThemeColor("accent2"), TextSize = 13, Font = Enum.Font.GothamBlack, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromOffset(48, 26),
Position = UDim2.new(1, -84, 0.5, -13), ZIndex = 6, }, { kA(7), kB(kk, 1, 0.5) })
local mC = kv("TextButton", { Parent = dv, Name = "Plus", BackgroundColor3 = _G._RaVeThemeColor("key"), BackgroundTransparency = 0.1, BorderSizePixel = 0, Text = "+",
TextColor3 = Color3.fromRGB(245, 245, 255), TextSize = 14, Font = Enum.Font.GothamBlack, AutoButtonColor = false, Size = UDim2.fromOffset(28, 26), Position = UDim2.new(1, -30, 0.5, -13), ZIndex = 6,
}, { kA(7), kB(kk, 1, 0.5) })
local function mD(mE)
local an = tonumber(mE)
if not an then return end
H = math.clamp(math.floor(an * 100 + 0.5) / 100, mt, k2)
mB.Text = string.format("%.2f", H)
if m6 then task.spawn(m6, H) end end
mA.MouseButton1Click:Connect(function()
mD(H - mu) end)
mC.MouseButton1Click:Connect(function()
mD(H + mu) end)
return { Set = mD, Get = function()
return H end, Card = dv, } end
function kO:Button(hU, m6, m7)
local dv = m1(42)
local Q = kv("TextButton", { Parent = dv, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = hU, Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = kl, })
local mF = dv:FindFirstChildOfClass("UIStroke")
local function mG()
if mF then mF.Color = kq(0)
mF.Transparency = 0.05
kC(mF, TweenInfo.new(0.4), { Transparency = 0.4 })
task.delay(0.42, function()
if mF and mF.Parent then mF.Color = kk end end) end
kC(dv, TweenInfo.new(0.07), { BackgroundColor3 = _G._RaVeThemeColor("hover") })
task.delay(0.09, function()
kC(dv, kE, { BackgroundColor3 = ki }) end)
end
Q.MouseButton1Click:Connect(function()
mG()
if m6 then task.spawn(m6) end end)
if m7 then local mDefaultBind = true
if kO._GetSavedKey then local mf = kO._GetSavedKey(hU)
if mf and Enum.KeyCode[mf] then m7 = mf
mDefaultBind = false end end
local mg = Enum.KeyCode[m7]
local mh = kv("TextButton", { Parent = dv, Size = UDim2.fromOffset(88, 26), Position = UDim2.new(1, -100, 0.5, -13), BackgroundColor3 = _G._RaVeThemeColor("control"), Text = RaVeFeatureBindLabel(mg),
Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = _G._RaVeThemeColor("accent2"), AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 3, }, { kA(7), kB(kk, 1, 0.5) })
Q.Position = UDim2.fromOffset(14, 0)
Q.Size = UDim2.new(1, -114, 1, 0)
Q.TextXAlignment = Enum.TextXAlignment.Left
Q.Font = Enum.Font.GothamMedium
local mi = false
RaVeTrackBindChip(mh, function() return mg end)
mh.MouseButton1Click:Connect(function()
if kO._BeginBindListen then kO._BeginBindListen(function()
mi = false
mh.Text = RaVeFeatureBindLabel(mg)
mh.TextColor3 = km end) end
mi = true
mh.Text = "..."
mh.TextColor3 = Color3.fromRGB(255, 255, 255) end)
if kO._RegisterBind then kO._RegisterBind(hU, mg and mg.Name or nil, function()
mg = nil
mh.Text = "None"
mh.TextColor3 = _G._RaVeThemeColor("accent2") end, mDefaultBind and hU ~= "Drop Brainrot" and hU ~= "Insta Reset") end
b.InputBegan:Connect(function(l9, mj)
local mk = l9.UserInputType
local ml = RaVeIsControllerBindInput(l9)
if mj and not ml and mk ~= Enum.UserInputType.Keyboard then return end
if mi and (mk == Enum.UserInputType.Keyboard or ml) then mi = false
mg = l9.KeyCode
mh.Text = RaVeFeatureBindLabel(mg)
mh.TextColor3 = km
if kO._EndBindListen then kO._EndBindListen() end
if kO._OnRebind then kO._OnRebind(hU, mg.Name) end elseif not mi
and not kO._BindingInProgress
and RaVeIsBindableInput(l9, mg) then mG()
if m6 then task.spawn(m6) end end end) end
return Q end
function kO:SliderBar(hU, mt, k2, m5, m6, mu)
mu = mu or 1
local mv = math.clamp(tonumber(m5) or mt, mt, k2)
local dv = m1(44)
kv("TextLabel", {
Parent = dv,
Size = UDim2.new(0, 78, 1, 0),
Position = UDim2.fromOffset(13, 0),
BackgroundTransparency = 1,
Text = hU,
Font = Enum.Font.GothamMedium,
TextSize = 13,
TextColor3 = kl,
TextXAlignment = Enum.TextXAlignment.Left,
})
local mV = kv("TextLabel", {
Parent = dv,
Size = UDim2.fromOffset(44, 44),
Position = UDim2.new(1, -57, 0, 0),
BackgroundTransparency = 1,
Text = tostring(mv),
Font = Enum.Font.GothamBold,
TextSize = 13,
TextColor3 = Color3.fromRGB(255, 255, 255),
TextXAlignment = Enum.TextXAlignment.Right,
})
local mT = kv("Frame", {
Parent = dv,
Size = UDim2.new(1, -162, 0, 6),
Position = UDim2.new(0, 97, 0.5, -3),
BackgroundColor3 = Color3.fromRGB(16, 16, 20),
BorderSizePixel = 0,
}, { kv("UICorner", { CornerRadius = UDim.new(1, 0) }), kB(kk, 1, 0.6) })
local mW = kv("Frame", {
Parent = mT,
Size = UDim2.fromScale(0, 1),
BackgroundColor3 = kq(0),
BorderSizePixel = 0,
ZIndex = 2,
}, { kv("UICorner", { CornerRadius = UDim.new(1, 0) }) })
kv("UIGradient", { Parent = mW, Color = ku() })
local mX = kv("Frame", {
Parent = mT,
AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.fromOffset(14, 14),
Position = UDim2.new(0, 0, 0.5, 0),
BackgroundColor3 = Color3.fromRGB(255, 255, 255),
BorderSizePixel = 0,
ZIndex = 3,
}, { kv("UICorner", { CornerRadius = UDim.new(1, 0) }) })
local mY = kv("TextButton", {
Parent = dv,
Size = UDim2.new(1, -150, 1, -8),
Position = UDim2.new(0, 91, 0, 4),
BackgroundTransparency = 1,
Text = "",
AutoButtonColor = false,
ZIndex = 4,
})
local function mZ(a6, mQ)
local an = tonumber(a6)
if not an then
return
end
an = math.clamp(an, mt, k2)
an = math.floor(an / mu + 0.5) * mu
an = math.floor(an * 1000 + 0.5) / 1000
mv = an
local m_ = (k2 > mt) and ((an - mt) / (k2 - mt)) or 0
mW.Size = UDim2.fromScale(m_, 1)
mX.Position = UDim2.new(m_, 0, 0.5, 0)
mV.Text = tostring(an)
if m6 and not mQ then
task.spawn(m6, an)
end
end
local n_ = false
local function nA(nB)
local nC = mT.AbsoluteSize.X
if nC <= 0 then
return
end
mZ(mt + (k2 - mt) * math.clamp((nB - mT.AbsolutePosition.X) / nC, 0, 1))
end
mY.InputBegan:Connect(function(l9)
if l9.UserInputType == Enum.UserInputType.MouseButton1 or l9.UserInputType == Enum.UserInputType.Touch then
n_ = true
nA(l9.Position.X)
end
end)
b.InputChanged:Connect(function(l9)
if not n_ then
return
end
if l9.UserInputType == Enum.UserInputType.MouseMovement or l9.UserInputType == Enum.UserInputType.Touch then
nA(l9.Position.X)
end
end)
b.InputEnded:Connect(function(l9)
if l9.UserInputType == Enum.UserInputType.MouseButton1 or l9.UserInputType == Enum.UserInputType.Touch then
n_ = false
end
end)
mZ(mv, true)
return {
Set = mZ,
SetVisual = function(a6)
mZ(a6, true)
end,
Get = function()
return mv
end,
Card = dv,
}
end
function kO:Group(hU, mJ)
local mm = mJ == true
local kH = {}
local dv = m1(38)
kv("TextLabel", {
Parent = dv,
Size = UDim2.new(1, -60, 1, 0),
Position = UDim2.fromOffset(13, 0),
BackgroundTransparency = 1,
Text = hU,
Font = Enum.Font.GothamBold,
TextSize = 13,
TextColor3 = kl,
TextXAlignment = Enum.TextXAlignment.Left,
})
local mo = kv("TextButton", {
Parent = dv,
Size = UDim2.fromOffset(30, 24),
Position = UDim2.new(1, -42, 0.5, -12),
BackgroundColor3 = Color3.fromRGB(18, 18, 18),
Text = mm and "\u{25B2}" or "\u{25BC}",
Font = Enum.Font.GothamBold,
TextSize = 11,
TextColor3 = kq(0),
AutoButtonColor = false,
BorderSizePixel = 0,
}, { kA(6), kB(kk, 1, 0.45) })
local function mp()
for o, dW in ipairs(kH) do
if dW then
dW.Visible = mm
end
end
end
mo.MouseButton1Click:Connect(function()
mm = not mm
mo.Text = mm and "\u{25B2}" or "\u{25BC}"
mp()
end)
return {
Card = dv,
AddSub = function(mr)
table.insert(kH, mr)
if mr then
mr.Visible = mm
end
end,
SetExpanded = function(dB)
mm = dB == true
mo.Text = mm and "\u{25B2}" or "\u{25BC}"
mp()
end,
Get = function()
return mm
end,
}
end
function kO:PickRow(hU, mJ, m6)
local mK = mJ ~= false
local dv = m1(40)
kv("TextLabel", {
Parent = dv,
Size = UDim2.new(1, -110, 1, 0),
Position = UDim2.fromOffset(22, 0),
BackgroundTransparency = 1,
Text = hU,
Font = Enum.Font.GothamMedium,
TextSize = 13,
TextColor3 = kl,
TextXAlignment = Enum.TextXAlignment.Left,
})
local mP = kv("TextButton", {
Parent = dv,
Size = UDim2.fromOffset(72, 26),
Position = UDim2.new(1, -84, 0.5, -13),
BackgroundColor3 = mK and kq(0) or Color3.fromRGB(18, 18, 18),
Text = mK and "ON" or "OFF",
Font = Enum.Font.GothamBold,
TextSize = 12,
TextColor3 = Color3.fromRGB(255, 255, 255),
AutoButtonColor = false,
BorderSizePixel = 0,
}, { kA(8), kB(kk, 1, 0.45) })
local function mO()
mP.Text = mK and "ON" or "OFF"
kC(mP, kE, { BackgroundColor3 = mK and kq(0) or Color3.fromRGB(18, 18, 18) })
end
mP.MouseButton1Click:Connect(function()
mK = not mK
mO()
if m6 then
task.spawn(m6, mK)
end
end)
return {
Card = dv,
Get = function()
return mK
end,
Set = function(a6, mG)
mK = a6 ~= false
mO()
if mG ~= false and m6 then
task.spawn(m6, mK)
end
end,
}
end
function kO:MethodRow(hU, mH, mI, mJ, m6)
local mK = mJ and true or false
local dv = m1(42)
kv("TextLabel", {
Parent = dv,
Size = UDim2.new(1, -150, 1, 0),
Position = UDim2.fromOffset(13, 0),
BackgroundTransparency = 1,
Text = hU,
Font = Enum.Font.GothamMedium,
TextSize = 13,
TextColor3 = kl,
TextXAlignment = Enum.TextXAlignment.Left,
})
local mQ = kv("Frame", {
Parent = dv,
Size = UDim2.fromOffset(120, 26),
Position = UDim2.new(1, -130, 0.5, -13),
BackgroundColor3 = Color3.fromRGB(18, 18, 18),
BorderSizePixel = 0,
ZIndex = 2,
}, { kA(7), kB(kk, 1, 0.5) })
local mL = kv("Frame", {
Parent = mQ,
Size = UDim2.new(0.5, -4, 1, -6),
Position = mK and UDim2.new(0.5, 1, 0, 3) or UDim2.fromOffset(3, 3),
BackgroundColor3 = kq(0),
BorderSizePixel = 0,
ZIndex = 3,
}, { kA(6) })
kv("UIGradient", { Parent = mL, Rotation = 90, Color = ku() })
local mM = kv("TextButton", {
Parent = mQ,
Size = UDim2.new(0.5, 0, 1, 0),
Position = UDim2.fromOffset(0, 0),
BackgroundTransparency = 1,
Text = mH,
Font = Enum.Font.GothamBold,
TextSize = 11,
TextColor3 = mK and km or Color3.fromRGB(255, 255, 255),
AutoButtonColor = false,
BorderSizePixel = 0,
ZIndex = 4,
})
local mN = kv("TextButton", {
Parent = mQ,
Size = UDim2.new(0.5, 0, 1, 0),
Position = UDim2.new(0.5, 0, 0, 0),
BackgroundTransparency = 1,
Text = mI,
Font = Enum.Font.GothamBold,
TextSize = 11,
TextColor3 = mK and Color3.fromRGB(255, 255, 255) or km,
AutoButtonColor = false,
BorderSizePixel = 0,
ZIndex = 4,
})
local function mO(dB)
local mP = mK and UDim2.new(0.5, 1, 0, 3) or UDim2.fromOffset(3, 3)
if dB == false then
mL.Position = mP
else
kC(mL, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Position = mP })
end
kC(mM, kE, { TextColor3 = mK and km or Color3.fromRGB(255, 255, 255) })
kC(mN, kE, { TextColor3 = mK and Color3.fromRGB(255, 255, 255) or km })
end
mO(false)
mM.MouseButton1Click:Connect(function()
if not mK then
return
end
mK = false
mO()
if m6 then
task.spawn(m6, false)
end
end)
mN.MouseButton1Click:Connect(function()
if mK then
return
end
mK = true
mO()
if m6 then
task.spawn(m6, true)
end
end)
return {
Card = dv,
Get = function()
return mK
end,
Set = function(a6, mG)
mK = a6 and true or false
mO(false)
if mG ~= false and m6 then
task.spawn(m6, mK)
end
end,
}
end
function kO:ModeRow(mH, mI, mJ, m6)
local mK = mJ and true or false
local dv = m1(36)
local mL = kv("Frame", { Parent = dv, Size = UDim2.new(0.5, -6, 1, -8), Position = mK and UDim2.new(0.5, 2, 0, 4) or UDim2.fromOffset(4, 4), BackgroundColor3 = kq(0), BorderSizePixel = 0, ZIndex = 2,
}, { kA(7) })
kv("UIGradient", { Parent = mL, Rotation = 90, Color = ku() })
local mM = kv("TextButton", { Parent = dv, Size = UDim2.new(0.5, 0, 1, 0), Position = UDim2.fromOffset(0, 0), BackgroundTransparency = 1, Text = mH, Font = Enum.Font.GothamBold, TextSize = 11,
TextColor3 = mK and km or Color3.fromRGB(255, 255, 255), AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 3, })
local mN = kv("TextButton", { Parent = dv, Size = UDim2.new(0.5, 0, 1, 0), Position = UDim2.new(0.5, 0, 0, 0), BackgroundTransparency = 1, Text = mI, Font = Enum.Font.GothamBold, TextSize = 11,
TextColor3 = mK and Color3.fromRGB(255, 255, 255) or km, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 3, })
local function mO(dB)
local mP = mK and UDim2.new(0.5, 2, 0, 4) or UDim2.fromOffset(4, 4)
if dB == false then mL.Position = mP else kC(mL, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Position = mP }) end
kC(mM, kE, { TextColor3 = mK and km or Color3.fromRGB(255, 255, 255) })
kC(mN, kE, { TextColor3 = mK and Color3.fromRGB(255, 255, 255) or km }) end
mO(false)
mM.MouseButton1Click:Connect(function()
if not mK then return end
mK = false
mO()
if m6 then task.spawn(m6, false) end end)
mN.MouseButton1Click:Connect(function()
if mK then return end
mK = true
mO()
if m6 then task.spawn(m6, true) end end)
return { Card = dv, Get = function()
return mK end, Set = function(a6)
mK = a6 and true or false
mO() end, } end
function kO:SegmentRow(mR, m5, m6)
local mCount = #mR
local Y = 1
for aC, H in ipairs(mR) do if H == m5 then Y = aC
break end end
local dv = m1(36)
local mSlot = 1 / mCount
local mSizeAdj = math.floor(4 * (mCount + 1) / mCount + 0.5)
local mStep = 4 - 4 * (mCount + 1) / mCount
local function mPad(aC)
return math.floor(4 + (aC - 1) * mStep + 0.5) end
local function mSlotPos(aC)
return UDim2.new((aC - 1) * mSlot, mPad(aC), 0, 4) end
local mL = kv("Frame", { Parent = dv, Size = UDim2.new(mSlot, -mSizeAdj, 1, -8), Position = mSlotPos(Y), BackgroundColor3 = kq(0), BorderSizePixel = 0, ZIndex = 2, }, { kA(7) })
kv("UIGradient", { Parent = mL, Rotation = 90, Color = ku() })
local mButtons = {}
for aC, H in ipairs(mR) do local mBtn = kv("TextButton", { Parent = dv, Size = UDim2.new(mSlot, 0, 1, 0), Position = UDim2.new((aC - 1) * mSlot, 0, 0, 0), BackgroundTransparency = 1, Text = H,
Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = aC == Y and Color3.fromRGB(255, 255, 255) or km, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 3, })
mButtons[aC] = mBtn end
local function mO(dB)
if dB == false then mL.Position = mSlotPos(Y) else kC(mL, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Position = mSlotPos(Y), }) end
for aC, mBtn in ipairs(mButtons) do kC(mBtn, kE, { TextColor3 = aC == Y and Color3.fromRGB(255, 255, 255) or km }) end end
mO(false)
local function md(H, mG)
local mFound = nil
for aC, fx in ipairs(mR) do if fx == H then mFound = aC
break end end
if not mFound or mFound == Y then return end
Y = mFound
if mG == false then mO(false) else mO() end
if mG ~= false and m6 then task.spawn(m6, mR[Y]) end end
for aC, mBtn in ipairs(mButtons) do mBtn.MouseButton1Click:Connect(function()
md(mR[aC]) end) end
return { Card = dv, Get = function()
return mR[Y] end, Set = md, SetVisual = function(H)
md(H, false) end, } end
function kO:KeyBind(hU, mQ, m6, mPress, mDefaultBind)
local dv = m1(46)
kv("TextLabel", { Parent = dv, Size = UDim2.new(1, -110, 1, 0), Position = UDim2.fromOffset(14, 0), BackgroundTransparency = 1, Text = hU, Font = Enum.Font.GothamMedium, TextSize = 14,
TextColor3 = kl, TextXAlignment = Enum.TextXAlignment.Left, })
local mg = mQ and Enum.KeyCode[mQ] or nil
local mh = kv("TextButton", { Parent = dv, Size = UDim2.fromOffset(88, 26), Position = UDim2.new(1, -100, 0.5, -13), BackgroundColor3 = _G._RaVeThemeColor("control"), Text = RaVeFeatureBindLabel(mg),
Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = _G._RaVeThemeColor("accent2"), AutoButtonColor = false, BorderSizePixel = 0, }, { kA(7), kB(kk, 1, 0.5) })
local mi = false
RaVeTrackBindChip(mh, function() return mg end)
mh.MouseButton1Click:Connect(function()
if kO._BeginBindListen then kO._BeginBindListen(function()
mi = false
mh.Text = RaVeFeatureBindLabel(mg)
mh.TextColor3 = kl end) end
mi = true
mh.Text = "..."
mh.TextColor3 = Color3.fromRGB(255, 255, 255) end)
if kO._RegisterBind then kO._RegisterBind(hU, mg and mg.Name or nil, function()
mg = nil
mh.Text = "None"
mh.TextColor3 = kl
if m6 then task.spawn(m6, nil) end end, mDefaultBind) end
b.InputBegan:Connect(function(l9, mj)
local controllerInput = RaVeIsControllerBindInput(l9)
if mj and not controllerInput then return end
local featureBindInput = l9.UserInputType == Enum.UserInputType.Keyboard or controllerInput
if mi and featureBindInput and l9.KeyCode ~= Enum.KeyCode.Unknown then mi = false
mg = l9.KeyCode
mh.Text = RaVeFeatureBindLabel(mg)
mh.TextColor3 = _G._RaVeThemeColor("accent2")
if kO._EndBindListen then kO._EndBindListen() end
if kO._OnRebind then kO._OnRebind(hU, mg.Name) end
if m6 then task.spawn(m6, mg) end elseif mPress
and not kO._BindingInProgress
and RaVeIsBindableInput(l9, mg) then task.spawn(mPress) end end)
return { Get = function()
return mg end, Set = function(H)
if typeof(H) == "EnumItem" then mg = H elseif type(H) == "string" then mg = Enum.KeyCode[H] else mg = nil end
mh.Text = RaVeFeatureBindLabel(mg)
if mg and kO._OnRebind then kO._OnRebind(hU, mg.Name) end
if m6 then task.spawn(m6, mg) end end, } end
function kO:Dropdown(hU, mR, m5, m6)
local mS = m5 or mR[1]
local mT = false
local dv = m1(44)
kv("TextLabel", { Parent = dv, Size = UDim2.new(0.45, 0, 0, 44), Position = UDim2.fromOffset(13, 0), BackgroundTransparency = 1, Text = hU, Font = Enum.Font.GothamMedium, TextSize = 13,
TextColor3 = kl, TextXAlignment = Enum.TextXAlignment.Left, })
local mU = kv("TextButton", { Parent = dv, Size = UDim2.fromOffset(120, 27), Position = UDim2.new(1, -130, 0, 8), BackgroundColor3 = _G._RaVeThemeColor("control"), Text = mS .. "  v",
Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = _G._RaVeThemeColor("accent2"), AutoButtonColor = false, BorderSizePixel = 0, }, { kA(7), kB(kk, 1, 0.45) })
local fq = kv( "Frame", { Parent = dv, Size = UDim2.new(1, -26, 0, 0), Position = UDim2.fromOffset(13, 44), BackgroundTransparency = 1, },
{ kv("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }) } )
local function mV()
for o, aS in ipairs(fq:GetChildren()) do if aS:IsA("TextButton") then aS:Destroy() end end
for o, mW in ipairs(mR) do local dm = mW == mS
local mX = kv("TextButton", { Parent = fq, Size = UDim2.new(1, 0, 0, 27), BackgroundColor3 = dm and kq(0) or _G._RaVeThemeColor("control"), Text = mW, Font = Enum.Font.GothamMedium, TextSize = 11,
TextColor3 = dm and kn or km, AutoButtonColor = false, BorderSizePixel = 0, }, { kA(7) })
if dm then kr(mX, "BackgroundColor3") end
mX.MouseButton1Click:Connect(function()
mS = mW
mU.Text = mS .. "  v"
mV()
if m6 then task.spawn(m6, mS) end end) end end
mU.MouseButton1Click:Connect(function()
mT = not mT
if mT then mV() end
kC( dv, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Size = UDim2.new(1, 0, 0, mT and 52 + #mR * 31 or 44) } )
mU.Text = mS .. (mT and "  ^" or "  v") end)
local function mY(a6)
mS = a6
mU.Text = mS .. (mT and "  ^" or "  v")
if mT then mV() end end
return { Get = function()
return mS end, SetVisual = mY, Set = function(a6)
mY(a6)
if m6 then task.spawn(m6, a6) end end, Card = dv, } end
function kO:ModeSelect(hU, mR, m5, m6)
local Y = 1
for aC, H in ipairs(mR) do if H == m5 then Y = aC
break end end
local dv = m1(46)
kv("TextLabel", { Parent = dv, Size = UDim2.new(1, -150, 1, 0), Position = UDim2.fromOffset(14, 0), BackgroundTransparency = 1, Text = hU, Font = Enum.Font.GothamMedium, TextSize = 14,
TextColor3 = kl, TextXAlignment = Enum.TextXAlignment.Left, })
local mZ = kv("TextLabel", { Parent = dv, Size = UDim2.new(0, 130, 1, 0), Position = UDim2.new(1, -144, 0, 0), BackgroundTransparency = 1, Text = mR[Y], Font = Enum.Font.GothamBold, TextSize = 13,
TextColor3 = kq(0), TextXAlignment = Enum.TextXAlignment.Right, })
kr(mZ, "TextColor3", nil, false)
local mU = kv("TextButton", { Parent = dv, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 2, })
local function md(H, mG)
for aC, fx in ipairs(mR) do if fx == H then Y = aC
break end end
mZ.Text = mR[Y]
if mG ~= false and m6 then task.spawn(m6, mR[Y]) end end
mU.MouseButton1Click:Connect(function()
Y = Y % #mR + 1
md(mR[Y]) end)
return { Get = function()
return mR[Y] end, Set = md, SetVisual = function(H)
md(H, false) end, Card = dv, } end
function kO:Backgrounds(mR, m5, m6)
local Y = math.clamp(tonumber(m5) or 1, 1, #mR)
local dv = m1(54)
local BG_GAP = 5
local mZ = kv("Frame", { Parent = dv, Name = "BackgroundStrip", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, -12, 1, -12), Position = UDim2.fromOffset(6, 6), ZIndex = 5, })
local mS = {}
local function mV()
for aC, mX in pairs(mS) do local dm = aC == Y
mX.BackgroundTransparency = dm and 0.1 or 0.42
local d9 = mX:FindFirstChildOfClass("UIStroke")
if d9 then d9.Color = dm and kq(0) or kk
d9.Transparency = dm and 0.1 or 0.55
d9.Thickness = dm and 1.15 or 1 end end end
for aC, fo in ipairs(mR) do local mX = kv("Frame", { Parent = mZ, Name = "Background" .. tostring(aC), BackgroundColor3 = _G._RaVeThemeColor("key"), BackgroundTransparency = 0.42, BorderSizePixel = 0,
Size = UDim2.new(1 / #mR, -BG_GAP, 1, 0), Position = UDim2.new((aC - 1) / #mR, BG_GAP / 2, 0, 0), ClipsDescendants = true, ZIndex = 6, }, { kA(8), kB(kk, 1, 0.55) })
kv("ImageLabel", { Parent = mX, Name = "Preview", BackgroundTransparency = 1, Image = "rbxassetid://" .. tostring(fo), ScaleType = Enum.ScaleType.Crop, Size = UDim2.fromScale(1, 1), ZIndex = 6,
}, { kA(8) })
local mU = kv("TextButton", { Parent = mX, Name = "Click", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), ZIndex = 9, })
mS[aC] = mX
mU.MouseButton1Click:Connect(function()
Y = aC
mV()
if m6 then task.spawn(m6, aC) end end) end
mV()
return { Get = function()
return Y end, Set = function(H, mG)
Y = math.clamp(tonumber(H) or 1, 1, #mR)
mV()
if mG ~= false and m6 then task.spawn(m6, Y) end end, Refresh = mV, Card = dv, } end
function kO:Cycle(hU, mR, m5, m6)
local Y = 1
for aC, H in ipairs(mR) do if H == m5 then Y = aC
break end end
local dv = m1(44)
kv("TextLabel", { Parent = dv, Size = UDim2.new(0.43, 0, 0, 44), Position = UDim2.fromOffset(13, 0), BackgroundTransparency = 1, Text = hU, Font = Enum.Font.GothamMedium, TextSize = 13,
TextColor3 = kl, TextXAlignment = Enum.TextXAlignment.Left, })
local mH = kv("TextButton", { Parent = dv, Size = UDim2.fromOffset(29, 27), Position = UDim2.new(1, -174, 0, 8), BackgroundColor3 = _G._RaVeThemeColor("control"), Text = "<",
Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = kl, AutoButtonColor = false, BorderSizePixel = 0, }, { kA(7), kB(kk, 1, 0.45) })
local mZ = kv("TextLabel", { Parent = dv, Size = UDim2.fromOffset(102, 27), Position = UDim2.new(1, -141, 0, 8), BackgroundColor3 = _G._RaVeThemeColor("control"), Text = mR[Y],
Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = _G._RaVeThemeColor("accent2"), BorderSizePixel = 0, }, { kA(7), kB(kk, 1, 0.45) })
local mI = kv("TextButton", { Parent = dv, Size = UDim2.fromOffset(29, 27), Position = UDim2.new(1, -35, 0, 8), BackgroundColor3 = _G._RaVeThemeColor("control"), Text = ">",
Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = kl, AutoButtonColor = false, BorderSizePixel = 0, }, { kA(7), kB(kk, 1, 0.45) })
local function md(H, mG)
for aC, fx in ipairs(mR) do if fx == H then Y = aC
break end end
mZ.Text = mR[Y]
if mG ~= false and m6 then task.spawn(m6, mR[Y]) end end
mH.MouseButton1Click:Connect(function()
Y = (Y - 2) % #mR + 1
md(mR[Y]) end)
mI.MouseButton1Click:Connect(function()
Y = Y % #mR + 1
md(mR[Y]) end)
return { Get = function()
return mR[Y] end, Set = function(H, mG)
md(H, mG) end, Card = dv, } end
task.spawn(function()
while kN.Parent do kp = (kp + 0.005) % 1
kQ.Rotation = (kQ.Rotation + 1.6) % 360
local m_ = 0.86 + 0.06 * math.sin(kp * math.pi * 2)
if kS then kS.ImageTransparency = m_ end
if kU then kU.ImageTransparency = m_ end
if kR then kR.ImageTransparency = m_ + 0.07 end
if kT then kT.ImageTransparency = m_ + 0.07 end
kW.Offset = Vector2.new(kp * 4 % 2 - 1, 0)
local n0 = j_.AbsolutePosition.Y
for aC = #ko, 1, -1 do local a4 = ko[aC]
if not a4.inst.Parent then table.remove(ko, aC) elseif not a4.cond or a4.cond() then local i8 = 0
if a4.wave then i8 = (a4.inst.AbsolutePosition.Y - n0) * 0.0026 end
pcall(function()
a4.inst[a4.prop] = kq(i8) end) end end
task.wait(0.025) end end)
local n1 = kv("Frame", { Parent = kN, Size = UDim2.fromOffset(122, 34), Position = UDim2.fromOffset(80, 0), BackgroundColor3 = _G._RaVeThemeColor("card"), BackgroundTransparency = 0.02,
BorderSizePixel = 0, Visible = false, Active = true, ZIndex = 40, }, { kA(12) })
local n2 = kB(_G._RaVeThemeColor("line"), 1, 0.55)
n2.Parent = n1
local n1s = kv("UIScale", { Parent = n1, Name = "TabScale", Scale = 1 })
local n3 = kv("TextLabel", { Parent = n1, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "CANDYDUELS", Font = kV.Font, TextSize = 11, TextColor3 = kq(0), })
kr(n3, "TextColor3", nil, false)
local n4 = false
local n5 = kv( "TextButton", { Parent = n1, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 41, } ) do local aY, n6, bo, l5, l8
n5.InputBegan:Connect(function(l9)
local b1 = l9.UserInputType
if not _G._CandyGuiLocked and (b1 == Enum.UserInputType.MouseButton1 or b1 == Enum.UserInputType.Touch) then aY, n6, bo, l5, l8 = true, l9.Position, n1.Position, false, l9
n4 = false end end)
b.InputChanged:Connect(function(l9)
if aY
and not _G._CandyGuiLocked
and (l9.UserInputType == Enum.UserInputType.MouseMovement or l9 == l8) then local b2 = l9.Position - n6
if math.abs(b2.X) > 5 or math.abs(b2.Y) > 5 then l5 = true
n4 = true end
n1.Position = UDim2.new(bo.X.Scale, bo.X.Offset + b2.X, bo.Y.Scale, bo.Y.Offset + b2.Y) end end)
b.InputEnded:Connect(function(l9)
if aY and (l9 == l8 or l9.UserInputType == Enum.UserInputType.MouseButton1) then aY, l8 = false, nil
n4 = l5 end end) end
local n7 = a8.uiHidden == true
local function n8()
if kO.GetWindowSize then return kO.GetWindowSize() end
return kJ, kK end
local n9Home = nil
local function n9Off(nHome, na)
return UDim2.new( nHome.X.Scale, nHome.X.Offset - (na + 80), nHome.Y.Scale, nHome.Y.Offset ) end
local function n9(da)
n7 = da
a8.uiHidden = da == true
pcall(a7)
local na, nb = n8()
if da then n9Home = j_.Position
kC( j_, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), { Position = n9Off(n9Home, na) } )
task.delay(0.3, function()
if n7 then j_.Visible = false
if n9Home then j_.Position = n9Home end
n1s.Scale = 0.82
n1.Visible = true
kC( n1s, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 } ) end end) else
kC(n1s, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.82 })
task.delay(0.1, function()
if not n7 then n1.Visible = false
n1s.Scale = 1 end end)
local nHome = n9Home or j_.Position
j_.Size = UDim2.fromOffset(na, nb)
j_.Position = n9Off(nHome, na)
j_.Visible = true
kC( j_, TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = nHome } ) end end
n5.MouseButton1Click:Connect(function()
task.defer(function()
if not n4 then n9(false) end
n4 = false end) end)
l0.MouseButton1Click:Connect(function()
n9(true) end)
b.InputBegan:Connect(function(l9, mj)
if mj then return end
if not kO._BindingInProgress and l9.KeyCode == kI then n9(not n7) end end)
kO.SetToggleKey = function(dk)
kI = dk end
kO.GetToggleKey = function()
return kI end
kO.Hide = function()
n9(true) end
kO.Destroy = function()
if kN then kN:Destroy() end end
local nc, nd = n8()
local nHome = j_.Position
local nAway = UDim2.new(nHome.X.Scale, nHome.X.Offset - (nc + 80), nHome.Y.Scale, nHome.Y.Offset)
local nSlide = false
local nShown = false
if n7 then j_.Size = UDim2.fromOffset(nc, 0)
j_.Visible = false elseif _G._RaVeSkipIntro then j_.Size = UDim2.fromOffset(nc, nd)
j_.Visible = false else j_.Size = UDim2.fromOffset(nc, nd)
j_.Position = nAway
j_.Visible = false
nSlide = true end
_G._RaVeRevealWindow = function()
if not _G._RaVeBootReady then _G._RaVeRevealPending = true
return end
if nShown then return end
nShown = true
_G._RaVeUIRevealed = true
if n7 then n1.Visible = true else j_.Visible = true
if nSlide then j_.Position = nAway
kC( j_, TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = nHome } ) end end
task.delay(0.28, function()
pcall(function()
local aHome = aq.Position
aq.Position = UDim2.new(aHome.X.Scale, aHome.X.Offset - 420, aHome.Y.Scale, aHome.Y.Offset)
ao.Enabled = true
kC( aq, TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = aHome } ) end) end)
if _G._CandyMobileGui then pcall(function()
_G._CandyMobileGui.Enabled = not a9.hidden end) end
task.delay(0.8, function()
if _G._CandyRevealPanels then pcall(_G._CandyRevealPanels) end end) end
return kO end
return kG end)()
_G._RaVeExecutorName = "Executor"
pcall(function()
local ne = identifyexecutor or getexecutorname
if type(ne) == "function" then local nf = ne()
if type(nf) == "string" and nf ~= "" then _G._RaVeExecutorName = nf end end end)
local kO = kg:CreateWindow({ Title = "CANDYDUELS", Sub = "discord.gg/candyduels  |   " .. _G._RaVeExecutorName,
ToggleKey = not k and (a8.uiKey and Enum.KeyCode[a8.uiKey] or Enum.KeyCode.LeftControl) or false, })
kO._BindOwners = {}
kO._BindEntries = {}
kO._BindingInProgress = false
kO._ClearSavedBind = function(cS)
if cS == "UI Toggle Key" or cS == "Close GUI Keybind" or cS == "Toggle UI" then a8.uiKey = nil else a8.keys[cS] = nil end end
kO._SaveBind = function(cS, bX)
if cS == "UI Toggle Key" or cS == "Close GUI Keybind" or cS == "Toggle UI" then
 a8.uiKey = bX
else
 a8.keys = a8.keys or {}
 a8.keys[cS] = bX
 _G._AdaptKbSave = _G._AdaptKbSave or {}
 _G._AdaptKbSave[cS] = bX
end
if _G._AdaptBootDone then task.defer(function() pcall(a7) end) end
end
kO._RegisterBind = function(cS, bX, ng, mDefault)
local nh = { Name = cS, Key = bX, Clear = ng }
kO._BindEntries[cS] = nh
if bX then local ni = kO._BindOwners[bX]
if ni and ni ~= nh then
ni.Key = nil
if ni.Clear then pcall(ni.Clear) end
kO._ClearSavedBind(ni.Name) end
kO._BindOwners[bX] = nh end
return nh end
kO._OnRebind = function(cS, bX)
local nh = kO._BindEntries[cS]
if not nh then return end
if nh.Key and kO._BindOwners[nh.Key] == nh then kO._BindOwners[nh.Key] = nil end
local ni = kO._BindOwners[bX]
if ni and ni ~= nh then ni.Key = nil
if ni.Clear then pcall(ni.Clear) end
kO._ClearSavedBind(ni.Name) end
nh.Key = bX
kO._BindOwners[bX] = nh
kO._SaveBind(cS, bX)
pcall(a7) end
kO._BeginBindListen = function(nj)
if kO._CancelBindListen then pcall(kO._CancelBindListen) end
kO._CancelBindListen = nj
kO._BindingInProgress = true end
kO._EndBindListen = function()
kO._CancelBindListen = nil
kO._BindingInProgress = false end
kO._GetSavedKey = function(cS)
return a8.keys[cS] end
if not k and a8.uiKey and Enum.KeyCode[a8.uiKey] then kO.SetToggleKey(Enum.KeyCode[a8.uiKey]) end do local function nk(cS, ke, bF, bX, m8)
local h_ = kO:Toggle(cS, kd(cS, ke), function(dm)
a8.on[cS] = dm
bF(dm)
pcall(a7) end, bX, m8)
return h_ end
kO.SetCategory("MAIN")
kO:Section("AUTO SPEED")
local nCarry
nCarry = nk("Auto Carry Speed", kd("Auto Carry Mode", false), function(dm)
a8.on["Auto Carry Mode"] = nil
_G._AdaptAutoCarry = dm
if dm then if _G._AdaptStartAutoCarry then _G._AdaptStartAutoCarry() end elseif _G._AdaptStopAutoCarry then _G._AdaptStopAutoCarry() end
if nCarry and nCarry.Refresh then nCarry.Refresh() end end, nil, true)
_G._AdaptAutoCarryVersionRow = kO:ModeRow("V1", "V2", _G._AdaptAutoCarryVersion == "V2", function(mK)
_G._AdaptAutoCarryVersion = mK and "V2" or "V1"
pcall(a7) end)
if nCarry.AddSub then nCarry.AddSub(_G._AdaptAutoCarryVersionRow.Card, function()
return nCarry.Get and nCarry.Get() == true end) end
if nCarry.HideExpander then nCarry.HideExpander() end
local nSpeedCards = {}
local function nModeName()
if _.family == "lagger" then return _.carry and "Lagger Carry" or "Lagger" end
return _.carry and "Normal Carry" or "Normal" end
_G._CandySpeedCarryAllowed = function(nCarryTarget)
if nCarryTarget then return true end
if _G._CandySafeBlockSpeedSwitch and _G._CandySafeBlockSpeedSwitch() then if _G._CandySafeNotifySpeedBlock then pcall(_G._CandySafeNotifySpeedBlock) end
return false end
return true end
local function nSetMode(H)
local nCarryTarget = (H == "Lagger Carry" or H == "Normal Carry")
if not _G._CandySpeedCarryAllowed(nCarryTarget) then return end
if H == "Lagger" then _.family, _.carry = "lagger", false elseif H == "Lagger Carry" then _.family, _.carry = "lagger", true elseif H == "Normal Carry" then _.family, _.carry = "normal", true else
_.family, _.carry = "normal", false end
if _G._RvRefreshSpeedModes then _G._RvRefreshSpeedModes() end
pcall(a7) end
local function nSpeedCard(nRow, nMode)
local dv = nRow and nRow.Card
if not dv then return end
local mU = Instance.new("TextButton")
mU.Name = "ModeSelect"
mU.BackgroundTransparency = 1
mU.Text = ""
mU.AutoButtonColor = false
mU.Size = UDim2.new(1, -76, 1, 0)
mU.Position = UDim2.fromOffset(0, 0)
mU.ZIndex = 2
mU.Parent = dv
mU.MouseButton1Click:Connect(function()
nSetMode(nMode) end)
table.insert(nSpeedCards, { stroke = dv:FindFirstChildOfClass("UIStroke"), mode = nMode, card = dv }) end
_G._CandySpeedCards = nSpeedCards
kO:Section("CHANGING SPEED")
kO:MethodRow("Speed Change Method", "V1", "V2", _G._RaVeSpeedMethod == "V2", function(mK)
_G._RaVeSpeedMethod = mK and "V2" or "V1"
pcall(a7) end)
kO:Section("NORMAL SPEED")
nSpeedCard(kO:Slider("Normal Speed", 16, 200, _.NS, function(a6)
_.NS = a6
pcall(a7) end, 0.1), "Normal")
nSpeedCard(kO:Slider("Carry Speed", 16, 200, _.CS, function(a6)
_.CS = a6
pcall(a7) end, 0.1), "Normal Carry")
kO:Section("LAGGER SPEED")
nSpeedCard(kO:Slider("Lagger Speed", 1, 100, _.LG_N, function(a6)
_.LG_N = a6
pcall(a7) end, 0.1), "Lagger")
nSpeedCard(kO:Slider("Lagger Carry Speed", 1, 100, _.LG_C, function(a6)
_.LG_C = a6
pcall(a7) end, 0.1), "Lagger Carry")
local function nModeFor(nFam, nCar)
if nFam == "lagger" then return nCar and "Lagger Carry" or "Lagger" end
return nCar and "Normal Carry" or "Normal" end
local function nFamilyCycle(nFam)
if _.family == nFam then nSetMode(nModeFor("normal", _.carry)) else nSetMode(nModeFor(nFam, _.carry)) end end
_G._RvCarryModeCycle = function()
if _G._RaVeSpeedMethod == "V2" then return nSetMode(nModeFor(_.family, not _.carry)) end
if _.family ~= "normal" then nSetMode("Normal Carry") else nSetMode(_.carry and "Normal" or "Normal Carry") end end
_G._RvLaggerModeCycle = function()
if _G._RaVeSpeedMethod == "V2" then return nFamilyCycle("lagger") end
if _.family ~= "lagger" then if _G._CandySafeBlockSpeedSwitch and _G._CandySafeBlockSpeedSwitch() then nSetMode("Lagger Carry") else nSetMode("Lagger") end else
nSetMode(_.carry and "Lagger" or "Lagger Carry") end end
_G._RvRefreshSpeedModes = function()
local nm = nModeName()
for o, nh in ipairs(nSpeedCards) do if nh.stroke then local dm = nh.mode == nm
nh.stroke.Color = dm and _G._RaVeThemeColor("accent") or _G._RaVeThemeColor("line")
nh.stroke.Transparency = dm and 0.1 or 0.4 end end end
_G._RvRefreshSpeedModes()
ag = "JUMP"
af = "full"
kO:Section("COMBAT")
nk("Infinite Jump", false, function(dm)
pcall(dl, dm) end)
nk("Anti Ragdoll", false, function(dm)
dn.enabled = dm
if dm then pcall(dp) else pcall(dt) end end) do local nq
local ANIMS = { "Off", "Unwalk", "Try Hard" }
for o, cS in ipairs(_G._RaVeAnimationPackList) do if cS ~= "Off" then table.insert(ANIMS, cS) end end
local function nr()
if _G._AdaptUnwalk then _G._AdaptUnwalk.enabled = false end
pcall(_G._AdaptStopUnwalk)
a8.on["Unwalk"] = false
_G._adaptLoadedUnwalk = false end
local function ns()
if _G._AdaptTryHard then _G._AdaptTryHard.enabled = false end
pcall(_G._AdaptStopTryHard)
a8.on["Try Hard Animation"] = false
_G._adaptLoadedTryHard = false end
local function nAnimName()
if _G._adaptLoadedUnwalk == true then return "Unwalk" end
if _G._adaptLoadedTryHard == true then return "Try Hard" end
return _G._AdaptAnimPack or "Off" end
nq = kO:Cycle("Animations", ANIMS, nAnimName(), function(dN)
nr()
ns()
if dN == "Unwalk" then pcall(_G._RaVeApplyAnimationPack, "Off")
if _G._AdaptUnwalk then _G._AdaptUnwalk.enabled = true end
_G._adaptLoadedUnwalk = true
a8.on["Unwalk"] = true
pcall(_G._AdaptStartUnwalk) elseif dN == "Try Hard" then pcall(_G._RaVeApplyAnimationPack, "Off")
if _G._AdaptTryHard then _G._AdaptTryHard.enabled = true end
_G._adaptLoadedTryHard = true
a8.on["Try Hard Animation"] = true
pcall(_G._AdaptApplyTryHard) else pcall(_G._RaVeApplyAnimationPack, dN) end
pcall(a7) end)
_G._RaVeAnimationSelector = nq end do kO.SetCategory("STEAL")
kO:Section("AUTO STEAL")
local nu
nu = kO:Toggle("Auto Steal", kd("Auto Steal", false), function(dm)
a8.on["Auto Steal"] = dm
y.AutoSteal = dm
x.AutoStealEnabled = dm
if _G._CandyRagdollStealUserSet then pcall(_G._CandyRagdollStealUserSet, dm) end
if dm then pcall(cD) else pcall(cE) end
if nu and nu.Refresh then nu.Refresh() end
pcall(a7) end, nil, true)
_G._CandyAutoStealToggle = nu
_G._RaVeStealRadii = _G._RaVeStealRadii or {}
local RAD = _G._RaVeStealRadii
RAD.normalV1 = tonumber(RAD.normalV1) or tonumber(x.StealRadius) or 62
RAD.normalV2 = tonumber(RAD.normalV2) or tonumber(x.StealRadius) or 62
RAD.normalV3 = tonumber(RAD.normalV3) or tonumber(x.StealRadius) or 62
RAD.semiV1 = tonumber(RAD.semiV1) or (bK and bK.CFG and bK.CFG.STEAL_RANGE) or 9
RAD.semiV2 = tonumber(RAD.semiV2) or (bK and bK.CFG and bK.CFG.STEAL_RANGE) or 9
local function nNormalKey()
if _G._AdaptNormalVersion == "V3" then return "normalV3" end
return _G._AdaptNormalVersion == "V2" and "normalV2" or "normalV1" end
local function nSemiKey()
return _G._AdaptSemiVersion == "V2" and "semiV2" or "semiV1" end
local nRadius
local function nTuneKind()
if _G._AdaptStealMode ~= "SEMI" and _G._AdaptNormalVersion == "V2" then return "stopAt" end
return nil end
local function nApplyRadii()
x.StealRadius = RAD[nNormalKey()]
if bK and bK.CFG then bK.CFG.STEAL_RANGE = RAD[nSemiKey()] end
if _G.CandyNormalAutoStealSetRadius then pcall(_G.CandyNormalAutoStealSetRadius, x.StealRadius) end
if nRadius then if _G._AdaptStealMode == "SEMI" then if nRadius.Label then nRadius.Label.Text = "Semi " .. (_G._AdaptSemiVersion or "V1") .. " Radius" end
nRadius.SetRange(1, 100, 0.1)
nRadius.SetVisual(RAD[nSemiKey()]) else if nRadius.Label then nRadius.Label.Text = "Normal " .. (_G._AdaptNormalVersion or "V1") .. " Radius" end
nRadius.SetRange(1, 120, 0.1)
nRadius.SetVisual(RAD[nNormalKey()]) end end
if _G._AdaptNormalV2StopRow and _G._AdaptNormalV2StopRow.SetVisual then pcall(_G._AdaptNormalV2StopRow.SetVisual, tostring(_G._AdaptNormalV2StopAt or 75)) end
if _G._AdaptNormalVersionRow and _G._AdaptNormalVersionRow.SetVisual then pcall(_G._AdaptNormalVersionRow.SetVisual, _G._AdaptNormalVersion or "V1") end end
_G._CandyRefreshStealRows = function()
pcall(nApplyRadii) end
local function nStealOn()
return nu and nu.Get and nu.Get() == true end
local function nv()
return _G._AdaptStealMode == "SEMI" end
local function nw()
return _G._AdaptStealMode ~= "SEMI" end
local function nvVer()
return nStealOn() and _G._AdaptStealMode == "SEMI" end
local function nwVer()
return nStealOn() and _G._AdaptStealMode ~= "SEMI" end
local nx = kO:ModeRow("NORMAL", "SEMI", nv(), function(mK)
_G._AdaptStealMode = mK and "SEMI" or "NORMAL"
nApplyRadii()
if nu.Refresh then nu.Refresh() end
if y.AutoSteal then pcall(cE)
pcall(cD) end
pcall(a7) end)
_G._AdaptSemiVersionRow = kO:ModeRow("V1", "V2", _G._AdaptSemiVersion == "V2", function(mK)
_G._AdaptSemiVersion = mK and "V2" or "V1"
nApplyRadii()
if nu.Refresh then nu.Refresh() end
if y.AutoSteal and _G._AdaptStealMode == "SEMI" then pcall(cE)
pcall(cD) end
pcall(a7) end)
_G._AdaptNormalVersionOrder = { "V1", "V2", "V3" }
_G._AdaptNormalVersionRow = kO:SegmentRow( _G._AdaptNormalVersionOrder, _G._AdaptNormalVersion or "V1", function(mK)
_G._AdaptNormalVersion = (mK == "V2" or mK == "V3") and mK or "V1"
nApplyRadii()
if nu.Refresh then nu.Refresh() end
if y.AutoSteal and _G._AdaptStealMode == "NORMAL" then pcall(cE)
pcall(cD) end
pcall(a7) end )
_G._AdaptNormalV2StopOrder = { "75", "80", "85", "90" }
_G._AdaptNormalV2StopRow = kO:SegmentRow( _G._AdaptNormalV2StopOrder, tostring(_G._AdaptNormalV2StopAt or 75), function(nStopText)
if _G._CandyStealSetNormalV2StopAt then pcall(_G._CandyStealSetNormalV2StopAt, tonumber(nStopText)) end
pcall(a7) end )
nRadius = kO:Slider("Normal V1 Radius", 1, 120, RAD[nNormalKey()], function(a6)
if _G._AdaptStealMode == "SEMI" then RAD[nSemiKey()] = a6
if bK and bK.CFG then bK.CFG.STEAL_RANGE = a6 end else RAD[nNormalKey()] = a6
x.StealRadius = a6
if _G.CandyNormalAutoStealSetRadius then pcall(_G.CandyNormalAutoStealSetRadius, a6) end end
pcall(a7) end)
local nRagdollOn = kd("Ragdoll Steal", true)
if _G._CandyRagdollStealSet then pcall(_G._CandyRagdollStealSet, nRagdollOn) end
a8.on["Ragdoll Steal"] = nRagdollOn
_G._CandyRagdollStealToggle = kO:Toggle("Ragdoll Steal", nRagdollOn, function(dm)
a8.on["Ragdoll Steal"] = dm
if _G._CandyRagdollStealSet then pcall(_G._CandyRagdollStealSet, dm) end
pcall(a7) end)
local function nStopVis()
return nStealOn() and nTuneKind() == "stopAt" end
nApplyRadii()
if nu.AddSub then nu.AddSub(nx.Card)
nu.AddSub(_G._AdaptSemiVersionRow.Card, nvVer)
nu.AddSub(_G._AdaptNormalVersionRow.Card, nwVer)
nu.AddSub(_G._AdaptNormalV2StopRow.Card, nStopVis)
nu.AddSub(nRadius.Card) end
if nu.HideExpander then nu.HideExpander() end end do kO.SetCategory("MAIN")
kO:Section("AIMBOT")
local nAimbotMode = (_G._AdaptBatMode == "BYPASS" or _G._AdaptBatMode == "CANDY_BYPASS") and "CANDY_BYPASS" or "DEFAULT"
local nAimbotModeRow = kO:ModeRow("DEFAULT", "CANDY BAT BYPASS", nAimbotMode == "CANDY_BYPASS", function(mK)
nAimbotMode = mK and "CANDY_BYPASS" or "DEFAULT"
_G._AdaptBatMode = nAimbotMode
a1.antiMode = nAimbotMode == "CANDY_BYPASS"
if a1.aimbot then pcall(hr) pcall(gQ) end
pcall(a7) end)
local nA
nA = kO:Toggle("Default", kd("Bat Aimbot", false), function(dm)
if dm and _G._CandySafeGateBlocked and _G._CandySafeGateBlocked() then a8.on["Bat Aimbot"] = false
a1.aimbot = false
a1.desync = false
if nA and nA.SetVisual then nA.SetVisual(false) end
pcall(hr)
return end
a8.on["Bat Aimbot"] = dm
a8.on["TP Bat"] = false
a1.aimbot = dm
a1.desync = false
a1.desyncSwing = false
a1.antiMode = nAimbotMode == "CANDY_BYPASS"
_G._AdaptBatMode = nAimbotMode
if dm then pcall(hR)
pcall(gQ) else pcall(hr) end
pcall(a7) end, nil, true)
local nH = nk("Auto Swing", kd("Auto Swing", a1.swing == true or _G._loadedOn_autoSwing == true), function(dm)
a1.swing = dm == true
a8.on["Auto Swing"] = a1.swing
pcall(a7)
end)
local nMirror = nk("Mirror TP Down", kd("Mirror TP", a1.tpMirror == true), function(dm)
a1.tpMirror = dm
_G._AdaptTPMirrorEnabled = dm == true
pcall(a7) end)
local nC = kO:Slider("Aimbot Speed", 1, 250, a1.aimSpd or 58, function(a6)
a1.aimSpd = a6
a1.bypassAimSpd = a6
pcall(a7) end, 0.1)
local nD = kO:Slider("Lagger Aimbot Speed", 1, 250, a1.laggerAimSpd or 40, function(a6)
a1.laggerAimSpd = a6
a1.bypassLaggerAimSpd = a6
pcall(a7) end, 0.1)
if nA.AddSub then nA.AddSub(nAimbotModeRow.Card)
nA.AddSub(nH.Card)
nA.AddSub(nMirror.Card)
nA.AddSub(nC.Card)
nA.AddSub(nD.Card) end end
kO.SetCategory("MAIN")
kO:Section("COUNTERS")
nk("Bat Counter", false, function(dm)
if dm then pcall(iH) else pcall(iI) end end)
nk("Medusa Counter", kd("Med Counter", false), function(dm)
a8.on["Med Counter"] = nil
fD = dm
if dm then pcall(iU) else pcall(iV) end end)
kO:Section("TELEPORT")
nk("Auto TP Down", false, function(dm)
ae.enabled = dm
if dm then pcall(j1) else pcall(j2) end end)
kO:Slider("Auto TP Height", 1, 100, ae and ae.height or 15, function(a6)
ae.height = a6
pcall(a7) end)
kO:Section("AUTO")
a8.on["Auto Left"] = nil
a8.on["Auto Right"] = nil
local nI, nJ
nI = nk("Auto Left", false, function(dm)
a8.on["Auto Left"] = nil
cP.L = dm
if dm then if cP.R then cP.stopR()
cP.R = false
if nJ then nJ.SetVisual(false) end end
cP.startL() else cP.stopL() end end)
nJ = nk("Auto Right", false, function(dm)
a8.on["Auto Right"] = nil
cP.R = dm
if dm then if cP.L then cP.stopL()
cP.L = false
if nI then nI.SetVisual(false) end end
cP.startR() else cP.stopR() end end)
cP.lRef, cP.rRef = nI, nJ
kO.SetCategory("MAIN")
kO:Section("ANTI DIE") do local AG = _G._CandyGuards or {}
_G._CandyGuards = AG
AG.autoDie = false
AG.autoFling = false
AG.prevAim = false
AG.last = 0
AG.tglDie = nil
AG.tglFling = nil
local function guardFlingApi()
return _G._CandyAntiFling or _G._AceAntiFling end
local function guardBusy()
local st = _G._AceInstaResetState
return (st and st.busy and (os.clock() - (st.busyAt or 0)) < 10) or false end
function AG.DieIsOn()
local antiDie = _G._CandyAntiDie
return (antiDie and antiDie.enabled == true and antiDie.loop ~= nil) or false end
function AG.SetDie(on)
on = on and true or false
local antiDie = _G._CandyAntiDie
local st = _G._AceInstaResetState
if st then st.wantDie = nil end
if on then if antiDie and antiDie.enabled and not antiDie.loop then antiDie.enabled = false end
if type(_G.startAntiDie) == "function" then pcall(_G.startAntiDie) elseif antiDie then antiDie.enabled = true end
else if type(_G.stopAntiDie) == "function" then pcall(_G.stopAntiDie) elseif antiDie then antiDie.enabled = false end end
a8.on["Anti Die"] = on
if AG.tglDie and AG.tglDie.SetVisual then pcall(AG.tglDie.SetVisual, AG.DieIsOn()) end end
function AG.FlingIsOn()
local af = guardFlingApi()
return (af and type(af.IsEnabled) == "function" and af.IsEnabled() == true) or false end
function AG.SetFling(on)
on = on and true or false
local af = guardFlingApi()
if af and type(af.SetEnabled) == "function" then pcall(af.SetEnabled, on) end
a8.on["Anti Fling"] = on
if AG.tglFling and AG.tglFling.SetVisual then pcall(AG.tglFling.SetVisual, on) end end
function AG.AimOn()
return (a1.aimbot or a1.desync) and true or false end
function AG.Sync()
if guardBusy() then return end
local aim = AG.AimOn()
if aim then if not AG.DieIsOn() then AG.autoDie = true
AG.SetDie(true) end
if not AG.FlingIsOn() then AG.autoFling = true
AG.SetFling(true) end
elseif AG.prevAim then if AG.autoDie then AG.autoDie = false
AG.SetDie(false) end
if AG.autoFling then AG.autoFling = false
AG.SetFling(false) end end
AG.prevAim = aim
if AG.tglDie and AG.tglDie.Get and AG.tglDie.SetVisual then local real = AG.DieIsOn()
if (AG.tglDie.Get() == true) ~= real then pcall(AG.tglDie.SetVisual, real) end end
if AG.tglFling and AG.tglFling.Get and AG.tglFling.SetVisual then local realFling = AG.FlingIsOn()
if (AG.tglFling.Get() == true) ~= realFling then pcall(AG.tglFling.SetVisual, realFling) end end end
AG.tglDie = nk("Anti Die", kd("Anti Die", true), function(dm)
if dm then AG.autoDie = false
AG.SetDie(true) elseif AG.AimOn() then AG.SetDie(true) else AG.SetDie(false) end end, "F1")
if AG.tglDie and AG.tglDie.Get then AG.autoDie = false
AG.SetDie(AG.tglDie.Get() == true) end
AG.tglFling = nk("Anti Fling", AG.FlingIsOn(), function(dm)
if dm then AG.autoFling = false
AG.SetFling(true) elseif AG.AimOn() then AG.SetFling(true) else AG.SetFling(false) end end)
if AG.watch then pcall(function()
AG.watch:Disconnect() end)
AG.watch = nil end
AG.watch = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
local now = os.clock()
if now - AG.last < 0.15 then return end
AG.last = now
AG.Sync() end))
AG.Sync() end
kO:Section("PROTECTION") do local SafeGui = g:FindFirstChildOfClass("PlayerGui") or g:WaitForChild("PlayerGui")
local SafeMode = { Enabled = false, Actions = {}, _connections = {}, _running = false, _lastCheck = 0,
_state = { countdown = false, holding = false, timerPhase = "unknown", timerStartUsed = false, timerRoundSeen = false, timerSawInactive = false, timerInactiveSince = nil, }, }
_G._CandySafeMode = SafeMode
local CARRY_MARKERS = { Stealing = true, Carrying = true, IsCarrying = true, HoldingBrainrot = true, HasBrainrot = true, }
local safeGuarded = { "Bat Aimbot", "TP Bat", "Auto Swing", "Auto Left", "Auto Right" }
local safeGuardSet = {}
for o, cS in ipairs(safeGuarded) do safeGuardSet[cS] = true end
local function safeDisconnect(connection)
if connection then pcall(function()
connection:Disconnect() end) end end
local function safeToggleRef(cS)
return kO._AllToggles and kO._AllToggles[cS] end
local safeTimerLabel = nil
local function safeResolveTimerLabel()
if safeTimerLabel and safeTimerLabel.Parent then return safeTimerLabel end
safeTimerLabel = nil
local top = SafeGui:FindFirstChild("DuelsMachineTopFrame", true)
local timer = top and top:FindFirstChild("Timer", true)
local label = timer and timer:FindFirstChild("Label", true)
if label and label:IsA("TextLabel") then safeTimerLabel = label end
return safeTimerLabel end
function SafeMode:IsHoldingBrainrotFast()
for marker in pairs(CARRY_MARKERS) do if g:GetAttribute(marker) == true then return true end end
local character = g.Character
if not character then return false end
for marker in pairs(CARRY_MARKERS) do if character:GetAttribute(marker) == true then return true end end
return false end
function SafeMode:IsHoldingBrainrot()
for marker in pairs(CARRY_MARKERS) do if g:GetAttribute(marker) == true then return true end end
local character = g.Character
if not character then return false end
for marker in pairs(CARRY_MARKERS) do if character:GetAttribute(marker) == true then return true end
local value = character:FindFirstChild(marker, true)
if value and value:IsA("BoolValue") and value.Value then return true end end
return false end
function SafeMode:IsRoundCountdownActive()
local state = self._state
local function inactive()
state.timerInactiveSince = state.timerInactiveSince or os.clock()
if os.clock() - state.timerInactiveSince >= 0.75 then state.timerPhase = "inactive"
state.timerStartUsed = false
state.timerRoundSeen = false
state.timerSawInactive = true end
return false end
local label = safeResolveTimerLabel()
if not label then return inactive() end
local node = label
while node and node ~= SafeGui do if node:IsA("GuiObject") and not node.Visible then return inactive() end
if node:IsA("ScreenGui") and not node.Enabled then return inactive() end
node = node.Parent end
local text = tostring(label.Text or ""):upper():gsub("<.->", ""):gsub("%s+", "")
state.timerInactiveSince = nil
if text == "READY" or text == "STARTING" or text == "GETREADY" then state.timerPhase, state.timerStartUsed, state.timerRoundSeen = "starting", true, false
return true end
if text == "GO" or text == "FIGHT" then state.timerPhase, state.timerStartUsed, state.timerRoundSeen = "round", true, true
return false end
local minutes, seconds = text:match("^(%d+):(%d+)$")
if minutes and seconds then local total = tonumber(minutes) * 60 + tonumber(seconds)
if total <= 0 then state.timerPhase, state.timerStartUsed, state.timerRoundSeen, state.timerSawInactive = "inactive", false, false, true else
state.timerPhase, state.timerStartUsed, state.timerRoundSeen = "round", true, true end
return false end
local number = tonumber(text)
if not number then return false end
if number > 10 then state.timerPhase, state.timerStartUsed, state.timerRoundSeen = "round", true, true
return false end
if number <= 0 then if state.timerRoundSeen then state.timerPhase, state.timerStartUsed, state.timerRoundSeen, state.timerSawInactive = "inactive", false, false, true end
return false end
if state.timerRoundSeen or state.timerStartUsed and state.timerPhase ~= "starting" then return false end
if state.timerPhase == "starting" then return true end
if not state.timerStartUsed and state.timerSawInactive then state.timerPhase, state.timerStartUsed, state.timerSawInactive = "starting", true, false
return true end
return false end
function SafeMode:GetBlockReason()
if not self.Enabled then return nil end
if self._state.countdown then return "ROUND COUNTDOWN" end
if self._state.holding then return "BRAINROT HELD" end
return nil end
function SafeMode:BindAction(cS, getter, setter, conflicts)
assert(type(cS) == "string", "SafeMode action name must be a string")
assert(type(getter) == "function", "SafeMode action getter must be a function")
assert(type(setter) == "function", "SafeMode action setter must be a function")
self.Actions[cS] = { get = getter, set = setter, conflicts = conflicts or {} } end
function SafeMode:_disable(action)
local entry = self.Actions[action]
if entry then pcall(entry.set, false) end end
function SafeMode:Request(action, wantsOn)
local entry = self.Actions[action]
if not entry then return false, "UNBOUND ACTION" end
if wantsOn ~= true then self:_disable(action)
return true end
local reason = self:GetBlockReason()
if reason then self:_disable(action)
return false, reason end
for o, other in ipairs(entry.conflicts) do self:_disable(other) end
entry.set(true)
return true end
function SafeMode:Toggle(action)
local entry = self.Actions[action]
return entry and self:Request(action, not entry.get()) or false end
local safeDimmed = false
local function safeApplyDim(on)
if safeDimmed == on then return end
safeDimmed = on
for o, cS in ipairs(safeGuarded) do local h_ = safeToggleRef(cS)
if h_ and h_.Card then h_.Card.BackgroundTransparency = on and 0.5 or 0.03 end end end
local safeSpeedDimmed = false
local function safeApplySpeedDim(on)
if safeSpeedDimmed == on then return end
safeSpeedDimmed = on
local cards = _G._CandySpeedCards
if type(cards) ~= "table" then return end
for o, nh in ipairs(cards) do if nh.card and (nh.mode == "Normal" or nh.mode == "Lagger") then nh.card.BackgroundTransparency = on and 0.5 or 0.03 end end end
function SafeMode:Evaluate()
local state = self._state
local countdown = self:IsRoundCountdownActive()
local holding = self:IsHoldingBrainrot()
state.countdown, state.holding = countdown, holding
if not self.Enabled then return end
local reason = self:GetBlockReason()
safeApplyDim(reason ~= nil)
safeApplySpeedDim(holding)
if not reason then return end
for action, entry in pairs(self.Actions) do if entry.get() then self:_disable(action) end end end
function SafeMode:SetEnabled(enabled)
self.Enabled = enabled == true
if not self.Enabled then safeApplyDim(false)
safeApplySpeedDim(false) else
self._state.countdown, self._state.holding = false, false
self:Evaluate() end
self:_refreshToggleUi() end
function SafeMode:_refreshToggleUi()
if self.Ref and self.Ref.SetVisual then pcall(self.Ref.SetVisual, self.Enabled) end end
function SafeMode:_watchCarryState()
local function evaluateSoon()
task.defer(function()
if SafeMode._running and SafeMode.Enabled then pcall(function()
SafeMode:Evaluate() end) end end) end
for marker in pairs(CARRY_MARKERS) do self._connections["player_" .. marker] = g:GetAttributeChangedSignal(marker):Connect(evaluateSoon) end
local function watchCharacter(character)
for key, connection in pairs(self._connections) do if key:sub(1, 5) == "char_" then safeDisconnect(connection)
self._connections[key] = nil end end
if not character then return end
for marker in pairs(CARRY_MARKERS) do self._connections["char_attr_" .. marker] = character:GetAttributeChangedSignal(marker):Connect(evaluateSoon) end
self._connections.char_added = character.DescendantAdded:Connect(LPH_NO_VIRTUALIZE(function(item)
if item:IsA("Tool") or CARRY_MARKERS[item.Name] then evaluateSoon() end end))
self._connections.char_removed = character.DescendantRemoving:Connect(function(item)
if item:IsA("Tool") or CARRY_MARKERS[item.Name] then evaluateSoon() end end) end
self._connections.character = g.CharacterAdded:Connect(function(character)
watchCharacter(character)
evaluateSoon() end)
watchCharacter(g.Character) end
function SafeMode:Start()
if self._running then return self end
self._running = true
self:_watchCarryState()
self._connections.monitor = d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
if not SafeMode.Enabled or os.clock() - SafeMode._lastCheck < 0.1 then return end
SafeMode._lastCheck = os.clock()
pcall(function()
SafeMode:Evaluate() end) end))
if self.Enabled then self:Evaluate() end
return self end
function SafeMode:Destroy()
self._running = false
for key, connection in pairs(self._connections) do safeDisconnect(connection)
self._connections[key] = nil end end
for o, cS in ipairs(safeGuarded) do SafeMode:BindAction(cS, function()
local h_ = safeToggleRef(cS)
return (h_ and h_.Get and h_.Get()) == true end, function(on)
local h_ = safeToggleRef(cS)
if h_ and h_.Set then pcall(h_.Set, on) end end) end
local safeGateAt = 0
local safeGateValue = false
local function safeGateBlocked()
if not SafeMode.Enabled then return false end
local now = os.clock()
if now - safeGateAt < 0.015 then return safeGateValue end
safeGateAt = now
local state = SafeMode._state
local countdown = false
local holding = false
pcall(function()
countdown = SafeMode:IsRoundCountdownActive() end)
pcall(function()
holding = SafeMode:IsHoldingBrainrotFast() or state.holding == true end)
state.countdown, state.holding = countdown, holding
safeGateValue = countdown or holding
return safeGateValue end
local function safeIsLocked()
return safeGateBlocked() end
local function safeForceStop(reason, remember)
for o, cS in ipairs(safeGuarded) do local entry = SafeMode.Actions[cS]
if entry and entry.get() then SafeMode:_disable(cS) end end end
local function safeBlockSpeedSwitch()
if not SafeMode.Enabled then return false end
return SafeMode:IsHoldingBrainrotFast() or SafeMode:IsHoldingBrainrot() end
SafeMode.IsLocked = safeIsLocked
SafeMode.GateBlocked = safeGateBlocked
SafeMode.ForceStop = safeForceStop
SafeMode.BlockSpeedSwitch = safeBlockSpeedSwitch
_G._CandySafeIsLocked = safeIsLocked
_G._CandySafeGateBlocked = safeGateBlocked
_G._CandySafeForceStop = safeForceStop
_G._CandySafeBlockSpeedSwitch = safeBlockSpeedSwitch
_G._CandySafeNotifySpeedBlock = nil
kO._IsToggleBlocked = function(cS)
return safeGuardSet[cS] == true and safeIsLocked() end
kO._OnToggleBlocked = function(cS)
local now = os.clock()
if now - (SafeMode._lastBlockNotify or 0) < 1.5 then return end
SafeMode._lastBlockNotify = now
pcall(function()
kO:Notify("SAFE MODE - " .. (SafeMode:GetBlockReason() or "LOCKED")) end) end
SafeMode.Ref = nk("Safe Mode", kd("Safe Mode", false), function(dm)
SafeMode:SetEnabled(dm) end)
SafeMode:Start() end
kO.SetCategory("KEYS")
local function nBindToggle(cS)
return function()
local targetName = cS == "Bat Aimbot" and "Default" or cS
local h_ = kO._AllToggles and kO._AllToggles[targetName]
if h_ and h_.Get and h_.Set then h_.Set(not h_.Get()) return end
if cS == "TP Bat" then
local enabled = not a1.desync
if enabled and _G._CandySafeGateBlocked and _G._CandySafeGateBlocked() then return end
a8.on["TP Bat"] = enabled
a8.on["Bat Aimbot"] = false
a1.desync = enabled
a1.aimbot = false
a1.desyncSwing = false
a1.antiMode = false
_G._AdaptBatMode = "TP"
if enabled then pcall(hL) else pcall(hR) end
pcall(a7) end end end
local function nKeyRow(hU, bF, ka)
local nSaved = kO._GetSavedKey(hU)
local nSavedValid = type(nSaved) == "string" and Enum.KeyCode[nSaved] ~= nil
return kO:KeyBind(hU, nSavedValid and nSaved or ka, function()
if _G._AdaptBootDone then pcall(a7) end end, bF, not nSavedValid) end
local function nKeyToggle(hU, cS, ka)
return nKeyRow(hU, nBindToggle(cS), ka) end
kO:Button("RESET ALL KEYBINDS", function()
for o, nh in pairs(kO._BindEntries or {}) do nh.Key = nil
if nh.Clear then pcall(nh.Clear) end end
kO._BindOwners = {}
a8.keys = {}
a8.uiKey = nil
if not k and kO.SetToggleKey then kO.SetToggleKey(Enum.KeyCode.LeftControl) end
if not k and _G._AceCloseGuiKeybind and _G._AceCloseGuiKeybind.Set then pcall(_G._AceCloseGuiKeybind.Set, Enum.KeyCode.LeftControl) end
pcall(a7) end)
kO:Section("SPEEDS")
nKeyRow("Carry Mode", function()
if _G._RvCarryModeCycle then _G._RvCarryModeCycle() end end, "Q")
nKeyRow("Lagger Mode", function()
if _G._RvLaggerModeCycle then _G._RvLaggerModeCycle() end end, "R")
kO:Section("DROP")
kO:Button("Drop Brainrot", function()
pcall(ie) end, "X")
kO:Section("RESET")
kO:Button("Insta Reset", function()
if type(_G._CandyInstaReset) == "function" then pcall(_G._CandyInstaReset) end end, "T")
kO:Section("TELEPORT")
kO:Button("TP Down", function()
pcall(i_) end, "F")
kO:Section("AIMBOT")
nKeyToggle("Bat Aimbot", "Bat Aimbot", "E")
nKeyToggle("TP Bat", "TP Bat", "V")
kO:Section("AUTO")
nKeyToggle("Auto Left", "Auto Left", "Z")
nKeyToggle("Auto Right", "Auto Right", "C")
if not k then kO:Section("INTERFACE")
_G._CandyCloseGuiKeybind = kO:KeyBind("Toggle UI", a8.uiKey or "LeftControl", function(dk)
if kO.SetToggleKey then kO.SetToggleKey(dk or Enum.KeyCode.LeftControl) end
a8.uiKey = dk and dk.Name or nil
pcall(a7) end) end
kO.SetCategory("SETTINGS")
kO:Section("UI CONFIG")
if kO.SetIdentityMode then kO.SetIdentityMode("PLAYER") end
_G._RaVeBackgroundSelector = kO:Backgrounds({ "94680144182829", "93659744087262", "115622428636678", "127317395744414", "138343989654861",
}, tonumber(kO.GetBackgroundSet and kO.GetBackgroundSet()) or 1, function(aC)
if kO.SetBackgroundSet then kO.SetBackgroundSet(tostring(aC)) end
pcall(a7) end)
kO.SetCategory("VISUALS")
kO:Section("FESTIVE")
kO.SetXmasMode(kd("Xmas Mode", false))
nk("Xmas Mode", kd("Xmas Mode", false), function(enabled)
kO.SetXmasMode(enabled)
a8.on["Xmas Mode"] = enabled == true
pcall(a7)
end)
nk("Xmas Song", xmasSongEnabled, function(enabled)
xmasSongEnabled = enabled == true
if _G._RaVeSetXmasSong then pcall(_G._RaVeSetXmasSong, xmasOn and xmasSongEnabled) end
pcall(a7)
end)
kO:Slider("Xmas Song Volume", 0, 3, _G._RaVeXmasSongVolume or 1, function(volume)
_G._RaVeXmasSongVolume = math.clamp(tonumber(volume) or 1, 0, 3)
local state = _G._RaVeXmasSongState
if state and state.sound then pcall(function() state.sound.Volume = _G._RaVeXmasSongVolume end) end
pcall(a7)
end, 0.1)
-- preload after UI is up so execute stays fast
task.defer(function()
task.wait(1.25)
if _G._RaVePreloadXmasBackground then pcall(_G._RaVePreloadXmasBackground) end
end)
kO:Section("X-RAY")
nk("X-Ray Suite", kd("X-Ray Suite", false), function(dm)
a8.on["X-Ray Suite"] = dm
if _G.setXRaySuite then pcall(_G.setXRaySuite, dm)
elseif _G._CandySetXRaySuite then pcall(_G._CandySetXRaySuite, dm) end
pcall(a7) end)
kO:Section("ESP")
_G._RaVeEspToggle = nk("Glow", kd("ESP", false), function(dm)
a8.on["ESP"] = nil
if _G._AdaptESPSetEnabled then pcall(_G._AdaptESPSetEnabled, dm) else _G._AdaptESPEnabled = dm end end, nil, true)
_G._RaVeBoxedEspToggle = nk("Box", kd("Boxed ESP", false), function(dm)
a8.on["Boxed ESP"] = nil
if _G._AdaptESPSetShowBox then pcall(_G._AdaptESPSetShowBox, dm) else _G._AdaptESPShowBox = dm end end)
_G._RaVeTracerToggle = nk("Tracer", kd("Show Tracker", kd("Show Tracer", false)), function(dm)
a8.on["Show Tracer"] = nil
a8.on["Show Tracker"] = nil
if _G._AdaptESPSetShowTracer then pcall(_G._AdaptESPSetShowTracer, dm) else _G._AdaptESPShowTracer = dm end end)
_G._RaVeRagdollCountdown = kd("Ragdoll Countdown", true)
_G._RaVeRagdollToggle = nk("Ragdoll Cooldown", _G._RaVeRagdollCountdown, function(dm)
a8.on["Ragdoll Countdown"] = nil
_G._RaVeRagdollCountdown = dm == true end)
if _G._RaVeEspToggle and _G._RaVeEspToggle.AddSub then
for o, nEspSub in ipairs({ _G._RaVeBoxedEspToggle, _G._RaVeTracerToggle, _G._RaVeRagdollToggle }) do
if nEspSub and nEspSub.Card then _G._RaVeEspToggle.AddSub(nEspSub.Card) end end
if _G._RaVeEspToggle.SetExpanded then _G._RaVeEspToggle.SetExpanded(false) end end
kO:Section("COSMETICS")
local nN = false
local function nO(f7)
local bz = f7 or g.Character
local mU = bz and bz:FindFirstChild("Head")
if not mU then return end
local nP = nN and 1 or 0
mU.Transparency = nP
mU.LocalTransparencyModifier = nP
for o, dq in ipairs(mU:GetChildren()) do if dq:IsA("Decal") or dq:IsA("Texture") then dq.Transparency = nP elseif dq:IsA("BasePart") then dq.Transparency = nP
dq.LocalTransparencyModifier = nP end end end
local function nQ(bz)
task.spawn(function()
bz:WaitForChild("Head", 10)
for o = 1, 40 do if not bz.Parent then break end
nO(bz)
task.wait(0.25) end end)
bz.DescendantAdded:Connect(LPH_NO_VIRTUALIZE(function()
if nN then task.defer(nO, bz) end end)) end
nk("Headless", false, function(dm)
nN = dm
nO()
pcall(a7) end)
if g.Character then nQ(g.Character) end
g.CharacterAdded:Connect(nQ)
_G._RaVeKorbloxSelector = kO:Cycle( "Korblox", { "Off", "Left", "Right", "Both" }, _G._RaVeKorbloxMode or "Off", function(e4)
pcall(_G._RaVeApplyKorblox, e4)
pcall(a7) end )
_G._RaVeHornsSelector = kO:Cycle("Hats", _G._RaVeHornOrder, _G._RaVeHornMode or "Off", function(e4)
pcall(_G._RaVeApplyHorns, e4)
pcall(a7) end)
kO:Section("SKY COLORS")
_G._RaVeSkyDropdown = kO:Cycle("Sky Color", _G._AdaptSkyOrder, _G._AdaptSkyMode or "Off", function(e4)
if e4 == "Off" then pcall(_G._AdaptStopSky) else pcall(_G._AdaptStartSky, e4) end
pcall(a7) end)
kO:Section("PROFORMANCE")
nk("Anti Lag", kd("Anti-Lag", false), function(dm)
a8.on["Anti-Lag"] = nil
a2.antilag = dm
if dm then pcall(dV) else pcall(dX) end end)
nk("Potato Graphics", false, function(dm)
a2.potato = dm
if dm then pcall(dZ) else pcall(e0) end end)
nk("Shinny Graphics", false, function(dm)
a2.shiny = dm
if dm then pcall(eT) else pcall(eU) end end)
nk("Dark Mode", false, function(dm)
pcall(_G._RaVeSetDarkMode, dm) end)
kO:SliderBar("Darkness", 0.5, 6, _G._RaVeDarkLevel or 2, function(a6)
pcall(_G._RaVeSetDarkLevel, a6)
pcall(a7) end, 0.1)
kO:Section("CAMERA")
nk("FOV", kd("FOV Change", false), function(dm)
a8.on["FOV Change"] = nil
a2.fov = dm
if dm then pcall(ek) else pcall(el) end end)
kO:SliderBar("FOV Value", 40, 120, a2.fovVal, function(a6)
a2.fovVal = a6
pcall(a7) end, 1)
nk("No Camera Collision", kd("No Cam Collision", false), function(dm)
a8.on["No Cam Collision"] = nil
a2.noCam = dm
if dm then pcall(eY) else pcall(f6) end end)
nk("Stretch Resolution", kd("Stretch Rez", false), function(dm)
a8.on["Stretch Rez"] = nil
a2.stretch = dm
if dm then pcall(eg) else pcall(ei) end end)
kO:SliderBar("Stretch Value", 0.3, 1.5, a2.stretchValue or 0.7, function(a6)
a2.stretchValue = math.clamp(tonumber(a6) or 0.7, 0.3, 1.5)
if a2.stretch then pcall(ei)
pcall(eg) end
pcall(a7) end, 0.05)
kO.SetCategory("SETTINGS")
if k then _G._RaVeUIScaleStepper = kO:Stepper( "GUI Scale", 0.5, 1.5, math.clamp((tonumber(_G._AdaptUIScale) or 100) / 100, 0.5, 1.5), function(H)
_G._AdaptUIScale = math.floor((tonumber(H) or 1) * 100 + 0.5)
if kO.SetUIScale then kO.SetUIScale(_G._AdaptUIScale) end
pcall(a7) end, 0.05 )
_G._RaVeStealBarScaleStepper = kO:Stepper( "Progress Bar Size", 0.5, 1.5, math.clamp((tonumber(_G._AdaptStealBarScale) or 100) / 100, 0.5, 1.5), function(H)
_G._RaVeSetStealBarScale(math.floor((tonumber(H) or 1) * 100 + 0.5))
pcall(a7) end, 0.05 ) else _G._RaVeUIScaleStepper = kO:Slider( "GUI Scale", 50, 150, math.clamp(_G._AdaptUIScale or 100, 50, 150), function(H)
_G._AdaptUIScale = math.floor(tonumber(H) or 100)
if kO.SetUIScale then kO.SetUIScale(_G._AdaptUIScale) end
pcall(a7) end, 1 )
_G._RaVeStealBarScaleStepper = kO:Slider( "Progress Bar Size", 50, 150, math.clamp(_G._AdaptStealBarScale or 100, 50, 150), function(H)
_G._RaVeSetStealBarScale(math.floor(tonumber(H) or 100))
pcall(a7) end, 1 ) end
if k then kO:Section("GUI")
a8.on["Lock GUI"] = nil
kO._MobileLockToggle = nk("Lock GUI", a9.locked, function(dm)
a8.on["Lock GUI"] = nil
if kO.SetLocked then kO.SetLocked(dm, false) end end)
kO:Section("MOBILE BUTTONS")
do
local nMobList = {
{ "instareset", "Insta Reset" },
{ "drop", "Drop" },
{ "autoleft", "Auto Left" },
{ "tpbat", "TP Bat" },
{ "aimbot", "Aimbot" },
{ "autoright", "Auto Right" },
{ "tpdown", "TP Down" },
{ "carry", "Carry Speed" },
{ "laggernormal", "Lagger Speed" },
{ "laggercarry", "Lagger Carry" },
}
local nMobGroup = kO:Group("Choose Mobile Buttons", false)
_G._RaVeMobilePickGroup = nMobGroup
_G._RaVeMobilePickRows = {}
for o, nMob in ipairs(nMobList) do
local nMobId = nMob[1]
local nMobRow = kO:PickRow(nMob[2], a9.buttons[nMobId] ~= false, function(dm)
a9.buttons[nMobId] = dm ~= false
if _G._RaVeSetMobileButtonShown then
pcall(_G._RaVeSetMobileButtonShown, nMobId, dm)
end
pcall(a7)
end)
_G._RaVeMobilePickRows[nMobId] = nMobRow
nMobGroup.AddSub(nMobRow.Card)
end
end
a8.on["Hide Mobile Buttons"] = nil
kO._MobileHideToggle = kO:Toggle("Hide Mobile Buttons", a9.hidden == true, function(dm)
if _G._CandySetMobileHidden then pcall(_G._CandySetMobileHidden, dm) else a9.hidden = dm == true end
pcall(a7) end)
a8.on["Circled Mobile Buttons"] = nil
kO._MobileCircleToggle = kO:Toggle("Circled Mobile Buttons", a9.circle == true, function(dm)
if _G._CandySetMobileCircle then pcall(_G._CandySetMobileCircle, dm) else a9.circle = dm == true end
pcall(a7) end)
_G._CandyMobileScaleStepper = kO:Stepper( "Mobile Buttons Size", 0.6, 1.5, math.clamp(tonumber(a9.scale) or 1, 0.6, 1.5), function(H)
if _G._CandySetMobileScale then pcall(_G._CandySetMobileScale, H) else a9.scale = math.clamp(tonumber(H) or 1, 0.6, 1.5) end
pcall(a7) end, 0.05 )
kO:Button("Reset Mobile Buttons", function()
a9.hidden, a9.circle, a9.scale = false, false, 1
if _G._CandySetMobileHidden then pcall(_G._CandySetMobileHidden, false) end
if _G._CandySetMobileCircle then pcall(_G._CandySetMobileCircle, false) end
if _G._CandySetMobileScale then pcall(_G._CandySetMobileScale, 1) end
if _G._CandyResetMobileButtons then pcall(_G._CandyResetMobileButtons) end
pcall(function()
kO._MobileHideToggle.SetVisual(false) end)
pcall(function()
kO._MobileCircleToggle.SetVisual(false) end)
pcall(function()
_G._CandyMobileScaleStepper.Set(1) end)
pcall(function()
kO:Notify("MOBILE BUTTONS RESET") end)
pcall(a7) end) end
kO:Section("INTRO")
_G._RaVeSkipIntroToggle = kO:Toggle("Skip Intro", _G._RaVeSkipIntro == true, function(dm)
_G._RaVeSkipIntro = dm == true
if _G._RaVeSkipIntro then pcall(_G._RaVeStopIntroSong)
pcall(_G._RaVeHideCardIntro)
if _G._RaVeRevealWindow then pcall(_G._RaVeRevealWindow) end end
pcall(a7) end)
_G._RaVeIntroSongSelector = kO:Cycle( "Intro Song", _G._RaVeIntroSongOrder, _G._RaVeIntroSong or "Song 1", function(fw)
_G._RaVeIntroSong = fw
pcall(_G._RaVePlayIntroSong, fw, true)
pcall(a7) end )
kO:Section("CONFIG")
kO:Button("Reset All Config", function()
_G._RaVeSettingsReset = true
for cS, h_ in pairs(kO._AllToggles or {}) do if h_ and h_.Set then pcall(h_.Set, false) end end
pcall(cE)
pcall(j2)
pcall(hr)
pcall(hR)
pcall(dt)
pcall(dl, false)
pcall(function()
cP.stopL()
cP.stopR() end)
a1.aimbot, a1.desync, a1.swing, a1.desyncSwing, a1.tpMirror = false, false, false, false, false
_G._AdaptTPMirrorEnabled = false
ae.enabled, y.AutoSteal = false, false
ae.height = 15
_.NS, _.CS, _.LG_N, _.LG_C, _.PL = 59.5, 28.8, 15, 24.5, 70
_G._RaVeSpeedMethod = "V1"
_.family, _.carry = "normal", false
x.StealRadius, x.StealDuration = 62, 1.3
_G._RaVeStealRadii = _G._RaVeStealRadii or {}
_G._RaVeStealRadii.normalV1 = 62
_G._RaVeStealRadii.normalV2 = 62
_G._RaVeStealRadii.normalV3 = 62
_G._RaVeStealRadii.semiV1 = 9
_G._RaVeStealRadii.semiV2 = 9
_G._CandyPanelPos = {}
_G._CandySpeedBypassPanel, _G._CandyLaggerPanel, _G._CandyPingLaggerPanel, _G._CandyAntiAntiPanel = false, false, false, false
if _G._CandyAntiAntiSetMode then pcall(_G._CandyAntiAntiSetMode, "Normal") end
if _G._CandyResetPanels then pcall(_G._CandyResetPanels) end
x.AutoStealEnabled = false
if _G._CandyRagdollStealSet then pcall(_G._CandyRagdollStealSet, true) end
if _G._CandyRagdollStealToggle and _G._CandyRagdollStealToggle.SetVisual then pcall(_G._CandyRagdollStealToggle.SetVisual, true) end
if bK and bK.CFG then bK.CFG.STEAL_RANGE = 9
bK.CFG.PRIME_RANGE = 80 end
_G._AdaptNormalV2StopAt = 75
if _G._CandyRefreshStealRows then pcall(_G._CandyRefreshStealRows) end
a1.aimSpd, a1.laggerAimSpd = 58, 40
a1.bypassAimSpd, a1.bypassLaggerAimSpd = 58, 40
a2.fovVal = 120
a2.stretchValue = 0.7
a8.on, a8.keys, a8.uiKey = {}, {}, nil
a8.uiHidden = false
a9.hidden, a9.circle, a9.scale, a9.positions, a9.locked = false, false, 1, {}, false
a9.layout = 2
_G._CandyGuiLocked = false
_G._AdaptKbSave, _G._AdaptCtrlSave = {}, {}
for o, nh in pairs(kO._BindEntries or {}) do nh.Key = nil
if nh.Clear then pcall(nh.Clear) end end
kO._BindOwners = {}
if kO.SetToggleKey then if k then kO.SetToggleKey(nil) else kO.SetToggleKey(Enum.KeyCode.LeftControl) end end
if not k and _G._CandyCloseGuiKeybind and _G._CandyCloseGuiKeybind.Set then pcall(_G._CandyCloseGuiKeybind.Set, Enum.KeyCode.LeftControl) end
_G._AdaptMainPos, _G._VlPbPos = nil, nil
if _G._RaVeApplyStealBarPos then pcall(_G._RaVeApplyStealBarPos) end
_G._AdaptUIScale = 100
_G._RaVeSetStealBarScale(100)
_G._KuRuLayoutMode = "TOP"
_G._KuRuIdentityMode = "PLAYER"
_G._KuRuBackgroundSet = "1"
if kO.SetUIScale then kO.SetUIScale(100) end
if kO.SetLayoutMode then kO.SetLayoutMode("TOP") end
if kO.SetIdentityMode then kO.SetIdentityMode("PLAYER") end
if kO.SetBackgroundSet then kO.SetBackgroundSet("1") end
pcall(function()
_G._RaVeUIScaleStepper.Set(k and 1 or 100) end)
pcall(function()
_G._RaVeBackgroundSelector.Set(1, false) end)
if kO.SetLocked then kO.SetLocked(false, false) end
if _G._CandySetMobileHidden then _G._CandySetMobileHidden(false) end
if _G._CandySetMobileCircle then _G._CandySetMobileCircle(false) end
if _G._CandySetMobileScale then _G._CandySetMobileScale(1) end
if _G._CandyResetMobileButtons then _G._CandyResetMobileButtons() end
pcall(function()
_G._RaVeStealBarScaleStepper.Set(k and 1 or 100) end)
pcall(function()
kO._MobileHideToggle.SetVisual(false) end)
pcall(function()
kO._MobileCircleToggle.SetVisual(false) end)
pcall(function()
_G._CandyMobileScaleStepper.Set(1) end)
_G._AdaptAnimPack = "Off"
pcall(_G._RaVeApplyAnimationPack, "Off")
_G._adaptLoadedUnwalk = false
_G._adaptLoadedTryHard = false
pcall(_G._AdaptStopUnwalk)
pcall(_G._AdaptStopTryHard)
pcall(function()
_G._RaVeAnimationSelector.Set("Off", false) end)
_G._AdaptSkyMode = "Off"
pcall(_G._AdaptStopSky)
pcall(function()
_G._RaVeSkyDropdown.Set("Off") end)
_G._RaVeKorbloxMode = "Off"
pcall(_G._RaVeClearKorblox)
pcall(function()
_G._RaVeKorbloxSelector.Set("Off", false) end)
_G._RaVeHornMode = "Off"
pcall(_G._RaVeClearHorns)
pcall(function()
_G._RaVeHornsSelector.Set("Off", false) end)
_G._RaVeSkipIntro = false
_G._RaVeIntroSong = "Song 1"
pcall(_G._RaVeStopIntroSong)
pcall(_G._RaVeHideCardIntro)
pcall(function()
_G._RaVeSkipIntroToggle.SetVisual(false) end)
pcall(function()
_G._RaVeIntroSongSelector.Set("Song 1", false) end)
_G._AdaptESPEnabled, _G._AdaptESPShowTracer, _G._AdaptESPShowBox = false, false, false
for o, nR in ipairs({ "CandyDuelsV2.json" }) do pcall(function()
if delfile and (not isfile or isfile(nR)) then delfile(nR) elseif writefile then writefile(nR, "{}") end end) end
task.delay(0.75, function()
_G._RaVeSettingsReset = false end) end)
if kO.SetBackgroundSet then kO.SetBackgroundSet(_G._KuRuBackgroundSet or "1") end end
(function()
local f8 = _G._CandyMobileGui
if f8 and f8.Parent then f8:Destroy() end
if not k then _G._CandyMobileGui = nil
_G._CandySetMobileHidden = function(H)
a9.hidden = H == true end
_G._RaVeSetMobileButtonShown = function(bX, H)
a9.buttons[bX] = H ~= false end
_G._CandySetMobileCircle = function(H)
a9.circle = H == true end
_G._CandySetMobileScale = function(H)
a9.scale = math.clamp(tonumber(H) or 1, 0.6, 1.5) end
_G._CandyResetMobileButtons = function()
a9.positions = {} end
_G._CandyRefreshMobileTheme = function() end
return end
a9.layout = 2
local nS = Instance.new("ScreenGui")
nS.Name = "CandyMobileButtons"
nS.ResetOnSpawn = false
nS.IgnoreGuiInset = true
nS.Enabled = _G._RaVeUIRevealed == true and not a9.hidden
_G._RaVeMountScreenGuiOnTop(nS, 1000003)
_G._CandyMobileGui = nS
local nT = {}
local nU = l and 50 or 66
local nV = l and 6 or 9
local function nW()
return math.floor(nU * math.clamp(tonumber(a9.scale) or 1, 0.6, 1.5) + 0.5) end
local function nY(nX, Y)
local lD = nW()
local cz = lD * 3 + nV * 2
local jd = lD * 4 + nV * 3
local nZ = -14 - cz + (Y - 1) * (lD + nV)
local n_ = -jd * 0.5 + (nX - 1) * (lD + nV)
return UDim2.new(1, nZ, 0.5, n_) end
local function o1(dz, ka)
local aW = a9.positions[dz]
if type(aW) == "table" and #aW == 4 then return UDim2.new(aW[1], aW[2], aW[3], aW[4]) end
return ka end
local function o2(dz, H)
a9.positions[dz] = { H.X.Scale, H.X.Offset, H.Y.Scale, H.Y.Offset } end
local function o3(cS)
-- Mobile buttons use feature names, while the desktop aimbot toggle is registered as "Default".
-- TP Bat is keybind-only, so provide the same start/stop path here instead of relying on a
-- missing entry in _AllToggles.
if cS == "Bat Aimbot" then
local h_ = kO._AllToggles and (kO._AllToggles["Bat Aimbot"] or kO._AllToggles["Default"])
if h_ and h_.Get and h_.Set then h_.Set(not h_.Get()) end
return end
if cS == "TP Bat" then
local enabled = not a1.desync
if enabled and _G._CandySafeGateBlocked and _G._CandySafeGateBlocked() then
if kO.Notify then pcall(function() kO:Notify("SAFE MODE - LOCKED") end) end
return end
a8.on["TP Bat"] = enabled
a8.on["Bat Aimbot"] = false
a1.desync = enabled
a1.aimbot = false
a1.desyncSwing = false
a1.antiMode = false
_G._AdaptBatMode = "TP"
if enabled then pcall(hL) else pcall(hR) end
pcall(a7)
return end
local h_ = kO._AllToggles and kO._AllToggles[cS]
if h_ and h_.Get and h_.Set then h_.Set(not h_.Get()) end end
local o4 = { { "instareset", "INSTA RESET", function()
if type(_G._CandyInstaReset) == "function" then pcall(_G._CandyInstaReset) end end, nil, 1, 1, }, { "drop", "DROP BR", function()
pcall(ie) end, nil, 1, 2, }, { "autoleft", "AUTO LEFT", function()
o3("Auto Left") end, function()
return cP.L end, 1, 3, }, { "tpbat", "TP BAT", function()
o3("TP Bat") end, function()
return a1.desync end, 2, 1, }, { "aimbot", "BAT AIMBOT", function()
o3("Bat Aimbot") end, function()
return a1.aimbot end, 2, 2, }, { "autoright", "AUTO RIGHT", function()
o3("Auto Right") end, function()
return cP.R end, 2, 3, }, { "tpdown", "TP DOWN", function()
pcall(i_) end, nil, 3, 2, }, { "carry", "CARRY SPEED", function()
local nCarryTarget = not (_.family == "normal" and _.carry)
if not _G._CandySpeedCarryAllowed(nCarryTarget) then return end
if _.family == "normal" and _.carry then _.family, _.carry = "normal", false else _.family, _.carry = "normal", true end
if _G._RvRefreshSpeedModes then _G._RvRefreshSpeedModes() end
pcall(a7) end, function()
return _.family == "normal" and _.carry end, 3, 3, }, { "laggernormal", "LAGGER NORMAL", function()
if not _G._CandySpeedCarryAllowed(false) then return end
if _.family == "lagger" and not _.carry then _.family, _.carry = "normal", false else _.family, _.carry = "lagger", false end
if _G._RvRefreshSpeedModes then _G._RvRefreshSpeedModes() end
pcall(a7) end, function()
return _.family == "lagger" and not _.carry end, 4, 2, }, { "laggercarry", "LAGGER CARRY", function()
local nCarryTarget = not (_.family == "lagger" and _.carry)
if not _G._CandySpeedCarryAllowed(nCarryTarget) then return end
if _.family == "lagger" and _.carry then _.family, _.carry = "normal", false else _.family, _.carry = "lagger", true end
if _G._RvRefreshSpeedModes then _G._RvRefreshSpeedModes() end
pcall(a7) end, function()
return _.family == "lagger" and _.carry end, 4, 3, }, }
local function o5(nh)
local J = _G._RaVeGetThemePalette()
local mL
if nh.getter then local ok, st = pcall(nh.getter)
mL = ok and st == true else mL = tick() < nh.flashUntil end
nh.button.BackgroundColor3 = mL and J.accent or Color3.fromRGB(6, 7, 9)
nh.button.TextColor3 = Color3.fromRGB(255, 255, 255)
nh.stroke.Transparency = 1
nh.corner.CornerRadius = a9.circle and UDim.new(1, 0) or UDim.new(0, 10)
nh.button.Visible = a9.buttons[nh.id] ~= false end
local function o6()
local lD = nW()
for o, nh in ipairs(nT) do nh.button.Size = UDim2.fromOffset(lD, lD)
nh.button.TextSize = l and math.max(8, math.floor(lD * 0.18)) or math.max(10, math.floor(lD * 0.16))
if not a9.positions[nh.id] then nh.button.Position = nY(nh.row, nh.column) end
o5(nh) end end
for Y, o7 in ipairs(o4) do local lM = Instance.new("TextButton")
lM.Name = "CandyMobile_" .. o7[1]
lM.Parent = nS
lM.Position = o1(o7[1], nY(o7[5], o7[6]))
lM.BackgroundColor3 = Color3.fromRGB(6, 7, 9)
lM.BorderSizePixel = 0
lM.AutoButtonColor = false
lM.Active = true
pcall(function()
lM.InputSink = Enum.InputSink.All end)
lM.Text = o7[2]
lM.TextWrapped = true
lM.TextColor3 = Color3.fromRGB(255, 255, 255)
lM.Font = Enum.Font.GothamBold
lM.ZIndex = 20
local kA = Instance.new("UICorner", lM)
local oStroke = Instance.new("UIStroke", lM)
oStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
local nh = { id = o7[1], button = lM, corner = kA, stroke = oStroke, action = o7[3], getter = o7[4], row = o7[5], column = o7[6], flashUntil = 0, }
table.insert(nT, nh)
local o8, o9, l5, l6, oa, l8 = false, false, false, nil, nil, nil
local function ob()
nh.flashUntil = tick() + 0.18
if not nh.getter then o5(nh) end
pcall(nh.action)
o5(nh) end
lM.InputBegan:Connect(function(p)
local b1 = p.UserInputType
if b1 == Enum.UserInputType.Touch or b1 == Enum.UserInputType.MouseButton1 then o8, o9, l5 = true, not _G._CandyGuiLocked, false
l6, oa, l8 = p.Position, lM.Position, p
ob() end end)
b.InputChanged:Connect(function(p)
if not o8 or not o9 or _G._CandyGuiLocked then return end
if p.UserInputType == Enum.UserInputType.MouseMovement or p == l8 then local oc = p.Position - l6
if math.abs(oc.X) >= 7 or math.abs(oc.Y) >= 7 then l5 = true
lM.Position = UDim2.new(oa.X.Scale, oa.X.Offset + oc.X, oa.Y.Scale, oa.Y.Offset + oc.Y) end end end)
b.InputEnded:Connect(function(p)
if o8 and (p == l8 or p.UserInputType == Enum.UserInputType.MouseButton1) then o8, l8 = false, nil
if l5 then o2(nh.id, lM.Position)
pcall(a7) end end end) end
_G._CandySetMobileHidden = function(H)
a9.hidden = H == true
nS.Enabled = not a9.hidden end
_G._RaVeSetMobileButtonShown = function(bX, H)
a9.buttons[bX] = H ~= false
for o, nh in ipairs(nT) do if nh.id == bX then nh.button.Visible = H ~= false end end end
_G._CandySetMobileCircle = function(H)
a9.circle = H == true
for o, nh in ipairs(nT) do o5(nh) end end
_G._CandySetMobileScale = function(H)
a9.scale = math.clamp(tonumber(H) or 1, 0.6, 1.5)
o6() end
_G._CandyResetMobileButtons = function()
a9.positions = {}
o6()
for Y, nh in ipairs(nT) do nh.button.Position = nY(nh.row, nh.column) end end
_G._CandyRefreshMobileTheme = function()
for o, nh in ipairs(nT) do o5(nh) end end
o6()
task.spawn(function()
while nS.Parent do for o, nh in ipairs(nT) do o5(nh) end
task.wait(0.08) end end) end)()
_G._AdaptBootDone = true
_G._RaVeBootReady = true
if _G._RaVeIntroPlaying and not _G._RaVeRevealPending then task.delay(9, function()
if _G._RaVeRevealWindow then pcall(_G._RaVeRevealWindow) end end) elseif _G._RaVeRevealWindow then pcall(_G._RaVeRevealWindow) end
task.spawn(function()
task.wait(0.3)
if _G._RaVeSettingsReset then return end
x.AutoStealEnabled = y.AutoSteal
if y.AutoSteal then pcall(cD) end
task.spawn(function()
while task.wait(3) do if y.AutoSteal then local nRunning = _G._CandyStealEngine and _G._CandyStealEngine() or {}
local nWant
if _G._AdaptStealMode == "SEMI" then nWant = _G._AdaptSemiVersion == "V2" and "semiV2" or "semiV1" else nWant = "normal" end
if #nRunning ~= 1 or nRunning[1] ~= nWant then pcall(cD) elseif nWant == "semiV1" and bK.Rescan then pcall(bK.Rescan) end end end end) end)
task.spawn(function()
task.wait(1)
pcall(a7) end)
_G._CandyLagger = _G._CandyLagger or { enabled = false, key = nil }
_G._CandyBypass = _G._CandyBypass or { enabled = false, power = k and 72000 or 97000, key = nil }
_G._CandyPingLagger = _G._CandyPingLagger
or { enabled = false, speed = 100000, interval = 0.125, autoBrainrot = false, key = nil }
if _G._CandyAntiAntiRuntime and _G._CandyAntiAntiRuntime.Stop then pcall(_G._CandyAntiAntiRuntime.Stop) end
_G._CandyAntiAntiDesync = _G._CandyAntiAntiDesync or { mode = "Normal", key = nil } ;(function()
local candyAntiAntiState = _G._CandyAntiAntiDesync
candyAntiAntiState.enabled = false
candyAntiAntiState.spamActive = false
candyAntiAntiState.mode = candyAntiAntiState.mode == "Spam" and "Spam" or "Normal"
if candyAntiAntiState.key == nil then candyAntiAntiState.key = "L" end
local TARGET_POS = Vector3.new(0, 999999999999999999, 0)
local SPAM_ENABLE_TIME = 0.5
local SPAM_DISABLE_TIME = 0.5
local antiHumanoid, antiRoot, antiDummy
local antiRuntime = { alive = true, generation = 0 }
_G._CandyAntiAntiRuntime = antiRuntime
local function antiRefresh()
if _G._CandyAntiAntiRefreshVisual then pcall(_G._CandyAntiAntiRefreshVisual) end end
local function antiSetupDummy()
if antiDummy then pcall(function()
antiDummy:Destroy() end) end
antiDummy = Instance.new("Part")
antiDummy.Name = "AcePhysicsRoot"
antiDummy.Size = Vector3.new(1, 1, 1)
antiDummy.CanCollide = false
antiDummy.CanQuery = false
antiDummy.CanTouch = false
antiDummy.Transparency = 1
antiDummy.CFrame = CFrame.new(TARGET_POS)
antiDummy.Parent = workspace end
local function antiSetupCharacter(character)
local humanoid = character and character:WaitForChild("Humanoid", 5)
local root = character and character:WaitForChild("HumanoidRootPart", 5)
if antiRuntime.alive and character == g.Character then antiHumanoid = humanoid
antiRoot = root end end
local function antiRestorePhysicsRoot(root)
root = root or antiRoot
if root and root.Parent and sethiddenproperty then pcall(function()
sethiddenproperty(root, "PhysicsRepRootPart", root) end) end end
local antiApplySpoof = LPH_NO_VIRTUALIZE(function()
if not ( antiRuntime.alive
and candyAntiAntiState.enabled
and antiHumanoid
and antiRoot
and antiRoot.Parent ) then return end
if not antiDummy or not antiDummy.Parent then antiSetupDummy() end
antiDummy.CFrame = CFrame.new(TARGET_POS)
if sethiddenproperty then pcall(function()
sethiddenproperty(antiRoot, "PhysicsRepRootPart", antiDummy) end) end end)
local function antiControlActive()
if candyAntiAntiState.mode == "Spam" then return candyAntiAntiState.spamActive end
return candyAntiAntiState.enabled end
local function antiSetPulse(state)
candyAntiAntiState.enabled = state == true
if candyAntiAntiState.enabled then if not antiDummy or not antiDummy.Parent then antiSetupDummy() end
antiApplySpoof() else antiRestorePhysicsRoot() end
antiRefresh() end
local function antiStopSpam()
candyAntiAntiState.spamActive = false
antiRuntime.generation = antiRuntime.generation + 1
antiSetPulse(false) end
local function antiStartSpam()
if candyAntiAntiState.spamActive or not antiRuntime.alive then return end
candyAntiAntiState.spamActive = true
antiRuntime.generation = antiRuntime.generation + 1
local generation = antiRuntime.generation
antiRefresh()
task.spawn(function()
while antiRuntime.alive
and candyAntiAntiState.spamActive
and antiRuntime.generation == generation do antiSetPulse(true)
task.wait(SPAM_ENABLE_TIME)
if not ( antiRuntime.alive
and candyAntiAntiState.spamActive
and antiRuntime.generation == generation ) then break end
antiSetPulse(false)
task.wait(SPAM_DISABLE_TIME) end end) end
local function antiSetControl(state)
state = state == true
if candyAntiAntiState.mode == "Spam" then if state then antiStartSpam() else antiStopSpam() end else if candyAntiAntiState.spamActive then antiStopSpam() end
antiSetPulse(state) end
antiRefresh() end
_G._CandyAntiAntiSetEnabled = antiSetControl
_G._CandyAntiAntiToggle = function()
antiSetControl(not antiControlActive()) end
_G._CandyAntiAntiSetMode = function(mode)
mode = mode == "Spam" and "Spam" or "Normal"
if candyAntiAntiState.mode ~= mode then antiSetControl(false)
candyAntiAntiState.mode = mode end
antiRefresh() end
_G._CandyAntiAntiIsActive = antiControlActive
antiRuntime.characterConnection = g.CharacterAdded:Connect(function(character)
antiRestorePhysicsRoot()
antiHumanoid, antiRoot = nil, nil
task.spawn(antiSetupCharacter, character) end)
if g.Character then task.spawn(antiSetupCharacter, g.Character) end
antiRuntime.heartbeatConnection = d.Heartbeat:Connect(antiApplySpoof)
antiRuntime.Stop = function()
antiRuntime.alive = false
antiRuntime.generation = antiRuntime.generation + 1
candyAntiAntiState.spamActive = false
candyAntiAntiState.enabled = false
antiRestorePhysicsRoot()
for o, connectionName in ipairs({ "characterConnection", "heartbeatConnection" }) do local connection = antiRuntime[connectionName]
if connection then pcall(function()
connection:Disconnect() end)
antiRuntime[connectionName] = nil end end
if antiDummy then pcall(function()
antiDummy:Destroy() end)
antiDummy = nil end
if antiRuntime.gui then pcall(function()
antiRuntime.gui:Destroy() end)
antiRuntime.gui = nil end
antiRefresh() end end)() do local function pal(I)
return _G._RaVeThemeColor(I) end
local PANEL_W = l and 176 or 215
local ROW_H = 34
local pnlRefresh = {}
local function pnlCorner(dv, r)
local co = Instance.new("UICorner", dv)
co.CornerRadius = UDim.new(0, r)
return co end
local function pnlStroke(dv, col, th, tr)
local st = Instance.new("UIStroke", dv)
st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
st.Color = col
st.Thickness = th or 1
st.Transparency = tr or 0.4
return st end
local pnlHomes = {}
local function pnlDrag(frame, handle, cS)
local held, from, start, ref
pnlHomes[cS] = { frame = frame, home = frame.Position }
local saved = _G._CandyPanelPos and _G._CandyPanelPos[cS]
if type(saved) == "table" and #saved == 4 then frame.Position = UDim2.new(saved[1], saved[2], saved[3], saved[4]) end
handle.InputBegan:Connect(function(p)
if _G._CandyGuiLocked then return end
local t = p.UserInputType
if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then held, from, start, ref = true, p.Position, frame.Position, p end end)
b.InputChanged:Connect(function(p)
if not held or _G._CandyGuiLocked then return end
if p.UserInputType == Enum.UserInputType.MouseMovement or p == ref then local dl = p.Position - from
frame.Position = UDim2.new(start.X.Scale, start.X.Offset + dl.X, start.Y.Scale, start.Y.Offset + dl.Y) end end)
b.InputEnded:Connect(function(p)
if held and (p == ref or p.UserInputType == Enum.UserInputType.MouseButton1) then held, ref = false, nil
local la = frame.Position
_G._CandyPanelPos = _G._CandyPanelPos or {}
_G._CandyPanelPos[cS] = { la.X.Scale, la.X.Offset, la.Y.Scale, la.Y.Offset }
pcall(a7) end end) end
local function newPanel(cS, hU, anchorX, onClose, anchorY)
local gui = Instance.new("ScreenGui")
gui.Name = cS
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Enabled = false
_G._RaVeMountScreenGuiOnTop(gui, 999998)
local card = Instance.new("Frame", gui)
card.Name = "Panel"
card.AnchorPoint = Vector2.new(0.5, 0.5)
card.Position = UDim2.new(0.5, anchorX, 0.5, anchorY or 0)
card.Size = UDim2.fromOffset(PANEL_W, 60)
card.BackgroundColor3 = pal("card")
card.BackgroundTransparency = 0.02
card.BorderSizePixel = 0
card.AutomaticSize = Enum.AutomaticSize.Y
card.ZIndex = 60
pnlCorner(card, 10)
local cardStroke = pnlStroke(card, pal("line"), 1.2, 0.28)
local cardGradient = Instance.new("UIGradient", card)
cardGradient.Name = "PanelGradient"
cardGradient.Rotation = 135
cardGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, pal("cardAlt")), ColorSequenceKeypoint.new(0.48, pal("card")), ColorSequenceKeypoint.new(1, pal("shadow")), })
cardGradient.Transparency = NumberSequence.new(0.08)
local pad = Instance.new("UIPadding", card)
pad.PaddingTop = UDim.new(0, 10)
pad.PaddingBottom = UDim.new(0, 10)
pad.PaddingLeft = UDim.new(0, 10)
pad.PaddingRight = UDim.new(0, 10)
local list = Instance.new("UIListLayout", card)
list.Padding = UDim.new(0, 8)
list.SortOrder = Enum.SortOrder.LayoutOrder
local bar = Instance.new("Frame", card)
bar.Name = "TitleBar"
bar.BackgroundTransparency = 1
bar.Size = UDim2.new(1, 0, 0, 30)
bar.LayoutOrder = 0
bar.ZIndex = 61
local title = Instance.new("TextLabel", bar)
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(2, 0)
title.Size = UDim2.new(1, -50, 0, 17)
title.Text = string.upper(hU)
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBlack
title.TextSize = 13
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 62
local subtitle = Instance.new("TextLabel", bar)
subtitle.Name = "Subtitle"
subtitle.BackgroundTransparency = 1
subtitle.Position = UDim2.fromOffset(2, 16)
subtitle.Size = UDim2.new(1, -50, 0, 12)
subtitle.Text = "MODULE  /  READY TO CONFIGURE"
subtitle.TextColor3 = pal("dim")
subtitle.Font = Enum.Font.GothamMedium
subtitle.TextSize = 8
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.ZIndex = 62
local accentBar = Instance.new("Frame", bar)
accentBar.Name = "AccentBar"
accentBar.Position = UDim2.fromOffset(-6, 4)
accentBar.Size = UDim2.fromOffset(3, 22)
accentBar.BackgroundColor3 = pal("accent")
accentBar.BorderSizePixel = 0
accentBar.ZIndex = 63
pnlCorner(accentBar, 2)
local drag = Instance.new("TextButton", bar)
drag.BackgroundTransparency = 1
drag.Text = ""
drag.AutoButtonColor = false
drag.Size = UDim2.new(1, -46, 1, 0)
drag.ZIndex = 61
pnlDrag(card, drag, cS)
local body = Instance.new("Frame", card)
body.Name = "Body"
body.BackgroundTransparency = 1
body.Size = UDim2.new(1, 0, 0, 0)
body.AutomaticSize = Enum.AutomaticSize.Y
body.LayoutOrder = 2
body.ZIndex = 60
local bodyList = Instance.new("UIListLayout", body)
bodyList.Padding = UDim.new(0, 8)
bodyList.SortOrder = Enum.SortOrder.LayoutOrder
Instance.new("UIPadding", body).PaddingTop = UDim.new(0, 8)
local collapse = Instance.new("TextButton", bar)
collapse.Name = "Collapse"
collapse.AnchorPoint = Vector2.new(1, 0.5)
collapse.Position = UDim2.new(1, -24, 0.5, 1)
collapse.Size = UDim2.fromOffset(20, 20)
collapse.BackgroundColor3 = pal("key")
collapse.BorderSizePixel = 0
collapse.AutoButtonColor = false
collapse.Text = "\u{25BC}"
collapse.TextColor3 = pal("accent2")
collapse.Font = Enum.Font.GothamBold
collapse.TextSize = 10
collapse.ZIndex = 63
pnlCorner(collapse, 6)
local collapsed = false
collapse.MouseButton1Click:Connect(function()
collapsed = not collapsed
body.Visible = not collapsed
collapse.Text = collapsed and "\u{25B2}" or "\u{25BC}" end)
local closeBtn = Instance.new("TextButton", bar)
closeBtn.Name = "Close"
closeBtn.AnchorPoint = Vector2.new(1, 0.5)
closeBtn.Position = UDim2.new(1, 0, 0.5, 1)
closeBtn.Size = UDim2.fromOffset(20, 20)
closeBtn.BackgroundColor3 = pal("key")
closeBtn.BorderSizePixel = 0
closeBtn.AutoButtonColor = false
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 11
closeBtn.ZIndex = 63
pnlCorner(closeBtn, 6)
closeBtn.MouseButton1Click:Connect(function()
gui.Enabled = false
if onClose then pcall(onClose) end end)
local lit = false
local function setLit(on)
lit = on == true
cardStroke.Color = lit and pal("accent") or pal("line")
cardStroke.Transparency = lit and 0.1 or 0.35
cardStroke.Thickness = lit and 1.6 or 1 end
table.insert(pnlRefresh, function()
card.BackgroundColor3 = pal("card")
collapse.BackgroundColor3 = pal("key")
collapse.TextColor3 = pal("accent2")
closeBtn.BackgroundColor3 = pal("key")
setLit(lit) end)
return gui, body, card, setLit end
local function addHeading(card, order, hU)
local lbl = Instance.new("TextLabel", card)
lbl.Name = hU
lbl.BackgroundTransparency = 1
lbl.Size = UDim2.new(1, 0, 0, 14)
lbl.LayoutOrder = order
lbl.Text = string.upper(hU)
lbl.TextColor3 = pal("accent2")
lbl.Font = Enum.Font.GothamBlack
lbl.TextSize = 10
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.ZIndex = 62
table.insert(pnlRefresh, function()
lbl.TextColor3 = pal("accent2") end)
return lbl end
local function addPower(card, order, onFlip, setLit)
local btn = Instance.new("TextButton", card)
btn.Name = "PowerButton"
btn.Size = UDim2.new(1, 0, 0, 36)
btn.LayoutOrder = order
btn.BackgroundColor3 = pal("control")
btn.BackgroundTransparency = 0.04
btn.BorderSizePixel = 0
btn.AutoButtonColor = false
btn.Text = "Enable"
btn.TextColor3 = Color3.fromRGB(245, 245, 250)
btn.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
btn.TextStrokeTransparency = 0.55
btn.Font = Enum.Font.GothamBlack
btn.TextSize = 13
btn.ZIndex = 64
pnlCorner(btn, 8)
local btnGradient = Instance.new("UIGradient", btn)
btnGradient.Rotation = 0
btnGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, pal("control")), ColorSequenceKeypoint.new(1, pal("key")), })
local btnStroke = pnlStroke(btn, pal("line"), 1, 0.42)
local api = {}
function api.SetVisual(on)
btn.Text = on and "Disable" or "Enable"
c:Create(btn, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundColor3 = on and pal("accent") or pal("control"), TextColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(245, 245, 250), TextTransparency = 0, TextStrokeTransparency = on and 0.35 or 0.55, }):Play()
btnStroke.Color = on and pal("accent") or pal("line")
btnStroke.Transparency = on and 0.1 or 0.5
if setLit then setLit(on) end end
btn.MouseButton1Click:Connect(function()
onFlip() end)
table.insert(pnlRefresh, function()
api.Refresh() end)
local originalSetVisual = api.SetVisual
api.SetVisual = function(on)
originalSetVisual(on)
btn.TextTransparency = 0
btn.TextColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(245, 245, 250)
btn.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
btn.TextStrokeTransparency = on and 0.35 or 0.55 end
return api, btn end
local function addRow(card, order, hU, chipW)
local row = Instance.new("Frame", card)
row.Name = hU
row.Size = UDim2.new(1, 0, 0, ROW_H)
row.LayoutOrder = order
row.BackgroundColor3 = pal("key")
row.BorderSizePixel = 0
row.ZIndex = 61
pnlCorner(row, 8)
local rowStroke = pnlStroke(row, pal("line"), 1, 0.55)
local label = Instance.new("TextLabel", row)
label.BackgroundTransparency = 1
label.Position = UDim2.fromOffset(10, 0)
label.Size = UDim2.new(1, -(chipW + 20), 1, 0)
label.Text = hU
label.TextColor3 = Color3.fromRGB(238, 238, 238)
label.Font = Enum.Font.GothamMedium
label.TextSize = 12
label.TextXAlignment = Enum.TextXAlignment.Left
label.ZIndex = 62
table.insert(pnlRefresh, function()
row.BackgroundColor3 = pal("key")
rowStroke.Color = pal("line") end)
return row end
local function addChip(row, chipW, txt, editable)
local chip
if editable then chip = Instance.new("TextBox", row)
chip.ClearTextOnFocus = false else chip = Instance.new("TextButton", row)
chip.AutoButtonColor = false end
chip.Name = "Chip"
chip.AnchorPoint = Vector2.new(1, 0.5)
chip.Position = UDim2.new(1, -8, 0.5, 0)
chip.Size = UDim2.fromOffset(chipW, 22)
chip.BackgroundColor3 = pal("accent")
chip.BackgroundTransparency = 0.04
chip.BorderSizePixel = 0
chip.Text = txt
chip.TextColor3 = Color3.fromRGB(255, 255, 255)
chip.Font = Enum.Font.GothamBold
chip.TextSize = 11
chip.ZIndex = 63
pnlCorner(chip, 7)
local chipStroke = pnlStroke(chip, pal("pale"), 1, 0.55)
table.insert(pnlRefresh, function()
chip.BackgroundColor3 = pal("accent")
chipStroke.Color = pal("pale") end)
return chip end
local function bindKey(chip, store, cS, onPress)
local listening = false
local function draw()
local keyCode = store.key and Enum.KeyCode[store.key]
chip.Text = keyCode and RaVeFeatureBindLabel(keyCode) or store.key or "None" end
local usedDefaultBind = true
if kO and kO._GetSavedKey then local saved = kO._GetSavedKey(cS)
if saved and Enum.KeyCode[saved] then store.key = saved
usedDefaultBind = false end end
draw()
RaVeTrackBindRefresher(chip, draw)
if kO and kO._RegisterBind then kO._RegisterBind(cS, store.key, function()
store.key = nil
draw() end, usedDefaultBind) end
chip.MouseButton1Click:Connect(function()
if kO and kO._BeginBindListen then kO._BeginBindListen(function()
listening = false
draw() end) end
listening = true
chip.Text = "..." end)
b.InputBegan:Connect(function(p, gp)
local controllerInput = RaVeIsControllerBindInput(p)
local featureBindInput = p.UserInputType == Enum.UserInputType.Keyboard or controllerInput
if not featureBindInput then return end
if listening and p.KeyCode ~= Enum.KeyCode.Unknown then listening = false
store.key = p.KeyCode.Name
a8.keys = a8.keys or {}
a8.keys[cS] = store.key
draw()
if kO and kO._EndBindListen then kO._EndBindListen() end
if kO and kO._OnRebind then kO._OnRebind(cS, store.key) end
pcall(a7)
return end
if (gp and not controllerInput) or (kO and kO._BindingInProgress) then return end
if store.key and RaVeIsBindableInput(p, Enum.KeyCode[store.key]) then onPress() end end)
return draw end do local st = _G._CandyLagger
local gui, body, card, setLit = newPanel("CandyLaggerPanel", "Candy Duel Lagger", -260, function()
_G._CandyLaggerPanel = false
pcall(a7) end)
local power, drawKey
local function flip(force)
local want = force
if want == nil then want = not st.enabled end
if want and not gui.Enabled then want = false end
st.enabled = want
power.SetVisual(st.enabled)
if _G._CandyLaggerApply then pcall(_G._CandyLaggerApply, st.enabled) end
pcall(a7) end
power = addPower(card, 1, function()
flip() end, setLit)
local keyRow = addRow(body, 1, "Keybind", 62)
local keyChip = addChip(keyRow, 62, "None", false)
drawKey = bindKey(keyChip, st, "Duel Lagger", function()
flip() end)
power.Refresh = function()
power.SetVisual(st.enabled) end
power.SetVisual(st.enabled)
_G._CandyShowLaggerPanel = function(on)
gui.Enabled = on == true
if not gui.Enabled then flip(false) end end
_G._CandyLaggerRefresh = function()
drawKey()
power.SetVisual(st.enabled) end end do local st = _G._CandyPingLagger
local gui, body, card, setLit = newPanel("CandyPingLaggerPanel", "Candy Ping Lagger", 0, function()
_G._CandyPingLaggerPanel = false
pcall(a7) end)
local power, drawKey
local function flip(force)
local want = force
if want == nil then want = not st.enabled end
if want and not gui.Enabled then want = false end
st.enabled = want
power.SetVisual(st.enabled)
if _G._CandyPingLaggerApply then pcall(_G._CandyPingLaggerApply, st.enabled) end
pcall(a7) end
power = addPower(card, 1, function()
flip() end, setLit)
local powRow = addRow(body, 1, "Power", 72)
local powChip = addChip(powRow, 72, tostring(st.speed), true)
powChip.FocusLost:Connect(function()
local an = tonumber(powChip.Text)
if an then st.speed = math.clamp(math.floor(an), 1000, 500000) end
powChip.Text = tostring(st.speed)
pcall(a7) end)
local delRow = addRow(body, 2, "Delay", 72)
local delChip = addChip(delRow, 72, tostring(st.interval), true)
delChip.FocusLost:Connect(function()
local an = tonumber(delChip.Text)
if an then st.interval = math.clamp(an, 0.01, 1) end
delChip.Text = tostring(st.interval)
pcall(a7) end)
local autoRow = addRow(body, 3, "Auto Brainrot", 52)
local autoChip = addChip(autoRow, 52, st.autoBrainrot and "ON" or "OFF", false)
autoChip.MouseButton1Click:Connect(function()
st.autoBrainrot = not st.autoBrainrot
autoChip.Text = st.autoBrainrot and "ON" or "OFF"
pcall(a7) end)
local keyRow = addRow(body, 4, "Keybind", 62)
local keyChip = addChip(keyRow, 62, "None", false)
drawKey = bindKey(keyChip, st, "Ping Lagger", function()
flip() end)
power.Refresh = function()
power.SetVisual(st.enabled) end
power.SetVisual(st.enabled)
_G._CandyShowPingLaggerPanel = function(on)
gui.Enabled = on == true
if not gui.Enabled then flip(false) end end
_G._CandyPingLaggerRefresh = function()
drawKey()
powChip.Text = tostring(st.speed)
delChip.Text = tostring(st.interval)
autoChip.Text = st.autoBrainrot and "ON" or "OFF"
power.SetVisual(st.enabled) end end do local st = _G._CandyBypass
local gui, body, card, setLit = newPanel("CandyBypassPanel", "Candy Speed Bypass", 260, function()
_G._CandySpeedBypassPanel = false
pcall(a7) end)
local power, drawKey
local function flip(force)
local want = force
if want == nil then want = not st.enabled end
if want and not gui.Enabled then want = false end
st.enabled = want
power.SetVisual(st.enabled)
if _G._CandyBypassApply then pcall(_G._CandyBypassApply, st.enabled) end
pcall(a7) end
power = addPower(card, 1, function()
flip() end, setLit)
local powRow = addRow(body, 1, "Power", 72)
local powChip = addChip(powRow, 72, tostring(st.power), true)
powChip.FocusLost:Connect(function()
local an = tonumber(powChip.Text)
if an then st.power = math.floor(an) end
powChip.Text = tostring(st.power)
pcall(a7) end)
local keyRow = addRow(body, 2, "Keybind", 62)
local keyChip = addChip(keyRow, 62, "None", false)
drawKey = bindKey(keyChip, st, "Speed Bypass", function()
flip() end)
power.Refresh = function()
power.SetVisual(st.enabled) end
power.SetVisual(st.enabled)
_G._CandyShowBypassPanel = function(on)
gui.Enabled = on == true
flip(false) end
_G._CandyShowSpeedBypassPanel = _G._CandyShowBypassPanel
_G._CandyBypassRefresh = function()
drawKey()
powChip.Text = tostring(st.power)
power.SetVisual(st.enabled) end end ;(function()
local st = _G._CandyAntiAntiDesync
local gui, body, card, setLit = newPanel( "CandyAntiAntiPanel", "Anti Anti Desync", 0, function()
_G._CandyAntiAntiPanel = false
if _G._CandyAntiAntiSetEnabled then pcall(_G._CandyAntiAntiSetEnabled, false) end
pcall(a7) end, l and -110 or 170 )
if _G._CandyAntiAntiRuntime then _G._CandyAntiAntiRuntime.gui = gui end
local power, drawKey, modeChip
local function isActive()
return _G._CandyAntiAntiIsActive and _G._CandyAntiAntiIsActive() or false end
local function refresh()
if modeChip then modeChip.Text = st.mode end
if power then power.SetVisual(isActive()) end end
local function flip(force)
local want = force
if want == nil then want = not isActive() end
if want and not gui.Enabled then want = false end
if _G._CandyAntiAntiSetEnabled then pcall(_G._CandyAntiAntiSetEnabled, want) end
refresh()
pcall(a7) end
power = addPower(card, 1, function()
flip() end, setLit)
local modeRow = addRow(body, 1, "Mode", 72)
modeChip = addChip(modeRow, 72, st.mode, false)
modeChip.MouseButton1Click:Connect(function()
local nextMode = st.mode == "Spam" and "Normal" or "Spam"
if _G._CandyAntiAntiSetMode then pcall(_G._CandyAntiAntiSetMode, nextMode) else st.mode = nextMode end
refresh()
pcall(a7) end)
local keyRow = addRow(body, 2, "Keybind", 62)
local keyChip = addChip(keyRow, 62, "None", false)
drawKey = bindKey(keyChip, st, "Anti Anti Desync", function()
flip() end)
power.Refresh = refresh
_G._CandyAntiAntiRefreshVisual = function()
drawKey()
refresh() end
refresh()
_G._CandyShowAntiAntiPanel = function(on)
gui.Enabled = on == true
if not gui.Enabled then flip(false) end end end)()
_G._CandyRefreshPanels = function()
for o, fn in ipairs(pnlRefresh) do pcall(fn) end end
_G._CandyResetPanels = function()
_G._CandyPanelPos = {}
for cS, nh in pairs(pnlHomes) do pcall(function()
nh.frame.Position = nh.home end) end
if _G._CandyShowLaggerPanel then pcall(_G._CandyShowLaggerPanel, false) end
if _G._CandyShowPingLaggerPanel then pcall(_G._CandyShowPingLaggerPanel, false) end
if _G._CandyShowSpeedBypassPanel then pcall(_G._CandyShowSpeedBypassPanel, false) end
if _G._CandyShowAntiAntiPanel then pcall(_G._CandyShowAntiAntiPanel, false) end end
_G._CandyRevealPanels = function()
local nQueue = { { _G._CandyShowLaggerPanel, _G._CandyLaggerPanel == true }, { _G._CandyShowPingLaggerPanel, _G._CandyPingLaggerPanel == true },
{ _G._CandyShowSpeedBypassPanel, _G._CandySpeedBypassPanel == true }, { _G._CandyShowAntiAntiPanel, _G._CandyAntiAntiPanel == true }, }
local nStep = 0
for o, nh in ipairs(nQueue) do if nh[1] then if nh[2] then task.delay(nStep * 0.14, function()
pcall(nh[1], true) end)
nStep = nStep + 1 else pcall(nh[1], false) end end end end end do local NetworkClient = game:GetService("NetworkClient")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local BACKGROUND_ASSET_ID = "rbxassetid://78171546644444"
local CONFIG_FILE = "SnowSpeedBypass_Config.json"
local BYPASS_DEPTH = 90
local BYPASS_SPAM_DELAY = 0.12

local function findRemote()
	local storage = game:FindFirstChild("RobloxReplicatedStorage")
	if not storage then return nil end
	local remote = storage:FindFirstChild("SetPlayerBlockList")
	return remote and remote:IsA("RemoteEvent") and remote or nil
end

local function buildBomb(power)
	local payload = {}
	local nested = {{}}
	local current = nested[1]
	for _ = 1, BYPASS_DEPTH do
		local nextValue = {}
		table.insert(current, nextValue)
		current = nextValue
	end
	local repetitions = math.floor(power / (BYPASS_DEPTH + 2))
	for _ = 1, repetitions do table.insert(payload, nested) end
	return payload
end

local bypassState = { running = false, thread = nil, bomb = nil }

local function bypassStop()
	if not bypassState.running then return end
	bypassState.running = false
	if bypassState.thread then pcall(function()
		task.cancel(bypassState.thread)
	end)
	bypassState.thread = nil end
	bypassState.bomb = nil
	pcall(function()
		NetworkClient:SetOutgoingKBPSLimit(0)
	end)
end

local function bypassStart()
	if bypassState.running then return end
	bypassState.running = true
	pcall(function()
		NetworkClient:SetOutgoingKBPSLimit(math.huge)
	end)
	local power = math.clamp(tonumber(_G._CandyBypass and _G._CandyBypass.power) or 100000, 10000, 150000)
	bypassState.bomb = buildBomb(power)
	bypassState.thread = task.spawn(function()
		while bypassState.running do
			local remote = findRemote()
			if remote and remote.Parent then
				pcall(function() remote:FireServer(bypassState.bomb) end)
			end
			task.wait(BYPASS_SPAM_DELAY)
		end
	end)
end

_G._CandyBypassApply = function(on)
	if on then bypassStart() else bypassStop() end
end
local dlState = { running = false }
local function dlMaxValue(val)
if type(val) ~= "number" then return nil end
return 499999 / (val + 2) end
local function dlBomb(tableincrease, tries)
local maintable = {}
local spammed = { {} }
local z = spammed[1]
for aC = 1, tableincrease do local t = {}
table.insert(z, t)
z = t end
local maximum = dlMaxValue(tableincrease) or 9999999
for aC = 1, maximum do table.insert(maintable, spammed) end
for aC = 1, tries do fireBlockList(maintable) end end
local function dlMobileSpam(inc, attempts)
local maintable = {}
local spammed = { {} }
local ptr = spammed[1]
for aC = 1, inc do local t = {}
table.insert(ptr, t)
ptr = t end
for aC = 1, 15000 do table.insert(maintable, spammed)
if aC % 1000 == 0 then task.wait() end end
for aC = 1, attempts do fireBlockList(maintable) end end
local function dlLoop()
while dlState.running do if k then task.spawn(function()
dlMobileSpam(2.5, 1) end)
task.wait(0.15) else pcall(function()
NetworkClient:SetOutgoingKBPSLimit(math.huge) end)
dlBomb(270, 1)
task.wait(0.3) end end
if not k then pcall(function()
NetworkClient:SetOutgoingKBPSLimit(0) end) end end
_G._CandyLaggerApply = function(on)
if on then if dlState.running then return end
dlState.running = true
task.spawn(dlLoop) else dlState.running = false end end
local plState = { running = false, remote = nil }
local function plFindRemote()
local rrs = game:FindFirstChild("RobloxReplicatedStorage")
if not rrs then return nil end
for o, cS in ipairs({ "SetPlayerBlockList", "UpdatePlayerBlockList", "SetBlockList", "UpdateBlockList" }) do local r = rrs:FindFirstChild(cS)
if r and r:IsA("RemoteEvent") then return r end end
for o, r in ipairs(rrs:GetChildren()) do if r:IsA("RemoteEvent") and r.Name:find("Block") then return r end end
return nil end
local function plPayload(power)
local main = {}
local nested = { {} }
local current = nested[1]
for aC = 1, 186 do local t = {}
table.insert(current, t)
current = t end
local maxRep = math.min(math.floor((power or 100000) / 188), 10000)
for aC = 1, maxRep do table.insert(main, nested) end
return main end
local function plLoop()
local st = _G._CandyPingLagger
local delay = tonumber(st and st.interval) or 0.125
while plState.running do if not (plState.remote and plState.remote.Parent) then plState.remote = plFindRemote() end
if not plState.remote then break end
local ok = pcall(function()
plState.remote:FireServer(plPayload(tonumber(st and st.speed) or 100000)) end)
if ok then delay = math.max(delay * 0.995, 0.05) else delay = math.min(delay * 1.5, 0.5) end
task.wait(delay) end
plState.running = false end
_G._CandyPingLaggerApply = function(on)
if on then if plState.running then return end
plState.remote = plFindRemote()
if not plState.remote then return end
plState.running = true
task.spawn(plLoop) else plState.running = false end end
local plCarried = false
d.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
local st = _G._CandyPingLagger
if not st or not st.autoBrainrot or _G._CandyPingLaggerPanel ~= true then plCarried = false
return end
local bz = g.Character
local cY = bz and bz:FindFirstChildOfClass("Humanoid")
if not cY then return end
local holding = cY.WalkSpeed < 25
if holding == plCarried then return end
plCarried = holding
if st.enabled ~= holding then st.enabled = holding
_G._CandyPingLaggerApply(holding)
if _G._CandyPingLaggerRefresh then pcall(_G._CandyPingLaggerRefresh) end end end)) end
local od, oe, of
local function og(bz)
if not bz then return end
local mU = bz:FindFirstChild("Head") or bz:WaitForChild("Head", 5)
if not mU then return end
for _, name in ipairs({ "CandyDuelsHeadBB", "RaVeHeadBB" }) do
local f8 = mU:FindFirstChild(name)
if f8 then f8:Destroy() end end
local oh = Instance.new("BillboardGui", mU)
oh.Name = "CandyDuelsHeadBB"
oh.Size = UDim2.fromOffset(148, 42)
oh.StudsOffset = Vector3.new(0, 2.05, 0)
oh.AlwaysOnTop = true
oh.ResetOnSpawn = false
oh.LightInfluence = 0
oh.MaxDistance = 150
local function oi(m3)
local P = Instance.new("UIGradient", m3)
local J = _G._RaVeGetThemePalette()
P.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, J.pale), ColorSequenceKeypoint.new(0.5, J.accent), ColorSequenceKeypoint.new(1, J.accent2), })
return P end
local oj = Instance.new("TextLabel", oh)
oj.Size = UDim2.new(1, 0, 0.46, 0)
oj.BackgroundTransparency = 1
oj.RichText = true
oj.Text = 'CANDY <font color="' .. _G._RaVeGetThemePalette().titleHex .. '">DUELS</font>'
oj.Font = Enum.Font.Fondamento
oj.TextScaled = true
oj.TextColor3 = Color3.fromRGB(255, 253, 247)
oj.TextStrokeTransparency = 0.08
oj.TextStrokeColor3 = Color3.fromRGB(4, 4, 8)
local ok = Instance.new("UITextSizeConstraint", oj)
ok.MinTextSize = 6
ok.MaxTextSize = 16
local ol = oi(oj)
local mv = Instance.new("TextLabel", oh)
mv.Size = UDim2.new(1, 0, 0.46, 0)
mv.Position = UDim2.new(0, 0, 0.54, 0)
mv.BackgroundTransparency = 1
mv.RichText = true
mv.Text = "Speed: 0"
mv.Font = Enum.Font.Fondamento
mv.TextScaled = true
mv.TextColor3 = Color3.fromRGB(255, 253, 247)
mv.TextStrokeTransparency = 0.08
mv.TextStrokeColor3 = Color3.fromRGB(4, 4, 8)
local om = Instance.new("UITextSizeConstraint", mv)
om.MinTextSize = 5
om.MaxTextSize = 14
local on = oi(mv)
od, oe, of = mv, oh, mU
task.spawn(function()
while oj.Parent do local i8 = Vector2.new(math.sin(tick() * 0.9) * 0.18, 0)
ol.Offset = i8
on.Offset = i8
task.wait(0.04) end end) end
_G._RaVeRefreshSpeedBillboard = function()
if g.Character then og(g.Character) end end
task.spawn(function()
while task.wait(1) do local bz = g.Character
if bz then local mU = bz:FindFirstChild("Head")
if mU and not mU:FindFirstChild("CandyDuelsHeadBB") then pcall(function()
og(bz) end) end end end end)
g.CharacterAdded:Connect(function(bz)
task.wait(0.3)
pcall(function()
og(bz) end) end)
if g.Character then task.spawn(function()
task.wait(0.3)
pcall(function()
og(g.Character) end) end) end
d.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
if not od or not od.Parent or not oe or not oe.Parent then return end
local bz = g.Character
if not bz then return end
local cY = bz:FindFirstChildOfClass("Humanoid")
if not cY then return end
local bA = bz:FindFirstChild("HumanoidRootPart")
if not bA then return end
local om = bA.AssemblyLinearVelocity or bA.Velocity
local on = Vector3.new(om.X, 0, om.Z).Magnitude
local ol = _G._RaVeLiveSpeed
if type(ol) == "table" and (ol.v or 0) > 0 and os.clock() - (ol.t or 0) < 0.2 then on = ol.v end
if on < 0.15 then on = 0 end
if math.abs(on - math.floor(on + 0.5)) < 0.05 then od.Text = string.format("Speed: %d", math.floor(on + 0.5)) else od.Text = string.format("Speed: %.1f", on) end
local hQ = workspace.CurrentCamera
if hQ and of and of.Parent then local gN = (hQ.CFrame.Position - of.Position).Magnitude
local op = 1 + math.clamp((gN - 7) / 4, 0, 1) * 0.12
oe.Size = UDim2.fromOffset(math.floor(118 * op + 0.5), math.floor(36 * op + 0.5)) end end)) do task.spawn(function()
local ou = game:GetService("RunService")
local dO = game:GetService("Players").LocalPlayer
local ov = 2.6
local m3 = nil
if _G._RaVeRagdollCountdown == nil then _G._RaVeRagdollCountdown = true end
local function oy(bz)
if not bz then return end
local mU = bz:FindFirstChild("Head") or bz:WaitForChild("Head", 5)
if not mU then return end
local f8 = mU:FindFirstChild("CandyRagdollBB") or mU:FindFirstChild("RaVeRagdollBB")
if f8 then f8:Destroy() end
local oh = Instance.new("BillboardGui", mU)
oh.Name = "CandyRagdollBB"
oh.Size = k and UDim2.fromOffset(104, 26) or UDim2.fromOffset(138, 36)
oh.StudsOffset = Vector3.new(0, k and 3.05 or 3.55, 0)
oh.AlwaysOnTop = true
oh.ResetOnSpawn = false
oh.LightInfluence = 0
local a4 = Instance.new("TextLabel", oh)
a4.Size = UDim2.new(1, 0, 1, 0)
a4.BackgroundTransparency = 1
a4.Text = ""
a4.Font = Enum.Font.GothamBlack
a4.TextScaled = true
a4.TextColor3 = Color3.fromRGB(255, 255, 255)
a4.TextStrokeTransparency = 0
a4.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
local oI = Instance.new("UITextSizeConstraint", a4)
oI.MinTextSize = 4
oI.MaxTextSize = k and 15 or 22
local P = Instance.new("UIGradient", a4)
local J = _G._RaVeGetThemePalette()
P.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, J.pale), ColorSequenceKeypoint.new(0.5, J.accent), ColorSequenceKeypoint.new(1, J.accent2), })
m3 = a4 end
if dO.Character then oy(dO.Character) end
dO.CharacterAdded:Connect(function(bz)
task.wait(0.3)
pcall(function()
oy(bz) end) end)
local function oA(cY)
if not cY then return false end
local d9 = cY:GetState()
return cY.PlatformStand
or d9 == Enum.HumanoidStateType.Physics
or d9 == Enum.HumanoidStateType.Ragdoll
or d9 == Enum.HumanoidStateType.FallingDown end
local mL, i0, oD = false, false, false
local iu, oE, oF, oG = 0, 0, ov, 0
ou.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
local bz = dO.Character
local cY = bz and bz:FindFirstChildOfClass("Humanoid")
local V = bz and bz:FindFirstChild("HumanoidRootPart")
if not _G._RaVeRagdollCountdown then if m3 and m3.Parent and m3.Text ~= "" then m3.Text = "" end
mL, i0, oD, oG = false, false, false, 0
return end
if not m3 or not m3.Parent then if bz then pcall(function()
oy(bz) end) end
return end
if not cY or not V or cY.Health <= 0 then if mL then mL = false
m3.Text = "" end
return end
local aR = tick()
local gy = oA(cY)
if gy and not oD and not mL and not i0 then mL = true
oF = ov
iu = aR
oE = iu + oF
m3.Text = string.format("%.1f", oF) end
oD = gy
if not gy and not mL then i0 = false end
if mL then local mH = oE - aR
if mH <= 0 then mL = false
i0 = true
m3.Text = "GO"
oG = aR + 0.65 else m3.Text = string.format("%.1f", mH) end elseif oG > 0 and aR >= oG then m3.Text = ""
oG = 0 end end))
_G._RaVeRagdollTimer = { setTimes = function(f2)
if type(f2) == "number" then ov = f2 end end, } end) end

-- Brainrot Pickup Safety Timer
;(function()
    local activeBillboard=nil
    local timerConnection=nil
    local wasCarrying=false
    local lastTriggered=-math.huge
    local timerGeneration=0

    local function isCarryingBrainrot()
        local char=g.Character
        if not char then return false end

        for _,child in ipairs(char:GetChildren()) do
            local lower=child.Name:lower()
            if lower:find("brainrot",1,true) or lower:find("brain",1,true)
                or lower:find("animal",1,true) or lower:find("carry",1,true)
                or lower:find("stolen",1,true) or lower:find("held",1,true)
                or lower:find("steal",1,true) then
                return true
            end
        end

        for attributeName,attributeValue in pairs(char:GetAttributes()) do
            local lower=tostring(attributeName):lower()
            if attributeValue==true and (lower:find("carrying",1,true)
                or lower:find("carry",1,true) or lower:find("stealing",1,true)
                or lower:find("isstealing",1,true) or lower:find("hasbrainrot",1,true)) then
                return true
            end
        end

        local humanoid=char:FindFirstChildOfClass("Humanoid")
        return humanoid~=nil and humanoid.WalkSpeed>0 and humanoid.WalkSpeed<=25 and humanoid.WalkSpeed~=16
    end

    local function clearTimer()
        timerGeneration=timerGeneration+1
        if timerConnection then timerConnection:Disconnect(); timerConnection=nil end
        if activeBillboard then pcall(function() activeBillboard:Destroy() end); activeBillboard=nil end
    end

    local function startHeadCountdown()
        local char=g.Character
        local head=char and char:FindFirstChild("Head")
        if not head then return end
        clearTimer()
        local generation=timerGeneration

        local billboard=Instance.new("BillboardGui")
        billboard.Name="CandyDuels_BrainrotTimer"
        billboard.Adornee=head
        billboard.Size=UDim2.fromOffset(292,46)
        billboard.StudsOffset=Vector3.new(0,4.95,0)
        billboard.AlwaysOnTop=true
        billboard.LightInfluence=0
        billboard.MaxDistance=150
        billboard.Parent=head
        activeBillboard=billboard

        local label=Instance.new("TextLabel")
        label.Name="Countdown"
        label.Size=UDim2.fromScale(1,1)
        label.BackgroundColor3=Color3.fromRGB(22,2,7)
        label.BackgroundTransparency=.46
        label.BorderSizePixel=0
        label.Text="SAFE IN 3.00s"
        label.TextColor3=Color3.fromRGB(255,66,85)
        label.TextStrokeColor3=Color3.fromRGB(18,0,4)
        label.TextStrokeTransparency=.48
        label.Font=Enum.Font.GothamMedium
        label.TextSize=19
        label.Parent=billboard
        local labelCorner=Instance.new("UICorner",label); labelCorner.CornerRadius=UDim.new(0,12)
        local labelStroke=Instance.new("UIStroke",label)
        labelStroke.Color=Color3.fromRGB(232,31,58)
        labelStroke.Thickness=1.15
        labelStroke.Transparency=.28

        local duration=3
        local started=os.clock()
        timerConnection=d.RenderStepped:Connect(function()
            if generation~=timerGeneration or not billboard.Parent then
                if timerConnection then timerConnection:Disconnect(); timerConnection=nil end
                return
            end
            local remaining=math.max(0,duration-(os.clock()-started))
            if remaining>0 then
                label.Text=string.format("SAFE IN %.2fs",remaining)
                local progress=1-(remaining/duration)
                if progress>.66 then
                    label.TextColor3=Color3.fromRGB(255,203,72)
                    labelStroke.Color=Color3.fromRGB(240,145,40)
                end
                return
            end

            timerConnection:Disconnect(); timerConnection=nil
            label.Text="SAFE TO STEAL"
            label.TextColor3=Color3.fromRGB(73,255,145)
            labelStroke.Color=Color3.fromRGB(42,218,112)
            c:Create(label,TweenInfo.new(.16,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
                BackgroundTransparency=.32
            }):Play()
            task.delay(1.5,function()
                if generation==timerGeneration then clearTimer() end
            end)
        end)
    end

    task.spawn(function()
        while task.wait(.08) do
            local carrying=isCarryingBrainrot()
            if carrying and not wasCarrying and os.clock()-lastTriggered>3.25 then
                lastTriggered=os.clock()
                startHeadCountdown()
            end
            wasCarrying=carrying
        end
    end)

    g.CharacterAdded:Connect(function()
        wasCarrying=false
        clearTimer()
    end)
end)()