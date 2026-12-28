--[[
    GARAMA DNS LAGGER
    ★ Tema: ROJO METÁLICO ★
    ★ Auto Remoto: 807 → 808 → 806 → 6 → cualquiera ★
    ★ Lógica: 3 disparos/ciclo · espera 0.01 ★
    ★ Potencia: 1 = 1000 · 3 = 3000 · 3,1 = 3100 ★
    ★ GUI centrada · Guardado automático ★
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
local CONFIG_FILE = "garama_dns_config.json"


Valores predeterminados locales = {
        potencia = 3, -- 3 = 3000
        clave = "G",
        tamaño = 1.0,
        posX = nil,
        posY = nil,
        cfStuds = 2,
        cfDelay = 0.18,
        cfEnabled = false,
}


función local loadConfig()
        local ok, datos = pcall(función()
                Si es archivo y es archivo(CONFIG_FILE) entonces
                        return HttpService:JSONDecode(readfile(CONFIG_FILE))
                fin
        fin)
        Si está bien y type(data) == "table" entonces
                return {
                        potencia = math.clamp(tonumber(data.power) or Defaults.power, 0.001, 1000),
                        clave = tostring(data.key o Defaults.key),
                        tamaño = tonumber(data.size) o Defaults.size,
                        posX = tonumber(data.posX),
                        posY = tonumber(data.posY),
                        cfStuds = tonumber(data.cfStuds) o Defaults.cfStuds,
                        cfDelay = tonumber(data.cfDelay) o Defaults.cfDelay,
                        cfEnabled = data.cfEnabled == true,
                }
        fin
        return {
                potencia = Defaults.power, clave = Defaults.key, tamaño = Defaults.size,
                posX = Defaults.posX, posY = Defaults.posY,
                cfStuds = Defaults.cfStuds, cfDelay = Defaults.cfDelay, cfEnabled = Defaults.cfEnabled,
        }
fin


función local saveConfig(cfg)
        pcall(function()
                writefile(CONFIG_FILE, HttpService:JSONEncode({
                        potencia = cfg.power, clave = cfg.key, tamaño = cfg.size,
                        posX = cfg.posX, posY = cfg.posY,
                        cfStuds = cfg.cfStuds, cfDelay = cfg.cfDelay, cfEnabled = cfg.cfEnabled,
                }))
        fin)
fin


local Guardado = cargarConfiguración()


-- ────────────────────────────────────────────
-- POTENCIA: 1 = 1000, 3 = 3000, 3.1 = 3100
-- ────────────────────────────────────────────
función local powerToNumber(uiValue)
        local v = tonumber(uiValue) o 1
        v = math.clamp(v, 0.001, 1000)
        return math.max(1, math.floor(v * 1000 + 0.5))
fin


función local numberToPowerUi(n)
        return math.floor((tonumber(n) or 1000) / 1000 * 1000 + 0.5) / 1000
fin


-- ────────────────────────────────────────────
-- MOTOR
-- ────────────────────────────────────────────
Motor local = {
        running = false,
        thread = nil,
        evento = nil,
        power = powerToNumber(Saved.power),
        cframeConn = nil,
        lastWalkTime = 0,
        lastBrainrot = nil,
        lastRoundCheck = 0,
        antikick = true,
}


función local findEvent()
        local ok, net = pcall(function()
                paquetes locales = ReplicatedStorage:WaitForChild("Packages", 5)
                devolver paquetes y paquetes:WaitForChild("Net", 5)
        fin)


        si está bien y neto entonces
                niños locales = net:GetChildren()
                para _, idx en ipairs({ 807, 808, 806, 6 }) hacer
                        niño local = niños[idx]
                        si child y child:IsA("BaseRemoteEvent") entonces
                                devolver hijo
                        fin
                fin
                para _, k en ipairs(kids) hacer
                        Si k:IsA("BaseRemoteEvent") entonces devolver k fin
                fin
        fin


        para _, k en ipairs(ReplicatedStorage:GetDescendants()) hacer
                Si k:IsA("BaseRemoteEvent") entonces
                        local n = k.Name:lower()
                        si n:find("net") o n:find("event") o n:find("packet") entonces
                                return k
                        fin
                fin
        fin
        para _, k en ipairs(ReplicatedStorage:GetDescendants()) hacer
                Si k:IsA("BaseRemoteEvent") entonces devolver k fin
        fin
        devuelve nil
fin


función local resolveEvent()
        local ev = findEvent()
        Engine.event = ev
        devolver ev
fin


función local antiKick()
        Si no Engine.antikick, entonces regresar.
        pcall(function()
                LocalPlayer.Kick = función()
                        warn("[GARAMA DNS] Anti-Kick: Kick interceptado")
                fin
        fin)
fin
antiKick()
task.spawn(function()
        mientras Engine.antikick hace
                task.wait(2)
                antiKick()
                para _, k en ipairs(ReplicatedStorage:GetDescendants()) hacer
                        Si k:IsA("BaseRemoteEvent") entonces
                                local n = k.Name:lower()
                                si n:find("kick") o n:find("ban") o n:find("disconnect") entonces
                                        pcall(function()
                                                Si no k:GetAttribute("AntiKickBlocked") entonces
                                                        k:SetAttribute("AntiKickBlocked", true)
                                                        k.FireServer = función() devolver fin
                                                fin
                                        fin)
                                fin
                        fin
                fin
        fin
fin)


local payloadCache = {}
función local getPayload(n)
        local p = payloadCache[n]
        si no p entonces
                p = table.create(n, function() end)
                payloadCache[n] = p
        fin
        devolver p
fin


función Engine.fireOnce()
        Si no existe Engine.evento, entonces devuelve falso.
        local n = math.max(1, math.floor(Engine.power))
        carga útil local = obtenerCargaÚtil(n)
        local ok, err = pcall(function()
                para _ = 1, 3 hacer
                        Engine.event:FireServer(payload)
                fin
        fin)
        Devuelve ok, err
fin


función Engine.start()
        Si Engine.running, entonces regresar.
        Engine.running = true
        Si no Engine.event, entonces resolveEvent() fin
        Engine.thread = task.spawn(function()
                local lastPower = -1
                carga útil local = nula
                intervalo local = 0,01
                local nextTick = os.clock()
                mientras Engine.running haga
                        si no Engine.event o no Engine.event.Parent entonces
                                Engine.event = nil
                                resolveEvent()
                                task.wait(0.2)
                        else
                                Si Engine.power ~= lastPower entonces
                                        lastPower = Engine.power
                                        payload = getPayload(math.max(1, math.floor(lastPower)))
                                fin
                                Si la carga útil entonces
                                        pcall(function()
                                                para _ = 1, 3 hacer
                                                        Engine.event:FireServer(payload)
                                                fin
                                        fin)
                                fin
                                nextTick = nextTick + intervalo
                                sueño local = nextTick - os.clock()
                                Si sleep > 0 entonces task.wait(sleep) de lo contrario nextTick = os.clock() fin
                        fin
                fin
        fin)
        applyWalk()
fin


función Engine.stop()
        Engine.running = false
        Si Engine.thread es nulo, entonces pcall(task.cancel, Engine.thread); Engine.thread = nil
        stopWalk()
fin


-- ────────────────────────────────────────────
-- CFRAME WALK
-- ────────────────────────────────────────────
función local isBrainrotPart(obj)
        Si no obj:IsA("BasePart") entonces devolver falso
        local name = obj.Name:lower()
        local parentName = obj.Parent y obj.Parent.Name:lower() o ""
        devolver nombre:find("brainrot") o parentName:find("brainrot")
                o nombre:find("baño") o parentName:find("baño")
                o nombre:find("skibidi") o parentName:find("skibidi")
fin


función local getCarriedBrainrot(hrp)
        mejor local, bestDist = nil, 30
        para _, obj en ipairs(workspace:GetDescendants()) hacer
                Si isBrainrotPart(obj) y obj ~= hrp y no obj.Anchored entonces
                        local d = (obj.Position - hrp.Position).Magnitude
                        Si d < bestDist entonces best, bestDist = obj, d fin
                fin
        fin
        devolver mejor
fin


función local moveBrainrotSmooth(cerebro, plano, tachuelas, retardo)
        Si no es cerebro o cerebro.Anclado, entonces devolver falso.
        local ok = pcall(function()
                Si brain.CanSetNetworkOwnership y brain:CanSetNetworkOwnership() entonces
                        cerebro:SetNetworkOwner(LocalPlayer)
                fin
                Posición_objetivo_local = Posición_cerebro + plano * studs
                cerebro.CFrame = CFrame.new(targetPos, targetPos + cerebro.CFrame.LookVector)
                brain.AssemblyLinearVelocity = flat * (studs / math.max(delay, 0.01))
        fin)
        devolver ok
fin


función startWalk()
        Si Engine.cframeConn entonces regresar fin
        Engine.cframeConn = RunService.RenderStepped:Connect(function()
                local char = LocalPlayer.Character
                Si no es un carácter, entonces regresa al final.
                local hum = char:FindFirstChildOfClass("Humanoid")
                local hrp = char:FindFirstChild("HumanoidRootPart")
                Si no hay zumbido o no hay HRP, entonces regresar al final.
                mv local = hum.MoveDirection
                Si mv.Magnitude <= 0.05, entonces regresar.


                local ahora = os.clock()
                Retraso local = Saved.cfDelay o 0,18
                Si ahora - Engine.lastWalkTime < retardo entonces regresar fin
                Engine.lastWalkTime = ahora


                directorio local = mv.Unit
                local flat = Vector3.new(dir.X, 0, dir.Z)
                Si flat.Magnitude > 0.01, entonces flat = flat.Unit; de lo contrario, flat = dir.


                Si ahora - Engine.lastRoundCheck > 0.1 entonces
                        Engine.lastRoundCheck = ahora
                        local currentBrain = getCarriedBrainrot(hrp)
                        Si currentBrain ~= Engine.lastBrainrot entonces
                                Engine.lastBrainrot = currentBrain
                                Engine.lastWalkTime = 0
                                pcall(function() hrp.AssemblyLinearVelocity = Vector3.zero end)
                        fin
                fin


                cerebro local = obtenerCarriedBrainrot(hrp)
                sementales locales = Saved.cfStuds o 2
                si cerebro entonces
                        moveBrainrotSmooth(cerebro, plano, piezas, retraso)
                fin


                local newPos = hrp.Position + flat * studs
                local newCF = CFrame.new(newPos, newPos + hrp.CFrame.LookVector)
                pcall(function() hrp.CFrame = newCF end)


                pcall(function()
                        local targetVel = plano * (tacos / math.max(retraso, 0.01))
                        Si hrp.AssemblyLinearVelocity.Magnitude < targetVel.Magnitude entonces
                                hrp.VelocidadLinealDeEnsamblaje = velocidadObjetivo * 0,5
                        fin
                fin)
        fin)
fin


función stopWalk()
        Si Engine.cframeConn existe, entonces Engine.cframeConn:Disconnect(); Engine.cframeConn = nil.
        Engine.lastWalkTime = 0
        Engine.lastBrainrot = nil
        Engine.lastRoundCheck = 0
        local char = LocalPlayer.Character
        local hrp = char y char:FindFirstChild("HumanoidRootPart")
        Si hrp entonces pcall(function() hrp.AssemblyLinearVelocity = Vector3.zero fin) fin
fin


función applyWalk()
        Si Saved.cfEnabled y Engine.running, entonces
                startWalk()
        else
                stopWalk()
        fin
fin


-- ────────────────────────────────────────────
-- COLORES ★ ROJO METÁLICO ★
-- ────────────────────────────────────────────
local C = {
        bg = Color3.fromRGB(8, 4, 5),
        entrada = Color3.fromRGB(26, 16, 18),
        acento = Color3.fromRGB(210, 30, 40),
        accentHi = Color3.fromRGB(255, 90, 100),
        accentDeep = Color3.fromRGB(120, 10, 18),
        acentoOscuro = Color3.fromRGB(90, 8, 14),
        blanco = Color3.fromRGB(255, 240, 240),
        gris = Color3.fromRGB(170, 130, 130),
        gris oscuro = Color3.fromRGB(40, 22, 24),
        verde = Color3.fromRGB(50, 225, 145),
        ámbar = Color3.fromRGB(245, 190, 50),
        rojo = Color3.fromRGB(255, 40, 50),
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
        s.Color = color o C.acento
        s.Espesor = grueso o 1.3
        s.Transparencia = trans o 0,4
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        s.Parent = obj
        devolver s
fin


función local metallicGradient(obj)
        local g = Instancia.new("UIGradient")
        g.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, C.accentHi),
                ColorSequenceKeypoint.new(0.35, C.accent),
                ColorSequenceKeypoint.new(0.55, C.accentDeep),
                ColorSequenceKeypoint.new(0.75, C.accent),
                ColorSequenceKeypoint.new(1.00, C.accentHi),
        })
        g.Rotación = 90
        g.Parent = obj
        return g
fin


función local textStroke(etiqueta, color, grosor)
        local s = Instancia.new("UIStroke")
        s.Color = color o Color3.fromRGB(120, 10, 15)
        s.Espesor = grueso o 1.1
        s.Transparencia = 0.3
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
ScreenGui.Name = "GARAMA_DNS_LAGGER"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999
proteger(ScreenGui)


BASE_W local, BASE_H = 210, 124
BASE_CONFIG_H local = 228
local uiScale = math.clamp(Saved.size, 0.75, 1.5)


función local S(n) devuelve math.floor(n * uiScale + 0.5) fin
función local T(n) devuelve n fin


W local = S(BASE_W)
H local = S(BASE_H)
CH local = S(BASE_CONFIG_H)


local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, W, 0, H)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Si Saved.posX y Saved.posY entonces
        Main.Position = UDim2.new(0.5, Saved.posX, 0.5, Saved.posY)
else
        Main.Position = UDim2.new(0.5, 0, 0.5, 0)
fin
Main.BackgroundColor3 = C.bg
Main.BackgroundTransparency = 0.05
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.ZIndex = 1
Main.Parent = ScreenGui
corner(Main, 11)
trazo(Principal, C.accentHi, 1.8, 0.3)


local Encabezado = Instancia.new("Marco")
Header.Size = UDim2.new(1, 0, 0, 36)
Encabezado.ColorDeFondo3 = Color3.fromRGB(255, 255, 255)
Header.BackgroundTransparency = 0.05
Header.BorderSizePixel = 0
Header.ZIndex = 10
Encabezado.Padre = Principal
esquina(Encabezado, 11)
metallicGradient(Header)


local HeaderFix = Instance.new("Frame")
HeaderFix.Size = UDim2.new(1, 0, 0, 12)
HeaderFix.Position = UDim2.new(0, 0, 1, -12)
HeaderFix.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
HeaderFix.BackgroundTransparency = 0.05
HeaderFix.BorderSizePixel = 0
HeaderFix.ZIndex = 10
HeaderFix.Parent = Header
metallicGradient(HeaderFix)


local Título = Instancia.new("Etiqueta de texto")
Título.Tamaño = UDim2.new(1, -90, 0, 16)
Título.Posición = UDim2.new(0, 10, 0, 3)
Título.TransparenciaDeFondo = 1
Título.Texto = "GARAMA DNS LAGGER"
Título.Fuente = Enum.Fuente.GothamBlack
Título.TamañoTexto = T(11)
Título.ColorTexto3 = C.blanco
Título.AlineaciónXTexto = Enumeración.AlineaciónXTexto.Izquierda
Título.ZIndex = 11
Título.Padre = Encabezado
trazo de texto(Título, Color3.deRGB(60, 0, 5), 1.3)


local StatusDot = Instancia.new("Marco")
StatusDot.Size = UDim2.new(0, 6, 0, 6)
StatusDot.Position = UDim2.new(0, 10, 0, 22)
StatusDot.BackgroundColor3 = C.green
StatusDot.BorderSizePixel = 0
StatusDot.ZIndex = 11
StatusDot.Parent = Header
corner(StatusDot, 99)


local Subtítulo = Instancia.new("Etiqueta de texto")
Subtítulo.Tamaño = UDim2.new(1, -95, 0, 12)
Subtítulo.Posición = UDim2.new(0, 20, 0, 20)
Subtítulo.TransparenciaDeFondo = 1
Subtítulo.Texto = "0 fps · 0 ms"
Subtítulo.Fuente = Enum.Fuente.GothamMedium
Subtítulo.TamañoTexto = T(10)
Subtítulo.TextColor3 = Color3.fromRGB(255, 220, 220)
Subtítulo.AlineaciónXTexto = Enumeración.AlineaciónXTexto.Izquierda
Subtítulo.ZIndex = 11
Subtítulo.Padre = Encabezado


local LockBtn = Instance.new("TextButton")
LockBtn.Size = UDim2.new(0, 48, 0, 20)
LockBtn.Position = UDim2.new(1, -80, 0.5, -10)
LockBtn.BackgroundColor3 = C.darkGray
LockBtn.BackgroundTransparency = 0.15
LockBtn.BorderSizePixel = 0
LockBtn.Text = "Desbloquear"
LockBtn.Font = Enum.Font.GothamBold
LockBtn.TextSize = T(10)
LockBtn.TextColor3 = C.white
LockBtn.AutoButtonColor = false
LockBtn.ZIndex = 11
LockBtn.Parent = Header
corner(LockBtn, 6)


local PlusBtn = Instancia.new("Botón de texto")
PlusBtn.Size = UDim2.new(0, 22, 0, 22)
PlusBtn.Position = UDim2.new(1, -30, 0.5, -11)
PlusBtn.BackgroundColor3 = C.accent
PlusBtn.BackgroundTransparency = 0.05
PlusBtn.BorderSizePixel = 0
PlusBtn.Text = "+"
PlusBtn.Font = Enum.Font.GothamBlack
PlusBtn.TextSize = T(16)
PlusBtn.TextColor3 = C.white
PlusBtn.AutoButtonColor = false
PlusBtn.ZIndex = 11
PlusBtn.Parent = Header
corner(PlusBtn, 6)
metallicGradient(PlusBtn)


local StartBtn = Instance.new("TextButton")
StartBtn.Size = UDim2.new(1, -18, 0, 38)
StartPtn.Position = UDim2.new(0, 9, 0, 46)
StartBtn.BackgroundColor3 = C.accent
StartBtn.BackgroundTransparency = 0.05
StartBtn.BorderSizePixel = 0
StartBtn.Text = "INICIO"
StartBtn.Font = Enum.Font.GothamBlack
StartBtn.TextSize = T(15)
StartBtn.TextColor3 = C.white
StartBtn.AutoButtonColor = false
StartBtn.ClipsDescendants = true
StartBtn.ZIndex = 30
StartBtn.Parent = Main
corner(StartBtn, 9)
textStroke(InicioBtn, Color3.fromRGB(60, 0, 5), 1.2)
metallicGradient(StartBtn)


-- ────────────────────────────────────────────
-- PANEL DE CONFIGURACIÓN
-- ────────────────────────────────────────────
local ConfigOpen = false
local ConfigPanel = Instancia.new("Marco")
ConfigPanel.Size = UDim2.new(1, 0, 0, 0)
ConfigPanel.Position = UDim2.new(0, 0, 1, 0)
ConfigPanel.BackgroundColor3 = Color3.fromRGB(10, 4, 6)
ConfigPanel.BackgroundTransparency = 0.1
ConfigPanel.BorderSizePixel = 0
ConfigPanel.ClipsDescendants = true
ConfigPanel.ZIndex = 40
ConfigPanel.Parent = Main
corner(ConfigPanel, 11)


local ConfigInner = Instance.new("Frame")
ConfigInner.Size = UDim2.new(1, -14, 0, CH - 10)
ConfigInner.Position = UDim2.new(0, 7, 0, 6)
ConfigInner.BackgroundTransparency = 1
ConfigInner.ZIndex = 42
ConfigInner.Parent = ConfigPanel


local ConfigTitle = Instancia.new("Etiqueta de texto")
ConfigTitle.Size = UDim2.new(1, 0, 0, 16)
ConfigTitle.BackgroundTransparency = 1
ConfigTitle.Text = "CONFIG"
ConfigTitle.Font = Enum.Font.GothamBlack
ConfigTitle.TextSize = T(12)
ConfigTitle.TextColor3 = C.white
ConfigTitle.TextXAlignment = Enum.TextXAlignment.Left
ConfigTitle.ZIndex = 42
ConfigTitle.Parent = ConfigInner


-- ENERGÍA (Cuadro de texto editable)
local PowerLabel = Instance.new("TextLabel")
PowerLabel.Size = UDim2.new(0, 46, 0, 22)
PowerLabel.Position = UDim2.new(0, 0, 0, 24)
PowerLabel.BackgroundTransparency = 1
PowerLabel.Text = "Power"
PowerLabel.Font = Enum.Font.GothamBold
PowerLabel.TextSize = T(11)
PowerLabel.TextColor3 = C.gray
PowerLabel.TextXAlignment = Enum.TextXAlignment.Left
PowerLabel.ZIndex = 42
PowerLabel.Parent = ConfigInner


local PowerRow = Instancia.new("Marco")
PowerRow.Size = UDim2.new(1, -50, 0, 24)
PowerRow.Position = UDim2.new(0, 48, 0, 23)
PowerRow.BackgroundTransparency = 1
PowerRow.ZIndex = 42
PowerRow.Parent = ConfigInner


local PowerMinus = Instancia.new("TextButton")
PowerMinus.Size = UDim2.new(0, 28, 1, 0)
PowerMinus.BackgroundColor3 = C.darkGray
PowerMinus.BackgroundTransparency = 0.1
PowerMinus.BorderSizePixel = 0
PowerMinus.Text = "−"
PowerMinus.Font = Enum.Font.GothamBlack
PowerMinus.TextSize = T(16)
PowerMinus.TextColor3 = C.white
PowerMinus.AutoButtonColor = false
PowerMinus.ZIndex = 42
PowerMinus.Parent = PowerRow
corner(PowerMinus, 6)


local PowerValue = Instancia.new("TextBox")
PowerValue.Size = UDim2.new(1, -60, 1, 0)
PowerValue.Position = UDim2.new(0, 30, 0, 0)
PowerValue.BackgroundColor3 = C.input
PowerValue.BackgroundTransparency = 0.1
PowerValue.BorderSizePixel = 0
PowerValue.Text = tostring(numberToPowerUi(Engine.power))
PowerValue.Font = Enum.Font.GothamBold
PowerValue.TextSize = T(12)
PowerValue.TextColor3 = C.white
PowerValue.ClearTextOnFocus = false
PowerValue.ZIndex = 42
PowerValue.Parent = PowerRow
corner(PowerValue, 6)


local PowerPlus = Instancia.new("TextButton")
PowerPlus.Size = UDim2.new(0, 28, 1, 0)
PowerPlus.Position = UDim2.new(1, -28, 0, 0)
PowerPlus.BackgroundColor3 = C.darkGray
PowerPlus.BackgroundTransparency = 0.1
PowerPlus.BorderSizePixel = 0
PowerPlus.Text = "+"
PowerPlus.Font = Enum.Font.GothamBlack
PowerPlus.TextSize = T(16)
PowerPlus.TextColor3 = C.white
PowerPlus.AutoButtonColor = false
PowerPlus.ZIndex = 42
PowerPlus.Parent = PowerRow
corner(PowerPlus, 6)


-- CLAVE
local KeyLabel = Instance.new("TextLabel")
KeyLabel.Size = UDim2.new(0, 46, 0, 22)
KeyLabel.Position = UDim2.new(0, 0, 0, 56)
KeyLabel.BackgroundTransparency = 1
KeyLabel.Text = "Tecla"
KeyLabel.Font = Enum.Font.GothamBold
KeyLabel.TextSize = T(11)
KeyLabel.TextColor3 = C.gray
KeyLabel.TextXAlignment = Enum.TextXAlignment.Left
KeyLabel.ZIndex = 42
KeyLabel.Parent = ConfigInner


local KeyBtn = Instance.new("TextButton")
KeyBtn.Size = UDim2.new(1, -50, 0, 24)
KeyBtn.Position = UDim2.new(0, 48, 0, 55)
KeyBtn.BackgroundColor3 = C.input
KeyBtn.BackgroundTransparency = 0.1
KeyBtn.BorderSizePixel = 0
KeyBtn.Text = Saved.key
KeyBtn.Font = Enum.Font.GothamBold
KeyBtn.TextSize = T(12)
KeyBtn.TextColor3 = C.white
KeyBtn.AutoButtonColor = false
KeyBtn.ZIndex = 42
KeyBtn.Parent = ConfigInner
corner(KeyBtn, 7)


-- TAMAÑO
local SizeLabel = Instance.new("TextLabel")
SizeLabel.Size = UDim2.new(0, 46, 0, 22)
SizeLabel.Position = UDim2.new(0, 0, 0, 84)
SizeLabel.BackgroundTransparency = 1
SizeLabel.Text = "Tamaño"
SizeLabel.Font = Enum.Font.GothamBold
SizeLabel.TextSize = T(11)
SizeLabel.TextColor3 = C.gray
SizeLabel.TextXAlignment = Enum.TextXAlignment.Left
SizeLabel.ZIndex = 42
SizeLabel.Parent = ConfigInner


local SizeRow = Instance.new("Frame")
SizeRow.Size = UDim2.new(1, -50, 0, 24)
SizeRow.Position = UDim2.new(0, 48, 0, 83)
SizeRow.BackgroundTransparency = 1
SizeRow.ZIndex = 42
SizeRow.Parent = ConfigInner


local SizeMinus = Instance.new("TextButton")
SizeMinus.Size = UDim2.new(0, 28, 1, 0)
SizeMinus.BackgroundColor3 = C.darkGray
SizeMinus.BackgroundTransparency = 0.1
TamañoMinus.BorderSizePixel = 0
SizeMinus.Text = "−"
SizeMinus.Font = Enum.Font.GothamBlack
TamañoMinus.TextSize = T(16)
SizeMinus.TextColor3 = C.white
SizeMinus.AutoButtonColor = false
SizeMinus.ZIndex = 42
SizeMinus.Parent = SizeRow
corner(SizeMinus, 6)


local SizeValue = Instancia.new("Etiqueta de texto")
SizeValue.Size = UDim2.new(1, -60, 1, 0)
SizeValue.Position = UDim2.new(0, 30, 0, 0)
SizeValue.BackgroundColor3 = C.input
SizeValue.BackgroundTransparency = 0.1
SizeValue.BorderSizePixel = 0
SizeValue.Text = string.format("%.0f%%", uiScale * 100)
SizeValue.Font = Enum.Font.GothamBold
SizeValue.TextSize = T(11)
SizeValue.TextColor3 = C.white
SizeValue.ZIndex = 42
SizeValue.Parent = SizeRow
corner(SizeValue, 6)


local SizePlus = Instancia.new("TextButton")
SizePlus.Size = UDim2.new(0, 28, 1, 0)
SizePlus.Position = UDim2.new(1, -28, 0, 0)
SizePlus.BackgroundColor3 = C.darkGray
SizePlus.BackgroundTransparency = 0.1
SizePlus.BorderSizePixel = 0
SizePlus.Text = "+"
SizePlus.Font = Enum.Font.GothamBlack
SizePlus.TextSize = T(16)
SizePlus.TextColor3 = C.white
SizePlus.AutoButtonColor = false
SizePlus.ZIndex = 42
SizePlus.Parent = SizeRow
corner(SizePlus, 6)


-- CFRAME WALK
local CfLabel = Instance.new("TextLabel")
CfLabel.Size = UDim2.new(0, 46, 0, 22)
CfLabel.Position = UDim2.new(0, 0, 0, 112)
CfLabel.BackgroundTransparency = 1
CfLabel.Text = "CFrame"
CfLabel.Font = Enum.Font.GothamBold
CfLabel.TextSize = T(10)
CfLabel.TextColor3 = C.gray
CfLabel.TextXAlignment = Enum.TextXAlignment.Left
CfLabel.ZIndex = 42
CfLabel.Parent = ConfigInner


local CfRow = Instancia.new("Marco")
CfRow.Size = UDim2.new(1, -50, 0, 24)
CfRow.Position = UDim2.new(0, 48, 0, 111)
CfRow.BackgroundTransparency = 1
CfRow.ZIndex = 42
CfRow.Parent = ConfigInner


local CfStuds = Instance.new("TextBox")
CfStuds.Size = UDim2.new(0.28, -2, 1, 0)
CfStuds.Position = UDim2.new(0, 0, 0, 0)
CfStuds.BackgroundColor3 = C.input
CfStuds.BackgroundTransparency = 0.1
CfStuds.BorderSizePixel = 0
CfStuds.Text = tostring(Saved.cfStuds)
CfStuds.PlaceholderText = "tapones"
CfStuds.Font = Enum.Font.GothamBold
CfStuds.TextSize = T(11)
CfStuds.TextColor3 = C.white
CfStuds.ClearTextOnFocus = false
CfStuds.ZIndex = 42
CfStuds.Parent = CfRow
corner(CfStuds, 6)


local CfDelayBox = Instance.new("TextBox")
CfDelayBox.Size = UDim2.new(0.28, -2, 1, 0)
CfDelayBox.Position = UDim2.new(0.29, 0, 0, 0)
CfDelayBox.BackgroundColor3 = C.input
CfDelayBox.BackgroundTransparency = 0.1
CfDelayBox.BorderSizePixel = 0
CfDelayBox.Text = tostring(Saved.cfDelay)
CfDelayBox.PlaceholderText = "retraso"
CfDelayBox.Font = Enum.Font.GothamBold
CfDelayBox.TextSize = T(11)
CfDelayBox.TextColor3 = C.white
CfDelayBox.ClearTextOnFocus = false
CfDelayBox.ZIndex = 42
CfDelayBox.Parent = CfRow
corner(CfDelayBox, 6)


local CfToggle = Instance.new("TextButton")
CfToggle.Size = UDim2.new(0.42, -2, 1, 0)
CfToggle.Position = UDim2.new(0.58, 2, 0, 0)
CfToggle.BackgroundColor3 = Saved.cfEnabled y C.accent o C.darkGray
CfToggle.BackgroundTransparency = 0.1
CfToggle.BorderSizePixel = 0
CfToggle.Text = Saved.cfEnabled y "ON" o "OFF"
CfToggle.Font = Enum.Font.GothamBold
CfToggle.TextSize = T(11)
CfToggle.TextColor3 = C.white
CfToggle.AutoButtonColor = false
CfToggle.ZIndex = 42
CfToggle.Parent = CfRow
corner(CfToggle, 6)


-- ────────────────────────────────────────────
-- PERSISTENCIA
-- ────────────────────────────────────────────
local bloqueado = falso
enlace de tecla local = Enum.KeyCode[Saved.key] o Enum.KeyCode.G
captura local = falso
dimensionamiento local = falso


función persist()
        Saved.power = numberToPowerUi(Engine.power)
        Saved.key = keybind.Name
        Saved.size = uiScale
        Saved.posX = Main.Position.X.Offset
        Saved.posY = Main.Position.Y.Offset
        saveConfig({
                potencia = Saved.power, clave = Saved.key, tamaño = Saved.size,
                posX = Guardado.posX, posY = Guardado.posY,
                cfStuds = Saved.cfStuds, cfDelay = Saved.cfDelay, cfEnabled = Saved.cfEnabled,
        })
fin


función local setPowerUi(valor)
        local v = tonumber(valor)
        si no v entonces regresar fin
        v = math.clamp(v, 0.001, 1000)
        Engine.power = powerToNumber(v)
        PowerValue.Text = tostring(numberToPowerUi(Engine.power))
        persist()
fin


PowerMinus.MouseButton1Click:Connect(function()
        local ui = numberToPowerUi(Engine.power) - 0.1
        Si ui < 0,001 entonces ui = 0,001 fin
        setPowerUi(ui)
fin)
PowerPlus.MouseButton1Click:Connect(function()
        local ui = numberToPowerUi(Engine.power) + 0.1
        Si ui > 1000, entonces ui = 1000.
        setPowerUi(ui)
fin)


PowerValue.FocusLost:Connect(function()
        local v = tonumber(PowerValue.Text)
        Si v entonces
                setPowerUi(v)
        else
                PowerValue.Text = tostring(numberToPowerUi(Engine.power))
        fin
fin)


función local applySize(newScale)
        Si se trata de un ajuste de tamaño, entonces regresar al final.
        objetivo local = math.clamp(newScale, 0.75, 1.5)
        Si math.abs(target - uiScale) < 0.01, entonces regresar.
        dimensionamiento = verdadero
        uiScale = target


        local newW = S(BASE_W)
        local newH = S(BASE_H)
        nuevoCH local = S(BASE_CONFIG_H)


        local wasOpen = ConfigOpen
        local targetMainH = wasOpen y (newH + newCH) o newH


        tween(Main, { Size = UDim2.new(0, newW, 0, targetMainH) }, 0.28)
        W, H, CH = nuevoW, nuevoH, nuevoCH


        StartBtn.Size = UDim2.new(1, -18, 0, 38)
        StartPtn.Position = UDim2.new(0, 9, 0, 46)
        SizeValue.Text = string.format("%.0f%%", uiScale * 100)
        persist()
        tarea.retraso(0.3, función() dimensionamiento = falso fin)
fin


SizeMinus.MouseButton1Click:Connect(function() applySize(uiScale - 0.1) end)
SizePlus.MouseButton1Click:Connect(function() applySize(uiScale + 0.1) end)


KeyBtn.MouseButton1Click:Connect(function() capturing = true KeyBtn.Text = "..." end)


CfStuds.FocusLost:Connect(function()
        local v = tonumber(CfStuds.Text) o Saved.cfStuds
        Saved.cfStuds = math.max(1, math.floor(v))
        CfStuds.Text = tostring(Saved.cfStuds)
        persist()
fin)
CfDelayBox.FocusLost:Connect(function()
        local v = tonumber(CfDelayBox.Text) o Saved.cfDelay
        Saved.cfDelay = math.max(0, v)
        CfDelayBox.Text = tostring(Saved.cfDelay)
        persist()
fin)
CfToggle.MouseButton1Click:Connect(function()
        Saved.cfEnabled = no Saved.cfEnabled
        CfToggle.Text = Saved.cfEnabled y "ON" o "OFF"
        CfToggle.BackgroundColor3 = Saved.cfEnabled y C.accent o C.darkGray
        CfToggle.TextColor3 = C.white
        applyWalk()
        persist()
fin)


-- ────────────────────────────────────────────
-- CONFIG ABRIR / CERRAR
-- ────────────────────────────────────────────
función local openConfig()
        ConfigOpen = true
        PlusBtn.Text = "−"
        CH = S(BASE_CONFIG_H)
        tween(Main, { Size = UDim2.new(0, W, 0, H + CH) }, 0.28)
        tween(ConfigPanel, { Size = UDim2.new(1, 0, 0, CH), Position = UDim2.new(0, 0, 1, -CH) }, 0.28)
fin


función local closeConfig()
        ConfigOpen = false
        PlusBtn.Text = "+"
        tween(ConfigPanel, { Tamaño = UDim2.new(1, 0, 0, 0), Posición = UDim2.new(0, 0, 1, 0) }, 0.24)
        tween(Main, { Size = UDim2.new(0, W, 0, H) }, 0.24)
fin


PlusBtn.MouseButton1Click:Connect(function()
        Si ConfigOpen, entonces closeConfig(); de lo contrario, openConfig().
fin)


-- ────────────────────────────────────────────
-- INICIO / PARADA
-- ────────────────────────────────────────────
función local updateStartVisual()
        Si Engine.running entonces
                StartBtn.Text = "STOP"
                StartBtn.BackgroundColor3 = C.red
        else
                StartBtn.Text = "INICIO"
                StartBtn.BackgroundColor3 = C.accent
        fin
        StartBtn.TextColor3 = C.white
        StartBtn.Visible = true
        StartBtn.ZIndex = 30
fin


StartBtn.MouseButton1Click:Connect(function()
        Si Engine.running, entonces Engine.stop(); de lo contrario, Engine.start().
        updateStartVisual()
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


-- ────────────────────────────────────────────
-- DRAG + GUARDAR POSICIÓN
-- ────────────────────────────────────────────
arrastre local, dragStart, startPos
Header.InputBegan:Connect(function(input)
        Si está bloqueado, entonces regresa al final.
        Si input.UserInputType == Enum.UserInputType.MouseButton1 o input.UserInputType == Enum.UserInputType.Touch entonces
                arrastrando = verdadero
                dragStart = input.Position
                startPos = Main.Position
                input.Changed:Connect(function()
                        Si input.UserInputState == Enum.UserInputState.End entonces
                                arrastrando = falso
                                persist()
                        fin
                fin)
        fin
fin)


UserInputService.InputChanged:Connect(function(input)
        si se está arrastrando y no está bloqueado y (input.UserInputType == Enum.UserInputType.MouseMovement o input.UserInputType == Enum.UserInputType.Touch) entonces
                delta local = input.Position - dragStart
                newPos local = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
                Main.Position = newPos
        fin
fin)


-- ────────────────────────────────────────────
-- BOOT
-- ────────────────────────────────────────────
task.spawn(function()
        mientras ScreenGui.Parent haga
                updateStartVisual()
                task.wait(0.12)
        fin
fin)


updateStartVisual()
resolveEvent()