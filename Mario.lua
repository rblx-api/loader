--[[
	SKY DNS  ·  PlanetaGUI (motor Vallowt)
	------------------------------------------------------------
	Se conserva el motor completo de GG Vallowt (resolución del remote
	Net, payload buffer, FireServer, start/stop) y TODA la interfaz se
	reemplaza por la de PlanetaGUI / Sky DNS (planeta con agua, anillo y
	agujero negro animado, botón Activate con relleno, cajas Power/Delay,
	keybind, menú Ajustes con Color / Font / Size, minimizar y candado).

	Controles:
	  · Botón Activate / Deactivate  → enciende o apaga el motor DNS.
	  · Power (MB) y Delay (s)       → alimentan Engine.power / Engine.delay.
	  · Keybind                      → toca la caja y presiona la tecla
	                                   deseada. Backspace/Esc = cancelar,
	                                   Delete = sin keybind.
	  · Flechita (arriba derecha)    → minimiza.
	  · Candado                      → bloquea / desbloquea el arrastre.
	  · Ajustes (tres deslizadores)  → Color, Font y Size.
	  · RightControl                 → minimiza (configurable en CONFIG).

	Pega este archivo completo en un LocalScript
	(StarterPlayer > StarterPlayerScripts) y dale Play.
]]

---------------------------------------------------------------------
-- Servicios base
---------------------------------------------------------------------
local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService      = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local playerGui   = LocalPlayer:WaitForChild("PlayerGui")

local function randName()
	local alpha = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	local t = {}
	for i = 1, 12 do
		local k = math.random(1, #alpha)
		t[i] = string.sub(alpha, k, k)
	end
	return table.concat(t)
end

local function hostGui()
	local ok, h = pcall(function() return gethui() end)
	if ok and typeof(h) == "Instance" then return h end
	return playerGui
end

local ENV = (type(getgenv) == "function") and getgenv() or _G
do
	for _, key in ipairs({ "__planetagui", "__vallowt_dns_gui" }) do
		local prev = ENV[key]
		if typeof(prev) == "Instance" then
			pcall(function() prev:Destroy() end)
		end
	end
end

-- Archivo de guardado de ajustes
local Persist = { file = "skydns.json", pending = false }

pcall(function()
	game:GetService("NetworkClient"):SetOutgoingKBPSLimit(math.huge)
end)

-- ============================================================
-- PAYLOAD ENGINE (motor de GG Vallowt, intacto)
-- ============================================================
local Engine = {}
Engine.running    = false
Engine.thread     = nil
Engine.remote     = nil
Engine.fires      = 0
Engine.lastError  = nil
Engine.power      = 4000000
Engine.delay      = 0.17
Engine.custom     = 0.17
Engine.customPower = 4000000
Engine.carryDelay = 0.09
Engine.carryPower = 3150000
Engine.method     = 2
Engine.autoCarry  = false
Engine.carry      = false
Engine.streamer   = false
Engine.autoGrab   = false
Engine.cframeWalk = false
Engine.cache      = nil
Engine.cacheKey   = nil

local function getRemote()
	local NAME = "c6425381-a7ec-4433-aaf9-4992e641a82c"
	local KIND = "auto"
	local IDENTITY = 8
	local MEMORY_CATEGORY = "Packages.Net"
	local TIMEOUT = 13
	local ORDER = { "RemoteEvent", "RemoteFunction", "UnreliableRemoteEvent" }
	local store = getgenv and select(2, pcall(getgenv)) or nil
	local cacheKey = NAME .. "/" .. KIND
	if type(store) == "table" then
		local hit = rawget(store, "__getRemoteCache")
		if type(hit) == "table" and hit[cacheKey] then
			return hit[cacheKey].name, hit[cacheKey].remote
		end
	end
	local setIdentity = setthreadidentity or setidentity or set_thread_identity
	local getIdentity = getthreadidentity or getidentity or get_thread_identity
	local BLOCK = {
		"cloneref","getrenv","getgenv","getreg","getgc","getupvalues","getupvalue","setupvalue",
		"getconstants","getproto","getnamecallmethod","setnamecallmethod","superflow_bytecode",
		"hookfunction","hookmetamethod","newcclosure","clonefunction","getrawmetatable",
		"setrawmetatable","setreadonly","isreadonly","getsenv","getcallingscript",
		"getscriptclosure","getinstances","getnilinstances","getloadedmodules","getconnections",
		"firesignal","checkcaller","islclosure","iscclosure","setthreadidentity",
		"getthreadidentity","request","http_request","setclipboard","writefile","readfile",
		"listfiles","loadstring","decompile","saveinstance","gethui","identifyexecutor","syn",
	}
	local STANDARD = {
		"assert","error","pcall","xpcall","select","type","typeof","tostring","tonumber","ipairs",
		"pairs","next","rawget","rawset","rawequal","setmetatable","getmetatable","unpack","print",
		"warn","require","getfenv","setfenv","string","table","math","os","coroutine","debug",
		"bit32","buffer","utf8","task","game","workspace","Instance","Enum","Vector2","Vector3",
		"CFrame","Color3","UDim","UDim2","Ray","TweenInfo","NumberRange","Random","DateTime",
		"tick","time","wait","spawn",
	}
	local function dirtyNames(env)
		local found = {}
		for _, key in ipairs(BLOCK) do
			local ok, value = pcall(function() return env[key] end)
			if ok and value ~= nil then table.insert(found, key) end
		end
		return found
	end
	local cleanEnv
	do
		local renv
		if getrenv then
			local ok, env = pcall(getrenv)
			if ok and type(env) == "table" then renv = env end
		end
		if renv and #dirtyNames(renv) == 0 then
			cleanEnv = renv
		else
			local source = renv or (getgenv and getgenv()) or _G
			local env = {}
			pcall(function() for key, value in pairs(source) do env[key] = value end end)
			for _, key in ipairs(STANDARD) do
				if env[key] == nil then
					local ok, value = pcall(function() return source[key] end)
					if ok then env[key] = value end
				end
			end
			for _, key in ipairs(BLOCK) do env[key] = nil end
			env._G = env
			env.shared = {}
			env.script = nil
			for _, key in ipairs({"pcall","getfenv","type","typeof","table","string"}) do
				if env[key] == nil then env = nil break end
			end
			cleanEnv = env
		end
	end
	if not cleanEnv then return nil, "no usable clean environment" end
	local function scrub(fn)
		if setfenv then pcall(setfenv, fn, cleanEnv) end
		return fn
	end
	local function onCleanThread(fn)
		local out, failure, finished
		local callerIdentity
		if getIdentity then
			local ok, value = pcall(getIdentity)
			if ok and type(value) == "number" then callerIdentity = value end
		end
		local function restore()
			if setIdentity and callerIdentity then pcall(setIdentity, callerIdentity) end
		end
		local body = function()
			if setIdentity then pcall(setIdentity, IDENTITY) end
			if setfenv then pcall(setfenv, 0, cleanEnv) end
			if debug and debug.setmemorycategory then pcall(debug.setmemorycategory, MEMORY_CATEGORY) end
			local ok, result = pcall(fn)
			if ok then out = result else failure = result end
			finished = true
		end
		scrub(body)
		local thread = coroutine.create(body)
		local resumed, err = coroutine.resume(thread)
		restore()
		if not resumed then return nil, tostring(err) end
		local waited = 0
		while not finished and waited < TIMEOUT do
			task.wait(0.05)
			waited += 0.05
			restore()
		end
		restore()
		if not finished then return nil, "no answer after " .. TIMEOUT .. "s" end
		return out, failure
	end
	local function looksLikeNet(value)
		if type(value) ~= "table" then return false end
		local ok, result = pcall(function()
			return type(rawget(value, "RemoteEvent")) == "function"
				and type(rawget(value, "RemoteFunction")) == "function"
		end)
		return ok and result == true
	end
	local Net
	if getgc then
		local ok, objects = pcall(getgc, true)
		if ok and type(objects) == "table" then
			for _, obj in ipairs(objects) do
				if looksLikeNet(obj) then Net = obj break end
			end
		end
	end
	if not Net then
		local packages = game:GetService("ReplicatedStorage"):FindFirstChild("Packages")
		local module = packages and packages:FindFirstChild("Net")
		if not module then return nil, "ReplicatedStorage.Packages.Net is not here" end
		local require1 = function() return require(module) end
		scrub(require1)
		local result = onCleanThread(require1)
		if not looksLikeNet(result) then return nil, "could not get a working Net table" end
		Net = result
	end
	local kinds = (KIND == "auto") and ORDER or { KIND }
	local reasons = {}
	for _, kind in ipairs(kinds) do
		local getter = rawget(Net, kind)
		if type(getter) ~= "function" then
			table.insert(reasons, kind .. ": no such getter")
		else
			local call = function() return getter(Net, NAME) end
			scrub(call)
			local remote, failure = onCleanThread(call)
			if remote ~= nil then
				local full = tostring(remote)
				pcall(function() full = remote.Name end)
				if type(store) == "table" then
					local cache = rawget(store, "__getRemoteCache")
					if type(cache) ~= "table" then
						cache = {}
						pcall(function() store.__getRemoteCache = cache end)
					end
					cache[cacheKey] = { name = full, remote = remote }
				end
				return full, remote
			end
			table.insert(reasons, kind .. ": " .. tostring(failure))
		end
	end
	return nil, "no remote named " .. NAME .. " -- " .. table.concat(reasons, " | ")
end

if getgenv then
	getgenv().getRemote = getRemote
end

local function resolveVallowt()
	local ok, r = pcall(function()
		local pkgs = game:GetService("ReplicatedStorage"):WaitForChild("Packages", 5)
		if not pkgs then return nil end
		local net = pkgs:WaitForChild("Net", 5)
		if not net then return nil end
		return net:GetChildren()[809]
	end)
	if ok and typeof(r) == "Instance" then return r end
	return nil
end

local function resolveLegacy()
	local ok, r = pcall(function()
		return game.ReplicatedStorage.Packages.Net:GetChildren()[6]
	end)
	if ok and typeof(r) == "Instance" then return r end
	return nil
end

local function resolveHashed()
	local ok, _, remote = pcall(getRemote)
	if ok and typeof(remote) == "Instance" then return remote end
	return nil
end

local function resolveRemote()
	return resolveVallowt() or resolveLegacy() or resolveHashed()
end

Engine.resolving = false
local function tryResolveAsync()
	if Engine.resolving then return end
	Engine.resolving = true
	task.spawn(function()
		local r = resolveRemote()
		if r then Engine.remote = r end
		Engine.resolving = false
	end)
end

local function buildBuffer(n)
	local ok, b = pcall(function() return buffer.create(n) end)
	if ok and b then return b end
	return string.rep("\0", n)
end

function Engine.buildCurrent()
	local n = Engine.power
	local key = tostring(n)
	if Engine.cache ~= nil and Engine.cacheKey == key then return Engine.cache end
	Engine.cache = buildBuffer(n)
	Engine.cacheKey = key
	return Engine.cache
end

function Engine.fireOnce()
	if not Engine.remote then
		Engine.lastError = "no remote"
		return false
	end
	local payload = Engine.buildCurrent()
	if payload == nil then
		Engine.lastError = "no payload"
		return false
	end
	local ok, err = pcall(function() Engine.remote:FireServer(payload) end)
	if ok then
		Engine.fires += 1
		Engine.lastError = nil
		return true
	else
		Engine.lastError = tostring(err)
		return false
	end
end

function Engine.start()
	if Engine.running then return end
	Engine.running = true
	tryResolveAsync()
	Engine.thread = task.spawn(function()
		while Engine.running do
			if Engine.remote then
				pcall(Engine.fireOnce)
				if Engine.delay > 0 then
					task.wait(Engine.delay)
				else
					RunService.Heartbeat:Wait()
				end
			else
				tryResolveAsync()
				task.wait(0.2)
			end
		end
	end)
end

function Engine.stop()
	Engine.running = false
	if Engine.thread then pcall(task.cancel, Engine.thread) end
	Engine.thread = nil
end

-- ============================================================
-- CONFIG (PlanetaGUI / Sky DNS)
-- ============================================================
local CONFIG = {
	Nombre = "Sky DNS",
	Tamano = 1,
	Fuente = "Fredoka",
	Color = Color3.fromRGB(34, 148, 255),
	Keybind = Enum.KeyCode.F,
	TeclaMinimizar = Enum.KeyCode.RightControl,

	ImagenFondo = "",
	FondoAnimado = true,

	Power = 4,      -- en MB (4 = 4.000.000 bytes, lo mismo que Vallowt)
	Delay = 0.17,   -- segundos entre disparos

	AlActivar = function(activo, power, delay)
		Engine.customPower = math.clamp(math.floor(power * 1000000 + 0.5), 100000, 50000000)
		Engine.power = Engine.customPower
		Engine.custom = math.clamp(delay, 0.01, 10)
		Engine.delay = Engine.custom
		if activo then
			Engine.start()
		else
			Engine.stop()
		end
	end,

	AlCambiar = function(nombre, valor)
		if nombre == "Power" then
			Engine.customPower = math.clamp(math.floor(valor * 1000000 + 0.5), 100000, 50000000)
			Engine.power = Engine.customPower
		elseif nombre == "Delay" then
			Engine.custom = math.clamp(valor, 0.01, 10)
			Engine.delay = Engine.custom
		end
	end,
}

local FUENTES = {
	{ "Fredoka", "FredokaOne", 1 },
	{ "Gotham", "GothamBlack", 0.9 },
	{ "Luckiest", "LuckiestGuy", 0.88 },
	{ "Bangers", "Bangers", 1.05 },
	{ "Michroma", "Michroma", 0.9 },
	{ "Arcade", "Arcade", 0.62 },
	{ "Creepster", "Creepster", 1.1 },
	{ "Marker", "PermanentMarker", 1.1 },
	{ "Sarpanch", "Sarpanch", 1.25 },
	{ "Gothic", "GrenzeGotisch", 1.45 },
	{ "Indie", "IndieFlower", 1.35 },
	{ "Oswald", "Oswald", 1.2 },
}

local COLORES = {
	Color3.fromRGB(34, 148, 255),
	Color3.fromRGB(0, 208, 220),
	Color3.fromRGB(40, 210, 120),
	Color3.fromRGB(255, 160, 36),
	Color3.fromRGB(255, 64, 76),
	Color3.fromRGB(255, 92, 176),
	Color3.fromRGB(148, 88, 255),
	Color3.fromRGB(208, 220, 242),
}

-- Cargar ajustes guardados (skydns.json)
do
	local ok, dados = pcall(function()
		if type(isfile) ~= "function" or type(readfile) ~= "function" then return nil end
		if not isfile(Persist.file) then return nil end
		return HttpService:JSONDecode(readfile(Persist.file))
	end)
	if ok and type(dados) == "table" then
		if type(dados.power) == "number" then
			CONFIG.Power = math.clamp(dados.power, 0.1, 50)
		end
		if type(dados.delay) == "number" then
			CONFIG.Delay = math.clamp(dados.delay, 0.01, 10)
		end
		if type(dados.size) == "number" then
			CONFIG.Tamano = math.clamp(dados.size, 0.6, 1.6)
		end
		if type(dados.color) == "table" and #dados.color == 3 then
			CONFIG.Color = Color3.fromRGB(dados.color[1], dados.color[2], dados.color[3])
		end
		if type(dados.font) == "string" then
			for _, f in ipairs(FUENTES) do
				if f[1] == dados.font then
					CONFIG.Fuente = f[1]
					break
				end
			end
		end
		if dados.keybind == false then
			CONFIG.Keybind = nil
		elseif type(dados.keybind) == "string" and dados.keybind ~= "" then
			local okk, kc = pcall(function() return Enum.KeyCode[dados.keybind] end)
			if okk and typeof(kc) == "EnumItem" then
				CONFIG.Keybind = kc
			end
		end
	end
end

-- si había una Sky DNS / Neptuno anterior, se elimina
for _, nombre in ipairs({ "SkyDNSGUI", "NeptunoGUI" }) do
	local anterior = playerGui:FindFirstChild(nombre)
	if anterior then anterior:Destroy() end
end

---------------------------------------------------------------------
-- Medidas
---------------------------------------------------------------------
local ANCHO, ALTO = 300, 214
local ALTO_MINI = 118
local BX, BY = 150, 84
local CX, CY = 27, 23
local D = 92
local ESCALA_PLANETA = 0.6
local ANCHO_LADO = 264
local SEPARACION = 10
local TAMANO_MIN, TAMANO_MAX = 0.6, 1.6

local NIVEL_AGUA = 0.7
local OLEAJE = 0.34

local INCLINACION = math.rad(-18)
local COS_A, SEN_A = math.cos(INCLINACION), math.sin(INCLINACION)

local MEDIO = Vector2.new(0.5, 0.5)
local CENTRO = UDim2.fromScale(0.5, 0.5)
local TODO = UDim2.fromScale(1, 1)
local REDONDO = UDim.new(0.5, 0)

local BLANCO = Color3.new(1, 1, 1)
local PLATA = Color3.fromRGB(214, 220, 236)
local ACERO = Color3.fromRGB(84, 92, 120)
local ACERO_OSCURO = Color3.fromRGB(30, 33, 48)
local NEGRO = Color3.fromRGB(3, 3, 7)
local TEXTO = Color3.fromRGB(244, 247, 255)
local TEXTO_SUAVE = Color3.fromRGB(184, 192, 214)
local TINTA = Color3.fromRGB(4, 5, 12)
local VIDRIO = 0.3

---------------------------------------------------------------------
-- Ayudantes
---------------------------------------------------------------------
local function crear(clase, props, padre)
	local obj = Instance.new(clase)
	if obj:IsA("GuiObject") then
		obj.BorderSizePixel = 0
	end
	for nombre, valor in pairs(props) do
		obj[nombre] = valor
	end
	obj.Parent = padre
	return obj
end

local function esquina(obj, radio)
	return crear("UICorner", { CornerRadius = radio }, obj)
end

local function borde(obj, grosor, transparencia)
	return crear("UIStroke", {
		Thickness = grosor,
		Transparency = transparencia or 0,
		Color = BLANCO,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, obj)
end

local function animar(obj, segundos, metas, estilo, sentido)
	local tween = TweenService:Create(
		obj,
		TweenInfo.new(segundos, estilo or Enum.EasingStyle.Quad, sentido or Enum.EasingDirection.Out),
		metas
	)
	tween:Play()
	return tween
end

local function serieColor(puntos)
	local lista = {}
	for i, p in ipairs(puntos) do
		lista[i] = ColorSequenceKeypoint.new(p[1], p[2])
	end
	return ColorSequence.new(lista)
end

local function serieNumero(puntos)
	local lista = {}
	for i, p in ipairs(puntos) do
		lista[i] = NumberSequenceKeypoint.new(p[1], p[2])
	end
	return NumberSequence.new(lista)
end

local function vidrio(obj, radio, plano)
	obj.BackgroundColor3 = plano and TINTA or BLANCO
	obj.BackgroundTransparency = VIDRIO
	esquina(obj, radio)
	if not plano then
		crear("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new(Color3.fromRGB(36, 40, 56), Color3.fromRGB(9, 10, 18)),
		}, obj)
	end
	crear("UIGradient", {
		Rotation = 90,
		Transparency = serieNumero({ { 0, 0.55 }, { 0.5, 0.86 }, { 1, 0.93 } }),
	}, borde(obj, 1))
end

local function resplandecer(obj, difuso, transparencia, color, baja)
	local bien, sombra = pcall(crear, "UIShadow", {
		BlurRadius = UDim.new(0, difuso),
		Transparency = transparencia,
		Color = color or BLANCO,
		Offset = UDim2.fromOffset(0, baja or 0),
	}, obj)
	return bien and sombra or nil
end

local function hacerRadial(degradado)
	return (pcall(function()
		degradado.Type = Enum.GradientType.Radial
	end))
end

---------------------------------------------------------------------
-- Tema
---------------------------------------------------------------------
local function derivar(base)
	local h, s, v = base:ToHSV()
	local giro = -math.cos((h - 0.417) * math.pi * 2) * 0.07
	return {
		agua = base,
		clara = Color3.fromHSV((h + giro) % 1, s * 0.36, 1),
		media = Color3.fromHSV((h + giro * 0.5) % 1, s * 0.78, math.min(1, v * 1.08)),
		profunda = Color3.fromHSV((h - giro) % 1, math.min(1, s * 1.12), v * 0.45),
		fondo = Color3.fromHSV((h - giro) % 1, s * 0.85, 0.13),
	}
end

local tema = derivar(CONFIG.Color)
local colorActual, colorMeta = CONFIG.Color, CONFIG.Color
local pintores = {}

local function alPintar(fn)
	pintores[#pintores + 1] = fn
	fn(tema)
end

local function repintar()
	tema = derivar(colorActual)
	for _, fn in ipairs(pintores) do
		pcall(fn, tema)
	end
end

local function textoSobre(color)
	local luz = color.R * 0.3 + color.G * 0.59 + color.B * 0.11
	return luz > 0.55 and TINTA or BLANCO
end

---------------------------------------------------------------------
-- Textos
---------------------------------------------------------------------
local textos = {}
local fuenteActual = FUENTES[1]

local function vestir(obj, tamano, fuente)
	pcall(function()
		obj.Font = Enum.Font[fuente[2]]
	end)
	if tamano then
		obj.TextSize = math.floor(tamano * fuente[3] + 0.5)
	end
end

local function crearTexto(clase, tamano, props, padre)
	props.BackgroundTransparency = props.BackgroundTransparency or 1
	props.TextColor3 = props.TextColor3 or TEXTO
	local obj = crear(clase, props, padre)
	textos[#textos + 1] = { obj, tamano }
	vestir(obj, tamano, fuenteActual)
	return obj
end

local function usarFuente(fuente)
	fuenteActual = fuente
	for _, t in ipairs(textos) do
		vestir(t[1], t[2], fuente)
	end
end

---------------------------------------------------------------------
-- Tacto
---------------------------------------------------------------------
local function seguirDedo(boton, alEmpezar, alMover, alSoltar)
	boton.InputBegan:Connect(function(entrada)
		local esMouse = entrada.UserInputType == Enum.UserInputType.MouseButton1
		if not esMouse and entrada.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		alEmpezar(entrada.Position)

		local cambio, fin
		cambio = UserInputService.InputChanged:Connect(function(otra)
			if otra == entrada or (esMouse and otra.UserInputType == Enum.UserInputType.MouseMovement) then
				alMover(otra.Position)
			end
		end)
		fin = UserInputService.InputEnded:Connect(function(otra)
			if otra == entrada or (esMouse and otra.UserInputType == Enum.UserInputType.MouseButton1) then
				cambio:Disconnect()
				fin:Disconnect()
				if alSoltar then
					alSoltar()
				end
			end
		end)
	end)
end

local function conPulso(obj)
	local tam = crear("UIScale", {}, obj)
	seguirDedo(obj, function()
		animar(tam, 0.08, { Scale = 0.88 })
	end, function() end, function()
		animar(tam, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)
	end)
end

---------------------------------------------------------------------
-- Base (misma estructura que PlanetGUI)
---------------------------------------------------------------------
local gui = crear("ScreenGui", {
	Name = randName(),
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 9999,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, hostGui())
ENV.__planetagui = gui
ENV.__vallowt_dns_gui = gui

local raiz = crear("Frame", {
	Name = "Raiz",
	BackgroundTransparency = 1,
	Size = UDim2.fromOffset(0, 0),
}, gui)
local escala = crear("UIScale", {}, raiz)

local cuerpo = crear("Frame", {
	Name = "Cuerpo",
	BackgroundTransparency = 1,
	Size = UDim2.fromOffset(0, 0),
}, raiz)
local escalaCuerpo = crear("UIScale", { Scale = 0 }, cuerpo)

---------------------------------------------------------------------
-- Halo y anillo
---------------------------------------------------------------------
local function crearHalo(padre, posicion, tamano, fuerza, z)
	local halo = crear("Frame", {
		Name = "Halo",
		AnchorPoint = MEDIO,
		Position = posicion,
		Size = UDim2.fromOffset(tamano, tamano),
		ZIndex = z,
	}, padre)
	esquina(halo, REDONDO)
	local degradado = crear("UIGradient", {
		Transparency = serieNumero({
			{ 0, 1 - fuerza },
			{ 0.3, 1 - fuerza * 0.62 },
			{ 0.65, 1 - fuerza * 0.18 },
			{ 1, 1 },
		}),
	}, halo)

	local pintar, avivar
	if hacerRadial(degradado) then
		pintar = function(color)
			halo.BackgroundColor3 = color
		end
		avivar = function(cuanto)
			halo.BackgroundTransparency = 1 - cuanto
		end
	else
		degradado:Destroy()
		halo.BackgroundTransparency = 1
		local capas = {}
		local total = tamano > 150 and 16 or 6
		for i = 1, total do
			capas[i] = crear("Frame", {
				AnchorPoint = MEDIO,
				Position = CENTRO,
				Size = UDim2.fromScale(i / total, i / total),
				BackgroundTransparency = 1 - fuerza / total,
			}, halo)
			esquina(capas[i], REDONDO)
		end
		pintar = function(color)
			for _, capa in ipairs(capas) do
				capa.BackgroundColor3 = color
			end
		end
		avivar = function(cuanto)
			for _, capa in ipairs(capas) do
				capa.BackgroundTransparency = 1 - fuerza / total * cuanto
			end
		end
	end
	return halo, pintar, avivar
end

local function crearAnillo(padre, posicion, caja, bandas, zAtras, zFrente)
	local capas = {}
	for i, z in ipairs({ zAtras, zFrente }) do
		capas[i] = crear("Frame", {
			Name = i == 1 and "AnilloAtras" or "AnilloFrente",
			BackgroundTransparency = 1,
			AnchorPoint = MEDIO,
			Position = posicion,
			Size = UDim2.fromOffset(caja, caja),
			ZIndex = z,
		}, padre)
	end

	local resultado = {}
	for n, banda in ipairs(bandas) do
		local a, b, enPuntas, alFrente, cantidad = banda[1], banda[2], banda[3], banda[4], banda[5]
		local tramos = {}
		for i = 1, cantidad do
			local t = (i - 0.5) / cantidad * math.pi * 2
			local x, y = math.cos(t) * a, math.sin(t) * b
			local dx, dy = -math.sin(t) * a, math.cos(t) * b
			local cerca = math.sin(t)
			local alto = alFrente + (enPuntas - alFrente) * math.abs(math.cos(t)) ^ 3
			if cerca < 0 then
				alto = alto - alFrente * 0.25 * -cerca
			end
			local paso = math.sqrt(dx * dx + dy * dy) * (math.pi * 2 / cantidad)
			local obj = crear("Frame", {
				AnchorPoint = MEDIO,
				Position = UDim2.fromScale(0.5 + (x * COS_A - y * SEN_A) / caja, 0.5 + (x * SEN_A + y * COS_A) / caja),
				Size = UDim2.fromScale((paso * 2.4 + 1.5) / caja, alto / caja),
				Rotation = math.deg(math.atan2(dy, dx) + INCLINACION),
				ZIndex = n,
			}, cerca > 0 and capas[2] or capas[1])
			esquina(obj, UDim.new(0, 1))
			tramos[i] = { obj = obj, cerca = cerca, lado = (1 + math.cos(t)) / 2, vuelta = i / cantidad }
		end
		resultado[n] = tramos
	end

	return {
		atras = capas[1],
		frente = capas[2],
		bandas = resultado,
		mostrar = function(visible)
			capas[1].Visible = visible
			capas[2].Visible = visible
		end,
	}
end

---------------------------------------------------------------------
-- Panel
---------------------------------------------------------------------
local luces, resplandores = {}, {}
local function enmarcar(obj, radio)
	esquina(obj, UDim.new(0, radio))
	resplandecer(obj, 26, 0.35, NEGRO, 8)
	resplandores[#resplandores + 1] = resplandecer(obj, 30, 0.45)
	luces[#luces + 1] = crear("UIGradient", {}, borde(obj, 2))
	local bisel = crear("Frame", {
		Name = "Bisel",
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(1, -6, 1, -6),
		BackgroundTransparency = 1,
	}, obj)
	esquina(bisel, UDim.new(0, radio - 3))
	crear("UIGradient", {
		Rotation = 90,
		Transparency = serieNumero({ { 0, 0.5 }, { 0.3, 0.88 }, { 1, 0.96 } }),
	}, borde(bisel, 1))
end

local panel = crear("Frame", {
	Name = "Panel",
	Position = UDim2.fromOffset(-BX, -BY),
	Size = UDim2.fromOffset(ANCHO, ALTO),
	BackgroundColor3 = NEGRO,
	ZIndex = 2,
}, cuerpo)

local espacioExterior = crear("CanvasGroup", {
	Name = "Fondo",
	Size = TODO,
	BackgroundColor3 = NEGRO,
	ZIndex = 1,
}, panel)
esquina(espacioExterior, UDim.new(0, 24))
enmarcar(panel, 24)

alPintar(function(t)
	local luz = serieColor({
		{ 0, BLANCO },
		{ 0.1, t.clara },
		{ 0.3, t.agua },
		{ 0.52, ACERO },
		{ 0.78, ACERO_OSCURO },
		{ 1, t.agua:Lerp(ACERO, 0.4) },
	})
	for _, degradado in ipairs(luces) do
		degradado.Color = luz
	end
	for _, sombra in ipairs(resplandores) do
		sombra.Color = t.agua
	end
end)

---------------------------------------------------------------------
-- Fondo: agujero negro
---------------------------------------------------------------------
local azar = Random.new(5)

local function crearFondo()
	local escena = crear("Frame", {
		Name = "Escena",
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(ANCHO, ALTO),
	}, espacioExterior)

	local HX, HY, HR = 256, 47, 14
	local FLUJO = math.rad(14)
	local COS_F, SEN_F = math.cos(FLUJO), math.sin(FLUJO)

	local function enEscena(x, y)
		return UDim2.fromScale(x / ANCHO, y / ALTO)
	end
	local function enFlujo(u, v)
		return HX + u * COS_F - v * SEN_F, HY + u * SEN_F + v * COS_F
	end

	local tenidos = {}
	local function tenir(cuanto, fn)
		tenidos[#tenidos + 1] = { cuanto = cuanto, fn = fn }
	end

	local gas = {}
	for i, m in ipairs({
		{ 0, 0, 340, 0.3, 0.75 },
		{ -140, -8, 230, 0.2, 0.6 },
		{ -70, 96, 270, 0.13, 0.7 },
		{ 60, 116, 240, 0.18, 0.7 },
		{ -62, -12, 136, 0.6, 0.4 },
		{ 62, -6, 126, 0.55, 0.4 },
		{ -27, -3, 52, 0.95, 0.12 },
		{ 28, 1, 48, 0.9, 0.12 },
		{ 0, 15, 62, 0.55, 0.2 },
	}) do
		local x, y = enFlujo(m[1], m[2])
		local obj, pintar = crearHalo(escena, enEscena(x, y), m[3], m[4], 1)
		tenir(m[5], pintar)
		gas[i] = { obj = obj, x = x, y = y, fase = i * 1.7, vaiven = m[3] / 45 }
	end

	local titilan = {}
	for i = 1, 210 do
		local x, y
		for _ = 1, 4 do
			x, y = azar:NextNumber(5, ANCHO - 5), azar:NextNumber(5, ALTO - 5)
			local dx, dy = x - HX, y - HY
			local u, v = dx * COS_F + dy * SEN_F, dy * COS_F - dx * SEN_F
			local lejos = (v - 26 + u * u / 420) / 40
			local enTitulo = x > 72 and x < 190 and y < 52
			if not enTitulo and azar:NextNumber() < 0.24 + 0.76 * math.exp(-lejos * lejos) then
				break
			end
			x = nil
		end
		if x then
			local tamano = y < 64 and i % 3 == 0 and 2 or 1
			local estrella = crear("Frame", {
				AnchorPoint = MEDIO,
				Position = enEscena(x, y),
				Size = UDim2.fromOffset(tamano, tamano),
				BackgroundColor3 = BLANCO,
				BackgroundTransparency = azar:NextNumber(0, 0.5),
				ZIndex = 2,
			}, escena)
			if tamano > 1 then
				esquina(estrella, REDONDO)
			end
			if i % 5 == 0 then
				titilan[#titilan + 1] = { obj = estrella, fase = azar:NextNumber(0, 6.28), ritmo = azar:NextNumber(1.2, 3.4) }
			end
		end
	end

	local hilos = {}
	local function crearHilo(radio, roce, grosor, fuerza, lado, z, color)
		local lejos = (roce - radio) * lado
		local medida = radio * 2 - grosor
		local arco = crear("Frame", {
			AnchorPoint = MEDIO,
			Position = enEscena(HX - SEN_F * lejos, HY + COS_F * lejos),
			Size = UDim2.fromScale(medida / ANCHO, medida / ALTO),
			BackgroundTransparency = 1,
			ZIndex = z,
		}, escena)
		esquina(arco, REDONDO)
		local trazo = borde(arco, grosor)
		tenir(color, function(c)
			trazo.Color = c
		end)
		if lado < 0 then
			crear("UIGradient", {
				Rotation = math.deg(FLUJO) + 90,
				Transparency = serieNumero({ { 0, 1 - fuerza }, { 0.07, 1 - fuerza * 0.7 }, { 0.24, 1 }, { 1, 1 } }),
			}, trazo)
			return
		end
		local ancho = math.min(0.44, 185 / radio)
		hilos[#hilos + 1] = {
			fase = radio * 0.02,
			degradado = crear("UIGradient", {
				Rotation = math.deg(FLUJO),
				Transparency = serieNumero({
					{ 0, 1 },
					{ 0.5 - ancho, 1 },
					{ 0.5 - ancho * 0.45, 1 - fuerza * 0.42 },
					{ 0.5 - ancho * 0.12, 1 - fuerza },
					{ 0.5 + ancho * 0.12, 1 - fuerza },
					{ 0.5 + ancho * 0.45, 1 - fuerza * 0.42 },
					{ 0.5 + ancho, 1 },
					{ 1, 1 },
				}),
			}, trazo),
		}
	end
	local function crearCorriente(radio, roce, ancho, fuerza, lado, z, color)
		for _, parte in ipairs({ 1, 0.76, 0.54, 0.33, 0.14 }) do
			crearHilo(radio, roce, math.max(1, math.floor(ancho * parte + 0.5)), math.min(1, fuerza * 0.27), lado, z, color)
		end
	end
	crearCorriente(440, 112, 50, 0.24, 1, 3, 0.7)
	crearCorriente(310, 76, 38, 0.4, 1, 3, 0.55)
	crearCorriente(215, 51, 27, 0.7, 1, 3, 0.4)
	crearCorriente(138, 23, 16, 1.35, 1, 3, 0.2)
	crearCorriente(72, 21, 8, 0.95, -1, 3, 0.2)
	crearHilo(178, 41, 1, 0.55, 1, 3, 0.1)
	crearHilo(262, 64, 1, 0.42, 1, 3, 0.2)
	crearHilo(380, 94, 1, 0.3, 1, 3, 0.3)
	crearHilo(94, 27, 1, 0.45, -1, 3, 0.1)

	local agujero = crear("Frame", {
		Name = "Agujero",
		AnchorPoint = MEDIO,
		Position = enEscena(HX, HY),
		Size = UDim2.fromOffset(HR * 2, HR * 2),
		BackgroundColor3 = Color3.new(0, 0, 0),
		ZIndex = 5,
	}, escena)
	esquina(agujero, REDONDO)
	local brillo = resplandecer(agujero, 13, 0.3)
	if brillo then
		tenir(0.35, function(c)
			brillo.Color = c
		end)
	end
	crear("UIGradient", {
		Rotation = 78,
		Transparency = serieNumero({ { 0, 0 }, { 0.35, 0.1 }, { 0.7, 0.75 }, { 1, 1 } }),
	}, borde(agujero, 2))
	crearCorriente(62, 10, 9, 2.6, 1, 6, 0.12)
	crearHilo(63, 10, 2, 1, 1, 6, 0)

	local polvo = {}
	for i = 1, 48 do
		local estela = i % 6 == 0
		local tamano = i % 5 == 0 and 2 or 1
		local obj = crear("Frame", {
			AnchorPoint = MEDIO,
			Size = estela and UDim2.fromOffset(14, 2) or UDim2.fromOffset(tamano, tamano),
			BackgroundColor3 = BLANCO,
			ZIndex = 4,
		}, escena)
		esquina(obj, REDONDO)
		if estela then
			crear("UIGradient", { Transparency = serieNumero({ { 0, 1 }, { 0.6, 0.7 }, { 1, 0 } }) }, obj)
		end
		polvo[i] = {
			obj = obj,
			estela = estela,
			vida = i / 48,
			giro = azar:NextNumber(0, 6.28),
			ritmo = azar:NextNumber(0.06, 0.1),
		}
	end

	local destellos = {}
	for i, d in ipairs({ { 104, 57, 13 }, { 158, 55, 10 }, { 192, 58, 9 }, { 287, 43, 11 } }) do
		local rayos = {}
		for giro = 0, 1 do
			local rayo = crear("Frame", {
				AnchorPoint = MEDIO,
				Position = enEscena(d[1], d[2]),
				Size = giro == 0 and UDim2.fromOffset(d[3], 1) or UDim2.fromOffset(1, d[3]),
				BackgroundColor3 = BLANCO,
				ZIndex = 7,
			}, escena)
			crear("UIGradient", {
				Rotation = giro * 90,
				Transparency = serieNumero({ { 0, 1 }, { 0.5, 0 }, { 1, 1 } }),
			}, rayo)
			rayos[giro + 1] = rayo
		end
		local centro, pintar, avivar = crearHalo(escena, enEscena(d[1], d[2]), d[3], 0.9, 7)
		pintar(BLANCO)
		centro.Name = "Destello"
		destellos[i] = { rayos = rayos, avivar = avivar, fase = i * 2.3 }
	end

	local _, oscurecer = crearHalo(escena, enEscena(128, 26), 150, 0.72, 8)
	oscurecer(NEGRO)

	if CONFIG.ImagenFondo ~= "" then
		crear("ImageLabel", {
			Name = "Imagen",
			Size = UDim2.fromOffset(ANCHO, ALTO),
			BackgroundTransparency = 1,
			Image = CONFIG.ImagenFondo,
			ScaleType = Enum.ScaleType.Crop,
			ZIndex = 2,
		}, espacioExterior)
		escena.Visible = false
	end

	alPintar(function(t)
		for _, p in ipairs(tenidos) do
			p.fn(PLATA:Lerp(BLANCO, 0.4):Lerp(t.media, p.cuanto * 0.55))
		end
	end)

	return function(dt, reloj)
		if not escena.Visible then
			return
		end
		for _, m in ipairs(gas) do
			m.obj.Position = enEscena(m.x + math.sin(reloj * 0.3 + m.fase) * m.vaiven, m.y + math.cos(reloj * 0.23 + m.fase) * m.vaiven * 0.6)
		end
		for _, h in ipairs(hilos) do
			h.degradado.Offset = Vector2.new(math.sin(reloj * 0.45 + h.fase) * 0.045, 0)
		end
		for _, e in ipairs(titilan) do
			e.obj.BackgroundTransparency = 0.45 + 0.42 * math.sin(reloj * e.ritmo + e.fase)
		end
		for _, d in ipairs(destellos) do
			local brilla = 0.5 + 0.5 * math.sin(reloj * 1.6 + d.fase)
			d.rayos[1].BackgroundTransparency = 0.75 - 0.7 * brilla
			d.rayos[2].BackgroundTransparency = 0.75 - 0.7 * brilla
			d.avivar(0.25 + 0.6 * brilla)
		end
		for _, p in ipairs(polvo) do
			p.vida = p.vida + p.ritmo * dt
			if p.vida >= 1 then
				p.vida = 0
				p.giro = azar:NextNumber(0, 6.28)
			end
			local radio = 25 + 165 * (1 - p.vida) ^ 1.4
			p.giro = p.giro + dt * 30 / radio
			local cosG, senG = math.cos(p.giro), math.sin(p.giro)
			p.obj.Position = enEscena(enFlujo(cosG * radio, senG * radio * 0.4))
			p.obj.BackgroundTransparency = 1 - math.min(1, p.vida * 5) * (p.estela and 0.6 or 0.95)
			p.obj.ZIndex = senG > 0 and 7 or 4
			if p.estela then
				p.obj.Rotation = math.deg(math.atan2(cosG * 0.4, -senG) + FLUJO)
			end
		end
	end
end
local moverFondo = crearFondo()

---------------------------------------------------------------------
-- Planeta
---------------------------------------------------------------------
local function crearPlaneta()
	local planeta = crear("Frame", {
		Name = "Planeta",
		BackgroundTransparency = 1,
		AnchorPoint = MEDIO,
		Position = UDim2.fromOffset(CX - BX, CY - BY),
		Size = UDim2.fromOffset(D, D),
		ZIndex = 3,
	}, cuerpo)
	crear("UIScale", { Scale = ESCALA_PLANETA }, planeta)

	local _, pintarResplandor, avivarResplandor = crearHalo(planeta, CENTRO, D * 2, 0.6, 1)

	local anillo = crearAnillo(planeta, CENTRO, 200, {
		{ 69, 19, 8.5, 6, 116 },
	}, 2, 6)

	local respaldo = crear("Frame", { Name = "Respaldo", Size = TODO, BackgroundColor3 = BLANCO, ZIndex = 3 }, planeta)
	esquina(respaldo, REDONDO)
	local degradadoRespaldo = crear("UIGradient", { Rotation = 90 }, respaldo)

	local esfera = crear("CanvasGroup", {
		Name = "Esfera",
		Size = TODO,
		ZIndex = 4,
	}, planeta)
	esquina(esfera, REDONDO)

	local function crearOla(lado, z, velocidad)
		local ola = crear("Frame", {
			Name = "Ola",
			AnchorPoint = MEDIO,
			Size = UDim2.fromScale(lado, lado),
			Position = UDim2.fromScale(0.5, 2),
			ZIndex = z,
		}, esfera)
		return {
			obj = ola,
			lado = lado,
			redondez = esquina(ola, UDim.new(0.42, 0)),
			espuma = borde(ola, 2, 0.35),
			velocidad = velocidad,
			giro = z * 37,
			altura = 0,
		}
	end

	local olas = {
		crearOla(3.3, 1, -36),
		crearOla(3, 2, 44),
		crearOla(3.6, 3, -54),
	}

	local fondoMarino = crear("Frame", { Name = "Fondo", Size = TODO, ZIndex = 5 }, esfera)
	local degradadoMarino = crear("UIGradient", {
		Rotation = 90,
		Transparency = serieNumero({ { 0, 1 }, { 0.5, 0.95 }, { 1, 0.25 } }),
	}, fondoMarino)

	local _, pintarVidrio = crearHalo(esfera, UDim2.fromScale(0.34, 0.2), D, 0.5, 0)

	local burbujas = {}
	for i = 1, 6 do
		local tamano = i % 2 + 2
		local obj = crear("Frame", {
			Name = "Burbuja",
			AnchorPoint = MEDIO,
			Size = UDim2.fromOffset(tamano, tamano),
			ZIndex = 4,
		}, esfera)
		esquina(obj, REDONDO)
		burbujas[i] = { obj = obj, x = 0.22 + 0.56 * ((i * 0.37) % 1), fase = i / 6, velocidad = 0.16 + (i % 4) * 0.05 }
	end

	local RADIO_ARCO = 220
	local arcoSombra = crear("Frame", {
		Name = "SombraAnillo",
		AnchorPoint = MEDIO,
		Position = UDim2.fromScale(0.5 - SEN_A * (28 - RADIO_ARCO) / D, 0.5 + COS_A * (28 - RADIO_ARCO) / D),
		Size = UDim2.fromScale(RADIO_ARCO * 2 / D, RADIO_ARCO * 2 / D),
		BackgroundTransparency = 1,
		ZIndex = 6,
	}, esfera)
	esquina(arcoSombra, REDONDO)
	local trazoSombra = borde(arcoSombra, 6, 0.68)

	local sombra = crear("Frame", { Name = "Sombra", Size = TODO, BackgroundColor3 = TINTA, ZIndex = 6 }, esfera)
	local degradadoSombra = crear("UIGradient", {
		Offset = Vector2.new(-0.12, -0.16),
		Transparency = serieNumero({ { 0, 1 }, { 0.68, 1 }, { 0.92, 0.8 }, { 1, 0.62 } }),
	}, sombra)
	if not hacerRadial(degradadoSombra) then
		degradadoSombra.Offset = Vector2.new(0, 0)
		degradadoSombra.Rotation = 50
		degradadoSombra.Transparency = serieNumero({ { 0, 1 }, { 0.6, 1 }, { 1, 0.55 } })
	end

	local aro = crear("Frame", {
		Name = "Aro",
		AnchorPoint = MEDIO,
		Position = CENTRO,
		Size = UDim2.new(1, -2, 1, -2),
		BackgroundTransparency = 1,
		ZIndex = 5,
	}, planeta)
	esquina(aro, REDONDO)
	local degradadoAro = crear("UIGradient", { Rotation = 48 }, borde(aro, 3))

	local reflejo = crear("Frame", {
		Name = "Reflejo",
		AnchorPoint = MEDIO,
		Position = CENTRO,
		Size = UDim2.fromScale(0.78, 0.78),
		BackgroundTransparency = 1,
		ZIndex = 5,
	}, planeta)
	esquina(reflejo, REDONDO)
	crear("UIGradient", {
		Rotation = 48,
		Transparency = serieNumero({ { 0, 0.1 }, { 0.2, 0.35 }, { 0.36, 1 }, { 1, 1 } }),
	}, borde(reflejo, 3))

	alPintar(function(t)
		pintarResplandor(t.agua)
		local vidrioColor = t.fondo:Lerp(t.profunda, 0.35)
		esfera.BackgroundColor3 = vidrioColor
		pintarVidrio(t.agua)
		degradadoRespaldo.Color = serieColor({ { 0, vidrioColor }, { 0.4, vidrioColor }, { 0.42, t.clara }, { 0.46, t.agua }, { 1, t.profunda } })

		olas[1].obj.BackgroundColor3 = t.agua:Lerp(t.profunda, 0.35)
		olas[2].obj.BackgroundColor3 = t.media:Lerp(t.clara, 0.35)
		olas[3].obj.BackgroundColor3 = t.agua
		olas[1].espuma.Color = t.media
		olas[2].espuma.Color = t.clara
		olas[3].espuma.Color = BLANCO

		fondoMarino.BackgroundColor3 = t.profunda
		trazoSombra.Color = t.fondo
		for _, b in ipairs(burbujas) do
			b.obj.BackgroundColor3 = t.clara
		end
		degradadoAro.Color = serieColor({ { 0, BLANCO }, { 0.35, t.clara }, { 0.7, t.agua }, { 1, t.profunda } })

		local iluminado = t.clara:Lerp(BLANCO, 0.45)
		local enSombra = t.agua:Lerp(t.clara, 0.45)
		for _, tramo in ipairs(anillo.bandas[1]) do
			local atras = math.clamp((0.3 - tramo.cerca) / 1.1, 0, 1)
			tramo.color = iluminado:Lerp(enSombra, tramo.lado):Lerp(t.profunda, atras * 0.7)
			tramo.obj.BackgroundColor3 = tramo.color
		end
	end)

	-- El planeta ya no es un botón: no activa nada y no intercepta clics
	local botonPlaneta = crear("Frame", {
		Name = "Tocar",
		Size = TODO,
		BackgroundTransparency = 1,
		Active = false,
		ZIndex = 10,
	}, planeta)
	esquina(botonPlaneta, REDONDO)

	local redondezOla = 0.485 - 0.095 * OLEAJE
	for _, ola in ipairs(olas) do
		ola.redondez.CornerRadius = UDim.new(redondezOla, 0)
		local plano = ola.lado * 0.5
		local punta = (0.5 - redondezOla) * ola.lado * math.sqrt(2) + redondezOla * ola.lado
		ola.altura = (plano + punta) / 2
	end
	local nivel = 0
	local inclinacion, velocidadInclinacion = 0, 0
	local destello, animo = 0, 0

	return {
		agitar = function(fuerza)
			velocidadInclinacion = velocidadInclinacion + fuerza
		end,
		mover = function(dt, reloj, encendido)
			animo = animo + ((encendido and 1 or 0.6) - animo) * (1 - math.exp(-dt * 4))
			avivarResplandor(animo + 0.06 * math.sin(reloj * 2))

			nivel = nivel + (NIVEL_AGUA - nivel) * (1 - math.exp(-dt * 2.6))
			velocidadInclinacion = velocidadInclinacion + (-55 * inclinacion - 2.6 * velocidadInclinacion) * dt
			inclinacion = math.clamp(inclinacion + velocidadInclinacion * dt, -0.6, 0.6)
			local superficie = 0.98 - 0.94 * nivel
			local cosI, senI = math.cos(inclinacion), math.sin(inclinacion)
			for i, ola in ipairs(olas) do
				ola.giro = (ola.giro + ola.velocidad * (0.35 + 1.5 * OLEAJE) * dt) % 360
				ola.obj.Rotation = ola.giro
				local lejos = superficie - 0.5 + ola.altura - (3 - i) * 0.025
				ola.obj.Position = UDim2.fromScale(0.5 - senI * lejos, 0.5 + cosI * lejos)
			end
			degradadoMarino.Offset = Vector2.new(0, (superficie - 0.45) * 0.8)

			for _, b in ipairs(burbujas) do
				b.fase = (b.fase + b.velocidad * (0.6 + OLEAJE) * dt) % 1
				local y = 1 - b.fase * (1 - superficie)
				b.obj.Position = UDim2.fromScale(b.x + math.sin(reloj * 3 + b.x * 20) * 0.025, y)
				b.obj.BackgroundTransparency = 0.25 + 0.75 * math.abs(b.fase * 2 - 1) ^ 3
			end

			destello = (destello + dt * (encendido and 0.34 or 0.16)) % 1
			for _, tramo in ipairs(anillo.bandas[1]) do
				local cola = (destello - tramo.vuelta) % 1
				if cola < 0.24 then
					local brillo = cola < 0.05 and cola / 0.05 or (0.24 - cola) / 0.19
					tramo.obj.BackgroundColor3 = tramo.color:Lerp(BLANCO, brillo * 0.9)
					tramo.brilla = true
				elseif tramo.brilla then
					tramo.obj.BackgroundColor3 = tramo.color
					tramo.brilla = false
				end
			end
		end,
	}
end
local planeta = crearPlaneta()

---------------------------------------------------------------------
-- Encabezado
---------------------------------------------------------------------
local contenido = crear("Frame", {
	Name = "Contenido",
	BackgroundTransparency = 1,
	Size = TODO,
	ZIndex = 2,
}, panel)

local asa = crear("TextButton", {
	Name = "Asa",
	BackgroundTransparency = 1,
	Size = TODO,
	Text = "",
	ZIndex = 1,
}, contenido)

local titulo = crearTexto("TextLabel", nil, {
	Name = "Titulo",
	Position = UDim2.fromOffset(80, 8),
	Size = UDim2.fromOffset(100, 27),
	Text = CONFIG.Nombre,
	TextColor3 = BLANCO,
	TextScaled = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 3,
}, contenido)
local degradadoTitulo = crear("UIGradient", { Rotation = 90 }, titulo)
alPintar(function(t)
	degradadoTitulo.Color = serieColor({ { 0, BLANCO }, { 0.45, t.clara }, { 1, t.media } })
end)

local function crearDato(x)
	return crearTexto("TextLabel", 12, {
		Position = UDim2.fromOffset(x, 34),
		Size = UDim2.fromOffset(50, 18),
		Text = "",
		TextColor3 = TEXTO_SUAVE,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 3,
	}, contenido)
end
local datoFps = crearDato(80)
local datoPing = crearDato(128)

---------------------------------------------------------------------
-- Iconos redondos
---------------------------------------------------------------------
local function crearBotonIcono(nombre, lugar)
	local zona = crear("TextButton", {
		Name = nombre,
		AnchorPoint = MEDIO,
		Position = UDim2.fromOffset(ANCHO - 26 - 33 * (lugar - 1), 20),
		Size = UDim2.fromOffset(33, 38),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 3,
	}, contenido)
	local obj = crear("Frame", {
		Name = "Circulo",
		AnchorPoint = MEDIO,
		Position = CENTRO,
		Size = UDim2.fromOffset(27, 27),
		BackgroundColor3 = BLANCO,
		BackgroundTransparency = 0.06,
	}, zona)
	esquina(obj, REDONDO)
	crear("UIGradient", {
		Rotation = 90,
		Color = ColorSequence.new(Color3.fromRGB(66, 73, 98), Color3.fromRGB(14, 16, 26)),
	}, obj)
	resplandecer(obj, 8, 0.45, NEGRO, 2)
	crear("UIGradient", {
		Rotation = 90,
		Color = ColorSequence.new(BLANCO, ACERO),
		Transparency = serieNumero({ { 0, 0.25 }, { 0.5, 0.6 }, { 1, 0.75 } }),
	}, borde(obj, 1))

	local luz = crear("Frame", { Name = "Luz", Size = TODO, BackgroundColor3 = BLANCO, BackgroundTransparency = 1 }, obj)
	esquina(luz, REDONDO)
	local degradado = crear("UIGradient", { Rotation = 90 }, luz)
	local halo = resplandecer(luz, 12, 1)
	alPintar(function(t)
		degradado.Color = ColorSequence.new(t.media, t.agua:Lerp(t.profunda, 0.25))
		if halo then
			halo.Color = t.agua
		end
	end)
	conPulso(zona)

	local dibujo = crear("Frame", {
		Name = "Dibujo",
		AnchorPoint = MEDIO,
		Position = CENTRO,
		Size = UDim2.fromOffset(16, 16),
		BackgroundTransparency = 1,
		ZIndex = 2,
	}, obj)
	return zona, dibujo, function(encendido)
		animar(luz, 0.25, { BackgroundTransparency = encendido and 0 or 1 })
		if halo then
			animar(halo, 0.25, { Transparency = encendido and 0.25 or 1 })
		end
	end
end

local function pieza(padre, x, y, ancho, alto, radio, color)
	local obj = crear("Frame", {
		Position = UDim2.fromOffset(x, y),
		Size = UDim2.fromOffset(ancho, alto),
		BackgroundColor3 = color or TEXTO,
	}, padre)
	esquina(obj, radio or REDONDO)
	return obj
end

local botonMinimizar, dibujoFlecha = crearBotonIcono("Minimizar", 1)
local flecha = dibujoFlecha
for lado = -1, 1, 2 do
	local brazo = crear("Frame", {
		AnchorPoint = MEDIO,
		Position = UDim2.fromScale(0.5 + lado * 0.185, 0.5),
		Size = UDim2.fromOffset(9, 3),
		Rotation = lado * 42,
		BackgroundColor3 = TEXTO,
	}, flecha)
	esquina(brazo, REDONDO)
end

local botonCandado, dibujoCandado, encenderCandado = crearBotonIcono("Candado", 2)
local arcoCandado = crear("Frame", {
	Name = "Arco",
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(3, -3),
	Size = UDim2.fromOffset(10, 12),
}, dibujoCandado)
local curva = crear("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(10, 5), ClipsDescendants = true }, arcoCandado)
local aroCandado = crear("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(2, 2), Size = UDim2.fromOffset(6, 8) }, curva)
esquina(aroCandado, REDONDO)
borde(aroCandado, 2).Color = TEXTO
local pataIzquierda = crear("Frame", { Position = UDim2.fromOffset(0, 5), Size = UDim2.fromOffset(2, 7), BackgroundColor3 = TEXTO }, arcoCandado)
local pataDerecha = crear("Frame", { Position = UDim2.fromOffset(8, 5), Size = UDim2.fromOffset(2, 2), BackgroundColor3 = TEXTO }, arcoCandado)
local cuerpoCandado = pieza(dibujoCandado, 1, 7, 14, 10, UDim.new(0, 3), BLANCO)
cuerpoCandado.ZIndex = 2
crear("UIGradient", { Rotation = 90, Color = ColorSequence.new(BLANCO, Color3.fromRGB(196, 206, 230)) }, cuerpoCandado)
local cerradura = pieza(cuerpoCandado, 6, 3, 2, 4, REDONDO, ACERO_OSCURO)
cerradura.ZIndex = 2

local function cerrarCandado(cerrado)
	local estilo = cerrado and Enum.EasingStyle.Back or Enum.EasingStyle.Quart
	animar(arcoCandado, 0.28, { Position = UDim2.fromOffset(3, cerrado and -1 or -3) }, estilo)
	animar(pataDerecha, 0.22, { Size = UDim2.fromOffset(2, cerrado and 5 or 2) })
	animar(pataIzquierda, 0.22, { Size = UDim2.fromOffset(2, cerrado and 5 or 7) })
end

local AJUSTES = { { 0.72, 0.28 }, { 0.26, 0.74 }, { 0.62, 0.36 } }
local botonMenu, dibujoAjustes, encenderMenu = crearBotonIcono("Menu", 3)
local perillas = {}
for i = 1, 3 do
	local riel = pieza(dibujoAjustes, 0, i * 5 - 3, 16, 2, REDONDO, Color3.fromRGB(150, 160, 188))
	perillas[i] = crear("Frame", {
		AnchorPoint = MEDIO,
		Position = UDim2.new(AJUSTES[i][1], 0, 0.5, 0),
		Size = UDim2.fromOffset(5, 5),
		BackgroundColor3 = BLANCO,
	}, riel)
	esquina(perillas[i], REDONDO)
end

---------------------------------------------------------------------
-- Botón Activate / Deactivate
---------------------------------------------------------------------
local boton = crear("TextButton", {
	Name = "Activar",
	AnchorPoint = MEDIO,
	Position = UDim2.fromOffset(BX, BY),
	Size = UDim2.fromOffset(ANCHO - 28, 40),
	AutoButtonColor = false,
	Text = "",
	ZIndex = 3,
}, contenido)
esquina(boton, UDim.new(0, 18))
local haloBoton = resplandecer(boton, 20, 0.7)
local degradadoBorde = crear("UIGradient", { Rotation = 90 }, borde(boton, 2))

local function capaBoton(nombre, ancho, z)
	local capa = crear("Frame", {
		Name = nombre,
		Position = UDim2.fromOffset(-1, -1),
		Size = UDim2.new(ancho, ancho * 2, 1, 2),
		BackgroundColor3 = BLANCO,
		ZIndex = z,
	}, boton)
	esquina(capa, UDim.new(0, 19))
	return capa, crear("UIGradient", { Rotation = 90 }, capa)
end
local _, degradadoApagado = capaBoton("Apagado", 1, 1)
local RELLENO_VACIO = UDim2.new(0, 42, 1, 2)
local relleno, degradadoRelleno = capaBoton("Relleno", 0, 2)
relleno.Size = RELLENO_VACIO
relleno.BackgroundTransparency = 1

local reflejoBoton = crear("Frame", {
	Name = "Reflejo",
	Position = UDim2.fromOffset(7, 2),
	Size = UDim2.new(1, -14, 0, 17),
	BackgroundColor3 = BLANCO,
	ZIndex = 3,
}, boton)
esquina(reflejoBoton, UDim.new(0, 13))
crear("UIGradient", { Rotation = 90, Transparency = serieNumero({ { 0, 0.66 }, { 1, 1 } }) }, reflejoBoton)
local cruce, degradadoCruce = capaBoton("Cruce", 1, 4)
degradadoCruce.Rotation = 24
degradadoCruce.Offset = Vector2.new(-1, 0)
degradadoCruce.Transparency = serieNumero({ { 0, 1 }, { 0.4, 1 }, { 0.5, 0.45 }, { 0.6, 1 }, { 1, 1 } })
cruce.BackgroundTransparency = 0.35

local rotulo = crearTexto("TextLabel", 21, {
	Name = "Rotulo",
	Size = TODO,
	Text = "Activate",
	ZIndex = 5,
}, boton)

local activo = false
local valores = { Power = CONFIG.Power, Delay = CONFIG.Delay }
local tecla = CONFIG.Keybind

local function pintarBoton(t)
	boton.BackgroundColor3 = t.agua
	degradadoBorde.Color = activo and ColorSequence.new(BLANCO, t.clara) or ColorSequence.new(t.clara, t.agua:Lerp(t.profunda, 0.3))
	degradadoApagado.Color = ColorSequence.new(t.agua:Lerp(t.profunda, 0.12), t.agua:Lerp(t.profunda, 0.68))
	degradadoRelleno.Color = serieColor({ { 0, t.media:Lerp(t.clara, 0.35) }, { 0.45, t.media:Lerp(t.agua, 0.45) }, { 1, t.agua } })
	rotulo.TextColor3 = textoSobre(activo and t.agua or t.agua:Lerp(t.profunda, 0.4))
	rotulo.TextStrokeColor3 = t.profunda
	rotulo.TextStrokeTransparency = rotulo.TextColor3 == BLANCO and 0.7 or 1
	if haloBoton then
		haloBoton.Color = t.agua
	end
end
alPintar(pintarBoton)

local function moverBoton(reloj)
	local cada = activo and 2.2 or 4.5
	degradadoCruce.Offset = Vector2.new(-1 + 2 * math.min(1, (reloj % cada) / 0.9), 0)
	if haloBoton then
		haloBoton.Transparency = activo and 0.22 + 0.16 * math.sin(reloj * 3.4) or 0.72
	end
end

local function estallar()
	for i = 1, 16 do
		local arriba = i % 2 == 0 and -1 or 1
		local x = azar:NextNumber(-0.46, 0.46) * (ANCHO - 28)
		local tamano = azar:NextInteger(3, 6)
		local chispa = crear("Frame", {
			AnchorPoint = MEDIO,
			Position = UDim2.fromOffset(math.floor(x), 20 * arriba),
			Size = UDim2.fromOffset(tamano, tamano),
			BackgroundColor3 = i % 3 == 0 and BLANCO or tema.clara,
			ZIndex = 5,
		}, cuerpo)
		esquina(chispa, REDONDO)
		animar(chispa, azar:NextNumber(0.45, 0.8), {
			Position = UDim2.fromOffset(math.floor(x * 1.12), arriba * azar:NextInteger(38, 66)),
			Size = UDim2.fromOffset(1, 1),
			BackgroundTransparency = 1,
		}, Enum.EasingStyle.Quart).Completed:Connect(function()
			chispa:Destroy()
		end)
	end
end

local function alternar()
	activo = not activo
	rotulo.Text = activo and "Deactivate" or "Activate"
	planeta.agitar(activo and 4 or 2)
	animar(relleno, 0.5, { Size = activo and UDim2.new(1, 2, 1, 2) or RELLENO_VACIO }, Enum.EasingStyle.Quart)
	if activo then
		animar(relleno, 0.1, { BackgroundTransparency = 0 })
	else
		animar(relleno, 0.3, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	end
	pintarBoton(tema)
	if activo then
		estallar()
	end
	task.spawn(CONFIG.AlActivar, activo, valores.Power, valores.Delay)
end

---------------------------------------------------------------------
-- Power / Delay / Keybind
---------------------------------------------------------------------
local detalles = crear("Frame", {
	Name = "Detalles",
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(0, ALTO_MINI - 8),
	Size = UDim2.new(1, 0, 1, -ALTO_MINI),
	ClipsDescendants = true,
	ZIndex = 3,
}, contenido)

local function crearTarjeta(padre, posicion, tamano)
	local tarjeta = crear("Frame", { Position = posicion, Size = tamano }, padre)
	vidrio(tarjeta, UDim.new(0, 14))
	return tarjeta
end

local function librarTeclado(caja)
	task.delay(0.35, function()
		if not (caja:IsFocused() and UserInputService.OnScreenKeyboardVisible) then
			return
		end
		local fondo = caja.AbsolutePosition.Y - gui.AbsolutePosition.Y + caja.AbsoluteSize.Y + 24
		local falta = fondo - UserInputService.OnScreenKeyboardPosition.Y
		if falta > 0 then
			animar(raiz, 0.25, { Position = raiz.Position - UDim2.fromOffset(0, math.ceil(falta)) })
		end
	end)
end

local function crearCampo(nombre, posicion, tamano, anchoCaja, valor)
	local tarjeta = crearTarjeta(detalles, posicion, tamano)
	local zona = crearTexto("TextButton", 15, {
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -12, 1, 0),
		Text = nombre,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, tarjeta)
	local caja = crearTexto("TextBox", 15, {
		Name = nombre,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -6, 0.5, 0),
		Size = UDim2.fromOffset(anchoCaja, 28),
		BackgroundColor3 = BLANCO,
		BackgroundTransparency = 0.88,
		ClearTextOnFocus = true,
		PlaceholderColor3 = TEXTO_SUAVE,
		PlaceholderText = valor,
		Text = valor,
		ZIndex = 2,
	}, tarjeta)
	esquina(caja, UDim.new(0, 9))
	local filo = borde(caja, 1, 0.75)
	alPintar(function(t)
		filo.Color = t.clara
	end)
	zona.Activated:Connect(function()
		caja:CaptureFocus()
	end)
	caja.Focused:Connect(function()
		animar(filo, 0.15, { Transparency = 0, Thickness = 2 })
		librarTeclado(caja)
	end)
	return caja, filo
end

local cajas = {}
for nombre, x in pairs({ Power = 12, Delay = 154 }) do
	local caja, filo = crearCampo(nombre, UDim2.fromOffset(x, 4), UDim2.fromOffset(134, 40), 62, tostring(valores[nombre]))
	cajas[nombre] = { obj = caja, filo = filo }
	caja:GetPropertyChangedSignal("Text"):Connect(function()
		local limpio = caja.Text:gsub(",", "."):gsub("[^%d%.]", ""):sub(1, 6)
		if limpio ~= caja.Text then
			caja.Text = limpio
		end
	end)
end

local cajaTecla, filoTecla = crearCampo("Keybind", UDim2.fromOffset(12, 52), UDim2.new(1, -24, 0, 40), 104, tecla and tecla.Name or "None")
cajaTecla.PlaceholderText = "..."

-- Power / Delay: parseo y aviso a AlCambiar
for nombre, dados in pairs(cajas) do
	dados.obj.FocusLost:Connect(function()
		local v = tonumber((dados.obj.Text:gsub(",", ".")))
		if v == nil then
			v = valores[nombre]
		end
		if nombre == "Power" then
			v = math.clamp(v, 0.1, 50)
		else
			v = math.clamp(v, 0.01, 10)
		end
		valores[nombre] = v
		dados.obj.Text = tostring(v)
		animar(dados.filo, 0.15, { Transparency = 0.75, Thickness = 1 })
		if CONFIG.AlCambiar then
			CONFIG.AlCambiar(nombre, v)
		end
		if Persist.save then Persist.save() end
	end)
end

-- Keybind: captura la siguiente tecla
cajaTecla.TextEditable = false
local capturandoTecla = false
cajaTecla.Focused:Connect(function()
	capturandoTecla = true
	cajaTecla.Text = "..."
	animar(filoTecla, 0.15, { Transparency = 0, Thickness = 2 })
	librarTeclado(cajaTecla)
end)
cajaTecla.FocusLost:Connect(function()
	capturandoTecla = false
	animar(filoTecla, 0.15, { Transparency = 0.75, Thickness = 1 })
	cajaTecla.Text = (tecla and (tecla.Name:gsub("Button",""):gsub("DPad","D-") or tecla.Name)) or "None"
end)

---------------------------------------------------------------------
-- Menú Ajustes
---------------------------------------------------------------------
local menu = crear("Frame", {
	Name = "MenuAjustes",
	Size = UDim2.fromOffset(ANCHO, 0),
	BackgroundColor3 = NEGRO,
	ClipsDescendants = true,
	Visible = false,
	ZIndex = 1,
}, cuerpo)
enmarcar(menu, 22)
for _, m in ipairs({ { 0.78, 70, 190, 0.2 }, { 0.3, 110, 200, 0.13 } }) do
	local _, pintar = crearHalo(menu, UDim2.new(m[1], 0, 0, m[2]), m[3], m[4], 0)
	pintar(PLATA)
end
for i = 1, 34 do
	esquina(crear("Frame", {
		Position = UDim2.new(azar:NextNumber(0.05, 0.95), 0, 0, azar:NextInteger(6, 196)),
		Size = UDim2.fromOffset(i % 6 == 0 and 2 or 1, i % 6 == 0 and 2 or 1),
		BackgroundColor3 = BLANCO,
		BackgroundTransparency = azar:NextNumber(0.1, 0.6),
	}, menu), REDONDO)
end
local asaMenu = crear("TextButton", { Name = "AsaMenu", BackgroundTransparency = 1, Size = TODO, Text = "" }, menu)

local barra = crear("Frame", {
	Name = "Pestanas",
	Position = UDim2.fromOffset(10, 10),
	Size = UDim2.new(1, -20, 0, 30),
	ZIndex = 2,
}, menu)
vidrio(barra, REDONDO)
local marcador = crear("Frame", { Name = "Marcador", Size = UDim2.fromScale(1 / 3, 1), BackgroundColor3 = BLANCO }, barra)
esquina(marcador, REDONDO)
local degradadoMarcador = crear("UIGradient", { Rotation = 90 }, marcador)

local PESTANAS = { "Color", "Font", "Size" }
local ALTO_MENU = { Color = 140, Font = 204, Size = 140 }
local paginas, botonesPestana = {}, {}
local pestana = "Color"

local function pintarPestanas(t)
	degradadoMarcador.Color = ColorSequence.new(t.media, t.agua)
	for nombre, obj in pairs(botonesPestana) do
		obj.TextColor3 = nombre == pestana and textoSobre(t.agua) or TEXTO_SUAVE
	end
end

for i, nombre in ipairs(PESTANAS) do
	paginas[nombre] = crear("Frame", {
		Name = "Pagina" .. nombre,
		Position = UDim2.fromOffset(10, 48),
		Size = UDim2.new(1, -20, 0, ALTO_MENU[nombre] - 58),
		BackgroundTransparency = 1,
		Visible = nombre == pestana,
		ZIndex = 2,
	}, menu)
	botonesPestana[nombre] = crearTexto("TextButton", 15, {
		Name = nombre,
		Position = UDim2.fromScale((i - 1) / 3, 0),
		Size = UDim2.fromScale(1 / 3, 1),
		Text = nombre,
		ZIndex = 2,
	}, barra)
end
alPintar(pintarPestanas)

---------------------------------------------------------------------
-- Página Color
---------------------------------------------------------------------
local arcoiris = false
local miniPlanetas = {}
do
	local cielo = crearTarjeta(paginas.Color, UDim2.fromOffset(0, 0), TODO)
	local LUGAR_ARCOIRIS = UDim2.new(1, -25, 0, 59)

	local anilloMini = crearAnillo(cielo, CENTRO, 56, { { 18.5, 5.4, 3, 3, 36 } }, 1, 3)
	alPintar(function(t)
		for _, tramo in ipairs(anilloMini.bandas[1]) do
			tramo.obj.BackgroundColor3 = tramo.cerca > 0 and BLANCO or t.clara:Lerp(t.profunda, 0.35)
		end
	end)

	local function marcar(lugar)
		anilloMini.mostrar(lugar ~= nil)
		if lugar then
			anilloMini.atras.Position = lugar
			anilloMini.frente.Position = lugar
		end
	end

	local function crearMini(nombre, lugar, filo)
		local zona = crear("TextButton", {
			Name = nombre,
			AnchorPoint = MEDIO,
			Position = lugar,
			Size = UDim2.fromOffset(32, 38),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 2,
		}, cielo)
		local bola = crear("Frame", {
			AnchorPoint = MEDIO,
			Position = CENTRO,
			Size = UDim2.fromOffset(22, 22),
			BackgroundColor3 = BLANCO,
		}, zona)
		esquina(bola, REDONDO)
		borde(bola, 2).Color = filo
		return zona, crear("UIGradient", {}, bola)
	end

	local zonaTono = crear("TextButton", {
		Name = "Tono",
		Position = UDim2.fromOffset(6, 44),
		Size = UDim2.new(1, -52, 0, 30),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 2,
	}, cielo)
	local pistaTono = crear("Frame", {
		AnchorPoint = MEDIO,
		Position = CENTRO,
		Size = UDim2.new(1, -20, 0, 10),
		BackgroundColor3 = BLANCO,
	}, zonaTono)
	esquina(pistaTono, REDONDO)
	local puntosTono = {}
	for i = 0, 6 do
		puntosTono[i + 1] = { i / 6, Color3.fromHSV(i / 6, 0.82, 1) }
	end
	crear("UIGradient", { Color = serieColor(puntosTono) }, pistaTono)
	local perillaTono = crear("Frame", {
		AnchorPoint = MEDIO,
		Size = UDim2.fromOffset(16, 16),
		ZIndex = 2,
	}, pistaTono)
	esquina(perillaTono, REDONDO)
	borde(perillaTono, 3)

	local function moverTono(h)
		perillaTono.Position = UDim2.fromScale(h, 0.5)
		perillaTono.BackgroundColor3 = Color3.fromHSV(h, 0.82, 1)
	end
	moverTono((CONFIG.Color:ToHSV()))

	local function tocarTono(p)
		local h = math.clamp((p.X - pistaTono.AbsolutePosition.X) / math.max(1, pistaTono.AbsoluteSize.X), 0, 1)
		arcoiris = false
		marcar(nil)
		moverTono(h)
		colorMeta = Color3.fromHSV(h, 0.82, 1)
		colorActual = colorMeta
		repintar()
		if Persist.save then Persist.save() end
	end
	seguirDedo(zonaTono, tocarTono, tocarTono)

	marcar(nil)
	for i, color in ipairs(COLORES) do
		local t = derivar(color)
		local lugar = UDim2.new(0.02 + 0.12 * (i - 0.5), 0, 0, 23)
		local zona, degradado = crearMini("Color" .. i, lugar, t.media)
		local vacio = t.fondo:Lerp(t.profunda, 0.5)
		degradado.Rotation = 90
		degradado.Color = serieColor({
			{ 0, vacio },
			{ 0.3, vacio },
			{ 0.31, BLANCO },
			{ 0.38, t.media },
			{ 0.62, t.agua },
			{ 1, t.profunda },
		})
		miniPlanetas[i] = degradado
		zona.Activated:Connect(function()
			arcoiris = false
			colorMeta = color
			colorActual = color
			marcar(lugar)
			moverTono((color:ToHSV()))
			repintar()
			if Persist.save then Persist.save() end
		end)
		if color == CONFIG.Color then
			marcar(lugar)
		end
	end

	local zonaArcoiris, degradadoArcoiris = crearMini("Arcoiris", LUGAR_ARCOIRIS, TEXTO)
	degradadoArcoiris.Color = serieColor(puntosTono)
	pcall(function()
		degradadoArcoiris.Type = Enum.GradientType.Conical
	end)
	zonaArcoiris.Activated:Connect(function()
		arcoiris = not arcoiris
		if arcoiris then
			marcar(LUGAR_ARCOIRIS)
		else
			marcar(nil)
			colorMeta = colorActual
		end
		repintar()
		if Persist.save then Persist.save() end
	end)
end

---------------------------------------------------------------------
-- Página Font
---------------------------------------------------------------------
do
	local fichas = {}

	local function pintarFichas(t)
		for _, f in ipairs(fichas) do
			local elegida = f.fuente == fuenteActual
			f.obj.BackgroundColor3 = elegida and t.agua or TINTA
			f.obj.BackgroundTransparency = elegida and 0 or VIDRIO
			f.obj.TextColor3 = elegida and textoSobre(t.agua) or TEXTO
		end
	end

	for i, fuente in ipairs(FUENTES) do
		local columna, fila = (i - 1) % 3, math.floor((i - 1) / 3)
		local ficha = crear("TextButton", {
			Name = fuente[2],
			Position = UDim2.new(columna / 3, columna * 2, 0, fila * 38),
			Size = UDim2.new(1 / 3, -4, 0, 32),
			AutoButtonColor = false,
			Text = fuente[1],
		}, paginas.Font)
		vidrio(ficha, UDim.new(0, 11), true)
		vestir(ficha, 15, fuente)
		fichas[i] = { obj = ficha, fuente = fuente }
		ficha.Activated:Connect(function()
			usarFuente(fuente)
			pintarFichas(tema)
			if Persist.save then Persist.save() end
		end)
		if fuente[1] == CONFIG.Fuente then
			usarFuente(fuente)
		end
	end
	alPintar(pintarFichas)
end

---------------------------------------------------------------------
-- Página Size
---------------------------------------------------------------------
local tamano = math.clamp(CONFIG.Tamano or 1, TAMANO_MIN, TAMANO_MAX)
local cambiarTamano, mostrarTamano
do
	local tarjeta = crearTarjeta(paginas.Size, UDim2.fromOffset(0, 0), TODO)
	crearTexto("TextLabel", 15, {
		Position = UDim2.fromOffset(14, 8),
		Size = UDim2.fromOffset(90, 24),
		Text = "Size",
		TextXAlignment = Enum.TextXAlignment.Left,
	}, tarjeta)
	local numero = crearTexto("TextLabel", 17, {
		Name = "Porcentaje",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -14, 0, 8),
		Size = UDim2.fromOffset(64, 24),
		TextXAlignment = Enum.TextXAlignment.Right,
	}, tarjeta)
	local volver = crearTexto("TextButton", 13, {
		Name = "Reset",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 9),
		Size = UDim2.fromOffset(62, 22),
		Text = "Reset",
		TextColor3 = TEXTO_SUAVE,
		AutoButtonColor = false,
	}, tarjeta)
	vidrio(volver, REDONDO, true)

	local function crearPaso(nombre, x, ancla, paso)
		local obj = crear("TextButton", {
			Name = nombre,
			AnchorPoint = Vector2.new(ancla, 0.5),
			Position = UDim2.new(ancla, x, 0, 56),
			Size = UDim2.fromOffset(32, 32),
			AutoButtonColor = false,
			Text = "",
		}, tarjeta)
		vidrio(obj, REDONDO)
		conPulso(obj)
		pieza(obj, 10, 15, 12, 2)
		if paso > 0 then
			pieza(obj, 15, 10, 2, 12)
		end
		obj.Activated:Connect(function()
			cambiarTamano(tamano + paso)
		end)
	end
	crearPaso("Menos", 10, 0, -0.1)
	crearPaso("Mas", -10, 1, 0.1)

	local zona = crear("TextButton", {
		Name = "BarraTamano",
		Position = UDim2.fromOffset(46, 40),
		Size = UDim2.new(1, -92, 0, 32),
		BackgroundTransparency = 1,
		Text = "",
	}, tarjeta)
	local pista = crear("Frame", {
		AnchorPoint = MEDIO,
		Position = CENTRO,
		Size = UDim2.new(1, -20, 0, 6),
		BackgroundColor3 = BLANCO,
		BackgroundTransparency = 0.82,
	}, zona)
	esquina(pista, REDONDO)
	local lleno = crear("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = BLANCO }, pista)
	esquina(lleno, REDONDO)
	local degradado = crear("UIGradient", {}, lleno)
	local perilla = crear("Frame", {
		AnchorPoint = MEDIO,
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.fromOffset(14, 14),
		BackgroundColor3 = BLANCO,
		ZIndex = 2,
	}, pista)
	esquina(perilla, REDONDO)
	local aro = borde(perilla, 3)
	alPintar(function(t)
		degradado.Color = ColorSequence.new(t.agua, t.clara)
		aro.Color = t.agua
	end)

	mostrarTamano = function(valor, segundos)
		local parte = (valor - TAMANO_MIN) / (TAMANO_MAX - TAMANO_MIN)
		animar(lleno, segundos or 0.2, { Size = UDim2.fromScale(parte, 1) })
		animar(perilla, segundos or 0.2, { Position = UDim2.fromScale(parte, 0.5) })
		numero.Text = math.floor(valor * 100 + 0.5) .. "%"
	end

	local elegido = 1
	local function tocar(p)
		local parte = math.clamp((p.X - pista.AbsolutePosition.X) / math.max(1, pista.AbsoluteSize.X), 0, 1)
		elegido = math.floor((TAMANO_MIN + parte * (TAMANO_MAX - TAMANO_MIN)) * 20 + 0.5) / 20
		mostrarTamano(elegido, 0.05)
	end
	seguirDedo(zona, tocar, tocar, function()
		cambiarTamano(elegido)
	end)
	volver.Activated:Connect(function()
		cambiarTamano(1)
	end)
end

---------------------------------------------------------------------
-- Minimizar, menú y mover
---------------------------------------------------------------------
local minimizada, menuAbierto, bloqueado, movido = false, false, false, false
local deseo, posicion = Vector2.new(0, 0), Vector2.new(0, 0)
local viaje
local escalaMeta = 1

local function pantalla()
	local v = gui.AbsoluteSize
	if v.X < 50 and workspace.CurrentCamera then
		v = workspace.CurrentCamera.ViewportSize
	end
	return math.max(v.X, 200), math.max(v.Y, 200)
end

local function menuAlLado()
	local ancho, alto = pantalla()
	return ancho > alto
end

local function altoPanel()
	return minimizada and ALTO_MINI or ALTO
end

local function espacio()
	local derecha, abajo = ANCHO - BX + 4, altoPanel() - BY + 4
	if menuAbierto then
		if menuAlLado() then
			derecha = derecha + SEPARACION + ANCHO_LADO
			abajo = math.max(abajo, ALTO_MENU[pestana] - BY + 4)
		else
			abajo = abajo + SEPARACION + ALTO_MENU[pestana]
		end
	end
	return BX + 20, derecha, BY + 12, abajo
end

local function entre(v, minimo, maximo)
	if minimo > maximo then
		return (minimo + maximo) / 2
	end
	return math.clamp(v, minimo, maximo)
end

local function colocar(segundos)
	local ancho, alto = pantalla()
	local izq, der, arriba, abajo = espacio()
	local s = escalaMeta
	posicion = Vector2.new(
		entre(deseo.X, izq * s + 4, ancho - der * s - 4),
		entre(deseo.Y, arriba * s + 4, alto - abajo * s - 4)
	)
	local destino = UDim2.fromOffset(math.floor(posicion.X + 0.5), math.floor(posicion.Y + 0.5))
	if viaje then
		viaje:Cancel()
		viaje = nil
	end
	if segundos then
		viaje = animar(raiz, segundos, { Position = destino }, Enum.EasingStyle.Quart)
	else
		raiz.Position = destino
	end
end

cambiarTamano = function(novo)
	tamano = math.clamp(math.floor(novo * 20 + 0.5) / 20, TAMANO_MIN, TAMANO_MAX)
	escalaMeta = tamano
	animar(escala, 0.25, { Scale = tamano }, Enum.EasingStyle.Quart)
	mostrarTamano(tamano, 0.18)
	colocar(0.25)
	if Persist.save then Persist.save() end
end

local function posicaoMenu()
	local alLado = menuAlLado()
	local largura = alLado and ANCHO_LADO or ANCHO
	local altura = ALTO_MENU[pestana] or 140
	if alLado then
		return UDim2.fromOffset(ANCHO + SEPARACION - BX, -BY), UDim2.fromOffset(largura, altura)
	end
	return UDim2.fromOffset(-BX, -BY + altoPanel() + SEPARACION), UDim2.fromOffset(largura, altura)
end

local function aplicarMenu(segundos)
	local pos, tam = posicaoMenu()
	if not menuAbierto then
		tam = UDim2.fromOffset(tam.X.Offset, 0)
	end
	if segundos then
		if menuAbierto then
			menu.Visible = true
		end
		local tween = animar(menu, segundos, { Position = pos, Size = tam }, Enum.EasingStyle.Quart)
		if not menuAbierto then
			tween.Completed:Connect(function()
				if not menuAbierto then
					menu.Visible = false
				end
			end)
		end
	else
		menu.Visible = menuAbierto
		menu.Position = pos
		menu.Size = tam
	end
end

local function abrirMenu(abrir)
	if menuAbierto == abrir then return end
	menuAbierto = abrir
	encenderMenu(abrir)
	aplicarMenu(0.28)
	colocar(0.25)
end

local function mostrarPestana(nome)
	pestana = nome
	for n, p in pairs(paginas) do
		p.Visible = (n == nome)
	end
	local idx = 1
	for i, n in ipairs(PESTANAS) do
		if n == nome then
			idx = i
			break
		end
	end
	animar(marcador, 0.2, { Position = UDim2.fromScale((idx - 1) / 3, 0) }, Enum.EasingStyle.Quart)
	pintarPestanas(tema)
	if menuAbierto then
		aplicarMenu(0.2)
	end
end

for nome, botao in pairs(botonesPestana) do
	botao.Activated:Connect(function()
		mostrarPestana(nome)
	end)
end

local function alternarMinimizar()
	minimizada = not minimizada
	if minimizada and menuAbierto then
		menuAbierto = false
		encenderMenu(false)
		aplicarMenu(0.22)
	end
	animar(panel, 0.28, { Size = UDim2.fromOffset(ANCHO, altoPanel()) }, Enum.EasingStyle.Quart)
	animar(dibujoFlecha, 0.25, { Rotation = minimizada and 180 or 0 }, Enum.EasingStyle.Quart)
	colocar(0.25)
end

-- Botones de cabecera
botonMinimizar.Activated:Connect(alternarMinimizar)
botonCandado.Activated:Connect(function()
	bloqueado = not bloqueado
	cerrarCandado(bloqueado)
	encenderCandado(bloqueado)
end)
botonMenu.Activated:Connect(function()
	abrirMenu(not menuAbierto)
end)

-- Botón principal (el planeta ya no activa nada)
boton.Activated:Connect(alternar)

-- Arrastre
do
	local arrastando, inicioPonteiro, origemArrasto = false, nil, nil
	local function podeArrastar(asaObj)
		seguirDedo(asaObj, function(p)
			if bloqueado then return end
			arrastando = true
			inicioPonteiro = Vector2.new(p.X, p.Y)
			origemArrasto = Vector2.new(raiz.Position.X.Offset, raiz.Position.Y.Offset)
			if viaje then
				viaje:Cancel()
				viaje = nil
			end
		end, function(p)
			if not arrastando then return end
			local d = Vector2.new(p.X, p.Y) - inicioPonteiro
			deseo = origemArrasto + d
			colocar()
			movido = true
		end, function()
			arrastando = false
		end)
	end
	podeArrastar(asa)
	podeArrastar(asaMenu)
end

-- Teclado + control (gamepad)
local function isPad(input)
	local t = input.UserInputType
	if t == Enum.UserInputType.Gamepad1 or t == Enum.UserInputType.Gamepad2
		or t == Enum.UserInputType.Gamepad3 or t == Enum.UserInputType.Gamepad4 then
		return true
	end
	local n = t and t.Name
	return type(n) == "string" and n:sub(1, 7) == "Gamepad"
end

local PAD_NAMES = {
	ButtonA = "A", ButtonB = "B", ButtonX = "X", ButtonY = "Y",
	ButtonL1 = "LB", ButtonR1 = "RB", ButtonL2 = "LT", ButtonR2 = "RT",
	ButtonL3 = "L3", ButtonR3 = "R3", ButtonStart = "START", ButtonSelect = "SEL",
	DPadUp = "D-UP", DPadDown = "D-DN", DPadLeft = "D-LT", DPadRight = "D-RT",
}

local function keyLabel(k)
	if not k then return "None" end
	if PAD_NAMES[k.Name] then return PAD_NAMES[k.Name] end
	return k.Name
end

UserInputService.InputBegan:Connect(function(input, processed)
	local isKey = input.UserInputType == Enum.UserInputType.Keyboard
	local pad = isPad(input)

	-- Captura de keybind: teclado o mando
	if capturandoTecla then
		if isKey then
			local k = input.KeyCode
			if k == Enum.KeyCode.Backspace or k == Enum.KeyCode.Delete then
				tecla = nil
			elseif k ~= Enum.KeyCode.Escape and k ~= Enum.KeyCode.Unknown then
				tecla = k
			else
				-- Escape cancela sin cambiar
				capturandoTecla = false
				cajaTecla.Text = keyLabel(tecla)
				cajaTecla:ReleaseFocus()
				return
			end
		elseif pad then
			local k = input.KeyCode
			if k == Enum.KeyCode.Unknown then return end
			if k.Name:find("Thumbstick") then return end
			if k == Enum.KeyCode.ButtonB then
				-- B cancela captura
				capturandoTecla = false
				cajaTecla.Text = keyLabel(tecla)
				cajaTecla:ReleaseFocus()
				return
			end
			tecla = k
		else
			return
		end
		capturandoTecla = false
		cajaTecla.Text = keyLabel(tecla)
		pcall(function() cajaTecla:ReleaseFocus() end)
		if Persist.save then Persist.save() end
		return
	end

	-- Toggle DNS / minimizar
	if isKey then
		if processed then return end
		if UserInputService:GetFocusedTextBox() then return end
		if input.KeyCode == CONFIG.TeclaMinimizar then
			alternarMinimizar()
			return
		end
		if tecla and input.KeyCode == tecla then
			alternar()
		end
	elseif pad then
		-- en mando no bloquear por processed (el juego a veces lo marca)
		if tecla and input.KeyCode == tecla then
			alternar()
		end
	end
end)

-- Guardar ajustes (skydns.json)
Persist.save = function()
	if type(writefile) ~= "function" then return end
	if Persist.pending then return end
	Persist.pending = true
	task.delay(0.4, function()
		Persist.pending = false
		pcall(function()
			writefile(Persist.file, HttpService:JSONEncode({
				color = {
					math.floor(colorActual.R * 255 + 0.5),
					math.floor(colorActual.G * 255 + 0.5),
					math.floor(colorActual.B * 255 + 0.5),
				},
				font = fuenteActual and fuenteActual[1] or "Fredoka",
				size = tamano,
				keybind = tecla and tecla.Name or false,
				power = valores.Power,
				delay = valores.Delay,
			}))
		end)
	end)
end

-- Inicialización visual
pintarPestanas(tema)
mostrarTamano(tamano, 0)
escalaMeta = tamano
escala.Scale = tamano
do
	local w, h = pantalla()
	deseo = Vector2.new(w * 0.5, h * 0.5)
end
colocar()
escalaCuerpo.Scale = 0
animar(escalaCuerpo, 0.45, { Scale = 1 }, Enum.EasingStyle.Back)

-- Loop de animación, color, FPS y ping
local reloj = 0
local quadros, tempoQuadros = 0, 0
RunService.Heartbeat:Connect(function(dt)
	reloj = reloj + dt

	-- Cambio de color suave
	if arcoiris then
		colorMeta = Color3.fromHSV((os.clock() * 0.09) % 1, 0.82, 1)
	end
	if colorMeta ~= colorActual then
		local nova = colorActual:Lerp(colorMeta, 1 - math.exp(-dt * 10))
		if (nova - colorMeta).Magnitude < 0.004 then
			nova = colorMeta
		end
		colorActual = nova
		repintar()
	end

	if CONFIG.FondoAnimado then
		moverFondo(dt, reloj)
	end
	planeta.mover(dt, reloj, activo)
	moverBoton(reloj)

	quadros += 1
	tempoQuadros += dt
	if tempoQuadros >= 0.5 then
		local fps = math.floor(quadros / tempoQuadros + 0.5)
		local ping = 0
		pcall(function()
			ping = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5)
		end)
		datoFps.Text = "FPS " .. fps
		datoPing.Text = ping .. " ms"
		quadros, tempoQuadros = 0, 0
	end
end)