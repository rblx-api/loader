-- NINE: interfaz estilo caricatura para tu propio juego
-- Ponlo como LocalScript en StarterPlayer > StarterPlayerScripts
local Players = game:GetService("Players")
local TS = game:GetService("TweenService")
local RS = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

local LOGO = "rbxthumb://type=Asset&id=102707612331004&w=420&h=420"
local MUSIC_ID = "" -- pon aquí el ID de un audio tuyo, ej: "rbxassetid://123"

local TINTA = Color3.fromRGB(35, 25, 60)
local CREMA = Color3.fromRGB(255, 244, 214)
local AMARILLO = Color3.fromRGB(255, 205, 50)
local ROJO = Color3.fromRGB(255, 90, 100)
local AZUL = Color3.fromRGB(70, 170, 255)
local VERDE = Color3.fromRGB(90, 220, 130)

local animaciones = true

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	o.Parent = parent
	return o
end

local function tween(o, t, props, style)
	TS:Create(o, TweenInfo.new(animaciones and t or 0, style or Enum.EasingStyle.Back), props):Play()
end

local function estilo(o, radio, borde)
	new("UICorner", {CornerRadius = UDim.new(0, radio)}, o)
	if borde then
		new("UIStroke", {Color = TINTA, Thickness = borde, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, o)
	end
end

-- Botón de caricatura: sombra dura, rebote y "aplastado" al tocar
local function boton(parent, texto, color, size, pos)
	local base = new("Frame", {Size = size, Position = pos or UDim2.new(), BackgroundTransparency = 1}, parent)
	local sombra = new("Frame", {Size = UDim2.fromScale(1, 1), Position = UDim2.fromOffset(0, 6), BackgroundColor3 = TINTA}, base)
	estilo(sombra, 14)
	local b = new("TextButton", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = color, AutoButtonColor = false,
		Text = texto, Font = Enum.Font.FredokaOne, TextSize = 18, TextColor3 = TINTA, TextWrapped = true}, base)
	estilo(b, 14, 3)
	local escala = new("UIScale", {}, base)
	b.MouseEnter:Connect(function() tween(escala, 0.2, {Scale = 1.06}) end)
	b.MouseLeave:Connect(function() tween(escala, 0.2, {Scale = 1}); tween(b, 0.1, {Position = UDim2.new()}) end)
	b.MouseButton1Down:Connect(function() tween(b, 0.06, {Position = UDim2.fromOffset(0, 5)}) end)
	b.MouseButton1Up:Connect(function() tween(b, 0.2, {Position = UDim2.new()}) end)
	return b, base
end

local gui = new("ScreenGui", {Name = "NINE", ResetOnSpawn = false}, player:WaitForChild("PlayerGui"))

-- Botón de menú: solo la imagen, grande y centrada
local abrir = boton(gui, "", AMARILLO, UDim2.fromOffset(86, 86), UDim2.new(0, 16, 0.4, 0))
new("ImageLabel", {Size = UDim2.fromScale(0.86, 0.86), AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1, Image = LOGO, ScaleType = Enum.ScaleType.Fit}, abrir)

local panel = new("Frame", {Size = UDim2.fromOffset(440, 340), AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = CREMA, Visible = false}, gui)
estilo(panel, 22, 5)
local panelScale = new("UIScale", {Scale = 0}, panel)

-- Ajuste automático para pantallas de teléfono
local function escalaPantalla()
	local v = workspace.CurrentCamera.ViewportSize
	return math.min(1, (v.X - 24) / 440, (v.Y - 40) / 346)
end

-- Título grande, centrado y sin contorno
local cabecera = new("Frame", {Size = UDim2.new(1, 0, 0, 82), BackgroundTransparency = 1}, panel)
new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10),
	HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center}, cabecera)
local logo = new("ImageLabel", {Size = UDim2.fromOffset(62, 62), BackgroundTransparency = 1, Image = LOGO,
	ScaleType = Enum.ScaleType.Fit, LayoutOrder = 1}, cabecera)
new("TextLabel", {Size = UDim2.fromOffset(170, 70), BackgroundTransparency = 1, Text = "NINE",
	Font = Enum.Font.LuckiestGuy, TextSize = 62, TextColor3 = TINTA, LayoutOrder = 2}, cabecera)

local cerrar = boton(panel, "X", ROJO, UDim2.fromOffset(38, 38), UDim2.new(1, -50, 0, 12))

local barra = new("Frame", {Size = UDim2.new(1, -24, 0, 42), Position = UDim2.fromOffset(12, 84), BackgroundTransparency = 1}, panel)
new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6)}, barra)
local contenido = new("Frame", {Size = UDim2.new(1, -24, 1, -148), Position = UDim2.fromOffset(12, 136), BackgroundTransparency = 1}, panel)

local paginas = {}
local function mostrar(nombre)
	for n, p in pairs(paginas) do p.pagina.Visible = (n == nombre); p.tab.BackgroundColor3 = (n == nombre) and AMARILLO or Color3.new(1, 1, 1) end
	local pg = paginas[nombre].pagina
	pg.Position = UDim2.fromOffset(30, 0)
	tween(pg, 0.3, {Position = UDim2.new()})
end

local function crearPagina(nombre)
	local tab, base = boton(barra, nombre, Color3.new(1, 1, 1), UDim2.new(0.2, -5, 1, -6))
	tab.TextSize = 14
	local pagina = new("ScrollingFrame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
		ScrollBarThickness = 5, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false}, contenido)
	new("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 10), PaddingBottom = UDim.new(0, 8)}, pagina)
	new("UIGridLayout", {CellSize = UDim2.new(0.333, -8, 0, 76), CellPadding = UDim2.fromOffset(10, 14), SortOrder = Enum.SortOrder.LayoutOrder}, pagina)
	paginas[nombre] = {pagina = pagina, tab = tab}
	tab.Activated:Connect(function() mostrar(nombre) end)
	return pagina
end

local tienda = crearPagina("Tienda")
local inventario = crearPagina("Mochila")
local steal = crearPagina("STEAL")
local ajustes = crearPagina("Ajustes")
local musica = crearPagina("Música")

-- TIENDA: el servidor debe validar precio y dinero en RemoteEvent "BuyItem"
for i, item in ipairs({"Espada", "Capa", "Mascota"}) do
	local b = boton(tienda, item, ({ROJO, AZUL, VERDE})[i], UDim2.new())
	b.Activated:Connect(function()
		local ev = RS:FindFirstChild("BuyItem")
		if ev then ev:FireServer(item) else b.Text = "Falta BuyItem" end
	end)
end

-- MOCHILA: toca una herramienta para equiparla
local function llenarMochila()
	for _, c in ipairs(inventario:GetChildren()) do
		if c:IsA("Frame") then c:Destroy() end
	end
	local actualizar = boton(inventario, "Actualizar", AMARILLO, UDim2.new())
	actualizar.Activated:Connect(llenarMochila)
	local mochila = player:FindFirstChildOfClass("Backpack")
	for _, tool in ipairs(mochila and mochila:GetChildren() or {}) do
		if tool:IsA("Tool") then
			boton(inventario, tool.Name, AZUL, UDim2.new()).Activated:Connect(function()
				local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
				if hum and tool.Parent then hum:EquipTool(tool) end
			end)
		end
	end
end
llenarMochila()
paginas.Mochila.tab.Activated:Connect(llenarMochila)

-- STEAL: estadísticas de tu mecánica de robo (leaderstats "Steals")
local total = boton(steal, "STEAL\nTotal: 0", AMARILLO, UDim2.new())
local sesion = boton(steal, "STEAL\nSesión: 0", VERDE, UDim2.new())
local ultimo = boton(steal, "STEAL\nÚltimo: ninguno", ROJO, UDim2.new())
task.spawn(function()
	local stats = player:WaitForChild("leaderstats", 15)
	local valor = stats and stats:WaitForChild("Steals", 15)
	if not valor then return end
	local inicio = valor.Value
	local function refrescar()
		total.Text = "STEAL\nTotal: " .. valor.Value
		sesion.Text = "STEAL\nSesión: " .. (valor.Value - inicio)
		ultimo.Text = "STEAL\nÚltimo: " .. os.date("%H:%M")
	end
	total.Text = "STEAL\nTotal: " .. valor.Value
	valor.Changed:Connect(refrescar)
end)

-- AJUSTES
local anim = boton(ajustes, "Animaciones: SÍ", VERDE, UDim2.new())
anim.Activated:Connect(function()
	animaciones = not animaciones
	anim.Text = "Animaciones: " .. (animaciones and "SÍ" or "NO")
	anim.BackgroundColor3 = animaciones and VERDE or ROJO
end)

-- MÚSICA
local sonido = new("Sound", {SoundId = MUSIC_ID, Looped = true, Volume = 0.5}, gui)
local play = boton(musica, "Reproducir", AZUL, UDim2.new())
play.Activated:Connect(function()
	if MUSIC_ID == "" then play.Text = "Falta el ID" return end
	if sonido.IsPlaying then sonido:Pause(); play.Text = "Reproducir" else if sonido.TimePosition > 0 then sonido:Resume() else sonido:Play() end; play.Text = "Pausar" end
end)

-- Abrir y cerrar con rebote
local abierto = false
local function alternar()
	abierto = not abierto
	if abierto then
		panel.Visible = true
		tween(panelScale, 0.4, {Scale = escalaPantalla()})
		logo.Rotation = -180
		tween(logo, 0.6, {Rotation = 0})
	else
		tween(panelScale, 0.2, {Scale = 0}, Enum.EasingStyle.Quad)
		task.delay(animaciones and 0.2 or 0, function() if not abierto then panel.Visible = false end end)
	end
end
abrir.Activated:Connect(alternar)
cerrar.Activated:Connect(alternar)

mostrar("Tienda")