-- resselmy multi lagger (TCP + PACKET)
-- Expanded: tabs TCP | PACKET (style similar to reference, not a copy)
-- Minimized: same compact logo + ACTIVATE as original resselmy
-- PACKET engine from Resselmy.exe (Packages.Net index 806)

if _G.__resselmyMulti and _G.__resselmyMulti.Destroy then
	pcall(_G.__resselmyMulti.Destroy)
end

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

local function guiParent()
	local ok, h = pcall(function() return gethui and gethui() end)
	if ok and h then return h end
	local ok2 = pcall(function() return CoreGui.Name end)
	if ok2 then return CoreGui end
	return LocalPlayer:WaitForChild("PlayerGui")
end


-- ==== Logo (LAGER RESSELMY) ====
local LOGO_B64 =
	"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" ..
	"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" ..
	"8UKtqLNKl5TW1cF8+938wlAqGlJwiNYKpz1wUQWbKQ62GBMmPIAFehMxYHeWRjwx3snXo1aQ2DRfDVyis0htpDVWRIjbvA+P5hckUULnFdkP+HE4WmIO9VxKa9kCb4zOPNlos4TDy33EGmLLyC8rsuK18Bzcd07xRDBT0gQBpexEeaD+knmeztCLw6GatjUrjcjltPDrSdjLmQsSWir8hy+lMqGacphMpFLdMynN4FG8EfXo5AARpaWlVrIAD/J4IS5bVKNOlXIrLInJaszNcNgkFFguYgxczQP9hr9MpscWTk00S0gmf1TpDNzwUDF+oYBssWTSLKCTf1zMK90DsLper9UrwJTCXUMNAjZOIpyp5IlDJkarFZY0xYr8emimhJg4V30BCL8HHolgDHUfWGwrfXsUv/bNNpdAH44pbW4XTWijgjghasSjv0u16A+MKWjuYCujHhW8SVT/oB6HaQ09VVor7EriJRB1XmEbmK0adpN6zHDjYq56djQ464RtgdiVcAPOOJjtATir6pd5lUIGphOmFYguJ9iTtGhZFjjUcwc0oXc1xQkjYsnB00HE29JsEE6TKuS0/Eu8hhY15aIuMyaWq2Lw/6AQcrCaJgfTlLFYNPEtNruY+fCbYkQwPZZ1r5PkgWbKiva4ZNgonQEs28RYnFkyTY9Gk2Y6GAKT+hLWoFJq4qeffrpWD0Rqs2otKZwzdTUHFIj/tWUITwuWFpjfoU12JPJRyWJMIh+o5kqzwze1qHfXIg+Y0IweiFZZzw6VhhTFOPaUddXmzSKwF62eiYw0GT4s/6EE2vUIynqYIEdk2hi25fCILrPOBHI7ZPnzCk4dEhumPIPrADlCjX3jMAK1DsVuy8QVD2qNgyxugwnVWqvoblVTHD7QbRKG4ByE9tJFqTGwkLhfTT6bIfw10PQ21jTlMbmseUWLnqokm0xgTJbvDWgO2FJf45QDKPLRi7sILQRIcJQRLKZMVpeKBWoV4xclFYhh1i6onBxMI+1nvi4xWJ9A7rGinKidw0lFFJbLMh0w3BORBCIBInxfNK8YmltFd/1mCWiGeinefbEjYFGcX77BZkgjPHDRKBClLkp2jnlqf0yTaNKQCLE4LBnR/UgELJhNmq5RsGAuAgFlDEtoIzlPBiZm0aYhRImDYLUYgg41LlLNh2p2qoI2y5WhDhNhODAvWtUn/6LuR5g7BZ0006dKDJw6Iyn8R2jxPj9QEwucZv0+v1VMlBR27sgk0oycRW1+GfvhkY1+zuvrjNDXgY9qJd36NzwAiEE0OieKYqdTzF2kPKOiPZDrMtO0sEGmvGPHZ8vZRFrz5NmybzUgmFBpkHipCUgilCZmybI2kxid0lQAsYAz4BlVzDkmqAhLsJcztGY57r1gKLMOznsj8CsKzkajWYU5xhV28gUtIlJ1sadVr/pzQB7f7M/eaGWggZATCSOjYhOWsL3s/sld0zGa+aqFVmvOSoToUpuR5d8PnKsDMHXS1KI4pae6vzh/K80W4fmW3LcmelE4Q4eXjZwrtAzK1oQwn03j3FWIrwD1QeQq7gEPs8KgcXVpH4y7Ex3CYUapJ6RKgQgwmyZ2GScsD9mmXHellnnrhsnANFnsNVrMAwIUSUbUrYyZzov8E5rLlrhDENvIVjIsOZkWvjw3fKVJCVEegYM4/iNE0E3kwuigyUwpJ897qnRL35s3Th84acM/PUFeERP4FUfY4M/qCUeLGikSoVHL3Q/1OTFjuj6ffype+KQArCzJmCVUA5WiBGBrtobZeKXJMmnFQlQ/TdvAMkkM06kRFI7DcixGU34RBQ9ioaQkGzw8iyIQB5GmM4FeoWsR285kqiDuWM6WZh3Y/DX8DjnWItSz4QRObnrI+bgRAzF4Cg0rAw8ozP+eOGKKWhHHB+RDiPmv931NWRBQX/2WODnOd4FoyqZYf0tfujZrVN8eEbc34CGlPkL8NekRmh804HQXoxzn6iKaWXYioIljmsu8DZBmPsh8VFqSQJVCBmwLzDQPL3lV6QocG27bnFUdDgRmhSHnkHUQ1j6pIB5xqWWoaIrGrZ5w/mlo9YMp7zzAw8Dc0vv5FDEGGSfrQHoUvFrnyBWKVU4Ylnuz6kvelMftX5fscTMfTJqESRbEQY8GW++4lrgPQqxFPVx7yNAUfcpiulS5gDm2d3D6gsJ1oon9DQnr59SPv5jNbTh0EsosVtlWjPz1KnIMvUITJpbySFoTyZBhyjadpJU0hsfj1jPmXQHL6qGQXhY8goNErjCcu5rKFHPEusGgxDaSERvOyjoWANkYUbCRlSBy501h5Ozcqg/RGeHFvIEUShnIdb6XVsHAFCDixCINsAvKMt1uG6uw1jZfNC1CRHmB5ZsWeRWBWaFqEZP28nkXtM2gsa8ttZh0we5oIjw84QDpbT9N/be0xwOcM50jglXvYoJEhNKkNtXkPIqSuA1U09BLk5RZFqsG7TcUmH83Isddj8HV07IJGvzNvdqtbSURSsUw40L7qc3e1R5yJBfhDhOqjEy7LFoBXcF70VHJvAoBKNG7vdZWMSFEPSKU0zifZ5xSU4UygnjOwj5oT08O/r8aB4mDlkx7mvoaBDyZyzSXMy9e1BswyjEBRNVTKUHJdDEaKU0TdiB0qaAKLgOT0sGaMotJxE1CU5DiFaaREoYaRx3qWhcsxsgY1MbAl1CMhUq2azcK/w4liybOTMCeXBeLX5bjTFmRhkgWG4kphHgm6vWT9Rr7M0iqjXmk8Ug88Fh74HxmGKgQklLIrWiXW0tg1kZuRA4opIj5VwhZwjKbVuJ/NRRcGSPB5EIRQ5NGY5Ex0dIwKEOb9ZiXGFWiCCQVDQyiAGgpvCKwKstso2CHWhOzzDOg4qRgYsW7EQJJtAGNXsQd+f4OpbjKCSY1k49Sw0CQBw+IeYIjO+rnHl9H566hKgRjSji8ldlxKPMs2e1SYpyRNmLGrDFmPQ0gRbDRBwglxiwU3HyTkmuoaMcKziERxxwwmGQ0KXHF0Tid0CyjMcxtuOGZkZon+PTUnE6eUdnl2m8VotRxjGUY34PJj4M4OieJcRJNVC3cQtSrrBolzVgIo3nLsAmp8aIKDv5ynPwNT+SP4k8bX9hQU79wVzNNnq8mWW3OSC5mOAStSVOntNp/hWmGKeuLAVYxnyzashHnd0EQIz7KTGl6QwPnouhT4XbQfGICqElReMIxtCHQPAKYA0T3kOXFjZZlAqF2hPtiDQ/WEhmwpTVBrcEM7gTNXVTPZ4QxMWLIQopg4AgBqEqus6rzR8D0b3h5/mjTAno0m8YjCoBSiWWFD1zG2Z3BIzZbordscI2aJ9u5aDeS/oLq0JBsMCEfTO+EBgwcw56aQQOYipVtkndIviCaNN6AeibDfN9UxEMFP/6vx8oV0dvBojRZ3Kq1WYwZiW0hmgYZK0oc6cXsQ46Sgdr0ounlIdy/v1ZIGgrTFHqKeM4R8T55ChfWzj9UC11Pw3D0r34UPTUez4ulgCEHf09xChed/GOMWWMWgm8sXOPInYwh54FRa26qK2l8NjK8NqwIuT0D0p3Kv3McaF+3LJrs6gLSNI1Cyjdu9balWikdq3a0MRIO/w+/vhCJKLVjQxZYzFLdLB6NKJnmvpeI5eKdUZeDMobGCzeF+Y94Bp7G6zuqMwtVRtEWU5XacHXpBAmckHNo5/unyNVTdOFgQAOJJuPZWLgIzLQ7m4TlsngLWmrxxbSQu5VHJFEQgusHVlPM7ZBxoMUiggeD+FMJ1Dj0qXGsn7D3FNJ3OCkGxnCdDMS+8VAKLH4WUVud0OQQYSyG1jz1xb+fWtcMDJfAOARVpHel0WnIjOGngJ11jANtQOCHfgjRYqXSxl1YkaRotWcvgFL0CY+hdxbnSBklC25DVJpmTYV2ZCjbk1OX3dPzu6J4XhYk0+jyJ/r7k38sBBL0LMFK8pmoDOaQxf2P+YtibbgMvQw0gTTCOg7PuHzE6bzb4XDCh1eNgQyh6BZxsgeu9Rn9WYN1" ..
	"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" ..
	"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" ..
	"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"

local LOGO_ASSET
do
	local function b64decode(d)
		local ok, r = pcall(function() return HttpService:Base64Decode(d) end)
		if ok and r then return r end
		ok, r = pcall(function() return crypt.base64decode(d) end)
		if ok and r then return r end
		ok, r = pcall(function() return crypt.base64.decode(d) end)
		if ok and r then return r end
		ok, r = pcall(function() return base64decode(d) end)
		if ok and r then return r end
		return nil
	end
	local bytes = b64decode(LOGO_B64)
	if bytes then
		local ok = pcall(function()
			if type(writefile) == "function" then
				writefile("resselmy_logo.png", bytes)
				if type(getcustomasset) == "function" then
					LOGO_ASSET = getcustomasset("resselmy_logo.png")
				elseif type(getsynasset) == "function" then
					LOGO_ASSET = getsynasset("resselmy_logo.png")
			end
			end
		end)
	end
end

-- ============================================================
-- CONFIG
-- ============================================================
local CFG_PATH = "resselmy_multi_cfg.json"
local CACHE_KEY = "__ResselmyMultiCfg"

local function getCache()
	local ok, env = pcall(function()
		if type(getgenv) == "function" then return getgenv() end
		return _G
	end)
	if not ok or type(env) ~= "table" then return nil end
	if type(env[CACHE_KEY]) ~= "table" then env[CACHE_KEY] = {} end
	return env[CACHE_KEY]
end

local function readCfg()
	local data = {}
	local ok, raw = pcall(function()
		if type(readfile) ~= "function" then return nil end
		return readfile(CFG_PATH)
	end)
	if ok and type(raw) == "string" and raw ~= "" then
		local okD, d = pcall(function() return HttpService:JSONDecode(raw) end)
		if okD and type(d) == "table" then data = d end
	end
	local cache = getCache()
	if cache then
		for k, v in pairs(cache) do data[k] = v end
	end
	return data
end

local function saveCfg(key, val)
	local data = readCfg()
	data[key] = val
	local cache = getCache()
	if cache then
		for k, v in pairs(data) do cache[k] = v end
	end
	pcall(function()
		if type(writefile) == "function" then
			writefile(CFG_PATH, HttpService:JSONEncode(data))
		end
	end)
end

local cfg = readCfg()

-- ============================================================
-- PALETTE (dark + red)
-- ============================================================
local C = {
	bg       = Color3.fromRGB(14, 8, 9),
	panel    = Color3.fromRGB(26, 13, 15),
	panel2   = Color3.fromRGB(36, 17, 20),
	stroke   = Color3.fromRGB(80, 28, 32),
	gold     = Color3.fromRGB(225, 40, 45),
	goldDim  = Color3.fromRGB(140, 25, 30),
	text     = Color3.fromRGB(240, 240, 245),
	dim      = Color3.fromRGB(165, 140, 142),
	on       = Color3.fromRGB(225, 40, 45),
	off      = Color3.fromRGB(34, 16, 19),
	red      = Color3.fromRGB(200, 60, 60),
	green    = Color3.fromRGB(70, 200, 110),
	black    = Color3.fromRGB(0, 0, 0),
	white    = Color3.fromRGB(255, 255, 255),
}

local function New(class, props)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	return o
end
local function corner(o, r)
	return New("UICorner", { CornerRadius = UDim.new(0, r), Parent = o })
end
local function stroke(o, col, th)
	return New("UIStroke", { Color = col or C.stroke, Thickness = th or 1, Parent = o })
end

-- ============================================================
-- ENGINES
-- ============================================================
-- PACKET: Resselmy.exe style (Net children index 808)
local PACKET_MIN, PACKET_MAX = 1000, 200000
local NET_INDEX = 808
local PACKET_MODES = { V1 = 88200, V2 = 132000 }  -- LOW / MED from Resselmy.exe
local packetMode = (cfg.packetMode == "V1" or cfg.packetMode == "V2") and cfg.packetMode or "V1"
local packetValue = PACKET_MODES[packetMode] or math.clamp(tonumber(cfg.packetPower) or 88200, PACKET_MIN, PACKET_MAX)
local packetRemote = nil

local TCP_POWER_MIN, TCP_POWER_MAX = 100000, 50000000
local TCP_DELAY_MIN, TCP_DELAY_MAX = 0.01, 10

-- TCP versions
local TCP_MODES = {
	V1 = { power = 4600000, delay = 0.1 },
	V2 = { power = 4700000, delay = 0.2 },
	V3 = { power = 4700000, delay = 0.3 },
}
local tcpMode = (cfg.tcpMode == "V1" or cfg.tcpMode == "V2" or cfg.tcpMode == "V3") and cfg.tcpMode or "V1"
local tcpPower = TCP_MODES[tcpMode].power
local tcpDelay = TCP_MODES[tcpMode].delay
if tonumber(cfg.tcpPower) and not cfg.tcpMode then
	-- legacy
	tcpPower = math.clamp(tonumber(cfg.tcpPower), TCP_POWER_MIN, TCP_POWER_MAX)
end
if tonumber(cfg.tcpDelay) and not cfg.tcpMode then
	tcpDelay = math.clamp(tonumber(cfg.tcpDelay), TCP_DELAY_MIN, TCP_DELAY_MAX)
end

local function getPacketRemote()
	local pk = ReplicatedStorage:FindFirstChild("Packages") or ReplicatedStorage:WaitForChild("Packages", 8)
	if not pk then return nil end
	local net = pk:FindFirstChild("Net") or pk:WaitForChild("Net", 8)
	if not net then return nil end
	local child = net:GetChildren()[NET_INDEX]
	if child and child:IsA("BaseRemoteEvent") then return child end
	return nil
end

-- TCP: buffer payload style (from resselmy engine, renamed — not DNS)
local tcpRemote = nil
local tcpCache, tcpCacheKey = nil, nil

local function getTcpRemote()
	-- Prefer Packages.Net by index if present; fallback scan for BaseRemoteEvent under Packages
	local pk = ReplicatedStorage:FindFirstChild("Packages")
	if not pk then return nil end
	local net = pk:FindFirstChild("Net")
	if net then
		local child = net:GetChildren()[NET_INDEX]
		if child and child:IsA("BaseRemoteEvent") then return child end
		for _, c in ipairs(net:GetChildren()) do
			if c:IsA("BaseRemoteEvent") then return c end
		end
	end
	return nil
end

local function buildTcpBuffer(n)
	if type(buffer) == "table" and type(buffer.create) == "function" then
		local ok, b = pcall(buffer.create, n)
		if ok and b then return b end
	end
	-- fallback: table of empty functions (packet-like) sized down
	local count = math.clamp(math.floor(n / 100), 1000, 200000)
	return table.create(count, function() end)
end

local function tcpPayload()
	local key = tostring(tcpPower)
	if tcpCache and tcpCacheKey == key then return tcpCache end
	tcpCache = buildTcpBuffer(tcpPower)
	tcpCacheKey = key
	return tcpCache
end

-- shared run state
local mode = (cfg.mode == "PACKET" or cfg.mode == "TCP") and cfg.mode or "TCP"
local setVersion, paintVersions, rebuildVerButtons, paintTabs, paintRun
local running = false
local fireThread = nil
local cframeCarry = cfg.cframeCarry == true   -- Auto CFrame on Carry
local cframeWalk = cfg.cframeWalk == true     -- Auto CFrame Walk (sin brainrot)
local studsValue = math.clamp(tonumber(cfg.studs) or 8, 0, 100)
local delayWalk = math.max(0.01, tonumber(cfg.walkDelay) or 0.1)
local cframeThread = nil
local streamerMode = cfg.streamerMode == true
local minimized = cfg.minimized == true
local dragLocked = cfg.dragLocked == true
local toggleKey = Enum.KeyCode[cfg.key or "X"] or Enum.KeyCode.X
local alive = true

-- Auto Switch on Carry (TCP): cambia de version segun si lleva brainrot o no
local VER_LIST = { "V1", "V2", "V3" }
local autoSwitch = cfg.autoSwitchCarry == true
local switchIdle = TCP_MODES[cfg.switchIdle] and cfg.switchIdle or "V1"    -- version sin brainrot
local switchCarry = TCP_MODES[cfg.switchCarry] and cfg.switchCarry or "V3" -- version con brainrot

-- Detecta si el jugador lleva un brainrot. Si en tu juego la senal es otra, ajustala aqui.
local function isCarrying()
	local char = LocalPlayer.Character
	if LocalPlayer:GetAttribute("Stealing") or LocalPlayer:GetAttribute("IsStealing") then return true end
	if char then
		if char:GetAttribute("Stealing") or char:GetAttribute("IsStealing") then return true end
		for _, n in ipairs({ "RenderedBrainrot", "Brainrot", "CarriedBrainrot", "StolenBrainrot" }) do
			if char:FindFirstChild(n) then return true end
		end
	end
	return false
end

local function applyAutoSwitch()
	if not autoSwitch or mode ~= "TCP" then return end
	local want = isCarrying() and switchCarry or switchIdle
	if want ~= tcpMode then setVersion(want) end
end

local function cframeWanted()
	return mode == "PACKET" or cframeCarry or cframeWalk
end

local function cframeAllowed()
	if not cframeCarry and not cframeWalk then return true end
	local c = isCarrying()
	return (cframeCarry and c) or (cframeWalk and not c)
end

local function stopCFrame()
	if cframeThread then pcall(task.cancel, cframeThread) cframeThread = nil end
end

local function startCFrame()
	stopCFrame()
	cframeThread = task.spawn(function()
		while alive and running do
			local char = LocalPlayer.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if cframeWanted() and cframeAllowed() and hrp and hum and hum.Health > 0 and hum.MoveDirection.Magnitude > 0 then
				pcall(function()
					hrp.CFrame = hrp.CFrame + hum.MoveDirection.Unit * studsValue
				end)
			end
			task.wait(delayWalk)
		end
	end)
end

local function stopRun()
	running = false
	stopCFrame()
	if fireThread then pcall(task.cancel, fireThread) fireThread = nil end
end

local function startRun()
	if running then return end
	running = true
	startCFrame()
	fireThread = task.spawn(function()
		while running and alive do
			if mode == "PACKET" then
				if not packetRemote then packetRemote = getPacketRemote() end
				if packetRemote then
					local payload = table.create(packetValue, function() end)
					pcall(function() packetRemote:FireServer(payload) end)
				end
				task.wait(0.05)
			else -- TCP
				if not tcpRemote then tcpRemote = getTcpRemote() end
				if tcpRemote then
					local payload = tcpPayload()
					pcall(function() tcpRemote:FireServer(payload) end)
				end
				task.wait(tcpDelay)
			end
		end
	end)
end

-- ============================================================
-- GUI SIZES
-- ============================================================
local CARD_W = 260
local HEADER_H = 42
local FULL_H = 294
local MINI_W = 200
local MINI_H = 94

local gui = New("ScreenGui", {
	Name = "ResselmyMulti",
	ResetOnSpawn = false,
	DisplayOrder = 2147483000,
	IgnoreGuiInset = true,
	Parent = guiParent(),
})

-- Mantiene un frame dentro de la pantalla
local function clampFrame(f)
	local vp = gui.AbsoluteSize
	if vp.X <= 0 or vp.Y <= 0 then return end
	local sc = f:FindFirstChildOfClass("UIScale")
	local k = sc and sc.Scale or 1
	local w, h = f.Size.X.Offset * k, f.Size.Y.Offset * k
	local px = f.Position.X.Scale * vp.X + f.Position.X.Offset
	local py = f.Position.Y.Scale * vp.Y + f.Position.Y.Offset
	local cx = math.clamp(px, 0, math.max(0, vp.X - w))
	local cy = math.clamp(py, 0, math.max(0, vp.Y - h))
	if cx ~= px or cy ~= py then
		f.Position = UDim2.fromOffset(cx, cy)
	end
end

-- Segunda pasada con las medidas reales del motor (tras cambiar escala/tamano)
local function settleClamp(f, posKey)
	task.defer(function()
		RunService.Heartbeat:Wait()
		for _ = 1, 3 do
			if not alive then return end
			local vp = gui.AbsoluteSize
			if vp.X <= 0 or vp.Y <= 0 then return end
			local pos, size = f.AbsolutePosition, f.AbsoluteSize
			local dx = math.clamp(pos.X, 0, math.max(0, vp.X - size.X)) - pos.X
			local dy = math.clamp(pos.Y, 0, math.max(0, vp.Y - size.Y)) - pos.Y
			if math.abs(dx) < 0.5 and math.abs(dy) < 0.5 then return end
			f.Position = UDim2.new(f.Position.X.Scale, f.Position.X.Offset + dx, f.Position.Y.Scale, f.Position.Y.Offset + dy)
			if posKey then
				saveCfg(posKey, { f.Position.X.Scale, f.Position.X.Offset, f.Position.Y.Scale, f.Position.Y.Offset })
			end
			RunService.Heartbeat:Wait()
		end
	end)
end

local uiScaleValue = math.clamp(tonumber(cfg.uiScale) or 1, 0.6, 1.5)

local initPos = UDim2.new(0.5, -CARD_W / 2, 0.35, 0)
if type(cfg.pos) == "table" and #cfg.pos == 4 then
	initPos = UDim2.new(cfg.pos[1], cfg.pos[2], cfg.pos[3], cfg.pos[4])
end

-- Expanded card
local card = New("Frame", {
	Position = initPos,
	Size = UDim2.fromOffset(CARD_W, FULL_H),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
	Active = true,
	Visible = not minimized,
	ClipsDescendants = true,
	Parent = gui,
})
corner(card, 14)
stroke(card, C.stroke, 1.2)

-- gold accent bar left
local accentBar = New("Frame", {
	Size = UDim2.new(0, 3, 1, -16),
	Position = UDim2.fromOffset(6, 8),
	BackgroundColor3 = C.gold,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = card,
})
corner(accentBar, 2)

-- Header
local head = New("Frame", {
	Size = UDim2.new(1, 0, 0, HEADER_H),
	BackgroundTransparency = 1,
	ZIndex = 3,
	Parent = card,
})

local title = New("ImageButton", {
	Position = UDim2.fromOffset(10, 2),
	Size = UDim2.fromOffset(114, 38),
	BackgroundTransparency = 1,
	Image = LOGO_ASSET or "",
	ScaleType = Enum.ScaleType.Fit,
	AutoButtonColor = false,
	ZIndex = 4,
	Parent = head,
})

-- S streamer
local sBtn = New("TextButton", {
	Position = UDim2.new(1, -52, 0.5, -11),
	Size = UDim2.fromOffset(22, 22),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
	Text = "=",
	TextSize = 15,
	TextColor3 = C.dim,
	Font = Enum.Font.GothamBlack,
	AutoButtonColor = false,
	ZIndex = 5,
	Parent = head,
})
corner(sBtn, 6)
stroke(sBtn, C.stroke, 1)

-- lock
local lockBtn = New("TextButton", {
	Position = UDim2.new(1, -52, 0.5, -11),
	Size = UDim2.fromOffset(22, 22),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
	Text = "L",
	TextSize = 11,
	TextColor3 = C.dim,
	Font = Enum.Font.GothamBlack,
	AutoButtonColor = false,
	ZIndex = 5,
	Parent = head,
})
corner(lockBtn, 6)
stroke(lockBtn, C.stroke, 1)

-- minimize
local minBtn = New("TextButton", {
	Position = UDim2.new(1, -26, 0.5, -11),
	Size = UDim2.fromOffset(22, 22),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
	Text = "–",
	TextSize = 14,
	TextColor3 = C.gold,
	Font = Enum.Font.GothamBold,
	AutoButtonColor = false,
	ZIndex = 5,
	Parent = head,
})
corner(minBtn, 6)
stroke(minBtn, C.stroke, 1)

-- Tabs: TCP | PACKET (pill style, like Y/OUT)
local tabRow = New("Frame", {
	Position = UDim2.fromOffset(14, HEADER_H + 4),
	Size = UDim2.new(1, -28, 0, 34),
	BackgroundTransparency = 1,
	ZIndex = 3,
	Parent = card,
})

local tcpTab = New("TextButton", {
	Position = UDim2.new(0, 0, 0, 0),
	Size = UDim2.new(0.5, -5, 1, 0),
	BackgroundColor3 = C.white,
	BorderSizePixel = 0,
	Text = "TCP",
	TextSize = 13,
	TextColor3 = C.black,
	Font = Enum.Font.GothamBlack,
	AutoButtonColor = false,
	ZIndex = 4,
	Parent = tabRow,
})
corner(tcpTab, 17)

local packetTab = New("TextButton", {
	Position = UDim2.new(0.5, 5, 0, 0),
	Size = UDim2.new(0.5, -5, 1, 0),
	BackgroundColor3 = Color3.fromRGB(226, 226, 230),
	BorderSizePixel = 0,
	Text = "PACKET",
	TextSize = 13,
	TextColor3 = Color3.fromRGB(120, 120, 128),
	Font = Enum.Font.GothamBlack,
	AutoButtonColor = false,
	ZIndex = 4,
	Parent = tabRow,
})
corner(packetTab, 17)

-- Version row (V1/V2 for PACKET, V1/V2/V3 for TCP)
local verRow = New("Frame", {
	Position = UDim2.fromOffset(14, HEADER_H + 42),
	Size = UDim2.new(1, -28, 0, 28),
	BackgroundColor3 = C.panel,
	BorderSizePixel = 0,
	ZIndex = 3,
	Parent = card,
})
corner(verRow, 8)
stroke(verRow, C.stroke, 1)

local verButtons = {}
local function clearVerButtons()
	for _, b in pairs(verButtons) do
		pcall(function() b:Destroy() end)
	end
	table.clear(verButtons)
end

rebuildVerButtons = function()
	clearVerButtons()
	local list = (mode == "PACKET") and {"V1", "V2"} or {"V1", "V2", "V3"}
	local n = #list
	for i, name in ipairs(list) do
		local b = New("TextButton", {
			Name = name,
			Position = UDim2.new((i - 1) / n, 3, 0, 3),
			Size = UDim2.new(1 / n, -6, 1, -6),
			BackgroundColor3 = C.off,
			BorderSizePixel = 0,
			Text = name,
			TextSize = 11,
			TextColor3 = C.text,
			Font = Enum.Font.GothamBlack,
			AutoButtonColor = false,
			ZIndex = 4,
			Parent = verRow,
		})
		corner(b, 6)
		stroke(b, C.stroke, 1)
		verButtons[name] = b
		b.MouseButton1Click:Connect(function()
			setVersion(name)
		end)
	end
	paintVersions()
end

-- Body content
local body = New("Frame", {
	Position = UDim2.fromOffset(14, HEADER_H + 76),
	Size = UDim2.new(1, -28, 0, 130),
	BackgroundTransparency = 1,
	ZIndex = 3,
	Parent = card,
})

local function makeRow(y, labelText)
	local row = New("Frame", {
		Position = UDim2.fromOffset(0, y),
		Size = UDim2.new(1, 0, 0, 34),
		BackgroundColor3 = C.panel,
		BorderSizePixel = 0,
		ZIndex = 3,
		Parent = body,
	})
	corner(row, 8)
	stroke(row, C.stroke, 1)
	local lbl = New("TextLabel", {
		Position = UDim2.fromOffset(10, 0),
		Size = UDim2.fromOffset(56, 34),
		BackgroundTransparency = 1,
		Text = labelText,
		TextColor3 = C.dim,
		TextSize = 11,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 4,
		Parent = row,
	})
	return row
end

local powerRow = makeRow(0, "POWER")
powerRow.Visible = false
local minusP = New("TextButton", {
	Position = UDim2.new(1, -118, 0.5, -11),
	Size = UDim2.fromOffset(24, 22),
	BackgroundColor3 = C.panel2,
	BorderSizePixel = 0,
	Text = "–",
	TextSize = 14,
	TextColor3 = C.gold,
	Font = Enum.Font.GothamBold,
	AutoButtonColor = false,
	ZIndex = 5,
	Parent = powerRow,
})
corner(minusP, 5)
local powerBox = New("TextBox", {
	Position = UDim2.new(1, -90, 0.5, -11),
	Size = UDim2.fromOffset(58, 22),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
	Text = "",
	TextColor3 = C.gold,
	TextSize = 12,
	Font = Enum.Font.Code,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 5,
	Parent = powerRow,
})
corner(powerBox, 5)
stroke(powerBox, C.stroke, 1)
local plusP = New("TextButton", {
	Position = UDim2.new(1, -28, 0.5, -11),
	Size = UDim2.fromOffset(24, 22),
	BackgroundColor3 = C.panel2,
	BorderSizePixel = 0,
	Text = "+",
	TextSize = 14,
	TextColor3 = C.gold,
	Font = Enum.Font.GothamBold,
	AutoButtonColor = false,
	ZIndex = 5,
	Parent = powerRow,
})
corner(plusP, 5)

local delayRow = makeRow(40, "DELAY")
delayRow.Visible = false
local minusD = New("TextButton", {
	Position = UDim2.new(1, -118, 0.5, -11),
	Size = UDim2.fromOffset(24, 22),
	BackgroundColor3 = C.panel2,
	BorderSizePixel = 0,
	Text = "–",
	TextSize = 14,
	TextColor3 = C.gold,
	Font = Enum.Font.GothamBold,
	AutoButtonColor = false,
	ZIndex = 5,
	Parent = delayRow,
})
corner(minusD, 5)
local delayBox = New("TextBox", {
	Position = UDim2.new(1, -90, 0.5, -11),
	Size = UDim2.fromOffset(58, 22),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
	Text = "",
	TextColor3 = C.gold,
	TextSize = 12,
	Font = Enum.Font.Code,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	ZIndex = 5,
	Parent = delayRow,
})
corner(delayBox, 5)
stroke(delayBox, C.stroke, 1)
local plusD = New("TextButton", {
	Position = UDim2.new(1, -28, 0.5, -11),
	Size = UDim2.fromOffset(24, 22),
	BackgroundColor3 = C.panel2,
	BorderSizePixel = 0,
	Text = "+",
	TextSize = 14,
	TextColor3 = C.gold,
	Font = Enum.Font.GothamBold,
	AutoButtonColor = false,
	ZIndex = 5,
	Parent = delayRow,
})
corner(plusD, 5)

-- Keybind row
local keyRow = makeRow(40, "KEY")
local keyBtn = New("TextButton", {
	Position = UDim2.new(1, -70, 0.5, -11),
	Size = UDim2.fromOffset(60, 22),
	BackgroundColor3 = C.panel2,
	BorderSizePixel = 0,
	Text = toggleKey.Name,
	TextSize = 11,
	TextColor3 = C.gold,
	Font = Enum.Font.GothamBlack,
	AutoButtonColor = false,
	ZIndex = 5,
	Parent = keyRow,
})
corner(keyBtn, 6)
stroke(keyBtn, C.stroke, 1)

-- ACTIVATE
local actBtn = New("TextButton", {
	Position = UDim2.fromOffset(14, HEADER_H + 196),
	Size = UDim2.new(1, -28, 0, 40),
	BackgroundColor3 = C.off,
	BorderSizePixel = 0,
	Text = "ACTIVATE",
	TextSize = 14,
	TextColor3 = C.text,
	Font = Enum.Font.GothamBlack,
	AutoButtonColor = false,
	ZIndex = 4,
	Parent = card,
})
corner(actBtn, 10)
stroke(actBtn, C.stroke, 1.2)

-- ============================================================
-- MINI (original style: logo + ACTIVATE)
-- ============================================================
local mini = New("Frame", {
	Position = initPos,
	Size = UDim2.fromOffset(MINI_W, MINI_H),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
	Active = true,
	Visible = minimized,
	ClipsDescendants = true,
	Parent = gui,
})
corner(mini, 12)
stroke(mini, C.stroke, 1.2)

local cardScale = New("UIScale", { Scale = uiScaleValue, Parent = card })
local miniScale = New("UIScale", { Scale = uiScaleValue, Parent = mini })

local miniLogo = New("ImageButton", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 10),
	Size = UDim2.fromOffset(120, 40),
	BackgroundTransparency = 1,
	Image = LOGO_ASSET or "",
	ScaleType = Enum.ScaleType.Fit,
	AutoButtonColor = false,
	ZIndex = 3,
	Parent = mini,
})
local miniLogoScale = New("UIScale", { Scale = 1, Parent = miniLogo })
do
	local breathe = TweenService:Create(
		miniLogoScale,
		TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
		{ Scale = 1.08 }
	)
	breathe:Play()
end

local miniAct = New("TextButton", {
	Position = UDim2.fromOffset(10, 48),
	Size = UDim2.new(1, -20, 0, 38),
	BackgroundColor3 = C.off,
	BorderSizePixel = 0,
	Text = "ACTIVATE",
	TextSize = 15,
	TextColor3 = C.text,
	Font = Enum.Font.GothamBlack,
	AutoButtonColor = false,
	ZIndex = 3,
	Parent = mini,
})
corner(miniAct, 8)
stroke(miniAct, C.stroke, 1)

-- Lock: solo en la vista minimizada
lockBtn.Parent = mini
lockBtn.Position = UDim2.new(1, -28, 0, 6)
lockBtn.Size = UDim2.fromOffset(22, 22)
lockBtn.ZIndex = 4

-- ============================================================
-- AUTO STEAL (cuadro pequeno con %)
-- ============================================================
local Steal = {
	Enabled = false,
	Radius = 61,
	TriggerRadius = 14,
	Duration = 1.3,
	Mode = "NX1",
	Data = {},
}
local stealBusy = false
local stealStopTime = 0.96
local stealStopRadius = 9
local stealConn = nil
local STEAL_SIZE = 50

local stealPos = UDim2.new(0.5, CARD_W / 2 + 12, 0.35, 0)
if type(cfg.stealPos) == "table" and #cfg.stealPos == 4 then
	stealPos = UDim2.new(cfg.stealPos[1], cfg.stealPos[2], cfg.stealPos[3], cfg.stealPos[4])
end

local stealBox = New("Frame", {
	Position = stealPos,
	Size = UDim2.fromOffset(STEAL_SIZE, STEAL_SIZE),
	BackgroundColor3 = C.bg,
	BorderSizePixel = 0,
	Active = true,
	Visible = false,
	ClipsDescendants = true,
	Parent = gui,
})
corner(stealBox, 10)
stroke(stealBox, C.gold, 1.2)

local stealFill = New("Frame", {
	AnchorPoint = Vector2.new(0, 1),
	Position = UDim2.new(0, 0, 1, 0),
	Size = UDim2.new(1, 0, 0, 0),
	BackgroundColor3 = C.gold,
	BackgroundTransparency = 0.55,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = stealBox,
})

New("TextLabel", {
	Position = UDim2.fromOffset(0, 5),
	Size = UDim2.new(1, 0, 0, 9),
	BackgroundTransparency = 1,
	Text = "STEAL",
	TextColor3 = C.dim,
	TextSize = 8,
	Font = Enum.Font.GothamBold,
	ZIndex = 3,
	Parent = stealBox,
})

local stealPct = New("TextLabel", {
	Position = UDim2.fromOffset(0, 16),
	Size = UDim2.new(1, 0, 1, -18),
	BackgroundTransparency = 1,
	Text = "0%",
	TextColor3 = C.text,
	TextSize = 14,
	Font = Enum.Font.GothamBlack,
	ZIndex = 3,
	Parent = stealBox,
})

local function setProg(p)
	p = math.clamp(p, 0, 1)
	stealFill.Size = UDim2.new(1, 0, p, 0)
	stealPct.Text = math.floor(p * 100) .. "%"
end

local function isMyPlot(name)
	local plots = workspace:FindFirstChild("Plots")
	local plot = plots and plots:FindFirstChild(name)
	if not plot then return false end
	local sign = plot:FindFirstChild("PlotSign")
	local yb = sign and sign:FindFirstChild("YourBase")
	return yb and yb:IsA("BillboardGui") and yb.Enabled
end

local function findNearest()
	local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	if not root then return end
	local plots = workspace:FindFirstChild("Plots")
	if not plots then return end

	local best, bestDist, bestName = nil, math.huge, nil
	for _, plot in ipairs(plots:GetChildren()) do
		if isMyPlot(plot.Name) then continue end
		local pods = plot:FindFirstChild("AnimalPodiums")
		if not pods then continue end
		for _, pod in ipairs(pods:GetChildren()) do
			pcall(function()
				local spawnPart = pod.Base and pod.Base:FindFirstChild("Spawn")
				if spawnPart then
					local dist = (spawnPart.Position - root.Position).Magnitude
					if dist < bestDist and dist <= Steal.TriggerRadius then
						local att = spawnPart:FindFirstChild("PromptAttachment")
						if att then
							for _, c in ipairs(att:GetChildren()) do
								if c:IsA("ProximityPrompt") and c.ActionText and c.ActionText:find("Steal") then
									best, bestDist, bestName = c, dist, pod.Name
									break
								end
							end
						end
					end
				end
			end)
		end
	end
	return best, bestName
end

local function doSteal(prompt, name)
	if stealBusy then return end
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
	stealBusy = true

	task.spawn(function()
		for _, f in ipairs(data.hold) do task.spawn(f) end
		local start = tick()
		local stopAt = Steal.Mode == "NX2" and 0.80 or 0.90
		local fired = false

		-- Fase 1
		while stealBusy and Steal.Enabled and alive do
			local t = tick() - start
			if t >= stealStopTime then break end
			setProg(math.clamp(t / Steal.Duration, 0, 1))
			if not prompt.Parent then break end
			local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			if hrp and (hrp.Position - prompt.Parent.Parent.Position).Magnitude > Steal.Radius then break end
			task.wait()
		end

		setProg(stopAt)

		-- Espera acercarse
		local t2 = tick()
		while stealBusy and Steal.Enabled and alive do
			if tick() - t2 > 2.2 then
				data.ready = true
				stealBusy = false
				setProg(0)
				local np, nn = findNearest()
				if np then doSteal(np, nn) end
				return
			end
			if not prompt.Parent then break end
			local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				local d = (hrp.Position - prompt.Parent.Parent.Position).Magnitude
				if d <= stealStopRadius then break end
				if d > Steal.Radius then
					data.ready = true
					stealBusy = false
					setProg(0)
					return
				end
			end
			task.wait()
		end

		-- Fase final
		if stealBusy and Steal.Enabled and alive then
			local fs = tick()
			local fd = math.max(Steal.Duration - stealStopTime, 0.05)
			while true do
				local fp = math.clamp((tick() - fs) / fd, 0, 1)
				setProg(stopAt + fp * (1 - stopAt))
				if fp >= 1 and not fired then
					fired = true
					pcall(function()
						for _, f in ipairs(data.trigger) do task.spawn(f) end
						local r = ReplicatedStorage:FindFirstChild("StealAnimal")
						if r and name then r:FireServer(name) end
						if prompt then prompt:Fire() end
					end)
					break
				end
				task.wait()
			end
		end

		setProg(0)
		data.ready = true
		stealBusy = false
	end)
end

local function stopSteal()
	Steal.Enabled = false
	if stealConn then stealConn:Disconnect() stealConn = nil end
	stealBusy = false
	setProg(0)
	stealBox.Visible = false
end

local function startSteal()
	Steal.Enabled = true
	stealBox.Visible = true
	clampFrame(stealBox)
	if stealConn then return end
	stealConn = RunService.Heartbeat:Connect(function()
		if not Steal.Enabled or stealBusy then return end
		local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not root then return end
		local p, n = findNearest()
		if p then doSteal(p, n) end
	end)
end

local stealToggle
local function paintSteal()
	if not stealToggle then return end
	if Steal.Enabled then
		stealToggle.Text = "ON"
		stealToggle.BackgroundColor3 = C.gold
		stealToggle.TextColor3 = C.white
	else
		stealToggle.Text = "OFF"
		stealToggle.BackgroundColor3 = C.off
		stealToggle.TextColor3 = C.text
	end
end

local function setSteal(v)
	if v then startSteal() else stopSteal() end
	paintSteal()
end

-- ============================================================
-- UI LOGIC
-- ============================================================
local function mask(n)
	if streamerMode then return "---" end
	return tostring(n)
end

local function refreshPowerDelay()
	if mode == "PACKET" then
		powerBox.Text = mask(packetValue)
		delayBox.Text = mask("0.05")
		delayBox.TextEditable = false
		minusD.Visible = false
		plusD.Visible = false
	else
		-- show power in millions for TCP
		local m = tcpPower / 1000000
		powerBox.Text = streamerMode and "---" or (string.format("%g", m) .. "M")
		delayBox.Text = mask(tcpDelay)
		delayBox.TextEditable = true
		minusD.Visible = true
		plusD.Visible = true
	end
end

-- ============================================================
-- AJUSTES (misma GUI, se abre con "=")
-- ============================================================
local SETTINGS_H = 340
local settingsOpen = false
local applyLayout

local settingsPage = New("Frame", {
	Position = UDim2.fromOffset(0, HEADER_H),
	Size = UDim2.new(1, 0, 1, -HEADER_H),
	BackgroundTransparency = 1,
	Visible = false,
	ZIndex = 3,
	Parent = card,
})

local settingsScroll = New("ScrollingFrame", {
	Position = UDim2.fromOffset(14, 4),
	Size = UDim2.new(1, -28, 1, -62),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = C.gold,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ScrollingDirection = Enum.ScrollingDirection.Y,
	ZIndex = 3,
	Parent = settingsPage,
})
New("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = settingsScroll })
New("UIPadding", { PaddingRight = UDim.new(0, 6), Parent = settingsScroll })

local setOrder = 0
local function nextOrder()
	setOrder = setOrder + 1
	return setOrder
end

local function sectionLabel(text)
	New("TextLabel", {
		Size = UDim2.new(1, 0, 0, 16),
		BackgroundTransparency = 1,
		Text = "- " .. text,
		TextColor3 = C.gold,
		TextSize = 9,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		LayoutOrder = nextOrder(),
		ZIndex = 4,
		Parent = settingsScroll,
	})
end

local function settingRow(h)
	local r = New("Frame", {
		Size = UDim2.new(1, 0, 0, h),
		BackgroundColor3 = C.panel,
		BorderSizePixel = 0,
		LayoutOrder = nextOrder(),
		ZIndex = 4,
		Parent = settingsScroll,
	})
	corner(r, 8)
	stroke(r, C.stroke, 1)
	return r
end

local function rowLabel(parent, text)
	return New("TextLabel", {
		Position = UDim2.fromOffset(10, 0),
		Size = UDim2.new(1, -72, 1, 0),
		BackgroundTransparency = 1,
		Text = text,
		TextColor3 = C.text,
		TextSize = 10,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 5,
		Parent = parent,
	})
end

local function toggleRow(text, getState, onClick)
	local r = settingRow(32)
	rowLabel(r, text)
	local b = New("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -8, 0.5, 0),
		Size = UDim2.fromOffset(52, 22),
		BorderSizePixel = 0,
		TextSize = 11,
		Font = Enum.Font.GothamBlack,
		AutoButtonColor = false,
		ZIndex = 5,
		Parent = r,
	})
	corner(b, 6)
	stroke(b, C.stroke, 1)
	local function paint()
		local on = getState()
		b.Text = on and "ON" or "OFF"
		b.BackgroundColor3 = on and C.gold or C.off
		b.TextColor3 = on and C.white or C.text
	end
	b.MouseButton1Click:Connect(function()
		onClick()
		paint()
	end)
	paint()
	return b, paint
end

local function stepRow(text, getText, onStep)
	local r = settingRow(34)
	local lbl = rowLabel(r, text)
	lbl.Size = UDim2.new(1, -140, 1, 0)
	local function mk(txt, x)
		local b = New("TextButton", {
			Position = UDim2.new(1, x, 0.5, -11),
			Size = UDim2.fromOffset(24, 22),
			BackgroundColor3 = C.panel2,
			BorderSizePixel = 0,
			Text = txt,
			TextSize = 14,
			TextColor3 = C.gold,
			Font = Enum.Font.GothamBold,
			AutoButtonColor = false,
			ZIndex = 5,
			Parent = r,
		})
		corner(b, 5)
		return b
	end
	local minus = mk("-", -122)
	local plus = mk("+", -32)
	local val = New("TextLabel", {
		Position = UDim2.new(1, -94, 0.5, -11),
		Size = UDim2.fromOffset(58, 22),
		BackgroundTransparency = 1,
		TextColor3 = C.gold,
		TextSize = 12,
		Font = Enum.Font.GothamBold,
		ZIndex = 5,
		Parent = r,
	})
	local function refresh() val.Text = getText() end
	minus.MouseButton1Click:Connect(function() onStep(-1) refresh() end)
	plus.MouseButton1Click:Connect(function() onStep(1) refresh() end)
	refresh()
	return refresh
end

sectionLabel("INTERFACE")
stepRow("UI SCALE", function()
	return math.floor(uiScaleValue * 100 + 0.5) .. "%"
end, function(d)
	uiScaleValue = math.clamp(math.floor((uiScaleValue + d * 0.1) * 10 + 0.5) / 10, 0.6, 1.5)
	cardScale.Scale = uiScaleValue
	miniScale.Scale = uiScaleValue
	saveCfg("uiScale", uiScaleValue)
	clampFrame(card)
	clampFrame(mini)
	settleClamp(card, "pos")
	settleClamp(mini, "pos")
end)
toggleRow("Streamer Mode", function() return streamerMode end, function()
	streamerMode = not streamerMode
	saveCfg("streamerMode", streamerMode)
	refreshPowerDelay()
end)

sectionLabel("AUTOMATION")
stealToggle = toggleRow("Auto Steal", function() return Steal.Enabled end, function()
	setSteal(not Steal.Enabled)
	saveCfg("stealEnabled", Steal.Enabled)
end)
toggleRow("Auto CFrame on Carry", function() return cframeCarry end, function()
	cframeCarry = not cframeCarry
	saveCfg("cframeCarry", cframeCarry)
end)
toggleRow("Auto CFrame Walk", function() return cframeWalk end, function()
	cframeWalk = not cframeWalk
	saveCfg("cframeWalk", cframeWalk)
end)

toggleRow("Auto Switch on Carry", function() return autoSwitch end, function()
	autoSwitch = not autoSwitch
	saveCfg("autoSwitchCarry", autoSwitch)
	if autoSwitch then applyAutoSwitch() end
end)
local function cycleVer(cur, d)
	local idx = table.find(VER_LIST, cur) or 1
	return VER_LIST[((idx - 1 + d) % #VER_LIST) + 1]
end
stepRow("SWITCH NORMAL", function() return switchIdle end, function(d)
	switchIdle = cycleVer(switchIdle, d)
	saveCfg("switchIdle", switchIdle)
	applyAutoSwitch()
end)
stepRow("SWITCH CARRY", function() return switchCarry end, function(d)
	switchCarry = cycleVer(switchCarry, d)
	saveCfg("switchCarry", switchCarry)
	applyAutoSwitch()
end)

local carryRow = settingRow(24)
local carryLbl = New("TextLabel", {
	Position = UDim2.fromOffset(10, 0),
	Size = UDim2.new(1, -20, 1, 0),
	BackgroundTransparency = 1,
	Text = "CARRYING: NO",
	TextColor3 = C.dim,
	TextSize = 9,
	Font = Enum.Font.Code,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 5,
	Parent = carryRow,
})
task.spawn(function()
	while alive do
		if settingsOpen then
			carryLbl.Text = isCarrying() and "CARRYING: YES" or "CARRYING: NO"
		end
		task.wait(0.25)
	end
end)

sectionLabel("CFRAME")
stepRow("STUDS", function()
	return tostring(studsValue)
end, function(d)
	studsValue = math.clamp(studsValue + d, 0, 100)
	saveCfg("studs", studsValue)
end)
stepRow("DELAY", function()
	return string.format("%.2fs", delayWalk)
end, function(d)
	delayWalk = math.clamp(math.floor((delayWalk + d * 0.01) * 100 + 0.5) / 100, 0.01, 2)
	saveCfg("walkDelay", delayWalk)
end)

local backBtn = New("TextButton", {
	Position = UDim2.new(0, 14, 1, -46),
	Size = UDim2.new(1, -28, 0, 38),
	BackgroundColor3 = C.off,
	BorderSizePixel = 0,
	Text = "BACK",
	TextSize = 13,
	TextColor3 = C.text,
	Font = Enum.Font.GothamBlack,
	AutoButtonColor = false,
	ZIndex = 4,
	Parent = settingsPage,
})
corner(backBtn, 10)
stroke(backBtn, C.stroke, 1.2)
backBtn.MouseButton1Click:Connect(function()
	settingsOpen = false
	applyLayout()
end)

paintVersions = function()
	local current = (mode == "PACKET") and packetMode or tcpMode
	for name, b in pairs(verButtons) do
		local sel = name == current
		b.BackgroundColor3 = sel and C.gold or C.off
		b.TextColor3 = sel and C.white or C.text
		local st = b:FindFirstChildOfClass("UIStroke")
		if st then st.Color = sel and C.goldDim or C.stroke end
	end
end

setVersion = function(name)
	local was = running
	if was then stopRun() end
	if mode == "PACKET" then
		if not PACKET_MODES[name] then return end
		packetMode = name
		packetValue = PACKET_MODES[name]
		saveCfg("packetMode", packetMode)
		saveCfg("packetPower", packetValue)
	else
		local t = TCP_MODES[name]
		if not t then return end
		tcpMode = name
		tcpPower = t.power
		tcpDelay = t.delay
		tcpCache = nil
		saveCfg("tcpMode", tcpMode)
		saveCfg("tcpPower", tcpPower)
		saveCfg("tcpDelay", tcpDelay)
	end
	paintVersions()
	refreshPowerDelay()
	if was then startRun() paintRun() end
end

applyLayout = function()
	keyRow.Position = UDim2.fromOffset(0, 0)
	local actY = HEADER_H + 124
	actBtn.Position = UDim2.fromOffset(14, actY)
	tabRow.Visible = not settingsOpen
	verRow.Visible = not settingsOpen
	body.Visible = not settingsOpen
	actBtn.Visible = not settingsOpen
	settingsPage.Visible = settingsOpen
	sBtn.BackgroundColor3 = settingsOpen and C.gold or C.panel
	sBtn.TextColor3 = settingsOpen and C.white or C.dim
	card.Size = UDim2.fromOffset(CARD_W, settingsOpen and SETTINGS_H or (actY + 40 + 14))
	clampFrame(card)
	settleClamp(card, "pos")
end

paintTabs = function()
	if mode == "TCP" then
		tcpTab.BackgroundColor3 = C.white
		tcpTab.TextColor3 = C.black
		packetTab.BackgroundColor3 = Color3.fromRGB(226, 226, 230)
		packetTab.TextColor3 = Color3.fromRGB(120, 120, 128)
	else
		packetTab.BackgroundColor3 = C.white
		packetTab.TextColor3 = C.black
		tcpTab.BackgroundColor3 = Color3.fromRGB(226, 226, 230)
		tcpTab.TextColor3 = Color3.fromRGB(120, 120, 128)
	end
	rebuildVerButtons()
	refreshPowerDelay()
	applyLayout()
end

paintRun = function()
	if running then
		actBtn.BackgroundColor3 = C.red
		actBtn.Text = "STOP"
		miniAct.BackgroundColor3 = C.red
		miniAct.Text = "STOP"
	else
		actBtn.BackgroundColor3 = C.off
		actBtn.Text = "ACTIVATE"
		miniAct.BackgroundColor3 = C.off
		miniAct.Text = "ACTIVATE"
	end
end

local function paintS()
	refreshPowerDelay()
end

local function paintLock()
	if dragLocked then
		lockBtn.BackgroundColor3 = C.gold
		lockBtn.TextColor3 = C.white
	else
		lockBtn.BackgroundColor3 = C.panel
		lockBtn.TextColor3 = C.dim
	end
end

local function setMinimized(state)
	minimized = state and true or false
	saveCfg("minimized", minimized)
	card.Visible = not minimized
	mini.Visible = minimized
	if minimized then
		mini.Position = card.Position
	else
		card.Position = mini.Position
	end
	local f = minimized and mini or card
	clampFrame(f)
	settleClamp(f)
	saveCfg("pos", { f.Position.X.Scale, f.Position.X.Offset, f.Position.Y.Scale, f.Position.Y.Offset })
end

local function setMode(m)
	if m ~= "TCP" and m ~= "PACKET" then return end
	local was = running
	if was then stopRun() end
	mode = m
	saveCfg("mode", mode)
	paintTabs()
	applyAutoSwitch()
	if was then startRun() paintRun() end
end

local function setRunning(v)
	if v then
		if mode == "PACKET" then
			packetRemote = getPacketRemote()
			if not packetRemote then
				running = false
				paintRun()
				return
			end
		else
			tcpRemote = getTcpRemote()
			if not tcpRemote then
				running = false
				paintRun()
				return
			end
		end
		startRun()
	else
		stopRun()
	end
	paintRun()
end

-- events
tcpTab.MouseButton1Click:Connect(function() setMode("TCP") end)
packetTab.MouseButton1Click:Connect(function() setMode("PACKET") end)

actBtn.MouseButton1Click:Connect(function() setRunning(not running) end)
miniAct.MouseButton1Click:Connect(function() setRunning(not running) end)

minBtn.MouseButton1Click:Connect(function() setMinimized(true) end)
title.MouseButton1Click:Connect(function() setMinimized(true) end)
miniLogo.MouseButton1Click:Connect(function() setMinimized(false) end)

sBtn.MouseButton1Click:Connect(function()
	settingsOpen = not settingsOpen
	applyLayout()
end)

lockBtn.MouseButton1Click:Connect(function()
	dragLocked = not dragLocked
	saveCfg("dragLocked", dragLocked)
	paintLock()
end)

local function adjustPower(delta)
	if mode == "PACKET" then
		packetValue = math.clamp(packetValue + delta, PACKET_MIN, PACKET_MAX)
		saveCfg("packetPower", packetValue)
	else
		tcpPower = math.clamp(tcpPower + delta * 100000, TCP_POWER_MIN, TCP_POWER_MAX)
		tcpCache = nil
		saveCfg("tcpPower", tcpPower)
	end
	refreshPowerDelay()
	if running then stopRun() startRun() paintRun() end
end

minusP.MouseButton1Click:Connect(function() adjustPower(mode == "PACKET" and -1000 or -1) end)
plusP.MouseButton1Click:Connect(function() adjustPower(mode == "PACKET" and 1000 or 1) end)

powerBox.FocusLost:Connect(function()
	if streamerMode then refreshPowerDelay() return end
	if mode == "PACKET" then
		local n = tonumber((powerBox.Text or ""):gsub("[^%d]", ""))
		if n then
			packetValue = math.clamp(math.floor(n), PACKET_MIN, PACKET_MAX)
			saveCfg("packetPower", packetValue)
		end
	else
		local t = (powerBox.Text or ""):gsub("[Mm]", "")
		local n = tonumber(t)
		if n then
			if n < 1000 then n = n * 1000000 end -- treat as millions if small
			tcpPower = math.clamp(math.floor(n), TCP_POWER_MIN, TCP_POWER_MAX)
			tcpCache = nil
			saveCfg("tcpPower", tcpPower)
		end
	end
	refreshPowerDelay()
end)

minusD.MouseButton1Click:Connect(function()
	if mode ~= "TCP" then return end
	tcpDelay = math.clamp(math.floor((tcpDelay - 0.01) * 100 + 0.5) / 100, TCP_DELAY_MIN, TCP_DELAY_MAX)
	saveCfg("tcpDelay", tcpDelay)
	refreshPowerDelay()
end)
plusD.MouseButton1Click:Connect(function()
	if mode ~= "TCP" then return end
	tcpDelay = math.clamp(math.floor((tcpDelay + 0.01) * 100 + 0.5) / 100, TCP_DELAY_MIN, TCP_DELAY_MAX)
	saveCfg("tcpDelay", tcpDelay)
	refreshPowerDelay()
end)
delayBox.FocusLost:Connect(function()
	if mode ~= "TCP" or streamerMode then refreshPowerDelay() return end
	local n = tonumber(delayBox.Text)
	if n then
		tcpDelay = math.clamp(n, TCP_DELAY_MIN, TCP_DELAY_MAX)
		saveCfg("tcpDelay", tcpDelay)
	end
	refreshPowerDelay()
end)

-- keybind listen
local listening = false
keyBtn.MouseButton1Click:Connect(function()
	if listening then return end
	listening = true
	keyBtn.Text = "?"
end)

UserInputService.InputBegan:Connect(function(input, gp)
	if listening then
		if gp then return end
		if input.KeyCode and input.KeyCode ~= Enum.KeyCode.Unknown then
			toggleKey = input.KeyCode
			listening = false
			keyBtn.Text = toggleKey.Name
			saveCfg("key", toggleKey.Name)
		end
		return
	end
	if gp or UserInputService:GetFocusedTextBox() then return end
	if input.KeyCode == toggleKey then
		setRunning(not running)
	end
end)

-- drag
local function makeDrag(frame, posKey, canStart)
	local dragging, startPos, startMouse
	frame.InputBegan:Connect(function(i)
		if dragLocked then return end
		if canStart and not canStart(i) then return end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, startPos, startMouse = true, frame.Position, i.Position
		end
	end)
	UserInputService.InputChanged:Connect(function(i)
		if dragging and not dragLocked and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - startMouse
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
				clampFrame(frame)
		end
	end)
	UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			if dragging then
				saveCfg(posKey or "pos", { frame.Position.X.Scale, frame.Position.X.Offset, frame.Position.Y.Scale, frame.Position.Y.Offset })
			end
			dragging = false
		end
	end)
end
makeDrag(card, "pos", function(i)
	if not settingsOpen then return true end
	return (i.Position.Y - card.AbsolutePosition.Y) <= HEADER_H * cardScale.Scale
end)
makeDrag(mini)
makeDrag(stealBox, "stealPos")

_G.__resselmyMulti = {
	Destroy = function()
		alive = false
		stopRun()
		stopSteal()
		pcall(function() gui:Destroy() end)
		_G.__resselmyMulti = nil
	end,
}

-- Auto Switch watcher: reacciona solo cuando cambia el estado de carry
do
	local lastCarry = nil
	task.spawn(function()
		while alive do
			local c = isCarrying()
			if c ~= lastCarry then
				lastCarry = c
				applyAutoSwitch()
			end
			task.wait(0.1)
		end
	end)
end

-- init
paintTabs()
paintRun()
paintS()
paintLock()
if cfg.stealEnabled == true then setSteal(true) end
setMinimized(minimized)

local function clampAll()
	clampFrame(card)
	clampFrame(mini)
	clampFrame(stealBox)
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(clampAll)
task.defer(clampAll)

task.spawn(function()
	packetRemote = getPacketRemote()
	tcpRemote = getTcpRemote()
end)