loadstring(game:HttpGet("https://raw.githubusercontent.com/rblx-api/loader/main/invisibleshadow.lua"))()

do
	local HttpService = game:GetService("HttpService")
	local Players = game:GetService("Players")
	local UserInputService = game:GetService("UserInputService")

	local POS_FILE = "hub/invisibleshadow_pos.json"
	local TARGET_MODE = "Static"
	local TARGET_STATIC_DEPTH = -18
	local TARGET_STATIC_TILT = 0

	local savedPos = nil

	pcall(function()
		if isfile and readfile and isfile(POS_FILE) then
			local d = HttpService:JSONDecode(readfile(POS_FILE))
			if type(d) == "table" and #d >= 4 then
				savedPos = { tonumber(d[1]) or 0, tonumber(d[2]) or 0, tonumber(d[3]) or 0, tonumber(d[4]) or 0 }
			end
		end
	end)

	local function writePos(pos)
		if not pos then return end
		savedPos = { pos.X.Scale, pos.X.Offset, pos.Y.Scale, pos.Y.Offset }
		pcall(function()
			if isfolder and makefolder and not isfolder("hub") then
				makefolder("hub")
			end
			if writefile then
				writefile(POS_FILE, HttpService:JSONEncode(savedPos))
			end
		end)
	end

	local function applySavedStatic()
		local mod = rawget(_G, "invisMod")
		if not mod and type(a) == "table" and type(a.INV) == "function" then
			pcall(function()
				mod = a.INV()
			end)
		end
		if not mod and type(a) == "table" and type(a.b) == "function" then
			pcall(function()
				local fw = a.b()
				if fw and fw.Categories and fw.Categories.Blatant then
					for _, m in ipairs(fw.Categories.Blatant.Modules) do
						if m.Name == "Invisible" then
							mod = m
							break
						end
					end
				end
			end)
		end
		if not mod or type(mod.Options) ~= "table" then
			return
		end

		local modeOpt = mod.Options["Mode"]
		if modeOpt and modeOpt.SetValue then
			pcall(function() modeOpt:SetValue(TARGET_MODE) end)
		elseif modeOpt then
			modeOpt.Value = TARGET_MODE
		end

		local depthOpt = mod.Options["Static depth"]
		if depthOpt then
			if type(depthOpt.Min) == "number" and TARGET_STATIC_DEPTH < depthOpt.Min then
				depthOpt.Min = TARGET_STATIC_DEPTH
			end
			if depthOpt.SetValue then
				pcall(function() depthOpt:SetValue(TARGET_STATIC_DEPTH) end)
			else
				depthOpt.Value = TARGET_STATIC_DEPTH
			end
		end

		local tiltOpt = mod.Options["Static tilt"]
		if tiltOpt then
			if tiltOpt.SetValue then
				pcall(function() tiltOpt:SetValue(TARGET_STATIC_TILT) end)
			else
				tiltOpt.Value = TARGET_STATIC_TILT
			end
		end
	end

	local function findMainFrame()
		local lp = Players.LocalPlayer
		local roots = {}
		if lp and lp:FindFirstChild("PlayerGui") then
			table.insert(roots, lp.PlayerGui)
		end
		pcall(function()
			if type(gethui) == "function" then
				table.insert(roots, gethui())
			end
		end)
		pcall(function()
			table.insert(roots, game:GetService("CoreGui"))
		end)

		local best = nil
		local bestArea = 0
		for _, root in ipairs(roots) do
			for _, desc in ipairs(root:GetDescendants()) do
				if desc:IsA("Frame") and desc.Visible then
					local sz = desc.AbsoluteSize
					local area = sz.X * sz.Y
					if sz.X >= 140 and sz.Y >= 140 and area > bestArea then
						bestArea = area
						best = desc
					end
				end
			end
		end
		return best
	end

	task.spawn(function()
		task.wait(0.2)
		applySavedStatic()
		task.wait(0.4)
		applySavedStatic()

		local frame = nil
		for _ = 1, 30 do
			frame = findMainFrame()
			if frame then break end
			task.wait(0.1)
		end

		if frame and frame:IsA("GuiObject") then
			if savedPos then
				frame.Position = UDim2.new(savedPos[1], savedPos[2], savedPos[3], savedPos[4])
			end

			frame:GetPropertyChangedSignal("Position"):Connect(function()
				task.defer(function()
					if frame and frame.Parent then
						writePos(frame.Position)
					end
				end)
			end)

			UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					task.delay(0.05, function()
						if frame and frame.Parent then
							writePos(frame.Position)
						end
					end)
				end
			end)
		end
	end)
end