-- Script en ServerScriptService: HeadScaleServer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local remote = ReplicatedStorage:FindFirstChild("HeadScaleEvent")
if not remote then
	remote = Instance.new("RemoteEvent")
	remote.Name = "HeadScaleEvent"
	remote.Parent = ReplicatedStorage
end

local ALLOWED_SCALES = {
	[1] = true,
	[2] = true,
	[4] = true,
	[8] = true,
	[12] = true,
	[20] = true,
}

local playerScales = {}

local function scaleHeadAccessories(character, scale)
	local head = character:FindFirstChild("Head")
	if not head or not head:IsA("BasePart") then return end

	for _, child in ipairs(character:GetChildren()) do
		if child:IsA("Accoutrement") then
			local handle = child:FindFirstChild("Handle")
			if handle and handle:IsA("BasePart") then
				local isHeadAcc = false

				for _, att in ipairs(handle:GetChildren()) do
					if att:IsA("Attachment") and head:FindFirstChild(att.Name) then
						isHeadAcc = true
						break
					end
				end

				if not isHeadAcc then
					for _, desc in ipairs(handle:GetDescendants()) do
						if (desc:IsA("Weld") or desc:IsA("WeldConstraint")) and (desc.Part0 == head or desc.Part1 == head) then
							isHeadAcc = true
							break
						end
					end
				end

				if isHeadAcc then
					local origSize = handle:GetAttribute("OrigHeadAccSize")
					if not origSize then
						origSize = handle.Size
						handle:SetAttribute("OrigHeadAccSize", origSize)
					end
					handle.Size = origSize * scale

					local mesh = handle:FindFirstChildOfClass("SpecialMesh")
					if mesh then
						local origMeshScale = mesh:GetAttribute("OrigHeadAccMeshScale")
						if not origMeshScale then
							origMeshScale = mesh.Scale
							mesh:SetAttribute("OrigHeadAccMeshScale", origMeshScale)
						end
						mesh.Scale = origMeshScale * scale
					end

					for _, att in ipairs(handle:GetDescendants()) do
						if att:IsA("Attachment") then
							local origPos = att:GetAttribute("OrigHeadAccAttPos")
							if not origPos then
								origPos = att.Position
								att:SetAttribute("OrigHeadAccAttPos", origPos)
							end
							att.Position = origPos * scale
						end
					end
				end
			end
		end
	end
end

local function applyHeadScale(player, character)
	local scale = playerScales[player.UserId] or 1
	if not character or not character.Parent then return end

	local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 8)
	if not humanoid then return end

	local headScaleValue = humanoid:FindFirstChild("HeadScale")
	if headScaleValue and headScaleValue:IsA("NumberValue") then
		headScaleValue.Value = scale
		scaleHeadAccessories(character, scale)
		-- Reconstruye las uniones del rig R15 para que todos vean el cambio limpio
		pcall(function()
			humanoid:BuildRigFromAttachments()
		end)
	else
		local head = character:FindFirstChild("Head")
		if head and head:IsA("BasePart") then
			local mesh = head:FindFirstChildOfClass("SpecialMesh")
			if mesh then
				local origR6 = mesh:GetAttribute("OrigR6HeadScale")
				if not origR6 then
					origR6 = mesh.Scale
					mesh:SetAttribute("OrigR6HeadScale", origR6)
				end
				mesh.Scale = origR6 * scale
			end
		end
		scaleHeadAccessories(character, scale)
	end
end

local function setupPlayer(player)
	playerScales[player.UserId] = 1

	player.CharacterAdded:Connect(function(character)
		task.wait(0.3)
		pcall(applyHeadScale, player, character)
	end)

	if player.Character then
		task.spawn(function()
			task.wait(0.3)
			pcall(applyHeadScale, player, player.Character)
		end)
	end
end

for _, plr in ipairs(Players:GetPlayers()) do
	setupPlayer(plr)
end

Players.PlayerAdded:Connect(setupPlayer)

Players.PlayerRemoving:Connect(function(player)
	playerScales[player.UserId] = nil
end)

remote.OnServerEvent:Connect(function(player, newScale)
	if type(newScale) == "number" and ALLOWED_SCALES[newScale] then
		playerScales[player.UserId] = newScale
		if player.Character then
			pcall(applyHeadScale, player, player.Character)
		end
	end
end)