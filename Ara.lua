local _mvpOk,_mvpErr=xpcall(function()
pcall(function()if type(_G.__MVPHubStopBatV3)=="function"then _G.__MVPHubStopBatV3()end end)pcall(function()if type(_G.__MVPCombatCleanup)=="function"then _G.__MVPCombatCleanup()end end)pcall(function()if _G.__MVPBatBypassState and type(_G.__MVPBatBypassState.stop)=="function"then _G.__MVPBatBypassState.stop()end end)pcall(function()if type(_G.__MVPHubStopBatBypass)=="function"then _G.__MVPHubStopBatBypass()end end)pcall(function()if type(_G.__MVPInputCleanup)=="function"then _G.__MVPInputCleanup()end end)if _G.MVPHubRunning then warn("[GARAMA] Instancia previa detectada. Se recomienda rejoin si hay comportamiento errático.")end _G.MVPHubRunning=false _G.__MVPHubMainOriginalPos=nil local Players=game:GetService("Players")local RunService=game:GetService("RunService")local UIS=game:GetService("UserInputService")local TS=game:GetService("TweenService")local Lighting=game:GetService("Lighting")local HS=game:GetService("HttpService")local ReplicatedStorage=game:GetService("ReplicatedStorage")local Workspace=game:GetService("Workspace")local LP=Players.LocalPlayer if not LP then local _lpConn _lpConn=Players.PlayerAdded:Connect(function(p)LP=p end)local _t0=tick()while not LP and tick()-_t0<15 do task.wait(0.1)end if _lpConn then _lpConn:Disconnect()end end if not LP then warn("[GARAMA] LocalPlayer no disponible en 15s. Abortando.")return end local pgui=LP:WaitForChild("PlayerGui",20)if not pgui then warn("[GARAMA] PlayerGui no cargó en 20s. Abortando.")return end local camera=Workspace.CurrentCamera local SoundService=game:GetService("SoundService")_G.MVPHubRunning=true _G.MVPHubSession=(_G.MVPHubSession or 0)+1 local _mySession=_G.MVPHubSession local _mvpChristmasAtBoot=false do local env=(type(getgenv)=="function"and getgenv())or _G local api=rawget(env,"syn")or rawget(_G,"syn")local read=env.readfile or readfile or(api and api.readfile)if type(read)=="function"then local ok,data=pcall(function()return HS:JSONDecode(read("MVPHub_"..tostring(LP.UserId)..".json"))end)if ok and type(data)=="table"then _mvpChristmasAtBoot=data.interfaceMode=="Navidad"end end if type(_G.__MVPIntroCleanup)=="function"then pcall(_G.__MVPIntroCleanup)end end do
local _introOk,_introErr=pcall(function()
-- ============================================================
-- GARAMA DUELS · INTRO "STORM" v3  (rayos al ritmo de la cancion)
-- Letras lejanas -> cada rayo las acerca -> /garama -> impacto final
-- Reloj propio (dt acumulado): no depende de os.clock ni de la cancion.
-- ============================================================
local MVPIntroSoundService=SoundService
local MVPIntroPlayer=LP
local MVPIntroRun=RunService
local MVPIntroSongs={
 {name="Skechers",url="https://file.garden/algLafWA1jk8WMfK/Skechers_spotdown.org.mp3",file="MVPHub_Intro_Skechers.mp3",start=28,bpm=100,minSize=150000},
}
local MVPIntroChoiceFile="MVPHub_intro.json"
local MVPIntroChoice=#MVPIntroSongs
local MVPIntroSound=nil
local MVPIntroPreview=nil
local MVPIntroGui=nil
local MVPIntroDone=false
local MVPIntroClosed=false
_G.__MVPIntroDone=false
_G.__MVPIntroFinished=false
_G.__MVPIntroReveal=nil
local MVPIntroRenderConnection=nil
local MVPIntroInputConnection=nil

local function readIntroChoice()
 MVPIntroChoice=#MVPIntroSongs
 if type(isfile)~="function" or type(readfile)~="function" then return end
 pcall(function()
  if isfile(MVPIntroChoiceFile) then
   local data=HS:JSONDecode(readfile(MVPIntroChoiceFile))
   local n=tonumber(data and data.selectedIntroMusic)
   if n and n>=1 and n<=#MVPIntroSongs and tonumber(data.introVersion)==2 then MVPIntroChoice=math.floor(n) end
  end
 end)
end
local function stopIntroSound()
 local s=MVPIntroSound
 MVPIntroSound=nil
 if s then pcall(function() s:Stop() s:Destroy() end) end
end
-- baja el volumen y luego destruye (la musica no se corta de golpe al abrir el hub)
local function fadeOutIntroSound(dur)
 local s=MVPIntroSound
 MVPIntroSound=nil
 if not s then return end
 task.spawn(function()
  local okv,v0=pcall(function() return s.Volume end)
  v0=(okv and type(v0)=="number") and v0 or 1
  local el=0
  while el<dur do
   local w=task.wait(.05)
   el=el+((type(w)=="number" and w>0) and w or .05)
   pcall(function() s.Volume=v0*math.max(0,1-el/dur) end)
  end
  pcall(function() s:Stop() s:Destroy() end)
 end)
end
local function stopIntroPreview()
 local s=MVPIntroPreview
 MVPIntroPreview=nil
 if s then pcall(function() s:Stop() s:Destroy() end) end
end
local function getIntroAsset(song)
 local loader=(type(getcustomasset)=="function"and getcustomasset)or(type(getsynasset)=="function"and getsynasset)
 if not loader then return nil end
 local exists=false
 if type(isfile)=="function"then pcall(function() exists=isfile(song.file) end) end
 if not exists and type(writefile)=="function"then
  local ok,data=pcall(function() return game:HttpGet(song.url) end)
  if ok and type(data)=="string"and #data>(song.minSize or 1000) then pcall(writefile,song.file,data) end
 end
 local ok,asset=pcall(loader,song.file)
 return ok and type(asset)=="string"and asset or nil
end
-- vista previa desde los ajustes (Intro Song)
_G.__MVPHubPreviewIntroSong=function(index)
 local song=MVPIntroSongs[tonumber(index)or 1]or MVPIntroSongs[1]
 task.spawn(function()
  stopIntroPreview()
  local asset=getIntroAsset(song)
  if not asset then return end
  local preview=Instance.new("Sound")
  preview.Name="MVPHubIntroSongPreview";preview.SoundId=asset;preview.Volume=1;preview.Looped=false;preview.Parent=MVPIntroSoundService
  MVPIntroPreview=preview
  local deadline=os.clock()+12
  while not preview.IsLoaded and os.clock()<deadline do task.wait(.05) end
  if preview.Parent and MVPIntroPreview==preview then
   pcall(function() preview.TimePosition=song.start or 0 end)
   pcall(function() preview:Play() end)
   task.delay(8,function() if MVPIntroPreview==preview then stopIntroPreview() end end)
  end
 end)
end

-- ---------- fin / limpieza (definidas pronto para que cualquier fallo se pueda limpiar) ----------
local function revealHub()
 if MVPIntroDone then return end
 MVPIntroDone=true
 _G.__MVPIntroDone=true
 if _G.__MVPIntroReveal then pcall(_G.__MVPIntroReveal) end
end
local function closeIntro(noReveal)
 if MVPIntroClosed then return end
 MVPIntroClosed=true
 if not noReveal then revealHub() else MVPIntroDone=true end
 if noReveal then stopIntroSound() else fadeOutIntroSound(1.2) end
 if MVPIntroRenderConnection then pcall(function() MVPIntroRenderConnection:Disconnect() end) MVPIntroRenderConnection=nil end
 if MVPIntroInputConnection then pcall(function() MVPIntroInputConnection:Disconnect() end) MVPIntroInputConnection=nil end
 if MVPIntroGui then pcall(function() MVPIntroGui:Destroy() end) MVPIntroGui=nil end
 _G.__MVPIntroFinished=true
end
_G.__MVPIntroCleanup=function() closeIntro(true) end

readIntroChoice()
local playerGui=MVPIntroPlayer:WaitForChild("PlayerGui")
local oldIntro=playerGui:FindFirstChild("MVPHubIntro")
if oldIntro then oldIntro:Destroy() end

-- ---------- utilidades ----------
local function clamp(v,a,b) if v<a then return a elseif v>b then return b end return v end
local function lerp(a,b,t) return a+(b-a)*t end
local function c3(r,g,b) return Color3.fromRGB(r,g,b) end
local function rnd(a,b) return a+math.random()*(b-a) end
local function mk(class,parent,props)
 local o=Instance.new(class)
 if props then for k,v in pairs(props) do o[k]=v end end
 o.Parent=parent
 return o
end
local function seqC(list)
 local k={}
 for i,e in ipairs(list) do k[i]=ColorSequenceKeypoint.new(e[1],e[2]) end
 return ColorSequence.new(k)
end
local function seqN(list)
 local k={}
 for i,e in ipairs(list) do k[i]=NumberSequenceKeypoint.new(e[1],e[2]) end
 return NumberSequence.new(k)
end
local WHITE=Color3.new(1,1,1)
local ELEC=c3(120,205,255)
local ELEC2=c3(70,140,255)
local PURPLE=c3(190,110,255)
local GOLD=c3(255,206,96)
local F_MAIN=Enum.Font.GothamBlack
local F_SUB=Enum.Font.GothamBold

-- paletas de las letras (degradado "cromo": brillo arriba, banda oscura al centro, reflejo abajo)
local PAL={}
PAL.gold={grad=seqC({{0,c3(255,251,222)},{.36,c3(255,224,108)},{.49,c3(214,128,22)},{.51,c3(255,208,88)},{1,c3(255,134,30)}}),
 line=c3(96,46,6),sdim=c3(62,54,88),dim=c3(122,104,150),d1=c3(172,92,12),d2=c3(98,46,8),glow=c3(255,170,50),rim=c3(255,228,150),spark=c3(255,226,130)}
PAL.ice={grad=seqC({{0,c3(255,255,255)},{.36,c3(178,234,255)},{.49,c3(48,120,234)},{.51,c3(132,210,255)},{1,c3(100,116,255)}}),
 line=c3(10,28,100),sdim=c3(40,60,120),dim=c3(88,112,184),d1=c3(32,70,178),d2=c3(12,30,104),glow=c3(80,170,255),rim=c3(200,240,255),spark=c3(196,238,255)}
PAL.subGold={grad=seqC({{0,WHITE},{1,c3(255,212,118)}}),
 line=c3(76,38,6),sdim=c3(62,54,88),dim=c3(130,112,156),glow=c3(255,170,50),rim=c3(255,228,150),spark=c3(255,226,130)}
PAL.subIce={grad=seqC({{0,WHITE},{1,c3(150,210,255)}}),
 line=c3(8,22,84),sdim=c3(40,60,120),dim=c3(96,120,190),glow=c3(80,170,255),rim=c3(200,240,255),spark=c3(196,238,255)}

-- ---------- GUI base ----------
local IG=Instance.new("ScreenGui")
IG.Name="MVPHubIntro"
IG.IgnoreGuiInset=true
-- pantalla completa real: sin recorte por notch / area segura del dispositivo
pcall(function() IG.ScreenInsets=Enum.ScreenInsets.None end)
pcall(function() IG.ClipToDeviceSafeArea=false end)
pcall(function() IG.SafeAreaCompatibility=Enum.SafeAreaCompatibility.None end)
IG.DisplayOrder=99999999
IG.ResetOnSpawn=false
IG.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
IG.Parent=playerGui
MVPIntroGui=IG

local function screenSize()
 local ok,s=pcall(function() return IG.AbsoluteSize end)
 if ok and s and s.X>50 and s.Y>50 then return s.X,s.Y end
 local cam=Workspace.CurrentCamera
 local v=cam and cam.ViewportSize
 if v and v.X>50 then return v.X,v.Y end
 return 844,390
end
local SW,SH=screenSize()
local U=clamp(SH/390,.8,3)
-- margen de sobre-escaneo: cubre esquinas/lados durante el shake y la inclinacion de "world" en cualquier resolucion
local OVER=math.max(SW,SH)*0.35+100

-- estado compartido (agrupado en una tabla para no agotar los 200 locales de Lua)
local S={T=0,breath=0,quality=2,flashV=0,skyV=0,shakeAmp=0,pulse=0,haloV=0,
 zoom=.14,zoomV=0,zoomT=.14,roll=0,rollV=0,rayI=0,raySpd=0,eqI=0,orbK=.1,orbBurst=0,ulP=0,
 segTotal=0,finalScale=1,hint=0,megaT=-10,holdT=0,vigP=0,warm=0,charge=0,flashDecay=9}

-- mundo (se sacude / se inclina / hace el zoom final)
local world=mk("Frame",IG,{Name="World",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1})
local worldScale=mk("UIScale",world,{Scale=1})
local sky=mk("Frame",world,{Name="Sky",Position=UDim2.fromOffset(-OVER,-OVER),Size=UDim2.new(1,OVER*2,1,OVER*2),BackgroundColor3=WHITE,BorderSizePixel=0,ZIndex=1})
mk("UIGradient",sky,{Rotation=90,Color=seqC({{0,c3(22,32,72)},{.5,c3(8,12,32)},{1,c3(2,3,10)}})})
local skyGlow=mk("Frame",world,{Name="SkyGlow",Position=UDim2.fromOffset(-OVER,-70),Size=UDim2.new(1,OVER*2,.8,70),BackgroundColor3=c3(110,160,255),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=2})
mk("UIGradient",skyGlow,{Rotation=90,Transparency=seqN({{0,0},{1,1}})})

-- nubes de tormenta (se iluminan con cada rayo)
local clouds={}
for i=1,6 do
 local f=mk("Frame",world,{Name="Cloud"..i,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromScale(rnd(.5,.85),rnd(.2,.3)),Position=UDim2.fromScale(0,0),BackgroundColor3=c3(16,24,54),BackgroundTransparency=.12,BorderSizePixel=0,ZIndex=3})
 mk("UICorner",f,{CornerRadius=UDim.new(1,0)})
 mk("UIGradient",f,{Rotation=90,Transparency=seqN({{0,0},{.5,.25},{1,1}})})
 clouds[i]={f=f,x=(i-1)/5*1.1-.05,y=rnd(-.03,.07),ph=rnd(0,6.28),sp=rnd(.1,.22),amp=rnd(.02,.05)}
end

-- niebla
local fogBands={}
for i=1,3 do
 local f=mk("Frame",world,{Name="Fog"..i,AnchorPoint=Vector2.new(0,.5),Size=UDim2.new(1.9,0,.36,0),Position=UDim2.new(-.45,0,.12+i*.22,0),BackgroundColor3=c3(46,66,138),BackgroundTransparency=.74,BorderSizePixel=0,ZIndex=4})
 mk("UIGradient",f,{Rotation=90,Transparency=seqN({{0,1},{.5,0},{1,1}})})
 fogBands[i]={f=f,ph=i*2.1,sp=.16+i*.06,y=.12+i*.22}
end

-- lluvia
local rainLayer=mk("Frame",world,{Name="Rain",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=5})
local rain={}
for i=1,34 do
 local f=mk("Frame",rainLayer,{Size=UDim2.fromOffset(2,rnd(14,30)),AnchorPoint=Vector2.new(.5,.5),Rotation=14,BackgroundColor3=c3(150,190,255),BackgroundTransparency=rnd(.72,.9),BorderSizePixel=0,ZIndex=1})
 rain[i]={f=f,x=math.random()*SW,y=math.random()*SH,v=rnd(700,1250)}
end

-- rayos de luz giratorios (detras de las letras)
local rayLayer=mk("Frame",world,{Name="Rays",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(SW/2,SH/2),Size=UDim2.fromOffset(2,2),BackgroundTransparency=1,ZIndex=6})
local rays={}
do
 local N=12
 local LEN=math.max(SW,SH)*2.3
 for i=1,N do
  local th=(7+((i*5)%4)*7)*U
  local f=mk("Frame",rayLayer,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(LEN,th),Rotation=(i-1)*(180/N),BackgroundColor3=(i%2==0) and c3(255,226,150) or c3(150,210,255),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1})
  mk("UIGradient",f,{Transparency=seqN({{0,1},{.5,0},{1,1}})})
  rays[i]={f=f,a=(i-1)*(180/N),sp=(i%2==0 and 1 or -.7)*rnd(5,9),vis=false}
  f.Visible=false
 end
end

-- ecualizador (reacciona a la musica)
local eqLayer=mk("Frame",world,{Name="EQ",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=7})
local eq={}
do
 local N=24
 for i=1,N do
  local f=mk("Frame",eqLayer,{AnchorPoint=Vector2.new(.5,1),Position=UDim2.fromOffset(0,0),Size=UDim2.fromOffset(8,2),BackgroundColor3=(i%2==0) and c3(120,200,255) or c3(255,210,130),BackgroundTransparency=.5,BorderSizePixel=0,ZIndex=1})
  mk("UIGradient",f,{Rotation=90,Transparency=seqN({{0,1},{1,.05}})})
  eq[i]={f=f,v=0,ph=rnd(0,6.28),sp=rnd(3,8),w=1-.55*math.abs(i-(N+1)/2)/((N-1)/2)}
 end
end

-- halo detras de las letras (muchas elipses muy tenues = brillo suave)
local haloLayer=mk("Frame",world,{Name="Halo",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=8})
local halo={}
do
 local N=14
 for i=1,N do
  local k=1.05-(i-1)*(.8/(N-1))
  local f=mk("Frame",haloLayer,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.46),Size=UDim2.fromOffset(100,50),BackgroundColor3=i>=9 and c3(255,214,150) or c3(70,120,255),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=i})
  mk("UICorner",f,{CornerRadius=UDim.new(1,0)})
  halo[i]={f=f,k=k,a=.955}
 end
end

-- lineas de velocidad (detras de las letras)
local lineLayer=mk("Frame",world,{Name="Lines",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=9})

-- ---------- letras ----------
local root=mk("Frame",world,{Name="Letters",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(700,260),BackgroundTransparency=1,ZIndex=10})
local rootScale=mk("UIScale",root,{Scale=.14})
local TextService=nil
pcall(function() TextService=game:GetService("TextService") end)
local function measure(txt,font,size,fallback)
 if TextService then
  local ok,v=pcall(function() return TextService:GetTextSize(txt,size,font,Vector2.new(2000,400)) end)
  if ok and v and v.X and v.X>2 then return v.X end
 end
 return fallback
end
local MAIN_FALLBACK={G=92,A=88,R=86,M=100,[" "]=34}
local SUB_FALLBACK={["/"]=44,g=70,a=68,r=66,m=72}
local letters={}      -- GARAMA DUELS (7 casillas, la 4 es el espacio)
local subLetters={}   -- /garama
local TRACK_MAIN,TRACK_SUB=7,22
local SUB_BASE=.42
local SUB_Y=90
local MAIN_W=560
local UL_Y=60         -- linea laser entre el titulo y el subtitulo

-- linea laser (aparece en el impacto final)
local underline=mk("Frame",root,{Name="Underline",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,0,.5,UL_Y),Size=UDim2.fromOffset(2,3),BackgroundColor3=WHITE,BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1})
mk("UIGradient",underline,{Transparency=seqN({{0,1},{.12,.05},{.88,.05},{1,1}}),Color=seqC({{0,c3(120,200,255)},{.5,WHITE},{1,c3(255,210,120)}})})
local ulGlow=mk("Frame",root,{Name="UnderlineGlow",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,0,.5,UL_Y),Size=UDim2.fromOffset(2,16),BackgroundColor3=c3(150,210,255),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1})
mk("UIGradient",ulGlow,{Transparency=seqN({{0,1},{.2,.6},{.8,.6},{1,1}})})
mk("UICorner",ulGlow,{CornerRadius=UDim.new(1,0)})

local function mkLbl(box,name,z,ch,font)
 return mk("TextLabel",box,{Name=name,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=ch,Font=font,TextSize=100,TextColor3=WHITE,TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Center,ZIndex=z})
end

local function makeLetter(ch,cx,cy,w,font,baseScale,isSub,pal)
 local L={ch=ch,cx=cx,cy=cy,w=w,base=baseScale,sub=isSub,pal=pal,lit=0,hot=0,glitch=0,struck=false,
  pop=isSub and .22 or 1,popV=0,popT=isSub and .22 or 1,ext=0,extV=0,shP=-1,ph=math.random()*6.28,scr=0,scrT=0,vis={},shMode=0}
 if ch==" " then return L end
 local box=mk("Frame",root,{Name="L_"..ch,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,cx,.5,cy),Size=UDim2.fromOffset(w+24,125),BackgroundTransparency=1,ZIndex=2})
 L.box=box
 L.sc=mk("UIScale",box,{Scale=baseScale*L.pop})
 -- capas (de atras hacia adelante): resplandor ancho, resplandor, relieve 2, relieve 1, fantasmas, letra, brillo
 if not isSub then
  L.glow2=mkLbl(box,"Glow2",1,ch,font)
  L.glow2.TextColor3=pal.glow L.glow2.TextTransparency=1 L.glow2.Visible=false
  L.g2Stroke=mk("UIStroke",L.glow2,{Thickness=14,Color=pal.glow,Transparency=1})
 end
 L.glow=mkLbl(box,"Glow",2,ch,font)
 L.glow.TextTransparency=1 L.glow.Visible=false
 L.gStroke=mk("UIStroke",L.glow,{Thickness=6,Color=pal.rim,Transparency=1})
 if not isSub then
  L.d2=mkLbl(box,"Depth2",3,ch,font) L.d2.TextColor3=pal.d2 L.d2.TextTransparency=1 L.d2.Visible=false
  L.d1=mkLbl(box,"Depth1",4,ch,font) L.d1.TextColor3=pal.d1 L.d1.TextTransparency=1 L.d1.Visible=false
 end
 L.gA=mkLbl(box,"GhostA",5,ch,font) L.gA.TextColor3=c3(255,50,150) L.gA.TextTransparency=1 L.gA.Visible=false
 L.gB=mkLbl(box,"GhostB",5,ch,font) L.gB.TextColor3=c3(50,230,255) L.gB.TextTransparency=1 L.gB.Visible=false
 L.main=mkLbl(box,"Main",6,ch,font)
 L.mStroke=mk("UIStroke",L.main,{Thickness=1,Color=pal.sdim,Transparency=.6})
 L.main.TextColor3=pal.dim
 L.main.TextTransparency=.38
 mk("UIGradient",L.main,{Rotation=90,Color=pal.grad})
 -- brillo: capa blanca; con degradado en banda = barrido de brillo, sin degradado = destello blanco al golpe
 L.shine=mkLbl(box,"Shine",7,ch,font) L.shine.TextTransparency=1 L.shine.Visible=false
 L.shG=mk("UIGradient",L.shine,{Rotation=22,Transparency=seqN({{0,1},{.36,1},{.5,.05},{.64,1},{1,1}}),Enabled=true})
 return L
end

do
 local word={"G","A","R","A","M","A"}
 local ws,total={},0
 for i,ch in ipairs(word) do
  ws[i]=measure(ch,F_MAIN,100,MAIN_FALLBACK[ch])
  total=total+ws[i]
 end
 total=total+TRACK_MAIN*(#word-1)
 MAIN_W=total
 local x=-total/2
 for i,ch in ipairs(word) do
  letters[i]=makeLetter(ch,x+ws[i]/2,0,ws[i],F_MAIN,1,false,(i<=3) and PAL.gold or PAL.ice)
  x=x+ws[i]+TRACK_MAIN
 end
 local sub={"/","g","a","r","a","m","a"}
 local ss,stotal={},0
 for i,ch in ipairs(sub) do
  ss[i]=measure(ch,F_SUB,100,SUB_FALLBACK[ch])
  stotal=stotal+ss[i]
 end
 stotal=stotal+TRACK_SUB*(#sub-1)
 local sx=-stotal/2
 for i,ch in ipairs(sub) do
  -- el centro va en coordenadas de la raiz (ya reducidas por SUB_BASE)
  subLetters[i]=makeLetter(ch,(sx+ss[i]/2)*SUB_BASE,SUB_Y,ss[i],F_SUB,SUB_BASE,true,(i<=4) and PAL.subGold or PAL.subIce)
  sx=sx+ss[i]+TRACK_SUB
 end
end

-- capas de efectos (encima de las letras)
local boltLayer=mk("Frame",world,{Name="Bolts",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=12})
local fxLayer=mk("Frame",world,{Name="FX",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=13})

-- overlays (no se sacuden)
local flash=mk("Frame",IG,{Name="Flash",Size=UDim2.fromScale(1,1),BackgroundColor3=c3(215,232,255),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=20})
local vignette=mk("Frame",IG,{Name="Vig",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=22})
local vigEdges={}
do
 local function edge(pos,size,rot)
  local f=mk("Frame",vignette,{Position=pos,Size=size,BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=.45,BorderSizePixel=0,ZIndex=1})
  mk("UIGradient",f,{Rotation=rot,Transparency=seqN({{0,0},{1,1}})})
  vigEdges[#vigEdges+1]=f
 end
 edge(UDim2.fromScale(0,0),UDim2.fromScale(1,.3),90)
 edge(UDim2.fromScale(0,.7),UDim2.fromScale(1,.3),270)
end
local barTop=mk("Frame",IG,{Name="BarTop",Size=UDim2.new(1,0,.09,0),Position=UDim2.fromScale(0,-.09),BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0,ZIndex=30,Visible=false})
local barBot=mk("Frame",IG,{Name="BarBot",Size=UDim2.new(1,0,.09,0),Position=UDim2.fromScale(0,1),BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0,ZIndex=30,Visible=false})
local hint=mk("TextLabel",IG,{Name="Hint",AnchorPoint=Vector2.new(.5,1),Position=UDim2.new(.5,0,1,-10),Size=UDim2.fromOffset(320,16),BackgroundTransparency=1,Text="TOCA DOS VECES PARA SALTAR",Font=Enum.Font.GothamMedium,TextSize=11,TextColor3=c3(215,228,250),TextTransparency=1,TextStrokeColor3=c3(8,12,24),TextStrokeTransparency=1,ZIndex=32})
local cover=mk("Frame",IG,{Name="Cover",Size=UDim2.fromScale(1,1),BackgroundColor3=c3(235,245,255),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=40})
local tapButton=mk("TextButton",IG,{Name="Tap",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=99})

-- ---------- pool de frames (rayos / chispas / lineas) ----------
local pool={}
local function getFrame(layer)
 layer=layer or boltLayer
 local f=table.remove(pool)
 if not f then
  f=Instance.new("Frame")
  f.BorderSizePixel=0
  f.AnchorPoint=Vector2.new(.5,.5)
 end
 if f.Parent~=layer then f.Parent=layer end
 f.Visible=true
 return f
end
local function freeFrame(f)
 f.Visible=false
 pool[#pool+1]=f
end

-- ---------- estado ----------
local bolts,parts,rings,flares,later={},{},{},{},{}
local SEG_CAP={[0]=240,[1]=540,[2]=860}
local PART_CAP={[0]=36,[1]=100,[2]=170}
local phase="idle"          -- idle -> pre -> play -> hold -> outro -> fade
local t0=0                  -- inicio del reloj de la musica (en tiempo T)
local introClock=0
local evIdx=1
local lastEvT=0
local holdStart=0
local outroStart=0
local outroDur=.5
local fadeStart=0
local errCount=0
local avgDt=1/60
local rainOn=true
S.ulTarget=0

-- ---------- audio ----------
local snd=nil
local sndPlaying=false
local audioChecked=false
local song=MVPIntroSongs[MVPIntroChoice]or MVPIntroSongs[1]
local beat=song.bpm and 60/song.bpm or .5
local sndStart=song.start or 0
local sndLastTp,sndStall=nil,0

task.spawn(function()
 local asset=getIntroAsset(song)
 if asset and not MVPIntroClosed then
  local s=Instance.new("Sound")
  s.Name="MVPHubIntroMusic";s.SoundId=asset;s.Volume=1;s.Looped=false;s.Parent=MVPIntroSoundService
  local deadline=os.clock()+6
  while not s.IsLoaded and os.clock()<deadline and not MVPIntroClosed and not MVPIntroDone do task.wait(.05) end
  if MVPIntroClosed or MVPIntroDone then pcall(function() s:Destroy() end) audioChecked=true return end
  MVPIntroSound=s
  snd=s
 end
 audioChecked=true
end)

-- detector de golpes (kicks/snares) con PlaybackLoudness
local det={avg=0,fast=0,prev=0,last=-10,max=0,count=0,playT=0}
local onset,onsetStr=false,0
local function detect(dt,now)
 onset=false
 local loud=0
 if snd and sndPlaying then
  local ok,v=pcall(function() return snd.PlaybackLoudness end)
  if ok and type(v)=="number" then loud=v end
  det.playT=det.playT+dt
 end
 if loud>det.max then det.max=loud end
 det.fast=det.fast+(loud-det.fast)*math.min(1,dt*22)
 det.avg=det.avg+(loud-det.avg)*math.min(1,dt*2.2)
 local f,a=det.fast,det.avg
 if f>12 and f>a*1.2 and f-a>10 and f>det.prev and now-det.last>.2 then
  onset=true
  onsetStr=clamp((f-a)/math.max(a,40)*1.7,0,2)
  det.last=now
  det.count=det.count+1
 end
 det.prev=f
end
local function detectorDead()
 if not snd or not sndPlaying then return true end
 return det.playT>1.6 and det.max<8
end

-- ---------- generadores de efectos ----------
local function jagPoints(x1,y1,x2,y2,depth,disp)
 local pts={{x1,y1}}
 local function rec(ax,ay,bx,by,d,dp)
  local dx,dy=bx-ax,by-ay
  local len=math.sqrt(dx*dx+dy*dy)
  if d<=0 or len<3 then pts[#pts+1]={bx,by} return end
  local mx,my=(ax+bx)/2,(ay+by)/2
  local o=(math.random()-.5)*2*dp
  mx=mx-dy/len*o
  my=my+dx/len*o
  rec(ax,ay,mx,my,d-1,dp*.58)
  rec(mx,my,bx,by,d-1,dp*.58)
 end
 rec(x1,y1,x2,y2,depth,disp)
 return pts
end

local function addSeg(b,mx,my,len,th,ang,col,baseT,z)
 local f=getFrame()
 f.Position=UDim2.fromOffset(mx,my)
 f.Size=UDim2.fromOffset(len+th*.5,th)
 f.Rotation=ang
 f.BackgroundColor3=col
 f.BackgroundTransparency=baseT
 f.ZIndex=z
 b.segs[#b.segs+1]={f=f,t=baseT}
 S.segTotal=S.segTotal+1
end

local function addPath(b,pp,th,col,alpha,glow,simple)
 for i=1,#pp-1 do
  local ax,ay,bx,by=pp[i][1],pp[i][2],pp[i+1][1],pp[i+1][2]
  local dx,dy=bx-ax,by-ay
  local len=math.sqrt(dx*dx+dy*dy)
  if len>.5 then
   local ang=math.deg(math.atan2(dy,dx))
   local mx,my=(ax+bx)/2,(ay+by)/2
   if simple then
    addSeg(b,mx,my,len,th*1.3,ang,col,1-(1-.85)*alpha,2)
   else
    if glow and S.quality>=2 then addSeg(b,mx,my,len,th*7,ang,col,1-(1-.86)*alpha,1) end
    addSeg(b,mx,my,len,th*3,ang,col,1-(1-.62)*alpha,2)
    addSeg(b,mx,my,len,th*1.15,ang,WHITE,1-alpha,3)
   end
  end
 end
end

local function freeBolt(b)
 for _,s in ipairs(b.segs) do freeFrame(s.f) end
 S.segTotal=S.segTotal-#b.segs
 b.segs={}
end

local function newBolt(x1,y1,x2,y2,opt)
 opt=opt or {}
 local thick=opt.thick or 2.6*U
 local total=math.sqrt((x2-x1)^2+(y2-y1)^2)
 local b={segs={},born=S.T,life=opt.life or .5,seed=math.random()*10,steady=opt.steady}
 local alpha=opt.alpha or 1
 local col=opt.color or ELEC
 local depth=opt.depth or 4
 if S.quality<2 and depth>3 then depth=3 end
 local pts=jagPoints(x1,y1,x2,y2,depth,opt.disp or total*.15)
 addPath(b,pts,thick,col,alpha,not opt.simple,opt.simple)
 local nb=opt.branches or 2
 if S.quality<2 then nb=math.min(1,nb) end
 if #pts>=6 then
  for i=1,nb do
   local p=pts[math.random(2,#pts-2)]
   local base=math.atan2(y2-y1,x2-x1)
   local ang=base+(math.random()<.5 and -1 or 1)*rnd(.3,.85)
   local blen=total*rnd(.14,.3)
   local ex,ey=p[1]+math.cos(ang)*blen,p[2]+math.sin(ang)*blen
   addPath(b,jagPoints(p[1],p[2],ex,ey,2,blen*.2),thick*.55,col,alpha*.8,false,opt.simple)
  end
 end
 bolts[#bolts+1]=b
 while S.segTotal>SEG_CAP[S.quality] and #bolts>1 do freeBolt(table.remove(bolts,1)) end
 return b
end

local function newSpark(x,y,spd,col,force)
 if #parts>=PART_CAP[S.quality]+(force and 60 or 0) then return end
 local f=getFrame()
 local s=rnd(2,4.5)*U
 f.Size=UDim2.fromOffset(s,s)
 f.Rotation=math.random(0,90)
 f.BackgroundColor3=col
 f.BackgroundTransparency=0
 f.ZIndex=5
 local a=rnd(-math.pi,0)+rnd(-.3,.3)
 local v=spd*rnd(.35,1)
 f.Position=UDim2.fromOffset(x,y)
 parts[#parts+1]={f=f,kind="spark",x=x,y=y,vx=math.cos(a)*v,vy=math.sin(a)*v,age=0,life=rnd(.35,.8)}
end

local function newEmber(x,y)
 if #parts>=PART_CAP[S.quality]+30 then return end
 local f=getFrame()
 local s=rnd(2,4.2)*U
 f.Size=UDim2.fromOffset(s,s)
 f.Rotation=math.random(0,90)
 f.BackgroundColor3=(math.random()<.65) and c3(255,196,90) or c3(255,236,170)
 f.BackgroundTransparency=.1
 f.ZIndex=6
 f.Position=UDim2.fromOffset(x,y)
 parts[#parts+1]={f=f,kind="ember",x=x,y=y,vx=rnd(-30,30)*U,vy=-rnd(40,130)*U,age=0,life=rnd(1.1,2.2),ph=rnd(0,6.28)}
end

local function newSpeedLine(cx,cy,ang,r0,len,spd,th,col,life,force)
 if #parts>=PART_CAP[S.quality]+(force and 60 or 0) then return end
 local f=getFrame(lineLayer)
 local ca,sa=math.cos(ang),math.sin(ang)
 f.Size=UDim2.fromOffset(len,th)
 f.Rotation=math.deg(ang)
 f.BackgroundColor3=col
 f.BackgroundTransparency=.1
 f.ZIndex=4
 f.Position=UDim2.fromOffset(cx+ca*(r0+len*.5),cy+sa*(r0+len*.5))
 parts[#parts+1]={f=f,kind="line",cx=cx,cy=cy,ca=ca,sa=sa,r=r0,len=len,spd=spd,age=0,life=life}
end

local function glitchBars(n)
 for i=1,n do
  if #parts>=PART_CAP[S.quality]+60 then return end
  local f=getFrame()
  f.Size=UDim2.fromOffset(SW*rnd(.25,.9),rnd(2,8)*U)
  f.Position=UDim2.fromOffset(SW/2+rnd(-.25,.25)*SW,rnd(.1,.9)*SH)
  f.Rotation=0
  f.BackgroundColor3=(i%3==0) and c3(255,60,160) or ((i%3==1) and c3(60,230,255) or WHITE)
  f.BackgroundTransparency=.5
  f.ZIndex=7
  parts[#parts+1]={f=f,kind="bar",age=0,life=rnd(.07,.16)}
 end
end

local function newRing(x,y,r0,r1,col,life,thick,squash)
 if #rings>=18 then return end
 local sq=squash or 1
 local f=mk("Frame",fxLayer,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(r0,r0*sq),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=2})
 mk("UICorner",f,{CornerRadius=UDim.new(1,0)})
 local st=mk("UIStroke",f,{Thickness=thick or 5,Color=col,Transparency=0})
 rings[#rings+1]={f=f,st=st,r0=r0,r1=r1,age=0,life=life,th=thick or 5,sq=sq}
end

-- pila de circulos concentricos = resplandor suave
local FLARE_K={1,.78,.58,.4,.24,.12}
local FLARE_A={.10,.12,.15,.2,.3,.5}
local function glowStack(parent,col,n)
 local cs={}
 for i=1,n do
  local k=FLARE_K[i]
  if n<6 then k=FLARE_K[i*2] end
  local c=mk("Frame",parent,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(2,2),BackgroundColor3=i>=5 and WHITE or col,BackgroundTransparency=1,BorderSizePixel=0,ZIndex=i})
  mk("UICorner",c,{CornerRadius=UDim.new(1,0)})
  cs[i]={f=c,k=k,a=FLARE_A[(n<6) and (i*2) or i]}
 end
 return cs
end
local function newFlare(x,y,size,col,life)
 if #flares>16 then return end
 local g=mk("Frame",fxLayer,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(2,2),BackgroundTransparency=1,ZIndex=1})
 flares[#flares+1]={f=g,cs=glowStack(g,col,S.quality>=1 and 6 or 3),size=size,age=0,life=life,kind="glow"}
end

local function newStreak(y,life,x,w,h,col)
 if #flares>18 then return end
 w=w or SW*1.3
 h=h or 5*U
 local f=mk("Frame",fxLayer,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(x or SW/2,y),Size=UDim2.fromOffset(10,h),BackgroundColor3=col or WHITE,BackgroundTransparency=.1,BorderSizePixel=0,ZIndex=3})
 mk("UIGradient",f,{Transparency=seqN({{0,1},{.5,0},{1,1}})})
 flares[#flares+1]={f=f,age=0,life=life,kind="streak",w=w,h=h}
end

-- estrella de destello (dos barras cruzadas que giran)
local function newStar(x,y,size,col,life,spin)
 if #flares>18 then return end
 local g=mk("Frame",fxLayer,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(2,2),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=4})
 local function bar(rot)
  local b=mk("Frame",g,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(4,4*U),Rotation=rot,BackgroundColor3=col,BackgroundTransparency=.1,BorderSizePixel=0})
  mk("UIGradient",b,{Transparency=seqN({{0,1},{.5,0},{1,1}})})
  return b
 end
 flares[#flares+1]={f=g,kind="star",b1=bar(0),b2=bar(90),age=0,life=life,size=size,spin=spin or 40}
end

-- columna de luz vertical
local function newPillar(x,y,life,col)
 if #flares>18 then return end
 local f=mk("Frame",fxLayer,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(10*U,SH*1.5),BackgroundColor3=col,BackgroundTransparency=0,BorderSizePixel=0,ZIndex=1})
 mk("UIGradient",f,{Transparency=seqN({{0,1},{.5,0},{1,1}})})
 flares[#flares+1]={f=f,kind="pillar",age=0,life=life,w=SW*.09}
end

local function schedule(delay,fn)
 later[#later+1]={t=S.T+delay,fn=fn}
end

local function logoCY() return SH/2-29*S.finalScale end

-- posicion en pantalla del centro de una letra
local function letterPos(L)
 local s=rootScale.Scale
 return SW/2+L.cx*s,logoCY()+L.cy*s,s
end

local function crackle(px,py,r,n)
 if S.quality<1 then return end
 for i=1,n do
  local a=rnd(0,6.283)
  local r1=r*rnd(.45,.85)
  local a2=a+rnd(-.5,.5)
  local r2=r1+rnd(28,64)*U
  newBolt(px+math.cos(a)*r1,py+math.sin(a)*r1*.7,px+math.cos(a2)*r2,py+math.sin(a2)*r2*.7,{thick=1.05*U,life=.15+math.random()*.12,branches=0,depth=2,alpha=.9,disp=16*U,color=(i%2==0) and PURPLE or ELEC})
 end
end

local function newCrack(cx,cy,ang,len)
 local x2,y2=cx+math.cos(ang)*len,cy+math.sin(ang)*len
 newBolt(cx,cy,x2,y2,{thick=1.2*U,life=1.1,branches=1,depth=3,alpha=.85,disp=len*.1,color=WHITE,simple=true,steady=true})
end

local function hitLetter(L,power)
 if not L or not L.box then return end
 local px,py,s=letterPos(L)
 local hh=(L.sub and SUB_BASE or 1)*60*s
 local ty=py-hh*.3
 power=power or 1
 local P=L.pal
 L.struck=true
 L.hot=1
 L.glitch=1
 if L.sub then
  L.popT=1 L.popV=3.5 L.scr=.2 L.scrT=0
 else
  L.pop=1.16 L.popV=0 L.extV=L.extV+6
 end
 local x0=px+(math.random()-.5)*SH*.5
 newBolt(x0,-30,px,ty,{thick=(2.1+1.1*power)*U,life=L.sub and .3 or .46,branches=L.sub and 0 or 3,depth=L.sub and 3 or 4,alpha=1})
 if power>.9 then newBolt(px+rnd(-60,60)*U,-30,px+rnd(-10,10)*U,ty,{thick=1.4*U,life=.34,branches=1,depth=3,alpha=.85}) end
 local small=L.sub and .6 or 1
 newRing(px,ty,30*U,(120+230*power)*U*small,P.rim,.5,4*U)
 if not L.sub then newStreak(py+hh*.8,.5,px,(280+220*power)*U,3.5*U,P.glow) end
 newFlare(px,ty,(120+160*power)*U*small,P.rim,.32)
 local n=S.quality>=2 and 14 or 6
 for i=1,math.floor(n*small) do newSpark(px,ty,(260+260*power)*U,i%3==0 and P.spark or (i%2==0 and WHITE or ELEC)) end
 crackle(px,ty,L.w*.5*(L.sub and SUB_BASE or 1)*s,L.sub and 2 or 4)
 if not L.sub and S.quality>=1 then
  for i=1,8 do newSpeedLine(px,ty,rnd(0,6.283),rnd(40,80)*U,rnd(40,90)*U,rnd(900,1500)*U,1.6*U,P.rim,rnd(.18,.3)) end
 end
 S.flashV=math.max(S.flashV,(L.sub and .2 or .5)*power)
 S.skyV=1
 S.shakeAmp=math.max(S.shakeAmp,(L.sub and 3 or 8)*power*U)
 if not L.sub then S.rollV=S.rollV+(math.random()<.5 and -1 or 1)*(12+9*power) end
 S.pulse=1
 S.rayI=math.min(1,S.rayI+(L.sub and .08 or .22))
end

local function distantFlash(strength)
 S.skyV=math.max(S.skyV,.35+.4*strength)
 if S.quality>=1 then
  local x=rnd(SW*.08,SW*.92)
  newBolt(x,-20,x+rnd(-60,60)*U,rnd(SH*.28,SH*.5),{thick=1.1*U,life=.32,branches=1,depth=4,alpha=.5,color=ELEC2})
 end
end

local IDS={1,2,3,4,5,6}
local function megaStrike()
 S.flashV=1
 S.flashDecay=3.4
 S.skyV=1
 S.shakeAmp=22*U
 S.pulse=1.5
 S.zoomV=S.zoomV+2.6
 S.megaT=S.T
 S.rollV=S.rollV+(math.random()<.5 and -1 or 1)*40
 S.rayI=1
 S.raySpd=1
 S.eqI=1
 S.orbBurst=1
 local cx,cy=SW/2,logoCY()
 for _,L in ipairs(letters) do
  if L.box then L.hot=1 L.glitch=1 L.lit=1 L.struck=true L.pop=1.24 L.popV=0 L.extV=L.extV+8 end
 end
 for _,L in ipairs(subLetters) do
  if L.box then L.hot=1 L.struck=true L.popT=1 L.glitch=.7 end
 end
 -- un rayo por letra, escalonado
 local order={1,3,5,2,4,6}
 for k,i in ipairs(order) do
  local L=letters[i]
  schedule((k-1)*.04,function()
   local px,py,s=letterPos(L)
   local col=(k%2==0) and PURPLE or ELEC
   newBolt(px+rnd(-80,80)*U,-30,px,py-50*s,{thick=(3.6-.2*k)*U,life=.7,branches=3,depth=4,color=col})
   newFlare(px,py,190*U,L.pal.rim,.45)
   local n=S.quality>=2 and 12 or 5
   for j=1,n do newSpark(px,py,520*U,j%2==0 and WHITE or L.pal.spark,true) end
  end)
 end
 -- dos rayos gigantes que convergen en el centro
 schedule(.05,function()
  newBolt(SW*.12,-30,cx,cy,{thick=5.2*U,life=.9,branches=4,depth=5,color=WHITE,disp=SH*.12})
  newBolt(SW*.88,-30,cx,cy,{thick=5.2*U,life=.9,branches=4,depth=5,color=ELEC,disp=SH*.12})
 end)
 newStreak(cy,.6)
 newFlare(cx,cy,SH*1.5,c3(255,236,190),.6)
 newStar(cx,cy,SH*1.25,WHITE,.8,38)
 newPillar(cx,cy,.75,WHITE)
 schedule(.07,function() newRing(cx,cy,60*U,SH*1.5,WHITE,.8,5*U) end)
 schedule(.14,function() newRing(cx,cy,60*U,SH*1.9,GOLD,.9,4*U) end)
 schedule(.24,function() newRing(cx,cy,60*U,SH*2.3,PURPLE,1,3*U) end)
 schedule(.06,function() newStreak(cy+56*U,.9,cx,SW*1.5,5*U,c3(150,220,255)) end)
 if S.quality>=1 then
  glitchBars(6)
  schedule(.1,function() glitchBars(4) end)
  for i=1,24 do
   local a=(i/24)*6.283+rnd(-.1,.1)
   newSpeedLine(cx,cy,a,rnd(60,120)*U,rnd(80,200)*U,rnd(1400,2400)*U,rnd(1.6,3)*U,(i%2==0) and WHITE or GOLD,rnd(.28,.5),true)
  end
  for i=1,9 do
   schedule(.03+i*.004,function() newCrack(cx,cy,(i/9)*6.283+rnd(-.3,.3),rnd(.26,.5)*SH*2) end)
  end
 end
 -- brasas doradas
 for i=1,(S.quality>=2 and 34 or 12) do
  schedule(.1+math.random()*.35,function() newEmber(cx+rnd(-.5,.5)*MAIN_W*S.finalScale,cy+rnd(-.1,.5)*SH*.3) end)
 end
 -- onda de rebote y barrido de brillo por las letras
 for k,L in ipairs(letters) do
  if L.box then
   schedule(.2+(k-1)*.045,function() L.popV=L.popV+7 L.hot=math.max(L.hot,.5) end)
   schedule(.32+(k-1)*.07,function() L.shP=0 end)
  end
 end
 for k,L in ipairs(subLetters) do
  schedule(.55+(k-1)*.05,function() L.shP=0 end)
 end
 schedule(.1,function() S.ulTarget=1 end)
end

local function arcBetween()
 local a=letters[IDS[math.random(1,6)]]
 local b=letters[IDS[math.random(1,6)]]
 if not a or not b or a==b then return end
 local ax,ay=letterPos(a)
 local bx,by=letterPos(b)
 newBolt(ax,ay+rnd(-20,20)*U,bx,by+rnd(-20,20)*U,{thick=1.3*U,life=.2,branches=0,depth=3,alpha=.9,disp=40*U})
end

-- ---------- linea de tiempo (rapida: ~6-7 s en total) ----------
local PRE_LEN=.5
local HOLD_LEN=1.45
local EV={}
do
 local order={1,2,3,4,5,6}
 local zooms={.26,.4,.54,.69,.84,1}
 for i,id in ipairs(order) do
  EV[#EV+1]={kind="main",id=id,zoom=zooms[i],power=(i==6) and 1.3 or (.7+.1*i),minGap=(i==1) and 0 or .2,maxGap=.46,nomGap=beat*.5,minStr=.28}
 end
 for i=1,7 do
  EV[#EV+1]={kind="sub",id=i,power=.6,minGap=.08,maxGap=.2,nomGap=beat*.25,minStr=.2}
 end
 EV[#EV+1]={kind="mega",power=1.6,minGap=.32,maxGap=.6,nomGap=beat,minStr=.4}
end

local function fireEvent(ev)
 if ev.kind=="main" then
  S.zoomT=ev.zoom
  S.zoomV=S.zoomV+3.2
  hitLetter(letters[ev.id],ev.power)
  if ev.id==1 then S.orbBurst=1 end
 elseif ev.kind=="sub" then
  hitLetter(subLetters[ev.id],ev.power)
 elseif ev.kind=="mega" then
  S.zoomT=1.06
  megaStrike()
  phase="hold"
  holdStart=S.T
 end
end

local function startOutro(fast)
 if phase=="outro" or phase=="fade" then return end
 phase="outro"
 outroStart=S.T
 outroDur=fast and .3 or .5
 S.zoomT=1.0
end

local lastTap=-10
local function onTap()
 if MVPIntroClosed then return end
 local t=S.T
 if t-lastTap<.07 then return end
 if t-lastTap<.65 then
  startOutro(true)
 else
  lastTap=t
  S.hint=1
 end
end
MVPIntroInputConnection=tapButton.Activated:Connect(onTap)

-- ---------- bucle principal ----------
local function placeEq()
 local n=#eq
 local stepX=SW*.034
 for i,e in ipairs(eq) do
  e.f.Position=UDim2.fromOffset(SW/2+(i-(n+1)/2)*stepX,SH*.9)
  e.bw=stepX*.58
 end
end
local function layout()
 local w,h=screenSize()
 local changed=false
 if w~=SW or h~=SH then
  SW=w
  SH=h
  U=clamp(SH/390,.8,3)
  changed=true
 end
 S.finalScale=clamp(math.min(SW*.74/MAIN_W,SH*.62/190),.3,3.4)
 local cy=math.floor(SH/2-29*S.finalScale)
 root.Position=UDim2.new(.5,0,0,cy)
 rayLayer.Position=UDim2.fromOffset(SW/2,cy)
 if changed then placeEq() end
end
layout()
placeEq()
rootScale.Scale=S.finalScale*S.zoom

local function spring(x,v,target,k,c,dt)
 local a=k*(target-x)-c*v
 v=v+a*dt
 x=x+v*dt
 return x,v
end

-- orbe de energia (se carga antes del primer rayo y estalla)
local orbG=mk("Frame",fxLayer,{Name="Orb",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(SW/2,SH/2),Size=UDim2.fromOffset(2,2),BackgroundTransparency=1,ZIndex=2})
local orbCs=glowStack(orbG,c3(255,222,150),6)
local orbVis=true

local SCR={"#","%","&","@","$","*","+","=","?","/","|","<",">","0","1","7","X","Z"}
local function setVis(L,key,obj,on)
 if L.vis[key]~=on then
  L.vis[key]=on
  obj.Visible=on
 end
end

local function updLetter(L,dt)
 if not L.box then return end
 local T=S.T
 L.pop,L.popV=spring(L.pop,L.popV,L.popT,L.sub and 210 or 300,L.sub and 11 or 17,dt)
 L.sc.Scale=L.base*math.max(.05,L.pop)
 if L.struck and L.lit<1 then L.lit=math.min(1,L.lit+dt*12) end
 L.hot=L.hot*math.exp(-dt*5.5)
 if L.hot<.01 then L.hot=0 end
 L.glitch=L.glitch*math.exp(-dt*9)
 if L.glitch<.02 then L.glitch=0 end
 L.ext,L.extV=spring(L.ext,L.extV,L.struck and 1 or 0,180,14,dt)
 local lit,hot,P=L.lit,L.hot,L.pal
 local main=L.main
 main.TextColor3=P.dim:Lerp(WHITE,lit)
 main.TextTransparency=lerp(.38,0,lit)
 L.mStroke.Color=P.sdim:Lerp(P.line,lit)
 L.mStroke.Thickness=lerp(1,L.sub and 2 or 2.8,lit)
 L.mStroke.Transparency=lerp(.6,0,lit)
 if hot>.12 then
  main.Position=UDim2.fromOffset((math.random()-.5)*hot*5,(math.random()-.5)*hot*5)
 else
  main.Position=UDim2.fromOffset(0,0)
 end
 -- resplandor (dos capas: ajustada + ancha)
 local gi=clamp(lit*(.5+.2*S.breath)+hot*.8,0,1)
 if gi>.02 then
  setVis(L,"g",L.glow,true)
  L.glow.TextTransparency=clamp(1-gi*.5,0,1)
  L.gStroke.Transparency=clamp(1-gi*.62,0,1)
  L.gStroke.Thickness=lerp(2,6,gi)+hot*8
  if L.glow2 then
   setVis(L,"g2",L.glow2,true)
   L.glow2.TextTransparency=clamp(1-gi*.35,0,1)
   L.g2Stroke.Transparency=clamp(1-gi*.3,0,1)
   L.g2Stroke.Thickness=lerp(6,16,gi)+hot*16
  end
 else
  setVis(L,"g",L.glow,false)
  if L.glow2 then setVis(L,"g2",L.glow2,false) end
 end
 -- aberracion cromatica al golpe
 if L.glitch>0 then
  local g=L.glitch
  local off=g*(L.sub and 4 or 8)
  setVis(L,"ga",L.gA,true)
  setVis(L,"gb",L.gB,true)
  L.gA.TextTransparency=1-.6*g
  L.gB.TextTransparency=1-.6*g
  L.gA.Position=UDim2.fromOffset(-off,math.random(-1,1))
  L.gB.Position=UDim2.fromOffset(off,math.random(-1,1))
 else
  setVis(L,"ga",L.gA,false)
  setVis(L,"gb",L.gB,false)
 end
 -- relieve 3D (sale hacia afuera al golpe)
 if not L.sub then
  local e=clamp(L.ext,0,1.5)*lit
  if e>.02 then
   setVis(L,"d1",L.d1,true)
   setVis(L,"d2",L.d2,true)
   L.d1.Position=UDim2.fromOffset(e*1.5,e*4.2)
   L.d2.Position=UDim2.fromOffset(e*3,e*8.4)
   L.d1.TextTransparency=1-clamp(lit*1.3,0,1)
   L.d2.TextTransparency=1-clamp(lit*1.3,0,1)
  else
   setVis(L,"d1",L.d1,false)
   setVis(L,"d2",L.d2,false)
  end
 end
 -- destello blanco (golpe) o barrido de brillo
 local sh=L.shine
 if hot>.04 then
  if L.shMode~=1 then
   L.shMode=1
   L.shG.Enabled=false
   setVis(L,"s",sh,true)
  end
  sh.TextTransparency=clamp(1-hot*.9,0,1)
 elseif L.shP>=0 and L.shP<1 then
  L.shP=L.shP+dt/.42
  if L.shMode~=2 then
   L.shMode=2
   L.shG.Enabled=true
   setVis(L,"s",sh,true)
  end
  sh.TextTransparency=0
  L.shG.Offset=Vector2.new(-1+2*clamp(L.shP,0,1),0)
 else
  if L.shMode~=0 then
   L.shMode=0
   setVis(L,"s",sh,false)
  end
  if L.shP>=1 then L.shP=-1 end
 end
 -- decodificacion del subtitulo (letras al azar y luego la letra real)
 if L.scr>0 then
  L.scr=L.scr-dt
  L.scrT=L.scrT-dt
  if L.scr<=0 or L.scrT<=0 then
   L.scrT=.035
   local ch=(L.scr>0) and SCR[math.random(1,#SCR)] or L.ch
   main.Text=ch
   L.glow.Text=ch
   L.gA.Text=ch
   L.gB.Text=ch
   sh.Text=ch
  end
 end
 -- flotacion suave
 if not L.sub and L.struck then
  L.box.Position=UDim2.new(.5,L.cx,.5,L.cy+math.sin(T*2.4+L.ph)*2.2*lit)
 end
end

local CLOUD_DARK,CLOUD_LIT=c3(16,24,54),c3(120,150,230)

local function step(rawDt)
 if MVPIntroClosed then return end
 local rdt=clamp(rawDt,0,.25)
 local dt=clamp(rawDt,0,.05)
 S.T=S.T+rdt
 local T=S.T
 introClock=T-t0
 avgDt=avgDt+(clamp(rawDt,0,.1)-avgDt)*.05
 if T>1.5 then
  if avgDt>1/22 then S.quality=0 elseif avgDt>1/36 then S.quality=math.min(S.quality,1) end
 end
 S.breath=.5+.5*math.sin(T*3)
 layout()
 -- precalienta el pool de frames (evita el tiron del impacto final)
 if S.warm<420 then
  for _=1,24 do
   local f=Instance.new("Frame")
   f.BorderSizePixel=0
   f.AnchorPoint=Vector2.new(.5,.5)
   f.Visible=false
   f.Parent=boltLayer
   pool[#pool+1]=f
  end
  S.warm=S.warm+24
 end

 -- barras de cine
 local bp=clamp(T/.6,0,1)
 bp=1-(1-bp)^3
 barTop.Position=UDim2.fromScale(0,-.09*(1-bp))
 barBot.Position=UDim2.fromScale(0,1-.09*bp)

 -- arranque de la cancion
 if phase=="idle" then
  if audioChecked or T>6 then
   if snd and snd.Parent then
    pcall(function() snd.TimePosition=sndStart end)
    local ok=pcall(function() snd:Play() end)
    sndPlaying=ok
    task.defer(function()
     if snd and not MVPIntroClosed then
      local okp,tp=pcall(function() return snd.TimePosition end)
      if okp and type(tp)=="number" and sndStart>0 and tp<sndStart-1.5 then pcall(function() snd.TimePosition=sndStart end) end
     end
    end)
   end
   t0=T
   introClock=0
   phase="pre"
   lastEvT=PRE_LEN
  elseif math.random()<dt*1.4 then
   distantFlash(.2)
  end
 end
 -- re-anclar el reloj con la posicion real de la cancion (solo si de verdad avanza)
 if sndPlaying and snd then
  local okp,tp=pcall(function() return snd.TimePosition end)
  local okq,pl=pcall(function() return snd.IsPlaying end)
  if okp and okq and pl and type(tp)=="number" then
   if sndLastTp and math.abs(tp-sndLastTp)<.0005 then sndStall=sndStall+rdt else sndStall=0 end
   sndLastTp=tp
   if sndStall<.35 then
    local drift=(tp-sndStart)-introClock
    if math.abs(drift)>.15 and math.abs(drift)<3 then
     t0=t0-drift
     introClock=introClock+drift
    end
   end
  end
 end
 local now=introClock

 detect(dt,now)
 local dead=detectorDead()

 -- golpes sueltos -> pulso ambiente
 if onset then
  S.pulse=math.max(S.pulse,.5+.4*onsetStr)
  S.haloV=math.max(S.haloV,.5)
  S.eqI=math.max(S.eqI,.45+.3*onsetStr)
  S.rayI=math.max(S.rayI,.18+.2*onsetStr)
  if phase=="pre" then distantFlash(onsetStr) end
 end
 if phase=="pre" and now>=lastEvT then phase="play" end

 -- eventos
 if phase=="play" then
  local ev=EV[evIdx]
  if ev then
   local since=now-lastEvT
   local fire=false
   if since>=ev.minGap then
    if dead then
     if since>=ev.nomGap then fire=true end
    elseif onset and onsetStr>=ev.minStr then
     fire=true
    elseif since>=ev.maxGap then
     fire=true
    end
   end
   if fire then
    evIdx=evIdx+1
    lastEvT=now
    fireEvent(ev)
   end
  end
 elseif phase=="hold" then
  if onset and T-holdStart>.15 then
   hitLetter(letters[IDS[math.random(1,6)]],.5)
  elseif math.random()<dt*7 then
   arcBetween()
  end
  if S.quality>=1 and math.random()<dt*16 then
   newEmber(SW/2+rnd(-.5,.5)*MAIN_W*S.finalScale,logoCY()+rnd(0,.7)*SH*.3)
  end
  if S.quality>=1 and math.random()<dt*6 then
   local gl=letters[IDS[math.random(1,6)]]
   if gl and gl.box then
    local gx,gy,gs=letterPos(gl)
    newStar(gx+rnd(-.38,.38)*gl.w*gs,gy+rnd(-.4,.15)*70*gs,rnd(20,38)*U,WHITE,.38,70)
   end
  end
  if T-holdStart>.25 then S.zoomT=lerp(1.0,1.045,clamp((T-holdStart-.25)/1.2,0,1)) end
  if T-holdStart>HOLD_LEN then startOutro(false) end
 end

 -- tareas programadas
 for i=#later,1,-1 do
  local e=later[i]
  if e and T>=e.t then
   table.remove(later,i)
   pcall(e.fn)
  end
 end

 -- zoom (resorte) y camara
 S.zoom,S.zoomV=spring(S.zoom,S.zoomV,S.zoomT,170,13,dt)
 if S.zoom<.03 then S.zoom=.03 end
 S.pulse=S.pulse*math.exp(-dt*5)
 S.haloV=S.haloV*math.exp(-dt*3)
 rootScale.Scale=S.finalScale*S.zoom*(1+.03*S.pulse)
 S.roll,S.rollV=spring(S.roll,S.rollV,0,140,10,dt)
 world.Rotation=S.roll

 -- shake
 S.shakeAmp=S.shakeAmp*math.exp(-dt*7)
 local sx,sy=0,0
 if S.shakeAmp>.2 then
  sx=(math.random()-.5)*2*S.shakeAmp
  sy=(math.random()-.5)*2*S.shakeAmp
 end
 world.Position=UDim2.new(.5,sx,.5,sy)

 -- flash / cielo / nubes
 S.flashDecay=S.flashDecay+(9-S.flashDecay)*math.min(1,dt*2.5)
 S.flashV=S.flashV*math.exp(-dt*S.flashDecay)
 flash.BackgroundTransparency=1-clamp(S.flashV,0,1)*.85
 S.skyV=S.skyV*math.exp(-dt*3.2)
 skyGlow.BackgroundTransparency=1-clamp(S.skyV,0,1)*.7
 do
  local cl=CLOUD_DARK:Lerp(CLOUD_LIT,clamp(S.skyV,0,1)*.55)
  for _,c in ipairs(clouds) do
   c.f.Position=UDim2.fromScale(c.x+math.sin(T*c.sp+c.ph)*c.amp,c.y)
   c.f.BackgroundColor3=cl
  end
 end

 -- niebla
 for _,fb in ipairs(fogBands) do
  fb.f.Position=UDim2.new(-.45+.18*math.sin(T*fb.sp+fb.ph),0,fb.y,0)
 end
 -- lluvia
 if S.quality>=1 then
  if not rainOn then
   rainOn=true
   rainLayer.Visible=true
  end
  for _,r in ipairs(rain) do
   r.y=r.y+r.v*U*dt
   r.x=r.x-r.v*.22*U*dt
   if r.y>SH+30 then
    r.y=-30
    r.x=math.random()*(SW+200)
   end
   if r.x<-30 then r.x=SW+30 end
   r.f.Position=UDim2.fromOffset(r.x,r.y)
  end
 elseif rainOn then
  rainOn=false
  rainLayer.Visible=false
 end

 -- rayos de luz giratorios
 S.rayI=S.rayI*math.exp(-dt*1.4)
 S.raySpd=S.raySpd*math.exp(-dt*1.2)
 if S.charge>0 then S.raySpd=math.max(S.raySpd,.7*S.charge) S.rayI=math.max(S.rayI,.3*S.charge) end
 local litN=0
 for _,L in ipairs(letters) do if L.box and L.lit>0 then litN=litN+1 end end
 do
  local base=(litN/6)*.3
  if phase=="hold" or phase=="outro" then base=math.max(base,.55) end
  local rI=clamp(base+S.rayI*.7,0,1)*clamp(S.zoom*1.3,0,1)
  if S.quality>=1 and rI>.03 then
   local op=1-.34*rI
   for _,r in ipairs(rays) do
    if not r.vis then
     r.vis=true
     r.f.Visible=true
    end
    r.a=r.a+r.sp*(1+3.5*S.raySpd)*dt
    r.f.Rotation=r.a
    r.f.BackgroundTransparency=op
   end
  else
   for _,r in ipairs(rays) do
    if r.vis then
     r.vis=false
     r.f.Visible=false
    end
   end
  end
 end

 -- ecualizador
 do
  S.eqI=S.eqI*math.exp(-dt*3)
  local env
  if snd and sndPlaying and not dead then
   env=clamp(det.fast/math.max(det.max,30),0,1)
  else
   env=clamp(S.pulse*.6,0,1)*.8
  end
  local on=(S.quality>=1) and (phase~="idle") and (phase~="fade")
  eqLayer.Visible=on
  if on then
   local a=clamp(introClock/.8,0,1)
   for _,e in ipairs(eq) do
    local target=(.05+env*(.3+.7*math.abs(math.sin(T*e.sp+e.ph)))+S.eqI*.55*math.abs(math.sin(T*e.sp*1.7+e.ph)))*e.w*a
    e.v=e.v+(target-e.v)*math.min(1,dt*16)
    e.f.Size=UDim2.fromOffset(e.bw or 8,math.max(1,SH*.17*e.v))
   end
  end
 end

 -- halo
 do
  local D=MAIN_W*S.finalScale*S.zoom
  local inten=clamp((litN/6)*.8+S.haloV*.5+S.skyV*.2,0,1)*clamp(S.zoom*1.4,0,1)
  local cy=logoCY()
  for _,h in ipairs(halo) do
   h.f.Position=UDim2.fromOffset(SW/2,cy)
   h.f.Size=UDim2.fromOffset(D*1.15*h.k+40,D*.52*h.k+30)
   h.f.BackgroundTransparency=1-(1-h.a)*inten
  end
 end

 -- orbe de energia
 do
  local target=0
  if phase=="idle" then target=.14+.05*math.sin(T*4)
  elseif phase=="pre" then target=.2+.7*clamp(introClock/PRE_LEN,0,1)+.05*math.sin(T*30)
  elseif phase=="play" and evIdx>=#EV then
   -- el golpe final esta por caer: el orbe se vuelve a cargar
   target=.25+.75*clamp((now-lastEvT)/.4,0,1)+.05*math.sin(T*34)
  end
  S.charge=(phase=="play" and evIdx>=#EV) and clamp((now-lastEvT)/.4,0,1) or 0
  S.orbK=S.orbK+(target-S.orbK)*math.min(1,dt*10)
  S.orbBurst=S.orbBurst*math.exp(-dt*6)
  local vis=S.orbK>.02 or S.orbBurst>.02
  if vis~=orbVis then
   orbVis=vis
   orbG.Visible=vis
  end
  if vis then
   local d=(16+84*S.orbK)*U*(1+2*S.orbBurst)*(1+.8*S.charge)
   local fade=clamp(S.orbK*1.1+S.orbBurst*.7,0,1)
   orbG.Position=UDim2.fromOffset(SW/2,logoCY())
   for _,c in ipairs(orbCs) do
    local dd=d*c.k
    c.f.Size=UDim2.fromOffset(dd,dd)
    c.f.BackgroundTransparency=1-clamp(c.a*fade*1.8,0,1)
   end
   if phase=="pre" and S.quality>=1 and math.random()<dt*10 then
    local a=rnd(0,6.283)
    local r=rnd(60,150)*U
    local cx,cy=SW/2,logoCY()
    newBolt(cx,cy,cx+math.cos(a)*r,cy+math.sin(a)*r*.7,{thick=1*U,life=.14,branches=0,depth=2,alpha=.85,disp=14*U,color=(math.random()<.5) and ELEC or c3(255,220,150)})
   end
  end
 end

 -- linea laser bajo el titulo
 do
  S.ulP=S.ulP+(S.ulTarget-S.ulP)*math.min(1,dt*9)
  if S.ulP>.01 then
   local w=MAIN_W*.98*S.ulP
   underline.Size=UDim2.fromOffset(w,3)
   underline.BackgroundTransparency=1-clamp(S.ulP*3,0,1)
   ulGlow.Size=UDim2.fromOffset(w*1.04,16)
   ulGlow.BackgroundTransparency=1-clamp(S.ulP*2,0,1)*(.5+.25*S.breath)
  else
   underline.BackgroundTransparency=1
   ulGlow.BackgroundTransparency=1
  end
 end

 -- vineta con pulso
 do
  local vt=clamp(.45-.25*clamp(S.pulse,0,1)-.22*S.charge,0,1)
  for _,f in ipairs(vigEdges) do f.BackgroundTransparency=vt end
 end

 -- letras
 for _,L in ipairs(letters) do updLetter(L,dt) end
 for _,L in ipairs(subLetters) do updLetter(L,dt) end

 -- rayos
 for i=#bolts,1,-1 do
  local b=bolts[i]
  local a=(T-b.born)/b.life
  if a>=1 or a<0 then
   freeBolt(b)
   table.remove(bolts,i)
  elseif T-(b.lastU or 0)>=.03 then
   b.lastU=T
   local k
   if b.steady then
    k=(1-a)^1.3
   else
    local fl=1
    if a>.12 then fl=.45+.55*math.abs(math.sin(a*26+b.seed)) end
    k=(1-a)*fl
   end
   for _,s in ipairs(b.segs) do s.f.BackgroundTransparency=1-(1-s.t)*k end
  end
 end
 -- particulas (chispas, brasas, lineas de velocidad, barras glitch)
 for i=#parts,1,-1 do
  local p=parts[i]
  p.age=p.age+dt
  if p.age>=p.life then
   freeFrame(p.f)
   table.remove(parts,i)
  else
   local a=p.age/p.life
   local k=p.kind
   if k=="spark" then
    p.vy=p.vy+900*U*dt
    p.vx=p.vx*(1-dt*1.2)
    p.x=p.x+p.vx*dt
    p.y=p.y+p.vy*dt
    p.f.Position=UDim2.fromOffset(p.x,p.y)
    p.f.BackgroundTransparency=a*a
   elseif k=="ember" then
    p.vx=p.vx+math.sin(T*3+p.ph)*40*U*dt
    p.vy=p.vy-30*U*dt
    p.x=p.x+p.vx*dt
    p.y=p.y+p.vy*dt
    p.f.Position=UDim2.fromOffset(p.x,p.y)
    p.f.BackgroundTransparency=clamp(a*a+.15*math.sin(T*20+p.ph)+.1,0,1)
   elseif k=="line" then
    p.r=p.r+p.spd*dt
    local c=p.r+p.len*.5
    p.f.Position=UDim2.fromOffset(p.cx+p.ca*c,p.cy+p.sa*c)
    p.f.BackgroundTransparency=clamp(.1+.9*a*a,0,1)
   else
    p.f.BackgroundTransparency=(math.random()<.5) and .45 or .85
   end
  end
 end
 -- anillos
 for i=#rings,1,-1 do
  local r=rings[i]
  r.age=r.age+dt
  local a=r.age/r.life
  if a>=1 then
   pcall(function() r.f:Destroy() end)
   table.remove(rings,i)
  else
   local sz=lerp(r.r0,r.r1,1-(1-a)^3)
   r.f.Size=UDim2.fromOffset(sz,sz*r.sq)
   r.st.Transparency=a
   r.st.Thickness=math.max(.5,r.th*(1-a))
  end
 end
 -- destellos
 for i=#flares,1,-1 do
  local f=flares[i]
  f.age=f.age+dt
  local a=f.age/f.life
  if a>=1 then
   pcall(function() f.f:Destroy() end)
   table.remove(flares,i)
  elseif f.kind=="glow" then
   local sz=f.size*(.25+.75*(1-(1-a)^2))
   local fade=(1-a)^1.5
   for _,c in ipairs(f.cs) do
    local d=sz*c.k
    c.f.Size=UDim2.fromOffset(d,d)
    c.f.BackgroundTransparency=1-c.a*fade*1.6
   end
  elseif f.kind=="streak" then
   f.f.Size=UDim2.fromOffset(f.w*(1-(1-a)^3),f.h*(1-a)+1)
   f.f.BackgroundTransparency=.1+.9*a
  elseif f.kind=="star" then
   local L=f.size*(1-(1-a)^3)
   local th=math.max(1,4*U*(1-a))
   f.b1.Size=UDim2.fromOffset(L,th)
   f.b2.Size=UDim2.fromOffset(L,th)
   f.b1.BackgroundTransparency=.1+.9*a
   f.b2.BackgroundTransparency=.1+.9*a
   f.f.Rotation=f.spin*f.age
  else
   local w=lerp(10*U,f.w,1-(1-a)^2)
   f.f.Size=UDim2.fromOffset(w,SH*1.5)
   f.f.BackgroundTransparency=clamp(.05+.95*a^1.2,0,1)
  end
 end

 -- pista de salto
 S.hint=S.hint*math.exp(-dt*1.2)
 local hp=clamp((T-1.2)/.8,0,1)
 hint.TextTransparency=1-(.45*hp+.5*S.hint)
 hint.TextStrokeTransparency=1-(1-hint.TextTransparency)*.6

 -- salida (usa el reloj real: nunca depende de la cancion)
 if phase=="outro" then
  local p=clamp((T-outroStart)/outroDur,0,1)
  worldScale.Scale=1+.6*p*p
  cover.BackgroundTransparency=1-p*p
  if S.quality>=1 and p<.8 then
   for _=1,2 do
    newSpeedLine(SW/2,logoCY(),rnd(0,6.283),rnd(40,120)*U,rnd(60,160)*U,rnd(1600,2600)*U,2*U,WHITE,.25,true)
   end
  end
  if snd and sndPlaying then pcall(function() snd.Volume=math.max(.35,1-p*.65) end) end
  if p>=1 then
   revealHub()
   world.Visible=false
   vignette.Visible=false
   flash.Visible=false
   hint.Visible=false
   barTop.Visible=false
   barBot.Visible=false
   phase="fade"
   fadeStart=T
   fadeOutIntroSound(1.3)
  end
 elseif phase=="fade" then
  local p=clamp((T-fadeStart)/.4,0,1)
  cover.BackgroundTransparency=p
  if p>=1 then closeIntro(false) end
 end

 -- seguridad: duracion maxima
 if T>22 and phase~="fade" and phase~="outro" then startOutro(true) end
end

MVPIntroRenderConnection=MVPIntroRun.RenderStepped:Connect(function(dt)
 if MVPIntroClosed then return end
 local ok,err=pcall(step,dt)
 if not ok then
  errCount=errCount+1
  if errCount<=2 then warn("[MVP Intro] "..tostring(err)) end
  if errCount>=4 then closeIntro(false) end
 end
end)
-- perro guardian: pase lo que pase, el hub se muestra
task.delay(32,function()
 if not MVPIntroClosed then closeIntro(false) end
end)
end)
if not _introOk then
 warn("[GARAMA] La intro fallo y se omite: "..tostring(_introErr))
 pcall(function() if type(_G.__MVPIntroCleanup)=="function" then _G.__MVPIntroCleanup() end end)
 pcall(function()
  local pg=LP:FindFirstChild("PlayerGui")
  local o=pg and pg:FindFirstChild("MVPHubIntro")
  if o then o:Destroy() end
 end)
 _G.__MVPIntroDone=true
 _G.__MVPIntroFinished=true
 _G.__MVPIntroReveal=nil
end
end
-- el hub se construye solo cuando la intro termino por completo
do local waited=0 while not _G.__MVPIntroFinished and waited<45 do waited=waited+task.wait(0.05)end _G.__MVPIntroDone=true end
local MVPHUB_LANGUAGE="en"local MVPHUB_TRANSLATIONS={es={["RESET ALL SETTINGS"]="RESTABLECER TODO",["SETTINGS RESET"]="AJUSTES RESTABLECIDOS",["CONFIRM?"]="¿CONFIRMAR?",["ERROR"]="ERROR",["RESET"]="RESTABLECER",["Keybinds"]="TECLAS",["Carry Mode"]="MODO CARGAR",["Lagger Mode"]="MODO LAG",["Auto Left"]="AUTO IZQUIERDA",["Auto Right"]="AUTO DERECHA",["Auto Bat"]="AUTO BATE",["Bypass Bate"]="AUTO BATE",["Vipass Bate"]="AUTO BATE",["Auto Bat"]="AUTO BATE",["Insta Reset"]="INSTA RESET",["TP Down"]="TP ABAJO",["Drop Brainrot"]="SOLTAR BRAINROT",["Hide GUI"]="OCULTAR MENÚ",["Normal Speed"]="VELOCIDAD NORMAL",["Carry Speed"]="VELOCIDAD CARGAR",["Current Mode"]="MODO ACTUAL",["ACTIVATE"]="ACTIVAR"},pt={["RESET ALL SETTINGS"]="REDEFINIR TUDO",["SETTINGS RESET"]="CONFIGURAÇÕES REDEFINIDAS",["CONFIRM?"]="CONFIRMAR?",["ERROR"]="ERRO",["RESET"]="REDEFINIR",["Keybinds"]="TECLAS",["Carry Mode"]="MODO CARREGAR",["Auto Left"]="AUTO ESQUERDA",["Auto Right"]="AUTO DIREITA",["Hide GUI"]="OCULTAR MENU",["Normal Speed"]="VELOCIDADE NORMAL",["Carry Speed"]="VELOCIDADE CARREGAR",["ACTIVATE"]="ATIVAR"},fr={["RESET ALL SETTINGS"]="RÉINITIALISER",["SETTINGS RESET"]="PARAMÈTRES RÉINITIALISÉS",["CONFIRM?"]="CONFIRMER ?",["ERROR"]="ERREUR",["RESET"]="RÉINITIALISER",["Keybinds"]="RACCOURCIS",["Carry Mode"]="MODE PORTER",["Auto Left"]="AUTO GAUCHE",["Auto Right"]="AUTO DROITE",["Hide GUI"]="MASQUER LE MENU",["Normal Speed"]="VITESSE NORMALE",["Carry Speed"]="VITESSE PORTER",["ACTIVATE"]="ACTIVER"},de={["RESET ALL SETTINGS"]="ALLES ZURÜCKSETZEN",["SETTINGS RESET"]="EINSTELLUNGEN ZURÜCKGESETZT",["CONFIRM?"]="BESTÄTIGEN?",["ERROR"]="FEHLER",["RESET"]="ZURÜCKSETZEN",["Keybinds"]="TASTEN",["Carry Mode"]="TRAGEMODUS",["Auto Left"]="AUTO LINKS",["Auto Right"]="AUTO RECHTS",["Hide GUI"]="MENÜ AUSBLENDEN",["Normal Speed"]="NORMALE GESCHWINDIGKEIT",["Carry Speed"]="TRAGEGESCHWINDIGKEIT",["ACTIVATE"]="AKTIVIEREN"},}local function localizeMVPHubInterface(root)local dictionary=MVPHUB_TRANSLATIONS[MVPHUB_LANGUAGE]if not dictionary or not root then return end for _,object in ipairs(root:GetDescendants())do if object:IsA("TextLabel")or object:IsA("TextButton")then local source=object:GetAttribute("MVPHubSourceText")or object.Text object:SetAttribute("MVPHubSourceText",source)local translated=dictionary[source]if translated then object.Text=translated end end end end   local _tick=tick local _clamp=math.clamp local _floor=math.floor local _huge=math.huge local _sqrt=math.sqrt local _V3new=Vector3.new local _V3zero=Vector3.zero local _CFnew=CFrame.new local _CFlookAt=CFrame.lookAt local _RayParams_new=RaycastParams.new local _GetPlayersCached do local cache,cacheTime=nil,0 _GetPlayersCached=function()local now=_tick()if cache and now-cacheTime<0.03 then return cache end cache=Players:GetPlayers()cacheTime=now return cache end end local function waitForCharReady(char,timeout)timeout=timeout or 5 local deadline=_tick()+timeout while(not char)or(not char.Parent)or(not char:FindFirstChild("HumanoidRootPart"))or(not char:FindFirstChildOfClass("Humanoid"))do if _tick()>deadline then return false end task.wait(0.05)end return true end NS=60 CS=29 LAGGER_SPEED=15 LAGGER_CARRY_SPEED=24.5 MEDUSA_COOLDOWN=25 BAT_AIMBOT_SPEED=55 BYPASS_AIMBOT_SPEED=55 AUTO_BAT_SPEED=60 LAGGER_AUTO_BAT_SPEED=40 autoSwingEnabled=true mirrorTPEnabled=true local State={bypassBatEnabled=false,bypassBatSpeed=BYPASS_AIMBOT_SPEED,autoBatSpeed=AUTO_BAT_SPEED,laggerAutoBatSpeed=LAGGER_AUTO_BAT_SPEED,autoSwing=autoSwingEnabled,mirrorTP=mirrorTPEnabled,}CONFIG_FILE="MVPHub_"..tostring(LP.UserId)..".json"BAT_BYPASS_HIT_DIST=4.5 _isDraggingButton=false backgroundIndex=1 batSkinMode="None"CHRISTMAS_BACKGROUND_IMAGES={}NORMAL_BACKGROUND_IMAGES={}backgroundImages={}for i,image in ipairs(NORMAL_BACKGROUND_IMAGES)do backgroundImages[i]=image end _backgroundAssetCache={}local function setBackgroundPack()local pack=MVPUI and MVPUI.christmasEnabled and CHRISTMAS_BACKGROUND_IMAGES or NORMAL_BACKGROUND_IMAGES for i=1,#pack do backgroundImages[i]=pack[i]end for i=#pack+1,#backgroundImages do backgroundImages[i]=nil end if #backgroundImages==0 then backgroundMode="None" backgroundIndex=1 else backgroundIndex=_clamp(backgroundIndex or 1,1,math.max(1,#backgroundImages)) if backgroundMode~="None" then backgroundMode="Background "..backgroundIndex end end if MVPUI and MVPUI.cards then for i,card in ipairs(MVPUI.cards)do if card and card.Parent and backgroundImages[i]then local entry=backgroundImages[i]local resolved=resolveBackgroundAsset(entry)pcall(function()card.Image=resolved end)if tostring(entry):find("://",1,true)then task.spawn(function()task.wait(0.6)local again=resolveBackgroundAsset(entry)if card.Parent and again and again~="rbxassetid://0"then pcall(function()card.Image=again end)end end)end end end end if applyBackgroundMode then applyBackgroundMode(backgroundMode)end if saveAllSettings then pcall(saveAllSettings,true)end end local function resolveBackgroundAsset(entry)if not entry then return"rbxassetid://0"end entry=tostring(entry)if _backgroundAssetCache[entry]then return _backgroundAssetCache[entry]end if entry:match("^rbxthumb://")then _backgroundAssetCache[entry]=entry return entry end if not entry:find("://",1,true)and not entry:find("%.",1,true)then local resolved="rbxassetid://"..entry _backgroundAssetCache[entry]=resolved return resolved end local assetLoader=getcustomasset or getsynasset if type(assetLoader)~="function"or type(writefile)~="function"then return"rbxassetid://0"end local fileName="MVPHub_bg_"..tostring(#entry).."_"..(entry:match("([^/]+)$")or"img"):gsub("[^%w%.%-_]","_")if#fileName>80 then fileName=fileName:sub(1,80)end local exists=false if type(isfile)=="function"then local okE,res=pcall(isfile,fileName)exists=okE and res==true end if not exists then local okD,data=pcall(function()return game:HttpGet(entry)end)if not okD or type(data)~="string"or#data<128 then return"rbxassetid://0"end if not pcall(writefile,fileName,data)then return"rbxassetid://0"end end local okA,asset=pcall(assetLoader,fileName)if okA and type(asset)=="string"and asset~=""then _backgroundAssetCache[entry]=asset return asset end return"rbxassetid://0"end task.spawn(function()local packs={CHRISTMAS_BACKGROUND_IMAGES}for _,pack in ipairs(packs)do for _,entry in ipairs(pack)do pcall(resolveBackgroundAsset,entry)end end end)MVPUI={effects=true,animated={},cards={},tweens={},backgroundRevision=0,__x={}}
-- ===== Modos de speed V1 / V2 =====
MVPUI.speedModes=(function()
 local SM={active=1}
 local function blank() return {NS=60,CS=29,L1=15,L2=24.5} end
 SM[1]=blank()
 SM[2]=blank()
 local function pick(t,key,fallback)
  local v=type(t)=="table" and tonumber(t[key]) or nil
  if v and v==v and v>0 and v<math.huge then return v end
  return fallback
 end
 -- guarda los valores en vivo dentro del modo activo
 function SM.snap()
  local p=SM[SM.active]
  if not p then p=blank() SM[SM.active]=p end
  p.NS=NS p.CS=CS p.L1=LAGGER_SPEED p.L2=LAGGER_CARRY_SPEED
 end
 -- tabla lista para guardar en el config
 function SM.get(n)
  local p
  if n==SM.active then
   p={NS=NS,CS=CS,L1=LAGGER_SPEED,L2=LAGGER_CARRY_SPEED}
  else
   p=SM[n] or blank()
  end
  return {normalSpeed=p.NS,carrySpeed=p.CS,laggerSpeed1=p.L1,laggerSpeed2=p.L2}
 end
 function SM.set(n)
  n=(tonumber(n)==2) and 2 or 1
  SM.snap()
  SM.active=n
  local p=SM[n]
  NS=p.NS CS=p.CS LAGGER_SPEED=p.L1 LAGGER_CARRY_SPEED=p.L2
  if normalBox then normalBox.Text=tostring(NS) end
  if carryBox then carryBox.Text=tostring(CS) end
  if laggerBox then laggerBox.Text=tostring(LAGGER_SPEED) end
  if lagger2Box then lagger2Box.Text=tostring(LAGGER_CARRY_SPEED) end
  if _G.__MVPHubApplySpeedNow then pcall(_G.__MVPHubApplySpeedNow) end
  if SM.refreshUI then pcall(SM.refreshUI) end
 end
 function SM.reset()
  SM.active=1
  SM[1]=blank()
  SM[2]=blank()
 end
 -- carga desde el config guardado (los valores en vivo ya vienen cargados)
 function SM.import(data)
  local live={NS=NS,CS=CS,L1=LAGGER_SPEED,L2=LAGGER_CARRY_SPEED}
  local act=(type(data)=="table" and tonumber(data.speedModeActive)==2) and 2 or 1
  SM.active=act
  for i=1,2 do
   local src=type(data)=="table" and data["speedV"..i] or nil
   SM[i]={
    NS=pick(src,"normalSpeed",live.NS),
    CS=pick(src,"carrySpeed",live.CS),
    L1=pick(src,"laggerSpeed1",live.L1),
    L2=pick(src,"laggerSpeed2",live.L2),
   }
  end
  SM[act]={NS=live.NS,CS=live.CS,L1=live.L1,L2=live.L2}
 end
 return SM
end)()

-- ===== Formas de los botones flotantes =====
MVPUI.getShape=function()
 local shapes=MVPUI.shapes
 if type(shapes)~="table" or #shapes<1 then return {name="Redondo",w=72,h=72,r=24} end
 local i=math.floor(tonumber(mobileButtonStyle)or 1)
 if i<1 or i>#shapes then i=1 end
 return shapes[i] or shapes[1]
end
MVPUI.shapes={
 {name="Redondo",w=72,h=72,r=24},
 {name="Cuadrado",w=70,h=70,r=16},
 {name="Ancho",w=104,h=56,r=20},
 {name="Círculo",w=74,h=74,r=37},
 {name="Píldora",w=110,h=48,r=24},
 {name="Rombo",w=78,h=78,r=18,rot=45},
 {name="Cápsula",w=60,h=96,r=30},
 {name="Barra",w=124,h=50,r=16},
}

-- ===== Tema dinamico: los colores de la GUI siguen al fondo elegido =====
MVPUI.theme=(function()
 local T={binds={},keep={},cache={},ver=0}
 local C3=Color3.fromRGB
 local WHITE=Color3.new(1,1,1)
 local BLACK=Color3.new(0,0,0)
 -- paletas de respaldo por fondo (si se pueden leer los colores reales del fondo, se usan esos)
 T.defaults={
  [0]={C3(220,30,40),C3(255,255,255)},
  [1]={C3(220,30,40),C3(255,255,255)},
  [2]={C3(200,20,35),C3(240,240,240)},
  [3]={C3(255,40,50),C3(255,255,255)},
  [4]={C3(180,15,30),C3(230,230,230)},
 }
 T.xmas={
  [1]={C3(255,98,110),C3(118,242,164)},
  [2]={C3(118,242,164),C3(255,98,110)},
 }
 T.text=C3(244,248,255)
 T.text2=C3(205,214,232)
 T.muted=C3(142,154,178)
 local function derive(a,b)
  local h,s,v=a:ToHSV()
  T.accent=a
  T.accent2=b or a
  T.deep=Color3.fromHSV(h,math.clamp(s*0.9,0.28,0.9),0.052)
  T.mid=Color3.fromHSV(h,math.clamp(s*0.8,0.22,0.85),0.125)
  T.panel=Color3.fromHSV(h,math.clamp(s*0.7,0.2,0.8),0.09)
  T.soft=a:Lerp(WHITE,0.58)
  T.dim=a:Lerp(BLACK,0.6)
  T.line=a:Lerp(WHITE,0.25)
  T.hover=a:Lerp(BLACK,0.45)
  T.btn=Color3.fromHSV(h,math.clamp(s*0.7,0.18,0.7),0.115)
  MVPUI.btnAccent=a
 end
 derive(C3(220,30,40),C3(255,255,255))
 function T.bind(fn)
  T.binds[#T.binds+1]=fn
  pcall(fn,T)
  return fn
 end
 function T.bindKeep(fn)
  T.keep[#T.keep+1]=fn
  pcall(fn,T)
  return fn
 end
 function T.apply()
  T.ver=T.ver+1
  for i=#T.binds,1,-1 do
   local ok,res=pcall(T.binds[i],T)
   if not ok or res==false then table.remove(T.binds,i) end
  end
  for i=#T.keep,1,-1 do
   local ok,res=pcall(T.keep[i],T)
   if not ok or res==false then table.remove(T.keep,i) end
  end
 end
 function T.clear() T.binds={} end
 function T.set(a,b)
  derive(a,b)
  T.apply()
 end
 -- cambio suave de colores
 local tweenId=0
 function T.tweenTo(a,b,dur)
  tweenId=tweenId+1
  local id=tweenId
  local a0,b0=T.accent,T.accent2
  dur=dur or 0.5
  if not MVPUI.effects or dur<=0 then T.set(a,b) return end
  task.spawn(function()
   local t=0
   while t<dur do
    local dt=task.wait(0.03)
    if id~=tweenId then return end
    t=t+(tonumber(dt) or 0.03)
    local k=math.clamp(t/dur,0,1)
    k=k*k*(3-2*k)
    derive(a0:Lerp(a,k),b0:Lerp(b,k))
    T.apply()
   end
   if id==tweenId then derive(a,b) T.apply() end
  end)
 end
 -- paleta del fondo actual
 function T.current()
  local idx=math.floor(tonumber(backgroundIndex)or 1)
  if MVPUI.christmasEnabled then
   local d=T.xmas[((idx-1)%2)+1]
   return d[1],d[2]
  end
  local none=(backgroundMode=="None")
  local asset=(not none)and backgroundImages and backgroundImages[idx]or nil
  if asset then
   local AC=MVPUI.autoColor
   local id=AC and AC.idOf(asset)or tostring(asset)
   local hit=id and T.cache[id]
   if hit then return hit[1],hit[2]end
   if AC then pcall(AC.want,asset)end
  end
  local d=T.defaults[none and 0 or idx]or T.defaults[1]
  return d[1],d[2]
 end
 function T.onBackground(instant)
  local a,b=T.current()
  local isX=MVPUI.christmasEnabled==true
  local modeChanged=(T.lastX~=isX)
  T.lastX=isX
  if instant or modeChanged or isX then T.set(a,b) else T.tweenTo(a,b,0.45) end
 end
 -- la GUI y los botones flotantes llevan su propio estilo: el modulo navideno no debe pintarlos de gris
 function MVPUI.themeOwned(o)
  if main and (o==main or o:IsDescendantOf(main)) then return true end
  if miniBtn and (o==miniBtn or o:IsDescendantOf(miniBtn)) then return true end
  if MobilePanel and o:IsDescendantOf(MobilePanel) then return true end
  return false
 end
 return T
end)()
-- ===== Colores automaticos: lee la miniatura del fondo y saca sus colores dominantes =====
MVPUI.autoColor=(function()
 local AC={pending={},failed={},queue={},busy=false}
 local floor=math.floor
 local atan2=math.atan2 or math.atan
 local byte=string.byte
 local FILE="MVPHub_theme.json"
 local VERSION=1
 local LBASE={3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258}
 local LEXT={0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0}
 local DBASE={1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577}
 local DEXT={0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13}
 local ORDER={16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15}
 local POW={}
 do local p=1 for i=0,30 do POW[i]=p p=p*2 end end
 local function huff(lengths,n)
  local count={}
  for i=0,15 do count[i]=0 end
  for i=0,n-1 do local l=lengths[i]or 0 count[l]=count[l]+1 end
  local offs={[1]=0}
  for i=1,14 do offs[i+1]=offs[i]+count[i]end
  local sym={}
  for i=0,n-1 do local l=lengths[i]or 0 if l>0 then sym[offs[l]]=i offs[l]=offs[l]+1 end end
  return {count=count,sym=sym}
 end
 -- descompresor DEFLATE (RFC 1951) en Luau puro
 function AC.inflate(data,start)
  local pos=start or 1
  local buf,cnt=0,0
  local out,on={},0
  local function bits(n)
   while cnt<n do
    local b=byte(data,pos)
    if not b then error("inflate: eof")end
    pos=pos+1
    buf=buf+b*POW[cnt]
    cnt=cnt+8
   end
   local p=POW[n]
   local v=buf%p
   buf=(buf-v)/p
   cnt=cnt-n
   return v
  end
  local function decode(h)
   local code,first,index=0,0,0
   local count=h.count
   for l=1,15 do
    code=code+bits(1)
    local c=count[l]
    if code-c<first then return h.sym[index+code-first]end
    index=index+c
    first=(first+c)*2
    code=code*2
   end
   error("inflate: bad code")
  end
  local fixedL,fixedD
  local final=0
  repeat
   final=bits(1)
   local typ=bits(2)
   if typ==0 then
    pos=pos-floor(cnt/8)
    buf,cnt=0,0
    local b1,b2=byte(data,pos,pos+1)
    if not b2 then error("inflate: eof")end
    local n=b1+b2*256
    pos=pos+4
    for i=0,n-1 do
     local b=byte(data,pos+i)
     if not b then error("inflate: eof")end
     on=on+1 out[on]=b
    end
    pos=pos+n
   elseif typ==1 or typ==2 then
    local hl,hd
    if typ==1 then
     if not fixedL then
      local l={}
      for i=0,143 do l[i]=8 end
      for i=144,255 do l[i]=9 end
      for i=256,279 do l[i]=7 end
      for i=280,287 do l[i]=8 end
      fixedL=huff(l,288)
      local d={}
      for i=0,29 do d[i]=5 end
      fixedD=huff(d,30)
     end
     hl,hd=fixedL,fixedD
    else
     local nlen=bits(5)+257
     local ndist=bits(5)+1
     local ncode=bits(4)+4
     local cl={}
     for i=0,18 do cl[i]=0 end
     for i=1,ncode do cl[ORDER[i]]=bits(3)end
     local ch=huff(cl,19)
     local lens={}
     local i=0
     local total=nlen+ndist
     while i<total do
      local s=decode(ch)
      if s<16 then
       lens[i]=s i=i+1
      else
       local rep,val=0,0
       if s==16 then
        if i==0 then error("inflate: repeat")end
        val=lens[i-1]rep=3+bits(2)
       elseif s==17 then rep=3+bits(3)
       else rep=11+bits(7)end
       if i+rep>total then error("inflate: lens")end
       for _=1,rep do lens[i]=val i=i+1 end
      end
     end
     local ll,dl={},{}
     for k=0,nlen-1 do ll[k]=lens[k]end
     for k=0,ndist-1 do dl[k]=lens[nlen+k]end
     hl,hd=huff(ll,nlen),huff(dl,ndist)
    end
    while true do
     local s=decode(hl)
     if s<256 then
      on=on+1 out[on]=s
     elseif s==256 then
      break
     else
      s=s-257
      if s>=29 then error("inflate: len")end
      local length=LBASE[s+1]+bits(LEXT[s+1])
      local ds=decode(hd)
      if ds>=30 then error("inflate: dist")end
      local dist=DBASE[ds+1]+bits(DEXT[ds+1])
      if dist>on then error("inflate: far")end
      for _=1,length do on=on+1 out[on]=out[on-dist]end
     end
    end
   else
    error("inflate: block")
   end
  until final==1
  return out,on
 end
 local function be32(s,i)
  local a,b,c,d=byte(s,i,i+3)
  return ((a*256+b)*256+c)*256+d
 end
 -- PNG de 8 bits (gris, RGB, paleta, gris+alfa, RGBA) -> lista plana RGBA
 function AC.decodePNG(s)
  if type(s)~="string"or #s<45 or s:sub(1,8)~="\137PNG\r\n\26\n"then return nil end
  local pos=9
  local w,h,depth,ct,inter
  local idat,plte,trns={},nil,nil
  while pos+8<=#s do
   local n=be32(s,pos)
   local typ=s:sub(pos+4,pos+7)
   local d0=pos+8
   if typ=="IHDR"then
    w=be32(s,d0)h=be32(s,d0+4)
    depth,ct=byte(s,d0+8,d0+9)
    inter=byte(s,d0+12)
   elseif typ=="PLTE"then plte=s:sub(d0,d0+n-1)
   elseif typ=="tRNS"then trns=s:sub(d0,d0+n-1)
   elseif typ=="IDAT"then idat[#idat+1]=s:sub(d0,d0+n-1)
   elseif typ=="IEND"then break end
   pos=d0+n+4
  end
  if not w or depth~=8 or inter~=0 or w<1 or h<1 or w*h>262144 then return nil end
  local bpp=({[0]=1,[2]=3,[3]=1,[4]=2,[6]=4})[ct]
  if not bpp or(ct==3 and not plte)then return nil end
  local raw,rn=AC.inflate(table.concat(idat),3)
  local stride=w*bpp
  if rn<h*(stride+1)then return nil end
  local img={}
  local p=1
  for y=0,h-1 do
   local ft=raw[p]
   p=p+1
   local r0=y*stride
   local q0=r0-stride
   for x=1,stride do
    local v=raw[p]
    p=p+1
    local a=x>bpp and img[r0+x-bpp]or 0
    local b=y>0 and img[q0+x]or 0
    local pred=0
    if ft==1 then pred=a
    elseif ft==2 then pred=b
    elseif ft==3 then pred=floor((a+b)/2)
    elseif ft==4 then
     local c=(x>bpp and y>0)and img[q0+x-bpp]or 0
     local pp=a+b-c
     local pa,pb,pc=math.abs(pp-a),math.abs(pp-b),math.abs(pp-c)
     if pa<=pb and pa<=pc then pred=a elseif pb<=pc then pred=b else pred=c end
    elseif ft~=0 then
     return nil
    end
    img[r0+x]=(v+pred)%256
   end
  end
  local px={}
  local n=w*h
  for i=0,n-1 do
   local k=i*4
   if ct==6 then
    local j=i*4
    px[k+1],px[k+2],px[k+3],px[k+4]=img[j+1],img[j+2],img[j+3],img[j+4]
   elseif ct==2 then
    local j=i*3
    px[k+1],px[k+2],px[k+3],px[k+4]=img[j+1],img[j+2],img[j+3],255
   elseif ct==0 then
    local g=img[i+1]
    px[k+1],px[k+2],px[k+3],px[k+4]=g,g,g,255
   elseif ct==4 then
    local g=img[i*2+1]
    px[k+1],px[k+2],px[k+3],px[k+4]=g,g,g,img[i*2+2]
   else
    local ix=img[i+1]
    local r,g,b=byte(plte,ix*3+1,ix*3+3)
    local al=trns and byte(trns,ix+1)or 255
    px[k+1],px[k+2],px[k+3],px[k+4]=r or 0,g or 0,b or 0,al
   end
  end
  return w,h,px
 end
 local function hsv(r,g,b)
  local mx=math.max(r,g,b)
  local mn=math.min(r,g,b)
  local d=mx-mn
  local hh=0
  if d>0 then
   if mx==r then hh=((g-b)/d)%6
   elseif mx==g then hh=(b-r)/d+2
   else hh=(r-g)/d+4 end
   hh=hh/6
  end
  return hh,(mx>0 and d/mx or 0),mx
 end
 AC.hsv=hsv
 -- tonos dominantes (histograma circular ponderado por saturacion)
 function AC.analyze(w,h,px)
  local NB=24
  local W,X,Y,SS={},{},{},{}
  for i=0,NB-1 do W[i]=0 X[i]=0 Y[i]=0 SS[i]=0 end
  local n=w*h
  local step=n>4096 and math.ceil(n/4096)or 1
  local tot,cnt,ar,ag,ab=0,0,0,0,0
  local i=0
  while i<n do
   local k=i*4
   local al=px[k+4]
   if al and al>=128 then
    local r,g,b=px[k+1]/255,px[k+2]/255,px[k+3]/255
    cnt=cnt+1 ar=ar+r ag=ag+g ab=ab+b
    local hh,s,v=hsv(r,g,b)
    if s>0.16 and v>0.16 then
     local wt=s*s*v
     local bin=floor(hh*NB)%NB
     local ang=hh*2*math.pi
     W[bin]=W[bin]+wt
     X[bin]=X[bin]+math.cos(ang)*wt
     Y[bin]=Y[bin]+math.sin(ang)*wt
     SS[bin]=SS[bin]+s*wt
     tot=tot+wt
    end
   end
   i=i+step
  end
  if cnt==0 then return nil end
  local info={avg={ar/cnt,ag/cnt,ab/cnt}}
  if tot/cnt<0.025 then info.neutral=true return info end
  local function score(b)return W[(b-1)%NB]*0.5+W[b]+W[(b+1)%NB]*0.5 end
  local function peak(ex)
   local best,bs=-1,0
   for b=0,NB-1 do
    local ok=true
    if ex then local d=math.abs(b-ex)d=math.min(d,NB-d)if d<4 then ok=false end end
    if ok then local sc=score(b)if sc>bs then bs=sc best=b end end
   end
   return best,bs
  end
  local function hueAt(b)
   local x,y,ws,ss=0,0,0,0
   for o=-1,1 do local j=(b+o)%NB x=x+X[j]y=y+Y[j]ws=ws+W[j]ss=ss+SS[j]end
   local hh=atan2(y,x)/(2*math.pi)
   if hh<0 then hh=hh+1 end
   return hh,(ws>0 and ss/ws or 0.5)
  end
  local b1,s1=peak(nil)
  info.h1,info.s1=hueAt(b1)
  local b2,s2=peak(b1)
  if b2>=0 and s2>=s1*0.15 then
   info.h2,info.s2=hueAt(b2)
  else
   info.h2,info.s2=(info.h1+0.08)%1,info.s1
  end
  return info
 end
 function AC.colors(info)
  if not info then return nil end
  if info.neutral then
   local hh,s=hsv(info.avg[1],info.avg[2],info.avg[3])
   return Color3.fromHSV(hh,math.clamp(s*1.6,0.06,0.3),0.97),Color3.fromHSV((hh+0.08)%1,math.clamp(s*1.6,0.12,0.36),0.88)
  end
  return Color3.fromHSV(info.h1,math.clamp(info.s1*1.08,0.42,0.86),1),Color3.fromHSV(info.h2,math.clamp(info.s2*1.08,0.42,0.86),1)
 end
 function AC.idOf(asset)
  if asset==nil then return nil end
  local id=tostring(asset):match("%d+")
  if id and #id>=5 then return id end
  return nil
 end
 local function get(url)
  local ok,res=pcall(function()return game:HttpGet(url)end)
  if ok and type(res)=="string"and #res>0 then return res end
  local req=(type(request)=="function"and request)or(type(http_request)=="function"and http_request)or nil
  if req then
   local ok2,r=pcall(req,{Url=url,Method="GET"})
   if ok2 and type(r)=="table"and type(r.Body)=="string"and #r.Body>0 then return r.Body end
  end
  return nil
 end
 local HOSTS={"https://thumbnails.roblox.com","https://thumbnails.roproxy.com"}
 local function thumbUrl(id)
  local HS=game:GetService("HttpService")
  for _,host in ipairs(HOSTS)do
   for _=1,3 do
    local body=get(host.."/v1/assets?assetIds="..id.."&returnPolicy=PlaceHolder&size=30x30&format=Png&isCircular=false")
    if not body then break end
    local ok,data=pcall(function()return HS:JSONDecode(body)end)
    local e=ok and type(data)=="table"and type(data.data)=="table"and data.data[1]
    if type(e)=="table"and e.state=="Completed"and type(e.imageUrl)=="string"then return e.imageUrl end
    if not(type(e)=="table"and e.state=="Pending")then break end
    task.wait(1.5)
   end
  end
  return nil
 end
 local function currentId()
  if MVPUI.christmasEnabled or backgroundMode=="None"then return nil end
  local idx=floor(tonumber(backgroundIndex)or 1)
  return AC.idOf(backgroundImages and backgroundImages[idx])
 end
 function AC.save()
  if type(writefile)~="function"then return end
  pcall(function()
   local t={v=VERSION,c={}}
   for id,p in pairs(MVPUI.theme.cache)do
    local a,b=p[1],p[2]
    t.c[id]={floor(a.R*255+0.5),floor(a.G*255+0.5),floor(a.B*255+0.5),floor(b.R*255+0.5),floor(b.G*255+0.5),floor(b.B*255+0.5)}
   end
   writefile(FILE,game:GetService("HttpService"):JSONEncode(t))
  end)
 end
 function AC.load()
  if type(readfile)~="function"or type(isfile)~="function"then return end
  pcall(function()
   if not isfile(FILE)then return end
   local t=game:GetService("HttpService"):JSONDecode(readfile(FILE))
   if type(t)~="table"or t.v~=VERSION or type(t.c)~="table"then return end
   for id,c in pairs(t.c)do
    if type(c)=="table"and #c==6 then
     MVPUI.theme.cache[tostring(id)]={Color3.fromRGB(c[1],c[2],c[3]),Color3.fromRGB(c[4],c[5],c[6])}
    end
   end
  end)
 end
 local function work()
  if AC.busy then return end
  AC.busy=true
  task.spawn(function()
   while #AC.queue>0 do
    local id=table.remove(AC.queue,1)
    local ok,a,b=pcall(function()
     local url=thumbUrl(id)
     if not url then return nil end
     local png=get(url)
     if not png then return nil end
     local w,h,px=AC.decodePNG(png)
     if not w then return nil end
     return AC.colors(AC.analyze(w,h,px))
    end)
    AC.pending[id]=nil
    if ok and a and b then
     MVPUI.theme.cache[id]={a,b}
     AC.save()
     if currentId()==id then pcall(MVPUI.theme.onBackground)end
    else
     AC.failed[id]=true
    end
    task.wait(0.25)
   end
   AC.busy=false
  end)
 end
 function AC.want(asset)
  local id=AC.idOf(asset)
  if not id or AC.pending[id]or AC.failed[id]or MVPUI.theme.cache[id]then return end
  AC.pending[id]=true
  AC.queue[#AC.queue+1]=id
  work()
 end
 -- deja listos los colores de todos los fondos para que cambiar sea instantaneo
 function AC.prefetch()
  if MVPUI.christmasEnabled or type(backgroundImages)~="table"then return end
  for _,img in ipairs(backgroundImages)do AC.want(img)end
 end
 AC.load()
 task.delay(6,function()pcall(AC.prefetch)end)
 return AC
end)()
do
MVPUI.christmasEnabled=false
MVPUI.holiday={
enabled=false,
install=function()end,
paintButton=function()return false end,
setEnabled=function()end,
tab=function()end,
rememberPill=function()return false end,
trackTween=function(tw)return tw end,
press=function()end,
refresh=function()end,
normal=function()end,
text=function()end,
start=function()end,
cleanup=function()end,
prepareBackgrounds=function()end,
paint=function()end,
}
_G.__MVPChristmasCleanup=nil
end useVenixCarryEngine=false backgroundImageTransparency=0 backgroundMode="None"backgroundSelectorLabel=nil miniBackgroundImage=nil stealBackgroundImage=nil floatingButtonScale=1 mobileButtonStyle=1 _floatingUIScales={}TPBatState=TPBatState or{enabled=false,connection=nil,hitCooldown=false,antiDieConnections={},}TPBatState.enabled=false function applyBackgroundMode(mode)if mode=="None" or #backgroundImages==0 then backgroundMode="None" backgroundIndex=1 else local n=tonumber(string.match(tostring(mode),"^Background%s+(%d+)$"))or backgroundIndex backgroundIndex=_clamp(_floor(n),1,math.max(1,#backgroundImages))backgroundMode="Background "..backgroundIndex end MVPUI.backgroundRevision=MVPUI.backgroundRevision+1 local revision=MVPUI.backgroundRevision if applyButtonsBackground and MobilePanel then pcall(applyButtonsBackground,MobilePanel)end if main then main.BackgroundColor3=Color3.fromRGB(9,12,16)main.BackgroundTransparency=0 local bg=main:FindFirstChild("BackgroundImage")local overlay=main:FindFirstChild("BackgroundIncoming")if overlay then overlay:Destroy()end if MVPUI.backgroundTween then MVPUI.backgroundTween:Cancel()end if bg then local asset=resolveBackgroundAsset(backgroundImages[backgroundIndex])local opacity=backgroundMode=="None"and 1 or backgroundImageTransparency if backgroundMode=="None"or not MVPUI.effects or bg.Image==asset then bg.Image=asset bg.ImageTransparency=opacity else local incoming=bg:Clone()incoming.Name="BackgroundIncoming"incoming.Image=asset incoming.ImageTransparency=1 incoming.ZIndex=1 incoming.Parent=main MVPUI.backgroundTween=TS:Create(incoming,TweenInfo.new(0.28,Enum.EasingStyle.Quad),{ImageTransparency=opacity})MVPUI.backgroundTween.Completed:Connect(function()if revision==MVPUI.backgroundRevision and bg.Parent then bg.Image=asset bg.ImageTransparency=opacity end if incoming.Parent then incoming:Destroy()end end)MVPUI.backgroundTween:Play()end end end local assetForExtras=resolveBackgroundAsset(backgroundImages[backgroundIndex])local showBg=backgroundMode~="None"if miniBackgroundImage and miniBackgroundImage.Parent then miniBackgroundImage.Image=assetForExtras miniBackgroundImage.Visible=showBg miniBackgroundImage.ImageTransparency=showBg and 0.15 or 1 end if stealBackgroundImage and stealBackgroundImage.Parent then stealBackgroundImage.Image=assetForExtras stealBackgroundImage.Visible=showBg stealBackgroundImage.ImageTransparency=showBg and 0.35 or 1 end if _G.__MVPHubMusicBackground then pcall(_G.__MVPHubMusicBackground,assetForExtras,showBg)end if backgroundSelectorLabel then backgroundSelectorLabel.Text=backgroundMode end for i,card in ipairs(MVPUI.cards)do if card.Parent then local stroke=card:FindFirstChildOfClass("UIStroke")if stroke then stroke.Transparency=backgroundMode~="None"and i==backgroundIndex and 0 or 0.72 end local badge=card:FindFirstChild("Selected")if badge then badge.Visible=backgroundMode~="None"and i==backgroundIndex end end end end local _abm=applyBackgroundMode function applyBackgroundMode(mode)_abm(mode)if MVPUI.theme then pcall(MVPUI.theme.onBackground)end end local COLOR_THEMES={["Orange"]=Color3.fromRGB(248,165,75),["Gray"]=Color3.fromRGB(170,170,170),["Red"]=Color3.fromRGB(220,30,40),["White"]=Color3.fromRGB(255,255,255),}scriptLogoRef=nil currentColorTheme="Red"selectedColor=COLOR_THEMES["Red"]function getThemeColor()if MVPUI and not MVPUI.christmasEnabled then return Color3.fromRGB(180,180,185)end return selectedColor end function mvpHubGradient(c)return ColorSequence.new({ColorSequenceKeypoint.new(0.00,c:Lerp(Color3.new(1,1,1),0.55)),ColorSequenceKeypoint.new(0.45,c),ColorSequenceKeypoint.new(1.00,c:Lerp(Color3.new(0,0,0),0.35)),})end       local _lastThemeUpdate=0 local _lastThemeColor=nil   _uicStroke=nil _uicAvatarStroke=nil _uicHandle=nil _uicLine=nil function updateAllUIThemeColors(color)local now=_tick()if color==_lastThemeColor and now-_lastThemeUpdate<0.1 then return end _lastThemeUpdate=now _lastThemeColor=color if progressFill then progressFill.BackgroundColor3=Color3.fromRGB(255,255,255)local grad=progressFill:FindFirstChildOfClass("UIGradient")if grad then grad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,255,255)),})grad.Rotation=0 end end if pbFrame then local border=pbFrame:FindFirstChild("OuterStroke")if border then border.Color=Color3.fromRGB(0,0,0)end if stealHud.stats and stealHud.stats.Parent then stealHud.stats.TextColor3=Color3.fromRGB(230,230,232)end if stealHud.ping and stealHud.ping.Parent then stealHud.ping.TextColor3=Color3.fromRGB(230,230,232)end pbFrame.BackgroundColor3=Color3.fromRGB(0,0,0)end if MVPUI.speedStroke and MVPUI.speedStroke.Parent then MVPUI.speedStroke.Color=color end if MVPUI.discordLabel and MVPUI.discordLabel.Parent then MVPUI.discordLabel.TextColor3=MVPUI.theme.accent end if _uicStroke then _uicStroke.Color=color end if _uicAvatarStroke then _uicAvatarStroke.Color=color end if _uicHandle then _uicHandle.TextColor3=Color3.fromRGB(255,140,0)end if _uicLine then _uicLine.BackgroundColor3=color end local function searchAndUpdateText(parent)for _,child in ipairs(parent:GetDescendants())do if child:IsA("TextLabel")then if child.Name=="DiscordText"then child.TextColor3=color local grad=child:FindFirstChildOfClass("UIGradient")if grad then grad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0.00,color),ColorSequenceKeypoint.new(0.30,Color3.fromRGB(200,200,200)),ColorSequenceKeypoint.new(0.50,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.new(0.70,Color3.fromRGB(200,200,200)),ColorSequenceKeypoint.new(1.00,color),})end elseif child.Name=="SpeedLabel"then local blue=Color3.fromRGB(85,170,255)child.TextColor3=blue local grad=child:FindFirstChildOfClass("UIGradient")if grad then grad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0.00,blue),ColorSequenceKeypoint.new(0.30,blue:Lerp(Color3.new(0.15,0.15,0.15),0.25)),ColorSequenceKeypoint.new(0.50,blue:Lerp(Color3.new(1,1,1),0.55)),ColorSequenceKeypoint.new(0.70,blue:Lerp(Color3.new(0.15,0.15,0.15),0.25)),ColorSequenceKeypoint.new(1.00,blue),})end end end if child:IsA("UIStroke")then if child.Color==Color3.fromRGB(180,180,190)then child.Color=color end end end end if gui then searchAndUpdateText(gui)end for _,tab in ipairs(tabButtons or{})do if MVPUI.styleTab then MVPUI.styleTab(tab)end end if _G.__MVPHubRefreshESPTheme then pcall(_G.__MVPHubRefreshESPTheme,color)end if main then local titleFrame=main:FindFirstChild("Frame")if titleFrame then for _,child in ipairs(titleFrame:GetDescendants())do if child:IsA("UIStroke")and child.Color==Color3.fromRGB(180,180,190)then child.Color=color end end end end if colorSelectorLabel then colorSelectorLabel.Text=currentColorTheme colorSelectorLabel.TextColor3=color end if MVPUI.__x._mvpHubStealSlide then MVPUI.__x._mvpHubStealSlide.BackgroundColor3=color local sg=MVPUI.__x._mvpHubStealSlide:FindFirstChildOfClass("UIGradient")if sg then sg.Color=mvpHubGradient(color)end local ss=MVPUI.__x._mvpHubStealSlide:FindFirstChildOfClass("UIStroke")if ss then ss.Color=color end end if miniBtn then local stroke=miniBtn:FindFirstChildOfClass("UIStroke")if stroke then stroke.Color=Color3.fromRGB(40,40,40)end end if MobilePanel then for _,btn in ipairs(MobilePanel:GetChildren())do if btn:IsA("TextButton")and btn:FindFirstChild("BtnGrad")then paintFloatingBtn(btn,btn:GetAttribute("MobActive")==true)end end end end  local TAG="LocalOutfit_"            local _originalAppearance=nil local function captureOriginalAppearance(char)if not char or _originalAppearance then return end local data={bodyColors=nil,shirt=nil,pants=nil,headMesh=nil,headTexture=nil,}local bc=char:FindFirstChildWhichIsA("BodyColors")if bc then data.bodyColors={head=bc.HeadColor3,torso=bc.TorsoColor3,leftArm=bc.LeftArmColor3,rightArm=bc.RightArmColor3,leftLeg=bc.LeftLegColor3,rightLeg=bc.RightLegColor3,}end local sh=char:FindFirstChildWhichIsA("Shirt")if sh then data.shirt=sh.ShirtTemplate end local pa=char:FindFirstChildWhichIsA("Pants")if pa then data.pants=pa.PantsTemplate end local head=char:FindFirstChild("Head")if head then local sm=head:FindFirstChildWhichIsA("SpecialMesh")if sm and sm.MeshType==Enum.MeshType.FileMesh then data.headMesh=sm.MeshId data.headTexture=sm.TextureId end end _originalAppearance=data end local function clearPreviousOutfitAssets(char)if not char then return end for _,child in ipairs(char:GetChildren())do if child.Name:sub(1,#TAG)==TAG or child.Name=="AuFfitAccessory"or child.Name=="BubbleSkinChanger_Hair"or child.Name=="Korblox_RightLeg"then pcall(function()child:Destroy()end)elseif child:IsA("CharacterMesh")and child.BodyPart==Enum.BodyPart.Head then pcall(function()child:Destroy()end)end end for _,part in ipairs(char:GetDescendants())do if part:IsA("BasePart")then local originalTransparency=part:GetAttribute("MVPHubOutfitOriginalTransparency")if originalTransparency~=nil then part.Transparency=originalTransparency part:SetAttribute("MVPHubOutfitOriginalTransparency",nil)end local originalLocalTransparency=part:GetAttribute("MVPHubOutfitOriginalLocalTransparency")if originalLocalTransparency~=nil then part.LocalTransparencyModifier=originalLocalTransparency part:SetAttribute("MVPHubOutfitOriginalLocalTransparency",nil)end end end if _originalAppearance and _originalAppearance.bodyColors then local bc=char:FindFirstChildWhichIsA("BodyColors")or Instance.new("BodyColors")local o=_originalAppearance.bodyColors bc.HeadColor3,bc.TorsoColor3=o.head,o.torso bc.LeftArmColor3,bc.RightArmColor3=o.leftArm,o.rightArm bc.LeftLegColor3,bc.RightLegColor3=o.leftLeg,o.rightLeg bc.Parent=char end local head=char:FindFirstChild("Head")if head and head:IsA("MeshPart")and head:GetAttribute("MVPHubOutfitModifiedMeshPart")then pcall(function()head.MeshId=head:GetAttribute("MVPHubOutfitOriginalMeshId")or""head.TextureID=head:GetAttribute("MVPHubOutfitOriginalTextureId")or""end)head:SetAttribute("MVPHubOutfitModifiedMeshPart",nil)head:SetAttribute("MVPHubOutfitOriginalMeshId",nil)head:SetAttribute("MVPHubOutfitOriginalTextureId",nil)elseif head then local specialMesh=head:FindFirstChildWhichIsA("SpecialMesh")if specialMesh and specialMesh:GetAttribute("MVPHubOutfitCreatedMesh")then specialMesh:Destroy()elseif specialMesh and specialMesh:GetAttribute("MVPHubOutfitModifiedMesh")then specialMesh.MeshId=specialMesh:GetAttribute("MVPHubOutfitOriginalMeshId")or""specialMesh.TextureId=specialMesh:GetAttribute("MVPHubOutfitOriginalTextureId")or""specialMesh:SetAttribute("MVPHubOutfitModifiedMesh",nil)specialMesh:SetAttribute("MVPHubOutfitOriginalMeshId",nil)specialMesh:SetAttribute("MVPHubOutfitOriginalTextureId",nil)end end end local function applyNoOutfit(char)if not char then char=LP.Character end if not char then return end for _,d in ipairs(char:GetChildren())do if d.Name:sub(1,#TAG)==TAG then pcall(function()d:Destroy()end)end end local oldAcc=char:FindFirstChild("AuFfitAccessory")if oldAcc then pcall(function()oldAcc:Destroy()end)end local oldKorblox=char:FindFirstChild("Korblox_RightLeg")if oldKorblox then pcall(function()oldKorblox:Destroy()end)end for _,d in ipairs(char:GetChildren())do if d:IsA("CharacterMesh")and d.BodyPart==Enum.BodyPart.Head then pcall(function()d:Destroy()end)end end local head=char:FindFirstChild("Head")if head then head.Transparency=0 head.CanCollide=true head.LocalTransparencyModifier=0 local face=head:FindFirstChild("face")if face then face.Transparency=0 end local sm=head:FindFirstChildWhichIsA("SpecialMesh")if sm then if _originalAppearance and _originalAppearance.headMesh then sm.MeshId=_originalAppearance.headMesh sm.TextureId=_originalAppearance.headTexture or""else pcall(function()sm:Destroy()end)end end end pcall(function()local neck=char:FindFirstChild("Neck")if neck then neck.Enabled=true end end)for _,partName in ipairs({"RightUpperLeg","RightLowerLeg","RightFoot"})do local limb=char:FindFirstChild(partName)if limb then limb.Transparency=0 end end if _originalAppearance and _originalAppearance.bodyColors then local bc=char:FindFirstChildWhichIsA("BodyColors")or Instance.new("BodyColors")local o=_originalAppearance.bodyColors bc.HeadColor3=o.head bc.TorsoColor3=o.torso bc.LeftArmColor3=o.leftArm bc.RightArmColor3=o.rightArm bc.LeftLegColor3=o.leftLeg bc.RightLegColor3=o.rightLeg bc.Parent=char end if _originalAppearance and _originalAppearance.shirt then local s=char:FindFirstChildWhichIsA("Shirt")or Instance.new("Shirt")s.ShirtTemplate=_originalAppearance.shirt s.Parent=char end if _originalAppearance and _originalAppearance.pants then local p=char:FindFirstChildWhichIsA("Pants")or Instance.new("Pants")p.PantsTemplate=_originalAppearance.pants p.Parent=char end for _,a in ipairs(char:GetChildren())do if a:IsA("Accessory")then local h=a:FindFirstChild("Handle")if h then h.Transparency=0 end end end for _,item in ipairs(char:GetChildren())do if item:IsA("Accessory")then for _,part in ipairs(item:GetDescendants())do if part:IsA("BasePart")then local original=part:GetAttribute("MVPHubOriginalTransparency")if original~=nil then part.Transparency=original;part:SetAttribute("MVPHubOriginalTransparency",nil)end local originalLocal=part:GetAttribute("MVPHubOriginalLocalTransparency")if originalLocal~=nil then part.LocalTransparencyModifier=originalLocal;part:SetAttribute("MVPHubOriginalLocalTransparency",nil)end end end elseif item:IsA("Shirt")then local original=item:GetAttribute("MVPHubOriginalTemplate")if original~=nil then item.ShirtTemplate=original;item:SetAttribute("MVPHubOriginalTemplate",nil)end elseif item:IsA("Pants")then local original=item:GetAttribute("MVPHubOriginalTemplate")if original~=nil then item.PantsTemplate=original;item:SetAttribute("MVPHubOriginalTemplate",nil)end elseif item:IsA("ShirtGraphic")then local original=item:GetAttribute("MVPHubOriginalGraphic")if original~=nil then item.Graphic=original;item:SetAttribute("MVPHubOriginalGraphic",nil)end end end end local OUTFITS={{label="OFF",customApply=applyNoOutfit},{accessory=10159600649,offset=_V3new(0,1,-0.2),shirt="http://www.roblox.com/asset/?id=9683332638",pants="http://www.roblox.com/asset/?id=93182020184041",headMesh="http://www.roblox.com/asset/?id=134079402",headTexture="http://www.roblox.com/asset/?id=133940918 ",korblox="none",label="Outfit 1",headlessKorblox=true},{accessory=1744060292,offset=_V3new(0,1.3,-0.2),shirt="http://www.roblox.com/asset/?id=9683332638",pants="http://www.roblox.com/asset/?id=93182020184041",headMesh="http://www.roblox.com/asset/?id=134079402",headTexture="http://www.roblox.com/asset/?id=133940918 ",korblox="none",label="Outfit 2",headlessKorblox=true},{bubbleShirt=18552805597,bubblePants=5414143509,bubbleHair=84008082880128,label="Outfit 5",headlessKorblox=false},}local currentOutfitIndex=1 local outfitSelectorLabel=nil VX7A={index=0,mod=nil,loading=false,busy=false,pending=nil,label=nil,labels={"OFF","ALIEN","OUTFIT","OUTFIT 2","OUTFIT 3","OUTFIT 4","OUTFIT 5","OUTFIT 6","NEW SKIN"},}VX7A.src=[==[local Players=game:GetService("Players")local UIS=game:GetService("UserInputService")local TweenService=game:GetService("TweenService")local InsertService=game:GetService("InsertService")local MarketplaceService=game:GetService("MarketplaceService")local HttpService=game:GetService("HttpService")local huiOk,huiResult=pcall(function()return gethui and gethui()end)local CoreGui=huiOk and huiResult or game:GetService("CoreGui")local LP=Players.LocalPlayer local OUTFITS={{id=10997283529,label="ALIEN",hideOriginal=false,hideOriginalHead=true,clearOriginalWearables=true,bodyItems={115566893133129,103980259507115,109790632200416,112532740065682,120301257476322},items={10997283529,125085889448130},},{label="OUTFIT",hideOriginal=false,clearOriginalWearables=true,bodyItems={115566893133129,103980259507115,109790632200416,112532740065682,120301257476322},items={125157548394108,123231522991173,74827642361405},},{label="OUTFIT 2",hideOriginal=false,clearOriginalWearables=true,bodyItems={115566893133129,103980259507115,109790632200416,112532740065682,120301257476322},scales={HeightScale=1,WidthScale=0.85,DepthScale=0.88,HeadScale=0.95,BodyTypeScale=1,ProportionScale=0.85},face=86109936998865,faceMode="decal",items={136644276218918,132022106987543,131740907052260},},{label="OUTFIT 3",hideOriginal=false,headless=true,clearOriginalWearables=true,bodyItems={115566893133129,103980259507115,109790632200416,112532740065682,120301257476322},scales={HeightScale=1,WidthScale=0.82,DepthScale=0.85,HeadScale=0.95,BodyTypeScale=1,ProportionScale=0.9},layeredPuffiness=0,items={119331031817124,84952305140948},},{label="OUTFIT 4",hideOriginal=false,headless=true,clearOriginalWearables=true,bodyItems={115566893133129,103980259507115,109790632200416,112532740065682,120301257476322},scales={HeightScale=1,WidthScale=0.82,DepthScale=0.85,HeadScale=0.95,BodyTypeScale=1,ProportionScale=0.9},layeredPuffiness=0,items={18902416696,17739456422,116750288839357,12842417046,122223069519702},},{label="OUTFIT 5",hideOriginal=false,clearOriginalWearables=true,items={13935333090,16110951997,10632503818},},{label="OUTFIT 6",hideOriginal=false,headless=true,clearOriginalWearables=true,items={74891470,4390891467,91274263831244,128424248603010,91151766440767,17044638424},},{label="NEW SKIN",localOnly=true,preserveRig=true,hideOriginal=false,hideLeftLeg=true,hideRightLeg=true,clearOriginalWearables=true,items={70414871864071,14863917259,133498027006138,82277826177074},accessorySlots={[70414871864071]=Enum.AccessoryType.Waist,[14863917259]=Enum.AccessoryType.Neck,[133498027006138]=Enum.AccessoryType.Shoulder,[82277826177074]=Enum.AccessoryType.Sweater},},}local BODY_PART_NAMES={Head=true,UpperTorso=true,LowerTorso=true,Torso=true,LeftUpperArm=true,LeftLowerArm=true,LeftHand=true,RightUpperArm=true,RightLowerArm=true,RightHand=true,LeftUpperLeg=true,LeftLowerLeg=true,LeftFoot=true,RightUpperLeg=true,RightLowerLeg=true,RightFoot=true,["Left Arm"]=true,["Right Arm"]=true,["Left Leg"]=true,["Right Leg"]=true,}local PART_NAME_ALIASES={["Korblox-Deathspeaker-Right-Leg"]="RightUpperLeg",}local state={enabled=false,selected=1,visuals={},hidden={},wearableConn=nil,headlessConn=nil,headlessLoop=nil,statsLoop=nil,savedWalkSpeed=nil,savedJumpPower=nil,originalDescription=nil,descriptionCharacter=nil,connections={},}local function currentCharacter()local character=LP.Character or LP.CharacterAdded:Wait()local humanoid=character:FindFirstChildOfClass("Humanoid")or character:WaitForChild("Humanoid",8)local root=character:FindFirstChild("HumanoidRootPart")or character:WaitForChild("HumanoidRootPart",8)return character,humanoid,root end local function restoreOriginalBody()for object,saved in pairs(state.hidden)do if object and object.Parent then pcall(function()if type(saved)=="table"and saved.basePart then object.LocalTransparencyModifier=saved.localTransparency object.Transparency=saved.transparency elseif type(saved)=="table"and saved.properties then for property,value in pairs(saved.properties)do object[property]=value end elseif type(saved)=="table"and saved.property then object[saved.property]=saved.value elseif object:IsA("BasePart")then object.LocalTransparencyModifier=saved elseif object:IsA("Decal")or object:IsA("Texture")then object.Transparency=saved end end)end end state.hidden={}end local stopHeadless local enforceHeadless local enforceStats local function clearVisuals()stopHeadless()if state.wearableConn then state.wearableConn:Disconnect()state.wearableConn=nil end for _,object in ipairs(state.visuals)do if object and object.Parent then pcall(function()object:Destroy()end)end end state.visuals={}restoreOriginalBody()end local function belongsToLocalVisual(object)for _,visual in ipairs(state.visuals)do if object==visual or object:IsDescendantOf(visual)then return true end end return false end local function hideOriginalBody(character)restoreOriginalBody()for _,object in ipairs(character:GetDescendants())do if not belongsToLocalVisual(object)then if object:IsA("BasePart")then state.hidden[object]=object.LocalTransparencyModifier object.LocalTransparencyModifier=1 elseif object:IsA("Decal")or object:IsA("Texture")then state.hidden[object]=object.Transparency object.Transparency=1 end end end end local function hideOriginalHead(character)local head=character:FindFirstChild("Head")if not head or not head:IsA("BasePart")then return end if state.hidden[head]==nil then state.hidden[head]={basePart=true,localTransparency=head.LocalTransparencyModifier,transparency=head.Transparency,}elseif type(state.hidden[head])~="table"then state.hidden[head]={basePart=true,localTransparency=state.hidden[head],transparency=head.Transparency,}end head.LocalTransparencyModifier=1 head.Transparency=1 for _,object in ipairs(head:GetDescendants())do if(object:IsA("Decal")or object:IsA("Texture"))and state.hidden[object]==nil then state.hidden[object]=object.Transparency object.Transparency=1 end end end local function hideLegSide(character,side)local names={side.."UpperLeg",side.."LowerLeg",side.."Foot",side.." Leg",side.."Toe"}for _,name in ipairs(names)do local part=character:FindFirstChild(name)if part and part:IsA("BasePart")then if state.hidden[part]==nil then state.hidden[part]={basePart=true,localTransparency=part.LocalTransparencyModifier,transparency=part.Transparency,}elseif type(state.hidden[part])~="table"then state.hidden[part]={basePart=true,localTransparency=state.hidden[part],transparency=part.Transparency,}end part.LocalTransparencyModifier=1 part.Transparency=1 end end end local function hideLeftLeg(character)hideLegSide(character,"Left")end local function hideRightLeg(character)hideLegSide(character,"Right")end stopHeadless=function()if state.headlessConn then pcall(state.headlessConn.Disconnect,state.headlessConn)state.headlessConn=nil end if state.headlessLoop then pcall(task.cancel,state.headlessLoop)state.headlessLoop=nil end if state.statsLoop then pcall(task.cancel,state.statsLoop)state.statsLoop=nil end end enforceHeadless=function(character,option)stopHeadless()if not option or not character or not(option.headless or option.hideLeftLeg or option.hideRightLeg)then return end if option.headless then hideOriginalHead(character)end if option.hideLeftLeg then hideLeftLeg(character)end if option.hideRightLeg then hideRightLeg(character)end state.headlessConn=character.ChildAdded:Connect(function(child)if child:IsA("BasePart")and(option.hideLeftLeg or option.hideRightLeg)then task.defer(function()if state.enabled and LP.Character==character then local active=OUTFITS[state.selected]if active.hideLeftLeg then hideLeftLeg(character)end if active.hideRightLeg then hideRightLeg(character)end end end)end if child.Name=="Head"and child:IsA("BasePart")and OUTFITS[state.selected].headless then task.defer(function()if state.enabled and LP.Character==character and OUTFITS[state.selected].headless then pcall(hideOriginalHead,character)end end)end end)state.headlessLoop=task.spawn(function()while state.enabled and LP.Character==character do local opt=OUTFITS[state.selected]if opt and opt.headless then local head=character:FindFirstChild("Head")if head and head:IsA("BasePart")and head.LocalTransparencyModifier<1 then pcall(hideOriginalHead,character)end end if opt and opt.hideLeftLeg then pcall(hideLeftLeg,character)end if opt and opt.hideRightLeg then pcall(hideRightLeg,character)end task.wait(0.6)end end)end enforceStats=function(character)if state.statsLoop then pcall(task.cancel,state.statsLoop)state.statsLoop=nil end state.statsLoop=task.spawn(function()while state.enabled and LP.Character==character do local humanoid=character:FindFirstChildOfClass("Humanoid")if humanoid then if state.savedWalkSpeed~=nil and humanoid.WalkSpeed~=state.savedWalkSpeed then humanoid.WalkSpeed=state.savedWalkSpeed end if state.savedJumpPower~=nil and humanoid.JumpPower~=state.savedJumpPower then humanoid.JumpPower=state.savedJumpPower end end task.wait(0.4)end end)end local function hideOriginalWearables(character,watchForNew)for _,child in ipairs(character:GetChildren())do if child:IsA("Shirt")or child:IsA("Pants")or child:IsA("ShirtGraphic")then if not child:GetAttribute("VX7LocalOnly")and state.hidden[child]==nil then local property=child:IsA("Shirt")and"ShirtTemplate"or child:IsA("Pants")and"PantsTemplate"or"Graphic"state.hidden[child]={property=property,value=child[property]}child[property]=""end end end for _,child in ipairs(character:GetDescendants())do if(child:IsA("Accessory")or child:IsA("Accoutrement"))and not child:GetAttribute("VX7LocalOnly")then local objects=child:GetDescendants()if child:IsA("BasePart")then table.insert(objects,child)end for _,object in ipairs(objects)do if object:IsA("BasePart")then local saved=state.hidden[object]if saved==nil then state.hidden[object]={basePart=true,localTransparency=object.LocalTransparencyModifier,transparency=object.Transparency,}elseif type(saved)~="table"then state.hidden[object]={basePart=true,localTransparency=saved,transparency=object.Transparency,}end object.LocalTransparencyModifier=1 object.Transparency=1 elseif(object:IsA("Decal")or object:IsA("Texture"))and state.hidden[object]==nil then state.hidden[object]=object.Transparency object.Transparency=1 elseif(object:IsA("ParticleEmitter")or object:IsA("Trail")or object:IsA("Beam"))and state.hidden[object]==nil then state.hidden[object]={property="Enabled",value=object.Enabled}object.Enabled=false end end end end if watchForNew and not state.wearableConn then state.wearableConn=character.DescendantAdded:Connect(function(object)if not state.enabled or not OUTFITS[state.selected].clearOriginalWearables then return end if object:IsA("Accessory")or object:IsA("Accoutrement")or object:FindFirstAncestorWhichIsA("Accessory")or object:FindFirstAncestorWhichIsA("Accoutrement")then task.defer(function()if state.enabled and character.Parent then hideOriginalWearables(character,false)end end)end end)end end local function loadAssetObjects(assetId)local insertOk,inserted=pcall(function()return InsertService:LoadAsset(assetId)end)if insertOk and inserted then return{inserted},"InsertService"end local objectOk,objects=pcall(function()return game:GetObjects("rbxassetid://"..assetId)end)if objectOk and objects and#objects>0 then return objects,"GetObjects"end return nil,tostring(inserted or objects or"unknown loading error")end local faceTextureCache={}local function resolveFaceTexture(faceId)if faceTextureCache[faceId]then return faceTextureCache[faceId]end local objects=loadAssetObjects(faceId)if objects then local texture for _,root in ipairs(objects)do local candidates={root}for _,object in ipairs(root:GetDescendants())do table.insert(candidates,object)end for _,object in ipairs(candidates)do if object:IsA("Decal")or object:IsA("Texture")then texture=object.Texture if texture and texture~=""then break end end end pcall(function()root:Destroy()end)if texture and texture~=""then break end end if texture and texture~=""then faceTextureCache[faceId]=texture return texture end end return"rbxassetid://"..tostring(faceId)end local function applyLocalFace(character,faceId)local head=character:FindFirstChild("Head")if not head then return false end local face=head:FindFirstChild("face")or head:FindFirstChildWhichIsA("Decal")if face and not face:IsA("Decal")then face=nil end if face then if state.hidden[face]==nil then state.hidden[face]={properties={Texture=face.Texture,Transparency=face.Transparency},}end else face=Instance.new("Decal")face.Name="face"face.Face=Enum.NormalId.Front face:SetAttribute("VX7LocalOnly",true)face.Parent=head table.insert(state.visuals,face)end face.Texture=resolveFaceTexture(faceId)face.Transparency=0 return true end local function applyLocalFaceStable(character,faceId)pcall(applyLocalFace,character,faceId)for _,delayTime in ipairs({0.2,0.8})do task.delay(delayTime,function()local option=OUTFITS[state.selected]if state.enabled and LP.Character==character and option and option.face==faceId then pcall(applyLocalFace,character,faceId)end end)end end local function findCharacterAttachment(character,name)for _,object in ipairs(character:GetDescendants())do if object:IsA("Attachment")and object.Name==name and not object:FindFirstAncestorWhichIsA("Accessory")then return object end end end local function sanitizeVisual(container)local objects=container:GetDescendants()if container:IsA("BasePart")then table.insert(objects,container)end for _,object in ipairs(objects)do if object:IsA("LuaSourceContainer")then object:Destroy()elseif object:IsA("BasePart")then object.Anchored=false object.CanCollide=false object.CanTouch=false object.CanQuery=false object.Massless=true object.CastShadow=false elseif object:IsA("JointInstance")and object.Name=="AccessoryWeld"then object:Destroy()end end end local function weldPart(part,target)local weld=Instance.new("WeldConstraint")weld.Name="VX7LocalVisualWeld"weld.Part0=target weld.Part1=part weld.Parent=part end local function countStackedAccessories(character,attachmentName)local count=0 for _,visual in ipairs(state.visuals)do if visual:IsA("Accessory")then local h=visual:FindFirstChild("Handle")or visual:FindFirstChildWhichIsA("BasePart",true)if h then for _,child in ipairs(h:GetChildren())do if child:IsA("Attachment")and child.Name==attachmentName then count=count+1 break end end end end end return count end local function attachAccessoryLocal(accessory,character,rootPart,assetId)local handle=accessory:FindFirstChild("Handle")or accessory:FindFirstChildWhichIsA("BasePart",true)if not handle then return false end sanitizeVisual(accessory)accessory.Name="VX7_LocalOutfit_"..tostring(assetId)accessory:SetAttribute("VX7AssetId",assetId)accessory:SetAttribute("VX7LocalOnly",true)local option=OUTFITS[state.selected]local slot=option and option.accessorySlots and option.accessorySlots[assetId]if slot then pcall(function()accessory.AccessoryType=slot end)end accessory.Parent=character local sourceAttachment for _,child in ipairs(handle:GetChildren())do if child:IsA("Attachment")and findCharacterAttachment(character,child.Name)then sourceAttachment=child break end end local targetAttachment=sourceAttachment and findCharacterAttachment(character,sourceAttachment.Name)local targetPart=targetAttachment and targetAttachment.Parent if targetAttachment and targetPart and targetPart:IsA("BasePart")then handle.CFrame=targetAttachment.WorldCFrame*sourceAttachment.CFrame:Inverse()local stacked=countStackedAccessories(character,sourceAttachment.Name)if stacked>0 then handle.CFrame=handle.CFrame*CFrame.new(0,stacked*0.15,0)end else targetPart=character:FindFirstChild("LowerTorso")or character:FindFirstChild("Torso")or rootPart if not targetPart then accessory:Destroy();return false end handle.CFrame=rootPart.CFrame end weldPart(handle,targetPart)table.insert(state.visuals,accessory)return true end local function attachLooseVisual(rootObject,character,rootPart,assetId,textureId,targetPart)local clone=rootObject:Clone()sanitizeVisual(clone)clone.Name="VX7_LocalOutfit_"..tostring(assetId)clone:SetAttribute("VX7AssetId",assetId)clone.Parent=character local parts={}if clone:IsA("BasePart")then table.insert(parts,clone)end for _,object in ipairs(clone:GetDescendants())do if object:IsA("BasePart")then table.insert(parts,object)end end if#parts==0 then clone:Destroy();return false end local anchor=targetPart or rootPart if textureId then for _,part in ipairs(parts)do if part:IsA("MeshPart")then pcall(function()part.TextureID="rbxassetid://"..tostring(textureId)end)end end end local pivot=clone:IsA("Model")and clone:GetPivot()or parts[1].CFrame for _,part in ipairs(parts)do local offset=pivot:ToObjectSpace(part.CFrame)part.CFrame=anchor.CFrame*offset weldPart(part,anchor)end table.insert(state.visuals,clone)return true end local function attachClassicClothingLocal(rootObject,character,assetId)local candidates={}if rootObject:IsA("Shirt")or rootObject:IsA("Pants")or rootObject:IsA("ShirtGraphic")then table.insert(candidates,rootObject)end for _,object in ipairs(rootObject:GetDescendants())do if object:IsA("Shirt")or object:IsA("Pants")or object:IsA("ShirtGraphic")then table.insert(candidates,object)end end local added=0 for _,source in ipairs(candidates)do for _,existing in ipairs(character:GetChildren())do if existing.ClassName==source.ClassName and not existing:GetAttribute("VX7LocalOnly")then local property=existing:IsA("Shirt")and"ShirtTemplate"or existing:IsA("Pants")and"PantsTemplate"or"Graphic"state.hidden[existing]={property=property,value=existing[property]}existing[property]=""end end local clone=source:Clone()clone.Name="VX7_LocalClothing_"..tostring(assetId)clone:SetAttribute("VX7AssetId",assetId)clone:SetAttribute("VX7LocalOnly",true)clone.Parent=character table.insert(state.visuals,clone)added=added+1 end return added end local function attachBodyPartsLocal(rootObject,character,assetId,textureId)local holder=Instance.new("Model")holder.Name="VX7_LocalBody_"..tostring(assetId)holder:SetAttribute("VX7AssetId",assetId)holder:SetAttribute("VX7LocalOnly",true)holder.Parent=character local bodyColors=rootObject:FindFirstChildOfClass("BodyColors")local colorProperties={Head="HeadColor",UpperTorso="TorsoColor",LowerTorso="TorsoColor",Torso="TorsoColor",LeftUpperArm="LeftArmColor",LeftLowerArm="LeftArmColor",LeftHand="LeftArmColor",["Left Arm"]="LeftArmColor",RightUpperArm="RightArmColor",RightLowerArm="RightArmColor",RightHand="RightArmColor",["Right Arm"]="RightArmColor",LeftUpperLeg="LeftLegColor",LeftLowerLeg="LeftLegColor",LeftFoot="LeftLegColor",["Left Leg"]="LeftLegColor",RightUpperLeg="RightLegColor",RightLowerLeg="RightLegColor",RightFoot="RightLegColor",["Right Leg"]="RightLegColor",}local added=0 local candidates={}if rootObject:IsA("BasePart")then table.insert(candidates,rootObject)end for _,object in ipairs(rootObject:GetDescendants())do if object:IsA("BasePart")and not object:FindFirstAncestorWhichIsA("Accessory")then table.insert(candidates,object)end end for _,source in ipairs(candidates)do local partName=source.Name if BODY_PART_NAMES[partName]then local target=character:FindFirstChild(partName)if not target then local alias=PART_NAME_ALIASES[partName]if alias then target=character:FindFirstChild(alias)end end if target and target:IsA("BasePart")then local clone=source:Clone()for _,child in ipairs(clone:GetDescendants())do if child:IsA("JointInstance")or child:IsA("Constraint")or child:IsA("LuaSourceContainer")then child:Destroy()end end sanitizeVisual(clone)clone.Name=source.Name if clone:IsA("MeshPart")and textureId then pcall(function()clone.TextureID="rbxassetid://"..tostring(textureId)end)end if bodyColors and colorProperties[source.Name]then pcall(function()clone.Color=bodyColors[colorProperties[source.Name]].Color end)end clone.CFrame=target.CFrame clone.Parent=holder weldPart(clone,target)added=added+1 end end end if added==0 then holder:Destroy();return 0 end table.insert(state.visuals,holder)return added end local assetInfoCache={}local ASSET_INFO_CACHE_FILE="MVPHubAvatarAssets.json"pcall(function()if isfile and readfile and isfile(ASSET_INFO_CACHE_FILE)then local decoded=HttpService:JSONDecode(readfile(ASSET_INFO_CACHE_FILE))if type(decoded)=="table"then for id,assetType in pairs(decoded)do local numericId=tonumber(id);local numericType=tonumber(assetType)if numericId and numericType then assetInfoCache[numericId]=numericType end end end end end)local assetInfoSaveQueued=false local function saveAssetInfoCache()if assetInfoSaveQueued or not writefile then return end assetInfoSaveQueued=true;task.delay(.4,function()assetInfoSaveQueued=false;pcall(function()local encoded={};for id,assetType in pairs(assetInfoCache)do encoded[tostring(id)]=assetType end writefile(ASSET_INFO_CACHE_FILE,HttpService:JSONEncode(encoded))end)end)end local bodyPropertyByType={[17]="Head",[27]="Torso",[28]="RightArm",[29]="LeftArm",[30]="LeftLeg",[31]="RightLeg",[79]="Head",}local bodyPartAnchorNames={[17]={"Head"},[79]={"Head"},[27]={"UpperTorso","Torso"},[28]={"RightUpperArm","Right Arm"},[29]={"LeftUpperArm","Left Arm"},[30]={"LeftUpperLeg","Left Leg"},[31]={"RightUpperLeg","Right Leg"},}local accessoryTypeByAssetType={[8]=Enum.AccessoryType.Hat,[41]=Enum.AccessoryType.Hair,[42]=Enum.AccessoryType.Face,[43]=Enum.AccessoryType.Neck,[44]=Enum.AccessoryType.Shoulder,[45]=Enum.AccessoryType.Front,[46]=Enum.AccessoryType.Back,[47]=Enum.AccessoryType.Waist,[64]=Enum.AccessoryType.TShirt,[65]=Enum.AccessoryType.Shirt,[66]=Enum.AccessoryType.Pants,[67]=Enum.AccessoryType.Jacket,[68]=Enum.AccessoryType.Sweater,[69]=Enum.AccessoryType.Shorts,[70]=Enum.AccessoryType.LeftShoe,[71]=Enum.AccessoryType.RightShoe,[72]=Enum.AccessoryType.DressSkirt,[76]=Enum.AccessoryType.Eyebrow,[77]=Enum.AccessoryType.Eyelash,}local function getAssetTypeId(assetId)if assetInfoCache[assetId]then return assetInfoCache[assetId]end local ok,info=pcall(MarketplaceService.GetProductInfo,MarketplaceService,assetId,Enum.InfoType.Asset)if ok and info and info.AssetTypeId then assetInfoCache[assetId]=info.AssetTypeId saveAssetInfoCache()return info.AssetTypeId end end local accessoryDescriptionProperties={"BackAccessory","FaceAccessory","FrontAccessory","HairAccessory","HatAccessory","NeckAccessory","ShouldersAccessory","WaistAccessory","TShirtAccessory","ShirtAccessory","PantsAccessory","JacketAccessory","SweaterAccessory","ShortsAccessory","DressSkirtAccessory","EyebrowAccessory","EyelashAccessory",}local function createDirectDescription(option,humanoid)local directOutfitId=option.outfitId local completeOutfitDescription if directOutfitId then local ok,outfitDescription=pcall(Players.GetHumanoidDescriptionFromOutfitId,Players,directOutfitId)if not ok or not outfitDescription then return nil end completeOutfitDescription=outfitDescription if not option.items and not option.face and not option.head then return outfitDescription end end local source=completeOutfitDescription or state.originalDescription if not source then local ok,applied=pcall(function()return humanoid:GetAppliedDescription()end)if not ok or not applied then return nil end source=applied end local description=source:Clone()if completeOutfitDescription then completeOutfitDescription:Destroy()end if not directOutfitId then description.Shirt=0 description.Pants=0 description.GraphicTShirt=0 for _,property in ipairs(accessoryDescriptionProperties)do pcall(function()description[property]=""end)end pcall(function()description:SetAccessories({},true)end)end local accessories={}if directOutfitId then pcall(function()accessories=description:GetAccessories(true)end)end local allItems={}for _,id in ipairs(option.bodyItems or{})do table.insert(allItems,id)end for _,id in ipairs(option.items or{})do table.insert(allItems,id)end for _,id in ipairs(allItems)do local assetTypeId=getAssetTypeId(id)if not assetTypeId then description:Destroy();return nil end local bodyProperty=bodyPropertyByType[assetTypeId]local accessoryType=accessoryTypeByAssetType[assetTypeId]if bodyProperty then description[bodyProperty]=id elseif assetTypeId==11 then description.Shirt=id elseif assetTypeId==12 then description.Pants=id elseif assetTypeId==1 then description.GraphicTShirt=id elseif assetTypeId==18 then description.Face=id elseif accessoryType then local accessory={AssetId=id,AccessoryType=accessoryType,Order=#accessories+1,}if assetTypeId>=64 and assetTypeId<=72 then accessory.IsLayered=true accessory.Puffiness=option.layeredPuffiness or 0 end table.insert(accessories,accessory)else description:Destroy()return nil end end if option.face then local faceTypeId=getAssetTypeId(option.face)local faceBodyProperty=faceTypeId and bodyPropertyByType[faceTypeId]local faceAccessoryType=faceTypeId and accessoryTypeByAssetType[faceTypeId]if option.faceMode=="decal"then if faceTypeId==18 then description.Face=option.face end elseif faceBodyProperty then description[faceBodyProperty]=option.face elseif faceAccessoryType then table.insert(accessories,{AssetId=option.face,AccessoryType=faceAccessoryType,Order=#accessories+1,})elseif faceTypeId==18 then description.Face=option.face end end if option.head then description.Head=option.head end for property,value in pairs(option.scales or{})do pcall(function()description[property]=value end)end if option.skinColor then for _,property in ipairs({"HeadColor","LeftArmColor","RightArmColor","LeftLegColor","RightLegColor","TorsoColor"})do description[property]=option.skinColor end end if#accessories>0 then local ok=pcall(function()description:SetAccessories(accessories,true)end)if not ok then description:Destroy();return nil end end return description end local statusText local function setStatus(text,good)if not statusText or not statusText.Parent then return end statusText.Text=text statusText.TextColor3=good and Color3.fromRGB(215,255,222)or Color3.fromRGB(190,190,198)end local function applyOutfit()local character,humanoid,rootPart=currentCharacter()if not character or not humanoid or not rootPart then setStatus("Character not found",false);return false end if state.descriptionCharacter~=character or not state.originalDescription then state.descriptionCharacter=character state.originalDescription=nil local ok,applied=pcall(function()return humanoid:GetAppliedDescription()end)if ok and applied then state.originalDescription=applied:Clone()end end clearVisuals()setStatus("Loading local visual...",false)local option=OUTFITS[state.selected]local assetId=option.id or option.outfitId state.skipDescriptionRestore=option.preserveRig==true if option.forceBodyParts or option.localOnly then setStatus("Local visual only (no rig change)...",false)end if(option.bodyItems or option.items or option.outfitId)and not option.forceBodyParts and not option.localOnly then setStatus(option.outfitId and"Loading complete outfit..."or"Applying outfit and complexion...",false)local description=createDirectDescription(option,humanoid)if description then local savedHead=character:FindFirstChild("Head")local savedHealth=humanoid.Health state.savedWalkSpeed=humanoid.WalkSpeed state.savedJumpPower=humanoid.JumpPower local savedCFrame=rootPart.CFrame local savedVelocity=rootPart.AssemblyLinearVelocity local ok=pcall(function()humanoid:ApplyDescription(description)end)if not ok then ok=pcall(function()humanoid:ApplyDescriptionReset(description)end)end description:Destroy()if ok then local currentHumanoid=character:FindFirstChildOfClass("Humanoid")local currentRoot=character:FindFirstChild("HumanoidRootPart")if currentHumanoid and savedHealth>0 then currentHumanoid.Health=math.min(savedHealth,currentHumanoid.MaxHealth)end if currentRoot then currentRoot.CFrame=savedCFrame currentRoot.AssemblyLinearVelocity=savedVelocity currentRoot.AssemblyAngularVelocity=Vector3.zero end if option.face then local faceTypeId=getAssetTypeId(option.face)if option.faceMode=="decal"or not faceTypeId or faceTypeId==18 then applyLocalFaceStable(character,option.face)end end state.enabled=true enforceStats(character)enforceHeadless(character,option)if option.hideLeftLeg then hideLeftLeg(character)end if option.hideRightLeg then hideRightLeg(character)end if option.head and character:FindFirstChild("Head")==savedHead then hideOriginalHead(character)end setStatus(option.label.." applied - native avatar method",true)return true end end setStatus("Native apply failed; using visual fallback...",false)end local assetIds={}for _,id in ipairs(option.items or{})do table.insert(assetIds,id)end if option.head then table.insert(assetIds,option.head)end if#assetIds==0 and assetId and not option.outfitId then table.insert(assetIds,assetId)end local fallbackFaceType=option.face and getAssetTypeId(option.face)local faceIsAccessory=option.faceMode~="decal"and fallbackFaceType and accessoryTypeByAssetType[fallbackFaceType]~=nil if faceIsAccessory then table.insert(assetIds,option.face)end local attached,expected=0,0 local lastError expected=expected+(option.face and not faceIsAccessory and 1 or 0)for _,currentAssetId in ipairs(assetIds)do local objects,method=loadAssetObjects(currentAssetId)if objects then for _,loadedRoot in ipairs(objects)do local rootAttached=false local bodyPartsAttached=false local classics={}if loadedRoot:IsA("Shirt")or loadedRoot:IsA("Pants")or loadedRoot:IsA("ShirtGraphic")then table.insert(classics,loadedRoot)end for _,object in ipairs(loadedRoot:GetDescendants())do if object:IsA("Shirt")or object:IsA("Pants")or object:IsA("ShirtGraphic")then table.insert(classics,object)end end local accessories={}if loadedRoot:IsA("Accessory")then table.insert(accessories,loadedRoot)else for _,object in ipairs(loadedRoot:GetDescendants())do if object:IsA("Accessory")then table.insert(accessories,object:Clone())end end end local assetTypeId=getAssetTypeId(currentAssetId)local isBodyPartAsset=assetTypeId~=nil and bodyPropertyByType[assetTypeId]~=nil local bodyCandidates=0 local wantsBodyParts=not loadedRoot:IsA("Accessory")and(option.hideOriginal or option.hideOriginalHead or currentAssetId==option.head or(option.forceBodyParts and isBodyPartAsset))if wantsBodyParts then local candidates={}if loadedRoot:IsA("BasePart")then table.insert(candidates,loadedRoot)end for _,object in ipairs(loadedRoot:GetDescendants())do if object:IsA("BasePart")and not object:FindFirstAncestorWhichIsA("Accessory")then table.insert(candidates,object)end end for _,object in ipairs(candidates)do if BODY_PART_NAMES[object.Name]or PART_NAME_ALIASES[object.Name]then bodyCandidates=bodyCandidates+1 end end end expected=expected+#classics+#accessories+bodyCandidates if#accessories==0 and#classics==0 and bodyCandidates==0 then expected=expected+1 end if#classics>0 then local ok,result=pcall(attachClassicClothingLocal,loadedRoot,character,currentAssetId)if ok and result and result>0 then attached=attached+result;rootAttached=true end end if wantsBodyParts and bodyCandidates>0 then local ok,result=pcall(attachBodyPartsLocal,loadedRoot,character,currentAssetId,option.headTexture)if ok and result and result>0 then attached=attached+result rootAttached=true bodyPartsAttached=true end end for _,accessory in ipairs(accessories)do local ok,result=pcall(attachAccessoryLocal,accessory,character,rootPart,currentAssetId)if ok and result then attached=attached+1 rootAttached=true else pcall(function()accessory:Destroy()end)end end if not rootAttached and not bodyPartsAttached and#accessories==0 and#classics==0 then local headAnchor=character:FindFirstChild("Head")local anchor=rootPart if currentAssetId==option.head then anchor=headAnchor elseif isBodyPartAsset then local anchorNames=bodyPartAnchorNames[assetTypeId]if anchorNames then for _,name in ipairs(anchorNames)do local target=character:FindFirstChild(name)if target and target:IsA("BasePart")then anchor=target;break end end end end local ok,result=pcall(attachLooseVisual,loadedRoot,character,rootPart,currentAssetId,option.headTexture,anchor)if ok and result then attached=attached+1 end end if loadedRoot.Parent==nil and not table.find(state.visuals,loadedRoot)then pcall(function()loadedRoot:Destroy()end)end end else lastError=method end end local faceApplied=false if option.face and not faceIsAccessory then local ok,result=pcall(applyLocalFace,character,option.face)faceApplied=ok and result==true end local headlessApplied=false if option.headless then enforceHeadless(character,option)headlessApplied=true end local legApplied=false if option.hideLeftLeg then hideLeftLeg(character)legApplied=true end if option.hideRightLeg then hideRightLeg(character)legApplied=true end local totalItems=expected local loadedItems=attached+(faceApplied and 1 or 0)state.enabled=attached>0 or faceApplied or headlessApplied or legApplied if state.enabled then if option.preserveRig and(option.hideLeftLeg or option.hideRightLeg)then enforceHeadless(character,option)end if option.hideOriginal then hideOriginalBody(character)end if option.hideOriginalHead then hideOriginalHead(character)end if option.head then hideOriginalHead(character)end if option.clearOriginalWearables then hideOriginalWearables(character,true)end setStatus(string.format("%s fallback - %d/%d items",option.label,loadedItems,totalItems),loadedItems==totalItems)else setStatus("Could not attach outfit - "..tostring(lastError or"no 3D parts"),false)end return state.enabled end local function restoreOriginalDescription()local description=state.originalDescription local character=LP.Character local humanoid=character and character:FindFirstChildOfClass("Humanoid")if description and humanoid and character==state.descriptionCharacter and not state.skipDescriptionRestore then local clone=description:Clone()local ok=pcall(function()humanoid:ApplyDescription(clone)end)if not ok then pcall(function()humanoid:ApplyDescriptionReset(clone)end)end clone:Destroy()end if state.originalDescription then state.originalDescription:Destroy()end state.originalDescription=nil state.descriptionCharacter=nil state.skipDescriptionRestore=false end local function removeOutfit()state.enabled=false clearVisuals()restoreOriginalDescription()setStatus("Local visual removed",true)end return{outfits=OUTFITS,apply=function(index)state.selected=math.clamp(math.floor(tonumber(index)or 1),1,#OUTFITS)return applyOutfit()end,remove=removeOutfit,description=function(index)local character=LP.Character local humanoid=character and character:FindFirstChildOfClass("Humanoid")local option=OUTFITS[math.clamp(math.floor(tonumber(index)or 1),1,#OUTFITS)]if not humanoid or not option then return nil end local strict=createDirectDescription(option,humanoid)if strict then return strict end local ok,applied=pcall(function()return humanoid:GetAppliedDescription()end)if not ok or not applied then return nil end local description=applied:Clone();applied:Destroy()description.Shirt=0;description.Pants=0;description.GraphicTShirt=0 for _,property in ipairs(accessoryDescriptionProperties)do pcall(function()description[property]=""end)end pcall(function()description:SetAccessories({},true)end)local accessories={};local all={}for _,id in ipairs(option.bodyItems or{})do table.insert(all,id)end for _,id in ipairs(option.items or{})do table.insert(all,id)end for _,id in ipairs(all)do local assetTypeId=getAssetTypeId(id);local bodyProperty=assetTypeId and bodyPropertyByType[assetTypeId];local accessoryType=assetTypeId and accessoryTypeByAssetType[assetTypeId]if bodyProperty then description[bodyProperty]=id elseif assetTypeId==11 then description.Shirt=id elseif assetTypeId==12 then description.Pants=id elseif assetTypeId==1 then description.GraphicTShirt=id elseif assetTypeId==18 then description.Face=id elseif accessoryType then table.insert(accessories,{AssetId=id,AccessoryType=accessoryType,Order=#accessories+1,IsLayered=assetTypeId>=64 and assetTypeId<=72,Puffiness=option.layeredPuffiness or 0})end end if option.face then local faceType=getAssetTypeId(option.face);if faceType==18 then description.Face=option.face elseif faceType and bodyPropertyByType[faceType]then description[bodyPropertyByType[faceType]]=option.face elseif faceType and accessoryTypeByAssetType[faceType]then table.insert(accessories,{AssetId=option.face,AccessoryType=accessoryTypeByAssetType[faceType],Order=#accessories+1})end end if option.head then description.Head=option.head end for property,value in pairs(option.scales or{})do pcall(function()description[property]=value end)end if#accessories>0 then pcall(function()description:SetAccessories(accessories,true)end)end return description end,previewModel=function(index)local option=OUTFITS[math.clamp(math.floor(tonumber(index)or 1),1,#OUTFITS)];local character=LP.Character if not option or not character then return nil end local oldArchivable=character.Archivable;character.Archivable=true;local ok,clone=pcall(function()return character:Clone()end);character.Archivable=oldArchivable if not ok or not clone then return nil end for _,child in ipairs(clone:GetChildren())do if child:IsA("Accessory")or child:IsA("Accoutrement")or child:IsA("Shirt")or child:IsA("Pants")or child:IsA("ShirtGraphic")or child:IsA("CharacterMesh")or child:IsA("Tool")then child:Destroy()end end for _,object in ipairs(clone:GetDescendants())do if object:IsA("LuaSourceContainer")then object:Destroy()elseif object:IsA("BasePart")then object.Transparency=object.Name=="HumanoidRootPart"and 1 or 0;object.LocalTransparencyModifier=0 end end local root=clone:FindFirstChild("HumanoidRootPart")or clone:FindFirstChild("LowerTorso")or clone:FindFirstChild("Torso")if not root then clone:Destroy();return nil end local savedVisuals,savedHidden,savedWearable=state.visuals,state.hidden,state.wearableConn;state.visuals={};state.hidden={};state.wearableConn=nil local ids={};for _,id in ipairs(option.bodyItems or{})do table.insert(ids,id)end;for _,id in ipairs(option.items or{})do table.insert(ids,id)end if option.head then table.insert(ids,option.head)end;if option.face and option.faceMode~="decal"then table.insert(ids,option.face)end for _,id in ipairs(ids)do local objects=loadAssetObjects(id)if objects then for _,loadedRoot in ipairs(objects)do pcall(attachClassicClothingLocal,loadedRoot,clone,id)local accessories={};if loadedRoot:IsA("Accessory")then table.insert(accessories,loadedRoot)else for _,object in ipairs(loadedRoot:GetDescendants())do if object:IsA("Accessory")then table.insert(accessories,object:Clone())end end end for _,accessory in ipairs(accessories)do pcall(attachAccessoryLocal,accessory,clone,root,id)end local isBody=table.find(option.bodyItems or{},id)~=nil or id==option.head if isBody then pcall(attachBodyPartsLocal,loadedRoot,clone,id,option.headTexture)end if loadedRoot.Parent and not table.find(state.visuals,loadedRoot)then pcall(function()loadedRoot:Destroy()end)end end end end state.visuals,state.hidden,state.wearableConn=savedVisuals,savedHidden,savedWearable if option.face and option.faceMode=="decal"then local head=clone:FindFirstChild("Head");if head then local face=head:FindFirstChild("face")or head:FindFirstChildWhichIsA("Decal");if not face then face=Instance.new("Decal");face.Name="face";face.Face=Enum.NormalId.Front;face.Parent=head end;face.Texture=resolveFaceTexture(option.face);face.Transparency=0 end end if option.headless or option.hideOriginalHead then local head=clone:FindFirstChild("Head");if head then head.Transparency=1;for _,v in ipairs(head:GetDescendants())do if v:IsA("Decal")or v:IsA("Texture")then v.Transparency=1 end end end end if option.hideRightLeg then for _,name in ipairs({"RightUpperLeg","RightLowerLeg","RightFoot","Right Leg"})do local part=clone:FindFirstChild(name);if part then part.Transparency=1 end end end return clone end,cleanup=function()state.enabled=false clearVisuals()restoreOriginalDescription()end,}]==]function VX7A.load()if VX7A.mod then return VX7A.mod end if VX7A.loading or type(loadstring)~="function"then return nil end VX7A.loading=true local ok,fn=pcall(loadstring,VX7A.src)if ok and type(fn)=="function"then local ok2,res=pcall(fn)if ok2 and type(res)=="table"then VX7A.mod=res end end VX7A.loading=false return VX7A.mod end function VX7A.setLabel()if VX7A.label and VX7A.label.Parent then VX7A.label.Text=VX7A.labels[VX7A.index+1]or"OFF"end end function VX7A.stop()VX7A.pending=nil if VX7A.index~=0 then VX7A.index=0 local m=VX7A.mod if m and m.remove then pcall(m.remove)end end VX7A.setLabel()end function VX7A.apply(index)index=math.clamp(math.floor(tonumber(index)or 0),0,#VX7A.labels-1)if index==0 then VX7A.stop()return end local m=VX7A.load()if not m or type(m.apply)~="function"then warn("[GARAMA] No se pudo cargar el modulo de avatares VX7 (loadstring no disponible).")VX7A.setLabel()return end if VX7A.busy then VX7A.pending=index;VX7A.index=index;VX7A.setLabel()return end if currentOutfitIndex~=1 then currentOutfitIndex=1 pcall(function()applyOutfitByIndex(1)end)if outfitSelectorLabel then outfitSelectorLabel.Text=OUTFITS[1].label end end VX7A.index=index VX7A.setLabel()VX7A.busy=true task.spawn(function()pcall(m.apply,index)VX7A.busy=false local nxt=VX7A.pending VX7A.pending=nil if nxt and nxt~=0 and VX7A.index==nxt then VX7A.apply(nxt)end end)end pcall(function()LP.CharacterAdded:Connect(function()if _G.MVPHubSession~=_mySession or VX7A.index==0 then return end task.delay(1.5,function()if _G.MVPHubSession==_mySession and VX7A.index~=0 then VX7A.apply(VX7A.index)end end)end)end)local function loadObjectsStd(id)local ok,res=pcall(function()return game:GetObjects("rbxassetid://"..tostring(id))end)if ok and typeof(res)=="table"and#res>0 then return res end ok,res=pcall(function()return game:GetService("InsertService"):LoadAsset(id)end)if ok and res then return{res}end return nil end local function resolveBubbleTemplate(id,className,propertyName)local fallback="rbxassetid://"..tostring(id)local ok,objects=pcall(function()return game:GetObjects(fallback)end)if ok and objects and objects[1]then local item=objects[1]local obj=item:IsA(className)and item or item:FindFirstChildWhichIsA(className,true)if obj and obj[propertyName]and obj[propertyName]~=""then fallback=obj[propertyName]end for _,v in ipairs(objects)do pcall(function()v:Destroy()end)end end return fallback end local function addBubbleHair(char,assetId)local head=char and char:FindFirstChild("Head")if not head then return false end local objects=loadObjectsStd(assetId)if not objects or not objects[1]then return false end local source=objects[1]local accessory=source:IsA("Accessory")and source or source:FindFirstChildWhichIsA("Accessory",true)if not accessory then for _,v in ipairs(objects)do pcall(function()v:Destroy()end)end return false end local hair=accessory:Clone()hair.Name="BubbleSkinChanger_Hair"for _,part in ipairs(hair:GetDescendants())do if part:IsA("BasePart")then part.Anchored=false;part.CanCollide=false;part.Massless=true;part.LocalTransparencyModifier=0 end end local humanoid=char:FindFirstChildOfClass("Humanoid")local ok=pcall(function()if humanoid then humanoid:AddAccessory(hair)else hair.Parent=char end end)if not ok then pcall(function()hair:Destroy()end)end for _,v in ipairs(objects)do pcall(function()v:Destroy()end)end return ok end local function applyHeadlessKorblox(char)if not char then return end pcall(function()LP.CharacterAvatarType=Enum.AvatarType.R6 end)local head=char:FindFirstChild("Head")if head then if head:GetAttribute("MVPHubOutfitOriginalTransparency")==nil then head:SetAttribute("MVPHubOutfitOriginalTransparency",head.Transparency)head:SetAttribute("MVPHubOutfitOriginalLocalTransparency",head.LocalTransparencyModifier)end head.Transparency=1 head.CanCollide=false head.LocalTransparencyModifier=1 local face=head:FindFirstChild("face")if face then face.Transparency=1 end end pcall(function()local neck=char:FindFirstChild("Neck")if neck then neck.Enabled=false end end)for _,v in pairs(char:GetChildren())do if v:IsA("Accessory")then local w=v:FindFirstChildWhichIsA("Weld")or v:FindFirstChildWhichIsA("WeldConstraint")or v:FindFirstChildWhichIsA("Motor6D")if w then local p0,p1=w.Part0,w.Part1 if(p0 and p0.Name=="Head")or(p1 and p1.Name=="Head")then for _,part in ipairs(v:GetDescendants())do if part:IsA("BasePart")then if part:GetAttribute("MVPHubOutfitOriginalTransparency")==nil then part:SetAttribute("MVPHubOutfitOriginalTransparency",part.Transparency)part:SetAttribute("MVPHubOutfitOriginalLocalTransparency",part.LocalTransparencyModifier)end part.Transparency=1 part.LocalTransparencyModifier=1 end end end end end end local rightLegConfig={id="rbxassetid://139607718",targetBodyPart="RightUpperLeg",partsToHide={"RightUpperLeg","RightLowerLeg","RightFoot"},scale=_V3new(1,1,1),offset=_CFnew(0,0,0)}local targetPart=char:FindFirstChild(rightLegConfig.targetBodyPart)if targetPart then local oldAsset=char:FindFirstChild("Korblox_RightLeg")if oldAsset then oldAsset:Destroy()end for _,partName in ipairs(rightLegConfig.partsToHide)do local limb=char:FindFirstChild(partName)if limb and limb:IsA("BasePart")then if limb:GetAttribute("MVPHubOutfitOriginalTransparency")==nil then limb:SetAttribute("MVPHubOutfitOriginalTransparency",limb.Transparency)end limb.Transparency=1 end end local success,objects=pcall(function()return game:GetObjects(rightLegConfig.id)end)if success and objects and#objects>0 then local assetModel=objects[1]assetModel.Name="Korblox_RightLeg"local mainMesh=assetModel:IsA("BasePart")and assetModel or assetModel:FindFirstChildWhichIsA("BasePart",true)if mainMesh then mainMesh.Size=mainMesh.Size*rightLegConfig.scale mainMesh.CanCollide=false mainMesh.CFrame=targetPart.CFrame*rightLegConfig.offset local weld=Instance.new("WeldConstraint")weld.Part0=targetPart weld.Part1=mainMesh weld.Parent=mainMesh assetModel.Parent=char end end end end function applyOutfitByIndex(index)local cfg=OUTFITS[index]if not cfg then return end local char=LP.Character if not char then return end clearPreviousOutfitAssets(char)for _,item in ipairs(char:GetChildren())do if item:IsA("Accessory")and item.Name:sub(1,#TAG)~=TAG then for _,part in ipairs(item:GetDescendants())do if part:IsA("BasePart")then if part:GetAttribute("MVPHubOriginalTransparency")==nil then part:SetAttribute("MVPHubOriginalTransparency",part.Transparency)part:SetAttribute("MVPHubOriginalLocalTransparency",part.LocalTransparencyModifier)end part.Transparency=1 part.LocalTransparencyModifier=1 end end elseif item:IsA("Shirt")then if item:GetAttribute("MVPHubOriginalTemplate")==nil then item:SetAttribute("MVPHubOriginalTemplate",item.ShirtTemplate)end item.ShirtTemplate=""elseif item:IsA("Pants")then if item:GetAttribute("MVPHubOriginalTemplate")==nil then item:SetAttribute("MVPHubOriginalTemplate",item.PantsTemplate)end item.PantsTemplate=""elseif item:IsA("ShirtGraphic")then if item:GetAttribute("MVPHubOriginalGraphic")==nil then item:SetAttribute("MVPHubOriginalGraphic",item.Graphic)end item.Graphic=""end end if cfg.customApply then cfg.customApply(char)if outfitSelectorLabel then outfitSelectorLabel.Text=cfg.label end return end if cfg.bubbleShirt then local s=char:FindFirstChildWhichIsA("Shirt")or Instance.new("Shirt")s.Name="BubbleSkinChanger_Shirt"s.ShirtTemplate=resolveBubbleTemplate(cfg.bubbleShirt,"Shirt","ShirtTemplate")s.Parent=char local p=char:FindFirstChildWhichIsA("Pants")or Instance.new("Pants")p.Name="BubbleSkinChanger_Pants"p.PantsTemplate=resolveBubbleTemplate(cfg.bubblePants,"Pants","PantsTemplate")p.Parent=char addBubbleHair(char,cfg.bubbleHair)if outfitSelectorLabel then outfitSelectorLabel.Text=cfg.label end return end char:WaitForChild("Head",5)local head=char:FindFirstChild("Head")if not head then return end for _,d in ipairs(char:GetChildren())do if d:IsA("CharacterMesh")and d.BodyPart==Enum.BodyPart.Head then pcall(function()d:Destroy()end)end end local done=false if head:IsA("MeshPart")then done=pcall(function()if not head:GetAttribute("MVPHubOutfitModifiedMeshPart")then head:SetAttribute("MVPHubOutfitOriginalMeshId",head.MeshId)head:SetAttribute("MVPHubOutfitOriginalTextureId",head.TextureID)head:SetAttribute("MVPHubOutfitModifiedMeshPart",true)end head.MeshId=cfg.headMesh head.TextureID=cfg.headTexture or""end)end if not done then local sm=head:FindFirstChildWhichIsA("SpecialMesh")if not sm then sm=Instance.new("SpecialMesh")sm:SetAttribute("MVPHubOutfitCreatedMesh",true)elseif not sm:GetAttribute("MVPHubOutfitModifiedMesh")then sm:SetAttribute("MVPHubOutfitOriginalMeshId",sm.MeshId)sm:SetAttribute("MVPHubOutfitOriginalTextureId",sm.TextureId)sm:SetAttribute("MVPHubOutfitModifiedMesh",true)end sm.Parent=head sm.MeshType=Enum.MeshType.FileMesh sm.MeshId=cfg.headMesh sm.TextureId=cfg.headTexture or""end if cfg.shirt then local s=char:FindFirstChildWhichIsA("Shirt")or Instance.new("Shirt")s.Name="Shirt"s.ShirtTemplate=cfg.shirt s.Parent=char end if cfg.pants then local p=char:FindFirstChildWhichIsA("Pants")or Instance.new("Pants")p.Name="Pants"p.PantsTemplate=cfg.pants p.Parent=char end local old=char:FindFirstChild("AuFfitAccessory")if old then old:Destroy()end if cfg.accessory and head then local objs=loadObjectsStd(cfg.accessory)if objs then local handle for _,o in ipairs(objs)do if o:IsA("BasePart")then handle=o;break end local f=o:FindFirstChildWhichIsA("BasePart",true)if f then handle=f;break end end if handle then local h=handle:Clone()h.Name="AuFfitAccessory"h.CanCollide=false h.Anchored=false h.Massless=true h.Parent=char local weld=Instance.new("Weld")weld.Part0=head weld.Part1=h weld.C0=_CFnew(cfg.offset)weld.Parent=h end for _,o in ipairs(objs)do pcall(function()o:Destroy()end)end end end if cfg.headlessKorblox then applyHeadlessKorblox(char)else if char then local head2=char:FindFirstChild("Head")if head2 then head2.Transparency=0 head2.CanCollide=true head2.LocalTransparencyModifier=0 local face2=head2:FindFirstChild("face")if face2 then face2.Transparency=0 end end pcall(function()local neck=char:FindFirstChild("Neck")if neck then neck.Enabled=true end end)for _,partName in ipairs({"RightUpperLeg","RightLowerLeg","RightFoot"})do local limb=char:FindFirstChild(partName)if limb then limb.Transparency=0 end end local oldKorblox=char:FindFirstChild("Korblox_RightLeg")if oldKorblox then oldKorblox:Destroy()end end end if outfitSelectorLabel then outfitSelectorLabel.Text=cfg.label end end speedMode=false antiRagdollMode="off"antiDieEnabled=false antiBatEnabled=false antiFlingEnabled=false jumpEnabled=false laggerToggled=false laggerCarryToggled=false medusaCounterEnabled=false batCounterEnabled=false unwalkEnabled=false autoLeftEnabled=false autoRightEnabled=false autoBatEnabled=false dropMode=1 antiLagEnabled=false removeAccessoriesEnabled=false stretchEnabled=false stretchFOV=120 uiLocked=false mobileButtonsLocked=false uiScaleValue=90 -- drag enabled by default espEnabled=false espLineEnabled=false vividGraphicsEnabled=false _vividEffects={}setVividVisual=nil hideButtonsEnabled=false setHideButtonsVisual=nil bodyLockEnabled=false bodyLockRange=20 bodyLockRangeBox=nil _bodyLockConn=nil _blSuppressCount=0 _blWasEnabled=false _blRestoreTimer=nil _blSmoothRestore=false savedProgressBarPos=nil savedButtonPositions={}savedMobilePanelPos=nil neonWeatherEnabled=false skyTheme="Off"skySelectorLabel=nil currentAnimPack="Off"originalTryardAnims=nil tryardHeartbeatConn=nil animSelectorLabel=nil lastMoveDir=_V3zero local CoreGui=game:GetService("CoreGui")local InfiniteJump={enabled=false,mode="hold",jumpPower=55,minVelocity=35,fallClamp=-120,jumpConn=nil,heartbeatConn=nil,presimConn=nil,}local function applyInfJumpBoost(root)if not root then return end local velocity=root.AssemblyLinearVelocity if velocity.Y<InfiniteJump.minVelocity then root.AssemblyLinearVelocity=_V3new(velocity.X,InfiniteJump.jumpPower,velocity.Z)end if velocity.Y<InfiniteJump.fallClamp then root.AssemblyLinearVelocity=_V3new(velocity.X,InfiniteJump.fallClamp,velocity.Z)end end local function onJumpRequest()if not InfiniteJump.enabled then return end local char=LP.Character if not char then return end local root=char:FindFirstChild("HumanoidRootPart")if root then pcall(function()root.AssemblyLinearVelocity=_V3new(root.AssemblyLinearVelocity.X,InfiniteJump.jumpPower,root.AssemblyLinearVelocity.Z)end)end end local function onPreSimulation()if not InfiniteJump.enabled then return end if InfiniteJump.mode~="hold"then return end local char=LP.Character if not char then return end local hum=char:FindFirstChildOfClass("Humanoid")local root=char:FindFirstChild("HumanoidRootPart")if not hum or not root then return end local held=UIS:IsKeyDown(Enum.KeyCode.Space)or UIS:IsKeyDown(Enum.KeyCode.ButtonA)or(hum.Jump==true)if held then applyInfJumpBoost(root)else local v=root.AssemblyLinearVelocity if v.Y<InfiniteJump.fallClamp then root.AssemblyLinearVelocity=_V3new(v.X,InfiniteJump.fallClamp,v.Z)end end end local function connectEvents()if InfiniteJump.jumpConn then InfiniteJump.jumpConn:Disconnect()end if InfiniteJump.heartbeatConn then InfiniteJump.heartbeatConn:Disconnect()end if InfiniteJump.presimConn then InfiniteJump.presimConn:Disconnect()end InfiniteJump.jumpConn=UIS.JumpRequest:Connect(onJumpRequest)InfiniteJump.presimConn=RunService.PreSimulation:Connect(onPreSimulation)end function InfiniteJump.start()if InfiniteJump.enabled then return end InfiniteJump.enabled=true connectEvents()end function InfiniteJump.stop()InfiniteJump.enabled=false if InfiniteJump.jumpConn then InfiniteJump.jumpConn:Disconnect();InfiniteJump.jumpConn=nil end if InfiniteJump.heartbeatConn then InfiniteJump.heartbeatConn:Disconnect();InfiniteJump.heartbeatConn=nil end if InfiniteJump.presimConn then InfiniteJump.presimConn:Disconnect();InfiniteJump.presimConn=nil end end function InfiniteJump.setJumpPower(power)power=tonumber(power)or 55 InfiniteJump.jumpPower=_clamp(power,10,200)end function InfiniteJump.setMode(mode)InfiniteJump.mode=mode=="manual"and"manual"or"hold"end function InfiniteJump.isRunning()return InfiniteJump.enabled==true end InfiniteJump.stop()function getActiveMoveSpeed()if useVenixCarryEngine and MVPVenixCarry and MVPVenixCarry:isRunning()then return MVPVenixCarry:getActiveSpeed()end if laggerCarryToggled then return LAGGER_CARRY_SPEED elseif laggerToggled then return LAGGER_SPEED elseif speedMode then return CS else return NS end end   local _s2VelState={root=nil,v=_V3zero}local _velChecked=setmetatable({},{__mode="k"})local _hookedVelParts={}local _velocityHook=_G.__MVPVelocityHook or{hooked=false,roots=setmetatable({},{__mode="k"})}_G.__MVPVelocityHook=_velocityHook local function _hookVelHRP(root)if not root then return end _s2VelState.root=root _velChecked[root]=true _velocityHook.roots[root]=true if _velocityHook.hooked then return end if type(getrawmetatable)~="function"or type(setreadonly)~="function"or type(newcclosure)~="function"or type(checkcaller)~="function"then return end pcall(function()local mt=getrawmetatable(root)if not mt then return end local oldIndex=rawget(mt,"__index")if type(oldIndex)~="function"and type(oldIndex)~="table"then return end local function original(obj,key)if type(oldIndex)=="function"then return oldIndex(obj,key)end return oldIndex[key]end setreadonly(mt,false)mt.__index=newcclosure(function(obj,key)if not checkcaller()and _velocityHook.roots[obj]and(key=="AssemblyLinearVelocity"or key=="Velocity")then local real=original(obj,key)if real and real.Magnitude>20 then return real.Unit*20 end return real end return original(obj,key)end)setreadonly(mt,true)_velocityHook.hooked=true end)end local function _setupVelChecked(character)_velocityHook.roots=setmetatable({},{__mode="k"})_velChecked=setmetatable({},{__mode="k"})if not character then _s2VelState.root=nil;return nil end local root=character:WaitForChild("HumanoidRootPart",5)if root then _s2VelState.root=root;_velChecked[root]=true;_velocityHook.roots[root]=true end return root end if LP.Character then _hookVelHRP(_setupVelChecked(LP.Character))end local function _isRagdollState(hum)if not hum then return true end local state=hum:GetState()return hum.PlatformStand or state==Enum.HumanoidStateType.Physics or state==Enum.HumanoidStateType.Ragdoll or state==Enum.HumanoidStateType.FallingDown end local function _applyVelocitySpeed(direction,speed,root)if not root or not root.Parent then return end if autoBatEnabled or TPBatState.enabled or((_G.__MVPHubIsBatBypass and _G.__MVPHubIsBatBypass())or(_G.__MVPHubIsBatV3 and _G.__MVPHubIsBatV3()))then return end if type(speed)~="number"or speed~=speed or speed<=0 or speed==math.huge then return end local y=root.AssemblyLinearVelocity.Y if direction and direction.Magnitude>0.05 then pcall(function()root:SetNetworkOwner(LP)end)local unit=direction.Unit root.AssemblyLinearVelocity=_V3new(unit.X*speed,y,unit.Z*speed)else root.AssemblyLinearVelocity=_V3new(0,y,0)end _G.__RivalHubLiveSpeed={t=os.clock(),v=speed}end   MVPVenixCarry={normalSpeed=NS,carrySpeed=CS,laggerSpeed=LAGGER_SPEED,laggerCarrySpeed=LAGGER_CARRY_SPEED,speedToggled=false,laggerMode=0,softStealEnabled=false,softStealRadius=10,softStealSpeed=30,softStealLatched=false,_isCarrying=false,_lastCarryCheck=0,_lvBoost=nil,_lvAtt=nil,_blockedTime=0,_maxForce=2200,_freeForce=500,_heartbeatConn=nil,_softStealScanner=nil,_softStealAnimals={},_softStealScanning=false,_state=nil,_dropInProgress=false,_batAimbotToggled=false,_rayParams=nil,_rayFilter=nil,_rayFilterTime=0,isCarrying=function(self)local now=_tick()if now-(self._lastCarryCheck or 0)<0.1 then return self._isCarrying end self._lastCarryCheck=now local character=LP.Character if not character then self._isCarrying=false return false end local humanoid=character:FindFirstChildOfClass("Humanoid")local walkSpeed=humanoid and humanoid.WalkSpeed or 16 local isCarrying=walkSpeed<25 and walkSpeed>0 local ok,result=pcall(function()return LP:GetAttribute("Stealing")end)ok=ok and result==true local isEnabled=false if ok then isEnabled=true end local ok2,result2=pcall(function()return character:GetAttribute("Stealing")end)if ok2 and result2==true then isEnabled=true end if not isEnabled then for _,name in ipairs({"Carrying","IsCarrying","Grabbed","Holding","StealHold","HasGrab",})do local instance=character:FindFirstChild(name)if instance then if instance:IsA("BoolValue")and instance.Value or instance:IsA("ObjectValue")and instance.Value or instance:IsA("StringValue")and instance.Value~=""then isEnabled=true break end end end end self._isCarrying=isCarrying or isEnabled return self._isCarrying end,getActiveSpeed=function(self)if self._state and(self._state.autoLeftEnabled or self._state.autoRightEnabled)then return self.normalSpeed end if self.softStealEnabled then local _,distance=self:getNearestSoftStealAnimal(self.softStealRadius)if distance and distance<=self.softStealRadius then self.softStealLatched=true return self.softStealSpeed end if self.softStealLatched and self:isCarrying()then return self.softStealSpeed end self.softStealLatched=false end if self.laggerMode==1 then return self.laggerSpeed end if self.laggerMode==2 then return self.laggerCarrySpeed end if self.speedToggled then return self.carrySpeed end return self.normalSpeed end,getStatus=function(self)if not(self._state and(self._state.autoLeftEnabled or self._state.autoRightEnabled))then if self.softStealEnabled then local _,distance=self:getNearestSoftStealAnimal(self.softStealRadius)if distance and distance<=self.softStealRadius or self.softStealLatched and self:isCarrying()then return"AUTO CARRY",self.softStealSpeed end end if self.laggerMode==1 then return"LAGGER",self.laggerSpeed end if self.laggerMode==2 then return"LAGGER CARRY",self.laggerCarrySpeed end if self.speedToggled then return"CARRY",self.carrySpeed end return"NORMAL",self.normalSpeed end return"NORMAL",self.normalSpeed end,}do local function destroyLV()if MVPVenixCarry._lvBoost and MVPVenixCarry._lvBoost.Parent then pcall(function()MVPVenixCarry._lvBoost:Destroy()end)end if MVPVenixCarry._lvAtt and MVPVenixCarry._lvAtt.Parent then pcall(function()MVPVenixCarry._lvAtt:Destroy()end)end MVPVenixCarry._lvBoost=nil MVPVenixCarry._lvAtt=nil end local function setupLV(parent)if MVPVenixCarry._lvBoost and MVPVenixCarry._lvBoost.Parent==parent then return end destroyLV()local attachment=Instance.new("Attachment")attachment.Parent=parent local linearVelocity=Instance.new("LinearVelocity")linearVelocity.Name="MVPCarryBoost"attachment.Name="MVPCarryAttachment"linearVelocity.Attachment0=attachment linearVelocity.VelocityConstraintMode=Enum.VelocityConstraintMode.Plane linearVelocity.PrimaryTangentAxis=_V3new(1,0,0)linearVelocity.SecondaryTangentAxis=_V3new(0,0,1)linearVelocity.MaxForce=MVPVenixCarry._maxForce linearVelocity.PlaneVelocity=Vector2.zero linearVelocity.RelativeTo=Enum.ActuatorRelativeTo.World linearVelocity.Parent=parent MVPVenixCarry._lvAtt=attachment MVPVenixCarry._lvBoost=linearVelocity pcall(function()parent:SetNetworkOwner(LP)end)end MVPVenixCarry.scanSoftStealAnimals=function(self)self._softStealAnimals={}local plots=Workspace:FindFirstChild("Plots")if not plots then return end for _,child in ipairs(plots:GetChildren())do if child:IsA("Model")then local animalPodiums=child:FindFirstChild("AnimalPodiums")if animalPodiums then for _,child2 in ipairs(animalPodiums:GetChildren())do if child2:IsA("Model")then local base=child2:FindFirstChild("Base")base=base and base:FindFirstChild("Spawn")if base then table.insert(self._softStealAnimals,{plot=child.Name,slot=child2.Name,worldPosition=base.Position,uid=child.Name.."_"..child2.Name,})end end end end end end end MVPVenixCarry.startSoftStealScanner=function(callback)if callback._softStealScanner then return end callback._softStealScanning=true callback:scanSoftStealAnimals()local accumulator=0 callback._softStealScanner=RunService.Heartbeat:Connect(function(dt)accumulator=accumulator+dt if accumulator<0.2 then return end accumulator=0 if not callback._softStealScanning then return end callback:scanSoftStealAnimals()end)end MVPVenixCarry.stopSoftStealScanner=function(self)self._softStealScanning=false if self._softStealScanner then self._softStealScanner:Disconnect()self._softStealScanner=nil end end MVPVenixCarry.getNearestSoftStealAnimal=function(self,radius)local character=LP.Character if character then character=character:FindFirstChild("HumanoidRootPart")or character:FindFirstChild("UpperTorso")end if not character then return nil,_huge end local softStealAnimals=self._softStealAnimals local position=character.Position local bestDistance=_huge local animals=nil for i=1,#softStealAnimals do local rootPart=softStealAnimals[i]if rootPart.worldPosition then local dx=position.X-rootPart.worldPosition.X local dy=position.Y-rootPart.worldPosition.Y local dz=position.Z-rootPart.worldPosition.Z local distance=_sqrt(dx*dx+dy*dy+dz*dz)if distance<bestDistance then bestDistance=distance animals=rootPart end end end if radius and bestDistance>radius then return nil,bestDistance end return animals,bestDistance end MVPVenixCarry.updateMovement=function(self,deltaTime)local character=LP.Character if not character then return end local humanoidRootPart=character:FindFirstChild("HumanoidRootPart")local humanoid=character:FindFirstChildOfClass("Humanoid")if not humanoidRootPart or not humanoid or humanoid.Health<=0 then return end local speed=self:getActiveSpeed()local moveDirection=humanoid.MoveDirection local moving=moveDirection.Magnitude>0.1 local unit=nil if moving then if not self._rayParams then self._rayParams=_RayParams_new()self._rayParams.FilterType=Enum.RaycastFilterType.Exclude self._rayFilter={}self._rayFilterTime=0 end local now=_tick()if now-self._rayFilterTime>1 then self._rayFilterTime=now local rayFilter=self._rayFilter while#rayFilter>0 do rayFilter[#rayFilter]=nil end rayFilter[1]=character local plist=_GetPlayersCached()for i=1,#plist do local p=plist[i]if p.Character then rayFilter[#rayFilter+1]=p.Character end end self._rayParams.FilterDescendantsInstances=rayFilter else local rayFilter=self._rayFilter local found=false for i=1,#rayFilter do if rayFilter[i]==character then found=true break end end if not found then rayFilter[1]=character self._rayParams.FilterDescendantsInstances=rayFilter end end local unit2=_V3new(moveDirection.X,0,moveDirection.Z).Unit local rayParams=self._rayParams local hit=Workspace:Raycast(humanoidRootPart.Position+_V3new(0,1,0),unit2*2.5,rayParams)local canCollide=hit and hit.Instance and hit.Instance.CanCollide unit=nil if canCollide then local nf=_V3new(hit.Normal.X,0,hit.Normal.Z)unit=nil if nf.Magnitude>0.7 then unit=nf.Unit end end end local hVelocity=_V3new(humanoidRootPart.AssemblyLinearVelocity.X,0,humanoidRootPart.AssemblyLinearVelocity.Z)local blocked=unit~=nil or moving and hVelocity.Magnitude<2 if blocked then for _,child in ipairs(character:GetChildren())do if child:IsA("Model")then for _,descendant in ipairs(child:GetDescendants())do if descendant:IsA("BasePart")and descendant.CanCollide then descendant.CanCollide=false end end end end for _,name in ipairs({"Carrying","IsCarrying","Grabbed","Holding","StealHold","HasGrab",})do local instance=character:FindFirstChild(name)if instance and instance:IsA("ObjectValue")and instance.Value and instance.Value:IsA("Model")then for _,descendant in ipairs(instance.Value:GetDescendants())do if descendant:IsA("BasePart")and descendant.CanCollide then descendant.CanCollide=false end end end end end local state=humanoid:GetState()if not(state==Enum.HumanoidStateType.Physics or state==Enum.HumanoidStateType.Ragdoll or state==Enum.HumanoidStateType.FallingDown or self._dropInProgress or self._batAimbotToggled)then if not MVPVenixCarry._lvBoost or MVPVenixCarry._lvBoost.Parent~=humanoidRootPart then setupLV(humanoidRootPart)end local lvBoost=MVPVenixCarry._lvBoost if lvBoost then if not lvBoost.Enabled then lvBoost.Enabled=true end if 0.1<moveDirection.Magnitude then local unit2=_V3new(moveDirection.X,0,moveDirection.Z).Unit if unit then local wanted=unit2*speed local along=wanted-unit*wanted:Dot(unit)if along.Magnitude<0.5 then lvBoost.PlaneVelocity=Vector2.zero else lvBoost.PlaneVelocity=Vector2.new(along.X,along.Z)end else lvBoost.PlaneVelocity=Vector2.new(unit2.X*speed,unit2.Z*speed)end else lvBoost.PlaneVelocity=Vector2.zero end if blocked then self._blockedTime=self._blockedTime+(deltaTime or 0.016)else self._blockedTime=0 end if self._blockedTime>0.35 then if lvBoost.MaxForce~=self._freeForce then lvBoost.MaxForce=self._freeForce end elseif lvBoost.MaxForce~=self._maxForce then lvBoost.MaxForce=self._maxForce end end elseif MVPVenixCarry._lvBoost then MVPVenixCarry._lvBoost.PlaneVelocity=Vector2.zero if MVPVenixCarry._lvBoost.Enabled then MVPVenixCarry._lvBoost.Enabled=false end end end MVPVenixCarry.start=function(deltaTime236)if deltaTime236._heartbeatConn then return end deltaTime236._heartbeatConn=RunService.Heartbeat:Connect(function(deltaTime)if _mySession~=_G.MVPHubSession then deltaTime236:stop();return end deltaTime236.normalSpeed=NS deltaTime236.carrySpeed=CS deltaTime236.laggerSpeed=LAGGER_SPEED deltaTime236.laggerCarrySpeed=LAGGER_CARRY_SPEED deltaTime236.speedToggled=speedMode deltaTime236.laggerMode=laggerCarryToggled and 2 or(laggerToggled and 1 or 0)deltaTime236._state={autoLeftEnabled=autoLeftEnabled,autoRightEnabled=autoRightEnabled}deltaTime236._dropInProgress=dropActive or _G.IsDropping or autoLeftEnabled or autoRightEnabled deltaTime236._batAimbotToggled=autoBatEnabled or TPBatState.enabled or((_G.__MVPHubIsBatBypass and _G.__MVPHubIsBatBypass())or(_G.__MVPHubIsBatV3 and _G.__MVPHubIsBatV3())) deltaTime236:updateMovement(deltaTime)end)if deltaTime236.softStealEnabled then deltaTime236:startSoftStealScanner()end print("[CarrySystem] Activado")end MVPVenixCarry.stop=function(self)if self._heartbeatConn then self._heartbeatConn:Disconnect()self._heartbeatConn=nil end self:stopSoftStealScanner()destroyLV()self.softStealLatched=false print("[CarrySystem] Desactivado")end end         MVPVenixCarry.setSoftStealSpeed=function(self,value)self.softStealSpeed=_clamp(value,1,500)end MVPVenixCarry.setSoftStealRadius=function(self,value)self.softStealRadius=_clamp(value,1,200)end MVPVenixCarry.toggleCarryMode=function(self)self.speedToggled=not self.speedToggled end   MVPVenixCarry.toggleLaggerMode=function(self)if self.laggerMode==0 then self.laggerMode=1 elseif self.laggerMode==1 then self.laggerMode=2 else self.laggerMode=0 end end MVPVenixCarry.setSoftStealEnabled=function(self,softStealEnabled)self.softStealEnabled=softStealEnabled if softStealEnabled then self:startSoftStealScanner()else self:stopSoftStealScanner()self.softStealLatched=false end end   MVPVenixCarry.isRunning=function(self)return self._heartbeatConn~=nil end   ANIM_PACKS={["Zombie"]={idle1="rbxassetid://616158929",idle2="rbxassetid://616160636",walk="rbxassetid://616168032",run="rbxassetid://616163682",jump="rbxassetid://616161997",fall="rbxassetid://616157476",climb="rbxassetid://616156119",swim="rbxassetid://616165109",swimidle="rbxassetid://616166655"},["Ninja"]={idle1="rbxassetid://656117400",idle2="rbxassetid://656117400",walk="rbxassetid://656121766",run="rbxassetid://656118852",jump="rbxassetid://656117878",fall="rbxassetid://656115606",climb="rbxassetid://656114359",swim="rbxassetid://656117400",swimidle="rbxassetid://656117400"},["Knight"]={idle1="rbxassetid://657595757",idle2="rbxassetid://657595757",walk="rbxassetid://657552124",run="rbxassetid://657564596",jump="rbxassetid://658409194",fall="rbxassetid://657600338",climb="rbxassetid://658360781",swim="rbxassetid://657595757",swimidle="rbxassetid://657595757"},["Elder"]={idle1="rbxassetid://845397899",idle2="rbxassetid://845397899",walk="rbxassetid://845403856",run="rbxassetid://845386501",jump="rbxassetid://845398858",fall="rbxassetid://845397673",climb="rbxassetid://845392038",swim="rbxassetid://845397899",swimidle="rbxassetid://845397899"},["Levitate"]={idle1="rbxassetid://616006778",idle2="rbxassetid://616006778",walk="rbxassetid://616013216",run="rbxassetid://616013216",jump="rbxassetid://616008936",fall="rbxassetid://616005863",climb="rbxassetid://616003713",swim="rbxassetid://616006778",swimidle="rbxassetid://616006778"},["Astronaut"]={idle1="rbxassetid://891621366",idle2="rbxassetid://891621366",walk="rbxassetid://891636393",run="rbxassetid://891636393",jump="rbxassetid://891627522",fall="rbxassetid://891617961",climb="rbxassetid://891609353",swim="rbxassetid://891621366",swimidle="rbxassetid://891621366"},["Pirate"]={idle1="rbxassetid://750781874",idle2="rbxassetid://750781874",walk="rbxassetid://750785693",run="rbxassetid://750783738",jump="rbxassetid://750782230",fall="rbxassetid://750780242",climb="rbxassetid://750779899",swim="rbxassetid://750781874",swimidle="rbxassetid://750781874"},["Toy"]={idle1="rbxassetid://782841498",idle2="rbxassetid://782841498",walk="rbxassetid://782843345",run="rbxassetid://782842708",jump="rbxassetid://782847020",fall="rbxassetid://782846423",climb="rbxassetid://782843869",swim="rbxassetid://782841498",swimidle="rbxassetid://782841498"},["Vampire"]={idle1="rbxassetid://1083445855",idle2="rbxassetid://1083445855",walk="rbxassetid://1083473930",run="rbxassetid://1083462077",jump="rbxassetid://1083455352",fall="rbxassetid://1083443587",climb="rbxassetid://1083439238",swim="rbxassetid://1083445855",swimidle="rbxassetid://1083445855"},["Werewolf"]={idle1="rbxassetid://1083195517",idle2="rbxassetid://1083195517",walk="rbxassetid://1083178339",run="rbxassetid://1083216690",jump="rbxassetid://1083218792",fall="rbxassetid://1083189019",climb="rbxassetid://1083182000",swim="rbxassetid://1083195517",swimidle="rbxassetid://1083195517"},["Rthro"]={idle1="rbxassetid://2510196951",idle2="rbxassetid://2510196951",walk="rbxassetid://2510202577",run="rbxassetid://2510198475",jump="rbxassetid://2510197830",fall="rbxassetid://2510195892",climb="rbxassetid://2510192778",swim="rbxassetid://2510196951",swimidle="rbxassetid://2510196951"},["Stylish"]={idle1="rbxassetid://616136790",idle2="rbxassetid://616136790",walk="rbxassetid://616146177",run="rbxassetid://616140816",jump="rbxassetid://616139451",fall="rbxassetid://616134815",climb="rbxassetid://616133594",swim="rbxassetid://616136790",swimidle="rbxassetid://616136790"},}ANIM_PACK_ORDER={{"Off","Off"},{"Zombie","Zombie"},{"Ninja","Ninja"},{"Knight","Knight"},{"Elder","Elder"},{"Levitate","Levitate"},{"Astronaut","Astronaut"},{"Pirate","Pirate"},{"Toy","Toy"},{"Vampire","Vampire"},{"Werewolf","Werewolf"},{"Rthro","Rthro"},{"Stylish","Stylish"}}local function isPackAnim(id)for _,pack in pairs(ANIM_PACKS)do for _,v in pairs(pack)do if v==id then return true end end end return false end local function saveOriginalAnims(char)local animate=char:FindFirstChild("Animate")if not animate then return end local function g(obj)return obj and obj.AnimationId or nil end local ids={idle1=g(animate.idle and animate.idle.Animation1),idle2=g(animate.idle and animate.idle.Animation2),walk=g(animate.walk and animate.walk.WalkAnim),run=g(animate.run and animate.run.RunAnim),jump=g(animate.jump and animate.jump.JumpAnim),fall=g(animate.fall and animate.fall.FallAnim),climb=g(animate.climb and animate.climb.ClimbAnim),swim=g(animate.swim and animate.swim.Swim),swimidle=g(animate.swimidle and animate.swimidle.SwimIdle),}if not isPackAnim(ids.walk)then originalTryardAnims=ids end end local function applyAnimPack(packName)currentAnimPack=packName if animSelectorLabel then animSelectorLabel.Text=packName end if packName=="Off"then if originalTryardAnims and LP.Character then local animate=LP.Character:FindFirstChild("Animate")if animate then local function s(obj,id)if obj then obj.AnimationId=id end end s(animate.idle and animate.idle.Animation1,originalTryardAnims.idle1)s(animate.idle and animate.idle.Animation2,originalTryardAnims.idle2)s(animate.walk and animate.walk.WalkAnim,originalTryardAnims.walk)s(animate.run and animate.run.RunAnim,originalTryardAnims.run)s(animate.jump and animate.jump.JumpAnim,originalTryardAnims.jump)s(animate.fall and animate.fall.FallAnim,originalTryardAnims.fall)s(animate.climb and animate.climb.ClimbAnim,originalTryardAnims.climb)s(animate.swim and animate.swim.Swim,originalTryardAnims.swim)s(animate.swimidle and animate.swimidle.SwimIdle,originalTryardAnims.swimidle)end end if tryardHeartbeatConn then tryardHeartbeatConn:Disconnect();tryardHeartbeatConn=nil end return end local pack=ANIM_PACKS[packName]if not pack then return end if tryardHeartbeatConn then tryardHeartbeatConn:Disconnect()end tryardHeartbeatConn=RunService.Heartbeat:Connect(function()local c=LP.Character if not c then return end local animate=c:FindFirstChild("Animate")if not animate then return end local function s(obj,id)if obj then obj.AnimationId=id end end s(animate.idle and animate.idle.Animation1,pack.idle1)s(animate.idle and animate.idle.Animation2,pack.idle2)s(animate.walk and animate.walk.WalkAnim,pack.walk)s(animate.run and animate.run.RunAnim,pack.run)s(animate.jump and animate.jump.JumpAnim,pack.jump)s(animate.fall and animate.fall.FallAnim,pack.fall)s(animate.climb and animate.climb.ClimbAnim,pack.climb)s(animate.swim and animate.swim.Swim,pack.swim)s(animate.swimidle and animate.swimidle.SwimIdle,pack.swimidle)end)end local function startAnimPack(packName)local char=LP.Character if char then saveOriginalAnims(char)applyAnimPack(packName)local hum=char:FindFirstChildOfClass("Humanoid")if hum then for _,track in ipairs(hum:GetPlayingAnimationTracks())do track:Stop(0)end hum:ChangeState(Enum.HumanoidStateType.Running)end else applyAnimPack(packName)end currentAnimPack=packName end local function stopAnimPack()currentAnimPack="Off"if animSelectorLabel then animSelectorLabel.Text="Off"end applyAnimPack("Off")end DEFAULT_KB={DropBrainrot={kb=Enum.KeyCode.X,gp=nil},AutoLeft={kb=Enum.KeyCode.Z,gp=nil},AutoRight={kb=Enum.KeyCode.C,gp=nil},AutoBat={kb=Enum.KeyCode.E,gp=nil},TPFloor={kb=Enum.KeyCode.F,gp=nil},GuiHide={kb=Enum.KeyCode.LeftControl,gp=nil},CarryToggle={kb=Enum.KeyCode.Q,gp=nil},LaggerMode={kb=Enum.KeyCode.R,gp=nil},BatBypass={kb=Enum.KeyCode.V,gp=nil},InstaReset={kb=Enum.KeyCode.H,gp=nil},BatV3={kb=Enum.KeyCode.B,gp=nil},SpeedMode={kb=Enum.KeyCode.G,gp=nil},}KB={DropBrainrot={kb=DEFAULT_KB.DropBrainrot.kb,gp=DEFAULT_KB.DropBrainrot.gp},AutoLeft={kb=DEFAULT_KB.AutoLeft.kb,gp=DEFAULT_KB.AutoLeft.gp},AutoRight={kb=DEFAULT_KB.AutoRight.kb,gp=DEFAULT_KB.AutoRight.gp},TPFloor={kb=DEFAULT_KB.TPFloor.kb,gp=DEFAULT_KB.TPFloor.gp},GuiHide={kb=DEFAULT_KB.GuiHide.kb,gp=DEFAULT_KB.GuiHide.gp},CarryToggle={kb=DEFAULT_KB.CarryToggle.kb,gp=DEFAULT_KB.CarryToggle.gp},LaggerMode={kb=DEFAULT_KB.LaggerMode.kb,gp=DEFAULT_KB.LaggerMode.gp},BatBypass={kb=DEFAULT_KB.BatBypass.kb,gp=DEFAULT_KB.BatBypass.gp},InstaReset={kb=DEFAULT_KB.InstaReset.kb,gp=DEFAULT_KB.InstaReset.gp},BatV3={kb=DEFAULT_KB.BatV3.kb,gp=DEFAULT_KB.BatV3.gp},SpeedMode={kb=DEFAULT_KB.SpeedMode.kb,gp=DEFAULT_KB.SpeedMode.gp},}_isResetting=false _lastSavedJSON=nil _isLoading=false CONFIG={AUTO_STEAL_ENABLED=false,STEAL_RANGE=61,}local Steal={AutoStealEnabled=false,StealRadius=CONFIG.STEAL_RANGE,StealDuration=1.3,Mode="NX1",Data=setmetatable({},{__mode="k"})}
do
local ReplicatedStorageS=game:GetService("ReplicatedStorage")
local STOP_FRACTION=0.74
local HOLD_MARGIN=0.05
local STOP_RADIUS=9
local WAIT_APPROACH=1.5
local SCAN_INTERVAL=0.05
local isStealing=false
local generation=0
local ragdollConn=nil
local function setBar(p,state)
 pcall(updateStealProgress,p,state)
end
local function myRoot()
 local character=LP.Character
 return character and character:FindFirstChild("HumanoidRootPart")
end
local function isMyPlot(plot)
 local sign=plot:FindFirstChild("PlotSign")
 local yourBase=sign and sign:FindFirstChild("YourBase")
 return yourBase~=nil and yourBase:IsA("BillboardGui") and yourBase.Enabled==true
end
local cache,cacheAt={},0
local function rebuildCache()
 cache,cacheAt={},tick()
 local plotsFolder=Workspace:FindFirstChild("Plots")
 if not plotsFolder then return end
 for _,plot in ipairs(plotsFolder:GetChildren())do
  if not isMyPlot(plot)then
   local podiums=plot:FindFirstChild("AnimalPodiums")
   if podiums then
    for _,podium in ipairs(podiums:GetChildren())do
     local base=podium:FindFirstChild("Base")
     local spawnPart=base and base:FindFirstChild("Spawn")
     if spawnPart then cache[#cache+1]={part=spawnPart,name=podium.Name}end
    end
   end
  end
 end
end
local function findNearest()
 local root=myRoot()
 if not root then return end
 if tick()-cacheAt>1 then rebuildCache()end
 local radius=Steal.StealRadius
 local pos=root.Position
 local best,bestDist,bestName=nil,math.huge,nil
 for _,entry in ipairs(cache)do
  local spawnPart=entry.part
  if spawnPart.Parent then
   local dist=(spawnPart.Position-pos).Magnitude
   if dist<bestDist and dist<=radius then
    local attachment=spawnPart:FindFirstChild("PromptAttachment")
    if attachment then
     for _,child in ipairs(attachment:GetChildren())do
      if child:IsA("ProximityPrompt")and child.Enabled and child.ActionText and child.ActionText:find("Steal")then
       best,bestDist,bestName=child,dist,entry.name
       break
      end
     end
    end
   end
  end
 end
 return best,bestName
end
local function doSteal(prompt,podiumName)
 if isStealing then return end
 local data=Steal.Data[prompt]
 if not data then
  data={hold={},trigger={},ready=true}
  Steal.Data[prompt]=data
  pcall(function()
   if type(getconnections)=="function"then
    for _,c in ipairs(getconnections(prompt.PromptButtonHoldBegan))do
     if c.Function then data.hold[#data.hold+1]=c.Function end
    end
    for _,c in ipairs(getconnections(prompt.Triggered))do
     if c.Function then data.trigger[#data.trigger+1]=c.Function end
    end
   end
  end)
 end
 if not data.ready then return end
 data.ready=false
 isStealing=true
 local gen=generation
 task.spawn(function()
  local function alive()
   if gen~=generation or not isStealing or not Steal.AutoStealEnabled then return false end
   local char=LP.Character
   local hum=char and char:FindFirstChildOfClass("Humanoid")
   return hum~=nil and hum.Health>0 and myRoot()~=nil
  end
  local function promptPart()
   local attachment=prompt.Parent
   return attachment and attachment.Parent
  end
  for _,fn in ipairs(data.hold)do task.spawn(fn)end
  local startT=tick()
  local stopAt=Steal.Mode=="NX2"and 0.80 or 0.90
  local duration=math.max(Steal.StealDuration,0.05)
  local hold=prompt.HoldDuration
  if type(hold)=="number"and hold>0 then
   duration=math.clamp(hold+HOLD_MARGIN,0.1,duration)
  end
  local stopTime=duration*STOP_FRACTION
  -- Fase 1
  while alive()do
   local t0=tick()-startT
   if t0>=stopTime then break end
   setBar(math.clamp(t0/duration,0,1),"STEALING")
   if not prompt.Parent then break end
   local hrp,part=myRoot(),promptPart()
   if hrp and part and(hrp.Position-part.Position).Magnitude>Steal.StealRadius then break end
   task.wait()
  end
  if gen~=generation then return end
  setBar(stopAt,"APPROACH")
  -- Espera acercarse
  local waitStart=tick()
  while alive()do
   if tick()-waitStart>WAIT_APPROACH then
    data.ready=true
    isStealing=false
    setBar(0,"READY")
    local np,nn=findNearest()
    if np then doSteal(np,nn)end
    return
   end
   if not prompt.Parent then break end
   local hrp,part=myRoot(),promptPart()
   if hrp and part then
    local d=(hrp.Position-part.Position).Magnitude
    if d<=STOP_RADIUS then break end
    if d>Steal.StealRadius then
     data.ready=true
     isStealing=false
     setBar(0,"READY")
     return
    end
   end
   task.wait()
  end
  -- Fase final
  if alive()then
   local finalStart=tick()
   local finalDur=math.max(duration-stopTime,0.05)
   while alive()do
    local fp=math.clamp((tick()-finalStart)/finalDur,0,1)
    setBar(stopAt+fp*(1-stopAt),"STEALING")
    if fp>=1 then
     local hrp,part=myRoot(),promptPart()
     if not(hrp and part and(hrp.Position-part.Position).Magnitude<=Steal.StealRadius)then break end
     pcall(function()
      for _,fn in ipairs(data.trigger)do task.spawn(fn)end
      local remote=ReplicatedStorageS:FindFirstChild("StealAnimal")
      if remote and podiumName then remote:FireServer(podiumName)end
     end)
     break
    end
    task.wait()
   end
  end
  if gen~=generation then return end
  setBar(0,"READY")
  data.ready=true
  isStealing=false
 end)
end
function resetAutoStealState()
 generation=generation+1
 isStealing=false
 Steal.Data=setmetatable({},{__mode="k"})
 setBar(0,"READY")
end
local function hookRagdoll(char)
 if ragdollConn then pcall(function()ragdollConn:Disconnect()end)ragdollConn=nil end
 if not char then return end
 task.spawn(function()
  local hum=char:WaitForChild("Humanoid",5)
  if not hum or not Steal.AutoStealEnabled then return end
  if ragdollConn then pcall(function()ragdollConn:Disconnect()end)ragdollConn=nil end
  ragdollConn=hum.StateChanged:Connect(function(_,new)
   if new==Enum.HumanoidStateType.Ragdoll and resetAutoStealState then
    pcall(resetAutoStealState)
    if updateProgressBarVisibility then updateProgressBarVisibility()end
   end
  end)
 end)
end
local function disconnectAutoSteal()
 if Conns.autoSteal then
  pcall(function()Conns.autoSteal:Disconnect()end)
  Conns.autoSteal=nil
 end
 if Conns.autoStealChar then
  pcall(function()Conns.autoStealChar:Disconnect()end)
  Conns.autoStealChar=nil
 end
 if ragdollConn then
  pcall(function()ragdollConn:Disconnect()end)
  ragdollConn=nil
 end
end
function startAutoSteal()
 Steal.AutoStealEnabled=true
 CONFIG.AUTO_STEAL_ENABLED=true
 Steal.StealRadius=CONFIG.STEAL_RANGE
 disconnectAutoSteal()
 resetAutoStealState()
 hookRagdoll(LP.Character)
 Conns.autoStealChar=LP.CharacterAdded:Connect(hookRagdoll)
 local nextScan=0
 Conns.autoSteal=RunService.Heartbeat:Connect(function()
  if _mySession~=_G.MVPHubSession then stopAutoSteal()return end
  if not Steal.AutoStealEnabled or isStealing then return end
  local now=tick()
  if now<nextScan then return end
  nextScan=now+SCAN_INTERVAL
  if LP:GetAttribute("Stealing")==true then return end
  local prompt,podiumName=findNearest()
  if prompt then doSteal(prompt,podiumName)end
 end)
 return true
end
function stopAutoSteal()
 Steal.AutoStealEnabled=false
 CONFIG.AUTO_STEAL_ENABLED=false
 disconnectAutoSteal()
 resetAutoStealState()
end
end
medusaDebounce=false medusaLastUsed=0 dropActive=false lastDropTime=0 lastMoveDir=_V3new(0,0,0)origFOV=nil fovEnabled=false fovValue=70 _anyKeyListening=false tpBatHitCD=false TP_BAT_SWING_CD=0.08 enemySpeedConn=nil movementLoop=nil steppedConn=nil alConn=nil arConn=nil stretchConn=nil stretchFovConn=nil medusaResetConns={}dropConnections={}enemySpeedLabels={}Conns={autoSteal=nil,batCounter=nil,anchor={},autoLeft=nil,autoRight=nil}keyButtonRefs={}progressFill=nil progressPct=nil progressStatus=nil pbFrame=nil stealHud={value=0,state="READY",statsText="--FPS · --ms"}speedLabel=nil modeValLbl=nil normalBox,carryBox,laggerBox,lagger2Box,radInput,batSpeedBox,uiScaleBox=nil,nil,nil,nil,nil,nil,nil dropModeBtnRef=nil autoBatSpeedBox,laggerAutoBatSpeedBox=nil,nil autoBatSetVisual,autoLeftSetVisual,autoRightSetVisual,autoSwingSetVisual,mirrorTPSetVisual,setBatCounterVisual,setMedusaVisual=nil,nil,nil,nil,nil setAntiRagVisual,setUnwalkVisual,setAntiLagVisual,setLockUIVisual,setInstaGrab=nil,nil,nil,nil,nil infJumpSetVisual=nil infJumpModeBtn=nil setAntiDieVisual=nil setAntiBatVisual=nil setAntiFlingVisual=nil setESPVIsual=nil setESPLineVisual=nil mobSetAutoBat,mobSetAutoLeft,mobSetAutoRight,mobSetDropBR,mobSetTpDown,mobSetCarry,mobSetLagger1,mobSetLagger2,mobSetBatBypass=nil,nil,nil,nil,nil,nil,nil,nil,nil miniBtn,main,gui=nil,nil,nil MobilePanel=nil showGui=nil hideGui=nil mainUIScale=nil animSelectorLabel=nil pbScale=nil tabButtons=nil colorSelectorLabel=nil GAMEPAD_KEYS={[Enum.KeyCode.ButtonA]=true,[Enum.KeyCode.ButtonB]=true,[Enum.KeyCode.ButtonX]=true,[Enum.KeyCode.ButtonY]=true,[Enum.KeyCode.ButtonL1]=true,[Enum.KeyCode.ButtonR1]=true,[Enum.KeyCode.ButtonL2]=true,[Enum.KeyCode.ButtonR2]=true,[Enum.KeyCode.ButtonL3]=true,[Enum.KeyCode.ButtonR3]=true,[Enum.KeyCode.ButtonStart]=true,[Enum.KeyCode.ButtonSelect]=true,[Enum.KeyCode.DPadUp]=true,[Enum.KeyCode.DPadDown]=true,[Enum.KeyCode.DPadLeft]=true,[Enum.KeyCode.DPadRight]=true,}MOVE_KEYS={[Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true,[Enum.KeyCode.Up]=true,[Enum.KeyCode.Left]=true,[Enum.KeyCode.Down]=true,[Enum.KeyCode.Right]=true,}BAT_COUNTER_SLAP_LIST={"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap","Nuclear Slap","Galaxy Slap","Glitched Slap"}AP={L1=_V3new(-476.48,-6.28,92.73),L2=_V3new(-483.12,-4.95,94.80),L_FACE=_V3new(-482.25,-4.96,92.09),R1=_V3new(-476.16,-6.52,25.62),R2=_V3new(-483.06,-5.03,25.48),R_FACE=_V3new(-482.06,-6.93,35.47),}function isGamepadInput(inp)return inp and inp.UserInputType and inp.UserInputType.Name:match("^Gamepad")~=nil end function isBindableInput(inp)if not inp or inp.KeyCode==Enum.KeyCode.Unknown then return false end if inp.UserInputType==Enum.UserInputType.Keyboard then return true end return isGamepadInput(inp)and GAMEPAD_KEYS[inp.KeyCode]==true end function kbMatch(entry,kc)return kc and(kc==entry.kb or(entry.gp and kc==entry.gp))end do if type(_G.__MVPInputCleanup)=="function"then pcall(_G.__MVPInputCleanup)end local R={alive=true,pads={},connections={},capture=nil,press=.20,release=.08}MVPUI.inputRouter=R local function connect(signal,fn)local c=signal:Connect(fn);R.connections[#R.connections+1]=c;return c end function R.isTrigger(input)return isGamepadInput(input)and(input.KeyCode==Enum.KeyCode.ButtonL2 or input.KeyCode==Enum.KeyCode.ButtonR2)end function R.label(entry)local key=entry.gp or entry.kb if key==Enum.KeyCode.ButtonL2 then return"LT / L2"end if key==Enum.KeyCode.ButtonR2 then return"RT / R2"end return key and key.Name:gsub("^Button",""):gsub("^Keypad","KP"):sub(1,8)or"None"end function R.assign(entry,input)if isGamepadInput(input)then for _,other in pairs(KB)do if other~=entry and other.gp==input.KeyCode then other.gp=nil end end entry.gp,entry.kb=input.KeyCode,nil else entry.kb,entry.gp=input.KeyCode,nil end for _,ref in ipairs(keyButtonRefs or{})do if ref.refresh then ref.refresh()elseif ref.btn and ref.btn.Parent then ref.btn.Text=R.label(ref.entry)end end end function R.listen(fn,onCancel)if R.capture then local previous=R.capture previous.connection:Disconnect()if previous.onCancel then previous.onCancel()end end local c={Connected=true}local item={fn=fn,onCancel=onCancel,connection=c}function c:Disconnect()self.Connected=false if R.capture==item then R.capture=nil end end R.capture=item return c end local function emit(input,processed)local capture=R.capture if capture and capture.connection.Connected then capture.fn(input);return end if _anyKeyListening then return end if input.UserInputType==Enum.UserInputType.Keyboard and(processed or UIS:GetFocusedTextBox())then return end if R.dispatch then R.dispatch(input.KeyCode)end end local function stateFor(input)local pad=R.pads[input.UserInputType]if not pad then pad={};R.pads[input.UserInputType]=pad end local state=pad[input.KeyCode]if not state then state={down=false,sawPressure=false,blocked=false};pad[input.KeyCode]=state end return state end function R.handle(input,phase,processed)if not R.alive then return end if _mySession~=_G.MVPHubSession then R.cleanup();return end if not isBindableInput(input)or not input.KeyCode then return end if input.UserInputType==Enum.UserInputType.Keyboard then if phase=="begin"then emit(input,processed)end return end local state=stateFor(input)local ended=phase=="end"or input.UserInputState==Enum.UserInputState.End or input.UserInputState==Enum.UserInputState.Cancel if ended then state.down,state.sawPressure,state.blocked=false,false,false return end if R.isTrigger(input)then local pressure=tonumber(input.Position and input.Position.Z)or 0 if pressure~=pressure then return end if pressure>R.release then state.sawPressure=true end if phase=="change"and pressure<=R.release then if state.sawPressure or state.blocked then state.down,state.sawPressure,state.blocked=false,false,false end return end local pressed=phase=="begin"or input.UserInputState==Enum.UserInputState.Begin or pressure>=R.press if not pressed or state.down or state.blocked then return end else if phase~="begin"or state.down or state.blocked then return end end state.down=true emit(input,processed)end function R.attach(root)if root then connect(root.Destroying,R.cleanup)end end function R.cleanup()if not R.alive then return end R.alive=false local capture=R.capture if capture then capture.connection:Disconnect()if capture.onCancel then pcall(capture.onCancel)end end for _,c in ipairs(R.connections)do pcall(function()c:Disconnect()end)end R.connections,R.pads,R.dispatch={},{},nil if _G.__MVPInputCleanup==R.cleanup then _G.__MVPInputCleanup=nil end end _G.__MVPInputCleanup=R.cleanup connect(UIS.InputBegan,function(input,processed)R.handle(input,"begin",processed)end)connect(UIS.InputChanged,function(input,processed)R.handle(input,"change",processed)end)connect(UIS.InputEnded,function(input,processed)R.handle(input,"end",processed)end)connect(UIS.GamepadDisconnected,function(pad)R.pads[pad]=nil end)connect(UIS.WindowFocusReleased,function()for _,pad in pairs(R.pads)do for _,state in pairs(pad)do if state.down then state.blocked=true;state.down=false end end end end)end function updateStealProgress(value,state)value=_clamp(tonumber(value)or 0,0,1)state=state or"READY"stealHud.value,stealHud.state=value,state if progressFill then progressFill.Size=UDim2.new(value,0,1,0)progressFill.BackgroundColor3=Color3.fromRGB(255,255,255)end if progressPct then progressPct.Text=_floor(value*100+0.5).."%"end if progressStatus then progressStatus.Text=state=="APPROACH"and"GET CLOSER"or state progressStatus.TextColor3=Color3.fromRGB(210,210,214)end end   if type(_G.__MVPHubTPDownCleanup)=="function"then pcall(_G.__MVPHubTPDownCleanup)end local aceTPState={autoTPEnabled=false,autoTPHeight=0,thread=nil,connections={}}local function disconnectOldTPDown()for _,connection in ipairs(aceTPState.connections)do pcall(function()connection:Disconnect()end)end aceTPState.connections={}if aceTPState.thread then pcall(task.cancel,aceTPState.thread)aceTPState.thread=nil end end local function teleportBelowMap(forceTeleport)local Character=LP.Character if not Character then return end local HumanoidRootPart=Character:FindFirstChild("HumanoidRootPart")if not HumanoidRootPart then return end local Humanoid=Character:FindFirstChildOfClass("Humanoid")if not Humanoid then return end if not forceTeleport then if Humanoid.FloorMaterial~=Enum.Material.Air then return end if HumanoidRootPart.Position.Y<aceTPState.autoTPHeight then return end end HumanoidRootPart.CFrame=_CFnew(HumanoidRootPart.Position.X,-7,HumanoidRootPart.Position.Z)*CFrame.Angles(0,select(2,HumanoidRootPart.CFrame:ToEulerAnglesYXZ()),0)HumanoidRootPart.AssemblyLinearVelocity=_V3zero end local function doTpDown()disconnectOldTPDown()pcall(function()teleportBelowMap(true)end)end _G.__MVPHubTPDownCleanup=disconnectOldTPDown MVPUI.__x._VynxRunTPDown=doTpDown MVPUI.__x._VynxTPDownIsAutoOn=function()return aceTPState.autoTPEnabled==true end local AntiRagdollV1={}AntiRagdollV1.__index=AntiRagdollV1 local BOOST_SPEED=400 local AR_DEFAULT_SPEED=16 local stateV1={active=false,isBoosting=false,cachedChar=nil,ragdollConnections={},}local function disconnectAllV1()for _,conn in ipairs(stateV1.ragdollConnections)do pcall(function()conn:Disconnect()end)end stateV1.ragdollConnections={}end local function cacheCharacterV1()local char=LP.Character if not char then return false end local hum=char:FindFirstChildOfClass("Humanoid")local root=char:FindFirstChild("HumanoidRootPart")if not hum or not root then return false end stateV1.cachedChar={character=char,humanoid=hum,root=root}return true end local function isRagdolledV1()if not stateV1.cachedChar or not stateV1.cachedChar.humanoid then return false end local hum=stateV1.cachedChar.humanoid local st=hum:GetState()local ragdollStates={[Enum.HumanoidStateType.Physics]=true,[Enum.HumanoidStateType.Ragdoll]=true,[Enum.HumanoidStateType.FallingDown]=true,}return ragdollStates[st]or false end local function forceExitRagdollV1()if not stateV1.cachedChar or not stateV1.cachedChar.humanoid or not stateV1.cachedChar.root then return end local hum=stateV1.cachedChar.humanoid local root=stateV1.cachedChar.root pcall(function()LP:SetAttribute("RagdollEndTime",workspace:GetServerTimeNow())end)for _,descendant in ipairs(stateV1.cachedChar.character:GetDescendants())do if descendant:IsA("BallSocketConstraint")or(descendant:IsA("Attachment")and descendant.Name:find("RagdollAttachment"))then descendant:Destroy()end end if not stateV1.isBoosting then stateV1.isBoosting=true hum.WalkSpeed=BOOST_SPEED end if hum.Health>0 then hum:ChangeState(Enum.HumanoidStateType.Running)end root.Anchored=false end local function heartbeatLoopV1()while stateV1.active do task.wait()if isRagdolledV1()then forceExitRagdollV1()elseif stateV1.isBoosting and not isRagdolledV1()then stateV1.isBoosting=false if stateV1.cachedChar and stateV1.cachedChar.humanoid then stateV1.cachedChar.humanoid.WalkSpeed=AR_DEFAULT_SPEED end end end end function AntiRagdollV1.start()if stateV1.active then return end AntiRagdollV1.stop()if not cacheCharacterV1()then warn("[AntiRagdollV1] No se pudo cachear el personaje")return end stateV1.active=true stateV1.isBoosting=false local camConn=RunService.RenderStepped:Connect(function()local cam=workspace.CurrentCamera if cam and stateV1.cachedChar and stateV1.cachedChar.humanoid then cam.CameraSubject=stateV1.cachedChar.humanoid end end)table.insert(stateV1.ragdollConnections,camConn)local respawnConn=LP.CharacterAdded:Connect(function()stateV1.isBoosting=false task.wait(0.5)cacheCharacterV1()end)table.insert(stateV1.ragdollConnections,respawnConn)task.spawn(heartbeatLoopV1)print("[AntiRagdollV1] Activado")end function AntiRagdollV1.stop()stateV1.active=false if stateV1.isBoosting and stateV1.cachedChar and stateV1.cachedChar.humanoid then stateV1.cachedChar.humanoid.WalkSpeed=AR_DEFAULT_SPEED end stateV1.isBoosting=false disconnectAllV1()stateV1.cachedChar=nil print("[AntiRagdollV1] Desactivado")end function AntiRagdollV1.isRunning()return stateV1.active end local AntiRagdollV2={Enabled=false,Connection=nil,ResetCooldown=0,}local function startAntiRagdollV2()if AntiRagdollV2.Connection then return end AntiRagdollV2.Enabled=true AntiRagdollV2.Connection=RunService.Heartbeat:Connect(function()if not AntiRagdollV2.Enabled then return end local char=LP.Character if not char then return end local hum=char:FindFirstChildOfClass("Humanoid")local root=char:FindFirstChild("HumanoidRootPart")if not hum or not root then return end if hum.Health<=0 or hum:GetState()==Enum.HumanoidStateType.Dead then return end local state=hum:GetState()local now=_tick()if state==Enum.HumanoidStateType.Physics or state==Enum.HumanoidStateType.Ragdoll or state==Enum.HumanoidStateType.FallingDown then if now-AntiRagdollV2.ResetCooldown>0.15 then AntiRagdollV2.ResetCooldown=now pcall(function()if hum:GetState()==Enum.HumanoidStateType.GettingUp then return end if hum.Health<=0 or hum:GetState()==Enum.HumanoidStateType.Dead then return end hum:ChangeState(Enum.HumanoidStateType.GettingUp)root.Velocity=_V3zero root.RotVelocity=_V3zero root.AssemblyLinearVelocity=_V3zero root.AssemblyAngularVelocity=_V3zero for _,obj in ipairs(char:GetDescendants())do if obj:IsA("Motor6D")then obj.Enabled=true end if obj:IsA("Constraint")then obj.Enabled=true end end workspace.CurrentCamera.CameraSubject=hum local PM=LP.PlayerScripts:FindFirstChild("PlayerModule")if PM then local CM=require(PM:FindFirstChild("ControlModule"))if CM then CM:Enable()end end hum.AutoRotate=true hum.PlatformStand=false hum.Sit=false end)end end end)end local function stopAntiRagdollV2()AntiRagdollV2.Enabled=false if AntiRagdollV2.Connection then AntiRagdollV2.Connection:Disconnect()AntiRagdollV2.Connection=nil end AntiRagdollV2.ResetCooldown=0 end function setAntiRagdollMode(mode)if AntiRagdollV1.isRunning()then AntiRagdollV1.stop()end if AntiRagdollV2.Enabled then stopAntiRagdollV2()end antiRagdollMode=mode if mode=="v1"then AntiRagdollV1.start()elseif mode=="v2"then startAntiRagdollV2()end if _G.updateAntiRagdollUI then _G.updateAntiRagdollUI(mode)end saveAllSettings()end _antiDieEnabled=false _antiDieStopped=false _antiDieSources={toggle=false,autobat=false}_antiDie={enabled=false,loop=nil,healthConn=nil,charConn=nil,lastHealTime=0,invincibleUntil=0,config={healthThreshold=50,invincibilityFrames=0.75,fallDamageProtection=false,ragdollProtection=true,autoRevive=true,},}function _antiDie.SuperHeal(hum)if not hum or not hum.Parent then return end local maxHealth=hum.MaxHealth or 100 if maxHealth<=0 or maxHealth==math.huge then maxHealth=100 end pcall(function()hum.Health=maxHealth if hum.MaxHealth<maxHealth then hum.MaxHealth=maxHealth end end)_antiDie.invincibleUntil=_tick()+_antiDie.config.invincibilityFrames _antiDie.lastHealTime=_tick()pcall(function()local char=hum.Parent if not char then return end for _,child in ipairs(char:GetChildren())do if child:IsA("NumberValue")then local name=child.Name:lower()if name:find("health")or name:find("hp")or name:find("life")then child.Value=maxHealth end end if child:IsA("BoolValue")and child.Name:lower():find("dead")then child.Value=false end end end)end function _antiDie.PreventDamage(root,hum)if not hum then return end if hum.Health<(hum.MaxHealth or 100)then _antiDie.SuperHeal(hum)end if _tick()<_antiDie.invincibleUntil then if hum.Health<(hum.MaxHealth or 100)then hum.Health=hum.MaxHealth or 100 end end if _antiDie.config.ragdollProtection then local state=hum:GetState()if state==Enum.HumanoidStateType.Physics or state==Enum.HumanoidStateType.Ragdoll or state==Enum.HumanoidStateType.FallingDown or state==Enum.HumanoidStateType.Dead then pcall(function()hum:ChangeState(Enum.HumanoidStateType.GettingUp)hum:ChangeState(Enum.HumanoidStateType.Running)end)_antiDie.SuperHeal(hum)if root then pcall(function()root.AssemblyAngularVelocity=Vector3.zero end)end end end if hum.Health<=0 then _antiDie.SuperHeal(hum)pcall(function()hum:ChangeState(Enum.HumanoidStateType.GettingUp)hum:ChangeState(Enum.HumanoidStateType.Running)end)if root then pcall(function()root.CFrame=CFrame.new(root.Position+Vector3.new(0,2,0))root.AssemblyLinearVelocity=Vector3.zero end)end end end function _antiDie.AutoRevive()if not _antiDie.config.autoRevive then return end local char=LP.Character if not char then return end local hum=char:FindFirstChildOfClass("Humanoid")local root=char:FindFirstChild("HumanoidRootPart")if not hum then return end if hum.Health<=0 then _antiDie.SuperHeal(hum)pcall(function()hum:ChangeState(Enum.HumanoidStateType.GettingUp)hum:ChangeState(Enum.HumanoidStateType.Running)end)if root then pcall(function()root.CFrame=CFrame.new(root.Position+Vector3.new(0,3,0))root.AssemblyLinearVelocity=Vector3.zero end)end end end function _antiDie.AttachHealth(char)if _antiDie.healthConn then _antiDie.healthConn:Disconnect();_antiDie.healthConn=nil end local hum=char and char:FindFirstChildOfClass("Humanoid")if not hum then hum=char and char:WaitForChild("Humanoid",3)end if not hum then return end _antiDie.healthConn=hum:GetPropertyChangedSignal("Health"):Connect(function()if not _antiDie.enabled then return end if hum.Health<(hum.MaxHealth or 100)then _antiDie.SuperHeal(hum)end if hum.Health<=0 then _antiDie.AutoRevive()end end)if hum.Health<(hum.MaxHealth or 100)then _antiDie.SuperHeal(hum)end end function _antiDie.StartEngine()if _antiDie.enabled and _antiDie.loop then return end _antiDie.enabled=true _antiDieEnabled=true antiDieEnabled=true if _antiDie.loop then _antiDie.loop:Disconnect();_antiDie.loop=nil end if _antiDie.healthConn then _antiDie.healthConn:Disconnect();_antiDie.healthConn=nil end _antiDie.loop=RunService.Heartbeat:Connect(function()if not _antiDie.enabled then return end local char=LP.Character if not char then return end local hum=char:FindFirstChildOfClass("Humanoid")local root=char:FindFirstChild("HumanoidRootPart")if not hum then return end if hum.Health<=0 then _antiDie.AutoRevive()elseif hum.Health<=_antiDie.config.healthThreshold then _antiDie.SuperHeal(hum)elseif hum.Health<(hum.MaxHealth or 100)then _antiDie.SuperHeal(hum)end _antiDie.PreventDamage(root,hum)end)if LP.Character then _antiDie.AttachHealth(LP.Character)end if _antiDie.charConn then _antiDie.charConn:Disconnect();_antiDie.charConn=nil end _antiDie.charConn=LP.CharacterAdded:Connect(function(char)if not _antiDie.enabled then return end task.wait(0.05)_antiDie.AttachHealth(char)local hum=char:FindFirstChildOfClass("Humanoid")if hum then _antiDie.SuperHeal(hum)end end)end function _antiDie.StopEngine()_antiDie.enabled=false _antiDieEnabled=false antiDieEnabled=false if _antiDie.loop then _antiDie.loop:Disconnect();_antiDie.loop=nil end if _antiDie.healthConn then _antiDie.healthConn:Disconnect();_antiDie.healthConn=nil end if _antiDie.charConn then _antiDie.charConn:Disconnect();_antiDie.charConn=nil end pcall(function()local char=LP.Character local hum=char and char:FindFirstChildOfClass("Humanoid")if not hum then return end hum:SetStateEnabled(Enum.HumanoidStateType.Dead,true)hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,true)hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown,true)hum.BreakJointsOnDeath=true if hum.MaxHealth==math.huge or hum.MaxHealth<=0 then hum.MaxHealth=100 hum.Health=math.min(hum.Health,100)end end)end function _antiDieSetEnabled(enabled)enabled=enabled==true if enabled==_antiDieEnabled then return end if enabled then _antiDie.StartEngine()else _antiDie.StopEngine()end end function _antiDieRefresh()if _antiDieStopped then return end local manual=_antiDieSources.toggle _antiDieSetEnabled(manual or _antiDieSources.autobat)end _G.__CrystalAntiDieSource=function(source,enabled)if _antiDieStopped or _antiDieSources[source]==nil then return end _antiDieSources[source]=enabled==true _antiDieRefresh()end MVPUI.__x.__CrystalAntiDieSet=function(enabled)_G.__CrystalAntiDieSource("autobat",enabled)end MVPUI.__x.__CrystalAntiDieIsEnabled=function()return _antiDieEnabled end MVPUI.__x.__CrystalAntiDieStop=function()_antiDieStopped=true _antiDieSources.toggle=false _antiDieSources.autobat=false _antiDieSetEnabled(false)end function activateOnCharacter(char)if not _antiDieEnabled then return end _antiDie.AttachHealth(char)local hum=char and char:FindFirstChildOfClass("Humanoid")if hum then _antiDie.SuperHeal(hum)end end AntiDieModule={enabled=false,start=function()AntiDieModule.enabled=true antiDieEnabled=true _antiDieStopped=false _G.__CrystalAntiDieSource("toggle",true)end,stop=function()AntiDieModule.enabled=false antiDieEnabled=false _G.__CrystalAntiDieSource("toggle",false)end,}MVPUI.__x.AntiDie=AntiDieModule local AntiBat={Connection=nil}local ANTIBAT_RANGE=4000 function stopAntiBat()antiBatEnabled=false if AntiBat.Connection then AntiBat.Connection:Disconnect()AntiBat.Connection=nil end if _G.__CrystalAntiDieSource then pcall(_G.__CrystalAntiDieSource,"autobat",false)end pcall(function()if _antiDieSources and not _antiDieSources.toggle then local char=LP and LP.Character local hum=char and char:FindFirstChildOfClass("Humanoid")if hum then hum:SetStateEnabled(Enum.HumanoidStateType.Dead,true)hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,true)hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown,true)hum.BreakJointsOnDeath=true end end end)end function startAntiBat()stopAntiBat()antiBatEnabled=true if _G.__CrystalAntiDieSource then pcall(_G.__CrystalAntiDieSource,"autobat",true)end AntiBat.Connection=RunService.Heartbeat:Connect(function()if not antiBatEnabled then return end local character=LP.Character if not character then return end local hrp=character:FindFirstChild("HumanoidRootPart")if not hrp then return end local hum=character:FindFirstChildOfClass("Humanoid")if hum then if hum.Health<=0 then pcall(function()hum.Health=hum.MaxHealth or 100 hum:ChangeState(Enum.HumanoidStateType.GettingUp)end)return end pcall(function()hum:SetStateEnabled(Enum.HumanoidStateType.Dead,false)hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,false)hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown,false)hum.BreakJointsOnDeath=false end)end local v=hrp.Velocity hrp.Velocity=Vector3.new(math.random(-ANTIBAT_RANGE,ANTIBAT_RANGE),v.Y,math.random(-ANTIBAT_RANGE,ANTIBAT_RANGE))RunService.RenderStepped:Wait()if hrp and hrp.Parent then hrp.Velocity=v end if hum and hum.Parent and hum.Health<=0 then pcall(function()hum.Health=hum.MaxHealth or 100 hum:ChangeState(Enum.HumanoidStateType.GettingUp)end)end end)end LP.CharacterAdded:Connect(function()task.wait(0.3)if antiBatEnabled then startAntiBat()end end)setAntiFlingVisual=nil local _antiFlingState={connection=nil,threshold=80,spinThreshold=40,}local _ANTI_FLING_DRIVE_GRACE=0.3 local function _afHubSpeedLive()local live=_G.__RivalHubLiveSpeed if type(live)~="table"then return false end local stamp,speed=tonumber(live.t),tonumber(live.v)if not stamp or not speed or speed<=0 then return false end return(os.clock()-stamp)<=_ANTI_FLING_DRIVE_GRACE end local function _afOwnMoverActive()if autoBatEnabled then return true end if autoLeftEnabled or autoRightEnabled then return true end return false end function startAntiFling()if _antiFlingState.connection then return end antiFlingEnabled=true _antiFlingState.connection=RunService.Heartbeat:Connect(function()if not antiFlingEnabled then return end local character=LP.Character if not character then return end local root=character:FindFirstChild("HumanoidRootPart")if not root then return end local humanoid=character:FindFirstChildOfClass("Humanoid")if humanoid and(humanoid.Health<=0 or humanoid.SeatPart)then return end if dropActive or _G.IsDropping then return end if _afOwnMoverActive()then return end if _afHubSpeedLive()then return end local velocity=root.AssemblyLinearVelocity local flat=Vector3.new(velocity.X,0,velocity.Z)if flat.Magnitude>_antiFlingState.threshold then pcall(function()root.AssemblyLinearVelocity=Vector3.new(0,velocity.Y,0)root.AssemblyAngularVelocity=Vector3.zero end)return end if root.AssemblyAngularVelocity.Magnitude>_antiFlingState.spinThreshold then pcall(function()root.AssemblyAngularVelocity=Vector3.zero end)end end)end function stopAntiFling()antiFlingEnabled=false if _antiFlingState.connection then _antiFlingState.connection:Disconnect()_antiFlingState.connection=nil end end LP.CharacterAdded:Connect(function()task.wait(0.3)if antiFlingEnabled then startAntiFling()end end)local espEnabled=espEnabled or false local espActivePlayers={}local espLoopConn=nil  local function getESPThemeColors(accent)local c=getThemeColor()or accent or Color3.fromRGB(245,245,250)return c,Color3.fromRGB(0,0,0)end local function createESP()local currentFill,currentLine=getESPThemeColors()local esp={Tracer=Drawing and Drawing.new("Line")or nil,Highlight=Instance.new("Highlight"),Lines={},}if esp.Tracer then esp.Tracer.Color=currentLine esp.Tracer.Thickness=3 esp.Tracer.Transparency=1 esp.Tracer.ZIndex=2 end esp.Highlight.Name="RivalHubESP_Highlight"esp.Highlight.FillColor=currentFill esp.Highlight.OutlineColor=Color3.fromRGB(0,0,0)esp.Highlight.FillTransparency=0.12 esp.Highlight.OutlineTransparency=0.18 esp.Highlight.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop local parentGui local ok,robGui=pcall(function()return game:GetService("CoreGui"):FindFirstChild("RobloxGui")end)if ok and robGui then parentGui=robGui else parentGui=LP:FindFirstChildOfClass("PlayerGui")end if not parentGui then parentGui=game:GetService("CoreGui")end pcall(function()esp.Highlight.Parent=parentGui end)local nameBillboard=Instance.new("BillboardGui")nameBillboard.Name="RivalHubESP_Name"nameBillboard.Size=UDim2.new(0,170,0,28)nameBillboard.StudsOffset=Vector3.new(0,1.3,0)nameBillboard.AlwaysOnTop=true nameBillboard.Parent=parentGui local nameLabel=Instance.new("TextLabel")nameLabel.Size=UDim2.new(0,170,0,28)nameLabel.AnchorPoint=Vector2.new(0.5,0)nameLabel.Position=UDim2.new(0.5,0,0,2)nameLabel.BackgroundTransparency=1 nameLabel.Text=""nameLabel.TextColor3=getThemeColor()nameLabel.TextSize=15 nameLabel.Font=Enum.Font.GothamBold nameLabel.TextStrokeColor3=Color3.fromRGB(0,0,0)nameLabel.TextStrokeTransparency=0 nameLabel.TextXAlignment=Enum.TextXAlignment.Center nameLabel.TextYAlignment=Enum.TextYAlignment.Center nameLabel.ZIndex=5 nameLabel.Parent=nameBillboard local nameOutline=Instance.new("UIStroke")nameOutline.Color=Color3.fromRGB(0,0,0)nameOutline.Thickness=2.2 nameOutline.Transparency=0.12 nameOutline.Parent=nameLabel if Drawing then for i=1,14 do local line=Drawing.new("Line")line.Color=currentLine line.Thickness=2 line.Transparency=1 line.ZIndex=3 table.insert(esp.Lines,line)end end esp.NameTag=nameBillboard esp.NameLabel=nameLabel esp.NameOutline=nameOutline return esp end _G.__MVPHubRefreshESPTheme=function(accent,outlineColor)local fillColor,lineColor=getESPThemeColors(accent)for _,data in pairs(espActivePlayers)do if type(data)=="table"and data.esp then local esp=data.esp if esp.Tracer then pcall(function()esp.Tracer.Color=lineColor end)end if esp.Highlight then esp.Highlight.FillColor=fillColor esp.Highlight.OutlineColor=Color3.fromRGB(0,0,0)end if esp.NameLabel then esp.NameLabel.TextColor3=getThemeColor()esp.NameLabel.TextStrokeColor3=Color3.fromRGB(0,0,0)end if esp.NameOutline then esp.NameOutline.Color=Color3.fromRGB(0,0,0)end for _,line in ipairs(esp.Lines or{})do pcall(function()line.Color=lineColor end)end end end end local function removeESP(plr)local data=espActivePlayers[plr]if data then if data.esp.Tracer then pcall(function()data.esp.Tracer:Remove()end)end if data.esp.Highlight then pcall(function()data.esp.Highlight:Destroy()end)end if data.esp.NameTag then pcall(function()data.esp.NameTag:Destroy()end)end for _,line in ipairs(data.esp.Lines)do pcall(function()line:Remove()end)end espActivePlayers[plr]=nil end end local function updateESP(plr,esp)if not espEnabled then if esp.Tracer then esp.Tracer.Visible=false end esp.Highlight.Enabled=false for _,line in ipairs(esp.Lines)do line.Visible=false end if esp.NameTag then esp.NameTag.Enabled=false end return end local character=plr.Character local hum=character and character:FindFirstChildOfClass("Humanoid")local trackPart=character and(character:FindFirstChild("HumanoidRootPart")or character.PrimaryPart or character:FindFirstChild("UpperTorso")or character:FindFirstChild("Torso")or character:FindFirstChild("Head"))if character and trackPart and(not hum or hum.Health>0)then esp.Highlight.Adornee=character esp.Highlight.Enabled=espEnabled if esp.Tracer then esp.Tracer.Visible=false end for _,line in ipairs(esp.Lines)do line.Visible=false end if esp.NameTag and esp.NameLabel then pcall(function()esp.NameTag.Adornee=trackPart esp.NameTag.Enabled=espEnabled esp.NameLabel.Text=plr.Name or plr.DisplayName or""esp.NameLabel.TextColor3=getThemeColor()end)end else if esp.Tracer then esp.Tracer.Visible=false end esp.Highlight.Enabled=false esp.Highlight.Adornee=nil for _,line in ipairs(esp.Lines)do line.Visible=false end if esp.NameTag then esp.NameTag.Enabled=false end end end local function createESPForPlayer(plr)if plr==LP then return end if espActivePlayers[plr]and espActivePlayers[plr].esp then if espActivePlayers[plr].esp.NameTag then pcall(function()espActivePlayers[plr].esp.NameTag.Enabled=espEnabled end)end return end removeESP(plr)local esp=createESP()espActivePlayers[plr]={esp=esp}end local espJoinConn,espLeaveConn local function enableESP()if espEnabled then return end espEnabled=true for _,plr in pairs(Players:GetPlayers())do if plr~=LP then task.spawn(function()createESPForPlayer(plr)end)end end local espAccumulator=0 if espLoopConn then espLoopConn:Disconnect()end espLoopConn=RunService.Heartbeat:Connect(function(dt)espAccumulator=espAccumulator+(dt or 0)if espAccumulator<0.15 then return end espAccumulator=0 for plr,data in pairs(espActivePlayers)do if typeof(plr)=="Instance"and plr:IsA("Player")and data and data.esp then pcall(function()updateESP(plr,data.esp)end)end end end)espJoinConn=Players.PlayerAdded:Connect(function(plr)if not espEnabled or plr==LP then return end task.wait(0.3)createESPForPlayer(plr)end)espLeaveConn=Players.PlayerRemoving:Connect(function(plr)removeESP(plr)end)end local function disableESP()espEnabled=false if espLoopConn then espLoopConn:Disconnect();espLoopConn=nil end if espJoinConn then pcall(function()espJoinConn:Disconnect()end);espJoinConn=nil end if espLeaveConn then pcall(function()espLeaveConn:Disconnect()end);espLeaveConn=nil end for plr in pairs(espActivePlayers)do if typeof(plr)=="Instance"and plr:IsA("Player")and plr~=LP then removeESP(plr)end end end function toggleESP(on)if on then enableESP()else disableESP()end if setESPVIsual then setESPVIsual(on)end end local xrayState={held=false,base=false,heldDirty=false,baseDirty=false}local XRAY_ALPHA_HELD=0.85 local XRAY_ALPHA_BASE=0.7 local XRAY_ATTR="VHBrOrigT"local xrayBodyParts={Head=1,Torso=1,UpperTorso=1,LowerTorso=1,HumanoidRootPart=1,["Left Arm"]=1,["Right Arm"]=1,["Left Leg"]=1,["Right Leg"]=1,LeftUpperArm=1,LeftLowerArm=1,LeftHand=1,RightUpperArm=1,RightLowerArm=1,RightHand=1,LeftUpperLeg=1,LeftLowerLeg=1,LeftFoot=1,RightUpperLeg=1,RightLowerLeg=1,RightFoot=1,}local function xrayIsMedusaPiece(inst)local cur=inst while cur and cur~=workspace and cur~=game do if cur.Name=="RivalMedusaReplica"or cur.Name=="ShelMedusaBombSkin"or cur.Name:lower():find("medusa",1,true)then return true end if cur:IsA("Tool")then local n=cur.Name:lower()if n:find("medusa",1,true)or n:find("stone",1,true)or n:find("head",1,true)then return true end end cur=cur.Parent end return false end local function xraySetT(inst,on,alpha)if not(inst:IsA("BasePart")or inst:IsA("Decal")or inst:IsA("Texture"))then return end local o=inst:GetAttribute(XRAY_ATTR)if xrayIsMedusaPiece(inst)then if o~=nil then inst.Transparency=o inst:SetAttribute(XRAY_ATTR,nil)end return end if on then if o==nil then o=inst.Transparency;inst:SetAttribute(XRAY_ATTR,o)end local want=math.max(o,alpha)if inst.Transparency~=want then inst.Transparency=want end elseif o~=nil then inst.Transparency=o inst:SetAttribute(XRAY_ATTR,nil)end end local function xraySetHighlight(root,on)local hl=root:FindFirstChild("VHBrXray")if on then if not hl then hl=Instance.new("Highlight")hl.Name="VHBrXray"hl.Adornee=root hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop hl.FillColor=Color3.fromRGB(255,130,20)hl.FillTransparency=1 hl.OutlineColor=Color3.fromRGB(255,215,130)hl.OutlineTransparency=1 hl.Parent=root else hl.FillTransparency=1 hl.OutlineTransparency=1 end elseif hl then hl:Destroy()end end local function xrayApplyTree(root,on,alpha)xraySetT(root,on,alpha)for _,d in ipairs(root:GetDescendants())do xraySetT(d,on,alpha)end xraySetHighlight(root,on)end local function xrayTopOf(part,char)local top=part local m=part:FindFirstAncestorOfClass("Model")while m and m~=workspace and m~=char and not m:IsDescendantOf(char)do top=m m=m.Parent and m.Parent:FindFirstAncestorOfClass("Model")end return top end local function xrayHeldTargets(char)local list,seen={},{}local function add(o)if o and not seen[o]then seen[o]=true;list[#list+1]=o end end for _,child in ipairs(char:GetChildren())do if child:IsA("Model")then add(child)elseif child:IsA("BasePart")and not xrayBodyParts[child.Name]then add(child)end end local root=char:FindFirstChild("HumanoidRootPart")if root then local ok,connected=pcall(function()return root:GetConnectedParts(true)end)if ok and connected then for _,p in ipairs(connected)do if not p:IsDescendantOf(char)then add(xrayTopOf(p,char))end end end end return list end local function xrayMyPlot()local plots=workspace:FindFirstChild("Plots")if not plots then return nil end for _,plot in ipairs(plots:GetChildren())do local sign=plot:FindFirstChild("PlotSign")local yb=sign and sign:FindFirstChild("YourBase")if yb and yb:IsA("BillboardGui")and yb.Enabled then return plot end end return nil end local xrayLastHeld={}local function xrayProcessHeld(on)local char=LP.Character if not char then return end local targets=xrayHeldTargets(char)for _,o in ipairs(targets)do xrayApplyTree(o,on,XRAY_ALPHA_HELD)xrayLastHeld[o]=true end local current={}for _,o in ipairs(targets)do current[o]=true end for o in pairs(xrayLastHeld)do if not current[o]then if o.Parent then xrayApplyTree(o,false,XRAY_ALPHA_HELD)end xrayLastHeld[o]=nil end end end local xrayLastBase={}local function xrayBaseTargets()local list,seen={},{}local function add(o)if o and not seen[o]then seen[o]=true;list[#list+1]=o end end local plot=xrayMyPlot()local pods=plot and plot:FindFirstChild("AnimalPodiums")if not pods then return list end local function isContainer(inst)return inst==workspace or inst==plot or inst==pods or inst.Parent==pods or inst:IsA("Folder")end for _,pod in ipairs(pods:GetChildren())do local podBase=pod:FindFirstChild("Base")for _,c in ipairs(pod:GetChildren())do if c~=podBase and c:IsA("Model")and not c:FindFirstChildOfClass("Humanoid")then add(c)end end local spawnPart=podBase and podBase:FindFirstChild("Spawn")if spawnPart and spawnPart:IsA("BasePart")then local ok,parts=pcall(function()return workspace:GetPartBoundsInRadius(spawnPart.Position+Vector3.new(0,3,0),6)end)if ok and parts then for _,part in ipairs(parts)do if not part:IsDescendantOf(LP.Character or workspace)or not LP.Character then local top=nil local cur=part.Parent while cur and not isContainer(cur)do if cur:IsA("Model")then top=cur end cur=cur.Parent end if top and top~=pod and top~=podBase and not top:IsAncestorOf(podBase)and not top:FindFirstChild("Spawn",true)and not top:FindFirstChildOfClass("Humanoid")and not top:IsDescendantOf(podBase)and not(LP.Character and top:IsDescendantOf(LP.Character))then add(top)end end end end end end return list end local function xrayProcessBase(on)local targets=xrayBaseTargets()local current={}for _,o in ipairs(targets)do current[o]=true xrayApplyTree(o,on,XRAY_ALPHA_BASE)xrayLastBase[o]=true end for o in pairs(xrayLastBase)do if not current[o]then if o.Parent then xrayApplyTree(o,false,XRAY_ALPHA_BASE)end xrayLastBase[o]=nil end end end function toggleXRayHeld(on)xrayState.held=on==true xrayState.heldDirty=true if not on then pcall(xrayProcessHeld,false)end end function toggleXRayBase(on)xrayState.base=on==true xrayState.baseDirty=true if not on then pcall(xrayProcessBase,false)end end task.spawn(function()while true do if _mySession~=_G.MVPHubSession then break end pcall(function()if xrayState.held or xrayState.heldDirty then xrayProcessHeld(xrayState.held)xrayState.heldDirty=false end end)task.wait(0.1)end end)task.spawn(function()while true do if _mySession~=_G.MVPHubSession then break end pcall(function()if xrayState.base or xrayState.baseDirty then xrayProcessBase(xrayState.base)xrayState.baseDirty=false end end)task.wait(0.4)end end)MVPUI.__x.MVPHubXRay={SetHeld=toggleXRayHeld,SetBase=toggleXRayBase,}local _espLineGui=nil local _espLineFrame=nil local _espLineOutline=nil local _espLineConn=nil local _espLineState={scanElapsed=math.huge,targetRoot=nil}local function ensureESPLineGui()if _espLineGui and _espLineGui.Parent then return end _espLineGui=Instance.new("ScreenGui")_espLineGui.Name="RivalHubESPLine"_espLineGui.IgnoreGuiInset=true _espLineGui.ResetOnSpawn=false _espLineGui.DisplayOrder=1000 _espLineGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling local okP=pcall(function()_espLineGui.Parent=game:GetService("CoreGui")end)if not okP then _espLineGui.Parent=LP:WaitForChild("PlayerGui")end _espLineFrame=Instance.new("Frame")_espLineFrame.Name="ESPLine"_espLineFrame.AnchorPoint=Vector2.new(0.5,0.5)_espLineFrame.BorderSizePixel=0 _espLineFrame.Active=false _espLineFrame.Visible=false _espLineFrame.BackgroundColor3=getThemeColor()_espLineFrame.ZIndex=1 _espLineFrame.Parent=_espLineGui _espLineOutline=Instance.new("UIStroke",_espLineFrame)_espLineOutline.Color=Color3.fromRGB(255,255,255)_espLineOutline.Thickness=0.7 _espLineOutline.Transparency=0.45 end function stopESPLine()espLineEnabled=false if _espLineConn then _espLineConn:Disconnect();_espLineConn=nil end if _espLineFrame then _espLineFrame.Visible=false end _espLineState.targetRoot=nil _espLineState.scanElapsed=math.huge if _espLineGui and _espLineGui.Parent then pcall(function()_espLineGui:Destroy()end)end _espLineGui=nil _espLineFrame=nil _espLineOutline=nil end function startESPLine()espLineEnabled=true ensureESPLineGui()if _espLineConn then _espLineConn:Disconnect()end _espLineState.scanElapsed=math.huge _espLineState.targetRoot=nil _espLineConn=RunService.RenderStepped:Connect(function(dt)if not espLineEnabled then if _espLineFrame then _espLineFrame.Visible=false end return end local ok=pcall(function()local activeCamera=workspace.CurrentCamera local myChar=LP.Character local myRoot=myChar and(myChar:FindFirstChild("LowerTorso")or myChar:FindFirstChild("HumanoidRootPart")or myChar:FindFirstChild("Torso"))if not activeCamera or not myRoot then if _espLineFrame then _espLineFrame.Visible=false end return end local myPosition=myRoot.Position _espLineState.scanElapsed=_espLineState.scanElapsed+(dt or 0)local cachedRoot=_espLineState.targetRoot local cachedCharacter=cachedRoot and cachedRoot.Parent local cachedHumanoid=cachedCharacter and cachedCharacter:FindFirstChildOfClass("Humanoid")local cachedValid=cachedRoot and cachedRoot.Parent and(not cachedHumanoid or cachedHumanoid.Health>0)if _espLineState.scanElapsed>=0.12 or not cachedValid then _espLineState.scanElapsed=0 local closestRoot,closestDistanceSq=nil,math.huge for _,otherPlayer in ipairs(Players:GetPlayers())do if otherPlayer~=LP then local character=otherPlayer.Character local humanoid=character and character:FindFirstChildOfClass("Humanoid")local root=character and(character:FindFirstChild("HumanoidRootPart")or character:FindFirstChild("LowerTorso")or character:FindFirstChild("Torso"))if root and root:IsA("BasePart")and(not humanoid or humanoid.Health>0)then local delta=root.Position-myPosition local distanceSq=delta:Dot(delta)if distanceSq<closestDistanceSq then closestRoot,closestDistanceSq=root,distanceSq end end end end _espLineState.targetRoot=closestRoot end local closestRoot=_espLineState.targetRoot if not closestRoot or not closestRoot.Parent then if _espLineFrame then _espLineFrame.Visible=false end return end local closestPosition=closestRoot.Position local from=activeCamera:WorldToViewportPoint(myPosition-Vector3.new(0,myRoot.Size.Y*0.35,0))local to,targetOnScreen=activeCamera:WorldToViewportPoint(closestPosition)local viewport=activeCamera.ViewportSize local fromPoint=Vector2.new(from.X,from.Y)local targetPoint=Vector2.new(to.X,to.Y)if not targetOnScreen or to.Z<=0 then local center=viewport*0.5 local direction=targetPoint-center if to.Z<=0 then direction=-direction end if direction.Magnitude<0.001 then direction=Vector2.new(0,-1)end local limit=Vector2.new(math.max(8,center.X-8),math.max(8,center.Y-8))local scaleX=limit.X/math.max(math.abs(direction.X),0.001)local scaleY=limit.Y/math.max(math.abs(direction.Y),0.001)targetPoint=center+direction*math.min(scaleX,scaleY)end if from.Z<=0 or fromPoint.X<0 or fromPoint.X>viewport.X or fromPoint.Y<0 or fromPoint.Y>viewport.Y then fromPoint=Vector2.new(viewport.X*0.5,viewport.Y-8)end local delta=targetPoint-fromPoint local midpoint=(fromPoint+targetPoint)*0.5 _espLineFrame.Position=UDim2.fromOffset(midpoint.X,midpoint.Y)_espLineFrame.Size=UDim2.fromOffset(math.max(delta.Magnitude,1),2)_espLineFrame.Rotation=math.deg(math.atan2(delta.Y,delta.X))_espLineFrame.BackgroundColor3=getThemeColor()_espLineFrame.Visible=true end)if not ok and _espLineFrame then pcall(function()_espLineFrame.Visible=false end)end end)end local _enemySpeedAcc=0 function updateEnemySpeedLabels()_enemySpeedAcc=_enemySpeedAcc+1 if _enemySpeedAcc<6 then return end _enemySpeedAcc=0 local color=Color3.fromRGB(0,0,0)local players=_GetPlayersCached()for i=1,#players do local player=players[i]if player~=LP then local char=player.Character local hrp=char and char:FindFirstChild("HumanoidRootPart")local hum=char and char:FindFirstChildOfClass("Humanoid")if hrp and hum and hum.Health>0 then local v=hrp.AssemblyLinearVelocity local speed=_sqrt(v.X*v.X+v.Z*v.Z)local label=enemySpeedLabels[player]if not label then local head=char:FindFirstChild("Head")if head then local bb=Instance.new("BillboardGui")bb.Size=UDim2.new(0,100,0,25)bb.StudsOffset=_V3new(0,5.5,0)bb.AlwaysOnTop=true bb.Name="EnemySpeedGui"bb.Parent=head local tl=Instance.new("TextLabel",bb)tl.Size=UDim2.new(1,0,1,0)tl.BackgroundTransparency=1 tl.TextColor3=color tl.Font=Enum.Font.GothamBold tl.TextScaled=true tl.TextStrokeTransparency=0.12 tl.TextStrokeColor3=Color3.fromRGB(235,235,235)enemySpeedLabels[player]=tl label=tl end elseif label.Parent and label.Parent.Parent~=char then local head=char:FindFirstChild("Head")if head then label.Parent.Parent=head end end if label then label.Text=string.format("%.1f",speed)if label.TextColor3~=color then label.TextColor3=color end end else local label=enemySpeedLabels[player]if label and label.Parent and label.Parent.Parent then label.Parent.Parent=nil end enemySpeedLabels[player]=nil end end end end function startEnemySpeed()if enemySpeedConn then enemySpeedConn:Disconnect()end enemySpeedConn=RunService.Heartbeat:Connect(updateEnemySpeedLabels)end   local function getClosestTargetBody()local char=LP.Character if not char then return nil end local root=char:FindFirstChild("HumanoidRootPart")if not root then return nil end local rpos=root.Position local closest,minDist=nil,_huge local plist=_GetPlayersCached()for i=1,#plist do local plr=plist[i]if plr~=LP then local c=plr.Character if c then local tRoot=c:FindFirstChild("HumanoidRootPart")if tRoot then local hum=c:FindFirstChildOfClass("Humanoid")if hum and hum.Health>0 then local dx=tRoot.Position.X-rpos.X local dy=tRoot.Position.Y-rpos.Y local dz=tRoot.Position.Z-rpos.Z local d=dx*dx+dy*dy+dz*dz if d<minDist then minDist=d;closest=tRoot end end end end end end return closest end local function _bodyLockTick()local char=LP.Character if not char then return end local root=char:FindFirstChild("HumanoidRootPart")if not root then return end local hum=char:FindFirstChildOfClass("Humanoid")if not hum then return end local target=getClosestTargetBody()if not target then if not hum.AutoRotate then hum.AutoRotate=true end return end local dist=(target.Position-root.Position).Magnitude if dist>bodyLockRange then if not hum.AutoRotate then hum.AutoRotate=true end return end if hum.AutoRotate then hum.AutoRotate=false end local targetVel=target.AssemblyLinearVelocity local speed3=targetVel.Magnitude local predictTime=_clamp(speed3/80,0.08,0.35)local predictedPos=target.Position+targetVel*predictTime local targetHead=target.Parent and target.Parent:FindFirstChild("Head")local targetHeight=targetHead and targetHead.Position.Y or target.Position.Y local myHeight=root.Position.Y+(hum.HipHeight or 0)local heightDiff=targetHeight-myHeight local verticalCorrection=_clamp(heightDiff*0.15,-1.5,1.5)local flatTarget=_V3new(predictedPos.X,root.Position.Y+verticalCorrection,predictedPos.Z)local toPredict=flatTarget-root.Position if toPredict.Magnitude>0.1 then local goalCF=_CFlookAt(root.Position,flatTarget)local diffCF=root.CFrame:Inverse()*goalCF local _,ry,_=diffCF:ToEulerAnglesXYZ()ry=_clamp(ry,-2.5,2.5)root.AssemblyAngularVelocity=root.CFrame:VectorToWorldSpace(_V3new(0,ry*42,0))end end function startBodyLock()if _bodyLockConn then _bodyLockConn:Disconnect()end local acc=0 _bodyLockConn=RunService.Heartbeat:Connect(function(dt)if not bodyLockEnabled then return end if _blSuppressCount>0 then return end acc=acc+dt if acc<0.033 then return end acc=0 _bodyLockTick()end)end function stopBodyLock()if _bodyLockConn then _bodyLockConn:Disconnect()_bodyLockConn=nil end local c=LP.Character local root=c and c:FindFirstChild("HumanoidRootPart")if root then root.AssemblyAngularVelocity=_V3zero root.AssemblyLinearVelocity=_V3new(root.AssemblyLinearVelocity.X,-0.1,root.AssemblyLinearVelocity.Z)end local hum2=c and c:FindFirstChildOfClass("Humanoid")if hum2 then hum2.AutoRotate=true end end function _suppressBodyLock()_blSuppressCount=_blSuppressCount+1 if _blSuppressCount==1 and bodyLockEnabled then _blWasEnabled=true stopBodyLock()if bodyLockSetVisual then bodyLockSetVisual(false)end if _blRestoreTimer then task.cancel(_blRestoreTimer)_blRestoreTimer=nil end _blSmoothRestore=false end end function _unsuppressBodyLock(delayed)if _blSuppressCount>0 then _blSuppressCount=_blSuppressCount-1 end if _blSuppressCount==0 and _blWasEnabled then _blWasEnabled=false if _blRestoreTimer then pcall(task.cancel,_blRestoreTimer)_blRestoreTimer=nil end local function restore()_blRestoreTimer=nil if bodyLockEnabled then _blSmoothRestore=true startBodyLock()if bodyLockSetVisual then bodyLockSetVisual(true)end task.delay(0.5,function()_blSmoothRestore=false end)end end if delayed then _blRestoreTimer=task.delay(1,restore)else restore()end end end textLabel2=nil function setupSpeedIndicator(char)local head=char:WaitForChild("Head",5)if not head then return end for _,name in ipairs({"MVPHubSpeedIndicator","DiscordText","RivalHubDiscordTag"})do local old=head:FindFirstChild(name)if old then old:Destroy()end end speedLabel=nil MVPUI.speedStroke=nil local tag=Instance.new("BillboardGui",head)tag.Name="RivalHubDiscordTag"tag.Size=UDim2.fromOffset(210,48)tag.StudsOffset=Vector3.new(0,3.6,0)tag.AlwaysOnTop=true tag.LightInfluence=0 tag.MaxDistance=0 local text=Instance.new("TextLabel",tag)text.Name="DiscordText"text.Size=UDim2.new(1,0,0,25)text.Position=UDim2.fromOffset(0,0)text.BackgroundTransparency=1 text.Text="discord.gg/garama"text.TextColor3=MVPUI.theme.accent text.TextStrokeColor3=Color3.fromRGB(10,10,14)text.TextStrokeTransparency=0.12 text.Font=Enum.Font.GothamBlack text.TextSize=18 MVPUI.discordLabel=text local spd=Instance.new("TextLabel",tag)spd.Name="SpeedText"spd.Size=UDim2.new(1,0,0,20)spd.Position=UDim2.fromOffset(0,25)spd.BackgroundTransparency=1 local cur=0 pcall(function()cur=math.floor((getActiveMoveSpeed and getActiveMoveSpeed())or NS or 0)end)spd.Text=tostring(cur).."-"spd.TextColor3=MVPUI.theme.accent spd.TextStrokeColor3=Color3.fromRGB(10,10,14)spd.TextStrokeTransparency=0.12 spd.Font=Enum.Font.GothamBold spd.TextSize=14 speedLabel=spd textLabel2=spd MVPUI.theme.bindKeep(function(T)if not tag.Parent then return false end text.TextColor3=T.accent spd.TextColor3=T.accent end)MVPUI.holiday.install(tag)end function updateSpeedIndicatorText()if not speedLabel or not speedLabel.Parent then return end local cur=NS or 0 pcall(function()if getActiveMoveSpeed then cur=getActiveMoveSpeed()end end)speedLabel.Text=tostring(math.floor(tonumber(cur)or 0)).."-"speedLabel.TextColor3=MVPUI.theme.accent end local unwalkSavedAnimate=nil function startUnwalk()local c=LP.Character if not c then return end local hum=c:FindFirstChildOfClass("Humanoid")if hum then for _,t in ipairs(hum:GetPlayingAnimationTracks())do pcall(function()t:Stop()end)end end local anim=c:FindFirstChild("Animate")if anim then unwalkSavedAnimate=anim:Clone()anim:Destroy()end end function stopUnwalk()local c=LP.Character if c then local existing=c:FindFirstChild("Animate")if not existing then local src=game:GetService("StarterPlayer"):FindFirstChildOfClass("StarterCharacterScripts")local starterAnim=src and src:FindFirstChild("Animate")if starterAnim then starterAnim:Clone().Parent=c elseif unwalkSavedAnimate then unwalkSavedAnimate:Clone().Parent=c end end end unwalkSavedAnimate=nil end function refreshSpeedModeLabel()if modeValLbl then if laggerCarryToggled then modeValLbl.Text="Lagger Carry"elseif laggerToggled then modeValLbl.Text="Lagger Normal"elseif speedMode then modeValLbl.Text="Carry"else modeValLbl.Text="Normal"end end if setCarryModeVisual then setCarryModeVisual(speedMode)end if setLaggerModeVisual then setLaggerModeVisual(laggerToggled)end if setLaggerCarryVisual then setLaggerCarryVisual(laggerCarryToggled)end if updateSpeedIndicatorText then pcall(updateSpeedIndicatorText)end end function resetMovementState()refreshSpeedModeLabel()if mobSetCarry then mobSetCarry(speedMode)end if mobSetLagger1 then mobSetLagger1(laggerToggled)end if mobSetLagger2 then mobSetLagger2(laggerCarryToggled)end if setLaggerModeVisual then setLaggerModeVisual(laggerToggled)end if setLaggerCarryVisual then setLaggerCarryVisual(laggerCarryToggled)end end function toggleCarryMode()if laggerToggled or laggerCarryToggled then laggerToggled=false;laggerCarryToggled=false;speedMode=true else speedMode=not speedMode end resetMovementState()if _G.__MVPHubApplySpeedNow then pcall(_G.__MVPHubApplySpeedNow)end end function toggleLaggerMode()if laggerCarryToggled then laggerCarryToggled=false end speedMode=false;laggerToggled=not laggerToggled resetMovementState()if _G.__MVPHubApplySpeedNow then pcall(_G.__MVPHubApplySpeedNow)end end   function toggleLaggerCycle()if speedMode then speedMode=false laggerToggled=true laggerCarryToggled=false elseif laggerToggled then speedMode=false laggerToggled=false laggerCarryToggled=true else speedMode=true laggerToggled=false laggerCarryToggled=false end resetMovementState()if _G.__MVPHubApplySpeedNow then pcall(_G.__MVPHubApplySpeedNow)end end function stopAutoLeft()if alConn then alConn:Disconnect();alConn=nil end alPhase=1 local char=LP.Character if char then local hum=char:FindFirstChildOfClass("Humanoid")if hum then hum:Move(_V3zero,false)end end if autoLeftSetVisual then autoLeftSetVisual(false)end if mobSetAutoLeft then mobSetAutoLeft(false)end _unsuppressBodyLock(true)end function startAutoLeft()if autoRightEnabled then autoRightEnabled=false stopAutoRight()if autoRightSetVisual then autoRightSetVisual(false)end if mobSetAutoRight then mobSetAutoRight(false)end end disableAllAimbots()_suppressBodyLock()if alConn then alConn:Disconnect()end alPhase=1 alConn=RunService.Heartbeat:Connect(function()if not autoLeftEnabled then return end local char=LP.Character if not char then return end local root=char:FindFirstChild("HumanoidRootPart")local hum=char:FindFirstChildOfClass("Humanoid")if not root or not hum then return end local spd=laggerToggled and LAGGER_SPEED or NS if alPhase==1 then local tgt=_V3new(AP.L1.X,root.Position.Y,AP.L1.Z)if(tgt-root.Position).Magnitude<1 then alPhase=2 local d=AP.L2-root.Position local mv=_V3new(d.X,0,d.Z).Unit hum:Move(mv,false)root.AssemblyLinearVelocity=_V3new(mv.X*spd,root.AssemblyLinearVelocity.Y,mv.Z*spd)return end local d=AP.L1-root.Position local mv=_V3new(d.X,0,d.Z).Unit hum:Move(mv,false)root.AssemblyLinearVelocity=_V3new(mv.X*spd,root.AssemblyLinearVelocity.Y,mv.Z*spd)elseif alPhase==2 then local tgt=_V3new(AP.L2.X,root.Position.Y,AP.L2.Z)if(tgt-root.Position).Magnitude<1 then hum:Move(_V3zero,false)root.AssemblyLinearVelocity=_V3zero autoLeftEnabled=false if alConn then alConn:Disconnect();alConn=nil end alPhase=1 if autoLeftSetVisual then autoLeftSetVisual(false)end if mobSetAutoLeft then mobSetAutoLeft(false)end _unsuppressBodyLock(true)local facePos=_V3new(AP.L_FACE.X,root.Position.Y,AP.L_FACE.Z)if(facePos-root.Position).Magnitude>0.01 then root.CFrame=_CFnew(root.Position,facePos)end return end local d=AP.L2-root.Position local mv=_V3new(d.X,0,d.Z).Unit hum:Move(mv,false)root.AssemblyLinearVelocity=_V3new(mv.X*spd,root.AssemblyLinearVelocity.Y,mv.Z*spd)end end)end function stopAutoRight()if arConn then arConn:Disconnect();arConn=nil end arPhase=1 local char=LP.Character if char then local hum=char:FindFirstChildOfClass("Humanoid")if hum then hum:Move(_V3zero,false)end end if autoRightSetVisual then autoRightSetVisual(false)end if mobSetAutoRight then mobSetAutoRight(false)end _unsuppressBodyLock(true)end function startAutoRight()if autoLeftEnabled then autoLeftEnabled=false stopAutoLeft()if autoLeftSetVisual then autoLeftSetVisual(false)end if mobSetAutoLeft then mobSetAutoLeft(false)end end disableAllAimbots()_suppressBodyLock()if arConn then arConn:Disconnect()end arPhase=1 arConn=RunService.Heartbeat:Connect(function()if not autoRightEnabled then return end local char=LP.Character if not char then return end local root=char:FindFirstChild("HumanoidRootPart")local hum=char:FindFirstChildOfClass("Humanoid")if not root or not hum then return end local spd=laggerToggled and LAGGER_SPEED or NS if arPhase==1 then local tgt=_V3new(AP.R1.X,root.Position.Y,AP.R1.Z)if(tgt-root.Position).Magnitude<1 then arPhase=2 local d=AP.R2-root.Position local mv=_V3new(d.X,0,d.Z).Unit hum:Move(mv,false)root.AssemblyLinearVelocity=_V3new(mv.X*spd,root.AssemblyLinearVelocity.Y,mv.Z*spd)return end local d=AP.R1-root.Position local mv=_V3new(d.X,0,d.Z).Unit hum:Move(mv,false)root.AssemblyLinearVelocity=_V3new(mv.X*spd,root.AssemblyLinearVelocity.Y,mv.Z*spd)elseif arPhase==2 then local tgt=_V3new(AP.R2.X,root.Position.Y,AP.R2.Z)if(tgt-root.Position).Magnitude<1 then hum:Move(_V3zero,false)root.AssemblyLinearVelocity=_V3zero autoRightEnabled=false if arConn then arConn:Disconnect();arConn=nil end arPhase=1 if autoRightSetVisual then autoRightSetVisual(false)end if mobSetAutoRight then mobSetAutoRight(false)end _unsuppressBodyLock(true)local facePos=_V3new(AP.R_FACE.X,root.Position.Y,AP.R_FACE.Z)if(facePos-root.Position).Magnitude>0.01 then root.CFrame=_CFnew(root.Position,facePos)end return end local d=AP.R2-root.Position local mv=_V3new(d.X,0,d.Z).Unit hum:Move(mv,false)root.AssemblyLinearVelocity=_V3new(mv.X*spd,root.AssemblyLinearVelocity.Y,mv.Z*spd)end end)end     do if not _G.InstaResetLoaded then _G.InstaResetLoaded=true local resetCooldown=false local resetThread=nil local currentResetChar=nil local resetSuccessful=false local stopResetSequence=false local cameraLocked=false local lockedCameraCFrame=nil local _lastInstaResetRequest=0 local function instaResetFast()if resetCooldown then return end resetCooldown=true resetSuccessful=false stopResetSequence=false cameraLocked=false local character=LP.Character if not character then resetCooldown=false return end local humanoid=character:FindFirstChildOfClass("Humanoid")if not humanoid then resetCooldown=false return end local cam=workspace.CurrentCamera if cam then lockedCameraCFrame=cam.CFrame cameraLocked=true cam.CFrame=lockedCameraCFrame end currentResetChar=character local isRespawning=false resetThread=task.spawn(function()local attempts=0 local maxAttempts=40 local originalHipHeight=humanoid.HipHeight while character and character.Parent and humanoid and humanoid.Health>0 and not isRespawning and not stopResetSequence do if LP.Character~=character then isRespawning=true break end pcall(function()humanoid.HipHeight=1e30 humanoid.AutoRotate=true local rootPart=character:FindFirstChild("HumanoidRootPart")if rootPart then rootPart.CanCollide=false end for _,part in ipairs(character:GetChildren())do if part:IsA("BasePart")and part.Name~="HumanoidRootPart"then part.CanCollide=false end end end)if not character or not character.Parent or not humanoid or humanoid.Health<=0 or LP.Character~=character then resetSuccessful=true break end attempts=attempts+1 if attempts>=maxAttempts then break end task.wait(0.05)end if not resetSuccessful then if character and character.Parent and humanoid and humanoid.Health>0 and not isRespawning then pcall(function()humanoid.Health=0 end)task.wait(0.1)if not character.Parent or humanoid.Health<=0 then resetSuccessful=true end end end if not resetSuccessful and character and character.Parent and humanoid then pcall(function()humanoid.HipHeight=originalHipHeight local rootPart=character:FindFirstChild("HumanoidRootPart")if rootPart then rootPart.CanCollide=true end for _,part in ipairs(character:GetChildren())do if part:IsA("BasePart")and part.Name~="HumanoidRootPart"then part.CanCollide=true end end end)end cameraLocked=false resetCooldown=false resetThread=nil currentResetChar=nil stopResetSequence=false end)end local function instaReset()local now=os.clock()if now-_lastInstaResetRequest<0.75 then return end _lastInstaResetRequest=now instaResetFast()end if LP then LP.CharacterAdded:Connect(function()stopResetSequence=true if resetThread then pcall(task.cancel,resetThread);resetThread=nil end resetCooldown=false currentResetChar=nil cameraLocked=false end)end task.spawn(function()while true do task.wait(0.016)local cam=workspace.CurrentCamera if cameraLocked and lockedCameraCFrame and cam then cam.CFrame=lockedCameraCFrame end end end)_G.InstaReset={Trigger=instaReset}end end do LustFloat={RISE=17,RATE=55,CYCLE=2.5,PAUSE=0.5,SAMPLE=0.08,PIT_MARGIN=15,conn=nil,thread=nil,charConn=nil,running=false,locked=false,targetY=nil,baseY=nil,baseGround=nil,safeValid=false,safeX=0,safeZ=0,safeY=0,cycleToken=0,respawnToken=0,params=nil}function LustFloat.getHRP()local c=LP and LP.Character if not c then return nil,nil end return c:FindFirstChild("HumanoidRootPart"),c:FindFirstChildOfClass("Humanoid")end function LustFloat.findGround(char,hrp)local F=LustFloat local params=F.params if not params then params=RaycastParams.new()params.FilterType=Enum.RaycastFilterType.Exclude params.IgnoreWater=true pcall(function()params.RespectCanCollide=true end)F.params=params end local filter={char}for _,plr in ipairs(Players:GetPlayers())do if plr~=LP and plr.Character then filter[#filter+1]=plr.Character end end local half=math.max((hrp.Size.Y or 2)*0.5,1)local origin=hrp.Position local startY=origin.Y-half-0.1 for _=1,6 do params.FilterDescendantsInstances=filter local res=Workspace:Raycast(Vector3.new(origin.X,startY,origin.Z),Vector3.new(0,-1000,0),params)if not res then return nil,half end local part=res.Instance if part and part:IsA("BasePart")and part.CanCollide then local model=part:FindFirstAncestorOfClass("Model")if not(model and model:FindFirstChildOfClass("Humanoid"))then return res.Position.Y,half end end if part then filter[#filter+1]=part end startY=res.Position.Y-0.05 end return nil,half end function LustFloat.safeGround(g)local F=LustFloat return g and(not F.baseGround or g>=F.baseGround-F.PIT_MARGIN)end function LustFloat.groundTP()local F=LustFloat local char=LP and LP.Character local hrp,hum=F.getHRP()if not char or not hrp or not hum or hum.Health<=0 then return end local pos=hrp.Position local groundY,half=F.findGround(char,hrp)if not F.safeGround(groundY)and F.safeValid then groundY=F.safeY end local targetY;if groundY then half=half or 1 local off=hum.RigType~=Enum.HumanoidRigType.R6 and half+(hum.HipHeight or half*2)or half*3 if off<1 or off>12 then off=half*3 end targetY=groundY+off+0.15 elseif F.baseY then targetY=F.baseY end if targetY and targetY>-400 then pcall(function()hrp.CFrame=CFrame.new(pos.X,targetY,pos.Z)*hrp.CFrame.Rotation hrp.AssemblyLinearVelocity=Vector3.zero hrp.AssemblyAngularVelocity=Vector3.zero end)end end function LustFloat.startLoop()local F=LustFloat if F.conn then return end F.locked=false F.targetY=nil local char0=LP and LP.Character local root0=char0 and char0:FindFirstChild("HumanoidRootPart")local hum0=char0 and char0:FindFirstChildOfClass("Humanoid")if hum0 and hum0.FloorMaterial~=Enum.Material.Air then pcall(function()hum0:ChangeState(Enum.HumanoidStateType.Freefall)end)end F.safeValid=false F.baseGround=nil if char0 and root0 then local ok,g=pcall(F.findGround,char0,root0)if ok and g then F.baseGround=g F.safeX,F.safeZ,F.safeY=root0.Position.X,root0.Position.Z,g F.safeValid=true end end local cChar,cRoot,cHum=nil,nil,nil local sample=0 F.conn=RunService.Heartbeat:Connect(function(dt)if not F.running then return end local char=LP and LP.Character if char~=cChar or not cRoot or not cRoot.Parent then cChar=char cRoot=char and char:FindFirstChild("HumanoidRootPart")or nil cHum=char and char:FindFirstChildOfClass("Humanoid")or nil end if not cRoot or not cHum or cHum.Health<=0 then return end local cf,pos,vel=cRoot.CFrame,cRoot.Position,cRoot.AssemblyLinearVelocity sample=sample+dt if sample>=F.SAMPLE then sample=0 local ok,g=pcall(F.findGround,cChar,cRoot)if ok and F.safeGround(g)then F.safeX,F.safeZ,F.safeY=pos.X,pos.Z,g F.safeValid=true elseif ok and F.safeValid and F.baseGround and pos.Y<F.baseGround-F.PIT_MARGIN and vel.Y<-8 then cRoot.CFrame=CFrame.new(F.safeX,pos.Y,F.safeZ)*cf.Rotation end end if not F.targetY then F.baseY=pos.Y F.targetY=pos.Y+F.RISE end local y=F.targetY if not F.locked then y=math.min(pos.Y+F.RATE*dt,F.targetY)if y>=F.targetY then F.locked=true end end cRoot.CFrame=CFrame.new(cRoot.Position.X,y,cRoot.Position.Z)*cf.Rotation cRoot.AssemblyLinearVelocity=Vector3.new(vel.X,0,vel.Z)end)end function LustFloat.stopLoop(tpDown)local F=LustFloat if F.conn then pcall(function()F.conn:Disconnect()end)F.conn=nil end if tpDown then pcall(F.groundTP)end end function LustFloat.spawnCycle()local F=LustFloat F.cycleToken=F.cycleToken+1 local token=F.cycleToken if F.thread then pcall(task.cancel,F.thread)end F.thread=task.spawn(function()while F.running and F.cycleToken==token do task.wait(F.CYCLE)if not F.running or F.cycleToken~=token then break end F.stopLoop(true)task.wait(F.PAUSE)if F.running and F.cycleToken==token then F.startLoop()end end F.thread=nil end)end function LustFloat.enable()local F=LustFloat if F.running then return end F.running=true F.startLoop()F.spawnCycle()end function LustFloat.disable()local F=LustFloat if not F.running then return end F.running=false F.cycleToken=F.cycleToken+1 if F.thread then pcall(task.cancel,F.thread)F.thread=nil end F.stopLoop(true)F.safeValid=false F.baseGround=nil end function LustFloatSet(state)if state then LustFloat.enable()else LustFloat.disable()end end function LustFloatToggle()LustFloatSet(not LustFloat.running)end LustFloat.charConn=LP.CharacterAdded:Connect(function(char)if not LustFloat.running then return end LustFloat.cycleToken=LustFloat.cycleToken+1 LustFloat.stopLoop(false)task.spawn(function()local hrp=char:WaitForChild("HumanoidRootPart",5)local hum=char:WaitForChild("Humanoid",5)if not hrp or not hum then return end task.wait(0.3)if LustFloat.running then LustFloat.startLoop()LustFloat.spawnCycle()end end)end)  MVPCombat={alive=true,bypassActive=false,engine=nil,}BAT_BYPASS_SPEED=tonumber(BAT_BYPASS_SPEED)or 58 BAT_BYPASS_LAGGER_SPEED=tonumber(BAT_BYPASS_LAGGER_SPEED)or 40 do local C=MVPCombat
function C.refresh()
if C.bypassLabel and C.bypassLabel.Parent then C.bypassLabel.Text="BAT\nBYPASS" end
if C.bypassSetVisual then C.bypassSetVisual(C.bypassActive) end
end
function C.syncSpeeds()
local normal=tonumber(BAT_BYPASS_SPEED)or 58
local lagger=tonumber(BAT_BYPASS_LAGGER_SPEED)or 40
local api=C.engine
if api and api.setSpeeds then pcall(api.setSpeeds,normal,lagger) end
end
function C.stopBypass()
local api=C.engine
if api and api.stop then pcall(api.stop) end
C.bypassActive=false
C.refresh()
end
function C.startBypass()
if not C.alive then return false end
if MVPUI and MVPUI.batV3 and MVPUI.batV3.enabled then pcall(MVPUI.batV3.stop) end
C.stopBypass()
local api=C.engine
if not api or type(api.start)~="function" then C.bypassActive=false C.refresh() return false end
local ok,started=pcall(api.start)
C.bypassActive=ok and started~=false
C.refresh()
return C.bypassActive
end
function C.cleanup()
if not C.alive then return end
if MVPUI and MVPUI.batV3 then pcall(MVPUI.batV3.stop) end
C.stopBypass()
C.alive=false
local api=C.engine
if api and api.cleanup then pcall(api.cleanup) end
if C.guiConnection then C.guiConnection:Disconnect() C.guiConnection=nil end
end
enableAutoBat=function()return false end
disableAutoBat=function()end
startAimbotAdapt=function()return false end
stopAimbotAdapt=function()end
startBatBypassAdapt=C.startBypass
stopBatBypassAdapt=C.stopBypass
queueAutoBatStart=function()return false end
startBatBypass=C.startBypass
stopBatBypass=C.stopBypass
_G.__MVPHubStartBatBypass=C.startBypass
_G.__MVPHubStopBatBypass=C.stopBypass
_G.__MVPHubIsBatBypass=function()return C.bypassActive end
_G.__MVPBatBypassState={enabled=false,source="Bat Bypass",start=C.startBypass,stop=C.stopBypass}
_G.__MVPCombatCleanup=C.cleanup
end end do local C=MVPCombat local YoutAim=(function()
local A={enabled=false,conn=nil,charConn=nil,target=nil,nextSwingAt=0,lastClean=0,intended=Vector3.zero,track=setmetatable({},{__mode="k"}),conns={},prevAutoRotate=nil,prevHumanoid=nil}
local SAMPLES=6
local function aimSpeed()local s=tonumber(State and State.bypassBatSpeed)or tonumber(BYPASS_AIMBOT_SPEED)or 58 if s~=s or s<=0 or s==math.huge then s=58 end return s end
local function isBatName(n)n=string.lower(n)return string.find(n,"bat",1,true)~=nil or string.find(n,"slap",1,true)~=nil end
function A.resetTrack()A.intended=Vector3.zero A.nextSwingAt=0 A.track=setmetatable({},{__mode="k"})end
function A.disconnectAll()for i=#A.conns,1,-1 do local c=A.conns[i]if c then pcall(function()c:Disconnect()end)end A.conns[i]=nil end A.conn=nil A.charConn=nil end
function A.equipBat()local char=LP.Character if not char then return nil end local hum=char:FindFirstChildOfClass("Humanoid")for _,t in ipairs(char:GetChildren())do if t:IsA("Tool")and isBatName(t.Name)then return t end end local bat=nil local bp=LP:FindFirstChildOfClass("Backpack")if bp then for _,t in ipairs(bp:GetChildren())do if t:IsA("Tool")and isBatName(t.Name)then bat=t break end end end if bat and hum then pcall(function()hum:EquipTool(bat)end)if bat.Parent~=char then pcall(function()bat.Parent=char end)end end return bat end
function A.swing(char)if not autoSwingEnabled then return end char=char or LP.Character if not char then return end local held=char:FindFirstChildOfClass("Tool")if held then local hn=string.lower(held.Name)if not(string.find(hn,"bat",1,true)or string.find(hn,"slap",1,true)or string.find(hn,"glove",1,true))then return end end local bat=A.equipBat()if bat and bat:IsA("Tool")then pcall(function()bat:Activate()end)pcall(function()local ev=bat:FindFirstChildWhichIsA("RemoteEvent")if ev then ev:FireServer()end end)end end
local function validTarget(root)if not root or not root.Parent then return false end local hum=root.Parent:FindFirstChildOfClass("Humanoid")return hum~=nil and hum.Health>0 end
function A.pickTarget(me)local current=A.target local currentDistance=math.huge if validTarget(current)then currentDistance=(current.Position-me.Position).Magnitude else current=nil end local best,bestDistance=nil,math.huge for _,plr in ipairs(Players:GetPlayers())do if plr~=LP and plr.Character then local root=plr.Character:FindFirstChild("HumanoidRootPart")if root and validTarget(root)then local d=(root.Position-me.Position).Magnitude if d<bestDistance then bestDistance,best=d,root end end end end if current and best and best~=current and currentDistance-bestDistance<4 then best=current end A.target=best return best end
function A.trueVelocity(root,now)if not root or not root.Parent then return Vector3.zero end local rec=A.track[root]if not rec then rec={s={},vel=Vector3.zero,ready=false}A.track[root]=rec end local pos=root.Position local last=rec.s[#rec.s]if last then local ddt=now-last.t if ddt>1/240 and ddt<0.2 then local raw=(pos-last.pos)/ddt local cl=Vector3.new(math.clamp(raw.X,-150,150),math.clamp(raw.Y,-150,150),math.clamp(raw.Z,-150,150))if rec.ready then rec.vel=rec.vel:Lerp(cl,0.5)else rec.vel=cl rec.ready=true end end end table.insert(rec.s,{pos=pos,t=now})while#rec.s>SAMPLES do table.remove(rec.s,1)end return rec.vel end
function A.readVelocity(target,now)local raw=target.AssemblyLinearVelocity local tracked=A.trueVelocity(target,now)if not tracked or tracked.Magnitude<0.5 then if raw.Magnitude>400 then return Vector3.zero end return raw end local diff,rawMag,trackMag=(raw-tracked).Magnitude,raw.Magnitude,tracked.Magnitude if rawMag>250 or diff>math.max(80,trackMag*1.5)then return tracked end return raw end
function A.step(root,hum,target)local me,them=root.Position,target.Position local spd=aimSpeed()local now=os.clock()if now-A.lastClean>=5 then A.lastClean=now for tr in pairs(A.track)do if not tr.Parent then A.track[tr]=nil end end end local tv=A.readVelocity(target,now)local predictPos=them+tv*0.14+target.CFrame.LookVector*0.3 local dir=predictPos-me local flat=Vector3.new(dir.X,0,dir.Z)local flatDir=flat.Magnitude>0.01 and flat.Unit or Vector3.zero local yVel=(them.Y+3.7-me.Y)*19.5+tv.Y*0.8 if hum.FloorMaterial~=Enum.Material.Air then yVel=math.max(yVel,13)end yVel=math.clamp(yVel,-70,110)local desired=Vector3.new(flatDir.X*spd,yVel,flatDir.Z*spd)root.AssemblyLinearVelocity=root.AssemblyLinearVelocity:Lerp(desired,0.8)A.intended=desired local predictTime=math.clamp(tv.Magnitude/150,0.05,0.2)local predictedPos=them+tv*predictTime if(predictedPos-me).Magnitude>0.1 then local rx,ry,rz=(root.CFrame:Inverse()*CFrame.lookAt(me,predictedPos)):ToEulerAnglesXYZ()root.AssemblyAngularVelocity=root.CFrame:VectorToWorldSpace(Vector3.new(math.clamp(rx,-2.5,2.5)*42,math.clamp(ry,-2.5,2.5)*42,math.clamp(rz,-2.5,2.5)*42))end local vel=root.AssemblyLinearVelocity if math.abs(vel.X)>350 or math.abs(vel.Z)>350 then root.AssemblyLinearVelocity=A.intended end return(root.Position-them).Magnitude<=8 end
function A.loop()if not A.enabled then return end if _mySession and _mySession~=_G.MVPHubSession then A.stop()return end local char=LP.Character local root=char and char:FindFirstChild("HumanoidRootPart")local hum=char and char:FindFirstChildOfClass("Humanoid")if not root or not hum or hum.Health<=0 then return end if not char:FindFirstChildOfClass("Tool")then pcall(A.equipBat)end local target=A.pickTarget(root)if not target then hum.AutoRotate=true root.AssemblyAngularVelocity=Vector3.zero A.resetTrack()return end hum.AutoRotate=false local inRange=A.step(root,hum,target)if inRange and autoSwingEnabled and os.clock()>=A.nextSwingAt then A.nextSwingAt=os.clock()+0.08 pcall(A.swing,char)end end
function A.stop()if not A.enabled and not A.conn then return end A.enabled=false A.disconnectAll()A.target=nil A.resetTrack()local char=LP.Character local hum=char and char:FindFirstChildOfClass("Humanoid")local root=char and char:FindFirstChild("HumanoidRootPart")local prev=A.prevHumanoid if prev and prev.Parent then pcall(function()prev.AutoRotate=A.prevAutoRotate==nil and true or A.prevAutoRotate prev.PlatformStand=false end)elseif hum then pcall(function()hum.AutoRotate=true hum.PlatformStand=false end)end if root then pcall(function()root.AssemblyAngularVelocity=Vector3.zero end)end A.prevHumanoid=nil A.prevAutoRotate=nil if _unsuppressBodyLock then pcall(_unsuppressBodyLock,true)end end
function A.start()if A.enabled and A.conn then return true end if not C.alive then return false end local char=LP.Character local hum=char and char:FindFirstChildOfClass("Humanoid")local root=char and char:FindFirstChild("HumanoidRootPart")if not hum or not root or hum.Health<=0 then return false end A.enabled=false A.disconnectAll()A.enabled=true if _suppressBodyLock then pcall(_suppressBodyLock)end A.prevHumanoid=hum A.prevAutoRotate=hum.AutoRotate A.target=nil A.resetTrack()pcall(A.equipBat)A.conn=RunService.RenderStepped:Connect(function()pcall(A.loop)end)table.insert(A.conns,A.conn)A.charConn=LP.CharacterAdded:Connect(function()task.wait(0.35)if not A.enabled then return end A.target=nil A.resetTrack()local nc=LP.Character local nh=nc and nc:FindFirstChildOfClass("Humanoid")if nh then A.prevHumanoid=nh end pcall(A.equipBat)end)table.insert(A.conns,A.charConn)return true end
return A end)()
C.engine={start=YoutAim.start,stop=YoutAim.stop,cleanup=YoutAim.stop,setSpeeds=function(normal,lagger)local n=math.clamp(tonumber(normal)or tonumber(BYPASS_AIMBOT_SPEED)or 58,1,200)BYPASS_AIMBOT_SPEED=n BAT_AIMBOT_SPEED=n BAT_BYPASS_SPEED=n State.bypassBatSpeed=n BAT_BYPASS_LAGGER_SPEED=math.clamp(tonumber(lagger)or BAT_BYPASS_LAGGER_SPEED or 40,1,200)end,setSpeed=function(value)local n=math.clamp(tonumber(value)or tonumber(BYPASS_AIMBOT_SPEED)or 58,1,200)BYPASS_AIMBOT_SPEED=n BAT_AIMBOT_SPEED=n BAT_BYPASS_SPEED=n State.bypassBatSpeed=n end,isEnabled=function()return YoutAim.enabled==true end,}C.syncSpeeds()end   do
-- ============================================================
-- BAT V3: logica del bat aimbot V2 de Vision Hub (AntiBatBypass)
-- ============================================================
local V3={
 enabled=false,conn=nil,
 pred=setmetatable({},{__mode="k"}),
 hadTarget=false,
 prevAutoRotate=nil,prevHumanoid=nil,
 cfg={
  VERT_SPEED=52,
  DIST=-2.8,
  HEIGHT=4.75,
  V_OFF=1,
  TURN_SPEED=285,
  MAX_TURN_RATE=28,
  MAX_PREDICTION_SPEED=80,
  MAX_LEAD=0.12,
  VELOCITY_SMOOTHING=0.25,
  HORIZ_SPEED=58,
 },
}
MVPUI.batV3=V3

function V3.reset()
 V3.pred=setmetatable({},{__mode="k"})
 V3.hadTarget=false
end

function V3.findBat()
 local char=LP.Character
 if not char then return nil end
 local equipped=char:FindFirstChildOfClass("Tool")
 if equipped then
  local n=equipped.Name:lower()
  if n:find("bat") or n:find("slap") then return equipped end
 end
 local bp=LP:FindFirstChildOfClass("Backpack")
 if bp then
  for _,tool in ipairs(bp:GetChildren()) do
   if tool:IsA("Tool") then
    local n=tool.Name:lower()
    if n:find("bat") or n:find("slap") then return tool end
   end
  end
 end
 return nil
end

-- objetivo: jugador vivo mas cercano (devuelve su HumanoidRootPart)
function V3.nearest(myRoot)
 local best,bestDist=nil,math.huge
 for _,player in ipairs(Players:GetPlayers()) do
  if player~=LP and player.Character then
   local tr=player.Character:FindFirstChild("HumanoidRootPart")
   local th=player.Character:FindFirstChildOfClass("Humanoid")
   if tr and th and th.Health>0 then
    local d=(tr.Position-myRoot.Position).Magnitude
    if d<bestDist then bestDist=d;best=tr end
   end
  end
 end
 return best
end

-- velocidad suavizada del objetivo (prediccion de Vision Hub)
function V3.predictVelocity(target)
 if not target then return Vector3.zero end
 local cfg=V3.cfg
 local now=tick()
 local d=V3.pred[target]
 if not d then
  V3.pred[target]={pos=target.Position,time=now,vel=Vector3.zero}
  return Vector3.zero
 end
 local vel=(target.Position-d.pos)/math.clamp(now-d.time,0.0083333333333333332,0.25)
 if vel.Magnitude>cfg.MAX_PREDICTION_SPEED then
  vel=vel.Unit*cfg.MAX_PREDICTION_SPEED
 end
 d.vel=d.vel:Lerp(vel,cfg.VELOCITY_SMOOTHING)
 d.pos=target.Position
 d.time=now
 return d.vel
end

function V3.loop()
 if not V3.enabled then return end
 local cfg=V3.cfg

 local char=LP.Character
 local hum=char and char:FindFirstChildOfClass("Humanoid")
 local root=char and char:FindFirstChild("HumanoidRootPart")
 if not root or not hum or hum.Health<=0 then return end

 -- velocidad horizontal: usa el slider "Bat Speed" del hub si es valido
 local horizSpeed=tonumber(State and State.bypassBatSpeed) or cfg.HORIZ_SPEED
 if horizSpeed~=horizSpeed or horizSpeed<=0 or horizSpeed==math.huge then
  horizSpeed=cfg.HORIZ_SPEED
 end

 if not char:FindFirstChildOfClass("Tool") then
  local bat=V3.findBat()
  if bat then pcall(function() hum:EquipTool(bat) end) end
 end

 local target=V3.nearest(root)
 if target then
  V3.hadTarget=true
  hum.AutoRotate=false

  local vel=V3.predictVelocity(target)
  local aim=target.Position
   +vel*math.clamp(vel.Magnitude/130,0.05,cfg.MAX_LEAD)
   +Vector3.new(0,cfg.V_OFF,0)
  local delta=aim-root.Position
  local flat=Vector3.new(delta.X,0,delta.Z)

  -- giro hacia el objetivo (yaw + pitch)
  if delta.Magnitude>0.01 and flat.Magnitude>0.01 then
   local yaw=root.Orientation.Y
   local yawDiff=(math.deg(math.atan2(-flat.X,-flat.Z))-yaw+180)%360-180
   local pitch=root.Orientation.X
   local pitchDiff=(math.deg(math.atan2(delta.Y,flat.Magnitude))-pitch+180)%360-180
   local turnY=math.clamp(math.rad(yawDiff)*cfg.TURN_SPEED,-cfg.MAX_TURN_RATE,cfg.MAX_TURN_RATE)
   local turnX=math.clamp(math.rad(pitchDiff)*cfg.TURN_SPEED,-cfg.MAX_TURN_RATE,cfg.MAX_TURN_RATE)
   local yawRad=math.rad(root.Orientation.Y)
   local sideDir=Vector3.new(math.cos(yawRad),0,-math.sin(yawRad))
   root.AssemblyAngularVelocity=Vector3.new(0,turnY,0)+sideDir*turnX
  else
   root.AssemblyAngularVelocity=Vector3.zero
  end

  -- movimiento: punto detras/encima del objetivo
  local unit=delta.Magnitude>0.01 and delta.Unit or Vector3.zero
  local offset=aim-unit*cfg.DIST+Vector3.new(0,cfg.HEIGHT,0)-root.Position
  local offFlat=Vector3.new(offset.X,0,offset.Z)
  local horiz=offFlat.Magnitude>0.1 and offFlat.Unit*horizSpeed or Vector3.zero
  local vert
  if math.abs(offset.Y)>0.1 then
   vert=Vector3.new(0,math.sign(offset.Y)*cfg.VERT_SPEED,0)
  else
   vert=Vector3.new(0,-2,0)
  end
  root.AssemblyLinearVelocity=horiz+vert

  if offFlat.Magnitude>0.5 then
   pcall(function() hum:Move(offFlat.Unit,false) end)
  end

  -- golpe
  local tool=char:FindFirstChildOfClass("Tool")
  if tool then
   pcall(function() tool:Activate() end)
  end
 else
  hum.AutoRotate=true
  root.AssemblyAngularVelocity=Vector3.zero
  V3.hadTarget=false
 end
end

-- sincroniza el interruptor del menu y el boton flotante
function V3.refresh()
 if V3.setVisual then pcall(V3.setVisual,V3.enabled) end
 if mobSetBatV3 then pcall(mobSetBatV3,V3.enabled) end
end

function V3.start()
 if V3.enabled then return true end
 if MVPCombat and MVPCombat.alive==false then return false end
 -- exclusivo con Bat Bypass
 if MVPCombat and MVPCombat.bypassActive then
  pcall(MVPCombat.stopBypass)
  if mobSetBatBypass then pcall(mobSetBatBypass,false) end
 end
 V3.enabled=true
 if _suppressBodyLock then pcall(_suppressBodyLock) end
 local char=LP.Character
 local hum=char and char:FindFirstChildOfClass("Humanoid")
 if hum then
  V3.prevHumanoid=hum
  V3.prevAutoRotate=hum.AutoRotate
 end
 V3.reset()
 V3.conn=RunService.RenderStepped:Connect(function()
  if _mySession~=_G.MVPHubSession then
   pcall(V3.stop)
   return
  end
  pcall(V3.loop)
 end)
 V3.refresh()
 return true
end

function V3.stop()
 if not V3.enabled then return end
 V3.enabled=false
 if V3.conn then V3.conn:Disconnect();V3.conn=nil end
 local char=LP.Character
 if char then
  local root=char:FindFirstChild("HumanoidRootPart")
  local hum=char:FindFirstChildOfClass("Humanoid")
  if root then
   root.AssemblyLinearVelocity=Vector3.zero
   root.AssemblyAngularVelocity=Vector3.zero
  end
  if hum then
   hum.AutoRotate=true
   hum.PlatformStand=false
   hum.Sit=false
   pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
   task.defer(function()
    if not hum.Parent or hum.Health<=0 then return end
    local inAir=hum.FloorMaterial==Enum.Material.Air
    pcall(function()
     hum:ChangeState(inAir and Enum.HumanoidStateType.Freefall or Enum.HumanoidStateType.Running)
    end)
   end)
  end
 end
 V3.prevHumanoid=nil
 V3.prevAutoRotate=nil
 V3.reset()
 if _unsuppressBodyLock then pcall(_unsuppressBodyLock,true) end
 V3.refresh()
end

_G.__MVPHubStartBatV3=V3.start
_G.__MVPHubStopBatV3=V3.stop
_G.__MVPHubIsBatV3=function() return V3.enabled end
end
function isBatTool(tool)if not tool then return false end for _,name in ipairs(BAT_COUNTER_SLAP_LIST)do if tool.Name==name then return true end end return tool.Name:lower():find("bat")or tool.Name:lower():find("slap")end function findBatForCounter()local char=LP.Character if not char then return nil end local backpack=LP:FindFirstChildOfClass("Backpack")for _,name in ipairs(BAT_COUNTER_SLAP_LIST)do local tool=char:FindFirstChild(name)or(backpack and backpack:FindFirstChild(name))if tool then return tool end end for _,child in ipairs(char:GetChildren())do if child:IsA("Tool")and(child.Name:lower():find("bat")or child.Name:lower():find("slap"))then return child end end if backpack then for _,child in ipairs(backpack:GetChildren())do if child:IsA("Tool")and(child.Name:lower():find("bat")or child.Name:lower():find("slap"))then return child end end end return nil end function swingBatForCounter(bat,character)local humanoid=character:FindFirstChildOfClass("Humanoid")if bat.Parent~=character and humanoid then pcall(function()humanoid:EquipTool(bat)end)task.wait(0.05)end local remote=bat:FindFirstChildOfClass("RemoteEvent")or bat:FindFirstChildOfClass("RemoteFunction")if remote and remote:IsA("RemoteEvent")then pcall(function()remote:FireServer()end)task.wait(0.1)pcall(function()remote:FireServer()end)else pcall(function()bat:Activate()end)task.wait(0.1)pcall(function()bat:Activate()end)end end batCounterDebounce=false function stopBatCounter()if Conns.batCounter then Conns.batCounter:Disconnect()Conns.batCounter=nil end batCounterDebounce=false end function startBatCounter()if Conns.batCounter then return end Conns.batCounter=RunService.Heartbeat:Connect(function()if not batCounterEnabled then return end if batCounterDebounce then return end local character=LP.Character if not character then return end local humanoid=character:FindFirstChildOfClass("Humanoid")if not humanoid then return end local state=humanoid:GetState()if state==Enum.HumanoidStateType.Physics or state==Enum.HumanoidStateType.Ragdoll or state==Enum.HumanoidStateType.FallingDown then batCounterDebounce=true _suppressBodyLock()task.spawn(function()task.wait(0.15)local bat=findBatForCounter()if bat then swingBatForCounter(bat,character)end task.wait(0.3)batCounterDebounce=false _unsuppressBodyLock(true)end)end end)end function findMedusa()local c=LP.Character if not c then return nil end for _,t in ipairs(c:GetChildren())do if t:IsA("Tool")then local n=t.Name:lower()if n:find("medusa")or n:find("head")or n:find("stone")then return t end end end local bp=LP:FindFirstChild("Backpack")if bp then for _,t in ipairs(bp:GetChildren())do if t:IsA("Tool")then local n=t.Name:lower()if n:find("medusa")or n:find("head")or n:find("stone")then return t end end end end return nil end function useMedusaCounter()if medusaDebounce then return end if _tick()-medusaLastUsed<MEDUSA_COOLDOWN then return end local c=LP.Character if not c then return end medusaDebounce=true local med=findMedusa()if not med then medusaDebounce=false;return end if med.Parent~=c then local hum2=c:FindFirstChildOfClass("Humanoid")if hum2 then hum2:EquipTool(med)end end pcall(function()med:Activate()end)medusaLastUsed=_tick()medusaDebounce=false end function onAnchorChanged(part)return part:GetPropertyChangedSignal("Anchored"):Connect(function()if medusaCounterEnabled and part.Anchored and part.Transparency==1 then useMedusaCounter()end end)end function setupMedusaCounter(char)for _,c in pairs(Conns.anchor)do pcall(function()c:Disconnect()end)end Conns.anchor={}if not char or not medusaCounterEnabled then return end for _,part in ipairs(char:GetDescendants())do if part:IsA("BasePart")then table.insert(Conns.anchor,onAnchorChanged(part))end end table.insert(Conns.anchor,char.DescendantAdded:Connect(function(part)if part:IsA("BasePart")then table.insert(Conns.anchor,onAnchorChanged(part))end end))end function stopMedusaCounter()for _,c in pairs(Conns.anchor)do pcall(function()c:Disconnect()end)end Conns.anchor={}end local DROP_ASCEND_DURATION=0.2 local DROP_ASCEND_SPEED=150 local _dropConn=nil function stopDropBrainrot()dropActive=false if _dropConn then _dropConn:Disconnect()_dropConn=nil end for _,t in ipairs(dropConnections)do if type(t)=="thread"then pcall(task.cancel,t)elseif type(t)=="RBXScriptConnection"then pcall(t.Disconnect,t)end end dropConnections={}local c=LP.Character if c then local root=c:FindFirstChild("HumanoidRootPart")if root then root.AssemblyLinearVelocity=_V3zero end end if dropBrainrotSetVisual then dropBrainrotSetVisual(false)end if mobSetDropBR then mobSetDropBR(false)end end function runDropBrainrot()if dropActive then return end local char=LP.Character local root=char and char:FindFirstChild("HumanoidRootPart")local hum=char and char:FindFirstChildOfClass("Humanoid")if not root or not hum then return end if dropMode==1 then local speedH=0 if root then local vel=root.AssemblyLinearVelocity speedH=_V3new(vel.X,0,vel.Z).Magnitude end local cooldown=(speedH>5)and 0.6 or 0.25 if _tick()-lastDropTime<cooldown then return end lastDropTime=_tick()dropActive=true if dropBrainrotSetVisual then dropBrainrotSetVisual(true)end if mobSetDropBR then mobSetDropBR(true)end local wasAutoBat=false if autoBatEnabled then wasAutoBat=true disableAutoBat()if autoBatSetVisual then autoBatSetVisual(false)end if mobSetAutoBat then mobSetAutoBat(false)end end local function finishDrop(threadRef)if threadRef and dropConnections then for i=#dropConnections,1,-1 do if dropConnections[i]==threadRef then table.remove(dropConnections,i)break end end end dropActive=false local c=LP.Character if c then local r=c:FindFirstChild("HumanoidRootPart")local h=c:FindFirstChildOfClass("Humanoid")if r then r.AssemblyLinearVelocity=_V3zero r.AssemblyAngularVelocity=_V3zero if r.Position.Y<-100 then r.CFrame=_CFnew(r.Position.X,5,r.Position.Z)end local rp=RaycastParams.new()rp.FilterDescendantsInstances={c}rp.FilterType=Enum.RaycastFilterType.Exclude local rr=workspace:Raycast(r.Position,_V3new(0,-2000,0),rp)if rr then local off=(h and h.HipHeight or 2)+(r.Size.Y/2)r.CFrame=_CFnew(r.Position.X,rr.Position.Y+off,r.Position.Z)end if h and h.Health>0 then h:ChangeState(Enum.HumanoidStateType.Running)end end end if wasAutoBat then enableAutoBat()if autoBatSetVisual then autoBatSetVisual(true)end if mobSetAutoBat then mobSetAutoBat(true)end end if dropBrainrotSetVisual then dropBrainrotSetVisual(false)end if mobSetDropBR then mobSetDropBR(false)end end local flingThread=nil flingThread=task.spawn(function()local startTime=_tick()while dropActive and(_tick()-startTime)<0.25 do RunService.Heartbeat:Wait()local c=LP.Character local r=c and c:FindFirstChild("HumanoidRootPart")if not r then break end local vel=r.AssemblyLinearVelocity vel=_V3new(0,vel.Y,0)r.AssemblyLinearVelocity=vel*10000+_V3new(0,10000,0)RunService.RenderStepped:Wait()if r and r.Parent then r.AssemblyLinearVelocity=vel end RunService.Stepped:Wait()if r and r.Parent then r.AssemblyLinearVelocity=vel+_V3new(0,0.1,0)end end finishDrop(flingThread)end)table.insert(dropConnections,flingThread)task.delay(0.35,function()if dropActive then finishDrop(flingThread)end end)return end if autoBatEnabled then autoBatEnabled=false if autoBatSetVisual then autoBatSetVisual(false)end if mobSetAutoBat then mobSetAutoBat(false)end if stopAimbotAdapt then stopAimbotAdapt()end end dropActive=true if dropBrainrotSetVisual then dropBrainrotSetVisual(true)end if mobSetDropBR then mobSetDropBR(false)end local t0=_tick()if _dropConn then _dropConn:Disconnect()end _dropConn=RunService.Heartbeat:Connect(function()local r=char and char:FindFirstChild("HumanoidRootPart")if not r then if _dropConn then _dropConn:Disconnect();_dropConn=nil end dropActive=false if dropBrainrotSetVisual then dropBrainrotSetVisual(false)end if mobSetDropBR then mobSetDropBR(false)end return end if _tick()-t0>=DROP_ASCEND_DURATION then if _dropConn then _dropConn:Disconnect();_dropConn=nil end local rp=_RayParams_new()rp.FilterDescendantsInstances={char}rp.FilterType=Enum.RaycastFilterType.Exclude local rr=workspace:Raycast(r.Position,_V3new(0,-2000,0),rp)if rr then local hum2=char:FindFirstChildOfClass("Humanoid")local off=((hum2 and hum2.HipHeight)or 2)+(r.Size.Y/2)r.CFrame=_CFnew(r.Position.X,rr.Position.Y+off,r.Position.Z)r.AssemblyLinearVelocity=_V3zero end dropActive=false if dropBrainrotSetVisual then dropBrainrotSetVisual(false)end if mobSetDropBR then mobSetDropBR(false)end return end r.Velocity=_V3new(r.Velocity.X,DROP_ASCEND_SPEED,r.Velocity.Z)end)end function executeDropWithToggle(setVisual)if dropActive then return end task.spawn(function()if setVisual then setVisual(true)end runDropBrainrot()while dropActive do task.wait()end task.wait(0.1)if setVisual then setVisual(false)end end)end local Lighting=game:GetService("Lighting")local workspace=Workspace antiLagEnabled=antiLagEnabled==true local removeAccessoriesEnabled=false local defLightBrightness=nil local defLightClock=nil local defLightAmbient=nil local defGlobalShadows=nil local defFogEnd=nil local antiLagDescConnection=nil local function applyAntiLagDerender(obj)pcall(function()if obj:IsA("Accessory")or obj:IsA("Hat")then obj:Destroy()elseif obj:IsA("BasePart")then obj.Material=Enum.Material.Plastic obj.Reflectance=0 obj.CastShadow=false elseif obj:IsA("Decal")or obj:IsA("Texture")then obj.Transparency=1 elseif obj:IsA("ParticleEmitter")or obj:IsA("Trail")or obj:IsA("Beam")or obj:IsA("Fire")or obj:IsA("Smoke")or obj:IsA("Sparkles")then obj.Enabled=false elseif obj:IsA("AnimationController")or obj:IsA("Animator")then for _,t in ipairs(obj:GetPlayingAnimationTracks())do pcall(function()t:Stop(0)end)end end end)end function enableAntiLag()removeAccessoriesEnabled=true antiLagEnabled=true if defLightBrightness==nil then defLightBrightness=Lighting.Brightness defLightClock=Lighting.ClockTime defLightAmbient=Lighting.OutdoorAmbient defGlobalShadows=Lighting.GlobalShadows defFogEnd=Lighting.FogEnd end Lighting.GlobalShadows=false Lighting.FogEnd=1e10 Lighting.Brightness=0 for _,e in pairs(Lighting:GetChildren())do pcall(function()if e:IsA("BlurEffect")or e:IsA("SunRaysEffect")or e:IsA("ColorCorrectionEffect")or e:IsA("BloomEffect")or e:IsA("DepthOfFieldEffect")then e.Enabled=false end end)end for _,obj in ipairs(workspace:GetDescendants())do applyAntiLagDerender(obj)end if antiLagDescConnection then antiLagDescConnection:Disconnect()end antiLagDescConnection=workspace.DescendantAdded:Connect(function(obj)if removeAccessoriesEnabled then applyAntiLagDerender(obj)end end)print("✅ Anti Lag ACTIVADO")end function disableAntiLag()removeAccessoriesEnabled=false antiLagEnabled=false if antiLagDescConnection then antiLagDescConnection:Disconnect()antiLagDescConnection=nil end if defLightBrightness~=nil then Lighting.Brightness=defLightBrightness end if defLightClock~=nil then Lighting.ClockTime=defLightClock end if defLightAmbient~=nil then Lighting.OutdoorAmbient=defLightAmbient end if defGlobalShadows~=nil then Lighting.GlobalShadows=defGlobalShadows end if defFogEnd~=nil then Lighting.FogEnd=defFogEnd end for _,e in pairs(Lighting:GetChildren())do pcall(function()if e:IsA("BlurEffect")or e:IsA("SunRaysEffect")or e:IsA("ColorCorrectionEffect")or e:IsA("BloomEffect")or e:IsA("DepthOfFieldEffect")then e.Enabled=true end end)end print("❌ Anti Lag DESACTIVADO")end   function applyStretchFOV(val)local cam=workspace.CurrentCamera if cam then pcall(function()cam.FieldOfView=val end)end end function enableStretch()if stretchConn then return end stretchEnabled=true local cam=workspace.CurrentCamera if not cam then return end origFOV=cam.FieldOfView or 70 applyStretchFOV(stretchFOV)stretchConn=RunService.RenderStepped:Connect(function()if not stretchEnabled then stretchConn:Disconnect()stretchConn=nil return end local c=workspace.CurrentCamera if c then c.CFrame=c.CFrame*_CFnew(0,0,0,1,0,0,0,0.7,0,0,0,1)end end)if stretchFovConn then stretchFovConn:Disconnect()end stretchFovConn=RunService.RenderStepped:Connect(function()if stretchEnabled then applyStretchFOV(stretchFOV)else stretchFovConn:Disconnect();stretchFovConn=nil end end)end function disableStretch()stretchEnabled=false if stretchConn then stretchConn:Disconnect();stretchConn=nil end if stretchFovConn then stretchFovConn:Disconnect();stretchFovConn=nil end local cam=workspace.CurrentCamera if cam then pcall(function()cam.FieldOfView=origFOV or 70 end)end end     SKY_PRESETS_LIST={"Off","Night","Aurora","Sunset","Galaxy","Cyber","Sakura","Pink Night","Blood Moon","Emerald Dawn","Volcanic","Arctic","Midnight Ocean","Vaporwave","Toxic","Solar Eclipse","Hellscape","Heaven","Storm","Sunrise","Deep Space","Lavender Dream","Inferno","Mint Sky"}SKY_PRESETS={["Off"]={kind="off"},["Night"]={clock=22,brightness=2,ambient={110,100,130},outAmb={120,110,140},sky={stars=4000,moon=18,sun=0,moonTex=true},atm={dens=0.45,color={120,60,180},decay={60,20,100},glare=0.5,haze=1.2}},["Aurora"]={clock=14,brightness=3,ambient={150,120,150},outAmb={160,130,150},atm={dens=0.55,color={255,80,200},decay={255,20,150},glare=2.5,haze=3},clouds={cover=0.7,dens=0.7,color={255,240,250}}},["Sunset"]={clock=17.2,brightness=2.5,ambient={170,120,100},outAmb={180,130,110},sky={stars=0,sun=25,moon=0},atm={dens=0.5,color={255,130,60},decay={255,80,30},glare=2,haze=2.5},clouds={cover=0.55,dens=0.55,color={255,200,140}}},["Galaxy"]={clock=0,brightness=1.5,ambient={70,60,100},outAmb={80,70,110},sky={stars=10000,moon=30,sun=0},atm={dens=0.15,color={40,20,80},decay={20,10,50},glare=0.3,haze=0.5}},["Cyber"]={clock=21,brightness=2.2,ambient={90,130,170},outAmb={100,140,180},sky={stars=2000,moon=12},atm={dens=0.4,color={0,200,255},decay={150,0,255},glare=2,haze=2},clouds={cover=0.4,dens=0.6,color={100,200,255}}},["Sakura"]={clock=11,brightness=3.5,ambient={170,150,160},outAmb={180,160,170},sky={sun=8},atm={dens=0.3,color={255,200,220},decay={255,170,200},glare=1,haze=1.5},clouds={cover=0.6,dens=0.4,color={255,250,252}}},["Pink Night"]={clock=23,brightness=2.2,ambient={120,60,110},outAmb={140,70,120},sky={stars=5000,moon=22,sun=0,moonTex=true},atm={dens=0.5,color={255,80,180},decay={140,30,100},glare=0.7,haze=1.4},clouds={cover=0.3,dens=0.5,color={180,90,150}}},["Blood Moon"]={clock=22.5,brightness=1.6,ambient={130,40,40},outAmb={150,50,50},sky={stars=1500,moon=28,sun=0,moonTex=true},atm={dens=0.6,color={220,30,30},decay={120,10,10},glare=1.4,haze=2},clouds={cover=0.5,dens=0.7,color={120,30,30}}},["Emerald Dawn"]={clock=6.5,brightness=2.8,ambient={130,170,140},outAmb={140,180,150},sky={sun=18,moon=0,stars=0},atm={dens=0.4,color={80,200,140},decay={40,150,90},glare=1.8,haze=2.2},clouds={cover=0.5,dens=0.5,color={200,255,220}}},["Volcanic"]={clock=19,brightness=2,ambient={180,80,40},outAmb={200,90,50},sky={stars=200,sun=12,moon=0},atm={dens=0.75,color={255,60,0},decay={180,20,0},glare=3,haze=3.5},clouds={cover=0.8,dens=0.9,color={120,40,20}}},["Arctic"]={clock=9,brightness=3.2,ambient={200,220,235},outAmb={210,230,245},sky={sun=10,stars=0,moon=0},atm={dens=0.3,color={180,220,255},decay={140,200,240},glare=1.5,haze=1.8},clouds={cover=0.7,dens=0.6,color={250,253,255}}},["Midnight Ocean"]={clock=1.5,brightness=1.7,ambient={60,90,130},outAmb={70,100,140},sky={stars=6000,moon=24,sun=0,moonTex=true},atm={dens=0.5,color={20,60,140},decay={10,30,90},glare=0.6,haze=1.5}},["Vaporwave"]={clock=19.5,brightness=2.4,ambient={180,120,200},outAmb={190,130,210},sky={stars=1000,moon=14},atm={dens=0.45,color={255,100,220},decay={120,60,255},glare=2.2,haze=2.4},clouds={cover=0.55,dens=0.55,color={200,150,255}}},["Toxic"]={clock=13,brightness=2.5,ambient={140,180,80},outAmb={150,190,90},atm={dens=0.55,color={100,220,40},decay={60,150,20},glare=1.8,haze=2.6},clouds={cover=0.65,dens=0.7,color={180,255,120}}},["Solar Eclipse"]={clock=12,brightness=0.9,ambient={50,40,60},outAmb={60,50,70},sky={stars=3500,sun=22,moon=0},atm={dens=0.5,color={255,140,40},decay={30,20,40},glare=2.8,haze=1.8}},["Hellscape"]={clock=18,brightness=1.8,ambient={200,60,30},outAmb={220,70,40},sky={stars=100,sun=30,moon=0},atm={dens=0.85,color={255,30,0},decay={120,0,0},glare=3.5,haze=4},clouds={cover=0.95,dens=0.95,color={80,20,10}}},["Heaven"]={clock=12,brightness=4,ambient={240,235,210},outAmb={250,245,220},sky={sun=16,moon=0,stars=0},atm={dens=0.25,color={255,250,220},decay={255,240,200},glare=3,haze=1.5},clouds={cover=0.85,dens=0.5,color={255,255,255}}},["Storm"]={clock=15,brightness=1.4,ambient={90,90,110},outAmb={100,100,120},sky={stars=0,sun=6,moon=0},atm={dens=0.65,color={80,90,120},decay={40,50,80},glare=0.5,haze=3},clouds={cover=0.95,dens=0.95,color={60,65,80}}},["Sunrise"]={clock=6.2,brightness=2.8,ambient={220,180,130},outAmb={230,190,140},sky={sun=22,stars=0,moon=0},atm={dens=0.45,color={255,180,100},decay={255,140,80},glare=2.4,haze=2.2},clouds={cover=0.4,dens=0.4,color={255,220,180}}},["Deep Space"]={clock=0,brightness=1,ambient={30,25,50},outAmb={40,35,60},sky={stars=15000,moon=0,sun=0},atm={dens=0.08,color={15,5,40},decay={5,0,20},glare=0.2,haze=0.3}},["Lavender Dream"]={clock=18.5,brightness=2.6,ambient={180,160,220},outAmb={190,170,230},sky={stars=800,moon=16,sun=0},atm={dens=0.4,color={200,160,255},decay={160,120,220},glare=1.4,haze=1.8},clouds={cover=0.55,dens=0.5,color={220,200,255}}},["Inferno"]={clock=17.5,brightness=2.2,ambient={220,100,40},outAmb={235,110,50},sky={sun=26,moon=0,stars=0},atm={dens=0.6,color={255,90,20},decay={200,40,0},glare=3,haze=3.2},clouds={cover=0.7,dens=0.7,color={200,80,40}}},["Mint Sky"]={clock=10,brightness=3.2,ambient={180,230,210},outAmb={190,240,220},sky={sun=10},atm={dens=0.32,color={150,255,210},decay={100,220,180},glare=1.6,haze=1.6},clouds={cover=0.55,dens=0.45,color={240,255,250}}},}local function _vC3(t)return Color3.fromRGB(t[1],t[2],t[3])end function _v4mpClearSky()for _,child in ipairs(Lighting:GetChildren())do if child:GetAttribute("_AdaptDuelsSky")then pcall(function()child:Destroy()end)end end local terrain=workspace:FindFirstChildOfClass("Terrain")if terrain then for _,child in ipairs(terrain:GetChildren())do if child:GetAttribute("_AdaptDuelsSky")then pcall(function()child:Destroy()end)end end end end function applyCustomSky(mode)_v4mpClearSky()local preset=SKY_PRESETS[mode]if not preset or preset.kind=="off"then Lighting.ClockTime=14 Lighting.Brightness=2 Lighting.OutdoorAmbient=Color3.fromRGB(127,127,127)Lighting.Ambient=Color3.fromRGB(127,127,127)Lighting.FogEnd=100000 Lighting.GlobalShadows=true skyTheme="Off"return end Lighting.FogStart=0 Lighting.FogEnd=100000 Lighting.FogColor=Color3.fromRGB(200,200,200)Lighting.ColorShift_Top=Color3.fromRGB(0,0,0)Lighting.ColorShift_Bottom=Color3.fromRGB(0,0,0)Lighting.GlobalShadows=true Lighting.ClockTime=preset.clock or 14 Lighting.Brightness=math.max(tonumber(preset.brightness)or 2,2.5)if preset.outAmb then Lighting.OutdoorAmbient=_vC3(preset.outAmb)end if preset.ambient then Lighting.Ambient=_vC3(preset.ambient)end local amb=Lighting.Ambient local out=Lighting.OutdoorAmbient Lighting.Ambient=Color3.fromRGB(math.max(amb.R*255,135),math.max(amb.G*255,135),math.max(amb.B*255,135))Lighting.OutdoorAmbient=Color3.fromRGB(math.max(out.R*255,145),math.max(out.G*255,145),math.max(out.B*255,145))if preset.sky then local skyInst=Instance.new("Sky")skyInst:SetAttribute("_AdaptDuelsSky",true)if preset.sky.stars then skyInst.StarCount=preset.sky.stars end if preset.sky.moon then skyInst.MoonAngularSize=preset.sky.moon end if preset.sky.sun then skyInst.SunAngularSize=preset.sky.sun end if preset.sky.moonTex then skyInst.MoonTextureId="rbxasset://sky/moon.jpg"end skyInst.Parent=Lighting end if preset.atm then local atm=Instance.new("Atmosphere")atm:SetAttribute("_AdaptDuelsSky",true)atm.Density=preset.atm.dens or 0.3 atm.Color=_vC3(preset.atm.color)atm.Decay=_vC3(preset.atm.decay)atm.Glare=preset.atm.glare or 1 atm.Haze=preset.atm.haze or 1 atm.Parent=Lighting end local terrain=workspace:FindFirstChildOfClass("Terrain")if preset.clouds and terrain then local clouds=Instance.new("Clouds")clouds:SetAttribute("_AdaptDuelsSky",true)clouds.Cover=preset.clouds.cover or 0.5 clouds.Density=preset.clouds.dens or 0.5 clouds.Color=_vC3(preset.clouds.color)clouds.Parent=terrain end skyTheme=mode end function enableVividGraphics()if vividGraphicsEnabled and#_vividEffects>0 then return end vividGraphicsEnabled=true for _,eff in ipairs(_vividEffects)do pcall(function()eff:Destroy()end)end _vividEffects={}local color=Instance.new("ColorCorrectionEffect")color.Parent=Lighting color.Saturation=0.6;color.Contrast=0.4;color.Brightness=0.05 color.TintColor=Color3.fromRGB(255,240,220)table.insert(_vividEffects,color)local bloom=Instance.new("BloomEffect")bloom.Parent=Lighting bloom.Intensity=0.8;bloom.Size=24;bloom.Threshold=1 table.insert(_vividEffects,bloom)local atmosphere=Instance.new("Atmosphere")atmosphere.Parent=Lighting atmosphere.Density=0.3;atmosphere.Offset=0.25 atmosphere.Color=Color3.fromRGB(199,199,255)atmosphere.Decay=Color3.fromRGB(106,112,125)atmosphere.Glare=0.2;atmosphere.Haze=1 table.insert(_vividEffects,atmosphere)local sun=Instance.new("SunRaysEffect")sun.Parent=Lighting sun.Intensity=0.2;sun.Spread=0.8 table.insert(_vividEffects,sun)local dof=Instance.new("DepthOfFieldEffect")dof.Parent=Lighting dof.FocusDistance=25;dof.InFocusRadius=10 dof.NearIntensity=0.2;dof.FarIntensity=0.4 table.insert(_vividEffects,dof)task.spawn(function()while vividGraphicsEnabled and color and color.Parent do color.Contrast=0.35+math.sin(tick()*2)*0.05 task.wait(0.03)end end)end function disableVividGraphics()vividGraphicsEnabled=false for _,eff in ipairs(_vividEffects)do pcall(function()eff:Destroy()end)end _vividEffects={}end function toggleVividGraphics(on)if on then enableVividGraphics()else disableVividGraphics()end saveAllSettings(true)end function applyHideButtons(state)hideButtonsEnabled=state if MobilePanel then for _,child in ipairs(MobilePanel:GetChildren())do if child:IsA("TextButton")then child.Visible=not state end end end end function toggleHideButtons(on)applyHideButtons(on)if setHideButtonsVisual then setHideButtonsVisual(on)end saveAllSettings(true)end function MVPUI.new(class,parent,props)local object=Instance.new(class)for key,value in pairs(props or{})do object[key]=value end object.Parent=parent return object end function MVPUI.round(object,radius)local corner=object:FindFirstChildOfClass("UICorner")or Instance.new("UICorner",object)corner.CornerRadius=UDim.new(0,radius or 12)return corner end function MVPUI.stroke(object,color,transparency,thickness)return MVPUI.new("UIStroke",object,{Color=color,Transparency=transparency or 0,Thickness=thickness or 1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})end function MVPUI.text(parent,text,position,size,fontSize,color,z)return MVPUI.new("TextLabel",parent,{Text=text,Position=position,Size=size,BackgroundTransparency=1,TextColor3=color or Color3.fromRGB(245,241,235),Font=Enum.Font.GothamMedium,TextSize=fontSize or 12,ZIndex=z or 8,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd})end function MVPUI.pumpkin(parent,position,size,z)local root=MVPUI.new("Frame",parent,{Name="Pumpkin",Size=UDim2.fromOffset(size,size),Position=position,BackgroundTransparency=1,ZIndex=z,Active=false})local function part(x,y,w,h,color,radius,rotation)local object=MVPUI.new("Frame",root,{Size=UDim2.fromScale(w,h),Position=UDim2.fromScale(x,y),BackgroundColor3=color,BorderSizePixel=0,Rotation=rotation or 0,ZIndex=z+1})MVPUI.round(object,radius)return object end part(0.42,0.02,0.12,0.23,Color3.fromRGB(112,125,65),3,16)part(0.04,0.22,0.92,0.68,Color3.fromRGB(164,64,24),size)part(0.09,0.20,0.52,0.70,Color3.fromRGB(246,115,37),size)part(0.40,0.20,0.51,0.70,Color3.fromRGB(222,88,27),size)local lobe=part(0.29,0.17,0.43,0.75,Color3.fromRGB(255,156,63),size)MVPUI.new("UIGradient",lobe,{Rotation=90,Color=ColorSequence.new(Color3.fromRGB(255,212,130),Color3.fromRGB(218,96,32))})part(0.24,0.38,0.16,0.12,Color3.fromRGB(33,20,17),2,-20)part(0.61,0.38,0.16,0.12,Color3.fromRGB(33,20,17),2,20)part(0.33,0.65,0.35,0.10,Color3.fromRGB(44,24,17),3)part(0.43,0.62,0.06,0.08,Color3.fromRGB(255,173,80),1)part(0.55,0.68,0.06,0.08,Color3.fromRGB(255,173,80),1)return root end function MVPUI.web(parent,position,size,z)local root=MVPUI.new("Frame",parent,{Name="Web",Position=position,Size=UDim2.fromOffset(size,size),BackgroundTransparency=1,ZIndex=z})local function line(x1,y1,x2,y2)local dx,dy=x2-x1,y2-y1 MVPUI.new("Frame",root,{Size=UDim2.fromOffset(math.sqrt(dx*dx+dy*dy),1),Position=UDim2.fromOffset((x1+x2)/2,(y1+y2)/2),AnchorPoint=Vector2.new(0.5,0.5),Rotation=math.deg(math.atan2(dy,dx)),BackgroundColor3=Color3.fromRGB(220,174,128),BackgroundTransparency=0.84,BorderSizePixel=0,ZIndex=z})end for i=0,4 do local a=math.pi*i/8 line(0,0,math.cos(a)*size,math.sin(a)*size)end for ring=1,3 do local r=size*ring/3 for i=0,3 do local a,b=math.pi*i/8,math.pi*(i+1)/8 line(math.cos(a)*r,math.sin(a)*r,math.cos(b)*r,math.sin(b)*r)end end return root end     function MVPUI.fit()if not mainUIScale or not main or not main.Parent then return end local cam=Workspace.CurrentCamera if not cam then return end local viewport=cam.ViewportSize local width=350 local scale=math.max(0.25,math.min(uiScaleValue/100,(viewport.X-24)/width,(viewport.Y-24)/460))local height=math.min(570,math.floor((viewport.Y-24)/scale))mainUIScale.Scale=scale MVPUI.width,MVPUI.height=width,height main.Size=UDim2.fromOffset(width,height)local size=Vector2.new(width*mainUIScale.Scale,height*mainUIScale.Scale)local point=main.AbsolutePosition main.Position=UDim2.fromOffset(_clamp(point.X,8,math.max(8,viewport.X-size.X-8)),_clamp(point.Y,8,math.max(8,viewport.Y-size.Y-8)))if pbFrame and pbFrame.Parent and MVPUI.hudScale then local compact=viewport.X<600 or viewport.X<viewport.Y*1.18 local right=main.Position.X.Offset+size.X+14 local room=viewport.X-right-12 local baseWidth,baseHeight=pbFrame.Size.X.Offset,pbFrame.Size.Y.Offset local hudScale=(compact and math.min(1,(viewport.X-24)/baseWidth)or math.clamp(room/baseWidth,0.45,1))*0.70 MVPUI.hudScale.Scale=hudScale local hudWidth,hudHeight=baseWidth*hudScale,baseHeight*hudScale if not savedProgressBarPos then if compact then pbFrame.Position=UDim2.fromOffset((viewport.X-hudWidth)/2,math.min(viewport.Y-hudHeight-12,main.Position.Y.Offset+size.Y+14))else pbFrame.Position=UDim2.fromOffset(viewport.X-hudWidth-12,16)end else local point=pbFrame.AbsolutePosition pbFrame.Position=UDim2.fromOffset(math.clamp(point.X,6,math.max(6,viewport.X-hudWidth-6)),math.clamp(point.Y,6,math.max(6,viewport.Y-hudHeight-6)))end end end function MVPUI.effectsLoop(root)local state=MVPUI if state.effectConn then state.effectConn:Disconnect()end local accumulator,elapsed=0,0 local connection connection=RunService.Heartbeat:Connect(function(dt)if not root.Parent or _mySession~=_G.MVPHubSession then connection:Disconnect()if state.effectConn==connection then state.effectConn=nil end return end accumulator=accumulator+dt elapsed=elapsed+dt if accumulator<1/24 then return end accumulator=0 local panel=root:FindFirstChild("Main")if not root.Enabled or not state.effects or not panel or not panel.Visible then return end for i,item in ipairs(state.animated)do if item.object.Parent then item.object.Position=item.position+UDim2.fromOffset(math.sin(elapsed*0.6+i)*(item.x or 0),math.sin(elapsed*1.1+i)*(item.y or 4))if item.rotate then item.object.Rotation=math.sin(elapsed*0.7+i)*item.rotate end end end if not MVPUI.christmasEnabled and state.titleGradient and state.titleGradient.Parent then state.titleGradient.Offset=Vector2.new(math.sin(elapsed*0.45)*0.28,0)end end)state.effectConn=connection root.Destroying:Connect(function()connection:Disconnect()if state.effectConn==connection then state.effectConn=nil end for _,tween in pairs(state.tweens)do pcall(function()tween:Cancel()end)end if state.backgroundTween then pcall(function()state.backgroundTween:Cancel()end)end state.animated,state.cards,state.tweens={},{},{}end)end -- respiracion suave de la luz de los botones activos
MVPUI.startLightLoop=function()
if MVPUI.lightLoop then return end
MVPUI.lightLoop=true
task.spawn(function()
local t0=os.clock()
local misses=0
while true do
task.wait(0.07)
local panel=MobilePanel
if not panel or not panel.Parent then
misses=misses+1
if misses>60 then break end
elseif MVPUI.effects and not MVPUI.christmasEnabled then
misses=0
local k=math.sin((os.clock()-t0)*2.6)
for _,b in ipairs(panel:GetChildren())do
if b:IsA("TextButton")and b:GetAttribute("MobActive")==true then
local ga=b:FindFirstChild("MVPGlowA")
local gb=b:FindFirstChild("MVPGlowB")
if ga and ga.Visible then ga.BackgroundTransparency=0.87+0.05*k end
if gb and gb.Visible then gb.BackgroundTransparency=0.8+0.04*k end
end
end
else
misses=0
end
end
MVPUI.lightLoop=false
end)
end
-- si cambia el fondo (y con el la paleta) los botones se repintan solos
MVPUI.theme.bindKeep(function()
local p=MobilePanel
if p and p.Parent and paintFloatingBtn then
for _,b in ipairs(p:GetChildren())do
if b:IsA("TextButton")and b:FindFirstChild("BtnGrad")then paintFloatingBtn(b,b:GetAttribute("MobActive")==true)end
end
end
end)
function paintFloatingBtn(button,active)
if not button or not button.Parent then return end
if MVPUI.startLightLoop then MVPUI.startLightLoop()end
local _shade=button and button:FindFirstChild("BgShade",true)
if _shade then _shade.BackgroundTransparency=active and 0.55 or 0.35 end
local _xmas=MVPUI.holiday.paintButton(button,active)
if button then
local _sh=button:FindFirstChild("MVPShine")
if _sh then _sh.Visible=not _xmas end
for _,gn in ipairs({"MVPGlowA","MVPGlowB","MVPAccent"})do
local g=button:FindFirstChild(gn)
if g and _xmas then g.Visible=false end
end
end
if _xmas then return end
if not button or not button.Parent then return end
local RED=Color3.fromRGB(220,28,42)
local RED2=Color3.fromRGB(140,10,20)
local BLACK=Color3.fromRGB(8,8,10)
local GRAY=Color3.fromRGB(28,28,32)
local WHITE=Color3.fromRGB(255,255,255)
local clip=button:FindFirstChild("BgClip")
local hasImg=clip~=nil and clip.Visible==true
button.BackgroundColor3=WHITE
local gradient=button:FindFirstChild("BtnGrad")
if gradient then
gradient.Enabled=true
gradient.Rotation=90
if active then
-- activo: rojo 3D (claro arriba, oscuro abajo)
gradient.Color=ColorSequence.new({
 ColorSequenceKeypoint.new(0,Color3.fromRGB(255,70,85)),
 ColorSequenceKeypoint.new(0.45,RED),
 ColorSequenceKeypoint.new(1,RED2)
})
else
-- idle: negro cartoon
gradient.Color=ColorSequence.new({
 ColorSequenceKeypoint.new(0,Color3.fromRGB(38,38,44)),
 ColorSequenceKeypoint.new(0.5,GRAY),
 ColorSequenceKeypoint.new(1,BLACK)
})
end
end
local stroke=button:FindFirstChildOfClass("UIStroke")
if stroke then
if active then
stroke.Color=Color3.fromRGB(255,180,190)
stroke.Thickness=2.2
stroke.Transparency=0.05
else
stroke.Color=Color3.fromRGB(70,70,78)
stroke.Thickness=1.6
stroke.Transparency=0.25
end
end
local label=button:FindFirstChild("TextLabel")
if label then
label.TextColor3=active and WHITE or Color3.fromRGB(210,210,218)
label.TextStrokeColor3=active and RED2 or BLACK
label.TextStrokeTransparency=active and 0.35 or 0.55
end
local ga=button:FindFirstChild("MVPGlowA")
if ga then
ga.Visible=true
ga.BackgroundColor3=active and RED or Color3.fromRGB(0,0,0)
ga.BackgroundTransparency=active and 0.7 or 0.55
end
local gb=button:FindFirstChild("MVPGlowB")
if gb then
gb.Visible=active==true
gb.BackgroundColor3=RED
gb.BackgroundTransparency=0.55
end
local bar=button:FindFirstChild("MVPAccent")
if bar then bar.Visible=active==true bar.BackgroundColor3=Color3.fromRGB(255,120,130) end
local depth=button:FindFirstChild("BtnDepth")
if depth then
depth.BackgroundColor3=active and RED2 or Color3.fromRGB(0,0,0)
depth.BackgroundTransparency=active and 0.15 or 0.4
end
local st=button:FindFirstChild("Status")
if st then st.Visible=false end
local dot=button:FindFirstChild("StatusDot")
if dot then dot.Visible=false end
local edge=button:FindFirstChild("AccentEdge")
if edge then edge.Visible=false end
end
function applyFloatingButtonScale()
local shapes=MVPUI.shapes
local sp=shapes[tonumber(mobileButtonStyle)or 1]or shapes[1]
local baseW,baseH=sp.w,sp.h
if sp.rot then baseW=baseW*1.2 baseH=baseH*1.2 end
for _,uiScale in ipairs(_floatingUIScales)do
if uiScale and uiScale.Parent then
uiScale.Scale=floatingButtonScale
local button=uiScale.Parent
if button:IsA("GuiObject")and Workspace.CurrentCamera then
local viewport=Workspace.CurrentCamera.ViewportSize
local w=baseW*floatingButtonScale
local h=baseH*floatingButtonScale
local mg=sp.rot and 14 or 6
button.Position=UDim2.fromOffset(_clamp(button.Position.X.Offset,mg,math.max(mg,viewport.X-w-mg)),_clamp(button.Position.Y.Offset,mg,math.max(mg,viewport.Y-h-mg)))
end
end
end
if buttonsBackgroundEnabled then applyButtonSlices()end
end
function applyMobileButtonStyle()
local shapes=MVPUI.shapes
if type(shapes)~="table" or #shapes<1 then return end
local style=math.floor(tonumber(mobileButtonStyle)or 1)
if style<1 or style>#shapes then style=1 end
mobileButtonStyle=style
local sp=shapes[style] or shapes[1]
if not sp then return end
local w,h,radius,rot=sp.w or 72,sp.h or 72,sp.r or 24,sp.rot or 0
local function styleBtn(btn)
if not btn or not btn:IsA("GuiObject")then return end
btn.Size=UDim2.fromOffset(w,h)
btn.Rotation=rot
local corner=btn:FindFirstChildOfClass("UICorner")
if not corner then corner=Instance.new("UICorner")corner.Parent=btn end
corner.CornerRadius=UDim.new(0,radius)
local depth=btn:FindFirstChild("BtnDepth")
if depth then
 depth.Size=UDim2.new(1,6,1,8)
 depth.Position=UDim2.new(0.5,0,0.5,5)
 local dc=depth:FindFirstChildOfClass("UICorner")
 if not dc then dc=Instance.new("UICorner")dc.Parent=depth end
 dc.CornerRadius=UDim.new(0,radius+2)
end
local _cl=btn:FindFirstChild("BgClip")
local _cc=_cl and _cl:FindFirstChild("ClipCorner")
if _cc then _cc.CornerRadius=corner.CornerRadius end
local _shine=btn:FindFirstChild("MVPShine")
local _sc=_shine and _shine:FindFirstChildOfClass("UICorner")
if _sc then _sc.CornerRadius=UDim.new(0,math.max(2,radius-2))end
local _ga=btn:FindFirstChild("MVPGlowA")
local _gac=_ga and _ga:FindFirstChildOfClass("UICorner")
if _gac then _gac.CornerRadius=UDim.new(0,radius+13)end
local _gb=btn:FindFirstChild("MVPGlowB")
local _gbc=_gb and _gb:FindFirstChildOfClass("UICorner")
if _gbc then _gbc.CornerRadius=UDim.new(0,radius+6)end
local lb=btn:FindFirstChild("TextLabel")
if lb then
lb.AnchorPoint=Vector2.new(0.5,0.5)
lb.Position=UDim2.fromScale(0.5,0.5)
lb.Rotation=-rot
if rot~=0 then lb.Size=UDim2.fromScale(0.72,0.72)else lb.Size=UDim2.new(1,-6,1,-12)end
end
-- animacion suave al cambiar forma
local sc=btn:FindFirstChildOfClass("UIScale")
if sc and MVPUI.effects then
 sc.Scale=floatingButtonScale*0.85
 TS:Create(sc,TweenInfo.new(0.22,Enum.EasingStyle.Quad),{Scale=floatingButtonScale}):Play()
end
local on=btn:GetAttribute("MobActive")==true
pcall(paintFloatingBtn,btn,on)
end
if MobilePanel then
for _,child in ipairs(MobilePanel:GetChildren())do
if child:IsA("TextButton")then styleBtn(child)end
end
end
applyFloatingButtonScale()
end
local function drag(f,dragZoneHeight)local dn,ds,sp,di=false,nil,nil,nil local endConn=nil local zone=dragZoneHeight or 99999 local function stopDrag()local wasDragging=dn dn=false di=nil if endConn then endConn:Disconnect()endConn=nil end if wasDragging then task.defer(function()pcall(saveAllSettings)end)end end f.InputBegan:Connect(function(i)if uiLocked then return end if _isDraggingButton then return end if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then local framePos=f.AbsolutePosition if i.Position.Y>framePos.Y+zone then return end dn=true;ds=i.Position;sp=f.Position if endConn then endConn:Disconnect()end endConn=i.Changed:Connect(function()if i.UserInputState==Enum.UserInputState.End then stopDrag()end end)end end)f.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then stopDrag()end end)UIS.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then stopDrag()end end)f.InputChanged:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then di=i end end)UIS.InputChanged:Connect(function(i)if i==di and dn then if uiLocked then stopDrag();return end if _isDraggingButton then return end if not ds or not sp then return end local nX=sp.X.Offset+(i.Position.X-ds.X)local nY=sp.Y.Offset+(i.Position.Y-ds.Y)f.Position=UDim2.new(sp.X.Scale,nX,sp.Y.Scale,nY)end end)end _G.__RivalHubSpeedEngine=_G.__RivalHubSpeedEngine or{}do local _aceMovementConn=nil local _aceVector6=_V3zero local _aceMovementKeyCodes={[Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true,[Enum.KeyCode.Up]=true,[Enum.KeyCode.Left]=true,[Enum.KeyCode.Down]=true,[Enum.KeyCode.Right]=true,}local function _aceGetActiveMovementSpeed()if laggerCarryToggled then return LAGGER_CARRY_SPEED elseif laggerToggled then return LAGGER_SPEED elseif speedMode then return CS else return NS end end local function _aceGetNormalModeMovementSpeed()if laggerToggled then return LAGGER_SPEED else return NS end end local function _aceIsAutomaticMovementAllowed(Humanoid)if not Humanoid then return true end local state=Humanoid:GetState()return Humanoid.PlatformStand or state==Enum.HumanoidStateType.Physics or state==Enum.HumanoidStateType.Ragdoll or state==Enum.HumanoidStateType.FallingDown end local function stop()if _G.__RivalHubSpeedEngine.conn then _G.__RivalHubSpeedEngine.conn:Disconnect();_G.__RivalHubSpeedEngine.conn=nil end MVPVenixCarry:stop()lastMoveDir=_V3zero _aceVector6=_V3zero end local function start()stop()if useVenixCarryEngine then MVPVenixCarry:start()end _G.__RivalHubSpeedEngine.conn=RunService.RenderStepped:Connect(function()if _mySession~=_G.MVPHubSession then stop();return end local Character=LP.Character if not Character then return end local Humanoid=Character:FindFirstChildOfClass("Humanoid")local HumanoidRootPart=Character:FindFirstChild("HumanoidRootPart")if not Humanoid or not HumanoidRootPart then return end if _aceIsAutomaticMovementAllowed(Humanoid)then _aceVector6=_V3zero return end if not autoBatEnabled and not autoLeftEnabled and not autoRightEnabled then local MoveDirection=Humanoid.MoveDirection local activeMovementSpeed=_aceGetActiveMovementSpeed()if MoveDirection.Magnitude>0 then _aceVector6=MoveDirection lastMoveDir=MoveDirection HumanoidRootPart.Velocity=_V3new(MoveDirection.X*activeMovementSpeed,HumanoidRootPart.Velocity.Y,MoveDirection.Z*activeMovementSpeed)else local isMoving=false if _aceVector6.Magnitude>0 then for key in pairs(_aceMovementKeyCodes)do if UIS:IsKeyDown(key)then isMoving=true break end end end if isMoving then HumanoidRootPart.Velocity=_V3new(_aceVector6.X*activeMovementSpeed,HumanoidRootPart.Velocity.Y,_aceVector6.Z*activeMovementSpeed)else _aceVector6=_V3zero HumanoidRootPart.Velocity=_V3new(0,HumanoidRootPart.Velocity.Y,0)end end end if textLabel2 and textLabel2.Parent then textLabel2.Text=string.format("Speed: %.1f",_V3new(HumanoidRootPart.Velocity.X,0,HumanoidRootPart.Velocity.Z).Magnitude)end end)end local function applyNow()local char=LP.Character local hum=char and char:FindFirstChildOfClass("Humanoid")local root=char and char:FindFirstChild("HumanoidRootPart")if not root or not hum then return end if _aceIsAutomaticMovementAllowed(hum)or autoBatEnabled or autoLeftEnabled or autoRightEnabled or dropActive or _G.IsDropping or TPBatState.enabled or((_G.__MVPHubIsBatBypass and _G.__MVPHubIsBatBypass())or(_G.__MVPHubIsBatV3 and _G.__MVPHubIsBatV3()))then return end if useVenixCarryEngine then return end local direction=hum.MoveDirection local activeMovementSpeed=_aceGetActiveMovementSpeed()if direction.Magnitude>0 then lastMoveDir=direction root.Velocity=_V3new(direction.X*activeMovementSpeed,root.Velocity.Y,direction.Z*activeMovementSpeed)else root.Velocity=_V3new(0,root.Velocity.Y,0)end end _G.__RivalHubRefreshSpeedEngine=start _G.__RivalHubStopSpeedEngine=stop _G.__MVPHubApplySpeedNow=applyNow pcall(start)LP.CharacterRemoving:Connect(function()stop()_aceVector6=_V3zero end)LP.CharacterAdded:Connect(function(char)task.wait(0.5)if _mySession~=_G.MVPHubSession then return end _aceVector6=_V3zero start()end)end function setupMovementAndIndicators(char)if steppedConn then steppedConn:Disconnect();steppedConn=nil end if movementLoop then movementLoop:Disconnect();movementLoop=nil end local ccAcc=0 steppedConn=RunService.Heartbeat:Connect(function(dt)ccAcc=ccAcc+dt if ccAcc<0.05 then return end ccAcc=0 local plist=_GetPlayersCached()for i=1,#plist do local p=plist[i]if p~=LP then local ch=p.Character if ch then local parts=ch:GetChildren()for j=1,#parts do local part=parts[j]if part:IsA("BasePart")and part.CanCollide then part.CanCollide=false end end end end end end)local frameCount,lastStats,statAccumulator=0,_tick(),0 movementLoop=RunService.RenderStepped:Connect(function(dt)frameCount=frameCount+1 statAccumulator=statAccumulator+dt if statAccumulator>=0.5 then local now=_tick()local fps=_floor(frameCount/math.max(now-lastStats,0.01)+0.5)frameCount,statAccumulator,lastStats=0,0,now local ping pcall(function()ping=LP:GetNetworkPing()*1000 end)if type(ping)~="number"or ping~=ping or ping<0 or ping==math.huge then ping=nil end local pingText=type(ping)=="number"and tostring(_floor(ping+0.5))or"--"stealHud.statsText=tostring(fps).."FPS · "..pingText.."ms"if stealHud.stats and stealHud.stats.Parent then stealHud.stats.Text="FPS "..tostring(fps)stealHud.stats.TextColor3=Color3.fromRGB(230,230,232)end if stealHud.ping and stealHud.ping.Parent then stealHud.ping.Text="PING "..pingText.."ms"stealHud.ping.TextColor3=Color3.fromRGB(230,230,232)end if stealHud.performance and stealHud.performance.Parent then stealHud.performance.Text=string.format("%d FPS | %dms",fps,_floor((tonumber(ping)or 0)+0.5))stealHud.performance.TextColor3=Color3.fromRGB(190,190,190)end if MVPUI.footerStats and MVPUI.footerStats.Parent then MVPUI.footerStats.Text=stealHud.statsText end if updateSpeedIndicatorText then pcall(updateSpeedIndicatorText)end end local char2=LP.Character if not char2 then return end local hum=char2:FindFirstChildOfClass("Humanoid")local hrp=char2:FindFirstChild("HumanoidRootPart")if not hum or not hrp then return end if not autoBatEnabled and not autoLeftEnabled and not autoRightEnabled then if _isRagdollState(hum)then lastMoveDir=_V3zero else local md=hum.MoveDirection if md.Magnitude>0 then lastMoveDir=md end end end end)setupSpeedIndicator(char)startEnemySpeed()end function toggleLockUI(state)if state==nil then uiLocked=not uiLocked else uiLocked=state end if setLockUIVisual then setLockUIVisual(uiLocked)end if MVPUI.refreshLockButton then MVPUI.refreshLockButton()end end function disableAllAimbots()if autoBatEnabled then disableAutoBat()if autoBatSetVisual then autoBatSetVisual(false)end if mobSetAutoBat then mobSetAutoBat(false)end end end   local _rivalHubSaveState={lastAt=0,queued=false,writing=false,dirty=false,revision=0,retryCount=0,}local function resolveRivalHubFileApi()local env=(type(getgenv)=="function"and getgenv())or _G local synApi=rawget(env,"syn")or rawget(_G,"syn")local readCandidates={rawget(env,"readfile"),synApi and synApi.readfile,rawget(_G,"readfile")}local writeCandidates={rawget(env,"writefile"),synApi and synApi.writefile,rawget(_G,"writefile")}local readFn,writeFn for _,fn in ipairs(readCandidates)do if type(fn)=="function"then readFn=fn;break end end for _,fn in ipairs(writeCandidates)do if type(fn)=="function"then writeFn=fn;break end end return readFn,writeFn end local function rivalHubFileExists(path)local readFn=resolveRivalHubFileApi()if not readFn then return false end local ok,data=pcall(readFn,path)return ok and type(data)=="string"end function buildConfigTable()local config={normalSpeed=NS,carrySpeed=CS,laggerSpeed1=LAGGER_SPEED,laggerSpeed2=LAGGER_CARRY_SPEED,speedModeActive=MVPUI.speedModes.active,speedV1=MVPUI.speedModes.get(1),speedV2=MVPUI.speedModes.get(2),stealRadius=CONFIG.STEAL_RANGE,antiRagdollMode=antiRagdollMode,antiDieEnabled=antiDieEnabled,antiBat=antiBatEnabled,antiFling=antiFlingEnabled,autoSteal=CONFIG.AUTO_STEAL_ENABLED,autoBat=autoBatEnabled,autoLeft=autoLeftEnabled,autoRight=autoRightEnabled,medusaCounter=medusaCounterEnabled,batCounter=batCounterEnabled,unwalkEnabled=unwalkEnabled,laggerToggled=laggerToggled,laggerCarryToggled=laggerCarryToggled,carryMode=speedMode,batAimbotSpeed=BAT_AIMBOT_SPEED,autoBatSpeed=AUTO_BAT_SPEED,laggerAutoBatSpeed=LAGGER_AUTO_BAT_SPEED,autoSwing=autoSwingEnabled,mirrorTP=mirrorTPEnabled,dropMode=dropMode,stretchEnabled=stretchEnabled,stretchFOV=stretchFOV,uiScale=uiScaleValue,animPack=currentAnimPack,espEnabled=espEnabled,espLineEnabled=espLineEnabled,vividGraphics=vividGraphicsEnabled,hideButtons=hideButtonsEnabled,buttonsBackground=buttonsBackgroundEnabled,antiLag=antiLagEnabled,skyTheme=skyTheme,mobileButtonPositions=savedButtonPositions,dropBrainrotKey={kb=KB.DropBrainrot.kb and KB.DropBrainrot.kb.Name,gp=KB.DropBrainrot.gp and KB.DropBrainrot.gp.Name},autoLeftKey={kb=KB.AutoLeft.kb and KB.AutoLeft.kb.Name,gp=KB.AutoLeft.gp and KB.AutoLeft.gp.Name},autoRightKey={kb=KB.AutoRight.kb and KB.AutoRight.kb.Name,gp=KB.AutoRight.gp and KB.AutoRight.gp.Name},tpFloorKey={kb=KB.TPFloor.kb and KB.TPFloor.kb.Name,gp=KB.TPFloor.gp and KB.TPFloor.gp.Name},guiHideKey={kb=KB.GuiHide.kb and KB.GuiHide.kb.Name,gp=KB.GuiHide.gp and KB.GuiHide.gp.Name},carryToggleKey={kb=KB.CarryToggle.kb and KB.CarryToggle.kb.Name,gp=KB.CarryToggle.gp and KB.CarryToggle.gp.Name},laggerModeKey={kb=KB.LaggerMode.kb and KB.LaggerMode.kb.Name,gp=KB.LaggerMode.gp and KB.LaggerMode.gp.Name},batBypassKey={kb=KB.BatBypass.kb and KB.BatBypass.kb.Name,gp=KB.BatBypass.gp and KB.BatBypass.gp.Name},batV3Key={kb=KB.BatV3.kb and KB.BatV3.kb.Name,gp=KB.BatV3.gp and KB.BatV3.gp.Name},speedModeKey={kb=KB.SpeedMode.kb and KB.SpeedMode.kb.Name,gp=KB.SpeedMode.gp and KB.SpeedMode.gp.Name},instaResetKey={kb=KB.InstaReset.kb and KB.InstaReset.kb.Name,gp=KB.InstaReset.gp and KB.InstaReset.gp.Name},bodyLockEnabled=bodyLockEnabled,bodyLockRange=bodyLockRange,progressBarPos=savedProgressBarPos,lockUI=uiLocked,backgroundIndex=backgroundIndex,backgroundImageTransparency=backgroundImageTransparency,backgroundMode=backgroundMode,bgPackV2=true,floatingButtonScale=floatingButtonScale,mobileButtonStyle=mobileButtonStyle,outfitIndex=currentOutfitIndex,vx7AvatarIndex=VX7A.index,themeColor=currentColorTheme,infiniteJumpEnabled=InfiniteJump.enabled==true,infiniteJumpMode=InfiniteJump.mode=="manual"and"manual"or"hold",useVenixCarryEngine=useVenixCarryEngine,softCarry=MVPVenixCarry.softStealEnabled,softCarrySpeed=MVPVenixCarry.softStealSpeed,softCarryRadius=MVPVenixCarry.softStealRadius,christmasMode=MVPUI.christmasEnabled,interfaceMode=MVPUI.christmasEnabled and"Navidad"or"Normal",uiEffects=MVPUI.effects,mobileButtonsLocked=mobileButtonsLocked,batBypass=_G.__MVPHubIsBatBypass and _G.__MVPHubIsBatBypass()or false,batBypassSpeed=BAT_BYPASS_SPEED,batBypassLaggerSpeed=BAT_BYPASS_LAGGER_SPEED,batSkinMode=batSkinMode or"None",}if main then local basePos=_G.__MVPHubMainOriginalPos or main.Position config.mainPosition={XScale=basePos.X.Scale,XOffset=basePos.X.Offset,YScale=basePos.Y.Scale,YOffset=basePos.Y.Offset,}end if pbFrame then config.progressBarPos={XScale=pbFrame.Position.X.Scale,XOffset=pbFrame.Position.X.Offset,YScale=pbFrame.Position.Y.Scale,YOffset=pbFrame.Position.Y.Offset}end if MobilePanel then config.mobilePanelPos={XScale=0,XOffset=10,YScale=0,YOffset=0}for _,btn in ipairs(MobilePanel:GetChildren())do if btn:IsA("TextButton")then savedButtonPositions[btn.Name]={X=btn.Position.X.Offset,Y=btn.Position.Y.Offset}end end config.mobileButtonPositions=savedButtonPositions end return config end local function scheduleRivalHubSave(delaySeconds)if _rivalHubSaveState.queued then return end _rivalHubSaveState.queued=true task.delay(delaySeconds or 0.25,function()_rivalHubSaveState.queued=false if _G.MVPHubRunning and not _isResetting and not _isLoading then pcall(saveAllSettings,true)end end)end function saveAllSettings(force)if _isResetting or _isLoading then return true end local config=buildConfigTable()config.userId=LP.UserId local encodedOk,canonicalJSON=pcall(function()return HS:JSONEncode(config)end)if not encodedOk then warn("[GARAMA Save] Could not encode settings.")return false end if not force and canonicalJSON==_lastSavedJSON and not _rivalHubSaveState.dirty then return true end _rivalHubSaveState.dirty=true if _rivalHubSaveState.writing then scheduleRivalHubSave(0.25)return true end if not force and _tick()-_rivalHubSaveState.lastAt<0.25 then scheduleRivalHubSave(0.25)return true end local readFn,writeFn=resolveRivalHubFileApi()if not readFn or not writeFn then warn("[GARAMA Save] Executor file API is unavailable.")scheduleRivalHubSave(1)return false end _rivalHubSaveState.writing=true _rivalHubSaveState.revision=_rivalHubSaveState.revision+1 local writeConfig=config writeConfig.revision=_rivalHubSaveState.revision writeConfig.savedAt=os.time()local json=HS:JSONEncode(writeConfig)local ok=false for attempt=1,3 do local attemptOk=pcall(function()if rivalHubFileExists(CONFIG_FILE)then local previous=readFn(CONFIG_FILE)if type(previous)=="string"then writeFn(CONFIG_FILE..".backup",previous)end end writeFn(CONFIG_FILE,json)local readBack=readFn(CONFIG_FILE)if readBack~=json then error("save verification failed")end HS:JSONDecode(readBack)end)if attemptOk then ok=true break end if attempt<3 then task.wait(0.1*attempt)end end _rivalHubSaveState.writing=false if ok then _rivalHubSaveState.lastAt=_tick()_rivalHubSaveState.retryCount=0 _lastSavedJSON=canonicalJSON _rivalHubSaveState.dirty=false local latestOk,latest=pcall(function()local latestConfig=buildConfigTable()latestConfig.userId=LP.UserId return HS:JSONEncode(latestConfig)end)if not latestOk or latest~=_lastSavedJSON then _rivalHubSaveState.dirty=true scheduleRivalHubSave(0.25)end else _rivalHubSaveState.retryCount=_rivalHubSaveState.retryCount+1 warn("[GARAMA Save] Write or verification failed; will retry.")scheduleRivalHubSave(math.min(2,0.5*_rivalHubSaveState.retryCount))end return ok end task.spawn(function()task.wait(5)while _G.MVPHubRunning do task.wait(2)if gui and main and not _isLoading then pcall(saveAllSettings)end end end)pcall(function()game:BindToClose(function()pcall(saveAllSettings,true)end)end)function loadAllSettings()local readFn=resolveRivalHubFileApi()if not readFn or not rivalHubFileExists(CONFIG_FILE)then return false end local success,data=pcall(function()return HS:JSONDecode(readFn(CONFIG_FILE))end)if not success or type(data)~="table"then return false end _isLoading=true local function num(v,fallback)local n=tonumber(v)if n==nil or n~=n or n==math.huge or n==-math.huge then return fallback end return n end local function boolOr(v,fallback)if v==nil then return fallback end return v==true end NS=num(data.normalSpeed,NS)CS=num(data.carrySpeed,CS)LAGGER_SPEED=num(data.laggerSpeed1,LAGGER_SPEED)LAGGER_CARRY_SPEED=num(data.laggerSpeed2,LAGGER_CARRY_SPEED)if MVPUI.speedModes then MVPUI.speedModes.import(data)end CONFIG.STEAL_RANGE=_clamp(num(data.stealRadius,CONFIG.STEAL_RANGE),5,300)if radInput then radInput.Text=tostring(CONFIG.STEAL_RANGE)end Steal.StealRadius=CONFIG.STEAL_RANGE uiLocked=boolOr(data.lockUI,false) mobileButtonsLocked=false antiRagdollMode=tostring(data.antiRagdollMode or"off") antiDieEnabled=boolOr(data.antiDieEnabled,false)antiBatEnabled=boolOr(data.antiBat,false)antiFlingEnabled=boolOr(data.antiFling,false)CONFIG.AUTO_STEAL_ENABLED=boolOr(data.autoSteal,false)autoBatEnabled=boolOr(data.autoBat,false)autoLeftEnabled=boolOr(data.autoLeft,false)autoRightEnabled=boolOr(data.autoRight,false)useVenixCarryEngine=boolOr(data.useVenixCarryEngine,false)MVPVenixCarry.softStealSpeed=_clamp(num(data.softCarrySpeed,30),1,500)MVPVenixCarry.softStealRadius=_clamp(num(data.softCarryRadius,10),1,200)MVPVenixCarry:setSoftStealEnabled(boolOr(data.softCarry,false))MVPUI.effects=boolOr(data.uiEffects,true)MVPUI.holiday.setEnabled(data.interfaceMode=="Navidad",false)mobileButtonsLocked=falseif _G.__RivalHubRefreshSpeedEngine then pcall(_G.__RivalHubRefreshSpeedEngine)end InfiniteJump.mode=data.infiniteJumpMode=="manual"and"manual"or"hold"InfiniteJump.enabled=boolOr(data.infiniteJumpEnabled,false)medusaCounterEnabled=boolOr(data.medusaCounter,false)batCounterEnabled=boolOr(data.batCounter,false)unwalkEnabled=boolOr(data.unwalkEnabled,boolOr(data.unwalk,false))antiLagEnabled=boolOr(data.antiLag,false)laggerToggled=boolOr(data.laggerToggled,false)speedMode=boolOr(data.carryMode,false)laggerCarryToggled=boolOr(data.laggerCarryToggled,false)uiScaleValue=_clamp(num(data.uiScale,90),50,150)if mainUIScale then mainUIScale.Scale=uiScaleValue/100 end if pbScale then pbScale.Scale=uiScaleValue/100 end espEnabled=boolOr(data.espEnabled,false)espLineEnabled=boolOr(data.espLineEnabled,false)if espEnabled then pcall(toggleESP,true)else pcall(toggleESP,false)end vividGraphicsEnabled=boolOr(data.vividGraphics,false)hideButtonsEnabled=boolOr(data.hideButtons,false)buttonsBackgroundEnabled=boolOr(data.buttonsBackground,false)TPBatState.enabled=false currentColorTheme=COLOR_THEMES[data.themeColor]and data.themeColor or"Orange"selectedColor=COLOR_THEMES[currentColorTheme]task.defer(function()updateAllUIThemeColors(selectedColor)end)skyTheme=data.skyTheme or"Off"if skyTheme~="Off"then pcall(applyCustomSky,skyTheme)end if skySelectorLabel then skySelectorLabel.Text=skyTheme end if data.animPack and ANIM_PACKS[data.animPack]then pcall(startAnimPack,data.animPack)else currentAnimPack="Off"stopAnimPack()end local function lk(e,d)if not d then return end e.kb=d.kb and Enum.KeyCode[d.kb]or nil e.gp=d.gp and Enum.KeyCode[d.gp]or nil end lk(KB.DropBrainrot,data.dropBrainrotKey)lk(KB.AutoLeft,data.autoLeftKey)lk(KB.AutoRight,data.autoRightKey)lk(KB.TPFloor,data.tpFloorKey)lk(KB.GuiHide,data.guiHideKey)lk(KB.CarryToggle,data.carryToggleKey)lk(KB.LaggerMode,data.laggerModeKey)lk(KB.BatBypass,data.batBypassKey)lk(KB.InstaReset,data.instaResetKey)lk(KB.BatV3,data.batV3Key)lk(KB.SpeedMode,data.speedModeKey)if type(data.batSkinMode)=="string"then batSkinMode=(data.batSkinMode=="Minecraft")and"None"or data.batSkinMode if applyBatSkinMode then pcall(applyBatSkinMode,batSkinMode)end end if type(data.batBypassSpeed)=="number"then BAT_BYPASS_SPEED=_clamp(data.batBypassSpeed,1,200)end if type(data.batBypassLaggerSpeed)=="number"then BAT_BYPASS_LAGGER_SPEED=_clamp(data.batBypassLaggerSpeed,1,200)end if data.mobileButtonPositions then savedButtonPositions=data.mobileButtonPositions end if data.mobilePanelPos then savedMobilePanelPos=data.mobilePanelPos end if data.mainPosition and main and type(data.mainPosition)=="table"then main.Position=UDim2.new(num(data.mainPosition.XScale,0),num(data.mainPosition.XOffset,20),num(data.mainPosition.YScale,0),num(data.mainPosition.YOffset,2))end if data.progressBarPos and type(data.progressBarPos)=="table"then savedProgressBarPos=data.progressBarPos end if data.bodyLockEnabled~=nil then bodyLockEnabled=boolOr(data.bodyLockEnabled,false)if bodyLockEnabled then task.defer(function()if bodyLockSetVisual then bodyLockSetVisual(true)end startBodyLock()end)end end if data.bodyLockRange~=nil then bodyLockRange=_clamp(num(data.bodyLockRange,20),5,200)if bodyLockRangeBox then bodyLockRangeBox.Text=tostring(bodyLockRange)end end dropMode=num(data.dropMode,1)stretchEnabled=boolOr(data.stretchEnabled,false)stretchFOV=num(data.stretchFOV,120)BAT_AIMBOT_SPEED=num(data.batAimbotSpeed,BAT_AIMBOT_SPEED)AUTO_BAT_SPEED=_clamp(num(data.autoBatSpeed,AUTO_BAT_SPEED),1,250)LAGGER_AUTO_BAT_SPEED=_clamp(num(data.laggerAutoBatSpeed,LAGGER_AUTO_BAT_SPEED),1,250)autoSwingEnabled=data.autoSwing~=false mirrorTPEnabled=data.mirrorTP~=false BYPASS_AIMBOT_SPEED=AUTO_BAT_SPEED if State then State.bypassBatSpeed=BYPASS_AIMBOT_SPEED;State.autoBatSpeed=AUTO_BAT_SPEED;State.laggerAutoBatSpeed=LAGGER_AUTO_BAT_SPEED;State.autoSwing=autoSwingEnabled;State.mirrorTP=mirrorTPEnabled end do local _bgRemap=function(n)n=tonumber(n)or 1 if data.bgPackV2==true or data.interfaceMode=="Navidad"then return n end if n<=2 then return 1 end return n-1 end
local _bgMax=math.max(1,#backgroundImages)
backgroundIndex=_clamp(_floor(_bgRemap(num(data.backgroundIndex,1))),1,_bgMax)
backgroundImageTransparency=_clamp(num(data.backgroundImageTransparency,0),0,1)
if #backgroundImages==0 or data.backgroundMode=="None" then
 backgroundMode="None"
 backgroundIndex=1
else
 local savedN=nil
 if type(data.backgroundMode)=="string" then savedN=tonumber(string.match(data.backgroundMode,"^Background%s+(%d+)$")) end
 if type(savedN)=="number" then savedN=_bgRemap(savedN) end
 if type(savedN)=="number" and savedN>=1 and savedN<=#backgroundImages then backgroundIndex=savedN end
 backgroundMode="Background "..backgroundIndex
end
end floatingButtonScale=_clamp(num(data.floatingButtonScale,1),0.5,2)do local s=tonumber(data.mobileButtonStyle)if not s and data.mobileButtonStyle=="square"then s=2 end if not s and data.mobileButtonStyle=="round"then s=1 end if s and s>=1 and s<=#MVPUI.shapes and s==math.floor(s)then mobileButtonStyle=s end end if type(data.outfitIndex)=="number"and type(OUTFITS)=="table"and#OUTFITS>0 and data.outfitIndex>=1 and data.outfitIndex<=#OUTFITS then currentOutfitIndex=data.outfitIndex task.defer(function()pcall(function()applyOutfitByIndex(currentOutfitIndex)end)if outfitSelectorLabel and OUTFITS[currentOutfitIndex]then outfitSelectorLabel.Text=OUTFITS[currentOutfitIndex].label end end)end if type(data.vx7AvatarIndex)=="number"and data.vx7AvatarIndex>=1 and data.vx7AvatarIndex<=#VX7A.labels-1 then local _vx7Saved=data.vx7AvatarIndex task.defer(function()task.wait(1.5)pcall(VX7A.apply,_vx7Saved)end)end if vividGraphicsEnabled then task.defer(function()pcall(enableVividGraphics)end)else task.defer(function()pcall(disableVividGraphics)end)end if dropModeBtnRef then dropModeBtnRef.Text=dropMode==1 and"Fling"or"Jump Drop"end refreshSpeedModeLabel()_lastSavedJSON=HS:JSONEncode(buildConfigTable())_isLoading=false task.defer(function()if not MVPCombat.alive or _mySession~=_G.MVPHubSession then return end if data.batBypass==true then MVPCombat.startBypass()else MVPCombat.refresh()end end)return true end function forceResetUI()if MVPUI.speedModes and MVPUI.speedModes.refreshUI then pcall(MVPUI.speedModes.refreshUI)end if normalBox then normalBox.Text=tostring(NS)end if carryBox then carryBox.Text=tostring(CS)end if radInput then radInput.Text=tostring(CONFIG.STEAL_RANGE)end if laggerBox then laggerBox.Text=tostring(LAGGER_SPEED)end if lagger2Box then lagger2Box.Text=tostring(LAGGER_CARRY_SPEED)end if batSpeedBox then batSpeedBox.Text=tostring(AUTO_BAT_SPEED)end if batBypassSpeedBox then batBypassSpeedBox.Text=tostring(BAT_BYPASS_SPEED)end if batBypassLaggerBox then batBypassLaggerBox.Text=tostring(BAT_BYPASS_LAGGER_SPEED)end if autoBatSpeedBox then autoBatSpeedBox.Text=tostring(AUTO_BAT_SPEED)end if laggerAutoBatSpeedBox then laggerAutoBatSpeedBox.Text=tostring(LAGGER_AUTO_BAT_SPEED)end if autoSwingSetVisual then autoSwingSetVisual(autoSwingEnabled)end if mirrorTPSetVisual then mirrorTPSetVisual(mirrorTPEnabled)end if uiScaleBox then uiScaleBox.Text=tostring(uiScaleValue)end if dropModeBtnRef then dropModeBtnRef.Text=dropMode==1 and"Fling"or"Jump Drop"end if bodyLockRangeBox then bodyLockRangeBox.Text=tostring(bodyLockRange)end local function safeSet(fn,val)if fn then fn(val)end end safeSet(autoBatSetVisual,false)safeSet(autoSwingSetVisual,false)safeSet(mirrorTPSetVisual,false)safeSet(autoLeftSetVisual,false)safeSet(autoRightSetVisual,false)safeSet(setBatCounterVisual,false)safeSet(setMedusaVisual,false)safeSet(setUnwalkVisual,false)safeSet(setAntiLagVisual,false)safeSet(setLockUIVisual,false)safeSet(setInstaGrab,false)safeSet(setESPVIsual,false)safeSet(setESPLineVisual,false)safeSet(setVividVisual,false)safeSet(setHideButtonsVisual,false)safeSet(bodyLockSetVisual,false)safeSet(setAntiDieVisual,false)safeSet(setAntiBatVisual,false)safeSet(setAntiFlingVisual,false)safeSet(setAntiRagVisual,false)safeSet(infJumpSetVisual,false)if MVPUI.motorLabel then MVPUI.motorLabel.Text="Direct"end if MVPUI.carrySetter then MVPUI.carrySetter(false)end if MVPUI.effectsSetter then MVPUI.effectsSetter(MVPUI.effects)end if MVPUI.lockButtonsSetter then MVPUI.lockButtonsSetter(false)end applyBackgroundMode(backgroundMode)if _G.__RivalHubRefreshSpeedEngine then pcall(_G.__RivalHubRefreshSpeedEngine)end safeSet(mobSetBatBypass,false)if _G.__MVPHubStopBatBypass then pcall(_G.__MVPHubStopBatBypass)end disableVividGraphics()applyHideButtons(false)if _G.stretchToggleSetter then _G.stretchToggleSetter(false)end safeSet(mobSetAutoBat,false)safeSet(mobSetAutoLeft,false)safeSet(mobSetAutoRight,false)safeSet(mobSetDropBR,false)safeSet(mobSetTpDown,false)safeSet(mobSetCarry,false)safeSet(mobSetLagger1,false)safeSet(mobSetLagger2,false)refreshSpeedModeLabel()updateProgressBarVisibility()disableAntiLag()if stopAntiBat then stopAntiBat()end if stopAntiFling then stopAntiFling()end if stopESPLine then stopESPLine()end skyTheme="Off"pcall(applyCustomSky,"Off")if skySelectorLabel then skySelectorLabel.Text="Off"end if antiDieEnabled then AntiDieModule.stop()antiDieEnabled=false end for _,ref in ipairs(keyButtonRefs)do local entry=ref.entry local label=(entry.gp and entry.gp.Name)or(entry.kb and entry.kb.Name)or"None"ref.btn.Text=label end currentColorTheme="Orange"selectedColor=COLOR_THEMES["Orange"]updateAllUIThemeColors(selectedColor)if miniBtn then local stroke=miniBtn:FindFirstChildOfClass("UIStroke")if stroke then stroke.Color=Color3.fromRGB(42,43,47)end end if MobilePanel then for _,btn in ipairs(MobilePanel:GetChildren())do if btn:IsA("TextButton")then local label=btn:FindFirstChildOfClass("TextLabel")if label then local isActive=btn.BackgroundColor3==selectedColor if not isActive then label.TextColor3=selectedColor end end end end end saveAllSettings()end function resetFloatingPositions()if MobilePanel then savedButtonPositions={}for _,btn in ipairs(MobilePanel:GetChildren())do if btn:IsA("TextButton")and btn.Name then local defX,defY=getDefaultButtonPosition(btn.Name)btn.Position=UDim2.new(0,defX,0,defY)end end end if buttonsBackgroundEnabled and MobilePanel then applyButtonSlices(MobilePanel)end if pbFrame then pbFrame.Position=UDim2.new(1,-282,0,18)savedProgressBarPos=nil end savedMobilePanelPos=nil if MVPUI.fit then MVPUI.fit()end end function resetToFactoryDefaults()_isResetting=true local ok,err=pcall(function()stopAutoSteal()stopBatCounter()stopMedusaCounter()if AntiRagdollV2.Enabled then stopAntiRagdollV2()end if antiDieEnabled then AntiDieModule.stop()end if antiBatEnabled and stopAntiBat then stopAntiBat()end if antiFlingEnabled and stopAntiFling then stopAntiFling()end if _G.__MVPHubStopBatBypass then pcall(_G.__MVPHubStopBatBypass)end stopUnwalk()InfiniteJump.stop()InfiniteJump.setMode("hold")disableAutoBat()stopBodyLock()if espEnabled then toggleESP(false)end if espLineEnabled and stopESPLine then stopESPLine()end if stretchEnabled then disableStretch()end if antiLagEnabled then disableAntiLag()end if vividGraphicsEnabled then disableVividGraphics()end if hideButtonsEnabled then applyHideButtons(false)end if dropActive then stopDropBrainrot()end skyTheme="Off"pcall(applyCustomSky,"Off")if skySelectorLabel then skySelectorLabel.Text="Off"end if antiDieEnabled then AntiDieModule.stop();antiDieEnabled=false end NS=60;CS=29;LAGGER_SPEED=15;LAGGER_CARRY_SPEED=24.5 if MVPUI.speedModes then MVPUI.speedModes.reset()end CONFIG.STEAL_RANGE=61 Steal.StealRadius=CONFIG.STEAL_RANGE speedMode=false;laggerToggled=false;laggerCarryToggled=false antiRagdollMode="off";antiDieEnabled=false antiBatEnabled=false antiFlingEnabled=false medusaCounterEnabled=false;batCounterEnabled=false;autoBatEnabled=false;autoLeftEnabled=false;autoRightEnabled=false unwalkEnabled=false;antiLagEnabled=false uiLocked=false;mobileButtonsLocked=false CONFIG.AUTO_STEAL_ENABLED=false useVenixCarryEngine=false MVPVenixCarry:stop()MVPVenixCarry.softStealEnabled=false MVPVenixCarry.softStealSpeed=30 MVPVenixCarry.softStealRadius=10 MVPUI.effects=true MVPUI.holiday.setEnabled(true,false)MVPCombat.stopBypass()BAT_AIMBOT_SPEED=55 AUTO_BAT_SPEED=60 LAGGER_AUTO_BAT_SPEED=40 autoSwingEnabled=true mirrorTPEnabled=true BYPASS_AIMBOT_SPEED=AUTO_BAT_SPEED if State then State.bypassBatSpeed=BYPASS_AIMBOT_SPEED;State.autoBatSpeed=AUTO_BAT_SPEED;State.laggerAutoBatSpeed=LAGGER_AUTO_BAT_SPEED;State.autoSwing=true;State.mirrorTP=true end dropMode=1;stretchEnabled=false;stretchFOV=120 uiScaleValue=90 if MVPUI.fit then MVPUI.fit()end if pbScale then pbScale.Scale=1 end espEnabled=false;espLineEnabled=false;vividGraphicsEnabled=false;hideButtonsEnabled=false buttonsBackgroundEnabled=false;if MVPUI.buttonsBgSetter then MVPUI.buttonsBgSetter(false)end if MobilePanel then pcall(applyButtonsBackground,MobilePanel)end bodyLockEnabled=false;bodyLockRange=20 setBackgroundPack();backgroundIndex=1;backgroundImageTransparency=0;backgroundMode="None"floatingButtonScale=1 currentAnimPack="Off";stopAnimPack()currentOutfitIndex=1 pcall(VX7A.stop)currentColorTheme="Orange";selectedColor=COLOR_THEMES["Orange"]if main then main.Position=UDim2.new(0,20,0,2);_G.__MVPHubMainOriginalPos=main.Position end for key,val in pairs(DEFAULT_KB)do if KB[key]then KB[key].kb=val.kb;KB[key].gp=val.gp end end resetFloatingPositions()forceResetUI()updateProgressBarVisibility()refreshSpeedModeLabel()_lastSavedJSON=nil end)_isResetting=false if not ok then warn("[resetToFactoryDefaults]",err)end if ok then saveAllSettings(true)end return ok end function updateProgressBarVisibility()if pbFrame then pbFrame.Visible=CONFIG.AUTO_STEAL_ENABLED==true end end   BUTTON_BG_NAMES={"AutoLeft","AutoRight","Lagger2","Lagger1","Carry","TpDown","DropBR","Float","InstaReset","BatBypass","BatV3"}
buttonsBackgroundEnabled=false
_btnBgRetries=0
function applyButtonSlices(panel)
panel=panel or MobilePanel
if not panel then return end
local cols,rows=6,2
for i,name in ipairs(BUTTON_BG_NAMES)do
local b=panel:FindFirstChild(name)
local slice=b and b:FindFirstChild("BgSlice",true)
if slice then
local c=(i-1)%cols
local r=_floor((i-1)/cols)
slice.AnchorPoint=Vector2.new(0,0)
slice.Size=UDim2.fromScale(cols,rows)
slice.Position=UDim2.fromScale(-c,-r)
slice.ScaleType=Enum.ScaleType.Crop
end
end
end
function applyButtonsBackground(panel)
panel=panel or MobilePanel
if not panel then return end
local on=buttonsBackgroundEnabled==true
local showImage=on and backgroundMode~="None"
local asset=nil
if showImage then asset=resolveBackgroundAsset(backgroundImages[backgroundIndex]) end
for _,name in ipairs(BUTTON_BG_NAMES)do
local b=panel:FindFirstChild(name)
if b and b:IsA("GuiObject")then
local clip=b:FindFirstChild("BgClip")
local slice=clip and clip:FindFirstChild("BgSlice")
local shade=clip and clip:FindFirstChild("BgShade")
if on then
if not clip then
clip=Instance.new("CanvasGroup")
clip.Name="BgClip"
clip.BackgroundTransparency=1
clip.BorderSizePixel=0
clip.Size=UDim2.fromScale(1,1)
clip.ZIndex=1
clip.Active=false
clip.Parent=b
local cc=Instance.new("UICorner")
cc.Name="ClipCorner"
cc.Parent=clip
end
local bc=b:FindFirstChildOfClass("UICorner")
local cc2=clip:FindFirstChild("ClipCorner")
if bc and cc2 then cc2.CornerRadius=bc.CornerRadius end
if not slice then
slice=Instance.new("ImageLabel")
slice.Name="BgSlice"
slice.BackgroundTransparency=1
slice.BorderSizePixel=0
slice.ScaleType=Enum.ScaleType.Crop
slice.ZIndex=1
slice.Active=false
slice.Parent=clip
end
if not shade then
shade=Instance.new("Frame")
shade.Name="BgShade"
shade.BackgroundColor3=Color3.new(0,0,0)
shade.BorderSizePixel=0
shade.Size=UDim2.fromScale(1,1)
shade.ZIndex=2
shade.Active=false
shade.Parent=clip
local sg=Instance.new("UIGradient")
sg.Rotation=90
sg.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.88),NumberSequenceKeypoint.new(1,0.5)})
sg.Parent=shade
end
clip.Visible=showImage
slice.Visible=showImage
shade.Visible=showImage
if asset then slice.Image=asset end
b.BackgroundTransparency=showImage and 1 or 0
for _,t in ipairs(b:GetChildren())do
if t:IsA("TextLabel")then
t.TextStrokeColor3=Color3.new(0,0,0)
t.TextStrokeTransparency=showImage and 0.1 or 1
end
end
else
if clip then clip:Destroy() end
for _,t in ipairs(b:GetChildren())do
if t:IsA("TextLabel")then t.TextStrokeTransparency=1 end
end
b.ClipsDescendants=false
b.BackgroundTransparency=0
end
paintFloatingBtn(b,b:GetAttribute("MobActive")==true)
end
end
if showImage and asset=="rbxassetid://0" and _btnBgRetries<4 then
_btnBgRetries=_btnBgRetries+1
task.delay(1.5,function()if buttonsBackgroundEnabled and MobilePanel then applyButtonsBackground(MobilePanel) end end)
elseif asset~="rbxassetid://0" then
_btnBgRetries=0
end
if on then
applyButtonSlices(panel)
elseif applyMobileButtonStyle then
applyMobileButtonStyle()
end
end
function getDefaultButtonPosition(name)
local map={DropBR=0,AutoLeft=1,AutoBat=2,AutoRight=3,TpDown=4,Carry=5,Lagger1=6,Lagger2=7,BatBypass=8,Float=9,InstaReset=10}
local index=map[name]or 0
local cam=Workspace.CurrentCamera
local size=cam and cam.ViewportSize or Vector2.new(844,390)
local _sp=MVPUI.shapes[math.floor(tonumber(mobileButtonStyle)or 1)]or MVPUI.shapes[1]
local _k=_sp.rot and 1.2 or 1
local spacingX=math.max(92,_sp.w*_k)*floatingButtonScale+10
local spacingY=math.max(52,math.min(_sp.h*_k-8,64))*floatingButtonScale+10
local startY=math.max(110,size.Y-spacingY*3-96)
local cols=3
if startY+spacingY*3+_sp.h*_k*floatingButtonScale>size.Y-8 then cols=4 end
local startX=math.max(8,size.X-spacingX*cols-18)
if name=="BatV3"then return startX-spacingX,startY end
return startX+index%cols*spacingX,startY+_floor(index/cols)*spacingY
end     function buildGui()local ROW_BORDER=Color3.fromRGB(55,55,60)local WHITE=Color3.fromRGB(245,245,248)local INP=Color3.fromRGB(8,8,10)local GUI_W,GUI_H=350,570 for _,parent in ipairs({CoreGui,pgui})do for _,name in ipairs({"MVPHub","MVPHubMobilePanel","MVPHubSpeedIndicator","MVPHubBootErrors"})do pcall(function()local old=parent:FindFirstChild(name);if old then old:Destroy()end end)end end gui=MVPUI.new("ScreenGui",nil,{Name="MVPHub",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=30,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})pcall(function()if syn and syn.protect_gui then syn.protect_gui(gui)end end)local ok=pcall(function()gui.Parent=CoreGui end)if not ok then gui.Parent=pgui end local T=MVPUI.theme
T.clear()
pcall(T.onBackground,true)
local mainShadow=nil
pcall(function()
 mainShadow=MVPUI.new("Frame",gui,{Name="MainShadow",Size=UDim2.fromOffset(GUI_W+18,GUI_H+22),Position=UDim2.fromOffset(12,22),BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=0.55,BorderSizePixel=0,ZIndex=0})
 MVPUI.round(mainShadow,32)
end)
main=MVPUI.new("Frame",gui,{Name="Main",Size=UDim2.fromOffset(GUI_W,GUI_H),Position=UDim2.fromOffset(18,16),BackgroundColor3=Color3.fromRGB(10,8,12),BorderSizePixel=0,ClipsDescendants=true,Active=true,ZIndex=1})
MVPUI.round(main,28)
task.spawn(function()
 while main and main.Parent do
  pcall(function()
   if mainShadow and mainShadow.Parent then
    mainShadow.Position=UDim2.fromOffset(main.Position.X.Offset-4, main.Position.Y.Offset+8)
    mainShadow.Size=UDim2.fromOffset(main.Size.X.Offset+16, main.Size.Y.Offset+18)
    mainShadow.Visible=main.Visible
   end
  end)
  task.wait(0.05)
 end
end)
local border,borderGrad
do
border=MVPUI.stroke(main,Color3.fromRGB(255,255,255),0.22,2.0)
border.Name="MainBorder"
-- brillo animado del borde (estilo cartoon)
task.spawn(function()
 local t0=tick()
 while border and border.Parent do
  local k=0.35+0.25*(0.5+0.5*math.sin((tick()-t0)*1.6))
  pcall(function() border.Transparency=k end)
  task.wait(0.05)
 end
end)

borderGrad=MVPUI.new("UIGradient",main,{Name="BorderGradient",Rotation=30,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,T.accent),ColorSequenceKeypoint.new(0.5,T.accent2),ColorSequenceKeypoint.new(1,T.accent)})})
end
mainUIScale=MVPUI.new("UIScale",main,{Scale=uiScaleValue/100})
local bg=MVPUI.new("ImageLabel",main,{Name="BackgroundImage",Size=UDim2.fromScale(1,1),Image=resolveBackgroundAsset(backgroundImages and backgroundImages[backgroundIndex]),ImageTransparency=backgroundImageTransparency,BackgroundTransparency=1,ScaleType=Enum.ScaleType.Crop,ZIndex=0})
MVPUI.round(bg,26)
local close
do
local veil=MVPUI.new("Frame",main,{Name="BackgroundVeil",Size=UDim2.fromScale(1,1),BackgroundColor3=T.deep,BackgroundTransparency=0.5,BorderSizePixel=0,ZIndex=2})
MVPUI.new("UIGradient",veil,{Rotation=90,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.55),NumberSequenceKeypoint.new(0.22,0.62),NumberSequenceKeypoint.new(0.6,0.7),NumberSequenceKeypoint.new(0.86,0.58),NumberSequenceKeypoint.new(1,0.42)})})
MVPUI.round(veil,26)
local topGlow=MVPUI.new("Frame",main,{Name="TopGlow",Size=UDim2.new(1,0,0,190),BackgroundColor3=Color3.fromRGB(255,40,55),BorderSizePixel=0,Active=false,ZIndex=3})
MVPUI.new("UIGradient",topGlow,{Rotation=90,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.8),NumberSequenceKeypoint.new(1,1)})})
MVPUI.round(topGlow,26)
local botGlow=MVPUI.new("Frame",main,{Name="BottomGlow",AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,130),BackgroundColor3=T.accent2,BorderSizePixel=0,Active=false,ZIndex=3})
MVPUI.new("UIGradient",botGlow,{Rotation=90,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0.88)})})
MVPUI.round(botGlow,26)
local innerBorder=MVPUI.new("Frame",main,{Name="PanelInset",Position=UDim2.fromOffset(3,3),Size=UDim2.new(1,-6,1,-6),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=3})
MVPUI.round(innerBorder,24)
MVPUI.stroke(innerBorder,Color3.new(1,1,1),0.93,1)
local topLight=MVPUI.new("Frame",main,{Name="TopLight",Position=UDim2.fromOffset(28,2),Size=UDim2.new(1,-56,0,3),BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0,ZIndex=4})
MVPUI.new("UIGradient",topLight,{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0.1),NumberSequenceKeypoint.new(1,1)})})
local header=MVPUI.new("Frame",main,{Name="ScriptHeader",Position=UDim2.fromOffset(14,6),Size=UDim2.new(1,-28,0,72),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5})
-- Logo imagen (estilo globo rojo/negro/blanco)
local logoWrap=MVPUI.new("Frame",header,{Name="LogoWrap",Position=UDim2.fromOffset(6,4),Size=UDim2.fromOffset(168,64),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=8})
local logoShadow=MVPUI.new("ImageLabel",logoWrap,{Name="LogoShadow",Position=UDim2.fromOffset(4,6),Size=UDim2.fromOffset(150,56),BackgroundTransparency=1,Image="rbxassetid://106135926870437",ImageColor3=Color3.fromRGB(0,0,0),ImageTransparency=0.55,ScaleType=Enum.ScaleType.Fit,ZIndex=7})
scriptLogoRef=MVPUI.new("ImageLabel",logoWrap,{Name="ScriptLogo",Position=UDim2.fromOffset(0,0),Size=UDim2.fromOffset(150,56),BackgroundTransparency=1,Image="rbxassetid://106135926870437",ImageColor3=Color3.fromRGB(255,255,255),ScaleType=Enum.ScaleType.Fit,ZIndex=9})
local logoScale=MVPUI.new("UIScale",scriptLogoRef,{Scale=1})
MVPUI.titleGradient=nil
local hubChip=MVPUI.new("Frame",header,{Name="HubChip",Position=UDim2.fromOffset(160,22),Size=UDim2.fromOffset(56,28),BackgroundColor3=Color3.fromRGB(220,30,40),BackgroundTransparency=0.15,BorderSizePixel=0,ZIndex=8})
MVPUI.round(hubChip,16)
local hubChipStroke=MVPUI.stroke(hubChip,Color3.fromRGB(255,255,255),0.25,1.4)
local hubChipText=MVPUI.text(hubChip,"DUELS",UDim2.fromScale(0,0),UDim2.fromScale(1,1),13,Color3.fromRGB(255,255,255),9)
hubChipText.Font=Enum.Font.GothamBlack
hubChipText.TextXAlignment=Enum.TextXAlignment.Center
hubChipText.TextStrokeColor3=Color3.fromRGB(0,0,0)
hubChipText.TextStrokeTransparency=0.55
local logoSub=MVPUI.text(header,"",UDim2.fromOffset(13,55),UDim2.fromOffset(120,13),9,T.muted,8)
logoSub.Visible=false
MVPUI.hubChip=hubChip
-- micro animacion flotante del logo (estilo globo)
task.spawn(function()
 local t0=tick()
 while logoWrap and logoWrap.Parent do
  local t=tick()-t0
  local bob=1+math.sin(t*2.2)*0.035
  if logoScale then logoScale.Scale=bob end
  if logoShadow then logoShadow.Position=UDim2.fromOffset(4,6+math.sin(t*2.2)*2) end
  task.wait(0.03)
 end
end)
close=MVPUI.new("TextButton",main,{Name="Close",Size=UDim2.fromOffset(30,30),Position=UDim2.new(1,-44,0,14),Text="−",TextSize=20,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),BackgroundColor3=T.accent,BackgroundTransparency=0.84,BorderSizePixel=0,AutoButtonColor=false,ZIndex=18})
MVPUI.round(close,15)
local closeStroke=MVPUI.stroke(close,T.line,0.45,1)
T.bind(function()
 if not main.Parent then return false end
 borderGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,T.accent),ColorSequenceKeypoint.new(0.5,T.accent2),ColorSequenceKeypoint.new(1,T.accent)})
 veil.BackgroundColor3=T.deep
 topGlow.BackgroundColor3=T.accent
 botGlow.BackgroundColor3=T.accent2
 topLight.BackgroundColor3=T.soft
 if MVPUI.titleGradient and MVPUI.titleGradient.Parent and not MVPUI.christmasEnabled then MVPUI.titleGradient.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),ColorSequenceKeypoint.new(0.55,T.soft),ColorSequenceKeypoint.new(1,T.accent)})end
 hubChip.BackgroundColor3=T.accent
 hubChipStroke.Color=T.accent
 hubChipText.TextColor3=T.soft
 close.BackgroundColor3=T.accent
 closeStroke.Color=T.line
end)
-- animaciones suaves: borde giratorio + brillo del chip
task.spawn(function()
 local t0=os.clock()
 while main and main.Parent do
  if main.Visible and gui.Enabled and MVPUI.effects then
   local t=os.clock()-t0
   if not MVPUI.christmasEnabled then borderGrad.Rotation=(t*26)%360 end
   topGlow.BackgroundTransparency=0.04+0.04*math.sin(t*0.9)
   hubChip.Visible=not MVPUI.christmasEnabled
  end
  task.wait(0.06)
 end
end)
end
miniBtn=MVPUI.new("TextButton",gui,{Name="MinimizedFrame",Size=UDim2.fromOffset(128,40),Position=UDim2.fromOffset(16,58),Text="",BackgroundColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,AutoButtonColor=false,Visible=false,ZIndex=25,ClipsDescendants=true})
MVPUI.round(miniBtn,20)
local miniStroke=MVPUI.stroke(miniBtn,T.line,0.25,1.4)
miniBackgroundImage=MVPUI.new("ImageLabel",miniBtn,{Name="MiniBackgroundImage",Size=UDim2.fromScale(1,1),Position=UDim2.fromScale(0,0),BackgroundTransparency=1,Image="",ImageTransparency=1,ScaleType=Enum.ScaleType.Crop,Visible=false,ZIndex=1,})
MVPUI.round(miniBackgroundImage,20)
local miniScrim=MVPUI.new("Frame",miniBtn,{Name="MiniScrim",Size=UDim2.fromScale(1,1),BackgroundColor3=T.deep,BackgroundTransparency=0.28,BorderSizePixel=0,ZIndex=2,})
MVPUI.round(miniScrim,20)
local miniDot=MVPUI.new("Frame",miniBtn,{Name="MiniDot",AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,14,0.5,0),Size=UDim2.fromOffset(8,8),BackgroundColor3=T.accent,BorderSizePixel=0,Active=false,ZIndex=5})
MVPUI.round(miniDot,4)
local miniTitle=MVPUI.text(miniBtn,"GARAMA DUELS",UDim2.new(0,28,0,0),UDim2.new(1,-34,1,0),15,Color3.fromRGB(255,255,255),5)
miniTitle.Name="MiniTitle"
miniTitle.Text="GARAMA DUELS"
miniTitle.Font=Enum.Font.GothamBlack
miniTitle.TextXAlignment=Enum.TextXAlignment.Center
miniTitle.TextYAlignment=Enum.TextYAlignment.Center
miniTitle.TextStrokeTransparency=1
miniTitle.ZIndex=5
T.bind(function()
 if not miniBtn.Parent then return false end
 miniStroke.Color=T.line
 miniScrim.BackgroundColor3=T.deep
 miniDot.BackgroundColor3=T.accent
end)
do
 local lineLayer=MVPUI.new("Frame",miniBtn,{Name="ScanLines",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,ZIndex=6,})
 MVPUI.round(lineLayer,20)
 local lines={}
 for i=1,2 do
  local line=MVPUI.new("Frame",lineLayer,{Name="ScanLine"..i,Size=UDim2.new(0.18,0,1.6,0),Position=UDim2.new(-0.4,0,-0.3,0),Rotation=18,BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.9,BorderSizePixel=0,ZIndex=6,})
  lines[i]=line
 end
 task.spawn(function()
  while miniBtn and miniBtn.Parent do
   if miniBtn.Visible and gui.Enabled and MVPUI.effects and not MVPUI.christmasEnabled then
    for i,line in ipairs(lines)do
     if line and line.Parent then
      line.Position=UDim2.new(-0.4,0,-0.3,0)
      pcall(function()
       local tw=TS:Create(line,TweenInfo.new(1.4+i*0.25,Enum.EasingStyle.Quad),{Position=UDim2.new(1.2,0,-0.3,0)})
       tw:Play()
      end)
     end
    end
   end
   task.wait(2.6)
  end
 end)
end
local animating,animationId,tween=false,0,nil
local function animate(open)
 animationId=animationId+1
 local thisId=animationId
 if tween then tween:Cancel() end
 animating=true
 main.Visible=true
 miniBtn.Visible=false
 local width,height=MVPUI.width or GUI_W,MVPUI.height or GUI_H
 local sc=main:FindFirstChildOfClass("UIScale") or mainUIScale
 if open then
  main.Size=UDim2.fromOffset(math.floor(width*0.86),math.floor(height*0.86))
  main.BackgroundTransparency=0.35
  if sc then sc.Scale=(uiScaleValue/100)*0.88 end
 else
  main.BackgroundTransparency=0
 end
 local info=TweenInfo.new(MVPUI.effects and 0.28 or 0.01,Enum.EasingStyle.Quad,open and Enum.EasingDirection.Out or Enum.EasingDirection.In)
 tween=TS:Create(main,info,{
  Size=UDim2.fromOffset(open and width or math.floor(width*0.9), open and height or math.floor(height*0.9)),
  BackgroundTransparency=open and 0 or 0.45
 })
 if sc then
  TS:Create(sc,info,{Scale=open and (uiScaleValue/100) or (uiScaleValue/100)*0.9}):Play()
 end
 tween.Completed:Connect(function()
  if thisId~=animationId or not main.Parent then return end
  animating=false
  main.Visible=open
  miniBtn.Visible=not open
  main.Size=UDim2.fromOffset(width,height)
  main.BackgroundTransparency=0
  if sc then sc.Scale=uiScaleValue/100 end
 end)
 tween:Play()
end
showGui=function()animate(true)end
hideGui=function()animate(false)end close.Activated:Connect(hideGui)miniBtn.Activated:Connect(showGui)_G.__MVPHubMainOriginalPos=main.Position main:GetPropertyChangedSignal("Position"):Connect(function()if not animating then _G.__MVPHubMainOriginalPos=main.Position end end)drag(main,80)local tabBar
do
 local dock=MVPUI.new("Frame",main,{Name="NavDock",Size=UDim2.new(1,-24,0,54),Position=UDim2.new(0,12,1,-96),BackgroundColor3=T.deep,BackgroundTransparency=0.16,BorderSizePixel=0,Active=false,ZIndex=13})
 MVPUI.round(dock,19)
 local dst=MVPUI.stroke(dock,T.line,0.76,1)
 T.bind(function()
  if not dock.Parent then return false end
  dock.BackgroundColor3=T.deep
  dst.Color=T.line
 end)
end
tabBar=MVPUI.new("ScrollingFrame",main,{Name="Navigation",Size=UDim2.new(1,-24,0,54),Position=UDim2.new(0,12,1,-96),BackgroundColor3=Color3.fromRGB(8,8,10),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=14,ScrollBarThickness=0,ScrollBarImageTransparency=1,ScrollingDirection=Enum.ScrollingDirection.X,AutomaticCanvasSize=Enum.AutomaticSize.X,CanvasSize=UDim2.new(),ClipsDescendants=true})
MVPUI.round(tabBar,19)
MVPUI.new("UIListLayout",tabBar,{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Center,VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder})
MVPUI.new("UIPadding",tabBar,{PaddingTop=UDim.new(0,4),PaddingBottom=UDim.new(0,4),PaddingLeft=UDim.new(0,6),PaddingRight=UDim.new(0,6)})
tabBar.InputChanged:Connect(function(input)if input.UserInputType==Enum.UserInputType.MouseWheel then local maxX=math.max(0,tabBar.AbsoluteCanvasSize.X-tabBar.AbsoluteSize.X)tabBar.CanvasPosition=Vector2.new(math.clamp(tabBar.CanvasPosition.X-input.Position.Z*60,0,maxX),0)end end)
pcall(function()
MVPUI.tabDrag={moved=false,active=false,startX=0,startCanvas=0,conns={}}
local TD=MVPUI.tabDrag
MVPUI.attachTabDrag=function(obj)
obj.InputBegan:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 then
TD.active=true TD.startX=input.Position.X TD.startCanvas=tabBar.CanvasPosition.X TD.moved=false
end
end)
end
TD.conns[#TD.conns+1]=UIS.InputChanged:Connect(function(input)
if TD.active and input.UserInputType==Enum.UserInputType.MouseMovement then
local sc=(mainUIScale and mainUIScale.Scale)or 1
local dx=(input.Position.X-TD.startX)/sc
if math.abs(dx)>6 then TD.moved=true end
if TD.moved then
local maxX=math.max(0,tabBar.AbsoluteCanvasSize.X-tabBar.AbsoluteSize.X)
tabBar.CanvasPosition=Vector2.new(math.clamp(TD.startCanvas-dx,0,maxX),0)
end
end
end)
TD.conns[#TD.conns+1]=UIS.InputEnded:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 and TD.active then
TD.active=false
task.delay(0.08,function()TD.moved=false end)
end
end)
tabBar.Destroying:Connect(function()for _,c in ipairs(TD.conns)do pcall(function()c:Disconnect()end)end end)
MVPUI.attachTabDrag(tabBar)
end)
local tabContent=MVPUI.new("Frame",main,{Name="Content",Size=UDim2.new(1,-24,1,-188),Position=UDim2.fromOffset(12,84),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=6})do
local shade=MVPUI.new("Frame",main,{Name="FooterShade",AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,56),BackgroundColor3=T.deep,BackgroundTransparency=0,BorderSizePixel=0,Active=false,ZIndex=5})
MVPUI.new("UIGradient",shade,{Rotation=90,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0.18)})})
T.bind(function()if not shade.Parent then return false end shade.BackgroundColor3=T.deep end)
local footer=MVPUI.new("Frame",main,{Name="Footer",Position=UDim2.new(0,14,1,-37),Size=UDim2.new(1,-28,0,30),BackgroundTransparency=1,ZIndex=8})
local fl=MVPUI.new("Frame",footer,{Name="FooterLine",Size=UDim2.new(1,0,0,1),BackgroundColor3=T.accent,BorderSizePixel=0,Active=false,ZIndex=8})
MVPUI.new("UIGradient",fl,{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0.6),NumberSequenceKeypoint.new(1,1)})})
local avatar=MVPUI.new("ImageLabel",footer,{Position=UDim2.fromOffset(2,6),Size=UDim2.fromOffset(20,20),Image="rbxthumb://type=AvatarHeadShot&id="..LP.UserId.."&w=150&h=150",BackgroundColor3=Color3.fromRGB(8,8,10),BorderSizePixel=0,ZIndex=8})
MVPUI.round(avatar,10)
local avs=MVPUI.stroke(avatar,T.accent,0.35,1.2)
local nameLbl=MVPUI.text(footer,"@"..LP.Name,UDim2.fromOffset(29,6),UDim2.new(0.5,-34,0,18),9,T.text2,9)
nameLbl.Font=Enum.Font.GothamBold
MVPUI.footerStats=MVPUI.text(footer,"MVP  /  HUB",UDim2.new(0.5,0,0,6),UDim2.new(0.5,-3,0,18),8,T.soft,9)
MVPUI.footerStats.TextXAlignment=Enum.TextXAlignment.Right
MVPUI.footerStats.Font=Enum.Font.GothamBold
T.bind(function()
 if not footer.Parent then return false end
 fl.BackgroundColor3=T.accent
 avs.Color=T.accent
 if MVPUI.footerStats and MVPUI.footerStats.Parent and not MVPUI.christmasEnabled then MVPUI.footerStats.TextColor3=T.soft end
end)
end
local tabs={"Speed","Custom","Visual","Settings","Keybinds"}local titles={"Speed","Custom","Visual","Settings","Keybinds"}tabButtons={}local contentPages={}
do
 local tabIcons={}
 MVPUI.tabIcons=tabIcons
 -- iconos geometricos hechos con frames (no dependen de imagenes)
 function MVPUI.makeTabIcon(parent,kind)
  local root=MVPUI.new("Frame",parent,{Name="Icon",AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,6),Size=UDim2.fromOffset(18,18),BackgroundTransparency=1,BorderSizePixel=0,Active=false,ZIndex=16})
  local fills,strokes={},{}
  local function bar(x,y,w,h,r)
   local f=MVPUI.new("Frame",root,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundColor3=T.muted,BorderSizePixel=0,Active=false,ZIndex=17})
   MVPUI.round(f,r or 1)
   fills[#fills+1]=f
   return f
  end
  local function ring(x,y,w,h,thick,r)
   local f=MVPUI.new("Frame",root,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundTransparency=1,BorderSizePixel=0,Active=false,ZIndex=17})
   MVPUI.round(f,r or math.floor(w/2))
   strokes[#strokes+1]=MVPUI.stroke(f,T.muted,0,thick)
   return f
  end
  if kind=="Speed" then
   bar(1,10,4,7,2)bar(7,5,4,12,2)bar(13,0,4,17,2)
  elseif kind=="Custom" then
   ring(1,1,16,16,2,8)bar(7,7,4,4,2)
  elseif kind=="Visual" then
   local d=ring(3,3,12,12,2,3)d.Rotation=45
   bar(7,7,4,4,2)
  elseif kind=="Settings" then
   bar(0,3,18,2,1)bar(0,13,18,2,1)
   bar(10,0,5,8,2)bar(3,10,5,8,2)
  else
   ring(0,2,18,14,2,4)bar(4,7,10,2,1)
  end
  return function(c)
   for _,f in ipairs(fills)do f.BackgroundColor3=c end
   for _,s in ipairs(strokes)do s.Color=c end
  end
 end
 function MVPUI.paintTab(b,on)
  if not b or not b.Parent then return end
  b.BackgroundColor3=T.accent
  b.BackgroundTransparency=on and 0.82 or 1
  local st=b:FindFirstChild("TabStroke")
  if st then st.Color=T.accent st.Transparency=on and 0.42 or 1 end
  local cap=b:FindFirstChild("Caption")
  if cap then cap.TextColor3=on and T.text or T.muted end
  local ul=b:FindFirstChild("Underline")
  if ul then ul.BackgroundColor3=T.accent end
  local ic=tabIcons[b]
  if ic then ic(on and T.soft or T.muted)end
 end
end
for i,name in ipairs(tabs)do
local button=MVPUI.new("TextButton",tabBar,{Name=name,Text="",Size=UDim2.fromOffset(58,46),BackgroundColor3=T.accent,BackgroundTransparency=1,BorderSizePixel=0,Font=Enum.Font.GothamBold,TextSize=9,TextColor3=Color3.new(1,1,1),AutoButtonColor=false,ZIndex=15,LayoutOrder=i})MVPUI.round(button,18)local stroke=MVPUI.stroke(button,T.accent,1,1.4)stroke.Name="TabStroke"stroke.Transparency=1
MVPUI.tabIcons[button]=MVPUI.makeTabIcon(button,name)
local caption=MVPUI.text(button,titles[i],UDim2.fromOffset(0,26),UDim2.new(1,0,0,14),9,(i==1)and T.text or T.muted,16)caption.Name="Caption"caption.TextXAlignment=Enum.TextXAlignment.Center caption.TextYAlignment=Enum.TextYAlignment.Center caption.Font=Enum.Font.GothamBold caption.TextWrapped=false
local underline=MVPUI.new("Frame",button,{Name="Underline",Size=UDim2.fromOffset(16,3),Position=UDim2.new(0.5,-8,1,-4),BackgroundColor3=T.accent,BackgroundTransparency=0,BorderSizePixel=0,Visible=i==1,ZIndex=16})MVPUI.round(underline,2)
local page=MVPUI.new("ScrollingFrame",tabContent,{Name=name,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=T.accent,ScrollBarImageTransparency=0.35,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),ScrollingDirection=Enum.ScrollingDirection.Y,ClipsDescendants=true,Visible=i==1,ZIndex=6})
page:SetAttribute("MVPChristmasOwned",true)
MVPUI.new("UIListLayout",page,{Padding=UDim.new(0,10),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center})MVPUI.new("UIPadding",page,{PaddingLeft=UDim.new(0,2),PaddingRight=UDim.new(0,5),PaddingTop=UDim.new(0,4),PaddingBottom=UDim.new(0,22)})contentPages[name]=page table.insert(tabButtons,button)
local function select()
for _,p in pairs(contentPages)do p.Visible=false end page.Visible=true page.Position=UDim2.fromOffset(MVPUI.effects and 8 or 0,0)TS:Create(page,TweenInfo.new(0.18),{Position=UDim2.fromOffset(0,0)}):Play()
for _,b in ipairs(tabButtons)do local on=b==button b.Underline.Visible=on MVPUI.holiday.tab(b,on)if not MVPUI.christmasEnabled then MVPUI.paintTab(b,on)end end end
if MVPUI.attachTabDrag then pcall(MVPUI.attachTabDrag,button)end button.Activated:Connect(function()if MVPUI.tabDrag and MVPUI.tabDrag.moved then return end select()end)if i==1 then select()end end
T.bind(function()
 if not tabBar.Parent then return false end
 if not MVPUI.christmasEnabled then
  for _,b in ipairs(tabButtons)do MVPUI.paintTab(b,b.Underline.Visible)end
 end
 for _,p in pairs(contentPages)do p.ScrollBarImageColor3=T.accent end
end)
local pageCounters={}local function getNextOrder(page)pageCounters[page]=(pageCounters[page]or 0)+1 return pageCounters[page]end local W3=Color3.new(1,1,1)
local CUR,CNT={},{}
MVPUI.kit={cur=CUR,cnt=CNT,cards={}}

-- tarjeta de seccion: fondo de cristal + cabecera plegable + cuerpo con filas
local function newCard(page,title)
 local card=MVPUI.new("Frame",page,{Name="Card",Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=getNextOrder(page),ZIndex=7})
 -- Tarjetas redondeadas estilo dibujo
 local fill=MVPUI.new("Frame",card,{Name="CardFill",Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(18,12,16),BackgroundTransparency=0.28,BorderSizePixel=0,Active=false,Visible=true,ZIndex=7})
 pcall(function() MVPUI.round(fill,18) end)
 local st=MVPUI.stroke(fill,Color3.fromRGB(255,70,90),0.75,1.15)
 if st then st.Enabled=true end
 local sh=MVPUI.new("Frame",fill,{Name="Shine",Size=UDim2.new(1,0,0,26),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.93,Visible=true,BorderSizePixel=0,Active=false,ZIndex=7})
 pcall(function()
  MVPUI.round(sh,18)
  local g=Instance.new("UIGradient")
  g.Rotation=90
  g.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.25),NumberSequenceKeypoint.new(1,1)})
  g.Parent=sh
 end)
 local inner=MVPUI.new("Frame",card,{Name="Inner",Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,ZIndex=8})
 MVPUI.new("UIListLayout",inner,{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,0)})
 MVPUI.new("UIPadding",inner,{PaddingBottom=UDim.new(0,5)})
 local body=MVPUI.new("Frame",inner,{Name="Body",Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=2,ZIndex=8})
 MVPUI.new("UIListLayout",body,{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,0)})
 local mark,glow,label,chev,line
 if title then
  local head=MVPUI.new("TextButton",inner,{Name="Header",Size=UDim2.new(1,0,0,38),BackgroundTransparency=1,BorderSizePixel=0,Text="",AutoButtonColor=false,LayoutOrder=1,ZIndex=9})
  glow=MVPUI.new("Frame",head,{Name="MarkGlow",Position=UDim2.fromOffset(9,8),Size=UDim2.fromOffset(14,22),BackgroundColor3=T.accent,BackgroundTransparency=0.82,BorderSizePixel=0,Active=false,ZIndex=9})
  MVPUI.round(glow,7)
  mark=MVPUI.new("Frame",head,{Name="Mark",Position=UDim2.fromOffset(14,12),Size=UDim2.fromOffset(4,14),BackgroundColor3=W3,BorderSizePixel=0,Active=false,ZIndex=10})
  MVPUI.round(mark,2)
  local mg=MVPUI.new("UIGradient",mark,{Rotation=90,Color=ColorSequence.new(T.soft,T.accent2)})
  label=MVPUI.text(head,title:upper(),UDim2.fromOffset(28,0),UDim2.new(1,-72,1,0),11,T.text,10)
  label.Font=Enum.Font.GothamBlack
  chev=MVPUI.text(head,"›",UDim2.new(1,-36,0,0),UDim2.fromOffset(24,38),20,T.muted,10)
  chev.Font=Enum.Font.GothamBold
  chev.TextXAlignment=Enum.TextXAlignment.Center
  chev.Rotation=90
  line=MVPUI.new("Frame",head,{Name="HeadLine",Position=UDim2.fromOffset(14,37),Size=UDim2.new(1,-28,0,1),BackgroundColor3=T.accent,BorderSizePixel=0,Active=false,ZIndex=9})
  MVPUI.new("UIGradient",line,{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.55),NumberSequenceKeypoint.new(0.6,0.88),NumberSequenceKeypoint.new(1,1)})})
  local collapsed=false
  head.Activated:Connect(function()
   collapsed=not collapsed
   body.Visible=not collapsed
   line.Visible=not collapsed
   if MVPUI.effects then
    pcall(function()TS:Create(chev,TweenInfo.new(0.16,Enum.EasingStyle.Quad),{Rotation=collapsed and 0 or 90}):Play()end)
   else
    chev.Rotation=collapsed and 0 or 90
   end
   chev.TextColor3=collapsed and T.muted or T.soft
  end)
  card:SetAttribute("MVPSection",title)
  T.bind(function()
   if not card.Parent then return false end
   glow.BackgroundColor3=T.accent
   mg.Color=ColorSequence.new(T.soft,T.accent2)
   line.BackgroundColor3=T.accent
   chev.TextColor3=body.Visible and T.soft or T.muted
  end)
 end
 T.bind(function()
  if not card.Parent then return false end
  fill.BackgroundColor3=T.deep
  st.Color=T.line
 end)
 table.insert(MVPUI.kit.cards,card)
 CUR[page]=body
 CNT[page]=0
 return card,body
end

local function mkSect(page,text)
 local card=newCard(page,text)
 return card
end

local function mkRow(page,height)
 local body=CUR[page]
 if not body then local _,b=newCard(page,nil)body=b end
 CNT[page]=(CNT[page]or 0)+1
 local n=CNT[page]
 local row=MVPUI.new("Frame",body,{Name="Control",Size=UDim2.new(1,0,0,math.max(height or 40,44)),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=getNextOrder(page),ZIndex=9})
 if n>1 then
  local d=MVPUI.new("Frame",row,{Name="Divider",Position=UDim2.fromOffset(14,0),Size=UDim2.new(1,-28,0,1),BackgroundColor3=W3,BackgroundTransparency=0.93,BorderSizePixel=0,Active=false,ZIndex=9})
 end
 local hover=MVPUI.new("Frame",row,{Name="Hover",Position=UDim2.fromOffset(5,3),Size=UDim2.new(1,-10,1,-6),BackgroundColor3=W3,BackgroundTransparency=1,BorderSizePixel=0,Active=false,ZIndex=9})
 MVPUI.round(hover,11)
 row.MouseEnter:Connect(function()pcall(function()TS:Create(hover,TweenInfo.new(0.12),{BackgroundTransparency=0.95}):Play()end)end)
 row.MouseLeave:Connect(function()pcall(function()TS:Create(hover,TweenInfo.new(0.12),{BackgroundTransparency=1}):Play()end)end)
 return row
end

local function mkLabel(row,text)
 local label=MVPUI.text(row,text,UDim2.fromOffset(14,0),UDim2.new(1,-96,1,0),12,T.text2,10)
 label.TextWrapped=true
 label.TextTruncate=Enum.TextTruncate.None
 return label
end

local function mkPill(row)
 local glow=MVPUI.new("Frame",row,{Name="TrackGlow",AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-8,0.5,0),Size=UDim2.fromOffset(58,36),BackgroundColor3=T.accent,BackgroundTransparency=1,BorderSizePixel=0,Active=false,ZIndex=9})
 MVPUI.round(glow,18)
 local pill=MVPUI.new("Frame",row,{Name="Track",Size=UDim2.fromOffset(46,24),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-14,0.5,0),BackgroundColor3=Color3.fromRGB(20,26,38),BackgroundTransparency=0.1,BorderSizePixel=0,ZIndex=10})
 MVPUI.round(pill,12)
 local stroke=MVPUI.stroke(pill,Color3.fromRGB(92,104,132),0.45,1)
 local fill=MVPUI.new("Frame",pill,{Name="Fill",Size=UDim2.fromScale(1,1),BackgroundColor3=W3,BackgroundTransparency=1,BorderSizePixel=0,Active=false,ZIndex=10})
 MVPUI.round(fill,12)
 local fg=MVPUI.new("UIGradient",fill,{Rotation=0,Color=ColorSequence.new(T.accent,T.accent2)})
 local dot=MVPUI.new("Frame",pill,{Name="Knob",AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(18,18),Position=UDim2.new(0,13,0.5,0),BackgroundColor3=Color3.fromRGB(150,162,188),BorderSizePixel=0,ZIndex=12})
 MVPUI.round(dot,9)
 T.bind(function()
  if not pill.Parent then return false end
  fg.Color=ColorSequence.new(T.accent,T.accent2)
  glow.BackgroundColor3=T.accent
  if pill:GetAttribute("On")==true then stroke.Color=T.line end
 end)
 return pill,dot
end

local function animPill(pill,dot,on)
 local xmas=MVPUI.holiday.rememberPill(pill,dot,on,animPill)
 pill:SetAttribute("On",on)
 local fill=pill:FindFirstChild("Fill")
 local row=pill.Parent
 local glow=row and row:FindFirstChild("TrackGlow")
 local light=row and row:FindFirstChild("OnLight")
 local stroke=pill:FindFirstChildOfClass("UIStroke")
 local ti=TweenInfo.new(MVPUI.effects and 0.17 or 0.01,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
 local function tw(o,p)if o then MVPUI.holiday.trackTween(TS:Create(o,ti,p)):Play()end end
 tw(dot,{Position=on and UDim2.new(1,-13,0.5,0)or UDim2.new(0,13,0.5,0)})
 if not xmas then tw(dot,{BackgroundColor3=on and W3 or Color3.fromRGB(150,162,188)})end
 tw(fill,{BackgroundTransparency=on and 0.04 or 1})
 tw(glow,{BackgroundTransparency=on and 0.86 or 1})
 tw(light,{BackgroundTransparency=on and 0.05 or 1})
 if stroke then stroke.Color=on and T.line or Color3.fromRGB(92,104,132)stroke.Transparency=on and 0.25 or 0.45 end
 local lbl=row and row:FindFirstChildOfClass("TextLabel")
 if lbl then lbl.TextColor3=on and T.text or T.text2 end
end

local function mkToggle(page,text,callback)
 local row=mkRow(page,46)
 local label=mkLabel(row,text)
 label.Size=UDim2.new(1,-86,1,0)
 local light=MVPUI.new("Frame",row,{Name="OnLight",Position=UDim2.fromOffset(0,13),Size=UDim2.fromOffset(3,20),BackgroundColor3=T.accent,BackgroundTransparency=1,BorderSizePixel=0,Active=false,ZIndex=10})
 MVPUI.round(light,2)
 T.bind(function()if not light.Parent then return false end light.BackgroundColor3=T.accent end)
 local pill,dot=mkPill(row)
 local on=false
 local function set(value)
  on=value==true
  row:SetAttribute("MVPActive",on)
  animPill(pill,dot,on)
 end
 local hit=MVPUI.new("TextButton",row,{Name="ToggleHit",Size=UDim2.fromScale(1,1),Text="",BackgroundTransparency=1,AutoButtonColor=false,ZIndex=12})
 hit.Activated:Connect(function()
  local previous=on
  set(not on)
  local ok,err=pcall(callback,on)
  if not ok then set(previous);warn("[GARAMA] "..text..": "..tostring(err))end
  task.defer(function()pcall(saveAllSettings)end)
 end)
 return set
end

local function mkSelector(row,default,options,callback)
 for _,label in ipairs(row:GetChildren())do
  if label:IsA("TextLabel")then label.Size=UDim2.new(1,-176,1,0)label.TextSize=11 end
 end
 local frame=MVPUI.new("Frame",row,{Name="Selector",Size=UDim2.fromOffset(152,32),Position=UDim2.new(1,-164,0.5,-16),BackgroundColor3=Color3.fromRGB(14,20,32),BackgroundTransparency=0.15,BorderSizePixel=0,ZIndex=10})
 MVPUI.round(frame,16)
 local st=MVPUI.stroke(frame,T.line,0.72,1)
 local label=MVPUI.text(frame,default,UDim2.fromOffset(32,0),UDim2.fromOffset(88,32),10,T.text,11)
 label.Font=Enum.Font.GothamBold
 label.TextXAlignment=Enum.TextXAlignment.Center
 label.TextScaled=true
 pcall(function()local _sc=Instance.new("UITextSizeConstraint")_sc.MaxTextSize=10 _sc.MinTextSize=6 _sc.Parent=label end)
 local arrows={}
 for i,direction in ipairs({-1,1})do
  local button=MVPUI.new("TextButton",frame,{Size=UDim2.fromOffset(28,26),Position=UDim2.fromOffset(i==1 and 3 or 121,3),BackgroundColor3=T.accent,BackgroundTransparency=0.86,BorderSizePixel=0,Text=direction==-1 and"‹"or"›",TextSize=20,Font=Enum.Font.GothamBold,TextColor3=T.soft,AutoButtonColor=false,ZIndex=11})
  MVPUI.round(button,13)
  button.Activated:Connect(function()
   callback(direction,function(text)label.Text=text end)
   task.defer(function()pcall(saveAllSettings)end)
  end)
  arrows[i]=button
 end
 T.bind(function()
  if not frame.Parent then return false end
  st.Color=T.line
  for _,b in ipairs(arrows)do b.BackgroundColor3=T.accent b.TextColor3=T.soft end
 end)
 return label
end

local function mkBox(row,default,width,xoff,callback)
 local w=math.max(width or 56,64)
 local box=MVPUI.new("TextBox",row,{Name="ValueBox",Size=UDim2.fromOffset(w,32),Position=UDim2.new(1,-math.max(xoff or 76,w+12),0.5,-16),Text=tostring(default),BackgroundColor3=Color3.fromRGB(14,20,32),BackgroundTransparency=0.15,BorderSizePixel=0,Font=Enum.Font.GothamBold,TextSize=13,TextColor3=T.soft,ClearTextOnFocus=false,ZIndex=11})
 MVPUI.round(box,10)
 local border=MVPUI.stroke(box,T.line,0.72,1)
 local lastValid=tostring(default)
 local focused=false
 T.bind(function()
  if not box.Parent then return false end
  box.TextColor3=T.soft
  border.Color=T.line
  border.Transparency=focused and 0.05 or 0.72
 end)
 box.Focused:Connect(function()focused=true border.Color=T.accent border.Transparency=0.05 border.Thickness=1.5 end)
 box.FocusLost:Connect(function()
  focused=false
  border.Color=T.line border.Transparency=0.72 border.Thickness=1
  local value=tonumber(box.Text)
  if value and value==value and math.abs(value)<math.huge then
   local ok=pcall(callback,value)
   if ok then lastValid=box.Text else box.Text=lastValid end
  else
   box.Text=lastValid
  end
  task.defer(function()pcall(saveAllSettings)end)
 end)
 return box
end

local function mkKeyButton(row,entry)
 local R=MVPUI.inputRouter
 local function name()return R.label(entry)end
 local button=MVPUI.new("TextButton",row,{Name="KeyCap",Size=UDim2.fromOffset(78,30),Position=UDim2.new(1,-90,0.5,-15),Text=name(),BackgroundColor3=Color3.fromRGB(22,30,46),BackgroundTransparency=0.05,TextSize=13,Font=Enum.Font.GothamBold,TextColor3=T.text,BorderSizePixel=0,AutoButtonColor=false,ZIndex=11})
 MVPUI.round(button,9)
 local kst=MVPUI.stroke(button,T.line,0.6,1)
 local foot=MVPUI.new("Frame",button,{Name="KeyFoot",AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-2),Size=UDim2.new(1,-18,0,2),BackgroundColor3=T.accent,BackgroundTransparency=0.55,BorderSizePixel=0,Active=false,ZIndex=12})
 MVPUI.round(foot,1)
 button.TextScaled=true
 pcall(function()
  local _kc=Instance.new("UITextSizeConstraint")_kc.MaxTextSize=13 _kc.MinTextSize=7 _kc.Parent=button
  local _kp=Instance.new("UIPadding")_kp.PaddingLeft=UDim.new(0,4)_kp.PaddingRight=UDim.new(0,4)_kp.Parent=button
 end)
 T.bind(function()
  if not button.Parent then return false end
  kst.Color=T.line
  foot.BackgroundColor3=T.accent
 end)
 local connection,timeout,listening=nil,nil,false
 local function refresh()if button.Parent and not listening then button.Text=name()end end
 local function stop()
  if listening then _anyKeyListening=false end
  listening=false
  if connection then connection:Disconnect();connection=nil end
  if timeout then pcall(task.cancel,timeout);timeout=nil end
  if button.Parent then
   button.Text=name();button.TextColor3=T.text
   kst.Transparency=0.6
   if MVPUI.christmasEnabled then MVPUI.holiday.paint(button)end
  end
 end
 button.Activated:Connect(function(openingInput)
  if listening then stop();return end
  if _anyKeyListening then return end
  listening,_anyKeyListening=true,true
  button.Text="...";button.TextColor3=T.accent
  kst.Transparency=0.05
  connection=R.listen(function(input)
   if not listening or input==openingInput then return end
   if input.KeyCode==Enum.KeyCode.Escape then stop();return end
   R.assign(entry,input)stop();pcall(saveAllSettings,true)
  end,stop)
  timeout=task.delay(10,stop)
 end)
 button.Destroying:Connect(stop)
 table.insert(keyButtonRefs,{btn=button,entry=entry,refresh=refresh})
 return button
end

local function addKeybindRow(page,text,entry)
 local row=mkRow(page,46)
 mkLabel(row,text)
 mkKeyButton(row,entry)
end

-- estilo para controles hechos a mano en el codigo original
MVPUI.skin={}
function MVPUI.skin.arrows(container,l,r)
 container.Size=UDim2.fromOffset(152,32)
 container.Position=UDim2.new(1,-164,0.5,-16)
 container.BackgroundColor3=Color3.fromRGB(14,20,32)
 container.BackgroundTransparency=0.15
 container.BorderSizePixel=0
 container.Name="SkinSelector"
 container.ZIndex=10
 MVPUI.round(container,16)
 local st=MVPUI.stroke(container,T.line,0.72,1)
 l.Position=UDim2.new(0,3,0.5,-13)
 r.Position=UDim2.new(1,-31,0.5,-13)
 l.Text="‹" r.Text="›"
 for _,b in ipairs({l,r})do
  b.Name="SkinArrow"
  b.TextSize=20
  b.BackgroundColor3=T.accent
  b.BackgroundTransparency=0.86
  b.TextColor3=T.soft
  MVPUI.round(b,13)
 end
 local lbl=container:FindFirstChildOfClass("TextLabel")
 if lbl then lbl.TextColor3=T.text lbl.TextSize=11 end
 T.bind(function()
  if not container.Parent then return false end
  st.Color=T.line
  l.BackgroundColor3=T.accent l.TextColor3=T.soft
  r.BackgroundColor3=T.accent r.TextColor3=T.soft
 end)
end
function MVPUI.skin.chip(btn)
 btn.Name="SkinChip"
 btn.Size=UDim2.fromOffset(100,32)
 btn.Position=UDim2.new(1,-114,0.5,-16)
 btn.BackgroundColor3=T.accent
 btn.BackgroundTransparency=0.84
 btn.TextColor3=T.soft
 btn.TextSize=12
 btn.ZIndex=10
 MVPUI.round(btn,16)
 local st=MVPUI.stroke(btn,T.accent,0.55,1)
 T.bind(function()
  if not btn.Parent then return false end
  btn.BackgroundColor3=T.accent
  btn.TextColor3=T.soft
  st.Color=T.accent
 end)
end
function MVPUI.skin.value(lbl)
 lbl.TextColor3=T.soft
 lbl.TextSize=13
 lbl.Position=UDim2.new(1,-126,0,0)
 lbl.Size=UDim2.new(0,112,1,0)
 T.bind(function()
  if not lbl.Parent then return false end
  lbl.TextColor3=T.soft
 end)
end
function MVPUI.skin.mgmt(btn,danger)
 btn.Name="MgmtBtn"
 btn.Size=UDim2.new(1,-28,0,34)
 btn.Position=UDim2.new(0,14,0.5,-17)
 btn.BackgroundColor3=T.btn
 btn.BackgroundTransparency=0.08
 btn.TextSize=12
 btn.ZIndex=10
 MVPUI.round(btn,12)
 local row=btn.Parent
 local d=row and row:FindFirstChild("Divider")
 if d then d:Destroy() end
 local st=btn:FindFirstChildOfClass("UIStroke")
 if st then st.Thickness=1.2 st.Transparency=0.35 end
 if not danger then
  T.bind(function()
   if not btn.Parent then return false end
   if st then st.Color=T.accent end
  end)
 end
end
local speedPage=contentPages["Speed"]mkSect(speedPage,"Movement Speeds")do
local SM=MVPUI.speedModes
local row=mkRow(speedPage,70)
local lbl=mkLabel(row,"Speed Mode")
lbl.Position=UDim2.fromOffset(14,7)
lbl.Size=UDim2.new(1,-28,0,18)
lbl.TextSize=11
lbl.Font=Enum.Font.GothamBold
local holder=MVPUI.new("Frame",row,{Name="SpeedModeSeg",Position=UDim2.fromOffset(14,29),Size=UDim2.new(1,-28,0,34),BackgroundColor3=Color3.fromRGB(8,12,22),BackgroundTransparency=0.12,BorderSizePixel=0,ZIndex=10})
MVPUI.round(holder,17)
local hst=MVPUI.stroke(holder,T.line,0.72,1)
local thumbGlow=MVPUI.new("Frame",holder,{Name="ThumbGlow",Position=UDim2.fromOffset(-1,-1),Size=UDim2.new(0.5,-2,1,2),BackgroundColor3=T.accent,BackgroundTransparency=0.8,BorderSizePixel=0,Active=false,ZIndex=10})
MVPUI.round(thumbGlow,18)
local thumb=MVPUI.new("Frame",holder,{Name="Thumb",Position=UDim2.fromOffset(3,3),Size=UDim2.new(0.5,-6,1,-6),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Active=false,ZIndex=11})
MVPUI.round(thumb,14)
local tg=MVPUI.new("UIGradient",thumb,{Rotation=0,Color=ColorSequence.new(T.accent,T.accent2)})
local segs={}
for i=1,2 do
local b=MVPUI.new("TextButton",holder,{Name="V"..i,Size=UDim2.new(0.5,0,1,0),Position=UDim2.new(i==1 and 0 or 0.5,0,0,0),BackgroundTransparency=1,BorderSizePixel=0,Text="V"..i,TextSize=15,Font=Enum.Font.GothamBlack,TextColor3=T.muted,AutoButtonColor=false,ZIndex=12})
b.Activated:Connect(function()
SM.set(i)
task.defer(function()pcall(saveAllSettings,true)end)
end)
segs[i]=b
end
local function paint(instant)
 for i=1,2 do
  local b=segs[i]
  if b and b.Parent then b.TextColor3=SM.active==i and Color3.fromRGB(6,10,18)or T.text2 end
 end
 local x1=SM.active==1 and UDim2.fromOffset(3,3)or UDim2.new(0.5,3,0,3)
 local x2=SM.active==1 and UDim2.fromOffset(-1,-1)or UDim2.new(0.5,-1,0,-1)
 if instant or not MVPUI.effects then
  thumb.Position=x1 thumbGlow.Position=x2
 else
  pcall(function()
   local ti=TweenInfo.new(0.2,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
   TS:Create(thumb,ti,{Position=x1}):Play()
   TS:Create(thumbGlow,ti,{Position=x2}):Play()
  end)
 end
end
function SM.refreshUI()
 paint(false)
end
T.bind(function()
 if not holder.Parent then return false end
 hst.Color=T.line
 thumbGlow.BackgroundColor3=T.accent
 tg.Color=ColorSequence.new(T.accent,T.accent2)
 for i=1,2 do
  local b=segs[i]
  if b and b.Parent then b.TextColor3=SM.active==i and Color3.fromRGB(6,10,18)or T.text2 end
 end
end)
paint(true)
end
do local row=mkRow(speedPage,42);mkLabel(row,"Normal Speed");normalBox=mkBox(row,NS,50,56,function(v)if v==v and v>0 and v<math.huge then NS=v;if _G.__MVPHubApplySpeedNow then pcall(_G.__MVPHubApplySpeedNow)end end end)end do local row=mkRow(speedPage,42);mkLabel(row,"Carry Speed");carryBox=mkBox(row,CS,50,56,function(v)if v==v and v>0 and v<math.huge then CS=v;if _G.__MVPHubApplySpeedNow then pcall(_G.__MVPHubApplySpeedNow)end end end)end do local row=mkRow(speedPage,42);mkLabel(row,"Lagger Normal Speed");laggerBox=mkBox(row,LAGGER_SPEED,50,56,function(v)if v==v and v>0 and v<math.huge then LAGGER_SPEED=v;if _G.__MVPHubApplySpeedNow then pcall(_G.__MVPHubApplySpeedNow)end end end)end do local row=mkRow(speedPage,42);mkLabel(row,"Lagger Carry Speed");lagger2Box=mkBox(row,LAGGER_CARRY_SPEED,50,56,function(v)if v==v and v>0 and v<math.huge then LAGGER_CARRY_SPEED=v;if _G.__MVPHubApplySpeedNow then pcall(_G.__MVPHubApplySpeedNow)end end end)end mkSect(speedPage,"Speed Engine")do local row=mkRow(speedPage,46)mkLabel(row,"Speed Motor")MVPUI.motorLabel=mkSelector(row,useVenixCarryEngine and"Carry Boost"or"Direct",{"Direct","Carry Boost"},function(direction,update)useVenixCarryEngine=not useVenixCarryEngine update(useVenixCarryEngine and"Carry Boost"or"Direct")if _G.__RivalHubRefreshSpeedEngine then _G.__RivalHubRefreshSpeedEngine()end end)end MVPUI.carrySetter=mkToggle(speedPage,"Auto Carry",function(on)MVPVenixCarry:setSoftStealEnabled(on)if on then useVenixCarryEngine=true end if MVPUI.motorLabel then MVPUI.motorLabel.Text=useVenixCarryEngine and"Carry Boost"or"Direct"end if _G.__RivalHubRefreshSpeedEngine then _G.__RivalHubRefreshSpeedEngine()end end)do local row=mkRow(speedPage,46);mkLabel(row,"Auto Carry Speed")MVPUI.carrySpeedBox=mkBox(row,MVPVenixCarry.softStealSpeed,60,72,function(v)MVPVenixCarry:setSoftStealSpeed(v);MVPUI.carrySpeedBox.Text=tostring(MVPVenixCarry.softStealSpeed)end)end do local row=mkRow(speedPage,46);mkLabel(row,"Auto Carry Radius")MVPUI.carryRadiusBox=mkBox(row,MVPVenixCarry.softStealRadius,60,72,function(v)MVPVenixCarry:setSoftStealRadius(v);MVPUI.carryRadiusBox.Text=tostring(MVPVenixCarry.softStealRadius)end)end mkSect(speedPage,"Active Mode")do local row=mkRow(speedPage,42)mkLabel(row,"Current Mode")modeValLbl=Instance.new("TextLabel",row)modeValLbl.Size=UDim2.new(0,110,1,0)modeValLbl.Position=UDim2.new(1,-118,0,0)modeValLbl.BackgroundTransparency=1 modeValLbl.Text="Normal"modeValLbl.TextColor3=WHITE modeValLbl.Font=Enum.Font.GothamBold modeValLbl.TextSize=12 modeValLbl.TextXAlignment=Enum.TextXAlignment.Right modeValLbl.ZIndex=10 MVPUI.skin.value(modeValLbl)local clk=Instance.new("TextButton",row)clk.Size=UDim2.new(1,0,1,0)clk.BackgroundTransparency=1 clk.Text=""clk.AutoButtonColor=false clk.ZIndex=8 clk.MouseButton1Click:Connect(function()toggleCarryMode()end)end mkSect(speedPage,"Auto Movement")autoLeftSetVisual=mkToggle(speedPage,"Auto Left",function(on)autoLeftEnabled=on if on then startAutoLeft()else stopAutoLeft()end if mobSetAutoLeft then mobSetAutoLeft(on)end end)autoRightSetVisual=mkToggle(speedPage,"Auto Right",function(on)autoRightEnabled=on if on then startAutoRight()else stopAutoRight()end if mobSetAutoRight then mobSetAutoRight(on)end end)mkSect(speedPage,"Infinite Jump")infJumpSetVisual=mkToggle(speedPage,"Infinite Jump",function(on)if on then InfiniteJump.start()else InfiniteJump.stop()end end)do local row=mkRow(speedPage,42)mkLabel(row,"Jump Mode")local modeBtn=Instance.new("TextButton",row)modeBtn.Size=UDim2.new(0,100,0,32)modeBtn.Position=UDim2.new(1,-108,0.5,-16)modeBtn.BackgroundColor3=INP modeBtn.BackgroundTransparency=0.4 modeBtn.BorderSizePixel=0 modeBtn.Text="HOLD"modeBtn.TextColor3=WHITE modeBtn.Font=Enum.Font.GothamBold modeBtn.TextSize=11 modeBtn.ZIndex=8 Instance.new("UICorner",modeBtn).CornerRadius=UDim.new(0,6)infJumpModeBtn=modeBtn MVPUI.skin.chip(modeBtn) modeBtn.Activated:Connect(function()local nextMode=InfiniteJump.mode=="hold"and"manual"or"hold"InfiniteJump.setMode(nextMode)modeBtn.Text=string.upper(nextMode)if InfiniteJump.enabled then InfiniteJump.stop();InfiniteJump.start()end pcall(saveAllSettings,true)end)end local combatPage=contentPages["Custom"]mkSect(combatPage,"Defense")setAntiBatVisual=mkToggle(combatPage,"Anti Bat",function(on)if on then startAntiBat()else stopAntiBat()end end)setAntiFlingVisual=mkToggle(combatPage,"Anti Fling",function(on)antiFlingEnabled=on if on then startAntiFling()else stopAntiFling()end saveAllSettings()end)if setAntiFlingVisual then setAntiFlingVisual(antiFlingEnabled)end mkSect(combatPage,"Anti Ragdoll")do local row=mkRow(combatPage,46)mkLabel(row,"Anti Ragdoll")local modes={"off","v1","v2"}local label=mkSelector(row,antiRagdollMode:upper(),modes,function(direction,update)local index=antiRagdollMode=="v1"and 2 or(antiRagdollMode=="v2"and 3 or 1)index=(index-1+direction)%#modes+1 setAntiRagdollMode(modes[index])update(antiRagdollMode:upper())end)_G.updateAntiRagdollUI=function(mode)label.Text=mode:upper()end setAntiRagVisual=function(on)if not on then setAntiRagdollMode("off")end end end setAntiDieVisual=mkToggle(combatPage,"Anti Die",function(on)antiDieEnabled=on if on then AntiDieModule.start()else AntiDieModule.stop()end saveAllSettings()end)if setAntiDieVisual then setAntiDieVisual(antiDieEnabled)end setUnwalkVisual=mkToggle(combatPage,"Unwalk",function(on)unwalkEnabled=on if on then startUnwalk()else stopUnwalk()end end)mkSect(combatPage,"Attack")MVPCombat.bypassSetVisual=mkToggle(combatPage,"Bat Bypass",function(on)if on then startBatBypass()else stopBatBypass()end MVPCombat.refresh()pcall(saveAllSettings,true)end)do local speedRow=mkRow(combatPage,46)mkLabel(speedRow,"Bat Speed")batBypassSpeedBox=mkBox(speedRow,tostring(math.floor(tonumber(BAT_BYPASS_SPEED)or 58)),64,76,function(value)BAT_BYPASS_SPEED=_clamp(math.floor(value+0.5),1,200)MVPCombat.syncSpeeds()end)local laggerRow=mkRow(combatPage,46)mkLabel(laggerRow,"Bat Lagger")batBypassLaggerBox=mkBox(laggerRow,tostring(math.floor(tonumber(BAT_BYPASS_LAGGER_SPEED)or 40)),64,76,function(value)BAT_BYPASS_LAGGER_SPEED=_clamp(math.floor(value+0.5),1,200)MVPCombat.syncSpeeds()end)local bindRow=mkRow(combatPage,46)mkLabel(bindRow,"Bat Bypass Bind")mkKeyButton(bindRow,KB.BatBypass)end MVPUI.batV3.setVisual=mkToggle(combatPage,"Bat V3",function(on)
if on then
if not MVPUI.batV3.start()then error("Bat V3 no pudo iniciar")end
else
MVPUI.batV3.stop()
end
end)
do local bindRowV3=mkRow(combatPage,46)mkLabel(bindRowV3,"Bat V3 Bind")mkKeyButton(bindRowV3,KB.BatV3)end
autoSwingSetVisual=mkToggle(combatPage,"Auto Swing",function(on)autoSwingEnabled=on if State then State.autoSwing=on end saveAllSettings()end)mirrorTPSetVisual=mkToggle(combatPage,"Mirror TP",function(on)mirrorTPEnabled=on if State then State.mirrorTP=on end saveAllSettings()end)mkSect(combatPage,"Targeting")bodyLockSetVisual=mkToggle(combatPage,"Lock Enemy",function(on)bodyLockEnabled=on if on then if _blSuppressCount==0 then startBodyLock()end else stopBodyLock()end end)do local row=mkRow(combatPage,42)mkLabel(row,"Lock Enemy Range")bodyLockRangeBox=mkBox(row,bodyLockRange,50,56,function(v)if v and v>0 then bodyLockRange=_clamp(_floor(v),5,200)if bodyLockRangeBox then bodyLockRangeBox.Text=tostring(bodyLockRange)end end end)end mkSect(combatPage,"Counters")setBatCounterVisual=mkToggle(combatPage,"Bat Counter",function(on)batCounterEnabled=on if on then startBatCounter()else stopBatCounter()end end)setMedusaVisual=mkToggle(combatPage,"Medusa Counter",function(on)medusaCounterEnabled=on if on then if LP.Character then setupMedusaCounter(LP.Character)else stopMedusaCounter()end else stopMedusaCounter()end if setMedusaVisual then setMedusaVisual(on)end end)mkSect(combatPage,"Drop")dropBrainrotSetVisual=mkToggle(combatPage,"Drop Brainrot",function(on)if on then executeDropWithToggle(function(v)dropBrainrotSetVisual(v)if mobSetDropBR then mobSetDropBR(v)end end)end end)setDropVisual=dropBrainrotSetVisual do local row=mkRow(combatPage,42)mkLabel(row,"Drop Mode")dropModeBtnRef=mkSelector(row,dropMode==1 and"Fling"or"Jump Drop",{"Fling","Jump Drop"},function(dir,update)if dropActive then stopDropBrainrot()end dropMode=dropMode==1 and 2 or 1 update(dropMode==1 and"Fling"or"Jump Drop")end)end local visualPage=contentPages["Visual"]mkSect(visualPage,"Interface")do local row=mkRow(visualPage,42)mkLabel(row,"Backgrounds")local options={"None"}for i=1,#backgroundImages do table.insert(options,"Background "..i)end local function currentOptionIndex()if backgroundMode=="None"then return 1 end local n=tonumber(string.match(backgroundMode,"^Background%s+(%d+)$"))or 1 return _clamp(n+1,1,#options)end backgroundSelectorLabel=mkSelector(row,backgroundMode,options,function(direction,updateLabel)options={"None"}for i=1,#backgroundImages do options[#options+1]="Background "..i end local idx=currentOptionIndex()+direction if idx<1 then idx=#options end if idx>#options then idx=1 end applyBackgroundMode(options[idx])updateLabel(backgroundMode)pcall(saveAllSettings,true)end)applyBackgroundMode(backgroundMode)end setLockUIVisual=mkToggle(visualPage,"Lock GUI",function(on)toggleLockUI(on)end)setHideButtonsVisual=mkToggle(visualPage,"Hide Button",function(on)toggleHideButtons(on)end)if setHideButtonsVisual then setHideButtonsVisual(hideButtonsEnabled)end mkSect(visualPage,"Floating Buttons")MVPUI.lockButtonsSetter=mkToggle(visualPage,"Lock Mobile Buttons",function(on)mobileButtonsLocked=on end)MVPUI.buttonsBgSetter=mkToggle(visualPage,"Buttons Use Menu Background",function(on)buttonsBackgroundEnabled=on if MobilePanel then applyButtonsBackground(MobilePanel)end pcall(saveAllSettings,true)end)do
local shapes=MVPUI.shapes
local holder=mkRow(visualPage,188)
local ttl=mkLabel(holder,"Button Shape")
ttl.Position=UDim2.fromOffset(14,9)
ttl.Size=UDim2.new(1,-28,0,20)
ttl.TextSize=12
ttl.Font=Enum.Font.GothamBold
local host=MVPUI.new("Frame",holder,{Name="ShapeGrid",Position=UDim2.fromOffset(10,36),Size=UDim2.new(1,-20,1,-44),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=10})
local grid=Instance.new("UIGridLayout")
grid.CellSize=UDim2.new(0.25,-6,0,68)
grid.CellPadding=UDim2.fromOffset(8,8)
grid.SortOrder=Enum.SortOrder.LayoutOrder
grid.HorizontalAlignment=Enum.HorizontalAlignment.Center
grid.Parent=host
local cards={}
local function refresh()
local cur=math.floor(tonumber(mobileButtonStyle)or 1)
for i,c in ipairs(cards)do
if c.card.Parent then
local on=i==cur
c.stroke.Color=on and T.accent or T.line
c.stroke.Transparency=on and 0.05 or 0.8
c.stroke.Thickness=on and 1.8 or 1
c.prev.BackgroundColor3=on and Color3.new(1,1,1)or T.muted
c.glow.Visible=on
c.glow.BackgroundColor3=T.accent
c.name.TextColor3=on and T.text or T.muted
c.card.BackgroundColor3=on and T.accent or Color3.fromRGB(14,20,32)
c.card.BackgroundTransparency=on and 0.86 or 0.2
end
end
end
MVPUI.refreshShapeCards=refresh
for i,sp in ipairs(shapes)do
local card=MVPUI.new("TextButton",host,{Name="Shape"..i,BackgroundColor3=Color3.fromRGB(14,20,32),BackgroundTransparency=0.2,BorderSizePixel=0,Text="",AutoButtonColor=false,LayoutOrder=i,ZIndex=11})
MVPUI.round(card,12)
local st=MVPUI.stroke(card,T.line,0.8,1)
local pw=math.clamp(math.floor(sp.w*0.4),16,40)
local ph=math.clamp(math.floor(sp.h*0.4),16,30)
if sp.rot then pw=22 ph=22 end
local rad=math.min(math.floor(sp.r*0.4),math.floor(math.min(pw,ph)/2))
local glow=MVPUI.new("Frame",card,{Name="PreviewGlow",AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0,24),Size=UDim2.fromOffset(pw+12,ph+12),BackgroundColor3=T.accent,BackgroundTransparency=0.8,BorderSizePixel=0,Rotation=sp.rot or 0,Visible=false,Active=false,ZIndex=12})
MVPUI.round(glow,rad+6)
local prev=MVPUI.new("Frame",card,{Name="Preview",AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0,24),Size=UDim2.fromOffset(pw,ph),BackgroundColor3=T.muted,BorderSizePixel=0,Rotation=sp.rot or 0,Active=false,ZIndex=13})
MVPUI.round(prev,rad)
local nm=MVPUI.text(card,sp.name,UDim2.new(0,0,1,-20),UDim2.new(1,0,0,16),9,T.muted,13)
nm.Font=Enum.Font.GothamBold
nm.TextXAlignment=Enum.TextXAlignment.Center
card.Activated:Connect(function()
mobileButtonStyle=i
MVPUI.activeInput=nil
_isDraggingButton=false
refresh()
pcall(applyMobileButtonStyle)
pcall(saveAllSettings)
end)
cards[i]={card=card,stroke=st,prev=prev,name=nm,glow=glow}
end
T.bind(function()
if not holder.Parent then return false end
refresh()
end)
end
mkSect(visualPage,"Display")MVPUI.effectsSetter=mkToggle(visualPage,"UI Effects",function(on)MVPUI.effects=on end)do local row=mkRow(visualPage,42)mkLabel(row,"UI Scale")uiScaleBox=mkBox(row,uiScaleValue,50,56,function(v)local n=_clamp(_floor(v+0.5),50,150)uiScaleValue=n if MVPUI.fit then MVPUI.fit()end if pbScale then pbScale.Scale=n/100 end end)end do local row=mkRow(visualPage,42)mkLabel(row,"Button Scale")local box=mkBox(row,_floor(floatingButtonScale*100),50,56,function(v)local val=_clamp(v,50,200)floatingButtonScale=val/100 applyFloatingButtonScale()saveAllSettings()end)end mkSect(visualPage,"Character")do local row=mkRow(visualPage,42)mkLabel(row,"Anim Pack")local currentIndex=1 for i,entry in ipairs(ANIM_PACK_ORDER)do if entry[2]==currentAnimPack then currentIndex=i;break end end local container=Instance.new("Frame",row)container.Size=UDim2.new(0,160,1,0)container.Position=UDim2.new(1,-168,0,0)container.BackgroundTransparency=1 container.ZIndex=8 local leftBtn=Instance.new("TextButton",container)leftBtn.Size=UDim2.new(0,28,0,26)leftBtn.Position=UDim2.new(0,0,0.5,-13)leftBtn.BackgroundColor3=INP leftBtn.BackgroundTransparency=0.10 leftBtn.BorderSizePixel=0 leftBtn.Text="<"leftBtn.TextColor3=WHITE leftBtn.Font=Enum.Font.GothamBold leftBtn.TextSize=13 leftBtn.AutoButtonColor=false leftBtn.ZIndex=9 Instance.new("UICorner",leftBtn).CornerRadius=UDim.new(0,6)animSelectorLabel=Instance.new("TextLabel",container)animSelectorLabel.Size=UDim2.new(0,80,0,26)animSelectorLabel.Position=UDim2.new(0.5,-40,0.5,-13)animSelectorLabel.BackgroundTransparency=1 animSelectorLabel.Text=ANIM_PACK_ORDER[currentIndex][2]animSelectorLabel.TextColor3=WHITE animSelectorLabel.Font=Enum.Font.GothamBold animSelectorLabel.TextSize=12 animSelectorLabel.TextXAlignment=Enum.TextXAlignment.Center animSelectorLabel.ZIndex=9 local rightBtn=Instance.new("TextButton",container)rightBtn.Size=UDim2.new(0,28,0,26)rightBtn.Position=UDim2.new(1,-28,0.5,-13)rightBtn.BackgroundColor3=INP rightBtn.BackgroundTransparency=0.10 rightBtn.BorderSizePixel=0 rightBtn.Text=">"rightBtn.TextColor3=WHITE rightBtn.Font=Enum.Font.GothamBold rightBtn.TextSize=13 rightBtn.AutoButtonColor=false rightBtn.ZIndex=9 Instance.new("UICorner",rightBtn).CornerRadius=UDim.new(0,6)MVPUI.skin.arrows(container,leftBtn,rightBtn)local function updateAnimSelector(direction)local idx=1 for i,entry in ipairs(ANIM_PACK_ORDER)do if entry[2]==currentAnimPack then idx=i;break end end local newIdx=idx+direction if newIdx<1 then newIdx=#ANIM_PACK_ORDER end if newIdx>#ANIM_PACK_ORDER then newIdx=1 end local packName=ANIM_PACK_ORDER[newIdx][2]if packName=="Off"then stopAnimPack()else startAnimPack(packName)end end leftBtn.MouseButton1Click:Connect(function()updateAnimSelector(-1)end)rightBtn.MouseButton1Click:Connect(function()updateAnimSelector(1)end)end do local row=mkRow(visualPage,42)mkLabel(row,"Outfit")local container=Instance.new("Frame",row)container.Size=UDim2.new(0,160,1,0)container.Position=UDim2.new(1,-168,0,0)container.BackgroundTransparency=1 container.ZIndex=8 local leftBtn=Instance.new("TextButton",container)leftBtn.Size=UDim2.new(0,28,0,26)leftBtn.Position=UDim2.new(0,0,0.5,-13)leftBtn.BackgroundColor3=INP leftBtn.BackgroundTransparency=0.10 leftBtn.BorderSizePixel=0 leftBtn.Text="<"leftBtn.TextColor3=WHITE leftBtn.Font=Enum.Font.GothamBold leftBtn.TextSize=13 leftBtn.AutoButtonColor=false leftBtn.ZIndex=9 Instance.new("UICorner",leftBtn).CornerRadius=UDim.new(0,6)outfitSelectorLabel=Instance.new("TextLabel",container)outfitSelectorLabel.Size=UDim2.new(0,80,0,26)outfitSelectorLabel.Position=UDim2.new(0.5,-40,0.5,-13)outfitSelectorLabel.BackgroundTransparency=1 outfitSelectorLabel.Text=OUTFITS[currentOutfitIndex].label outfitSelectorLabel.TextColor3=WHITE outfitSelectorLabel.Font=Enum.Font.GothamBold outfitSelectorLabel.TextSize=12 outfitSelectorLabel.TextXAlignment=Enum.TextXAlignment.Center outfitSelectorLabel.ZIndex=9 local rightBtn=Instance.new("TextButton",container)rightBtn.Size=UDim2.new(0,28,0,26)rightBtn.Position=UDim2.new(1,-28,0.5,-13)rightBtn.BackgroundColor3=INP rightBtn.BackgroundTransparency=0.10 rightBtn.BorderSizePixel=0 rightBtn.Text=">"rightBtn.TextColor3=WHITE rightBtn.Font=Enum.Font.GothamBold rightBtn.TextSize=13 rightBtn.AutoButtonColor=false rightBtn.ZIndex=9 Instance.new("UICorner",rightBtn).CornerRadius=UDim.new(0,6)MVPUI.skin.arrows(container,leftBtn,rightBtn)local function updateOutfit(direction)pcall(VX7A.stop)local newIdx=currentOutfitIndex+direction if newIdx<1 then newIdx=#OUTFITS end if newIdx>#OUTFITS then newIdx=1 end currentOutfitIndex=newIdx pcall(function()applyOutfitByIndex(currentOutfitIndex)end)if outfitSelectorLabel then outfitSelectorLabel.Text=OUTFITS[currentOutfitIndex].label end saveAllSettings()end leftBtn.MouseButton1Click:Connect(function()updateOutfit(-1)end)rightBtn.MouseButton1Click:Connect(function()updateOutfit(1)end)end do local row=mkRow(visualPage,42)mkLabel(row,"Best Avatars")local container=Instance.new("Frame",row)container.Size=UDim2.new(0,160,1,0)container.Position=UDim2.new(1,-168,0,0)container.BackgroundTransparency=1 container.ZIndex=8 local leftBtn=Instance.new("TextButton",container)leftBtn.Size=UDim2.new(0,28,0,26)leftBtn.Position=UDim2.new(0,0,0.5,-13)leftBtn.BackgroundColor3=INP leftBtn.BackgroundTransparency=0.10 leftBtn.BorderSizePixel=0 leftBtn.Text="<"leftBtn.TextColor3=WHITE leftBtn.Font=Enum.Font.GothamBold leftBtn.TextSize=13 leftBtn.AutoButtonColor=false leftBtn.ZIndex=9 Instance.new("UICorner",leftBtn).CornerRadius=UDim.new(0,6)VX7A.label=Instance.new("TextLabel",container)VX7A.label.Size=UDim2.new(0,80,0,26)VX7A.label.Position=UDim2.new(0.5,-40,0.5,-13)VX7A.label.BackgroundTransparency=1 VX7A.label.Text=VX7A.labels[VX7A.index+1]or"OFF"VX7A.label.TextColor3=WHITE VX7A.label.Font=Enum.Font.GothamBold VX7A.label.TextSize=12 VX7A.label.TextXAlignment=Enum.TextXAlignment.Center VX7A.label.ZIndex=9 local rightBtn=Instance.new("TextButton",container)rightBtn.Size=UDim2.new(0,28,0,26)rightBtn.Position=UDim2.new(1,-28,0.5,-13)rightBtn.BackgroundColor3=INP rightBtn.BackgroundTransparency=0.10 rightBtn.BorderSizePixel=0 rightBtn.Text=">"rightBtn.TextColor3=WHITE rightBtn.Font=Enum.Font.GothamBold rightBtn.TextSize=13 rightBtn.AutoButtonColor=false rightBtn.ZIndex=9 Instance.new("UICorner",rightBtn).CornerRadius=UDim.new(0,6)MVPUI.skin.arrows(container,leftBtn,rightBtn)local function stepVX7Avatar(direction)local pos=VX7A.index+1+direction if pos<1 then pos=#VX7A.labels end if pos>#VX7A.labels then pos=1 end VX7A.apply(pos-1)task.defer(function()pcall(saveAllSettings)end)end leftBtn.MouseButton1Click:Connect(function()stepVX7Avatar(-1)end)rightBtn.MouseButton1Click:Connect(function()stepVX7Avatar(1)end)end do local row=mkRow(visualPage,42)mkLabel(row,"Bat Skin")local function getOpts()return BAT_SKIN_OPTIONS or{"None","Katana Blue","Katana Red","Katana Rainbow",}end local function currentIdx()local opts=getOpts()for i,v in ipairs(opts)do if v==(batSkinMode or"None")then return i end end return 1 end batSkinSelectorLabel=mkSelector(row,batSkinMode or"None",getOpts(),function(direction,updateLabel)local opts=getOpts()local idx=currentIdx()+direction if idx<1 then idx=#opts end if idx>#opts then idx=1 end local name=opts[idx]if type(applyBatSkinMode)=="function"then applyBatSkinMode(name)else batSkinMode=name end updateLabel(batSkinMode or name)pcall(saveAllSettings,true)end)end mkSect(visualPage,"Effects")setVividVisual=mkToggle(visualPage,"Vivid Graphics",function(on)toggleVividGraphics(on)if setVividVisual then setVividVisual(on)end end)if setVividVisual then setVividVisual(vividGraphicsEnabled)end do local row=mkRow(visualPage,42)mkLabel(row,"Stretch Rez")local stretchPill,stretchDot=mkPill(row,48)local stretchOn=false local function setStretch(s)stretchOn=s animPill(stretchPill,stretchDot,s)if s then enableStretch()else disableStretch()end stretchEnabled=s end local stretchClk=Instance.new("TextButton",stretchPill)stretchClk.Size=UDim2.new(1,0,1,0)stretchClk.BackgroundTransparency=1 stretchClk.Text=""stretchClk.AutoButtonColor=false stretchClk.ZIndex=10 stretchClk.MouseButton1Click:Connect(function()setStretch(not stretchOn)end)_G.stretchToggleSetter=setStretch end setAntiLagVisual=mkToggle(visualPage,"Anti Lag",function(on)if on then enableAntiLag()else disableAntiLag()end antiLagEnabled=on==true pcall(saveAllSettings,true)end)do local row=mkRow(visualPage,42)mkLabel(row,"Sky Theme")local container=Instance.new("Frame",row)container.Size=UDim2.new(0,160,1,0)container.Position=UDim2.new(1,-168,0,0)container.BackgroundTransparency=1 container.ZIndex=8 local leftBtn=Instance.new("TextButton",container)leftBtn.Size=UDim2.new(0,28,0,26)leftBtn.Position=UDim2.new(0,0,0.5,-13)leftBtn.BackgroundColor3=INP leftBtn.BackgroundTransparency=0.10 leftBtn.BorderSizePixel=0 leftBtn.Text="<"leftBtn.TextColor3=WHITE leftBtn.Font=Enum.Font.GothamBold leftBtn.TextSize=13 leftBtn.AutoButtonColor=false leftBtn.ZIndex=9 Instance.new("UICorner",leftBtn).CornerRadius=UDim.new(0,6)skySelectorLabel=Instance.new("TextLabel",container)skySelectorLabel.Size=UDim2.new(0,96,0,26)skySelectorLabel.Position=UDim2.new(0.5,-48,0.5,-13)skySelectorLabel.BackgroundTransparency=1 skySelectorLabel.Text=skyTheme skySelectorLabel.TextColor3=WHITE skySelectorLabel.Font=Enum.Font.GothamBold skySelectorLabel.TextSize=11 skySelectorLabel.TextXAlignment=Enum.TextXAlignment.Center skySelectorLabel.ZIndex=9 local rightBtn=Instance.new("TextButton",container)rightBtn.Size=UDim2.new(0,28,0,26)rightBtn.Position=UDim2.new(1,-28,0.5,-13)rightBtn.BackgroundColor3=INP rightBtn.BackgroundTransparency=0.10 rightBtn.BorderSizePixel=0 rightBtn.Text=">"rightBtn.TextColor3=WHITE rightBtn.Font=Enum.Font.GothamBold rightBtn.TextSize=13 rightBtn.AutoButtonColor=false rightBtn.ZIndex=9 Instance.new("UICorner",rightBtn).CornerRadius=UDim.new(0,6)MVPUI.skin.arrows(container,leftBtn,rightBtn)local function updateSkySelector(direction)local idx=1 for i,name in ipairs(SKY_PRESETS_LIST)do if name==skyTheme then idx=i;break end end local newIdx=idx+direction if newIdx<1 then newIdx=#SKY_PRESETS_LIST end if newIdx>#SKY_PRESETS_LIST then newIdx=1 end local name=SKY_PRESETS_LIST[newIdx]skyTheme=name pcall(applyCustomSky,name)if skySelectorLabel then skySelectorLabel.Text=name end pcall(saveAllSettings,true)end leftBtn.MouseButton1Click:Connect(function()updateSkySelector(-1)end)rightBtn.MouseButton1Click:Connect(function()updateSkySelector(1)end)end mkSect(visualPage,"Overlays")setESPVIsual=mkToggle(visualPage,"Player ESP",function(on)toggleESP(on)end)setESPLineVisual=mkToggle(visualPage,"ESP Line",function(on)if on then startESPLine()else stopESPLine()end end)mkSect(visualPage,"X-Ray")mkToggle(visualPage,"X-Ray Held",function(on)toggleXRayHeld(on)end)mkToggle(visualPage,"X-Ray Base",function(on)toggleXRayBase(on)end)local configPage=contentPages["Settings"]mkSect(configPage,"Automation")local mkToggleOrange=mkToggle setInstaGrab=mkToggleOrange(configPage,"Auto Steal",function(on)CONFIG.AUTO_STEAL_ENABLED=on==true if on then pcall(startAutoSteal)else stopAutoSteal()end updateProgressBarVisibility()pcall(saveAllSettings,true)end)do local row=mkRow(configPage,42)mkLabel(row,"Steal Radius")radInput=mkBox(row,CONFIG.STEAL_RANGE,50,56,function(v)if v and v>=5 and v<=300 then CONFIG.STEAL_RANGE=_clamp(_floor(v+0.5),5,300)Steal.StealRadius=CONFIG.STEAL_RANGE radInput.Text=tostring(CONFIG.STEAL_RANGE)saveAllSettings(true)end end)end mkSect(configPage,"Management")do local row=mkRow(configPage,44)row.Size=UDim2.new(1,0,0,44)local saveBtn=Instance.new("TextButton",row)saveBtn.Size=UDim2.new(1,-12,0.8,0)saveBtn.Position=UDim2.new(0,6,0.1,0)saveBtn.BackgroundColor3=MVPUI.theme.btn saveBtn.BorderSizePixel=0 saveBtn.Text="SAVE CONFIG"saveBtn.TextColor3=MVPUI.theme.soft saveBtn.Font=Enum.Font.GothamBold saveBtn.TextSize=13 saveBtn.AutoButtonColor=false saveBtn.ZIndex=8 Instance.new("UICorner",saveBtn).CornerRadius=UDim.new(0,6)local saveStroke=Instance.new("UIStroke",saveBtn)saveStroke.Color=MVPUI.theme.accent saveStroke.Thickness=1.5 saveStroke.Transparency=0.4 MVPUI.skin.mgmt(saveBtn)saveBtn.MouseEnter:Connect(function()TS:Create(saveBtn,TweenInfo.new(0.15),{BackgroundColor3=MVPUI.theme.hover }):Play()TS:Create(saveBtn,TweenInfo.new(0.15),{TextColor3=Color3.fromRGB(255,255,255)}):Play()end)saveBtn.MouseLeave:Connect(function()TS:Create(saveBtn,TweenInfo.new(0.15),{BackgroundColor3=MVPUI.theme.btn }):Play()TS:Create(saveBtn,TweenInfo.new(0.15),{TextColor3=MVPUI.theme.soft }):Play()end)saveBtn.MouseButton1Click:Connect(function()local ok=saveAllSettings(true)saveBtn.Text=ok and"SAVED"or"ERROR"task.delay(1.2,function()if saveBtn and saveBtn.Parent then saveBtn.Text="SAVE CONFIG"end end)end)end do local row=mkRow(configPage,44)row.Size=UDim2.new(1,0,0,44)local resetPosBtn=Instance.new("TextButton",row)resetPosBtn.Size=UDim2.new(1,-12,0.8,0)resetPosBtn.Position=UDim2.new(0,6,0.1,0)resetPosBtn.BackgroundColor3=MVPUI.theme.btn resetPosBtn.BorderSizePixel=0 resetPosBtn.Text="RESET POSITIONS"resetPosBtn.TextColor3=MVPUI.theme.soft resetPosBtn.Font=Enum.Font.GothamBold resetPosBtn.TextSize=13 resetPosBtn.AutoButtonColor=false resetPosBtn.ZIndex=8 Instance.new("UICorner",resetPosBtn).CornerRadius=UDim.new(0,6)local resetStroke=Instance.new("UIStroke",resetPosBtn)resetStroke.Color=MVPUI.theme.accent resetStroke.Thickness=1.5 resetStroke.Transparency=0.4 MVPUI.skin.mgmt(resetPosBtn)resetPosBtn.MouseEnter:Connect(function()TS:Create(resetPosBtn,TweenInfo.new(0.15),{BackgroundColor3=MVPUI.theme.hover }):Play()TS:Create(resetPosBtn,TweenInfo.new(0.15),{TextColor3=Color3.fromRGB(255,255,255)}):Play()end)resetPosBtn.MouseLeave:Connect(function()TS:Create(resetPosBtn,TweenInfo.new(0.15),{BackgroundColor3=MVPUI.theme.btn }):Play()TS:Create(resetPosBtn,TweenInfo.new(0.15),{TextColor3=MVPUI.theme.soft }):Play()end)local resetDebounce=false resetPosBtn.MouseButton1Click:Connect(function()if resetDebounce then return end resetDebounce=true resetFloatingPositions()resetPosBtn.Text="RESET"task.delay(1.2,function()if resetPosBtn and resetPosBtn.Parent then resetPosBtn.Text="RESET POSITIONS"resetDebounce=false end end)end)end do local row=mkRow(configPage,44)row.Size=UDim2.new(1,0,0,44)local delBtn=Instance.new("TextButton",row)delBtn.Size=UDim2.new(1,-12,0.8,0)delBtn.Position=UDim2.new(0,6,0.1,0)delBtn.BackgroundColor3=MVPUI.theme.btn delBtn.BorderSizePixel=0 delBtn.Text="RESET ALL SETTINGS"delBtn.TextColor3=Color3.fromRGB(255,112,130)delBtn.Font=Enum.Font.GothamBold delBtn.TextSize=13 delBtn.AutoButtonColor=false delBtn.ZIndex=8 Instance.new("UICorner",delBtn).CornerRadius=UDim.new(0,6)local delStroke=Instance.new("UIStroke",delBtn)delStroke.Color=Color3.fromRGB(255,96,118)delStroke.Thickness=1.5 delStroke.Transparency=0.4 MVPUI.skin.mgmt(delBtn,true)delBtn.MouseEnter:Connect(function()TS:Create(delBtn,TweenInfo.new(0.15),{BackgroundColor3=Color3.fromRGB(200,50,70)}):Play()TS:Create(delBtn,TweenInfo.new(0.15),{TextColor3=Color3.fromRGB(255,255,255)}):Play()end)delBtn.MouseLeave:Connect(function()TS:Create(delBtn,TweenInfo.new(0.15),{BackgroundColor3=MVPUI.theme.btn }):Play()TS:Create(delBtn,TweenInfo.new(0.15),{TextColor3=Color3.fromRGB(255,112,130)}):Play()end)local deleteState=0 local originalDeleteText="RESET ALL SETTINGS"local delDebounce=false delBtn.MouseButton1Click:Connect(function()if delDebounce then return end if deleteState==0 then deleteState=1 delBtn.Text="CONFIRM?"delBtn.BackgroundColor3=Color3.fromRGB(255,220,220)delBtn.TextColor3=Color3.fromRGB(160,0,0)task.delay(2,function()if delBtn and delBtn.Parent and deleteState==1 then deleteState=0 delBtn.Text=originalDeleteText delBtn.BackgroundColor3=MVPUI.theme.btn delBtn.TextColor3=Color3.fromRGB(255,112,130)end end)elseif deleteState==1 then delDebounce=true local invoked,success=pcall(resetToFactoryDefaults)success=invoked and success delBtn.Text=success and"SETTINGS RESET"or"ERROR"delBtn.BackgroundColor3=MVPUI.theme.btn delBtn.TextColor3=Color3.fromRGB(255,112,130)deleteState=0 task.delay(1.5,function()if delBtn and delBtn.Parent then delBtn.Text=originalDeleteText delBtn.BackgroundColor3=MVPUI.theme.btn delBtn.TextColor3=Color3.fromRGB(255,112,130)delDebounce=false end end)end end)end local keyPage=contentPages["Keybinds"]mkSect(keyPage,"Movement")addKeybindRow(keyPage,"Carry Mode",KB.CarryToggle)addKeybindRow(keyPage,"Lagger Mode",KB.LaggerMode)addKeybindRow(keyPage,"Auto Left",KB.AutoLeft)addKeybindRow(keyPage,"Auto Right",KB.AutoRight)addKeybindRow(keyPage,"TP Down",KB.TPFloor)addKeybindRow(keyPage,"Speed V1/V2",KB.SpeedMode)mkSect(keyPage,"Combat")addKeybindRow(keyPage,"Bat Bypass",KB.BatBypass)addKeybindRow(keyPage,"Bat V3",KB.BatV3)addKeybindRow(keyPage,"Insta Reset",KB.InstaReset)addKeybindRow(keyPage,"Drop Brainrot",KB.DropBrainrot)mkSect(keyPage,"Interface")addKeybindRow(keyPage,"Hide GUI",KB.GuiHide)local spacer=Instance.new("Frame",keyPage)spacer.Size=UDim2.new(1,0,0,16)spacer.BackgroundTransparency=1 spacer.LayoutOrder=getNextOrder(keyPage)spacer.ZIndex=7 pbFrame=MVPUI.new("Frame",gui,{Name="MVPHubAutoStealHud",Size=UDim2.fromOffset(340,44),Position=UDim2.new(.5,-170,1,-96),BackgroundColor3=Color3.fromRGB(10,8,12),BorderSizePixel=0,Active=true,Visible=CONFIG.AUTO_STEAL_ENABLED==true,ZIndex=50,ClipsDescendants=true})MVPUI.round(pbFrame,22)
pcall(function()
local pbShadow=MVPUI.new("Frame",gui,{Name="MVPHubAutoStealHudShadow",Size=UDim2.fromOffset(348,50),Position=UDim2.new(.5,-174,1,-92),BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=0.55,BorderSizePixel=0,ZIndex=49,Active=false})
MVPUI.round(pbShadow,24)
end)
local hudStroke=MVPUI.stroke(pbFrame,Color3.fromRGB(220,30,40),.18,1.6)hudStroke.Name="OuterStroke"
local track=MVPUI.new("Frame",pbFrame,{Name="StealProgressTrack",Size=UDim2.fromOffset(188,32),Position=UDim2.fromOffset(6,6),BackgroundColor3=Color3.fromRGB(8,8,10),BorderSizePixel=0,ClipsDescendants=true,ZIndex=52})MVPUI.round(track,16)local trackGradient=MVPUI.new("UIGradient",track,{Rotation=90,Color=ColorSequence.new(Color3.fromRGB(30,30,30),Color3.fromRGB(14,14,14))})local trackStroke=MVPUI.stroke(track,getThemeColor(),.60,1)trackStroke.Name="TrackStroke"progressFill=MVPUI.new("Frame",track,{Name="StealProgressFill",Size=UDim2.new(stealHud.value,0,1,0),Position=UDim2.fromOffset(0,0),BackgroundColor3=Color3.fromRGB(220,30,40),BorderSizePixel=0,ZIndex=53})MVPUI.round(progressFill,16)local progressGradient=MVPUI.new("UIGradient",progressFill,{Rotation=90,Color=ColorSequence.new(getThemeColor(),getThemeColor():Lerp(Color3.new(0,0,0),.35))})local stealLabel=MVPUI.text(track,"STEAL",UDim2.fromOffset(8,0),UDim2.fromOffset(42,30),11,Color3.fromRGB(255,255,255),55)stealLabel.Name="AutoStealLabel"stealLabel.Font=Enum.Font.GothamBlack stealLabel.TextXAlignment=Enum.TextXAlignment.Left stealLabel.TextYAlignment=Enum.TextYAlignment.Center progressPct=MVPUI.text(track,"0%",UDim2.new(1,-50,0,0),UDim2.fromOffset(45,30),10,Color3.fromRGB(230,230,230),55)progressPct.Name="StealProgressPercent"progressPct.Font=Enum.Font.GothamBold progressPct.TextXAlignment=Enum.TextXAlignment.Right progressPct.TextYAlignment=Enum.TextYAlignment.Center local divider=MVPUI.new("Frame",pbFrame,{Name="StealStatusSeparator",Size=UDim2.fromOffset(1,38),Position=UDim2.fromOffset(184,0),BackgroundColor3=getThemeColor(),BackgroundTransparency=.50,BorderSizePixel=0,ZIndex=53})local statusLabel=MVPUI.text(pbFrame,"-- · --",UDim2.fromOffset(188,0),UDim2.fromOffset(130,38),9,Color3.fromRGB(190,190,190),54)statusLabel.Name="StealStatusText"statusLabel.Font=Enum.Font.GothamBold statusLabel.TextXAlignment=Enum.TextXAlignment.Center statusLabel.TextYAlignment=Enum.TextYAlignment.Center stealHud.performance=statusLabel progressStatus=nil updateStealProgress(stealHud.value,stealHud.state)drag(pbFrame)MVPUI.fit()do local viewConnection local function followCamera()if viewConnection then viewConnection:Disconnect()end local cam=Workspace.CurrentCamera if cam then viewConnection=cam:GetPropertyChangedSignal("ViewportSize"):Connect(MVPUI.fit)end MVPUI.fit()end local cameraConnection=Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(followCamera)followCamera()gui.Destroying:Connect(function()cameraConnection:Disconnect()if viewConnection then viewConnection:Disconnect()end end)end MVPCombat.guiConnection=gui.Destroying:Connect(function()MVPCombat.cleanup()end)MVPUI.effectsLoop(gui)task.spawn(function()pcall(function()game:GetService("ContentProvider"):PreloadAsync({bg})end)end)end do local function fixRowOverlaps()
local TextService=game:GetService("TextService")
if not main then return end
local _guiW=(main and main.Size.X.Offset>0 and main.Size.X.Offset)or MVPUI.width or 350
local rowW=_guiW-24-7
local _tc=main:FindFirstChild("Content")
local contentPages=_tc and _tc:GetChildren()or{}
for _,page in pairs(contentPages)do
for _,row in ipairs(page:GetDescendants())do
if row.Name=="Control"and row:IsA("Frame")then
local label=nil
local minLeft=nil
for _,c in ipairs(row:GetChildren())do
if c:IsA("TextLabel")and c.Position.X.Scale==0 and c.Position.X.Offset==14 then
label=c
elseif c:IsA("GuiObject")and c.Name~="ToggleHit"then
local sx=c.Size.X.Scale*rowW+c.Size.X.Offset
local px=c.Position.X.Scale*rowW+c.Position.X.Offset-c.AnchorPoint.X*sx
if px>rowW*0.3 and c.Visible then
if not minLeft or px<minLeft then minLeft=px end
end
end
end
if label and minLeft then
local width=math.max(40,minLeft-14-10)
label.Size=UDim2.new(0,width,1,0)
label.TextWrapped=true
label.TextTruncate=Enum.TextTruncate.AtEnd
label.TextXAlignment=Enum.TextXAlignment.Left
local rowH=row.Size.Y.Offset
local size=label.TextSize
while size>8 do
local okT,bounds=pcall(function()return TextService:GetTextSize(label.Text,size,label.Font,Vector2.new(width,1000))end)
if not okT or bounds.Y<=rowH-12 then break end
size=size-1
end
label.TextSize=size
end
end
end
end
end
MVPUI.fixRowOverlaps=fixRowOverlaps
end function createMobilePanel()
-- evita duplicados al recrear / reejecutar
pcall(function()
 local parents={}
 pcall(function() parents[#parents+1]=game:GetService("CoreGui") end)
 pcall(function() if LP then parents[#parents+1]=LP:FindFirstChildOfClass("PlayerGui") or LP:FindFirstChild("PlayerGui") end end)
 for _,parent in ipairs(parents) do
  if parent then
   local ch=parent:FindFirstChild("MVPHubMobilePanel")
   while ch do pcall(function() ch:Destroy() end) ch=parent:FindFirstChild("MVPHubMobilePanel") end
  end
 end
end)
pcall(function() if MobilePanel then MobilePanel:Destroy() end end)
MobilePanel=nil
local panel=Instance.new("ScreenGui")panel.Name="MVPHubMobilePanel"panel.ResetOnSpawn=false panel.ZIndexBehavior=Enum.ZIndexBehavior.Sibling panel.IgnoreGuiInset=true panel.DisplayOrder=40 pcall(function()if syn and syn.protect_gui then syn.protect_gui(panel)end end)local okPanel=pcall(function()panel.Parent=game:GetService("CoreGui")end)if not okPanel then panel.Parent=LP:WaitForChild("PlayerGui")end local _shape=(MVPUI.getShape and MVPUI.getShape()) or (MVPUI.shapes and MVPUI.shapes[1]) or {name="Redondo",w=72,h=72,r=24}local BTN_W,BTN_H=_shape.w,_shape.h local buttons={}local buttonNames={"AutoLeft","AutoRight","Lagger2","Lagger1","Carry","TpDown","DropBR","Float","InstaReset","BatBypass","BatV3"}local buttonTexts={"AUTO\nLEFT","AUTO\nRIGHT","LAGGER\nCARRY","LAGGER\nNORMAL","CARRY\nSPEED","TP\nDOWN","DROP\nBR","FLOAT","INSTA\nRESET","BAT\nBYPASS","BAT\nV3"}local function createButton(name,text,order,isToggle,callback)local btn=MVPUI.new("TextButton",panel,{Name=name,Size=UDim2.fromOffset(BTN_W,BTN_H),BackgroundColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0,Text="",AutoButtonColor=false,Active=true,ZIndex=10})local saved=savedButtonPositions[name]local x,y=getDefaultButtonPosition(name)btn.Position=UDim2.fromOffset(saved and tonumber(saved.X)or x,saved and tonumber(saved.Y)or y)local _r=_shape.r MVPUI.round(btn,_r)btn.Rotation=_shape.rot or 0
-- sombra 3D estilo dibujo detras del boton
local depth=MVPUI.new("Frame",btn,{Name="BtnDepth",AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,6),Size=UDim2.new(1,8,1,10),BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=0.4,BorderSizePixel=0,ZIndex=1,Active=false})
MVPUI.round(depth,_r+2)
local grad=MVPUI.new("UIGradient",btn,{Name="BtnGrad",Rotation=90,Color=ColorSequence.new(Color3.fromRGB(38,38,44),Color3.fromRGB(8,8,10))})
grad.Enabled=true
MVPUI.stroke(btn,Color3.fromRGB(70,70,78),0.25,1.6)local badge=nil local label=MVPUI.text(btn,text,UDim2.fromOffset(0,7),UDim2.new(1,0,0,50),14,Color3.fromRGB(220,220,228),11)label.Name="TextLabel"label.TextScaled=true pcall(function()local _lc=Instance.new("UITextSizeConstraint")_lc.MaxTextSize=14 _lc.MinTextSize=8 _lc.Parent=label end)label.Font=Enum.Font.GothamBlack label.TextXAlignment=Enum.TextXAlignment.Center label.TextYAlignment=Enum.TextYAlignment.Center label.TextWrapped=true label.TextTruncate=Enum.TextTruncate.None if name=="BatBypass"then MVPCombat.bypassLabel=label label.Text="BAT\nBYPASS"end label.AnchorPoint=Vector2.new(0.5,0.5)label.Position=UDim2.fromScale(0.5,0.5)label.Rotation=-(_shape.rot or 0)if _shape.rot then label.Size=UDim2.fromScale(0.72,0.72)else label.Size=UDim2.new(1,-6,1,-12)end local _gA=MVPUI.new("Frame",btn,{Name="MVPGlowA",Position=UDim2.fromOffset(-9,-9),Size=UDim2.new(1,18,1,18),BackgroundColor3=MVPUI.theme.accent,BackgroundTransparency=0.87,BorderSizePixel=0,Visible=false,Active=false,ZIndex=8})MVPUI.round(_gA,_shape.r+9)local _gB=MVPUI.new("Frame",btn,{Name="MVPGlowB",Position=UDim2.fromOffset(-4,-4),Size=UDim2.new(1,8,1,8),BackgroundColor3=MVPUI.theme.accent,BackgroundTransparency=0.8,BorderSizePixel=0,Visible=false,Active=false,ZIndex=9})MVPUI.round(_gB,_shape.r+4)local _shine=MVPUI.new("Frame",btn,{Name="MVPShine",Size=UDim2.new(1,-4,0.5,-2),Position=UDim2.fromOffset(2,2),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.88,BorderSizePixel=0,Active=false,ZIndex=10})MVPUI.round(_shine,math.max(2,_shape.r-2))MVPUI.new("UIGradient",_shine,{Rotation=90,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.15),NumberSequenceKeypoint.new(1,1)})})local scale=MVPUI.new("UIScale",btn,{Scale=floatingButtonScale})table.insert(_floatingUIScales,scale)local active=false local function setActive(value)active=value==true btn:SetAttribute("MobActive",active)paintFloatingBtn(btn,active)if badge then badge.TextColor3=active and Color3.fromRGB(255,255,255)or Color3.fromRGB(160,160,165)end end local pointer,dragStart,origin,moved=nil,nil,nil,0 local function clampPosition(pos)local camera=Workspace.CurrentCamera if not camera then return pos end local viewport=camera.ViewportSize local _sp=MVPUI.shapes[math.floor(tonumber(mobileButtonStyle)or 1)]or MVPUI.shapes[1]local _k=_sp.rot and 1.2 or 1 local _mg=_sp.rot and 14 or 6 local width=_sp.w*_k*floatingButtonScale local height=_sp.h*_k*floatingButtonScale return UDim2.fromOffset(_clamp(pos.X.Offset,_mg,math.max(_mg,viewport.X-width-_mg)),_clamp(pos.Y.Offset,_mg,math.max(_mg,viewport.Y-height-_mg)))end local function finish(input)if not pointer then return end if pointer.UserInputType==Enum.UserInputType.Touch and input~=pointer then return end if pointer.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType~=Enum.UserInputType.MouseButton1 then return end pointer=nil MVPUI.activeInput=nil _isDraggingButton=false TS:Create(scale,TweenInfo.new(0.12),{Scale=floatingButtonScale}):Play()if moved<8 then MVPUI.holiday.press(btn)local ok,err=pcall(callback,setActive,active)if not ok then warn("[GARAMA Button] "..name..": "..tostring(err))end elseif not uiLocked and not mobileButtonsLocked then savedButtonPositions[name]={X=btn.Position.X.Offset,Y=btn.Position.Y.Offset}end paintFloatingBtn(btn,active)pcall(saveAllSettings)end btn.InputBegan:Connect(function(input)if MVPUI.activeInput then return end if input.UserInputType~=Enum.UserInputType.MouseButton1 and input.UserInputType~=Enum.UserInputType.Touch then return end pointer,dragStart,origin,moved=input,input.Position,btn.Position,0 MVPUI.activeInput=input _isDraggingButton=true
-- feedback al oprimir: escala + flash rojo cartoon
TS:Create(scale,TweenInfo.new(0.09,Enum.EasingStyle.Quad),{Scale=floatingButtonScale*0.92}):Play()
local g=btn:FindFirstChild("BtnGrad")
if g then
 local prev=g.Color
 g.Color=ColorSequence.new(Color3.fromRGB(255,80,95),Color3.fromRGB(160,20,30))
 task.delay(0.12,function()
  if btn and btn.Parent and not active then
   pcall(function() paintFloatingBtn(btn,active) end)
  end
 end)
end
end)local moveConn=UIS.InputChanged:Connect(function(input)if not pointer then return end if pointer.UserInputType==Enum.UserInputType.Touch then if input~=pointer then return end elseif input.UserInputType~=Enum.UserInputType.MouseMovement then return end local delta=input.Position-dragStart moved=math.max(moved,delta.Magnitude)if moved>=8 then
 if mobileButtonsLocked or uiLocked then
  -- no mueve, solo feedback visual
 else
  btn.Position=clampPosition(UDim2.fromOffset(origin.X.Offset+delta.X,origin.Y.Offset+delta.Y))
 end
end end)local endConn=UIS.InputEnded:Connect(finish)btn.InputEnded:Connect(finish)btn.Destroying:Connect(function()moveConn:Disconnect();endConn:Disconnect()if pointer then MVPUI.activeInput=nil;_isDraggingButton=false end end)btn.Position=clampPosition(btn.Position)buttons[name]={btn=btn,setActive=setActive,label=label,clampPosition=clampPosition}setActive(false)return setActive end for i,name in ipairs(buttonNames)do local text=buttonTexts[i]local callback if name=="DropBR"then callback=function(setActive)if autoBatEnabled then return end setActive(true)executeDropWithToggle(function(v)if dropBrainrotSetVisual then dropBrainrotSetVisual(v)end end)task.delay(0.3,function()setActive(false)end)end elseif name=="AutoLeft"then callback=function(setActive)autoLeftEnabled=not autoLeftEnabled setActive(autoLeftEnabled)if autoLeftEnabled then startAutoLeft()else stopAutoLeft()end if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled)end end elseif name=="AutoRight"then callback=function(setActive)autoRightEnabled=not autoRightEnabled setActive(autoRightEnabled)if autoRightEnabled then startAutoRight()else stopAutoRight()end if autoRightSetVisual then autoRightSetVisual(autoRightEnabled)end end elseif name=="TpDown"then callback=function(setActive)doTpDown()setActive(true)task.delay(0.2,function()setActive(false)end)end elseif name=="Carry"then callback=function(setActive)if not speedMode then speedMode=true;laggerToggled=false;laggerCarryToggled=false;setActive(true)if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(false)end if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(false)end else speedMode=false;setActive(false)end refreshSpeedModeLabel()if _G.__MVPHubApplySpeedNow then pcall(_G.__MVPHubApplySpeedNow)end end elseif name=="Lagger1"then callback=function(setActive)if speedMode then speedMode=false;if mobSetCarry then mobSetCarry(false)end end if not laggerToggled then laggerToggled=true;laggerCarryToggled=false;setActive(true)if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(false)end else laggerToggled=false;setActive(false)end refreshSpeedModeLabel()if _G.__MVPHubApplySpeedNow then pcall(_G.__MVPHubApplySpeedNow)end end elseif name=="Lagger2"then callback=function(setActive)if speedMode then speedMode=false;if mobSetCarry then mobSetCarry(false)end end if not laggerCarryToggled then laggerCarryToggled=true;laggerToggled=false;setActive(true)if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(false)end else laggerCarryToggled=false;setActive(false)end refreshSpeedModeLabel()if _G.__MVPHubApplySpeedNow then pcall(_G.__MVPHubApplySpeedNow)end end elseif name=="BatBypass"then callback=function(setActive)if MVPCombat.bypassActive then stopBatBypass()else startBatBypass()end setActive(MVPCombat.bypassActive)end elseif name=="Float"then callback=function(setActive)LustFloatToggle()setActive(LustFloat.running)end elseif name=="BatV3"then callback=function(setActive)local V=MVPUI.batV3 if V then if V.enabled then V.stop()else V.start()end setActive(V.enabled)end end elseif name=="InstaReset"then callback=function(setActive)setActive(true)if _G.InstaReset and _G.InstaReset.Trigger then _G.InstaReset.Trigger()end task.delay(0.25,function()setActive(false)end)end end local setActive=createButton(name,text,i-1,true,callback)if name=="AutoLeft"then mobSetAutoLeft=setActive end if name=="AutoRight"then mobSetAutoRight=setActive end if name=="DropBR"then mobSetDropBR=setActive end if name=="TpDown"then mobSetTpDown=setActive end if name=="Carry"then mobSetCarry=setActive end if name=="Lagger1"then mobSetLagger1=setActive end if name=="Lagger2"then mobSetLagger2=setActive end if name=="BatBypass"then mobSetBatBypass=setActive end if name=="BatV3"then mobSetBatV3=setActive end end if buttons.AutoLeft and buttons.AutoLeft.setActive then buttons.AutoLeft.setActive(autoLeftEnabled)end if buttons.AutoRight and buttons.AutoRight.setActive then buttons.AutoRight.setActive(autoRightEnabled)end if buttons.Carry and buttons.Carry.setActive then buttons.Carry.setActive(speedMode)end if buttons.Lagger1 and buttons.Lagger1.setActive then buttons.Lagger1.setActive(laggerToggled)end if buttons.Lagger2 and buttons.Lagger2.setActive then buttons.Lagger2.setActive(laggerCarryToggled)end if buttons.BatBypass and buttons.BatBypass.setActive then buttons.BatBypass.setActive(_G.__MVPHubIsBatBypass and _G.__MVPHubIsBatBypass()or false)end if buttons.BatV3 and buttons.BatV3.setActive then buttons.BatV3.setActive(MVPUI.batV3 and MVPUI.batV3.enabled or false)end if buttons.Float and buttons.Float.setActive then buttons.Float.setActive(LustFloat and LustFloat.running or false)end local viewportConn if Workspace.CurrentCamera then viewportConn=Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()for _,entry in pairs(buttons)do entry.btn.Position=entry.clampPosition(entry.btn.Position)end end)end panel.Destroying:Connect(function()if viewportConn then viewportConn:Disconnect()end end)if buttonsBackgroundEnabled then applyButtonsBackground(panel)end MVPCombat.refresh()return panel end       function updateUIFromLoaded()task.wait()if MVPUI.speedModes and MVPUI.speedModes.refreshUI then pcall(MVPUI.speedModes.refreshUI)end if normalBox then normalBox.Text=tostring(NS)end if carryBox then carryBox.Text=tostring(CS)end if radInput then radInput.Text=tostring(CONFIG.STEAL_RANGE)end if laggerBox then laggerBox.Text=tostring(LAGGER_SPEED)end if lagger2Box then lagger2Box.Text=tostring(LAGGER_CARRY_SPEED)end if batSpeedBox then batSpeedBox.Text=tostring(AUTO_BAT_SPEED)end if autoBatSpeedBox then autoBatSpeedBox.Text=tostring(AUTO_BAT_SPEED)end if laggerAutoBatSpeedBox then laggerAutoBatSpeedBox.Text=tostring(LAGGER_AUTO_BAT_SPEED)end if autoSwingSetVisual then autoSwingSetVisual(autoSwingEnabled)end if mirrorTPSetVisual then mirrorTPSetVisual(mirrorTPEnabled)end if uiScaleBox then uiScaleBox.Text=tostring(uiScaleValue)end if dropModeBtnRef then dropModeBtnRef.Text=dropMode==1 and"Fling"or"Jump Drop"end if bodyLockRangeBox then bodyLockRangeBox.Text=tostring(bodyLockRange)end if infJumpModeBtn then infJumpModeBtn.Text=string.upper(InfiniteJump.mode=="manual"and"manual"or"hold")end refreshSpeedModeLabel()local savedInfJumpEnabled=InfiniteJump.enabled==true InfiniteJump.stop()if savedInfJumpEnabled then InfiniteJump.start()if infJumpSetVisual then infJumpSetVisual(true)end elseif infJumpSetVisual then infJumpSetVisual(false)end for _,ref in ipairs(keyButtonRefs)do local entry=ref.entry local label=(entry.gp and entry.gp.Name)or(entry.kb and entry.kb.Name)or"None"ref.btn.Text=label end if savedProgressBarPos and pbFrame then pbFrame.Position=UDim2.new(savedProgressBarPos.XScale or 0.5,savedProgressBarPos.XOffset or-160,savedProgressBarPos.YScale or 0.80,savedProgressBarPos.YOffset or 0)end applyBackgroundMode(backgroundMode)applyFloatingButtonScale()if MVPUI.fit then MVPUI.fit()end if MVPUI.motorLabel then MVPUI.motorLabel.Text=useVenixCarryEngine and"Carry Boost"or"Direct"end if MVPUI.carrySetter then MVPUI.carrySetter(MVPVenixCarry.softStealEnabled)end if MVPUI.carrySpeedBox then MVPUI.carrySpeedBox.Text=tostring(MVPVenixCarry.softStealSpeed)end if MVPUI.carryRadiusBox then MVPUI.carryRadiusBox.Text=tostring(MVPVenixCarry.softStealRadius)end if MVPUI.effectsSetter then MVPUI.effectsSetter(MVPUI.effects)end if MVPUI.lockButtonsSetter then MVPUI.lockButtonsSetter(mobileButtonsLocked)end if MVPUI.buttonsBgSetter then MVPUI.buttonsBgSetter(buttonsBackgroundEnabled)end if MobilePanel then pcall(applyButtonsBackground,MobilePanel)end if uiLocked and setLockUIVisual then setLockUIVisual(true)end if antiRagdollMode=="v1"or antiRagdollMode=="v2"then if _G.updateAntiRagdollUI then _G.updateAntiRagdollUI(antiRagdollMode)end setAntiRagdollMode(antiRagdollMode)else if _G.updateAntiRagdollUI then _G.updateAntiRagdollUI("off")end end if antiDieEnabled then if setAntiDieVisual then setAntiDieVisual(true)end AntiDieModule.start()else if setAntiDieVisual then setAntiDieVisual(false)end end if antiBatEnabled then if setAntiBatVisual then setAntiBatVisual(true)end startAntiBat()else if setAntiBatVisual then setAntiBatVisual(false)end end if antiFlingEnabled then if setAntiFlingVisual then setAntiFlingVisual(true)end startAntiFling()else if setAntiFlingVisual then setAntiFlingVisual(false)end stopAntiFling()end if CONFIG.AUTO_STEAL_ENABLED and setInstaGrab then setInstaGrab(true);pcall(startAutoSteal)end if autoBatEnabled then autoBatEnabled=false;enableAutoBat()end if medusaCounterEnabled then if setMedusaVisual then setMedusaVisual(true)end if LP.Character then setupMedusaCounter(LP.Character)end else if setMedusaVisual then setMedusaVisual(false)end stopMedusaCounter()end if batCounterEnabled and setBatCounterVisual then setBatCounterVisual(true)startBatCounter()end if unwalkEnabled and setUnwalkVisual then setUnwalkVisual(true)task.spawn(function()task.wait(0.5);startUnwalk()end)end if antiLagEnabled then if setAntiLagVisual then setAntiLagVisual(true)end enableAntiLag()else if setAntiLagVisual then setAntiLagVisual(false)end disableAntiLag()end if espEnabled then toggleESP(true)if setESPVIsual then setESPVIsual(true)end else toggleESP(false)if setESPVIsual then setESPVIsual(false)end end if espLineEnabled then if setESPLineVisual then setESPLineVisual(true)end startESPLine()else if setESPLineVisual then setESPLineVisual(false)end stopESPLine()end if vividGraphicsEnabled then enableVividGraphics()if setVividVisual then setVividVisual(true)end else disableVividGraphics()if setVividVisual then setVividVisual(false)end end if stretchEnabled then enableStretch()if _G.stretchToggleSetter then _G.stretchToggleSetter(true)end else if _G.stretchToggleSetter then _G.stretchToggleSetter(false)end end if mobSetAutoBat then mobSetAutoBat(autoBatEnabled)end if mobSetAutoLeft then mobSetAutoLeft(autoLeftEnabled)end if mobSetAutoRight then mobSetAutoRight(autoRightEnabled)end if mobSetCarry then mobSetCarry(speedMode)end if mobSetLagger1 then mobSetLagger1(laggerToggled)end if mobSetLagger2 then mobSetLagger2(laggerCarryToggled)end if mobSetBatBypass then mobSetBatBypass(_G.__MVPHubIsBatBypass and _G.__MVPHubIsBatBypass()or false)end if mobSetBatV3 then mobSetBatV3(MVPUI.batV3 and MVPUI.batV3.enabled or false)end if bodyLockEnabled and bodyLockSetVisual then if _blSuppressCount==0 then bodyLockSetVisual(true)startBodyLock()else bodyLockSetVisual(false)end end updateProgressBarVisibility()startEnemySpeed()toggleLockUI(uiLocked)pcall(function()applyOutfitByIndex(currentOutfitIndex)end)if outfitSelectorLabel and OUTFITS[currentOutfitIndex]then outfitSelectorLabel.Text=OUTFITS[currentOutfitIndex].label end end local _bootErrors={}local function _bootSection(name,fn)print("[GARAMA Boot] Iniciando:",name)local ok,err=pcall(fn)if not ok then print("[GARAMA Boot] FALLÓ:",name,tostring(err))table.insert(_bootErrors,{name=name,err=tostring(err)})warn("[GARAMA Boot] Error en '"..name.."': "..tostring(err))else print("[GARAMA Boot] OK:",name)end return ok end(function()do local SwordPlayers=game:GetService("Players")local SwordLP=SwordPlayers.LocalPlayer local KATANA_MESH="rbxassetid://13528902482"local MB_ASSET_ID="rbxassetid://18566246244"batSkinMode=batSkinMode or"None"batSkinSelectorLabel=nil BAT_SKIN_OPTIONS={"None","Katana Blue","Katana Red","Katana Rainbow",}local KATANA_COLORS={["Katana"]=Color3.fromRGB(255,140,0),["Katana Orange"]=Color3.fromRGB(255,140,0),["Katana Blue"]=Color3.fromRGB(40,120,255),["Katana Red"]=Color3.fromRGB(230,35,45),}local mbCachedVisual=nil local rainbowConn=nil local skinToken=0 pcall(function()local ok,objects=pcall(function()return game:GetObjects(MB_ASSET_ID)end)if ok and objects and#objects>0 then local model=objects[1]mbCachedVisual=model:IsA("BasePart")and model or model:FindFirstChildWhichIsA("BasePart",true)end end)local function isBatTool(tool)if not tool or not tool:IsA("Tool")then return false end local name=tool.Name:lower()return name:find("bat",1,true)~=nil or name:find("slap",1,true)~=nil end local function clearAllVisuals(tool)if not tool then return end local handle=tool:FindFirstChild("Handle")if handle then local old=handle:FindFirstChild("ShelSwordReplica")if old then pcall(function()old:Destroy()end)end pcall(function()handle.Transparency=0 end)for _,child in ipairs(handle:GetChildren())do if child:IsA("SpecialMesh")or child:IsA("Mesh")or child:IsA("Decal")then pcall(function()if child:IsA("Decal")then child.Transparency=0 else child.Transparency=0 end end)end end end for _,nm in ipairs({"CustomUnionVisual","_NoxyDuelsBatCustomVisual","MVPExtraSkinVisual"})do local oldMc=tool:FindFirstChild(nm)if oldMc then pcall(function()oldMc:Destroy()end)end end end local function stopRainbow()if rainbowConn then pcall(function()rainbowConn:Disconnect()end)rainbowConn=nil end end local function applyKatana(tool,mode)local handle=tool:FindFirstChild("Handle")if not handle then return end clearAllVisuals(tool)local model=Instance.new("Model")model.Name="ShelSwordReplica"local part=Instance.new("Part")part.Name="SwordPart"part.Size=Vector3.new(1,1,1)part.Transparency=0 part.CanCollide=false part.CanTouch=false part.CanQuery=false part.Massless=true part.Anchored=false part.Material=Enum.Material.Neon part.Reflectance=0.15 part.Parent=model local mesh=Instance.new("SpecialMesh")mesh.MeshType=Enum.MeshType.FileMesh mesh.MeshId=KATANA_MESH mesh.TextureId=""mesh.Scale=Vector3.new(1.4,1.4,1.4)mesh.Parent=part local color=KATANA_COLORS[mode]or Color3.fromRGB(255,140,0)if mode=="Katana Rainbow"then color=Color3.fromHSV((tick()%3)/3,1,1)end part.Color=color mesh.VertexColor=Vector3.new(color.R,color.G,color.B)local glow=Instance.new("PointLight")glow.Name="ShelSwordGlow"glow.Brightness=4 glow.Range=14 glow.Color=color glow.Parent=part model.PrimaryPart=part model.Parent=handle part.CFrame=handle.CFrame*(CFrame.new(0,0.6,0)*CFrame.Angles(math.rad(270),math.rad(180),math.rad(180)))local weld=Instance.new("WeldConstraint")weld.Part0=handle weld.Part1=part weld.Parent=part pcall(function()handle.Transparency=1 end)if mode=="Katana Rainbow"and not rainbowConn then local myToken=skinToken rainbowConn=RunService.RenderStepped:Connect(function()if skinToken~=myToken or batSkinMode~="Katana Rainbow"then return end local c=Color3.fromHSV((tick()%3)/3,1,1)if part and part.Parent then part.Color=c mesh.VertexColor=Vector3.new(c.R,c.G,c.B)if glow and glow.Parent then glow.Color=c end end end)end end   local function applyBatSkinTool(tool)if not isBatTool(tool)then return end local mode=batSkinMode or"None"stopRainbow()if mode=="None"then clearAllVisuals(tool)return end if mode=="Minecraft"then mode="None"end if mode=="Katana"or mode=="Katana Blue"or mode=="Katana Red"or mode=="Katana Rainbow"then applyKatana(tool,mode)end end local function scanBatSkinTools()local function watch(container)if not container then return end for _,child in ipairs(container:GetChildren())do if isBatTool(child)then task.defer(applyBatSkinTool,child)end end if not container:GetAttribute("MVPBatSkinWatch")then container:SetAttribute("MVPBatSkinWatch",true)container.ChildAdded:Connect(function(child)if not isBatTool(child)then return end task.wait()applyBatSkinTool(child)end)end end watch(SwordLP:FindFirstChildOfClass("Backpack"))watch(SwordLP.Character)end function applyBatSkinMode(mode)if mode=="Minecraft"then mode="None"end if mode=="Katana"or mode=="Katana Orange"then mode="Katana Blue"end if type(mode)~="string"then mode="None"end local valid=false for _,opt in ipairs(BAT_SKIN_OPTIONS)do if opt==mode then valid=true;break end end if not valid then mode="None"end batSkinMode=mode skinToken=skinToken+1 stopRainbow()local function cleanContainer(container)if not container then return end for _,child in ipairs(container:GetChildren())do if isBatTool(child)then clearAllVisuals(child)applyBatSkinTool(child)end end end cleanContainer(SwordLP:FindFirstChildOfClass("Backpack"))cleanContainer(SwordLP.Character)if batSkinSelectorLabel then batSkinSelectorLabel.Text=batSkinMode end end scanBatSkinTools()SwordLP.ChildAdded:Connect(function(child)if child:IsA("Backpack")then task.defer(scanBatSkinTools)end end)SwordLP.CharacterAdded:Connect(function(character)task.wait(0.5)scanBatSkinTools()end)task.spawn(function()while task.wait(1.5)do if batSkinMode and batSkinMode~="None"then scanBatSkinTools()end end end)MVPUI.__x.ShelSwordVisual={apply=scanBatSkinTools,setMode=applyBatSkinMode,mesh=KATANA_MESH,}MVPUI.__x.MVPBatSkin={apply=applyBatSkinMode,options=BAT_SKIN_OPTIONS,getMode=function()return batSkinMode end,}MVPUI.__x.applyBatSkinMode=applyBatSkinMode end end)()_bootSection("buildGui",function()MVPUI.holiday.prepareBackgrounds()buildGui()if gui and not _G.__MVPIntroDone then gui.Enabled=false end if MVPUI.fixRowOverlaps then pcall(MVPUI.fixRowOverlaps)end MVPUI.holiday.install(gui)MVPUI.inputRouter.attach(gui)end)if gui and main then _bootSection("loadAllSettings",function()if loadAllSettings()then updateUIFromLoaded()MVPCombat.syncSpeeds()end end)_bootSection("createMobilePanel",function()MobilePanel=createMobilePanel()if MobilePanel and not _G.__MVPIntroDone then MobilePanel.Enabled=false end pcall(applyMobileButtonStyle)MVPUI.holiday.install(MobilePanel)end)_G.__MVPIntroReveal=function()if gui then gui.Enabled=true end if MobilePanel then MobilePanel.Enabled=true end end if _G.__MVPIntroDone then pcall(_G.__MVPIntroReveal)end if hideButtonsEnabled then _bootSection("applyHideButtons",function()applyHideButtons(true)if setHideButtonsVisual then setHideButtonsVisual(true)end end)end _bootSection("localizeMVPHubInterface",function()if gui then localizeMVPHubInterface(gui)end if MobilePanel then localizeMVPHubInterface(MobilePanel)end end)if LP.Character then task.spawn(function()task.wait(0.1)if waitForCharReady(LP.Character,5)then pcall(function()captureOriginalAppearance(LP.Character)end)pcall(function()setupMovementAndIndicators(LP.Character)end)if currentAnimPack~="Off"then pcall(function()startAnimPack(currentAnimPack)end)end pcall(function()applyOutfitByIndex(currentOutfitIndex)end)end end)end if#_bootErrors>0 then task.defer(function()pcall(function()local env=(getgenv and getgenv())or _G local writeFn=env.writefile or(syn and syn.writefile)if type(writeFn)=="function"then local log="[GARAMA Boot Errors] "..os.date("%Y-%m-%d %H:%M:%S").."\n"for _,e in ipairs(_bootErrors)do log=log..e.name..": "..e.err.."\n"end pcall(writeFn,"MVPHub_boot_errors.txt",log)warn("[GARAMA] Errores escritos a MVPHub_boot_errors.txt")end end)end)task.defer(function()pcall(function()local errGui=Instance.new("ScreenGui")errGui.Name="MVPHubBootErrors"errGui.ResetOnSpawn=false errGui.DisplayOrder=999 local okCg,cg=pcall(function()return game:GetService("CoreGui")end)if okCg and cg then pcall(function()errGui.Parent=cg end)end if not errGui.Parent then errGui.Parent=LP:WaitForChild("PlayerGui")end local frame=Instance.new("Frame",errGui)frame.Size=UDim2.new(0,460,0,60+#_bootErrors*22)frame.Position=UDim2.new(0,10,1,-80-#_bootErrors*22)frame.BackgroundColor3=Color3.fromRGB(40,10,15)frame.BorderSizePixel=0 Instance.new("UICorner",frame).CornerRadius=UDim.new(0,0)local stroke=Instance.new("UIStroke",frame)stroke.Color=Color3.fromRGB(255,80,90)stroke.Thickness=1.5 local title=Instance.new("TextLabel",frame)title.Size=UDim2.new(1,-20,0,24)title.Position=UDim2.new(0,10,0,8)title.BackgroundTransparency=1 title.Text="⚠ GARAMA: "..#_bootErrors.." sección(es) fallaron"title.TextColor3=Color3.fromRGB(255,100,110)title.Font=Enum.Font.GothamBold title.TextSize=13 title.TextXAlignment=Enum.TextXAlignment.Left for i,e in ipairs(_bootErrors)do local lbl=Instance.new("TextLabel",frame)lbl.Size=UDim2.new(1,-20,0,18)lbl.Position=UDim2.new(0,10,0,34+(i-1)*20)lbl.BackgroundTransparency=1 lbl.Text="• "..e.name..": "..e.err:sub(1,110)lbl.TextColor3=Color3.fromRGB(255,180,180)lbl.Font=Enum.Font.Code lbl.TextSize=10 lbl.TextXAlignment=Enum.TextXAlignment.Left lbl.TextTruncate=Enum.TextTruncate.AtEnd end local copyBtn=Instance.new("TextButton",frame)copyBtn.Size=UDim2.new(0,100,0,22)copyBtn.Position=UDim2.new(0,10,1,-30)copyBtn.BackgroundColor3=Color3.fromRGB(80,20,30)copyBtn.Text="COPIAR LOG"copyBtn.TextColor3=Color3.fromRGB(255,200,200)copyBtn.Font=Enum.Font.GothamBold copyBtn.TextSize=11 copyBtn.BorderSizePixel=0 Instance.new("UICorner",copyBtn).CornerRadius=UDim.new(0,0)copyBtn.MouseButton1Click:Connect(function()local buf=""for _,e in ipairs(_bootErrors)do buf=buf..e.name..": "..e.err.."\n"end pcall(function()if setclipboard then setclipboard(buf)end end)copyBtn.Text="¡COPIADO!"task.delay(1.2,function()copyBtn.Text="COPIAR LOG"end)end)local closeBtn=Instance.new("TextButton",frame)closeBtn.Size=UDim2.new(0,60,0,22)closeBtn.Position=UDim2.new(1,-70,1,-30)closeBtn.BackgroundColor3=Color3.fromRGB(80,20,30)closeBtn.Text="CERRAR"closeBtn.TextColor3=Color3.fromRGB(255,200,200)closeBtn.Font=Enum.Font.GothamBold closeBtn.TextSize=11 closeBtn.BorderSizePixel=0 Instance.new("UICorner",closeBtn).CornerRadius=UDim.new(0,0)closeBtn.MouseButton1Click:Connect(function()pcall(function()errGui:Destroy()end)end)task.delay(60,function()pcall(function()errGui:Destroy()end)end)end)end)end else warn("[GARAMA Boot] Fatal: buildGui falló. El script no puede continuar.")end if LP and LP.CharacterAdded then pcall(function()local _respawnQueue=0 LP.CharacterAdded:Connect(function(char)pcall(function()_respawnQueue=_respawnQueue+1 local myId=_respawnQueue local resumeSteal=CONFIG.AUTO_STEAL_ENABLED stopAutoSteal()CONFIG.AUTO_STEAL_ENABLED=resumeSteal if stopAutoLeft then stopAutoLeft()end if stopAutoRight then stopAutoRight()end if stopBatCounter then stopBatCounter()end if stopMedusaCounter then stopMedusaCounter()end if stopUnwalk then stopUnwalk()end if stopDropBrainrot then stopDropBrainrot()end local resumeBypass=autoBatEnabled if autoBatEnabled and disableAutoBat then disableAutoBat()end if bodyLockEnabled and stopBodyLock then stopBodyLock()end local deadline=_tick()+5 while(not char.Parent)or(not char:FindFirstChild("HumanoidRootPart"))or(not char:FindFirstChildOfClass("Humanoid"))do if _tick()>deadline then return end if myId~=_respawnQueue then return end task.wait(0.05)end _hookedVelParts={}local _hrpRespawn=_setupVelChecked(char)_hookVelHRP(_hrpRespawn)if not _originalAppearance then task.defer(function()captureOriginalAppearance(char)end)end if setupMovementAndIndicators then setupMovementAndIndicators(char)end if resumeBypass then enableAutoBat()end if antiRagdollMode=="v1"then AntiRagdollV1.start()elseif antiRagdollMode=="v2"then startAntiRagdollV2()end if antiBatEnabled then startAntiBat()end if antiFlingEnabled then startAntiFling()end if AntiDieModule.enabled then task.defer(function()activateOnCharacter(char)end)end if CONFIG.AUTO_STEAL_ENABLED then pcall(startAutoSteal)end if bodyLockEnabled and _blSuppressCount==0 then startBodyLock()end if medusaCounterEnabled then setupMedusaCounter(char)if setMedusaVisual then setMedusaVisual(true)end else stopMedusaCounter()if setMedusaVisual then setMedusaVisual(false)end end if batCounterEnabled then startBatCounter()end if unwalkEnabled then startUnwalk()end if currentAnimPack~="Off"then task.wait(0.3);startAnimPack(currentAnimPack)end updateProgressBarVisibility()refreshSpeedModeLabel()pcall(function()applyOutfitByIndex(currentOutfitIndex)end)if outfitSelectorLabel and OUTFITS[currentOutfitIndex]then outfitSelectorLabel.Text=OUTFITS[currentOutfitIndex].label end end)end)end)end do local lastLaggerToggle=0 local LAGGER_COOLDOWN=.3 MVPUI.inputRouter.dispatch=function(kc)if kbMatch(KB.LaggerMode,kc)then if _tick()-lastLaggerToggle>=LAGGER_COOLDOWN then lastLaggerToggle=_tick()toggleLaggerCycle()end return end if kbMatch(KB.CarryToggle,kc)then toggleCarryMode();return end if kbMatch(KB.DropBrainrot,kc)then if not dropActive then if dropBrainrotSetVisual then dropBrainrotSetVisual(true)end executeDropWithToggle(dropBrainrotSetVisual)end return end if kbMatch(KB.TPFloor,kc)then doTpDown();return end if kbMatch(KB.AutoLeft,kc)then autoLeftEnabled=not autoLeftEnabled if autoLeftEnabled then startAutoLeft()else stopAutoLeft()end if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled)end if mobSetAutoLeft then mobSetAutoLeft(autoLeftEnabled)end return end if kbMatch(KB.AutoRight,kc)then autoRightEnabled=not autoRightEnabled if autoRightEnabled then startAutoRight()else stopAutoRight()end if autoRightSetVisual then autoRightSetVisual(autoRightEnabled)end if mobSetAutoRight then mobSetAutoRight(autoRightEnabled)end return end if kbMatch(KB.InstaReset,kc)then if _G.InstaReset and _G.InstaReset.Trigger then _G.InstaReset.Trigger()end return end if kbMatch(KB.BatBypass,kc)then if _G.__MVPHubIsBatBypass and _G.__MVPHubIsBatBypass()then if _G.__MVPHubStopBatBypass then pcall(_G.__MVPHubStopBatBypass)end if mobSetBatBypass then mobSetBatBypass(false)end else if _G.__MVPHubStartBatBypass then pcall(_G.__MVPHubStartBatBypass)end if mobSetBatBypass then mobSetBatBypass(true)end end return end if kbMatch(KB.BatV3,kc)then local V=MVPUI.batV3 if V then if V.enabled then V.stop()else V.start()end end return end if kbMatch(KB.SpeedMode,kc)then local SM=MVPUI.speedModes SM.set(SM.active==1 and 2 or 1)pcall(saveAllSettings)return end if kbMatch(KB.GuiHide,kc)then if main then if main.Visible then hideGui()else showGui()end end return end end end do   end do local SoundPlayers=game:GetService("Players")local SoundLP=SoundPlayers.LocalPlayer local SWORD_SOUND="rbxassetid://5713085119"local hookedTools=setmetatable({},{__mode="k"})local customSounds=setmetatable({},{__mode="k"})local function isSwordTool(tool)if not tool or not tool:IsA("Tool")then return false end local name=tool.Name:lower()local isBat=name:find("bat",1,true)~=nil or name:find("slap",1,true)~=nil local isBlade=name:find("sword",1,true)~=nil or name:find("knife",1,true)~=nil or name:find("espada",1,true)~=nil if isBat then local mode=tostring(batSkinMode or"None")return mode:find("Katana",1,true)~=nil end return isBlade end local function makeCustomSound(parent)local old=customSounds[parent]if old and old.Parent then old.SoundId=SWORD_SOUND return old end local sound=Instance.new("Sound")sound.Name="ShelCustomToolSound"sound.SoundId=SWORD_SOUND sound.Volume=1 sound.Looped=false sound.Parent=parent customSounds[parent]=sound return sound end local function playCustomSound(parent)if not parent or not parent.Parent then return end local sound=makeCustomSound(parent)pcall(function()sound:Stop()sound.TimePosition=0.2 sound.Volume=1 sound:Play()end)end local function hookTool(tool)if not isSwordTool(tool)or hookedTools[tool]then return end hookedTools[tool]=true local hookedSounds=setmetatable({},{__mode="k"})local function hookSound(sound)if not sound:IsA("Sound")or sound.Name=="ShelCustomToolSound"or hookedSounds[sound]then return end hookedSounds[sound]=true local triggering=false local function trigger()if triggering or not sound.Parent then return end if sound.Playing or sound.TimePosition>0 then triggering=true pcall(function()sound.Volume=0 sound:Stop()end)playCustomSound(sound.Parent)triggering=false end end sound:GetPropertyChangedSignal("Playing"):Connect(trigger)sound:GetPropertyChangedSignal("TimePosition"):Connect(trigger)end for _,descendant in ipairs(tool:GetDescendants())do hookSound(descendant)end tool.DescendantAdded:Connect(hookSound)end local function watchContainer(container)if not container then return end for _,child in ipairs(container:GetChildren())do if child:IsA("Tool")then task.defer(hookTool,child)end end if not container:GetAttribute("ShelToolSoundWatch")then container:SetAttribute("ShelToolSoundWatch",true)container.ChildAdded:Connect(function(child)if not child:IsA("Tool")then return end task.wait()hookTool(child)end)end end local function scanSoundTools()watchContainer(SoundLP:FindFirstChildOfClass("Backpack"))watchContainer(SoundLP.Character)end scanSoundTools()SoundLP.ChildAdded:Connect(function(child)if child:IsA("Backpack")then watchContainer(child)end end)SoundLP.CharacterAdded:Connect(function(character)task.wait(0.5)watchContainer(character)scanSoundTools()end)task.spawn(function()while task.wait(1)do scanSoundTools()end end)MVPUI.__x.ShelSwordSound={apply=scanSoundTools,SwordSound=SWORD_SOUND,}end do local SkinPlayers=game:GetService("Players")local SkinLP=SkinPlayers.LocalPlayer local function isMedusaSkinTool(obj)if not obj or not obj:IsA("Tool")then return false end local n=obj.Name:lower()return n:find("medusa",1,true)~=nil or n:find("head",1,true)~=nil or n:find("stone",1,true)~=nil end local function applyMedusaSkin(tool)if not isMedusaSkinTool(tool)then return end if tool:GetAttribute("ShelMedusaBombSkin")then return end local handle=tool:FindFirstChild("Handle")or tool:FindFirstChildWhichIsA("BasePart",true)if not handle or not handle:IsA("BasePart")then return end tool:SetAttribute("ShelMedusaBombSkin",true)for _,obj in ipairs(tool:GetDescendants())do if obj:IsA("BasePart")then obj.LocalTransparencyModifier=1 elseif obj:IsA("Sound")then obj.Volume=0 obj:Stop()end end local bomb=Instance.new("Folder")bomb.Name="ShelMedusaBombSkin"bomb.Parent=tool local function block(name,size,color,offset,shape,material)local part=Instance.new("Part")part.Name=name part.Size=size part.Shape=shape or Enum.PartType.Block part.Color=color part.Material=material or Enum.Material.SmoothPlastic part.CFrame=handle.CFrame*offset part.CanCollide=false part.CanTouch=false part.CanQuery=false part.CastShadow=false part.Massless=true part.Anchored=false part.Parent=bomb local weld=Instance.new("WeldConstraint")weld.Part0=handle weld.Part1=part weld.Parent=part return part end local black=Color3.fromRGB(12,12,15)local darkRed=Color3.fromRGB(95,8,12)local red=Color3.fromRGB(225,25,32)local fuse=Color3.fromRGB(255,150,35)block("BombBody",Vector3.new(1.25,1.25,1.25),black,CFrame.new(0,0,0),Enum.PartType.Ball)block("BombBand",Vector3.new(1.32,0.18,1.32),darkRed,CFrame.new(0,0.02,0))block("BombCore",Vector3.new(0.72,0.72,0.72),red,CFrame.new(0,0,-0.57),Enum.PartType.Ball,Enum.Material.Neon)block("BombCap",Vector3.new(0.42,0.22,0.42),darkRed,CFrame.new(0,0.73,0))block("BombFuse",Vector3.new(0.14,0.48,0.14),fuse,CFrame.new(0,1.03,0),Enum.PartType.Cylinder,Enum.Material.Neon)block("BombSpark",Vector3.new(0.24,0.24,0.24),Color3.fromRGB(255,235,100),CFrame.new(0,1.34,0),Enum.PartType.Ball,Enum.Material.Neon)tool.DescendantAdded:Connect(function(obj)if obj:IsDescendantOf(bomb)then return end if obj:IsA("BasePart")then obj.LocalTransparencyModifier=1 end end)end local function watchSkinContainer(container)if not container then return end for _,child in ipairs(container:GetChildren())do if child:IsA("Tool")then task.defer(applyMedusaSkin,child)end end if not container:GetAttribute("ShelMedusaSkinWatch")then container:SetAttribute("ShelMedusaSkinWatch",true)container.ChildAdded:Connect(function(child)if not child:IsA("Tool")then return end task.wait()applyMedusaSkin(child)end)end end local function scanSkinTools()watchSkinContainer(SkinLP:FindFirstChildOfClass("Backpack"))watchSkinContainer(SkinLP.Character)end scanSkinTools()SkinLP.ChildAdded:Connect(function(child)if child:IsA("Backpack")then watchSkinContainer(child)end end)SkinLP.CharacterAdded:Connect(function(character)task.wait(0.5)watchSkinContainer(character)scanSkinTools()end)task.spawn(function()while task.wait(1)do scanSkinTools()end end)MVPUI.__x.ShelMedusaSkin={apply=scanSkinTools,}end

end,function(e)return debug.traceback(tostring(e),2)end)
if not _mvpOk then
warn("[GARAMA] ERROR DE ARRANQUE: "..tostring(_mvpErr))
pcall(function()local env=(getgenv and getgenv())or _G local wf=env.writefile or writefile if type(wf)=="function"then wf("MVPHub_boot_errors.txt","[GARAMA Startup] "..tostring(_mvpErr))end end)
task.defer(function()pcall(function()
local g=Instance.new("ScreenGui")g.Name="MVPHubBootErrors"g.ResetOnSpawn=false g.DisplayOrder=999
local okCg,cg=pcall(function()return game:GetService("CoreGui")end)
if okCg and cg then pcall(function()g.Parent=cg end)end
if not g.Parent then g.Parent=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")end
local f=Instance.new("Frame",g)f.Size=UDim2.new(0,520,0,170)f.Position=UDim2.new(0,10,1,-180)f.BackgroundColor3=Color3.fromRGB(40,10,15)f.BorderSizePixel=0
local t=Instance.new("TextLabel",f)t.Size=UDim2.new(1,-20,1,-44)t.Position=UDim2.new(0,10,0,6)t.BackgroundTransparency=1 t.TextWrapped=true t.TextXAlignment=Enum.TextXAlignment.Left t.TextYAlignment=Enum.TextYAlignment.Top t.Font=Enum.Font.Code t.TextSize=11 t.TextColor3=Color3.fromRGB(255,180,180)
t.Text="GARAMA fallo al arrancar:\n"..string.sub(tostring(_mvpErr),1,700)
local b=Instance.new("TextButton",f)b.Size=UDim2.new(0,110,0,24)b.Position=UDim2.new(0,10,1,-30)b.BackgroundColor3=Color3.fromRGB(80,20,30)b.BorderSizePixel=0 b.Text="COPIAR LOG"b.TextColor3=Color3.fromRGB(255,200,200)b.Font=Enum.Font.GothamBold b.TextSize=11
b.MouseButton1Click:Connect(function()pcall(function()if setclipboard then setclipboard(tostring(_mvpErr))end end)b.Text="COPIADO"end)
end)end)
end

-- ===================== GARAMA MUSIC INTEGRATION =====================
do
-- ============================================================
-- GARAMA DUELS MUSIC PLAYER - integrado desde Alaska
-- Incluye las dependencias que el script original tenia fuera del panel.
-- ============================================================
if _G.AlaskaMusicStandalone then
    pcall(function() _G.AlaskaMusicStandalone:Destroy() end)
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local HS = game:GetService("HttpService")
local LP = Players.LocalPlayer

local uiVisual = {}
local P = {
    BG = Color3.fromRGB(8, 8, 10),
    BG2 = Color3.fromRGB(16, 12, 14),
    WHITE = Color3.fromRGB(248, 248, 248),
    ACCENT = Color3.fromRGB(220, 30, 40),
    DARK_TEXT = Color3.fromRGB(6, 6, 6),
    GRAY = Color3.fromRGB(120, 120, 128),
}
uiVisual.palette = P

function uiVisual.silverGradient(object, kind)
    local C = Color3.fromRGB
    local gradient = object:FindFirstChild("AlaskaSilver") or Instance.new("UIGradient", object)
    gradient.Name, gradient.Rotation = "AlaskaSilver", 90
    if kind == "text" or kind == "head" then
        object.TextColor3 = Color3.new(1, 1, 1)
        gradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, C(255, 255, 255)),
            ColorSequenceKeypoint.new(0.45, C(255, 90, 100)),
            ColorSequenceKeypoint.new(1, C(220, 30, 40)),
        })
    elseif kind == "edge" then
        gradient.Rotation = 25
        gradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, C(119, 119, 119)),
            ColorSequenceKeypoint.new(0.35, C(242, 242, 242)),
            ColorSequenceKeypoint.new(0.64, C(141, 141, 141)),
            ColorSequenceKeypoint.new(1, C(212, 212, 212)),
        })
    else
        gradient.Color = ColorSequence.new(C(250, 250, 250), C(200, 200, 200))
    end
    return gradient
end
function uiVisual.decorate() end

-- ScreenGui base (el panel cuelga de aqui)
local gui = Instance.new("ScreenGui")
gui.Name = "MVPHubMusicHost"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 10
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
if not pcall(function() gui.Parent = game:GetService("CoreGui") end) then
    gui.Parent = LP:WaitForChild("PlayerGui")
end
_G.AlaskaMusicStandalone = gui

-- ===================== REPRODUCTOR =====================
do
local C = Color3.fromRGB
local M = {alive=true,tracks={},results={},queue={},mode="search",filter="all",connections={},playingToken=0,repeatMode=0,volume=0.65}
uiVisual.music = M
local env = (function()
    if type(getgenv) == "function" then
        local ok, value = pcall(getgenv)
        if ok and type(value) == "table" then return value end
    end
    return _G
end)()
local fileRead=env.readfile or readfile or(syn and syn.readfile)
local fileWrite=env.writefile or writefile or(syn and syn.writefile)
local fileExists=env.isfile or isfile
local fileList=env.listfiles or listfiles
local asset=env.getcustomasset or getcustomasset or env.getsynasset or getsynasset
local HttpService = HS
local requestData = (function()
    local transports, seen = {}, {}
    local function add(fn)
        if type(fn) == "function" and not seen[fn] then
            seen[fn] = true
            transports[#transports + 1] = fn
        end
    end
    add(env.request)
    add(request)
    add(env.http_request)
    add(http_request)
    if type(env.http) == "table" then add(env.http.request) end
    if type(http) == "table" then add(http.request) end
    if type(env.syn) == "table" then add(env.syn.request) end
    if type(syn) == "table" then add(syn.request) end
    local function normalize(response, parseBody)
        if type(response) == "string" then response = {Body=response, StatusCode=200} end
        if type(response) ~= "table" then error("Respuesta HTTP inválida.", 0) end
        local code = tonumber(response.StatusCode or response.Status or response.status_code or response.status) or 200
        if code < 200 or code >= 300 then error("HTTP " .. tostring(code), 0) end
        if response.Success == false then error("La petición HTTP falló.", 0) end
        local body = response.Body or response.body
        if type(body) ~= "string" or body == "" then error("Respuesta HTTP vacía.", 0) end
        if parseBody then return parseBody(body) end
        return {StatusCode=code, Body=body, Headers=response.Headers or response.headers}
    end
    return function(options, parseBody)
        local method = tostring(options.Method or "GET"):upper()
        local lastError = "HTTP no disponible en este ejecutor."
        local count = method == "GET" and #transports or math.min(#transports, 1)
        for index = 1, count do
            local ok, value = pcall(function()
                return normalize(transports[index](options), parseBody)
            end)
            if ok then return value end
            lastError = tostring(value)
        end
        if method == "GET" then
            local ok, value = pcall(function()
                return normalize(game:HttpGet(options.Url, true), parseBody)
            end)
            if ok then return value end
            lastError = tostring(value)
        end
        error(lastError, 0)
    end
end)()
local function requestJSON(url, requireResults)
    return requestData({Url=url, Method="GET", Timeout=15,
        Headers={Accept="application/json"}}, function(body)
        body = body:gsub("^\239\187\191", "")
        local data = HttpService:JSONDecode(body)
        if type(data) ~= "table" or (requireResults and type(data.results) ~= "table") then
            error("Respuesta del buscador inválida.", 0)
        end
        return data
    end)
end

local function jsonRead(path,fallback)if type(fileRead)~="function"then return fallback end local ok,data=pcall(function()return HS:JSONDecode(fileRead(path))end)return ok and type(data)=="table"and data or fallback end local function jsonWrite(path,data)if type(fileWrite)~="function"then return false end return pcall(function()fileWrite(path,HS:JSONEncode(data))end)end local function exists(path)if type(fileExists)=="function"then local ok,result=pcall(fileExists,path);return ok and result==true end return false end local function listen(signal,fn)local c=signal:Connect(fn);M.connections[#M.connections+1]=c;return c end local function folders()local make=env.makefolder or makefolder if type(make)~="function"then return end for _,path in ipairs({"Bless Songs","Bless Songs/Musics","Bless Songs/Local Audios","Bless Songs/Roblox IDS","Bless Songs/Internal"})do pcall(make,path)end end folders()M.metadata=jsonRead("Bless Songs/Internal/Tracks.json",{})M.saved=jsonRead("Bless Songs/Internal/BlessMusic.json",{})M.volume=math.clamp(tonumber(M.saved.volume)or 0.65,0,1)M.repeatMode=math.clamp(tonumber(M.saved.repeatMode)or 0,0,2)M.favoriteData=jsonRead("Bless Songs/Internal/Data.json",{{Key="",Favorites={}}})M.favorites={}for _,id in ipairs(M.favoriteData[1]and M.favoriteData[1].Favorites or{})do M.favorites[tostring(id)]=true end local audioIO = (function()
    if not LPH_OBFUSCATED and type(LPH_NO_VIRTUALIZE) ~= "function" then
        LPH_NO_VIRTUALIZE = function(fn) return fn end
    end
    local tbl12={1116352408,1899447441,3049323471,3921009573,961987163,1508970993,2453635748,2870763221,3624381080,310598401,607225278,1426881987,1925078388,2162078206,2614888103,3248222580,3835390401,4022224774,264347078,604807628,770255983,1249150122,1555081692,1996064986,2554220882,2821834349,2952996808,3210313671,3336571891,3584528711,113926993,338241895,666307205,773529912,1294757372,1396182291,1695183700,1986661051,2177026350,2456956037,2730485921,2820302411,3259730800,3345764771,3516065817,3600352804,4094571909,275423344,430227734,506948616,659060556,883997877,958139571,1322822218,1537002063,1747873779,1955562222,2024104815,2227730452,2361852424,2428436474,2756734187,3204031479,3329325298,}
local fn6=bit32.rrotate
local fn7 = LPH_NO_VIRTUALIZE(function(...)local v18=table.pack(...)local n8=0 for i=1,select("#",...)do n8=bit32 .band(n8+select(i,table.unpack(v18,1,v18 .n)),4294967295)end return n8 end)
local fn8 = LPH_NO_VIRTUALIZE(function(arg)local n8=#arg local tbl13={string.byte(arg,1,n8)}local n9=n8*8 tbl13[#tbl13+1]=128 while#tbl13%64~=56 do tbl13[#tbl13+1]=0 end local n10=math.floor(n9/4294967296)local n11=n9%4294967296 for i=24,0,-8 do tbl13[#tbl13+1]=bit32 .band(bit32 .rshift(n10,i),255)end for i=24,0,-8 do tbl13[#tbl13+1]=bit32 .band(bit32 .rshift(n11,i),255)end local n12=1779033703 local n13=3144134277 local n14=1013904242 local n15=2773480762 local n16=1359893119 local n17=2600822924 local n18=528734635 local n19=1541459225 for i=1,#tbl13,64 do local tbl14={}for i2=0,15 do local n20=i+i2*4 tbl14[i2+1]=bit32 .bor(bit32 .lshift(tbl13[n20],24),bit32 .lshift(tbl13[n20+1],16),bit32 .lshift(tbl13[n20+2],8),tbl13[n20+3])end for i2=17,64 do local v18=tbl14[i2-15]local v19=tbl14[i2-2]local rshift=bit32 .rshift local v20=bit32 .bxor(fn6(v18,7),fn6(v18,18),rshift(v18,3))local rshift2=bit32 .rshift local v21=bit32 .bxor(fn6(v19,17),fn6(v19,19),rshift2(v19,10))tbl14[i2]=fn7(tbl14[i2-16],v20,tbl14[i2-7],v21)end local v18=n16 local v19=n17 local v20=n18 local v21=n19 local v22=n12 local v23=n13 local v24=n14 local v25=n15 for i2=1,64 do local bxor=bit32 .bxor local v26=tbl12[i2]local v27=tbl14[i2]local v28=fn7(v21,bit32 .bxor(fn6(v18,6),fn6(v18,11),fn6(v18,25)),bxor(bit32 .band(v18,v19),bit32 .band(bit32 .bnot(v18),v20)),v26,v27)local v29=bit32 .bxor(fn6(v22,2),fn6(v22,13),fn6(v22,22))local band=bit32 .band local v30=bit32 .bxor(bit32 .band(v22,v23),bit32 .band(v22,v24),band(v23,v24))local v31=fn7(v29,v30)local v32=fn7(v25,v28)v21=v20 v25=v24 v20=v19 v24=v23 v19=v18 v23=v22 v18=v32 v22=fn7(v28,v31)end n12=fn7(n12,v22)n13=fn7(n13,v23)n14=fn7(n14,v24)n15=fn7(n15,v25)n16=fn7(n16,v18)n17=fn7(n17,v19)n18=fn7(n18,v20)n19=fn7(n19,v21)end return string.format("%08x%08x%08x%08x%08x%08x%08x%08x",n12,n13,n14,n15,n16,n17,n18,n19)end)
    local nativeHash
    local function addHash(fn)
        if nativeHash or type(fn) ~= "function" then return end
        local ok, digest = pcall(fn, "", "sha256")
        if ok and type(digest) == "string" and digest:lower() ==
            "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855" then
            nativeHash = fn
        end
    end
    if type(env.crypt) == "table" then addHash(env.crypt.hash) end
    if type(crypt) == "table" then addHash(crypt.hash) end
    if type(syn) == "table" and type(syn.crypt) == "table" then addHash(syn.crypt.hash) end
    local digest = LPH_NO_VIRTUALIZE(function(value)
        if nativeHash then return nativeHash(value, "sha256"):lower() end
        return fn8(value)
    end)
    local function check(job)
        if not M.alive or not job.active or job.token ~= M.playingToken then
            error("Reproducción cancelada.", 0)
        end
        if os.clock() >= job.deadline then
            error("La descarga tardó demasiado. Vuelve a intentarlo.", 0)
        end
    end
    local function status(job, message)
        check(job)
        M.toast(message)
    end
    local function call(fn, job, seconds, message)
        check(job)
        local done, values = false, nil
        local worker = task.spawn(function()
            values = table.pack(pcall(fn))
            done = true
        end)
        local deadline = math.min(job.deadline, os.clock() + seconds)
        while not done do
            local valid, reason = pcall(check, job)
            if not valid or os.clock() >= deadline then
                if worker and type(task.cancel) == "function" then pcall(task.cancel, worker) end
                if not valid then error(reason, 0) end
                error(message or "El servidor de audio no respondió. Inténtalo de nuevo.", 0)
            end
            task.wait(0.03)
        end
        check(job)
        if not values[1] then error(values[2], 0) end
        return table.unpack(values, 2, values.n)
    end
    local solve = LPH_NO_VIRTUALIZE(function(salt, difficulty, job)
        local zeros = tonumber(difficulty)
        if type(salt) ~= "string" or not zeros or zeros % 1 ~= 0 or zeros < 0 or zeros > 6 then
            error("El servidor envió una verificación de audio inválida.", 0)
        end
        local prefix = string.rep("0", zeros)
        local base, nonce = salt .. ":", 0
        local deadline = math.min(job.deadline, os.clock() + 18)
        local nextYield = os.clock() + 0.004
        check(job)
        while true do
            if digest(base .. tostring(nonce)):sub(1, zeros) == prefix then return tostring(nonce) end
            nonce = nonce + 1
            local now = os.clock()
            if now >= nextYield then
                check(job)
                if now >= deadline then
                    error("La verificación de audio tardó demasiado. Vuelve a intentarlo.", 0)
                end
                task.wait()
                nextYield = os.clock() + 0.004
            end
        end
    end)
    local endpoint = "https://p.savenow.to"
    local apiKey = "dfcb6d76f2f6a9894gjkege8a4ab232222"
    local cachedToken, expiresAt = nil, 0
    local function headers(token, json)
        local result = {accept="application/json", ["accept-language"]="es-MX,es;q=0.9,en;q=0.7",
            referer="https://en.loader.to/"}
        if token then result.authorization = "Bearer " .. token end
        if json then result["content-type"] = "application/json" end
        return result
    end
    local function json(options, job)
        options.Timeout = 15
        return call(function()
            local response = requestData(options)
            local body = response.Body or response.body
            if type(body) ~= "string" then error("El servidor de audio no devolvió datos.", 0) end
            local data = HttpService:JSONDecode((body:gsub("^\239\187\191", "")))
            if type(data) ~= "table" then error("Respuesta del servidor de audio inválida.", 0) end
            return data
        end, job, 20)
    end
    local function authenticate(job)
        if cachedToken and os.time() < expiresAt - 30 then return cachedToken end
        status(job, "Preparando descarga…")
        local challenge = json({Url=endpoint .. "/api/pow/challenge", Method="GET", Headers=headers()}, job)
        if challenge.salt == nil or challenge.difficulty == nil or challenge.expires_at == nil or challenge.signature == nil then
            error("El servidor no pudo preparar la descarga. Inténtalo de nuevo.", 0)
        end
        local nonce = solve(challenge.salt, challenge.difficulty, job)
        check(job)
        local verified = json({Url=endpoint .. "/api/pow/verify", Method="POST", Headers=headers(nil, true),
            Body=HttpService:JSONEncode({salt=challenge.salt, difficulty=challenge.difficulty,
                expires_at=challenge.expires_at, signature=challenge.signature, nonce=nonce})}, job)
        if verified.success ~= true or type(verified.token) ~= "string" or verified.token == "" then
            error("El servidor rechazó la verificación de audio. Vuelve a intentarlo.", 0)
        end
        check(job)
        cachedToken = verified.token
        expiresAt = tonumber(verified.expires_at) or tonumber(challenge.expires_at) or os.time() + 300
        return cachedToken
    end
    local function links(data)
        local result, seen = {}, {}
        local function add(url)
            if type(url) == "string" and url:match("^https?://") and not seen[url] and #result < 4 then
                result[#result + 1] = url
                seen[url] = true
            end
        end
        add(data.download_url)
        if type(data.alternative_download_urls) == "table" then
            for _, entry in ipairs(data.alternative_download_urls) do
                add(type(entry) == "table" and entry.url or entry)
            end
        end
        return result
    end
    local function resolve(id, job)
        local token = authenticate(job)
        local authHeaders = headers(token)
        status(job, "Preparando audio…")
        local data = json({Url=endpoint .. "/api/v2/download?format=mp3&url=" ..
            HttpService:UrlEncode("https://www.youtube.com/watch?v=" .. id) .. "&apikey=" .. apiKey,
            Method="GET", Headers=authHeaders}, job)
        if data.success == false then
            cachedToken = nil
            error("El servidor no pudo convertir esta canción. Intenta de nuevo.", 0)
        end
        local ready = links(data)
        if #ready > 0 then return ready end
        local progressURL = data.progress_url
        if type(progressURL) == "string" and progressURL:sub(1, 1) == "/" then progressURL=endpoint .. progressURL end
        if type(progressURL) ~= "string" or not progressURL:match("^https?://") then
            error("El servidor no devolvió una descarga de audio.", 0)
        end
        local deadline = math.min(job.deadline, os.clock() + 65)
        while os.clock() < deadline do
            check(job)
            data = json({Url=progressURL, Method="GET", Headers=authHeaders}, job)
            if data.success == false or data.error then
                error("La conversión de audio falló. Intenta con otra canción.", 0)
            end
            ready = links(data)
            if #ready > 0 then return ready end
            local progress = tonumber(data.progress)
            if progress then
                status(job, "Convirtiendo audio · " .. tostring(math.max(0, math.min(99, math.floor(progress / 10)))) .. "%")
            else
                status(job, "Convirtiendo audio…")
            end
            task.wait(1.5)
        end
        error("El servidor tardó demasiado en convertir el audio. Vuelve a intentarlo.", 0)
    end
    return {resolve=resolve, call=call, check=check, status=status, digest=digest}
end)()

local function save()M.saved.likedTracks={}for _,t in pairs(M.tracks)do if M.favorites[t.id]then M.saved.likedTracks[#M.saved.likedTracks+1]={kind=t.kind,id=t.id,name=t.name,artist=t.artist,url=t.url,path=t.path,saved=t.saved}end end local favorites={};for id in pairs(M.favorites)do favorites[#favorites+1]=id end M.favoriteData[1]=M.favoriteData[1]or{Key=""};M.favoriteData[1].Favorites=favorites jsonWrite("Bless Songs/Internal/Data.json",M.favoriteData)jsonWrite("Bless Songs/Internal/Tracks.json",M.metadata)M.saved.volume=M.volume;M.saved.repeatMode=M.repeatMode jsonWrite("Bless Songs/Internal/BlessMusic.json",M.saved)end function M.like(t)M.upsert(t);M.favorites[t.id]=not M.favorites[t.id]or nil if M.favorites[t.id]then M.metadata[t.id]={name=t.name,author=t.artist}end save();if M.render then M.render()end end function M.toast(text)if M.notice then M.notice.Text=text end end local function trackKey(t)return t.kind..":"..tostring(t.id)end function M.upsert(t)t.id=tostring(t.id);t.key=trackKey(t)local old=M.tracks[t.key]if old then for key,value in pairs(t)do old[key]=value end;return old end M.tracks[t.key]=t;return t end function M.scan()if type(fileList)~="function"then return end for _,folder in ipairs({{"Musica","Bless Songs/Musics",".mp3"},{"Local","Bless Songs/Local Audios",".mp3"},{"Roblox","Bless Songs/Roblox IDS",".rbx"}})do local ok,files=pcall(fileList,folder[2])if ok and type(files)=="table"then for _,path in ipairs(files)do local name=tostring(path):match("[^/\\]+$")if name and name:sub(-#folder[3]):lower()==folder[3]then local id=name:sub(1,-#folder[3]-1)if id~="LvvrO6JifEA"and id~="TAn5b0_j64s"then local meta=M.metadata[id]or{}M.upsert({kind=meta.kind or folder[1],id=meta.sourceId or id,path=path,url=meta.url,saved=true,name=meta.name or id,artist=meta.author or(folder[1]=="Local"and"Audio local"or"Biblioteca")})end end end end end end M.scan()for _,t in ipairs(M.saved.imports or{})do if type(t)=="table"and t.id and t.kind then M.upsert(t)end end for _,t in ipairs(M.saved.likedTracks or{})do if type(t)=="table"and t.id and(t.kind=="Musica"or t.kind=="Roblox"or t.kind=="Local")then M.upsert(t);M.favorites[tostring(t.id)]=true end end for id in pairs(M.favorites)do local found=false;for _,t in pairs(M.tracks)do if t.id==id then found=true;break end end local meta=M.metadata[id]if not found and type(meta)=="table"and type(meta.name)=="string"then local kind=id:match("^%d+$")and"Roblox"or(id:match("^https?://")and"Local"or"Musica")M.upsert({kind=kind,id=id,name=meta.name,artist=meta.author or"",url=kind=="Local"and id or nil})end end M.sound=Instance.new("Sound");M.sound.Name="AlaskaMusic";M.sound.Volume=M.volume;M.sound.Parent=game:GetService("SoundService")function M.catalog()local result={}for _,t in pairs(M.tracks)do if M.favorites[t.id]then result[#result+1]=t end end table.sort(result,function(a,b)return tostring(a.name):lower()<tostring(b.name):lower()end)return result end local function validAudio(bytes)
    if type(bytes) ~= "string" or #bytes < 128 then return false end
    local head = bytes:sub(1,128):lower():match("^%s*(.*)") or ""
    return not head:match("^[<{%[]") and not head:match("^error[:%s]")
end
local function performDownload(t, job)
    audioIO.check(job)
    if t.kind == "Roblox" then return "rbxassetid://" .. t.id end
    if t.path and exists(t.path) and type(asset) == "function" then
        local id = audioIO.call(function() return asset(t.path) end, job, 10)
        if type(id) == "string" and id ~= "" then return id end
    end
    if type(fileWrite) ~= "function" or type(asset) ~= "function" then
        error("Tu ejecutor no admite audio local. Usa un ID de Roblox.", 0)
    end
    local urls = t.url and {t.url} or audioIO.resolve(t.id, job)
    local lastError = "No se pudo descargar un archivo de audio válido."
    for _, url in ipairs(urls) do
        audioIO.status(job, "Descargando audio…")
        local ok, bytes = pcall(audioIO.call, function()
            local response = requestData({Url=url, Method="GET", Timeout=20})
            return response.Body or response.body
        end, job, 25)
        audioIO.check(job)
        if ok and validAudio(bytes) then
            local safeId = t.id:gsub("[^%w_-]", ""):sub(1,88)
            local path = (t.kind == "Local" and "Bless Songs/Local Audios/" or "Bless Songs/Musics/") .. safeId .. ".mp3"
            audioIO.status(job, "Guardando audio…")
            local wrote = audioIO.call(function() return fileWrite(path, bytes) end, job, 10)
            if wrote == false then error("No se pudo guardar el audio en tu dispositivo.", 0) end
            audioIO.status(job, "Cargando audio…")
            local id = audioIO.call(function() return asset(path) end, job, 10)
            if type(id) ~= "string" or id == "" then error("Tu ejecutor no pudo abrir el audio descargado.", 0) end
            audioIO.check(job)
            t.path, t.saved = path, true
            M.metadata[safeId] = {name=t.name,author=t.artist,sourceId=t.id,kind=t.kind,url=t.url}
            M.metadata[t.id] = M.metadata[safeId]
            save()
            return id
        end
        if not ok then lastError=tostring(bytes) end
    end
    error(lastError, 0)
end
M.inflight = {}
function M.download(t, token)
    local key = t.key or trackKey(t)
    local previous = M.inflight[key]
    if type(previous) == "table" then previous.active=false end
    local job = {active=true, token=token or M.playingToken, deadline=os.clock()+110}
    M.inflight[key] = job
    local ok, result = pcall(audioIO.call, function() return performDownload(t, job) end, job, 110)
    job.active = false
    if M.inflight[key] == job then M.inflight[key]=nil end
    if not ok then error(result, 0) end
    return result
end
function M.play(t, queue)
    if not t or not M.alive then return end
    M.playingToken = M.playingToken + 1
    local token = M.playingToken
    M.sound:Stop()
    M.sound.SoundId = ""
    M.current, M.loading, M.lastDownloadError = t, true, nil
    M.queue = queue or M.catalog()
    M.toast("Cargando " .. t.name .. "…")
    if M.render then M.render() end
    task.spawn(function()
        local ok, result = pcall(function()
            local id = M.download(t, token)
            if not M.alive or token ~= M.playingToken then error("Reproducción cancelada.", 0) end
            M.sound.SoundId = id
            M.sound.TimePosition = 0
            M.sound.Volume = M.volume
            M.toast("Cargando audio…")
            local deadline = os.clock() + 15
            while not M.sound.IsLoaded do
                if not M.alive or token ~= M.playingToken then error("Reproducción cancelada.", 0) end
                if os.clock() >= deadline then error("El audio se descargó, pero no pudo cargarse. Vuelve a intentarlo.", 0) end
                task.wait(0.05)
            end
            if not M.alive or token ~= M.playingToken then error("Reproducción cancelada.", 0) end
            M.sound:Play()
        end)
        if not M.alive or token ~= M.playingToken then return end
        M.loading = false
        if ok then
            M.toast("")
        else
            M.lastDownloadError = tostring(result)
            M.sound:Stop()
            M.sound.SoundId = ""
            M.toast(M.lastDownloadError:gsub("^.-:%d+: ", ""))
        end
        if M.render then M.render() elseif M.sync then M.sync() end
    end)
end

function M.toggle()if M.loading then M.playingToken=M.playingToken+1;M.loading=false;M.toast("");return end if not M.current then local list=M.catalog();if list[1]then M.play(list[1],list)else M.toast("Busca una canción o agrega un audio.")end;return end if M.sound.Playing then M.sound:Pause()elseif M.sound.SoundId~=""then M.sound:Resume()else M.play(M.current,M.queue)end if M.sync then M.sync()end end function M.step(delta)local queue=M.queue if#queue==0 then queue=M.catalog()end if#queue==0 then return end local index=0;for i,t in ipairs(queue)do if M.current and t.key==M.current.key then index=i;break end end local nextIndex=((index-1+delta)%#queue)+1 if M.shuffle and#queue>1 then nextIndex=math.random(1,#queue);if nextIndex==index then nextIndex=index%#queue+1 end end M.play(queue[nextIndex],queue)end listen(M.sound.Ended,function()if M.alive and M.sync then M.sync()end end)local function videoId(text)
    return text:match("youtu%.be/([%w_-]+)")
        or text:match("[?&]v=([%w_-]+)")
        or text:match("youtube%.com/shorts/([%w_-]+)")
end
function M.search(text)
    text = text:match("^%s*(.-)%s*$")
    if text == "" then return end
    M.searchToken = (M.searchToken or 0) + 1
    local token = M.searchToken
    M.mode = "search"
    M.lastSearchError = nil
    M.toast("Buscando…")
    M.results = {}
    if M.render then M.render() end
    task.spawn(function()
        local ok, result = pcall(function()
            local numeric = text:match("^%d+$") or text:match("rbxassetid://(%d+)")
            if numeric then
                return {{kind="Roblox", id=numeric, name="Roblox " .. numeric,
                    artist="Audio de Roblox", saved=true}}
            end
            local id = videoId(text)
            if text:match("^https?://") and not id then
                return {{kind="Local", id=text, name=text:match("/([^/?]+)%.mp3") or "Audio por enlace",
                    artist="Enlace de audio", url=text, saved=true}}
            end
            if id then
                local loaded, data = pcall(requestJSON,
                    "https://ymp-api.ddns.net/info?url=" .. HS:UrlEncode("https://youtu.be/" .. id))
                data = loaded and data or {}
                return {{kind="Musica", id=id, name=data.Name or data.name or data.title or ("YouTube " .. id),
                    artist=data.Author or data.author or "YouTube"}}
            end
            local data = requestJSON("https://ymp-api.ddns.net/search/youtube/free/" .. HS:UrlEncode(text), true)
            local rows = {}
            for _, r in ipairs(data.results) do
                if type(r) == "table" and r.id then
                    rows[#rows + 1] = {kind="Musica", id=tostring(r.id),
                        name=r.name or r.title or tostring(r.id), artist=r.author or "YouTube", duration=r.duration}
                end
            end
            return rows
        end)
        if not M.alive or token ~= M.searchToken then return end
        if ok then
            for _, t in ipairs(result) do
                local existing = M.tracks[trackKey(t)]
                if existing and existing.path then t.path=existing.path; t.saved=existing.saved end
                t = M.upsert(t)
                M.results[#M.results + 1] = t
                if t.url or t.kind == "Roblox" then
                    M.saved.imports = M.saved.imports or {}
                    local found = false
                    for _, entry in ipairs(M.saved.imports) do
                        if entry.id == t.id then found=true; break end
                    end
                    if not found then
                        M.saved.imports[#M.saved.imports + 1] = {kind=t.kind, id=t.id,
                            name=t.name, artist=t.artist, url=t.url, saved=true}
                    end
                end
            end
            save()
            M.toast(#M.results == 0 and "No se encontraron canciones." or "")
        else
            M.lastSearchError = tostring(result)
            M.toast("No se pudo conectar con el buscador. Intenta de nuevo.")
        end
        if M.render then M.render() end
    end)
end

function M.cleanup()if not M.alive then return end M.alive=false;M.playingToken=M.playingToken+1;M.searchToken=(M.searchToken or 0)+1 for _,c in ipairs(M.connections)do pcall(function()c:Disconnect()end)end M.sound:Stop();M.sound:Destroy();save()end
function uiVisual.mountMusic(parent)
local W, DIM, BG = C(245,245,245), C(163,163,163), C(6,6,6)
for _, child in ipairs(parent:GetChildren()) do
if child:IsA("UIListLayout") or child:IsA("UIPadding") then child:Destroy() end
end
parent.ScrollingEnabled, parent.ScrollBarThickness = false, 0
parent.AutomaticCanvasSize, parent.CanvasSize = Enum.AutomaticSize.None, UDim2.new()
local function new(class, owner, props)
local object = Instance.new(class)
for key, value in pairs(props or {}) do object[key] = value end
object.Parent = owner
return object
end
local function round(object, radius)
new("UICorner", object, {CornerRadius = UDim.new(0, radius or 10)})
end
local function edge(object, alpha)
local stroke = new("UIStroke", object, {ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
Color = W, Transparency = alpha or 0.76, Thickness = 1})
return stroke
end
local function label(owner, text, pos, size, fontSize, color)
return new("TextLabel", owner, {Text = text, Position = pos, Size = size,
BackgroundTransparency = 1, TextColor3 = color or W, TextSize = fontSize or 11,
Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 11})
end
local function button(owner, text, pos, size, fn)
local object = new("TextButton", owner, {Text = text, Position = pos, Size = size,
BackgroundColor3 = C(22,22,22), BorderSizePixel = 0, TextColor3 = W,
Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false, ZIndex = 12})
round(object, 8); edge(object, 0.78)
uiVisual.silverGradient(object, "surface")
object.Activated:Connect(fn)
return object
end
local root = new("Frame", parent, {Name = "AlaskaMusic", Position = UDim2.fromOffset(4,4),
Size = UDim2.new(1,-8,1,-8), BackgroundTransparency = 1, ZIndex = 7})
local heading = label(root, "GARAMA MUSIC", UDim2.new(), UDim2.new(0.7,0,0,21), 13)
heading.Font = Enum.Font.GothamBold
local signature = label(root, "DUELS", UDim2.new(0.7,0,0,0), UDim2.new(0.3,0,0,21), 9, Color3.fromRGB(220,30,40))
signature.TextXAlignment = Enum.TextXAlignment.Right
local search = new("TextBox", root, {Name = "MusicSearch", Position = UDim2.fromOffset(0,28),
Size = UDim2.new(1,-38,0,32), Text = "", PlaceholderText = "Canción, enlace o ID…",
PlaceholderColor3 = DIM, TextColor3 = W, TextSize = 11, Font = Enum.Font.GothamMedium,
ClearTextOnFocus = false, BackgroundColor3 = BG, BorderSizePixel = 0, ZIndex = 10})
round(search, 9); edge(search)
new("UIPadding", search, {PaddingLeft = UDim.new(0,10), PaddingRight = UDim.new(0,8)})
local searchButton = button(root, "", UDim2.new(1,-32,0,28), UDim2.fromOffset(32,32), function() M.search(search.Text) end)
local glass = new("Frame",searchButton,{Position=UDim2.fromOffset(8,7),Size=UDim2.fromOffset(11,11),
BackgroundTransparency=1,BorderSizePixel=0,ZIndex=13})
round(glass,6)
local glassStroke = edge(glass,0.06)
glassStroke:SetAttribute("FunctionalStroke", true)
new("Frame",searchButton,{Position=UDim2.fromOffset(18,19),Size=UDim2.fromOffset(7,2),Rotation=45,
BackgroundColor3=W,BorderSizePixel=0,ZIndex=13})
search.FocusLost:Connect(function(enter) if enter then M.search(search.Text) end end)
local tabs = {}
for index, entry in ipairs({{"search","BUSCAR"},{"likes","♥ LIKES"}}) do
local mode = entry[1]
local tab = button(root, entry[2], UDim2.new((index-1)/2,index==1 and 0 or 3,0,66),
UDim2.new(0.5,-3,0,28), function()
M.mode = mode
if mode == "likes" then M.scan() end
M.render()
end)
tab.TextSize = 10; tabs[mode] = tab
end
local list = new("ScrollingFrame", root, {Name = "Tracks", Position = UDim2.fromOffset(0,102),
Size = UDim2.new(1,0,1,-246), BackgroundTransparency = 1, BorderSizePixel = 0,
ScrollBarThickness = 2, ScrollBarImageColor3 = DIM, CanvasSize = UDim2.new(),
AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
ClipsDescendants = true, ZIndex = 8})
new("UIListLayout", list, {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0,6)})
new("UIPadding", list, {PaddingRight = UDim.new(0,4), PaddingBottom = UDim.new(0,4)})
M.notice = label(root, "", UDim2.new(0,0,1,-138), UDim2.new(1,0,0,24), 9, DIM)
M.notice.TextWrapped = true
local dock = new("Frame", root, {Name = "Player", Position = UDim2.new(0,0,1,-112),
Size = UDim2.new(1,0,0,112), BackgroundColor3 = C(15,15,15), BorderSizePixel = 0, ZIndex = 9})
round(dock, 12); uiVisual.silverGradient(edge(dock,0.45), "edge")
uiVisual.silverGradient(dock, "surface")
local title = label(dock, "Sin reproducción", UDim2.fromOffset(12,8), UDim2.new(1,-24,0,20), 12)
title.Font = Enum.Font.GothamBold
local subtitle = label(dock, "Elige una canción", UDim2.fromOffset(12,30), UDim2.new(1,-24,0,15), 9, DIM)
button(dock, "‹", UDim2.fromOffset(12,52), UDim2.fromOffset(30,30), function() M.step(-1) end).TextSize = 22
local play = button(dock, "▶", UDim2.fromOffset(48,49), UDim2.fromOffset(40,36), M.toggle)
play.Name, play.TextSize = "PlayPause", 16
play.BackgroundColor3, play.TextColor3 = W, BG
button(dock, "›", UDim2.fromOffset(94,52), UDim2.fromOffset(30,30), function() M.step(1) end).TextSize = 22
label(dock, "VOL", UDim2.fromOffset(135,52), UDim2.fromOffset(30,30), 8, DIM)
local currentLike = button(dock, "♡", UDim2.new(1,-40,0,52), UDim2.fromOffset(28,30), function()
if M.current then M.like(M.current) end
end)
currentLike.TextSize = 20
local function slider(owner, pos, size)
local hit = new("TextButton", owner, {Position = pos, Size = size, Text = "",
BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, ZIndex = 13})
hit:SetAttribute("NoPressAnimation", true)
local track = new("Frame", hit, {Position = UDim2.new(0,0,0.5,-2), Size = UDim2.new(1,0,0,4),
BackgroundColor3 = C(47,47,47), BorderSizePixel = 0, ZIndex = 13})
round(track, 3)
local fill = new("Frame", track, {Size = UDim2.fromScale(0,1),
BackgroundColor3 = W, BorderSizePixel = 0, ZIndex = 14})
round(fill, 3); uiVisual.silverGradient(fill, "surface")
return hit, fill
end
local volume, volumeFill = slider(dock, UDim2.fromOffset(169,55), UDim2.new(1,-219,0,24))
volume.Name = "Volume"
local seek, seekFill = slider(dock, UDim2.new(0,12,1,-22), UDim2.new(1,-24,0,18))
seek.Name = "Seek"
local dragging, activePointer
local function adjust(hit, input)
local fraction = math.clamp((input.Position.X-hit.AbsolutePosition.X)/math.max(1,hit.AbsoluteSize.X),0,1)
if hit == volume then
M.volume, M.sound.Volume = fraction, fraction
volumeFill.Size = UDim2.fromScale(fraction,1)
elseif M.sound.TimeLength > 0 then
M.sound.TimePosition = M.sound.TimeLength * fraction
end
end
for _, hit in ipairs({seek,volume}) do
hit.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
dragging, activePointer = hit, input; adjust(hit,input)
end
end)
end
listen(UIS.InputChanged, function(input)
if dragging and (input == activePointer or input.UserInputType == Enum.UserInputType.MouseMovement) then adjust(dragging,input) end
end)
listen(UIS.InputEnded, function(input)
if dragging and (input == activePointer or input.UserInputType == Enum.UserInputType.MouseButton1) then
if dragging == volume then save() end
dragging, activePointer = nil, nil
end
end)
local function clock(value)
value = math.max(0,math.floor(value or 0))
return string.format("%d:%02d",math.floor(value/60),value%60)
end
M.rowRefs = {}
function M.sync()
if not M.alive or not root.Parent then return end
title.Text = M.current and M.current.name or "Sin reproducción"
subtitle.Text = M.current and (clock(M.sound.TimePosition).." / "..clock(M.sound.TimeLength).."  ·  "..tostring(M.current.artist or "")) or "Elige una canción"
play.Text = M.loading and "…" or (M.sound.Playing and "Ⅱ" or "▶")
currentLike.Text = M.current and M.favorites[M.current.id] and "♥" or "♡"
volumeFill.Size = UDim2.fromScale(M.volume,1)
seekFill.Size = UDim2.fromScale(M.sound.TimeLength>0 and math.clamp(M.sound.TimePosition/M.sound.TimeLength,0,1) or 0,1)
for _, ref in ipairs(M.rowRefs) do
if ref.icon.Parent then
local current = M.current and M.current.key == ref.track.key
ref.icon.Text = current and M.loading and "…" or (current and M.sound.Playing and "Ⅱ" or "▶")
ref.edge.Transparency = current and 0.25 or 0.82
end
end
end
function M.render()
if not M.alive or not root.Parent then return end
M.rowRefs = {}
for _, child in ipairs(list:GetChildren()) do if child:IsA("GuiObject") then child:Destroy() end end
local liked = M.catalog()
tabs.likes.Text = "♥ LIKES  "..tostring(#liked)
for mode, tab in pairs(tabs) do
tab.BackgroundColor3 = mode == M.mode and W or C(22,22,22)
tab.TextColor3 = mode == M.mode and BG or DIM
end
local tracks = M.mode == "likes" and liked or M.results
for index, track in ipairs(tracks) do
local t = track
local row = new("Frame", list, {Name = "Track", Size = UDim2.new(1,0,0,49),
BackgroundColor3 = BG, BorderSizePixel = 0, LayoutOrder = index, ZIndex = 9})
round(row, 9)
local stroke = edge(row,0.82)
local hit = new("TextButton", row, {Name = "PlayTrack", Size = UDim2.new(1,-45,1,0),
Text = "", BackgroundTransparency = 1, AutoButtonColor = false, ZIndex = 10})
hit.Activated:Connect(function()
if M.current and M.current.key == t.key then M.toggle() else M.play(t,tracks) end
end)
local icon = label(hit,"▶",UDim2.fromOffset(8,0),UDim2.fromOffset(21,49),12)
icon.TextXAlignment = Enum.TextXAlignment.Center
local name = label(hit,t.name,UDim2.fromOffset(35,5),UDim2.new(1,-39,0,20),11)
name.Font = Enum.Font.GothamBold
label(hit,t.artist or "",UDim2.fromOffset(35,27),UDim2.new(1,-39,0,15),9,DIM)
local heart = button(row,M.favorites[t.id] and "♥" or "♡",UDim2.new(1,-40,0,7),UDim2.fromOffset(33,35),function() M.like(t) end)
heart.Name, heart.TextSize = "LikeTrack", 21
M.rowRefs[#M.rowRefs+1] = {icon=icon,track=t,edge=stroke}
end
if #tracks == 0 then
local message = M.mode == "likes" and "Tus canciones con ♥ aparecerán aquí." or "Busca una canción, pega un MP3 o usa un ID de audio."
local empty = label(list,message,UDim2.fromOffset(8,3),UDim2.new(1,-16,0,64),11,DIM)
empty.TextWrapped, empty.TextTruncate = true, Enum.TextTruncate.None
end
M.sync()
end
function M.layout()
list.Size = UDim2.new(1,0,1,-246)
end
function M.refresh() M.scan(); M.render() end
local elapsed = 0
listen(RunService.Heartbeat,function(dt)
elapsed = elapsed + dt
if elapsed < 0.25 then return end
elapsed = 0
if root.Parent and parent.Visible and (not uiVisual.musicScreen or uiVisual.musicScreen.Enabled) then M.sync() end
end)
listen(root.Destroying,M.cleanup)
M.layout(); M.render()
end
end


-- ===================== VENTANA =====================
do
local musicScreen = Instance.new("ScreenGui")
musicScreen.Name = "MVPHubMusicPlayer"
musicScreen.ResetOnSpawn, musicScreen.IgnoreGuiInset = false, true
musicScreen.DisplayOrder, musicScreen.Enabled = gui.DisplayOrder + 20, false
musicScreen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() if syn and syn.protect_gui then syn.protect_gui(musicScreen) end end)
musicScreen.Parent = gui.Parent
uiVisual.musicScreen = musicScreen
local window = Instance.new("Frame", musicScreen)
window.Name = "MusicWindow"
window.Size, window.Position = UDim2.fromOffset(352, 500), UDim2.fromOffset(20,20)
window.BackgroundColor3, window.BorderSizePixel = Color3.fromRGB(10,8,12), 0
window.ClipsDescendants, window.Active = true, true
Instance.new("UICorner", window).CornerRadius = UDim.new(0,14)
local musicBackground = Instance.new("ImageLabel", window)
musicBackground.Name = "MVPBackgroundImage"
musicBackground.Size = UDim2.fromScale(1,1)
musicBackground.Position = UDim2.fromScale(0,0)
musicBackground.BackgroundTransparency = 1
musicBackground.BorderSizePixel = 0
musicBackground.Image = "rbxassetid://0"
musicBackground.ImageTransparency = 1
musicBackground.ScaleType = Enum.ScaleType.Crop
musicBackground.ZIndex = 0
Instance.new("UICorner", musicBackground).CornerRadius = UDim.new(0,14)
local musicShade = Instance.new("Frame", window)
musicShade.Name = "MVPBackgroundShade"
musicShade.Size = UDim2.fromScale(1,1)
musicShade.BackgroundColor3 = Color3.fromRGB(0,0,0)
musicShade.BackgroundTransparency = 0.45
musicShade.BorderSizePixel = 0
musicShade.ZIndex = 1
Instance.new("UICorner", musicShade).CornerRadius = UDim.new(0,14)
_G.__MVPHubMusicBackground = function(asset, visible)
    if not musicBackground or not musicBackground.Parent then return end
    musicBackground.Image = asset or "rbxassetid://0"
    musicBackground.Visible = visible == true
    musicBackground.ImageTransparency = visible == true and 0.30 or 1
end
local outline = Instance.new("UIStroke", window)
outline.Color, outline.Transparency = Color3.fromRGB(220,30,40), 0.35
uiVisual.silverGradient(outline,"edge")
local scale = Instance.new("UIScale", window)
local viewportConnection, cameraConnection, moveConnection, endConnection, guiConnection
local function fitMusic()
if not window.Parent then return end
local cam = workspace.CurrentCamera
local vp = cam and cam.ViewportSize or Vector2.new(1920,1080)
scale.Scale = math.min(1,math.max(0.2,(vp.X-16)/352),math.max(0.2,(vp.Y-16)/500))
local pos = window.AbsolutePosition
window.Position = UDim2.fromOffset(math.clamp(pos.X,8,math.max(8,vp.X-352*scale.Scale-8)),
math.clamp(pos.Y,8,math.max(8,vp.Y-500*scale.Scale-8)))
end
local function hookMusicCamera()
if viewportConnection then viewportConnection:Disconnect() end
local cam = workspace.CurrentCamera
if cam then viewportConnection = cam:GetPropertyChangedSignal("ViewportSize"):Connect(fitMusic) end
fitMusic()
end
cameraConnection = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(hookMusicCamera)
hookMusicCamera()
local opened = false
uiVisual.openMusic = function()
musicScreen.Enabled = true
fitMusic()
if not opened then
opened = true
local cam = workspace.CurrentCamera
local vp = cam and cam.ViewportSize or Vector2.new(1920,1080)
window.Position = UDim2.fromOffset(math.max(8,(vp.X-352*scale.Scale)/2),
math.max(8,(vp.Y-500*scale.Scale)/2))
end
if uiVisual.music and uiVisual.music.sync then uiVisual.music.sync() end
end
uiVisual.closeMusic = function() musicScreen.Enabled = false end
local handle = Instance.new("TextButton",window)
handle.Name = "MusicDragHandle"
handle.Size = UDim2.new(1,-48,0,40)
handle.BackgroundTransparency, handle.Text = 1, ""
handle.AutoButtonColor, handle.ZIndex = false, 5
local title = Instance.new("TextLabel",handle)
title.Position, title.Size = UDim2.fromOffset(14,0), UDim2.new(1,-20,1,0)
title.BackgroundTransparency, title.Text = 1, "GARAMA MUSIC"
title.Font, title.TextSize = Enum.Font.GothamBold, 14
title.TextXAlignment, title.ZIndex = Enum.TextXAlignment.Left, 6
uiVisual.silverGradient(title,"text")
local close = Instance.new("TextButton",window)
close.Name = "CloseMusic"
close.Size, close.Position = UDim2.fromOffset(28,28), UDim2.new(1,-36,0,7)
close.BackgroundColor3, close.BorderSizePixel = P.BG2, 0
close.Text, close.TextColor3 = "×", P.WHITE
close.Font, close.TextSize = Enum.Font.GothamMedium, 20
close.AutoButtonColor, close.ZIndex = false, 8
Instance.new("UICorner",close).CornerRadius = UDim.new(0,8)
close.Activated:Connect(uiVisual.closeMusic)
local dragging, pointer, start, origin
handle.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
dragging, pointer, start, origin = true, input, input.Position, window.AbsolutePosition
end)
moveConnection = UIS.InputChanged:Connect(function(input)
if not dragging or (input ~= pointer and input.UserInputType ~= Enum.UserInputType.MouseMovement) then return end
window.Position = UDim2.fromOffset(origin.X+input.Position.X-start.X,origin.Y+input.Position.Y-start.Y)
fitMusic()
end)
endConnection = UIS.InputEnded:Connect(function(input)
if input == pointer or input.UserInputType == Enum.UserInputType.MouseButton1 then
dragging, pointer, start, origin = false, nil, nil, nil
end
end)
local body = Instance.new("ScrollingFrame",window)
body.Name = "MusicContent"
body.Position, body.Size = UDim2.fromOffset(8,44), UDim2.new(1,-16,1,-56)
body.BackgroundTransparency, body.BorderSizePixel, body.ZIndex = 1, 0, 2
uiVisual.mountMusic(body)
uiVisual.decorate(musicScreen)
guiConnection = gui.Destroying:Connect(function() if musicScreen.Parent then musicScreen:Destroy() end end)
musicScreen.Destroying:Connect(function()
if viewportConnection then viewportConnection:Disconnect() end
if cameraConnection then cameraConnection:Disconnect() end
if moveConnection then moveConnection:Disconnect() end
if endConnection then endConnection:Disconnect() end
if guiConnection then guiConnection:Disconnect() end
if uiVisual.musicScreen == musicScreen then
uiVisual.musicScreen, uiVisual.openMusic, uiVisual.closeMusic = nil, nil, nil
end
end)
end


-- ===================== BOTON MUSIC EN SETTINGS DE MVP =====================
do
    local function findMVPSettings()
        local roots = {}
        local okCore, core = pcall(function() return game:GetService("CoreGui") end)
        if okCore and core then roots[#roots + 1] = core end
        local okPlayers, players = pcall(function() return game:GetService("Players") end)
        local localPlayer = okPlayers and players and players.LocalPlayer
        if localPlayer then
            local pg = localPlayer:FindFirstChildOfClass("PlayerGui")
            if pg then roots[#roots + 1] = pg end
        end
        for _, root in ipairs(roots) do
            local hub = root:FindFirstChild("MVPHub")
            local main = hub and hub:FindFirstChild("Main")
            local content = main and main:FindFirstChild("Content")
            local settings = content and content:FindFirstChild("Settings")
            if settings then return settings end
        end
        return nil
    end
    local settings = findMVPSettings()
    if settings then
        local old = settings:FindFirstChild("MVPHubMusicRow")
        if old then old:Destroy() end
        local row = Instance.new("Frame")
        row.Name = "MVPHubMusicRow"
        row.Size = UDim2.new(1, 0, 0, 52)
        row.BackgroundColor3 = MVPUI.theme.deep
        row.BackgroundTransparency = 0.3
        row.BorderSizePixel = 0
        row.LayoutOrder = 9999
        row.ZIndex = 7
        row.Parent = settings
        local autoRow
        for _, child in ipairs(settings:GetChildren()) do
            if child:IsA("GuiObject") and child ~= row then
                for _, desc in ipairs(child:GetDescendants()) do
                    if (desc:IsA("TextLabel") or desc:IsA("TextButton")) and desc.Text == "Auto Steal" then
                        autoRow = child
                        break
                    end
                end
                if autoRow then break end
            end
        end
        if autoRow then
            local targetOrder = autoRow.LayoutOrder
            for _, child in ipairs(settings:GetChildren()) do
                if child:IsA("GuiObject") and child ~= row and child.LayoutOrder >= targetOrder then
                    child.LayoutOrder = child.LayoutOrder + 1
                end
            end
            row.LayoutOrder = targetOrder
        end
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 16)
        local stroke = Instance.new("UIStroke", row)
        stroke.Color = MVPUI.theme.line
        stroke.Transparency = 0.82
        stroke.Thickness = 1
        local label = Instance.new("TextLabel", row)
        label.Size = UDim2.new(1, -100, 1, 0)
        label.Position = UDim2.fromOffset(14, 0)
        label.BackgroundTransparency = 1
        label.Text = "Music"
        label.TextColor3 = Color3.fromRGB(245, 245, 248)
        label.Font = Enum.Font.GothamBold
        label.TextSize = 12
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.ZIndex = 8
        local open = Instance.new("TextButton", row)
        open.Name = "Open"
        open.Size = UDim2.fromOffset(100, 32)
        open.Position = UDim2.new(1, -114, 0.5, -16)
        open.BackgroundColor3 = MVPUI.theme.soft
        open.BorderSizePixel = 0
        open.AutoButtonColor = false
        open.Text = "Music Open"
        open.TextColor3 = Color3.fromRGB(8, 8, 10)
        open.Font = Enum.Font.GothamBold
        open.TextSize = 12
        open.ZIndex = 9
        Instance.new("UICorner", open).CornerRadius = UDim.new(0, 16)
        open.Activated:Connect(function()
            if uiVisual.openMusic then uiVisual.openMusic() end
        end)
        MVPUI.theme.bind(function() if not row.Parent then return false end row.BackgroundColor3 = MVPUI.theme.deep stroke.Color = MVPUI.theme.line open.BackgroundColor3 = MVPUI.theme.soft end)
    end
    pcall(function()
        local roots = {}
        local okCore, core = pcall(function() return game:GetService("CoreGui") end)
        if okCore and core then roots[#roots + 1] = core end
        local pg = game:GetService("Players").LocalPlayer:FindFirstChildOfClass("PlayerGui")
        if pg then roots[#roots + 1] = pg end
        for _, root in ipairs(roots) do
            local hub = root:FindFirstChild("MVPHub")
            local main = hub and hub:FindFirstChild("Main")
            local bg = main and main:FindFirstChild("BackgroundImage")
            if bg and _G.__MVPHubMusicBackground then
                _G.__MVPHubMusicBackground(bg.Image, bg.Visible and bg.ImageTransparency < 1)
                break
            end
        end
    end)
end
end