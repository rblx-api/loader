-- HAZ UI LIBRARY
-- LocalScript
-- HAZ HUB

local Hub = ""

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local HAZ = {}
HAZ.__index = HAZ

HAZ.Theme = {
    Background = Color3.fromRGB(10, 12, 19),
    Sidebar = Color3.fromRGB(14, 17, 27),
    Frame = Color3.fromRGB(19, 24, 37),
    Element = Color3.fromRGB(27, 34, 50),
    Accent = Color3.fromRGB(85, 145, 255),
    Accent2 = Color3.fromRGB(55, 105, 220),
    Text = Color3.fromRGB(240, 244, 255),
    Muted = Color3.fromRGB(130, 145, 170),
    Border = Color3.fromRGB(43, 54, 75),
    Green = Color3.fromRGB(80, 220, 155),
    Red = Color3.fromRGB(255, 90, 110)
}

local Theme = HAZ.Theme

local function New(class, props, parent)
    local object = Instance.new(class)

    for key, value in pairs(props or {}) do
        object[key] = value
    end

    object.Parent = parent
    return object
end

local function Corner(object, radius)
    New("UICorner", {
        CornerRadius = UDim.new(0, radius or 9)
    }, object)
end

local function Stroke(object, color)
    New("UIStroke", {
        Color = color or Theme.Border,
        Transparency = 0.2,
        Thickness = 1
    }, object)
end

local function Animate(object, properties, duration)
    local animation = TweenService:Create(
        object,
        TweenInfo.new(
            duration or 0.2,
            Enum.EasingStyle.Quart,
            Enum.EasingDirection.Out
        ),
        properties
    )
    animation:Play()
    return animation
end

local function Label(parent, value, size, color, font)
    return New("TextLabel", {
        BackgroundTransparency = 1,
        Text = value or "",
        TextSize = size or 11,
        TextColor3 = color or Theme.Text,
        Font = font or Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Size = UDim2.fromScale(1, 1)
    }, parent)
end

-- CREATE WINDOW

function HAZ.Create(title)
    local self = setmetatable({}, HAZ)

    self.Tabs = {}
    self.Elements = {}

    local old = PlayerGui:FindFirstChild("HAZLibrary")
    if old then old:Destroy() end

    local GUI = New("ScreenGui", {
        Name = "HAZLibrary",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 100
    }, PlayerGui)

    self.Gui = GUI

    local Main = New("Frame", {
        Size = UDim2.fromOffset(850, 550),
        Position = UDim2.new(0.5, -425, 0.5, -275),
        BackgroundColor3 = Theme.Background,
        BorderSizePixel = 0,
        ClipsDescendants = true
    }, GUI)

    Corner(Main, 15)
    Stroke(Main)
    self.Window = Main

    -- SIDEBAR

    local Sidebar = New("Frame", {
        Size = UDim2.new(0, 190, 1, 0),
        BackgroundColor3 = Theme.Sidebar,
        BorderSizePixel = 0
    }, Main)

    self.Sidebar = Sidebar

    local Logo = New("Frame", {
        Position = UDim2.fromOffset(18, 20),
        Size = UDim2.fromOffset(42, 42),
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0
    }, Sidebar)

    Corner(Logo, 12)

    local LogoText = Label(
        Logo, "H", 24, Theme.Text, Enum.Font.GothamBlack
    )
    LogoText.TextXAlignment = Enum.TextXAlignment.Center

    local Brand = New("TextLabel", {
        Position = UDim2.fromOffset(70, 19),
        Size = UDim2.fromOffset(110, 25),
        BackgroundTransparency = 1,
        Text = title or "HAZ HUB",
        TextColor3 = Theme.Text,
        TextSize = 16,
        Font = Enum.Font.GothamBlack,
        TextXAlignment = Enum.TextXAlignment.Left
    }, Sidebar)

    Label(Sidebar, "UI FRAMEWORK", 8, Theme.Muted, Enum.Font.GothamBold)
        .Position = UDim2.fromOffset(71, 42)
        .Size = UDim2.fromOffset(110, 15)

    local NavTitle = Label(
        Sidebar, "NAVIGATION", 9, Theme.Muted, Enum.Font.GothamBold
    )
    NavTitle.Position = UDim2.fromOffset(20, 95)
    NavTitle.Size = UDim2.fromOffset(140, 20)

    -- HEADER

    local Header = New("Frame", {
        Position = UDim2.fromOffset(190, 0),
        Size = UDim2.new(1, -190, 0, 65),
        BackgroundColor3 = Theme.Background,
        BorderSizePixel = 0
    }, Main)

    local PageTitle = Label(
        Header, "Dashboard", 17, Theme.Text, Enum.Font.GothamBlack
    )
    PageTitle.Position = UDim2.fromOffset(25, 10)
    PageTitle.Size = UDim2.fromOffset(350, 25)

    local PageSubtitle = Label(
        Header, "HAZ HUB / CONTROL CENTER", 9, Theme.Muted
    )
    PageSubtitle.Position = UDim2.fromOffset(26, 35)
    PageSubtitle.Size = UDim2.fromOffset(350, 18)

    local Close = New("TextButton", {
        Position = UDim2.new(1, -42, 0, 18),
        Size = UDim2.fromOffset(25, 27),
        BackgroundColor3 = Theme.Element,
        Text = "×",
        TextColor3 = Theme.Text,
        TextSize = 18,
        Font = Enum.Font.GothamBold,
        BorderSizePixel = 0
    }, Header)

    Corner(Close, 7)

    Close.MouseButton1Click:Connect(function()
        GUI:Destroy()
    end)

    local Minimize = New("TextButton", {
        Position = UDim2.new(1, -75, 0, 18),
        Size = UDim2.fromOffset(25, 27),
        BackgroundColor3 = Theme.Element,
        Text = "−",
        TextColor3 = Theme.Text,
        TextSize = 16,
        Font = Enum.Font.GothamBold,
        BorderSizePixel = 0
    }, Header)

    Corner(Minimize, 7)

    local Content = New("Frame", {
        Position = UDim2.fromOffset(190, 65),
        Size = UDim2.new(1, -190, 1, -65),
        BackgroundTransparency = 1
    }, Main)

    self.Content = Content

    -- DRAGGING

    local dragging = false
    local dragStart
    local startPosition

    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = Main.Position
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            local delta = input.Position - dragStart

            Main.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    local minimized = false

    Minimize.MouseButton1Click:Connect(function()
        minimized = not minimized
        Sidebar.Visible = not minimized
        Content.Visible = not minimized

        Animate(Main, {
            Size = minimized
                and UDim2.fromOffset(850, 65)
                or UDim2.fromOffset(850, 550)
        })
    end)

    self.PageTitle = PageTitle
    self.PageSubtitle = PageSubtitle
    self.Navigation = Sidebar
    self.CurrentPage = nil

    return self
end

-- CREATE TAB

function HAZ:CreateTab(name)
    local tab = {}
    tab.Parent = self
    tab.Name = name

    local Page = New("ScrollingFrame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = Theme.Accent,
        CanvasSize = UDim2.new(),
        Visible = false
    }, self.Content)

    New("UIPadding", {
        PaddingLeft = UDim.new(0, 25),
        PaddingRight = UDim.new(0, 25),
        PaddingTop = UDim.new(0, 23),
        PaddingBottom = UDim.new(0, 20)
    }, Page)

    local Nav = New("TextButton", {
        Position = UDim2.fromOffset(12, 125 + (#self.Tabs * 43)),
        Size = UDim2.new(1, -24, 0, 36),
        BackgroundColor3 = Theme.Sidebar,
        Text = "    ◈     " .. name,
        TextColor3 = Theme.Muted,
        TextSize = 10,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        BorderSizePixel = 0,
        AutoButtonColor = false
    }, self.Navigation)

    Corner(Nav, 8)

    Nav.MouseButton1Click:Connect(function()
        for _, existing in ipairs(self.Tabs) do
            existing.Page.Visible = false
            existing.Nav.BackgroundColor3 = Theme.Sidebar
            existing.Nav.TextColor3 = Theme.Muted
        end

        Page.Visible = true
        Nav.BackgroundColor3 = Color3.fromRGB(29, 49, 78)
        Nav.TextColor3 = Theme.Cyan

        self.PageTitle.Text = name
        self.PageSubtitle.Text = "HAZ HUB / " .. string.upper(name)
        self.CurrentPage = tab
    end)

    tab.Page = Page
    tab.Nav = Nav
    tab.Count = 0

    function tab:Create(kind, properties)
        properties = properties or {}
        self.Count += 1

        local y = (self.Count - 1) * ((properties.Height or 42) + 10)

        local object

        if kind == "Frame" then
            object = New("Frame", {
                Position = UDim2.fromOffset(0, y),
                Size = UDim2.new(1, 0, 0, properties.Height or 100),
                BackgroundColor3 = properties.Color or Theme.Frame,
                BorderSizePixel = 0
            }, self.Page)

            Corner(object, properties.Radius or 11)
            Stroke(object)

            if properties.Title then
                local titleLabel = Label(
                    object,
                    properties.Title,
                    11,
                    Theme.Text,
                    Enum.Font.GothamBold
                )
                titleLabel.Position = UDim2.fromOffset(14, 8)
                titleLabel.Size = UDim2.new(1, -28, 0, 22)
            end

        elseif kind == "Label" then
            object = Label(
                self.Page,
                properties.Text or "Label",
                properties.TextSize or 11,
                properties.Color or Theme.Text,
                properties.Font
            )

            object.Position = UDim2.fromOffset(0, y)
            object.Size = UDim2.new(1, 0, 0, properties.Height or 25)

        elseif kind == "Button" then
            object = New("TextButton", {
                Position = UDim2.fromOffset(0, y),
                Size = UDim2.new(1, 0, 0, properties.Height or 38),
                BackgroundColor3 = Theme.Element,
                Text = properties.Text or "Button",
                TextColor3 = Theme.Text,
                TextSize = 10,
                Font = Enum.Font.GothamBold,
                BorderSizePixel = 0,
                AutoButtonColor = false
            }, self.Page)

            Corner(object, 9)
            Stroke(object)

            object.MouseEnter:Connect(function()
                Animate(object, {BackgroundColor3 = Theme.Surface2})
            end)

            object.MouseLeave:Connect(function()
                Animate(object, {BackgroundColor3 = Theme.Element})
            end)

            object.MouseButton1Click:Connect(function()
                if properties.Callback then
                    properties.Callback()
                end
            end)

        elseif kind == "Toggle" then
            object = New("Frame", {
                Position = UDim2.fromOffset(0, y),
                Size = UDim2.new(1, 0, 0, 48),
                BackgroundColor3 = Theme.Frame,
                BorderSizePixel = 0
            }, self.Page)

            Corner(object, 9)

            local titleLabel = Label(
                object,
                properties.Text or "Toggle",
                10,
                Theme.Text,
                Enum.Font.GothamBold
            )
            titleLabel.Position = UDim2.fromOffset(12, 3)
            titleLabel.Size = UDim2.new(1, -75, 1, -6)

            local switch = New("TextButton", {
                Position = UDim2.new(1, -53, 0.5, -10),
                Size = UDim2.fromOffset(40, 20),
                BackgroundColor3 = Theme.Element,
                Text = "",
                BorderSizePixel = 0
            }, object)

            Corner(switch, 20)

            local enabled = properties.Default or false

            local knob = New("Frame", {
                Position = enabled
                    and UDim2.fromOffset(22, 2)
                    or UDim2.fromOffset(2, 2),
                Size = UDim2.fromOffset(16, 16),
                BackgroundColor3 = Theme.Text,
                BorderSizePixel = 0
            }, switch)

            Corner(knob, 20)

            local function update()
                Animate(switch, {
                    BackgroundColor3 = enabled and Theme.Accent or Theme.Element
                })

                Animate(knob, {
                    Position = enabled
                        and UDim2.fromOffset(22, 2)
                        or UDim2.fromOffset(2, 2)
                })

                if properties.Callback then
                    properties.Callback(enabled)
                end
            end

            switch.MouseButton1Click:Connect(function()
                enabled = not enabled
                update()
            end)

            object.GetValue = function()
                return enabled
            end

        elseif kind == "TextBox" then
            object = New("TextBox", {
                Position = UDim2.fromOffset(0, y),
                Size = UDim2.new(1, 0, 0, properties.Height or 40),
                BackgroundColor3 = Theme.Frame,
                Text = properties.Default or "",
                PlaceholderText = properties.Placeholder or "Enter text...",
                PlaceholderColor3 = Theme.Muted,
                TextColor3 = Theme.Text,
                TextSize = 10,
                Font = Enum.Font.Gotham,
                ClearTextOnFocus = false,
                BorderSizePixel = 0
            }, self.Page)

            Corner(object, 9)
            Stroke(object)

            New("UIPadding", {
                PaddingLeft = UDim.new(0, 12),
                PaddingRight = UDim.new(0, 12)
            }, object)

            object.FocusLost:Connect(function()
                if properties.Callback then
                    properties.Callback(object.Text)
                end
            end)

        elseif kind == "Section" then
            object = Label(
                self.Page,
                string.upper(properties.Text or "SECTION"),
                9,
                Theme.Muted,
                Enum.Font.GothamBold
            )

            object.Position = UDim2.fromOffset(0, y)
            object.Size = UDim2.new(1, 0, 0, 25)

        elseif kind == "Slider" then
            object = New("Frame", {
                Position = UDim2.fromOffset(0, y),
                Size = UDim2.new(1, 0, 0, 65),
                BackgroundColor3 = Theme.Frame,
                BorderSizePixel = 0
            }, self.Page)

            Corner(object, 9)

            local minimum = properties.Min or 0
            local maximum = properties.Max or 100
            local value = math.clamp(properties.Default or minimum, minimum, maximum)

            local titleLabel = Label(
                object,
                properties.Text or "Slider",
                10,
                Theme.Text,
                Enum.Font.GothamBold
            )
            titleLabel.Position = UDim2.fromOffset(12, 5)
            titleLabel.Size = UDim2.new(1, -24, 0, 20)

            local valueLabel = Label(
                object,
                tostring(value),
                10,
                Theme.Cyan,
                Enum.Font.GothamBold
            )
            valueLabel.Position = UDim2.new(1, -55, 0, 5)
            valueLabel.Size = UDim2.fromOffset(43, 20)
            valueLabel.TextXAlignment = Enum.TextXAlignment.Right

            local bar = New("Frame", {
                Position = UDim2.fromOffset(12, 39),
                Size = UDim2.new(1, -24, 0, 5),
                BackgroundColor3 = Theme.Element,
                BorderSizePixel = 0
            }, object)
            Corner(bar, 10)

            local fill = New("Frame", {
                Size = UDim2.new((value - minimum) / (maximum - minimum), 0, 1, 0),
                BackgroundColor3 = Theme.Accent,
                BorderSizePixel = 0
            }, bar)
            Corner(fill, 10)

            local hitbox = New("TextButton", {
                Position = UDim2.fromOffset(0, -10),
                Size = UDim2.new(1, 0, 0, 25),
                BackgroundTransparency = 1,
                Text = "",
                ZIndex = 2
            }, bar)

            local function setValue(nextValue)
                value = math.clamp(nextValue, minimum, maximum)
                local percent = (value - minimum) / (maximum - minimum)

                fill.Size = UDim2.new(percent, 0, 1, 0)
                valueLabel.Text = tostring(math.floor(value))

                if properties.Callback then
                    properties.Callback(value)
                end
            end

            hitbox.MouseButton1Down:Connect(function()
                local connection
                connection = UserInputService.InputChanged:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseMovement then
                        local percent = math.clamp(
                            (input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X,
                            0,
                            1
                        )
                        setValue(minimum + (maximum - minimum) * percent)
                    end
                end)

                local ended
                ended = UserInputService.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 then
                        connection:Disconnect()
                        ended:Disconnect()
                    end
                end)
            end)

            object.GetValue = function()
                return value
            end

        elseif kind == "Dropdown" then
            object = New("Frame", {
                Position = UDim2.fromOffset(0, y),
                Size = UDim2.new(1, 0, 0, 40),
                BackgroundColor3 = Theme.Frame,
                BorderSizePixel = 0,
                ClipsDescendants = true
            }, self.Page)

            Corner(object, 9)

            local selected = properties.Default or "Select option"

            local dropButton = New("TextButton", {
                Size = UDim2.new(1, 0, 0, 40),
                BackgroundTransparency = 1,
                Text = "   " .. (properties.Text or "Dropdown") .. "     ▾",
                TextColor3 = Theme.Text,
                TextSize = 10,
                Font = Enum.Font.GothamBold,
                TextXAlignment = Enum.TextXAlignment.Left
            }, object)

            local list = New("Frame", {
                Position = UDim2.fromOffset(0, 40),
                Size = UDim2.new(1, 0, 0, 0),
                BackgroundColor3 = Theme.Frame,
                BorderSizePixel = 0
            }, object)

            local layout = New("UIListLayout", {
                Padding = UDim.new(0, 3),
                SortOrder = Enum.SortOrder.LayoutOrder
            }, list)

            for index, option in ipairs(properties.Options or {}) do
                local optionButton = New("TextButton", {
                    Size = UDim2.new(1, -12, 0, 28),
                    BackgroundColor3 = Theme.Element,
                    Text = tostring(option),
                    TextColor3 = Theme.Text,
                    TextSize = 10,
                    Font = Enum.Font.Gotham,
                    BorderSizePixel = 0,
                    LayoutOrder = index
                }, list)

                Corner(optionButton, 6)

                optionButton.MouseButton1Click:Connect(function()
                    selected = option
                    dropButton.Text = "   " .. (properties.Text or "Dropdown") .. "  /  " .. tostring(option)

                    Animate(object, {
                        Size = UDim2.new(1, 0, 0, 40)
                    })

                    if properties.Callback then
                        properties.Callback(option)
                    end
                end)
            end

            dropButton.MouseButton1Click:Connect(function()
                local open = object.Size.Y.Offset > 40

                Animate(object, {
                    Size = UDim2.new(
                        1, 0, 0,
                        open and 40 or 40 + math.min(#(properties.Options or {}) * 31, 155)
                    )
                })
            end)

            object.GetValue = function()
                return selected
            end
        end

        if object then
            table.insert(self.Parent.Elements, object)
        end

        return object
    end

    table.insert(self.Parent.Tabs, tab)

    if #self.Parent.Tabs == 1 then
        tab.Nav:Activate()
    end

    return tab
end

-- NOTIFICATIONS

function HAZ:Notify(title, message, duration)
    local notification = New("Frame", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 350, 0, 20),
        Size = UDim2.fromOffset(290, 80),
        BackgroundColor3 = Theme.Frame,
        BorderSizePixel = 0
    }, self.Gui)

    Corner(notification, 11)
    Stroke(notification)

    local bar = New("Frame", {
        Size = UDim2.new(0, 3, 1, -20),
        Position = UDim2.fromOffset(0, 10),
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0
    }, notification)
    Corner(bar, 5)

    local titleLabel = Label(
        notification, title or "HAZ HUB", 11, Theme.Text, Enum.Font.GothamBold
    )
    titleLabel.Position = UDim2.fromOffset(15, 12)
    titleLabel.Size = UDim2.new(1, -30, 0, 20)

    local messageLabel = Label(
        notification, message or "", 9, Theme.Muted
    )
    messageLabel.Position = UDim2.fromOffset(15, 37)
    messageLabel.Size = UDim2.new(1, -30, 0, 25)

    Animate(notification, {
        Position = UDim2.new(1, -20, 0, 20)
    }, 0.35)

    task.delay(duration or 3, function()
        if notification.Parent then
            Animate(notification, {
                Position = UDim2.new(1, 350, 0, 20)
            }, 0.3)

            task.wait(0.35)
            notification:Destroy()
        end
    end)

    return notification
end

return HAZ