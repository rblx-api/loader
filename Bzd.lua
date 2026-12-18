--[[
	NINE PACKET LAGGER

	- GUI de ajustes mejorada.
	- Menú transparente con 4 imágenes seleccionables.
	- Opción AUTO STEAL debajo de BACKGROUND.
]]

local Players           = game:GetService("Players")
local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local HttpService       = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player    = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("NINE_PACKET_LAGGER")
if old then old:Destroy() end
local oldCfg = playerGui:FindFirstChild("NINE_PACKET_LAGGER_CONFIG")
if oldCfg then oldCfg:Destroy() end

--------------------------------------------------------------------------
-- Config
--------------------------------------------------------------------------
local FILE = "nine_packet_lagger.json"

local BG_IMAGES = {
	Img1    = "rbxassetid://82663575615996",
	Img2    = "rbxassetid://118113342284776",
	Img3    = "rbxassetid://104386442898476",
	Navidad = "rbxassetid://139373696666528",
}
local BG_ORDER = { "Img1", "Img2", "Img3", "Navidad" }
local BG_LABELS = {
	Img1    = "1",
	Img2    = "2",
	Img3    = "3",
	Navidad = "NAV",
}

local cfg = {
	Key = "G",
	Locked = false,
	CardPos = nil,
	CfgPos = nil,
	SizeScale = 1.0,
	CfgScale = 1.0,
	CfgCollapsed = false,
	QuickOpen = false,
	Intensity = 10000,
	WalkStuds = 8,
	WalkDelay = 0.1,
	Bg = "Img1",
	AutoSteal = false,
}

pcall(function()
	if isfile and isfile(FILE) then
		local data = HttpService:JSONDecode(readfile(FILE))
		for k in pairs(cfg) do
			if data[k] ~= nil then cfg[k] = data[k] end
		end
	end
end)

if not BG_IMAGES[cfg.Bg] then cfg.Bg = "Img1" end
cfg.Locked = false
cfg.QuickOpen = false

local saveToken = 0
local function save()
	saveToken += 1
	local token = saveToken
	task.delay(0.35, function()
		if token ~= saveToken then return end
		pcall(function()
			if writefile then
				writefile(FILE, HttpService:JSONEncode(cfg))
			end
		end)
	end)
end

local function packPos(p)
	return { p.X.Scale, p.X.Offset, p.Y.Scale, p.Y.Offset }
end

local function unpackPos(t, fallback)
	if type(t) == "table" and #t == 4 then
		return UDim2.new(t[1], t[2], t[3], t[4])
	end
	return fallback
end

--------------------------------------------------------------------------
-- Look
--------------------------------------------------------------------------
local C = {
	Bg      = Color3.fromRGB(6, 12, 26),
	Raise   = Color3.fromRGB(14, 26, 52),
	Raise2  = Color3.fromRGB(22, 40, 76),
	Dark    = Color3.fromRGB(10, 18, 36),
	Line    = Color3.fromRGB(36, 74, 150),
	LineHi  = Color3.fromRGB(64, 128, 230),
	Dim     = Color3.fromRGB(90, 130, 200),
	Sub     = Color3.fromRGB(130, 170, 230),
	Text    = Color3.fromRGB(210, 230, 255),
	White   = Color3.fromRGB(255, 255, 255),
	Accent  = Color3.fromRGB(50, 130, 255),
	Accent2 = Color3.fromRGB(90, 170, 255),
	Off     = Color3.fromRGB(40, 60, 100),
}

local FONT   = Enum.Font.Gotham
local FONT_B = Enum.Font.GothamMedium
local FONT_K = Enum.Font.GothamBold

local function new(class, props, kids)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	for _, c in ipairs(kids or {}) do c.Parent = o end
	return o
end

local function tween(o, t, props, style, dir)
	local tw = TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end

local function corner(r)
	return new("UICorner", { CornerRadius = UDim.new(0, r) })
end

local function stroke(col, tr, th)
	return new("UIStroke", {
		Color = col,
		Transparency = tr or 0,
		Thickness = th or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	})
end

local function label(props)
	props.BackgroundTransparency = 1
	props.Font = props.Font or FONT
	props.TextSize = props.TextSize or 12
	props.TextColor3 = props.TextColor3 or C.Text
	props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
	return new("TextLabel", props)
end

local KEYNAMES = {
	LeftShift = "L-Shift", RightShift = "R-Shift",
	LeftControl = "L-Ctrl", RightControl = "R-Ctrl",
	LeftAlt = "L-Alt", RightAlt = "R-Alt",
	Return = "Enter", Backspace = "Bksp", Space = "Space",
	CapsLock = "Caps", Tab = "Tab",
	ButtonA = "A", ButtonB = "B", ButtonX = "X", ButtonY = "Y",
	ButtonL1 = "L1", ButtonR1 = "R1", ButtonL2 = "L2", ButtonR2 = "R2",
	ButtonL3 = "L3", ButtonR3 = "R3", ButtonStart = "Start", ButtonSelect = "Select",
	DPadUp = "D-Up", DPadDown = "D-Down", DPadLeft = "D-Left", DPadRight = "D-Right",
}

--------------------------------------------------------------------------
-- State
--------------------------------------------------------------------------
local active = false
local activeSince = 0
local hooks = {}
local setActive
local walking = false

--------------------------------------------------------------------------
-- AUTO STEAL (código interno)
--------------------------------------------------------------------------
local autoStealLoaded = false
local autoStealDestroy = nil

local function startAutoSteal()
	if autoStealLoaded then return end
	autoStealLoaded = true
	task.spawn(function()
		local ok, err = pcall(function()
			--========================================================
			-- NINE AUTO GRAB
			--========================================================
			local ASP = game:GetService("Players")
			local ASR = game:GetService("RunService")
			local ASRS = game:GetService("ReplicatedStorage")
			local ASUI = game:GetService("UserInputService")

			local asPlayer = ASP.LocalPlayer
			if not asPlayer then return end

			local ASCFG = {
				STEAL_RANGE = 60,
				AUTO_STEAL_ENABLED = true,
			}
			local ASDURATION = 1.3
			local ASVARIANT = 1
			local asBusy = false
			local asConnection
			local asPromptData = {}
			local asLocked = false
			local asBarScaleValue = 1
			local asDestroyed = false

			local function asClamp(v, mn, mx) return math.max(mn, math.min(mx, v)) end
			local function asNow() return os.clock() end

			local asGuiParent
			pcall(function()
				if gethui then asGuiParent = gethui() end
			end)
			asGuiParent = asGuiParent or asPlayer:WaitForChild("PlayerGui")

			for _, name in ipairs({"NineAutoGrabBar", "NineHubCharacterTag"}) do
				local old = asGuiParent:FindFirstChild(name)
				if old then old:Destroy() end
			end

			local asGui = Instance.new("ScreenGui")
			asGui.Name = "NineAutoGrabBar"
			asGui.ResetOnSpawn = false
			asGui.DisplayOrder = 999
			asGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			asGui.Parent = asGuiParent

			local asFrame = Instance.new("Frame")
			asFrame.Name = "AutoGrabBar"
			asFrame.Size = UDim2.fromOffset(300, 72)
			asFrame.Position = UDim2.new(0.5, -150, 1, -102)
			asFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			asFrame.BackgroundTransparency = 0.22
			asFrame.BorderSizePixel = 0
			asFrame.ClipsDescendants = true
			asFrame.Active = true
			asFrame.Parent = asGui

			Instance.new("UICorner", asFrame).CornerRadius = UDim.new(0, 16)
			local asBorder = Instance.new("UIStroke")
			asBorder.Color = Color3.fromRGB(0, 0, 0)
			asBorder.Thickness = 2
			asBorder.Parent = asFrame

			local asBarScale = Instance.new("UIScale")
			asBarScale.Scale = 1
			asBarScale.Parent = asFrame

			local asBackgrounds = {
				"rbxassetid://139373696666528",
				"rbxassetid://82663575615996",
				"rbxassetid://118113342284776",
				"rbxassetid://104386442898476",
			}
			local asBackground = Instance.new("ImageLabel")
			asBackground.Name = "BackgroundImage"
			asBackground.Size = UDim2.fromScale(1, 1)
			asBackground.BackgroundTransparency = 1
			asBackground.BorderSizePixel = 0
			asBackground.Image = asBackgrounds[1]
			asBackground.ImageTransparency = 0.28
			asBackground.ScaleType = Enum.ScaleType.Crop
			asBackground.ZIndex = 1
			asBackground.Parent = asFrame
			Instance.new("UICorner", asBackground).CornerRadius = UDim.new(0, 16)

			local function asMakeLabel(name, text, size, pos, textSize, align)
				local l = Instance.new("TextLabel")
				l.Name = name
				l.Size = size
				l.Position = pos
				l.BackgroundTransparency = 1
				l.Text = text
				l.TextColor3 = Color3.fromRGB(255, 255, 255)
				l.Font = Enum.Font.GothamBlack
				l.TextSize = textSize
				l.TextXAlignment = align or Enum.TextXAlignment.Left
				l.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
				l.TextStrokeTransparency = 0.2
				l.ZIndex = 4
				l.Parent = asFrame
				return l
			end

			local asPercent = asMakeLabel("ProgressPercent", "0%", UDim2.fromOffset(70, 26), UDim2.fromOffset(14, 6), 20)
			local asFps = asMakeLabel("FPS", "FPS: --", UDim2.fromOffset(110, 18), UDim2.fromOffset(14, 38), 12)
			local asPing = asMakeLabel("Ping", "PING: --", UDim2.fromOffset(120, 18), UDim2.new(1, -134, 0, 38), 12, Enum.TextXAlignment.Right)

			local function asMakeSmallBtn(name, text, x, y, w, h)
				local b = Instance.new("TextButton")
				b.Name = name
				b.Size = UDim2.fromOffset(w or 20, h or 22)
				b.Position = UDim2.new(1, x, 0, y)
				b.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
				b.BackgroundTransparency = 0.12
				b.BorderSizePixel = 0
				b.Text = text
				b.TextColor3 = Color3.fromRGB(255, 255, 255)
				b.TextSize = 16
				b.Font = Enum.Font.GothamBlack
				b.ZIndex = 6
				b.Parent = asFrame
				Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
				local ol = Instance.new("UIStroke")
				ol.Color = Color3.fromRGB(160, 20, 30)
				ol.Thickness = 1
				ol.Parent = b
				return b
			end

			local asSizeMinus = asMakeSmallBtn("SizeMinus", "−", -158, 6)
			local asSizePlus  = asMakeSmallBtn("SizePlus", "+", -134, 6)
			local asBgButton  = asMakeSmallBtn("BGButton", "BG", -110, 6, 30, 22)
			asBgButton.TextSize = 12

			local function asSetSize(value)
				asBarScaleValue = asClamp(tonumber(value) or 1, 0.6, 1.5)
				asBarScale.Scale = asBarScaleValue
			end
			asSizeMinus.Activated:Connect(function() asSetSize(asBarScaleValue - 0.1) end)
			asSizePlus.Activated:Connect(function() asSetSize(asBarScaleValue + 0.1) end)

			-- Menú BG
			local asBgMenu = Instance.new("Frame")
			asBgMenu.Name = "BGMenu"
			asBgMenu.Size = UDim2.fromOffset(180, 200)
			asBgMenu.Position = UDim2.new(0.5, -90, 0.5, -100)
			asBgMenu.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
			asBgMenu.BackgroundTransparency = 0.05
			asBgMenu.BorderSizePixel = 0
			asBgMenu.Visible = false
			asBgMenu.ZIndex = 50
			asBgMenu.Active = true
			asBgMenu.Parent = asGui
			Instance.new("UICorner", asBgMenu).CornerRadius = UDim.new(0, 10)
			local asBgStroke = Instance.new("UIStroke")
			asBgStroke.Color = Color3.fromRGB(160, 20, 30)
			asBgStroke.Thickness = 2
			asBgStroke.Parent = asBgMenu

			local asBgHeader = Instance.new("Frame")
			asBgHeader.Name = "Header"
			asBgHeader.Size = UDim2.new(1, 0, 0, 28)
			asBgHeader.BackgroundColor3 = Color3.fromRGB(160, 20, 30)
			asBgHeader.BackgroundTransparency = 0.15
			asBgHeader.BorderSizePixel = 0
			asBgHeader.ZIndex = 51
			asBgHeader.Parent = asBgMenu
			Instance.new("UICorner", asBgHeader).CornerRadius = UDim.new(0, 10)
			local asBgTitle = Instance.new("TextLabel")
			asBgTitle.Size = UDim2.new(1, -12, 1, 0)
			asBgTitle.Position = UDim2.new(0, 8, 0, 0)
			asBgTitle.BackgroundTransparency = 1
			asBgTitle.Text = "ELEGIR FONDO"
			asBgTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
			asBgTitle.Font = Enum.Font.GothamBlack
			asBgTitle.TextSize = 12
			asBgTitle.TextXAlignment = Enum.TextXAlignment.Left
			asBgTitle.ZIndex = 52
			asBgTitle.Parent = asBgHeader

			local asBgCards = {}
			local function asUpdateBGCards()
				for _, card in ipairs(asBgCards) do
					local st = card:FindFirstChildOfClass("UIStroke")
					if st then
						if card:GetAttribute("Asset") == asBackground.Image then
							st.Color = Color3.fromRGB(255, 40, 60)
							st.Thickness = 2
						else
							st.Color = Color3.fromRGB(60, 60, 60)
							st.Thickness = 1
						end
					end
				end
			end

			for i, asset in ipairs(asBackgrounds) do
				local card = Instance.new("Frame")
				card.Name = "Card_" .. i
				card.Size = UDim2.new(1, -16, 0, 34)
				card.Position = UDim2.new(0, 8, 0, 36 + (i - 1) * 40)
				card.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
				card.BorderSizePixel = 0
				card.ZIndex = 51
				card:SetAttribute("Asset", asset)
				card.Parent = asBgMenu
				Instance.new("UICorner", card).CornerRadius = UDim.new(0, 6)
				local cs = Instance.new("UIStroke")
				cs.Color = Color3.fromRGB(60, 60, 60)
				cs.Thickness = 1
				cs.Parent = card
				local thumb = Instance.new("ImageLabel")
				thumb.Size = UDim2.fromOffset(30, 30)
				thumb.Position = UDim2.fromOffset(2, 2)
				thumb.BackgroundTransparency = 1
				thumb.Image = asset
				thumb.ScaleType = Enum.ScaleType.Crop
				thumb.ZIndex = 52
				thumb.Parent = card
				Instance.new("UICorner", thumb).CornerRadius = UDim.new(0, 4)
				local lbl = Instance.new("TextLabel")
				lbl.Size = UDim2.new(1, -36, 1, 0)
				lbl.Position = UDim2.fromOffset(34, 0)
				lbl.BackgroundTransparency = 1
				lbl.Text = (i == 1) and "Navidad ★" or ("Navidad " .. i)
				lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
				lbl.Font = Enum.Font.GothamBold
				lbl.TextSize = 12
				lbl.TextXAlignment = Enum.TextXAlignment.Left
				lbl.ZIndex = 52
				lbl.Parent = card
				local click = Instance.new("TextButton")
				click.Size = UDim2.fromScale(1, 1)
				click.BackgroundTransparency = 1
				click.Text = ""
				click.ZIndex = 53
				click.Parent = card
				click.Activated:Connect(function()
					asBackground.Image = asset
					asBgMenu.Visible = false
					asUpdateBGCards()
				end)
				table.insert(asBgCards, card)
			end
			asUpdateBGCards()

			local asBgDragging, asBgDragStart, asBgStartPos = false, nil, nil
			asBgHeader.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					asBgDragging = true
					asBgDragStart = input.Position
					asBgStartPos = asBgMenu.Position
				end
			end)
			ASUI.InputChanged:Connect(function(input)
				if not asBgDragging then return end
				if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
					local delta = input.Position - asBgDragStart
					asBgMenu.Position = UDim2.new(
						asBgStartPos.X.Scale, asBgStartPos.X.Offset + delta.X,
						asBgStartPos.Y.Scale, asBgStartPos.Y.Offset + delta.Y
					)
				end
			end)
			ASUI.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					asBgDragging = false
				end
			end)

			asBgButton.Activated:Connect(function()
				asBgMenu.Visible = not asBgMenu.Visible
				if asBgMenu.Visible then
					asBgMenu.Position = UDim2.new(0.5, -90, 0.5, -100)
					asUpdateBGCards()
				end
			end)

			-- Radius
			local asRadiusTitle = asMakeLabel("RadiusTitle", "Radius:", UDim2.fromOffset(52, 22), UDim2.new(1, -112, 0, 6), 14, Enum.TextXAlignment.Right)
			local asRadiusBox = Instance.new("TextBox")
			asRadiusBox.Name = "RadiusInput"
			asRadiusBox.Size = UDim2.fromOffset(32, 22)
			asRadiusBox.Position = UDim2.new(1, -62, 0, 6)
			asRadiusBox.BackgroundTransparency = 1
			asRadiusBox.Text = tostring(ASCFG.STEAL_RANGE)
			asRadiusBox.TextColor3 = Color3.fromRGB(255, 255, 255)
			asRadiusBox.Font = Enum.Font.GothamBold
			asRadiusBox.TextSize = 14
			asRadiusBox.ClearTextOnFocus = false
			asRadiusBox.TextXAlignment = Enum.TextXAlignment.Right
			asRadiusBox.ZIndex = 5
			asRadiusBox.Parent = asFrame
			asRadiusBox.FocusLost:Connect(function()
				local v = tonumber(asRadiusBox.Text)
				if v then ASCFG.STEAL_RANGE = asClamp(math.floor(v), 5, 300) end
				asRadiusBox.Text = tostring(ASCFG.STEAL_RANGE)
			end)

			-- Lock
			local asLockButton = Instance.new("TextButton")
			asLockButton.Size = UDim2.fromOffset(24, 22)
			asLockButton.Position = UDim2.new(1, -30, 0, 6)
			asLockButton.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
			asLockButton.BackgroundTransparency = 0.12
			asLockButton.BorderSizePixel = 0
			asLockButton.Text = "🔓"
			asLockButton.TextSize = 14
			asLockButton.Font = Enum.Font.GothamBold
			asLockButton.ZIndex = 7
			asLockButton.Parent = asFrame
			Instance.new("UICorner", asLockButton).CornerRadius = UDim.new(0, 6)
			local asLockStroke = Instance.new("UIStroke")
			asLockStroke.Color = Color3.fromRGB(160, 20, 30)
			asLockStroke.Thickness = 1
			asLockStroke.Parent = asLockButton
			local function asSetLocked(v)
				asLocked = v == true
				asLockButton.Text = asLocked and "🔒" or "🔓"
				asFrame:SetAttribute("StealBarLocked", asLocked)
			end
			asLockButton.Activated:Connect(function() asSetLocked(not asLocked) end)

			-- Progress bar
			local asTrack = Instance.new("Frame")
			asTrack.Name = "Track"
			asTrack.Size = UDim2.new(1, -24, 0, 10)
			asTrack.Position = UDim2.new(0, 12, 1, -14)
			asTrack.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
			asTrack.BorderSizePixel = 0
			asTrack.ClipsDescendants = true
			asTrack.ZIndex = 3
			asTrack.Parent = asFrame
			Instance.new("UICorner", asTrack).CornerRadius = UDim.new(1, 0)
			local asFill = Instance.new("Frame")
			asFill.Name = "Fill"
			asFill.Size = UDim2.new(0, 0, 1, 0)
			asFill.BackgroundColor3 = Color3.fromRGB(73, 73, 73)
			asFill.BorderSizePixel = 0
			asFill.ZIndex = 4
			asFill.Parent = asTrack
			Instance.new("UICorner", asFill).CornerRadius = UDim.new(1, 0)
			local asGrad = Instance.new("UIGradient")
			asGrad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(39, 39, 39)),
				ColorSequenceKeypoint.new(0.48, Color3.fromRGB(68, 68, 68)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(128, 128, 128)),
			})
			asGrad.Parent = asFill
			local function asSetProgress(v)
				v = asClamp(tonumber(v) or 0, 0, 1)
				asFill.Size = UDim2.new(v, 0, 1, 0)
				asPercent.Text = math.floor(v * 100) .. "%"
			end

			-- Drag barra
			local asDragging, asDragStart, asStartPos = false, nil, nil
			asFrame.InputBegan:Connect(function(input)
				if asLocked or asRadiusBox:IsFocused() then return end
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					asDragging = true
					asDragStart = input.Position
					asStartPos = asFrame.Position
				end
			end)
			ASUI.InputChanged:Connect(function(input)
				if not asDragging or asLocked then return end
				if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
					local delta = input.Position - asDragStart
					asFrame.Position = UDim2.new(
						asStartPos.X.Scale, asStartPos.X.Offset + delta.X,
						asStartPos.Y.Scale, asStartPos.Y.Offset + delta.Y
					)
				end
			end)
			ASUI.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					asDragging = false
				end
			end)

			-- Tag
			local asTagGui
			local function asCreateTag(character)
				if asTagGui then asTagGui:Destroy(); asTagGui = nil end
				local head = character:WaitForChild("Head", 10)
				if not head or asDestroyed then return end
				local bb = Instance.new("BillboardGui")
				bb.Name = "NineHubCharacterTag"
				bb.Adornee = head
				bb.Size = UDim2.fromOffset(240, 42)
				bb.StudsOffset = Vector3.new(0, 2.8, 0)
				bb.AlwaysOnTop = true
				bb.LightInfluence = 0
				bb.MaxDistance = 250
				bb.Parent = asGuiParent
				local t = Instance.new("TextLabel")
				t.Size = UDim2.fromScale(1, 1)
				t.BackgroundTransparency = 1
				t.Text = "NINE ON TOP"
				t.TextColor3 = Color3.fromRGB(255, 25, 40)
				t.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
				t.TextStrokeTransparency = 0
				t.Font = Enum.Font.GothamBlack
				t.TextScaled = true
				t.Parent = bb
				asTagGui = bb
			end
			if asPlayer.Character then task.spawn(asCreateTag, asPlayer.Character) end
			asPlayer.CharacterAdded:Connect(function(c)
				task.wait(0.5)
				asCreateTag(c)
			end)

			-- Find prompts
			local function asGetPlots()
				return workspace:FindFirstChild("Plots")
			end
			local function asIsMyPlot(plot)
				local sign = plot:FindFirstChild("PlotSign")
				local yb = sign and sign:FindFirstChild("YourBase")
				return yb and yb:IsA("BillboardGui") and yb.Enabled == true
			end
			local function asFindNearestPrompt()
				local ch = asPlayer.Character
				local root = ch and ch:FindFirstChild("HumanoidRootPart")
				local plots = asGetPlots()
				if not root or not plots then return nil, nil end
				local nearestPrompt, nearestDist, nearestName = nil, math.huge, nil
				for _, plot in ipairs(plots:GetChildren()) do
					if not asIsMyPlot(plot) then
						local podiums = plot:FindFirstChild("AnimalPodiums")
						if podiums then
							for _, pod in ipairs(podiums:GetChildren()) do
								pcall(function()
									local base = pod:FindFirstChild("Base")
									local spawn = base and base:FindFirstChild("Spawn")
									if spawn then
										local d = (spawn.Position - root.Position).Magnitude
										local tr = math.min(ASCFG.STEAL_RANGE, 14)
										if d <= tr and d < nearestDist then
											local att = spawn:FindFirstChild("PromptAttachment")
											if att then
												for _, p in ipairs(att:GetChildren()) do
													if p:IsA("ProximityPrompt") and p.ActionText and p.ActionText:find("Steal") then
														nearestPrompt = p
														nearestDist = d
														nearestName = pod.Name
														break
													end
												end
											end
										end
									end
								end)
							end
						end
					end
				end
				return nearestPrompt, nearestName
			end

			-- Execute steal
			local function asExecuteSteal(prompt, podName)
				if asBusy or not prompt or not prompt.Parent then return end
				local data = asPromptData[prompt]
				if not data then
					data = { hold = {}, trigger = {}, ready = true }
					asPromptData[prompt] = data
					pcall(function()
						if getconnections then
							for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
								if c.Function then table.insert(data.hold, c.Function) end
							end
							for _, c in ipairs(getconnections(prompt.Triggered)) do
								if c.Function then table.insert(data.trigger, c.Function) end
							end
						end
					end)
				end
				if not data.ready then return end
				data.ready = false
				asBusy = true
				task.spawn(function()
					local ok, err = pcall(function()
						local duration = math.max(ASDURATION, 0.1)
						local stopProgress = ASVARIANT == 2 and 0.80 or 0.90
						local function targetDist()
							local ch = asPlayer.Character
							local root = ch and ch:FindFirstChild("HumanoidRootPart")
							local target = prompt.Parent and prompt.Parent.Parent
							if not root or not target then return nil end
							local s, d = pcall(function() return (root.Position - target.Position).Magnitude end)
							return s and d or nil
						end
						local function running()
							if not ASCFG.AUTO_STEAL_ENABLED or not prompt.Parent or not prompt.Parent.Parent then return false end
							local d = targetDist()
							return d == nil or d <= ASCFG.STEAL_RANGE
						end
						for _, cb in ipairs(data.hold) do task.spawn(cb) end
						local start = asNow()
						local done = false
						while running() do
							local e = asNow() - start
							asSetProgress(math.min(e / duration, stopProgress))
							if e >= 0.96 then done = true; break end
							task.wait()
						end
						if not done or not running() then return end
						asSetProgress(stopProgress)
						local deadline = asNow() + 2.2
						local reached = false
						while running() and asNow() <= deadline do
							local d = targetDist()
							if d and d <= 9 then reached = true; break end
							task.wait()
						end
						if not reached or not running() then return end
						local fStart = asNow()
						local fDur = math.max(duration - 0.96, 0.05)
						while running() do
							local p = asClamp((asNow() - fStart) / fDur, 0, 1)
							asSetProgress(stopProgress + p * (1 - stopProgress))
							if p >= 1 then
								for _, cb in ipairs(data.trigger) do task.spawn(cb) end
								local remote = ASRS:FindFirstChild("StealAnimal")
								if remote and remote:IsA("RemoteEvent") and podName then
									remote:FireServer(podName)
								end
								if type(fireproximityprompt) == "function" then
									pcall(fireproximityprompt, prompt)
								else
									pcall(function()
										prompt:InputHoldBegin()
										task.wait(0.05)
										prompt:InputHoldEnd()
									end)
								end
								break
							end
							task.wait()
						end
					end)
					if not ok then warn("[Nine AutoGrab]", err) end
					asSetProgress(0)
					data.ready = true
					asBusy = false
				end)
			end

			ASCFG.AUTO_STEAL_ENABLED = true

			asConnection = ASR.Heartbeat:Connect(function()
				if not ASCFG.AUTO_STEAL_ENABLED or asBusy or asDestroyed then return end
				local p, n = asFindNearestPrompt()
				if p then asExecuteSteal(p, n) end
			end)

			-- FPS/Ping
			local lastFrame = asNow()
			local samples = {}
			local fpsAvg = 60
			local renderConn = ASR.RenderStepped:Connect(function()
				local cur = asNow()
				local delta = cur - lastFrame
				lastFrame = cur
				if delta > 0 then
					table.insert(samples, 1 / delta)
					if #samples > 30 then table.remove(samples, 1) end
					local total = 0
					for _, s in ipairs(samples) do total = total + s end
					fpsAvg = total / #samples
				end
			end)

			task.spawn(function()
				while asGui.Parent and not asDestroyed do
					local ping = 0
					pcall(function() ping = asPlayer:GetNetworkPing() * 1000 end)
					asFps.Text = "FPS: " .. math.floor(fpsAvg + 0.5)
					asPing.Text = "PING: " .. math.floor(ping + 0.5) .. "ms"
					task.wait(0.5)
				end
			end)

			-- API global
			_G.NineAutoGrab = {
				SetRadius = function(v)
					ASCFG.STEAL_RANGE = asClamp(math.floor(tonumber(v) or 60), 5, 300)
					asRadiusBox.Text = tostring(ASCFG.STEAL_RANGE)
				end,
				SetSize = asSetSize,
				SetLocked = asSetLocked,
				SetProgress = asSetProgress,
				SetBackground = function(i)
					if asBackgrounds[i] then
						asBackground.Image = asBackgrounds[i]
						asUpdateBGCards()
					end
				end,
				Destroy = function()
					asDestroyed = true
					ASCFG.AUTO_STEAL_ENABLED = false
					if asConnection then asConnection:Disconnect(); asConnection = nil end
					if renderConn then renderConn:Disconnect(); renderConn = nil end
					if asTagGui then asTagGui:Destroy(); asTagGui = nil end
					asGui:Destroy()
				end,
			}

			autoStealDestroy = _G.NineAutoGrab.Destroy
			print("[NINE] AUTO GRAB LOADED SUCCESSFULLY")
		end)
		if not ok then
			warn("[Nine AutoGrab] Failed to load:", err)
			autoStealLoaded = false
		end
	end)
end

local function stopAutoSteal()
	if not autoStealLoaded then return end
	autoStealLoaded = false
	if autoStealDestroy then
		pcall(autoStealDestroy)
		autoStealDestroy = nil
	end
end

--------------------------------------------------------------------------
-- MAIN GUI
--------------------------------------------------------------------------
local gui = new("ScreenGui", {
	Name = "NINE_PACKET_LAGGER",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 100,
	Parent = playerGui,
})

local BASE_W, BASE_H = 320, 148
local QUICK_H = 210

local card = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = unpackPos(cfg.CardPos, UDim2.new(0.5, 0, 0, 18)),
	Size = UDim2.fromOffset(BASE_W, BASE_H),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.2,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Parent = gui,
}, { corner(16) })

local bgMain = new("ImageLabel", {
	Name = "BgImage",
	Size = UDim2.fromScale(1, 1),
	Position = UDim2.fromScale(0, 0),
	BackgroundTransparency = 1,
	Image = BG_IMAGES[cfg.Bg],
	ImageTransparency = 0.1,
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 0,
	Parent = card,
}, { corner(16) })

new("Frame", {
	Name = "BgOverlay",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.45,
	BorderSizePixel = 0,
	ZIndex = 1,
	Parent = card,
}, { corner(16) })

local cardStroke = stroke(C.LineHi, 0.15, 1.5)
cardStroke.Parent = card

new("Frame", {
	Size = UDim2.new(1, 0, 0, 2),
	BackgroundColor3 = C.Accent,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = card,
})

local cardScale = new("UIScale", { Parent = card })

local function clampCard()
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local sc = cardScale.Scale
	local h = (cfg.QuickOpen and QUICK_H or BASE_H) * sc
	local w = BASE_W * sc
	local px = card.Position.X.Scale * vs.X + card.Position.X.Offset
	local py = card.Position.Y.Scale * vs.Y + card.Position.Y.Offset
	px = math.clamp(px, w / 2 + 8, math.max(w / 2 + 8, vs.X - w / 2 - 8))
	py = math.clamp(py, 8, math.max(8, vs.Y - h - 8))
	card.Position = UDim2.fromOffset(px, py)
end

local function applySizeScale()
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local want = math.clamp(cfg.SizeScale or 1, 0.5, 2.5)
	local fitCap = math.min(1.25, (vs.X - 20) / BASE_W, (vs.Y - 20) / (cfg.QuickOpen and QUICK_H or BASE_H))
	cardScale.Scale = math.clamp(want, 0.35, math.max(0.35, fitCap))
	if MENU_SIZE_VAL then
		MENU_SIZE_VAL.Text = string.format("%d%%", math.floor((cfg.SizeScale or 1) * 100 + 0.5))
	end
end

--------------------------------------------------------------------------
-- Header
--------------------------------------------------------------------------
label({
	Text = "NINE PACKET LAGGER",
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.White,
	Position = UDim2.fromOffset(18, 18),
	Size = UDim2.new(1, -110, 0, 26),
	ZIndex = 5,
	Parent = card,
})

local quickBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -50, 0, 14),
	Size = UDim2.fromOffset(34, 34),
	BackgroundColor3 = C.Raise,
	BackgroundTransparency = 0.4,
	AutoButtonColor = false,
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.Accent2,
	Text = "+",
	ZIndex = 10,
	Parent = card,
}, { corner(9) })
stroke(C.LineHi, 0.35, 1).Parent = quickBtn

quickBtn.MouseEnter:Connect(function()
	tween(quickBtn, 0.12, { TextColor3 = C.White, BackgroundColor3 = C.Raise2, BackgroundTransparency = 0.2 })
end)
quickBtn.MouseLeave:Connect(function()
	tween(quickBtn, 0.18, { TextColor3 = C.Accent2, BackgroundColor3 = C.Raise, BackgroundTransparency = 0.4 })
end)

local gearBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -12, 0, 14),
	Size = UDim2.fromOffset(34, 34),
	BackgroundColor3 = C.Raise,
	BackgroundTransparency = 0.4,
	AutoButtonColor = false,
	Font = FONT_K,
	TextSize = 17,
	TextColor3 = C.Accent2,
	Text = "⚙",
	ZIndex = 10,
	Parent = card,
}, { corner(9) })
stroke(C.LineHi, 0.35, 1).Parent = gearBtn

gearBtn.MouseEnter:Connect(function()
	tween(gearBtn, 0.12, { TextColor3 = C.White, BackgroundColor3 = C.Raise2, BackgroundTransparency = 0.2 })
end)
gearBtn.MouseLeave:Connect(function()
	tween(gearBtn, 0.18, { TextColor3 = C.Accent2, BackgroundColor3 = C.Raise, BackgroundTransparency = 0.4 })
end)

new("Frame", {
	Position = UDim2.fromOffset(0, 58),
	Size = UDim2.new(1, 0, 0, 1),
	BackgroundColor3 = C.Line,
	BackgroundTransparency = 0.4,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = card,
})

--------------------------------------------------------------------------
-- MAIN TOGGLE
--------------------------------------------------------------------------
local BTN_H = 56
local btn = new("TextButton", {
	Position = UDim2.fromOffset(16, 74),
	Size = UDim2.new(1, -32, 0, BTN_H),
	BackgroundColor3 = C.Raise,
	BackgroundTransparency = 0.4,
	AutoButtonColor = false,
	Text = "",
	ClipsDescendants = true,
	ZIndex = 5,
	Parent = card,
}, { corner(12) })

local btnStroke = stroke(C.Line, 0.2, 1.4)
btnStroke.Parent = btn

local btnScale = new("UIScale", { Parent = btn })

local wash = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromScale(0, 1),
	BackgroundColor3 = C.Accent,
	BackgroundTransparency = 0.55,
	BorderSizePixel = 0,
	Parent = btn,
})

local sweep = new("Frame", {
	Position = UDim2.new(0, -70, 0, 0),
	Size = UDim2.fromOffset(70, BTN_H),
	BackgroundColor3 = C.White,
	BackgroundTransparency = 0.85,
	BorderSizePixel = 0,
	Visible = false,
	Parent = btn,
}, {
	new("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(1, 1)
		})
	})
})

local stateText = label({
	Text = "ENABLE",
	Font = FONT_K,
	TextSize = 18,
	TextColor3 = C.White,
	Position = UDim2.fromOffset(0, 0),
	Size = UDim2.new(1, 0, 1, 0),
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = btn,
})

local subText = label({
	Text = "",
	Font = FONT,
	TextSize = 10,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(0, 34),
	Size = UDim2.new(1, 0, 0, 14),
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = btn,
})

--------------------------------------------------------------------------
-- QUICK PANEL
--------------------------------------------------------------------------
local quickPanel = new("Frame", {
	Name = "QuickPanel",
	Position = UDim2.fromOffset(16, 140),
	Size = UDim2.new(1, -32, 0, 60),
	BackgroundColor3 = C.Raise,
	BackgroundTransparency = 0.5,
	BorderSizePixel = 0,
	Visible = false,
	ZIndex = 5,
	Parent = card,
}, { corner(10) })
stroke(C.Line, 0.4, 1).Parent = quickPanel

label({
	Text = "POWER",
	Font = FONT_B,
	TextSize = 11,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(12, 0),
	Size = UDim2.new(0, 70, 1, 0),
	Parent = quickPanel,
})

local qPowerMinus = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -92, 0.5, 0),
	Size = UDim2.fromOffset(30, 30),
	BackgroundColor3 = C.Raise2,
	BackgroundTransparency = 0.5,
	Text = "−",
	Font = FONT_K,
	TextSize = 16,
	TextColor3 = C.White,
	AutoButtonColor = false,
	Parent = quickPanel,
}, { corner(7) })
stroke(C.Line, 0.35).Parent = qPowerMinus

local qPowerVal = label({
	Text = tostring(cfg.Intensity),
	Font = FONT_B,
	TextSize = 12,
	TextColor3 = C.Accent2,
	TextXAlignment = Enum.TextXAlignment.Center,
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -50, 0.5, 0),
	Size = UDim2.fromOffset(76, 30),
	Parent = quickPanel,
})

local qPowerPlus = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -10, 0.5, 0),
	Size = UDim2.fromOffset(30, 30),
	BackgroundColor3 = C.Raise2,
	BackgroundTransparency = 0.5,
	Text = "+",
	Font = FONT_K,
	TextSize = 16,
	TextColor3 = C.White,
	AutoButtonColor = false,
	Parent = quickPanel,
}, { corner(7) })
stroke(C.Line, 0.35).Parent = qPowerPlus

local function setQuickOpen(open)
	cfg.QuickOpen = open
	quickBtn.Text = open and "−" or "+"
	quickPanel.Visible = open
	applySizeScale()
	local targetH = open and QUICK_H or BASE_H
	tween(card, 0.25, { Size = UDim2.fromOffset(BASE_W, targetH) }, Enum.EasingStyle.Quart)
	clampCard()
	save()
end

quickBtn.MouseButton1Click:Connect(function()
	setQuickOpen(not cfg.QuickOpen)
end)

--------------------------------------------------------------------------
-- Drag principal
--------------------------------------------------------------------------
local dragHandle = new("TextButton", {
	Name = "DragHeader",
	Position = UDim2.fromOffset(0, 0),
	Size = UDim2.new(1, -90, 0, 58),
	BackgroundTransparency = 1,
	Text = "",
	AutoButtonColor = false,
	Active = true,
	Selectable = false,
	ZIndex = 8,
	Parent = card,
})

do
	local dragging = false
	local dragInput = nil
	local startInputPosition = nil
	local startCardPosition = nil

	local function beginDrag(input)
		if cfg.Locked then return end
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		dragging = true
		dragInput = input
		startInputPosition = input.Position
		startCardPosition = card.Position
	end

	local function moveDrag(inputPosition)
		if not dragging or cfg.Locked then return end
		local delta = (inputPosition - startInputPosition) / math.max(cardScale.Scale, 0.01)
		card.Position = UDim2.new(
			startCardPosition.X.Scale, startCardPosition.X.Offset + delta.X,
			startCardPosition.Y.Scale, startCardPosition.Y.Offset + delta.Y
		)
		clampCard()
	end

	local function finishDrag()
		if not dragging then return end
		dragging = false
		dragInput = nil
		cfg.CardPos = packPos(card.Position)
		save()
	end

	dragHandle.InputBegan:Connect(beginDrag)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then moveDrag(input.Position) end
	end)
	UserInputService.TouchMoved:Connect(function(input)
		if dragging and dragInput == input then moveDrag(input.Position) end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input == dragInput) then finishDrag() end
	end)
end

--------------------------------------------------------------------------
-- CONFIG GUI
--------------------------------------------------------------------------
local cfgGui = new("ScreenGui", {
	Name = "NINE_PACKET_LAGGER_CONFIG",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 110,
	Enabled = false,
	Parent = playerGui,
})

local CFG_W_FULL, CFG_H_FULL = 280, 550
local CFG_W_MINI, CFG_H_MINI = 220, 46

local cfgCard = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = unpackPos(cfg.CfgPos, UDim2.fromScale(0.5, 0.5)),
	Size = UDim2.fromOffset(CFG_W_FULL, CFG_H_FULL),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.2,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Parent = cfgGui,
}, { corner(16) })

local bgCfg = new("ImageLabel", {
	Name = "BgImage",
	Size = UDim2.fromScale(1, 1),
	Position = UDim2.fromScale(0, 0),
	BackgroundTransparency = 1,
	Image = BG_IMAGES[cfg.Bg],
	ImageTransparency = 0.1,
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 0,
	Parent = cfgCard,
}, { corner(16) })

new("Frame", {
	Name = "BgOverlay",
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.45,
	BorderSizePixel = 0,
	ZIndex = 1,
	Parent = cfgCard,
}, { corner(16) })

local cfgStroke = stroke(C.LineHi, 0.05, 1.6)
cfgStroke.Parent = cfgCard

new("Frame", {
	Size = UDim2.new(1, 0, 0, 2),
	BackgroundColor3 = C.Accent,
	BackgroundTransparency = 0.15,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = cfgCard,
})

local cfgScale = new("UIScale", { Parent = cfgCard })
local textScale = new("UIScale", { Parent = cfgCard })

local function updateCfgLayout()
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local want = math.clamp(cfg.CfgScale or 1, 0.6, 1.4)
	local w = cfg.CfgCollapsed and CFG_W_MINI or CFG_W_FULL
	local h = cfg.CfgCollapsed and CFG_H_MINI or CFG_H_FULL
	local fitCap = math.min(1, (vs.X - 24) / w, (vs.Y - 24) / h)
	cfgScale.Scale = math.clamp(want, 0.35, math.max(0.35, fitCap))

	local inv = 1 / math.max(cfgScale.Scale, 0.1)
	textScale.Scale = math.clamp(inv, 1, 1.9)
	if CONFIG_SIZE_VAL then
		CONFIG_SIZE_VAL.Text = string.format("%d%%", math.floor((cfg.CfgScale or 1) * 100 + 0.5))
	end
end
updateCfgLayout()

local function clampCfgCard()
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local sc = cfgScale.Scale
	local w = (cfg.CfgCollapsed and CFG_W_MINI or CFG_W_FULL) * sc
	local h = (cfg.CfgCollapsed and CFG_H_MINI or CFG_H_FULL) * sc
	local px = cfgCard.Position.X.Scale * vs.X + cfgCard.Position.X.Offset
	local py = cfgCard.Position.Y.Scale * vs.Y + cfgCard.Position.Y.Offset
	px = math.clamp(px, w / 2 + 8, math.max(w / 2 + 8, vs.X - w / 2 - 8))
	py = math.clamp(py, h / 2 + 8, math.max(h / 2 + 8, vs.Y - h / 2 - 8))
	cfgCard.Position = UDim2.fromOffset(px, py)
end

if workspace.CurrentCamera then
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
		updateCfgLayout()
		applySizeScale()
		clampCard()
		clampCfgCard()
	end)
end

-- Header config
local cfgTitle = label({
	Text = "AJUSTES",
	Font = FONT_K,
	TextSize = 16,
	TextColor3 = C.White,
	Position = UDim2.fromOffset(16, 12),
	Size = UDim2.new(0, 180, 0, 20),
	ZIndex = 5,
	Parent = cfgCard,
})

local cfgSubtitle = label({
	Text = "NINE PACKET LAGGER",
	Font = FONT_B,
	TextSize = 9,
	TextColor3 = C.Accent2,
	Position = UDim2.fromOffset(16, 30),
	Size = UDim2.new(0, 180, 0, 12),
	ZIndex = 5,
	Parent = cfgCard,
})

local headMinus = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -40, 0, 12),
	Size = UDim2.fromOffset(28, 28),
	BackgroundColor3 = C.Raise,
	BackgroundTransparency = 0.4,
	AutoButtonColor = false,
	Font = FONT_K,
	TextSize = 14,
	TextColor3 = C.White,
	Text = "−",
	Visible = not cfg.CfgCollapsed,
	ZIndex = 10,
	Parent = cfgCard,
}, { corner(7) })
stroke(C.Line, 0.35, 1).Parent = headMinus

local headPlus = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -10, 0, 12),
	Size = UDim2.fromOffset(28, 28),
	BackgroundColor3 = C.Raise,
	BackgroundTransparency = 0.4,
	AutoButtonColor = false,
	Font = FONT_K,
	TextSize = 14,
	TextColor3 = C.White,
	Text = "+",
	Visible = cfg.CfgCollapsed,
	ZIndex = 10,
	Parent = cfgCard,
}, { corner(7) })
stroke(C.Line, 0.35, 1).Parent = headPlus

for _, b in ipairs({headMinus, headPlus}) do
	b.MouseEnter:Connect(function()
		tween(b, 0.12, { TextColor3 = C.White, BackgroundColor3 = C.Raise2, BackgroundTransparency = 0.2 })
	end)
	b.MouseLeave:Connect(function()
		tween(b, 0.18, { TextColor3 = C.White, BackgroundColor3 = C.Raise, BackgroundTransparency = 0.4 })
	end)
end

local cfgDivider = new("Frame", {
	Position = UDim2.fromOffset(0, 50),
	Size = UDim2.new(1, 0, 0, 1),
	BackgroundColor3 = C.Line,
	BackgroundTransparency = 0.4,
	BorderSizePixel = 0,
	ZIndex = 5,
	Parent = cfgCard,
})

local function rowBg(y, h)
	return new("Frame", {
		Position = UDim2.fromOffset(12, y),
		Size = UDim2.new(1, -24, 0, h),
		BackgroundColor3 = C.Raise,
		BackgroundTransparency = 0.4,
		BorderSizePixel = 0,
		ZIndex = 5,
		Parent = cfgCard,
	}, { corner(10) })
end

local function makeBtn(parent, x, y, w, h, txt)
	local b = new("TextButton", {
		Position = UDim2.fromOffset(x, y),
		Size = UDim2.fromOffset(w, h),
		BackgroundColor3 = C.Raise2,
		BackgroundTransparency = 0.3,
		Text = txt,
		Font = FONT_K,
		TextSize = 16,
		TextColor3 = C.White,
		AutoButtonColor = false,
		Parent = parent,
	}, { corner(6) })
	stroke(C.Line, 0.2, 1).Parent = b
	b.MouseEnter:Connect(function() tween(b, 0.1, { BackgroundColor3 = C.Accent, TextColor3 = C.White }) end)
	b.MouseLeave:Connect(function() tween(b, 0.1, { BackgroundColor3 = C.Raise2, TextColor3 = C.White }) end)
	return b
end

-- KEYBIND
local keyRow = rowBg(60, 42)
stroke(C.Line, 0.4, 1).Parent = keyRow
label({ Text = "KEYBIND", Font = FONT_B, TextSize = 11, TextColor3 = C.Sub, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(0, 100, 1, 0), Parent = keyRow })

local cap = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -8, 0.5, 0),
	Size = UDim2.fromOffset(0, 28),
	AutomaticSize = Enum.AutomaticSize.X,
	BackgroundColor3 = C.Dark,
	BackgroundTransparency = 0.2,
	AutoButtonColor = false,
	Selectable = true,
	Text = "",
	Parent = keyRow,
}, { corner(6), new("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }) })
local capStroke = stroke(C.LineHi, 0.2, 1.2)
capStroke.Parent = cap
local capScale = new("UIScale", { Parent = cap })

local capText = label({
	Text = "",
	Font = FONT_K,
	TextSize = 12,
	TextColor3 = C.White,
	TextXAlignment = Enum.TextXAlignment.Center,
	Size = UDim2.new(0, 0, 1, 0),
	AutomaticSize = Enum.AutomaticSize.X,
	Parent = cap,
})

local listening = false
local GAMEPAD_TYPES = {
	[Enum.UserInputType.Gamepad1] = true, [Enum.UserInputType.Gamepad2] = true,
	[Enum.UserInputType.Gamepad3] = true, [Enum.UserInputType.Gamepad4] = true,
	[Enum.UserInputType.Gamepad5] = true, [Enum.UserInputType.Gamepad6] = true,
	[Enum.UserInputType.Gamepad7] = true, [Enum.UserInputType.Gamepad8] = true,
}

local function isBindableInput(input)
	return input.UserInputType == Enum.UserInputType.Keyboard or GAMEPAD_TYPES[input.UserInputType] == true
end

local function paintKey()
	listening = false
	capText.Text = KEYNAMES[cfg.Key] or cfg.Key
	capText.TextColor3 = C.White
	tween(capStroke, 0.18, { Color = C.LineHi })
end
paintKey()

-- POWER
local powerRow = rowBg(108, 48)
stroke(C.Line, 0.4, 1).Parent = powerRow
label({ Text = "POWER", Font = FONT_B, TextSize = 11, TextColor3 = C.Sub, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(0, 70, 1, 0), Parent = powerRow })

local intBox = new("TextBox", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -80, 0.5, 0),
	Size = UDim2.fromOffset(80, 30),
	BackgroundColor3 = C.Dark,
	BackgroundTransparency = 0.3,
	BorderSizePixel = 0,
	Text = tostring(cfg.Intensity),
	Font = FONT_K,
	TextSize = 12,
	TextColor3 = C.White,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = powerRow,
}, { corner(6) })
stroke(C.LineHi, 0.4).Parent = intBox

local powerMinus = makeBtn(powerRow, 0, 0, 30, 30, "−")
powerMinus.AnchorPoint = Vector2.new(1, 0.5)
powerMinus.Position = UDim2.new(1, -44, 0.5, 0)

local powerPlus = makeBtn(powerRow, 0, 0, 30, 30, "+")
powerPlus.AnchorPoint = Vector2.new(1, 0.5)
powerPlus.Position = UDim2.new(1, -8, 0.5, 0)

-- MENU SIZE
local menuSizeRow = rowBg(162, 48)
stroke(C.Line, 0.4, 1).Parent = menuSizeRow
label({ Text = "MENU SIZE", Font = FONT_B, TextSize = 11, TextColor3 = C.Sub, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(0, 90, 1, 0), Parent = menuSizeRow })

MENU_SIZE_VAL = label({
	Text = string.format("%d%%", math.floor((cfg.SizeScale or 1) * 100 + 0.5)),
	Font = FONT_K,
	TextSize = 12,
	TextColor3 = C.Accent2,
	TextXAlignment = Enum.TextXAlignment.Center,
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -44, 0.5, 0),
	Size = UDim2.fromOffset(80, 30),
	Parent = menuSizeRow,
})

local menuSizeMinus = makeBtn(menuSizeRow, 0, 0, 30, 30, "−")
menuSizeMinus.AnchorPoint = Vector2.new(1, 0.5)
menuSizeMinus.Position = UDim2.new(1, -130, 0.5, 0)

local menuSizePlus = makeBtn(menuSizeRow, 0, 0, 30, 30, "+")
menuSizePlus.AnchorPoint = Vector2.new(1, 0.5)
menuSizePlus.Position = UDim2.new(1, -8, 0.5, 0)

-- CONFIG SIZE
local configSizeRow = rowBg(216, 48)
stroke(C.Line, 0.4, 1).Parent = configSizeRow
label({ Text = "CONFIG SIZE", Font = FONT_B, TextSize = 11, TextColor3 = C.Sub, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(0, 90, 1, 0), Parent = configSizeRow })

CONFIG_SIZE_VAL = label({
	Text = string.format("%d%%", math.floor((cfg.CfgScale or 1) * 100 + 0.5)),
	Font = FONT_K,
	TextSize = 12,
	TextColor3 = C.Accent2,
	TextXAlignment = Enum.TextXAlignment.Center,
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -44, 0.5, 0),
	Size = UDim2.fromOffset(80, 30),
	Parent = configSizeRow,
})

local configSizeMinus = makeBtn(configSizeRow, 0, 0, 30, 30, "−")
configSizeMinus.AnchorPoint = Vector2.new(1, 0.5)
configSizeMinus.Position = UDim2.new(1, -130, 0.5, 0)

local configSizePlus = makeBtn(configSizeRow, 0, 0, 30, 30, "+")
configSizePlus.AnchorPoint = Vector2.new(1, 0.5)
configSizePlus.Position = UDim2.new(1, -8, 0.5, 0)

-- BACKGROUND (4)
local bgRow = rowBg(270, 110)
stroke(C.Line, 0.4, 1).Parent = bgRow
label({ Text = "BACKGROUND", Font = FONT_B, TextSize = 11, TextColor3 = C.Sub, Position = UDim2.fromOffset(12, 8), Size = UDim2.new(1, -24, 0, 14), Parent = bgRow })

local bgButtons = {}
local function paintBgButtons()
	for name, data in pairs(bgButtons) do
		local selected = (cfg.Bg == name)
		data.frame.BackgroundColor3 = selected and C.Accent or C.Raise2
		tween(data.selStroke, 0.15, { Color = selected and C.Accent2 or C.Line, Thickness = selected and 2 or 1 })
		data.check.Visible = selected
	end
end

local function applyBackground(name)
	if not BG_IMAGES[name] then return end
	cfg.Bg = name
	local img = BG_IMAGES[name]
	tween(bgMain, 0.2, { ImageTransparency = 0.5 })
	tween(bgCfg, 0.2, { ImageTransparency = 0.5 })
	task.delay(0.2, function()
		bgMain.Image = img
		bgCfg.Image = img
		tween(bgMain, 0.3, { ImageTransparency = 0.1 })
		tween(bgCfg, 0.3, { ImageTransparency = 0.1 })
	end)
	paintBgButtons()
	save()
end

local bgBtnRow = new("Frame", {
	Position = UDim2.fromOffset(12, 26),
	Size = UDim2.new(1, -24, 0, 76),
	BackgroundTransparency = 1,
	Parent = bgRow,
}, { new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }) })

for i, name in ipairs(BG_ORDER) do
	local frame = new("Frame", {
		LayoutOrder = i,
		Size = UDim2.new(1 / #BG_ORDER, -5, 1, 0),
		BackgroundColor3 = (cfg.Bg == name) and C.Accent or C.Raise2,
		BackgroundTransparency = 0.3,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 5,
		Parent = bgBtnRow,
	}, { corner(8) })

	local thumb = new("ImageLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Image = BG_IMAGES[name],
		ImageTransparency = 0.1,
		ScaleType = Enum.ScaleType.Crop,
		ZIndex = 6,
		Parent = frame,
	})
	new("UICorner", { CornerRadius = UDim.new(0, 8) }).Parent = thumb

	local tag = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, 16),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.4,
		ZIndex = 7,
		Parent = frame,
	})
	new("UICorner", { CornerRadius = UDim.new(0, 8) }).Parent = tag

	label({ Text = BG_LABELS[name], Font = FONT_K, TextSize = 9, TextColor3 = C.White, Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 8, Parent = tag })

	local check = label({
		Text = "✓", Font = FONT_K, TextSize = 14, TextColor3 = C.White,
		AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -4, 0, 2),
		Size = UDim2.fromOffset(18, 18), ZIndex = 10, Visible = (cfg.Bg == name), Parent = frame,
	})

	local clickBtn = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 20, Parent = frame })
	clickBtn.MouseButton1Click:Connect(function() applyBackground(name) end)
	clickBtn.MouseEnter:Connect(function() tween(frame, 0.12, { BackgroundColor3 = C.Raise }) end)
	clickBtn.MouseLeave:Connect(function() paintBgButtons() end)

	local selStroke = stroke((cfg.Bg == name) and C.Accent2 or C.Line, 0, (cfg.Bg == name) and 2 or 1)
	selStroke.Parent = frame

	bgButtons[name] = { frame = frame, selStroke = selStroke, check = check }
end
paintBgButtons()

--------------------------------------------------------------------------
-- AUTO STEAL (fila nueva)
--------------------------------------------------------------------------
local autoStealRow = rowBg(388, 42)
stroke(C.Line, 0.4, 1).Parent = autoStealRow

label({
	Text = "AUTO STEAL",
	Font = FONT_B,
	TextSize = 11,
	TextColor3 = C.Sub,
	Position = UDim2.fromOffset(12, 0),
	Size = UDim2.new(1, -80, 1, 0),
	Parent = autoStealRow,
})

local autoStealSwitch = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -10, 0.5, 0),
	Size = UDim2.fromOffset(50, 24),
	BackgroundColor3 = cfg.AutoSteal and C.Accent or C.Dark,
	BackgroundTransparency = 0.2,
	Text = cfg.AutoSteal and "ON" or "OFF",
	Font = FONT_K,
	TextSize = 10,
	TextColor3 = cfg.AutoSteal and C.White or C.Dim,
	Parent = autoStealRow,
}, { corner(12) })
stroke(C.Line, 0.3, 1).Parent = autoStealSwitch

local function paintAutoSteal()
	autoStealSwitch.Text = cfg.AutoSteal and "ON" or "OFF"
	autoStealSwitch.TextColor3 = cfg.AutoSteal and C.White or C.Dim
	tween(autoStealSwitch, 0.18, { BackgroundColor3 = cfg.AutoSteal and C.Accent or C.Dark })
end

autoStealSwitch.MouseButton1Click:Connect(function()
	cfg.AutoSteal = not cfg.AutoSteal
	paintAutoSteal()
	if cfg.AutoSteal then
		startAutoSteal()
	else
		stopAutoSteal()
	end
	save()
end)

-- CFRAME WALK
local walkRow = rowBg(438, 106)
stroke(C.Line, 0.4, 1).Parent = walkRow
label({ Text = "CFRAME WALK", Font = FONT_B, TextSize = 11, TextColor3 = C.Sub, Position = UDim2.fromOffset(12, 8), Size = UDim2.new(1, -24, 0, 14), Parent = walkRow })

label({ Text = "Studs", Font = FONT_B, TextSize = 10, TextColor3 = C.Dim, Position = UDim2.fromOffset(12, 30), Size = UDim2.fromOffset(36, 24), Parent = walkRow })
local studsInput = new("TextBox", {
	Position = UDim2.fromOffset(52, 28),
	Size = UDim2.fromOffset(60, 26),
	BackgroundColor3 = C.Dark,
	BackgroundTransparency = 0.3,
	BorderSizePixel = 0,
	Text = tostring(cfg.WalkStuds),
	Font = FONT_K,
	TextSize = 10,
	TextColor3 = C.White,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = walkRow,
}, { corner(6) })
stroke(C.LineHi, 0.4).Parent = studsInput

label({ Text = "Delay", Font = FONT_B, TextSize = 10, TextColor3 = C.Dim, Position = UDim2.fromOffset(124, 30), Size = UDim2.fromOffset(36, 24), Parent = walkRow })
local delayInput = new("TextBox", {
	Position = UDim2.fromOffset(164, 28),
	Size = UDim2.fromOffset(60, 26),
	BackgroundColor3 = C.Dark,
	BackgroundTransparency = 0.3,
	BorderSizePixel = 0,
	Text = tostring(cfg.WalkDelay),
	Font = FONT_K,
	TextSize = 10,
	TextColor3 = C.White,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = walkRow,
}, { corner(6) })
stroke(C.LineHi, 0.4).Parent = delayInput

local walkBtn = new("TextButton", {
	Position = UDim2.fromOffset(12, 62),
	Size = UDim2.new(1, -24, 0, 36),
	BackgroundColor3 = C.Raise2,
	BackgroundTransparency = 0.3,
	AutoButtonColor = false,
	Font = FONT_K,
	TextSize = 11,
	TextColor3 = C.White,
	Text = "START WALK",
	Parent = walkRow,
}, { corner(8) })
local walkBtnStroke = stroke(C.LineHi, 0.2, 1.2)
walkBtnStroke.Parent = walkBtn
walkBtn.MouseEnter:Connect(function() tween(walkBtn, 0.1, { BackgroundColor3 = C.Accent }) end)
walkBtn.MouseLeave:Connect(function() if not walking then tween(walkBtn, 0.1, { BackgroundColor3 = C.Raise2 }) end end)

local walkThread = nil

local function paintWalk()
	if walking then
		walkBtn.Text = "STOP WALK"
		walkBtn.BackgroundColor3 = C.Accent
		tween(walkBtnStroke, 0.2, { Color = C.Accent2 })
	else
		walkBtn.Text = "START WALK"
		walkBtn.BackgroundColor3 = C.Raise2
		tween(walkBtnStroke, 0.2, { Color = C.LineHi })
	end
end

local function updateWalkSettings()
	local s = tonumber(studsInput.Text)
	if s then cfg.WalkStuds = math.clamp(math.floor(s), 1, 500) end
	local d = tonumber(delayInput.Text)
	if d then cfg.WalkDelay = math.clamp(d, 0.01, 2) end
	studsInput.Text = tostring(cfg.WalkStuds)
	delayInput.Text = tostring(cfg.WalkDelay)
	save()
end
studsInput.FocusLost:Connect(updateWalkSettings)
delayInput.FocusLost:Connect(updateWalkSettings)

walkBtn.MouseButton1Click:Connect(function()
	walking = not walking
	if walking then
		paintWalk()
		local studs = math.clamp(math.floor(tonumber(studsInput.Text) or 8), 1, 500)
		local delay = math.clamp(tonumber(delayInput.Text) or 0.1, 0.01, 2)
		walkThread = task.spawn(function()
			while walking do
				local char = player.Character
				local hrp  = char and char:FindFirstChild("HumanoidRootPart")
				local hum  = char and char:FindFirstChildOfClass("Humanoid")
				if hrp and hum then
					local dir = hum.MoveDirection
					if dir.Magnitude > 0.1 then
						pcall(function() hrp.CFrame = hrp.CFrame + dir * studs end)
					end
				end
				task.wait(delay)
			end
		end)
	else
		paintWalk()
		if walkThread then
			pcall(task.cancel, walkThread)
			walkThread = nil
		end
	end
end)

-- LOCK
local lockRow = rowBg(550, 42)
stroke(C.Line, 0.4, 1).Parent = lockRow
label({ Text = "LOCK POSITION", Font = FONT_B, TextSize = 11, TextColor3 = C.Sub, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -80, 1, 0), Parent = lockRow })

local lockSwitch = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -10, 0.5, 0),
	Size = UDim2.fromOffset(50, 24),
	BackgroundColor3 = cfg.Locked and C.Accent or C.Dark,
	BackgroundTransparency = 0.2,
	Text = cfg.Locked and "ON" or "OFF",
	Font = FONT_K,
	TextSize = 10,
	TextColor3 = cfg.Locked and C.White or C.Dim,
	Parent = lockRow,
}, { corner(12) })
stroke(C.Line, 0.3, 1).Parent = lockSwitch

lockSwitch.MouseButton1Click:Connect(function()
	cfg.Locked = not cfg.Locked
	lockSwitch.Text = cfg.Locked and "ON" or "OFF"
	lockSwitch.TextColor3 = cfg.Locked and C.White or C.Dim
	tween(lockSwitch, 0.18, { BackgroundColor3 = cfg.Locked and C.Accent or C.Dark })
	save()
end)

-- Footer
local footer = label({
	Text = "v1.0 · NINE",
	Font = FONT,
	TextSize = 9,
	TextColor3 = C.Dim,
	AnchorPoint = Vector2.new(0, 1),
	Position = UDim2.new(0, 16, 1, -12),
	Size = UDim2.new(0, 100, 0, 12),
	ZIndex = 5,
	Parent = cfgCard,
})

local resetBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -12, 1, -8),
	Size = UDim2.fromOffset(80, 26),
	BackgroundColor3 = C.Raise,
	BackgroundTransparency = 0.3,
	AutoButtonColor = false,
	Font = FONT_B,
	TextSize = 10,
	TextColor3 = C.Dim,
	Text = "RESET POS",
	ZIndex = 5,
	Parent = cfgCard,
}, { corner(6) })
stroke(C.Line, 0.4, 1).Parent = resetBtn
resetBtn.MouseEnter:Connect(function() tween(resetBtn, 0.1, { TextColor3 = C.White, BackgroundColor3 = C.Raise2 }) end)
resetBtn.MouseLeave:Connect(function() tween(resetBtn, 0.1, { TextColor3 = C.Dim, BackgroundColor3 = C.Raise }) end)

resetBtn.MouseButton1Click:Connect(function()
	card.Position = UDim2.new(0.5, 0, 0, 18)
	cfg.CardPos = packPos(card.Position)
	clampCard()
	save()
end)

--------------------------------------------------------------------------
-- Acciones compartidas
--------------------------------------------------------------------------
local function changeMenuSize(delta)
	cfg.SizeScale = math.clamp((cfg.SizeScale or 1) + delta, 0.5, 2.5)
	applySizeScale()
	clampCard()
	cfg.CardPos = packPos(card.Position)
	save()
end
local function changeConfigSize(delta)
	cfg.CfgScale = math.clamp((cfg.CfgScale or 1) + delta, 0.6, 1.4)
	updateCfgLayout()
	clampCfgCard()
	cfg.CfgPos = packPos(cfgCard.Position)
	save()
end
local function clampIntensity(v)
	v = tonumber(v)
	if not v then return cfg.Intensity end
	return math.clamp(math.floor(v), 1, 100000)
end
local function setIntensity(v)
	cfg.Intensity = clampIntensity(v)
	intBox.Text = tostring(cfg.Intensity)
	qPowerVal.Text = tostring(cfg.Intensity)
	save()
end

menuSizeMinus.MouseButton1Click:Connect(function() changeMenuSize(-0.1) end)
menuSizePlus.MouseButton1Click:Connect(function() changeMenuSize(0.1) end)
configSizeMinus.MouseButton1Click:Connect(function() changeConfigSize(-0.1) end)
configSizePlus.MouseButton1Click:Connect(function() changeConfigSize(0.1) end)
powerMinus.MouseButton1Click:Connect(function() setIntensity(cfg.Intensity - 500) end)
powerPlus.MouseButton1Click:Connect(function() setIntensity(cfg.Intensity + 500) end)
intBox.FocusLost:Connect(function() setIntensity(intBox.Text) end)
qPowerMinus.MouseButton1Click:Connect(function() setIntensity(cfg.Intensity - 500) end)
qPowerPlus.MouseButton1Click:Connect(function() setIntensity(cfg.Intensity + 500) end)

--------------------------------------------------------------------------
-- Drag config
--------------------------------------------------------------------------
local cfgDrag = new("TextButton", {
	Position = UDim2.fromOffset(0, 0),
	Size = UDim2.new(1, -80, 0, 50),
	BackgroundTransparency = 1,
	Text = "",
	AutoButtonColor = false,
	Active = true,
	Selectable = false,
	ZIndex = 8,
	Parent = cfgCard,
})

do
	local dragging = false
	local dragInput = nil
	local startInputPosition = nil
	local startCardPosition = nil

	local function beginDrag(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		dragging = true
		dragInput = input
		startInputPosition = input.Position
		startCardPosition = cfgCard.Position
	end

	local function moveDrag(inputPosition)
		if not dragging then return end
		local delta = (inputPosition - startInputPosition) / math.max(cfgScale.Scale, 0.01)
		cfgCard.Position = UDim2.new(
			startCardPosition.X.Scale, startCardPosition.X.Offset + delta.X,
			startCardPosition.Y.Scale, startCardPosition.Y.Offset + delta.Y
		)
		clampCfgCard()
	end

	local function finishDrag()
		if not dragging then return end
		dragging = false
		dragInput = nil
		cfg.CfgPos = packPos(cfgCard.Position)
		save()
	end

	cfgDrag.InputBegan:Connect(beginDrag)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then moveDrag(input.Position) end
	end)
	UserInputService.TouchMoved:Connect(function(input)
		if dragging and dragInput == input then moveDrag(input.Position) end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input == dragInput) then finishDrag() end
	end)
end

--------------------------------------------------------------------------
-- Colapsar / Expandir config
--------------------------------------------------------------------------
local cfgBodyList = {
	keyRow, powerRow, menuSizeRow, configSizeRow, bgRow, autoStealRow,
	walkRow, lockRow, resetBtn, footer, cfgDivider, cfgSubtitle
}

local function setCfgCollapsed(collapsed)
	cfg.CfgCollapsed = collapsed

	if collapsed then
		headMinus.Visible = false
		headPlus.Visible = true
		headPlus.Position = UDim2.new(1, -10, 0, 9)
		for _, v in ipairs(cfgBodyList) do v.Visible = false end
		cfgCard.Size = UDim2.fromOffset(CFG_W_MINI, CFG_H_MINI)
		cfgTitle.Text = "NINE PACKET LAGGER"
		cfgTitle.TextSize = 12
		cfgTitle.Position = UDim2.fromOffset(12, 15)
	else
		headMinus.Visible = true
		headPlus.Visible = false
		for _, v in ipairs(cfgBodyList) do v.Visible = true end
		cfgCard.Size = UDim2.fromOffset(CFG_W_FULL, CFG_H_FULL)
		cfgTitle.Text = "AJUSTES"
		cfgTitle.TextSize = 16
		cfgTitle.Position = UDim2.fromOffset(16, 12)
	end

	updateCfgLayout()
	clampCfgCard()
	cfg.CfgPos = packPos(cfgCard.Position)
	save()
end

headMinus.MouseButton1Click:Connect(function() setCfgCollapsed(true) end)
headPlus.MouseButton1Click:Connect(function() setCfgCollapsed(false) end)

--------------------------------------------------------------------------
-- Abrir / Cerrar config
--------------------------------------------------------------------------
local function openConfig()
	cfgGui.Enabled = true
	setCfgCollapsed(cfg.CfgCollapsed or false)
	updateCfgLayout()
	clampCfgCard()
	local targetScale = cfgScale.Scale
	cfgScale.Scale = targetScale * 0.85
	tween(cfgScale, 0.22, { Scale = targetScale }, Enum.EasingStyle.Back)
end

local function closeConfig()
	cfgGui.Enabled = false
end

gearBtn.MouseButton1Click:Connect(function()
	if cfgGui.Enabled then closeConfig() else openConfig() end
end)

--------------------------------------------------------------------------
-- Lagging Logic
--------------------------------------------------------------------------
local Event
do
	local ok, net = pcall(function()
		local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
		return pkgs and pkgs:WaitForChild("Net", 5)
	end)
	if ok and net then
		local kids = net:GetChildren()
		Event = kids[6]
	end
end

local lagging = false
local lagThread

local function startLagging()
	if lagging then return end
	if not Event then return end
	lagging = true
	local intensity = math.clamp(math.floor(tonumber(cfg.Intensity) or 10000), 1, 100000)
	local payload = table.create(intensity, function() end)
	lagThread = task.spawn(function()
		while lagging do
			for _ = 1, 3 do pcall(function() Event:FireServer(payload) end) end
			task.wait(0.01)
		end
	end)
end

local function stopLagging()
	if not lagging then return end
	lagging = false
	if lagThread then
		pcall(task.cancel, lagThread)
		lagThread = nil
	end
end

--------------------------------------------------------------------------
-- Render
--------------------------------------------------------------------------
local pulseTweens = {}
local function stopPulse()
	for _, t in ipairs(pulseTweens) do t:Cancel() end
	pulseTweens = {}
end

local function render(instant)
	local t = instant and 0 or 0.32
	stopPulse()

	if active then
		tween(wash, t, { Size = UDim2.fromScale(1, 1) }, Enum.EasingStyle.Quint)
		tween(btnStroke, t, { Color = C.Accent2, Transparency = 0.05 })
		tween(stateText, t, { TextColor3 = C.White })
		stateText.Text = "DISABLE"
		sweep.Visible = true
		sweep.Position = UDim2.new(0, -70, 0, 0)

		local loop = TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1)
		local sweepTw = TweenService:Create(sweep, loop, { Position = UDim2.new(1, 0, 0, 0) })
		sweepTw:Play()
		table.insert(pulseTweens, sweepTw)
	else
		tween(wash, t, { Size = UDim2.fromScale(0, 1) }, Enum.EasingStyle.Quint)
		tween(btnStroke, t, { Color = C.Line, Transparency = 0.2 })
		tween(stateText, t, { TextColor3 = C.White })
		stateText.Text = "ENABLE"
		subText.Text = ""
		sweep.Visible = false
	end
end

setActive = function(v)
	v = v and true or false
	if v == active then return end
	active = v
	activeSince = os.clock()
	render(false)
	if v then startLagging() else stopLagging() end

	btnScale.Scale = 0.93
	tween(btnScale, 0.32, { Scale = 1 }, Enum.EasingStyle.Back)

	for _, fn in ipairs(hooks) do task.spawn(fn, active) end
end

btn.MouseButton1Down:Connect(function() tween(btnScale, 0.07, { Scale = 0.95 }) end)
btn.MouseButton1Up:Connect(function() tween(btnScale, 0.22, { Scale = 1 }, Enum.EasingStyle.Back) end)
btn.MouseEnter:Connect(function() if not active then tween(btnStroke, 0.14, { Color = C.LineHi }) end end)
btn.MouseLeave:Connect(function()
	tween(btnScale, 0.18, { Scale = 1 })
	if not active then tween(btnStroke, 0.18, { Color = C.Line }) end
end)
btn.MouseButton1Click:Connect(function() setActive(not active) end)

-- Timer
do
	local acc = 0
	RunService.Heartbeat:Connect(function(dt)
		if not active then return end
		acc += dt
		if acc < 0.25 then return end
		acc = 0
		local s = math.floor(os.clock() - activeSince)
		subText.Text = string.format("%02d:%02d", s // 60, s % 60)
	end)
end

--------------------------------------------------------------------------
-- Keybind
--------------------------------------------------------------------------
cap.MouseButton1Down:Connect(function() tween(capScale, 0.07, { Scale = 0.93 }) end)
cap.MouseButton1Up:Connect(function() tween(capScale, 0.22, { Scale = 1 }, Enum.EasingStyle.Back) end)

local function beginKeybindCapture()
	listening = true
	capText.Text = "..."
	capText.TextColor3 = C.Dim
	tween(capStroke, 0.18, { Color = C.White })
end
cap.Activated:Connect(beginKeybindCapture)

UserInputService.InputBegan:Connect(function(input, processed)
	if not isBindableInput(input) then return end

	if listening then
		listening = false
		local cancelled = input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.ButtonB
		if not cancelled then
			cfg.Key = input.KeyCode.Name
			save()
		end
		paintKey()
		return
	end

	if processed then return end
	if input.KeyCode.Name == cfg.Key then
		setActive(not active)
		capScale.Scale = 0.9
		tween(capScale, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)
	end
end)

--------------------------------------------------------------------------
-- API pública
--------------------------------------------------------------------------
_G.NinePacketLagger = {
	On = function(fn) table.insert(hooks, fn) end,
	Get = function() return active end,
	Set = function(v) setActive(v) end,
	Key = function() return cfg.Key end,
	Walk = function() return walking end,
	SetWalk = function(v) if v ~= walking then walkBtn.MouseButton1Click:Fire() end end,
	OpenConfig = openConfig,
	CloseConfig = closeConfig,
	OpenQuick = function() setQuickOpen(true) end,
	CloseQuick = function() setQuickOpen(false) end,
	SetSize = function(s) cfg.SizeScale = math.clamp(s, 0.5, 2.5); applySizeScale(); clampCard(); cfg.CardPos = packPos(card.Position); save() end,
	SetCfgSize = function(s) cfg.CfgScale = math.clamp(s, 0.6, 1.4); updateCfgLayout(); clampCfgCard(); cfg.CfgPos = packPos(cfgCard.Position); save() end,
	SetBackground = function(name) if BG_IMAGES[name] then applyBackground(name) end end,
	SetAutoSteal = function(v)
		cfg.AutoSteal = v and true or false
		paintAutoSteal()
		if cfg.AutoSteal then startAutoSteal() else stopAutoSteal() end
		save()
	end,
}

--------------------------------------------------------------------------
-- Start
--------------------------------------------------------------------------
paintWalk()
render(true)
applySizeScale()
updateCfgLayout()
clampCard()
clampCfgCard()
setCfgCollapsed(cfg.CfgCollapsed)
setQuickOpen(cfg.QuickOpen)

-- Si estaba activado en la última sesión, lo arrancamos
if cfg.AutoSteal then
	startAutoSteal()
end

save()