do
local fpsCap = (getgenv and getgenv().setfpscap) or setfpscap
if type(fpsCap) == "function" then pcall(fpsCap, 9999) end
end
do
local all = { "Flying Bee", "Witch's Broom", "Waverider", "Flying Carpet", "Santa's Sleigh", "Cupid's Wings" }
local file = "Els_Carpet.json"
local choice
pcall(function()
if isfile and readfile and isfile(file) then
local d = game:GetService("HttpService"):JSONDecode(readfile(file))
if type(d) == "table" and type(d.tool) == "string" and table.find(all, d.tool) then choice = d.tool end
end
end)
_G.Els_CarpetAll = all
_G.Els_CarpetNames = nil
_G.Els_SetCarpet = function(name, save)
if not table.find(all, name) then return end
local list = _G.Els_CarpetNames or {}
table.clear(list)
list[1] = name
for _, n in ipairs(all) do
if n ~= name then list[#list + 1] = n end
end
_G.Els_CarpetNames = list
_G.Els_CarpetChoice = name
if save then
pcall(function() writefile(file, game:GetService("HttpService"):JSONEncode({ tool = name })) end)
end
end
_G.Els_SetCarpet(choice or all[1], false)
end
local function __elsSha256(message)
local band, bxor, bnot = bit32.band, bit32.bxor, bit32.bnot
local rrotate, rshift = bit32.rrotate, bit32.rshift
local U32 = 4294967296
local K = {
0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,
0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,
0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,
0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,
0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,
0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,
0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,
0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2,
}
local h0,h1,h2,h3 = 0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a
local h4,h5,h6,h7 = 0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19
local function u32be(n)
return string.char(band(rshift(n,24),255), band(rshift(n,16),255), band(rshift(n,8),255), band(n,255))
end
local bitLen = #message * 8
message = message .. "\128"
while #message % 64 ~= 56 do message = message .. "\0" end
message = message .. u32be(math.floor(bitLen / U32)) .. u32be(bitLen % U32)
local w = {}
for chunk = 1, #message, 64 do
for i = 0, 15 do
local a,b,c,d = string.byte(message, chunk + i*4, chunk + i*4 + 3)
w[i+1] = ((a*256 + b)*256 + c)*256 + d
end
for i = 17, 64 do
local x, y = w[i-15], w[i-2]
local s0 = bxor(rrotate(x, 7), rrotate(x, 18), rshift(x, 3))
local s1 = bxor(rrotate(y, 17), rrotate(y, 19), rshift(y, 10))
w[i] = (w[i-16] + s0 + w[i-7] + s1) % U32
end
local a,b,c,d,e,f,g,h = h0,h1,h2,h3,h4,h5,h6,h7
for i = 1, 64 do
local S1 = bxor(rrotate(e, 6), rrotate(e, 11), rrotate(e, 25))
local ch = bxor(band(e, f), band(bnot(e), g))
local t1 = (h + S1 + ch + K[i] + w[i]) % U32
local S0 = bxor(rrotate(a, 2), rrotate(a, 13), rrotate(a, 22))
local maj = bxor(band(a, b), band(a, c), band(b, c))
local t2 = (S0 + maj) % U32
h, g, f, e = g, f, e, (d + t1) % U32
d, c, b, a = c, b, a, (t1 + t2) % U32
end
h0=(h0+a)%U32 h1=(h1+b)%U32 h2=(h2+c)%U32 h3=(h3+d)%U32
h4=(h4+e)%U32 h5=(h5+f)%U32 h6=(h6+g)%U32 h7=(h7+h)%U32
end
return string.format("%08x%08x%08x%08x%08x%08x%08x%08x", h0,h1,h2,h3,h4,h5,h6,h7)
end
local __elsRemoteSecret = "2b857474-f9cc-4ddd-a4f1-28be8b6c1b38"
local function __elsCipher(name, jobId)
local out, pos = {}, 0
for i = 1, #name do
local c = string.byte(name, i)
if c == 47 then
out[i] = "/"
else
pos = pos + 1
local k = string.byte(jobId, (pos - 1) % #jobId + 1)
out[i] = string.char(((c - 32 + k) % 95) + 32)
end
end
return table.concat(out)
end
local __elsRemoteCache = {}
local __elsHashCache = {}
local function __elsHashFor(name)
local jobId = game.JobId
if type(jobId) ~= "string" or jobId == "" then return nil end
local key = name .. "|" .. __elsRemoteSecret .. "|" .. jobId
local h = __elsHashCache[key]
if not h then
h = __elsSha256(__elsCipher(name, jobId) .. __elsRemoteSecret .. jobId)
__elsHashCache[key] = h
end
return h
end
function _G.Els_GetRemoteByHash(name)
local hit = __elsRemoteCache[name]
if hit and hit.Parent then return hit end
local hash = __elsHashFor(name)
if not hash then return nil end
local pkgs = game:GetService("ReplicatedStorage"):FindFirstChild("Packages")
local Net = pkgs and pkgs:FindFirstChild("Net")
if not Net then return nil end
local r = Net:FindFirstChild("RE/" .. hash)
or Net:FindFirstChild("RF/" .. hash)
or Net:FindFirstChild("URE/" .. hash)
if r then __elsRemoteCache[name] = r end
return r
end
local __Els_GRAPPLE_ID = "75c9466d-e4c0-4b02-b26a-c3615fcc1e42"
function _G.Els_GrappleRemote()
return _G.Els_GetRemoteByHash(__Els_GRAPPLE_ID)
end
task.spawn(function()
local RunS = game:GetService("RunService")
local t0 = os.clock()
while os.clock() - t0 < 45 do
local jobId = game.JobId
if type(jobId) == "string" and jobId ~= "" then
pcall(__elsHashFor, __Els_GRAPPLE_ID)
local ok, r = pcall(_G.Els_GrappleRemote)
if ok and r then return end
end
RunS.Heartbeat:Wait()
end
end)
_G.__Els_GrappleFired = false
_G.__Els_KillQ = {}
do
local Players = game:GetService("Players")
local function pin(a)
if a and a.Name == "Animate" then
pcall(function() a.Disabled = true end)
end
end
local function hook(char)
if not char then return end
pin(char:FindFirstChild("Animate"))
char.ChildAdded:Connect(pin)
end
local function onLp(lp)
if not lp then return end
if lp.Character then hook(lp.Character) end
lp.CharacterAdded:Connect(hook)
end
local lp = Players.LocalPlayer
if lp then
onLp(lp)
else
Players.PlayerAdded:Connect(onLp)
end
end
do
local RS = game:GetService("ReplicatedStorage")
local KEEP = {
CustomProximityPromptController = true,
InteractController = true,
PlotController = true,
AnimalController = true,
PetController = true,
WorldBrainrotController = true,
EquipBrainrotsController = true,
EquipBrainrotsRenderController = true,
SelectBrainrotsController = true,
BrainrotPreloadingController = true,
AssetStreamController = true,
AdminPanelController = true,
NotificationController = true,
}
local function wrap(fn)
if newcclosure then
return newcclosure(fn)
end
return fn
end
local function isCtrlFolder(x)
return typeof(x) == "Instance" and x.Name == "Controllers" and x.Parent == RS
end
local function callerName()
if not getcallingscript then
return "?"
end
local ok, s = pcall(getcallingscript)
if not ok or s == nil then
return "nil"
end
return tostring(s.Name)
end
local function fromLoader()
return callerName() == "ClientLoader"
end
local function filt(kids)
if type(kids) ~= "table" then
return kids
end
local out = {}
for i = 1, #kids do
local k = kids[i]
if k and KEEP[k.Name] then
out[#out + 1] = k
end
end
return out
end
local oldNc
local undone = false
local function unhook()
if undone then return end
undone = true
pcall(function()
if oldNc and type(hookmetamethod) == "function" then
pcall(hookmetamethod, game, "__namecall", oldNc)
end
end)
end
local ctrl = RS:FindFirstChild("Controllers")
RS.ChildAdded:Connect(function(c)
if c.Name == "Controllers" then ctrl = c end
end)
local filtered = false
if type(hookmetamethod) == "function" then
pcall(function()
oldNc = hookmetamethod(game, "__namecall", wrap(function(self, ...)
if undone then
return type(oldNc) == "function" and oldNc(self, ...) or nil
end
local c = ctrl
if c ~= nil then
if not rawequal(self, c) then
return type(oldNc) == "function" and oldNc(self, ...) or nil
end
elseif not isCtrlFolder(self) then
return type(oldNc) == "function" and oldNc(self, ...) or nil
end
local method = type(getnamecallmethod) == "function" and getnamecallmethod() or nil
if type(method) ~= "string" or string.lower(method) ~= "getchildren" then
return type(oldNc) == "function" and oldNc(self, ...) or nil
end
if not fromLoader() then
return type(oldNc) == "function" and oldNc(self, ...) or nil
end
if not filtered then
filtered = true
task.delay(1, unhook)
end
local res = type(oldNc) == "function" and oldNc(self, ...) or nil
return type(res) == "table" and filt(res) or res
end))
end)
end
task.delay(6, unhook)
end
task.spawn(function()
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local lp = Players.LocalPlayer
if not lp then
lp = Players.PlayerAdded:Wait()
end
local rem
local function find(name)
local char = lp.Character
local bp = lp:FindFirstChild("Backpack")
return (char and char:FindFirstChild(name)) or (bp and bp:FindFirstChild(name))
end
local function remote()
if rem and rem.Parent then return rem end
local r = _G.Els_GrappleRemote and _G.Els_GrappleRemote()
if r then rem = r end
return r
end
local heldSince = nil
local watched = setmetatable({}, { __mode = "k" })
local function watchTool(g)
if not g or watched[g] then return end
watched[g] = true
pcall(function()
g.Equipped:Connect(function() heldSince = os.clock() end)
g.Unequipped:Connect(function() heldSince = nil end)
if g.Parent == lp.Character then heldSince = heldSince or os.clock() end
end)
end
local function tryEquipG()
local char = lp.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
local g = find("Grapple Hook")
if g then watchTool(g) end
if g and hum and char and g.Parent ~= char then
pcall(function() hum:EquipTool(g) end)
return true
end
return char and char:FindFirstChild("Grapple Hook") ~= nil
end
local function hookBackpack(bp)
if not bp then return end
bp.ChildAdded:Connect(function(ch)
if _G.__Els_GrappleFired then return end
if ch and ch.Name == "Grapple Hook" then
tryEquipG()
end
end)
end
pcall(function()
lp.CharacterAdded:Connect(function()
if _G.__Els_GrappleFired then return end
tryEquipG()
end)
hookBackpack(lp:FindFirstChild("Backpack"))
lp.ChildAdded:Connect(function(ch)
if ch and ch.Name == "Backpack" then hookBackpack(ch) end
end)
if lp.Character then
tryEquipG()
end
end)
local held = 0
local t0 = os.clock()
while os.clock() - t0 < 15 do
if _G.__Els_GrappleFired then return end
local char = lp.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
local g = find("Grapple Hook")
if g and hum and char then
if g.Parent ~= char then
pcall(function() hum:EquipTool(g) end)
held = 0
elseif char:FindFirstChild("Grapple Hook") then
held += 1
watchTool(g)
local r = remote()
local heldLong = heldSince ~= nil and (os.clock() - heldSince) >= 0.04
if (held >= 2 or heldLong) and r then
pcall(function() r:FireServer(0.33) end)
pcall(function() r:FireServer(0.33) end)
pcall(function() r:FireServer(0.33) end)
_G.__Els_GrappleFired = true
local tEq = os.clock() + 0.1
while os.clock() < tEq do
RunService.Heartbeat:Wait()
end
hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
local tw = os.clock()
local FLY = _G.Els_CarpetNames or { "Flying Bee", "Witch's Broom", "Waverider", "Flying Carpet", "Santa's Sleigh", "Cupid's Wings" }
while os.clock() - tw < 0.4 do
char = lp.Character
hum = char and char:FindFirstChildOfClass("Humanoid") or hum
for _, fn in ipairs(FLY) do
local w = find(fn)
if w and hum and char then
if w.Parent ~= char then pcall(function() hum:EquipTool(w) end) end
if char:FindFirstChild(fn) then return end
end
end
RunService.Heartbeat:Wait()
end
return
end
else
held = 0
end
else
held = 0
end
RunService.Heartbeat:Wait()
end
end)
task.spawn(function()
local RS = game:GetService("ReplicatedStorage")
local KILL = {
RNGMachineVFX = true,
LuckIcons = true,
GlossaryBackground = true,
AnimationGraphEditor = true,
ML = true,
PlayWaveEvents = true,
}
local function yeet(ch)
if not ch then return end
pcall(function()
ch:Destroy()
end)
end
local function dropKill(ch)
if ch and KILL[ch.Name] then yeet(ch) end
end
local kids = RS:GetChildren()
for i = 1, #kids do dropKill(kids[i]) end
RS.ChildAdded:Connect(dropKill)
end)
task.wait()
local function _elsBusy()
return _G.__Els_VelFlying == true
end
local function __elsKeepVisual(inst)
while inst and inst~=workspace do
if inst:GetAttribute("ElsVisual")==true then return true end
inst=inst.Parent
end
return false
end
local function __elsInPlots(inst)
local plots = workspace:FindFirstChild("Plots")
if not (plots and inst) then return false end
return inst == plots or inst:IsDescendantOf(plots)
end
function _G.Els_Kill(inst)
if not inst or __elsKeepVisual(inst) or __elsInPlots(inst) then return end
if _elsBusy() then
local q = _G.__Els_KillQ
q[#q + 1] = inst
return
end
pcall(function() inst:Destroy() end)
end
local __elsFloorHolder
local function __elsIsFloor(p)
if not (p and p:IsA("BasePart")) or not p.CanCollide then return false end
local s = p.Size
local w = math.max(s.X, s.Z)
local l = math.min(s.X, s.Z)
return w >= 30 and l >= 30 and p.Position.Y < 30
end
_G.Els_IsFloor = __elsIsFloor
local FLOOR_KILL = { Part = true }
_G.Els_FloorKill = FLOOR_KILL
local function __elsKeepFloor(p)
return __elsIsFloor(p) and not FLOOR_KILL[p.Name]
end
function _G.Els_KillKeepFloor(inst)
if not inst or __elsKeepVisual(inst) or __elsInPlots(inst) then return end
if inst:IsA("BasePart") then
if __elsKeepFloor(inst) then return end
_G.Els_Kill(inst)
return
end
local floors = {}
pcall(function()
for _, d in ipairs(inst:GetDescendants()) do
if __elsKeepFloor(d) then floors[#floors + 1] = d end
end
end)
if #floors > 0 then
if not (__elsFloorHolder and __elsFloorHolder.Parent) then
__elsFloorHolder = Instance.new("Folder")
__elsFloorHolder.Name = "ElsFloorKeep"
__elsFloorHolder:SetAttribute("ElsVisual", true)
__elsFloorHolder.Parent = workspace
__elsFloorHolder.ChildAdded:Connect(function(ch)
if FLOOR_KILL[ch.Name] then pcall(function() ch:Destroy() end) end
end)
end
for i = 1, #floors do
pcall(function() floors[i].Parent = __elsFloorHolder end)
end
end
_G.Els_Kill(inst)
end
function _G.Els_FlushKills()
local q = _G.__Els_KillQ
_G.__Els_KillQ = {}
for i = 1, #q do
local x = q[i]
if x and x.Parent and not __elsKeepVisual(x) and not __elsInPlots(x) then pcall(function() x:Destroy() end) end
end
end
local function __elsStrip()
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local LP = Players.LocalPlayer
local function kill(inst)
_G.Els_Kill(inst)
end
pcall(function() workspace.Terrain.Decoration = false end)
local WS_KILL = {
FriendPanel = true, Cash = true, Unlock = true, Purchases = true,
PlotSign = true, CashPad = true, InvisibleWalls = true, Multiplier = true,
Slope = true, IncubatorMachine = true, FuseMachine = true,
XzFusionMECircuit6zX = true, HalloweenFuseMachine = true, JumpLTMMachine = true,
RobuxShop = true,
AdminBoard = true, SoccerScoreBoard = true, CrystalSpinWheel = true, EclipseSpinWheel = true, EclipseWheel = true, RoueEclipse = true,
Beehive = true, CraftingMachine = true, Shop = true, Road = true,
EventBoard = true, TradePlazaPortal = true, LosTraders = true,
RNGMachine = true, Present = true, StPatricksPot = true,
ShopNPCRobuxIdle = true, RoadPanel = true, Honey = true,
Trap = true, Events = true, Sounds = true, rods = true,
Dev = true, ToolsAdds = true, __PROJECTILES = true, CrystalMap = true,
SpawnLocation = true, UFO = true, Interacts = true,
DiggingMachine = true,
}
local BODY_PART = {
HumanoidRootPart = true, Head = true, Torso = true,
UpperTorso = true, LowerTorso = true,
LeftUpperArm = true, LeftLowerArm = true, LeftHand = true,
RightUpperArm = true, RightLowerArm = true, RightHand = true,
LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true,
RightUpperLeg = true, RightLowerLeg = true, RightFoot = true,
["Left Arm"] = true, ["Right Arm"] = true,
["Left Leg"] = true, ["Right Leg"] = true,
}
local CHAR_KEEP_CLASS = {
Humanoid = true, Animator = true, Attachment = true,
Motor6D = true, AnimationConstraint = true,
BallSocketConstraint = true, Weld = true, WeldConstraint = true,
}
local MAP_KEEP = { Ground = true, Ground_Left = true, Ground_Right = true }
local function isMine(inst)
if not (LP and inst) then return false end
if inst == LP.Character or inst.Name == LP.Name then return true end
return false
end
local function isPet(inst)
if not inst or inst.ClassName ~= "Model" then return false end
return inst:FindFirstChild("FakeRootPart") ~= nil
or inst:FindFirstChild("RootPart") ~= nil
end
local function plotOf(d)
local x = d
for _ = 1, 16 do
if not x then return nil end
local p = x.Parent
if p and p.Name == "Plots" then return x end
x = p
end
return nil
end
local function stripPetVfx(pet)
-- Base & brainrot optimizer disabled: keep full brainrot visuals, models, animations & labels
return
end
_G.Els_StripPetVfx = stripPetVfx
local function isCharJunk(d)
if not d then return false end
local cn = d.ClassName
if cn == "PathfindingModifier" then return false end
if cn == "WrapTarget" or cn == "WrapLayer" then return true end
if cn == "Shirt" or cn == "ShirtGraphic" then return true end
if cn == "NoCollisionConstraint" then return true end
local nm = d.Name
if nm == "__HITBOX" or nm == "OriginalPosition" or nm == "OriginalSize" then return true end
if CHAR_KEEP_CLASS[cn] then return false end
if BODY_PART[nm] then return false end
return true
end
local function isUuidName(n)
return type(n) == "string" and #n == 36
and string.match(n, "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") ~= nil
end
local function isOtherAvatar(char)
if not (char and char.ClassName == "Model") then return false end
if isMine(char) then return false end
if isPet(char) then return false end
local n = char.Name
if type(n) == "string" and string.sub(n, -6) == "_Clone" then return false end
if Players:GetPlayerFromCharacter(char) then return true end
if Players:FindFirstChild(n) then return true end
return char:FindFirstChildOfClass("Humanoid") ~= nil
end
local hookedChars = {}
local function stripOtherChar(char)
if _G.__Els_VelFlying then return end
if not (char and char.Parent) or isMine(char) or not isOtherAvatar(char) then return end
local function sweep()
local dd = char:GetDescendants()
local dump = {}
for i = 1, #dd do
if isCharJunk(dd[i]) then dump[#dump + 1] = dd[i] end
end
for i = 1, #dump do kill(dump[i]) end
end
sweep()
if hookedChars[char] then return end
hookedChars[char] = true
char.DescendantAdded:Connect(function(d)
if _G.__Els_VelFlying then return end
if d and d.Parent and not isMine(char) and isCharJunk(d) then kill(d) end
end)
end
local strippedPlots = {}
_G.__Els_StrippedPlots = strippedPlots
local function hookPlots(folder)
-- Base optimizer removed: keep all bases and all brainrots completely visible
return
end
_G.Els_StripMyPlot = function() end
_G.Els_LockPrioPlot = function(plotName)
if not plotName then return end
_G.__Els_KeepPlot = tostring(plotName)
end
local function stripMap(map)
local function handle(x)
if _G.__Els_VelFlying then return end
if x and not MAP_KEEP[x.Name] then _G.Els_KillKeepFloor(x) end
end
map.ChildAdded:Connect(handle)
local kids = map:GetChildren()
task.spawn(function()
local t0 = os.clock()
for i = 1, #kids do
handle(kids[i])
if os.clock() - t0 > 0.005 then
task.wait()
t0 = os.clock()
end
end
end)
end
local hookedRma
local rmaBoxDone = false
local function hookRma(rma)
if not rma then return end
if rmaBoxDone then
kill(rma)
return
end
if hookedRma == rma then return end
hookedRma = rma
local function nuke()
if _G.__Els_VelFlying then return end
if rmaBoxDone then return end
rmaBoxDone = true
kill(rma)
end
if #rma:GetChildren() > 0 then
nuke()
else
rma.ChildAdded:Connect(nuke)
end
end
local function onWsChild(ch)
if not ch then return end
if _G.__Els_VelFlying then return end
local n = ch.Name
if ch.ClassName == "Camera" or ch.ClassName == "Terrain" then return end
if n == "Plots" then hookPlots(ch); return end
if n == "RenderedMovingAnimals" then hookRma(ch); return end
if n == "Map" then stripMap(ch); return end
if isMine(ch) then return end
if isUuidName(n) then _G.Els_KillKeepFloor(ch); return end
if isOtherAvatar(ch) then stripOtherChar(ch); return end
if ch.ClassName == "Model" then
ch.ChildAdded:Connect(function()
if isOtherAvatar(ch) then stripOtherChar(ch) end
end)
end
if string.sub(n, 1, 7) == "BeeHive" or string.sub(n, 1, 7) == "Sentry_" then
kill(ch)
return
end
if WS_KILL[n] or ch.ClassName == "Highlight" then _G.Els_KillKeepFloor(ch); return end
if ch.ClassName == "Model" and string.find(n, "'s Rainbow", 1, true) then
kill(ch)
end
end
local wsch = workspace:GetChildren()
local plotsFolder, mapFolder, rmaFolder
local rest = {}
for i = 1, #wsch do
local ch = wsch[i]
local n = ch.Name
if n == "Plots" then plotsFolder = ch
elseif n == "Map" then mapFolder = ch
elseif n == "RenderedMovingAnimals" then rmaFolder = ch
else rest[#rest + 1] = ch end
end
if mapFolder then stripMap(mapFolder) end
if rmaFolder then hookRma(rmaFolder) end
for i = 1, #rest do onWsChild(rest[i]) end
if plotsFolder then hookPlots(plotsFolder) end
workspace.ChildAdded:Connect(onWsChild)
local function hookPlrChar(plr)
if not plr or plr == LP then return end
if plr.Character then stripOtherChar(plr.Character) end
plr.CharacterAdded:Connect(stripOtherChar)
end
local plrs = Players:GetPlayers()
for i = 1, #plrs do hookPlrChar(plrs[i]) end
Players.PlayerAdded:Connect(hookPlrChar)
local function onLit(x)
if _G.__Els_VelFlying then return end
if not x then return end
local cn = x.ClassName
if cn == "Sky" or cn == "Atmosphere" or cn == "Clouds"
or cn == "SunRaysEffect" or cn == "ColorCorrectionEffect" then
kill(x)
end
end
local lit = Lighting:GetChildren()
for i = 1, #lit do onLit(lit[i]) end
Lighting.ChildAdded:Connect(onLit)
local function stripCamFx(x)
if not x then return end
local cn = x.ClassName
if cn == "ColorCorrectionEffect" or cn == "BlurEffect" then kill(x) end
end
local hookedCam
local function hookCam(cam)
if not cam or hookedCam == cam then return end
hookedCam = cam
local ck = cam:GetChildren()
for i = 1, #ck do stripCamFx(ck[i]) end
cam.ChildAdded:Connect(stripCamFx)
end
hookCam(workspace.CurrentCamera)
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
hookCam(workspace.CurrentCamera)
end)
workspace.DescendantAdded:Connect(function(d)
if not d then return end
if _G.__Els_VelFlying then return end
if plotOf(d) ~= nil then return end
local cn = d.ClassName
if cn == "BillboardGui" or cn == "SurfaceGui" or cn == "Decal" or cn == "Texture" then
kill(d)
end
end)
if mapFolder and mapFolder.Parent then
local md = mapFolder:GetDescendants()
for i = 1, #md do
local cn = md[i].ClassName
if cn == "Decal" or cn == "Texture" then kill(md[i]) end
end
end
do
local ter = workspace.Terrain
pcall(function() ter.Decoration = false end)
if _G.Els_ClearTerrain == true then pcall(function() ter:Clear() end) end
local kids = ter:GetChildren()
for i = 1, #kids do kill(kids[i]) end
ter.ChildAdded:Connect(function(ch)
if _G.__Els_VelFlying then return end
kill(ch)
end)
ter.DescendantAdded:Connect(function(d)
if _G.__Els_VelFlying then return end
if d then kill(d) end
end)
end
_G.__Els_StripDone = true
end
task.wait()
local SRC = [=[
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
RunService = game:GetService("RunService")
ReplicatedStorage = game:GetService("ReplicatedStorage")
Workspace = game:GetService("Workspace")
do
local okPre = pcall(function()
RunService.PreSimulation:Connect(function(dt)
local f = _G.__Els_FlyPre
if f then
f(dt)
end
end)
end)
if not okPre then
RunService.Stepped:Connect(function(_, dt)
local f = _G.__Els_FlyPre
if f then
f(dt)
end
end)
end
pcall(function()
RunService.Heartbeat:Connect(function(dt)
local f = _G.__Els_FlyHb
if f then
f(dt)
end
end)
end)
end
do
local function hookChar(char)
if not char then return end
task.defer(function()
local h = char:FindFirstChild("HumanoidRootPart") or char:WaitForChild("HumanoidRootPart", 8)
if not (h and h:IsA("BasePart")) then return end
pcall(function()
h.Anchored = false
LocalPlayer.ReplicationFocus = h
end)
end)
end
if LocalPlayer.Character then hookChar(LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(hookChar)
end
do
local function unwalk(char)
local a = char and char:FindFirstChild("Animate")
if a then
pcall(function() a.Disabled = true end)
end
end
local function hook(char)
if not char then return end
unwalk(char)
char.ChildAdded:Connect(function(ch)
if ch.Name == "Animate" then
pcall(function() ch.Disabled = true end)
end
end)
end
if LocalPlayer.Character then hook(LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(hook)
end
priorityList = {
"Headless Horseman","Signore Carapace","Strawberry Elephant","Elefanto Frigo","John Pork",
"Plant Bros","Meowl","Arca Bros","Orchidox","Skibidi Toilet",
"Arcadragon","Griffin","Dragon Gingerini","Dragon Aquanini","Love Love Bear",
"Grabatron","Antonio","Moby Bros","Jelly Moby","La Supreme Combinasion",
"Ginger Gerat","Digi Narwhal","Dragon Skeletonini","Kalika Bros","Fishino Clownino",
"Kraken","Hydra Bunny","Bunny and Eggy","Pancake and Syrup","Hydra Dragon Cannelloni",
"Cola Cat","Dragon Cannelloni","Sammyni Cakini","Tirilikalika Tirilikalako","Draculino",
"Draculino Egg","Ketupat Bros","Cobra Gelato","Bumbatron","La Casa Boo",
"Venuspino","Los Secret Combinasionas","Dug dug dug","Duggy Bros","Sammyni Truckini",
"Rosey and Teddy","Foxini Lanternini","Sammyni Spookyni","Skelly and Coffy","La Breakfast Combinasion",
"Gold and Diamond","Rico Dinero","Capitano Americano","Fortunu and Cashuru","Los Sekolahs",
"Los Hackers","Flying Dutchman","Slushki Huski","Los Admins","Los Chillis",
"Gorillo Subwoofero","Rubrikiko","Los Amigos","Cooki and Milki","Spooky and Pumpky",
"Fragrama and Chocrama","Guest 666","Reinito Sleighito","Popcuru and Fizzuru","La Fuse Machine",
"La Craft Machine","Celestial Pegasus","Rubiko and Kubiko","Gym Bros","Celularcini Viciosini",
"Globa Steppa","Quackini Snackini","Examen Bros","Pretzo Robo","Fragola La La La",
"Cloverat Clapat","La Food Combinasion","Tralaledon","Bearito Cabinito","Cerberus",
"Capitano Moby","Burguro And Fryuro","Garama and Madundung","Jolly Jolly Sahur","Abyssaloco",
"Pizza and Ranch","Cash or Card","La Secret Combinasion",
}
_G.Els_PrioSet = {}
for _, n in ipairs(priorityList) do
if type(n) == "string" and n ~= "" then
_G.Els_PrioSet[string.lower(n)] = true
end
end
_G.Els_SweepNonPrio = function() end
Config = {
AutoStealEnabled = true,
AutoGrabRadius = 110,
AutoTPPriority = true,
StealNearest = false,
StealMode = "Priority",
PriorityList = priorityList,
KickToPS = false,
InfiniteJump = true,
WaveriderSpeedEnabled = false,
WaveriderSpeed = 140,
WaveriderSpeedKey = "Q",
AutoClone = true,
InvSteal = true,
InvStealAngle = 220,
InvStealDepth = 10,
TpSettings = {
Tool = "Flying Bee",
CloneDelayVal = 0.27,
GrabbleTPSpeed = 480,
ElsSkipSettle = true,
ElsMaxTries = 3,
ElsWatchTime = 4,
JumpTP = true,
JumpFarDist = 170,
HopTime = 0.25,
HopHeight = 6,
MiniTPSpeed = 100,
},
}
local Els_CFG_FILE = "Els_Hub_Settings.json"
local function elsSaveSettings()
return (pcall(function()
if not writefile then error("no writefile") end
local data = {
AutoClone = Config.AutoClone,
InvSteal = Config.InvSteal,
KickToPS = Config.KickToPS,
InfiniteJump = Config.InfiniteJump,
WaveriderSpeedEnabled = Config.WaveriderSpeedEnabled,
WaveriderSpeed = Config.WaveriderSpeed,
StealNearest = Config.StealNearest,
}
writefile(Els_CFG_FILE, game:GetService("HttpService"):JSONEncode(data))
end))
end
_G.Els_SaveSettings = elsSaveSettings
local _elsSaveQueued = false
function _G.Els_AutoSave()
if _elsSaveQueued then return end
_elsSaveQueued = true
task.delay(0.5, function()
_elsSaveQueued = false
pcall(elsSaveSettings)
end)
end
pcall(function()
if isfile and readfile and isfile(Els_CFG_FILE) then
local saved = game:GetService("HttpService"):JSONDecode(readfile(Els_CFG_FILE))
if type(saved) == "table" then
for k, v in pairs(saved) do
if Config[k] ~= nil then Config[k] = v end
end
end
end
end)
Config.WaveriderSpeedEnabled = false
function instantClone()
local c = LocalPlayer.Character
if not c then return end
local h = c:FindFirstChildOfClass("Humanoid")
if not h then return end
local cl = LocalPlayer.Backpack:FindFirstChild("Quantum Cloner") or c:FindFirstChild("Quantum Cloner")
if not cl then return end
pcall(function() h:UnequipTools() end)
task.wait()
if cl.Parent ~= c then h:EquipTool(cl); task.wait() end
_G.isCloning = true
cl:Activate()
task.wait(0.05)
local r = _G.Els_GetRemoteByHash and (_G.Els_GetRemoteByHash("QuantumCloner/OnTeleport") or _G.Els_GetRemoteByHash("ItemUse/QuantumClonerTeleport"))
if r then
pcall(function() r:FireServer() end)
else
local pg = LocalPlayer:FindFirstChild("PlayerGui")
local tf = pg and pg:FindFirstChild("ToolsFrames")
local qc = tf and tf:FindFirstChild("QuantumCloner")
local tb = qc and qc:FindFirstChild("TeleportToClone")
if tb then
tb.Visible = true
pcall(function() firesignal(tb.MouseButton1Click) end)
pcall(function() firesignal(tb.MouseButton1Up) end)
pcall(function() firesignal(tb.Activated) end)
end
end
task.delay(0.55, function() _G.isCloning = false end)
end
do
local LP = LocalPlayer
local RS = ReplicatedStorage
local CARPET_NAMES = _G.Els_CarpetNames or { "Flying Bee", "Witch's Broom", "Waverider", "Flying Carpet", "Santa's Sleigh", "Cupid's Wings" }
local function findTool(name)
local char = LP.Character
local bp = LP:FindFirstChild("Backpack")
return (char and char:FindFirstChild(name)) or (bp and bp:FindFirstChild(name))
end
local _eqCarpetName
local function _carpetInChar(char)
if not char then return nil end
if _eqCarpetName then
local t = char:FindFirstChild(_eqCarpetName)
if t then return _eqCarpetName end
_eqCarpetName = nil
end
for _, n in ipairs(CARPET_NAMES) do
local t = char:FindFirstChild(n)
if t then _eqCarpetName = n; return n end
end
return nil
end
local function equipCarpet()
if _G.isCloning then return nil end
local char = LP.Character
if not _G.__Els_GrappleFired then return _carpetInChar(char) end
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not hum then return nil end
local held = _carpetInChar(char)
local preferred = _G.Els_CarpetChoice or (Config and Config.TpSettings and Config.TpSettings.Tool)
if held and (held == preferred or not preferred or not findTool(preferred)) then return held end
if preferred then
local pt = findTool(preferred)
if pt and pt:IsA("Tool") then
if pt.Parent ~= char then pcall(function() hum:EquipTool(pt) end) end
_eqCarpetName = preferred
return preferred
end
end
for _, n in ipairs(CARPET_NAMES) do
local t = findTool(n)
if t and t:IsA("Tool") then
if t.Parent ~= char then pcall(function() hum:EquipTool(t) end) end
_eqCarpetName = n
return n
end
end
return nil
end
_G.Els_EquipCarpet = equipCarpet
_G.Els_CarpetNames = CARPET_NAMES
end
do
function _G.D3GovClamp(v)
local cap = 480
local n = tonumber(v) or (Config and Config.TpSettings and tonumber(Config.TpSettings.GrabbleTPSpeed)) or cap
if n > cap then n = cap end
return n
end
end
if not _G.__Els_SyncBoot then
do
local _xchan
local _synInst, _syncMod
local function _synNow()
if _synInst and _synInst.Parent then return _synInst end
local p = ReplicatedStorage:FindFirstChild("Packages")
_synInst = p and p:FindFirstChild("Synchronizer")
return _synInst
end
local function _trySenv()
if _xchan then return true end
local syn = _synNow()
if not syn then return false end
if type(_syncMod) ~= "table" then
local req = (getrenv and getrenv().require) or require
local ok, mod = pcall(req, syn)
if ok and type(mod) == "table" then _syncMod = mod end
end
local getFn = type(_syncMod) == "table" and rawget(_syncMod, "Get")
local gf = getfenv or (debug and debug.getfenv)
if type(getFn) ~= "function" or type(gf) ~= "function" then return false end
local ok, env = pcall(gf, getFn)
if not ok or type(env) ~= "table" then return false end
local ch = rawget(env, "Channels")
if type(ch) ~= "table" then return false end
_xchan = ch
return true
end
local function _chans()
if _xchan then return _xchan end
_trySenv()
return _xchan
end
_G.XenSyncAll = function() return _chans() end
_G.XenSyncGet = function(idx)
local t = _chans()
if not t or idx == nil then return nil end
local ok, cd = pcall(rawget, t, idx)
if ok and type(cd) == "table" then return cd end
local ok2, cd2 = pcall(function() return t[idx] end)
if ok2 and type(cd2) == "table" then return cd2 end
return nil
end
_G.Els_IsPlotChanKey = function(k)
return type(k) == "string" and #k >= 32 and string.find(k, "-", 1, true) ~= nil
end
_G.sProp = function(ch, key)
if type(ch) ~= "table" or key == nil then return nil end
local ct = rawget(ch, "CacheTable")
if type(ct) ~= "table" then
local okC, c2 = pcall(function() return ch.CacheTable end)
if okC and type(c2) == "table" then ct = c2 end
end
if type(ct) ~= "table" then return nil end
local v = rawget(ct, key)
if v ~= nil then return v end
local okV, v2 = pcall(function() return ct[key] end)
if okV then return v2 end
return nil
end
end
end
do
local Players    = game:GetService("Players")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer
local ANGVELSSpeed = { CARPET = 480 }
if Config and Config.TpSettings then
if tonumber(Config.TpSettings.GrabbleTPSpeed) then
ANGVELSSpeed.CARPET = math.min(480, tonumber(Config.TpSettings.GrabbleTPSpeed))
end
end
local _routeVia = "ligne"
do
pcall(function()
settings().Physics.AllowSleep = false
settings().Physics.PhysicsEnvironmentalThrottle = Enum.EnviromentalPhysicsThrottle.Disabled
settings().Physics.ThrottleAdjustTime = 0
end)
pcall(function()
game:GetService("NetworkClient"):SetOutgoingKBPSLimit(100000)
end)
end
local function getPlotChannel(plotName)
local channel
pcall(function() channel = _G.XenSyncGet(plotName) end)
return channel
end
local function channelGet(channel, key)
return _G.sProp(channel, key)
end
local _myPlotYes = setmetatable({}, { __mode = "k" })
local function isMyPlot(channel)
if not channel then return false end
if _myPlotYes[channel] then return true end
local owner = channelGet(channel, "Owner")
if not owner then return false end
local result = false
pcall(function()
if typeof(owner) == "Instance" and owner:IsA("Player") then
result = owner.UserId == LP.UserId
elseif type(owner) == "table" and owner.UserId then
result = owner.UserId == LP.UserId
elseif typeof(owner) == "Instance" then
result = owner == LP
end
end)
if result then _myPlotYes[channel] = true end
return result
end
_G.Els_IsMyPlot = isMyPlot
local function isPlotUnlocked(plotName)
local ok, res = pcall(function()
local channel = getPlotChannel(plotName)
if not channel then return false end
return channelGet(channel, "BlockEndTimeFirstFloor") == nil
end)
return ok and (res == true)
end
local _podiumPos = setmetatable({}, { __mode = "k" })
local _slotStr = {}
local function _slotKey(slot)
local s = _slotStr[slot]
if s == nil then s = tostring(slot); _slotStr[slot] = s end
return s
end
local function _cheapPos(inst)
if not inst then return nil end
if inst:IsA("BasePart") then return inst.Position end
local pp = inst.PrimaryPart
if pp then return pp.Position end
local p = inst:FindFirstChildWhichIsA("BasePart")
return p and p.Position or nil
end
local function _plotWorldPos(plot)
local p = _cheapPos(plot)
if p then return p end
for _, n in ipairs({ "PlotSign", "MainRoot", "Base", "Floor", "Spawn" }) do
p = _cheapPos(plot:FindFirstChild(n))
if p then return p end
end
return nil
end
local function getPetPosition(plot, slot)
if not plot then return nil end
slot = _slotKey(slot)
local sub = _podiumPos[plot]
if sub == nil then sub = {}; _podiumPos[plot] = sub end
local hit = sub[slot]
if hit then return hit end
local podiums = plot:FindFirstChild("AnimalPodiums")
if not podiums then return nil end
local podium = podiums:FindFirstChild(slot)
if not podium then
for _, ch in ipairs(podiums:GetChildren()) do
if tostring(ch.Name) == slot then podium = ch; break end
end
end
if not podium then return nil end
local base = podium:FindFirstChild("Base")
local spawn = base and base:FindFirstChild("Spawn")
local pos = _cheapPos(spawn) or _cheapPos(base) or _cheapPos(podium)
if pos then
sub[slot] = pos
return pos
end
return nil
end
local function _findPlot(plotName)
local Plots = workspace:FindFirstChild("Plots")
if not Plots or plotName == nil then return nil end
local name = tostring(plotName)
local plot = Plots:FindFirstChild(name)
if plot then return plot end
for _, pl in ipairs(Plots:GetChildren()) do
if pl.Name == name or tostring(pl.Name) == name then return pl end
end
return nil
end
local function _ensurePetPos(p)
if not p then return nil end
if p.position then return p.position end
local plot = _findPlot(p.plot)
if not plot then return nil end
local pos = getPetPosition(plot, p.slot)
if pos then
p.position = pos
return pos
end
local hint = _plotWorldPos(plot)
if hint then p.plotHint = hint end
return nil
end
local _BLOCKING_MACHINE_TYPES = { Fuse=true, Duel=true, Trade=true, Crafting=true }
local function _ANGVELSIsFusing(animalData)
if type(animalData) ~= "table" then return false end
local m = animalData.Machine
if type(m) ~= "table" then return false end
return _BLOCKING_MACHINE_TYPES[m.Type] == true and m.Active == true
end
local _prioRank = {}
do
local list = (Config and Config.PriorityList) or priorityList
if type(list) == "table" then
for i, n in ipairs(list) do
if type(n) == "string" then _prioRank[string.lower(n)] = i end
end
end
end
local _MUT_RANK = {
eclipse = 1,
crystal = 2,
phantom = 3,
bloodrot = 4,
cyber = 5,
divine = 6,
divin = 6,
cursed = 7,
yinyang = 8,
yingyang = 8,
radioactive = 9,
galaxy = 10,
lava = 11,
candy = 12,
rainbow = 13,
[""] = 14,
none = 14,
normal = 14,
base = 14,
default = 14,
diamond = 14,
gold = 14,
}
local function _adGen(index, mut, traits)
local f = _G._mynxxGen
if type(f) ~= "function" then return 0 end
local ok, v = pcall(f, index, mut, traits)
v = ok and tonumber(v) or 0
if v ~= v or v == math.huge then return 0 end
return v
end
local function _adMut(ad)
if type(ad) ~= "table" then return "" end
local m = ad.Mutation or ad.mutation or ad.Mut
if type(m) == "table" then
m = m.Name or m.Index or m.Type or m[1]
end
if type(m) ~= "string" then return "" end
return m
end
local function _mutRank(m)
local k = tostring(m or ""):lower():gsub("[%s%-_]", "")
return _MUT_RANK[k] or 99
end
local function _bestPrioOnBase(plotName, animalList)
local best, bestRank, bestMut, bestGen = nil, math.huge, 99, -1
if type(animalList) ~= "table" then return nil end
for slot, animalData in pairs(animalList) do
if type(animalData) ~= "table" then continue end
local animalName = animalData.Index
if not animalName then continue end
local rank = _prioRank[string.lower(animalName)] or 9999
if _ANGVELSIsFusing(animalData) then continue end
local mut = _adMut(animalData)
local mutRank = _mutRank(mut)
local gen = _adGen(animalName, mut, animalData.Traits)
local same = best and string.lower(animalName) == string.lower(best.index)
local take = false
if not best then
take = true
elseif rank < bestRank then
take = true
elseif same and mutRank < bestMut then
take = true
elseif same and mutRank == bestMut and gen > bestGen then
take = true
end
if take then
bestRank = rank
bestMut = mutRank
bestGen = gen
best = {
name = animalName, index = animalName, position = nil,
plotHint = nil, mutation = mut, gen = gen,
plot = tostring(plotName), slot = tostring(slot),
}
end
end
return best
end
_G.Els_NukePlotPodiums = function() end
_G.Els_StripNonPrioPodiums = function() end
local function scanAllPets()
local pets = {}
local isKey = _G.Els_IsPlotChanKey
local best, bestPlot
local reg = _G.XenSyncAll and _G.XenSyncAll()
if type(reg) == "table" then
for name, ch in next, reg do
if not (isKey and isKey(name)) then continue end
if not ch then continue end
if isMyPlot(ch) then
_G.__Els_MyPlot = tostring(name)
continue
end
local cand = _bestPrioOnBase(name, channelGet(ch, "AnimalList"))
if cand then
local take = not best
if best then
local ra = _prioRank[string.lower(cand.index)] or math.huge
local rb = _prioRank[string.lower(best.index)] or math.huge
local ma, mb = _mutRank(cand.mutation), _mutRank(best.mutation)
take = ra < rb or (ra == rb and (ma < mb
or (ma == mb and (tonumber(cand.gen) or 0) > (tonumber(best.gen) or 0))))
end
if take then best, bestPlot = cand, tostring(name) end
end
end
end
if best then
pets[1] = best
pcall(_G.Els_LockPrioPlot, bestPlot)
end
return pets
end
_G.Els_ScanPets = scanAllPets
task.spawn(function()
local t0 = os.clock()
while os.clock() - t0 < 20 do
local plots = workspace:FindFirstChild("Plots")
if plots then
for _, plot in ipairs(plots:GetChildren()) do
local ch
pcall(function() ch = _G.XenSyncGet(plot.Name) end)
if ch and isMyPlot(ch) then
_G.__Els_MyPlot = plot.Name
if _G.__Els_KeepPlot then
pcall(_G.Els_LockPrioPlot, _G.__Els_KeepPlot)
end
return
end
end
end
task.wait()
end
end)
local UPPER = {
B = {{coord=Vector3.new(-487.921448,16.850713,-75.768013),facing="NORTH"},{coord=Vector3.new(-332.379730,16.850722,-75.762100),facing="NORTH"},{coord=Vector3.new(-487.134918,16.850713,-18.094154),facing="SOUTH"},{coord=Vector3.new(-316.300171,16.850713,-17.845898),facing="SOUTH"}},
C = {{coord=Vector3.new(-330.765381,16.850713,31.424425),facing="NORTH"},{coord=Vector3.new(-502.989349,16.850713,31.172430),facing="NORTH"},{coord=Vector3.new(-489.077087,16.850713,89.010147),facing="SOUTH"},{coord=Vector3.new(-330.908936,16.850713,88.930145),facing="SOUTH"}},
D = {{coord=Vector3.new(-331.264893,16.850713,138.209167),facing="NORTH"},{coord=Vector3.new(-487.935181,16.850713,138.026321),facing="NORTH"},{coord=Vector3.new(-487.774933,16.850713,195.882538),facing="SOUTH"},{coord=Vector3.new(-330.799133,16.850575,196.022354),facing="SOUTH"}},
}
local LOWER = {
B = {{coord=Vector3.new(-335.725586,-3.048217,-74.984589),facing="NORTH"},{coord=Vector3.new(-503.214233,-3.048217,-75.043137),facing="NORTH"},{coord=Vector3.new(-483.619385,-3.718430,-18.844337),facing="SOUTH"},{coord=Vector3.new(-316.147095,-3.048218,-18.818844),facing="SOUTH"}},
C = {{coord=Vector3.new(-335.985413,-3.048218,32.051426),facing="NORTH"},{coord=Vector3.new(-503.277008,-3.048217,31.956175),facing="NORTH"},{coord=Vector3.new(-483.749390,-3.048218,88.147003),facing="SOUTH"},{coord=Vector3.new(-315.793823,-3.048217,88.163979),facing="SOUTH"}},
D = {{coord=Vector3.new(-335.476654,-3.048218,139.001083),facing="NORTH"},{coord=Vector3.new(-503.710083,-3.048218,138.989883),facing="NORTH"},{coord=Vector3.new(-315.654938,-3.048218,195.302444),facing="SOUTH"},{coord=Vector3.new(-483.859253,-3.048218,195.269043),facing="SOUTH"}},
}
local UPPER_Y_THRESHOLD = 7
local TALL_PETS = { ["La Secret Combinasion"]=true, ["La Jolly Grande"]=true }
local TALL_OFFSET = 3
local BASES_LOW = {
[1]=Vector3.new(-476.52,-2,220.94),[2]=Vector3.new(-476.52,-2,113.77),
[3]=Vector3.new(-476.52,-2,6.18),[4]=Vector3.new(-476.52,-2,-101.07),
[5]=Vector3.new(-342.66,-2,221.45),[6]=Vector3.new(-342.66,-2,113.41),
[7]=Vector3.new(-342.66,-2,6.25),[8]=Vector3.new(-342.66,-2,-99.73),
}
local BASES_HIGH = {
[1]=Vector3.new(-479.51,18,220.94),[2]=Vector3.new(-479.51,18,113.77),
[3]=Vector3.new(-479.51,18,6.18),[4]=Vector3.new(-479.51,18,-101.07),
[5]=Vector3.new(-339.48,18,221.45),[6]=Vector3.new(-339.48,18,113.41),
[7]=Vector3.new(-339.48,18,6.25),[8]=Vector3.new(-339.48,18,-99.73),
}
local _PLOT_BOXES = {
[1] = { minX = -525.25, maxX = -479.75, minY = -10.10, maxY = 43.90, minZ = 196.61, maxZ = 242.11 },
[2] = { minX = -525.25, maxX = -479.75, minY = -10.10, maxY = 43.90, minZ = 89.61, maxZ = 135.11 },
[3] = { minX = -525.25, maxX = -479.75, minY = -10.10, maxY = 43.90, minZ = -17.39, maxZ = 28.11 },
[4] = { minX = -525.25, maxX = -479.75, minY = -10.10, maxY = 43.90, minZ = -124.39, maxZ = -78.89 },
[5] = { minX = -339.44, maxX = -293.94, minY = -10.10, maxY = 43.90, minZ = 199.11, maxZ = 244.61 },
[6] = { minX = -339.44, maxX = -293.94, minY = -10.10, maxY = 43.90, minZ = 92.11, maxZ = 137.61 },
[7] = { minX = -339.44, maxX = -293.94, minY = -10.10, maxY = 43.90, minZ = -14.89, maxZ = 30.61 },
[8] = { minX = -339.44, maxX = -293.94, minY = -10.10, maxY = 43.90, minZ = -121.89, maxZ = -76.39 },
}
local _PLOT_PAD = 8
local _SHOP_PAD = 4
local function _segHitsPlotPad(a, b, k)
local box = _PLOT_BOXES[k]
local minX, maxX = box.minX - _PLOT_PAD, box.maxX + _PLOT_PAD
local minZ, maxZ = box.minZ - _PLOT_PAD, box.maxZ + _PLOT_PAD
local dx, dz = b.X - a.X, b.Z - a.Z
local t0, t1 = 0, 1
local function clip(p, q)
if p > -1e-12 and p < 1e-12 then
return q >= 0
end
local r = q / p
if p < 0 then
if r > t1 then return false end
if r > t0 then t0 = r end
else
if r < t0 then return false end
if r < t1 then t1 = r end
end
return true
end
if not clip(-dx, a.X - minX) then return false end
if not clip(dx, maxX - a.X) then return false end
if not clip(-dz, a.Z - minZ) then return false end
if not clip(dz, maxZ - a.Z) then return false end
return true
end
local FRONT_Y_LOW = -3.048217
local FRONT_Y_HIGH = 16.850713
local COLUMN_SPLIT_X = -410
local FRONT_Z_CLAMP = 8
local SIDE_NEAR_Z = 45
local function getClosestBaseIdx(pos)
local closest, dist = 1, math.huge
for i = 1, 8 do
local b = BASES_LOW[i]
local d = (pos.X - b.X)^2 + (pos.Z - b.Z)^2
if d < dist then dist = d; closest = i end
end
return closest
end
do
local function initializeEliteGround()
_G.EliteRedLines=true
do
local boxes={}
local holder
local SKIP={InvisibleWalls=true,LaserHitbox=true,DeliveryHitbox=true,StealHitbox=true,Hitbox=true,AnimalTarget=true,Multiplier=true}
local function lineColor()
local c=_G.EliteRedLineColor
if typeof(c)=="Color3"then return c end
return Color3.fromRGB(255,35,35)
end
local function getHolder()
if holder and holder.Parent then return holder end
holder=Instance.new("Folder")
holder.Name="ElsEliteGround"
holder:SetAttribute("ElsVisual",true)
holder.Parent=workspace
return holder
end
function _G.Els_AABB(root)
local minx,miny,minz=math.huge,math.huge,math.huge
local maxx,maxy,maxz=-math.huge,-math.huge,-math.huge
local found=0
local list=root:GetDescendants()
if root:IsA("BasePart")then list[#list+1]=root end
local t0=os.clock()
for i=1,#list do
local d=list[i]
if d:IsA("BasePart")and not SKIP[d.Name]then
local par=d.Parent
if not(par and SKIP[par.Name])then
local c,s=d.CFrame,d.Size
local r,u,l=c.RightVector,c.UpVector,c.LookVector
local ex=0.5*(math.abs(r.X)*s.X+math.abs(u.X)*s.Y+math.abs(l.X)*s.Z)
local ey=0.5*(math.abs(r.Y)*s.X+math.abs(u.Y)*s.Y+math.abs(l.Y)*s.Z)
local ez=0.5*(math.abs(r.Z)*s.X+math.abs(u.Z)*s.Y+math.abs(l.Z)*s.Z)
local p=c.Position
if p.X-ex<minx then minx=p.X-ex end
if p.Y-ey<miny then miny=p.Y-ey end
if p.Z-ez<minz then minz=p.Z-ez end
if p.X+ex>maxx then maxx=p.X+ex end
if p.Y+ey>maxy then maxy=p.Y+ey end
if p.Z+ez>maxz then maxz=p.Z+ez end
found=found+1
end
end
if os.clock()-t0>0.004 then
task.wait()
t0=os.clock()
end
end
if found==0 then return nil end
return minx,miny,minz,maxx,maxy,maxz,found
end
local rayParams=RaycastParams.new()
rayParams.FilterType=Enum.RaycastFilterType.Exclude
rayParams.IgnoreWater=true
local function groundY(minx,miny,minz,maxx,maxy,maxz)
rayParams.FilterDescendantsInstances={getHolder()}
local off=3
local xs={minx-off,(minx+maxx)/2,maxx+off}
local zs={minz-off,(minz+maxz)/2,maxz+off}
local ys={}
for xi=1,3 do
for zi=1,3 do
if not(xi==2 and zi==2)then
local r=workspace:Raycast(Vector3.new(xs[xi],maxy+10,zs[zi]),Vector3.new(0,-(maxy-miny)-400,0),rayParams)
if r then ys[#ys+1]=r.Position.Y end
end
end
end
if#ys==0 then return nil end
table.sort(ys)
return ys[math.max(1,math.floor(#ys/3)+1)]
end
function _G.Els_DrawBox(key,minx,miny,minz,maxx,maxy,maxz,gyFallback)
local sx,sz=maxx-minx,maxz-minz
if sx<2 or sz<2 then return end
local t=tonumber(_G.EliteRedLineWidth)or 0.2
local e=boxes[key]
local sig=string.format("%d|%.1f|%.1f|%.1f|%.1f|%.2f",math.floor(os.clock()/20),minx,minz,maxx,maxz,t)
if e and e.folder and e.folder.Parent and e.sig==sig then return end
local gy=groundY(minx,miny,minz,maxx,maxy,maxz)or gyFallback
if not gy or gy>maxy or gy<miny-80 then gy=miny end
if not(e and e.folder and e.folder.Parent)then
local count=0
for _ in pairs(boxes)do count=count+1 end
if not e and count>=14 then return end
if e then pcall(function()e.folder:Destroy()end)end
local folder=Instance.new("Folder")
folder.Name="L"..tostring(key)
folder.Parent=getHolder()
local parts={}
for i=1,4 do
local p=Instance.new("Part")
p.Anchored=true
p.CanCollide=false
p.CanQuery=false
p.CanTouch=false
p.CastShadow=false
p.Material=Enum.Material.SmoothPlastic
p.Reflectance=0
p.TopSurface=Enum.SurfaceType.Smooth
p.BottomSurface=Enum.SurfaceType.Smooth
p.Parent=folder
parts[i]=p
end
e={folder=folder,parts=parts}
boxes[key]=e
end
e.sig=sig
local h=0.06
local off=t/2+0.6
local x0,x1,z0,z1=minx-off,maxx+off,minz-off,maxz+off
local y=gy+h/2+0.02
local col=lineColor()
local ps=e.parts
ps[1].Size=Vector3.new(x1-x0+t,h,t)
ps[1].CFrame=CFrame.new((x0+x1)/2,y,z0)
ps[2].Size=Vector3.new(x1-x0+t,h,t)
ps[2].CFrame=CFrame.new((x0+x1)/2,y,z1)
ps[3].Size=Vector3.new(t,h,z1-z0-t)
ps[3].CFrame=CFrame.new(x0,y,(z0+z1)/2)
ps[4].Size=Vector3.new(t,h,z1-z0-t)
ps[4].CFrame=CFrame.new(x1,y,(z0+z1)/2)
for i=1,4 do ps[i].Color=col end
end
function _G.Els_HasBox(key)return boxes[key]~=nil end
function _G.Els_PruneBoxes(prefix,keep)
for k,e in pairs(boxes)do
if string.sub(k,1,#prefix)==prefix and not keep[k]then
pcall(function()e.folder:Destroy()end)
boxes[k]=nil
end
end
end
function _G.EliteClearRedLines()
for k,e in pairs(boxes)do
pcall(function()e.folder:Destroy()end)
boxes[k]=nil
end
end
task.spawn(function()
if _G.EliteRedLines==false then return end
if not game:IsLoaded()then game.Loaded:Wait()end
local plots=workspace:FindFirstChild("Plots")or workspace:WaitForChild("Plots",60)
if not plots then return end
local measured={}
local learned={}
local seen=setmetatable({},{__mode="k"})
local function col(i)return i<=4 and"w"or"e"end
for _,s in pairs((_G.Els_EliteGroundSnapshot or {}).plots or {})do
if s[7] and s[7]>=60 and s[4]-s[1]<=400 and s[6]-s[3]<=400 then
local cx,cz=(s[1]+s[4])/2,(s[3]+s[6])/2
local idx=getClosestBaseIdx(Vector3.new(cx,0,cz))
local B=BASES_LOW[idx]
if B then
measured[idx]={minx=s[1],miny=s[2],minz=s[3],maxx=s[4],maxy=s[5],maxz=s[6]}
learned[col(idx)]={dx=cx-B.X,dz=cz-B.Z,sx=s[4]-s[1],sz=s[6]-s[3],lo=s[2]-B.Y,hi=s[5]-B.Y}
end
end
end
local function record(plot)
if type(BASES_LOW)~="table"or type(getClosestBaseIdx)~="function"then return false end
local snap=_G.Els_EliteGroundSnapshot and _G.Els_EliteGroundSnapshot.plots[plot.Name]
local minx,miny,minz,maxx,maxy,maxz,n
if snap then minx,miny,minz,maxx,maxy,maxz,n=table.unpack(snap)
else minx,miny,minz,maxx,maxy,maxz,n=_G.Els_AABB(plot)end
if not minx or n<60 then return false end
if(maxx-minx)>400 or(maxz-minz)>400 then return false end
local cx,cz=(minx+maxx)/2,(minz+maxz)/2
local idx=getClosestBaseIdx(Vector3.new(cx,0,cz))
local B=BASES_LOW[idx]
if not B then return false end
local m={minx=minx,miny=miny,minz=minz,maxx=maxx,maxy=maxy,maxz=maxz}
measured[idx]=m
learned[col(idx)]={dx=cx-B.X,dz=cz-B.Z,sx=maxx-minx,sz=maxz-minz,lo=miny-B.Y,hi=maxy-B.Y}
return true
end
local function synth(i)
local B=BASES_LOW[i]
local L=learned[col(i)]
local mirror=false
if not L then
L=learned[i<=4 and"e"or"w"]
mirror=true
end
if not B or not L then return nil end
local cx=B.X+(mirror and-L.dx or L.dx)
local cz=B.Z+L.dz
return cx-L.sx/2,B.Y+L.lo,cz-L.sz/2,cx+L.sx/2,B.Y+L.hi,cz+L.sz/2
end
while true do
if _G.EliteRedLines~=false and type(BASES_LOW)=="table"then
local now=os.clock()
local count=0
for _,plot in ipairs(plots:GetChildren())do
if count<8 and(plot:IsA("Model")or plot:IsA("Folder"))and plot:FindFirstChild("AnimalPodiums")then
count=count+1
local rec=seen[plot]
if not rec then
rec={n=0}
seen[plot]=rec
end
local age=rec.t0 and now-rec.t0 or 0
if rec.n==0 or(rec.n==1 and age>=8)or(rec.n==2 and age>=25)then
local ok,done=pcall(record,plot)
if ok and done then
rec.n=rec.n+1
rec.t0=rec.t0 or now
end
end
end
end
for i=1,8 do
local m=measured[i]
if m then
pcall(_G.Els_DrawBox,"base_"..i,m.minx,m.miny,m.minz,m.maxx,m.maxy,m.maxz)
else
local a,b,c,d,e,f=synth(i)
if a then pcall(_G.Els_DrawBox,"base_"..i,a,b,c,d,e,f)end
end
end
end
task.wait(1)
end
end)
local SHOPNAMES={shop=true,itemshop=true,itemsshop=true}
if type(_G.EliteRemoveNames)=="table"then
for _,n in ipairs(_G.EliteRemoveNames)do
if type(n)=="string"then SHOPNAMES[(string.lower(n):gsub("[%s_%-]",""))]=true end
end
end
local SKIP_ROOT={Plots=true,RenderedMovingAnimals=true,Camera=true,Terrain=true}
local function notWheel(low)
return not(string.find(low,"wheel",1,true)or string.find(low,"spin",1,true)or string.find(low,"eclipse",1,true))
end
local function rootOk(inst)
local top=inst
while top.Parent and top.Parent~=workspace do top=top.Parent end
return top.Parent==workspace and not SKIP_ROOT[top.Name]
end
local function shopCandidate(inst)
local cn=inst.ClassName
if cn~="Model"and cn~="Folder"then return false end
local low=string.lower(inst.Name)
if not notWheel(low)then return false end
local nm=(low:gsub("[%s_%-]",""))
if not(SHOPNAMES[nm]or string.find(nm,"itemshop",1,true))then return false end
return rootOk(inst)
end
local function drawShop(inst,slice)
local minx,miny,minz,maxx,maxy,maxz=_G.Els_AABB(inst)
if not minx then return false end
local sx,sz=maxx-minx,maxz-minz
if sx<8 or sz<8 or sx>250 or sz>250 then return false end
local total,anch=0,0
for _,d in ipairs(inst:GetDescendants())do
if d:IsA("BasePart")then
total=total+1
if d.Anchored then anch=anch+1 end
end
end
if total<5 or anch<total*0.6 then return false end
_G.Els_DrawBox("shop_"..inst.Name,minx,miny,minz,maxx,maxy,maxz)
return true
end
local shopDrawn=false
local function noteShop(inst)
if _G.EliteRedLines==false then return end
if not shopCandidate(inst)then return end
local okD,resD=pcall(drawShop,inst)
if okD and resD then shopDrawn=true end
for _,dt in ipairs({1.5,6,15})do
task.delay(dt,function()pcall(drawShop,inst)end)
end
end
local origPark=_G.Els_Park
if type(origPark)=="function"then
_G.Els_Park=function(inst,...)
if typeof(inst)=="Instance"then pcall(noteShop,inst)end
return origPark(inst,...)
end
end
local function allModels()
local ok,r=pcall(function()return workspace:QueryDescendants("Model, Folder")end)
if ok and type(r)=="table"then return r end
return workspace:GetDescendants()
end
task.spawn(function()
if not game:IsLoaded()then game.Loaded:Wait()end
workspace.DescendantAdded:Connect(function(d)
local cn=d.ClassName
if cn=="Model"or cn=="Folder"then task.defer(noteShop,d)end
end)
local all=allModels()
local t0=os.clock()
for i=1,#all do
local d=all[i]
local cn=d.ClassName
if cn=="Model"or cn=="Folder"then noteShop(d)end
if os.clock()-t0>0.004 then
task.wait()
t0=os.clock()
end
end
task.wait(20)
if shopDrawn or _G.EliteRedLines==false then return end
local best,bestArea
local names={}
t0=os.clock()
for _,d in ipairs(allModels())do
if os.clock()-t0>0.004 then
task.wait()
t0=os.clock()
end
local cn=d.ClassName
if(cn=="Model"or cn=="Folder")then
local low=string.lower(d.Name)
if string.find(low,"shop",1,true)and notWheel(low)and not string.find(low,"robux",1,true)and rootOk(d)then
names[#names+1]=d.Name
local ok,minx,_,minz,maxx,_,maxz=pcall(_G.Els_AABB,d)
if ok and minx then
local area=(maxx-minx)*(maxz-minz)
if area>=64 and area<=62500 and(not bestArea or area>bestArea)then best,bestArea=d,area end
end
end
end
end
pcall(print,"[LINES] objects with 'shop' in the name: "..(#names>0 and table.concat(names,", ")or"none found"))
local okB,resB
if best then okB,resB=pcall(drawShop,best)end
if best and okB and resB then
shopDrawn=true
pcall(print,"[LINES] guessed the item shop is '"..best.Name.."' - if that is wrong, run with _G.EliteRemoveNames={\"RealName\"}")
end
end)
end
task.defer(function()
for name,b in pairs((_G.Els_EliteGroundSnapshot or {}).shops or {})do
pcall(_G.Els_DrawBox,"shop_"..name,table.unpack(b,1,6))
end
end)
end
task.spawn(function()
task.wait(5)
pcall(initializeEliteGround)
end)
end
local function buildFrontCandidate(idx, isUpper, playerZ)
local base = isUpper and BASES_HIGH[idx] or BASES_LOW[idx]
local frontY = isUpper and FRONT_Y_HIGH or FRONT_Y_LOW
local frontZ = math.clamp(playerZ - base.Z, -FRONT_Z_CLAMP, FRONT_Z_CLAMP) + base.Z
local coord = Vector3.new(base.X, frontY, frontZ)
local faceDir = (idx <= 4) and Vector3.new(-1, 0, 0) or Vector3.new(1, 0, 0)
return coord, faceDir
end
local function plotSides(coordTable, idx)
local base = BASES_LOW[idx]
local isWest = idx <= 4
local out = {}
for _, coords in pairs(coordTable) do
for _, data in ipairs(coords) do
if ((data.coord.X < COLUMN_SPLIT_X) == isWest)
and math.abs(data.coord.Z - base.Z) < SIDE_NEAR_Z then
out[#out + 1] = data
end
end
end
return out
end
local function cloneDestCandidates(hrpPos, petPos, petName)
local adjY = petPos.Y
if TALL_PETS[petName] then adjY = petPos.Y - TALL_OFFSET end
local coordTable = adjY > UPPER_Y_THRESHOLD and UPPER or LOWER
local isUpper = (coordTable == UPPER)
local idx = getClosestBaseIdx(petPos)
local frontCoord, frontFace = buildFrontCandidate(idx, isUpper, hrpPos.Z)
local list = { { coord = frontCoord, face = frontFace } }
for _, d in ipairs(plotSides(coordTable, idx)) do
local face = d.facing == "NORTH" and Vector3.new(0, 0, -1) or Vector3.new(0, 0, 1)
list[#list + 1] = { coord = d.coord, face = face }
end
return list
end
local function resolveCloneDest(hrpPos, petPos, petName)
local list = cloneDestCandidates(hrpPos, petPos, petName)
local bestCoord, bestFace = list[1].coord, list[1].face
local bestDist = (hrpPos - bestCoord).Magnitude
for i = 2, #list do
local dd = (hrpPos - list[i].coord).Magnitude
if dd < bestDist then
bestDist = dd
bestCoord = list[i].coord
bestFace = list[i].face
end
end
return bestCoord, bestFace
end
local _PUSH_SKIP = {
Floor = true, Spawn = true, MainRoot = true, AnimalTarget = true,
Multiplier = true, DeliveryHitbox = true, StealHitbox = true,
SecondFloor = true, ThirdFloor = true, Slope = true, Roof = true,
XenHubLandPlatform = true,
__HITBOX = true,
}
local _wallLat = { 0, 5, -5, 14, -14 }
local _wallRp = RaycastParams.new()
_wallRp.IgnoreWater = true
_wallRp.FilterType = Enum.RaycastFilterType.Exclude
local function wallFrontPos(destPos, facingDir)
if not destPos or not facingDir or facingDir.Magnitude < 0.1 then return destPos, "dest" end
local axis = facingDir.Unit
local perp = Vector3.new(-axis.Z, 0, axis.X)
_wallRp.FilterDescendantsInstances = { LP.Character }
local bestAlong, bestName = nil, "dest"
local function considerAlong(along, off, name, maxOff)
if off > (maxOff or 16) or along < -2 or along > 28 then return end
if bestAlong == nil or along < bestAlong then
bestAlong = along
bestName = name
end
end
local function considerHit(res)
if not res then return end
local n = res.Instance and res.Instance.Name or ""
if _PUSH_SKIP[n] then return end
if math.abs(res.Normal.Y) >= 0.5 then return end
local along = (res.Position - destPos):Dot(axis)
local off = (res.Position - destPos - axis * along).Magnitude
considerAlong(along, off, n, 14)
end
for _, lat in ipairs(_wallLat) do
local origin = destPos - axis * 12 + perp * lat + Vector3.new(0, 2, 0)
considerHit(workspace:Raycast(origin, axis * 40, _wallRp))
end
if bestAlong == nil then return destPos, "dest" end
local stick = destPos + axis * bestAlong
stick = Vector3.new(stick.X, destPos.Y, stick.Z)
return stick, bestName
end
local function _antiFall(hrp, destPos)
local char = hrp and hrp.Parent
local hum = char and char:FindFirstChildOfClass("Humanoid")
local plat
local stopped = false
local conn
plat = Instance.new("Part")
plat.Name = "XenHubLandPlatform"
plat.Size = Vector3.new(14, 1, 14)
plat.Position = Vector3.new(destPos.X, destPos.Y - 3.15, destPos.Z)
plat.Anchored = true
plat.CanCollide = true
plat.Transparency = 1
plat.Parent = workspace
if hum then
pcall(function()
hum.Sit = false
hum.PlatformStand = false
hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
hum:ChangeState(Enum.HumanoidStateType.Running)
end)
end
local tEnd = os.clock() + 1.1
local function stop(killPlatNow)
if stopped then return end
stopped = true
if conn then conn:Disconnect(); conn = nil end
if hum and hum.Parent then
pcall(function()
hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
end)
end
if killPlatNow then
if plat and plat.Parent then plat:Destroy() end
else
task.delay(5, function()
if plat and plat.Parent then plat:Destroy() end
end)
end
end
conn = RunService.Heartbeat:Connect(function()
if stopped then return end
if os.clock() > tEnd then
stop(false)
return
end
local h = (hrp and hrp.Parent) and hrp or nil
if h then
local v = h.AssemblyLinearVelocity
if v.Y < -2 then
h.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z)
end
h.AssemblyAngularVelocity = Vector3.zero
end
if hum and hum.Parent then
pcall(function()
hum.Sit = false
local st = hum:GetState()
if st == Enum.HumanoidStateType.FallingDown
or st == Enum.HumanoidStateType.Ragdoll
or st == Enum.HumanoidStateType.GettingUp then
hum:ChangeState(Enum.HumanoidStateType.Running)
end
end)
end
end)
return stop
end
local function vZero(hrp)
if not hrp then return end
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
pcall(function()
hrp.Velocity = Vector3.zero
end)
end
local function velMoveThrough(hrp, waypoints, speedOverride, precise)
if not hrp or not hrp.Parent or #waypoints == 0 then
return
end
local finishR = precise and 0.75 or 8
local landAt = waypoints[#waypoints]
_G.__Els_VelFlying = true
_G.__Els_FlyHrp = hrp
local _runSpeed = _G.D3GovClamp(speedOverride or ANGVELSSpeed.CARPET)
hrp.Anchored = false
local names = _G.Els_CarpetNames or { "Flying Bee", "Witch's Broom", "Waverider", "Flying Carpet", "Santa's Sleigh", "Cupid's Wings" }
local function carpetHeld()
local c = hrp.Parent
if not c then return false end
for i = 1, #names do
if c:FindFirstChild(names[i]) then return true end
end
return false
end
pcall(function()
if _G.Els_EquipCarpet then _G.Els_EquipCarpet() end
end)
local char = hrp.Parent
local hum = char and char:FindFirstChildOfClass("Humanoid")
pcall(function()
local a = char and char:FindFirstChild("Animate")
if a then a.Disabled = true end
end)
local function releaseFall()
if not (hum and hum.Parent) then return end
pcall(function()
hum:SetStateEnabled(Enum.HumanoidStateType.Landed, true)
hum:SetStateEnabled(Enum.HumanoidStateType.Running, true)
hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
end)
end
if hum then
pcall(function()
hum.PlatformStand = false
hum.Sit = false
hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
hum:SetStateEnabled(Enum.HumanoidStateType.Landed, false)
hum:ChangeState(Enum.HumanoidStateType.Jumping)
hum.Jump = true
end)
end
local pts = { hrp.Position }
for i = 1, #waypoints do
local p = waypoints[i]
if (p - pts[#pts]).Magnitude > 0.25 then
pts[#pts + 1] = p
end
end
local n = #pts
if n < 2 then
vZero(hrp)
releaseFall()
_G.__Els_VelFlying = false
_G.__Els_FlyHrp = nil
return
end
local wpIdx = 2
local done = false
local lastVel = Vector3.zero
local lastClock = 0
local function finish()
if done then return end
done = true
_G.__Els_FlyPre = nil
_G.__Els_FlyHb = nil
releaseFall()
if hrp and hrp.Parent then
pcall(function() hrp.CanCollide = true end)
local dest = landAt or pts[n]
if not precise and dest and (hrp.Position - dest).Magnitude <= 12 then
hrp.CFrame = CFrame.new(dest)
end
vZero(hrp)
end
end
pcall(function()
hrp.CanCollide = false
end)
local function setALV(dir, dtHint, remain)
if not (hrp and hrp.Parent) or dir.Magnitude < 0.1 then return end
local now = os.clock()
local step = tonumber(dtHint)
if not (step and step > 0) then
if lastClock > 0 then
step = now - lastClock
else
step = 0.016
end
end
lastClock = now
local spd = _runSpeed
if remain then
local cap2 = remain / math.max(step, 1 / 60)
if spd > cap2 then spd = cap2 end
end
lastVel = dir.Unit * spd
hrp.AssemblyLinearVelocity = lastVel
hrp.AssemblyAngularVelocity = Vector3.zero
end
local function stepLine(dtHint)
if wpIdx > n then
finish()
return
end
local dest = landAt or pts[n]
if dest then
local toDest = dest - hrp.Position
if toDest.Magnitude < finishR then
finish()
return
end
if wpIdx >= n and lastVel.Magnitude > 10 and lastVel.Unit:Dot(toDest) <= 0 then
finish()
return
end
end
local A = pts[wpIdx - 1] or hrp.Position
local B = pts[wpIdx]
if not B then
finish()
return
end
local AB = B - A
local len = AB.Magnitude
if len < 0.05 then
if wpIdx >= n then
finish()
return
end
wpIdx += 1
B = pts[wpIdx]
if not B then
finish()
return
end
AB = B - hrp.Position
len = AB.Magnitude
if len < 0.05 then return end
end
local dir = AB.Unit
local along = (hrp.Position - A):Dot(dir)
local toB = B - hrp.Position
if wpIdx >= n then
if toB.Magnitude < finishR or dir:Dot(toB) <= 0 then
finish()
return
end
dir = toB.Magnitude > 0.1 and toB.Unit or dir
elseif along >= len or dir:Dot(toB) <= 0 then
wpIdx += 1
if wpIdx > n then
finish()
return
end
local nxt = pts[wpIdx]
if not nxt then
finish()
return
end
local toN = nxt - hrp.Position
if toN.Magnitude > 0.05 then
dir = toN.Unit
end
end
local rem = nil
if precise and wpIdx >= n then
rem = ((landAt or pts[n]) - hrp.Position).Magnitude
end
setALV(dir, dtHint, rem)
end
_G.__Els_FlyPre = function(dt)
if done or not hrp or not hrp.Parent then
_G.__Els_FlyPre = nil
return
end
local ok = pcall(stepLine, dt)
if not ok then
finish()
end
end
_G.__Els_FlyHb = function()
if done or not hrp or not hrp.Parent then
_G.__Els_FlyHb = nil
return
end
if not carpetHeld() then
pcall(function()
if _G.Els_EquipCarpet then _G.Els_EquipCarpet() end
end)
end
end
local total = 0
for i = 2, n do
total = total + (pts[i] - pts[i - 1]).Magnitude
end
local timeout = total / math.max(_runSpeed, 1) + (precise and 3 or 2)
local tVel = os.clock()
while not done and (os.clock() - tVel) < timeout do
RunService.Heartbeat:Wait()
end
finish()
if hrp and hrp.Parent then
pcall(function() hrp.CanCollide = true end)
local dest = landAt or pts[n]
if not precise and dest and (hrp.Position - dest).Magnitude <= 12 then
hrp.CFrame = CFrame.new(dest)
end
vZero(hrp)
end
_G.__Els_VelFlying = false
_G.__Els_FlyHrp = nil
_G.__Els_FlyPre = nil
_G.__Els_FlyHb = nil
end
local _MID_BOXES = {
{ minX = -450.30, maxX = -435.20, minY = -11.40, maxY = 2.70, minZ = 29.05, maxZ = 51.30 },
{ minX = -445.66, maxX = -434.56, minY = -10.12, maxY = 3.80, minZ = 54.67, maxZ = 67.69 },
{ minX = -385.76, maxX = -367.76, minY = -10.00, maxY = 5.84, minZ = 56.26, maxZ = 81.26 },
{ minX = -443.55, maxX = -434.52, minY = -11.40, maxY = 6.42, minZ = 70.83, maxZ = 87.11 },
{ minX = -440.83, maxX = -438.98, minY = -9.50, maxY = -1.98, minZ = 36.37, maxZ = 43.65 },
{ minX = -386.35, maxX = -371.25, minY = -11.40, maxY = 2.70, minZ = 29.10, maxZ = 51.35 },
}
local function _segmentHitsShop(a, b)
local function inside(p)
for i = 1, #_MID_BOXES do
local box = _MID_BOXES[i]
if p.X >= box.minX - _SHOP_PAD and p.X <= box.maxX + _SHOP_PAD
and p.Y >= box.minY and p.Y <= box.maxY
and p.Z >= box.minZ - _SHOP_PAD and p.Z <= box.maxZ + _SHOP_PAD then
return true
end
end
return false
end
local mag = (b - a).Magnitude
if mag < 0.05 then return inside(a) end
local n = math.max(6, math.floor(mag / 3))
for i = 0, n do
if inside(a + (b - a) * (i / n)) then return true end
end
return false
end
local function _clearWide(a, b, ignA, ignB)
if _segmentHitsShop(a, b) then return false end
for k = 1, 8 do
if k ~= ignA and k ~= ignB and _segHitsPlotPad(a, b, k) then return false end
end
return true
end
local function _len(pts)
local s, prev = 0, pts[1]
for k = 2, #pts do s = s + (pts[k] - prev).Magnitude; prev = pts[k] end
return s
end
local function _nearestBase(p)
for i = 1, 8 do
local box = _PLOT_BOXES[i]
if p.X >= box.minX and p.X <= box.maxX and p.Z >= box.minZ and p.Z <= box.maxZ then
return i
end
end
local bi, bd = nil, math.huge
for i = 1, 8 do
local b = BASES_LOW[i]
local d = (p.X - b.X) ^ 2 + (p.Z - b.Z) ^ 2
if d < bd then bd = d; bi = i end
end
if bd > 90 * 90 then return nil end
return bi
end
local function _ptHitsBase(px, pz, k, ignB)
if k == ignB then return false end
local box = _PLOT_BOXES[k]
return px >= (box.minX - _PLOT_PAD) and px <= (box.maxX + _PLOT_PAD)
and pz >= (box.minZ - _PLOT_PAD) and pz <= (box.maxZ + _PLOT_PAD)
end
local function _segmentHitsOtherBase(a, b, ignA, ignB)
for k = 1, 8 do
if k ~= ignA and k ~= ignB and _segHitsPlotPad(a, b, k) then return true end
end
return false
end
local function _canSeeSide(p, dest, iTo)
if not iTo then iTo = getClosestBaseIdx(dest) end
if (dest - p).Magnitude < 6 then return true end
if iTo and _ptHitsBase(p.X, p.Z, iTo, nil) then return false end
if _segmentHitsOtherBase(p, dest, nil, iTo) then return false end
if (dest - p).Magnitude >= 6 and _segmentHitsShop(p, dest) then return false end
return true
end
local _GCELL = 4
local _GX0, _GZ0 = -540, -150
local _GNX = 67
local _GNZ = 105
local _GSHOP = table.create(_GNX * _GNZ, false)
local _GPLOT = {}
for k = 1, 8 do
_GPLOT[k] = table.create(_GNX * _GNZ, false)
end
do
local shopPad = _SHOP_PAD
for iz = 0, _GNZ - 1 do
local z0 = _GZ0 + iz * _GCELL
local z1 = z0 + _GCELL
for ix = 0, _GNX - 1 do
local x0 = _GX0 + ix * _GCELL
local x1 = x0 + _GCELL
local idx = iz * _GNX + ix + 1
for s = 1, #_MID_BOXES do
local b = _MID_BOXES[s]
if x1 > (b.minX - shopPad) and x0 < (b.maxX + shopPad)
and z1 > (b.minZ - shopPad) and z0 < (b.maxZ + shopPad) then
_GSHOP[idx] = true
break
end
end
for k = 1, 8 do
local b = _PLOT_BOXES[k]
local p = _PLOT_PAD
if x1 > (b.minX - p) and x0 < (b.maxX + p)
and z1 > (b.minZ - p) and z0 < (b.maxZ + p) then
_GPLOT[k][idx] = true
end
end
end
end
end
local function _gWalk(ix, iz, ignA, ignB)
if ix < 0 or iz < 0 or ix >= _GNX or iz >= _GNZ then return false end
local idx = iz * _GNX + ix + 1
if _GSHOP[idx] then return false end
for k = 1, 8 do
if k ~= ignA and k ~= ignB and _GPLOT[k][idx] then return false end
end
return true
end
local function _gNear(ix, iz, ignA, ignB)
if _gWalk(ix, iz, ignA, ignB) then return ix, iz end
for r = 1, 12 do
for dz = -r, r do
for dx = -r, r do
if math.abs(dx) == r or math.abs(dz) == r then
local x, z = ix + dx, iz + dz
if _gWalk(x, z, ignA, ignB) then return x, z end
end
end
end
end
return nil
end
local function _routeLen(pts)
if not pts or #pts < 2 then return math.huge end
return _len(pts)
end
local function _pullPath(pts, y, iFrom, iTo)
if not pts or #pts < 3 then return pts end
local out = { pts[1] }
local i = 1
while i < #pts do
local far = i + 1
for j = i + 2, #pts do
local a = Vector3.new(pts[i].X, y, pts[i].Z)
local b = Vector3.new(pts[j].X, y, pts[j].Z)
if _clearWide(a, b, iFrom, iTo) then
far = j
end
end
out[#out + 1] = pts[far]
i = far
end
if #out >= 3 then
local simp = { out[1] }
for k = 2, #out - 1 do
local a, b, c = out[k - 1], out[k], out[k + 1]
local v1, v2 = b - a, c - b
if not (v1.Magnitude > 0.5 and v2.Magnitude > 0.5
and v1.Unit:Dot(v2.Unit) >= 0.995) then
if (b - simp[#simp]).Magnitude > 0.5 then
simp[#simp + 1] = b
end
end
end
local last = out[#out]
if (last - simp[#simp]).Magnitude > 0.5 then
simp[#simp + 1] = last
end
out = simp
end
return out
end
local function _astarXZ(fromPos, toPos, y, ignA, ignB)
local sx = math.floor((fromPos.X - _GX0) / _GCELL)
local sz = math.floor((fromPos.Z - _GZ0) / _GCELL)
local gx = math.floor((toPos.X - _GX0) / _GCELL)
local gz = math.floor((toPos.Z - _GZ0) / _GCELL)
sx, sz = _gNear(sx, sz, ignA, ignB)
gx, gz = _gNear(gx, gz, ignA, ignB)
if not sx or not gx then return nil end
local start = sz * _GNX + sx + 1
local goal = gz * _GNX + gx + 1
local function h(ix, iz)
local dx, dz = math.abs(ix - gx), math.abs(iz - gz)
local m = dx < dz and dx or dz
return (dx + dz - m) + m * 1.41421356
end
local gScore = {}
local came = {}
local closed = {}
local hf, hi = {}, {}
local function push(f, idx)
local i = #hf + 1
hf[i], hi[i] = f, idx
while i > 1 do
local p = math.floor(i * 0.5)
if hf[p] <= hf[i] then break end
hf[p], hf[i] = hf[i], hf[p]
hi[p], hi[i] = hi[i], hi[p]
i = p
end
end
local function pop()
local n = #hf
if n == 0 then return nil end
local idx = hi[1]
hf[1], hi[1] = hf[n], hi[n]
hf[n], hi[n] = nil, nil
local i = 1
n = n - 1
while true do
local l, r, s = i * 2, i * 2 + 1, i
if l <= n and hf[l] < hf[s] then s = l end
if r <= n and hf[r] < hf[s] then s = r end
if s == i then break end
hf[i], hf[s] = hf[s], hf[i]
hi[i], hi[s] = hi[s], hi[i]
i = s
end
return idx
end
gScore[start] = 0
push(h(sx, sz), start)
local found = false
local nVisit = 0
while #hf > 0 do
local cur = pop()
if closed[cur] then continue end
closed[cur] = true
if cur == goal then found = true; break end
nVisit += 1
if nVisit > 8000 then break end
local c0 = cur - 1
local cx, cz = c0 % _GNX, math.floor(c0 / _GNX)
for dz = -1, 1 do
for dx = -1, 1 do
if dx == 0 and dz == 0 then continue end
local nx, nz = cx + dx, cz + dz
if not _gWalk(nx, nz, ignA, ignB) then continue end
if dx ~= 0 and dz ~= 0 then
if not _gWalk(cx + dx, cz, ignA, ignB) then continue end
if not _gWalk(cx, cz + dz, ignA, ignB) then continue end
end
local nidx = nz * _GNX + nx + 1
if closed[nidx] then continue end
local step = (dx ~= 0 and dz ~= 0) and 1.41421356 or 1
local ng = (gScore[cur] or 1e9) + step
if ng < (gScore[nidx] or 1e9) then
gScore[nidx] = ng
came[nidx] = cur
push(ng + h(nx, nz), nidx)
end
end
end
end
if not found then return nil end
local chain = {}
local c = goal
while c do
chain[#chain + 1] = c
c = came[c]
end
local pts = {}
for i = #chain, 1, -1 do
local id = chain[i] - 1
local ix, iz = id % _GNX, math.floor(id / _GNX)
pts[#pts + 1] = Vector3.new(
_GX0 + (ix + 0.5) * _GCELL,
y,
_GZ0 + (iz + 0.5) * _GCELL)
end
if #pts == 0 then return nil end
pts[1] = Vector3.new(fromPos.X, y, fromPos.Z)
pts[#pts] = Vector3.new(toPos.X, y, toPos.Z)
return _pullPath(pts, y, ignA, ignB)
end
local function _visShort(fromPos, toPos, y, ignA, ignB)
local a0 = Vector3.new(fromPos.X, y, fromPos.Z)
local b0 = Vector3.new(toPos.X, y, toPos.Z)
if (a0 - b0).Magnitude < 0.5 then
return { a0, b0 }
end
if _clearWide(a0, b0, ignA, ignB) then
return { a0, b0 }
end
local boxes = {}
local pad = _PLOT_PAD
for k = 1, 8 do
if k ~= ignA and k ~= ignB then
local b = _PLOT_BOXES[k]
boxes[#boxes + 1] = {
minX = b.minX - pad, maxX = b.maxX + pad,
minZ = b.minZ - pad, maxZ = b.maxZ + pad,
}
end
end
local sp = _SHOP_PAD
for s = 1, #_MID_BOXES do
local b = _MID_BOXES[s]
boxes[#boxes + 1] = {
minX = b.minX - sp, maxX = b.maxX + sp,
minZ = b.minZ - sp, maxZ = b.maxZ + sp,
}
end
local function inBox(x, z)
for i = 1, #boxes do
local b = boxes[i]
if x >= b.minX and x <= b.maxX and z >= b.minZ and z <= b.maxZ then
return true
end
end
return false
end
local nx = { fromPos.X, toPos.X }
local nz = { fromPos.Z, toPos.Z }
local eps = 0.45
for i = 1, #boxes do
local b = boxes[i]
local cx = { b.minX - eps, b.maxX + eps, b.maxX + eps, b.minX - eps }
local cz = { b.minZ - eps, b.minZ - eps, b.maxZ + eps, b.maxZ + eps }
for c = 1, 4 do
if not inBox(cx[c], cz[c]) then
nx[#nx + 1] = cx[c]
nz[#nz + 1] = cz[c]
end
end
end
local n = #nx
if n < 2 then return nil end
local inf = 1e18
local g = table.create(n, inf)
local prv = table.create(n, 0)
local used = table.create(n, false)
g[1] = 0
for _ = 1, n do
local u, best = 0, inf
for i = 1, n do
if not used[i] and g[i] < best then
best = g[i]
u = i
end
end
if u == 0 then break end
used[u] = true
if u == 2 then break end
local pa = Vector3.new(nx[u], y, nz[u])
for v = 1, n do
if used[v] or v == u then continue end
local dx, dz = nx[v] - nx[u], nz[v] - nz[u]
local dist = math.sqrt(dx * dx + dz * dz)
if dist < 0.05 or g[u] + dist >= g[v] then continue end
local pb = Vector3.new(nx[v], y, nz[v])
if _clearWide(pa, pb, ignA, ignB) then
g[v] = g[u] + dist
prv[v] = u
end
end
end
if g[2] >= inf * 0.5 or prv[2] == 0 then return nil end
local chain = { 2 }
local c = 2
local guard = 0
while c ~= 1 do
c = prv[c]
if c == 0 then return nil end
chain[#chain + 1] = c
guard += 1
if guard > n then return nil end
end
local pts = {}
for i = #chain, 1, -1 do
local id = chain[i]
pts[#pts + 1] = Vector3.new(nx[id], y, nz[id])
end
pts[1] = a0
pts[#pts] = b0
return _pullPath(pts, y, ignA, ignB)
end
local function computeRoute(fromPos, toPos, facingDir)
local y = fromPos.Y
local iFrom, iTo = _nearestBase(fromPos), _nearestBase(toPos)
if not iTo then iTo = getClosestBaseIdx(toPos) end
local route
local hitsShop = _segmentHitsShop(fromPos, toPos)
if _canSeeSide(fromPos, toPos, iTo) and not hitsShop then
route = { toPos }
_routeVia = "ligne"
else
local best, bestL = nil, math.huge
local function take(pts, via)
if not pts or #pts < 1 then return end
local copy = {}
for i = 1, #pts do
copy[i] = pts[i]
end
if (copy[#copy] - toPos).Magnitude > 0.5 then
copy[#copy + 1] = toPos
end
local L = _routeLen(copy)
if L < bestL then
best, bestL = copy, L
_routeVia = via
end
end
take(_visShort(fromPos, toPos, y, iFrom, iTo), "short")
if not best then
take(_astarXZ(fromPos, toPos, y, iFrom, iTo), "astar")
end
if best then
route = best
else
route = { toPos }
_routeVia = "short"
end
end
return route
end
local function _jumpPath(fromPos, toPos, facingDir)
if Config and Config.TpSettings and Config.TpSettings.JumpTP == false then return nil end
local ok, route = pcall(computeRoute, fromPos, toPos, facingDir)
if not ok or type(route) ~= "table" or #route == 0 then route = { toPos } end
local function inBox(p, list, pad)
for k = 1, #list do
local b = list[k]
if p.X >= b.minX - pad and p.X <= b.maxX + pad and p.Z >= b.minZ - pad and p.Z <= b.maxZ + pad then return true end
end
return false
end
local samples, segOf = {}, {}
local prev = Vector3.new(fromPos.X, 0, fromPos.Z)
samples[1], segOf[1] = prev, 1
for i, wp in ipairs(route) do
local cur = Vector3.new(wp.X, 0, wp.Z)
local n = math.max(1, math.ceil((cur - prev).Magnitude / 2))
for s = 1, n do
samples[#samples + 1] = prev:Lerp(cur, s / n)
segOf[#samples] = i
end
prev = cur
end
local ie = 1
while ie <= #samples and inBox(samples[ie], _PLOT_BOXES, _PLOT_PAD) do ie += 1 end
local ia = #samples
while ia >= 1 and inBox(samples[ia], _PLOT_BOXES, _PLOT_PAD) do ia -= 1 end
if ie >= ia then return nil end
local E, N = samples[ie], samples[ia]
local D = (N - E).Magnitude
if D < 20 then return nil end
local need = 0
local fine = math.ceil(D / 2)
for s = 1, fine - 1 do
local t = s / fine
local xz = E:Lerp(N, t)
local clear = (inBox(xz, _PLOT_BOXES, _PLOT_PAD) and 50) or (inBox(xz, _MID_BOXES, _SHOP_PAD) and 12) or nil
if clear then
local h = (clear - (fromPos.Y + (toPos.Y - fromPos.Y) * t)) / (4 * t * (1 - t))
if h > need then need = h end
end
end
local H = math.max(need, math.min(D * 0.15, 25), 6)
if H > 100 then return nil end
local out = {}
for i = 1, segOf[ie] - 1 do
out[#out + 1] = Vector3.new(route[i].X, fromPos.Y, route[i].Z)
end
local steps = math.max(8, math.ceil(D / 10))
for s = 1, steps do
local t = s / steps
local xz = E:Lerp(N, t)
out[#out + 1] = Vector3.new(xz.X, fromPos.Y + (toPos.Y - fromPos.Y) * t + 4 * H * t * (1 - t), xz.Z)
end
for i = segOf[ia], #route do
out[#out + 1] = (i == #route) and toPos or Vector3.new(route[i].X, toPos.Y, route[i].Z)
end
if (out[#out] - toPos).Magnitude > 0.5 then out[#out + 1] = toPos end
return out
end
local function _pickJump(fromPos, toPos, facingDir, normal)
local ts = Config and Config.TpSettings
local farD = tonumber(ts and ts.JumpFarDist) or 170
local d = Vector3.new(toPos.X - fromPos.X, 0, toPos.Z - fromPos.Z).Magnitude
local jump = (d >= farD) and _jumpPath(fromPos, toPos, facingDir) or nil
print(string.format("[TP] %d studs : %s", math.floor(d + 0.5), jump and "saut" or "normal"))
return jump or normal
end
local function doClone()
local char = LP.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not char or not hum then return false end
pcall(instantClone)
return true
end
local _belsLandConn, _belsLandPlat
local function _belsLand(hrp, to, minY, platOff)
if not (hrp and to) then return end
if _belsLandConn then pcall(function() _belsLandConn:Disconnect() end); _belsLandConn = nil end
if _belsLandPlat and _belsLandPlat.Parent then pcall(function() _belsLandPlat:Destroy() end) end
local plat = Instance.new("Part")
plat.Name = "XenHubLandPlatform"
plat:SetAttribute("ElsVisual", true)
plat.Size = Vector3.new(14, 1, 14)
plat.Position = Vector3.new(to.X, to.Y - (platOff or 3.15), to.Z)
plat.Anchored = true
plat.CanCollide = true
plat.CanTouch = false
plat.CanQuery = false
plat.CastShadow = false
plat.Transparency = 1
plat.Parent = workspace
_belsLandPlat = plat
local tEnd = os.clock() + 2.2
local char = hrp.Parent
local conn
conn = RunService.Heartbeat:Connect(function()
local gone = not hrp.Parent or LP.Character ~= char
if LP:GetAttribute("Stealing") == true or gone then
if conn then conn:Disconnect() end
if _belsLandConn == conn then _belsLandConn = nil end
conn = nil
if plat and plat.Parent then plat:Destroy() end
return
end
if os.clock() > tEnd then return end
local rh = hrp
local v = rh.AssemblyLinearVelocity
if v.Y < -2 then
rh.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z)
end
if rh.Position.Y < minY then
rh.CFrame = CFrame.new(rh.Position.X, to.Y, rh.Position.Z)
rh.AssemblyLinearVelocity = Vector3.zero
rh.AssemblyAngularVelocity = Vector3.zero
end
end)
_belsLandConn = conn
end
local function _floorLandMinY(h, to)
if h > 23.15 then return 18 end
return to.Y - 3
end
local function _miniTPSpeed()
local ts = Config and Config.TpSettings
return tonumber(ts and ts.MiniTPSpeed) or 100
end
local function _hopTo(hrp, dest, shouldStop, speed)
local ts = Config and Config.TpSettings
local maxTime = tonumber(ts and ts.HopTime) or 0.25
local height = tonumber(ts and ts.HopHeight) or 6
local from = hrp.Position
local dist = (dest - from).Magnitude
if dist < 0.5 then return true end
local dur
if speed then
dur = math.max(dist / math.max(speed, 1), 0.05)
else
if maxTime <= 0 then return true end
dur = math.clamp(dist / 800, 0.1, math.max(maxTime, 0.1))
end
local ctrl
if speed and math.abs(dest.Y - from.Y) > 3 then
ctrl = Vector3.new((from.X + dest.X) / 2, math.max(from.Y, dest.Y), (from.Z + dest.Z) / 2)
else
local peak = math.max(from.Y, dest.Y) + height
ctrl = Vector3.new((from.X + dest.X) / 2, 2 * peak - (from.Y + dest.Y) / 2, (from.Z + dest.Z) / 2)
end
local rot = hrp.CFrame - hrp.CFrame.Position
pcall(function() hrp.Anchored = true end)
local t0 = os.clock()
while true do
RunService.Heartbeat:Wait()
if not hrp.Parent or (shouldStop and shouldStop()) then return false end
local a = math.min((os.clock() - t0) / dur, 1)
hrp.CFrame = CFrame.new(from:Lerp(ctrl, a):Lerp(ctrl:Lerp(dest, a), a)) * rot
if a >= 1 then return true end
end
end
local function goToBrainrot(petPos, fast, hopSpeed)
if not petPos then return end
local char, hrp, hum
local _t0 = os.clock()
repeat
char = LP.Character
hrp = char and char:FindFirstChild("HumanoidRootPart")
hum = char and char:FindFirstChildOfClass("Humanoid")
if hrp and hum then break end
RunService.Heartbeat:Wait()
until os.clock() - _t0 > 3
if not hrp or not hum then return end
hrp.Anchored = false
local _equipped, _already, _first = false, false, true
do
local _e0 = os.clock()
repeat
char = LP.Character
for _, _cn in ipairs(_G.Els_CarpetNames or {}) do
if char and char:FindFirstChild(_cn) then _equipped = true; break end
end
if _equipped then _already = _first; break end
_first = false
_G.Els_EquipCarpet()
RunService.Heartbeat:Wait()
until _equipped or os.clock() - _e0 > 1.5
if _equipped and not (fast and _already) then
task.wait(0.2)
end
end
char = LP.Character
hrp = char and char:FindFirstChild("HumanoidRootPart")
hum = char and char:FindFirstChildOfClass("Humanoid")
if not hrp then return end
hrp.Anchored = false
do
local _t0b = os.clock()
repeat
local p = hrp.Position
local inRad = false
for i = 1, 8 do
local box = _PLOT_BOXES[i]
if p.X >= box.minX and p.X <= box.maxX and p.Z >= box.minZ and p.Z <= box.maxZ then
inRad = true
break
end
end
if inRad then break end
RunService.Heartbeat:Wait()
until os.clock() - _t0b > 1.5
end
local h = petPos.Y
local targetY = hrp.Position.Y
if h > 23.15 then targetY = 21
elseif h >= 11 and h <= 23.15 then targetY = h - 4
elseif h >= -6.9 and h <= 8.9 then targetY = -4 end
local _to = Vector3.new(petPos.X, targetY, petPos.Z)
_hopTo(hrp, _to, function() return LP.Character ~= char end, hopSpeed)
pcall(function() hrp.Anchored = false end)
if LP.Character ~= char or not hrp.Parent then return end
if _G.Els_UnderBrainrotPlatformStop then pcall(_G.Els_UnderBrainrotPlatformStop) end
if h < 11 then
local plat=Instance.new("Part")
plat.Name="XenHubLandPlatform"
plat:SetAttribute("ElsVisual",true)
plat.Size=Vector3.new(10,1,10)
local foot=(hum and hum.HipHeight or 2)+hrp.Size.Y*0.5
if hum and hum.RigType==Enum.HumanoidRigType.R6 then foot+=2 end
plat.Position=Vector3.new(_to.X,_to.Y-foot-0.5,_to.Z)
plat.Anchored=true;plat.CanCollide=true;plat.CanTouch=false;plat.CanQuery=false
plat.Transparency=1;plat.CastShadow=false;plat.Parent=workspace
local active=true
local function stop()
if not active then return end
active=false;plat:Destroy()
if _G.Els_UnderBrainrotPlatformStop==stop then _G.Els_UnderBrainrotPlatformStop=nil end
end
_G.Els_UnderBrainrotPlatformStop=stop
task.spawn(function()
while active do
task.wait(0.25)
if not active then break end
if not plat.Parent or LP.Character~=char or not hrp.Parent or not hum or hum.Health<=0 then stop();break end
local delta=hrp.Position-_to
if delta.X*delta.X+delta.Z*delta.Z>36 or math.abs(delta.Y)>8 then stop();break end
end
end)
end
if hrp and hrp.Parent then
hrp.CFrame = CFrame.new(_to)
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end
if h >= 11 then
_belsLand(hrp, _to, _floorLandMinY(h, _to), (h <= 23.15) and 6 or 3.15)
end
end
local _stealTarget
local manualTarget
local selectionVersion=0
local isTeleporting,_tpStartedAt=false,0
local _nearestOn,_nearestCache,_nearestAt=false,nil,nil
local function nearestPaint()end
local function _petUid(p)return p and (tostring(p.plot).."_"..tostring(p.slot))end
local function readTargetSlot(plot,slot,index)
local ch=getPlotChannel(tostring(plot))
if not ch or isMyPlot(ch)then return nil end
local list=channelGet(ch,"AnimalList")
if type(list)~="table"then return nil end
local a=list[slot] or list[tonumber(slot)] or list[tostring(slot)]
if type(a)~="table" or type(a.Index)~="string" or (index and a.Index~=index)
or not _prioRank[a.Index:lower()] or _ANGVELSIsFusing(a)then return nil end
return {name=a.Index,index=a.Index,mutation=_adMut(a),plot=tostring(plot),slot=tostring(slot)}
end
local function _pickByMode(pets)return pets and pets[1]end
local function armSteal(pet)
if not pet then return end
if _petUid(pet)~=_petUid(_stealTarget) or (_stealTarget and pet.index~=_stealTarget.index)then selectionVersion+=1 end
_stealTarget=pet;_G.Els_LastPet=pet
_G.EliteStealTargetUID=_petUid(pet)
if _G.EliteArmSteal then _G.EliteArmSteal(pet)end
end
local function disarmSteal()
_stealTarget=nil;_G.Els_LastPet=nil;_G.EliteStealTargetUID=nil
selectionVersion+=1
if _G.EliteDisarmSteal then _G.EliteDisarmSteal()end
end
local function preferredPet(refresh)
if manualTarget then
if readTargetSlot(manualTarget.plot,manualTarget.slot,manualTarget.index)then return manualTarget end
manualTarget=nil;selectionVersion+=1
end
local held=_stealTarget
if held and readTargetSlot(held.plot,held.slot,held.index)then
if not refresh or isTeleporting or _G.__Els_TPStarted or _G.__Els_VelFlying then return held end
end
if _G.__Els_VelFlying or _G.isCloning or LP:GetAttribute("Stealing")==true then return nil end
local best,bestRank,bestMutation,bestGen=nil,math.huge,math.huge,-1
local reg=_G.XenSyncAll and _G.XenSyncAll()
for name,ch in pairs(type(reg)=="table" and reg or {})do
if not (_G.Els_IsPlotChanKey and _G.Els_IsPlotChanKey(name)) or not ch or isMyPlot(ch)then continue end
local p=_bestPrioOnBase(name,channelGet(ch,"AnimalList"))
if p then
local rank=_prioRank[string.lower(p.index)] or 9999
local mutation=_mutRank(p.mutation)
local gen=tonumber(p.gen) or 0
if rank<bestRank or (rank==bestRank and mutation<bestMutation)
or (rank==bestRank and mutation==bestMutation and gen>bestGen)then
best,bestRank,bestMutation,bestGen=p,rank,mutation,gen
end
end
end
if held and best and _petUid(held)==_petUid(best) and held.index==best.index then return held end
if _petUid(best)~=_petUid(held)then selectionVersion+=1 end
_stealTarget=best
return best
end
local function scanAllPetsCached(_,refresh)
local p=preferredPet(refresh)
if not p then return {}end
pcall(_ensurePetPos,p)
p._pri=_prioRank[(p.index or p.name):lower()];p.mps=p.gen or 0
return {p}
end
local function selectedPetMatches(p,refresh)
if not p or _G.EliteClickMoving then return false end
local wanted=preferredPet(refresh)
return wanted and _petUid(wanted)==_petUid(p) and wanted.index==(p.index or p.name)
and readTargetSlot(p.plot,p.slot,p.index or p.name)~=nil
end
local function selectedSlotMatches(plot,slot)
local p=preferredPet()
return p and p.plot==tostring(plot) and p.slot==tostring(slot) and selectedPetMatches(p)
end
local function EN(n)return "Els_"..n end
local function eliteSay(s)warn(s)end
local function _pingMs()
local ok,v=pcall(LP.GetNetworkPing,LP)
return ok and type(v)=="number" and v*1000 or 100
end
_G.EliteStealMode="priority";_G.ElitePriorityOnly=false;_G.EliteNearGrab=false
_G.EliteIdleHud=false;_G.EliteClickMoving=false;_G.EliteStealQuick=false
_G.ElitePrioOk=function(p)return type(p)=="table" end
local function preFlyStrip(plotName)
if plotName then
pcall(_G.Els_LockPrioPlot, plotName)
end
end
local function _elsTPImpl(pre)
if isTeleporting and (os.clock() - _tpStartedAt) < 30 then return end
isTeleporting = true
_G.__Els_TPStarted = true
_tpStartedAt = os.clock()
local T0 = os.clock()
local ts = Config and Config.TpSettings
local skipSettle = not (ts and ts.ElsSkipSettle == false)
local maxTries = math.max(1, tonumber(ts and ts.ElsMaxTries) or 3)
local try = (type(pre) == "table" and tonumber(pre._elsTry)) or 1
local steps, label = {}, "?"
local function mark(k) steps[#steps + 1] = string.format("%s %.2fs", k, os.clock() - T0) end
local function report(status)
print("[ELS] " .. tostring(label) .. " | try " .. try .. " | " .. table.concat(steps, " | ") .. " | " .. status)
end
local function lagPad()
local ok, v = pcall(LP.GetNetworkPing, LP)
local p = (ok and type(v) == "number") and v or 0.1
return math.clamp((p - 0.12) * 0.5, 0, 0.15)
end
local char = LP.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not hrp or not hum then
isTeleporting = false
_G.__Els_TPStarted = nil
return
end
local function alive()
return LP.Character == char and hrp.Parent ~= nil and hum.Health > 0
end
pcall(_G.Els_EquipCarpet)
local allPets
if type(pre) == "table" and (pre.plot or pre.name or pre.index) then
allPets = { pre }
elseif type(pre) == "table" and #pre > 0 then
allPets = pre
elseif manualTarget and readTargetSlot(manualTarget.plot, manualTarget.slot, manualTarget.index) then
allPets = { manualTarget }
else
allPets = scanAllPets()
local _t0 = os.clock()
while #allPets == 0 and (os.clock() - _t0) < 2 do
task.wait(0.05)
allPets = scanAllPets()
end
end
if #allPets == 0 then
isTeleporting = false
report("no target")
return
end
local pet
for _, cand in ipairs(allPets) do
local taken = false
if _G.EliteDropTaken then
local ok, v = pcall(_G.EliteDropTaken, cand)
taken = ok and v == true
end
if not taken then pet = cand break end
end
pet = pet or allPets[1]
label = pet.name or pet.index or "?"
armSteal(pet)
pcall(_ensurePetPos, pet)
local petPos = pet.position or pet.plotHint
if not petPos then
local _t0 = os.clock()
repeat
RunService.Heartbeat:Wait()
pcall(_ensurePetPos, pet)
petPos = pet.position or pet.plotHint
until petPos or (os.clock() - _t0) > 2
end
if not petPos then
isTeleporting = false
_G.__Els_TPStarted = nil
report("position introuvable")
return
end
mark("target")
local baseIdx = getClosestBaseIdx(petPos)
local function insideBase(p)
local box = _PLOT_BOXES[baseIdx]
return box ~= nil and p.X >= box.minX + 3 and p.X <= box.maxX - 3 and p.Z >= box.minZ + 3 and p.Z <= box.maxZ - 3
end
local function targetHere()
if _G.EliteDropTaken then
local ok, v = pcall(_G.EliteDropTaken, pet)
if ok and v == true then return false end
end
local ok, r = pcall(readTargetSlot, pet.plot, pet.slot, pet.index or pet.name)
return not ok or r ~= nil
end
local function retry()
if try < maxTries then
return function() doVelocityTP({ pet, _elsTry = try + 1 }) end
end
end
local function stealing()
local v = LP:GetAttribute("Stealing")
if v == nil or v == false then
local c = LP.Character
v = c and c:GetAttribute("Stealing")
end
return v ~= nil and v ~= false
end
local function watch()
local tEnd = os.clock() + (tonumber(ts and ts.ElsWatchTime) or 4)
local far, hops = nil, 0
while os.clock() < tEnd do
task.wait(0.1)
if not alive() or _G.BelsResetting then return end
if stealing() then
mark("grab")
report("STEAL OK")
return
end
if isTeleporting or _G.__Els_VelFlying or _petUid(_stealTarget) ~= _petUid(pet) then return end
local busy = _G.EliteIsGrabBusy and _G.EliteIsGrabBusy() == true
if busy then tEnd = math.max(tEnd, os.clock() + 1) end
local p = hrp.Position
local dx, dz = p.X - petPos.X, p.Z - petPos.Z
if busy or dx * dx + dz * dz <= 144 then
far = nil
else
far = far or os.clock()
if os.clock() - far > 0.35 then
if not targetHere() then
report("target lost")
return
end
if insideBase(p) and hops < 2 then
hops += 1
far = nil
goToBrainrot(petPos, true)
mark("replace")
tEnd = math.max(tEnd, os.clock() + 2.5)
elseif try < maxTries then
mark("pushback")
report("retry")
doVelocityTP({ pet, _elsTry = try + 1 })
return
else
report("echec")
return
end
end
end
end
if not stealing() and alive() then report("no grab") end
end
local _tpSpd = _G.D3GovClamp(ts and ts.GrabbleTPSpeed)
local function fly(dest, face)
if not hrp.Parent then return end
local route = computeRoute(hrp.Position, dest, face)
if not route or #route == 0 then route = { dest } end
route = _pickJump(hrp.Position, dest, face, route)
_G.__Els_VelFlying = true
velMoveThrough(hrp, route, _tpSpd)
end
local function flyChecked(dest, face)
fly(dest, face)
if hrp.Parent and (hrp.Position - dest).Magnitude > 15 then
mark("steal")
fly(dest, face)
mark("revol")
else
mark("steal")
end
end
if petPos.Y <= 8.9 and isPlotUnlocked(pet.plot) then
local _to = Vector3.new(petPos.X, FRONT_Y_LOW, petPos.Z)
local _, _faceDir = buildFrontCandidate(baseIdx, false, hrp.Position.Z)
preFlyStrip(pet.plot)
if _G.Els_SyncGrab then
local eta = (hrp.Position - _to).Magnitude / math.max(tonumber(_tpSpd) or 100, 1)
pcall(_G.Els_SyncGrab, pet, os.clock() + eta)
end
flyChecked(_to, _faceDir)
if hrp.Parent then vZero(hrp) end
isTeleporting = false
report("en place")
return watch
end
local _petPosForDest = petPos
if petPos.Y >= 11 and petPos.Y <= 23.15 then
_petPosForDest = Vector3.new(petPos.X, FRONT_Y_LOW - 1, petPos.Z)
end
local flyDest, facingDir = resolveCloneDest(hrp.Position, _petPosForDest, pet.name)
if facingDir and facingDir.Magnitude > 0.1 then
flyDest = wallFrontPos(flyDest, facingDir)
end
preFlyStrip(pet.plot)
flyChecked(flyDest, facingDir)
if not alive() then report("mort") return end
local look = Vector3.new(0, 0, -1)
if facingDir and facingDir.Magnitude > 0.1 then
look = Vector3.new(facingDir.X, 0, facingDir.Z)
if look.Magnitude < 0.1 then look = Vector3.new(0, 0, -1) else look = look.Unit end
end
local destPos, hitName = wallFrontPos(flyDest, facingDir)
if not string.find(string.lower(hitName or ""), "laser", 1, true) then
destPos = destPos + look * 0.45
end
local function settle()
hrp.Anchored = false
hrp.CFrame = CFrame.new(hrp.Position, hrp.Position + look)
vZero(hrp)
end
settle()
local _stopFall = _antiFall(hrp, destPos)
armSteal(pet)
local cloneDelay = (tonumber(ts and ts.CloneDelayVal) or 0.27) + lagPad()
for pass = 1, 2 do
local t1 = os.clock()
local pushed = false
repeat
RunService.Heartbeat:Wait()
pushed = not hrp.Parent or (hrp.Position - flyDest).Magnitude > 6
until pushed or os.clock() - t1 >= cloneDelay
if not pushed then break end
if _stopFall then pcall(_stopFall, true) end
if not alive() then report("mort") return end
if pass == 2 then
report("pushback before clone")
return retry()
end
mark("pushback")
flyChecked(flyDest, facingDir)
settle()
_stopFall = _antiFall(hrp, destPos)
end
local _cloneOk = doClone()
if _stopFall then pcall(_stopFall, false) end
mark("clone")
if not _cloneOk then
report("no clone")
return
end
_G.isCloning = false
task.wait(0.3 + lagPad())
if not alive() then report("mort") return end
if _G.Els_SyncGrab then
local mini = math.max(tonumber(ts and ts.MiniTPSpeed) or 100, 1)
pcall(_G.Els_SyncGrab, pet, os.clock() + (hrp.Position - petPos).Magnitude / mini)
end
goToBrainrot(petPos, skipSettle)
if not alive() then report("mort") return end
local hp = hrp.Position
if Vector3.new(hp.X - petPos.X, 0, hp.Z - petPos.Z).Magnitude > 10 then
mark("placement")
goToBrainrot(petPos, skipSettle)
mark("replacement")
else
mark("placement")
end
report("en place")
return watch
end
function doVelocityTP(pre)
local nextStep
local ok, r = pcall(_elsTPImpl, pre)
if ok and type(r) == "function" then
nextStep = r
elseif not ok then
print("[ELS] error: " .. tostring(r))
end
isTeleporting = false
_G.__Els_TPStarted = nil
_G.__Els_VelFlying = false
_G.__Els_FlyPre = nil
_G.__Els_FlyHb = nil
local char = LP.Character
local h = char and char:FindFirstChild("HumanoidRootPart")
if h then
h.AssemblyLinearVelocity = Vector3.zero
h.AssemblyAngularVelocity = Vector3.zero
end
task.delay(1.2, function()
if not (_G.__Els_VelFlying or _G.__Els_TPStarted) then
pcall(_G.Els_FlushKills)
end
end)
if nextStep then task.spawn(nextStep) end
end
_G.Els_DoVelocityTP = doVelocityTP
local function stealTargetBest()
if LP:GetAttribute("Stealing")==true or isTeleporting or _G.__Els_VelFlying or _G.isCloning then return end
local pet=preferredPet()
if pet then armSteal(pet);pcall(_G.Els_LockPrioPlot,pet.plot)else disarmSteal()end
return pet
end
local function stealNearestPrio()
local char=LP.Character
local root=char and char:FindFirstChild("HumanoidRootPart")
if not root or not _G.Els_StealTargetList then return false end
local best,distance=nil,math.huge
for _,pet in ipairs(_G.Els_StealTargetList())do
pcall(_ensurePetPos,pet)
if pet.position then
local delta=pet.position-root.Position
local d=delta:Dot(delta)
if d<distance then best,distance=pet,d end
end
end
if not best then return false end
return _G.Els_StealTargetPick(best.plot,best.slot,best.index)
end
_G.Els_StealTargetBest=stealTargetBest
local function stealTargetList()
local out = {}
local isKey = _G.Els_IsPlotChanKey
local reg = _G.XenSyncAll and _G.XenSyncAll()
if type(reg) ~= "table" then return out end
for name, ch in next, reg do
if not (isKey and isKey(name)) or not ch or isMyPlot(ch) then continue end
local list = channelGet(ch, "AnimalList")
if type(list) ~= "table" then continue end
for slot, ad in pairs(list) do
if type(ad) ~= "table" or type(ad.Index) ~= "string" then continue end
local prio = _prioRank[string.lower(ad.Index)] or 9999
if _ANGVELSIsFusing(ad) then continue end
local mut = _adMut(ad)
local okG, gen = pcall(function() return _G._mynxxGen and _G._mynxxGen(ad.Index, mut, ad.Traits) end)
gen = (okG and tonumber(gen)) or 0
local tr = {}
local raw = ad.Traits or ad.traits or ad.TraitList or ad.traitList
if type(raw) == "table" then
for k, v in pairs(raw) do
local n = (type(v) == "string" and v) or (type(v) == "table" and (v.Name or v.name or v.Trait or v.Id)) or (type(k) == "string" and v and k) or nil
if type(n) == "string" then tr[#tr + 1] = n end
end
end
out[#out + 1] = { name = ad.Index, index = ad.Index, mutation = mut, plot = tostring(name), slot = tostring(slot), rank = prio, gen = gen, traits = tr }
end
end
table.sort(out, function(a, b)
if a.rank ~= b.rank then return a.rank < b.rank end
local ma, mb = _mutRank(a.mutation), _mutRank(b.mutation)
if ma ~= mb then return ma < mb end
return (a.gen or 0) > (b.gen or 0)
end)
return out
end
_G.Els_StealTargetList = stealTargetList
local _switchGen, _switchTw, _switchHold = 0, nil, nil
local function _stopSwitchMove()
if _switchHold then
pcall(function() _switchHold:Disconnect() end)
_switchHold = nil
end
if _switchTw then
pcall(function() _switchTw:Cancel() end)
_switchTw = nil
end
local char = LP.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if hrp then
pcall(function()
hrp.Anchored = false
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end)
end
end
_G.Els_CancelMovement = function()
_switchGen += 1
_stopSwitchMove()
end
local function manualSwitchMove(petPos)
if not petPos then return end
_switchGen += 1
local gen = _switchGen
_stopSwitchMove()
pcall(_G.Els_EquipCarpet)
if gen ~= _switchGen then return end
local char = LP.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if not hrp then return end
_switchHold = RunService.Heartbeat:Connect(function()
if gen ~= _switchGen then return end
pcall(_G.Els_EquipCarpet)
end)
local h = petPos.Y
local targetY = hrp.Position.Y
if h > 23.15 then targetY = 21
elseif h >= 11 and h <= 23.15 then targetY = h - 4
elseif h >= -6.9 and h <= 8.9 then targetY = -4 end
local dest = Vector3.new(petPos.X, targetY, petPos.Z)
local dist = (hrp.Position - dest).Magnitude
if dist < 0.5 then
hrp.CFrame = CFrame.new(dest)
_stopSwitchMove()
return
end
_hopTo(hrp, dest, function() return gen ~= _switchGen end, _miniTPSpeed())
if gen ~= _switchGen then return end
if hrp and hrp.Parent then
if h >= 11 then
if _G.Els_UnderBrainrotPlatformStop then pcall(_G.Els_UnderBrainrotPlatformStop) end
pcall(_belsLand, hrp, dest, _floorLandMinY(h, dest), (h <= 23.15) and 6 or 3.15)
end
pcall(function()
hrp.CFrame = CFrame.new(dest)
hrp.Anchored = false
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero
end)
end
if gen == _switchGen then
_stopSwitchMove()
end
end
local function stealTargetPick(plotName, slot, useVel)
if LP:GetAttribute("Stealing") == true then return false end
local reg = _G.XenSyncAll and _G.XenSyncAll()
local ch = type(reg) == "table" and reg[plotName]
local list = ch and channelGet(ch, "AnimalList")
local ad
if type(list) == "table" then
for k, v in pairs(list) do if tostring(k) == tostring(slot) then ad = v; break end end
end
if type(ad) ~= "table" or type(ad.Index) ~= "string" then return false end
_nearestOn = false
Config.StealNearest = false
pcall(function() nearestPaint(false) end)
local pet = { name = ad.Index, index = ad.Index, mutation = _adMut(ad), plot = tostring(plotName), slot = tostring(slot) }
_G.Els_LastPet = pet
pcall(_G.Els_LockPrioPlot, pet.plot)
manualTarget=pet;selectionVersion+=1
armSteal(pet)
task.spawn(function()
local tw = os.clock()
while (_G.__Els_TPStarted or _G.__Els_VelFlying) and os.clock() - tw < 10 do
if _stealTarget ~= pet then return end
task.wait(0.05)
end
local pos, t0 = nil, os.clock()
repeat pcall(_ensurePetPos, pet); pos = pet.position; if not pos then task.wait() end until pos or os.clock() - t0 > 2
if not pos or _stealTarget ~= pet then return end
if useVel == true then
pcall(manualSwitchMove, pos)
else
pcall(goToBrainrot, pos, nil, _miniTPSpeed())
end
end)
return true
end
_G.Els_GetManualTarget=function()return manualTarget end
do
local pending,running=nil,false
_G.Els_CancelPendingPick=function()pending=nil;_G.Els_PendingTarget=nil end
_G.Els_StealTargetPick=function(plot,slot,index,useVel)
local fresh=readTargetSlot(plot,slot,index)
if not fresh then return false end
fresh.useVel=useVel==true
pending=fresh;_G.Els_PendingTarget=fresh
if running then return true end
running=true
task.spawn(function()
while pending do
if LP:GetAttribute("Stealing")~=true and not _G.__Els_TPStarted and not _G.__Els_VelFlying
and not _G.isCloning then
local pet=pending
if readTargetSlot(pet.plot,pet.slot,pet.index)then
local ok,accepted=pcall(stealTargetPick,pet.plot,pet.slot,pet.useVel)
if not ok or not accepted then warn("[Els] Selection unavailable.")end
end
if pending==pet then pending=nil;_G.Els_PendingTarget=nil end
end
if pending then task.wait(0.05)end
end
running=false
end)
return true
end
end
_G.Els_StealTargetClear = function() if _G.Els_CancelPendingPick then _G.Els_CancelPendingPick()end;manualTarget=nil;pcall(disarmSteal);return stealTargetBest() end
_G.Els_GoBackToTarget = function()
local pet = _G.Els_LastPet
if type(pet) ~= "table" or not pet.plot or not pet.slot then
if _G.Els_StealTargetBest then return pcall(stealTargetBest) end
return false
end
local reg = _G.XenSyncAll and _G.XenSyncAll()
local ch = type(reg) == "table" and reg[pet.plot]
local list = ch and channelGet(ch, "AnimalList")
local still = false
if type(list) == "table" then
for k, v in pairs(list) do
if tostring(k) == tostring(pet.slot) and type(v) == "table" and tostring(v.Index) == tostring(pet.index) then still = true; break end
end
end
if still then return stealTargetPick(pet.plot, pet.slot) end
return pcall(stealTargetBest)
end
do
local RS=game:GetService("ReplicatedStorage")
local RUN=game:GetService("RunService")
local _netFolder
local function _netDir()
if _netFolder then return _netFolder end
local pk=RS:FindFirstChild("Packages")or RS:WaitForChild("Packages",10)
if not pk then return nil end
_netFolder=pk:FindFirstChild("Net")or pk:WaitForChild("Net",10)
return _netFolder
end
local _net
local function _getNet()
if _net then return _net end
local dir=_netDir()
if not dir then return nil end
local ok,m=pcall(require,dir)
if ok and type(m)=="table"then _net=m end
return _net
end
local _queue,_hooked,_original={},false,nil
local function _host()
for _,sig in ipairs({RUN.Heartbeat,RUN.RenderStepped,RUN.PostSimulation})do
local ok,conns=pcall(getconnections,sig)
if ok then
for _,c in ipairs(conns)do
local f=c.Function
local isL = type(islclosure)=="function" and select(2,pcall(islclosure,f)) or false
local isExec = type(isexecutorclosure)=="function" and select(2,pcall(isexecutorclosure,f)) or false
if f and f~=_G.__mkSyncHost and (type(islclosure)~="function" or isL) and not isExec then
local s=select(2,pcall(debug.info,f,"s"))
if type(s)=="string"and s:find("^ReplicatedStorage%.")and not s:find("ReplicatedFirst")then
return f
end
end
end
end
end
end
local function _install()
if _hooked then return true end
if not _getNet()then return false end
local h=_host()
if not h then return false end
_G.__mkNetHost=h
local w=function(...)
local job=table.remove(_queue,1)
if job then
local ok,r=pcall(_net[job.kind],_net,job.name)
job.result=(ok and typeof(r)=="Instance")and r or nil
job.done=true
end
return _original(...)
end
local ok,env=pcall(getfenv,h)
if ok and type(env)=="table"then pcall(setfenv,w,env)end
if type(hookfunction)=="function"then
local hOk,orig=pcall(hookfunction,h,w)
if hOk then
_original=orig
_hooked=true
return true
end
end
return false
end
local _cache={}
local function _get(name,kind)
kind=(kind=="RemoteFunction"and"RemoteFunction")
or(kind=="UnreliableRemoteEvent"and"UnreliableRemoteEvent")
or"RemoteEvent"
if type(name)~="string"or name==""then return nil end
local logical=name:match("^R[EF]/(.+)$")or name:match("^URE/(.+)$")or name
local ck=kind.."|"..logical
local hit=_cache[ck]
if hit and hit.Parent then return hit end
_cache[ck]=nil
if not _getNet()then return nil end
if not _install()then return nil end
local job={kind=kind,name=logical}
table.insert(_queue,job)
local t=os.clock()+(tonumber(_G.EliteNetTimeout)or 5)
while not job.done and os.clock()<t do RUN.Heartbeat:Wait()end
if job.result and job.result.Parent then
_cache[ck]=job.result
return job.result
end
return nil
end
_G.EliteGetRemote=function(method,name)
local fast=_G.Els_GetRemoteByHash and _G.Els_GetRemoteByHash(name)
if fast then return fast end
return _get(name,method)
end
_G.__secureGetRemote=function(method,name)return _get(name,method)end
do
local _dummy=Instance.new("RemoteEvent")
local _rawFire=(clonefunction and clonefunction(_dummy.FireServer))or _dummy.FireServer
_dummy:Destroy()
end
end
do
local pg = LP:FindFirstChild("PlayerGui")
if pg then
local old = pg:FindFirstChild("ElsStealBar")
if old then old:Destroy() end
local gui = Instance.new("ScreenGui")
gui.Name, gui.ResetOnSpawn, gui.IgnoreGuiInset = "ElsStealBar", false, true
gui.DisplayOrder, gui.Enabled = 20, false
local T = _G.Els_Theme
local C = T and T.C or {
bg = Color3.fromRGB(6,22,44), bg2 = Color3.fromRGB(10,32,60), line = Color3.fromRGB(28,70,110),
txt = Color3.fromRGB(226,238,248), dim = Color3.fromRGB(120,156,190),
acc = Color3.fromRGB(20,84,140), acc2 = Color3.fromRGB(120,186,228), green = Color3.fromRGB(140,220,255),
}
local accSeq = ColorSequence.new(C.acc, C.acc2)
local doneSeq = ColorSequence.new(C.green, Color3.fromRGB(64,136,196))
local function label(parent, x, w, color, size, align)
local t = Instance.new("TextLabel")
t.BackgroundTransparency, t.BorderSizePixel = 1, 0
t.Position, t.Size = UDim2.new(0, x, 0, 7), w
t.Font, t.TextSize, t.TextColor3 = Enum.Font.GothamBold, size, color
t.TextXAlignment = align or Enum.TextXAlignment.Left
t.TextTruncate = Enum.TextTruncate.AtEnd
t.Parent = parent
return t
end
local wrap = Instance.new("Frame")
wrap.AnchorPoint = Vector2.new(0.5, 1)
wrap.Position = UDim2.new(0.5, 0, 1, -110)
wrap.Size = UDim2.fromOffset(310, 44)
wrap.Parent = gui
do local sc = Instance.new("UIScale"); sc.Name = "ElsGrabScale"; sc.Scale = 1.25; sc.Parent = wrap end
local function placeBar()
pcall(function()
local hb = pg:FindFirstChild("ElsHotbar")
local top
if hb and hb.Enabled then
for _, n in ipairs({ "ElsBar", "ElsBag", "ElsBagPanel" }) do
local o = hb:FindFirstChild(n, true)
if o and o:IsA("GuiObject") and o.Visible and o.AbsoluteSize.Y > 0 then
local y = o.AbsolutePosition.Y
if not top or y < top then top = y end
end
end
end
if top then
wrap.Position = UDim2.new(0.5, 0, 0, top - 2)
else
wrap.Position = UDim2.new(0.5, 0, 1, -110)
end
end)
end
if T then
T.window(wrap)
T.accent(wrap, UDim2.fromOffset(12, 0), UDim2.new(1, -24, 0, 2))
else
wrap.BackgroundColor3, wrap.BorderSizePixel = C.bg, 0
Instance.new("UICorner", wrap).CornerRadius = UDim.new(0, 12)
Instance.new("UIStroke", wrap).Color = C.line
end
local dot = Instance.new("Frame")
dot.Size, dot.Position = UDim2.fromOffset(8, 8), UDim2.fromOffset(14, 11)
dot.BackgroundColor3, dot.BorderSizePixel = C.acc, 0
Instance.new("UICorner", dot).CornerRadius = UDim.new(0, 4)
dot.Parent = wrap
local tag = label(wrap, 28, UDim2.fromOffset(40, 16), C.acc, 11)
tag.Text = "GRAB"
local nameL = label(wrap, 70, UDim2.new(1, -140, 0, 16), C.txt, 12)
nameL.Text = ""
local pct = label(wrap, 0, UDim2.fromOffset(56, 16), C.txt, 12, Enum.TextXAlignment.Right)
pct.AnchorPoint, pct.Position = Vector2.new(1, 0), UDim2.new(1, -14, 0, 7)
pct.Text = "0%"
local track = Instance.new("Frame")
track.BorderSizePixel, track.BackgroundColor3 = 0, C.bg2
track.Position, track.Size = UDim2.fromOffset(14, 30), UDim2.new(1, -28, 0, 6)
track.Parent = wrap
Instance.new("UICorner", track).CornerRadius = UDim.new(0, 3)
local fill = Instance.new("Frame")
fill.BorderSizePixel, fill.BackgroundColor3 = 0, Color3.new(1, 1, 1)
fill.Size, fill.Parent = UDim2.fromScale(0, 1), track
Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 3)
local fgr = Instance.new("UIGradient")
fgr.Color = accSeq
fgr.Parent = fill
gui.Parent = pg
local wasDone = false
_G.EliteTargetsSteal = function(name, text, fraction)
if name == "" then gui.Enabled = false; return end
if name ~= nil then nameL.Text = tostring(name) end
if fraction ~= nil then
placeBar()
gui.Enabled = true
local f = math.clamp(tonumber(fraction) or 0, 0, 1)
fill.Size = UDim2.fromScale(f, 1)
local done = f >= 1
if done ~= wasDone then
wasDone = done
fgr.Color = done and doneSeq or accSeq
dot.BackgroundColor3 = done and C.green or C.acc
end
end
if text ~= nil then pct.Text = tostring(text) end
end
end
end
do
local function initializeDonorGrab()
do
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local LP=Players.LocalPlayer
local PG=LP:FindFirstChild("PlayerGui")
local GUIHOST=(gethui and gethui())or game:GetService("CoreGui")
local _fspOverlap=OverlapParams.new()
_fspOverlap.FilterType=Enum.RaycastFilterType.Exclude
local function _promptWorldPos(p)
local pp=p and p.Parent
if not pp then
return nil
end
if pp:IsA("Attachment")then
return pp.WorldPosition
end
if pp:IsA("BasePart")then
return pp.Position
end
return nil
end
local function findStealPrompt(pet)
if not pet then
return nil
end
local podPrompt
if pet.plot and pet.slot then
local plots=workspace:FindFirstChild("Plots")
local plot=plots and plots:FindFirstChild(pet.plot)
local podiums=plot and plot:FindFirstChild("AnimalPodiums")
local podium=podiums and podiums:FindFirstChild(tostring(pet.slot))
if podium then
local base=podium:FindFirstChild("Base")
local spawn=base and base:FindFirstChild("Spawn")
local attach=spawn and spawn:FindFirstChild("PromptAttachment")
if attach then
for _,p in ipairs(attach:GetChildren())do
if p:IsA("ProximityPrompt")then
podPrompt=p
break
end
end
end
if not podPrompt then
podPrompt=podium:FindFirstChildWhichIsA("ProximityPrompt",true)
end
end
end
if pet.position then
local pp=podPrompt and _promptWorldPos(podPrompt)
if(not podPrompt)or(pp and(pp-pet.position).Magnitude>15)then
_fspOverlap.FilterDescendantsInstances=LP.Character and{LP.Character}or{}
local okB,parts=pcall(workspace.GetPartBoundsInRadius,workspace,pet.position,14,_fspOverlap)
if okB and parts then
local best,bestD
for _,part in ipairs(parts)do
local pr=part:FindFirstChildOfClass("ProximityPrompt")
if not pr then
for _,ch in ipairs(part:GetChildren())do
if ch:IsA("Attachment")then
pr=ch:FindFirstChildOfClass("ProximityPrompt")
if pr then
break
end
end
end
end
if pr then
local pos=_promptWorldPos(pr)
local d=pos and(pos-pet.position).Magnitude or math.huge
if not best or d<bestD then
best,bestD=pr,d
end
end
end
if best then
return best
end
end
end
end
return podPrompt
end
local InternalStealCache=setmetatable({},{__mode="k"})
local STEAL_HOLD_DURATION=tonumber(_G.EliteStealHold)or 1.35
local STEAL_PROXIMITY=tonumber(_G.EliteStealProximity)or 60
local _stealHoldStart,_stealHoldActive=0,false
local _stealTarget,_stealArmedAt=nil,0
local _lastTargetPick,_lastPickUid,_currentTargetName=0,nil,nil
local _stealLastScan,_autoLastScan=0,0
local _inRangeLast=0
local _armCheckAt=0
local _petsCache,_petsCacheAt,_petsVersion=nil,0,nil
_G.ElitePrioFilter=function(pets)
local out={}
for _,p in ipairs(type(pets)=="table" and pets or {})do
if _G.ElitePrioOk(p)then out[#out+1]=p end
end
return out
end
local function _scanCached(now,maxAge)
if _petsCache and _petsVersion==selectionVersion and(now-_petsCacheAt)<=(maxAge or 0.1)then
return _petsCache
end
local pets=scanAllPetsCached(0.08)
local ok=pets~=nil
if ok and type(pets)=="table"then
if _G.ElitePrioFilter then
pets=_G.ElitePrioFilter(pets)
end
_petsCache,_petsCacheAt,_petsVersion=pets,now,selectionVersion
return pets
end
return nil
end
local function _petListed(plot,slot)
local ch=getPlotChannel(plot)
local al=ch and channelGet(ch,"AnimalList")
if type(al)~="table"then
return true,false
end
local e=al[slot]
if e==nil then
e=al[tonumber(slot)or-1]
end
if e==nil then
e=al[tostring(slot)]
end
return e~=nil,true
end
local function _prox()
return tonumber(_G.EliteStealProximity)or STEAL_PROXIMITY
end
local STEAL_HOLD_MAX=2.95
local function _holdDur()
if _G.EliteStealHoldFull==true then
return STEAL_HOLD_MAX
end
local h=tonumber(_G.EliteStealHoldDuration)or STEAL_HOLD_DURATION
if h<STEAL_HOLD_DURATION then
h=STEAL_HOLD_DURATION
elseif h>STEAL_HOLD_MAX then
h=STEAL_HOLD_MAX
end
return h
end
local _cooldownUntil=0
local function _verifyFire(pet,path,judge)
task.delay(tonumber(_G.EliteVerifyDelay)or 0.35,function()
if not(pet and pet.plot and pet.slot~=nil)then
return
end
local listed,known=true,false
pcall(function()
listed,known=_petListed(pet.plot,pet.slot)
end)
if not known then
return
end
if not listed then
_G.EliteStealFails=0
_cooldownUntil=0
return
end
if not judge then
_cooldownUntil=0
return
end
end)
end
local function _holdBusy()
return _stealHoldActive
end
_G.EliteIsGrabBusy=_holdBusy
local _armedPet,_armLostSince=nil,0
local function _armLivePos(p)
if not(p and p.plot and p.slot~=nil)then
return nil
end
local plots=workspace:FindFirstChild("Plots")
local plot=plots and plots:FindFirstChild(p.plot)
if not plot then
return nil
end
local ok,pos=pcall(getPetPosition,plot,p.slot)
if ok then
return pos
end
return nil
end
_G.EliteArmSteal=function(pet)
if type(pet)~="table"or type(pet.plot)~="string"or pet.slot==nil then
return
end
_armedPet={
name=pet.name,
index=pet.index,
mps=pet.mps,
_pri=pet._pri,
plot=pet.plot,
slot=tostring(pet.slot),
position=pet.position,
}
_armLostSince=0
_stealTarget=_armedPet
_stealArmedAt=os.clock()
if type(pet.name)=="string"and pet.name~=""then
_currentTargetName=pet.name
end
end
_G.EliteDisarmSteal=function()
_armedPet,_armLostSince=nil,0
_stealTarget=nil
_petsCache=nil
end
_G.EliteArmedName=function()
return _armedPet and _armedPet.name or nil
end
_G.EliteAnimBorder=function(frame,thick,color)
local st=Instance.new("UIStroke")
st.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
st.Thickness=thick or 1.4
st.Color=color or Color3.new(1,1,1)
st.Transparency=0.2
st.Parent=frame
return st
end
local UIC={
bg=Color3.fromRGB(5,18,38),
bg2=Color3.fromRGB(8,27,52),
card=Color3.fromRGB(13,38,72),
hover=Color3.fromRGB(19,50,90),
track=Color3.fromRGB(34,78,124),
line=Color3.fromRGB(26,62,100),
acc=Color3.fromRGB(120,186,228),
acc2=Color3.fromRGB(20,84,140),
txt=Color3.fromRGB(228,240,250),
dim=Color3.fromRGB(122,158,192),
input=Color3.fromRGB(6,20,40),
green=Color3.fromRGB(140,220,255),
red=Color3.fromRGB(56,84,116),
edge=Color3.fromRGB(160,210,240),
}
local UIFB=(function()
for _,n in ipairs({"GothamBold"})do
local ok,f=pcall(function()
return Enum.Font[n]
end)
if ok and f then
return f
end
end
return Enum.Font.GothamBold
end)()
local UIF=Enum.Font.GothamMedium
local function mk(class,parent,props)
local o=Instance.new(class)
for k,v in pairs(props or{})do
o[k]=v
end
o.Parent=parent
return o
end
local function corner(o,r)
mk("UICorner",o,{CornerRadius=UDim.new(0,math.min(r or 6,6))})
return o
end
local function stroke(o,col)
mk("UIStroke",o,{Color=col or UIC.line,Thickness=1})
return o
end
pcall(function()
local _oldDbg=LP:FindFirstChild("PlayerGui")
_oldDbg=_oldDbg and _oldDbg:FindFirstChild(EN("EliteStealDbg"))
if _oldDbg then
_oldDbg:Destroy()
end
end)
local function _mirror(name,txt,frac)
local f=_G.EliteTargetsSteal
if type(f)=="function"then
pcall(f,name,txt,frac)
end
end
local function showStealBar(name,pct)
pct=math.clamp(tonumber(pct)or 0,0,1)
_mirror(name,math.floor(pct*100+0.5).."%",pct)
end
local function setStealBarPct(pct)
pct=math.clamp(tonumber(pct)or 0,0,1)
_mirror(nil,math.floor(pct*100+0.5).."%",pct)
end
local function hideStealBar()
_G.__EliteHudName=nil
_mirror("","0%",0)
end
task.defer(hideStealBar)
local function buildStealCallbacks(prompt)
if InternalStealCache[prompt]then
return
end
if not prompt or not prompt.Parent then
return
end
local data={holdCallbacks={},triggerCallbacks={},holdEndCallbacks={},ready=true}
local function grab(sig,into)
local ok,conns=pcall(getconnections,sig)
if ok and type(conns)=="table"then
for _,c in ipairs(conns)do
if type(c.Function)=="function"then
table.insert(into,c.Function)
end
end
end
end
grab(prompt.PromptButtonHoldBegan,data.holdCallbacks)
grab(prompt.Triggered,data.triggerCallbacks)
grab(prompt.PromptButtonHoldEnded,data.holdEndCallbacks)
InternalStealCache[prompt]=data
end
local _rawFireServer=Instance.new("RemoteEvent").FireServer
local _reBegin,_reCommit=nil,nil
local _reState,_reRetryAt={},{}
local function _re(cache,hash)
if cache and cache.Parent then
return cache
end
local st=_reState[hash]
if typeof(st)=="Instance"then
if st.Parent then
return st
end
_reState[hash]=nil
st=nil
end
if st=="pending"then
return nil
end
if st=="failed"and os.clock()<(_reRetryAt[hash]or 0)then
return nil
end
_reState[hash]="pending"
task.spawn(function()
local got
pcall(function()
if _G.EliteGetRemote then
got=_G.EliteGetRemote("RemoteEvent",hash)
end
end)
if typeof(got)=="Instance"then
_reState[hash]=got
else
_reState[hash]="failed"
_reRetryAt[hash]=os.clock()+(tonumber(_G.EliteRemoteRetry)or 5)
end
end)
task.delay(tonumber(_G.EliteRemoteResolveWait)or 3,function()
if _reState[hash]=="pending"then
_reState[hash]="failed"
_reRetryAt[hash]=os.clock()+(tonumber(_G.EliteRemoteRetry)or 5)
end
end)
return nil
end
local _ELS_GRAB_BUILDS = {
{Begin="b77dde61-dd74-4f18-b329-2ac7f7e48f0b",Grab="0c1792e6-3df9-46fd-8b46-be6e4e6df08f",
BeginArgs={{79,"94fa9dee-cfa2-4cc2-ac2a-0659e5169fac"},{79,"173cd914-bfdd-4c77-80bc-86864bd1ecb4"}},
GrabArgs={{141,"859270da-f6e7-4110-af2e-4c58fa259c75"},{141,"b231811b-fa22-4265-81fe-424ea71ddb92"}}},
{Begin="f1a4d3a5-b97a-4622-8fd6-232663ff697e",Grab="f5f26af9-cb1b-4588-bcc9-12fd78f64599",
BeginArgs={{50,"ba10cc43-8b93-4b7d-93b8-e1935730ebe3"},{50,"ed327974-0c39-423a-b9c7-467b8fdac46d"}},
GrabArgs={{16,"7aae3e74-d52e-433a-83b1-9d5a507d2e80"},{16,"c3eb316e-a4cc-4dc9-8b0e-1a770a7d99fd"}}},
}
local _elsGrabBuild
local function _elsResolveBuild()
if _elsGrabBuild and _reBegin and _reBegin.Parent and _reCommit and _reCommit.Parent then return true end
for _,b in ipairs(_ELS_GRAB_BUILDS)do
local br=_re(nil,b.Begin)
local gr=_re(nil,b.Grab)
if br and gr then _elsGrabBuild,_reBegin,_reCommit=b,br,gr return true end
end
return false
end
local function _stealBegin()
if not _elsResolveBuild()then return false end
local now=workspace:GetServerTimeNow()
for _,a in ipairs(_elsGrabBuild.BeginArgs)do
pcall(_rawFireServer,_reBegin,now+a[1],a[2])
end
return true
end
local function _stealCommit(plot,slot)
if not selectedSlotMatches(plot,slot)then return false end
if not _elsResolveBuild()then return false end
if type(plot)~="string"or slot==nil then return false end
local sl=tonumber(slot)or slot
local now=workspace:GetServerTimeNow()
for _,a in ipairs(_elsGrabBuild.GrabArgs)do
pcall(_rawFireServer,_reCommit,now+a[1],a[2],plot,sl)
end
return true
end
_G.EliteStealBegin,_G.EliteStealCommit=_stealBegin,_stealCommit
local function _stealMargin()
return tonumber(_G.EliteStealMargin)or 0.08
end
local function _syncHoldNeed(pet)
local need=STEAL_HOLD_DURATION
if type(findStealPrompt)=="function"then
local ok,pr=pcall(findStealPrompt,pet)
if ok and pr then
local hd=pr.HoldDuration
if type(hd)=="number"and hd>0 then need=math.max(need,hd+_stealMargin())end
end
end
return need
end
_G.Els_SyncGrab=function(pet,arriveAt)
if _G.Els_TPGrabSync==false then return false end
if not(pet and type(pet.plot)=="string" and pet.slot~=nil)then return false end
if _stealHoldActive or LP:GetAttribute("Stealing")==true then return false end
task.spawn(function()
if arriveAt then
local lead=(_G.Els_FastGrab~=false)and 0.55 or _syncHoldNeed(pet)
local startAt=arriveAt-lead
while os.clock()<startAt do
if LP:GetAttribute("Stealing")==true or _stealHoldActive then return end
RunService.Heartbeat:Wait()
end
end
if LP:GetAttribute("Stealing")==true or _stealHoldActive then return end
if _G.EliteFireSteal then pcall(_G.EliteFireSteal,pet)end
end)
return true
end
local FG_MIN,FG_WIN,FG_BACK,FG_AHEAD,FG_DIST=0.55,3,1.6,2.1,10
local _fgFails,_fgOffUntil=0,0
local function _fgPromptPos(pet)
if type(findStealPrompt)=="function"then
local ok,pr=pcall(findStealPrompt,pet)
if ok and pr and pr.Parent then
local p=pr.Parent
if p:IsA("Attachment")then return p.WorldPosition end
if p:IsA("BasePart")then return p.Position end
end
end
return _armLivePos(pet)or pet.position
end
local function _fgInHitbox(pet,pos)
local plots=workspace:FindFirstChild("Plots")
local plot=plots and plots:FindFirstChild(pet.plot)
local hb=plot and plot:FindFirstChild("StealHitbox")
if not(hb and hb:IsA("BasePart"))then return true end
local o=hb.CFrame:PointToObjectSpace(pos)
local s=hb.Size*0.5
return math.abs(o.X)<=s.X and math.abs(o.Y)<=s.Y and math.abs(o.Z)<=s.Z
end
local function _fgReady(pet)
local h=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
local pp=_fgPromptPos(pet)
if not(h and pp)then return false end
if(h.Position-pp).Magnitude>FG_DIST then return false end
return _fgInHitbox(pet,h.Position)
end
_G.Els_FastGrabTry=function(pet)
if _G.Els_FastGrab==false or os.clock()<_fgOffUntil then return false end
if not(pet and type(pet.plot)=="string" and pet.slot~=nil)then return false end
if _stealHoldActive or LP:GetAttribute("Stealing")==true then return false end
if not _elsResolveBuild()then return false end
_stealHoldActive=true
showStealBar(pet.name,0)
task.spawn(function()
local base=workspace:GetServerTimeNow()-FG_BACK
for _,a in ipairs(_elsGrabBuild.BeginArgs)do pcall(_rawFireServer,_reBegin,base+a[1],a[2])end
local t0=os.clock()
local sl=tonumber(pet.slot)or pet.slot
while os.clock()-t0<FG_WIN and LP:GetAttribute("Stealing")~=true do
local el=os.clock()-t0
pcall(setStealBarPct,math.min(el/FG_MIN,1))
if el>=FG_MIN and _fgReady(pet)then
if not selectedSlotMatches(pet.plot,pet.slot)then break end
for _,a in ipairs(_elsGrabBuild.GrabArgs)do pcall(_rawFireServer,_reCommit,base+FG_AHEAD+a[1],a[2],pet.plot,sl)end
local t1=os.clock()
while os.clock()-t1<0.25 and LP:GetAttribute("Stealing")~=true do RunService.Heartbeat:Wait()end
else
RunService.Heartbeat:Wait()
end
end
local ok=LP:GetAttribute("Stealing")==true
if ok then
_fgFails=0
else
_fgFails=_fgFails+1
if _fgFails>=2 then
_fgFails=0
_fgOffUntil=os.clock()+30
warn("[ELS] fast grab failed twice, normal grab for 30 s")
end
end
_stealHoldActive=false
hideStealBar()
end)
return true
end
local function _confirmGrab(prompt,data,pet)
if not selectedPetMatches(pet)then return end
if _G.EliteStealConfirm==false then
return
end
if (not data.triggerCallbacks or #data.triggerCallbacks==0) and pet and type(pet.plot)=="string" and pet.slot~=nil then
pcall(_stealCommit,pet.plot,pet.slot)
end
local ping=0.1
pcall(function()
ping=(_pingMs()or 100)/1000
end)
local gap=math.clamp(ping*1.2+0.05,0.15,0.4)
local tries=tonumber(_G.EliteStealRetries)or 2
local t0,n=os.clock(),0
while os.clock()-t0<gap*(tries+1)do
RunService.Heartbeat:Wait()
if LP:GetAttribute("Stealing") or not selectedPetMatches(pet)then
return
end
if n<tries and os.clock()-t0>=gap*(n+1)then
n=n+1
if prompt and prompt.Parent and prompt.Enabled~=false then
for _,fn in ipairs(data.triggerCallbacks)do
task.spawn(fn)
end
end
if n==tries and pet and pet.plot and pet.slot~=nil then
pcall(_stealCommit,pet.plot,pet.slot)
end
end
end
end
local _apCache=setmetatable({},{__mode="k"})
local function _apOf(prompt,data)
local ap=_apCache[prompt]
if ap~=nil then
return ap or nil
end
if debug and debug.getupvalues then
for _,fn in ipairs(data.holdCallbacks)do
local ok,ups=pcall(debug.getupvalues,fn)
if ok and type(ups)=="table"then
for _,v in pairs(ups)do
if type(v)=="table"and rawget(v,"State")~=nil and rawget(v,"ProximityPrompt")~=nil then
_apCache[prompt]=v
return v
end
end
end
end
end
_apCache[prompt]=false
return nil
end
local function _fireHold(prompt,data)
if _G.EliteForceHold~=false then
local ap=_apOf(prompt,data)
if ap and ap.State~="Steal"then
local old=ap.State
ap.State="Steal"
for _,fn in ipairs(data.holdCallbacks)do
pcall(fn)
end
ap.State=old
return
end
end
for _,fn in ipairs(data.holdCallbacks)do
task.spawn(fn)
end
end
do
local function hookHum(ch)
local hum=ch and ch:WaitForChild("Humanoid",5)
if hum then
hum.StateChanged:Connect(function(_,new)
if new==Enum.HumanoidStateType.Physics or new==Enum.HumanoidStateType.Ragdoll or new==Enum.HumanoidStateType.FallingDown then
_G.__EliteRagPhysT=tick()
end
end)
end
end
LP.CharacterAdded:Connect(hookHum)
if LP.Character then
task.spawn(hookHum,LP.Character)
end
LP:GetAttributeChangedSignal("RagdollEndTime"):Connect(function()
local et=tonumber(LP:GetAttribute("RagdollEndTime"))or 0
if et>workspace:GetServerTimeNow()then
_G.__EliteRagUntil=et
end
end)
end
local function _ragEnd()
local now=workspace:GetServerTimeNow()
local a=tonumber(LP:GetAttribute("RagdollEndTime"))or 0
if a>now then
return a
end
local c=tonumber(_G.__EliteRagUntil)or 0
if c>now then
return c
end
return 0
end
local function _ragBlocked()
if _G.EliteRagdollHold==false then
return false
end
return(_ragEnd()-workspace:GetServerTimeNow()+(tonumber(_G.EliteRagdollPad)or 0.1))>0
end
local function executeStealAsync(prompt,petName,restoreMax,pet)
if _holdBusy()then
return false
end
local data=InternalStealCache[prompt]
if not data or not data.ready then
return false
end
data.ready=false
_stealHoldStart=tick()
_stealHoldActive=true
if not data.holdCallbacks or #data.holdCallbacks==0 then pcall(_stealBegin) end
do
local _tok={}
_G.__EliteHoldTok=_tok
task.delay(tonumber(_G.EliteStealFailsafe)or 12,function()
if _G.__EliteHoldTok==_tok and _stealHoldActive then
_stealHoldActive=false
data.ready=true
pcall(hideStealBar)
pcall(eliteSay,"[STEAL] a steal got stuck - reset it, auto steal continues")
end
end)
end
pcall(function()
prompt.MaxActivationDistance=math.huge
end)
showStealBar(petName,0)
if _G.EliteStealQuick==true then
task.spawn(function()
_fireHold(prompt,data)
local _beginT=os.clock()
pcall(function()
local st=prompt:GetAttribute("State")
if st~=nil and st~="Steal"then
_stealBegin()
end
end)
local _qd=STEAL_HOLD_DURATION
pcall(function()
local hd=prompt.HoldDuration
if type(hd)=="number"and hd>0 then
_qd=math.max(_qd,hd+_stealMargin())
end
end)
_G.EliteStealSrvEnd=workspace:GetServerTimeNow()+_qd
local _barConn
pcall(function()
_barConn=RunService.RenderStepped:Connect(function()
local rem=_G.EliteStealSrvEnd and(_G.EliteStealSrvEnd-workspace:GetServerTimeNow())
or 0
if rem<=0 then
setStealBarPct(1)
else
setStealBarPct(1-rem/_qd)
end
end)
end)
local remaining=_G.EliteStealSrvEnd-workspace:GetServerTimeNow()
if remaining>0 then
task.wait(remaining)
end
if _ragBlocked()then
pcall(showStealBar,"RAGDOLL HOLD: "..tostring(petName),1)
local r0=os.clock()
local stale=tonumber(_G.EliteStealSrvHoldMax)or 2.4
while _ragBlocked()and os.clock()-r0<8 do
local remain=_ragEnd()-workspace:GetServerTimeNow()
if remain>0 and remain<=_qd+0.05 and(os.clock()-_beginT)+remain>stale and prompt and prompt.Parent then
_fireHold(prompt,data)
_beginT=os.clock()
end
RunService.Heartbeat:Wait()
end
pcall(showStealBar,petName,1)
local age=os.clock()-_beginT
if age>stale+0.1 and prompt and prompt.Parent and prompt.Enabled~=false then
_fireHold(prompt,data)
_beginT=os.clock()
age=0
end
if age<_qd then
task.wait(_qd-age)
end
end
if _barConn then
pcall(function()
_barConn:Disconnect()
end)
end
if selectedPetMatches(pet) and prompt and prompt.Parent then
for _,fn in ipairs(data.triggerCallbacks)do
task.spawn(fn)
end
_confirmGrab(prompt,data,pet)
else
_armedPet,_armLostSince=nil,0
end
for _,fn in ipairs(data.holdEndCallbacks)do
task.spawn(fn)
end
task.wait(0.05)
_stealHoldActive=false
_G.EliteStealSrvEnd=nil
if restoreMax~=nil then
pcall(function()
if prompt and prompt.Parent then
prompt.MaxActivationDistance=restoreMax
end
end)
end
data.ready=true
hideStealBar()
end)
return true
end
task.spawn(function()
_fireHold(prompt,data)
local _beginT,_holdAbs,_ragShown=os.clock(),tick(),false
local GRAB_MIN=STEAL_HOLD_DURATION
local GRAB_MAX=tonumber(_G.EliteStealHoldMax)or STEAL_HOLD_MAX
pcall(function()
local hd=prompt.HoldDuration
if type(hd)=="number"and hd>0 and hd+0.1>GRAB_MIN then
GRAB_MIN=hd+0.1
end
end)
local _flashSteal=false
local landed=_G.__EliteTPLandedAt
local _fAt=_G.__EliteFlashTPAt
if _fAt and(os.clock()-_fAt)<(tonumber(_G.EliteFlashStealWindow)or 15)then
local fh=tonumber(_G.EliteFlashStealHold)or 1.37
GRAB_MIN=fh
_flashSteal=true
if landed then
_G.__EliteTPLandedAt=nil
end
elseif landed and(os.clock()-landed)<(tonumber(_G.EliteTPStealWindow)or 5)then
_G.__EliteTPLandedAt=nil
local post=(_G.__EliteLastTPTween==true)and(tonumber(_G.EliteTweenStealHold)or 2.15)
or(tonumber(_G.EliteTPStealHold)or 2.55)
if post>GRAB_MIN then
GRAB_MIN=post
end
end
pcall(function()
local hd=prompt.HoldDuration
if type(hd)=="number"and hd>0 and GRAB_MIN<hd+_stealMargin()and not _flashSteal then
GRAB_MIN=hd+_stealMargin()
end
end)
if GRAB_MAX<GRAB_MIN then
GRAB_MAX=GRAB_MIN
end
local _ppSeen,_ppKind,_charSeen,_hrpSeen=nil,0,nil,nil
local function _grabRange()
local char=LP.Character
if not char then
return true
end
if char~=_charSeen then
_charSeen=char
_hrpSeen=char:FindFirstChild("HumanoidRootPart")
end
local hrp=_hrpSeen
if not hrp or hrp.Parent~=char then
hrp=char:FindFirstChild("HumanoidRootPart")
_hrpSeen=hrp
if not hrp then
return true
end
end
local pp=prompt.Parent
if not pp then
return true
end
if pp~=_ppSeen then
_ppSeen=pp
_ppKind=(pp:IsA("Attachment")and 1)or(pp:IsA("BasePart")and 2)or 0
end
local pos
if _ppKind==1 then
pos=pp.WorldPosition
elseif _ppKind==2 then
pos=pp.Position
else
return true
end
return(hrp.Position-pos).Magnitude<=(tonumber(_G.EliteStealGrabDist)or 12)
end
local DWELL=tonumber(_G.EliteStealDwell)or 0.22
local readyAt=nil
local _gone=false
local _barConn
pcall(function()
_barConn=RunService.RenderStepped:Connect(function()
local el=tick()-_stealHoldStart
if not(prompt and prompt.Parent and prompt:IsDescendantOf(workspace))then
return
end
if el<GRAB_MIN then
setStealBarPct(el/GRAB_MIN)
else
setStealBarPct(1)
end
end)
end)
while true do
local el=tick()-_stealHoldStart
if not selectedPetMatches(pet) or not(prompt and prompt.Parent and prompt:IsDescendantOf(workspace))then
_gone=true
break
end
local _rb=_ragBlocked()
if _rb then
if not _ragShown then
_ragShown=true
pcall(showStealBar,"RAGDOLL HOLD: "..tostring(petName),1)
end
if el>=GRAB_MAX then
GRAB_MAX=el+0.1
end
do
local remain=_ragEnd()-workspace:GetServerTimeNow()
local need=STEAL_HOLD_DURATION
pcall(function()
local hd=prompt.HoldDuration
if type(hd)=="number"and hd>0 then
need=math.max(need,hd+_stealMargin())
end
end)
if remain>0 and remain<=need+0.05 and(os.clock()-_beginT)+remain>(tonumber(_G.EliteStealSrvHoldMax)or 2.4)and prompt.Enabled~=false then
_fireHold(prompt,data)
_beginT=os.clock()
_stealHoldStart=tick()+remain-GRAB_MIN
GRAB_MAX=math.max(GRAB_MAX,GRAB_MIN+0.6)
end
end
elseif _ragShown then
_ragShown=false
pcall(showStealBar,petName,1)
end
if tick()-_holdAbs>(tonumber(_G.EliteStealHoldCap)or 8)then
break
end
if not _rb and os.clock()-_beginT>math.max(tonumber(_G.EliteStealSrvHoldMax)or 2.5,GRAB_MIN+0.6)
and prompt.Enabled~=false then
_fireHold(prompt,data)
_beginT=os.clock()
local _needSrv=STEAL_HOLD_DURATION
pcall(function()
local hd=prompt.HoldDuration
if type(hd)=="number"and hd>0 then
_needSrv=math.max(_needSrv,hd+_stealMargin())
end
end)
_stealHoldStart=tick()-math.max(0,GRAB_MIN-_needSrv)
GRAB_MAX=math.max(GRAB_MAX,GRAB_MIN+0.6)
readyAt=nil
el=tick()-_stealHoldStart
end
if el>=GRAB_MAX and not _rb then
break
end
if _grabRange()then
if not readyAt then
readyAt=tick()
end
if el>=GRAB_MIN and(tick()-readyAt)>=DWELL and not _rb then
break
end
else
readyAt=nil
end
RunService.Heartbeat:Wait()
end
if _barConn then
pcall(function()
_barConn:Disconnect()
end)
end
setStealBarPct(0)
if not _gone and selectedPetMatches(pet) and prompt and prompt.Parent then
for _,fn in ipairs(data.triggerCallbacks)do
task.spawn(fn)
end
_confirmGrab(prompt,data,pet)
elseif _gone then
_armedPet,_armLostSince=nil,0
end
for _,fn in ipairs(data.holdEndCallbacks)do
task.spawn(fn)
end
task.wait(0.05)
_stealHoldActive=false
if restoreMax~=nil then
pcall(function()
if prompt and prompt.Parent then
prompt.MaxActivationDistance=restoreMax
end
end)
end
data.ready=true
hideStealBar()
end)
return true
end
local function timeUntilCanSteal()
if
LP:GetAttribute("Stealing")
or LP:GetAttribute("IsTrading")
or LP:GetAttribute("IsDuelSelecting")
or LP:GetAttribute("Web")
then
return-1
end
local ragdoll=LP:GetAttribute("RagdollEndTime")
if ragdoll then
local r=ragdoll-workspace:GetServerTimeNow()
if r>0 then
return r
end
end
return 0
end
local stealOn=(_G.EliteStealMode~=nil)
local _emptyScans=0
local function _fireSteal(pet)
if not selectedPetMatches(pet,not _holdBusy())then return false end
if not pet then
return false
end
if _holdBusy()then
_G.__EliteFireWhy="busy"
return false
end
if _G.EliteDropCatch~=false and _G.EliteDropTaken and _G.EliteDropTaken(pet)then
_G.__EliteFireWhy="someone is carrying it"
return false
end
_G.__EliteDropBeginAt=nil
local _fhrp=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
local _fd=(_fhrp and pet.position)and(pet.position-_fhrp.Position).Magnitude or nil
local _judge=(_fd~=nil)and(_fd<=_prox()+2)or false
local _cd=_holdDur()+(tonumber(_G.EliteStealCycleGap)or 0)
if _G.Els_FastGrabTry and _G.Els_FastGrabTry(pet)then
_G.EliteLastFire=os.clock()
_G.__EliteFireWhy=nil
return true
end
local prompt=findStealPrompt(pet)
if not prompt or not prompt.Parent then
if pet and type(pet.plot)=="string" and pet.slot~=nil and not _holdBusy() and LP:GetAttribute("Stealing")~=true then
_stealHoldActive=true
showStealBar(pet.name,0)
task.spawn(function()
local okBegin=_stealBegin()
local need=STEAL_HOLD_DURATION
pcall(function() local hd=prompt and prompt.HoldDuration if type(hd)=="number" and hd>0 then need=math.max(need,hd+_stealMargin()) end end)
local t0=os.clock()
while os.clock()-t0<need do
pcall(setStealBarPct,(os.clock()-t0)/need)
RunService.Heartbeat:Wait()
end
if okBegin then _stealCommit(pet.plot,pet.slot) end
task.wait(0.3)
_stealHoldActive=false
hideStealBar()
end)
_G.EliteLastFire=os.clock()
_G.__EliteFireWhy="direct remote (no prompt)"
_verifyFire(pet,"direct",_judge)
return true
end
_G.__EliteFireWhy="no steal prompt"
local k=tostring(pet.plot).."_"..tostring(pet.slot)
_G.__EliteNoPromptAt=_G.__EliteNoPromptAt or{}
if os.clock()-(_G.__EliteNoPromptAt[k]or 0)>2 then
_G.__EliteNoPromptAt[k]=os.clock()
eliteSay("[STEAL] can't find the steal prompt for "..tostring(pet.name).." ("..k..")")
end
return false
end
local oldMax
pcall(function()
oldMax=prompt.MaxActivationDistance
end)
pcall(function()
prompt.MaxActivationDistance=math.huge
end)
buildStealCallbacks(prompt)
if InternalStealCache[prompt]then
_G.__EliteFireWhy="prompt not ready"
if executeStealAsync(prompt,pet.name,oldMax,pet)then
_G.EliteLastFire=os.clock()
_verifyFire(pet,"prompt",_judge)
return true
end
if oldMax~=nil then
pcall(function()
prompt.MaxActivationDistance=oldMax
end)
end
return false
else
pcall(function()
prompt.MaxActivationDistance=math.huge
end)
showStealBar(pet.name,0)
_stealHoldActive=true
task.spawn(function()
local need=STEAL_HOLD_DURATION
pcall(function()
local hd=prompt.HoldDuration
if type(hd)=="number"and hd>0 then
need=math.max(need,hd+0.1)
end
end)
local okB=pcall(function()
prompt:InputHoldBegin()
end)
local t0=os.clock()
while os.clock()-t0<need do
pcall(setStealBarPct,(os.clock()-t0)/need)
RunService.Heartbeat:Wait()
end
if okB then
pcall(function()
prompt:InputHoldEnd()
end)
end
task.wait(0.15)
if selectedPetMatches(pet) and fireproximityprompt and not LP:GetAttribute("Stealing")then
pcall(function()
fireproximityprompt(prompt)
end)
end
pcall(function()
if oldMax~=nil and prompt and prompt.Parent then
prompt.MaxActivationDistance=oldMax
end
end)
hideStealBar()
_stealHoldActive=false
end)
_G.EliteLastFire=os.clock()
_verifyFire(pet,"prompt",_judge)
return true
end
end
_G.EliteFireSteal=_fireSteal
local _dropWatch,_seenOnPod,_missSince={},{},{}
local function _dropUid(p)
return tostring(p.plot).."_"..tostring(p.slot)
end
local function _dropNear(p)
local h=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
return h~=nil and p~=nil and p.position~=nil and(h.Position-p.position).Magnitude<=(_prox()+6)
end
local function _onPodium(pet)
if not(pet and pet.plot and pet.slot~=nil)then
return nil
end
local plots=workspace:FindFirstChild("Plots")
local plot=plots and plots:FindFirstChild(tostring(pet.plot))
local pods=plot and plot:FindFirstChild("AnimalPodiums")
local pod=pods and pods:FindFirstChild(tostring(pet.slot))
local b=pod and pod:FindFirstChild("Base")
local sp=b and b:FindFirstChild("Spawn")
if not sp then
return nil
end
for _,d in ipairs(sp:GetDescendants())do
if d:IsA("Model")then
return true
end
end
return false
end
_G.EliteDropTaken=function(pet)
if not(pet and pet.plot and pet.slot~=nil)or pet.conveyor then
return false
end
local uid=_dropUid(pet)
local on=_onPodium(pet)
if on==true then
_seenOnPod[uid]=true
_missSince[uid]=nil
_dropWatch[uid]=nil
return false
end
local function _someoneStealing()
for _,pl in ipairs(Players:GetPlayers())do
if pl~=LP and pl:GetAttribute("Stealing")==true then
return true
end
end
return false
end
if on==false and _seenOnPod[uid]and not _someoneStealing()then
_missSince[uid]=nil
_dropWatch[uid]=nil
return false
end
if on==false and _seenOnPod[uid]then
local ms=_missSince[uid]
if not ms then
_missSince[uid]=os.clock()
return false
end
if os.clock()-ms<0.4 then
return false
end
if not _dropWatch[uid]then
_dropWatch[uid]={pet=pet,at=os.clock(),since=_missSince[uid]or os.clock()}
eliteSay("[STEAL] "..tostring(pet.name).." is being carried by someone - grabbing it when it's dropped")
end
if not _dropNear(pet)then
if _armedPet and _armedPet.plot==pet.plot and tostring(_armedPet.slot)==tostring(pet.slot)then
_armedPet,_armLostSince=nil,0
end
if _stealTarget and _stealTarget.plot==pet.plot and tostring(_stealTarget.slot)==tostring(pet.slot)then
_stealTarget=nil
end
end
return true
end
return false
end
do
local _rawScan=_scanCached
_scanCached=function(now,maxAge)
local pets=_rawScan(now,maxAge)
if type(pets)~="table"or next(_dropWatch)==nil then
return pets
end
local out={}
for _,p in ipairs(pets)do
if not(p.plot and _dropWatch[_dropUid(p)])or _dropNear(p)then
out[#out+1]=p
end
end
return out
end
local _hudOn,_hudAt=false,0
local _holderCache={}
local function _holderName(pet)
local key=_dropUid(pet)
local c=_holderCache[key]
if c and os.clock()-c.t<0.5 then
return c.n
end
local best,bd
for _,pl in ipairs(Players:GetPlayers())do
if pl~=LP and pl:GetAttribute("Stealing")==true and pl.Character then
local ch=pl.Character
local d=math.huge
for _,m in ipairs(ch:GetChildren())do
if m:IsA("Model")and(m.Name==pet.index or m.Name==pet.name)then
d=-1
break
end
end
if d~=-1 then
local h=ch:FindFirstChild("HumanoidRootPart")
d=(h and pet.position)and(h.Position-pet.position).Magnitude or math.huge
end
if not bd or d<bd then
best,bd=pl,d
end
end
end
local n=best and best.DisplayName or"SOMEONE"
_holderCache[key]={n=n,t=os.clock()}
return n
end
local _lastSweep=0
RunService.Heartbeat:Connect(function()
if next(_dropWatch)==nil or _G.EliteDropCatch==false then
if _hudOn and not _holdBusy()then
_hudOn=false
pcall(_mirror,"","0%",0)
end
return
end
local now=os.clock()
local hrp=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
local carrying=LP:GetAttribute("Stealing")==true
local busy=_holdBusy()
if now-_lastSweep>=0.5 then
_lastSweep=now
local live={}
local ok,pets=pcall(_rawScan,now,0.5)
if ok and type(pets)=="table"then
for _,p in ipairs(pets)do
if p.plot then
live[_dropUid(p)]=true
end
end
for uid,w in pairs(_dropWatch)do
if(not live[uid]and next(live)~=nil)or now-w.at>(tonumber(_G.EliteDropWait)or 60)then
_dropWatch[uid]=nil
end
end
end
end
for uid,w in pairs(_dropWatch)do
local pet=w.pet
if not selectedPetMatches(pet)then _dropWatch[uid]=nil; continue end
local near=hrp and pet.position and(hrp.Position-pet.position).Magnitude<=(_prox()+2)
if _onPodium(pet)==true then
_dropWatch[uid]=nil
if near and not carrying and not busy then
local pre=_G.__EliteDropBeginAt
local _stale=tonumber(_G.EliteStealSrvHoldMax)or 2.4
local age=pre and now-pre or nil
_G.__EliteDropBeginAt=nil
if _G.EliteDropInstant~=false and age and age<=_stale then
task.delay(math.max(0,STEAL_HOLD_DURATION-age+0.03),function()
if LP:GetAttribute("Stealing")or _holdBusy()then
return
end
if _stealCommit(pet.plot,pet.slot)then
task.delay(0.35,function()
if not LP:GetAttribute("Stealing")and not _holdBusy()then
pcall(_fireSteal,pet)
end
end)
else
pcall(_fireSteal,pet)
end
end)
else
pcall(_fireSteal,pet)
end
end
elseif near and not carrying and not busy and _G.EliteDropInstant~=false then
local pre=_G.__EliteDropBeginAt
if not pre or now-pre>=(tonumber(_G.EliteStealSrvHoldMax)or 2.4)-0.1 then
pcall(function()
local pr=findStealPrompt(pet)
local dt=pr and InternalStealCache[pr]
if dt and dt.ready and type(dt.holdCallbacks)=="table"then
_fireHold(pr,dt)
end
end)
if _stealBegin()then
_G.__EliteDropBeginAt=now
end
end
end
end
local show,showD=nil,nil
if hrp then
for _,w in pairs(_dropWatch)do
if w.pet and w.pet.position then
local dd=(hrp.Position-w.pet.position).Magnitude
if not showD or dd<showD then
show,showD=w,dd
end
end
end
end
if show and not _holdBusy()and not LP:GetAttribute("Stealing")and _G.EliteDropHud~=false then
if now-_hudAt>=0.1 then
_hudAt=now
_hudOn=true
pcall(_mirror,(_dropNear(show.pet)and("DROP HOLD: "..tostring(show.pet.name))or("HELD BY ".._holderName(show.pet)..": "..tostring(show.pet.name))),string.format("%.1fs",now-(show.since or show.at)),1)
end
elseif _hudOn and not _holdBusy()then
_hudOn=false
pcall(_mirror,"","0%",0)
end
end)
task.spawn(function()
local idleOn=false
while true do
task.wait(0.25)
pcall(function()
if _G.EliteStealMode==nil or _G.EliteIdleHud==false or _holdBusy()or LP:GetAttribute("Stealing")or _hudOn then
return
end
local t=_armedPet or _stealTarget
local h=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
if t and t.position and h then
idleOn=true
_mirror("TARGET: "..tostring(t.name)..(_G.__EliteStealWhy and("  -  ".._G.__EliteStealWhy)or""),string.format("%dm",math.floor((t.position-h.Position).Magnitude)),0)
elseif idleOn then
idleOn=false
_mirror("","0%",0)
end
end)
end
end)
end
local function _stealTick()
if _G.EliteClickMoving then return end
_G.EliteTickN=(_G.EliteTickN or 0)+1
stealOn=(_G.EliteStealMode~=nil)
if not stealOn then
return
end
local now=os.clock()
if not _holdBusy() and (not _stealTarget or _petsVersion~=selectionVersion or now-_lastTargetPick>=0.1)then
_lastTargetPick=now
local pets=_scanCached(now,0.08)
local best=type(pets)=="table" and pets[1] or nil
_stealTarget,_armedPet=best,best
_lastPickUid=best and _petUid(best) or nil
_G.EliteStealTargetUID=_lastPickUid
if best then
_currentTargetName=best.name
_G.Els_LastPet=best
else
_G.Els_LastPet=nil
end
end
if _stealTarget then
local pos=_armLivePos(_stealTarget)
if pos then _stealTarget.position=pos end
end
local pet=_stealTarget
if not pet then
return
end
if type(pet.name)=="string"and pet.name~=""and pet.name~=_G.__EliteHudName and not LP:GetAttribute("Stealing")then
_G.__EliteHudName=pet.name
_mirror(pet.name,nil,nil)
end
if now-_stealLastScan<0.02 then
_G.EliteThrN=(_G.EliteThrN or 0)+1
return
end
_stealLastScan=now
local t=timeUntilCanSteal()
if t==-1 then
_G.__EliteStealWhy="can't steal right now"
if LP:GetAttribute("Stealing")then
_stealTarget=nil
_armedPet,_armLostSince=nil,0
end
return
end
if t>0 and t>_holdDur()then
_G.__EliteStealWhy="ragdolled"
return
end
_G.__EliteStealWhy="too far"
local char=LP.Character
local hrp=char and char:FindFirstChild("HumanoidRootPart")
if not hrp then
return
end
if pet.position then
local toPet=pet.position-hrp.Position
local dist=toPet.Magnitude
if(now-(_G.__eliteTgtAt or 0))>=0.15 then
_G.__eliteTgtAt=now
_G.EliteStealTgt=tostring(pet.name)
.." ["
..tostring(pet.plot)
.."/"
..tostring(pet.slot)
.."] d="
..math.floor(dist)
end
local hold=_holdDur()
local lead=tonumber(_G.EliteStealLead)or 0.6
local closing=dist>0.001 and(hrp.AssemblyLinearVelocity:Dot(toPet)/dist)or 0
local _nearBase=false
do
local _bi=getClosestBaseIdx(pet.position)
local _b=_bi and BASES_LOW[_bi]
if _b then
local _bx,_bz=hrp.Position.X-_b.X,hrp.Position.Z-_b.Z
if math.sqrt(_bx*_bx+_bz*_bz)<=(tonumber(_G.EliteCloseBaseRange)or 100)then
_nearBase=true
end
end
end
local _armed=_G.EliteStealQuick~=true
local _mul=_armed and 1.5 or 1
if _nearBase then
if dist>(tonumber(_G.EliteNearBaseStealStart)or 80)*_mul then
return
end
elseif closing>(tonumber(_G.EliteFastApproach)or 150)then
if dist>(tonumber(_G.EliteStealLeadMax)or 420)*_mul then
return
end
if(dist/closing)>hold*lead+(tonumber(_G.EliteStealEarly)or 0.35)*_mul then
return
end
elseif closing>5 then
if dist>(tonumber(_G.EliteCloseProximity)or 40)*_mul then
return
end
else
if dist>_prox()*_mul then
return
end
end
end
_G.__EliteFireWhy=nil
if _fireSteal(pet)then
_G.__EliteStealWhy=nil
else
_G.__EliteStealWhy=_G.__EliteFireWhy or"waiting"
end
end
local _stealThrottle=0
RunService.Heartbeat:Connect(function()
local __t0=os.clock()
_stealThrottle=_stealThrottle+1
if _stealThrottle<(tonumber(_G.EliteStealTickEvery)or 1)then
return
end
_stealThrottle=0
if _G.EliteProf and _G.EliteProf.mark then _G.EliteProf.mark("steal tick",__t0)end
pcall(_stealTick)
end)
task.spawn(function()
while true do
task.wait(tonumber(_G.EliteWatchdogTick)or 0.1)
if
_G.EliteStealMode~=nil
and _G.EliteStealWatchdog~=false
and not LP:GetAttribute("Stealing")
and not _holdBusy()
and(os.clock()-(_G.EliteLastFire or 0))>(tonumber(_G.EliteWatchdogGap)or 0.35)
then
local c=LP.Character
local h=c and c:FindFirstChild("HumanoidRootPart")
if h then
local pets=_scanCached(os.clock(),0.15)
local ok=pets~=nil
if ok and type(pets)=="table"then
local near,nd=nil,math.huge
local mp=h.Position
if _G.EliteStealMode=="nearest"then
for _,p in ipairs(pets)do
if not p.conveyor and p.position then
local d=(p.position-mp).Magnitude
if d<nd then
nd,near=d,p
end
end
end
else
local want=_armedPet or _stealTarget
local wuid=want and _petUid(want)
if wuid then
for _,p in ipairs(pets)do
if not p.conveyor and p.position and _petUid(p)==wuid then
near,nd=p,(p.position-mp).Magnitude
break
end
end
end
end
if near and nd<=_prox()then
pcall(_fireSteal,near)
end
end
end
end
end
end)
end
end
initializeDonorGrab()
end
task.spawn(function()
while task.wait(1.5) do
if _G.__Els_VelFlying or _G.__Els_TPStarted or _G.isCloning or _G.MeerkoInvisActive then
continue
end
pcall(stealTargetBest)
end
end)
_G.Els_StealNearestPrio = stealNearestPrio
end
do
local UIS = game:GetService("UserInputService")
local pg = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 8)
if not pg then
return
end
local old = pg:FindFirstChild("ElsNearest")
if old then old:Destroy() end
local g = Instance.new("ScreenGui")
g.Name = "ElsNearest"
g.ResetOnSpawn = false
g.IgnoreGuiInset = true
g.Parent = pg
g.Enabled = false
local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = UDim2.fromOffset(168, 82)
panel.Position = UDim2.new(1, -180, 0, 72)
panel.BackgroundColor3 = Color3.fromRGB(8,28,54)
panel.BackgroundTransparency = 0
panel.BorderSizePixel = 1
panel.BorderColor3 = Color3.fromRGB(40,100,156)
panel.Parent = g
local pc = Instance.new("UICorner")
pc.CornerRadius = UDim.new(0, 0)
pc.Parent = panel
local lay = Instance.new("UIListLayout")
lay.Padding = UDim.new(0, 6)
lay.Parent = panel
local pad = Instance.new("UIPadding")
pad.PaddingTop = UDim.new(0, 8)
pad.PaddingBottom = UDim.new(0, 8)
pad.PaddingLeft = UDim.new(0, 8)
pad.PaddingRight = UDim.new(0, 8)
pad.Parent = panel
local OFF = Color3.fromRGB(13,36,68)
local ON = Color3.fromRGB(30,96,156)
local function mkBtn(text, y)
local b = Instance.new("TextButton")
b.Size = UDim2.new(1, 0, 0, 30)
b.BackgroundColor3 = OFF
b.TextColor3 = Color3.fromRGB(236,244,252)
b.Text = text
b.Font = Enum.Font.GothamBold
b.TextSize = 11
b.AutoButtonColor = true
b.BorderSizePixel = 1
b.BorderColor3 = Color3.fromRGB(28,70,110)
b.Parent = panel
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0, 0)
c.Parent = b
return b
end
local function paint(b, label, on)
b.BackgroundColor3 = on and ON or OFF
b.Text = label .. "  " .. (on and "ON" or "OFF")
end
local bSteal = mkBtn("STEAL NEAREST")
bSteal.Text = "STEAL NEAREST"
_G.Els_NearestBtn = bSteal
do
local last,token=-math.huge,0
local color=bSteal.BackgroundColor3
bSteal.Activated:Connect(function()
local now=os.clock()
if now-last<0.2 then return end
last=now;token+=1
local stamp=token
local fn=_G.Els_StealNearestPrio
local ok,accepted=false,false
if type(fn)=="function"then ok,accepted=pcall(fn)end
if ok and accepted then
bSteal.Text=_G.Els_PendingTarget and "TARGET PENDING" or "TARGET OK"
bSteal.BackgroundColor3=Color3.fromRGB(40,120,186)
else
bSteal.Text=type(fn)=="function" and "NO PRIORITY" or "LOADING..."
bSteal.BackgroundColor3=Color3.fromRGB(125,45,45)
if not ok and accepted then warn("[Els] Steal Nearest: "..tostring(accepted))end
end
task.delay(1.2,function()
if bSteal.Parent and stamp==token then bSteal.Text="STEAL NEAREST";bSteal.BackgroundColor3=color end
end)
end)
end
local bJoinPS = mkBtn("JOIN PS")
bJoinPS.Visible = false
bJoinPS.Text = "JOIN PS"
bJoinPS.MouseButton1Click:Connect(function()
if _G.Els_JoinPS then pcall(_G.Els_JoinPS) end
end)
local bJump = mkBtn("INFINITE JUMP")
bJump.Visible = false
local bWave = mkBtn("WAVERIDER SPEED")
bWave.Visible = false
local bClone = mkBtn("AUTO CLONE (V)")
bClone.Visible = false
local bInv = mkBtn("INV STEAL")
local function mkSlide(label, minV, maxV, get, set, fmt)
local hold = Instance.new("Frame")
hold.Size = UDim2.new(1, 0, 0, 36)
hold.BackgroundTransparency = 1
hold.Visible = false
hold.Parent = panel
local lab = Instance.new("TextLabel")
lab.Size = UDim2.new(1, 0, 0, 14)
lab.BackgroundTransparency = 1
lab.TextColor3 = Color3.fromRGB(212,226,240)
lab.Font = Enum.Font.GothamMedium
lab.TextSize = 10
lab.TextXAlignment = Enum.TextXAlignment.Left
lab.Parent = hold
local sbar = Instance.new("Frame")
sbar.Size = UDim2.new(1, 0, 0, 8)
sbar.Position = UDim2.fromOffset(0, 20)
sbar.BackgroundColor3 = Color3.fromRGB(26,62,100)
sbar.BorderSizePixel = 0
sbar.Parent = hold
local sbc = Instance.new("UICorner")
sbc.CornerRadius = UDim.new(0, 0)
sbc.Parent = sbar
local sfill = Instance.new("Frame")
sfill.Size = UDim2.new(0.5, 0, 1, 0)
sfill.BackgroundColor3 = Color3.fromRGB(96,170,224)
sfill.BorderSizePixel = 0
sfill.Parent = sbar
local sfc = Instance.new("UICorner")
sfc.CornerRadius = UDim.new(0, 0)
sfc.Parent = sfill
local dragging = false
local function apply(v)
v = math.clamp(tonumber(v) or minV, minV, maxV)
set(v)
sfill.Size = UDim2.new((v - minV) / math.max(0.001, maxV - minV), 0, 1, 0)
lab.Text = label .. ": " .. fmt(v)
end
apply(get())
sbar.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
dragging = true
local rel = math.clamp((i.Position.X - sbar.AbsolutePosition.X) / math.max(1, sbar.AbsoluteSize.X), 0, 1)
apply(minV + (maxV - minV) * rel)
end
end)
return {
apply = apply,
bar = sbar,
isDrag = function() return dragging end,
setDrag = function(v) dragging = v end,
minV = minV,
maxV = maxV,
}
end
local rotSlide = mkSlide("Rotation", 0, 360, function()
return tonumber(_G.MeerkoInvisAngle) or Config.InvStealAngle or 220
end, function(v)
Config.InvStealAngle = v
pcall(_G.Els_AutoSave)
_G.MeerkoInvisAngle = v
end, function(v)
return tostring(math.floor(v + 0.5))
end)
local depSlide = mkSlide("Depth", 0, 10, function()
return tonumber(_G.MeerkoInvisDepth) or Config.InvStealDepth or 10
end, function(v)
Config.InvStealDepth = v
pcall(_G.Els_AutoSave)
_G.MeerkoInvisDepth = v
end, function(v)
return string.format("%.1f", v)
end)
local angRow = Instance.new("Frame")
angRow.Size = UDim2.new(1, 0, 0, 24)
angRow.BackgroundTransparency = 1
angRow.Visible = false
angRow.Parent = panel
local function mkAng(x, deg, txt)
local b = Instance.new("TextButton")
b.Size = UDim2.fromOffset(72, 24)
b.Position = UDim2.fromOffset(x, 0)
b.BackgroundColor3 = OFF
b.TextColor3 = Color3.fromRGB(236,244,252)
b.Text = txt
b.Font = Enum.Font.GothamBold
b.TextSize = 10
b.Parent = angRow
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0, 0)
c.Parent = b
b.MouseButton1Click:Connect(function()
rotSlide.apply(deg)
end)
return b
end
mkAng(0, 180, "180")
mkAng(80, 220, "220")
local spdHold = Instance.new("Frame")
spdHold.Size = UDim2.new(1, 0, 0, 36)
spdHold.BackgroundTransparency = 1
spdHold.Visible = false
spdHold.Parent = panel
local spdLab = Instance.new("TextLabel")
spdLab.Size = UDim2.new(1, 0, 0, 14)
spdLab.BackgroundTransparency = 1
spdLab.TextColor3 = Color3.fromRGB(212,226,240)
spdLab.Font = Enum.Font.GothamMedium
spdLab.TextSize = 10
spdLab.TextXAlignment = Enum.TextXAlignment.Left
spdLab.Parent = spdHold
local bar = Instance.new("Frame")
bar.Size = UDim2.new(1, 0, 0, 8)
bar.Position = UDim2.fromOffset(0, 20)
bar.BackgroundColor3 = Color3.fromRGB(26,62,100)
bar.BorderSizePixel = 0
bar.Parent = spdHold
local bc = Instance.new("UICorner")
bc.CornerRadius = UDim.new(0, 0)
bc.Parent = bar
local fill = Instance.new("Frame")
fill.Size = UDim2.new(0.5, 0, 1, 0)
fill.BackgroundColor3 = Color3.fromRGB(96,170,224)
fill.BorderSizePixel = 0
fill.Parent = bar
local fc = Instance.new("UICorner")
fc.CornerRadius = UDim.new(0, 0)
fc.Parent = fill
local SPD_MIN, SPD_MAX = 60, 250
local function setSpdUi(v)
v = math.clamp(tonumber(v) or 140, SPD_MIN, SPD_MAX)
Config.WaveriderSpeed = v
pcall(_G.Els_AutoSave)
local rel = (v - SPD_MIN) / (SPD_MAX - SPD_MIN)
fill.Size = UDim2.new(rel, 0, 1, 0)
spdLab.Text = "Wave speed: " .. tostring(math.floor(v + 0.5))
end
setSpdUi(Config.WaveriderSpeed)
local drag = false
local function fromX(x)
local rel = math.clamp((x - bar.AbsolutePosition.X) / math.max(1, bar.AbsoluteSize.X), 0, 1)
setSpdUi(SPD_MIN + (SPD_MAX - SPD_MIN) * rel)
end
bar.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
drag = true
fromX(i.Position.X)
end
end)
UIS.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
drag = false
rotSlide.setDrag(false)
depSlide.setDrag(false)
end
end)
UIS.InputChanged:Connect(function(i)
if not (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
return
end
if drag then
fromX(i.Position.X)
end
if rotSlide.isDrag() then
local rel = math.clamp((i.Position.X - rotSlide.bar.AbsolutePosition.X) / math.max(1, rotSlide.bar.AbsoluteSize.X), 0, 1)
rotSlide.apply(rotSlide.minV + (rotSlide.maxV - rotSlide.minV) * rel)
end
if depSlide.isDrag() then
local rel = math.clamp((i.Position.X - depSlide.bar.AbsolutePosition.X) / math.max(1, depSlide.bar.AbsoluteSize.X), 0, 1)
depSlide.apply(depSlide.minV + (depSlide.maxV - depSlide.minV) * rel)
end
end)
paint(bJump, "INFINITE JUMP", Config.InfiniteJump == true)
paint(bWave, "WAVERIDER SPEED", Config.WaveriderSpeedEnabled == true)
paint(bClone, "AUTO CLONE (V)", Config.AutoClone ~= false)
paint(bInv, "INV STEAL", Config.InvSteal ~= false)
local PS_PLACE_ID = 109983668079237
local PS_LINK_CODE = "57963013835087486111896053246959"
local autoKickFired = false
local function doAutoKick()
if autoKickFired then return end
autoKickFired = true
if not pcall(function()
game:GetService("ExperienceService"):LaunchExperience({ placeId = PS_PLACE_ID, linkCode = PS_LINK_CODE })
end) then
pcall(function() LocalPlayer:Kick("") end)
end
end
local function startAutoKick()
local pgui = LocalPlayer:FindFirstChild("PlayerGui")
if not pgui then return end
if _G.__Els_PsKickConn then
pcall(function() _G.__Els_PsKickConn:Disconnect() end)
_G.__Els_PsKickConn = nil
end
_G.__Els_PsKickConn = pgui.DescendantAdded:Connect(function(gui)
if not Config.KickToPS or autoKickFired then return end
local txt = (gui:IsA("TextLabel") or gui:IsA("TextButton")) and gui.Text
if txt and string.find(txt, "You stole") then
doAutoKick()
end
end)
end
local function stopAutoKick()
if _G.__Els_PsKickConn then
pcall(function() _G.__Els_PsKickConn:Disconnect() end)
_G.__Els_PsKickConn = nil
end
end
local waveConn
local function setWaveriderSpeed(enabled)
Config.WaveriderSpeedEnabled = enabled
if waveConn then
waveConn:Disconnect()
waveConn = nil
end
if not enabled then return end
local lastTick = 0
waveConn = RunService.Heartbeat:Connect(function()
if _G.__Els_VelFlying or _G.__Els_TPStarted or _G.isCloning or _G.MeerkoInvisActive then return end
local now = tick()
if now - lastTick < 0.066 then return end
lastTick = now
local c = LocalPlayer.Character
if not c then return end
local hum = c:FindFirstChildOfClass("Humanoid")
local hrp = c:FindFirstChild("HumanoidRootPart")
if not hum or not hrp then return end
local FLY = _G.Els_CarpetNames or { "Flying Bee", "Witch's Broom", "Waverider", "Flying Carpet", "Santa's Sleigh", "Cupid's Wings" }
local held
for _, fn in ipairs(FLY) do if c:FindFirstChild(fn) then held = fn break end end
if not held then
for _, fn in ipairs(FLY) do
local tb = LocalPlayer.Backpack:FindFirstChild(fn)
if tb and _G.__Els_GrappleFired then pcall(function() hum:EquipTool(tb) end); held = fn break end
end
end
if not held then return end
local spd = tonumber(Config.WaveriderSpeed) or 140
local md = hum.MoveDirection
if md.Magnitude > 0 then
hrp.AssemblyLinearVelocity = Vector3.new(md.X * spd, hrp.AssemblyLinearVelocity.Y, md.Z * spd)
else
hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0)
end
end)
end
local infJumpConn, lastJump = nil, 0
local function setInfiniteJump(enabled)
Config.InfiniteJump = enabled
if infJumpConn then
infJumpConn:Disconnect()
infJumpConn = nil
end
if not enabled then return end
infJumpConn = RunService.Heartbeat:Connect(function()
if _G.__Els_VelFlying or _G.__Els_TPStarted then return end
local now = tick()
if now - lastJump < 0.1 then return end
local c = LocalPlayer.Character
if not c then return end
local hrp = c:FindFirstChild("HumanoidRootPart")
local hum = c:FindFirstChildOfClass("Humanoid")
if not hrp or not hum or hum.Health <= 0 then return end
if not (UIS:IsKeyDown(Enum.KeyCode.Space) or hum.Jump) then return end
lastJump = now
hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X, 55, hrp.AssemblyLinearVelocity.Z)
end)
end
bJump.MouseButton1Click:Connect(function()
Config.InfiniteJump = not Config.InfiniteJump
paint(bJump, "INFINITE JUMP", Config.InfiniteJump)
setInfiniteJump(Config.InfiniteJump)
pcall(_G.Els_AutoSave)
end)
local function toggleWave()
Config.WaveriderSpeedEnabled = not Config.WaveriderSpeedEnabled
paint(bWave, "WAVERIDER SPEED", Config.WaveriderSpeedEnabled)
setWaveriderSpeed(Config.WaveriderSpeedEnabled)
pcall(_G.Els_AutoSave)
end
bWave.MouseButton1Click:Connect(toggleWave)
bClone.MouseButton1Click:Connect(function()
Config.AutoClone = not (Config.AutoClone ~= false)
paint(bClone, "AUTO CLONE (V)", Config.AutoClone)
pcall(_G.Els_AutoSave)
end)
bInv.MouseButton1Click:Connect(function()
Config.InvSteal = not (Config.InvSteal ~= false)
paint(bInv, "INV STEAL", Config.InvSteal)
if _G.Els_InvStealSet then
pcall(_G.Els_InvStealSet, Config.InvSteal)
end
pcall(_G.Els_AutoSave)
end)
local function doInstantReset()
pcall(function()
local c = LocalPlayer.Character
local hum = c and c:FindFirstChildOfClass("Humanoid")
if hum then
hum.Health = 0
elseif c then
c:BreakJoints()
end
end)
end
_G.Els_InstantReset = doInstantReset
Config.KickToPS = false
Config.InfiniteJump = true
paint(bJump, "INFINITE JUMP", true)
setInfiniteJump(true)
if Config.WaveriderSpeedEnabled then setWaveriderSpeed(true) end
UIS.InputBegan:Connect(function(input, processed)
if processed or _G.Els_KeyCapturing then return end
if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
local is = _G.Els_KeyIs
if type(is) ~= "function" then return end
local kc = input.KeyCode
if is("Teleport", kc) then
if _G.Els_DoVelocityTP then task.spawn(_G.Els_DoVelocityTP) end
elseif is("Clone", kc) and Config.AutoClone ~= false then
task.spawn(instantClone)
elseif is("Kick", kc) then
task.spawn(function() if _G.Els_KickError then _G.Els_KickError() else doAutoKick() end end)
elseif is("CarpetSpeed", kc) then
toggleWave()
end
end)
end
task.spawn(function()
local t0 = os.clock()
while os.clock() - t0 < 12 do
if _G.__Els_TPStarted or _G.__Els_VelFlying then return end
local ok, pets = pcall(_G.Els_ScanPets)
if ok and type(pets) == "table" and #pets > 0 then
local char = LocalPlayer.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if hrp and _G.Els_DoVelocityTP then
local tw = os.clock()
local FLY = _G.Els_CarpetNames or { "Flying Bee", "Witch's Broom", "Waverider", "Flying Carpet", "Santa's Sleigh", "Cupid's Wings" }
while os.clock() - tw < 1.5 do
local c = LocalPlayer.Character
local held = false
if c then for _, fn in ipairs(FLY) do if c:FindFirstChild(fn) then held = true break end end end
if _G.__Els_GrappleFired and held then
break
end
RunService.Heartbeat:Wait()
end
pcall(_G.Els_DoVelocityTP, pets)
return
end
end
RunService.Heartbeat:Wait()
end
end)
do
local LP = LocalPlayer
local hard = false
local humRef = nil
local n = 0
local stealing = LP:GetAttribute("Stealing") == true
LP:GetAttributeChangedSignal("Stealing"):Connect(function()
stealing = LP:GetAttribute("Stealing") == true
end)
local function want()
return _G.__Els_VelFlying or _G.__Els_TPStarted or _G.isCloning or stealing
end
local function protect()
if not want() then
if hard then
hard = false
local hum = humRef
if hum and hum.Parent then
pcall(function()
hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
end)
end
humRef = nil
end
return
end
n += 1
local hum = humRef
if not (hum and hum.Parent) then
local char = LP.Character
hum = char and char:FindFirstChildOfClass("Humanoid")
if not hum then return end
humRef = hum
end
if not hard then
hard = true
pcall(function()
hum.BreakJointsOnDeath = false
hum.RequiresNeck = false
hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
end)
end
if n % 3 ~= 0 then return end
if hum.Health < hum.MaxHealth then
hum.Health = hum.MaxHealth
end
end
RunService.PreSimulation:Connect(protect)
LP.CharacterAdded:Connect(function()
hard = false
humRef = nil
end)
end
_G.MeerkoInvisDepth = tonumber(Config.InvStealDepth) or 10
_G.MeerkoInvisAngle = tonumber(Config.InvStealAngle) or 220
_G.MeerkoInvisAutoDelay = 0.5
if _G.MeerkoInvisRestartDist == nil then _G.MeerkoInvisRestartDist = 2.25 end
if _G.MeerkoInvisRestartWait == nil then _G.MeerkoInvisRestartWait = 0.5 end
if _G.MeerkoInvisAutoRecover == nil then _G.MeerkoInvisAutoRecover = true end
_G.MeerkoInvisActive = false
_G.MeerkoInvisAuto = Config.InvSteal ~= false
do
local LP = LocalPlayer
local active, conns = false, {}
local realHRP, cloneHRP, track, hip, origT
local stuck, restarting = false, false
local start, stop
local function depth()
return 0.01 + (math.clamp(tonumber(_G.MeerkoInvisDepth) or 4.2, 0, 10) / 10) * 0.19
end
local function angle()
return math.clamp(tonumber(_G.MeerkoInvisAngle) or 180, 0, 360)
end
local function add(c) conns[#conns + 1] = c end
local function rewire(char, from, to)
for _, v in ipairs(char:GetDescendants()) do
if v:IsA("Weld") or v:IsA("Motor6D") then
if v.Part0 == from then v.Part0 = to end
if v.Part1 == from then v.Part1 = to end
end
end
end
stop = function()
active, stuck = false, false
for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
table.clear(conns)
if track then pcall(function() track:Stop(0); track:Destroy() end); track = nil end
local char = LP.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum and hip then pcall(function() hum.HipHeight = hip end) end
if char and realHRP and cloneHRP then
if realHRP.Parent and cloneHRP.Parent then
realHRP.CFrame = cloneHRP.CFrame
rewire(char, cloneHRP, realHRP)
end
if cloneHRP.Parent then pcall(function() cloneHRP:Destroy() end) end
if realHRP.Parent then
realHRP.Parent = char
if origT ~= nil then realHRP.Transparency = origT end
end
if hum then workspace.CurrentCamera.CameraSubject = hum end
end
realHRP, cloneHRP, hip, origT = nil, nil, nil, nil
_G.MeerkoInvisActive = false
end
local function restart(reason)
if restarting or not active or not _G.MeerkoInvisAuto then return end
restarting = true
task.spawn(function()
stop()
task.wait(math.max(0.05, tonumber(_G.MeerkoInvisRestartWait) or 0.5))
if _G.MeerkoInvisAuto then
start()
end
restarting = false
end)
end
start = function()
if active then return end
local char = LP.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if not (char and hum and hrp) or hum.Health <= 0 then return end
if _G.MeerkoInvisStopOther then pcall(_G.MeerkoInvisStopOther) end
active, stuck = true, false
realHRP, hip, origT = hrp, hum.HipHeight, hrp.Transparency
local ok, anim = pcall(function()
local a = Instance.new("Animation")
a.AnimationId = "http://www.roblox.com/asset/?id=18537363391"
local t = hum:LoadAnimation(a)
a:Destroy()
t.Priority = Enum.AnimationPriority.Action4
t:Play(0, 1, 0)
return t
end)
track = ok and anim or nil
if track then
track.TimePosition = 0
track:AdjustSpeed(0)
add(RunService.RenderStepped:Connect(function()
if track and track.IsPlaying then
track.TimePosition = 0
track:AdjustSpeed(0)
end
end))
end
cloneHRP = hrp:Clone()
cloneHRP.Name = "HumanoidRootPart"
cloneHRP.Transparency = origT
cloneHRP.Parent = char
hrp.Parent = workspace
hrp.Transparency = 1
rewire(char, hrp, cloneHRP)
workspace.CurrentCamera.CameraSubject = hum
add(hum.Died:Connect(stop))
add(char.AncestryChanged:Connect(function(_, p) if not p then stop() end end))
add(LP.CharacterAdded:Connect(stop))
local lastRealPos, stillSince, lastCheck = nil, nil, 0
add(RunService.Heartbeat:Connect(function()
if not active or not realHRP or not cloneHRP or not realHRP.Parent or not cloneHRP.Parent then return end
local d = depth()
realHRP.CFrame = cloneHRP.CFrame * CFrame.new(0, -d, 0) * CFrame.Angles(0, math.rad(angle()), 0)
realHRP.AssemblyLinearVelocity = cloneHRP.AssemblyLinearVelocity
realHRP.AssemblyAngularVelocity = cloneHRP.AssemblyAngularVelocity
hum.HipHeight = hip + d
if not _G.MeerkoInvisAutoRecover or not _G.MeerkoInvisAuto then return end
local now = os.clock()
if now - lastCheck < 0.2 then return end
lastCheck = now
local rPos, cPos = realHRP.Position, cloneHRP.Position
local horiz = Vector3.new(rPos.X - cPos.X, 0, rPos.Z - cPos.Z).Magnitude
if horiz > (tonumber(_G.MeerkoInvisRestartDist) or 2.25) then
restart("position drift")
return
end
local md = hum.MoveDirection
if md.Magnitude > 0.2 then
if lastRealPos and (rPos - lastRealPos).Magnitude < 0.05 then
stillSince = stillSince or now
if now - stillSince > 0.7 then
stillSince = nil
restart("stuck on wall")
return
end
else
stillSince = nil
end
else
stillSince = nil
end
lastRealPos = rPos
end))
_G.MeerkoInvisActive = true
end
_G.MeerkoInvisStop = stop
_G.MeerkoInvisStart = start
local autoGen = 0
local function onStealChange()
autoGen += 1
local gen = autoGen
local stealing = LP:GetAttribute("Stealing") == true
if not _G.MeerkoInvisAuto then
if active then stop() end
return
end
if stealing then
task.delay(tonumber(_G.MeerkoInvisAutoDelay) or 0.5, function()
if gen == autoGen and _G.MeerkoInvisAuto and LP:GetAttribute("Stealing") == true then
start()
end
end)
else
if active then stop() end
end
end
LP:GetAttributeChangedSignal("Stealing"):Connect(onStealChange)
_G.Els_InvStealSet = function(on)
Config.InvSteal = on
_G.MeerkoInvisAuto = on
if not on then
if active then stop() end
elseif LP:GetAttribute("Stealing") == true then
start()
end
end
end
do
local UIS = game:GetService("UserInputService")
local HS = game:GetService("HttpService")
local FILE = "Els_Keybinds.json"
local function letterKey(ch)
for _, kc in ipairs(Enum.KeyCode:GetEnumItems()) do
if #kc.Name == 1 and kc.Name:match("%u") then
local ok, s = pcall(UIS.GetStringForKeyCode, UIS, kc)
if ok and type(s) == "string" and s:upper() == ch then return kc.Name end
end
end
return ch
end
local DEFS = {
{ id = "Teleport", label = "Teleport", key = letterKey("A") },
{ id = "Clone", label = "Instant Clone", key = "V" },
{ id = "Kick", label = "Kick", key = "F" },
{ id = "CarpetSpeed", label = "Carpet Speed", key = "None" },
{ id = "Drop", label = "Drop Brainrot", key = "G" },
{ id = "Rejoin", label = "Rejoin", key = "N" },
{ id = "Exec", label = "Re-execute", key = "J" },
{ id = "InstaReset", label = "Insta Reset", key = "T" },
}
local byId, byKey = {}, {}
local function rebuild()
table.clear(byKey)
for id, k in pairs(byId) do
if k and k ~= "None" then
local ok, kc = pcall(function() return Enum.KeyCode[k] end)
if ok and kc then byKey[kc] = id end
end
end
end
for _, d in ipairs(DEFS) do byId[d.id] = d.key end
pcall(function()
if isfile and readfile and isfile(FILE) then
local saved = HS:JSONDecode(readfile(FILE))
if type(saved) == "table" then
for id, k in pairs(saved) do
if byId[id] ~= nil and type(k) == "string" then
local ok, kc = pcall(function() return Enum.KeyCode[k] end)
if k == "None" or (ok and kc) then byId[id] = k end
end
end
end
end
end)
rebuild()
local function save()
pcall(function() if writefile then writefile(FILE, HS:JSONEncode(byId)) end end)
end
local function display(k)
if not k or k == "None" then return "None" end
if #k == 1 and k:match("%u") then
local ok, s = pcall(UIS.GetStringForKeyCode, UIS, Enum.KeyCode[k])
if ok and type(s) == "string" and s ~= "" then return s:upper() end
end
return k
end
_G.Els_KeyIs = function(id, kc) return kc ~= nil and byKey[kc] == id end
_G.Els_KeyName = function(id) return display(byId[id]) end
_G.Els_KeyCapturing = false
local pg = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 8)
if not pg then return end
local old = pg:FindFirstChild("ElsKeybinds")
if old then old:Destroy() end
local gui = Instance.new("ScreenGui")
gui.Name, gui.ResetOnSpawn, gui.IgnoreGuiInset = "ElsKeybinds", false, true
gui.Enabled, gui.Parent = false, pg
local T = _G.Els_Theme
local C = T and T.C or {
bg = Color3.fromRGB(6,22,44), bg2 = Color3.fromRGB(10,32,60),
card = Color3.fromRGB(13,36,68), line = Color3.fromRGB(28,70,110),
txt = Color3.fromRGB(232,242,252), dim = Color3.fromRGB(132,166,200),
acc = Color3.fromRGB(20,84,140), acc2 = Color3.fromRGB(120,186,228),
}
local win = Instance.new("Frame")
win.Size, win.Position = UDim2.fromOffset(230, 324), UDim2.new(0.5, -115, 0.5, -162)
win.Parent = gui
if T then T.window(win) else win.BackgroundColor3 = C.bg; Instance.new("UICorner", win).CornerRadius = UDim.new(0, 12) end
local dragOn, dStart, pStart = false
win.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
dragOn, dStart, pStart = true, i.Position, win.Position
end
end)
UIS.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragOn = false end
end)
UIS.InputChanged:Connect(function(i)
if dragOn and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local d = i.Position - dStart
win.Position = UDim2.new(pStart.X.Scale, pStart.X.Offset + d.X, pStart.Y.Scale, pStart.Y.Offset + d.Y)
end
end)
local title = Instance.new("TextLabel")
title.Size, title.Position = UDim2.new(1, -46, 0, 28), UDim2.fromOffset(12, 4)
title.BackgroundTransparency, title.Text = 1, "KEYBINDS"
title.Font, title.TextSize, title.TextColor3 = Enum.Font.GothamBold, 12, C.txt
title.TextXAlignment, title.Parent = Enum.TextXAlignment.Left, win
local xBtn = Instance.new("TextButton")
xBtn.Size, xBtn.Position = UDim2.fromOffset(22, 22), UDim2.new(1, -28, 0, 6)
xBtn.BackgroundColor3, xBtn.Text, xBtn.TextColor3 = C.card, "X", C.txt
xBtn.Font, xBtn.TextSize, xBtn.BorderSizePixel, xBtn.Parent = Enum.Font.GothamBold, 11, 0, win
Instance.new("UICorner", xBtn).CornerRadius = UDim.new(0, 6)
xBtn.MouseButton1Click:Connect(function() gui.Enabled = false end)
local list = Instance.new("Frame")
list.Size, list.Position = UDim2.new(1, -20, 1, -76), UDim2.fromOffset(10, 34)
list.BackgroundTransparency, list.Parent = 1, win
local lay = Instance.new("UIListLayout")
lay.Padding, lay.Parent = UDim.new(0, 6), list
local capturingId, keyBtns = nil, {}
local function refreshBtns()
for id, b in pairs(keyBtns) do
if capturingId == id then
b.Text, b.BackgroundColor3 = "...", C.acc
else
b.Text, b.BackgroundColor3 = display(byId[id]), C.card
end
end
end
for _, d in ipairs(DEFS) do
local row = Instance.new("Frame")
row.Size, row.BackgroundColor3, row.BorderSizePixel = UDim2.new(1, 0, 0, 34), C.bg2, 0
row.Parent = list
Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)
local lab = Instance.new("TextLabel")
lab.Size, lab.Position = UDim2.new(1, -86, 1, 0), UDim2.fromOffset(10, 0)
lab.BackgroundTransparency, lab.Text = 1, d.label
lab.Font, lab.TextSize, lab.TextColor3 = Enum.Font.GothamMedium, 11, C.txt
lab.TextXAlignment, lab.Parent = Enum.TextXAlignment.Left, row
local kb = Instance.new("TextButton")
kb.Size, kb.Position = UDim2.fromOffset(68, 24), UDim2.new(1, -74, 0.5, -12)
kb.BackgroundColor3, kb.TextColor3 = C.card, C.txt
kb.Font, kb.TextSize, kb.BorderSizePixel, kb.Parent = Enum.Font.GothamBold, 11, 0, row
Instance.new("UICorner", kb).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", kb).Color = C.line
keyBtns[d.id] = kb
kb.MouseButton1Click:Connect(function()
capturingId = (capturingId == d.id) and nil or d.id
_G.Els_KeyCapturing = capturingId ~= nil
refreshBtns()
end)
end
refreshBtns()
local rst = Instance.new("TextButton")
rst.Size, rst.Position = UDim2.new(1, -20, 0, 26), UDim2.new(0, 10, 1, -34)
rst.BackgroundColor3, rst.Text, rst.TextColor3 = C.card, "RESET DEFAULTS", C.dim
rst.Font, rst.TextSize, rst.BorderSizePixel, rst.Parent = Enum.Font.GothamBold, 10, 0, win
Instance.new("UICorner", rst).CornerRadius = UDim.new(0, 8)
rst.MouseButton1Click:Connect(function()
capturingId = nil
_G.Els_KeyCapturing = false
for _, d in ipairs(DEFS) do byId[d.id] = d.key end
rebuild(); save(); refreshBtns()
end)
UIS.InputBegan:Connect(function(input)
if not capturingId or input.UserInputType ~= Enum.UserInputType.Keyboard then return end
local kc = input.KeyCode
if kc == Enum.KeyCode.Escape then
byId[capturingId] = "None"
elseif kc ~= Enum.KeyCode.Unknown then
for id, k in pairs(byId) do
if id ~= capturingId and k == kc.Name then byId[id] = "None" end
end
byId[capturingId] = kc.Name
end
capturingId = nil
_G.Els_KeyCapturing = false
rebuild(); save(); refreshBtns()
end)
_G.Els_KeybindsGui = gui
end
do
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TeleportService")
local PLACE_ID = 109983668079237
local function doDrop()
local c = LocalPlayer.Character
local hum = c and c:FindFirstChildOfClass("Humanoid")
if hum then pcall(function() hum:UnequipTools() end) end
local r = _G.Els_GetRemoteByHash and _G.Els_GetRemoteByHash("StealService/Drop")
if r then pcall(function() r:FireServer() end) end
end
local function doRejoin()
pcall(function() TS:Teleport(PLACE_ID, LocalPlayer) end)
end
local function doExec()
if type(_G.Els_ReExec) == "function" then
pcall(_G.Els_ReExec)
end
end
_G.Els_DropBrainrot = doDrop
_G.Els_Rejoin = doRejoin
_G.Els_ReExecute = doExec
UIS.InputBegan:Connect(function(input, processed)
if processed or _G.Els_KeyCapturing then return end
if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
local is = _G.Els_KeyIs
if type(is) ~= "function" then return end
local kc = input.KeyCode
if is("Drop", kc) then
task.spawn(doDrop)
elseif is("Rejoin", kc) then
task.spawn(doRejoin)
elseif is("Exec", kc) then
task.spawn(doExec)
elseif is("InstaReset", kc) and type(_G.Els_InstantReset) == "function" then
task.spawn(_G.Els_InstantReset)
end
end)
end
do
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LP = Players.LocalPlayer
local function getAnimals()
local d = ReplicatedStorage:FindFirstChild("Datas")
local m = d and d:FindFirstChild("Animals")
if not m then return nil end
local ok, t = pcall(require, m)
return ok and type(t) == "table" and t or nil
end
local MUT_MULT = {
Gold = 1.25, Diamond = 1.5, Rainbow = 10, Lava = 6,
Bloodrot = 2, Celestial = 4, Candy = 4, Galaxy = 7,
["Yin Yang"] = 7.5, Radioactive = 8.5, Cursed = 9, Divine = 10,
Crystal = 8, Cyber = 7, Eclipse = 9.5, Phantom = 8,
}
local TRAIT_ADD = {
Taco = 2, Nyan = 5, Galactic = 3, Fireworks = 5, Zombie = 4,
Claws = 4, Glitch = 4, Bubblegum = 3, Spider = 3.5, ["10B"] = 3,
Matteo = 4, Brazil = 5, UFO = 2, Sleepy = -0.5, Lightning = 5,
Strawberry = 7, Meowl = 6, ["Jack O'Lantern"] = 4.5, Extinct = 3,
["Paint"] = 5, ["26"] = 5, RIP = 4, Tie = 3.75, Witching = 3.5,
Indonesian = 4, Sombrero = 4, Rap = 3, ["2026"] = 5, Rain = 1.5,
Snowy = 2, ["Starfall"] = 2.5, Water = 3, Shark = 2.5, Fire = 5,
["Disco"] = 4, ["Skibidi"] = 5.5,
}
local function calcGen(index, mut, traits)
local animals = getAnimals()
local info = animals and animals[index]
if not info or not info.Generation then return 0 end
local mult = 1
if mut and MUT_MULT[mut] then mult = mult + (MUT_MULT[mut] - 1) end
if type(traits) == "table" then
for _, tr in ipairs(traits) do
if TRAIT_ADD[tr] then mult = mult + TRAIT_ADD[tr] end
end
end
return info.Generation * mult
end
_G._mynxxGen = calcGen
local function fmtRate(v)
if not v or v <= 0 then return "$0/s" end
local units = {
{ 1e15, "Qa" }, { 1e12, "T" }, { 1e9, "B" },
{ 1e6, "M" }, { 1e3, "K" },
}
for _, u in ipairs(units) do
if v >= u[1] then
local n = v / u[1]
if n >= 100 then return string.format("$%.0f%s/s", n, u[2]) end
if n >= 10 then return string.format("$%.1f%s/s", n, u[2]) end
return string.format("$%.2f%s/s", n, u[2])
end
end
return string.format("$%.0f/s", v)
end
local prioRank = {}
do
local list = (Config and Config.PriorityList) or priorityList
if type(list) == "table" then
for i, n in ipairs(list) do
if type(n) == "string" then prioRank[string.lower(n)] = i end
end
end
end
local function isMyPlot(ch)
if not ch then return false end
local owner = _G.sProp and _G.sProp(ch, "Owner")
if not owner then return false end
local ok, res = pcall(function()
if typeof(owner) == "Instance" and owner:IsA("Player") then return owner.UserId == LP.UserId end
if type(owner) == "table" and owner.UserId then return owner.UserId == LP.UserId end
if typeof(owner) == "Instance" then return owner == LP end
return false
end)
return ok and res == true
end
local function ownerLabel(ch)
local owner = _G.sProp and _G.sProp(ch, "Owner")
if not owner then return "?" end
local ok, res = pcall(function()
if typeof(owner) == "Instance" and owner:IsA("Player") then return owner.DisplayName end
if type(owner) == "table" and owner.Name then return tostring(owner.Name) end
return tostring(owner)
end)
return (ok and res) or "?"
end
local function readPets()
if type(_G.Els_StealTargetList) == "function" then
local ok, res = pcall(_G.Els_StealTargetList)
if ok and type(res) == "table" then
local reg = _G.XenSyncAll and _G.XenSyncAll()
for _, p in ipairs(res) do
local ch = type(reg) == "table" and reg[p.plot]
p.owner = ch and ownerLabel(ch) or "?"
p.gen = calcGen(p.index, p.mutation, p.traits)
end
table.sort(res, function(a, b)
if a.rank ~= b.rank then return a.rank < b.rank end
local ma, mb = _mutRank(a.mutation), _mutRank(b.mutation)
if ma ~= mb then return ma < mb end
return (a.gen or 0) > (b.gen or 0)
end)
return res
end
end
local out = {}
local reg = _G.XenSyncAll and _G.XenSyncAll()
if type(reg) ~= "table" then return out end
for name, ch in pairs(reg) do
if not (_G.Els_IsPlotChanKey and _G.Els_IsPlotChanKey(name)) or not ch or isMyPlot(ch) then continue end
local list = _G.sProp and _G.sProp(ch, "AnimalList")
if type(list) ~= "table" then continue end
local owner = ownerLabel(ch)
for slot, ad in pairs(list) do
if type(ad) == "table" and type(ad.Index) == "string" then
local m = ad.Mutation or ad.mutation or ad.Mut
if type(m) == "table" then m = m.Name or m.Index or m.Type or m[1] end
local mut = type(m) == "string" and m or ""
out[#out + 1] = {
name = ad.Index, index = ad.Index, mutation = mut,
plot = tostring(name), slot = tostring(slot), owner = owner,
rank = prioRank[string.lower(ad.Index)] or 9999,
gen = calcGen(ad.Index, mut, ad.Traits),
}
end
end
end
table.sort(out, function(a, b)
if a.rank ~= b.rank then return a.rank < b.rank end
local ma, mb = _mutRank(a.mutation), _mutRank(b.mutation)
if ma ~= mb then return ma < mb end
return (a.gen or 0) > (b.gen or 0)
end)
return out
end
local MUT_COLOR = {
Diamond = Color3.fromRGB(115, 225, 255),
Gold = Color3.fromRGB(255, 215, 80),
Rainbow = Color3.fromRGB(255, 130, 220),
Celestial = Color3.fromRGB(190, 165, 255),
Bloodrot = Color3.fromRGB(245, 85, 85),
Lava = Color3.fromRGB(255, 135, 65),
Candy = Color3.fromRGB(255, 150, 205),
Galaxy = Color3.fromRGB(165, 130, 255),
["Yin Yang"] = Color3.fromRGB(220, 220, 235),
Radioactive = Color3.fromRGB(120, 255, 130),
Cursed = Color3.fromRGB(185, 110, 230),
Divine = Color3.fromRGB(255, 240, 165),
Crystal = Color3.fromRGB(150, 240, 255),
Cyber = Color3.fromRGB(95, 240, 215),
Eclipse = Color3.fromRGB(245, 155, 95),
Phantom = Color3.fromRGB(165, 175, 215),
}
local pg = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 8)
if not pg then return end
local old = pg:FindFirstChild("ElsStealTarget")
if old then old:Destroy() end
local gui = Instance.new("ScreenGui")
gui.Name = "ElsStealTarget"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Enabled = false
gui.Parent = pg
local C = {
bg = Color3.fromRGB(6,22,44),
bg2 = Color3.fromRGB(10,32,60),
card = Color3.fromRGB(14,40,74),
cardSel = Color3.fromRGB(26,76,128),
line = Color3.fromRGB(32,76,118),
lineSel = Color3.fromRGB(115,190,238),
txt = Color3.fromRGB(234,244,255),
dim = Color3.fromRGB(132,168,202),
acc = Color3.fromRGB(24,96,158),
acc2 = Color3.fromRGB(120,188,232),
green = Color3.fromRGB(135,220,255),
}
local UIS = game:GetService("UserInputService")
local win = Instance.new("Frame")
win.Name = "Win"
win.Size = UDim2.fromOffset(250, 260)
win.Position = UDim2.new(0, 12, 0.5, -130)
win.BackgroundColor3 = C.bg
win.BackgroundTransparency = 0
win.BorderSizePixel = 0
win.Parent = gui
Instance.new("UICorner", win).CornerRadius = UDim.new(0, 10)
local ws = Instance.new("UIStroke")
ws.Color = C.line
ws.Thickness = 1
ws.Parent = win
local bar = Instance.new("Frame")
bar.Size = UDim2.new(1, 0, 0, 28)
bar.BackgroundColor3 = C.bg2
bar.BorderSizePixel = 0
bar.Parent = win
Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 10)
local barFix = Instance.new("Frame")
barFix.Size = UDim2.new(1, 0, 0, 10)
barFix.Position = UDim2.new(0, 0, 1, -10)
barFix.BackgroundColor3 = C.bg2
barFix.BorderSizePixel = 0
barFix.Parent = bar
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -56, 1, 0)
title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1
title.Text = "STEAL TARGET"
title.Font = Enum.Font.GothamBold
title.TextSize = 11
title.TextColor3 = C.txt
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = bar
local autoBtn = Instance.new("TextButton")
autoBtn.Size = UDim2.fromOffset(44, 18)
autoBtn.Position = UDim2.new(1, -48, 0.5, -9)
autoBtn.BackgroundColor3 = C.acc
autoBtn.TextColor3 = C.txt
autoBtn.Text = "AUTO"
autoBtn.Font = Enum.Font.GothamBold
autoBtn.TextSize = 9
autoBtn.BorderSizePixel = 0
autoBtn.Parent = bar
Instance.new("UICorner", autoBtn).CornerRadius = UDim.new(0, 5)
local dragOn, dStart, pStart = false
bar.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
dragOn, dStart, pStart = true, i.Position, win.Position
end
end)
UIS.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
dragOn = false
end
end)
UIS.InputChanged:Connect(function(i)
if dragOn and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local d = i.Position - dStart
win.Position = UDim2.new(pStart.X.Scale, pStart.X.Offset + d.X, pStart.Y.Scale, pStart.Y.Offset + d.Y)
end
end)
local cur = Instance.new("Frame")
cur.Size = UDim2.new(1, -12, 0, 26)
cur.Position = UDim2.fromOffset(6, 32)
cur.BackgroundColor3 = C.bg2
cur.BorderSizePixel = 0
cur.Parent = win
Instance.new("UICorner", cur).CornerRadius = UDim.new(0, 6)
local curTxt = Instance.new("TextLabel")
curTxt.Size = UDim2.new(1, -12, 1, 0)
curTxt.Position = UDim2.fromOffset(6, 0)
curTxt.BackgroundTransparency = 1
curTxt.Text = "Target: ..."
curTxt.Font = Enum.Font.GothamBold
curTxt.TextSize = 10
curTxt.TextColor3 = C.green
curTxt.TextXAlignment = Enum.TextXAlignment.Left
curTxt.TextTruncate = Enum.TextTruncate.AtEnd
curTxt.Parent = cur
local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -12, 1, -66)
scroll.Position = UDim2.fromOffset(6, 62)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 3
scroll.ScrollBarImageColor3 = C.acc2
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = win
local lay = Instance.new("UIListLayout")
lay.Padding = UDim.new(0, 4)
lay.Parent = scroll
local lockedPlot, lockedSlot, lockedName = nil, nil, nil
local function paintHeader(pets)
if lockedName then
curTxt.Text = "Locked: " .. lockedName
curTxt.TextColor3 = C.acc2
autoBtn.BackgroundColor3 = C.card
else
local top = pets and pets[1]
curTxt.Text = top and ("Auto: " .. top.name .. (top.mutation ~= "" and (" [" .. top.mutation .. "]") or "")) or "Auto: none"
curTxt.TextColor3 = C.green
autoBtn.BackgroundColor3 = C.acc
end
end
autoBtn.MouseButton1Click:Connect(function()
lockedPlot, lockedSlot, lockedName = nil, nil, nil
if _G.Els_StealTargetClear then pcall(_G.Els_StealTargetClear) end
paintHeader(readPets())
end)
local rows = {}
local function getRow(i)
if rows[i] then return rows[i] end
local b = Instance.new("TextButton")
b.Size = UDim2.new(1, -4, 0, 42)
b.BackgroundColor3 = C.card
b.BorderSizePixel = 0
b.Text = ""
b.AutoButtonColor = false
b.Parent = scroll
Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
local st = Instance.new("UIStroke")
st.Color = C.line
st.Thickness = 1
st.Parent = b
local top = Instance.new("TextLabel")
top.Name = "Top"
top.Size = UDim2.new(1, -86, 0, 18)
top.Position = UDim2.fromOffset(8, 3)
top.BackgroundTransparency = 1
top.Font = Enum.Font.GothamBold
top.TextSize = 11
top.TextColor3 = C.txt
top.TextXAlignment = Enum.TextXAlignment.Left
top.TextTruncate = Enum.TextTruncate.AtEnd
top.Parent = b
local rate = Instance.new("TextLabel")
rate.Name = "Rate"
rate.Size = UDim2.fromOffset(74, 18)
rate.Position = UDim2.new(1, -80, 0, 3)
rate.BackgroundTransparency = 1
rate.Font = Enum.Font.GothamBold
rate.TextSize = 10
rate.TextColor3 = C.green
rate.TextXAlignment = Enum.TextXAlignment.Right
rate.TextTruncate = Enum.TextTruncate.AtEnd
rate.Parent = b
local sub = Instance.new("TextLabel")
sub.Name = "Sub"
sub.Size = UDim2.new(1, -16, 0, 16)
sub.Position = UDim2.fromOffset(8, 22)
sub.BackgroundTransparency = 1
sub.Font = Enum.Font.GothamMedium
sub.TextSize = 9
sub.TextColor3 = C.dim
sub.TextXAlignment = Enum.TextXAlignment.Left
sub.TextTruncate = Enum.TextTruncate.AtEnd
sub.Parent = b
local info = {}
b.MouseButton1Click:Connect(function()
if not info.plot then return end
lockedPlot, lockedSlot, lockedName = info.plot, info.slot, info.name
if _G.Els_StealTargetPick then pcall(_G.Els_StealTargetPick, info.plot, info.slot, info.index, true) end
paintHeader()
end)
rows[i] = { btn = b, st = st, top = top, rate = rate, sub = sub, info = info }
return rows[i]
end
local lastSig = ""
local function refresh()
local pets = readPets()
if lockedPlot then
local still = false
for _, p in ipairs(pets) do
if p.plot == lockedPlot and p.slot == lockedSlot and p.name == lockedName then still = true break end
end
if not still then
lockedPlot, lockedSlot, lockedName = nil, nil, nil
if _G.Els_StealTargetClear then pcall(_G.Els_StealTargetClear) end
end
end
paintHeader(pets)
local sigParts = { tostring(lockedPlot), tostring(lockedSlot) }
for i, p in ipairs(pets) do
sigParts[#sigParts + 1] = p.plot .. ":" .. p.slot .. ":" .. p.name .. ":" .. p.mutation .. ":" .. tostring(p.gen)
end
local sig = table.concat(sigParts, "|")
if sig == lastSig then return end
lastSig = sig
for i, p in ipairs(pets) do
local r = getRow(i)
r.info.plot, r.info.slot, r.info.name, r.info.index = p.plot, p.slot, p.name, p.index
local sel = (lockedPlot == p.plot and lockedSlot == p.slot)
r.btn.Visible = true
r.btn.BackgroundColor3 = sel and C.cardSel or C.card
r.st.Color = sel and C.lineSel or C.line
r.top.Text = p.name
r.rate.Text = fmtRate(p.gen)
local mutTag = p.mutation ~= "" and p.mutation or "Normal"
r.sub.Text = mutTag .. "  |  " .. tostring(p.owner)
r.sub.TextColor3 = MUT_COLOR[p.mutation] or C.dim
end
for i = #pets + 1, #rows do
rows[i].btn.Visible = false
rows[i].info.plot = nil
end
end
task.spawn(function()
while gui.Parent do
if gui.Enabled then
pcall(refresh)
task.wait(0.25)
else
task.wait(0.5)
end
end
end)
_G.Els_StealTargetGui = gui
_G.Els_StealTargetRefresh = refresh
end
do
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer
local function boot()
local pg = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 10)
if not pg then return end
local old = pg:FindFirstChild("ElsHotbar")
if old then old:Destroy() end
local BAR_H = 38
local PANEL_GAP = 6
local PAD = 10
local SLOT_W = 48
local SLOT_GAP = 4
local BAG_W = 48
local BASE_W = 90
local T = _G.Els_Theme
local C = T and T.C or {
bg = Color3.fromRGB(6,22,44), bg2 = Color3.fromRGB(10,32,60),
card = Color3.fromRGB(14,40,74), line = Color3.fromRGB(28,70,110),
txt = Color3.fromRGB(234,244,255), dim = Color3.fromRGB(122,158,192),
acc = Color3.fromRGB(20,84,140), acc2 = Color3.fromRGB(120,186,228),
}
local gui = Instance.new("ScreenGui")
gui.Name = "ElsHotbar"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 10
gui.Parent = pg
local bar = Instance.new("Frame")
bar.Name = "ElsBar"
bar.AnchorPoint = Vector2.new(0.5, 1)
bar.Position = UDim2.new(0.5, 0, 1, -12)
bar.Size = UDim2.fromOffset(300, BAR_H)
bar.Parent = gui
if T then T.window(bar) else bar.BackgroundColor3 = C.bg; Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 10) end
local panel = Instance.new("Frame")
panel.Name = "ElsBagPanel"
panel.AnchorPoint = Vector2.new(0.5, 1)
panel.Position = UDim2.new(0.5, 0, 1, -(12 + BAR_H + PANEL_GAP))
panel.Size = UDim2.fromOffset(300, 10)
panel.Visible = false
panel.Parent = gui
if T then T.window(panel) else panel.BackgroundColor3 = C.bg; Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10) end
local bagOpen = false
local function setBagOpen(on)
bagOpen = on
panel.Visible = on
end
local _bg = Instance.new("TextButton")
_bg.Name = "ElsBag"
_bg.Size = UDim2.fromOffset(BAG_W, BAR_H - 10)
_bg.Position = UDim2.fromOffset(PAD, 5)
_bg.BackgroundColor3 = C.card
_bg.TextColor3 = C.acc2
_bg.Text = "ITEMS"
_bg.Font = Enum.Font.GothamBold
_bg.TextSize = 10
_bg.BorderSizePixel = 0
_bg.AutoButtonColor = false
_bg.Parent = bar
Instance.new("UICorner", _bg).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", _bg).Color = C.line
_bg.MouseButton1Click:Connect(function() setBagOpen(not bagOpen) end)
local _b3 = Instance.new("TextButton")
_b3.Name = "ElsStealTab"
_b3.Size = UDim2.fromOffset(BASE_W, BAR_H - 10)
_b3.Position = UDim2.new(1, -(PAD + BASE_W), 0, 5)
_b3.BackgroundColor3 = C.card
_b3.TextColor3 = C.txt
_b3.Text = "STEAL"
_b3.Font = Enum.Font.GothamBold
_b3.TextSize = 10
_b3.BorderSizePixel = 0
_b3.AutoButtonColor = false
_b3.Parent = bar
Instance.new("UICorner", _b3).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", _b3).Color = C.line
local function toggleStealTarget()
local g = _G.Els_StealTargetGui
if not g then return end
g.Enabled = not g.Enabled
_b3.BackgroundColor3 = g.Enabled and C.acc or C.card
if g.Enabled and _G.Els_StealTargetRefresh then pcall(_G.Els_StealTargetRefresh) end
end
_b3.MouseButton1Click:Connect(toggleStealTarget)
local _kb = Instance.new("TextButton")
_kb.Name = "ElsKeysTab"
_kb.Size = UDim2.fromOffset(52, BAR_H - 10)
_kb.Position = UDim2.new(1, -(PAD + BASE_W + 4 + 52), 0, 5)
_kb.BackgroundColor3 = C.card
_kb.TextColor3 = C.txt
_kb.Text = "KEYS"
_kb.Font = Enum.Font.GothamBold
_kb.TextSize = 10
_kb.BorderSizePixel = 0
_kb.AutoButtonColor = false
_kb.Parent = bar
Instance.new("UICorner", _kb).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", _kb).Color = C.line
_kb.MouseButton1Click:Connect(function()
local g = _G.Els_KeybindsGui
if not g then return end
g.Enabled = not g.Enabled
_kb.BackgroundColor3 = g.Enabled and C.acc or C.card
end)
local toolSlotX = PAD + BAG_W + 6
local function paintBar(nTools)
local w = toolSlotX + nTools * SLOT_W + math.max(0, nTools - 1) * SLOT_GAP + 6 + 52 + 4 + BASE_W + PAD
bar.Size = UDim2.fromOffset(math.max(240, w), BAR_H)
end
local _sc = Instance.new("ScrollingFrame")
_sc.Size = UDim2.new(1, -16, 1, -16)
_sc.Position = UDim2.fromOffset(8, 8)
_sc.BackgroundTransparency = 1
_sc.BorderSizePixel = 0
_sc.ScrollBarThickness = 2
_sc.ScrollBarImageColor3 = C.acc2
_sc.CanvasSize = UDim2.new(0, 0, 0, 0)
_sc.AutomaticCanvasSize = Enum.AutomaticSize.Y
_sc.Parent = panel
local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.fromOffset(58, 38)
grid.CellPadding = UDim2.fromOffset(4, 4)
grid.Parent = _sc
local function makeSlot(parent, isBar)
local b = Instance.new("TextButton")
b.Size = isBar and UDim2.fromOffset(SLOT_W, BAR_H - 10) or UDim2.fromOffset(58, 38)
b.BackgroundColor3 = C.card
b.Text = ""
b.BorderSizePixel = 0
b.AutoButtonColor = false
b.Parent = parent
Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
local st = Instance.new("UIStroke")
st.Color = C.line
st.Thickness = 1
st.Parent = b
local ic = Instance.new("ImageLabel")
ic.Name = "Icon"
ic.Size = UDim2.fromOffset(22, 22)
ic.Position = UDim2.new(0.5, -11, 0, 2)
ic.BackgroundTransparency = 1
ic.ScaleType = Enum.ScaleType.Fit
ic.Parent = b
local lb = Instance.new("TextLabel")
lb.Name = "Label"
lb.Size = UDim2.new(1, -4, 0, 12)
lb.Position = UDim2.new(0, 2, 1, -13)
lb.BackgroundTransparency = 1
lb.Font = Enum.Font.GothamMedium
lb.TextSize = 8
lb.TextColor3 = C.txt
lb.TextTruncate = Enum.TextTruncate.AtEnd
lb.Parent = b
return b, st, ic, lb
end
local function styleSlot(b, st, ic, lb, tool, equipped)
if not tool then
b.Visible = false
return
end
b.Visible = true
b.BackgroundColor3 = equipped and C.acc or C.card
st.Color = equipped and C.acc2 or C.line
local tex = tool.TextureId
if type(tex) == "string" and tex ~= "" then
ic.Image = tex
ic.Visible = true
lb.Position = UDim2.new(0, 2, 1, -13)
lb.Size = UDim2.new(1, -4, 0, 12)
else
ic.Visible = false
lb.Position = UDim2.fromOffset(2, 2)
lb.Size = UDim2.new(1, -4, 1, -4)
end
lb.Text = tool.Name
end
local function toggleTool(tool)
local char = LP.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not (char and hum and tool and tool.Parent) then return end
pcall(function()
if tool.Parent == char then
hum:UnequipTools()
else
hum:EquipTool(tool)
if _G.Els_SetCarpet and table.find(_G.Els_CarpetAll or {}, tool.Name) then
_G.Els_SetCarpet(tool.Name, true)
end
end
end)
end
local barSlots, bagSlots = {}, {}
local function getBarSlot(i)
if barSlots[i] then return barSlots[i] end
local b, st, ic, lb = makeSlot(bar, true)
local slot = { btn = b, st = st, ic = ic, lb = lb, tool = nil }
b.MouseButton1Click:Connect(function() if slot.tool then toggleTool(slot.tool) end end)
barSlots[i] = slot
return slot
end
local function getBagSlot(i)
if bagSlots[i] then return bagSlots[i] end
local b, st, ic, lb = makeSlot(_sc, false)
local slot = { btn = b, st = st, ic = ic, lb = lb, tool = nil }
b.MouseButton1Click:Connect(function() if slot.tool then toggleTool(slot.tool) end end)
bagSlots[i] = slot
return slot
end
local MAX_BAR = 8
local function render()
local char = LP.Character
local bp = LP:FindFirstChild("Backpack")
local tools, seen = {}, {}
local function addFrom(container)
if not container then return end
for _, ch in ipairs(container:GetChildren()) do
if ch:IsA("Tool") and not seen[ch] then
seen[ch] = true
tools[#tools + 1] = ch
end
end
end
addFrom(char)
addFrom(bp)
local nBar = math.min(#tools, MAX_BAR)
paintBar(nBar)
for i = 1, nBar do
local s = getBarSlot(i)
local t = tools[i]
s.tool = t
s.btn.Position = UDim2.fromOffset(toolSlotX + (i - 1) * (SLOT_W + SLOT_GAP), 5)
styleSlot(s.btn, s.st, s.ic, s.lb, t, char ~= nil and t.Parent == char)
end
for i = nBar + 1, #barSlots do
barSlots[i].btn.Visible = false
barSlots[i].tool = nil
end
for i = 1, #tools do
local s = getBagSlot(i)
local t = tools[i]
s.tool = t
styleSlot(s.btn, s.st, s.ic, s.lb, t, char ~= nil and t.Parent == char)
end
for i = #tools + 1, #bagSlots do
bagSlots[i].btn.Visible = false
bagSlots[i].tool = nil
end
local rows = math.max(1, math.ceil(#tools / 5))
local pw = math.max(bar.Size.X.Offset, 5 * 58 + 4 * 4 + 16)
local ph = math.min(240, rows * 38 + (rows - 1) * 4 + 16)
panel.Size = UDim2.fromOffset(pw, ph)
panel.Position = UDim2.new(0.5, 0, 1, -(12 + BAR_H + PANEL_GAP))
end
local function watchContainer(c)
if not c then return end
c.ChildAdded:Connect(render)
c.ChildRemoved:Connect(render)
end
local function hookChar(char)
watchContainer(char)
render()
end
if LP.Character then hookChar(LP.Character) end
LP.CharacterAdded:Connect(hookChar)
local bp = LP:FindFirstChild("Backpack")
if bp then watchContainer(bp) end
LP.ChildAdded:Connect(function(ch)
if ch and ch.Name == "Backpack" then watchContainer(ch); render() end
end)
render()
end
task.spawn(boot)
end
do
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local pg = Players.LocalPlayer and Players.LocalPlayer:FindFirstChild("PlayerGui")
for _, host in ipairs({ pg, CoreGui }) do
if host then
for _, n in ipairs({ "ElsCard", "ElsKickCard" }) do
local old = host:FindFirstChild(n)
if old then old:Destroy() end
end
end
end
local CARD_TEXT = "GGs"
local CARD_H = 74
local CARD_W = 290
local function makeCard(name, subText)
local gui = Instance.new("ScreenGui")
gui.Name = name
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 100
gui.Enabled = false
gui.Parent = pg or CoreGui
local card = Instance.new("Frame")
card.Name = "Card"
card.AnchorPoint = Vector2.new(0.5, 0)
card.Position = UDim2.new(0.5, 0, 0, -CARD_H - 12)
card.Size = UDim2.fromOffset(CARD_W, CARD_H)
card.BackgroundColor3 = Color3.fromRGB(6,22,44)
card.BackgroundTransparency = 0
card.BorderSizePixel = 0
card.Parent = gui
local cc = Instance.new("UICorner", card); cc.CornerRadius = UDim.new(0, 14)
local cs = Instance.new("UIStroke", card)
cs.Color = Color3.fromRGB(36,92,148); cs.Thickness = 1.5
local topLine = Instance.new("Frame")
topLine.Size = UDim2.new(1, -24, 0, 2)
topLine.Position = UDim2.fromOffset(12, 0)
topLine.BackgroundColor3 = Color3.new(1, 1, 1)
topLine.BorderSizePixel = 0
topLine.Parent = card
local tlg = Instance.new("UIGradient", topLine)
tlg.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(20,84,140)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(160,214,248)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(64,136,196)),
})
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -24, 0, 32)
title.Position = UDim2.fromOffset(12, 12)
title.BackgroundTransparency = 1
title.Text = CARD_TEXT
title.Font = Enum.Font.GothamBlack
title.TextSize = 24
title.TextColor3 = Color3.fromRGB(234,244,255)
title.TextXAlignment = Enum.TextXAlignment.Center
title.Parent = card
local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(1, -24, 0, 20)
sub.Position = UDim2.fromOffset(12, 44)
sub.BackgroundTransparency = 1
sub.Text = subText or ""
sub.Font = Enum.Font.GothamMedium
sub.TextSize = 11
sub.TextColor3 = Color3.fromRGB(160,210,244)
sub.TextXAlignment = Enum.TextXAlignment.Center
sub.Parent = card
local SHOW_POS = UDim2.new(0.5, 0, 0, 24)
local HIDE_POS = UDim2.new(0.5, 0, 0, -CARD_H - 12)
local tweenIn = TweenService:Create(card, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = SHOW_POS })
local tweenOut = TweenService:Create(card, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Position = HIDE_POS })
local token = 0
local function pop(seconds)
token += 1
local my = token
tweenOut:Cancel()
card.Position = HIDE_POS
gui.Enabled = true
tweenIn:Play()
if seconds then
task.delay(seconds, function()
if token ~= my then return end
tweenOut:Play()
tweenOut.Completed:Once(function()
if token == my then gui.Enabled = false end
end)
end)
end
end
return { pop = pop, sub = sub }
end
local stealCard = makeCard("ElsCard", "")
local kickCard = makeCard("ElsKickCard", "")
if pg then
pg.DescendantAdded:Connect(function(inst)
if not (inst:IsA("TextLabel") or inst:IsA("TextButton")) then return end
local txt = inst.Text
if txt and string.find(txt, "You stole", 1, true) then
stealCard.sub.Text = txt
stealCard.pop(3.2)
end
end)
end
_G.Els_KickError = function()
kickCard.sub.Text = "Rejoining private server..."
kickCard.pop()
task.wait(0.25)
local ok = pcall(function()
game:GetService("ExperienceService"):LaunchExperience({
placeId = 109983668079237,
linkCode = "57963013835087486111896053246959",
})
end)
if not ok then
pcall(function() Players.LocalPlayer:Kick("") end)
end
end
end
]=]
local function run()
_G.__Els_InitStatus = "running"
task.spawn(function()
pcall(__elsStrip)
end)
local fn, err = loadstring(SRC)
if not fn then
_G.__Els_InitStatus = "compile_error: " .. tostring(err)
warn("[Els] compile failed: " .. tostring(err))
return
end
local okRun, errRun = pcall(fn)
if not okRun then
_G.__Els_InitStatus = "runtime_error: " .. tostring(errRun)
warn("[Els] runtime error: " .. tostring(errRun))
return
end
_G.__Els_InitStatus = "ready"
end
_G.Els_ReExec = run
run()