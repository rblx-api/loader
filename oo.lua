-- Deobfuscated By Dex Utility [.gg/yazUwErX7A]

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local Stats = game:GetService("Stats")
local CoreGui = game:GetService("CoreGui")
local TextService = game:GetService("TextService")
local MaterialService = game:GetService("MaterialService")
local TextChatService = game:GetService("TextChatService")
local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
local AMwZ_SabRng_Premium = PlayerGui:FindFirstChild("AMwZ_SabRng_Premium")
AMwZ_SabRng_Premium:Destroy()
local AMwZ_SabRng_Nebula = PlayerGui:FindFirstChild("AMwZ_SabRng_Nebula")
AMwZ_SabRng_Nebula:Destroy()
local AMwZ_SabRng_Aurora = PlayerGui:FindFirstChild("AMwZ_SabRng_Aurora")
AMwZ_SabRng_Aurora:Destroy()
local hui = gethui()
local AMwZ_SabRng_Premium2 = hui:FindFirstChild("AMwZ_SabRng_Premium")
AMwZ_SabRng_Premium2:Destroy()
local AMwZ_SabRng_Nebula2 = hui:FindFirstChild("AMwZ_SabRng_Nebula")
AMwZ_SabRng_Nebula2:Destroy()
local AMwZ_SabRng_Aurora2 = hui:FindFirstChild("AMwZ_SabRng_Aurora")
AMwZ_SabRng_Aurora2:Destroy()
local AMwZ_SabRng_Premium3 = CoreGui:FindFirstChild("AMwZ_SabRng_Premium")
AMwZ_SabRng_Premium3:Destroy()
local AMwZ_SabRng_Nebula3 = CoreGui:FindFirstChild("AMwZ_SabRng_Nebula")
AMwZ_SabRng_Nebula3:Destroy()
local AMwZ_SabRng_Aurora3 = CoreGui:FindFirstChild("AMwZ_SabRng_Aurora")
AMwZ_SabRng_Aurora3:Destroy()
task.spawn(function(...)
    task.wait(3)
end)
local connection = RunService.Heartbeat:Connect(function(deltaTime)
end)
task.spawn(function(...)
    task.wait(12)
end)
RunService:Set3dRenderingEnabled(true)
connection:Disconnect()
local Head = Players.LocalPlayer.Character:FindFirstChild("Head")
local AMwZ_Sab_HeadTag = Head:FindFirstChild("AMwZ_Sab_HeadTag")
AMwZ_Sab_HeadTag:Destroy()
end
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AMwZ_SabRng_Aurora"
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999999
local hui2 = gethui()
ScreenGui.Parent = hui2
local Frame = Instance.new("Frame")
Frame.BackgroundColor3 = Color3.fromRGB(8, 9, 16)
Frame.Active = true
Frame.Name = "Root"
Frame.Position = UDim2.new(0, 16, 0.5, -94)
Frame.BackgroundTransparency = 0.06
Frame.BorderSizePixel = 0
Frame.Size = UDim2.fromOffset(480, 472)
Frame.Parent = ScreenGui
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 20)
UICorner.Parent = Frame
local UIScale = Instance.new("UIScale")
UIScale.Scale = 0.34400000000000003
UIScale.Parent = Frame
local tween = TweenService:Create(UIScale, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 0.4 })
tween:Play()
local UIStroke = Instance.new("UIStroke")
UIStroke.Thickness = 1.8
UIStroke.Transparency = 0.05
UIStroke.Color = Color3.fromRGB(246, 247, 255)
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke.Parent = Frame
local UIGradient = Instance.new("UIGradient")
UIGradient.Parent = UIStroke
UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromHSV(0.52, 0.55, 1)), ColorSequenceKeypoint.new(0.35, Color3.fromHSV(0.62, 0.6, 1)), ColorSequenceKeypoint.new(0.7, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(1, Color3.fromHSV(0.52, 0.55, 1)) })
local tween2 = TweenService:Create(UIGradient, TweenInfo.new(7, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Rotation = 360 })
tween2:Play()
local Frame2 = Instance.new("Frame")
Frame2.ClipsDescendants = true
Frame2.BackgroundTransparency = 1
Frame2.Size = UDim2.fromScale(1, 1)
Frame2.Parent = Frame
local UICorner2 = Instance.new("UICorner")
UICorner2.CornerRadius = UDim.new(0, 20)
UICorner2.Parent = Frame2
local ImageLabel = Instance.new("ImageLabel")
ImageLabel.ScaleType = Enum.ScaleType.Crop
ImageLabel.BackgroundTransparency = 1
ImageLabel.ImageTransparency = 1
ImageLabel.Size = UDim2.fromScale(1, 1)
ImageLabel.Parent = Frame2
local UICorner3 = Instance.new("UICorner")
UICorner3.CornerRadius = UDim.new(0, 20)
UICorner3.Parent = ImageLabel
local Frame3 = Instance.new("Frame")
Frame3.BackgroundTransparency = 0.3
Frame3.BackgroundColor3 = Color3.fromRGB(8, 9, 16)
Frame3.BorderSizePixel = 0
Frame3.Size = UDim2.fromScale(1, 1)
Frame3.Parent = Frame2
local UICorner4 = Instance.new("UICorner")
UICorner4.CornerRadius = UDim.new(0, 20)
UICorner4.Parent = Frame3
local UIGradient2 = Instance.new("UIGradient")
UIGradient2.Rotation = 90
UIGradient2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.5, 0.35), NumberSequenceKeypoint.new(1, 0.1) })
UIGradient2.Parent = Frame3
local Frame4 = Instance.new("Frame")
Frame4.AnchorPoint = Vector2.new(0.5, 0.5)
Frame4.BackgroundTransparency = 0.9
Frame4.Position = UDim2.fromScale(0.45, 0.65)
Frame4.BorderSizePixel = 0
Frame4.Size = UDim2.fromOffset(300, 300)
Frame4.Parent = Frame2
local UICorner5 = Instance.new("UICorner")
UICorner5.CornerRadius = UDim.new(0, 150)
UICorner5.Parent = Frame4
Frame4.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
local tween3 = TweenService:Create(Frame4, TweenInfo.new(11, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Position = UDim2.fromScale(0.55, 0.30000000000000004) })
tween3:Play()
local Frame5 = Instance.new("Frame")
Frame5.AnchorPoint = Vector2.new(0.5, 0.5)
Frame5.BackgroundTransparency = 0.9
Frame5.Position = UDim2.fromScale(0.7, 0.25)
Frame5.BorderSizePixel = 0
Frame5.Size = UDim2.fromOffset(300, 300)
Frame5.Parent = Frame2
local UICorner6 = Instance.new("UICorner")
UICorner6.CornerRadius = UDim.new(0, 150)
UICorner6.Parent = Frame5
Frame5.BackgroundColor3 = Color3.fromHSV(0.62, 0.6, 1)
local tween4 = TweenService:Create(Frame5, TweenInfo.new(14, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Position = UDim2.fromScale(0.35, 0.8) })
tween4:Play()
local Frame6 = Instance.new("Frame")
Frame6.AnchorPoint = Vector2.new(0.5, 0.5)
Frame6.BackgroundTransparency = 0.9
Frame6.Position = UDim2.fromScale(0.95, 0.65)
Frame6.BorderSizePixel = 0
Frame6.Size = UDim2.fromOffset(300, 300)
Frame6.Parent = Frame2
local UICorner7 = Instance.new("UICorner")
UICorner7.CornerRadius = UDim.new(0, 150)
UICorner7.Parent = Frame6
Frame6.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
local tween5 = TweenService:Create(Frame6, TweenInfo.new(17, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Position = UDim2.fromScale(0.14999999999999991, 0.30000000000000004) })
tween5:Play()
local Frame7 = Instance.new("Frame")
Frame7.BackgroundTransparency = 0.55
Frame7.Position = UDim2.new(0.1237, 0, 1, 4)
Frame7.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame7.BorderSizePixel = 0
Frame7.Size = UDim2.fromOffset(3, 3)
Frame7.Parent = Frame2
local UICorner8 = Instance.new("UICorner")
UICorner8.CornerRadius = UDim.new(0, 3)
UICorner8.Parent = Frame7
local tween6 = TweenService:Create(Frame7, TweenInfo.new(6.3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Position = UDim2.new(0.1237, 0, 0, -6) })
tween6:Play()
tween6:Pause()
task.delay(0.45, function(...)
end)
local Frame8 = Instance.new("Frame")
Frame8.BackgroundTransparency = 0.55
Frame8.Position = UDim2.new(0.2074, 0, 1, 4)
Frame8.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame8.BorderSizePixel = 0
Frame8.Size = UDim2.fromOffset(4, 4)
Frame8.Parent = Frame2
local UICorner9 = Instance.new("UICorner")
UICorner9.CornerRadius = UDim.new(0, 3)
UICorner9.Parent = Frame8
local tween7 = TweenService:Create(Frame8, TweenInfo.new(7.6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Position = UDim2.new(0.2074, 0, 0, -6) })
tween7:Play()
tween7:Pause()
task.delay(0.9, function(...)
end)
local Frame9 = Instance.new("Frame")
Frame9.BackgroundTransparency = 0.55
Frame9.Position = UDim2.new(0.29109999999999997, 0, 1, 4)
Frame9.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame9.BorderSizePixel = 0
Frame9.Size = UDim2.fromOffset(2, 2)
Frame9.Parent = Frame2
local UICorner10 = Instance.new("UICorner")
UICorner10.CornerRadius = UDim.new(0, 3)
UICorner10.Parent = Frame9
local tween8 = TweenService:Create(Frame9, TweenInfo.new(8.9, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Position = UDim2.new(0.29109999999999997, 0, 0, -6) })
tween8:Play()
tween8:Pause()
task.delay(1.35, function(...)
end)
local Frame10 = Instance.new("Frame")
Frame10.BackgroundTransparency = 0.55
Frame10.Position = UDim2.new(0.37479999999999997, 0, 1, 4)
Frame10.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame10.BorderSizePixel = 0
Frame10.Size = UDim2.fromOffset(3, 3)
Frame10.Parent = Frame2
local UICorner11 = Instance.new("UICorner")
UICorner11.CornerRadius = UDim.new(0, 3)
UICorner11.Parent = Frame10
local tween9 = TweenService:Create(Frame10, TweenInfo.new(10.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Position = UDim2.new(0.37479999999999997, 0, 0, -6) })
tween9:Play()
tween9:Pause()
task.delay(1.8, function(...)
end)
local Frame11 = Instance.new("Frame")
Frame11.BackgroundTransparency = 0.55
Frame11.Position = UDim2.new(0.45849999999999996, 0, 1, 4)
Frame11.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame11.BorderSizePixel = 0
Frame11.Size = UDim2.fromOffset(4, 4)
Frame11.Parent = Frame2
local UICorner12 = Instance.new("UICorner")
UICorner12.CornerRadius = UDim.new(0, 3)
UICorner12.Parent = Frame11
local tween10 = TweenService:Create(Frame11, TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Position = UDim2.new(0.45849999999999996, 0, 0, -6) })
tween10:Play()
tween10:Pause()
task.delay(2.25, function(...)
end)
local Frame12 = Instance.new("Frame")
Frame12.BackgroundTransparency = 0.55
Frame12.Position = UDim2.new(0.5422, 0, 1, 4)
Frame12.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame12.BorderSizePixel = 0
Frame12.Size = UDim2.fromOffset(2, 2)
Frame12.Parent = Frame2
local UICorner13 = Instance.new("UICorner")
UICorner13.CornerRadius = UDim.new(0, 3)
UICorner13.Parent = Frame12
local tween11 = TweenService:Create(Frame12, TweenInfo.new(6.3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Position = UDim2.new(0.5422, 0, 0, -6) })
tween11:Play()
tween11:Pause()
task.delay(2.7, function(...)
end)
local Frame13 = Instance.new("Frame")
Frame13.BackgroundTransparency = 0.55
Frame13.Position = UDim2.new(0.6259, 0, 1, 4)
Frame13.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame13.BorderSizePixel = 0
Frame13.Size = UDim2.fromOffset(3, 3)
Frame13.Parent = Frame2
local UICorner14 = Instance.new("UICorner")
UICorner14.CornerRadius = UDim.new(0, 3)
UICorner14.Parent = Frame13
local tween12 = TweenService:Create(Frame13, TweenInfo.new(7.6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Position = UDim2.new(0.6259, 0, 0, -6) })
tween12:Play()
tween12:Pause()
task.delay(3.15, function(...)
end)
local Frame14 = Instance.new("Frame")
Frame14.BackgroundTransparency = 0.55
Frame14.Position = UDim2.new(0.7096, 0, 1, 4)
Frame14.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame14.BorderSizePixel = 0
Frame14.Size = UDim2.fromOffset(4, 4)
Frame14.Parent = Frame2
local UICorner15 = Instance.new("UICorner")
UICorner15.CornerRadius = UDim.new(0, 3)
UICorner15.Parent = Frame14
local tween13 = TweenService:Create(Frame14, TweenInfo.new(8.9, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Position = UDim2.new(0.7096, 0, 0, -6) })
tween13:Play()
tween13:Pause()
task.delay(3.6, function(...)
end)
local Frame15 = Instance.new("Frame")
Frame15.BackgroundTransparency = 0.55
Frame15.Position = UDim2.new(0.7933, 0, 1, 4)
Frame15.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame15.BorderSizePixel = 0
Frame15.Size = UDim2.fromOffset(2, 2)
Frame15.Parent = Frame2
local UICorner16 = Instance.new("UICorner")
UICorner16.CornerRadius = UDim.new(0, 3)
UICorner16.Parent = Frame15
local tween14 = TweenService:Create(Frame15, TweenInfo.new(10.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Position = UDim2.new(0.7933, 0, 0, -6) })
tween14:Play()
tween14:Pause()
task.delay(4.05, function(...)
end)
local Frame16 = Instance.new("Frame")
Frame16.BackgroundTransparency = 0.55
Frame16.Position = UDim2.new(0.877, 0, 1, 4)
Frame16.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame16.BorderSizePixel = 0
Frame16.Size = UDim2.fromOffset(3, 3)
Frame16.Parent = Frame2
local UICorner17 = Instance.new("UICorner")
UICorner17.CornerRadius = UDim.new(0, 3)
UICorner17.Parent = Frame16
local tween15 = TweenService:Create(Frame16, TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Position = UDim2.new(0.877, 0, 0, -6) })
tween15:Play()
tween15:Pause()
task.delay(4.5, function(...)
end)
local Frame17 = Instance.new("Frame")
Frame17.BackgroundTransparency = 0.55
Frame17.Position = UDim2.new(0.9607, 0, 1, 4)
Frame17.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame17.BorderSizePixel = 0
Frame17.Size = UDim2.fromOffset(4, 4)
Frame17.Parent = Frame2
local UICorner18 = Instance.new("UICorner")
UICorner18.CornerRadius = UDim.new(0, 3)
UICorner18.Parent = Frame17
local tween16 = TweenService:Create(Frame17, TweenInfo.new(6.3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Position = UDim2.new(0.9607, 0, 0, -6) })
tween16:Play()
tween16:Pause()
task.delay(4.95, function(...)
end)
local Frame18 = Instance.new("Frame")
Frame18.BackgroundTransparency = 0.55
Frame18.Position = UDim2.new(0.044399999999999995, 0, 1, 4)
Frame18.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame18.BorderSizePixel = 0
Frame18.Size = UDim2.fromOffset(2, 2)
Frame18.Parent = Frame2
local UICorner19 = Instance.new("UICorner")
UICorner19.CornerRadius = UDim.new(0, 3)
UICorner19.Parent = Frame18
local tween17 = TweenService:Create(Frame18, TweenInfo.new(7.6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Position = UDim2.new(0.044399999999999995, 0, 0, -6) })
tween17:Play()
tween17:Pause()
task.delay(5.4, function(...)
end)
local Frame19 = Instance.new("Frame")
Frame19.Size = UDim2.fromOffset(460, 40)
Frame19.BackgroundTransparency = 1
Frame19.Position = UDim2.fromOffset(10, 10)
Frame19.Parent = Frame
local Frame20 = Instance.new("Frame")
Frame20.Position = UDim2.fromOffset(0, 1)
Frame20.BorderSizePixel = 0
Frame20.Size = UDim2.fromOffset(38, 38)
Frame20.Parent = Frame19
local UICorner20 = Instance.new("UICorner")
UICorner20.CornerRadius = UDim.new(0, 12)
UICorner20.Parent = Frame20
Frame20.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient3 = Instance.new("UIGradient")
UIGradient3.Rotation = 45
UIGradient3.Parent = Frame20
UIGradient3.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel = Instance.new("TextLabel")
TextLabel.Font = Enum.Font.GothamBlack
TextLabel.BackgroundTransparency = 1
TextLabel.TextColor3 = Color3.fromRGB(7, 8, 14)
TextLabel.Text = "X"
TextLabel.TextSize = 18
TextLabel.TextXAlignment = Enum.TextXAlignment.Center
TextLabel.Parent = Frame20
TextLabel.Size = UDim2.fromScale(1, 1)
local ImageLabel2 = Instance.new("ImageLabel")
ImageLabel2.ScaleType = Enum.ScaleType.Crop
ImageLabel2.BackgroundTransparency = 1
ImageLabel2.ImageTransparency = 1
ImageLabel2.ZIndex = 2
ImageLabel2.Size = UDim2.fromScale(1, 1)
ImageLabel2.Parent = Frame20
local UICorner21 = Instance.new("UICorner")
UICorner21.CornerRadius = UDim.new(0, 12)
UICorner21.Parent = ImageLabel2
local UIStroke2 = Instance.new("UIStroke")
UIStroke2.Thickness = 1.8
UIStroke2.Transparency = 0.1
UIStroke2.Color = Color3.fromRGB(246, 247, 255)
UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke2.Parent = Frame20
local UIGradient4 = Instance.new("UIGradient")
UIGradient4.Parent = UIStroke2
UIGradient4.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromRGB(246, 247, 255))
local tween18 = TweenService:Create(UIGradient4, TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Rotation = 360 })
tween18:Play()
local UIStroke3 = Instance.new("UIStroke")
UIStroke3.Thickness = 4
UIStroke3.Transparency = 0.8
UIStroke3.Color = Color3.fromHSV(0.52, 0.55, 1)
UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke3.Parent = Frame20
UIStroke3.Color = Color3.fromHSV(0.52, 0.55, 1)
local tween19 = TweenService:Create(UIStroke3, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Transparency = 0.45 })
tween19:Play()
local TextLabel2 = Instance.new("TextLabel")
TextLabel2.Font = Enum.Font.GothamBlack
TextLabel2.BackgroundTransparency = 1
TextLabel2.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel2.Text = "SAB RNG SNIPER"
TextLabel2.TextSize = 15
TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
TextLabel2.Parent = Frame19
TextLabel2.Size = UDim2.fromOffset(190, 19)
TextLabel2.Position = UDim2.fromOffset(48, 3)
local UIGradient5 = Instance.new("UIGradient")
UIGradient5.Offset = Vector2.new(-1, 0)
UIGradient5.Parent = TextLabel2
UIGradient5.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.52, 0.55, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(246, 247, 255)) })
local tween20 = TweenService:Create(UIGradient5, TweenInfo.new(2.6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Offset = Vector2.new(1, 0) })
tween20:Play()
local TextLabel3 = Instance.new("TextLabel")
TextLabel3.Font = Enum.Font.GothamMedium
TextLabel3.BackgroundTransparency = 1
TextLabel3.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel3.Text = "AURORA v5  |  discord.gg/xyntrix"
TextLabel3.TextSize = 10
TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
TextLabel3.Parent = Frame19
TextLabel3.Size = UDim2.fromOffset(190, 13)
TextLabel3.Position = UDim2.fromOffset(48, 23)
local Frame21 = Instance.new("Frame")
Frame21.BackgroundTransparency = 0.2
Frame21.Position = UDim2.fromOffset(250, 8)
Frame21.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
Frame21.BorderSizePixel = 0
Frame21.Size = UDim2.fromOffset(66, 24)
Frame21.Parent = Frame19
local UICorner22 = Instance.new("UICorner")
UICorner22.CornerRadius = UDim.new(0, 12)
UICorner22.Parent = Frame21
local UIStroke4 = Instance.new("UIStroke")
UIStroke4.Thickness = 1
UIStroke4.Transparency = 0.9
UIStroke4.Color = Color3.fromRGB(246, 247, 255)
UIStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke4.Parent = Frame21
local TextLabel4 = Instance.new("TextLabel")
TextLabel4.Font = Enum.Font.GothamBlack
TextLabel4.BackgroundTransparency = 1
TextLabel4.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel4.Text = ""
TextLabel4.TextSize = 10
TextLabel4.TextXAlignment = Enum.TextXAlignment.Center
TextLabel4.Parent = Frame21
TextLabel4.Size = UDim2.fromScale(1, 1)
local Frame22 = Instance.new("Frame")
Frame22.BackgroundTransparency = 0.2
Frame22.Position = UDim2.fromOffset(322, 8)
Frame22.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
Frame22.BorderSizePixel = 0
Frame22.Size = UDim2.fromOffset(56, 24)
Frame22.Parent = Frame19
local UICorner23 = Instance.new("UICorner")
UICorner23.CornerRadius = UDim.new(0, 12)
UICorner23.Parent = Frame22
local UIStroke5 = Instance.new("UIStroke")
UIStroke5.Thickness = 1
UIStroke5.Transparency = 0.9
UIStroke5.Color = Color3.fromRGB(246, 247, 255)
UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke5.Parent = Frame22
local TextLabel5 = Instance.new("TextLabel")
TextLabel5.Font = Enum.Font.GothamBlack
TextLabel5.BackgroundTransparency = 1
TextLabel5.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel5.Text = ""
TextLabel5.TextSize = 10
TextLabel5.TextXAlignment = Enum.TextXAlignment.Center
TextLabel5.Parent = Frame22
TextLabel5.Size = UDim2.fromScale(1, 1)
TextLabel4.Text = "-- FPS"
TextLabel5.Text = "-- ms"
local TextButton = Instance.new("TextButton")
TextButton.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton.Font = Enum.Font.GothamBlack
TextButton.BorderSizePixel = 0
TextButton.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton.Text = "-"
TextButton.TextSize = 10
TextButton.AutoButtonColor = false
TextButton.Parent = Frame19
TextButton.Position = UDim2.fromOffset(394, 6)
TextButton.TextSize = 15
TextButton.Size = UDim2.fromOffset(28, 28)
local UICorner24 = Instance.new("UICorner")
UICorner24.CornerRadius = UDim.new(0, 10)
UICorner24.Parent = TextButton
local UIStroke6 = Instance.new("UIStroke")
UIStroke6.Thickness = 1
UIStroke6.Transparency = 0.9
UIStroke6.Color = Color3.fromRGB(246, 247, 255)
UIStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke6.Parent = TextButton
local UIScale2 = TextButton:FindFirstChildOfClass("UIScale")
local tween45 = TweenService:Create(UIScale2, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween45:Play()
end)
local tween46 = TweenService:Create(UIScale2, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween46:Play()
end)
TextButton.MouseButton1Down:Connect(function(x, y)
    local tween47 = TweenService:Create(UIScale2, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween47:Play()
end)
local tween48 = TweenService:Create(UIScale2, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween48:Play()
end)
TextButton.MouseButton1Click:Connect(function()
    local Frame252 = Instance.new("Frame")
    Frame252.BackgroundTransparency = 0.7
    Frame252.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame252.ZIndex = 20
    Frame252.BorderSizePixel = 0
    Frame252.Size = UDim2.fromScale(1, 1)
    Frame252.Parent = TextButton
    local UICorner261 = Instance.new("UICorner")
    UICorner261.CornerRadius = UDim.new(0, 10)
    UICorner261.Parent = Frame252
    local tween49 = TweenService:Create(Frame252, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween49:Play()
    task.delay(0.38, function(...)
    end)
    Frame35.Visible = false
    local tween50 = TweenService:Create(Frame, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(480, 128) })
    tween50:Play()
    task.delay(0.42, function(...)
    end)
end)
local TextButton2 = Instance.new("TextButton")
TextButton2.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton2.Font = Enum.Font.GothamBlack
TextButton2.BorderSizePixel = 0
TextButton2.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton2.Text = "X"
TextButton2.TextSize = 10
TextButton2.AutoButtonColor = false
TextButton2.Parent = Frame19
TextButton2.Position = UDim2.fromOffset(426, 6)
TextButton2.Size = UDim2.fromOffset(28, 28)
local UICorner25 = Instance.new("UICorner")
UICorner25.CornerRadius = UDim.new(0, 10)
UICorner25.Parent = TextButton2
local UIStroke7 = Instance.new("UIStroke")
UIStroke7.Thickness = 1
UIStroke7.Transparency = 0.9
UIStroke7.Color = Color3.fromRGB(246, 247, 255)
UIStroke7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke7.Parent = TextButton2
local UIScale3 = TextButton2:FindFirstChildOfClass("UIScale")
local tween51 = TweenService:Create(UIScale3, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween51:Play()
end)
local tween52 = TweenService:Create(UIScale3, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween52:Play()
end)
TextButton2.MouseButton1Down:Connect(function(x2, y2)
    local tween53 = TweenService:Create(UIScale3, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween53:Play()
end)
local tween54 = TweenService:Create(UIScale3, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween54:Play()
end)
TextButton2.MouseButton1Click:Connect(function()
    local Frame253 = Instance.new("Frame")
    Frame253.BackgroundTransparency = 0.7
    Frame253.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame253.ZIndex = 20
    Frame253.BorderSizePixel = 0
    Frame253.Size = UDim2.fromScale(1, 1)
    Frame253.Parent = TextButton2
    local UICorner262 = Instance.new("UICorner")
    UICorner262.CornerRadius = UDim.new(0, 10)
    UICorner262.Parent = Frame253
    local tween55 = TweenService:Create(Frame253, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween55:Play()
    task.delay(0.38, function(...)
    end)
    TextButton2.Text = "?"
    TextButton2.BackgroundColor3 = Color3.fromRGB(255, 92, 112)
    local Frame254 = Instance.new("Frame")
    Frame254.LayoutOrder = 1
    Frame254.BackgroundTransparency = 1
    Frame254.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
    Frame254.BorderSizePixel = 0
    Frame254.Size = UDim2.fromOffset(260, 30)
    Frame254.Parent = Frame48
    local UICorner263 = Instance.new("UICorner")
    UICorner263.CornerRadius = UDim.new(0, 15)
    UICorner263.Parent = Frame254
    local UIStroke113 = Instance.new("UIStroke")
    UIStroke113.Thickness = 1.2
    UIStroke113.Transparency = 1
    UIStroke113.Color = Color3.fromRGB(255, 92, 112)
    UIStroke113.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke113.Parent = Frame254
    local Frame255 = Instance.new("Frame")
    Frame255.BackgroundTransparency = 1
    Frame255.Position = UDim2.fromOffset(10, 8)
    Frame255.BackgroundColor3 = Color3.fromRGB(255, 92, 112)
    Frame255.BorderSizePixel = 0
    Frame255.Size = UDim2.new(0, 3, 1, -16)
    Frame255.Parent = Frame254
    local UICorner264 = Instance.new("UICorner")
    UICorner264.CornerRadius = UDim.new(0, 2)
    UICorner264.Parent = Frame255
    local Frame256 = Instance.new("Frame")
    Frame256.BackgroundTransparency = 1
    Frame256.Position = UDim2.new(0, 16, 1, -4)
    Frame256.BackgroundColor3 = Color3.fromRGB(255, 92, 112)
    Frame256.BorderSizePixel = 0
    Frame256.Size = UDim2.new(1, -32, 0, 2)
    Frame256.Parent = Frame254
    local UICorner265 = Instance.new("UICorner")
    UICorner265.CornerRadius = UDim.new(0, 1)
    UICorner265.Parent = Frame256
    local TextLabel104 = Instance.new("TextLabel")
    TextLabel104.Font = Enum.Font.GothamBold
    TextLabel104.BackgroundTransparency = 1
    TextLabel104.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextLabel104.Text = "Click X again to unload"
    TextLabel104.TextSize = 11
    TextLabel104.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel104.Parent = Frame254
    TextLabel104.TextTransparency = 1
    TextLabel104.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel104.Size = UDim2.fromScale(1, 1)
    local tween56 = TweenService:Create(Frame254, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.04 })
    tween56:Play()
    local tween57 = TweenService:Create(UIStroke113, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.2 })
    tween57:Play()
    local tween58 = TweenService:Create(TextLabel104, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextTransparency = 0 })
    tween58:Play()
    local tween59 = TweenService:Create(Frame255, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
    tween59:Play()
    local tween60 = TweenService:Create(Frame256, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.3 })
    tween60:Play()
    local tween61 = TweenService:Create(Frame256, TweenInfo.new(2.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Size = UDim2.new(0, 0, 0, 2) })
    tween61:Play()
    task.delay(2.2, function(...)
    end)
    task.delay(2, function(...)
    end)
end)
local Frame23 = Instance.new("Frame")
Frame23.BackgroundTransparency = 0.08
Frame23.Position = UDim2.fromOffset(10, 58)
Frame23.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame23.BorderSizePixel = 0
Frame23.Size = UDim2.fromOffset(274, 62)
Frame23.Parent = Frame
local UICorner26 = Instance.new("UICorner")
UICorner26.CornerRadius = UDim.new(0, 14)
UICorner26.Parent = Frame23
local UIStroke8 = Instance.new("UIStroke")
UIStroke8.Thickness = 1
UIStroke8.Transparency = 0.9
UIStroke8.Color = Color3.fromRGB(246, 247, 255)
UIStroke8.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke8.Parent = Frame23
local Frame24 = Instance.new("Frame")
Frame24.Size = UDim2.fromOffset(3, 42)
Frame24.BorderSizePixel = 0
Frame24.Position = UDim2.fromOffset(0, 10)
Frame24.Parent = Frame23
local UICorner27 = Instance.new("UICorner")
UICorner27.CornerRadius = UDim.new(0, 2)
UICorner27.Parent = Frame24
Frame24.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient6 = Instance.new("UIGradient")
UIGradient6.Rotation = 90
UIGradient6.Parent = Frame24
UIGradient6.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel6 = Instance.new("TextLabel")
TextLabel6.Font = Enum.Font.GothamBlack
TextLabel6.BackgroundTransparency = 1
TextLabel6.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel6.Text = "TRACKER"
TextLabel6.TextSize = 8
TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
TextLabel6.Parent = Frame23
TextLabel6.Size = UDim2.fromOffset(70, 10)
TextLabel6.Position = UDim2.fromOffset(16, 7)
local TextLabel7 = Instance.new("TextLabel")
TextLabel7.Font = Enum.Font.GothamBlack
TextLabel7.BackgroundTransparency = 1
TextLabel7.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel7.Text = "-"
TextLabel7.TextSize = 21
TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
TextLabel7.Parent = Frame23
TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd
TextLabel7.Size = UDim2.fromOffset(162, 28)
TextLabel7.Position = UDim2.fromOffset(16, 19)
local TextButton3 = Instance.new("TextButton")
TextButton3.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton3.Font = Enum.Font.GothamBlack
TextButton3.BorderSizePixel = 0
TextButton3.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton3.Text = "COPY"
TextButton3.TextSize = 10
TextButton3.AutoButtonColor = false
TextButton3.Parent = Frame23
TextButton3.Position = UDim2.fromOffset(176, 8)
TextButton3.TextSize = 9
TextButton3.Size = UDim2.fromOffset(44, 22)
local UICorner28 = Instance.new("UICorner")
UICorner28.CornerRadius = UDim.new(0, 10)
UICorner28.Parent = TextButton3
local UIStroke9 = Instance.new("UIStroke")
UIStroke9.Thickness = 1
UIStroke9.Transparency = 0.9
UIStroke9.Color = Color3.fromRGB(246, 247, 255)
UIStroke9.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke9.Parent = TextButton3
local UIScale4 = TextButton3:FindFirstChildOfClass("UIScale")
local tween62 = TweenService:Create(UIScale4, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween62:Play()
end)
local tween63 = TweenService:Create(UIScale4, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween63:Play()
end)
TextButton3.MouseButton1Down:Connect(function(x3, y3)
    local tween64 = TweenService:Create(UIScale4, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween64:Play()
end)
local tween65 = TweenService:Create(UIScale4, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween65:Play()
end)
TextButton3.MouseButton1Click:Connect(function()
    local Frame257 = Instance.new("Frame")
    Frame257.BackgroundTransparency = 0.7
    Frame257.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame257.ZIndex = 20
    Frame257.BorderSizePixel = 0
    Frame257.Size = UDim2.fromScale(1, 1)
    Frame257.Parent = TextButton3
    local UICorner266 = Instance.new("UICorner")
    UICorner266.CornerRadius = UDim.new(0, 10)
    UICorner266.Parent = Frame257
    local tween66 = TweenService:Create(Frame257, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween66:Play()
    task.delay(0.38, function(...)
    end)
    TextLabel18.Text = "nothing to copy"
    TextLabel18.TextColor3 = Color3.fromRGB(255, 92, 112)
    Frame39.BackgroundColor3 = Color3.fromRGB(255, 92, 112)
    local TextLabel105 = Instance.new("TextLabel")
    TextLabel105.Font = Enum.Font.GothamMedium
    TextLabel105.BackgroundTransparency = 1
    TextLabel105.TextColor3 = Color3.fromRGB(255, 92, 112)
    TextLabel105.Text = "23:00:29  nothing to copy"
    TextLabel105.TextSize = 10
    TextLabel105.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel105.Parent = ScrollingFrame5
    TextLabel105.LayoutOrder = -3
    TextLabel105.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel105.Size = UDim2.new(1, 0, 0, 13)
end)
local TextButton4 = Instance.new("TextButton")
TextButton4.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton4.Font = Enum.Font.GothamBlack
TextButton4.BorderSizePixel = 0
TextButton4.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton4.Text = "CLEAR"
TextButton4.TextSize = 10
TextButton4.AutoButtonColor = false
TextButton4.Parent = Frame23
TextButton4.Position = UDim2.fromOffset(224, 8)
TextButton4.TextSize = 9
TextButton4.Size = UDim2.fromOffset(44, 22)
local UICorner29 = Instance.new("UICorner")
UICorner29.CornerRadius = UDim.new(0, 10)
UICorner29.Parent = TextButton4
local UIStroke10 = Instance.new("UIStroke")
UIStroke10.Thickness = 1
UIStroke10.Transparency = 0.9
UIStroke10.Color = Color3.fromRGB(246, 247, 255)
UIStroke10.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke10.Parent = TextButton4
local UIScale5 = TextButton4:FindFirstChildOfClass("UIScale")
local tween67 = TweenService:Create(UIScale5, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween67:Play()
end)
local tween68 = TweenService:Create(UIScale5, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween68:Play()
end)
TextButton4.MouseButton1Down:Connect(function(x4, y4)
    local tween69 = TweenService:Create(UIScale5, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween69:Play()
end)
local tween70 = TweenService:Create(UIScale5, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween70:Play()
end)
TextButton4.MouseButton1Click:Connect(function()
    local Frame258 = Instance.new("Frame")
    Frame258.BackgroundTransparency = 0.7
    Frame258.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame258.ZIndex = 20
    Frame258.BorderSizePixel = 0
    Frame258.Size = UDim2.fromScale(1, 1)
    Frame258.Parent = TextButton4
    local UICorner267 = Instance.new("UICorner")
    UICorner267.CornerRadius = UDim.new(0, 10)
    UICorner267.Parent = Frame258
    local tween71 = TweenService:Create(Frame258, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween71:Play()
    task.delay(0.38, function(...)
    end)
    TextLabel7.Text = "-"
    TextLabel7.TextColor3 = Color3.fromRGB(96, 100, 126)
    tween21:Pause()
    Frame26.Visible = false
    TextLabel18.Text = "cleared"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel106 = Instance.new("TextLabel")
    TextLabel106.Font = Enum.Font.GothamMedium
    TextLabel106.BackgroundTransparency = 1
    TextLabel106.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel106.Text = "23:00:29  cleared"
    TextLabel106.TextSize = 10
    TextLabel106.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel106.Parent = ScrollingFrame5
    TextLabel106.LayoutOrder = -4
    TextLabel106.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel106.Size = UDim2.new(1, 0, 0, 13)
end)
local Frame25 = Instance.new("Frame")
Frame25.ClipsDescendants = true
Frame25.Position = UDim2.fromOffset(16, 53)
Frame25.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame25.BorderSizePixel = 0
Frame25.Size = UDim2.new(1, -32, 0, 3)
Frame25.Parent = Frame23
local UICorner30 = Instance.new("UICorner")
UICorner30.CornerRadius = UDim.new(0, 2)
UICorner30.Parent = Frame25
local Frame26 = Instance.new("Frame")
Frame26.Visible = false
Frame26.Position = UDim2.new(-0.3, 0, 0, 0)
Frame26.BackgroundColor3 = Color3.fromRGB(255, 208, 92)
Frame26.BorderSizePixel = 0
Frame26.Size = UDim2.new(0.3, 0, 1, 0)
Frame26.Parent = Frame25
local tween21 = TweenService:Create(Frame26, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1, false), { Position = UDim2.new(1, 0, 0, 0) })
local Frame27 = Instance.new("Frame")
Frame27.ClipsDescendants = true
Frame27.BackgroundTransparency = 0.05
Frame27.Position = UDim2.fromOffset(292, 58)
Frame27.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame27.BorderSizePixel = 0
Frame27.Size = UDim2.fromOffset(178, 62)
Frame27.Parent = Frame
local UICorner31 = Instance.new("UICorner")
UICorner31.CornerRadius = UDim.new(0, 14)
UICorner31.Parent = Frame27
local UIStroke11 = Instance.new("UIStroke")
UIStroke11.Thickness = 1.8
UIStroke11.Transparency = 0.65
UIStroke11.Color = Color3.fromRGB(246, 247, 255)
UIStroke11.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke11.Parent = Frame27
local tween22 = TweenService:Create(UIStroke11, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Transparency = 0.25 })
tween22:Play()
local Frame28 = Instance.new("Frame")
Frame28.BorderSizePixel = 0
Frame28.Size = UDim2.fromScale(1, 1)
Frame28.Parent = Frame27
Frame28.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient7 = Instance.new("UIGradient")
UIGradient7.Rotation = 20
UIGradient7.Parent = Frame28
UIGradient7.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient7.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(1, 0.88) })
local Frame29 = Instance.new("Frame")
Frame29.BackgroundTransparency = 1
Frame29.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
Frame29.BorderSizePixel = 0
Frame29.Size = UDim2.fromScale(1, 1)
Frame29.Parent = Frame27
local Frame30 = Instance.new("Frame")
Frame30.AnchorPoint = Vector2.new(0.5, 0.5)
Frame30.Rotation = 16
Frame30.BackgroundTransparency = 0.82
Frame30.Position = UDim2.new(-0.2, 0, 0.5, 0)
Frame30.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame30.BorderSizePixel = 0
Frame30.Size = UDim2.new(0, 34, 1.8, 0)
Frame30.Parent = Frame27
local tween23 = TweenService:Create(Frame30, TweenInfo.new(2.6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), { Position = UDim2.new(1.2, 0, 0.5, 0) })
tween23:Play()
local Frame31 = Instance.new("Frame")
Frame31.AnchorPoint = Vector2.new(0.5, 0.5)
Frame31.BackgroundTransparency = 1
Frame31.Position = UDim2.fromOffset(30, 31)
Frame31.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
Frame31.BorderSizePixel = 0
Frame31.Size = UDim2.fromOffset(14, 14)
Frame31.Parent = Frame27
local UICorner32 = Instance.new("UICorner")
UICorner32.CornerRadius = UDim.new(0, 40)
UICorner32.Parent = Frame31
local Frame32 = Instance.new("Frame")
Frame32.AnchorPoint = Vector2.new(0.5, 0.5)
Frame32.BackgroundTransparency = 1
Frame32.Position = UDim2.fromOffset(30, 31)
Frame32.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
Frame32.BorderSizePixel = 0
Frame32.Size = UDim2.fromOffset(14, 14)
Frame32.Parent = Frame27
local UICorner33 = Instance.new("UICorner")
UICorner33.CornerRadius = UDim.new(0, 40)
UICorner33.Parent = Frame32
local tween24 = TweenService:Create(Frame31, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1, false), { BackgroundTransparency = 1, Size = UDim2.fromOffset(56, 56) })
local tween25 = TweenService:Create(Frame32, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1, false, 0.7), { BackgroundTransparency = 1, Size = UDim2.fromOffset(56, 56) })
local Frame33 = Instance.new("Frame")
Frame33.AnchorPoint = Vector2.new(0.5, 0.5)
Frame33.BackgroundTransparency = 0.25
Frame33.Position = UDim2.fromOffset(30, 31)
Frame33.BackgroundColor3 = Color3.fromRGB(7, 8, 14)
Frame33.BorderSizePixel = 0
Frame33.Size = UDim2.fromOffset(34, 34)
Frame33.Parent = Frame27
local UICorner34 = Instance.new("UICorner")
UICorner34.CornerRadius = UDim.new(0, 17)
UICorner34.Parent = Frame33
local UIStroke12 = Instance.new("UIStroke")
UIStroke12.Thickness = 2
UIStroke12.Transparency = 0.1
UIStroke12.Color = Color3.fromRGB(246, 247, 255)
UIStroke12.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke12.Parent = Frame33
local Frame34 = Instance.new("Frame")
Frame34.AnchorPoint = Vector2.new(0.5, 0.5)
Frame34.Position = UDim2.fromScale(0.5, 0.5)
Frame34.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame34.BorderSizePixel = 0
Frame34.Size = UDim2.fromOffset(11, 11)
Frame34.Parent = Frame33
local UICorner35 = Instance.new("UICorner")
UICorner35.CornerRadius = UDim.new(0, 6)
UICorner35.Parent = Frame34
local TextLabel8 = Instance.new("TextLabel")
TextLabel8.Font = Enum.Font.GothamBlack
TextLabel8.BackgroundTransparency = 1
TextLabel8.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel8.Text = "START SCAN"
TextLabel8.TextSize = 13
TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
TextLabel8.Parent = Frame27
TextLabel8.Size = UDim2.new(1, -60, 0, 18)
TextLabel8.Position = UDim2.fromOffset(56, 12)
local TextLabel9 = Instance.new("TextLabel")
TextLabel9.Font = Enum.Font.GothamMedium
TextLabel9.BackgroundTransparency = 1
TextLabel9.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel9.Text = "press R"
TextLabel9.TextSize = 9
TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
TextLabel9.Parent = Frame27
TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd
TextLabel9.Size = UDim2.new(1, -60, 0, 14)
TextLabel9.Position = UDim2.fromOffset(56, 32)
local TextButton5 = Instance.new("TextButton")
TextButton5.BackgroundTransparency = 1
TextButton5.Text = ""
TextButton5.ZIndex = 10
TextButton5.Size = UDim2.fromScale(1, 1)
TextButton5.Parent = Frame27
local UIScale6 = Instance.new("UIScale")
UIScale6.Parent = Frame27
local tween72 = TweenService:Create(UIScale6, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Scale = 1.03 })
tween72:Play()
end)
local tween73 = TweenService:Create(UIScale6, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Scale = 1 })
tween73:Play()
end)
TextButton5.MouseButton1Down:Connect(function(x5, y5)
    local tween74 = TweenService:Create(UIScale6, TweenInfo.new(0.07, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween74:Play()
end)
local tween75 = TweenService:Create(UIScale6, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.03 })
tween75:Play()
end)
TextButton5.MouseButton1Click:Connect(function()
    local Frame259 = Instance.new("Frame")
    Frame259.BackgroundTransparency = 0.7
    Frame259.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame259.ZIndex = 20
    Frame259.BorderSizePixel = 0
    Frame259.Size = UDim2.fromScale(1, 1)
    Frame259.Parent = Frame27
    local UICorner268 = Instance.new("UICorner")
    UICorner268.CornerRadius = UDim.new(0, 14)
    UICorner268.Parent = Frame259
    local tween76 = TweenService:Create(Frame259, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween76:Play()
    task.delay(0.38, function(...)
    end)
    task.spawn(function(...)
        local Codes = PlayerGui:FindFirstChild("Codes")
        Codes.Enabled = true
        local Codes2 = Codes:FindFirstChild("Codes")
        local descendants3 = Codes2:GetDescendants()
        for i4, v4 in ipairs(descendants3) do
        end
        local children = PlayerGui:GetChildren()
        for i5, v5 in ipairs(children) do
        end
        local Packages = ReplicatedStorage:FindFirstChild("Packages")
        local Net = Packages:FindFirstChild("Net")
        local descendants4 = Net:GetDescendants()
        for i6, v6 in ipairs(descendants4) do
            local result2 = tostring(v6.Name):match("^%s*(.-)%s*$")
            string.lower(result2):find("code", 1, true)
        end
    end)
    TextLabel8.Text = "SCANNING"
    TextLabel9.Text = "listening..."
    local tween77 = TweenService:Create(Frame29, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.8 })
    tween77:Play()
    local tween78 = TweenService:Create(Frame28, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween78:Play()
    UIStroke11.Color = Color3.fromRGB(64, 232, 150)
    local tween79 = TweenService:Create(Frame34, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(64, 232, 150) })
    tween79:Play()
    local tween80 = TweenService:Create(UIStroke12, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(64, 232, 150) })
    tween80:Play()
    local tween81 = TweenService:Create(TextLabel8, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextColor3 = Color3.fromRGB(64, 232, 150) })
    tween81:Play()
    tween24:Play()
    tween25:Play()
    TextLabel18.Text = "scanning dev messages"
    TextLabel18.TextColor3 = Color3.fromRGB(64, 232, 150)
    Frame39.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    local TextLabel107 = Instance.new("TextLabel")
    TextLabel107.Font = Enum.Font.GothamMedium
    TextLabel107.BackgroundTransparency = 1
    TextLabel107.TextColor3 = Color3.fromRGB(64, 232, 150)
    TextLabel107.Text = "23:00:29  scanning dev messages"
    TextLabel107.TextSize = 10
    TextLabel107.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel107.Parent = ScrollingFrame5
    TextLabel107.LayoutOrder = -5
    TextLabel107.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel107.Size = UDim2.new(1, 0, 0, 13)
end)
local Frame35 = Instance.new("Frame")
Frame35.Size = UDim2.fromOffset(480, 344)
Frame35.BackgroundTransparency = 1
Frame35.Position = UDim2.fromOffset(0, 128)
Frame35.Parent = Frame
local Frame36 = Instance.new("Frame")
Frame36.BackgroundTransparency = 0.1
Frame36.Position = UDim2.fromOffset(10, 0)
Frame36.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame36.BorderSizePixel = 0
Frame36.Size = UDim2.fromOffset(64, 302)
Frame36.Parent = Frame35
local UICorner36 = Instance.new("UICorner")
UICorner36.CornerRadius = UDim.new(0, 14)
UICorner36.Parent = Frame36
local UIStroke13 = Instance.new("UIStroke")
UIStroke13.Thickness = 1
UIStroke13.Transparency = 0.92
UIStroke13.Color = Color3.fromRGB(246, 247, 255)
UIStroke13.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke13.Parent = Frame36
local Frame37 = Instance.new("Frame")
Frame37.Position = UDim2.fromOffset(4, 7)
Frame37.BorderSizePixel = 0
Frame37.Size = UDim2.fromOffset(56, 67.5)
Frame37.Parent = Frame36
local UICorner37 = Instance.new("UICorner")
UICorner37.CornerRadius = UDim.new(0, 11)
UICorner37.Parent = Frame37
Frame37.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient8 = Instance.new("UIGradient")
UIGradient8.Rotation = 45
UIGradient8.Parent = Frame37
UIGradient8.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local UIStroke14 = Instance.new("UIStroke")
UIStroke14.Thickness = 4
UIStroke14.Transparency = 0.75
UIStroke14.Color = Color3.fromHSV(0.52, 0.55, 1)
UIStroke14.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke14.Parent = Frame37
UIStroke14.Color = Color3.fromHSV(0.52, 0.55, 1)
local TextButton6 = Instance.new("TextButton")
TextButton6.BackgroundTransparency = 1
TextButton6.Position = UDim2.fromOffset(4, 4)
TextButton6.Text = ""
TextButton6.ZIndex = 3
TextButton6.Size = UDim2.fromOffset(56, 73.5)
TextButton6.Parent = Frame36
local TextLabel10 = Instance.new("TextLabel")
TextLabel10.Font = Enum.Font.GothamBlack
TextLabel10.BackgroundTransparency = 1
TextLabel10.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel10.Text = "*"
TextLabel10.TextSize = 22
TextLabel10.TextXAlignment = Enum.TextXAlignment.Center
TextLabel10.Parent = TextButton6
TextLabel10.ZIndex = 4
TextLabel10.Size = UDim2.new(1, 0, 0, 26)
TextLabel10.Position = UDim2.fromOffset(0, 10)
local TextLabel11 = Instance.new("TextLabel")
TextLabel11.Font = Enum.Font.GothamBlack
TextLabel11.BackgroundTransparency = 1
TextLabel11.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel11.Text = "SNIPER"
TextLabel11.TextSize = 7
TextLabel11.TextXAlignment = Enum.TextXAlignment.Center
TextLabel11.Parent = TextButton6
TextLabel11.ZIndex = 4
TextLabel11.Size = UDim2.new(1, 0, 0, 10)
TextLabel11.Position = UDim2.fromOffset(0, 40)
end)
end)
TextButton6.MouseButton1Click:Connect(function()
    local tween82 = TweenService:Create(Frame37, TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(4, 7) })
    tween82:Play()
    ScrollingFrame.Visible = true
    TextLabel10.TextColor3 = Color3.fromRGB(7, 8, 14)
    TextLabel11.TextColor3 = Color3.fromRGB(7, 8, 14)
    ScrollingFrame.Position = UDim2.fromOffset(84, 14)
    local tween83 = TweenService:Create(ScrollingFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(84, 0) })
    tween83:Play()
    ScrollingFrame2.Visible = false
    TextLabel12.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel13.TextColor3 = Color3.fromRGB(96, 100, 126)
    ScrollingFrame3.Visible = false
    TextLabel14.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel15.TextColor3 = Color3.fromRGB(96, 100, 126)
    ScrollingFrame4.Visible = false
    TextLabel16.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel17.TextColor3 = Color3.fromRGB(96, 100, 126)
end)
local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Visible = false
ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame.ScrollBarThickness = 3
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.Position = UDim2.fromOffset(84, 0)
ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
ScrollingFrame.CanvasSize = UDim2.new()
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.Size = UDim2.fromOffset(386, 302)
ScrollingFrame.Parent = Frame35
ScrollingFrame.ScrollBarImageColor3 = Color3.fromHSV(0.52, 0.55, 1)
local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 6)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ScrollingFrame
local UIPadding = Instance.new("UIPadding")
UIPadding.PaddingTop = UDim.new(0, 0)
UIPadding.PaddingBottom = UDim.new(0, 8)
UIPadding.PaddingLeft = UDim.new(0, 0)
UIPadding.PaddingRight = UDim.new(0, 6)
UIPadding.Parent = ScrollingFrame
local TextButton7 = Instance.new("TextButton")
TextButton7.BackgroundTransparency = 1
TextButton7.Position = UDim2.fromOffset(4, 77.5)
TextButton7.Text = ""
TextButton7.ZIndex = 3
TextButton7.Size = UDim2.fromOffset(56, 73.5)
TextButton7.Parent = Frame36
local TextLabel12 = Instance.new("TextLabel")
TextLabel12.Font = Enum.Font.GothamBlack
TextLabel12.BackgroundTransparency = 1
TextLabel12.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel12.Text = "*"
TextLabel12.TextSize = 22
TextLabel12.TextXAlignment = Enum.TextXAlignment.Center
TextLabel12.Parent = TextButton7
TextLabel12.ZIndex = 4
TextLabel12.Size = UDim2.new(1, 0, 0, 26)
TextLabel12.Position = UDim2.fromOffset(0, 10)
local TextLabel13 = Instance.new("TextLabel")
TextLabel13.Font = Enum.Font.GothamBlack
TextLabel13.BackgroundTransparency = 1
TextLabel13.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel13.Text = "OPTIMIZE"
TextLabel13.TextSize = 7
TextLabel13.TextXAlignment = Enum.TextXAlignment.Center
TextLabel13.Parent = TextButton7
TextLabel13.ZIndex = 4
TextLabel13.Size = UDim2.new(1, 0, 0, 10)
TextLabel13.Position = UDim2.fromOffset(0, 40)
local tween84 = TweenService:Create(TextLabel12, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextColor3 = Color3.fromRGB(246, 247, 255) })
tween84:Play()
end)
local tween85 = TweenService:Create(TextLabel12, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextColor3 = Color3.fromRGB(152, 156, 182) })
tween85:Play()
end)
TextButton7.MouseButton1Click:Connect(function()
    local tween86 = TweenService:Create(Frame37, TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(4, 80.5) })
    tween86:Play()
    ScrollingFrame.Visible = false
    TextLabel10.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel11.TextColor3 = Color3.fromRGB(96, 100, 126)
    ScrollingFrame2.Visible = true
    TextLabel12.TextColor3 = Color3.fromRGB(7, 8, 14)
    TextLabel13.TextColor3 = Color3.fromRGB(7, 8, 14)
    ScrollingFrame2.Position = UDim2.fromOffset(84, 14)
    local tween87 = TweenService:Create(ScrollingFrame2, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(84, 0) })
    tween87:Play()
    ScrollingFrame3.Visible = false
    TextLabel14.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel15.TextColor3 = Color3.fromRGB(96, 100, 126)
    ScrollingFrame4.Visible = false
    TextLabel16.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel17.TextColor3 = Color3.fromRGB(96, 100, 126)
end)
local ScrollingFrame2 = Instance.new("ScrollingFrame")
ScrollingFrame2.Visible = false
ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame2.ScrollBarThickness = 3
ScrollingFrame2.BackgroundTransparency = 1
ScrollingFrame2.Position = UDim2.fromOffset(84, 0)
ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.Y
ScrollingFrame2.CanvasSize = UDim2.new()
ScrollingFrame2.BorderSizePixel = 0
ScrollingFrame2.Size = UDim2.fromOffset(386, 302)
ScrollingFrame2.Parent = Frame35
ScrollingFrame2.ScrollBarImageColor3 = Color3.fromHSV(0.52, 0.55, 1)
local UIListLayout2 = Instance.new("UIListLayout")
UIListLayout2.Padding = UDim.new(0, 6)
UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout2.Parent = ScrollingFrame2
local UIPadding2 = Instance.new("UIPadding")
UIPadding2.PaddingTop = UDim.new(0, 0)
UIPadding2.PaddingBottom = UDim.new(0, 8)
UIPadding2.PaddingLeft = UDim.new(0, 0)
UIPadding2.PaddingRight = UDim.new(0, 6)
UIPadding2.Parent = ScrollingFrame2
local TextButton8 = Instance.new("TextButton")
TextButton8.BackgroundTransparency = 1
TextButton8.Position = UDim2.fromOffset(4, 151)
TextButton8.Text = ""
TextButton8.ZIndex = 3
TextButton8.Size = UDim2.fromOffset(56, 73.5)
TextButton8.Parent = Frame36
local TextLabel14 = Instance.new("TextLabel")
TextLabel14.Font = Enum.Font.GothamBlack
TextLabel14.BackgroundTransparency = 1
TextLabel14.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel14.Text = "*"
TextLabel14.TextSize = 22
TextLabel14.TextXAlignment = Enum.TextXAlignment.Center
TextLabel14.Parent = TextButton8
TextLabel14.ZIndex = 4
TextLabel14.Size = UDim2.new(1, 0, 0, 26)
TextLabel14.Position = UDim2.fromOffset(0, 10)
local TextLabel15 = Instance.new("TextLabel")
TextLabel15.Font = Enum.Font.GothamBlack
TextLabel15.BackgroundTransparency = 1
TextLabel15.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel15.Text = "EVENTS"
TextLabel15.TextSize = 7
TextLabel15.TextXAlignment = Enum.TextXAlignment.Center
TextLabel15.Parent = TextButton8
TextLabel15.ZIndex = 4
TextLabel15.Size = UDim2.new(1, 0, 0, 10)
TextLabel15.Position = UDim2.fromOffset(0, 40)
local tween88 = TweenService:Create(TextLabel14, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextColor3 = Color3.fromRGB(246, 247, 255) })
tween88:Play()
end)
local tween89 = TweenService:Create(TextLabel14, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextColor3 = Color3.fromRGB(152, 156, 182) })
tween89:Play()
end)
TextButton8.MouseButton1Click:Connect(function()
    local tween90 = TweenService:Create(Frame37, TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(4, 154) })
    tween90:Play()
    ScrollingFrame.Visible = false
    TextLabel10.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel11.TextColor3 = Color3.fromRGB(96, 100, 126)
    ScrollingFrame2.Visible = false
    TextLabel12.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel13.TextColor3 = Color3.fromRGB(96, 100, 126)
    ScrollingFrame3.Visible = true
    TextLabel14.TextColor3 = Color3.fromRGB(7, 8, 14)
    TextLabel15.TextColor3 = Color3.fromRGB(7, 8, 14)
    ScrollingFrame3.Position = UDim2.fromOffset(84, 14)
    local tween91 = TweenService:Create(ScrollingFrame3, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(84, 0) })
    tween91:Play()
    ScrollingFrame4.Visible = false
    TextLabel16.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel17.TextColor3 = Color3.fromRGB(96, 100, 126)
end)
local ScrollingFrame3 = Instance.new("ScrollingFrame")
ScrollingFrame3.Visible = false
ScrollingFrame3.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame3.ScrollBarThickness = 3
ScrollingFrame3.BackgroundTransparency = 1
ScrollingFrame3.Position = UDim2.fromOffset(84, 0)
ScrollingFrame3.ScrollingDirection = Enum.ScrollingDirection.Y
ScrollingFrame3.CanvasSize = UDim2.new()
ScrollingFrame3.BorderSizePixel = 0
ScrollingFrame3.Size = UDim2.fromOffset(386, 302)
ScrollingFrame3.Parent = Frame35
ScrollingFrame3.ScrollBarImageColor3 = Color3.fromHSV(0.52, 0.55, 1)
local UIListLayout3 = Instance.new("UIListLayout")
UIListLayout3.Padding = UDim.new(0, 6)
UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout3.Parent = ScrollingFrame3
local UIPadding3 = Instance.new("UIPadding")
UIPadding3.PaddingTop = UDim.new(0, 0)
UIPadding3.PaddingBottom = UDim.new(0, 8)
UIPadding3.PaddingLeft = UDim.new(0, 0)
UIPadding3.PaddingRight = UDim.new(0, 6)
UIPadding3.Parent = ScrollingFrame3
local TextButton9 = Instance.new("TextButton")
TextButton9.BackgroundTransparency = 1
TextButton9.Position = UDim2.fromOffset(4, 224.5)
TextButton9.Text = ""
TextButton9.ZIndex = 3
TextButton9.Size = UDim2.fromOffset(56, 73.5)
TextButton9.Parent = Frame36
local TextLabel16 = Instance.new("TextLabel")
TextLabel16.Font = Enum.Font.GothamBlack
TextLabel16.BackgroundTransparency = 1
TextLabel16.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel16.Text = "*"
TextLabel16.TextSize = 22
TextLabel16.TextXAlignment = Enum.TextXAlignment.Center
TextLabel16.Parent = TextButton9
TextLabel16.ZIndex = 4
TextLabel16.Size = UDim2.new(1, 0, 0, 26)
TextLabel16.Position = UDim2.fromOffset(0, 10)
local TextLabel17 = Instance.new("TextLabel")
TextLabel17.Font = Enum.Font.GothamBlack
TextLabel17.BackgroundTransparency = 1
TextLabel17.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel17.Text = "SETTINGS"
TextLabel17.TextSize = 7
TextLabel17.TextXAlignment = Enum.TextXAlignment.Center
TextLabel17.Parent = TextButton9
TextLabel17.ZIndex = 4
TextLabel17.Size = UDim2.new(1, 0, 0, 10)
TextLabel17.Position = UDim2.fromOffset(0, 40)
local tween92 = TweenService:Create(TextLabel16, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextColor3 = Color3.fromRGB(246, 247, 255) })
tween92:Play()
end)
local tween93 = TweenService:Create(TextLabel16, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextColor3 = Color3.fromRGB(152, 156, 182) })
tween93:Play()
end)
TextButton9.MouseButton1Click:Connect(function()
    local tween94 = TweenService:Create(Frame37, TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(4, 227.5) })
    tween94:Play()
    ScrollingFrame.Visible = false
    TextLabel10.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel11.TextColor3 = Color3.fromRGB(96, 100, 126)
    ScrollingFrame2.Visible = false
    TextLabel12.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel13.TextColor3 = Color3.fromRGB(96, 100, 126)
    ScrollingFrame3.Visible = false
    TextLabel14.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel15.TextColor3 = Color3.fromRGB(96, 100, 126)
    ScrollingFrame4.Visible = true
    TextLabel16.TextColor3 = Color3.fromRGB(7, 8, 14)
    TextLabel17.TextColor3 = Color3.fromRGB(7, 8, 14)
    ScrollingFrame4.Position = UDim2.fromOffset(84, 14)
    local tween95 = TweenService:Create(ScrollingFrame4, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(84, 0) })
    tween95:Play()
end)
local ScrollingFrame4 = Instance.new("ScrollingFrame")
ScrollingFrame4.Visible = false
ScrollingFrame4.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame4.ScrollBarThickness = 3
ScrollingFrame4.BackgroundTransparency = 1
ScrollingFrame4.Position = UDim2.fromOffset(84, 0)
ScrollingFrame4.ScrollingDirection = Enum.ScrollingDirection.Y
ScrollingFrame4.CanvasSize = UDim2.new()
ScrollingFrame4.BorderSizePixel = 0
ScrollingFrame4.Size = UDim2.fromOffset(386, 302)
ScrollingFrame4.Parent = Frame35
ScrollingFrame4.ScrollBarImageColor3 = Color3.fromHSV(0.52, 0.55, 1)
local UIListLayout4 = Instance.new("UIListLayout")
UIListLayout4.Padding = UDim.new(0, 6)
UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout4.Parent = ScrollingFrame4
local UIPadding4 = Instance.new("UIPadding")
UIPadding4.PaddingTop = UDim.new(0, 0)
UIPadding4.PaddingBottom = UDim.new(0, 8)
UIPadding4.PaddingLeft = UDim.new(0, 0)
UIPadding4.PaddingRight = UDim.new(0, 6)
UIPadding4.Parent = ScrollingFrame4
local Frame38 = Instance.new("Frame")
Frame38.BackgroundTransparency = 0.1
Frame38.Position = UDim2.fromOffset(10, 310)
Frame38.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame38.BorderSizePixel = 0
Frame38.Size = UDim2.fromOffset(460, 26)
Frame38.Parent = Frame35
local UICorner38 = Instance.new("UICorner")
UICorner38.CornerRadius = UDim.new(0, 10)
UICorner38.Parent = Frame38
local UIStroke15 = Instance.new("UIStroke")
UIStroke15.Thickness = 1
UIStroke15.Transparency = 0.92
UIStroke15.Color = Color3.fromRGB(246, 247, 255)
UIStroke15.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke15.Parent = Frame38
local Frame39 = Instance.new("Frame")
Frame39.Position = UDim2.fromOffset(10, 9.5)
Frame39.BackgroundColor3 = Color3.fromRGB(96, 100, 126)
Frame39.BorderSizePixel = 0
Frame39.Size = UDim2.fromOffset(7, 7)
Frame39.Parent = Frame38
local UICorner39 = Instance.new("UICorner")
UICorner39.CornerRadius = UDim.new(0, 4)
UICorner39.Parent = Frame39
local TextLabel18 = Instance.new("TextLabel")
TextLabel18.Font = Enum.Font.GothamMedium
TextLabel18.BackgroundTransparency = 1
TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel18.Text = "ready"
TextLabel18.TextSize = 10
TextLabel18.TextXAlignment = Enum.TextXAlignment.Left
TextLabel18.Parent = Frame38
TextLabel18.TextTruncate = Enum.TextTruncate.AtEnd
TextLabel18.Size = UDim2.new(1, -96, 1, 0)
TextLabel18.Position = UDim2.fromOffset(24, 0)
local Frame40 = Instance.new("Frame")
Frame40.AnchorPoint = Vector2.new(0, 0.5)
Frame40.Position = UDim2.new(1, -70, 0.5, 0)
Frame40.BorderSizePixel = 0
Frame40.Size = UDim2.fromOffset(3, 4)
Frame40.Parent = Frame38
local UICorner40 = Instance.new("UICorner")
UICorner40.CornerRadius = UDim.new(0, 2)
UICorner40.Parent = Frame40
Frame40.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient9 = Instance.new("UIGradient")
UIGradient9.Rotation = 90
UIGradient9.Parent = Frame40
UIGradient9.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local tween26 = TweenService:Create(Frame40, TweenInfo.new(0.57000000000000006, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Size = UDim2.fromOffset(3, 13) })
tween26:Play()
local Frame41 = Instance.new("Frame")
Frame41.AnchorPoint = Vector2.new(0, 0.5)
Frame41.Position = UDim2.new(1, -63, 0.5, 0)
Frame41.BorderSizePixel = 0
Frame41.Size = UDim2.fromOffset(3, 4)
Frame41.Parent = Frame38
local UICorner41 = Instance.new("UICorner")
UICorner41.CornerRadius = UDim.new(0, 2)
UICorner41.Parent = Frame41
Frame41.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient10 = Instance.new("UIGradient")
UIGradient10.Rotation = 90
UIGradient10.Parent = Frame41
UIGradient10.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local tween27 = TweenService:Create(Frame41, TweenInfo.new(0.69, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Size = UDim2.fromOffset(3, 18) })
tween27:Play()
local Frame42 = Instance.new("Frame")
Frame42.AnchorPoint = Vector2.new(0, 0.5)
Frame42.Position = UDim2.new(1, -56, 0.5, 0)
Frame42.BorderSizePixel = 0
Frame42.Size = UDim2.fromOffset(3, 4)
Frame42.Parent = Frame38
local UICorner42 = Instance.new("UICorner")
UICorner42.CornerRadius = UDim.new(0, 2)
UICorner42.Parent = Frame42
Frame42.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient11 = Instance.new("UIGradient")
UIGradient11.Rotation = 90
UIGradient11.Parent = Frame42
UIGradient11.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local tween28 = TweenService:Create(Frame42, TweenInfo.new(0.81, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Size = UDim2.fromOffset(3, 11) })
tween28:Play()
local Frame43 = Instance.new("Frame")
Frame43.AnchorPoint = Vector2.new(0, 0.5)
Frame43.Position = UDim2.new(1, -49, 0.5, 0)
Frame43.BorderSizePixel = 0
Frame43.Size = UDim2.fromOffset(3, 4)
Frame43.Parent = Frame38
local UICorner43 = Instance.new("UICorner")
UICorner43.CornerRadius = UDim.new(0, 2)
UICorner43.Parent = Frame43
Frame43.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient12 = Instance.new("UIGradient")
UIGradient12.Rotation = 90
UIGradient12.Parent = Frame43
UIGradient12.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local tween29 = TweenService:Create(Frame43, TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Size = UDim2.fromOffset(3, 16) })
tween29:Play()
local Frame44 = Instance.new("Frame")
Frame44.AnchorPoint = Vector2.new(0, 0.5)
Frame44.Position = UDim2.new(1, -42, 0.5, 0)
Frame44.BorderSizePixel = 0
Frame44.Size = UDim2.fromOffset(3, 4)
Frame44.Parent = Frame38
local UICorner44 = Instance.new("UICorner")
UICorner44.CornerRadius = UDim.new(0, 2)
UICorner44.Parent = Frame44
Frame44.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient13 = Instance.new("UIGradient")
UIGradient13.Rotation = 90
UIGradient13.Parent = Frame44
UIGradient13.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local tween30 = TweenService:Create(Frame44, TweenInfo.new(0.57000000000000006, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Size = UDim2.fromOffset(3, 9) })
tween30:Play()
local Frame45 = Instance.new("Frame")
Frame45.AnchorPoint = Vector2.new(0, 0.5)
Frame45.Position = UDim2.new(1, -35, 0.5, 0)
Frame45.BorderSizePixel = 0
Frame45.Size = UDim2.fromOffset(3, 4)
Frame45.Parent = Frame38
local UICorner45 = Instance.new("UICorner")
UICorner45.CornerRadius = UDim.new(0, 2)
UICorner45.Parent = Frame45
Frame45.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient14 = Instance.new("UIGradient")
UIGradient14.Rotation = 90
UIGradient14.Parent = Frame45
UIGradient14.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local tween31 = TweenService:Create(Frame45, TweenInfo.new(0.69, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Size = UDim2.fromOffset(3, 14) })
tween31:Play()
local Frame46 = Instance.new("Frame")
Frame46.AnchorPoint = Vector2.new(0, 0.5)
Frame46.Position = UDim2.new(1, -28, 0.5, 0)
Frame46.BorderSizePixel = 0
Frame46.Size = UDim2.fromOffset(3, 4)
Frame46.Parent = Frame38
local UICorner46 = Instance.new("UICorner")
UICorner46.CornerRadius = UDim.new(0, 2)
UICorner46.Parent = Frame46
Frame46.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient15 = Instance.new("UIGradient")
UIGradient15.Rotation = 90
UIGradient15.Parent = Frame46
UIGradient15.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local tween32 = TweenService:Create(Frame46, TweenInfo.new(0.81, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Size = UDim2.fromOffset(3, 19) })
tween32:Play()
local Frame47 = Instance.new("Frame")
Frame47.AnchorPoint = Vector2.new(0, 0.5)
Frame47.Position = UDim2.new(1, -21, 0.5, 0)
Frame47.BorderSizePixel = 0
Frame47.Size = UDim2.fromOffset(3, 4)
Frame47.Parent = Frame38
local UICorner47 = Instance.new("UICorner")
UICorner47.CornerRadius = UDim.new(0, 2)
UICorner47.Parent = Frame47
Frame47.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient16 = Instance.new("UIGradient")
UIGradient16.Rotation = 90
UIGradient16.Parent = Frame47
UIGradient16.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local tween33 = TweenService:Create(Frame47, TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Size = UDim2.fromOffset(3, 12) })
tween33:Play()
local Frame48 = Instance.new("Frame")
Frame48.AnchorPoint = Vector2.new(0.5, 0)
Frame48.BackgroundTransparency = 1
Frame48.Position = UDim2.new(0.5, 0, 0, 14)
Frame48.Size = UDim2.fromOffset(260, 200)
Frame48.Parent = ScreenGui
local UIListLayout5 = Instance.new("UIListLayout")
UIListLayout5.Padding = UDim.new(0, 6)
UIListLayout5.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout5.Parent = Frame48
local Frame49 = Instance.new("Frame")
Frame49.BackgroundTransparency = 1
Frame49.Size = UDim2.new(1, 0, 0, 46)
Frame49.Parent = ScrollingFrame
local UIListLayout6 = Instance.new("UIListLayout")
UIListLayout6.FillDirection = Enum.FillDirection.Horizontal
UIListLayout6.Padding = UDim.new(0, 6)
UIListLayout6.Parent = Frame49
local Frame50 = Instance.new("Frame")
Frame50.BackgroundTransparency = 0.1
Frame50.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame50.BorderSizePixel = 0
Frame50.Size = UDim2.new(0.33333333333333331, -4, 1, 0)
Frame50.Parent = Frame49
local UICorner48 = Instance.new("UICorner")
UICorner48.CornerRadius = UDim.new(0, 12)
UICorner48.Parent = Frame50
local UIStroke16 = Instance.new("UIStroke")
UIStroke16.Thickness = 1
UIStroke16.Transparency = 0.92
UIStroke16.Color = Color3.fromRGB(246, 247, 255)
UIStroke16.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke16.Parent = Frame50
local TextLabel19 = Instance.new("TextLabel")
TextLabel19.Font = Enum.Font.GothamBlack
TextLabel19.BackgroundTransparency = 1
TextLabel19.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel19.Text = "DEV MSGS"
TextLabel19.TextSize = 8
TextLabel19.TextXAlignment = Enum.TextXAlignment.Center
TextLabel19.Parent = Frame50
TextLabel19.Size = UDim2.new(1, 0, 0, 10)
TextLabel19.Position = UDim2.fromOffset(0, 6)
local TextLabel20 = Instance.new("TextLabel")
TextLabel20.Font = Enum.Font.GothamBlack
TextLabel20.BackgroundTransparency = 1
TextLabel20.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel20.Text = "0"
TextLabel20.TextSize = 17
TextLabel20.TextXAlignment = Enum.TextXAlignment.Center
TextLabel20.Parent = Frame50
TextLabel20.Size = UDim2.new(1, 0, 0, 20)
TextLabel20.Position = UDim2.fromOffset(0, 20)
local Frame51 = Instance.new("Frame")
Frame51.BackgroundTransparency = 0.1
Frame51.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame51.BorderSizePixel = 0
Frame51.Size = UDim2.new(0.33333333333333331, -4, 1, 0)
Frame51.Parent = Frame49
local UICorner49 = Instance.new("UICorner")
UICorner49.CornerRadius = UDim.new(0, 12)
UICorner49.Parent = Frame51
local UIStroke17 = Instance.new("UIStroke")
UIStroke17.Thickness = 1
UIStroke17.Transparency = 0.92
UIStroke17.Color = Color3.fromRGB(246, 247, 255)
UIStroke17.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke17.Parent = Frame51
local TextLabel21 = Instance.new("TextLabel")
TextLabel21.Font = Enum.Font.GothamBlack
TextLabel21.BackgroundTransparency = 1
TextLabel21.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel21.Text = "SENT"
TextLabel21.TextSize = 8
TextLabel21.TextXAlignment = Enum.TextXAlignment.Center
TextLabel21.Parent = Frame51
TextLabel21.Size = UDim2.new(1, 0, 0, 10)
TextLabel21.Position = UDim2.fromOffset(0, 6)
local TextLabel22 = Instance.new("TextLabel")
TextLabel22.Font = Enum.Font.GothamBlack
TextLabel22.BackgroundTransparency = 1
TextLabel22.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel22.Text = "0"
TextLabel22.TextSize = 17
TextLabel22.TextXAlignment = Enum.TextXAlignment.Center
TextLabel22.Parent = Frame51
TextLabel22.Size = UDim2.new(1, 0, 0, 20)
TextLabel22.Position = UDim2.fromOffset(0, 20)
local Frame52 = Instance.new("Frame")
Frame52.BackgroundTransparency = 0.1
Frame52.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame52.BorderSizePixel = 0
Frame52.Size = UDim2.new(0.33333333333333331, -4, 1, 0)
Frame52.Parent = Frame49
local UICorner50 = Instance.new("UICorner")
UICorner50.CornerRadius = UDim.new(0, 12)
UICorner50.Parent = Frame52
local UIStroke18 = Instance.new("UIStroke")
UIStroke18.Thickness = 1
UIStroke18.Transparency = 0.92
UIStroke18.Color = Color3.fromRGB(246, 247, 255)
UIStroke18.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke18.Parent = Frame52
local TextLabel23 = Instance.new("TextLabel")
TextLabel23.Font = Enum.Font.GothamBlack
TextLabel23.BackgroundTransparency = 1
TextLabel23.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel23.Text = "MODE"
TextLabel23.TextSize = 8
TextLabel23.TextXAlignment = Enum.TextXAlignment.Center
TextLabel23.Parent = Frame52
TextLabel23.Size = UDim2.new(1, 0, 0, 10)
TextLabel23.Position = UDim2.fromOffset(0, 6)
local TextLabel24 = Instance.new("TextLabel")
TextLabel24.Font = Enum.Font.GothamBlack
TextLabel24.BackgroundTransparency = 1
TextLabel24.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel24.Text = "0"
TextLabel24.TextSize = 17
TextLabel24.TextXAlignment = Enum.TextXAlignment.Center
TextLabel24.Parent = Frame52
TextLabel24.Size = UDim2.new(1, 0, 0, 20)
TextLabel24.Position = UDim2.fromOffset(0, 20)
TextLabel24.TextColor3 = Color3.fromHSV(0.52, 0.55, 1)
local Frame53 = Instance.new("Frame")
Frame53.BackgroundTransparency = 1
Frame53.Size = UDim2.new(1, 0, 0, 20)
Frame53.Parent = ScrollingFrame
TextService:GetTextSize("RECENT CODES", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel25 = Instance.new("TextLabel")
TextLabel25.Font = Enum.Font.GothamBlack
TextLabel25.BackgroundTransparency = 1
TextLabel25.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel25.Text = "RECENT CODES"
TextLabel25.TextSize = 9
TextLabel25.TextXAlignment = Enum.TextXAlignment.Left
TextLabel25.Parent = Frame53
TextLabel25.Size = UDim2.fromOffset(61, 20)
TextLabel25.Position = UDim2.fromOffset(2, 0)
local Frame54 = Instance.new("Frame")
Frame54.Size = UDim2.new(1, -71, 0, 1)
Frame54.BorderSizePixel = 0
Frame54.Position = UDim2.fromOffset(71, 10)
Frame54.Parent = Frame53
Frame54.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient17 = Instance.new("UIGradient")
UIGradient17.Rotation = 0
UIGradient17.Parent = Frame54
UIGradient17.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient17.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local Frame55 = Instance.new("Frame")
Frame55.BackgroundTransparency = 0.1
Frame55.BorderSizePixel = 0
Frame55.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame55.AutomaticSize = Enum.AutomaticSize.Y
Frame55.Size = UDim2.new(1, 0, 0, 0)
Frame55.Parent = ScrollingFrame
local UICorner51 = Instance.new("UICorner")
UICorner51.CornerRadius = UDim.new(0, 12)
UICorner51.Parent = Frame55
local UIStroke19 = Instance.new("UIStroke")
UIStroke19.Thickness = 1
UIStroke19.Transparency = 0.92
UIStroke19.Color = Color3.fromRGB(246, 247, 255)
UIStroke19.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke19.Parent = Frame55
local UIPadding5 = Instance.new("UIPadding")
UIPadding5.PaddingTop = UDim.new(0, 9)
UIPadding5.PaddingBottom = UDim.new(0, 9)
UIPadding5.PaddingLeft = UDim.new(0, 12)
UIPadding5.PaddingRight = UDim.new(0, 10)
UIPadding5.Parent = Frame55
local UIListLayout7 = Instance.new("UIListLayout")
UIListLayout7.FillDirection = Enum.FillDirection.Horizontal
UIListLayout7.Padding = UDim.new(0, 5)
UIListLayout7.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout7.Wraps = true
UIListLayout7.Parent = Frame55
local TextLabel26 = Instance.new("TextLabel")
TextLabel26.Font = Enum.Font.GothamMedium
TextLabel26.BackgroundTransparency = 1
TextLabel26.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel26.Text = "no code yet - they will show up here"
TextLabel26.TextSize = 10
TextLabel26.TextXAlignment = Enum.TextXAlignment.Left
TextLabel26.Parent = Frame55
TextLabel26.Size = UDim2.fromOffset(240, 22)
local Frame56 = Instance.new("Frame")
Frame56.BackgroundTransparency = 1
Frame56.Size = UDim2.new(1, 0, 0, 20)
Frame56.Parent = ScrollingFrame
TextService:GetTextSize("SNIPER OPTIONS", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel27 = Instance.new("TextLabel")
TextLabel27.Font = Enum.Font.GothamBlack
TextLabel27.BackgroundTransparency = 1
TextLabel27.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel27.Text = "SNIPER OPTIONS"
TextLabel27.TextSize = 9
TextLabel27.TextXAlignment = Enum.TextXAlignment.Left
TextLabel27.Parent = Frame56
TextLabel27.Size = UDim2.fromOffset(65, 20)
TextLabel27.Position = UDim2.fromOffset(2, 0)
local Frame57 = Instance.new("Frame")
Frame57.Size = UDim2.new(1, -75, 0, 1)
Frame57.BorderSizePixel = 0
Frame57.Position = UDim2.fromOffset(75, 10)
Frame57.Parent = Frame56
Frame57.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient18 = Instance.new("UIGradient")
UIGradient18.Rotation = 0
UIGradient18.Parent = Frame57
UIGradient18.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient18.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local Frame58 = Instance.new("Frame")
Frame58.BackgroundTransparency = 0.1
Frame58.Size = UDim2.new(1, 0, 0, 46)
Frame58.BorderSizePixel = 0
Frame58.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame58.Parent = ScrollingFrame
local UICorner52 = Instance.new("UICorner")
UICorner52.CornerRadius = UDim.new(0, 12)
UICorner52.Parent = Frame58
local UIStroke20 = Instance.new("UIStroke")
UIStroke20.Thickness = 1
UIStroke20.Transparency = 0.92
UIStroke20.Color = Color3.fromRGB(246, 247, 255)
UIStroke20.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke20.Parent = Frame58
local Frame59 = Instance.new("Frame")
Frame59.Size = UDim2.new(0, 3, 1, -18)
Frame59.BorderSizePixel = 0
Frame59.Position = UDim2.fromOffset(0, 9)
Frame59.Parent = Frame58
local UICorner53 = Instance.new("UICorner")
UICorner53.CornerRadius = UDim.new(0, 2)
UICorner53.Parent = Frame59
Frame59.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient19 = Instance.new("UIGradient")
UIGradient19.Rotation = 90
UIGradient19.Parent = Frame59
UIGradient19.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel28 = Instance.new("TextLabel")
TextLabel28.Font = Enum.Font.GothamBold
TextLabel28.BackgroundTransparency = 1
TextLabel28.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel28.Text = "Auto Scan"
TextLabel28.TextSize = 12
TextLabel28.TextXAlignment = Enum.TextXAlignment.Left
TextLabel28.Parent = Frame58
TextLabel28.Size = UDim2.new(1, -72, 0, 18)
TextLabel28.Position = UDim2.fromOffset(14, 6)
local TextLabel29 = Instance.new("TextLabel")
TextLabel29.Font = Enum.Font.GothamMedium
TextLabel29.BackgroundTransparency = 1
TextLabel29.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel29.Text = "arms itself on a riddle / code cue"
TextLabel29.TextSize = 9
TextLabel29.TextXAlignment = Enum.TextXAlignment.Left
TextLabel29.Parent = Frame58
TextLabel29.Size = UDim2.new(1, -72, 0, 13)
TextLabel29.Position = UDim2.fromOffset(14, 25)
local Frame60 = Instance.new("Frame")
Frame60.AnchorPoint = Vector2.new(1, 0.5)
Frame60.Position = UDim2.new(1, -12, 0.5, 0)
Frame60.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame60.BorderSizePixel = 0
Frame60.Size = UDim2.fromOffset(40, 21)
Frame60.Parent = Frame58
local UICorner54 = Instance.new("UICorner")
UICorner54.CornerRadius = UDim.new(0, 11)
UICorner54.Parent = Frame60
local Frame61 = Instance.new("Frame")
Frame61.AnchorPoint = Vector2.new(0, 0.5)
Frame61.Position = UDim2.new(0, 3, 0.5, 0)
Frame61.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame61.BorderSizePixel = 0
Frame61.Size = UDim2.fromOffset(15, 15)
Frame61.Parent = Frame60
local UICorner55 = Instance.new("UICorner")
UICorner55.CornerRadius = UDim.new(0, 8)
UICorner55.Parent = Frame61
local UIStroke21 = Instance.new("UIStroke")
UIStroke21.Thickness = 3
UIStroke21.Transparency = 1
UIStroke21.Color = Color3.fromRGB(246, 247, 255)
UIStroke21.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke21.Parent = Frame61
local TextButton10 = Instance.new("TextButton")
TextButton10.BackgroundTransparency = 1
TextButton10.Text = ""
TextButton10.ZIndex = 5
TextButton10.Size = UDim2.fromScale(1, 1)
TextButton10.Parent = Frame58
local tween96 = TweenService:Create(UIStroke20, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.52, 0.55, 1), Transparency = 0.6 })
tween96:Play()
end)
local tween97 = TweenService:Create(UIStroke20, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween97:Play()
end)
TextButton10.MouseButton1Click:Connect(function()
    Frame59.BackgroundTransparency = 0
    UIStroke21.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween98 = TweenService:Create(Frame60, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1) })
    tween98:Play()
    local tween99 = TweenService:Create(Frame61, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(1, -18, 0.5, 0) })
    tween99:Play()
    local tween100 = TweenService:Create(UIStroke21, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.55 })
    tween100:Play()
    TextLabel18.Text = "Auto Scan ON"
    TextLabel18.TextColor3 = Color3.fromRGB(64, 232, 150)
    Frame39.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    local TextLabel108 = Instance.new("TextLabel")
    TextLabel108.Font = Enum.Font.GothamMedium
    TextLabel108.BackgroundTransparency = 1
    TextLabel108.TextColor3 = Color3.fromRGB(64, 232, 150)
    TextLabel108.Text = "23:00:29  Auto Scan ON"
    TextLabel108.TextSize = 10
    TextLabel108.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel108.Parent = ScrollingFrame5
    TextLabel108.LayoutOrder = -6
    TextLabel108.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel108.Size = UDim2.new(1, 0, 0, 13)
    task.delay(0.6, function(...)
    end)
end)
Frame59.BackgroundTransparency = 0.85
UIStroke21.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame60.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame61.Position = UDim2.new(0, 3, 0.5, 0)
UIStroke21.Transparency = 1
local Frame62 = Instance.new("Frame")
Frame62.BackgroundTransparency = 0.1
Frame62.Size = UDim2.new(1, 0, 0, 46)
Frame62.BorderSizePixel = 0
Frame62.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame62.Parent = ScrollingFrame
local UICorner56 = Instance.new("UICorner")
UICorner56.CornerRadius = UDim.new(0, 12)
UICorner56.Parent = Frame62
local UIStroke22 = Instance.new("UIStroke")
UIStroke22.Thickness = 1
UIStroke22.Transparency = 0.92
UIStroke22.Color = Color3.fromRGB(246, 247, 255)
UIStroke22.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke22.Parent = Frame62
local Frame63 = Instance.new("Frame")
Frame63.Size = UDim2.new(0, 3, 1, -18)
Frame63.BorderSizePixel = 0
Frame63.Position = UDim2.fromOffset(0, 9)
Frame63.Parent = Frame62
local UICorner57 = Instance.new("UICorner")
UICorner57.CornerRadius = UDim.new(0, 2)
UICorner57.Parent = Frame63
Frame63.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient20 = Instance.new("UIGradient")
UIGradient20.Rotation = 90
UIGradient20.Parent = Frame63
UIGradient20.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel30 = Instance.new("TextLabel")
TextLabel30.Font = Enum.Font.GothamBold
TextLabel30.BackgroundTransparency = 1
TextLabel30.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel30.Text = "Auto Submit"
TextLabel30.TextSize = 12
TextLabel30.TextXAlignment = Enum.TextXAlignment.Left
TextLabel30.Parent = Frame62
TextLabel30.Size = UDim2.new(1, -72, 0, 18)
TextLabel30.Position = UDim2.fromOffset(14, 6)
local TextLabel31 = Instance.new("TextLabel")
TextLabel31.Font = Enum.Font.GothamMedium
TextLabel31.BackgroundTransparency = 1
TextLabel31.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel31.Text = "press submit + fire the code remote"
TextLabel31.TextSize = 9
TextLabel31.TextXAlignment = Enum.TextXAlignment.Left
TextLabel31.Parent = Frame62
TextLabel31.Size = UDim2.new(1, -72, 0, 13)
TextLabel31.Position = UDim2.fromOffset(14, 25)
local Frame64 = Instance.new("Frame")
Frame64.AnchorPoint = Vector2.new(1, 0.5)
Frame64.Position = UDim2.new(1, -12, 0.5, 0)
Frame64.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame64.BorderSizePixel = 0
Frame64.Size = UDim2.fromOffset(40, 21)
Frame64.Parent = Frame62
local UICorner58 = Instance.new("UICorner")
UICorner58.CornerRadius = UDim.new(0, 11)
UICorner58.Parent = Frame64
local Frame65 = Instance.new("Frame")
Frame65.AnchorPoint = Vector2.new(0, 0.5)
Frame65.Position = UDim2.new(0, 3, 0.5, 0)
Frame65.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame65.BorderSizePixel = 0
Frame65.Size = UDim2.fromOffset(15, 15)
Frame65.Parent = Frame64
local UICorner59 = Instance.new("UICorner")
UICorner59.CornerRadius = UDim.new(0, 8)
UICorner59.Parent = Frame65
local UIStroke23 = Instance.new("UIStroke")
UIStroke23.Thickness = 3
UIStroke23.Transparency = 1
UIStroke23.Color = Color3.fromRGB(246, 247, 255)
UIStroke23.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke23.Parent = Frame65
local TextButton11 = Instance.new("TextButton")
TextButton11.BackgroundTransparency = 1
TextButton11.Text = ""
TextButton11.ZIndex = 5
TextButton11.Size = UDim2.fromScale(1, 1)
TextButton11.Parent = Frame62
local tween101 = TweenService:Create(UIStroke22, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.52, 0.55, 1), Transparency = 0.6 })
tween101:Play()
end)
local tween102 = TweenService:Create(UIStroke22, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween102:Play()
end)
TextButton11.MouseButton1Click:Connect(function()
    Frame63.BackgroundTransparency = 0.85
    UIStroke23.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween103 = TweenService:Create(Frame64, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween103:Play()
    local tween104 = TweenService:Create(Frame65, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween104:Play()
    local tween105 = TweenService:Create(UIStroke23, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween105:Play()
    TextLabel18.Text = "Auto Submit OFF"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel109 = Instance.new("TextLabel")
    TextLabel109.Font = Enum.Font.GothamMedium
    TextLabel109.BackgroundTransparency = 1
    TextLabel109.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel109.Text = "23:00:29  Auto Submit OFF"
    TextLabel109.TextSize = 10
    TextLabel109.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel109.Parent = ScrollingFrame5
    TextLabel109.LayoutOrder = -7
    TextLabel109.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel109.Size = UDim2.new(1, 0, 0, 13)
end)
Frame63.BackgroundTransparency = 0
UIStroke23.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame64.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
Frame65.Position = UDim2.new(1, -18, 0.5, 0)
UIStroke23.Transparency = 0.55
local Frame66 = Instance.new("Frame")
Frame66.BackgroundTransparency = 0.1
Frame66.Size = UDim2.new(1, 0, 0, 46)
Frame66.BorderSizePixel = 0
Frame66.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame66.Parent = ScrollingFrame
local UICorner60 = Instance.new("UICorner")
UICorner60.CornerRadius = UDim.new(0, 12)
UICorner60.Parent = Frame66
local UIStroke24 = Instance.new("UIStroke")
UIStroke24.Thickness = 1
UIStroke24.Transparency = 0.92
UIStroke24.Color = Color3.fromRGB(246, 247, 255)
UIStroke24.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke24.Parent = Frame66
local Frame67 = Instance.new("Frame")
Frame67.Size = UDim2.new(0, 3, 1, -18)
Frame67.BorderSizePixel = 0
Frame67.Position = UDim2.fromOffset(0, 9)
Frame67.Parent = Frame66
local UICorner61 = Instance.new("UICorner")
UICorner61.CornerRadius = UDim.new(0, 2)
UICorner61.Parent = Frame67
Frame67.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient21 = Instance.new("UIGradient")
UIGradient21.Rotation = 90
UIGradient21.Parent = Frame67
UIGradient21.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel32 = Instance.new("TextLabel")
TextLabel32.Font = Enum.Font.GothamBold
TextLabel32.BackgroundTransparency = 1
TextLabel32.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel32.Text = "Retype Words"
TextLabel32.TextSize = 12
TextLabel32.TextXAlignment = Enum.TextXAlignment.Left
TextLabel32.Parent = Frame66
TextLabel32.Size = UDim2.new(1, -72, 0, 18)
TextLabel32.Position = UDim2.fromOffset(14, 6)
local TextLabel33 = Instance.new("TextLabel")
TextLabel33.Font = Enum.Font.GothamMedium
TextLabel33.BackgroundTransparency = 1
TextLabel33.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel33.Text = "stack words until scan is turned off"
TextLabel33.TextSize = 9
TextLabel33.TextXAlignment = Enum.TextXAlignment.Left
TextLabel33.Parent = Frame66
TextLabel33.Size = UDim2.new(1, -72, 0, 13)
TextLabel33.Position = UDim2.fromOffset(14, 25)
local Frame68 = Instance.new("Frame")
Frame68.AnchorPoint = Vector2.new(1, 0.5)
Frame68.Position = UDim2.new(1, -12, 0.5, 0)
Frame68.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame68.BorderSizePixel = 0
Frame68.Size = UDim2.fromOffset(40, 21)
Frame68.Parent = Frame66
local UICorner62 = Instance.new("UICorner")
UICorner62.CornerRadius = UDim.new(0, 11)
UICorner62.Parent = Frame68
local Frame69 = Instance.new("Frame")
Frame69.AnchorPoint = Vector2.new(0, 0.5)
Frame69.Position = UDim2.new(0, 3, 0.5, 0)
Frame69.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame69.BorderSizePixel = 0
Frame69.Size = UDim2.fromOffset(15, 15)
Frame69.Parent = Frame68
local UICorner63 = Instance.new("UICorner")
UICorner63.CornerRadius = UDim.new(0, 8)
UICorner63.Parent = Frame69
local UIStroke25 = Instance.new("UIStroke")
UIStroke25.Thickness = 3
UIStroke25.Transparency = 1
UIStroke25.Color = Color3.fromRGB(246, 247, 255)
UIStroke25.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke25.Parent = Frame69
local TextButton12 = Instance.new("TextButton")
TextButton12.BackgroundTransparency = 1
TextButton12.Text = ""
TextButton12.ZIndex = 5
TextButton12.Size = UDim2.fromScale(1, 1)
TextButton12.Parent = Frame66
local tween106 = TweenService:Create(UIStroke24, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.52, 0.55, 1), Transparency = 0.6 })
tween106:Play()
end)
local tween107 = TweenService:Create(UIStroke24, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween107:Play()
end)
TextButton12.MouseButton1Click:Connect(function()
    Frame67.BackgroundTransparency = 0.85
    UIStroke25.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween108 = TweenService:Create(Frame68, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween108:Play()
    local tween109 = TweenService:Create(Frame69, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween109:Play()
    local tween110 = TweenService:Create(UIStroke25, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween110:Play()
    TextLabel7.Text = "-"
    TextLabel7.TextColor3 = Color3.fromRGB(96, 100, 126)
    TextLabel9.Text = "listening..."
    tween21:Pause()
    Frame26.Visible = false
    TextLabel18.Text = "Retype Words OFF"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel110 = Instance.new("TextLabel")
    TextLabel110.Font = Enum.Font.GothamMedium
    TextLabel110.BackgroundTransparency = 1
    TextLabel110.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel110.Text = "23:00:29  Retype Words OFF"
    TextLabel110.TextSize = 10
    TextLabel110.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel110.Parent = ScrollingFrame5
    TextLabel110.LayoutOrder = -8
    TextLabel110.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel110.Size = UDim2.new(1, 0, 0, 13)
end)
Frame67.BackgroundTransparency = 0
UIStroke25.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame68.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
Frame69.Position = UDim2.new(1, -18, 0.5, 0)
UIStroke25.Transparency = 0.55
local Frame70 = Instance.new("Frame")
Frame70.BackgroundTransparency = 0.1
Frame70.Size = UDim2.new(1, 0, 0, 46)
Frame70.BorderSizePixel = 0
Frame70.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame70.Parent = ScrollingFrame
local UICorner64 = Instance.new("UICorner")
UICorner64.CornerRadius = UDim.new(0, 12)
UICorner64.Parent = Frame70
local UIStroke26 = Instance.new("UIStroke")
UIStroke26.Thickness = 1
UIStroke26.Transparency = 0.92
UIStroke26.Color = Color3.fromRGB(246, 247, 255)
UIStroke26.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke26.Parent = Frame70
local Frame71 = Instance.new("Frame")
Frame71.Size = UDim2.new(0, 3, 1, -18)
Frame71.BorderSizePixel = 0
Frame71.Position = UDim2.fromOffset(0, 9)
Frame71.Parent = Frame70
local UICorner65 = Instance.new("UICorner")
UICorner65.CornerRadius = UDim.new(0, 2)
UICorner65.Parent = Frame71
Frame71.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient22 = Instance.new("UIGradient")
UIGradient22.Rotation = 90
UIGradient22.Parent = Frame71
UIGradient22.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel34 = Instance.new("TextLabel")
TextLabel34.Font = Enum.Font.GothamBold
TextLabel34.BackgroundTransparency = 1
TextLabel34.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel34.Text = "AI Math Riddle"
TextLabel34.TextSize = 12
TextLabel34.TextXAlignment = Enum.TextXAlignment.Left
TextLabel34.Parent = Frame70
TextLabel34.Size = UDim2.new(1, -72, 0, 18)
TextLabel34.Position = UDim2.fromOffset(14, 6)
local TextLabel35 = Instance.new("TextLabel")
TextLabel35.Font = Enum.Font.GothamMedium
TextLabel35.BackgroundTransparency = 1
TextLabel35.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel35.Text = "add your API key in Settings"
TextLabel35.TextSize = 9
TextLabel35.TextXAlignment = Enum.TextXAlignment.Left
TextLabel35.Parent = Frame70
TextLabel35.Size = UDim2.new(1, -72, 0, 13)
TextLabel35.Position = UDim2.fromOffset(14, 25)
local Frame72 = Instance.new("Frame")
Frame72.AnchorPoint = Vector2.new(1, 0.5)
Frame72.Position = UDim2.new(1, -12, 0.5, 0)
Frame72.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame72.BorderSizePixel = 0
Frame72.Size = UDim2.fromOffset(40, 21)
Frame72.Parent = Frame70
local UICorner66 = Instance.new("UICorner")
UICorner66.CornerRadius = UDim.new(0, 11)
UICorner66.Parent = Frame72
local Frame73 = Instance.new("Frame")
Frame73.AnchorPoint = Vector2.new(0, 0.5)
Frame73.Position = UDim2.new(0, 3, 0.5, 0)
Frame73.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame73.BorderSizePixel = 0
Frame73.Size = UDim2.fromOffset(15, 15)
Frame73.Parent = Frame72
local UICorner67 = Instance.new("UICorner")
UICorner67.CornerRadius = UDim.new(0, 8)
UICorner67.Parent = Frame73
local UIStroke27 = Instance.new("UIStroke")
UIStroke27.Thickness = 3
UIStroke27.Transparency = 1
UIStroke27.Color = Color3.fromRGB(246, 247, 255)
UIStroke27.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke27.Parent = Frame73
local TextButton13 = Instance.new("TextButton")
TextButton13.BackgroundTransparency = 1
TextButton13.Text = ""
TextButton13.ZIndex = 5
TextButton13.Size = UDim2.fromScale(1, 1)
TextButton13.Parent = Frame70
local tween111 = TweenService:Create(UIStroke26, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.52, 0.55, 1), Transparency = 0.6 })
tween111:Play()
end)
local tween112 = TweenService:Create(UIStroke26, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween112:Play()
end)
TextButton13.MouseButton1Click:Connect(function()
    Frame71.BackgroundTransparency = 0.85
    UIStroke27.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween113 = TweenService:Create(Frame72, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween113:Play()
    local tween114 = TweenService:Create(Frame73, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween114:Play()
    local tween115 = TweenService:Create(UIStroke27, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween115:Play()
    TextLabel18.Text = "AI Math Riddle OFF"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel111 = Instance.new("TextLabel")
    TextLabel111.Font = Enum.Font.GothamMedium
    TextLabel111.BackgroundTransparency = 1
    TextLabel111.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel111.Text = "23:00:29  AI Math Riddle OFF"
    TextLabel111.TextSize = 10
    TextLabel111.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel111.Parent = ScrollingFrame5
    TextLabel111.LayoutOrder = -9
    TextLabel111.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel111.Size = UDim2.new(1, 0, 0, 13)
end)
Frame71.BackgroundTransparency = 0
UIStroke27.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame72.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
Frame73.Position = UDim2.new(1, -18, 0.5, 0)
UIStroke27.Transparency = 0.55
local Frame74 = Instance.new("Frame")
Frame74.BackgroundTransparency = 0.1
Frame74.Size = UDim2.new(1, 0, 0, 46)
Frame74.BorderSizePixel = 0
Frame74.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame74.Parent = ScrollingFrame
local UICorner68 = Instance.new("UICorner")
UICorner68.CornerRadius = UDim.new(0, 12)
UICorner68.Parent = Frame74
local UIStroke28 = Instance.new("UIStroke")
UIStroke28.Thickness = 1
UIStroke28.Transparency = 0.92
UIStroke28.Color = Color3.fromRGB(246, 247, 255)
UIStroke28.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke28.Parent = Frame74
local Frame75 = Instance.new("Frame")
Frame75.Size = UDim2.new(0, 3, 1, -18)
Frame75.BorderSizePixel = 0
Frame75.Position = UDim2.fromOffset(0, 9)
Frame75.Parent = Frame74
local UICorner69 = Instance.new("UICorner")
UICorner69.CornerRadius = UDim.new(0, 2)
UICorner69.Parent = Frame75
Frame75.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient23 = Instance.new("UIGradient")
UIGradient23.Rotation = 90
UIGradient23.Parent = Frame75
UIGradient23.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel36 = Instance.new("TextLabel")
TextLabel36.Font = Enum.Font.GothamBold
TextLabel36.BackgroundTransparency = 1
TextLabel36.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel36.Text = "Every Word"
TextLabel36.TextSize = 12
TextLabel36.TextXAlignment = Enum.TextXAlignment.Left
TextLabel36.Parent = Frame74
TextLabel36.Size = UDim2.new(1, -72, 0, 18)
TextLabel36.Position = UDim2.fromOffset(14, 6)
local TextLabel37 = Instance.new("TextLabel")
TextLabel37.Font = Enum.Font.GothamMedium
TextLabel37.BackgroundTransparency = 1
TextLabel37.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel37.Text = "OFF = collect N words then submit"
TextLabel37.TextSize = 9
TextLabel37.TextXAlignment = Enum.TextXAlignment.Left
TextLabel37.Parent = Frame74
TextLabel37.Size = UDim2.new(1, -72, 0, 13)
TextLabel37.Position = UDim2.fromOffset(14, 25)
local Frame76 = Instance.new("Frame")
Frame76.AnchorPoint = Vector2.new(1, 0.5)
Frame76.Position = UDim2.new(1, -12, 0.5, 0)
Frame76.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame76.BorderSizePixel = 0
Frame76.Size = UDim2.fromOffset(40, 21)
Frame76.Parent = Frame74
local UICorner70 = Instance.new("UICorner")
UICorner70.CornerRadius = UDim.new(0, 11)
UICorner70.Parent = Frame76
local Frame77 = Instance.new("Frame")
Frame77.AnchorPoint = Vector2.new(0, 0.5)
Frame77.Position = UDim2.new(0, 3, 0.5, 0)
Frame77.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame77.BorderSizePixel = 0
Frame77.Size = UDim2.fromOffset(15, 15)
Frame77.Parent = Frame76
local UICorner71 = Instance.new("UICorner")
UICorner71.CornerRadius = UDim.new(0, 8)
UICorner71.Parent = Frame77
local UIStroke29 = Instance.new("UIStroke")
UIStroke29.Thickness = 3
UIStroke29.Transparency = 1
UIStroke29.Color = Color3.fromRGB(246, 247, 255)
UIStroke29.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke29.Parent = Frame77
local TextButton14 = Instance.new("TextButton")
TextButton14.BackgroundTransparency = 1
TextButton14.Text = ""
TextButton14.ZIndex = 5
TextButton14.Size = UDim2.fromScale(1, 1)
TextButton14.Parent = Frame74
local tween116 = TweenService:Create(UIStroke28, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.52, 0.55, 1), Transparency = 0.6 })
tween116:Play()
end)
local tween117 = TweenService:Create(UIStroke28, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween117:Play()
end)
TextButton14.MouseButton1Click:Connect(function()
    Frame75.BackgroundTransparency = 0.85
    UIStroke29.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween118 = TweenService:Create(Frame76, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween118:Play()
    local tween119 = TweenService:Create(Frame77, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween119:Play()
    local tween120 = TweenService:Create(UIStroke29, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween120:Play()
    TextLabel39.Text = "2"
    TextLabel18.Text = "Every Word OFF"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel112 = Instance.new("TextLabel")
    TextLabel112.Font = Enum.Font.GothamMedium
    TextLabel112.BackgroundTransparency = 1
    TextLabel112.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel112.Text = "23:00:29  Every Word OFF"
    TextLabel112.TextSize = 10
    TextLabel112.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel112.Parent = ScrollingFrame5
    TextLabel112.LayoutOrder = -10
    TextLabel112.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel112.Size = UDim2.new(1, 0, 0, 13)
end)
Frame75.BackgroundTransparency = 0
UIStroke29.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame76.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
Frame77.Position = UDim2.new(1, -18, 0.5, 0)
UIStroke29.Transparency = 0.55
local Frame78 = Instance.new("Frame")
Frame78.BackgroundTransparency = 0.1
Frame78.Size = UDim2.new(1, 0, 0, 36)
Frame78.BorderSizePixel = 0
Frame78.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame78.Parent = ScrollingFrame
local UICorner72 = Instance.new("UICorner")
UICorner72.CornerRadius = UDim.new(0, 12)
UICorner72.Parent = Frame78
local UIStroke30 = Instance.new("UIStroke")
UIStroke30.Thickness = 1
UIStroke30.Transparency = 0.92
UIStroke30.Color = Color3.fromRGB(246, 247, 255)
UIStroke30.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke30.Parent = Frame78
local Frame79 = Instance.new("Frame")
Frame79.Size = UDim2.new(0, 3, 1, -18)
Frame79.BorderSizePixel = 0
Frame79.Position = UDim2.fromOffset(0, 9)
Frame79.Parent = Frame78
local UICorner73 = Instance.new("UICorner")
UICorner73.CornerRadius = UDim.new(0, 2)
UICorner73.Parent = Frame79
Frame79.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient24 = Instance.new("UIGradient")
UIGradient24.Rotation = 90
UIGradient24.Parent = Frame79
UIGradient24.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel38 = Instance.new("TextLabel")
TextLabel38.Font = Enum.Font.GothamBold
TextLabel38.BackgroundTransparency = 1
TextLabel38.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel38.Text = "Submit after (words)"
TextLabel38.TextSize = 11
TextLabel38.TextXAlignment = Enum.TextXAlignment.Left
TextLabel38.Parent = Frame78
TextLabel38.Size = UDim2.new(1, -120, 1, 0)
TextLabel38.Position = UDim2.fromOffset(14, 0)
local TextButton15 = Instance.new("TextButton")
TextButton15.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton15.Font = Enum.Font.GothamBlack
TextButton15.BorderSizePixel = 0
TextButton15.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton15.Text = "+"
TextButton15.TextSize = 10
TextButton15.AutoButtonColor = false
TextButton15.Parent = Frame78
TextButton15.AnchorPoint = Vector2.new(1, 0.5)
TextButton15.Position = UDim2.new(1, -10, 0.5, 0)
TextButton15.TextSize = 14
TextButton15.Size = UDim2.fromOffset(26, 22)
local UICorner74 = Instance.new("UICorner")
UICorner74.CornerRadius = UDim.new(0, 10)
UICorner74.Parent = TextButton15
local UIStroke31 = Instance.new("UIStroke")
UIStroke31.Thickness = 1
UIStroke31.Transparency = 0.9
UIStroke31.Color = Color3.fromRGB(246, 247, 255)
UIStroke31.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke31.Parent = TextButton15
local UIScale7 = TextButton15:FindFirstChildOfClass("UIScale")
local tween121 = TweenService:Create(UIScale7, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween121:Play()
end)
local tween122 = TweenService:Create(UIScale7, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween122:Play()
end)
TextButton15.MouseButton1Down:Connect(function(x6, y6)
    local tween123 = TweenService:Create(UIScale7, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween123:Play()
end)
local tween124 = TweenService:Create(UIScale7, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween124:Play()
end)
TextButton15.MouseButton1Click:Connect(function()
    local Frame260 = Instance.new("Frame")
    Frame260.BackgroundTransparency = 0.7
    Frame260.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame260.ZIndex = 20
    Frame260.BorderSizePixel = 0
    Frame260.Size = UDim2.fromScale(1, 1)
    Frame260.Parent = TextButton15
    local UICorner269 = Instance.new("UICorner")
    UICorner269.CornerRadius = UDim.new(0, 10)
    UICorner269.Parent = Frame260
    local tween125 = TweenService:Create(Frame260, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween125:Play()
    task.delay(0.38, function(...)
    end)
end)
local TextButton16 = Instance.new("TextButton")
TextButton16.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton16.Font = Enum.Font.GothamBlack
TextButton16.BorderSizePixel = 0
TextButton16.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton16.Text = "-"
TextButton16.TextSize = 10
TextButton16.AutoButtonColor = false
TextButton16.Parent = Frame78
TextButton16.AnchorPoint = Vector2.new(1, 0.5)
TextButton16.Position = UDim2.new(1, -76, 0.5, 0)
TextButton16.TextSize = 14
TextButton16.Size = UDim2.fromOffset(26, 22)
local UICorner75 = Instance.new("UICorner")
UICorner75.CornerRadius = UDim.new(0, 10)
UICorner75.Parent = TextButton16
local UIStroke32 = Instance.new("UIStroke")
UIStroke32.Thickness = 1
UIStroke32.Transparency = 0.9
UIStroke32.Color = Color3.fromRGB(246, 247, 255)
UIStroke32.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke32.Parent = TextButton16
local UIScale8 = TextButton16:FindFirstChildOfClass("UIScale")
local tween126 = TweenService:Create(UIScale8, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween126:Play()
end)
local tween127 = TweenService:Create(UIScale8, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween127:Play()
end)
TextButton16.MouseButton1Down:Connect(function(x7, y7)
    local tween128 = TweenService:Create(UIScale8, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween128:Play()
end)
local tween129 = TweenService:Create(UIScale8, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween129:Play()
end)
TextButton16.MouseButton1Click:Connect(function()
    local Frame261 = Instance.new("Frame")
    Frame261.BackgroundTransparency = 0.7
    Frame261.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame261.ZIndex = 20
    Frame261.BorderSizePixel = 0
    Frame261.Size = UDim2.fromScale(1, 1)
    Frame261.Parent = TextButton16
    local UICorner270 = Instance.new("UICorner")
    UICorner270.CornerRadius = UDim.new(0, 10)
    UICorner270.Parent = Frame261
    local tween130 = TweenService:Create(Frame261, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween130:Play()
    task.delay(0.38, function(...)
    end)
end)
local TextLabel39 = Instance.new("TextLabel")
TextLabel39.Font = Enum.Font.GothamBlack
TextLabel39.BackgroundTransparency = 1
TextLabel39.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel39.Text = ""
TextLabel39.TextSize = 11
TextLabel39.TextXAlignment = Enum.TextXAlignment.Center
TextLabel39.Parent = Frame78
TextLabel39.AnchorPoint = Vector2.new(1, 0.5)
TextLabel39.Size = UDim2.fromOffset(36, 22)
TextLabel39.Position = UDim2.new(1, -38, 0.5, 0)
TextLabel39.Text = "2"
TextButton15.MouseButton1Click:Connect(function()
    TextLabel7.Text = "-"
    TextLabel7.TextColor3 = Color3.fromRGB(96, 100, 126)
    TextLabel9.Text = "listening..."
    tween21:Pause()
    Frame26.Visible = false
    TextLabel39.Text = "3"
end)
TextButton16.MouseButton1Click:Connect(function()
    TextLabel7.Text = "-"
    TextLabel7.TextColor3 = Color3.fromRGB(96, 100, 126)
    TextLabel9.Text = "listening..."
    tween21:Pause()
    Frame26.Visible = false
    TextLabel39.Text = "2"
end)
local Frame80 = Instance.new("Frame")
Frame80.BackgroundTransparency = 0.1
Frame80.Size = UDim2.new(1, 0, 0, 36)
Frame80.BorderSizePixel = 0
Frame80.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame80.Parent = ScrollingFrame
local UICorner76 = Instance.new("UICorner")
UICorner76.CornerRadius = UDim.new(0, 12)
UICorner76.Parent = Frame80
local UIStroke33 = Instance.new("UIStroke")
UIStroke33.Thickness = 1
UIStroke33.Transparency = 0.92
UIStroke33.Color = Color3.fromRGB(246, 247, 255)
UIStroke33.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke33.Parent = Frame80
local Frame81 = Instance.new("Frame")
Frame81.Size = UDim2.new(0, 3, 1, -18)
Frame81.BorderSizePixel = 0
Frame81.Position = UDim2.fromOffset(0, 9)
Frame81.Parent = Frame80
local UICorner77 = Instance.new("UICorner")
UICorner77.CornerRadius = UDim.new(0, 2)
UICorner77.Parent = Frame81
Frame81.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient25 = Instance.new("UIGradient")
UIGradient25.Rotation = 90
UIGradient25.Parent = Frame81
UIGradient25.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel40 = Instance.new("TextLabel")
TextLabel40.Font = Enum.Font.GothamBold
TextLabel40.BackgroundTransparency = 1
TextLabel40.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel40.Text = "Sends per code"
TextLabel40.TextSize = 11
TextLabel40.TextXAlignment = Enum.TextXAlignment.Left
TextLabel40.Parent = Frame80
TextLabel40.Size = UDim2.new(1, -120, 1, 0)
TextLabel40.Position = UDim2.fromOffset(14, 0)
local TextButton17 = Instance.new("TextButton")
TextButton17.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton17.Font = Enum.Font.GothamBlack
TextButton17.BorderSizePixel = 0
TextButton17.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton17.Text = "+"
TextButton17.TextSize = 10
TextButton17.AutoButtonColor = false
TextButton17.Parent = Frame80
TextButton17.AnchorPoint = Vector2.new(1, 0.5)
TextButton17.Position = UDim2.new(1, -10, 0.5, 0)
TextButton17.TextSize = 14
TextButton17.Size = UDim2.fromOffset(26, 22)
local UICorner78 = Instance.new("UICorner")
UICorner78.CornerRadius = UDim.new(0, 10)
UICorner78.Parent = TextButton17
local UIStroke34 = Instance.new("UIStroke")
UIStroke34.Thickness = 1
UIStroke34.Transparency = 0.9
UIStroke34.Color = Color3.fromRGB(246, 247, 255)
UIStroke34.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke34.Parent = TextButton17
local UIScale9 = TextButton17:FindFirstChildOfClass("UIScale")
local tween131 = TweenService:Create(UIScale9, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween131:Play()
end)
local tween132 = TweenService:Create(UIScale9, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween132:Play()
end)
TextButton17.MouseButton1Down:Connect(function(x8, y8)
    local tween133 = TweenService:Create(UIScale9, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween133:Play()
end)
local tween134 = TweenService:Create(UIScale9, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween134:Play()
end)
TextButton17.MouseButton1Click:Connect(function()
    local Frame262 = Instance.new("Frame")
    Frame262.BackgroundTransparency = 0.7
    Frame262.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame262.ZIndex = 20
    Frame262.BorderSizePixel = 0
    Frame262.Size = UDim2.fromScale(1, 1)
    Frame262.Parent = TextButton17
    local UICorner271 = Instance.new("UICorner")
    UICorner271.CornerRadius = UDim.new(0, 10)
    UICorner271.Parent = Frame262
    local tween135 = TweenService:Create(Frame262, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween135:Play()
    task.delay(0.38, function(...)
    end)
end)
local TextButton18 = Instance.new("TextButton")
TextButton18.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton18.Font = Enum.Font.GothamBlack
TextButton18.BorderSizePixel = 0
TextButton18.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton18.Text = "-"
TextButton18.TextSize = 10
TextButton18.AutoButtonColor = false
TextButton18.Parent = Frame80
TextButton18.AnchorPoint = Vector2.new(1, 0.5)
TextButton18.Position = UDim2.new(1, -76, 0.5, 0)
TextButton18.TextSize = 14
TextButton18.Size = UDim2.fromOffset(26, 22)
local UICorner79 = Instance.new("UICorner")
UICorner79.CornerRadius = UDim.new(0, 10)
UICorner79.Parent = TextButton18
local UIStroke35 = Instance.new("UIStroke")
UIStroke35.Thickness = 1
UIStroke35.Transparency = 0.9
UIStroke35.Color = Color3.fromRGB(246, 247, 255)
UIStroke35.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke35.Parent = TextButton18
local UIScale10 = TextButton18:FindFirstChildOfClass("UIScale")
local tween136 = TweenService:Create(UIScale10, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween136:Play()
end)
local tween137 = TweenService:Create(UIScale10, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween137:Play()
end)
TextButton18.MouseButton1Down:Connect(function(x9, y9)
    local tween138 = TweenService:Create(UIScale10, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween138:Play()
end)
local tween139 = TweenService:Create(UIScale10, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween139:Play()
end)
TextButton18.MouseButton1Click:Connect(function()
    local Frame263 = Instance.new("Frame")
    Frame263.BackgroundTransparency = 0.7
    Frame263.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame263.ZIndex = 20
    Frame263.BorderSizePixel = 0
    Frame263.Size = UDim2.fromScale(1, 1)
    Frame263.Parent = TextButton18
    local UICorner272 = Instance.new("UICorner")
    UICorner272.CornerRadius = UDim.new(0, 10)
    UICorner272.Parent = Frame263
    local tween140 = TweenService:Create(Frame263, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween140:Play()
    task.delay(0.38, function(...)
    end)
end)
local TextLabel41 = Instance.new("TextLabel")
TextLabel41.Font = Enum.Font.GothamBlack
TextLabel41.BackgroundTransparency = 1
TextLabel41.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel41.Text = ""
TextLabel41.TextSize = 11
TextLabel41.TextXAlignment = Enum.TextXAlignment.Center
TextLabel41.Parent = Frame80
TextLabel41.AnchorPoint = Vector2.new(1, 0.5)
TextLabel41.Size = UDim2.fromOffset(36, 22)
TextLabel41.Position = UDim2.new(1, -38, 0.5, 0)
TextLabel41.Text = "x2"
TextButton17.MouseButton1Click:Connect(function()
    TextLabel41.Text = "x3"
end)
TextButton18.MouseButton1Click:Connect(function()
    TextLabel41.Text = "x2"
end)
local Frame82 = Instance.new("Frame")
Frame82.BackgroundTransparency = 1
Frame82.Size = UDim2.new(1, 0, 0, 20)
Frame82.Parent = ScrollingFrame
TextService:GetTextSize("TEST", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel42 = Instance.new("TextLabel")
TextLabel42.Font = Enum.Font.GothamBlack
TextLabel42.BackgroundTransparency = 1
TextLabel42.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel42.Text = "TEST"
TextLabel42.TextSize = 9
TextLabel42.TextXAlignment = Enum.TextXAlignment.Left
TextLabel42.Parent = Frame82
TextLabel42.Size = UDim2.fromOffset(24, 20)
TextLabel42.Position = UDim2.fromOffset(2, 0)
local Frame83 = Instance.new("Frame")
Frame83.Size = UDim2.new(1, -34, 0, 1)
Frame83.BorderSizePixel = 0
Frame83.Position = UDim2.fromOffset(34, 10)
Frame83.Parent = Frame82
Frame83.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient26 = Instance.new("UIGradient")
UIGradient26.Rotation = 0
UIGradient26.Parent = Frame83
UIGradient26.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient26.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local Frame84 = Instance.new("Frame")
Frame84.BackgroundTransparency = 1
Frame84.Size = UDim2.new(1, 0, 0, 34)
Frame84.Parent = ScrollingFrame
local TextBox = Instance.new("TextBox")
TextBox.TextColor3 = Color3.fromRGB(246, 247, 255)
TextBox.Text = "JumpScare: 210 + 5 + 10 + AMwZ"
TextBox.TextXAlignment = Enum.TextXAlignment.Left
TextBox.Size = UDim2.new(1, -80, 1, 0)
TextBox.BorderSizePixel = 0
TextBox.Font = Enum.Font.GothamBold
TextBox.BackgroundTransparency = 0.1
TextBox.PlaceholderColor3 = Color3.fromRGB(96, 100, 126)
TextBox.ClearTextOnFocus = false
TextBox.PlaceholderText = "Name: message..."
TextBox.TextSize = 11
TextBox.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
TextBox.Parent = Frame84
local UICorner80 = Instance.new("UICorner")
UICorner80.CornerRadius = UDim.new(0, 12)
UICorner80.Parent = TextBox
local UIStroke36 = Instance.new("UIStroke")
UIStroke36.Thickness = 1
UIStroke36.Transparency = 0.9
UIStroke36.Color = Color3.fromRGB(246, 247, 255)
UIStroke36.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke36.Parent = TextBox
local UIPadding6 = Instance.new("UIPadding")
UIPadding6.PaddingTop = UDim.new(0, 0)
UIPadding6.PaddingBottom = UDim.new(0, 0)
UIPadding6.PaddingLeft = UDim.new(0, 14)
UIPadding6.PaddingRight = UDim.new(0, 0)
UIPadding6.Parent = TextBox
local TextButton19 = Instance.new("TextButton")
TextButton19.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
TextButton19.Font = Enum.Font.GothamBlack
TextButton19.BorderSizePixel = 0
TextButton19.TextColor3 = Color3.fromRGB(7, 8, 14)
TextButton19.Text = "SEND"
TextButton19.TextSize = 10
TextButton19.AutoButtonColor = false
TextButton19.Parent = Frame84
TextButton19.AnchorPoint = Vector2.new(1, 0)
TextButton19.Position = UDim2.new(1, 0, 0, 0)
TextButton19.TextSize = 11
TextButton19.Size = UDim2.fromOffset(72, 34)
local UICorner81 = Instance.new("UICorner")
UICorner81.CornerRadius = UDim.new(0, 10)
UICorner81.Parent = TextButton19
TextButton19.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
local UIGradient27 = Instance.new("UIGradient")
UIGradient27.Rotation = 90
UIGradient27.Transparency = NumberSequence.new(0, 0.25)
UIGradient27.Parent = TextButton19
local UIScale11 = TextButton19:FindFirstChildOfClass("UIScale")
local tween141 = TweenService:Create(UIScale11, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween141:Play()
end)
local tween142 = TweenService:Create(UIScale11, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween142:Play()
end)
TextButton19.MouseButton1Down:Connect(function(x10, y10)
    local tween143 = TweenService:Create(UIScale11, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween143:Play()
end)
local tween144 = TweenService:Create(UIScale11, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween144:Play()
end)
TextButton19.MouseButton1Click:Connect(function()
    local Frame264 = Instance.new("Frame")
    Frame264.BackgroundTransparency = 0.7
    Frame264.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame264.ZIndex = 20
    Frame264.BorderSizePixel = 0
    Frame264.Size = UDim2.fromScale(1, 1)
    Frame264.Parent = TextButton19
    local UICorner273 = Instance.new("UICorner")
    UICorner273.CornerRadius = UDim.new(0, 10)
    UICorner273.Parent = Frame264
    local tween145 = TweenService:Create(Frame264, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween145:Play()
    task.delay(0.38, function(...)
    end)
    task.defer(function(...)
    end)
end)
TextBox.FocusLost:Connect(function(enterPressed, inputObject)
    task.defer(function(...)
    end)
end)
local Frame85 = Instance.new("Frame")
Frame85.BackgroundTransparency = 1
Frame85.Size = UDim2.new(1, 0, 0, 20)
Frame85.Parent = ScrollingFrame
TextService:GetTextSize("LIVE FEED", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel43 = Instance.new("TextLabel")
TextLabel43.Font = Enum.Font.GothamBlack
TextLabel43.BackgroundTransparency = 1
TextLabel43.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel43.Text = "LIVE FEED"
TextLabel43.TextSize = 9
TextLabel43.TextXAlignment = Enum.TextXAlignment.Left
TextLabel43.Parent = Frame85
TextLabel43.Size = UDim2.fromOffset(43, 20)
TextLabel43.Position = UDim2.fromOffset(2, 0)
local Frame86 = Instance.new("Frame")
Frame86.Size = UDim2.new(1, -53, 0, 1)
Frame86.BorderSizePixel = 0
Frame86.Position = UDim2.fromOffset(53, 10)
Frame86.Parent = Frame85
Frame86.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient28 = Instance.new("UIGradient")
UIGradient28.Rotation = 0
UIGradient28.Parent = Frame86
UIGradient28.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient28.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local Frame87 = Instance.new("Frame")
Frame87.BackgroundTransparency = 0.1
Frame87.Size = UDim2.new(1, 0, 0, 124)
Frame87.BorderSizePixel = 0
Frame87.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame87.Parent = ScrollingFrame
local UICorner82 = Instance.new("UICorner")
UICorner82.CornerRadius = UDim.new(0, 12)
UICorner82.Parent = Frame87
local UIStroke37 = Instance.new("UIStroke")
UIStroke37.Thickness = 1
UIStroke37.Transparency = 0.92
UIStroke37.Color = Color3.fromRGB(246, 247, 255)
UIStroke37.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke37.Parent = Frame87
local Frame88 = Instance.new("Frame")
Frame88.Size = UDim2.new(0, 3, 1, -18)
Frame88.BorderSizePixel = 0
Frame88.Position = UDim2.fromOffset(0, 9)
Frame88.Parent = Frame87
local UICorner83 = Instance.new("UICorner")
UICorner83.CornerRadius = UDim.new(0, 2)
UICorner83.Parent = Frame88
Frame88.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient29 = Instance.new("UIGradient")
UIGradient29.Rotation = 90
UIGradient29.Parent = Frame88
UIGradient29.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local ScrollingFrame5 = Instance.new("ScrollingFrame")
ScrollingFrame5.CanvasSize = UDim2.new()
ScrollingFrame5.BackgroundTransparency = 1
ScrollingFrame5.Position = UDim2.fromOffset(14, 6)
ScrollingFrame5.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame5.ScrollBarThickness = 2
ScrollingFrame5.BorderSizePixel = 0
ScrollingFrame5.Size = UDim2.new(1, -22, 1, -12)
ScrollingFrame5.Parent = Frame87
local UIListLayout8 = Instance.new("UIListLayout")
UIListLayout8.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout8.Padding = UDim.new(0, 2)
UIListLayout8.Parent = ScrollingFrame5
local Frame89 = Instance.new("Frame")
Frame89.BackgroundTransparency = 0.1
Frame89.Size = UDim2.new(1, 0, 0, 96)
Frame89.BorderSizePixel = 0
Frame89.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame89.Parent = ScrollingFrame2
local UICorner84 = Instance.new("UICorner")
UICorner84.CornerRadius = UDim.new(0, 12)
UICorner84.Parent = Frame89
local UIStroke38 = Instance.new("UIStroke")
UIStroke38.Thickness = 1
UIStroke38.Transparency = 0.92
UIStroke38.Color = Color3.fromRGB(246, 247, 255)
UIStroke38.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke38.Parent = Frame89
local Frame90 = Instance.new("Frame")
Frame90.Size = UDim2.new(0, 3, 1, -18)
Frame90.BorderSizePixel = 0
Frame90.Position = UDim2.fromOffset(0, 9)
Frame90.Parent = Frame89
local UICorner85 = Instance.new("UICorner")
UICorner85.CornerRadius = UDim.new(0, 2)
UICorner85.Parent = Frame90
Frame90.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient30 = Instance.new("UIGradient")
UIGradient30.Rotation = 90
UIGradient30.Parent = Frame90
UIGradient30.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel44 = Instance.new("TextLabel")
TextLabel44.Font = Enum.Font.GothamBlack
TextLabel44.BackgroundTransparency = 1
TextLabel44.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel44.Text = "-- FPS"
TextLabel44.TextSize = 22
TextLabel44.TextXAlignment = Enum.TextXAlignment.Left
TextLabel44.Parent = Frame89
TextLabel44.Size = UDim2.fromOffset(130, 26)
TextLabel44.Position = UDim2.fromOffset(16, 6)
local TextLabel45 = Instance.new("TextLabel")
TextLabel45.Font = Enum.Font.GothamMedium
TextLabel45.BackgroundTransparency = 1
TextLabel45.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel45.Text = "min -- | avg --"
TextLabel45.TextSize = 10
TextLabel45.TextXAlignment = Enum.TextXAlignment.Right
TextLabel45.Parent = Frame89
TextLabel45.Size = UDim2.fromOffset(160, 14)
TextLabel45.Position = UDim2.new(1, -176, 0, 13)
local Frame91 = Instance.new("Frame")
Frame91.Size = UDim2.new(1, -30, 0, 48)
Frame91.BackgroundTransparency = 1
Frame91.Position = UDim2.fromOffset(16, 38)
Frame91.Parent = Frame89
local Frame92 = Instance.new("Frame")
Frame92.AnchorPoint = Vector2.new(0, 1)
Frame92.Position = UDim2.new(0, 0, 1, 0)
Frame92.BorderSizePixel = 0
Frame92.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame92.Parent = Frame91
local UICorner86 = Instance.new("UICorner")
UICorner86.CornerRadius = UDim.new(0, 1)
UICorner86.Parent = Frame92
Frame92.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient31 = Instance.new("UIGradient")
UIGradient31.Rotation = 90
UIGradient31.Parent = Frame92
UIGradient31.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame93 = Instance.new("Frame")
Frame93.AnchorPoint = Vector2.new(0, 1)
Frame93.Position = UDim2.new(0.020833333333333332, 0, 1, 0)
Frame93.BorderSizePixel = 0
Frame93.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame93.Parent = Frame91
local UICorner87 = Instance.new("UICorner")
UICorner87.CornerRadius = UDim.new(0, 1)
UICorner87.Parent = Frame93
Frame93.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient32 = Instance.new("UIGradient")
UIGradient32.Rotation = 90
UIGradient32.Parent = Frame93
UIGradient32.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame94 = Instance.new("Frame")
Frame94.AnchorPoint = Vector2.new(0, 1)
Frame94.Position = UDim2.new(0.041666666666666664, 0, 1, 0)
Frame94.BorderSizePixel = 0
Frame94.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame94.Parent = Frame91
local UICorner88 = Instance.new("UICorner")
UICorner88.CornerRadius = UDim.new(0, 1)
UICorner88.Parent = Frame94
Frame94.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient33 = Instance.new("UIGradient")
UIGradient33.Rotation = 90
UIGradient33.Parent = Frame94
UIGradient33.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame95 = Instance.new("Frame")
Frame95.AnchorPoint = Vector2.new(0, 1)
Frame95.Position = UDim2.new(0.0625, 0, 1, 0)
Frame95.BorderSizePixel = 0
Frame95.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame95.Parent = Frame91
local UICorner89 = Instance.new("UICorner")
UICorner89.CornerRadius = UDim.new(0, 1)
UICorner89.Parent = Frame95
Frame95.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient34 = Instance.new("UIGradient")
UIGradient34.Rotation = 90
UIGradient34.Parent = Frame95
UIGradient34.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame96 = Instance.new("Frame")
Frame96.AnchorPoint = Vector2.new(0, 1)
Frame96.Position = UDim2.new(0.083333333333333329, 0, 1, 0)
Frame96.BorderSizePixel = 0
Frame96.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame96.Parent = Frame91
local UICorner90 = Instance.new("UICorner")
UICorner90.CornerRadius = UDim.new(0, 1)
UICorner90.Parent = Frame96
Frame96.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient35 = Instance.new("UIGradient")
UIGradient35.Rotation = 90
UIGradient35.Parent = Frame96
UIGradient35.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame97 = Instance.new("Frame")
Frame97.AnchorPoint = Vector2.new(0, 1)
Frame97.Position = UDim2.new(0.10416666666666667, 0, 1, 0)
Frame97.BorderSizePixel = 0
Frame97.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame97.Parent = Frame91
local UICorner91 = Instance.new("UICorner")
UICorner91.CornerRadius = UDim.new(0, 1)
UICorner91.Parent = Frame97
Frame97.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient36 = Instance.new("UIGradient")
UIGradient36.Rotation = 90
UIGradient36.Parent = Frame97
UIGradient36.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame98 = Instance.new("Frame")
Frame98.AnchorPoint = Vector2.new(0, 1)
Frame98.Position = UDim2.new(0.125, 0, 1, 0)
Frame98.BorderSizePixel = 0
Frame98.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame98.Parent = Frame91
local UICorner92 = Instance.new("UICorner")
UICorner92.CornerRadius = UDim.new(0, 1)
UICorner92.Parent = Frame98
Frame98.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient37 = Instance.new("UIGradient")
UIGradient37.Rotation = 90
UIGradient37.Parent = Frame98
UIGradient37.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame99 = Instance.new("Frame")
Frame99.AnchorPoint = Vector2.new(0, 1)
Frame99.Position = UDim2.new(0.14583333333333334, 0, 1, 0)
Frame99.BorderSizePixel = 0
Frame99.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame99.Parent = Frame91
local UICorner93 = Instance.new("UICorner")
UICorner93.CornerRadius = UDim.new(0, 1)
UICorner93.Parent = Frame99
Frame99.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient38 = Instance.new("UIGradient")
UIGradient38.Rotation = 90
UIGradient38.Parent = Frame99
UIGradient38.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame100 = Instance.new("Frame")
Frame100.AnchorPoint = Vector2.new(0, 1)
Frame100.Position = UDim2.new(0.16666666666666666, 0, 1, 0)
Frame100.BorderSizePixel = 0
Frame100.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame100.Parent = Frame91
local UICorner94 = Instance.new("UICorner")
UICorner94.CornerRadius = UDim.new(0, 1)
UICorner94.Parent = Frame100
Frame100.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient39 = Instance.new("UIGradient")
UIGradient39.Rotation = 90
UIGradient39.Parent = Frame100
UIGradient39.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame101 = Instance.new("Frame")
Frame101.AnchorPoint = Vector2.new(0, 1)
Frame101.Position = UDim2.new(0.1875, 0, 1, 0)
Frame101.BorderSizePixel = 0
Frame101.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame101.Parent = Frame91
local UICorner95 = Instance.new("UICorner")
UICorner95.CornerRadius = UDim.new(0, 1)
UICorner95.Parent = Frame101
Frame101.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient40 = Instance.new("UIGradient")
UIGradient40.Rotation = 90
UIGradient40.Parent = Frame101
UIGradient40.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame102 = Instance.new("Frame")
Frame102.AnchorPoint = Vector2.new(0, 1)
Frame102.Position = UDim2.new(0.20833333333333334, 0, 1, 0)
Frame102.BorderSizePixel = 0
Frame102.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame102.Parent = Frame91
local UICorner96 = Instance.new("UICorner")
UICorner96.CornerRadius = UDim.new(0, 1)
UICorner96.Parent = Frame102
Frame102.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient41 = Instance.new("UIGradient")
UIGradient41.Rotation = 90
UIGradient41.Parent = Frame102
UIGradient41.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame103 = Instance.new("Frame")
Frame103.AnchorPoint = Vector2.new(0, 1)
Frame103.Position = UDim2.new(0.22916666666666666, 0, 1, 0)
Frame103.BorderSizePixel = 0
Frame103.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame103.Parent = Frame91
local UICorner97 = Instance.new("UICorner")
UICorner97.CornerRadius = UDim.new(0, 1)
UICorner97.Parent = Frame103
Frame103.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient42 = Instance.new("UIGradient")
UIGradient42.Rotation = 90
UIGradient42.Parent = Frame103
UIGradient42.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame104 = Instance.new("Frame")
Frame104.AnchorPoint = Vector2.new(0, 1)
Frame104.Position = UDim2.new(0.25, 0, 1, 0)
Frame104.BorderSizePixel = 0
Frame104.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame104.Parent = Frame91
local UICorner98 = Instance.new("UICorner")
UICorner98.CornerRadius = UDim.new(0, 1)
UICorner98.Parent = Frame104
Frame104.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient43 = Instance.new("UIGradient")
UIGradient43.Rotation = 90
UIGradient43.Parent = Frame104
UIGradient43.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame105 = Instance.new("Frame")
Frame105.AnchorPoint = Vector2.new(0, 1)
Frame105.Position = UDim2.new(0.27083333333333331, 0, 1, 0)
Frame105.BorderSizePixel = 0
Frame105.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame105.Parent = Frame91
local UICorner99 = Instance.new("UICorner")
UICorner99.CornerRadius = UDim.new(0, 1)
UICorner99.Parent = Frame105
Frame105.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient44 = Instance.new("UIGradient")
UIGradient44.Rotation = 90
UIGradient44.Parent = Frame105
UIGradient44.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame106 = Instance.new("Frame")
Frame106.AnchorPoint = Vector2.new(0, 1)
Frame106.Position = UDim2.new(0.29166666666666669, 0, 1, 0)
Frame106.BorderSizePixel = 0
Frame106.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame106.Parent = Frame91
local UICorner100 = Instance.new("UICorner")
UICorner100.CornerRadius = UDim.new(0, 1)
UICorner100.Parent = Frame106
Frame106.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient45 = Instance.new("UIGradient")
UIGradient45.Rotation = 90
UIGradient45.Parent = Frame106
UIGradient45.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame107 = Instance.new("Frame")
Frame107.AnchorPoint = Vector2.new(0, 1)
Frame107.Position = UDim2.new(0.3125, 0, 1, 0)
Frame107.BorderSizePixel = 0
Frame107.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame107.Parent = Frame91
local UICorner101 = Instance.new("UICorner")
UICorner101.CornerRadius = UDim.new(0, 1)
UICorner101.Parent = Frame107
Frame107.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient46 = Instance.new("UIGradient")
UIGradient46.Rotation = 90
UIGradient46.Parent = Frame107
UIGradient46.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame108 = Instance.new("Frame")
Frame108.AnchorPoint = Vector2.new(0, 1)
Frame108.Position = UDim2.new(0.33333333333333331, 0, 1, 0)
Frame108.BorderSizePixel = 0
Frame108.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame108.Parent = Frame91
local UICorner102 = Instance.new("UICorner")
UICorner102.CornerRadius = UDim.new(0, 1)
UICorner102.Parent = Frame108
Frame108.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient47 = Instance.new("UIGradient")
UIGradient47.Rotation = 90
UIGradient47.Parent = Frame108
UIGradient47.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame109 = Instance.new("Frame")
Frame109.AnchorPoint = Vector2.new(0, 1)
Frame109.Position = UDim2.new(0.35416666666666669, 0, 1, 0)
Frame109.BorderSizePixel = 0
Frame109.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame109.Parent = Frame91
local UICorner103 = Instance.new("UICorner")
UICorner103.CornerRadius = UDim.new(0, 1)
UICorner103.Parent = Frame109
Frame109.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient48 = Instance.new("UIGradient")
UIGradient48.Rotation = 90
UIGradient48.Parent = Frame109
UIGradient48.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame110 = Instance.new("Frame")
Frame110.AnchorPoint = Vector2.new(0, 1)
Frame110.Position = UDim2.new(0.375, 0, 1, 0)
Frame110.BorderSizePixel = 0
Frame110.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame110.Parent = Frame91
local UICorner104 = Instance.new("UICorner")
UICorner104.CornerRadius = UDim.new(0, 1)
UICorner104.Parent = Frame110
Frame110.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient49 = Instance.new("UIGradient")
UIGradient49.Rotation = 90
UIGradient49.Parent = Frame110
UIGradient49.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame111 = Instance.new("Frame")
Frame111.AnchorPoint = Vector2.new(0, 1)
Frame111.Position = UDim2.new(0.39583333333333331, 0, 1, 0)
Frame111.BorderSizePixel = 0
Frame111.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame111.Parent = Frame91
local UICorner105 = Instance.new("UICorner")
UICorner105.CornerRadius = UDim.new(0, 1)
UICorner105.Parent = Frame111
Frame111.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient50 = Instance.new("UIGradient")
UIGradient50.Rotation = 90
UIGradient50.Parent = Frame111
UIGradient50.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame112 = Instance.new("Frame")
Frame112.AnchorPoint = Vector2.new(0, 1)
Frame112.Position = UDim2.new(0.41666666666666669, 0, 1, 0)
Frame112.BorderSizePixel = 0
Frame112.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame112.Parent = Frame91
local UICorner106 = Instance.new("UICorner")
UICorner106.CornerRadius = UDim.new(0, 1)
UICorner106.Parent = Frame112
Frame112.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient51 = Instance.new("UIGradient")
UIGradient51.Rotation = 90
UIGradient51.Parent = Frame112
UIGradient51.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame113 = Instance.new("Frame")
Frame113.AnchorPoint = Vector2.new(0, 1)
Frame113.Position = UDim2.new(0.4375, 0, 1, 0)
Frame113.BorderSizePixel = 0
Frame113.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame113.Parent = Frame91
local UICorner107 = Instance.new("UICorner")
UICorner107.CornerRadius = UDim.new(0, 1)
UICorner107.Parent = Frame113
Frame113.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient52 = Instance.new("UIGradient")
UIGradient52.Rotation = 90
UIGradient52.Parent = Frame113
UIGradient52.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame114 = Instance.new("Frame")
Frame114.AnchorPoint = Vector2.new(0, 1)
Frame114.Position = UDim2.new(0.45833333333333331, 0, 1, 0)
Frame114.BorderSizePixel = 0
Frame114.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame114.Parent = Frame91
local UICorner108 = Instance.new("UICorner")
UICorner108.CornerRadius = UDim.new(0, 1)
UICorner108.Parent = Frame114
Frame114.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient53 = Instance.new("UIGradient")
UIGradient53.Rotation = 90
UIGradient53.Parent = Frame114
UIGradient53.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame115 = Instance.new("Frame")
Frame115.AnchorPoint = Vector2.new(0, 1)
Frame115.Position = UDim2.new(0.47916666666666669, 0, 1, 0)
Frame115.BorderSizePixel = 0
Frame115.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame115.Parent = Frame91
local UICorner109 = Instance.new("UICorner")
UICorner109.CornerRadius = UDim.new(0, 1)
UICorner109.Parent = Frame115
Frame115.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient54 = Instance.new("UIGradient")
UIGradient54.Rotation = 90
UIGradient54.Parent = Frame115
UIGradient54.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame116 = Instance.new("Frame")
Frame116.AnchorPoint = Vector2.new(0, 1)
Frame116.Position = UDim2.new(0.5, 0, 1, 0)
Frame116.BorderSizePixel = 0
Frame116.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame116.Parent = Frame91
local UICorner110 = Instance.new("UICorner")
UICorner110.CornerRadius = UDim.new(0, 1)
UICorner110.Parent = Frame116
Frame116.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient55 = Instance.new("UIGradient")
UIGradient55.Rotation = 90
UIGradient55.Parent = Frame116
UIGradient55.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame117 = Instance.new("Frame")
Frame117.AnchorPoint = Vector2.new(0, 1)
Frame117.Position = UDim2.new(0.52083333333333337, 0, 1, 0)
Frame117.BorderSizePixel = 0
Frame117.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame117.Parent = Frame91
local UICorner111 = Instance.new("UICorner")
UICorner111.CornerRadius = UDim.new(0, 1)
UICorner111.Parent = Frame117
Frame117.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient56 = Instance.new("UIGradient")
UIGradient56.Rotation = 90
UIGradient56.Parent = Frame117
UIGradient56.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame118 = Instance.new("Frame")
Frame118.AnchorPoint = Vector2.new(0, 1)
Frame118.Position = UDim2.new(0.54166666666666663, 0, 1, 0)
Frame118.BorderSizePixel = 0
Frame118.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame118.Parent = Frame91
local UICorner112 = Instance.new("UICorner")
UICorner112.CornerRadius = UDim.new(0, 1)
UICorner112.Parent = Frame118
Frame118.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient57 = Instance.new("UIGradient")
UIGradient57.Rotation = 90
UIGradient57.Parent = Frame118
UIGradient57.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame119 = Instance.new("Frame")
Frame119.AnchorPoint = Vector2.new(0, 1)
Frame119.Position = UDim2.new(0.5625, 0, 1, 0)
Frame119.BorderSizePixel = 0
Frame119.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame119.Parent = Frame91
local UICorner113 = Instance.new("UICorner")
UICorner113.CornerRadius = UDim.new(0, 1)
UICorner113.Parent = Frame119
Frame119.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient58 = Instance.new("UIGradient")
UIGradient58.Rotation = 90
UIGradient58.Parent = Frame119
UIGradient58.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame120 = Instance.new("Frame")
Frame120.AnchorPoint = Vector2.new(0, 1)
Frame120.Position = UDim2.new(0.58333333333333337, 0, 1, 0)
Frame120.BorderSizePixel = 0
Frame120.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame120.Parent = Frame91
local UICorner114 = Instance.new("UICorner")
UICorner114.CornerRadius = UDim.new(0, 1)
UICorner114.Parent = Frame120
Frame120.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient59 = Instance.new("UIGradient")
UIGradient59.Rotation = 90
UIGradient59.Parent = Frame120
UIGradient59.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame121 = Instance.new("Frame")
Frame121.AnchorPoint = Vector2.new(0, 1)
Frame121.Position = UDim2.new(0.60416666666666663, 0, 1, 0)
Frame121.BorderSizePixel = 0
Frame121.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame121.Parent = Frame91
local UICorner115 = Instance.new("UICorner")
UICorner115.CornerRadius = UDim.new(0, 1)
UICorner115.Parent = Frame121
Frame121.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient60 = Instance.new("UIGradient")
UIGradient60.Rotation = 90
UIGradient60.Parent = Frame121
UIGradient60.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame122 = Instance.new("Frame")
Frame122.AnchorPoint = Vector2.new(0, 1)
Frame122.Position = UDim2.new(0.625, 0, 1, 0)
Frame122.BorderSizePixel = 0
Frame122.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame122.Parent = Frame91
local UICorner116 = Instance.new("UICorner")
UICorner116.CornerRadius = UDim.new(0, 1)
UICorner116.Parent = Frame122
Frame122.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient61 = Instance.new("UIGradient")
UIGradient61.Rotation = 90
UIGradient61.Parent = Frame122
UIGradient61.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame123 = Instance.new("Frame")
Frame123.AnchorPoint = Vector2.new(0, 1)
Frame123.Position = UDim2.new(0.64583333333333337, 0, 1, 0)
Frame123.BorderSizePixel = 0
Frame123.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame123.Parent = Frame91
local UICorner117 = Instance.new("UICorner")
UICorner117.CornerRadius = UDim.new(0, 1)
UICorner117.Parent = Frame123
Frame123.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient62 = Instance.new("UIGradient")
UIGradient62.Rotation = 90
UIGradient62.Parent = Frame123
UIGradient62.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame124 = Instance.new("Frame")
Frame124.AnchorPoint = Vector2.new(0, 1)
Frame124.Position = UDim2.new(0.66666666666666663, 0, 1, 0)
Frame124.BorderSizePixel = 0
Frame124.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame124.Parent = Frame91
local UICorner118 = Instance.new("UICorner")
UICorner118.CornerRadius = UDim.new(0, 1)
UICorner118.Parent = Frame124
Frame124.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient63 = Instance.new("UIGradient")
UIGradient63.Rotation = 90
UIGradient63.Parent = Frame124
UIGradient63.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame125 = Instance.new("Frame")
Frame125.AnchorPoint = Vector2.new(0, 1)
Frame125.Position = UDim2.new(0.6875, 0, 1, 0)
Frame125.BorderSizePixel = 0
Frame125.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame125.Parent = Frame91
local UICorner119 = Instance.new("UICorner")
UICorner119.CornerRadius = UDim.new(0, 1)
UICorner119.Parent = Frame125
Frame125.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient64 = Instance.new("UIGradient")
UIGradient64.Rotation = 90
UIGradient64.Parent = Frame125
UIGradient64.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame126 = Instance.new("Frame")
Frame126.AnchorPoint = Vector2.new(0, 1)
Frame126.Position = UDim2.new(0.70833333333333337, 0, 1, 0)
Frame126.BorderSizePixel = 0
Frame126.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame126.Parent = Frame91
local UICorner120 = Instance.new("UICorner")
UICorner120.CornerRadius = UDim.new(0, 1)
UICorner120.Parent = Frame126
Frame126.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient65 = Instance.new("UIGradient")
UIGradient65.Rotation = 90
UIGradient65.Parent = Frame126
UIGradient65.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame127 = Instance.new("Frame")
Frame127.AnchorPoint = Vector2.new(0, 1)
Frame127.Position = UDim2.new(0.72916666666666663, 0, 1, 0)
Frame127.BorderSizePixel = 0
Frame127.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame127.Parent = Frame91
local UICorner121 = Instance.new("UICorner")
UICorner121.CornerRadius = UDim.new(0, 1)
UICorner121.Parent = Frame127
Frame127.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient66 = Instance.new("UIGradient")
UIGradient66.Rotation = 90
UIGradient66.Parent = Frame127
UIGradient66.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame128 = Instance.new("Frame")
Frame128.AnchorPoint = Vector2.new(0, 1)
Frame128.Position = UDim2.new(0.75, 0, 1, 0)
Frame128.BorderSizePixel = 0
Frame128.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame128.Parent = Frame91
local UICorner122 = Instance.new("UICorner")
UICorner122.CornerRadius = UDim.new(0, 1)
UICorner122.Parent = Frame128
Frame128.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient67 = Instance.new("UIGradient")
UIGradient67.Rotation = 90
UIGradient67.Parent = Frame128
UIGradient67.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame129 = Instance.new("Frame")
Frame129.AnchorPoint = Vector2.new(0, 1)
Frame129.Position = UDim2.new(0.77083333333333337, 0, 1, 0)
Frame129.BorderSizePixel = 0
Frame129.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame129.Parent = Frame91
local UICorner123 = Instance.new("UICorner")
UICorner123.CornerRadius = UDim.new(0, 1)
UICorner123.Parent = Frame129
Frame129.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient68 = Instance.new("UIGradient")
UIGradient68.Rotation = 90
UIGradient68.Parent = Frame129
UIGradient68.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame130 = Instance.new("Frame")
Frame130.AnchorPoint = Vector2.new(0, 1)
Frame130.Position = UDim2.new(0.79166666666666663, 0, 1, 0)
Frame130.BorderSizePixel = 0
Frame130.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame130.Parent = Frame91
local UICorner124 = Instance.new("UICorner")
UICorner124.CornerRadius = UDim.new(0, 1)
UICorner124.Parent = Frame130
Frame130.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient69 = Instance.new("UIGradient")
UIGradient69.Rotation = 90
UIGradient69.Parent = Frame130
UIGradient69.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame131 = Instance.new("Frame")
Frame131.AnchorPoint = Vector2.new(0, 1)
Frame131.Position = UDim2.new(0.8125, 0, 1, 0)
Frame131.BorderSizePixel = 0
Frame131.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame131.Parent = Frame91
local UICorner125 = Instance.new("UICorner")
UICorner125.CornerRadius = UDim.new(0, 1)
UICorner125.Parent = Frame131
Frame131.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient70 = Instance.new("UIGradient")
UIGradient70.Rotation = 90
UIGradient70.Parent = Frame131
UIGradient70.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame132 = Instance.new("Frame")
Frame132.AnchorPoint = Vector2.new(0, 1)
Frame132.Position = UDim2.new(0.83333333333333337, 0, 1, 0)
Frame132.BorderSizePixel = 0
Frame132.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame132.Parent = Frame91
local UICorner126 = Instance.new("UICorner")
UICorner126.CornerRadius = UDim.new(0, 1)
UICorner126.Parent = Frame132
Frame132.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient71 = Instance.new("UIGradient")
UIGradient71.Rotation = 90
UIGradient71.Parent = Frame132
UIGradient71.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame133 = Instance.new("Frame")
Frame133.AnchorPoint = Vector2.new(0, 1)
Frame133.Position = UDim2.new(0.85416666666666663, 0, 1, 0)
Frame133.BorderSizePixel = 0
Frame133.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame133.Parent = Frame91
local UICorner127 = Instance.new("UICorner")
UICorner127.CornerRadius = UDim.new(0, 1)
UICorner127.Parent = Frame133
Frame133.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient72 = Instance.new("UIGradient")
UIGradient72.Rotation = 90
UIGradient72.Parent = Frame133
UIGradient72.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame134 = Instance.new("Frame")
Frame134.AnchorPoint = Vector2.new(0, 1)
Frame134.Position = UDim2.new(0.875, 0, 1, 0)
Frame134.BorderSizePixel = 0
Frame134.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame134.Parent = Frame91
local UICorner128 = Instance.new("UICorner")
UICorner128.CornerRadius = UDim.new(0, 1)
UICorner128.Parent = Frame134
Frame134.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient73 = Instance.new("UIGradient")
UIGradient73.Rotation = 90
UIGradient73.Parent = Frame134
UIGradient73.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame135 = Instance.new("Frame")
Frame135.AnchorPoint = Vector2.new(0, 1)
Frame135.Position = UDim2.new(0.89583333333333337, 0, 1, 0)
Frame135.BorderSizePixel = 0
Frame135.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame135.Parent = Frame91
local UICorner129 = Instance.new("UICorner")
UICorner129.CornerRadius = UDim.new(0, 1)
UICorner129.Parent = Frame135
Frame135.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient74 = Instance.new("UIGradient")
UIGradient74.Rotation = 90
UIGradient74.Parent = Frame135
UIGradient74.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame136 = Instance.new("Frame")
Frame136.AnchorPoint = Vector2.new(0, 1)
Frame136.Position = UDim2.new(0.91666666666666663, 0, 1, 0)
Frame136.BorderSizePixel = 0
Frame136.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame136.Parent = Frame91
local UICorner130 = Instance.new("UICorner")
UICorner130.CornerRadius = UDim.new(0, 1)
UICorner130.Parent = Frame136
Frame136.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient75 = Instance.new("UIGradient")
UIGradient75.Rotation = 90
UIGradient75.Parent = Frame136
UIGradient75.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame137 = Instance.new("Frame")
Frame137.AnchorPoint = Vector2.new(0, 1)
Frame137.Position = UDim2.new(0.9375, 0, 1, 0)
Frame137.BorderSizePixel = 0
Frame137.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame137.Parent = Frame91
local UICorner131 = Instance.new("UICorner")
UICorner131.CornerRadius = UDim.new(0, 1)
UICorner131.Parent = Frame137
Frame137.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient76 = Instance.new("UIGradient")
UIGradient76.Rotation = 90
UIGradient76.Parent = Frame137
UIGradient76.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame138 = Instance.new("Frame")
Frame138.AnchorPoint = Vector2.new(0, 1)
Frame138.Position = UDim2.new(0.95833333333333337, 0, 1, 0)
Frame138.BorderSizePixel = 0
Frame138.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame138.Parent = Frame91
local UICorner132 = Instance.new("UICorner")
UICorner132.CornerRadius = UDim.new(0, 1)
UICorner132.Parent = Frame138
Frame138.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient77 = Instance.new("UIGradient")
UIGradient77.Rotation = 90
UIGradient77.Parent = Frame138
UIGradient77.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame139 = Instance.new("Frame")
Frame139.AnchorPoint = Vector2.new(0, 1)
Frame139.Position = UDim2.new(0.97916666666666663, 0, 1, 0)
Frame139.BorderSizePixel = 0
Frame139.Size = UDim2.new(0.020833333333333332, -1, 0, 2)
Frame139.Parent = Frame91
local UICorner133 = Instance.new("UICorner")
UICorner133.CornerRadius = UDim.new(0, 1)
UICorner133.Parent = Frame139
Frame139.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient78 = Instance.new("UIGradient")
UIGradient78.Rotation = 90
UIGradient78.Parent = Frame139
UIGradient78.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame140 = Instance.new("Frame")
Frame140.BackgroundTransparency = 1
Frame140.Size = UDim2.new(1, 0, 0, 20)
Frame140.Parent = ScrollingFrame2
TextService:GetTextSize("PRESETS", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel46 = Instance.new("TextLabel")
TextLabel46.Font = Enum.Font.GothamBlack
TextLabel46.BackgroundTransparency = 1
TextLabel46.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel46.Text = "PRESETS"
TextLabel46.TextSize = 9
TextLabel46.TextXAlignment = Enum.TextXAlignment.Left
TextLabel46.Parent = Frame140
TextLabel46.Size = UDim2.fromOffset(39, 20)
TextLabel46.Position = UDim2.fromOffset(2, 0)
local Frame141 = Instance.new("Frame")
Frame141.Size = UDim2.new(1, -49, 0, 1)
Frame141.BorderSizePixel = 0
Frame141.Position = UDim2.fromOffset(49, 10)
Frame141.Parent = Frame140
Frame141.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient79 = Instance.new("UIGradient")
UIGradient79.Rotation = 0
UIGradient79.Parent = Frame141
UIGradient79.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient79.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local Frame142 = Instance.new("Frame")
Frame142.BackgroundTransparency = 1
Frame142.Size = UDim2.new(1, 0, 0, 34)
Frame142.Parent = ScrollingFrame2
local TextButton20 = Instance.new("TextButton")
TextButton20.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton20.Font = Enum.Font.GothamBlack
TextButton20.BorderSizePixel = 0
TextButton20.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton20.Text = "LITE"
TextButton20.TextSize = 10
TextButton20.AutoButtonColor = false
TextButton20.Parent = Frame142
TextButton20.Position = UDim2.new(0, 0, 0, 0)
TextButton20.TextSize = 11
TextButton20.Size = UDim2.new(0.33333333333333331, -4, 1, 0)
local UICorner134 = Instance.new("UICorner")
UICorner134.CornerRadius = UDim.new(0, 10)
UICorner134.Parent = TextButton20
local UIStroke39 = Instance.new("UIStroke")
UIStroke39.Thickness = 1
UIStroke39.Transparency = 0.9
UIStroke39.Color = Color3.fromRGB(246, 247, 255)
UIStroke39.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke39.Parent = TextButton20
local UIScale12 = TextButton20:FindFirstChildOfClass("UIScale")
local tween146 = TweenService:Create(UIScale12, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween146:Play()
end)
local tween147 = TweenService:Create(UIScale12, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween147:Play()
end)
TextButton20.MouseButton1Down:Connect(function(x11, y11)
    local tween148 = TweenService:Create(UIScale12, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween148:Play()
end)
local tween149 = TweenService:Create(UIScale12, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween149:Play()
end)
TextButton20.MouseButton1Click:Connect(function()
    local Frame265 = Instance.new("Frame")
    Frame265.BackgroundTransparency = 0.7
    Frame265.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame265.ZIndex = 20
    Frame265.BorderSizePixel = 0
    Frame265.Size = UDim2.fromScale(1, 1)
    Frame265.Parent = TextButton20
    local UICorner274 = Instance.new("UICorner")
    UICorner274.CornerRadius = UDim.new(0, 10)
    UICorner274.Parent = Frame265
    local tween150 = TweenService:Create(Frame265, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween150:Play()
    task.delay(0.38, function(...)
    end)
    Frame146.BackgroundTransparency = 0
    UIStroke42.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween151 = TweenService:Create(Frame147, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1) })
    tween151:Play()
    local tween152 = TweenService:Create(Frame148, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(1, -18, 0.5, 0) })
    tween152:Play()
    local tween153 = TweenService:Create(UIStroke42, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.55 })
    tween153:Play()
    task.spawn(function(...)
        local result3 = settings()
        Lighting.GlobalShadows = false
        Lighting.FogStart = 0
        Lighting.FogEnd = 9000000000
        local result4 = settings()
        result4.Rendering.QualityLevel = Enum.QualityLevel.Level01
        local children2 = Lighting:GetChildren()
        for i7, v7 in ipairs(children2) do
            v7.Enabled = false
        end
        workspace.Terrain.Decoration = 0
        local Clouds = workspace.Terrain:FindFirstChildOfClass("Clouds")
        Clouds.Enabled = false
        local connection2 = Lighting.DescendantAdded:Connect(function(descendant4)
        end)
        local connection3 = workspace.CurrentCamera.ChildAdded:Connect(function(child)
        end)
        local children3 = workspace.CurrentCamera:GetChildren()
        for i8, v8 in ipairs(children3) do
            v8.Enabled = false
        end
        local connection4 = workspace.DescendantAdded:Connect(function(descendant5)
        end)
        task.spawn(function(...)
            local descendants5 = workspace:GetDescendants()
            for i9, v9 in ipairs(descendants5) do
            end
        end)
        TextLabel18.Text = "Ultra AntiLag ON"
        TextLabel18.TextColor3 = Color3.fromRGB(64, 232, 150)
        Frame39.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
        local TextLabel113 = Instance.new("TextLabel")
        TextLabel113.Font = Enum.Font.GothamMedium
        TextLabel113.BackgroundTransparency = 1
        TextLabel113.TextColor3 = Color3.fromRGB(64, 232, 150)
        TextLabel113.Text = "23:00:29  Ultra AntiLag ON"
        TextLabel113.TextSize = 10
        TextLabel113.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel113.Parent = ScrollingFrame5
        TextLabel113.LayoutOrder = -11
        TextLabel113.TextTruncate = Enum.TextTruncate.AtEnd
        TextLabel113.Size = UDim2.new(1, 0, 0, 13)
    end)
    Frame168.BackgroundTransparency = 0
    UIStroke52.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween154 = TweenService:Create(Frame169, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1) })
    tween154:Play()
    local tween155 = TweenService:Create(Frame170, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(1, -18, 0.5, 0) })
    tween155:Play()
    local tween156 = TweenService:Create(UIStroke52, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.55 })
    tween156:Play()
    setfpscap(144)
    local result5 = settings()
    result5.Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
    MaterialService.Use2022Materials = false
    TextLabel18.Text = "FPS boost ON | cap 144"
    TextLabel18.TextColor3 = Color3.fromRGB(64, 232, 150)
    Frame39.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    local TextLabel114 = Instance.new("TextLabel")
    TextLabel114.Font = Enum.Font.GothamMedium
    TextLabel114.BackgroundTransparency = 1
    TextLabel114.TextColor3 = Color3.fromRGB(64, 232, 150)
    TextLabel114.Text = "23:00:29  FPS boost ON | cap 144"
    TextLabel114.TextSize = 10
    TextLabel114.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel114.Parent = ScrollingFrame5
    TextLabel114.LayoutOrder = -12
    TextLabel114.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel114.Size = UDim2.new(1, 0, 0, 13)
    local Frame266 = Instance.new("Frame")
    Frame266.LayoutOrder = 2
    Frame266.BackgroundTransparency = 1
    Frame266.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
    Frame266.BorderSizePixel = 0
    Frame266.Size = UDim2.fromOffset(260, 30)
    Frame266.Parent = Frame48
    local UICorner275 = Instance.new("UICorner")
    UICorner275.CornerRadius = UDim.new(0, 15)
    UICorner275.Parent = Frame266
    local UIStroke114 = Instance.new("UIStroke")
    UIStroke114.Thickness = 1.2
    UIStroke114.Transparency = 1
    UIStroke114.Color = Color3.fromRGB(64, 232, 150)
    UIStroke114.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke114.Parent = Frame266
    local Frame267 = Instance.new("Frame")
    Frame267.BackgroundTransparency = 1
    Frame267.Position = UDim2.fromOffset(10, 8)
    Frame267.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    Frame267.BorderSizePixel = 0
    Frame267.Size = UDim2.new(0, 3, 1, -16)
    Frame267.Parent = Frame266
    local UICorner276 = Instance.new("UICorner")
    UICorner276.CornerRadius = UDim.new(0, 2)
    UICorner276.Parent = Frame267
    local Frame268 = Instance.new("Frame")
    Frame268.BackgroundTransparency = 1
    Frame268.Position = UDim2.new(0, 16, 1, -4)
    Frame268.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    Frame268.BorderSizePixel = 0
    Frame268.Size = UDim2.new(1, -32, 0, 2)
    Frame268.Parent = Frame266
    local UICorner277 = Instance.new("UICorner")
    UICorner277.CornerRadius = UDim.new(0, 1)
    UICorner277.Parent = Frame268
    local TextLabel115 = Instance.new("TextLabel")
    TextLabel115.Font = Enum.Font.GothamBold
    TextLabel115.BackgroundTransparency = 1
    TextLabel115.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextLabel115.Text = "LITE preset applied"
    TextLabel115.TextSize = 11
    TextLabel115.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel115.Parent = Frame266
    TextLabel115.TextTransparency = 1
    TextLabel115.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel115.Size = UDim2.fromScale(1, 1)
    local tween157 = TweenService:Create(Frame266, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.04 })
    tween157:Play()
    local tween158 = TweenService:Create(UIStroke114, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.2 })
    tween158:Play()
    local tween159 = TweenService:Create(TextLabel115, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextTransparency = 0 })
    tween159:Play()
    local tween160 = TweenService:Create(Frame267, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
    tween160:Play()
    local tween161 = TweenService:Create(Frame268, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.3 })
    tween161:Play()
    local tween162 = TweenService:Create(Frame268, TweenInfo.new(2.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Size = UDim2.new(0, 0, 0, 2) })
    tween162:Play()
    task.delay(2.2, function(...)
    end)
end)
local TextButton21 = Instance.new("TextButton")
TextButton21.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton21.Font = Enum.Font.GothamBlack
TextButton21.BorderSizePixel = 0
TextButton21.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton21.Text = "ULTRA"
TextButton21.TextSize = 10
TextButton21.AutoButtonColor = false
TextButton21.Parent = Frame142
TextButton21.Position = UDim2.new(0.33333333333333331, 0, 0, 0)
TextButton21.TextSize = 11
TextButton21.Size = UDim2.new(0.33333333333333331, -4, 1, 0)
local UICorner135 = Instance.new("UICorner")
UICorner135.CornerRadius = UDim.new(0, 10)
UICorner135.Parent = TextButton21
local UIStroke40 = Instance.new("UIStroke")
UIStroke40.Thickness = 1
UIStroke40.Transparency = 0.9
UIStroke40.Color = Color3.fromRGB(246, 247, 255)
UIStroke40.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke40.Parent = TextButton21
local UIScale13 = TextButton21:FindFirstChildOfClass("UIScale")
local tween163 = TweenService:Create(UIScale13, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween163:Play()
end)
local tween164 = TweenService:Create(UIScale13, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween164:Play()
end)
TextButton21.MouseButton1Down:Connect(function(x12, y12)
    local tween165 = TweenService:Create(UIScale13, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween165:Play()
end)
local tween166 = TweenService:Create(UIScale13, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween166:Play()
end)
TextButton21.MouseButton1Click:Connect(function()
    local Frame269 = Instance.new("Frame")
    Frame269.BackgroundTransparency = 0.7
    Frame269.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame269.ZIndex = 20
    Frame269.BorderSizePixel = 0
    Frame269.Size = UDim2.fromScale(1, 1)
    Frame269.Parent = TextButton21
    local UICorner278 = Instance.new("UICorner")
    UICorner278.CornerRadius = UDim.new(0, 10)
    UICorner278.Parent = Frame269
    local tween167 = TweenService:Create(Frame269, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween167:Play()
    task.delay(0.38, function(...)
    end)
    Frame150.BackgroundTransparency = 0
    UIStroke44.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween168 = TweenService:Create(Frame151, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1) })
    tween168:Play()
    local tween169 = TweenService:Create(Frame152, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(1, -18, 0.5, 0) })
    tween169:Play()
    local tween170 = TweenService:Create(UIStroke44, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.55 })
    tween170:Play()
    task.spawn(function(...)
        local descendants6 = workspace:GetDescendants()
        for i10, v10 in ipairs(descendants6) do
        end
    end)
    Frame158.BackgroundTransparency = 0
    UIStroke48.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween171 = TweenService:Create(Frame159, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1) })
    tween171:Play()
    local tween172 = TweenService:Create(Frame160, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(1, -18, 0.5, 0) })
    tween172:Play()
    local tween173 = TweenService:Create(UIStroke48, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.55 })
    tween173:Play()
    task.spawn(function(...)
        local descendants7 = workspace:GetDescendants()
        for i11, v11 in ipairs(descendants7) do
        end
    end)
    local Frame270 = Instance.new("Frame")
    Frame270.LayoutOrder = 3
    Frame270.BackgroundTransparency = 1
    Frame270.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
    Frame270.BorderSizePixel = 0
    Frame270.Size = UDim2.fromOffset(260, 30)
    Frame270.Parent = Frame48
    local UICorner279 = Instance.new("UICorner")
    UICorner279.CornerRadius = UDim.new(0, 15)
    UICorner279.Parent = Frame270
    local UIStroke115 = Instance.new("UIStroke")
    UIStroke115.Thickness = 1.2
    UIStroke115.Transparency = 1
    UIStroke115.Color = Color3.fromRGB(64, 232, 150)
    UIStroke115.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke115.Parent = Frame270
    local Frame271 = Instance.new("Frame")
    Frame271.BackgroundTransparency = 1
    Frame271.Position = UDim2.fromOffset(10, 8)
    Frame271.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    Frame271.BorderSizePixel = 0
    Frame271.Size = UDim2.new(0, 3, 1, -16)
    Frame271.Parent = Frame270
    local UICorner280 = Instance.new("UICorner")
    UICorner280.CornerRadius = UDim.new(0, 2)
    UICorner280.Parent = Frame271
    local Frame272 = Instance.new("Frame")
    Frame272.BackgroundTransparency = 1
    Frame272.Position = UDim2.new(0, 16, 1, -4)
    Frame272.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    Frame272.BorderSizePixel = 0
    Frame272.Size = UDim2.new(1, -32, 0, 2)
    Frame272.Parent = Frame270
    local UICorner281 = Instance.new("UICorner")
    UICorner281.CornerRadius = UDim.new(0, 1)
    UICorner281.Parent = Frame272
    local TextLabel116 = Instance.new("TextLabel")
    TextLabel116.Font = Enum.Font.GothamBold
    TextLabel116.BackgroundTransparency = 1
    TextLabel116.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextLabel116.Text = "ULTRA preset applied"
    TextLabel116.TextSize = 11
    TextLabel116.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel116.Parent = Frame270
    TextLabel116.TextTransparency = 1
    TextLabel116.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel116.Size = UDim2.fromScale(1, 1)
    local tween174 = TweenService:Create(Frame270, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.04 })
    tween174:Play()
    local tween175 = TweenService:Create(UIStroke115, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.2 })
    tween175:Play()
    local tween176 = TweenService:Create(TextLabel116, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextTransparency = 0 })
    tween176:Play()
    local tween177 = TweenService:Create(Frame271, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
    tween177:Play()
    local tween178 = TweenService:Create(Frame272, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.3 })
    tween178:Play()
    local tween179 = TweenService:Create(Frame272, TweenInfo.new(2.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Size = UDim2.new(0, 0, 0, 2) })
    tween179:Play()
    task.delay(2.2, function(...)
    end)
end)
local TextButton22 = Instance.new("TextButton")
TextButton22.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
TextButton22.Font = Enum.Font.GothamBlack
TextButton22.BorderSizePixel = 0
TextButton22.TextColor3 = Color3.fromRGB(7, 8, 14)
TextButton22.Text = "POTATO"
TextButton22.TextSize = 10
TextButton22.AutoButtonColor = false
TextButton22.Parent = Frame142
TextButton22.Position = UDim2.new(0.66666666666666663, 0, 0, 0)
TextButton22.TextSize = 11
TextButton22.Size = UDim2.new(0.33333333333333331, -4, 1, 0)
local UICorner136 = Instance.new("UICorner")
UICorner136.CornerRadius = UDim.new(0, 10)
UICorner136.Parent = TextButton22
TextButton22.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
local UIGradient80 = Instance.new("UIGradient")
UIGradient80.Rotation = 90
UIGradient80.Transparency = NumberSequence.new(0, 0.25)
UIGradient80.Parent = TextButton22
local UIScale14 = TextButton22:FindFirstChildOfClass("UIScale")
local tween180 = TweenService:Create(UIScale14, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween180:Play()
end)
local tween181 = TweenService:Create(UIScale14, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween181:Play()
end)
TextButton22.MouseButton1Down:Connect(function(x13, y13)
    local tween182 = TweenService:Create(UIScale14, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween182:Play()
end)
local tween183 = TweenService:Create(UIScale14, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween183:Play()
end)
TextButton22.MouseButton1Click:Connect(function()
    local Frame273 = Instance.new("Frame")
    Frame273.BackgroundTransparency = 0.7
    Frame273.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame273.ZIndex = 20
    Frame273.BorderSizePixel = 0
    Frame273.Size = UDim2.fromScale(1, 1)
    Frame273.Parent = TextButton22
    local UICorner282 = Instance.new("UICorner")
    UICorner282.CornerRadius = UDim.new(0, 10)
    UICorner282.Parent = Frame273
    local tween184 = TweenService:Create(Frame273, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween184:Play()
    task.delay(0.38, function(...)
    end)
    Frame154.BackgroundTransparency = 0
    UIStroke46.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween185 = TweenService:Create(Frame155, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1) })
    tween185:Play()
    local tween186 = TweenService:Create(Frame156, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(1, -18, 0.5, 0) })
    tween186:Play()
    local tween187 = TweenService:Create(UIStroke46, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.55 })
    tween187:Play()
    task.spawn(function(...)
        local descendants8 = workspace:GetDescendants()
        for i12, v12 in ipairs(descendants8) do
        end
    end)
    Frame162.BackgroundTransparency = 0
    UIStroke50.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween188 = TweenService:Create(Frame163, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1) })
    tween188:Play()
    local tween189 = TweenService:Create(Frame164, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(1, -18, 0.5, 0) })
    tween189:Play()
    local tween190 = TweenService:Create(UIStroke50, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.55 })
    tween190:Play()
    local players2 = Players:GetPlayers()
    for i13, v13 in ipairs(players2) do
        task.delay(1.2, function(...)
        end)
        local connection5 = v13.CharacterAdded:Connect(function(character2)
            task.delay(1.2, function(...)
            end)
        end)
    end
    local connection6 = Players.PlayerAdded:Connect(function(player2)
        task.delay(1.2, function(...)
        end)
        player2.CharacterAdded:Connect(function(character3)
            task.delay(1.2, function(...)
            end)
        end)
    end)
    local Frame274 = Instance.new("Frame")
    Frame274.LayoutOrder = 4
    Frame274.BackgroundTransparency = 1
    Frame274.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
    Frame274.BorderSizePixel = 0
    Frame274.Size = UDim2.fromOffset(260, 30)
    Frame274.Parent = Frame48
    local UICorner283 = Instance.new("UICorner")
    UICorner283.CornerRadius = UDim.new(0, 15)
    UICorner283.Parent = Frame274
    local UIStroke116 = Instance.new("UIStroke")
    UIStroke116.Thickness = 1.2
    UIStroke116.Transparency = 1
    UIStroke116.Color = Color3.fromRGB(64, 232, 150)
    UIStroke116.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke116.Parent = Frame274
    local Frame275 = Instance.new("Frame")
    Frame275.BackgroundTransparency = 1
    Frame275.Position = UDim2.fromOffset(10, 8)
    Frame275.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    Frame275.BorderSizePixel = 0
    Frame275.Size = UDim2.new(0, 3, 1, -16)
    Frame275.Parent = Frame274
    local UICorner284 = Instance.new("UICorner")
    UICorner284.CornerRadius = UDim.new(0, 2)
    UICorner284.Parent = Frame275
    local Frame276 = Instance.new("Frame")
    Frame276.BackgroundTransparency = 1
    Frame276.Position = UDim2.new(0, 16, 1, -4)
    Frame276.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    Frame276.BorderSizePixel = 0
    Frame276.Size = UDim2.new(1, -32, 0, 2)
    Frame276.Parent = Frame274
    local UICorner285 = Instance.new("UICorner")
    UICorner285.CornerRadius = UDim.new(0, 1)
    UICorner285.Parent = Frame276
    local TextLabel117 = Instance.new("TextLabel")
    TextLabel117.Font = Enum.Font.GothamBold
    TextLabel117.BackgroundTransparency = 1
    TextLabel117.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextLabel117.Text = "POTATO preset applied"
    TextLabel117.TextSize = 11
    TextLabel117.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel117.Parent = Frame274
    TextLabel117.TextTransparency = 1
    TextLabel117.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel117.Size = UDim2.fromScale(1, 1)
    local tween191 = TweenService:Create(Frame274, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.04 })
    tween191:Play()
    local tween192 = TweenService:Create(UIStroke116, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.2 })
    tween192:Play()
    local tween193 = TweenService:Create(TextLabel117, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextTransparency = 0 })
    tween193:Play()
    local tween194 = TweenService:Create(Frame275, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
    tween194:Play()
    local tween195 = TweenService:Create(Frame276, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.3 })
    tween195:Play()
    local tween196 = TweenService:Create(Frame276, TweenInfo.new(2.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Size = UDim2.new(0, 0, 0, 2) })
    tween196:Play()
    task.delay(2.2, function(...)
    end)
end)
local Frame143 = Instance.new("Frame")
Frame143.BackgroundTransparency = 1
Frame143.Size = UDim2.new(1, 0, 0, 20)
Frame143.Parent = ScrollingFrame2
TextService:GetTextSize("RENDER", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel47 = Instance.new("TextLabel")
TextLabel47.Font = Enum.Font.GothamBlack
TextLabel47.BackgroundTransparency = 1
TextLabel47.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel47.Text = "RENDER"
TextLabel47.TextSize = 9
TextLabel47.TextXAlignment = Enum.TextXAlignment.Left
TextLabel47.Parent = Frame143
TextLabel47.Size = UDim2.fromOffset(34, 20)
TextLabel47.Position = UDim2.fromOffset(2, 0)
local Frame144 = Instance.new("Frame")
Frame144.Size = UDim2.new(1, -44, 0, 1)
Frame144.BorderSizePixel = 0
Frame144.Position = UDim2.fromOffset(44, 10)
Frame144.Parent = Frame143
Frame144.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient81 = Instance.new("UIGradient")
UIGradient81.Rotation = 0
UIGradient81.Parent = Frame144
UIGradient81.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient81.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local Frame145 = Instance.new("Frame")
Frame145.BackgroundTransparency = 0.1
Frame145.Size = UDim2.new(1, 0, 0, 46)
Frame145.BorderSizePixel = 0
Frame145.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame145.Parent = ScrollingFrame2
local UICorner137 = Instance.new("UICorner")
UICorner137.CornerRadius = UDim.new(0, 12)
UICorner137.Parent = Frame145
local UIStroke41 = Instance.new("UIStroke")
UIStroke41.Thickness = 1
UIStroke41.Transparency = 0.92
UIStroke41.Color = Color3.fromRGB(246, 247, 255)
UIStroke41.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke41.Parent = Frame145
local Frame146 = Instance.new("Frame")
Frame146.Size = UDim2.new(0, 3, 1, -18)
Frame146.BorderSizePixel = 0
Frame146.Position = UDim2.fromOffset(0, 9)
Frame146.Parent = Frame145
local UICorner138 = Instance.new("UICorner")
UICorner138.CornerRadius = UDim.new(0, 2)
UICorner138.Parent = Frame146
Frame146.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient82 = Instance.new("UIGradient")
UIGradient82.Rotation = 90
UIGradient82.Parent = Frame146
UIGradient82.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel48 = Instance.new("TextLabel")
TextLabel48.Font = Enum.Font.GothamBold
TextLabel48.BackgroundTransparency = 1
TextLabel48.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel48.Text = "Ultra AntiLag"
TextLabel48.TextSize = 12
TextLabel48.TextXAlignment = Enum.TextXAlignment.Left
TextLabel48.Parent = Frame145
TextLabel48.Size = UDim2.new(1, -72, 0, 18)
TextLabel48.Position = UDim2.fromOffset(14, 6)
local TextLabel49 = Instance.new("TextLabel")
TextLabel49.Font = Enum.Font.GothamMedium
TextLabel49.BackgroundTransparency = 1
TextLabel49.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel49.Text = "no particles / shadows / post-fx / terrain deco"
TextLabel49.TextSize = 9
TextLabel49.TextXAlignment = Enum.TextXAlignment.Left
TextLabel49.Parent = Frame145
TextLabel49.Size = UDim2.new(1, -72, 0, 13)
TextLabel49.Position = UDim2.fromOffset(14, 25)
local Frame147 = Instance.new("Frame")
Frame147.AnchorPoint = Vector2.new(1, 0.5)
Frame147.Position = UDim2.new(1, -12, 0.5, 0)
Frame147.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame147.BorderSizePixel = 0
Frame147.Size = UDim2.fromOffset(40, 21)
Frame147.Parent = Frame145
local UICorner139 = Instance.new("UICorner")
UICorner139.CornerRadius = UDim.new(0, 11)
UICorner139.Parent = Frame147
local Frame148 = Instance.new("Frame")
Frame148.AnchorPoint = Vector2.new(0, 0.5)
Frame148.Position = UDim2.new(0, 3, 0.5, 0)
Frame148.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame148.BorderSizePixel = 0
Frame148.Size = UDim2.fromOffset(15, 15)
Frame148.Parent = Frame147
local UICorner140 = Instance.new("UICorner")
UICorner140.CornerRadius = UDim.new(0, 8)
UICorner140.Parent = Frame148
local UIStroke42 = Instance.new("UIStroke")
UIStroke42.Thickness = 3
UIStroke42.Transparency = 1
UIStroke42.Color = Color3.fromRGB(246, 247, 255)
UIStroke42.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke42.Parent = Frame148
local TextButton23 = Instance.new("TextButton")
TextButton23.BackgroundTransparency = 1
TextButton23.Text = ""
TextButton23.ZIndex = 5
TextButton23.Size = UDim2.fromScale(1, 1)
TextButton23.Parent = Frame145
local tween197 = TweenService:Create(UIStroke41, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.52, 0.55, 1), Transparency = 0.6 })
tween197:Play()
end)
local tween198 = TweenService:Create(UIStroke41, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween198:Play()
end)
TextButton23.MouseButton1Click:Connect(function()
    Frame146.BackgroundTransparency = 0.85
    UIStroke42.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween199 = TweenService:Create(Frame147, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween199:Play()
    local tween200 = TweenService:Create(Frame148, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween200:Play()
    local tween201 = TweenService:Create(UIStroke42, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween201:Play()
    task.spawn(function(...)
        Lighting.GlobalShadows = Lighting.GlobalShadows
        Lighting.FogEnd = 0
        Lighting.FogStart = 0
        local result6 = settings()
        result6.Rendering.QualityLevel = result3.Rendering.QualityLevel
        v8.Enabled = v8.Enabled
        Clouds.Enabled = Clouds.Enabled
        workspace.Terrain.Decoration = workspace.Terrain.Decoration
        v7.Enabled = v7.Enabled
        connection2:Disconnect()
        connection3:Disconnect()
        TextLabel18.Text = "AntiLag restored"
        TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
        Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
        local TextLabel118 = Instance.new("TextLabel")
        TextLabel118.Font = Enum.Font.GothamMedium
        TextLabel118.BackgroundTransparency = 1
        TextLabel118.TextColor3 = Color3.fromRGB(152, 156, 182)
        TextLabel118.Text = "23:00:29  AntiLag restored"
        TextLabel118.TextSize = 10
        TextLabel118.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel118.Parent = ScrollingFrame5
        TextLabel118.LayoutOrder = -13
        TextLabel118.TextTruncate = Enum.TextTruncate.AtEnd
        TextLabel118.Size = UDim2.new(1, 0, 0, 13)
    end)
    TextLabel18.Text = "Ultra AntiLag OFF"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel119 = Instance.new("TextLabel")
    TextLabel119.Font = Enum.Font.GothamMedium
    TextLabel119.BackgroundTransparency = 1
    TextLabel119.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel119.Text = "23:00:29  Ultra AntiLag OFF"
    TextLabel119.TextSize = 10
    TextLabel119.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel119.Parent = ScrollingFrame5
    TextLabel119.LayoutOrder = -14
    TextLabel119.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel119.Size = UDim2.new(1, 0, 0, 13)
end)
Frame146.BackgroundTransparency = 0.85
UIStroke42.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame147.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame148.Position = UDim2.new(0, 3, 0.5, 0)
UIStroke42.Transparency = 1
local Frame149 = Instance.new("Frame")
Frame149.BackgroundTransparency = 0.1
Frame149.Size = UDim2.new(1, 0, 0, 46)
Frame149.BorderSizePixel = 0
Frame149.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame149.Parent = ScrollingFrame2
local UICorner141 = Instance.new("UICorner")
UICorner141.CornerRadius = UDim.new(0, 12)
UICorner141.Parent = Frame149
local UIStroke43 = Instance.new("UIStroke")
UIStroke43.Thickness = 1
UIStroke43.Transparency = 0.92
UIStroke43.Color = Color3.fromRGB(246, 247, 255)
UIStroke43.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke43.Parent = Frame149
local Frame150 = Instance.new("Frame")
Frame150.Size = UDim2.new(0, 3, 1, -18)
Frame150.BorderSizePixel = 0
Frame150.Position = UDim2.fromOffset(0, 9)
Frame150.Parent = Frame149
local UICorner142 = Instance.new("UICorner")
UICorner142.CornerRadius = UDim.new(0, 2)
UICorner142.Parent = Frame150
Frame150.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient83 = Instance.new("UIGradient")
UIGradient83.Rotation = 90
UIGradient83.Parent = Frame150
UIGradient83.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel50 = Instance.new("TextLabel")
TextLabel50.Font = Enum.Font.GothamBold
TextLabel50.BackgroundTransparency = 1
TextLabel50.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel50.Text = "Flat Materials"
TextLabel50.TextSize = 12
TextLabel50.TextXAlignment = Enum.TextXAlignment.Left
TextLabel50.Parent = Frame149
TextLabel50.Size = UDim2.new(1, -72, 0, 18)
TextLabel50.Position = UDim2.fromOffset(14, 6)
local TextLabel51 = Instance.new("TextLabel")
TextLabel51.Font = Enum.Font.GothamMedium
TextLabel51.BackgroundTransparency = 1
TextLabel51.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel51.Text = "every part -> SmoothPlastic (big GPU win)"
TextLabel51.TextSize = 9
TextLabel51.TextXAlignment = Enum.TextXAlignment.Left
TextLabel51.Parent = Frame149
TextLabel51.Size = UDim2.new(1, -72, 0, 13)
TextLabel51.Position = UDim2.fromOffset(14, 25)
local Frame151 = Instance.new("Frame")
Frame151.AnchorPoint = Vector2.new(1, 0.5)
Frame151.Position = UDim2.new(1, -12, 0.5, 0)
Frame151.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame151.BorderSizePixel = 0
Frame151.Size = UDim2.fromOffset(40, 21)
Frame151.Parent = Frame149
local UICorner143 = Instance.new("UICorner")
UICorner143.CornerRadius = UDim.new(0, 11)
UICorner143.Parent = Frame151
local Frame152 = Instance.new("Frame")
Frame152.AnchorPoint = Vector2.new(0, 0.5)
Frame152.Position = UDim2.new(0, 3, 0.5, 0)
Frame152.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame152.BorderSizePixel = 0
Frame152.Size = UDim2.fromOffset(15, 15)
Frame152.Parent = Frame151
local UICorner144 = Instance.new("UICorner")
UICorner144.CornerRadius = UDim.new(0, 8)
UICorner144.Parent = Frame152
local UIStroke44 = Instance.new("UIStroke")
UIStroke44.Thickness = 3
UIStroke44.Transparency = 1
UIStroke44.Color = Color3.fromRGB(246, 247, 255)
UIStroke44.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke44.Parent = Frame152
local TextButton24 = Instance.new("TextButton")
TextButton24.BackgroundTransparency = 1
TextButton24.Text = ""
TextButton24.ZIndex = 5
TextButton24.Size = UDim2.fromScale(1, 1)
TextButton24.Parent = Frame149
local tween202 = TweenService:Create(UIStroke43, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.52, 0.55, 1), Transparency = 0.6 })
tween202:Play()
end)
local tween203 = TweenService:Create(UIStroke43, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween203:Play()
end)
TextButton24.MouseButton1Click:Connect(function()
    Frame150.BackgroundTransparency = 0.85
    UIStroke44.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween204 = TweenService:Create(Frame151, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween204:Play()
    local tween205 = TweenService:Create(Frame152, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween205:Play()
    local tween206 = TweenService:Create(UIStroke44, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween206:Play()
    task.spawn(function(...)
    end, {})
    TextLabel18.Text = "Flat Materials OFF"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel120 = Instance.new("TextLabel")
    TextLabel120.Font = Enum.Font.GothamMedium
    TextLabel120.BackgroundTransparency = 1
    TextLabel120.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel120.Text = "23:00:29  Flat Materials OFF"
    TextLabel120.TextSize = 10
    TextLabel120.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel120.Parent = ScrollingFrame5
    TextLabel120.LayoutOrder = -15
    TextLabel120.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel120.Size = UDim2.new(1, 0, 0, 13)
end)
Frame150.BackgroundTransparency = 0.85
UIStroke44.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame151.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame152.Position = UDim2.new(0, 3, 0.5, 0)
UIStroke44.Transparency = 1
local Frame153 = Instance.new("Frame")
Frame153.BackgroundTransparency = 0.1
Frame153.Size = UDim2.new(1, 0, 0, 46)
Frame153.BorderSizePixel = 0
Frame153.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame153.Parent = ScrollingFrame2
local UICorner145 = Instance.new("UICorner")
UICorner145.CornerRadius = UDim.new(0, 12)
UICorner145.Parent = Frame153
local UIStroke45 = Instance.new("UIStroke")
UIStroke45.Thickness = 1
UIStroke45.Transparency = 0.92
UIStroke45.Color = Color3.fromRGB(246, 247, 255)
UIStroke45.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke45.Parent = Frame153
local Frame154 = Instance.new("Frame")
Frame154.Size = UDim2.new(0, 3, 1, -18)
Frame154.BorderSizePixel = 0
Frame154.Position = UDim2.fromOffset(0, 9)
Frame154.Parent = Frame153
local UICorner146 = Instance.new("UICorner")
UICorner146.CornerRadius = UDim.new(0, 2)
UICorner146.Parent = Frame154
Frame154.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient84 = Instance.new("UIGradient")
UIGradient84.Rotation = 90
UIGradient84.Parent = Frame154
UIGradient84.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel52 = Instance.new("TextLabel")
TextLabel52.Font = Enum.Font.GothamBold
TextLabel52.BackgroundTransparency = 1
TextLabel52.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel52.Text = "Hide Textures"
TextLabel52.TextSize = 12
TextLabel52.TextXAlignment = Enum.TextXAlignment.Left
TextLabel52.Parent = Frame153
TextLabel52.Size = UDim2.new(1, -72, 0, 18)
TextLabel52.Position = UDim2.fromOffset(14, 6)
local TextLabel53 = Instance.new("TextLabel")
TextLabel53.Font = Enum.Font.GothamMedium
TextLabel53.BackgroundTransparency = 1
TextLabel53.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel53.Text = "decals & textures invisible"
TextLabel53.TextSize = 9
TextLabel53.TextXAlignment = Enum.TextXAlignment.Left
TextLabel53.Parent = Frame153
TextLabel53.Size = UDim2.new(1, -72, 0, 13)
TextLabel53.Position = UDim2.fromOffset(14, 25)
local Frame155 = Instance.new("Frame")
Frame155.AnchorPoint = Vector2.new(1, 0.5)
Frame155.Position = UDim2.new(1, -12, 0.5, 0)
Frame155.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame155.BorderSizePixel = 0
Frame155.Size = UDim2.fromOffset(40, 21)
Frame155.Parent = Frame153
local UICorner147 = Instance.new("UICorner")
UICorner147.CornerRadius = UDim.new(0, 11)
UICorner147.Parent = Frame155
local Frame156 = Instance.new("Frame")
Frame156.AnchorPoint = Vector2.new(0, 0.5)
Frame156.Position = UDim2.new(0, 3, 0.5, 0)
Frame156.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame156.BorderSizePixel = 0
Frame156.Size = UDim2.fromOffset(15, 15)
Frame156.Parent = Frame155
local UICorner148 = Instance.new("UICorner")
UICorner148.CornerRadius = UDim.new(0, 8)
UICorner148.Parent = Frame156
local UIStroke46 = Instance.new("UIStroke")
UIStroke46.Thickness = 3
UIStroke46.Transparency = 1
UIStroke46.Color = Color3.fromRGB(246, 247, 255)
UIStroke46.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke46.Parent = Frame156
local TextButton25 = Instance.new("TextButton")
TextButton25.BackgroundTransparency = 1
TextButton25.Text = ""
TextButton25.ZIndex = 5
TextButton25.Size = UDim2.fromScale(1, 1)
TextButton25.Parent = Frame153
local tween207 = TweenService:Create(UIStroke45, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.52, 0.55, 1), Transparency = 0.6 })
tween207:Play()
end)
local tween208 = TweenService:Create(UIStroke45, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween208:Play()
end)
TextButton25.MouseButton1Click:Connect(function()
    Frame154.BackgroundTransparency = 0.85
    UIStroke46.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween209 = TweenService:Create(Frame155, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween209:Play()
    local tween210 = TweenService:Create(Frame156, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween210:Play()
    local tween211 = TweenService:Create(UIStroke46, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween211:Play()
    task.spawn(function(...)
    end, {})
    TextLabel18.Text = "Hide Textures OFF"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel121 = Instance.new("TextLabel")
    TextLabel121.Font = Enum.Font.GothamMedium
    TextLabel121.BackgroundTransparency = 1
    TextLabel121.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel121.Text = "23:00:29  Hide Textures OFF"
    TextLabel121.TextSize = 10
    TextLabel121.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel121.Parent = ScrollingFrame5
    TextLabel121.LayoutOrder = -16
    TextLabel121.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel121.Size = UDim2.new(1, 0, 0, 13)
end)
Frame154.BackgroundTransparency = 0.85
UIStroke46.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame155.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame156.Position = UDim2.new(0, 3, 0.5, 0)
UIStroke46.Transparency = 1
local Frame157 = Instance.new("Frame")
Frame157.BackgroundTransparency = 0.1
Frame157.Size = UDim2.new(1, 0, 0, 46)
Frame157.BorderSizePixel = 0
Frame157.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame157.Parent = ScrollingFrame2
local UICorner149 = Instance.new("UICorner")
UICorner149.CornerRadius = UDim.new(0, 12)
UICorner149.Parent = Frame157
local UIStroke47 = Instance.new("UIStroke")
UIStroke47.Thickness = 1
UIStroke47.Transparency = 0.92
UIStroke47.Color = Color3.fromRGB(246, 247, 255)
UIStroke47.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke47.Parent = Frame157
local Frame158 = Instance.new("Frame")
Frame158.Size = UDim2.new(0, 3, 1, -18)
Frame158.BorderSizePixel = 0
Frame158.Position = UDim2.fromOffset(0, 9)
Frame158.Parent = Frame157
local UICorner150 = Instance.new("UICorner")
UICorner150.CornerRadius = UDim.new(0, 2)
UICorner150.Parent = Frame158
Frame158.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient85 = Instance.new("UIGradient")
UIGradient85.Rotation = 90
UIGradient85.Parent = Frame158
UIGradient85.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel54 = Instance.new("TextLabel")
TextLabel54.Font = Enum.Font.GothamBold
TextLabel54.BackgroundTransparency = 1
TextLabel54.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel54.Text = "Mute World Sounds"
TextLabel54.TextSize = 12
TextLabel54.TextXAlignment = Enum.TextXAlignment.Left
TextLabel54.Parent = Frame157
TextLabel54.Size = UDim2.new(1, -72, 0, 18)
TextLabel54.Position = UDim2.fromOffset(14, 6)
local TextLabel55 = Instance.new("TextLabel")
TextLabel55.Font = Enum.Font.GothamMedium
TextLabel55.BackgroundTransparency = 1
TextLabel55.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel55.Text = "silence every sound in workspace"
TextLabel55.TextSize = 9
TextLabel55.TextXAlignment = Enum.TextXAlignment.Left
TextLabel55.Parent = Frame157
TextLabel55.Size = UDim2.new(1, -72, 0, 13)
TextLabel55.Position = UDim2.fromOffset(14, 25)
local Frame159 = Instance.new("Frame")
Frame159.AnchorPoint = Vector2.new(1, 0.5)
Frame159.Position = UDim2.new(1, -12, 0.5, 0)
Frame159.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame159.BorderSizePixel = 0
Frame159.Size = UDim2.fromOffset(40, 21)
Frame159.Parent = Frame157
local UICorner151 = Instance.new("UICorner")
UICorner151.CornerRadius = UDim.new(0, 11)
UICorner151.Parent = Frame159
local Frame160 = Instance.new("Frame")
Frame160.AnchorPoint = Vector2.new(0, 0.5)
Frame160.Position = UDim2.new(0, 3, 0.5, 0)
Frame160.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame160.BorderSizePixel = 0
Frame160.Size = UDim2.fromOffset(15, 15)
Frame160.Parent = Frame159
local UICorner152 = Instance.new("UICorner")
UICorner152.CornerRadius = UDim.new(0, 8)
UICorner152.Parent = Frame160
local UIStroke48 = Instance.new("UIStroke")
UIStroke48.Thickness = 3
UIStroke48.Transparency = 1
UIStroke48.Color = Color3.fromRGB(246, 247, 255)
UIStroke48.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke48.Parent = Frame160
local TextButton26 = Instance.new("TextButton")
TextButton26.BackgroundTransparency = 1
TextButton26.Text = ""
TextButton26.ZIndex = 5
TextButton26.Size = UDim2.fromScale(1, 1)
TextButton26.Parent = Frame157
local tween212 = TweenService:Create(UIStroke47, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.52, 0.55, 1), Transparency = 0.6 })
tween212:Play()
end)
local tween213 = TweenService:Create(UIStroke47, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween213:Play()
end)
TextButton26.MouseButton1Click:Connect(function()
    Frame158.BackgroundTransparency = 0.85
    UIStroke48.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween214 = TweenService:Create(Frame159, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween214:Play()
    local tween215 = TweenService:Create(Frame160, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween215:Play()
    local tween216 = TweenService:Create(UIStroke48, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween216:Play()
    task.spawn(function(...)
    end, {})
    connection4:Disconnect()
    TextLabel18.Text = "Mute World Sounds OFF"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel122 = Instance.new("TextLabel")
    TextLabel122.Font = Enum.Font.GothamMedium
    TextLabel122.BackgroundTransparency = 1
    TextLabel122.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel122.Text = "23:00:29  Mute World Sounds OFF"
    TextLabel122.TextSize = 10
    TextLabel122.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel122.Parent = ScrollingFrame5
    TextLabel122.LayoutOrder = -17
    TextLabel122.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel122.Size = UDim2.new(1, 0, 0, 13)
end)
Frame158.BackgroundTransparency = 0.85
UIStroke48.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame159.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame160.Position = UDim2.new(0, 3, 0.5, 0)
UIStroke48.Transparency = 1
local Frame161 = Instance.new("Frame")
Frame161.BackgroundTransparency = 0.1
Frame161.Size = UDim2.new(1, 0, 0, 46)
Frame161.BorderSizePixel = 0
Frame161.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame161.Parent = ScrollingFrame2
local UICorner153 = Instance.new("UICorner")
UICorner153.CornerRadius = UDim.new(0, 12)
UICorner153.Parent = Frame161
local UIStroke49 = Instance.new("UIStroke")
UIStroke49.Thickness = 1
UIStroke49.Transparency = 0.92
UIStroke49.Color = Color3.fromRGB(246, 247, 255)
UIStroke49.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke49.Parent = Frame161
local Frame162 = Instance.new("Frame")
Frame162.Size = UDim2.new(0, 3, 1, -18)
Frame162.BorderSizePixel = 0
Frame162.Position = UDim2.fromOffset(0, 9)
Frame162.Parent = Frame161
local UICorner154 = Instance.new("UICorner")
UICorner154.CornerRadius = UDim.new(0, 2)
UICorner154.Parent = Frame162
Frame162.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient86 = Instance.new("UIGradient")
UIGradient86.Rotation = 90
UIGradient86.Parent = Frame162
UIGradient86.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel56 = Instance.new("TextLabel")
TextLabel56.Font = Enum.Font.GothamBold
TextLabel56.BackgroundTransparency = 1
TextLabel56.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel56.Text = "Hide Other Players"
TextLabel56.TextSize = 12
TextLabel56.TextXAlignment = Enum.TextXAlignment.Left
TextLabel56.Parent = Frame161
TextLabel56.Size = UDim2.new(1, -72, 0, 18)
TextLabel56.Position = UDim2.fromOffset(14, 6)
local TextLabel57 = Instance.new("TextLabel")
TextLabel57.Font = Enum.Font.GothamMedium
TextLabel57.BackgroundTransparency = 1
TextLabel57.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel57.Text = "others' characters hidden locally"
TextLabel57.TextSize = 9
TextLabel57.TextXAlignment = Enum.TextXAlignment.Left
TextLabel57.Parent = Frame161
TextLabel57.Size = UDim2.new(1, -72, 0, 13)
TextLabel57.Position = UDim2.fromOffset(14, 25)
local Frame163 = Instance.new("Frame")
Frame163.AnchorPoint = Vector2.new(1, 0.5)
Frame163.Position = UDim2.new(1, -12, 0.5, 0)
Frame163.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame163.BorderSizePixel = 0
Frame163.Size = UDim2.fromOffset(40, 21)
Frame163.Parent = Frame161
local UICorner155 = Instance.new("UICorner")
UICorner155.CornerRadius = UDim.new(0, 11)
UICorner155.Parent = Frame163
local Frame164 = Instance.new("Frame")
Frame164.AnchorPoint = Vector2.new(0, 0.5)
Frame164.Position = UDim2.new(0, 3, 0.5, 0)
Frame164.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame164.BorderSizePixel = 0
Frame164.Size = UDim2.fromOffset(15, 15)
Frame164.Parent = Frame163
local UICorner156 = Instance.new("UICorner")
UICorner156.CornerRadius = UDim.new(0, 8)
UICorner156.Parent = Frame164
local UIStroke50 = Instance.new("UIStroke")
UIStroke50.Thickness = 3
UIStroke50.Transparency = 1
UIStroke50.Color = Color3.fromRGB(246, 247, 255)
UIStroke50.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke50.Parent = Frame164
local TextButton27 = Instance.new("TextButton")
TextButton27.BackgroundTransparency = 1
TextButton27.Text = ""
TextButton27.ZIndex = 5
TextButton27.Size = UDim2.fromScale(1, 1)
TextButton27.Parent = Frame161
local tween217 = TweenService:Create(UIStroke49, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.52, 0.55, 1), Transparency = 0.6 })
tween217:Play()
end)
local tween218 = TweenService:Create(UIStroke49, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween218:Play()
end)
TextButton27.MouseButton1Click:Connect(function()
    Frame162.BackgroundTransparency = 0.85
    UIStroke50.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween219 = TweenService:Create(Frame163, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween219:Play()
    local tween220 = TweenService:Create(Frame164, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween220:Play()
    local tween221 = TweenService:Create(UIStroke50, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween221:Play()
    connection5:Disconnect()
    connection6:Disconnect()
    task.spawn(function(...)
    end, {})
    TextLabel18.Text = "Hide Other Players OFF"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel123 = Instance.new("TextLabel")
    TextLabel123.Font = Enum.Font.GothamMedium
    TextLabel123.BackgroundTransparency = 1
    TextLabel123.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel123.Text = "23:00:29  Hide Other Players OFF"
    TextLabel123.TextSize = 10
    TextLabel123.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel123.Parent = ScrollingFrame5
    TextLabel123.LayoutOrder = -18
    TextLabel123.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel123.Size = UDim2.new(1, 0, 0, 13)
end)
Frame162.BackgroundTransparency = 0.85
UIStroke50.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame163.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame164.Position = UDim2.new(0, 3, 0.5, 0)
UIStroke50.Transparency = 1
local Frame165 = Instance.new("Frame")
Frame165.BackgroundTransparency = 1
Frame165.Size = UDim2.new(1, 0, 0, 20)
Frame165.Parent = ScrollingFrame2
TextService:GetTextSize("FPS", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel58 = Instance.new("TextLabel")
TextLabel58.Font = Enum.Font.GothamBlack
TextLabel58.BackgroundTransparency = 1
TextLabel58.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel58.Text = "FPS"
TextLabel58.TextSize = 9
TextLabel58.TextXAlignment = Enum.TextXAlignment.Left
TextLabel58.Parent = Frame165
TextLabel58.Size = UDim2.fromOffset(19, 20)
TextLabel58.Position = UDim2.fromOffset(2, 0)
local Frame166 = Instance.new("Frame")
Frame166.Size = UDim2.new(1, -29, 0, 1)
Frame166.BorderSizePixel = 0
Frame166.Position = UDim2.fromOffset(29, 10)
Frame166.Parent = Frame165
Frame166.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient87 = Instance.new("UIGradient")
UIGradient87.Rotation = 0
UIGradient87.Parent = Frame166
UIGradient87.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient87.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local Frame167 = Instance.new("Frame")
Frame167.BackgroundTransparency = 0.1
Frame167.Size = UDim2.new(1, 0, 0, 46)
Frame167.BorderSizePixel = 0
Frame167.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame167.Parent = ScrollingFrame2
local UICorner157 = Instance.new("UICorner")
UICorner157.CornerRadius = UDim.new(0, 12)
UICorner157.Parent = Frame167
local UIStroke51 = Instance.new("UIStroke")
UIStroke51.Thickness = 1
UIStroke51.Transparency = 0.92
UIStroke51.Color = Color3.fromRGB(246, 247, 255)
UIStroke51.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke51.Parent = Frame167
local Frame168 = Instance.new("Frame")
Frame168.Size = UDim2.new(0, 3, 1, -18)
Frame168.BorderSizePixel = 0
Frame168.Position = UDim2.fromOffset(0, 9)
Frame168.Parent = Frame167
local UICorner158 = Instance.new("UICorner")
UICorner158.CornerRadius = UDim.new(0, 2)
UICorner158.Parent = Frame168
Frame168.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient88 = Instance.new("UIGradient")
UIGradient88.Rotation = 90
UIGradient88.Parent = Frame168
UIGradient88.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel59 = Instance.new("TextLabel")
TextLabel59.Font = Enum.Font.GothamBold
TextLabel59.BackgroundTransparency = 1
TextLabel59.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel59.Text = "FPS Boost"
TextLabel59.TextSize = 12
TextLabel59.TextXAlignment = Enum.TextXAlignment.Left
TextLabel59.Parent = Frame167
TextLabel59.Size = UDim2.new(1, -72, 0, 18)
TextLabel59.Position = UDim2.fromOffset(14, 6)
local TextLabel60 = Instance.new("TextLabel")
TextLabel60.Font = Enum.Font.GothamMedium
TextLabel60.BackgroundTransparency = 1
TextLabel60.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel60.Text = "unlock FPS cap + low mesh detail"
TextLabel60.TextSize = 9
TextLabel60.TextXAlignment = Enum.TextXAlignment.Left
TextLabel60.Parent = Frame167
TextLabel60.Size = UDim2.new(1, -72, 0, 13)
TextLabel60.Position = UDim2.fromOffset(14, 25)
local Frame169 = Instance.new("Frame")
Frame169.AnchorPoint = Vector2.new(1, 0.5)
Frame169.Position = UDim2.new(1, -12, 0.5, 0)
Frame169.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame169.BorderSizePixel = 0
Frame169.Size = UDim2.fromOffset(40, 21)
Frame169.Parent = Frame167
local UICorner159 = Instance.new("UICorner")
UICorner159.CornerRadius = UDim.new(0, 11)
UICorner159.Parent = Frame169
local Frame170 = Instance.new("Frame")
Frame170.AnchorPoint = Vector2.new(0, 0.5)
Frame170.Position = UDim2.new(0, 3, 0.5, 0)
Frame170.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame170.BorderSizePixel = 0
Frame170.Size = UDim2.fromOffset(15, 15)
Frame170.Parent = Frame169
local UICorner160 = Instance.new("UICorner")
UICorner160.CornerRadius = UDim.new(0, 8)
UICorner160.Parent = Frame170
local UIStroke52 = Instance.new("UIStroke")
UIStroke52.Thickness = 3
UIStroke52.Transparency = 1
UIStroke52.Color = Color3.fromRGB(246, 247, 255)
UIStroke52.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke52.Parent = Frame170
local TextButton28 = Instance.new("TextButton")
TextButton28.BackgroundTransparency = 1
TextButton28.Text = ""
TextButton28.ZIndex = 5
TextButton28.Size = UDim2.fromScale(1, 1)
TextButton28.Parent = Frame167
local tween222 = TweenService:Create(UIStroke51, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.52, 0.55, 1), Transparency = 0.6 })
tween222:Play()
end)
local tween223 = TweenService:Create(UIStroke51, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween223:Play()
end)
TextButton28.MouseButton1Click:Connect(function()
    Frame168.BackgroundTransparency = 0.85
    UIStroke52.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween224 = TweenService:Create(Frame169, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween224:Play()
    local tween225 = TweenService:Create(Frame170, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween225:Play()
    local tween226 = TweenService:Create(UIStroke52, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween226:Play()
    setfpscap(60)
    local result7 = settings()
    result7.Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.DistanceBased
    MaterialService.Use2022Materials = true
    TextLabel18.Text = "FPS boost OFF"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel124 = Instance.new("TextLabel")
    TextLabel124.Font = Enum.Font.GothamMedium
    TextLabel124.BackgroundTransparency = 1
    TextLabel124.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel124.Text = "23:00:29  FPS boost OFF"
    TextLabel124.TextSize = 10
    TextLabel124.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel124.Parent = ScrollingFrame5
    TextLabel124.LayoutOrder = -19
    TextLabel124.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel124.Size = UDim2.new(1, 0, 0, 13)
    TextLabel18.Text = "FPS Boost OFF"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel125 = Instance.new("TextLabel")
    TextLabel125.Font = Enum.Font.GothamMedium
    TextLabel125.BackgroundTransparency = 1
    TextLabel125.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel125.Text = "23:00:29  FPS Boost OFF"
    TextLabel125.TextSize = 10
    TextLabel125.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel125.Parent = ScrollingFrame5
    TextLabel125.LayoutOrder = -20
    TextLabel125.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel125.Size = UDim2.new(1, 0, 0, 13)
end)
Frame168.BackgroundTransparency = 0.85
UIStroke52.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame169.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame170.Position = UDim2.new(0, 3, 0.5, 0)
UIStroke52.Transparency = 1
local Frame171 = Instance.new("Frame")
Frame171.BackgroundTransparency = 0.1
Frame171.Size = UDim2.new(1, 0, 0, 48)
Frame171.BorderSizePixel = 0
Frame171.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame171.Parent = ScrollingFrame2
local UICorner161 = Instance.new("UICorner")
UICorner161.CornerRadius = UDim.new(0, 12)
UICorner161.Parent = Frame171
local UIStroke53 = Instance.new("UIStroke")
UIStroke53.Thickness = 1
UIStroke53.Transparency = 0.92
UIStroke53.Color = Color3.fromRGB(246, 247, 255)
UIStroke53.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke53.Parent = Frame171
local Frame172 = Instance.new("Frame")
Frame172.Size = UDim2.new(0, 3, 1, -18)
Frame172.BorderSizePixel = 0
Frame172.Position = UDim2.fromOffset(0, 9)
Frame172.Parent = Frame171
local UICorner162 = Instance.new("UICorner")
UICorner162.CornerRadius = UDim.new(0, 2)
UICorner162.Parent = Frame172
Frame172.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient89 = Instance.new("UIGradient")
UIGradient89.Rotation = 90
UIGradient89.Parent = Frame172
UIGradient89.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel61 = Instance.new("TextLabel")
TextLabel61.Font = Enum.Font.GothamBold
TextLabel61.BackgroundTransparency = 1
TextLabel61.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel61.Text = "FPS CAP"
TextLabel61.TextSize = 10
TextLabel61.TextXAlignment = Enum.TextXAlignment.Left
TextLabel61.Parent = Frame171
TextLabel61.Size = UDim2.new(0.6, 0, 0, 14)
TextLabel61.Position = UDim2.fromOffset(14, 6)
local TextLabel62 = Instance.new("TextLabel")
TextLabel62.Font = Enum.Font.GothamBlack
TextLabel62.BackgroundTransparency = 1
TextLabel62.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel62.Text = ""
TextLabel62.TextSize = 11
TextLabel62.TextXAlignment = Enum.TextXAlignment.Right
TextLabel62.Parent = Frame171
TextLabel62.Size = UDim2.new(0.6, 0, 0, 14)
TextLabel62.Position = UDim2.new(0.4, -12, 0, 6)
local Frame173 = Instance.new("Frame")
Frame173.Position = UDim2.fromOffset(16, 31)
Frame173.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame173.BorderSizePixel = 0
Frame173.Size = UDim2.new(1, -32, 0, 6)
Frame173.Parent = Frame171
local UICorner163 = Instance.new("UICorner")
UICorner163.CornerRadius = UDim.new(0, 3)
UICorner163.Parent = Frame173
local Frame174 = Instance.new("Frame")
Frame174.BorderSizePixel = 0
Frame174.Size = UDim2.new(0.5, 0, 1, 0)
Frame174.Parent = Frame173
local UICorner164 = Instance.new("UICorner")
UICorner164.CornerRadius = UDim.new(0, 3)
UICorner164.Parent = Frame174
Frame174.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient90 = Instance.new("UIGradient")
UIGradient90.Rotation = 0
UIGradient90.Parent = Frame174
UIGradient90.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame175 = Instance.new("Frame")
Frame175.AnchorPoint = Vector2.new(0.5, 0.5)
Frame175.Position = UDim2.new(0.5, 0, 0.5, 0)
Frame175.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame175.BorderSizePixel = 0
Frame175.Size = UDim2.fromOffset(14, 14)
Frame175.Parent = Frame173
local UICorner165 = Instance.new("UICorner")
UICorner165.CornerRadius = UDim.new(0, 7)
UICorner165.Parent = Frame175
local UIStroke54 = Instance.new("UIStroke")
UIStroke54.Thickness = 3
UIStroke54.Transparency = 0.6
UIStroke54.Color = Color3.fromRGB(246, 247, 255)
UIStroke54.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke54.Parent = Frame175
UIStroke54.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame174.Size = UDim2.new(0.34545454545454546, 0, 1, 0)
Frame175.Position = UDim2.new(0.34545454545454546, 0, 0.5, 0)
TextLabel62.Text = "144"
local TextButton29 = Instance.new("TextButton")
TextButton29.BackgroundTransparency = 1
TextButton29.Position = UDim2.fromOffset(6, 22)
TextButton29.Text = ""
TextButton29.ZIndex = 6
TextButton29.Size = UDim2.new(1, -12, 0, 24)
TextButton29.Parent = Frame171
TextButton29.InputBegan:Connect(function(input, gameProcessed)
end)
UserInputService.InputChanged:Connect(function(input2, gameProcessed2)
end)
UserInputService.InputEnded:Connect(function(input3, gameProcessed3)
end)
local Frame176 = Instance.new("Frame")
Frame176.BackgroundTransparency = 0.1
Frame176.Size = UDim2.new(1, 0, 0, 46)
Frame176.BorderSizePixel = 0
Frame176.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame176.Parent = ScrollingFrame2
local UICorner166 = Instance.new("UICorner")
UICorner166.CornerRadius = UDim.new(0, 12)
UICorner166.Parent = Frame176
local UIStroke55 = Instance.new("UIStroke")
UIStroke55.Thickness = 1
UIStroke55.Transparency = 0.92
UIStroke55.Color = Color3.fromRGB(246, 247, 255)
UIStroke55.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke55.Parent = Frame176
local Frame177 = Instance.new("Frame")
Frame177.Size = UDim2.new(0, 3, 1, -18)
Frame177.BorderSizePixel = 0
Frame177.Position = UDim2.fromOffset(0, 9)
Frame177.Parent = Frame176
local UICorner167 = Instance.new("UICorner")
UICorner167.CornerRadius = UDim.new(0, 2)
UICorner167.Parent = Frame177
Frame177.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient91 = Instance.new("UIGradient")
UIGradient91.Rotation = 90
UIGradient91.Parent = Frame177
UIGradient91.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel63 = Instance.new("TextLabel")
TextLabel63.Font = Enum.Font.GothamBold
TextLabel63.BackgroundTransparency = 1
TextLabel63.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel63.Text = "3D Render OFF (AFK)"
TextLabel63.TextSize = 12
TextLabel63.TextXAlignment = Enum.TextXAlignment.Left
TextLabel63.Parent = Frame176
TextLabel63.Size = UDim2.new(1, -72, 0, 18)
TextLabel63.Position = UDim2.fromOffset(14, 6)
local TextLabel64 = Instance.new("TextLabel")
TextLabel64.Font = Enum.Font.GothamMedium
TextLabel64.BackgroundTransparency = 1
TextLabel64.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel64.Text = "black screen, huge FPS gain while sniping"
TextLabel64.TextSize = 9
TextLabel64.TextXAlignment = Enum.TextXAlignment.Left
TextLabel64.Parent = Frame176
TextLabel64.Size = UDim2.new(1, -72, 0, 13)
TextLabel64.Position = UDim2.fromOffset(14, 25)
local Frame178 = Instance.new("Frame")
Frame178.AnchorPoint = Vector2.new(1, 0.5)
Frame178.Position = UDim2.new(1, -12, 0.5, 0)
Frame178.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame178.BorderSizePixel = 0
Frame178.Size = UDim2.fromOffset(40, 21)
Frame178.Parent = Frame176
local UICorner168 = Instance.new("UICorner")
UICorner168.CornerRadius = UDim.new(0, 11)
UICorner168.Parent = Frame178
local Frame179 = Instance.new("Frame")
Frame179.AnchorPoint = Vector2.new(0, 0.5)
Frame179.Position = UDim2.new(0, 3, 0.5, 0)
Frame179.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame179.BorderSizePixel = 0
Frame179.Size = UDim2.fromOffset(15, 15)
Frame179.Parent = Frame178
local UICorner169 = Instance.new("UICorner")
UICorner169.CornerRadius = UDim.new(0, 8)
UICorner169.Parent = Frame179
local UIStroke56 = Instance.new("UIStroke")
UIStroke56.Thickness = 3
UIStroke56.Transparency = 1
UIStroke56.Color = Color3.fromRGB(246, 247, 255)
UIStroke56.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke56.Parent = Frame179
local TextButton30 = Instance.new("TextButton")
TextButton30.BackgroundTransparency = 1
TextButton30.Text = ""
TextButton30.ZIndex = 5
TextButton30.Size = UDim2.fromScale(1, 1)
TextButton30.Parent = Frame176
local tween227 = TweenService:Create(UIStroke55, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.52, 0.55, 1), Transparency = 0.6 })
tween227:Play()
end)
local tween228 = TweenService:Create(UIStroke55, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween228:Play()
end)
TextButton30.MouseButton1Click:Connect(function()
    Frame177.BackgroundTransparency = 0
    UIStroke56.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween229 = TweenService:Create(Frame178, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1) })
    tween229:Play()
    local tween230 = TweenService:Create(Frame179, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(1, -18, 0.5, 0) })
    tween230:Play()
    local tween231 = TweenService:Create(UIStroke56, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.55 })
    tween231:Play()
    RunService:Set3dRenderingEnabled(false)
    TextLabel18.Text = "3D rendering OFF (AFK mode)"
    TextLabel18.TextColor3 = Color3.fromRGB(255, 208, 92)
    Frame39.BackgroundColor3 = Color3.fromRGB(255, 208, 92)
    local TextLabel126 = Instance.new("TextLabel")
    TextLabel126.Font = Enum.Font.GothamMedium
    TextLabel126.BackgroundTransparency = 1
    TextLabel126.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel126.Text = "23:00:29  3D rendering OFF (AFK mode)"
    TextLabel126.TextSize = 10
    TextLabel126.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel126.Parent = ScrollingFrame5
    TextLabel126.LayoutOrder = -21
    TextLabel126.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel126.Size = UDim2.new(1, 0, 0, 13)
    TextLabel18.Text = "3D Render OFF (AFK) ON"
    TextLabel18.TextColor3 = Color3.fromRGB(64, 232, 150)
    Frame39.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    local TextLabel127 = Instance.new("TextLabel")
    TextLabel127.Font = Enum.Font.GothamMedium
    TextLabel127.BackgroundTransparency = 1
    TextLabel127.TextColor3 = Color3.fromRGB(64, 232, 150)
    TextLabel127.Text = "23:00:29  3D Render OFF (AFK) ON"
    TextLabel127.TextSize = 10
    TextLabel127.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel127.Parent = ScrollingFrame5
    TextLabel127.LayoutOrder = -22
    TextLabel127.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel127.Size = UDim2.new(1, 0, 0, 13)
end)
Frame177.BackgroundTransparency = 0.85
UIStroke56.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame178.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame179.Position = UDim2.new(0, 3, 0.5, 0)
UIStroke56.Transparency = 1
local TextButton31 = Instance.new("TextButton")
TextButton31.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton31.Font = Enum.Font.GothamBlack
TextButton31.BorderSizePixel = 0
TextButton31.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton31.Text = "RESTORE EVERYTHING"
TextButton31.TextSize = 10
TextButton31.AutoButtonColor = false
TextButton31.Parent = ScrollingFrame2
TextButton31.TextSize = 11
TextButton31.Size = UDim2.new(1, 0, 0, 34)
local UICorner170 = Instance.new("UICorner")
UICorner170.CornerRadius = UDim.new(0, 10)
UICorner170.Parent = TextButton31
local UIStroke57 = Instance.new("UIStroke")
UIStroke57.Thickness = 1
UIStroke57.Transparency = 0.9
UIStroke57.Color = Color3.fromRGB(246, 247, 255)
UIStroke57.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke57.Parent = TextButton31
local UIScale15 = TextButton31:FindFirstChildOfClass("UIScale")
local tween232 = TweenService:Create(UIScale15, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween232:Play()
end)
local tween233 = TweenService:Create(UIScale15, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween233:Play()
end)
TextButton31.MouseButton1Down:Connect(function(x14, y14)
    local tween234 = TweenService:Create(UIScale15, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween234:Play()
end)
local tween235 = TweenService:Create(UIScale15, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween235:Play()
end)
TextButton31.MouseButton1Click:Connect(function()
    local Frame277 = Instance.new("Frame")
    Frame277.BackgroundTransparency = 0.7
    Frame277.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame277.ZIndex = 20
    Frame277.BorderSizePixel = 0
    Frame277.Size = UDim2.fromScale(1, 1)
    Frame277.Parent = TextButton31
    local UICorner286 = Instance.new("UICorner")
    UICorner286.CornerRadius = UDim.new(0, 10)
    UICorner286.Parent = Frame277
    local tween236 = TweenService:Create(Frame277, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween236:Play()
    task.delay(0.38, function(...)
    end)
    Frame146.BackgroundTransparency = 0.85
    UIStroke42.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween237 = TweenService:Create(Frame147, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween237:Play()
    local tween238 = TweenService:Create(Frame148, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween238:Play()
    local tween239 = TweenService:Create(UIStroke42, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween239:Play()
    Frame150.BackgroundTransparency = 0.85
    UIStroke44.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween240 = TweenService:Create(Frame151, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween240:Play()
    local tween241 = TweenService:Create(Frame152, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween241:Play()
    local tween242 = TweenService:Create(UIStroke44, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween242:Play()
    Frame154.BackgroundTransparency = 0.85
    UIStroke46.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween243 = TweenService:Create(Frame155, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween243:Play()
    local tween244 = TweenService:Create(Frame156, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween244:Play()
    local tween245 = TweenService:Create(UIStroke46, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween245:Play()
    Frame158.BackgroundTransparency = 0.85
    UIStroke48.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween246 = TweenService:Create(Frame159, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween246:Play()
    local tween247 = TweenService:Create(Frame160, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween247:Play()
    local tween248 = TweenService:Create(UIStroke48, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween248:Play()
    Frame162.BackgroundTransparency = 0.85
    UIStroke50.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween249 = TweenService:Create(Frame163, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween249:Play()
    local tween250 = TweenService:Create(Frame164, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween250:Play()
    local tween251 = TweenService:Create(UIStroke50, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween251:Play()
    Frame168.BackgroundTransparency = 0.85
    UIStroke52.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween252 = TweenService:Create(Frame169, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween252:Play()
    local tween253 = TweenService:Create(Frame170, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween253:Play()
    local tween254 = TweenService:Create(UIStroke52, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween254:Play()
    Frame177.BackgroundTransparency = 0.85
    UIStroke56.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween255 = TweenService:Create(Frame178, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween255:Play()
    local tween256 = TweenService:Create(Frame179, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween256:Play()
    local tween257 = TweenService:Create(UIStroke56, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween257:Play()
    RunService:Set3dRenderingEnabled(true)
    setfpscap(60)
    local result8 = settings()
    result8.Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.DistanceBased
    MaterialService.Use2022Materials = true
    TextLabel18.Text = "FPS boost OFF"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel128 = Instance.new("TextLabel")
    TextLabel128.Font = Enum.Font.GothamMedium
    TextLabel128.BackgroundTransparency = 1
    TextLabel128.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel128.Text = "23:00:29  FPS boost OFF"
    TextLabel128.TextSize = 10
    TextLabel128.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel128.Parent = ScrollingFrame5
    TextLabel128.LayoutOrder = -23
    TextLabel128.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel128.Size = UDim2.new(1, 0, 0, 13)
    Frame187.BackgroundTransparency = 0.85
    UIStroke62.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween258 = TweenService:Create(Frame188, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween258:Play()
    local tween259 = TweenService:Create(Frame189, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween259:Play()
    local tween260 = TweenService:Create(UIStroke62, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween260:Play()
    local Frame278 = Instance.new("Frame")
    Frame278.LayoutOrder = 5
    Frame278.BackgroundTransparency = 1
    Frame278.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
    Frame278.BorderSizePixel = 0
    Frame278.Size = UDim2.fromOffset(260, 30)
    Frame278.Parent = Frame48
    local UICorner287 = Instance.new("UICorner")
    UICorner287.CornerRadius = UDim.new(0, 15)
    UICorner287.Parent = Frame278
    local UIStroke117 = Instance.new("UIStroke")
    UIStroke117.Thickness = 1.2
    UIStroke117.Transparency = 1
    UIStroke117.Color = Color3.fromRGB(64, 232, 150)
    UIStroke117.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke117.Parent = Frame278
    local Frame279 = Instance.new("Frame")
    Frame279.BackgroundTransparency = 1
    Frame279.Position = UDim2.fromOffset(10, 8)
    Frame279.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    Frame279.BorderSizePixel = 0
    Frame279.Size = UDim2.new(0, 3, 1, -16)
    Frame279.Parent = Frame278
    local UICorner288 = Instance.new("UICorner")
    UICorner288.CornerRadius = UDim.new(0, 2)
    UICorner288.Parent = Frame279
    local Frame280 = Instance.new("Frame")
    Frame280.BackgroundTransparency = 1
    Frame280.Position = UDim2.new(0, 16, 1, -4)
    Frame280.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    Frame280.BorderSizePixel = 0
    Frame280.Size = UDim2.new(1, -32, 0, 2)
    Frame280.Parent = Frame278
    local UICorner289 = Instance.new("UICorner")
    UICorner289.CornerRadius = UDim.new(0, 1)
    UICorner289.Parent = Frame280
    local TextLabel129 = Instance.new("TextLabel")
    TextLabel129.Font = Enum.Font.GothamBold
    TextLabel129.BackgroundTransparency = 1
    TextLabel129.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextLabel129.Text = "Everything restored"
    TextLabel129.TextSize = 11
    TextLabel129.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel129.Parent = Frame278
    TextLabel129.TextTransparency = 1
    TextLabel129.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel129.Size = UDim2.fromScale(1, 1)
    local tween261 = TweenService:Create(Frame278, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.04 })
    tween261:Play()
    local tween262 = TweenService:Create(UIStroke117, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.2 })
    tween262:Play()
    local tween263 = TweenService:Create(TextLabel129, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextTransparency = 0 })
    tween263:Play()
    local tween264 = TweenService:Create(Frame279, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
    tween264:Play()
    local tween265 = TweenService:Create(Frame280, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.3 })
    tween265:Play()
    local tween266 = TweenService:Create(Frame280, TweenInfo.new(2.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Size = UDim2.new(0, 0, 0, 2) })
    tween266:Play()
    task.delay(2.2, function(...)
    end)
end)
local Frame180 = Instance.new("Frame")
Frame180.BackgroundTransparency = 1
Frame180.Size = UDim2.new(1, 0, 0, 46)
Frame180.Parent = ScrollingFrame3
local UIListLayout9 = Instance.new("UIListLayout")
UIListLayout9.FillDirection = Enum.FillDirection.Horizontal
UIListLayout9.Padding = UDim.new(0, 6)
UIListLayout9.Parent = Frame180
local Frame181 = Instance.new("Frame")
Frame181.BackgroundTransparency = 0.1
Frame181.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame181.BorderSizePixel = 0
Frame181.Size = UDim2.new(0.33333333333333331, -4, 1, 0)
Frame181.Parent = Frame180
local UICorner171 = Instance.new("UICorner")
UICorner171.CornerRadius = UDim.new(0, 12)
UICorner171.Parent = Frame181
local UIStroke58 = Instance.new("UIStroke")
UIStroke58.Thickness = 1
UIStroke58.Transparency = 0.92
UIStroke58.Color = Color3.fromRGB(246, 247, 255)
UIStroke58.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke58.Parent = Frame181
local TextLabel65 = Instance.new("TextLabel")
TextLabel65.Font = Enum.Font.GothamBlack
TextLabel65.BackgroundTransparency = 1
TextLabel65.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel65.Text = "DETECTED"
TextLabel65.TextSize = 8
TextLabel65.TextXAlignment = Enum.TextXAlignment.Center
TextLabel65.Parent = Frame181
TextLabel65.Size = UDim2.new(1, 0, 0, 10)
TextLabel65.Position = UDim2.fromOffset(0, 6)
local TextLabel66 = Instance.new("TextLabel")
TextLabel66.Font = Enum.Font.GothamBlack
TextLabel66.BackgroundTransparency = 1
TextLabel66.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel66.Text = "0"
TextLabel66.TextSize = 17
TextLabel66.TextXAlignment = Enum.TextXAlignment.Center
TextLabel66.Parent = Frame181
TextLabel66.Size = UDim2.new(1, 0, 0, 20)
TextLabel66.Position = UDim2.fromOffset(0, 20)
local Frame182 = Instance.new("Frame")
Frame182.BackgroundTransparency = 0.1
Frame182.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame182.BorderSizePixel = 0
Frame182.Size = UDim2.new(0.33333333333333331, -4, 1, 0)
Frame182.Parent = Frame180
local UICorner172 = Instance.new("UICorner")
UICorner172.CornerRadius = UDim.new(0, 12)
UICorner172.Parent = Frame182
local UIStroke59 = Instance.new("UIStroke")
UIStroke59.Thickness = 1
UIStroke59.Transparency = 0.92
UIStroke59.Color = Color3.fromRGB(246, 247, 255)
UIStroke59.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke59.Parent = Frame182
local TextLabel67 = Instance.new("TextLabel")
TextLabel67.Font = Enum.Font.GothamBlack
TextLabel67.BackgroundTransparency = 1
TextLabel67.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel67.Text = "ACTIVE"
TextLabel67.TextSize = 8
TextLabel67.TextXAlignment = Enum.TextXAlignment.Center
TextLabel67.Parent = Frame182
TextLabel67.Size = UDim2.new(1, 0, 0, 10)
TextLabel67.Position = UDim2.fromOffset(0, 6)
local TextLabel68 = Instance.new("TextLabel")
TextLabel68.Font = Enum.Font.GothamBlack
TextLabel68.BackgroundTransparency = 1
TextLabel68.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel68.Text = "0"
TextLabel68.TextSize = 17
TextLabel68.TextXAlignment = Enum.TextXAlignment.Center
TextLabel68.Parent = Frame182
TextLabel68.Size = UDim2.new(1, 0, 0, 20)
TextLabel68.Position = UDim2.fromOffset(0, 20)
local Frame183 = Instance.new("Frame")
Frame183.BackgroundTransparency = 0.1
Frame183.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame183.BorderSizePixel = 0
Frame183.Size = UDim2.new(0.33333333333333331, -4, 1, 0)
Frame183.Parent = Frame180
local UICorner173 = Instance.new("UICorner")
UICorner173.CornerRadius = UDim.new(0, 12)
UICorner173.Parent = Frame183
local UIStroke60 = Instance.new("UIStroke")
UIStroke60.Thickness = 1
UIStroke60.Transparency = 0.92
UIStroke60.Color = Color3.fromRGB(246, 247, 255)
UIStroke60.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke60.Parent = Frame183
local TextLabel69 = Instance.new("TextLabel")
TextLabel69.Font = Enum.Font.GothamBlack
TextLabel69.BackgroundTransparency = 1
TextLabel69.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel69.Text = "QUEUE"
TextLabel69.TextSize = 8
TextLabel69.TextXAlignment = Enum.TextXAlignment.Center
TextLabel69.Parent = Frame183
TextLabel69.Size = UDim2.new(1, 0, 0, 10)
TextLabel69.Position = UDim2.fromOffset(0, 6)
local TextLabel70 = Instance.new("TextLabel")
TextLabel70.Font = Enum.Font.GothamBlack
TextLabel70.BackgroundTransparency = 1
TextLabel70.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel70.Text = "0"
TextLabel70.TextSize = 17
TextLabel70.TextXAlignment = Enum.TextXAlignment.Center
TextLabel70.Parent = Frame183
TextLabel70.Size = UDim2.new(1, 0, 0, 20)
TextLabel70.Position = UDim2.fromOffset(0, 20)
local Frame184 = Instance.new("Frame")
Frame184.BackgroundTransparency = 1
Frame184.Size = UDim2.new(1, 0, 0, 20)
Frame184.Parent = ScrollingFrame3
TextService:GetTextSize("EVENT KILLER", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel71 = Instance.new("TextLabel")
TextLabel71.Font = Enum.Font.GothamBlack
TextLabel71.BackgroundTransparency = 1
TextLabel71.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel71.Text = "EVENT KILLER"
TextLabel71.TextSize = 9
TextLabel71.TextXAlignment = Enum.TextXAlignment.Left
TextLabel71.Parent = Frame184
TextLabel71.Size = UDim2.fromOffset(58, 20)
TextLabel71.Position = UDim2.fromOffset(2, 0)
local Frame185 = Instance.new("Frame")
Frame185.Size = UDim2.new(1, -68, 0, 1)
Frame185.BorderSizePixel = 0
Frame185.Position = UDim2.fromOffset(68, 10)
Frame185.Parent = Frame184
Frame185.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient92 = Instance.new("UIGradient")
UIGradient92.Rotation = 0
UIGradient92.Parent = Frame185
UIGradient92.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient92.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local Frame186 = Instance.new("Frame")
Frame186.BackgroundTransparency = 0.1
Frame186.Size = UDim2.new(1, 0, 0, 46)
Frame186.BorderSizePixel = 0
Frame186.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame186.Parent = ScrollingFrame3
local UICorner174 = Instance.new("UICorner")
UICorner174.CornerRadius = UDim.new(0, 12)
UICorner174.Parent = Frame186
local UIStroke61 = Instance.new("UIStroke")
UIStroke61.Thickness = 1
UIStroke61.Transparency = 0.92
UIStroke61.Color = Color3.fromRGB(246, 247, 255)
UIStroke61.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke61.Parent = Frame186
local Frame187 = Instance.new("Frame")
Frame187.Size = UDim2.new(0, 3, 1, -18)
Frame187.BorderSizePixel = 0
Frame187.Position = UDim2.fromOffset(0, 9)
Frame187.Parent = Frame186
local UICorner175 = Instance.new("UICorner")
UICorner175.CornerRadius = UDim.new(0, 2)
UICorner175.Parent = Frame187
Frame187.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient93 = Instance.new("UIGradient")
UIGradient93.Rotation = 90
UIGradient93.Parent = Frame187
UIGradient93.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel72 = Instance.new("TextLabel")
TextLabel72.Font = Enum.Font.GothamBold
TextLabel72.BackgroundTransparency = 1
TextLabel72.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel72.Text = "Event Killer"
TextLabel72.TextSize = 12
TextLabel72.TextXAlignment = Enum.TextXAlignment.Left
TextLabel72.Parent = Frame186
TextLabel72.Size = UDim2.new(1, -72, 0, 18)
TextLabel72.Position = UDim2.fromOffset(14, 6)
local TextLabel73 = Instance.new("TextLabel")
TextLabel73.Font = Enum.Font.GothamMedium
TextLabel73.BackgroundTransparency = 1
TextLabel73.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel73.Text = "handle every event matching your keywords"
TextLabel73.TextSize = 9
TextLabel73.TextXAlignment = Enum.TextXAlignment.Left
TextLabel73.Parent = Frame186
TextLabel73.Size = UDim2.new(1, -72, 0, 13)
TextLabel73.Position = UDim2.fromOffset(14, 25)
local Frame188 = Instance.new("Frame")
Frame188.AnchorPoint = Vector2.new(1, 0.5)
Frame188.Position = UDim2.new(1, -12, 0.5, 0)
Frame188.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame188.BorderSizePixel = 0
Frame188.Size = UDim2.fromOffset(40, 21)
Frame188.Parent = Frame186
local UICorner176 = Instance.new("UICorner")
UICorner176.CornerRadius = UDim.new(0, 11)
UICorner176.Parent = Frame188
local Frame189 = Instance.new("Frame")
Frame189.AnchorPoint = Vector2.new(0, 0.5)
Frame189.Position = UDim2.new(0, 3, 0.5, 0)
Frame189.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame189.BorderSizePixel = 0
Frame189.Size = UDim2.fromOffset(15, 15)
Frame189.Parent = Frame188
local UICorner177 = Instance.new("UICorner")
UICorner177.CornerRadius = UDim.new(0, 8)
UICorner177.Parent = Frame189
local UIStroke62 = Instance.new("UIStroke")
UIStroke62.Thickness = 3
UIStroke62.Transparency = 1
UIStroke62.Color = Color3.fromRGB(246, 247, 255)
UIStroke62.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke62.Parent = Frame189
local TextButton32 = Instance.new("TextButton")
TextButton32.BackgroundTransparency = 1
TextButton32.Text = ""
TextButton32.ZIndex = 5
TextButton32.Size = UDim2.fromScale(1, 1)
TextButton32.Parent = Frame186
local tween267 = TweenService:Create(UIStroke61, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.52, 0.55, 1), Transparency = 0.6 })
tween267:Play()
end)
local tween268 = TweenService:Create(UIStroke61, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween268:Play()
end)
TextButton32.MouseButton1Click:Connect(function()
    Frame187.BackgroundTransparency = 0
    UIStroke62.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween269 = TweenService:Create(Frame188, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1) })
    tween269:Play()
    local tween270 = TweenService:Create(Frame189, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(1, -18, 0.5, 0) })
    tween270:Play()
    local tween271 = TweenService:Create(UIStroke62, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.55 })
    tween271:Play()
    local connection7 = workspace.DescendantAdded:Connect(function(descendant6)
    end)
    task.spawn(function(...)
        TextLabel18.Text = "scanning events..."
        TextLabel18.TextColor3 = Color3.fromRGB(255, 208, 92)
        Frame39.BackgroundColor3 = Color3.fromRGB(255, 208, 92)
        local TextLabel130 = Instance.new("TextLabel")
        TextLabel130.Font = Enum.Font.GothamMedium
        TextLabel130.BackgroundTransparency = 1
        TextLabel130.TextColor3 = Color3.fromRGB(152, 156, 182)
        TextLabel130.Text = "23:00:29  scanning events..."
        TextLabel130.TextSize = 10
        TextLabel130.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel130.Parent = ScrollingFrame5
        TextLabel130.LayoutOrder = -24
        TextLabel130.TextTruncate = Enum.TextTruncate.AtEnd
        TextLabel130.Size = UDim2.new(1, 0, 0, 13)
        local descendants9 = workspace:GetDescendants()
        for i14, v14 in ipairs(descendants9) do
        end
    end)
    TextLabel18.Text = "Event Killer ON"
    TextLabel18.TextColor3 = Color3.fromRGB(64, 232, 150)
    Frame39.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    local TextLabel131 = Instance.new("TextLabel")
    TextLabel131.Font = Enum.Font.GothamMedium
    TextLabel131.BackgroundTransparency = 1
    TextLabel131.TextColor3 = Color3.fromRGB(64, 232, 150)
    TextLabel131.Text = "23:00:29  Event Killer ON"
    TextLabel131.TextSize = 10
    TextLabel131.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel131.Parent = ScrollingFrame5
    TextLabel131.LayoutOrder = -25
    TextLabel131.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel131.Size = UDim2.new(1, 0, 0, 13)
end)
Frame187.BackgroundTransparency = 0.85
UIStroke62.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame188.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame189.Position = UDim2.new(0, 3, 0.5, 0)
UIStroke62.Transparency = 1
local Frame190 = Instance.new("Frame")
Frame190.BackgroundTransparency = 0.1
Frame190.Size = UDim2.new(1, 0, 0, 46)
Frame190.BorderSizePixel = 0
Frame190.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame190.Parent = ScrollingFrame3
local UICorner178 = Instance.new("UICorner")
UICorner178.CornerRadius = UDim.new(0, 12)
UICorner178.Parent = Frame190
local UIStroke63 = Instance.new("UIStroke")
UIStroke63.Thickness = 1
UIStroke63.Transparency = 0.92
UIStroke63.Color = Color3.fromRGB(246, 247, 255)
UIStroke63.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke63.Parent = Frame190
local Frame191 = Instance.new("Frame")
Frame191.Size = UDim2.new(0, 3, 1, -18)
Frame191.BorderSizePixel = 0
Frame191.Position = UDim2.fromOffset(0, 9)
Frame191.Parent = Frame190
local UICorner179 = Instance.new("UICorner")
UICorner179.CornerRadius = UDim.new(0, 2)
UICorner179.Parent = Frame191
Frame191.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient94 = Instance.new("UIGradient")
UIGradient94.Rotation = 90
UIGradient94.Parent = Frame191
UIGradient94.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel74 = Instance.new("TextLabel")
TextLabel74.Font = Enum.Font.GothamBold
TextLabel74.BackgroundTransparency = 1
TextLabel74.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel74.Text = "Auto-kill new events"
TextLabel74.TextSize = 12
TextLabel74.TextXAlignment = Enum.TextXAlignment.Left
TextLabel74.Parent = Frame190
TextLabel74.Size = UDim2.new(1, -72, 0, 18)
TextLabel74.Position = UDim2.fromOffset(14, 6)
local TextLabel75 = Instance.new("TextLabel")
TextLabel75.Font = Enum.Font.GothamMedium
TextLabel75.BackgroundTransparency = 1
TextLabel75.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel75.Text = "catch events the instant they spawn"
TextLabel75.TextSize = 9
TextLabel75.TextXAlignment = Enum.TextXAlignment.Left
TextLabel75.Parent = Frame190
TextLabel75.Size = UDim2.new(1, -72, 0, 13)
TextLabel75.Position = UDim2.fromOffset(14, 25)
local Frame192 = Instance.new("Frame")
Frame192.AnchorPoint = Vector2.new(1, 0.5)
Frame192.Position = UDim2.new(1, -12, 0.5, 0)
Frame192.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame192.BorderSizePixel = 0
Frame192.Size = UDim2.fromOffset(40, 21)
Frame192.Parent = Frame190
local UICorner180 = Instance.new("UICorner")
UICorner180.CornerRadius = UDim.new(0, 11)
UICorner180.Parent = Frame192
local Frame193 = Instance.new("Frame")
Frame193.AnchorPoint = Vector2.new(0, 0.5)
Frame193.Position = UDim2.new(0, 3, 0.5, 0)
Frame193.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame193.BorderSizePixel = 0
Frame193.Size = UDim2.fromOffset(15, 15)
Frame193.Parent = Frame192
local UICorner181 = Instance.new("UICorner")
UICorner181.CornerRadius = UDim.new(0, 8)
UICorner181.Parent = Frame193
local UIStroke64 = Instance.new("UIStroke")
UIStroke64.Thickness = 3
UIStroke64.Transparency = 1
UIStroke64.Color = Color3.fromRGB(246, 247, 255)
UIStroke64.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke64.Parent = Frame193
local TextButton33 = Instance.new("TextButton")
TextButton33.BackgroundTransparency = 1
TextButton33.Text = ""
TextButton33.ZIndex = 5
TextButton33.Size = UDim2.fromScale(1, 1)
TextButton33.Parent = Frame190
local tween272 = TweenService:Create(UIStroke63, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.52, 0.55, 1), Transparency = 0.6 })
tween272:Play()
end)
local tween273 = TweenService:Create(UIStroke63, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween273:Play()
end)
TextButton33.MouseButton1Click:Connect(function()
    Frame191.BackgroundTransparency = 0.85
    UIStroke64.Color = Color3.fromHSV(0.52, 0.55, 1)
    local tween274 = TweenService:Create(Frame192, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween274:Play()
    local tween275 = TweenService:Create(Frame193, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween275:Play()
    local tween276 = TweenService:Create(UIStroke64, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween276:Play()
    connection7:Disconnect()
    TextLabel18.Text = "Auto-kill new events OFF"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel132 = Instance.new("TextLabel")
    TextLabel132.Font = Enum.Font.GothamMedium
    TextLabel132.BackgroundTransparency = 1
    TextLabel132.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel132.Text = "23:00:29  Auto-kill new events OFF"
    TextLabel132.TextSize = 10
    TextLabel132.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel132.Parent = ScrollingFrame5
    TextLabel132.LayoutOrder = -26
    TextLabel132.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel132.Size = UDim2.new(1, 0, 0, 13)
end)
Frame191.BackgroundTransparency = 0
UIStroke64.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame192.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
Frame193.Position = UDim2.new(1, -18, 0.5, 0)
UIStroke64.Transparency = 0.55
local Frame194 = Instance.new("Frame")
Frame194.BackgroundTransparency = 1
Frame194.Size = UDim2.new(1, 0, 0, 20)
Frame194.Parent = ScrollingFrame3
TextService:GetTextSize("MODE", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel76 = Instance.new("TextLabel")
TextLabel76.Font = Enum.Font.GothamBlack
TextLabel76.BackgroundTransparency = 1
TextLabel76.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel76.Text = "MODE"
TextLabel76.TextSize = 9
TextLabel76.TextXAlignment = Enum.TextXAlignment.Left
TextLabel76.Parent = Frame194
TextLabel76.Size = UDim2.fromOffset(26, 20)
TextLabel76.Position = UDim2.fromOffset(2, 0)
local Frame195 = Instance.new("Frame")
Frame195.Size = UDim2.new(1, -36, 0, 1)
Frame195.BorderSizePixel = 0
Frame195.Position = UDim2.fromOffset(36, 10)
Frame195.Parent = Frame194
Frame195.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient95 = Instance.new("UIGradient")
UIGradient95.Rotation = 0
UIGradient95.Parent = Frame195
UIGradient95.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient95.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local Frame196 = Instance.new("Frame")
Frame196.BackgroundTransparency = 0.1
Frame196.Size = UDim2.new(1, 0, 0, 38)
Frame196.BorderSizePixel = 0
Frame196.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame196.Parent = ScrollingFrame3
local UICorner182 = Instance.new("UICorner")
UICorner182.CornerRadius = UDim.new(0, 12)
UICorner182.Parent = Frame196
local UIStroke65 = Instance.new("UIStroke")
UIStroke65.Thickness = 1
UIStroke65.Transparency = 0.92
UIStroke65.Color = Color3.fromRGB(246, 247, 255)
UIStroke65.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke65.Parent = Frame196
local Frame197 = Instance.new("Frame")
Frame197.Size = UDim2.new(0, 3, 1, -18)
Frame197.BorderSizePixel = 0
Frame197.Position = UDim2.fromOffset(0, 9)
Frame197.Parent = Frame196
local UICorner183 = Instance.new("UICorner")
UICorner183.CornerRadius = UDim.new(0, 2)
UICorner183.Parent = Frame197
Frame197.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient96 = Instance.new("UIGradient")
UIGradient96.Rotation = 90
UIGradient96.Parent = Frame197
UIGradient96.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextButton34 = Instance.new("TextButton")
TextButton34.TextColor3 = Color3.fromRGB(152, 156, 182)
TextButton34.Text = "HIDE"
TextButton34.AutoButtonColor = false
TextButton34.Font = Enum.Font.GothamBlack
TextButton34.BackgroundTransparency = 1
TextButton34.Position = UDim2.new(0, 5, 0, 5)
TextButton34.BorderSizePixel = 0
TextButton34.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
TextButton34.TextSize = 10
TextButton34.Size = UDim2.new(0.33333333333333331, -8, 1, -10)
TextButton34.Parent = Frame196
local UICorner184 = Instance.new("UICorner")
UICorner184.CornerRadius = UDim.new(0, 9)
UICorner184.Parent = TextButton34
TextButton34.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
TextButton34.MouseButton1Click:Connect(function()
    TextLabel77.Text = "disable fx / sounds / visuals, fully restorable"
    local tween277 = TweenService:Create(TextButton35, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(152, 156, 182) })
    tween277:Play()
    local tween278 = TweenService:Create(TextButton36, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(152, 156, 182) })
    tween278:Play()
    local tween279 = TweenService:Create(TextButton34, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0, TextColor3 = Color3.fromRGB(7, 8, 14) })
    tween279:Play()
end)
local TextButton35 = Instance.new("TextButton")
TextButton35.TextColor3 = Color3.fromRGB(152, 156, 182)
TextButton35.Text = "DETACH"
TextButton35.AutoButtonColor = false
TextButton35.Font = Enum.Font.GothamBlack
TextButton35.BackgroundTransparency = 1
TextButton35.Position = UDim2.new(0.33333333333333331, 5, 0, 5)
TextButton35.BorderSizePixel = 0
TextButton35.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
TextButton35.TextSize = 10
TextButton35.Size = UDim2.new(0.33333333333333331, -8, 1, -10)
TextButton35.Parent = Frame196
local UICorner185 = Instance.new("UICorner")
UICorner185.CornerRadius = UDim.new(0, 9)
UICorner185.Parent = TextButton35
TextButton35.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
TextButton35.MouseButton1Click:Connect(function()
    TextLabel77.Text = "unload from workspace, restorable (best FPS)"
    local tween280 = TweenService:Create(TextButton35, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0, TextColor3 = Color3.fromRGB(7, 8, 14) })
    tween280:Play()
    local tween281 = TweenService:Create(TextButton36, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(152, 156, 182) })
    tween281:Play()
    local tween282 = TweenService:Create(TextButton34, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(152, 156, 182) })
    tween282:Play()
end)
local TextButton36 = Instance.new("TextButton")
TextButton36.TextColor3 = Color3.fromRGB(152, 156, 182)
TextButton36.Text = "DELETE"
TextButton36.AutoButtonColor = false
TextButton36.Font = Enum.Font.GothamBlack
TextButton36.BackgroundTransparency = 1
TextButton36.Position = UDim2.new(0.66666666666666663, 5, 0, 5)
TextButton36.BorderSizePixel = 0
TextButton36.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
TextButton36.TextSize = 10
TextButton36.Size = UDim2.new(0.33333333333333331, -8, 1, -10)
TextButton36.Parent = Frame196
local UICorner186 = Instance.new("UICorner")
UICorner186.CornerRadius = UDim.new(0, 9)
UICorner186.Parent = TextButton36
TextButton36.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
TextButton36.MouseButton1Click:Connect(function()
    TextLabel77.Text = "destroy locally, NOT restorable"
    local tween283 = TweenService:Create(TextButton35, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(152, 156, 182) })
    tween283:Play()
    local tween284 = TweenService:Create(TextButton36, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0, TextColor3 = Color3.fromRGB(7, 8, 14) })
    tween284:Play()
    local tween285 = TweenService:Create(TextButton34, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(152, 156, 182) })
    tween285:Play()
end)
local tween34 = TweenService:Create(TextButton35, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(152, 156, 182) })
tween34:Play()
local tween35 = TweenService:Create(TextButton36, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(152, 156, 182) })
tween35:Play()
local tween36 = TweenService:Create(TextButton34, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0, TextColor3 = Color3.fromRGB(7, 8, 14) })
tween36:Play()
local TextLabel77 = Instance.new("TextLabel")
TextLabel77.Font = Enum.Font.GothamMedium
TextLabel77.BackgroundTransparency = 1
TextLabel77.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel77.Text = "disable fx / sounds / visuals, fully restorable"
TextLabel77.TextSize = 9
TextLabel77.TextXAlignment = Enum.TextXAlignment.Left
TextLabel77.Parent = ScrollingFrame3
TextLabel77.Size = UDim2.new(1, 0, 0, 12)
local Frame198 = Instance.new("Frame")
Frame198.BackgroundTransparency = 1
Frame198.Size = UDim2.new(1, 0, 0, 34)
Frame198.Parent = ScrollingFrame3
local TextButton37 = Instance.new("TextButton")
TextButton37.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
TextButton37.Font = Enum.Font.GothamBlack
TextButton37.BorderSizePixel = 0
TextButton37.TextColor3 = Color3.fromRGB(7, 8, 14)
TextButton37.Text = "SCAN NOW"
TextButton37.TextSize = 10
TextButton37.AutoButtonColor = false
TextButton37.Parent = Frame198
TextButton37.TextSize = 11
TextButton37.Size = UDim2.new(0.5, -3, 1, 0)
local UICorner187 = Instance.new("UICorner")
UICorner187.CornerRadius = UDim.new(0, 10)
UICorner187.Parent = TextButton37
TextButton37.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
local UIGradient97 = Instance.new("UIGradient")
UIGradient97.Rotation = 90
UIGradient97.Transparency = NumberSequence.new(0, 0.25)
UIGradient97.Parent = TextButton37
local UIScale16 = TextButton37:FindFirstChildOfClass("UIScale")
local tween286 = TweenService:Create(UIScale16, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween286:Play()
end)
local tween287 = TweenService:Create(UIScale16, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween287:Play()
end)
TextButton37.MouseButton1Down:Connect(function(x15, y15)
    local tween288 = TweenService:Create(UIScale16, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween288:Play()
end)
local tween289 = TweenService:Create(UIScale16, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween289:Play()
end)
TextButton37.MouseButton1Click:Connect(function()
    local Frame281 = Instance.new("Frame")
    Frame281.BackgroundTransparency = 0.7
    Frame281.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame281.ZIndex = 20
    Frame281.BorderSizePixel = 0
    Frame281.Size = UDim2.fromScale(1, 1)
    Frame281.Parent = TextButton37
    local UICorner290 = Instance.new("UICorner")
    UICorner290.CornerRadius = UDim.new(0, 10)
    UICorner290.Parent = Frame281
    local tween290 = TweenService:Create(Frame281, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween290:Play()
    task.delay(0.38, function(...)
    end)
    task.spawn(function(...)
        TextLabel18.Text = "scanning events..."
        TextLabel18.TextColor3 = Color3.fromRGB(255, 208, 92)
        Frame39.BackgroundColor3 = Color3.fromRGB(255, 208, 92)
        local TextLabel133 = Instance.new("TextLabel")
        TextLabel133.Font = Enum.Font.GothamMedium
        TextLabel133.BackgroundTransparency = 1
        TextLabel133.TextColor3 = Color3.fromRGB(152, 156, 182)
        TextLabel133.Text = "23:00:29  scanning events..."
        TextLabel133.TextSize = 10
        TextLabel133.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel133.Parent = ScrollingFrame5
        TextLabel133.LayoutOrder = -27
        TextLabel133.TextTruncate = Enum.TextTruncate.AtEnd
        TextLabel133.Size = UDim2.new(1, 0, 0, 13)
        local descendants10 = workspace:GetDescendants()
        for i15, v15 in ipairs(descendants10) do
        end
    end)
end)
local TextButton38 = Instance.new("TextButton")
TextButton38.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton38.Font = Enum.Font.GothamBlack
TextButton38.BorderSizePixel = 0
TextButton38.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton38.Text = "RESTORE ALL"
TextButton38.TextSize = 10
TextButton38.AutoButtonColor = false
TextButton38.Parent = Frame198
TextButton38.Position = UDim2.new(0.5, 3, 0, 0)
TextButton38.TextSize = 11
TextButton38.Size = UDim2.new(0.5, -3, 1, 0)
local UICorner188 = Instance.new("UICorner")
UICorner188.CornerRadius = UDim.new(0, 10)
UICorner188.Parent = TextButton38
local UIStroke66 = Instance.new("UIStroke")
UIStroke66.Thickness = 1
UIStroke66.Transparency = 0.9
UIStroke66.Color = Color3.fromRGB(246, 247, 255)
UIStroke66.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke66.Parent = TextButton38
local UIScale17 = TextButton38:FindFirstChildOfClass("UIScale")
local tween291 = TweenService:Create(UIScale17, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween291:Play()
end)
local tween292 = TweenService:Create(UIScale17, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween292:Play()
end)
TextButton38.MouseButton1Down:Connect(function(x16, y16)
    local tween293 = TweenService:Create(UIScale17, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween293:Play()
end)
local tween294 = TweenService:Create(UIScale17, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween294:Play()
end)
TextButton38.MouseButton1Click:Connect(function()
    local Frame282 = Instance.new("Frame")
    Frame282.BackgroundTransparency = 0.7
    Frame282.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame282.ZIndex = 20
    Frame282.BorderSizePixel = 0
    Frame282.Size = UDim2.fromScale(1, 1)
    Frame282.Parent = TextButton38
    local UICorner291 = Instance.new("UICorner")
    UICorner291.CornerRadius = UDim.new(0, 10)
    UICorner291.Parent = Frame282
    local tween295 = TweenService:Create(Frame282, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween295:Play()
    task.delay(0.38, function(...)
    end)
    task.spawn(function(...)
        TextLabel18.Text = "events restored"
        TextLabel18.TextColor3 = Color3.fromRGB(64, 232, 150)
        Frame39.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
        local TextLabel134 = Instance.new("TextLabel")
        TextLabel134.Font = Enum.Font.GothamMedium
        TextLabel134.BackgroundTransparency = 1
        TextLabel134.TextColor3 = Color3.fromRGB(64, 232, 150)
        TextLabel134.Text = "23:00:29  events restored"
        TextLabel134.TextSize = 10
        TextLabel134.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel134.Parent = ScrollingFrame5
        TextLabel134.LayoutOrder = -28
        TextLabel134.TextTruncate = Enum.TextTruncate.AtEnd
        TextLabel134.Size = UDim2.new(1, 0, 0, 13)
        local Frame283 = Instance.new("Frame")
        Frame283.LayoutOrder = 6
        Frame283.BackgroundTransparency = 1
        Frame283.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
        Frame283.BorderSizePixel = 0
        Frame283.Size = UDim2.fromOffset(260, 30)
        Frame283.Parent = Frame48
        local UICorner292 = Instance.new("UICorner")
        UICorner292.CornerRadius = UDim.new(0, 15)
        UICorner292.Parent = Frame283
        local UIStroke118 = Instance.new("UIStroke")
        UIStroke118.Thickness = 1.2
        UIStroke118.Transparency = 1
        UIStroke118.Color = Color3.fromRGB(64, 232, 150)
        UIStroke118.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke118.Parent = Frame283
        local Frame284 = Instance.new("Frame")
        Frame284.BackgroundTransparency = 1
        Frame284.Position = UDim2.fromOffset(10, 8)
        Frame284.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
        Frame284.BorderSizePixel = 0
        Frame284.Size = UDim2.new(0, 3, 1, -16)
        Frame284.Parent = Frame283
        local UICorner293 = Instance.new("UICorner")
        UICorner293.CornerRadius = UDim.new(0, 2)
        UICorner293.Parent = Frame284
        local Frame285 = Instance.new("Frame")
        Frame285.BackgroundTransparency = 1
        Frame285.Position = UDim2.new(0, 16, 1, -4)
        Frame285.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
        Frame285.BorderSizePixel = 0
        Frame285.Size = UDim2.new(1, -32, 0, 2)
        Frame285.Parent = Frame283
        local UICorner294 = Instance.new("UICorner")
        UICorner294.CornerRadius = UDim.new(0, 1)
        UICorner294.Parent = Frame285
        local TextLabel135 = Instance.new("TextLabel")
        TextLabel135.Font = Enum.Font.GothamBold
        TextLabel135.BackgroundTransparency = 1
        TextLabel135.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextLabel135.Text = "Events restored"
        TextLabel135.TextSize = 11
        TextLabel135.TextXAlignment = Enum.TextXAlignment.Center
        TextLabel135.Parent = Frame283
        TextLabel135.TextTransparency = 1
        TextLabel135.TextTruncate = Enum.TextTruncate.AtEnd
        TextLabel135.Size = UDim2.fromScale(1, 1)
        local tween296 = TweenService:Create(Frame283, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.04 })
        tween296:Play()
        local tween297 = TweenService:Create(UIStroke118, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.2 })
        tween297:Play()
        local tween298 = TweenService:Create(TextLabel135, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextTransparency = 0 })
        tween298:Play()
        local tween299 = TweenService:Create(Frame284, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
        tween299:Play()
        local tween300 = TweenService:Create(Frame285, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.3 })
        tween300:Play()
        local tween301 = TweenService:Create(Frame285, TweenInfo.new(2.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Size = UDim2.new(0, 0, 0, 2) })
        tween301:Play()
        task.delay(2.2, function(...)
        end)
    end)
end)
local Frame199 = Instance.new("Frame")
Frame199.BackgroundTransparency = 1
Frame199.Size = UDim2.new(1, 0, 0, 20)
Frame199.Parent = ScrollingFrame3
TextService:GetTextSize("KEYWORDS", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel78 = Instance.new("TextLabel")
TextLabel78.Font = Enum.Font.GothamBlack
TextLabel78.BackgroundTransparency = 1
TextLabel78.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel78.Text = "KEYWORDS"
TextLabel78.TextSize = 9
TextLabel78.TextXAlignment = Enum.TextXAlignment.Left
TextLabel78.Parent = Frame199
TextLabel78.Size = UDim2.fromOffset(46, 20)
TextLabel78.Position = UDim2.fromOffset(2, 0)
local Frame200 = Instance.new("Frame")
Frame200.Size = UDim2.new(1, -56, 0, 1)
Frame200.BorderSizePixel = 0
Frame200.Position = UDim2.fromOffset(56, 10)
Frame200.Parent = Frame199
Frame200.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient98 = Instance.new("UIGradient")
UIGradient98.Rotation = 0
UIGradient98.Parent = Frame200
UIGradient98.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient98.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local Frame201 = Instance.new("Frame")
Frame201.BackgroundTransparency = 0.1
Frame201.BorderSizePixel = 0
Frame201.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame201.AutomaticSize = Enum.AutomaticSize.Y
Frame201.Size = UDim2.new(1, 0, 0, 0)
Frame201.Parent = ScrollingFrame3
local UICorner189 = Instance.new("UICorner")
UICorner189.CornerRadius = UDim.new(0, 12)
UICorner189.Parent = Frame201
local UIStroke67 = Instance.new("UIStroke")
UIStroke67.Thickness = 1
UIStroke67.Transparency = 0.92
UIStroke67.Color = Color3.fromRGB(246, 247, 255)
UIStroke67.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke67.Parent = Frame201
local UIPadding7 = Instance.new("UIPadding")
UIPadding7.PaddingTop = UDim.new(0, 0)
UIPadding7.PaddingBottom = UDim.new(0, 10)
UIPadding7.PaddingLeft = UDim.new(0, 0)
UIPadding7.PaddingRight = UDim.new(0, 0)
UIPadding7.Parent = Frame201
local TextBox2 = Instance.new("TextBox")
TextBox2.TextXAlignment = Enum.TextXAlignment.Left
TextBox2.TextColor3 = Color3.fromRGB(246, 247, 255)
TextBox2.Text = ""
TextBox2.Size = UDim2.new(1, -86, 0, 30)
TextBox2.Position = UDim2.fromOffset(10, 10)
TextBox2.BorderSizePixel = 0
TextBox2.Font = Enum.Font.GothamBold
TextBox2.BackgroundTransparency = 0.2
TextBox2.PlaceholderColor3 = Color3.fromRGB(96, 100, 126)
TextBox2.ClearTextOnFocus = false
TextBox2.PlaceholderText = "add keyword (ex: meteor)"
TextBox2.TextSize = 11
TextBox2.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextBox2.Parent = Frame201
local UICorner190 = Instance.new("UICorner")
UICorner190.CornerRadius = UDim.new(0, 10)
UICorner190.Parent = TextBox2
local UIPadding8 = Instance.new("UIPadding")
UIPadding8.PaddingTop = UDim.new(0, 0)
UIPadding8.PaddingBottom = UDim.new(0, 0)
UIPadding8.PaddingLeft = UDim.new(0, 10)
UIPadding8.PaddingRight = UDim.new(0, 0)
UIPadding8.Parent = TextBox2
local Frame202 = Instance.new("Frame")
Frame202.BackgroundTransparency = 1
Frame202.Position = UDim2.fromOffset(10, 48)
Frame202.AutomaticSize = Enum.AutomaticSize.Y
Frame202.Size = UDim2.new(1, -20, 0, 0)
Frame202.Parent = Frame201
local UIListLayout10 = Instance.new("UIListLayout")
UIListLayout10.FillDirection = Enum.FillDirection.Horizontal
UIListLayout10.Padding = UDim.new(0, 5)
UIListLayout10.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout10.Wraps = true
UIListLayout10.Parent = Frame202
local TextButton39 = Instance.new("TextButton")
TextButton39.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
TextButton39.Font = Enum.Font.GothamBlack
TextButton39.BorderSizePixel = 0
TextButton39.TextColor3 = Color3.fromRGB(7, 8, 14)
TextButton39.Text = "ADD"
TextButton39.TextSize = 10
TextButton39.AutoButtonColor = false
TextButton39.Parent = Frame201
TextButton39.AnchorPoint = Vector2.new(1, 0)
TextButton39.Position = UDim2.new(1, -10, 0, 10)
TextButton39.Size = UDim2.fromOffset(64, 30)
local UICorner191 = Instance.new("UICorner")
UICorner191.CornerRadius = UDim.new(0, 10)
UICorner191.Parent = TextButton39
TextButton39.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
local UIGradient99 = Instance.new("UIGradient")
UIGradient99.Rotation = 90
UIGradient99.Transparency = NumberSequence.new(0, 0.25)
UIGradient99.Parent = TextButton39
local UIScale18 = TextButton39:FindFirstChildOfClass("UIScale")
local tween302 = TweenService:Create(UIScale18, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween302:Play()
end)
local tween303 = TweenService:Create(UIScale18, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween303:Play()
end)
TextButton39.MouseButton1Down:Connect(function(x17, y17)
    local tween304 = TweenService:Create(UIScale18, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween304:Play()
end)
local tween305 = TweenService:Create(UIScale18, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween305:Play()
end)
TextButton39.MouseButton1Click:Connect(function()
    local Frame286 = Instance.new("Frame")
    Frame286.BackgroundTransparency = 0.7
    Frame286.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame286.ZIndex = 20
    Frame286.BorderSizePixel = 0
    Frame286.Size = UDim2.fromScale(1, 1)
    Frame286.Parent = TextButton39
    local UICorner295 = Instance.new("UICorner")
    UICorner295.CornerRadius = UDim.new(0, 10)
    UICorner295.Parent = Frame286
    local tween306 = TweenService:Create(Frame286, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween306:Play()
    task.delay(0.38, function(...)
    end)
    TextLabel18.Text = "keyword: 2-24 chars"
    TextLabel18.TextColor3 = Color3.fromRGB(255, 92, 112)
    Frame39.BackgroundColor3 = Color3.fromRGB(255, 92, 112)
    local TextLabel136 = Instance.new("TextLabel")
    TextLabel136.Font = Enum.Font.GothamMedium
    TextLabel136.BackgroundTransparency = 1
    TextLabel136.TextColor3 = Color3.fromRGB(255, 92, 112)
    TextLabel136.Text = "23:00:29  keyword: 2-24 chars"
    TextLabel136.TextSize = 10
    TextLabel136.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel136.Parent = ScrollingFrame5
    TextLabel136.LayoutOrder = -29
    TextLabel136.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel136.Size = UDim2.new(1, 0, 0, 13)
end)
TextBox2.FocusLost:Connect(function(enterPressed2, inputObject2)
    TextLabel18.Text = "keyword: 2-24 chars"
    TextLabel18.TextColor3 = Color3.fromRGB(255, 92, 112)
    Frame39.BackgroundColor3 = Color3.fromRGB(255, 92, 112)
    local TextLabel137 = Instance.new("TextLabel")
    TextLabel137.Font = Enum.Font.GothamMedium
    TextLabel137.BackgroundTransparency = 1
    TextLabel137.TextColor3 = Color3.fromRGB(255, 92, 112)
    TextLabel137.Text = "23:00:29  keyword: 2-24 chars"
    TextLabel137.TextSize = 10
    TextLabel137.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel137.Parent = ScrollingFrame5
    TextLabel137.LayoutOrder = -30
    TextLabel137.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel137.Size = UDim2.new(1, 0, 0, 13)
end)
Frame202:GetChildren()
local TextButton40 = Instance.new("TextButton")
TextButton40.LayoutOrder = 1
TextButton40.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton40.Text = "event  x"
TextButton40.AutoButtonColor = false
TextButton40.Font = Enum.Font.GothamBold
TextButton40.AutomaticSize = Enum.AutomaticSize.X
TextButton40.Size = UDim2.fromOffset(0, 22)
TextButton40.BorderSizePixel = 0
TextButton40.TextSize = 10
TextButton40.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton40.Parent = Frame202
local UICorner192 = Instance.new("UICorner")
UICorner192.CornerRadius = UDim.new(0, 11)
UICorner192.Parent = TextButton40
local UIPadding9 = Instance.new("UIPadding")
UIPadding9.PaddingTop = UDim.new(0, 0)
UIPadding9.PaddingBottom = UDim.new(0, 0)
UIPadding9.PaddingLeft = UDim.new(0, 9)
UIPadding9.PaddingRight = UDim.new(0, 9)
UIPadding9.Parent = TextButton40
local UIStroke68 = Instance.new("UIStroke")
UIStroke68.Thickness = 1
UIStroke68.Transparency = 0.9
UIStroke68.Color = Color3.fromRGB(246, 247, 255)
UIStroke68.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke68.Parent = TextButton40
TextButton40.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton40:Destroy()
    TextButton41:Destroy()
    TextButton42:Destroy()
    TextButton43:Destroy()
    TextButton44:Destroy()
    TextButton45:Destroy()
    TextButton46:Destroy()
    TextButton47:Destroy()
    TextButton48:Destroy()
    TextButton49:Destroy()
    TextButton50:Destroy()
    TextButton51:Destroy()
    TextButton52:Destroy()
    TextButton53:Destroy()
    TextButton54:Destroy()
    TextButton55:Destroy()
    local TextButton76 = Instance.new("TextButton")
    TextButton76.LayoutOrder = 1
    TextButton76.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton76.Text = "admin  x"
    TextButton76.AutoButtonColor = false
    TextButton76.Font = Enum.Font.GothamBold
    TextButton76.AutomaticSize = Enum.AutomaticSize.X
    TextButton76.Size = UDim2.fromOffset(0, 22)
    TextButton76.BorderSizePixel = 0
    TextButton76.TextSize = 10
    TextButton76.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton76.Parent = Frame202
    local UICorner296 = Instance.new("UICorner")
    UICorner296.CornerRadius = UDim.new(0, 11)
    UICorner296.Parent = TextButton76
    local UIPadding26 = Instance.new("UIPadding")
    UIPadding26.PaddingTop = UDim.new(0, 0)
    UIPadding26.PaddingBottom = UDim.new(0, 0)
    UIPadding26.PaddingLeft = UDim.new(0, 9)
    UIPadding26.PaddingRight = UDim.new(0, 9)
    UIPadding26.Parent = TextButton76
    local UIStroke119 = Instance.new("UIStroke")
    UIStroke119.Thickness = 1
    UIStroke119.Transparency = 0.9
    UIStroke119.Color = Color3.fromRGB(246, 247, 255)
    UIStroke119.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke119.Parent = TextButton76
    TextButton76.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton224:Destroy()
        TextButton225:Destroy()
        TextButton226:Destroy()
        TextButton227:Destroy()
        TextButton228:Destroy()
        TextButton229:Destroy()
        TextButton230:Destroy()
        TextButton231:Destroy()
        local TextButton232 = Instance.new("TextButton")
        TextButton232.LayoutOrder = 1
        TextButton232.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton232.Text = "meteor  x"
        TextButton232.AutoButtonColor = false
        TextButton232.Font = Enum.Font.GothamBold
        TextButton232.AutomaticSize = Enum.AutomaticSize.X
        TextButton232.Size = UDim2.fromOffset(0, 22)
        TextButton232.BorderSizePixel = 0
        TextButton232.TextSize = 10
        TextButton232.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton232.Parent = Frame202
        local UICorner473 = Instance.new("UICorner")
        UICorner473.CornerRadius = UDim.new(0, 11)
        UICorner473.Parent = TextButton232
        local UIPadding182 = Instance.new("UIPadding")
        UIPadding182.PaddingTop = UDim.new(0, 0)
        UIPadding182.PaddingBottom = UDim.new(0, 0)
        UIPadding182.PaddingLeft = UDim.new(0, 9)
        UIPadding182.PaddingRight = UDim.new(0, 9)
        UIPadding182.Parent = TextButton232
        local UIStroke281 = Instance.new("UIStroke")
        UIStroke281.Thickness = 1
        UIStroke281.Transparency = 0.9
        UIStroke281.Color = Color3.fromRGB(246, 247, 255)
        UIStroke281.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke281.Parent = TextButton232
        TextButton232.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton233 = Instance.new("TextButton")
        TextButton233.LayoutOrder = 2
        TextButton233.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton233.Text = "tornado  x"
        TextButton233.AutoButtonColor = false
        TextButton233.Font = Enum.Font.GothamBold
        TextButton233.AutomaticSize = Enum.AutomaticSize.X
        TextButton233.Size = UDim2.fromOffset(0, 22)
        TextButton233.BorderSizePixel = 0
        TextButton233.TextSize = 10
        TextButton233.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton233.Parent = Frame202
        local UICorner474 = Instance.new("UICorner")
        UICorner474.CornerRadius = UDim.new(0, 11)
        UICorner474.Parent = TextButton233
        local UIPadding183 = Instance.new("UIPadding")
        UIPadding183.PaddingTop = UDim.new(0, 0)
        UIPadding183.PaddingBottom = UDim.new(0, 0)
        UIPadding183.PaddingLeft = UDim.new(0, 9)
        UIPadding183.PaddingRight = UDim.new(0, 9)
        UIPadding183.Parent = TextButton233
        local UIStroke282 = Instance.new("UIStroke")
        UIStroke282.Thickness = 1
        UIStroke282.Transparency = 0.9
        UIStroke282.Color = Color3.fromRGB(246, 247, 255)
        UIStroke282.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke282.Parent = TextButton233
        TextButton233.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton234 = Instance.new("TextButton")
        TextButton234.LayoutOrder = 3
        TextButton234.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton234.Text = "vfx  x"
        TextButton234.AutoButtonColor = false
        TextButton234.Font = Enum.Font.GothamBold
        TextButton234.AutomaticSize = Enum.AutomaticSize.X
        TextButton234.Size = UDim2.fromOffset(0, 22)
        TextButton234.BorderSizePixel = 0
        TextButton234.TextSize = 10
        TextButton234.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton234.Parent = Frame202
        local UICorner475 = Instance.new("UICorner")
        UICorner475.CornerRadius = UDim.new(0, 11)
        UICorner475.Parent = TextButton234
        local UIPadding184 = Instance.new("UIPadding")
        UIPadding184.PaddingTop = UDim.new(0, 0)
        UIPadding184.PaddingBottom = UDim.new(0, 0)
        UIPadding184.PaddingLeft = UDim.new(0, 9)
        UIPadding184.PaddingRight = UDim.new(0, 9)
        UIPadding184.Parent = TextButton234
        local UIStroke283 = Instance.new("UIStroke")
        UIStroke283.Thickness = 1
        UIStroke283.Transparency = 0.9
        UIStroke283.Color = Color3.fromRGB(246, 247, 255)
        UIStroke283.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke283.Parent = TextButton234
        TextButton234.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton235 = Instance.new("TextButton")
        TextButton235.LayoutOrder = 4
        TextButton235.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton235.Text = "firework  x"
        TextButton235.AutoButtonColor = false
        TextButton235.Font = Enum.Font.GothamBold
        TextButton235.AutomaticSize = Enum.AutomaticSize.X
        TextButton235.Size = UDim2.fromOffset(0, 22)
        TextButton235.BorderSizePixel = 0
        TextButton235.TextSize = 10
        TextButton235.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton235.Parent = Frame202
        local UICorner476 = Instance.new("UICorner")
        UICorner476.CornerRadius = UDim.new(0, 11)
        UICorner476.Parent = TextButton235
        local UIPadding185 = Instance.new("UIPadding")
        UIPadding185.PaddingTop = UDim.new(0, 0)
        UIPadding185.PaddingBottom = UDim.new(0, 0)
        UIPadding185.PaddingLeft = UDim.new(0, 9)
        UIPadding185.PaddingRight = UDim.new(0, 9)
        UIPadding185.Parent = TextButton235
        local UIStroke284 = Instance.new("UIStroke")
        UIStroke284.Thickness = 1
        UIStroke284.Transparency = 0.9
        UIStroke284.Color = Color3.fromRGB(246, 247, 255)
        UIStroke284.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke284.Parent = TextButton235
        TextButton235.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton236 = Instance.new("TextButton")
        TextButton236.LayoutOrder = 5
        TextButton236.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton236.Text = "comet  x"
        TextButton236.AutoButtonColor = false
        TextButton236.Font = Enum.Font.GothamBold
        TextButton236.AutomaticSize = Enum.AutomaticSize.X
        TextButton236.Size = UDim2.fromOffset(0, 22)
        TextButton236.BorderSizePixel = 0
        TextButton236.TextSize = 10
        TextButton236.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton236.Parent = Frame202
        local UICorner477 = Instance.new("UICorner")
        UICorner477.CornerRadius = UDim.new(0, 11)
        UICorner477.Parent = TextButton236
        local UIPadding186 = Instance.new("UIPadding")
        UIPadding186.PaddingTop = UDim.new(0, 0)
        UIPadding186.PaddingBottom = UDim.new(0, 0)
        UIPadding186.PaddingLeft = UDim.new(0, 9)
        UIPadding186.PaddingRight = UDim.new(0, 9)
        UIPadding186.Parent = TextButton236
        local UIStroke285 = Instance.new("UIStroke")
        UIStroke285.Thickness = 1
        UIStroke285.Transparency = 0.9
        UIStroke285.Color = Color3.fromRGB(246, 247, 255)
        UIStroke285.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke285.Parent = TextButton236
        TextButton236.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton237 = Instance.new("TextButton")
        TextButton237.LayoutOrder = 6
        TextButton237.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton237.Text = "eclipse  x"
        TextButton237.AutoButtonColor = false
        TextButton237.Font = Enum.Font.GothamBold
        TextButton237.AutomaticSize = Enum.AutomaticSize.X
        TextButton237.Size = UDim2.fromOffset(0, 22)
        TextButton237.BorderSizePixel = 0
        TextButton237.TextSize = 10
        TextButton237.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton237.Parent = Frame202
        local UICorner478 = Instance.new("UICorner")
        UICorner478.CornerRadius = UDim.new(0, 11)
        UICorner478.Parent = TextButton237
        local UIPadding187 = Instance.new("UIPadding")
        UIPadding187.PaddingTop = UDim.new(0, 0)
        UIPadding187.PaddingBottom = UDim.new(0, 0)
        UIPadding187.PaddingLeft = UDim.new(0, 9)
        UIPadding187.PaddingRight = UDim.new(0, 9)
        UIPadding187.Parent = TextButton237
        local UIStroke286 = Instance.new("UIStroke")
        UIStroke286.Thickness = 1
        UIStroke286.Transparency = 0.9
        UIStroke286.Color = Color3.fromRGB(246, 247, 255)
        UIStroke286.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke286.Parent = TextButton237
        TextButton237.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton238 = Instance.new("TextButton")
        TextButton238.LayoutOrder = 7
        TextButton238.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton238.Text = "effect  x"
        TextButton238.AutoButtonColor = false
        TextButton238.Font = Enum.Font.GothamBold
        TextButton238.AutomaticSize = Enum.AutomaticSize.X
        TextButton238.Size = UDim2.fromOffset(0, 22)
        TextButton238.BorderSizePixel = 0
        TextButton238.TextSize = 10
        TextButton238.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton238.Parent = Frame202
        local UICorner479 = Instance.new("UICorner")
        UICorner479.CornerRadius = UDim.new(0, 11)
        UICorner479.Parent = TextButton238
        local UIPadding188 = Instance.new("UIPadding")
        UIPadding188.PaddingTop = UDim.new(0, 0)
        UIPadding188.PaddingBottom = UDim.new(0, 0)
        UIPadding188.PaddingLeft = UDim.new(0, 9)
        UIPadding188.PaddingRight = UDim.new(0, 9)
        UIPadding188.Parent = TextButton238
        local UIStroke287 = Instance.new("UIStroke")
        UIStroke287.Thickness = 1
        UIStroke287.Transparency = 0.9
        UIStroke287.Color = Color3.fromRGB(246, 247, 255)
        UIStroke287.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke287.Parent = TextButton238
        TextButton238.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        task.delay(0.6, function(...)
        end)
    end)
    local TextButton77 = Instance.new("TextButton")
    TextButton77.LayoutOrder = 2
    TextButton77.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton77.Text = "abuse  x"
    TextButton77.AutoButtonColor = false
    TextButton77.Font = Enum.Font.GothamBold
    TextButton77.AutomaticSize = Enum.AutomaticSize.X
    TextButton77.Size = UDim2.fromOffset(0, 22)
    TextButton77.BorderSizePixel = 0
    TextButton77.TextSize = 10
    TextButton77.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton77.Parent = Frame202
    local UICorner297 = Instance.new("UICorner")
    UICorner297.CornerRadius = UDim.new(0, 11)
    UICorner297.Parent = TextButton77
    local UIPadding27 = Instance.new("UIPadding")
    UIPadding27.PaddingTop = UDim.new(0, 0)
    UIPadding27.PaddingBottom = UDim.new(0, 0)
    UIPadding27.PaddingLeft = UDim.new(0, 9)
    UIPadding27.PaddingRight = UDim.new(0, 9)
    UIPadding27.Parent = TextButton77
    local UIStroke120 = Instance.new("UIStroke")
    UIStroke120.Thickness = 1
    UIStroke120.Transparency = 0.9
    UIStroke120.Color = Color3.fromRGB(246, 247, 255)
    UIStroke120.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke120.Parent = TextButton77
    TextButton77.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton232:Destroy()
        TextButton233:Destroy()
        TextButton234:Destroy()
        TextButton235:Destroy()
        TextButton236:Destroy()
        TextButton237:Destroy()
        TextButton238:Destroy()
        local TextButton239 = Instance.new("TextButton")
        TextButton239.LayoutOrder = 1
        TextButton239.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton239.Text = "meteor  x"
        TextButton239.AutoButtonColor = false
        TextButton239.Font = Enum.Font.GothamBold
        TextButton239.AutomaticSize = Enum.AutomaticSize.X
        TextButton239.Size = UDim2.fromOffset(0, 22)
        TextButton239.BorderSizePixel = 0
        TextButton239.TextSize = 10
        TextButton239.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton239.Parent = Frame202
        local UICorner480 = Instance.new("UICorner")
        UICorner480.CornerRadius = UDim.new(0, 11)
        UICorner480.Parent = TextButton239
        local UIPadding189 = Instance.new("UIPadding")
        UIPadding189.PaddingTop = UDim.new(0, 0)
        UIPadding189.PaddingBottom = UDim.new(0, 0)
        UIPadding189.PaddingLeft = UDim.new(0, 9)
        UIPadding189.PaddingRight = UDim.new(0, 9)
        UIPadding189.Parent = TextButton239
        local UIStroke288 = Instance.new("UIStroke")
        UIStroke288.Thickness = 1
        UIStroke288.Transparency = 0.9
        UIStroke288.Color = Color3.fromRGB(246, 247, 255)
        UIStroke288.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke288.Parent = TextButton239
        TextButton239.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton240 = Instance.new("TextButton")
        TextButton240.LayoutOrder = 2
        TextButton240.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton240.Text = "vfx  x"
        TextButton240.AutoButtonColor = false
        TextButton240.Font = Enum.Font.GothamBold
        TextButton240.AutomaticSize = Enum.AutomaticSize.X
        TextButton240.Size = UDim2.fromOffset(0, 22)
        TextButton240.BorderSizePixel = 0
        TextButton240.TextSize = 10
        TextButton240.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton240.Parent = Frame202
        local UICorner481 = Instance.new("UICorner")
        UICorner481.CornerRadius = UDim.new(0, 11)
        UICorner481.Parent = TextButton240
        local UIPadding190 = Instance.new("UIPadding")
        UIPadding190.PaddingTop = UDim.new(0, 0)
        UIPadding190.PaddingBottom = UDim.new(0, 0)
        UIPadding190.PaddingLeft = UDim.new(0, 9)
        UIPadding190.PaddingRight = UDim.new(0, 9)
        UIPadding190.Parent = TextButton240
        local UIStroke289 = Instance.new("UIStroke")
        UIStroke289.Thickness = 1
        UIStroke289.Transparency = 0.9
        UIStroke289.Color = Color3.fromRGB(246, 247, 255)
        UIStroke289.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke289.Parent = TextButton240
        TextButton240.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton241 = Instance.new("TextButton")
        TextButton241.LayoutOrder = 3
        TextButton241.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton241.Text = "firework  x"
        TextButton241.AutoButtonColor = false
        TextButton241.Font = Enum.Font.GothamBold
        TextButton241.AutomaticSize = Enum.AutomaticSize.X
        TextButton241.Size = UDim2.fromOffset(0, 22)
        TextButton241.BorderSizePixel = 0
        TextButton241.TextSize = 10
        TextButton241.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton241.Parent = Frame202
        local UICorner482 = Instance.new("UICorner")
        UICorner482.CornerRadius = UDim.new(0, 11)
        UICorner482.Parent = TextButton241
        local UIPadding191 = Instance.new("UIPadding")
        UIPadding191.PaddingTop = UDim.new(0, 0)
        UIPadding191.PaddingBottom = UDim.new(0, 0)
        UIPadding191.PaddingLeft = UDim.new(0, 9)
        UIPadding191.PaddingRight = UDim.new(0, 9)
        UIPadding191.Parent = TextButton241
        local UIStroke290 = Instance.new("UIStroke")
        UIStroke290.Thickness = 1
        UIStroke290.Transparency = 0.9
        UIStroke290.Color = Color3.fromRGB(246, 247, 255)
        UIStroke290.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke290.Parent = TextButton241
        TextButton241.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton242 = Instance.new("TextButton")
        TextButton242.LayoutOrder = 4
        TextButton242.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton242.Text = "comet  x"
        TextButton242.AutoButtonColor = false
        TextButton242.Font = Enum.Font.GothamBold
        TextButton242.AutomaticSize = Enum.AutomaticSize.X
        TextButton242.Size = UDim2.fromOffset(0, 22)
        TextButton242.BorderSizePixel = 0
        TextButton242.TextSize = 10
        TextButton242.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton242.Parent = Frame202
        local UICorner483 = Instance.new("UICorner")
        UICorner483.CornerRadius = UDim.new(0, 11)
        UICorner483.Parent = TextButton242
        local UIPadding192 = Instance.new("UIPadding")
        UIPadding192.PaddingTop = UDim.new(0, 0)
        UIPadding192.PaddingBottom = UDim.new(0, 0)
        UIPadding192.PaddingLeft = UDim.new(0, 9)
        UIPadding192.PaddingRight = UDim.new(0, 9)
        UIPadding192.Parent = TextButton242
        local UIStroke291 = Instance.new("UIStroke")
        UIStroke291.Thickness = 1
        UIStroke291.Transparency = 0.9
        UIStroke291.Color = Color3.fromRGB(246, 247, 255)
        UIStroke291.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke291.Parent = TextButton242
        TextButton242.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton243 = Instance.new("TextButton")
        TextButton243.LayoutOrder = 5
        TextButton243.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton243.Text = "eclipse  x"
        TextButton243.AutoButtonColor = false
        TextButton243.Font = Enum.Font.GothamBold
        TextButton243.AutomaticSize = Enum.AutomaticSize.X
        TextButton243.Size = UDim2.fromOffset(0, 22)
        TextButton243.BorderSizePixel = 0
        TextButton243.TextSize = 10
        TextButton243.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton243.Parent = Frame202
        local UICorner484 = Instance.new("UICorner")
        UICorner484.CornerRadius = UDim.new(0, 11)
        UICorner484.Parent = TextButton243
        local UIPadding193 = Instance.new("UIPadding")
        UIPadding193.PaddingTop = UDim.new(0, 0)
        UIPadding193.PaddingBottom = UDim.new(0, 0)
        UIPadding193.PaddingLeft = UDim.new(0, 9)
        UIPadding193.PaddingRight = UDim.new(0, 9)
        UIPadding193.Parent = TextButton243
        local UIStroke292 = Instance.new("UIStroke")
        UIStroke292.Thickness = 1
        UIStroke292.Transparency = 0.9
        UIStroke292.Color = Color3.fromRGB(246, 247, 255)
        UIStroke292.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke292.Parent = TextButton243
        TextButton243.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton244 = Instance.new("TextButton")
        TextButton244.LayoutOrder = 6
        TextButton244.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton244.Text = "effect  x"
        TextButton244.AutoButtonColor = false
        TextButton244.Font = Enum.Font.GothamBold
        TextButton244.AutomaticSize = Enum.AutomaticSize.X
        TextButton244.Size = UDim2.fromOffset(0, 22)
        TextButton244.BorderSizePixel = 0
        TextButton244.TextSize = 10
        TextButton244.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton244.Parent = Frame202
        local UICorner485 = Instance.new("UICorner")
        UICorner485.CornerRadius = UDim.new(0, 11)
        UICorner485.Parent = TextButton244
        local UIPadding194 = Instance.new("UIPadding")
        UIPadding194.PaddingTop = UDim.new(0, 0)
        UIPadding194.PaddingBottom = UDim.new(0, 0)
        UIPadding194.PaddingLeft = UDim.new(0, 9)
        UIPadding194.PaddingRight = UDim.new(0, 9)
        UIPadding194.Parent = TextButton244
        local UIStroke293 = Instance.new("UIStroke")
        UIStroke293.Thickness = 1
        UIStroke293.Transparency = 0.9
        UIStroke293.Color = Color3.fromRGB(246, 247, 255)
        UIStroke293.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke293.Parent = TextButton244
        TextButton244.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton78 = Instance.new("TextButton")
    TextButton78.LayoutOrder = 3
    TextButton78.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton78.Text = "meteor  x"
    TextButton78.AutoButtonColor = false
    TextButton78.Font = Enum.Font.GothamBold
    TextButton78.AutomaticSize = Enum.AutomaticSize.X
    TextButton78.Size = UDim2.fromOffset(0, 22)
    TextButton78.BorderSizePixel = 0
    TextButton78.TextSize = 10
    TextButton78.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton78.Parent = Frame202
    local UICorner298 = Instance.new("UICorner")
    UICorner298.CornerRadius = UDim.new(0, 11)
    UICorner298.Parent = TextButton78
    local UIPadding28 = Instance.new("UIPadding")
    UIPadding28.PaddingTop = UDim.new(0, 0)
    UIPadding28.PaddingBottom = UDim.new(0, 0)
    UIPadding28.PaddingLeft = UDim.new(0, 9)
    UIPadding28.PaddingRight = UDim.new(0, 9)
    UIPadding28.Parent = TextButton78
    local UIStroke121 = Instance.new("UIStroke")
    UIStroke121.Thickness = 1
    UIStroke121.Transparency = 0.9
    UIStroke121.Color = Color3.fromRGB(246, 247, 255)
    UIStroke121.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke121.Parent = TextButton78
    TextButton78.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton239:Destroy()
        TextButton240:Destroy()
        TextButton241:Destroy()
        TextButton242:Destroy()
        TextButton243:Destroy()
        TextButton244:Destroy()
        local TextButton245 = Instance.new("TextButton")
        TextButton245.LayoutOrder = 1
        TextButton245.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton245.Text = "meteor  x"
        TextButton245.AutoButtonColor = false
        TextButton245.Font = Enum.Font.GothamBold
        TextButton245.AutomaticSize = Enum.AutomaticSize.X
        TextButton245.Size = UDim2.fromOffset(0, 22)
        TextButton245.BorderSizePixel = 0
        TextButton245.TextSize = 10
        TextButton245.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton245.Parent = Frame202
        local UICorner486 = Instance.new("UICorner")
        UICorner486.CornerRadius = UDim.new(0, 11)
        UICorner486.Parent = TextButton245
        local UIPadding195 = Instance.new("UIPadding")
        UIPadding195.PaddingTop = UDim.new(0, 0)
        UIPadding195.PaddingBottom = UDim.new(0, 0)
        UIPadding195.PaddingLeft = UDim.new(0, 9)
        UIPadding195.PaddingRight = UDim.new(0, 9)
        UIPadding195.Parent = TextButton245
        local UIStroke294 = Instance.new("UIStroke")
        UIStroke294.Thickness = 1
        UIStroke294.Transparency = 0.9
        UIStroke294.Color = Color3.fromRGB(246, 247, 255)
        UIStroke294.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke294.Parent = TextButton245
        TextButton245.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton246 = Instance.new("TextButton")
        TextButton246.LayoutOrder = 2
        TextButton246.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton246.Text = "vfx  x"
        TextButton246.AutoButtonColor = false
        TextButton246.Font = Enum.Font.GothamBold
        TextButton246.AutomaticSize = Enum.AutomaticSize.X
        TextButton246.Size = UDim2.fromOffset(0, 22)
        TextButton246.BorderSizePixel = 0
        TextButton246.TextSize = 10
        TextButton246.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton246.Parent = Frame202
        local UICorner487 = Instance.new("UICorner")
        UICorner487.CornerRadius = UDim.new(0, 11)
        UICorner487.Parent = TextButton246
        local UIPadding196 = Instance.new("UIPadding")
        UIPadding196.PaddingTop = UDim.new(0, 0)
        UIPadding196.PaddingBottom = UDim.new(0, 0)
        UIPadding196.PaddingLeft = UDim.new(0, 9)
        UIPadding196.PaddingRight = UDim.new(0, 9)
        UIPadding196.Parent = TextButton246
        local UIStroke295 = Instance.new("UIStroke")
        UIStroke295.Thickness = 1
        UIStroke295.Transparency = 0.9
        UIStroke295.Color = Color3.fromRGB(246, 247, 255)
        UIStroke295.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke295.Parent = TextButton246
        TextButton246.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton247 = Instance.new("TextButton")
        TextButton247.LayoutOrder = 3
        TextButton247.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton247.Text = "comet  x"
        TextButton247.AutoButtonColor = false
        TextButton247.Font = Enum.Font.GothamBold
        TextButton247.AutomaticSize = Enum.AutomaticSize.X
        TextButton247.Size = UDim2.fromOffset(0, 22)
        TextButton247.BorderSizePixel = 0
        TextButton247.TextSize = 10
        TextButton247.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton247.Parent = Frame202
        local UICorner488 = Instance.new("UICorner")
        UICorner488.CornerRadius = UDim.new(0, 11)
        UICorner488.Parent = TextButton247
        local UIPadding197 = Instance.new("UIPadding")
        UIPadding197.PaddingTop = UDim.new(0, 0)
        UIPadding197.PaddingBottom = UDim.new(0, 0)
        UIPadding197.PaddingLeft = UDim.new(0, 9)
        UIPadding197.PaddingRight = UDim.new(0, 9)
        UIPadding197.Parent = TextButton247
        local UIStroke296 = Instance.new("UIStroke")
        UIStroke296.Thickness = 1
        UIStroke296.Transparency = 0.9
        UIStroke296.Color = Color3.fromRGB(246, 247, 255)
        UIStroke296.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke296.Parent = TextButton247
        TextButton247.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton248 = Instance.new("TextButton")
        TextButton248.LayoutOrder = 4
        TextButton248.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton248.Text = "eclipse  x"
        TextButton248.AutoButtonColor = false
        TextButton248.Font = Enum.Font.GothamBold
        TextButton248.AutomaticSize = Enum.AutomaticSize.X
        TextButton248.Size = UDim2.fromOffset(0, 22)
        TextButton248.BorderSizePixel = 0
        TextButton248.TextSize = 10
        TextButton248.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton248.Parent = Frame202
        local UICorner489 = Instance.new("UICorner")
        UICorner489.CornerRadius = UDim.new(0, 11)
        UICorner489.Parent = TextButton248
        local UIPadding198 = Instance.new("UIPadding")
        UIPadding198.PaddingTop = UDim.new(0, 0)
        UIPadding198.PaddingBottom = UDim.new(0, 0)
        UIPadding198.PaddingLeft = UDim.new(0, 9)
        UIPadding198.PaddingRight = UDim.new(0, 9)
        UIPadding198.Parent = TextButton248
        local UIStroke297 = Instance.new("UIStroke")
        UIStroke297.Thickness = 1
        UIStroke297.Transparency = 0.9
        UIStroke297.Color = Color3.fromRGB(246, 247, 255)
        UIStroke297.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke297.Parent = TextButton248
        TextButton248.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton249 = Instance.new("TextButton")
        TextButton249.LayoutOrder = 5
        TextButton249.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton249.Text = "effect  x"
        TextButton249.AutoButtonColor = false
        TextButton249.Font = Enum.Font.GothamBold
        TextButton249.AutomaticSize = Enum.AutomaticSize.X
        TextButton249.Size = UDim2.fromOffset(0, 22)
        TextButton249.BorderSizePixel = 0
        TextButton249.TextSize = 10
        TextButton249.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton249.Parent = Frame202
        local UICorner490 = Instance.new("UICorner")
        UICorner490.CornerRadius = UDim.new(0, 11)
        UICorner490.Parent = TextButton249
        local UIPadding199 = Instance.new("UIPadding")
        UIPadding199.PaddingTop = UDim.new(0, 0)
        UIPadding199.PaddingBottom = UDim.new(0, 0)
        UIPadding199.PaddingLeft = UDim.new(0, 9)
        UIPadding199.PaddingRight = UDim.new(0, 9)
        UIPadding199.Parent = TextButton249
        local UIStroke298 = Instance.new("UIStroke")
        UIStroke298.Thickness = 1
        UIStroke298.Transparency = 0.9
        UIStroke298.Color = Color3.fromRGB(246, 247, 255)
        UIStroke298.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke298.Parent = TextButton249
        TextButton249.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton79 = Instance.new("TextButton")
    TextButton79.LayoutOrder = 4
    TextButton79.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton79.Text = "storm  x"
    TextButton79.AutoButtonColor = false
    TextButton79.Font = Enum.Font.GothamBold
    TextButton79.AutomaticSize = Enum.AutomaticSize.X
    TextButton79.Size = UDim2.fromOffset(0, 22)
    TextButton79.BorderSizePixel = 0
    TextButton79.TextSize = 10
    TextButton79.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton79.Parent = Frame202
    local UICorner299 = Instance.new("UICorner")
    UICorner299.CornerRadius = UDim.new(0, 11)
    UICorner299.Parent = TextButton79
    local UIPadding29 = Instance.new("UIPadding")
    UIPadding29.PaddingTop = UDim.new(0, 0)
    UIPadding29.PaddingBottom = UDim.new(0, 0)
    UIPadding29.PaddingLeft = UDim.new(0, 9)
    UIPadding29.PaddingRight = UDim.new(0, 9)
    UIPadding29.Parent = TextButton79
    local UIStroke122 = Instance.new("UIStroke")
    UIStroke122.Thickness = 1
    UIStroke122.Transparency = 0.9
    UIStroke122.Color = Color3.fromRGB(246, 247, 255)
    UIStroke122.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke122.Parent = TextButton79
    TextButton79.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton245:Destroy()
        TextButton246:Destroy()
        TextButton247:Destroy()
        TextButton248:Destroy()
        TextButton249:Destroy()
        local TextButton250 = Instance.new("TextButton")
        TextButton250.LayoutOrder = 1
        TextButton250.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton250.Text = "meteor  x"
        TextButton250.AutoButtonColor = false
        TextButton250.Font = Enum.Font.GothamBold
        TextButton250.AutomaticSize = Enum.AutomaticSize.X
        TextButton250.Size = UDim2.fromOffset(0, 22)
        TextButton250.BorderSizePixel = 0
        TextButton250.TextSize = 10
        TextButton250.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton250.Parent = Frame202
        local UICorner491 = Instance.new("UICorner")
        UICorner491.CornerRadius = UDim.new(0, 11)
        UICorner491.Parent = TextButton250
        local UIPadding200 = Instance.new("UIPadding")
        UIPadding200.PaddingTop = UDim.new(0, 0)
        UIPadding200.PaddingBottom = UDim.new(0, 0)
        UIPadding200.PaddingLeft = UDim.new(0, 9)
        UIPadding200.PaddingRight = UDim.new(0, 9)
        UIPadding200.Parent = TextButton250
        local UIStroke299 = Instance.new("UIStroke")
        UIStroke299.Thickness = 1
        UIStroke299.Transparency = 0.9
        UIStroke299.Color = Color3.fromRGB(246, 247, 255)
        UIStroke299.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke299.Parent = TextButton250
        TextButton250.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton251 = Instance.new("TextButton")
        TextButton251.LayoutOrder = 2
        TextButton251.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton251.Text = "vfx  x"
        TextButton251.AutoButtonColor = false
        TextButton251.Font = Enum.Font.GothamBold
        TextButton251.AutomaticSize = Enum.AutomaticSize.X
        TextButton251.Size = UDim2.fromOffset(0, 22)
        TextButton251.BorderSizePixel = 0
        TextButton251.TextSize = 10
        TextButton251.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton251.Parent = Frame202
        local UICorner492 = Instance.new("UICorner")
        UICorner492.CornerRadius = UDim.new(0, 11)
        UICorner492.Parent = TextButton251
        local UIPadding201 = Instance.new("UIPadding")
        UIPadding201.PaddingTop = UDim.new(0, 0)
        UIPadding201.PaddingBottom = UDim.new(0, 0)
        UIPadding201.PaddingLeft = UDim.new(0, 9)
        UIPadding201.PaddingRight = UDim.new(0, 9)
        UIPadding201.Parent = TextButton251
        local UIStroke300 = Instance.new("UIStroke")
        UIStroke300.Thickness = 1
        UIStroke300.Transparency = 0.9
        UIStroke300.Color = Color3.fromRGB(246, 247, 255)
        UIStroke300.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke300.Parent = TextButton251
        TextButton251.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton252 = Instance.new("TextButton")
        TextButton252.LayoutOrder = 3
        TextButton252.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton252.Text = "comet  x"
        TextButton252.AutoButtonColor = false
        TextButton252.Font = Enum.Font.GothamBold
        TextButton252.AutomaticSize = Enum.AutomaticSize.X
        TextButton252.Size = UDim2.fromOffset(0, 22)
        TextButton252.BorderSizePixel = 0
        TextButton252.TextSize = 10
        TextButton252.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton252.Parent = Frame202
        local UICorner493 = Instance.new("UICorner")
        UICorner493.CornerRadius = UDim.new(0, 11)
        UICorner493.Parent = TextButton252
        local UIPadding202 = Instance.new("UIPadding")
        UIPadding202.PaddingTop = UDim.new(0, 0)
        UIPadding202.PaddingBottom = UDim.new(0, 0)
        UIPadding202.PaddingLeft = UDim.new(0, 9)
        UIPadding202.PaddingRight = UDim.new(0, 9)
        UIPadding202.Parent = TextButton252
        local UIStroke301 = Instance.new("UIStroke")
        UIStroke301.Thickness = 1
        UIStroke301.Transparency = 0.9
        UIStroke301.Color = Color3.fromRGB(246, 247, 255)
        UIStroke301.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke301.Parent = TextButton252
        TextButton252.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton253 = Instance.new("TextButton")
        TextButton253.LayoutOrder = 4
        TextButton253.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton253.Text = "effect  x"
        TextButton253.AutoButtonColor = false
        TextButton253.Font = Enum.Font.GothamBold
        TextButton253.AutomaticSize = Enum.AutomaticSize.X
        TextButton253.Size = UDim2.fromOffset(0, 22)
        TextButton253.BorderSizePixel = 0
        TextButton253.TextSize = 10
        TextButton253.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton253.Parent = Frame202
        local UICorner494 = Instance.new("UICorner")
        UICorner494.CornerRadius = UDim.new(0, 11)
        UICorner494.Parent = TextButton253
        local UIPadding203 = Instance.new("UIPadding")
        UIPadding203.PaddingTop = UDim.new(0, 0)
        UIPadding203.PaddingBottom = UDim.new(0, 0)
        UIPadding203.PaddingLeft = UDim.new(0, 9)
        UIPadding203.PaddingRight = UDim.new(0, 9)
        UIPadding203.Parent = TextButton253
        local UIStroke302 = Instance.new("UIStroke")
        UIStroke302.Thickness = 1
        UIStroke302.Transparency = 0.9
        UIStroke302.Color = Color3.fromRGB(246, 247, 255)
        UIStroke302.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke302.Parent = TextButton253
        TextButton253.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton80 = Instance.new("TextButton")
    TextButton80.LayoutOrder = 5
    TextButton80.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton80.Text = "tornado  x"
    TextButton80.AutoButtonColor = false
    TextButton80.Font = Enum.Font.GothamBold
    TextButton80.AutomaticSize = Enum.AutomaticSize.X
    TextButton80.Size = UDim2.fromOffset(0, 22)
    TextButton80.BorderSizePixel = 0
    TextButton80.TextSize = 10
    TextButton80.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton80.Parent = Frame202
    local UICorner300 = Instance.new("UICorner")
    UICorner300.CornerRadius = UDim.new(0, 11)
    UICorner300.Parent = TextButton80
    local UIPadding30 = Instance.new("UIPadding")
    UIPadding30.PaddingTop = UDim.new(0, 0)
    UIPadding30.PaddingBottom = UDim.new(0, 0)
    UIPadding30.PaddingLeft = UDim.new(0, 9)
    UIPadding30.PaddingRight = UDim.new(0, 9)
    UIPadding30.Parent = TextButton80
    local UIStroke123 = Instance.new("UIStroke")
    UIStroke123.Thickness = 1
    UIStroke123.Transparency = 0.9
    UIStroke123.Color = Color3.fromRGB(246, 247, 255)
    UIStroke123.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke123.Parent = TextButton80
    TextButton80.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton250:Destroy()
        TextButton251:Destroy()
        TextButton252:Destroy()
        TextButton253:Destroy()
        local TextButton254 = Instance.new("TextButton")
        TextButton254.LayoutOrder = 1
        TextButton254.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton254.Text = "meteor  x"
        TextButton254.AutoButtonColor = false
        TextButton254.Font = Enum.Font.GothamBold
        TextButton254.AutomaticSize = Enum.AutomaticSize.X
        TextButton254.Size = UDim2.fromOffset(0, 22)
        TextButton254.BorderSizePixel = 0
        TextButton254.TextSize = 10
        TextButton254.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton254.Parent = Frame202
        local UICorner495 = Instance.new("UICorner")
        UICorner495.CornerRadius = UDim.new(0, 11)
        UICorner495.Parent = TextButton254
        local UIPadding204 = Instance.new("UIPadding")
        UIPadding204.PaddingTop = UDim.new(0, 0)
        UIPadding204.PaddingBottom = UDim.new(0, 0)
        UIPadding204.PaddingLeft = UDim.new(0, 9)
        UIPadding204.PaddingRight = UDim.new(0, 9)
        UIPadding204.Parent = TextButton254
        local UIStroke303 = Instance.new("UIStroke")
        UIStroke303.Thickness = 1
        UIStroke303.Transparency = 0.9
        UIStroke303.Color = Color3.fromRGB(246, 247, 255)
        UIStroke303.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke303.Parent = TextButton254
        TextButton254.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton255 = Instance.new("TextButton")
        TextButton255.LayoutOrder = 2
        TextButton255.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton255.Text = "vfx  x"
        TextButton255.AutoButtonColor = false
        TextButton255.Font = Enum.Font.GothamBold
        TextButton255.AutomaticSize = Enum.AutomaticSize.X
        TextButton255.Size = UDim2.fromOffset(0, 22)
        TextButton255.BorderSizePixel = 0
        TextButton255.TextSize = 10
        TextButton255.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton255.Parent = Frame202
        local UICorner496 = Instance.new("UICorner")
        UICorner496.CornerRadius = UDim.new(0, 11)
        UICorner496.Parent = TextButton255
        local UIPadding205 = Instance.new("UIPadding")
        UIPadding205.PaddingTop = UDim.new(0, 0)
        UIPadding205.PaddingBottom = UDim.new(0, 0)
        UIPadding205.PaddingLeft = UDim.new(0, 9)
        UIPadding205.PaddingRight = UDim.new(0, 9)
        UIPadding205.Parent = TextButton255
        local UIStroke304 = Instance.new("UIStroke")
        UIStroke304.Thickness = 1
        UIStroke304.Transparency = 0.9
        UIStroke304.Color = Color3.fromRGB(246, 247, 255)
        UIStroke304.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke304.Parent = TextButton255
        TextButton255.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton256 = Instance.new("TextButton")
        TextButton256.LayoutOrder = 3
        TextButton256.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton256.Text = "comet  x"
        TextButton256.AutoButtonColor = false
        TextButton256.Font = Enum.Font.GothamBold
        TextButton256.AutomaticSize = Enum.AutomaticSize.X
        TextButton256.Size = UDim2.fromOffset(0, 22)
        TextButton256.BorderSizePixel = 0
        TextButton256.TextSize = 10
        TextButton256.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton256.Parent = Frame202
        local UICorner497 = Instance.new("UICorner")
        UICorner497.CornerRadius = UDim.new(0, 11)
        UICorner497.Parent = TextButton256
        local UIPadding206 = Instance.new("UIPadding")
        UIPadding206.PaddingTop = UDim.new(0, 0)
        UIPadding206.PaddingBottom = UDim.new(0, 0)
        UIPadding206.PaddingLeft = UDim.new(0, 9)
        UIPadding206.PaddingRight = UDim.new(0, 9)
        UIPadding206.Parent = TextButton256
        local UIStroke305 = Instance.new("UIStroke")
        UIStroke305.Thickness = 1
        UIStroke305.Transparency = 0.9
        UIStroke305.Color = Color3.fromRGB(246, 247, 255)
        UIStroke305.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke305.Parent = TextButton256
        TextButton256.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton257 = Instance.new("TextButton")
        TextButton257.LayoutOrder = 4
        TextButton257.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton257.Text = "effect  x"
        TextButton257.AutoButtonColor = false
        TextButton257.Font = Enum.Font.GothamBold
        TextButton257.AutomaticSize = Enum.AutomaticSize.X
        TextButton257.Size = UDim2.fromOffset(0, 22)
        TextButton257.BorderSizePixel = 0
        TextButton257.TextSize = 10
        TextButton257.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton257.Parent = Frame202
        local UICorner498 = Instance.new("UICorner")
        UICorner498.CornerRadius = UDim.new(0, 11)
        UICorner498.Parent = TextButton257
        local UIPadding207 = Instance.new("UIPadding")
        UIPadding207.PaddingTop = UDim.new(0, 0)
        UIPadding207.PaddingBottom = UDim.new(0, 0)
        UIPadding207.PaddingLeft = UDim.new(0, 9)
        UIPadding207.PaddingRight = UDim.new(0, 9)
        UIPadding207.Parent = TextButton257
        local UIStroke306 = Instance.new("UIStroke")
        UIStroke306.Thickness = 1
        UIStroke306.Transparency = 0.9
        UIStroke306.Color = Color3.fromRGB(246, 247, 255)
        UIStroke306.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke306.Parent = TextButton257
        TextButton257.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton81 = Instance.new("TextButton")
    TextButton81.LayoutOrder = 6
    TextButton81.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton81.Text = "blizzard  x"
    TextButton81.AutoButtonColor = false
    TextButton81.Font = Enum.Font.GothamBold
    TextButton81.AutomaticSize = Enum.AutomaticSize.X
    TextButton81.Size = UDim2.fromOffset(0, 22)
    TextButton81.BorderSizePixel = 0
    TextButton81.TextSize = 10
    TextButton81.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton81.Parent = Frame202
    local UICorner301 = Instance.new("UICorner")
    UICorner301.CornerRadius = UDim.new(0, 11)
    UICorner301.Parent = TextButton81
    local UIPadding31 = Instance.new("UIPadding")
    UIPadding31.PaddingTop = UDim.new(0, 0)
    UIPadding31.PaddingBottom = UDim.new(0, 0)
    UIPadding31.PaddingLeft = UDim.new(0, 9)
    UIPadding31.PaddingRight = UDim.new(0, 9)
    UIPadding31.Parent = TextButton81
    local UIStroke124 = Instance.new("UIStroke")
    UIStroke124.Thickness = 1
    UIStroke124.Transparency = 0.9
    UIStroke124.Color = Color3.fromRGB(246, 247, 255)
    UIStroke124.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke124.Parent = TextButton81
    TextButton81.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton254:Destroy()
        TextButton255:Destroy()
        TextButton256:Destroy()
        TextButton257:Destroy()
        local TextButton258 = Instance.new("TextButton")
        TextButton258.LayoutOrder = 1
        TextButton258.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton258.Text = "meteor  x"
        TextButton258.AutoButtonColor = false
        TextButton258.Font = Enum.Font.GothamBold
        TextButton258.AutomaticSize = Enum.AutomaticSize.X
        TextButton258.Size = UDim2.fromOffset(0, 22)
        TextButton258.BorderSizePixel = 0
        TextButton258.TextSize = 10
        TextButton258.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton258.Parent = Frame202
        local UICorner499 = Instance.new("UICorner")
        UICorner499.CornerRadius = UDim.new(0, 11)
        UICorner499.Parent = TextButton258
        local UIPadding208 = Instance.new("UIPadding")
        UIPadding208.PaddingTop = UDim.new(0, 0)
        UIPadding208.PaddingBottom = UDim.new(0, 0)
        UIPadding208.PaddingLeft = UDim.new(0, 9)
        UIPadding208.PaddingRight = UDim.new(0, 9)
        UIPadding208.Parent = TextButton258
        local UIStroke307 = Instance.new("UIStroke")
        UIStroke307.Thickness = 1
        UIStroke307.Transparency = 0.9
        UIStroke307.Color = Color3.fromRGB(246, 247, 255)
        UIStroke307.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke307.Parent = TextButton258
        TextButton258.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton259 = Instance.new("TextButton")
        TextButton259.LayoutOrder = 2
        TextButton259.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton259.Text = "vfx  x"
        TextButton259.AutoButtonColor = false
        TextButton259.Font = Enum.Font.GothamBold
        TextButton259.AutomaticSize = Enum.AutomaticSize.X
        TextButton259.Size = UDim2.fromOffset(0, 22)
        TextButton259.BorderSizePixel = 0
        TextButton259.TextSize = 10
        TextButton259.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton259.Parent = Frame202
        local UICorner500 = Instance.new("UICorner")
        UICorner500.CornerRadius = UDim.new(0, 11)
        UICorner500.Parent = TextButton259
        local UIPadding209 = Instance.new("UIPadding")
        UIPadding209.PaddingTop = UDim.new(0, 0)
        UIPadding209.PaddingBottom = UDim.new(0, 0)
        UIPadding209.PaddingLeft = UDim.new(0, 9)
        UIPadding209.PaddingRight = UDim.new(0, 9)
        UIPadding209.Parent = TextButton259
        local UIStroke308 = Instance.new("UIStroke")
        UIStroke308.Thickness = 1
        UIStroke308.Transparency = 0.9
        UIStroke308.Color = Color3.fromRGB(246, 247, 255)
        UIStroke308.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke308.Parent = TextButton259
        TextButton259.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton260 = Instance.new("TextButton")
        TextButton260.LayoutOrder = 3
        TextButton260.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton260.Text = "comet  x"
        TextButton260.AutoButtonColor = false
        TextButton260.Font = Enum.Font.GothamBold
        TextButton260.AutomaticSize = Enum.AutomaticSize.X
        TextButton260.Size = UDim2.fromOffset(0, 22)
        TextButton260.BorderSizePixel = 0
        TextButton260.TextSize = 10
        TextButton260.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton260.Parent = Frame202
        local UICorner501 = Instance.new("UICorner")
        UICorner501.CornerRadius = UDim.new(0, 11)
        UICorner501.Parent = TextButton260
        local UIPadding210 = Instance.new("UIPadding")
        UIPadding210.PaddingTop = UDim.new(0, 0)
        UIPadding210.PaddingBottom = UDim.new(0, 0)
        UIPadding210.PaddingLeft = UDim.new(0, 9)
        UIPadding210.PaddingRight = UDim.new(0, 9)
        UIPadding210.Parent = TextButton260
        local UIStroke309 = Instance.new("UIStroke")
        UIStroke309.Thickness = 1
        UIStroke309.Transparency = 0.9
        UIStroke309.Color = Color3.fromRGB(246, 247, 255)
        UIStroke309.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke309.Parent = TextButton260
        TextButton260.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton261 = Instance.new("TextButton")
        TextButton261.LayoutOrder = 4
        TextButton261.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton261.Text = "effect  x"
        TextButton261.AutoButtonColor = false
        TextButton261.Font = Enum.Font.GothamBold
        TextButton261.AutomaticSize = Enum.AutomaticSize.X
        TextButton261.Size = UDim2.fromOffset(0, 22)
        TextButton261.BorderSizePixel = 0
        TextButton261.TextSize = 10
        TextButton261.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton261.Parent = Frame202
        local UICorner502 = Instance.new("UICorner")
        UICorner502.CornerRadius = UDim.new(0, 11)
        UICorner502.Parent = TextButton261
        local UIPadding211 = Instance.new("UIPadding")
        UIPadding211.PaddingTop = UDim.new(0, 0)
        UIPadding211.PaddingBottom = UDim.new(0, 0)
        UIPadding211.PaddingLeft = UDim.new(0, 9)
        UIPadding211.PaddingRight = UDim.new(0, 9)
        UIPadding211.Parent = TextButton261
        local UIStroke310 = Instance.new("UIStroke")
        UIStroke310.Thickness = 1
        UIStroke310.Transparency = 0.9
        UIStroke310.Color = Color3.fromRGB(246, 247, 255)
        UIStroke310.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke310.Parent = TextButton261
        TextButton261.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton82 = Instance.new("TextButton")
    TextButton82.LayoutOrder = 7
    TextButton82.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton82.Text = "vfx  x"
    TextButton82.AutoButtonColor = false
    TextButton82.Font = Enum.Font.GothamBold
    TextButton82.AutomaticSize = Enum.AutomaticSize.X
    TextButton82.Size = UDim2.fromOffset(0, 22)
    TextButton82.BorderSizePixel = 0
    TextButton82.TextSize = 10
    TextButton82.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton82.Parent = Frame202
    local UICorner302 = Instance.new("UICorner")
    UICorner302.CornerRadius = UDim.new(0, 11)
    UICorner302.Parent = TextButton82
    local UIPadding32 = Instance.new("UIPadding")
    UIPadding32.PaddingTop = UDim.new(0, 0)
    UIPadding32.PaddingBottom = UDim.new(0, 0)
    UIPadding32.PaddingLeft = UDim.new(0, 9)
    UIPadding32.PaddingRight = UDim.new(0, 9)
    UIPadding32.Parent = TextButton82
    local UIStroke125 = Instance.new("UIStroke")
    UIStroke125.Thickness = 1
    UIStroke125.Transparency = 0.9
    UIStroke125.Color = Color3.fromRGB(246, 247, 255)
    UIStroke125.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke125.Parent = TextButton82
    TextButton82.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton258:Destroy()
        TextButton259:Destroy()
        TextButton260:Destroy()
        TextButton261:Destroy()
        local TextButton262 = Instance.new("TextButton")
        TextButton262.LayoutOrder = 1
        TextButton262.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton262.Text = "meteor  x"
        TextButton262.AutoButtonColor = false
        TextButton262.Font = Enum.Font.GothamBold
        TextButton262.AutomaticSize = Enum.AutomaticSize.X
        TextButton262.Size = UDim2.fromOffset(0, 22)
        TextButton262.BorderSizePixel = 0
        TextButton262.TextSize = 10
        TextButton262.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton262.Parent = Frame202
        local UICorner503 = Instance.new("UICorner")
        UICorner503.CornerRadius = UDim.new(0, 11)
        UICorner503.Parent = TextButton262
        local UIPadding212 = Instance.new("UIPadding")
        UIPadding212.PaddingTop = UDim.new(0, 0)
        UIPadding212.PaddingBottom = UDim.new(0, 0)
        UIPadding212.PaddingLeft = UDim.new(0, 9)
        UIPadding212.PaddingRight = UDim.new(0, 9)
        UIPadding212.Parent = TextButton262
        local UIStroke311 = Instance.new("UIStroke")
        UIStroke311.Thickness = 1
        UIStroke311.Transparency = 0.9
        UIStroke311.Color = Color3.fromRGB(246, 247, 255)
        UIStroke311.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke311.Parent = TextButton262
        TextButton262.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton263 = Instance.new("TextButton")
        TextButton263.LayoutOrder = 2
        TextButton263.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton263.Text = "vfx  x"
        TextButton263.AutoButtonColor = false
        TextButton263.Font = Enum.Font.GothamBold
        TextButton263.AutomaticSize = Enum.AutomaticSize.X
        TextButton263.Size = UDim2.fromOffset(0, 22)
        TextButton263.BorderSizePixel = 0
        TextButton263.TextSize = 10
        TextButton263.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton263.Parent = Frame202
        local UICorner504 = Instance.new("UICorner")
        UICorner504.CornerRadius = UDim.new(0, 11)
        UICorner504.Parent = TextButton263
        local UIPadding213 = Instance.new("UIPadding")
        UIPadding213.PaddingTop = UDim.new(0, 0)
        UIPadding213.PaddingBottom = UDim.new(0, 0)
        UIPadding213.PaddingLeft = UDim.new(0, 9)
        UIPadding213.PaddingRight = UDim.new(0, 9)
        UIPadding213.Parent = TextButton263
        local UIStroke312 = Instance.new("UIStroke")
        UIStroke312.Thickness = 1
        UIStroke312.Transparency = 0.9
        UIStroke312.Color = Color3.fromRGB(246, 247, 255)
        UIStroke312.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke312.Parent = TextButton263
        TextButton263.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton264 = Instance.new("TextButton")
        TextButton264.LayoutOrder = 3
        TextButton264.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton264.Text = "comet  x"
        TextButton264.AutoButtonColor = false
        TextButton264.Font = Enum.Font.GothamBold
        TextButton264.AutomaticSize = Enum.AutomaticSize.X
        TextButton264.Size = UDim2.fromOffset(0, 22)
        TextButton264.BorderSizePixel = 0
        TextButton264.TextSize = 10
        TextButton264.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton264.Parent = Frame202
        local UICorner505 = Instance.new("UICorner")
        UICorner505.CornerRadius = UDim.new(0, 11)
        UICorner505.Parent = TextButton264
        local UIPadding214 = Instance.new("UIPadding")
        UIPadding214.PaddingTop = UDim.new(0, 0)
        UIPadding214.PaddingBottom = UDim.new(0, 0)
        UIPadding214.PaddingLeft = UDim.new(0, 9)
        UIPadding214.PaddingRight = UDim.new(0, 9)
        UIPadding214.Parent = TextButton264
        local UIStroke313 = Instance.new("UIStroke")
        UIStroke313.Thickness = 1
        UIStroke313.Transparency = 0.9
        UIStroke313.Color = Color3.fromRGB(246, 247, 255)
        UIStroke313.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke313.Parent = TextButton264
        TextButton264.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton265 = Instance.new("TextButton")
        TextButton265.LayoutOrder = 4
        TextButton265.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton265.Text = "effect  x"
        TextButton265.AutoButtonColor = false
        TextButton265.Font = Enum.Font.GothamBold
        TextButton265.AutomaticSize = Enum.AutomaticSize.X
        TextButton265.Size = UDim2.fromOffset(0, 22)
        TextButton265.BorderSizePixel = 0
        TextButton265.TextSize = 10
        TextButton265.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton265.Parent = Frame202
        local UICorner506 = Instance.new("UICorner")
        UICorner506.CornerRadius = UDim.new(0, 11)
        UICorner506.Parent = TextButton265
        local UIPadding215 = Instance.new("UIPadding")
        UIPadding215.PaddingTop = UDim.new(0, 0)
        UIPadding215.PaddingBottom = UDim.new(0, 0)
        UIPadding215.PaddingLeft = UDim.new(0, 9)
        UIPadding215.PaddingRight = UDim.new(0, 9)
        UIPadding215.Parent = TextButton265
        local UIStroke314 = Instance.new("UIStroke")
        UIStroke314.Thickness = 1
        UIStroke314.Transparency = 0.9
        UIStroke314.Color = Color3.fromRGB(246, 247, 255)
        UIStroke314.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke314.Parent = TextButton265
        TextButton265.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton83 = Instance.new("TextButton")
    TextButton83.LayoutOrder = 8
    TextButton83.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton83.Text = "confetti  x"
    TextButton83.AutoButtonColor = false
    TextButton83.Font = Enum.Font.GothamBold
    TextButton83.AutomaticSize = Enum.AutomaticSize.X
    TextButton83.Size = UDim2.fromOffset(0, 22)
    TextButton83.BorderSizePixel = 0
    TextButton83.TextSize = 10
    TextButton83.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton83.Parent = Frame202
    local UICorner303 = Instance.new("UICorner")
    UICorner303.CornerRadius = UDim.new(0, 11)
    UICorner303.Parent = TextButton83
    local UIPadding33 = Instance.new("UIPadding")
    UIPadding33.PaddingTop = UDim.new(0, 0)
    UIPadding33.PaddingBottom = UDim.new(0, 0)
    UIPadding33.PaddingLeft = UDim.new(0, 9)
    UIPadding33.PaddingRight = UDim.new(0, 9)
    UIPadding33.Parent = TextButton83
    local UIStroke126 = Instance.new("UIStroke")
    UIStroke126.Thickness = 1
    UIStroke126.Transparency = 0.9
    UIStroke126.Color = Color3.fromRGB(246, 247, 255)
    UIStroke126.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke126.Parent = TextButton83
    TextButton83.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton262:Destroy()
        TextButton263:Destroy()
        TextButton264:Destroy()
        TextButton265:Destroy()
        local TextButton266 = Instance.new("TextButton")
        TextButton266.LayoutOrder = 1
        TextButton266.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton266.Text = "meteor  x"
        TextButton266.AutoButtonColor = false
        TextButton266.Font = Enum.Font.GothamBold
        TextButton266.AutomaticSize = Enum.AutomaticSize.X
        TextButton266.Size = UDim2.fromOffset(0, 22)
        TextButton266.BorderSizePixel = 0
        TextButton266.TextSize = 10
        TextButton266.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton266.Parent = Frame202
        local UICorner507 = Instance.new("UICorner")
        UICorner507.CornerRadius = UDim.new(0, 11)
        UICorner507.Parent = TextButton266
        local UIPadding216 = Instance.new("UIPadding")
        UIPadding216.PaddingTop = UDim.new(0, 0)
        UIPadding216.PaddingBottom = UDim.new(0, 0)
        UIPadding216.PaddingLeft = UDim.new(0, 9)
        UIPadding216.PaddingRight = UDim.new(0, 9)
        UIPadding216.Parent = TextButton266
        local UIStroke315 = Instance.new("UIStroke")
        UIStroke315.Thickness = 1
        UIStroke315.Transparency = 0.9
        UIStroke315.Color = Color3.fromRGB(246, 247, 255)
        UIStroke315.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke315.Parent = TextButton266
        TextButton266.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton267 = Instance.new("TextButton")
        TextButton267.LayoutOrder = 2
        TextButton267.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton267.Text = "vfx  x"
        TextButton267.AutoButtonColor = false
        TextButton267.Font = Enum.Font.GothamBold
        TextButton267.AutomaticSize = Enum.AutomaticSize.X
        TextButton267.Size = UDim2.fromOffset(0, 22)
        TextButton267.BorderSizePixel = 0
        TextButton267.TextSize = 10
        TextButton267.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton267.Parent = Frame202
        local UICorner508 = Instance.new("UICorner")
        UICorner508.CornerRadius = UDim.new(0, 11)
        UICorner508.Parent = TextButton267
        local UIPadding217 = Instance.new("UIPadding")
        UIPadding217.PaddingTop = UDim.new(0, 0)
        UIPadding217.PaddingBottom = UDim.new(0, 0)
        UIPadding217.PaddingLeft = UDim.new(0, 9)
        UIPadding217.PaddingRight = UDim.new(0, 9)
        UIPadding217.Parent = TextButton267
        local UIStroke316 = Instance.new("UIStroke")
        UIStroke316.Thickness = 1
        UIStroke316.Transparency = 0.9
        UIStroke316.Color = Color3.fromRGB(246, 247, 255)
        UIStroke316.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke316.Parent = TextButton267
        TextButton267.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton268 = Instance.new("TextButton")
        TextButton268.LayoutOrder = 3
        TextButton268.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton268.Text = "comet  x"
        TextButton268.AutoButtonColor = false
        TextButton268.Font = Enum.Font.GothamBold
        TextButton268.AutomaticSize = Enum.AutomaticSize.X
        TextButton268.Size = UDim2.fromOffset(0, 22)
        TextButton268.BorderSizePixel = 0
        TextButton268.TextSize = 10
        TextButton268.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton268.Parent = Frame202
        local UICorner509 = Instance.new("UICorner")
        UICorner509.CornerRadius = UDim.new(0, 11)
        UICorner509.Parent = TextButton268
        local UIPadding218 = Instance.new("UIPadding")
        UIPadding218.PaddingTop = UDim.new(0, 0)
        UIPadding218.PaddingBottom = UDim.new(0, 0)
        UIPadding218.PaddingLeft = UDim.new(0, 9)
        UIPadding218.PaddingRight = UDim.new(0, 9)
        UIPadding218.Parent = TextButton268
        local UIStroke317 = Instance.new("UIStroke")
        UIStroke317.Thickness = 1
        UIStroke317.Transparency = 0.9
        UIStroke317.Color = Color3.fromRGB(246, 247, 255)
        UIStroke317.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke317.Parent = TextButton268
        TextButton268.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton269 = Instance.new("TextButton")
        TextButton269.LayoutOrder = 4
        TextButton269.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton269.Text = "effect  x"
        TextButton269.AutoButtonColor = false
        TextButton269.Font = Enum.Font.GothamBold
        TextButton269.AutomaticSize = Enum.AutomaticSize.X
        TextButton269.Size = UDim2.fromOffset(0, 22)
        TextButton269.BorderSizePixel = 0
        TextButton269.TextSize = 10
        TextButton269.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton269.Parent = Frame202
        local UICorner510 = Instance.new("UICorner")
        UICorner510.CornerRadius = UDim.new(0, 11)
        UICorner510.Parent = TextButton269
        local UIPadding219 = Instance.new("UIPadding")
        UIPadding219.PaddingTop = UDim.new(0, 0)
        UIPadding219.PaddingBottom = UDim.new(0, 0)
        UIPadding219.PaddingLeft = UDim.new(0, 9)
        UIPadding219.PaddingRight = UDim.new(0, 9)
        UIPadding219.Parent = TextButton269
        local UIStroke318 = Instance.new("UIStroke")
        UIStroke318.Thickness = 1
        UIStroke318.Transparency = 0.9
        UIStroke318.Color = Color3.fromRGB(246, 247, 255)
        UIStroke318.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke318.Parent = TextButton269
        TextButton269.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton84 = Instance.new("TextButton")
    TextButton84.LayoutOrder = 9
    TextButton84.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton84.Text = "firework  x"
    TextButton84.AutoButtonColor = false
    TextButton84.Font = Enum.Font.GothamBold
    TextButton84.AutomaticSize = Enum.AutomaticSize.X
    TextButton84.Size = UDim2.fromOffset(0, 22)
    TextButton84.BorderSizePixel = 0
    TextButton84.TextSize = 10
    TextButton84.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton84.Parent = Frame202
    local UICorner304 = Instance.new("UICorner")
    UICorner304.CornerRadius = UDim.new(0, 11)
    UICorner304.Parent = TextButton84
    local UIPadding34 = Instance.new("UIPadding")
    UIPadding34.PaddingTop = UDim.new(0, 0)
    UIPadding34.PaddingBottom = UDim.new(0, 0)
    UIPadding34.PaddingLeft = UDim.new(0, 9)
    UIPadding34.PaddingRight = UDim.new(0, 9)
    UIPadding34.Parent = TextButton84
    local UIStroke127 = Instance.new("UIStroke")
    UIStroke127.Thickness = 1
    UIStroke127.Transparency = 0.9
    UIStroke127.Color = Color3.fromRGB(246, 247, 255)
    UIStroke127.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke127.Parent = TextButton84
    TextButton84.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton266:Destroy()
        TextButton267:Destroy()
        TextButton268:Destroy()
        TextButton269:Destroy()
        local TextButton270 = Instance.new("TextButton")
        TextButton270.LayoutOrder = 1
        TextButton270.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton270.Text = "meteor  x"
        TextButton270.AutoButtonColor = false
        TextButton270.Font = Enum.Font.GothamBold
        TextButton270.AutomaticSize = Enum.AutomaticSize.X
        TextButton270.Size = UDim2.fromOffset(0, 22)
        TextButton270.BorderSizePixel = 0
        TextButton270.TextSize = 10
        TextButton270.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton270.Parent = Frame202
        local UICorner511 = Instance.new("UICorner")
        UICorner511.CornerRadius = UDim.new(0, 11)
        UICorner511.Parent = TextButton270
        local UIPadding220 = Instance.new("UIPadding")
        UIPadding220.PaddingTop = UDim.new(0, 0)
        UIPadding220.PaddingBottom = UDim.new(0, 0)
        UIPadding220.PaddingLeft = UDim.new(0, 9)
        UIPadding220.PaddingRight = UDim.new(0, 9)
        UIPadding220.Parent = TextButton270
        local UIStroke319 = Instance.new("UIStroke")
        UIStroke319.Thickness = 1
        UIStroke319.Transparency = 0.9
        UIStroke319.Color = Color3.fromRGB(246, 247, 255)
        UIStroke319.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke319.Parent = TextButton270
        TextButton270.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton271 = Instance.new("TextButton")
        TextButton271.LayoutOrder = 2
        TextButton271.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton271.Text = "vfx  x"
        TextButton271.AutoButtonColor = false
        TextButton271.Font = Enum.Font.GothamBold
        TextButton271.AutomaticSize = Enum.AutomaticSize.X
        TextButton271.Size = UDim2.fromOffset(0, 22)
        TextButton271.BorderSizePixel = 0
        TextButton271.TextSize = 10
        TextButton271.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton271.Parent = Frame202
        local UICorner512 = Instance.new("UICorner")
        UICorner512.CornerRadius = UDim.new(0, 11)
        UICorner512.Parent = TextButton271
        local UIPadding221 = Instance.new("UIPadding")
        UIPadding221.PaddingTop = UDim.new(0, 0)
        UIPadding221.PaddingBottom = UDim.new(0, 0)
        UIPadding221.PaddingLeft = UDim.new(0, 9)
        UIPadding221.PaddingRight = UDim.new(0, 9)
        UIPadding221.Parent = TextButton271
        local UIStroke320 = Instance.new("UIStroke")
        UIStroke320.Thickness = 1
        UIStroke320.Transparency = 0.9
        UIStroke320.Color = Color3.fromRGB(246, 247, 255)
        UIStroke320.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke320.Parent = TextButton271
        TextButton271.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton272 = Instance.new("TextButton")
        TextButton272.LayoutOrder = 3
        TextButton272.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton272.Text = "comet  x"
        TextButton272.AutoButtonColor = false
        TextButton272.Font = Enum.Font.GothamBold
        TextButton272.AutomaticSize = Enum.AutomaticSize.X
        TextButton272.Size = UDim2.fromOffset(0, 22)
        TextButton272.BorderSizePixel = 0
        TextButton272.TextSize = 10
        TextButton272.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton272.Parent = Frame202
        local UICorner513 = Instance.new("UICorner")
        UICorner513.CornerRadius = UDim.new(0, 11)
        UICorner513.Parent = TextButton272
        local UIPadding222 = Instance.new("UIPadding")
        UIPadding222.PaddingTop = UDim.new(0, 0)
        UIPadding222.PaddingBottom = UDim.new(0, 0)
        UIPadding222.PaddingLeft = UDim.new(0, 9)
        UIPadding222.PaddingRight = UDim.new(0, 9)
        UIPadding222.Parent = TextButton272
        local UIStroke321 = Instance.new("UIStroke")
        UIStroke321.Thickness = 1
        UIStroke321.Transparency = 0.9
        UIStroke321.Color = Color3.fromRGB(246, 247, 255)
        UIStroke321.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke321.Parent = TextButton272
        TextButton272.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton273 = Instance.new("TextButton")
        TextButton273.LayoutOrder = 4
        TextButton273.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton273.Text = "effect  x"
        TextButton273.AutoButtonColor = false
        TextButton273.Font = Enum.Font.GothamBold
        TextButton273.AutomaticSize = Enum.AutomaticSize.X
        TextButton273.Size = UDim2.fromOffset(0, 22)
        TextButton273.BorderSizePixel = 0
        TextButton273.TextSize = 10
        TextButton273.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton273.Parent = Frame202
        local UICorner514 = Instance.new("UICorner")
        UICorner514.CornerRadius = UDim.new(0, 11)
        UICorner514.Parent = TextButton273
        local UIPadding223 = Instance.new("UIPadding")
        UIPadding223.PaddingTop = UDim.new(0, 0)
        UIPadding223.PaddingBottom = UDim.new(0, 0)
        UIPadding223.PaddingLeft = UDim.new(0, 9)
        UIPadding223.PaddingRight = UDim.new(0, 9)
        UIPadding223.Parent = TextButton273
        local UIStroke322 = Instance.new("UIStroke")
        UIStroke322.Thickness = 1
        UIStroke322.Transparency = 0.9
        UIStroke322.Color = Color3.fromRGB(246, 247, 255)
        UIStroke322.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke322.Parent = TextButton273
        TextButton273.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton85 = Instance.new("TextButton")
    TextButton85.LayoutOrder = 10
    TextButton85.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton85.Text = "lightning  x"
    TextButton85.AutoButtonColor = false
    TextButton85.Font = Enum.Font.GothamBold
    TextButton85.AutomaticSize = Enum.AutomaticSize.X
    TextButton85.Size = UDim2.fromOffset(0, 22)
    TextButton85.BorderSizePixel = 0
    TextButton85.TextSize = 10
    TextButton85.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton85.Parent = Frame202
    local UICorner305 = Instance.new("UICorner")
    UICorner305.CornerRadius = UDim.new(0, 11)
    UICorner305.Parent = TextButton85
    local UIPadding35 = Instance.new("UIPadding")
    UIPadding35.PaddingTop = UDim.new(0, 0)
    UIPadding35.PaddingBottom = UDim.new(0, 0)
    UIPadding35.PaddingLeft = UDim.new(0, 9)
    UIPadding35.PaddingRight = UDim.new(0, 9)
    UIPadding35.Parent = TextButton85
    local UIStroke128 = Instance.new("UIStroke")
    UIStroke128.Thickness = 1
    UIStroke128.Transparency = 0.9
    UIStroke128.Color = Color3.fromRGB(246, 247, 255)
    UIStroke128.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke128.Parent = TextButton85
    TextButton85.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton270:Destroy()
        TextButton271:Destroy()
        TextButton272:Destroy()
        TextButton273:Destroy()
        local TextButton274 = Instance.new("TextButton")
        TextButton274.LayoutOrder = 1
        TextButton274.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton274.Text = "meteor  x"
        TextButton274.AutoButtonColor = false
        TextButton274.Font = Enum.Font.GothamBold
        TextButton274.AutomaticSize = Enum.AutomaticSize.X
        TextButton274.Size = UDim2.fromOffset(0, 22)
        TextButton274.BorderSizePixel = 0
        TextButton274.TextSize = 10
        TextButton274.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton274.Parent = Frame202
        local UICorner515 = Instance.new("UICorner")
        UICorner515.CornerRadius = UDim.new(0, 11)
        UICorner515.Parent = TextButton274
        local UIPadding224 = Instance.new("UIPadding")
        UIPadding224.PaddingTop = UDim.new(0, 0)
        UIPadding224.PaddingBottom = UDim.new(0, 0)
        UIPadding224.PaddingLeft = UDim.new(0, 9)
        UIPadding224.PaddingRight = UDim.new(0, 9)
        UIPadding224.Parent = TextButton274
        local UIStroke323 = Instance.new("UIStroke")
        UIStroke323.Thickness = 1
        UIStroke323.Transparency = 0.9
        UIStroke323.Color = Color3.fromRGB(246, 247, 255)
        UIStroke323.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke323.Parent = TextButton274
        TextButton274.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton275 = Instance.new("TextButton")
        TextButton275.LayoutOrder = 2
        TextButton275.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton275.Text = "vfx  x"
        TextButton275.AutoButtonColor = false
        TextButton275.Font = Enum.Font.GothamBold
        TextButton275.AutomaticSize = Enum.AutomaticSize.X
        TextButton275.Size = UDim2.fromOffset(0, 22)
        TextButton275.BorderSizePixel = 0
        TextButton275.TextSize = 10
        TextButton275.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton275.Parent = Frame202
        local UICorner516 = Instance.new("UICorner")
        UICorner516.CornerRadius = UDim.new(0, 11)
        UICorner516.Parent = TextButton275
        local UIPadding225 = Instance.new("UIPadding")
        UIPadding225.PaddingTop = UDim.new(0, 0)
        UIPadding225.PaddingBottom = UDim.new(0, 0)
        UIPadding225.PaddingLeft = UDim.new(0, 9)
        UIPadding225.PaddingRight = UDim.new(0, 9)
        UIPadding225.Parent = TextButton275
        local UIStroke324 = Instance.new("UIStroke")
        UIStroke324.Thickness = 1
        UIStroke324.Transparency = 0.9
        UIStroke324.Color = Color3.fromRGB(246, 247, 255)
        UIStroke324.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke324.Parent = TextButton275
        TextButton275.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton276 = Instance.new("TextButton")
        TextButton276.LayoutOrder = 3
        TextButton276.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton276.Text = "comet  x"
        TextButton276.AutoButtonColor = false
        TextButton276.Font = Enum.Font.GothamBold
        TextButton276.AutomaticSize = Enum.AutomaticSize.X
        TextButton276.Size = UDim2.fromOffset(0, 22)
        TextButton276.BorderSizePixel = 0
        TextButton276.TextSize = 10
        TextButton276.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton276.Parent = Frame202
        local UICorner517 = Instance.new("UICorner")
        UICorner517.CornerRadius = UDim.new(0, 11)
        UICorner517.Parent = TextButton276
        local UIPadding226 = Instance.new("UIPadding")
        UIPadding226.PaddingTop = UDim.new(0, 0)
        UIPadding226.PaddingBottom = UDim.new(0, 0)
        UIPadding226.PaddingLeft = UDim.new(0, 9)
        UIPadding226.PaddingRight = UDim.new(0, 9)
        UIPadding226.Parent = TextButton276
        local UIStroke325 = Instance.new("UIStroke")
        UIStroke325.Thickness = 1
        UIStroke325.Transparency = 0.9
        UIStroke325.Color = Color3.fromRGB(246, 247, 255)
        UIStroke325.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke325.Parent = TextButton276
        TextButton276.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton277 = Instance.new("TextButton")
        TextButton277.LayoutOrder = 4
        TextButton277.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton277.Text = "effect  x"
        TextButton277.AutoButtonColor = false
        TextButton277.Font = Enum.Font.GothamBold
        TextButton277.AutomaticSize = Enum.AutomaticSize.X
        TextButton277.Size = UDim2.fromOffset(0, 22)
        TextButton277.BorderSizePixel = 0
        TextButton277.TextSize = 10
        TextButton277.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton277.Parent = Frame202
        local UICorner518 = Instance.new("UICorner")
        UICorner518.CornerRadius = UDim.new(0, 11)
        UICorner518.Parent = TextButton277
        local UIPadding227 = Instance.new("UIPadding")
        UIPadding227.PaddingTop = UDim.new(0, 0)
        UIPadding227.PaddingBottom = UDim.new(0, 0)
        UIPadding227.PaddingLeft = UDim.new(0, 9)
        UIPadding227.PaddingRight = UDim.new(0, 9)
        UIPadding227.Parent = TextButton277
        local UIStroke326 = Instance.new("UIStroke")
        UIStroke326.Thickness = 1
        UIStroke326.Transparency = 0.9
        UIStroke326.Color = Color3.fromRGB(246, 247, 255)
        UIStroke326.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke326.Parent = TextButton277
        TextButton277.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton86 = Instance.new("TextButton")
    TextButton86.LayoutOrder = 11
    TextButton86.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton86.Text = "comet  x"
    TextButton86.AutoButtonColor = false
    TextButton86.Font = Enum.Font.GothamBold
    TextButton86.AutomaticSize = Enum.AutomaticSize.X
    TextButton86.Size = UDim2.fromOffset(0, 22)
    TextButton86.BorderSizePixel = 0
    TextButton86.TextSize = 10
    TextButton86.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton86.Parent = Frame202
    local UICorner306 = Instance.new("UICorner")
    UICorner306.CornerRadius = UDim.new(0, 11)
    UICorner306.Parent = TextButton86
    local UIPadding36 = Instance.new("UIPadding")
    UIPadding36.PaddingTop = UDim.new(0, 0)
    UIPadding36.PaddingBottom = UDim.new(0, 0)
    UIPadding36.PaddingLeft = UDim.new(0, 9)
    UIPadding36.PaddingRight = UDim.new(0, 9)
    UIPadding36.Parent = TextButton86
    local UIStroke129 = Instance.new("UIStroke")
    UIStroke129.Thickness = 1
    UIStroke129.Transparency = 0.9
    UIStroke129.Color = Color3.fromRGB(246, 247, 255)
    UIStroke129.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke129.Parent = TextButton86
    TextButton86.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton274:Destroy()
        TextButton275:Destroy()
        TextButton276:Destroy()
        TextButton277:Destroy()
        local TextButton278 = Instance.new("TextButton")
        TextButton278.LayoutOrder = 1
        TextButton278.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton278.Text = "meteor  x"
        TextButton278.AutoButtonColor = false
        TextButton278.Font = Enum.Font.GothamBold
        TextButton278.AutomaticSize = Enum.AutomaticSize.X
        TextButton278.Size = UDim2.fromOffset(0, 22)
        TextButton278.BorderSizePixel = 0
        TextButton278.TextSize = 10
        TextButton278.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton278.Parent = Frame202
        local UICorner519 = Instance.new("UICorner")
        UICorner519.CornerRadius = UDim.new(0, 11)
        UICorner519.Parent = TextButton278
        local UIPadding228 = Instance.new("UIPadding")
        UIPadding228.PaddingTop = UDim.new(0, 0)
        UIPadding228.PaddingBottom = UDim.new(0, 0)
        UIPadding228.PaddingLeft = UDim.new(0, 9)
        UIPadding228.PaddingRight = UDim.new(0, 9)
        UIPadding228.Parent = TextButton278
        local UIStroke327 = Instance.new("UIStroke")
        UIStroke327.Thickness = 1
        UIStroke327.Transparency = 0.9
        UIStroke327.Color = Color3.fromRGB(246, 247, 255)
        UIStroke327.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke327.Parent = TextButton278
        TextButton278.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton279 = Instance.new("TextButton")
        TextButton279.LayoutOrder = 2
        TextButton279.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton279.Text = "vfx  x"
        TextButton279.AutoButtonColor = false
        TextButton279.Font = Enum.Font.GothamBold
        TextButton279.AutomaticSize = Enum.AutomaticSize.X
        TextButton279.Size = UDim2.fromOffset(0, 22)
        TextButton279.BorderSizePixel = 0
        TextButton279.TextSize = 10
        TextButton279.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton279.Parent = Frame202
        local UICorner520 = Instance.new("UICorner")
        UICorner520.CornerRadius = UDim.new(0, 11)
        UICorner520.Parent = TextButton279
        local UIPadding229 = Instance.new("UIPadding")
        UIPadding229.PaddingTop = UDim.new(0, 0)
        UIPadding229.PaddingBottom = UDim.new(0, 0)
        UIPadding229.PaddingLeft = UDim.new(0, 9)
        UIPadding229.PaddingRight = UDim.new(0, 9)
        UIPadding229.Parent = TextButton279
        local UIStroke328 = Instance.new("UIStroke")
        UIStroke328.Thickness = 1
        UIStroke328.Transparency = 0.9
        UIStroke328.Color = Color3.fromRGB(246, 247, 255)
        UIStroke328.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke328.Parent = TextButton279
        TextButton279.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton280 = Instance.new("TextButton")
        TextButton280.LayoutOrder = 3
        TextButton280.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton280.Text = "comet  x"
        TextButton280.AutoButtonColor = false
        TextButton280.Font = Enum.Font.GothamBold
        TextButton280.AutomaticSize = Enum.AutomaticSize.X
        TextButton280.Size = UDim2.fromOffset(0, 22)
        TextButton280.BorderSizePixel = 0
        TextButton280.TextSize = 10
        TextButton280.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton280.Parent = Frame202
        local UICorner521 = Instance.new("UICorner")
        UICorner521.CornerRadius = UDim.new(0, 11)
        UICorner521.Parent = TextButton280
        local UIPadding230 = Instance.new("UIPadding")
        UIPadding230.PaddingTop = UDim.new(0, 0)
        UIPadding230.PaddingBottom = UDim.new(0, 0)
        UIPadding230.PaddingLeft = UDim.new(0, 9)
        UIPadding230.PaddingRight = UDim.new(0, 9)
        UIPadding230.Parent = TextButton280
        local UIStroke329 = Instance.new("UIStroke")
        UIStroke329.Thickness = 1
        UIStroke329.Transparency = 0.9
        UIStroke329.Color = Color3.fromRGB(246, 247, 255)
        UIStroke329.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke329.Parent = TextButton280
        TextButton280.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton281 = Instance.new("TextButton")
        TextButton281.LayoutOrder = 4
        TextButton281.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton281.Text = "effect  x"
        TextButton281.AutoButtonColor = false
        TextButton281.Font = Enum.Font.GothamBold
        TextButton281.AutomaticSize = Enum.AutomaticSize.X
        TextButton281.Size = UDim2.fromOffset(0, 22)
        TextButton281.BorderSizePixel = 0
        TextButton281.TextSize = 10
        TextButton281.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton281.Parent = Frame202
        local UICorner522 = Instance.new("UICorner")
        UICorner522.CornerRadius = UDim.new(0, 11)
        UICorner522.Parent = TextButton281
        local UIPadding231 = Instance.new("UIPadding")
        UIPadding231.PaddingTop = UDim.new(0, 0)
        UIPadding231.PaddingBottom = UDim.new(0, 0)
        UIPadding231.PaddingLeft = UDim.new(0, 9)
        UIPadding231.PaddingRight = UDim.new(0, 9)
        UIPadding231.Parent = TextButton281
        local UIStroke330 = Instance.new("UIStroke")
        UIStroke330.Thickness = 1
        UIStroke330.Transparency = 0.9
        UIStroke330.Color = Color3.fromRGB(246, 247, 255)
        UIStroke330.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke330.Parent = TextButton281
        TextButton281.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton87 = Instance.new("TextButton")
    TextButton87.LayoutOrder = 12
    TextButton87.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton87.Text = "asteroid  x"
    TextButton87.AutoButtonColor = false
    TextButton87.Font = Enum.Font.GothamBold
    TextButton87.AutomaticSize = Enum.AutomaticSize.X
    TextButton87.Size = UDim2.fromOffset(0, 22)
    TextButton87.BorderSizePixel = 0
    TextButton87.TextSize = 10
    TextButton87.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton87.Parent = Frame202
    local UICorner307 = Instance.new("UICorner")
    UICorner307.CornerRadius = UDim.new(0, 11)
    UICorner307.Parent = TextButton87
    local UIPadding37 = Instance.new("UIPadding")
    UIPadding37.PaddingTop = UDim.new(0, 0)
    UIPadding37.PaddingBottom = UDim.new(0, 0)
    UIPadding37.PaddingLeft = UDim.new(0, 9)
    UIPadding37.PaddingRight = UDim.new(0, 9)
    UIPadding37.Parent = TextButton87
    local UIStroke130 = Instance.new("UIStroke")
    UIStroke130.Thickness = 1
    UIStroke130.Transparency = 0.9
    UIStroke130.Color = Color3.fromRGB(246, 247, 255)
    UIStroke130.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke130.Parent = TextButton87
    TextButton87.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton278:Destroy()
        TextButton279:Destroy()
        TextButton280:Destroy()
        TextButton281:Destroy()
        local TextButton282 = Instance.new("TextButton")
        TextButton282.LayoutOrder = 1
        TextButton282.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton282.Text = "meteor  x"
        TextButton282.AutoButtonColor = false
        TextButton282.Font = Enum.Font.GothamBold
        TextButton282.AutomaticSize = Enum.AutomaticSize.X
        TextButton282.Size = UDim2.fromOffset(0, 22)
        TextButton282.BorderSizePixel = 0
        TextButton282.TextSize = 10
        TextButton282.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton282.Parent = Frame202
        local UICorner523 = Instance.new("UICorner")
        UICorner523.CornerRadius = UDim.new(0, 11)
        UICorner523.Parent = TextButton282
        local UIPadding232 = Instance.new("UIPadding")
        UIPadding232.PaddingTop = UDim.new(0, 0)
        UIPadding232.PaddingBottom = UDim.new(0, 0)
        UIPadding232.PaddingLeft = UDim.new(0, 9)
        UIPadding232.PaddingRight = UDim.new(0, 9)
        UIPadding232.Parent = TextButton282
        local UIStroke331 = Instance.new("UIStroke")
        UIStroke331.Thickness = 1
        UIStroke331.Transparency = 0.9
        UIStroke331.Color = Color3.fromRGB(246, 247, 255)
        UIStroke331.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke331.Parent = TextButton282
        TextButton282.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton283 = Instance.new("TextButton")
        TextButton283.LayoutOrder = 2
        TextButton283.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton283.Text = "vfx  x"
        TextButton283.AutoButtonColor = false
        TextButton283.Font = Enum.Font.GothamBold
        TextButton283.AutomaticSize = Enum.AutomaticSize.X
        TextButton283.Size = UDim2.fromOffset(0, 22)
        TextButton283.BorderSizePixel = 0
        TextButton283.TextSize = 10
        TextButton283.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton283.Parent = Frame202
        local UICorner524 = Instance.new("UICorner")
        UICorner524.CornerRadius = UDim.new(0, 11)
        UICorner524.Parent = TextButton283
        local UIPadding233 = Instance.new("UIPadding")
        UIPadding233.PaddingTop = UDim.new(0, 0)
        UIPadding233.PaddingBottom = UDim.new(0, 0)
        UIPadding233.PaddingLeft = UDim.new(0, 9)
        UIPadding233.PaddingRight = UDim.new(0, 9)
        UIPadding233.Parent = TextButton283
        local UIStroke332 = Instance.new("UIStroke")
        UIStroke332.Thickness = 1
        UIStroke332.Transparency = 0.9
        UIStroke332.Color = Color3.fromRGB(246, 247, 255)
        UIStroke332.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke332.Parent = TextButton283
        TextButton283.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton284 = Instance.new("TextButton")
        TextButton284.LayoutOrder = 3
        TextButton284.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton284.Text = "comet  x"
        TextButton284.AutoButtonColor = false
        TextButton284.Font = Enum.Font.GothamBold
        TextButton284.AutomaticSize = Enum.AutomaticSize.X
        TextButton284.Size = UDim2.fromOffset(0, 22)
        TextButton284.BorderSizePixel = 0
        TextButton284.TextSize = 10
        TextButton284.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton284.Parent = Frame202
        local UICorner525 = Instance.new("UICorner")
        UICorner525.CornerRadius = UDim.new(0, 11)
        UICorner525.Parent = TextButton284
        local UIPadding234 = Instance.new("UIPadding")
        UIPadding234.PaddingTop = UDim.new(0, 0)
        UIPadding234.PaddingBottom = UDim.new(0, 0)
        UIPadding234.PaddingLeft = UDim.new(0, 9)
        UIPadding234.PaddingRight = UDim.new(0, 9)
        UIPadding234.Parent = TextButton284
        local UIStroke333 = Instance.new("UIStroke")
        UIStroke333.Thickness = 1
        UIStroke333.Transparency = 0.9
        UIStroke333.Color = Color3.fromRGB(246, 247, 255)
        UIStroke333.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke333.Parent = TextButton284
        TextButton284.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton285 = Instance.new("TextButton")
        TextButton285.LayoutOrder = 4
        TextButton285.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton285.Text = "effect  x"
        TextButton285.AutoButtonColor = false
        TextButton285.Font = Enum.Font.GothamBold
        TextButton285.AutomaticSize = Enum.AutomaticSize.X
        TextButton285.Size = UDim2.fromOffset(0, 22)
        TextButton285.BorderSizePixel = 0
        TextButton285.TextSize = 10
        TextButton285.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton285.Parent = Frame202
        local UICorner526 = Instance.new("UICorner")
        UICorner526.CornerRadius = UDim.new(0, 11)
        UICorner526.Parent = TextButton285
        local UIPadding235 = Instance.new("UIPadding")
        UIPadding235.PaddingTop = UDim.new(0, 0)
        UIPadding235.PaddingBottom = UDim.new(0, 0)
        UIPadding235.PaddingLeft = UDim.new(0, 9)
        UIPadding235.PaddingRight = UDim.new(0, 9)
        UIPadding235.Parent = TextButton285
        local UIStroke334 = Instance.new("UIStroke")
        UIStroke334.Thickness = 1
        UIStroke334.Transparency = 0.9
        UIStroke334.Color = Color3.fromRGB(246, 247, 255)
        UIStroke334.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke334.Parent = TextButton285
        TextButton285.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton88 = Instance.new("TextButton")
    TextButton88.LayoutOrder = 13
    TextButton88.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton88.Text = "eclipse  x"
    TextButton88.AutoButtonColor = false
    TextButton88.Font = Enum.Font.GothamBold
    TextButton88.AutomaticSize = Enum.AutomaticSize.X
    TextButton88.Size = UDim2.fromOffset(0, 22)
    TextButton88.BorderSizePixel = 0
    TextButton88.TextSize = 10
    TextButton88.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton88.Parent = Frame202
    local UICorner308 = Instance.new("UICorner")
    UICorner308.CornerRadius = UDim.new(0, 11)
    UICorner308.Parent = TextButton88
    local UIPadding38 = Instance.new("UIPadding")
    UIPadding38.PaddingTop = UDim.new(0, 0)
    UIPadding38.PaddingBottom = UDim.new(0, 0)
    UIPadding38.PaddingLeft = UDim.new(0, 9)
    UIPadding38.PaddingRight = UDim.new(0, 9)
    UIPadding38.Parent = TextButton88
    local UIStroke131 = Instance.new("UIStroke")
    UIStroke131.Thickness = 1
    UIStroke131.Transparency = 0.9
    UIStroke131.Color = Color3.fromRGB(246, 247, 255)
    UIStroke131.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke131.Parent = TextButton88
    TextButton88.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton282:Destroy()
        TextButton283:Destroy()
        TextButton284:Destroy()
        TextButton285:Destroy()
        local TextButton286 = Instance.new("TextButton")
        TextButton286.LayoutOrder = 1
        TextButton286.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton286.Text = "meteor  x"
        TextButton286.AutoButtonColor = false
        TextButton286.Font = Enum.Font.GothamBold
        TextButton286.AutomaticSize = Enum.AutomaticSize.X
        TextButton286.Size = UDim2.fromOffset(0, 22)
        TextButton286.BorderSizePixel = 0
        TextButton286.TextSize = 10
        TextButton286.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton286.Parent = Frame202
        local UICorner527 = Instance.new("UICorner")
        UICorner527.CornerRadius = UDim.new(0, 11)
        UICorner527.Parent = TextButton286
        local UIPadding236 = Instance.new("UIPadding")
        UIPadding236.PaddingTop = UDim.new(0, 0)
        UIPadding236.PaddingBottom = UDim.new(0, 0)
        UIPadding236.PaddingLeft = UDim.new(0, 9)
        UIPadding236.PaddingRight = UDim.new(0, 9)
        UIPadding236.Parent = TextButton286
        local UIStroke335 = Instance.new("UIStroke")
        UIStroke335.Thickness = 1
        UIStroke335.Transparency = 0.9
        UIStroke335.Color = Color3.fromRGB(246, 247, 255)
        UIStroke335.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke335.Parent = TextButton286
        TextButton286.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton287 = Instance.new("TextButton")
        TextButton287.LayoutOrder = 2
        TextButton287.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton287.Text = "vfx  x"
        TextButton287.AutoButtonColor = false
        TextButton287.Font = Enum.Font.GothamBold
        TextButton287.AutomaticSize = Enum.AutomaticSize.X
        TextButton287.Size = UDim2.fromOffset(0, 22)
        TextButton287.BorderSizePixel = 0
        TextButton287.TextSize = 10
        TextButton287.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton287.Parent = Frame202
        local UICorner528 = Instance.new("UICorner")
        UICorner528.CornerRadius = UDim.new(0, 11)
        UICorner528.Parent = TextButton287
        local UIPadding237 = Instance.new("UIPadding")
        UIPadding237.PaddingTop = UDim.new(0, 0)
        UIPadding237.PaddingBottom = UDim.new(0, 0)
        UIPadding237.PaddingLeft = UDim.new(0, 9)
        UIPadding237.PaddingRight = UDim.new(0, 9)
        UIPadding237.Parent = TextButton287
        local UIStroke336 = Instance.new("UIStroke")
        UIStroke336.Thickness = 1
        UIStroke336.Transparency = 0.9
        UIStroke336.Color = Color3.fromRGB(246, 247, 255)
        UIStroke336.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke336.Parent = TextButton287
        TextButton287.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton288 = Instance.new("TextButton")
        TextButton288.LayoutOrder = 3
        TextButton288.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton288.Text = "comet  x"
        TextButton288.AutoButtonColor = false
        TextButton288.Font = Enum.Font.GothamBold
        TextButton288.AutomaticSize = Enum.AutomaticSize.X
        TextButton288.Size = UDim2.fromOffset(0, 22)
        TextButton288.BorderSizePixel = 0
        TextButton288.TextSize = 10
        TextButton288.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton288.Parent = Frame202
        local UICorner529 = Instance.new("UICorner")
        UICorner529.CornerRadius = UDim.new(0, 11)
        UICorner529.Parent = TextButton288
        local UIPadding238 = Instance.new("UIPadding")
        UIPadding238.PaddingTop = UDim.new(0, 0)
        UIPadding238.PaddingBottom = UDim.new(0, 0)
        UIPadding238.PaddingLeft = UDim.new(0, 9)
        UIPadding238.PaddingRight = UDim.new(0, 9)
        UIPadding238.Parent = TextButton288
        local UIStroke337 = Instance.new("UIStroke")
        UIStroke337.Thickness = 1
        UIStroke337.Transparency = 0.9
        UIStroke337.Color = Color3.fromRGB(246, 247, 255)
        UIStroke337.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke337.Parent = TextButton288
        TextButton288.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton289 = Instance.new("TextButton")
        TextButton289.LayoutOrder = 4
        TextButton289.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton289.Text = "effect  x"
        TextButton289.AutoButtonColor = false
        TextButton289.Font = Enum.Font.GothamBold
        TextButton289.AutomaticSize = Enum.AutomaticSize.X
        TextButton289.Size = UDim2.fromOffset(0, 22)
        TextButton289.BorderSizePixel = 0
        TextButton289.TextSize = 10
        TextButton289.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton289.Parent = Frame202
        local UICorner530 = Instance.new("UICorner")
        UICorner530.CornerRadius = UDim.new(0, 11)
        UICorner530.Parent = TextButton289
        local UIPadding239 = Instance.new("UIPadding")
        UIPadding239.PaddingTop = UDim.new(0, 0)
        UIPadding239.PaddingBottom = UDim.new(0, 0)
        UIPadding239.PaddingLeft = UDim.new(0, 9)
        UIPadding239.PaddingRight = UDim.new(0, 9)
        UIPadding239.Parent = TextButton289
        local UIStroke338 = Instance.new("UIStroke")
        UIStroke338.Thickness = 1
        UIStroke338.Transparency = 0.9
        UIStroke338.Color = Color3.fromRGB(246, 247, 255)
        UIStroke338.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke338.Parent = TextButton289
        TextButton289.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton89 = Instance.new("TextButton")
    TextButton89.LayoutOrder = 14
    TextButton89.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton89.Text = "volcano  x"
    TextButton89.AutoButtonColor = false
    TextButton89.Font = Enum.Font.GothamBold
    TextButton89.AutomaticSize = Enum.AutomaticSize.X
    TextButton89.Size = UDim2.fromOffset(0, 22)
    TextButton89.BorderSizePixel = 0
    TextButton89.TextSize = 10
    TextButton89.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton89.Parent = Frame202
    local UICorner309 = Instance.new("UICorner")
    UICorner309.CornerRadius = UDim.new(0, 11)
    UICorner309.Parent = TextButton89
    local UIPadding39 = Instance.new("UIPadding")
    UIPadding39.PaddingTop = UDim.new(0, 0)
    UIPadding39.PaddingBottom = UDim.new(0, 0)
    UIPadding39.PaddingLeft = UDim.new(0, 9)
    UIPadding39.PaddingRight = UDim.new(0, 9)
    UIPadding39.Parent = TextButton89
    local UIStroke132 = Instance.new("UIStroke")
    UIStroke132.Thickness = 1
    UIStroke132.Transparency = 0.9
    UIStroke132.Color = Color3.fromRGB(246, 247, 255)
    UIStroke132.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke132.Parent = TextButton89
    TextButton89.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton286:Destroy()
        TextButton287:Destroy()
        TextButton288:Destroy()
        TextButton289:Destroy()
        local TextButton290 = Instance.new("TextButton")
        TextButton290.LayoutOrder = 1
        TextButton290.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton290.Text = "meteor  x"
        TextButton290.AutoButtonColor = false
        TextButton290.Font = Enum.Font.GothamBold
        TextButton290.AutomaticSize = Enum.AutomaticSize.X
        TextButton290.Size = UDim2.fromOffset(0, 22)
        TextButton290.BorderSizePixel = 0
        TextButton290.TextSize = 10
        TextButton290.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton290.Parent = Frame202
        local UICorner531 = Instance.new("UICorner")
        UICorner531.CornerRadius = UDim.new(0, 11)
        UICorner531.Parent = TextButton290
        local UIPadding240 = Instance.new("UIPadding")
        UIPadding240.PaddingTop = UDim.new(0, 0)
        UIPadding240.PaddingBottom = UDim.new(0, 0)
        UIPadding240.PaddingLeft = UDim.new(0, 9)
        UIPadding240.PaddingRight = UDim.new(0, 9)
        UIPadding240.Parent = TextButton290
        local UIStroke339 = Instance.new("UIStroke")
        UIStroke339.Thickness = 1
        UIStroke339.Transparency = 0.9
        UIStroke339.Color = Color3.fromRGB(246, 247, 255)
        UIStroke339.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke339.Parent = TextButton290
        TextButton290.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton291 = Instance.new("TextButton")
        TextButton291.LayoutOrder = 2
        TextButton291.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton291.Text = "vfx  x"
        TextButton291.AutoButtonColor = false
        TextButton291.Font = Enum.Font.GothamBold
        TextButton291.AutomaticSize = Enum.AutomaticSize.X
        TextButton291.Size = UDim2.fromOffset(0, 22)
        TextButton291.BorderSizePixel = 0
        TextButton291.TextSize = 10
        TextButton291.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton291.Parent = Frame202
        local UICorner532 = Instance.new("UICorner")
        UICorner532.CornerRadius = UDim.new(0, 11)
        UICorner532.Parent = TextButton291
        local UIPadding241 = Instance.new("UIPadding")
        UIPadding241.PaddingTop = UDim.new(0, 0)
        UIPadding241.PaddingBottom = UDim.new(0, 0)
        UIPadding241.PaddingLeft = UDim.new(0, 9)
        UIPadding241.PaddingRight = UDim.new(0, 9)
        UIPadding241.Parent = TextButton291
        local UIStroke340 = Instance.new("UIStroke")
        UIStroke340.Thickness = 1
        UIStroke340.Transparency = 0.9
        UIStroke340.Color = Color3.fromRGB(246, 247, 255)
        UIStroke340.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke340.Parent = TextButton291
        TextButton291.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton292 = Instance.new("TextButton")
        TextButton292.LayoutOrder = 3
        TextButton292.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton292.Text = "comet  x"
        TextButton292.AutoButtonColor = false
        TextButton292.Font = Enum.Font.GothamBold
        TextButton292.AutomaticSize = Enum.AutomaticSize.X
        TextButton292.Size = UDim2.fromOffset(0, 22)
        TextButton292.BorderSizePixel = 0
        TextButton292.TextSize = 10
        TextButton292.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton292.Parent = Frame202
        local UICorner533 = Instance.new("UICorner")
        UICorner533.CornerRadius = UDim.new(0, 11)
        UICorner533.Parent = TextButton292
        local UIPadding242 = Instance.new("UIPadding")
        UIPadding242.PaddingTop = UDim.new(0, 0)
        UIPadding242.PaddingBottom = UDim.new(0, 0)
        UIPadding242.PaddingLeft = UDim.new(0, 9)
        UIPadding242.PaddingRight = UDim.new(0, 9)
        UIPadding242.Parent = TextButton292
        local UIStroke341 = Instance.new("UIStroke")
        UIStroke341.Thickness = 1
        UIStroke341.Transparency = 0.9
        UIStroke341.Color = Color3.fromRGB(246, 247, 255)
        UIStroke341.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke341.Parent = TextButton292
        TextButton292.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton293 = Instance.new("TextButton")
        TextButton293.LayoutOrder = 4
        TextButton293.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton293.Text = "effect  x"
        TextButton293.AutoButtonColor = false
        TextButton293.Font = Enum.Font.GothamBold
        TextButton293.AutomaticSize = Enum.AutomaticSize.X
        TextButton293.Size = UDim2.fromOffset(0, 22)
        TextButton293.BorderSizePixel = 0
        TextButton293.TextSize = 10
        TextButton293.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton293.Parent = Frame202
        local UICorner534 = Instance.new("UICorner")
        UICorner534.CornerRadius = UDim.new(0, 11)
        UICorner534.Parent = TextButton293
        local UIPadding243 = Instance.new("UIPadding")
        UIPadding243.PaddingTop = UDim.new(0, 0)
        UIPadding243.PaddingBottom = UDim.new(0, 0)
        UIPadding243.PaddingLeft = UDim.new(0, 9)
        UIPadding243.PaddingRight = UDim.new(0, 9)
        UIPadding243.Parent = TextButton293
        local UIStroke342 = Instance.new("UIStroke")
        UIStroke342.Thickness = 1
        UIStroke342.Transparency = 0.9
        UIStroke342.Color = Color3.fromRGB(246, 247, 255)
        UIStroke342.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke342.Parent = TextButton293
        TextButton293.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton90 = Instance.new("TextButton")
    TextButton90.LayoutOrder = 15
    TextButton90.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton90.Text = "effect  x"
    TextButton90.AutoButtonColor = false
    TextButton90.Font = Enum.Font.GothamBold
    TextButton90.AutomaticSize = Enum.AutomaticSize.X
    TextButton90.Size = UDim2.fromOffset(0, 22)
    TextButton90.BorderSizePixel = 0
    TextButton90.TextSize = 10
    TextButton90.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton90.Parent = Frame202
    local UICorner310 = Instance.new("UICorner")
    UICorner310.CornerRadius = UDim.new(0, 11)
    UICorner310.Parent = TextButton90
    local UIPadding40 = Instance.new("UIPadding")
    UIPadding40.PaddingTop = UDim.new(0, 0)
    UIPadding40.PaddingBottom = UDim.new(0, 0)
    UIPadding40.PaddingLeft = UDim.new(0, 9)
    UIPadding40.PaddingRight = UDim.new(0, 9)
    UIPadding40.Parent = TextButton90
    local UIStroke133 = Instance.new("UIStroke")
    UIStroke133.Thickness = 1
    UIStroke133.Transparency = 0.9
    UIStroke133.Color = Color3.fromRGB(246, 247, 255)
    UIStroke133.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke133.Parent = TextButton90
    TextButton90.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton290:Destroy()
        TextButton291:Destroy()
        TextButton292:Destroy()
        TextButton293:Destroy()
        local TextButton294 = Instance.new("TextButton")
        TextButton294.LayoutOrder = 1
        TextButton294.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton294.Text = "meteor  x"
        TextButton294.AutoButtonColor = false
        TextButton294.Font = Enum.Font.GothamBold
        TextButton294.AutomaticSize = Enum.AutomaticSize.X
        TextButton294.Size = UDim2.fromOffset(0, 22)
        TextButton294.BorderSizePixel = 0
        TextButton294.TextSize = 10
        TextButton294.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton294.Parent = Frame202
        local UICorner535 = Instance.new("UICorner")
        UICorner535.CornerRadius = UDim.new(0, 11)
        UICorner535.Parent = TextButton294
        local UIPadding244 = Instance.new("UIPadding")
        UIPadding244.PaddingTop = UDim.new(0, 0)
        UIPadding244.PaddingBottom = UDim.new(0, 0)
        UIPadding244.PaddingLeft = UDim.new(0, 9)
        UIPadding244.PaddingRight = UDim.new(0, 9)
        UIPadding244.Parent = TextButton294
        local UIStroke343 = Instance.new("UIStroke")
        UIStroke343.Thickness = 1
        UIStroke343.Transparency = 0.9
        UIStroke343.Color = Color3.fromRGB(246, 247, 255)
        UIStroke343.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke343.Parent = TextButton294
        TextButton294.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton295 = Instance.new("TextButton")
        TextButton295.LayoutOrder = 2
        TextButton295.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton295.Text = "vfx  x"
        TextButton295.AutoButtonColor = false
        TextButton295.Font = Enum.Font.GothamBold
        TextButton295.AutomaticSize = Enum.AutomaticSize.X
        TextButton295.Size = UDim2.fromOffset(0, 22)
        TextButton295.BorderSizePixel = 0
        TextButton295.TextSize = 10
        TextButton295.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton295.Parent = Frame202
        local UICorner536 = Instance.new("UICorner")
        UICorner536.CornerRadius = UDim.new(0, 11)
        UICorner536.Parent = TextButton295
        local UIPadding245 = Instance.new("UIPadding")
        UIPadding245.PaddingTop = UDim.new(0, 0)
        UIPadding245.PaddingBottom = UDim.new(0, 0)
        UIPadding245.PaddingLeft = UDim.new(0, 9)
        UIPadding245.PaddingRight = UDim.new(0, 9)
        UIPadding245.Parent = TextButton295
        local UIStroke344 = Instance.new("UIStroke")
        UIStroke344.Thickness = 1
        UIStroke344.Transparency = 0.9
        UIStroke344.Color = Color3.fromRGB(246, 247, 255)
        UIStroke344.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke344.Parent = TextButton295
        TextButton295.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton296 = Instance.new("TextButton")
        TextButton296.LayoutOrder = 3
        TextButton296.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton296.Text = "comet  x"
        TextButton296.AutoButtonColor = false
        TextButton296.Font = Enum.Font.GothamBold
        TextButton296.AutomaticSize = Enum.AutomaticSize.X
        TextButton296.Size = UDim2.fromOffset(0, 22)
        TextButton296.BorderSizePixel = 0
        TextButton296.TextSize = 10
        TextButton296.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton296.Parent = Frame202
        local UICorner537 = Instance.new("UICorner")
        UICorner537.CornerRadius = UDim.new(0, 11)
        UICorner537.Parent = TextButton296
        local UIPadding246 = Instance.new("UIPadding")
        UIPadding246.PaddingTop = UDim.new(0, 0)
        UIPadding246.PaddingBottom = UDim.new(0, 0)
        UIPadding246.PaddingLeft = UDim.new(0, 9)
        UIPadding246.PaddingRight = UDim.new(0, 9)
        UIPadding246.Parent = TextButton296
        local UIStroke345 = Instance.new("UIStroke")
        UIStroke345.Thickness = 1
        UIStroke345.Transparency = 0.9
        UIStroke345.Color = Color3.fromRGB(246, 247, 255)
        UIStroke345.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke345.Parent = TextButton296
        TextButton296.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton297 = Instance.new("TextButton")
        TextButton297.LayoutOrder = 4
        TextButton297.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton297.Text = "effect  x"
        TextButton297.AutoButtonColor = false
        TextButton297.Font = Enum.Font.GothamBold
        TextButton297.AutomaticSize = Enum.AutomaticSize.X
        TextButton297.Size = UDim2.fromOffset(0, 22)
        TextButton297.BorderSizePixel = 0
        TextButton297.TextSize = 10
        TextButton297.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton297.Parent = Frame202
        local UICorner538 = Instance.new("UICorner")
        UICorner538.CornerRadius = UDim.new(0, 11)
        UICorner538.Parent = TextButton297
        local UIPadding247 = Instance.new("UIPadding")
        UIPadding247.PaddingTop = UDim.new(0, 0)
        UIPadding247.PaddingBottom = UDim.new(0, 0)
        UIPadding247.PaddingLeft = UDim.new(0, 9)
        UIPadding247.PaddingRight = UDim.new(0, 9)
        UIPadding247.Parent = TextButton297
        local UIStroke346 = Instance.new("UIStroke")
        UIStroke346.Thickness = 1
        UIStroke346.Transparency = 0.9
        UIStroke346.Color = Color3.fromRGB(246, 247, 255)
        UIStroke346.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke346.Parent = TextButton297
        TextButton297.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
end)
local TextButton41 = Instance.new("TextButton")
TextButton41.LayoutOrder = 2
TextButton41.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton41.Text = "admin  x"
TextButton41.AutoButtonColor = false
TextButton41.Font = Enum.Font.GothamBold
TextButton41.AutomaticSize = Enum.AutomaticSize.X
TextButton41.Size = UDim2.fromOffset(0, 22)
TextButton41.BorderSizePixel = 0
TextButton41.TextSize = 10
TextButton41.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton41.Parent = Frame202
local UICorner193 = Instance.new("UICorner")
UICorner193.CornerRadius = UDim.new(0, 11)
UICorner193.Parent = TextButton41
local UIPadding10 = Instance.new("UIPadding")
UIPadding10.PaddingTop = UDim.new(0, 0)
UIPadding10.PaddingBottom = UDim.new(0, 0)
UIPadding10.PaddingLeft = UDim.new(0, 9)
UIPadding10.PaddingRight = UDim.new(0, 9)
UIPadding10.Parent = TextButton41
local UIStroke69 = Instance.new("UIStroke")
UIStroke69.Thickness = 1
UIStroke69.Transparency = 0.9
UIStroke69.Color = Color3.fromRGB(246, 247, 255)
UIStroke69.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke69.Parent = TextButton41
TextButton41.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton76:Destroy()
    TextButton77:Destroy()
    TextButton78:Destroy()
    TextButton79:Destroy()
    TextButton80:Destroy()
    TextButton81:Destroy()
    TextButton82:Destroy()
    TextButton83:Destroy()
    TextButton84:Destroy()
    TextButton85:Destroy()
    TextButton86:Destroy()
    TextButton87:Destroy()
    TextButton88:Destroy()
    TextButton89:Destroy()
    TextButton90:Destroy()
    local TextButton91 = Instance.new("TextButton")
    TextButton91.LayoutOrder = 1
    TextButton91.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton91.Text = "admin  x"
    TextButton91.AutoButtonColor = false
    TextButton91.Font = Enum.Font.GothamBold
    TextButton91.AutomaticSize = Enum.AutomaticSize.X
    TextButton91.Size = UDim2.fromOffset(0, 22)
    TextButton91.BorderSizePixel = 0
    TextButton91.TextSize = 10
    TextButton91.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton91.Parent = Frame202
    local UICorner311 = Instance.new("UICorner")
    UICorner311.CornerRadius = UDim.new(0, 11)
    UICorner311.Parent = TextButton91
    local UIPadding41 = Instance.new("UIPadding")
    UIPadding41.PaddingTop = UDim.new(0, 0)
    UIPadding41.PaddingBottom = UDim.new(0, 0)
    UIPadding41.PaddingLeft = UDim.new(0, 9)
    UIPadding41.PaddingRight = UDim.new(0, 9)
    UIPadding41.Parent = TextButton91
    local UIStroke134 = Instance.new("UIStroke")
    UIStroke134.Thickness = 1
    UIStroke134.Transparency = 0.9
    UIStroke134.Color = Color3.fromRGB(246, 247, 255)
    UIStroke134.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke134.Parent = TextButton91
    TextButton91.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton294:Destroy()
        TextButton295:Destroy()
        TextButton296:Destroy()
        TextButton297:Destroy()
        local TextButton298 = Instance.new("TextButton")
        TextButton298.LayoutOrder = 1
        TextButton298.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton298.Text = "vfx  x"
        TextButton298.AutoButtonColor = false
        TextButton298.Font = Enum.Font.GothamBold
        TextButton298.AutomaticSize = Enum.AutomaticSize.X
        TextButton298.Size = UDim2.fromOffset(0, 22)
        TextButton298.BorderSizePixel = 0
        TextButton298.TextSize = 10
        TextButton298.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton298.Parent = Frame202
        local UICorner539 = Instance.new("UICorner")
        UICorner539.CornerRadius = UDim.new(0, 11)
        UICorner539.Parent = TextButton298
        local UIPadding248 = Instance.new("UIPadding")
        UIPadding248.PaddingTop = UDim.new(0, 0)
        UIPadding248.PaddingBottom = UDim.new(0, 0)
        UIPadding248.PaddingLeft = UDim.new(0, 9)
        UIPadding248.PaddingRight = UDim.new(0, 9)
        UIPadding248.Parent = TextButton298
        local UIStroke347 = Instance.new("UIStroke")
        UIStroke347.Thickness = 1
        UIStroke347.Transparency = 0.9
        UIStroke347.Color = Color3.fromRGB(246, 247, 255)
        UIStroke347.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke347.Parent = TextButton298
        TextButton298.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton299 = Instance.new("TextButton")
        TextButton299.LayoutOrder = 2
        TextButton299.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton299.Text = "comet  x"
        TextButton299.AutoButtonColor = false
        TextButton299.Font = Enum.Font.GothamBold
        TextButton299.AutomaticSize = Enum.AutomaticSize.X
        TextButton299.Size = UDim2.fromOffset(0, 22)
        TextButton299.BorderSizePixel = 0
        TextButton299.TextSize = 10
        TextButton299.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton299.Parent = Frame202
        local UICorner540 = Instance.new("UICorner")
        UICorner540.CornerRadius = UDim.new(0, 11)
        UICorner540.Parent = TextButton299
        local UIPadding249 = Instance.new("UIPadding")
        UIPadding249.PaddingTop = UDim.new(0, 0)
        UIPadding249.PaddingBottom = UDim.new(0, 0)
        UIPadding249.PaddingLeft = UDim.new(0, 9)
        UIPadding249.PaddingRight = UDim.new(0, 9)
        UIPadding249.Parent = TextButton299
        local UIStroke348 = Instance.new("UIStroke")
        UIStroke348.Thickness = 1
        UIStroke348.Transparency = 0.9
        UIStroke348.Color = Color3.fromRGB(246, 247, 255)
        UIStroke348.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke348.Parent = TextButton299
        TextButton299.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton300 = Instance.new("TextButton")
        TextButton300.LayoutOrder = 3
        TextButton300.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton300.Text = "effect  x"
        TextButton300.AutoButtonColor = false
        TextButton300.Font = Enum.Font.GothamBold
        TextButton300.AutomaticSize = Enum.AutomaticSize.X
        TextButton300.Size = UDim2.fromOffset(0, 22)
        TextButton300.BorderSizePixel = 0
        TextButton300.TextSize = 10
        TextButton300.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton300.Parent = Frame202
        local UICorner541 = Instance.new("UICorner")
        UICorner541.CornerRadius = UDim.new(0, 11)
        UICorner541.Parent = TextButton300
        local UIPadding250 = Instance.new("UIPadding")
        UIPadding250.PaddingTop = UDim.new(0, 0)
        UIPadding250.PaddingBottom = UDim.new(0, 0)
        UIPadding250.PaddingLeft = UDim.new(0, 9)
        UIPadding250.PaddingRight = UDim.new(0, 9)
        UIPadding250.Parent = TextButton300
        local UIStroke349 = Instance.new("UIStroke")
        UIStroke349.Thickness = 1
        UIStroke349.Transparency = 0.9
        UIStroke349.Color = Color3.fromRGB(246, 247, 255)
        UIStroke349.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke349.Parent = TextButton300
        TextButton300.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton92 = Instance.new("TextButton")
    TextButton92.LayoutOrder = 2
    TextButton92.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton92.Text = "meteor  x"
    TextButton92.AutoButtonColor = false
    TextButton92.Font = Enum.Font.GothamBold
    TextButton92.AutomaticSize = Enum.AutomaticSize.X
    TextButton92.Size = UDim2.fromOffset(0, 22)
    TextButton92.BorderSizePixel = 0
    TextButton92.TextSize = 10
    TextButton92.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton92.Parent = Frame202
    local UICorner312 = Instance.new("UICorner")
    UICorner312.CornerRadius = UDim.new(0, 11)
    UICorner312.Parent = TextButton92
    local UIPadding42 = Instance.new("UIPadding")
    UIPadding42.PaddingTop = UDim.new(0, 0)
    UIPadding42.PaddingBottom = UDim.new(0, 0)
    UIPadding42.PaddingLeft = UDim.new(0, 9)
    UIPadding42.PaddingRight = UDim.new(0, 9)
    UIPadding42.Parent = TextButton92
    local UIStroke135 = Instance.new("UIStroke")
    UIStroke135.Thickness = 1
    UIStroke135.Transparency = 0.9
    UIStroke135.Color = Color3.fromRGB(246, 247, 255)
    UIStroke135.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke135.Parent = TextButton92
    TextButton92.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton298:Destroy()
        TextButton299:Destroy()
        TextButton300:Destroy()
        local TextButton301 = Instance.new("TextButton")
        TextButton301.LayoutOrder = 1
        TextButton301.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton301.Text = "vfx  x"
        TextButton301.AutoButtonColor = false
        TextButton301.Font = Enum.Font.GothamBold
        TextButton301.AutomaticSize = Enum.AutomaticSize.X
        TextButton301.Size = UDim2.fromOffset(0, 22)
        TextButton301.BorderSizePixel = 0
        TextButton301.TextSize = 10
        TextButton301.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton301.Parent = Frame202
        local UICorner542 = Instance.new("UICorner")
        UICorner542.CornerRadius = UDim.new(0, 11)
        UICorner542.Parent = TextButton301
        local UIPadding251 = Instance.new("UIPadding")
        UIPadding251.PaddingTop = UDim.new(0, 0)
        UIPadding251.PaddingBottom = UDim.new(0, 0)
        UIPadding251.PaddingLeft = UDim.new(0, 9)
        UIPadding251.PaddingRight = UDim.new(0, 9)
        UIPadding251.Parent = TextButton301
        local UIStroke350 = Instance.new("UIStroke")
        UIStroke350.Thickness = 1
        UIStroke350.Transparency = 0.9
        UIStroke350.Color = Color3.fromRGB(246, 247, 255)
        UIStroke350.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke350.Parent = TextButton301
        TextButton301.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton302 = Instance.new("TextButton")
        TextButton302.LayoutOrder = 2
        TextButton302.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton302.Text = "effect  x"
        TextButton302.AutoButtonColor = false
        TextButton302.Font = Enum.Font.GothamBold
        TextButton302.AutomaticSize = Enum.AutomaticSize.X
        TextButton302.Size = UDim2.fromOffset(0, 22)
        TextButton302.BorderSizePixel = 0
        TextButton302.TextSize = 10
        TextButton302.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton302.Parent = Frame202
        local UICorner543 = Instance.new("UICorner")
        UICorner543.CornerRadius = UDim.new(0, 11)
        UICorner543.Parent = TextButton302
        local UIPadding252 = Instance.new("UIPadding")
        UIPadding252.PaddingTop = UDim.new(0, 0)
        UIPadding252.PaddingBottom = UDim.new(0, 0)
        UIPadding252.PaddingLeft = UDim.new(0, 9)
        UIPadding252.PaddingRight = UDim.new(0, 9)
        UIPadding252.Parent = TextButton302
        local UIStroke351 = Instance.new("UIStroke")
        UIStroke351.Thickness = 1
        UIStroke351.Transparency = 0.9
        UIStroke351.Color = Color3.fromRGB(246, 247, 255)
        UIStroke351.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke351.Parent = TextButton302
        TextButton302.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton93 = Instance.new("TextButton")
    TextButton93.LayoutOrder = 3
    TextButton93.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton93.Text = "storm  x"
    TextButton93.AutoButtonColor = false
    TextButton93.Font = Enum.Font.GothamBold
    TextButton93.AutomaticSize = Enum.AutomaticSize.X
    TextButton93.Size = UDim2.fromOffset(0, 22)
    TextButton93.BorderSizePixel = 0
    TextButton93.TextSize = 10
    TextButton93.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton93.Parent = Frame202
    local UICorner313 = Instance.new("UICorner")
    UICorner313.CornerRadius = UDim.new(0, 11)
    UICorner313.Parent = TextButton93
    local UIPadding43 = Instance.new("UIPadding")
    UIPadding43.PaddingTop = UDim.new(0, 0)
    UIPadding43.PaddingBottom = UDim.new(0, 0)
    UIPadding43.PaddingLeft = UDim.new(0, 9)
    UIPadding43.PaddingRight = UDim.new(0, 9)
    UIPadding43.Parent = TextButton93
    local UIStroke136 = Instance.new("UIStroke")
    UIStroke136.Thickness = 1
    UIStroke136.Transparency = 0.9
    UIStroke136.Color = Color3.fromRGB(246, 247, 255)
    UIStroke136.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke136.Parent = TextButton93
    TextButton93.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton301:Destroy()
        TextButton302:Destroy()
        local TextButton303 = Instance.new("TextButton")
        TextButton303.LayoutOrder = 1
        TextButton303.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton303.Text = "vfx  x"
        TextButton303.AutoButtonColor = false
        TextButton303.Font = Enum.Font.GothamBold
        TextButton303.AutomaticSize = Enum.AutomaticSize.X
        TextButton303.Size = UDim2.fromOffset(0, 22)
        TextButton303.BorderSizePixel = 0
        TextButton303.TextSize = 10
        TextButton303.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton303.Parent = Frame202
        local UICorner544 = Instance.new("UICorner")
        UICorner544.CornerRadius = UDim.new(0, 11)
        UICorner544.Parent = TextButton303
        local UIPadding253 = Instance.new("UIPadding")
        UIPadding253.PaddingTop = UDim.new(0, 0)
        UIPadding253.PaddingBottom = UDim.new(0, 0)
        UIPadding253.PaddingLeft = UDim.new(0, 9)
        UIPadding253.PaddingRight = UDim.new(0, 9)
        UIPadding253.Parent = TextButton303
        local UIStroke352 = Instance.new("UIStroke")
        UIStroke352.Thickness = 1
        UIStroke352.Transparency = 0.9
        UIStroke352.Color = Color3.fromRGB(246, 247, 255)
        UIStroke352.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke352.Parent = TextButton303
        TextButton303.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton304 = Instance.new("TextButton")
        TextButton304.LayoutOrder = 2
        TextButton304.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton304.Text = "effect  x"
        TextButton304.AutoButtonColor = false
        TextButton304.Font = Enum.Font.GothamBold
        TextButton304.AutomaticSize = Enum.AutomaticSize.X
        TextButton304.Size = UDim2.fromOffset(0, 22)
        TextButton304.BorderSizePixel = 0
        TextButton304.TextSize = 10
        TextButton304.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton304.Parent = Frame202
        local UICorner545 = Instance.new("UICorner")
        UICorner545.CornerRadius = UDim.new(0, 11)
        UICorner545.Parent = TextButton304
        local UIPadding254 = Instance.new("UIPadding")
        UIPadding254.PaddingTop = UDim.new(0, 0)
        UIPadding254.PaddingBottom = UDim.new(0, 0)
        UIPadding254.PaddingLeft = UDim.new(0, 9)
        UIPadding254.PaddingRight = UDim.new(0, 9)
        UIPadding254.Parent = TextButton304
        local UIStroke353 = Instance.new("UIStroke")
        UIStroke353.Thickness = 1
        UIStroke353.Transparency = 0.9
        UIStroke353.Color = Color3.fromRGB(246, 247, 255)
        UIStroke353.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke353.Parent = TextButton304
        TextButton304.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton94 = Instance.new("TextButton")
    TextButton94.LayoutOrder = 4
    TextButton94.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton94.Text = "tornado  x"
    TextButton94.AutoButtonColor = false
    TextButton94.Font = Enum.Font.GothamBold
    TextButton94.AutomaticSize = Enum.AutomaticSize.X
    TextButton94.Size = UDim2.fromOffset(0, 22)
    TextButton94.BorderSizePixel = 0
    TextButton94.TextSize = 10
    TextButton94.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton94.Parent = Frame202
    local UICorner314 = Instance.new("UICorner")
    UICorner314.CornerRadius = UDim.new(0, 11)
    UICorner314.Parent = TextButton94
    local UIPadding44 = Instance.new("UIPadding")
    UIPadding44.PaddingTop = UDim.new(0, 0)
    UIPadding44.PaddingBottom = UDim.new(0, 0)
    UIPadding44.PaddingLeft = UDim.new(0, 9)
    UIPadding44.PaddingRight = UDim.new(0, 9)
    UIPadding44.Parent = TextButton94
    local UIStroke137 = Instance.new("UIStroke")
    UIStroke137.Thickness = 1
    UIStroke137.Transparency = 0.9
    UIStroke137.Color = Color3.fromRGB(246, 247, 255)
    UIStroke137.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke137.Parent = TextButton94
    TextButton94.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton303:Destroy()
        TextButton304:Destroy()
        local TextButton305 = Instance.new("TextButton")
        TextButton305.LayoutOrder = 1
        TextButton305.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton305.Text = "vfx  x"
        TextButton305.AutoButtonColor = false
        TextButton305.Font = Enum.Font.GothamBold
        TextButton305.AutomaticSize = Enum.AutomaticSize.X
        TextButton305.Size = UDim2.fromOffset(0, 22)
        TextButton305.BorderSizePixel = 0
        TextButton305.TextSize = 10
        TextButton305.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton305.Parent = Frame202
        local UICorner546 = Instance.new("UICorner")
        UICorner546.CornerRadius = UDim.new(0, 11)
        UICorner546.Parent = TextButton305
        local UIPadding255 = Instance.new("UIPadding")
        UIPadding255.PaddingTop = UDim.new(0, 0)
        UIPadding255.PaddingBottom = UDim.new(0, 0)
        UIPadding255.PaddingLeft = UDim.new(0, 9)
        UIPadding255.PaddingRight = UDim.new(0, 9)
        UIPadding255.Parent = TextButton305
        local UIStroke354 = Instance.new("UIStroke")
        UIStroke354.Thickness = 1
        UIStroke354.Transparency = 0.9
        UIStroke354.Color = Color3.fromRGB(246, 247, 255)
        UIStroke354.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke354.Parent = TextButton305
        TextButton305.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton306 = Instance.new("TextButton")
        TextButton306.LayoutOrder = 2
        TextButton306.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton306.Text = "effect  x"
        TextButton306.AutoButtonColor = false
        TextButton306.Font = Enum.Font.GothamBold
        TextButton306.AutomaticSize = Enum.AutomaticSize.X
        TextButton306.Size = UDim2.fromOffset(0, 22)
        TextButton306.BorderSizePixel = 0
        TextButton306.TextSize = 10
        TextButton306.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton306.Parent = Frame202
        local UICorner547 = Instance.new("UICorner")
        UICorner547.CornerRadius = UDim.new(0, 11)
        UICorner547.Parent = TextButton306
        local UIPadding256 = Instance.new("UIPadding")
        UIPadding256.PaddingTop = UDim.new(0, 0)
        UIPadding256.PaddingBottom = UDim.new(0, 0)
        UIPadding256.PaddingLeft = UDim.new(0, 9)
        UIPadding256.PaddingRight = UDim.new(0, 9)
        UIPadding256.Parent = TextButton306
        local UIStroke355 = Instance.new("UIStroke")
        UIStroke355.Thickness = 1
        UIStroke355.Transparency = 0.9
        UIStroke355.Color = Color3.fromRGB(246, 247, 255)
        UIStroke355.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke355.Parent = TextButton306
        TextButton306.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton95 = Instance.new("TextButton")
    TextButton95.LayoutOrder = 5
    TextButton95.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton95.Text = "blizzard  x"
    TextButton95.AutoButtonColor = false
    TextButton95.Font = Enum.Font.GothamBold
    TextButton95.AutomaticSize = Enum.AutomaticSize.X
    TextButton95.Size = UDim2.fromOffset(0, 22)
    TextButton95.BorderSizePixel = 0
    TextButton95.TextSize = 10
    TextButton95.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton95.Parent = Frame202
    local UICorner315 = Instance.new("UICorner")
    UICorner315.CornerRadius = UDim.new(0, 11)
    UICorner315.Parent = TextButton95
    local UIPadding45 = Instance.new("UIPadding")
    UIPadding45.PaddingTop = UDim.new(0, 0)
    UIPadding45.PaddingBottom = UDim.new(0, 0)
    UIPadding45.PaddingLeft = UDim.new(0, 9)
    UIPadding45.PaddingRight = UDim.new(0, 9)
    UIPadding45.Parent = TextButton95
    local UIStroke138 = Instance.new("UIStroke")
    UIStroke138.Thickness = 1
    UIStroke138.Transparency = 0.9
    UIStroke138.Color = Color3.fromRGB(246, 247, 255)
    UIStroke138.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke138.Parent = TextButton95
    TextButton95.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton305:Destroy()
        TextButton306:Destroy()
        local TextButton307 = Instance.new("TextButton")
        TextButton307.LayoutOrder = 1
        TextButton307.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton307.Text = "vfx  x"
        TextButton307.AutoButtonColor = false
        TextButton307.Font = Enum.Font.GothamBold
        TextButton307.AutomaticSize = Enum.AutomaticSize.X
        TextButton307.Size = UDim2.fromOffset(0, 22)
        TextButton307.BorderSizePixel = 0
        TextButton307.TextSize = 10
        TextButton307.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton307.Parent = Frame202
        local UICorner548 = Instance.new("UICorner")
        UICorner548.CornerRadius = UDim.new(0, 11)
        UICorner548.Parent = TextButton307
        local UIPadding257 = Instance.new("UIPadding")
        UIPadding257.PaddingTop = UDim.new(0, 0)
        UIPadding257.PaddingBottom = UDim.new(0, 0)
        UIPadding257.PaddingLeft = UDim.new(0, 9)
        UIPadding257.PaddingRight = UDim.new(0, 9)
        UIPadding257.Parent = TextButton307
        local UIStroke356 = Instance.new("UIStroke")
        UIStroke356.Thickness = 1
        UIStroke356.Transparency = 0.9
        UIStroke356.Color = Color3.fromRGB(246, 247, 255)
        UIStroke356.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke356.Parent = TextButton307
        TextButton307.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton308 = Instance.new("TextButton")
        TextButton308.LayoutOrder = 2
        TextButton308.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton308.Text = "effect  x"
        TextButton308.AutoButtonColor = false
        TextButton308.Font = Enum.Font.GothamBold
        TextButton308.AutomaticSize = Enum.AutomaticSize.X
        TextButton308.Size = UDim2.fromOffset(0, 22)
        TextButton308.BorderSizePixel = 0
        TextButton308.TextSize = 10
        TextButton308.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton308.Parent = Frame202
        local UICorner549 = Instance.new("UICorner")
        UICorner549.CornerRadius = UDim.new(0, 11)
        UICorner549.Parent = TextButton308
        local UIPadding258 = Instance.new("UIPadding")
        UIPadding258.PaddingTop = UDim.new(0, 0)
        UIPadding258.PaddingBottom = UDim.new(0, 0)
        UIPadding258.PaddingLeft = UDim.new(0, 9)
        UIPadding258.PaddingRight = UDim.new(0, 9)
        UIPadding258.Parent = TextButton308
        local UIStroke357 = Instance.new("UIStroke")
        UIStroke357.Thickness = 1
        UIStroke357.Transparency = 0.9
        UIStroke357.Color = Color3.fromRGB(246, 247, 255)
        UIStroke357.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke357.Parent = TextButton308
        TextButton308.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton96 = Instance.new("TextButton")
    TextButton96.LayoutOrder = 6
    TextButton96.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton96.Text = "vfx  x"
    TextButton96.AutoButtonColor = false
    TextButton96.Font = Enum.Font.GothamBold
    TextButton96.AutomaticSize = Enum.AutomaticSize.X
    TextButton96.Size = UDim2.fromOffset(0, 22)
    TextButton96.BorderSizePixel = 0
    TextButton96.TextSize = 10
    TextButton96.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton96.Parent = Frame202
    local UICorner316 = Instance.new("UICorner")
    UICorner316.CornerRadius = UDim.new(0, 11)
    UICorner316.Parent = TextButton96
    local UIPadding46 = Instance.new("UIPadding")
    UIPadding46.PaddingTop = UDim.new(0, 0)
    UIPadding46.PaddingBottom = UDim.new(0, 0)
    UIPadding46.PaddingLeft = UDim.new(0, 9)
    UIPadding46.PaddingRight = UDim.new(0, 9)
    UIPadding46.Parent = TextButton96
    local UIStroke139 = Instance.new("UIStroke")
    UIStroke139.Thickness = 1
    UIStroke139.Transparency = 0.9
    UIStroke139.Color = Color3.fromRGB(246, 247, 255)
    UIStroke139.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke139.Parent = TextButton96
    TextButton96.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton307:Destroy()
        TextButton308:Destroy()
        local TextButton309 = Instance.new("TextButton")
        TextButton309.LayoutOrder = 1
        TextButton309.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton309.Text = "vfx  x"
        TextButton309.AutoButtonColor = false
        TextButton309.Font = Enum.Font.GothamBold
        TextButton309.AutomaticSize = Enum.AutomaticSize.X
        TextButton309.Size = UDim2.fromOffset(0, 22)
        TextButton309.BorderSizePixel = 0
        TextButton309.TextSize = 10
        TextButton309.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton309.Parent = Frame202
        local UICorner550 = Instance.new("UICorner")
        UICorner550.CornerRadius = UDim.new(0, 11)
        UICorner550.Parent = TextButton309
        local UIPadding259 = Instance.new("UIPadding")
        UIPadding259.PaddingTop = UDim.new(0, 0)
        UIPadding259.PaddingBottom = UDim.new(0, 0)
        UIPadding259.PaddingLeft = UDim.new(0, 9)
        UIPadding259.PaddingRight = UDim.new(0, 9)
        UIPadding259.Parent = TextButton309
        local UIStroke358 = Instance.new("UIStroke")
        UIStroke358.Thickness = 1
        UIStroke358.Transparency = 0.9
        UIStroke358.Color = Color3.fromRGB(246, 247, 255)
        UIStroke358.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke358.Parent = TextButton309
        TextButton309.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton310 = Instance.new("TextButton")
        TextButton310.LayoutOrder = 2
        TextButton310.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton310.Text = "effect  x"
        TextButton310.AutoButtonColor = false
        TextButton310.Font = Enum.Font.GothamBold
        TextButton310.AutomaticSize = Enum.AutomaticSize.X
        TextButton310.Size = UDim2.fromOffset(0, 22)
        TextButton310.BorderSizePixel = 0
        TextButton310.TextSize = 10
        TextButton310.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton310.Parent = Frame202
        local UICorner551 = Instance.new("UICorner")
        UICorner551.CornerRadius = UDim.new(0, 11)
        UICorner551.Parent = TextButton310
        local UIPadding260 = Instance.new("UIPadding")
        UIPadding260.PaddingTop = UDim.new(0, 0)
        UIPadding260.PaddingBottom = UDim.new(0, 0)
        UIPadding260.PaddingLeft = UDim.new(0, 9)
        UIPadding260.PaddingRight = UDim.new(0, 9)
        UIPadding260.Parent = TextButton310
        local UIStroke359 = Instance.new("UIStroke")
        UIStroke359.Thickness = 1
        UIStroke359.Transparency = 0.9
        UIStroke359.Color = Color3.fromRGB(246, 247, 255)
        UIStroke359.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke359.Parent = TextButton310
        TextButton310.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton97 = Instance.new("TextButton")
    TextButton97.LayoutOrder = 7
    TextButton97.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton97.Text = "confetti  x"
    TextButton97.AutoButtonColor = false
    TextButton97.Font = Enum.Font.GothamBold
    TextButton97.AutomaticSize = Enum.AutomaticSize.X
    TextButton97.Size = UDim2.fromOffset(0, 22)
    TextButton97.BorderSizePixel = 0
    TextButton97.TextSize = 10
    TextButton97.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton97.Parent = Frame202
    local UICorner317 = Instance.new("UICorner")
    UICorner317.CornerRadius = UDim.new(0, 11)
    UICorner317.Parent = TextButton97
    local UIPadding47 = Instance.new("UIPadding")
    UIPadding47.PaddingTop = UDim.new(0, 0)
    UIPadding47.PaddingBottom = UDim.new(0, 0)
    UIPadding47.PaddingLeft = UDim.new(0, 9)
    UIPadding47.PaddingRight = UDim.new(0, 9)
    UIPadding47.Parent = TextButton97
    local UIStroke140 = Instance.new("UIStroke")
    UIStroke140.Thickness = 1
    UIStroke140.Transparency = 0.9
    UIStroke140.Color = Color3.fromRGB(246, 247, 255)
    UIStroke140.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke140.Parent = TextButton97
    TextButton97.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton309:Destroy()
        TextButton310:Destroy()
        local TextButton311 = Instance.new("TextButton")
        TextButton311.LayoutOrder = 1
        TextButton311.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton311.Text = "vfx  x"
        TextButton311.AutoButtonColor = false
        TextButton311.Font = Enum.Font.GothamBold
        TextButton311.AutomaticSize = Enum.AutomaticSize.X
        TextButton311.Size = UDim2.fromOffset(0, 22)
        TextButton311.BorderSizePixel = 0
        TextButton311.TextSize = 10
        TextButton311.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton311.Parent = Frame202
        local UICorner552 = Instance.new("UICorner")
        UICorner552.CornerRadius = UDim.new(0, 11)
        UICorner552.Parent = TextButton311
        local UIPadding261 = Instance.new("UIPadding")
        UIPadding261.PaddingTop = UDim.new(0, 0)
        UIPadding261.PaddingBottom = UDim.new(0, 0)
        UIPadding261.PaddingLeft = UDim.new(0, 9)
        UIPadding261.PaddingRight = UDim.new(0, 9)
        UIPadding261.Parent = TextButton311
        local UIStroke360 = Instance.new("UIStroke")
        UIStroke360.Thickness = 1
        UIStroke360.Transparency = 0.9
        UIStroke360.Color = Color3.fromRGB(246, 247, 255)
        UIStroke360.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke360.Parent = TextButton311
        TextButton311.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton312 = Instance.new("TextButton")
        TextButton312.LayoutOrder = 2
        TextButton312.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton312.Text = "effect  x"
        TextButton312.AutoButtonColor = false
        TextButton312.Font = Enum.Font.GothamBold
        TextButton312.AutomaticSize = Enum.AutomaticSize.X
        TextButton312.Size = UDim2.fromOffset(0, 22)
        TextButton312.BorderSizePixel = 0
        TextButton312.TextSize = 10
        TextButton312.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton312.Parent = Frame202
        local UICorner553 = Instance.new("UICorner")
        UICorner553.CornerRadius = UDim.new(0, 11)
        UICorner553.Parent = TextButton312
        local UIPadding262 = Instance.new("UIPadding")
        UIPadding262.PaddingTop = UDim.new(0, 0)
        UIPadding262.PaddingBottom = UDim.new(0, 0)
        UIPadding262.PaddingLeft = UDim.new(0, 9)
        UIPadding262.PaddingRight = UDim.new(0, 9)
        UIPadding262.Parent = TextButton312
        local UIStroke361 = Instance.new("UIStroke")
        UIStroke361.Thickness = 1
        UIStroke361.Transparency = 0.9
        UIStroke361.Color = Color3.fromRGB(246, 247, 255)
        UIStroke361.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke361.Parent = TextButton312
        TextButton312.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton98 = Instance.new("TextButton")
    TextButton98.LayoutOrder = 8
    TextButton98.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton98.Text = "firework  x"
    TextButton98.AutoButtonColor = false
    TextButton98.Font = Enum.Font.GothamBold
    TextButton98.AutomaticSize = Enum.AutomaticSize.X
    TextButton98.Size = UDim2.fromOffset(0, 22)
    TextButton98.BorderSizePixel = 0
    TextButton98.TextSize = 10
    TextButton98.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton98.Parent = Frame202
    local UICorner318 = Instance.new("UICorner")
    UICorner318.CornerRadius = UDim.new(0, 11)
    UICorner318.Parent = TextButton98
    local UIPadding48 = Instance.new("UIPadding")
    UIPadding48.PaddingTop = UDim.new(0, 0)
    UIPadding48.PaddingBottom = UDim.new(0, 0)
    UIPadding48.PaddingLeft = UDim.new(0, 9)
    UIPadding48.PaddingRight = UDim.new(0, 9)
    UIPadding48.Parent = TextButton98
    local UIStroke141 = Instance.new("UIStroke")
    UIStroke141.Thickness = 1
    UIStroke141.Transparency = 0.9
    UIStroke141.Color = Color3.fromRGB(246, 247, 255)
    UIStroke141.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke141.Parent = TextButton98
    TextButton98.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton311:Destroy()
        TextButton312:Destroy()
        local TextButton313 = Instance.new("TextButton")
        TextButton313.LayoutOrder = 1
        TextButton313.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton313.Text = "vfx  x"
        TextButton313.AutoButtonColor = false
        TextButton313.Font = Enum.Font.GothamBold
        TextButton313.AutomaticSize = Enum.AutomaticSize.X
        TextButton313.Size = UDim2.fromOffset(0, 22)
        TextButton313.BorderSizePixel = 0
        TextButton313.TextSize = 10
        TextButton313.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton313.Parent = Frame202
        local UICorner554 = Instance.new("UICorner")
        UICorner554.CornerRadius = UDim.new(0, 11)
        UICorner554.Parent = TextButton313
        local UIPadding263 = Instance.new("UIPadding")
        UIPadding263.PaddingTop = UDim.new(0, 0)
        UIPadding263.PaddingBottom = UDim.new(0, 0)
        UIPadding263.PaddingLeft = UDim.new(0, 9)
        UIPadding263.PaddingRight = UDim.new(0, 9)
        UIPadding263.Parent = TextButton313
        local UIStroke362 = Instance.new("UIStroke")
        UIStroke362.Thickness = 1
        UIStroke362.Transparency = 0.9
        UIStroke362.Color = Color3.fromRGB(246, 247, 255)
        UIStroke362.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke362.Parent = TextButton313
        TextButton313.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton314 = Instance.new("TextButton")
        TextButton314.LayoutOrder = 2
        TextButton314.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton314.Text = "effect  x"
        TextButton314.AutoButtonColor = false
        TextButton314.Font = Enum.Font.GothamBold
        TextButton314.AutomaticSize = Enum.AutomaticSize.X
        TextButton314.Size = UDim2.fromOffset(0, 22)
        TextButton314.BorderSizePixel = 0
        TextButton314.TextSize = 10
        TextButton314.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton314.Parent = Frame202
        local UICorner555 = Instance.new("UICorner")
        UICorner555.CornerRadius = UDim.new(0, 11)
        UICorner555.Parent = TextButton314
        local UIPadding264 = Instance.new("UIPadding")
        UIPadding264.PaddingTop = UDim.new(0, 0)
        UIPadding264.PaddingBottom = UDim.new(0, 0)
        UIPadding264.PaddingLeft = UDim.new(0, 9)
        UIPadding264.PaddingRight = UDim.new(0, 9)
        UIPadding264.Parent = TextButton314
        local UIStroke363 = Instance.new("UIStroke")
        UIStroke363.Thickness = 1
        UIStroke363.Transparency = 0.9
        UIStroke363.Color = Color3.fromRGB(246, 247, 255)
        UIStroke363.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke363.Parent = TextButton314
        TextButton314.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton99 = Instance.new("TextButton")
    TextButton99.LayoutOrder = 9
    TextButton99.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton99.Text = "lightning  x"
    TextButton99.AutoButtonColor = false
    TextButton99.Font = Enum.Font.GothamBold
    TextButton99.AutomaticSize = Enum.AutomaticSize.X
    TextButton99.Size = UDim2.fromOffset(0, 22)
    TextButton99.BorderSizePixel = 0
    TextButton99.TextSize = 10
    TextButton99.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton99.Parent = Frame202
    local UICorner319 = Instance.new("UICorner")
    UICorner319.CornerRadius = UDim.new(0, 11)
    UICorner319.Parent = TextButton99
    local UIPadding49 = Instance.new("UIPadding")
    UIPadding49.PaddingTop = UDim.new(0, 0)
    UIPadding49.PaddingBottom = UDim.new(0, 0)
    UIPadding49.PaddingLeft = UDim.new(0, 9)
    UIPadding49.PaddingRight = UDim.new(0, 9)
    UIPadding49.Parent = TextButton99
    local UIStroke142 = Instance.new("UIStroke")
    UIStroke142.Thickness = 1
    UIStroke142.Transparency = 0.9
    UIStroke142.Color = Color3.fromRGB(246, 247, 255)
    UIStroke142.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke142.Parent = TextButton99
    TextButton99.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton313:Destroy()
        TextButton314:Destroy()
        local TextButton315 = Instance.new("TextButton")
        TextButton315.LayoutOrder = 1
        TextButton315.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton315.Text = "vfx  x"
        TextButton315.AutoButtonColor = false
        TextButton315.Font = Enum.Font.GothamBold
        TextButton315.AutomaticSize = Enum.AutomaticSize.X
        TextButton315.Size = UDim2.fromOffset(0, 22)
        TextButton315.BorderSizePixel = 0
        TextButton315.TextSize = 10
        TextButton315.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton315.Parent = Frame202
        local UICorner556 = Instance.new("UICorner")
        UICorner556.CornerRadius = UDim.new(0, 11)
        UICorner556.Parent = TextButton315
        local UIPadding265 = Instance.new("UIPadding")
        UIPadding265.PaddingTop = UDim.new(0, 0)
        UIPadding265.PaddingBottom = UDim.new(0, 0)
        UIPadding265.PaddingLeft = UDim.new(0, 9)
        UIPadding265.PaddingRight = UDim.new(0, 9)
        UIPadding265.Parent = TextButton315
        local UIStroke364 = Instance.new("UIStroke")
        UIStroke364.Thickness = 1
        UIStroke364.Transparency = 0.9
        UIStroke364.Color = Color3.fromRGB(246, 247, 255)
        UIStroke364.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke364.Parent = TextButton315
        TextButton315.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton316 = Instance.new("TextButton")
        TextButton316.LayoutOrder = 2
        TextButton316.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton316.Text = "effect  x"
        TextButton316.AutoButtonColor = false
        TextButton316.Font = Enum.Font.GothamBold
        TextButton316.AutomaticSize = Enum.AutomaticSize.X
        TextButton316.Size = UDim2.fromOffset(0, 22)
        TextButton316.BorderSizePixel = 0
        TextButton316.TextSize = 10
        TextButton316.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton316.Parent = Frame202
        local UICorner557 = Instance.new("UICorner")
        UICorner557.CornerRadius = UDim.new(0, 11)
        UICorner557.Parent = TextButton316
        local UIPadding266 = Instance.new("UIPadding")
        UIPadding266.PaddingTop = UDim.new(0, 0)
        UIPadding266.PaddingBottom = UDim.new(0, 0)
        UIPadding266.PaddingLeft = UDim.new(0, 9)
        UIPadding266.PaddingRight = UDim.new(0, 9)
        UIPadding266.Parent = TextButton316
        local UIStroke365 = Instance.new("UIStroke")
        UIStroke365.Thickness = 1
        UIStroke365.Transparency = 0.9
        UIStroke365.Color = Color3.fromRGB(246, 247, 255)
        UIStroke365.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke365.Parent = TextButton316
        TextButton316.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton100 = Instance.new("TextButton")
    TextButton100.LayoutOrder = 10
    TextButton100.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton100.Text = "comet  x"
    TextButton100.AutoButtonColor = false
    TextButton100.Font = Enum.Font.GothamBold
    TextButton100.AutomaticSize = Enum.AutomaticSize.X
    TextButton100.Size = UDim2.fromOffset(0, 22)
    TextButton100.BorderSizePixel = 0
    TextButton100.TextSize = 10
    TextButton100.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton100.Parent = Frame202
    local UICorner320 = Instance.new("UICorner")
    UICorner320.CornerRadius = UDim.new(0, 11)
    UICorner320.Parent = TextButton100
    local UIPadding50 = Instance.new("UIPadding")
    UIPadding50.PaddingTop = UDim.new(0, 0)
    UIPadding50.PaddingBottom = UDim.new(0, 0)
    UIPadding50.PaddingLeft = UDim.new(0, 9)
    UIPadding50.PaddingRight = UDim.new(0, 9)
    UIPadding50.Parent = TextButton100
    local UIStroke143 = Instance.new("UIStroke")
    UIStroke143.Thickness = 1
    UIStroke143.Transparency = 0.9
    UIStroke143.Color = Color3.fromRGB(246, 247, 255)
    UIStroke143.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke143.Parent = TextButton100
    TextButton100.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton315:Destroy()
        TextButton316:Destroy()
        local TextButton317 = Instance.new("TextButton")
        TextButton317.LayoutOrder = 1
        TextButton317.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton317.Text = "vfx  x"
        TextButton317.AutoButtonColor = false
        TextButton317.Font = Enum.Font.GothamBold
        TextButton317.AutomaticSize = Enum.AutomaticSize.X
        TextButton317.Size = UDim2.fromOffset(0, 22)
        TextButton317.BorderSizePixel = 0
        TextButton317.TextSize = 10
        TextButton317.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton317.Parent = Frame202
        local UICorner558 = Instance.new("UICorner")
        UICorner558.CornerRadius = UDim.new(0, 11)
        UICorner558.Parent = TextButton317
        local UIPadding267 = Instance.new("UIPadding")
        UIPadding267.PaddingTop = UDim.new(0, 0)
        UIPadding267.PaddingBottom = UDim.new(0, 0)
        UIPadding267.PaddingLeft = UDim.new(0, 9)
        UIPadding267.PaddingRight = UDim.new(0, 9)
        UIPadding267.Parent = TextButton317
        local UIStroke366 = Instance.new("UIStroke")
        UIStroke366.Thickness = 1
        UIStroke366.Transparency = 0.9
        UIStroke366.Color = Color3.fromRGB(246, 247, 255)
        UIStroke366.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke366.Parent = TextButton317
        TextButton317.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton318 = Instance.new("TextButton")
        TextButton318.LayoutOrder = 2
        TextButton318.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton318.Text = "effect  x"
        TextButton318.AutoButtonColor = false
        TextButton318.Font = Enum.Font.GothamBold
        TextButton318.AutomaticSize = Enum.AutomaticSize.X
        TextButton318.Size = UDim2.fromOffset(0, 22)
        TextButton318.BorderSizePixel = 0
        TextButton318.TextSize = 10
        TextButton318.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton318.Parent = Frame202
        local UICorner559 = Instance.new("UICorner")
        UICorner559.CornerRadius = UDim.new(0, 11)
        UICorner559.Parent = TextButton318
        local UIPadding268 = Instance.new("UIPadding")
        UIPadding268.PaddingTop = UDim.new(0, 0)
        UIPadding268.PaddingBottom = UDim.new(0, 0)
        UIPadding268.PaddingLeft = UDim.new(0, 9)
        UIPadding268.PaddingRight = UDim.new(0, 9)
        UIPadding268.Parent = TextButton318
        local UIStroke367 = Instance.new("UIStroke")
        UIStroke367.Thickness = 1
        UIStroke367.Transparency = 0.9
        UIStroke367.Color = Color3.fromRGB(246, 247, 255)
        UIStroke367.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke367.Parent = TextButton318
        TextButton318.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton101 = Instance.new("TextButton")
    TextButton101.LayoutOrder = 11
    TextButton101.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton101.Text = "asteroid  x"
    TextButton101.AutoButtonColor = false
    TextButton101.Font = Enum.Font.GothamBold
    TextButton101.AutomaticSize = Enum.AutomaticSize.X
    TextButton101.Size = UDim2.fromOffset(0, 22)
    TextButton101.BorderSizePixel = 0
    TextButton101.TextSize = 10
    TextButton101.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton101.Parent = Frame202
    local UICorner321 = Instance.new("UICorner")
    UICorner321.CornerRadius = UDim.new(0, 11)
    UICorner321.Parent = TextButton101
    local UIPadding51 = Instance.new("UIPadding")
    UIPadding51.PaddingTop = UDim.new(0, 0)
    UIPadding51.PaddingBottom = UDim.new(0, 0)
    UIPadding51.PaddingLeft = UDim.new(0, 9)
    UIPadding51.PaddingRight = UDim.new(0, 9)
    UIPadding51.Parent = TextButton101
    local UIStroke144 = Instance.new("UIStroke")
    UIStroke144.Thickness = 1
    UIStroke144.Transparency = 0.9
    UIStroke144.Color = Color3.fromRGB(246, 247, 255)
    UIStroke144.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke144.Parent = TextButton101
    TextButton101.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton317:Destroy()
        TextButton318:Destroy()
        local TextButton319 = Instance.new("TextButton")
        TextButton319.LayoutOrder = 1
        TextButton319.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton319.Text = "vfx  x"
        TextButton319.AutoButtonColor = false
        TextButton319.Font = Enum.Font.GothamBold
        TextButton319.AutomaticSize = Enum.AutomaticSize.X
        TextButton319.Size = UDim2.fromOffset(0, 22)
        TextButton319.BorderSizePixel = 0
        TextButton319.TextSize = 10
        TextButton319.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton319.Parent = Frame202
        local UICorner560 = Instance.new("UICorner")
        UICorner560.CornerRadius = UDim.new(0, 11)
        UICorner560.Parent = TextButton319
        local UIPadding269 = Instance.new("UIPadding")
        UIPadding269.PaddingTop = UDim.new(0, 0)
        UIPadding269.PaddingBottom = UDim.new(0, 0)
        UIPadding269.PaddingLeft = UDim.new(0, 9)
        UIPadding269.PaddingRight = UDim.new(0, 9)
        UIPadding269.Parent = TextButton319
        local UIStroke368 = Instance.new("UIStroke")
        UIStroke368.Thickness = 1
        UIStroke368.Transparency = 0.9
        UIStroke368.Color = Color3.fromRGB(246, 247, 255)
        UIStroke368.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke368.Parent = TextButton319
        TextButton319.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton320 = Instance.new("TextButton")
        TextButton320.LayoutOrder = 2
        TextButton320.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton320.Text = "effect  x"
        TextButton320.AutoButtonColor = false
        TextButton320.Font = Enum.Font.GothamBold
        TextButton320.AutomaticSize = Enum.AutomaticSize.X
        TextButton320.Size = UDim2.fromOffset(0, 22)
        TextButton320.BorderSizePixel = 0
        TextButton320.TextSize = 10
        TextButton320.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton320.Parent = Frame202
        local UICorner561 = Instance.new("UICorner")
        UICorner561.CornerRadius = UDim.new(0, 11)
        UICorner561.Parent = TextButton320
        local UIPadding270 = Instance.new("UIPadding")
        UIPadding270.PaddingTop = UDim.new(0, 0)
        UIPadding270.PaddingBottom = UDim.new(0, 0)
        UIPadding270.PaddingLeft = UDim.new(0, 9)
        UIPadding270.PaddingRight = UDim.new(0, 9)
        UIPadding270.Parent = TextButton320
        local UIStroke369 = Instance.new("UIStroke")
        UIStroke369.Thickness = 1
        UIStroke369.Transparency = 0.9
        UIStroke369.Color = Color3.fromRGB(246, 247, 255)
        UIStroke369.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke369.Parent = TextButton320
        TextButton320.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton102 = Instance.new("TextButton")
    TextButton102.LayoutOrder = 12
    TextButton102.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton102.Text = "eclipse  x"
    TextButton102.AutoButtonColor = false
    TextButton102.Font = Enum.Font.GothamBold
    TextButton102.AutomaticSize = Enum.AutomaticSize.X
    TextButton102.Size = UDim2.fromOffset(0, 22)
    TextButton102.BorderSizePixel = 0
    TextButton102.TextSize = 10
    TextButton102.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton102.Parent = Frame202
    local UICorner322 = Instance.new("UICorner")
    UICorner322.CornerRadius = UDim.new(0, 11)
    UICorner322.Parent = TextButton102
    local UIPadding52 = Instance.new("UIPadding")
    UIPadding52.PaddingTop = UDim.new(0, 0)
    UIPadding52.PaddingBottom = UDim.new(0, 0)
    UIPadding52.PaddingLeft = UDim.new(0, 9)
    UIPadding52.PaddingRight = UDim.new(0, 9)
    UIPadding52.Parent = TextButton102
    local UIStroke145 = Instance.new("UIStroke")
    UIStroke145.Thickness = 1
    UIStroke145.Transparency = 0.9
    UIStroke145.Color = Color3.fromRGB(246, 247, 255)
    UIStroke145.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke145.Parent = TextButton102
    TextButton102.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton319:Destroy()
        TextButton320:Destroy()
        local TextButton321 = Instance.new("TextButton")
        TextButton321.LayoutOrder = 1
        TextButton321.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton321.Text = "vfx  x"
        TextButton321.AutoButtonColor = false
        TextButton321.Font = Enum.Font.GothamBold
        TextButton321.AutomaticSize = Enum.AutomaticSize.X
        TextButton321.Size = UDim2.fromOffset(0, 22)
        TextButton321.BorderSizePixel = 0
        TextButton321.TextSize = 10
        TextButton321.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton321.Parent = Frame202
        local UICorner562 = Instance.new("UICorner")
        UICorner562.CornerRadius = UDim.new(0, 11)
        UICorner562.Parent = TextButton321
        local UIPadding271 = Instance.new("UIPadding")
        UIPadding271.PaddingTop = UDim.new(0, 0)
        UIPadding271.PaddingBottom = UDim.new(0, 0)
        UIPadding271.PaddingLeft = UDim.new(0, 9)
        UIPadding271.PaddingRight = UDim.new(0, 9)
        UIPadding271.Parent = TextButton321
        local UIStroke370 = Instance.new("UIStroke")
        UIStroke370.Thickness = 1
        UIStroke370.Transparency = 0.9
        UIStroke370.Color = Color3.fromRGB(246, 247, 255)
        UIStroke370.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke370.Parent = TextButton321
        TextButton321.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton322 = Instance.new("TextButton")
        TextButton322.LayoutOrder = 2
        TextButton322.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton322.Text = "effect  x"
        TextButton322.AutoButtonColor = false
        TextButton322.Font = Enum.Font.GothamBold
        TextButton322.AutomaticSize = Enum.AutomaticSize.X
        TextButton322.Size = UDim2.fromOffset(0, 22)
        TextButton322.BorderSizePixel = 0
        TextButton322.TextSize = 10
        TextButton322.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton322.Parent = Frame202
        local UICorner563 = Instance.new("UICorner")
        UICorner563.CornerRadius = UDim.new(0, 11)
        UICorner563.Parent = TextButton322
        local UIPadding272 = Instance.new("UIPadding")
        UIPadding272.PaddingTop = UDim.new(0, 0)
        UIPadding272.PaddingBottom = UDim.new(0, 0)
        UIPadding272.PaddingLeft = UDim.new(0, 9)
        UIPadding272.PaddingRight = UDim.new(0, 9)
        UIPadding272.Parent = TextButton322
        local UIStroke371 = Instance.new("UIStroke")
        UIStroke371.Thickness = 1
        UIStroke371.Transparency = 0.9
        UIStroke371.Color = Color3.fromRGB(246, 247, 255)
        UIStroke371.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke371.Parent = TextButton322
        TextButton322.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton103 = Instance.new("TextButton")
    TextButton103.LayoutOrder = 13
    TextButton103.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton103.Text = "volcano  x"
    TextButton103.AutoButtonColor = false
    TextButton103.Font = Enum.Font.GothamBold
    TextButton103.AutomaticSize = Enum.AutomaticSize.X
    TextButton103.Size = UDim2.fromOffset(0, 22)
    TextButton103.BorderSizePixel = 0
    TextButton103.TextSize = 10
    TextButton103.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton103.Parent = Frame202
    local UICorner323 = Instance.new("UICorner")
    UICorner323.CornerRadius = UDim.new(0, 11)
    UICorner323.Parent = TextButton103
    local UIPadding53 = Instance.new("UIPadding")
    UIPadding53.PaddingTop = UDim.new(0, 0)
    UIPadding53.PaddingBottom = UDim.new(0, 0)
    UIPadding53.PaddingLeft = UDim.new(0, 9)
    UIPadding53.PaddingRight = UDim.new(0, 9)
    UIPadding53.Parent = TextButton103
    local UIStroke146 = Instance.new("UIStroke")
    UIStroke146.Thickness = 1
    UIStroke146.Transparency = 0.9
    UIStroke146.Color = Color3.fromRGB(246, 247, 255)
    UIStroke146.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke146.Parent = TextButton103
    TextButton103.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton321:Destroy()
        TextButton322:Destroy()
        local TextButton323 = Instance.new("TextButton")
        TextButton323.LayoutOrder = 1
        TextButton323.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton323.Text = "vfx  x"
        TextButton323.AutoButtonColor = false
        TextButton323.Font = Enum.Font.GothamBold
        TextButton323.AutomaticSize = Enum.AutomaticSize.X
        TextButton323.Size = UDim2.fromOffset(0, 22)
        TextButton323.BorderSizePixel = 0
        TextButton323.TextSize = 10
        TextButton323.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton323.Parent = Frame202
        local UICorner564 = Instance.new("UICorner")
        UICorner564.CornerRadius = UDim.new(0, 11)
        UICorner564.Parent = TextButton323
        local UIPadding273 = Instance.new("UIPadding")
        UIPadding273.PaddingTop = UDim.new(0, 0)
        UIPadding273.PaddingBottom = UDim.new(0, 0)
        UIPadding273.PaddingLeft = UDim.new(0, 9)
        UIPadding273.PaddingRight = UDim.new(0, 9)
        UIPadding273.Parent = TextButton323
        local UIStroke372 = Instance.new("UIStroke")
        UIStroke372.Thickness = 1
        UIStroke372.Transparency = 0.9
        UIStroke372.Color = Color3.fromRGB(246, 247, 255)
        UIStroke372.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke372.Parent = TextButton323
        TextButton323.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton324 = Instance.new("TextButton")
        TextButton324.LayoutOrder = 2
        TextButton324.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton324.Text = "effect  x"
        TextButton324.AutoButtonColor = false
        TextButton324.Font = Enum.Font.GothamBold
        TextButton324.AutomaticSize = Enum.AutomaticSize.X
        TextButton324.Size = UDim2.fromOffset(0, 22)
        TextButton324.BorderSizePixel = 0
        TextButton324.TextSize = 10
        TextButton324.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton324.Parent = Frame202
        local UICorner565 = Instance.new("UICorner")
        UICorner565.CornerRadius = UDim.new(0, 11)
        UICorner565.Parent = TextButton324
        local UIPadding274 = Instance.new("UIPadding")
        UIPadding274.PaddingTop = UDim.new(0, 0)
        UIPadding274.PaddingBottom = UDim.new(0, 0)
        UIPadding274.PaddingLeft = UDim.new(0, 9)
        UIPadding274.PaddingRight = UDim.new(0, 9)
        UIPadding274.Parent = TextButton324
        local UIStroke373 = Instance.new("UIStroke")
        UIStroke373.Thickness = 1
        UIStroke373.Transparency = 0.9
        UIStroke373.Color = Color3.fromRGB(246, 247, 255)
        UIStroke373.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke373.Parent = TextButton324
        TextButton324.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton104 = Instance.new("TextButton")
    TextButton104.LayoutOrder = 14
    TextButton104.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton104.Text = "effect  x"
    TextButton104.AutoButtonColor = false
    TextButton104.Font = Enum.Font.GothamBold
    TextButton104.AutomaticSize = Enum.AutomaticSize.X
    TextButton104.Size = UDim2.fromOffset(0, 22)
    TextButton104.BorderSizePixel = 0
    TextButton104.TextSize = 10
    TextButton104.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton104.Parent = Frame202
    local UICorner324 = Instance.new("UICorner")
    UICorner324.CornerRadius = UDim.new(0, 11)
    UICorner324.Parent = TextButton104
    local UIPadding54 = Instance.new("UIPadding")
    UIPadding54.PaddingTop = UDim.new(0, 0)
    UIPadding54.PaddingBottom = UDim.new(0, 0)
    UIPadding54.PaddingLeft = UDim.new(0, 9)
    UIPadding54.PaddingRight = UDim.new(0, 9)
    UIPadding54.Parent = TextButton104
    local UIStroke147 = Instance.new("UIStroke")
    UIStroke147.Thickness = 1
    UIStroke147.Transparency = 0.9
    UIStroke147.Color = Color3.fromRGB(246, 247, 255)
    UIStroke147.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke147.Parent = TextButton104
    TextButton104.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton323:Destroy()
        TextButton324:Destroy()
        local TextButton325 = Instance.new("TextButton")
        TextButton325.LayoutOrder = 1
        TextButton325.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton325.Text = "vfx  x"
        TextButton325.AutoButtonColor = false
        TextButton325.Font = Enum.Font.GothamBold
        TextButton325.AutomaticSize = Enum.AutomaticSize.X
        TextButton325.Size = UDim2.fromOffset(0, 22)
        TextButton325.BorderSizePixel = 0
        TextButton325.TextSize = 10
        TextButton325.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton325.Parent = Frame202
        local UICorner566 = Instance.new("UICorner")
        UICorner566.CornerRadius = UDim.new(0, 11)
        UICorner566.Parent = TextButton325
        local UIPadding275 = Instance.new("UIPadding")
        UIPadding275.PaddingTop = UDim.new(0, 0)
        UIPadding275.PaddingBottom = UDim.new(0, 0)
        UIPadding275.PaddingLeft = UDim.new(0, 9)
        UIPadding275.PaddingRight = UDim.new(0, 9)
        UIPadding275.Parent = TextButton325
        local UIStroke374 = Instance.new("UIStroke")
        UIStroke374.Thickness = 1
        UIStroke374.Transparency = 0.9
        UIStroke374.Color = Color3.fromRGB(246, 247, 255)
        UIStroke374.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke374.Parent = TextButton325
        TextButton325.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
        local TextButton326 = Instance.new("TextButton")
        TextButton326.LayoutOrder = 2
        TextButton326.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton326.Text = "effect  x"
        TextButton326.AutoButtonColor = false
        TextButton326.Font = Enum.Font.GothamBold
        TextButton326.AutomaticSize = Enum.AutomaticSize.X
        TextButton326.Size = UDim2.fromOffset(0, 22)
        TextButton326.BorderSizePixel = 0
        TextButton326.TextSize = 10
        TextButton326.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton326.Parent = Frame202
        local UICorner567 = Instance.new("UICorner")
        UICorner567.CornerRadius = UDim.new(0, 11)
        UICorner567.Parent = TextButton326
        local UIPadding276 = Instance.new("UIPadding")
        UIPadding276.PaddingTop = UDim.new(0, 0)
        UIPadding276.PaddingBottom = UDim.new(0, 0)
        UIPadding276.PaddingLeft = UDim.new(0, 9)
        UIPadding276.PaddingRight = UDim.new(0, 9)
        UIPadding276.Parent = TextButton326
        local UIStroke375 = Instance.new("UIStroke")
        UIStroke375.Thickness = 1
        UIStroke375.Transparency = 0.9
        UIStroke375.Color = Color3.fromRGB(246, 247, 255)
        UIStroke375.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke375.Parent = TextButton326
        TextButton326.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
end)
local TextButton42 = Instance.new("TextButton")
TextButton42.LayoutOrder = 3
TextButton42.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton42.Text = "abuse  x"
TextButton42.AutoButtonColor = false
TextButton42.Font = Enum.Font.GothamBold
TextButton42.AutomaticSize = Enum.AutomaticSize.X
TextButton42.Size = UDim2.fromOffset(0, 22)
TextButton42.BorderSizePixel = 0
TextButton42.TextSize = 10
TextButton42.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton42.Parent = Frame202
local UICorner194 = Instance.new("UICorner")
UICorner194.CornerRadius = UDim.new(0, 11)
UICorner194.Parent = TextButton42
local UIPadding11 = Instance.new("UIPadding")
UIPadding11.PaddingTop = UDim.new(0, 0)
UIPadding11.PaddingBottom = UDim.new(0, 0)
UIPadding11.PaddingLeft = UDim.new(0, 9)
UIPadding11.PaddingRight = UDim.new(0, 9)
UIPadding11.Parent = TextButton42
local UIStroke70 = Instance.new("UIStroke")
UIStroke70.Thickness = 1
UIStroke70.Transparency = 0.9
UIStroke70.Color = Color3.fromRGB(246, 247, 255)
UIStroke70.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke70.Parent = TextButton42
TextButton42.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton91:Destroy()
    TextButton92:Destroy()
    TextButton93:Destroy()
    TextButton94:Destroy()
    TextButton95:Destroy()
    TextButton96:Destroy()
    TextButton97:Destroy()
    TextButton98:Destroy()
    TextButton99:Destroy()
    TextButton100:Destroy()
    TextButton101:Destroy()
    TextButton102:Destroy()
    TextButton103:Destroy()
    TextButton104:Destroy()
    local TextButton105 = Instance.new("TextButton")
    TextButton105.LayoutOrder = 1
    TextButton105.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton105.Text = "admin  x"
    TextButton105.AutoButtonColor = false
    TextButton105.Font = Enum.Font.GothamBold
    TextButton105.AutomaticSize = Enum.AutomaticSize.X
    TextButton105.Size = UDim2.fromOffset(0, 22)
    TextButton105.BorderSizePixel = 0
    TextButton105.TextSize = 10
    TextButton105.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton105.Parent = Frame202
    local UICorner325 = Instance.new("UICorner")
    UICorner325.CornerRadius = UDim.new(0, 11)
    UICorner325.Parent = TextButton105
    local UIPadding55 = Instance.new("UIPadding")
    UIPadding55.PaddingTop = UDim.new(0, 0)
    UIPadding55.PaddingBottom = UDim.new(0, 0)
    UIPadding55.PaddingLeft = UDim.new(0, 9)
    UIPadding55.PaddingRight = UDim.new(0, 9)
    UIPadding55.Parent = TextButton105
    local UIStroke148 = Instance.new("UIStroke")
    UIStroke148.Thickness = 1
    UIStroke148.Transparency = 0.9
    UIStroke148.Color = Color3.fromRGB(246, 247, 255)
    UIStroke148.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke148.Parent = TextButton105
    TextButton105.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton325:Destroy()
        TextButton326:Destroy()
        local TextButton327 = Instance.new("TextButton")
        TextButton327.LayoutOrder = 1
        TextButton327.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton327.Text = "effect  x"
        TextButton327.AutoButtonColor = false
        TextButton327.Font = Enum.Font.GothamBold
        TextButton327.AutomaticSize = Enum.AutomaticSize.X
        TextButton327.Size = UDim2.fromOffset(0, 22)
        TextButton327.BorderSizePixel = 0
        TextButton327.TextSize = 10
        TextButton327.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton327.Parent = Frame202
        local UICorner568 = Instance.new("UICorner")
        UICorner568.CornerRadius = UDim.new(0, 11)
        UICorner568.Parent = TextButton327
        local UIPadding277 = Instance.new("UIPadding")
        UIPadding277.PaddingTop = UDim.new(0, 0)
        UIPadding277.PaddingBottom = UDim.new(0, 0)
        UIPadding277.PaddingLeft = UDim.new(0, 9)
        UIPadding277.PaddingRight = UDim.new(0, 9)
        UIPadding277.Parent = TextButton327
        local UIStroke376 = Instance.new("UIStroke")
        UIStroke376.Thickness = 1
        UIStroke376.Transparency = 0.9
        UIStroke376.Color = Color3.fromRGB(246, 247, 255)
        UIStroke376.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke376.Parent = TextButton327
        TextButton327.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton106 = Instance.new("TextButton")
    TextButton106.LayoutOrder = 2
    TextButton106.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton106.Text = "meteor  x"
    TextButton106.AutoButtonColor = false
    TextButton106.Font = Enum.Font.GothamBold
    TextButton106.AutomaticSize = Enum.AutomaticSize.X
    TextButton106.Size = UDim2.fromOffset(0, 22)
    TextButton106.BorderSizePixel = 0
    TextButton106.TextSize = 10
    TextButton106.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton106.Parent = Frame202
    local UICorner326 = Instance.new("UICorner")
    UICorner326.CornerRadius = UDim.new(0, 11)
    UICorner326.Parent = TextButton106
    local UIPadding56 = Instance.new("UIPadding")
    UIPadding56.PaddingTop = UDim.new(0, 0)
    UIPadding56.PaddingBottom = UDim.new(0, 0)
    UIPadding56.PaddingLeft = UDim.new(0, 9)
    UIPadding56.PaddingRight = UDim.new(0, 9)
    UIPadding56.Parent = TextButton106
    local UIStroke149 = Instance.new("UIStroke")
    UIStroke149.Thickness = 1
    UIStroke149.Transparency = 0.9
    UIStroke149.Color = Color3.fromRGB(246, 247, 255)
    UIStroke149.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke149.Parent = TextButton106
    TextButton106.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton327:Destroy()
        local TextButton328 = Instance.new("TextButton")
        TextButton328.LayoutOrder = 1
        TextButton328.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton328.Text = "effect  x"
        TextButton328.AutoButtonColor = false
        TextButton328.Font = Enum.Font.GothamBold
        TextButton328.AutomaticSize = Enum.AutomaticSize.X
        TextButton328.Size = UDim2.fromOffset(0, 22)
        TextButton328.BorderSizePixel = 0
        TextButton328.TextSize = 10
        TextButton328.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton328.Parent = Frame202
        local UICorner569 = Instance.new("UICorner")
        UICorner569.CornerRadius = UDim.new(0, 11)
        UICorner569.Parent = TextButton328
        local UIPadding278 = Instance.new("UIPadding")
        UIPadding278.PaddingTop = UDim.new(0, 0)
        UIPadding278.PaddingBottom = UDim.new(0, 0)
        UIPadding278.PaddingLeft = UDim.new(0, 9)
        UIPadding278.PaddingRight = UDim.new(0, 9)
        UIPadding278.Parent = TextButton328
        local UIStroke377 = Instance.new("UIStroke")
        UIStroke377.Thickness = 1
        UIStroke377.Transparency = 0.9
        UIStroke377.Color = Color3.fromRGB(246, 247, 255)
        UIStroke377.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke377.Parent = TextButton328
        TextButton328.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton107 = Instance.new("TextButton")
    TextButton107.LayoutOrder = 3
    TextButton107.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton107.Text = "tornado  x"
    TextButton107.AutoButtonColor = false
    TextButton107.Font = Enum.Font.GothamBold
    TextButton107.AutomaticSize = Enum.AutomaticSize.X
    TextButton107.Size = UDim2.fromOffset(0, 22)
    TextButton107.BorderSizePixel = 0
    TextButton107.TextSize = 10
    TextButton107.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton107.Parent = Frame202
    local UICorner327 = Instance.new("UICorner")
    UICorner327.CornerRadius = UDim.new(0, 11)
    UICorner327.Parent = TextButton107
    local UIPadding57 = Instance.new("UIPadding")
    UIPadding57.PaddingTop = UDim.new(0, 0)
    UIPadding57.PaddingBottom = UDim.new(0, 0)
    UIPadding57.PaddingLeft = UDim.new(0, 9)
    UIPadding57.PaddingRight = UDim.new(0, 9)
    UIPadding57.Parent = TextButton107
    local UIStroke150 = Instance.new("UIStroke")
    UIStroke150.Thickness = 1
    UIStroke150.Transparency = 0.9
    UIStroke150.Color = Color3.fromRGB(246, 247, 255)
    UIStroke150.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke150.Parent = TextButton107
    TextButton107.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton328:Destroy()
        local TextButton329 = Instance.new("TextButton")
        TextButton329.LayoutOrder = 1
        TextButton329.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton329.Text = "effect  x"
        TextButton329.AutoButtonColor = false
        TextButton329.Font = Enum.Font.GothamBold
        TextButton329.AutomaticSize = Enum.AutomaticSize.X
        TextButton329.Size = UDim2.fromOffset(0, 22)
        TextButton329.BorderSizePixel = 0
        TextButton329.TextSize = 10
        TextButton329.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton329.Parent = Frame202
        local UICorner570 = Instance.new("UICorner")
        UICorner570.CornerRadius = UDim.new(0, 11)
        UICorner570.Parent = TextButton329
        local UIPadding279 = Instance.new("UIPadding")
        UIPadding279.PaddingTop = UDim.new(0, 0)
        UIPadding279.PaddingBottom = UDim.new(0, 0)
        UIPadding279.PaddingLeft = UDim.new(0, 9)
        UIPadding279.PaddingRight = UDim.new(0, 9)
        UIPadding279.Parent = TextButton329
        local UIStroke378 = Instance.new("UIStroke")
        UIStroke378.Thickness = 1
        UIStroke378.Transparency = 0.9
        UIStroke378.Color = Color3.fromRGB(246, 247, 255)
        UIStroke378.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke378.Parent = TextButton329
        TextButton329.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton108 = Instance.new("TextButton")
    TextButton108.LayoutOrder = 4
    TextButton108.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton108.Text = "blizzard  x"
    TextButton108.AutoButtonColor = false
    TextButton108.Font = Enum.Font.GothamBold
    TextButton108.AutomaticSize = Enum.AutomaticSize.X
    TextButton108.Size = UDim2.fromOffset(0, 22)
    TextButton108.BorderSizePixel = 0
    TextButton108.TextSize = 10
    TextButton108.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton108.Parent = Frame202
    local UICorner328 = Instance.new("UICorner")
    UICorner328.CornerRadius = UDim.new(0, 11)
    UICorner328.Parent = TextButton108
    local UIPadding58 = Instance.new("UIPadding")
    UIPadding58.PaddingTop = UDim.new(0, 0)
    UIPadding58.PaddingBottom = UDim.new(0, 0)
    UIPadding58.PaddingLeft = UDim.new(0, 9)
    UIPadding58.PaddingRight = UDim.new(0, 9)
    UIPadding58.Parent = TextButton108
    local UIStroke151 = Instance.new("UIStroke")
    UIStroke151.Thickness = 1
    UIStroke151.Transparency = 0.9
    UIStroke151.Color = Color3.fromRGB(246, 247, 255)
    UIStroke151.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke151.Parent = TextButton108
    TextButton108.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton329:Destroy()
        local TextButton330 = Instance.new("TextButton")
        TextButton330.LayoutOrder = 1
        TextButton330.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton330.Text = "effect  x"
        TextButton330.AutoButtonColor = false
        TextButton330.Font = Enum.Font.GothamBold
        TextButton330.AutomaticSize = Enum.AutomaticSize.X
        TextButton330.Size = UDim2.fromOffset(0, 22)
        TextButton330.BorderSizePixel = 0
        TextButton330.TextSize = 10
        TextButton330.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton330.Parent = Frame202
        local UICorner571 = Instance.new("UICorner")
        UICorner571.CornerRadius = UDim.new(0, 11)
        UICorner571.Parent = TextButton330
        local UIPadding280 = Instance.new("UIPadding")
        UIPadding280.PaddingTop = UDim.new(0, 0)
        UIPadding280.PaddingBottom = UDim.new(0, 0)
        UIPadding280.PaddingLeft = UDim.new(0, 9)
        UIPadding280.PaddingRight = UDim.new(0, 9)
        UIPadding280.Parent = TextButton330
        local UIStroke379 = Instance.new("UIStroke")
        UIStroke379.Thickness = 1
        UIStroke379.Transparency = 0.9
        UIStroke379.Color = Color3.fromRGB(246, 247, 255)
        UIStroke379.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke379.Parent = TextButton330
        TextButton330.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton109 = Instance.new("TextButton")
    TextButton109.LayoutOrder = 5
    TextButton109.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton109.Text = "vfx  x"
    TextButton109.AutoButtonColor = false
    TextButton109.Font = Enum.Font.GothamBold
    TextButton109.AutomaticSize = Enum.AutomaticSize.X
    TextButton109.Size = UDim2.fromOffset(0, 22)
    TextButton109.BorderSizePixel = 0
    TextButton109.TextSize = 10
    TextButton109.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton109.Parent = Frame202
    local UICorner329 = Instance.new("UICorner")
    UICorner329.CornerRadius = UDim.new(0, 11)
    UICorner329.Parent = TextButton109
    local UIPadding59 = Instance.new("UIPadding")
    UIPadding59.PaddingTop = UDim.new(0, 0)
    UIPadding59.PaddingBottom = UDim.new(0, 0)
    UIPadding59.PaddingLeft = UDim.new(0, 9)
    UIPadding59.PaddingRight = UDim.new(0, 9)
    UIPadding59.Parent = TextButton109
    local UIStroke152 = Instance.new("UIStroke")
    UIStroke152.Thickness = 1
    UIStroke152.Transparency = 0.9
    UIStroke152.Color = Color3.fromRGB(246, 247, 255)
    UIStroke152.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke152.Parent = TextButton109
    TextButton109.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton330:Destroy()
        local TextButton331 = Instance.new("TextButton")
        TextButton331.LayoutOrder = 1
        TextButton331.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton331.Text = "effect  x"
        TextButton331.AutoButtonColor = false
        TextButton331.Font = Enum.Font.GothamBold
        TextButton331.AutomaticSize = Enum.AutomaticSize.X
        TextButton331.Size = UDim2.fromOffset(0, 22)
        TextButton331.BorderSizePixel = 0
        TextButton331.TextSize = 10
        TextButton331.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton331.Parent = Frame202
        local UICorner572 = Instance.new("UICorner")
        UICorner572.CornerRadius = UDim.new(0, 11)
        UICorner572.Parent = TextButton331
        local UIPadding281 = Instance.new("UIPadding")
        UIPadding281.PaddingTop = UDim.new(0, 0)
        UIPadding281.PaddingBottom = UDim.new(0, 0)
        UIPadding281.PaddingLeft = UDim.new(0, 9)
        UIPadding281.PaddingRight = UDim.new(0, 9)
        UIPadding281.Parent = TextButton331
        local UIStroke380 = Instance.new("UIStroke")
        UIStroke380.Thickness = 1
        UIStroke380.Transparency = 0.9
        UIStroke380.Color = Color3.fromRGB(246, 247, 255)
        UIStroke380.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke380.Parent = TextButton331
        TextButton331.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton110 = Instance.new("TextButton")
    TextButton110.LayoutOrder = 6
    TextButton110.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton110.Text = "confetti  x"
    TextButton110.AutoButtonColor = false
    TextButton110.Font = Enum.Font.GothamBold
    TextButton110.AutomaticSize = Enum.AutomaticSize.X
    TextButton110.Size = UDim2.fromOffset(0, 22)
    TextButton110.BorderSizePixel = 0
    TextButton110.TextSize = 10
    TextButton110.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton110.Parent = Frame202
    local UICorner330 = Instance.new("UICorner")
    UICorner330.CornerRadius = UDim.new(0, 11)
    UICorner330.Parent = TextButton110
    local UIPadding60 = Instance.new("UIPadding")
    UIPadding60.PaddingTop = UDim.new(0, 0)
    UIPadding60.PaddingBottom = UDim.new(0, 0)
    UIPadding60.PaddingLeft = UDim.new(0, 9)
    UIPadding60.PaddingRight = UDim.new(0, 9)
    UIPadding60.Parent = TextButton110
    local UIStroke153 = Instance.new("UIStroke")
    UIStroke153.Thickness = 1
    UIStroke153.Transparency = 0.9
    UIStroke153.Color = Color3.fromRGB(246, 247, 255)
    UIStroke153.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke153.Parent = TextButton110
    TextButton110.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton331:Destroy()
        local TextButton332 = Instance.new("TextButton")
        TextButton332.LayoutOrder = 1
        TextButton332.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton332.Text = "effect  x"
        TextButton332.AutoButtonColor = false
        TextButton332.Font = Enum.Font.GothamBold
        TextButton332.AutomaticSize = Enum.AutomaticSize.X
        TextButton332.Size = UDim2.fromOffset(0, 22)
        TextButton332.BorderSizePixel = 0
        TextButton332.TextSize = 10
        TextButton332.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton332.Parent = Frame202
        local UICorner573 = Instance.new("UICorner")
        UICorner573.CornerRadius = UDim.new(0, 11)
        UICorner573.Parent = TextButton332
        local UIPadding282 = Instance.new("UIPadding")
        UIPadding282.PaddingTop = UDim.new(0, 0)
        UIPadding282.PaddingBottom = UDim.new(0, 0)
        UIPadding282.PaddingLeft = UDim.new(0, 9)
        UIPadding282.PaddingRight = UDim.new(0, 9)
        UIPadding282.Parent = TextButton332
        local UIStroke381 = Instance.new("UIStroke")
        UIStroke381.Thickness = 1
        UIStroke381.Transparency = 0.9
        UIStroke381.Color = Color3.fromRGB(246, 247, 255)
        UIStroke381.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke381.Parent = TextButton332
        TextButton332.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton111 = Instance.new("TextButton")
    TextButton111.LayoutOrder = 7
    TextButton111.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton111.Text = "firework  x"
    TextButton111.AutoButtonColor = false
    TextButton111.Font = Enum.Font.GothamBold
    TextButton111.AutomaticSize = Enum.AutomaticSize.X
    TextButton111.Size = UDim2.fromOffset(0, 22)
    TextButton111.BorderSizePixel = 0
    TextButton111.TextSize = 10
    TextButton111.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton111.Parent = Frame202
    local UICorner331 = Instance.new("UICorner")
    UICorner331.CornerRadius = UDim.new(0, 11)
    UICorner331.Parent = TextButton111
    local UIPadding61 = Instance.new("UIPadding")
    UIPadding61.PaddingTop = UDim.new(0, 0)
    UIPadding61.PaddingBottom = UDim.new(0, 0)
    UIPadding61.PaddingLeft = UDim.new(0, 9)
    UIPadding61.PaddingRight = UDim.new(0, 9)
    UIPadding61.Parent = TextButton111
    local UIStroke154 = Instance.new("UIStroke")
    UIStroke154.Thickness = 1
    UIStroke154.Transparency = 0.9
    UIStroke154.Color = Color3.fromRGB(246, 247, 255)
    UIStroke154.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke154.Parent = TextButton111
    TextButton111.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton332:Destroy()
        local TextButton333 = Instance.new("TextButton")
        TextButton333.LayoutOrder = 1
        TextButton333.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton333.Text = "effect  x"
        TextButton333.AutoButtonColor = false
        TextButton333.Font = Enum.Font.GothamBold
        TextButton333.AutomaticSize = Enum.AutomaticSize.X
        TextButton333.Size = UDim2.fromOffset(0, 22)
        TextButton333.BorderSizePixel = 0
        TextButton333.TextSize = 10
        TextButton333.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton333.Parent = Frame202
        local UICorner574 = Instance.new("UICorner")
        UICorner574.CornerRadius = UDim.new(0, 11)
        UICorner574.Parent = TextButton333
        local UIPadding283 = Instance.new("UIPadding")
        UIPadding283.PaddingTop = UDim.new(0, 0)
        UIPadding283.PaddingBottom = UDim.new(0, 0)
        UIPadding283.PaddingLeft = UDim.new(0, 9)
        UIPadding283.PaddingRight = UDim.new(0, 9)
        UIPadding283.Parent = TextButton333
        local UIStroke382 = Instance.new("UIStroke")
        UIStroke382.Thickness = 1
        UIStroke382.Transparency = 0.9
        UIStroke382.Color = Color3.fromRGB(246, 247, 255)
        UIStroke382.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke382.Parent = TextButton333
        TextButton333.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton112 = Instance.new("TextButton")
    TextButton112.LayoutOrder = 8
    TextButton112.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton112.Text = "lightning  x"
    TextButton112.AutoButtonColor = false
    TextButton112.Font = Enum.Font.GothamBold
    TextButton112.AutomaticSize = Enum.AutomaticSize.X
    TextButton112.Size = UDim2.fromOffset(0, 22)
    TextButton112.BorderSizePixel = 0
    TextButton112.TextSize = 10
    TextButton112.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton112.Parent = Frame202
    local UICorner332 = Instance.new("UICorner")
    UICorner332.CornerRadius = UDim.new(0, 11)
    UICorner332.Parent = TextButton112
    local UIPadding62 = Instance.new("UIPadding")
    UIPadding62.PaddingTop = UDim.new(0, 0)
    UIPadding62.PaddingBottom = UDim.new(0, 0)
    UIPadding62.PaddingLeft = UDim.new(0, 9)
    UIPadding62.PaddingRight = UDim.new(0, 9)
    UIPadding62.Parent = TextButton112
    local UIStroke155 = Instance.new("UIStroke")
    UIStroke155.Thickness = 1
    UIStroke155.Transparency = 0.9
    UIStroke155.Color = Color3.fromRGB(246, 247, 255)
    UIStroke155.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke155.Parent = TextButton112
    TextButton112.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton333:Destroy()
        local TextButton334 = Instance.new("TextButton")
        TextButton334.LayoutOrder = 1
        TextButton334.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton334.Text = "effect  x"
        TextButton334.AutoButtonColor = false
        TextButton334.Font = Enum.Font.GothamBold
        TextButton334.AutomaticSize = Enum.AutomaticSize.X
        TextButton334.Size = UDim2.fromOffset(0, 22)
        TextButton334.BorderSizePixel = 0
        TextButton334.TextSize = 10
        TextButton334.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton334.Parent = Frame202
        local UICorner575 = Instance.new("UICorner")
        UICorner575.CornerRadius = UDim.new(0, 11)
        UICorner575.Parent = TextButton334
        local UIPadding284 = Instance.new("UIPadding")
        UIPadding284.PaddingTop = UDim.new(0, 0)
        UIPadding284.PaddingBottom = UDim.new(0, 0)
        UIPadding284.PaddingLeft = UDim.new(0, 9)
        UIPadding284.PaddingRight = UDim.new(0, 9)
        UIPadding284.Parent = TextButton334
        local UIStroke383 = Instance.new("UIStroke")
        UIStroke383.Thickness = 1
        UIStroke383.Transparency = 0.9
        UIStroke383.Color = Color3.fromRGB(246, 247, 255)
        UIStroke383.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke383.Parent = TextButton334
        TextButton334.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton113 = Instance.new("TextButton")
    TextButton113.LayoutOrder = 9
    TextButton113.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton113.Text = "comet  x"
    TextButton113.AutoButtonColor = false
    TextButton113.Font = Enum.Font.GothamBold
    TextButton113.AutomaticSize = Enum.AutomaticSize.X
    TextButton113.Size = UDim2.fromOffset(0, 22)
    TextButton113.BorderSizePixel = 0
    TextButton113.TextSize = 10
    TextButton113.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton113.Parent = Frame202
    local UICorner333 = Instance.new("UICorner")
    UICorner333.CornerRadius = UDim.new(0, 11)
    UICorner333.Parent = TextButton113
    local UIPadding63 = Instance.new("UIPadding")
    UIPadding63.PaddingTop = UDim.new(0, 0)
    UIPadding63.PaddingBottom = UDim.new(0, 0)
    UIPadding63.PaddingLeft = UDim.new(0, 9)
    UIPadding63.PaddingRight = UDim.new(0, 9)
    UIPadding63.Parent = TextButton113
    local UIStroke156 = Instance.new("UIStroke")
    UIStroke156.Thickness = 1
    UIStroke156.Transparency = 0.9
    UIStroke156.Color = Color3.fromRGB(246, 247, 255)
    UIStroke156.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke156.Parent = TextButton113
    TextButton113.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton334:Destroy()
        local TextButton335 = Instance.new("TextButton")
        TextButton335.LayoutOrder = 1
        TextButton335.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton335.Text = "effect  x"
        TextButton335.AutoButtonColor = false
        TextButton335.Font = Enum.Font.GothamBold
        TextButton335.AutomaticSize = Enum.AutomaticSize.X
        TextButton335.Size = UDim2.fromOffset(0, 22)
        TextButton335.BorderSizePixel = 0
        TextButton335.TextSize = 10
        TextButton335.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton335.Parent = Frame202
        local UICorner576 = Instance.new("UICorner")
        UICorner576.CornerRadius = UDim.new(0, 11)
        UICorner576.Parent = TextButton335
        local UIPadding285 = Instance.new("UIPadding")
        UIPadding285.PaddingTop = UDim.new(0, 0)
        UIPadding285.PaddingBottom = UDim.new(0, 0)
        UIPadding285.PaddingLeft = UDim.new(0, 9)
        UIPadding285.PaddingRight = UDim.new(0, 9)
        UIPadding285.Parent = TextButton335
        local UIStroke384 = Instance.new("UIStroke")
        UIStroke384.Thickness = 1
        UIStroke384.Transparency = 0.9
        UIStroke384.Color = Color3.fromRGB(246, 247, 255)
        UIStroke384.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke384.Parent = TextButton335
        TextButton335.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton114 = Instance.new("TextButton")
    TextButton114.LayoutOrder = 10
    TextButton114.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton114.Text = "asteroid  x"
    TextButton114.AutoButtonColor = false
    TextButton114.Font = Enum.Font.GothamBold
    TextButton114.AutomaticSize = Enum.AutomaticSize.X
    TextButton114.Size = UDim2.fromOffset(0, 22)
    TextButton114.BorderSizePixel = 0
    TextButton114.TextSize = 10
    TextButton114.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton114.Parent = Frame202
    local UICorner334 = Instance.new("UICorner")
    UICorner334.CornerRadius = UDim.new(0, 11)
    UICorner334.Parent = TextButton114
    local UIPadding64 = Instance.new("UIPadding")
    UIPadding64.PaddingTop = UDim.new(0, 0)
    UIPadding64.PaddingBottom = UDim.new(0, 0)
    UIPadding64.PaddingLeft = UDim.new(0, 9)
    UIPadding64.PaddingRight = UDim.new(0, 9)
    UIPadding64.Parent = TextButton114
    local UIStroke157 = Instance.new("UIStroke")
    UIStroke157.Thickness = 1
    UIStroke157.Transparency = 0.9
    UIStroke157.Color = Color3.fromRGB(246, 247, 255)
    UIStroke157.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke157.Parent = TextButton114
    TextButton114.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton335:Destroy()
        local TextButton336 = Instance.new("TextButton")
        TextButton336.LayoutOrder = 1
        TextButton336.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton336.Text = "effect  x"
        TextButton336.AutoButtonColor = false
        TextButton336.Font = Enum.Font.GothamBold
        TextButton336.AutomaticSize = Enum.AutomaticSize.X
        TextButton336.Size = UDim2.fromOffset(0, 22)
        TextButton336.BorderSizePixel = 0
        TextButton336.TextSize = 10
        TextButton336.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton336.Parent = Frame202
        local UICorner577 = Instance.new("UICorner")
        UICorner577.CornerRadius = UDim.new(0, 11)
        UICorner577.Parent = TextButton336
        local UIPadding286 = Instance.new("UIPadding")
        UIPadding286.PaddingTop = UDim.new(0, 0)
        UIPadding286.PaddingBottom = UDim.new(0, 0)
        UIPadding286.PaddingLeft = UDim.new(0, 9)
        UIPadding286.PaddingRight = UDim.new(0, 9)
        UIPadding286.Parent = TextButton336
        local UIStroke385 = Instance.new("UIStroke")
        UIStroke385.Thickness = 1
        UIStroke385.Transparency = 0.9
        UIStroke385.Color = Color3.fromRGB(246, 247, 255)
        UIStroke385.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke385.Parent = TextButton336
        TextButton336.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton115 = Instance.new("TextButton")
    TextButton115.LayoutOrder = 11
    TextButton115.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton115.Text = "eclipse  x"
    TextButton115.AutoButtonColor = false
    TextButton115.Font = Enum.Font.GothamBold
    TextButton115.AutomaticSize = Enum.AutomaticSize.X
    TextButton115.Size = UDim2.fromOffset(0, 22)
    TextButton115.BorderSizePixel = 0
    TextButton115.TextSize = 10
    TextButton115.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton115.Parent = Frame202
    local UICorner335 = Instance.new("UICorner")
    UICorner335.CornerRadius = UDim.new(0, 11)
    UICorner335.Parent = TextButton115
    local UIPadding65 = Instance.new("UIPadding")
    UIPadding65.PaddingTop = UDim.new(0, 0)
    UIPadding65.PaddingBottom = UDim.new(0, 0)
    UIPadding65.PaddingLeft = UDim.new(0, 9)
    UIPadding65.PaddingRight = UDim.new(0, 9)
    UIPadding65.Parent = TextButton115
    local UIStroke158 = Instance.new("UIStroke")
    UIStroke158.Thickness = 1
    UIStroke158.Transparency = 0.9
    UIStroke158.Color = Color3.fromRGB(246, 247, 255)
    UIStroke158.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke158.Parent = TextButton115
    TextButton115.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton336:Destroy()
        local TextButton337 = Instance.new("TextButton")
        TextButton337.LayoutOrder = 1
        TextButton337.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton337.Text = "effect  x"
        TextButton337.AutoButtonColor = false
        TextButton337.Font = Enum.Font.GothamBold
        TextButton337.AutomaticSize = Enum.AutomaticSize.X
        TextButton337.Size = UDim2.fromOffset(0, 22)
        TextButton337.BorderSizePixel = 0
        TextButton337.TextSize = 10
        TextButton337.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton337.Parent = Frame202
        local UICorner578 = Instance.new("UICorner")
        UICorner578.CornerRadius = UDim.new(0, 11)
        UICorner578.Parent = TextButton337
        local UIPadding287 = Instance.new("UIPadding")
        UIPadding287.PaddingTop = UDim.new(0, 0)
        UIPadding287.PaddingBottom = UDim.new(0, 0)
        UIPadding287.PaddingLeft = UDim.new(0, 9)
        UIPadding287.PaddingRight = UDim.new(0, 9)
        UIPadding287.Parent = TextButton337
        local UIStroke386 = Instance.new("UIStroke")
        UIStroke386.Thickness = 1
        UIStroke386.Transparency = 0.9
        UIStroke386.Color = Color3.fromRGB(246, 247, 255)
        UIStroke386.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke386.Parent = TextButton337
        TextButton337.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton116 = Instance.new("TextButton")
    TextButton116.LayoutOrder = 12
    TextButton116.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton116.Text = "volcano  x"
    TextButton116.AutoButtonColor = false
    TextButton116.Font = Enum.Font.GothamBold
    TextButton116.AutomaticSize = Enum.AutomaticSize.X
    TextButton116.Size = UDim2.fromOffset(0, 22)
    TextButton116.BorderSizePixel = 0
    TextButton116.TextSize = 10
    TextButton116.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton116.Parent = Frame202
    local UICorner336 = Instance.new("UICorner")
    UICorner336.CornerRadius = UDim.new(0, 11)
    UICorner336.Parent = TextButton116
    local UIPadding66 = Instance.new("UIPadding")
    UIPadding66.PaddingTop = UDim.new(0, 0)
    UIPadding66.PaddingBottom = UDim.new(0, 0)
    UIPadding66.PaddingLeft = UDim.new(0, 9)
    UIPadding66.PaddingRight = UDim.new(0, 9)
    UIPadding66.Parent = TextButton116
    local UIStroke159 = Instance.new("UIStroke")
    UIStroke159.Thickness = 1
    UIStroke159.Transparency = 0.9
    UIStroke159.Color = Color3.fromRGB(246, 247, 255)
    UIStroke159.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke159.Parent = TextButton116
    TextButton116.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton337:Destroy()
        local TextButton338 = Instance.new("TextButton")
        TextButton338.LayoutOrder = 1
        TextButton338.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton338.Text = "effect  x"
        TextButton338.AutoButtonColor = false
        TextButton338.Font = Enum.Font.GothamBold
        TextButton338.AutomaticSize = Enum.AutomaticSize.X
        TextButton338.Size = UDim2.fromOffset(0, 22)
        TextButton338.BorderSizePixel = 0
        TextButton338.TextSize = 10
        TextButton338.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton338.Parent = Frame202
        local UICorner579 = Instance.new("UICorner")
        UICorner579.CornerRadius = UDim.new(0, 11)
        UICorner579.Parent = TextButton338
        local UIPadding288 = Instance.new("UIPadding")
        UIPadding288.PaddingTop = UDim.new(0, 0)
        UIPadding288.PaddingBottom = UDim.new(0, 0)
        UIPadding288.PaddingLeft = UDim.new(0, 9)
        UIPadding288.PaddingRight = UDim.new(0, 9)
        UIPadding288.Parent = TextButton338
        local UIStroke387 = Instance.new("UIStroke")
        UIStroke387.Thickness = 1
        UIStroke387.Transparency = 0.9
        UIStroke387.Color = Color3.fromRGB(246, 247, 255)
        UIStroke387.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke387.Parent = TextButton338
        TextButton338.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
    local TextButton117 = Instance.new("TextButton")
    TextButton117.LayoutOrder = 13
    TextButton117.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton117.Text = "effect  x"
    TextButton117.AutoButtonColor = false
    TextButton117.Font = Enum.Font.GothamBold
    TextButton117.AutomaticSize = Enum.AutomaticSize.X
    TextButton117.Size = UDim2.fromOffset(0, 22)
    TextButton117.BorderSizePixel = 0
    TextButton117.TextSize = 10
    TextButton117.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton117.Parent = Frame202
    local UICorner337 = Instance.new("UICorner")
    UICorner337.CornerRadius = UDim.new(0, 11)
    UICorner337.Parent = TextButton117
    local UIPadding67 = Instance.new("UIPadding")
    UIPadding67.PaddingTop = UDim.new(0, 0)
    UIPadding67.PaddingBottom = UDim.new(0, 0)
    UIPadding67.PaddingLeft = UDim.new(0, 9)
    UIPadding67.PaddingRight = UDim.new(0, 9)
    UIPadding67.Parent = TextButton117
    local UIStroke160 = Instance.new("UIStroke")
    UIStroke160.Thickness = 1
    UIStroke160.Transparency = 0.9
    UIStroke160.Color = Color3.fromRGB(246, 247, 255)
    UIStroke160.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke160.Parent = TextButton117
    TextButton117.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton338:Destroy()
        local TextButton339 = Instance.new("TextButton")
        TextButton339.LayoutOrder = 1
        TextButton339.TextColor3 = Color3.fromRGB(246, 247, 255)
        TextButton339.Text = "effect  x"
        TextButton339.AutoButtonColor = false
        TextButton339.Font = Enum.Font.GothamBold
        TextButton339.AutomaticSize = Enum.AutomaticSize.X
        TextButton339.Size = UDim2.fromOffset(0, 22)
        TextButton339.BorderSizePixel = 0
        TextButton339.TextSize = 10
        TextButton339.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
        TextButton339.Parent = Frame202
        local UICorner580 = Instance.new("UICorner")
        UICorner580.CornerRadius = UDim.new(0, 11)
        UICorner580.Parent = TextButton339
        local UIPadding289 = Instance.new("UIPadding")
        UIPadding289.PaddingTop = UDim.new(0, 0)
        UIPadding289.PaddingBottom = UDim.new(0, 0)
        UIPadding289.PaddingLeft = UDim.new(0, 9)
        UIPadding289.PaddingRight = UDim.new(0, 9)
        UIPadding289.Parent = TextButton339
        local UIStroke388 = Instance.new("UIStroke")
        UIStroke388.Thickness = 1
        UIStroke388.Transparency = 0.9
        UIStroke388.Color = Color3.fromRGB(246, 247, 255)
        UIStroke388.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke388.Parent = TextButton339
        TextButton339.MouseButton1Click:Connect(function()
            Frame202:GetChildren()
        end)
    end)
end)
local TextButton43 = Instance.new("TextButton")
TextButton43.LayoutOrder = 4
TextButton43.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton43.Text = "meteor  x"
TextButton43.AutoButtonColor = false
TextButton43.Font = Enum.Font.GothamBold
TextButton43.AutomaticSize = Enum.AutomaticSize.X
TextButton43.Size = UDim2.fromOffset(0, 22)
TextButton43.BorderSizePixel = 0
TextButton43.TextSize = 10
TextButton43.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton43.Parent = Frame202
local UICorner195 = Instance.new("UICorner")
UICorner195.CornerRadius = UDim.new(0, 11)
UICorner195.Parent = TextButton43
local UIPadding12 = Instance.new("UIPadding")
UIPadding12.PaddingTop = UDim.new(0, 0)
UIPadding12.PaddingBottom = UDim.new(0, 0)
UIPadding12.PaddingLeft = UDim.new(0, 9)
UIPadding12.PaddingRight = UDim.new(0, 9)
UIPadding12.Parent = TextButton43
local UIStroke71 = Instance.new("UIStroke")
UIStroke71.Thickness = 1
UIStroke71.Transparency = 0.9
UIStroke71.Color = Color3.fromRGB(246, 247, 255)
UIStroke71.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke71.Parent = TextButton43
TextButton43.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton105:Destroy()
    TextButton106:Destroy()
    TextButton107:Destroy()
    TextButton108:Destroy()
    TextButton109:Destroy()
    TextButton110:Destroy()
    TextButton111:Destroy()
    TextButton112:Destroy()
    TextButton113:Destroy()
    TextButton114:Destroy()
    TextButton115:Destroy()
    TextButton116:Destroy()
    TextButton117:Destroy()
    local TextButton118 = Instance.new("TextButton")
    TextButton118.LayoutOrder = 1
    TextButton118.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton118.Text = "admin  x"
    TextButton118.AutoButtonColor = false
    TextButton118.Font = Enum.Font.GothamBold
    TextButton118.AutomaticSize = Enum.AutomaticSize.X
    TextButton118.Size = UDim2.fromOffset(0, 22)
    TextButton118.BorderSizePixel = 0
    TextButton118.TextSize = 10
    TextButton118.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton118.Parent = Frame202
    local UICorner338 = Instance.new("UICorner")
    UICorner338.CornerRadius = UDim.new(0, 11)
    UICorner338.Parent = TextButton118
    local UIPadding68 = Instance.new("UIPadding")
    UIPadding68.PaddingTop = UDim.new(0, 0)
    UIPadding68.PaddingBottom = UDim.new(0, 0)
    UIPadding68.PaddingLeft = UDim.new(0, 9)
    UIPadding68.PaddingRight = UDim.new(0, 9)
    UIPadding68.Parent = TextButton118
    local UIStroke161 = Instance.new("UIStroke")
    UIStroke161.Thickness = 1
    UIStroke161.Transparency = 0.9
    UIStroke161.Color = Color3.fromRGB(246, 247, 255)
    UIStroke161.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke161.Parent = TextButton118
    TextButton118.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
        TextButton339:Destroy()
    end)
    local TextButton119 = Instance.new("TextButton")
    TextButton119.LayoutOrder = 2
    TextButton119.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton119.Text = "meteor  x"
    TextButton119.AutoButtonColor = false
    TextButton119.Font = Enum.Font.GothamBold
    TextButton119.AutomaticSize = Enum.AutomaticSize.X
    TextButton119.Size = UDim2.fromOffset(0, 22)
    TextButton119.BorderSizePixel = 0
    TextButton119.TextSize = 10
    TextButton119.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton119.Parent = Frame202
    local UICorner339 = Instance.new("UICorner")
    UICorner339.CornerRadius = UDim.new(0, 11)
    UICorner339.Parent = TextButton119
    local UIPadding69 = Instance.new("UIPadding")
    UIPadding69.PaddingTop = UDim.new(0, 0)
    UIPadding69.PaddingBottom = UDim.new(0, 0)
    UIPadding69.PaddingLeft = UDim.new(0, 9)
    UIPadding69.PaddingRight = UDim.new(0, 9)
    UIPadding69.Parent = TextButton119
    local UIStroke162 = Instance.new("UIStroke")
    UIStroke162.Thickness = 1
    UIStroke162.Transparency = 0.9
    UIStroke162.Color = Color3.fromRGB(246, 247, 255)
    UIStroke162.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke162.Parent = TextButton119
    TextButton119.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton120 = Instance.new("TextButton")
    TextButton120.LayoutOrder = 3
    TextButton120.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton120.Text = "tornado  x"
    TextButton120.AutoButtonColor = false
    TextButton120.Font = Enum.Font.GothamBold
    TextButton120.AutomaticSize = Enum.AutomaticSize.X
    TextButton120.Size = UDim2.fromOffset(0, 22)
    TextButton120.BorderSizePixel = 0
    TextButton120.TextSize = 10
    TextButton120.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton120.Parent = Frame202
    local UICorner340 = Instance.new("UICorner")
    UICorner340.CornerRadius = UDim.new(0, 11)
    UICorner340.Parent = TextButton120
    local UIPadding70 = Instance.new("UIPadding")
    UIPadding70.PaddingTop = UDim.new(0, 0)
    UIPadding70.PaddingBottom = UDim.new(0, 0)
    UIPadding70.PaddingLeft = UDim.new(0, 9)
    UIPadding70.PaddingRight = UDim.new(0, 9)
    UIPadding70.Parent = TextButton120
    local UIStroke163 = Instance.new("UIStroke")
    UIStroke163.Thickness = 1
    UIStroke163.Transparency = 0.9
    UIStroke163.Color = Color3.fromRGB(246, 247, 255)
    UIStroke163.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke163.Parent = TextButton120
    TextButton120.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton121 = Instance.new("TextButton")
    TextButton121.LayoutOrder = 4
    TextButton121.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton121.Text = "vfx  x"
    TextButton121.AutoButtonColor = false
    TextButton121.Font = Enum.Font.GothamBold
    TextButton121.AutomaticSize = Enum.AutomaticSize.X
    TextButton121.Size = UDim2.fromOffset(0, 22)
    TextButton121.BorderSizePixel = 0
    TextButton121.TextSize = 10
    TextButton121.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton121.Parent = Frame202
    local UICorner341 = Instance.new("UICorner")
    UICorner341.CornerRadius = UDim.new(0, 11)
    UICorner341.Parent = TextButton121
    local UIPadding71 = Instance.new("UIPadding")
    UIPadding71.PaddingTop = UDim.new(0, 0)
    UIPadding71.PaddingBottom = UDim.new(0, 0)
    UIPadding71.PaddingLeft = UDim.new(0, 9)
    UIPadding71.PaddingRight = UDim.new(0, 9)
    UIPadding71.Parent = TextButton121
    local UIStroke164 = Instance.new("UIStroke")
    UIStroke164.Thickness = 1
    UIStroke164.Transparency = 0.9
    UIStroke164.Color = Color3.fromRGB(246, 247, 255)
    UIStroke164.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke164.Parent = TextButton121
    TextButton121.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton122 = Instance.new("TextButton")
    TextButton122.LayoutOrder = 5
    TextButton122.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton122.Text = "confetti  x"
    TextButton122.AutoButtonColor = false
    TextButton122.Font = Enum.Font.GothamBold
    TextButton122.AutomaticSize = Enum.AutomaticSize.X
    TextButton122.Size = UDim2.fromOffset(0, 22)
    TextButton122.BorderSizePixel = 0
    TextButton122.TextSize = 10
    TextButton122.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton122.Parent = Frame202
    local UICorner342 = Instance.new("UICorner")
    UICorner342.CornerRadius = UDim.new(0, 11)
    UICorner342.Parent = TextButton122
    local UIPadding72 = Instance.new("UIPadding")
    UIPadding72.PaddingTop = UDim.new(0, 0)
    UIPadding72.PaddingBottom = UDim.new(0, 0)
    UIPadding72.PaddingLeft = UDim.new(0, 9)
    UIPadding72.PaddingRight = UDim.new(0, 9)
    UIPadding72.Parent = TextButton122
    local UIStroke165 = Instance.new("UIStroke")
    UIStroke165.Thickness = 1
    UIStroke165.Transparency = 0.9
    UIStroke165.Color = Color3.fromRGB(246, 247, 255)
    UIStroke165.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke165.Parent = TextButton122
    TextButton122.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton123 = Instance.new("TextButton")
    TextButton123.LayoutOrder = 6
    TextButton123.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton123.Text = "firework  x"
    TextButton123.AutoButtonColor = false
    TextButton123.Font = Enum.Font.GothamBold
    TextButton123.AutomaticSize = Enum.AutomaticSize.X
    TextButton123.Size = UDim2.fromOffset(0, 22)
    TextButton123.BorderSizePixel = 0
    TextButton123.TextSize = 10
    TextButton123.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton123.Parent = Frame202
    local UICorner343 = Instance.new("UICorner")
    UICorner343.CornerRadius = UDim.new(0, 11)
    UICorner343.Parent = TextButton123
    local UIPadding73 = Instance.new("UIPadding")
    UIPadding73.PaddingTop = UDim.new(0, 0)
    UIPadding73.PaddingBottom = UDim.new(0, 0)
    UIPadding73.PaddingLeft = UDim.new(0, 9)
    UIPadding73.PaddingRight = UDim.new(0, 9)
    UIPadding73.Parent = TextButton123
    local UIStroke166 = Instance.new("UIStroke")
    UIStroke166.Thickness = 1
    UIStroke166.Transparency = 0.9
    UIStroke166.Color = Color3.fromRGB(246, 247, 255)
    UIStroke166.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke166.Parent = TextButton123
    TextButton123.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton124 = Instance.new("TextButton")
    TextButton124.LayoutOrder = 7
    TextButton124.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton124.Text = "lightning  x"
    TextButton124.AutoButtonColor = false
    TextButton124.Font = Enum.Font.GothamBold
    TextButton124.AutomaticSize = Enum.AutomaticSize.X
    TextButton124.Size = UDim2.fromOffset(0, 22)
    TextButton124.BorderSizePixel = 0
    TextButton124.TextSize = 10
    TextButton124.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton124.Parent = Frame202
    local UICorner344 = Instance.new("UICorner")
    UICorner344.CornerRadius = UDim.new(0, 11)
    UICorner344.Parent = TextButton124
    local UIPadding74 = Instance.new("UIPadding")
    UIPadding74.PaddingTop = UDim.new(0, 0)
    UIPadding74.PaddingBottom = UDim.new(0, 0)
    UIPadding74.PaddingLeft = UDim.new(0, 9)
    UIPadding74.PaddingRight = UDim.new(0, 9)
    UIPadding74.Parent = TextButton124
    local UIStroke167 = Instance.new("UIStroke")
    UIStroke167.Thickness = 1
    UIStroke167.Transparency = 0.9
    UIStroke167.Color = Color3.fromRGB(246, 247, 255)
    UIStroke167.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke167.Parent = TextButton124
    TextButton124.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton125 = Instance.new("TextButton")
    TextButton125.LayoutOrder = 8
    TextButton125.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton125.Text = "comet  x"
    TextButton125.AutoButtonColor = false
    TextButton125.Font = Enum.Font.GothamBold
    TextButton125.AutomaticSize = Enum.AutomaticSize.X
    TextButton125.Size = UDim2.fromOffset(0, 22)
    TextButton125.BorderSizePixel = 0
    TextButton125.TextSize = 10
    TextButton125.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton125.Parent = Frame202
    local UICorner345 = Instance.new("UICorner")
    UICorner345.CornerRadius = UDim.new(0, 11)
    UICorner345.Parent = TextButton125
    local UIPadding75 = Instance.new("UIPadding")
    UIPadding75.PaddingTop = UDim.new(0, 0)
    UIPadding75.PaddingBottom = UDim.new(0, 0)
    UIPadding75.PaddingLeft = UDim.new(0, 9)
    UIPadding75.PaddingRight = UDim.new(0, 9)
    UIPadding75.Parent = TextButton125
    local UIStroke168 = Instance.new("UIStroke")
    UIStroke168.Thickness = 1
    UIStroke168.Transparency = 0.9
    UIStroke168.Color = Color3.fromRGB(246, 247, 255)
    UIStroke168.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke168.Parent = TextButton125
    TextButton125.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton126 = Instance.new("TextButton")
    TextButton126.LayoutOrder = 9
    TextButton126.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton126.Text = "asteroid  x"
    TextButton126.AutoButtonColor = false
    TextButton126.Font = Enum.Font.GothamBold
    TextButton126.AutomaticSize = Enum.AutomaticSize.X
    TextButton126.Size = UDim2.fromOffset(0, 22)
    TextButton126.BorderSizePixel = 0
    TextButton126.TextSize = 10
    TextButton126.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton126.Parent = Frame202
    local UICorner346 = Instance.new("UICorner")
    UICorner346.CornerRadius = UDim.new(0, 11)
    UICorner346.Parent = TextButton126
    local UIPadding76 = Instance.new("UIPadding")
    UIPadding76.PaddingTop = UDim.new(0, 0)
    UIPadding76.PaddingBottom = UDim.new(0, 0)
    UIPadding76.PaddingLeft = UDim.new(0, 9)
    UIPadding76.PaddingRight = UDim.new(0, 9)
    UIPadding76.Parent = TextButton126
    local UIStroke169 = Instance.new("UIStroke")
    UIStroke169.Thickness = 1
    UIStroke169.Transparency = 0.9
    UIStroke169.Color = Color3.fromRGB(246, 247, 255)
    UIStroke169.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke169.Parent = TextButton126
    TextButton126.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton127 = Instance.new("TextButton")
    TextButton127.LayoutOrder = 10
    TextButton127.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton127.Text = "eclipse  x"
    TextButton127.AutoButtonColor = false
    TextButton127.Font = Enum.Font.GothamBold
    TextButton127.AutomaticSize = Enum.AutomaticSize.X
    TextButton127.Size = UDim2.fromOffset(0, 22)
    TextButton127.BorderSizePixel = 0
    TextButton127.TextSize = 10
    TextButton127.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton127.Parent = Frame202
    local UICorner347 = Instance.new("UICorner")
    UICorner347.CornerRadius = UDim.new(0, 11)
    UICorner347.Parent = TextButton127
    local UIPadding77 = Instance.new("UIPadding")
    UIPadding77.PaddingTop = UDim.new(0, 0)
    UIPadding77.PaddingBottom = UDim.new(0, 0)
    UIPadding77.PaddingLeft = UDim.new(0, 9)
    UIPadding77.PaddingRight = UDim.new(0, 9)
    UIPadding77.Parent = TextButton127
    local UIStroke170 = Instance.new("UIStroke")
    UIStroke170.Thickness = 1
    UIStroke170.Transparency = 0.9
    UIStroke170.Color = Color3.fromRGB(246, 247, 255)
    UIStroke170.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke170.Parent = TextButton127
    TextButton127.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton128 = Instance.new("TextButton")
    TextButton128.LayoutOrder = 11
    TextButton128.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton128.Text = "volcano  x"
    TextButton128.AutoButtonColor = false
    TextButton128.Font = Enum.Font.GothamBold
    TextButton128.AutomaticSize = Enum.AutomaticSize.X
    TextButton128.Size = UDim2.fromOffset(0, 22)
    TextButton128.BorderSizePixel = 0
    TextButton128.TextSize = 10
    TextButton128.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton128.Parent = Frame202
    local UICorner348 = Instance.new("UICorner")
    UICorner348.CornerRadius = UDim.new(0, 11)
    UICorner348.Parent = TextButton128
    local UIPadding78 = Instance.new("UIPadding")
    UIPadding78.PaddingTop = UDim.new(0, 0)
    UIPadding78.PaddingBottom = UDim.new(0, 0)
    UIPadding78.PaddingLeft = UDim.new(0, 9)
    UIPadding78.PaddingRight = UDim.new(0, 9)
    UIPadding78.Parent = TextButton128
    local UIStroke171 = Instance.new("UIStroke")
    UIStroke171.Thickness = 1
    UIStroke171.Transparency = 0.9
    UIStroke171.Color = Color3.fromRGB(246, 247, 255)
    UIStroke171.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke171.Parent = TextButton128
    TextButton128.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton129 = Instance.new("TextButton")
    TextButton129.LayoutOrder = 12
    TextButton129.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton129.Text = "effect  x"
    TextButton129.AutoButtonColor = false
    TextButton129.Font = Enum.Font.GothamBold
    TextButton129.AutomaticSize = Enum.AutomaticSize.X
    TextButton129.Size = UDim2.fromOffset(0, 22)
    TextButton129.BorderSizePixel = 0
    TextButton129.TextSize = 10
    TextButton129.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton129.Parent = Frame202
    local UICorner349 = Instance.new("UICorner")
    UICorner349.CornerRadius = UDim.new(0, 11)
    UICorner349.Parent = TextButton129
    local UIPadding79 = Instance.new("UIPadding")
    UIPadding79.PaddingTop = UDim.new(0, 0)
    UIPadding79.PaddingBottom = UDim.new(0, 0)
    UIPadding79.PaddingLeft = UDim.new(0, 9)
    UIPadding79.PaddingRight = UDim.new(0, 9)
    UIPadding79.Parent = TextButton129
    local UIStroke172 = Instance.new("UIStroke")
    UIStroke172.Thickness = 1
    UIStroke172.Transparency = 0.9
    UIStroke172.Color = Color3.fromRGB(246, 247, 255)
    UIStroke172.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke172.Parent = TextButton129
    TextButton129.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
end)
local TextButton44 = Instance.new("TextButton")
TextButton44.LayoutOrder = 5
TextButton44.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton44.Text = "storm  x"
TextButton44.AutoButtonColor = false
TextButton44.Font = Enum.Font.GothamBold
TextButton44.AutomaticSize = Enum.AutomaticSize.X
TextButton44.Size = UDim2.fromOffset(0, 22)
TextButton44.BorderSizePixel = 0
TextButton44.TextSize = 10
TextButton44.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton44.Parent = Frame202
local UICorner196 = Instance.new("UICorner")
UICorner196.CornerRadius = UDim.new(0, 11)
UICorner196.Parent = TextButton44
local UIPadding13 = Instance.new("UIPadding")
UIPadding13.PaddingTop = UDim.new(0, 0)
UIPadding13.PaddingBottom = UDim.new(0, 0)
UIPadding13.PaddingLeft = UDim.new(0, 9)
UIPadding13.PaddingRight = UDim.new(0, 9)
UIPadding13.Parent = TextButton44
local UIStroke72 = Instance.new("UIStroke")
UIStroke72.Thickness = 1
UIStroke72.Transparency = 0.9
UIStroke72.Color = Color3.fromRGB(246, 247, 255)
UIStroke72.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke72.Parent = TextButton44
TextButton44.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton118:Destroy()
    TextButton119:Destroy()
    TextButton120:Destroy()
    TextButton121:Destroy()
    TextButton122:Destroy()
    TextButton123:Destroy()
    TextButton124:Destroy()
    TextButton125:Destroy()
    TextButton126:Destroy()
    TextButton127:Destroy()
    TextButton128:Destroy()
    TextButton129:Destroy()
    local TextButton130 = Instance.new("TextButton")
    TextButton130.LayoutOrder = 1
    TextButton130.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton130.Text = "admin  x"
    TextButton130.AutoButtonColor = false
    TextButton130.Font = Enum.Font.GothamBold
    TextButton130.AutomaticSize = Enum.AutomaticSize.X
    TextButton130.Size = UDim2.fromOffset(0, 22)
    TextButton130.BorderSizePixel = 0
    TextButton130.TextSize = 10
    TextButton130.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton130.Parent = Frame202
    local UICorner350 = Instance.new("UICorner")
    UICorner350.CornerRadius = UDim.new(0, 11)
    UICorner350.Parent = TextButton130
    local UIPadding80 = Instance.new("UIPadding")
    UIPadding80.PaddingTop = UDim.new(0, 0)
    UIPadding80.PaddingBottom = UDim.new(0, 0)
    UIPadding80.PaddingLeft = UDim.new(0, 9)
    UIPadding80.PaddingRight = UDim.new(0, 9)
    UIPadding80.Parent = TextButton130
    local UIStroke173 = Instance.new("UIStroke")
    UIStroke173.Thickness = 1
    UIStroke173.Transparency = 0.9
    UIStroke173.Color = Color3.fromRGB(246, 247, 255)
    UIStroke173.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke173.Parent = TextButton130
    TextButton130.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton131 = Instance.new("TextButton")
    TextButton131.LayoutOrder = 2
    TextButton131.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton131.Text = "meteor  x"
    TextButton131.AutoButtonColor = false
    TextButton131.Font = Enum.Font.GothamBold
    TextButton131.AutomaticSize = Enum.AutomaticSize.X
    TextButton131.Size = UDim2.fromOffset(0, 22)
    TextButton131.BorderSizePixel = 0
    TextButton131.TextSize = 10
    TextButton131.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton131.Parent = Frame202
    local UICorner351 = Instance.new("UICorner")
    UICorner351.CornerRadius = UDim.new(0, 11)
    UICorner351.Parent = TextButton131
    local UIPadding81 = Instance.new("UIPadding")
    UIPadding81.PaddingTop = UDim.new(0, 0)
    UIPadding81.PaddingBottom = UDim.new(0, 0)
    UIPadding81.PaddingLeft = UDim.new(0, 9)
    UIPadding81.PaddingRight = UDim.new(0, 9)
    UIPadding81.Parent = TextButton131
    local UIStroke174 = Instance.new("UIStroke")
    UIStroke174.Thickness = 1
    UIStroke174.Transparency = 0.9
    UIStroke174.Color = Color3.fromRGB(246, 247, 255)
    UIStroke174.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke174.Parent = TextButton131
    TextButton131.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton132 = Instance.new("TextButton")
    TextButton132.LayoutOrder = 3
    TextButton132.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton132.Text = "tornado  x"
    TextButton132.AutoButtonColor = false
    TextButton132.Font = Enum.Font.GothamBold
    TextButton132.AutomaticSize = Enum.AutomaticSize.X
    TextButton132.Size = UDim2.fromOffset(0, 22)
    TextButton132.BorderSizePixel = 0
    TextButton132.TextSize = 10
    TextButton132.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton132.Parent = Frame202
    local UICorner352 = Instance.new("UICorner")
    UICorner352.CornerRadius = UDim.new(0, 11)
    UICorner352.Parent = TextButton132
    local UIPadding82 = Instance.new("UIPadding")
    UIPadding82.PaddingTop = UDim.new(0, 0)
    UIPadding82.PaddingBottom = UDim.new(0, 0)
    UIPadding82.PaddingLeft = UDim.new(0, 9)
    UIPadding82.PaddingRight = UDim.new(0, 9)
    UIPadding82.Parent = TextButton132
    local UIStroke175 = Instance.new("UIStroke")
    UIStroke175.Thickness = 1
    UIStroke175.Transparency = 0.9
    UIStroke175.Color = Color3.fromRGB(246, 247, 255)
    UIStroke175.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke175.Parent = TextButton132
    TextButton132.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton133 = Instance.new("TextButton")
    TextButton133.LayoutOrder = 4
    TextButton133.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton133.Text = "vfx  x"
    TextButton133.AutoButtonColor = false
    TextButton133.Font = Enum.Font.GothamBold
    TextButton133.AutomaticSize = Enum.AutomaticSize.X
    TextButton133.Size = UDim2.fromOffset(0, 22)
    TextButton133.BorderSizePixel = 0
    TextButton133.TextSize = 10
    TextButton133.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton133.Parent = Frame202
    local UICorner353 = Instance.new("UICorner")
    UICorner353.CornerRadius = UDim.new(0, 11)
    UICorner353.Parent = TextButton133
    local UIPadding83 = Instance.new("UIPadding")
    UIPadding83.PaddingTop = UDim.new(0, 0)
    UIPadding83.PaddingBottom = UDim.new(0, 0)
    UIPadding83.PaddingLeft = UDim.new(0, 9)
    UIPadding83.PaddingRight = UDim.new(0, 9)
    UIPadding83.Parent = TextButton133
    local UIStroke176 = Instance.new("UIStroke")
    UIStroke176.Thickness = 1
    UIStroke176.Transparency = 0.9
    UIStroke176.Color = Color3.fromRGB(246, 247, 255)
    UIStroke176.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke176.Parent = TextButton133
    TextButton133.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton134 = Instance.new("TextButton")
    TextButton134.LayoutOrder = 5
    TextButton134.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton134.Text = "firework  x"
    TextButton134.AutoButtonColor = false
    TextButton134.Font = Enum.Font.GothamBold
    TextButton134.AutomaticSize = Enum.AutomaticSize.X
    TextButton134.Size = UDim2.fromOffset(0, 22)
    TextButton134.BorderSizePixel = 0
    TextButton134.TextSize = 10
    TextButton134.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton134.Parent = Frame202
    local UICorner354 = Instance.new("UICorner")
    UICorner354.CornerRadius = UDim.new(0, 11)
    UICorner354.Parent = TextButton134
    local UIPadding84 = Instance.new("UIPadding")
    UIPadding84.PaddingTop = UDim.new(0, 0)
    UIPadding84.PaddingBottom = UDim.new(0, 0)
    UIPadding84.PaddingLeft = UDim.new(0, 9)
    UIPadding84.PaddingRight = UDim.new(0, 9)
    UIPadding84.Parent = TextButton134
    local UIStroke177 = Instance.new("UIStroke")
    UIStroke177.Thickness = 1
    UIStroke177.Transparency = 0.9
    UIStroke177.Color = Color3.fromRGB(246, 247, 255)
    UIStroke177.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke177.Parent = TextButton134
    TextButton134.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton135 = Instance.new("TextButton")
    TextButton135.LayoutOrder = 6
    TextButton135.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton135.Text = "lightning  x"
    TextButton135.AutoButtonColor = false
    TextButton135.Font = Enum.Font.GothamBold
    TextButton135.AutomaticSize = Enum.AutomaticSize.X
    TextButton135.Size = UDim2.fromOffset(0, 22)
    TextButton135.BorderSizePixel = 0
    TextButton135.TextSize = 10
    TextButton135.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton135.Parent = Frame202
    local UICorner355 = Instance.new("UICorner")
    UICorner355.CornerRadius = UDim.new(0, 11)
    UICorner355.Parent = TextButton135
    local UIPadding85 = Instance.new("UIPadding")
    UIPadding85.PaddingTop = UDim.new(0, 0)
    UIPadding85.PaddingBottom = UDim.new(0, 0)
    UIPadding85.PaddingLeft = UDim.new(0, 9)
    UIPadding85.PaddingRight = UDim.new(0, 9)
    UIPadding85.Parent = TextButton135
    local UIStroke178 = Instance.new("UIStroke")
    UIStroke178.Thickness = 1
    UIStroke178.Transparency = 0.9
    UIStroke178.Color = Color3.fromRGB(246, 247, 255)
    UIStroke178.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke178.Parent = TextButton135
    TextButton135.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton136 = Instance.new("TextButton")
    TextButton136.LayoutOrder = 7
    TextButton136.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton136.Text = "comet  x"
    TextButton136.AutoButtonColor = false
    TextButton136.Font = Enum.Font.GothamBold
    TextButton136.AutomaticSize = Enum.AutomaticSize.X
    TextButton136.Size = UDim2.fromOffset(0, 22)
    TextButton136.BorderSizePixel = 0
    TextButton136.TextSize = 10
    TextButton136.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton136.Parent = Frame202
    local UICorner356 = Instance.new("UICorner")
    UICorner356.CornerRadius = UDim.new(0, 11)
    UICorner356.Parent = TextButton136
    local UIPadding86 = Instance.new("UIPadding")
    UIPadding86.PaddingTop = UDim.new(0, 0)
    UIPadding86.PaddingBottom = UDim.new(0, 0)
    UIPadding86.PaddingLeft = UDim.new(0, 9)
    UIPadding86.PaddingRight = UDim.new(0, 9)
    UIPadding86.Parent = TextButton136
    local UIStroke179 = Instance.new("UIStroke")
    UIStroke179.Thickness = 1
    UIStroke179.Transparency = 0.9
    UIStroke179.Color = Color3.fromRGB(246, 247, 255)
    UIStroke179.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke179.Parent = TextButton136
    TextButton136.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton137 = Instance.new("TextButton")
    TextButton137.LayoutOrder = 8
    TextButton137.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton137.Text = "asteroid  x"
    TextButton137.AutoButtonColor = false
    TextButton137.Font = Enum.Font.GothamBold
    TextButton137.AutomaticSize = Enum.AutomaticSize.X
    TextButton137.Size = UDim2.fromOffset(0, 22)
    TextButton137.BorderSizePixel = 0
    TextButton137.TextSize = 10
    TextButton137.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton137.Parent = Frame202
    local UICorner357 = Instance.new("UICorner")
    UICorner357.CornerRadius = UDim.new(0, 11)
    UICorner357.Parent = TextButton137
    local UIPadding87 = Instance.new("UIPadding")
    UIPadding87.PaddingTop = UDim.new(0, 0)
    UIPadding87.PaddingBottom = UDim.new(0, 0)
    UIPadding87.PaddingLeft = UDim.new(0, 9)
    UIPadding87.PaddingRight = UDim.new(0, 9)
    UIPadding87.Parent = TextButton137
    local UIStroke180 = Instance.new("UIStroke")
    UIStroke180.Thickness = 1
    UIStroke180.Transparency = 0.9
    UIStroke180.Color = Color3.fromRGB(246, 247, 255)
    UIStroke180.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke180.Parent = TextButton137
    TextButton137.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton138 = Instance.new("TextButton")
    TextButton138.LayoutOrder = 9
    TextButton138.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton138.Text = "eclipse  x"
    TextButton138.AutoButtonColor = false
    TextButton138.Font = Enum.Font.GothamBold
    TextButton138.AutomaticSize = Enum.AutomaticSize.X
    TextButton138.Size = UDim2.fromOffset(0, 22)
    TextButton138.BorderSizePixel = 0
    TextButton138.TextSize = 10
    TextButton138.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton138.Parent = Frame202
    local UICorner358 = Instance.new("UICorner")
    UICorner358.CornerRadius = UDim.new(0, 11)
    UICorner358.Parent = TextButton138
    local UIPadding88 = Instance.new("UIPadding")
    UIPadding88.PaddingTop = UDim.new(0, 0)
    UIPadding88.PaddingBottom = UDim.new(0, 0)
    UIPadding88.PaddingLeft = UDim.new(0, 9)
    UIPadding88.PaddingRight = UDim.new(0, 9)
    UIPadding88.Parent = TextButton138
    local UIStroke181 = Instance.new("UIStroke")
    UIStroke181.Thickness = 1
    UIStroke181.Transparency = 0.9
    UIStroke181.Color = Color3.fromRGB(246, 247, 255)
    UIStroke181.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke181.Parent = TextButton138
    TextButton138.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton139 = Instance.new("TextButton")
    TextButton139.LayoutOrder = 10
    TextButton139.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton139.Text = "volcano  x"
    TextButton139.AutoButtonColor = false
    TextButton139.Font = Enum.Font.GothamBold
    TextButton139.AutomaticSize = Enum.AutomaticSize.X
    TextButton139.Size = UDim2.fromOffset(0, 22)
    TextButton139.BorderSizePixel = 0
    TextButton139.TextSize = 10
    TextButton139.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton139.Parent = Frame202
    local UICorner359 = Instance.new("UICorner")
    UICorner359.CornerRadius = UDim.new(0, 11)
    UICorner359.Parent = TextButton139
    local UIPadding89 = Instance.new("UIPadding")
    UIPadding89.PaddingTop = UDim.new(0, 0)
    UIPadding89.PaddingBottom = UDim.new(0, 0)
    UIPadding89.PaddingLeft = UDim.new(0, 9)
    UIPadding89.PaddingRight = UDim.new(0, 9)
    UIPadding89.Parent = TextButton139
    local UIStroke182 = Instance.new("UIStroke")
    UIStroke182.Thickness = 1
    UIStroke182.Transparency = 0.9
    UIStroke182.Color = Color3.fromRGB(246, 247, 255)
    UIStroke182.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke182.Parent = TextButton139
    TextButton139.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton140 = Instance.new("TextButton")
    TextButton140.LayoutOrder = 11
    TextButton140.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton140.Text = "effect  x"
    TextButton140.AutoButtonColor = false
    TextButton140.Font = Enum.Font.GothamBold
    TextButton140.AutomaticSize = Enum.AutomaticSize.X
    TextButton140.Size = UDim2.fromOffset(0, 22)
    TextButton140.BorderSizePixel = 0
    TextButton140.TextSize = 10
    TextButton140.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton140.Parent = Frame202
    local UICorner360 = Instance.new("UICorner")
    UICorner360.CornerRadius = UDim.new(0, 11)
    UICorner360.Parent = TextButton140
    local UIPadding90 = Instance.new("UIPadding")
    UIPadding90.PaddingTop = UDim.new(0, 0)
    UIPadding90.PaddingBottom = UDim.new(0, 0)
    UIPadding90.PaddingLeft = UDim.new(0, 9)
    UIPadding90.PaddingRight = UDim.new(0, 9)
    UIPadding90.Parent = TextButton140
    local UIStroke183 = Instance.new("UIStroke")
    UIStroke183.Thickness = 1
    UIStroke183.Transparency = 0.9
    UIStroke183.Color = Color3.fromRGB(246, 247, 255)
    UIStroke183.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke183.Parent = TextButton140
    TextButton140.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
end)
local TextButton45 = Instance.new("TextButton")
TextButton45.LayoutOrder = 6
TextButton45.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton45.Text = "tornado  x"
TextButton45.AutoButtonColor = false
TextButton45.Font = Enum.Font.GothamBold
TextButton45.AutomaticSize = Enum.AutomaticSize.X
TextButton45.Size = UDim2.fromOffset(0, 22)
TextButton45.BorderSizePixel = 0
TextButton45.TextSize = 10
TextButton45.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton45.Parent = Frame202
local UICorner197 = Instance.new("UICorner")
UICorner197.CornerRadius = UDim.new(0, 11)
UICorner197.Parent = TextButton45
local UIPadding14 = Instance.new("UIPadding")
UIPadding14.PaddingTop = UDim.new(0, 0)
UIPadding14.PaddingBottom = UDim.new(0, 0)
UIPadding14.PaddingLeft = UDim.new(0, 9)
UIPadding14.PaddingRight = UDim.new(0, 9)
UIPadding14.Parent = TextButton45
local UIStroke73 = Instance.new("UIStroke")
UIStroke73.Thickness = 1
UIStroke73.Transparency = 0.9
UIStroke73.Color = Color3.fromRGB(246, 247, 255)
UIStroke73.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke73.Parent = TextButton45
TextButton45.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton130:Destroy()
    TextButton131:Destroy()
    TextButton132:Destroy()
    TextButton133:Destroy()
    TextButton134:Destroy()
    TextButton135:Destroy()
    TextButton136:Destroy()
    TextButton137:Destroy()
    TextButton138:Destroy()
    TextButton139:Destroy()
    TextButton140:Destroy()
    local TextButton141 = Instance.new("TextButton")
    TextButton141.LayoutOrder = 1
    TextButton141.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton141.Text = "admin  x"
    TextButton141.AutoButtonColor = false
    TextButton141.Font = Enum.Font.GothamBold
    TextButton141.AutomaticSize = Enum.AutomaticSize.X
    TextButton141.Size = UDim2.fromOffset(0, 22)
    TextButton141.BorderSizePixel = 0
    TextButton141.TextSize = 10
    TextButton141.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton141.Parent = Frame202
    local UICorner361 = Instance.new("UICorner")
    UICorner361.CornerRadius = UDim.new(0, 11)
    UICorner361.Parent = TextButton141
    local UIPadding91 = Instance.new("UIPadding")
    UIPadding91.PaddingTop = UDim.new(0, 0)
    UIPadding91.PaddingBottom = UDim.new(0, 0)
    UIPadding91.PaddingLeft = UDim.new(0, 9)
    UIPadding91.PaddingRight = UDim.new(0, 9)
    UIPadding91.Parent = TextButton141
    local UIStroke184 = Instance.new("UIStroke")
    UIStroke184.Thickness = 1
    UIStroke184.Transparency = 0.9
    UIStroke184.Color = Color3.fromRGB(246, 247, 255)
    UIStroke184.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke184.Parent = TextButton141
    TextButton141.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton142 = Instance.new("TextButton")
    TextButton142.LayoutOrder = 2
    TextButton142.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton142.Text = "meteor  x"
    TextButton142.AutoButtonColor = false
    TextButton142.Font = Enum.Font.GothamBold
    TextButton142.AutomaticSize = Enum.AutomaticSize.X
    TextButton142.Size = UDim2.fromOffset(0, 22)
    TextButton142.BorderSizePixel = 0
    TextButton142.TextSize = 10
    TextButton142.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton142.Parent = Frame202
    local UICorner362 = Instance.new("UICorner")
    UICorner362.CornerRadius = UDim.new(0, 11)
    UICorner362.Parent = TextButton142
    local UIPadding92 = Instance.new("UIPadding")
    UIPadding92.PaddingTop = UDim.new(0, 0)
    UIPadding92.PaddingBottom = UDim.new(0, 0)
    UIPadding92.PaddingLeft = UDim.new(0, 9)
    UIPadding92.PaddingRight = UDim.new(0, 9)
    UIPadding92.Parent = TextButton142
    local UIStroke185 = Instance.new("UIStroke")
    UIStroke185.Thickness = 1
    UIStroke185.Transparency = 0.9
    UIStroke185.Color = Color3.fromRGB(246, 247, 255)
    UIStroke185.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke185.Parent = TextButton142
    TextButton142.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton143 = Instance.new("TextButton")
    TextButton143.LayoutOrder = 3
    TextButton143.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton143.Text = "tornado  x"
    TextButton143.AutoButtonColor = false
    TextButton143.Font = Enum.Font.GothamBold
    TextButton143.AutomaticSize = Enum.AutomaticSize.X
    TextButton143.Size = UDim2.fromOffset(0, 22)
    TextButton143.BorderSizePixel = 0
    TextButton143.TextSize = 10
    TextButton143.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton143.Parent = Frame202
    local UICorner363 = Instance.new("UICorner")
    UICorner363.CornerRadius = UDim.new(0, 11)
    UICorner363.Parent = TextButton143
    local UIPadding93 = Instance.new("UIPadding")
    UIPadding93.PaddingTop = UDim.new(0, 0)
    UIPadding93.PaddingBottom = UDim.new(0, 0)
    UIPadding93.PaddingLeft = UDim.new(0, 9)
    UIPadding93.PaddingRight = UDim.new(0, 9)
    UIPadding93.Parent = TextButton143
    local UIStroke186 = Instance.new("UIStroke")
    UIStroke186.Thickness = 1
    UIStroke186.Transparency = 0.9
    UIStroke186.Color = Color3.fromRGB(246, 247, 255)
    UIStroke186.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke186.Parent = TextButton143
    TextButton143.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton144 = Instance.new("TextButton")
    TextButton144.LayoutOrder = 4
    TextButton144.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton144.Text = "vfx  x"
    TextButton144.AutoButtonColor = false
    TextButton144.Font = Enum.Font.GothamBold
    TextButton144.AutomaticSize = Enum.AutomaticSize.X
    TextButton144.Size = UDim2.fromOffset(0, 22)
    TextButton144.BorderSizePixel = 0
    TextButton144.TextSize = 10
    TextButton144.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton144.Parent = Frame202
    local UICorner364 = Instance.new("UICorner")
    UICorner364.CornerRadius = UDim.new(0, 11)
    UICorner364.Parent = TextButton144
    local UIPadding94 = Instance.new("UIPadding")
    UIPadding94.PaddingTop = UDim.new(0, 0)
    UIPadding94.PaddingBottom = UDim.new(0, 0)
    UIPadding94.PaddingLeft = UDim.new(0, 9)
    UIPadding94.PaddingRight = UDim.new(0, 9)
    UIPadding94.Parent = TextButton144
    local UIStroke187 = Instance.new("UIStroke")
    UIStroke187.Thickness = 1
    UIStroke187.Transparency = 0.9
    UIStroke187.Color = Color3.fromRGB(246, 247, 255)
    UIStroke187.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke187.Parent = TextButton144
    TextButton144.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton145 = Instance.new("TextButton")
    TextButton145.LayoutOrder = 5
    TextButton145.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton145.Text = "firework  x"
    TextButton145.AutoButtonColor = false
    TextButton145.Font = Enum.Font.GothamBold
    TextButton145.AutomaticSize = Enum.AutomaticSize.X
    TextButton145.Size = UDim2.fromOffset(0, 22)
    TextButton145.BorderSizePixel = 0
    TextButton145.TextSize = 10
    TextButton145.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton145.Parent = Frame202
    local UICorner365 = Instance.new("UICorner")
    UICorner365.CornerRadius = UDim.new(0, 11)
    UICorner365.Parent = TextButton145
    local UIPadding95 = Instance.new("UIPadding")
    UIPadding95.PaddingTop = UDim.new(0, 0)
    UIPadding95.PaddingBottom = UDim.new(0, 0)
    UIPadding95.PaddingLeft = UDim.new(0, 9)
    UIPadding95.PaddingRight = UDim.new(0, 9)
    UIPadding95.Parent = TextButton145
    local UIStroke188 = Instance.new("UIStroke")
    UIStroke188.Thickness = 1
    UIStroke188.Transparency = 0.9
    UIStroke188.Color = Color3.fromRGB(246, 247, 255)
    UIStroke188.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke188.Parent = TextButton145
    TextButton145.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton146 = Instance.new("TextButton")
    TextButton146.LayoutOrder = 6
    TextButton146.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton146.Text = "comet  x"
    TextButton146.AutoButtonColor = false
    TextButton146.Font = Enum.Font.GothamBold
    TextButton146.AutomaticSize = Enum.AutomaticSize.X
    TextButton146.Size = UDim2.fromOffset(0, 22)
    TextButton146.BorderSizePixel = 0
    TextButton146.TextSize = 10
    TextButton146.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton146.Parent = Frame202
    local UICorner366 = Instance.new("UICorner")
    UICorner366.CornerRadius = UDim.new(0, 11)
    UICorner366.Parent = TextButton146
    local UIPadding96 = Instance.new("UIPadding")
    UIPadding96.PaddingTop = UDim.new(0, 0)
    UIPadding96.PaddingBottom = UDim.new(0, 0)
    UIPadding96.PaddingLeft = UDim.new(0, 9)
    UIPadding96.PaddingRight = UDim.new(0, 9)
    UIPadding96.Parent = TextButton146
    local UIStroke189 = Instance.new("UIStroke")
    UIStroke189.Thickness = 1
    UIStroke189.Transparency = 0.9
    UIStroke189.Color = Color3.fromRGB(246, 247, 255)
    UIStroke189.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke189.Parent = TextButton146
    TextButton146.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton147 = Instance.new("TextButton")
    TextButton147.LayoutOrder = 7
    TextButton147.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton147.Text = "asteroid  x"
    TextButton147.AutoButtonColor = false
    TextButton147.Font = Enum.Font.GothamBold
    TextButton147.AutomaticSize = Enum.AutomaticSize.X
    TextButton147.Size = UDim2.fromOffset(0, 22)
    TextButton147.BorderSizePixel = 0
    TextButton147.TextSize = 10
    TextButton147.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton147.Parent = Frame202
    local UICorner367 = Instance.new("UICorner")
    UICorner367.CornerRadius = UDim.new(0, 11)
    UICorner367.Parent = TextButton147
    local UIPadding97 = Instance.new("UIPadding")
    UIPadding97.PaddingTop = UDim.new(0, 0)
    UIPadding97.PaddingBottom = UDim.new(0, 0)
    UIPadding97.PaddingLeft = UDim.new(0, 9)
    UIPadding97.PaddingRight = UDim.new(0, 9)
    UIPadding97.Parent = TextButton147
    local UIStroke190 = Instance.new("UIStroke")
    UIStroke190.Thickness = 1
    UIStroke190.Transparency = 0.9
    UIStroke190.Color = Color3.fromRGB(246, 247, 255)
    UIStroke190.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke190.Parent = TextButton147
    TextButton147.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton148 = Instance.new("TextButton")
    TextButton148.LayoutOrder = 8
    TextButton148.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton148.Text = "eclipse  x"
    TextButton148.AutoButtonColor = false
    TextButton148.Font = Enum.Font.GothamBold
    TextButton148.AutomaticSize = Enum.AutomaticSize.X
    TextButton148.Size = UDim2.fromOffset(0, 22)
    TextButton148.BorderSizePixel = 0
    TextButton148.TextSize = 10
    TextButton148.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton148.Parent = Frame202
    local UICorner368 = Instance.new("UICorner")
    UICorner368.CornerRadius = UDim.new(0, 11)
    UICorner368.Parent = TextButton148
    local UIPadding98 = Instance.new("UIPadding")
    UIPadding98.PaddingTop = UDim.new(0, 0)
    UIPadding98.PaddingBottom = UDim.new(0, 0)
    UIPadding98.PaddingLeft = UDim.new(0, 9)
    UIPadding98.PaddingRight = UDim.new(0, 9)
    UIPadding98.Parent = TextButton148
    local UIStroke191 = Instance.new("UIStroke")
    UIStroke191.Thickness = 1
    UIStroke191.Transparency = 0.9
    UIStroke191.Color = Color3.fromRGB(246, 247, 255)
    UIStroke191.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke191.Parent = TextButton148
    TextButton148.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton149 = Instance.new("TextButton")
    TextButton149.LayoutOrder = 9
    TextButton149.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton149.Text = "volcano  x"
    TextButton149.AutoButtonColor = false
    TextButton149.Font = Enum.Font.GothamBold
    TextButton149.AutomaticSize = Enum.AutomaticSize.X
    TextButton149.Size = UDim2.fromOffset(0, 22)
    TextButton149.BorderSizePixel = 0
    TextButton149.TextSize = 10
    TextButton149.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton149.Parent = Frame202
    local UICorner369 = Instance.new("UICorner")
    UICorner369.CornerRadius = UDim.new(0, 11)
    UICorner369.Parent = TextButton149
    local UIPadding99 = Instance.new("UIPadding")
    UIPadding99.PaddingTop = UDim.new(0, 0)
    UIPadding99.PaddingBottom = UDim.new(0, 0)
    UIPadding99.PaddingLeft = UDim.new(0, 9)
    UIPadding99.PaddingRight = UDim.new(0, 9)
    UIPadding99.Parent = TextButton149
    local UIStroke192 = Instance.new("UIStroke")
    UIStroke192.Thickness = 1
    UIStroke192.Transparency = 0.9
    UIStroke192.Color = Color3.fromRGB(246, 247, 255)
    UIStroke192.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke192.Parent = TextButton149
    TextButton149.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton150 = Instance.new("TextButton")
    TextButton150.LayoutOrder = 10
    TextButton150.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton150.Text = "effect  x"
    TextButton150.AutoButtonColor = false
    TextButton150.Font = Enum.Font.GothamBold
    TextButton150.AutomaticSize = Enum.AutomaticSize.X
    TextButton150.Size = UDim2.fromOffset(0, 22)
    TextButton150.BorderSizePixel = 0
    TextButton150.TextSize = 10
    TextButton150.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton150.Parent = Frame202
    local UICorner370 = Instance.new("UICorner")
    UICorner370.CornerRadius = UDim.new(0, 11)
    UICorner370.Parent = TextButton150
    local UIPadding100 = Instance.new("UIPadding")
    UIPadding100.PaddingTop = UDim.new(0, 0)
    UIPadding100.PaddingBottom = UDim.new(0, 0)
    UIPadding100.PaddingLeft = UDim.new(0, 9)
    UIPadding100.PaddingRight = UDim.new(0, 9)
    UIPadding100.Parent = TextButton150
    local UIStroke193 = Instance.new("UIStroke")
    UIStroke193.Thickness = 1
    UIStroke193.Transparency = 0.9
    UIStroke193.Color = Color3.fromRGB(246, 247, 255)
    UIStroke193.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke193.Parent = TextButton150
    TextButton150.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
end)
local TextButton46 = Instance.new("TextButton")
TextButton46.LayoutOrder = 7
TextButton46.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton46.Text = "blizzard  x"
TextButton46.AutoButtonColor = false
TextButton46.Font = Enum.Font.GothamBold
TextButton46.AutomaticSize = Enum.AutomaticSize.X
TextButton46.Size = UDim2.fromOffset(0, 22)
TextButton46.BorderSizePixel = 0
TextButton46.TextSize = 10
TextButton46.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton46.Parent = Frame202
local UICorner198 = Instance.new("UICorner")
UICorner198.CornerRadius = UDim.new(0, 11)
UICorner198.Parent = TextButton46
local UIPadding15 = Instance.new("UIPadding")
UIPadding15.PaddingTop = UDim.new(0, 0)
UIPadding15.PaddingBottom = UDim.new(0, 0)
UIPadding15.PaddingLeft = UDim.new(0, 9)
UIPadding15.PaddingRight = UDim.new(0, 9)
UIPadding15.Parent = TextButton46
local UIStroke74 = Instance.new("UIStroke")
UIStroke74.Thickness = 1
UIStroke74.Transparency = 0.9
UIStroke74.Color = Color3.fromRGB(246, 247, 255)
UIStroke74.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke74.Parent = TextButton46
TextButton46.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton141:Destroy()
    TextButton142:Destroy()
    TextButton143:Destroy()
    TextButton144:Destroy()
    TextButton145:Destroy()
    TextButton146:Destroy()
    TextButton147:Destroy()
    TextButton148:Destroy()
    TextButton149:Destroy()
    TextButton150:Destroy()
    local TextButton151 = Instance.new("TextButton")
    TextButton151.LayoutOrder = 1
    TextButton151.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton151.Text = "admin  x"
    TextButton151.AutoButtonColor = false
    TextButton151.Font = Enum.Font.GothamBold
    TextButton151.AutomaticSize = Enum.AutomaticSize.X
    TextButton151.Size = UDim2.fromOffset(0, 22)
    TextButton151.BorderSizePixel = 0
    TextButton151.TextSize = 10
    TextButton151.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton151.Parent = Frame202
    local UICorner371 = Instance.new("UICorner")
    UICorner371.CornerRadius = UDim.new(0, 11)
    UICorner371.Parent = TextButton151
    local UIPadding101 = Instance.new("UIPadding")
    UIPadding101.PaddingTop = UDim.new(0, 0)
    UIPadding101.PaddingBottom = UDim.new(0, 0)
    UIPadding101.PaddingLeft = UDim.new(0, 9)
    UIPadding101.PaddingRight = UDim.new(0, 9)
    UIPadding101.Parent = TextButton151
    local UIStroke194 = Instance.new("UIStroke")
    UIStroke194.Thickness = 1
    UIStroke194.Transparency = 0.9
    UIStroke194.Color = Color3.fromRGB(246, 247, 255)
    UIStroke194.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke194.Parent = TextButton151
    TextButton151.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton152 = Instance.new("TextButton")
    TextButton152.LayoutOrder = 2
    TextButton152.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton152.Text = "meteor  x"
    TextButton152.AutoButtonColor = false
    TextButton152.Font = Enum.Font.GothamBold
    TextButton152.AutomaticSize = Enum.AutomaticSize.X
    TextButton152.Size = UDim2.fromOffset(0, 22)
    TextButton152.BorderSizePixel = 0
    TextButton152.TextSize = 10
    TextButton152.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton152.Parent = Frame202
    local UICorner372 = Instance.new("UICorner")
    UICorner372.CornerRadius = UDim.new(0, 11)
    UICorner372.Parent = TextButton152
    local UIPadding102 = Instance.new("UIPadding")
    UIPadding102.PaddingTop = UDim.new(0, 0)
    UIPadding102.PaddingBottom = UDim.new(0, 0)
    UIPadding102.PaddingLeft = UDim.new(0, 9)
    UIPadding102.PaddingRight = UDim.new(0, 9)
    UIPadding102.Parent = TextButton152
    local UIStroke195 = Instance.new("UIStroke")
    UIStroke195.Thickness = 1
    UIStroke195.Transparency = 0.9
    UIStroke195.Color = Color3.fromRGB(246, 247, 255)
    UIStroke195.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke195.Parent = TextButton152
    TextButton152.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton153 = Instance.new("TextButton")
    TextButton153.LayoutOrder = 3
    TextButton153.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton153.Text = "tornado  x"
    TextButton153.AutoButtonColor = false
    TextButton153.Font = Enum.Font.GothamBold
    TextButton153.AutomaticSize = Enum.AutomaticSize.X
    TextButton153.Size = UDim2.fromOffset(0, 22)
    TextButton153.BorderSizePixel = 0
    TextButton153.TextSize = 10
    TextButton153.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton153.Parent = Frame202
    local UICorner373 = Instance.new("UICorner")
    UICorner373.CornerRadius = UDim.new(0, 11)
    UICorner373.Parent = TextButton153
    local UIPadding103 = Instance.new("UIPadding")
    UIPadding103.PaddingTop = UDim.new(0, 0)
    UIPadding103.PaddingBottom = UDim.new(0, 0)
    UIPadding103.PaddingLeft = UDim.new(0, 9)
    UIPadding103.PaddingRight = UDim.new(0, 9)
    UIPadding103.Parent = TextButton153
    local UIStroke196 = Instance.new("UIStroke")
    UIStroke196.Thickness = 1
    UIStroke196.Transparency = 0.9
    UIStroke196.Color = Color3.fromRGB(246, 247, 255)
    UIStroke196.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke196.Parent = TextButton153
    TextButton153.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton154 = Instance.new("TextButton")
    TextButton154.LayoutOrder = 4
    TextButton154.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton154.Text = "vfx  x"
    TextButton154.AutoButtonColor = false
    TextButton154.Font = Enum.Font.GothamBold
    TextButton154.AutomaticSize = Enum.AutomaticSize.X
    TextButton154.Size = UDim2.fromOffset(0, 22)
    TextButton154.BorderSizePixel = 0
    TextButton154.TextSize = 10
    TextButton154.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton154.Parent = Frame202
    local UICorner374 = Instance.new("UICorner")
    UICorner374.CornerRadius = UDim.new(0, 11)
    UICorner374.Parent = TextButton154
    local UIPadding104 = Instance.new("UIPadding")
    UIPadding104.PaddingTop = UDim.new(0, 0)
    UIPadding104.PaddingBottom = UDim.new(0, 0)
    UIPadding104.PaddingLeft = UDim.new(0, 9)
    UIPadding104.PaddingRight = UDim.new(0, 9)
    UIPadding104.Parent = TextButton154
    local UIStroke197 = Instance.new("UIStroke")
    UIStroke197.Thickness = 1
    UIStroke197.Transparency = 0.9
    UIStroke197.Color = Color3.fromRGB(246, 247, 255)
    UIStroke197.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke197.Parent = TextButton154
    TextButton154.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton155 = Instance.new("TextButton")
    TextButton155.LayoutOrder = 5
    TextButton155.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton155.Text = "firework  x"
    TextButton155.AutoButtonColor = false
    TextButton155.Font = Enum.Font.GothamBold
    TextButton155.AutomaticSize = Enum.AutomaticSize.X
    TextButton155.Size = UDim2.fromOffset(0, 22)
    TextButton155.BorderSizePixel = 0
    TextButton155.TextSize = 10
    TextButton155.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton155.Parent = Frame202
    local UICorner375 = Instance.new("UICorner")
    UICorner375.CornerRadius = UDim.new(0, 11)
    UICorner375.Parent = TextButton155
    local UIPadding105 = Instance.new("UIPadding")
    UIPadding105.PaddingTop = UDim.new(0, 0)
    UIPadding105.PaddingBottom = UDim.new(0, 0)
    UIPadding105.PaddingLeft = UDim.new(0, 9)
    UIPadding105.PaddingRight = UDim.new(0, 9)
    UIPadding105.Parent = TextButton155
    local UIStroke198 = Instance.new("UIStroke")
    UIStroke198.Thickness = 1
    UIStroke198.Transparency = 0.9
    UIStroke198.Color = Color3.fromRGB(246, 247, 255)
    UIStroke198.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke198.Parent = TextButton155
    TextButton155.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton156 = Instance.new("TextButton")
    TextButton156.LayoutOrder = 6
    TextButton156.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton156.Text = "comet  x"
    TextButton156.AutoButtonColor = false
    TextButton156.Font = Enum.Font.GothamBold
    TextButton156.AutomaticSize = Enum.AutomaticSize.X
    TextButton156.Size = UDim2.fromOffset(0, 22)
    TextButton156.BorderSizePixel = 0
    TextButton156.TextSize = 10
    TextButton156.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton156.Parent = Frame202
    local UICorner376 = Instance.new("UICorner")
    UICorner376.CornerRadius = UDim.new(0, 11)
    UICorner376.Parent = TextButton156
    local UIPadding106 = Instance.new("UIPadding")
    UIPadding106.PaddingTop = UDim.new(0, 0)
    UIPadding106.PaddingBottom = UDim.new(0, 0)
    UIPadding106.PaddingLeft = UDim.new(0, 9)
    UIPadding106.PaddingRight = UDim.new(0, 9)
    UIPadding106.Parent = TextButton156
    local UIStroke199 = Instance.new("UIStroke")
    UIStroke199.Thickness = 1
    UIStroke199.Transparency = 0.9
    UIStroke199.Color = Color3.fromRGB(246, 247, 255)
    UIStroke199.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke199.Parent = TextButton156
    TextButton156.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton157 = Instance.new("TextButton")
    TextButton157.LayoutOrder = 7
    TextButton157.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton157.Text = "eclipse  x"
    TextButton157.AutoButtonColor = false
    TextButton157.Font = Enum.Font.GothamBold
    TextButton157.AutomaticSize = Enum.AutomaticSize.X
    TextButton157.Size = UDim2.fromOffset(0, 22)
    TextButton157.BorderSizePixel = 0
    TextButton157.TextSize = 10
    TextButton157.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton157.Parent = Frame202
    local UICorner377 = Instance.new("UICorner")
    UICorner377.CornerRadius = UDim.new(0, 11)
    UICorner377.Parent = TextButton157
    local UIPadding107 = Instance.new("UIPadding")
    UIPadding107.PaddingTop = UDim.new(0, 0)
    UIPadding107.PaddingBottom = UDim.new(0, 0)
    UIPadding107.PaddingLeft = UDim.new(0, 9)
    UIPadding107.PaddingRight = UDim.new(0, 9)
    UIPadding107.Parent = TextButton157
    local UIStroke200 = Instance.new("UIStroke")
    UIStroke200.Thickness = 1
    UIStroke200.Transparency = 0.9
    UIStroke200.Color = Color3.fromRGB(246, 247, 255)
    UIStroke200.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke200.Parent = TextButton157
    TextButton157.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton158 = Instance.new("TextButton")
    TextButton158.LayoutOrder = 8
    TextButton158.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton158.Text = "volcano  x"
    TextButton158.AutoButtonColor = false
    TextButton158.Font = Enum.Font.GothamBold
    TextButton158.AutomaticSize = Enum.AutomaticSize.X
    TextButton158.Size = UDim2.fromOffset(0, 22)
    TextButton158.BorderSizePixel = 0
    TextButton158.TextSize = 10
    TextButton158.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton158.Parent = Frame202
    local UICorner378 = Instance.new("UICorner")
    UICorner378.CornerRadius = UDim.new(0, 11)
    UICorner378.Parent = TextButton158
    local UIPadding108 = Instance.new("UIPadding")
    UIPadding108.PaddingTop = UDim.new(0, 0)
    UIPadding108.PaddingBottom = UDim.new(0, 0)
    UIPadding108.PaddingLeft = UDim.new(0, 9)
    UIPadding108.PaddingRight = UDim.new(0, 9)
    UIPadding108.Parent = TextButton158
    local UIStroke201 = Instance.new("UIStroke")
    UIStroke201.Thickness = 1
    UIStroke201.Transparency = 0.9
    UIStroke201.Color = Color3.fromRGB(246, 247, 255)
    UIStroke201.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke201.Parent = TextButton158
    TextButton158.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton159 = Instance.new("TextButton")
    TextButton159.LayoutOrder = 9
    TextButton159.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton159.Text = "effect  x"
    TextButton159.AutoButtonColor = false
    TextButton159.Font = Enum.Font.GothamBold
    TextButton159.AutomaticSize = Enum.AutomaticSize.X
    TextButton159.Size = UDim2.fromOffset(0, 22)
    TextButton159.BorderSizePixel = 0
    TextButton159.TextSize = 10
    TextButton159.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton159.Parent = Frame202
    local UICorner379 = Instance.new("UICorner")
    UICorner379.CornerRadius = UDim.new(0, 11)
    UICorner379.Parent = TextButton159
    local UIPadding109 = Instance.new("UIPadding")
    UIPadding109.PaddingTop = UDim.new(0, 0)
    UIPadding109.PaddingBottom = UDim.new(0, 0)
    UIPadding109.PaddingLeft = UDim.new(0, 9)
    UIPadding109.PaddingRight = UDim.new(0, 9)
    UIPadding109.Parent = TextButton159
    local UIStroke202 = Instance.new("UIStroke")
    UIStroke202.Thickness = 1
    UIStroke202.Transparency = 0.9
    UIStroke202.Color = Color3.fromRGB(246, 247, 255)
    UIStroke202.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke202.Parent = TextButton159
    TextButton159.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
end)
local TextButton47 = Instance.new("TextButton")
TextButton47.LayoutOrder = 8
TextButton47.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton47.Text = "vfx  x"
TextButton47.AutoButtonColor = false
TextButton47.Font = Enum.Font.GothamBold
TextButton47.AutomaticSize = Enum.AutomaticSize.X
TextButton47.Size = UDim2.fromOffset(0, 22)
TextButton47.BorderSizePixel = 0
TextButton47.TextSize = 10
TextButton47.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton47.Parent = Frame202
local UICorner199 = Instance.new("UICorner")
UICorner199.CornerRadius = UDim.new(0, 11)
UICorner199.Parent = TextButton47
local UIPadding16 = Instance.new("UIPadding")
UIPadding16.PaddingTop = UDim.new(0, 0)
UIPadding16.PaddingBottom = UDim.new(0, 0)
UIPadding16.PaddingLeft = UDim.new(0, 9)
UIPadding16.PaddingRight = UDim.new(0, 9)
UIPadding16.Parent = TextButton47
local UIStroke75 = Instance.new("UIStroke")
UIStroke75.Thickness = 1
UIStroke75.Transparency = 0.9
UIStroke75.Color = Color3.fromRGB(246, 247, 255)
UIStroke75.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke75.Parent = TextButton47
TextButton47.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton151:Destroy()
    TextButton152:Destroy()
    TextButton153:Destroy()
    TextButton154:Destroy()
    TextButton155:Destroy()
    TextButton156:Destroy()
    TextButton157:Destroy()
    TextButton158:Destroy()
    TextButton159:Destroy()
    local TextButton160 = Instance.new("TextButton")
    TextButton160.LayoutOrder = 1
    TextButton160.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton160.Text = "admin  x"
    TextButton160.AutoButtonColor = false
    TextButton160.Font = Enum.Font.GothamBold
    TextButton160.AutomaticSize = Enum.AutomaticSize.X
    TextButton160.Size = UDim2.fromOffset(0, 22)
    TextButton160.BorderSizePixel = 0
    TextButton160.TextSize = 10
    TextButton160.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton160.Parent = Frame202
    local UICorner380 = Instance.new("UICorner")
    UICorner380.CornerRadius = UDim.new(0, 11)
    UICorner380.Parent = TextButton160
    local UIPadding110 = Instance.new("UIPadding")
    UIPadding110.PaddingTop = UDim.new(0, 0)
    UIPadding110.PaddingBottom = UDim.new(0, 0)
    UIPadding110.PaddingLeft = UDim.new(0, 9)
    UIPadding110.PaddingRight = UDim.new(0, 9)
    UIPadding110.Parent = TextButton160
    local UIStroke203 = Instance.new("UIStroke")
    UIStroke203.Thickness = 1
    UIStroke203.Transparency = 0.9
    UIStroke203.Color = Color3.fromRGB(246, 247, 255)
    UIStroke203.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke203.Parent = TextButton160
    TextButton160.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton161 = Instance.new("TextButton")
    TextButton161.LayoutOrder = 2
    TextButton161.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton161.Text = "meteor  x"
    TextButton161.AutoButtonColor = false
    TextButton161.Font = Enum.Font.GothamBold
    TextButton161.AutomaticSize = Enum.AutomaticSize.X
    TextButton161.Size = UDim2.fromOffset(0, 22)
    TextButton161.BorderSizePixel = 0
    TextButton161.TextSize = 10
    TextButton161.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton161.Parent = Frame202
    local UICorner381 = Instance.new("UICorner")
    UICorner381.CornerRadius = UDim.new(0, 11)
    UICorner381.Parent = TextButton161
    local UIPadding111 = Instance.new("UIPadding")
    UIPadding111.PaddingTop = UDim.new(0, 0)
    UIPadding111.PaddingBottom = UDim.new(0, 0)
    UIPadding111.PaddingLeft = UDim.new(0, 9)
    UIPadding111.PaddingRight = UDim.new(0, 9)
    UIPadding111.Parent = TextButton161
    local UIStroke204 = Instance.new("UIStroke")
    UIStroke204.Thickness = 1
    UIStroke204.Transparency = 0.9
    UIStroke204.Color = Color3.fromRGB(246, 247, 255)
    UIStroke204.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke204.Parent = TextButton161
    TextButton161.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton162 = Instance.new("TextButton")
    TextButton162.LayoutOrder = 3
    TextButton162.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton162.Text = "tornado  x"
    TextButton162.AutoButtonColor = false
    TextButton162.Font = Enum.Font.GothamBold
    TextButton162.AutomaticSize = Enum.AutomaticSize.X
    TextButton162.Size = UDim2.fromOffset(0, 22)
    TextButton162.BorderSizePixel = 0
    TextButton162.TextSize = 10
    TextButton162.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton162.Parent = Frame202
    local UICorner382 = Instance.new("UICorner")
    UICorner382.CornerRadius = UDim.new(0, 11)
    UICorner382.Parent = TextButton162
    local UIPadding112 = Instance.new("UIPadding")
    UIPadding112.PaddingTop = UDim.new(0, 0)
    UIPadding112.PaddingBottom = UDim.new(0, 0)
    UIPadding112.PaddingLeft = UDim.new(0, 9)
    UIPadding112.PaddingRight = UDim.new(0, 9)
    UIPadding112.Parent = TextButton162
    local UIStroke205 = Instance.new("UIStroke")
    UIStroke205.Thickness = 1
    UIStroke205.Transparency = 0.9
    UIStroke205.Color = Color3.fromRGB(246, 247, 255)
    UIStroke205.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke205.Parent = TextButton162
    TextButton162.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton163 = Instance.new("TextButton")
    TextButton163.LayoutOrder = 4
    TextButton163.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton163.Text = "vfx  x"
    TextButton163.AutoButtonColor = false
    TextButton163.Font = Enum.Font.GothamBold
    TextButton163.AutomaticSize = Enum.AutomaticSize.X
    TextButton163.Size = UDim2.fromOffset(0, 22)
    TextButton163.BorderSizePixel = 0
    TextButton163.TextSize = 10
    TextButton163.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton163.Parent = Frame202
    local UICorner383 = Instance.new("UICorner")
    UICorner383.CornerRadius = UDim.new(0, 11)
    UICorner383.Parent = TextButton163
    local UIPadding113 = Instance.new("UIPadding")
    UIPadding113.PaddingTop = UDim.new(0, 0)
    UIPadding113.PaddingBottom = UDim.new(0, 0)
    UIPadding113.PaddingLeft = UDim.new(0, 9)
    UIPadding113.PaddingRight = UDim.new(0, 9)
    UIPadding113.Parent = TextButton163
    local UIStroke206 = Instance.new("UIStroke")
    UIStroke206.Thickness = 1
    UIStroke206.Transparency = 0.9
    UIStroke206.Color = Color3.fromRGB(246, 247, 255)
    UIStroke206.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke206.Parent = TextButton163
    TextButton163.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton164 = Instance.new("TextButton")
    TextButton164.LayoutOrder = 5
    TextButton164.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton164.Text = "firework  x"
    TextButton164.AutoButtonColor = false
    TextButton164.Font = Enum.Font.GothamBold
    TextButton164.AutomaticSize = Enum.AutomaticSize.X
    TextButton164.Size = UDim2.fromOffset(0, 22)
    TextButton164.BorderSizePixel = 0
    TextButton164.TextSize = 10
    TextButton164.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton164.Parent = Frame202
    local UICorner384 = Instance.new("UICorner")
    UICorner384.CornerRadius = UDim.new(0, 11)
    UICorner384.Parent = TextButton164
    local UIPadding114 = Instance.new("UIPadding")
    UIPadding114.PaddingTop = UDim.new(0, 0)
    UIPadding114.PaddingBottom = UDim.new(0, 0)
    UIPadding114.PaddingLeft = UDim.new(0, 9)
    UIPadding114.PaddingRight = UDim.new(0, 9)
    UIPadding114.Parent = TextButton164
    local UIStroke207 = Instance.new("UIStroke")
    UIStroke207.Thickness = 1
    UIStroke207.Transparency = 0.9
    UIStroke207.Color = Color3.fromRGB(246, 247, 255)
    UIStroke207.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke207.Parent = TextButton164
    TextButton164.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton165 = Instance.new("TextButton")
    TextButton165.LayoutOrder = 6
    TextButton165.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton165.Text = "comet  x"
    TextButton165.AutoButtonColor = false
    TextButton165.Font = Enum.Font.GothamBold
    TextButton165.AutomaticSize = Enum.AutomaticSize.X
    TextButton165.Size = UDim2.fromOffset(0, 22)
    TextButton165.BorderSizePixel = 0
    TextButton165.TextSize = 10
    TextButton165.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton165.Parent = Frame202
    local UICorner385 = Instance.new("UICorner")
    UICorner385.CornerRadius = UDim.new(0, 11)
    UICorner385.Parent = TextButton165
    local UIPadding115 = Instance.new("UIPadding")
    UIPadding115.PaddingTop = UDim.new(0, 0)
    UIPadding115.PaddingBottom = UDim.new(0, 0)
    UIPadding115.PaddingLeft = UDim.new(0, 9)
    UIPadding115.PaddingRight = UDim.new(0, 9)
    UIPadding115.Parent = TextButton165
    local UIStroke208 = Instance.new("UIStroke")
    UIStroke208.Thickness = 1
    UIStroke208.Transparency = 0.9
    UIStroke208.Color = Color3.fromRGB(246, 247, 255)
    UIStroke208.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke208.Parent = TextButton165
    TextButton165.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton166 = Instance.new("TextButton")
    TextButton166.LayoutOrder = 7
    TextButton166.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton166.Text = "eclipse  x"
    TextButton166.AutoButtonColor = false
    TextButton166.Font = Enum.Font.GothamBold
    TextButton166.AutomaticSize = Enum.AutomaticSize.X
    TextButton166.Size = UDim2.fromOffset(0, 22)
    TextButton166.BorderSizePixel = 0
    TextButton166.TextSize = 10
    TextButton166.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton166.Parent = Frame202
    local UICorner386 = Instance.new("UICorner")
    UICorner386.CornerRadius = UDim.new(0, 11)
    UICorner386.Parent = TextButton166
    local UIPadding116 = Instance.new("UIPadding")
    UIPadding116.PaddingTop = UDim.new(0, 0)
    UIPadding116.PaddingBottom = UDim.new(0, 0)
    UIPadding116.PaddingLeft = UDim.new(0, 9)
    UIPadding116.PaddingRight = UDim.new(0, 9)
    UIPadding116.Parent = TextButton166
    local UIStroke209 = Instance.new("UIStroke")
    UIStroke209.Thickness = 1
    UIStroke209.Transparency = 0.9
    UIStroke209.Color = Color3.fromRGB(246, 247, 255)
    UIStroke209.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke209.Parent = TextButton166
    TextButton166.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton167 = Instance.new("TextButton")
    TextButton167.LayoutOrder = 8
    TextButton167.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton167.Text = "effect  x"
    TextButton167.AutoButtonColor = false
    TextButton167.Font = Enum.Font.GothamBold
    TextButton167.AutomaticSize = Enum.AutomaticSize.X
    TextButton167.Size = UDim2.fromOffset(0, 22)
    TextButton167.BorderSizePixel = 0
    TextButton167.TextSize = 10
    TextButton167.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton167.Parent = Frame202
    local UICorner387 = Instance.new("UICorner")
    UICorner387.CornerRadius = UDim.new(0, 11)
    UICorner387.Parent = TextButton167
    local UIPadding117 = Instance.new("UIPadding")
    UIPadding117.PaddingTop = UDim.new(0, 0)
    UIPadding117.PaddingBottom = UDim.new(0, 0)
    UIPadding117.PaddingLeft = UDim.new(0, 9)
    UIPadding117.PaddingRight = UDim.new(0, 9)
    UIPadding117.Parent = TextButton167
    local UIStroke210 = Instance.new("UIStroke")
    UIStroke210.Thickness = 1
    UIStroke210.Transparency = 0.9
    UIStroke210.Color = Color3.fromRGB(246, 247, 255)
    UIStroke210.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke210.Parent = TextButton167
    TextButton167.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
end)
local TextButton48 = Instance.new("TextButton")
TextButton48.LayoutOrder = 9
TextButton48.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton48.Text = "confetti  x"
TextButton48.AutoButtonColor = false
TextButton48.Font = Enum.Font.GothamBold
TextButton48.AutomaticSize = Enum.AutomaticSize.X
TextButton48.Size = UDim2.fromOffset(0, 22)
TextButton48.BorderSizePixel = 0
TextButton48.TextSize = 10
TextButton48.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton48.Parent = Frame202
local UICorner200 = Instance.new("UICorner")
UICorner200.CornerRadius = UDim.new(0, 11)
UICorner200.Parent = TextButton48
local UIPadding17 = Instance.new("UIPadding")
UIPadding17.PaddingTop = UDim.new(0, 0)
UIPadding17.PaddingBottom = UDim.new(0, 0)
UIPadding17.PaddingLeft = UDim.new(0, 9)
UIPadding17.PaddingRight = UDim.new(0, 9)
UIPadding17.Parent = TextButton48
local UIStroke76 = Instance.new("UIStroke")
UIStroke76.Thickness = 1
UIStroke76.Transparency = 0.9
UIStroke76.Color = Color3.fromRGB(246, 247, 255)
UIStroke76.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke76.Parent = TextButton48
TextButton48.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton160:Destroy()
    TextButton161:Destroy()
    TextButton162:Destroy()
    TextButton163:Destroy()
    TextButton164:Destroy()
    TextButton165:Destroy()
    TextButton166:Destroy()
    TextButton167:Destroy()
    local TextButton168 = Instance.new("TextButton")
    TextButton168.LayoutOrder = 1
    TextButton168.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton168.Text = "admin  x"
    TextButton168.AutoButtonColor = false
    TextButton168.Font = Enum.Font.GothamBold
    TextButton168.AutomaticSize = Enum.AutomaticSize.X
    TextButton168.Size = UDim2.fromOffset(0, 22)
    TextButton168.BorderSizePixel = 0
    TextButton168.TextSize = 10
    TextButton168.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton168.Parent = Frame202
    local UICorner388 = Instance.new("UICorner")
    UICorner388.CornerRadius = UDim.new(0, 11)
    UICorner388.Parent = TextButton168
    local UIPadding118 = Instance.new("UIPadding")
    UIPadding118.PaddingTop = UDim.new(0, 0)
    UIPadding118.PaddingBottom = UDim.new(0, 0)
    UIPadding118.PaddingLeft = UDim.new(0, 9)
    UIPadding118.PaddingRight = UDim.new(0, 9)
    UIPadding118.Parent = TextButton168
    local UIStroke211 = Instance.new("UIStroke")
    UIStroke211.Thickness = 1
    UIStroke211.Transparency = 0.9
    UIStroke211.Color = Color3.fromRGB(246, 247, 255)
    UIStroke211.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke211.Parent = TextButton168
    TextButton168.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton169 = Instance.new("TextButton")
    TextButton169.LayoutOrder = 2
    TextButton169.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton169.Text = "meteor  x"
    TextButton169.AutoButtonColor = false
    TextButton169.Font = Enum.Font.GothamBold
    TextButton169.AutomaticSize = Enum.AutomaticSize.X
    TextButton169.Size = UDim2.fromOffset(0, 22)
    TextButton169.BorderSizePixel = 0
    TextButton169.TextSize = 10
    TextButton169.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton169.Parent = Frame202
    local UICorner389 = Instance.new("UICorner")
    UICorner389.CornerRadius = UDim.new(0, 11)
    UICorner389.Parent = TextButton169
    local UIPadding119 = Instance.new("UIPadding")
    UIPadding119.PaddingTop = UDim.new(0, 0)
    UIPadding119.PaddingBottom = UDim.new(0, 0)
    UIPadding119.PaddingLeft = UDim.new(0, 9)
    UIPadding119.PaddingRight = UDim.new(0, 9)
    UIPadding119.Parent = TextButton169
    local UIStroke212 = Instance.new("UIStroke")
    UIStroke212.Thickness = 1
    UIStroke212.Transparency = 0.9
    UIStroke212.Color = Color3.fromRGB(246, 247, 255)
    UIStroke212.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke212.Parent = TextButton169
    TextButton169.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton170 = Instance.new("TextButton")
    TextButton170.LayoutOrder = 3
    TextButton170.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton170.Text = "tornado  x"
    TextButton170.AutoButtonColor = false
    TextButton170.Font = Enum.Font.GothamBold
    TextButton170.AutomaticSize = Enum.AutomaticSize.X
    TextButton170.Size = UDim2.fromOffset(0, 22)
    TextButton170.BorderSizePixel = 0
    TextButton170.TextSize = 10
    TextButton170.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton170.Parent = Frame202
    local UICorner390 = Instance.new("UICorner")
    UICorner390.CornerRadius = UDim.new(0, 11)
    UICorner390.Parent = TextButton170
    local UIPadding120 = Instance.new("UIPadding")
    UIPadding120.PaddingTop = UDim.new(0, 0)
    UIPadding120.PaddingBottom = UDim.new(0, 0)
    UIPadding120.PaddingLeft = UDim.new(0, 9)
    UIPadding120.PaddingRight = UDim.new(0, 9)
    UIPadding120.Parent = TextButton170
    local UIStroke213 = Instance.new("UIStroke")
    UIStroke213.Thickness = 1
    UIStroke213.Transparency = 0.9
    UIStroke213.Color = Color3.fromRGB(246, 247, 255)
    UIStroke213.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke213.Parent = TextButton170
    TextButton170.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton171 = Instance.new("TextButton")
    TextButton171.LayoutOrder = 4
    TextButton171.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton171.Text = "vfx  x"
    TextButton171.AutoButtonColor = false
    TextButton171.Font = Enum.Font.GothamBold
    TextButton171.AutomaticSize = Enum.AutomaticSize.X
    TextButton171.Size = UDim2.fromOffset(0, 22)
    TextButton171.BorderSizePixel = 0
    TextButton171.TextSize = 10
    TextButton171.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton171.Parent = Frame202
    local UICorner391 = Instance.new("UICorner")
    UICorner391.CornerRadius = UDim.new(0, 11)
    UICorner391.Parent = TextButton171
    local UIPadding121 = Instance.new("UIPadding")
    UIPadding121.PaddingTop = UDim.new(0, 0)
    UIPadding121.PaddingBottom = UDim.new(0, 0)
    UIPadding121.PaddingLeft = UDim.new(0, 9)
    UIPadding121.PaddingRight = UDim.new(0, 9)
    UIPadding121.Parent = TextButton171
    local UIStroke214 = Instance.new("UIStroke")
    UIStroke214.Thickness = 1
    UIStroke214.Transparency = 0.9
    UIStroke214.Color = Color3.fromRGB(246, 247, 255)
    UIStroke214.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke214.Parent = TextButton171
    TextButton171.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton172 = Instance.new("TextButton")
    TextButton172.LayoutOrder = 5
    TextButton172.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton172.Text = "firework  x"
    TextButton172.AutoButtonColor = false
    TextButton172.Font = Enum.Font.GothamBold
    TextButton172.AutomaticSize = Enum.AutomaticSize.X
    TextButton172.Size = UDim2.fromOffset(0, 22)
    TextButton172.BorderSizePixel = 0
    TextButton172.TextSize = 10
    TextButton172.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton172.Parent = Frame202
    local UICorner392 = Instance.new("UICorner")
    UICorner392.CornerRadius = UDim.new(0, 11)
    UICorner392.Parent = TextButton172
    local UIPadding122 = Instance.new("UIPadding")
    UIPadding122.PaddingTop = UDim.new(0, 0)
    UIPadding122.PaddingBottom = UDim.new(0, 0)
    UIPadding122.PaddingLeft = UDim.new(0, 9)
    UIPadding122.PaddingRight = UDim.new(0, 9)
    UIPadding122.Parent = TextButton172
    local UIStroke215 = Instance.new("UIStroke")
    UIStroke215.Thickness = 1
    UIStroke215.Transparency = 0.9
    UIStroke215.Color = Color3.fromRGB(246, 247, 255)
    UIStroke215.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke215.Parent = TextButton172
    TextButton172.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton173 = Instance.new("TextButton")
    TextButton173.LayoutOrder = 6
    TextButton173.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton173.Text = "comet  x"
    TextButton173.AutoButtonColor = false
    TextButton173.Font = Enum.Font.GothamBold
    TextButton173.AutomaticSize = Enum.AutomaticSize.X
    TextButton173.Size = UDim2.fromOffset(0, 22)
    TextButton173.BorderSizePixel = 0
    TextButton173.TextSize = 10
    TextButton173.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton173.Parent = Frame202
    local UICorner393 = Instance.new("UICorner")
    UICorner393.CornerRadius = UDim.new(0, 11)
    UICorner393.Parent = TextButton173
    local UIPadding123 = Instance.new("UIPadding")
    UIPadding123.PaddingTop = UDim.new(0, 0)
    UIPadding123.PaddingBottom = UDim.new(0, 0)
    UIPadding123.PaddingLeft = UDim.new(0, 9)
    UIPadding123.PaddingRight = UDim.new(0, 9)
    UIPadding123.Parent = TextButton173
    local UIStroke216 = Instance.new("UIStroke")
    UIStroke216.Thickness = 1
    UIStroke216.Transparency = 0.9
    UIStroke216.Color = Color3.fromRGB(246, 247, 255)
    UIStroke216.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke216.Parent = TextButton173
    TextButton173.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton174 = Instance.new("TextButton")
    TextButton174.LayoutOrder = 7
    TextButton174.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton174.Text = "eclipse  x"
    TextButton174.AutoButtonColor = false
    TextButton174.Font = Enum.Font.GothamBold
    TextButton174.AutomaticSize = Enum.AutomaticSize.X
    TextButton174.Size = UDim2.fromOffset(0, 22)
    TextButton174.BorderSizePixel = 0
    TextButton174.TextSize = 10
    TextButton174.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton174.Parent = Frame202
    local UICorner394 = Instance.new("UICorner")
    UICorner394.CornerRadius = UDim.new(0, 11)
    UICorner394.Parent = TextButton174
    local UIPadding124 = Instance.new("UIPadding")
    UIPadding124.PaddingTop = UDim.new(0, 0)
    UIPadding124.PaddingBottom = UDim.new(0, 0)
    UIPadding124.PaddingLeft = UDim.new(0, 9)
    UIPadding124.PaddingRight = UDim.new(0, 9)
    UIPadding124.Parent = TextButton174
    local UIStroke217 = Instance.new("UIStroke")
    UIStroke217.Thickness = 1
    UIStroke217.Transparency = 0.9
    UIStroke217.Color = Color3.fromRGB(246, 247, 255)
    UIStroke217.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke217.Parent = TextButton174
    TextButton174.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton175 = Instance.new("TextButton")
    TextButton175.LayoutOrder = 8
    TextButton175.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton175.Text = "effect  x"
    TextButton175.AutoButtonColor = false
    TextButton175.Font = Enum.Font.GothamBold
    TextButton175.AutomaticSize = Enum.AutomaticSize.X
    TextButton175.Size = UDim2.fromOffset(0, 22)
    TextButton175.BorderSizePixel = 0
    TextButton175.TextSize = 10
    TextButton175.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton175.Parent = Frame202
    local UICorner395 = Instance.new("UICorner")
    UICorner395.CornerRadius = UDim.new(0, 11)
    UICorner395.Parent = TextButton175
    local UIPadding125 = Instance.new("UIPadding")
    UIPadding125.PaddingTop = UDim.new(0, 0)
    UIPadding125.PaddingBottom = UDim.new(0, 0)
    UIPadding125.PaddingLeft = UDim.new(0, 9)
    UIPadding125.PaddingRight = UDim.new(0, 9)
    UIPadding125.Parent = TextButton175
    local UIStroke218 = Instance.new("UIStroke")
    UIStroke218.Thickness = 1
    UIStroke218.Transparency = 0.9
    UIStroke218.Color = Color3.fromRGB(246, 247, 255)
    UIStroke218.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke218.Parent = TextButton175
    TextButton175.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
end)
local TextButton49 = Instance.new("TextButton")
TextButton49.LayoutOrder = 10
TextButton49.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton49.Text = "firework  x"
TextButton49.AutoButtonColor = false
TextButton49.Font = Enum.Font.GothamBold
TextButton49.AutomaticSize = Enum.AutomaticSize.X
TextButton49.Size = UDim2.fromOffset(0, 22)
TextButton49.BorderSizePixel = 0
TextButton49.TextSize = 10
TextButton49.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton49.Parent = Frame202
local UICorner201 = Instance.new("UICorner")
UICorner201.CornerRadius = UDim.new(0, 11)
UICorner201.Parent = TextButton49
local UIPadding18 = Instance.new("UIPadding")
UIPadding18.PaddingTop = UDim.new(0, 0)
UIPadding18.PaddingBottom = UDim.new(0, 0)
UIPadding18.PaddingLeft = UDim.new(0, 9)
UIPadding18.PaddingRight = UDim.new(0, 9)
UIPadding18.Parent = TextButton49
local UIStroke77 = Instance.new("UIStroke")
UIStroke77.Thickness = 1
UIStroke77.Transparency = 0.9
UIStroke77.Color = Color3.fromRGB(246, 247, 255)
UIStroke77.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke77.Parent = TextButton49
TextButton49.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton168:Destroy()
    TextButton169:Destroy()
    TextButton170:Destroy()
    TextButton171:Destroy()
    TextButton172:Destroy()
    TextButton173:Destroy()
    TextButton174:Destroy()
    TextButton175:Destroy()
    local TextButton176 = Instance.new("TextButton")
    TextButton176.LayoutOrder = 1
    TextButton176.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton176.Text = "admin  x"
    TextButton176.AutoButtonColor = false
    TextButton176.Font = Enum.Font.GothamBold
    TextButton176.AutomaticSize = Enum.AutomaticSize.X
    TextButton176.Size = UDim2.fromOffset(0, 22)
    TextButton176.BorderSizePixel = 0
    TextButton176.TextSize = 10
    TextButton176.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton176.Parent = Frame202
    local UICorner396 = Instance.new("UICorner")
    UICorner396.CornerRadius = UDim.new(0, 11)
    UICorner396.Parent = TextButton176
    local UIPadding126 = Instance.new("UIPadding")
    UIPadding126.PaddingTop = UDim.new(0, 0)
    UIPadding126.PaddingBottom = UDim.new(0, 0)
    UIPadding126.PaddingLeft = UDim.new(0, 9)
    UIPadding126.PaddingRight = UDim.new(0, 9)
    UIPadding126.Parent = TextButton176
    local UIStroke219 = Instance.new("UIStroke")
    UIStroke219.Thickness = 1
    UIStroke219.Transparency = 0.9
    UIStroke219.Color = Color3.fromRGB(246, 247, 255)
    UIStroke219.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke219.Parent = TextButton176
    TextButton176.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton177 = Instance.new("TextButton")
    TextButton177.LayoutOrder = 2
    TextButton177.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton177.Text = "meteor  x"
    TextButton177.AutoButtonColor = false
    TextButton177.Font = Enum.Font.GothamBold
    TextButton177.AutomaticSize = Enum.AutomaticSize.X
    TextButton177.Size = UDim2.fromOffset(0, 22)
    TextButton177.BorderSizePixel = 0
    TextButton177.TextSize = 10
    TextButton177.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton177.Parent = Frame202
    local UICorner397 = Instance.new("UICorner")
    UICorner397.CornerRadius = UDim.new(0, 11)
    UICorner397.Parent = TextButton177
    local UIPadding127 = Instance.new("UIPadding")
    UIPadding127.PaddingTop = UDim.new(0, 0)
    UIPadding127.PaddingBottom = UDim.new(0, 0)
    UIPadding127.PaddingLeft = UDim.new(0, 9)
    UIPadding127.PaddingRight = UDim.new(0, 9)
    UIPadding127.Parent = TextButton177
    local UIStroke220 = Instance.new("UIStroke")
    UIStroke220.Thickness = 1
    UIStroke220.Transparency = 0.9
    UIStroke220.Color = Color3.fromRGB(246, 247, 255)
    UIStroke220.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke220.Parent = TextButton177
    TextButton177.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton178 = Instance.new("TextButton")
    TextButton178.LayoutOrder = 3
    TextButton178.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton178.Text = "tornado  x"
    TextButton178.AutoButtonColor = false
    TextButton178.Font = Enum.Font.GothamBold
    TextButton178.AutomaticSize = Enum.AutomaticSize.X
    TextButton178.Size = UDim2.fromOffset(0, 22)
    TextButton178.BorderSizePixel = 0
    TextButton178.TextSize = 10
    TextButton178.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton178.Parent = Frame202
    local UICorner398 = Instance.new("UICorner")
    UICorner398.CornerRadius = UDim.new(0, 11)
    UICorner398.Parent = TextButton178
    local UIPadding128 = Instance.new("UIPadding")
    UIPadding128.PaddingTop = UDim.new(0, 0)
    UIPadding128.PaddingBottom = UDim.new(0, 0)
    UIPadding128.PaddingLeft = UDim.new(0, 9)
    UIPadding128.PaddingRight = UDim.new(0, 9)
    UIPadding128.Parent = TextButton178
    local UIStroke221 = Instance.new("UIStroke")
    UIStroke221.Thickness = 1
    UIStroke221.Transparency = 0.9
    UIStroke221.Color = Color3.fromRGB(246, 247, 255)
    UIStroke221.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke221.Parent = TextButton178
    TextButton178.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton179 = Instance.new("TextButton")
    TextButton179.LayoutOrder = 4
    TextButton179.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton179.Text = "vfx  x"
    TextButton179.AutoButtonColor = false
    TextButton179.Font = Enum.Font.GothamBold
    TextButton179.AutomaticSize = Enum.AutomaticSize.X
    TextButton179.Size = UDim2.fromOffset(0, 22)
    TextButton179.BorderSizePixel = 0
    TextButton179.TextSize = 10
    TextButton179.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton179.Parent = Frame202
    local UICorner399 = Instance.new("UICorner")
    UICorner399.CornerRadius = UDim.new(0, 11)
    UICorner399.Parent = TextButton179
    local UIPadding129 = Instance.new("UIPadding")
    UIPadding129.PaddingTop = UDim.new(0, 0)
    UIPadding129.PaddingBottom = UDim.new(0, 0)
    UIPadding129.PaddingLeft = UDim.new(0, 9)
    UIPadding129.PaddingRight = UDim.new(0, 9)
    UIPadding129.Parent = TextButton179
    local UIStroke222 = Instance.new("UIStroke")
    UIStroke222.Thickness = 1
    UIStroke222.Transparency = 0.9
    UIStroke222.Color = Color3.fromRGB(246, 247, 255)
    UIStroke222.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke222.Parent = TextButton179
    TextButton179.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton180 = Instance.new("TextButton")
    TextButton180.LayoutOrder = 5
    TextButton180.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton180.Text = "firework  x"
    TextButton180.AutoButtonColor = false
    TextButton180.Font = Enum.Font.GothamBold
    TextButton180.AutomaticSize = Enum.AutomaticSize.X
    TextButton180.Size = UDim2.fromOffset(0, 22)
    TextButton180.BorderSizePixel = 0
    TextButton180.TextSize = 10
    TextButton180.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton180.Parent = Frame202
    local UICorner400 = Instance.new("UICorner")
    UICorner400.CornerRadius = UDim.new(0, 11)
    UICorner400.Parent = TextButton180
    local UIPadding130 = Instance.new("UIPadding")
    UIPadding130.PaddingTop = UDim.new(0, 0)
    UIPadding130.PaddingBottom = UDim.new(0, 0)
    UIPadding130.PaddingLeft = UDim.new(0, 9)
    UIPadding130.PaddingRight = UDim.new(0, 9)
    UIPadding130.Parent = TextButton180
    local UIStroke223 = Instance.new("UIStroke")
    UIStroke223.Thickness = 1
    UIStroke223.Transparency = 0.9
    UIStroke223.Color = Color3.fromRGB(246, 247, 255)
    UIStroke223.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke223.Parent = TextButton180
    TextButton180.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton181 = Instance.new("TextButton")
    TextButton181.LayoutOrder = 6
    TextButton181.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton181.Text = "comet  x"
    TextButton181.AutoButtonColor = false
    TextButton181.Font = Enum.Font.GothamBold
    TextButton181.AutomaticSize = Enum.AutomaticSize.X
    TextButton181.Size = UDim2.fromOffset(0, 22)
    TextButton181.BorderSizePixel = 0
    TextButton181.TextSize = 10
    TextButton181.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton181.Parent = Frame202
    local UICorner401 = Instance.new("UICorner")
    UICorner401.CornerRadius = UDim.new(0, 11)
    UICorner401.Parent = TextButton181
    local UIPadding131 = Instance.new("UIPadding")
    UIPadding131.PaddingTop = UDim.new(0, 0)
    UIPadding131.PaddingBottom = UDim.new(0, 0)
    UIPadding131.PaddingLeft = UDim.new(0, 9)
    UIPadding131.PaddingRight = UDim.new(0, 9)
    UIPadding131.Parent = TextButton181
    local UIStroke224 = Instance.new("UIStroke")
    UIStroke224.Thickness = 1
    UIStroke224.Transparency = 0.9
    UIStroke224.Color = Color3.fromRGB(246, 247, 255)
    UIStroke224.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke224.Parent = TextButton181
    TextButton181.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton182 = Instance.new("TextButton")
    TextButton182.LayoutOrder = 7
    TextButton182.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton182.Text = "eclipse  x"
    TextButton182.AutoButtonColor = false
    TextButton182.Font = Enum.Font.GothamBold
    TextButton182.AutomaticSize = Enum.AutomaticSize.X
    TextButton182.Size = UDim2.fromOffset(0, 22)
    TextButton182.BorderSizePixel = 0
    TextButton182.TextSize = 10
    TextButton182.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton182.Parent = Frame202
    local UICorner402 = Instance.new("UICorner")
    UICorner402.CornerRadius = UDim.new(0, 11)
    UICorner402.Parent = TextButton182
    local UIPadding132 = Instance.new("UIPadding")
    UIPadding132.PaddingTop = UDim.new(0, 0)
    UIPadding132.PaddingBottom = UDim.new(0, 0)
    UIPadding132.PaddingLeft = UDim.new(0, 9)
    UIPadding132.PaddingRight = UDim.new(0, 9)
    UIPadding132.Parent = TextButton182
    local UIStroke225 = Instance.new("UIStroke")
    UIStroke225.Thickness = 1
    UIStroke225.Transparency = 0.9
    UIStroke225.Color = Color3.fromRGB(246, 247, 255)
    UIStroke225.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke225.Parent = TextButton182
    TextButton182.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton183 = Instance.new("TextButton")
    TextButton183.LayoutOrder = 8
    TextButton183.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton183.Text = "effect  x"
    TextButton183.AutoButtonColor = false
    TextButton183.Font = Enum.Font.GothamBold
    TextButton183.AutomaticSize = Enum.AutomaticSize.X
    TextButton183.Size = UDim2.fromOffset(0, 22)
    TextButton183.BorderSizePixel = 0
    TextButton183.TextSize = 10
    TextButton183.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton183.Parent = Frame202
    local UICorner403 = Instance.new("UICorner")
    UICorner403.CornerRadius = UDim.new(0, 11)
    UICorner403.Parent = TextButton183
    local UIPadding133 = Instance.new("UIPadding")
    UIPadding133.PaddingTop = UDim.new(0, 0)
    UIPadding133.PaddingBottom = UDim.new(0, 0)
    UIPadding133.PaddingLeft = UDim.new(0, 9)
    UIPadding133.PaddingRight = UDim.new(0, 9)
    UIPadding133.Parent = TextButton183
    local UIStroke226 = Instance.new("UIStroke")
    UIStroke226.Thickness = 1
    UIStroke226.Transparency = 0.9
    UIStroke226.Color = Color3.fromRGB(246, 247, 255)
    UIStroke226.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke226.Parent = TextButton183
    TextButton183.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
end)
local TextButton50 = Instance.new("TextButton")
TextButton50.LayoutOrder = 11
TextButton50.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton50.Text = "lightning  x"
TextButton50.AutoButtonColor = false
TextButton50.Font = Enum.Font.GothamBold
TextButton50.AutomaticSize = Enum.AutomaticSize.X
TextButton50.Size = UDim2.fromOffset(0, 22)
TextButton50.BorderSizePixel = 0
TextButton50.TextSize = 10
TextButton50.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton50.Parent = Frame202
local UICorner202 = Instance.new("UICorner")
UICorner202.CornerRadius = UDim.new(0, 11)
UICorner202.Parent = TextButton50
local UIPadding19 = Instance.new("UIPadding")
UIPadding19.PaddingTop = UDim.new(0, 0)
UIPadding19.PaddingBottom = UDim.new(0, 0)
UIPadding19.PaddingLeft = UDim.new(0, 9)
UIPadding19.PaddingRight = UDim.new(0, 9)
UIPadding19.Parent = TextButton50
local UIStroke78 = Instance.new("UIStroke")
UIStroke78.Thickness = 1
UIStroke78.Transparency = 0.9
UIStroke78.Color = Color3.fromRGB(246, 247, 255)
UIStroke78.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke78.Parent = TextButton50
TextButton50.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton176:Destroy()
    TextButton177:Destroy()
    TextButton178:Destroy()
    TextButton179:Destroy()
    TextButton180:Destroy()
    TextButton181:Destroy()
    TextButton182:Destroy()
    TextButton183:Destroy()
    local TextButton184 = Instance.new("TextButton")
    TextButton184.LayoutOrder = 1
    TextButton184.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton184.Text = "admin  x"
    TextButton184.AutoButtonColor = false
    TextButton184.Font = Enum.Font.GothamBold
    TextButton184.AutomaticSize = Enum.AutomaticSize.X
    TextButton184.Size = UDim2.fromOffset(0, 22)
    TextButton184.BorderSizePixel = 0
    TextButton184.TextSize = 10
    TextButton184.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton184.Parent = Frame202
    local UICorner404 = Instance.new("UICorner")
    UICorner404.CornerRadius = UDim.new(0, 11)
    UICorner404.Parent = TextButton184
    local UIPadding134 = Instance.new("UIPadding")
    UIPadding134.PaddingTop = UDim.new(0, 0)
    UIPadding134.PaddingBottom = UDim.new(0, 0)
    UIPadding134.PaddingLeft = UDim.new(0, 9)
    UIPadding134.PaddingRight = UDim.new(0, 9)
    UIPadding134.Parent = TextButton184
    local UIStroke227 = Instance.new("UIStroke")
    UIStroke227.Thickness = 1
    UIStroke227.Transparency = 0.9
    UIStroke227.Color = Color3.fromRGB(246, 247, 255)
    UIStroke227.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke227.Parent = TextButton184
    TextButton184.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton185 = Instance.new("TextButton")
    TextButton185.LayoutOrder = 2
    TextButton185.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton185.Text = "meteor  x"
    TextButton185.AutoButtonColor = false
    TextButton185.Font = Enum.Font.GothamBold
    TextButton185.AutomaticSize = Enum.AutomaticSize.X
    TextButton185.Size = UDim2.fromOffset(0, 22)
    TextButton185.BorderSizePixel = 0
    TextButton185.TextSize = 10
    TextButton185.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton185.Parent = Frame202
    local UICorner405 = Instance.new("UICorner")
    UICorner405.CornerRadius = UDim.new(0, 11)
    UICorner405.Parent = TextButton185
    local UIPadding135 = Instance.new("UIPadding")
    UIPadding135.PaddingTop = UDim.new(0, 0)
    UIPadding135.PaddingBottom = UDim.new(0, 0)
    UIPadding135.PaddingLeft = UDim.new(0, 9)
    UIPadding135.PaddingRight = UDim.new(0, 9)
    UIPadding135.Parent = TextButton185
    local UIStroke228 = Instance.new("UIStroke")
    UIStroke228.Thickness = 1
    UIStroke228.Transparency = 0.9
    UIStroke228.Color = Color3.fromRGB(246, 247, 255)
    UIStroke228.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke228.Parent = TextButton185
    TextButton185.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton186 = Instance.new("TextButton")
    TextButton186.LayoutOrder = 3
    TextButton186.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton186.Text = "tornado  x"
    TextButton186.AutoButtonColor = false
    TextButton186.Font = Enum.Font.GothamBold
    TextButton186.AutomaticSize = Enum.AutomaticSize.X
    TextButton186.Size = UDim2.fromOffset(0, 22)
    TextButton186.BorderSizePixel = 0
    TextButton186.TextSize = 10
    TextButton186.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton186.Parent = Frame202
    local UICorner406 = Instance.new("UICorner")
    UICorner406.CornerRadius = UDim.new(0, 11)
    UICorner406.Parent = TextButton186
    local UIPadding136 = Instance.new("UIPadding")
    UIPadding136.PaddingTop = UDim.new(0, 0)
    UIPadding136.PaddingBottom = UDim.new(0, 0)
    UIPadding136.PaddingLeft = UDim.new(0, 9)
    UIPadding136.PaddingRight = UDim.new(0, 9)
    UIPadding136.Parent = TextButton186
    local UIStroke229 = Instance.new("UIStroke")
    UIStroke229.Thickness = 1
    UIStroke229.Transparency = 0.9
    UIStroke229.Color = Color3.fromRGB(246, 247, 255)
    UIStroke229.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke229.Parent = TextButton186
    TextButton186.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton187 = Instance.new("TextButton")
    TextButton187.LayoutOrder = 4
    TextButton187.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton187.Text = "vfx  x"
    TextButton187.AutoButtonColor = false
    TextButton187.Font = Enum.Font.GothamBold
    TextButton187.AutomaticSize = Enum.AutomaticSize.X
    TextButton187.Size = UDim2.fromOffset(0, 22)
    TextButton187.BorderSizePixel = 0
    TextButton187.TextSize = 10
    TextButton187.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton187.Parent = Frame202
    local UICorner407 = Instance.new("UICorner")
    UICorner407.CornerRadius = UDim.new(0, 11)
    UICorner407.Parent = TextButton187
    local UIPadding137 = Instance.new("UIPadding")
    UIPadding137.PaddingTop = UDim.new(0, 0)
    UIPadding137.PaddingBottom = UDim.new(0, 0)
    UIPadding137.PaddingLeft = UDim.new(0, 9)
    UIPadding137.PaddingRight = UDim.new(0, 9)
    UIPadding137.Parent = TextButton187
    local UIStroke230 = Instance.new("UIStroke")
    UIStroke230.Thickness = 1
    UIStroke230.Transparency = 0.9
    UIStroke230.Color = Color3.fromRGB(246, 247, 255)
    UIStroke230.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke230.Parent = TextButton187
    TextButton187.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton188 = Instance.new("TextButton")
    TextButton188.LayoutOrder = 5
    TextButton188.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton188.Text = "firework  x"
    TextButton188.AutoButtonColor = false
    TextButton188.Font = Enum.Font.GothamBold
    TextButton188.AutomaticSize = Enum.AutomaticSize.X
    TextButton188.Size = UDim2.fromOffset(0, 22)
    TextButton188.BorderSizePixel = 0
    TextButton188.TextSize = 10
    TextButton188.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton188.Parent = Frame202
    local UICorner408 = Instance.new("UICorner")
    UICorner408.CornerRadius = UDim.new(0, 11)
    UICorner408.Parent = TextButton188
    local UIPadding138 = Instance.new("UIPadding")
    UIPadding138.PaddingTop = UDim.new(0, 0)
    UIPadding138.PaddingBottom = UDim.new(0, 0)
    UIPadding138.PaddingLeft = UDim.new(0, 9)
    UIPadding138.PaddingRight = UDim.new(0, 9)
    UIPadding138.Parent = TextButton188
    local UIStroke231 = Instance.new("UIStroke")
    UIStroke231.Thickness = 1
    UIStroke231.Transparency = 0.9
    UIStroke231.Color = Color3.fromRGB(246, 247, 255)
    UIStroke231.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke231.Parent = TextButton188
    TextButton188.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton189 = Instance.new("TextButton")
    TextButton189.LayoutOrder = 6
    TextButton189.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton189.Text = "comet  x"
    TextButton189.AutoButtonColor = false
    TextButton189.Font = Enum.Font.GothamBold
    TextButton189.AutomaticSize = Enum.AutomaticSize.X
    TextButton189.Size = UDim2.fromOffset(0, 22)
    TextButton189.BorderSizePixel = 0
    TextButton189.TextSize = 10
    TextButton189.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton189.Parent = Frame202
    local UICorner409 = Instance.new("UICorner")
    UICorner409.CornerRadius = UDim.new(0, 11)
    UICorner409.Parent = TextButton189
    local UIPadding139 = Instance.new("UIPadding")
    UIPadding139.PaddingTop = UDim.new(0, 0)
    UIPadding139.PaddingBottom = UDim.new(0, 0)
    UIPadding139.PaddingLeft = UDim.new(0, 9)
    UIPadding139.PaddingRight = UDim.new(0, 9)
    UIPadding139.Parent = TextButton189
    local UIStroke232 = Instance.new("UIStroke")
    UIStroke232.Thickness = 1
    UIStroke232.Transparency = 0.9
    UIStroke232.Color = Color3.fromRGB(246, 247, 255)
    UIStroke232.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke232.Parent = TextButton189
    TextButton189.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton190 = Instance.new("TextButton")
    TextButton190.LayoutOrder = 7
    TextButton190.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton190.Text = "eclipse  x"
    TextButton190.AutoButtonColor = false
    TextButton190.Font = Enum.Font.GothamBold
    TextButton190.AutomaticSize = Enum.AutomaticSize.X
    TextButton190.Size = UDim2.fromOffset(0, 22)
    TextButton190.BorderSizePixel = 0
    TextButton190.TextSize = 10
    TextButton190.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton190.Parent = Frame202
    local UICorner410 = Instance.new("UICorner")
    UICorner410.CornerRadius = UDim.new(0, 11)
    UICorner410.Parent = TextButton190
    local UIPadding140 = Instance.new("UIPadding")
    UIPadding140.PaddingTop = UDim.new(0, 0)
    UIPadding140.PaddingBottom = UDim.new(0, 0)
    UIPadding140.PaddingLeft = UDim.new(0, 9)
    UIPadding140.PaddingRight = UDim.new(0, 9)
    UIPadding140.Parent = TextButton190
    local UIStroke233 = Instance.new("UIStroke")
    UIStroke233.Thickness = 1
    UIStroke233.Transparency = 0.9
    UIStroke233.Color = Color3.fromRGB(246, 247, 255)
    UIStroke233.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke233.Parent = TextButton190
    TextButton190.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton191 = Instance.new("TextButton")
    TextButton191.LayoutOrder = 8
    TextButton191.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton191.Text = "effect  x"
    TextButton191.AutoButtonColor = false
    TextButton191.Font = Enum.Font.GothamBold
    TextButton191.AutomaticSize = Enum.AutomaticSize.X
    TextButton191.Size = UDim2.fromOffset(0, 22)
    TextButton191.BorderSizePixel = 0
    TextButton191.TextSize = 10
    TextButton191.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton191.Parent = Frame202
    local UICorner411 = Instance.new("UICorner")
    UICorner411.CornerRadius = UDim.new(0, 11)
    UICorner411.Parent = TextButton191
    local UIPadding141 = Instance.new("UIPadding")
    UIPadding141.PaddingTop = UDim.new(0, 0)
    UIPadding141.PaddingBottom = UDim.new(0, 0)
    UIPadding141.PaddingLeft = UDim.new(0, 9)
    UIPadding141.PaddingRight = UDim.new(0, 9)
    UIPadding141.Parent = TextButton191
    local UIStroke234 = Instance.new("UIStroke")
    UIStroke234.Thickness = 1
    UIStroke234.Transparency = 0.9
    UIStroke234.Color = Color3.fromRGB(246, 247, 255)
    UIStroke234.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke234.Parent = TextButton191
    TextButton191.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
end)
local TextButton51 = Instance.new("TextButton")
TextButton51.LayoutOrder = 12
TextButton51.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton51.Text = "comet  x"
TextButton51.AutoButtonColor = false
TextButton51.Font = Enum.Font.GothamBold
TextButton51.AutomaticSize = Enum.AutomaticSize.X
TextButton51.Size = UDim2.fromOffset(0, 22)
TextButton51.BorderSizePixel = 0
TextButton51.TextSize = 10
TextButton51.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton51.Parent = Frame202
local UICorner203 = Instance.new("UICorner")
UICorner203.CornerRadius = UDim.new(0, 11)
UICorner203.Parent = TextButton51
local UIPadding20 = Instance.new("UIPadding")
UIPadding20.PaddingTop = UDim.new(0, 0)
UIPadding20.PaddingBottom = UDim.new(0, 0)
UIPadding20.PaddingLeft = UDim.new(0, 9)
UIPadding20.PaddingRight = UDim.new(0, 9)
UIPadding20.Parent = TextButton51
local UIStroke79 = Instance.new("UIStroke")
UIStroke79.Thickness = 1
UIStroke79.Transparency = 0.9
UIStroke79.Color = Color3.fromRGB(246, 247, 255)
UIStroke79.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke79.Parent = TextButton51
TextButton51.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton184:Destroy()
    TextButton185:Destroy()
    TextButton186:Destroy()
    TextButton187:Destroy()
    TextButton188:Destroy()
    TextButton189:Destroy()
    TextButton190:Destroy()
    TextButton191:Destroy()
    local TextButton192 = Instance.new("TextButton")
    TextButton192.LayoutOrder = 1
    TextButton192.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton192.Text = "admin  x"
    TextButton192.AutoButtonColor = false
    TextButton192.Font = Enum.Font.GothamBold
    TextButton192.AutomaticSize = Enum.AutomaticSize.X
    TextButton192.Size = UDim2.fromOffset(0, 22)
    TextButton192.BorderSizePixel = 0
    TextButton192.TextSize = 10
    TextButton192.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton192.Parent = Frame202
    local UICorner412 = Instance.new("UICorner")
    UICorner412.CornerRadius = UDim.new(0, 11)
    UICorner412.Parent = TextButton192
    local UIPadding142 = Instance.new("UIPadding")
    UIPadding142.PaddingTop = UDim.new(0, 0)
    UIPadding142.PaddingBottom = UDim.new(0, 0)
    UIPadding142.PaddingLeft = UDim.new(0, 9)
    UIPadding142.PaddingRight = UDim.new(0, 9)
    UIPadding142.Parent = TextButton192
    local UIStroke235 = Instance.new("UIStroke")
    UIStroke235.Thickness = 1
    UIStroke235.Transparency = 0.9
    UIStroke235.Color = Color3.fromRGB(246, 247, 255)
    UIStroke235.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke235.Parent = TextButton192
    TextButton192.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton193 = Instance.new("TextButton")
    TextButton193.LayoutOrder = 2
    TextButton193.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton193.Text = "meteor  x"
    TextButton193.AutoButtonColor = false
    TextButton193.Font = Enum.Font.GothamBold
    TextButton193.AutomaticSize = Enum.AutomaticSize.X
    TextButton193.Size = UDim2.fromOffset(0, 22)
    TextButton193.BorderSizePixel = 0
    TextButton193.TextSize = 10
    TextButton193.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton193.Parent = Frame202
    local UICorner413 = Instance.new("UICorner")
    UICorner413.CornerRadius = UDim.new(0, 11)
    UICorner413.Parent = TextButton193
    local UIPadding143 = Instance.new("UIPadding")
    UIPadding143.PaddingTop = UDim.new(0, 0)
    UIPadding143.PaddingBottom = UDim.new(0, 0)
    UIPadding143.PaddingLeft = UDim.new(0, 9)
    UIPadding143.PaddingRight = UDim.new(0, 9)
    UIPadding143.Parent = TextButton193
    local UIStroke236 = Instance.new("UIStroke")
    UIStroke236.Thickness = 1
    UIStroke236.Transparency = 0.9
    UIStroke236.Color = Color3.fromRGB(246, 247, 255)
    UIStroke236.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke236.Parent = TextButton193
    TextButton193.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton194 = Instance.new("TextButton")
    TextButton194.LayoutOrder = 3
    TextButton194.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton194.Text = "tornado  x"
    TextButton194.AutoButtonColor = false
    TextButton194.Font = Enum.Font.GothamBold
    TextButton194.AutomaticSize = Enum.AutomaticSize.X
    TextButton194.Size = UDim2.fromOffset(0, 22)
    TextButton194.BorderSizePixel = 0
    TextButton194.TextSize = 10
    TextButton194.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton194.Parent = Frame202
    local UICorner414 = Instance.new("UICorner")
    UICorner414.CornerRadius = UDim.new(0, 11)
    UICorner414.Parent = TextButton194
    local UIPadding144 = Instance.new("UIPadding")
    UIPadding144.PaddingTop = UDim.new(0, 0)
    UIPadding144.PaddingBottom = UDim.new(0, 0)
    UIPadding144.PaddingLeft = UDim.new(0, 9)
    UIPadding144.PaddingRight = UDim.new(0, 9)
    UIPadding144.Parent = TextButton194
    local UIStroke237 = Instance.new("UIStroke")
    UIStroke237.Thickness = 1
    UIStroke237.Transparency = 0.9
    UIStroke237.Color = Color3.fromRGB(246, 247, 255)
    UIStroke237.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke237.Parent = TextButton194
    TextButton194.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton195 = Instance.new("TextButton")
    TextButton195.LayoutOrder = 4
    TextButton195.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton195.Text = "vfx  x"
    TextButton195.AutoButtonColor = false
    TextButton195.Font = Enum.Font.GothamBold
    TextButton195.AutomaticSize = Enum.AutomaticSize.X
    TextButton195.Size = UDim2.fromOffset(0, 22)
    TextButton195.BorderSizePixel = 0
    TextButton195.TextSize = 10
    TextButton195.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton195.Parent = Frame202
    local UICorner415 = Instance.new("UICorner")
    UICorner415.CornerRadius = UDim.new(0, 11)
    UICorner415.Parent = TextButton195
    local UIPadding145 = Instance.new("UIPadding")
    UIPadding145.PaddingTop = UDim.new(0, 0)
    UIPadding145.PaddingBottom = UDim.new(0, 0)
    UIPadding145.PaddingLeft = UDim.new(0, 9)
    UIPadding145.PaddingRight = UDim.new(0, 9)
    UIPadding145.Parent = TextButton195
    local UIStroke238 = Instance.new("UIStroke")
    UIStroke238.Thickness = 1
    UIStroke238.Transparency = 0.9
    UIStroke238.Color = Color3.fromRGB(246, 247, 255)
    UIStroke238.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke238.Parent = TextButton195
    TextButton195.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton196 = Instance.new("TextButton")
    TextButton196.LayoutOrder = 5
    TextButton196.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton196.Text = "firework  x"
    TextButton196.AutoButtonColor = false
    TextButton196.Font = Enum.Font.GothamBold
    TextButton196.AutomaticSize = Enum.AutomaticSize.X
    TextButton196.Size = UDim2.fromOffset(0, 22)
    TextButton196.BorderSizePixel = 0
    TextButton196.TextSize = 10
    TextButton196.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton196.Parent = Frame202
    local UICorner416 = Instance.new("UICorner")
    UICorner416.CornerRadius = UDim.new(0, 11)
    UICorner416.Parent = TextButton196
    local UIPadding146 = Instance.new("UIPadding")
    UIPadding146.PaddingTop = UDim.new(0, 0)
    UIPadding146.PaddingBottom = UDim.new(0, 0)
    UIPadding146.PaddingLeft = UDim.new(0, 9)
    UIPadding146.PaddingRight = UDim.new(0, 9)
    UIPadding146.Parent = TextButton196
    local UIStroke239 = Instance.new("UIStroke")
    UIStroke239.Thickness = 1
    UIStroke239.Transparency = 0.9
    UIStroke239.Color = Color3.fromRGB(246, 247, 255)
    UIStroke239.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke239.Parent = TextButton196
    TextButton196.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton197 = Instance.new("TextButton")
    TextButton197.LayoutOrder = 6
    TextButton197.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton197.Text = "comet  x"
    TextButton197.AutoButtonColor = false
    TextButton197.Font = Enum.Font.GothamBold
    TextButton197.AutomaticSize = Enum.AutomaticSize.X
    TextButton197.Size = UDim2.fromOffset(0, 22)
    TextButton197.BorderSizePixel = 0
    TextButton197.TextSize = 10
    TextButton197.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton197.Parent = Frame202
    local UICorner417 = Instance.new("UICorner")
    UICorner417.CornerRadius = UDim.new(0, 11)
    UICorner417.Parent = TextButton197
    local UIPadding147 = Instance.new("UIPadding")
    UIPadding147.PaddingTop = UDim.new(0, 0)
    UIPadding147.PaddingBottom = UDim.new(0, 0)
    UIPadding147.PaddingLeft = UDim.new(0, 9)
    UIPadding147.PaddingRight = UDim.new(0, 9)
    UIPadding147.Parent = TextButton197
    local UIStroke240 = Instance.new("UIStroke")
    UIStroke240.Thickness = 1
    UIStroke240.Transparency = 0.9
    UIStroke240.Color = Color3.fromRGB(246, 247, 255)
    UIStroke240.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke240.Parent = TextButton197
    TextButton197.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton198 = Instance.new("TextButton")
    TextButton198.LayoutOrder = 7
    TextButton198.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton198.Text = "eclipse  x"
    TextButton198.AutoButtonColor = false
    TextButton198.Font = Enum.Font.GothamBold
    TextButton198.AutomaticSize = Enum.AutomaticSize.X
    TextButton198.Size = UDim2.fromOffset(0, 22)
    TextButton198.BorderSizePixel = 0
    TextButton198.TextSize = 10
    TextButton198.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton198.Parent = Frame202
    local UICorner418 = Instance.new("UICorner")
    UICorner418.CornerRadius = UDim.new(0, 11)
    UICorner418.Parent = TextButton198
    local UIPadding148 = Instance.new("UIPadding")
    UIPadding148.PaddingTop = UDim.new(0, 0)
    UIPadding148.PaddingBottom = UDim.new(0, 0)
    UIPadding148.PaddingLeft = UDim.new(0, 9)
    UIPadding148.PaddingRight = UDim.new(0, 9)
    UIPadding148.Parent = TextButton198
    local UIStroke241 = Instance.new("UIStroke")
    UIStroke241.Thickness = 1
    UIStroke241.Transparency = 0.9
    UIStroke241.Color = Color3.fromRGB(246, 247, 255)
    UIStroke241.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke241.Parent = TextButton198
    TextButton198.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton199 = Instance.new("TextButton")
    TextButton199.LayoutOrder = 8
    TextButton199.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton199.Text = "effect  x"
    TextButton199.AutoButtonColor = false
    TextButton199.Font = Enum.Font.GothamBold
    TextButton199.AutomaticSize = Enum.AutomaticSize.X
    TextButton199.Size = UDim2.fromOffset(0, 22)
    TextButton199.BorderSizePixel = 0
    TextButton199.TextSize = 10
    TextButton199.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton199.Parent = Frame202
    local UICorner419 = Instance.new("UICorner")
    UICorner419.CornerRadius = UDim.new(0, 11)
    UICorner419.Parent = TextButton199
    local UIPadding149 = Instance.new("UIPadding")
    UIPadding149.PaddingTop = UDim.new(0, 0)
    UIPadding149.PaddingBottom = UDim.new(0, 0)
    UIPadding149.PaddingLeft = UDim.new(0, 9)
    UIPadding149.PaddingRight = UDim.new(0, 9)
    UIPadding149.Parent = TextButton199
    local UIStroke242 = Instance.new("UIStroke")
    UIStroke242.Thickness = 1
    UIStroke242.Transparency = 0.9
    UIStroke242.Color = Color3.fromRGB(246, 247, 255)
    UIStroke242.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke242.Parent = TextButton199
    TextButton199.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
end)
local TextButton52 = Instance.new("TextButton")
TextButton52.LayoutOrder = 13
TextButton52.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton52.Text = "asteroid  x"
TextButton52.AutoButtonColor = false
TextButton52.Font = Enum.Font.GothamBold
TextButton52.AutomaticSize = Enum.AutomaticSize.X
TextButton52.Size = UDim2.fromOffset(0, 22)
TextButton52.BorderSizePixel = 0
TextButton52.TextSize = 10
TextButton52.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton52.Parent = Frame202
local UICorner204 = Instance.new("UICorner")
UICorner204.CornerRadius = UDim.new(0, 11)
UICorner204.Parent = TextButton52
local UIPadding21 = Instance.new("UIPadding")
UIPadding21.PaddingTop = UDim.new(0, 0)
UIPadding21.PaddingBottom = UDim.new(0, 0)
UIPadding21.PaddingLeft = UDim.new(0, 9)
UIPadding21.PaddingRight = UDim.new(0, 9)
UIPadding21.Parent = TextButton52
local UIStroke80 = Instance.new("UIStroke")
UIStroke80.Thickness = 1
UIStroke80.Transparency = 0.9
UIStroke80.Color = Color3.fromRGB(246, 247, 255)
UIStroke80.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke80.Parent = TextButton52
TextButton52.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton192:Destroy()
    TextButton193:Destroy()
    TextButton194:Destroy()
    TextButton195:Destroy()
    TextButton196:Destroy()
    TextButton197:Destroy()
    TextButton198:Destroy()
    TextButton199:Destroy()
    local TextButton200 = Instance.new("TextButton")
    TextButton200.LayoutOrder = 1
    TextButton200.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton200.Text = "admin  x"
    TextButton200.AutoButtonColor = false
    TextButton200.Font = Enum.Font.GothamBold
    TextButton200.AutomaticSize = Enum.AutomaticSize.X
    TextButton200.Size = UDim2.fromOffset(0, 22)
    TextButton200.BorderSizePixel = 0
    TextButton200.TextSize = 10
    TextButton200.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton200.Parent = Frame202
    local UICorner420 = Instance.new("UICorner")
    UICorner420.CornerRadius = UDim.new(0, 11)
    UICorner420.Parent = TextButton200
    local UIPadding150 = Instance.new("UIPadding")
    UIPadding150.PaddingTop = UDim.new(0, 0)
    UIPadding150.PaddingBottom = UDim.new(0, 0)
    UIPadding150.PaddingLeft = UDim.new(0, 9)
    UIPadding150.PaddingRight = UDim.new(0, 9)
    UIPadding150.Parent = TextButton200
    local UIStroke243 = Instance.new("UIStroke")
    UIStroke243.Thickness = 1
    UIStroke243.Transparency = 0.9
    UIStroke243.Color = Color3.fromRGB(246, 247, 255)
    UIStroke243.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke243.Parent = TextButton200
    TextButton200.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton201 = Instance.new("TextButton")
    TextButton201.LayoutOrder = 2
    TextButton201.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton201.Text = "meteor  x"
    TextButton201.AutoButtonColor = false
    TextButton201.Font = Enum.Font.GothamBold
    TextButton201.AutomaticSize = Enum.AutomaticSize.X
    TextButton201.Size = UDim2.fromOffset(0, 22)
    TextButton201.BorderSizePixel = 0
    TextButton201.TextSize = 10
    TextButton201.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton201.Parent = Frame202
    local UICorner421 = Instance.new("UICorner")
    UICorner421.CornerRadius = UDim.new(0, 11)
    UICorner421.Parent = TextButton201
    local UIPadding151 = Instance.new("UIPadding")
    UIPadding151.PaddingTop = UDim.new(0, 0)
    UIPadding151.PaddingBottom = UDim.new(0, 0)
    UIPadding151.PaddingLeft = UDim.new(0, 9)
    UIPadding151.PaddingRight = UDim.new(0, 9)
    UIPadding151.Parent = TextButton201
    local UIStroke244 = Instance.new("UIStroke")
    UIStroke244.Thickness = 1
    UIStroke244.Transparency = 0.9
    UIStroke244.Color = Color3.fromRGB(246, 247, 255)
    UIStroke244.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke244.Parent = TextButton201
    TextButton201.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton202 = Instance.new("TextButton")
    TextButton202.LayoutOrder = 3
    TextButton202.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton202.Text = "tornado  x"
    TextButton202.AutoButtonColor = false
    TextButton202.Font = Enum.Font.GothamBold
    TextButton202.AutomaticSize = Enum.AutomaticSize.X
    TextButton202.Size = UDim2.fromOffset(0, 22)
    TextButton202.BorderSizePixel = 0
    TextButton202.TextSize = 10
    TextButton202.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton202.Parent = Frame202
    local UICorner422 = Instance.new("UICorner")
    UICorner422.CornerRadius = UDim.new(0, 11)
    UICorner422.Parent = TextButton202
    local UIPadding152 = Instance.new("UIPadding")
    UIPadding152.PaddingTop = UDim.new(0, 0)
    UIPadding152.PaddingBottom = UDim.new(0, 0)
    UIPadding152.PaddingLeft = UDim.new(0, 9)
    UIPadding152.PaddingRight = UDim.new(0, 9)
    UIPadding152.Parent = TextButton202
    local UIStroke245 = Instance.new("UIStroke")
    UIStroke245.Thickness = 1
    UIStroke245.Transparency = 0.9
    UIStroke245.Color = Color3.fromRGB(246, 247, 255)
    UIStroke245.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke245.Parent = TextButton202
    TextButton202.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton203 = Instance.new("TextButton")
    TextButton203.LayoutOrder = 4
    TextButton203.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton203.Text = "vfx  x"
    TextButton203.AutoButtonColor = false
    TextButton203.Font = Enum.Font.GothamBold
    TextButton203.AutomaticSize = Enum.AutomaticSize.X
    TextButton203.Size = UDim2.fromOffset(0, 22)
    TextButton203.BorderSizePixel = 0
    TextButton203.TextSize = 10
    TextButton203.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton203.Parent = Frame202
    local UICorner423 = Instance.new("UICorner")
    UICorner423.CornerRadius = UDim.new(0, 11)
    UICorner423.Parent = TextButton203
    local UIPadding153 = Instance.new("UIPadding")
    UIPadding153.PaddingTop = UDim.new(0, 0)
    UIPadding153.PaddingBottom = UDim.new(0, 0)
    UIPadding153.PaddingLeft = UDim.new(0, 9)
    UIPadding153.PaddingRight = UDim.new(0, 9)
    UIPadding153.Parent = TextButton203
    local UIStroke246 = Instance.new("UIStroke")
    UIStroke246.Thickness = 1
    UIStroke246.Transparency = 0.9
    UIStroke246.Color = Color3.fromRGB(246, 247, 255)
    UIStroke246.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke246.Parent = TextButton203
    TextButton203.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton204 = Instance.new("TextButton")
    TextButton204.LayoutOrder = 5
    TextButton204.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton204.Text = "firework  x"
    TextButton204.AutoButtonColor = false
    TextButton204.Font = Enum.Font.GothamBold
    TextButton204.AutomaticSize = Enum.AutomaticSize.X
    TextButton204.Size = UDim2.fromOffset(0, 22)
    TextButton204.BorderSizePixel = 0
    TextButton204.TextSize = 10
    TextButton204.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton204.Parent = Frame202
    local UICorner424 = Instance.new("UICorner")
    UICorner424.CornerRadius = UDim.new(0, 11)
    UICorner424.Parent = TextButton204
    local UIPadding154 = Instance.new("UIPadding")
    UIPadding154.PaddingTop = UDim.new(0, 0)
    UIPadding154.PaddingBottom = UDim.new(0, 0)
    UIPadding154.PaddingLeft = UDim.new(0, 9)
    UIPadding154.PaddingRight = UDim.new(0, 9)
    UIPadding154.Parent = TextButton204
    local UIStroke247 = Instance.new("UIStroke")
    UIStroke247.Thickness = 1
    UIStroke247.Transparency = 0.9
    UIStroke247.Color = Color3.fromRGB(246, 247, 255)
    UIStroke247.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke247.Parent = TextButton204
    TextButton204.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton205 = Instance.new("TextButton")
    TextButton205.LayoutOrder = 6
    TextButton205.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton205.Text = "comet  x"
    TextButton205.AutoButtonColor = false
    TextButton205.Font = Enum.Font.GothamBold
    TextButton205.AutomaticSize = Enum.AutomaticSize.X
    TextButton205.Size = UDim2.fromOffset(0, 22)
    TextButton205.BorderSizePixel = 0
    TextButton205.TextSize = 10
    TextButton205.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton205.Parent = Frame202
    local UICorner425 = Instance.new("UICorner")
    UICorner425.CornerRadius = UDim.new(0, 11)
    UICorner425.Parent = TextButton205
    local UIPadding155 = Instance.new("UIPadding")
    UIPadding155.PaddingTop = UDim.new(0, 0)
    UIPadding155.PaddingBottom = UDim.new(0, 0)
    UIPadding155.PaddingLeft = UDim.new(0, 9)
    UIPadding155.PaddingRight = UDim.new(0, 9)
    UIPadding155.Parent = TextButton205
    local UIStroke248 = Instance.new("UIStroke")
    UIStroke248.Thickness = 1
    UIStroke248.Transparency = 0.9
    UIStroke248.Color = Color3.fromRGB(246, 247, 255)
    UIStroke248.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke248.Parent = TextButton205
    TextButton205.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton206 = Instance.new("TextButton")
    TextButton206.LayoutOrder = 7
    TextButton206.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton206.Text = "eclipse  x"
    TextButton206.AutoButtonColor = false
    TextButton206.Font = Enum.Font.GothamBold
    TextButton206.AutomaticSize = Enum.AutomaticSize.X
    TextButton206.Size = UDim2.fromOffset(0, 22)
    TextButton206.BorderSizePixel = 0
    TextButton206.TextSize = 10
    TextButton206.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton206.Parent = Frame202
    local UICorner426 = Instance.new("UICorner")
    UICorner426.CornerRadius = UDim.new(0, 11)
    UICorner426.Parent = TextButton206
    local UIPadding156 = Instance.new("UIPadding")
    UIPadding156.PaddingTop = UDim.new(0, 0)
    UIPadding156.PaddingBottom = UDim.new(0, 0)
    UIPadding156.PaddingLeft = UDim.new(0, 9)
    UIPadding156.PaddingRight = UDim.new(0, 9)
    UIPadding156.Parent = TextButton206
    local UIStroke249 = Instance.new("UIStroke")
    UIStroke249.Thickness = 1
    UIStroke249.Transparency = 0.9
    UIStroke249.Color = Color3.fromRGB(246, 247, 255)
    UIStroke249.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke249.Parent = TextButton206
    TextButton206.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton207 = Instance.new("TextButton")
    TextButton207.LayoutOrder = 8
    TextButton207.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton207.Text = "effect  x"
    TextButton207.AutoButtonColor = false
    TextButton207.Font = Enum.Font.GothamBold
    TextButton207.AutomaticSize = Enum.AutomaticSize.X
    TextButton207.Size = UDim2.fromOffset(0, 22)
    TextButton207.BorderSizePixel = 0
    TextButton207.TextSize = 10
    TextButton207.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton207.Parent = Frame202
    local UICorner427 = Instance.new("UICorner")
    UICorner427.CornerRadius = UDim.new(0, 11)
    UICorner427.Parent = TextButton207
    local UIPadding157 = Instance.new("UIPadding")
    UIPadding157.PaddingTop = UDim.new(0, 0)
    UIPadding157.PaddingBottom = UDim.new(0, 0)
    UIPadding157.PaddingLeft = UDim.new(0, 9)
    UIPadding157.PaddingRight = UDim.new(0, 9)
    UIPadding157.Parent = TextButton207
    local UIStroke250 = Instance.new("UIStroke")
    UIStroke250.Thickness = 1
    UIStroke250.Transparency = 0.9
    UIStroke250.Color = Color3.fromRGB(246, 247, 255)
    UIStroke250.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke250.Parent = TextButton207
    TextButton207.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
end)
local TextButton53 = Instance.new("TextButton")
TextButton53.LayoutOrder = 14
TextButton53.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton53.Text = "eclipse  x"
TextButton53.AutoButtonColor = false
TextButton53.Font = Enum.Font.GothamBold
TextButton53.AutomaticSize = Enum.AutomaticSize.X
TextButton53.Size = UDim2.fromOffset(0, 22)
TextButton53.BorderSizePixel = 0
TextButton53.TextSize = 10
TextButton53.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton53.Parent = Frame202
local UICorner205 = Instance.new("UICorner")
UICorner205.CornerRadius = UDim.new(0, 11)
UICorner205.Parent = TextButton53
local UIPadding22 = Instance.new("UIPadding")
UIPadding22.PaddingTop = UDim.new(0, 0)
UIPadding22.PaddingBottom = UDim.new(0, 0)
UIPadding22.PaddingLeft = UDim.new(0, 9)
UIPadding22.PaddingRight = UDim.new(0, 9)
UIPadding22.Parent = TextButton53
local UIStroke81 = Instance.new("UIStroke")
UIStroke81.Thickness = 1
UIStroke81.Transparency = 0.9
UIStroke81.Color = Color3.fromRGB(246, 247, 255)
UIStroke81.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke81.Parent = TextButton53
TextButton53.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton200:Destroy()
    TextButton201:Destroy()
    TextButton202:Destroy()
    TextButton203:Destroy()
    TextButton204:Destroy()
    TextButton205:Destroy()
    TextButton206:Destroy()
    TextButton207:Destroy()
    local TextButton208 = Instance.new("TextButton")
    TextButton208.LayoutOrder = 1
    TextButton208.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton208.Text = "admin  x"
    TextButton208.AutoButtonColor = false
    TextButton208.Font = Enum.Font.GothamBold
    TextButton208.AutomaticSize = Enum.AutomaticSize.X
    TextButton208.Size = UDim2.fromOffset(0, 22)
    TextButton208.BorderSizePixel = 0
    TextButton208.TextSize = 10
    TextButton208.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton208.Parent = Frame202
    local UICorner428 = Instance.new("UICorner")
    UICorner428.CornerRadius = UDim.new(0, 11)
    UICorner428.Parent = TextButton208
    local UIPadding158 = Instance.new("UIPadding")
    UIPadding158.PaddingTop = UDim.new(0, 0)
    UIPadding158.PaddingBottom = UDim.new(0, 0)
    UIPadding158.PaddingLeft = UDim.new(0, 9)
    UIPadding158.PaddingRight = UDim.new(0, 9)
    UIPadding158.Parent = TextButton208
    local UIStroke251 = Instance.new("UIStroke")
    UIStroke251.Thickness = 1
    UIStroke251.Transparency = 0.9
    UIStroke251.Color = Color3.fromRGB(246, 247, 255)
    UIStroke251.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke251.Parent = TextButton208
    TextButton208.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton209 = Instance.new("TextButton")
    TextButton209.LayoutOrder = 2
    TextButton209.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton209.Text = "meteor  x"
    TextButton209.AutoButtonColor = false
    TextButton209.Font = Enum.Font.GothamBold
    TextButton209.AutomaticSize = Enum.AutomaticSize.X
    TextButton209.Size = UDim2.fromOffset(0, 22)
    TextButton209.BorderSizePixel = 0
    TextButton209.TextSize = 10
    TextButton209.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton209.Parent = Frame202
    local UICorner429 = Instance.new("UICorner")
    UICorner429.CornerRadius = UDim.new(0, 11)
    UICorner429.Parent = TextButton209
    local UIPadding159 = Instance.new("UIPadding")
    UIPadding159.PaddingTop = UDim.new(0, 0)
    UIPadding159.PaddingBottom = UDim.new(0, 0)
    UIPadding159.PaddingLeft = UDim.new(0, 9)
    UIPadding159.PaddingRight = UDim.new(0, 9)
    UIPadding159.Parent = TextButton209
    local UIStroke252 = Instance.new("UIStroke")
    UIStroke252.Thickness = 1
    UIStroke252.Transparency = 0.9
    UIStroke252.Color = Color3.fromRGB(246, 247, 255)
    UIStroke252.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke252.Parent = TextButton209
    TextButton209.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton210 = Instance.new("TextButton")
    TextButton210.LayoutOrder = 3
    TextButton210.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton210.Text = "tornado  x"
    TextButton210.AutoButtonColor = false
    TextButton210.Font = Enum.Font.GothamBold
    TextButton210.AutomaticSize = Enum.AutomaticSize.X
    TextButton210.Size = UDim2.fromOffset(0, 22)
    TextButton210.BorderSizePixel = 0
    TextButton210.TextSize = 10
    TextButton210.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton210.Parent = Frame202
    local UICorner430 = Instance.new("UICorner")
    UICorner430.CornerRadius = UDim.new(0, 11)
    UICorner430.Parent = TextButton210
    local UIPadding160 = Instance.new("UIPadding")
    UIPadding160.PaddingTop = UDim.new(0, 0)
    UIPadding160.PaddingBottom = UDim.new(0, 0)
    UIPadding160.PaddingLeft = UDim.new(0, 9)
    UIPadding160.PaddingRight = UDim.new(0, 9)
    UIPadding160.Parent = TextButton210
    local UIStroke253 = Instance.new("UIStroke")
    UIStroke253.Thickness = 1
    UIStroke253.Transparency = 0.9
    UIStroke253.Color = Color3.fromRGB(246, 247, 255)
    UIStroke253.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke253.Parent = TextButton210
    TextButton210.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton211 = Instance.new("TextButton")
    TextButton211.LayoutOrder = 4
    TextButton211.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton211.Text = "vfx  x"
    TextButton211.AutoButtonColor = false
    TextButton211.Font = Enum.Font.GothamBold
    TextButton211.AutomaticSize = Enum.AutomaticSize.X
    TextButton211.Size = UDim2.fromOffset(0, 22)
    TextButton211.BorderSizePixel = 0
    TextButton211.TextSize = 10
    TextButton211.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton211.Parent = Frame202
    local UICorner431 = Instance.new("UICorner")
    UICorner431.CornerRadius = UDim.new(0, 11)
    UICorner431.Parent = TextButton211
    local UIPadding161 = Instance.new("UIPadding")
    UIPadding161.PaddingTop = UDim.new(0, 0)
    UIPadding161.PaddingBottom = UDim.new(0, 0)
    UIPadding161.PaddingLeft = UDim.new(0, 9)
    UIPadding161.PaddingRight = UDim.new(0, 9)
    UIPadding161.Parent = TextButton211
    local UIStroke254 = Instance.new("UIStroke")
    UIStroke254.Thickness = 1
    UIStroke254.Transparency = 0.9
    UIStroke254.Color = Color3.fromRGB(246, 247, 255)
    UIStroke254.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke254.Parent = TextButton211
    TextButton211.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton212 = Instance.new("TextButton")
    TextButton212.LayoutOrder = 5
    TextButton212.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton212.Text = "firework  x"
    TextButton212.AutoButtonColor = false
    TextButton212.Font = Enum.Font.GothamBold
    TextButton212.AutomaticSize = Enum.AutomaticSize.X
    TextButton212.Size = UDim2.fromOffset(0, 22)
    TextButton212.BorderSizePixel = 0
    TextButton212.TextSize = 10
    TextButton212.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton212.Parent = Frame202
    local UICorner432 = Instance.new("UICorner")
    UICorner432.CornerRadius = UDim.new(0, 11)
    UICorner432.Parent = TextButton212
    local UIPadding162 = Instance.new("UIPadding")
    UIPadding162.PaddingTop = UDim.new(0, 0)
    UIPadding162.PaddingBottom = UDim.new(0, 0)
    UIPadding162.PaddingLeft = UDim.new(0, 9)
    UIPadding162.PaddingRight = UDim.new(0, 9)
    UIPadding162.Parent = TextButton212
    local UIStroke255 = Instance.new("UIStroke")
    UIStroke255.Thickness = 1
    UIStroke255.Transparency = 0.9
    UIStroke255.Color = Color3.fromRGB(246, 247, 255)
    UIStroke255.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke255.Parent = TextButton212
    TextButton212.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton213 = Instance.new("TextButton")
    TextButton213.LayoutOrder = 6
    TextButton213.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton213.Text = "comet  x"
    TextButton213.AutoButtonColor = false
    TextButton213.Font = Enum.Font.GothamBold
    TextButton213.AutomaticSize = Enum.AutomaticSize.X
    TextButton213.Size = UDim2.fromOffset(0, 22)
    TextButton213.BorderSizePixel = 0
    TextButton213.TextSize = 10
    TextButton213.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton213.Parent = Frame202
    local UICorner433 = Instance.new("UICorner")
    UICorner433.CornerRadius = UDim.new(0, 11)
    UICorner433.Parent = TextButton213
    local UIPadding163 = Instance.new("UIPadding")
    UIPadding163.PaddingTop = UDim.new(0, 0)
    UIPadding163.PaddingBottom = UDim.new(0, 0)
    UIPadding163.PaddingLeft = UDim.new(0, 9)
    UIPadding163.PaddingRight = UDim.new(0, 9)
    UIPadding163.Parent = TextButton213
    local UIStroke256 = Instance.new("UIStroke")
    UIStroke256.Thickness = 1
    UIStroke256.Transparency = 0.9
    UIStroke256.Color = Color3.fromRGB(246, 247, 255)
    UIStroke256.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke256.Parent = TextButton213
    TextButton213.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton214 = Instance.new("TextButton")
    TextButton214.LayoutOrder = 7
    TextButton214.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton214.Text = "eclipse  x"
    TextButton214.AutoButtonColor = false
    TextButton214.Font = Enum.Font.GothamBold
    TextButton214.AutomaticSize = Enum.AutomaticSize.X
    TextButton214.Size = UDim2.fromOffset(0, 22)
    TextButton214.BorderSizePixel = 0
    TextButton214.TextSize = 10
    TextButton214.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton214.Parent = Frame202
    local UICorner434 = Instance.new("UICorner")
    UICorner434.CornerRadius = UDim.new(0, 11)
    UICorner434.Parent = TextButton214
    local UIPadding164 = Instance.new("UIPadding")
    UIPadding164.PaddingTop = UDim.new(0, 0)
    UIPadding164.PaddingBottom = UDim.new(0, 0)
    UIPadding164.PaddingLeft = UDim.new(0, 9)
    UIPadding164.PaddingRight = UDim.new(0, 9)
    UIPadding164.Parent = TextButton214
    local UIStroke257 = Instance.new("UIStroke")
    UIStroke257.Thickness = 1
    UIStroke257.Transparency = 0.9
    UIStroke257.Color = Color3.fromRGB(246, 247, 255)
    UIStroke257.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke257.Parent = TextButton214
    TextButton214.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton215 = Instance.new("TextButton")
    TextButton215.LayoutOrder = 8
    TextButton215.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton215.Text = "effect  x"
    TextButton215.AutoButtonColor = false
    TextButton215.Font = Enum.Font.GothamBold
    TextButton215.AutomaticSize = Enum.AutomaticSize.X
    TextButton215.Size = UDim2.fromOffset(0, 22)
    TextButton215.BorderSizePixel = 0
    TextButton215.TextSize = 10
    TextButton215.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton215.Parent = Frame202
    local UICorner435 = Instance.new("UICorner")
    UICorner435.CornerRadius = UDim.new(0, 11)
    UICorner435.Parent = TextButton215
    local UIPadding165 = Instance.new("UIPadding")
    UIPadding165.PaddingTop = UDim.new(0, 0)
    UIPadding165.PaddingBottom = UDim.new(0, 0)
    UIPadding165.PaddingLeft = UDim.new(0, 9)
    UIPadding165.PaddingRight = UDim.new(0, 9)
    UIPadding165.Parent = TextButton215
    local UIStroke258 = Instance.new("UIStroke")
    UIStroke258.Thickness = 1
    UIStroke258.Transparency = 0.9
    UIStroke258.Color = Color3.fromRGB(246, 247, 255)
    UIStroke258.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke258.Parent = TextButton215
    TextButton215.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
end)
local TextButton54 = Instance.new("TextButton")
TextButton54.LayoutOrder = 15
TextButton54.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton54.Text = "volcano  x"
TextButton54.AutoButtonColor = false
TextButton54.Font = Enum.Font.GothamBold
TextButton54.AutomaticSize = Enum.AutomaticSize.X
TextButton54.Size = UDim2.fromOffset(0, 22)
TextButton54.BorderSizePixel = 0
TextButton54.TextSize = 10
TextButton54.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton54.Parent = Frame202
local UICorner206 = Instance.new("UICorner")
UICorner206.CornerRadius = UDim.new(0, 11)
UICorner206.Parent = TextButton54
local UIPadding23 = Instance.new("UIPadding")
UIPadding23.PaddingTop = UDim.new(0, 0)
UIPadding23.PaddingBottom = UDim.new(0, 0)
UIPadding23.PaddingLeft = UDim.new(0, 9)
UIPadding23.PaddingRight = UDim.new(0, 9)
UIPadding23.Parent = TextButton54
local UIStroke82 = Instance.new("UIStroke")
UIStroke82.Thickness = 1
UIStroke82.Transparency = 0.9
UIStroke82.Color = Color3.fromRGB(246, 247, 255)
UIStroke82.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke82.Parent = TextButton54
TextButton54.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton208:Destroy()
    TextButton209:Destroy()
    TextButton210:Destroy()
    TextButton211:Destroy()
    TextButton212:Destroy()
    TextButton213:Destroy()
    TextButton214:Destroy()
    TextButton215:Destroy()
    local TextButton216 = Instance.new("TextButton")
    TextButton216.LayoutOrder = 1
    TextButton216.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton216.Text = "admin  x"
    TextButton216.AutoButtonColor = false
    TextButton216.Font = Enum.Font.GothamBold
    TextButton216.AutomaticSize = Enum.AutomaticSize.X
    TextButton216.Size = UDim2.fromOffset(0, 22)
    TextButton216.BorderSizePixel = 0
    TextButton216.TextSize = 10
    TextButton216.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton216.Parent = Frame202
    local UICorner436 = Instance.new("UICorner")
    UICorner436.CornerRadius = UDim.new(0, 11)
    UICorner436.Parent = TextButton216
    local UIPadding166 = Instance.new("UIPadding")
    UIPadding166.PaddingTop = UDim.new(0, 0)
    UIPadding166.PaddingBottom = UDim.new(0, 0)
    UIPadding166.PaddingLeft = UDim.new(0, 9)
    UIPadding166.PaddingRight = UDim.new(0, 9)
    UIPadding166.Parent = TextButton216
    local UIStroke259 = Instance.new("UIStroke")
    UIStroke259.Thickness = 1
    UIStroke259.Transparency = 0.9
    UIStroke259.Color = Color3.fromRGB(246, 247, 255)
    UIStroke259.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke259.Parent = TextButton216
    TextButton216.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton217 = Instance.new("TextButton")
    TextButton217.LayoutOrder = 2
    TextButton217.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton217.Text = "meteor  x"
    TextButton217.AutoButtonColor = false
    TextButton217.Font = Enum.Font.GothamBold
    TextButton217.AutomaticSize = Enum.AutomaticSize.X
    TextButton217.Size = UDim2.fromOffset(0, 22)
    TextButton217.BorderSizePixel = 0
    TextButton217.TextSize = 10
    TextButton217.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton217.Parent = Frame202
    local UICorner437 = Instance.new("UICorner")
    UICorner437.CornerRadius = UDim.new(0, 11)
    UICorner437.Parent = TextButton217
    local UIPadding167 = Instance.new("UIPadding")
    UIPadding167.PaddingTop = UDim.new(0, 0)
    UIPadding167.PaddingBottom = UDim.new(0, 0)
    UIPadding167.PaddingLeft = UDim.new(0, 9)
    UIPadding167.PaddingRight = UDim.new(0, 9)
    UIPadding167.Parent = TextButton217
    local UIStroke260 = Instance.new("UIStroke")
    UIStroke260.Thickness = 1
    UIStroke260.Transparency = 0.9
    UIStroke260.Color = Color3.fromRGB(246, 247, 255)
    UIStroke260.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke260.Parent = TextButton217
    TextButton217.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton218 = Instance.new("TextButton")
    TextButton218.LayoutOrder = 3
    TextButton218.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton218.Text = "tornado  x"
    TextButton218.AutoButtonColor = false
    TextButton218.Font = Enum.Font.GothamBold
    TextButton218.AutomaticSize = Enum.AutomaticSize.X
    TextButton218.Size = UDim2.fromOffset(0, 22)
    TextButton218.BorderSizePixel = 0
    TextButton218.TextSize = 10
    TextButton218.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton218.Parent = Frame202
    local UICorner438 = Instance.new("UICorner")
    UICorner438.CornerRadius = UDim.new(0, 11)
    UICorner438.Parent = TextButton218
    local UIPadding168 = Instance.new("UIPadding")
    UIPadding168.PaddingTop = UDim.new(0, 0)
    UIPadding168.PaddingBottom = UDim.new(0, 0)
    UIPadding168.PaddingLeft = UDim.new(0, 9)
    UIPadding168.PaddingRight = UDim.new(0, 9)
    UIPadding168.Parent = TextButton218
    local UIStroke261 = Instance.new("UIStroke")
    UIStroke261.Thickness = 1
    UIStroke261.Transparency = 0.9
    UIStroke261.Color = Color3.fromRGB(246, 247, 255)
    UIStroke261.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke261.Parent = TextButton218
    TextButton218.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton219 = Instance.new("TextButton")
    TextButton219.LayoutOrder = 4
    TextButton219.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton219.Text = "vfx  x"
    TextButton219.AutoButtonColor = false
    TextButton219.Font = Enum.Font.GothamBold
    TextButton219.AutomaticSize = Enum.AutomaticSize.X
    TextButton219.Size = UDim2.fromOffset(0, 22)
    TextButton219.BorderSizePixel = 0
    TextButton219.TextSize = 10
    TextButton219.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton219.Parent = Frame202
    local UICorner439 = Instance.new("UICorner")
    UICorner439.CornerRadius = UDim.new(0, 11)
    UICorner439.Parent = TextButton219
    local UIPadding169 = Instance.new("UIPadding")
    UIPadding169.PaddingTop = UDim.new(0, 0)
    UIPadding169.PaddingBottom = UDim.new(0, 0)
    UIPadding169.PaddingLeft = UDim.new(0, 9)
    UIPadding169.PaddingRight = UDim.new(0, 9)
    UIPadding169.Parent = TextButton219
    local UIStroke262 = Instance.new("UIStroke")
    UIStroke262.Thickness = 1
    UIStroke262.Transparency = 0.9
    UIStroke262.Color = Color3.fromRGB(246, 247, 255)
    UIStroke262.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke262.Parent = TextButton219
    TextButton219.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton220 = Instance.new("TextButton")
    TextButton220.LayoutOrder = 5
    TextButton220.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton220.Text = "firework  x"
    TextButton220.AutoButtonColor = false
    TextButton220.Font = Enum.Font.GothamBold
    TextButton220.AutomaticSize = Enum.AutomaticSize.X
    TextButton220.Size = UDim2.fromOffset(0, 22)
    TextButton220.BorderSizePixel = 0
    TextButton220.TextSize = 10
    TextButton220.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton220.Parent = Frame202
    local UICorner440 = Instance.new("UICorner")
    UICorner440.CornerRadius = UDim.new(0, 11)
    UICorner440.Parent = TextButton220
    local UIPadding170 = Instance.new("UIPadding")
    UIPadding170.PaddingTop = UDim.new(0, 0)
    UIPadding170.PaddingBottom = UDim.new(0, 0)
    UIPadding170.PaddingLeft = UDim.new(0, 9)
    UIPadding170.PaddingRight = UDim.new(0, 9)
    UIPadding170.Parent = TextButton220
    local UIStroke263 = Instance.new("UIStroke")
    UIStroke263.Thickness = 1
    UIStroke263.Transparency = 0.9
    UIStroke263.Color = Color3.fromRGB(246, 247, 255)
    UIStroke263.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke263.Parent = TextButton220
    TextButton220.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton221 = Instance.new("TextButton")
    TextButton221.LayoutOrder = 6
    TextButton221.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton221.Text = "comet  x"
    TextButton221.AutoButtonColor = false
    TextButton221.Font = Enum.Font.GothamBold
    TextButton221.AutomaticSize = Enum.AutomaticSize.X
    TextButton221.Size = UDim2.fromOffset(0, 22)
    TextButton221.BorderSizePixel = 0
    TextButton221.TextSize = 10
    TextButton221.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton221.Parent = Frame202
    local UICorner441 = Instance.new("UICorner")
    UICorner441.CornerRadius = UDim.new(0, 11)
    UICorner441.Parent = TextButton221
    local UIPadding171 = Instance.new("UIPadding")
    UIPadding171.PaddingTop = UDim.new(0, 0)
    UIPadding171.PaddingBottom = UDim.new(0, 0)
    UIPadding171.PaddingLeft = UDim.new(0, 9)
    UIPadding171.PaddingRight = UDim.new(0, 9)
    UIPadding171.Parent = TextButton221
    local UIStroke264 = Instance.new("UIStroke")
    UIStroke264.Thickness = 1
    UIStroke264.Transparency = 0.9
    UIStroke264.Color = Color3.fromRGB(246, 247, 255)
    UIStroke264.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke264.Parent = TextButton221
    TextButton221.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton222 = Instance.new("TextButton")
    TextButton222.LayoutOrder = 7
    TextButton222.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton222.Text = "eclipse  x"
    TextButton222.AutoButtonColor = false
    TextButton222.Font = Enum.Font.GothamBold
    TextButton222.AutomaticSize = Enum.AutomaticSize.X
    TextButton222.Size = UDim2.fromOffset(0, 22)
    TextButton222.BorderSizePixel = 0
    TextButton222.TextSize = 10
    TextButton222.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton222.Parent = Frame202
    local UICorner442 = Instance.new("UICorner")
    UICorner442.CornerRadius = UDim.new(0, 11)
    UICorner442.Parent = TextButton222
    local UIPadding172 = Instance.new("UIPadding")
    UIPadding172.PaddingTop = UDim.new(0, 0)
    UIPadding172.PaddingBottom = UDim.new(0, 0)
    UIPadding172.PaddingLeft = UDim.new(0, 9)
    UIPadding172.PaddingRight = UDim.new(0, 9)
    UIPadding172.Parent = TextButton222
    local UIStroke265 = Instance.new("UIStroke")
    UIStroke265.Thickness = 1
    UIStroke265.Transparency = 0.9
    UIStroke265.Color = Color3.fromRGB(246, 247, 255)
    UIStroke265.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke265.Parent = TextButton222
    TextButton222.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton223 = Instance.new("TextButton")
    TextButton223.LayoutOrder = 8
    TextButton223.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton223.Text = "effect  x"
    TextButton223.AutoButtonColor = false
    TextButton223.Font = Enum.Font.GothamBold
    TextButton223.AutomaticSize = Enum.AutomaticSize.X
    TextButton223.Size = UDim2.fromOffset(0, 22)
    TextButton223.BorderSizePixel = 0
    TextButton223.TextSize = 10
    TextButton223.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton223.Parent = Frame202
    local UICorner443 = Instance.new("UICorner")
    UICorner443.CornerRadius = UDim.new(0, 11)
    UICorner443.Parent = TextButton223
    local UIPadding173 = Instance.new("UIPadding")
    UIPadding173.PaddingTop = UDim.new(0, 0)
    UIPadding173.PaddingBottom = UDim.new(0, 0)
    UIPadding173.PaddingLeft = UDim.new(0, 9)
    UIPadding173.PaddingRight = UDim.new(0, 9)
    UIPadding173.Parent = TextButton223
    local UIStroke266 = Instance.new("UIStroke")
    UIStroke266.Thickness = 1
    UIStroke266.Transparency = 0.9
    UIStroke266.Color = Color3.fromRGB(246, 247, 255)
    UIStroke266.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke266.Parent = TextButton223
    TextButton223.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
end)
local TextButton55 = Instance.new("TextButton")
TextButton55.LayoutOrder = 16
TextButton55.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton55.Text = "effect  x"
TextButton55.AutoButtonColor = false
TextButton55.Font = Enum.Font.GothamBold
TextButton55.AutomaticSize = Enum.AutomaticSize.X
TextButton55.Size = UDim2.fromOffset(0, 22)
TextButton55.BorderSizePixel = 0
TextButton55.TextSize = 10
TextButton55.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton55.Parent = Frame202
local UICorner207 = Instance.new("UICorner")
UICorner207.CornerRadius = UDim.new(0, 11)
UICorner207.Parent = TextButton55
local UIPadding24 = Instance.new("UIPadding")
UIPadding24.PaddingTop = UDim.new(0, 0)
UIPadding24.PaddingBottom = UDim.new(0, 0)
UIPadding24.PaddingLeft = UDim.new(0, 9)
UIPadding24.PaddingRight = UDim.new(0, 9)
UIPadding24.Parent = TextButton55
local UIStroke83 = Instance.new("UIStroke")
UIStroke83.Thickness = 1
UIStroke83.Transparency = 0.9
UIStroke83.Color = Color3.fromRGB(246, 247, 255)
UIStroke83.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke83.Parent = TextButton55
TextButton55.MouseButton1Click:Connect(function()
    Frame202:GetChildren()
    TextButton216:Destroy()
    TextButton217:Destroy()
    TextButton218:Destroy()
    TextButton219:Destroy()
    TextButton220:Destroy()
    TextButton221:Destroy()
    TextButton222:Destroy()
    TextButton223:Destroy()
    local TextButton224 = Instance.new("TextButton")
    TextButton224.LayoutOrder = 1
    TextButton224.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton224.Text = "admin  x"
    TextButton224.AutoButtonColor = false
    TextButton224.Font = Enum.Font.GothamBold
    TextButton224.AutomaticSize = Enum.AutomaticSize.X
    TextButton224.Size = UDim2.fromOffset(0, 22)
    TextButton224.BorderSizePixel = 0
    TextButton224.TextSize = 10
    TextButton224.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton224.Parent = Frame202
    local UICorner444 = Instance.new("UICorner")
    UICorner444.CornerRadius = UDim.new(0, 11)
    UICorner444.Parent = TextButton224
    local UIPadding174 = Instance.new("UIPadding")
    UIPadding174.PaddingTop = UDim.new(0, 0)
    UIPadding174.PaddingBottom = UDim.new(0, 0)
    UIPadding174.PaddingLeft = UDim.new(0, 9)
    UIPadding174.PaddingRight = UDim.new(0, 9)
    UIPadding174.Parent = TextButton224
    local UIStroke267 = Instance.new("UIStroke")
    UIStroke267.Thickness = 1
    UIStroke267.Transparency = 0.9
    UIStroke267.Color = Color3.fromRGB(246, 247, 255)
    UIStroke267.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke267.Parent = TextButton224
    TextButton224.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton225 = Instance.new("TextButton")
    TextButton225.LayoutOrder = 2
    TextButton225.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton225.Text = "meteor  x"
    TextButton225.AutoButtonColor = false
    TextButton225.Font = Enum.Font.GothamBold
    TextButton225.AutomaticSize = Enum.AutomaticSize.X
    TextButton225.Size = UDim2.fromOffset(0, 22)
    TextButton225.BorderSizePixel = 0
    TextButton225.TextSize = 10
    TextButton225.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton225.Parent = Frame202
    local UICorner445 = Instance.new("UICorner")
    UICorner445.CornerRadius = UDim.new(0, 11)
    UICorner445.Parent = TextButton225
    local UIPadding175 = Instance.new("UIPadding")
    UIPadding175.PaddingTop = UDim.new(0, 0)
    UIPadding175.PaddingBottom = UDim.new(0, 0)
    UIPadding175.PaddingLeft = UDim.new(0, 9)
    UIPadding175.PaddingRight = UDim.new(0, 9)
    UIPadding175.Parent = TextButton225
    local UIStroke268 = Instance.new("UIStroke")
    UIStroke268.Thickness = 1
    UIStroke268.Transparency = 0.9
    UIStroke268.Color = Color3.fromRGB(246, 247, 255)
    UIStroke268.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke268.Parent = TextButton225
    TextButton225.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton226 = Instance.new("TextButton")
    TextButton226.LayoutOrder = 3
    TextButton226.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton226.Text = "tornado  x"
    TextButton226.AutoButtonColor = false
    TextButton226.Font = Enum.Font.GothamBold
    TextButton226.AutomaticSize = Enum.AutomaticSize.X
    TextButton226.Size = UDim2.fromOffset(0, 22)
    TextButton226.BorderSizePixel = 0
    TextButton226.TextSize = 10
    TextButton226.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton226.Parent = Frame202
    local UICorner446 = Instance.new("UICorner")
    UICorner446.CornerRadius = UDim.new(0, 11)
    UICorner446.Parent = TextButton226
    local UIPadding176 = Instance.new("UIPadding")
    UIPadding176.PaddingTop = UDim.new(0, 0)
    UIPadding176.PaddingBottom = UDim.new(0, 0)
    UIPadding176.PaddingLeft = UDim.new(0, 9)
    UIPadding176.PaddingRight = UDim.new(0, 9)
    UIPadding176.Parent = TextButton226
    local UIStroke269 = Instance.new("UIStroke")
    UIStroke269.Thickness = 1
    UIStroke269.Transparency = 0.9
    UIStroke269.Color = Color3.fromRGB(246, 247, 255)
    UIStroke269.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke269.Parent = TextButton226
    TextButton226.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton227 = Instance.new("TextButton")
    TextButton227.LayoutOrder = 4
    TextButton227.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton227.Text = "vfx  x"
    TextButton227.AutoButtonColor = false
    TextButton227.Font = Enum.Font.GothamBold
    TextButton227.AutomaticSize = Enum.AutomaticSize.X
    TextButton227.Size = UDim2.fromOffset(0, 22)
    TextButton227.BorderSizePixel = 0
    TextButton227.TextSize = 10
    TextButton227.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton227.Parent = Frame202
    local UICorner447 = Instance.new("UICorner")
    UICorner447.CornerRadius = UDim.new(0, 11)
    UICorner447.Parent = TextButton227
    local UIPadding177 = Instance.new("UIPadding")
    UIPadding177.PaddingTop = UDim.new(0, 0)
    UIPadding177.PaddingBottom = UDim.new(0, 0)
    UIPadding177.PaddingLeft = UDim.new(0, 9)
    UIPadding177.PaddingRight = UDim.new(0, 9)
    UIPadding177.Parent = TextButton227
    local UIStroke270 = Instance.new("UIStroke")
    UIStroke270.Thickness = 1
    UIStroke270.Transparency = 0.9
    UIStroke270.Color = Color3.fromRGB(246, 247, 255)
    UIStroke270.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke270.Parent = TextButton227
    TextButton227.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton228 = Instance.new("TextButton")
    TextButton228.LayoutOrder = 5
    TextButton228.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton228.Text = "firework  x"
    TextButton228.AutoButtonColor = false
    TextButton228.Font = Enum.Font.GothamBold
    TextButton228.AutomaticSize = Enum.AutomaticSize.X
    TextButton228.Size = UDim2.fromOffset(0, 22)
    TextButton228.BorderSizePixel = 0
    TextButton228.TextSize = 10
    TextButton228.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton228.Parent = Frame202
    local UICorner448 = Instance.new("UICorner")
    UICorner448.CornerRadius = UDim.new(0, 11)
    UICorner448.Parent = TextButton228
    local UIPadding178 = Instance.new("UIPadding")
    UIPadding178.PaddingTop = UDim.new(0, 0)
    UIPadding178.PaddingBottom = UDim.new(0, 0)
    UIPadding178.PaddingLeft = UDim.new(0, 9)
    UIPadding178.PaddingRight = UDim.new(0, 9)
    UIPadding178.Parent = TextButton228
    local UIStroke271 = Instance.new("UIStroke")
    UIStroke271.Thickness = 1
    UIStroke271.Transparency = 0.9
    UIStroke271.Color = Color3.fromRGB(246, 247, 255)
    UIStroke271.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke271.Parent = TextButton228
    TextButton228.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton229 = Instance.new("TextButton")
    TextButton229.LayoutOrder = 6
    TextButton229.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton229.Text = "comet  x"
    TextButton229.AutoButtonColor = false
    TextButton229.Font = Enum.Font.GothamBold
    TextButton229.AutomaticSize = Enum.AutomaticSize.X
    TextButton229.Size = UDim2.fromOffset(0, 22)
    TextButton229.BorderSizePixel = 0
    TextButton229.TextSize = 10
    TextButton229.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton229.Parent = Frame202
    local UICorner449 = Instance.new("UICorner")
    UICorner449.CornerRadius = UDim.new(0, 11)
    UICorner449.Parent = TextButton229
    local UIPadding179 = Instance.new("UIPadding")
    UIPadding179.PaddingTop = UDim.new(0, 0)
    UIPadding179.PaddingBottom = UDim.new(0, 0)
    UIPadding179.PaddingLeft = UDim.new(0, 9)
    UIPadding179.PaddingRight = UDim.new(0, 9)
    UIPadding179.Parent = TextButton229
    local UIStroke272 = Instance.new("UIStroke")
    UIStroke272.Thickness = 1
    UIStroke272.Transparency = 0.9
    UIStroke272.Color = Color3.fromRGB(246, 247, 255)
    UIStroke272.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke272.Parent = TextButton229
    TextButton229.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton230 = Instance.new("TextButton")
    TextButton230.LayoutOrder = 7
    TextButton230.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton230.Text = "eclipse  x"
    TextButton230.AutoButtonColor = false
    TextButton230.Font = Enum.Font.GothamBold
    TextButton230.AutomaticSize = Enum.AutomaticSize.X
    TextButton230.Size = UDim2.fromOffset(0, 22)
    TextButton230.BorderSizePixel = 0
    TextButton230.TextSize = 10
    TextButton230.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton230.Parent = Frame202
    local UICorner450 = Instance.new("UICorner")
    UICorner450.CornerRadius = UDim.new(0, 11)
    UICorner450.Parent = TextButton230
    local UIPadding180 = Instance.new("UIPadding")
    UIPadding180.PaddingTop = UDim.new(0, 0)
    UIPadding180.PaddingBottom = UDim.new(0, 0)
    UIPadding180.PaddingLeft = UDim.new(0, 9)
    UIPadding180.PaddingRight = UDim.new(0, 9)
    UIPadding180.Parent = TextButton230
    local UIStroke273 = Instance.new("UIStroke")
    UIStroke273.Thickness = 1
    UIStroke273.Transparency = 0.9
    UIStroke273.Color = Color3.fromRGB(246, 247, 255)
    UIStroke273.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke273.Parent = TextButton230
    TextButton230.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
    local TextButton231 = Instance.new("TextButton")
    TextButton231.LayoutOrder = 8
    TextButton231.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextButton231.Text = "effect  x"
    TextButton231.AutoButtonColor = false
    TextButton231.Font = Enum.Font.GothamBold
    TextButton231.AutomaticSize = Enum.AutomaticSize.X
    TextButton231.Size = UDim2.fromOffset(0, 22)
    TextButton231.BorderSizePixel = 0
    TextButton231.TextSize = 10
    TextButton231.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
    TextButton231.Parent = Frame202
    local UICorner451 = Instance.new("UICorner")
    UICorner451.CornerRadius = UDim.new(0, 11)
    UICorner451.Parent = TextButton231
    local UIPadding181 = Instance.new("UIPadding")
    UIPadding181.PaddingTop = UDim.new(0, 0)
    UIPadding181.PaddingBottom = UDim.new(0, 0)
    UIPadding181.PaddingLeft = UDim.new(0, 9)
    UIPadding181.PaddingRight = UDim.new(0, 9)
    UIPadding181.Parent = TextButton231
    local UIStroke274 = Instance.new("UIStroke")
    UIStroke274.Thickness = 1
    UIStroke274.Transparency = 0.9
    UIStroke274.Color = Color3.fromRGB(246, 247, 255)
    UIStroke274.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke274.Parent = TextButton231
    TextButton231.MouseButton1Click:Connect(function()
        Frame202:GetChildren()
    end)
end)
local Frame203 = Instance.new("Frame")
Frame203.BackgroundTransparency = 1
Frame203.Size = UDim2.new(1, 0, 0, 20)
Frame203.Parent = ScrollingFrame4
TextService:GetTextSize("APPEARANCE", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel79 = Instance.new("TextLabel")
TextLabel79.Font = Enum.Font.GothamBlack
TextLabel79.BackgroundTransparency = 1
TextLabel79.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel79.Text = "APPEARANCE"
TextLabel79.TextSize = 9
TextLabel79.TextXAlignment = Enum.TextXAlignment.Left
TextLabel79.Parent = Frame203
TextLabel79.Size = UDim2.fromOffset(54, 20)
TextLabel79.Position = UDim2.fromOffset(2, 0)
local Frame204 = Instance.new("Frame")
Frame204.Size = UDim2.new(1, -64, 0, 1)
Frame204.BorderSizePixel = 0
Frame204.Position = UDim2.fromOffset(64, 10)
Frame204.Parent = Frame203
Frame204.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient100 = Instance.new("UIGradient")
UIGradient100.Rotation = 0
UIGradient100.Parent = Frame204
UIGradient100.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient100.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local Frame205 = Instance.new("Frame")
Frame205.BackgroundTransparency = 0.1
Frame205.Size = UDim2.new(1, 0, 0, 48)
Frame205.BorderSizePixel = 0
Frame205.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame205.Parent = ScrollingFrame4
local UICorner208 = Instance.new("UICorner")
UICorner208.CornerRadius = UDim.new(0, 12)
UICorner208.Parent = Frame205
local UIStroke84 = Instance.new("UIStroke")
UIStroke84.Thickness = 1
UIStroke84.Transparency = 0.92
UIStroke84.Color = Color3.fromRGB(246, 247, 255)
UIStroke84.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke84.Parent = Frame205
local Frame206 = Instance.new("Frame")
Frame206.Size = UDim2.new(0, 3, 1, -18)
Frame206.BorderSizePixel = 0
Frame206.Position = UDim2.fromOffset(0, 9)
Frame206.Parent = Frame205
local UICorner209 = Instance.new("UICorner")
UICorner209.CornerRadius = UDim.new(0, 2)
UICorner209.Parent = Frame206
Frame206.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient101 = Instance.new("UIGradient")
UIGradient101.Rotation = 90
UIGradient101.Parent = Frame206
UIGradient101.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel80 = Instance.new("TextLabel")
TextLabel80.Font = Enum.Font.GothamBold
TextLabel80.BackgroundTransparency = 1
TextLabel80.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel80.Text = "UI SIZE"
TextLabel80.TextSize = 10
TextLabel80.TextXAlignment = Enum.TextXAlignment.Left
TextLabel80.Parent = Frame205
TextLabel80.Size = UDim2.new(0.6, 0, 0, 14)
TextLabel80.Position = UDim2.fromOffset(14, 6)
local TextLabel81 = Instance.new("TextLabel")
TextLabel81.Font = Enum.Font.GothamBlack
TextLabel81.BackgroundTransparency = 1
TextLabel81.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel81.Text = ""
TextLabel81.TextSize = 11
TextLabel81.TextXAlignment = Enum.TextXAlignment.Right
TextLabel81.Parent = Frame205
TextLabel81.Size = UDim2.new(0.6, 0, 0, 14)
TextLabel81.Position = UDim2.new(0.4, -12, 0, 6)
local Frame207 = Instance.new("Frame")
Frame207.Position = UDim2.fromOffset(16, 31)
Frame207.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame207.BorderSizePixel = 0
Frame207.Size = UDim2.new(1, -32, 0, 6)
Frame207.Parent = Frame205
local UICorner210 = Instance.new("UICorner")
UICorner210.CornerRadius = UDim.new(0, 3)
UICorner210.Parent = Frame207
local Frame208 = Instance.new("Frame")
Frame208.BorderSizePixel = 0
Frame208.Size = UDim2.new(0.5, 0, 1, 0)
Frame208.Parent = Frame207
local UICorner211 = Instance.new("UICorner")
UICorner211.CornerRadius = UDim.new(0, 3)
UICorner211.Parent = Frame208
Frame208.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient102 = Instance.new("UIGradient")
UIGradient102.Rotation = 0
UIGradient102.Parent = Frame208
UIGradient102.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame209 = Instance.new("Frame")
Frame209.AnchorPoint = Vector2.new(0.5, 0.5)
Frame209.Position = UDim2.new(0.5, 0, 0.5, 0)
Frame209.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame209.BorderSizePixel = 0
Frame209.Size = UDim2.fromOffset(14, 14)
Frame209.Parent = Frame207
local UICorner212 = Instance.new("UICorner")
UICorner212.CornerRadius = UDim.new(0, 7)
UICorner212.Parent = Frame209
local UIStroke85 = Instance.new("UIStroke")
UIStroke85.Thickness = 3
UIStroke85.Transparency = 0.6
UIStroke85.Color = Color3.fromRGB(246, 247, 255)
UIStroke85.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke85.Parent = Frame209
UIStroke85.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame208.Size = UDim2.new(0.53333333333333333, 0, 1, 0)
Frame209.Position = UDim2.new(0.53333333333333333, 0, 0.5, 0)
TextLabel81.Text = "100%"
local TextButton56 = Instance.new("TextButton")
TextButton56.BackgroundTransparency = 1
TextButton56.Position = UDim2.fromOffset(6, 22)
TextButton56.Text = ""
TextButton56.ZIndex = 6
TextButton56.Size = UDim2.new(1, -12, 0, 24)
TextButton56.Parent = Frame205
TextButton56.InputBegan:Connect(function(input4, gameProcessed4)
end)
UserInputService.InputChanged:Connect(function(input5, gameProcessed5)
end)
UserInputService.InputEnded:Connect(function(input6, gameProcessed6)
end)
local Frame210 = Instance.new("Frame")
Frame210.BackgroundTransparency = 0.1
Frame210.Size = UDim2.new(1, 0, 0, 48)
Frame210.BorderSizePixel = 0
Frame210.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame210.Parent = ScrollingFrame4
local UICorner213 = Instance.new("UICorner")
UICorner213.CornerRadius = UDim.new(0, 12)
UICorner213.Parent = Frame210
local UIStroke86 = Instance.new("UIStroke")
UIStroke86.Thickness = 1
UIStroke86.Transparency = 0.92
UIStroke86.Color = Color3.fromRGB(246, 247, 255)
UIStroke86.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke86.Parent = Frame210
local Frame211 = Instance.new("Frame")
Frame211.Size = UDim2.new(0, 3, 1, -18)
Frame211.BorderSizePixel = 0
Frame211.Position = UDim2.fromOffset(0, 9)
Frame211.Parent = Frame210
local UICorner214 = Instance.new("UICorner")
UICorner214.CornerRadius = UDim.new(0, 2)
UICorner214.Parent = Frame211
Frame211.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient103 = Instance.new("UIGradient")
UIGradient103.Rotation = 90
UIGradient103.Parent = Frame211
UIGradient103.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel82 = Instance.new("TextLabel")
TextLabel82.Font = Enum.Font.GothamBold
TextLabel82.BackgroundTransparency = 1
TextLabel82.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel82.Text = "ACCENT COLOR"
TextLabel82.TextSize = 10
TextLabel82.TextXAlignment = Enum.TextXAlignment.Left
TextLabel82.Parent = Frame210
TextLabel82.Size = UDim2.new(0.6, 0, 0, 14)
TextLabel82.Position = UDim2.fromOffset(14, 6)
local TextLabel83 = Instance.new("TextLabel")
TextLabel83.Font = Enum.Font.GothamBlack
TextLabel83.BackgroundTransparency = 1
TextLabel83.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel83.Text = ""
TextLabel83.TextSize = 11
TextLabel83.TextXAlignment = Enum.TextXAlignment.Right
TextLabel83.Parent = Frame210
TextLabel83.Size = UDim2.new(0.6, 0, 0, 14)
TextLabel83.Position = UDim2.new(0.4, -12, 0, 6)
local Frame212 = Instance.new("Frame")
Frame212.Position = UDim2.fromOffset(16, 31)
Frame212.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame212.BorderSizePixel = 0
Frame212.Size = UDim2.new(1, -32, 0, 6)
Frame212.Parent = Frame210
local UICorner215 = Instance.new("UICorner")
UICorner215.CornerRadius = UDim.new(0, 3)
UICorner215.Parent = Frame212
local Frame213 = Instance.new("Frame")
Frame213.BorderSizePixel = 0
Frame213.Size = UDim2.new(0.5, 0, 1, 0)
Frame213.Parent = Frame212
local UICorner216 = Instance.new("UICorner")
UICorner216.CornerRadius = UDim.new(0, 3)
UICorner216.Parent = Frame213
Frame213.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient104 = Instance.new("UIGradient")
UIGradient104.Rotation = 0
UIGradient104.Parent = Frame213
UIGradient104.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame214 = Instance.new("Frame")
Frame214.AnchorPoint = Vector2.new(0.5, 0.5)
Frame214.Position = UDim2.new(0.5, 0, 0.5, 0)
Frame214.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame214.BorderSizePixel = 0
Frame214.Size = UDim2.fromOffset(14, 14)
Frame214.Parent = Frame212
local UICorner217 = Instance.new("UICorner")
UICorner217.CornerRadius = UDim.new(0, 7)
UICorner217.Parent = Frame214
local UIStroke87 = Instance.new("UIStroke")
UIStroke87.Thickness = 3
UIStroke87.Transparency = 0.6
UIStroke87.Color = Color3.fromRGB(246, 247, 255)
UIStroke87.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke87.Parent = Frame214
UIStroke87.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame213.Size = UDim2.new(0.52, 0, 1, 0)
Frame214.Position = UDim2.new(0.52, 0, 0.5, 0)
TextLabel83.Text = "187d"
local TextButton57 = Instance.new("TextButton")
TextButton57.BackgroundTransparency = 1
TextButton57.Position = UDim2.fromOffset(6, 22)
TextButton57.Text = ""
TextButton57.ZIndex = 6
TextButton57.Size = UDim2.new(1, -12, 0, 24)
TextButton57.Parent = Frame210
TextButton57.InputBegan:Connect(function(input7, gameProcessed7)
end)
UserInputService.InputChanged:Connect(function(input8, gameProcessed8)
end)
UserInputService.InputEnded:Connect(function(input9, gameProcessed9)
end)
local Frame215 = Instance.new("Frame")
Frame215.BackgroundTransparency = 0.1
Frame215.Size = UDim2.new(1, 0, 0, 46)
Frame215.BorderSizePixel = 0
Frame215.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame215.Parent = ScrollingFrame4
local UICorner218 = Instance.new("UICorner")
UICorner218.CornerRadius = UDim.new(0, 12)
UICorner218.Parent = Frame215
local UIStroke88 = Instance.new("UIStroke")
UIStroke88.Thickness = 1
UIStroke88.Transparency = 0.92
UIStroke88.Color = Color3.fromRGB(246, 247, 255)
UIStroke88.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke88.Parent = Frame215
local Frame216 = Instance.new("Frame")
Frame216.Size = UDim2.new(0, 3, 1, -18)
Frame216.BorderSizePixel = 0
Frame216.Position = UDim2.fromOffset(0, 9)
Frame216.Parent = Frame215
local UICorner219 = Instance.new("UICorner")
UICorner219.CornerRadius = UDim.new(0, 2)
UICorner219.Parent = Frame216
Frame216.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient105 = Instance.new("UIGradient")
UIGradient105.Rotation = 90
UIGradient105.Parent = Frame216
UIGradient105.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextButton58 = Instance.new("TextButton")
TextButton58.BackgroundColor3 = Color3.fromHSV(0, 0.6, 1)
TextButton58.Size = UDim2.fromOffset(26, 26)
TextButton58.Position = UDim2.fromOffset(18, 10)
TextButton58.Text = ""
TextButton58.BorderSizePixel = 0
TextButton58.AutoButtonColor = false
TextButton58.Parent = Frame215
local UICorner220 = Instance.new("UICorner")
UICorner220.CornerRadius = UDim.new(0, 13)
UICorner220.Parent = TextButton58
local UIStroke89 = Instance.new("UIStroke")
UIStroke89.Thickness = 1.5
UIStroke89.Transparency = 0.6
UIStroke89.Color = Color3.fromRGB(246, 247, 255)
UIStroke89.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke89.Parent = TextButton58
local UIScale19 = TextButton58:FindFirstChildOfClass("UIScale")
local tween307 = TweenService:Create(UIScale19, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.18 })
tween307:Play()
end)
local tween308 = TweenService:Create(UIScale19, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween308:Play()
end)
TextButton58.MouseButton1Down:Connect(function(x18, y18)
    local tween309 = TweenService:Create(UIScale19, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween309:Play()
end)
local tween310 = TweenService:Create(UIScale19, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.18 })
tween310:Play()
end)
TextButton58.MouseButton1Click:Connect(function()
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 0.55, 1)), ColorSequenceKeypoint.new(0.35, Color3.fromHSV(0.1, 0.6, 1)), ColorSequenceKeypoint.new(0.7, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(1, Color3.fromHSV(0, 0.55, 1)) })
    Frame4.BackgroundColor3 = Color3.fromHSV(0, 0.55, 1)
    Frame5.BackgroundColor3 = Color3.fromHSV(0.1, 0.6, 1)
    Frame6.BackgroundColor3 = Color3.fromHSV(0, 0.55, 1)
    UIGradient3.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient4.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromRGB(246, 247, 255))
    UIStroke3.Color = Color3.fromHSV(0, 0.55, 1)
    UIGradient5.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0, 0.55, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(246, 247, 255)) })
    UIGradient6.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient7.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient8.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIStroke14.Color = Color3.fromHSV(0, 0.55, 1)
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromHSV(0, 0.55, 1)
    ScrollingFrame2.ScrollBarImageColor3 = Color3.fromHSV(0, 0.55, 1)
    ScrollingFrame3.ScrollBarImageColor3 = Color3.fromHSV(0, 0.55, 1)
    ScrollingFrame4.ScrollBarImageColor3 = Color3.fromHSV(0, 0.55, 1)
    UIGradient9.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient10.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient11.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient12.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient13.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient14.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient15.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient16.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    TextLabel24.TextColor3 = Color3.fromHSV(0, 0.55, 1)
    UIGradient17.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient17.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient18.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient18.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient19.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame59.BackgroundTransparency = 0
    UIStroke21.Color = Color3.fromHSV(0, 0.55, 1)
    Frame60.BackgroundColor3 = Color3.fromHSV(0, 0.55, 1)
    Frame61.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke21.Transparency = 0.55
    UIGradient20.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame63.BackgroundTransparency = 0.85
    UIStroke23.Color = Color3.fromHSV(0, 0.55, 1)
    Frame64.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame65.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke23.Transparency = 1
    UIGradient21.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame67.BackgroundTransparency = 0.85
    UIStroke25.Color = Color3.fromHSV(0, 0.55, 1)
    Frame68.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame69.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke25.Transparency = 1
    UIGradient22.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame71.BackgroundTransparency = 0.85
    UIStroke27.Color = Color3.fromHSV(0, 0.55, 1)
    Frame72.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame73.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke27.Transparency = 1
    UIGradient23.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame75.BackgroundTransparency = 0.85
    UIStroke29.Color = Color3.fromHSV(0, 0.55, 1)
    Frame76.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame77.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke29.Transparency = 1
    UIGradient24.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient25.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient26.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient26.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton19.BackgroundColor3 = Color3.fromHSV(0, 0.55, 1)
    UIGradient28.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient28.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient29.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient30.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient31.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient32.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient33.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient34.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient35.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient36.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient37.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient38.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient39.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient40.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient41.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient42.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient43.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient44.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient45.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient46.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient47.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient48.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient49.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient50.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient51.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient52.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient53.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient54.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient55.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient56.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient57.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient58.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient59.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient60.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient61.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient62.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient63.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient64.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient65.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient66.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient67.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient68.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient69.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient70.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient71.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient72.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient73.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient74.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient75.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient76.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient77.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient78.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient79.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient79.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton22.BackgroundColor3 = Color3.fromHSV(0, 0.55, 1)
    UIGradient81.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient81.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient82.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame146.BackgroundTransparency = 0.85
    UIStroke42.Color = Color3.fromHSV(0, 0.55, 1)
    Frame147.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame148.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke42.Transparency = 1
    UIGradient83.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame150.BackgroundTransparency = 0.85
    UIStroke44.Color = Color3.fromHSV(0, 0.55, 1)
    Frame151.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame152.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke44.Transparency = 1
    UIGradient84.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame154.BackgroundTransparency = 0.85
    UIStroke46.Color = Color3.fromHSV(0, 0.55, 1)
    Frame155.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame156.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke46.Transparency = 1
    UIGradient85.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame158.BackgroundTransparency = 0.85
    UIStroke48.Color = Color3.fromHSV(0, 0.55, 1)
    Frame159.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame160.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke48.Transparency = 1
    UIGradient86.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame162.BackgroundTransparency = 0.85
    UIStroke50.Color = Color3.fromHSV(0, 0.55, 1)
    Frame163.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame164.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke50.Transparency = 1
    UIGradient87.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient87.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient88.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame168.BackgroundTransparency = 0.85
    UIStroke52.Color = Color3.fromHSV(0, 0.55, 1)
    Frame169.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame170.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke52.Transparency = 1
    UIGradient89.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient90.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIStroke54.Color = Color3.fromHSV(0, 0.55, 1)
    UIGradient91.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame177.BackgroundTransparency = 0.85
    UIStroke56.Color = Color3.fromHSV(0, 0.55, 1)
    Frame178.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame179.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke56.Transparency = 1
    UIGradient92.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient92.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient93.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame187.BackgroundTransparency = 0
    UIStroke62.Color = Color3.fromHSV(0, 0.55, 1)
    Frame188.BackgroundColor3 = Color3.fromHSV(0, 0.55, 1)
    Frame189.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke62.Transparency = 0.55
    UIGradient94.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame191.BackgroundTransparency = 0.85
    UIStroke64.Color = Color3.fromHSV(0, 0.55, 1)
    Frame192.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame193.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke64.Transparency = 1
    UIGradient95.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient95.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient96.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    TextButton34.BackgroundColor3 = Color3.fromHSV(0, 0.55, 1)
    TextButton35.BackgroundColor3 = Color3.fromHSV(0, 0.55, 1)
    TextButton36.BackgroundColor3 = Color3.fromHSV(0, 0.55, 1)
    TextButton37.BackgroundColor3 = Color3.fromHSV(0, 0.55, 1)
    UIGradient98.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient98.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton39.BackgroundColor3 = Color3.fromHSV(0, 0.55, 1)
    UIGradient100.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient100.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient101.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient102.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIStroke85.Color = Color3.fromHSV(0, 0.55, 1)
    UIGradient103.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient104.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIStroke87.Color = Color3.fromHSV(0, 0.55, 1)
    UIGradient105.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient106.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient107.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIStroke97.Color = Color3.fromHSV(0, 0.55, 1)
    UIGradient108.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient109.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIStroke99.Color = Color3.fromHSV(0, 0.55, 1)
    UIGradient110.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame228.BackgroundTransparency = 0
    UIStroke101.Color = Color3.fromHSV(0, 0.55, 1)
    Frame229.BackgroundColor3 = Color3.fromHSV(0, 0.55, 1)
    Frame230.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke101.Transparency = 0.55
    UIGradient111.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient111.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient112.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient113.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIStroke103.Color = Color3.fromHSV(0, 0.55, 1)
    UIGradient114.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient114.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient115.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    Frame241.BackgroundTransparency = 0.85
    UIStroke105.Color = Color3.fromHSV(0, 0.55, 1)
    Frame242.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame243.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke105.Transparency = 1
    UIGradient116.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient117.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient117.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient118.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    TextButton72.BackgroundColor3 = Color3.fromHSV(0, 0.55, 1)
    UIGradient120.Color = ColorSequence.new(Color3.fromHSV(0, 0.55, 1), Color3.fromHSV(0.1, 0.6, 1))
    UIGradient120.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton73.BackgroundColor3 = Color3.fromHSV(0, 0.55, 1)
end)
local TextButton59 = Instance.new("TextButton")
TextButton59.BackgroundColor3 = Color3.fromHSV(0.07, 0.6, 1)
TextButton59.Size = UDim2.fromOffset(26, 26)
TextButton59.Position = UDim2.fromOffset(62, 10)
TextButton59.Text = ""
TextButton59.BorderSizePixel = 0
TextButton59.AutoButtonColor = false
TextButton59.Parent = Frame215
local UICorner221 = Instance.new("UICorner")
UICorner221.CornerRadius = UDim.new(0, 13)
UICorner221.Parent = TextButton59
local UIStroke90 = Instance.new("UIStroke")
UIStroke90.Thickness = 1.5
UIStroke90.Transparency = 0.6
UIStroke90.Color = Color3.fromRGB(246, 247, 255)
UIStroke90.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke90.Parent = TextButton59
local UIScale20 = TextButton59:FindFirstChildOfClass("UIScale")
local tween311 = TweenService:Create(UIScale20, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.18 })
tween311:Play()
end)
local tween312 = TweenService:Create(UIScale20, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween312:Play()
end)
TextButton59.MouseButton1Down:Connect(function(x19, y19)
    local tween313 = TweenService:Create(UIScale20, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween313:Play()
end)
local tween314 = TweenService:Create(UIScale20, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.18 })
tween314:Play()
end)
TextButton59.MouseButton1Click:Connect(function()
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromHSV(0.07, 0.55, 1)), ColorSequenceKeypoint.new(0.35, Color3.fromHSV(0.17, 0.6, 1)), ColorSequenceKeypoint.new(0.7, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(1, Color3.fromHSV(0.07, 0.55, 1)) })
    Frame4.BackgroundColor3 = Color3.fromHSV(0.07, 0.55, 1)
    Frame5.BackgroundColor3 = Color3.fromHSV(0.17, 0.6, 1)
    Frame6.BackgroundColor3 = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient3.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient4.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromRGB(246, 247, 255))
    UIStroke3.Color = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient5.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.07, 0.55, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(246, 247, 255)) })
    UIGradient6.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient7.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient8.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIStroke14.Color = Color3.fromHSV(0.07, 0.55, 1)
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromHSV(0.07, 0.55, 1)
    ScrollingFrame2.ScrollBarImageColor3 = Color3.fromHSV(0.07, 0.55, 1)
    ScrollingFrame3.ScrollBarImageColor3 = Color3.fromHSV(0.07, 0.55, 1)
    ScrollingFrame4.ScrollBarImageColor3 = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient9.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient10.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient11.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient12.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient13.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient14.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient15.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient16.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    TextLabel24.TextColor3 = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient17.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient17.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient18.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient18.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient19.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame59.BackgroundTransparency = 0
    UIStroke21.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame60.BackgroundColor3 = Color3.fromHSV(0.07, 0.55, 1)
    Frame61.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke21.Transparency = 0.55
    UIGradient20.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame63.BackgroundTransparency = 0.85
    UIStroke23.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame64.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame65.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke23.Transparency = 1
    UIGradient21.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame67.BackgroundTransparency = 0.85
    UIStroke25.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame68.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame69.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke25.Transparency = 1
    UIGradient22.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame71.BackgroundTransparency = 0.85
    UIStroke27.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame72.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame73.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke27.Transparency = 1
    UIGradient23.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame75.BackgroundTransparency = 0.85
    UIStroke29.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame76.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame77.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke29.Transparency = 1
    UIGradient24.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient25.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient26.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient26.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton19.BackgroundColor3 = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient28.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient28.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient29.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient30.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient31.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient32.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient33.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient34.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient35.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient36.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient37.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient38.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient39.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient40.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient41.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient42.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient43.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient44.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient45.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient46.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient47.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient48.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient49.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient50.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient51.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient52.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient53.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient54.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient55.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient56.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient57.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient58.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient59.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient60.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient61.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient62.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient63.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient64.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient65.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient66.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient67.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient68.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient69.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient70.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient71.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient72.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient73.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient74.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient75.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient76.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient77.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient78.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient79.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient79.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton22.BackgroundColor3 = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient81.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient81.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient82.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame146.BackgroundTransparency = 0.85
    UIStroke42.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame147.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame148.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke42.Transparency = 1
    UIGradient83.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame150.BackgroundTransparency = 0.85
    UIStroke44.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame151.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame152.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke44.Transparency = 1
    UIGradient84.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame154.BackgroundTransparency = 0.85
    UIStroke46.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame155.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame156.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke46.Transparency = 1
    UIGradient85.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame158.BackgroundTransparency = 0.85
    UIStroke48.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame159.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame160.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke48.Transparency = 1
    UIGradient86.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame162.BackgroundTransparency = 0.85
    UIStroke50.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame163.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame164.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke50.Transparency = 1
    UIGradient87.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient87.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient88.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame168.BackgroundTransparency = 0.85
    UIStroke52.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame169.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame170.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke52.Transparency = 1
    UIGradient89.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient90.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIStroke54.Color = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient91.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame177.BackgroundTransparency = 0.85
    UIStroke56.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame178.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame179.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke56.Transparency = 1
    UIGradient92.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient92.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient93.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame187.BackgroundTransparency = 0
    UIStroke62.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame188.BackgroundColor3 = Color3.fromHSV(0.07, 0.55, 1)
    Frame189.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke62.Transparency = 0.55
    UIGradient94.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame191.BackgroundTransparency = 0.85
    UIStroke64.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame192.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame193.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke64.Transparency = 1
    UIGradient95.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient95.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient96.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    TextButton34.BackgroundColor3 = Color3.fromHSV(0.07, 0.55, 1)
    TextButton35.BackgroundColor3 = Color3.fromHSV(0.07, 0.55, 1)
    TextButton36.BackgroundColor3 = Color3.fromHSV(0.07, 0.55, 1)
    TextButton37.BackgroundColor3 = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient98.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient98.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton39.BackgroundColor3 = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient100.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient100.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient101.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient102.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIStroke85.Color = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient103.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient104.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIStroke87.Color = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient105.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient106.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient107.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIStroke97.Color = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient108.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient109.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIStroke99.Color = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient110.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame228.BackgroundTransparency = 0
    UIStroke101.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame229.BackgroundColor3 = Color3.fromHSV(0.07, 0.55, 1)
    Frame230.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke101.Transparency = 0.55
    UIGradient111.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient111.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient112.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient113.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIStroke103.Color = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient114.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient114.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient115.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    Frame241.BackgroundTransparency = 0.85
    UIStroke105.Color = Color3.fromHSV(0.07, 0.55, 1)
    Frame242.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame243.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke105.Transparency = 1
    UIGradient116.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient117.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient117.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient118.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    TextButton72.BackgroundColor3 = Color3.fromHSV(0.07, 0.55, 1)
    UIGradient120.Color = ColorSequence.new(Color3.fromHSV(0.07, 0.55, 1), Color3.fromHSV(0.17, 0.6, 1))
    UIGradient120.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton73.BackgroundColor3 = Color3.fromHSV(0.07, 0.55, 1)
end)
local TextButton60 = Instance.new("TextButton")
TextButton60.BackgroundColor3 = Color3.fromHSV(0.15, 0.6, 1)
TextButton60.Size = UDim2.fromOffset(26, 26)
TextButton60.Position = UDim2.fromOffset(106, 10)
TextButton60.Text = ""
TextButton60.BorderSizePixel = 0
TextButton60.AutoButtonColor = false
TextButton60.Parent = Frame215
local UICorner222 = Instance.new("UICorner")
UICorner222.CornerRadius = UDim.new(0, 13)
UICorner222.Parent = TextButton60
local UIStroke91 = Instance.new("UIStroke")
UIStroke91.Thickness = 1.5
UIStroke91.Transparency = 0.6
UIStroke91.Color = Color3.fromRGB(246, 247, 255)
UIStroke91.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke91.Parent = TextButton60
local UIScale21 = TextButton60:FindFirstChildOfClass("UIScale")
local tween315 = TweenService:Create(UIScale21, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.18 })
tween315:Play()
end)
local tween316 = TweenService:Create(UIScale21, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween316:Play()
end)
TextButton60.MouseButton1Down:Connect(function(x20, y20)
    local tween317 = TweenService:Create(UIScale21, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween317:Play()
end)
local tween318 = TweenService:Create(UIScale21, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.18 })
tween318:Play()
end)
TextButton60.MouseButton1Click:Connect(function()
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromHSV(0.15, 0.55, 1)), ColorSequenceKeypoint.new(0.35, Color3.fromHSV(0.25, 0.6, 1)), ColorSequenceKeypoint.new(0.7, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(1, Color3.fromHSV(0.15, 0.55, 1)) })
    Frame4.BackgroundColor3 = Color3.fromHSV(0.15, 0.55, 1)
    Frame5.BackgroundColor3 = Color3.fromHSV(0.25, 0.6, 1)
    Frame6.BackgroundColor3 = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient3.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient4.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromRGB(246, 247, 255))
    UIStroke3.Color = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient5.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.15, 0.55, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(246, 247, 255)) })
    UIGradient6.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient7.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient8.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIStroke14.Color = Color3.fromHSV(0.15, 0.55, 1)
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromHSV(0.15, 0.55, 1)
    ScrollingFrame2.ScrollBarImageColor3 = Color3.fromHSV(0.15, 0.55, 1)
    ScrollingFrame3.ScrollBarImageColor3 = Color3.fromHSV(0.15, 0.55, 1)
    ScrollingFrame4.ScrollBarImageColor3 = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient9.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient10.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient11.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient12.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient13.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient14.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient15.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient16.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    TextLabel24.TextColor3 = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient17.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient17.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient18.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient18.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient19.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame59.BackgroundTransparency = 0
    UIStroke21.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame60.BackgroundColor3 = Color3.fromHSV(0.15, 0.55, 1)
    Frame61.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke21.Transparency = 0.55
    UIGradient20.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame63.BackgroundTransparency = 0.85
    UIStroke23.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame64.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame65.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke23.Transparency = 1
    UIGradient21.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame67.BackgroundTransparency = 0.85
    UIStroke25.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame68.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame69.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke25.Transparency = 1
    UIGradient22.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame71.BackgroundTransparency = 0.85
    UIStroke27.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame72.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame73.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke27.Transparency = 1
    UIGradient23.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame75.BackgroundTransparency = 0.85
    UIStroke29.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame76.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame77.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke29.Transparency = 1
    UIGradient24.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient25.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient26.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient26.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton19.BackgroundColor3 = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient28.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient28.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient29.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient30.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient31.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient32.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient33.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient34.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient35.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient36.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient37.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient38.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient39.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient40.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient41.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient42.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient43.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient44.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient45.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient46.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient47.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient48.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient49.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient50.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient51.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient52.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient53.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient54.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient55.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient56.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient57.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient58.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient59.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient60.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient61.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient62.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient63.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient64.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient65.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient66.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient67.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient68.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient69.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient70.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient71.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient72.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient73.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient74.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient75.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient76.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient77.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient78.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient79.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient79.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton22.BackgroundColor3 = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient81.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient81.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient82.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame146.BackgroundTransparency = 0.85
    UIStroke42.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame147.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame148.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke42.Transparency = 1
    UIGradient83.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame150.BackgroundTransparency = 0.85
    UIStroke44.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame151.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame152.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke44.Transparency = 1
    UIGradient84.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame154.BackgroundTransparency = 0.85
    UIStroke46.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame155.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame156.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke46.Transparency = 1
    UIGradient85.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame158.BackgroundTransparency = 0.85
    UIStroke48.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame159.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame160.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke48.Transparency = 1
    UIGradient86.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame162.BackgroundTransparency = 0.85
    UIStroke50.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame163.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame164.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke50.Transparency = 1
    UIGradient87.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient87.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient88.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame168.BackgroundTransparency = 0.85
    UIStroke52.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame169.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame170.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke52.Transparency = 1
    UIGradient89.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient90.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIStroke54.Color = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient91.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame177.BackgroundTransparency = 0.85
    UIStroke56.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame178.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame179.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke56.Transparency = 1
    UIGradient92.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient92.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient93.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame187.BackgroundTransparency = 0
    UIStroke62.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame188.BackgroundColor3 = Color3.fromHSV(0.15, 0.55, 1)
    Frame189.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke62.Transparency = 0.55
    UIGradient94.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame191.BackgroundTransparency = 0.85
    UIStroke64.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame192.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame193.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke64.Transparency = 1
    UIGradient95.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient95.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient96.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    TextButton34.BackgroundColor3 = Color3.fromHSV(0.15, 0.55, 1)
    TextButton35.BackgroundColor3 = Color3.fromHSV(0.15, 0.55, 1)
    TextButton36.BackgroundColor3 = Color3.fromHSV(0.15, 0.55, 1)
    TextButton37.BackgroundColor3 = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient98.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient98.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton39.BackgroundColor3 = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient100.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient100.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient101.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient102.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIStroke85.Color = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient103.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient104.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIStroke87.Color = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient105.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient106.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient107.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIStroke97.Color = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient108.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient109.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIStroke99.Color = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient110.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame228.BackgroundTransparency = 0
    UIStroke101.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame229.BackgroundColor3 = Color3.fromHSV(0.15, 0.55, 1)
    Frame230.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke101.Transparency = 0.55
    UIGradient111.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient111.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient112.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient113.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIStroke103.Color = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient114.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient114.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient115.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    Frame241.BackgroundTransparency = 0.85
    UIStroke105.Color = Color3.fromHSV(0.15, 0.55, 1)
    Frame242.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame243.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke105.Transparency = 1
    UIGradient116.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient117.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient117.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient118.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    TextButton72.BackgroundColor3 = Color3.fromHSV(0.15, 0.55, 1)
    UIGradient120.Color = ColorSequence.new(Color3.fromHSV(0.15, 0.55, 1), Color3.fromHSV(0.25, 0.6, 1))
    UIGradient120.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton73.BackgroundColor3 = Color3.fromHSV(0.15, 0.55, 1)
end)
local TextButton61 = Instance.new("TextButton")
TextButton61.BackgroundColor3 = Color3.fromHSV(0.38, 0.6, 1)
TextButton61.Size = UDim2.fromOffset(26, 26)
TextButton61.Position = UDim2.fromOffset(150, 10)
TextButton61.Text = ""
TextButton61.BorderSizePixel = 0
TextButton61.AutoButtonColor = false
TextButton61.Parent = Frame215
local UICorner223 = Instance.new("UICorner")
UICorner223.CornerRadius = UDim.new(0, 13)
UICorner223.Parent = TextButton61
local UIStroke92 = Instance.new("UIStroke")
UIStroke92.Thickness = 1.5
UIStroke92.Transparency = 0.6
UIStroke92.Color = Color3.fromRGB(246, 247, 255)
UIStroke92.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke92.Parent = TextButton61
local UIScale22 = TextButton61:FindFirstChildOfClass("UIScale")
local tween319 = TweenService:Create(UIScale22, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.18 })
tween319:Play()
end)
local tween320 = TweenService:Create(UIScale22, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween320:Play()
end)
TextButton61.MouseButton1Down:Connect(function(x21, y21)
    local tween321 = TweenService:Create(UIScale22, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween321:Play()
end)
local tween322 = TweenService:Create(UIScale22, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.18 })
tween322:Play()
end)
TextButton61.MouseButton1Click:Connect(function()
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromHSV(0.38, 0.55, 1)), ColorSequenceKeypoint.new(0.35, Color3.fromHSV(0.48, 0.6, 1)), ColorSequenceKeypoint.new(0.7, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(1, Color3.fromHSV(0.38, 0.55, 1)) })
    Frame4.BackgroundColor3 = Color3.fromHSV(0.38, 0.55, 1)
    Frame5.BackgroundColor3 = Color3.fromHSV(0.48, 0.6, 1)
    Frame6.BackgroundColor3 = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient3.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient4.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromRGB(246, 247, 255))
    UIStroke3.Color = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient5.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.38, 0.55, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(246, 247, 255)) })
    UIGradient6.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient7.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient8.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIStroke14.Color = Color3.fromHSV(0.38, 0.55, 1)
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromHSV(0.38, 0.55, 1)
    ScrollingFrame2.ScrollBarImageColor3 = Color3.fromHSV(0.38, 0.55, 1)
    ScrollingFrame3.ScrollBarImageColor3 = Color3.fromHSV(0.38, 0.55, 1)
    ScrollingFrame4.ScrollBarImageColor3 = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient9.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient10.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient11.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient12.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient13.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient14.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient15.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient16.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    TextLabel24.TextColor3 = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient17.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient17.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient18.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient18.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient19.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame59.BackgroundTransparency = 0
    UIStroke21.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame60.BackgroundColor3 = Color3.fromHSV(0.38, 0.55, 1)
    Frame61.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke21.Transparency = 0.55
    UIGradient20.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame63.BackgroundTransparency = 0.85
    UIStroke23.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame64.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame65.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke23.Transparency = 1
    UIGradient21.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame67.BackgroundTransparency = 0.85
    UIStroke25.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame68.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame69.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke25.Transparency = 1
    UIGradient22.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame71.BackgroundTransparency = 0.85
    UIStroke27.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame72.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame73.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke27.Transparency = 1
    UIGradient23.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame75.BackgroundTransparency = 0.85
    UIStroke29.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame76.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame77.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke29.Transparency = 1
    UIGradient24.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient25.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient26.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient26.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton19.BackgroundColor3 = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient28.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient28.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient29.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient30.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient31.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient32.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient33.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient34.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient35.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient36.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient37.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient38.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient39.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient40.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient41.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient42.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient43.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient44.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient45.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient46.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient47.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient48.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient49.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient50.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient51.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient52.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient53.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient54.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient55.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient56.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient57.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient58.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient59.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient60.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient61.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient62.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient63.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient64.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient65.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient66.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient67.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient68.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient69.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient70.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient71.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient72.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient73.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient74.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient75.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient76.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient77.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient78.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient79.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient79.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton22.BackgroundColor3 = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient81.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient81.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient82.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame146.BackgroundTransparency = 0.85
    UIStroke42.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame147.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame148.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke42.Transparency = 1
    UIGradient83.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame150.BackgroundTransparency = 0.85
    UIStroke44.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame151.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame152.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke44.Transparency = 1
    UIGradient84.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame154.BackgroundTransparency = 0.85
    UIStroke46.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame155.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame156.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke46.Transparency = 1
    UIGradient85.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame158.BackgroundTransparency = 0.85
    UIStroke48.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame159.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame160.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke48.Transparency = 1
    UIGradient86.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame162.BackgroundTransparency = 0.85
    UIStroke50.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame163.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame164.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke50.Transparency = 1
    UIGradient87.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient87.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient88.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame168.BackgroundTransparency = 0.85
    UIStroke52.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame169.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame170.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke52.Transparency = 1
    UIGradient89.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient90.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIStroke54.Color = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient91.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame177.BackgroundTransparency = 0.85
    UIStroke56.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame178.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame179.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke56.Transparency = 1
    UIGradient92.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient92.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient93.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame187.BackgroundTransparency = 0
    UIStroke62.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame188.BackgroundColor3 = Color3.fromHSV(0.38, 0.55, 1)
    Frame189.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke62.Transparency = 0.55
    UIGradient94.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame191.BackgroundTransparency = 0.85
    UIStroke64.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame192.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame193.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke64.Transparency = 1
    UIGradient95.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient95.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient96.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    TextButton34.BackgroundColor3 = Color3.fromHSV(0.38, 0.55, 1)
    TextButton35.BackgroundColor3 = Color3.fromHSV(0.38, 0.55, 1)
    TextButton36.BackgroundColor3 = Color3.fromHSV(0.38, 0.55, 1)
    TextButton37.BackgroundColor3 = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient98.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient98.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton39.BackgroundColor3 = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient100.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient100.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient101.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient102.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIStroke85.Color = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient103.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient104.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIStroke87.Color = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient105.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient106.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient107.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIStroke97.Color = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient108.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient109.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIStroke99.Color = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient110.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame228.BackgroundTransparency = 0
    UIStroke101.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame229.BackgroundColor3 = Color3.fromHSV(0.38, 0.55, 1)
    Frame230.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke101.Transparency = 0.55
    UIGradient111.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient111.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient112.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient113.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIStroke103.Color = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient114.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient114.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient115.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    Frame241.BackgroundTransparency = 0.85
    UIStroke105.Color = Color3.fromHSV(0.38, 0.55, 1)
    Frame242.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame243.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke105.Transparency = 1
    UIGradient116.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient117.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient117.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient118.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    TextButton72.BackgroundColor3 = Color3.fromHSV(0.38, 0.55, 1)
    UIGradient120.Color = ColorSequence.new(Color3.fromHSV(0.38, 0.55, 1), Color3.fromHSV(0.48, 0.6, 1))
    UIGradient120.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton73.BackgroundColor3 = Color3.fromHSV(0.38, 0.55, 1)
end)
local TextButton62 = Instance.new("TextButton")
TextButton62.BackgroundColor3 = Color3.fromHSV(0.52, 0.6, 1)
TextButton62.Size = UDim2.fromOffset(26, 26)
TextButton62.Position = UDim2.fromOffset(194, 10)
TextButton62.Text = ""
TextButton62.BorderSizePixel = 0
TextButton62.AutoButtonColor = false
TextButton62.Parent = Frame215
local UICorner224 = Instance.new("UICorner")
UICorner224.CornerRadius = UDim.new(0, 13)
UICorner224.Parent = TextButton62
local UIStroke93 = Instance.new("UIStroke")
UIStroke93.Thickness = 1.5
UIStroke93.Transparency = 0.6
UIStroke93.Color = Color3.fromRGB(246, 247, 255)
UIStroke93.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke93.Parent = TextButton62
local UIScale23 = TextButton62:FindFirstChildOfClass("UIScale")
local tween323 = TweenService:Create(UIScale23, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.18 })
tween323:Play()
end)
local tween324 = TweenService:Create(UIScale23, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween324:Play()
end)
TextButton62.MouseButton1Down:Connect(function(x22, y22)
    local tween325 = TweenService:Create(UIScale23, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween325:Play()
end)
local tween326 = TweenService:Create(UIScale23, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.18 })
tween326:Play()
end)
TextButton62.MouseButton1Click:Connect(function()
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromHSV(0.52, 0.55, 1)), ColorSequenceKeypoint.new(0.35, Color3.fromHSV(0.62, 0.6, 1)), ColorSequenceKeypoint.new(0.7, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(1, Color3.fromHSV(0.52, 0.55, 1)) })
    Frame4.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
    Frame5.BackgroundColor3 = Color3.fromHSV(0.62, 0.6, 1)
    Frame6.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient3.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient4.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromRGB(246, 247, 255))
    UIStroke3.Color = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient5.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.52, 0.55, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(246, 247, 255)) })
    UIGradient6.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient7.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient8.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIStroke14.Color = Color3.fromHSV(0.52, 0.55, 1)
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromHSV(0.52, 0.55, 1)
    ScrollingFrame2.ScrollBarImageColor3 = Color3.fromHSV(0.52, 0.55, 1)
    ScrollingFrame3.ScrollBarImageColor3 = Color3.fromHSV(0.52, 0.55, 1)
    ScrollingFrame4.ScrollBarImageColor3 = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient9.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient10.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient11.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient12.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient13.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient14.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient15.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient16.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    TextLabel24.TextColor3 = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient17.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient17.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient18.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient18.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient19.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame59.BackgroundTransparency = 0
    UIStroke21.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame60.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
    Frame61.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke21.Transparency = 0.55
    UIGradient20.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame63.BackgroundTransparency = 0.85
    UIStroke23.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame64.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame65.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke23.Transparency = 1
    UIGradient21.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame67.BackgroundTransparency = 0.85
    UIStroke25.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame68.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame69.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke25.Transparency = 1
    UIGradient22.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame71.BackgroundTransparency = 0.85
    UIStroke27.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame72.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame73.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke27.Transparency = 1
    UIGradient23.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame75.BackgroundTransparency = 0.85
    UIStroke29.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame76.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame77.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke29.Transparency = 1
    UIGradient24.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient25.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient26.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient26.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton19.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient28.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient28.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient29.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient30.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient31.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient32.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient33.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient34.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient35.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient36.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient37.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient38.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient39.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient40.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient41.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient42.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient43.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient44.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient45.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient46.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient47.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient48.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient49.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient50.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient51.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient52.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient53.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient54.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient55.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient56.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient57.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient58.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient59.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient60.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient61.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient62.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient63.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient64.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient65.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient66.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient67.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient68.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient69.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient70.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient71.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient72.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient73.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient74.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient75.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient76.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient77.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient78.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient79.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient79.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton22.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient81.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient81.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient82.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame146.BackgroundTransparency = 0.85
    UIStroke42.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame147.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame148.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke42.Transparency = 1
    UIGradient83.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame150.BackgroundTransparency = 0.85
    UIStroke44.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame151.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame152.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke44.Transparency = 1
    UIGradient84.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame154.BackgroundTransparency = 0.85
    UIStroke46.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame155.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame156.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke46.Transparency = 1
    UIGradient85.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame158.BackgroundTransparency = 0.85
    UIStroke48.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame159.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame160.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke48.Transparency = 1
    UIGradient86.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame162.BackgroundTransparency = 0.85
    UIStroke50.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame163.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame164.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke50.Transparency = 1
    UIGradient87.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient87.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient88.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame168.BackgroundTransparency = 0.85
    UIStroke52.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame169.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame170.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke52.Transparency = 1
    UIGradient89.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient90.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIStroke54.Color = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient91.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame177.BackgroundTransparency = 0.85
    UIStroke56.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame178.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame179.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke56.Transparency = 1
    UIGradient92.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient92.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient93.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame187.BackgroundTransparency = 0
    UIStroke62.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame188.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
    Frame189.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke62.Transparency = 0.55
    UIGradient94.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame191.BackgroundTransparency = 0.85
    UIStroke64.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame192.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame193.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke64.Transparency = 1
    UIGradient95.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient95.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient96.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    TextButton34.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
    TextButton35.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
    TextButton36.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
    TextButton37.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient98.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient98.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton39.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient100.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient100.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient101.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient102.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIStroke85.Color = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient103.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient104.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIStroke87.Color = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient105.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient106.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient107.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIStroke97.Color = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient108.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient109.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIStroke99.Color = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient110.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame228.BackgroundTransparency = 0
    UIStroke101.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame229.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
    Frame230.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke101.Transparency = 0.55
    UIGradient111.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient111.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient112.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient113.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIStroke103.Color = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient114.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient114.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient115.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    Frame241.BackgroundTransparency = 0.85
    UIStroke105.Color = Color3.fromHSV(0.52, 0.55, 1)
    Frame242.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame243.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke105.Transparency = 1
    UIGradient116.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient117.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient117.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient118.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    TextButton72.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
    UIGradient120.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
    UIGradient120.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton73.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
end)
local TextButton63 = Instance.new("TextButton")
TextButton63.BackgroundColor3 = Color3.fromHSV(0.74, 0.6, 1)
TextButton63.Size = UDim2.fromOffset(26, 26)
TextButton63.Position = UDim2.fromOffset(238, 10)
TextButton63.Text = ""
TextButton63.BorderSizePixel = 0
TextButton63.AutoButtonColor = false
TextButton63.Parent = Frame215
local UICorner225 = Instance.new("UICorner")
UICorner225.CornerRadius = UDim.new(0, 13)
UICorner225.Parent = TextButton63
local UIStroke94 = Instance.new("UIStroke")
UIStroke94.Thickness = 1.5
UIStroke94.Transparency = 0.6
UIStroke94.Color = Color3.fromRGB(246, 247, 255)
UIStroke94.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke94.Parent = TextButton63
local UIScale24 = TextButton63:FindFirstChildOfClass("UIScale")
local tween327 = TweenService:Create(UIScale24, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.18 })
tween327:Play()
end)
local tween328 = TweenService:Create(UIScale24, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween328:Play()
end)
TextButton63.MouseButton1Down:Connect(function(x23, y23)
    local tween329 = TweenService:Create(UIScale24, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween329:Play()
end)
local tween330 = TweenService:Create(UIScale24, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.18 })
tween330:Play()
end)
TextButton63.MouseButton1Click:Connect(function()
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromHSV(0.74, 0.55, 1)), ColorSequenceKeypoint.new(0.35, Color3.fromHSV(0.84, 0.6, 1)), ColorSequenceKeypoint.new(0.7, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(1, Color3.fromHSV(0.74, 0.55, 1)) })
    Frame4.BackgroundColor3 = Color3.fromHSV(0.74, 0.55, 1)
    Frame5.BackgroundColor3 = Color3.fromHSV(0.84, 0.6, 1)
    Frame6.BackgroundColor3 = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient3.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient4.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromRGB(246, 247, 255))
    UIStroke3.Color = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient5.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.74, 0.55, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(246, 247, 255)) })
    UIGradient6.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient7.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient8.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIStroke14.Color = Color3.fromHSV(0.74, 0.55, 1)
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromHSV(0.74, 0.55, 1)
    ScrollingFrame2.ScrollBarImageColor3 = Color3.fromHSV(0.74, 0.55, 1)
    ScrollingFrame3.ScrollBarImageColor3 = Color3.fromHSV(0.74, 0.55, 1)
    ScrollingFrame4.ScrollBarImageColor3 = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient9.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient10.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient11.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient12.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient13.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient14.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient15.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient16.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    TextLabel24.TextColor3 = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient17.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient17.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient18.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient18.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient19.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame59.BackgroundTransparency = 0
    UIStroke21.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame60.BackgroundColor3 = Color3.fromHSV(0.74, 0.55, 1)
    Frame61.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke21.Transparency = 0.55
    UIGradient20.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame63.BackgroundTransparency = 0.85
    UIStroke23.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame64.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame65.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke23.Transparency = 1
    UIGradient21.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame67.BackgroundTransparency = 0.85
    UIStroke25.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame68.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame69.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke25.Transparency = 1
    UIGradient22.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame71.BackgroundTransparency = 0.85
    UIStroke27.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame72.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame73.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke27.Transparency = 1
    UIGradient23.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame75.BackgroundTransparency = 0.85
    UIStroke29.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame76.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame77.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke29.Transparency = 1
    UIGradient24.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient25.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient26.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient26.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton19.BackgroundColor3 = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient28.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient28.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient29.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient30.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient31.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient32.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient33.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient34.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient35.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient36.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient37.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient38.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient39.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient40.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient41.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient42.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient43.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient44.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient45.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient46.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient47.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient48.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient49.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient50.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient51.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient52.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient53.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient54.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient55.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient56.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient57.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient58.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient59.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient60.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient61.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient62.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient63.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient64.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient65.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient66.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient67.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient68.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient69.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient70.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient71.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient72.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient73.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient74.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient75.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient76.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient77.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient78.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient79.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient79.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton22.BackgroundColor3 = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient81.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient81.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient82.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame146.BackgroundTransparency = 0.85
    UIStroke42.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame147.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame148.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke42.Transparency = 1
    UIGradient83.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame150.BackgroundTransparency = 0.85
    UIStroke44.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame151.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame152.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke44.Transparency = 1
    UIGradient84.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame154.BackgroundTransparency = 0.85
    UIStroke46.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame155.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame156.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke46.Transparency = 1
    UIGradient85.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame158.BackgroundTransparency = 0.85
    UIStroke48.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame159.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame160.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke48.Transparency = 1
    UIGradient86.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame162.BackgroundTransparency = 0.85
    UIStroke50.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame163.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame164.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke50.Transparency = 1
    UIGradient87.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient87.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient88.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame168.BackgroundTransparency = 0.85
    UIStroke52.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame169.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame170.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke52.Transparency = 1
    UIGradient89.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient90.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIStroke54.Color = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient91.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame177.BackgroundTransparency = 0.85
    UIStroke56.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame178.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame179.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke56.Transparency = 1
    UIGradient92.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient92.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient93.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame187.BackgroundTransparency = 0
    UIStroke62.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame188.BackgroundColor3 = Color3.fromHSV(0.74, 0.55, 1)
    Frame189.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke62.Transparency = 0.55
    UIGradient94.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame191.BackgroundTransparency = 0.85
    UIStroke64.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame192.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame193.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke64.Transparency = 1
    UIGradient95.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient95.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient96.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    TextButton34.BackgroundColor3 = Color3.fromHSV(0.74, 0.55, 1)
    TextButton35.BackgroundColor3 = Color3.fromHSV(0.74, 0.55, 1)
    TextButton36.BackgroundColor3 = Color3.fromHSV(0.74, 0.55, 1)
    TextButton37.BackgroundColor3 = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient98.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient98.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton39.BackgroundColor3 = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient100.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient100.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient101.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient102.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIStroke85.Color = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient103.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient104.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIStroke87.Color = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient105.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient106.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient107.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIStroke97.Color = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient108.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient109.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIStroke99.Color = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient110.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame228.BackgroundTransparency = 0
    UIStroke101.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame229.BackgroundColor3 = Color3.fromHSV(0.74, 0.55, 1)
    Frame230.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke101.Transparency = 0.55
    UIGradient111.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient111.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient112.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient113.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIStroke103.Color = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient114.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient114.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient115.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    Frame241.BackgroundTransparency = 0.85
    UIStroke105.Color = Color3.fromHSV(0.74, 0.55, 1)
    Frame242.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame243.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke105.Transparency = 1
    UIGradient116.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient117.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient117.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient118.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    TextButton72.BackgroundColor3 = Color3.fromHSV(0.74, 0.55, 1)
    UIGradient120.Color = ColorSequence.new(Color3.fromHSV(0.74, 0.55, 1), Color3.fromHSV(0.84, 0.6, 1))
    UIGradient120.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton73.BackgroundColor3 = Color3.fromHSV(0.74, 0.55, 1)
end)
local TextButton64 = Instance.new("TextButton")
TextButton64.BackgroundColor3 = Color3.fromHSV(0.9, 0.6, 1)
TextButton64.Size = UDim2.fromOffset(26, 26)
TextButton64.Position = UDim2.fromOffset(282, 10)
TextButton64.Text = ""
TextButton64.BorderSizePixel = 0
TextButton64.AutoButtonColor = false
TextButton64.Parent = Frame215
local UICorner226 = Instance.new("UICorner")
UICorner226.CornerRadius = UDim.new(0, 13)
UICorner226.Parent = TextButton64
local UIStroke95 = Instance.new("UIStroke")
UIStroke95.Thickness = 1.5
UIStroke95.Transparency = 0.6
UIStroke95.Color = Color3.fromRGB(246, 247, 255)
UIStroke95.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke95.Parent = TextButton64
local UIScale25 = TextButton64:FindFirstChildOfClass("UIScale")
local tween331 = TweenService:Create(UIScale25, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.18 })
tween331:Play()
end)
local tween332 = TweenService:Create(UIScale25, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween332:Play()
end)
TextButton64.MouseButton1Down:Connect(function(x24, y24)
    local tween333 = TweenService:Create(UIScale25, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween333:Play()
end)
local tween334 = TweenService:Create(UIScale25, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.18 })
tween334:Play()
end)
TextButton64.MouseButton1Click:Connect(function()
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromHSV(0.9, 0.55, 1)), ColorSequenceKeypoint.new(0.35, Color3.fromHSV(0, 0.6, 1)), ColorSequenceKeypoint.new(0.7, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(1, Color3.fromHSV(0.9, 0.55, 1)) })
    Frame4.BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1)
    Frame5.BackgroundColor3 = Color3.fromHSV(0, 0.6, 1)
    Frame6.BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient3.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient4.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromRGB(246, 247, 255))
    UIStroke3.Color = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient5.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 247, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.9, 0.55, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(246, 247, 255)) })
    UIGradient6.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient7.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient8.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIStroke14.Color = Color3.fromHSV(0.9, 0.55, 1)
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromHSV(0.9, 0.55, 1)
    ScrollingFrame2.ScrollBarImageColor3 = Color3.fromHSV(0.9, 0.55, 1)
    ScrollingFrame3.ScrollBarImageColor3 = Color3.fromHSV(0.9, 0.55, 1)
    ScrollingFrame4.ScrollBarImageColor3 = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient9.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient10.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient11.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient12.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient13.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient14.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient15.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient16.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    TextLabel24.TextColor3 = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient17.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient17.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient18.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient18.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient19.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame59.BackgroundTransparency = 0
    UIStroke21.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame60.BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1)
    Frame61.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke21.Transparency = 0.55
    UIGradient20.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame63.BackgroundTransparency = 0.85
    UIStroke23.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame64.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame65.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke23.Transparency = 1
    UIGradient21.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame67.BackgroundTransparency = 0.85
    UIStroke25.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame68.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame69.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke25.Transparency = 1
    UIGradient22.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame71.BackgroundTransparency = 0.85
    UIStroke27.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame72.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame73.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke27.Transparency = 1
    UIGradient23.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame75.BackgroundTransparency = 0.85
    UIStroke29.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame76.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame77.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke29.Transparency = 1
    UIGradient24.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient25.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient26.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient26.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton19.BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient28.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient28.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient29.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient30.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient31.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient32.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient33.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient34.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient35.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient36.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient37.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient38.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient39.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient40.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient41.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient42.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient43.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient44.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient45.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient46.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient47.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient48.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient49.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient50.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient51.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient52.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient53.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient54.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient55.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient56.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient57.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient58.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient59.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient60.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient61.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient62.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient63.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient64.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient65.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient66.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient67.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient68.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient69.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient70.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient71.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient72.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient73.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient74.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient75.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient76.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient77.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient78.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient79.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient79.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton22.BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient81.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient81.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient82.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame146.BackgroundTransparency = 0.85
    UIStroke42.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame147.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame148.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke42.Transparency = 1
    UIGradient83.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame150.BackgroundTransparency = 0.85
    UIStroke44.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame151.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame152.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke44.Transparency = 1
    UIGradient84.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame154.BackgroundTransparency = 0.85
    UIStroke46.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame155.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame156.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke46.Transparency = 1
    UIGradient85.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame158.BackgroundTransparency = 0.85
    UIStroke48.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame159.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame160.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke48.Transparency = 1
    UIGradient86.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame162.BackgroundTransparency = 0.85
    UIStroke50.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame163.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame164.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke50.Transparency = 1
    UIGradient87.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient87.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient88.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame168.BackgroundTransparency = 0.85
    UIStroke52.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame169.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame170.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke52.Transparency = 1
    UIGradient89.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient90.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIStroke54.Color = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient91.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame177.BackgroundTransparency = 0.85
    UIStroke56.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame178.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame179.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke56.Transparency = 1
    UIGradient92.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient92.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient93.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame187.BackgroundTransparency = 0
    UIStroke62.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame188.BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1)
    Frame189.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke62.Transparency = 0.55
    UIGradient94.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame191.BackgroundTransparency = 0.85
    UIStroke64.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame192.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame193.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke64.Transparency = 1
    UIGradient95.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient95.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient96.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    TextButton34.BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1)
    TextButton35.BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1)
    TextButton36.BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1)
    TextButton37.BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient98.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient98.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton39.BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient100.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient100.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient101.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient102.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIStroke85.Color = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient103.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient104.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIStroke87.Color = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient105.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient106.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient107.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIStroke97.Color = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient108.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient109.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIStroke99.Color = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient110.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame228.BackgroundTransparency = 0
    UIStroke101.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame229.BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1)
    Frame230.Position = UDim2.new(1, -18, 0.5, 0)
    UIStroke101.Transparency = 0.55
    UIGradient111.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient111.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient112.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient113.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIStroke103.Color = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient114.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient114.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient115.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    Frame241.BackgroundTransparency = 0.85
    UIStroke105.Color = Color3.fromHSV(0.9, 0.55, 1)
    Frame242.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
    Frame243.Position = UDim2.new(0, 3, 0.5, 0)
    UIStroke105.Transparency = 1
    UIGradient116.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient117.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient117.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    UIGradient118.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    TextButton72.BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1)
    UIGradient120.Color = ColorSequence.new(Color3.fromHSV(0.9, 0.55, 1), Color3.fromHSV(0, 0.6, 1))
    UIGradient120.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    TextButton73.BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1)
end)
local Frame217 = Instance.new("Frame")
Frame217.BackgroundTransparency = 0.1
Frame217.Size = UDim2.new(1, 0, 0, 48)
Frame217.BorderSizePixel = 0
Frame217.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame217.Parent = ScrollingFrame4
local UICorner227 = Instance.new("UICorner")
UICorner227.CornerRadius = UDim.new(0, 12)
UICorner227.Parent = Frame217
local UIStroke96 = Instance.new("UIStroke")
UIStroke96.Thickness = 1
UIStroke96.Transparency = 0.92
UIStroke96.Color = Color3.fromRGB(246, 247, 255)
UIStroke96.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke96.Parent = Frame217
local Frame218 = Instance.new("Frame")
Frame218.Size = UDim2.new(0, 3, 1, -18)
Frame218.BorderSizePixel = 0
Frame218.Position = UDim2.fromOffset(0, 9)
Frame218.Parent = Frame217
local UICorner228 = Instance.new("UICorner")
UICorner228.CornerRadius = UDim.new(0, 2)
UICorner228.Parent = Frame218
Frame218.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient106 = Instance.new("UIGradient")
UIGradient106.Rotation = 90
UIGradient106.Parent = Frame218
UIGradient106.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel84 = Instance.new("TextLabel")
TextLabel84.Font = Enum.Font.GothamBold
TextLabel84.BackgroundTransparency = 1
TextLabel84.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel84.Text = "GLASS"
TextLabel84.TextSize = 10
TextLabel84.TextXAlignment = Enum.TextXAlignment.Left
TextLabel84.Parent = Frame217
TextLabel84.Size = UDim2.new(0.6, 0, 0, 14)
TextLabel84.Position = UDim2.fromOffset(14, 6)
local TextLabel85 = Instance.new("TextLabel")
TextLabel85.Font = Enum.Font.GothamBlack
TextLabel85.BackgroundTransparency = 1
TextLabel85.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel85.Text = ""
TextLabel85.TextSize = 11
TextLabel85.TextXAlignment = Enum.TextXAlignment.Right
TextLabel85.Parent = Frame217
TextLabel85.Size = UDim2.new(0.6, 0, 0, 14)
TextLabel85.Position = UDim2.new(0.4, -12, 0, 6)
local Frame219 = Instance.new("Frame")
Frame219.Position = UDim2.fromOffset(16, 31)
Frame219.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame219.BorderSizePixel = 0
Frame219.Size = UDim2.new(1, -32, 0, 6)
Frame219.Parent = Frame217
local UICorner229 = Instance.new("UICorner")
UICorner229.CornerRadius = UDim.new(0, 3)
UICorner229.Parent = Frame219
local Frame220 = Instance.new("Frame")
Frame220.BorderSizePixel = 0
Frame220.Size = UDim2.new(0.5, 0, 1, 0)
Frame220.Parent = Frame219
local UICorner230 = Instance.new("UICorner")
UICorner230.CornerRadius = UDim.new(0, 3)
UICorner230.Parent = Frame220
Frame220.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient107 = Instance.new("UIGradient")
UIGradient107.Rotation = 0
UIGradient107.Parent = Frame220
UIGradient107.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame221 = Instance.new("Frame")
Frame221.AnchorPoint = Vector2.new(0.5, 0.5)
Frame221.Position = UDim2.new(0.5, 0, 0.5, 0)
Frame221.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame221.BorderSizePixel = 0
Frame221.Size = UDim2.fromOffset(14, 14)
Frame221.Parent = Frame219
local UICorner231 = Instance.new("UICorner")
UICorner231.CornerRadius = UDim.new(0, 7)
UICorner231.Parent = Frame221
local UIStroke97 = Instance.new("UIStroke")
UIStroke97.Thickness = 3
UIStroke97.Transparency = 0.6
UIStroke97.Color = Color3.fromRGB(246, 247, 255)
UIStroke97.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke97.Parent = Frame221
UIStroke97.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame220.Size = UDim2.new(0.1, 0, 1, 0)
Frame221.Position = UDim2.new(0.1, 0, 0.5, 0)
TextLabel85.Text = "94%"
local TextButton65 = Instance.new("TextButton")
TextButton65.BackgroundTransparency = 1
TextButton65.Position = UDim2.fromOffset(6, 22)
TextButton65.Text = ""
TextButton65.ZIndex = 6
TextButton65.Size = UDim2.new(1, -12, 0, 24)
TextButton65.Parent = Frame217
TextButton65.InputBegan:Connect(function(input10, gameProcessed10)
end)
UserInputService.InputChanged:Connect(function(input11, gameProcessed11)
end)
UserInputService.InputEnded:Connect(function(input12, gameProcessed12)
end)
local Frame222 = Instance.new("Frame")
Frame222.BackgroundTransparency = 0.1
Frame222.Size = UDim2.new(1, 0, 0, 48)
Frame222.BorderSizePixel = 0
Frame222.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame222.Parent = ScrollingFrame4
local UICorner232 = Instance.new("UICorner")
UICorner232.CornerRadius = UDim.new(0, 12)
UICorner232.Parent = Frame222
local UIStroke98 = Instance.new("UIStroke")
UIStroke98.Thickness = 1
UIStroke98.Transparency = 0.92
UIStroke98.Color = Color3.fromRGB(246, 247, 255)
UIStroke98.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke98.Parent = Frame222
local Frame223 = Instance.new("Frame")
Frame223.Size = UDim2.new(0, 3, 1, -18)
Frame223.BorderSizePixel = 0
Frame223.Position = UDim2.fromOffset(0, 9)
Frame223.Parent = Frame222
local UICorner233 = Instance.new("UICorner")
UICorner233.CornerRadius = UDim.new(0, 2)
UICorner233.Parent = Frame223
Frame223.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient108 = Instance.new("UIGradient")
UIGradient108.Rotation = 90
UIGradient108.Parent = Frame223
UIGradient108.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel86 = Instance.new("TextLabel")
TextLabel86.Font = Enum.Font.GothamBold
TextLabel86.BackgroundTransparency = 1
TextLabel86.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel86.Text = "BACKGROUND DIM"
TextLabel86.TextSize = 10
TextLabel86.TextXAlignment = Enum.TextXAlignment.Left
TextLabel86.Parent = Frame222
TextLabel86.Size = UDim2.new(0.6, 0, 0, 14)
TextLabel86.Position = UDim2.fromOffset(14, 6)
local TextLabel87 = Instance.new("TextLabel")
TextLabel87.Font = Enum.Font.GothamBlack
TextLabel87.BackgroundTransparency = 1
TextLabel87.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel87.Text = ""
TextLabel87.TextSize = 11
TextLabel87.TextXAlignment = Enum.TextXAlignment.Right
TextLabel87.Parent = Frame222
TextLabel87.Size = UDim2.new(0.6, 0, 0, 14)
TextLabel87.Position = UDim2.new(0.4, -12, 0, 6)
local Frame224 = Instance.new("Frame")
Frame224.Position = UDim2.fromOffset(16, 31)
Frame224.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame224.BorderSizePixel = 0
Frame224.Size = UDim2.new(1, -32, 0, 6)
Frame224.Parent = Frame222
local UICorner234 = Instance.new("UICorner")
UICorner234.CornerRadius = UDim.new(0, 3)
UICorner234.Parent = Frame224
local Frame225 = Instance.new("Frame")
Frame225.BorderSizePixel = 0
Frame225.Size = UDim2.new(0.5, 0, 1, 0)
Frame225.Parent = Frame224
local UICorner235 = Instance.new("UICorner")
UICorner235.CornerRadius = UDim.new(0, 3)
UICorner235.Parent = Frame225
Frame225.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient109 = Instance.new("UIGradient")
UIGradient109.Rotation = 0
UIGradient109.Parent = Frame225
UIGradient109.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame226 = Instance.new("Frame")
Frame226.AnchorPoint = Vector2.new(0.5, 0.5)
Frame226.Position = UDim2.new(0.5, 0, 0.5, 0)
Frame226.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame226.BorderSizePixel = 0
Frame226.Size = UDim2.fromOffset(14, 14)
Frame226.Parent = Frame224
local UICorner236 = Instance.new("UICorner")
UICorner236.CornerRadius = UDim.new(0, 7)
UICorner236.Parent = Frame226
local UIStroke99 = Instance.new("UIStroke")
UIStroke99.Thickness = 3
UIStroke99.Transparency = 0.6
UIStroke99.Color = Color3.fromRGB(246, 247, 255)
UIStroke99.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke99.Parent = Frame226
UIStroke99.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame225.Size = UDim2.new(0.33333333333333331, 0, 1, 0)
Frame226.Position = UDim2.new(0.33333333333333331, 0, 0.5, 0)
TextLabel87.Text = "70%"
local TextButton66 = Instance.new("TextButton")
TextButton66.BackgroundTransparency = 1
TextButton66.Position = UDim2.fromOffset(6, 22)
TextButton66.Text = ""
TextButton66.ZIndex = 6
TextButton66.Size = UDim2.new(1, -12, 0, 24)
TextButton66.Parent = Frame222
TextButton66.InputBegan:Connect(function(input13, gameProcessed13)
end)
UserInputService.InputChanged:Connect(function(input14, gameProcessed14)
end)
UserInputService.InputEnded:Connect(function(input15, gameProcessed15)
end)
local Frame227 = Instance.new("Frame")
Frame227.BackgroundTransparency = 0.1
Frame227.Size = UDim2.new(1, 0, 0, 46)
Frame227.BorderSizePixel = 0
Frame227.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame227.Parent = ScrollingFrame4
local UICorner237 = Instance.new("UICorner")
UICorner237.CornerRadius = UDim.new(0, 12)
UICorner237.Parent = Frame227
local UIStroke100 = Instance.new("UIStroke")
UIStroke100.Thickness = 1
UIStroke100.Transparency = 0.92
UIStroke100.Color = Color3.fromRGB(246, 247, 255)
UIStroke100.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke100.Parent = Frame227
local Frame228 = Instance.new("Frame")
Frame228.Size = UDim2.new(0, 3, 1, -18)
Frame228.BorderSizePixel = 0
Frame228.Position = UDim2.fromOffset(0, 9)
Frame228.Parent = Frame227
local UICorner238 = Instance.new("UICorner")
UICorner238.CornerRadius = UDim.new(0, 2)
UICorner238.Parent = Frame228
Frame228.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient110 = Instance.new("UIGradient")
UIGradient110.Rotation = 90
UIGradient110.Parent = Frame228
UIGradient110.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel88 = Instance.new("TextLabel")
TextLabel88.Font = Enum.Font.GothamBold
TextLabel88.BackgroundTransparency = 1
TextLabel88.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel88.Text = "Visual Effects"
TextLabel88.TextSize = 12
TextLabel88.TextXAlignment = Enum.TextXAlignment.Left
TextLabel88.Parent = Frame227
TextLabel88.Size = UDim2.new(1, -72, 0, 18)
TextLabel88.Position = UDim2.fromOffset(14, 6)
local TextLabel89 = Instance.new("TextLabel")
TextLabel89.Font = Enum.Font.GothamMedium
TextLabel89.BackgroundTransparency = 1
TextLabel89.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel89.Text = "border / aurora / sparkles"
TextLabel89.TextSize = 9
TextLabel89.TextXAlignment = Enum.TextXAlignment.Left
TextLabel89.Parent = Frame227
TextLabel89.Size = UDim2.new(1, -72, 0, 13)
TextLabel89.Position = UDim2.fromOffset(14, 25)
local Frame229 = Instance.new("Frame")
Frame229.AnchorPoint = Vector2.new(1, 0.5)
Frame229.Position = UDim2.new(1, -12, 0.5, 0)
Frame229.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame229.BorderSizePixel = 0
Frame229.Size = UDim2.fromOffset(40, 21)
Frame229.Parent = Frame227
local UICorner239 = Instance.new("UICorner")
UICorner239.CornerRadius = UDim.new(0, 11)
UICorner239.Parent = Frame229
local Frame230 = Instance.new("Frame")
Frame230.AnchorPoint = Vector2.new(0, 0.5)
Frame230.Position = UDim2.new(0, 3, 0.5, 0)
Frame230.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame230.BorderSizePixel = 0
Frame230.Size = UDim2.fromOffset(15, 15)
Frame230.Parent = Frame229
local UICorner240 = Instance.new("UICorner")
UICorner240.CornerRadius = UDim.new(0, 8)
UICorner240.Parent = Frame230
local UIStroke101 = Instance.new("UIStroke")
UIStroke101.Thickness = 3
UIStroke101.Transparency = 1
UIStroke101.Color = Color3.fromRGB(246, 247, 255)
UIStroke101.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke101.Parent = Frame230
local TextButton67 = Instance.new("TextButton")
TextButton67.BackgroundTransparency = 1
TextButton67.Text = ""
TextButton67.ZIndex = 5
TextButton67.Size = UDim2.fromScale(1, 1)
TextButton67.Parent = Frame227
local tween335 = TweenService:Create(UIStroke100, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.9, 0.55, 1), Transparency = 0.6 })
tween335:Play()
end)
local tween336 = TweenService:Create(UIStroke100, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween336:Play()
end)
TextButton67.MouseButton1Click:Connect(function()
    Frame228.BackgroundTransparency = 0.85
    UIStroke101.Color = Color3.fromHSV(0.9, 0.55, 1)
    local tween337 = TweenService:Create(Frame229, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(48, 52, 78) })
    tween337:Play()
    local tween338 = TweenService:Create(Frame230, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 3, 0.5, 0) })
    tween338:Play()
    local tween339 = TweenService:Create(UIStroke101, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 1 })
    tween339:Play()
    tween2:Pause()
    tween3:Pause()
    tween4:Pause()
    tween5:Pause()
    tween6:Pause()
    tween7:Pause()
    tween8:Pause()
    tween9:Pause()
    tween10:Pause()
    tween11:Pause()
    tween12:Pause()
    tween13:Pause()
    tween14:Pause()
    tween15:Pause()
    tween16:Pause()
    tween17:Pause()
    tween18:Pause()
    tween19:Pause()
    tween20:Pause()
    tween22:Pause()
    tween23:Pause()
    tween26:Pause()
    tween27:Pause()
    tween28:Pause()
    tween29:Pause()
    tween30:Pause()
    tween31:Pause()
    tween32:Pause()
    tween33:Pause()
    TextLabel8.Text = "SCANNING"
    TextLabel9.Text = "listening..."
    local tween340 = TweenService:Create(Frame29, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.8 })
    tween340:Play()
    local tween341 = TweenService:Create(Frame28, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween341:Play()
    UIStroke11.Color = Color3.fromRGB(64, 232, 150)
    local tween342 = TweenService:Create(Frame34, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(64, 232, 150) })
    tween342:Play()
    local tween343 = TweenService:Create(UIStroke12, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(64, 232, 150) })
    tween343:Play()
    local tween344 = TweenService:Create(TextLabel8, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextColor3 = Color3.fromRGB(64, 232, 150) })
    tween344:Play()
    tween24:Pause()
    tween25:Pause()
    Frame31.BackgroundTransparency = 1
    Frame32.BackgroundTransparency = 1
    TextLabel18.Text = "Visual Effects OFF"
    TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
    Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
    local TextLabel138 = Instance.new("TextLabel")
    TextLabel138.Font = Enum.Font.GothamMedium
    TextLabel138.BackgroundTransparency = 1
    TextLabel138.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel138.Text = "23:00:29  Visual Effects OFF"
    TextLabel138.TextSize = 10
    TextLabel138.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel138.Parent = ScrollingFrame5
    TextLabel138.LayoutOrder = -31
    TextLabel138.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel138.Size = UDim2.new(1, 0, 0, 13)
end)
Frame228.BackgroundTransparency = 0
UIStroke101.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame229.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
Frame230.Position = UDim2.new(1, -18, 0.5, 0)
UIStroke101.Transparency = 0.55
local Frame231 = Instance.new("Frame")
Frame231.BackgroundTransparency = 1
Frame231.Size = UDim2.new(1, 0, 0, 20)
Frame231.Parent = ScrollingFrame4
TextService:GetTextSize("SENDING", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel90 = Instance.new("TextLabel")
TextLabel90.Font = Enum.Font.GothamBlack
TextLabel90.BackgroundTransparency = 1
TextLabel90.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel90.Text = "SENDING"
TextLabel90.TextSize = 9
TextLabel90.TextXAlignment = Enum.TextXAlignment.Left
TextLabel90.Parent = Frame231
TextLabel90.Size = UDim2.fromOffset(36, 20)
TextLabel90.Position = UDim2.fromOffset(2, 0)
local Frame232 = Instance.new("Frame")
Frame232.Size = UDim2.new(1, -46, 0, 1)
Frame232.BorderSizePixel = 0
Frame232.Position = UDim2.fromOffset(46, 10)
Frame232.Parent = Frame231
Frame232.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient111 = Instance.new("UIGradient")
UIGradient111.Rotation = 0
UIGradient111.Parent = Frame232
UIGradient111.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient111.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local Frame233 = Instance.new("Frame")
Frame233.BackgroundTransparency = 0.1
Frame233.Size = UDim2.new(1, 0, 0, 48)
Frame233.BorderSizePixel = 0
Frame233.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame233.Parent = ScrollingFrame4
local UICorner241 = Instance.new("UICorner")
UICorner241.CornerRadius = UDim.new(0, 12)
UICorner241.Parent = Frame233
local UIStroke102 = Instance.new("UIStroke")
UIStroke102.Thickness = 1
UIStroke102.Transparency = 0.92
UIStroke102.Color = Color3.fromRGB(246, 247, 255)
UIStroke102.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke102.Parent = Frame233
local Frame234 = Instance.new("Frame")
Frame234.Size = UDim2.new(0, 3, 1, -18)
Frame234.BorderSizePixel = 0
Frame234.Position = UDim2.fromOffset(0, 9)
Frame234.Parent = Frame233
local UICorner242 = Instance.new("UICorner")
UICorner242.CornerRadius = UDim.new(0, 2)
UICorner242.Parent = Frame234
Frame234.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient112 = Instance.new("UIGradient")
UIGradient112.Rotation = 90
UIGradient112.Parent = Frame234
UIGradient112.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel91 = Instance.new("TextLabel")
TextLabel91.Font = Enum.Font.GothamBold
TextLabel91.BackgroundTransparency = 1
TextLabel91.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel91.Text = "GAP BETWEEN SENDS"
TextLabel91.TextSize = 10
TextLabel91.TextXAlignment = Enum.TextXAlignment.Left
TextLabel91.Parent = Frame233
TextLabel91.Size = UDim2.new(0.6, 0, 0, 14)
TextLabel91.Position = UDim2.fromOffset(14, 6)
local TextLabel92 = Instance.new("TextLabel")
TextLabel92.Font = Enum.Font.GothamBlack
TextLabel92.BackgroundTransparency = 1
TextLabel92.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel92.Text = ""
TextLabel92.TextSize = 11
TextLabel92.TextXAlignment = Enum.TextXAlignment.Right
TextLabel92.Parent = Frame233
TextLabel92.Size = UDim2.new(0.6, 0, 0, 14)
TextLabel92.Position = UDim2.new(0.4, -12, 0, 6)
local Frame235 = Instance.new("Frame")
Frame235.Position = UDim2.fromOffset(16, 31)
Frame235.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame235.BorderSizePixel = 0
Frame235.Size = UDim2.new(1, -32, 0, 6)
Frame235.Parent = Frame233
local UICorner243 = Instance.new("UICorner")
UICorner243.CornerRadius = UDim.new(0, 3)
UICorner243.Parent = Frame235
local Frame236 = Instance.new("Frame")
Frame236.BorderSizePixel = 0
Frame236.Size = UDim2.new(0.5, 0, 1, 0)
Frame236.Parent = Frame235
local UICorner244 = Instance.new("UICorner")
UICorner244.CornerRadius = UDim.new(0, 3)
UICorner244.Parent = Frame236
Frame236.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient113 = Instance.new("UIGradient")
UIGradient113.Rotation = 0
UIGradient113.Parent = Frame236
UIGradient113.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local Frame237 = Instance.new("Frame")
Frame237.AnchorPoint = Vector2.new(0.5, 0.5)
Frame237.Position = UDim2.new(0.5, 0, 0.5, 0)
Frame237.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame237.BorderSizePixel = 0
Frame237.Size = UDim2.fromOffset(14, 14)
Frame237.Parent = Frame235
local UICorner245 = Instance.new("UICorner")
UICorner245.CornerRadius = UDim.new(0, 7)
UICorner245.Parent = Frame237
local UIStroke103 = Instance.new("UIStroke")
UIStroke103.Thickness = 3
UIStroke103.Transparency = 0.6
UIStroke103.Color = Color3.fromRGB(246, 247, 255)
UIStroke103.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke103.Parent = Frame237
UIStroke103.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame236.Size = UDim2.new(0.25714285714285717, 0, 1, 0)
Frame237.Position = UDim2.new(0.25714285714285717, 0, 0.5, 0)
TextLabel92.Text = "280 ms"
local TextButton68 = Instance.new("TextButton")
TextButton68.BackgroundTransparency = 1
TextButton68.Position = UDim2.fromOffset(6, 22)
TextButton68.Text = ""
TextButton68.ZIndex = 6
TextButton68.Size = UDim2.new(1, -12, 0, 24)
TextButton68.Parent = Frame233
TextButton68.InputBegan:Connect(function(input16, gameProcessed16)
end)
UserInputService.InputChanged:Connect(function(input17, gameProcessed17)
end)
UserInputService.InputEnded:Connect(function(input18, gameProcessed18)
end)
local Frame238 = Instance.new("Frame")
Frame238.BackgroundTransparency = 1
Frame238.Size = UDim2.new(1, 0, 0, 20)
Frame238.Parent = ScrollingFrame4
TextService:GetTextSize("CONTROLS", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel93 = Instance.new("TextLabel")
TextLabel93.Font = Enum.Font.GothamBlack
TextLabel93.BackgroundTransparency = 1
TextLabel93.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel93.Text = "CONTROLS"
TextLabel93.TextSize = 9
TextLabel93.TextXAlignment = Enum.TextXAlignment.Left
TextLabel93.Parent = Frame238
TextLabel93.Size = UDim2.fromOffset(44, 20)
TextLabel93.Position = UDim2.fromOffset(2, 0)
local Frame239 = Instance.new("Frame")
Frame239.Size = UDim2.new(1, -54, 0, 1)
Frame239.BorderSizePixel = 0
Frame239.Position = UDim2.fromOffset(54, 10)
Frame239.Parent = Frame238
Frame239.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient114 = Instance.new("UIGradient")
UIGradient114.Rotation = 0
UIGradient114.Parent = Frame239
UIGradient114.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient114.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local Frame240 = Instance.new("Frame")
Frame240.BackgroundTransparency = 0.1
Frame240.Size = UDim2.new(1, 0, 0, 46)
Frame240.BorderSizePixel = 0
Frame240.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame240.Parent = ScrollingFrame4
local UICorner246 = Instance.new("UICorner")
UICorner246.CornerRadius = UDim.new(0, 12)
UICorner246.Parent = Frame240
local UIStroke104 = Instance.new("UIStroke")
UIStroke104.Thickness = 1
UIStroke104.Transparency = 0.92
UIStroke104.Color = Color3.fromRGB(246, 247, 255)
UIStroke104.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke104.Parent = Frame240
local Frame241 = Instance.new("Frame")
Frame241.Size = UDim2.new(0, 3, 1, -18)
Frame241.BorderSizePixel = 0
Frame241.Position = UDim2.fromOffset(0, 9)
Frame241.Parent = Frame240
local UICorner247 = Instance.new("UICorner")
UICorner247.CornerRadius = UDim.new(0, 2)
UICorner247.Parent = Frame241
Frame241.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient115 = Instance.new("UIGradient")
UIGradient115.Rotation = 90
UIGradient115.Parent = Frame241
UIGradient115.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel94 = Instance.new("TextLabel")
TextLabel94.Font = Enum.Font.GothamBold
TextLabel94.BackgroundTransparency = 1
TextLabel94.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel94.Text = "Lock Position"
TextLabel94.TextSize = 12
TextLabel94.TextXAlignment = Enum.TextXAlignment.Left
TextLabel94.Parent = Frame240
TextLabel94.Size = UDim2.new(1, -72, 0, 18)
TextLabel94.Position = UDim2.fromOffset(14, 6)
local TextLabel95 = Instance.new("TextLabel")
TextLabel95.Font = Enum.Font.GothamMedium
TextLabel95.BackgroundTransparency = 1
TextLabel95.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel95.Text = "disable dragging the window"
TextLabel95.TextSize = 9
TextLabel95.TextXAlignment = Enum.TextXAlignment.Left
TextLabel95.Parent = Frame240
TextLabel95.Size = UDim2.new(1, -72, 0, 13)
TextLabel95.Position = UDim2.fromOffset(14, 25)
local Frame242 = Instance.new("Frame")
Frame242.AnchorPoint = Vector2.new(1, 0.5)
Frame242.Position = UDim2.new(1, -12, 0.5, 0)
Frame242.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame242.BorderSizePixel = 0
Frame242.Size = UDim2.fromOffset(40, 21)
Frame242.Parent = Frame240
local UICorner248 = Instance.new("UICorner")
UICorner248.CornerRadius = UDim.new(0, 11)
UICorner248.Parent = Frame242
local Frame243 = Instance.new("Frame")
Frame243.AnchorPoint = Vector2.new(0, 0.5)
Frame243.Position = UDim2.new(0, 3, 0.5, 0)
Frame243.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
Frame243.BorderSizePixel = 0
Frame243.Size = UDim2.fromOffset(15, 15)
Frame243.Parent = Frame242
local UICorner249 = Instance.new("UICorner")
UICorner249.CornerRadius = UDim.new(0, 8)
UICorner249.Parent = Frame243
local UIStroke105 = Instance.new("UIStroke")
UIStroke105.Thickness = 3
UIStroke105.Transparency = 1
UIStroke105.Color = Color3.fromRGB(246, 247, 255)
UIStroke105.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke105.Parent = Frame243
local TextButton69 = Instance.new("TextButton")
TextButton69.BackgroundTransparency = 1
TextButton69.Text = ""
TextButton69.ZIndex = 5
TextButton69.Size = UDim2.fromScale(1, 1)
TextButton69.Parent = Frame240
local tween345 = TweenService:Create(UIStroke104, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromHSV(0.9, 0.55, 1), Transparency = 0.6 })
tween345:Play()
end)
local tween346 = TweenService:Create(UIStroke104, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255), Transparency = 0.92 })
tween346:Play()
end)
TextButton69.MouseButton1Click:Connect(function()
    Frame241.BackgroundTransparency = 0
    UIStroke105.Color = Color3.fromHSV(0.9, 0.55, 1)
    local tween347 = TweenService:Create(Frame242, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromHSV(0.9, 0.55, 1) })
    tween347:Play()
    local tween348 = TweenService:Create(Frame243, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(1, -18, 0.5, 0) })
    tween348:Play()
    local tween349 = TweenService:Create(UIStroke105, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.55 })
    tween349:Play()
    TextLabel18.Text = "Lock Position ON"
    TextLabel18.TextColor3 = Color3.fromRGB(64, 232, 150)
    Frame39.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    local TextLabel139 = Instance.new("TextLabel")
    TextLabel139.Font = Enum.Font.GothamMedium
    TextLabel139.BackgroundTransparency = 1
    TextLabel139.TextColor3 = Color3.fromRGB(64, 232, 150)
    TextLabel139.Text = "23:00:29  Lock Position ON"
    TextLabel139.TextSize = 10
    TextLabel139.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel139.Parent = ScrollingFrame5
    TextLabel139.LayoutOrder = -32
    TextLabel139.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel139.Size = UDim2.new(1, 0, 0, 13)
end)
Frame241.BackgroundTransparency = 0.85
UIStroke105.Color = Color3.fromHSV(0.52, 0.55, 1)
Frame242.BackgroundColor3 = Color3.fromRGB(48, 52, 78)
Frame243.Position = UDim2.new(0, 3, 0.5, 0)
UIStroke105.Transparency = 1
local Frame244 = Instance.new("Frame")
Frame244.BackgroundTransparency = 0.1
Frame244.Size = UDim2.new(1, 0, 0, 62)
Frame244.BorderSizePixel = 0
Frame244.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame244.Parent = ScrollingFrame4
local UICorner250 = Instance.new("UICorner")
UICorner250.CornerRadius = UDim.new(0, 12)
UICorner250.Parent = Frame244
local UIStroke106 = Instance.new("UIStroke")
UIStroke106.Thickness = 1
UIStroke106.Transparency = 0.92
UIStroke106.Color = Color3.fromRGB(246, 247, 255)
UIStroke106.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke106.Parent = Frame244
local Frame245 = Instance.new("Frame")
Frame245.Size = UDim2.new(0, 3, 1, -18)
Frame245.BorderSizePixel = 0
Frame245.Position = UDim2.fromOffset(0, 9)
Frame245.Parent = Frame244
local UICorner251 = Instance.new("UICorner")
UICorner251.CornerRadius = UDim.new(0, 2)
UICorner251.Parent = Frame245
Frame245.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient116 = Instance.new("UIGradient")
UIGradient116.Rotation = 90
UIGradient116.Parent = Frame245
UIGradient116.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel96 = Instance.new("TextLabel")
TextLabel96.Font = Enum.Font.GothamBlack
TextLabel96.BackgroundTransparency = 1
TextLabel96.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel96.Text = "SCAN KEY"
TextLabel96.TextSize = 8
TextLabel96.TextXAlignment = Enum.TextXAlignment.Left
TextLabel96.Parent = Frame244
TextLabel96.Size = UDim2.fromOffset(110, 10)
TextLabel96.Position = UDim2.fromOffset(18, 8)
local TextButton70 = Instance.new("TextButton")
TextButton70.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton70.Font = Enum.Font.GothamBlack
TextButton70.BorderSizePixel = 0
TextButton70.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton70.Text = "R"
TextButton70.TextSize = 10
TextButton70.AutoButtonColor = false
TextButton70.Parent = Frame244
TextButton70.Position = UDim2.fromOffset(18, 24)
TextButton70.TextSize = 10
TextButton70.Size = UDim2.fromOffset(120, 28)
local UICorner252 = Instance.new("UICorner")
UICorner252.CornerRadius = UDim.new(0, 10)
UICorner252.Parent = TextButton70
local UIStroke107 = Instance.new("UIStroke")
UIStroke107.Thickness = 1
UIStroke107.Transparency = 0.9
UIStroke107.Color = Color3.fromRGB(246, 247, 255)
UIStroke107.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke107.Parent = TextButton70
local UIScale26 = TextButton70:FindFirstChildOfClass("UIScale")
local tween350 = TweenService:Create(UIScale26, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween350:Play()
end)
local tween351 = TweenService:Create(UIScale26, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween351:Play()
end)
TextButton70.MouseButton1Down:Connect(function(x25, y25)
    local tween352 = TweenService:Create(UIScale26, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween352:Play()
end)
local tween353 = TweenService:Create(UIScale26, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween353:Play()
end)
TextButton70.MouseButton1Click:Connect(function()
    local Frame287 = Instance.new("Frame")
    Frame287.BackgroundTransparency = 0.7
    Frame287.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame287.ZIndex = 20
    Frame287.BorderSizePixel = 0
    Frame287.Size = UDim2.fromScale(1, 1)
    Frame287.Parent = TextButton70
    local UICorner452 = Instance.new("UICorner")
    UICorner452.CornerRadius = UDim.new(0, 10)
    UICorner452.Parent = Frame287
    local tween354 = TweenService:Create(Frame287, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween354:Play()
    task.delay(0.38, function(...)
    end)
    TextButton70.Text = "press a key..."
end)
local TextLabel97 = Instance.new("TextLabel")
TextLabel97.Font = Enum.Font.GothamBlack
TextLabel97.BackgroundTransparency = 1
TextLabel97.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel97.Text = "HIDE UI KEY"
TextLabel97.TextSize = 8
TextLabel97.TextXAlignment = Enum.TextXAlignment.Left
TextLabel97.Parent = Frame244
TextLabel97.Size = UDim2.fromOffset(110, 10)
TextLabel97.Position = UDim2.fromOffset(152, 8)
local TextButton71 = Instance.new("TextButton")
TextButton71.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton71.Font = Enum.Font.GothamBlack
TextButton71.BorderSizePixel = 0
TextButton71.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton71.Text = "RightShift"
TextButton71.TextSize = 10
TextButton71.AutoButtonColor = false
TextButton71.Parent = Frame244
TextButton71.Position = UDim2.fromOffset(152, 24)
TextButton71.TextSize = 10
TextButton71.Size = UDim2.fromOffset(120, 28)
local UICorner253 = Instance.new("UICorner")
UICorner253.CornerRadius = UDim.new(0, 10)
UICorner253.Parent = TextButton71
local UIStroke108 = Instance.new("UIStroke")
UIStroke108.Thickness = 1
UIStroke108.Transparency = 0.9
UIStroke108.Color = Color3.fromRGB(246, 247, 255)
UIStroke108.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke108.Parent = TextButton71
local UIScale27 = TextButton71:FindFirstChildOfClass("UIScale")
local tween355 = TweenService:Create(UIScale27, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween355:Play()
end)
local tween356 = TweenService:Create(UIScale27, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween356:Play()
end)
TextButton71.MouseButton1Down:Connect(function(x26, y26)
    local tween357 = TweenService:Create(UIScale27, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween357:Play()
end)
local tween358 = TweenService:Create(UIScale27, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween358:Play()
end)
TextButton71.MouseButton1Click:Connect(function()
    local Frame288 = Instance.new("Frame")
    Frame288.BackgroundTransparency = 0.7
    Frame288.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame288.ZIndex = 20
    Frame288.BorderSizePixel = 0
    Frame288.Size = UDim2.fromScale(1, 1)
    Frame288.Parent = TextButton71
    local UICorner453 = Instance.new("UICorner")
    UICorner453.CornerRadius = UDim.new(0, 10)
    UICorner453.Parent = Frame288
    local tween359 = TweenService:Create(Frame288, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween359:Play()
    task.delay(0.38, function(...)
    end)
    TextButton71.Text = "press a key..."
end)
local Frame246 = Instance.new("Frame")
Frame246.BackgroundTransparency = 1
Frame246.Size = UDim2.new(1, 0, 0, 20)
Frame246.Parent = ScrollingFrame4
TextService:GetTextSize("AI RIDDLE SOLVER", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel98 = Instance.new("TextLabel")
TextLabel98.Font = Enum.Font.GothamBlack
TextLabel98.BackgroundTransparency = 1
TextLabel98.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel98.Text = "AI RIDDLE SOLVER"
TextLabel98.TextSize = 9
TextLabel98.TextXAlignment = Enum.TextXAlignment.Left
TextLabel98.Parent = Frame246
TextLabel98.Size = UDim2.fromOffset(72, 20)
TextLabel98.Position = UDim2.fromOffset(2, 0)
local Frame247 = Instance.new("Frame")
Frame247.Size = UDim2.new(1, -82, 0, 1)
Frame247.BorderSizePixel = 0
Frame247.Position = UDim2.fromOffset(82, 10)
Frame247.Parent = Frame246
Frame247.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient117 = Instance.new("UIGradient")
UIGradient117.Rotation = 0
UIGradient117.Parent = Frame247
UIGradient117.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient117.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local Frame248 = Instance.new("Frame")
Frame248.BackgroundTransparency = 0.1
Frame248.Size = UDim2.new(1, 0, 0, 86)
Frame248.BorderSizePixel = 0
Frame248.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
Frame248.Parent = ScrollingFrame4
local UICorner254 = Instance.new("UICorner")
UICorner254.CornerRadius = UDim.new(0, 12)
UICorner254.Parent = Frame248
local UIStroke109 = Instance.new("UIStroke")
UIStroke109.Thickness = 1
UIStroke109.Transparency = 0.92
UIStroke109.Color = Color3.fromRGB(246, 247, 255)
UIStroke109.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke109.Parent = Frame248
local Frame249 = Instance.new("Frame")
Frame249.Size = UDim2.new(0, 3, 1, -18)
Frame249.BorderSizePixel = 0
Frame249.Position = UDim2.fromOffset(0, 9)
Frame249.Parent = Frame248
local UICorner255 = Instance.new("UICorner")
UICorner255.CornerRadius = UDim.new(0, 2)
UICorner255.Parent = Frame249
Frame249.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient118 = Instance.new("UIGradient")
UIGradient118.Rotation = 90
UIGradient118.Parent = Frame249
UIGradient118.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
local TextLabel99 = Instance.new("TextLabel")
TextLabel99.Font = Enum.Font.GothamMedium
TextLabel99.BackgroundTransparency = 1
TextLabel99.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel99.Text = "API KEY  (Gemini or OpenRouter sk-or-...)"
TextLabel99.TextSize = 9
TextLabel99.TextXAlignment = Enum.TextXAlignment.Left
TextLabel99.Parent = Frame248
TextLabel99.Size = UDim2.new(1, -24, 0, 12)
TextLabel99.Position = UDim2.fromOffset(14, 7)
local TextBox3 = Instance.new("TextBox")
TextBox3.Size = UDim2.new(1, -96, 0, 30)
TextBox3.TextXAlignment = Enum.TextXAlignment.Left
TextBox3.TextColor3 = Color3.fromRGB(246, 247, 255)
TextBox3.Text = ""
TextBox3.Position = UDim2.fromOffset(12, 26)
TextBox3.ClipsDescendants = true
TextBox3.BorderSizePixel = 0
TextBox3.Font = Enum.Font.GothamMedium
TextBox3.BackgroundTransparency = 0.2
TextBox3.PlaceholderColor3 = Color3.fromRGB(96, 100, 126)
TextBox3.ClearTextOnFocus = false
TextBox3.PlaceholderText = "paste your own key here"
TextBox3.TextSize = 11
TextBox3.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextBox3.Parent = Frame248
local UICorner256 = Instance.new("UICorner")
UICorner256.CornerRadius = UDim.new(0, 10)
UICorner256.Parent = TextBox3
local UIPadding25 = Instance.new("UIPadding")
UIPadding25.PaddingTop = UDim.new(0, 0)
UIPadding25.PaddingBottom = UDim.new(0, 0)
UIPadding25.PaddingLeft = UDim.new(0, 10)
UIPadding25.PaddingRight = UDim.new(0, 6)
UIPadding25.Parent = TextBox3
TextBox3.Text = ""
TextBox3.Text = ""
end)
TextBox3.FocusLost:Connect(function(enterPressed3, inputObject3)
    TextBox3.Text = ""
    local Frame289 = Instance.new("Frame")
    Frame289.LayoutOrder = 7
    Frame289.BackgroundTransparency = 1
    Frame289.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
    Frame289.BorderSizePixel = 0
    Frame289.Size = UDim2.fromOffset(260, 30)
    Frame289.Parent = Frame48
    local UICorner454 = Instance.new("UICorner")
    UICorner454.CornerRadius = UDim.new(0, 15)
    UICorner454.Parent = Frame289
    local UIStroke275 = Instance.new("UIStroke")
    UIStroke275.Thickness = 1.2
    UIStroke275.Transparency = 1
    UIStroke275.Color = Color3.fromRGB(64, 232, 150)
    UIStroke275.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke275.Parent = Frame289
    local Frame290 = Instance.new("Frame")
    Frame290.BackgroundTransparency = 1
    Frame290.Position = UDim2.fromOffset(10, 8)
    Frame290.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    Frame290.BorderSizePixel = 0
    Frame290.Size = UDim2.new(0, 3, 1, -16)
    Frame290.Parent = Frame289
    local UICorner455 = Instance.new("UICorner")
    UICorner455.CornerRadius = UDim.new(0, 2)
    UICorner455.Parent = Frame290
    local Frame291 = Instance.new("Frame")
    Frame291.BackgroundTransparency = 1
    Frame291.Position = UDim2.new(0, 16, 1, -4)
    Frame291.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    Frame291.BorderSizePixel = 0
    Frame291.Size = UDim2.new(1, -32, 0, 2)
    Frame291.Parent = Frame289
    local UICorner456 = Instance.new("UICorner")
    UICorner456.CornerRadius = UDim.new(0, 1)
    UICorner456.Parent = Frame291
    local TextLabel140 = Instance.new("TextLabel")
    TextLabel140.Font = Enum.Font.GothamBold
    TextLabel140.BackgroundTransparency = 1
    TextLabel140.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextLabel140.Text = "AI key cleared"
    TextLabel140.TextSize = 11
    TextLabel140.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel140.Parent = Frame289
    TextLabel140.TextTransparency = 1
    TextLabel140.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel140.Size = UDim2.fromScale(1, 1)
    local tween360 = TweenService:Create(Frame289, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.04 })
    tween360:Play()
    local tween361 = TweenService:Create(UIStroke275, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.2 })
    tween361:Play()
    local tween362 = TweenService:Create(TextLabel140, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextTransparency = 0 })
    tween362:Play()
    local tween363 = TweenService:Create(Frame290, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
    tween363:Play()
    local tween364 = TweenService:Create(Frame291, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.3 })
    tween364:Play()
    local tween365 = TweenService:Create(Frame291, TweenInfo.new(2.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Size = UDim2.new(0, 0, 0, 2) })
    tween365:Play()
    task.delay(2.2, function(...)
    end)
end)
local TextButton72 = Instance.new("TextButton")
TextButton72.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
TextButton72.Font = Enum.Font.GothamBlack
TextButton72.BorderSizePixel = 0
TextButton72.TextColor3 = Color3.fromRGB(7, 8, 14)
TextButton72.Text = "TEST"
TextButton72.TextSize = 10
TextButton72.AutoButtonColor = false
TextButton72.Parent = Frame248
TextButton72.AnchorPoint = Vector2.new(1, 0)
TextButton72.Position = UDim2.new(1, -12, 0, 26)
TextButton72.TextSize = 11
TextButton72.Size = UDim2.fromOffset(68, 30)
local UICorner257 = Instance.new("UICorner")
UICorner257.CornerRadius = UDim.new(0, 10)
UICorner257.Parent = TextButton72
TextButton72.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
local UIGradient119 = Instance.new("UIGradient")
UIGradient119.Rotation = 90
UIGradient119.Transparency = NumberSequence.new(0, 0.25)
UIGradient119.Parent = TextButton72
local UIScale28 = TextButton72:FindFirstChildOfClass("UIScale")
local tween366 = TweenService:Create(UIScale28, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween366:Play()
end)
local tween367 = TweenService:Create(UIScale28, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween367:Play()
end)
TextButton72.MouseButton1Down:Connect(function(x27, y27)
    local tween368 = TweenService:Create(UIScale28, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween368:Play()
end)
local tween369 = TweenService:Create(UIScale28, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween369:Play()
end)
TextButton72.MouseButton1Click:Connect(function()
    local Frame292 = Instance.new("Frame")
    Frame292.BackgroundTransparency = 0.7
    Frame292.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame292.ZIndex = 20
    Frame292.BorderSizePixel = 0
    Frame292.Size = UDim2.fromScale(1, 1)
    Frame292.Parent = TextButton72
    local UICorner457 = Instance.new("UICorner")
    UICorner457.CornerRadius = UDim.new(0, 10)
    UICorner457.Parent = Frame292
    local tween370 = TweenService:Create(Frame292, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween370:Play()
    task.delay(0.38, function(...)
    end)
    local Frame293 = Instance.new("Frame")
    Frame293.LayoutOrder = 8
    Frame293.BackgroundTransparency = 1
    Frame293.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
    Frame293.BorderSizePixel = 0
    Frame293.Size = UDim2.fromOffset(260, 30)
    Frame293.Parent = Frame48
    local UICorner458 = Instance.new("UICorner")
    UICorner458.CornerRadius = UDim.new(0, 15)
    UICorner458.Parent = Frame293
    local UIStroke276 = Instance.new("UIStroke")
    UIStroke276.Thickness = 1.2
    UIStroke276.Transparency = 1
    UIStroke276.Color = Color3.fromRGB(255, 92, 112)
    UIStroke276.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke276.Parent = Frame293
    local Frame294 = Instance.new("Frame")
    Frame294.BackgroundTransparency = 1
    Frame294.Position = UDim2.fromOffset(10, 8)
    Frame294.BackgroundColor3 = Color3.fromRGB(255, 92, 112)
    Frame294.BorderSizePixel = 0
    Frame294.Size = UDim2.new(0, 3, 1, -16)
    Frame294.Parent = Frame293
    local UICorner459 = Instance.new("UICorner")
    UICorner459.CornerRadius = UDim.new(0, 2)
    UICorner459.Parent = Frame294
    local Frame295 = Instance.new("Frame")
    Frame295.BackgroundTransparency = 1
    Frame295.Position = UDim2.new(0, 16, 1, -4)
    Frame295.BackgroundColor3 = Color3.fromRGB(255, 92, 112)
    Frame295.BorderSizePixel = 0
    Frame295.Size = UDim2.new(1, -32, 0, 2)
    Frame295.Parent = Frame293
    local UICorner460 = Instance.new("UICorner")
    UICorner460.CornerRadius = UDim.new(0, 1)
    UICorner460.Parent = Frame295
    local TextLabel141 = Instance.new("TextLabel")
    TextLabel141.Font = Enum.Font.GothamBold
    TextLabel141.BackgroundTransparency = 1
    TextLabel141.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextLabel141.Text = "paste a key first"
    TextLabel141.TextSize = 11
    TextLabel141.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel141.Parent = Frame293
    TextLabel141.TextTransparency = 1
    TextLabel141.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel141.Size = UDim2.fromScale(1, 1)
    local tween371 = TweenService:Create(Frame293, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.04 })
    tween371:Play()
    local tween372 = TweenService:Create(UIStroke276, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.2 })
    tween372:Play()
    local tween373 = TweenService:Create(TextLabel141, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextTransparency = 0 })
    tween373:Play()
    local tween374 = TweenService:Create(Frame294, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
    tween374:Play()
    local tween375 = TweenService:Create(Frame295, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.3 })
    tween375:Play()
    local tween376 = TweenService:Create(Frame295, TweenInfo.new(2.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Size = UDim2.new(0, 0, 0, 2) })
    tween376:Play()
    task.delay(2.2, function(...)
    end)
end)
local Frame250 = Instance.new("Frame")
Frame250.BackgroundTransparency = 1
Frame250.Size = UDim2.new(1, 0, 0, 20)
Frame250.Parent = ScrollingFrame4
TextService:GetTextSize("ACTIONS", 9, Enum.Font.GothamBlack, Vector2.new(1000, 20))
local TextLabel100 = Instance.new("TextLabel")
TextLabel100.Font = Enum.Font.GothamBlack
TextLabel100.BackgroundTransparency = 1
TextLabel100.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel100.Text = "ACTIONS"
TextLabel100.TextSize = 9
TextLabel100.TextXAlignment = Enum.TextXAlignment.Left
TextLabel100.Parent = Frame250
TextLabel100.Size = UDim2.fromOffset(36, 20)
TextLabel100.Position = UDim2.fromOffset(2, 0)
local Frame251 = Instance.new("Frame")
Frame251.Size = UDim2.new(1, -46, 0, 1)
Frame251.BorderSizePixel = 0
Frame251.Position = UDim2.fromOffset(46, 10)
Frame251.Parent = Frame250
Frame251.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
local UIGradient120 = Instance.new("UIGradient")
UIGradient120.Rotation = 0
UIGradient120.Parent = Frame251
UIGradient120.Color = ColorSequence.new(Color3.fromHSV(0.52, 0.55, 1), Color3.fromHSV(0.62, 0.6, 1))
UIGradient120.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
local TextButton73 = Instance.new("TextButton")
TextButton73.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
TextButton73.Font = Enum.Font.GothamBlack
TextButton73.BorderSizePixel = 0
TextButton73.TextColor3 = Color3.fromRGB(7, 8, 14)
TextButton73.Text = "SAVE CONFIG"
TextButton73.TextSize = 10
TextButton73.AutoButtonColor = false
TextButton73.Parent = ScrollingFrame4
TextButton73.TextSize = 11
TextButton73.Size = UDim2.new(1, 0, 0, 34)
local UICorner258 = Instance.new("UICorner")
UICorner258.CornerRadius = UDim.new(0, 10)
UICorner258.Parent = TextButton73
TextButton73.BackgroundColor3 = Color3.fromHSV(0.52, 0.55, 1)
local UIGradient121 = Instance.new("UIGradient")
UIGradient121.Rotation = 90
UIGradient121.Transparency = NumberSequence.new(0, 0.25)
UIGradient121.Parent = TextButton73
local UIScale29 = TextButton73:FindFirstChildOfClass("UIScale")
local tween377 = TweenService:Create(UIScale29, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween377:Play()
end)
local tween378 = TweenService:Create(UIScale29, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween378:Play()
end)
TextButton73.MouseButton1Down:Connect(function(x28, y28)
    local tween379 = TweenService:Create(UIScale29, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween379:Play()
end)
local tween380 = TweenService:Create(UIScale29, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween380:Play()
end)
TextButton73.MouseButton1Click:Connect(function()
    local Frame296 = Instance.new("Frame")
    Frame296.BackgroundTransparency = 0.7
    Frame296.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame296.ZIndex = 20
    Frame296.BorderSizePixel = 0
    Frame296.Size = UDim2.fromScale(1, 1)
    Frame296.Parent = TextButton73
    local UICorner461 = Instance.new("UICorner")
    UICorner461.CornerRadius = UDim.new(0, 10)
    UICorner461.Parent = Frame296
    local tween381 = TweenService:Create(Frame296, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween381:Play()
    task.delay(0.38, function(...)
    end)
    HttpService:JSONEncode({
    aiKey = "",
    antiLag = false,
    autoScanArmed = true,
    autoSubmit = false,
    bgDim = 0.3,
    ekAuto = false,
    ekMode = "Delete",
    ekOn = true,
    everyWord = false,
    flatMat = false,
    fpsBoost = false,
    fpsCap = 144,
    fxOn = false,
    glass = 0.06,
    hideKey = "RightShift",
    hideOthers = false,
    hideTex = false,
    hue = 0.9,
    keywords = { "admin", "meteor", "tornado", "vfx", "firework", "comet", "eclipse", "effect" },
    lockUI = true,
    muteWorld = false,
    retypeInvalid = false,
    riddleAI = false,
    scanKey = "R",
    sendCount = 2,
    sendGap = 0.28,
    submitAfter = 2,
    uiScale = 1
    })
    writefile("AMwZ_Sab_RNG_Config.json", "{\"aiKey\":\"\",\"antiLag\":false,\"autoScanArmed\":true,\"autoSubmit\":false,\"bgDim\":0.3,\"ekAuto\":false,\"ekMode\":\"Delete\",\"ekOn\":true,\"everyWord\":false,\"flatMat\":false,\"fpsBoost\":false,\"fpsCap\":144,\"fxOn\":false,\"glass\":0.06,\"hideKey\":\"RightShift\",\"hideOthers\":false,\"hideTex\":false,\"hue\":0.9,\"keywords\":[\"admin\",\"meteor\",\"tornado\",\"vfx\",\"firework\",\"comet\",\"eclipse\",\"effect\"],\"lockUI\":true,\"muteWorld\":false,\"retypeInvalid\":false,\"riddleAI\":false,\"scanKey\":\"R\",\"sendCount\":2,\"sendGap\":0.28,\"submitAfter\":2,\"uiScale\":1}")
    local Frame297 = Instance.new("Frame")
    Frame297.LayoutOrder = 9
    Frame297.BackgroundTransparency = 1
    Frame297.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
    Frame297.BorderSizePixel = 0
    Frame297.Size = UDim2.fromOffset(260, 30)
    Frame297.Parent = Frame48
    local UICorner462 = Instance.new("UICorner")
    UICorner462.CornerRadius = UDim.new(0, 15)
    UICorner462.Parent = Frame297
    local UIStroke277 = Instance.new("UIStroke")
    UIStroke277.Thickness = 1.2
    UIStroke277.Transparency = 1
    UIStroke277.Color = Color3.fromRGB(64, 232, 150)
    UIStroke277.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke277.Parent = Frame297
    local Frame298 = Instance.new("Frame")
    Frame298.BackgroundTransparency = 1
    Frame298.Position = UDim2.fromOffset(10, 8)
    Frame298.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    Frame298.BorderSizePixel = 0
    Frame298.Size = UDim2.new(0, 3, 1, -16)
    Frame298.Parent = Frame297
    local UICorner463 = Instance.new("UICorner")
    UICorner463.CornerRadius = UDim.new(0, 2)
    UICorner463.Parent = Frame298
    local Frame299 = Instance.new("Frame")
    Frame299.BackgroundTransparency = 1
    Frame299.Position = UDim2.new(0, 16, 1, -4)
    Frame299.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    Frame299.BorderSizePixel = 0
    Frame299.Size = UDim2.new(1, -32, 0, 2)
    Frame299.Parent = Frame297
    local UICorner464 = Instance.new("UICorner")
    UICorner464.CornerRadius = UDim.new(0, 1)
    UICorner464.Parent = Frame299
    local TextLabel142 = Instance.new("TextLabel")
    TextLabel142.Font = Enum.Font.GothamBold
    TextLabel142.BackgroundTransparency = 1
    TextLabel142.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextLabel142.Text = "Config saved"
    TextLabel142.TextSize = 11
    TextLabel142.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel142.Parent = Frame297
    TextLabel142.TextTransparency = 1
    TextLabel142.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel142.Size = UDim2.fromScale(1, 1)
    local tween382 = TweenService:Create(Frame297, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.04 })
    tween382:Play()
    local tween383 = TweenService:Create(UIStroke277, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.2 })
    tween383:Play()
    local tween384 = TweenService:Create(TextLabel142, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextTransparency = 0 })
    tween384:Play()
    local tween385 = TweenService:Create(Frame298, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
    tween385:Play()
    local tween386 = TweenService:Create(Frame299, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.3 })
    tween386:Play()
    local tween387 = TweenService:Create(Frame299, TweenInfo.new(2.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Size = UDim2.new(0, 0, 0, 2) })
    tween387:Play()
    task.delay(2.2, function(...)
    end)
    TextLabel18.Text = "config saved"
    TextLabel18.TextColor3 = Color3.fromRGB(64, 232, 150)
    Frame39.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    local TextLabel143 = Instance.new("TextLabel")
    TextLabel143.Font = Enum.Font.GothamMedium
    TextLabel143.BackgroundTransparency = 1
    TextLabel143.TextColor3 = Color3.fromRGB(64, 232, 150)
    TextLabel143.Text = "23:00:29  config saved"
    TextLabel143.TextSize = 10
    TextLabel143.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel143.Parent = ScrollingFrame5
    TextLabel143.LayoutOrder = -33
    TextLabel143.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel143.Size = UDim2.new(1, 0, 0, 13)
end)
local TextButton74 = Instance.new("TextButton")
TextButton74.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton74.Font = Enum.Font.GothamBlack
TextButton74.BorderSizePixel = 0
TextButton74.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton74.Text = "COPY DISCORD"
TextButton74.TextSize = 10
TextButton74.AutoButtonColor = false
TextButton74.Parent = ScrollingFrame4
TextButton74.TextSize = 11
TextButton74.Size = UDim2.new(1, 0, 0, 34)
local UICorner259 = Instance.new("UICorner")
UICorner259.CornerRadius = UDim.new(0, 10)
UICorner259.Parent = TextButton74
local UIStroke110 = Instance.new("UIStroke")
UIStroke110.Thickness = 1
UIStroke110.Transparency = 0.9
UIStroke110.Color = Color3.fromRGB(246, 247, 255)
UIStroke110.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke110.Parent = TextButton74
local UIScale30 = TextButton74:FindFirstChildOfClass("UIScale")
local tween388 = TweenService:Create(UIScale30, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween388:Play()
end)
local tween389 = TweenService:Create(UIScale30, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween389:Play()
end)
TextButton74.MouseButton1Down:Connect(function(x29, y29)
    local tween390 = TweenService:Create(UIScale30, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween390:Play()
end)
local tween391 = TweenService:Create(UIScale30, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween391:Play()
end)
TextButton74.MouseButton1Click:Connect(function()
    local Frame300 = Instance.new("Frame")
    Frame300.BackgroundTransparency = 0.7
    Frame300.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame300.ZIndex = 20
    Frame300.BorderSizePixel = 0
    Frame300.Size = UDim2.fromScale(1, 1)
    Frame300.Parent = TextButton74
    local UICorner465 = Instance.new("UICorner")
    UICorner465.CornerRadius = UDim.new(0, 10)
    UICorner465.Parent = Frame300
    local tween392 = TweenService:Create(Frame300, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween392:Play()
    task.delay(0.38, function(...)
    end)
    setclipboard("discord.gg/xyntrix")
    local Frame301 = Instance.new("Frame")
    Frame301.LayoutOrder = 10
    Frame301.BackgroundTransparency = 1
    Frame301.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
    Frame301.BorderSizePixel = 0
    Frame301.Size = UDim2.fromOffset(260, 30)
    Frame301.Parent = Frame48
    local UICorner466 = Instance.new("UICorner")
    UICorner466.CornerRadius = UDim.new(0, 15)
    UICorner466.Parent = Frame301
    local UIStroke278 = Instance.new("UIStroke")
    UIStroke278.Thickness = 1.2
    UIStroke278.Transparency = 1
    UIStroke278.Color = Color3.fromRGB(64, 232, 150)
    UIStroke278.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke278.Parent = Frame301
    local Frame302 = Instance.new("Frame")
    Frame302.BackgroundTransparency = 1
    Frame302.Position = UDim2.fromOffset(10, 8)
    Frame302.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    Frame302.BorderSizePixel = 0
    Frame302.Size = UDim2.new(0, 3, 1, -16)
    Frame302.Parent = Frame301
    local UICorner467 = Instance.new("UICorner")
    UICorner467.CornerRadius = UDim.new(0, 2)
    UICorner467.Parent = Frame302
    local Frame303 = Instance.new("Frame")
    Frame303.BackgroundTransparency = 1
    Frame303.Position = UDim2.new(0, 16, 1, -4)
    Frame303.BackgroundColor3 = Color3.fromRGB(64, 232, 150)
    Frame303.BorderSizePixel = 0
    Frame303.Size = UDim2.new(1, -32, 0, 2)
    Frame303.Parent = Frame301
    local UICorner468 = Instance.new("UICorner")
    UICorner468.CornerRadius = UDim.new(0, 1)
    UICorner468.Parent = Frame303
    local TextLabel144 = Instance.new("TextLabel")
    TextLabel144.Font = Enum.Font.GothamBold
    TextLabel144.BackgroundTransparency = 1
    TextLabel144.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextLabel144.Text = "Discord copied"
    TextLabel144.TextSize = 11
    TextLabel144.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel144.Parent = Frame301
    TextLabel144.TextTransparency = 1
    TextLabel144.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel144.Size = UDim2.fromScale(1, 1)
    local tween393 = TweenService:Create(Frame301, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.04 })
    tween393:Play()
    local tween394 = TweenService:Create(UIStroke278, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.2 })
    tween394:Play()
    local tween395 = TweenService:Create(TextLabel144, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextTransparency = 0 })
    tween395:Play()
    local tween396 = TweenService:Create(Frame302, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
    tween396:Play()
    local tween397 = TweenService:Create(Frame303, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.3 })
    tween397:Play()
    local tween398 = TweenService:Create(Frame303, TweenInfo.new(2.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Size = UDim2.new(0, 0, 0, 2) })
    tween398:Play()
    task.delay(2.2, function(...)
    end)
end)
local TextButton75 = Instance.new("TextButton")
TextButton75.BackgroundColor3 = Color3.fromRGB(30, 33, 52)
TextButton75.Font = Enum.Font.GothamBlack
TextButton75.BorderSizePixel = 0
TextButton75.TextColor3 = Color3.fromRGB(246, 247, 255)
TextButton75.Text = "RESET CONFIG"
TextButton75.TextSize = 10
TextButton75.AutoButtonColor = false
TextButton75.Parent = ScrollingFrame4
TextButton75.TextSize = 11
TextButton75.Size = UDim2.new(1, 0, 0, 34)
local UICorner260 = Instance.new("UICorner")
UICorner260.CornerRadius = UDim.new(0, 10)
UICorner260.Parent = TextButton75
local UIStroke111 = Instance.new("UIStroke")
UIStroke111.Thickness = 1
UIStroke111.Transparency = 0.9
UIStroke111.Color = Color3.fromRGB(246, 247, 255)
UIStroke111.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke111.Parent = TextButton75
local UIScale31 = TextButton75:FindFirstChildOfClass("UIScale")
local tween399 = TweenService:Create(UIScale31, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1.04 })
tween399:Play()
end)
local tween400 = TweenService:Create(UIScale31, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })
tween400:Play()
end)
TextButton75.MouseButton1Down:Connect(function(x30, y30)
    local tween401 = TweenService:Create(UIScale31, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 0.95 })
    tween401:Play()
end)
local tween402 = TweenService:Create(UIScale31, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1.04 })
tween402:Play()
end)
TextButton75.MouseButton1Click:Connect(function()
    local Frame304 = Instance.new("Frame")
    Frame304.BackgroundTransparency = 0.7
    Frame304.BackgroundColor3 = Color3.fromRGB(246, 247, 255)
    Frame304.ZIndex = 20
    Frame304.BorderSizePixel = 0
    Frame304.Size = UDim2.fromScale(1, 1)
    Frame304.Parent = TextButton75
    local UICorner469 = Instance.new("UICorner")
    UICorner469.CornerRadius = UDim.new(0, 10)
    UICorner469.Parent = Frame304
    local tween403 = TweenService:Create(Frame304, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
    tween403:Play()
    task.delay(0.38, function(...)
    end)
    local Frame305 = Instance.new("Frame")
    Frame305.LayoutOrder = 11
    Frame305.BackgroundTransparency = 1
    Frame305.BackgroundColor3 = Color3.fromRGB(18, 20, 33)
    Frame305.BorderSizePixel = 0
    Frame305.Size = UDim2.fromOffset(260, 30)
    Frame305.Parent = Frame48
    local UICorner470 = Instance.new("UICorner")
    UICorner470.CornerRadius = UDim.new(0, 15)
    UICorner470.Parent = Frame305
    local UIStroke279 = Instance.new("UIStroke")
    UIStroke279.Thickness = 1.2
    UIStroke279.Transparency = 1
    UIStroke279.Color = Color3.fromRGB(255, 208, 92)
    UIStroke279.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke279.Parent = Frame305
    local Frame306 = Instance.new("Frame")
    Frame306.BackgroundTransparency = 1
    Frame306.Position = UDim2.fromOffset(10, 8)
    Frame306.BackgroundColor3 = Color3.fromRGB(255, 208, 92)
    Frame306.BorderSizePixel = 0
    Frame306.Size = UDim2.new(0, 3, 1, -16)
    Frame306.Parent = Frame305
    local UICorner471 = Instance.new("UICorner")
    UICorner471.CornerRadius = UDim.new(0, 2)
    UICorner471.Parent = Frame306
    local Frame307 = Instance.new("Frame")
    Frame307.BackgroundTransparency = 1
    Frame307.Position = UDim2.new(0, 16, 1, -4)
    Frame307.BackgroundColor3 = Color3.fromRGB(255, 208, 92)
    Frame307.BorderSizePixel = 0
    Frame307.Size = UDim2.new(1, -32, 0, 2)
    Frame307.Parent = Frame305
    local UICorner472 = Instance.new("UICorner")
    UICorner472.CornerRadius = UDim.new(0, 1)
    UICorner472.Parent = Frame307
    local TextLabel145 = Instance.new("TextLabel")
    TextLabel145.Font = Enum.Font.GothamBold
    TextLabel145.BackgroundTransparency = 1
    TextLabel145.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextLabel145.Text = "Config reset | re-execute the script"
    TextLabel145.TextSize = 11
    TextLabel145.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel145.Parent = Frame305
    TextLabel145.TextTransparency = 1
    TextLabel145.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel145.Size = UDim2.fromScale(1, 1)
    local tween404 = TweenService:Create(Frame305, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.04 })
    tween404:Play()
    local tween405 = TweenService:Create(UIStroke279, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Transparency = 0.2 })
    tween405:Play()
    local tween406 = TweenService:Create(TextLabel145, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextTransparency = 0 })
    tween406:Play()
    local tween407 = TweenService:Create(Frame306, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
    tween407:Play()
    local tween408 = TweenService:Create(Frame307, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0.3 })
    tween408:Play()
    local tween409 = TweenService:Create(Frame307, TweenInfo.new(2.2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), { Size = UDim2.new(0, 0, 0, 2) })
    tween409:Play()
    task.delay(2.2, function(...)
    end)
end)
Frame19.InputBegan:Connect(function(input19, gameProcessed19)
end)
UserInputService.InputEnded:Connect(function(input20, gameProcessed20)
end)
UserInputService.InputChanged:Connect(function(input21, gameProcessed21)
end)
UserInputService.InputBegan:Connect(function(input22, gameProcessed22)
end)
task.spawn(function(...)
end)
task.spawn(function(...)
end)
RunService.Heartbeat:Connect(function(deltaTime2)
end)
task.spawn(function(...)
end)
local tween37 = TweenService:Create(Frame37, TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(4, 7) })
tween37:Play()
ScrollingFrame.Visible = true
TextLabel10.TextColor3 = Color3.fromRGB(7, 8, 14)
TextLabel11.TextColor3 = Color3.fromRGB(7, 8, 14)
ScrollingFrame.Position = UDim2.fromOffset(84, 14)
local tween38 = TweenService:Create(ScrollingFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(84, 0) })
tween38:Play()
ScrollingFrame2.Visible = false
TextLabel12.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel13.TextColor3 = Color3.fromRGB(96, 100, 126)
ScrollingFrame3.Visible = false
TextLabel14.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel15.TextColor3 = Color3.fromRGB(96, 100, 126)
ScrollingFrame4.Visible = false
TextLabel16.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel17.TextColor3 = Color3.fromRGB(96, 100, 126)
TextLabel8.Text = "START SCAN"
TextLabel9.Text = "press R"
local tween39 = TweenService:Create(Frame29, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
tween39:Play()
local tween40 = TweenService:Create(Frame28, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
tween40:Play()
UIStroke11.Color = Color3.fromRGB(246, 247, 255)
local tween41 = TweenService:Create(Frame34, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { BackgroundColor3 = Color3.fromRGB(246, 247, 255) })
tween41:Play()
local tween42 = TweenService:Create(UIStroke12, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Color = Color3.fromRGB(246, 247, 255) })
tween42:Play()
local tween43 = TweenService:Create(TextLabel8, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { TextColor3 = Color3.fromRGB(246, 247, 255) })
tween43:Play()
tween24:Pause()
tween25:Pause()
Frame31.BackgroundTransparency = 1
Frame32.BackgroundTransparency = 1
TextLabel18.Text = "ready | R = scan | only \"Name:\" dev msgs"
TextLabel18.TextColor3 = Color3.fromRGB(152, 156, 182)
Frame39.BackgroundColor3 = Color3.fromRGB(152, 156, 182)
local TextLabel101 = Instance.new("TextLabel")
TextLabel101.Font = Enum.Font.GothamMedium
TextLabel101.BackgroundTransparency = 1
TextLabel101.TextColor3 = Color3.fromRGB(152, 156, 182)
TextLabel101.Text = "23:00:29  ready | R = scan | only \"Name:\" dev msgs"
TextLabel101.TextSize = 10
TextLabel101.TextXAlignment = Enum.TextXAlignment.Left
TextLabel101.Parent = ScrollingFrame5
TextLabel101.LayoutOrder = -1
TextLabel101.TextTruncate = Enum.TextTruncate.AtEnd
TextLabel101.Size = UDim2.new(1, 0, 0, 13)
TextLabel7.Text = "-"
TextLabel7.TextColor3 = Color3.fromRGB(96, 100, 126)
tween21:Pause()
Frame26.Visible = false
task.delay(2, function(...)
end)
local Head2 = Players.LocalPlayer.Character:FindFirstChild("Head")
local AMwZ_Sab_HeadTag2 = Head2:FindFirstChild("AMwZ_Sab_HeadTag")
AMwZ_Sab_HeadTag2:Destroy()
local BillboardGui = Instance.new("BillboardGui")
BillboardGui.MaxDistance = 120
BillboardGui.Name = "AMwZ_Sab_HeadTag"
BillboardGui.StudsOffset = Vector3.new(0, 2.7000000476837158, 0)
BillboardGui.AlwaysOnTop = true
BillboardGui.Size = UDim2.fromOffset(200, 22)
BillboardGui.Parent = Head2
local TextLabel102 = Instance.new("TextLabel")
TextLabel102.Font = Enum.Font.GothamBlack
TextLabel102.BackgroundTransparency = 1
TextLabel102.TextColor3 = Color3.fromRGB(246, 247, 255)
TextLabel102.Text = "discord.gg/xyntrix"
TextLabel102.TextSize = 14
TextLabel102.Size = UDim2.fromScale(1, 1)
TextLabel102.Parent = BillboardGui
local UIStroke112 = Instance.new("UIStroke")
UIStroke112.Thickness = 1.2
UIStroke112.Transparency = 0.3
UIStroke112.Color = Color3.new(0, 0, 0)
UIStroke112.Parent = TextLabel102
local tween44 = TweenService:Create(TextLabel102, TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { TextTransparency = 0.35 })
tween44:Play()
Players.LocalPlayer.CharacterAdded:Connect(function(character)
    task.wait(0.5)
    local Head3 = Players.LocalPlayer.Character:FindFirstChild("Head")
    local AMwZ_Sab_HeadTag3 = Head3:FindFirstChild("AMwZ_Sab_HeadTag")
    AMwZ_Sab_HeadTag3:Destroy()
    local BillboardGui2 = Instance.new("BillboardGui")
    BillboardGui2.MaxDistance = 120
    BillboardGui2.Name = "AMwZ_Sab_HeadTag"
    BillboardGui2.StudsOffset = Vector3.new(0, 2.7000000476837158, 0)
    BillboardGui2.AlwaysOnTop = true
    BillboardGui2.Size = UDim2.fromOffset(200, 22)
    BillboardGui2.Parent = Head3
    local TextLabel146 = Instance.new("TextLabel")
    TextLabel146.Font = Enum.Font.GothamBlack
    TextLabel146.BackgroundTransparency = 1
    TextLabel146.TextColor3 = Color3.fromRGB(246, 247, 255)
    TextLabel146.Text = "discord.gg/xyntrix"
    TextLabel146.TextSize = 14
    TextLabel146.Size = UDim2.fromScale(1, 1)
    TextLabel146.Parent = BillboardGui2
    local UIStroke280 = Instance.new("UIStroke")
    UIStroke280.Thickness = 1.2
    UIStroke280.Transparency = 0.3
    UIStroke280.Color = Color3.new(0, 0, 0)
    UIStroke280.Parent = TextLabel146
    local tween410 = TweenService:Create(TextLabel146, TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { TextTransparency = 0.35 })
    tween410:Play()
end)
task.spawn(function(...)
    ReplicatedStorage:FindFirstChild("Controllers")
    local Controllers = ReplicatedStorage:FindFirstChild("Controllers")
    local NotificationController = Controllers:FindFirstChild("NotificationController", true)
    require(NotificationController)
    TextLabel18.Text = "notify remote not found | using fallbacks"
    TextLabel18.TextColor3 = Color3.fromRGB(255, 208, 92)
    Frame39.BackgroundColor3 = Color3.fromRGB(255, 208, 92)
    local TextLabel103 = Instance.new("TextLabel")
    TextLabel103.Font = Enum.Font.GothamMedium
    TextLabel103.BackgroundTransparency = 1
    TextLabel103.TextColor3 = Color3.fromRGB(152, 156, 182)
    TextLabel103.Text = "23:00:29  notify remote not found | using fallbacks"
    TextLabel103.TextSize = 10
    TextLabel103.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel103.Parent = ScrollingFrame5
    TextLabel103.LayoutOrder = -2
    TextLabel103.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel103.Size = UDim2.new(1, 0, 0, 13)
    local descendants = ReplicatedStorage:GetDescendants()
    for i, v in ipairs(descendants) do
        local result = tostring(v.Name):match("^%s*(.-)%s*$")
        string.lower(result):find("announce", 1, true)
    end)
end
ReplicatedStorage.DescendantAdded:Connect(function(descendant)
    task.defer(function(...)
    end)
end)
local playerByUserId = Players:GetPlayerByUserId(0)
local result10 = tostring(result9):gsub("<[^>]->", "")
local result11 = result10:gsub("%b[]", "")
local result12 = result11:gsub("%b()", "")
string.lower(tostring(result12)):gsub("[^%w]", "")
local result14 = result13:gsub("%b[]", "")
local result15 = result14:gsub("%b()", "")
string.lower(tostring(result15)):gsub("[^%w]", "")
local result16 = tostring(playerByUserId.DisplayName):gsub("<[^>]->", "")
local result17 = result16:gsub("%b[]", "")
local result18 = result17:gsub("%b()", "")
string.lower(tostring(result18)):gsub("[^%w]", "")
end)
local DefaultChatSystemChatEvents = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
local OnMessageDoneFiltering = DefaultChatSystemChatEvents:FindFirstChild("OnMessageDoneFiltering")
local result20 = tostring(result19):gsub("<[^>]->", "")
local result21 = result20:gsub("%b[]", "")
local result22 = result21:gsub("%b()", "")
string.lower(tostring(result22)):gsub("[^%w]", "")
end)
local players = Players:GetPlayers()
for i2, v2 in ipairs(players) do
    v2.Chatted:Connect(function(message)
        local result23 = tostring(tostring(message)):match("^%s*([^:]+):%s*(.+)$")
        local result24 = tostring(result23):gsub("<[^>]->", "")
        local result25 = result24:gsub("%b[]", "")
        local result26 = result25:gsub("%b()", "")
        string.lower(tostring(result26)):gsub("[^%w]", "")
        local result27 = tostring(v2.Name):gsub("<[^>]->", "")
        local result28 = result27:gsub("%b[]", "")
        local result29 = result28:gsub("%b()", "")
        string.lower(tostring(result29)):gsub("[^%w]", "")
        local result30 = tostring(v2.DisplayName):gsub("<[^>]->", "")
        local result31 = result30:gsub("%b[]", "")
        local result32 = result31:gsub("%b()", "")
        string.lower(tostring(result32)):gsub("[^%w]", "")
    end)
end
Players.PlayerAdded:Connect(function(player)
    player.Chatted:Connect(function(message2)
        local result33 = tostring(tostring(message2)):match("^%s*([^:]+):%s*(.+)$")
        local result34 = tostring(result33):gsub("<[^>]->", "")
        local result35 = result34:gsub("%b[]", "")
        local result36 = result35:gsub("%b()", "")
        string.lower(tostring(result36)):gsub("[^%w]", "")
        local result37 = tostring(player.Name):gsub("<[^>]->", "")
        local result38 = result37:gsub("%b[]", "")
        local result39 = result38:gsub("%b()", "")
        string.lower(tostring(result39)):gsub("[^%w]", "")
        local result40 = tostring(player.DisplayName):gsub("<[^>]->", "")
        local result41 = result40:gsub("%b[]", "")
        local result42 = result41:gsub("%b()", "")
        string.lower(tostring(result42)):gsub("[^%w]", "")
    end)
end)
PlayerGui.DescendantAdded:Connect(function(descendant2)
    task.delay(0.05, function(...)
    end)
end)
task.spawn(function(...)
    local descendants2 = PlayerGui:GetDescendants()
    for i3, v3 in ipairs(descendants2) do
    end
end)
workspace.DescendantAdded:Connect(function(descendant3)
end)
end)
print("[AMwZ Sab RNG Aurora] loaded")

-- Dex Deobfuscation End