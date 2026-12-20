local Modules = { cache = {} }
do
	do
		local Callback = function()
			local List, Text, Number, Number2, Number3, Number4, Text2, Text3, Amount, Number5 =
				{}, "__ody_console", 1, 2000, 5000, 1, "OdysseyFinder", "OdysseyFinder/logs", 10, 4194304
			List.levels = { DEBUG = 1, INFO = 2, WARN = 3, ERROR = 4 }
			List.MAX_ENTRIES = Number2
			local Map, Info, Warn, Error, Print, Warn2, Task, Pcall, Xpcall, Type, Tostring, Select, Traceback, Clock, Date, Concat =
				{ "DEBUG", "INFO", "WARN", "ERROR" },
				List.levels.INFO,
				List.levels.WARN,
				List.levels.ERROR,
				print,
				warn,
				task,
				pcall,
				xpcall,
				type,
				tostring,
				select,
				type(debug) == "table" and debug.traceback or nil,
				os.clock,
				os.date,
				table.concat
			local Callback = function()
				if Type(getgenv) ~= "function" then return nil end
				local PcallResult, Value = Pcall(getgenv)
				if PcallResult and Type(Value) == "table" then return Value end
				return nil
			end
			local Value, Callback2 =
				Callback(),
				function()
					return {
						version = Number,
						started_at = Clock(),
						entries = {},
						head = 0,
						count = 0,
						seq = 0,
						last = nil,
						pending = {},
						flush_scheduled = false,
						file = { state = "new", path = nil, bytes = 0 },
					}
				end
			local Value2 = Value and rawget(Value, Text)
			if Type(Value2) ~= "table" or Value2.version ~= Number then
				Value2 = Callback2()
				if Value then Pcall(rawset, Value, Text, Value2) end
			end
			local Info2, Flag = Info, false
			if Value and rawget(Value, "_ODY_FORCE_LOGS") == true then Info2 = List.levels.DEBUG end
			local Callback3, Callback4 =
				function()
					local State = Value2.file.state
					return State == "new" or State == "open"
				end, function(EntriesAfterEntry) return string.format("%s [%8.3f] %-5s %s", Date("%H:%M:%S", EntriesAfterEntry.wall), EntriesAfterEntry.elapsed, Map[EntriesAfterEntry.level] or "LOG", EntriesAfterEntry.text) end
			List.format = Callback4
			local Callback5 = function(Last) return string.format("    (previous line repeated %d more times)", Last.repeats) end
			local Callback6, Callback7, Callback8, Callback9 =
				function()
					local Last = Value2.last
					if not Last or Last.repeats <= Last.written_repeats then return end
					Last.written_repeats = Last.repeats
					if Callback3() then Value2.pending[#Value2.pending + 1] = Callback5(Last) end
				end, function()
					if Type(listfiles) ~= "function" or Type(delfile) ~= "function" then return end
					local PcallResult, List = Pcall(listfiles, Text3)
					if not PcallResult or Type(List) ~= "table" then return end
					local List2 = {}
					for Index, Entry in ipairs(List) do
						if Type(Entry) == "string" and string.sub(Entry, -4) == ".log" then List2[#List2 + 1] = Entry end
					end
					table.sort(List2)
					for Index = 1, #List2 - (Amount - 1) do
						Pcall(delfile, List2[Index])
					end
				end, function(Argument)
					if Type(isfolder) ~= "function" or Type(makefolder) ~= "function" then return end
					local PcallResult, Value = Pcall(isfolder, Argument)
					if PcallResult and Value then return end
					Pcall(makefolder, Argument)
				end, function()
					local Text, Text2 = "?", "?"
					Pcall(function()
						Text = Tostring(game.PlaceId)
						Text2 = Tostring(game.JobId)
					end)
					return string.format("-- session %s, place %s, job %s\n", Date("%Y-%m-%d %H:%M:%S"), Text, Text2)
				end
			local Callback10 = function()
				local File = Value2.file
				if File.state ~= "new" then return File.state == "open" end
				File.state = "off"
				if Type(appendfile) ~= "function" or Type(writefile) ~= "function" then return false end
				Callback8(Text2)
				Callback8(Text3)
				Callback7()
				local Text = Text3 .. "/" .. Date("%Y%m%d_%H%M%S")
				local Text2 = Text .. ".log"
				if Type(isfile) == "function" then
					local Text3 = 1
					while Text3 < 100 and Select(2, Pcall(isfile, Text2)) == true do
						Text3 += 1
						Text2 = Text .. "_" .. Text3 .. ".log"
					end
				end
				local List = Callback9()
				if not Pcall(writefile, Text2, List) then return false end
				File.path = Text2
				File.bytes = #List
				File.state = "open"
				return true
			end
			local Callback11 = function()
				Callback6()
				local Pending = Value2.pending
				if #Pending == 0 then return end
				Value2.pending = {}
				if not Callback10() then return end
				local File, List = Value2.file, Concat(Pending, "\n") .. "\n"
				if File.bytes + #List > Number5 then
					List = [[-- log size limit reached, file logging stopped for this session
]]
					File.state = "full"
				end
				if not Pcall(appendfile, File.path, List) then
					File.state = "off"
					return
				end
				File.bytes += #List
			end

			function List.flush()
				Value2.flush_scheduled = false
				Pcall(Callback11)
			end

			local Callback12, Callback13 =
				function(Error2)
					if Error2 >= Error then
						List.flush()
						return
					end
					if Value2.flush_scheduled or Type(Task) ~= "table" then return end
					Value2.flush_scheduled = true
					Task.delay(Number4, List.flush)
				end, function(Argument)
					local Head = Value2.head % Number2 + 1
					Value2.head = Head
					Value2.entries[Head] = Argument
					if Value2.count < Number2 then
						Value2.count += 1
					end
				end

			function List.push(Error, TostringResult)
				if Type(Error) ~= "number" or Error < Info2 then return end
				TostringResult = Tostring(TostringResult)
				local Last = Value2.last
				if Last and Last.level == Error and Last.text == TostringResult then
					Last.repeats += 1
					return
				end
				Callback6()
				Value2.seq += 1
				local Info =
					{ seq = Value2.seq, level = Error, text = TostringResult, wall = os.time(), elapsed = Clock() - Value2.started_at, repeats = 0, written_repeats = 0 }
				Callback13(Info)
				Value2.last = Info
				local Value = Callback4(Info)
				if Flag then Pcall(Error >= Warn and Warn2 or Print, Value) end
				if Callback3() and #Value2.pending < Number3 then
					Value2.pending[#Value2.pending + 1] = Value
					Callback12(Error)
				end
			end

			local Callback14 = function(...)
				local SelectResult = Select("#", ...)
				if SelectResult == 1 then return Tostring((...)) end
				local Map = table.create(SelectResult)
				for Index = 1, SelectResult do
					Map[Index] = Tostring((Select(Index, ...)))
				end
				return Concat(Map, " ")
			end

			function List.debug(...)
				if List.levels.DEBUG < Info2 then return end
				List.push(List.levels.DEBUG, Callback14(...))
			end

			function List.print(...) List.push(Info, Callback14(...)) end
			List.info = List.print
			function List.warn(...) List.push(Warn, Callback14(...)) end
			function List.error(...) List.push(Error, Callback14(...)) end
			local Callback15, Callback16 =
				function(Argument)
					local TostringResult = Tostring(Argument)
					if Traceback then
						local PcallResult, Text = Pcall(Traceback, TostringResult, 2)
						if PcallResult and Type(Text) == "string" then return (string.gsub(Text, "%s+$", "")) end
					end
					return TostringResult
				end, function(XpcallResult, ...)
					if XpcallResult then return ... end
					List.push(Error, (...))
					return nil
				end

			function List.guard(GuardResult)
				if Type(GuardResult) ~= "function" then return GuardResult end
				return function(...) return Callback16(Xpcall(GuardResult, Callback15, ...)) end
			end

			local Map2 = {}
			if Type(Task) == "table" then
				for Key, TaskEntry in pairs(Task) do
					Map2[Key] = TaskEntry
				end
				Map2.spawn = function(GuardResult, ...) return Task.spawn(List.guard(GuardResult), ...) end
				Map2.defer = function(GuardResult, ...) return Task.defer(List.guard(GuardResult), ...) end
				Map2.delay = function(Argument, Flush, ...) return Task.delay(Argument, List.guard(Flush), ...) end
			end
			List.task = Map2
			function List.latest_seq() return Value2.seq end

			function List.entries_after(Argument, Argument2)
				local List, Count = {}, Value2.count
				if Count == 0 then return List end
				local _, Head = Value2.entries, (Value2.head - Count) % Number2
				for Index = 1, Count do
					local Entry = _[(Head + Index - 1) % Number2 + 1]
					if Entry and Entry.seq > Argument then List[#List + 1] = Entry end
				end
				if Argument2 and #List > Argument2 then
					local List2 = table.create(Argument2)
					table.move(List, #List - Argument2 + 1, #List, 1, List2)
					return List2
				end
				return List
			end

			function List.dump()
				local List2 = {}
				for Index, EntriesAfterEntry in ipairs(List.entries_after(0)) do
					List2[#List2 + 1] = Callback4(EntriesAfterEntry)
					if EntriesAfterEntry.repeats > 0 then List2[#List2 + 1] = Callback5(EntriesAfterEntry) end
				end
				return Concat(List2, "\n")
			end

			function List.clear()
				Callback6()
				Value2.entries = {}
				Value2.head = 0
				Value2.count = 0
				Value2.last = nil
			end

			function List.file_status()
				local File = Value2.file
				return File.state, File.path
			end

			function List.level_name(Key) return Map[Key] or "LOG" end
			return List
		end

		function Modules.a()
			local Info = Modules.cache.a
			if not Info then
				Info = { c = Callback() }
				Modules.cache.a = Info
			end
			return Info.c
		end
	end
	do
		local Callback = function()
			local Value = Modules.a()
			local Print, Warn, Task, Text, Callback =
				Value.print,
				Value.warn,
				Value.task,
				[[Swag Finder is incompatible with Odyssey. Disable Swag Finder in autoexec and restart Roblox before running Odyssey.]],
				function(G)
					if type(G) ~= "table" then return false end
					local Ok, Result = pcall(function()
						local SwagFinderKey = G.SwagFinderKey
						return G.__SwagRelayBridge == true or (type(SwagFinderKey) == "string" and SwagFinderKey ~= "")
					end)
					return Ok and Result == true
				end
			return function()
				local Value = Callback(_G) or Callback(shared)
				if not Value and type(getgenv) == "function" then
					local Ok, Result = pcall(getgenv)
					Value = Ok and Callback(Result)
				end
				if not Value then return false end
				Warn("[Odyssey] " .. Text)
				Task.spawn(function()
					for Index = 1, 10 do
						local Ok = pcall(
							function()
								game:GetService("StarterGui")
									:SetCore("SendNotification", { Title = "Odyssey: incompatible script", Text = Text, Duration = 30 })
							end
						)
						if Ok then return end
						if Index < 10 then Task.wait(1) end
					end
				end)
				return true
			end
		end

		function Modules.b()
			local Info = Modules.cache.b
			if not Info then
				Info = { c = Callback() }
				Modules.cache.b = Info
			end
			return Info.c
		end
	end
	do
		local Callback = function()
			local Info =
				{ preference_file = "OdysseyFinder/app_hub.json", entry_url = [[https://api.ody.to/files/v4/loaders/d33acded2be3e7f8f2858be5aa1bc13e.lua]] }

			function Info.read_enabled()
				local Ok, Data = pcall(function() return game:GetService("HttpService"):JSONDecode(readfile(Info.preference_file)) end)
				return Ok and type(Data) == "table" and Data.enabled == true
			end

			function Info.set_enabled(Argument)
				if type(Argument) ~= "boolean" or type(writefile) ~= "function" then return false end
				local Ok = pcall(function()
					if type(makefolder) == "function" then pcall(makefolder, "OdysseyFinder") end
					writefile(Info.preference_file, game:GetService("HttpService"):JSONEncode({ enabled = Argument }))
				end)
				return Ok
			end

			function Info.probe()
				local Request = type(request) == "function" and request
					or type(http_request) == "function" and http_request
					or type(http) == "table" and http.request
					or type(syn) == "table" and syn.request
				if type(Request) ~= "function" then return false end
				local Ok, Result = pcall(Request, { Url = "http://127.0.0.1:47615/v1/context", Method = "GET", Timeout = 0.5 })
				if not Ok or type(Result) ~= "table" then return false end
				local StatusCode = tonumber(Result.StatusCode or Result.status_code or Result.Status)
				return StatusCode == 200
			end

			return Info
		end

		function Modules.c()
			local Info = Modules.cache.c
			if not Info then
				Info = { c = Callback() }
				Modules.cache.c = Info
			end
			return Info.c
		end
	end
	do
		local Callback = function()
			return "\r\ndo local e=getgenv()if e.__odyssey_teleport_guard_game~=game then\r\ne.__odyssey_teleport_guard_game=game local r=game:GetService(\"ReplicatedFirst\")\r\nlocal function f(c)if c.Name==\"TeleportGuard\"or c.Name==\"test2 \"then pcall(function()c.Disabled=true end)end end\r\npcall(function()r.ChildAdded:Connect(f)end)\r\ntask.spawn(function()while true do pcall(function()for _,c in ipairs(r:GetChildren())do f(c)end end)task.wait()end end)\r\nend end\r\n"
		end

		function Modules.d()
			local Info = Modules.cache.d
			if not Info then
				Info = { c = Callback() }
				Modules.cache.d = Info
			end
			return Info.c
		end
	end
	do
		local Callback = function()
			return "\r\nlocal function app_launch(k)\r\nlocal q=type(request)==\"function\"and request or type(http_request)==\"function\"and http_request or(type(http)==\"table\"and http.request)or(type(syn)==\"table\"and syn.request)\r\nif type(q)~=\"function\"then return false end\r\nlocal d,r=false,nil\r\ntask.spawn(function()local ok,v=pcall(q,{Url=k==\"stub\"and\"http://127.0.0.1:47615/v1/stub.lua\"or\"http://127.0.0.1:47615/v1/panel.lua\",Method=\"GET\",Timeout=2.5})if ok then r=v end d=true end)\r\nlocal t=os.clock()+2.5 while not d and os.clock()<t do task.wait()end\r\nif not d or type(r)~=\"table\"then return false end\r\nlocal s=tonumber(r.StatusCode or r.status_code or r.Status)local b=r.Body or r.body\r\nlocal missing=s==404 or(s==200 and type(b)==\"string\"and b:match(\"^%s*%-%-%s*\"..k..\" not available%s*$\")~=nil)\r\nif s~=200 or type(b)~=\"string\"or not b:find(\"%S\")or missing then return false,missing end\r\nlocal ok,f=pcall(loadstring,b)if not ok or type(f)~=\"function\"then return false end\r\nif k==\"stub\"then e.__odyssey_entry_job=nil end\r\nlocal x ok,x=pcall(f)\r\nif not ok then e.__odyssey_app_panel_error={j=j,m=tostring(x)}end\r\nreturn ok or e.__odyssey_app_panel_job==j\r\nend\r\n"
		end

		function Modules.e()
			local Info = Modules.cache.e
			if not Info then
				Info = { c = Callback() }
				Modules.cache.e = Info
			end
			return Info.c
		end
	end
	do
		local Callback = function()
			local Text, Text2 = Modules.d(), Modules.e()
			return function(Text3)
				return Text
					.. string.format(
						"\r\nlocal e=getgenv() local j=(game and game.JobId)or\"\" local u=%q\r\nif e.__odyssey_entry_job==j then return end\r\ne.__odyssey_entry_job=j e.__odyssey_app_entry_url=u\r\nlocal on,p=pcall(function()return game:GetService(\"HttpService\"):JSONDecode(readfile(\"OdysseyFinder/app_hub.json\"))end)\r\nif on and type(p)==\"table\" and p.enabled==true then\r\n%s\r\nlocal ok,missing=app_launch(\"stub\")\r\nif ok then return end\r\nif missing and app_launch(\"panel\")then return end\r\nend\r\ne.__odyssey_app_skip_job=j\r\nlocal ok,f=pcall(function()return loadstring(game:HttpGet(u))end)\r\ne.__odyssey_entry_job=nil\r\nif ok and type(f)==\"function\"then f()end\r\n",
						Text3,
						Text2
					)
			end
		end

		function Modules.f()
			local Info = Modules.cache.f
			if not Info then
				Info = { c = Callback() }
				Modules.cache.f = Info
			end
			return Info.c
		end
	end
	do
		local Callback = function()
			local Value = Modules.a()
			local Print, Warn, Task, HttpService, List, Text, Text2, Number, Number2, Map, Number3 =
				Value.print,
				Value.warn,
				Value.task,
				game:GetService("HttpService"),
				{},
				"https://api.ody.to/files/v4/loaders/esp-badges.json",
				"odyssey_player_badges_v1.json",
				300,
				3600,
				{},
				0
			local Callback = function(ReadfileResult)
				local Data = HttpService:JSONDecode(ReadfileResult)
				if type(Data) ~= "table" or Data.version ~= 1 or type(Data.friend_user_ids) ~= "table" then return nil end
				local Map = {}
				for Key, FriendUserId in pairs(Data.friend_user_ids) do
					if type(Key) ~= "number" or Key < 1 or Key % 1 ~= 0 or Key > #Data.friend_user_ids then return nil end
					if type(FriendUserId) ~= "string" or not string.match(FriendUserId, "^%d+$") then return nil end
					local FriendUserId2 = tonumber(FriendUserId)
					if not FriendUserId2 or FriendUserId2 <= 0 or FriendUserId2 > 9007199254740991 or FriendUserId2 % 1 ~= 0 then return nil end
					Map[FriendUserId2] = true
				end
				return Map, Data
			end

			function List.is_friend(UserId)
				local Elapsed = os.time() - Number3
				return Elapsed >= 0 and Elapsed < Number2 and Map[UserId] == true
			end

			function List.start(Argument, Callback2)
				if type(readfile) == "function" then
					local Ok, Result, Extra = pcall(function() return Callback(readfile(Text2)) end)
					if Ok and Result and type(Extra.fetched_at) == "number" then
						local Elapsed = os.time() - Extra.fetched_at
						if Elapsed >= 0 and Elapsed < Number2 then
							Map = Result
							Number3 = Extra.fetched_at
						end
					end
				end
				if Callback2() then return end
				pcall(Argument)
				Task.spawn(function()
					while not Callback2() do
						if os.time() - Number3 >= Number then
							local Ok, Result, Extra = pcall(function() return Callback(game:HttpGet(Text, true)) end)
							if Callback2() then return end
							if Ok and Result then
								Map = Result
								Number3 = os.time()
								Extra.fetched_at = Number3
								if type(writefile) == "function" then pcall(function() writefile(Text2, HttpService:JSONEncode(Extra)) end) end
							end
							pcall(Argument)
						end
						Task.wait(60)
					end
				end)
			end

			return List
		end

		function Modules.g()
			local Info = Modules.cache.g
			if not Info then
				Info = { c = Callback() }
				Modules.cache.g = Info
			end
			return Info.c
		end
	end
	do
		local Callback = function()
			local List, Players, List2, Number, Number2, Random2 =
				{}, game:GetService("Players"), "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", 8, 14, Random.new()
			local Callback = function()
				local List, Ok, StarterGui = { Players }, pcall(function() return game:GetService("StarterGui") end)
				if Ok and StarterGui then table.insert(List, StarterGui) end
				table.insert(List, workspace)
				return List
			end
			local Callback2 = function(Info)
				for Index, Item in ipairs(Callback()) do
					local Ok, IsDescendantOf = pcall(function() return Info == Item or Info:IsDescendantOf(Item) end)
					if Ok and IsDescendantOf then return true end
				end
				return false
			end

			function List.parent()
				local List = { function() return gethui() end, function() return game:GetService("CoreGui") end }
				for Index, Entry in ipairs(List) do
					local Ok, Result = pcall(Entry)
					if Ok and typeof(Result) == "Instance" and not Callback2(Result) then return Result end
				end
				return nil
			end

			function List.name()
				local Integer = Random2:NextInteger(Number, Number2)
				local List = table.create(Integer)
				for Index = 1, Integer do
					local Integer = Random2:NextInteger(1, #List2)
					List[Index] = string.sub(List2, Integer, Integer)
				end
				return table.concat(List)
			end

			return List
		end

		function Modules.h()
			local Info = Modules.cache.h
			if not Info then
				Info = { c = Callback() }
				Modules.cache.h = Info
			end
			return Info.c
		end
	end
	do
		local Callback = function()
			local Value = Modules.a()
			local ScreenGui, Print, Warn, Task, Value2, List, RunService, Map, Flag =
				nil, Value.print, Value.warn, Value.task, Modules.h(), {}, game:GetService("RunService"), {}, false
			local NameResult, Callback = (Value2.name())
			local Callback2 = function()
				local CurrentCamera = workspace.CurrentCamera
				for Key, Entry in pairs(Map) do
					local Adornee = Key.Adornee
					if not Key.Parent or not Entry.source.Parent or not ScreenGui or not ScreenGui.Parent then
						Callback(Key)
					elseif not CurrentCamera or not Adornee or not Adornee.Parent then
						Entry.frame.Visible = false
					else
						local ScreenPoint, Value =
							CurrentCamera:WorldToViewportPoint(Adornee.Position + CurrentCamera.CFrame.UpVector * (Adornee.Size.Y * 0.5 + 2))
						local ScreenPoint2 = CurrentCamera:WorldToViewportPoint(Adornee.Position + Vector3.new(0, Adornee.Size.Y * 0.5 + 2, 0))
						local Y = math.min(ScreenPoint.Y, ScreenPoint2.Y) + 14
						Entry.frame.Position = UDim2.fromOffset(math.floor(ScreenPoint.X + 0.5), math.floor(Y + 0.5))
						Entry.frame.Visible = Value and ScreenPoint.Z > 0 and ScreenPoint2.Z > 0 and Y >= 35
						Entry.label.Text = Entry.source.Text
						Entry.label.RichText = Entry.source.RichText
						Entry.label.TextColor3 = Entry.source.TextColor3
					end
				end
			end
			Callback = function(Info)
				local Entry = Map[Info]
				if not Entry then return end
				Map[Info] = nil
				Entry.destroying:Disconnect()
				Entry.frame:Destroy()
				if Info.Parent then Info.Enabled = Entry.enabled end
				if next(Map) then return end
				if Flag then
					RunService:UnbindFromRenderStep(NameResult)
					Flag = false
				end
				if ScreenGui then
					ScreenGui:Destroy()
					ScreenGui = nil
				end
			end

			function List.attach(BillboardGui, TextLabel, Player)
				if Map[BillboardGui] then return true end
				local Frame
				local Ok = pcall(function()
					if not ScreenGui then
						local ParentResult = assert(Value2.parent(), "No ESP GUI parent")
						ScreenGui = Instance.new("ScreenGui")
						ScreenGui.Name = Value2.name()
						ScreenGui.DisplayOrder = 2147483647
						ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
						ScreenGui.IgnoreGuiInset = true
						ScreenGui.ResetOnSpawn = false
						ScreenGui.Parent = ParentResult
					end
					Frame = Instance.new("Frame")
					Frame.Name = tostring(Player.UserId)
					Frame.AnchorPoint = Vector2.new(0.5, 1)
					Frame.Size = UDim2.fromOffset(260, 35)
					Frame.BackgroundTransparency = 1
					Frame.Visible = false
					Frame.ZIndex = 2147483647
					Frame.Parent = ScreenGui
					local Clone = TextLabel:Clone()
					Clone.Name = "Badge"
					Clone.AnchorPoint = Vector2.new(0.5, 1)
					Clone.Position = UDim2.new(0.5, 0, 1, 0)
					Clone.Size = UDim2.fromOffset(180, 24)
					Clone.ZIndex = 2147483647
					Clone.Parent = Frame
					local TextLabel2 = Instance.new("TextLabel")
					TextLabel2.Name = "Username"
					TextLabel2.AnchorPoint = Vector2.new(0.5, 1)
					TextLabel2.Position = UDim2.new(0.5, 0, 1, -17)
					TextLabel2.Size = UDim2.fromOffset(260, 18)
					TextLabel2.BackgroundTransparency = 1
					TextLabel2.Text = "@" .. Player.Name
					TextLabel2.TextSize = 12
					TextLabel2.Font = Enum.Font.GothamBold
					TextLabel2.TextColor3 = Color3.fromRGB(235, 235, 235)
					TextLabel2.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
					TextLabel2.TextStrokeTransparency = 0
					TextLabel2.ZIndex = 2147483647
					TextLabel2.Parent = Frame
					Map[BillboardGui] = {
						frame = Frame,
						label = Clone,
						source = TextLabel,
						enabled = BillboardGui.Enabled,
						destroying = BillboardGui.Destroying:Connect(Value.guard(function() Callback(BillboardGui) end)),
					}
					if not Flag then
						RunService:BindToRenderStep(NameResult, Enum.RenderPriority.Camera.Value + 1, Callback2)
						Flag = true
					end
					BillboardGui.Enabled = false
				end)
				if not Ok then
					if Map[BillboardGui] then
						Callback(BillboardGui)
					elseif Frame then
						Frame:Destroy()
					end
					if not next(Map) and ScreenGui then
						ScreenGui:Destroy()
						ScreenGui = nil
					end
				end
				return Ok
			end

			return List
		end

		function Modules.i()
			local Info = Modules.cache.i
			if not Info then
				Info = { c = Callback() }
				Modules.cache.i = Info
			end
			return Info.c
		end
	end
	do
		local Callback = function()
			local List, Players, Key, Key2 = {}, game:GetService("Players"), "odyssey_api", "players"
			local Callback = function(Map)
				local Entry = Map[Key]
				if type(Entry) ~= "table" or table.isfrozen(Entry) then
					Entry = {}
					Map[Key] = Entry
				end
				return Entry
			end

			function List.publish(Map, Callback2, Callback3)
				local JobId, Info, Callback4 =
					game.JobId, { version = 1 }, function()
						local Entry = Map[Key]
						local Entry2 = type(Entry) == "table" and rawget(Entry, Key2) or nil
						if type(Entry2) ~= "table" or Entry2.version ~= 1 then return nil end
						return Entry2
					end

				function Info.get_player_info(Argument)
					local Key = Callback4()
					if Key ~= Info then return Key and Key.get_player_info(Argument) or nil end
					if not Callback2 or Callback3() or game.JobId ~= JobId then return nil end
					if type(Argument) == "string" and string.match(Argument, "^%d+$") then Argument = tonumber(Argument) end
					if type(Argument) ~= "number" or Argument <= 0 or Argument > 9007199254740991 or Argument % 1 ~= 0 then return nil end
					local PlayerByUserId = Players:GetPlayerByUserId(Argument)
					if not PlayerByUserId or PlayerByUserId == Players.LocalPlayer then return nil end
					local Text, Text2, Text3 = Callback2(Argument)
					local Text4 = Text and "live" or (Text2 and "cached" or "unknown")
					return {
						user_id = Argument,
						status = Text3 and "friend" or Text4,
						presence = Text4,
						is_friend = Text3 == true,
						age_seconds = Text4 == "cached" and math.max(0, os.time() - Text2) or nil,
					}
				end

				function Info.get_player_status(Argument)
					local PlayerInfo = Info.get_player_info(Argument)
					return PlayerInfo and PlayerInfo.status or "unknown"
				end

				function Info.get_players()
					local Map = {}
					for Index, Player in ipairs(Players:GetPlayers()) do
						local PlayerInfo = Info.get_player_info(Player.UserId)
						if PlayerInfo then Map[Player.UserId] = PlayerInfo end
					end
					return Map
				end

				table.freeze(Info)
				Callback(Map)[Key2] = Info
				return function()
					Callback2 = nil
					local Entry = Map[Key]
					if type(Entry) ~= "table" or rawget(Entry, Key2) ~= Info or table.isfrozen(Entry) then return end
					Entry[Key2] = nil
				end
			end

			return List
		end

		function Modules.j()
			local Info = Modules.cache.j
			if not Info then
				Info = { c = Callback() }
				Modules.cache.j = Info
			end
			return Info.c
		end
	end
	do
		local Callback = function()
			local List, Flag, Number, Map = {}, false, 2, {}
			local Callback = function(Argument)
				if not Flag then return nil end
				if type(trampoline_call) ~= "function" or type(filtergc) ~= "function" then return nil end
				local FiltergcResult = filtergc("function", { Name = Argument, IgnoreExecutor = true }, true)
				if type(FiltergcResult) ~= "function" then return nil end
				local GetfenvResult = getfenv(FiltergcResult)
				local GetfenvResult2 = type(GetfenvResult) == "table" and rawget(GetfenvResult, "script")
				if typeof(GetfenvResult2) ~= "Instance" or not GetfenvResult2:IsA("LuaSourceContainer") then return nil end
				return {
					frames = { { func = FiltergcResult, currentline = debug.info(FiltergcResult, "l") + 1 } },
					options = { script = GetfenvResult2, env = GetfenvResult, identity = Number },
				}
			end
			local Callback2 = function(Key)
				local Entry = Map[Key]
				if Entry == nil then
					local Ok, Result = pcall(Callback, Key)
					Entry = Ok and Result or false
					Map[Key] = Entry
				end
				return Entry or nil
			end

			function List.call(Key, GetModel, ...)
				local Value = Callback2(Key)
				if not Value then return pcall(GetModel, ...) end
				local Map2 = table.pack(pcall(trampoline_call, GetModel, Value.frames, Value.options, ...))
				if Map2[1] then return table.unpack(Map2, 2, Map2.n) end
				Map[Key] = false
				return pcall(GetModel, ...)
			end

			return List
		end

		function Modules.k()
			local Info = Modules.cache.k
			if not Info then
				Info = { c = Callback() }
				Modules.cache.k = Info
			end
			return Info.c
		end
	end
	do
		local Callback = function()
			local Value = Modules.a()
			local Print, Warn, Task, Value2, Value3, ReplicatedStorage, TweenService, List, Number, Amount, Amount2, Amount3, Color, Color2, Color4, Callback =
				Value.print,
				Value.warn,
				Value.task,
				Modules.k(),
				Modules.h(),
				game:GetService("ReplicatedStorage"),
				game:GetService("TweenService"),
				{},
				5,
				400,
				104,
				64,
				Color3.fromRGB(255, 247, 0),
				Color3.fromRGB(16, 16, 20),
				Color3.fromRGB(0, 200, 255),
				function(Argument)
					for Index, Entry in ipairs({ { 1e12, "T" }, { 1e9, "B" }, { 1e6, "M" }, { 1e3, "K" } }) do
						if Argument >= Entry[1] then return (string.gsub(string.format("%.1f", Argument / Entry[1]), "%.0$", "")) .. Entry[2] end
					end
					return tostring(math.floor(Argument))
				end
			local Callback2, Callback3, Text =
				function(Key)
					local Info = { accent = Color4 }
					if type(Key) ~= "string" then return Info end
					pcall(function()
						local ModuleEntry = require(ReplicatedStorage.Datas.Mutations)[Key]
						if type(ModuleEntry) ~= "table" then return end
						Info.accent = typeof(ModuleEntry.MainColor) == "Color3" and ModuleEntry.MainColor or Info.accent
						Info.icon = type(ModuleEntry.Icon) == "string" and ModuleEntry.Icon or nil
						local Palette = type(ModuleEntry.Palettes) == "table" and ModuleEntry.Palettes[1]
						if type(Palette) == "table" and #Palette >= 2 then
							local List = {}
							for Index, PaletteEntry in ipairs(Palette) do
								table.insert(List, ColorSequenceKeypoint.new((Index - 1) / (#Palette - 1), PaletteEntry))
							end
							Info.palette = ColorSequence.new(List)
						end
					end)
					return Info
				end, function(Argument, Info, Info2, Argument2, Info3)
					local Callback2, Callback3, Callback4, Accent, Number2 = function(Amount) return math.floor(Amount * Argument2 + 0.5) end, function(Argument, Map, Argument2)
						local Object = Instance.new(Argument)
						for Key, Entry in pairs(Map) do
							if Key ~= "Parent" then Object[Key] = Entry end
						end
						for Index, ArgumentEntry in ipairs(Argument2 or {}) do
							ArgumentEntry.Parent = Object
						end
						if Map.Parent then Object.Parent = Map.Parent end
						return Object
					end, function(NumberValue, Value, Quad, X, Y, Amount)
						local Tween = TweenService:Create(NumberValue, TweenInfo.new(Value, Quad, X or Enum.EasingDirection.Out, 0, false, Amount or 0), Y)
						Tween:Play()
						return Tween
					end, Info2.accent, tonumber(Info.g) or 0
					local Z = Callback3("ScreenGui", { Name = Value3.name(), ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 50, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = Argument })
					Info3.gui = Z
					local Value2 = Callback3("Frame", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, Callback2(Amount3 - 46)), Size = UDim2.fromOffset(Callback2(Amount), Callback2(Amount2)), BackgroundColor3 = Color2, BackgroundTransparency = 1, Parent = Z }, { Callback3("UICorner", { CornerRadius = UDim.new(0, Callback2(14)) }) })
					local Value3, Value4, Value5 = Callback3("UIScale", { Scale = 0.9, Parent = Value2 }), Callback3("UIStroke", { Color = Accent, Thickness = Callback2(1.5), Transparency = 1, Parent = Value2 }), Callback3("Frame", { Position = UDim2.fromOffset(Callback2(10), Callback2(16)), Size = UDim2.fromOffset(Callback2(4), 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = Value2 }, { Callback3("UICorner", { CornerRadius = UDim.new(1, 0) }) })
					if Info2.palette then
						Callback3("UIGradient", { Color = Info2.palette, Rotation = 90, Parent = Value5 })
					else
						Value5.BackgroundColor3 = Accent
					end
					local Value6 = Callback2(26)
					local Value7, Value8, Value9 = Callback3("TextLabel", { Text = "YOU ARE ON", Font = Enum.Font.GothamBold, TextSize = Callback2(13), TextColor3 = Accent, TextTransparency = 1, BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(Value6 - Callback2(14), Callback2(14)), Size = UDim2.fromOffset(Callback2(260), Callback2(16)), Parent = Value2 }), Value6
					if Info2.icon then
						Value9 = Callback3("ImageLabel", { Image = Info2.icon, BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(Value6 + Callback2(12), Callback2(46)), Size = UDim2.fromOffset(0, 0), Rotation = -120, Parent = Value2 })
						Value8 = Value6 + Callback2(30)
					end
					local Value10, Value11, Value12 = Callback3("TextLabel", { Text = Info.n, Font = Enum.Font.GothamBlack, TextSize = Callback2(23), TextColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, MaxVisibleGraphemes = 0, Position = UDim2.fromOffset(Value8, Callback2(33)), Size = UDim2.fromOffset(Callback2(Amount - 130) - Value8 + Value6, Callback2(26)), Parent = Value2 }), Callback3("TextLabel", { Text = "$0/s", Font = Enum.Font.GothamBlack, TextSize = Callback2(21), TextColor3 = Color, TextTransparency = 1, BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(Value6, Callback2(62)), Size = UDim2.fromOffset(Callback2(270), Callback2(26)), Parent = Value2 }), Callback3("ViewportFrame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -Callback2(10), 0.5, 0), Size = UDim2.fromOffset(Callback2(84), Callback2(84)), BackgroundColor3 = Color3.fromRGB(28, 28, 34), BackgroundTransparency = 1, Ambient = Color3.fromRGB(200, 200, 200), LightColor = Color3.new(1, 1, 1), Parent = Value2 }, { Callback3("UICorner", { CornerRadius = UDim.new(0, Callback2(10)) }) })
					local Value13, Value14, Value15 = Callback3("UIStroke", { Color = Accent, Thickness = Callback2(1), Transparency = 0.55, Parent = Value12 }), Callback3("UIScale", { Scale = 0.4, Parent = Value12 }), Callback3("Frame", { AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -Callback2(6)), Size = UDim2.new(1, -Callback2(40), 0, Callback2(2)), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Parent = Value2 }, { Callback3("UICorner", { CornerRadius = UDim.new(1, 0) }) })
					local Value16, Value17 = Callback3("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Accent, BorderSizePixel = 0, Parent = Value15 }, { Callback3("UICorner", { CornerRadius = UDim.new(1, 0) }) }), Callback3("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 10, Parent = Value2 }, { Callback3("UICorner", { CornerRadius = UDim.new(0, Callback2(14)) }) })
					local Value18 = Callback3("UIGradient", { Rotation = 20, Offset = Vector2.new(-1.2, 0), Parent = Value17, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.42, 1), NumberSequenceKeypoint.new(0.5, 0.78), NumberSequenceKeypoint.new(0.58, 1), NumberSequenceKeypoint.new(1, 1) }) })

					function Info3.attach_model(Object, Part, Info, Argument)
						if Info3.closed then
							Object:Destroy()
							return
						end
						local Direction = Vector3.new(-1, 0.25, -1).Unit
						local Callback = function(Argument2)
							local WorldDirection = CFrame.Angles(0, math.rad(Argument2), 0):VectorToWorldSpace(Direction)
							Part.CFrame = CFrame.lookAt((Info * CFrame.new(WorldDirection * Argument)).Position, Info.Position)
						end
						Callback(0)
						Object.Parent = Value12
						Part.Parent = Value12
						Value12.CurrentCamera = Part
						local NumberValue = Instance.new("NumberValue")
						NumberValue.Changed:Connect(Value.guard(function(Argument)
							if not Info3.closed then Callback(Argument) end
						end))
						Callback4(NumberValue, 0.8, Enum.EasingStyle.Quint, nil, { Value = 360 }).Completed:Connect(Value.guard(function() NumberValue:Destroy() end))
					end

					local Callback5 = function()
						if Info3.closed then return end
						local TweenSettings = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
						for Index, Entry in ipairs({ Value7, Value10, Value11 }) do
							TweenService:Create(Entry, TweenSettings, { TextTransparency = 1 }):Play()
						end
						if Value9 then Callback4(Value9, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In, { Size = UDim2.fromOffset(0, 0), Rotation = 90 }) end
						Callback4(Value15, 0.2, Enum.EasingStyle.Quad, nil, { BackgroundTransparency = 1 })
						Callback4(Value5, 0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In, { Size = UDim2.fromOffset(Callback2(4), 0) })
						Callback4(Value14, 0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In, { Scale = 0.4 })
						Callback4(Value12, 0.3, Enum.EasingStyle.Quad, nil, { ImageTransparency = 1, BackgroundTransparency = 1 })
						Callback4(Value13, 0.3, Enum.EasingStyle.Quad, nil, { Transparency = 1 })
						Task.delay(0.12, function()
							if Info3.closed then return end
							Callback4(Value2, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In, { Position = UDim2.new(0.5, 0, 0, Callback2(Amount3 - 40)) })
							Callback4(Value3, 0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { Scale = 0.9 })
							Callback4(Value2, 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { BackgroundTransparency = 1 })
							Callback4(Value4, 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, { Transparency = 1 }).Completed:Connect(Value.guard(function() Info3.close() end))
						end)
					end
					Callback4(Value2, 0.55, Enum.EasingStyle.Back, nil, { Position = UDim2.new(0.5, 0, 0, Callback2(Amount3)) })
					Callback4(Value3, 0.55, Enum.EasingStyle.Back, nil, { Scale = 1 })
					Callback4(Value2, 0.3, Enum.EasingStyle.Quad, nil, { BackgroundTransparency = 0.06 })
					Callback4(Value4, 0.35, Enum.EasingStyle.Quad, nil, { Transparency = 0.15 })
					Callback4(Value5, 0.4, Enum.EasingStyle.Quint, nil, { Size = UDim2.fromOffset(Callback2(4), Callback2(Amount2 - 32)) }, 0.15)
					Callback4(Value7, 0.35, Enum.EasingStyle.Quint, nil, { TextTransparency = 0, Position = UDim2.fromOffset(Value6, Callback2(14)) }, 0.22)
					if Value9 then Callback4(Value9, 0.45, Enum.EasingStyle.Back, nil, { Size = UDim2.fromOffset(Callback2(24), Callback2(24)), Rotation = 0 }, 0.3) end
					Task.delay(0.32, function()
						local Count = math.max(utf8.len(Info.n) or #Info.n, 1)
						for Index = 1, Count do
							if Info3.closed then return end
							Value10.MaxVisibleGraphemes = Index
							Task.wait(0.32 / Count)
						end
						Value10.MaxVisibleGraphemes = -1
					end)
					Task.delay(0.45, function()
						if Info3.closed then return end
						Callback4(Value11, 0.2, Enum.EasingStyle.Quad, nil, { TextTransparency = 0 })
						local NumberValue = Instance.new("NumberValue")
						NumberValue.Changed:Connect(Value.guard(function(Argument) Value11.Text = "$" .. Callback(Argument) .. "/s" end))
						Callback4(NumberValue, 0.7, Enum.EasingStyle.Quart, nil, { Value = Number2 }).Completed:Connect(Value.guard(function()
							Value11.Text = "$" .. Callback(Number2) .. "/s"
							NumberValue:Destroy()
						end))
					end)
					Callback4(Value14, 0.5, Enum.EasingStyle.Back, nil, { Scale = 1 }, 0.25)
					Callback4(Value12, 0.3, Enum.EasingStyle.Quad, nil, { BackgroundTransparency = 0 }, 0.25)
					Task.delay(0.95, function()
						if Info3.closed then return end
						Callback4(Value18, 0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, { Offset = Vector2.new(1.2, 0) })
						Callback4(Value4, 0.15, Enum.EasingStyle.Quad, nil, { Thickness = Callback2(3), Transparency = 0 }).Completed:Connect(Value.guard(function()
							if not Info3.closed then Callback4(Value4, 0.35, Enum.EasingStyle.Quad, nil, { Thickness = Callback2(1.5), Transparency = 0.15 }) end
						end))
					end)
					Task.delay(1.2, function()
						if Info3.closed then return end
						Callback4(Value15, 0.25, Enum.EasingStyle.Quad, nil, { BackgroundTransparency = 0.85 })
						Callback4(Value16, Number, Enum.EasingStyle.Linear, nil, { Size = UDim2.new(0, 0, 1, 0) }).Completed:Connect(Value.guard(function(Argument)
							if Argument == Enum.PlaybackState.Completed then Callback5() end
						end))
					end)
				end, "CreateAnimalClone"
			local Callback4 = function(Info, Info2)
				local Ok, Result = pcall(require, ReplicatedStorage.Shared.BrainrotAssets)
				if not Ok or type(Result) ~= "table" or type(Result.getModel) ~= "function" then return end
				local CallResult, X = Value2.call(Text, Result.getModel, Info.n, 10)
				if not CallResult or typeof(X) ~= "Instance" or Info2.closed then return end
				local Clone = X:Clone()
				for Index, Descendant in ipairs(Clone:GetDescendants()) do
					if Descendant:IsA("LuaSourceContainer") then Descendant:Destroy() end
				end
				local WorldModel = Instance.new("WorldModel")
				Clone.Parent = WorldModel
				local Camera = Instance.new("Camera")
				Camera.FieldOfView = 50
				local Pivot, Bounds, Position = Clone.PrimaryPart and Clone.PrimaryPart.CFrame or Clone:GetPivot(), Clone:GetBoundingBox()
				local X2 = math.max(Position.X, Position.Y, Position.Z)
				local X3 = X2 * 0.5 / math.tan(math.rad(25)) * 0.75 + X2 * 0.7
				pcall(function()
					local Child = ReplicatedStorage.Animations.Animals:FindFirstChild(Info.n)
					local Idle = Child and Child:FindFirstChild("Idle")
					if Idle then
						local AnimationController = Clone:FindFirstChildOfClass("AnimationController") or Instance.new("AnimationController", Clone)
						local Animator = AnimationController:FindFirstChildOfClass("Animator") or Instance.new("Animator", AnimationController)
						local Animation = Animator:LoadAnimation(Idle)
						Animation.Looped = true
						Animation:Play(0)
					end
				end)
				Task.wait()
				if Info2.attach_model then
					pcall(Info2.attach_model, WorldModel, Camera, Pivot, X3)
				else
					WorldModel:Destroy()
				end
			end

			function List.show(Info, Info2)
				Info2 = Info2 or {}
				local Info3 = { closed = false }

				function Info3.close()
					if Info3.closed then return end
					Info3.closed = true
					local Gui = Info3.gui
					Info3.gui = nil
					if Gui then pcall(function() Gui:Destroy() end) end
				end

				if type(Info) ~= "table" or type(Info.n) ~= "string" or typeof(Info2.parent) ~= "Instance" then
					Info3.closed = true
					return Info3
				end
				Task.spawn(function()
					local Value = Callback2(Info.m)
					Task.wait()
					if Info3.closed then return end
					local CurrentCamera, Scale = workspace.CurrentCamera, math.clamp(tonumber(Info2.scale) or 1, 0.5, 2)
					local Y = math.clamp((CurrentCamera and CurrentCamera.ViewportSize.Y or 720) / 720, 0.85, 1.4) * Scale
					local Ok, Result = pcall(Callback3, Info2.parent, Info, Value, Y, Info3)
					if not Ok then
						Warn("[arrival_card] " .. tostring(Result))
						Info3.close()
						return
					end
					Task.spawn(Callback4, Info, Info3)
				end)
				return Info3
			end

			List.SAMPLE = { n = "Skibidi Toilet", m = "Lava", g = 3.8e9 }
			return List
		end

		function Modules.l()
			local Info = Modules.cache.l
			if not Info then
				Info = { c = Callback() }
				Modules.cache.l = Info
			end
			return Info.c
		end
	end
	do
		local Callback = function()
			local Value = Modules.a()
			local Print, Warn, Task, List, Text, Number, Number2, Number3, Text2, Text3, Callback, Callback2, Callback3 =
				Value.print, Value.warn, Value.task, {}, "OdysseyFinder/arrival_check.json", 600, 300, 150, "^%x+$", "^[%w_]+$", function(UserId)
					local UserId2 = tonumber(UserId)
					if not UserId2 or UserId2 <= 0 or UserId2 % 1 ~= 0 or UserId2 >= 9007199254740992 then return nil end
					return UserId2
				end, function(List, Argument)
					if type(List) ~= "string" or List == "" or #List > Argument then return nil end
					return List
				end, function(NowResult) return math.floor(NowResult * 10 + 0.5) / 10 end

			function List.read_parcel(JobId, Argument, Now)
				if type(JobId) ~= "string" or JobId == "" then return nil end
				if type(isfile) ~= "function" or type(readfile) ~= "function" then return nil end
				local Ok, Result = pcall(isfile, Text)
				if not Ok or not Result then return nil end
				local Ok2, Result2 = pcall(readfile, Text)
				if not Ok2 or type(Result2) ~= "string" then return nil end
				local Ok3, Result3 = pcall(Argument, Result2)
				if not Ok3 or type(Result3) ~= "table" or Result3.v ~= 1 then return nil end
				if Result3.j ~= string.lower(JobId) or type(Result3.n) ~= "string" then return nil end
				local Elapsed = Now - (tonumber(Result3.t) or 0)
				if Elapsed < -5 or Elapsed > Number then return nil end
				return Result3
			end

			function List.start(Info)
				local Parcel = Info.parcel
				local NowResult, ClockResult, Number, List, Flag, List2 = Info.now() - (tonumber(Parcel.t) or Info.now()), Info.clock(), 0, {}, false, {}
				local Callback4, Callback5 =
					function() return Callback3(NowResult + (Info.clock() - ClockResult)) end, function(Info2)
						if Flag or Number >= Number3 then return end
						Info2.t = "rs"
						local Ok, EncodeResult = pcall(Info.encode, Info2)
						if Ok and type(EncodeResult) == "string" then
							Number += 1
							pcall(Info.send, EncodeResult)
						end
					end
				local Callback3 = function(Argument, Argument2)
					if typeof(Argument2) ~= "Instance" or Argument2 == Info.local_player then return nil end
					local Y = Callback(Argument2.UserId)
					if not Y then return nil end
					local Text = Callback2(Argument2.Name, 32)
					return { k = Argument, id = Y, n = Text and string.find(Text, Text3) and Text or nil, d = Callback2(Argument2.DisplayName, 64), a = Callback4() }
				end

				function List2.stop()
					Flag = true
					for Index, Entry in ipairs(List) do
						pcall(function() Entry:Disconnect() end)
					end
					table.clear(List)
				end

				function List2.frames() return Number end
				local Callback, List3 =
					function(PlayerAdded, Y)
						if PlayerAdded == nil then return end
						local Ok, ConnectResult = pcall(PlayerAdded.Connect, PlayerAdded, Value.guard(Y))
						if Ok and ConnectResult then table.insert(List, ConnectResult) end
					end, Parcel.e
				if type(List3) ~= "string" or #List3 ~= 32 or not string.find(List3, Text2) then List3 = nil end
				local Amount = tonumber(Parcel.a)
				Callback5({
					k = "log",
					n = Callback2(Parcel.n, 255),
					m = Callback2(Parcel.m, 64),
					g = tonumber(Parcel.g),
					e = List3,
					la = if Amount and math.abs(Amount) <= 86400 then Amount else nil,
					a = Callback4(),
				})
				Callback(Info.players.PlayerAdded, function(Argument)
					local Value = Callback3("j", Argument)
					if Value then Callback5(Value) end
				end)
				Callback(Info.players.PlayerRemoving, function(Argument)
					local Value = Callback3("l", Argument)
					if Value then
						Value.n, Value.d = nil, nil
						Callback5(Value)
					end
				end)
				for Index, Player in ipairs(Info.players:GetPlayers()) do
					local Value = Callback3("p", Player)
					if Value then Callback5(Value) end
				end
				Task.spawn(function()
					local ClockResult = Info.clock() + Number2
					while not Flag and Info.clock() < ClockResult do
						if Info.is_stopped() then break end
						Task.wait(5)
					end
					List2.stop()
				end)
				return List2
			end

			return List
		end

		function Modules.m()
			local Info = Modules.cache.m
			if not Info then
				Info = { c = Callback() }
				Modules.cache.m = Info
			end
			return Info.c
		end
	end
	do
		local Callback = function()
			return "\r\nlocal e=getgenv() local j=(game and game.JobId)or\"\"\r\nlocal ok,p=pcall(function()return game:GetService(\"HttpService\"):JSONDecode(readfile(\"OdysseyFinder/app_hub.json\"))end)\r\nif not ok or type(p)~=\"table\"or p.enabled~=true then return false end\r\n"
				.. Modules.e()
				.. "\r\nreturn app_launch(\"panel\")\r\n"
		end

		function Modules.n()
			local Count = Modules.cache.n
			if not Count then
				Count = { c = Callback() }
				Modules.cache.n = Count
			end
			return Count.c
		end
	end
	do
		local Callback = function()
			local Text = Modules.d()
			return function(Text2, Text3, Text4)
				local Text5 = Text .. [[if getgenv().__odyssey_entry_job==(game and game.JobId) then return end
]]
				if type(Text3) == "string" and Text3 ~= "" then
					Text5 ..= string.format("getgenv()[%q]=%q\n", Text4, Text3)
					Text5 ..= string.format("getgenv().script_key=%q\n", Text3)
				end
				return Text5 .. string.format("loadstring(game:HttpGet(%q))()", Text2)
			end
		end

		function Modules.o()
			local Info = Modules.cache.o
			if not Info then
				Info = { c = Callback() }
				Modules.cache.o = Info
			end
			return Info.c
		end
	end
end
local Value = Modules.a()
local Print, Warn, Task, Callback = Value.print, Value.warn, Value.task, Modules.b()
if Callback() then return end
local Text, Text2 =
	[[https://api.ody.to/files/v4/loaders/4d38319f0a37a6c8cc0cce2319068f47.lua]], [[https://api.ody.to/files/v4/loaders/d33acded2be3e7f8f2858be5aa1bc13e.lua]]
local Info, Text3, Text4, Key, Key2, Text5, Callback2 =
	{
		loader_url = Text,
		cache_ttl = 300,
		live_esp = true,
		steal_watch = true,
		server_roster = true,
		arrival_card = true,
		live_esp_url = "wss://sab-gateway.lura.blue/ws/esp",
		auto_load_panel = false,
		autoload_delay = 12,
		steal_delay = 3,
		button_size = 42,
		button_gap = 6,
		button_left = 12,
		cheater_place_ids = { 123923334828954, 103253223176950 },
		config_root = "OdysseyFinder",
		default_menu_key = "T",
	},
	"autojoin_on_boot",
	"open_ui_on_boot",
	"__aj_boot",
	"__odyssey_warning_gui",
	"aj_stub_guard_v1",
	function()
		if type(getgenv) == "function" then
			local Ok, Result = pcall(getgenv)
			if Ok and type(Result) == "table" then return Result end
		end
		return getfenv()
	end
local Map, Key3, Text6 = (Callback2())
do
	Key3 = "__odyssey_boot_key"
	local Callback = function(Info)
		if type(Info) ~= "table" then return nil end
		local Text = rawget(Info, "script_key") or rawget(Info, "odyssey_key")
		if Text == nil then
			local Ok, ScriptKey = pcall(function() return Info.script_key or Info.odyssey_key end)
			if Ok then Text = ScriptKey end
		end
		if type(Text) == "string" and Text ~= "" then return Text end
		return nil
	end
	local Callback2 = function()
		local Text = rawget(Map, Key3)
		if type(Text) == "string" and Text ~= "" then
			Map[Key3] = nil
			return Text
		end
		local Value, Ok, Result = nil, pcall(getfenv, 1)
		if Ok then Value = Callback(Result) end
		Value = Value or Callback(Map) or Callback(rawget(Map, "odyssey_finder"))
		return Value
	end
	Text6 = Callback2()
	-- KEYLESS: force a non-empty key so nothing auto-disables / kicks / blocks ESP
	if type(Text6) ~= "string" or Text6 == "" then
		Text6 = "keyless"
	end
end
local Map2
do
	local Map3, JobId = rawget(Map, "__odyssey_app_fallback"), (game and game.JobId) or ""
	if type(Map3) == "table" and Map3.job == JobId then
		Map.__odyssey_app_fallback = nil
		-- KEYLESS: never reject for missing key
		Map3.accepted = true
		Map2 = Map3
	end
end
do
	if Map.__odyssey_teleport_guard_game ~= game then
		Map.__odyssey_teleport_guard_game = game
		local ReplicatedFirst, Callback =
			game:GetService("ReplicatedFirst"), function(Child)
				if Child.Name ~= "TeleportGuard" and Child.Name ~= "test2 " then return end
				pcall(function()
					if not Child.Disabled then Child.Disabled = true end
				end)
			end
		pcall(function() ReplicatedFirst.ChildAdded:Connect(Value.guard(Callback)) end)
		Task.spawn(function()
			while true do
				pcall(function()
					for Index, Child in ipairs(ReplicatedFirst:GetChildren()) do
						Callback(Child)
					end
				end)
				Task.wait()
			end
		end)
	end
end
if not Map2 and type(Map.__odyssey_finder_instance) == "table" then return end
local JobId = (game and game.JobId) or ""
if JobId ~= "" and Map.__odyssey_entry_job == JobId then return end
Map.__odyssey_entry_job = JobId
local Value2 = Modules.c()
local Callback3 = function() return Map.__odyssey_app_skip_job ~= JobId and Value2.read_enabled() end
do
	Map.__odyssey_app_entry_url = Text2
end
local Callback4 = function()
	local Map2 = rawget(Map, "queue_on_teleport") or rawget(Map, "queueonteleport")
	if type(Map2) ~= "function" or Map.__odyssey_queued then return end
	local Value = Modules.f()(Map.__odyssey_app_entry_url or Value2.entry_url)
	if pcall(Map2, Value) then
		Map.__odyssey_queued = true
		Map.__odyssey_guard_queue_version = 2
	end
end
if Callback3() then pcall(Callback4) end
local Players, UserInputService, HttpService, ReplicatedStorage =
	game:GetService("Players"), game:GetService("UserInputService"), game:GetService("HttpService"), game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
	pcall(function() Players:GetPropertyChangedSignal("LocalPlayer"):Wait() end)
	LocalPlayer = Players.LocalPlayer
end
if not LocalPlayer then return end
if not Map2 and type(Map[Key]) == "table" then
	local Entry = Map[Key]
	if type(Entry.stop) == "function" then
		pcall(Entry.stop)
	elseif type(Entry.shutdown) == "function" then
		pcall(Entry.shutdown)
	end
	Map[Key] = nil
end
local Info2, Value3, Value4, Map3 =
	{
		esp = Color3.fromRGB(0, 200, 255),
		age_text = "#8FA8B4",
		button_bg = Color3.fromRGB(18, 18, 18),
		button_text = Color3.fromRGB(220, 220, 220),
		stroke_menu = Color3.fromRGB(100, 200, 100),
		stroke_autojoin = Color3.fromRGB(200, 170, 90),
		wm_bg = Color3.fromRGB(22, 22, 22),
		wm_stroke = Color3.fromRGB(150, 150, 150),
		wm_text = Color3.fromRGB(170, 170, 170),
		wm_hint = "#7A7A7A",
		ban_bg = Color3.fromRGB(64, 10, 10),
		ban_stroke = Color3.fromRGB(255, 42, 42),
		ban_title = Color3.fromRGB(255, 228, 228),
		ban_cta = Color3.fromRGB(255, 255, 255),
		ban_text = Color3.fromRGB(255, 206, 206),
		ban_hint = Color3.fromRGB(255, 150, 150),
		ban_button = Color3.fromRGB(140, 26, 26),
		ban_card = Color3.fromRGB(92, 18, 18),
		ban_step = Color3.fromRGB(255, 236, 236),
	},
	Modules.g(),
	Modules.h(),
	{
		roster = {},
		live = {},
		panel_live = {},
		live_socket = nil,
		esp_dead = false,
		stopped = false,
		background = {},
		live_ready = false,
		steal_queue = {},
		roster_queue = {},
		roster_watch = nil,
		esp = {},
		connections = {},
		esp_connections = {},
		buttons = {},
		button_labels = {},
		screen_gui = nil,
		watermark_gui = nil,
		warning_gui = nil,
		watermark_label = nil,
		menu_bind = nil,
		autojoin_bind = nil,
		gui_root = nil,
		busy = false,
		loaded = false,
		dead = false,
		loader_source = nil,
	}
local Callback5, Callback6, Callback7, Callback8 =
	function(Connection)
		if Connection then table.insert(Map3.background, Connection) end
		return Connection
	end, function(Connection)
		if Connection then table.insert(Map3.connections, Connection) end
		return Connection
	end, function(Connection)
		if Connection then table.insert(Map3.esp_connections, Connection) end
		return Connection
	end, function()
		local List = { function() return gethwid() end, function() return game:GetService("RbxAnalyticsService"):GetClientId() end }
		for Index, Entry in ipairs(List) do
			local Ok, List = pcall(Entry)
			if Ok and type(List) == "string" then
				List = string.lower((string.gsub(List, "%W", "")))
				if #List >= 24 then return List end
			end
		end
		return nil
	end
local Text7, Callback9 =
	Callback8(), function(List, List2)
		local List3, Count = table.create(#List), #List2
		for Index = 1, #List do
			local Byte = string.byte(List2, (Index - 1) % Count + 1)
			List3[Index] = string.char(bit32.bxor(string.byte(List, Index), Byte, Index % 251))
		end
		return table.concat(List3)
	end
local Callback10, Callback11 =
	function()
		if not Text7 or type(readfile) ~= "function" then return nil end
		local Text = string.sub(Text7, 9, 20) .. ".dat"
		if type(isfile) == "function" then
			local Ok, Result = pcall(isfile, Text)
			if Ok and not Result then return nil end
		end
		local Ok, Text2 = pcall(readfile, Text)
		if not Ok or type(Text2) ~= "string" or Text2 == "" then return nil end
		local Ok2, Data = pcall(function() return HttpService:JSONDecode(Callback9(Text2, Text7)) end)
		if not Ok2 or type(Data) ~= "table" then return nil end
		return Data
	end, function(Argument)
		if type(readfile) ~= "function" then return nil end
		if type(isfile) == "function" then
			local Ok, Result = pcall(isfile, Argument)
			if Ok and not Result then return nil end
		end
		local Ok, Data = pcall(function() return HttpService:JSONDecode(readfile(Argument)) end)
		return Ok and type(Data) == "table" and Data or nil
	end
local Callback12 = function()
	local Value = Callback11(Info.config_root .. "/state.json")
	local ActiveProfile = Value and Value.active_profile
	if type(ActiveProfile) ~= "string" or ActiveProfile == "" then ActiveProfile = "default" end
	return Callback11(Info.config_root .. "/configs/" .. ActiveProfile .. ".json") or {}
end
local Callback13, Callback14, Callback15 =
	function()
		local Value = Callback12()
		return type(Value.keybinds) == "table" and Value.keybinds or {}
	end, function()
		local Value = Callback10()
		if not Value or type(Value.users) ~= "table" then return end
		local Now, UserId = os.time(), LocalPlayer.UserId
		local Callback = function(Key, Argument, Number)
			Key = tonumber(Key)
			if not Key or Key == UserId then return end
			Number = tonumber(Number) or 0
			if Now - Number > Info.cache_ttl then return end
			Map3.roster[Key] = { name = type(Argument) == "string" and Argument or "", synced_at = Number }
		end
		for Index, User in ipairs(Value.users) do
			if type(User) == "table" then Callback(User.i, User.u, User.t) end
		end
		Callback(Value.me, "", Value.w)
	end, function() return Value4.parent() end
local Callback16, Callback17 =
	function()
		if Map3.gui_root and Map3.gui_root.Parent then return Map3.gui_root end
		local Value = Callback15()
		if not Value then return nil end
		local Ok, Result = pcall(function()
			local Folder = Instance.new("Folder")
			Folder.Name = Value4.name()
			Folder.Parent = Value
			return Folder
		end)
		Map3.gui_root = Ok and Result or nil
		return Map3.gui_root
	end, function(SyncedAt)
		if SyncedAt < 0 then SyncedAt = 0 end
		if SyncedAt < 60 then return string.format("~%ds", SyncedAt) end
		if SyncedAt < 3600 then return string.format("~%dm", math.floor(SyncedAt / 60)) end
		return string.format("~%dh", math.floor(SyncedAt / 3600))
	end
local Callback18, Callback19 =
	function(Elapsed) return string.format("ODY <font color=\"%s\">%s</font>", Info2.age_text, Callback17(Elapsed)) end, function(UserId)
		local EspEntry = Map3.esp[UserId]
		if not EspEntry then return end
		Map3.esp[UserId] = nil
		pcall(function() EspEntry.highlight:Destroy() end)
		pcall(function() EspEntry.billboard:Destroy() end)
	end
local Callback20, Callback21 =
	function(Player)
		if Map3.esp_dead or not Player or Player == LocalPlayer then return end
		local UserId = Player.UserId
		local RosterEntry, Text, IsFriend = Map3.roster[UserId], Map3.live[UserId] == true or Map3.panel_live[UserId] == true, Value3.is_friend(UserId)
		if not RosterEntry and not Text and not IsFriend then
			Callback19(UserId)
			return
		end
		local Character, EspEntry = Player.Character, Map3.esp[UserId]
		if EspEntry then
			if EspEntry.friend == IsFriend and EspEntry.live == Text and EspEntry.character == Character and EspEntry.highlight.Parent then return end
			Callback19(UserId)
		end
		if not Character then return end
		local _ = Character:FindFirstChild("Head") or Character:FindFirstChild("HumanoidRootPart")
		if not _ then return end
		local Value = Callback16()
		if not Value then return end
		local Elapsed, Color = RosterEntry and (os.time() - RosterEntry.synced_at) or 0, IsFriend and Color3.fromRGB(0, 255, 0) or Info2.esp
		local Ok, Result, Extra, Extra2 = pcall(function()
			local Highlight = Instance.new("Highlight")
			Highlight.Name = "h"
			Highlight.FillTransparency = 0.85
			Highlight.FillColor = Color
			Highlight.OutlineColor = Color
			Highlight.OutlineTransparency = 0
			Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			Highlight.Adornee = Character
			Highlight.Parent = Value
			local BillboardGui = Instance.new("BillboardGui")
			BillboardGui.Name = "b"
			BillboardGui.Adornee = _
			BillboardGui.Size = UDim2.fromOffset(IsFriend and 180 or 96, 24)
			BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)
			BillboardGui.AlwaysOnTop = true
			BillboardGui.Parent = Value
			local TextLabel = Instance.new("TextLabel")
			TextLabel.Size = UDim2.fromScale(1, 1)
			TextLabel.BackgroundTransparency = 1
			TextLabel.RichText = true
			TextLabel.Text = IsFriend and "DON'T GRIEF PLS" or (Text and "ODY" or Callback18(Elapsed))
			TextLabel.TextColor3 = Color
			TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
			TextLabel.TextStrokeTransparency = 0
			TextLabel.Font = Enum.Font.GothamBlack
			TextLabel.TextSize = 14
			TextLabel.Parent = BillboardGui
			Modules.i().attach(BillboardGui, TextLabel, Player)
			return Highlight, BillboardGui, TextLabel
		end)
		if not Ok or not Result then return end
		Map3.esp[UserId] = { highlight = Result, billboard = Extra, label = Extra2, synced_at = RosterEntry and RosterEntry.synced_at or nil, friend = IsFriend, live = Text, character = Character }
	end, function()
		local Now = os.time()
		for Key, EspEntry in pairs(Map3.esp) do
			if not EspEntry.friend and not EspEntry.live and EspEntry.synced_at and EspEntry.label and EspEntry.label.Parent then EspEntry.label.Text = Callback18(Now - EspEntry.synced_at) end
		end
	end
local Callback22 = function()
	if Map3.esp_dead then return end
	for Index, Player in ipairs(Players:GetPlayers()) do
		Callback20(Player)
	end
	Callback21()
end
local Callback23, Number, Number2, Number3, Amount, Map4, Callback24, Callback25, Callback26, Value5 =
	function()
		Map3.stop_player_api = Modules.j().publish(Map, function(Key)
			local RosterEntry = Map3.roster[Key]
			return Map3.live[Key] == true, RosterEntry and RosterEntry.synced_at, Value3.is_friend(Key)
		end, function() return Map3.dead end)
		Callback7(Players.PlayerRemoving:Connect(Value.guard(function(Player) Callback19(Player.UserId) end)))
		Value3.start(Callback22, function() return Map3.esp_dead end)
		Task.spawn(function()
			while not Map3.esp_dead do
				Task.wait(1)
				pcall(Callback22)
			end
		end)
	end, 15, 40, 2, 60, { -- KEYLESS: do not treat auth failures as fatal (keeps ESP alive)
		-- denied = true, disabled = true, replaced = true
	}
do
	function Callback24()
		local LiveSocket = Map3.live_socket
		if LiveSocket then pcall(function() LiveSocket:Send("{\"t\":\"load\"}") end) end
	end

	local Number, Number2, Callback =
		10, 60, function(StealQueue, _)
			while #StealQueue > 0 do
				local StealQueueEntry = table.remove(StealQueue, 1)
				local Ok = pcall(function() _:Send(StealQueueEntry) end)
				if not Ok then
					table.insert(StealQueue, 1, StealQueueEntry)
					return false
				end
			end
			return true
		end

	function Callback25()
		local _ = Map3.live_socket
		if not _ or not Map3.live_ready then return end
		if Callback(Map3.steal_queue, _) then Callback(Map3.roster_queue, _) end
	end

	function Value5(_)
		if #Map3.roster_queue >= Number2 then table.remove(Map3.roster_queue, 1) end
		table.insert(Map3.roster_queue, _)
		Callback25()
	end

	function Callback26(_)
		if #Map3.steal_queue >= Number then table.remove(Map3.steal_queue, 1) end
		table.insert(Map3.steal_queue, _)
		Callback25()
	end
end
local Callback27, Value6 = function(Ids)
	local Map, UserId = {}, LocalPlayer.UserId
	for _, IdsEntry in ipairs(Ids) do
		IdsEntry = tonumber(IdsEntry)
		if IdsEntry and IdsEntry ~= UserId then Map[IdsEntry] = true end
	end
	Map3.live = Map
	pcall(Callback22)
end
do
	function Value6()
		-- KEYLESS: allow live ESP even without a real key
		if not Info.live_esp then return end
		if type(WebSocket) ~= "table" or type(WebSocket.connect) ~= "function" then return end
		if not game:IsLoaded() then game.Loaded:Wait() end
		local JobId = game.JobId
		if type(JobId) ~= "string" or JobId == "" then return end
		local Ok, _ = pcall(
			function() return HttpService:JSONEncode({ t = "hello", v = 1, key = Text6, uid = LocalPlayer.UserId, name = LocalPlayer.Name, job = JobId }) end
		)
		if not Ok then return end
		local Amount2 = Number3
		while not Map3.stopped do
			local Text, Ok, ConnectResult = nil, pcall(WebSocket.connect, Info.live_esp_url)
			if Ok and ConnectResult and not Map3.stopped then
				Map3.live_socket = ConnectResult
				local Flag, Amount, List = false, 0, {}
				pcall(function()
					List[#List + 1] = ConnectResult.OnMessage:Connect(Value.guard(function(Argument)
						Amount = 0
						local Ok, Data = pcall(function() return HttpService:JSONDecode(Argument) end)
						if not Ok or type(Data) ~= "table" then return end
						if Data.t == "roster" and type(Data.ids) == "table" then
							Amount2 = Number3
							Map3.live_ready = true
							Callback27(Data.ids)
							Callback25()
						elseif type(Data.t) == "string" and Data.t ~= "pong" then
							Text = Data.t
						end
					end))
				end)
				pcall(function()
					List[#List + 1] = ConnectResult.OnClose:Connect(Value.guard(function()
						Flag = true
						for Index, Entry in ipairs(List or {}) do
							pcall(function() Entry:Disconnect() end)
						end
					end))
				end)
				pcall(function() ConnectResult:Send(_) end)
				while not Map3.stopped and not Flag and not Text do
					Task.wait(1)
					Amount = Amount + 1
					if Amount >= Number2 then
						break
					elseif Amount % Number == 0 then
						pcall(function() ConnectResult:Send("{\"t\":\"ping\"}") end)
					end
				end
				if Map3.live_socket == ConnectResult then
					Map3.live_socket = nil
					Map3.live_ready = false
				end
				for Index, Entry in ipairs(List) do
					pcall(function() Entry:Disconnect() end)
				end
				List = nil
				pcall(function() ConnectResult:Close() end)
				ConnectResult = nil
			end
			if Map3.stopped or (Text and Map4[Text]) then break end
			if Text == "limited" then Amount2 = Amount end
			Task.wait(Amount2)
			Amount2 = math.min(Amount2 * 2, Amount)
		end
	end
end
local Number4, Number5, Number6, Info3, List =
	2, 120, 120, { channel = nil, remote = nil, seen = {}, stealing_since = nil, data = nil }, { "CacheTable", "Signals", "Index", "CommunicationRoute" }
local Callback28 = function(Net)
	local Map2, Result = (rawget(Map, "filtergc"))
	if type(Map2) == "function" then
		local Ok, Result2 = pcall(Map2, "table", { Keys = List })
		if Ok and type(Result2) == "table" then Result = Result2 end
	end
	if not Result then
		local Map2 = rawget(Map, "getgc")
		if type(Map2) ~= "function" then return nil end
		local Ok, Result2 = pcall(Map2, true)
		if not Ok or type(Result2) ~= "table" then return nil end
		Result = Result2
	end
	for Key, Item in next, Result do
		if type(Item) == "table" and rawget(Item, "Index") == LocalPlayer and type(rawget(Item, "CacheTable")) == "table" then
			local Item2 = rawget(Item, "CommunicationRoute")
			if typeof(Item2) == "Instance" and Item2.ClassName == "RemoteEvent" and Item2.Parent == Net then return Item, Item2 end
		end
	end
	return nil
end
local Callback29, Callback30, Callback31, Callback32, Callback33 =
	function()
		local Packages = ReplicatedStorage:FindFirstChild("Packages")
		local Synchronizer = Packages and Packages:FindFirstChild("Synchronizer")
		if Synchronizer and not Synchronizer:FindFirstChild("CommunicationRoute") and Synchronizer:FindFirstChild("ClientSynchronizer") then
			local Net = Packages:FindFirstChild("Net")
			if not Net then return nil end
			return Callback28(Net)
		end
		local Channel = Synchronizer and Synchronizer:FindFirstChild("Channel")
		local Child = Channel and Channel:FindFirstChild(tostring(LocalPlayer))
		if not Child or not Child:IsA("RemoteEvent") then return nil end
		local Map2, Map3 = rawget(Map, "getupvalues") or (type(debug) == "table" and debug.getupvalues), rawget(Map, "getconnections")
		if type(Map2) ~= "function" or type(Map3) ~= "function" then return nil end
		local _, List = pcall(Map3, Child.OnClientEvent)
		if not _ or type(List) ~= "table" then return nil end
		for Index, Entry in ipairs(List) do
			local Ok, Function = pcall(function() return Entry.Function end)
			if Ok and type(Function) == "function" then
				local Ok, Map = pcall(Map2, Function)
				if Ok and type(Map) == "table" then
					for Key, Entry in pairs(Map) do
						if type(Entry) == "table" and rawget(Entry, "CacheTable") ~= nil and rawget(Entry, "Signals") ~= nil then return Entry, Child end
					end
				end
			end
		end
		return nil
	end, function()
		local Channel = Info3.channel
		local Channel2 = Channel and rawget(Channel, "CacheTable")
		local Channel3 = type(Channel2) == "table" and rawget(Channel2, "StealHistory")
		return type(Channel3) == "table" and Channel3 or nil
	end, function(Argument)
		if type(Argument.UUID) == "string" and Argument.UUID ~= "" then return Argument.UUID end
		local Brainrot = type(Argument.Brainrot) == "table" and Argument.Brainrot or {}
		return tostring(Brainrot.UUID) .. ":" .. tostring(Argument.Time)
	end, function()
		if Info3.data ~= nil then return Info3.data or nil end
		local Ok, Result = pcall(function()
			local Datas = ReplicatedStorage:WaitForChild("Datas", 10)
			return { animals = require(Datas:WaitForChild("Animals", 10)), mutations = require(Datas:WaitForChild("Mutations", 10)), traits = require(Datas:WaitForChild("Traits", 10)), game = require(Datas:WaitForChild("Game", 10)) }
		end)
		Info3.data = Ok and type(Result) == "table" and Result or false
		return Info3.data or nil
	end, function(Info, Key, Key2, Map)
		local Animal = Info.animals[Key]
		if type(Animal) ~= "table" then return 0, nil end
		local Generation = Animal.Generation
		if type(Generation) ~= "number" then
			local AnimalGanerationModifier = type(Info.game.Game) == "table" and Info.game.Game.AnimalGanerationModifier or 0
			Generation = (tonumber(Animal.Price) or 0) * (tonumber(AnimalGanerationModifier) or 0)
		end
		local Number = 1
		if type(Key2) == "string" and type(Info.mutations[Key2]) == "table" then Number = Number + (tonumber(Info.mutations[Key2].Modifier) or 0) end
		local Flag = false
		if type(Map) == "table" then
			for Key, Entry in pairs(Map) do
				local Trait = Info.traits[Entry]
				if type(Trait) == "table" then
					if Entry == "Sleepy" then
						Flag = true
					else
						Number = Number + (tonumber(Trait.MultiplierModifier) or 0)
					end
				end
			end
		end
		local Generation2 = Generation * Number
		if Flag then Generation2 = Generation2 * 0.5 end
		return math.round(Generation2), Animal.Rarity
	end
local Callback34 = function(Argument, Argument2)
	local Brainrot = type(Argument.Brainrot) == "table" and Argument.Brainrot or {}
	local Index = Brainrot.Index
	if type(Index) ~= "string" then return nil end
	local List = {}
	if type(Brainrot.Traits) == "table" then
		for Key, Trait in pairs(Brainrot.Traits) do
			if type(Trait) == "string" and #List < 12 then table.insert(List, Trait) end
		end
	end
	local Number, Value, Extra = 0, (Callback32())
	if Value then
		local Ok, Result, _ = pcall(Callback33, Value, Index, Brainrot.Mutation, List)
		if Ok then
			Number, Extra = Result, _
		end
	end
	local PlayerByUserId, Name = tonumber(Argument.Owner) and Players:GetPlayerByUserId(tonumber(Argument.Owner))
	if PlayerByUserId then Name = PlayerByUserId.Name end
	local _
	if Argument2 and Info3.stealing_since and os.clock() - Info3.stealing_since < Number6 then _ = math.floor((os.clock() - Info3.stealing_since) * 10) / 10 end
	return {
		e = Callback31(Argument),
		u = type(Brainrot.UUID) == "string" and Brainrot.UUID or nil,
		n = Index,
		m = type(Brainrot.Mutation) == "string" and Brainrot.Mutation or nil,
		tr = List,
		g = Number,
		r = type(Extra) == "string" and Extra or nil,
		o = tonumber(Argument.Owner),
		on = Name,
		ts = tonumber(Argument.Time),
		d = _,
		src = "history",
	}
end
local Callback35, Number7, Number8 =
	function(Argument)
		local Value = Callback34(Argument, true)
		if not Value then return end
		Value.t = "steal"
		local Ok, JsonEncodeResult = pcall(HttpService.JSONEncode, HttpService, Value)
		if Ok then Callback26(JsonEncodeResult) end
	end, 10, 3800
local Callback36, Callback37 =
	function()
		local List = Callback30()
		if not List then return end
		local UserId, List2 = LocalPlayer.UserId, {}
		for Index, Entry in ipairs(List) do
			if #List2 >= Number7 then break end
			if type(Entry) == "table" and tonumber(Entry.Stealer) == UserId then
				local Ok, _ = pcall(Callback34, Entry, false)
				if Ok and _ then
					_.src = nil
					table.insert(List2, _)
				end
			end
		end
		while #List2 > 0 do
			local Ok, JsonEncodeResult = pcall(HttpService.JSONEncode, HttpService, { t = "steal_hist", items = List2 })
			if not Ok then return end
			if #JsonEncodeResult <= Number8 then
				Callback26(JsonEncodeResult)
				return
			end
			table.remove(List2)
		end
	end, function(Argument)
		local List = Callback30()
		if not List then return end
		local UserId = LocalPlayer.UserId
		for Index, Entry in ipairs(List) do
			if type(Entry) == "table" then
				local Key = Callback31(Entry)
				if not Info3.seen[Key] then
					Info3.seen[Key] = true
					if not Argument and tonumber(Entry.Stealer) == UserId then pcall(Callback35, Entry) end
				end
			end
		end
	end
local Callback38, Value7, Value8 =
	function()
		if not Info.steal_watch or not Info.live_esp then return end
		if not game:IsLoaded() then game.Loaded:Wait() end
		Callback5(LocalPlayer:GetAttributeChangedSignal("Stealing"):Connect(Value.guard(function()
			if LocalPlayer:GetAttribute("Stealing") then Info3.stealing_since = os.clock() end
		end)))
		local Now = os.clock() + Number5
		while not Map3.stopped and not Info3.channel and os.clock() < Now do
			local Value, Value2 = Callback29()
			if Value and type(rawget(Value, "CacheTable")) == "table" then
				Info3.channel = Value
				Info3.remote = Value2
			else
				Task.wait(1)
			end
		end
		if Map3.stopped or not Info3.channel then return end
		Callback37(true)
		pcall(Callback36)
		local Remote = Info3.remote
		if typeof(Remote) == "Instance" and Remote:IsA("RemoteEvent") then Callback5(Remote.OnClientEvent:Connect(Value.guard(function()
			Task.defer(function()
				if not Map3.stopped then pcall(Callback37, false) end
			end)
		end))) end
		while not Map3.stopped do
			Task.wait(Number4)
			pcall(Callback37, false)
		end
	end, (Modules.l())
do
	local Value = Modules.m()

	function Value8()
		if not Info.server_roster or not Info.live_esp then return end
		local _ = function(_) return HttpService:JSONDecode(_) end
		local Parcel = Value.read_parcel(game.JobId, _, os.time())
		if not Parcel then return end
		if not game:IsLoaded() then game.Loaded:Wait() end
		if Map3.stopped then return end
		Map3.roster_watch = Value.start({
			parcel = Parcel,
			players = Players,
			local_player = LocalPlayer,
			send = Value5,
			encode = function(Argument) return HttpService:JSONEncode(Argument) end,
			clock = os.clock,
			now = os.time,
			is_stopped = function() return Map3.stopped end,
		})
	end
end
local Text8, Number9, Callback39 =
	"OdysseyFinder/arrival.json", 180, function(List)
		local Amount = 2166136261
		for Index = 1, #List do
			Amount = bit32.bxor(Amount, string.byte(List, Index))
			Amount = (bit32.lshift(Amount, 24) + Amount * 403) % 4294967296
		end
		return Amount
	end
local Callback40 = function()
	local _ = Callback11(Text8)
	if not _ or _.v ~= 1 or type(_.n) ~= "string" then return nil end
	local JobId = game.JobId
	if type(JobId) ~= "string" or JobId == "" or tonumber(_.j) ~= Callback39(string.lower(JobId)) then return nil end
	local Elapsed = os.time() - (tonumber(_.t) or 0)
	if Elapsed < -30 or Elapsed > Number9 then return nil end
	if type(writefile) == "function" then pcall(writefile, Text8, "{}") end
	return _
end
local Callback41, Callback42, Callback43, _, Callback44, Callback45 =
	function()
		if not Info.arrival_card then return end
		local Value = Callback12()
		if Value.arrivalCard == false then return end
		local _ = Callback40()
		if not _ then return end
		if not game:IsLoaded() then game.Loaded:Wait() end
		local Now = os.clock() + 10
		while not LocalPlayer.Character and os.clock() < Now do
			Task.wait(0.25)
		end
		Task.wait(0.5)
		local Value2 = Callback15()
		if Value2 then Value7.show(_, { parent = Value2, scale = Value.arrivalCardScale }) end
	end, function(LoaderUrl)
		local Ok, HttpGetResult = pcall(function() return game:HttpGet(LoaderUrl) end)
		if Ok and type(HttpGetResult) == "string" and HttpGetResult ~= "" then return HttpGetResult end
		return nil
	end, function()
		local Ok, GetgenvResult = pcall(function() return type(getgenv) == "function" and getgenv() or nil end)
		if not Ok or type(GetgenvResult) ~= "table" then return nil end
		if rawget(GetgenvResult, "_PERF_DEBUG_MODE") == true or rawget(GetgenvResult, "_LOADER_PERF_DEBUG_MODE") == true or rawget(GetgenvResult, "odyssey_loader_profile") == true then
			local GetgenvResult2 = rawget(GetgenvResult, "odyssey_perf")
			if type(GetgenvResult2) ~= "table" then
				GetgenvResult2 = {}
				GetgenvResult.odyssey_perf = GetgenvResult2
			end
			return GetgenvResult2
		end
		return nil
	end, function(LoaderSource) return string.find(LoaderSource, Text5, 1, true) ~= nil or #LoaderSource < 20000 end, function(Argument, Argument2)
		for Index, _ in ipairs(Map3.buttons) do
			pcall(function()
				_.Text = Argument
				_.AutoButtonColor = Argument2
			end)
		end
	end, function()
		for Index, Button in ipairs(Map3.buttons) do
			local ButtonLabel = Map3.button_labels[Button]
			if ButtonLabel then pcall(function()
				Button.Text = ButtonLabel
				Button.AutoButtonColor = true
			end) end
		end
	end
local Callback46, Callback47, Callback48, Callback49, Callback50 =
	nil, nil, function(Argument)
		Callback44("!", true)
		Warn("[stub] " .. tostring(Argument))
		Task.delay(2, function()
			if not Map3.dead and not Map3.loaded then Callback45() end
		end)
	end, function()
		Map3.buttons = {}
		Map3.button_labels = {}
		Map3.watermark_label = nil
		for Index, Entry in ipairs({ "screen_gui", "watermark_gui" }) do
			local Entry2 = Map3[Entry]
			if Entry2 then
				pcall(function() Entry2:Destroy() end)
				Map3[Entry] = nil
			end
		end
	end, function(Key)
		if type(Map.odyssey_finder) ~= "table" then Map.odyssey_finder = {} end
		Map.odyssey_finder[Key] = true
	end
do
	local Text, Number, Text2 = 45, 300, "Requested module experienced an error while loading"
	local Callback, Callback2 =
		function(Text)
			if string.find(Text, Text2, 1, true) or string.find(Text, "Game module ", 1, true) then return "game data broken, rejoin" end
			return "failed, rejoin"
		end, function(Text, Text2)
			local Text3 = -1
			pcall(function() Text3 = math.floor(workspace.DistributedGameTime) end)
			Warn(string.format([[[stub] app panel %s: %s (phase=%s, game_time=%ds, shared=%s)]], Text, Text2, tostring(Map.__odyssey_panel_phase), Text3, tostring(ReplicatedStorage:FindFirstChild("Shared") ~= nil)))
		end
	Callback47 = function()
		Map.__odyssey_app_panel_error = nil
		Map.__odyssey_panel_phase = nil
		local Flag = false
		Task.spawn(function()
			local Now, Flag2 = os.clock(), false
			while not Flag and not Map3.dead and os.clock() - Now < Number do
				local OdysseyAppPanelError = Map.__odyssey_app_panel_error
				if type(OdysseyAppPanelError) == "table" and OdysseyAppPanelError.j == JobId then
					local Text = string.sub(tostring(OdysseyAppPanelError.m), 1, 400)
					Callback2("failed", Text)
					Callback46(Callback(Text))
					return
				end
				if not Flag2 and os.clock() - Now >= Text then
					Flag2 = true
					local Text2 = string.gsub(
						string.sub(tostring(Map.__odyssey_panel_phase or "start"), 1, 40),
						"[&<>]",
						{ ["&"] = "&amp;", ["<"] = "&lt;", [">"] = "&gt;" }
					)
					Callback2("stuck", "no takeover after " .. Text .. "s")
					Callback46("stuck: " .. Text2)
				end
				Task.wait(0.5)
			end
		end)
		return function() Flag = true end
	end
end
local Callback51, Callback52 =
	function(Autojoin, Argument)
		if Map3.busy or Map3.dead or Map3.loaded then return end
		if Callback() then return end
		Map3.busy = true
		Callback44("..", false)
		Callback46("loading")
		if Autojoin then
			Callback50(Text3)
		elseif Argument then
			Callback50(Text4)
		end
		Task.spawn(function()
			if not game:IsLoaded() then pcall(function() game.Loaded:Wait() end) end
			if Callback3() then
				local Callback, Ok, Result = Callback47(), pcall(function() return loadstring(Modules.n())() end)
				if Ok and Result then
					Map3.loaded = true
					Map3.busy = false
					return
				end
				Callback()
			end
			do
				local Value, LoaderSource, Text = (Callback43())
				do
					local LoaderSource2, Now = Map3.loader_source, Value and os.clock() or nil
					LoaderSource = LoaderSource2 or Callback42(Info.loader_url)
					if Value and Now then
						Value.stub_loader_http_get_ms = (os.clock() - Now) * 1000
						Value.stub_loader_prefetched = LoaderSource2 ~= nil
						Value.stub_loader_bytes = type(LoaderSource) == "string" and #LoaderSource or 0
					end
					Text = "no connection"
					if LoaderSource and _(LoaderSource) then
						LoaderSource = nil
						Text = "loader_url points at the stub itself"
					end
				end
				if not LoaderSource then
					Map3.busy = false
					Callback48(Text)
					return
				end
				local Now, LoadstringResult, LoadstringResult2 = Value and os.clock() or nil, loadstring(LoaderSource)
				if Value and Now then Value.stub_loader_compile_ms = (os.clock() - Now) * 1000 end
				if not LoadstringResult then
					Map3.busy = false
					Callback48("compile failed: " .. tostring(LoadstringResult2))
					return
				end
				Callback49()
				Map3.loaded = true
				if Value then Value.loader_exec_called_at = os.clock() end
				if type(Text6) == "string" and Text6 ~= "" then Map[Key3] = Text6 end
				Callback24()
				local Ok, Result = pcall(LoadstringResult, Text6)
				Map[Key3] = nil
				Map3.busy = false
				if not Ok then Warn("[stub] panel failed: " .. tostring(Result)) end
			end
		end)
	end, function(Frame, TextButton)
		local Flag, Number, Number2 = false, 0, 0
		Callback6(TextButton.InputBegan:Connect(Value.guard(function(Input)
			if Input.UserInputType ~= Enum.UserInputType.Touch then return end
			Flag = true
			Number = Input.Position.Y
			Number2 = Frame.Position.Y.Offset
		end)))
		Callback6(UserInputService.InputChanged:Connect(Value.guard(function(Input)
			if not Flag or Input.UserInputType ~= Enum.UserInputType.Touch then return end
			local Y, Y2, Y3 = Map3.screen_gui and Map3.screen_gui.AbsoluteSize.Y or 0, Frame.AbsoluteSize.Y / 2, Number2 + (Input.Position.Y - Number)
			Y3 = math.clamp(Y3, -Y / 2 + Y2, Y / 2 - Y2)
			Frame.Position = UDim2.new(0, Info.button_left, 0.5, Y3)
		end)))
		local Callback = function(Input)
			if not Flag or Input.UserInputType ~= Enum.UserInputType.Touch then return end
			Flag = false
		end
		Callback6(TextButton.InputEnded:Connect(Value.guard(Callback)))
		Callback6(UserInputService.InputEnded:Connect(Value.guard(Callback)))
	end
local Callback53, Callback54, Callback55, Callback56 =
	function()
		if type(loadstring) ~= "function" then return end
		local Value2 = Callback15()
		if not Value2 then return end
		local List, ButtonSize = { { text = "OF", stroke = Info2.stroke_menu, autojoin = false }, { text = "AJ", stroke = Info2.stroke_autojoin, autojoin = true } }, Info.button_size
		local ButtonSize2, Count = ButtonSize + Info.button_gap, #List * ButtonSize + (#List - 1) * Info.button_gap
		local Ok = pcall(function()
			local ScreenGui = Instance.new("ScreenGui")
			ScreenGui.Name = Value4.name()
			ScreenGui.DisplayOrder = 999999998
			ScreenGui.IgnoreGuiInset = true
			ScreenGui.ResetOnSpawn = false
			ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
			ScreenGui.Parent = Value2
			Map3.screen_gui = ScreenGui
			local Frame = Instance.new("Frame")
			Frame.Name = "MobileToggle"
			Frame.Size = UDim2.fromOffset(ButtonSize, Count)
			Frame.Position = UDim2.new(0, Info.button_left, 0.5, -Count / 2)
			Frame.AnchorPoint = Vector2.new(0, 0)
			Frame.BackgroundTransparency = 1
			Frame.ZIndex = 2147483646
			Frame.Parent = ScreenGui
			for Index, Entry in ipairs(List) do
				local TextButton = Instance.new("TextButton")
				TextButton.Name = Entry.text
				TextButton.Size = UDim2.fromOffset(ButtonSize, ButtonSize)
				TextButton.Position = UDim2.fromOffset(0, (Index - 1) * ButtonSize2)
				TextButton.BackgroundColor3 = Info2.button_bg
				TextButton.BackgroundTransparency = 0.15
				TextButton.BorderSizePixel = 0
				TextButton.Text = Entry.text
				TextButton.Font = Enum.Font.GothamBlack
				TextButton.TextSize = 14
				TextButton.TextColor3 = Info2.button_text
				TextButton.AutoButtonColor = true
				TextButton.ZIndex = 2147483646
				TextButton.Parent = Frame
				local UICorner = Instance.new("UICorner")
				UICorner.CornerRadius = UDim.new(1, 0)
				UICorner.Parent = TextButton
				local UIStroke = Instance.new("UIStroke")
				UIStroke.Color = Entry.stroke
				UIStroke.Thickness = 1.5
				UIStroke.Transparency = 0.4
				UIStroke.Parent = TextButton
				table.insert(Map3.buttons, TextButton)
				Map3.button_labels[TextButton] = Entry.text
				local Autojoin = Entry.autojoin
				local Ok = pcall(function()
					Callback6(TextButton.Activated:Connect(Value.guard(function() Callback51(Autojoin, true) end)))
				end)
				if not Ok then Callback6(TextButton.MouseButton1Click:Connect(Value.guard(function() Callback51(Autojoin, true) end))) end
				Callback52(Frame, TextButton)
			end
		end)
		if not Ok then
			Callback49()
			return
		end
		local MenuBind, AutojoinBind = Map3.menu_bind, Map3.autojoin_bind
		Callback6(UserInputService.InputBegan:Connect(Value.guard(function(Input, Argument)
			if Argument or Map3.dead then return end
			local Name
			if Input.UserInputType == Enum.UserInputType.Keyboard then
				Name = Input.KeyCode.Name
			elseif Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.MouseButton2 or Input.UserInputType == Enum.UserInputType.MouseButton3 then
				Name = Input.UserInputType.Name
			end
			if not Name or Name == "None" or Name == "Unknown" then return end
			if Name == MenuBind then
				Callback51(false, true)
			elseif AutojoinBind and AutojoinBind ~= "None" and Name == AutojoinBind then
				Callback51(true, true)
			end
		end)))
	end, function()
		local Value = Callback13()
		Map3.menu_bind = type(Value.toggleUi) == "string" and Value.toggleUi or Info.default_menu_key
		Map3.autojoin_bind = type(Value.toggleAutoJoin) == "string" and Value.toggleAutoJoin or nil
		if Map3.autojoin_bind == "None" then Map3.autojoin_bind = nil end
	end, function()
		local Flag = false
		pcall(function() Flag = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled end)
		if Flag then return "tap OF" end
		return "press " .. tostring(Map3.menu_bind)
	end, function(Argument) return string.format("discord.gg/odyss3y <font color=\"%s\">\u{b7} %s</font>", Info2.wm_hint, Argument) end
local Callback57, Callback58 =
	function()
		local Value = Callback15()
		if not Value then return end
		pcall(function()
			local ScreenGui = Instance.new("ScreenGui")
			ScreenGui.Name = Value4.name()
			ScreenGui.DisplayOrder = 999999999
			ScreenGui.IgnoreGuiInset = true
			ScreenGui.ResetOnSpawn = false
			ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
			ScreenGui.Parent = Value
			Map3.watermark_gui = ScreenGui
			local Frame = Instance.new("Frame")
			Frame.Name = "WatermarkContainer"
			Frame.AutomaticSize = Enum.AutomaticSize.XY
			Frame.Position = UDim2.new(0.5, 0, 1, -80)
			Frame.AnchorPoint = Vector2.new(0.5, 1)
			Frame.BackgroundColor3 = Info2.wm_bg
			Frame.BackgroundTransparency = 0.35
			Frame.ZIndex = 2147483646
			Frame.Parent = ScreenGui
			local UICorner = Instance.new("UICorner")
			UICorner.CornerRadius = UDim.new(0, 20)
			UICorner.Parent = Frame
			local UIPadding = Instance.new("UIPadding")
			UIPadding.PaddingLeft = UDim.new(0, 20)
			UIPadding.PaddingRight = UDim.new(0, 20)
			UIPadding.PaddingTop = UDim.new(0, 8)
			UIPadding.PaddingBottom = UDim.new(0, 8)
			UIPadding.Parent = Frame
			local UIStroke = Instance.new("UIStroke")
			UIStroke.Color = Info2.wm_stroke
			UIStroke.Thickness = 1
			UIStroke.Transparency = 0.65
			UIStroke.Parent = Frame
			local TextLabel = Instance.new("TextLabel")
			TextLabel.Name = "DiscordWatermark"
			TextLabel.AutomaticSize = Enum.AutomaticSize.XY
			TextLabel.BackgroundTransparency = 1
			TextLabel.Font = Enum.Font.GothamBlack
			TextLabel.RichText = true
			TextLabel.Text = Callback56(Callback55())
			TextLabel.TextSize = 18
			TextLabel.TextColor3 = Info2.wm_text
			TextLabel.TextTransparency = 0.15
			TextLabel.TextStrokeTransparency = 1
			TextLabel.ZIndex = 2147483647
			TextLabel.Parent = Frame
			Map3.watermark_label = TextLabel
		end)
	end, function()
		local PlaceId
		local Ok = pcall(function() PlaceId = game.PlaceId end)
		if not Ok or type(PlaceId) ~= "number" then return false end
		for Index, CheaterPlaceId in ipairs(Info.cheater_place_ids) do
			if PlaceId == CheaterPlaceId then return true end
		end
		return false
	end
local Callback59 = function()
	if not Callback58() then return end
	local Value2 = Callback15()
	if not Value2 then return end
	pcall(function()
		local Object = rawget(Map, Key2)
		if typeof(Object) == "Instance" then Object:Destroy() end
	end)
	Map[Key2] = nil
	pcall(function()
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Name = Value4.name()
		ScreenGui.DisplayOrder = 2147483647
		ScreenGui.IgnoreGuiInset = true
		ScreenGui.ResetOnSpawn = false
		ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
		ScreenGui.Parent = Value2
		Map3.warning_gui = ScreenGui
		Map[Key2] = ScreenGui
		local Frame = Instance.new("Frame")
		Frame.Name = "ShadowbanBanner"
		Frame.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame.Size = UDim2.new(0.9, 0, 0, 0)
		Frame.AutomaticSize = Enum.AutomaticSize.Y
		Frame.BackgroundColor3 = Info2.ban_bg
		Frame.BackgroundTransparency = 0.03
		Frame.ZIndex = 2147483600
		Frame.Parent = ScreenGui
		local UISizeConstraint = Instance.new("UISizeConstraint")
		UISizeConstraint.MinSize = Vector2.new(300, 0)
		UISizeConstraint.MaxSize = Vector2.new(560, math.huge)
		UISizeConstraint.Parent = Frame
		local UICorner = Instance.new("UICorner")
		UICorner.CornerRadius = UDim.new(0, 16)
		UICorner.Parent = Frame
		local UIStroke = Instance.new("UIStroke")
		UIStroke.Color = Info2.ban_stroke
		UIStroke.Thickness = 5
		UIStroke.Transparency = 0
		UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke.Parent = Frame
		local UIPadding = Instance.new("UIPadding")
		UIPadding.PaddingTop = UDim.new(0, 22)
		UIPadding.PaddingBottom = UDim.new(0, 20)
		UIPadding.PaddingLeft = UDim.new(0, 26)
		UIPadding.PaddingRight = UDim.new(0, 26)
		UIPadding.Parent = Frame
		local UIListLayout = Instance.new("UIListLayout")
		UIListLayout.FillDirection = Enum.FillDirection.Vertical
		UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Padding = UDim.new(0, 10)
		UIListLayout.Parent = Frame
		local Callback = function(Argument, Argument2, Argument3, Argument4, Argument5)
			local TextLabel = Instance.new("TextLabel")
			TextLabel.LayoutOrder = Argument
			TextLabel.Size = UDim2.new(1, 0, 0, 0)
			TextLabel.AutomaticSize = Enum.AutomaticSize.Y
			TextLabel.BackgroundTransparency = 1
			TextLabel.Font = Argument3
			TextLabel.Text = Argument2
			TextLabel.TextColor3 = Argument5
			TextLabel.TextSize = Argument4
			TextLabel.TextWrapped = true
			TextLabel.TextXAlignment = Enum.TextXAlignment.Center
			TextLabel.ZIndex = Frame.ZIndex + 1
			TextLabel.Parent = Frame
			return TextLabel
		end
		Callback(1, "ODYSSEY FINDER", Enum.Font.GothamBold, 14, Info2.ban_hint)
		Callback(2, "ROBLOX ACCOUNT SHADOWBANNED", Enum.Font.GothamBlack, 30, Info2.ban_title)
		Callback(3, "CHANGE YOUR ROBLOX ACCOUNT", Enum.Font.GothamBlack, 24, Info2.ban_cta)
		local Frame2 = Instance.new("Frame")
		Frame2.LayoutOrder = 4
		Frame2.Size = UDim2.new(0.55, 0, 0, 2)
		Frame2.BackgroundColor3 = Info2.ban_stroke
		Frame2.BackgroundTransparency = 0.45
		Frame2.BorderSizePixel = 0
		Frame2.ZIndex = Frame.ZIndex + 1
		Frame2.Parent = Frame
		Callback(
			5,
			"The game's own anticheat kicked this Roblox account 3+ times for cheat features (Speed on Steal, Invisible Steal, etc. \u{2014} usually from another script hub) and moved it to a hidden server for flagged accounts.",
			Enum.Font.GothamMedium,
			17,
			Info2.ban_text
		)
		Callback(
			6,
			[[Auto Join can't help here: whichever server you pick, the game sends this account straight back to this one.]],
			Enum.Font.GothamMedium,
			17,
			Info2.ban_hint
		)
		Callback(
			7,
			"This is NOT an Odyssey ban. Your key and subscription are fine \u{2014} only this Roblox account is flagged.",
			Enum.Font.GothamBold,
			17,
			Info2.ban_title
		)
		local Frame3 = Instance.new("Frame")
		Frame3.Name = "ShadowbanSteps"
		Frame3.LayoutOrder = 8
		Frame3.Size = UDim2.new(1, 0, 0, 0)
		Frame3.AutomaticSize = Enum.AutomaticSize.Y
		Frame3.BackgroundColor3 = Info2.ban_card
		Frame3.BackgroundTransparency = 0.25
		Frame3.ZIndex = Frame.ZIndex + 1
		Frame3.Parent = Frame
		local UICorner2 = Instance.new("UICorner")
		UICorner2.CornerRadius = UDim.new(0, 12)
		UICorner2.Parent = Frame3
		local UIPadding2 = Instance.new("UIPadding")
		UIPadding2.PaddingTop = UDim.new(0, 12)
		UIPadding2.PaddingBottom = UDim.new(0, 12)
		UIPadding2.PaddingLeft = UDim.new(0, 14)
		UIPadding2.PaddingRight = UDim.new(0, 14)
		UIPadding2.Parent = Frame3
		local UIListLayout2 = Instance.new("UIListLayout")
		UIListLayout2.FillDirection = Enum.FillDirection.Vertical
		UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout2.Padding = UDim.new(0, 8)
		UIListLayout2.Parent = Frame3
		local Callback2 = function(Argument, Argument2)
			local TextLabel = Instance.new("TextLabel")
			TextLabel.LayoutOrder = Argument
			TextLabel.Size = UDim2.new(1, 0, 0, 0)
			TextLabel.AutomaticSize = Enum.AutomaticSize.Y
			TextLabel.BackgroundTransparency = 1
			TextLabel.Font = Enum.Font.GothamMedium
			TextLabel.Text = Argument2
			TextLabel.TextColor3 = Info2.ban_step
			TextLabel.TextSize = 15
			TextLabel.TextWrapped = true
			TextLabel.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel.TextYAlignment = Enum.TextYAlignment.Top
			TextLabel.ZIndex = Frame3.ZIndex + 1
			TextLabel.Parent = Frame3
		end
		Callback2(
			1,
			"1.  Open the autoexec folder of your executor and go through every script in it. Delete anything you are not sure about \u{2014} one detected script there flags the new account the moment it runs."
		)
		Callback2(2, "2.  Only then log into a different Roblox account and start Odyssey \u{2014} everything will work again right away.")
		local TextButton = Instance.new("TextButton")
		TextButton.LayoutOrder = 9
		TextButton.Size = UDim2.new(1, 0, 0, 40)
		TextButton.AutoButtonColor = true
		TextButton.BackgroundColor3 = Info2.ban_button
		TextButton.Font = Enum.Font.GothamBold
		TextButton.Text = "I UNDERSTAND"
		TextButton.TextColor3 = Info2.ban_title
		TextButton.TextSize = 15
		TextButton.ZIndex = Frame.ZIndex + 1
		TextButton.Parent = Frame
		local UICorner3 = Instance.new("UICorner")
		UICorner3.CornerRadius = UDim.new(0, 10)
		UICorner3.Parent = TextButton
		local UIStroke2 = Instance.new("UIStroke")
		UIStroke2.Color = Info2.ban_stroke
		UIStroke2.Thickness = 1
		UIStroke2.Transparency = 0.4
		UIStroke2.Parent = TextButton
		Callback6(TextButton.MouseButton1Click:Connect(Value.guard(function()
			pcall(function() ScreenGui:Destroy() end)
			Map3.warning_gui = nil
			if rawget(Map, Key2) == ScreenGui then Map[Key2] = nil end
		end)))
		Task.spawn(function()
			local Amount = false
			while Frame.Parent do
				UIStroke.Thickness = Amount and 3 or 5
				Amount = not Amount
				Task.wait(0.7)
			end
		end)
	end)
end
Callback46 = function(Argument)
	local WatermarkLabel = Map3.watermark_label
	if not WatermarkLabel then return end
	pcall(function() WatermarkLabel.Text = Callback56(Argument) end)
end
local Callback60, Callback61, Callback62, Callback63, Callback64, Callback65 =
	function()
		if Callback3() then return end
		Task.spawn(function()
			if not game:IsLoaded() then pcall(function() game.Loaded:Wait() end) end
			if Map3.dead or Map3.loader_source then return end
			local Value = Callback42(Info.loader_url)
			if Value and not _(Value) then Map3.loader_source = Value end
		end)
	end, function()
		if type(loadstring) ~= "function" then return end
		local Flag, Callback = false, function()
			local StealDelay = math.max(1, math.floor(Info.steal_delay))
			while StealDelay > 0 do
				if Map3.dead or Map3.loaded or Map3.busy then return false end
				Callback46(StealDelay .. "s")
				Task.wait(1)
				StealDelay = StealDelay - 1
			end
			if Map3.dead or Map3.loaded or Map3.busy then return false end
			return type(Map.__odyssey_finder_instance) ~= "table"
		end
		local Callback2 = function()
			if Flag or Map3.dead or Map3.loaded or Map3.busy then return end
			if not LocalPlayer:GetAttribute("Stealing") then return end
			Flag = true
			Task.spawn(function()
				if Callback() then Callback51(false, false) end
			end)
		end
		Callback6(LocalPlayer:GetAttributeChangedSignal("Stealing"):Connect(Value.guard(Callback2)))
		Callback2()
	end, function()
		if type(loadstring) ~= "function" then return end
		Task.delay(Info.autoload_delay, function()
			if type(Map.__odyssey_finder_instance) == "table" then return end
			Callback51(false, false)
		end)
	end, function()
		if Map3.dead then return end
		Map3.dead = true
		if Map3.stop_player_api then Map3.stop_player_api() end
		for Index, Connection in ipairs(Map3.connections) do
			pcall(function() Connection:Disconnect() end)
		end
		Map3.connections = {}
		Callback49()
	end, function()
		Map3.esp_dead = true
		for Index, EspConnection in ipairs(Map3.esp_connections) do
			pcall(function() EspConnection:Disconnect() end)
		end
		Map3.esp_connections = {}
		for Key in pairs(Map3.esp) do
			Callback19(Key)
		end
		if Map3.gui_root then
			pcall(function() Map3.gui_root:Destroy() end)
			Map3.gui_root = nil
		end
	end, function(Map)
		if type(Map) ~= "table" then return end
		local Map2 = {}
		for Key in pairs(Map) do
			Key = tonumber(Key)
			if Key and Key ~= LocalPlayer.UserId then Map2[Key] = true end
		end
		Map3.panel_live = Map2
		pcall(Callback22)
	end
local Callback66, Callback67 = function()
	Callback63()
	Callback64()
	Map3.stopped = true
	if Map3.roster_watch then
		pcall(Map3.roster_watch.stop)
		Map3.roster_watch = nil
	end
	for Index, BackgroundEntry in ipairs(Map3.background) do
		pcall(function() BackgroundEntry:Disconnect() end)
	end
	Map3.background = {}
	local LiveSocket = Map3.live_socket
	Map3.live_socket = nil
	Map3.live_ready = false
	if LiveSocket then pcall(function() LiveSocket:Close() end) end
end
do
	Callback67 = function(Argument, Argument2, Argument3, Argument4)
		if Map3.busy or Map3.stopped then return false, "busy" end
		-- KEYLESS: never block on missing key
		if Callback() then return false, "preflight" end
		Map3.busy = true
		Task.spawn(function()
			if not game:IsLoaded() then pcall(function() game.Loaded:Wait() end) end
			local LoaderSource, Text
			do
				LoaderSource = Map3.loader_source or Callback42(Info.loader_url)
				Text = "no connection"
				if LoaderSource and _(LoaderSource) then
					LoaderSource = nil
					Text = "loader_url points at the stub itself"
				end
			end
			if not LoaderSource then
				Map3.busy = false
				if type(Argument4) == "function" then pcall(Argument4, Text) end
				return
			end
			local LoadstringResult, LoadstringResult2 = loadstring(LoaderSource)
			if not LoadstringResult then
				Map3.busy = false
				if type(Argument4) == "function" then pcall(Argument4, "compile failed: " .. tostring(LoadstringResult2)) end
				return
			end
			if type(Argument3) == "function" then
				local Ok, Result = pcall(Argument3)
				if not Ok or Result ~= true then
					Map3.busy = false
					return
				end
			end
			Map.__odyssey_app_skip_job = JobId
			if Argument then
				Callback50(Text3)
			elseif Argument2 then
				Callback50(Text4)
			end
			Callback49()
			Map3.loaded = true
			Map[Key3] = Text6
			Callback24()
			local Ok, Result = pcall(LoadstringResult, Text6)
			Map[Key3] = nil
			Map3.busy = false
			if not Ok then Warn("[stub] fallback panel failed: " .. tostring(Result)) end
		end)
		return true
	end
end
if Map2 then
	local Value, Text = Callback67(Map2.autojoin == true, Map2.open_ui ~= false, Map2.commit, Map2.fail)
	if not Value and type(Map2.fail) == "function" then pcall(Map2.fail, Text or "stub_failed") end
	return true
end
local Info4 = { shutdown = Callback63, stop = Callback66, keeps_esp = false, set_panel_live = Callback65, fallback_to_cloud = Callback67 }
Map[Key] = Info4
pcall(function()
	local Map2 = rawget(Map, "queue_on_teleport") or rawget(Map, "queueonteleport")
	if type(Map2) ~= "function" or Map.__odyssey_queued then return end
	if Callback3() then
		Callback4()
		return
	end
	local Value
	do
		Value = Modules.o()(Text2, Text6, Key3)
	end
	if pcall(Map2, Value) then
		Map.__odyssey_queued = true
		Map.__odyssey_guard_queue_version = 2
	end
end)
pcall(Callback14)
-- KEYLESS: always keep local ESP running
pcall(Callback23)
Info4.keeps_esp = true
do
	Task.spawn(function() pcall(Value6) end)
	Task.spawn(function() pcall(Callback38) end)
	Task.spawn(function() pcall(Value8) end)
end
Task.spawn(function() pcall(Callback41) end)
pcall(Callback54)
pcall(Callback53)
pcall(Callback57)
pcall(Callback59)
Callback60()
if Info.auto_load_panel then
	pcall(Callback61)
	pcall(Callback62)
end
return true