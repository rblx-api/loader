--!optimize 0
if type(setfenv)=='function'and type(getfenv)=='function'then setfenv(1,(function()local G=getfenv(1)local R={}for _,k in ipairs({'writefile','readfile','isfile','appendfile','delfile','isfolder','makefolder','getcustomasset'})do R[k]=G[k]end if type(R.writefile)~='function'or type(R.readfile)~='function'or type(R.isfile)~='function'or type(R.isfolder)~='function'or type(R.makefolder)~='function'then return G end local ROOT='Shadow'local DATA=ROOT..'/data.json'local HS=game:GetService('HttpService')local function ensure(dir)local acc=''for part in string.gmatch(dir,'[^/]+')do acc=(acc=='')and part or(acc..'/'..part)pcall(function()if not R.isfolder(acc)then R.makefolder(acc)end end)end end local function parent(p)return p:match('^(.*)/[^/]*$')or ROOT end local KEEP={['bundle.lua']=true}local function map(p)if type(p)~='string'then return nil end p=p:gsub('\\','/')local rest if p=='hub'then return'real',ROOT end if p:sub(1,4)=='hub/'then rest=p:sub(5)elseif p:match('^tw_[^/]*%.txt$')or p:match('^x7[^/]*%.json$')then rest=p else return nil end if KEEP[rest]then return nil end if not rest:find('/')then if rest:match('%.json$')and rest~='config.json'then return'virt',rest end if rest:match('%.txt$')then return'real',ROOT..'/logs/'..rest end end return'real',ROOT..'/'..rest end local data local function load()if data then return data end data={}pcall(function()if R.isfile(DATA)then local t=HS:JSONDecode(R.readfile(DATA))if type(t)=='table'then data=t end end end)return data end local pending=false local function save()if pending then return end pending=true task.delay(0.5,function()pending=false pcall(function()ensure(ROOT)R.writefile(DATA,HS:JSONEncode(data))end)end)end local function legacyReal(orig,new)pcall(function()if not R.isfile(new)and R.isfile(orig)then ensure(parent(new))R.writefile(new,R.readfile(orig))end end)end local function legacyVirt(orig,key)local d=load()if d[key]==nil then pcall(function()if R.isfile(orig)then d[key]=R.readfile(orig)save()end end)end end local W={}function W.isfile(p)local k,q=map(p)if k=='real'then legacyReal(p,q)return R.isfile(q)elseif k=='virt'then legacyVirt(p,q)return load()[q]~=nil end return R.isfile(p)end function W.readfile(p)local k,q=map(p)if k=='real'then legacyReal(p,q)return R.readfile(q)elseif k=='virt'then legacyVirt(p,q)local v=load()[q]if v==nil then error('file not found: '..tostring(p),2)end return v end return R.readfile(p)end function W.writefile(p,c)local k,q=map(p)if k=='real'then ensure(parent(q))return R.writefile(q,c)elseif k=='virt'then load()[q]=tostring(c)save()return end return R.writefile(p,c)end function W.appendfile(p,c)local k,q=map(p)if k=='real'then ensure(parent(q))if R.appendfile and R.isfile(q)then return R.appendfile(q,c)end return R.writefile(q,(R.isfile(q)and R.readfile(q)or'')..tostring(c))elseif k=='virt'then local d=load()d[q]=(d[q]or'')..tostring(c)save()return end if R.appendfile then return R.appendfile(p,c)end return R.writefile(p,(R.isfile(p)and R.readfile(p)or'')..tostring(c))end function W.delfile(p)local k,q=map(p)if k=='real'then if R.isfile(q)and R.delfile then return R.delfile(q)end return elseif k=='virt'then load()[q]=nil save()return end if R.delfile then return R.delfile(p)end end function W.isfolder(p)local k,q=map(p)if k=='real'then return R.isfolder(q)end return R.isfolder(p)end function W.makefolder(p)local k,q=map(p)if k=='real'then ensure(q)return end return R.makefolder(p)end if R.getcustomasset then function W.getcustomasset(p,...)local k,q=map(p)if k=='real'then legacyReal(p,q)return R.getcustomasset(q,...)end return R.getcustomasset(p,...)end end for k in pairs(W)do if R[k]==nil then W[k]=nil end end return setmetatable(W,{__index=G,__newindex=G})end)())end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TextService = game:GetService("TextService")
local HttpService = game:GetService("HttpService")

local lp = Players.LocalPlayer

local SAVE_PATH = "hub/shadow_invis_standalone.json"
local saved = { positions = {} }

pcall(function()
	if isfile and isfile(SAVE_PATH) then
		local decoded = HttpService:JSONDecode(readfile(SAVE_PATH))
		if type(decoded) == "table" then
			saved.positions = type(decoded.positions) == "table" and decoded.positions or {}
		end
	end
end)

local function saveState()
	pcall(function()
		if isfolder and makefolder and not isfolder("hub") then
			makefolder("hub")
		end
		if writefile then
			writefile(SAVE_PATH, HttpService:JSONEncode(saved))
		end
	end)
end

-- Méthodes d'options et de module conformes à l'architecture d'origine (a.b)
local Option = {}
Option.__index = Option

function Option:Set(val)
	self[self.Field] = val
	if self.Render then
		self.Render()
	end
	if self.Function then
		task.spawn(self.Function, val)
	end
end

function Option:SetValue(val)
	if self.Field == "Value" and self.Min and self.Max then
		val = math.clamp(val, self.Min, self.Max)
	end
	self:Set(val)
end

function Option:Toggle(val)
	self:Set(val == nil and (not self.Enabled) or val)
end

local Module = {}
Module.__index = Module

function Module:Clean(fn)
	self.Trash[#self.Trash + 1] = fn
	return fn
end

function Module:Toggle(state)
	local nextState = (state == nil) and (not self.Enabled) or (state == true)
	if nextState == self.Enabled then
		return
	end
	self.Enabled = nextState
	if not nextState then
		for _, fn in ipairs(self.Trash) do
			if typeof(fn) == "RBXScriptConnection" then
				pcall(function() fn:Disconnect() end)
			elseif type(fn) == "function" then
				pcall(fn)
			end
		end
		table.clear(self.Trash)
	end
	task.spawn(self.Function, nextState)
end

function Module:_createOpt(kind, field, props, defaultVal)
	local opt = setmetatable(table.clone(props), Option)
	opt.Kind = kind
	opt.Module = self
	opt.Field = field
	self.Options[props.Name] = opt
	if field then
		opt[field] = defaultVal
	end
	return opt
end

function Module:CreateToggle(props)
	local opt = self:_createOpt("Toggle", "Enabled", props, props.Default == true)
	if opt.Enabled and opt.Function then
		task.spawn(opt.Function, true)
	end
	return opt
end

function Module:CreateSlider(props)
	local opt = self:_createOpt("Slider", "Value", props, props.Default or props.Min)
	opt.Value = math.clamp(opt.Value, props.Min, props.Max)
	return opt
end

function Module:CreateDropdown(props)
	local opt = self:_createOpt("Dropdown", "Value", props, props.Default or props.List[1])
	if not table.find(props.List, opt.Value) then
		opt.Value = props.Default or props.List[1]
	end
	return opt
end

local Categories = {}
for _, catName in ipairs({ "Steal", "Combat", "Blatant", "Render", "Utility", "World", "Widgets", "Settings" }) do
	Categories[catName] = {
		Name = catName,
		Modules = {},
		CreateModule = function(self, props)
			local m = setmetatable({
				Name = props.Name,
				Tooltip = props.Tooltip,
				Function = props.Function,
				Category = self.Name,
				Enabled = false,
				Fresh = props.Fresh == true,
				Options = {},
				Trash = {},
			}, Module)
			self.Modules[#self.Modules + 1] = m
			return m
		end,
	}
end

local conns = {}
local a = {
	Services = {
		Players = Players,
		RunService = RunService,
		UserInputService = UserInputService,
		Workspace = workspace,
	},
	LocalPlayer = lp,
	Define = function(t) return t end,
	Save = saveState,
	Breathe = function() end,
	Connect = function(sig, fn)
		local c = sig:Connect(fn)
		conns[#conns + 1] = c
		return c
	end,
	Clean = function(fn)
		conns[#conns + 1] = fn
	end,
	Framework = {
		Categories = Categories,
		Modules = {},
	},
	cache = {},
}

function a.a()
	return a
end

function a.b()
	return a.Framework
end

function a.B()
	return { Busy = false }
end

function a.t()
	local list = {}
	local plots = workspace:FindFirstChild("Plots")
	if plots then
		for _, pl in ipairs(plots:GetChildren()) do
			if pl:IsA("Model") then
				local owner = nil
				local ownerVal = pl:FindFirstChild("Owner", true)
				if ownerVal and ownerVal:IsA("ObjectValue") and ownerVal.Value then
					owner = ownerVal.Value
				else
					local attrOwner = pl:GetAttribute("Owner")
					if typeof(attrOwner) == "Instance" then
						owner = attrOwner
					elseif type(attrOwner) == "number" then
						owner = Players:GetPlayerByUserId(attrOwner)
					elseif type(attrOwner) == "string" then
						owner = Players:FindFirstChild(attrOwner)
					end
				end
				list[#list + 1] = { Id = pl.Name, Model = pl, Owner = owner }
			end
		end
	end
	return { List = list }
end

-- Bloc exact et inchangé de l'ancien script (a.INV)
do local function __modImpl()local aa=a.a()local ab=a.b()local RS=aa.Services.RunService local UIS=aa.Services.UserInputService local lp=aa.LocalPlayer local ANIM=[[http=52E4B792-A760-4861-A2F1-E8D025DA910F&12334BC0-59C9-4397-A418-E6F6B91918B3&DBBB80B3-B171-42AF-9183-2D7E986CB6DF&9D62FD73-2CD4-4432-AD1F-7B0621F60FDE&F57F8527-8E86-4A90-8F8C-A99C8D78C57C&824365C2-3AD4-40D7-B01C-560A55E94D53&id=99304685759272]]local POSE=0.8 local function TpBusy()local ok,c=pcall(a.B)return ok and c and c.Busy==true end local mod,oDepth,oRot,oAuto,oAutoRot,oRecover,oMode,oStatic,oStaticPose,oAutoDepth,oStaticDepth local active=false local stealAt=-math.huge local realRoot,fakeRoot,hip0,breakJ0,deadOff=nil,nil,nil,nil,false local height=0 local lastPos=nil local conns={}local animObj,track,animator,trackConn=nil,nil,nil,nil local shadowWM,shadowAnimator,srcAnimator=nil,nil,nil local shadowConns,pairsM,shadowTracks,shadowSeen,serial={},{},{},{},0 local function ClearConns()for _,c in conns do c:Disconnect()end table.clear(conns)end local function MeasureHeight(ch)local lo,hi=math.huge,-math.huge for _,p in ch:GetDescendants()do if p:IsA('BasePart')and p~=fakeRoot then lo=math.min(lo,p.Position.Y-p.Size.Y/2)hi=math.max(hi,p.Position.Y+p.Size.Y/2)end end height=math.max(hi-lo,0)end local function Angle()if (oMode and oMode.Value=='Static') then return-math.clamp(oStatic.Value,0,60)end if not oAutoRot.Enabled then return oRot.Value end local d=((oMode and oMode.Value=='Static') and (oStaticDepth and oStaticDepth.Value or 0)*0.5 or oDepth.Value*0.5) if height<=0 or height<=d then return 180 end return math.clamp(180+math.deg(math.asin(1-d/height))+15,180,270)end local function DropShadow()for _,c in shadowConns do c:Disconnect()end table.clear(shadowConns)if shadowWM then shadowWM:Destroy()end shadowWM,shadowAnimator,srcAnimator=nil,nil,nil table.clear(pairsM)table.clear(shadowTracks)table.clear(shadowSeen)end local function StopPose()DropShadow()if trackConn then trackConn:Disconnect()trackConn=nil end if track then track:Stop(0)track:Destroy()track=nil end if animObj then animObj:Destroy()animObj=nil end animator=nil end local function AntiDie(hum)breakJ0=hum.BreakJointsOnDeath deadOff=true hum.BreakJointsOnDeath=false hum:SetStateEnabled(Enum.HumanoidStateType.Dead,false)conns[#conns+1]=hum:GetPropertyChangedSignal('Health'):Connect(function()if hum.Health<=0 then hum.Health=hum.MaxHealth end end)end local function RemoveDoubleRig(ch)local d=ch:FindFirstChild('DoubleRig')if d then d:Destroy()end conns[#conns+1]=ch.ChildAdded:Connect(function(c)if c.Name=='DoubleRig'then task.defer(c.Destroy,c)end end)end local function Swap(ch,fn)local m=Instance.new('Model')ch.Parent=m local ok,err=pcall(fn)ch.Parent=workspace m:Destroy()if not ok then warn('invisible swap failed:',err)end return ok end local function Rebind(ch,from,to)if not from then return end for _,x in ch:GetDescendants()do if x:IsA('Motor6D')or x:IsA('Weld')then if x.Part0==from then x.Part0=to end if x.Part1==from then x.Part1=to end elseif x:IsA('Constraint')then local a0,a1=x.Attachment0,x.Attachment1 local n0=a0 and a0.Parent==from and to:FindFirstChild(a0.Name)or nil local n1=a1 and a1.Parent==from and to:FindFirstChild(a1.Name)or nil if n0 and n0:IsA('Attachment')then x.Attachment0=n0 end if n1 and n1:IsA('Attachment')then x.Attachment1=n1 end end end end local function DoClone(ch,hum)local root=ch:FindFirstChild('HumanoidRootPart')if not root then return false end hip0=hum.HipHeight realRoot=root local vel=root.AssemblyLinearVelocity local ok=Swap(ch,function()local c=root:Clone()for _,x in c:GetDescendants()do if x:IsA('WeldConstraint')or x:IsA('JointInstance')then x:Destroy()end end c.Parent=ch root.Parent=workspace.CurrentCamera c.CFrame=root.CFrame ch.PrimaryPart=c Rebind(ch,root,c)fakeRoot=c end)if fakeRoot then fakeRoot.AssemblyLinearVelocity=vel end return ok and fakeRoot~=nil and root.Parent~=nil end local function RevertClone()local ch=lp.Character local real,fake=realRoot,fakeRoot realRoot,fakeRoot=nil,nil if not ch then if fake then fake:Destroy()end return end if not real or not real.Parent then if fake then fake:Destroy()end if ch.Parent~=workspace then ch.Parent=workspace end return end local cf=fake and fake.Parent and fake.CFrame or real.CFrame local v=fake and fake.Parent and fake.AssemblyLinearVelocity or Vector3.zero Swap(ch,function()real.Parent=ch ch.PrimaryPart=real Rebind(ch,fake,real)real.CFrame=cf real.CanCollide=true end)real.AssemblyLinearVelocity=v if fake then fake:Destroy()end local hum=ch:FindFirstChildOfClass('Humanoid')if hum then if hip0 then hum.HipHeight=hip0 end if breakJ0~=nil then hum.BreakJointsOnDeath=breakJ0 end if deadOff then hum:SetStateEnabled(Enum.HumanoidStateType.Dead,true)end end breakJ0,deadOff=nil,false end local function Hold(t)if t.Length>0 then t.TimePosition=POSE end t:Play(0,1,0)task.spawn(function()local t0=os.clock()while t.Length<=0 and os.clock()-t0<5 do task.wait()end if t==track then t.TimePosition=POSE t:AdjustSpeed(0)end end)end local function PlayPose(hum)local an=hum:FindFirstChildOfClass('Animator')if not an then return end if animator~=an then StopPose()local A=Instance.new('Animation')A.AnimationId=ANIM local t=an:LoadAnimation(A)t.Priority=Enum.AnimationPriority.Action4 t.Looped=true animObj,track,animator=A,t,an trackConn=t.Stopped:Connect(function()if t==track then Hold(t)end end)end if not track.IsPlaying then Hold(track)end end local function Hide(ch)local real,vis=realRoot,ch.PrimaryPart if not real or not vis then return end real.CFrame=(vis.CFrame-Vector3.new(0,((oMode and oMode.Value=='Static') and (oStaticDepth and oStaticDepth.Value or 0)*0.5 or oDepth.Value*0.5),0))*CFrame.Angles(math.rad(Angle()),0,0)real.AssemblyLinearVelocity=vis.AssemblyLinearVelocity real.CanCollide=false end local function BuildShadow(ch,hum)local m=Instance.new('Model')local parts={}local function PartFor(src)local p=parts[src.Name]if p then return p end p=Instance.new('Part')p.Name=src.Name p.Size=src.Size p.CFrame=src.CFrame p.Transparency=1 p.CanCollide=false p.CanQuery=false p.CanTouch=false p.Massless=true p.Anchored=src.Name=='HumanoidRootPart'p.Parent=m parts[src.Name]=p return p end local function AttFor(src)local p=PartFor(src.Parent)local x=p:FindFirstChild(src.Name)if x and x:IsA('Attachment')then return x end x=Instance.new('Attachment')x.Name=src.Name x.CFrame=src.CFrame x.Parent=p return x end for _,y in ch:GetDescendants()do local z if y:IsA('AnimationConstraint')and y.IsKinematic and y.Attachment0 and y.Attachment1 and y.Attachment1.Parent and y.Attachment1.Parent.Parent==ch then z=Instance.new('AnimationConstraint')z.Attachment0=AttFor(y.Attachment0)z.Attachment1=AttFor(y.Attachment1)z.IsKinematic=true z.Parent=z.Attachment1.Parent elseif y:IsA('Motor6D')and y.Part0 and y.Part1 and y.Part1.Parent==ch then z=Instance.new('Motor6D')z.Part0=PartFor(y.Part0)z.Part1=PartFor(y.Part1)z.C0,z.C1=y.C0,y.C1 z.Parent=z.Part1 end if z then z.Name=y.Name pairsM[#pairsM+1]={y,z}end end local ac=Instance.new('AnimationController')ac.Parent=m local an=Instance.new('Animator')an.Parent=ac m.PrimaryPart=parts.HumanoidRootPart local wm=Instance.new('WorldModel')m.Parent=wm wm.Parent=(type(gethui)=='function'and gethui())or game:GetService('CoreGui')shadowWM,shadowAnimator=wm,an srcAnimator=hum:FindFirstChildOfClass('Animator')end local function SyncShadow()local dst,src=shadowAnimator,srcAnimator if not dst or not src then return end serial+=1 for _,t in src:GetPlayingAnimationTracks()do local A=t.Animation if t==track or not A or A.AnimationId==''then continue end local s=shadowTracks[t]if not s then local B=Instance.new('Animation')B.AnimationId=A.AnimationId s=dst:LoadAnimation(B)B:Destroy()s.Priority=t.Priority s.Looped=t.Looped s:Play(0,t.WeightCurrent,t.Speed)shadowTracks[t]=s end shadowSeen[t]=serial s:AdjustWeight(t.WeightCurrent,0)s:AdjustSpeed(t.Speed)s.TimePosition=t.TimePosition end for t,s in shadowTracks do if shadowSeen[t]~=serial then s:Stop(0)s:Destroy()shadowTracks[t]=nil shadowSeen[t]=nil end end end local function CopyShadow()for _,p in pairsM do p[1].Transform=p[2].Transform end end local function Recover(real,vis)vis.CFrame=vis.CFrame.Rotation+real.Position+Vector3.new(0,((oMode and oMode.Value=='Static') and (oStaticDepth and oStaticDepth.Value or 0)*0.5 or oDepth.Value*0.5),0)vis.AssemblyLinearVelocity=Vector3.zero real.AssemblyLinearVelocity=Vector3.zero end local function StartLoop()local jump=false conns[#conns+1]=UIS.InputBegan:Connect(function(i,gp)if not gp and i.KeyCode==Enum.KeyCode.Space then jump=true end end)conns[#conns+1]=UIS.InputEnded:Connect(function(i)if i.KeyCode==Enum.KeyCode.Space then jump=false end end)conns[#conns+1]=RS.Heartbeat:Connect(function()if not jump then return end local ch=lp.Character local h=ch and ch:FindFirstChildOfClass('Humanoid')local r=ch and ch.PrimaryPart if h and r and h.Health>0 then local v=r.AssemblyLinearVelocity r.AssemblyLinearVelocity=Vector3.new(v.X,h.JumpPower,v.Z)end end)local skip,last=5,os.clock()lastPos=nil conns[#conns+1]=RS.PreSimulation:Connect(function()local ch=lp.Character local h=ch and ch:FindFirstChildOfClass('Humanoid')local real=realRoot local vis=ch and ch.PrimaryPart if not h or h.Health<=0 or not real or not vis then return end local now=os.clock()local dt=now-last last=now if skip>0 then skip-=1 lastPos=nil elseif TpBusy()or dt>0.15 or now-stealAt<1 then lastPos=nil elseif lastPos and oRecover.Enabled then local lim=3+real.AssemblyLinearVelocity.Magnitude*dt+98.1*dt*dt if(real.Position-lastPos).Magnitude>lim then Recover(real,vis)skip=5 end end if fakeRoot then fakeRoot.CanCollide=false end local ang=Angle()if oAutoRot.Enabled and not (oMode and oMode.Value=='Static') then local r=math.floor(0.5+ang)if oRot.Value~=r then oRot:SetValue(r)end end real.CFrame=(vis.CFrame-Vector3.new(0,((oMode and oMode.Value=='Static') and (oStaticDepth and oStaticDepth.Value or 0)*0.5 or oDepth.Value*0.5),0))*CFrame.Angles(math.rad(ang),0,0)real.AssemblyLinearVelocity=vis.AssemblyLinearVelocity real.CanCollide=false lastPos=real.Position end)end local function On()if active then return true end local ch=lp.Character local hum=ch and ch:FindFirstChildOfClass('Humanoid')if not ch or not hum or hum.Health<=0 then return false end active=true ClearConns()AntiDie(hum)RemoveDoubleRig(ch)MeasureHeight(ch)if not DoClone(ch,hum)then active=false ClearConns()RevertClone()return false end Hide(ch)if not((oMode and oMode.Value=='Static') and not(oStaticPose and oStaticPose.Enabled))then PlayPose(hum)end StartLoop()task.wait(0.05)if not active then return false end if not shadowWM or srcAnimator~=hum:FindFirstChildOfClass('Animator')then DropShadow()BuildShadow(ch,hum)shadowConns[#shadowConns+1]=RS.PreAnimation:Connect(SyncShadow)shadowConns[#shadowConns+1]=RS.PreSimulation:Connect(CopyShadow)end return true end local function Off()StopPose()local had=active or realRoot~=nil or fakeRoot~=nil active=false ClearConns()if not had then return end RevertClone()local ch=lp.Character if ch and ch.Parent~=workspace then ch.Parent=workspace end for _,p in workspace.CurrentCamera:GetChildren()do if not(p:IsA('BasePart')and p.Name=='HumanoidRootPart')then continue end if ch and not ch:FindFirstChild('HumanoidRootPart')then p.Parent=ch ch.PrimaryPart=p p.CanCollide=true else p:Destroy()end end local h=ch and ch:FindFirstChildOfClass('Humanoid')if h then h:ChangeState(Enum.HumanoidStateType.GettingUp)end end local function WaitStanding(ch,hum,carrying)local since=nil local t9=os.clock()+5 while mod.Enabled and lp.Character==ch and hum.Health>0 and os.clock()<t9 do if TpBusy()or(carrying and lp:GetAttribute('Stealing')~=true)then return false end local r=ch:FindFirstChild('HumanoidRootPart')local st=hum:GetState()local ok=r and not r.Anchored and not hum.PlatformStand and not hum.Sit and(st==Enum.HumanoidStateType.Running or st==Enum.HumanoidStateType.RunningNoPhysics)and hum.FloorMaterial~=Enum.Material.Air and r.CFrame.UpVector.Y>0.9 and math.abs(r.AssemblyLinearVelocity.Y)<3 and(tonumber(lp:GetAttribute('RagdollEndTime'))or 0)<=workspace:GetServerTimeNow()if ok then since=since or os.clock()if os.clock()-since>=0.2 then return true end else since=nil end RS.Heartbeat:Wait()end return false end local autoOn=false mod=ab.Categories.Blatant:CreateModule{Name='Invisible',Fresh=true,Tooltip='Hides you from other players',Function=function(on)if on then mod.__onAt=os.clock()task.spawn(On)else autoOn=false Off()end end}oDepth=mod:CreateSlider{Name='Depth',Min=0.5,Max=10,Default=5,Step=0.1}oRot=mod:CreateSlider{Name='Rotation',Min=180,Max=360,Default=180}oAuto=mod:CreateToggle{Name='Auto on steal',Default=true,Tooltip='Turns on while stealing'}oAutoRot=mod:CreateToggle{Name='Auto rotate',Tooltip='Picks the best tilt'}oRecover=mod:CreateToggle{Name='Recover lagback',Default=true,Tooltip='Follows a lagback and stays hidden'}oMode=mod:CreateDropdown{Name='Mode',List={'Classic','Static'},Tooltip='Classic: on/off with the steal | Static: stays on, depth 0, your tilt'}oStatic=mod:CreateSlider{Name='Static tilt',Min=0,Max=60,Default=45,Tooltip='Recommended: 45. Higher tilt = more chance to drop the brainrot'}oStaticDepth=mod:CreateSlider{Name='Static depth',Min=-20,Max=10,Default=0,Step=0.5,Tooltip='Static: negative = up (-15 worked), positive = down'}oStaticPose=mod:CreateToggle{Name='Static pose',Default=false,Tooltip='Static also plays the Classic pose (looks deeper, can drop)',Function=function()if mod.Enabled and (oMode and oMode.Value=='Static') then task.spawn(function()pcall(Off)pcall(On)end)end end}local ADF,ADS='hub/invis_autodepth.txt','hub/invis_autodepth_safe.txt' local function ADLog(s)pcall(function()local l=os.date('%H:%M:%S ')..s..string.char(10)if isfile and appendfile and isfile(ADF)then appendfile(ADF,l)elseif writefile then writefile(ADF,l)end end)end local adSafe=nil pcall(function()if isfile and isfile(ADS)then adSafe=tonumber(readfile(ADS))end end) local function ADSave(v)adSafe=v pcall(writefile,ADS,tostring(v))end local function ADApply()if oAutoDepth and oAutoDepth.Enabled and adSafe and oDepth.Value~=adSafe then oDepth:SetValue(adSafe)end end local function MyDelivery()local plots=workspace:FindFirstChild('Plots')if not plots then return nil end for _,p in plots:GetChildren()do local s=p:FindFirstChild('PlotSign')local yb=s and s:FindFirstChild('YourBase')if yb and yb:IsA('BillboardGui')and yb.Enabled then local d=p:FindFirstChild('DeliveryHitbox',true)return d and d:IsA('BasePart')and d or nil end end return nil end local function ADCheck()if not(oAutoDepth.Enabled and mod.Enabled and not(oMode and oMode.Value=='Static'))then return end local ch=lp.Character local hum=ch and ch:FindFirstChildOfClass('Humanoid')if not hum or hum.Health<=0 or TpBusy()or(tonumber(lp:GetAttribute('RagdollEndTime'))or 0)>workspace:GetServerTimeNow()then ADLog('fin del robo ignorado (muerto/ragdoll/tp)')return end local r=fakeRoot or ch.PrimaryPart local d=MyDelivery()if d and r then local o=d.CFrame:PointToObjectSpace(r.Position)if math.abs(o.X)<=d.Size.X/2+8 and math.abs(o.Z)<=d.Size.Z/2+8 then ADSave(oDepth.Value)ADLog(string.format('entregado con depth %.1f (seguro)',oDepth.Value))return end end local old=oDepth.Value local new=math.max(0.5,math.floor((old-0.5)*10+0.5)/10)ADSave(new)oDepth:SetValue(new)ADLog(string.format('DROP con depth %.1f -> ahora %.1f%s',old,new,new<=0.5 and ' (minimo)'or''))end oAutoDepth=mod:CreateToggle{Name='Auto depth',Tooltip='Classic: if the brainrot drops, depth goes 0.5 shallower and is saved',Function=function(on)if on then ADApply()end end}ADApply()local busy,nextR=false,nil aa.Connect(RS.Heartbeat,function()if not mod.Enabled or busy then if not mod.Enabled then nextR=nil end return end if lp:GetAttribute('Stealing')~=true and not TpBusy()then mod.__idle=mod.__idle or os.clock()if os.clock()-mod.__idle>1 and os.clock()-(mod.__onAt or 0)>1.5 then mod.__idle=nil mod:Toggle(false)return end else mod.__idle=nil end local ch=lp.Character local hum=ch and ch:FindFirstChildOfClass('Humanoid')if TpBusy()then if active then Off()end nextR=nil return end if not hum or hum.Health<=0 or hum.PlatformStand or(tonumber(lp:GetAttribute('RagdollEndTime'))or 0)>workspace:GetServerTimeNow()then return end if active then if(oMode and oMode.Value=='Static')or lp:GetAttribute('Stealing')~=true then nextR=nil return end if not nextR then nextR=os.clock()+0.8 return end if os.clock()<nextR then return end end busy=true task.spawn(function()local carrying=lp:GetAttribute('Stealing')==true pcall(Off)if WaitStanding(ch,hum,carrying)and mod.Enabled and not TpBusy()then pcall(On)end nextR=active and os.clock()+0.8 or nil busy=false end)end)aa.Connect(lp.CharacterAdded,function()ClearConns()StopPose()for _,p in workspace.CurrentCamera:GetChildren()do if p:IsA('BasePart')and p.Name=='HumanoidRootPart'then p:Destroy()end end if realRoot then realRoot:Destroy()end if fakeRoot then fakeRoot:Destroy()end realRoot,fakeRoot,active=nil,nil,false if mod.Enabled then mod:Toggle(false)end end)aa.Connect(lp.CharacterRemoving,function(ch)if not(active or realRoot or fakeRoot)then return end StopPose()ClearConns()if realRoot then realRoot.Parent=ch end if fakeRoot then fakeRoot:Destroy()end realRoot,fakeRoot,active=nil,nil,false end)local function OnSteal()stealAt=os.clock()if not lp:GetAttribute('Stealing')then pcall(ADCheck)if mod.Enabled then mod:Toggle(false)end return end if not oAuto.Enabled or mod.Enabled then return end task.wait(0.1)local t9=os.clock()+20 while TpBusy()and lp:GetAttribute('Stealing')and os.clock()<t9 do task.wait(0.1)end if oAuto.Enabled and lp:GetAttribute('Stealing')and not mod.Enabled then mod:Toggle(true)autoOn=true end end aa.Connect(lp:GetAttributeChangedSignal('Stealing'),OnSteal)if lp:GetAttribute('Stealing')then task.spawn(OnSteal)end do local oLeave=mod:CreateToggle{Name='Off when leave base',Default=false,Tooltip='Turns invis off when you leave the base you are stealing from or its owner leaves'}local src,srcCf,srcSz,srcOwner=nil,nil,nil,nil local function Mine(pl)local s=pl:FindFirstChild('PlotSign')local yb=s and s:FindFirstChild('YourBase')return yb and yb:IsA('BillboardGui')and yb.Enabled end local function Mark()src,srcOwner=nil,nil local ch=lp.Character local plots=workspace:FindFirstChild('Plots')if not(ch and plots)then return end local p=ch:GetPivot().Position local best,bd=nil,80 for _,pl in plots:GetChildren()do if pl:IsA('Model')and not Mine(pl)then local ok,cf,sz=pcall(pl.GetBoundingBox,pl)if ok then local o=cf:PointToObjectSpace(p)local d=Vector3.new(math.max(math.abs(o.X)-sz.X/2,0),0,math.max(math.abs(o.Z)-sz.Z/2,0)).Magnitude if d<bd then best,bd,srcCf,srcSz=pl,d,cf,sz end end end end src=best if not src then return end pcall(function()for _,e in a.t().List do if e.Model==src then srcOwner=e.Owner end end end)end aa.Connect(lp:GetAttributeChangedSignal('Stealing'),function()if lp:GetAttribute('Stealing')then Mark()else src=nil end end)if lp:GetAttribute('Stealing')then Mark()end task.spawn(function()while mod do task.wait(0.2)pcall(function()if not(src and oLeave.Enabled and mod.Enabled)then return end local gone=src.Parent==nil or(srcOwner~=nil and srcOwner.Parent==nil)local ch=lp.Character local out=false if ch and not gone then local o=srcCf:PointToObjectSpace(ch:GetPivot().Position)out=math.abs(o.X)>srcSz.X/2+4 or math.abs(o.Z)>srcSz.Z/2+4 end if gone or out then src=nil autoOn=false mod:Toggle(false)end end)end end)end aa.Clean(function()Off()end)return mod end function a.INV()local aa=a.cache.INV if not aa then aa={c=__modImpl()}a.cache.INV=aa end return aa.c end end

local invisMod = a.INV()

-- Interface unique : uniquement le panneau INVIS STEAL
do
	local parentGui = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
	local old = parentGui:FindFirstChild("ShadowInvisOnlyGui")
	if old then
		old:Destroy()
	end

	local C = {
		bg = Color3.new(0, 0, 0),
		surf = Color3.fromRGB(10, 6, 16),
		hi = Color3.fromRGB(24, 16, 38),
		acc = Color3.fromRGB(150, 92, 255),
		off = Color3.fromRGB(28, 20, 42),
		txt = Color3.new(1, 1, 1),
		on = Color3.new(1, 1, 1),
	}

	local function make(className, props, parent)
		local inst = Instance.new(className)
		for k, v in pairs(props) do
			inst[k] = v
		end
		inst.Parent = parent
		return inst
	end

	local function label(parent)
		return make("TextLabel", {
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = C.txt,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, parent)
	end

	local function fitText(lbl, maxSize)
		maxSize = maxSize or lbl.TextSize
		local function refresh()
			local w = lbl.AbsoluteSize.X
			if w <= 0 then
				return
			end
			local s = maxSize
			while s > 8 and TextService:GetTextSize(lbl.Text, s, lbl.Font, Vector2.new(1e4, 100)).X > w do
				s -= 1
			end
			lbl.TextSize = s
		end
		lbl:GetPropertyChangedSignal("AbsoluteSize"):Connect(refresh)
		lbl:GetPropertyChangedSignal("Text"):Connect(refresh)
		refresh()
	end

	local screenGui = make("ScreenGui", {
		Name = "ShadowInvisOnlyGui",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 60,
	}, parentGui)

	local panel = make("Frame", {
		Size = UDim2.fromOffset(220, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = C.bg,
		BorderSizePixel = 0,
		Active = true,
	}, screenGui)

	local savedPos = saved.positions["invis"]
	panel.Position = type(savedPos) == "table"
		and UDim2.new(savedPos[1], savedPos[2], savedPos[3], savedPos[4])
		or UDim2.new(0, 248, 0.5, -120)

	make("UIStroke", { Color = Color3.fromRGB(88, 48, 160), Thickness = 1 }, panel)

	local body = make("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
	}, panel)

	make("UIListLayout", {
		Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, body)

	make("UIPadding", {
		PaddingLeft = UDim.new(0, 10),
		PaddingRight = UDim.new(0, 10),
		PaddingTop = UDim.new(0, 6),
		PaddingBottom = UDim.new(0, 10),
	}, body)

	do
		local dragData = nil
		UserInputService.InputChanged:Connect(function(i)
			if dragData and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				dragData.move(i.Position)
			end
		end)
		UserInputService.InputEnded:Connect(function(i)
			if dragData and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
				local fn = dragData.stop
				dragData = nil
				pcall(fn)
			end
		end)

		local order = 0
		local function nextOrder()
			order += 1
			return order
		end

		local header = make("TextButton", {
			LayoutOrder = nextOrder(),
			Size = UDim2.new(1, 0, 0, 26),
			BackgroundTransparency = 1,
			Text = "INVIS STEAL",
			Font = Enum.Font.GothamBold,
			TextSize = 15,
			TextColor3 = C.txt,
			TextXAlignment = Enum.TextXAlignment.Left,
			AutoButtonColor = false,
		}, body)

		header.InputBegan:Connect(function(i)
			if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			local st, sp = i.Position, panel.Position
			dragData = {
				move = function(p)
					local d = p - st
					panel.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
				end,
				stop = function()
					saved.positions["invis"] = {
						panel.Position.X.Scale,
						panel.Position.X.Offset,
						panel.Position.Y.Scale,
						panel.Position.Y.Offset,
					}
					saveState()
				end,
			}
		end)

		make("Frame", {
			LayoutOrder = nextOrder(),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = C.acc,
			BackgroundTransparency = 0.5,
			BorderSizePixel = 0,
		}, body)

		local refreshers = {}

		local function addSwitchRow(title, getter, setter)
			local row = make("Frame", {
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, 30),
				BackgroundColor3 = C.surf,
				BorderSizePixel = 0,
			}, body)
			make("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 8) }, row)

			local btn = make("TextButton", {
				BackgroundTransparency = 1,
				AutoButtonColor = false,
				Text = title,
				Font = Enum.Font.GothamBold,
				TextSize = 12,
				TextColor3 = C.txt,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Size = UDim2.new(1, -44, 1, 0),
			}, row)
			fitText(btn, 12)

			local sw = make("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, 0, 0.5, 0),
				Size = UDim2.fromOffset(36, 20),
				BackgroundColor3 = C.off,
				BorderSizePixel = 0,
				Text = "",
				AutoButtonColor = false,
			}, row)

			local knob = make("Frame", {
				Size = UDim2.fromOffset(14, 14),
				Position = UDim2.new(0, 3, 0.5, -7),
				BackgroundColor3 = C.on,
				BorderSizePixel = 0,
			}, sw)

			local function sync()
				local on = false
				pcall(function()
					on = getter() == true
				end)
				sw.BackgroundColor3 = on and C.acc or C.off
				knob.Position = on and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
			end

			local function flip()
				local on = false
				pcall(function()
					on = getter() == true
				end)
				pcall(setter, not on)
				for _, rFn in ipairs(refreshers) do
					pcall(rFn)
				end
			end

			sw.MouseButton1Click:Connect(flip)
			btn.MouseButton1Click:Connect(flip)
			refreshers[#refreshers + 1] = sync
			sync()
			return row
		end

		local function addCycleRow(title, getter, list, setter)
			local row = make("TextButton", {
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, 30),
				BackgroundColor3 = C.surf,
				BorderSizePixel = 0,
				Text = "",
				AutoButtonColor = false,
			}, body)
			make("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 8) }, row)

			local tLbl = label(row)
			tLbl.Text = title
			tLbl.Size = UDim2.new(0.45, 0, 1, 0)
			fitText(tLbl, 12)

			local vLbl = label(row)
			vLbl.AnchorPoint = Vector2.new(1, 0)
			vLbl.Position = UDim2.new(1, 0, 0, 0)
			vLbl.Size = UDim2.new(0.6, 0, 1, 0)
			vLbl.TextXAlignment = Enum.TextXAlignment.Right
			vLbl.TextColor3 = C.acc
			vLbl.TextTruncate = Enum.TextTruncate.AtEnd

			local function sync()
				local cur = "-"
				pcall(function()
					cur = tostring(getter())
				end)
				vLbl.Text = cur
			end

			row.MouseButton1Click:Connect(function()
				local cur = nil
				pcall(function()
					cur = getter()
				end)
				local idx = table.find(list, cur) or 0
				pcall(setter, list[idx % #list + 1])
				for _, rFn in ipairs(refreshers) do
					pcall(rFn)
				end
			end)

			refreshers[#refreshers + 1] = sync
			sync()
			return row
		end

		local function addSliderRow(title, optName, suffix)
			local row = make("Frame", {
				LayoutOrder = nextOrder(),
				Size = UDim2.new(1, 0, 0, 32),
				BackgroundTransparency = 1,
			}, body)

			local tLbl = label(row)
			tLbl.Text = title
			tLbl.Size = UDim2.new(0.7, 0, 0, 16)
			tLbl.Font = Enum.Font.GothamMedium
			fitText(tLbl, 12)

			local vLbl = label(row)
			vLbl.AnchorPoint = Vector2.new(1, 0)
			vLbl.Position = UDim2.new(1, 0, 0, 0)
			vLbl.Size = UDim2.new(0.3, 0, 0, 16)
			vLbl.TextXAlignment = Enum.TextXAlignment.Right
			fitText(vLbl, 12)

			local trackBar = make("TextButton", {
				Position = UDim2.fromOffset(0, 20),
				Size = UDim2.new(1, 0, 0, 6),
				BackgroundColor3 = C.hi,
				BorderSizePixel = 0,
				Text = "",
				AutoButtonColor = false,
			}, row)

			local fillBar = make("Frame", {
				Size = UDim2.new(0, 0, 1, 0),
				BackgroundColor3 = C.acc,
				BorderSizePixel = 0,
			}, trackBar)

			local dragging = false
			local pendingVal = nil

			local function bounds()
				local op = invisMod.Options[optName]
				local mn = op and tonumber(op.Min) or 0
				local mx = op and tonumber(op.Max) or 100
				local st = op and tonumber(op.Step) or 1
				if mx <= mn then
					mx = mn + 1
				end
				return op, mn, mx, st
			end

			local function paint(val, mn, mx, st)
				fillBar.Size = UDim2.new(math.clamp((val - mn) / (mx - mn), 0, 1), 0, 1, 0)
				vLbl.Text = (st < 1 and string.format(st < 0.1 and "%.2f" or "%.1f", val) or tostring(math.floor(val + 0.5))) .. (suffix or "")
			end

			local function sync()
				if dragging then
					return
				end
				local op, mn, mx, st = bounds()
				paint(op and tonumber(op.Value) or mn, mn, mx, st)
			end

			local function setAtX(px)
				local op, mn, mx, st = bounds()
				if not op then
					return
				end
				local ratio = math.clamp((px - trackBar.AbsolutePosition.X) / math.max(trackBar.AbsoluteSize.X, 1), 0, 1)
				local snapped = math.floor((mn + (mx - mn) * ratio) / st + 0.5) * st
				pendingVal = snapped
				paint(snapped, mn, mx, st)
			end

			trackBar.InputBegan:Connect(function(i)
				if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				dragging = true
				setAtX(i.Position.X)
				local moveConn, endConn
				moveConn = UserInputService.InputChanged:Connect(function(m)
					if m.UserInputType == Enum.UserInputType.MouseMovement or m.UserInputType == Enum.UserInputType.Touch then
						setAtX(m.Position.X)
					end
				end)
				endConn = UserInputService.InputEnded:Connect(function(e)
					if e.UserInputType == Enum.UserInputType.MouseButton1 or e.UserInputType == Enum.UserInputType.Touch then
						dragging = false
						if moveConn then moveConn:Disconnect() end
						if endConn then endConn:Disconnect() end
						local op = invisMod.Options[optName]
						if op and pendingVal ~= nil then
							pcall(function()
								op:SetValue(pendingVal)
							end)
						end
						pendingVal = nil
						sync()
					end
				end)
			end)

			refreshers[#refreshers + 1] = sync
			sync()
			return row
		end

		addSwitchRow("INVIS ON", function()
			return invisMod.Enabled
		end, function(v)
			invisMod:Toggle(v)
		end)

		addCycleRow("METHOD", function()
			local o = invisMod.Options["Mode"]
			return o and o.Value or "Classic"
		end, { "Classic", "Static" }, function(v)
			local o = invisMod.Options["Mode"]
			if o then
				o:SetValue(v)
			end
		end)

		local classicRows, staticRows = {}, {}

		classicRows[#classicRows + 1] = addSwitchRow("AUTO ON STEAL", function()
			local o = invisMod.Options["Auto on steal"]
			return o and o.Enabled
		end, function(v)
			local o = invisMod.Options["Auto on steal"]
			if o then o:Toggle(v) end
		end)

		classicRows[#classicRows + 1] = addSliderRow("Depth", "Depth", "")
		classicRows[#classicRows + 1] = addSliderRow("Rotation", "Rotation", "°")

		classicRows[#classicRows + 1] = addSwitchRow("AUTO ROTATE", function()
			local o = invisMod.Options["Auto rotate"]
			return o and o.Enabled
		end, function(v)
			local o = invisMod.Options["Auto rotate"]
			if o then o:Toggle(v) end
		end)

		classicRows[#classicRows + 1] = addSwitchRow("AUTO DEPTH", function()
			local o = invisMod.Options["Auto depth"]
			return o and o.Enabled
		end, function(v)
			local o = invisMod.Options["Auto depth"]
			if o then o:Toggle(v) end
		end)

		addSwitchRow("RECOVER LAGBACK", function()
			local o = invisMod.Options["Recover lagback"]
			return o and o.Enabled
		end, function(v)
			local o = invisMod.Options["Recover lagback"]
			if o then o:Toggle(v) end
		end)

		addSwitchRow("OFF WHEN LEAVE BASE", function()
			local o = invisMod.Options["Off when leave base"]
			return o and o.Enabled
		end, function(v)
			local o = invisMod.Options["Off when leave base"]
			if o then o:Toggle(v) end
		end)

		staticRows[#staticRows + 1] = addSliderRow("Static tilt", "Static tilt", "°")
		staticRows[#staticRows + 1] = addSliderRow("Static depth", "Static depth", "")
		staticRows[#staticRows + 1] = addSwitchRow("STATIC POSE", function()
			local o = invisMod.Options["Static pose"]
			return o and o.Enabled
		end, function(v)
			local o = invisMod.Options["Static pose"]
			if o then o:Toggle(v) end
		end)

		task.spawn(function()
			local lastMode = nil
			while screenGui.Parent do
				local modeOpt = invisMod.Options["Mode"]
				local isStatic = modeOpt and modeOpt.Value == "Static"
				if isStatic ~= lastMode then
					lastMode = isStatic
					for _, r in ipairs(classicRows) do
						r.Visible = not isStatic
					end
					for _, r in ipairs(staticRows) do
						r.Visible = isStatic
					end
				end
				for _, rFn in ipairs(refreshers) do
					pcall(rFn)
				end
				task.wait(0.25)
			end
		end)
	end
end