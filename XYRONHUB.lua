-- XYRON PACKET LAGGER (Professional Black, White, Grey & Silver UI style) + CFrame Walk
-- Professional Hub GUI kept + fixed CFrame Walk toggle
-- Packet logic updated to Rosa style (payload created once)

local Players      = game:GetService("Players")
local UIS          = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RS           = game:GetService("ReplicatedStorage")
local HttpService  = game:GetService("HttpService")
local RunService   = game:GetService("RunService")
local SoundService = game:GetService("SoundService")

local LP = Players.LocalPlayer
local pg = LP:WaitForChild("PlayerGui")
local player = LP

local CONFIG_FILE = "XyronPacketLagger_Config.json"

-- ============================================================
-- SFX
-- ============================================================
local sfxFolder = Instance.new("Folder")
sfxFolder.Name = "XyronPacketLaggerSFX"
sfxFolder.Parent = SoundService

local function makeSfx(name, id, vol, pitch)
	local s = Instance.new("Sound")
	s.Name = name
	s.SoundId = "rbxassetid://" .. tostring(id)
	s.Volume = vol or 0.5
	s.PlaybackSpeed = pitch or 1
	s.Parent = sfxFolder
	return s
end

local SFX = {
	Click   = makeSfx("Click",   9114282417, 0.35, 1.0),
	Hover   = makeSfx("Hover",   9114294822, 0.15, 1.4),
	Start   = makeSfx("Start",   9114300981, 0.55, 0.9),
	Stop    = makeSfx("Stop",    9114303932, 0.45, 0.75),
	Toggle  = makeSfx("Toggle",  9114307441, 0.40, 1.2),
	Keybind = makeSfx("Keybind", 9114310303, 0.40, 1.6),
	Saved   = makeSfx("Saved",   9114313755, 0.40, 1.3),
	Error   = makeSfx("Error",   9114316718, 0.40, 0.6),
}

local function playSfx(name)
	local s = SFX[name]
	if not s then return end
	s:Stop()
	s:Play()
end

local function tw(o, p, t, e)
	TweenService:Create(o, TweenInfo.new(t or 0.12, e or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), p):Play()
end

-- ============================================================
-- FPS / PING
-- ============================================================
local fps, ping = 60, 0
local fF, lT = 0, tick()
RunService.RenderStepped:Connect(function()
	fF = fF + 1
	local n = tick()
	if n - lT >= 1 then
		fps = math.floor(fF / (n - lT))
		fF, lT = 0, n
		pcall(function()
			local p = LP:GetNetworkPing()
			if p and p > 0 then
				ping = math.floor(p * 1000)
			end
		end)
	end
end)

-- ============================================================
-- CONFIG
-- ============================================================
local SIZE_MIN, SIZE_MAX = 20, 80
local DRAG_SENS = 0.5

local def = {
	power = 10000,
	size = 70,
	kb = "G",
	solid = true,
	locked = false,
	wallpaper = "",
	hidePower = false,
	walkStuds = 8,
	walkDelay = 0.1,
}
local cfg = {}
for k, v in pairs(def) do cfg[k] = v end

pcall(function()
	if isfile and isfile(CONFIG_FILE) then
		for k, v in pairs(HttpService:JSONDecode(readfile(CONFIG_FILE))) do
			if cfg[k] ~= nil then cfg[k] = v end
		end
	end
end)
cfg.size = math.clamp(cfg.size, SIZE_MIN, SIZE_MAX)
cfg.walkStuds = math.clamp(math.floor(cfg.walkStuds or 8), 1, 500)
cfg.walkDelay = math.clamp(cfg.walkDelay or 0.1, 0.01, 2)

local function save()
	pcall(function()
		if writefile then
			writefile(CONFIG_FILE, HttpService:JSONEncode(cfg))
		end
	end)
end

-- ============================================================
-- STATE
-- ============================================================
local lagging = false
local lagThread
local listening = nil
local Event

-- CFrame Walk
local walking = false
local walkThread = nil

-- ============================================================
-- CFRAME WALK CONTROLLER (reliable)
-- ============================================================
local function setWalking(state)
	walking = state == true

	if walking then
		if not walkThread then
			walkThread = task.spawn(function()
				while walking do
					local char = player.Character
					local hrp  = char and char:FindFirstChild("HumanoidRootPart")
					local hum  = char and char:FindFirstChildOfClass("Humanoid")
					if hrp and hum then
						local dir = hum.MoveDirection
						if dir.Magnitude > 0.1 then
							pcall(function()
								hrp.CFrame = hrp.CFrame + dir * cfg.walkStuds
							end)
						end
					end
					task.wait(cfg.walkDelay)
				end
				walkThread = nil
			end)
		end
	else
		walking = false
	end
end

-- ============================================================
-- FIND EVENT
-- ============================================================
do
	local ok, net = pcall(function()
		local pkgs = RS:WaitForChild("Packages", 5)
		return pkgs and pkgs:WaitForChild("Net", 5)
	end)
	if ok and net then
		local kids = net:GetChildren()
		Event = kids[6]
	end
	if not Event then
		warn("[XYRON] Event not found – lagger will not work")
	end
end

-- ============================================================
-- PALETTE (Professional Black, White, Silver & Grey)
-- ============================================================
local C = {
	panel   = Color3.fromRGB(12, 12, 15),     -- Negro profundo metálico
	card    = Color3.fromRGB(22, 22, 26),     -- Gris muy oscuro
	row     = Color3.fromRGB(30, 30, 36),     -- Gris base de filas
	rowHov  = Color3.fromRGB(44, 44, 54),     -- Gris hover claro
	stroke  = Color3.fromRGB(80, 84, 98),     -- Gris plateado para bordes
	text    = Color3.fromRGB(255, 255, 255),  -- Blanco puro
	muted   = Color3.fromRGB(180, 185, 200),  -- Plata claro para subtítulos
	dim     = Color3.fromRGB(110, 115, 130),  -- Gris atenuado
	greyBg  = Color3.fromRGB(45, 48, 60),     -- Fondo de botones secundarios
	greyBgH = Color3.fromRGB(65, 70, 85),     -- Hover de botones secundarios
	greyTxt = Color3.fromRGB(220, 225, 240),  -- Texto secundario
	silver  = Color