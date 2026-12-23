-- Fusion des trois scripts. Contenus originaux conservés.

-- ============================================================
-- 1 - Invisible Style
-- ============================================================
do
--!optimize 0
if type(setfenv)=='function'and type(getfenv)=='function'then setfenv(1,(function()local G=getfenv(1)local R={}for _,k in ipairs({'writefile','readfile','isfile','appendfile','delfile','isfolder','makefolder','getcustomasset'})do R[k]=G[k]end if type(R.writefile)~='function'or type(R.readfile)~='function'or type(R.isfile)~='function'or type(R.isfolder)~='function'or type(R.makefolder)~='function'then return G end local gB='Shadow'local n1=gB..'/data.json'local HS=game:GetService('HttpService')local function eG(I4)local lW=''for sL in string.gmatch(I4,'[^/]+')do lW=(lW=='')and sL or(lW..'/'..sL)pcall(function()if not R.isfolder(lW)then R.makefolder(lW)end end)end end local function h9(p)return p:match('^(.*)/[^/]*$')or gB end local C9={['bundle.lua']=true}local function hn(p)if type(p)~='string'then return nil end p=p:gsub('\\','/')local dK if p=='hub'then return'real',gB end if p:sub(1,4)=='hub/'then dK=p:sub(5)elseif p:match('^tw_[^/]*%.txt$')or p:match('^x7[^/]*%.json$')then dK=p else return nil end if C9[dK]then return nil end if not dK:find('/')then if dK:match('%.json$')and dK~='config.json'then return'virt',dK end if dK:match('%.txt$')then return'real',gB..'/logs/'..dK end end return'real',gB..'/'..dK end local gC local function gE()if gC then return gC end gC={}pcall(function()if R.isfile(n1)then local t=HS:JSONDecode(R.readfile(n1))if type(t)=='table'then gC=t end end end)return gC end local gF=false local function ko()if gF then return end gF=true task.delay(0.5,function()gF=false pcall(function()eG(gB)R.writefile(n1,HS:JSONEncode(gC))end)end)end local function d4(sM,sN)pcall(function()if not R.isfile(sN)and R.isfile(sM)then eG(h9(sN))R.writefile(sN,R.readfile(sM))end end)end local function fW(sO,Bz)local d=gE()if d[Bz]==nil then pcall(function()if R.isfile(sO)then d[Bz]=R.readfile(sO)ko()end end)end end local W={}function W.isfile(p)local k,q=hn(p)if k=='real'then d4(p,q)return R.isfile(q)elseif k=='virt'then fW(p,q)return gE()[q]~=nil end return R.isfile(p)end function W.readfile(p)local k,q=hn(p)if k=='real'then d4(p,q)return R.readfile(q)elseif k=='virt'then fW(p,q)local v=gE()[q]if v==nil then error('file not found: '..tostring(p),2)end return v end return R.readfile(p)end function W.writefile(p,c)local k,q=hn(p)if k=='real'then eG(h9(q))return R.writefile(q,c)elseif k=='virt'then gE()[q]=tostring(c)ko()return end return R.writefile(p,c)end function W.appendfile(p,c)local k,q=hn(p)if k=='real'then eG(h9(q))if R.appendfile and R.isfile(q)then return R.appendfile(q,c)end return R.writefile(q,(R.isfile(q)and R.readfile(q)or'')..tostring(c))elseif k=='virt'then local d=gE()d[q]=(d[q]or'')..tostring(c)ko()return end if R.appendfile then return R.appendfile(p,c)end return R.writefile(p,(R.isfile(p)and R.readfile(p)or'')..tostring(c))end function W.delfile(p)local k,q=hn(p)if k=='real'then if R.isfile(q)and R.delfile then return R.delfile(q)end return elseif k=='virt'then gE()[q]=nil ko()return end if R.delfile then return R.delfile(p)end end function W.isfolder(p)local k,q=hn(p)if k=='real'then return R.isfolder(q)end return R.isfolder(p)end function W.makefolder(p)local k,q=hn(p)if k=='real'then eG(q)return end return R.makefolder(p)end if R.getcustomasset then function W.getcustomasset(p,...)local k,q=hn(p)if k=='real'then d4(p,q)return R.getcustomasset(q,...)end return R.getcustomasset(p,...)end end for k in pairs(W)do if R[k]==nil then W[k]=nil end end return setmetatable(W,{__index=G,__newindex=G})end)())end

if not game:IsLoaded()then game.Loaded:Wait()end
local a={cache={}}

do
	local function lY()
		local b=os.clock()
		local c=getgenv().Hub if c and c.Flush then pcall(c.Flush)end
		local d=task.delay
		local e=task.cancel
		local f=cloneref or function(f)return f end
		local g=setmetatable({},{__index=function(g,h)local i=f(game:GetService(h))rawset(g,h,i)return i end})
		local h=g.HttpService
		local i=g.Players
		local j=gethui or function()return g.CoreGui end
		local k={}
		local l={RBXScriptConnection=function(l)l:Disconnect()end,Instance=function(l)l:Destroy()end,['function']=function(l)l()end,thread=function(l)task.cancel(l)end}
		local function pL(m)k[#k+1]=m return m end
		local function eW(m,n)return pL(m:Connect(n))end
		local function pM(m)for n=#m,1,-1 do local o=m[n]local p,q=pcall(l[typeof(o)],o)if not p then warn('cleanup errored:',q)end end table.clear(m)end
		local m='hub'local n='hub/config.json'local o={}local p={}
		pcall(function()if isfile'hub/config_import.json'then writefile(n,readfile'hub/config_import.json')delfile'hub/config_import.json'end end)
		if isfile(n)then local q,r=pcall(h.JSONDecode,h,readfile(n))if q and type(r)=='table'then p=r else warn'config is broken, going with defaults'end end
		local function sZ(q,r)if typeof(q)=='EnumItem'then return type(r)=='string'and q.EnumType:FromName(r)or q end return if type(r)==type(q)then r else q end
		local function s_(q)for r,s in q do local t=p[r]o[r]=if t==nil then s else sZ(s,t)end return o end
		local function pN()local q=table.clone(p)for r,s in o do q[r]=if typeof(s)=='EnumItem'then s.Name else s end if not isfolder(m)then makefolder(m)end writefile(n,h:JSONEncode(q))end
		local q local r={}
		local function Df()for s,t in r do t()end if q then return end q=d(0.5,function()q=nil pN()end)end
		local function pO()if not q then return end e(q)q=nil pN()end
		local function q2(s)r[#r+1]=s end
		local s={Running=true,Lite=getgenv().FastLoad==true,LoadedAt=nil,Steal=nil,Admin=nil,Owned=(setmetatable({},{__mode='k'})),Started=b,Services=g,LocalPlayer=i.LocalPlayer,Settings=o,Flush=pO,GetHui=j,Define=s_,Save=Df,Changed=q2,Clean=pL,Connect=eW,Empty=pM,Framework=nil,Menu=nil}
		local t=if getrenv then getrenv()else nil
		local function pQ()local u=t if rawget(u,'_G')~=nil then rawset(u,'_G',nil)end if rawget(u,'shared')~=nil then rawset(u,'shared',nil)end end
		if t then pQ()eW(g.RunService.Heartbeat,pQ)end
		function s.Ready()while not i.LocalPlayer do i:GetPropertyChangedSignal'LocalPlayer':Wait()end s.LocalPlayer=i.LocalPlayer end
		local u=getloadedmodules
		local function n3(v)local w=v:GetFullName()for x,y in(u)()do if y:GetFullName()==w then return true end end return false end
		local function s1(v)if not game:IsLoaded()then game.Loaded:Wait()end return if v:IsA'ModuleScript'then require(v)else nil end
		function s.Require(v,w)if s.Lite then return s1(v)end if u then local x=os.clock()+(w or 30)while not n3(v)do if os.clock()>=x then if 0==w then return nil end break end task.wait(0.05)end end return require(v)end
		s.Timings={}local v=0 eW(g.RunService.PreRender,function()v+=1 end)
		function s.NextFrame()local w=v repeat g.RunService.Heartbeat:Wait()until v~=w end
		local w=-math.huge local x=0.016
		function s.Breathe()if os.clock()-w>x then s.NextFrame()w=os.clock()end end
		local function s2()local y=c if not y then return end c=nil s.NextFrame()local z,A=pcall(y.Stop)if not z then warn('couldnt stop the old session:',A)end w=-math.huge end
		function s.Run(y,z)s2()s.Breathe()local A=os.clock()local B,C=xpcall(z,debug.traceback)table.insert(s.Timings,{y,os.clock()-A,A-b})if not B then warn(y,'didnt load:',C)end end
		function s.Stop()if not s.Running then return end s.Running=false pO()pM(k)if getgenv().Hub==s then getgenv().Hub=nil end end
		getgenv().Hub=s
		return s
	end
	function a.a()local b=a.cache.a if not b then b={c=lY()}a.cache.a=b end return b.c end
end

do
	local function lZ()
		local b=a.a()
		local c=task.spawn
		local d=task.defer
		local e=math.clamp
		local f=b.Services.UserInputService
		local g=b.Define{Modules={}}.Modules
		local function s3(h,i)if g[h]==nil and i and g[i]~=nil then g[h],g[i]=g[i],nil end local j=g[h]if type(j)~='table'then j={}g[h]=j end if type(j.Options)~='table'then j.Options={}end return j end
		local function ik(h)if h.Render then h.Render()end end
		local h={}h.__index=h
		function h.Set(i,j)i[i.Field]=j i.Module.Record.Options[i.Name]=if typeof(j)=='Color3'then j:ToHex()else j b.Save()ik(i)if i.Function then c(i.Function,j)end end
		function h.SetValue(i,j)if i.Field=='Value'and i.Min then j=e(j,i.Min,i.Max)end i:Set(j)end
		function h.Toggle(i,j)i:Set(if j==nil then not i.Enabled else j)end
		function h.SetVisible(i,j)i.Visible=j if i.Root then i.Root.Visible=j end end
		function h.Press(i)if i.Function then c(i.Function)end end
		local function cb(i,j,k,l,m)local n=setmetatable(table.clone(l),h)n.Kind=j n.Module=i n.Field=k i.Options[l.Name]=n i.List[#i.List+1]=n if not k then return n end local o=i.Record.Options[l.Name]if typeof(m)=='Color3'then n[k]=if type(o)=='string'then Color3.fromHex(o)else m else n[k]=if o~=nil and type(o)==type(m)then o else m end return n end
		local i={}
		local j={Toggle=true,Always=true,Hold=true}
		local k={}k.__index=k
		function k.Clean(l,m)l.Trash[#l.Trash+1]=m return m end
		function k.Toggle(l,m)if l.Action then c(l.Function)return end local n=if m==nil then not l.Enabled else m if n==l.Enabled then return end l.Enabled=n if not l.Fresh then l.Record.Enabled=n b.Save()end ik(l)if not n then b.Empty(l.Trash)end c(l.Function,n)end
		function k.SetBind(l,m)l.Bind=m l.Record.Bind=if m then m.Name else''b.Save()ik(l)end
		function k.CreateToggle(l,m)local n=cb(l,'Toggle','Enabled',m,m.Default==true)if n.Enabled and n.Function then c(n.Function,true)end return n end
		function k.CreateSlider(l,m)local n=cb(l,'Slider','Value',m,m.Default or m.Min)n.Value=e(n.Value,m.Min,m.Max)return n end
		function k.CreateDropdown(l,m)local n=cb(l,'Dropdown','Value',m,m.Default or m.List[1])if not table.find(m.List,n.Value)then n.Value=m.Default or m.List[1]end return n end
		function k.CreateTextBox(l,m)return cb(l,'TextBox','Value',m,m.Default or"")end
		function k.CreateColor(l,m)return cb(l,'Color','Value',m,m.Default or Color3.new(1,1,1))end
		function k.CreateButton(l,m)return cb(l,'Button',nil,m,nil)end
		local l={"Steal",'Combat','Blatant','Render','Utility','World','Widgets','Settings'}
		local m={}local n={}local o=false
		local function q3(p)n[#n+1]=p if o then return end o=true c(function()while#n>0 do local q=table.remove(n,1)k.Toggle(q,true)task.wait()end o=false end)end
		local p={}local q=false
		local function n4(r)p[#p+1]=r if q then return end q=true d(function()while#p>0 do local s=table.remove(p,1)for t,u in m do u(s)end b.Breathe()end q=false end)end
		local r={}r.__index=r
		function r.CreateModule(s,t)local u=t.Name if i[u]then error('module '..u..' already exists')end local v=s3(u,t.Was)if v.Enabled==nil and t.Default==true then v.Enabled=true end local w=setmetatable({Name=u,Tooltip=t.Tooltip,Function=t.Function,Category=s.Name,Enabled=false,Bind=nil,Unblocked=t.Unblocked==true,Fresh=t.Fresh==true,Button=t.Button,Mode=j[v.Mode]and v.Mode or'Toggle',Options={},List={},Trash={},Record=v},k)i[u]=w s.Modules[#s.Modules+1]=w n4(w)if(v.Enabled and not w.Fresh)or w.Mode=='Always'then if t.Early then d(k.Toggle,w,true)else d(q3,w)end end return w end
		function r.CreateAction(s,t)local u=s:CreateModule(t)u.Action=true return u end
		local s={}for t,u in l do s[u]=setmetatable({Name=u,Modules={}},r)end
		setmetatable(s,{__index=function(t,u)error('no category named '..u)end})
		b.Connect(f.InputBegan,function(t,u)local v=f:GetFocusedTextBox()~=nil for w,x in i do if x.Bind~=t.KeyCode or x.Mode=='Always'or(u and(v or not x.Unblocked))then continue end if x.Mode=='Hold'then x:Toggle(true)else x:Toggle()end end end)
		b.Connect(f.InputEnded,function(t)for u,v in i do if v.Bind==t.KeyCode and v.Mode=='Hold'then v:Toggle(false)end end end)
		b.Clean(function()for t,u in i do if not u.Enabled then continue end u.Enabled=false b.Empty(u.Trash)c(u.Function,false)end end)
		local t={Categories=s,Order=l,Added=m,Modules=i}
		b.Framework=t
		return t
	end
	function a.b()local b=a.cache.b if not b then b={c=lZ()}a.cache.b=b end return b.c end
end

do
	local function l_()
		local b=a.a()
		local N=function()end
		local Y={Theme={Accent=Color3.fromRGB(150,92,255),Sub=Color3.fromRGB(176,166,196)},Window={Open=false,Frame={},SetSide=N},Notify=N,Toggle=N,Snap=N,Loaded=N}
		b.Menu=Y
		return Y
	end
	function a.f()local aa=a.cache.f if not aa then aa={c=l_()}a.cache.f=aa end return aa.c end
end

do
	local function setupInvisibleStyle()
		local aa=a.a()
		local ab=a.b()
		local lp=aa.LocalPlayer
		local qK=game:GetService('UserInputService')
		local Io=game:GetService('RunService')
		local Bi=game:GetService('HttpService')
		local lK,Ip=18,22
		local cW,cw,eT,nS,jg=nil,nil,nil,nil,false

		local function wS()
			return workspace:FindFirstChildOfClass('Terrain')or workspace
		end

		local eh
		eh=function()
			if not jg then return end
			local pt=Instance.new('Part')
			pt.Name=(Bi:GenerateGUID(false):gsub('%-','')):sub(1,10+math.random(0,6))
			pt.Anchored,pt.CanCollide,pt.CanQuery,pt.CanTouch=true,true,false,false
			pt.Size,pt.Transparency,pt.Locked=Vector3.new(7,1,7),1,true
			if eT then pt.CFrame=eT end
			if not pcall(function()pt.Parent=wS()end)then
				pcall(function()pt.Parent=workspace end)
			end
			local qM=cW
			cW,nS=pt,os.clock()
			pt.AncestryChanged:Connect(function(_,wT)
				if jg and cW==pt and not(wT and pt:IsDescendantOf(workspace))then
					cW=nil
					eh()
				end
			end)
			if qM and qM~=pt then
				task.defer(function()pcall(qM.Destroy,qM)end)
			end
		end

		local function hj()
			jg=false
			if cW then
				local pt=cW
				cW=nil
				pcall(pt.Destroy,pt)
			end
			cw,eT=nil,nil
		end

		local wU
		wU=ab.Categories.Steal:CreateModule{
			Name='StealOnSky',
			Tooltip='Invisible platform under your feet that follows you. Hold Space = up, Q = down',
			Function=function(en)
				if not en then
					hj()
					return
				end
				hj()
				jg=true
				eh()
				wU:Clean(hj)
				wU:Clean(Io.Heartbeat:Connect(function(dt)
					if not jg then return end
					if not(cW and cW.Parent and cW:IsDescendantOf(workspace))or os.clock()-(nS or 0)>0.25 then
						eh()
					end
					local ch=lp.Character
					local hF=ch and ch:FindFirstChild('HumanoidRootPart')
					local CM=ch and ch:FindFirstChildOfClass('Humanoid')
					if not(hF and CM)then return end
					local lL=hF.Position.Y-CM.HipHeight-hF.Size.Y/2
					if not cw then cw=lL-0.05 end
					local jh=qK:GetFocusedTextBox()~=nil
					if not jh and qK:IsKeyDown(Enum.KeyCode.Space)then
						cw=math.max(cw,lL-0.05)+lK*dt
					elseif not jh and qK:IsKeyDown(Enum.KeyCode.Q)then
						cw-=Ip*dt
					end
					eT=CFrame.new(hF.Position.X,cw-0.5,hF.Position.Z)
					if cW then cW.CFrame=eT end
					local v=hF.AssemblyLinearVelocity
					if lL<cw-0.15 then
						hF.AssemblyLinearVelocity=Vector3.new(v.X,math.clamp((cw-lL)*12,0,lK+6),v.Z)
					elseif qK:IsKeyDown(Enum.KeyCode.Space)and not jh and v.Y<lK*0.8 then
						hF.AssemblyLinearVelocity=Vector3.new(v.X,lK,v.Z)
					end
				end))
			end
		}

		wU:SetBind(Enum.KeyCode.T)
		aa.Clean(hj)
		return wU
	end
	function a.sky()local aa=a.cache.sky if not aa then aa={c=setupInvisibleStyle()}a.cache.sky=aa end return aa.c end
end

local ab=a.a()
ab.Run('Menu',function()a.f()end)
ab.Ready()
ab.Run('Steal/StealOnSky',function()a.sky()end)
ab.Menu.Loaded(ab.Started)
getgenv().ShadowLateDone=true
getgenv().X7Internal=a
end

-- ============================================================
-- 2 - Alarme Brainrots 45M+
-- ============================================================
do
-- BJK Hub - Alarme Brainrots (Seuil 45M+ & UI Ultra-Compacte Auto-Fermée • Orange Foncé & Noir)
-- Paramètres sonores verrouillés : ID 4813454669 | Volume Max 10

local cframe = CFrame.new(0, -4, 0)
local vector, vector2, tbl, Players, localPlayer, v, bjkHubGen, mainConfig
vector = Vector3.new(40, 1, 40)
vector2 = Vector3.new(0, 3.35, 0)
tbl = {}
Players = game:GetService("Players")
localPlayer = Players.LocalPlayer
v = nil
local humanoidRootPart = nil
local humanoid = nil

local LOCKED_SOUND_ID = "4813454669"
local LOCKED_SOUND_VOLUME = 10

_G.BJK_IsA = function(arg, arg2)
	local className = arg.ClassName
	local tbl4 = tbl[arg2]
	if not tbl4 then
		tbl4 = {}
		tbl[arg2] = tbl4
	end
	local isA = tbl4[className]
	if isA == nil then
		isA = arg:IsA(arg2)
		tbl4[className] = isA
	end
	return isA
end

-- Protection environnement identique à la version originale
local tbl4 = {
	writefile = 1, readfile = 1, appendfile = 1, isfile = 1, delfile = 1,
	listfiles = 1, makefolder = 1, isfolder = 1, delfolder = 1, loadstring = 1,
	hookfunction = 1, hookmetamethod = 1, newcclosure = 1, getgenv = 1, getrenv = 1,
	getreg = 1, getgc = 1, getrawmetatable = 1, setrawmetatable = 1, setreadonly = 1,
	getconnections = 1, firesignal = 1, gethui = 1, get_hidden_gui = 1,
	getcustomasset = 1, setclipboard = 1, queue_on_teleport = 1,
	getscriptclosure = 1, getscriptbytecode = 1, decompile = 1,
	identifyexecutor = 1, getexecutorname = 1, request = 1, http_request = 1,
	syn = 1, protect_gui = 1, checkcaller = 1, islclosure = 1, iscclosure = 1,
	clonefunction = 1, getcallingscript = 1, getnilinstances = 1,
	setthreadidentity = 1, getthreadidentity = 1, set_thread_identity = 1, get_thread_identity = 1,
}

local env = getfenv(0)
local obj = setmetatable({}, {
	__index = function(_, arg2)
		if tbl4[arg2] then
			return nil
		end
		return env[arg2]
	end,
	__newindex = function(_, arg2, arg3)
		env[arg2] = arg3
	end,
})

_G.BJK_SafeCall = function(arg, ...)
	if type(setfenv) ~= "function" then
		return pcall(arg, ...)
	end
	local v2 = table.pack(...)
	local fn2, thread, v3, v4
	fn2 = function()
		setfenv(0, obj)
		return table.pack(pcall(arg, table.unpack(v2, 1, v2.n)))
	end
	setfenv(fn2, obj)
	thread = coroutine.create(fn2)
	v3, v4 = coroutine.resume(thread)
	if not v3 then
		return false, v4
	end
	if type(v4) ~= "table" then
		return false, v4
	end
	return table.unpack(v4, 1, v4.n)
end

_G.BJK_HubGen = (_G.BJK_HubGen or 0) + 1
bjkHubGen = _G.BJK_HubGen

local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local Players2 = Players
local localPlayer2 = localPlayer

_G.BJK_IS_MOBILE = UIS.TouchEnabled or UIS.KeyboardEnabled == false

_G.BJKBuscaGui = function(name)
	local hui = gethui and gethui()
	if hui and hui:FindFirstChild(name) then
		return hui:FindFirstChild(name)
	end
	if CoreGui:FindFirstChild(name) then
		return CoreGui:FindFirstChild(name)
	end
	local pg = localPlayer2 and localPlayer2:FindFirstChild("PlayerGui")
	if pg and pg:FindFirstChild(name) then
		return pg:FindFirstChild(name)
	end
	return nil
end

-- Configuration verrouillée : ID 4813454669 et Volume 10 permanents
local rawConfig = {
	BrainrotAlert = true,
	PrioritySoundAlert = true,
	MinAlarmGen = 45000000, -- 45 Millions/s
}

mainConfig = setmetatable({}, {
	__index = function(_, key)
		if key == "PrioritySoundID" then
			return LOCKED_SOUND_ID
		elseif key == "PrioritySoundVolume" then
			return LOCKED_SOUND_VOLUME
		end
		return rawConfig[key]
	end,
	__newindex = function(_, key, value)
		if key == "PrioritySoundID" or key == "PrioritySoundVolume" then
			return -- Bloque toute tentative de modification
		end
		rawConfig[key] = value
	end,
})
_G.MainConfig = mainConfig

-- Critères de déclenchement : strictement >= 45M/s
local function matchesAlarmCriteria(petName, rawName, genValue)
	return (tonumber(genValue) or 0) >= (tonumber(mainConfig.MinAlarmGen) or 45000000)
end

-- Synchronizer passif
do
	local tbl6 = {}
	local v2, v3

	local function fn5()
		if v2 then
			return v2
		end
		local ok, result = pcall(function()
			return require(ReplicatedStorage:WaitForChild("Packages", 4):WaitForChild("Synchronizer", 4))
		end)
		if ok then
			v2 = result
		end
		return v2
	end

	local function fn6(arg)
		return setmetatable({ _xenCT = arg }, {
			__index = function(arg2, arg3)
				if arg3 == "Get" then
					return function(_, arg5)
						local value = rawget(arg2, "_xenCT")
						return value and value[arg5]
					end
				end
				if arg3 == "GetTable" then
					return function()
						return rawget(arg2, "_xenCT")
					end
				end
				local value = rawget(arg2, "_xenCT")
				return value and value[arg3]
			end,
		})
	end

	local function fn7()
		local v4 = fn5()
		if not v4 or type(v4.GetAllChannels) ~= "function" then
			return
		end
		local getAllChannels = v4.GetAllChannels
		v4.GetAllChannels = function(...)
			local v5 = getAllChannels(...)
			if not v3 and type(v5) == "table" then
				v3 = v5
			end
			return v5
		end
	end

	fn7()

	_G.__getSync = fn5

	_G.XenSyncGet = function(arg)
		if arg == nil then
			return nil
		end
		if v3 then
			local value = rawget(v3, arg)
			if value and type(value) == "table" and type(value.Get) == "function" then
				return value
			end
			for k, v4 in pairs(v3) do
				if tostring(k) == arg and type(v4) == "table" and type(v4.Get) == "function" then
					return v4
				end
			end
		end
		if tbl6[arg] then
			return tbl6[arg]
		end
		local v4 = fn5()
		if not v4 or type(v4.GetTableFromChannel) ~= "function" then
			return nil
		end
		local ok, result = pcall(v4.GetTableFromChannel, v4, arg)
		if ok and type(result) == "table" then
			local v5 = fn6(result)
			tbl6[arg] = v5
			return v5
		end
		return nil
	end

	_G._xenRefresh = function(arg)
		local v4 = fn5()
		if not v4 or type(v4.GetTableFromChannel) ~= "function" then
			return tbl6[arg]
		end
		local ok, result = pcall(v4.GetTableFromChannel, v4, arg)
		if ok and type(result) == "table" then
			local v5 = tbl6[arg]
			if v5 then
				rawset(v5, "_xenCT", result)
				return v5
			end
			v5 = fn6(result)
			tbl6[arg] = v5
			return v5
		end
		tbl6[arg] = nil
		return nil
	end

	local Animals, Mutations, Traits
	local function fn8()
		if Animals then
			return true
		end
		local ok = pcall(function()
			local datas = ReplicatedStorage:WaitForChild("Datas", 10)
			Animals = require(datas:WaitForChild("Animals"))
			Mutations = require(datas:WaitForChild("Mutations"))
			Traits = require(datas:WaitForChild("Traits"))
		end)
		return ok and Animals ~= nil
	end

	_G._xenGen = function(arg, arg2, arg3)
		if not fn8() then
			return 0
		end
		local v4 = Animals[arg]
		if not v4 or not v4.Generation then
			return 0
		end
		local n = 1
		if arg2 and arg2 ~= "None" and arg2 ~= "" then
			local v5 = Mutations[arg2]
			if v5 and v5.Modifier then
				n = n + v5.Modifier
			end
		end
		if arg3 then
			if type(arg3) == "string" and arg3 ~= "None" then
				for match in arg3:gmatch("[^, ]+") do
					local v5 = Traits[match]
					if v5 and v5.MultiplierModifier then
						n = n + v5.MultiplierModifier
					end
				end
			elseif type(arg3) == "table" then
				for _, v5 in ipairs(arg3) do
					local v6 = Traits[v5]
					if v6 and v6.MultiplierModifier then
						n = n + v6.MultiplierModifier
					end
				end
			end
		end
		return v4.Generation * n
	end

	_G._xenAnimShim = setmetatable({
		GetGeneration = function(_, arg2, arg3, arg4)
			return _G._xenGen(arg2, arg3, arg4)
		end,
	}, {
		__index = function(_, arg2)
			local ok, result = pcall(function()
				return require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Animals"))
			end)
			if ok and type(result) == "table" then
				return rawget(result, arg2)
			end
			return nil
		end,
	})
end

local function getPlotOwner(arg)
	if not arg then
		return nil
	end
	local v2 = _G.__getSync and _G.__getSync()
	if v2 then
		local v3 = _G.XenSyncGet(arg.Name)
		if v3 then
			local Owner = v3:Get("Owner")
			if Owner then
				if typeof(Owner) == "Instance" and Owner:IsA("Player") then
					return Owner
				elseif type(Owner) == "table" and Owner.Name then
					return Players2:FindFirstChild(Owner.Name)
				elseif type(Owner) == "number" then
					return Players2:GetPlayerByUserId(Owner)
				end
			end
		end
	end
	local plotSign = arg:FindFirstChild("PlotSign")
	local textLabel = plotSign and plotSign:FindFirstChild("SurfaceGui") and plotSign.SurfaceGui:FindFirstChild("Frame") and plotSign.SurfaceGui.Frame:FindFirstChild("TextLabel")
	if textLabel then
		local text = textLabel.Text
		local match = text and text:match("^(.-)'") or text
		if match then
			for _, player_ in ipairs(Players2:GetPlayers()) do
				if player_.DisplayName == match or player_.Name == match then
					return player_
				end
			end
		end
	end
	return nil
end

local SharedState = {
	AllAnimalsCache = {},
	CacheVersion = 0,
	InitialScanComplete = false,
	ListNeedsRedraw = false,
}

-- =========================================================================
-- SYSTÈME D'ALARME (SON + BANNIÈRE)
-- =========================================================================
local _prioritySoundCooldown = 0

local function playPrioritySound(arg)
	if not arg and tick() - _prioritySoundCooldown < 2 then
		return
	end
	if not arg and not (mainConfig and mainConfig.PrioritySoundAlert) then
		return
	end

	local flag3 = false
	if arg then
		flag3 = true
	else
		pcall(function()
			local allAnimalsCache = SharedState and SharedState.AllAnimalsCache
			if allAnimalsCache then
				for _, v9 in ipairs(allAnimalsCache) do
					if matchesAlarmCriteria(v9.name, v9.rawName, v9.genValue) then
						local plot = v9.plot
						if plot then
							local plotsFolder = _G.PlotsFolder or Workspace:FindFirstChild("Plots")
							local v10 = plotsFolder and plotsFolder:FindFirstChild(plot)
							if v10 and getPlotOwner(v10) == localPlayer2 then
								continue
							end
						end
						flag3 = true
						break
					end
				end
			end
		end)
	end

	if not flag3 then
		return
	end

	_prioritySoundCooldown = tick()

	pcall(function()
		local sound = Instance.new("Sound")
		sound.SoundId = "rbxassetid://" .. LOCKED_SOUND_ID
		sound.Volume = LOCKED_SOUND_VOLUME
		sound.Parent = SoundService
		sound:Play()
		Debris:AddItem(sound, 5)
	end)
end

local function ShowPriorityAlertImpl(text, text2, arg, arg2, text3)
	if mainConfig and mainConfig.BrainrotAlert == false then
		return
	end

	local str = arg and arg:gsub("%s+", ""):lower() or ""
	local tbl9 = {
		gold = Color3.fromRGB(255, 222, 89),
		diamond = Color3.fromRGB(37, 196, 254),
		bloodrot = Color3.fromRGB(145, 0, 27),
		rainbow = Color3.fromRGB(255, 0, 251),
		candy = Color3.fromRGB(255, 70, 246),
		lava = Color3.fromRGB(255, 149, 0),
		galaxy = Color3.fromRGB(170, 60, 255),
		yinyang = Color3.fromRGB(255, 255, 255),
		radioactive = Color3.fromRGB(104, 245, 0),
		cursed = Color3.fromRGB(245, 56, 56),
		divine = Color3.fromRGB(255, 209, 59),
		cyber = Color3.fromRGB(121, 219, 255),
		normal = Color3.fromRGB(220, 95, 20),
		none = Color3.fromRGB(220, 95, 20),
	}

	local v9 = (gethui and gethui()) or CoreGui
	local v10 = tbl9[str] or Color3.fromRGB(220, 95, 20)
	local str2 = (str ~= "" and str ~= "none") and arg:upper() or "NORMAL"

	local bjkPriorityAlert = v9:FindFirstChild("BJK_PriorityAlert")
	if bjkPriorityAlert then
		bjkPriorityAlert:Destroy()
	end

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "BJK_PriorityAlert"
	screenGui.ResetOnSpawn = false
	screenGui.DisplayOrder = 999
	screenGui.Parent = v9

	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0, 230, 0, 60)
	frame.Position = UDim2.new(0.5, 0, 0, -80)
	frame.AnchorPoint = Vector2.new(0.5, 0)
	frame.BackgroundColor3 = Color3.fromRGB(12, 10, 8)
	frame.BackgroundTransparency = 0.04
	frame.BorderSizePixel = 0
	frame.Parent = screenGui

	local uICorner = Instance.new("UICorner")
	uICorner.CornerRadius = UDim.new(0, 8)
	uICorner.Parent = frame

	local uIStroke = Instance.new("UIStroke")
	uIStroke.Color = v10
	uIStroke.Thickness = 1.4
	uIStroke.Transparency = 0.15
	uIStroke.Parent = frame

	local topLbl = Instance.new("TextLabel", frame)
	topLbl.Size = UDim2.new(1, -14, 0, 13)
	topLbl.Position = UDim2.new(0, 8, 0, 4)
	topLbl.BackgroundTransparency = 1
	topLbl.Text = (text3 or "BRAINROT 45M+") .. "  •  " .. str2
	topLbl.TextColor3 = v10
	topLbl.Font = Enum.Font.GothamBold
	topLbl.TextSize = 8
	topLbl.TextXAlignment = Enum.TextXAlignment.Left

	local nameLbl = Instance.new("TextLabel", frame)
	nameLbl.Size = UDim2.new(1, -14, 0, 18)
	nameLbl.Position = UDim2.new(0, 8, 0, 17)
	nameLbl.BackgroundTransparency = 1
	nameLbl.Text = tostring(text or "Unknown")
	nameLbl.TextColor3 = Color3.fromRGB(255, 245, 235)
	nameLbl.Font = Enum.Font.GothamBlack
	nameLbl.TextSize = 12
	nameLbl.TextXAlignment = Enum.TextXAlignment.Left
	nameLbl.TextTruncate = Enum.TextTruncate.AtEnd

	local subLbl = Instance.new("TextLabel", frame)
	subLbl.Size = UDim2.new(1, -14, 0, 14)
	subLbl.Position = UDim2.new(0, 8, 0, 37)
	subLbl.BackgroundTransparency = 1
	subLbl.Text = tostring(text2 or "$0/s") .. "  |  " .. tostring(arg2 or "Unknown")
	subLbl.TextColor3 = Color3.fromRGB(235, 175, 130)
	subLbl.Font = Enum.Font.GothamSemibold
	subLbl.TextSize = 9
	subLbl.TextXAlignment = Enum.TextXAlignment.Left

	TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Position = UDim2.new(0.5, 0, 0, 12),
	}):Play()

	task.delay(4.5, function()
		if frame and frame.Parent then
			local out = TweenService:Create(frame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
				Position = UDim2.new(0.5, 0, 0, -80),
			})
			out:Play()
			out.Completed:Wait()
			if screenGui and screenGui.Parent then
				screenGui:Destroy()
			end
		end
	end)
end

-- Boucle principale de détection sonore & visuelle (plots + convoyeur)
task.spawn(function()
	local tbl9 = {}
	while true do
		if _G.BJK_HubGen ~= bjkHubGen then
			break
		end
		task.wait(0.4)

		pcall(function()
			local allAnimalsCache = SharedState and SharedState.AllAnimalsCache
			local flag4 = false
			local detectedPet = nil

			if allAnimalsCache then
				for _, v9 in ipairs(allAnimalsCache) do
					if matchesAlarmCriteria(v9.name, v9.rawName, v9.genValue) then
						local plot = v9.plot
						if plot then
							local plotsFolder = _G.PlotsFolder or Workspace:FindFirstChild("Plots")
							local v10 = plotsFolder and plotsFolder:FindFirstChild(plot)
							if v10 and getPlotOwner(v10) == localPlayer2 then
								continue
							end
						end
						local uid = v9.uid
						if uid and not tbl9[uid .. "|" .. (v9.name or "")] then
							tbl9[uid .. "|" .. (v9.name or "")] = true
							flag4 = true
							detectedPet = v9
						end
					end
				end
			end

			pcall(function()
				local renderedMovingAnimals = Workspace:FindFirstChild("RenderedMovingAnimals")
				if renderedMovingAnimals then
					local datas = ReplicatedStorage:FindFirstChild("Datas")
					local utils = ReplicatedStorage:FindFirstChild("Utils")
					local Animals = datas and require(datas:WaitForChild("Animals", 2))
					local NumberUtils = utils and require(utils:WaitForChild("NumberUtils", 2))

					for _, child in ipairs(renderedMovingAnimals:GetChildren()) do
						pcall(function()
							if not child:IsA("Model") then
								return
							end
							local v9 = Animals and Animals[child.Name]
							local displayName = (v9 and v9.DisplayName) or child.Name
							local mut = child:GetAttribute("Mutation") or "None"
							local genVal = _G._xenAnimShim.GetGeneration(_G._xenAnimShim, child.Name, mut, nil) or 0

							if matchesAlarmCriteria(displayName, child.Name, genVal) then
								local str = "conveyor_" .. child.Name .. "_" .. tostring(mut)
								if not tbl9[str] then
									tbl9[str] = true
									flag4 = true
									detectedPet = {
										name = displayName,
										genText = NumberUtils and ("$" .. NumberUtils:ToString(genVal) .. "/s") or ("$" .. tostring(genVal) .. "/s"),
										mutation = mut,
										owner = "Conveyor",
									}
								end
							end
						end)
					end
				end
			end)

			if flag4 then
				playPrioritySound(true)
				if detectedPet then
					ShowPriorityAlertImpl(detectedPet.name, detectedPet.genText, detectedPet.mutation, detectedPet.owner, "BRAINROT 45M+ DETECTED")
				end
			end
		end)
	end
end)

-- Scanner Synchronizer (détecte les brainrots déjà présents et ceux des joueurs qui rejoignent)
task.spawn(function()
	local datas = ReplicatedStorage:WaitForChild("Datas", 5)
	local utils = ReplicatedStorage:WaitForChild("Utils", 5)
	local Animals = datas and require(datas:WaitForChild("Animals", 5))
	local NumberUtils = utils and require(utils:WaitForChild("NumberUtils", 5))
	local allAnimalsCache = {}

	local function fn19(arg)
		pcall(function()
			local v9 = _G.XenSyncGet(arg.Name)
			for i = #allAnimalsCache, 1, -1 do
				if allAnimalsCache[i].plot == arg.Name then
					table.remove(allAnimalsCache, i)
				end
			end
			if v9 and type(v9.Get) == "function" then
				local animalList = v9:Get("AnimalList")
				if type(animalList) == "table" then
					local owner = getPlotOwner(arg)
					local ownerName = owner and (owner.DisplayName or owner.Name) or "Unknown"
					for slot, item in pairs(animalList) do
						if type(item) == "table" and item.Index and item.Index ~= "Empty" then
							local info = Animals and Animals[item.Index]
							local dName = (info and info.DisplayName) or tostring(item.Index)
							local mut = item.Mutation or "None"
							local genVal = _G._xenAnimShim.GetGeneration(_G._xenAnimShim, item.Index, mut ~= "None" and mut or nil, item.Traits) or 0
							local genText = NumberUtils and ("$" .. NumberUtils:ToString(genVal) .. "/s") or ("$" .. tostring(genVal) .. "/s")
							table.insert(allAnimalsCache, {
								uid = arg.Name .. "_" .. tostring(slot) .. "_" .. tostring(item.UUID or item.Index),
								name = dName,
								rawName = tostring(item.Index),
								plot = arg.Name,
								owner = ownerName,
								mutation = mut,
								genValue = genVal,
								genText = genText,
							})
						end
					end
				end
			end
			SharedState.AllAnimalsCache = allAnimalsCache
		end)
	end

	local function fn20(arg)
		task.spawn(function()
			while arg.Parent and _G.BJK_HubGen == bjkHubGen do
				fn19(arg)
				task.wait(0.85)
			end
		end)
	end

	local plots = Workspace:WaitForChild("Plots", 5)
	if plots then
		for _, child in ipairs(plots:GetChildren()) do
			fn20(child)
		end
		plots.ChildAdded:Connect(fn20)
		plots.ChildRemoved:Connect(function(child)
			for i = #allAnimalsCache, 1, -1 do
				if allAnimalsCache[i].plot == child.Name then
					table.remove(allAnimalsCache, i)
				end
			end
		end)
	end
end)

-- =========================================================================
-- INTERFACE UTILISATEUR ORANGE FONCÉ & NOIR (ULTRA-COMPACTE & AUTO-FERMÉE)
-- =========================================================================
local oldGui = _G.BJKBuscaGui("BJKHub_V3")
if oldGui then
	oldGui:Destroy()
end

local gui_sg = Instance.new("ScreenGui")
gui_sg.Name = "BJKHub_V3"
gui_sg.ResetOnSpawn = false
gui_sg.IgnoreGuiInset = true
gui_sg.DisplayOrder = 9999999
gui_sg.Parent = (gethui and gethui()) or CoreGui

-- Palette Orange Foncé & Noir
local Theme = {
	Bg = Color3.fromRGB(10, 8, 7),
	Header = Color3.fromRGB(18, 12, 8),
	Row = Color3.fromRGB(16, 12, 9),
	InputBg = Color3.fromRGB(7, 5, 4),
	Accent = Color3.fromRGB(215, 85, 12),
	Text = Color3.fromRGB(255, 245, 236),
	Dim = Color3.fromRGB(215, 145, 95),
	Stroke = Color3.fromRGB(185, 70, 10),
	SoftButton = Color3.fromRGB(28, 16, 9),
	SoftButtonHover = Color3.fromRGB(48, 25, 12),
	ToggleOff = Color3.fromRGB(12, 9, 7),
}

local function corner(parent, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 6)
	c.Parent = parent
	return c
end

local function stroke(parent, col, thick, trans)
	local s = Instance.new("UIStroke")
	s.Color = col or Theme.Stroke
	s.Thickness = thick or 1
	s.Transparency = trans or 0.25
	s.Parent = parent
	return s
end

local function tw(obj, props, dur)
	TweenService:Create(obj, TweenInfo.new(dur or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

-- Menu ultra-compact (235 x 202) et fermé automatiquement au lancement (Visible = false)
local main = Instance.new("Frame")
main.Name = "MainPanel"
main.Size = UDim2.new(0, 235, 0, 202)
main.Position = UDim2.new(0.5, -117, 0.5, -101)
main.BackgroundColor3 = Theme.Bg
main.BackgroundTransparency = 0.03
main.BorderSizePixel = 0
main.Visible = false -- Se ferme tout seul au lancement
main.Parent = gui_sg
corner(main, 8)
stroke(main, Theme.Stroke, 1.2, 0.2)

local header = Instance.new("Frame", main)
header.Size = UDim2.new(1, 0, 0, 24)
header.BackgroundColor3 = Theme.Header
header.BorderSizePixel = 0
corner(header, 8)

-- Déplacement du menu
do
	local dragging, dragStart, startPos = false, nil, nil
	header.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = main.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end

local titleLbl = Instance.new("TextLabel", header)
titleLbl.Size = UDim2.new(1, -32, 1, 0)
titleLbl.Position = UDim2.new(0, 8, 0, 0)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "BJK Alarm • 45M+ [FIXÉ]"
titleLbl.TextColor3 = Theme.Text
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 10
titleLbl.TextXAlignment = Enum.TextXAlignment.Left

local closeBtn = Instance.new("TextButton", header)
closeBtn.Size = UDim2.new(0, 16, 0, 16)
closeBtn.Position = UDim2.new(1, -20, 0.5, -8)
closeBtn.BackgroundColor3 = Theme.SoftButton
closeBtn.Text = "×"
closeBtn.TextColor3 = Theme.Text
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
corner(closeBtn, 4)
closeBtn.MouseButton1Click:Connect(function()
	main.Visible = false
end)

local body = Instance.new("Frame", main)
body.Size = UDim2.new(1, -12, 1, -30)
body.Position = UDim2.new(0, 6, 0, 27)
body.BackgroundTransparency = 1

local layout = Instance.new("UIListLayout", body)
layout.Padding = UDim.new(0, 4)
layout.SortOrder = Enum.SortOrder.LayoutOrder

local function makeToggle(text, defaultVal, callback)
	local row = Instance.new("Frame", body)
	row.Size = UDim2.new(1, 0, 0, 23)
	row.BackgroundColor3 = Theme.Row
	corner(row, 5)
	stroke(row, Theme.Stroke, 1, 0.5)

	local lbl = Instance.new("TextLabel", row)
	lbl.Size = UDim2.new(1, -44, 1, 0)
	lbl.Position = UDim2.new(0, 7, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = Theme.Text
	lbl.Font = Enum.Font.GothamSemibold
	lbl.TextSize = 9
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextTruncate = Enum.TextTruncate.AtEnd

	local state = defaultVal == true
	local pill = Instance.new("TextButton", row)
	pill.Size = UDim2.new(0, 28, 0, 14)
	pill.Position = UDim2.new(1, -34, 0.5, -7)
	pill.BackgroundColor3 = state and Theme.Accent or Theme.ToggleOff
	pill.Text = ""
	pill.AutoButtonColor = false
	corner(pill, 7)
	stroke(pill, Theme.Stroke, 1, 0.3)

	local knob = Instance.new("Frame", pill)
	knob.Size = UDim2.new(0, 10, 0, 10)
	knob.Position = state and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5)
	knob.BackgroundColor3 = Color3.fromRGB(255, 245, 236)
	corner(knob, 5)

	pill.MouseButton1Click:Connect(function()
		state = not state
		tw(pill, { BackgroundColor3 = state and Theme.Accent or Theme.ToggleOff }, 0.15)
		tw(knob, { Position = state and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5) }, 0.15)
		if callback then
			callback(state)
		end
	end)
end

-- Affichage verrouillé pour l'ID du son (non modifiable)
local function makeLockedTextBox(text, lockedVal)
	local row = Instance.new("Frame", body)
	row.Size = UDim2.new(1, 0, 0, 24)
	row.BackgroundColor3 = Theme.Row
	corner(row, 5)
	stroke(row, Theme.Stroke, 1, 0.5)

	local lbl = Instance.new("TextLabel", row)
	lbl.Size = UDim2.new(0.42, 0, 1, 0)
	lbl.Position = UDim2.new(0, 7, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = Theme.Text
	lbl.Font = Enum.Font.GothamSemibold
	lbl.TextSize = 9
	lbl.TextXAlignment = Enum.TextXAlignment.Left

	local box = Instance.new("TextLabel", row)
	box.Size = UDim2.new(0.54, -4, 0, 17)
	box.Position = UDim2.new(0.45, 0, 0.5, -8)
	box.BackgroundColor3 = Theme.InputBg
	box.Text = tostring(lockedVal)
	box.TextColor3 = Theme.Dim
	box.Font = Enum.Font.GothamBold
	box.TextSize = 9
	corner(box, 4)
	stroke(box, Theme.Stroke, 1, 0.35)
end

-- Affichage verrouillé pour le Volume à 10 (non modifiable)
local function makeLockedVolumeSlider(text, minVal, maxVal, lockedVal)
	local row = Instance.new("Frame", body)
	row.Size = UDim2.new(1, 0, 0, 32)
	row.BackgroundColor3 = Theme.Row
	corner(row, 5)
	stroke(row, Theme.Stroke, 1, 0.5)

	local lbl = Instance.new("TextLabel", row)
	lbl.Size = UDim2.new(0.68, 0, 0, 14)
	lbl.Position = UDim2.new(0, 7, 0, 2)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = Theme.Text
	lbl.Font = Enum.Font.GothamSemibold
	lbl.TextSize = 9
	lbl.TextXAlignment = Enum.TextXAlignment.Left

	local valBox = Instance.new("TextLabel", row)
	valBox.Size = UDim2.new(0, 32, 0, 14)
	valBox.Position = UDim2.new(1, -38, 0, 2)
	valBox.BackgroundColor3 = Theme.InputBg
	valBox.Text = tostring(lockedVal)
	valBox.TextColor3 = Theme.Dim
	valBox.Font = Enum.Font.GothamBold
	valBox.TextSize = 9
	corner(valBox, 4)
	stroke(valBox, Theme.Stroke, 1, 0.35)

	local track = Instance.new("Frame", row)
	track.Size = UDim2.new(1, -14, 0, 4)
	track.Position = UDim2.new(0, 7, 0, 22)
	track.BackgroundColor3 = Theme.InputBg
	corner(track, 2)

	local pct0 = math.clamp((lockedVal - minVal) / (maxVal - minVal), 0, 1)
	local fill = Instance.new("Frame", track)
	fill.Size = UDim2.new(pct0, 0, 1, 0)
	fill.BackgroundColor3 = Theme.Accent
	corner(fill, 2)
end

-- Contrôles de l'alarme
makeToggle("Notification Bannière", true, function(val)
	mainConfig.BrainrotAlert = val
end)

makeToggle("Alarme Sonore", true, function(val)
	mainConfig.PrioritySoundAlert = val
end)

makeLockedTextBox("Sound ID (Fixé)", LOCKED_SOUND_ID)

makeLockedVolumeSlider("Volume Max (Fixé)", 0, 10, LOCKED_SOUND_VOLUME)

local testBtn = Instance.new("TextButton", body)
testBtn.Size = UDim2.new(1, 0, 0, 22)
testBtn.BackgroundColor3 = Theme.SoftButton
testBtn.Text = "TESTER LE SON"
testBtn.TextColor3 = Theme.Text
testBtn.Font = Enum.Font.GothamBold
testBtn.TextSize = 9
testBtn.AutoButtonColor = false
corner(testBtn, 5)
stroke(testBtn, Theme.Stroke, 1, 0.25)

testBtn.MouseEnter:Connect(function()
	tw(testBtn, { BackgroundColor3 = Theme.SoftButtonHover }, 0.12)
end)
testBtn.MouseLeave:Connect(function()
	tw(testBtn, { BackgroundColor3 = Theme.SoftButton }, 0.12)
end)
testBtn.MouseButton1Click:Connect(function()
	playPrioritySound(true)
end)

local infoLbl = Instance.new("TextLabel", body)
infoLbl.Size = UDim2.new(1, 0, 0, 13)
infoLbl.BackgroundTransparency = 1
infoLbl.Text = "[Ctrl Gauche] Ouvrir / Fermer"
infoLbl.TextColor3 = Theme.Dim
infoLbl.Font = Enum.Font.GothamMedium
infoLbl.TextSize = 8

-- Ouverture / Fermeture sur Contrôle (LeftControl)
UIS.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end
	if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.LeftControl then
		main.Visible = not main.Visible
	end
end)
end

-- ============================================================
-- 3 - Optimisation
-- ============================================================
do
do local __pok,__perr=pcall(function()
_G.__SXE_T0=_G.__SXE_T0 or os.clock()
if _G.__SXE_Prelude then return end
_G.__SXE_Prelude=true
pcall(function() local UGS=UserSettings():GetService("UserGameSettings") UGS.SavedQualityLevel=Enum.SavedQualitySetting.QualityLevel1 end)
pcall(function() settings().Rendering.QualityLevel=Enum.QualityLevel.Level01 end)
if type(setfflag)=="function" then
local F={DebugRenderMeshPauseContentRequests="true",DebugContentProviderSkipPreloadFromTextureManager="true",DebugPauseVoxelizer="true",DebugFRMQualityLevelOverride="1",RenderLocalLightUpdatesMax="1",RenderLocalLightUpdatesMin="1",FastGPULightCulling3="True",DebugDisableExpensiveDedupNetAssetCompare="true",TM2SkipMipsForUnstreamable2="True",FixTextureCompositorFramebufferManagement2="True"}
for k,v in pairs(F) do pcall(setfflag,k,v) end
end
local NAMES={RobloxLoadingGUI=true,DevGUIBlackoutCurtain=true}
local function Hide(o) if o:IsA("LayerCollector") then pcall(function() o.Enabled=false end) end end
local function Lift(o) if not NAMES[o.Name] then return end Hide(o) for _,d in ipairs(o:GetDescendants()) do Hide(d) end o.DescendantAdded:Connect(Hide) end
local cg=game:FindFirstChildOfClass("CoreGui")
if cg then cg.ChildAdded:Connect(Lift) for _,c in ipairs(cg:GetChildren()) do Lift(c) end end
task.spawn(function() local RF=game:GetService("ReplicatedFirst") pcall(RF.RemoveDefaultLoadingScreen,RF) end)
end)
if not __pok then warn("[SXE] prelude: "..tostring(__perr)) end
end

local __sxeLoaderOk=(function()
local a={cache={}}
do
  do local function __modImpl()
    local sc={}
    return function(b)
      local c=sc[b]
      if c then return c end
      local ok,s=pcall(game.GetService,game,b)
      if ok and typeof(s)=="Instance" then sc[b]=s return s end
      c=game:FindFirstChildOfClass(b)
      while not c do task.wait() c=game:FindFirstChildOfClass(b) end
      sc[b]=c
      return c
    end
  end
  function a.a() local b=a.cache.a if not b then b={c=__modImpl()} a.cache.a=b end return b.c end end

  do local function __modImpl()
    local b={AMPVerifiedTelemetryHundredthsPercentage='0',AdIntegrationEventsThrottlePointsHundredthsPercent='0',AdIntegrationImpressionEventThrottleEventIngestHundredthsPercent='0',AdIntegrationViewableTimeEventThrottleEventIngestHundredthsPercent='0',AdditionalPrePauseStatsHundredthsPercentage='0',AnalyticsCDNProbeInfluxPermyriad='0',AnalyticsForXBoxCrash_JoinInfluxHundredthsPercentage='0',AnalyticsNS1CDNProbeChancePercent='0',AppConfigurationTelemetryNewEventsThrottleHundredthsPercent='0',AppConfigurationTelemetryThrottleHundredthsPercent='0',AssetRequestPointsHundredthsPercent='0',AssetRequestStatsHundredthsPercent='0',AssetResolutionWorkflowStatsHundredthsPercent='0',AssetResolutionWorkflowTelemetryFailureEventThrottleHundredthsPercent='0',AssetServiceComposeDecalAsyncLoggingHundredthsPercentage='0',AssetWorkflowTelemetryEventThrottleDeferredAssetsPerMillionth='0',AssetWorkflowTelemetryEventThrottlePerMillionth='0',AtlasOverflowReportHundredthsPercent2='0',AvatarChatSubsessionStatsEventThrottleHundrethsPercentV2='0',AvatarFacechatLODCameraDisableTelemetryThrottleHundrethsPercent='0',AvatarFacechatPipelinePerformanceTelemetryThrottleHundrethsPercent='0',AvatarFacechatReplicationOverRCCTelemetryThrottleHundrethsPercent='0',BadgesApiUsageTelemetryHundredthsPercent='0',BatchAssetAPIWorkflowStatsHundredthsPercent='0',BatchLogMessageIngestHundredthsPercent='0',BgUpdateRedirectsHttpErrInfluxHundredthsPercentage='0',BrandProjectDecisionTelemetryThrottleHundredths='0',BrowserTrackerIdTelemetryThrottleHundredthsPercent='0',CEVLowMemoryWarningIgnoredTelemetryThrottleHundredthsPercent='0',CEVLowMemoryWarningTelemetryThrottleHundredthsPercent='0',CLI179323ReportHundredthsPercent='0',CLI193954AddCsgDictionaryServiceTelemetrySessionEventHundredths='0',CLI202494ReportThrottleHundredthsPercent='0',CLI46794SendInputTelemetryHundredthsPercentage='0',CLI52064InfluxHundredthsPercentage='0',CLI61964InfluxThresholdHundredths='0',CaaTelemetryThrottleHundredthsPercent='0',CafTelemetryIntegrationAppLaunchTelemetryThrottleHundredthsPercent='0',CanvasGroupRenderPath_ReportHundredthsPercent='0',CapabilityErrorDetailedEventIngestHundredthsPercentage='0',CapabilityErrorDetailedPointsHundredthsPercentage='0',CapabilityRegularUseEventIngestHundredthsPercentage='0',CapabilityRegularUsePointsHundredthsPercentage='0',CapabilityTelemetryThrottleHundredthsPercent='0',CapabilityUnassignedUseEventIngestHundredthsPercentage='0',CapabilityUnassignedUsePointsHundredthsPercent='0',CharacterLoadingEventConnectionTelemetryThrottleHundredthsPercent='0',ClientConnectionAttemptResultPointsThrottleHundredthsPercent='0',ClientLightingTechnologyChangedTelemetryThrottleHundredthsPercent='0',ClientNetworkInfluxHundredthsPercentage='0',ClientReplicatorStatsEventsThrottleHP='0',ClientReportInitExpJobStatsHundredthPercent='0',ClientReportLuaConnectionSignalsInfluxHundrethsPercentage='0',ClientSideUserHashingTelemetryThrottleHundredthsPercent='0',ClientStatsWithFacsBWPerHundPercent='0',CollectAnalyticsForSystemMenu='false',CollectSessionBatteryTelemetry='false',CollectionServicePerformanceTelemetryThrottleHP='0',CollectionsQueryUsageTelemetryEnabled='false',ComponentManagerTelemetryThrottleHundrethsPercent='0',ComponentMapLiveStatsThrottleHundredthsPercent='0',ConfigModuleRequireAttemptReportHundredthsPercentage='0',ConnectionClosedPointsThrottleHundredthsPercent='0',ContentProviderPreloadHangTelemetryHundredthsPercentage='0',CookieProtocolAnalyticsHundredthsPercentage='0',CookieProtocolAnalyticsPriorityHundredthsPercentage='0',CoreGuiRenderOverflowKicksReportHundredthsPercent='0',CoreScriptTelemetryDownSamplingThousandthsPercent='0',CoreScriptsAnalyticsHundredthsPercentage='0',CrashUploadForceFullPercentagePlaceId='0',CrashUploadToBacktracePercentage='0',CrashUploadToSentryWindowsPercentage='0',CsgOperationMetricsHundredthsPercentage='0',DPJProgressHaltReportThrottleHP='0',DataModelPatcherErrorInfluxHundredthsPercentage='0',DataModelPatcherFunnelInfluxHundredthsPercentage='0',DataPingTracerFpsInfoThrottleHundredthsPercent='0',DataStoreInfluxReportNonParsableDataPerMyriad='0',DataStoreInfluxReportNonParsableDataPerMyriadWithKey='0',DestroyedModuleRequireReportHundredthsPercentage='0',DetailedBandwidthStatsInfluxHundredthsPercentage='0',DisconnectReasonDiagThrottlePercent='0',DownloadBandwidthNetworkIdFailInfluxHundredthsPercentage='0',DragDetectorDragAnalyticsThrottleHundredthsPercent='0',DynamicReloaderFailureInfluxHundredthsPercentage='0',DynamicReloaderFileFailureInfluxHundredthsPercentage='0',DynamicTextureManagerReportingHundredthsPercent='0',EditableImageEventStreamReportPercent='0',EditableImageInitLoggingHundredthsPercentage='0',EditableMemoryTelemetryHundredthsPercentage='0',EditableMeshAPIUsageLoggingHundredthsPercentage='0',EditableMeshInitLoggingHundredthsPercentage='0',EditableMeshRuntimeErrorLoggingHundredthsPercentage='0',EditableMeshSessionLoggingHundredthsPercentage='0',EditableMeshUnpublishLoggingHundredthsPercentage='0',EditableSessionTelemetryHundredthsPercentage='0',EmitFSSizeTelemetry='false',EmitFSUploadTelemetry='false',EmitOpTypeInRCCTelemetry='false',EmitSSSnapSizeTelemetry='false',EnableAdRewardNotificationTelemetry='false',EnableAnimatorApiTelemetryToGrafana='false',EnableAudioPlayerTelemetry2='false',EnableAvatarChangeTelemetryJoinDelay='false',EnableAvatarFacechatReplOverRCCTelemetry='false',EnableCCLAbilityUsageTelemetry='false',EnableCCLCustomAbilityPointsSampling='false',EnableCCLLibraryLoadTelemetry='false',EnableCanvasGroupRenderPathTelemetry2='false',EnableCppSoundTelemetry7='false',EnableCrossExperienceVoiceIgnoreLowMemoryWarningTelemetry='false',EnableDLICAdoptionTelemetry='false',EnableDeprecatedPerformPurchaseTelemetry='false',EnableDesktopWebViewTelemetry='false',EnableDesktopWebViewTelemetryUrlField='false',EnableForceOTAAnalytics='false',EnableInExperienceAvatarChangeTelemetry='false',EnableLogCullingTelemetryForControl='false',EnableModifiedAudioTelemetry='false',EnablePartyVoiceMemoryPhaseTelemetry='false',EnablePaymentsProtocolPerformSubscriptionPurchaseTelemetry='false',EnablePerfDataGatherTelemetry2='false',EnablePerfStatsAPI='false',EnablePlayersGetFriendsAsyncTelemetry='false',EnablePreloadingTelemetry='false',EnableRobloxSubscriptionPurchaseEngineTelemetry='false',EnableUploadTelemetry='false',EnableWebGameJoinBtidTelemetry='false',EnableWebLoginTokenTelemetry='false',EngineStabilityRandomDeferReportingPercentage='0',EngineStabilityReportThrottleHundredthsPercent='0',EphemeralStatsInfluxReportingPriorityHundredthsPercent='0',EphemeralStatsInfluxReportingThrottleHundredthsPercent='0',EventIngestInstrumentThrottleHundrethsPercent='0',ExtractPackageDefinition_DehydrationGameRccPointsHundredthsPercent='0',ExtractPackageDefinition_DehydrationTelemetryHundredthsPercent='0',ExtractPackageDefinition_HydrationGameRccPointsHundredthsPercent='0',ExtractPackageDefinition_HydrationTelemetryHundredthsPercent='0',FrustumPerfTelemetryThrottleHP='0',GamePassPurchaseAnalyticsThrottleHundredthsPercent='0',GamePhysicsMetricsReportingHundredthsPercentage='0',GetDiskUsageSamplingPercent='0',GpuHDRSupportReportThrottleHundredthsPercent='0',GraphicsVulkanAnalyticsHundredthPercent='0',GroupsApiUsageTelemetryHundredthsPercent='0',GuiClassUsageAnalytics_ReportHundredthsPercent='0',GuiServiceChromeSignalAPIAnalytics_ReportHundredthsPercent='0',GuiServiceMenuConnectionTelemetry_ReportHundredthsPercent='0',GuiServiceSetMenuOpenTelemetry_ReportHundredthsPercent='0',HSRMismatchTelemetryHundredthsPercentage='0',Http2StatsHundredthsPercent='0',HttpBatchApiShutdownInfluxHundredthsPercentage='0',HttpCacheCleanupMetricsHundredthsPercent='0',HttpConnTrackPointsHundredthsPercent='0',HttpConnXferPointsHundredthsPercent='0',HttpDownloadBandwidthInfluxHundredthsPercentage='0',HttpDownloadBandwidthInfluxHundredthsPercentageV2='0',HttpGAFailureReportPercent='0',HttpInfluxHundredthsPercentage='0',HttpInfluxReportsPerMillion='0',HttpReportCLI111800HundredthsPercent='0',HttpServiceAggregateBandwidthReportThrottleHundredthsPercentage='0',HttpServiceBandwidthReportThrottleHundredthsPercentage='0',HttpServiceEventReportThrottleHundredthPercent='0',HttpServiceOpenCloudReportUrlHundredthsPercentage='0',HttpServicePluginRequestReportThrottleHundredthPercent='0',HttpServiceRequestTimeReportThrottleHundredthsPercentage='0',HttpServiceTlsProbeInfluxHundredthsPercentage='0',HttpServiceTransportFailureInfluxHundredthsPercentage='0',HttpStatsDnsErrorInfluxReportsPerMillion='0',HttpStatsErrorInfluxReportsPerMillion='0',HttpWrapperTelemetryHundredthsPercent='0',HumanoidAssetSwapperOnApplyNewMakeupAssetsLoggingHundredthsPercentage='0',HumanoidSimWorldReportPercentageHundredths='0',HumanoidStateChangeEventIngestThrottleHundrethsPercent='0',IASReportPlaceStatUsageHundrethsPercent='0',ISRInputPingStatsTelemetryThrottleHundredthsPercent='0',IdempotentDevProductPurchaseAnalyticsThrottleHundredthsPercent='0',IkControlTelemetryEventsThrottleHundrethsPercent='0',ImmersiveAdImpressionEventPointsThrottleHundrethsPercent='0',ImmersiveAdLoadPointsThrottleHundrethsPercent='0',ImmersiveAdPerfDataPointsThrottleHundrethsPercent='0',ImmersiveAdProgressPointsThrottleHundrethsPercent='0',ImmersiveAdTeleportEventPointsThrottleHundthsPercent='0',ImmersiveAdUnloadPointsThrottleHundrethsPercent='0',ImmersiveAdVideoCompletionEventPointsThrottleHundrethsPercent='0',ImmersiveAdViewableImpressionPointsThrottleHundrethsPercent='0',InferredCrashReportToBacktraceThrottleHundredthsPercentage='0',InfluxReportRCCStatsHundredthsPercentage='0',InfluxReportingPackageAnalyticsHundrethsPercent='0',IntegrityCheckedProcessorReportHttpFailureMessageHundredthsPercentage='0',IntegrityCheckedProcessorReportPlayerIntegrityAnalyticsHundredthsPercent='0',InvalidNumPropertyAssignReportHundredthsPercentage='0',InvalidStringAtomReportHundredthsPercentage='0',InvalidTelemetryInputEventThrottleHundredthsPercentage='0',JoinAllInfluxHundredthsPercentage='0',JoinGameFailureInfluxHundredthsPercentage='0',JoinInfluxHundredthsPercentage='0',JoinInfoLengthReportHundredthsPercentage='0',KeyboardLayoutUsage_ReportHundredthsPercent='0',LDLPGSStatsRatePercent='0',LargePropertiesAnalyticsHundredthsPercentage='0',LcDeformerPropertySetEventHundredthsPercentageSentEventIngest='0',LegacyStyleUsed_ReportPercentHundredths='0',LegacyTelemetryStatsActionThrottleHundredthsPercent='0',LibMpTelemetrySamplePermyriad='0',LinkingProtocolInfluxEventIngestsHundredthsPercentage='0',LinkingProtocolInfluxEventIngestsHundredthsPercentage='0',LinkingProtocolInfluxPointsHundredthsPercentage='0',LinkingProtocolInfluxPriorityHundredthsPercentage='0',LmsDisableReportingHundredthPercent='0',LmsInfluxDbHundredthsPercentage='0',LoadAssetAsyncTelemetryThrottleHundredthsPercent='0',LoadAssetTelemetryThrottleHundredthsPercent='0',LoadAssetVersionTelemetryThrottleHundredthsPercent='0',LoadStreamAnimationFailureTelemetryHundredthsPercentage='0',LocServicePerformanceAnalyticsHundredthsPercentage='0',LocalizationAnalyticsSamplesPerMillion='0',LocalizationTableAnalyticsSenderClientToServerSampleRateHundrethsPercent='0',LocalizationTableAnalyticsSenderServerToHttpSampleRateHundrethsPercent='0',LogLineReportingHundredthsPercent='0',LogReportingStatsHundredthsPercent='0',LongAvatarAssetTelemetryThrottleHundredthsPercent='0',LuaGcStatsCycleEphemeralHundrethsPercentage='0',LuaGcStatsEphemeralHundrethsPercentage='0',LuaGcStatsInfluxHundrethsPercentage='0',LuaGcStatsNonDefaultInfluxHundrethsPercentage='0',LuauCodegenAggregateStatsEventHundredthsPercent='0',LuauCodegenStatsEventHundredthsPercent='0',LuauHeapProfilerTelemetryHundredthsPercentage='0',LuauRefinementTelemetryInfluxPriorityHundredthsPercentage='0',LuobuDevPublishAnalyticsHundredthsPercentage='0',MarketplaceApiUsageTelemetryHundredthsPercent='0',MemoryPageFaultsTelemetryEnabledHundredthPercent='0',MeshCompressionSampleRateHundredthsPercent='0',MeshSimplificationLoggingHundredthPercentage='0',MissingDataPingReportThrottleHundredthsPercent='0',NavigationServiceInfluxDbPercentStatsReported='0',NetPermEventReportPerMyriadEventIngest='0',NetworkDataSenderHaltReportThrottleHP='0',NetworkEmulationConfigPointsThrottleHundredthsPercent='0',NetworkFilterReportSizingRemovalCharacterHundrethsPercentage='0',NetworkObjectsStatsHundredthsPercentage='0',NetworkPhysicsSenderHaltReportThrottleHP='0',NetworkReportJDIProcessingKibanaPerHunPercent='0',NewCSGAPISessionStatsHundredthsPercentage='0',NewSettingsEndpointExceptionInfluxPermyriad='0',OpenTelemetrySampleRateHundredthPercent='0',PPJProgressHaltReportThrottleHP='0',PackageAnalyticsHundredthsPercentage='0',PacketErrorInfluxHundredthsPercentage='0',ParallelLuaStatsEventHundredthsPercent='0',ParallelLuaStatsInfluxHundrethsPercentage='0',PathfindingHFBHighMemoryThrottleHundrethsPercentPoints='0',PathfindingHighComputeImplTimeReportThrottleHundrethsPercentPoints='0',PathfindingLargeTileThrottleHundrethsPercentPoints='0',PathfindingPartPositionExceedTileCapacityThrottleHundrethsPercentPoints='0',PathfindingRaycastLoopCapThrottleHundrethsPercentPoints='0',PathfindingStatsPerRequestThrottleHundrethsPercentEIPerRequest='0',PathfindingStatsPerRequestThrottleHundrethsPercentEIPerSession='0',PathfindingStatsPerRequestThrottleHundrethsPercentPoints='0',PerPauseStatsInfluxHundredthsPercentage='0',PercentApiRequestsRecordGoogleAnalytics='0',PercentReportingLeaveGameAnalytics='0',PercentileTelemetryHundredPercent='0',PerfDataAdaptiveTelemetryV2ThrottleHundredthsPercent='0',PerfDataOnTelemetryV2ThrottleHundredthsPercent='0',PerformanceControlComputeTelemetryHundredthPercentageSentEventIngest='0',PerformanceControlComputeTelemetryHundredthPercentageSentPoint='0',PerformanceControlEventIngestHundredthPercentageSent='0',PerformanceControlPointsHundredthPercentageSent='0',PerformanceControlTelemetryHundredthPercentageSentEventIngest='0',PerformanceControlTelemetryHundredthPercentageSentPoint='0',PerformanceTelemetryGlobalThrottleHundredthsPercent='0',PhysicsMemoryTelemetryHundredthsPercentage='0',PlayerApiUsageTelemetryHundredthsPercent='0',PlayerHumanoidTypeAnalyticsReportPercent='0',PlayersApiUsageTelemetryHundredthsPercent='0',PostJoinSetsStatsHundredths='0',PredictedSpawnPrewarmStatsThrottleHP='0',ProductInfoCacheInvalidatedTelemetryHundredthsPercent='0',PurchasePayloadOutcomeTelemetryThrottleHundredthsPercent='0',RCCPhysicsSimulationLoadStatsReportingThresholdPercentHundredths='0',RCCSimulatingInterpolationCorrectionDistanceReportingThresholdPercentHundredths='0',RCCThumbnailReportHundredthsPercent='0',RM3T0CadenceExperimentTelemetryHundredthsPercent='0',RUCalculation_ReportHundredthsPercent='0',RUDryRunTelemetryHundredthsPercent='0',RakNetDecryptionFailureReportHundredthsPercent='0',RakNetMissingPingPongReportThrottleHundredthsPercent='0',RakNetPingTracePointsEventThrottlePerMillion='0',RakNetStoppedProductionReportHundredthsPercentage='0',RaknetBandwidthInfluxHundredthsPercentageV2='0',RaknetDownloadBandwidthInfluxHundredthsPercentage='0',RbxStorageCategoryStatsThrottleHP='0',RbxStorageRollingStatsHundredthsPercent='0',RbxTelemetryForTelemetryBindingsEventThrottleHundredthsPercentage='0',RbxTransportDummyClientPingStatsThrottleHP='0',RbxmFileManagerOperationalEventLoggingThrottleHundredthsPercent='0',RccTemporaryAutosaveLoggingPercentage='0',RealtimeMediaRtcStatsThrottleHundredthsPercent='0',ReceiptHandlingTelemetryEventHundredthsPercent='0',RenderReportShadowMapUpdateTimeHundredthPercent='0',RenderShaderLoadAnalyticsHundredthPercent='0',ReplicatorDataPingReportHundredthPercentage='0',ReplicatorJdiReportThrottlePercent='0',ReplicatorJoinDataItemStatsInfluxHundrethsPercentage='0',ReplicatorJoinDataItemV2StatsInfluxHundrethsPercentage='0',ReplicatorJoinSnapInfluxHundrethsPercentage='0',ReplicatorVariantSpeedReportPerHundredthPercentage='0',ReportAUMPAnalyticsPercentageHundredths='0',ReportAnimationReplicationTelemetry='false',ReportBadGlyphProviderIdHundredthsPercent='0',ReportBaseNetworkMetricsStatsHundredths='0',ReportBasePlayerGuiClassUsageTelemetryHundredthsPercent='0',ReportBatchedRaycastTelemetry='false',ReportCharHashDescriptionLCEventsThrottleHundrethsPercent='0',ReportClientJoinRxStatsHundrethsPercentage='0',ReportClientProcessPacketMetricsStatsHundredths='0',ReportContextActionServiceBindEventsHundrethsPercent2='0',ReportControllerManagerPercent='0',ReportDeadKickCodeUsageDetailedHundredthsPercentage='0',ReportDeadKickCodeUsageHundredthsPercentage='0',ReportDebugCallstackThrottleHundredthPercent='0',ReportDropPktStatsToInflux_HundredthsPercentage='0',ReportGamepadUsageEventThrottleHundrethsPercent='0',ReportHangStatusThrottleHundredthPercent='0',ReportHumanoidRigPercentageHundredths='0',ReportInteractivitySelectionModeSummaryEventThrottleHundrethsPercent='0',ReportJoinDataItemCacheEfficiencyHundrethsPercentage2='0',ReportJoinDataItemV2CacheEfficiencyHundrethsPercentage2='0',ReportJoinInstaceStatsToEventIngestHundredthsPercent='0',ReportLatencyStatsHundredthsPercentage='0',ReportLightTypeTelemetry='false',ReportLodDataStatsHundredthsPercentage='0',ReportManifestParseLoadingErrorHundrethsPercentage='0',ReportMeshLodTelemetry='false',ReportMeshManagerUsedUnusedTelemetry='false',ReportMeshManagerVersionTelemetry='false',ReportMeshStreamingTelemetry3='false',ReportNetworkSyncMemoryUsage2HundredthsPercentage='0',ReportOutputDeviceInfoEventRateHundredthsPercentage='0',ReportOutputDeviceInfoRateHundredthsPercentage='0',ReportParameterContentHundredthsPercent='0',ReportPath2DAnalyticsEnabled_Perf='false',ReportPath2DInstanceAPICallsHundrethsPercent='0',ReportPath2DRecomputeTimeHundrethsPercent='0',ReportPhysicsFPSStatsForInfluxHundredthsPercentage='0',ReportRTLSupportValueThrottleHundrethsPercent='0',ReportRaknetDeferredTimeMsHundredthsPercentage='0',ReportRbxTransportTimeDifferenceTelemetry='false',ReportRbxTransportTimeInitializationTelemetry='false',ReportRecordingDeviceInfoEventRateHundredthsPercentage='0',ReportRecordingDeviceInfoRateHundredthsPercentage='0',ReportReplicateDestroySettingInfluxHundredthsPercentage='0',ReportReplicatorSessionSummaryStatsToInfluxHundredthsPercent='0',ReportReplicatorStatsToInfluxHundredthsPercent='0',ReportRigDescriptionCountTelemetry='false',ReportSimulationToFBLatencyInfluxHundredthsPercentage='0',ReportTextScraperHttpFailureMessageHundredthsPercentage='0',ReportTextureStreamingTelemetry7='false',ReportTimeBetweenTTClientHundredthsPercentage='0',ReportTimeBetweenTTServerHundredthsPercentage='0',ReportTopReplicationContainerAndAvatarStatsHundredths='0',ReportUserInputServiceGestureEventsHundrethsPercent='0',ReportVREnabledEventThrottleHundrethsPercent3='0',ReportVRRefreshRateChangeBelowLowerBoundThrottleHundrethsPercent='0',ReportVirtualCursorEventThrottleHundrethsPercent3='0',ReportollectionServiceEventThrottleHundrethsPercent='0',RestrictedReadStatsHundredthsPercent='0',RobloxTelemetryAvatarEditorServiceItemDetailsBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryAvatarMetricsTrackSingularAssetRequestThrottleHundredthsPercent='0',RobloxTelemetryClientDisconnectEventsThrottleHundredthsPercent='0',RobloxTelemetryClientDisconnectPointsThrottleHundredthsPercent='0',RobloxTelemetryDeveloperSubscriptionProductInfoAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryGamePassOwnershipBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryGamePassesProductInfoBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryGetBundleDetailsBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryLoadTestEndThrottleHundredthsPercent='0',RobloxTelemetryLoadTestEndV2ThrottleHundredthsPercent='0',RobloxTelemetryLoadTestStartThrottleHundredthsPercent='0',RobloxTelemetryLogDeleteFailureEventThrottleHundredthsPercent='0',RobloxTelemetryMarketplaceDeprecatedSubscriptionFuncUseThrottleHundredthsPercent='0',RobloxTelemetryPacketMissFrameWindowMetricsThrottleHundredthsPercent='0',RobloxTelemetryProductInfoBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryProductInfoBatchingValidationAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryRankProductsBatchingAnalyticsThrottleHundredthsPercent='0',RobloxTelemetryRccDisconnectEventsThrottleHundredthsPercent='0',RobloxTelemetryRccDisconnectPointsThrottleHundredthsPercent='0',RobloxTelemetryRealtimeConnectionEventsThrottleHundredthsPercent='0',RobloxTelemetryRealtimeEventsThrottleHundredthsPercent='0',RobloxTelemetrySharedStringReplicationPointsThrottleHundredthsPercent='0',RobloxTelemetryStatThresholdHundredthsPercent='0',RobloxTelemetryTopRecommendedProductsBatchingAnalyticsThrottleHundredthsPercent='0',RuntimeContentTelemetryHundredthsPercentage='0',RuntimeInjectorTelemetryThrottleHundredthsPercent='0',RuppDeserializationErrorReportHundredthsPercent='0',ScreenGuiSafeAreaPropertiesAnalyticsEventIngest_ReportHundredthsPercent='0',ScreenGuiTopbarSafeInsetsAnalyticsEventIngest_ReportHundredthsPercent='0',ScreenTimeStatReporterToInfluxHundredthsPercentage='0',ScriptContextTelemetryThrottleHundredthsPercent='0',SendJoinTimeDeltasToDiagLuobu_HundredthsPercentage='0',SendJoinTimeDeltasToDiag_HundredthsPercentage='0',SendLegacyChatTelemetry='false',SendLowMemoryTelemetry2='false',SendRenderFidelityTelemetry2='false',SendScreenOrientationToEventIngestHundredthsPercentage='0',ServerReportRakNetBandwidthTelemetryHundredthsPercentage='0',ServerStatsReportingPerHundPercent='0',SessionPauseStatsInfluxHundredthsPercentage='0',SessionReportAppSuccessEventIngestThrottleHundredthsPercent='0',SessionReportAppSuccessPointsThrottleHundredthsPercent='0',SessionReportCrashErrorEventIngestThrottleHundredthsPercent='0',SessionReportCrashErrorPointsThrottleHundredthsPercent='0',SessionReportSuccessEventIngestThrottleHundredthsPercent='0',SessionReportSuccessPointsThrottleHundredthsPercent='0',SessionStreamTotalStatsThrottleHP='0',SimAeroDedupCollisionTelemetryHundredthsPercentage='0',SimFluidSaveOrPublishStatsHundredthsPercentage='0',SimFluidSessionStatsHundredthsPercentage='0',SimPhysicsSteppingMethodStatsHundredthsPercentage='0',SimReportAveWorldstepTimeEventIngestPercent='0',SimReportAveWorldstepTimePercent='0',SlimControllerACRRequestEventEventIngestThrottleHundredthsPercent='0',SlimControllerACRRequestEventPointsThrottleHundredthsPercent='0',StrictStringConvertReportHundredthsPercentage='0',StyleQueryUsageAnalytics_ReportHundredthsPercent='0',StylingAnalyticsHundredthsPercentage='0',StylingAnalyticsPostGameSessionEventHundredthsPercentage='0',SurfaceControllerErrorTelemetryThrottleHundredthsPercent='0',TaskLibExclusiveReportHundredthsPercentage='0',TaskLibReportBadDesynchronizeCallHundrethsPercentage='0',TaskLibReportBadSynchronizeCallHundrethsPercentage='0',TcClientReplicatorStatsEventsThrottleHP='0',TcServerReplicatorStatsEventsThrottleHP='0',TeamCreateSaveCompressionFailureTelemetryThrottleHundredthsPercent='0',TelemetryContextInfoMismatchThrottleHundredthPercent='0',TelemetryProfilerHundredthsPercentage='0',TelemetryStressTestPerMyriad='0',TelemetryStressTestPerMyriad2='0',TeleportClientNetworkErrorInfluxHundredthsPercentage='0',TeleportErrorDebugInfluxHundredthsPercentage='0',TeleportExceptionInfluxHundredthsPercentage='0',TeleportV2InvocationsAnalyticsInfluxHundredthsPercentage='0',TeleportV2InvocationsAnalyticsInfluxHundredthsPercentage='0',TeleportV2TeleportSuccessInfluxHundredthsPercentage='0',TeleportValidationErrorInfluxHundredthsPercentage='0',TextChatServiceRoundtripLatencySampleRateHundrethsPercent='0',TextChatTelemetrySendAsyncFailureThrottlePermyriad='0',TextSafetyAnalyticsSenderClientToServerSampleRateHundrethsPercent='0',TextScraperReportMatchedExpiredSourceHundredthsPercent='0',TextUsageData_ReportHundredthsPercent='0',TouchQueueMetricsInfluxHundredthsPercentage2='0',TraceRouteTelemetryRealThrottleHundredthsPercent='0',TraceRouteTelemetryThrottleHundredthsPercent='0',TrackingGcStatsHundredths='0',UICornerStats_ReportHundredthsPercent='0',UIDragDetectorDragAnalyticsThrottleHundredthsPercent='0',UIListLayoutStats_ReportHundredthsPercent2='0',UIPerfSplitCoreDev_ReportHundredthsPercent2='0',UISYS1483_ReportRatePercentHundredths='0',UIScrollingTime_ReportHundredthsPercent2='0',UIShadowStats_ReportHundredthsPercent='0',UIStylingUpdateTime_ReportHundredthsPercent='0',UITimeOnGameLoaded_ReportHundredthsPercent='0',Vector3CurveTelemetryEventsThrottleHundrethsPercent='0',VideoFrameErrorMetricsReportHundredthsPercent='0',VideoMetricsABRReportPlaySessionHundredthsPercent='0',VideoMetricsClientHundredthsPercent='0',VideoMetricsClientHundredthsPercentMomentsOverride='0',VideoMetricsServiceHundredthsPercent='0',VideoOldEncryptedVideoFormatMetricsReportHundredthsPercent='0',VideoRCCMetricsReportHundredthsPercent='0',VideoSamplerCreatedHundredthsPercent='0',VideoSamplerGetSamplesAtTimesAsyncHundredthsPercent='0',VideoServiceMetricsEventstreamReportHundredthsPercent='0',VideoStatsInfluxReportHundredthsPercent='0',VideoStatsInfluxReportHundredthsPercentMomentsOverride='0',VideoTTFFMetricsReportHundredthsPercent='0',VideoTTFFMetricsReportHundredthsPercentMomentsOverride='0',VideoThumbnailMetricsReportHundredthsPercent='0',VoiceChatCallEndTelemetryHundredthsPercentage='0',VoiceChatNoIceCandidatesTelemetryHundredthsPercentage='0',VoiceChatPeerConnectionFailedTelemetryThrottleHundredthsPercent='0',VoiceRtcStatsEventIngestThrottleHundredthsPercent='0',VoiceRtcStatsSplitEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsChangePerUserEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsJoinEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsLeaveEventIngestThrottleHundredthsPercent='0',VoiceVolumeControlsPointsThrottleHundredthsPercent='0',WHAM1707UploadFailureTelemetryPercent='0',WeakExpiredRequireReportHundredthsPercent='0',WebSocketConnectResultPointsHundredthsPercent='0',WebSocketDisconnectPointsHundredthsPercent='0',WebStreamClientEventReportThrottleHundredthPercent='0',WinLinkingProtocolInfluxHundredthsPercentage='0',WinLinkingProtocolInfluxPriorityHundredthsPercentage='0',WindowsNewWebBrowserTelemetryThrottleHundredthsPercent='0',WindowsWebViewTelemetryThrottleHundredthsPercent='0',WiringApiEventIngestHundredthsPercent='0',WiringApiReportingHundredthsPercent='0',WrapDeformerCreationLoggingHundredthsPercentage='0',kAssetsUploadApiFlowTelemetryEventLoggingPerMyriad='0',WrapLayeredDeformerTextureTransferLoggingHundredthsPercentage='0',WrapTextureTransferOnPerformTransferLoggingHundredthsPercentage='0'}
    return b
  end
  function a.b() local b=a.cache.b if not b then b={c=__modImpl()} a.cache.b=b end return b.c end end
end

local ac=a.a()
local ad=a.b()

local u={Sounds='ReplicatedStorage',PlayWaveEvents='ReplicatedStorage'}
local ws={AdventCalendar=true,BrosMachine=true,StPatricksPot=true,LosTraders=true,Baolidget=true,FuseMachine=true,RNGMachine=true,Shop=true,RobuxShop=true,Beehive=true,JumpLTMMachine=true,Sounds=true,TradePlazaPortal=true}
local w={Folder=true,ModuleScript=true}
local x={StarterScript=true}

local function CleanVisualTaches(obj)
  if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail") or obj:IsA("Light") or obj:IsA("Sparkles") or obj:IsA("Fire") or obj:IsA("Smoke") then
    if not obj:FindFirstAncestorOfClass("Tool") then
      pcall(function() obj.Enabled=false end)
    end
  elseif obj:IsA("BillboardGui") then
    if obj:FindFirstAncestor("AnimalPodiums") or obj:FindFirstAncestor("RenderedMovingAnimals") or obj:FindFirstAncestor("Plots") then
      if obj.Name ~= "Hint" then
        pcall(function() obj.Enabled=false end)
      end
    end
  elseif obj:IsA("SurfaceGui") then
    if obj:FindFirstAncestor("AnimalPodiums") or obj:FindFirstAncestor("RenderedMovingAnimals") then
      pcall(function() obj.Enabled=false end)
    end
  end
end

local function t(y)
  CleanVisualTaches(y)
  if ws[y.Name] and y.Parent==workspace then y:Destroy() return end
  local z=y.ClassName
  if 'CoreScript'==z then
    if not x[y.Name] then pcall(function() y.Enabled=false end) end
    return
  end
  if not w[z] then return end
  local A=u[y.Name]
  local B=A and y.Parent
  if B and (B.Name==A or B.ClassName==A) then
    task.defer(y.Destroy,y)
    return
  end
end

game.DescendantAdded:Connect(t)
local y={RobloxReplicatedStorage=true,CoreGui=true,CorePackages=true}
for A,B in game:GetChildren() do
  local C,D=pcall(function() return B.ClassName end)
  if C and not y[D] then
    local E,F=pcall(B.GetDescendants,B)
    local H=if E then F else {}
    for I,J in H do t(J) end
  end
end

local A=game:FindFirstChildOfClass'CoreGui'
local C=A and A:FindFirstChild"RobloxGui"
local D=if C then C:GetChildren() else {}
for E,F in D do
  if F.ClassName=='CoreScript' then t(F) end
end

local E={
  ClientPacketHealthyAllocationPercent='100',
  ClientPacketMinMicroseconds='0',
  MaxProcessPacketsStepsPerCyclic='50',
  MaxProcessPacketsJobScaling='100',
  MaxProcessPacketsStepsAccumulated='150',
  ClientPacketMaxFrameMicroseconds='200000',
  ClientPacketHealthyMsPerSecondLimit='1000',
  ClientPacketUnhealthyContEscMsPerSecond='1000',
  AssetProviderWorkflowExecutorSleepMicroSeconds='1000',
  RakNetLoopMs='1',
  MaxStreamPacketsPerStep='128',
  MaxConsecutiveStreamJobWorkLoad='8',
  NetAssetInlineBytesPerStep='65536',
  ContentProviderJobDutyCycleMicroseconds='8000',
  MaxContentProviderRunsPerStep='40',
  MaxContentProviderRunsAccumulated='80',
  HttpBatchApi_minWaitMs='0',
  HttpBatchApi_maxWaitMs='5',
  NumConcurrentBatchWorkflowsPerAssetProviderInstance='8',
  TaskSchedulerTasksDefaultMaxTimeMsPerCycle='30',
  GCReducesQuotaPercent='0',
  DynamicTextureManagerPrepareBudgetMicroSeconds='8000',
  DebugDisableExpensiveDedupNetAssetCompare='true',
  DebugFRMQualityLevelOverride='1',
  RenderLocalLightUpdatesMax='1',
  RenderLocalLightUpdatesMin='1',
  DebugGraphicsPreferD3D11='True',
  DebugGraphicsPreferD3D11FL10='True',
  GraphicsEnableD3D10Compute='True',
  DebugGraphicsDisableDirect3D11='False',
  FastGPULightCulling3='True',
  TM2SkipMipsForUnstreamable2='True',
  FixTextureCompositorFramebufferManagement2='True'
}
local F={
  DebugRenderMeshPauseContentRequests={'true','false'},
  DebugContentProviderSkipPreloadFromTextureManager={'true','false'},
  DebugPauseVoxelizer={'true','false'}
}
local H=type(setfflag)=='function'
if H then
  for I,J in F do pcall(setfflag,I,J[1]) end
  for I,J in E do pcall(setfflag,I,J) end
  task.spawn(function() for I,J in ad do pcall(setfflag,I,J) end end)
end

task.spawn(function()
  local I=ac'RunService'
  local J=ac'Players'
  local K
  K=I.Heartbeat:Connect(function()
    local L=J.LocalPlayer
    local M=L and L.Character
    if not (M and M:FindFirstChild'HumanoidRootPart') then return end
    K:Disconnect()
    if H then
      for N,O in F do pcall(setfflag,N,O[2]) end
    end
  end)
end)

task.spawn(function()
  local I=ac'Workspace':WaitForChild'RenderedMovingAnimals'
  local function Unrender(J) task.defer(J.Destroy,J) end
  I.ChildAdded:Connect(Unrender)
  for J,K in I:GetChildren() do Unrender(K) end
end)

return true
end)()

do
  pcall(function()
    settings().Physics.AllowSleep=false
    settings().Physics.PhysicsEnvironmentalThrottle=Enum.EnviromentalPhysicsThrottle.Disabled
    settings().Physics.ThrottleAdjustTime=0
  end)
  pcall(function()
    game:GetService("NetworkClient"):SetOutgoingKBPSLimit(100000)
  end)
end

task.delay(5,function()
  local XWorkspace=game:GetService("Workspace")
  local orig=setmetatable({},{__mode="k"})
  local conns={}
  local loopId=0
  local ALPHA=0.5
  local FOLDERS={"Base","PlotSign","FriendPanel","Cash","Laser","Decorations","Skin","Unlock","Purchases"}

  local function scrubObj(obj)
    if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail") or obj:IsA("Light") then
      pcall(function() obj.Enabled=false end)
    elseif obj:IsA("BillboardGui") then
      if obj.Name ~= "Hint" then
        pcall(function() obj.Enabled=false end)
      end
    end
  end

  local function setTransparency(instance,alpha,id)
    if not instance or id~=loopId then return end
    local function apply(obj)
      scrubObj(obj)
      if obj:IsA("BasePart") then
        if orig[obj]==nil then
          orig[obj]=(obj.Transparency==alpha) and 0 or obj.Transparency
        end
        local o=orig[obj]
        if o<1 then
          local target=o+(1-o)*alpha
          if math.abs(obj.Transparency-target)>0.01 then obj.Transparency=target end
        end
      end
    end
    apply(instance)
    for i,child in ipairs(instance:GetDescendants()) do
      apply(child)
      if i%20==0 then task.wait() if id~=loopId then return end end
    end
  end

  local function trackSubtree(root,alpha,id)
    if not root or id~=loopId then return end
    setTransparency(root,alpha,id)
    if id~=loopId then return end
    conns[#conns+1]=root.DescendantAdded:Connect(function(obj)
      if id~=loopId then return end
      setTransparency(obj,alpha,id)
    end)
  end

  local function processPlot(plot,alpha,id)
    if not plot or id~=loopId then return end
    for _,fname in ipairs(FOLDERS) do
      if id~=loopId then return end
      trackSubtree(plot:FindFirstChild(fname),alpha,id)
    end
    if id~=loopId then return end
    conns[#conns+1]=plot.ChildAdded:Connect(function(child)
      if id~=loopId then return end
      for _,fname in ipairs(FOLDERS) do
        if child.Name==fname then trackSubtree(child,alpha,id) break end
      end
    end)
    local podiums=plot:FindFirstChild("AnimalPodiums")
    if podiums then
      local function processPodium(podium)
        for _,child in ipairs(podium:GetChildren()) do
          if child.Name=="Claim" then trackSubtree(child,alpha,id)
          elseif child.Name=="Base" then trackSubtree(child:FindFirstChild("Decorations"),alpha,id)
          elseif child:IsA("Model") and child.Name~="Decorations" then trackSubtree(child,alpha,id) end
        end
        for _,d in ipairs(podium:GetDescendants()) do
          scrubObj(d)
        end
      end
      for _,podium in ipairs(podiums:GetChildren()) do processPodium(podium) end
      conns[#conns+1]=podiums.ChildAdded:Connect(function(podium)
        if id~=loopId then return end
        task.wait(0.1)
        if id~=loopId then return end
        processPodium(podium)
      end)
      conns[#conns+1]=podiums.DescendantAdded:Connect(function(d)
        if id~=loopId then return end
        scrubObj(d)
      end)
    end
  end

  local function applyAllPlots(alpha,id)
    local plotsFolder=XWorkspace:FindFirstChild("Plots")
    if not plotsFolder then return end
    for _,plot in ipairs(plotsFolder:GetChildren()) do
      if id~=loopId then return end
      processPlot(plot,alpha,id)
      task.wait()
    end
    conns[#conns+1]=plotsFolder.ChildAdded:Connect(function(plot)
      if id~=loopId then return end
      task.wait(0.2)
      processPlot(plot,alpha,id)
    end)
  end

  for _,c in ipairs(conns) do if typeof(c)=="RBXScriptConnection" then c:Disconnect() end end
  conns={}
  loopId=loopId+1
  local id=loopId
  task.spawn(function()
    while id==loopId and not XWorkspace:FindFirstChild("Plots") do task.wait(0.2) end
    if id~=loopId then return end
    pcall(applyAllPlots,ALPHA,id)
  end)
end)

task.spawn(function()
  local Players=game:GetService("Players")
  local LP=Players.LocalPlayer or Players.PlayerAdded:Wait()
  local TeleportService=game:GetService("TeleportService")
  if _G.SXE_ClearErrStop then pcall(_G.SXE_ClearErrStop) end
  if _G.MeerkoCleanErrStop then pcall(_G.MeerkoCleanErrStop) end
  local _ref=cloneref or function(x) return x end
  local GS=_ref(game:GetService("GuiService"))
  local running,conns=true,{}
  task.spawn(function()
    while running do
      if _G.SXE_ClearErr~=false and _G.MeerkoClearErr~=false then
        pcall(function() GS:ClearError() end)
      end
      task.wait(tonumber(_G.SXE_ClearErrGap) or 0.35)
    end
  end)
  conns[#conns+1]=TeleportService.TeleportInitFailed:Connect(function(plr,result,message,placeId)
    if plr~=LP then return end
    local name="Unknown"
    pcall(function() name=result and result.Name or tostring(result) end)
    _G.SXE_ClearErrLast={result=name,message=tostring(message or ""),placeId=placeId,at=os.clock()}
  end)
  _G.SXE_ClearErrStop=function()
    running=false
    for _,c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    conns={}
    _G.SXE_ClearErrStop=nil
  end
end)

task.spawn(function()
  local Players=game:GetService("Players")
  local RunService=game:GetService("RunService")
  local LP=Players.LocalPlayer or Players.PlayerAdded:Wait()
  if _G.SXE_HudStop then pcall(_G.SXE_HudStop) end
  local parent=nil
  if type(gethui)=="function" then
    local ok,h=pcall(gethui)
    if ok then parent=h end
  end
  if not parent then parent=LP:FindFirstChildOfClass("PlayerGui") or LP:WaitForChild("PlayerGui",10) end
  if not parent then return end
  local old=parent:FindFirstChild("SXEHud")
  if old then old:Destroy() end
  local gui=Instance.new("ScreenGui")
  gui.Name="SXEHud"
  gui.ResetOnSpawn=false
  gui.IgnoreGuiInset=true
  gui.DisplayOrder=9999
  gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
  gui.Parent=parent
  local box=Instance.new("Frame")
  box.AnchorPoint=Vector2.new(0.5,0)
  box.Position=UDim2.new(0.5,0,0,6)
  box.Size=UDim2.fromOffset(152,24)
  box.BackgroundColor3=Color3.fromRGB(18,18,22)
  box.BackgroundTransparency=0.25
  box.BorderSizePixel=0
  box.Parent=gui
  local lbl=Instance.new("TextLabel")
  lbl.BackgroundTransparency=1
  lbl.Size=UDim2.fromScale(1,1)
  lbl.Font=Enum.Font.GothamBold
  lbl.TextSize=13
  lbl.TextColor3=Color3.fromRGB(235,235,240)
  lbl.Text="-- FPS   -- ms"
  lbl.Parent=box
  local frames,acc=0,0
  local conn=RunService.RenderStepped:Connect(function(dt)
    frames=frames+1
    acc=acc+dt
    if acc<0.5 then return end
    local fps=math.floor(frames/acc+0.5)
    local ok,p=pcall(LP.GetNetworkPing,LP)
    local ms=0
    if ok and type(p)=="number" then ms=math.floor(p*1000+0.5) end
    lbl.Text=string.format("%d FPS   %d ms",fps,ms)
    if fps>=50 then
      lbl.TextColor3=Color3.fromRGB(120,230,140)
    elseif fps>=30 then
      lbl.TextColor3=Color3.fromRGB(240,210,120)
    else
      lbl.TextColor3=Color3.fromRGB(240,120,120)
    end
    frames=0
    acc=0
  end)
  _G.SXE_HudStop=function()
    if conn then conn:Disconnect() conn=nil end
    if gui then gui:Destroy() end
    _G.SXE_HudStop=nil
  end
end)

task.spawn(function()
  local okFB,errFB=pcall(function()
    _G.SXE_FastBoot=true
    pcall(function()
      local UGS=UserSettings():GetService("UserGameSettings")
      UGS.SavedQualityLevel=Enum.SavedQualitySetting.QualityLevel1
    end)
    pcall(function()
      settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
    end)
    if type(setfflag)=="function" then
      local F={
        DebugFRMQualityLevelOverride="1",
        RenderLocalLightUpdatesMax="1",
        RenderLocalLightUpdatesMin="1",
        FastGPULightCulling3="True",
        DebugDisableExpensiveDedupNetAssetCompare="true",
        TM2SkipMipsForUnstreamable2="True",
        FixTextureCompositorFramebufferManagement2="True",
      }
      for k,v in pairs(F) do pcall(setfflag,k,v) end
    end
    local cg=game:FindFirstChildOfClass("CoreGui")
    local NAMES={RobloxLoadingGUI=true,DevGUIBlackoutCurtain=true}
    local function Hide(o)
      if o:IsA("LayerCollector") then pcall(function() o.Enabled=false end) end
    end
    local function Lift(o)
      if not NAMES[o.Name] then return end
      Hide(o)
      for _,d in ipairs(o:GetDescendants()) do Hide(d) end
      o.DescendantAdded:Connect(Hide)
    end
    if cg then
      cg.ChildAdded:Connect(Lift)
      for _,c in ipairs(cg:GetChildren()) do Lift(c) end
    end
    task.spawn(function()
      local RF=game:GetService("ReplicatedFirst")
      pcall(RF.RemoveDefaultLoadingScreen,RF)
    end)
  end)
  if not okFB then warn("[SXE] FastBoot: "..tostring(errFB)) end
end)

task.spawn(function()
  local okNT,errNT=pcall(function()
    if _G.SXE_NoTextures==nil then _G.SXE_NoTextures=true end
    local Players=game:GetService("Players")
    local LPnt=Players.LocalPlayer
    while not LPnt do Players:GetPropertyChangedSignal("LocalPlayer"):Wait() LPnt=Players.LocalPlayer end
    local KILL={Accessory=true,Hat=true,Shirt=true,Pants=true,ShirtGraphic=true,CharacterMesh=true,Decal=true,Texture=true}
    local function bare(o)
      if _G.SXE_NoTextures~=true then return end
      if o:FindFirstAncestorOfClass("Tool") then return end
      for cls in pairs(KILL) do
        if o:IsA(cls) then pcall(function() o:Destroy() end) return end
      end
      if o:IsA("MeshPart") then
        pcall(function() o.TextureID="" end)
      elseif o:IsA("SpecialMesh") then
        pcall(function() o.TextureId="" end)
      end
    end
    local function strip(char)
      if not char then return end
      local anim=char:FindFirstChild("Animate")
      if anim and anim:IsA("LocalScript") then anim.Enabled=true end
      for _,d in ipairs(char:GetDescendants()) do bare(d) end
      char.DescendantAdded:Connect(bare)
    end
    LPnt.CharacterAdded:Connect(strip)
    if LPnt.Character then strip(LPnt.Character) end
    _G.SXE_StripNow=function() strip(LPnt.Character) end
  end)
  if not okNT then warn("[SXE] NoTextures: "..tostring(errNT)) end
end)

local CoreGui = game:GetService("CoreGui")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local TARGET_FPS = 2000

local function findGlobalFunction(name)
    local fn
    pcall(function() fn = getgenv and getgenv()[name] end)
    if type(fn) == "function" then return fn end
    pcall(function() fn = _G[name] end)
    if type(fn) == "function" then return fn end
    pcall(function() fn = getfenv(0)[name] end)
    if type(fn) == "function" then return fn end
    pcall(function() fn = rawget(getfenv(2), name) end)
    if type(fn) == "function" then return fn end
    return nil
end

local FFlags = {
    ["FFlagDebugSkyGray"] = "False",
    ["FFlagTaskSchedulerLimitTargetFpsToDevice"] = "False",
    ["FFlagTaskSchedulerLimitTargetFpsTo2402"] = "False",
    ["FFlagGameBasicSettingsFramerateCap5"] = "False",
    ["DFIntTaskSchedulerTargetFps"] = tostring(TARGET_FPS),
    ["FFlagHandleAltEnterFullscreenManually"] = "False",
    ["FFlagEnableTextureStreaming"] = "True",
    ["FFlagPreloadAllFonts"] = "True",
    ["DFFlagEnableSoundPreloading"] = "True",
    ["DFFlagEnableMeshPreloading"] = "True",
    ["DFFlagEnableMeshPreloading2"] = "True",
    ["DFFlagEnableTexturePreloading"] = "True",
    ["FFlagAssetPreloadingIXP"] = "True",
    ["DFFlagEnablePreloadAvatarAssets"] = "True",
    ["DFFlagTeleportClientAssetPreloadingEnabledIXP"] = "True",
    ["DFFlagTeleportClientAssetPreloadingEnabledIXP2"] = "True",
    ["DFFlagTeleportClientAssetPreloadingEnabled9"] = "True",
    ["DFFlagTeleportClientAssetPreloadingDoingExperiment"] = "True",
    ["DFFlagTeleportClientAssetPreloadingDoingExperiment2"] = "True",
    ["DFFlagTeleportPreloadingMetrics5"] = "True",
    ["DFFlagPreloadAsyncSupportTexturePack"] = "True",
    ["FFlagPreloadTextureItemsOption4"] = "True",
    ["FFlagUseNewLuaPreloadAssets"] = "True",
    ["DFFlagEnableScriptPreloadOnJoin"] = "True",
    ["FFlagLuaAppsScriptPreload"] = "True",
    ["DFFlagRemoveUnusedKtxMetadata"] = "True",
    ["DFIntContentProviderMaximumRequestsPerStep"] = "10000",
    ["DFIntContentProviderMaximumRequestsPerSecond"] = "10000",
    ["DFIntSolidModelStreamDebounceSecs"] = "0",
    ["FIntRenderGrassDetailStrands"] = "0",
    ["FIntRenderGrassHeightScaler"] = "0",
    ["FIntTerrainOctreeMaxCells"] = "0",
    ["FIntDebugForceMSAASamples"] = "0",
    ["FIntRenderShadowIntensity"] = "0",
    ["DFIntSignalRCoreTimerMs"] = "50",
    ["FIntActivatedCountTimerMSMouse"] = "0",
    ["FIntActivatedCountTimerMSKeyboard"] = "0",
}

pcall(function()
    local setFF = findGlobalFunction("setfflag")
    if setFF then
        for flag, value in pairs(FFlags) do pcall(setFF, flag, value) end
    end
    local setCap = findGlobalFunction("setfpscap")
    if setCap then setCap(TARGET_FPS) end
    local rs = settings():GetService("RenderSettings")
    rs.QualityLevel = Enum.QualityLevel.Level01
    rs.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
end)

-- Éclairage plus clair et brouillard repoussé pour une meilleure lisibilité
local CLEAR_SKY_COLOR = Color3.fromRGB(165, 172, 182)

local function applyClearSkyAndLighting()
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
        Lighting.ShadowSoftness = 0
        Lighting.Brightness = 1.65
        Lighting.ExposureCompensation = 0.15
        Lighting.Ambient = Color3.fromRGB(195, 198, 205)
        Lighting.OutdoorAmbient = Color3.fromRGB(205, 208, 215)
        Lighting.ColorShift_Top = CLEAR_SKY_COLOR
        Lighting.ColorShift_Bottom = CLEAR_SKY_COLOR
        Lighting.FogColor = CLEAR_SKY_COLOR
        Lighting.FogStart = 1200
        Lighting.FogEnd = 2500
    end)

    for _, ch in ipairs(Lighting:GetChildren()) do
        if ch:IsA("Sky") and ch.Name ~= "__SXE_GraySky" then
            pcall(function() ch:Destroy() end)
        elseif ch:IsA("Atmosphere") or ch:IsA("Clouds") or ch:IsA("SunRaysEffect") then
            pcall(function() ch:Destroy() end)
        end
    end

    if not Lighting:FindFirstChild("__SXE_GraySky") then
        local sky = Instance.new("Sky")
        sky.Name = "__SXE_GraySky"
        sky.SkyboxBk = ""
        sky.SkyboxDn = ""
        sky.SkyboxFt = ""
        sky.SkyboxLf = ""
        sky.SkyboxRt = ""
        sky.SkyboxUp = ""
        sky.CelestialBodiesShown = false
        sky.StarCount = 0
        sky.Parent = Lighting
    end

    local terrain = Workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        pcall(function()
            terrain.Decoration = false
            terrain.WaterWaveSize = 0
            terrain.WaterWaveSpeed = 0
            terrain.WaterReflectance = 0
            terrain.WaterTransparency = 1
            local clouds = terrain:FindFirstChildOfClass("Clouds")
            if clouds then clouds:Destroy() end
        end)
    end
end

applyClearSkyAndLighting()

local taskQueue = {}
local qHead, qTail = 1, 0
local function enqueue(fn)
    qTail += 1
    taskQueue[qTail] = fn
end

local bufferedInsts = {}
local bCount = 0
local flushScheduled = false
local permanentStrip
local disableAnimations

local function flushBuffered()
    flushScheduled = false
    if bCount == 0 then return end
    local batch = bufferedInsts
    local total = bCount
    bufferedInsts = {}
    bCount = 0

    for i = 1, total, 35 do
        enqueue(function()
            local limit = math.min(i + 34, total)
            for j = i, limit do
                local inst = batch[j]
                if inst and inst.Parent then
                    permanentStrip(inst)
                    disableAnimations(inst)
                end
            end
        end)
    end
end

local function queueBuffered(inst)
    bCount += 1
    bufferedInsts[bCount] = inst
    if not flushScheduled then
        flushScheduled = true
        task.delay(0.12, flushBuffered)
    end
end

RunService.Heartbeat:Connect(function()
    if qHead > qTail then
        if qHead > 1 then
            table.clear(taskQueue)
            qHead, qTail = 1, 0
        end
        return
    end
    local start = os.clock()
    while qHead <= qTail and (os.clock() - start) < 0.0025 do
        local fn = taskQueue[qHead]
        taskQueue[qHead] = nil
        qHead += 1
        if fn then pcall(fn) end
    end
end)

local BODY_PART = {
    HumanoidRootPart = true, Head = true, Torso = true,
    UpperTorso = true, LowerTorso = true,
    LeftUpperArm = true, LeftLowerArm = true, LeftHand = true,
    RightUpperArm = true, RightLowerArm = true, RightHand = true,
    LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true,
    RightUpperLeg = true, RightLowerLeg = true, RightFoot = true,
    ["Left Arm"] = true, ["Right Arm"] = true,
    ["Left Leg"] = true, ["Right Leg"] = true,
}

local function isLocalPlayerCharacter(inst)
    if not inst then return false end
    local lp = Players.LocalPlayer
    local char = lp and lp.Character
    if not char then return false end
    return inst == char or inst:IsDescendantOf(char)
end

local function isCarpetName(name)
    if type(name) ~= "string" then return false end
    local l = string.lower(name)
    return string.find(l, "carpet", 1, true) ~= nil
        or string.find(l, "tapis", 1, true) ~= nil
        or string.find(l, "rug", 1, true) ~= nil
        or string.find(l, "mat", 1, true) ~= nil
end

local function isCarpetInstance(inst)
    local x = inst
    for _ = 1, 6 do
        if not x or x == Workspace then break end
        if isCarpetName(x.Name) then return true end
        x = x.Parent
    end
    return false
end

local function isUnderPlots(inst)
    local x = inst and inst.Parent
    for _ = 1, 10 do
        if not x then break end
        if x.Name == "Plots" and x.Parent == Workspace then return true end
        if x == Workspace then break end
        x = x.Parent
    end
    return false
end

local function isPlayerCharacterModel(m)
    if not (m and m:IsA("Model")) then return false end
    return Players:GetPlayerFromCharacter(m) ~= nil
end

local function getAncestorPlayerCharacter(inst)
    local x = inst
    for _ = 1, 8 do
        if not x or x == Workspace then break end
        if isPlayerCharacterModel(x) then return x end
        x = x.Parent
    end
    return nil
end

local brainrotCache = setmetatable({}, { __mode = "k" })

local function isBrainrotModel(inst)
    if not inst then return false end
    local m = inst:IsA("Model") and inst or inst:FindFirstAncestorOfClass("Model")
    if not m or isPlayerCharacterModel(m) then return false end

    local cached = brainrotCache[m]
    if cached ~= nil then return cached end

    if isCarpetInstance(m) then
        brainrotCache[m] = false
        return false
    end

    local p = m.Parent
    if p and (p.Name == "RenderedMovingAnimals" or (p.Parent and p.Parent.Name == "Plots")) then
        if m:FindFirstChild("FakeRootPart") or m:FindFirstChild("RootPart")
            or m:FindFirstChildWhichIsA("AnimationController", true)
            or m:FindFirstChildWhichIsA("MeshPart", true)
            or m:FindFirstChildOfClass("Humanoid") then
            brainrotCache[m] = true
            return true
        end
    end

    local char = getAncestorPlayerCharacter(m)
    if char and not BODY_PART[m.Name] then
        brainrotCache[m] = true
        return true
    end

    if m:FindFirstChild("FakeRootPart") or m:FindFirstChild("RootPart") then
        brainrotCache[m] = true
        return true
    end

    if not isUnderPlots(m) then
        local root = m
        while root and root.Parent and root.Parent ~= Workspace do
            if isPlayerCharacterModel(root.Parent) then
                brainrotCache[m] = true
                return true
            end
            root = root.Parent
        end
    end

    brainrotCache[m] = false
    return false
end

local function toneDownBrainrotPart(part)
    if not (part and part:IsA("BasePart")) then return end
    pcall(function()
        part.CastShadow = false
        part.Reflectance = 0
        if part.Material == Enum.Material.Neon then
            part.Material = Enum.Material.SmoothPlastic
        end
        local c = part.Color
        local h, s, v = c:ToHSV()
        if s > 0.72 or v > 0.92 then
            part.Color = Color3.fromHSV(h, math.min(s, 0.65), math.min(v, 0.9))
        end
    end)
end

local function darkenFluoColor(part)
    if not (part and part:IsA("BasePart")) then return end
    local wasNeon = (part.Material == Enum.Material.Neon)
    if wasNeon then
        part.Material = Enum.Material.SmoothPlastic
    end
    local c = part.Color
    local h, s, v = c:ToHSV()
    if wasNeon or (s > 0.55 and v > 0.65) then
        part.Color = Color3.fromHSV(h, math.min(s, 0.6), math.min(v * 0.68, 0.65))
    end
end

local PLAYER_DARK_TONE = Color3.fromRGB(48, 50, 56)
local function applyBlackToPlayerOrCarpet(inst)
    if not inst then return end
    if isBrainrotModel(inst) then
        if inst:IsA("BasePart") and inst.Transparency < 0.95 then
            toneDownBrainrotPart(inst)
        end
        return
    end
    if inst:IsA("BasePart") then
        if inst.Transparency >= 0.95 then return end
        pcall(function()
            inst.Material = Enum.Material.SmoothPlastic
            inst.Color = PLAYER_DARK_TONE
            inst.Reflectance = 0
            inst.CastShadow = false
        end)
    elseif inst:IsA("Shirt") or inst:IsA("Pants") or inst:IsA("ShirtGraphic") or inst:IsA("CharacterMesh") then
        if not isLocalPlayerCharacter(inst) then
            pcall(function() inst:Destroy() end)
        end
    elseif inst:IsA("Decal") or inst:IsA("Texture") then
        if isCarpetInstance(inst) or inst.Name ~= "face" then
            pcall(function() inst.Transparency = 1 end)
        end
    elseif inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Beam") or inst:IsA("PointLight") then
        pcall(function() inst.Enabled = false end)
    end
end

permanentStrip = function(inst)
    if not inst or not inst.Parent then return end

    if inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Smoke")
        or inst:IsA("Fire") or inst:IsA("Sparkles") or inst:IsA("Beam") then
        pcall(function() inst.Enabled = false end)
        return
    elseif inst:IsA("PointLight") or inst:IsA("SpotLight") or inst:IsA("SurfaceLight") then
        pcall(function() inst.Enabled = false end)
        return
    elseif inst:IsA("Explosion") then
        pcall(function() inst.Visible = false end)
        return
    end

    if isBrainrotModel(inst) then
        if inst:IsA("BasePart") and inst.Transparency < 0.95 then
            toneDownBrainrotPart(inst)
        end
        return
    end

    local char = getAncestorPlayerCharacter(inst)
    if char or isCarpetInstance(inst) then
        applyBlackToPlayerOrCarpet(inst)
        return
    end

    if inst:IsA("BasePart") then
        if inst.Transparency >= 0.95 then return end
        pcall(function()
            if inst:IsA("MeshPart") then
                inst.RenderFidelity = Enum.RenderFidelity.Performance
            end
            inst.CastShadow = false
            inst.Reflectance = 0
            inst.TopSurface = Enum.SurfaceType.Smooth
            inst.BottomSurface = Enum.SurfaceType.Smooth
            inst.Material = Enum.Material.SmoothPlastic
            darkenFluoColor(inst)
        end)
    elseif inst:IsA("Decal") or inst:IsA("Texture") then
        if isUnderPlots(inst) then return end
        pcall(function() inst.Transparency = 1 end)
    end
end

-- Animations du joueur local conservées
local function stopAnimator(animator)
    if not animator or not animator:IsA("Animator") then return end
    if isLocalPlayerCharacter(animator) then return end
    pcall(function()
        for _, t in ipairs(animator:GetPlayingAnimationTracks()) do
            t:Stop(0)
        end
    end)
    local conn
    conn = animator.AnimationPlayed:Connect(function(t)
        if isLocalPlayerCharacter(animator) then return end
        pcall(function() t:Stop(0) end)
    end)
    animator.Destroying:Once(function()
        if conn then conn:Disconnect() end
    end)
end

disableAnimations = function(inst)
    if not inst then return end
    if isLocalPlayerCharacter(inst) then return end

    if inst:IsA("Animator") then
        stopAnimator(inst)
    elseif inst:IsA("AnimationController") then
        pcall(function()
            local a = inst:FindFirstChildOfClass("Animator")
            if a then stopAnimator(a) end
        end)
    elseif (inst:IsA("LocalScript") or inst:IsA("Script")) and string.lower(inst.Name) == "animate" then
        pcall(function() inst.Disabled = true end)
    end
end

local FX_KEYWORDS = {
    "boogie", "bee", "honey", "sting", "swarm", "disco", "dance",
    "blur", "flash", "blind", "stun", "ink", "slime", "mud",
    "vignette", "overlay", "distortion", "drunk", "dizzy", "shock"
}

local function isScreenFxGui(inst)
    if not inst then return false end
    local l = string.lower(inst.Name)
    for _, kw in ipairs(FX_KEYWORDS) do
        if string.find(l, kw, 1, true) then
            return true
        end
    end
    return false
end

local function blockPostEffect(x)
    if not x then return end
    if x:IsA("BlurEffect") or x:IsA("ColorCorrectionEffect") or x:IsA("BloomEffect")
        or x:IsA("DepthOfFieldEffect") or x:IsA("SunRaysEffect") then
        pcall(function()
            x.Enabled = false
            x:Destroy()
        end)
    end
end

for _, ch in ipairs(Lighting:GetChildren()) do
    blockPostEffect(ch)
end

Lighting.ChildAdded:Connect(function(ch)
    if ch:IsA("Sky") and ch.Name ~= "__SXE_GraySky" then
        pcall(function() ch:Destroy() end)
    elseif ch:IsA("Atmosphere") or ch:IsA("Clouds") then
        pcall(function() ch:Destroy() end)
    else
        blockPostEffect(ch)
    end
end)

local function hookCamera(cam)
    if not cam then return end
    for _, ch in ipairs(cam:GetChildren()) do blockPostEffect(ch) end
    cam.ChildAdded:Connect(blockPostEffect)
end
hookCamera(Workspace.CurrentCamera)
Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
    hookCamera(Workspace.CurrentCamera)
end)

local function hookPlayerGui()
    local lp = Players.LocalPlayer
    if not lp then return end
    local pg = lp:FindFirstChildOfClass("PlayerGui") or lp:WaitForChild("PlayerGui", 10)
    if not pg then return end
    for _, d in ipairs(pg:GetDescendants()) do
        if isScreenFxGui(d) and (d:IsA("ScreenGui") or d:IsA("Frame") or d:IsA("ImageLabel")) then
            pcall(function() d.Visible = false end)
            if d:IsA("ScreenGui") then pcall(function() d.Enabled = false end) end
        end
    end
    pg.DescendantAdded:Connect(function(d)
        if isScreenFxGui(d) then
            pcall(function()
                if d:IsA("ScreenGui") then d.Enabled = false end
                if d:IsA("GuiObject") then d.Visible = false end
            end)
        end
    end)
end
task.spawn(hookPlayerGui)

RunService.RenderStepped:Connect(function()
    local lp = Players.LocalPlayer
    local char = lp and lp.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum and hum.CameraOffset ~= Vector3.zero then
        hum.CameraOffset = Vector3.zero
    end
    local cam = Workspace.CurrentCamera
    if cam and cam.FieldOfView ~= 70 then
        cam.FieldOfView = 70
    end
end)

local function near(a, b)
    return math.abs(a - b) < 0.25
end

local function isGraySpotPlate(d)
    if not (d and d:IsA("BasePart")) then return false end
    if isBrainrotModel(d) then return false end
    if d.Name == "Spawn" or d.Name == "structure base home" or d.Name == "Base" or d.Name == "Floor" then
        return false
    end
    local s = d.Size
    if not d.CanCollide and s.Y <= 1.2 and s.X <= 8 and s.Z <= 8 then
        return true
    end
    if near(s.X, 4) and near(s.Y, 1) and near(s.Z, 4) then return true end
    if near(s.X, 2) and near(s.Y, 0.5) and near(s.Z, 2) then return true end
    if near(s.X, 6) and near(s.Y, 0.2) and near(s.Z, 6) then return true end
    if near(s.X, 4) and near(s.Y, 0.2) and near(s.Z, 4) then return true end
    return false
end

local function cleanPodiumGrayBlobs(plot)
    if not (plot and plot.Parent) then return end
    for _, folderName in ipairs({"AnimalPodiums", "Decorations"}) do
        local folder = plot:FindFirstChild(folderName)
        if folder then
            for _, d in ipairs(folder:GetDescendants()) do
                if isGraySpotPlate(d) then
                    enqueue(function()
                        if d and d.Parent then pcall(function() d:Destroy() end) end
                    end)
                end
            end
        end
    end
end

task.spawn(function()
    local descendants = Workspace:GetDescendants()
    for i = 1, #descendants, 50 do
        enqueue(function()
            local limit = math.min(i + 49, #descendants)
            for j = i, limit do
                local inst = descendants[j]
                if inst and inst.Parent then
                    permanentStrip(inst)
                    disableAnimations(inst)
                end
            end
        end)
    end
end)

Workspace.DescendantAdded:Connect(function(inst)
    if isUnderPlots(inst) then
        if isGraySpotPlate(inst) then
            pcall(function() inst:Destroy() end)
            return
        end
        queueBuffered(inst)
        return
    end
    if isBrainrotModel(inst) then
        if inst:IsA("BasePart") and inst.Transparency < 0.95 then
            toneDownBrainrotPart(inst)
        end
        disableAnimations(inst)
        return
    end
    local char = getAncestorPlayerCharacter(inst)
    if char or isCarpetInstance(inst) then
        applyBlackToPlayerOrCarpet(inst)
        disableAnimations(inst)
        return
    end
    queueBuffered(inst)
end)

local function setupPlot(plot)
    if not (plot and plot.Parent) then return end
    enqueue(function()
        cleanPodiumGrayBlobs(plot)
    end)
end

task.spawn(function()
    local plots = Workspace:FindFirstChild("Plots") or Workspace:WaitForChild("Plots", 10)
    if not plots then return end
    for _, plot in ipairs(plots:GetChildren()) do
        setupPlot(plot)
    end
    plots.ChildAdded:Connect(setupPlot)
end)

local function hookPlayer(plr)
    if not plr then return end
    local function onChar(char)
        if not char then return end
        for _, d in ipairs(char:GetDescendants()) do
            if not isBrainrotModel(d) then
                applyBlackToPlayerOrCarpet(d)
            elseif d:IsA("BasePart") and d.Transparency < 0.95 then
                toneDownBrainrotPart(d)
            end
            disableAnimations(d)
        end
        char.DescendantAdded:Connect(function(d)
            if isBrainrotModel(d) then
                if d:IsA("BasePart") and d.Transparency < 0.95 then
                    toneDownBrainrotPart(d)
                end
                disableAnimations(d)
                return
            end
            applyBlackToPlayerOrCarpet(d)
            disableAnimations(d)
        end)
    end
    if plr.Character then onChar(plr.Character) end
    plr.CharacterAdded:Connect(onChar)
end

for _, plr in ipairs(Players:GetPlayers()) do
    hookPlayer(plr)
end
Players.PlayerAdded:Connect(hookPlayer)

do
    local KEEP = {
        CustomProximityPromptController = true,
        InteractController = true,
        PlotController = true,
        AnimalController = true,
        PetController = true,
        WorldBrainrotController = true,
        EquipBrainrotsController = true,
        EquipBrainrotsRenderController = true,
        SelectBrainrotsController = true,
        BrainrotPreloadingController = true,
        AssetStreamController = true,
        AdminPanelController = true,
        NotificationController = true,
        ShopController = true,
        SpinWheelController = true,
        StealController = true,
        CarryController = true,
        HoldController = true,
        ToolController = true,
    }
    local function wrap(fn)
        return newcclosure and newcclosure(fn) or fn
    end
    local oldNc
    local undone = false
    pcall(function()
        oldNc = hookmetamethod(game, "__namecall", wrap(function(self, ...)
            if not undone then
                local method = getnamecallmethod()
                if type(method) == "string" and string.lower(method) == "getchildren"
                    and typeof(self) == "Instance" and self.Name == "Controllers" and self.Parent == ReplicatedStorage then
                    local ok, s = pcall(getcallingscript)
                    if ok and s and s.Name == "ClientLoader" then
                        local kids = oldNc(self, ...)
                        if type(kids) == "table" then
                            local out = {}
                            for i = 1, #kids do
                                if kids[i] and KEEP[kids[i].Name] then
                                    out[#out + 1] = kids[i]
                                end
                            end
                            return out
                        end
                    end
                end
            end
            return oldNc(self, ...)
        end))
    end)
    task.delay(6, function()
        undone = true
        pcall(function()
            if oldNc then hookmetamethod(game, "__namecall", oldNc) end
        end)
    end)
end

_G.SXE_PrioSet = _G.SXE_PrioSet or {}
_G.SXE_NukePlotPodiums = function() end
_G.SXE_StripNonPrioPodiums = function() end
_G.SXE_StripNoPrioPlots = function() end
_G.SXE_LockPrioPlot = function() end

local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local CollectionService = game:GetService("CollectionService")
local THRESHOLD = 10_000_000
local SCAN_TIMEOUT = 90
if _G.Rose20MLoaderStop then _G.Rose20MLoaderStop() end

local running, connections = true, {}
local retained = {}
local floorNames = {
    Ground = true, Ground_Left = true, Ground_Right = true,
    Carpet = true, Floor = true, Baseplate = true,
}

local gameplayRoots = {
    Interacts = true, ToolsAdds = true, __PROJECTILES = true,
    Events = true, Debris = true,
}

local protectedKeywords = {
    "turret", "tourelle", "sentry",
    "mine", "landmine",
}

local function matchesProtectedKeyword(name)
    if type(name) ~= "string" then return false end
    local lower = name:lower()
    for _, keyword in ipairs(protectedKeywords) do
        if lower:find(keyword, 1, true) then
            return true
        end
    end
    return false
end

local function isProtectedObject(object)
    if not object then return false end
    local current = object
    while current and current ~= Workspace do
        if matchesProtectedKeyword(current.Name) then
            return true
        end
        for _, tag in ipairs(CollectionService:GetTags(current)) do
            if matchesProtectedKeyword(tag) then
                return true
            end
        end
        current = current.Parent
    end
    return false
end

local function isBrainrotVisual(object)
    return CollectionService:HasTag(object, "ClientRenderBrainrot")
        or CollectionService:HasTag(object, "RenderedMovingAnimal")
        or CollectionService:HasTag(object, "Animal")
end

local function delete(object)
    if not (object and object.Parent) then return end
    if isBrainrotVisual(object) or isProtectedObject(object) then return end
    if object:IsA("Sound") then
        pcall(function() object.Parent = SoundService end)
        return
    end
    for _, descendant in ipairs(object:GetDescendants()) do
        if isBrainrotVisual(descendant) and not object:IsDescendantOf(Workspace:FindFirstChild("Plots") or object) then
            pcall(function() descendant.Parent = Workspace end)
        elseif isProtectedObject(descendant) then
            pcall(function() descendant.Parent = Workspace end)
        elseif descendant:IsA("Sound") then
            pcall(function() descendant.Parent = SoundService end)
        end
    end
    if isProtectedObject(object) then return end
    pcall(function() object:Destroy() end)
end

local function cleanMapChild(child)
    if floorNames[child.Name] or gameplayRoots[child.Name]
        or child.Name == "RenderedMovingAnimals"
        or child:IsA("Sound") or isBrainrotVisual(child) or isProtectedObject(child) then return end
    if child:IsA("Model") and
        (child.Name:match("_Clone$") or child:FindFirstChildOfClass("Humanoid")) then return end
    delete(child)
end

local function lightenVisualEffect(object)
    if isProtectedObject(object) then return end
    pcall(function()
        if object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Beam")
            or object:IsA("Fire") or object:IsA("Smoke") or object:IsA("Sparkles") then
            object.Enabled = false
        elseif object:IsA("PointLight") or object:IsA("SpotLight") or object:IsA("SurfaceLight") then
            object.Enabled = false
        elseif object:IsA("BasePart") then
            object.CastShadow = false
            if object:IsA("MeshPart") then
                object.RenderFidelity = Enum.RenderFidelity.Performance
            end
        end
    end)
end

local function smoothVisiblePart(object)
    if not object:IsA("BasePart") or isProtectedObject(object) then return end
    pcall(function()
        object.TopSurface = Enum.SurfaceType.Smooth
        object.BottomSurface = Enum.SurfaceType.Smooth
        object.LeftSurface = Enum.SurfaceType.Smooth
        object.RightSurface = Enum.SurfaceType.Smooth
        object.FrontSurface = Enum.SurfaceType.Smooth
        object.BackSurface = Enum.SurfaceType.Smooth
        object.Material = Enum.Material.SmoothPlastic
        object.MaterialVariant = ""
        object.CastShadow = false
    end)
end

local function smoothFloorQuick(root)
    if isProtectedObject(root) then return end
    smoothVisiblePart(root)
    lightenVisualEffect(root)
    for _, object in ipairs(root:GetDescendants()) do
        if not isProtectedObject(object) then
            smoothVisiblePart(object)
            lightenVisualEffect(object)
        end
    end
end

local watchedMaps = setmetatable({}, {__mode = "k"})
local function watchMap(map)
    if watchedMaps[map] then return end
    watchedMaps[map] = true
    for _, child in ipairs(map:GetChildren()) do
        if floorNames[child.Name] then task.defer(smoothFloorQuick, child)
        else cleanMapChild(child) end
    end
    connections[#connections + 1] = map.ChildAdded:Connect(function(child)
        if running then
            if floorNames[child.Name] then task.defer(smoothFloorQuick, child)
            else cleanMapChild(child) end
        end
    end)
end

local function keepRoot(object)
    if object.Name == "Plots" or object.Name == "Map" or gameplayRoots[object.Name]
        or object:IsA("Camera")
        or object.Name == "RenderedMovingAnimals"
        or object:IsA("Terrain") or object:IsA("Sound")
        or isBrainrotVisual(object)
        or isProtectedObject(object)
        or floorNames[object.Name] then return true end
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character == object then return true end
    end
    if object:IsA("Model") and
        (object.Name:match("_Clone$") or object:FindFirstChildOfClass("Humanoid")) then
        return true
    end
    return false
end

for _, object in ipairs(Workspace:GetChildren()) do
    if object.Name == "Map" then watchMap(object)
    elseif floorNames[object.Name] then task.defer(smoothFloorQuick, object)
    elseif not keepRoot(object) then delete(object) end
end
connections[#connections + 1] = Workspace.ChildAdded:Connect(function(object)
    if not running then return end
    task.defer(function()
        if not running or not object.Parent then return end
        if object.Name == "Map" then watchMap(object)
        elseif floorNames[object.Name] then task.defer(smoothFloorQuick, object)
        elseif not keepRoot(object) then delete(object) end
    end)
end)

local plots = Workspace:WaitForChild("Plots", 90)
if not plots then warn("[20M Loader] No aparecieron Plots."); return end
task.defer(function()
    for _, plot in ipairs(plots:GetChildren()) do
        local podiums = plot:FindFirstChild("AnimalPodiums")
        for i, part in ipairs(plot:GetDescendants()) do
            if not isProtectedObject(part) then
                if not (podiums and part:IsDescendantOf(podiums)) then
                    smoothVisiblePart(part)
                end
                lightenVisualEffect(part)
            end
            if i % 300 == 0 then task.wait() end
        end
    end
end)

local datas = ReplicatedStorage:WaitForChild("Datas", 90)
assert(datas, "[20M Loader] No se encontraron los datos de brainrots.")
local okAnimals, animalsData = pcall(require, datas:WaitForChild("Animals", 90))
local okMutations, mutations = pcall(require, datas:WaitForChild("Mutations", 90))
local okTraits, traitsData = pcall(require, datas:WaitForChild("Traits", 90))
local okGame, gameData = pcall(require, datas:WaitForChild("Game", 90))
assert(okAnimals and type(animalsData) == "table" and okMutations and okTraits and okGame,
    "[20M Loader] No se pudieron cargar los datos de generación.")

local function generation(index, mutation, traits)
    local animal = animalsData[index]
    if not animal then return nil end
    local base = animal.Generation
    if not base then
        local modifier = gameData.Game and gameData.Game.AnimalGanerationModifier
        if type(modifier) ~= "number" then return nil end
        base = (animal.Price or 0) * modifier
    end
    local mult = 1
    local mutationData = mutation and mutations[mutation]
    if mutationData then mult = mult + (mutationData.Modifier or 0) end
    local sleepy = false
    for _, trait in pairs(traits or {}) do
        if trait == "Sleepy" then sleepy = true
        else
            local traitData = traitsData[trait]
            if traitData then mult = mult + (traitData.MultiplierModifier or 0) end
        end
    end
    local result = base * mult
    if sleepy then result = result * 0.5 end
    return math.round(result)
end

local packages = ReplicatedStorage:WaitForChild("Packages", 90)
local syncFolder = packages and packages:WaitForChild("Synchronizer", 90)
local requestData = syncFolder and syncFolder:WaitForChild("RequestData", 90)
assert(requestData and requestData:IsA("RemoteFunction"),
    "[20M Loader] No se encontró RequestData del synchronizer.")

local function findMyPlot()
    for _, plot in ipairs(plots:GetChildren()) do
        local sign = plot:FindFirstChild("PlotSign")
        if sign then
            local marker = sign:FindFirstChild("YourBase")
            if marker and marker:IsA("BillboardGui") and marker.Enabled then
                return plot
            end
            local surfaceGui = sign:FindFirstChildWhichIsA("SurfaceGui", true)
            local label = surfaceGui and surfaceGui:FindFirstChildWhichIsA("TextLabel", true)
            if label then
                local text = label.Text:lower()
                if text:find(LocalPlayer.Name:lower(), 1, true)
                    or text:find(LocalPlayer.DisplayName:lower(), 1, true) then
                    return plot
                end
            end
        end
    end
end

_G.Rose20MLoaderStop = function()
    running = false
    for _, connection in ipairs(connections) do connection:Disconnect() end
end

local function readPlot(plot)
    local instanceCache
    if type(_G.JAF_InstanceChans) == "function" then
        local ok, channels = pcall(_G.JAF_InstanceChans)
        local channel = ok and type(channels) == "table" and channels[plot.Name]
        if channel then instanceCache = rawget(channel, "CacheTable") end
    end
    local ok, result = pcall(function() return requestData:InvokeServer(plot.Name) end)
    local cache = ok and type(result) == "table" and result or instanceCache
    if type(cache) ~= "table" then return nil end
    local animals = cache.AnimalList or cache.Animals
    if type(animals) ~= "table" then
        if cache.Owner == nil and next(cache) ~= nil then animals = {} else return nil end
    end
    local keepSlots = {}
    local function checkAnimals(list)
        if type(list) ~= "table" then return true end
        for slot, animal in pairs(list) do
            if type(animal) == "table" and animal.Index then
                local amount = generation(animal.Index, animal.Mutation, animal.Traits)
                if type(amount) ~= "number" then return false end
                if amount > THRESHOLD then keepSlots[tostring(slot)] = true end
            end
        end
        return true
    end
    if not checkAnimals(animals) or not checkAnimals(type(instanceCache) == "table"
        and (instanceCache.AnimalList or instanceCache.Animals)) then return nil end
    return keepSlots, cache.Owner or (instanceCache and instanceCache.Owner)
end

local deadline = os.clock() + SCAN_TIMEOUT
local snapshot, previousSignature, myPlotName = nil, nil, nil
repeat
    local current, complete = {}, true
    myPlotName = (findMyPlot() or {}).Name
    local list = plots:GetChildren()
    if #list == 0 then complete = false end
    local remaining = #list
    for _, plot in ipairs(list) do
        task.spawn(function()
            local slots, owner = readPlot(plot)
            if not slots then
                complete = false
            else
                current[plot.Name] = slots
                if not myPlotName and owner ~= nil then
                    if owner == LocalPlayer or owner == LocalPlayer.Name
                        or owner == LocalPlayer.UserId
                        or type(owner) == "table" and
                            (owner.UserId == LocalPlayer.UserId or owner.Name == LocalPlayer.Name) then
                        myPlotName = plot.Name
                    end
                end
            end
            remaining -= 1
        end)
    end
    while remaining > 0 and running and os.clock() < deadline do task.wait(0.03) end
    if remaining > 0 then complete = false end
    if complete and myPlotName then
        local signatureParts = {}
        for plotName, slots in pairs(current) do
            local names = {}
            for slot in pairs(slots) do names[#names + 1] = slot end
            table.sort(names)
            signatureParts[#signatureParts + 1] = plotName .. ":" .. table.concat(names, ",")
        end
        table.sort(signatureParts)
        local signature = table.concat(signatureParts, "|")
        if signature == previousSignature then
            snapshot = current; break
        end
        previousSignature = signature
    else
        previousSignature = nil
    end
    if previousSignature then task.wait(0.06) else task.wait(0.2) end
until not running or os.clock() > deadline
if not snapshot or not running then
    warn("[20M Loader] Scan o detección de tu base incompletos: no se borró nada.")
    return
end
retained = snapshot
print("[20M Loader] Scanner completo; comenzando limpieza de plots.")

local keptCount, removedCount = 0, 0
for _, plot in ipairs(plots:GetChildren()) do
    if not running then return end
    if plot.Name == myPlotName or next(retained[plot.Name] or {}) then
        keptCount += 1
    else
        delete(plot)
        removedCount += 1
    end
end

local function smooth(object)
    if isProtectedObject(object) then return end
    lightenVisualEffect(object)
    if object:IsA("BasePart") then
        smoothVisiblePart(object)
        pcall(function()
            if object:IsA("MeshPart") then object.TextureID = "" end
        end)
    elseif object:IsA("Decal") or object:IsA("Texture") or object:IsA("SurfaceAppearance") then
        delete(object)
    elseif object:IsA("SpecialMesh") then
        pcall(function() object.TextureId = "" end)
    end
end

local function smoothTree(root, plot)
    if not root or isProtectedObject(root) then return end
    local podiums = plot and plot:FindFirstChild("AnimalPodiums")
    smooth(root)
    for i, object in ipairs(root:GetDescendants()) do
        if not isProtectedObject(object) then
            local visual = object
            local protectedVisual = false
            while visual and visual ~= plot and visual ~= root do
                if isBrainrotVisual(visual) then protectedVisual = true; break end
                visual = visual.Parent
            end
            if not protectedVisual and not (podiums and object:IsDescendantOf(podiums)) then
                smooth(object)
            else
                lightenVisualEffect(object)
            end
        end
        if i % 250 == 0 then RunService.Heartbeat:Wait() end
    end
end

local map = Workspace:FindFirstChild("Map")
if map then
    for _, child in ipairs(map:GetChildren()) do
        if floorNames[child.Name] then smoothTree(child) end
    end
end
for _, child in ipairs(Workspace:GetChildren()) do
    if floorNames[child.Name] then smoothTree(child) end
end
for _, plot in ipairs(plots:GetChildren()) do smoothTree(plot, plot) end
connections[#connections + 1] = Workspace.DescendantAdded:Connect(function(object)
    if not running or isProtectedObject(object) then return end
    local plotAncestor = object
    while plotAncestor and plotAncestor.Parent ~= plots do
        plotAncestor = plotAncestor.Parent
    end
    local isPlotBase = plotAncestor and plotAncestor.Parent == plots
        and not object:FindFirstAncestor("AnimalPodiums")
    local insideFloor = false
    local ancestor = object
    while ancestor and ancestor ~= Workspace do
        if floorNames[ancestor.Name] then insideFloor = true; break end
        ancestor = ancestor.Parent
    end
    if isPlotBase or insideFloor then
        smooth(object)
    else
        lightenVisualEffect(object)
    end
end)

for _, effect in ipairs(Lighting:GetChildren()) do
    if effect:IsA("PostEffect") or effect:IsA("Atmosphere") or effect:IsA("Sky")
        or effect:IsA("Clouds") then delete(effect) end
end
pcall(function()
    Lighting.GlobalShadows = false
    Lighting.FogEnd = 1e9
    Lighting.EnvironmentDiffuseScale = 0
    Lighting.EnvironmentSpecularScale = 0
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end)
print("[10M Loader] Mapa limpiado con piso conservado. Plots conservados:", keptCount,
    "| Plots borrados:", removedCount)
end