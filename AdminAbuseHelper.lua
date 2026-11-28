local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer

local Keybinds = {
    AnchorKey = Enum.KeyCode.F,
    InstantBuyKey = Enum.KeyCode.H,
    AutoBuyKey = Enum.KeyCode.G
}

local Toggles = {
    Anchor = false,
    InstantBuy = false,
    AutoBuy = false
}

local AccentColor = Color3.fromRGB(220, 220, 220)

local function GetGuiParent()
    local ok, coreGui = pcall(function()
        return game:GetService("CoreGui")
    end)
    if ok and coreGui then
        local testOk = pcall(function()
            local f = Instance.new("Folder")
            f.Name = "JK7GuiTest"
            f.Parent = coreGui
            f:Destroy()
        end)
        if testOk then
            return coreGui
        end
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "JK7HubGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = GetGuiParent()

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 300, 0, 240)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -120)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
MainFrame.BackgroundTransparency = 0.06
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 16)

local BorderStroke = Instance.new("UIStroke")
BorderStroke.Color = AccentColor
BorderStroke.Thickness = 2
BorderStroke.Transparency = 0
BorderStroke.Parent = MainFrame

local BorderGradient = Instance.new("UIGradient")
BorderGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 28, 32)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(190, 190, 200)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 28, 32))
})
BorderGradient.Rotation = 0
BorderGradient.Parent = BorderStroke

local RotationValue = 0
RunService.RenderStepped:Connect(function()
    if not MainFrame.Parent then return end
    RotationValue = (RotationValue + 2) % 360
    BorderGradient.Rotation = RotationValue
end)

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 50)
TitleBar.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
TitleBar.BackgroundTransparency = 0.08
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 16)

local TitleBarBottom = Instance.new("Frame")
TitleBarBottom.Size = UDim2.new(1, 0, 0, 16)
TitleBarBottom.Position = UDim2.new(0, 0, 1, -16)
TitleBarBottom.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
TitleBarBottom.BackgroundTransparency = 0.08
TitleBarBottom.BorderSizePixel = 0
TitleBarBottom.Parent = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0, 220, 1, 0)
TitleLabel.Position = UDim2.new(0, 14, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "JK7 HUB"
TitleLabel.TextSize = 15
TitleLabel.TextColor3 = Color3.fromRGB(245, 245, 250)
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

local SubtitleLabel = Instance.new("TextLabel")
SubtitleLabel.Size = UDim2.new(0, 220, 0, 14)
SubtitleLabel.Position = UDim2.new(0, 14, 0, 30)
SubtitleLabel.BackgroundTransparency = 1
SubtitleLabel.Font = Enum.Font.Gotham
SubtitleLabel.Text = "JK7 HUB Tools"
SubtitleLabel.TextSize = 10
SubtitleLabel.TextColor3 = Color3.fromRGB(140, 140, 150)
SubtitleLabel.TextXAlignment = Enum.TextXAlignment.Left
SubtitleLabel.Parent = TitleBar

local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Size = UDim2.new(0, 28, 0, 28)
MinimizeButton.Position = UDim2.new(1, -38, 0.5, -14)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
MinimizeButton.BackgroundTransparency = 0.1
MinimizeButton.Text = ""
MinimizeButton.AutoButtonColor = false
MinimizeButton.Parent = TitleBar
Instance.new("UICorner", MinimizeButton).CornerRadius = UDim.new(0, 7)

local MinimizeStroke = Instance.new("UIStroke")
MinimizeStroke.Color = Color3.fromRGB(95, 95, 105)
MinimizeStroke.Transparency = 0.5
MinimizeStroke.Parent = MinimizeButton

local MinimizeLabel = Instance.new("TextLabel")
MinimizeLabel.Size = UDim2.new(1, 0, 1, 0)
MinimizeLabel.BackgroundTransparency = 1
MinimizeLabel.Font = Enum.Font.GothamBold
MinimizeLabel.Text = "×"
MinimizeLabel.TextSize = 22
MinimizeLabel.TextColor3 = Color3.fromRGB(235, 235, 240)
MinimizeLabel.Parent = MinimizeButton

local FloatingButton = Instance.new("TextButton")
FloatingButton.Size = UDim2.new(0, 44, 0, 44)
FloatingButton.Position = UDim2.new(0, 20, 0.5, -22)
FloatingButton.BackgroundColor3 = Color3.fromRGB(14, 14, 17)
FloatingButton.BackgroundTransparency = 0.08
FloatingButton.Text = "JK7"
FloatingButton.Font = Enum.Font.GothamBold
FloatingButton.TextSize = 13
FloatingButton.TextColor3 = Color3.fromRGB(240, 240, 245)
FloatingButton.AutoButtonColor = false
FloatingButton.Visible = false
FloatingButton.Active = true
FloatingButton.Draggable = true
FloatingButton.Parent = ScreenGui
Instance.new("UICorner", FloatingButton).CornerRadius = UDim.new(0, 10)

local FloatingStroke = Instance.new("UIStroke")
FloatingStroke.Color = AccentColor
FloatingStroke.Thickness = 2
FloatingStroke.Transparency = 0.2
FloatingStroke.Parent = FloatingButton

MinimizeButton.MouseButton1Click:Connect(function()
    local Tween = TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0)
    })
    Tween:Play()
    task.wait(0.3)
    MainFrame.Visible = false
    FloatingButton.Visible = true
end)

FloatingButton.MouseButton1Click:Connect(function()
    FloatingButton.Visible = false
    MainFrame.Visible = true
    MainFrame.Size = UDim2.new(0, 0, 0, 0)
    local Tween = TweenService:Create(MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 300, 0, 240)
    })
    Tween:Play()
end)

MinimizeButton.MouseEnter:Connect(function()
    TweenService:Create(MinimizeButton, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(45, 45, 52)
    }):Play()
end)

MinimizeButton.MouseLeave:Connect(function()
    TweenService:Create(MinimizeButton, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(24, 24, 28)
    }):Play()
end)

local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Size = UDim2.new(1, -20, 1, -68)
ScrollingFrame.Position = UDim2.new(0, 10, 0, 58)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.ScrollBarThickness = 3
ScrollingFrame.ScrollBarImageColor3 = AccentColor
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame.Parent = MainFrame

local OptionsContainer = Instance.new("Frame")
OptionsContainer.Size = UDim2.new(1, 0, 0, 0)
OptionsContainer.BackgroundTransparency = 1
OptionsContainer.AutomaticSize = Enum.AutomaticSize.Y
OptionsContainer.Parent = ScrollingFrame

local UILayout = Instance.new("UIListLayout")
UILayout.Padding = UDim.new(0, 8)
UILayout.SortOrder = Enum.SortOrder.LayoutOrder
UILayout.Parent = OptionsContainer

-- Feature controllers
local function SetCharacterAnchored(anchored)
    local character = LocalPlayer.Character
    if not character then return end
    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Anchored = anchored
        end
    end
end

local function ApplyInstantBuyToPrompt(prompt)
    if prompt and prompt:IsA("ProximityPrompt") and Toggles.InstantBuy then
        pcall(function()
            prompt.HoldDuration = 0
            prompt.MaxActivationDistance = 20
        end)
    end
end

local function ApplyInstantBuyAll()
    if not Toggles.InstantBuy then return end
    for _, descendant in ipairs(Workspace:GetDescendants()) do
        if descendant:IsA("ProximityPrompt") then
            ApplyInstantBuyToPrompt(descendant)
        end
    end
end

local ActivePrompts = {}
local AutoBuyConnection = nil
local DescendantConnection = nil
local isTriggeringPrompt = false

local function GetPromptPosition(prompt)
    if not prompt or not prompt.Parent then return nil end
    local parent = prompt.Parent
    if parent:IsA("Attachment") then
        return parent.WorldPosition
    elseif parent:IsA("BasePart") then
        return parent.Position
    elseif parent:IsA("Model") then
        if parent.PrimaryPart then
            return parent.PrimaryPart.Position
        end
        local part = parent:FindFirstChildWhichIsA("BasePart", true)
        if part then
            return part.Position
        end
    end
    return nil
end

local function AddPrompt(prompt)
    if prompt and prompt:IsA("ProximityPrompt") and prompt.Enabled then
        ActivePrompts[prompt] = true
    end
end

local function StopAutoBuy()
    if AutoBuyConnection then
        AutoBuyConnection:Disconnect()
        AutoBuyConnection = nil
    end
    if DescendantConnection then
        DescendantConnection:Disconnect()
        DescendantConnection = nil
    end
    for prompt in pairs(ActivePrompts) do
        pcall(function()
            prompt:InputHoldEnd()
        end)
    end
    table.clear(ActivePrompts)
end

local function StartAutoBuy()
    StopAutoBuy()

    for _, descendant in ipairs(Workspace:GetDescendants()) do
        if descendant:IsA("ProximityPrompt") then
            AddPrompt(descendant)
        end
    end

    DescendantConnection = Workspace.DescendantAdded:Connect(function(descendant)
        if descendant:IsA("ProximityPrompt") then
            AddPrompt(descendant)
        end
    end)

    AutoBuyConnection = RunService.Heartbeat:Connect(function()
        if not Toggles.AutoBuy or isTriggeringPrompt then return end
        local character = LocalPlayer.Character
        local hrp = character and character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end

        for prompt in pairs(ActivePrompts) do
            ActivePrompts[prompt] = nil
            if prompt and prompt.Parent and prompt.Enabled then
                local promptPos = GetPromptPosition(prompt)
                if promptPos then
                    local distance = (hrp.Position - promptPos).Magnitude
                    if distance <= math.max(15, prompt.MaxActivationDistance) then
                        isTriggeringPrompt = true
                        task.spawn(function()
                            pcall(function()
                                prompt:InputHoldBegin()
                                task.wait(0.05)
                                prompt:InputHoldEnd()
                            end)
                            isTriggeringPrompt = false
                        end)
                        break
                    end
                end
            end
        end
    end)
end

local function OnToggleChanged(toggleName, isEnabled)
    if toggleName == "Anchor" then
        SetCharacterAnchored(isEnabled)
    elseif toggleName == "InstantBuy" then
        if isEnabled then
            ApplyInstantBuyAll()
        end
    elseif toggleName == "AutoBuy" then
        if isEnabled then
            StartAutoBuy()
        else
            StopAutoBuy()
        end
    end
end

local function CreateToggleOption(title, description, layoutOrder, toggleName, keybindName)
    local OptionFrame = Instance.new("Frame")
    OptionFrame.Size = UDim2.new(1, -4, 0, 58)
    OptionFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
    OptionFrame.BackgroundTransparency = 0.15
    OptionFrame.BorderSizePixel = 0
    OptionFrame.LayoutOrder = layoutOrder
    OptionFrame.Parent = OptionsContainer
    Instance.new("UICorner", OptionFrame).CornerRadius = UDim.new(0, 10)

    local OptionStroke = Instance.new("UIStroke")
    OptionStroke.Color = Color3.fromRGB(55, 55, 62)
    OptionStroke.Thickness = 1
    OptionStroke.Transparency = 0.4
    OptionStroke.Parent = OptionFrame

    local TitleText = Instance.new("TextLabel")
    TitleText.Size = UDim2.new(0, 190, 0, 20)
    TitleText.Position = UDim2.new(0, 12, 0, 10)
    TitleText.BackgroundTransparency = 1
    TitleText.Font = Enum.Font.GothamBold
    TitleText.Text = title
    TitleText.TextSize = 12
    TitleText.TextColor3 = Color3.fromRGB(240, 240, 245)
    TitleText.TextXAlignment = Enum.TextXAlignment.Left
    TitleText.Parent = OptionFrame

    local DescText = Instance.new("TextLabel")
    DescText.Size = UDim2.new(0, 190, 0, 16)
    DescText.Position = UDim2.new(0, 12, 0, 32)
    DescText.BackgroundTransparency = 1
    DescText.Font = Enum.Font.Gotham
    DescText.Text = description
    DescText.TextSize = 9
    DescText.TextColor3 = Color3.fromRGB(145, 145, 155)
    DescText.TextXAlignment = Enum.TextXAlignment.Left
    DescText.Parent = OptionFrame

    local ToggleButton = Instance.new("TextButton")
    ToggleButton.Size = UDim2.new(0, 44, 0, 22)
    ToggleButton.Position = UDim2.new(1, -56, 0.5, -11)
    ToggleButton.BackgroundColor3 = Color3.fromRGB(26, 26, 30)
    ToggleButton.Text = ""
    ToggleButton.AutoButtonColor = false
    ToggleButton.ZIndex = 2
    ToggleButton.Parent = OptionFrame
    Instance.new("UICorner", ToggleButton).CornerRadius = UDim.new(1, 0)

    local ToggleIndicator = Instance.new("Frame")
    ToggleIndicator.Size = UDim2.new(0, 16, 0, 16)
    ToggleIndicator.Position = UDim2.new(0, 3, 0.5, -8)
    ToggleIndicator.BackgroundColor3 = Color3.fromRGB(235, 235, 240)
    ToggleIndicator.BorderSizePixel = 0
    ToggleIndicator.ZIndex = 3
    ToggleIndicator.Parent = ToggleButton
    Instance.new("UICorner", ToggleIndicator).CornerRadius = UDim.new(1, 0)

    local function Toggle()
        Toggles[toggleName] = not Toggles[toggleName]
        local isEnabled = Toggles[toggleName]

        local targetPosition = isEnabled and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        local targetColor = isEnabled and Color3.fromRGB(70, 70, 80) or Color3.fromRGB(26, 26, 30)
        local targetTransparency = isEnabled and 0.1 or 0.4

        TweenService:Create(ToggleIndicator, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = targetPosition
        }):Play()

        TweenService:Create(ToggleButton, TweenInfo.new(0.3), {
            BackgroundColor3 = targetColor
        }):Play()

        TweenService:Create(OptionStroke, TweenInfo.new(0.3), {
            Transparency = targetTransparency
        }):Play()

        OnToggleChanged(toggleName, isEnabled)
    end

    ToggleButton.MouseButton1Click:Connect(Toggle)

    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if not gameProcessed and input.KeyCode == Keybinds[keybindName] then
            Toggle()
        end
    end)

    return ToggleButton
end

CreateToggleOption("Anchor Character", "Press F • Freeze character in place", 1, "Anchor", "AnchorKey")
CreateToggleOption("Instant Buy", "Press H • Buy items instantly", 2, "InstantBuy", "InstantBuyKey")
CreateToggleOption("Auto Buy", "Press G • Auto buy nearby items", 3, "AutoBuy", "AutoBuyKey")

MainFrame.Size = UDim2.new(0, 0, 0, 0)
TweenService:Create(MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 300, 0, 240)
}):Play()

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    if Toggles.Anchor then
        SetCharacterAnchored(true)
    end
end)

LocalPlayer.CharacterRemoving:Connect(function()
    StopAutoBuy()
end)

Workspace.DescendantAdded:Connect(function(descendant)
    if descendant:IsA("ProximityPrompt") and Toggles.InstantBuy then
        ApplyInstantBuyToPrompt(descendant)
    end
end)

task.spawn(function()
    while task.wait(0.25) do
        if Toggles.InstantBuy then
            ApplyInstantBuyAll()
        end
    end
end)