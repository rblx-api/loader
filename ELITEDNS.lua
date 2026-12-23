--[[
    LAGGER DNS DE ÉLITE | Compacto + Autoguardado + Tamaño UI animado
    Solo INICIO · Config desde abajo · Auto-guarda todo
    ★ Tema: ROJO Y NEGRO ★
    ★ GUI TRANSPARENTE · Fondo: rbxassetid://97257996297642 ★
]]

local Players = game:GetService("Players")
RunService local = juego:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = juego:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Jugadores.LocalPlayer

-- ────────────────────────────────────────────
-- CONFIG
-- ────────────────────────────────────────────
local CONFIG_FILE = "elite_dns_lagger_config.json"
Valores predeterminados locales = { potencia = 4200000, retardo = 0.185, clave = "G", tamaño = 1.0 }

función local loadConfig()
	local ok, datos = pcall(función()
		Si es archivo y es archivo(CONFIG_FILE) entonces
			return HttpService:JSONDecode(readfile(CONFIG_FILE))
		fin
	fin)
	Si está bien y type(data) == "table" entonces
		return {
			potencia = tonumber(data.power) o Defaults.power,
			retraso = tonumber(data.delay) o Defaults.delay,
			clave = tostring(data.key o Defaults.key),
			tamaño = tonumber(data.size) o Defaults.size,
		}
	fin
	return { power = Defaults.power, delay = Defaults.delay, key = Defaults.key, size = Defaults.size }
fin

función local saveConfig(cfg)
	pcall(function()
		writefile(CONFIG_FILE, HttpService:JSONEncode({
			potencia = cfg.power, retardo = cfg.delay, clave = cfg.key, tamaño = cfg.size,
		}))
	fin)
fin

local Guardado = cargarConfiguración()

-- ────────────────────────────────────────────
-- MOTOR
-- ────────────────────────────────────────────
Motor local = {
	running = false, thread = nil, remote = nil, resolving = false,
	incendios = 0, últimoError = nil, potencia = Saved.power, retardo = Saved.delay,
	caché = nulo, cacheKey = nulo, startTime = 0,
}

función local getRemote()
	local NAME = "c6425381-a7ec-4433-aaf9-4992e641a82c"
	local KIND = "auto"
	IDENTIDAD local = 8
	local MEMORY_CATEGORY = "Packages.Net"
	tiempo de espera local = 13
	local ORDEN = { "EventoRemoto", "FunciónRemota", "EventoRemotoNoReliable" }

	tienda local = getgenv y seleccionar(2, pcall(getgenv)) o nil
	local cacheKey = NOMBRE .. "/" .. TIPO
	si type(store) == "table" entonces
		local hit = rawget(store, "__getRemoteCache")
		si type(hit) == "table" y hit[cacheKey] entonces
			Devuelve hit[cacheKey].name, hit[cacheKey].remote
		fin
	fin

	local setIdentity = setthreadidentity o setidentity o set_thread_identity
	local getIdentity = getthreadidentity o getidentity o get_thread_identity

	BLOQUE local = {
		"cloneref", "getrenv", "getgenv", "getreg", "getgc", "getupvalues", "getupvalue",
		"setupvalue", "getconstants", "getproto", "getnamecallmethod", "setnamecallmethod",
		"superflow_bytecode", "hookfunction", "hookmetamethod", "newcclosure", "clonefunction",
		"getrawmetatable", "setrawmetatable", "setreadonly", "isreadonly", "getsenv",
		"getcallingscript", "getscriptclosure", "getinstances", "getnilinstances",
		"getloadedmodules", "getconnections", "firesignal", "checkcaller", "islclosure",
		"iscclosure", "setthreadidentity", "getthreadidentity", "request", "http_request",
		"establecerportapapeles", "escribirarchivo", "leerarchivo", "listararchivos", "descompilar",
		"saveinstance", "gethui", "identifyexecutor", "syn",
	}

	ESTÁNDAR local = {
		"assert", "error", "pcall", "xpcall", "select", "type", "typeof", "tostring",
		"tonumber", "ipairs", "pairs", "next", "rawget", "rawset", "rawequal", "setmetatable",
		"getmetatable", "unpack", "print", "warn", "require", "getfenv", "setfenv", "string",
		"tabla", "matemáticas", "os", "coroutine", "depuración", "bit32", "búfer", "utf8", "tarea", "juego",
		"espacio de trabajo", "Instancia", "Enumeración", "Vector2", "Vector3", "CFrame", "Color3", "UDim",
		"UDim2", "Ray", "TweenInfo", "NumberRange", "Random", "DateTime", "tick", "time",
		"esperar", "generar",
	}

	función local dirtyNames(env)
		local encontrado = {}
		para _, clave en ipairs(BLOQUE) hacer
			local ok, valor = pcall(function() return env[key] end)
			Si está bien y el valor es prácticamente nulo, entonces table.insert(found, key)
		fin
		devuelto encontrado
	fin

	local cleanEnv
	do
		local renv = getrenv y select(2, pcall(getrenv)) o nil
		si type(renv) == "table" y #dirtyNames(renv) == 0 entonces
			cleanEnv = renv
		else
			fuente local = (type(renv) == "table" and renv) or (getgenv and getgenv()) or _G
			entorno local = {}
			pcall(function() for k, v in pairs(source) do env[k] = v end end)
			para _, k en ipairs(ESTÁNDAR) hacer
				si env[k] == nil entonces
					local ok, v = pcall(function() return source[k] end)
					Si está bien, entonces env[k] = v fin
				fin
			fin
			para _, k en ipairs(BLOCK) hacer env[k] = nil fin
			env._G, env.shared, env.script = env, {}, nil
			para _, k en ipairs({ "pcall", "getfenv", "type", "typeof", "table", "string" }) hacer
				Si env[k] == nil entonces env = nil break end
			fin
			cleanEnv = env
		fin
	fin

	Si no existe un entorno limpio, entonces devuelve nil, "no hay un entorno limpio utilizable".

	función local scrub(fn)
		Si setfenv entonces pcall(setfenv, fn, cleanEnv) fin
		return fn
	fin

	función local onCleanThread(fn)
		local fuera, fracaso, terminado
		local callerIdentity = getIdentity y select(2, pcall(getIdentity)) o nil
		función local restore()
			si setIdentity y type(callerIdentity) == "number" entonces
				pcall(setIdentity, callerIdentity)
			fin
		fin
		cuerpo local = frotar(función()
			Si setIdentity entonces pcall(setIdentity, IDENTITY) fin
			Si setfenv entonces pcall(setfenv, 0, cleanEnv) fin
			Si debug y debug.setmemorycategory, entonces pcall(debug.setmemorycategory, MEMORY_CATEGORY) fin
			local ok, resultado = pcall(fn)
			Si está bien, entonces el resultado es igual a la salida; de lo contrario, el resultado es igual al fallo.
			terminado = verdadero
		fin)
		hilo local = corrutina.create(cuerpo)
		local reanudado, err = coroutine.resume(hilo)
		restaurar()
		Si no se reanuda, entonces devuelve nil, tostring(err) fin
		local esperado = 0
		mientras no se haya terminado y se haya esperado < TIEMPO DE ESPERA hacer
			tarea.esperar(0.05); esperado += 0.05; restaurar()
		fin
		restaurar()
		Si no ha terminado, devuelve nil, "tiempo de espera agotado".
		Devolver, error
	fin

	función local looksLikeNet(valor)
		Si type(value) ~= "table" entonces devolver falso fin
		local ok, res = pcall(function()
			return type(rawget(value, "RemoteEvent")) == "function"
				y type(rawget(value, "RemoteFunction")) == "function"
		fin)
		devolver ok y res == true
	fin

	Red local
	Si getgc entonces
		local ok, objetos = pcall(getgc, true)
		Si está bien y type(objects) == "table" entonces
			para _, obj en ipairs(objects) hacer
				Si se parece a Net(obj), entonces Net = obj. Salir.
			fin
		fin
	fin

	si no es Net entonces
		paquetes locales = ReplicatedStorage:FindFirstChild("Packages")
		módulo local = paquetes y paquetes:FindFirstChild("Net")
		Si no es el módulo, entonces devuelve nil, "falta Net" fin
		resultado local = onCleanThread(scrub(function() return require(module) end))
		Si no se parece a la red (resultado), entonces devuelve nil, "Red inválida".
		Neto = resultado
	fin

	tipos locales = (TIPO == "auto") y ORDEN o { TIPO }
	para _, tipo en ipairs(tipos) hacer
		getter local = rawget(Net, tipo)
		si type(getter) == "function" entonces
			local remoto = onCleanThread(scrub(function() return getter(Net, NAME) end))
			si remoto ~= nil entonces
				local completo = tostring(remoto)
				pcall(function() full = remote.Name end)
				si type(store) == "table" entonces
					caché local = rawget(store, "__getRemoteCache")
					si type(cache) ~= "table" entonces
						caché = {}
						pcall(function() store.__getRemoteCache = cache end)
					fin
					caché[claveCaché] = { nombre = completo, remoto = remoto }
				fin
				devolver completo, remoto
			fin
		fin
	fin
	Devuelve nulo, "no encontrado"
fin

función local resolveRemote()
	local okLegacy, rLegacy = pcall(function()
		return ReplicatedStorage.Packages.Net:GetChildren()[806]
	fin)
	Si okLegacy y typeof(rLegacy) == "Instance" entonces devuelve rLegacy.
	local okHashed, _, rHashed = pcall(getRemote)
	Si okHashed y typeof(rHashed) == "Instance" entonces devuelve rHashed.
	devuelve nil
fin

función local tryResolveAsync()
	Si Engine.resolving entonces regresar fin
	Engine.resolving = true
	task.spawn(function()
		local r = resolveRemote()
		Si r entonces Engine.remote = r fin
		Engine.resolving = false
	fin)
fin

función local buildBuffer(n)
	local ok, b = pcall(function() return buffer.create(n) end)
	Si ok y b, entonces devolver b.
	return string.rep("\0", n)
fin

función Engine.buildCurrent()
	local n = Motor.potencia
	clave local = tostring(n)
	Si Engine.cache no es nulo y Engine.cacheKey es igual a key, entonces devuelve Engine.cache.
	Engine.cache = buildBuffer(n)
	Engine.cacheKey = clave
	return Engine.cache
fin

función Engine.fireOnce()
	Si no hay control remoto, entonces Engine.lastError = "no hay control remoto" y devuelve falso.
	carga útil local = Engine.buildCurrent()
	Si payload es nulo, entonces Engine.lastError = "no payload" y devuelve falso.
	local ok, err = pcall(function() Engine.remote:FireServer(payload) end)
	Si todo está correcto, entonces Engine.fires += 1; Engine.lastError = nil; return true
	else Engine.lastError = tostring(err); return false end
fin

función Engine.start()
	Si Engine.running, entonces regresar.
	Engine.running = true
	Engine.startTime = os.clock()
	tryResolveAsync()
	Engine.thread = task.spawn(function()
		mientras Engine.running haga
			Si Engine.remote entonces
				pcall(Engine.fireOnce)
				Si Engine.delay > 0, entonces task.wait(Engine.delay)
				de lo contrario RunService.Heartbeat:Wait() fin
			else
				tryResolveAsync(); task.wait(0.2)
			fin
		fin
	fin)
fin

función Engine.stop()
	Engine.running = false
	Si Engine.thread es nulo, entonces pcall(task.cancel, Engine.thread); Engine.thread = nil
fin

-- ────────────────────────────────────────────
-- COLORES
-- ────────────────────────────────────────────
local C = {
	bg = Color3.fromRGB(0, 0, 0),
	entrada = Color3.fromRGB(22, 22, 22),
	acento = Color3.fromRGB(255, 0, 45),
	acentoOscuro = Color3.fromRGB(120, 0, 20),
	blanco = Color3.fromRGB(255, 245, 245),
	gris = Color3.fromRGB(160, 160, 160),
	gris oscuro = Color3.fromRGB(35, 35, 35),
	verde = Color3.fromRGB(50, 225, 145),
	ámbar = Color3.fromRGB(245, 190, 50),
	rojo = Color3.fromRGB(255, 30, 30),
	negro = Color3.fromRGB(0, 0, 0),
}

-- ────────────────────────────────────────────
-- AYUDANTES
-- ────────────────────────────────────────────
función local protect(gui)
	Si syn y syn.protect_gui entonces syn.protect_gui(gui); gui.Parent = CoreGui
	elseif gethui then gui.Parent = gethui()
	de lo contrario gui.Parent = CoreGui fin
fin

función local corner(obj, r)
	local c = Instancia.new("UICorner")
	c.CornerRadius = UDim.new(0, r o 9)
	c.Parent = obj
	devolver c
fin

función local trazo(obj, color, grosor, trans)
	local s = Instancia.new("UIStroke")
	s.Color = color o C.accent
	s.Espesor = grueso o 1.3
	s.Transparencia = trans o 0,4
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = obj
	devolver s
fin

función local textStroke(etiqueta, color, grosor)
	local s = Instancia.new("UIStroke")
	s.Color = color o Color3.fromRGB(120, 0, 20)
	s.Espesor = grueso o 1.1
	s.Transparencia = 0.35
	s.Parent = etiqueta
	devolver s
fin

función local tween(obj, props, t, style, dir)
	local tw = TweenService:Create(obj, TweenInfo.new(t o 0.25, style o Enum.EasingStyle.Quint, dir o Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
fin

-- ────────────────────────────────────────────
-- UI
-- ────────────────────────────────────────────
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ELITE_DNS_LAGGER"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999
proteger(ScreenGui)

BASE_W local, BASE_H = 210, 110
BASE_CONFIG_H local = 168
local uiScale = math.clamp(Saved.size, 0.75, 1.5)

función local S(n) devuelve math.floor(n * uiScale + 0.5) fin

local W, H, CH = S(BASE_W), S(BASE_H), S(BASE_CONFIG_H)

local Shadow = Instancia.new("ImageLabel")
Shadow.Name = "Shadow"
Shadow.Size = UDim2.new(0, W + 36, 0, H + 36)
Shadow.Position = UDim2.new(0.5, -(W + 36) / 2, 0.5, -(H + 36) / 2)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://6014261993"
Sombra.ImageColor3 = Color3.fromRGB(255, 0, 40)
Shadow.ImageTransparency = 0.48
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(49, 49, 450, 450)
Shadow.ZIndex = 0
Shadow.Parent = ScreenGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, W, 0, H)
Main.Position = UDim2.new(0.5, -W / 2, 0.5, -H / 2)
Main.BackgroundColor3 = C.bg
Main.BackgroundTransparency = 1 -- ★ TRANSPARENTE ★
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.ZIndex = 1
Main.Parent = ScreenGui
corner(Main, S(11))
trazo(Principal, C.accent, 1.5, 0.35)

-- ★ IMAGEN DE FONDO (visible al 100%) ★
local BgImage = Instance.new("ImageLabel")
BgImage.Name = "BackgroundImage"
BgImage.Size = UDim2.new(1, 0, 1, 0)
BgImage.BackgroundTransparency = 1
BgImage.Image = "rbxassetid://97257996297642"
BgImage.ImageTransparency = 0.0 -- ★ totalmente visible ★
BgImage.ScaleType = Enum.ScaleType.Crop
BgImage.ZIndex = 1
BgImage.Parent = Main
corner(BgImage, S(11))

-- Sin superposición oscura para que la imagen se vea limpia
-- (si quieres texto más legible, sube BgOverlay.BackgroundTransparency)

-- ENCABEZADO
local Encabezado = Instancia.new("Marco")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, S(36))
Header.BackgroundColor3 = C.accentDark
Header.BackgroundTransparency = 0.25 -- ★ semitransparente ★
Header.BorderSizePixel = 0
Header.ZIndex = 10
Encabezado.Padre = Principal
corner(Header, S(11))

local HeaderFix = Instance.new("Frame")
HeaderFix.Size = UDim2.new(1, 0, 0, S(12))
HeaderFix.Position = UDim2.new(0, 0, 1, -S(12))
HeaderFix.BackgroundColor3 = C.accentDark
HeaderFix.BackgroundTransparency = 0.25
HeaderFix.BorderSizePixel = 0
HeaderFix.ZIndex = 10
HeaderFix.Parent = Header

local Título = Instancia.new("Etiqueta de texto")
Título.Tamaño = UDim2.new(1, -S(90), 0, S(16))
Título.Posición = UDim2.new(0, S(10), 0, S(3))
Título.TransparenciaDeFondo = 1
Título.Texto = "ELITE DNS LAGGER"
Título.Fuente = Enum.Fuente.GothamBlack
Título.Tamaño del texto = S(11)
Título.ColorTexto3 = C.blanco
Título.AlineaciónXTexto = Enumeración.AlineaciónXTexto.Izquierda
Título.ZIndex = 11
Título.Padre = Encabezado
trazo de texto(Título, Color3.deRGB(60, 0, 10), 1.3)

local StatusDot = Instancia.new("Marco")
StatusDot.Size = UDim2.new(0, S(6), 0, S(6))
StatusDot.Position = UDim2.new(0, S(10), 0, S(22))
StatusDot.BackgroundColor3 = C.green
StatusDot.BorderSizePixel = 0
StatusDot.ZIndex = 11
StatusDot.Parent = Header
corner(StatusDot, 99)

local Subtítulo = Instancia.new("Etiqueta de texto")
Subtítulo.Tamaño = UDim2.new(1, -S(95), 0, S(12))
Subtítulo.Posición = UDim2.new(0, S(20), 0, S(20))
Subtítulo.TransparenciaDeFondo = 1
Subtítulo.Texto = "0 fps · 0 ms"
Subtítulo.Fuente = Enum.Fuente.GothamMedium
Subtítulo.Tamaño del texto = S(10)
Subtítulo.TextColor3 = Color3.fromRGB(255, 160, 160)
Subtítulo.AlineaciónXTexto = Enumeración.AlineaciónXTexto.Izquierda
Subtítulo.ZIndex = 11
Subtítulo.Padre = Encabezado

local LockBtn = Instance.new("TextButton")
LockBtn.Size = UDim2.new(0, S(48), 0, S(20))
LockBtn.Position = UDim2.new(1, -S(80), 0.5, -S(10))
LockBtn.BackgroundColor3 = C.darkGray
LockBtn.BackgroundTransparency = 0.15
LockBtn.BorderSizePixel = 0
LockBtn.Text = "Desbloquear"
LockBtn.Font = Enum.Font.GothamBold
LockBtn.TextSize = S(10)
LockBtn.TextColor3 = C.white
LockBtn.AutoButtonColor = false
LockBtn.ZIndex = 11
LockBtn.Parent = Header
corner(LockBtn, 6)

local PlusBtn = Instancia.new("Botón de texto")
PlusBtn.Size = UDim2.new(0, S(22), 0, S(22))
PlusBtn.Position = UDim2.new(1, -S(30), 0.5, -S(11))
PlusBtn.BackgroundColor3 = C.accent
PlusBtn.BackgroundTransparency = 0.1
PlusBtn.BorderSizePixel = 0
PlusBtn.Text = "+"
PlusBtn.Font = Enum.Font.GothamBlack
PlusBtn.TextSize = S(16)
PlusBtn.TextColor3 = C.white
PlusBtn.AutoButtonColor = false
PlusBtn.ZIndex = 11
PlusBtn.Parent = Header
corner(PlusBtn, 6)

-- BOTÓN START / STOP
local StartBtn = Instance.new("TextButton")
StartBtn.Name = "StartBtn"
StartBtn.Size = UDim2.new(1, -S(18), 0, S(34))
StartBtn.Position = UDim2.new(0, S(9), 0, S(46))
StartBtn.BackgroundColor3 = C.accent
StartBtn.BackgroundTransparency = 0.15 -- ★ semitransparente ★
StartBtn.BorderSizePixel = 0
StartBtn.Text = "INICIO"
StartBtn.Font = Enum.Font.GothamBlack
StartBtn.TextSize = S(14)
StartBtn.TextColor3 = C.black
StartBtn.AutoButtonColor = false
StartBtn.ClipsDescendants = true
StartBtn.ZIndex = 30
StartBtn.Parent = Main
corner(StartBtn, 9)
textStroke(InicioBtn, Color3.fromRGB(0, 0, 0), 1.2)

local StartShine = Instancia.new("Marco")
StartShine.Size = UDim2.new(0.32, 0, 1.5, 0)
StartShine.Position = UDim2.new(-0.5, 0, -0.25, 0)
StartShine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
StartShine.BackgroundTransparency = 0.8
StartShine.BorderSizePixel = 0
StartShine.Rotation = 20
StartShine.ZIndex = 31
StartShine.Parent = StartBtn
corner(StartShine, 4)

task.spawn(function()
	mientras que StartBtn y StartBtn.Parent lo hacen
		StartShine.Position = UDim2.new(-0.55, 0, -0.25, 0)
		tween(StartShine, { Position = UDim2.new(1.25, 0, -0.25, 0) }, 1.5, Enum.EasingStyle.Linear)
		tarea.espera(2.6 + math.random() * 1.4)
	fin
fin)

-- ────────────────────────────────────────────
-- PANEL DE CONFIGURACIÓN
-- ────────────────────────────────────────────
local ConfigOpen = false

local ConfigPanel = Instancia.new("Marco")
ConfigPanel.Size = UDim2.new(1, 0, 0, 0)
ConfigPanel.Position = UDim2.new(0, 0, 1, 0)
ConfigPanel.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
ConfigPanel.BackgroundTransparency = 0.15 -- ★ semitransparente ★
ConfigPanel.BorderSizePixel = 0
ConfigPanel.ClipsDescendants = true
ConfigPanel.ZIndex = 40
ConfigPanel.Parent = Main
corner(ConfigPanel, S(11))

local ConfigInner = Instance.new("Frame")
ConfigInner.Size = UDim2.new(1, -S(14), 0, CH - S(10))
ConfigInner.Position = UDim2.new(0, S(7), 0, S(6))
ConfigInner.BackgroundTransparency = 1
ConfigInner.ZIndex = 42
ConfigInner.Parent = ConfigPanel

local ConfigTitle = Instancia.new("Etiqueta de texto")
ConfigTitle.Size = UDim2.new(1, 0, 0, S(16))
ConfigTitle.BackgroundTransparency = 1
ConfigTitle.Text = "CONFIG"
ConfigTitle.Font = Enum.Font.GothamBlack
ConfigTitle.TextSize = S(12)
ConfigTitle.TextColor3 = C.white
ConfigTitle.TextXAlignment = Enum.TextXAlignment.Left
ConfigTitle.ZIndex = 42
ConfigTitle.Parent = ConfigInner

función local makeRow(parent, label, default, y)
	local lbl = Instancia.new("Etiqueta de texto")
	lbl.Size = UDim2.new(0, S(46), 0, S(22))
	lbl.Position = UDim2.new(0, 0, 0, y)
	lbl.BackgroundTransparency = 1
	lbl.Text = etiqueta
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = S(11)
	lbl.TextColor3 = C.gray
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 42
	lbl.Parent = parent

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(1, -S(50), 0, S(24))
	box.Position = UDim2.new(0, S(48), 0, y - 1)
	box.BackgroundColor3 = C.input
	box.BackgroundTransparency = 0.1
	box.BorderSizePixel = 0
	box.Text = default
	box.Font = Enum.Font.GothamBold
	box.TextSize = S(12)
	box.TextColor3 = C.white
	box.ClearTextOnFocus = false
	box.ZIndex = 42
	box.Parent = parent
	corner(box, 7)
	cuadro de retorno
fin

local PowerBox = makeRow(ConfigInner, "Power", string.format("%.1f", Engine.power / 1000000), S(24))
local DelayBox = makeRow(ConfigInner, "Retraso", string.format("%.3f", Engine.delay), S(52))

local KeyLabel = Instance.new("TextLabel")
KeyLabel.Size = UDim2.new(0, S(46), 0, S(22))
KeyLabel.Position = UDim2.new(0, 0, 0, S(80))
KeyLabel.BackgroundTransparency = 1
KeyLabel.Text = "Tecla"
KeyLabel.Font = Enum.Font.GothamBold
KeyLabel.TextSize = S(11)
KeyLabel.TextColor3 = C.gray
KeyLabel.TextXAlignment = Enum.TextXAlignment.Left
KeyLabel.ZIndex = 42
KeyLabel.Parent = ConfigInner

local KeyBtn = Instance.new("TextButton")
KeyBtn.Size = UDim2.new(1, -S(50), 0, S(24))
KeyBtn.Position = UDim2.new(0, S(48), 0, S(79))
KeyBtn.BackgroundColor3 = C.input
KeyBtn.BackgroundTransparency = 0.1
KeyBtn.BorderSizePixel = 0
KeyBtn.Text = Saved.key
KeyBtn.Font = Enum.Font.GothamBold
KeyBtn.TextSize = S(12)
KeyBtn.TextColor3 = C.white
KeyBtn.AutoButtonColor = false
KeyBtn.ZIndex = 42
KeyBtn.Parent = ConfigInner
corner(KeyBtn, 7)

local SizeLabel = Instance.new("TextLabel")
SizeLabel.Size = UDim2.new(0, S(46), 0, S(22))
SizeLabel.Position = UDim2.new(0, 0, 0, S(108))
SizeLabel.BackgroundTransparency = 1
SizeLabel.Text = "Tamaño"
SizeLabel.Font = Enum.Font.GothamBold
SizeLabel.TextSize = S(11)
SizeLabel.TextColor3 = C.gray
SizeLabel.TextXAlignment = Enum.TextXAlignment.Left
SizeLabel.ZIndex = 42
SizeLabel.Parent = ConfigInner

local SizeRow = Instance.new("Frame")
SizeRow.Size = UDim2.new(1, -S(50), 0, S(24))
SizeRow.Position = UDim2.new(0, S(48), 0, S(107))
SizeRow.BackgroundTransparency = 1
SizeRow.ZIndex = 42
SizeRow.Parent = ConfigInner

local SizeMinus = Instance.new("TextButton")
SizeMinus.Size = UDim2.new(0, S(28), 1, 0)
SizeMinus.BackgroundColor3 = C.darkGray
SizeMinus.BackgroundTransparency = 0.1
TamañoMinus.BorderSizePixel = 0
SizeMinus.Text = "−"
SizeMinus.Font = Enum.Font.GothamBlack
TamañoMinus.TextSize = S(16)
SizeMinus.TextColor3 = C.white
SizeMinus.AutoButtonColor = false
SizeMinus.ZIndex = 42
SizeMinus.Parent = SizeRow
corner(SizeMinus, 6)

local SizeValue = Instancia.new("Etiqueta de texto")
SizeValue.Size = UDim2.new(1, -S(60), 1, 0)
SizeValue.Position = UDim2.new(0, S(30), 0, 0)
SizeValue.BackgroundColor3 = C.input
SizeValue.BackgroundTransparency = 0.1
SizeValue.BorderSizePixel = 0
SizeValue.Text = string.format("%.0f%%", uiScale * 100)
SizeValue.Font = Enum.Font.GothamBold
SizeValue.TextSize = S(11)
SizeValue.TextColor3 = C.white
SizeValue.ZIndex = 42
SizeValue.Parent = SizeRow
corner(SizeValue, 6)

local SizePlus = Instancia.new("TextButton")
SizePlus.Size = UDim2.new(0, S(28), 1, 0)
SizePlus.Position = UDim2.new(1, -S(28), 0, 0)
SizePlus.BackgroundColor3 = C.darkGray
SizePlus.BackgroundTransparency = 0.1
SizePlus.BorderSizePixel = 0
SizePlus.Text = "+"
SizePlus.Font = Enum.Font.GothamBlack
SizePlus.TextSize = S(16)
SizePlus.TextColor3 = C.white
SizePlus.AutoButtonColor = false
SizePlus.ZIndex = 42
SizePlus.Parent = SizeRow
corner(SizePlus, 6)

-- ────────────────────────────────────────────
-- LÓGICA
-- ────────────────────────────────────────────
local bloqueado = falso
enlace de tecla local = Enum.KeyCode[Saved.key] o Enum.KeyCode.G
captura local = falso
dimensionamiento local = falso

función local persist()
	saveConfig({ power = Engine.power, delay = Engine.delay, key = keybind.Name, size = uiScale })
fin

función local applySize(newScale)
	Si se trata de un ajuste de tamaño, entonces regresar al final.
	objetivo local = math.clamp(newScale, 0.75, 1.5)
	Si math.abs(target - uiScale) < 0.01, entonces regresar.
	dimensionamiento = verdadero
	uiScale = target
	local newW, newH, newCH = S(BASE_W), S(BASE_H), S(BASE_CONFIG_H)
	local wasOpen = ConfigOpen
	local targetMainH = wasOpen y (newH + newCH) o newH
	tween(Main, { Size = UDim2.new(0, newW, 0, targetMainH) }, 0.32)
	tween(Shadow, { Size = UDim2.new(0, newW + 36, 0, targetMainH + 36) }, 0.32)
	W, H, CH = nuevoW, nuevoH, nuevoCH
	SizeValue.Text = string.format("%.0f%%", uiScale * 100)
	StartBtn.Size = UDim2.new(1, -S(18), 0, S(34))
	StartBtn.Position = UDim2.new(0, S(9), 0, S(46))
	StartBtn.TextSize = S(14)
	StartBtn.TextColor3 = C.black
	persist()
	tarea.retraso(0.35, función() dimensionamiento = falso fin)
fin

función local openConfig()
	ConfigOpen = true
	PlusBtn.Text = "−"
	CH = S(BASE_CONFIG_H)
	tween(Main, { Size = UDim2.new(0, W, 0, H + CH) }, 0.28)
	tween(Shadow, { Size = UDim2.new(0, W + 36, 0, H + CH + 36) }, 0.28)
	tween(ConfigPanel, { Size = UDim2.new(1, 0, 0, CH), Position = UDim2.new(0, 0, 1, -CH) }, 0.28)
fin

función local closeConfig()
	ConfigOpen = false
	PlusBtn.Text = "+"
	tween(ConfigPanel, { Tamaño = UDim2.new(1, 0, 0, 0), Posición = UDim2.new(0, 0, 1, 0) }, 0.24)
	tween(Main, { Size = UDim2.new(0, W, 0, H) }, 0.24)
	tween(Shadow, { Size = UDim2.new(0, W + 36, 0, H + 36) }, 0.24)
fin

PlusBtn.MouseButton1Click:Connect(function()
	Si ConfigOpen, entonces closeConfig(); de lo contrario, openConfig().
fin)

función local updateStartVisual()
	Si Engine.running entonces
		StartBtn.Text = "STOP"
		StartBtn.BackgroundColor3 = C.red
	else
		StartBtn.Text = "INICIO"
		StartBtn.BackgroundColor3 = C.accent
	fin
	StartBtn.TextColor3 = C.black
	StartBtn.Visible = true
	StartBtn.ZIndex = 30
fin

StartBtn.MouseButton1Click:Connect(function()
	Si Engine.running, entonces Engine.stop(); de lo contrario, Engine.start().
	updateStartVisual()
fin)

KeyBtn.MouseButton1Click:Connect(function()
	capturando = verdadero
	KeyBtn.Text = "..."
fin)

LockBtn.MouseButton1Click:Connect(function()
	bloqueado = no bloqueado
	LockBtn.Text = bloqueado y "Bloquear" o "Desbloquear"
fin)

UserInputService.InputBegan:Connect(function(input, gpe)
	Si se captura entonces
		Si input.KeyCode ~= Enum.KeyCode.Unknown y input.KeyCode ~= Enum.KeyCode.Escape entonces
			keybind = input.KeyCode
		fin
		capturando = falso
		KeyBtn.Text = keybind.Name
		persist()
		regresar
	fin
	si gpe entonces regresar fin
	Si input.KeyCode == keybind entonces
		Si Engine.running, entonces Engine.stop(); de lo contrario, Engine.start().
		updateStartVisual()
	fin
fin)

arrastre local, dragStart, startPos
Header.InputBegan:Connect(function(input)
	Si está bloqueado, entonces regresa al final.
	Si input.UserInputType == Enum.UserInputType.MouseButton1 o input.UserInputType == Enum.UserInputType.Touch entonces
		arrastrando = verdadero
		dragStart = input.Position
		startPos = Main.Position
		input.Changed:Connect(function()
			Si input.UserInputState == Enum.UserInputState.End entonces dragging = false fin
		fin)
	fin
fin)

UserInputService.InputChanged:Connect(function(input)
	si se está arrastrando y no está bloqueado y (input.UserInputType == Enum.UserInputType.MouseMovement o input.UserInputType == Enum.UserInputType.Touch) entonces
		delta local = input.Position - dragStart
		newPos local = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		Main.Position = newPos
		Sombra.Posición = UDim2.new(newPos.X.Escala, newPos.X.Desplazamiento - 18, newPos.Y.Escala, newPos.Y.Desplazamiento - 18)
	fin
fin)

task.spawn(function()
	mientras ScreenGui.Parent haga
		updateStartVisual()
		task.wait(0.12)
	fin
fin)

updateStartVisual()
tryResolveAsync()