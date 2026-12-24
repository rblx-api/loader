--[[
    OrvynHubGUI  (ScreenGui)
    Grabbed by Xavi GUI Copier v1.0.0 on 2026-12-08 23:02:43
    Discord: https://discord.gg/QhWDwSHvK
    1443 instances
]]

local G = {}

-- OrvynHubGUI (ScreenGui)
G.OrvynHubGUI = Instance.new("ScreenGui")
G.OrvynHubGUI.Name = "OrvynHubGUI"
G.OrvynHubGUI.ResetOnSpawn = false
G.OrvynHubGUI.DisplayOrder = 1000000
G.OrvynHubGUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
G.OrvynHubGUI.OnTopOfCoreBlur = true

-- NoSelection (Frame)
G.NoSelection = Instance.new("Frame")
G.NoSelection.Name = "NoSelection"
G.NoSelection.BackgroundTransparency = 1
G.NoSelection.BorderSizePixel = 0
G.NoSelection.Parent = G.OrvynHubGUI

-- OrvynMainWindow (Frame)
G.OrvynMainWindow = Instance.new("Frame")
G.OrvynMainWindow.Name = "OrvynMainWindow"
G.OrvynMainWindow.Active = true
G.OrvynMainWindow.BackgroundTransparency = 1
G.OrvynMainWindow.BorderSizePixel = 0
G.OrvynMainWindow.Position = UDim2.new(0, 3, 0, -62)
G.OrvynMainWindow.Size = UDim2.new(0, 380, 0, 520)
G.OrvynMainWindow.Parent = G.OrvynHubGUI

-- Inner (Frame)
G.Inner = Instance.new("Frame")
G.Inner.Name = "Inner"
G.Inner.AnchorPoint = Vector2.new(0.5, 0.5)
G.Inner.BackgroundColor3 = Color3.fromRGB(10, 7, 12)
G.Inner.BackgroundTransparency = 1
G.Inner.BorderSizePixel = 0
G.Inner.ClipsDescendants = true
G.Inner.Position = UDim2.new(0.5, 0, 0.5, 0)
G.Inner.Size = UDim2.new(1, 0, 1, 0)
G.Inner.Parent = G.OrvynMainWindow

-- UICorner (UICorner)
G.UICorner = Instance.new("UICorner")
G.UICorner.CornerRadius = UDim.new(0, 20)
G.UICorner.Parent = G.Inner

-- PanelPop (UIScale)
G.PanelPop = Instance.new("UIScale")
G.PanelPop.Name = "PanelPop"
G.PanelPop.Parent = G.Inner

-- BgGradient (Frame)
G.BgGradient = Instance.new("Frame")
G.BgGradient.Name = "BgGradient"
G.BgGradient.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.BgGradient.BorderSizePixel = 0
G.BgGradient.Size = UDim2.new(1, 0, 1, 0)
G.BgGradient.ZIndex = 0
G.BgGradient.Parent = G.Inner

-- UICorner_2 (UICorner)
G.UICorner_2 = Instance.new("UICorner")
G.UICorner_2.CornerRadius = UDim.new(0, 24)
G.UICorner_2.Parent = G.BgGradient

-- BackgroundImage (ImageLabel)
G.BackgroundImage = Instance.new("ImageLabel")
G.BackgroundImage.Name = "BackgroundImage"
G.BackgroundImage.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
G.BackgroundImage.BackgroundTransparency = 1
G.BackgroundImage.Size = UDim2.new(1, 0, 1, 0)
G.BackgroundImage.ZIndex = 2
G.BackgroundImage.Image = "rbxassetid://121229055542067"
G.BackgroundImage.ScaleType = Enum.ScaleType.Crop
G.BackgroundImage.Parent = G.Inner

-- UICorner_3 (UICorner)
G.UICorner_3 = Instance.new("UICorner")
G.UICorner_3.CornerRadius = UDim.new(0, 24)
G.UICorner_3.Parent = G.BackgroundImage

-- Frame (Frame)
G.Frame = Instance.new("Frame")
G.Frame.BackgroundTransparency = 1
G.Frame.BorderSizePixel = 0
G.Frame.Size = UDim2.new(1, 0, 0, 86)
G.Frame.ZIndex = 5
G.Frame.Parent = G.Inner

-- OrvynHeader (Frame)
G.OrvynHeader = Instance.new("Frame")
G.OrvynHeader.Name = "OrvynHeader"
G.OrvynHeader.BackgroundTransparency = 1
G.OrvynHeader.BorderSizePixel = 0
G.OrvynHeader.Size = UDim2.new(1, 0, 1, 0)
G.OrvynHeader.ZIndex = 6
G.OrvynHeader.Parent = G.Frame

-- AvatarFrame (Frame)
G.AvatarFrame = Instance.new("Frame")
G.AvatarFrame.Name = "AvatarFrame"
G.AvatarFrame.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.AvatarFrame.BackgroundTransparency = 0.5
G.AvatarFrame.BorderSizePixel = 0
G.AvatarFrame.Position = UDim2.new(0, 14, 0, 12)
G.AvatarFrame.Size = UDim2.new(0, 58, 0, 58)
G.AvatarFrame.ZIndex = 7
G.AvatarFrame.Parent = G.OrvynHeader

-- UICorner_4 (UICorner)
G.UICorner_4 = Instance.new("UICorner")
G.UICorner_4.CornerRadius = UDim.new(0, 14)
G.UICorner_4.Parent = G.AvatarFrame

-- UIStroke (UIStroke)
G.UIStroke = Instance.new("UIStroke")
G.UIStroke.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke.Thickness = 1.5
G.UIStroke.Transparency = 0.30000001192092896
G.UIStroke.Parent = G.AvatarFrame

-- PlayerAvatar (ImageLabel)
G.PlayerAvatar = Instance.new("ImageLabel")
G.PlayerAvatar.Name = "PlayerAvatar"
G.PlayerAvatar.AnchorPoint = Vector2.new(0.5, 0.5)
G.PlayerAvatar.BackgroundTransparency = 1
G.PlayerAvatar.Position = UDim2.new(0.5, 0, 0.5, 0)
G.PlayerAvatar.Size = UDim2.new(1, -8, 1, -8)
G.PlayerAvatar.ZIndex = 8
G.PlayerAvatar.Image = "rbxthumb://type=AvatarHeadShot&id=11998040130&w=150&h=150"
G.PlayerAvatar.ScaleType = Enum.ScaleType.Fit
G.PlayerAvatar.Parent = G.AvatarFrame

-- UICorner_5 (UICorner)
G.UICorner_5 = Instance.new("UICorner")
G.UICorner_5.CornerRadius = UDim.new(0, 10)
G.UICorner_5.Parent = G.PlayerAvatar

-- OrvynTitle (TextLabel)
G.OrvynTitle = Instance.new("TextLabel")
G.OrvynTitle.Name = "OrvynTitle"
G.OrvynTitle.BackgroundTransparency = 1
G.OrvynTitle.Position = UDim2.new(0, 84, 0, 10)
G.OrvynTitle.Size = UDim2.new(1, -228, 0, 40)
G.OrvynTitle.ZIndex = 8
G.OrvynTitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.OrvynTitle.Text = "orvyn hub"
G.OrvynTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
G.OrvynTitle.TextScaled = true
G.OrvynTitle.TextSize = 30
G.OrvynTitle.TextWrapped = true
G.OrvynTitle.TextXAlignment = Enum.TextXAlignment.Left
G.OrvynTitle.Parent = G.OrvynHeader

-- UITextSizeConstraint (UITextSizeConstraint)
G.UITextSizeConstraint = Instance.new("UITextSizeConstraint")
G.UITextSizeConstraint.MaxTextSize = 30
G.UITextSizeConstraint.MinTextSize = 14
G.UITextSizeConstraint.Parent = G.OrvynTitle

-- OrvynSubtitle (TextLabel)
G.OrvynSubtitle = Instance.new("TextLabel")
G.OrvynSubtitle.Name = "OrvynSubtitle"
G.OrvynSubtitle.BackgroundTransparency = 1
G.OrvynSubtitle.Position = UDim2.new(0, 86, 0, 50)
G.OrvynSubtitle.Size = UDim2.new(1, -145, 0, 18)
G.OrvynSubtitle.ZIndex = 8
G.OrvynSubtitle.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
G.OrvynSubtitle.Text = "discord.gg/orvynhub"
G.OrvynSubtitle.TextColor3 = Color3.fromRGB(150, 150, 155)
G.OrvynSubtitle.TextSize = 13
G.OrvynSubtitle.TextXAlignment = Enum.TextXAlignment.Left
G.OrvynSubtitle.Parent = G.OrvynHeader

-- Minimize (TextButton)
G.Minimize = Instance.new("TextButton")
G.Minimize.Name = "Minimize"
G.Minimize.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Minimize.BackgroundTransparency = 0.5
G.Minimize.BorderSizePixel = 0
G.Minimize.Position = UDim2.new(1, -42, 0, 14)
G.Minimize.Selectable = false
G.Minimize.Size = UDim2.new(0, 28, 0, 24)
G.Minimize.ZIndex = 8
G.Minimize.AutoButtonColor = false
G.Minimize.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.Minimize.Text = "-"
G.Minimize.TextColor3 = Color3.fromRGB(255, 255, 255)
G.Minimize.TextSize = 18
G.Minimize.Parent = G.Frame

-- UICorner_6 (UICorner)
G.UICorner_6 = Instance.new("UICorner")
G.UICorner_6.Parent = G.Minimize

-- UIStroke_2 (UIStroke)
G.UIStroke_2 = Instance.new("UIStroke")
G.UIStroke_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_2.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_2.Transparency = 0.69999998807907104
G.UIStroke_2.Parent = G.Minimize

-- Frame_2 (Frame)
G.Frame_2 = Instance.new("Frame")
G.Frame_2.BackgroundTransparency = 1
G.Frame_2.BorderSizePixel = 0
G.Frame_2.ZIndex = 6
G.Frame_2.Parent = G.Frame

-- Customize (TextButton)
G.Customize = Instance.new("TextButton")
G.Customize.Name = "Customize"
G.Customize.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Customize.BackgroundTransparency = 0.5
G.Customize.Position = UDim2.new(1, -134, 0, 14)
G.Customize.Selectable = false
G.Customize.Size = UDim2.new(0, 86, 0, 24)
G.Customize.ZIndex = 8
G.Customize.AutoButtonColor = false
G.Customize.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.Customize.Text = "CUSTOMIZE"
G.Customize.TextColor3 = Color3.fromRGB(255, 255, 255)
G.Customize.TextSize = 10
G.Customize.Parent = G.Frame

-- UICorner_7 (UICorner)
G.UICorner_7 = Instance.new("UICorner")
G.UICorner_7.Parent = G.Customize

-- UIStroke_3 (UIStroke)
G.UIStroke_3 = Instance.new("UIStroke")
G.UIStroke_3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_3.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_3.Transparency = 0.69999998807907104
G.UIStroke_3.Parent = G.Customize

-- HeaderSeparator (Frame)
G.HeaderSeparator = Instance.new("Frame")
G.HeaderSeparator.Name = "HeaderSeparator"
G.HeaderSeparator.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.HeaderSeparator.BackgroundTransparency = 0.69999998807907104
G.HeaderSeparator.BorderSizePixel = 0
G.HeaderSeparator.Position = UDim2.new(0, 14, 0, 86)
G.HeaderSeparator.Size = UDim2.new(1, -28, 0, 1)
G.HeaderSeparator.Visible = false
G.HeaderSeparator.ZIndex = 4
G.HeaderSeparator.Parent = G.Inner

-- UIGradient (UIGradient)
G.UIGradient = Instance.new("UIGradient")
G.UIGradient.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 160, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(48, 160, 255))})
G.UIGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.15000000596046448, 0.30000001192092896, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(0.85000002384185791, 0.30000001192092896, 0), NumberSequenceKeypoint.new(1, 1, 0)})
G.UIGradient.Parent = G.HeaderSeparator

-- TopTabBar (ScrollingFrame)
G.TopTabBar = Instance.new("ScrollingFrame")
G.TopTabBar.Name = "TopTabBar"
G.TopTabBar.BackgroundTransparency = 1
G.TopTabBar.BorderSizePixel = 0
G.TopTabBar.Position = UDim2.new(0, 13, 0, 90)
G.TopTabBar.Size = UDim2.new(1, -26, 0, 38)
G.TopTabBar.ZIndex = 5
G.TopTabBar.CanvasSize = UDim2.new(0, 0, 0, 0)
G.TopTabBar.ElasticBehavior = Enum.ElasticBehavior.Never
G.TopTabBar.ScrollBarImageTransparency = 1
G.TopTabBar.ScrollBarThickness = 0
G.TopTabBar.ScrollingDirection = Enum.ScrollingDirection.X
G.TopTabBar.ScrollingEnabled = false
G.TopTabBar.Parent = G.Inner

-- UIListLayout (UIListLayout)
G.UIListLayout = Instance.new("UIListLayout")
G.UIListLayout.FillDirection = Enum.FillDirection.Horizontal
G.UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
G.UIListLayout.Padding = UDim.new(0, 6)
G.UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
G.UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
G.UIListLayout.Parent = G.TopTabBar

-- UIPadding (UIPadding)
G.UIPadding = Instance.new("UIPadding")
G.UIPadding.PaddingLeft = UDim.new(0, 2)
G.UIPadding.PaddingRight = UDim.new(0, 2)
G.UIPadding.Parent = G.TopTabBar

-- TextButton (TextButton)
G.TextButton = Instance.new("TextButton")
G.TextButton.BackgroundColor3 = Color3.fromRGB(125, 188, 255)
G.TextButton.BorderSizePixel = 0
G.TextButton.LayoutOrder = 1
G.TextButton.Selectable = false
G.TextButton.Size = UDim2.new(0.25, -5, 0, 36)
G.TextButton.ZIndex = 6
G.TextButton.AutoButtonColor = false
G.TextButton.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton.Text = "Movement"
G.TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton.TextSize = 12
G.TextButton.Parent = G.TopTabBar

-- UICorner_8 (UICorner)
G.UICorner_8 = Instance.new("UICorner")
G.UICorner_8.CornerRadius = UDim.new(0, 10)
G.UICorner_8.Parent = G.TextButton

-- UIStroke_4 (UIStroke)
G.UIStroke_4 = Instance.new("UIStroke")
G.UIStroke_4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_4.Color = Color3.fromRGB(125, 188, 255)
G.UIStroke_4.Parent = G.TextButton

-- TabPop (UIScale)
G.TabPop = Instance.new("UIScale")
G.TabPop.Name = "TabPop"
G.TabPop.Parent = G.TextButton

-- Label (TextLabel)
G.Label = Instance.new("TextLabel")
G.Label.Name = "Label"
G.Label.BackgroundTransparency = 1
G.Label.Size = UDim2.new(1, 0, 1, 0)
G.Label.ZIndex = 7
G.Label.Text = ""
G.Label.TextTransparency = 1
G.Label.Parent = G.TextButton

-- Underline (Frame)
G.Underline = Instance.new("Frame")
G.Underline.Name = "Underline"
G.Underline.BackgroundTransparency = 1
G.Underline.Parent = G.TextButton

-- TextButton_2 (TextButton)
G.TextButton_2 = Instance.new("TextButton")
G.TextButton_2.BackgroundColor3 = Color3.fromRGB(11, 14, 24)
G.TextButton_2.BorderSizePixel = 0
G.TextButton_2.LayoutOrder = 2
G.TextButton_2.Selectable = false
G.TextButton_2.Size = UDim2.new(0.25, -5, 0, 36)
G.TextButton_2.ZIndex = 6
G.TextButton_2.AutoButtonColor = false
G.TextButton_2.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_2.Text = "Combat"
G.TextButton_2.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_2.TextSize = 12
G.TextButton_2.Parent = G.TopTabBar

-- UICorner_9 (UICorner)
G.UICorner_9 = Instance.new("UICorner")
G.UICorner_9.CornerRadius = UDim.new(0, 10)
G.UICorner_9.Parent = G.TextButton_2

-- UIStroke_5 (UIStroke)
G.UIStroke_5 = Instance.new("UIStroke")
G.UIStroke_5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_5.Color = Color3.fromRGB(52, 96, 176)
G.UIStroke_5.Parent = G.TextButton_2

-- TabPop_2 (UIScale)
G.TabPop_2 = Instance.new("UIScale")
G.TabPop_2.Name = "TabPop"
G.TabPop_2.Parent = G.TextButton_2

-- Label_2 (TextLabel)
G.Label_2 = Instance.new("TextLabel")
G.Label_2.Name = "Label"
G.Label_2.BackgroundTransparency = 1
G.Label_2.Size = UDim2.new(1, 0, 1, 0)
G.Label_2.ZIndex = 7
G.Label_2.Text = ""
G.Label_2.TextTransparency = 1
G.Label_2.Parent = G.TextButton_2

-- Underline_2 (Frame)
G.Underline_2 = Instance.new("Frame")
G.Underline_2.Name = "Underline"
G.Underline_2.BackgroundTransparency = 1
G.Underline_2.Parent = G.TextButton_2

-- TextButton_3 (TextButton)
G.TextButton_3 = Instance.new("TextButton")
G.TextButton_3.BackgroundColor3 = Color3.fromRGB(11, 14, 24)
G.TextButton_3.BorderSizePixel = 0
G.TextButton_3.LayoutOrder = 3
G.TextButton_3.Selectable = false
G.TextButton_3.Size = UDim2.new(0.25, -5, 0, 36)
G.TextButton_3.ZIndex = 6
G.TextButton_3.AutoButtonColor = false
G.TextButton_3.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_3.Text = "Visual"
G.TextButton_3.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_3.TextSize = 12
G.TextButton_3.Parent = G.TopTabBar

-- UICorner_10 (UICorner)
G.UICorner_10 = Instance.new("UICorner")
G.UICorner_10.CornerRadius = UDim.new(0, 10)
G.UICorner_10.Parent = G.TextButton_3

-- UIStroke_6 (UIStroke)
G.UIStroke_6 = Instance.new("UIStroke")
G.UIStroke_6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_6.Color = Color3.fromRGB(52, 96, 176)
G.UIStroke_6.Parent = G.TextButton_3

-- TabPop_3 (UIScale)
G.TabPop_3 = Instance.new("UIScale")
G.TabPop_3.Name = "TabPop"
G.TabPop_3.Parent = G.TextButton_3

-- Label_3 (TextLabel)
G.Label_3 = Instance.new("TextLabel")
G.Label_3.Name = "Label"
G.Label_3.BackgroundTransparency = 1
G.Label_3.Size = UDim2.new(1, 0, 1, 0)
G.Label_3.ZIndex = 7
G.Label_3.Text = ""
G.Label_3.TextTransparency = 1
G.Label_3.Parent = G.TextButton_3

-- Underline_3 (Frame)
G.Underline_3 = Instance.new("Frame")
G.Underline_3.Name = "Underline"
G.Underline_3.BackgroundTransparency = 1
G.Underline_3.Parent = G.TextButton_3

-- TextButton_4 (TextButton)
G.TextButton_4 = Instance.new("TextButton")
G.TextButton_4.BackgroundColor3 = Color3.fromRGB(11, 14, 24)
G.TextButton_4.BorderSizePixel = 0
G.TextButton_4.LayoutOrder = 4
G.TextButton_4.Selectable = false
G.TextButton_4.Size = UDim2.new(0.25, -5, 0, 36)
G.TextButton_4.ZIndex = 6
G.TextButton_4.AutoButtonColor = false
G.TextButton_4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_4.Text = "Animations"
G.TextButton_4.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_4.TextSize = 12
G.TextButton_4.Parent = G.TopTabBar

-- UICorner_11 (UICorner)
G.UICorner_11 = Instance.new("UICorner")
G.UICorner_11.CornerRadius = UDim.new(0, 10)
G.UICorner_11.Parent = G.TextButton_4

-- UIStroke_7 (UIStroke)
G.UIStroke_7 = Instance.new("UIStroke")
G.UIStroke_7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_7.Color = Color3.fromRGB(52, 96, 176)
G.UIStroke_7.Parent = G.TextButton_4

-- TabPop_4 (UIScale)
G.TabPop_4 = Instance.new("UIScale")
G.TabPop_4.Name = "TabPop"
G.TabPop_4.Parent = G.TextButton_4

-- Label_4 (TextLabel)
G.Label_4 = Instance.new("TextLabel")
G.Label_4.Name = "Label"
G.Label_4.BackgroundTransparency = 1
G.Label_4.Size = UDim2.new(1, 0, 1, 0)
G.Label_4.ZIndex = 7
G.Label_4.Text = ""
G.Label_4.TextTransparency = 1
G.Label_4.Parent = G.TextButton_4

-- Underline_4 (Frame)
G.Underline_4 = Instance.new("Frame")
G.Underline_4.Name = "Underline"
G.Underline_4.BackgroundTransparency = 1
G.Underline_4.Parent = G.TextButton_4

-- Frame_3 (Frame)
G.Frame_3 = Instance.new("Frame")
G.Frame_3.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_3.BackgroundTransparency = 0.77499997615814209
G.Frame_3.BorderSizePixel = 0
G.Frame_3.Position = UDim2.new(0, 14, 0, 118)
G.Frame_3.Size = UDim2.new(1, -28, 0, 1)
G.Frame_3.Visible = false
G.Frame_3.ZIndex = 4
G.Frame_3.Parent = G.Inner

-- UIGradient_2 (UIGradient)
G.UIGradient_2 = Instance.new("UIGradient")
G.UIGradient_2.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 160, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(48, 160, 255))})
G.UIGradient_2.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.15000000596046448, 0.34999999403953552, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(0.85000002384185791, 0.34999999403953552, 0), NumberSequenceKeypoint.new(1, 1, 0)})
G.UIGradient_2.Parent = G.Frame_3

-- Frame_4 (Frame)
G.Frame_4 = Instance.new("Frame")
G.Frame_4.BackgroundTransparency = 1
G.Frame_4.Visible = false
G.Frame_4.Parent = G.Inner

-- ScrollingFrame (ScrollingFrame)
G.ScrollingFrame = Instance.new("ScrollingFrame")
G.ScrollingFrame.BackgroundTransparency = 1
G.ScrollingFrame.BorderSizePixel = 0
G.ScrollingFrame.Position = UDim2.new(0, 0, 0, 126)
G.ScrollingFrame.Size = UDim2.new(1, 0, 1, -130)
G.ScrollingFrame.ZIndex = 3
G.ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
G.ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
G.ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(48, 160, 255)
G.ScrollingFrame.ScrollBarImageTransparency = 0.40000000596046448
G.ScrollingFrame.ScrollBarThickness = 3
G.ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
G.ScrollingFrame.Parent = G.Inner

-- UIListLayout_2 (UIListLayout)
G.UIListLayout_2 = Instance.new("UIListLayout")
G.UIListLayout_2.HorizontalAlignment = Enum.HorizontalAlignment.Center
G.UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
G.UIListLayout_2.Parent = G.ScrollingFrame

-- UIPadding_2 (UIPadding)
G.UIPadding_2 = Instance.new("UIPadding")
G.UIPadding_2.PaddingBottom = UDim.new(0, 8)
G.UIPadding_2.PaddingLeft = UDim.new(0, 4)
G.UIPadding_2.PaddingRight = UDim.new(0, 4)
G.UIPadding_2.PaddingTop = UDim.new(0, 2)
G.UIPadding_2.Parent = G.ScrollingFrame

-- Page_Movement (Frame)
G.Page_Movement = Instance.new("Frame")
G.Page_Movement.Name = "Page_Movement"
G.Page_Movement.AutomaticSize = Enum.AutomaticSize.Y
G.Page_Movement.BackgroundTransparency = 1
G.Page_Movement.BorderSizePixel = 0
G.Page_Movement.LayoutOrder = 1001
G.Page_Movement.Size = UDim2.new(1, 0, 0, 0)
G.Page_Movement.ZIndex = 3
G.Page_Movement.Parent = G.ScrollingFrame

-- UIListLayout_3 (UIListLayout)
G.UIListLayout_3 = Instance.new("UIListLayout")
G.UIListLayout_3.Padding = UDim.new(0, 10)
G.UIListLayout_3.SortOrder = Enum.SortOrder.LayoutOrder
G.UIListLayout_3.Parent = G.Page_Movement

-- UIPadding_3 (UIPadding)
G.UIPadding_3 = Instance.new("UIPadding")
G.UIPadding_3.PaddingLeft = UDim.new(0, 12)
G.UIPadding_3.PaddingRight = UDim.new(0, 12)
G.UIPadding_3.PaddingTop = UDim.new(0, 10)
G.UIPadding_3.Parent = G.Page_Movement

-- Frame_5 (Frame)
G.Frame_5 = Instance.new("Frame")
G.Frame_5.BackgroundTransparency = 1
G.Frame_5.BorderSizePixel = 0
G.Frame_5.LayoutOrder = 8
G.Frame_5.Size = UDim2.new(1, 0, 0, 24)
G.Frame_5.Parent = G.Page_Movement

-- TextLabel (TextLabel)
G.TextLabel = Instance.new("TextLabel")
G.TextLabel.BackgroundTransparency = 1
G.TextLabel.Position = UDim2.new(0, 0, 0, 2)
G.TextLabel.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel.ZIndex = 4
G.TextLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel.Text = "SPEED CONFIGURATION"
G.TextLabel.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel.TextSize = 12
G.TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel.Parent = G.Frame_5

-- Frame_6 (Frame)
G.Frame_6 = Instance.new("Frame")
G.Frame_6.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_6.BackgroundTransparency = 0.85000002384185791
G.Frame_6.BorderSizePixel = 0
G.Frame_6.Position = UDim2.new(0, 0, 0, 20)
G.Frame_6.Size = UDim2.new(1, 0, 0, 1)
G.Frame_6.ZIndex = 3
G.Frame_6.Parent = G.Frame_5

-- Frame_7 (Frame)
G.Frame_7 = Instance.new("Frame")
G.Frame_7.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_7.BorderSizePixel = 0
G.Frame_7.LayoutOrder = 12
G.Frame_7.Size = UDim2.new(1, 0, 0, 44)
G.Frame_7.ZIndex = 4
G.Frame_7.Parent = G.Page_Movement

-- UICorner_12 (UICorner)
G.UICorner_12 = Instance.new("UICorner")
G.UICorner_12.CornerRadius = UDim.new(0, 12)
G.UICorner_12.Parent = G.Frame_7

-- UIStroke_8 (UIStroke)
G.UIStroke_8 = Instance.new("UIStroke")
G.UIStroke_8.Color = Color3.fromRGB(38, 38, 38)
G.UIStroke_8.Transparency = 0.5
G.UIStroke_8.Parent = G.Frame_7

-- TextLabel_2 (TextLabel)
G.TextLabel_2 = Instance.new("TextLabel")
G.TextLabel_2.BackgroundTransparency = 1
G.TextLabel_2.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_2.Size = UDim2.new(0, 110, 0, 18)
G.TextLabel_2.ZIndex = 5
G.TextLabel_2.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_2.Text = "Lagger Speed"
G.TextLabel_2.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_2.TextSize = 12
G.TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_2.Parent = G.Frame_7

-- Frame_8 (Frame)
G.Frame_8 = Instance.new("Frame")
G.Frame_8.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_8.BackgroundTransparency = 0.5
G.Frame_8.BorderSizePixel = 0
G.Frame_8.Position = UDim2.new(0, 12, 0.5, 9)
G.Frame_8.Size = UDim2.new(0, 73, 0, 1)
G.Frame_8.Visible = false
G.Frame_8.ZIndex = 5
G.Frame_8.Parent = G.Frame_7

-- Frame_9 (Frame)
G.Frame_9 = Instance.new("Frame")
G.Frame_9.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_9.BackgroundTransparency = 0.5
G.Frame_9.BorderSizePixel = 0
G.Frame_9.Position = UDim2.new(1, -56, 0.5, -13)
G.Frame_9.Size = UDim2.new(0, 44, 0, 26)
G.Frame_9.ZIndex = 6
G.Frame_9.Parent = G.Frame_7

-- UICorner_13 (UICorner)
G.UICorner_13 = Instance.new("UICorner")
G.UICorner_13.Parent = G.Frame_9

-- UIStroke_9 (UIStroke)
G.UIStroke_9 = Instance.new("UIStroke")
G.UIStroke_9.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_9.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_9.Enabled = false
G.UIStroke_9.Transparency = 0.44999998807907104
G.UIStroke_9.Parent = G.Frame_9

-- TextBox (TextBox)
G.TextBox = Instance.new("TextBox")
G.TextBox.BackgroundTransparency = 1
G.TextBox.Selectable = false
G.TextBox.Size = UDim2.new(1, 0, 1, 0)
G.TextBox.ZIndex = 7
G.TextBox.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextBox.Text = "50"
G.TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextBox.TextSize = 10
G.TextBox.ClearTextOnFocus = false
G.TextBox.Parent = G.Frame_9

-- TextButton_5 (TextButton)
G.TextButton_5 = Instance.new("TextButton")
G.TextButton_5.BackgroundTransparency = 1
G.TextButton_5.Selectable = false
G.TextButton_5.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_5.ZIndex = 4
G.TextButton_5.AutoButtonColor = false
G.TextButton_5.Text = ""
G.TextButton_5.Parent = G.Frame_7

-- Frame_10 (Frame)
G.Frame_10 = Instance.new("Frame")
G.Frame_10.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_10.BackgroundTransparency = 0.60000002384185791
G.Frame_10.BorderSizePixel = 0
G.Frame_10.ClipsDescendants = true
G.Frame_10.Position = UDim2.new(0, 128, 0.5, -11)
G.Frame_10.Size = UDim2.new(0, 46, 0, 22)
G.Frame_10.ZIndex = 8
G.Frame_10.Parent = G.Frame_7

-- UICorner_14 (UICorner)
G.UICorner_14 = Instance.new("UICorner")
G.UICorner_14.Parent = G.Frame_10

-- TextLabel_3 (TextLabel)
G.TextLabel_3 = Instance.new("TextLabel")
G.TextLabel_3.BackgroundTransparency = 1
G.TextLabel_3.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_3.ZIndex = 9
G.TextLabel_3.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_3.Text = "-"
G.TextLabel_3.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_3.TextScaled = true
G.TextLabel_3.TextSize = 12
G.TextLabel_3.TextWrapped = true
G.TextLabel_3.Parent = G.Frame_10

-- UITextSizeConstraint_2 (UITextSizeConstraint)
G.UITextSizeConstraint_2 = Instance.new("UITextSizeConstraint")
G.UITextSizeConstraint_2.MaxTextSize = 12
G.UITextSizeConstraint_2.MinTextSize = 6
G.UITextSizeConstraint_2.Parent = G.TextLabel_3

-- TextButton_6 (TextButton)
G.TextButton_6 = Instance.new("TextButton")
G.TextButton_6.BackgroundTransparency = 1
G.TextButton_6.Position = UDim2.new(0, -2, 0, -2)
G.TextButton_6.Selectable = false
G.TextButton_6.Size = UDim2.new(1, 4, 1, 4)
G.TextButton_6.ZIndex = 10
G.TextButton_6.AutoButtonColor = false
G.TextButton_6.Text = ""
G.TextButton_6.Parent = G.Frame_10

-- Frame_11 (Frame)
G.Frame_11 = Instance.new("Frame")
G.Frame_11.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_11.BorderSizePixel = 0
G.Frame_11.LayoutOrder = 13
G.Frame_11.Size = UDim2.new(1, 0, 0, 44)
G.Frame_11.ZIndex = 4
G.Frame_11.Parent = G.Page_Movement

-- UICorner_15 (UICorner)
G.UICorner_15 = Instance.new("UICorner")
G.UICorner_15.CornerRadius = UDim.new(0, 12)
G.UICorner_15.Parent = G.Frame_11

-- UIStroke_10 (UIStroke)
G.UIStroke_10 = Instance.new("UIStroke")
G.UIStroke_10.Color = Color3.fromRGB(38, 38, 38)
G.UIStroke_10.Transparency = 0.5
G.UIStroke_10.Parent = G.Frame_11

-- TextLabel_4 (TextLabel)
G.TextLabel_4 = Instance.new("TextLabel")
G.TextLabel_4.BackgroundTransparency = 1
G.TextLabel_4.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_4.Size = UDim2.new(0, 110, 0, 18)
G.TextLabel_4.ZIndex = 5
G.TextLabel_4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_4.Text = "Lagger Carry"
G.TextLabel_4.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_4.TextSize = 12
G.TextLabel_4.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_4.Parent = G.Frame_11

-- Frame_12 (Frame)
G.Frame_12 = Instance.new("Frame")
G.Frame_12.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_12.BackgroundTransparency = 0.5
G.Frame_12.BorderSizePixel = 0
G.Frame_12.Position = UDim2.new(1, -56, 0.5, -13)
G.Frame_12.Size = UDim2.new(0, 44, 0, 26)
G.Frame_12.ZIndex = 6
G.Frame_12.Parent = G.Frame_11

-- UICorner_16 (UICorner)
G.UICorner_16 = Instance.new("UICorner")
G.UICorner_16.Parent = G.Frame_12

-- UIStroke_11 (UIStroke)
G.UIStroke_11 = Instance.new("UIStroke")
G.UIStroke_11.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_11.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_11.Enabled = false
G.UIStroke_11.Transparency = 0.44999998807907104
G.UIStroke_11.Parent = G.Frame_12

-- TextBox_2 (TextBox)
G.TextBox_2 = Instance.new("TextBox")
G.TextBox_2.BackgroundTransparency = 1
G.TextBox_2.Selectable = false
G.TextBox_2.Size = UDim2.new(1, 0, 1, 0)
G.TextBox_2.ZIndex = 7
G.TextBox_2.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextBox_2.Text = "25"
G.TextBox_2.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextBox_2.TextSize = 10
G.TextBox_2.ClearTextOnFocus = false
G.TextBox_2.Parent = G.Frame_12

-- Frame_13 (Frame)
G.Frame_13 = Instance.new("Frame")
G.Frame_13.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_13.BorderSizePixel = 0
G.Frame_13.LayoutOrder = 10
G.Frame_13.Size = UDim2.new(1, 0, 0, 44)
G.Frame_13.ZIndex = 4
G.Frame_13.Parent = G.Page_Movement

-- UICorner_17 (UICorner)
G.UICorner_17 = Instance.new("UICorner")
G.UICorner_17.CornerRadius = UDim.new(0, 12)
G.UICorner_17.Parent = G.Frame_13

-- UIStroke_12 (UIStroke)
G.UIStroke_12 = Instance.new("UIStroke")
G.UIStroke_12.Color = Color3.fromRGB(38, 38, 38)
G.UIStroke_12.Transparency = 0.5
G.UIStroke_12.Parent = G.Frame_13

-- TextLabel_5 (TextLabel)
G.TextLabel_5 = Instance.new("TextLabel")
G.TextLabel_5.BackgroundTransparency = 1
G.TextLabel_5.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_5.Size = UDim2.new(0, 110, 0, 18)
G.TextLabel_5.ZIndex = 5
G.TextLabel_5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_5.Text = "Normal Speed"
G.TextLabel_5.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_5.TextSize = 12
G.TextLabel_5.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_5.Parent = G.Frame_13

-- Frame_14 (Frame)
G.Frame_14 = Instance.new("Frame")
G.Frame_14.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_14.BackgroundTransparency = 0.5
G.Frame_14.BorderSizePixel = 0
G.Frame_14.Position = UDim2.new(0, 12, 0.5, 9)
G.Frame_14.Size = UDim2.new(0, 74, 0, 1)
G.Frame_14.Visible = false
G.Frame_14.ZIndex = 5
G.Frame_14.Parent = G.Frame_13

-- Frame_15 (Frame)
G.Frame_15 = Instance.new("Frame")
G.Frame_15.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_15.BackgroundTransparency = 0.5
G.Frame_15.BorderSizePixel = 0
G.Frame_15.Position = UDim2.new(1, -56, 0.5, -13)
G.Frame_15.Size = UDim2.new(0, 44, 0, 26)
G.Frame_15.ZIndex = 6
G.Frame_15.Parent = G.Frame_13

-- UICorner_18 (UICorner)
G.UICorner_18 = Instance.new("UICorner")
G.UICorner_18.Parent = G.Frame_15

-- UIStroke_13 (UIStroke)
G.UIStroke_13 = Instance.new("UIStroke")
G.UIStroke_13.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_13.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_13.Enabled = false
G.UIStroke_13.Transparency = 0.44999998807907104
G.UIStroke_13.Parent = G.Frame_15

-- TextBox_3 (TextBox)
G.TextBox_3 = Instance.new("TextBox")
G.TextBox_3.BackgroundTransparency = 1
G.TextBox_3.Selectable = false
G.TextBox_3.Size = UDim2.new(1, 0, 1, 0)
G.TextBox_3.ZIndex = 7
G.TextBox_3.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextBox_3.Text = "60"
G.TextBox_3.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextBox_3.TextSize = 10
G.TextBox_3.ClearTextOnFocus = false
G.TextBox_3.Parent = G.Frame_15

-- TextButton_7 (TextButton)
G.TextButton_7 = Instance.new("TextButton")
G.TextButton_7.BackgroundTransparency = 1
G.TextButton_7.Selectable = false
G.TextButton_7.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_7.ZIndex = 4
G.TextButton_7.AutoButtonColor = false
G.TextButton_7.Text = ""
G.TextButton_7.Parent = G.Frame_13

-- Frame_16 (Frame)
G.Frame_16 = Instance.new("Frame")
G.Frame_16.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_16.BackgroundTransparency = 0.60000002384185791
G.Frame_16.BorderSizePixel = 0
G.Frame_16.ClipsDescendants = true
G.Frame_16.Position = UDim2.new(0, 128, 0.5, -11)
G.Frame_16.Size = UDim2.new(0, 46, 0, 22)
G.Frame_16.ZIndex = 8
G.Frame_16.Parent = G.Frame_13

-- UICorner_19 (UICorner)
G.UICorner_19 = Instance.new("UICorner")
G.UICorner_19.Parent = G.Frame_16

-- TextLabel_6 (TextLabel)
G.TextLabel_6 = Instance.new("TextLabel")
G.TextLabel_6.BackgroundTransparency = 1
G.TextLabel_6.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_6.ZIndex = 9
G.TextLabel_6.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_6.Text = "-"
G.TextLabel_6.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_6.TextScaled = true
G.TextLabel_6.TextSize = 12
G.TextLabel_6.TextWrapped = true
G.TextLabel_6.Parent = G.Frame_16

-- UITextSizeConstraint_3 (UITextSizeConstraint)
G.UITextSizeConstraint_3 = Instance.new("UITextSizeConstraint")
G.UITextSizeConstraint_3.MaxTextSize = 12
G.UITextSizeConstraint_3.MinTextSize = 6
G.UITextSizeConstraint_3.Parent = G.TextLabel_6

-- TextButton_8 (TextButton)
G.TextButton_8 = Instance.new("TextButton")
G.TextButton_8.BackgroundTransparency = 1
G.TextButton_8.Position = UDim2.new(0, -2, 0, -2)
G.TextButton_8.Selectable = false
G.TextButton_8.Size = UDim2.new(1, 4, 1, 4)
G.TextButton_8.ZIndex = 10
G.TextButton_8.AutoButtonColor = false
G.TextButton_8.Text = ""
G.TextButton_8.Parent = G.Frame_16

-- Frame_17 (Frame)
G.Frame_17 = Instance.new("Frame")
G.Frame_17.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_17.BorderSizePixel = 0
G.Frame_17.LayoutOrder = 11
G.Frame_17.Size = UDim2.new(1, 0, 0, 44)
G.Frame_17.ZIndex = 4
G.Frame_17.Parent = G.Page_Movement

-- UICorner_20 (UICorner)
G.UICorner_20 = Instance.new("UICorner")
G.UICorner_20.CornerRadius = UDim.new(0, 12)
G.UICorner_20.Parent = G.Frame_17

-- UIStroke_14 (UIStroke)
G.UIStroke_14 = Instance.new("UIStroke")
G.UIStroke_14.Color = Color3.fromRGB(38, 38, 38)
G.UIStroke_14.Transparency = 0.5
G.UIStroke_14.Parent = G.Frame_17

-- TextLabel_7 (TextLabel)
G.TextLabel_7 = Instance.new("TextLabel")
G.TextLabel_7.BackgroundTransparency = 1
G.TextLabel_7.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_7.Size = UDim2.new(0, 110, 0, 18)
G.TextLabel_7.ZIndex = 5
G.TextLabel_7.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_7.Text = "Carry Speed"
G.TextLabel_7.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_7.TextSize = 12
G.TextLabel_7.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_7.Parent = G.Frame_17

-- Frame_18 (Frame)
G.Frame_18 = Instance.new("Frame")
G.Frame_18.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_18.BackgroundTransparency = 0.5
G.Frame_18.BorderSizePixel = 0
G.Frame_18.Position = UDim2.new(1, -56, 0.5, -13)
G.Frame_18.Size = UDim2.new(0, 44, 0, 26)
G.Frame_18.ZIndex = 6
G.Frame_18.Parent = G.Frame_17

-- UICorner_21 (UICorner)
G.UICorner_21 = Instance.new("UICorner")
G.UICorner_21.Parent = G.Frame_18

-- UIStroke_15 (UIStroke)
G.UIStroke_15 = Instance.new("UIStroke")
G.UIStroke_15.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_15.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_15.Enabled = false
G.UIStroke_15.Transparency = 0.44999998807907104
G.UIStroke_15.Parent = G.Frame_18

-- TextBox_4 (TextBox)
G.TextBox_4 = Instance.new("TextBox")
G.TextBox_4.BackgroundTransparency = 1
G.TextBox_4.Selectable = false
G.TextBox_4.Size = UDim2.new(1, 0, 1, 0)
G.TextBox_4.ZIndex = 7
G.TextBox_4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextBox_4.Text = "29"
G.TextBox_4.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextBox_4.TextSize = 10
G.TextBox_4.ClearTextOnFocus = false
G.TextBox_4.Parent = G.Frame_18

-- Frame_19 (Frame)
G.Frame_19 = Instance.new("Frame")
G.Frame_19.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_19.BorderSizePixel = 0
G.Frame_19.LayoutOrder = 9
G.Frame_19.Size = UDim2.new(1, 0, 0, 50)
G.Frame_19.ZIndex = 4
G.Frame_19.Parent = G.Page_Movement

-- UICorner_22 (UICorner)
G.UICorner_22 = Instance.new("UICorner")
G.UICorner_22.CornerRadius = UDim.new(0, 12)
G.UICorner_22.Parent = G.Frame_19

-- UIStroke_16 (UIStroke)
G.UIStroke_16 = Instance.new("UIStroke")
G.UIStroke_16.Color = Color3.fromRGB(35, 35, 45)
G.UIStroke_16.Transparency = 0.40000000596046448
G.UIStroke_16.Parent = G.Frame_19

-- TextLabel_8 (TextLabel)
G.TextLabel_8 = Instance.new("TextLabel")
G.TextLabel_8.BackgroundTransparency = 1
G.TextLabel_8.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_8.Size = UDim2.new(1, -118, 0, 16)
G.TextLabel_8.ZIndex = 5
G.TextLabel_8.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_8.Text = "Speed Change Method"
G.TextLabel_8.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_8.TextSize = 11
G.TextLabel_8.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_8.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_8.Parent = G.Frame_19

-- Frame_20 (Frame)
G.Frame_20 = Instance.new("Frame")
G.Frame_20.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_20.BackgroundTransparency = 0.5
G.Frame_20.BorderSizePixel = 0
G.Frame_20.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_20.Size = UDim2.new(0, 110, 0, 1)
G.Frame_20.Visible = false
G.Frame_20.ZIndex = 5
G.Frame_20.Parent = G.Frame_19

-- TextButton_9 (TextButton)
G.TextButton_9 = Instance.new("TextButton")
G.TextButton_9.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_9.BorderSizePixel = 0
G.TextButton_9.Position = UDim2.new(1, -100, 0.5, -20)
G.TextButton_9.Selectable = false
G.TextButton_9.Size = UDim2.new(0, 40, 0, 40)
G.TextButton_9.ZIndex = 5
G.TextButton_9.AutoButtonColor = false
G.TextButton_9.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_9.Text = "V1"
G.TextButton_9.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_9.TextSize = 14
G.TextButton_9:SetAttribute("NoOpacityScale", true)
G.TextButton_9.Parent = G.Frame_19

-- UICorner_23 (UICorner)
G.UICorner_23 = Instance.new("UICorner")
G.UICorner_23.Parent = G.TextButton_9

-- TextButton_10 (TextButton)
G.TextButton_10 = Instance.new("TextButton")
G.TextButton_10.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.TextButton_10.BackgroundTransparency = 0.10000000149011612
G.TextButton_10.BorderSizePixel = 0
G.TextButton_10.Position = UDim2.new(1, -52, 0.5, -20)
G.TextButton_10.Selectable = false
G.TextButton_10.Size = UDim2.new(0, 40, 0, 40)
G.TextButton_10.ZIndex = 5
G.TextButton_10.AutoButtonColor = false
G.TextButton_10.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_10.Text = "V2"
G.TextButton_10.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_10.TextSize = 14
G.TextButton_10:SetAttribute("NoOpacityScale", true)
G.TextButton_10.Parent = G.Frame_19

-- UICorner_24 (UICorner)
G.UICorner_24 = Instance.new("UICorner")
G.UICorner_24.Parent = G.TextButton_10

-- Frame_21 (Frame)
G.Frame_21 = Instance.new("Frame")
G.Frame_21.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_21.BorderSizePixel = 0
G.Frame_21.ClipsDescendants = true
G.Frame_21.LayoutOrder = 16
G.Frame_21.Size = UDim2.new(1, 0, 0, 40)
G.Frame_21.ZIndex = 4
G.Frame_21.Parent = G.Page_Movement

-- UICorner_25 (UICorner)
G.UICorner_25 = Instance.new("UICorner")
G.UICorner_25.CornerRadius = UDim.new(0, 10)
G.UICorner_25.Parent = G.Frame_21

-- UIStroke_17 (UIStroke)
G.UIStroke_17 = Instance.new("UIStroke")
G.UIStroke_17.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_17.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_17.Parent = G.Frame_21

-- TextLabel_9 (TextLabel)
G.TextLabel_9 = Instance.new("TextLabel")
G.TextLabel_9.BackgroundTransparency = 1
G.TextLabel_9.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_9.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_9.ZIndex = 5
G.TextLabel_9.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_9.Text = "Auto Carry"
G.TextLabel_9.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_9.TextSize = 11
G.TextLabel_9.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_9.Parent = G.Frame_21

-- Frame_22 (Frame)
G.Frame_22 = Instance.new("Frame")
G.Frame_22.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_22.BackgroundTransparency = 0.5
G.Frame_22.BorderSizePixel = 0
G.Frame_22.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_22.Size = UDim2.new(0, 51, 0, 1)
G.Frame_22.Visible = false
G.Frame_22.ZIndex = 5
G.Frame_22.Parent = G.Frame_21

-- KwAccentBar (Frame)
G.KwAccentBar = Instance.new("Frame")
G.KwAccentBar.Name = "KwAccentBar"
G.KwAccentBar.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar.BackgroundTransparency = 1
G.KwAccentBar.BorderSizePixel = 0
G.KwAccentBar.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar.ZIndex = 6
G.KwAccentBar.Parent = G.Frame_21

-- UICorner_26 (UICorner)
G.UICorner_26 = Instance.new("UICorner")
G.UICorner_26.CornerRadius = UDim.new(0, 2)
G.UICorner_26.Parent = G.KwAccentBar

-- Frame_23 (Frame)
G.Frame_23 = Instance.new("Frame")
G.Frame_23.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_23.BackgroundTransparency = 0.5
G.Frame_23.BorderSizePixel = 0
G.Frame_23.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_23.Size = UDim2.new(0, 44, 0, 22)
G.Frame_23.ZIndex = 6
G.Frame_23.Parent = G.Frame_21

-- UICorner_27 (UICorner)
G.UICorner_27 = Instance.new("UICorner")
G.UICorner_27.CornerRadius = UDim.new(1, 0)
G.UICorner_27.Parent = G.Frame_23

-- UIStroke_18 (UIStroke)
G.UIStroke_18 = Instance.new("UIStroke")
G.UIStroke_18.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_18.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_18.Transparency = 0.30000001192092896
G.UIStroke_18.Parent = G.Frame_23

-- Frame_24 (Frame)
G.Frame_24 = Instance.new("Frame")
G.Frame_24.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_24.BackgroundTransparency = 0.5
G.Frame_24.BorderSizePixel = 0
G.Frame_24.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_24.Size = UDim2.new(0, 14, 0, 14)
G.Frame_24.ZIndex = 7
G.Frame_24.Parent = G.Frame_23

-- UICorner_28 (UICorner)
G.UICorner_28 = Instance.new("UICorner")
G.UICorner_28.CornerRadius = UDim.new(1, 0)
G.UICorner_28.Parent = G.Frame_24

-- TextButton_11 (TextButton)
G.TextButton_11 = Instance.new("TextButton")
G.TextButton_11.BackgroundTransparency = 1
G.TextButton_11.Selectable = false
G.TextButton_11.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_11.ZIndex = 8
G.TextButton_11.Text = ""
G.TextButton_11.Parent = G.Frame_21

-- PressPop (UIScale)
G.PressPop = Instance.new("UIScale")
G.PressPop.Name = "PressPop"
G.PressPop.Parent = G.Frame_21

-- TextButton_12 (TextButton)
G.TextButton_12 = Instance.new("TextButton")
G.TextButton_12.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_12.BackgroundTransparency = 0.5
G.TextButton_12.BorderSizePixel = 0
G.TextButton_12.Position = UDim2.new(1, -96, 0.5, -11)
G.TextButton_12.Selectable = false
G.TextButton_12.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_12.ZIndex = 12
G.TextButton_12.AutoButtonColor = false
G.TextButton_12.Text = ""
G.TextButton_12.Parent = G.Frame_21

-- UICorner_29 (UICorner)
G.UICorner_29 = Instance.new("UICorner")
G.UICorner_29.CornerRadius = UDim.new(0, 6)
G.UICorner_29.Parent = G.TextButton_12

-- UIStroke_19 (UIStroke)
G.UIStroke_19 = Instance.new("UIStroke")
G.UIStroke_19.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_19.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_19.Enabled = false
G.UIStroke_19.Parent = G.TextButton_12

-- TextLabel_10 (TextLabel)
G.TextLabel_10 = Instance.new("TextLabel")
G.TextLabel_10.BackgroundTransparency = 1
G.TextLabel_10.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_10.ZIndex = 20
G.TextLabel_10.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_10.Text = "▼"
G.TextLabel_10.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_10.TextSize = 13
G.TextLabel_10.Parent = G.TextButton_12

-- DropdownPanel (Frame)
G.DropdownPanel = Instance.new("Frame")
G.DropdownPanel.Name = "DropdownPanel"
G.DropdownPanel.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.DropdownPanel.BorderSizePixel = 0
G.DropdownPanel.LayoutOrder = 17
G.DropdownPanel.Size = UDim2.new(1, 0, 0, 34)
G.DropdownPanel.Visible = false
G.DropdownPanel.ZIndex = 4
G.DropdownPanel.Parent = G.Page_Movement

-- UICorner_30 (UICorner)
G.UICorner_30 = Instance.new("UICorner")
G.UICorner_30.CornerRadius = UDim.new(0, 12)
G.UICorner_30.Parent = G.DropdownPanel

-- UIStroke_20 (UIStroke)
G.UIStroke_20 = Instance.new("UIStroke")
G.UIStroke_20.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_20.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_20.Parent = G.DropdownPanel

-- TextLabel_11 (TextLabel)
G.TextLabel_11 = Instance.new("TextLabel")
G.TextLabel_11.BackgroundTransparency = 1
G.TextLabel_11.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_11.Size = UDim2.new(0.5, 0, 0, 16)
G.TextLabel_11.ZIndex = 5
G.TextLabel_11.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_11.Text = "Auto Carry"
G.TextLabel_11.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_11.TextSize = 11
G.TextLabel_11.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_11.Parent = G.DropdownPanel

-- Frame_25 (Frame)
G.Frame_25 = Instance.new("Frame")
G.Frame_25.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_25.BackgroundTransparency = 0.5
G.Frame_25.BorderSizePixel = 0
G.Frame_25.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_25.Size = UDim2.new(0, 51, 0, 1)
G.Frame_25.Visible = false
G.Frame_25.ZIndex = 5
G.Frame_25.Parent = G.DropdownPanel

-- TextButton_13 (TextButton)
G.TextButton_13 = Instance.new("TextButton")
G.TextButton_13.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.TextButton_13.BackgroundTransparency = 0.10000000149011612
G.TextButton_13.BorderSizePixel = 0
G.TextButton_13.Position = UDim2.new(1, -174, 0, 5)
G.TextButton_13.Selectable = false
G.TextButton_13.Size = UDim2.new(0, 78, 0, 24)
G.TextButton_13.ZIndex = 5
G.TextButton_13.AutoButtonColor = false
G.TextButton_13.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_13.Text = "On Pick Up"
G.TextButton_13.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_13.TextSize = 10
G.TextButton_13:SetAttribute("NoOpacityScale", true)
G.TextButton_13.Parent = G.DropdownPanel

-- UICorner_31 (UICorner)
G.UICorner_31 = Instance.new("UICorner")
G.UICorner_31.Parent = G.TextButton_13

-- TextButton_14 (TextButton)
G.TextButton_14 = Instance.new("TextButton")
G.TextButton_14.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_14.BorderSizePixel = 0
G.TextButton_14.Position = UDim2.new(1, -90, 0, 5)
G.TextButton_14.Selectable = false
G.TextButton_14.Size = UDim2.new(0, 78, 0, 24)
G.TextButton_14.ZIndex = 5
G.TextButton_14.AutoButtonColor = false
G.TextButton_14.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_14.Text = "Soft Steal"
G.TextButton_14.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_14.TextSize = 10
G.TextButton_14:SetAttribute("NoOpacityScale", true)
G.TextButton_14.Parent = G.DropdownPanel

-- UICorner_32 (UICorner)
G.UICorner_32 = Instance.new("UICorner")
G.UICorner_32.Parent = G.TextButton_14

-- Frame_26 (Frame)
G.Frame_26 = Instance.new("Frame")
G.Frame_26.BackgroundTransparency = 1
G.Frame_26.BorderSizePixel = 0
G.Frame_26.LayoutOrder = 18
G.Frame_26.Size = UDim2.new(1, 0, 0, 42)
G.Frame_26.Parent = G.Page_Movement

-- TextLabel_12 (TextLabel)
G.TextLabel_12 = Instance.new("TextLabel")
G.TextLabel_12.BackgroundTransparency = 1
G.TextLabel_12.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_12.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_12.ZIndex = 4
G.TextLabel_12.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_12.Text = "AUTO PATH CONFIGURATION"
G.TextLabel_12.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_12.TextSize = 12
G.TextLabel_12.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_12.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_12.Parent = G.Frame_26

-- Frame_27 (Frame)
G.Frame_27 = Instance.new("Frame")
G.Frame_27.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_27.BackgroundTransparency = 0.85000002384185791
G.Frame_27.BorderSizePixel = 0
G.Frame_27.Position = UDim2.new(0, 0, 0, 38)
G.Frame_27.Size = UDim2.new(1, 0, 0, 1)
G.Frame_27.ZIndex = 3
G.Frame_27.Parent = G.Frame_26

-- Frame_28 (Frame)
G.Frame_28 = Instance.new("Frame")
G.Frame_28.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_28.BorderSizePixel = 0
G.Frame_28.ClipsDescendants = true
G.Frame_28.LayoutOrder = 19
G.Frame_28.Size = UDim2.new(1, 0, 0, 40)
G.Frame_28.ZIndex = 4
G.Frame_28.Parent = G.Page_Movement

-- UICorner_33 (UICorner)
G.UICorner_33 = Instance.new("UICorner")
G.UICorner_33.CornerRadius = UDim.new(0, 10)
G.UICorner_33.Parent = G.Frame_28

-- UIStroke_21 (UIStroke)
G.UIStroke_21 = Instance.new("UIStroke")
G.UIStroke_21.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_21.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_21.Parent = G.Frame_28

-- TextLabel_13 (TextLabel)
G.TextLabel_13 = Instance.new("TextLabel")
G.TextLabel_13.BackgroundTransparency = 1
G.TextLabel_13.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_13.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_13.ZIndex = 5
G.TextLabel_13.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_13.Text = "Auto Left"
G.TextLabel_13.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_13.TextSize = 11
G.TextLabel_13.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_13.Parent = G.Frame_28

-- Frame_29 (Frame)
G.Frame_29 = Instance.new("Frame")
G.Frame_29.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_29.BackgroundTransparency = 0.5
G.Frame_29.BorderSizePixel = 0
G.Frame_29.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_29.Size = UDim2.new(0, 44, 0, 1)
G.Frame_29.Visible = false
G.Frame_29.ZIndex = 5
G.Frame_29.Parent = G.Frame_28

-- Frame_30 (Frame)
G.Frame_30 = Instance.new("Frame")
G.Frame_30.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.Frame_30.BackgroundTransparency = 0.5
G.Frame_30.BorderSizePixel = 0
G.Frame_30.ClipsDescendants = true
G.Frame_30.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_30.Size = UDim2.new(0, 44, 0, 23)
G.Frame_30.ZIndex = 9
G.Frame_30.Parent = G.Frame_28

-- UICorner_34 (UICorner)
G.UICorner_34 = Instance.new("UICorner")
G.UICorner_34.CornerRadius = UDim.new(0, 6)
G.UICorner_34.Parent = G.Frame_30

-- UIStroke_22 (UIStroke)
G.UIStroke_22 = Instance.new("UIStroke")
G.UIStroke_22.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_22.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_22.Parent = G.Frame_30

-- TextLabel_14 (TextLabel)
G.TextLabel_14 = Instance.new("TextLabel")
G.TextLabel_14.BackgroundTransparency = 1
G.TextLabel_14.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_14.ZIndex = 10
G.TextLabel_14.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_14.Text = "-"
G.TextLabel_14.TextColor3 = Color3.fromRGB(118, 134, 166)
G.TextLabel_14.TextScaled = true
G.TextLabel_14.TextSize = 10
G.TextLabel_14.TextWrapped = true
G.TextLabel_14.Parent = G.Frame_30

-- UITextSizeConstraint_4 (UITextSizeConstraint)
G.UITextSizeConstraint_4 = Instance.new("UITextSizeConstraint")
G.UITextSizeConstraint_4.MaxTextSize = 10
G.UITextSizeConstraint_4.MinTextSize = 6
G.UITextSizeConstraint_4.Parent = G.TextLabel_14

-- TextButton_15 (TextButton)
G.TextButton_15 = Instance.new("TextButton")
G.TextButton_15.BackgroundTransparency = 1
G.TextButton_15.Selectable = false
G.TextButton_15.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_15.ZIndex = 11
G.TextButton_15.AutoButtonColor = false
G.TextButton_15.Text = ""
G.TextButton_15.Parent = G.Frame_30

-- Frame_31 (Frame)
G.Frame_31 = Instance.new("Frame")
G.Frame_31.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_31.BorderSizePixel = 0
G.Frame_31.ClipsDescendants = true
G.Frame_31.LayoutOrder = 20
G.Frame_31.Size = UDim2.new(1, 0, 0, 40)
G.Frame_31.ZIndex = 4
G.Frame_31.Parent = G.Page_Movement

-- UICorner_35 (UICorner)
G.UICorner_35 = Instance.new("UICorner")
G.UICorner_35.CornerRadius = UDim.new(0, 10)
G.UICorner_35.Parent = G.Frame_31

-- UIStroke_23 (UIStroke)
G.UIStroke_23 = Instance.new("UIStroke")
G.UIStroke_23.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_23.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_23.Parent = G.Frame_31

-- TextLabel_15 (TextLabel)
G.TextLabel_15 = Instance.new("TextLabel")
G.TextLabel_15.BackgroundTransparency = 1
G.TextLabel_15.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_15.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_15.ZIndex = 5
G.TextLabel_15.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_15.Text = "Auto Right"
G.TextLabel_15.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_15.TextSize = 11
G.TextLabel_15.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_15.Parent = G.Frame_31

-- Frame_32 (Frame)
G.Frame_32 = Instance.new("Frame")
G.Frame_32.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_32.BackgroundTransparency = 0.5
G.Frame_32.BorderSizePixel = 0
G.Frame_32.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_32.Size = UDim2.new(0, 52, 0, 1)
G.Frame_32.Visible = false
G.Frame_32.ZIndex = 5
G.Frame_32.Parent = G.Frame_31

-- Frame_33 (Frame)
G.Frame_33 = Instance.new("Frame")
G.Frame_33.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.Frame_33.BackgroundTransparency = 0.5
G.Frame_33.BorderSizePixel = 0
G.Frame_33.ClipsDescendants = true
G.Frame_33.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_33.Size = UDim2.new(0, 44, 0, 23)
G.Frame_33.ZIndex = 9
G.Frame_33.Parent = G.Frame_31

-- UICorner_36 (UICorner)
G.UICorner_36 = Instance.new("UICorner")
G.UICorner_36.CornerRadius = UDim.new(0, 6)
G.UICorner_36.Parent = G.Frame_33

-- UIStroke_24 (UIStroke)
G.UIStroke_24 = Instance.new("UIStroke")
G.UIStroke_24.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_24.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_24.Parent = G.Frame_33

-- TextLabel_16 (TextLabel)
G.TextLabel_16 = Instance.new("TextLabel")
G.TextLabel_16.BackgroundTransparency = 1
G.TextLabel_16.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_16.ZIndex = 10
G.TextLabel_16.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_16.Text = "-"
G.TextLabel_16.TextColor3 = Color3.fromRGB(118, 134, 166)
G.TextLabel_16.TextScaled = true
G.TextLabel_16.TextSize = 10
G.TextLabel_16.TextWrapped = true
G.TextLabel_16.Parent = G.Frame_33

-- UITextSizeConstraint_5 (UITextSizeConstraint)
G.UITextSizeConstraint_5 = Instance.new("UITextSizeConstraint")
G.UITextSizeConstraint_5.MaxTextSize = 10
G.UITextSizeConstraint_5.MinTextSize = 6
G.UITextSizeConstraint_5.Parent = G.TextLabel_16

-- TextButton_16 (TextButton)
G.TextButton_16 = Instance.new("TextButton")
G.TextButton_16.BackgroundTransparency = 1
G.TextButton_16.Selectable = false
G.TextButton_16.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_16.ZIndex = 11
G.TextButton_16.AutoButtonColor = false
G.TextButton_16.Text = ""
G.TextButton_16.Parent = G.Frame_33

-- Frame_34 (Frame)
G.Frame_34 = Instance.new("Frame")
G.Frame_34.AutomaticSize = Enum.AutomaticSize.Y
G.Frame_34.BackgroundTransparency = 1
G.Frame_34.BorderSizePixel = 0
G.Frame_34.LayoutOrder = 21
G.Frame_34.Size = UDim2.new(1, 0, 0, 0)
G.Frame_34.Parent = G.Page_Movement

-- Frame_35 (Frame)
G.Frame_35 = Instance.new("Frame")
G.Frame_35.AutomaticSize = Enum.AutomaticSize.Y
G.Frame_35.BackgroundTransparency = 1
G.Frame_35.BorderSizePixel = 0
G.Frame_35.LayoutOrder = 1
G.Frame_35.Size = UDim2.new(1, 0, 0, 0)
G.Frame_35.Parent = G.Frame_34

-- UIListLayout_4 (UIListLayout)
G.UIListLayout_4 = Instance.new("UIListLayout")
G.UIListLayout_4.Padding = UDim.new(0, 4)
G.UIListLayout_4.SortOrder = Enum.SortOrder.LayoutOrder
G.UIListLayout_4.Parent = G.Frame_35

-- UIPadding_4 (UIPadding)
G.UIPadding_4 = Instance.new("UIPadding")
G.UIPadding_4.PaddingLeft = UDim.new(0, 2)
G.UIPadding_4.PaddingRight = UDim.new(0, 2)
G.UIPadding_4.PaddingTop = UDim.new(0, 4)
G.UIPadding_4.Parent = G.Frame_35

-- Frame_36 (Frame)
G.Frame_36 = Instance.new("Frame")
G.Frame_36.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_36.BorderSizePixel = 0
G.Frame_36.ClipsDescendants = true
G.Frame_36.LayoutOrder = 1
G.Frame_36.Size = UDim2.new(1, 0, 0, 42)
G.Frame_36.ZIndex = 4
G.Frame_36:SetAttribute("NoOpacityScale", true)
G.Frame_36.Parent = G.Frame_35

-- UICorner_37 (UICorner)
G.UICorner_37 = Instance.new("UICorner")
G.UICorner_37.CornerRadius = UDim.new(0, 10)
G.UICorner_37.Parent = G.Frame_36

-- UIStroke_25 (UIStroke)
G.UIStroke_25 = Instance.new("UIStroke")
G.UIStroke_25.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_25.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_25.Parent = G.Frame_36

-- TextLabel_17 (TextLabel)
G.TextLabel_17 = Instance.new("TextLabel")
G.TextLabel_17.BackgroundTransparency = 1
G.TextLabel_17.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_17.Size = UDim2.new(0.5, 0, 0, 18)
G.TextLabel_17.ZIndex = 5
G.TextLabel_17.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_17.Text = "Auto Play Mode"
G.TextLabel_17.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_17.TextSize = 13
G.TextLabel_17.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_17.Parent = G.Frame_36

-- TextButton_17 (TextButton)
G.TextButton_17 = Instance.new("TextButton")
G.TextButton_17.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.TextButton_17.BackgroundTransparency = 0.10000000149011612
G.TextButton_17.BorderSizePixel = 0
G.TextButton_17.Position = UDim2.new(1, -150, 0.5, -12)
G.TextButton_17.Selectable = false
G.TextButton_17.Size = UDim2.new(0, 66, 0, 24)
G.TextButton_17.ZIndex = 6
G.TextButton_17.AutoButtonColor = false
G.TextButton_17.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_17.Text = "Normal"
G.TextButton_17.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_17.TextSize = 11
G.TextButton_17:SetAttribute("NoOpacityScale", true)
G.TextButton_17.Parent = G.Frame_36

-- UICorner_38 (UICorner)
G.UICorner_38 = Instance.new("UICorner")
G.UICorner_38.Parent = G.TextButton_17

-- TextButton_18 (TextButton)
G.TextButton_18 = Instance.new("TextButton")
G.TextButton_18.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_18.BorderSizePixel = 0
G.TextButton_18.Position = UDim2.new(1, -78, 0.5, -12)
G.TextButton_18.Selectable = false
G.TextButton_18.Size = UDim2.new(0, 66, 0, 24)
G.TextButton_18.ZIndex = 6
G.TextButton_18.AutoButtonColor = false
G.TextButton_18.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_18.Text = "Auto Play"
G.TextButton_18.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_18.TextSize = 11
G.TextButton_18:SetAttribute("NoOpacityScale", true)
G.TextButton_18.Parent = G.Frame_36

-- UICorner_39 (UICorner)
G.UICorner_39 = Instance.new("UICorner")
G.UICorner_39.Parent = G.TextButton_18

-- Page_Combat (Frame)
G.Page_Combat = Instance.new("Frame")
G.Page_Combat.Name = "Page_Combat"
G.Page_Combat.AutomaticSize = Enum.AutomaticSize.Y
G.Page_Combat.BackgroundTransparency = 1
G.Page_Combat.BorderSizePixel = 0
G.Page_Combat.LayoutOrder = 2001
G.Page_Combat.Size = UDim2.new(1, 0, 0, 0)
G.Page_Combat.Visible = false
G.Page_Combat.ZIndex = 3
G.Page_Combat.Parent = G.ScrollingFrame

-- UIListLayout_5 (UIListLayout)
G.UIListLayout_5 = Instance.new("UIListLayout")
G.UIListLayout_5.Padding = UDim.new(0, 10)
G.UIListLayout_5.SortOrder = Enum.SortOrder.LayoutOrder
G.UIListLayout_5.Parent = G.Page_Combat

-- UIPadding_5 (UIPadding)
G.UIPadding_5 = Instance.new("UIPadding")
G.UIPadding_5.PaddingLeft = UDim.new(0, 12)
G.UIPadding_5.PaddingRight = UDim.new(0, 12)
G.UIPadding_5.PaddingTop = UDim.new(0, 10)
G.UIPadding_5.Parent = G.Page_Combat

-- Frame_37 (Frame)
G.Frame_37 = Instance.new("Frame")
G.Frame_37.BackgroundTransparency = 1
G.Frame_37.BorderSizePixel = 0
G.Frame_37.LayoutOrder = 55
G.Frame_37.Size = UDim2.new(1, 0, 0, 42)
G.Frame_37.Parent = G.Page_Combat

-- TextLabel_18 (TextLabel)
G.TextLabel_18 = Instance.new("TextLabel")
G.TextLabel_18.BackgroundTransparency = 1
G.TextLabel_18.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_18.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_18.ZIndex = 4
G.TextLabel_18.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_18.Text = "COUNTERS CONFIGURATION"
G.TextLabel_18.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_18.TextSize = 12
G.TextLabel_18.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_18.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_18.Parent = G.Frame_37

-- Frame_38 (Frame)
G.Frame_38 = Instance.new("Frame")
G.Frame_38.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_38.BackgroundTransparency = 0.85000002384185791
G.Frame_38.BorderSizePixel = 0
G.Frame_38.Position = UDim2.new(0, 0, 0, 38)
G.Frame_38.Size = UDim2.new(1, 0, 0, 1)
G.Frame_38.ZIndex = 3
G.Frame_38.Parent = G.Frame_37

-- Frame_39 (Frame)
G.Frame_39 = Instance.new("Frame")
G.Frame_39.BackgroundTransparency = 1
G.Frame_39.BorderSizePixel = 0
G.Frame_39.LayoutOrder = 18
G.Frame_39.Size = UDim2.new(1, 0, 0, 42)
G.Frame_39.Parent = G.Page_Combat

-- TextLabel_19 (TextLabel)
G.TextLabel_19 = Instance.new("TextLabel")
G.TextLabel_19.BackgroundTransparency = 1
G.TextLabel_19.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_19.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_19.ZIndex = 4
G.TextLabel_19.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_19.Text = "AIMBOT CONFIGURATION"
G.TextLabel_19.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_19.TextSize = 12
G.TextLabel_19.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_19.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_19.Parent = G.Frame_39

-- Frame_40 (Frame)
G.Frame_40 = Instance.new("Frame")
G.Frame_40.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_40.BackgroundTransparency = 0.85000002384185791
G.Frame_40.BorderSizePixel = 0
G.Frame_40.Position = UDim2.new(0, 0, 0, 38)
G.Frame_40.Size = UDim2.new(1, 0, 0, 1)
G.Frame_40.ZIndex = 3
G.Frame_40.Parent = G.Frame_39

-- Frame_41 (Frame)
G.Frame_41 = Instance.new("Frame")
G.Frame_41.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_41.BorderSizePixel = 0
G.Frame_41.ClipsDescendants = true
G.Frame_41.LayoutOrder = 20
G.Frame_41.Size = UDim2.new(1, 0, 0, 40)
G.Frame_41.ZIndex = 4
G.Frame_41.Parent = G.Page_Combat

-- UICorner_40 (UICorner)
G.UICorner_40 = Instance.new("UICorner")
G.UICorner_40.CornerRadius = UDim.new(0, 10)
G.UICorner_40.Parent = G.Frame_41

-- UIStroke_26 (UIStroke)
G.UIStroke_26 = Instance.new("UIStroke")
G.UIStroke_26.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_26.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_26.Parent = G.Frame_41

-- TextLabel_20 (TextLabel)
G.TextLabel_20 = Instance.new("TextLabel")
G.TextLabel_20.BackgroundTransparency = 1
G.TextLabel_20.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_20.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_20.ZIndex = 5
G.TextLabel_20.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_20.Text = "Bat Aimbot"
G.TextLabel_20.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_20.TextSize = 11
G.TextLabel_20.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_20.Parent = G.Frame_41

-- Frame_42 (Frame)
G.Frame_42 = Instance.new("Frame")
G.Frame_42.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_42.BackgroundTransparency = 0.5
G.Frame_42.BorderSizePixel = 0
G.Frame_42.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_42.Size = UDim2.new(0, 55, 0, 1)
G.Frame_42.Visible = false
G.Frame_42.ZIndex = 5
G.Frame_42.Parent = G.Frame_41

-- Frame_43 (Frame)
G.Frame_43 = Instance.new("Frame")
G.Frame_43.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.Frame_43.BackgroundTransparency = 0.5
G.Frame_43.BorderSizePixel = 0
G.Frame_43.ClipsDescendants = true
G.Frame_43.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_43.Size = UDim2.new(0, 44, 0, 23)
G.Frame_43.ZIndex = 9
G.Frame_43.Parent = G.Frame_41

-- UICorner_41 (UICorner)
G.UICorner_41 = Instance.new("UICorner")
G.UICorner_41.CornerRadius = UDim.new(0, 6)
G.UICorner_41.Parent = G.Frame_43

-- UIStroke_27 (UIStroke)
G.UIStroke_27 = Instance.new("UIStroke")
G.UIStroke_27.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_27.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_27.Parent = G.Frame_43

-- TextLabel_21 (TextLabel)
G.TextLabel_21 = Instance.new("TextLabel")
G.TextLabel_21.BackgroundTransparency = 1
G.TextLabel_21.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_21.ZIndex = 10
G.TextLabel_21.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_21.Text = "-"
G.TextLabel_21.TextColor3 = Color3.fromRGB(118, 134, 166)
G.TextLabel_21.TextScaled = true
G.TextLabel_21.TextSize = 10
G.TextLabel_21.TextWrapped = true
G.TextLabel_21.Parent = G.Frame_43

-- UITextSizeConstraint_6 (UITextSizeConstraint)
G.UITextSizeConstraint_6 = Instance.new("UITextSizeConstraint")
G.UITextSizeConstraint_6.MaxTextSize = 10
G.UITextSizeConstraint_6.MinTextSize = 6
G.UITextSizeConstraint_6.Parent = G.TextLabel_21

-- TextButton_19 (TextButton)
G.TextButton_19 = Instance.new("TextButton")
G.TextButton_19.BackgroundTransparency = 1
G.TextButton_19.Selectable = false
G.TextButton_19.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_19.ZIndex = 11
G.TextButton_19.AutoButtonColor = false
G.TextButton_19.Text = ""
G.TextButton_19.Parent = G.Frame_43

-- TextButton_20 (TextButton)
G.TextButton_20 = Instance.new("TextButton")
G.TextButton_20.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_20.BackgroundTransparency = 0.5
G.TextButton_20.BorderSizePixel = 0
G.TextButton_20.Position = UDim2.new(1, -96, 0.5, -11)
G.TextButton_20.Selectable = false
G.TextButton_20.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_20.ZIndex = 12
G.TextButton_20.AutoButtonColor = false
G.TextButton_20.Text = ""
G.TextButton_20.Parent = G.Frame_41

-- UICorner_42 (UICorner)
G.UICorner_42 = Instance.new("UICorner")
G.UICorner_42.CornerRadius = UDim.new(0, 6)
G.UICorner_42.Parent = G.TextButton_20

-- UIStroke_28 (UIStroke)
G.UIStroke_28 = Instance.new("UIStroke")
G.UIStroke_28.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_28.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_28.Parent = G.TextButton_20

-- TextLabel_22 (TextLabel)
G.TextLabel_22 = Instance.new("TextLabel")
G.TextLabel_22.BackgroundTransparency = 1
G.TextLabel_22.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_22.ZIndex = 20
G.TextLabel_22.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_22.Text = "▼"
G.TextLabel_22.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_22.TextSize = 15
G.TextLabel_22.Parent = G.TextButton_20

-- Frame_44 (Frame)
G.Frame_44 = Instance.new("Frame")
G.Frame_44.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_44.BorderSizePixel = 0
G.Frame_44.LayoutOrder = 24
G.Frame_44.Size = UDim2.new(1, 0, 0, 34)
G.Frame_44.ZIndex = 4
G.Frame_44.Parent = G.Page_Combat

-- UICorner_43 (UICorner)
G.UICorner_43 = Instance.new("UICorner")
G.UICorner_43.CornerRadius = UDim.new(0, 12)
G.UICorner_43.Parent = G.Frame_44

-- UIStroke_29 (UIStroke)
G.UIStroke_29 = Instance.new("UIStroke")
G.UIStroke_29.Color = Color3.fromRGB(35, 35, 45)
G.UIStroke_29.Transparency = 0.40000000596046448
G.UIStroke_29.Parent = G.Frame_44

-- TextLabel_23 (TextLabel)
G.TextLabel_23 = Instance.new("TextLabel")
G.TextLabel_23.BackgroundTransparency = 1
G.TextLabel_23.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_23.Size = UDim2.new(0.55000001192092896, 0, 0, 16)
G.TextLabel_23.ZIndex = 5
G.TextLabel_23.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_23.Text = "Bat Aimbot Speed"
G.TextLabel_23.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_23.TextSize = 11
G.TextLabel_23.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_23.Parent = G.Frame_44

-- Frame_45 (Frame)
G.Frame_45 = Instance.new("Frame")
G.Frame_45.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_45.BackgroundTransparency = 0.5
G.Frame_45.BorderSizePixel = 0
G.Frame_45.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_45.Size = UDim2.new(0, 87, 0, 1)
G.Frame_45.Visible = false
G.Frame_45.ZIndex = 5
G.Frame_45.Parent = G.Frame_44

-- TextBox_5 (TextBox)
G.TextBox_5 = Instance.new("TextBox")
G.TextBox_5.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.TextBox_5.BorderSizePixel = 0
G.TextBox_5.Position = UDim2.new(1, -82, 0.5, -12)
G.TextBox_5.Selectable = false
G.TextBox_5.Size = UDim2.new(0, 70, 0, 24)
G.TextBox_5.ZIndex = 5
G.TextBox_5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextBox_5.Text = "58"
G.TextBox_5.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextBox_5.TextSize = 12
G.TextBox_5.ClearTextOnFocus = false
G.TextBox_5.Parent = G.Frame_44

-- UICorner_44 (UICorner)
G.UICorner_44 = Instance.new("UICorner")
G.UICorner_44.Parent = G.TextBox_5

-- UIStroke_30 (UIStroke)
G.UIStroke_30 = Instance.new("UIStroke")
G.UIStroke_30.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_30.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_30.Transparency = 0.44999998807907104
G.UIStroke_30.Parent = G.TextBox_5

-- Frame_46 (Frame)
G.Frame_46 = Instance.new("Frame")
G.Frame_46.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_46.BorderSizePixel = 0
G.Frame_46.ClipsDescendants = true
G.Frame_46.LayoutOrder = 29
G.Frame_46.Size = UDim2.new(1, 0, 0, 40)
G.Frame_46.Visible = false
G.Frame_46.ZIndex = 4
G.Frame_46.Parent = G.Page_Combat

-- UICorner_45 (UICorner)
G.UICorner_45 = Instance.new("UICorner")
G.UICorner_45.CornerRadius = UDim.new(0, 10)
G.UICorner_45.Parent = G.Frame_46

-- UIStroke_31 (UIStroke)
G.UIStroke_31 = Instance.new("UIStroke")
G.UIStroke_31.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_31.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_31.Parent = G.Frame_46

-- TextLabel_24 (TextLabel)
G.TextLabel_24 = Instance.new("TextLabel")
G.TextLabel_24.BackgroundTransparency = 1
G.TextLabel_24.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_24.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_24.ZIndex = 5
G.TextLabel_24.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_24.Text = "Auto Swing"
G.TextLabel_24.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_24.TextSize = 11
G.TextLabel_24.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_24.Parent = G.Frame_46

-- Frame_47 (Frame)
G.Frame_47 = Instance.new("Frame")
G.Frame_47.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_47.BackgroundTransparency = 0.5
G.Frame_47.BorderSizePixel = 0
G.Frame_47.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_47.Size = UDim2.new(0, 56, 0, 1)
G.Frame_47.Visible = false
G.Frame_47.ZIndex = 5
G.Frame_47.Parent = G.Frame_46

-- KwAccentBar_2 (Frame)
G.KwAccentBar_2 = Instance.new("Frame")
G.KwAccentBar_2.Name = "KwAccentBar"
G.KwAccentBar_2.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_2.BackgroundTransparency = 0.5
G.KwAccentBar_2.BorderSizePixel = 0
G.KwAccentBar_2.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_2.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_2.ZIndex = 6
G.KwAccentBar_2.Parent = G.Frame_46

-- UICorner_46 (UICorner)
G.UICorner_46 = Instance.new("UICorner")
G.UICorner_46.CornerRadius = UDim.new(0, 2)
G.UICorner_46.Parent = G.KwAccentBar_2

-- Frame_48 (Frame)
G.Frame_48 = Instance.new("Frame")
G.Frame_48.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_48.BackgroundTransparency = 0.5
G.Frame_48.BorderSizePixel = 0
G.Frame_48.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_48.Size = UDim2.new(0, 44, 0, 22)
G.Frame_48.ZIndex = 6
G.Frame_48.Parent = G.Frame_46

-- UICorner_47 (UICorner)
G.UICorner_47 = Instance.new("UICorner")
G.UICorner_47.CornerRadius = UDim.new(1, 0)
G.UICorner_47.Parent = G.Frame_48

-- UIStroke_32 (UIStroke)
G.UIStroke_32 = Instance.new("UIStroke")
G.UIStroke_32.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_32.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_32.Transparency = 1
G.UIStroke_32.Parent = G.Frame_48

-- Frame_49 (Frame)
G.Frame_49 = Instance.new("Frame")
G.Frame_49.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_49.BackgroundTransparency = 0.5
G.Frame_49.BorderSizePixel = 0
G.Frame_49.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_49.Size = UDim2.new(0, 14, 0, 14)
G.Frame_49.ZIndex = 7
G.Frame_49.Parent = G.Frame_48

-- UICorner_48 (UICorner)
G.UICorner_48 = Instance.new("UICorner")
G.UICorner_48.CornerRadius = UDim.new(1, 0)
G.UICorner_48.Parent = G.Frame_49

-- TextButton_21 (TextButton)
G.TextButton_21 = Instance.new("TextButton")
G.TextButton_21.BackgroundTransparency = 1
G.TextButton_21.Selectable = false
G.TextButton_21.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_21.ZIndex = 8
G.TextButton_21.Text = ""
G.TextButton_21.Parent = G.Frame_46

-- PressPop_2 (UIScale)
G.PressPop_2 = Instance.new("UIScale")
G.PressPop_2.Name = "PressPop"
G.PressPop_2.Parent = G.Frame_46

-- Frame_50 (Frame)
G.Frame_50 = Instance.new("Frame")
G.Frame_50.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_50.BorderSizePixel = 0
G.Frame_50.ClipsDescendants = true
G.Frame_50.LayoutOrder = 28
G.Frame_50.Size = UDim2.new(1, 0, 0, 40)
G.Frame_50.Visible = false
G.Frame_50.ZIndex = 4
G.Frame_50.Parent = G.Page_Combat

-- UICorner_49 (UICorner)
G.UICorner_49 = Instance.new("UICorner")
G.UICorner_49.CornerRadius = UDim.new(0, 10)
G.UICorner_49.Parent = G.Frame_50

-- UIStroke_33 (UIStroke)
G.UIStroke_33 = Instance.new("UIStroke")
G.UIStroke_33.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_33.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_33.Parent = G.Frame_50

-- TextLabel_25 (TextLabel)
G.TextLabel_25 = Instance.new("TextLabel")
G.TextLabel_25.BackgroundTransparency = 1
G.TextLabel_25.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_25.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_25.ZIndex = 5
G.TextLabel_25.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_25.Text = "Auto Medusa"
G.TextLabel_25.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_25.TextSize = 11
G.TextLabel_25.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_25.Parent = G.Frame_50

-- Frame_51 (Frame)
G.Frame_51 = Instance.new("Frame")
G.Frame_51.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_51.BackgroundTransparency = 0.5
G.Frame_51.BorderSizePixel = 0
G.Frame_51.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_51.Size = UDim2.new(0, 63, 0, 1)
G.Frame_51.Visible = false
G.Frame_51.ZIndex = 5
G.Frame_51.Parent = G.Frame_50

-- KwAccentBar_3 (Frame)
G.KwAccentBar_3 = Instance.new("Frame")
G.KwAccentBar_3.Name = "KwAccentBar"
G.KwAccentBar_3.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_3.BackgroundTransparency = 0.5
G.KwAccentBar_3.BorderSizePixel = 0
G.KwAccentBar_3.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_3.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_3.ZIndex = 6
G.KwAccentBar_3.Parent = G.Frame_50

-- UICorner_50 (UICorner)
G.UICorner_50 = Instance.new("UICorner")
G.UICorner_50.CornerRadius = UDim.new(0, 2)
G.UICorner_50.Parent = G.KwAccentBar_3

-- Frame_52 (Frame)
G.Frame_52 = Instance.new("Frame")
G.Frame_52.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_52.BackgroundTransparency = 0.5
G.Frame_52.BorderSizePixel = 0
G.Frame_52.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_52.Size = UDim2.new(0, 44, 0, 22)
G.Frame_52.ZIndex = 6
G.Frame_52.Parent = G.Frame_50

-- UICorner_51 (UICorner)
G.UICorner_51 = Instance.new("UICorner")
G.UICorner_51.CornerRadius = UDim.new(1, 0)
G.UICorner_51.Parent = G.Frame_52

-- UIStroke_34 (UIStroke)
G.UIStroke_34 = Instance.new("UIStroke")
G.UIStroke_34.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_34.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_34.Transparency = 1
G.UIStroke_34.Parent = G.Frame_52

-- Frame_53 (Frame)
G.Frame_53 = Instance.new("Frame")
G.Frame_53.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_53.BackgroundTransparency = 0.5
G.Frame_53.BorderSizePixel = 0
G.Frame_53.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_53.Size = UDim2.new(0, 14, 0, 14)
G.Frame_53.ZIndex = 7
G.Frame_53.Parent = G.Frame_52

-- UICorner_52 (UICorner)
G.UICorner_52 = Instance.new("UICorner")
G.UICorner_52.CornerRadius = UDim.new(1, 0)
G.UICorner_52.Parent = G.Frame_53

-- TextButton_22 (TextButton)
G.TextButton_22 = Instance.new("TextButton")
G.TextButton_22.BackgroundTransparency = 1
G.TextButton_22.Selectable = false
G.TextButton_22.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_22.ZIndex = 8
G.TextButton_22.Text = ""
G.TextButton_22.Parent = G.Frame_50

-- PressPop_3 (UIScale)
G.PressPop_3 = Instance.new("UIScale")
G.PressPop_3.Name = "PressPop"
G.PressPop_3.Parent = G.Frame_50

-- Frame_54 (Frame)
G.Frame_54 = Instance.new("Frame")
G.Frame_54.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_54.BorderSizePixel = 0
G.Frame_54.ClipsDescendants = true
G.Frame_54.LayoutOrder = 38
G.Frame_54.Size = UDim2.new(1, 0, 0, 40)
G.Frame_54.Visible = false
G.Frame_54.ZIndex = 4
G.Frame_54.Parent = G.Page_Combat

-- UICorner_53 (UICorner)
G.UICorner_53 = Instance.new("UICorner")
G.UICorner_53.CornerRadius = UDim.new(0, 10)
G.UICorner_53.Parent = G.Frame_54

-- UIStroke_35 (UIStroke)
G.UIStroke_35 = Instance.new("UIStroke")
G.UIStroke_35.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_35.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_35.Parent = G.Frame_54

-- TextLabel_26 (TextLabel)
G.TextLabel_26 = Instance.new("TextLabel")
G.TextLabel_26.BackgroundTransparency = 1
G.TextLabel_26.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_26.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_26.ZIndex = 5
G.TextLabel_26.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_26.Text = "Remove Camera Shake"
G.TextLabel_26.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_26.TextSize = 11
G.TextLabel_26.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_26.Parent = G.Frame_54

-- Frame_55 (Frame)
G.Frame_55 = Instance.new("Frame")
G.Frame_55.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_55.BackgroundTransparency = 0.5
G.Frame_55.BorderSizePixel = 0
G.Frame_55.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_55.Size = UDim2.new(0, 110, 0, 1)
G.Frame_55.Visible = false
G.Frame_55.ZIndex = 5
G.Frame_55.Parent = G.Frame_54

-- KwAccentBar_4 (Frame)
G.KwAccentBar_4 = Instance.new("Frame")
G.KwAccentBar_4.Name = "KwAccentBar"
G.KwAccentBar_4.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_4.BackgroundTransparency = 1
G.KwAccentBar_4.BorderSizePixel = 0
G.KwAccentBar_4.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_4.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_4.ZIndex = 6
G.KwAccentBar_4.Parent = G.Frame_54

-- UICorner_54 (UICorner)
G.UICorner_54 = Instance.new("UICorner")
G.UICorner_54.CornerRadius = UDim.new(0, 2)
G.UICorner_54.Parent = G.KwAccentBar_4

-- Frame_56 (Frame)
G.Frame_56 = Instance.new("Frame")
G.Frame_56.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_56.BackgroundTransparency = 0.5
G.Frame_56.BorderSizePixel = 0
G.Frame_56.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_56.Size = UDim2.new(0, 44, 0, 22)
G.Frame_56.ZIndex = 6
G.Frame_56.Parent = G.Frame_54

-- UICorner_55 (UICorner)
G.UICorner_55 = Instance.new("UICorner")
G.UICorner_55.CornerRadius = UDim.new(1, 0)
G.UICorner_55.Parent = G.Frame_56

-- UIStroke_36 (UIStroke)
G.UIStroke_36 = Instance.new("UIStroke")
G.UIStroke_36.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_36.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_36.Transparency = 0.30000001192092896
G.UIStroke_36.Parent = G.Frame_56

-- Frame_57 (Frame)
G.Frame_57 = Instance.new("Frame")
G.Frame_57.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_57.BackgroundTransparency = 0.5
G.Frame_57.BorderSizePixel = 0
G.Frame_57.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_57.Size = UDim2.new(0, 14, 0, 14)
G.Frame_57.ZIndex = 7
G.Frame_57.Parent = G.Frame_56

-- UICorner_56 (UICorner)
G.UICorner_56 = Instance.new("UICorner")
G.UICorner_56.CornerRadius = UDim.new(1, 0)
G.UICorner_56.Parent = G.Frame_57

-- TextButton_23 (TextButton)
G.TextButton_23 = Instance.new("TextButton")
G.TextButton_23.BackgroundTransparency = 1
G.TextButton_23.Selectable = false
G.TextButton_23.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_23.ZIndex = 8
G.TextButton_23.Text = ""
G.TextButton_23.Parent = G.Frame_54

-- PressPop_4 (UIScale)
G.PressPop_4 = Instance.new("UIScale")
G.PressPop_4.Name = "PressPop"
G.PressPop_4.Parent = G.Frame_54

-- Frame_58 (Frame)
G.Frame_58 = Instance.new("Frame")
G.Frame_58.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_58.BorderSizePixel = 0
G.Frame_58.ClipsDescendants = true
G.Frame_58.LayoutOrder = 36
G.Frame_58.Size = UDim2.new(1, 0, 0, 40)
G.Frame_58.Visible = false
G.Frame_58.ZIndex = 4
G.Frame_58.Parent = G.Page_Combat

-- UICorner_57 (UICorner)
G.UICorner_57 = Instance.new("UICorner")
G.UICorner_57.CornerRadius = UDim.new(0, 10)
G.UICorner_57.Parent = G.Frame_58

-- UIStroke_37 (UIStroke)
G.UIStroke_37 = Instance.new("UIStroke")
G.UIStroke_37.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_37.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_37.Parent = G.Frame_58

-- TextLabel_27 (TextLabel)
G.TextLabel_27 = Instance.new("TextLabel")
G.TextLabel_27.BackgroundTransparency = 1
G.TextLabel_27.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_27.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_27.ZIndex = 5
G.TextLabel_27.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_27.Text = "Auto Swing"
G.TextLabel_27.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_27.TextSize = 11
G.TextLabel_27.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_27.Parent = G.Frame_58

-- Frame_59 (Frame)
G.Frame_59 = Instance.new("Frame")
G.Frame_59.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_59.BackgroundTransparency = 0.5
G.Frame_59.BorderSizePixel = 0
G.Frame_59.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_59.Size = UDim2.new(0, 56, 0, 1)
G.Frame_59.Visible = false
G.Frame_59.ZIndex = 5
G.Frame_59.Parent = G.Frame_58

-- KwAccentBar_5 (Frame)
G.KwAccentBar_5 = Instance.new("Frame")
G.KwAccentBar_5.Name = "KwAccentBar"
G.KwAccentBar_5.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_5.BackgroundTransparency = 1
G.KwAccentBar_5.BorderSizePixel = 0
G.KwAccentBar_5.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_5.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_5.ZIndex = 6
G.KwAccentBar_5.Parent = G.Frame_58

-- UICorner_58 (UICorner)
G.UICorner_58 = Instance.new("UICorner")
G.UICorner_58.CornerRadius = UDim.new(0, 2)
G.UICorner_58.Parent = G.KwAccentBar_5

-- Frame_60 (Frame)
G.Frame_60 = Instance.new("Frame")
G.Frame_60.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_60.BackgroundTransparency = 0.5
G.Frame_60.BorderSizePixel = 0
G.Frame_60.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_60.Size = UDim2.new(0, 44, 0, 22)
G.Frame_60.ZIndex = 6
G.Frame_60.Parent = G.Frame_58

-- UICorner_59 (UICorner)
G.UICorner_59 = Instance.new("UICorner")
G.UICorner_59.CornerRadius = UDim.new(1, 0)
G.UICorner_59.Parent = G.Frame_60

-- UIStroke_38 (UIStroke)
G.UIStroke_38 = Instance.new("UIStroke")
G.UIStroke_38.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_38.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_38.Transparency = 0.30000001192092896
G.UIStroke_38.Parent = G.Frame_60

-- Frame_61 (Frame)
G.Frame_61 = Instance.new("Frame")
G.Frame_61.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_61.BackgroundTransparency = 0.5
G.Frame_61.BorderSizePixel = 0
G.Frame_61.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_61.Size = UDim2.new(0, 14, 0, 14)
G.Frame_61.ZIndex = 7
G.Frame_61.Parent = G.Frame_60

-- UICorner_60 (UICorner)
G.UICorner_60 = Instance.new("UICorner")
G.UICorner_60.CornerRadius = UDim.new(1, 0)
G.UICorner_60.Parent = G.Frame_61

-- TextButton_24 (TextButton)
G.TextButton_24 = Instance.new("TextButton")
G.TextButton_24.BackgroundTransparency = 1
G.TextButton_24.Selectable = false
G.TextButton_24.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_24.ZIndex = 8
G.TextButton_24.Text = ""
G.TextButton_24.Parent = G.Frame_58

-- PressPop_5 (UIScale)
G.PressPop_5 = Instance.new("UIScale")
G.PressPop_5.Name = "PressPop"
G.PressPop_5.Parent = G.Frame_58

-- Frame_62 (Frame)
G.Frame_62 = Instance.new("Frame")
G.Frame_62.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_62.BorderSizePixel = 0
G.Frame_62.ClipsDescendants = true
G.Frame_62.LayoutOrder = 30
G.Frame_62.Size = UDim2.new(1, 0, 0, 40)
G.Frame_62.Visible = false
G.Frame_62.ZIndex = 4
G.Frame_62.Parent = G.Page_Combat

-- UICorner_61 (UICorner)
G.UICorner_61 = Instance.new("UICorner")
G.UICorner_61.CornerRadius = UDim.new(0, 10)
G.UICorner_61.Parent = G.Frame_62

-- UIStroke_39 (UIStroke)
G.UIStroke_39 = Instance.new("UIStroke")
G.UIStroke_39.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_39.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_39.Parent = G.Frame_62

-- TextLabel_28 (TextLabel)
G.TextLabel_28 = Instance.new("TextLabel")
G.TextLabel_28.BackgroundTransparency = 1
G.TextLabel_28.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_28.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_28.ZIndex = 5
G.TextLabel_28.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_28.Text = "Mirror TP Down"
G.TextLabel_28.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_28.TextSize = 11
G.TextLabel_28.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_28.Parent = G.Frame_62

-- Frame_63 (Frame)
G.Frame_63 = Instance.new("Frame")
G.Frame_63.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_63.BackgroundTransparency = 0.5
G.Frame_63.BorderSizePixel = 0
G.Frame_63.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_63.Size = UDim2.new(0, 75, 0, 1)
G.Frame_63.Visible = false
G.Frame_63.ZIndex = 5
G.Frame_63.Parent = G.Frame_62

-- KwAccentBar_6 (Frame)
G.KwAccentBar_6 = Instance.new("Frame")
G.KwAccentBar_6.Name = "KwAccentBar"
G.KwAccentBar_6.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_6.BackgroundTransparency = 0.5
G.KwAccentBar_6.BorderSizePixel = 0
G.KwAccentBar_6.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_6.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_6.ZIndex = 6
G.KwAccentBar_6.Parent = G.Frame_62

-- UICorner_62 (UICorner)
G.UICorner_62 = Instance.new("UICorner")
G.UICorner_62.CornerRadius = UDim.new(0, 2)
G.UICorner_62.Parent = G.KwAccentBar_6

-- Frame_64 (Frame)
G.Frame_64 = Instance.new("Frame")
G.Frame_64.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_64.BackgroundTransparency = 0.5
G.Frame_64.BorderSizePixel = 0
G.Frame_64.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_64.Size = UDim2.new(0, 44, 0, 22)
G.Frame_64.ZIndex = 6
G.Frame_64.Parent = G.Frame_62

-- UICorner_63 (UICorner)
G.UICorner_63 = Instance.new("UICorner")
G.UICorner_63.CornerRadius = UDim.new(1, 0)
G.UICorner_63.Parent = G.Frame_64

-- UIStroke_40 (UIStroke)
G.UIStroke_40 = Instance.new("UIStroke")
G.UIStroke_40.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_40.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_40.Transparency = 0.30000001192092896
G.UIStroke_40.Parent = G.Frame_64

-- Frame_65 (Frame)
G.Frame_65 = Instance.new("Frame")
G.Frame_65.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_65.BackgroundTransparency = 0.5
G.Frame_65.BorderSizePixel = 0
G.Frame_65.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_65.Size = UDim2.new(0, 14, 0, 14)
G.Frame_65.ZIndex = 7
G.Frame_65.Parent = G.Frame_64

-- UICorner_64 (UICorner)
G.UICorner_64 = Instance.new("UICorner")
G.UICorner_64.CornerRadius = UDim.new(1, 0)
G.UICorner_64.Parent = G.Frame_65

-- TextButton_25 (TextButton)
G.TextButton_25 = Instance.new("TextButton")
G.TextButton_25.BackgroundTransparency = 1
G.TextButton_25.Selectable = false
G.TextButton_25.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_25.ZIndex = 8
G.TextButton_25.Text = ""
G.TextButton_25.Parent = G.Frame_62

-- PressPop_6 (UIScale)
G.PressPop_6 = Instance.new("UIScale")
G.PressPop_6.Name = "PressPop"
G.PressPop_6.Parent = G.Frame_62

-- Frame_66 (Frame)
G.Frame_66 = Instance.new("Frame")
G.Frame_66.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_66.BorderSizePixel = 0
G.Frame_66.ClipsDescendants = true
G.Frame_66.LayoutOrder = 56
G.Frame_66.Size = UDim2.new(1, 0, 0, 40)
G.Frame_66.ZIndex = 4
G.Frame_66.Parent = G.Page_Combat

-- UICorner_65 (UICorner)
G.UICorner_65 = Instance.new("UICorner")
G.UICorner_65.CornerRadius = UDim.new(0, 10)
G.UICorner_65.Parent = G.Frame_66

-- UIStroke_41 (UIStroke)
G.UIStroke_41 = Instance.new("UIStroke")
G.UIStroke_41.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_41.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_41.Parent = G.Frame_66

-- TextLabel_29 (TextLabel)
G.TextLabel_29 = Instance.new("TextLabel")
G.TextLabel_29.BackgroundTransparency = 1
G.TextLabel_29.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_29.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_29.ZIndex = 5
G.TextLabel_29.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_29.Text = "Medusa Counter"
G.TextLabel_29.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_29.TextSize = 11
G.TextLabel_29.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_29.Parent = G.Frame_66

-- Frame_67 (Frame)
G.Frame_67 = Instance.new("Frame")
G.Frame_67.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_67.BackgroundTransparency = 0.5
G.Frame_67.BorderSizePixel = 0
G.Frame_67.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_67.Size = UDim2.new(0, 79, 0, 1)
G.Frame_67.Visible = false
G.Frame_67.ZIndex = 5
G.Frame_67.Parent = G.Frame_66

-- KwAccentBar_7 (Frame)
G.KwAccentBar_7 = Instance.new("Frame")
G.KwAccentBar_7.Name = "KwAccentBar"
G.KwAccentBar_7.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_7.BackgroundTransparency = 1
G.KwAccentBar_7.BorderSizePixel = 0
G.KwAccentBar_7.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_7.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_7.ZIndex = 6
G.KwAccentBar_7.Parent = G.Frame_66

-- UICorner_66 (UICorner)
G.UICorner_66 = Instance.new("UICorner")
G.UICorner_66.CornerRadius = UDim.new(0, 2)
G.UICorner_66.Parent = G.KwAccentBar_7

-- Frame_68 (Frame)
G.Frame_68 = Instance.new("Frame")
G.Frame_68.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_68.BackgroundTransparency = 0.5
G.Frame_68.BorderSizePixel = 0
G.Frame_68.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_68.Size = UDim2.new(0, 44, 0, 22)
G.Frame_68.ZIndex = 6
G.Frame_68.Parent = G.Frame_66

-- UICorner_67 (UICorner)
G.UICorner_67 = Instance.new("UICorner")
G.UICorner_67.CornerRadius = UDim.new(1, 0)
G.UICorner_67.Parent = G.Frame_68

-- UIStroke_42 (UIStroke)
G.UIStroke_42 = Instance.new("UIStroke")
G.UIStroke_42.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_42.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_42.Transparency = 0.30000001192092896
G.UIStroke_42.Parent = G.Frame_68

-- Frame_69 (Frame)
G.Frame_69 = Instance.new("Frame")
G.Frame_69.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_69.BackgroundTransparency = 0.5
G.Frame_69.BorderSizePixel = 0
G.Frame_69.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_69.Size = UDim2.new(0, 14, 0, 14)
G.Frame_69.ZIndex = 7
G.Frame_69.Parent = G.Frame_68

-- UICorner_68 (UICorner)
G.UICorner_68 = Instance.new("UICorner")
G.UICorner_68.CornerRadius = UDim.new(1, 0)
G.UICorner_68.Parent = G.Frame_69

-- TextButton_26 (TextButton)
G.TextButton_26 = Instance.new("TextButton")
G.TextButton_26.BackgroundTransparency = 1
G.TextButton_26.Selectable = false
G.TextButton_26.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_26.ZIndex = 8
G.TextButton_26.Text = ""
G.TextButton_26.Parent = G.Frame_66

-- PressPop_7 (UIScale)
G.PressPop_7 = Instance.new("UIScale")
G.PressPop_7.Name = "PressPop"
G.PressPop_7.Parent = G.Frame_66

-- Frame_70 (Frame)
G.Frame_70 = Instance.new("Frame")
G.Frame_70.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_70.BorderSizePixel = 0
G.Frame_70.ClipsDescendants = true
G.Frame_70.LayoutOrder = 57
G.Frame_70.Size = UDim2.new(1, 0, 0, 40)
G.Frame_70.ZIndex = 4
G.Frame_70.Parent = G.Page_Combat

-- UICorner_69 (UICorner)
G.UICorner_69 = Instance.new("UICorner")
G.UICorner_69.CornerRadius = UDim.new(0, 10)
G.UICorner_69.Parent = G.Frame_70

-- UIStroke_43 (UIStroke)
G.UIStroke_43 = Instance.new("UIStroke")
G.UIStroke_43.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_43.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_43.Parent = G.Frame_70

-- TextLabel_30 (TextLabel)
G.TextLabel_30 = Instance.new("TextLabel")
G.TextLabel_30.BackgroundTransparency = 1
G.TextLabel_30.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_30.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_30.ZIndex = 5
G.TextLabel_30.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_30.Text = "Bat Counter"
G.TextLabel_30.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_30.TextSize = 11
G.TextLabel_30.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_30.Parent = G.Frame_70

-- Frame_71 (Frame)
G.Frame_71 = Instance.new("Frame")
G.Frame_71.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_71.BackgroundTransparency = 0.5
G.Frame_71.BorderSizePixel = 0
G.Frame_71.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_71.Size = UDim2.new(0, 58, 0, 1)
G.Frame_71.Visible = false
G.Frame_71.ZIndex = 5
G.Frame_71.Parent = G.Frame_70

-- KwAccentBar_8 (Frame)
G.KwAccentBar_8 = Instance.new("Frame")
G.KwAccentBar_8.Name = "KwAccentBar"
G.KwAccentBar_8.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_8.BackgroundTransparency = 1
G.KwAccentBar_8.BorderSizePixel = 0
G.KwAccentBar_8.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_8.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_8.ZIndex = 6
G.KwAccentBar_8.Parent = G.Frame_70

-- UICorner_70 (UICorner)
G.UICorner_70 = Instance.new("UICorner")
G.UICorner_70.CornerRadius = UDim.new(0, 2)
G.UICorner_70.Parent = G.KwAccentBar_8

-- Frame_72 (Frame)
G.Frame_72 = Instance.new("Frame")
G.Frame_72.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_72.BackgroundTransparency = 0.5
G.Frame_72.BorderSizePixel = 0
G.Frame_72.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_72.Size = UDim2.new(0, 44, 0, 22)
G.Frame_72.ZIndex = 6
G.Frame_72.Parent = G.Frame_70

-- UICorner_71 (UICorner)
G.UICorner_71 = Instance.new("UICorner")
G.UICorner_71.CornerRadius = UDim.new(1, 0)
G.UICorner_71.Parent = G.Frame_72

-- UIStroke_44 (UIStroke)
G.UIStroke_44 = Instance.new("UIStroke")
G.UIStroke_44.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_44.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_44.Transparency = 0.30000001192092896
G.UIStroke_44.Parent = G.Frame_72

-- Frame_73 (Frame)
G.Frame_73 = Instance.new("Frame")
G.Frame_73.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_73.BackgroundTransparency = 0.5
G.Frame_73.BorderSizePixel = 0
G.Frame_73.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_73.Size = UDim2.new(0, 14, 0, 14)
G.Frame_73.ZIndex = 7
G.Frame_73.Parent = G.Frame_72

-- UICorner_72 (UICorner)
G.UICorner_72 = Instance.new("UICorner")
G.UICorner_72.CornerRadius = UDim.new(1, 0)
G.UICorner_72.Parent = G.Frame_73

-- TextButton_27 (TextButton)
G.TextButton_27 = Instance.new("TextButton")
G.TextButton_27.BackgroundTransparency = 1
G.TextButton_27.Selectable = false
G.TextButton_27.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_27.ZIndex = 8
G.TextButton_27.Text = ""
G.TextButton_27.Parent = G.Frame_70

-- PressPop_8 (UIScale)
G.PressPop_8 = Instance.new("UIScale")
G.PressPop_8.Name = "PressPop"
G.PressPop_8.Parent = G.Frame_70

-- Frame_74 (Frame)
G.Frame_74 = Instance.new("Frame")
G.Frame_74.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_74.BorderSizePixel = 0
G.Frame_74.ClipsDescendants = true
G.Frame_74.LayoutOrder = 59
G.Frame_74.Size = UDim2.new(1, 0, 0, 40)
G.Frame_74.ZIndex = 4
G.Frame_74.Parent = G.Page_Combat

-- UICorner_73 (UICorner)
G.UICorner_73 = Instance.new("UICorner")
G.UICorner_73.CornerRadius = UDim.new(0, 10)
G.UICorner_73.Parent = G.Frame_74

-- UIStroke_45 (UIStroke)
G.UIStroke_45 = Instance.new("UIStroke")
G.UIStroke_45.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_45.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_45.Parent = G.Frame_74

-- TextLabel_31 (TextLabel)
G.TextLabel_31 = Instance.new("TextLabel")
G.TextLabel_31.BackgroundTransparency = 1
G.TextLabel_31.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_31.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_31.ZIndex = 5
G.TextLabel_31.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_31.Text = "Ragdoll Counter"
G.TextLabel_31.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_31.TextSize = 11
G.TextLabel_31.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_31.Parent = G.Frame_74

-- Frame_75 (Frame)
G.Frame_75 = Instance.new("Frame")
G.Frame_75.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_75.BackgroundTransparency = 0.5
G.Frame_75.BorderSizePixel = 0
G.Frame_75.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_75.Size = UDim2.new(0, 78, 0, 1)
G.Frame_75.Visible = false
G.Frame_75.ZIndex = 5
G.Frame_75.Parent = G.Frame_74

-- KwAccentBar_9 (Frame)
G.KwAccentBar_9 = Instance.new("Frame")
G.KwAccentBar_9.Name = "KwAccentBar"
G.KwAccentBar_9.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_9.BackgroundTransparency = 1
G.KwAccentBar_9.BorderSizePixel = 0
G.KwAccentBar_9.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_9.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_9.ZIndex = 6
G.KwAccentBar_9.Parent = G.Frame_74

-- UICorner_74 (UICorner)
G.UICorner_74 = Instance.new("UICorner")
G.UICorner_74.CornerRadius = UDim.new(0, 2)
G.UICorner_74.Parent = G.KwAccentBar_9

-- Frame_76 (Frame)
G.Frame_76 = Instance.new("Frame")
G.Frame_76.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_76.BackgroundTransparency = 0.5
G.Frame_76.BorderSizePixel = 0
G.Frame_76.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_76.Size = UDim2.new(0, 44, 0, 22)
G.Frame_76.ZIndex = 6
G.Frame_76.Parent = G.Frame_74

-- UICorner_75 (UICorner)
G.UICorner_75 = Instance.new("UICorner")
G.UICorner_75.CornerRadius = UDim.new(1, 0)
G.UICorner_75.Parent = G.Frame_76

-- UIStroke_46 (UIStroke)
G.UIStroke_46 = Instance.new("UIStroke")
G.UIStroke_46.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_46.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_46.Transparency = 0.30000001192092896
G.UIStroke_46.Parent = G.Frame_76

-- Frame_77 (Frame)
G.Frame_77 = Instance.new("Frame")
G.Frame_77.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_77.BackgroundTransparency = 0.5
G.Frame_77.BorderSizePixel = 0
G.Frame_77.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_77.Size = UDim2.new(0, 14, 0, 14)
G.Frame_77.ZIndex = 7
G.Frame_77.Parent = G.Frame_76

-- UICorner_76 (UICorner)
G.UICorner_76 = Instance.new("UICorner")
G.UICorner_76.CornerRadius = UDim.new(1, 0)
G.UICorner_76.Parent = G.Frame_77

-- TextButton_28 (TextButton)
G.TextButton_28 = Instance.new("TextButton")
G.TextButton_28.BackgroundTransparency = 1
G.TextButton_28.Selectable = false
G.TextButton_28.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_28.ZIndex = 8
G.TextButton_28.Text = ""
G.TextButton_28.Parent = G.Frame_74

-- PressPop_9 (UIScale)
G.PressPop_9 = Instance.new("UIScale")
G.PressPop_9.Name = "PressPop"
G.PressPop_9.Parent = G.Frame_74

-- Frame_78 (Frame)
G.Frame_78 = Instance.new("Frame")
G.Frame_78.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_78.BorderSizePixel = 0
G.Frame_78.ClipsDescendants = true
G.Frame_78.LayoutOrder = 58
G.Frame_78.Size = UDim2.new(1, 0, 0, 40)
G.Frame_78.ZIndex = 4
G.Frame_78.Parent = G.Page_Combat

-- UICorner_77 (UICorner)
G.UICorner_77 = Instance.new("UICorner")
G.UICorner_77.CornerRadius = UDim.new(0, 10)
G.UICorner_77.Parent = G.Frame_78

-- UIStroke_47 (UIStroke)
G.UIStroke_47 = Instance.new("UIStroke")
G.UIStroke_47.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_47.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_47.Parent = G.Frame_78

-- TextLabel_32 (TextLabel)
G.TextLabel_32 = Instance.new("TextLabel")
G.TextLabel_32.BackgroundTransparency = 1
G.TextLabel_32.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_32.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_32.ZIndex = 5
G.TextLabel_32.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_32.Text = "Body Lock"
G.TextLabel_32.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_32.TextSize = 11
G.TextLabel_32.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_32.Parent = G.Frame_78

-- Frame_79 (Frame)
G.Frame_79 = Instance.new("Frame")
G.Frame_79.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_79.BackgroundTransparency = 0.5
G.Frame_79.BorderSizePixel = 0
G.Frame_79.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_79.Size = UDim2.new(0, 50, 0, 1)
G.Frame_79.Visible = false
G.Frame_79.ZIndex = 5
G.Frame_79.Parent = G.Frame_78

-- KwAccentBar_10 (Frame)
G.KwAccentBar_10 = Instance.new("Frame")
G.KwAccentBar_10.Name = "KwAccentBar"
G.KwAccentBar_10.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_10.BackgroundTransparency = 1
G.KwAccentBar_10.BorderSizePixel = 0
G.KwAccentBar_10.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_10.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_10.ZIndex = 6
G.KwAccentBar_10.Parent = G.Frame_78

-- UICorner_78 (UICorner)
G.UICorner_78 = Instance.new("UICorner")
G.UICorner_78.CornerRadius = UDim.new(0, 2)
G.UICorner_78.Parent = G.KwAccentBar_10

-- Frame_80 (Frame)
G.Frame_80 = Instance.new("Frame")
G.Frame_80.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_80.BackgroundTransparency = 0.5
G.Frame_80.BorderSizePixel = 0
G.Frame_80.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_80.Size = UDim2.new(0, 44, 0, 22)
G.Frame_80.ZIndex = 6
G.Frame_80.Parent = G.Frame_78

-- UICorner_79 (UICorner)
G.UICorner_79 = Instance.new("UICorner")
G.UICorner_79.CornerRadius = UDim.new(1, 0)
G.UICorner_79.Parent = G.Frame_80

-- UIStroke_48 (UIStroke)
G.UIStroke_48 = Instance.new("UIStroke")
G.UIStroke_48.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_48.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_48.Transparency = 0.30000001192092896
G.UIStroke_48.Parent = G.Frame_80

-- Frame_81 (Frame)
G.Frame_81 = Instance.new("Frame")
G.Frame_81.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_81.BackgroundTransparency = 0.5
G.Frame_81.BorderSizePixel = 0
G.Frame_81.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_81.Size = UDim2.new(0, 14, 0, 14)
G.Frame_81.ZIndex = 7
G.Frame_81.Parent = G.Frame_80

-- UICorner_80 (UICorner)
G.UICorner_80 = Instance.new("UICorner")
G.UICorner_80.CornerRadius = UDim.new(1, 0)
G.UICorner_80.Parent = G.Frame_81

-- TextButton_29 (TextButton)
G.TextButton_29 = Instance.new("TextButton")
G.TextButton_29.BackgroundTransparency = 1
G.TextButton_29.Selectable = false
G.TextButton_29.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_29.ZIndex = 8
G.TextButton_29.Text = ""
G.TextButton_29.Parent = G.Frame_78

-- PressPop_10 (UIScale)
G.PressPop_10 = Instance.new("UIScale")
G.PressPop_10.Name = "PressPop"
G.PressPop_10.Parent = G.Frame_78

-- TextButton_30 (TextButton)
G.TextButton_30 = Instance.new("TextButton")
G.TextButton_30.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_30.BackgroundTransparency = 0.5
G.TextButton_30.BorderSizePixel = 0
G.TextButton_30.Position = UDim2.new(1, -96, 0.5, -11)
G.TextButton_30.Selectable = false
G.TextButton_30.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_30.ZIndex = 12
G.TextButton_30.AutoButtonColor = false
G.TextButton_30.Text = ""
G.TextButton_30.Parent = G.Frame_78

-- UICorner_81 (UICorner)
G.UICorner_81 = Instance.new("UICorner")
G.UICorner_81.CornerRadius = UDim.new(0, 6)
G.UICorner_81.Parent = G.TextButton_30

-- UIStroke_49 (UIStroke)
G.UIStroke_49 = Instance.new("UIStroke")
G.UIStroke_49.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_49.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_49.Parent = G.TextButton_30

-- TextLabel_33 (TextLabel)
G.TextLabel_33 = Instance.new("TextLabel")
G.TextLabel_33.BackgroundTransparency = 1
G.TextLabel_33.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_33.ZIndex = 20
G.TextLabel_33.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_33.Text = "▼"
G.TextLabel_33.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_33.TextSize = 15
G.TextLabel_33.Parent = G.TextButton_30

-- Frame_82 (Frame)
G.Frame_82 = Instance.new("Frame")
G.Frame_82.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_82.BorderSizePixel = 0
G.Frame_82.ClipsDescendants = true
G.Frame_82.LayoutOrder = 59
G.Frame_82.Size = UDim2.new(1, 0, 0, 40)
G.Frame_82.Visible = false
G.Frame_82.ZIndex = 4
G.Frame_82.Parent = G.Page_Combat

-- UICorner_82 (UICorner)
G.UICorner_82 = Instance.new("UICorner")
G.UICorner_82.CornerRadius = UDim.new(0, 10)
G.UICorner_82.Parent = G.Frame_82

-- UIStroke_50 (UIStroke)
G.UIStroke_50 = Instance.new("UIStroke")
G.UIStroke_50.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_50.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_50.Parent = G.Frame_82

-- TextLabel_34 (TextLabel)
G.TextLabel_34 = Instance.new("TextLabel")
G.TextLabel_34.BackgroundTransparency = 1
G.TextLabel_34.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_34.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_34.ZIndex = 5
G.TextLabel_34.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_34.Text = "Lock Range"
G.TextLabel_34.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_34.TextSize = 11
G.TextLabel_34.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_34.Parent = G.Frame_82

-- Frame_83 (Frame)
G.Frame_83 = Instance.new("Frame")
G.Frame_83.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_83.BackgroundTransparency = 0.5
G.Frame_83.BorderSizePixel = 0
G.Frame_83.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_83.Size = UDim2.new(0, 57, 0, 1)
G.Frame_83.Visible = false
G.Frame_83.ZIndex = 5
G.Frame_83.Parent = G.Frame_82

-- Frame_84 (Frame)
G.Frame_84 = Instance.new("Frame")
G.Frame_84.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_84.BackgroundTransparency = 0.5
G.Frame_84.BorderSizePixel = 0
G.Frame_84.Position = UDim2.new(1, -54, 0.5, -11)
G.Frame_84.Size = UDim2.new(0, 46, 0, 22)
G.Frame_84.ZIndex = 6
G.Frame_84.Parent = G.Frame_82

-- UICorner_83 (UICorner)
G.UICorner_83 = Instance.new("UICorner")
G.UICorner_83.Parent = G.Frame_84

-- UIStroke_51 (UIStroke)
G.UIStroke_51 = Instance.new("UIStroke")
G.UIStroke_51.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_51.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_51.Transparency = 0.44999998807907104
G.UIStroke_51.Parent = G.Frame_84

-- TextBox_6 (TextBox)
G.TextBox_6 = Instance.new("TextBox")
G.TextBox_6.BackgroundTransparency = 1
G.TextBox_6.Selectable = false
G.TextBox_6.Size = UDim2.new(1, 0, 1, 0)
G.TextBox_6.ZIndex = 7
G.TextBox_6.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextBox_6.Text = "15"
G.TextBox_6.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextBox_6.TextSize = 11
G.TextBox_6.ClearTextOnFocus = false
G.TextBox_6.Parent = G.Frame_84

-- Frame_85 (Frame)
G.Frame_85 = Instance.new("Frame")
G.Frame_85.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_85.BorderSizePixel = 0
G.Frame_85.ClipsDescendants = true
G.Frame_85.LayoutOrder = 68
G.Frame_85.Size = UDim2.new(1, 0, 0, 40)
G.Frame_85.ZIndex = 4
G.Frame_85.Parent = G.Page_Combat

-- UICorner_84 (UICorner)
G.UICorner_84 = Instance.new("UICorner")
G.UICorner_84.CornerRadius = UDim.new(0, 10)
G.UICorner_84.Parent = G.Frame_85

-- UIStroke_52 (UIStroke)
G.UIStroke_52 = Instance.new("UIStroke")
G.UIStroke_52.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_52.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_52.Parent = G.Frame_85

-- TextLabel_35 (TextLabel)
G.TextLabel_35 = Instance.new("TextLabel")
G.TextLabel_35.BackgroundTransparency = 1
G.TextLabel_35.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_35.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_35.ZIndex = 5
G.TextLabel_35.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_35.Text = "Alerte Ping (120+)"
G.TextLabel_35.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_35.TextSize = 11
G.TextLabel_35.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_35.Parent = G.Frame_85

-- Frame_86 (Frame)
G.Frame_86 = Instance.new("Frame")
G.Frame_86.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_86.BackgroundTransparency = 0.5
G.Frame_86.BorderSizePixel = 0
G.Frame_86.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_86.Size = UDim2.new(0, 83, 0, 1)
G.Frame_86.Visible = false
G.Frame_86.ZIndex = 5
G.Frame_86.Parent = G.Frame_85

-- KwAccentBar_11 (Frame)
G.KwAccentBar_11 = Instance.new("Frame")
G.KwAccentBar_11.Name = "KwAccentBar"
G.KwAccentBar_11.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_11.BackgroundTransparency = 0.5
G.KwAccentBar_11.BorderSizePixel = 0
G.KwAccentBar_11.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_11.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_11.ZIndex = 6
G.KwAccentBar_11.Parent = G.Frame_85

-- UICorner_85 (UICorner)
G.UICorner_85 = Instance.new("UICorner")
G.UICorner_85.CornerRadius = UDim.new(0, 2)
G.UICorner_85.Parent = G.KwAccentBar_11

-- Frame_87 (Frame)
G.Frame_87 = Instance.new("Frame")
G.Frame_87.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_87.BackgroundTransparency = 0.5
G.Frame_87.BorderSizePixel = 0
G.Frame_87.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_87.Size = UDim2.new(0, 44, 0, 22)
G.Frame_87.ZIndex = 6
G.Frame_87.Parent = G.Frame_85

-- UICorner_86 (UICorner)
G.UICorner_86 = Instance.new("UICorner")
G.UICorner_86.CornerRadius = UDim.new(1, 0)
G.UICorner_86.Parent = G.Frame_87

-- UIStroke_53 (UIStroke)
G.UIStroke_53 = Instance.new("UIStroke")
G.UIStroke_53.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_53.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_53.Transparency = 1
G.UIStroke_53.Parent = G.Frame_87

-- Frame_88 (Frame)
G.Frame_88 = Instance.new("Frame")
G.Frame_88.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_88.BackgroundTransparency = 0.5
G.Frame_88.BorderSizePixel = 0
G.Frame_88.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_88.Size = UDim2.new(0, 14, 0, 14)
G.Frame_88.ZIndex = 7
G.Frame_88.Parent = G.Frame_87

-- UICorner_87 (UICorner)
G.UICorner_87 = Instance.new("UICorner")
G.UICorner_87.CornerRadius = UDim.new(1, 0)
G.UICorner_87.Parent = G.Frame_88

-- TextButton_31 (TextButton)
G.TextButton_31 = Instance.new("TextButton")
G.TextButton_31.BackgroundTransparency = 1
G.TextButton_31.Selectable = false
G.TextButton_31.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_31.ZIndex = 8
G.TextButton_31.Text = ""
G.TextButton_31.Parent = G.Frame_85

-- PressPop_11 (UIScale)
G.PressPop_11 = Instance.new("UIScale")
G.PressPop_11.Name = "PressPop"
G.PressPop_11.Parent = G.Frame_85

-- Frame_89 (Frame)
G.Frame_89 = Instance.new("Frame")
G.Frame_89.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_89.BorderSizePixel = 0
G.Frame_89.LayoutOrder = 22
G.Frame_89.Size = UDim2.new(1, 0, 0, 34)
G.Frame_89.Visible = false
G.Frame_89.ZIndex = 4
G.Frame_89.Parent = G.Page_Combat

-- UICorner_88 (UICorner)
G.UICorner_88 = Instance.new("UICorner")
G.UICorner_88.CornerRadius = UDim.new(0, 12)
G.UICorner_88.Parent = G.Frame_89

-- UIStroke_54 (UIStroke)
G.UIStroke_54 = Instance.new("UIStroke")
G.UIStroke_54.Color = Color3.fromRGB(35, 35, 45)
G.UIStroke_54.Transparency = 0.40000000596046448
G.UIStroke_54.Parent = G.Frame_89

-- TextLabel_36 (TextLabel)
G.TextLabel_36 = Instance.new("TextLabel")
G.TextLabel_36.BackgroundTransparency = 1
G.TextLabel_36.Position = UDim2.new(0, 12, 0, 0)
G.TextLabel_36.Size = UDim2.new(0, 110, 1, 0)
G.TextLabel_36.ZIndex = 5
G.TextLabel_36.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_36.Text = "Aimbot Mode"
G.TextLabel_36.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_36.TextSize = 10
G.TextLabel_36.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_36.Parent = G.Frame_89

-- UIStroke_55 (UIStroke)
G.UIStroke_55 = Instance.new("UIStroke")
G.UIStroke_55.Transparency = 1
G.UIStroke_55.Parent = G.TextLabel_36

-- Frame_90 (Frame)
G.Frame_90 = Instance.new("Frame")
G.Frame_90.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_90.BackgroundTransparency = 0.5
G.Frame_90.BorderSizePixel = 0
G.Frame_90.Position = UDim2.new(0, 0, 0.5, 9)
G.Frame_90.Size = UDim2.new(0, 61, 0, 1)
G.Frame_90.Visible = false
G.Frame_90.ZIndex = 5
G.Frame_90.Parent = G.TextLabel_36

-- TextButton_32 (TextButton)
G.TextButton_32 = Instance.new("TextButton")
G.TextButton_32.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_32.BorderSizePixel = 0
G.TextButton_32.Position = UDim2.new(1, -142, 0.5, -12)
G.TextButton_32.Selectable = false
G.TextButton_32.Size = UDim2.new(0, 62, 0, 24)
G.TextButton_32.ZIndex = 5
G.TextButton_32.AutoButtonColor = false
G.TextButton_32.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_32.Text = "Normal"
G.TextButton_32.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_32.TextSize = 10
G.TextButton_32:SetAttribute("NoOpacityScale", true)
G.TextButton_32.Parent = G.Frame_89

-- UICorner_89 (UICorner)
G.UICorner_89 = Instance.new("UICorner")
G.UICorner_89.Parent = G.TextButton_32

-- TextButton_33 (TextButton)
G.TextButton_33 = Instance.new("TextButton")
G.TextButton_33.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.TextButton_33.BackgroundTransparency = 0.10000000149011612
G.TextButton_33.BorderSizePixel = 0
G.TextButton_33.Position = UDim2.new(1, -74, 0.5, -12)
G.TextButton_33.Selectable = false
G.TextButton_33.Size = UDim2.new(0, 62, 0, 24)
G.TextButton_33.ZIndex = 5
G.TextButton_33.AutoButtonColor = false
G.TextButton_33.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_33.Text = "By-pass"
G.TextButton_33.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_33.TextSize = 10
G.TextButton_33:SetAttribute("NoOpacityScale", true)
G.TextButton_33.Parent = G.Frame_89

-- UICorner_90 (UICorner)
G.UICorner_90 = Instance.new("UICorner")
G.UICorner_90.Parent = G.TextButton_33

-- Frame_91 (Frame)
G.Frame_91 = Instance.new("Frame")
G.Frame_91.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_91.BorderSizePixel = 0
G.Frame_91.LayoutOrder = 59
G.Frame_91.Size = UDim2.new(1, 0, 0, 34)
G.Frame_91.Visible = false
G.Frame_91.ZIndex = 4
G.Frame_91.Parent = G.Page_Combat

-- UICorner_91 (UICorner)
G.UICorner_91 = Instance.new("UICorner")
G.UICorner_91.CornerRadius = UDim.new(0, 12)
G.UICorner_91.Parent = G.Frame_91

-- UIStroke_56 (UIStroke)
G.UIStroke_56 = Instance.new("UIStroke")
G.UIStroke_56.Color = Color3.fromRGB(35, 35, 45)
G.UIStroke_56.Transparency = 0.40000000596046448
G.UIStroke_56.Parent = G.Frame_91

-- TextLabel_37 (TextLabel)
G.TextLabel_37 = Instance.new("TextLabel")
G.TextLabel_37.BackgroundTransparency = 1
G.TextLabel_37.Position = UDim2.new(0, 12, 0, 0)
G.TextLabel_37.Size = UDim2.new(0.55000001192092896, 0, 1, 0)
G.TextLabel_37.ZIndex = 5
G.TextLabel_37.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_37.Text = "Rotate Lock Range"
G.TextLabel_37.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_37.TextSize = 11
G.TextLabel_37.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_37.Parent = G.Frame_91

-- TextBox_7 (TextBox)
G.TextBox_7 = Instance.new("TextBox")
G.TextBox_7.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.TextBox_7.BorderSizePixel = 0
G.TextBox_7.Position = UDim2.new(1, -82, 0.5, -12)
G.TextBox_7.Selectable = false
G.TextBox_7.Size = UDim2.new(0, 70, 0, 24)
G.TextBox_7.ZIndex = 5
G.TextBox_7.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextBox_7.Text = "50"
G.TextBox_7.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextBox_7.TextSize = 12
G.TextBox_7.ClearTextOnFocus = false
G.TextBox_7.PlaceholderText = "50"
G.TextBox_7.Parent = G.Frame_91

-- UICorner_92 (UICorner)
G.UICorner_92 = Instance.new("UICorner")
G.UICorner_92.Parent = G.TextBox_7

-- UIStroke_57 (UIStroke)
G.UIStroke_57 = Instance.new("UIStroke")
G.UIStroke_57.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_57.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_57.Transparency = 0.44999998807907104
G.UIStroke_57.Parent = G.TextBox_7

-- Frame_92 (Frame)
G.Frame_92 = Instance.new("Frame")
G.Frame_92.BackgroundTransparency = 1
G.Frame_92.BorderSizePixel = 0
G.Frame_92.LayoutOrder = -3
G.Frame_92.Size = UDim2.new(1, 0, 0, 42)
G.Frame_92.Parent = G.Page_Combat

-- TextLabel_38 (TextLabel)
G.TextLabel_38 = Instance.new("TextLabel")
G.TextLabel_38.BackgroundTransparency = 1
G.TextLabel_38.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_38.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_38.ZIndex = 4
G.TextLabel_38.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_38.Text = "AUTO GRAB CONFIGURATION"
G.TextLabel_38.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_38.TextSize = 12
G.TextLabel_38.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_38.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_38.Parent = G.Frame_92

-- Frame_93 (Frame)
G.Frame_93 = Instance.new("Frame")
G.Frame_93.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_93.BackgroundTransparency = 0.85000002384185791
G.Frame_93.BorderSizePixel = 0
G.Frame_93.Position = UDim2.new(0, 0, 0, 38)
G.Frame_93.Size = UDim2.new(1, 0, 0, 1)
G.Frame_93.ZIndex = 3
G.Frame_93.Parent = G.Frame_92

-- Frame_94 (Frame)
G.Frame_94 = Instance.new("Frame")
G.Frame_94.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_94.BorderSizePixel = 0
G.Frame_94.ClipsDescendants = true
G.Frame_94.LayoutOrder = -2
G.Frame_94.Size = UDim2.new(1, 0, 0, 40)
G.Frame_94.ZIndex = 4
G.Frame_94.Parent = G.Page_Combat

-- UICorner_93 (UICorner)
G.UICorner_93 = Instance.new("UICorner")
G.UICorner_93.CornerRadius = UDim.new(0, 10)
G.UICorner_93.Parent = G.Frame_94

-- UIStroke_58 (UIStroke)
G.UIStroke_58 = Instance.new("UIStroke")
G.UIStroke_58.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_58.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_58.Parent = G.Frame_94

-- TextLabel_39 (TextLabel)
G.TextLabel_39 = Instance.new("TextLabel")
G.TextLabel_39.BackgroundTransparency = 1
G.TextLabel_39.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_39.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_39.ZIndex = 5
G.TextLabel_39.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_39.Text = "Auto Grab"
G.TextLabel_39.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_39.TextSize = 11
G.TextLabel_39.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_39.Parent = G.Frame_94

-- Frame_95 (Frame)
G.Frame_95 = Instance.new("Frame")
G.Frame_95.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_95.BackgroundTransparency = 0.5
G.Frame_95.BorderSizePixel = 0
G.Frame_95.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_95.Size = UDim2.new(0, 48, 0, 1)
G.Frame_95.Visible = false
G.Frame_95.ZIndex = 5
G.Frame_95.Parent = G.Frame_94

-- KwAccentBar_12 (Frame)
G.KwAccentBar_12 = Instance.new("Frame")
G.KwAccentBar_12.Name = "KwAccentBar"
G.KwAccentBar_12.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_12.BorderSizePixel = 0
G.KwAccentBar_12.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_12.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_12.ZIndex = 6
G.KwAccentBar_12.Parent = G.Frame_94

-- UICorner_94 (UICorner)
G.UICorner_94 = Instance.new("UICorner")
G.UICorner_94.CornerRadius = UDim.new(0, 2)
G.UICorner_94.Parent = G.KwAccentBar_12

-- Frame_96 (Frame)
G.Frame_96 = Instance.new("Frame")
G.Frame_96.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_96.BackgroundTransparency = 0.5
G.Frame_96.BorderSizePixel = 0
G.Frame_96.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_96.Size = UDim2.new(0, 44, 0, 22)
G.Frame_96.ZIndex = 6
G.Frame_96.Parent = G.Frame_94

-- UICorner_95 (UICorner)
G.UICorner_95 = Instance.new("UICorner")
G.UICorner_95.CornerRadius = UDim.new(1, 0)
G.UICorner_95.Parent = G.Frame_96

-- UIStroke_59 (UIStroke)
G.UIStroke_59 = Instance.new("UIStroke")
G.UIStroke_59.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_59.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_59.Transparency = 1
G.UIStroke_59.Parent = G.Frame_96

-- Frame_97 (Frame)
G.Frame_97 = Instance.new("Frame")
G.Frame_97.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_97.BackgroundTransparency = 0.5
G.Frame_97.BorderSizePixel = 0
G.Frame_97.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_97.Size = UDim2.new(0, 14, 0, 14)
G.Frame_97.ZIndex = 7
G.Frame_97.Parent = G.Frame_96

-- UICorner_96 (UICorner)
G.UICorner_96 = Instance.new("UICorner")
G.UICorner_96.CornerRadius = UDim.new(1, 0)
G.UICorner_96.Parent = G.Frame_97

-- TextButton_34 (TextButton)
G.TextButton_34 = Instance.new("TextButton")
G.TextButton_34.BackgroundTransparency = 1
G.TextButton_34.Selectable = false
G.TextButton_34.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_34.ZIndex = 8
G.TextButton_34.Text = ""
G.TextButton_34.Parent = G.Frame_94

-- PressPop_12 (UIScale)
G.PressPop_12 = Instance.new("UIScale")
G.PressPop_12.Name = "PressPop"
G.PressPop_12.Parent = G.Frame_94

-- TextButton_35 (TextButton)
G.TextButton_35 = Instance.new("TextButton")
G.TextButton_35.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_35.BackgroundTransparency = 0.5
G.TextButton_35.BorderSizePixel = 0
G.TextButton_35.Position = UDim2.new(1, -96, 0.5, -11)
G.TextButton_35.Selectable = false
G.TextButton_35.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_35.ZIndex = 12
G.TextButton_35.AutoButtonColor = false
G.TextButton_35.Text = ""
G.TextButton_35.Parent = G.Frame_94

-- UICorner_97 (UICorner)
G.UICorner_97 = Instance.new("UICorner")
G.UICorner_97.CornerRadius = UDim.new(0, 6)
G.UICorner_97.Parent = G.TextButton_35

-- UIStroke_60 (UIStroke)
G.UIStroke_60 = Instance.new("UIStroke")
G.UIStroke_60.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_60.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_60.Enabled = false
G.UIStroke_60.Parent = G.TextButton_35

-- TextLabel_40 (TextLabel)
G.TextLabel_40 = Instance.new("TextLabel")
G.TextLabel_40.BackgroundTransparency = 1
G.TextLabel_40.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_40.ZIndex = 20
G.TextLabel_40.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_40.Text = "▼"
G.TextLabel_40.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_40.TextSize = 13
G.TextLabel_40.Parent = G.TextButton_35

-- DropdownPanel_2 (Frame)
G.DropdownPanel_2 = Instance.new("Frame")
G.DropdownPanel_2.Name = "DropdownPanel"
G.DropdownPanel_2.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.DropdownPanel_2.BorderSizePixel = 0
G.DropdownPanel_2.LayoutOrder = -1
G.DropdownPanel_2.Size = UDim2.new(1, 0, 0, 34)
G.DropdownPanel_2.Visible = false
G.DropdownPanel_2.ZIndex = 4
G.DropdownPanel_2.Parent = G.Page_Combat

-- UICorner_98 (UICorner)
G.UICorner_98 = Instance.new("UICorner")
G.UICorner_98.CornerRadius = UDim.new(0, 12)
G.UICorner_98.Parent = G.DropdownPanel_2

-- UIStroke_61 (UIStroke)
G.UIStroke_61 = Instance.new("UIStroke")
G.UIStroke_61.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_61.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_61.Parent = G.DropdownPanel_2

-- TextLabel_41 (TextLabel)
G.TextLabel_41 = Instance.new("TextLabel")
G.TextLabel_41.BackgroundTransparency = 1
G.TextLabel_41.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_41.Size = UDim2.new(0.5, 0, 0, 16)
G.TextLabel_41.ZIndex = 5
G.TextLabel_41.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_41.Text = "Grab Version"
G.TextLabel_41.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_41.TextSize = 11
G.TextLabel_41.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_41.Parent = G.DropdownPanel_2

-- Frame_98 (Frame)
G.Frame_98 = Instance.new("Frame")
G.Frame_98.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_98.BackgroundTransparency = 0.5
G.Frame_98.BorderSizePixel = 0
G.Frame_98.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_98.Size = UDim2.new(0, 62, 0, 1)
G.Frame_98.Visible = false
G.Frame_98.ZIndex = 5
G.Frame_98.Parent = G.DropdownPanel_2

-- TextButton_36 (TextButton)
G.TextButton_36 = Instance.new("TextButton")
G.TextButton_36.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_36.BorderSizePixel = 0
G.TextButton_36.Position = UDim2.new(1, -258, 0, 5)
G.TextButton_36.Selectable = false
G.TextButton_36.Size = UDim2.new(0, 78, 0, 24)
G.TextButton_36.ZIndex = 5
G.TextButton_36.AutoButtonColor = false
G.TextButton_36.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_36.Text = "V1"
G.TextButton_36.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_36.TextSize = 10
G.TextButton_36:SetAttribute("NoOpacityScale", true)
G.TextButton_36.Parent = G.DropdownPanel_2

-- UICorner_99 (UICorner)
G.UICorner_99 = Instance.new("UICorner")
G.UICorner_99.Parent = G.TextButton_36

-- TextButton_37 (TextButton)
G.TextButton_37 = Instance.new("TextButton")
G.TextButton_37.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.TextButton_37.BackgroundTransparency = 0.10000000149011612
G.TextButton_37.BorderSizePixel = 0
G.TextButton_37.Position = UDim2.new(1, -174, 0, 5)
G.TextButton_37.Selectable = false
G.TextButton_37.Size = UDim2.new(0, 78, 0, 24)
G.TextButton_37.ZIndex = 5
G.TextButton_37.AutoButtonColor = false
G.TextButton_37.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_37.Text = "V2"
G.TextButton_37.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_37.TextSize = 10
G.TextButton_37:SetAttribute("NoOpacityScale", true)
G.TextButton_37.Parent = G.DropdownPanel_2

-- UICorner_100 (UICorner)
G.UICorner_100 = Instance.new("UICorner")
G.UICorner_100.Parent = G.TextButton_37

-- TextButton_38 (TextButton)
G.TextButton_38 = Instance.new("TextButton")
G.TextButton_38.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_38.BorderSizePixel = 0
G.TextButton_38.Position = UDim2.new(1, -90, 0, 5)
G.TextButton_38.Selectable = false
G.TextButton_38.Size = UDim2.new(0, 78, 0, 24)
G.TextButton_38.ZIndex = 5
G.TextButton_38.AutoButtonColor = false
G.TextButton_38.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_38.Text = "V3"
G.TextButton_38.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_38.TextSize = 10
G.TextButton_38:SetAttribute("NoOpacityScale", true)
G.TextButton_38.Parent = G.DropdownPanel_2

-- UICorner_101 (UICorner)
G.UICorner_101 = Instance.new("UICorner")
G.UICorner_101.Parent = G.TextButton_38

-- Frame_99 (Frame)
G.Frame_99 = Instance.new("Frame")
G.Frame_99.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_99.BorderSizePixel = 0
G.Frame_99.ClipsDescendants = true
G.Frame_99.Size = UDim2.new(1, 0, 0, 40)
G.Frame_99.ZIndex = 4
G.Frame_99.Parent = G.Page_Combat

-- UICorner_102 (UICorner)
G.UICorner_102 = Instance.new("UICorner")
G.UICorner_102.CornerRadius = UDim.new(0, 10)
G.UICorner_102.Parent = G.Frame_99

-- UIStroke_62 (UIStroke)
G.UIStroke_62 = Instance.new("UIStroke")
G.UIStroke_62.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_62.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_62.Parent = G.Frame_99

-- TextLabel_42 (TextLabel)
G.TextLabel_42 = Instance.new("TextLabel")
G.TextLabel_42.BackgroundTransparency = 1
G.TextLabel_42.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_42.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_42.ZIndex = 5
G.TextLabel_42.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_42.Text = "Grab Radius"
G.TextLabel_42.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_42.TextSize = 11
G.TextLabel_42.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_42.Parent = G.Frame_99

-- Frame_100 (Frame)
G.Frame_100 = Instance.new("Frame")
G.Frame_100.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_100.BackgroundTransparency = 0.5
G.Frame_100.BorderSizePixel = 0
G.Frame_100.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_100.Size = UDim2.new(0, 58, 0, 1)
G.Frame_100.Visible = false
G.Frame_100.ZIndex = 5
G.Frame_100.Parent = G.Frame_99

-- Frame_101 (Frame)
G.Frame_101 = Instance.new("Frame")
G.Frame_101.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_101.BackgroundTransparency = 0.5
G.Frame_101.BorderSizePixel = 0
G.Frame_101.Position = UDim2.new(1, -54, 0.5, -11)
G.Frame_101.Size = UDim2.new(0, 46, 0, 22)
G.Frame_101.ZIndex = 6
G.Frame_101.Parent = G.Frame_99

-- UICorner_103 (UICorner)
G.UICorner_103 = Instance.new("UICorner")
G.UICorner_103.Parent = G.Frame_101

-- UIStroke_63 (UIStroke)
G.UIStroke_63 = Instance.new("UIStroke")
G.UIStroke_63.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_63.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_63.Transparency = 0.44999998807907104
G.UIStroke_63.Parent = G.Frame_101

-- TextBox_8 (TextBox)
G.TextBox_8 = Instance.new("TextBox")
G.TextBox_8.BackgroundTransparency = 1
G.TextBox_8.Selectable = false
G.TextBox_8.Size = UDim2.new(1, 0, 1, 0)
G.TextBox_8.ZIndex = 7
G.TextBox_8.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextBox_8.Text = "62"
G.TextBox_8.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextBox_8.TextSize = 11
G.TextBox_8.ClearTextOnFocus = false
G.TextBox_8.Parent = G.Frame_101

-- Frame_102 (Frame)
G.Frame_102 = Instance.new("Frame")
G.Frame_102.BackgroundTransparency = 1
G.Frame_102.BorderSizePixel = 0
G.Frame_102.LayoutOrder = 1
G.Frame_102.Size = UDim2.new(1, 0, 0, 42)
G.Frame_102.Parent = G.Page_Combat

-- TextLabel_43 (TextLabel)
G.TextLabel_43 = Instance.new("TextLabel")
G.TextLabel_43.BackgroundTransparency = 1
G.TextLabel_43.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_43.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_43.ZIndex = 4
G.TextLabel_43.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_43.Text = "MOVEMENT CONFIGURATION"
G.TextLabel_43.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_43.TextSize = 12
G.TextLabel_43.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_43.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_43.Parent = G.Frame_102

-- Frame_103 (Frame)
G.Frame_103 = Instance.new("Frame")
G.Frame_103.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_103.BackgroundTransparency = 0.85000002384185791
G.Frame_103.BorderSizePixel = 0
G.Frame_103.Position = UDim2.new(0, 0, 0, 38)
G.Frame_103.Size = UDim2.new(1, 0, 0, 1)
G.Frame_103.ZIndex = 3
G.Frame_103.Parent = G.Frame_102

-- Frame_104 (Frame)
G.Frame_104 = Instance.new("Frame")
G.Frame_104.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_104.BorderSizePixel = 0
G.Frame_104.ClipsDescendants = true
G.Frame_104.LayoutOrder = 10
G.Frame_104.Size = UDim2.new(1, 0, 0, 40)
G.Frame_104.ZIndex = 4
G.Frame_104.Parent = G.Page_Combat

-- UICorner_104 (UICorner)
G.UICorner_104 = Instance.new("UICorner")
G.UICorner_104.CornerRadius = UDim.new(0, 10)
G.UICorner_104.Parent = G.Frame_104

-- UIStroke_64 (UIStroke)
G.UIStroke_64 = Instance.new("UIStroke")
G.UIStroke_64.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_64.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_64.Parent = G.Frame_104

-- TextLabel_44 (TextLabel)
G.TextLabel_44 = Instance.new("TextLabel")
G.TextLabel_44.BackgroundTransparency = 1
G.TextLabel_44.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_44.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_44.ZIndex = 5
G.TextLabel_44.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_44.Text = "Infinite Jump"
G.TextLabel_44.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_44.TextSize = 11
G.TextLabel_44.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_44.Parent = G.Frame_104

-- Frame_105 (Frame)
G.Frame_105 = Instance.new("Frame")
G.Frame_105.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_105.BackgroundTransparency = 0.5
G.Frame_105.BorderSizePixel = 0
G.Frame_105.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_105.Size = UDim2.new(0, 64, 0, 1)
G.Frame_105.Visible = false
G.Frame_105.ZIndex = 5
G.Frame_105.Parent = G.Frame_104

-- KwAccentBar_13 (Frame)
G.KwAccentBar_13 = Instance.new("Frame")
G.KwAccentBar_13.Name = "KwAccentBar"
G.KwAccentBar_13.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_13.BackgroundTransparency = 1
G.KwAccentBar_13.BorderSizePixel = 0
G.KwAccentBar_13.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_13.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_13.ZIndex = 6
G.KwAccentBar_13.Parent = G.Frame_104

-- UICorner_105 (UICorner)
G.UICorner_105 = Instance.new("UICorner")
G.UICorner_105.CornerRadius = UDim.new(0, 2)
G.UICorner_105.Parent = G.KwAccentBar_13

-- Frame_106 (Frame)
G.Frame_106 = Instance.new("Frame")
G.Frame_106.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_106.BackgroundTransparency = 0.5
G.Frame_106.BorderSizePixel = 0
G.Frame_106.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_106.Size = UDim2.new(0, 44, 0, 22)
G.Frame_106.ZIndex = 6
G.Frame_106.Parent = G.Frame_104

-- UICorner_106 (UICorner)
G.UICorner_106 = Instance.new("UICorner")
G.UICorner_106.CornerRadius = UDim.new(1, 0)
G.UICorner_106.Parent = G.Frame_106

-- UIStroke_65 (UIStroke)
G.UIStroke_65 = Instance.new("UIStroke")
G.UIStroke_65.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_65.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_65.Transparency = 0.30000001192092896
G.UIStroke_65.Parent = G.Frame_106

-- Frame_107 (Frame)
G.Frame_107 = Instance.new("Frame")
G.Frame_107.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_107.BackgroundTransparency = 0.5
G.Frame_107.BorderSizePixel = 0
G.Frame_107.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_107.Size = UDim2.new(0, 14, 0, 14)
G.Frame_107.ZIndex = 7
G.Frame_107.Parent = G.Frame_106

-- UICorner_107 (UICorner)
G.UICorner_107 = Instance.new("UICorner")
G.UICorner_107.CornerRadius = UDim.new(1, 0)
G.UICorner_107.Parent = G.Frame_107

-- TextButton_39 (TextButton)
G.TextButton_39 = Instance.new("TextButton")
G.TextButton_39.BackgroundTransparency = 1
G.TextButton_39.Selectable = false
G.TextButton_39.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_39.ZIndex = 8
G.TextButton_39.Text = ""
G.TextButton_39.Parent = G.Frame_104

-- PressPop_13 (UIScale)
G.PressPop_13 = Instance.new("UIScale")
G.PressPop_13.Name = "PressPop"
G.PressPop_13.Parent = G.Frame_104

-- TextButton_40 (TextButton)
G.TextButton_40 = Instance.new("TextButton")
G.TextButton_40.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_40.BackgroundTransparency = 0.5
G.TextButton_40.BorderSizePixel = 0
G.TextButton_40.Position = UDim2.new(1, -96, 0.5, -11)
G.TextButton_40.Selectable = false
G.TextButton_40.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_40.ZIndex = 12
G.TextButton_40.AutoButtonColor = false
G.TextButton_40.Text = ""
G.TextButton_40.Parent = G.Frame_104

-- UICorner_108 (UICorner)
G.UICorner_108 = Instance.new("UICorner")
G.UICorner_108.CornerRadius = UDim.new(0, 6)
G.UICorner_108.Parent = G.TextButton_40

-- UIStroke_66 (UIStroke)
G.UIStroke_66 = Instance.new("UIStroke")
G.UIStroke_66.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_66.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_66.Enabled = false
G.UIStroke_66.Parent = G.TextButton_40

-- TextLabel_45 (TextLabel)
G.TextLabel_45 = Instance.new("TextLabel")
G.TextLabel_45.BackgroundTransparency = 1
G.TextLabel_45.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_45.ZIndex = 20
G.TextLabel_45.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_45.Text = "▼"
G.TextLabel_45.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_45.TextSize = 13
G.TextLabel_45.Parent = G.TextButton_40

-- DropdownPanel_3 (Frame)
G.DropdownPanel_3 = Instance.new("Frame")
G.DropdownPanel_3.Name = "DropdownPanel"
G.DropdownPanel_3.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.DropdownPanel_3.BorderSizePixel = 0
G.DropdownPanel_3.LayoutOrder = 11
G.DropdownPanel_3.Size = UDim2.new(1, 0, 0, 34)
G.DropdownPanel_3.Visible = false
G.DropdownPanel_3.ZIndex = 4
G.DropdownPanel_3.Parent = G.Page_Combat

-- UICorner_109 (UICorner)
G.UICorner_109 = Instance.new("UICorner")
G.UICorner_109.CornerRadius = UDim.new(0, 12)
G.UICorner_109.Parent = G.DropdownPanel_3

-- UIStroke_67 (UIStroke)
G.UIStroke_67 = Instance.new("UIStroke")
G.UIStroke_67.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_67.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_67.Parent = G.DropdownPanel_3

-- TextLabel_46 (TextLabel)
G.TextLabel_46 = Instance.new("TextLabel")
G.TextLabel_46.BackgroundTransparency = 1
G.TextLabel_46.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_46.Size = UDim2.new(0.5, 0, 0, 16)
G.TextLabel_46.ZIndex = 5
G.TextLabel_46.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_46.Text = "Jump Mode"
G.TextLabel_46.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_46.TextSize = 11
G.TextLabel_46.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_46.Parent = G.DropdownPanel_3

-- Frame_108 (Frame)
G.Frame_108 = Instance.new("Frame")
G.Frame_108.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_108.BackgroundTransparency = 0.5
G.Frame_108.BorderSizePixel = 0
G.Frame_108.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_108.Size = UDim2.new(0, 57, 0, 1)
G.Frame_108.Visible = false
G.Frame_108.ZIndex = 5
G.Frame_108.Parent = G.DropdownPanel_3

-- TextButton_41 (TextButton)
G.TextButton_41 = Instance.new("TextButton")
G.TextButton_41.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.TextButton_41.BackgroundTransparency = 0.10000000149011612
G.TextButton_41.BorderSizePixel = 0
G.TextButton_41.Position = UDim2.new(1, -174, 0, 5)
G.TextButton_41.Selectable = false
G.TextButton_41.Size = UDim2.new(0, 78, 0, 24)
G.TextButton_41.ZIndex = 5
G.TextButton_41.AutoButtonColor = false
G.TextButton_41.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_41.Text = "Manual"
G.TextButton_41.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_41.TextSize = 10
G.TextButton_41:SetAttribute("NoOpacityScale", true)
G.TextButton_41.Parent = G.DropdownPanel_3

-- UICorner_110 (UICorner)
G.UICorner_110 = Instance.new("UICorner")
G.UICorner_110.Parent = G.TextButton_41

-- TextButton_42 (TextButton)
G.TextButton_42 = Instance.new("TextButton")
G.TextButton_42.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_42.BorderSizePixel = 0
G.TextButton_42.Position = UDim2.new(1, -90, 0, 5)
G.TextButton_42.Selectable = false
G.TextButton_42.Size = UDim2.new(0, 78, 0, 24)
G.TextButton_42.ZIndex = 5
G.TextButton_42.AutoButtonColor = false
G.TextButton_42.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_42.Text = "Hold"
G.TextButton_42.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_42.TextSize = 10
G.TextButton_42:SetAttribute("NoOpacityScale", true)
G.TextButton_42.Parent = G.DropdownPanel_3

-- UICorner_111 (UICorner)
G.UICorner_111 = Instance.new("UICorner")
G.UICorner_111.Parent = G.TextButton_42

-- Frame_109 (Frame)
G.Frame_109 = Instance.new("Frame")
G.Frame_109.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_109.BorderSizePixel = 0
G.Frame_109.ClipsDescendants = true
G.Frame_109.LayoutOrder = 13
G.Frame_109.Size = UDim2.new(1, 0, 0, 40)
G.Frame_109.ZIndex = 4
G.Frame_109.Parent = G.Page_Combat

-- UICorner_112 (UICorner)
G.UICorner_112 = Instance.new("UICorner")
G.UICorner_112.CornerRadius = UDim.new(0, 10)
G.UICorner_112.Parent = G.Frame_109

-- UIStroke_68 (UIStroke)
G.UIStroke_68 = Instance.new("UIStroke")
G.UIStroke_68.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_68.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_68.Parent = G.Frame_109

-- TextLabel_47 (TextLabel)
G.TextLabel_47 = Instance.new("TextLabel")
G.TextLabel_47.BackgroundTransparency = 1
G.TextLabel_47.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_47.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_47.ZIndex = 5
G.TextLabel_47.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_47.Text = "Anti Bat"
G.TextLabel_47.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_47.TextSize = 11
G.TextLabel_47.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_47.Parent = G.Frame_109

-- Frame_110 (Frame)
G.Frame_110 = Instance.new("Frame")
G.Frame_110.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_110.BackgroundTransparency = 0.5
G.Frame_110.BorderSizePixel = 0
G.Frame_110.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_110.Size = UDim2.new(0, 39, 0, 1)
G.Frame_110.Visible = false
G.Frame_110.ZIndex = 5
G.Frame_110.Parent = G.Frame_109

-- KwAccentBar_14 (Frame)
G.KwAccentBar_14 = Instance.new("Frame")
G.KwAccentBar_14.Name = "KwAccentBar"
G.KwAccentBar_14.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_14.BackgroundTransparency = 1
G.KwAccentBar_14.BorderSizePixel = 0
G.KwAccentBar_14.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_14.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_14.ZIndex = 6
G.KwAccentBar_14.Parent = G.Frame_109

-- UICorner_113 (UICorner)
G.UICorner_113 = Instance.new("UICorner")
G.UICorner_113.CornerRadius = UDim.new(0, 2)
G.UICorner_113.Parent = G.KwAccentBar_14

-- Frame_111 (Frame)
G.Frame_111 = Instance.new("Frame")
G.Frame_111.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_111.BackgroundTransparency = 0.5
G.Frame_111.BorderSizePixel = 0
G.Frame_111.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_111.Size = UDim2.new(0, 44, 0, 22)
G.Frame_111.ZIndex = 6
G.Frame_111.Parent = G.Frame_109

-- UICorner_114 (UICorner)
G.UICorner_114 = Instance.new("UICorner")
G.UICorner_114.CornerRadius = UDim.new(1, 0)
G.UICorner_114.Parent = G.Frame_111

-- UIStroke_69 (UIStroke)
G.UIStroke_69 = Instance.new("UIStroke")
G.UIStroke_69.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_69.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_69.Transparency = 0.30000001192092896
G.UIStroke_69.Parent = G.Frame_111

-- Frame_112 (Frame)
G.Frame_112 = Instance.new("Frame")
G.Frame_112.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_112.BackgroundTransparency = 0.5
G.Frame_112.BorderSizePixel = 0
G.Frame_112.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_112.Size = UDim2.new(0, 14, 0, 14)
G.Frame_112.ZIndex = 7
G.Frame_112.Parent = G.Frame_111

-- UICorner_115 (UICorner)
G.UICorner_115 = Instance.new("UICorner")
G.UICorner_115.CornerRadius = UDim.new(1, 0)
G.UICorner_115.Parent = G.Frame_112

-- TextButton_43 (TextButton)
G.TextButton_43 = Instance.new("TextButton")
G.TextButton_43.BackgroundTransparency = 1
G.TextButton_43.Selectable = false
G.TextButton_43.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_43.ZIndex = 8
G.TextButton_43.Text = ""
G.TextButton_43.Parent = G.Frame_109

-- PressPop_14 (UIScale)
G.PressPop_14 = Instance.new("UIScale")
G.PressPop_14.Name = "PressPop"
G.PressPop_14.Parent = G.Frame_109

-- Frame_113 (Frame)
G.Frame_113 = Instance.new("Frame")
G.Frame_113.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_113.BorderSizePixel = 0
G.Frame_113.ClipsDescendants = true
G.Frame_113.LayoutOrder = 12
G.Frame_113.Size = UDim2.new(1, 0, 0, 40)
G.Frame_113.ZIndex = 4
G.Frame_113.Parent = G.Page_Combat

-- UICorner_116 (UICorner)
G.UICorner_116 = Instance.new("UICorner")
G.UICorner_116.CornerRadius = UDim.new(0, 10)
G.UICorner_116.Parent = G.Frame_113

-- UIStroke_70 (UIStroke)
G.UIStroke_70 = Instance.new("UIStroke")
G.UIStroke_70.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_70.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_70.Parent = G.Frame_113

-- TextLabel_48 (TextLabel)
G.TextLabel_48 = Instance.new("TextLabel")
G.TextLabel_48.BackgroundTransparency = 1
G.TextLabel_48.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_48.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_48.ZIndex = 5
G.TextLabel_48.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_48.Text = "Anti Ragdoll"
G.TextLabel_48.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_48.TextSize = 11
G.TextLabel_48.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_48.Parent = G.Frame_113

-- Frame_114 (Frame)
G.Frame_114 = Instance.new("Frame")
G.Frame_114.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_114.BackgroundTransparency = 0.5
G.Frame_114.BorderSizePixel = 0
G.Frame_114.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_114.Size = UDim2.new(0, 60, 0, 1)
G.Frame_114.Visible = false
G.Frame_114.ZIndex = 5
G.Frame_114.Parent = G.Frame_113

-- KwAccentBar_15 (Frame)
G.KwAccentBar_15 = Instance.new("Frame")
G.KwAccentBar_15.Name = "KwAccentBar"
G.KwAccentBar_15.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_15.BackgroundTransparency = 1
G.KwAccentBar_15.BorderSizePixel = 0
G.KwAccentBar_15.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_15.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_15.ZIndex = 6
G.KwAccentBar_15.Parent = G.Frame_113

-- UICorner_117 (UICorner)
G.UICorner_117 = Instance.new("UICorner")
G.UICorner_117.CornerRadius = UDim.new(0, 2)
G.UICorner_117.Parent = G.KwAccentBar_15

-- Frame_115 (Frame)
G.Frame_115 = Instance.new("Frame")
G.Frame_115.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_115.BackgroundTransparency = 0.5
G.Frame_115.BorderSizePixel = 0
G.Frame_115.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_115.Size = UDim2.new(0, 44, 0, 22)
G.Frame_115.ZIndex = 6
G.Frame_115.Parent = G.Frame_113

-- UICorner_118 (UICorner)
G.UICorner_118 = Instance.new("UICorner")
G.UICorner_118.CornerRadius = UDim.new(1, 0)
G.UICorner_118.Parent = G.Frame_115

-- UIStroke_71 (UIStroke)
G.UIStroke_71 = Instance.new("UIStroke")
G.UIStroke_71.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_71.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_71.Transparency = 0.30000001192092896
G.UIStroke_71.Parent = G.Frame_115

-- Frame_116 (Frame)
G.Frame_116 = Instance.new("Frame")
G.Frame_116.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_116.BackgroundTransparency = 0.5
G.Frame_116.BorderSizePixel = 0
G.Frame_116.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_116.Size = UDim2.new(0, 14, 0, 14)
G.Frame_116.ZIndex = 7
G.Frame_116.Parent = G.Frame_115

-- UICorner_119 (UICorner)
G.UICorner_119 = Instance.new("UICorner")
G.UICorner_119.CornerRadius = UDim.new(1, 0)
G.UICorner_119.Parent = G.Frame_116

-- TextButton_44 (TextButton)
G.TextButton_44 = Instance.new("TextButton")
G.TextButton_44.BackgroundTransparency = 1
G.TextButton_44.Selectable = false
G.TextButton_44.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_44.ZIndex = 8
G.TextButton_44.Text = ""
G.TextButton_44.Parent = G.Frame_113

-- PressPop_15 (UIScale)
G.PressPop_15 = Instance.new("UIScale")
G.PressPop_15.Name = "PressPop"
G.PressPop_15.Parent = G.Frame_113

-- Frame_117 (Frame)
G.Frame_117 = Instance.new("Frame")
G.Frame_117.BackgroundTransparency = 1
G.Frame_117.BorderSizePixel = 0
G.Frame_117.LayoutOrder = 40
G.Frame_117.Size = UDim2.new(1, 0, 0, 42)
G.Frame_117.Parent = G.Page_Combat

-- TextLabel_49 (TextLabel)
G.TextLabel_49 = Instance.new("TextLabel")
G.TextLabel_49.BackgroundTransparency = 1
G.TextLabel_49.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_49.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_49.ZIndex = 4
G.TextLabel_49.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_49.Text = "UTILITIES CONFIGURATION"
G.TextLabel_49.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_49.TextSize = 12
G.TextLabel_49.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_49.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_49.Parent = G.Frame_117

-- Frame_118 (Frame)
G.Frame_118 = Instance.new("Frame")
G.Frame_118.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_118.BackgroundTransparency = 0.85000002384185791
G.Frame_118.BorderSizePixel = 0
G.Frame_118.Position = UDim2.new(0, 0, 0, 38)
G.Frame_118.Size = UDim2.new(1, 0, 0, 1)
G.Frame_118.ZIndex = 3
G.Frame_118.Parent = G.Frame_117

-- Frame_119 (Frame)
G.Frame_119 = Instance.new("Frame")
G.Frame_119.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_119.BorderSizePixel = 0
G.Frame_119.ClipsDescendants = true
G.Frame_119.LayoutOrder = 42
G.Frame_119.Size = UDim2.new(1, 0, 0, 40)
G.Frame_119.ZIndex = 4
G.Frame_119.Parent = G.Page_Combat

-- UICorner_120 (UICorner)
G.UICorner_120 = Instance.new("UICorner")
G.UICorner_120.CornerRadius = UDim.new(0, 10)
G.UICorner_120.Parent = G.Frame_119

-- UIStroke_72 (UIStroke)
G.UIStroke_72 = Instance.new("UIStroke")
G.UIStroke_72.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_72.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_72.Parent = G.Frame_119

-- TextLabel_50 (TextLabel)
G.TextLabel_50 = Instance.new("TextLabel")
G.TextLabel_50.BackgroundTransparency = 1
G.TextLabel_50.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_50.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_50.ZIndex = 5
G.TextLabel_50.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_50.Text = "Drop Brainrot"
G.TextLabel_50.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_50.TextSize = 11
G.TextLabel_50.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_50.Parent = G.Frame_119

-- Frame_120 (Frame)
G.Frame_120 = Instance.new("Frame")
G.Frame_120.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_120.BackgroundTransparency = 0.5
G.Frame_120.BorderSizePixel = 0
G.Frame_120.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_120.Size = UDim2.new(0, 66, 0, 1)
G.Frame_120.Visible = false
G.Frame_120.ZIndex = 5
G.Frame_120.Parent = G.Frame_119

-- Frame_121 (Frame)
G.Frame_121 = Instance.new("Frame")
G.Frame_121.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.Frame_121.BackgroundTransparency = 0.5
G.Frame_121.BorderSizePixel = 0
G.Frame_121.ClipsDescendants = true
G.Frame_121.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_121.Size = UDim2.new(0, 44, 0, 23)
G.Frame_121.ZIndex = 9
G.Frame_121.Parent = G.Frame_119

-- UICorner_121 (UICorner)
G.UICorner_121 = Instance.new("UICorner")
G.UICorner_121.CornerRadius = UDim.new(0, 6)
G.UICorner_121.Parent = G.Frame_121

-- UIStroke_73 (UIStroke)
G.UIStroke_73 = Instance.new("UIStroke")
G.UIStroke_73.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_73.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_73.Parent = G.Frame_121

-- TextLabel_51 (TextLabel)
G.TextLabel_51 = Instance.new("TextLabel")
G.TextLabel_51.BackgroundTransparency = 1
G.TextLabel_51.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_51.ZIndex = 10
G.TextLabel_51.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_51.Text = "-"
G.TextLabel_51.TextColor3 = Color3.fromRGB(118, 134, 166)
G.TextLabel_51.TextScaled = true
G.TextLabel_51.TextSize = 10
G.TextLabel_51.TextWrapped = true
G.TextLabel_51.Parent = G.Frame_121

-- UITextSizeConstraint_7 (UITextSizeConstraint)
G.UITextSizeConstraint_7 = Instance.new("UITextSizeConstraint")
G.UITextSizeConstraint_7.MaxTextSize = 10
G.UITextSizeConstraint_7.MinTextSize = 6
G.UITextSizeConstraint_7.Parent = G.TextLabel_51

-- TextButton_45 (TextButton)
G.TextButton_45 = Instance.new("TextButton")
G.TextButton_45.BackgroundTransparency = 1
G.TextButton_45.Selectable = false
G.TextButton_45.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_45.ZIndex = 11
G.TextButton_45.AutoButtonColor = false
G.TextButton_45.Text = ""
G.TextButton_45.Parent = G.Frame_121

-- TextButton_46 (TextButton)
G.TextButton_46 = Instance.new("TextButton")
G.TextButton_46.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_46.BackgroundTransparency = 0.5
G.TextButton_46.BorderSizePixel = 0
G.TextButton_46.Position = UDim2.new(1, -96, 0.5, -11)
G.TextButton_46.Selectable = false
G.TextButton_46.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_46.ZIndex = 12
G.TextButton_46.AutoButtonColor = false
G.TextButton_46.Text = ""
G.TextButton_46.Parent = G.Frame_119

-- UICorner_122 (UICorner)
G.UICorner_122 = Instance.new("UICorner")
G.UICorner_122.CornerRadius = UDim.new(0, 6)
G.UICorner_122.Parent = G.TextButton_46

-- UIStroke_74 (UIStroke)
G.UIStroke_74 = Instance.new("UIStroke")
G.UIStroke_74.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_74.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_74.Enabled = false
G.UIStroke_74.Parent = G.TextButton_46

-- TextLabel_52 (TextLabel)
G.TextLabel_52 = Instance.new("TextLabel")
G.TextLabel_52.BackgroundTransparency = 1
G.TextLabel_52.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_52.ZIndex = 20
G.TextLabel_52.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_52.Text = "▼"
G.TextLabel_52.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_52.TextSize = 13
G.TextLabel_52.Parent = G.TextButton_46

-- DropdownPanel_4 (Frame)
G.DropdownPanel_4 = Instance.new("Frame")
G.DropdownPanel_4.Name = "DropdownPanel"
G.DropdownPanel_4.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.DropdownPanel_4.BorderSizePixel = 0
G.DropdownPanel_4.LayoutOrder = 43
G.DropdownPanel_4.Size = UDim2.new(1, 0, 0, 34)
G.DropdownPanel_4.Visible = false
G.DropdownPanel_4.ZIndex = 4
G.DropdownPanel_4.Parent = G.Page_Combat

-- UICorner_123 (UICorner)
G.UICorner_123 = Instance.new("UICorner")
G.UICorner_123.CornerRadius = UDim.new(0, 12)
G.UICorner_123.Parent = G.DropdownPanel_4

-- UIStroke_75 (UIStroke)
G.UIStroke_75 = Instance.new("UIStroke")
G.UIStroke_75.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_75.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_75.Parent = G.DropdownPanel_4

-- TextLabel_53 (TextLabel)
G.TextLabel_53 = Instance.new("TextLabel")
G.TextLabel_53.BackgroundTransparency = 1
G.TextLabel_53.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_53.Size = UDim2.new(0.5, 0, 0, 16)
G.TextLabel_53.ZIndex = 5
G.TextLabel_53.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_53.Text = "Drop Type"
G.TextLabel_53.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_53.TextSize = 11
G.TextLabel_53.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_53.Parent = G.DropdownPanel_4

-- Frame_122 (Frame)
G.Frame_122 = Instance.new("Frame")
G.Frame_122.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_122.BackgroundTransparency = 0.5
G.Frame_122.BorderSizePixel = 0
G.Frame_122.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_122.Size = UDim2.new(0, 50, 0, 1)
G.Frame_122.Visible = false
G.Frame_122.ZIndex = 5
G.Frame_122.Parent = G.DropdownPanel_4

-- TextButton_47 (TextButton)
G.TextButton_47 = Instance.new("TextButton")
G.TextButton_47.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_47.BorderSizePixel = 0
G.TextButton_47.Position = UDim2.new(1, -174, 0, 5)
G.TextButton_47.Selectable = false
G.TextButton_47.Size = UDim2.new(0, 78, 0, 24)
G.TextButton_47.ZIndex = 5
G.TextButton_47.AutoButtonColor = false
G.TextButton_47.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_47.Text = "Stand Drop"
G.TextButton_47.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_47.TextSize = 10
G.TextButton_47:SetAttribute("NoOpacityScale", true)
G.TextButton_47.Parent = G.DropdownPanel_4

-- UICorner_124 (UICorner)
G.UICorner_124 = Instance.new("UICorner")
G.UICorner_124.Parent = G.TextButton_47

-- TextButton_48 (TextButton)
G.TextButton_48 = Instance.new("TextButton")
G.TextButton_48.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.TextButton_48.BackgroundTransparency = 0.10000000149011612
G.TextButton_48.BorderSizePixel = 0
G.TextButton_48.Position = UDim2.new(1, -90, 0, 5)
G.TextButton_48.Selectable = false
G.TextButton_48.Size = UDim2.new(0, 78, 0, 24)
G.TextButton_48.ZIndex = 5
G.TextButton_48.AutoButtonColor = false
G.TextButton_48.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_48.Text = "Jump Drop"
G.TextButton_48.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_48.TextSize = 10
G.TextButton_48:SetAttribute("NoOpacityScale", true)
G.TextButton_48.Parent = G.DropdownPanel_4

-- UICorner_125 (UICorner)
G.UICorner_125 = Instance.new("UICorner")
G.UICorner_125.Parent = G.TextButton_48

-- Frame_123 (Frame)
G.Frame_123 = Instance.new("Frame")
G.Frame_123.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_123.BorderSizePixel = 0
G.Frame_123.ClipsDescendants = true
G.Frame_123.LayoutOrder = 43
G.Frame_123.Size = UDim2.new(1, 0, 0, 40)
G.Frame_123.ZIndex = 4
G.Frame_123.Parent = G.Page_Combat

-- UICorner_126 (UICorner)
G.UICorner_126 = Instance.new("UICorner")
G.UICorner_126.CornerRadius = UDim.new(0, 10)
G.UICorner_126.Parent = G.Frame_123

-- UIStroke_76 (UIStroke)
G.UIStroke_76 = Instance.new("UIStroke")
G.UIStroke_76.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_76.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_76.Parent = G.Frame_123

-- TextLabel_54 (TextLabel)
G.TextLabel_54 = Instance.new("TextLabel")
G.TextLabel_54.BackgroundTransparency = 1
G.TextLabel_54.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_54.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_54.ZIndex = 5
G.TextLabel_54.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_54.Text = "Auto Bat Aimbot After Drop"
G.TextLabel_54.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_54.TextSize = 11
G.TextLabel_54.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_54.Parent = G.Frame_123

-- Frame_124 (Frame)
G.Frame_124 = Instance.new("Frame")
G.Frame_124.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_124.BackgroundTransparency = 0.5
G.Frame_124.BorderSizePixel = 0
G.Frame_124.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_124.Size = UDim2.new(0, 133, 0, 1)
G.Frame_124.Visible = false
G.Frame_124.ZIndex = 5
G.Frame_124.Parent = G.Frame_123

-- KwAccentBar_16 (Frame)
G.KwAccentBar_16 = Instance.new("Frame")
G.KwAccentBar_16.Name = "KwAccentBar"
G.KwAccentBar_16.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_16.BackgroundTransparency = 1
G.KwAccentBar_16.BorderSizePixel = 0
G.KwAccentBar_16.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_16.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_16.ZIndex = 6
G.KwAccentBar_16.Parent = G.Frame_123

-- UICorner_127 (UICorner)
G.UICorner_127 = Instance.new("UICorner")
G.UICorner_127.CornerRadius = UDim.new(0, 2)
G.UICorner_127.Parent = G.KwAccentBar_16

-- Frame_125 (Frame)
G.Frame_125 = Instance.new("Frame")
G.Frame_125.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_125.BackgroundTransparency = 0.5
G.Frame_125.BorderSizePixel = 0
G.Frame_125.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_125.Size = UDim2.new(0, 44, 0, 22)
G.Frame_125.ZIndex = 6
G.Frame_125.Parent = G.Frame_123

-- UICorner_128 (UICorner)
G.UICorner_128 = Instance.new("UICorner")
G.UICorner_128.CornerRadius = UDim.new(1, 0)
G.UICorner_128.Parent = G.Frame_125

-- UIStroke_77 (UIStroke)
G.UIStroke_77 = Instance.new("UIStroke")
G.UIStroke_77.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_77.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_77.Transparency = 0.30000001192092896
G.UIStroke_77.Parent = G.Frame_125

-- Frame_126 (Frame)
G.Frame_126 = Instance.new("Frame")
G.Frame_126.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_126.BackgroundTransparency = 0.5
G.Frame_126.BorderSizePixel = 0
G.Frame_126.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_126.Size = UDim2.new(0, 14, 0, 14)
G.Frame_126.ZIndex = 7
G.Frame_126.Parent = G.Frame_125

-- UICorner_129 (UICorner)
G.UICorner_129 = Instance.new("UICorner")
G.UICorner_129.CornerRadius = UDim.new(1, 0)
G.UICorner_129.Parent = G.Frame_126

-- TextButton_49 (TextButton)
G.TextButton_49 = Instance.new("TextButton")
G.TextButton_49.BackgroundTransparency = 1
G.TextButton_49.Selectable = false
G.TextButton_49.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_49.ZIndex = 8
G.TextButton_49.Text = ""
G.TextButton_49.Parent = G.Frame_123

-- PressPop_16 (UIScale)
G.PressPop_16 = Instance.new("UIScale")
G.PressPop_16.Name = "PressPop"
G.PressPop_16.Parent = G.Frame_123

-- Frame_127 (Frame)
G.Frame_127 = Instance.new("Frame")
G.Frame_127.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_127.BorderSizePixel = 0
G.Frame_127.ClipsDescendants = true
G.Frame_127.LayoutOrder = 44
G.Frame_127.Size = UDim2.new(1, 0, 0, 40)
G.Frame_127.ZIndex = 4
G.Frame_127.Parent = G.Page_Combat

-- UICorner_130 (UICorner)
G.UICorner_130 = Instance.new("UICorner")
G.UICorner_130.CornerRadius = UDim.new(0, 10)
G.UICorner_130.Parent = G.Frame_127

-- UIStroke_78 (UIStroke)
G.UIStroke_78 = Instance.new("UIStroke")
G.UIStroke_78.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_78.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_78.Parent = G.Frame_127

-- TextLabel_55 (TextLabel)
G.TextLabel_55 = Instance.new("TextLabel")
G.TextLabel_55.BackgroundTransparency = 1
G.TextLabel_55.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_55.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_55.ZIndex = 5
G.TextLabel_55.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_55.Text = "TP Down"
G.TextLabel_55.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_55.TextSize = 11
G.TextLabel_55.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_55.Parent = G.Frame_127

-- Frame_128 (Frame)
G.Frame_128 = Instance.new("Frame")
G.Frame_128.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_128.BackgroundTransparency = 0.5
G.Frame_128.BorderSizePixel = 0
G.Frame_128.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_128.Size = UDim2.new(0, 44, 0, 1)
G.Frame_128.Visible = false
G.Frame_128.ZIndex = 5
G.Frame_128.Parent = G.Frame_127

-- Frame_129 (Frame)
G.Frame_129 = Instance.new("Frame")
G.Frame_129.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.Frame_129.BackgroundTransparency = 0.5
G.Frame_129.BorderSizePixel = 0
G.Frame_129.ClipsDescendants = true
G.Frame_129.Position = UDim2.new(1, -94, 0.5, -11)
G.Frame_129.Size = UDim2.new(0, 82, 0, 23)
G.Frame_129.ZIndex = 9
G.Frame_129.Parent = G.Frame_127

-- UICorner_131 (UICorner)
G.UICorner_131 = Instance.new("UICorner")
G.UICorner_131.CornerRadius = UDim.new(0, 6)
G.UICorner_131.Parent = G.Frame_129

-- UIStroke_79 (UIStroke)
G.UIStroke_79 = Instance.new("UIStroke")
G.UIStroke_79.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_79.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_79.Parent = G.Frame_129

-- TextLabel_56 (TextLabel)
G.TextLabel_56 = Instance.new("TextLabel")
G.TextLabel_56.BackgroundTransparency = 1
G.TextLabel_56.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_56.ZIndex = 10
G.TextLabel_56.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_56.Text = "-"
G.TextLabel_56.TextColor3 = Color3.fromRGB(118, 134, 166)
G.TextLabel_56.TextScaled = true
G.TextLabel_56.TextSize = 10
G.TextLabel_56.TextWrapped = true
G.TextLabel_56.Parent = G.Frame_129

-- UITextSizeConstraint_8 (UITextSizeConstraint)
G.UITextSizeConstraint_8 = Instance.new("UITextSizeConstraint")
G.UITextSizeConstraint_8.MaxTextSize = 10
G.UITextSizeConstraint_8.MinTextSize = 6
G.UITextSizeConstraint_8.Parent = G.TextLabel_56

-- TextButton_50 (TextButton)
G.TextButton_50 = Instance.new("TextButton")
G.TextButton_50.BackgroundTransparency = 1
G.TextButton_50.Selectable = false
G.TextButton_50.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_50.ZIndex = 11
G.TextButton_50.AutoButtonColor = false
G.TextButton_50.Text = ""
G.TextButton_50.Parent = G.Frame_129

-- TextButton_51 (TextButton)
G.TextButton_51 = Instance.new("TextButton")
G.TextButton_51.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_51.BackgroundTransparency = 0.5
G.TextButton_51.BorderSizePixel = 0
G.TextButton_51.Position = UDim2.new(1, -134, 0.5, -11)
G.TextButton_51.Selectable = false
G.TextButton_51.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_51.ZIndex = 12
G.TextButton_51.AutoButtonColor = false
G.TextButton_51.Text = ""
G.TextButton_51.Parent = G.Frame_127

-- UICorner_132 (UICorner)
G.UICorner_132 = Instance.new("UICorner")
G.UICorner_132.CornerRadius = UDim.new(0, 6)
G.UICorner_132.Parent = G.TextButton_51

-- UIStroke_80 (UIStroke)
G.UIStroke_80 = Instance.new("UIStroke")
G.UIStroke_80.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_80.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_80.Enabled = false
G.UIStroke_80.Parent = G.TextButton_51

-- TextLabel_57 (TextLabel)
G.TextLabel_57 = Instance.new("TextLabel")
G.TextLabel_57.BackgroundTransparency = 1
G.TextLabel_57.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_57.ZIndex = 20
G.TextLabel_57.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_57.Text = "▼"
G.TextLabel_57.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_57.TextSize = 13
G.TextLabel_57.Parent = G.TextButton_51

-- DropdownPanel_5 (Frame)
G.DropdownPanel_5 = Instance.new("Frame")
G.DropdownPanel_5.Name = "DropdownPanel"
G.DropdownPanel_5.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.DropdownPanel_5.BorderSizePixel = 0
G.DropdownPanel_5.LayoutOrder = 45
G.DropdownPanel_5.Size = UDim2.new(1, 0, 0, 34)
G.DropdownPanel_5.Visible = false
G.DropdownPanel_5.ZIndex = 4
G.DropdownPanel_5.Parent = G.Page_Combat

-- UICorner_133 (UICorner)
G.UICorner_133 = Instance.new("UICorner")
G.UICorner_133.CornerRadius = UDim.new(0, 12)
G.UICorner_133.Parent = G.DropdownPanel_5

-- UIStroke_81 (UIStroke)
G.UIStroke_81 = Instance.new("UIStroke")
G.UIStroke_81.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_81.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_81.Parent = G.DropdownPanel_5

-- TextLabel_58 (TextLabel)
G.TextLabel_58 = Instance.new("TextLabel")
G.TextLabel_58.BackgroundTransparency = 1
G.TextLabel_58.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_58.Size = UDim2.new(0.5, 0, 0, 16)
G.TextLabel_58.ZIndex = 5
G.TextLabel_58.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_58.Text = "TP Down Method"
G.TextLabel_58.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_58.TextSize = 11
G.TextLabel_58.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_58.Parent = G.DropdownPanel_5

-- Frame_130 (Frame)
G.Frame_130 = Instance.new("Frame")
G.Frame_130.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_130.BackgroundTransparency = 0.5
G.Frame_130.BorderSizePixel = 0
G.Frame_130.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_130.Size = UDim2.new(0, 83, 0, 1)
G.Frame_130.Visible = false
G.Frame_130.ZIndex = 5
G.Frame_130.Parent = G.DropdownPanel_5

-- TextButton_52 (TextButton)
G.TextButton_52 = Instance.new("TextButton")
G.TextButton_52.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.TextButton_52.BackgroundTransparency = 0.10000000149011612
G.TextButton_52.BorderSizePixel = 0
G.TextButton_52.Position = UDim2.new(1, -174, 0, 5)
G.TextButton_52.Selectable = false
G.TextButton_52.Size = UDim2.new(0, 78, 0, 24)
G.TextButton_52.ZIndex = 5
G.TextButton_52.AutoButtonColor = false
G.TextButton_52.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_52.Text = "Normal"
G.TextButton_52.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_52.TextSize = 10
G.TextButton_52:SetAttribute("NoOpacityScale", true)
G.TextButton_52.Parent = G.DropdownPanel_5

-- UICorner_134 (UICorner)
G.UICorner_134 = Instance.new("UICorner")
G.UICorner_134.Parent = G.TextButton_52

-- TextButton_53 (TextButton)
G.TextButton_53 = Instance.new("TextButton")
G.TextButton_53.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_53.BorderSizePixel = 0
G.TextButton_53.Position = UDim2.new(1, -90, 0, 5)
G.TextButton_53.Selectable = false
G.TextButton_53.Size = UDim2.new(0, 78, 0, 24)
G.TextButton_53.ZIndex = 5
G.TextButton_53.AutoButtonColor = false
G.TextButton_53.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_53.Text = "Slow Fall"
G.TextButton_53.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_53.TextSize = 10
G.TextButton_53:SetAttribute("NoOpacityScale", true)
G.TextButton_53.Parent = G.DropdownPanel_5

-- UICorner_135 (UICorner)
G.UICorner_135 = Instance.new("UICorner")
G.UICorner_135.Parent = G.TextButton_53

-- Frame_131 (Frame)
G.Frame_131 = Instance.new("Frame")
G.Frame_131.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_131.BorderSizePixel = 0
G.Frame_131.ClipsDescendants = true
G.Frame_131.LayoutOrder = 45
G.Frame_131.Size = UDim2.new(1, 0, 0, 40)
G.Frame_131.ZIndex = 4
G.Frame_131.Parent = G.Page_Combat

-- UICorner_136 (UICorner)
G.UICorner_136 = Instance.new("UICorner")
G.UICorner_136.CornerRadius = UDim.new(0, 10)
G.UICorner_136.Parent = G.Frame_131

-- UIStroke_82 (UIStroke)
G.UIStroke_82 = Instance.new("UIStroke")
G.UIStroke_82.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_82.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_82.Parent = G.Frame_131

-- TextLabel_59 (TextLabel)
G.TextLabel_59 = Instance.new("TextLabel")
G.TextLabel_59.BackgroundTransparency = 1
G.TextLabel_59.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_59.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_59.ZIndex = 5
G.TextLabel_59.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_59.Text = "Insta Reset"
G.TextLabel_59.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_59.TextSize = 11
G.TextLabel_59.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_59.Parent = G.Frame_131

-- Frame_132 (Frame)
G.Frame_132 = Instance.new("Frame")
G.Frame_132.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_132.BackgroundTransparency = 0.5
G.Frame_132.BorderSizePixel = 0
G.Frame_132.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_132.Size = UDim2.new(0, 54, 0, 1)
G.Frame_132.Visible = false
G.Frame_132.ZIndex = 5
G.Frame_132.Parent = G.Frame_131

-- Frame_133 (Frame)
G.Frame_133 = Instance.new("Frame")
G.Frame_133.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.Frame_133.BackgroundTransparency = 0.5
G.Frame_133.BorderSizePixel = 0
G.Frame_133.ClipsDescendants = true
G.Frame_133.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_133.Size = UDim2.new(0, 44, 0, 23)
G.Frame_133.ZIndex = 9
G.Frame_133.Parent = G.Frame_131

-- UICorner_137 (UICorner)
G.UICorner_137 = Instance.new("UICorner")
G.UICorner_137.CornerRadius = UDim.new(0, 6)
G.UICorner_137.Parent = G.Frame_133

-- UIStroke_83 (UIStroke)
G.UIStroke_83 = Instance.new("UIStroke")
G.UIStroke_83.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_83.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_83.Parent = G.Frame_133

-- TextLabel_60 (TextLabel)
G.TextLabel_60 = Instance.new("TextLabel")
G.TextLabel_60.BackgroundTransparency = 1
G.TextLabel_60.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_60.ZIndex = 10
G.TextLabel_60.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_60.Text = "-"
G.TextLabel_60.TextColor3 = Color3.fromRGB(118, 134, 166)
G.TextLabel_60.TextScaled = true
G.TextLabel_60.TextSize = 10
G.TextLabel_60.TextWrapped = true
G.TextLabel_60.Parent = G.Frame_133

-- UITextSizeConstraint_9 (UITextSizeConstraint)
G.UITextSizeConstraint_9 = Instance.new("UITextSizeConstraint")
G.UITextSizeConstraint_9.MaxTextSize = 10
G.UITextSizeConstraint_9.MinTextSize = 6
G.UITextSizeConstraint_9.Parent = G.TextLabel_60

-- TextButton_54 (TextButton)
G.TextButton_54 = Instance.new("TextButton")
G.TextButton_54.BackgroundTransparency = 1
G.TextButton_54.Selectable = false
G.TextButton_54.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_54.ZIndex = 11
G.TextButton_54.AutoButtonColor = false
G.TextButton_54.Text = ""
G.TextButton_54.Parent = G.Frame_133

-- Frame_134 (Frame)
G.Frame_134 = Instance.new("Frame")
G.Frame_134.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_134.BorderSizePixel = 0
G.Frame_134.ClipsDescendants = true
G.Frame_134.LayoutOrder = 46
G.Frame_134.Size = UDim2.new(1, 0, 0, 40)
G.Frame_134.ZIndex = 4
G.Frame_134.Parent = G.Page_Combat

-- UICorner_138 (UICorner)
G.UICorner_138 = Instance.new("UICorner")
G.UICorner_138.CornerRadius = UDim.new(0, 10)
G.UICorner_138.Parent = G.Frame_134

-- UIStroke_84 (UIStroke)
G.UIStroke_84 = Instance.new("UIStroke")
G.UIStroke_84.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_84.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_84.Parent = G.Frame_134

-- TextLabel_61 (TextLabel)
G.TextLabel_61 = Instance.new("TextLabel")
G.TextLabel_61.BackgroundTransparency = 1
G.TextLabel_61.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_61.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_61.ZIndex = 5
G.TextLabel_61.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_61.Text = "Auto TP Down"
G.TextLabel_61.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_61.TextSize = 11
G.TextLabel_61.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_61.Parent = G.Frame_134

-- Frame_135 (Frame)
G.Frame_135 = Instance.new("Frame")
G.Frame_135.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_135.BackgroundTransparency = 0.5
G.Frame_135.BorderSizePixel = 0
G.Frame_135.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_135.Size = UDim2.new(0, 69, 0, 1)
G.Frame_135.Visible = false
G.Frame_135.ZIndex = 5
G.Frame_135.Parent = G.Frame_134

-- KwAccentBar_17 (Frame)
G.KwAccentBar_17 = Instance.new("Frame")
G.KwAccentBar_17.Name = "KwAccentBar"
G.KwAccentBar_17.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_17.BackgroundTransparency = 1
G.KwAccentBar_17.BorderSizePixel = 0
G.KwAccentBar_17.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_17.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_17.ZIndex = 6
G.KwAccentBar_17.Parent = G.Frame_134

-- UICorner_139 (UICorner)
G.UICorner_139 = Instance.new("UICorner")
G.UICorner_139.CornerRadius = UDim.new(0, 2)
G.UICorner_139.Parent = G.KwAccentBar_17

-- Frame_136 (Frame)
G.Frame_136 = Instance.new("Frame")
G.Frame_136.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_136.BackgroundTransparency = 0.5
G.Frame_136.BorderSizePixel = 0
G.Frame_136.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_136.Size = UDim2.new(0, 44, 0, 22)
G.Frame_136.ZIndex = 6
G.Frame_136.Parent = G.Frame_134

-- UICorner_140 (UICorner)
G.UICorner_140 = Instance.new("UICorner")
G.UICorner_140.CornerRadius = UDim.new(1, 0)
G.UICorner_140.Parent = G.Frame_136

-- UIStroke_85 (UIStroke)
G.UIStroke_85 = Instance.new("UIStroke")
G.UIStroke_85.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_85.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_85.Transparency = 0.30000001192092896
G.UIStroke_85.Parent = G.Frame_136

-- Frame_137 (Frame)
G.Frame_137 = Instance.new("Frame")
G.Frame_137.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_137.BackgroundTransparency = 0.5
G.Frame_137.BorderSizePixel = 0
G.Frame_137.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_137.Size = UDim2.new(0, 14, 0, 14)
G.Frame_137.ZIndex = 7
G.Frame_137.Parent = G.Frame_136

-- UICorner_141 (UICorner)
G.UICorner_141 = Instance.new("UICorner")
G.UICorner_141.CornerRadius = UDim.new(1, 0)
G.UICorner_141.Parent = G.Frame_137

-- TextButton_55 (TextButton)
G.TextButton_55 = Instance.new("TextButton")
G.TextButton_55.BackgroundTransparency = 1
G.TextButton_55.Selectable = false
G.TextButton_55.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_55.ZIndex = 8
G.TextButton_55.Text = ""
G.TextButton_55.Parent = G.Frame_134

-- PressPop_17 (UIScale)
G.PressPop_17 = Instance.new("UIScale")
G.PressPop_17.Name = "PressPop"
G.PressPop_17.Parent = G.Frame_134

-- TextButton_56 (TextButton)
G.TextButton_56 = Instance.new("TextButton")
G.TextButton_56.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_56.BackgroundTransparency = 0.5
G.TextButton_56.BorderSizePixel = 0
G.TextButton_56.Position = UDim2.new(1, -96, 0.5, -11)
G.TextButton_56.Selectable = false
G.TextButton_56.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_56.ZIndex = 12
G.TextButton_56.AutoButtonColor = false
G.TextButton_56.Text = ""
G.TextButton_56.Parent = G.Frame_134

-- UICorner_142 (UICorner)
G.UICorner_142 = Instance.new("UICorner")
G.UICorner_142.CornerRadius = UDim.new(0, 6)
G.UICorner_142.Parent = G.TextButton_56

-- UIStroke_86 (UIStroke)
G.UIStroke_86 = Instance.new("UIStroke")
G.UIStroke_86.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_86.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_86.Parent = G.TextButton_56

-- TextLabel_62 (TextLabel)
G.TextLabel_62 = Instance.new("TextLabel")
G.TextLabel_62.BackgroundTransparency = 1
G.TextLabel_62.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_62.ZIndex = 20
G.TextLabel_62.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_62.Text = "▼"
G.TextLabel_62.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_62.TextSize = 15
G.TextLabel_62.Parent = G.TextButton_56

-- Frame_138 (Frame)
G.Frame_138 = Instance.new("Frame")
G.Frame_138.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_138.BorderSizePixel = 0
G.Frame_138.ClipsDescendants = true
G.Frame_138.LayoutOrder = 47
G.Frame_138.Size = UDim2.new(1, 0, 0, 40)
G.Frame_138.Visible = false
G.Frame_138.ZIndex = 4
G.Frame_138.Parent = G.Page_Combat

-- UICorner_143 (UICorner)
G.UICorner_143 = Instance.new("UICorner")
G.UICorner_143.CornerRadius = UDim.new(0, 10)
G.UICorner_143.Parent = G.Frame_138

-- UIStroke_87 (UIStroke)
G.UIStroke_87 = Instance.new("UIStroke")
G.UIStroke_87.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_87.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_87.Parent = G.Frame_138

-- TextLabel_63 (TextLabel)
G.TextLabel_63 = Instance.new("TextLabel")
G.TextLabel_63.BackgroundTransparency = 1
G.TextLabel_63.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_63.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_63.ZIndex = 5
G.TextLabel_63.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_63.Text = "Trigger Height"
G.TextLabel_63.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_63.TextSize = 11
G.TextLabel_63.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_63.Parent = G.Frame_138

-- Frame_139 (Frame)
G.Frame_139 = Instance.new("Frame")
G.Frame_139.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_139.BackgroundTransparency = 0.5
G.Frame_139.BorderSizePixel = 0
G.Frame_139.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_139.Size = UDim2.new(0, 70, 0, 1)
G.Frame_139.Visible = false
G.Frame_139.ZIndex = 5
G.Frame_139.Parent = G.Frame_138

-- Frame_140 (Frame)
G.Frame_140 = Instance.new("Frame")
G.Frame_140.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_140.BackgroundTransparency = 0.5
G.Frame_140.BorderSizePixel = 0
G.Frame_140.Position = UDim2.new(1, -54, 0.5, -11)
G.Frame_140.Size = UDim2.new(0, 46, 0, 22)
G.Frame_140.ZIndex = 6
G.Frame_140.Parent = G.Frame_138

-- UICorner_144 (UICorner)
G.UICorner_144 = Instance.new("UICorner")
G.UICorner_144.Parent = G.Frame_140

-- UIStroke_88 (UIStroke)
G.UIStroke_88 = Instance.new("UIStroke")
G.UIStroke_88.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_88.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_88.Transparency = 0.44999998807907104
G.UIStroke_88.Parent = G.Frame_140

-- TextBox_9 (TextBox)
G.TextBox_9 = Instance.new("TextBox")
G.TextBox_9.BackgroundTransparency = 1
G.TextBox_9.Selectable = false
G.TextBox_9.Size = UDim2.new(1, 0, 1, 0)
G.TextBox_9.ZIndex = 7
G.TextBox_9.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextBox_9.Text = "20"
G.TextBox_9.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextBox_9.TextSize = 11
G.TextBox_9.ClearTextOnFocus = false
G.TextBox_9.Parent = G.Frame_140

-- Frame_141 (Frame)
G.Frame_141 = Instance.new("Frame")
G.Frame_141.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_141.BorderSizePixel = 0
G.Frame_141.ClipsDescendants = true
G.Frame_141.LayoutOrder = 62
G.Frame_141.Size = UDim2.new(1, 0, 0, 40)
G.Frame_141.ZIndex = 4
G.Frame_141.Parent = G.Page_Combat

-- UICorner_145 (UICorner)
G.UICorner_145 = Instance.new("UICorner")
G.UICorner_145.CornerRadius = UDim.new(0, 10)
G.UICorner_145.Parent = G.Frame_141

-- UIStroke_89 (UIStroke)
G.UIStroke_89 = Instance.new("UIStroke")
G.UIStroke_89.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_89.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_89.Parent = G.Frame_141

-- TextLabel_64 (TextLabel)
G.TextLabel_64 = Instance.new("TextLabel")
G.TextLabel_64.BackgroundTransparency = 1
G.TextLabel_64.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_64.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_64.ZIndex = 5
G.TextLabel_64.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_64.Text = "Anti Die"
G.TextLabel_64.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_64.TextSize = 11
G.TextLabel_64.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_64.Parent = G.Frame_141

-- Frame_142 (Frame)
G.Frame_142 = Instance.new("Frame")
G.Frame_142.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_142.BackgroundTransparency = 0.5
G.Frame_142.BorderSizePixel = 0
G.Frame_142.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_142.Size = UDim2.new(0, 39, 0, 1)
G.Frame_142.Visible = false
G.Frame_142.ZIndex = 5
G.Frame_142.Parent = G.Frame_141

-- KwAccentBar_18 (Frame)
G.KwAccentBar_18 = Instance.new("Frame")
G.KwAccentBar_18.Name = "KwAccentBar"
G.KwAccentBar_18.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_18.BackgroundTransparency = 1
G.KwAccentBar_18.BorderSizePixel = 0
G.KwAccentBar_18.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_18.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_18.ZIndex = 6
G.KwAccentBar_18.Parent = G.Frame_141

-- UICorner_146 (UICorner)
G.UICorner_146 = Instance.new("UICorner")
G.UICorner_146.CornerRadius = UDim.new(0, 2)
G.UICorner_146.Parent = G.KwAccentBar_18

-- Frame_143 (Frame)
G.Frame_143 = Instance.new("Frame")
G.Frame_143.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_143.BackgroundTransparency = 0.5
G.Frame_143.BorderSizePixel = 0
G.Frame_143.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_143.Size = UDim2.new(0, 44, 0, 22)
G.Frame_143.ZIndex = 6
G.Frame_143.Parent = G.Frame_141

-- UICorner_147 (UICorner)
G.UICorner_147 = Instance.new("UICorner")
G.UICorner_147.CornerRadius = UDim.new(1, 0)
G.UICorner_147.Parent = G.Frame_143

-- UIStroke_90 (UIStroke)
G.UIStroke_90 = Instance.new("UIStroke")
G.UIStroke_90.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_90.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_90.Transparency = 0.30000001192092896
G.UIStroke_90.Parent = G.Frame_143

-- Frame_144 (Frame)
G.Frame_144 = Instance.new("Frame")
G.Frame_144.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_144.BackgroundTransparency = 0.5
G.Frame_144.BorderSizePixel = 0
G.Frame_144.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_144.Size = UDim2.new(0, 14, 0, 14)
G.Frame_144.ZIndex = 7
G.Frame_144.Parent = G.Frame_143

-- UICorner_148 (UICorner)
G.UICorner_148 = Instance.new("UICorner")
G.UICorner_148.CornerRadius = UDim.new(1, 0)
G.UICorner_148.Parent = G.Frame_144

-- TextButton_57 (TextButton)
G.TextButton_57 = Instance.new("TextButton")
G.TextButton_57.BackgroundTransparency = 1
G.TextButton_57.Selectable = false
G.TextButton_57.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_57.ZIndex = 8
G.TextButton_57.Text = ""
G.TextButton_57.Parent = G.Frame_141

-- PressPop_18 (UIScale)
G.PressPop_18 = Instance.new("UIScale")
G.PressPop_18.Name = "PressPop"
G.PressPop_18.Parent = G.Frame_141

-- Frame_145 (Frame)
G.Frame_145 = Instance.new("Frame")
G.Frame_145.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_145.BorderSizePixel = 0
G.Frame_145.ClipsDescendants = true
G.Frame_145.LayoutOrder = 64
G.Frame_145.Size = UDim2.new(1, 0, 0, 40)
G.Frame_145.ZIndex = 4
G.Frame_145.Parent = G.Page_Combat

-- UICorner_149 (UICorner)
G.UICorner_149 = Instance.new("UICorner")
G.UICorner_149.CornerRadius = UDim.new(0, 10)
G.UICorner_149.Parent = G.Frame_145

-- UIStroke_91 (UIStroke)
G.UIStroke_91 = Instance.new("UIStroke")
G.UIStroke_91.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_91.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_91.Parent = G.Frame_145

-- TextLabel_65 (TextLabel)
G.TextLabel_65 = Instance.new("TextLabel")
G.TextLabel_65.BackgroundTransparency = 1
G.TextLabel_65.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_65.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_65.ZIndex = 5
G.TextLabel_65.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_65.Text = "Anti Fling"
G.TextLabel_65.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_65.TextSize = 11
G.TextLabel_65.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_65.Parent = G.Frame_145

-- Frame_146 (Frame)
G.Frame_146 = Instance.new("Frame")
G.Frame_146.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_146.BackgroundTransparency = 0.5
G.Frame_146.BorderSizePixel = 0
G.Frame_146.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_146.Size = UDim2.new(0, 47, 0, 1)
G.Frame_146.Visible = false
G.Frame_146.ZIndex = 5
G.Frame_146.Parent = G.Frame_145

-- KwAccentBar_19 (Frame)
G.KwAccentBar_19 = Instance.new("Frame")
G.KwAccentBar_19.Name = "KwAccentBar"
G.KwAccentBar_19.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_19.BackgroundTransparency = 1
G.KwAccentBar_19.BorderSizePixel = 0
G.KwAccentBar_19.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_19.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_19.ZIndex = 6
G.KwAccentBar_19.Parent = G.Frame_145

-- UICorner_150 (UICorner)
G.UICorner_150 = Instance.new("UICorner")
G.UICorner_150.CornerRadius = UDim.new(0, 2)
G.UICorner_150.Parent = G.KwAccentBar_19

-- Frame_147 (Frame)
G.Frame_147 = Instance.new("Frame")
G.Frame_147.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_147.BackgroundTransparency = 0.5
G.Frame_147.BorderSizePixel = 0
G.Frame_147.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_147.Size = UDim2.new(0, 44, 0, 22)
G.Frame_147.ZIndex = 6
G.Frame_147.Parent = G.Frame_145

-- UICorner_151 (UICorner)
G.UICorner_151 = Instance.new("UICorner")
G.UICorner_151.CornerRadius = UDim.new(1, 0)
G.UICorner_151.Parent = G.Frame_147

-- UIStroke_92 (UIStroke)
G.UIStroke_92 = Instance.new("UIStroke")
G.UIStroke_92.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_92.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_92.Transparency = 0.30000001192092896
G.UIStroke_92.Parent = G.Frame_147

-- Frame_148 (Frame)
G.Frame_148 = Instance.new("Frame")
G.Frame_148.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_148.BackgroundTransparency = 0.5
G.Frame_148.BorderSizePixel = 0
G.Frame_148.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_148.Size = UDim2.new(0, 14, 0, 14)
G.Frame_148.ZIndex = 7
G.Frame_148.Parent = G.Frame_147

-- UICorner_152 (UICorner)
G.UICorner_152 = Instance.new("UICorner")
G.UICorner_152.CornerRadius = UDim.new(1, 0)
G.UICorner_152.Parent = G.Frame_148

-- TextButton_58 (TextButton)
G.TextButton_58 = Instance.new("TextButton")
G.TextButton_58.BackgroundTransparency = 1
G.TextButton_58.Selectable = false
G.TextButton_58.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_58.ZIndex = 8
G.TextButton_58.Text = ""
G.TextButton_58.Parent = G.Frame_145

-- PressPop_19 (UIScale)
G.PressPop_19 = Instance.new("UIScale")
G.PressPop_19.Name = "PressPop"
G.PressPop_19.Parent = G.Frame_145

-- Frame_149 (Frame)
G.Frame_149 = Instance.new("Frame")
G.Frame_149.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_149.BorderSizePixel = 0
G.Frame_149.ClipsDescendants = true
G.Frame_149.LayoutOrder = 66
G.Frame_149.Size = UDim2.new(1, 0, 0, 40)
G.Frame_149.ZIndex = 4
G.Frame_149.Parent = G.Page_Combat

-- UICorner_153 (UICorner)
G.UICorner_153 = Instance.new("UICorner")
G.UICorner_153.CornerRadius = UDim.new(0, 10)
G.UICorner_153.Parent = G.Frame_149

-- UIStroke_93 (UIStroke)
G.UIStroke_93 = Instance.new("UIStroke")
G.UIStroke_93.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_93.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_93.Parent = G.Frame_149

-- TextLabel_66 (TextLabel)
G.TextLabel_66 = Instance.new("TextLabel")
G.TextLabel_66.BackgroundTransparency = 1
G.TextLabel_66.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_66.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_66.ZIndex = 5
G.TextLabel_66.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_66.Text = "Safe Mode"
G.TextLabel_66.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_66.TextSize = 11
G.TextLabel_66.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_66.Parent = G.Frame_149

-- Frame_150 (Frame)
G.Frame_150 = Instance.new("Frame")
G.Frame_150.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_150.BackgroundTransparency = 0.5
G.Frame_150.BorderSizePixel = 0
G.Frame_150.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_150.Size = UDim2.new(0, 50, 0, 1)
G.Frame_150.Visible = false
G.Frame_150.ZIndex = 5
G.Frame_150.Parent = G.Frame_149

-- KwAccentBar_20 (Frame)
G.KwAccentBar_20 = Instance.new("Frame")
G.KwAccentBar_20.Name = "KwAccentBar"
G.KwAccentBar_20.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_20.BackgroundTransparency = 1
G.KwAccentBar_20.BorderSizePixel = 0
G.KwAccentBar_20.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_20.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_20.ZIndex = 6
G.KwAccentBar_20.Parent = G.Frame_149

-- UICorner_154 (UICorner)
G.UICorner_154 = Instance.new("UICorner")
G.UICorner_154.CornerRadius = UDim.new(0, 2)
G.UICorner_154.Parent = G.KwAccentBar_20

-- Frame_151 (Frame)
G.Frame_151 = Instance.new("Frame")
G.Frame_151.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_151.BackgroundTransparency = 0.5
G.Frame_151.BorderSizePixel = 0
G.Frame_151.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_151.Size = UDim2.new(0, 44, 0, 22)
G.Frame_151.ZIndex = 6
G.Frame_151.Parent = G.Frame_149

-- UICorner_155 (UICorner)
G.UICorner_155 = Instance.new("UICorner")
G.UICorner_155.CornerRadius = UDim.new(1, 0)
G.UICorner_155.Parent = G.Frame_151

-- UIStroke_94 (UIStroke)
G.UIStroke_94 = Instance.new("UIStroke")
G.UIStroke_94.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_94.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_94.Transparency = 0.30000001192092896
G.UIStroke_94.Parent = G.Frame_151

-- Frame_152 (Frame)
G.Frame_152 = Instance.new("Frame")
G.Frame_152.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_152.BackgroundTransparency = 0.5
G.Frame_152.BorderSizePixel = 0
G.Frame_152.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_152.Size = UDim2.new(0, 14, 0, 14)
G.Frame_152.ZIndex = 7
G.Frame_152.Parent = G.Frame_151

-- UICorner_156 (UICorner)
G.UICorner_156 = Instance.new("UICorner")
G.UICorner_156.CornerRadius = UDim.new(1, 0)
G.UICorner_156.Parent = G.Frame_152

-- TextButton_59 (TextButton)
G.TextButton_59 = Instance.new("TextButton")
G.TextButton_59.BackgroundTransparency = 1
G.TextButton_59.Selectable = false
G.TextButton_59.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_59.ZIndex = 8
G.TextButton_59.Text = ""
G.TextButton_59.Parent = G.Frame_149

-- PressPop_20 (UIScale)
G.PressPop_20 = Instance.new("UIScale")
G.PressPop_20.Name = "PressPop"
G.PressPop_20.Parent = G.Frame_149

-- Frame_153 (Frame)
G.Frame_153 = Instance.new("Frame")
G.Frame_153.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_153.BorderSizePixel = 0
G.Frame_153.ClipsDescendants = true
G.Frame_153.LayoutOrder = 67
G.Frame_153.Size = UDim2.new(1, 0, 0, 40)
G.Frame_153.ZIndex = 4
G.Frame_153.Parent = G.Page_Combat

-- UICorner_157 (UICorner)
G.UICorner_157 = Instance.new("UICorner")
G.UICorner_157.CornerRadius = UDim.new(0, 10)
G.UICorner_157.Parent = G.Frame_153

-- UIStroke_95 (UIStroke)
G.UIStroke_95 = Instance.new("UIStroke")
G.UIStroke_95.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_95.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_95.Parent = G.Frame_153

-- TextLabel_67 (TextLabel)
G.TextLabel_67 = Instance.new("TextLabel")
G.TextLabel_67.BackgroundTransparency = 1
G.TextLabel_67.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_67.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_67.ZIndex = 5
G.TextLabel_67.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_67.Text = "Kick Warning"
G.TextLabel_67.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_67.TextSize = 11
G.TextLabel_67.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_67.Parent = G.Frame_153

-- Frame_154 (Frame)
G.Frame_154 = Instance.new("Frame")
G.Frame_154.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_154.BackgroundTransparency = 0.5
G.Frame_154.BorderSizePixel = 0
G.Frame_154.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_154.Size = UDim2.new(0, 66, 0, 1)
G.Frame_154.Visible = false
G.Frame_154.ZIndex = 5
G.Frame_154.Parent = G.Frame_153

-- KwAccentBar_21 (Frame)
G.KwAccentBar_21 = Instance.new("Frame")
G.KwAccentBar_21.Name = "KwAccentBar"
G.KwAccentBar_21.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_21.BackgroundTransparency = 1
G.KwAccentBar_21.BorderSizePixel = 0
G.KwAccentBar_21.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_21.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_21.ZIndex = 6
G.KwAccentBar_21.Parent = G.Frame_153

-- UICorner_158 (UICorner)
G.UICorner_158 = Instance.new("UICorner")
G.UICorner_158.CornerRadius = UDim.new(0, 2)
G.UICorner_158.Parent = G.KwAccentBar_21

-- Frame_155 (Frame)
G.Frame_155 = Instance.new("Frame")
G.Frame_155.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_155.BackgroundTransparency = 0.5
G.Frame_155.BorderSizePixel = 0
G.Frame_155.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_155.Size = UDim2.new(0, 44, 0, 22)
G.Frame_155.ZIndex = 6
G.Frame_155.Parent = G.Frame_153

-- UICorner_159 (UICorner)
G.UICorner_159 = Instance.new("UICorner")
G.UICorner_159.CornerRadius = UDim.new(1, 0)
G.UICorner_159.Parent = G.Frame_155

-- UIStroke_96 (UIStroke)
G.UIStroke_96 = Instance.new("UIStroke")
G.UIStroke_96.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_96.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_96.Transparency = 0.30000001192092896
G.UIStroke_96.Parent = G.Frame_155

-- Frame_156 (Frame)
G.Frame_156 = Instance.new("Frame")
G.Frame_156.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_156.BackgroundTransparency = 0.5
G.Frame_156.BorderSizePixel = 0
G.Frame_156.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_156.Size = UDim2.new(0, 14, 0, 14)
G.Frame_156.ZIndex = 7
G.Frame_156.Parent = G.Frame_155

-- UICorner_160 (UICorner)
G.UICorner_160 = Instance.new("UICorner")
G.UICorner_160.CornerRadius = UDim.new(1, 0)
G.UICorner_160.Parent = G.Frame_156

-- TextButton_60 (TextButton)
G.TextButton_60 = Instance.new("TextButton")
G.TextButton_60.BackgroundTransparency = 1
G.TextButton_60.Selectable = false
G.TextButton_60.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_60.ZIndex = 8
G.TextButton_60.Text = ""
G.TextButton_60.Parent = G.Frame_153

-- PressPop_21 (UIScale)
G.PressPop_21 = Instance.new("UIScale")
G.PressPop_21.Name = "PressPop"
G.PressPop_21.Parent = G.Frame_153

-- Page_Visual (Frame)
G.Page_Visual = Instance.new("Frame")
G.Page_Visual.Name = "Page_Visual"
G.Page_Visual.AutomaticSize = Enum.AutomaticSize.Y
G.Page_Visual.BackgroundTransparency = 1
G.Page_Visual.BorderSizePixel = 0
G.Page_Visual.LayoutOrder = 3001
G.Page_Visual.Size = UDim2.new(1, 0, 0, 0)
G.Page_Visual.Visible = false
G.Page_Visual.ZIndex = 3
G.Page_Visual.Parent = G.ScrollingFrame

-- UIListLayout_6 (UIListLayout)
G.UIListLayout_6 = Instance.new("UIListLayout")
G.UIListLayout_6.Padding = UDim.new(0, 10)
G.UIListLayout_6.SortOrder = Enum.SortOrder.LayoutOrder
G.UIListLayout_6.Parent = G.Page_Visual

-- UIPadding_6 (UIPadding)
G.UIPadding_6 = Instance.new("UIPadding")
G.UIPadding_6.PaddingLeft = UDim.new(0, 12)
G.UIPadding_6.PaddingRight = UDim.new(0, 12)
G.UIPadding_6.PaddingTop = UDim.new(0, 10)
G.UIPadding_6.Parent = G.Page_Visual

-- Frame_157 (Frame)
G.Frame_157 = Instance.new("Frame")
G.Frame_157.BackgroundTransparency = 1
G.Frame_157.BorderSizePixel = 0
G.Frame_157.LayoutOrder = 1
G.Frame_157.Size = UDim2.new(1, 0, 0, 42)
G.Frame_157.Parent = G.Page_Visual

-- TextLabel_68 (TextLabel)
G.TextLabel_68 = Instance.new("TextLabel")
G.TextLabel_68.BackgroundTransparency = 1
G.TextLabel_68.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_68.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_68.ZIndex = 4
G.TextLabel_68.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_68.Text = "SKY THEME"
G.TextLabel_68.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_68.TextSize = 12
G.TextLabel_68.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_68.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_68.Parent = G.Frame_157

-- Frame_158 (Frame)
G.Frame_158 = Instance.new("Frame")
G.Frame_158.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_158.BackgroundTransparency = 0.85000002384185791
G.Frame_158.BorderSizePixel = 0
G.Frame_158.Position = UDim2.new(0, 0, 0, 38)
G.Frame_158.Size = UDim2.new(1, 0, 0, 1)
G.Frame_158.ZIndex = 3
G.Frame_158.Parent = G.Frame_157

-- Frame_159 (Frame)
G.Frame_159 = Instance.new("Frame")
G.Frame_159.BackgroundTransparency = 1
G.Frame_159.BorderSizePixel = 0
G.Frame_159.LayoutOrder = 20
G.Frame_159.Size = UDim2.new(1, 0, 0, 42)
G.Frame_159.Parent = G.Page_Visual

-- TextLabel_69 (TextLabel)
G.TextLabel_69 = Instance.new("TextLabel")
G.TextLabel_69.BackgroundTransparency = 1
G.TextLabel_69.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_69.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_69.ZIndex = 4
G.TextLabel_69.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_69.Text = "VISUAL"
G.TextLabel_69.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_69.TextSize = 12
G.TextLabel_69.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_69.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_69.Parent = G.Frame_159

-- Frame_160 (Frame)
G.Frame_160 = Instance.new("Frame")
G.Frame_160.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_160.BackgroundTransparency = 0.85000002384185791
G.Frame_160.BorderSizePixel = 0
G.Frame_160.Position = UDim2.new(0, 0, 0, 38)
G.Frame_160.Size = UDim2.new(1, 0, 0, 1)
G.Frame_160.ZIndex = 3
G.Frame_160.Parent = G.Frame_159

-- Frame_161 (Frame)
G.Frame_161 = Instance.new("Frame")
G.Frame_161.BackgroundTransparency = 1
G.Frame_161.BorderSizePixel = 0
G.Frame_161.LayoutOrder = 40
G.Frame_161.Size = UDim2.new(1, 0, 0, 42)
G.Frame_161.Parent = G.Page_Visual

-- TextLabel_70 (TextLabel)
G.TextLabel_70 = Instance.new("TextLabel")
G.TextLabel_70.BackgroundTransparency = 1
G.TextLabel_70.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_70.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_70.ZIndex = 4
G.TextLabel_70.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_70.Text = "PERFORMANCE CONFIGURATION"
G.TextLabel_70.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_70.TextSize = 12
G.TextLabel_70.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_70.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_70.Parent = G.Frame_161

-- Frame_162 (Frame)
G.Frame_162 = Instance.new("Frame")
G.Frame_162.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_162.BackgroundTransparency = 0.85000002384185791
G.Frame_162.BorderSizePixel = 0
G.Frame_162.Position = UDim2.new(0, 0, 0, 38)
G.Frame_162.Size = UDim2.new(1, 0, 0, 1)
G.Frame_162.ZIndex = 3
G.Frame_162.Parent = G.Frame_161

-- Frame_163 (Frame)
G.Frame_163 = Instance.new("Frame")
G.Frame_163.BackgroundTransparency = 1
G.Frame_163.BorderSizePixel = 0
G.Frame_163.LayoutOrder = -2
G.Frame_163.Size = UDim2.new(1, 0, 0, 42)
G.Frame_163.Parent = G.Page_Visual

-- TextLabel_71 (TextLabel)
G.TextLabel_71 = Instance.new("TextLabel")
G.TextLabel_71.BackgroundTransparency = 1
G.TextLabel_71.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_71.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_71.ZIndex = 4
G.TextLabel_71.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_71.Text = "ORVYN THEME"
G.TextLabel_71.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_71.TextSize = 12
G.TextLabel_71.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_71.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_71.Parent = G.Frame_163

-- Frame_164 (Frame)
G.Frame_164 = Instance.new("Frame")
G.Frame_164.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_164.BackgroundTransparency = 0.85000002384185791
G.Frame_164.BorderSizePixel = 0
G.Frame_164.Position = UDim2.new(0, 0, 0, 38)
G.Frame_164.Size = UDim2.new(1, 0, 0, 1)
G.Frame_164.ZIndex = 3
G.Frame_164.Parent = G.Frame_163

-- Frame_165 (Frame)
G.Frame_165 = Instance.new("Frame")
G.Frame_165.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_165.BorderSizePixel = 0
G.Frame_165.LayoutOrder = -1
G.Frame_165.Size = UDim2.new(1, 0, 0, 62)
G.Frame_165.ZIndex = 4
G.Frame_165.Parent = G.Page_Visual

-- UICorner_161 (UICorner)
G.UICorner_161 = Instance.new("UICorner")
G.UICorner_161.CornerRadius = UDim.new(0, 12)
G.UICorner_161.Parent = G.Frame_165

-- UIStroke_97 (UIStroke)
G.UIStroke_97 = Instance.new("UIStroke")
G.UIStroke_97.Color = Color3.fromRGB(35, 35, 45)
G.UIStroke_97.Transparency = 0.40000000596046448
G.UIStroke_97.Parent = G.Frame_165

-- TextLabel_72 (TextLabel)
G.TextLabel_72 = Instance.new("TextLabel")
G.TextLabel_72.BackgroundTransparency = 1
G.TextLabel_72.Position = UDim2.new(0, 12, 0, 8)
G.TextLabel_72.Size = UDim2.new(0.69999998807907104, 0, 0, 16)
G.TextLabel_72.ZIndex = 5
G.TextLabel_72.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_72.Text = "Orvyn Theme"
G.TextLabel_72.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_72.TextSize = 11
G.TextLabel_72.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_72.Parent = G.Frame_165

-- Frame_166 (Frame)
G.Frame_166 = Instance.new("Frame")
G.Frame_166.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_166.BackgroundTransparency = 0.5
G.Frame_166.BorderSizePixel = 0
G.Frame_166.Position = UDim2.new(0, 12, 0, 26)
G.Frame_166.Size = UDim2.new(0, 64, 0, 1)
G.Frame_166.Visible = false
G.Frame_166.ZIndex = 5
G.Frame_166.Parent = G.Frame_165

-- TextLabel_73 (TextLabel)
G.TextLabel_73 = Instance.new("TextLabel")
G.TextLabel_73.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextLabel_73.BorderSizePixel = 0
G.TextLabel_73.Position = UDim2.new(0, 54, 1, -34)
G.TextLabel_73.Size = UDim2.new(1, -108, 0, 26)
G.TextLabel_73.ZIndex = 6
G.TextLabel_73.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_73.Text = "BLUE"
G.TextLabel_73.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_73.TextSize = 11
G.TextLabel_73.Parent = G.Frame_165

-- UICorner_162 (UICorner)
G.UICorner_162 = Instance.new("UICorner")
G.UICorner_162.CornerRadius = UDim.new(0, 6)
G.UICorner_162.Parent = G.TextLabel_73

-- UIStroke_98 (UIStroke)
G.UIStroke_98 = Instance.new("UIStroke")
G.UIStroke_98.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_98.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_98.Parent = G.TextLabel_73

-- TextButton_61 (TextButton)
G.TextButton_61 = Instance.new("TextButton")
G.TextButton_61.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_61.BackgroundTransparency = 0.5
G.TextButton_61.BorderSizePixel = 0
G.TextButton_61.Position = UDim2.new(0, 12, 1, -34)
G.TextButton_61.Selectable = false
G.TextButton_61.Size = UDim2.new(0, 34, 0, 26)
G.TextButton_61.ZIndex = 7
G.TextButton_61.AutoButtonColor = false
G.TextButton_61.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_61.Text = "<"
G.TextButton_61.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_61.TextSize = 11
G.TextButton_61.Parent = G.Frame_165

-- UICorner_163 (UICorner)
G.UICorner_163 = Instance.new("UICorner")
G.UICorner_163.CornerRadius = UDim.new(0, 6)
G.UICorner_163.Parent = G.TextButton_61

-- UIStroke_99 (UIStroke)
G.UIStroke_99 = Instance.new("UIStroke")
G.UIStroke_99.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_99.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_99.Parent = G.TextButton_61

-- TextButton_62 (TextButton)
G.TextButton_62 = Instance.new("TextButton")
G.TextButton_62.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_62.BackgroundTransparency = 0.5
G.TextButton_62.BorderSizePixel = 0
G.TextButton_62.Position = UDim2.new(1, -46, 1, -34)
G.TextButton_62.Selectable = false
G.TextButton_62.Size = UDim2.new(0, 34, 0, 26)
G.TextButton_62.ZIndex = 7
G.TextButton_62.AutoButtonColor = false
G.TextButton_62.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_62.Text = ">"
G.TextButton_62.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_62.TextSize = 11
G.TextButton_62.Parent = G.Frame_165

-- UICorner_164 (UICorner)
G.UICorner_164 = Instance.new("UICorner")
G.UICorner_164.CornerRadius = UDim.new(0, 6)
G.UICorner_164.Parent = G.TextButton_62

-- UIStroke_100 (UIStroke)
G.UIStroke_100 = Instance.new("UIStroke")
G.UIStroke_100.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_100.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_100.Parent = G.TextButton_62

-- Frame_167 (Frame)
G.Frame_167 = Instance.new("Frame")
G.Frame_167.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_167.BorderSizePixel = 0
G.Frame_167.LayoutOrder = 2
G.Frame_167.Size = UDim2.new(1, 0, 0, 62)
G.Frame_167.ZIndex = 4
G.Frame_167.Parent = G.Page_Visual

-- UICorner_165 (UICorner)
G.UICorner_165 = Instance.new("UICorner")
G.UICorner_165.CornerRadius = UDim.new(0, 12)
G.UICorner_165.Parent = G.Frame_167

-- UIStroke_101 (UIStroke)
G.UIStroke_101 = Instance.new("UIStroke")
G.UIStroke_101.Color = Color3.fromRGB(35, 35, 45)
G.UIStroke_101.Transparency = 0.40000000596046448
G.UIStroke_101.Parent = G.Frame_167

-- TextLabel_74 (TextLabel)
G.TextLabel_74 = Instance.new("TextLabel")
G.TextLabel_74.BackgroundTransparency = 1
G.TextLabel_74.Position = UDim2.new(0, 12, 0, 8)
G.TextLabel_74.Size = UDim2.new(0.69999998807907104, 0, 0, 16)
G.TextLabel_74.ZIndex = 5
G.TextLabel_74.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_74.Text = "Custom Sky"
G.TextLabel_74.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_74.TextSize = 11
G.TextLabel_74.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_74.Parent = G.Frame_167

-- Frame_168 (Frame)
G.Frame_168 = Instance.new("Frame")
G.Frame_168.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_168.BackgroundTransparency = 0.5
G.Frame_168.BorderSizePixel = 0
G.Frame_168.Position = UDim2.new(0, 12, 0, 26)
G.Frame_168.Size = UDim2.new(0, 57, 0, 1)
G.Frame_168.Visible = false
G.Frame_168.ZIndex = 5
G.Frame_168.Parent = G.Frame_167

-- TextLabel_75 (TextLabel)
G.TextLabel_75 = Instance.new("TextLabel")
G.TextLabel_75.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextLabel_75.BorderSizePixel = 0
G.TextLabel_75.Position = UDim2.new(0, 54, 1, -34)
G.TextLabel_75.Size = UDim2.new(1, -108, 0, 26)
G.TextLabel_75.ZIndex = 6
G.TextLabel_75.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_75.Text = "NEON CITY"
G.TextLabel_75.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_75.TextSize = 11
G.TextLabel_75.Parent = G.Frame_167

-- UICorner_166 (UICorner)
G.UICorner_166 = Instance.new("UICorner")
G.UICorner_166.CornerRadius = UDim.new(0, 6)
G.UICorner_166.Parent = G.TextLabel_75

-- UIStroke_102 (UIStroke)
G.UIStroke_102 = Instance.new("UIStroke")
G.UIStroke_102.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_102.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_102.Parent = G.TextLabel_75

-- TextButton_63 (TextButton)
G.TextButton_63 = Instance.new("TextButton")
G.TextButton_63.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_63.BackgroundTransparency = 0.5
G.TextButton_63.BorderSizePixel = 0
G.TextButton_63.Position = UDim2.new(0, 12, 1, -34)
G.TextButton_63.Selectable = false
G.TextButton_63.Size = UDim2.new(0, 34, 0, 26)
G.TextButton_63.ZIndex = 7
G.TextButton_63.AutoButtonColor = false
G.TextButton_63.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_63.Text = "<"
G.TextButton_63.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_63.TextSize = 11
G.TextButton_63.Parent = G.Frame_167

-- UICorner_167 (UICorner)
G.UICorner_167 = Instance.new("UICorner")
G.UICorner_167.CornerRadius = UDim.new(0, 6)
G.UICorner_167.Parent = G.TextButton_63

-- UIStroke_103 (UIStroke)
G.UIStroke_103 = Instance.new("UIStroke")
G.UIStroke_103.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_103.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_103.Parent = G.TextButton_63

-- TextButton_64 (TextButton)
G.TextButton_64 = Instance.new("TextButton")
G.TextButton_64.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_64.BackgroundTransparency = 0.5
G.TextButton_64.BorderSizePixel = 0
G.TextButton_64.Position = UDim2.new(1, -46, 1, -34)
G.TextButton_64.Selectable = false
G.TextButton_64.Size = UDim2.new(0, 34, 0, 26)
G.TextButton_64.ZIndex = 7
G.TextButton_64.AutoButtonColor = false
G.TextButton_64.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_64.Text = ">"
G.TextButton_64.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_64.TextSize = 11
G.TextButton_64.Parent = G.Frame_167

-- UICorner_168 (UICorner)
G.UICorner_168 = Instance.new("UICorner")
G.UICorner_168.CornerRadius = UDim.new(0, 6)
G.UICorner_168.Parent = G.TextButton_64

-- UIStroke_104 (UIStroke)
G.UIStroke_104 = Instance.new("UIStroke")
G.UIStroke_104.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_104.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_104.Parent = G.TextButton_64

-- Frame_169 (Frame)
G.Frame_169 = Instance.new("Frame")
G.Frame_169.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_169.BorderSizePixel = 0
G.Frame_169.LayoutOrder = 22
G.Frame_169.Size = UDim2.new(1, 0, 0, 38)
G.Frame_169.ZIndex = 4
G.Frame_169.Parent = G.Page_Visual

-- UICorner_169 (UICorner)
G.UICorner_169 = Instance.new("UICorner")
G.UICorner_169.CornerRadius = UDim.new(0, 12)
G.UICorner_169.Parent = G.Frame_169

-- UIStroke_105 (UIStroke)
G.UIStroke_105 = Instance.new("UIStroke")
G.UIStroke_105.Color = Color3.fromRGB(35, 35, 45)
G.UIStroke_105.Transparency = 0.40000000596046448
G.UIStroke_105.Parent = G.Frame_169

-- TextLabel_76 (TextLabel)
G.TextLabel_76 = Instance.new("TextLabel")
G.TextLabel_76.BackgroundTransparency = 1
G.TextLabel_76.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_76.Size = UDim2.new(0, 70, 0, 16)
G.TextLabel_76.ZIndex = 5
G.TextLabel_76.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_76.Text = "Display"
G.TextLabel_76.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_76.TextSize = 11
G.TextLabel_76.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_76.Parent = G.Frame_169

-- Frame_170 (Frame)
G.Frame_170 = Instance.new("Frame")
G.Frame_170.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_170.BackgroundTransparency = 0.5
G.Frame_170.BorderSizePixel = 0
G.Frame_170.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_170.Size = UDim2.new(0, 36, 0, 1)
G.Frame_170.Visible = false
G.Frame_170.ZIndex = 5
G.Frame_170.Parent = G.Frame_169

-- TextButton_65 (TextButton)
G.TextButton_65 = Instance.new("TextButton")
G.TextButton_65.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.TextButton_65.BackgroundTransparency = 0.10000000149011612
G.TextButton_65.BorderSizePixel = 0
G.TextButton_65.Position = UDim2.new(1, -186, 0.5, -12)
G.TextButton_65.Selectable = false
G.TextButton_65.Size = UDim2.new(0, 56, 0, 24)
G.TextButton_65.ZIndex = 5
G.TextButton_65.AutoButtonColor = false
G.TextButton_65.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_65.Text = "Default"
G.TextButton_65.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_65.TextSize = 10
G.TextButton_65:SetAttribute("NoOpacityScale", true)
G.TextButton_65.Parent = G.Frame_169

-- UICorner_170 (UICorner)
G.UICorner_170 = Instance.new("UICorner")
G.UICorner_170.Parent = G.TextButton_65

-- TextButton_66 (TextButton)
G.TextButton_66 = Instance.new("TextButton")
G.TextButton_66.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_66.BorderSizePixel = 0
G.TextButton_66.Position = UDim2.new(1, -126, 0.5, -12)
G.TextButton_66.Selectable = false
G.TextButton_66.Size = UDim2.new(0, 56, 0, 24)
G.TextButton_66.ZIndex = 5
G.TextButton_66.AutoButtonColor = false
G.TextButton_66.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_66.Text = "FOV"
G.TextButton_66.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_66.TextSize = 10
G.TextButton_66:SetAttribute("NoOpacityScale", true)
G.TextButton_66.Parent = G.Frame_169

-- UICorner_171 (UICorner)
G.UICorner_171 = Instance.new("UICorner")
G.UICorner_171.Parent = G.TextButton_66

-- TextButton_67 (TextButton)
G.TextButton_67 = Instance.new("TextButton")
G.TextButton_67.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_67.BorderSizePixel = 0
G.TextButton_67.Position = UDim2.new(1, -66, 0.5, -12)
G.TextButton_67.Selectable = false
G.TextButton_67.Size = UDim2.new(0, 56, 0, 24)
G.TextButton_67.ZIndex = 5
G.TextButton_67.AutoButtonColor = false
G.TextButton_67.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_67.Text = "Stretch"
G.TextButton_67.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_67.TextSize = 10
G.TextButton_67:SetAttribute("NoOpacityScale", true)
G.TextButton_67.Parent = G.Frame_169

-- UICorner_172 (UICorner)
G.UICorner_172 = Instance.new("UICorner")
G.UICorner_172.Parent = G.TextButton_67

-- Frame_171 (Frame)
G.Frame_171 = Instance.new("Frame")
G.Frame_171.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_171.BorderSizePixel = 0
G.Frame_171.LayoutOrder = 23
G.Frame_171.Size = UDim2.new(1, 0, 0, 34)
G.Frame_171.Visible = false
G.Frame_171.ZIndex = 4
G.Frame_171.Parent = G.Page_Visual

-- UICorner_173 (UICorner)
G.UICorner_173 = Instance.new("UICorner")
G.UICorner_173.CornerRadius = UDim.new(0, 12)
G.UICorner_173.Parent = G.Frame_171

-- UIStroke_106 (UIStroke)
G.UIStroke_106 = Instance.new("UIStroke")
G.UIStroke_106.Color = Color3.fromRGB(35, 35, 45)
G.UIStroke_106.Transparency = 0.40000000596046448
G.UIStroke_106.Parent = G.Frame_171

-- TextLabel_77 (TextLabel)
G.TextLabel_77 = Instance.new("TextLabel")
G.TextLabel_77.BackgroundTransparency = 1
G.TextLabel_77.Position = UDim2.new(0, 12, 0, 0)
G.TextLabel_77.Size = UDim2.new(0.5, 0, 1, 0)
G.TextLabel_77.ZIndex = 5
G.TextLabel_77.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_77.Text = "Normal FOV"
G.TextLabel_77.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_77.TextSize = 11
G.TextLabel_77.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_77.Parent = G.Frame_171

-- Frame_172 (Frame)
G.Frame_172 = Instance.new("Frame")
G.Frame_172.BackgroundTransparency = 1
G.Frame_172.Position = UDim2.new(1, -130, 0.5, -14)
G.Frame_172.Size = UDim2.new(0, 118, 0, 28)
G.Frame_172.ZIndex = 5
G.Frame_172.Parent = G.Frame_171

-- Frame_173 (Frame)
G.Frame_173 = Instance.new("Frame")
G.Frame_173.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_173.BackgroundTransparency = 0.5
G.Frame_173.BorderSizePixel = 0
G.Frame_173.Position = UDim2.new(0, 34, 0, 0)
G.Frame_173.Size = UDim2.new(0, 50, 0, 28)
G.Frame_173.ZIndex = 6
G.Frame_173.Parent = G.Frame_172

-- UICorner_174 (UICorner)
G.UICorner_174 = Instance.new("UICorner")
G.UICorner_174.Parent = G.Frame_173

-- UIStroke_107 (UIStroke)
G.UIStroke_107 = Instance.new("UIStroke")
G.UIStroke_107.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_107.Parent = G.Frame_173

-- TextLabel_78 (TextLabel)
G.TextLabel_78 = Instance.new("TextLabel")
G.TextLabel_78.BackgroundTransparency = 1
G.TextLabel_78.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_78.ZIndex = 7
G.TextLabel_78.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_78.Text = "120"
G.TextLabel_78.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_78.TextSize = 11
G.TextLabel_78.Parent = G.Frame_173

-- TextButton_68 (TextButton)
G.TextButton_68 = Instance.new("TextButton")
G.TextButton_68.BackgroundColor3 = Color3.fromRGB(19, 25, 39)
G.TextButton_68.BackgroundTransparency = 0.5
G.TextButton_68.BorderSizePixel = 0
G.TextButton_68.Selectable = false
G.TextButton_68.Size = UDim2.new(0, 28, 0, 28)
G.TextButton_68.ZIndex = 6
G.TextButton_68.AutoButtonColor = false
G.TextButton_68.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_68.Text = "-"
G.TextButton_68.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_68.TextSize = 14
G.TextButton_68.Parent = G.Frame_172

-- UICorner_175 (UICorner)
G.UICorner_175 = Instance.new("UICorner")
G.UICorner_175.Parent = G.TextButton_68

-- UIStroke_108 (UIStroke)
G.UIStroke_108 = Instance.new("UIStroke")
G.UIStroke_108.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_108.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_108.Parent = G.TextButton_68

-- TextButton_69 (TextButton)
G.TextButton_69 = Instance.new("TextButton")
G.TextButton_69.BackgroundColor3 = Color3.fromRGB(19, 25, 39)
G.TextButton_69.BackgroundTransparency = 0.5
G.TextButton_69.BorderSizePixel = 0
G.TextButton_69.Position = UDim2.new(0, 90, 0, 0)
G.TextButton_69.Selectable = false
G.TextButton_69.Size = UDim2.new(0, 28, 0, 28)
G.TextButton_69.ZIndex = 6
G.TextButton_69.AutoButtonColor = false
G.TextButton_69.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_69.Text = "+"
G.TextButton_69.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_69.TextSize = 14
G.TextButton_69.Parent = G.Frame_172

-- UICorner_176 (UICorner)
G.UICorner_176 = Instance.new("UICorner")
G.UICorner_176.Parent = G.TextButton_69

-- UIStroke_109 (UIStroke)
G.UIStroke_109 = Instance.new("UIStroke")
G.UIStroke_109.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_109.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_109.Parent = G.TextButton_69

-- Frame_174 (Frame)
G.Frame_174 = Instance.new("Frame")
G.Frame_174.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_174.BorderSizePixel = 0
G.Frame_174.LayoutOrder = 24
G.Frame_174.Size = UDim2.new(1, 0, 0, 58)
G.Frame_174.Visible = false
G.Frame_174.ZIndex = 4
G.Frame_174.Parent = G.Page_Visual

-- UICorner_177 (UICorner)
G.UICorner_177 = Instance.new("UICorner")
G.UICorner_177.CornerRadius = UDim.new(0, 12)
G.UICorner_177.Parent = G.Frame_174

-- UIStroke_110 (UIStroke)
G.UIStroke_110 = Instance.new("UIStroke")
G.UIStroke_110.Color = Color3.fromRGB(35, 35, 45)
G.UIStroke_110.Transparency = 0.40000000596046448
G.UIStroke_110.Parent = G.Frame_174

-- TextLabel_79 (TextLabel)
G.TextLabel_79 = Instance.new("TextLabel")
G.TextLabel_79.BackgroundTransparency = 1
G.TextLabel_79.Position = UDim2.new(0, 12, 0, 11)
G.TextLabel_79.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_79.ZIndex = 5
G.TextLabel_79.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_79.Text = "Stretch Rez"
G.TextLabel_79.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_79.TextSize = 11
G.TextLabel_79.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_79.Parent = G.Frame_174

-- Frame_175 (Frame)
G.Frame_175 = Instance.new("Frame")
G.Frame_175.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_175.BackgroundTransparency = 0.5
G.Frame_175.BorderSizePixel = 0
G.Frame_175.Position = UDim2.new(0, 12, 0, 27)
G.Frame_175.Size = UDim2.new(0, 55, 0, 1)
G.Frame_175.Visible = false
G.Frame_175.ZIndex = 5
G.Frame_175.Parent = G.Frame_174

-- Frame_176 (Frame)
G.Frame_176 = Instance.new("Frame")
G.Frame_176.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_176.BackgroundTransparency = 0.5
G.Frame_176.BorderSizePixel = 0
G.Frame_176.Position = UDim2.new(1, -64, 0, 9)
G.Frame_176.Size = UDim2.new(0, 52, 0, 24)
G.Frame_176.ZIndex = 5
G.Frame_176.Parent = G.Frame_174

-- UICorner_178 (UICorner)
G.UICorner_178 = Instance.new("UICorner")
G.UICorner_178.Parent = G.Frame_176

-- UIStroke_111 (UIStroke)
G.UIStroke_111 = Instance.new("UIStroke")
G.UIStroke_111.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_111.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_111.Transparency = 0.44999998807907104
G.UIStroke_111.Parent = G.Frame_176

-- TextLabel_80 (TextLabel)
G.TextLabel_80 = Instance.new("TextLabel")
G.TextLabel_80.BackgroundTransparency = 1
G.TextLabel_80.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_80.ZIndex = 6
G.TextLabel_80.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_80.Text = "0.70"
G.TextLabel_80.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_80.TextSize = 11
G.TextLabel_80.Parent = G.Frame_176

-- Frame_177 (Frame)
G.Frame_177 = Instance.new("Frame")
G.Frame_177.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_177.BackgroundTransparency = 0.5
G.Frame_177.BorderSizePixel = 0
G.Frame_177.Position = UDim2.new(0, 12, 1, -18)
G.Frame_177.Size = UDim2.new(1, -24, 0, 6)
G.Frame_177.ZIndex = 5
G.Frame_177.Parent = G.Frame_174

-- UICorner_179 (UICorner)
G.UICorner_179 = Instance.new("UICorner")
G.UICorner_179.CornerRadius = UDim.new(1, 0)
G.UICorner_179.Parent = G.Frame_177

-- UIStroke_112 (UIStroke)
G.UIStroke_112 = Instance.new("UIStroke")
G.UIStroke_112.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_112.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_112.Transparency = 0.75
G.UIStroke_112.Parent = G.Frame_177

-- Frame_178 (Frame)
G.Frame_178 = Instance.new("Frame")
G.Frame_178.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_178.BackgroundTransparency = 0.5
G.Frame_178.BorderSizePixel = 0
G.Frame_178.Size = UDim2.new(0.57142859697341919, 0, 1, 0)
G.Frame_178.ZIndex = 6
G.Frame_178.Parent = G.Frame_177

-- UICorner_180 (UICorner)
G.UICorner_180 = Instance.new("UICorner")
G.UICorner_180.CornerRadius = UDim.new(1, 0)
G.UICorner_180.Parent = G.Frame_178

-- SliderKnob (Frame)
G.SliderKnob = Instance.new("Frame")
G.SliderKnob.Name = "SliderKnob"
G.SliderKnob.AnchorPoint = Vector2.new(0.5, 0.5)
G.SliderKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.SliderKnob.BorderSizePixel = 0
G.SliderKnob.Position = UDim2.new(0.57142859697341919, 0, 0.5, 0)
G.SliderKnob.Size = UDim2.new(0, 16, 0, 16)
G.SliderKnob.ZIndex = 8
G.SliderKnob.Parent = G.Frame_177

-- UICorner_181 (UICorner)
G.UICorner_181 = Instance.new("UICorner")
G.UICorner_181.CornerRadius = UDim.new(1, 0)
G.UICorner_181.Parent = G.SliderKnob

-- UIStroke_113 (UIStroke)
G.UIStroke_113 = Instance.new("UIStroke")
G.UIStroke_113.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_113.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_113.Thickness = 1.5
G.UIStroke_113.Transparency = 0.20000000298023224
G.UIStroke_113.Parent = G.SliderKnob

-- TextButton_70 (TextButton)
G.TextButton_70 = Instance.new("TextButton")
G.TextButton_70.BackgroundTransparency = 1
G.TextButton_70.Position = UDim2.new(0, 12, 1, -28)
G.TextButton_70.Selectable = false
G.TextButton_70.Size = UDim2.new(1, -24, 0, 26)
G.TextButton_70.ZIndex = 9
G.TextButton_70.AutoButtonColor = false
G.TextButton_70.Text = ""
G.TextButton_70.Parent = G.Frame_174

-- Frame_179 (Frame)
G.Frame_179 = Instance.new("Frame")
G.Frame_179.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_179.BorderSizePixel = 0
G.Frame_179.ClipsDescendants = true
G.Frame_179.LayoutOrder = 26
G.Frame_179.Size = UDim2.new(1, 0, 0, 40)
G.Frame_179.ZIndex = 4
G.Frame_179.Parent = G.Page_Visual

-- UICorner_182 (UICorner)
G.UICorner_182 = Instance.new("UICorner")
G.UICorner_182.CornerRadius = UDim.new(0, 10)
G.UICorner_182.Parent = G.Frame_179

-- UIStroke_114 (UIStroke)
G.UIStroke_114 = Instance.new("UIStroke")
G.UIStroke_114.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_114.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_114.Parent = G.Frame_179

-- TextLabel_81 (TextLabel)
G.TextLabel_81 = Instance.new("TextLabel")
G.TextLabel_81.BackgroundTransparency = 1
G.TextLabel_81.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_81.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_81.ZIndex = 5
G.TextLabel_81.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_81.Text = "No Cam Collision"
G.TextLabel_81.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_81.TextSize = 11
G.TextLabel_81.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_81.Parent = G.Frame_179

-- Frame_180 (Frame)
G.Frame_180 = Instance.new("Frame")
G.Frame_180.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_180.BackgroundTransparency = 0.5
G.Frame_180.BorderSizePixel = 0
G.Frame_180.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_180.Size = UDim2.new(0, 82, 0, 1)
G.Frame_180.Visible = false
G.Frame_180.ZIndex = 5
G.Frame_180.Parent = G.Frame_179

-- KwAccentBar_22 (Frame)
G.KwAccentBar_22 = Instance.new("Frame")
G.KwAccentBar_22.Name = "KwAccentBar"
G.KwAccentBar_22.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_22.BackgroundTransparency = 1
G.KwAccentBar_22.BorderSizePixel = 0
G.KwAccentBar_22.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_22.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_22.ZIndex = 6
G.KwAccentBar_22.Parent = G.Frame_179

-- UICorner_183 (UICorner)
G.UICorner_183 = Instance.new("UICorner")
G.UICorner_183.CornerRadius = UDim.new(0, 2)
G.UICorner_183.Parent = G.KwAccentBar_22

-- Frame_181 (Frame)
G.Frame_181 = Instance.new("Frame")
G.Frame_181.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_181.BackgroundTransparency = 0.5
G.Frame_181.BorderSizePixel = 0
G.Frame_181.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_181.Size = UDim2.new(0, 44, 0, 22)
G.Frame_181.ZIndex = 6
G.Frame_181.Parent = G.Frame_179

-- UICorner_184 (UICorner)
G.UICorner_184 = Instance.new("UICorner")
G.UICorner_184.CornerRadius = UDim.new(1, 0)
G.UICorner_184.Parent = G.Frame_181

-- UIStroke_115 (UIStroke)
G.UIStroke_115 = Instance.new("UIStroke")
G.UIStroke_115.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_115.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_115.Transparency = 0.30000001192092896
G.UIStroke_115.Parent = G.Frame_181

-- Frame_182 (Frame)
G.Frame_182 = Instance.new("Frame")
G.Frame_182.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_182.BackgroundTransparency = 0.5
G.Frame_182.BorderSizePixel = 0
G.Frame_182.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_182.Size = UDim2.new(0, 14, 0, 14)
G.Frame_182.ZIndex = 7
G.Frame_182.Parent = G.Frame_181

-- UICorner_185 (UICorner)
G.UICorner_185 = Instance.new("UICorner")
G.UICorner_185.CornerRadius = UDim.new(1, 0)
G.UICorner_185.Parent = G.Frame_182

-- TextButton_71 (TextButton)
G.TextButton_71 = Instance.new("TextButton")
G.TextButton_71.BackgroundTransparency = 1
G.TextButton_71.Selectable = false
G.TextButton_71.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_71.ZIndex = 8
G.TextButton_71.Text = ""
G.TextButton_71.Parent = G.Frame_179

-- PressPop_22 (UIScale)
G.PressPop_22 = Instance.new("UIScale")
G.PressPop_22.Name = "PressPop"
G.PressPop_22.Parent = G.Frame_179

-- Frame_183 (Frame)
G.Frame_183 = Instance.new("Frame")
G.Frame_183.BackgroundTransparency = 1
G.Frame_183.BorderSizePixel = 0
G.Frame_183.LayoutOrder = 27
G.Frame_183.Size = UDim2.new(1, 0, 0, 42)
G.Frame_183.Parent = G.Page_Visual

-- TextLabel_82 (TextLabel)
G.TextLabel_82 = Instance.new("TextLabel")
G.TextLabel_82.BackgroundTransparency = 1
G.TextLabel_82.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_82.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_82.ZIndex = 4
G.TextLabel_82.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_82.Text = "ESP CONFIGURATION"
G.TextLabel_82.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_82.TextSize = 12
G.TextLabel_82.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_82.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_82.Parent = G.Frame_183

-- Frame_184 (Frame)
G.Frame_184 = Instance.new("Frame")
G.Frame_184.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_184.BackgroundTransparency = 0.85000002384185791
G.Frame_184.BorderSizePixel = 0
G.Frame_184.Position = UDim2.new(0, 0, 0, 38)
G.Frame_184.Size = UDim2.new(1, 0, 0, 1)
G.Frame_184.ZIndex = 3
G.Frame_184.Parent = G.Frame_183

-- Frame_185 (Frame)
G.Frame_185 = Instance.new("Frame")
G.Frame_185.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_185.BorderSizePixel = 0
G.Frame_185.ClipsDescendants = true
G.Frame_185.LayoutOrder = 28
G.Frame_185.Size = UDim2.new(1, 0, 0, 40)
G.Frame_185.ZIndex = 4
G.Frame_185.Parent = G.Page_Visual

-- UICorner_186 (UICorner)
G.UICorner_186 = Instance.new("UICorner")
G.UICorner_186.CornerRadius = UDim.new(0, 10)
G.UICorner_186.Parent = G.Frame_185

-- UIStroke_116 (UIStroke)
G.UIStroke_116 = Instance.new("UIStroke")
G.UIStroke_116.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_116.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_116.Parent = G.Frame_185

-- TextLabel_83 (TextLabel)
G.TextLabel_83 = Instance.new("TextLabel")
G.TextLabel_83.BackgroundTransparency = 1
G.TextLabel_83.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_83.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_83.ZIndex = 5
G.TextLabel_83.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_83.Text = "ESP"
G.TextLabel_83.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_83.TextSize = 11
G.TextLabel_83.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_83.Parent = G.Frame_185

-- Frame_186 (Frame)
G.Frame_186 = Instance.new("Frame")
G.Frame_186.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_186.BackgroundTransparency = 0.5
G.Frame_186.BorderSizePixel = 0
G.Frame_186.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_186.Size = UDim2.new(0, 19, 0, 1)
G.Frame_186.Visible = false
G.Frame_186.ZIndex = 5
G.Frame_186.Parent = G.Frame_185

-- KwAccentBar_23 (Frame)
G.KwAccentBar_23 = Instance.new("Frame")
G.KwAccentBar_23.Name = "KwAccentBar"
G.KwAccentBar_23.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_23.BackgroundTransparency = 1
G.KwAccentBar_23.BorderSizePixel = 0
G.KwAccentBar_23.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_23.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_23.ZIndex = 6
G.KwAccentBar_23.Parent = G.Frame_185

-- UICorner_187 (UICorner)
G.UICorner_187 = Instance.new("UICorner")
G.UICorner_187.CornerRadius = UDim.new(0, 2)
G.UICorner_187.Parent = G.KwAccentBar_23

-- Frame_187 (Frame)
G.Frame_187 = Instance.new("Frame")
G.Frame_187.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_187.BackgroundTransparency = 0.5
G.Frame_187.BorderSizePixel = 0
G.Frame_187.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_187.Size = UDim2.new(0, 44, 0, 22)
G.Frame_187.ZIndex = 6
G.Frame_187.Parent = G.Frame_185

-- UICorner_188 (UICorner)
G.UICorner_188 = Instance.new("UICorner")
G.UICorner_188.CornerRadius = UDim.new(1, 0)
G.UICorner_188.Parent = G.Frame_187

-- UIStroke_117 (UIStroke)
G.UIStroke_117 = Instance.new("UIStroke")
G.UIStroke_117.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_117.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_117.Transparency = 0.30000001192092896
G.UIStroke_117.Parent = G.Frame_187

-- Frame_188 (Frame)
G.Frame_188 = Instance.new("Frame")
G.Frame_188.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_188.BackgroundTransparency = 0.5
G.Frame_188.BorderSizePixel = 0
G.Frame_188.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_188.Size = UDim2.new(0, 14, 0, 14)
G.Frame_188.ZIndex = 7
G.Frame_188.Parent = G.Frame_187

-- UICorner_189 (UICorner)
G.UICorner_189 = Instance.new("UICorner")
G.UICorner_189.CornerRadius = UDim.new(1, 0)
G.UICorner_189.Parent = G.Frame_188

-- TextButton_72 (TextButton)
G.TextButton_72 = Instance.new("TextButton")
G.TextButton_72.BackgroundTransparency = 1
G.TextButton_72.Selectable = false
G.TextButton_72.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_72.ZIndex = 8
G.TextButton_72.Text = ""
G.TextButton_72.Parent = G.Frame_185

-- PressPop_23 (UIScale)
G.PressPop_23 = Instance.new("UIScale")
G.PressPop_23.Name = "PressPop"
G.PressPop_23.Parent = G.Frame_185

-- TextButton_73 (TextButton)
G.TextButton_73 = Instance.new("TextButton")
G.TextButton_73.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_73.BackgroundTransparency = 1
G.TextButton_73.BorderSizePixel = 0
G.TextButton_73.Position = UDim2.new(1, -96, 0.5, -11)
G.TextButton_73.Selectable = false
G.TextButton_73.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_73.ZIndex = 12
G.TextButton_73.AutoButtonColor = false
G.TextButton_73.Text = ""
G.TextButton_73.Parent = G.Frame_185

-- UICorner_190 (UICorner)
G.UICorner_190 = Instance.new("UICorner")
G.UICorner_190.CornerRadius = UDim.new(0, 6)
G.UICorner_190.Parent = G.TextButton_73

-- UIStroke_118 (UIStroke)
G.UIStroke_118 = Instance.new("UIStroke")
G.UIStroke_118.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_118.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_118.Enabled = false
G.UIStroke_118.Parent = G.TextButton_73

-- TextLabel_84 (TextLabel)
G.TextLabel_84 = Instance.new("TextLabel")
G.TextLabel_84.BackgroundTransparency = 1
G.TextLabel_84.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_84.ZIndex = 20
G.TextLabel_84.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_84.Text = "▼"
G.TextLabel_84.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_84.TextSize = 18
G.TextLabel_84.Parent = G.TextButton_73

-- DropdownPanel_6 (Frame)
G.DropdownPanel_6 = Instance.new("Frame")
G.DropdownPanel_6.Name = "DropdownPanel"
G.DropdownPanel_6.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.DropdownPanel_6.BorderSizePixel = 0
G.DropdownPanel_6.LayoutOrder = 29
G.DropdownPanel_6.Size = UDim2.new(1, 0, 0, 64)
G.DropdownPanel_6.Visible = false
G.DropdownPanel_6.ZIndex = 4
G.DropdownPanel_6.Parent = G.Page_Visual

-- UICorner_191 (UICorner)
G.UICorner_191 = Instance.new("UICorner")
G.UICorner_191.CornerRadius = UDim.new(0, 12)
G.UICorner_191.Parent = G.DropdownPanel_6

-- UIStroke_119 (UIStroke)
G.UIStroke_119 = Instance.new("UIStroke")
G.UIStroke_119.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_119.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_119.Parent = G.DropdownPanel_6

-- TextLabel_85 (TextLabel)
G.TextLabel_85 = Instance.new("TextLabel")
G.TextLabel_85.BackgroundTransparency = 1
G.TextLabel_85.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_85.Size = UDim2.new(0.5, 0, 0, 16)
G.TextLabel_85.ZIndex = 5
G.TextLabel_85.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_85.Text = "ESP Type"
G.TextLabel_85.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_85.TextSize = 11
G.TextLabel_85.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_85.Parent = G.DropdownPanel_6

-- Frame_189 (Frame)
G.Frame_189 = Instance.new("Frame")
G.Frame_189.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_189.BackgroundTransparency = 0.5
G.Frame_189.BorderSizePixel = 0
G.Frame_189.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_189.Size = UDim2.new(0, 44, 0, 1)
G.Frame_189.Visible = false
G.Frame_189.ZIndex = 5
G.Frame_189.Parent = G.DropdownPanel_6

-- TextButton_74 (TextButton)
G.TextButton_74 = Instance.new("TextButton")
G.TextButton_74.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_74.BorderSizePixel = 0
G.TextButton_74.Position = UDim2.new(1, -238, 0, 5)
G.TextButton_74.Selectable = false
G.TextButton_74.Size = UDim2.new(0, 52, 0, 24)
G.TextButton_74.ZIndex = 5
G.TextButton_74.AutoButtonColor = false
G.TextButton_74.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_74.Text = "Aura"
G.TextButton_74.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_74.TextSize = 10
G.TextButton_74:SetAttribute("NoOpacityScale", true)
G.TextButton_74.Parent = G.DropdownPanel_6

-- UICorner_192 (UICorner)
G.UICorner_192 = Instance.new("UICorner")
G.UICorner_192.Parent = G.TextButton_74

-- TextButton_75 (TextButton)
G.TextButton_75 = Instance.new("TextButton")
G.TextButton_75.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_75.BorderSizePixel = 0
G.TextButton_75.Position = UDim2.new(1, -180, 0, 5)
G.TextButton_75.Selectable = false
G.TextButton_75.Size = UDim2.new(0, 52, 0, 24)
G.TextButton_75.ZIndex = 5
G.TextButton_75.AutoButtonColor = false
G.TextButton_75.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_75.Text = "Box"
G.TextButton_75.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_75.TextSize = 10
G.TextButton_75:SetAttribute("NoOpacityScale", true)
G.TextButton_75.Parent = G.DropdownPanel_6

-- UICorner_193 (UICorner)
G.UICorner_193 = Instance.new("UICorner")
G.UICorner_193.Parent = G.TextButton_75

-- TextButton_76 (TextButton)
G.TextButton_76 = Instance.new("TextButton")
G.TextButton_76.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_76.BorderSizePixel = 0
G.TextButton_76.Position = UDim2.new(1, -122, 0, 5)
G.TextButton_76.Selectable = false
G.TextButton_76.Size = UDim2.new(0, 52, 0, 24)
G.TextButton_76.ZIndex = 5
G.TextButton_76.AutoButtonColor = false
G.TextButton_76.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_76.Text = "Tracer"
G.TextButton_76.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_76.TextSize = 10
G.TextButton_76:SetAttribute("NoOpacityScale", true)
G.TextButton_76.Parent = G.DropdownPanel_6

-- UICorner_194 (UICorner)
G.UICorner_194 = Instance.new("UICorner")
G.UICorner_194.Parent = G.TextButton_76

-- TextButton_77 (TextButton)
G.TextButton_77 = Instance.new("TextButton")
G.TextButton_77.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_77.BorderSizePixel = 0
G.TextButton_77.Position = UDim2.new(1, -64, 0, 5)
G.TextButton_77.Selectable = false
G.TextButton_77.Size = UDim2.new(0, 52, 0, 24)
G.TextButton_77.ZIndex = 5
G.TextButton_77.AutoButtonColor = false
G.TextButton_77.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_77.Text = "Avatar"
G.TextButton_77.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_77.TextSize = 10
G.TextButton_77:SetAttribute("NoOpacityScale", true)
G.TextButton_77.Parent = G.DropdownPanel_6

-- UICorner_195 (UICorner)
G.UICorner_195 = Instance.new("UICorner")
G.UICorner_195.Parent = G.TextButton_77

-- TextButton_78 (TextButton)
G.TextButton_78 = Instance.new("TextButton")
G.TextButton_78.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
G.TextButton_78.BorderSizePixel = 0
G.TextButton_78.Position = UDim2.new(1, -64, 0, 35)
G.TextButton_78.Selectable = false
G.TextButton_78.Size = UDim2.new(0, 52, 0, 24)
G.TextButton_78.ZIndex = 5
G.TextButton_78.AutoButtonColor = false
G.TextButton_78.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_78.Text = "Timer"
G.TextButton_78.TextColor3 = Color3.fromRGB(165, 165, 170)
G.TextButton_78.TextSize = 10
G.TextButton_78:SetAttribute("NoOpacityScale", true)
G.TextButton_78.Parent = G.DropdownPanel_6

-- UICorner_196 (UICorner)
G.UICorner_196 = Instance.new("UICorner")
G.UICorner_196.Parent = G.TextButton_78

-- Frame_190 (Frame)
G.Frame_190 = Instance.new("Frame")
G.Frame_190.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_190.BorderSizePixel = 0
G.Frame_190.LayoutOrder = 39
G.Frame_190.Size = UDim2.new(1, 0, 0, 62)
G.Frame_190.ZIndex = 4
G.Frame_190.Parent = G.Page_Visual

-- UICorner_197 (UICorner)
G.UICorner_197 = Instance.new("UICorner")
G.UICorner_197.CornerRadius = UDim.new(0, 12)
G.UICorner_197.Parent = G.Frame_190

-- UIStroke_120 (UIStroke)
G.UIStroke_120 = Instance.new("UIStroke")
G.UIStroke_120.Color = Color3.fromRGB(35, 35, 45)
G.UIStroke_120.Transparency = 0.40000000596046448
G.UIStroke_120.Parent = G.Frame_190

-- TextLabel_86 (TextLabel)
G.TextLabel_86 = Instance.new("TextLabel")
G.TextLabel_86.BackgroundTransparency = 1
G.TextLabel_86.Position = UDim2.new(0, 12, 0, 8)
G.TextLabel_86.Size = UDim2.new(0.69999998807907104, 0, 0, 16)
G.TextLabel_86.ZIndex = 5
G.TextLabel_86.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_86.Text = "Korblox"
G.TextLabel_86.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_86.TextSize = 11
G.TextLabel_86.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_86.Parent = G.Frame_190

-- Frame_191 (Frame)
G.Frame_191 = Instance.new("Frame")
G.Frame_191.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_191.BackgroundTransparency = 0.5
G.Frame_191.BorderSizePixel = 0
G.Frame_191.Position = UDim2.new(0, 12, 0, 26)
G.Frame_191.Size = UDim2.new(0, 37, 0, 1)
G.Frame_191.Visible = false
G.Frame_191.ZIndex = 5
G.Frame_191.Parent = G.Frame_190

-- TextLabel_87 (TextLabel)
G.TextLabel_87 = Instance.new("TextLabel")
G.TextLabel_87.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextLabel_87.BorderSizePixel = 0
G.TextLabel_87.Position = UDim2.new(0, 54, 1, -34)
G.TextLabel_87.Size = UDim2.new(1, -108, 0, 26)
G.TextLabel_87.ZIndex = 6
G.TextLabel_87.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_87.Text = "OFF"
G.TextLabel_87.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_87.TextSize = 11
G.TextLabel_87.Parent = G.Frame_190

-- UICorner_198 (UICorner)
G.UICorner_198 = Instance.new("UICorner")
G.UICorner_198.CornerRadius = UDim.new(0, 6)
G.UICorner_198.Parent = G.TextLabel_87

-- UIStroke_121 (UIStroke)
G.UIStroke_121 = Instance.new("UIStroke")
G.UIStroke_121.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_121.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_121.Parent = G.TextLabel_87

-- TextButton_79 (TextButton)
G.TextButton_79 = Instance.new("TextButton")
G.TextButton_79.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_79.BackgroundTransparency = 0.5
G.TextButton_79.BorderSizePixel = 0
G.TextButton_79.Position = UDim2.new(0, 12, 1, -34)
G.TextButton_79.Selectable = false
G.TextButton_79.Size = UDim2.new(0, 34, 0, 26)
G.TextButton_79.ZIndex = 7
G.TextButton_79.AutoButtonColor = false
G.TextButton_79.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_79.Text = "<"
G.TextButton_79.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_79.TextSize = 11
G.TextButton_79.Parent = G.Frame_190

-- UICorner_199 (UICorner)
G.UICorner_199 = Instance.new("UICorner")
G.UICorner_199.CornerRadius = UDim.new(0, 6)
G.UICorner_199.Parent = G.TextButton_79

-- UIStroke_122 (UIStroke)
G.UIStroke_122 = Instance.new("UIStroke")
G.UIStroke_122.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_122.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_122.Parent = G.TextButton_79

-- TextButton_80 (TextButton)
G.TextButton_80 = Instance.new("TextButton")
G.TextButton_80.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_80.BackgroundTransparency = 0.5
G.TextButton_80.BorderSizePixel = 0
G.TextButton_80.Position = UDim2.new(1, -46, 1, -34)
G.TextButton_80.Selectable = false
G.TextButton_80.Size = UDim2.new(0, 34, 0, 26)
G.TextButton_80.ZIndex = 7
G.TextButton_80.AutoButtonColor = false
G.TextButton_80.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_80.Text = ">"
G.TextButton_80.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_80.TextSize = 11
G.TextButton_80.Parent = G.Frame_190

-- UICorner_200 (UICorner)
G.UICorner_200 = Instance.new("UICorner")
G.UICorner_200.CornerRadius = UDim.new(0, 6)
G.UICorner_200.Parent = G.TextButton_80

-- UIStroke_123 (UIStroke)
G.UIStroke_123 = Instance.new("UIStroke")
G.UIStroke_123.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_123.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_123.Parent = G.TextButton_80

-- Frame_192 (Frame)
G.Frame_192 = Instance.new("Frame")
G.Frame_192.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_192.BorderSizePixel = 0
G.Frame_192.ClipsDescendants = true
G.Frame_192.LayoutOrder = 38
G.Frame_192.Size = UDim2.new(1, 0, 0, 40)
G.Frame_192.ZIndex = 4
G.Frame_192.Parent = G.Page_Visual

-- UICorner_201 (UICorner)
G.UICorner_201 = Instance.new("UICorner")
G.UICorner_201.CornerRadius = UDim.new(0, 10)
G.UICorner_201.Parent = G.Frame_192

-- UIStroke_124 (UIStroke)
G.UIStroke_124 = Instance.new("UIStroke")
G.UIStroke_124.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_124.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_124.Parent = G.Frame_192

-- TextLabel_88 (TextLabel)
G.TextLabel_88 = Instance.new("TextLabel")
G.TextLabel_88.BackgroundTransparency = 1
G.TextLabel_88.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_88.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_88.ZIndex = 5
G.TextLabel_88.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_88.Text = "Headless"
G.TextLabel_88.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_88.TextSize = 11
G.TextLabel_88.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_88.Parent = G.Frame_192

-- Frame_193 (Frame)
G.Frame_193 = Instance.new("Frame")
G.Frame_193.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_193.BackgroundTransparency = 0.5
G.Frame_193.BorderSizePixel = 0
G.Frame_193.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_193.Size = UDim2.new(0, 44, 0, 1)
G.Frame_193.Visible = false
G.Frame_193.ZIndex = 5
G.Frame_193.Parent = G.Frame_192

-- KwAccentBar_24 (Frame)
G.KwAccentBar_24 = Instance.new("Frame")
G.KwAccentBar_24.Name = "KwAccentBar"
G.KwAccentBar_24.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_24.BackgroundTransparency = 1
G.KwAccentBar_24.BorderSizePixel = 0
G.KwAccentBar_24.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_24.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_24.ZIndex = 6
G.KwAccentBar_24.Parent = G.Frame_192

-- UICorner_202 (UICorner)
G.UICorner_202 = Instance.new("UICorner")
G.UICorner_202.CornerRadius = UDim.new(0, 2)
G.UICorner_202.Parent = G.KwAccentBar_24

-- Frame_194 (Frame)
G.Frame_194 = Instance.new("Frame")
G.Frame_194.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_194.BackgroundTransparency = 0.5
G.Frame_194.BorderSizePixel = 0
G.Frame_194.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_194.Size = UDim2.new(0, 44, 0, 22)
G.Frame_194.ZIndex = 6
G.Frame_194.Parent = G.Frame_192

-- UICorner_203 (UICorner)
G.UICorner_203 = Instance.new("UICorner")
G.UICorner_203.CornerRadius = UDim.new(1, 0)
G.UICorner_203.Parent = G.Frame_194

-- UIStroke_125 (UIStroke)
G.UIStroke_125 = Instance.new("UIStroke")
G.UIStroke_125.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_125.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_125.Transparency = 0.30000001192092896
G.UIStroke_125.Parent = G.Frame_194

-- Frame_195 (Frame)
G.Frame_195 = Instance.new("Frame")
G.Frame_195.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_195.BackgroundTransparency = 0.5
G.Frame_195.BorderSizePixel = 0
G.Frame_195.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_195.Size = UDim2.new(0, 14, 0, 14)
G.Frame_195.ZIndex = 7
G.Frame_195.Parent = G.Frame_194

-- UICorner_204 (UICorner)
G.UICorner_204 = Instance.new("UICorner")
G.UICorner_204.CornerRadius = UDim.new(1, 0)
G.UICorner_204.Parent = G.Frame_195

-- TextButton_81 (TextButton)
G.TextButton_81 = Instance.new("TextButton")
G.TextButton_81.BackgroundTransparency = 1
G.TextButton_81.Selectable = false
G.TextButton_81.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_81.ZIndex = 8
G.TextButton_81.Text = ""
G.TextButton_81.Parent = G.Frame_192

-- PressPop_24 (UIScale)
G.PressPop_24 = Instance.new("UIScale")
G.PressPop_24.Name = "PressPop"
G.PressPop_24.Parent = G.Frame_192

-- Frame_196 (Frame)
G.Frame_196 = Instance.new("Frame")
G.Frame_196.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_196.BorderSizePixel = 0
G.Frame_196.ClipsDescendants = true
G.Frame_196.LayoutOrder = 42
G.Frame_196.Size = UDim2.new(1, 0, 0, 40)
G.Frame_196.ZIndex = 4
G.Frame_196.Parent = G.Page_Visual

-- UICorner_205 (UICorner)
G.UICorner_205 = Instance.new("UICorner")
G.UICorner_205.CornerRadius = UDim.new(0, 10)
G.UICorner_205.Parent = G.Frame_196

-- UIStroke_126 (UIStroke)
G.UIStroke_126 = Instance.new("UIStroke")
G.UIStroke_126.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_126.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_126.Parent = G.Frame_196

-- TextLabel_89 (TextLabel)
G.TextLabel_89 = Instance.new("TextLabel")
G.TextLabel_89.BackgroundTransparency = 1
G.TextLabel_89.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_89.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_89.ZIndex = 5
G.TextLabel_89.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_89.Text = "Anti Lag"
G.TextLabel_89.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_89.TextSize = 11
G.TextLabel_89.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_89.Parent = G.Frame_196

-- Frame_197 (Frame)
G.Frame_197 = Instance.new("Frame")
G.Frame_197.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_197.BackgroundTransparency = 0.5
G.Frame_197.BorderSizePixel = 0
G.Frame_197.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_197.Size = UDim2.new(0, 40, 0, 1)
G.Frame_197.Visible = false
G.Frame_197.ZIndex = 5
G.Frame_197.Parent = G.Frame_196

-- KwAccentBar_25 (Frame)
G.KwAccentBar_25 = Instance.new("Frame")
G.KwAccentBar_25.Name = "KwAccentBar"
G.KwAccentBar_25.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_25.BackgroundTransparency = 1
G.KwAccentBar_25.BorderSizePixel = 0
G.KwAccentBar_25.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_25.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_25.ZIndex = 6
G.KwAccentBar_25.Parent = G.Frame_196

-- UICorner_206 (UICorner)
G.UICorner_206 = Instance.new("UICorner")
G.UICorner_206.CornerRadius = UDim.new(0, 2)
G.UICorner_206.Parent = G.KwAccentBar_25

-- Frame_198 (Frame)
G.Frame_198 = Instance.new("Frame")
G.Frame_198.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_198.BackgroundTransparency = 0.5
G.Frame_198.BorderSizePixel = 0
G.Frame_198.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_198.Size = UDim2.new(0, 44, 0, 22)
G.Frame_198.ZIndex = 6
G.Frame_198.Parent = G.Frame_196

-- UICorner_207 (UICorner)
G.UICorner_207 = Instance.new("UICorner")
G.UICorner_207.CornerRadius = UDim.new(1, 0)
G.UICorner_207.Parent = G.Frame_198

-- UIStroke_127 (UIStroke)
G.UIStroke_127 = Instance.new("UIStroke")
G.UIStroke_127.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_127.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_127.Transparency = 0.30000001192092896
G.UIStroke_127.Parent = G.Frame_198

-- Frame_199 (Frame)
G.Frame_199 = Instance.new("Frame")
G.Frame_199.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_199.BackgroundTransparency = 0.5
G.Frame_199.BorderSizePixel = 0
G.Frame_199.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_199.Size = UDim2.new(0, 14, 0, 14)
G.Frame_199.ZIndex = 7
G.Frame_199.Parent = G.Frame_198

-- UICorner_208 (UICorner)
G.UICorner_208 = Instance.new("UICorner")
G.UICorner_208.CornerRadius = UDim.new(1, 0)
G.UICorner_208.Parent = G.Frame_199

-- TextButton_82 (TextButton)
G.TextButton_82 = Instance.new("TextButton")
G.TextButton_82.BackgroundTransparency = 1
G.TextButton_82.Selectable = false
G.TextButton_82.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_82.ZIndex = 8
G.TextButton_82.Text = ""
G.TextButton_82.Parent = G.Frame_196

-- PressPop_25 (UIScale)
G.PressPop_25 = Instance.new("UIScale")
G.PressPop_25.Name = "PressPop"
G.PressPop_25.Parent = G.Frame_196

-- Frame_200 (Frame)
G.Frame_200 = Instance.new("Frame")
G.Frame_200.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_200.BorderSizePixel = 0
G.Frame_200.ClipsDescendants = true
G.Frame_200.LayoutOrder = 44
G.Frame_200.Size = UDim2.new(1, 0, 0, 40)
G.Frame_200.ZIndex = 4
G.Frame_200.Parent = G.Page_Visual

-- UICorner_209 (UICorner)
G.UICorner_209 = Instance.new("UICorner")
G.UICorner_209.CornerRadius = UDim.new(0, 10)
G.UICorner_209.Parent = G.Frame_200

-- UIStroke_128 (UIStroke)
G.UIStroke_128 = Instance.new("UIStroke")
G.UIStroke_128.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_128.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_128.Parent = G.Frame_200

-- TextLabel_90 (TextLabel)
G.TextLabel_90 = Instance.new("TextLabel")
G.TextLabel_90.BackgroundTransparency = 1
G.TextLabel_90.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_90.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_90.ZIndex = 5
G.TextLabel_90.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_90.Text = "Potato Graphics"
G.TextLabel_90.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_90.TextSize = 11
G.TextLabel_90.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_90.Parent = G.Frame_200

-- Frame_201 (Frame)
G.Frame_201 = Instance.new("Frame")
G.Frame_201.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_201.BackgroundTransparency = 0.5
G.Frame_201.BorderSizePixel = 0
G.Frame_201.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_201.Size = UDim2.new(0, 77, 0, 1)
G.Frame_201.Visible = false
G.Frame_201.ZIndex = 5
G.Frame_201.Parent = G.Frame_200

-- KwAccentBar_26 (Frame)
G.KwAccentBar_26 = Instance.new("Frame")
G.KwAccentBar_26.Name = "KwAccentBar"
G.KwAccentBar_26.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_26.BackgroundTransparency = 1
G.KwAccentBar_26.BorderSizePixel = 0
G.KwAccentBar_26.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_26.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_26.ZIndex = 6
G.KwAccentBar_26.Parent = G.Frame_200

-- UICorner_210 (UICorner)
G.UICorner_210 = Instance.new("UICorner")
G.UICorner_210.CornerRadius = UDim.new(0, 2)
G.UICorner_210.Parent = G.KwAccentBar_26

-- Frame_202 (Frame)
G.Frame_202 = Instance.new("Frame")
G.Frame_202.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_202.BackgroundTransparency = 0.5
G.Frame_202.BorderSizePixel = 0
G.Frame_202.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_202.Size = UDim2.new(0, 44, 0, 22)
G.Frame_202.ZIndex = 6
G.Frame_202.Parent = G.Frame_200

-- UICorner_211 (UICorner)
G.UICorner_211 = Instance.new("UICorner")
G.UICorner_211.CornerRadius = UDim.new(1, 0)
G.UICorner_211.Parent = G.Frame_202

-- UIStroke_129 (UIStroke)
G.UIStroke_129 = Instance.new("UIStroke")
G.UIStroke_129.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_129.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_129.Transparency = 0.30000001192092896
G.UIStroke_129.Parent = G.Frame_202

-- Frame_203 (Frame)
G.Frame_203 = Instance.new("Frame")
G.Frame_203.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_203.BackgroundTransparency = 0.5
G.Frame_203.BorderSizePixel = 0
G.Frame_203.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_203.Size = UDim2.new(0, 14, 0, 14)
G.Frame_203.ZIndex = 7
G.Frame_203.Parent = G.Frame_202

-- UICorner_212 (UICorner)
G.UICorner_212 = Instance.new("UICorner")
G.UICorner_212.CornerRadius = UDim.new(1, 0)
G.UICorner_212.Parent = G.Frame_203

-- TextButton_83 (TextButton)
G.TextButton_83 = Instance.new("TextButton")
G.TextButton_83.BackgroundTransparency = 1
G.TextButton_83.Selectable = false
G.TextButton_83.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_83.ZIndex = 8
G.TextButton_83.Text = ""
G.TextButton_83.Parent = G.Frame_200

-- PressPop_26 (UIScale)
G.PressPop_26 = Instance.new("UIScale")
G.PressPop_26.Name = "PressPop"
G.PressPop_26.Parent = G.Frame_200

-- Frame_204 (Frame)
G.Frame_204 = Instance.new("Frame")
G.Frame_204.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_204.BorderSizePixel = 0
G.Frame_204.ClipsDescendants = true
G.Frame_204.LayoutOrder = 46
G.Frame_204.Size = UDim2.new(1, 0, 0, 40)
G.Frame_204.ZIndex = 4
G.Frame_204.Parent = G.Page_Visual

-- UICorner_213 (UICorner)
G.UICorner_213 = Instance.new("UICorner")
G.UICorner_213.CornerRadius = UDim.new(0, 10)
G.UICorner_213.Parent = G.Frame_204

-- UIStroke_130 (UIStroke)
G.UIStroke_130 = Instance.new("UIStroke")
G.UIStroke_130.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_130.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_130.Parent = G.Frame_204

-- TextLabel_91 (TextLabel)
G.TextLabel_91 = Instance.new("TextLabel")
G.TextLabel_91.BackgroundTransparency = 1
G.TextLabel_91.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_91.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_91.ZIndex = 5
G.TextLabel_91.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_91.Text = "Shiny Mode"
G.TextLabel_91.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_91.TextSize = 11
G.TextLabel_91.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_91.Parent = G.Frame_204

-- Frame_205 (Frame)
G.Frame_205 = Instance.new("Frame")
G.Frame_205.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_205.BackgroundTransparency = 0.5
G.Frame_205.BorderSizePixel = 0
G.Frame_205.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_205.Size = UDim2.new(0, 56, 0, 1)
G.Frame_205.Visible = false
G.Frame_205.ZIndex = 5
G.Frame_205.Parent = G.Frame_204

-- KwAccentBar_27 (Frame)
G.KwAccentBar_27 = Instance.new("Frame")
G.KwAccentBar_27.Name = "KwAccentBar"
G.KwAccentBar_27.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_27.BackgroundTransparency = 1
G.KwAccentBar_27.BorderSizePixel = 0
G.KwAccentBar_27.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_27.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_27.ZIndex = 6
G.KwAccentBar_27.Parent = G.Frame_204

-- UICorner_214 (UICorner)
G.UICorner_214 = Instance.new("UICorner")
G.UICorner_214.CornerRadius = UDim.new(0, 2)
G.UICorner_214.Parent = G.KwAccentBar_27

-- Frame_206 (Frame)
G.Frame_206 = Instance.new("Frame")
G.Frame_206.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_206.BackgroundTransparency = 0.5
G.Frame_206.BorderSizePixel = 0
G.Frame_206.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_206.Size = UDim2.new(0, 44, 0, 22)
G.Frame_206.ZIndex = 6
G.Frame_206.Parent = G.Frame_204

-- UICorner_215 (UICorner)
G.UICorner_215 = Instance.new("UICorner")
G.UICorner_215.CornerRadius = UDim.new(1, 0)
G.UICorner_215.Parent = G.Frame_206

-- UIStroke_131 (UIStroke)
G.UIStroke_131 = Instance.new("UIStroke")
G.UIStroke_131.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_131.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_131.Transparency = 0.30000001192092896
G.UIStroke_131.Parent = G.Frame_206

-- Frame_207 (Frame)
G.Frame_207 = Instance.new("Frame")
G.Frame_207.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_207.BackgroundTransparency = 0.5
G.Frame_207.BorderSizePixel = 0
G.Frame_207.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_207.Size = UDim2.new(0, 14, 0, 14)
G.Frame_207.ZIndex = 7
G.Frame_207.Parent = G.Frame_206

-- UICorner_216 (UICorner)
G.UICorner_216 = Instance.new("UICorner")
G.UICorner_216.CornerRadius = UDim.new(1, 0)
G.UICorner_216.Parent = G.Frame_207

-- TextButton_84 (TextButton)
G.TextButton_84 = Instance.new("TextButton")
G.TextButton_84.BackgroundTransparency = 1
G.TextButton_84.Selectable = false
G.TextButton_84.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_84.ZIndex = 8
G.TextButton_84.Text = ""
G.TextButton_84.Parent = G.Frame_204

-- PressPop_27 (UIScale)
G.PressPop_27 = Instance.new("UIScale")
G.PressPop_27.Name = "PressPop"
G.PressPop_27.Parent = G.Frame_204

-- Frame_208 (Frame)
G.Frame_208 = Instance.new("Frame")
G.Frame_208.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_208.BorderSizePixel = 0
G.Frame_208.ClipsDescendants = true
G.Frame_208.LayoutOrder = 48
G.Frame_208.Size = UDim2.new(1, 0, 0, 40)
G.Frame_208.ZIndex = 4
G.Frame_208.Parent = G.Page_Visual

-- UICorner_217 (UICorner)
G.UICorner_217 = Instance.new("UICorner")
G.UICorner_217.CornerRadius = UDim.new(0, 10)
G.UICorner_217.Parent = G.Frame_208

-- UIStroke_132 (UIStroke)
G.UIStroke_132 = Instance.new("UIStroke")
G.UIStroke_132.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_132.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_132.Parent = G.Frame_208

-- TextLabel_92 (TextLabel)
G.TextLabel_92 = Instance.new("TextLabel")
G.TextLabel_92.BackgroundTransparency = 1
G.TextLabel_92.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_92.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_92.ZIndex = 5
G.TextLabel_92.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_92.Text = "Dark Mode"
G.TextLabel_92.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_92.TextSize = 11
G.TextLabel_92.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_92.Parent = G.Frame_208

-- Frame_209 (Frame)
G.Frame_209 = Instance.new("Frame")
G.Frame_209.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_209.BackgroundTransparency = 0.5
G.Frame_209.BorderSizePixel = 0
G.Frame_209.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_209.Size = UDim2.new(0, 53, 0, 1)
G.Frame_209.Visible = false
G.Frame_209.ZIndex = 5
G.Frame_209.Parent = G.Frame_208

-- KwAccentBar_28 (Frame)
G.KwAccentBar_28 = Instance.new("Frame")
G.KwAccentBar_28.Name = "KwAccentBar"
G.KwAccentBar_28.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_28.BackgroundTransparency = 1
G.KwAccentBar_28.BorderSizePixel = 0
G.KwAccentBar_28.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_28.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_28.ZIndex = 6
G.KwAccentBar_28.Parent = G.Frame_208

-- UICorner_218 (UICorner)
G.UICorner_218 = Instance.new("UICorner")
G.UICorner_218.CornerRadius = UDim.new(0, 2)
G.UICorner_218.Parent = G.KwAccentBar_28

-- Frame_210 (Frame)
G.Frame_210 = Instance.new("Frame")
G.Frame_210.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_210.BackgroundTransparency = 0.5
G.Frame_210.BorderSizePixel = 0
G.Frame_210.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_210.Size = UDim2.new(0, 44, 0, 22)
G.Frame_210.ZIndex = 6
G.Frame_210.Parent = G.Frame_208

-- UICorner_219 (UICorner)
G.UICorner_219 = Instance.new("UICorner")
G.UICorner_219.CornerRadius = UDim.new(1, 0)
G.UICorner_219.Parent = G.Frame_210

-- UIStroke_133 (UIStroke)
G.UIStroke_133 = Instance.new("UIStroke")
G.UIStroke_133.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_133.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_133.Transparency = 0.30000001192092896
G.UIStroke_133.Parent = G.Frame_210

-- Frame_211 (Frame)
G.Frame_211 = Instance.new("Frame")
G.Frame_211.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_211.BackgroundTransparency = 0.5
G.Frame_211.BorderSizePixel = 0
G.Frame_211.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_211.Size = UDim2.new(0, 14, 0, 14)
G.Frame_211.ZIndex = 7
G.Frame_211.Parent = G.Frame_210

-- UICorner_220 (UICorner)
G.UICorner_220 = Instance.new("UICorner")
G.UICorner_220.CornerRadius = UDim.new(1, 0)
G.UICorner_220.Parent = G.Frame_211

-- TextButton_85 (TextButton)
G.TextButton_85 = Instance.new("TextButton")
G.TextButton_85.BackgroundTransparency = 1
G.TextButton_85.Selectable = false
G.TextButton_85.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_85.ZIndex = 8
G.TextButton_85.Text = ""
G.TextButton_85.Parent = G.Frame_208

-- PressPop_28 (UIScale)
G.PressPop_28 = Instance.new("UIScale")
G.PressPop_28.Name = "PressPop"
G.PressPop_28.Parent = G.Frame_208

-- TextButton_86 (TextButton)
G.TextButton_86 = Instance.new("TextButton")
G.TextButton_86.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_86.BackgroundTransparency = 0.5
G.TextButton_86.BorderSizePixel = 0
G.TextButton_86.Position = UDim2.new(1, -96, 0.5, -11)
G.TextButton_86.Selectable = false
G.TextButton_86.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_86.ZIndex = 12
G.TextButton_86.AutoButtonColor = false
G.TextButton_86.Text = ""
G.TextButton_86.Parent = G.Frame_208

-- UICorner_221 (UICorner)
G.UICorner_221 = Instance.new("UICorner")
G.UICorner_221.CornerRadius = UDim.new(0, 6)
G.UICorner_221.Parent = G.TextButton_86

-- UIStroke_134 (UIStroke)
G.UIStroke_134 = Instance.new("UIStroke")
G.UIStroke_134.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_134.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_134.Parent = G.TextButton_86

-- TextLabel_93 (TextLabel)
G.TextLabel_93 = Instance.new("TextLabel")
G.TextLabel_93.BackgroundTransparency = 1
G.TextLabel_93.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_93.ZIndex = 20
G.TextLabel_93.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_93.Text = "▼"
G.TextLabel_93.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_93.TextSize = 15
G.TextLabel_93.Parent = G.TextButton_86

-- Frame_212 (Frame)
G.Frame_212 = Instance.new("Frame")
G.Frame_212.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_212.BorderSizePixel = 0
G.Frame_212.LayoutOrder = 49
G.Frame_212.Size = UDim2.new(1, 0, 0, 58)
G.Frame_212.Visible = false
G.Frame_212.ZIndex = 4
G.Frame_212.Parent = G.Page_Visual

-- UICorner_222 (UICorner)
G.UICorner_222 = Instance.new("UICorner")
G.UICorner_222.CornerRadius = UDim.new(0, 12)
G.UICorner_222.Parent = G.Frame_212

-- UIStroke_135 (UIStroke)
G.UIStroke_135 = Instance.new("UIStroke")
G.UIStroke_135.Color = Color3.fromRGB(35, 35, 45)
G.UIStroke_135.Transparency = 0.40000000596046448
G.UIStroke_135.Parent = G.Frame_212

-- TextLabel_94 (TextLabel)
G.TextLabel_94 = Instance.new("TextLabel")
G.TextLabel_94.BackgroundTransparency = 1
G.TextLabel_94.Position = UDim2.new(0, 12, 0, 11)
G.TextLabel_94.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_94.ZIndex = 5
G.TextLabel_94.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_94.Text = "Darkness"
G.TextLabel_94.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_94.TextSize = 11
G.TextLabel_94.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_94.Parent = G.Frame_212

-- Frame_213 (Frame)
G.Frame_213 = Instance.new("Frame")
G.Frame_213.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_213.BackgroundTransparency = 0.5
G.Frame_213.BorderSizePixel = 0
G.Frame_213.Position = UDim2.new(0, 12, 0, 27)
G.Frame_213.Size = UDim2.new(0, 46, 0, 1)
G.Frame_213.Visible = false
G.Frame_213.ZIndex = 5
G.Frame_213.Parent = G.Frame_212

-- Frame_214 (Frame)
G.Frame_214 = Instance.new("Frame")
G.Frame_214.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_214.BackgroundTransparency = 0.5
G.Frame_214.BorderSizePixel = 0
G.Frame_214.Position = UDim2.new(1, -64, 0, 9)
G.Frame_214.Size = UDim2.new(0, 52, 0, 24)
G.Frame_214.ZIndex = 5
G.Frame_214.Parent = G.Frame_212

-- UICorner_223 (UICorner)
G.UICorner_223 = Instance.new("UICorner")
G.UICorner_223.Parent = G.Frame_214

-- UIStroke_136 (UIStroke)
G.UIStroke_136 = Instance.new("UIStroke")
G.UIStroke_136.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_136.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_136.Transparency = 0.44999998807907104
G.UIStroke_136.Parent = G.Frame_214

-- TextLabel_95 (TextLabel)
G.TextLabel_95 = Instance.new("TextLabel")
G.TextLabel_95.BackgroundTransparency = 1
G.TextLabel_95.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_95.ZIndex = 6
G.TextLabel_95.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_95.Text = "2.0"
G.TextLabel_95.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_95.TextSize = 11
G.TextLabel_95.Parent = G.Frame_214

-- Frame_215 (Frame)
G.Frame_215 = Instance.new("Frame")
G.Frame_215.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_215.BackgroundTransparency = 0.5
G.Frame_215.BorderSizePixel = 0
G.Frame_215.Position = UDim2.new(0, 12, 1, -18)
G.Frame_215.Size = UDim2.new(1, -24, 0, 6)
G.Frame_215.ZIndex = 5
G.Frame_215.Parent = G.Frame_212

-- UICorner_224 (UICorner)
G.UICorner_224 = Instance.new("UICorner")
G.UICorner_224.CornerRadius = UDim.new(1, 0)
G.UICorner_224.Parent = G.Frame_215

-- UIStroke_137 (UIStroke)
G.UIStroke_137 = Instance.new("UIStroke")
G.UIStroke_137.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_137.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_137.Transparency = 0.75
G.UIStroke_137.Parent = G.Frame_215

-- Frame_216 (Frame)
G.Frame_216 = Instance.new("Frame")
G.Frame_216.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_216.BackgroundTransparency = 0.5
G.Frame_216.BorderSizePixel = 0
G.Frame_216.Size = UDim2.new(0.20000000298023224, 0, 1, 0)
G.Frame_216.ZIndex = 6
G.Frame_216.Parent = G.Frame_215

-- UICorner_225 (UICorner)
G.UICorner_225 = Instance.new("UICorner")
G.UICorner_225.CornerRadius = UDim.new(1, 0)
G.UICorner_225.Parent = G.Frame_216

-- SliderKnob_2 (Frame)
G.SliderKnob_2 = Instance.new("Frame")
G.SliderKnob_2.Name = "SliderKnob"
G.SliderKnob_2.AnchorPoint = Vector2.new(0.5, 0.5)
G.SliderKnob_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
G.SliderKnob_2.BorderSizePixel = 0
G.SliderKnob_2.Position = UDim2.new(0.20000000298023224, 0, 0.5, 0)
G.SliderKnob_2.Size = UDim2.new(0, 16, 0, 16)
G.SliderKnob_2.ZIndex = 8
G.SliderKnob_2.Parent = G.Frame_215

-- UICorner_226 (UICorner)
G.UICorner_226 = Instance.new("UICorner")
G.UICorner_226.CornerRadius = UDim.new(1, 0)
G.UICorner_226.Parent = G.SliderKnob_2

-- UIStroke_138 (UIStroke)
G.UIStroke_138 = Instance.new("UIStroke")
G.UIStroke_138.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_138.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_138.Thickness = 1.5
G.UIStroke_138.Transparency = 0.20000000298023224
G.UIStroke_138.Parent = G.SliderKnob_2

-- TextButton_87 (TextButton)
G.TextButton_87 = Instance.new("TextButton")
G.TextButton_87.BackgroundTransparency = 1
G.TextButton_87.Position = UDim2.new(0, 12, 1, -28)
G.TextButton_87.Selectable = false
G.TextButton_87.Size = UDim2.new(1, -24, 0, 26)
G.TextButton_87.ZIndex = 9
G.TextButton_87.AutoButtonColor = false
G.TextButton_87.Text = ""
G.TextButton_87.Parent = G.Frame_212

-- Frame_217 (Frame)
G.Frame_217 = Instance.new("Frame")
G.Frame_217.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_217.BorderSizePixel = 0
G.Frame_217.ClipsDescendants = true
G.Frame_217.LayoutOrder = 50
G.Frame_217.Size = UDim2.new(1, 0, 0, 40)
G.Frame_217.ZIndex = 4
G.Frame_217.Parent = G.Page_Visual

-- UICorner_227 (UICorner)
G.UICorner_227 = Instance.new("UICorner")
G.UICorner_227.CornerRadius = UDim.new(0, 10)
G.UICorner_227.Parent = G.Frame_217

-- UIStroke_139 (UIStroke)
G.UIStroke_139 = Instance.new("UIStroke")
G.UIStroke_139.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_139.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_139.Parent = G.Frame_217

-- TextLabel_96 (TextLabel)
G.TextLabel_96 = Instance.new("TextLabel")
G.TextLabel_96.BackgroundTransparency = 1
G.TextLabel_96.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_96.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_96.ZIndex = 5
G.TextLabel_96.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_96.Text = "X-Ray"
G.TextLabel_96.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_96.TextSize = 11
G.TextLabel_96.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_96.Parent = G.Frame_217

-- Frame_218 (Frame)
G.Frame_218 = Instance.new("Frame")
G.Frame_218.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_218.BackgroundTransparency = 0.5
G.Frame_218.BorderSizePixel = 0
G.Frame_218.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_218.Size = UDim2.new(0, 28, 0, 1)
G.Frame_218.Visible = false
G.Frame_218.ZIndex = 5
G.Frame_218.Parent = G.Frame_217

-- KwAccentBar_29 (Frame)
G.KwAccentBar_29 = Instance.new("Frame")
G.KwAccentBar_29.Name = "KwAccentBar"
G.KwAccentBar_29.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_29.BackgroundTransparency = 1
G.KwAccentBar_29.BorderSizePixel = 0
G.KwAccentBar_29.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_29.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_29.ZIndex = 6
G.KwAccentBar_29.Parent = G.Frame_217

-- UICorner_228 (UICorner)
G.UICorner_228 = Instance.new("UICorner")
G.UICorner_228.CornerRadius = UDim.new(0, 2)
G.UICorner_228.Parent = G.KwAccentBar_29

-- Frame_219 (Frame)
G.Frame_219 = Instance.new("Frame")
G.Frame_219.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_219.BackgroundTransparency = 0.5
G.Frame_219.BorderSizePixel = 0
G.Frame_219.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_219.Size = UDim2.new(0, 44, 0, 22)
G.Frame_219.ZIndex = 6
G.Frame_219.Parent = G.Frame_217

-- UICorner_229 (UICorner)
G.UICorner_229 = Instance.new("UICorner")
G.UICorner_229.CornerRadius = UDim.new(1, 0)
G.UICorner_229.Parent = G.Frame_219

-- UIStroke_140 (UIStroke)
G.UIStroke_140 = Instance.new("UIStroke")
G.UIStroke_140.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_140.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_140.Transparency = 0.30000001192092896
G.UIStroke_140.Parent = G.Frame_219

-- Frame_220 (Frame)
G.Frame_220 = Instance.new("Frame")
G.Frame_220.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_220.BackgroundTransparency = 0.5
G.Frame_220.BorderSizePixel = 0
G.Frame_220.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_220.Size = UDim2.new(0, 14, 0, 14)
G.Frame_220.ZIndex = 7
G.Frame_220.Parent = G.Frame_219

-- UICorner_230 (UICorner)
G.UICorner_230 = Instance.new("UICorner")
G.UICorner_230.CornerRadius = UDim.new(1, 0)
G.UICorner_230.Parent = G.Frame_220

-- TextButton_88 (TextButton)
G.TextButton_88 = Instance.new("TextButton")
G.TextButton_88.BackgroundTransparency = 1
G.TextButton_88.Selectable = false
G.TextButton_88.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_88.ZIndex = 8
G.TextButton_88.Text = ""
G.TextButton_88.Parent = G.Frame_217

-- PressPop_29 (UIScale)
G.PressPop_29 = Instance.new("UIScale")
G.PressPop_29.Name = "PressPop"
G.PressPop_29.Parent = G.Frame_217

-- Frame_221 (Frame)
G.Frame_221 = Instance.new("Frame")
G.Frame_221.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_221.BorderSizePixel = 0
G.Frame_221.ClipsDescendants = true
G.Frame_221.LayoutOrder = 51
G.Frame_221.Size = UDim2.new(1, 0, 0, 40)
G.Frame_221.ZIndex = 4
G.Frame_221.Parent = G.Page_Visual

-- UICorner_231 (UICorner)
G.UICorner_231 = Instance.new("UICorner")
G.UICorner_231.CornerRadius = UDim.new(0, 10)
G.UICorner_231.Parent = G.Frame_221

-- UIStroke_141 (UIStroke)
G.UIStroke_141 = Instance.new("UIStroke")
G.UIStroke_141.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_141.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_141.Parent = G.Frame_221

-- TextLabel_97 (TextLabel)
G.TextLabel_97 = Instance.new("TextLabel")
G.TextLabel_97.BackgroundTransparency = 1
G.TextLabel_97.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_97.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_97.ZIndex = 5
G.TextLabel_97.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_97.Text = "Brainrot X-Ray"
G.TextLabel_97.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_97.TextSize = 11
G.TextLabel_97.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_97.Parent = G.Frame_221

-- Frame_222 (Frame)
G.Frame_222 = Instance.new("Frame")
G.Frame_222.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_222.BackgroundTransparency = 0.5
G.Frame_222.BorderSizePixel = 0
G.Frame_222.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_222.Size = UDim2.new(0, 69, 0, 1)
G.Frame_222.Visible = false
G.Frame_222.ZIndex = 5
G.Frame_222.Parent = G.Frame_221

-- KwAccentBar_30 (Frame)
G.KwAccentBar_30 = Instance.new("Frame")
G.KwAccentBar_30.Name = "KwAccentBar"
G.KwAccentBar_30.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_30.BackgroundTransparency = 1
G.KwAccentBar_30.BorderSizePixel = 0
G.KwAccentBar_30.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_30.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_30.ZIndex = 6
G.KwAccentBar_30.Parent = G.Frame_221

-- UICorner_232 (UICorner)
G.UICorner_232 = Instance.new("UICorner")
G.UICorner_232.CornerRadius = UDim.new(0, 2)
G.UICorner_232.Parent = G.KwAccentBar_30

-- Frame_223 (Frame)
G.Frame_223 = Instance.new("Frame")
G.Frame_223.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_223.BackgroundTransparency = 0.5
G.Frame_223.BorderSizePixel = 0
G.Frame_223.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_223.Size = UDim2.new(0, 44, 0, 22)
G.Frame_223.ZIndex = 6
G.Frame_223.Parent = G.Frame_221

-- UICorner_233 (UICorner)
G.UICorner_233 = Instance.new("UICorner")
G.UICorner_233.CornerRadius = UDim.new(1, 0)
G.UICorner_233.Parent = G.Frame_223

-- UIStroke_142 (UIStroke)
G.UIStroke_142 = Instance.new("UIStroke")
G.UIStroke_142.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_142.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_142.Transparency = 0.30000001192092896
G.UIStroke_142.Parent = G.Frame_223

-- Frame_224 (Frame)
G.Frame_224 = Instance.new("Frame")
G.Frame_224.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_224.BackgroundTransparency = 0.5
G.Frame_224.BorderSizePixel = 0
G.Frame_224.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_224.Size = UDim2.new(0, 14, 0, 14)
G.Frame_224.ZIndex = 7
G.Frame_224.Parent = G.Frame_223

-- UICorner_234 (UICorner)
G.UICorner_234 = Instance.new("UICorner")
G.UICorner_234.CornerRadius = UDim.new(1, 0)
G.UICorner_234.Parent = G.Frame_224

-- TextButton_89 (TextButton)
G.TextButton_89 = Instance.new("TextButton")
G.TextButton_89.BackgroundTransparency = 1
G.TextButton_89.Selectable = false
G.TextButton_89.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_89.ZIndex = 8
G.TextButton_89.Text = ""
G.TextButton_89.Parent = G.Frame_221

-- PressPop_30 (UIScale)
G.PressPop_30 = Instance.new("UIScale")
G.PressPop_30.Name = "PressPop"
G.PressPop_30.Parent = G.Frame_221

-- Frame_225 (Frame)
G.Frame_225 = Instance.new("Frame")
G.Frame_225.BackgroundTransparency = 1
G.Frame_225.BorderSizePixel = 0
G.Frame_225.LayoutOrder = 60
G.Frame_225.Size = UDim2.new(1, 0, 0, 42)
G.Frame_225.Parent = G.Page_Visual

-- TextLabel_98 (TextLabel)
G.TextLabel_98 = Instance.new("TextLabel")
G.TextLabel_98.BackgroundTransparency = 1
G.TextLabel_98.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_98.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_98.ZIndex = 4
G.TextLabel_98.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_98.Text = "COSMETICS"
G.TextLabel_98.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_98.TextSize = 12
G.TextLabel_98.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_98.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_98.Parent = G.Frame_225

-- Frame_226 (Frame)
G.Frame_226 = Instance.new("Frame")
G.Frame_226.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_226.BackgroundTransparency = 0.85000002384185791
G.Frame_226.BorderSizePixel = 0
G.Frame_226.Position = UDim2.new(0, 0, 0, 38)
G.Frame_226.Size = UDim2.new(1, 0, 0, 1)
G.Frame_226.ZIndex = 3
G.Frame_226.Parent = G.Frame_225

-- Frame_227 (Frame)
G.Frame_227 = Instance.new("Frame")
G.Frame_227.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_227.BorderSizePixel = 0
G.Frame_227.ClipsDescendants = true
G.Frame_227.LayoutOrder = 61
G.Frame_227.Size = UDim2.new(1, 0, 0, 40)
G.Frame_227.ZIndex = 4
G.Frame_227.Parent = G.Page_Visual

-- UICorner_235 (UICorner)
G.UICorner_235 = Instance.new("UICorner")
G.UICorner_235.CornerRadius = UDim.new(0, 10)
G.UICorner_235.Parent = G.Frame_227

-- UIStroke_143 (UIStroke)
G.UIStroke_143 = Instance.new("UIStroke")
G.UIStroke_143.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_143.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_143.Parent = G.Frame_227

-- TextLabel_99 (TextLabel)
G.TextLabel_99 = Instance.new("TextLabel")
G.TextLabel_99.BackgroundTransparency = 1
G.TextLabel_99.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_99.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_99.ZIndex = 5
G.TextLabel_99.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_99.Text = "Skin Changer"
G.TextLabel_99.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_99.TextSize = 11
G.TextLabel_99.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_99.Parent = G.Frame_227

-- Frame_228 (Frame)
G.Frame_228 = Instance.new("Frame")
G.Frame_228.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_228.BackgroundTransparency = 0.5
G.Frame_228.BorderSizePixel = 0
G.Frame_228.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_228.Size = UDim2.new(0, 65, 0, 1)
G.Frame_228.Visible = false
G.Frame_228.ZIndex = 5
G.Frame_228.Parent = G.Frame_227

-- KwAccentBar_31 (Frame)
G.KwAccentBar_31 = Instance.new("Frame")
G.KwAccentBar_31.Name = "KwAccentBar"
G.KwAccentBar_31.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_31.BackgroundTransparency = 1
G.KwAccentBar_31.BorderSizePixel = 0
G.KwAccentBar_31.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_31.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_31.ZIndex = 6
G.KwAccentBar_31.Parent = G.Frame_227

-- UICorner_236 (UICorner)
G.UICorner_236 = Instance.new("UICorner")
G.UICorner_236.CornerRadius = UDim.new(0, 2)
G.UICorner_236.Parent = G.KwAccentBar_31

-- Frame_229 (Frame)
G.Frame_229 = Instance.new("Frame")
G.Frame_229.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_229.BackgroundTransparency = 0.5
G.Frame_229.BorderSizePixel = 0
G.Frame_229.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_229.Size = UDim2.new(0, 44, 0, 22)
G.Frame_229.ZIndex = 6
G.Frame_229.Parent = G.Frame_227

-- UICorner_237 (UICorner)
G.UICorner_237 = Instance.new("UICorner")
G.UICorner_237.CornerRadius = UDim.new(1, 0)
G.UICorner_237.Parent = G.Frame_229

-- UIStroke_144 (UIStroke)
G.UIStroke_144 = Instance.new("UIStroke")
G.UIStroke_144.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_144.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_144.Transparency = 0.30000001192092896
G.UIStroke_144.Parent = G.Frame_229

-- Frame_230 (Frame)
G.Frame_230 = Instance.new("Frame")
G.Frame_230.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_230.BackgroundTransparency = 0.5
G.Frame_230.BorderSizePixel = 0
G.Frame_230.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_230.Size = UDim2.new(0, 14, 0, 14)
G.Frame_230.ZIndex = 7
G.Frame_230.Parent = G.Frame_229

-- UICorner_238 (UICorner)
G.UICorner_238 = Instance.new("UICorner")
G.UICorner_238.CornerRadius = UDim.new(1, 0)
G.UICorner_238.Parent = G.Frame_230

-- TextButton_90 (TextButton)
G.TextButton_90 = Instance.new("TextButton")
G.TextButton_90.BackgroundTransparency = 1
G.TextButton_90.Position = UDim2.new(1, -68, 0, 0)
G.TextButton_90.Selectable = false
G.TextButton_90.Size = UDim2.new(0, 68, 1, 0)
G.TextButton_90.ZIndex = 10
G.TextButton_90.Text = ""
G.TextButton_90.Parent = G.Frame_227

-- TextButton_91 (TextButton)
G.TextButton_91 = Instance.new("TextButton")
G.TextButton_91.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_91.BackgroundTransparency = 0.5
G.TextButton_91.BorderSizePixel = 0
G.TextButton_91.Position = UDim2.new(1, -96, 0.5, -11)
G.TextButton_91.Selectable = false
G.TextButton_91.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_91.ZIndex = 12
G.TextButton_91.AutoButtonColor = false
G.TextButton_91.Text = ""
G.TextButton_91.Parent = G.Frame_227

-- UICorner_239 (UICorner)
G.UICorner_239 = Instance.new("UICorner")
G.UICorner_239.CornerRadius = UDim.new(0, 6)
G.UICorner_239.Parent = G.TextButton_91

-- UIStroke_145 (UIStroke)
G.UIStroke_145 = Instance.new("UIStroke")
G.UIStroke_145.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_145.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_145.Parent = G.TextButton_91

-- TextLabel_100 (TextLabel)
G.TextLabel_100 = Instance.new("TextLabel")
G.TextLabel_100.BackgroundTransparency = 1
G.TextLabel_100.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_100.ZIndex = 20
G.TextLabel_100.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_100.Text = "▼"
G.TextLabel_100.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_100.TextSize = 15
G.TextLabel_100.Parent = G.TextButton_91

-- Frame_231 (Frame)
G.Frame_231 = Instance.new("Frame")
G.Frame_231.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_231.BorderSizePixel = 0
G.Frame_231.ClipsDescendants = true
G.Frame_231.LayoutOrder = 62
G.Frame_231.Size = UDim2.new(1, 0, 0, 40)
G.Frame_231.ZIndex = 4
G.Frame_231.Parent = G.Page_Visual

-- UICorner_240 (UICorner)
G.UICorner_240 = Instance.new("UICorner")
G.UICorner_240.CornerRadius = UDim.new(0, 10)
G.UICorner_240.Parent = G.Frame_231

-- UIStroke_146 (UIStroke)
G.UIStroke_146 = Instance.new("UIStroke")
G.UIStroke_146.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_146.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_146.Parent = G.Frame_231

-- TextLabel_101 (TextLabel)
G.TextLabel_101 = Instance.new("TextLabel")
G.TextLabel_101.BackgroundTransparency = 1
G.TextLabel_101.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_101.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_101.ZIndex = 5
G.TextLabel_101.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_101.Text = "Bat Skin"
G.TextLabel_101.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_101.TextSize = 11
G.TextLabel_101.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_101.Parent = G.Frame_231

-- Frame_232 (Frame)
G.Frame_232 = Instance.new("Frame")
G.Frame_232.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_232.BackgroundTransparency = 0.5
G.Frame_232.BorderSizePixel = 0
G.Frame_232.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_232.Size = UDim2.new(0, 40, 0, 1)
G.Frame_232.Visible = false
G.Frame_232.ZIndex = 5
G.Frame_232.Parent = G.Frame_231

-- KwAccentBar_32 (Frame)
G.KwAccentBar_32 = Instance.new("Frame")
G.KwAccentBar_32.Name = "KwAccentBar"
G.KwAccentBar_32.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_32.BackgroundTransparency = 1
G.KwAccentBar_32.BorderSizePixel = 0
G.KwAccentBar_32.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_32.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_32.ZIndex = 6
G.KwAccentBar_32.Parent = G.Frame_231

-- UICorner_241 (UICorner)
G.UICorner_241 = Instance.new("UICorner")
G.UICorner_241.CornerRadius = UDim.new(0, 2)
G.UICorner_241.Parent = G.KwAccentBar_32

-- Frame_233 (Frame)
G.Frame_233 = Instance.new("Frame")
G.Frame_233.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_233.BackgroundTransparency = 0.5
G.Frame_233.BorderSizePixel = 0
G.Frame_233.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_233.Size = UDim2.new(0, 44, 0, 22)
G.Frame_233.ZIndex = 6
G.Frame_233.Parent = G.Frame_231

-- UICorner_242 (UICorner)
G.UICorner_242 = Instance.new("UICorner")
G.UICorner_242.CornerRadius = UDim.new(1, 0)
G.UICorner_242.Parent = G.Frame_233

-- UIStroke_147 (UIStroke)
G.UIStroke_147 = Instance.new("UIStroke")
G.UIStroke_147.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_147.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_147.Transparency = 0.30000001192092896
G.UIStroke_147.Parent = G.Frame_233

-- Frame_234 (Frame)
G.Frame_234 = Instance.new("Frame")
G.Frame_234.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_234.BackgroundTransparency = 0.5
G.Frame_234.BorderSizePixel = 0
G.Frame_234.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_234.Size = UDim2.new(0, 14, 0, 14)
G.Frame_234.ZIndex = 7
G.Frame_234.Parent = G.Frame_233

-- UICorner_243 (UICorner)
G.UICorner_243 = Instance.new("UICorner")
G.UICorner_243.CornerRadius = UDim.new(1, 0)
G.UICorner_243.Parent = G.Frame_234

-- TextButton_92 (TextButton)
G.TextButton_92 = Instance.new("TextButton")
G.TextButton_92.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_92.BackgroundTransparency = 0.5
G.TextButton_92.BorderSizePixel = 0
G.TextButton_92.Position = UDim2.new(1, -96, 0.5, -11)
G.TextButton_92.Selectable = false
G.TextButton_92.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_92.ZIndex = 12
G.TextButton_92.AutoButtonColor = false
G.TextButton_92.Text = ""
G.TextButton_92.Parent = G.Frame_231

-- UICorner_244 (UICorner)
G.UICorner_244 = Instance.new("UICorner")
G.UICorner_244.CornerRadius = UDim.new(0, 6)
G.UICorner_244.Parent = G.TextButton_92

-- UIStroke_148 (UIStroke)
G.UIStroke_148 = Instance.new("UIStroke")
G.UIStroke_148.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_148.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_148.Parent = G.TextButton_92

-- TextLabel_102 (TextLabel)
G.TextLabel_102 = Instance.new("TextLabel")
G.TextLabel_102.BackgroundTransparency = 1
G.TextLabel_102.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_102.ZIndex = 20
G.TextLabel_102.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_102.Text = "▼"
G.TextLabel_102.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_102.TextSize = 15
G.TextLabel_102.Parent = G.TextButton_92

-- TextButton_93 (TextButton)
G.TextButton_93 = Instance.new("TextButton")
G.TextButton_93.BackgroundTransparency = 1
G.TextButton_93.Position = UDim2.new(1, -68, 0, 0)
G.TextButton_93.Selectable = false
G.TextButton_93.Size = UDim2.new(0, 68, 1, 0)
G.TextButton_93.ZIndex = 10
G.TextButton_93.Text = ""
G.TextButton_93.Parent = G.Frame_231

-- Frame_235 (Frame)
G.Frame_235 = Instance.new("Frame")
G.Frame_235.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_235.BorderSizePixel = 0
G.Frame_235.ClipsDescendants = true
G.Frame_235.LayoutOrder = 63
G.Frame_235.Size = UDim2.new(1, 0, 0, 40)
G.Frame_235.Visible = false
G.Frame_235.ZIndex = 4
G.Frame_235.Parent = G.Page_Visual

-- UICorner_245 (UICorner)
G.UICorner_245 = Instance.new("UICorner")
G.UICorner_245.CornerRadius = UDim.new(0, 10)
G.UICorner_245.Parent = G.Frame_235

-- UIStroke_149 (UIStroke)
G.UIStroke_149 = Instance.new("UIStroke")
G.UIStroke_149.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_149.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_149.Parent = G.Frame_235

-- TextLabel_103 (TextLabel)
G.TextLabel_103 = Instance.new("TextLabel")
G.TextLabel_103.BackgroundTransparency = 1
G.TextLabel_103.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_103.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_103.ZIndex = 5
G.TextLabel_103.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_103.Text = "Bat Outfit"
G.TextLabel_103.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_103.TextSize = 11
G.TextLabel_103.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_103.Parent = G.Frame_235

-- Frame_236 (Frame)
G.Frame_236 = Instance.new("Frame")
G.Frame_236.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_236.BackgroundTransparency = 0.5
G.Frame_236.BorderSizePixel = 0
G.Frame_236.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_236.Size = UDim2.new(0, 47, 0, 1)
G.Frame_236.Visible = false
G.Frame_236.ZIndex = 5
G.Frame_236.Parent = G.Frame_235

-- TextButton_94 (TextButton)
G.TextButton_94 = Instance.new("TextButton")
G.TextButton_94.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.TextButton_94.BackgroundTransparency = 0.5
G.TextButton_94.BorderSizePixel = 0
G.TextButton_94.Position = UDim2.new(1, -136, 0.5, -11)
G.TextButton_94.Selectable = false
G.TextButton_94.Size = UDim2.new(0, 124, 0, 22)
G.TextButton_94.ZIndex = 9
G.TextButton_94.AutoButtonColor = false
G.TextButton_94.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_94.Text = "Open Bat Skin"
G.TextButton_94.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_94.TextSize = 11
G.TextButton_94.Parent = G.Frame_235

-- UICorner_246 (UICorner)
G.UICorner_246 = Instance.new("UICorner")
G.UICorner_246.Parent = G.TextButton_94

-- UIStroke_150 (UIStroke)
G.UIStroke_150 = Instance.new("UIStroke")
G.UIStroke_150.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_150.Transparency = 0.44999998807907104
G.UIStroke_150.Parent = G.TextButton_94

-- Frame_237 (Frame)
G.Frame_237 = Instance.new("Frame")
G.Frame_237.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_237.BorderSizePixel = 0
G.Frame_237.ClipsDescendants = true
G.Frame_237.LayoutOrder = 64
G.Frame_237.Size = UDim2.new(1, 0, 0, 40)
G.Frame_237.ZIndex = 4
G.Frame_237.Parent = G.Page_Visual

-- UICorner_247 (UICorner)
G.UICorner_247 = Instance.new("UICorner")
G.UICorner_247.CornerRadius = UDim.new(0, 10)
G.UICorner_247.Parent = G.Frame_237

-- UIStroke_151 (UIStroke)
G.UIStroke_151 = Instance.new("UIStroke")
G.UIStroke_151.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_151.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_151.Parent = G.Frame_237

-- TextLabel_104 (TextLabel)
G.TextLabel_104 = Instance.new("TextLabel")
G.TextLabel_104.BackgroundTransparency = 1
G.TextLabel_104.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_104.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_104.ZIndex = 5
G.TextLabel_104.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_104.Text = "Medusa Skin"
G.TextLabel_104.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_104.TextSize = 11
G.TextLabel_104.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_104.Parent = G.Frame_237

-- Frame_238 (Frame)
G.Frame_238 = Instance.new("Frame")
G.Frame_238.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_238.BackgroundTransparency = 0.5
G.Frame_238.BorderSizePixel = 0
G.Frame_238.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_238.Size = UDim2.new(0, 61, 0, 1)
G.Frame_238.Visible = false
G.Frame_238.ZIndex = 5
G.Frame_238.Parent = G.Frame_237

-- KwAccentBar_33 (Frame)
G.KwAccentBar_33 = Instance.new("Frame")
G.KwAccentBar_33.Name = "KwAccentBar"
G.KwAccentBar_33.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_33.BackgroundTransparency = 1
G.KwAccentBar_33.BorderSizePixel = 0
G.KwAccentBar_33.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_33.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_33.ZIndex = 6
G.KwAccentBar_33.Parent = G.Frame_237

-- UICorner_248 (UICorner)
G.UICorner_248 = Instance.new("UICorner")
G.UICorner_248.CornerRadius = UDim.new(0, 2)
G.UICorner_248.Parent = G.KwAccentBar_33

-- Frame_239 (Frame)
G.Frame_239 = Instance.new("Frame")
G.Frame_239.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_239.BackgroundTransparency = 0.5
G.Frame_239.BorderSizePixel = 0
G.Frame_239.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_239.Size = UDim2.new(0, 44, 0, 22)
G.Frame_239.ZIndex = 6
G.Frame_239.Parent = G.Frame_237

-- UICorner_249 (UICorner)
G.UICorner_249 = Instance.new("UICorner")
G.UICorner_249.CornerRadius = UDim.new(1, 0)
G.UICorner_249.Parent = G.Frame_239

-- UIStroke_152 (UIStroke)
G.UIStroke_152 = Instance.new("UIStroke")
G.UIStroke_152.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_152.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_152.Transparency = 0.30000001192092896
G.UIStroke_152.Parent = G.Frame_239

-- Frame_240 (Frame)
G.Frame_240 = Instance.new("Frame")
G.Frame_240.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_240.BackgroundTransparency = 0.5
G.Frame_240.BorderSizePixel = 0
G.Frame_240.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_240.Size = UDim2.new(0, 14, 0, 14)
G.Frame_240.ZIndex = 7
G.Frame_240.Parent = G.Frame_239

-- UICorner_250 (UICorner)
G.UICorner_250 = Instance.new("UICorner")
G.UICorner_250.CornerRadius = UDim.new(1, 0)
G.UICorner_250.Parent = G.Frame_240

-- TextButton_95 (TextButton)
G.TextButton_95 = Instance.new("TextButton")
G.TextButton_95.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.TextButton_95.BackgroundTransparency = 0.5
G.TextButton_95.BorderSizePixel = 0
G.TextButton_95.Position = UDim2.new(1, -134, 0.5, -11)
G.TextButton_95.Selectable = false
G.TextButton_95.Size = UDim2.new(0, 70, 0, 22)
G.TextButton_95.Visible = false
G.TextButton_95.ZIndex = 9
G.TextButton_95.AutoButtonColor = false
G.TextButton_95.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_95.Text = "Outfit 1"
G.TextButton_95.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_95.TextSize = 11
G.TextButton_95.Parent = G.Frame_237

-- UICorner_251 (UICorner)
G.UICorner_251 = Instance.new("UICorner")
G.UICorner_251.Parent = G.TextButton_95

-- UIStroke_153 (UIStroke)
G.UIStroke_153 = Instance.new("UIStroke")
G.UIStroke_153.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_153.Transparency = 0.44999998807907104
G.UIStroke_153.Parent = G.TextButton_95

-- TextButton_96 (TextButton)
G.TextButton_96 = Instance.new("TextButton")
G.TextButton_96.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_96.BackgroundTransparency = 0.5
G.TextButton_96.BorderSizePixel = 0
G.TextButton_96.Position = UDim2.new(1, -96, 0.5, -11)
G.TextButton_96.Selectable = false
G.TextButton_96.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_96.ZIndex = 12
G.TextButton_96.AutoButtonColor = false
G.TextButton_96.Text = ""
G.TextButton_96.Parent = G.Frame_237

-- UICorner_252 (UICorner)
G.UICorner_252 = Instance.new("UICorner")
G.UICorner_252.CornerRadius = UDim.new(0, 6)
G.UICorner_252.Parent = G.TextButton_96

-- UIStroke_154 (UIStroke)
G.UIStroke_154 = Instance.new("UIStroke")
G.UIStroke_154.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_154.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_154.Parent = G.TextButton_96

-- TextLabel_105 (TextLabel)
G.TextLabel_105 = Instance.new("TextLabel")
G.TextLabel_105.BackgroundTransparency = 1
G.TextLabel_105.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_105.ZIndex = 20
G.TextLabel_105.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_105.Text = "▼"
G.TextLabel_105.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_105.TextSize = 15
G.TextLabel_105.Parent = G.TextButton_96

-- TextButton_97 (TextButton)
G.TextButton_97 = Instance.new("TextButton")
G.TextButton_97.BackgroundTransparency = 1
G.TextButton_97.Position = UDim2.new(1, -68, 0, 0)
G.TextButton_97.Selectable = false
G.TextButton_97.Size = UDim2.new(0, 68, 1, 0)
G.TextButton_97.ZIndex = 10
G.TextButton_97.Text = ""
G.TextButton_97.Parent = G.Frame_237

-- Frame_241 (Frame)
G.Frame_241 = Instance.new("Frame")
G.Frame_241.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_241.BorderSizePixel = 0
G.Frame_241.ClipsDescendants = true
G.Frame_241.LayoutOrder = 64
G.Frame_241.Size = UDim2.new(1, 0, 0, 40)
G.Frame_241.Visible = false
G.Frame_241.ZIndex = 4
G.Frame_241.Parent = G.Page_Visual

-- UICorner_253 (UICorner)
G.UICorner_253 = Instance.new("UICorner")
G.UICorner_253.CornerRadius = UDim.new(0, 10)
G.UICorner_253.Parent = G.Frame_241

-- UIStroke_155 (UIStroke)
G.UIStroke_155 = Instance.new("UIStroke")
G.UIStroke_155.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_155.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_155.Parent = G.Frame_241

-- TextLabel_106 (TextLabel)
G.TextLabel_106 = Instance.new("TextLabel")
G.TextLabel_106.BackgroundTransparency = 1
G.TextLabel_106.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_106.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_106.ZIndex = 5
G.TextLabel_106.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_106.Text = "Medusa Outfit"
G.TextLabel_106.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_106.TextSize = 11
G.TextLabel_106.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_106.Parent = G.Frame_241

-- Frame_242 (Frame)
G.Frame_242 = Instance.new("Frame")
G.Frame_242.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_242.BackgroundTransparency = 0.5
G.Frame_242.BorderSizePixel = 0
G.Frame_242.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_242.Size = UDim2.new(0, 68, 0, 1)
G.Frame_242.Visible = false
G.Frame_242.ZIndex = 5
G.Frame_242.Parent = G.Frame_241

-- TextButton_98 (TextButton)
G.TextButton_98 = Instance.new("TextButton")
G.TextButton_98.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.TextButton_98.BackgroundTransparency = 0.5
G.TextButton_98.BorderSizePixel = 0
G.TextButton_98.Position = UDim2.new(1, -152, 0.5, -11)
G.TextButton_98.Selectable = false
G.TextButton_98.Size = UDim2.new(0, 140, 0, 22)
G.TextButton_98.ZIndex = 9
G.TextButton_98.AutoButtonColor = false
G.TextButton_98.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_98.Text = "Open Medusa Skin"
G.TextButton_98.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_98.TextSize = 11
G.TextButton_98.Parent = G.Frame_241

-- UICorner_254 (UICorner)
G.UICorner_254 = Instance.new("UICorner")
G.UICorner_254.Parent = G.TextButton_98

-- UIStroke_156 (UIStroke)
G.UIStroke_156 = Instance.new("UIStroke")
G.UIStroke_156.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_156.Transparency = 0.44999998807907104
G.UIStroke_156.Parent = G.TextButton_98

-- Frame_243 (Frame)
G.Frame_243 = Instance.new("Frame")
G.Frame_243.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_243.BorderSizePixel = 0
G.Frame_243.ClipsDescendants = true
G.Frame_243.LayoutOrder = 61
G.Frame_243.Size = UDim2.new(1, 0, 0, 40)
G.Frame_243.Visible = false
G.Frame_243.ZIndex = 4
G.Frame_243.Parent = G.Page_Visual

-- UICorner_255 (UICorner)
G.UICorner_255 = Instance.new("UICorner")
G.UICorner_255.CornerRadius = UDim.new(0, 10)
G.UICorner_255.Parent = G.Frame_243

-- UIStroke_157 (UIStroke)
G.UIStroke_157 = Instance.new("UIStroke")
G.UIStroke_157.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_157.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_157.Parent = G.Frame_243

-- TextLabel_107 (TextLabel)
G.TextLabel_107 = Instance.new("TextLabel")
G.TextLabel_107.BackgroundTransparency = 1
G.TextLabel_107.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_107.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_107.ZIndex = 5
G.TextLabel_107.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_107.Text = "Skin Changer Outfit"
G.TextLabel_107.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_107.TextSize = 11
G.TextLabel_107.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_107.Parent = G.Frame_243

-- Frame_244 (Frame)
G.Frame_244 = Instance.new("Frame")
G.Frame_244.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_244.BackgroundTransparency = 0.5
G.Frame_244.BorderSizePixel = 0
G.Frame_244.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_244.Size = UDim2.new(0, 95, 0, 1)
G.Frame_244.Visible = false
G.Frame_244.ZIndex = 5
G.Frame_244.Parent = G.Frame_243

-- TextButton_99 (TextButton)
G.TextButton_99 = Instance.new("TextButton")
G.TextButton_99.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.TextButton_99.BackgroundTransparency = 0.5
G.TextButton_99.BorderSizePixel = 0
G.TextButton_99.Position = UDim2.new(1, -152, 0.5, -11)
G.TextButton_99.Selectable = false
G.TextButton_99.Size = UDim2.new(0, 140, 0, 22)
G.TextButton_99.ZIndex = 9
G.TextButton_99.AutoButtonColor = false
G.TextButton_99.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_99.Text = "Open Skin Changer"
G.TextButton_99.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_99.TextSize = 11
G.TextButton_99.Parent = G.Frame_243

-- UICorner_256 (UICorner)
G.UICorner_256 = Instance.new("UICorner")
G.UICorner_256.Parent = G.TextButton_99

-- UIStroke_158 (UIStroke)
G.UIStroke_158 = Instance.new("UIStroke")
G.UIStroke_158.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_158.Transparency = 0.44999998807907104
G.UIStroke_158.Parent = G.TextButton_99

-- Frame_245 (Frame)
G.Frame_245 = Instance.new("Frame")
G.Frame_245.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_245.BorderSizePixel = 0
G.Frame_245.ClipsDescendants = true
G.Frame_245.LayoutOrder = 65
G.Frame_245.Size = UDim2.new(1, 0, 0, 40)
G.Frame_245.ZIndex = 4
G.Frame_245.Parent = G.Page_Visual

-- UICorner_257 (UICorner)
G.UICorner_257 = Instance.new("UICorner")
G.UICorner_257.CornerRadius = UDim.new(0, 10)
G.UICorner_257.Parent = G.Frame_245

-- UIStroke_159 (UIStroke)
G.UIStroke_159 = Instance.new("UIStroke")
G.UIStroke_159.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_159.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_159.Parent = G.Frame_245

-- TextLabel_108 (TextLabel)
G.TextLabel_108 = Instance.new("TextLabel")
G.TextLabel_108.BackgroundTransparency = 1
G.TextLabel_108.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_108.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_108.ZIndex = 5
G.TextLabel_108.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_108.Text = "Custom Cursor"
G.TextLabel_108.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_108.TextSize = 11
G.TextLabel_108.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_108.Parent = G.Frame_245

-- Frame_246 (Frame)
G.Frame_246 = Instance.new("Frame")
G.Frame_246.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_246.BackgroundTransparency = 0.5
G.Frame_246.BorderSizePixel = 0
G.Frame_246.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_246.Size = UDim2.new(0, 71, 0, 1)
G.Frame_246.Visible = false
G.Frame_246.ZIndex = 5
G.Frame_246.Parent = G.Frame_245

-- KwAccentBar_34 (Frame)
G.KwAccentBar_34 = Instance.new("Frame")
G.KwAccentBar_34.Name = "KwAccentBar"
G.KwAccentBar_34.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_34.BackgroundTransparency = 1
G.KwAccentBar_34.BorderSizePixel = 0
G.KwAccentBar_34.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_34.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_34.ZIndex = 6
G.KwAccentBar_34.Parent = G.Frame_245

-- UICorner_258 (UICorner)
G.UICorner_258 = Instance.new("UICorner")
G.UICorner_258.CornerRadius = UDim.new(0, 2)
G.UICorner_258.Parent = G.KwAccentBar_34

-- Frame_247 (Frame)
G.Frame_247 = Instance.new("Frame")
G.Frame_247.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_247.BackgroundTransparency = 0.5
G.Frame_247.BorderSizePixel = 0
G.Frame_247.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_247.Size = UDim2.new(0, 44, 0, 22)
G.Frame_247.ZIndex = 6
G.Frame_247.Parent = G.Frame_245

-- UICorner_259 (UICorner)
G.UICorner_259 = Instance.new("UICorner")
G.UICorner_259.CornerRadius = UDim.new(1, 0)
G.UICorner_259.Parent = G.Frame_247

-- UIStroke_160 (UIStroke)
G.UIStroke_160 = Instance.new("UIStroke")
G.UIStroke_160.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_160.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_160.Transparency = 0.30000001192092896
G.UIStroke_160.Parent = G.Frame_247

-- Frame_248 (Frame)
G.Frame_248 = Instance.new("Frame")
G.Frame_248.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_248.BackgroundTransparency = 0.5
G.Frame_248.BorderSizePixel = 0
G.Frame_248.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_248.Size = UDim2.new(0, 14, 0, 14)
G.Frame_248.ZIndex = 7
G.Frame_248.Parent = G.Frame_247

-- UICorner_260 (UICorner)
G.UICorner_260 = Instance.new("UICorner")
G.UICorner_260.CornerRadius = UDim.new(1, 0)
G.UICorner_260.Parent = G.Frame_248

-- TextButton_100 (TextButton)
G.TextButton_100 = Instance.new("TextButton")
G.TextButton_100.BackgroundTransparency = 1
G.TextButton_100.Selectable = false
G.TextButton_100.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_100.ZIndex = 10
G.TextButton_100.Text = ""
G.TextButton_100.Parent = G.Frame_245

-- TextButton_101 (TextButton)
G.TextButton_101 = Instance.new("TextButton")
G.TextButton_101.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_101.BackgroundTransparency = 0.5
G.TextButton_101.BorderSizePixel = 0
G.TextButton_101.Position = UDim2.new(1, -96, 0.5, -11)
G.TextButton_101.Selectable = false
G.TextButton_101.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_101.ZIndex = 12
G.TextButton_101.AutoButtonColor = false
G.TextButton_101.Text = ""
G.TextButton_101.Parent = G.Frame_245

-- UICorner_261 (UICorner)
G.UICorner_261 = Instance.new("UICorner")
G.UICorner_261.CornerRadius = UDim.new(0, 6)
G.UICorner_261.Parent = G.TextButton_101

-- UIStroke_161 (UIStroke)
G.UIStroke_161 = Instance.new("UIStroke")
G.UIStroke_161.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_161.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_161.Parent = G.TextButton_101

-- TextLabel_109 (TextLabel)
G.TextLabel_109 = Instance.new("TextLabel")
G.TextLabel_109.BackgroundTransparency = 1
G.TextLabel_109.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_109.ZIndex = 20
G.TextLabel_109.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_109.Text = "▼"
G.TextLabel_109.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_109.TextSize = 15
G.TextLabel_109.Parent = G.TextButton_101

-- Frame_249 (Frame)
G.Frame_249 = Instance.new("Frame")
G.Frame_249.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_249.BorderSizePixel = 0
G.Frame_249.ClipsDescendants = true
G.Frame_249.LayoutOrder = 66
G.Frame_249.Size = UDim2.new(1, 0, 0, 40)
G.Frame_249.Visible = false
G.Frame_249.ZIndex = 4
G.Frame_249.Parent = G.Page_Visual

-- UICorner_262 (UICorner)
G.UICorner_262 = Instance.new("UICorner")
G.UICorner_262.CornerRadius = UDim.new(0, 10)
G.UICorner_262.Parent = G.Frame_249

-- UIStroke_162 (UIStroke)
G.UIStroke_162 = Instance.new("UIStroke")
G.UIStroke_162.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_162.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_162.Parent = G.Frame_249

-- TextLabel_110 (TextLabel)
G.TextLabel_110 = Instance.new("TextLabel")
G.TextLabel_110.BackgroundTransparency = 1
G.TextLabel_110.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_110.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_110.ZIndex = 5
G.TextLabel_110.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_110.Text = "Cursor Skin"
G.TextLabel_110.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_110.TextSize = 11
G.TextLabel_110.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_110.Parent = G.Frame_249

-- Frame_250 (Frame)
G.Frame_250 = Instance.new("Frame")
G.Frame_250.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_250.BackgroundTransparency = 0.5
G.Frame_250.BorderSizePixel = 0
G.Frame_250.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_250.Size = UDim2.new(0, 55, 0, 1)
G.Frame_250.Visible = false
G.Frame_250.ZIndex = 5
G.Frame_250.Parent = G.Frame_249

-- TextButton_102 (TextButton)
G.TextButton_102 = Instance.new("TextButton")
G.TextButton_102.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.TextButton_102.BackgroundTransparency = 0.5
G.TextButton_102.BorderSizePixel = 0
G.TextButton_102.Position = UDim2.new(1, -136, 0.5, -11)
G.TextButton_102.Selectable = false
G.TextButton_102.Size = UDim2.new(0, 124, 0, 22)
G.TextButton_102.ZIndex = 9
G.TextButton_102.AutoButtonColor = false
G.TextButton_102.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_102.Text = "Open Cursor Skin"
G.TextButton_102.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_102.TextSize = 11
G.TextButton_102.Parent = G.Frame_249

-- UICorner_263 (UICorner)
G.UICorner_263 = Instance.new("UICorner")
G.UICorner_263.Parent = G.TextButton_102

-- UIStroke_163 (UIStroke)
G.UIStroke_163 = Instance.new("UIStroke")
G.UIStroke_163.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_163.Transparency = 0.44999998807907104
G.UIStroke_163.Parent = G.TextButton_102

-- Frame_251 (Frame)
G.Frame_251 = Instance.new("Frame")
G.Frame_251.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_251.BorderSizePixel = 0
G.Frame_251.ClipsDescendants = true
G.Frame_251.LayoutOrder = 67
G.Frame_251.Size = UDim2.new(1, 0, 0, 40)
G.Frame_251.Visible = false
G.Frame_251.ZIndex = 4
G.Frame_251.Parent = G.Page_Visual

-- UICorner_264 (UICorner)
G.UICorner_264 = Instance.new("UICorner")
G.UICorner_264.CornerRadius = UDim.new(0, 10)
G.UICorner_264.Parent = G.Frame_251

-- UIStroke_164 (UIStroke)
G.UIStroke_164 = Instance.new("UIStroke")
G.UIStroke_164.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_164.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_164.Parent = G.Frame_251

-- TextLabel_111 (TextLabel)
G.TextLabel_111 = Instance.new("TextLabel")
G.TextLabel_111.BackgroundTransparency = 1
G.TextLabel_111.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_111.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_111.ZIndex = 5
G.TextLabel_111.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_111.Text = "Cursor Color"
G.TextLabel_111.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_111.TextSize = 11
G.TextLabel_111.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_111.Parent = G.Frame_251

-- Frame_252 (Frame)
G.Frame_252 = Instance.new("Frame")
G.Frame_252.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_252.BackgroundTransparency = 0.5
G.Frame_252.BorderSizePixel = 0
G.Frame_252.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_252.Size = UDim2.new(0, 60, 0, 1)
G.Frame_252.Visible = false
G.Frame_252.ZIndex = 5
G.Frame_252.Parent = G.Frame_251

-- TextButton_103 (TextButton)
G.TextButton_103 = Instance.new("TextButton")
G.TextButton_103.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.TextButton_103.BackgroundTransparency = 0.5
G.TextButton_103.BorderSizePixel = 0
G.TextButton_103.Position = UDim2.new(1, -136, 0.5, -11)
G.TextButton_103.Selectable = false
G.TextButton_103.Size = UDim2.new(0, 124, 0, 22)
G.TextButton_103.ZIndex = 9
G.TextButton_103.AutoButtonColor = false
G.TextButton_103.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_103.Text = "Open Cursor Color"
G.TextButton_103.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_103.TextSize = 11
G.TextButton_103.Parent = G.Frame_251

-- UICorner_265 (UICorner)
G.UICorner_265 = Instance.new("UICorner")
G.UICorner_265.Parent = G.TextButton_103

-- UIStroke_165 (UIStroke)
G.UIStroke_165 = Instance.new("UIStroke")
G.UIStroke_165.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_165.Transparency = 0.44999998807907104
G.UIStroke_165.Parent = G.TextButton_103

-- Frame_253 (Frame)
G.Frame_253 = Instance.new("Frame")
G.Frame_253.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_253.BorderSizePixel = 0
G.Frame_253.ClipsDescendants = true
G.Frame_253.LayoutOrder = 68
G.Frame_253.Size = UDim2.new(1, 0, 0, 100)
G.Frame_253.Visible = false
G.Frame_253.ZIndex = 4
G.Frame_253.Parent = G.Page_Visual

-- UICorner_266 (UICorner)
G.UICorner_266 = Instance.new("UICorner")
G.UICorner_266.CornerRadius = UDim.new(0, 10)
G.UICorner_266.Parent = G.Frame_253

-- UIStroke_166 (UIStroke)
G.UIStroke_166 = Instance.new("UIStroke")
G.UIStroke_166.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_166.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_166.Parent = G.Frame_253

-- TextLabel_112 (TextLabel)
G.TextLabel_112 = Instance.new("TextLabel")
G.TextLabel_112.BackgroundTransparency = 1
G.TextLabel_112.Position = UDim2.new(0, 0, 0, 8)
G.TextLabel_112.Size = UDim2.new(1, 0, 0, 22)
G.TextLabel_112.ZIndex = 5
G.TextLabel_112.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_112.Text = "CURSOR SIZE"
G.TextLabel_112.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_112.TextSize = 15
G.TextLabel_112.Parent = G.Frame_253

-- Frame_254 (Frame)
G.Frame_254 = Instance.new("Frame")
G.Frame_254.BackgroundColor3 = Color3.fromRGB(34, 78, 140)
G.Frame_254.BackgroundTransparency = 0.5
G.Frame_254.BorderSizePixel = 0
G.Frame_254.Position = UDim2.new(0, 22, 0, 46)
G.Frame_254.Size = UDim2.new(1, -44, 0, 12)
G.Frame_254.ZIndex = 5
G.Frame_254.Parent = G.Frame_253

-- UICorner_267 (UICorner)
G.UICorner_267 = Instance.new("UICorner")
G.UICorner_267.CornerRadius = UDim.new(1, 0)
G.UICorner_267.Parent = G.Frame_254

-- Frame_255 (Frame)
G.Frame_255 = Instance.new("Frame")
G.Frame_255.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_255.BackgroundTransparency = 0.5
G.Frame_255.BorderSizePixel = 0
G.Frame_255.Size = UDim2.new(0.10000000149011612, 0, 1, 0)
G.Frame_255.ZIndex = 6
G.Frame_255.Parent = G.Frame_254

-- UICorner_268 (UICorner)
G.UICorner_268 = Instance.new("UICorner")
G.UICorner_268.CornerRadius = UDim.new(1, 0)
G.UICorner_268.Parent = G.Frame_255

-- Frame_256 (Frame)
G.Frame_256 = Instance.new("Frame")
G.Frame_256.AnchorPoint = Vector2.new(0.5, 0.5)
G.Frame_256.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_256.BackgroundTransparency = 0.5
G.Frame_256.BorderSizePixel = 0
G.Frame_256.Position = UDim2.new(0.10000000149011612, 0, 0.5, 0)
G.Frame_256.Size = UDim2.new(0, 26, 0, 26)
G.Frame_256.ZIndex = 8
G.Frame_256.Parent = G.Frame_254

-- UICorner_269 (UICorner)
G.UICorner_269 = Instance.new("UICorner")
G.UICorner_269.CornerRadius = UDim.new(1, 0)
G.UICorner_269.Parent = G.Frame_256

-- UIStroke_167 (UIStroke)
G.UIStroke_167 = Instance.new("UIStroke")
G.UIStroke_167.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_167.Color = Color3.fromRGB(255, 255, 255)
G.UIStroke_167.Thickness = 2.5
G.UIStroke_167.Parent = G.Frame_256

-- TextLabel_113 (TextLabel)
G.TextLabel_113 = Instance.new("TextLabel")
G.TextLabel_113.BackgroundTransparency = 1
G.TextLabel_113.Position = UDim2.new(0, 0, 0, 72)
G.TextLabel_113.Size = UDim2.new(1, 0, 0, 22)
G.TextLabel_113.ZIndex = 5
G.TextLabel_113.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_113.Text = "75%"
G.TextLabel_113.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_113.TextSize = 16
G.TextLabel_113.Parent = G.Frame_253

-- TextButton_104 (TextButton)
G.TextButton_104 = Instance.new("TextButton")
G.TextButton_104.BackgroundTransparency = 1
G.TextButton_104.Position = UDim2.new(0, 12, 0, 30)
G.TextButton_104.Selectable = false
G.TextButton_104.Size = UDim2.new(1, -24, 0, 44)
G.TextButton_104.ZIndex = 9
G.TextButton_104.AutoButtonColor = false
G.TextButton_104.Text = ""
G.TextButton_104.Parent = G.Frame_253

-- Frame_257 (Frame)
G.Frame_257 = Instance.new("Frame")
G.Frame_257.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_257.BorderSizePixel = 0
G.Frame_257.ClipsDescendants = true
G.Frame_257.LayoutOrder = 69
G.Frame_257.Size = UDim2.new(1, 0, 0, 40)
G.Frame_257.Visible = false
G.Frame_257.ZIndex = 4
G.Frame_257.Parent = G.Page_Visual

-- UICorner_270 (UICorner)
G.UICorner_270 = Instance.new("UICorner")
G.UICorner_270.CornerRadius = UDim.new(0, 10)
G.UICorner_270.Parent = G.Frame_257

-- UIStroke_168 (UIStroke)
G.UIStroke_168 = Instance.new("UIStroke")
G.UIStroke_168.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_168.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_168.Parent = G.Frame_257

-- TextLabel_114 (TextLabel)
G.TextLabel_114 = Instance.new("TextLabel")
G.TextLabel_114.BackgroundTransparency = 1
G.TextLabel_114.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_114.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_114.ZIndex = 5
G.TextLabel_114.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_114.Text = "Cursor Trail"
G.TextLabel_114.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_114.TextSize = 11
G.TextLabel_114.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_114.Parent = G.Frame_257

-- Frame_258 (Frame)
G.Frame_258 = Instance.new("Frame")
G.Frame_258.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_258.BackgroundTransparency = 0.5
G.Frame_258.BorderSizePixel = 0
G.Frame_258.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_258.Size = UDim2.new(0, 55, 0, 1)
G.Frame_258.Visible = false
G.Frame_258.ZIndex = 5
G.Frame_258.Parent = G.Frame_257

-- KwAccentBar_35 (Frame)
G.KwAccentBar_35 = Instance.new("Frame")
G.KwAccentBar_35.Name = "KwAccentBar"
G.KwAccentBar_35.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_35.BackgroundTransparency = 1
G.KwAccentBar_35.BorderSizePixel = 0
G.KwAccentBar_35.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_35.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_35.ZIndex = 6
G.KwAccentBar_35.Parent = G.Frame_257

-- UICorner_271 (UICorner)
G.UICorner_271 = Instance.new("UICorner")
G.UICorner_271.CornerRadius = UDim.new(0, 2)
G.UICorner_271.Parent = G.KwAccentBar_35

-- Frame_259 (Frame)
G.Frame_259 = Instance.new("Frame")
G.Frame_259.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_259.BackgroundTransparency = 0.5
G.Frame_259.BorderSizePixel = 0
G.Frame_259.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_259.Size = UDim2.new(0, 44, 0, 22)
G.Frame_259.ZIndex = 6
G.Frame_259.Parent = G.Frame_257

-- UICorner_272 (UICorner)
G.UICorner_272 = Instance.new("UICorner")
G.UICorner_272.CornerRadius = UDim.new(1, 0)
G.UICorner_272.Parent = G.Frame_259

-- UIStroke_169 (UIStroke)
G.UIStroke_169 = Instance.new("UIStroke")
G.UIStroke_169.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_169.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_169.Transparency = 0.30000001192092896
G.UIStroke_169.Parent = G.Frame_259

-- Frame_260 (Frame)
G.Frame_260 = Instance.new("Frame")
G.Frame_260.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_260.BackgroundTransparency = 0.5
G.Frame_260.BorderSizePixel = 0
G.Frame_260.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_260.Size = UDim2.new(0, 14, 0, 14)
G.Frame_260.ZIndex = 7
G.Frame_260.Parent = G.Frame_259

-- UICorner_273 (UICorner)
G.UICorner_273 = Instance.new("UICorner")
G.UICorner_273.CornerRadius = UDim.new(1, 0)
G.UICorner_273.Parent = G.Frame_260

-- TextButton_105 (TextButton)
G.TextButton_105 = Instance.new("TextButton")
G.TextButton_105.BackgroundTransparency = 1
G.TextButton_105.Selectable = false
G.TextButton_105.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_105.ZIndex = 10
G.TextButton_105.Text = ""
G.TextButton_105.Parent = G.Frame_257

-- Page_Animations (Frame)
G.Page_Animations = Instance.new("Frame")
G.Page_Animations.Name = "Page_Animations"
G.Page_Animations.AutomaticSize = Enum.AutomaticSize.Y
G.Page_Animations.BackgroundTransparency = 1
G.Page_Animations.BorderSizePixel = 0
G.Page_Animations.LayoutOrder = 4001
G.Page_Animations.Size = UDim2.new(1, 0, 0, 0)
G.Page_Animations.Visible = false
G.Page_Animations.ZIndex = 3
G.Page_Animations.Parent = G.ScrollingFrame

-- UIListLayout_7 (UIListLayout)
G.UIListLayout_7 = Instance.new("UIListLayout")
G.UIListLayout_7.Padding = UDim.new(0, 10)
G.UIListLayout_7.SortOrder = Enum.SortOrder.LayoutOrder
G.UIListLayout_7.Parent = G.Page_Animations

-- UIPadding_7 (UIPadding)
G.UIPadding_7 = Instance.new("UIPadding")
G.UIPadding_7.PaddingLeft = UDim.new(0, 12)
G.UIPadding_7.PaddingRight = UDim.new(0, 12)
G.UIPadding_7.PaddingTop = UDim.new(0, 10)
G.UIPadding_7.Parent = G.Page_Animations

-- Frame_261 (Frame)
G.Frame_261 = Instance.new("Frame")
G.Frame_261.BackgroundTransparency = 1
G.Frame_261.BorderSizePixel = 0
G.Frame_261.Size = UDim2.new(1, 0, 0, 42)
G.Frame_261.Parent = G.Page_Animations

-- TextLabel_115 (TextLabel)
G.TextLabel_115 = Instance.new("TextLabel")
G.TextLabel_115.BackgroundTransparency = 1
G.TextLabel_115.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_115.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_115.ZIndex = 4
G.TextLabel_115.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_115.Text = "ANIMATIONS"
G.TextLabel_115.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_115.TextSize = 12
G.TextLabel_115.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_115.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_115.Parent = G.Frame_261

-- Frame_262 (Frame)
G.Frame_262 = Instance.new("Frame")
G.Frame_262.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_262.BackgroundTransparency = 0.85000002384185791
G.Frame_262.BorderSizePixel = 0
G.Frame_262.Position = UDim2.new(0, 0, 0, 38)
G.Frame_262.Size = UDim2.new(1, 0, 0, 1)
G.Frame_262.ZIndex = 3
G.Frame_262.Parent = G.Frame_261

-- Frame_263 (Frame)
G.Frame_263 = Instance.new("Frame")
G.Frame_263.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_263.BorderSizePixel = 0
G.Frame_263.LayoutOrder = 1
G.Frame_263.Size = UDim2.new(1, 0, 0, 62)
G.Frame_263.ZIndex = 4
G.Frame_263.Parent = G.Page_Animations

-- UICorner_274 (UICorner)
G.UICorner_274 = Instance.new("UICorner")
G.UICorner_274.CornerRadius = UDim.new(0, 12)
G.UICorner_274.Parent = G.Frame_263

-- UIStroke_170 (UIStroke)
G.UIStroke_170 = Instance.new("UIStroke")
G.UIStroke_170.Color = Color3.fromRGB(35, 35, 45)
G.UIStroke_170.Transparency = 0.40000000596046448
G.UIStroke_170.Parent = G.Frame_263

-- TextLabel_116 (TextLabel)
G.TextLabel_116 = Instance.new("TextLabel")
G.TextLabel_116.BackgroundTransparency = 1
G.TextLabel_116.Position = UDim2.new(0, 12, 0, 8)
G.TextLabel_116.Size = UDim2.new(0.69999998807907104, 0, 0, 16)
G.TextLabel_116.ZIndex = 5
G.TextLabel_116.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_116.Text = "Anim Pack"
G.TextLabel_116.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_116.TextSize = 11
G.TextLabel_116.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_116.Parent = G.Frame_263

-- Frame_264 (Frame)
G.Frame_264 = Instance.new("Frame")
G.Frame_264.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_264.BackgroundTransparency = 0.5
G.Frame_264.BorderSizePixel = 0
G.Frame_264.Position = UDim2.new(0, 12, 0, 26)
G.Frame_264.Size = UDim2.new(0, 52, 0, 1)
G.Frame_264.Visible = false
G.Frame_264.ZIndex = 5
G.Frame_264.Parent = G.Frame_263

-- TextLabel_117 (TextLabel)
G.TextLabel_117 = Instance.new("TextLabel")
G.TextLabel_117.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextLabel_117.BorderSizePixel = 0
G.TextLabel_117.Position = UDim2.new(0, 54, 1, -34)
G.TextLabel_117.Size = UDim2.new(1, -108, 0, 26)
G.TextLabel_117.ZIndex = 6
G.TextLabel_117.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_117.Text = "OFF"
G.TextLabel_117.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_117.TextSize = 11
G.TextLabel_117.Parent = G.Frame_263

-- UICorner_275 (UICorner)
G.UICorner_275 = Instance.new("UICorner")
G.UICorner_275.CornerRadius = UDim.new(0, 6)
G.UICorner_275.Parent = G.TextLabel_117

-- UIStroke_171 (UIStroke)
G.UIStroke_171 = Instance.new("UIStroke")
G.UIStroke_171.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_171.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_171.Parent = G.TextLabel_117

-- TextButton_106 (TextButton)
G.TextButton_106 = Instance.new("TextButton")
G.TextButton_106.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_106.BackgroundTransparency = 0.5
G.TextButton_106.BorderSizePixel = 0
G.TextButton_106.Position = UDim2.new(0, 12, 1, -34)
G.TextButton_106.Selectable = false
G.TextButton_106.Size = UDim2.new(0, 34, 0, 26)
G.TextButton_106.ZIndex = 7
G.TextButton_106.AutoButtonColor = false
G.TextButton_106.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_106.Text = "<"
G.TextButton_106.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_106.TextSize = 11
G.TextButton_106.Parent = G.Frame_263

-- UICorner_276 (UICorner)
G.UICorner_276 = Instance.new("UICorner")
G.UICorner_276.CornerRadius = UDim.new(0, 6)
G.UICorner_276.Parent = G.TextButton_106

-- UIStroke_172 (UIStroke)
G.UIStroke_172 = Instance.new("UIStroke")
G.UIStroke_172.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_172.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_172.Parent = G.TextButton_106

-- TextButton_107 (TextButton)
G.TextButton_107 = Instance.new("TextButton")
G.TextButton_107.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_107.BackgroundTransparency = 0.5
G.TextButton_107.BorderSizePixel = 0
G.TextButton_107.Position = UDim2.new(1, -46, 1, -34)
G.TextButton_107.Selectable = false
G.TextButton_107.Size = UDim2.new(0, 34, 0, 26)
G.TextButton_107.ZIndex = 7
G.TextButton_107.AutoButtonColor = false
G.TextButton_107.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_107.Text = ">"
G.TextButton_107.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_107.TextSize = 11
G.TextButton_107.Parent = G.Frame_263

-- UICorner_277 (UICorner)
G.UICorner_277 = Instance.new("UICorner")
G.UICorner_277.CornerRadius = UDim.new(0, 6)
G.UICorner_277.Parent = G.TextButton_107

-- UIStroke_173 (UIStroke)
G.UIStroke_173 = Instance.new("UIStroke")
G.UIStroke_173.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_173.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_173.Parent = G.TextButton_107

-- Frame_265 (Frame)
G.Frame_265 = Instance.new("Frame")
G.Frame_265.BackgroundTransparency = 1
G.Frame_265.BorderSizePixel = 0
G.Frame_265.LayoutOrder = 2
G.Frame_265.Size = UDim2.new(1, 0, 0, 42)
G.Frame_265.Parent = G.Page_Animations

-- TextLabel_118 (TextLabel)
G.TextLabel_118 = Instance.new("TextLabel")
G.TextLabel_118.BackgroundTransparency = 1
G.TextLabel_118.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_118.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_118.ZIndex = 4
G.TextLabel_118.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_118.Text = "INTERFACE"
G.TextLabel_118.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_118.TextSize = 12
G.TextLabel_118.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_118.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_118.Parent = G.Frame_265

-- Frame_266 (Frame)
G.Frame_266 = Instance.new("Frame")
G.Frame_266.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_266.BackgroundTransparency = 0.85000002384185791
G.Frame_266.BorderSizePixel = 0
G.Frame_266.Position = UDim2.new(0, 0, 0, 38)
G.Frame_266.Size = UDim2.new(1, 0, 0, 1)
G.Frame_266.ZIndex = 3
G.Frame_266.Parent = G.Frame_265

-- Frame_267 (Frame)
G.Frame_267 = Instance.new("Frame")
G.Frame_267.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_267.BorderSizePixel = 0
G.Frame_267.ClipsDescendants = true
G.Frame_267.LayoutOrder = 5
G.Frame_267.Size = UDim2.new(1, 0, 0, 40)
G.Frame_267.ZIndex = 4
G.Frame_267.Parent = G.Page_Animations

-- UICorner_278 (UICorner)
G.UICorner_278 = Instance.new("UICorner")
G.UICorner_278.CornerRadius = UDim.new(0, 10)
G.UICorner_278.Parent = G.Frame_267

-- UIStroke_174 (UIStroke)
G.UIStroke_174 = Instance.new("UIStroke")
G.UIStroke_174.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_174.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_174.Parent = G.Frame_267

-- TextLabel_119 (TextLabel)
G.TextLabel_119 = Instance.new("TextLabel")
G.TextLabel_119.BackgroundTransparency = 1
G.TextLabel_119.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_119.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_119.ZIndex = 5
G.TextLabel_119.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_119.Text = "Lock UI"
G.TextLabel_119.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_119.TextSize = 11
G.TextLabel_119.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_119.Parent = G.Frame_267

-- Frame_268 (Frame)
G.Frame_268 = Instance.new("Frame")
G.Frame_268.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_268.BackgroundTransparency = 0.5
G.Frame_268.BorderSizePixel = 0
G.Frame_268.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_268.Size = UDim2.new(0, 36, 0, 1)
G.Frame_268.Visible = false
G.Frame_268.ZIndex = 5
G.Frame_268.Parent = G.Frame_267

-- KwAccentBar_36 (Frame)
G.KwAccentBar_36 = Instance.new("Frame")
G.KwAccentBar_36.Name = "KwAccentBar"
G.KwAccentBar_36.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_36.BorderSizePixel = 0
G.KwAccentBar_36.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_36.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_36.ZIndex = 6
G.KwAccentBar_36.Parent = G.Frame_267

-- UICorner_279 (UICorner)
G.UICorner_279 = Instance.new("UICorner")
G.UICorner_279.CornerRadius = UDim.new(0, 2)
G.UICorner_279.Parent = G.KwAccentBar_36

-- Frame_269 (Frame)
G.Frame_269 = Instance.new("Frame")
G.Frame_269.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_269.BackgroundTransparency = 0.5
G.Frame_269.BorderSizePixel = 0
G.Frame_269.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_269.Size = UDim2.new(0, 44, 0, 22)
G.Frame_269.ZIndex = 6
G.Frame_269.Parent = G.Frame_267

-- UICorner_280 (UICorner)
G.UICorner_280 = Instance.new("UICorner")
G.UICorner_280.CornerRadius = UDim.new(1, 0)
G.UICorner_280.Parent = G.Frame_269

-- UIStroke_175 (UIStroke)
G.UIStroke_175 = Instance.new("UIStroke")
G.UIStroke_175.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_175.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_175.Transparency = 1
G.UIStroke_175.Parent = G.Frame_269

-- Frame_270 (Frame)
G.Frame_270 = Instance.new("Frame")
G.Frame_270.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_270.BackgroundTransparency = 0.5
G.Frame_270.BorderSizePixel = 0
G.Frame_270.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_270.Size = UDim2.new(0, 14, 0, 14)
G.Frame_270.ZIndex = 7
G.Frame_270.Parent = G.Frame_269

-- UICorner_281 (UICorner)
G.UICorner_281 = Instance.new("UICorner")
G.UICorner_281.CornerRadius = UDim.new(1, 0)
G.UICorner_281.Parent = G.Frame_270

-- TextButton_108 (TextButton)
G.TextButton_108 = Instance.new("TextButton")
G.TextButton_108.BackgroundTransparency = 1
G.TextButton_108.Selectable = false
G.TextButton_108.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_108.ZIndex = 8
G.TextButton_108.Text = ""
G.TextButton_108.Parent = G.Frame_267

-- PressPop_31 (UIScale)
G.PressPop_31 = Instance.new("UIScale")
G.PressPop_31.Name = "PressPop"
G.PressPop_31.Parent = G.Frame_267

-- Frame_271 (Frame)
G.Frame_271 = Instance.new("Frame")
G.Frame_271.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_271.BorderSizePixel = 0
G.Frame_271.LayoutOrder = 6
G.Frame_271.Size = UDim2.new(1, 0, 0, 62)
G.Frame_271.ZIndex = 4
G.Frame_271.Parent = G.Page_Animations

-- UICorner_282 (UICorner)
G.UICorner_282 = Instance.new("UICorner")
G.UICorner_282.CornerRadius = UDim.new(0, 12)
G.UICorner_282.Parent = G.Frame_271

-- UIStroke_176 (UIStroke)
G.UIStroke_176 = Instance.new("UIStroke")
G.UIStroke_176.Color = Color3.fromRGB(35, 35, 45)
G.UIStroke_176.Transparency = 0.40000000596046448
G.UIStroke_176.Parent = G.Frame_271

-- TextLabel_120 (TextLabel)
G.TextLabel_120 = Instance.new("TextLabel")
G.TextLabel_120.BackgroundTransparency = 1
G.TextLabel_120.Position = UDim2.new(0, 12, 0, 8)
G.TextLabel_120.Size = UDim2.new(0.69999998807907104, 0, 0, 16)
G.TextLabel_120.ZIndex = 5
G.TextLabel_120.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_120.Text = "Intro Song"
G.TextLabel_120.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_120.TextSize = 11
G.TextLabel_120.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_120.Parent = G.Frame_271

-- Frame_272 (Frame)
G.Frame_272 = Instance.new("Frame")
G.Frame_272.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_272.BackgroundTransparency = 0.5
G.Frame_272.BorderSizePixel = 0
G.Frame_272.Position = UDim2.new(0, 12, 0, 26)
G.Frame_272.Size = UDim2.new(0, 51, 0, 1)
G.Frame_272.Visible = false
G.Frame_272.ZIndex = 5
G.Frame_272.Parent = G.Frame_271

-- TextLabel_121 (TextLabel)
G.TextLabel_121 = Instance.new("TextLabel")
G.TextLabel_121.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextLabel_121.BorderSizePixel = 0
G.TextLabel_121.Position = UDim2.new(0, 54, 1, -34)
G.TextLabel_121.Size = UDim2.new(1, -108, 0, 26)
G.TextLabel_121.ZIndex = 6
G.TextLabel_121.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_121.Text = "SONG 1"
G.TextLabel_121.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_121.TextSize = 11
G.TextLabel_121.Parent = G.Frame_271

-- UICorner_283 (UICorner)
G.UICorner_283 = Instance.new("UICorner")
G.UICorner_283.CornerRadius = UDim.new(0, 6)
G.UICorner_283.Parent = G.TextLabel_121

-- UIStroke_177 (UIStroke)
G.UIStroke_177 = Instance.new("UIStroke")
G.UIStroke_177.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_177.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_177.Parent = G.TextLabel_121

-- TextButton_109 (TextButton)
G.TextButton_109 = Instance.new("TextButton")
G.TextButton_109.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_109.BackgroundTransparency = 0.5
G.TextButton_109.BorderSizePixel = 0
G.TextButton_109.Position = UDim2.new(0, 12, 1, -34)
G.TextButton_109.Selectable = false
G.TextButton_109.Size = UDim2.new(0, 34, 0, 26)
G.TextButton_109.ZIndex = 7
G.TextButton_109.AutoButtonColor = false
G.TextButton_109.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_109.Text = "<"
G.TextButton_109.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_109.TextSize = 11
G.TextButton_109.Parent = G.Frame_271

-- UICorner_284 (UICorner)
G.UICorner_284 = Instance.new("UICorner")
G.UICorner_284.CornerRadius = UDim.new(0, 6)
G.UICorner_284.Parent = G.TextButton_109

-- UIStroke_178 (UIStroke)
G.UIStroke_178 = Instance.new("UIStroke")
G.UIStroke_178.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_178.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_178.Parent = G.TextButton_109

-- TextButton_110 (TextButton)
G.TextButton_110 = Instance.new("TextButton")
G.TextButton_110.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_110.BackgroundTransparency = 0.5
G.TextButton_110.BorderSizePixel = 0
G.TextButton_110.Position = UDim2.new(1, -46, 1, -34)
G.TextButton_110.Selectable = false
G.TextButton_110.Size = UDim2.new(0, 34, 0, 26)
G.TextButton_110.ZIndex = 7
G.TextButton_110.AutoButtonColor = false
G.TextButton_110.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_110.Text = ">"
G.TextButton_110.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_110.TextSize = 11
G.TextButton_110.Parent = G.Frame_271

-- UICorner_285 (UICorner)
G.UICorner_285 = Instance.new("UICorner")
G.UICorner_285.CornerRadius = UDim.new(0, 6)
G.UICorner_285.Parent = G.TextButton_110

-- UIStroke_179 (UIStroke)
G.UIStroke_179 = Instance.new("UIStroke")
G.UIStroke_179.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_179.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_179.Parent = G.TextButton_110

-- Frame_273 (Frame)
G.Frame_273 = Instance.new("Frame")
G.Frame_273.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_273.BorderSizePixel = 0
G.Frame_273.ClipsDescendants = true
G.Frame_273.LayoutOrder = 7
G.Frame_273.Size = UDim2.new(1, 0, 0, 40)
G.Frame_273.ZIndex = 4
G.Frame_273.Parent = G.Page_Animations

-- UICorner_286 (UICorner)
G.UICorner_286 = Instance.new("UICorner")
G.UICorner_286.CornerRadius = UDim.new(0, 10)
G.UICorner_286.Parent = G.Frame_273

-- UIStroke_180 (UIStroke)
G.UIStroke_180 = Instance.new("UIStroke")
G.UIStroke_180.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_180.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_180.Parent = G.Frame_273

-- TextLabel_122 (TextLabel)
G.TextLabel_122 = Instance.new("TextLabel")
G.TextLabel_122.BackgroundTransparency = 1
G.TextLabel_122.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_122.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_122.ZIndex = 5
G.TextLabel_122.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_122.Text = "Skip Intro"
G.TextLabel_122.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_122.TextSize = 11
G.TextLabel_122.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_122.Parent = G.Frame_273

-- Frame_274 (Frame)
G.Frame_274 = Instance.new("Frame")
G.Frame_274.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_274.BackgroundTransparency = 0.5
G.Frame_274.BorderSizePixel = 0
G.Frame_274.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_274.Size = UDim2.new(0, 47, 0, 1)
G.Frame_274.Visible = false
G.Frame_274.ZIndex = 5
G.Frame_274.Parent = G.Frame_273

-- KwAccentBar_37 (Frame)
G.KwAccentBar_37 = Instance.new("Frame")
G.KwAccentBar_37.Name = "KwAccentBar"
G.KwAccentBar_37.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_37.BorderSizePixel = 0
G.KwAccentBar_37.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_37.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_37.ZIndex = 6
G.KwAccentBar_37.Parent = G.Frame_273

-- UICorner_287 (UICorner)
G.UICorner_287 = Instance.new("UICorner")
G.UICorner_287.CornerRadius = UDim.new(0, 2)
G.UICorner_287.Parent = G.KwAccentBar_37

-- Frame_275 (Frame)
G.Frame_275 = Instance.new("Frame")
G.Frame_275.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_275.BackgroundTransparency = 0.5
G.Frame_275.BorderSizePixel = 0
G.Frame_275.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_275.Size = UDim2.new(0, 44, 0, 22)
G.Frame_275.ZIndex = 6
G.Frame_275.Parent = G.Frame_273

-- UICorner_288 (UICorner)
G.UICorner_288 = Instance.new("UICorner")
G.UICorner_288.CornerRadius = UDim.new(1, 0)
G.UICorner_288.Parent = G.Frame_275

-- UIStroke_181 (UIStroke)
G.UIStroke_181 = Instance.new("UIStroke")
G.UIStroke_181.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_181.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_181.Transparency = 1
G.UIStroke_181.Parent = G.Frame_275

-- Frame_276 (Frame)
G.Frame_276 = Instance.new("Frame")
G.Frame_276.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_276.BackgroundTransparency = 0.5
G.Frame_276.BorderSizePixel = 0
G.Frame_276.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_276.Size = UDim2.new(0, 14, 0, 14)
G.Frame_276.ZIndex = 7
G.Frame_276.Parent = G.Frame_275

-- UICorner_289 (UICorner)
G.UICorner_289 = Instance.new("UICorner")
G.UICorner_289.CornerRadius = UDim.new(1, 0)
G.UICorner_289.Parent = G.Frame_276

-- TextButton_111 (TextButton)
G.TextButton_111 = Instance.new("TextButton")
G.TextButton_111.BackgroundTransparency = 1
G.TextButton_111.Selectable = false
G.TextButton_111.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_111.ZIndex = 8
G.TextButton_111.Text = ""
G.TextButton_111.Parent = G.Frame_273

-- PressPop_32 (UIScale)
G.PressPop_32 = Instance.new("UIScale")
G.PressPop_32.Name = "PressPop"
G.PressPop_32.Parent = G.Frame_273

-- Frame_277 (Frame)
G.Frame_277 = Instance.new("Frame")
G.Frame_277.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_277.BorderSizePixel = 0
G.Frame_277.ClipsDescendants = true
G.Frame_277.LayoutOrder = 8
G.Frame_277.Size = UDim2.new(1, 0, 0, 40)
G.Frame_277.ZIndex = 4
G.Frame_277.Parent = G.Page_Animations

-- UICorner_290 (UICorner)
G.UICorner_290 = Instance.new("UICorner")
G.UICorner_290.CornerRadius = UDim.new(0, 10)
G.UICorner_290.Parent = G.Frame_277

-- UIStroke_182 (UIStroke)
G.UIStroke_182 = Instance.new("UIStroke")
G.UIStroke_182.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_182.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_182.Parent = G.Frame_277

-- TextLabel_123 (TextLabel)
G.TextLabel_123 = Instance.new("TextLabel")
G.TextLabel_123.BackgroundTransparency = 1
G.TextLabel_123.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_123.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_123.ZIndex = 5
G.TextLabel_123.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_123.Text = "UI Toggle Key"
G.TextLabel_123.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_123.TextSize = 11
G.TextLabel_123.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_123.Parent = G.Frame_277

-- Frame_278 (Frame)
G.Frame_278 = Instance.new("Frame")
G.Frame_278.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_278.BackgroundTransparency = 0.5
G.Frame_278.BorderSizePixel = 0
G.Frame_278.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_278.Size = UDim2.new(0, 65, 0, 1)
G.Frame_278.Visible = false
G.Frame_278.ZIndex = 5
G.Frame_278.Parent = G.Frame_277

-- Frame_279 (Frame)
G.Frame_279 = Instance.new("Frame")
G.Frame_279.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_279.BackgroundTransparency = 0.5
G.Frame_279.BorderSizePixel = 0
G.Frame_279.ClipsDescendants = true
G.Frame_279.Position = UDim2.new(1, -68, 0.5, -11)
G.Frame_279.Size = UDim2.new(0, 60, 0, 22)
G.Frame_279.ZIndex = 6
G.Frame_279.Parent = G.Frame_277

-- UICorner_291 (UICorner)
G.UICorner_291 = Instance.new("UICorner")
G.UICorner_291.CornerRadius = UDim.new(0, 10)
G.UICorner_291.Parent = G.Frame_279

-- TextLabel_124 (TextLabel)
G.TextLabel_124 = Instance.new("TextLabel")
G.TextLabel_124.BackgroundTransparency = 1
G.TextLabel_124.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_124.ZIndex = 7
G.TextLabel_124.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_124.Text = "-"
G.TextLabel_124.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_124.TextScaled = true
G.TextLabel_124.TextSize = 10
G.TextLabel_124.TextWrapped = true
G.TextLabel_124.Parent = G.Frame_279

-- UITextSizeConstraint_10 (UITextSizeConstraint)
G.UITextSizeConstraint_10 = Instance.new("UITextSizeConstraint")
G.UITextSizeConstraint_10.MaxTextSize = 10
G.UITextSizeConstraint_10.MinTextSize = 6
G.UITextSizeConstraint_10.Parent = G.TextLabel_124

-- TextButton_112 (TextButton)
G.TextButton_112 = Instance.new("TextButton")
G.TextButton_112.BackgroundTransparency = 1
G.TextButton_112.Selectable = false
G.TextButton_112.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_112.ZIndex = 8
G.TextButton_112.Text = ""
G.TextButton_112.Parent = G.Frame_279

-- Frame_280 (Frame)
G.Frame_280 = Instance.new("Frame")
G.Frame_280.BackgroundTransparency = 1
G.Frame_280.BorderSizePixel = 0
G.Frame_280.LayoutOrder = 10
G.Frame_280.Size = UDim2.new(1, 0, 0, 42)
G.Frame_280.Parent = G.Page_Animations

-- TextLabel_125 (TextLabel)
G.TextLabel_125 = Instance.new("TextLabel")
G.TextLabel_125.BackgroundTransparency = 1
G.TextLabel_125.Position = UDim2.new(0, 0, 0, 20)
G.TextLabel_125.Size = UDim2.new(1, 0, 0, 16)
G.TextLabel_125.ZIndex = 4
G.TextLabel_125.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_125.Text = "CUSTOM CONFIGURATION"
G.TextLabel_125.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_125.TextSize = 12
G.TextLabel_125.TextTruncate = Enum.TextTruncate.AtEnd
G.TextLabel_125.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_125.Parent = G.Frame_280

-- Frame_281 (Frame)
G.Frame_281 = Instance.new("Frame")
G.Frame_281.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_281.BackgroundTransparency = 0.85000002384185791
G.Frame_281.BorderSizePixel = 0
G.Frame_281.Position = UDim2.new(0, 0, 0, 38)
G.Frame_281.Size = UDim2.new(1, 0, 0, 1)
G.Frame_281.ZIndex = 3
G.Frame_281.Parent = G.Frame_280

-- Frame_282 (Frame)
G.Frame_282 = Instance.new("Frame")
G.Frame_282.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_282.BorderSizePixel = 0
G.Frame_282.ClipsDescendants = true
G.Frame_282.LayoutOrder = 12
G.Frame_282.Size = UDim2.new(1, 0, 0, 40)
G.Frame_282.ZIndex = 4
G.Frame_282.Parent = G.Page_Animations

-- UICorner_292 (UICorner)
G.UICorner_292 = Instance.new("UICorner")
G.UICorner_292.CornerRadius = UDim.new(0, 10)
G.UICorner_292.Parent = G.Frame_282

-- UIStroke_183 (UIStroke)
G.UIStroke_183 = Instance.new("UIStroke")
G.UIStroke_183.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_183.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_183.Parent = G.Frame_282

-- TextLabel_126 (TextLabel)
G.TextLabel_126 = Instance.new("TextLabel")
G.TextLabel_126.BackgroundTransparency = 1
G.TextLabel_126.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_126.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_126.ZIndex = 5
G.TextLabel_126.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_126.Text = "UI Size"
G.TextLabel_126.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_126.TextSize = 11
G.TextLabel_126.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_126.Parent = G.Frame_282

-- Frame_283 (Frame)
G.Frame_283 = Instance.new("Frame")
G.Frame_283.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_283.BackgroundTransparency = 0.5
G.Frame_283.BorderSizePixel = 0
G.Frame_283.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_283.Size = UDim2.new(0, 32, 0, 1)
G.Frame_283.Visible = false
G.Frame_283.ZIndex = 5
G.Frame_283.Parent = G.Frame_282

-- Frame_284 (Frame)
G.Frame_284 = Instance.new("Frame")
G.Frame_284.BackgroundTransparency = 1
G.Frame_284.Position = UDim2.new(1, -130, 0.5, -14)
G.Frame_284.Size = UDim2.new(0, 118, 0, 28)
G.Frame_284.ZIndex = 5
G.Frame_284.Parent = G.Frame_282

-- Frame_285 (Frame)
G.Frame_285 = Instance.new("Frame")
G.Frame_285.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_285.BackgroundTransparency = 0.5
G.Frame_285.BorderSizePixel = 0
G.Frame_285.Position = UDim2.new(0, 34, 0, 0)
G.Frame_285.Size = UDim2.new(0, 50, 0, 28)
G.Frame_285.ZIndex = 6
G.Frame_285.Parent = G.Frame_284

-- UICorner_293 (UICorner)
G.UICorner_293 = Instance.new("UICorner")
G.UICorner_293.Parent = G.Frame_285

-- UIStroke_184 (UIStroke)
G.UIStroke_184 = Instance.new("UIStroke")
G.UIStroke_184.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_184.Parent = G.Frame_285

-- TextLabel_127 (TextLabel)
G.TextLabel_127 = Instance.new("TextLabel")
G.TextLabel_127.BackgroundTransparency = 1
G.TextLabel_127.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_127.ZIndex = 7
G.TextLabel_127.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_127.Text = "0.75"
G.TextLabel_127.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_127.TextSize = 11
G.TextLabel_127.Parent = G.Frame_285

-- TextButton_113 (TextButton)
G.TextButton_113 = Instance.new("TextButton")
G.TextButton_113.BackgroundColor3 = Color3.fromRGB(19, 25, 39)
G.TextButton_113.BackgroundTransparency = 0.5
G.TextButton_113.BorderSizePixel = 0
G.TextButton_113.Selectable = false
G.TextButton_113.Size = UDim2.new(0, 28, 0, 28)
G.TextButton_113.ZIndex = 6
G.TextButton_113.AutoButtonColor = false
G.TextButton_113.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_113.Text = "-"
G.TextButton_113.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_113.TextSize = 14
G.TextButton_113.Parent = G.Frame_284

-- UICorner_294 (UICorner)
G.UICorner_294 = Instance.new("UICorner")
G.UICorner_294.Parent = G.TextButton_113

-- UIStroke_185 (UIStroke)
G.UIStroke_185 = Instance.new("UIStroke")
G.UIStroke_185.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_185.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_185.Parent = G.TextButton_113

-- TextButton_114 (TextButton)
G.TextButton_114 = Instance.new("TextButton")
G.TextButton_114.BackgroundColor3 = Color3.fromRGB(19, 25, 39)
G.TextButton_114.BackgroundTransparency = 0.5
G.TextButton_114.BorderSizePixel = 0
G.TextButton_114.Position = UDim2.new(0, 90, 0, 0)
G.TextButton_114.Selectable = false
G.TextButton_114.Size = UDim2.new(0, 28, 0, 28)
G.TextButton_114.ZIndex = 6
G.TextButton_114.AutoButtonColor = false
G.TextButton_114.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_114.Text = "+"
G.TextButton_114.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_114.TextSize = 14
G.TextButton_114.Parent = G.Frame_284

-- UICorner_295 (UICorner)
G.UICorner_295 = Instance.new("UICorner")
G.UICorner_295.Parent = G.TextButton_114

-- UIStroke_186 (UIStroke)
G.UIStroke_186 = Instance.new("UIStroke")
G.UIStroke_186.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_186.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_186.Parent = G.TextButton_114

-- Frame_286 (Frame)
G.Frame_286 = Instance.new("Frame")
G.Frame_286.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_286.BorderSizePixel = 0
G.Frame_286.ClipsDescendants = true
G.Frame_286.LayoutOrder = 13
G.Frame_286.Size = UDim2.new(1, 0, 0, 40)
G.Frame_286.ZIndex = 4
G.Frame_286.Parent = G.Page_Animations

-- UICorner_296 (UICorner)
G.UICorner_296 = Instance.new("UICorner")
G.UICorner_296.CornerRadius = UDim.new(0, 10)
G.UICorner_296.Parent = G.Frame_286

-- UIStroke_187 (UIStroke)
G.UIStroke_187 = Instance.new("UIStroke")
G.UIStroke_187.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_187.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_187.Parent = G.Frame_286

-- TextLabel_128 (TextLabel)
G.TextLabel_128 = Instance.new("TextLabel")
G.TextLabel_128.BackgroundTransparency = 1
G.TextLabel_128.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_128.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_128.ZIndex = 5
G.TextLabel_128.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_128.Text = "Steal Bar Scale"
G.TextLabel_128.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_128.TextSize = 11
G.TextLabel_128.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_128.Parent = G.Frame_286

-- Frame_287 (Frame)
G.Frame_287 = Instance.new("Frame")
G.Frame_287.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_287.BackgroundTransparency = 0.5
G.Frame_287.BorderSizePixel = 0
G.Frame_287.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_287.Size = UDim2.new(0, 71, 0, 1)
G.Frame_287.Visible = false
G.Frame_287.ZIndex = 5
G.Frame_287.Parent = G.Frame_286

-- Frame_288 (Frame)
G.Frame_288 = Instance.new("Frame")
G.Frame_288.BackgroundTransparency = 1
G.Frame_288.Position = UDim2.new(1, -130, 0.5, -14)
G.Frame_288.Size = UDim2.new(0, 118, 0, 28)
G.Frame_288.ZIndex = 5
G.Frame_288.Parent = G.Frame_286

-- Frame_289 (Frame)
G.Frame_289 = Instance.new("Frame")
G.Frame_289.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_289.BackgroundTransparency = 0.5
G.Frame_289.BorderSizePixel = 0
G.Frame_289.Position = UDim2.new(0, 34, 0, 0)
G.Frame_289.Size = UDim2.new(0, 50, 0, 28)
G.Frame_289.ZIndex = 6
G.Frame_289.Parent = G.Frame_288

-- UICorner_297 (UICorner)
G.UICorner_297 = Instance.new("UICorner")
G.UICorner_297.Parent = G.Frame_289

-- UIStroke_188 (UIStroke)
G.UIStroke_188 = Instance.new("UIStroke")
G.UIStroke_188.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_188.Parent = G.Frame_289

-- TextLabel_129 (TextLabel)
G.TextLabel_129 = Instance.new("TextLabel")
G.TextLabel_129.BackgroundTransparency = 1
G.TextLabel_129.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_129.ZIndex = 7
G.TextLabel_129.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_129.Text = "1.00"
G.TextLabel_129.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_129.TextSize = 11
G.TextLabel_129.Parent = G.Frame_289

-- TextButton_115 (TextButton)
G.TextButton_115 = Instance.new("TextButton")
G.TextButton_115.BackgroundColor3 = Color3.fromRGB(19, 25, 39)
G.TextButton_115.BackgroundTransparency = 0.5
G.TextButton_115.BorderSizePixel = 0
G.TextButton_115.Selectable = false
G.TextButton_115.Size = UDim2.new(0, 28, 0, 28)
G.TextButton_115.ZIndex = 6
G.TextButton_115.AutoButtonColor = false
G.TextButton_115.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_115.Text = "-"
G.TextButton_115.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_115.TextSize = 14
G.TextButton_115.Parent = G.Frame_288

-- UICorner_298 (UICorner)
G.UICorner_298 = Instance.new("UICorner")
G.UICorner_298.Parent = G.TextButton_115

-- UIStroke_189 (UIStroke)
G.UIStroke_189 = Instance.new("UIStroke")
G.UIStroke_189.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_189.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_189.Parent = G.TextButton_115

-- TextButton_116 (TextButton)
G.TextButton_116 = Instance.new("TextButton")
G.TextButton_116.BackgroundColor3 = Color3.fromRGB(19, 25, 39)
G.TextButton_116.BackgroundTransparency = 0.5
G.TextButton_116.BorderSizePixel = 0
G.TextButton_116.Position = UDim2.new(0, 90, 0, 0)
G.TextButton_116.Selectable = false
G.TextButton_116.Size = UDim2.new(0, 28, 0, 28)
G.TextButton_116.ZIndex = 6
G.TextButton_116.AutoButtonColor = false
G.TextButton_116.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_116.Text = "+"
G.TextButton_116.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_116.TextSize = 14
G.TextButton_116.Parent = G.Frame_288

-- UICorner_299 (UICorner)
G.UICorner_299 = Instance.new("UICorner")
G.UICorner_299.Parent = G.TextButton_116

-- UIStroke_190 (UIStroke)
G.UIStroke_190 = Instance.new("UIStroke")
G.UIStroke_190.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_190.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_190.Parent = G.TextButton_116

-- Frame_290 (Frame)
G.Frame_290 = Instance.new("Frame")
G.Frame_290.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_290.BorderSizePixel = 0
G.Frame_290.ClipsDescendants = true
G.Frame_290.LayoutOrder = 14
G.Frame_290.Size = UDim2.new(1, 0, 0, 40)
G.Frame_290.ZIndex = 4
G.Frame_290.Parent = G.Page_Animations

-- UICorner_300 (UICorner)
G.UICorner_300 = Instance.new("UICorner")
G.UICorner_300.CornerRadius = UDim.new(0, 10)
G.UICorner_300.Parent = G.Frame_290

-- UIStroke_191 (UIStroke)
G.UIStroke_191 = Instance.new("UIStroke")
G.UIStroke_191.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_191.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_191.Parent = G.Frame_290

-- TextLabel_130 (TextLabel)
G.TextLabel_130 = Instance.new("TextLabel")
G.TextLabel_130.BackgroundTransparency = 1
G.TextLabel_130.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_130.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_130.ZIndex = 5
G.TextLabel_130.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_130.Text = "Mobile Btn Size"
G.TextLabel_130.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_130.TextSize = 11
G.TextLabel_130.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_130.Parent = G.Frame_290

-- Frame_291 (Frame)
G.Frame_291 = Instance.new("Frame")
G.Frame_291.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_291.BackgroundTransparency = 0.5
G.Frame_291.BorderSizePixel = 0
G.Frame_291.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_291.Size = UDim2.new(0, 74, 0, 1)
G.Frame_291.Visible = false
G.Frame_291.ZIndex = 5
G.Frame_291.Parent = G.Frame_290

-- Frame_292 (Frame)
G.Frame_292 = Instance.new("Frame")
G.Frame_292.BackgroundTransparency = 1
G.Frame_292.Position = UDim2.new(1, -130, 0.5, -14)
G.Frame_292.Size = UDim2.new(0, 118, 0, 28)
G.Frame_292.ZIndex = 5
G.Frame_292.Parent = G.Frame_290

-- Frame_293 (Frame)
G.Frame_293 = Instance.new("Frame")
G.Frame_293.BackgroundColor3 = Color3.fromRGB(5, 8, 14)
G.Frame_293.BackgroundTransparency = 0.5
G.Frame_293.BorderSizePixel = 0
G.Frame_293.Position = UDim2.new(0, 34, 0, 0)
G.Frame_293.Size = UDim2.new(0, 50, 0, 28)
G.Frame_293.ZIndex = 6
G.Frame_293.Parent = G.Frame_292

-- UICorner_301 (UICorner)
G.UICorner_301 = Instance.new("UICorner")
G.UICorner_301.Parent = G.Frame_293

-- UIStroke_192 (UIStroke)
G.UIStroke_192 = Instance.new("UIStroke")
G.UIStroke_192.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_192.Parent = G.Frame_293

-- TextLabel_131 (TextLabel)
G.TextLabel_131 = Instance.new("TextLabel")
G.TextLabel_131.BackgroundTransparency = 1
G.TextLabel_131.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_131.ZIndex = 7
G.TextLabel_131.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_131.Text = "1.25"
G.TextLabel_131.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_131.TextSize = 11
G.TextLabel_131.Parent = G.Frame_293

-- TextButton_117 (TextButton)
G.TextButton_117 = Instance.new("TextButton")
G.TextButton_117.BackgroundColor3 = Color3.fromRGB(19, 25, 39)
G.TextButton_117.BackgroundTransparency = 0.5
G.TextButton_117.BorderSizePixel = 0
G.TextButton_117.Selectable = false
G.TextButton_117.Size = UDim2.new(0, 28, 0, 28)
G.TextButton_117.ZIndex = 6
G.TextButton_117.AutoButtonColor = false
G.TextButton_117.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_117.Text = "-"
G.TextButton_117.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_117.TextSize = 14
G.TextButton_117.Parent = G.Frame_292

-- UICorner_302 (UICorner)
G.UICorner_302 = Instance.new("UICorner")
G.UICorner_302.Parent = G.TextButton_117

-- UIStroke_193 (UIStroke)
G.UIStroke_193 = Instance.new("UIStroke")
G.UIStroke_193.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_193.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_193.Parent = G.TextButton_117

-- TextButton_118 (TextButton)
G.TextButton_118 = Instance.new("TextButton")
G.TextButton_118.BackgroundColor3 = Color3.fromRGB(19, 25, 39)
G.TextButton_118.BackgroundTransparency = 0.5
G.TextButton_118.BorderSizePixel = 0
G.TextButton_118.Position = UDim2.new(0, 90, 0, 0)
G.TextButton_118.Selectable = false
G.TextButton_118.Size = UDim2.new(0, 28, 0, 28)
G.TextButton_118.ZIndex = 6
G.TextButton_118.AutoButtonColor = false
G.TextButton_118.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_118.Text = "+"
G.TextButton_118.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_118.TextSize = 14
G.TextButton_118.Parent = G.Frame_292

-- UICorner_303 (UICorner)
G.UICorner_303 = Instance.new("UICorner")
G.UICorner_303.Parent = G.TextButton_118

-- UIStroke_194 (UIStroke)
G.UIStroke_194 = Instance.new("UIStroke")
G.UIStroke_194.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_194.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_194.Parent = G.TextButton_118

-- Frame_294 (Frame)
G.Frame_294 = Instance.new("Frame")
G.Frame_294.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_294.BorderSizePixel = 0
G.Frame_294.ClipsDescendants = true
G.Frame_294.LayoutOrder = 15
G.Frame_294.Size = UDim2.new(1, 0, 0, 40)
G.Frame_294.ZIndex = 4
G.Frame_294.Parent = G.Page_Animations

-- UICorner_304 (UICorner)
G.UICorner_304 = Instance.new("UICorner")
G.UICorner_304.CornerRadius = UDim.new(0, 10)
G.UICorner_304.Parent = G.Frame_294

-- UIStroke_195 (UIStroke)
G.UIStroke_195 = Instance.new("UIStroke")
G.UIStroke_195.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_195.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_195.Parent = G.Frame_294

-- TextLabel_132 (TextLabel)
G.TextLabel_132 = Instance.new("TextLabel")
G.TextLabel_132.BackgroundTransparency = 1
G.TextLabel_132.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_132.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_132.ZIndex = 5
G.TextLabel_132.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_132.Text = "Hide Mobile Buttons"
G.TextLabel_132.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_132.TextSize = 11
G.TextLabel_132.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_132.Parent = G.Frame_294

-- Frame_295 (Frame)
G.Frame_295 = Instance.new("Frame")
G.Frame_295.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_295.BackgroundTransparency = 0.5
G.Frame_295.BorderSizePixel = 0
G.Frame_295.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_295.Size = UDim2.new(0, 98, 0, 1)
G.Frame_295.Visible = false
G.Frame_295.ZIndex = 5
G.Frame_295.Parent = G.Frame_294

-- KwAccentBar_38 (Frame)
G.KwAccentBar_38 = Instance.new("Frame")
G.KwAccentBar_38.Name = "KwAccentBar"
G.KwAccentBar_38.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_38.BackgroundTransparency = 1
G.KwAccentBar_38.BorderSizePixel = 0
G.KwAccentBar_38.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_38.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_38.ZIndex = 6
G.KwAccentBar_38.Parent = G.Frame_294

-- UICorner_305 (UICorner)
G.UICorner_305 = Instance.new("UICorner")
G.UICorner_305.CornerRadius = UDim.new(0, 2)
G.UICorner_305.Parent = G.KwAccentBar_38

-- Frame_296 (Frame)
G.Frame_296 = Instance.new("Frame")
G.Frame_296.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_296.BackgroundTransparency = 0.5
G.Frame_296.BorderSizePixel = 0
G.Frame_296.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_296.Size = UDim2.new(0, 44, 0, 22)
G.Frame_296.ZIndex = 6
G.Frame_296.Parent = G.Frame_294

-- UICorner_306 (UICorner)
G.UICorner_306 = Instance.new("UICorner")
G.UICorner_306.CornerRadius = UDim.new(1, 0)
G.UICorner_306.Parent = G.Frame_296

-- UIStroke_196 (UIStroke)
G.UIStroke_196 = Instance.new("UIStroke")
G.UIStroke_196.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_196.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_196.Transparency = 0.30000001192092896
G.UIStroke_196.Parent = G.Frame_296

-- Frame_297 (Frame)
G.Frame_297 = Instance.new("Frame")
G.Frame_297.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_297.BackgroundTransparency = 0.5
G.Frame_297.BorderSizePixel = 0
G.Frame_297.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_297.Size = UDim2.new(0, 14, 0, 14)
G.Frame_297.ZIndex = 7
G.Frame_297.Parent = G.Frame_296

-- UICorner_307 (UICorner)
G.UICorner_307 = Instance.new("UICorner")
G.UICorner_307.CornerRadius = UDim.new(1, 0)
G.UICorner_307.Parent = G.Frame_297

-- TextButton_119 (TextButton)
G.TextButton_119 = Instance.new("TextButton")
G.TextButton_119.BackgroundTransparency = 1
G.TextButton_119.Selectable = false
G.TextButton_119.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_119.ZIndex = 8
G.TextButton_119.Text = ""
G.TextButton_119.Parent = G.Frame_294

-- PressPop_33 (UIScale)
G.PressPop_33 = Instance.new("UIScale")
G.PressPop_33.Name = "PressPop"
G.PressPop_33.Parent = G.Frame_294

-- TextButton_120 (TextButton)
G.TextButton_120 = Instance.new("TextButton")
G.TextButton_120.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_120.BackgroundTransparency = 0.5
G.TextButton_120.BorderSizePixel = 0
G.TextButton_120.Position = UDim2.new(1, -96, 0.5, -11)
G.TextButton_120.Selectable = false
G.TextButton_120.Size = UDim2.new(0, 32, 0, 22)
G.TextButton_120.ZIndex = 12
G.TextButton_120.AutoButtonColor = false
G.TextButton_120.Text = ""
G.TextButton_120.Parent = G.Frame_294

-- UICorner_308 (UICorner)
G.UICorner_308 = Instance.new("UICorner")
G.UICorner_308.CornerRadius = UDim.new(0, 6)
G.UICorner_308.Parent = G.TextButton_120

-- UIStroke_197 (UIStroke)
G.UIStroke_197 = Instance.new("UIStroke")
G.UIStroke_197.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_197.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_197.Parent = G.TextButton_120

-- TextLabel_133 (TextLabel)
G.TextLabel_133 = Instance.new("TextLabel")
G.TextLabel_133.BackgroundTransparency = 1
G.TextLabel_133.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_133.ZIndex = 20
G.TextLabel_133.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_133.Text = "▼"
G.TextLabel_133.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_133.TextSize = 15
G.TextLabel_133.Parent = G.TextButton_120

-- Frame_298 (Frame)
G.Frame_298 = Instance.new("Frame")
G.Frame_298.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_298.BorderSizePixel = 0
G.Frame_298.ClipsDescendants = true
G.Frame_298.LayoutOrder = 28
G.Frame_298.Size = UDim2.new(1, 0, 0, 40)
G.Frame_298.ZIndex = 4
G.Frame_298.Parent = G.Page_Animations

-- UICorner_309 (UICorner)
G.UICorner_309 = Instance.new("UICorner")
G.UICorner_309.CornerRadius = UDim.new(0, 10)
G.UICorner_309.Parent = G.Frame_298

-- UIStroke_198 (UIStroke)
G.UIStroke_198 = Instance.new("UIStroke")
G.UIStroke_198.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_198.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_198.Parent = G.Frame_298

-- TextLabel_134 (TextLabel)
G.TextLabel_134 = Instance.new("TextLabel")
G.TextLabel_134.BackgroundTransparency = 1
G.TextLabel_134.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_134.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_134.ZIndex = 5
G.TextLabel_134.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_134.Text = "Circle Buttons"
G.TextLabel_134.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_134.TextSize = 11
G.TextLabel_134.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_134.Parent = G.Frame_298

-- Frame_299 (Frame)
G.Frame_299 = Instance.new("Frame")
G.Frame_299.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_299.BackgroundTransparency = 0.5
G.Frame_299.BorderSizePixel = 0
G.Frame_299.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_299.Size = UDim2.new(0, 68, 0, 1)
G.Frame_299.Visible = false
G.Frame_299.ZIndex = 5
G.Frame_299.Parent = G.Frame_298

-- KwAccentBar_39 (Frame)
G.KwAccentBar_39 = Instance.new("Frame")
G.KwAccentBar_39.Name = "KwAccentBar"
G.KwAccentBar_39.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_39.BackgroundTransparency = 1
G.KwAccentBar_39.BorderSizePixel = 0
G.KwAccentBar_39.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_39.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_39.ZIndex = 6
G.KwAccentBar_39.Parent = G.Frame_298

-- UICorner_310 (UICorner)
G.UICorner_310 = Instance.new("UICorner")
G.UICorner_310.CornerRadius = UDim.new(0, 2)
G.UICorner_310.Parent = G.KwAccentBar_39

-- Frame_300 (Frame)
G.Frame_300 = Instance.new("Frame")
G.Frame_300.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
G.Frame_300.BackgroundTransparency = 0.5
G.Frame_300.BorderSizePixel = 0
G.Frame_300.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_300.Size = UDim2.new(0, 44, 0, 22)
G.Frame_300.ZIndex = 6
G.Frame_300.Parent = G.Frame_298

-- UICorner_311 (UICorner)
G.UICorner_311 = Instance.new("UICorner")
G.UICorner_311.CornerRadius = UDim.new(1, 0)
G.UICorner_311.Parent = G.Frame_300

-- UIStroke_199 (UIStroke)
G.UIStroke_199 = Instance.new("UIStroke")
G.UIStroke_199.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_199.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_199.Transparency = 0.30000001192092896
G.UIStroke_199.Parent = G.Frame_300

-- Frame_301 (Frame)
G.Frame_301 = Instance.new("Frame")
G.Frame_301.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_301.BackgroundTransparency = 0.5
G.Frame_301.BorderSizePixel = 0
G.Frame_301.Position = UDim2.new(0, 4, 0.5, -7)
G.Frame_301.Size = UDim2.new(0, 14, 0, 14)
G.Frame_301.ZIndex = 7
G.Frame_301.Parent = G.Frame_300

-- UICorner_312 (UICorner)
G.UICorner_312 = Instance.new("UICorner")
G.UICorner_312.CornerRadius = UDim.new(1, 0)
G.UICorner_312.Parent = G.Frame_301

-- TextButton_121 (TextButton)
G.TextButton_121 = Instance.new("TextButton")
G.TextButton_121.BackgroundTransparency = 1
G.TextButton_121.Selectable = false
G.TextButton_121.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_121.ZIndex = 8
G.TextButton_121.Text = ""
G.TextButton_121.Parent = G.Frame_298

-- PressPop_34 (UIScale)
G.PressPop_34 = Instance.new("UIScale")
G.PressPop_34.Name = "PressPop"
G.PressPop_34.Parent = G.Frame_298

-- Frame_302 (Frame)
G.Frame_302 = Instance.new("Frame")
G.Frame_302.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_302.BorderSizePixel = 0
G.Frame_302.LayoutOrder = 27
G.Frame_302.Size = UDim2.new(1, 0, 0, 62)
G.Frame_302.ZIndex = 4
G.Frame_302.Parent = G.Page_Animations

-- UICorner_313 (UICorner)
G.UICorner_313 = Instance.new("UICorner")
G.UICorner_313.CornerRadius = UDim.new(0, 12)
G.UICorner_313.Parent = G.Frame_302

-- UIStroke_200 (UIStroke)
G.UIStroke_200 = Instance.new("UIStroke")
G.UIStroke_200.Color = Color3.fromRGB(35, 35, 45)
G.UIStroke_200.Transparency = 0.40000000596046448
G.UIStroke_200.Parent = G.Frame_302

-- TextLabel_135 (TextLabel)
G.TextLabel_135 = Instance.new("TextLabel")
G.TextLabel_135.BackgroundTransparency = 1
G.TextLabel_135.Position = UDim2.new(0, 12, 0, 8)
G.TextLabel_135.Size = UDim2.new(0.69999998807907104, 0, 0, 16)
G.TextLabel_135.ZIndex = 5
G.TextLabel_135.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_135.Text = "Drag Mode"
G.TextLabel_135.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_135.TextSize = 11
G.TextLabel_135.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_135.Parent = G.Frame_302

-- Frame_303 (Frame)
G.Frame_303 = Instance.new("Frame")
G.Frame_303.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_303.BackgroundTransparency = 0.5
G.Frame_303.BorderSizePixel = 0
G.Frame_303.Position = UDim2.new(0, 12, 0, 26)
G.Frame_303.Size = UDim2.new(0, 53, 0, 1)
G.Frame_303.Visible = false
G.Frame_303.ZIndex = 5
G.Frame_303.Parent = G.Frame_302

-- TextLabel_136 (TextLabel)
G.TextLabel_136 = Instance.new("TextLabel")
G.TextLabel_136.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextLabel_136.BorderSizePixel = 0
G.TextLabel_136.Position = UDim2.new(0, 54, 1, -34)
G.TextLabel_136.Size = UDim2.new(1, -108, 0, 26)
G.TextLabel_136.ZIndex = 6
G.TextLabel_136.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_136.Text = "ONE"
G.TextLabel_136.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextLabel_136.TextSize = 11
G.TextLabel_136.Parent = G.Frame_302

-- UICorner_314 (UICorner)
G.UICorner_314 = Instance.new("UICorner")
G.UICorner_314.CornerRadius = UDim.new(0, 6)
G.UICorner_314.Parent = G.TextLabel_136

-- UIStroke_201 (UIStroke)
G.UIStroke_201 = Instance.new("UIStroke")
G.UIStroke_201.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_201.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_201.Parent = G.TextLabel_136

-- TextButton_122 (TextButton)
G.TextButton_122 = Instance.new("TextButton")
G.TextButton_122.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_122.BackgroundTransparency = 0.5
G.TextButton_122.BorderSizePixel = 0
G.TextButton_122.Position = UDim2.new(0, 12, 1, -34)
G.TextButton_122.Selectable = false
G.TextButton_122.Size = UDim2.new(0, 34, 0, 26)
G.TextButton_122.ZIndex = 7
G.TextButton_122.AutoButtonColor = false
G.TextButton_122.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_122.Text = "<"
G.TextButton_122.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_122.TextSize = 11
G.TextButton_122.Parent = G.Frame_302

-- UICorner_315 (UICorner)
G.UICorner_315 = Instance.new("UICorner")
G.UICorner_315.CornerRadius = UDim.new(0, 6)
G.UICorner_315.Parent = G.TextButton_122

-- UIStroke_202 (UIStroke)
G.UIStroke_202 = Instance.new("UIStroke")
G.UIStroke_202.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_202.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_202.Parent = G.TextButton_122

-- TextButton_123 (TextButton)
G.TextButton_123 = Instance.new("TextButton")
G.TextButton_123.BackgroundColor3 = Color3.fromRGB(16, 24, 33)
G.TextButton_123.BackgroundTransparency = 0.5
G.TextButton_123.BorderSizePixel = 0
G.TextButton_123.Position = UDim2.new(1, -46, 1, -34)
G.TextButton_123.Selectable = false
G.TextButton_123.Size = UDim2.new(0, 34, 0, 26)
G.TextButton_123.ZIndex = 7
G.TextButton_123.AutoButtonColor = false
G.TextButton_123.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_123.Text = ">"
G.TextButton_123.TextColor3 = Color3.fromRGB(234, 241, 255)
G.TextButton_123.TextSize = 11
G.TextButton_123.Parent = G.Frame_302

-- UICorner_316 (UICorner)
G.UICorner_316 = Instance.new("UICorner")
G.UICorner_316.CornerRadius = UDim.new(0, 6)
G.UICorner_316.Parent = G.TextButton_123

-- UIStroke_203 (UIStroke)
G.UIStroke_203 = Instance.new("UIStroke")
G.UIStroke_203.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_203.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_203.Parent = G.TextButton_123

-- Frame_304 (Frame)
G.Frame_304 = Instance.new("Frame")
G.Frame_304.BackgroundTransparency = 1
G.Frame_304.BorderSizePixel = 0
G.Frame_304.LayoutOrder = 197
G.Frame_304.Size = UDim2.new(1, 0, 0, 36)
G.Frame_304.ZIndex = 4
G.Frame_304.Parent = G.Page_Animations

-- TextLabel_137 (TextLabel)
G.TextLabel_137 = Instance.new("TextLabel")
G.TextLabel_137.BackgroundTransparency = 1
G.TextLabel_137.Position = UDim2.new(0, 12, 0.5, -8)
G.TextLabel_137.Size = UDim2.new(1, -110, 0, 16)
G.TextLabel_137.ZIndex = 5
G.TextLabel_137.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_137.Text = "Reset Buttons"
G.TextLabel_137.TextColor3 = Color3.fromRGB(232, 232, 232)
G.TextLabel_137.TextSize = 12
G.TextLabel_137.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_137.Parent = G.Frame_304

-- TextButton_124 (TextButton)
G.TextButton_124 = Instance.new("TextButton")
G.TextButton_124.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
G.TextButton_124.BorderSizePixel = 0
G.TextButton_124.Position = UDim2.new(1, -88, 0.5, -13)
G.TextButton_124.Selectable = false
G.TextButton_124.Size = UDim2.new(0, 80, 0, 26)
G.TextButton_124.ZIndex = 6
G.TextButton_124.AutoButtonColor = false
G.TextButton_124.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextButton_124.Text = "Reset"
G.TextButton_124.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextButton_124.TextSize = 12
G.TextButton_124:SetAttribute("NoOpacityScale", true)
G.TextButton_124.Parent = G.Frame_304

-- UICorner_317 (UICorner)
G.UICorner_317 = Instance.new("UICorner")
G.UICorner_317.CornerRadius = UDim.new(0, 4)
G.UICorner_317.Parent = G.TextButton_124

-- UIStroke_204 (UIStroke)
G.UIStroke_204 = Instance.new("UIStroke")
G.UIStroke_204.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_204.Color = Color3.fromRGB(54, 54, 54)
G.UIStroke_204.Parent = G.TextButton_124

-- Frame_305 (Frame)
G.Frame_305 = Instance.new("Frame")
G.Frame_305.BackgroundTransparency = 1
G.Frame_305.BorderSizePixel = 0
G.Frame_305.LayoutOrder = 198
G.Frame_305.Size = UDim2.new(1, 0, 0, 28)
G.Frame_305.ZIndex = 4
G.Frame_305.Parent = G.Page_Animations

-- TextLabel_138 (TextLabel)
G.TextLabel_138 = Instance.new("TextLabel")
G.TextLabel_138.BackgroundTransparency = 1
G.TextLabel_138.Position = UDim2.new(0, 8, 0, 0)
G.TextLabel_138.Size = UDim2.new(1, -14, 1, 0)
G.TextLabel_138.ZIndex = 5
G.TextLabel_138.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_138.Text = "CONFIG"
G.TextLabel_138.TextColor3 = Color3.fromRGB(144, 144, 144)
G.TextLabel_138.TextSize = 13
G.TextLabel_138.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_138.Parent = G.Frame_305

-- Frame_306 (Frame)
G.Frame_306 = Instance.new("Frame")
G.Frame_306.BackgroundTransparency = 1
G.Frame_306.BorderSizePixel = 0
G.Frame_306.LayoutOrder = 200
G.Frame_306.Size = UDim2.new(1, 0, 0, 36)
G.Frame_306.ZIndex = 4
G.Frame_306.Parent = G.Page_Animations

-- TextLabel_139 (TextLabel)
G.TextLabel_139 = Instance.new("TextLabel")
G.TextLabel_139.BackgroundTransparency = 1
G.TextLabel_139.Position = UDim2.new(0, 12, 0.5, -8)
G.TextLabel_139.Size = UDim2.new(1, -110, 0, 16)
G.TextLabel_139.ZIndex = 5
G.TextLabel_139.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_139.Text = "Reset Config"
G.TextLabel_139.TextColor3 = Color3.fromRGB(232, 232, 232)
G.TextLabel_139.TextSize = 12
G.TextLabel_139.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_139.Parent = G.Frame_306

-- TextButton_125 (TextButton)
G.TextButton_125 = Instance.new("TextButton")
G.TextButton_125.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
G.TextButton_125.BorderSizePixel = 0
G.TextButton_125.Position = UDim2.new(1, -88, 0.5, -13)
G.TextButton_125.Selectable = false
G.TextButton_125.Size = UDim2.new(0, 80, 0, 26)
G.TextButton_125.ZIndex = 6
G.TextButton_125.AutoButtonColor = false
G.TextButton_125.Text = ""
G.TextButton_125:SetAttribute("NoOpacityScale", true)
G.TextButton_125.Parent = G.Frame_306

-- UICorner_318 (UICorner)
G.UICorner_318 = Instance.new("UICorner")
G.UICorner_318.CornerRadius = UDim.new(0, 4)
G.UICorner_318.Parent = G.TextButton_125

-- UIStroke_205 (UIStroke)
G.UIStroke_205 = Instance.new("UIStroke")
G.UIStroke_205.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_205.Color = Color3.fromRGB(54, 54, 54)
G.UIStroke_205.Parent = G.TextButton_125

-- TextLabel_140 (TextLabel)
G.TextLabel_140 = Instance.new("TextLabel")
G.TextLabel_140.BackgroundTransparency = 1
G.TextLabel_140.Size = UDim2.new(1, 0, 1, 0)
G.TextLabel_140.ZIndex = 7
G.TextLabel_140.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_140.Text = "Reset"
G.TextLabel_140.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_140.TextSize = 12
G.TextLabel_140.Parent = G.TextButton_125

-- Frame_307 (Frame)
G.Frame_307 = Instance.new("Frame")
G.Frame_307.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_307.BorderSizePixel = 0
G.Frame_307.ClipsDescendants = true
G.Frame_307.LayoutOrder = 16
G.Frame_307.Size = UDim2.new(1, 0, 0, 40)
G.Frame_307.Visible = false
G.Frame_307.ZIndex = 4
G.Frame_307.Parent = G.Page_Animations

-- UICorner_319 (UICorner)
G.UICorner_319 = Instance.new("UICorner")
G.UICorner_319.CornerRadius = UDim.new(0, 10)
G.UICorner_319.Parent = G.Frame_307

-- UIStroke_206 (UIStroke)
G.UIStroke_206 = Instance.new("UIStroke")
G.UIStroke_206.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_206.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_206.Parent = G.Frame_307

-- TextLabel_141 (TextLabel)
G.TextLabel_141 = Instance.new("TextLabel")
G.TextLabel_141.BackgroundTransparency = 1
G.TextLabel_141.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_141.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_141.ZIndex = 5
G.TextLabel_141.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_141.Text = "TP DOWN"
G.TextLabel_141.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_141.TextSize = 11
G.TextLabel_141.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_141.Parent = G.Frame_307

-- Frame_308 (Frame)
G.Frame_308 = Instance.new("Frame")
G.Frame_308.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_308.BackgroundTransparency = 0.5
G.Frame_308.BorderSizePixel = 0
G.Frame_308.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_308.Size = UDim2.new(0, 48, 0, 1)
G.Frame_308.Visible = false
G.Frame_308.ZIndex = 5
G.Frame_308.Parent = G.Frame_307

-- KwAccentBar_40 (Frame)
G.KwAccentBar_40 = Instance.new("Frame")
G.KwAccentBar_40.Name = "KwAccentBar"
G.KwAccentBar_40.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_40.BackgroundTransparency = 0.5
G.KwAccentBar_40.BorderSizePixel = 0
G.KwAccentBar_40.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_40.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_40.ZIndex = 6
G.KwAccentBar_40.Parent = G.Frame_307

-- UICorner_320 (UICorner)
G.UICorner_320 = Instance.new("UICorner")
G.UICorner_320.CornerRadius = UDim.new(0, 2)
G.UICorner_320.Parent = G.KwAccentBar_40

-- Frame_309 (Frame)
G.Frame_309 = Instance.new("Frame")
G.Frame_309.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_309.BackgroundTransparency = 0.5
G.Frame_309.BorderSizePixel = 0
G.Frame_309.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_309.Size = UDim2.new(0, 44, 0, 22)
G.Frame_309.ZIndex = 6
G.Frame_309.Parent = G.Frame_307

-- UICorner_321 (UICorner)
G.UICorner_321 = Instance.new("UICorner")
G.UICorner_321.CornerRadius = UDim.new(1, 0)
G.UICorner_321.Parent = G.Frame_309

-- UIStroke_207 (UIStroke)
G.UIStroke_207 = Instance.new("UIStroke")
G.UIStroke_207.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_207.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_207.Transparency = 1
G.UIStroke_207.Parent = G.Frame_309

-- Frame_310 (Frame)
G.Frame_310 = Instance.new("Frame")
G.Frame_310.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_310.BackgroundTransparency = 0.5
G.Frame_310.BorderSizePixel = 0
G.Frame_310.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_310.Size = UDim2.new(0, 14, 0, 14)
G.Frame_310.ZIndex = 7
G.Frame_310.Parent = G.Frame_309

-- UICorner_322 (UICorner)
G.UICorner_322 = Instance.new("UICorner")
G.UICorner_322.CornerRadius = UDim.new(1, 0)
G.UICorner_322.Parent = G.Frame_310

-- TextButton_126 (TextButton)
G.TextButton_126 = Instance.new("TextButton")
G.TextButton_126.BackgroundTransparency = 1
G.TextButton_126.Selectable = false
G.TextButton_126.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_126.ZIndex = 8
G.TextButton_126.Text = ""
G.TextButton_126.Parent = G.Frame_307

-- PressPop_35 (UIScale)
G.PressPop_35 = Instance.new("UIScale")
G.PressPop_35.Name = "PressPop"
G.PressPop_35.Parent = G.Frame_307

-- Frame_311 (Frame)
G.Frame_311 = Instance.new("Frame")
G.Frame_311.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_311.BorderSizePixel = 0
G.Frame_311.ClipsDescendants = true
G.Frame_311.LayoutOrder = 17
G.Frame_311.Size = UDim2.new(1, 0, 0, 40)
G.Frame_311.Visible = false
G.Frame_311.ZIndex = 4
G.Frame_311.Parent = G.Page_Animations

-- UICorner_323 (UICorner)
G.UICorner_323 = Instance.new("UICorner")
G.UICorner_323.CornerRadius = UDim.new(0, 10)
G.UICorner_323.Parent = G.Frame_311

-- UIStroke_208 (UIStroke)
G.UIStroke_208 = Instance.new("UIStroke")
G.UIStroke_208.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_208.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_208.Parent = G.Frame_311

-- TextLabel_142 (TextLabel)
G.TextLabel_142 = Instance.new("TextLabel")
G.TextLabel_142.BackgroundTransparency = 1
G.TextLabel_142.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_142.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_142.ZIndex = 5
G.TextLabel_142.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_142.Text = "LAGGER CARRY"
G.TextLabel_142.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_142.TextSize = 11
G.TextLabel_142.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_142.Parent = G.Frame_311

-- Frame_312 (Frame)
G.Frame_312 = Instance.new("Frame")
G.Frame_312.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_312.BackgroundTransparency = 0.5
G.Frame_312.BorderSizePixel = 0
G.Frame_312.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_312.Size = UDim2.new(0, 74, 0, 1)
G.Frame_312.Visible = false
G.Frame_312.ZIndex = 5
G.Frame_312.Parent = G.Frame_311

-- KwAccentBar_41 (Frame)
G.KwAccentBar_41 = Instance.new("Frame")
G.KwAccentBar_41.Name = "KwAccentBar"
G.KwAccentBar_41.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_41.BackgroundTransparency = 0.5
G.KwAccentBar_41.BorderSizePixel = 0
G.KwAccentBar_41.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_41.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_41.ZIndex = 6
G.KwAccentBar_41.Parent = G.Frame_311

-- UICorner_324 (UICorner)
G.UICorner_324 = Instance.new("UICorner")
G.UICorner_324.CornerRadius = UDim.new(0, 2)
G.UICorner_324.Parent = G.KwAccentBar_41

-- Frame_313 (Frame)
G.Frame_313 = Instance.new("Frame")
G.Frame_313.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_313.BackgroundTransparency = 0.5
G.Frame_313.BorderSizePixel = 0
G.Frame_313.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_313.Size = UDim2.new(0, 44, 0, 22)
G.Frame_313.ZIndex = 6
G.Frame_313.Parent = G.Frame_311

-- UICorner_325 (UICorner)
G.UICorner_325 = Instance.new("UICorner")
G.UICorner_325.CornerRadius = UDim.new(1, 0)
G.UICorner_325.Parent = G.Frame_313

-- UIStroke_209 (UIStroke)
G.UIStroke_209 = Instance.new("UIStroke")
G.UIStroke_209.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_209.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_209.Transparency = 1
G.UIStroke_209.Parent = G.Frame_313

-- Frame_314 (Frame)
G.Frame_314 = Instance.new("Frame")
G.Frame_314.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_314.BackgroundTransparency = 0.5
G.Frame_314.BorderSizePixel = 0
G.Frame_314.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_314.Size = UDim2.new(0, 14, 0, 14)
G.Frame_314.ZIndex = 7
G.Frame_314.Parent = G.Frame_313

-- UICorner_326 (UICorner)
G.UICorner_326 = Instance.new("UICorner")
G.UICorner_326.CornerRadius = UDim.new(1, 0)
G.UICorner_326.Parent = G.Frame_314

-- TextButton_127 (TextButton)
G.TextButton_127 = Instance.new("TextButton")
G.TextButton_127.BackgroundTransparency = 1
G.TextButton_127.Selectable = false
G.TextButton_127.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_127.ZIndex = 8
G.TextButton_127.Text = ""
G.TextButton_127.Parent = G.Frame_311

-- PressPop_36 (UIScale)
G.PressPop_36 = Instance.new("UIScale")
G.PressPop_36.Name = "PressPop"
G.PressPop_36.Parent = G.Frame_311

-- Frame_315 (Frame)
G.Frame_315 = Instance.new("Frame")
G.Frame_315.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_315.BorderSizePixel = 0
G.Frame_315.ClipsDescendants = true
G.Frame_315.LayoutOrder = 18
G.Frame_315.Size = UDim2.new(1, 0, 0, 40)
G.Frame_315.Visible = false
G.Frame_315.ZIndex = 4
G.Frame_315.Parent = G.Page_Animations

-- UICorner_327 (UICorner)
G.UICorner_327 = Instance.new("UICorner")
G.UICorner_327.CornerRadius = UDim.new(0, 10)
G.UICorner_327.Parent = G.Frame_315

-- UIStroke_210 (UIStroke)
G.UIStroke_210 = Instance.new("UIStroke")
G.UIStroke_210.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_210.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_210.Parent = G.Frame_315

-- TextLabel_143 (TextLabel)
G.TextLabel_143 = Instance.new("TextLabel")
G.TextLabel_143.BackgroundTransparency = 1
G.TextLabel_143.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_143.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_143.ZIndex = 5
G.TextLabel_143.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_143.Text = "AUTO LEFT"
G.TextLabel_143.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_143.TextSize = 11
G.TextLabel_143.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_143.Parent = G.Frame_315

-- Frame_316 (Frame)
G.Frame_316 = Instance.new("Frame")
G.Frame_316.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_316.BackgroundTransparency = 0.5
G.Frame_316.BorderSizePixel = 0
G.Frame_316.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_316.Size = UDim2.new(0, 52, 0, 1)
G.Frame_316.Visible = false
G.Frame_316.ZIndex = 5
G.Frame_316.Parent = G.Frame_315

-- KwAccentBar_42 (Frame)
G.KwAccentBar_42 = Instance.new("Frame")
G.KwAccentBar_42.Name = "KwAccentBar"
G.KwAccentBar_42.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_42.BackgroundTransparency = 0.5
G.KwAccentBar_42.BorderSizePixel = 0
G.KwAccentBar_42.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_42.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_42.ZIndex = 6
G.KwAccentBar_42.Parent = G.Frame_315

-- UICorner_328 (UICorner)
G.UICorner_328 = Instance.new("UICorner")
G.UICorner_328.CornerRadius = UDim.new(0, 2)
G.UICorner_328.Parent = G.KwAccentBar_42

-- Frame_317 (Frame)
G.Frame_317 = Instance.new("Frame")
G.Frame_317.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_317.BackgroundTransparency = 0.5
G.Frame_317.BorderSizePixel = 0
G.Frame_317.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_317.Size = UDim2.new(0, 44, 0, 22)
G.Frame_317.ZIndex = 6
G.Frame_317.Parent = G.Frame_315

-- UICorner_329 (UICorner)
G.UICorner_329 = Instance.new("UICorner")
G.UICorner_329.CornerRadius = UDim.new(1, 0)
G.UICorner_329.Parent = G.Frame_317

-- UIStroke_211 (UIStroke)
G.UIStroke_211 = Instance.new("UIStroke")
G.UIStroke_211.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_211.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_211.Transparency = 1
G.UIStroke_211.Parent = G.Frame_317

-- Frame_318 (Frame)
G.Frame_318 = Instance.new("Frame")
G.Frame_318.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_318.BackgroundTransparency = 0.5
G.Frame_318.BorderSizePixel = 0
G.Frame_318.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_318.Size = UDim2.new(0, 14, 0, 14)
G.Frame_318.ZIndex = 7
G.Frame_318.Parent = G.Frame_317

-- UICorner_330 (UICorner)
G.UICorner_330 = Instance.new("UICorner")
G.UICorner_330.CornerRadius = UDim.new(1, 0)
G.UICorner_330.Parent = G.Frame_318

-- TextButton_128 (TextButton)
G.TextButton_128 = Instance.new("TextButton")
G.TextButton_128.BackgroundTransparency = 1
G.TextButton_128.Selectable = false
G.TextButton_128.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_128.ZIndex = 8
G.TextButton_128.Text = ""
G.TextButton_128.Parent = G.Frame_315

-- PressPop_37 (UIScale)
G.PressPop_37 = Instance.new("UIScale")
G.PressPop_37.Name = "PressPop"
G.PressPop_37.Parent = G.Frame_315

-- Frame_319 (Frame)
G.Frame_319 = Instance.new("Frame")
G.Frame_319.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_319.BorderSizePixel = 0
G.Frame_319.ClipsDescendants = true
G.Frame_319.LayoutOrder = 19
G.Frame_319.Size = UDim2.new(1, 0, 0, 40)
G.Frame_319.Visible = false
G.Frame_319.ZIndex = 4
G.Frame_319.Parent = G.Page_Animations

-- UICorner_331 (UICorner)
G.UICorner_331 = Instance.new("UICorner")
G.UICorner_331.CornerRadius = UDim.new(0, 10)
G.UICorner_331.Parent = G.Frame_319

-- UIStroke_212 (UIStroke)
G.UIStroke_212 = Instance.new("UIStroke")
G.UIStroke_212.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_212.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_212.Parent = G.Frame_319

-- TextLabel_144 (TextLabel)
G.TextLabel_144 = Instance.new("TextLabel")
G.TextLabel_144.BackgroundTransparency = 1
G.TextLabel_144.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_144.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_144.ZIndex = 5
G.TextLabel_144.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_144.Text = "AUTO RIGHT"
G.TextLabel_144.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_144.TextSize = 11
G.TextLabel_144.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_144.Parent = G.Frame_319

-- Frame_320 (Frame)
G.Frame_320 = Instance.new("Frame")
G.Frame_320.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_320.BackgroundTransparency = 0.5
G.Frame_320.BorderSizePixel = 0
G.Frame_320.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_320.Size = UDim2.new(0, 60, 0, 1)
G.Frame_320.Visible = false
G.Frame_320.ZIndex = 5
G.Frame_320.Parent = G.Frame_319

-- KwAccentBar_43 (Frame)
G.KwAccentBar_43 = Instance.new("Frame")
G.KwAccentBar_43.Name = "KwAccentBar"
G.KwAccentBar_43.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_43.BackgroundTransparency = 0.5
G.KwAccentBar_43.BorderSizePixel = 0
G.KwAccentBar_43.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_43.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_43.ZIndex = 6
G.KwAccentBar_43.Parent = G.Frame_319

-- UICorner_332 (UICorner)
G.UICorner_332 = Instance.new("UICorner")
G.UICorner_332.CornerRadius = UDim.new(0, 2)
G.UICorner_332.Parent = G.KwAccentBar_43

-- Frame_321 (Frame)
G.Frame_321 = Instance.new("Frame")
G.Frame_321.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_321.BackgroundTransparency = 0.5
G.Frame_321.BorderSizePixel = 0
G.Frame_321.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_321.Size = UDim2.new(0, 44, 0, 22)
G.Frame_321.ZIndex = 6
G.Frame_321.Parent = G.Frame_319

-- UICorner_333 (UICorner)
G.UICorner_333 = Instance.new("UICorner")
G.UICorner_333.CornerRadius = UDim.new(1, 0)
G.UICorner_333.Parent = G.Frame_321

-- UIStroke_213 (UIStroke)
G.UIStroke_213 = Instance.new("UIStroke")
G.UIStroke_213.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_213.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_213.Transparency = 1
G.UIStroke_213.Parent = G.Frame_321

-- Frame_322 (Frame)
G.Frame_322 = Instance.new("Frame")
G.Frame_322.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_322.BackgroundTransparency = 0.5
G.Frame_322.BorderSizePixel = 0
G.Frame_322.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_322.Size = UDim2.new(0, 14, 0, 14)
G.Frame_322.ZIndex = 7
G.Frame_322.Parent = G.Frame_321

-- UICorner_334 (UICorner)
G.UICorner_334 = Instance.new("UICorner")
G.UICorner_334.CornerRadius = UDim.new(1, 0)
G.UICorner_334.Parent = G.Frame_322

-- TextButton_129 (TextButton)
G.TextButton_129 = Instance.new("TextButton")
G.TextButton_129.BackgroundTransparency = 1
G.TextButton_129.Selectable = false
G.TextButton_129.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_129.ZIndex = 8
G.TextButton_129.Text = ""
G.TextButton_129.Parent = G.Frame_319

-- PressPop_38 (UIScale)
G.PressPop_38 = Instance.new("UIScale")
G.PressPop_38.Name = "PressPop"
G.PressPop_38.Parent = G.Frame_319

-- Frame_323 (Frame)
G.Frame_323 = Instance.new("Frame")
G.Frame_323.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_323.BorderSizePixel = 0
G.Frame_323.ClipsDescendants = true
G.Frame_323.LayoutOrder = 20
G.Frame_323.Size = UDim2.new(1, 0, 0, 40)
G.Frame_323.Visible = false
G.Frame_323.ZIndex = 4
G.Frame_323.Parent = G.Page_Animations

-- UICorner_335 (UICorner)
G.UICorner_335 = Instance.new("UICorner")
G.UICorner_335.CornerRadius = UDim.new(0, 10)
G.UICorner_335.Parent = G.Frame_323

-- UIStroke_214 (UIStroke)
G.UIStroke_214 = Instance.new("UIStroke")
G.UIStroke_214.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_214.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_214.Parent = G.Frame_323

-- TextLabel_145 (TextLabel)
G.TextLabel_145 = Instance.new("TextLabel")
G.TextLabel_145.BackgroundTransparency = 1
G.TextLabel_145.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_145.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_145.ZIndex = 5
G.TextLabel_145.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_145.Text = "DROP BRAINROT"
G.TextLabel_145.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_145.TextSize = 11
G.TextLabel_145.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_145.Parent = G.Frame_323

-- Frame_324 (Frame)
G.Frame_324 = Instance.new("Frame")
G.Frame_324.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_324.BackgroundTransparency = 0.5
G.Frame_324.BorderSizePixel = 0
G.Frame_324.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_324.Size = UDim2.new(0, 82, 0, 1)
G.Frame_324.Visible = false
G.Frame_324.ZIndex = 5
G.Frame_324.Parent = G.Frame_323

-- KwAccentBar_44 (Frame)
G.KwAccentBar_44 = Instance.new("Frame")
G.KwAccentBar_44.Name = "KwAccentBar"
G.KwAccentBar_44.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_44.BackgroundTransparency = 0.5
G.KwAccentBar_44.BorderSizePixel = 0
G.KwAccentBar_44.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_44.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_44.ZIndex = 6
G.KwAccentBar_44.Parent = G.Frame_323

-- UICorner_336 (UICorner)
G.UICorner_336 = Instance.new("UICorner")
G.UICorner_336.CornerRadius = UDim.new(0, 2)
G.UICorner_336.Parent = G.KwAccentBar_44

-- Frame_325 (Frame)
G.Frame_325 = Instance.new("Frame")
G.Frame_325.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_325.BackgroundTransparency = 0.5
G.Frame_325.BorderSizePixel = 0
G.Frame_325.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_325.Size = UDim2.new(0, 44, 0, 22)
G.Frame_325.ZIndex = 6
G.Frame_325.Parent = G.Frame_323

-- UICorner_337 (UICorner)
G.UICorner_337 = Instance.new("UICorner")
G.UICorner_337.CornerRadius = UDim.new(1, 0)
G.UICorner_337.Parent = G.Frame_325

-- UIStroke_215 (UIStroke)
G.UIStroke_215 = Instance.new("UIStroke")
G.UIStroke_215.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_215.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_215.Transparency = 1
G.UIStroke_215.Parent = G.Frame_325

-- Frame_326 (Frame)
G.Frame_326 = Instance.new("Frame")
G.Frame_326.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_326.BackgroundTransparency = 0.5
G.Frame_326.BorderSizePixel = 0
G.Frame_326.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_326.Size = UDim2.new(0, 14, 0, 14)
G.Frame_326.ZIndex = 7
G.Frame_326.Parent = G.Frame_325

-- UICorner_338 (UICorner)
G.UICorner_338 = Instance.new("UICorner")
G.UICorner_338.CornerRadius = UDim.new(1, 0)
G.UICorner_338.Parent = G.Frame_326

-- TextButton_130 (TextButton)
G.TextButton_130 = Instance.new("TextButton")
G.TextButton_130.BackgroundTransparency = 1
G.TextButton_130.Selectable = false
G.TextButton_130.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_130.ZIndex = 8
G.TextButton_130.Text = ""
G.TextButton_130.Parent = G.Frame_323

-- PressPop_39 (UIScale)
G.PressPop_39 = Instance.new("UIScale")
G.PressPop_39.Name = "PressPop"
G.PressPop_39.Parent = G.Frame_323

-- Frame_327 (Frame)
G.Frame_327 = Instance.new("Frame")
G.Frame_327.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_327.BorderSizePixel = 0
G.Frame_327.ClipsDescendants = true
G.Frame_327.LayoutOrder = 21
G.Frame_327.Size = UDim2.new(1, 0, 0, 40)
G.Frame_327.Visible = false
G.Frame_327.ZIndex = 4
G.Frame_327.Parent = G.Page_Animations

-- UICorner_339 (UICorner)
G.UICorner_339 = Instance.new("UICorner")
G.UICorner_339.CornerRadius = UDim.new(0, 10)
G.UICorner_339.Parent = G.Frame_327

-- UIStroke_216 (UIStroke)
G.UIStroke_216 = Instance.new("UIStroke")
G.UIStroke_216.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_216.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_216.Parent = G.Frame_327

-- TextLabel_146 (TextLabel)
G.TextLabel_146 = Instance.new("TextLabel")
G.TextLabel_146.BackgroundTransparency = 1
G.TextLabel_146.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_146.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_146.ZIndex = 5
G.TextLabel_146.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_146.Text = "BAT AIMBOT"
G.TextLabel_146.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_146.TextSize = 11
G.TextLabel_146.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_146.Parent = G.Frame_327

-- Frame_328 (Frame)
G.Frame_328 = Instance.new("Frame")
G.Frame_328.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_328.BackgroundTransparency = 0.5
G.Frame_328.BorderSizePixel = 0
G.Frame_328.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_328.Size = UDim2.new(0, 60, 0, 1)
G.Frame_328.Visible = false
G.Frame_328.ZIndex = 5
G.Frame_328.Parent = G.Frame_327

-- KwAccentBar_45 (Frame)
G.KwAccentBar_45 = Instance.new("Frame")
G.KwAccentBar_45.Name = "KwAccentBar"
G.KwAccentBar_45.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_45.BackgroundTransparency = 0.5
G.KwAccentBar_45.BorderSizePixel = 0
G.KwAccentBar_45.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_45.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_45.ZIndex = 6
G.KwAccentBar_45.Parent = G.Frame_327

-- UICorner_340 (UICorner)
G.UICorner_340 = Instance.new("UICorner")
G.UICorner_340.CornerRadius = UDim.new(0, 2)
G.UICorner_340.Parent = G.KwAccentBar_45

-- Frame_329 (Frame)
G.Frame_329 = Instance.new("Frame")
G.Frame_329.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_329.BackgroundTransparency = 0.5
G.Frame_329.BorderSizePixel = 0
G.Frame_329.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_329.Size = UDim2.new(0, 44, 0, 22)
G.Frame_329.ZIndex = 6
G.Frame_329.Parent = G.Frame_327

-- UICorner_341 (UICorner)
G.UICorner_341 = Instance.new("UICorner")
G.UICorner_341.CornerRadius = UDim.new(1, 0)
G.UICorner_341.Parent = G.Frame_329

-- UIStroke_217 (UIStroke)
G.UIStroke_217 = Instance.new("UIStroke")
G.UIStroke_217.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_217.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_217.Transparency = 1
G.UIStroke_217.Parent = G.Frame_329

-- Frame_330 (Frame)
G.Frame_330 = Instance.new("Frame")
G.Frame_330.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_330.BackgroundTransparency = 0.5
G.Frame_330.BorderSizePixel = 0
G.Frame_330.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_330.Size = UDim2.new(0, 14, 0, 14)
G.Frame_330.ZIndex = 7
G.Frame_330.Parent = G.Frame_329

-- UICorner_342 (UICorner)
G.UICorner_342 = Instance.new("UICorner")
G.UICorner_342.CornerRadius = UDim.new(1, 0)
G.UICorner_342.Parent = G.Frame_330

-- TextButton_131 (TextButton)
G.TextButton_131 = Instance.new("TextButton")
G.TextButton_131.BackgroundTransparency = 1
G.TextButton_131.Selectable = false
G.TextButton_131.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_131.ZIndex = 8
G.TextButton_131.Text = ""
G.TextButton_131.Parent = G.Frame_327

-- PressPop_40 (UIScale)
G.PressPop_40 = Instance.new("UIScale")
G.PressPop_40.Name = "PressPop"
G.PressPop_40.Parent = G.Frame_327

-- Frame_331 (Frame)
G.Frame_331 = Instance.new("Frame")
G.Frame_331.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_331.BorderSizePixel = 0
G.Frame_331.ClipsDescendants = true
G.Frame_331.LayoutOrder = 22
G.Frame_331.Size = UDim2.new(1, 0, 0, 40)
G.Frame_331.Visible = false
G.Frame_331.ZIndex = 4
G.Frame_331.Parent = G.Page_Animations

-- UICorner_343 (UICorner)
G.UICorner_343 = Instance.new("UICorner")
G.UICorner_343.CornerRadius = UDim.new(0, 10)
G.UICorner_343.Parent = G.Frame_331

-- UIStroke_218 (UIStroke)
G.UIStroke_218 = Instance.new("UIStroke")
G.UIStroke_218.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_218.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_218.Parent = G.Frame_331

-- TextLabel_147 (TextLabel)
G.TextLabel_147 = Instance.new("TextLabel")
G.TextLabel_147.BackgroundTransparency = 1
G.TextLabel_147.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_147.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_147.ZIndex = 5
G.TextLabel_147.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_147.Text = "CARRY SPEED"
G.TextLabel_147.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_147.TextSize = 11
G.TextLabel_147.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_147.Parent = G.Frame_331

-- Frame_332 (Frame)
G.Frame_332 = Instance.new("Frame")
G.Frame_332.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_332.BackgroundTransparency = 0.5
G.Frame_332.BorderSizePixel = 0
G.Frame_332.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_332.Size = UDim2.new(0, 67, 0, 1)
G.Frame_332.Visible = false
G.Frame_332.ZIndex = 5
G.Frame_332.Parent = G.Frame_331

-- KwAccentBar_46 (Frame)
G.KwAccentBar_46 = Instance.new("Frame")
G.KwAccentBar_46.Name = "KwAccentBar"
G.KwAccentBar_46.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_46.BackgroundTransparency = 0.5
G.KwAccentBar_46.BorderSizePixel = 0
G.KwAccentBar_46.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_46.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_46.ZIndex = 6
G.KwAccentBar_46.Parent = G.Frame_331

-- UICorner_344 (UICorner)
G.UICorner_344 = Instance.new("UICorner")
G.UICorner_344.CornerRadius = UDim.new(0, 2)
G.UICorner_344.Parent = G.KwAccentBar_46

-- Frame_333 (Frame)
G.Frame_333 = Instance.new("Frame")
G.Frame_333.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_333.BackgroundTransparency = 0.5
G.Frame_333.BorderSizePixel = 0
G.Frame_333.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_333.Size = UDim2.new(0, 44, 0, 22)
G.Frame_333.ZIndex = 6
G.Frame_333.Parent = G.Frame_331

-- UICorner_345 (UICorner)
G.UICorner_345 = Instance.new("UICorner")
G.UICorner_345.CornerRadius = UDim.new(1, 0)
G.UICorner_345.Parent = G.Frame_333

-- UIStroke_219 (UIStroke)
G.UIStroke_219 = Instance.new("UIStroke")
G.UIStroke_219.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_219.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_219.Transparency = 1
G.UIStroke_219.Parent = G.Frame_333

-- Frame_334 (Frame)
G.Frame_334 = Instance.new("Frame")
G.Frame_334.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_334.BackgroundTransparency = 0.5
G.Frame_334.BorderSizePixel = 0
G.Frame_334.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_334.Size = UDim2.new(0, 14, 0, 14)
G.Frame_334.ZIndex = 7
G.Frame_334.Parent = G.Frame_333

-- UICorner_346 (UICorner)
G.UICorner_346 = Instance.new("UICorner")
G.UICorner_346.CornerRadius = UDim.new(1, 0)
G.UICorner_346.Parent = G.Frame_334

-- TextButton_132 (TextButton)
G.TextButton_132 = Instance.new("TextButton")
G.TextButton_132.BackgroundTransparency = 1
G.TextButton_132.Selectable = false
G.TextButton_132.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_132.ZIndex = 8
G.TextButton_132.Text = ""
G.TextButton_132.Parent = G.Frame_331

-- PressPop_41 (UIScale)
G.PressPop_41 = Instance.new("UIScale")
G.PressPop_41.Name = "PressPop"
G.PressPop_41.Parent = G.Frame_331

-- Frame_335 (Frame)
G.Frame_335 = Instance.new("Frame")
G.Frame_335.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_335.BorderSizePixel = 0
G.Frame_335.ClipsDescendants = true
G.Frame_335.LayoutOrder = 23
G.Frame_335.Size = UDim2.new(1, 0, 0, 40)
G.Frame_335.Visible = false
G.Frame_335.ZIndex = 4
G.Frame_335.Parent = G.Page_Animations

-- UICorner_347 (UICorner)
G.UICorner_347 = Instance.new("UICorner")
G.UICorner_347.CornerRadius = UDim.new(0, 10)
G.UICorner_347.Parent = G.Frame_335

-- UIStroke_220 (UIStroke)
G.UIStroke_220 = Instance.new("UIStroke")
G.UIStroke_220.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_220.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_220.Parent = G.Frame_335

-- TextLabel_148 (TextLabel)
G.TextLabel_148 = Instance.new("TextLabel")
G.TextLabel_148.BackgroundTransparency = 1
G.TextLabel_148.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_148.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_148.ZIndex = 5
G.TextLabel_148.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_148.Text = "INSTA RESET"
G.TextLabel_148.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_148.TextSize = 11
G.TextLabel_148.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_148.Parent = G.Frame_335

-- Frame_336 (Frame)
G.Frame_336 = Instance.new("Frame")
G.Frame_336.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_336.BackgroundTransparency = 0.5
G.Frame_336.BorderSizePixel = 0
G.Frame_336.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_336.Size = UDim2.new(0, 61, 0, 1)
G.Frame_336.Visible = false
G.Frame_336.ZIndex = 5
G.Frame_336.Parent = G.Frame_335

-- KwAccentBar_47 (Frame)
G.KwAccentBar_47 = Instance.new("Frame")
G.KwAccentBar_47.Name = "KwAccentBar"
G.KwAccentBar_47.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_47.BackgroundTransparency = 0.5
G.KwAccentBar_47.BorderSizePixel = 0
G.KwAccentBar_47.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_47.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_47.ZIndex = 6
G.KwAccentBar_47.Parent = G.Frame_335

-- UICorner_348 (UICorner)
G.UICorner_348 = Instance.new("UICorner")
G.UICorner_348.CornerRadius = UDim.new(0, 2)
G.UICorner_348.Parent = G.KwAccentBar_47

-- Frame_337 (Frame)
G.Frame_337 = Instance.new("Frame")
G.Frame_337.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_337.BackgroundTransparency = 0.5
G.Frame_337.BorderSizePixel = 0
G.Frame_337.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_337.Size = UDim2.new(0, 44, 0, 22)
G.Frame_337.ZIndex = 6
G.Frame_337.Parent = G.Frame_335

-- UICorner_349 (UICorner)
G.UICorner_349 = Instance.new("UICorner")
G.UICorner_349.CornerRadius = UDim.new(1, 0)
G.UICorner_349.Parent = G.Frame_337

-- UIStroke_221 (UIStroke)
G.UIStroke_221 = Instance.new("UIStroke")
G.UIStroke_221.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_221.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_221.Transparency = 1
G.UIStroke_221.Parent = G.Frame_337

-- Frame_338 (Frame)
G.Frame_338 = Instance.new("Frame")
G.Frame_338.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_338.BackgroundTransparency = 0.5
G.Frame_338.BorderSizePixel = 0
G.Frame_338.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_338.Size = UDim2.new(0, 14, 0, 14)
G.Frame_338.ZIndex = 7
G.Frame_338.Parent = G.Frame_337

-- UICorner_350 (UICorner)
G.UICorner_350 = Instance.new("UICorner")
G.UICorner_350.CornerRadius = UDim.new(1, 0)
G.UICorner_350.Parent = G.Frame_338

-- TextButton_133 (TextButton)
G.TextButton_133 = Instance.new("TextButton")
G.TextButton_133.BackgroundTransparency = 1
G.TextButton_133.Selectable = false
G.TextButton_133.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_133.ZIndex = 8
G.TextButton_133.Text = ""
G.TextButton_133.Parent = G.Frame_335

-- PressPop_42 (UIScale)
G.PressPop_42 = Instance.new("UIScale")
G.PressPop_42.Name = "PressPop"
G.PressPop_42.Parent = G.Frame_335

-- Frame_339 (Frame)
G.Frame_339 = Instance.new("Frame")
G.Frame_339.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.Frame_339.BorderSizePixel = 0
G.Frame_339.ClipsDescendants = true
G.Frame_339.LayoutOrder = 24
G.Frame_339.Size = UDim2.new(1, 0, 0, 40)
G.Frame_339.Visible = false
G.Frame_339.ZIndex = 4
G.Frame_339.Parent = G.Page_Animations

-- UICorner_351 (UICorner)
G.UICorner_351 = Instance.new("UICorner")
G.UICorner_351.CornerRadius = UDim.new(0, 10)
G.UICorner_351.Parent = G.Frame_339

-- UIStroke_222 (UIStroke)
G.UIStroke_222 = Instance.new("UIStroke")
G.UIStroke_222.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_222.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_222.Parent = G.Frame_339

-- TextLabel_149 (TextLabel)
G.TextLabel_149 = Instance.new("TextLabel")
G.TextLabel_149.BackgroundTransparency = 1
G.TextLabel_149.Position = UDim2.new(0, 12, 0.5, -9)
G.TextLabel_149.Size = UDim2.new(0.60000002384185791, 0, 0, 16)
G.TextLabel_149.ZIndex = 5
G.TextLabel_149.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_149.Text = "LAGGER MODE"
G.TextLabel_149.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_149.TextSize = 11
G.TextLabel_149.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_149.Parent = G.Frame_339

-- Frame_340 (Frame)
G.Frame_340 = Instance.new("Frame")
G.Frame_340.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_340.BackgroundTransparency = 0.5
G.Frame_340.BorderSizePixel = 0
G.Frame_340.Position = UDim2.new(0, 12, 0.5, 7)
G.Frame_340.Size = UDim2.new(0, 72, 0, 1)
G.Frame_340.Visible = false
G.Frame_340.ZIndex = 5
G.Frame_340.Parent = G.Frame_339

-- KwAccentBar_48 (Frame)
G.KwAccentBar_48 = Instance.new("Frame")
G.KwAccentBar_48.Name = "KwAccentBar"
G.KwAccentBar_48.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.KwAccentBar_48.BackgroundTransparency = 0.5
G.KwAccentBar_48.BorderSizePixel = 0
G.KwAccentBar_48.Position = UDim2.new(0, 0, 0.5, -11)
G.KwAccentBar_48.Size = UDim2.new(0, 3, 0, 22)
G.KwAccentBar_48.ZIndex = 6
G.KwAccentBar_48.Parent = G.Frame_339

-- UICorner_352 (UICorner)
G.UICorner_352 = Instance.new("UICorner")
G.UICorner_352.CornerRadius = UDim.new(0, 2)
G.UICorner_352.Parent = G.KwAccentBar_48

-- Frame_341 (Frame)
G.Frame_341 = Instance.new("Frame")
G.Frame_341.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_341.BackgroundTransparency = 0.5
G.Frame_341.BorderSizePixel = 0
G.Frame_341.Position = UDim2.new(1, -56, 0.5, -11)
G.Frame_341.Size = UDim2.new(0, 44, 0, 22)
G.Frame_341.ZIndex = 6
G.Frame_341.Parent = G.Frame_339

-- UICorner_353 (UICorner)
G.UICorner_353 = Instance.new("UICorner")
G.UICorner_353.CornerRadius = UDim.new(1, 0)
G.UICorner_353.Parent = G.Frame_341

-- UIStroke_223 (UIStroke)
G.UIStroke_223 = Instance.new("UIStroke")
G.UIStroke_223.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_223.Color = Color3.fromRGB(26, 34, 42)
G.UIStroke_223.Transparency = 1
G.UIStroke_223.Parent = G.Frame_341

-- Frame_342 (Frame)
G.Frame_342 = Instance.new("Frame")
G.Frame_342.BackgroundColor3 = Color3.fromRGB(245, 245, 248)
G.Frame_342.BackgroundTransparency = 0.5
G.Frame_342.BorderSizePixel = 0
G.Frame_342.Position = UDim2.new(1, -18, 0.5, -7)
G.Frame_342.Size = UDim2.new(0, 14, 0, 14)
G.Frame_342.ZIndex = 7
G.Frame_342.Parent = G.Frame_341

-- UICorner_354 (UICorner)
G.UICorner_354 = Instance.new("UICorner")
G.UICorner_354.CornerRadius = UDim.new(1, 0)
G.UICorner_354.Parent = G.Frame_342

-- TextButton_134 (TextButton)
G.TextButton_134 = Instance.new("TextButton")
G.TextButton_134.BackgroundTransparency = 1
G.TextButton_134.Selectable = false
G.TextButton_134.Size = UDim2.new(1, 0, 1, 0)
G.TextButton_134.ZIndex = 8
G.TextButton_134.Text = ""
G.TextButton_134.Parent = G.Frame_339

-- PressPop_43 (UIScale)
G.PressPop_43 = Instance.new("UIScale")
G.PressPop_43.Name = "PressPop"
G.PressPop_43.Parent = G.Frame_339

-- CustomizePopup (Frame)
G.CustomizePopup = Instance.new("Frame")
G.CustomizePopup.Name = "CustomizePopup"
G.CustomizePopup.AnchorPoint = Vector2.new(1, 0)
G.CustomizePopup.BackgroundColor3 = Color3.fromRGB(12, 15, 24)
G.CustomizePopup.BorderSizePixel = 0
G.CustomizePopup.Position = UDim2.new(1, -14, 0, 44)
G.CustomizePopup.Size = UDim2.new(0, 176, 0, 76)
G.CustomizePopup.Visible = false
G.CustomizePopup.ZIndex = 40
G.CustomizePopup.Parent = G.Inner

-- UICorner_355 (UICorner)
G.UICorner_355 = Instance.new("UICorner")
G.UICorner_355.CornerRadius = UDim.new(0, 12)
G.UICorner_355.Parent = G.CustomizePopup

-- UIStroke_224 (UIStroke)
G.UIStroke_224 = Instance.new("UIStroke")
G.UIStroke_224.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_224.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_224.Transparency = 0.5
G.UIStroke_224.Parent = G.CustomizePopup

-- TextLabel_150 (TextLabel)
G.TextLabel_150 = Instance.new("TextLabel")
G.TextLabel_150.BackgroundTransparency = 1
G.TextLabel_150.Position = UDim2.new(0, 8, 0, 8)
G.TextLabel_150.Size = UDim2.new(1, -16, 0, 16)
G.TextLabel_150.ZIndex = 41
G.TextLabel_150.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_150.Text = "TAB POSITION"
G.TextLabel_150.TextColor3 = Color3.fromRGB(48, 160, 255)
G.TextLabel_150.TextSize = 10
G.TextLabel_150.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_150.Parent = G.CustomizePopup

-- TextButton_135 (TextButton)
G.TextButton_135 = Instance.new("TextButton")
G.TextButton_135.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.TextButton_135.BackgroundTransparency = 0.5
G.TextButton_135.BorderSizePixel = 0
G.TextButton_135.Position = UDim2.new(0, 8, 0, 30)
G.TextButton_135.Selectable = false
G.TextButton_135.Size = UDim2.new(0, 76, 0, 30)
G.TextButton_135.ZIndex = 41
G.TextButton_135.AutoButtonColor = false
G.TextButton_135.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_135.Text = "TOP"
G.TextButton_135.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextButton_135.TextSize = 10
G.TextButton_135.Parent = G.CustomizePopup

-- UICorner_356 (UICorner)
G.UICorner_356 = Instance.new("UICorner")
G.UICorner_356.Parent = G.TextButton_135

-- TextButton_136 (TextButton)
G.TextButton_136 = Instance.new("TextButton")
G.TextButton_136.BackgroundColor3 = Color3.fromRGB(19, 25, 39)
G.TextButton_136.BackgroundTransparency = 0.5
G.TextButton_136.BorderSizePixel = 0
G.TextButton_136.Position = UDim2.new(0, 92, 0, 30)
G.TextButton_136.Selectable = false
G.TextButton_136.Size = UDim2.new(0, 76, 0, 30)
G.TextButton_136.ZIndex = 41
G.TextButton_136.AutoButtonColor = false
G.TextButton_136.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextButton_136.Text = "BOTTOM"
G.TextButton_136.TextColor3 = Color3.fromRGB(118, 134, 166)
G.TextButton_136.TextSize = 10
G.TextButton_136.Parent = G.CustomizePopup

-- UICorner_357 (UICorner)
G.UICorner_357 = Instance.new("UICorner")
G.UICorner_357.Parent = G.TextButton_136

-- UIScale (UIScale)
G.UIScale = Instance.new("UIScale")
G.UIScale.Scale = 0.60000002384185791
G.UIScale.Parent = G.OrvynMainWindow

-- OrvynReopen (TextButton)
G.OrvynReopen = Instance.new("TextButton")
G.OrvynReopen.Name = "OrvynReopen"
G.OrvynReopen.AnchorPoint = Vector2.new(0.5, 0)
G.OrvynReopen.BackgroundColor3 = Color3.fromRGB(5, 10, 7)
G.OrvynReopen.BackgroundTransparency = 0.019999999552965164
G.OrvynReopen.BorderSizePixel = 0
G.OrvynReopen.Position = UDim2.new(0, 137, 0, 0)
G.OrvynReopen.Selectable = false
G.OrvynReopen.Size = UDim2.new(0, 120, 0, 28)
G.OrvynReopen.Visible = false
G.OrvynReopen.ZIndex = 40
G.OrvynReopen.AutoButtonColor = false
G.OrvynReopen.Text = ""
G.OrvynReopen.Parent = G.OrvynHubGUI

-- UICorner_358 (UICorner)
G.UICorner_358 = Instance.new("UICorner")
G.UICorner_358.CornerRadius = UDim.new(0, 10)
G.UICorner_358.Parent = G.OrvynReopen

-- UIStroke_225 (UIStroke)
G.UIStroke_225 = Instance.new("UIStroke")
G.UIStroke_225.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_225.Color = Color3.fromRGB(55, 57, 63)
G.UIStroke_225.Transparency = 0.55000001192092896
G.UIStroke_225.Parent = G.OrvynReopen

-- OrvynTitle_2 (TextLabel)
G.OrvynTitle_2 = Instance.new("TextLabel")
G.OrvynTitle_2.Name = "OrvynTitle"
G.OrvynTitle_2.BackgroundTransparency = 1
G.OrvynTitle_2.Size = UDim2.new(1, 0, 1, 0)
G.OrvynTitle_2.ZIndex = 41
G.OrvynTitle_2.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.OrvynTitle_2.Text = "ORVYN HUB"
G.OrvynTitle_2.TextColor3 = Color3.fromRGB(48, 160, 255)
G.OrvynTitle_2.TextSize = 16
G.OrvynTitle_2.Parent = G.OrvynReopen

-- VezyMobileButtons (Frame)
G.VezyMobileButtons = Instance.new("Frame")
G.VezyMobileButtons.Name = "VezyMobileButtons"
G.VezyMobileButtons.BackgroundTransparency = 1
G.VezyMobileButtons.Position = UDim2.new(1, -168, 0.5, -101)
G.VezyMobileButtons.Size = UDim2.new(0, 150, 0, 202)
G.VezyMobileButtons.ZIndex = 100
G.VezyMobileButtons.Parent = G.OrvynHubGUI

-- MB_tpDown (TextButton)
G.MB_tpDown = Instance.new("TextButton")
G.MB_tpDown.Name = "MB_tpDown"
G.MB_tpDown.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.MB_tpDown.BorderSizePixel = 0
G.MB_tpDown.Position = UDim2.new(1, -97, 0.5, -197)
G.MB_tpDown.Selectable = false
G.MB_tpDown.Size = UDim2.new(0, 48, 0, 48)
G.MB_tpDown.ZIndex = 101
G.MB_tpDown.AutoButtonColor = false
G.MB_tpDown.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.MB_tpDown.Text = "TP DOWN"
G.MB_tpDown.TextColor3 = Color3.fromRGB(255, 255, 255)
G.MB_tpDown.TextSize = 11
G.MB_tpDown.TextStrokeColor3 = Color3.fromRGB(10, 60, 140)
G.MB_tpDown.TextWrapped = true
G.MB_tpDown.Parent = G.OrvynHubGUI

-- UIGradient_3 (UIGradient)
G.UIGradient_3 = Instance.new("UIGradient")
G.UIGradient_3.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 160, 255)), ColorSequenceKeypoint.new(1, Color3.new(0.31000000238418579, 0.68333339691162109, 1))})
G.UIGradient_3.Rotation = 135
G.UIGradient_3.Parent = G.MB_tpDown

-- UIStroke_226 (UIStroke)
G.UIStroke_226 = Instance.new("UIStroke")
G.UIStroke_226.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_226.Color = Color3.new(0.59411764144897461, 0.81372547149658203, 1)
G.UIStroke_226.Thickness = 1.5
G.UIStroke_226.Transparency = 1
G.UIStroke_226.Parent = G.MB_tpDown

-- UICorner_359 (UICorner)
G.UICorner_359 = Instance.new("UICorner")
G.UICorner_359.CornerRadius = UDim.new(0, 10)
G.UICorner_359.Parent = G.MB_tpDown

-- MB_laggerCarry (TextButton)
G.MB_laggerCarry = Instance.new("TextButton")
G.MB_laggerCarry.Name = "MB_laggerCarry"
G.MB_laggerCarry.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.MB_laggerCarry.BorderSizePixel = 0
G.MB_laggerCarry.Position = UDim2.new(1, -164, 0.5, -194)
G.MB_laggerCarry.Selectable = false
G.MB_laggerCarry.Size = UDim2.new(0, 48, 0, 48)
G.MB_laggerCarry.ZIndex = 101
G.MB_laggerCarry.AutoButtonColor = false
G.MB_laggerCarry.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.MB_laggerCarry.Text = "LAGGER\nCARRY"
G.MB_laggerCarry.TextColor3 = Color3.fromRGB(255, 255, 255)
G.MB_laggerCarry.TextSize = 11
G.MB_laggerCarry.TextStrokeColor3 = Color3.fromRGB(10, 60, 140)
G.MB_laggerCarry.TextWrapped = true
G.MB_laggerCarry.Parent = G.OrvynHubGUI

-- UIGradient_4 (UIGradient)
G.UIGradient_4 = Instance.new("UIGradient")
G.UIGradient_4.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 160, 255)), ColorSequenceKeypoint.new(1, Color3.new(0.31000000238418579, 0.68333339691162109, 1))})
G.UIGradient_4.Rotation = 135
G.UIGradient_4.Parent = G.MB_laggerCarry

-- UIStroke_227 (UIStroke)
G.UIStroke_227 = Instance.new("UIStroke")
G.UIStroke_227.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_227.Color = Color3.new(0.59411764144897461, 0.81372547149658203, 1)
G.UIStroke_227.Thickness = 1.5
G.UIStroke_227.Transparency = 1
G.UIStroke_227.Parent = G.MB_laggerCarry

-- UICorner_360 (UICorner)
G.UICorner_360 = Instance.new("UICorner")
G.UICorner_360.CornerRadius = UDim.new(0, 10)
G.UICorner_360.Parent = G.MB_laggerCarry

-- MB_autoLeft (TextButton)
G.MB_autoLeft = Instance.new("TextButton")
G.MB_autoLeft.Name = "MB_autoLeft"
G.MB_autoLeft.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.MB_autoLeft.BorderSizePixel = 0
G.MB_autoLeft.Position = UDim2.new(1, -219, 0.5, -197)
G.MB_autoLeft.Selectable = false
G.MB_autoLeft.Size = UDim2.new(0, 48, 0, 48)
G.MB_autoLeft.ZIndex = 101
G.MB_autoLeft.AutoButtonColor = false
G.MB_autoLeft.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.MB_autoLeft.Text = "AUTO\nLEFT"
G.MB_autoLeft.TextColor3 = Color3.fromRGB(255, 255, 255)
G.MB_autoLeft.TextSize = 11
G.MB_autoLeft.TextStrokeColor3 = Color3.fromRGB(10, 60, 140)
G.MB_autoLeft.TextWrapped = true
G.MB_autoLeft.Parent = G.OrvynHubGUI

-- UIGradient_5 (UIGradient)
G.UIGradient_5 = Instance.new("UIGradient")
G.UIGradient_5.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 160, 255)), ColorSequenceKeypoint.new(1, Color3.new(0.31000000238418579, 0.68333339691162109, 1))})
G.UIGradient_5.Rotation = 135
G.UIGradient_5.Parent = G.MB_autoLeft

-- UIStroke_228 (UIStroke)
G.UIStroke_228 = Instance.new("UIStroke")
G.UIStroke_228.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_228.Color = Color3.new(0.59411764144897461, 0.81372547149658203, 1)
G.UIStroke_228.Thickness = 1.5
G.UIStroke_228.Transparency = 1
G.UIStroke_228.Parent = G.MB_autoLeft

-- UICorner_361 (UICorner)
G.UICorner_361 = Instance.new("UICorner")
G.UICorner_361.CornerRadius = UDim.new(0, 10)
G.UICorner_361.Parent = G.MB_autoLeft

-- MB_autoRight (TextButton)
G.MB_autoRight = Instance.new("TextButton")
G.MB_autoRight.Name = "MB_autoRight"
G.MB_autoRight.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.MB_autoRight.BorderSizePixel = 0
G.MB_autoRight.Position = UDim2.new(1, -93, 0.5, -141)
G.MB_autoRight.Selectable = false
G.MB_autoRight.Size = UDim2.new(0, 48, 0, 48)
G.MB_autoRight.ZIndex = 101
G.MB_autoRight.AutoButtonColor = false
G.MB_autoRight.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.MB_autoRight.Text = "AUTO\nRIGHT"
G.MB_autoRight.TextColor3 = Color3.fromRGB(255, 255, 255)
G.MB_autoRight.TextSize = 11
G.MB_autoRight.TextStrokeColor3 = Color3.fromRGB(10, 60, 140)
G.MB_autoRight.TextWrapped = true
G.MB_autoRight.Parent = G.OrvynHubGUI

-- UIGradient_6 (UIGradient)
G.UIGradient_6 = Instance.new("UIGradient")
G.UIGradient_6.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 160, 255)), ColorSequenceKeypoint.new(1, Color3.new(0.31000000238418579, 0.68333339691162109, 1))})
G.UIGradient_6.Rotation = 135
G.UIGradient_6.Parent = G.MB_autoRight

-- UIStroke_229 (UIStroke)
G.UIStroke_229 = Instance.new("UIStroke")
G.UIStroke_229.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_229.Color = Color3.new(0.59411764144897461, 0.81372547149658203, 1)
G.UIStroke_229.Thickness = 1.5
G.UIStroke_229.Transparency = 1
G.UIStroke_229.Parent = G.MB_autoRight

-- UICorner_362 (UICorner)
G.UICorner_362 = Instance.new("UICorner")
G.UICorner_362.CornerRadius = UDim.new(0, 10)
G.UICorner_362.Parent = G.MB_autoRight

-- MB_drop (TextButton)
G.MB_drop = Instance.new("TextButton")
G.MB_drop.Name = "MB_drop"
G.MB_drop.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.MB_drop.BorderSizePixel = 0
G.MB_drop.Position = UDim2.new(1, -160, 0.5, -137)
G.MB_drop.Selectable = false
G.MB_drop.Size = UDim2.new(0, 48, 0, 48)
G.MB_drop.ZIndex = 101
G.MB_drop.AutoButtonColor = false
G.MB_drop.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.MB_drop.Text = "DROP\nBRAINROT"
G.MB_drop.TextColor3 = Color3.fromRGB(255, 255, 255)
G.MB_drop.TextSize = 11
G.MB_drop.TextStrokeColor3 = Color3.fromRGB(10, 60, 140)
G.MB_drop.TextWrapped = true
G.MB_drop.Parent = G.OrvynHubGUI

-- UIGradient_7 (UIGradient)
G.UIGradient_7 = Instance.new("UIGradient")
G.UIGradient_7.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 160, 255)), ColorSequenceKeypoint.new(1, Color3.new(0.31000000238418579, 0.68333339691162109, 1))})
G.UIGradient_7.Rotation = 135
G.UIGradient_7.Parent = G.MB_drop

-- UIStroke_230 (UIStroke)
G.UIStroke_230 = Instance.new("UIStroke")
G.UIStroke_230.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_230.Color = Color3.new(0.59411764144897461, 0.81372547149658203, 1)
G.UIStroke_230.Thickness = 1.5
G.UIStroke_230.Transparency = 1
G.UIStroke_230.Parent = G.MB_drop

-- UICorner_363 (UICorner)
G.UICorner_363 = Instance.new("UICorner")
G.UICorner_363.CornerRadius = UDim.new(0, 10)
G.UICorner_363.Parent = G.MB_drop

-- MB_batLock (TextButton)
G.MB_batLock = Instance.new("TextButton")
G.MB_batLock.Name = "MB_batLock"
G.MB_batLock.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.MB_batLock.BorderSizePixel = 0
G.MB_batLock.Position = UDim2.new(1, -92, 0.5, -85)
G.MB_batLock.Selectable = false
G.MB_batLock.Size = UDim2.new(0, 48, 0, 48)
G.MB_batLock.ZIndex = 101
G.MB_batLock.AutoButtonColor = false
G.MB_batLock.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.MB_batLock.Text = "BAT\nAIMBOT"
G.MB_batLock.TextColor3 = Color3.fromRGB(255, 255, 255)
G.MB_batLock.TextSize = 11
G.MB_batLock.TextStrokeColor3 = Color3.fromRGB(10, 60, 140)
G.MB_batLock.TextWrapped = true
G.MB_batLock.Parent = G.OrvynHubGUI

-- UIGradient_8 (UIGradient)
G.UIGradient_8 = Instance.new("UIGradient")
G.UIGradient_8.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 160, 255)), ColorSequenceKeypoint.new(1, Color3.new(0.31000000238418579, 0.68333339691162109, 1))})
G.UIGradient_8.Rotation = 135
G.UIGradient_8.Parent = G.MB_batLock

-- UIStroke_231 (UIStroke)
G.UIStroke_231 = Instance.new("UIStroke")
G.UIStroke_231.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_231.Color = Color3.new(0.59411764144897461, 0.81372547149658203, 1)
G.UIStroke_231.Thickness = 1.5
G.UIStroke_231.Transparency = 1
G.UIStroke_231.Parent = G.MB_batLock

-- UICorner_364 (UICorner)
G.UICorner_364 = Instance.new("UICorner")
G.UICorner_364.CornerRadius = UDim.new(0, 10)
G.UICorner_364.Parent = G.MB_batLock

-- MB_carry (TextButton)
G.MB_carry = Instance.new("TextButton")
G.MB_carry.Name = "MB_carry"
G.MB_carry.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.MB_carry.BorderSizePixel = 0
G.MB_carry.Position = UDim2.new(1, -158, 0.5, -76)
G.MB_carry.Selectable = false
G.MB_carry.Size = UDim2.new(0, 48, 0, 48)
G.MB_carry.ZIndex = 101
G.MB_carry.AutoButtonColor = false
G.MB_carry.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.MB_carry.Text = "CARRY\nSPEED"
G.MB_carry.TextColor3 = Color3.fromRGB(255, 255, 255)
G.MB_carry.TextSize = 11
G.MB_carry.TextStrokeColor3 = Color3.fromRGB(10, 60, 140)
G.MB_carry.TextWrapped = true
G.MB_carry.Parent = G.OrvynHubGUI

-- UIGradient_9 (UIGradient)
G.UIGradient_9 = Instance.new("UIGradient")
G.UIGradient_9.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 160, 255)), ColorSequenceKeypoint.new(1, Color3.new(0.31000000238418579, 0.68333339691162109, 1))})
G.UIGradient_9.Rotation = 135
G.UIGradient_9.Parent = G.MB_carry

-- UIStroke_232 (UIStroke)
G.UIStroke_232 = Instance.new("UIStroke")
G.UIStroke_232.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_232.Color = Color3.new(0.59411764144897461, 0.81372547149658203, 1)
G.UIStroke_232.Thickness = 1.5
G.UIStroke_232.Transparency = 1
G.UIStroke_232.Parent = G.MB_carry

-- UICorner_365 (UICorner)
G.UICorner_365 = Instance.new("UICorner")
G.UICorner_365.CornerRadius = UDim.new(0, 10)
G.UICorner_365.Parent = G.MB_carry

-- MB_reset (TextButton)
G.MB_reset = Instance.new("TextButton")
G.MB_reset.Name = "MB_reset"
G.MB_reset.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.MB_reset.BorderSizePixel = 0
G.MB_reset.Position = UDim2.new(1, -93, 0.5, -29)
G.MB_reset.Selectable = false
G.MB_reset.Size = UDim2.new(0, 48, 0, 48)
G.MB_reset.ZIndex = 101
G.MB_reset.AutoButtonColor = false
G.MB_reset.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.MB_reset.Text = "INSTA\nRESET"
G.MB_reset.TextColor3 = Color3.fromRGB(255, 255, 255)
G.MB_reset.TextSize = 11
G.MB_reset.TextStrokeColor3 = Color3.fromRGB(10, 60, 140)
G.MB_reset.TextWrapped = true
G.MB_reset.Parent = G.OrvynHubGUI

-- UIGradient_10 (UIGradient)
G.UIGradient_10 = Instance.new("UIGradient")
G.UIGradient_10.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 160, 255)), ColorSequenceKeypoint.new(1, Color3.new(0.31000000238418579, 0.68333339691162109, 1))})
G.UIGradient_10.Rotation = 135
G.UIGradient_10.Parent = G.MB_reset

-- UIStroke_233 (UIStroke)
G.UIStroke_233 = Instance.new("UIStroke")
G.UIStroke_233.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_233.Color = Color3.new(0.59411764144897461, 0.81372547149658203, 1)
G.UIStroke_233.Thickness = 1.5
G.UIStroke_233.Transparency = 1
G.UIStroke_233.Parent = G.MB_reset

-- UICorner_366 (UICorner)
G.UICorner_366 = Instance.new("UICorner")
G.UICorner_366.CornerRadius = UDim.new(0, 10)
G.UICorner_366.Parent = G.MB_reset

-- MB_laggerSpeed (TextButton)
G.MB_laggerSpeed = Instance.new("TextButton")
G.MB_laggerSpeed.Name = "MB_laggerSpeed"
G.MB_laggerSpeed.BackgroundColor3 = Color3.new(0.12549997866153717, 0.51750004291534424, 0.85000002384185791)
G.MB_laggerSpeed.BorderSizePixel = 0
G.MB_laggerSpeed.Position = UDim2.new(1, -157, 0.5, -20)
G.MB_laggerSpeed.Selectable = false
G.MB_laggerSpeed.Size = UDim2.new(0, 48, 0, 48)
G.MB_laggerSpeed.ZIndex = 101
G.MB_laggerSpeed.AutoButtonColor = false
G.MB_laggerSpeed.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.MB_laggerSpeed.Text = "LAGGER\nMODE"
G.MB_laggerSpeed.TextColor3 = Color3.fromRGB(255, 255, 255)
G.MB_laggerSpeed.TextSize = 11
G.MB_laggerSpeed.TextStrokeColor3 = Color3.fromRGB(10, 60, 140)
G.MB_laggerSpeed.TextWrapped = true
G.MB_laggerSpeed.Parent = G.OrvynHubGUI

-- UIGradient_11 (UIGradient)
G.UIGradient_11 = Instance.new("UIGradient")
G.UIGradient_11.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12549997866153717, 0.51750004291534424, 0.85000002384185791)), ColorSequenceKeypoint.new(1, Color3.new(0.21051765978336334, 0.59439218044281006, 0.92000001668930054))})
G.UIGradient_11.Rotation = 135
G.UIGradient_11.Parent = G.MB_laggerSpeed

-- UIStroke_234 (UIStroke)
G.UIStroke_234 = Instance.new("UIStroke")
G.UIStroke_234.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
G.UIStroke_234.Color = Color3.new(0.59411764144897461, 0.81372547149658203, 1)
G.UIStroke_234.Thickness = 2.5
G.UIStroke_234.Parent = G.MB_laggerSpeed

-- UICorner_367 (UICorner)
G.UICorner_367 = Instance.new("UICorner")
G.UICorner_367.CornerRadius = UDim.new(0, 10)
G.UICorner_367.Parent = G.MB_laggerSpeed

-- StealBar (Frame)
G.StealBar = Instance.new("Frame")
G.StealBar.Name = "StealBar"
G.StealBar.Active = true
G.StealBar.AnchorPoint = Vector2.new(0.5, 1)
G.StealBar.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
G.StealBar.BorderSizePixel = 0
G.StealBar.Position = UDim2.new(0.5, 23, 1, -19)
G.StealBar.Size = UDim2.new(0, 420, 0, 37)
G.StealBar.ZIndex = 50
G.StealBar.Parent = G.OrvynHubGUI

-- UICorner_368 (UICorner)
G.UICorner_368 = Instance.new("UICorner")
G.UICorner_368.CornerRadius = UDim.new(1, 0)
G.UICorner_368.Parent = G.StealBar

-- UIStroke_235 (UIStroke)
G.UIStroke_235 = Instance.new("UIStroke")
G.UIStroke_235.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_235.Thickness = 1.5
G.UIStroke_235.Transparency = 0.20000000298023224
G.UIStroke_235.Parent = G.StealBar

-- UIScale_2 (UIScale)
G.UIScale_2 = Instance.new("UIScale")
G.UIScale_2.Scale = 0.80000001192092896
G.UIScale_2.Parent = G.StealBar

-- StealPill (Frame)
G.StealPill = Instance.new("Frame")
G.StealPill.Name = "StealPill"
G.StealPill.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
G.StealPill.BorderSizePixel = 0
G.StealPill.ClipsDescendants = true
G.StealPill.Position = UDim2.new(0, 5, 0, 4)
G.StealPill.Size = UDim2.new(0, 190, 1, -8)
G.StealPill.ZIndex = 51
G.StealPill.Parent = G.StealBar

-- UICorner_369 (UICorner)
G.UICorner_369 = Instance.new("UICorner")
G.UICorner_369.CornerRadius = UDim.new(0, 14)
G.UICorner_369.Parent = G.StealPill

-- Fill (Frame)
G.Fill = Instance.new("Frame")
G.Fill.Name = "Fill"
G.Fill.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Fill.BorderSizePixel = 0
G.Fill.Size = UDim2.new(0, 0, 1, 0)
G.Fill.ZIndex = 52
G.Fill.Parent = G.StealPill

-- UICorner_370 (UICorner)
G.UICorner_370 = Instance.new("UICorner")
G.UICorner_370.CornerRadius = UDim.new(0, 14)
G.UICorner_370.Parent = G.Fill

-- TextLabel_151 (TextLabel)
G.TextLabel_151 = Instance.new("TextLabel")
G.TextLabel_151.BackgroundTransparency = 1
G.TextLabel_151.Position = UDim2.new(0, 16, 0, 0)
G.TextLabel_151.Size = UDim2.new(0, 90, 1, 0)
G.TextLabel_151.ZIndex = 54
G.TextLabel_151.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.TextLabel_151.Text = "STEAL"
G.TextLabel_151.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_151.TextSize = 15
G.TextLabel_151.TextXAlignment = Enum.TextXAlignment.Left
G.TextLabel_151.Parent = G.StealPill

-- StealPercent (TextLabel)
G.StealPercent = Instance.new("TextLabel")
G.StealPercent.Name = "StealPercent"
G.StealPercent.AnchorPoint = Vector2.new(1, 0)
G.StealPercent.BackgroundTransparency = 1
G.StealPercent.Position = UDim2.new(1, -16, 0, 0)
G.StealPercent.Size = UDim2.new(0, 60, 0, 29)
G.StealPercent.ZIndex = 54
G.StealPercent.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
G.StealPercent.Text = "0%"
G.StealPercent.TextColor3 = Color3.fromRGB(255, 255, 255)
G.StealPercent.TextSize = 15
G.StealPercent.TextXAlignment = Enum.TextXAlignment.Right
G.StealPercent.Parent = G.StealPill

-- Frame_343 (Frame)
G.Frame_343 = Instance.new("Frame")
G.Frame_343.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_343.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
G.Frame_343.BackgroundTransparency = 0.15000000596046448
G.Frame_343.BorderSizePixel = 0
G.Frame_343.Position = UDim2.new(0, 203, 0.5, 0)
G.Frame_343.Size = UDim2.new(0, 78, 1, -14)
G.Frame_343.ZIndex = 51
G.Frame_343.Parent = G.StealBar

-- UICorner_371 (UICorner)
G.UICorner_371 = Instance.new("UICorner")
G.UICorner_371.CornerRadius = UDim.new(1, 0)
G.UICorner_371.Parent = G.Frame_343

-- UIStroke_236 (UIStroke)
G.UIStroke_236 = Instance.new("UIStroke")
G.UIStroke_236.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_236.Thickness = 1.2000000476837158
G.UIStroke_236.Transparency = 0.30000001192092896
G.UIStroke_236.Parent = G.Frame_343

-- TextLabel_152 (TextLabel)
G.TextLabel_152 = Instance.new("TextLabel")
G.TextLabel_152.BackgroundTransparency = 1
G.TextLabel_152.Position = UDim2.new(0, 6, 0, 0)
G.TextLabel_152.Size = UDim2.new(1, -12, 1, 0)
G.TextLabel_152.ZIndex = 52
G.TextLabel_152.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_152.RichText = true
G.TextLabel_152.Text = "<font color=\"#8fb8ff\">FPS</font> <b>30</b>"
G.TextLabel_152.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_152.TextSize = 12
G.TextLabel_152.Parent = G.Frame_343

-- Frame_344 (Frame)
G.Frame_344 = Instance.new("Frame")
G.Frame_344.AnchorPoint = Vector2.new(0, 0.5)
G.Frame_344.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
G.Frame_344.BackgroundTransparency = 0.15000000596046448
G.Frame_344.BorderSizePixel = 0
G.Frame_344.Position = UDim2.new(0, 289, 0.5, 0)
G.Frame_344.Size = UDim2.new(0, 90, 1, -14)
G.Frame_344.ZIndex = 51
G.Frame_344.Parent = G.StealBar

-- UICorner_372 (UICorner)
G.UICorner_372 = Instance.new("UICorner")
G.UICorner_372.CornerRadius = UDim.new(1, 0)
G.UICorner_372.Parent = G.Frame_344

-- UIStroke_237 (UIStroke)
G.UIStroke_237 = Instance.new("UIStroke")
G.UIStroke_237.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_237.Thickness = 1.2000000476837158
G.UIStroke_237.Transparency = 0.30000001192092896
G.UIStroke_237.Parent = G.Frame_344

-- TextLabel_153 (TextLabel)
G.TextLabel_153 = Instance.new("TextLabel")
G.TextLabel_153.BackgroundTransparency = 1
G.TextLabel_153.Position = UDim2.new(0, 6, 0, 0)
G.TextLabel_153.Size = UDim2.new(1, -12, 1, 0)
G.TextLabel_153.ZIndex = 52
G.TextLabel_153.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
G.TextLabel_153.RichText = true
G.TextLabel_153.Text = "<font color=\"#8fb8ff\">PING</font> <b>43 ms</b>"
G.TextLabel_153.TextColor3 = Color3.fromRGB(255, 255, 255)
G.TextLabel_153.TextSize = 12
G.TextLabel_153.Parent = G.Frame_344

-- StealModeInfo (TextLabel)
G.StealModeInfo = Instance.new("TextLabel")
G.StealModeInfo.Name = "StealModeInfo"
G.StealModeInfo.BackgroundTransparency = 1
G.StealModeInfo.Visible = false
G.StealModeInfo.Text = "V2 62 RADIUS"
G.StealModeInfo.Parent = G.StealBar

-- Frame_345 (Frame)
G.Frame_345 = Instance.new("Frame")
G.Frame_345.AnchorPoint = Vector2.new(1, 0.5)
G.Frame_345.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
G.Frame_345.BorderSizePixel = 0
G.Frame_345.Position = UDim2.new(1, -5, 0.5, 0)
G.Frame_345.Size = UDim2.new(0, 28, 0, 28)
G.Frame_345.ZIndex = 51
G.Frame_345.Parent = G.StealBar

-- UICorner_373 (UICorner)
G.UICorner_373 = Instance.new("UICorner")
G.UICorner_373.CornerRadius = UDim.new(1, 0)
G.UICorner_373.Parent = G.Frame_345

-- UIStroke_238 (UIStroke)
G.UIStroke_238 = Instance.new("UIStroke")
G.UIStroke_238.Color = Color3.fromRGB(48, 160, 255)
G.UIStroke_238.Thickness = 1.2000000476837158
G.UIStroke_238.Transparency = 0.30000001192092896
G.UIStroke_238.Parent = G.Frame_345

-- Frame_346 (Frame)
G.Frame_346 = Instance.new("Frame")
G.Frame_346.AnchorPoint = Vector2.new(0.5, 0.5)
G.Frame_346.BackgroundColor3 = Color3.fromRGB(48, 160, 255)
G.Frame_346.BorderSizePixel = 0
G.Frame_346.Position = UDim2.new(0.5, 0, 0.5, 0)
G.Frame_346.Size = UDim2.new(0, 15, 0, 15)
G.Frame_346.ZIndex = 52
G.Frame_346.Parent = G.Frame_345

-- UICorner_374 (UICorner)
G.UICorner_374 = Instance.new("UICorner")
G.UICorner_374.CornerRadius = UDim.new(1, 0)
G.UICorner_374.Parent = G.Frame_346

-- deferred instance references
G.Minimize.SelectionImageObject = G.NoSelection
G.Customize.SelectionImageObject = G.NoSelection
G.TextButton.SelectionImageObject = G.NoSelection
G.TextButton_2.SelectionImageObject = G.NoSelection
G.TextButton_3.SelectionImageObject = G.NoSelection
G.TextButton_4.SelectionImageObject = G.NoSelection
G.TextBox.SelectionImageObject = G.NoSelection
G.TextButton_5.SelectionImageObject = G.NoSelection
G.TextButton_6.SelectionImageObject = G.NoSelection
G.TextBox_2.SelectionImageObject = G.NoSelection
G.TextBox_3.SelectionImageObject = G.NoSelection
G.TextButton_7.SelectionImageObject = G.NoSelection
G.TextButton_8.SelectionImageObject = G.NoSelection
G.TextBox_4.SelectionImageObject = G.NoSelection
G.TextButton_9.SelectionImageObject = G.NoSelection
G.TextButton_10.SelectionImageObject = G.NoSelection
G.TextButton_11.SelectionImageObject = G.NoSelection
G.TextButton_12.SelectionImageObject = G.NoSelection
G.TextButton_13.SelectionImageObject = G.NoSelection
G.TextButton_14.SelectionImageObject = G.NoSelection
G.TextButton_15.SelectionImageObject = G.NoSelection
G.TextButton_16.SelectionImageObject = G.NoSelection
G.TextButton_17.SelectionImageObject = G.NoSelection
G.TextButton_18.SelectionImageObject = G.NoSelection
G.TextButton_19.SelectionImageObject = G.NoSelection
G.TextButton_20.SelectionImageObject = G.NoSelection
G.TextBox_5.SelectionImageObject = G.NoSelection
G.TextButton_21.SelectionImageObject = G.NoSelection
G.TextButton_22.SelectionImageObject = G.NoSelection
G.TextButton_23.SelectionImageObject = G.NoSelection
G.TextButton_24.SelectionImageObject = G.NoSelection
G.TextButton_25.SelectionImageObject = G.NoSelection
G.TextButton_26.SelectionImageObject = G.NoSelection
G.TextButton_27.SelectionImageObject = G.NoSelection
G.TextButton_28.SelectionImageObject = G.NoSelection
G.TextButton_29.SelectionImageObject = G.NoSelection
G.TextButton_30.SelectionImageObject = G.NoSelection
G.TextBox_6.SelectionImageObject = G.NoSelection
G.TextButton_31.SelectionImageObject = G.NoSelection
G.TextButton_32.SelectionImageObject = G.NoSelection
G.TextButton_33.SelectionImageObject = G.NoSelection
G.TextBox_7.SelectionImageObject = G.NoSelection
G.TextButton_34.SelectionImageObject = G.NoSelection
G.TextButton_35.SelectionImageObject = G.NoSelection
G.TextButton_36.SelectionImageObject = G.NoSelection
G.TextButton_37.SelectionImageObject = G.NoSelection
G.TextButton_38.SelectionImageObject = G.NoSelection
G.TextBox_8.SelectionImageObject = G.NoSelection
G.TextButton_39.SelectionImageObject = G.NoSelection
G.TextButton_40.SelectionImageObject = G.NoSelection
G.TextButton_41.SelectionImageObject = G.NoSelection
G.TextButton_42.SelectionImageObject = G.NoSelection
G.TextButton_43.SelectionImageObject = G.NoSelection
G.TextButton_44.SelectionImageObject = G.NoSelection
G.TextButton_45.SelectionImageObject = G.NoSelection
G.TextButton_46.SelectionImageObject = G.NoSelection
G.TextButton_47.SelectionImageObject = G.NoSelection
G.TextButton_48.SelectionImageObject = G.NoSelection
G.TextButton_49.SelectionImageObject = G.NoSelection
G.TextButton_50.SelectionImageObject = G.NoSelection
G.TextButton_51.SelectionImageObject = G.NoSelection
G.TextButton_52.SelectionImageObject = G.NoSelection
G.TextButton_53.SelectionImageObject = G.NoSelection
G.TextButton_54.SelectionImageObject = G.NoSelection
G.TextButton_55.SelectionImageObject = G.NoSelection
G.TextButton_56.SelectionImageObject = G.NoSelection
G.TextBox_9.SelectionImageObject = G.NoSelection
G.TextButton_57.SelectionImageObject = G.NoSelection
G.TextButton_58.SelectionImageObject = G.NoSelection
G.TextButton_59.SelectionImageObject = G.NoSelection
G.TextButton_60.SelectionImageObject = G.NoSelection
G.TextButton_61.SelectionImageObject = G.NoSelection
G.TextButton_62.SelectionImageObject = G.NoSelection
G.TextButton_63.SelectionImageObject = G.NoSelection
G.TextButton_64.SelectionImageObject = G.NoSelection
G.TextButton_65.SelectionImageObject = G.NoSelection
G.TextButton_66.SelectionImageObject = G.NoSelection
G.TextButton_67.SelectionImageObject = G.NoSelection
G.TextButton_68.SelectionImageObject = G.NoSelection
G.TextButton_69.SelectionImageObject = G.NoSelection
G.TextButton_70.SelectionImageObject = G.NoSelection
G.TextButton_71.SelectionImageObject = G.NoSelection
G.TextButton_72.SelectionImageObject = G.NoSelection
G.TextButton_73.SelectionImageObject = G.NoSelection
G.TextButton_74.SelectionImageObject = G.NoSelection
G.TextButton_75.SelectionImageObject = G.NoSelection
G.TextButton_76.SelectionImageObject = G.NoSelection
G.TextButton_77.SelectionImageObject = G.NoSelection
G.TextButton_78.SelectionImageObject = G.NoSelection
G.TextButton_79.SelectionImageObject = G.NoSelection
G.TextButton_80.SelectionImageObject = G.NoSelection
G.TextButton_81.SelectionImageObject = G.NoSelection
G.TextButton_82.SelectionImageObject = G.NoSelection
G.TextButton_83.SelectionImageObject = G.NoSelection
G.TextButton_84.SelectionImageObject = G.NoSelection
G.TextButton_85.SelectionImageObject = G.NoSelection
G.TextButton_86.SelectionImageObject = G.NoSelection
G.TextButton_87.SelectionImageObject = G.NoSelection
G.TextButton_88.SelectionImageObject = G.NoSelection
G.TextButton_89.SelectionImageObject = G.NoSelection
G.TextButton_90.SelectionImageObject = G.NoSelection
G.TextButton_91.SelectionImageObject = G.NoSelection
G.TextButton_92.SelectionImageObject = G.NoSelection
G.TextButton_93.SelectionImageObject = G.NoSelection
G.TextButton_94.SelectionImageObject = G.NoSelection
G.TextButton_95.SelectionImageObject = G.NoSelection
G.TextButton_96.SelectionImageObject = G.NoSelection
G.TextButton_97.SelectionImageObject = G.NoSelection
G.TextButton_98.SelectionImageObject = G.NoSelection
G.TextButton_99.SelectionImageObject = G.NoSelection
G.TextButton_100.SelectionImageObject = G.NoSelection
G.TextButton_101.SelectionImageObject = G.NoSelection
G.TextButton_102.SelectionImageObject = G.NoSelection
G.TextButton_103.SelectionImageObject = G.NoSelection
G.TextButton_104.SelectionImageObject = G.NoSelection
G.TextButton_105.SelectionImageObject = G.NoSelection
G.TextButton_106.SelectionImageObject = G.NoSelection
G.TextButton_107.SelectionImageObject = G.NoSelection
G.TextButton_108.SelectionImageObject = G.NoSelection
G.TextButton_109.SelectionImageObject = G.NoSelection
G.TextButton_110.SelectionImageObject = G.NoSelection
G.TextButton_111.SelectionImageObject = G.NoSelection
G.TextButton_112.SelectionImageObject = G.NoSelection
G.TextButton_113.SelectionImageObject = G.NoSelection
G.TextButton_114.SelectionImageObject = G.NoSelection
G.TextButton_115.SelectionImageObject = G.NoSelection
G.TextButton_116.SelectionImageObject = G.NoSelection
G.TextButton_117.SelectionImageObject = G.NoSelection
G.TextButton_118.SelectionImageObject = G.NoSelection
G.TextButton_119.SelectionImageObject = G.NoSelection
G.TextButton_120.SelectionImageObject = G.NoSelection
G.TextButton_121.SelectionImageObject = G.NoSelection
G.TextButton_122.SelectionImageObject = G.NoSelection
G.TextButton_123.SelectionImageObject = G.NoSelection
G.TextButton_124.SelectionImageObject = G.NoSelection
G.TextButton_125.SelectionImageObject = G.NoSelection
G.TextButton_126.SelectionImageObject = G.NoSelection
G.TextButton_127.SelectionImageObject = G.NoSelection
G.TextButton_128.SelectionImageObject = G.NoSelection
G.TextButton_129.SelectionImageObject = G.NoSelection
G.TextButton_130.SelectionImageObject = G.NoSelection
G.TextButton_131.SelectionImageObject = G.NoSelection
G.TextButton_132.SelectionImageObject = G.NoSelection
G.TextButton_133.SelectionImageObject = G.NoSelection
G.TextButton_134.SelectionImageObject = G.NoSelection
G.TextButton_135.SelectionImageObject = G.NoSelection
G.TextButton_136.SelectionImageObject = G.NoSelection
G.OrvynReopen.SelectionImageObject = G.NoSelection
G.MB_tpDown.SelectionImageObject = G.NoSelection
G.MB_laggerCarry.SelectionImageObject = G.NoSelection
G.MB_autoLeft.SelectionImageObject = G.NoSelection
G.MB_autoRight.SelectionImageObject = G.NoSelection
G.MB_drop.SelectionImageObject = G.NoSelection
G.MB_batLock.SelectionImageObject = G.NoSelection
G.MB_carry.SelectionImageObject = G.NoSelection
G.MB_reset.SelectionImageObject = G.NoSelection
G.MB_laggerSpeed.SelectionImageObject = G.NoSelection

-- mount
G.OrvynHubGUI.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

return G.OrvynHubGUI