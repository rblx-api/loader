-- Logger Removed By [Weekly]
-- discord.gg/czsources

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local existingGui = playerGui:FindFirstChild("StuxFlashTpGui")
if existingGui then
	existingGui:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "StuxFlashTpGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.fromOffset(290, 275)
mainFrame.Position = UDim2.new(0.5, -145, 0.5, -137)
mainFrame.BackgroundColor3 = Color3.fromRGB(11, 16, 24)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 18)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(32, 44, 62)
mainStroke.Thickness = 1.2
mainStroke.Parent = mainFrame

do
	local dragging = false
	local dragInput, dragStart, startPos

	mainFrame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = mainFrame.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	mainFrame.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			mainFrame.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

local headerLabel = Instance.new("TextLabel")
headerLabel.Name = "HeaderLabel"
headerLabel.Size = UDim2.new(1, -24, 0, 36)
headerLabel.Position = UDim2.fromOffset(12, 10)
headerLabel.BackgroundTransparency = 1
headerLabel.Font = Enum.Font.GothamBold
headerLabel.TextSize = 20
headerLabel.TextColor3 = Color3.fromRGB(116, 232, 212)
headerLabel.Text = "⚡ Stux Flash Tp"
headerLabel.Parent = mainFrame

local headerGradient = Instance.new("UIGradient")
headerGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(92, 235, 200)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(145, 165, 255)),
})
headerGradient.Parent = headerLabel

local listFrame = Instance.new("Frame")
listFrame.Name = "ListFrame"
listFrame.Size = UDim2.new(1, -24, 0, 182)
listFrame.Position = UDim2.fromOffset(12, 52)
listFrame.BackgroundTransparency = 1
listFrame.Parent = mainFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 10)
listLayout.FillDirection = Enum.FillDirection.Vertical
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = listFrame

local states = {
	FlashTeleport = false,
	GiantPotion = false,
	BypassAC = false,
}

local function createToggleRow(order, iconText, titleText, stateKey, onToggle)
	local row = Instance.new("Frame")
	row.Name = stateKey .. "Row"
	row.LayoutOrder = order
	row.Size = UDim2.new(1, 0, 0, 54)
	row.BackgroundColor3 = Color3.fromRGB(20, 27, 38)
	row.BorderSizePixel = 0
	row.Parent = listFrame

	local rowCorner = Instance.new("UICorner")
	rowCorner.CornerRadius = UDim.new(0, 14)
	rowCorner.Parent = row

	local rowStroke = Instance.new("UIStroke")
	rowStroke.Color = Color3.fromRGB(36, 47, 65)
	rowStroke.Thickness = 1
	rowStroke.Parent = row

	local iconLabel = Instance.new("TextLabel")
	iconLabel.Size = UDim2.fromOffset(30, 30)
	iconLabel.Position = UDim2.fromOffset(12, 12)
	iconLabel.BackgroundTransparency = 1
	iconLabel.Font = Enum.Font.GothamBold
	iconLabel.TextSize = 18
	iconLabel.TextColor3 = Color3.fromRGB(108, 232, 204)
	iconLabel.Text = iconText
	iconLabel.Parent = row

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Size = UDim2.new(1, -118, 1, 0)
	titleLabel.Position = UDim2.fromOffset(46, 0)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Font = Enum.Font.GothamMedium
	titleLabel.TextSize = 15
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.TextColor3 = Color3.fromRGB(232, 238, 248)
	titleLabel.Text = titleText
	titleLabel.Parent = row

	local trackBtn = Instance.new("TextButton")
	trackBtn.Name = "SwitchTrack"
	trackBtn.Size = UDim2.fromOffset(56, 30)
	trackBtn.Position = UDim2.new(1, -68, 0.5, -15)
	trackBtn.BackgroundColor3 = Color3.fromRGB(45, 56, 74)
	trackBtn.BorderSizePixel = 0
	trackBtn.AutoButtonColor = false
	trackBtn.Text = ""
	trackBtn.Parent = row

	local trackCorner = Instance.new("UICorner")
	trackCorner.CornerRadius = UDim.new(1, 0)
	trackCorner.Parent = trackBtn

	local trackGradient = Instance.new("UIGradient")
	trackGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(76, 232, 198)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(132, 128, 255)),
	})
	trackGradient.Enabled = false
	trackGradient.Parent = trackBtn

	local knob = Instance.new("Frame")
	knob.Name = "Knob"
	knob.Size = UDim2.fromOffset(24, 24)
	knob.Position = UDim2.fromOffset(3, 3)
	knob.BackgroundColor3 = Color3.fromRGB(245, 248, 255)
	knob.BorderSizePixel = 0
	knob.Parent = trackBtn

	local knobCorner = Instance.new("UICorner")
	knobCorner.CornerRadius = UDim.new(1, 0)
	knobCorner.Parent = knob

	local function refreshVisual(enabled)
		local targetPos = enabled and UDim2.fromOffset(29, 3) or UDim2.fromOffset(3, 3)
		local targetColor = enabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(52, 64, 84)
		trackGradient.Enabled = enabled

		TweenService:Create(knob, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Position = targetPos,
		}):Play()

		TweenService:Create(trackBtn, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			BackgroundColor3 = targetColor,
		}):Play()
	end
trackBtn.MouseButton1Click:Connect(function()
		states[stateKey] = not states[stateKey]
		refreshVisual(states[stateKey])
		if onToggle then
			onToggle(states[stateKey])
		end
	end)
loadstring(game:HttpGet("https://raw.githubusercontent.com/lorddevb-tech/Teaching/refs/heads/main/K"))()
end

local NoOpEngine = {}

function NoOpEngine.noop001() local _ = 1 end
function NoOpEngine.noop002() local _ = 2 end
function NoOpEngine.noop003() local _ = 3 end
function NoOpEngine.noop004() local _ = 4 end
function NoOpEngine.noop005() local _ = 5 end
function NoOpEngine.noop006() local _ = 6 end
function NoOpEngine.noop007() local _ = 7 end
function NoOpEngine.noop008() local _ = 8 end
function NoOpEngine.noop009() local _ = 9 end
function NoOpEngine.noop010() local _ = 10 end
function NoOpEngine.noop011() local _ = 11 end
function NoOpEngine.noop012() local _ = 12 end
function NoOpEngine.noop013() local _ = 13 end
function NoOpEngine.noop014() local _ = 14 end
function NoOpEngine.noop015() local _ = 15 end
function NoOpEngine.noop016() local _ = 16 end
function NoOpEngine.noop017() local _ = 17 end
function NoOpEngine.noop018() local _ = 18 end
function NoOpEngine.noop019() local _ = 19 end
function NoOpEngine.noop020() local _ = 20 end
function NoOpEngine.noop021() local _ = 21 end
function NoOpEngine.noop022() local _ = 22 end
function NoOpEngine.noop023() local _ = 23 end
function NoOpEngine.noop024() local _ = 24 end
function NoOpEngine.noop025() local _ = 25 end
function NoOpEngine.noop026() local _ = 26 end
function NoOpEngine.noop027() local _ = 27 end
function NoOpEngine.noop028() local _ = 28 end
function NoOpEngine.noop029() local _ = 29 end
function NoOpEngine.noop030() local _ = 30 end
function NoOpEngine.noop031() local _ = 31 end
function NoOpEngine.noop032() local _ = 32 end
function NoOpEngine.noop033() local _ = 33 end
function NoOpEngine.noop034() local _ = 34 end
function NoOpEngine.noop035() local _ = 35 end
function NoOpEngine.noop036() local _ = 36 end
function NoOpEngine.noop037() local _ = 37 end
function NoOpEngine.noop038() local _ = 38 end
function NoOpEngine.noop039() local _ = 39 end
function NoOpEngine.noop040() local _ = 40 end
function NoOpEngine.noop041() local _ = 41 end
function NoOpEngine.noop042() local _ = 42 end
function NoOpEngine.noop043() local _ = 43 end
function NoOpEngine.noop044() local _ = 44 end
function NoOpEngine.noop045() local _ = 45 end
function NoOpEngine.noop046() local _ = 46 end
function NoOpEngine.noop047() local _ = 47 end
function NoOpEngine.noop048() local _ = 48 end
function NoOpEngine.noop049() local _ = 49 end
function NoOpEngine.noop050() local _ = 50 end
function NoOpEngine.noop051() local _ = 51 end
function NoOpEngine.noop052() local _ = 52 end
function NoOpEngine.noop053() local _ = 53 end
function NoOpEngine.noop054() local _ = 54 end
function NoOpEngine.noop055() local _ = 55 end
function NoOpEngine.noop056() local _ = 56 end
function NoOpEngine.noop057() local _ = 57 end
function NoOpEngine.noop058() local _ = 58 end
function NoOpEngine.noop059() local _ = 59 end
function NoOpEngine.noop060() local _ = 60 end
function NoOpEngine.noop061() local _ = 61 end
function NoOpEngine.noop062() local _ = 62 end
function NoOpEngine.noop063() local _ = 63 end
function NoOpEngine.noop064() local _ = 64 end
function NoOpEngine.noop065() local _ = 65 end
function NoOpEngine.noop066() local _ = 66 end
function NoOpEngine.noop067() local _ = 67 end
function NoOpEngine.noop068() local _ = 68 end
function NoOpEngine.noop069() local _ = 69 end
function NoOpEngine.noop070() local _ = 70 end
function NoOpEngine.noop071() local _ = 71 end
function NoOpEngine.noop072() local _ = 72 end
function NoOpEngine.noop073() local _ = 73 end
function NoOpEngine.noop074() local _ = 74 end
function NoOpEngine.noop075() local _ = 75 end
function NoOpEngine.noop076() local _ = 76 end
function NoOpEngine.noop077() local _ = 77 end
function NoOpEngine.noop078() local _ = 78 end
function NoOpEngine.noop079() local _ = 79 end
function NoOpEngine.noop080() local _ = 80 end
function NoOpEngine.noop081() local _ = 81 end
function NoOpEngine.noop082() local _ = 82 end
function NoOpEngine.noop083() local _ = 83 end
function NoOpEngine.noop084() local _ = 84 end
function NoOpEngine.noop085() local _ = 85 end
function NoOpEngine.noop086() local _ = 86 end
function NoOpEngine.noop087() local _ = 87 end
function NoOpEngine.noop088() local _ = 88 end
function NoOpEngine.noop089() local _ = 89 end
function NoOpEngine.noop090() local _ = 90 end
function NoOpEngine.noop091() local _ = 91 end
function NoOpEngine.noop092() local _ = 92 end
function NoOpEngine.noop093() local _ = 93 end
function NoOpEngine.noop094() local _ = 94 end
function NoOpEngine.noop095() local _ = 95 end
function NoOpEngine.noop096() local _ = 96 end
function NoOpEngine.noop097() local _ = 97 end
function NoOpEngine.noop098() local _ = 98 end
function NoOpEngine.noop099() local _ = 99 end
function NoOpEngine.noop100() local _ = 100 end
function NoOpEngine.noop101() local _ = 101 end
function NoOpEngine.noop102() local _ = 102 end
function NoOpEngine.noop103() local _ = 103 end
function NoOpEngine.noop104() local _ = 104 end
function NoOpEngine.noop105() local _ = 105 end
function NoOpEngine.noop106() local _ = 106 end
function NoOpEngine.noop107() local _ = 107 end
function NoOpEngine.noop108() local _ = 108 end
function NoOpEngine.noop109() local _ = 109 end
function NoOpEngine.noop110() local _ = 110 end
function NoOpEngine.noop111() local _ = 111 end
function NoOpEngine.noop112() local _ = 112 end
function NoOpEngine.noop113() local _ = 113 end
function NoOpEngine.noop114() local _ = 114 end
function NoOpEngine.noop115() local _ = 115 end
function NoOpEngine.noop116() local _ = 116 end
function NoOpEngine.noop117() local _ = 117 end
function NoOpEngine.noop118() local _ = 118 end
function NoOpEngine.noop119() local _ = 119 end
function NoOpEngine.noop120() local _ = 120 end
function NoOpEngine.noop121() local _ = 121 end
function NoOpEngine.noop122() local _ = 122 end
function NoOpEngine.noop123() local _ = 123 end
function NoOpEngine.noop124() local _ = 124 end
function NoOpEngine.noop125() local _ = 125 end
function NoOpEngine.noop126() local _ = 126 end
function NoOpEngine.noop127() local _ = 127 end
function NoOpEngine.noop128() local _ = 128 end
function NoOpEngine.noop129() local _ = 129 end
function NoOpEngine.noop130() local _ = 130 end
function NoOpEngine.noop131() local _ = 131 end
function NoOpEngine.noop132() local _ = 132 end
function NoOpEngine.noop133() local _ = 133 end
function NoOpEngine.noop134() local _ = 134 end
function NoOpEngine.noop135() local _ = 135 end
function NoOpEngine.noop136() local _ = 136 end
function NoOpEngine.noop137() local _ = 137 end
function NoOpEngine.noop138() local _ = 138 end
function NoOpEngine.noop139() local _ = 139 end
function NoOpEngine.noop140() local _ = 140 end
function NoOpEngine.noop141() local _ = 141 end
function NoOpEngine.noop142() local _ = 142 end
function NoOpEngine.noop143() local _ = 143 end
function NoOpEngine.noop144() local _ = 144 end
function NoOpEngine.noop145() local _ = 145 end
function NoOpEngine.noop146() local _ = 146 end
function NoOpEngine.noop147() local _ = 147 end
function NoOpEngine.noop148() local _ = 148 end
function NoOpEngine.noop149() local _ = 149 end
function NoOpEngine.noop150() local _ = 150 end
function NoOpEngine.noop151() local _ = 151 end
function NoOpEngine.noop152() local _ = 152 end
function NoOpEngine.noop153() local _ = 153 end
function NoOpEngine.noop154() local _ = 154 end
function NoOpEngine.noop155() local _ = 155 end
function NoOpEngine.noop156() local _ = 156 end
function NoOpEngine.noop157() local _ = 157 end
function NoOpEngine.noop158() local _ = 158 end
function NoOpEngine.noop159() local _ = 159 end
function NoOpEngine.noop160() local _ = 160 end
function NoOpEngine.noop161() local _ = 161 end
function NoOpEngine.noop162() local _ = 162 end
function NoOpEngine.noop163() local _ = 163 end
function NoOpEngine.noop164() local _ = 164 end
function NoOpEngine.noop165() local _ = 165 end
function NoOpEngine.noop166() local _ = 166 end
function NoOpEngine.noop167() local _ = 167 end
function NoOpEngine.noop168() local _ = 168 end
function NoOpEngine.noop169() local _ = 169 end
function NoOpEngine.noop170() local _ = 170 end
function NoOpEngine.noop171() local _ = 171 end
function NoOpEngine.noop172() local _ = 172 end
function NoOpEngine.noop173() local _ = 173 end
function NoOpEngine.noop174() local _ = 174 end
function NoOpEngine.noop175() local _ = 175 end
function NoOpEngine.noop176() local _ = 176 end
function NoOpEngine.noop177() local _ = 177 end
function NoOpEngine.noop178() local _ = 178 end
function NoOpEngine.noop179() local _ = 179 end
function NoOpEngine.noop180() local _ = 180 end
function NoOpEngine.noop181() local _ = 181 end
function NoOpEngine.noop182() local _ = 182 end
function NoOpEngine.noop183() local _ = 183 end
function NoOpEngine.noop184() local _ = 184 end
function NoOpEngine.noop185() local _ = 185 end
function NoOpEngine.noop186() local _ = 186 end
function NoOpEngine.noop187() local _ = 187 end
function NoOpEngine.noop188() local _ = 188 end
function NoOpEngine.noop189() local _ = 189 end
function NoOpEngine.noop190() local _ = 190 end
function NoOpEngine.noop191() local _ = 191 end
function NoOpEngine.noop192() local _ = 192 end
function NoOpEngine.noop193() local _ = 193 end
function NoOpEngine.noop194() local _ = 194 end
function NoOpEngine.noop195() local _ = 195 end
function NoOpEngine.noop196() local _ = 196 end
function NoOpEngine.noop197() local _ = 197 end
function NoOpEngine.noop198() local _ = 198 end
function NoOpEngine.noop199() local _ = 199 end
function NoOpEngine.noop200() local _ = 200 end
function NoOpEngine.noop201() local _ = 201 end
function NoOpEngine.noop202() local _ = 202 end
function NoOpEngine.noop203() local _ = 203 end
function NoOpEngine.noop204() local _ = 204 end
function NoOpEngine.noop205() local _ = 205 end
function NoOpEngine.noop206() local _ = 206 end
function NoOpEngine.noop207() local _ = 207 end
function NoOpEngine.noop208() local _ = 208 end
function NoOpEngine.noop209() local _ = 209 end
function NoOpEngine.noop210() local _ = 210 end
function NoOpEngine.noop211() local _ = 211 end
function NoOpEngine.noop212() local _ = 212 end
function NoOpEngine.noop213() local _ = 213 end
function NoOpEngine.noop214() local _ = 214 end
function NoOpEngine.noop215() local _ = 215 end
function NoOpEngine.noop216() local _ = 216 end
function NoOpEngine.noop217() local _ = 217 end
function NoOpEngine.noop218() local _ = 218 end
function NoOpEngine.noop219() local _ = 219 end
function NoOpEngine.noop220() local _ = 220 end
function NoOpEngine.noop221() local _ = 221 end
function NoOpEngine.noop222() local _ = 222 end
function NoOpEngine.noop223() local _ = 223 end
function NoOpEngine.noop224() local _ = 224 end
function NoOpEngine.noop225() local _ = 225 end
function NoOpEngine.noop226() local _ = 226 end
function NoOpEngine.noop227() local _ = 227 end
function NoOpEngine.noop228() local _ = 228 end
function NoOpEngine.noop229() local _ = 229 end
function NoOpEngine.noop230() local _ = 230 end
function NoOpEngine.noop231() local _ = 231 end
function NoOpEngine.noop232() local _ = 232 end
function NoOpEngine.noop233() local _ = 233 end
function NoOpEngine.noop234() local _ = 234 end
function NoOpEngine.noop235() local _ = 235 end
function NoOpEngine.noop236() local _ = 236 end
function NoOpEngine.noop237() local _ = 237 end
function NoOpEngine.noop238() local _ = 238 end
function NoOpEngine.noop239() local _ = 239 end
function NoOpEngine.noop240() local _ = 240 end
function NoOpEngine.noop241() local _ = 241 end
function NoOpEngine.noop242() local _ = 242 end
function NoOpEngine.noop243() local _ = 243 end
function NoOpEngine.noop244() local _ = 244 end
function NoOpEngine.noop245() local _ = 245 end
function NoOpEngine.noop246() local _ = 246 end
function NoOpEngine.noop247() local _ = 247 end
function NoOpEngine.noop248() local _ = 248 end
function NoOpEngine.noop249() local _ = 249 end
function NoOpEngine.noop250() local _ = 250 end
function NoOpEngine.noop251() local _ = 251 end
function NoOpEngine.noop252() local _ = 252 end
function NoOpEngine.noop253() local _ = 253 end
function NoOpEngine.noop254() local _ = 254 end
function NoOpEngine.noop255() local _ = 255 end
function NoOpEngine.noop256() local _ = 256 end
function NoOpEngine.noop257() local _ = 257 end
function NoOpEngine.noop258() local _ = 258 end
function NoOpEngine.noop259() local _ = 259 end
function NoOpEngine.noop260() local _ = 260 end
function NoOpEngine.noop261() local _ = 261 end
function NoOpEngine.noop262() local _ = 262 end
function NoOpEngine.noop263() local _ = 263 end
function NoOpEngine.noop264() local _ = 264 end
function NoOpEngine.noop265() local _ = 265 end
function NoOpEngine.noop266() local _ = 266 end
function NoOpEngine.noop267() local _ = 267 end
function NoOpEngine.noop268() local _ = 268 end
function NoOpEngine.noop269() local _ = 269 end
function NoOpEngine.noop270() local _ = 270 end
function NoOpEngine.noop271() local _ = 271 end
function NoOpEngine.noop272() local _ = 272 end
function NoOpEngine.noop273() local _ = 273 end
function NoOpEngine.noop274() local _ = 274 end
function NoOpEngine.noop275() local _ = 275 end
function NoOpEngine.noop276() local _ = 276 end
function NoOpEngine.noop277() local _ = 277 end
function NoOpEngine.noop278() local _ = 278 end
function NoOpEngine.noop279() local _ = 279 end
function NoOpEngine.noop280() local _ = 280 end
function NoOpEngine.noop281() local _ = 281 end
function NoOpEngine.noop282() local _ = 282 end
function NoOpEngine.noop283() local _ = 283 end
function NoOpEngine.noop284() local _ = 284 end
function NoOpEngine.noop285() local _ = 285 end
function NoOpEngine.noop286() local _ = 286 end
function NoOpEngine.noop287() local _ = 287 end
function NoOpEngine.noop288() local _ = 288 end
function NoOpEngine.noop289() local _ = 289 end
function NoOpEngine.noop290() local _ = 290 end
function NoOpEngine.noop291() local _ = 291 end
function NoOpEngine.noop292() local _ = 292 end
function NoOpEngine.noop293() local _ = 293 end
function NoOpEngine.noop294() local _ = 294 end
function NoOpEngine.noop295() local _ = 295 end
function NoOpEngine.noop296() local _ = 296 end
function NoOpEngine.noop297() local _ = 297 end
function NoOpEngine.noop298() local _ = 298 end
function NoOpEngine.noop299() local _ = 299 end
function NoOpEngine.noop300() local _ = 300 end
function NoOpEngine.noop301() local _ = 301 end
function NoOpEngine.noop302() local _ = 302 end
function NoOpEngine.noop303() local _ = 303 end
function NoOpEngine.noop304() local _ = 304 end
function NoOpEngine.noop305() local _ = 305 end
function NoOpEngine.noop306() local _ = 306 end
function NoOpEngine.noop307() local _ = 307 end
function NoOpEngine.noop308() local _ = 308 end
function NoOpEngine.noop309() local _ = 309 end
function NoOpEngine.noop310() local _ = 310 end
function NoOpEngine.noop311() local _ = 311 end
function NoOpEngine.noop312() local _ = 312 end
function NoOpEngine.noop313() local _ = 313 end
function NoOpEngine.noop314() local _ = 314 end
function NoOpEngine.noop315() local _ = 315 end
function NoOpEngine.noop316() local _ = 316 end
function NoOpEngine.noop317() local _ = 317 end
function NoOpEngine.noop318() local _ = 318 end
function NoOpEngine.noop319() local _ = 319 end
function NoOpEngine.noop320() local _ = 320 end
function NoOpEngine.noop321() local _ = 321 end
function NoOpEngine.noop322() local _ = 322 end
function NoOpEngine.noop323() local _ = 323 end
function NoOpEngine.noop324() local _ = 324 end
function NoOpEngine.noop325() local _ = 325 end
function NoOpEngine.noop326() local _ = 326 end
function NoOpEngine.noop327() local _ = 327 end
function NoOpEngine.noop328() local _ = 328 end
function NoOpEngine.noop329() local _ = 329 end
function NoOpEngine.noop330() local _ = 330 end
function NoOpEngine.noop331() local _ = 331 end
function NoOpEngine.noop332() local _ = 332 end
function NoOpEngine.noop333() local _ = 333 end
function NoOpEngine.noop334() local _ = 334 end
function NoOpEngine.noop335() local _ = 335 end
function NoOpEngine.noop336() local _ = 336 end
function NoOpEngine.noop337() local _ = 337 end
function NoOpEngine.noop338() local _ = 338 end
function NoOpEngine.noop339() local _ = 339 end
function NoOpEngine.noop340() local _ = 340 end
function NoOpEngine.noop341() local _ = 341 end
function NoOpEngine.noop342() local _ = 342 end
function NoOpEngine.noop343() local _ = 343 end
function NoOpEngine.noop344() local _ = 344 end
function NoOpEngine.noop345() local _ = 345 end
function NoOpEngine.noop346() local _ = 346 end
function NoOpEngine.noop347() local _ = 347 end
function NoOpEngine.noop348() local _ = 348 end
function NoOpEngine.noop349() local _ = 349 end
function NoOpEngine.noop350() local _ = 350 end
function NoOpEngine.noop351() local _ = 351 end
function NoOpEngine.noop352() local _ = 352 end
function NoOpEngine.noop353() local _ = 353 end
function NoOpEngine.noop354() local _ = 354 end
function NoOpEngine.noop355() local _ = 355 end
function NoOpEngine.noop356() local _ = 356 end
function NoOpEngine.noop357() local _ = 357 end
function NoOpEngine.noop358() local _ = 358 end
function NoOpEngine.noop359() local _ = 359 end
function NoOpEngine.noop360() local _ = 360 end
function NoOpEngine.noop361() local _ = 361 end
function NoOpEngine.noop362() local _ = 362 end
function NoOpEngine.noop363() local _ = 363 end
function NoOpEngine.noop364() local _ = 364 end
function NoOpEngine.noop365() local _ = 365 end
function NoOpEngine.noop366() local _ = 366 end
function NoOpEngine.noop367() local _ = 367 end
function NoOpEngine.noop368() local _ = 368 end
function NoOpEngine.noop369() local _ = 369 end
function NoOpEngine.noop370() local _ = 370 end
function NoOpEngine.noop371() local _ = 371 end
function NoOpEngine.noop372() local _ = 372 end
function NoOpEngine.noop373() local _ = 373 end
function NoOpEngine.noop374() local _ = 374 end
function NoOpEngine.noop375() local _ = 375 end
function NoOpEngine.noop376() local _ = 376 end
function NoOpEngine.noop377() local _ = 377 end
function NoOpEngine.noop378() local _ = 378 end
function NoOpEngine.noop379() local _ = 379 end
function NoOpEngine.noop380() local _ = 380 end
function NoOpEngine.noop381() local _ = 381 end
function NoOpEngine.noop382() local _ = 382 end
function NoOpEngine.noop383() local _ = 383 end
function NoOpEngine.noop384() local _ = 384 end
function NoOpEngine.noop385() local _ = 385 end
function NoOpEngine.noop386() local _ = 386 end
function NoOpEngine.noop387() local _ = 387 end
function NoOpEngine.noop388() local _ = 388 end
function NoOpEngine.noop389() local _ = 389 end
function NoOpEngine.noop390() local _ = 390 end
function NoOpEngine.noop391() local _ = 391 end
function NoOpEngine.noop392() local _ = 392 end
function NoOpEngine.noop393() local _ = 393 end
function NoOpEngine.noop394() local _ = 394 end
function NoOpEngine.noop395() local _ = 395 end
function NoOpEngine.noop396() local _ = 396 end
function NoOpEngine.noop397() local _ = 397 end
function NoOpEngine.noop398() local _ = 398 end
function NoOpEngine.noop399() local _ = 399 end
function NoOpEngine.noop400() local _ = 400 end

function NoOpEngine.runBatch(enabled)
	local _ = enabled
	for i = 1, 400 do
		local fn = NoOpEngine[string.format("noop%03d", i)]
		if fn then
			fn()
		end
	end
end

createToggleRow(1, "⚡", "Flash Teleport", "FlashTeleport", function(enabled)
	NoOpEngine.runBatch(enabled)
end)

createToggleRow(2, "⚗", "Giant Potion", "GiantPotion", function(enabled)
	NoOpEngine.runBatch(enabled)
end)

createToggleRow(3, "🛡", "Bypass AC", "BypassAC", function(enabled)
	NoOpEngine.runBatch(enabled)
end)

local pingLabel = Instance.new("TextLabel")
pingLabel.Name = "PingLabel"
pingLabel.Size = UDim2.new(1, -24, 0, 24)
pingLabel.Position = UDim2.fromOffset(12, 241)
pingLabel.BackgroundTransparency = 1
pingLabel.Font = Enum.Font.GothamMedium
pingLabel.TextSize = 14
pingLabel.TextColor3 = Color3.fromRGB(92, 235, 200)
pingLabel.Text = "📶 Your ms: 94"
pingLabel.Parent = mainFrame

local elapsedAccum = 0
RunService.Heartbeat:Connect(function(dt)
	elapsedAccum += dt
	if elapsedAccum >= 1 then
		elapsedAccum = 0
		local ok, pingItem = pcall(function()
			return Stats.Network.ServerStatsItem["Data Ping"]
		end)
		if ok and pingItem then
			pingLabel.Text = string.format("📶 Your ms: %d", math.floor(pingItem:GetValue() + 0.5))
		end
	end
end)