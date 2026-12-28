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