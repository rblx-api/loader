local Settings = { Title = "Change Clothes", Accent = Color3.fromRGB(235, 235, 235) }
local Players = game:GetService("Players")
local Avatar = game:GetService("AvatarEditorService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local ContentProvider = game:GetService("ContentProvider")
local Player = Players.LocalPlayer
local Env = getgenv()
if Env.LarpStudioClose then
    Env.LarpStudioClose()
end
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local Rig = Humanoid.RigType
local Original = Humanoid:GetAppliedDescription()
local Description = Original:Clone()
local Alive, Busy, Wearing = true, false, false
local Preview, Overlay, Pages
local Links, Hidden, Connections, History = {}, {}, {}, {}
local OverlayWorld
local Angle, Distance, SearchVersion = 0, 1, 0
local Tilt, PanX, PanY = 0, 0, 0
local PreviewLinks, PreviewSize = {}, Vector3.new(4, 6, 3)
local PreviewCenter = Vector3.zero
local SearchTypes, SearchBundles, SearchAction
local SearchInProgress = false
local LoadedResults = 0

-- Cache de recursos para que las miniaturas y texturas reutilizadas
-- aparezcan más rápido al volver a mostrarlas.
local PreloadedContent = {}
local function PreloadContent(ContentIds)
    local Pending = {}
    for _, ContentId in ipairs(ContentIds) do
        if type(ContentId) == "string" and ContentId ~= "" and not PreloadedContent[ContentId] then
            PreloadedContent[ContentId] = true
            table.insert(Pending, ContentId)
        end
    end
    if #Pending == 0 then
        return
    end
    task.spawn(function()
        pcall(function()
            ContentProvider:PreloadAsync(Pending)
        end)
    end)
end

local function PreloadModel(Model)
    if not Model then
        return
    end
    local Assets = {}
    for _, Object in ipairs(Model:GetDescendants()) do
        if Object:IsA("MeshPart") then
            table.insert(Assets, Object.MeshId)
            table.insert(Assets, Object.TextureID)
        elseif Object:IsA("SpecialMesh") then
            table.insert(Assets, Object.MeshId)
            table.insert(Assets, Object.TextureId)
        elseif Object:IsA("Decal") or Object:IsA("Texture") then
            table.insert(Assets, Object.Texture)
        elseif Object:IsA("Shirt") then
            table.insert(Assets, Object.ShirtTemplate)
        elseif Object:IsA("Pants") then
            table.insert(Assets, Object.PantsTemplate)
        elseif Object:IsA("ShirtGraphic") then
            table.insert(Assets, Object.Graphic)
        elseif Object:IsA("SurfaceAppearance") then
            table.insert(Assets, Object.ColorMap)
            table.insert(Assets, Object.MetalnessMap)
            table.insert(Assets, Object.NormalMap)
            table.insert(Assets, Object.RoughnessMap)
        end
    end
    PreloadContent(Assets)
end
local Colors = {
    Bg = Color3.fromRGB(12, 12, 13),
    Panel = Color3.fromRGB(20, 20, 22),
    Tile = Color3.fromRGB(30, 30, 33),
    Border = Color3.fromRGB(55, 55, 59),
    Text = Color3.fromRGB(245, 245, 247),
    Muted = Color3.fromRGB(165, 165, 170),
    AccentText = Color3.fromRGB(15, 15, 16),
    Selected = Color3.fromRGB(62, 62, 67),
    SelectedText = Color3.fromRGB(245, 245, 247),
    Preview = Color3.fromRGB(31, 31, 35),
}
local Lucide = {
    Search = 7734052925,
    Shirt = 7734056672,
    User = 7743875962,
    Package = 7734021469,
    Layers = 7743868936,
    Smile = 7734059095,
    Palette = 7734021595,
    Ruler = 7734052157,
    Music = 7734020554,
    Grid = 7733955179,
    Settings = 7734053495,
    Minus = 7734000129,
    Close = 7743878857,
    RotateLeft = 7734051861,
    RotateRight = 7734051957,
    ZoomIn = 7743878977,
    ZoomOut = 7743879082,
    Center = 7733765307,
    Power = 7734042493,
    Down = 7733672933,
    Check = 7733715400,
    Scan = 8997386861,
    Save = 7734052335,
    Resize = 7733771982,
}
local function Animate(Object, Duration, Goals, Ease)
    local Tween = TweenService:Create(
        Object,
        TweenInfo.new(Duration, Ease or Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
        Goals
    )
    Tween:Play()
    return Tween
end
local function New(Class, Props, Parent)
    local Object = Instance.new(Class)
    for Key, Value in pairs(Props) do
        Object[Key] = Value
    end
    Object.Parent = Parent
    return Object
end
local function Round(Object, Radius)
    New("UICorner", { CornerRadius = UDim.new(0, Radius or 10) }, Object)
    return Object
end
local function Label(Parent, Text, Position, Size, FontSize, Color)
    return New(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Text = Text,
            Position = Position,
            Size = Size,
            Font = Enum.Font.GothamMedium,
            TextSize = FontSize or 14,
            TextColor3 = Color or Colors.Text,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        },
        Parent
    )
end
local function Icon(Parent, Name, Size, Position, Color)
    local Id = type(Name) == "number" and Name or Lucide[Name]
    if not Id then
        return
    end
    return New("ImageLabel", {
        Name = "Icon",
        Image = "rbxassetid://" .. Id,
        ImageColor3 = Color or Colors.Muted,
        Position = Position,
        Size = UDim2.fromOffset(Size, Size),
        BackgroundTransparency = 1,
    }, Parent)
end
local function Button(Parent, Text, Position, Size, Primary, IconName)
    local Control = Round(
        New("TextButton", {
            Text = Text,
            Position = Position,
            Size = Size,
            BackgroundColor3 = Primary and Settings.Accent or Colors.Tile,
            TextColor3 = Primary and Colors.AccentText or Colors.Text,
            Font = Enum.Font.GothamMedium,
            TextSize = 13,
            BorderSizePixel = 0,
            AutoButtonColor = false,
        }, Parent),
        8
    )
    local Hover = New(
        "UIStroke",
        { Color = Settings.Accent, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border },
        Control
    )
    if IconName then
        local Art = Icon(Control, IconName, 16, UDim2.new(0.5, -8, 0.5, -8), Control.TextColor3)
        if Art and Text ~= "" then
            Art.Position = UDim2.new(0, 10, 0.5, -8)
            Control.TextXAlignment = Enum.TextXAlignment.Left
            New("UIPadding", { PaddingLeft = UDim.new(0, 34), PaddingRight = UDim.new(0, 7) }, Control)
            Art.Position = UDim2.new(0, -24, 0.5, -8)
        end
    end
    Control.MouseEnter:Connect(function()
        Animate(Hover, 0.16, { Transparency = 0.48 })
    end)
    Control.MouseLeave:Connect(function()
        Animate(Hover, 0.23, { Transparency = 1 })
    end)
    return Control
end
local function Track(Signal, Callback)
    local Connection = Signal:Connect(Callback)
    table.insert(Connections, Connection)
    return Connection
end
local function Border(Parent)
    return New(
        "UIStroke",
        { Color = Colors.Border, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border },
        Parent
    )
end

local Gui = New(
    "ScreenGui",
    {
        Name = "LarpStudio",
        ResetOnSpawn = false,
        IgnoreGuiInset = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = 100,
    },
    Player:WaitForChild("PlayerGui")
)
local Root = Round(
    New("CanvasGroup", {
        Name = "Window",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(1120, 680),
        BackgroundColor3 = Colors.Bg,
        BorderSizePixel = 0,
        GroupTransparency = 1,
    }, Gui),
    18
)
-- Fondo Orb animado con paleta negra, gris y blanca estilo XPLT.
local OrbLayer = (function()
    local Config = {
        Image = "rbxassetid://115422258718188",
        Columns = 6,
        Rows = 6,
        Frames = 36,
        FPS = 18,
        Width = 1020,
        Height = 1020,
        Dim = 0.08,
    }
    Root.BackgroundTransparency = 1
    local Image = New("ImageLabel", {
        Name = "OrbBackground",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Image = Config.Image,
        ImageTransparency = Config.Dim,
        ScaleType = Enum.ScaleType.Crop,
        ImageRectSize = Vector2.new(Config.Width / Config.Columns, Config.Height / Config.Rows),
        ImageRectOffset = Vector2.zero,
        ZIndex = 1,
    }, Root)
    local Shade = New("Frame", {
        Name = "OrbShade",
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 0.38,
        BorderSizePixel = 0,
        ZIndex = 1,
    }, Root)
    local Clock = 0
    Track(RunService.RenderStepped, function(Delta)
        Clock = Clock + Delta
        if Image.Parent then
            local Frame = math.floor(Clock * Config.FPS) % Config.Frames
            local FrameWidth = Image.ImageRectSize.X
            local FrameHeight = Image.ImageRectSize.Y
            Image.ImageRectOffset = Vector2.new(
                (Frame % Config.Columns) * FrameWidth,
                math.floor(Frame / Config.Columns) * FrameHeight
            )
        end
    end)
    return { Image = Image, Shade = Shade }
end)()
Border(Root)
local Scale = New("UIScale", { Scale = 1 }, Root)
local WindowFile = "LarpStudio.window.json"
local PreferredScale = 1
local MinimumScale = 0.55
local MaximumScale = 1.5
local function MaxFit()
    local CurrentCamera = workspace.CurrentCamera
    if not CurrentCamera then
        return 1
    end
    local Size = CurrentCamera.ViewportSize
    return math.clamp(math.min((Size.X - 24) / 1120, (Size.Y - 70) / 680), 0.15, MaximumScale)
end
local function Resize()
    Scale.Scale = math.min(PreferredScale, MaxFit())
end
local function BoundWindow(Position)
    local CurrentCamera = workspace.CurrentCamera
    if not CurrentCamera then
        return Position
    end
    local Size = CurrentCamera.ViewportSize
    local HalfWidth = 560 * Scale.Scale
    local HalfHeight = 340 * Scale.Scale
    local Width, Height = Size.X, math.max(1, Size.Y - 55)
    local X = Position.X.Scale * Width + Position.X.Offset
    local Y = Position.Y.Scale * Height + Position.Y.Offset
    local MarginX = math.min(HalfWidth, Width / 2)
    local MarginY = math.min(HalfHeight, Height / 2)
    return UDim2.fromScale(
        math.clamp(X, MarginX, Width - MarginX) / Width,
        math.clamp(Y, MarginY, Height - MarginY) / Height
    )
end
local function SaveWindow(Position)
    local Bound = BoundWindow(Position or Root.Position)
    local Data = { Version = 1, X = Bound.X.Scale, Y = Bound.Y.Scale, Scale = PreferredScale }
    if type(writefile) == "function" then
        pcall(function()
            writefile(WindowFile, HttpService:JSONEncode(Data))
        end)
    end
end
local function RestoreWindow()
    local Ok, Data = pcall(function()
        return HttpService:JSONDecode(readfile(WindowFile))
    end)
    if Ok and type(Data) == "table" and Data.Version == 1 then
        if type(Data.Scale) == "number" and Data.Scale == Data.Scale then
            PreferredScale = math.clamp(Data.Scale, 0.15, MaximumScale)
        end
        Resize()
        if type(Data.X) == "number" and type(Data.Y) == "number" and Data.X == Data.X and Data.Y == Data.Y then
            Root.Position = BoundWindow(UDim2.fromScale(math.clamp(Data.X, 0, 1), math.clamp(Data.Y, 0, 1)))
        end
    else
        Resize()
    end
end
RestoreWindow()
local Header = New(
    "Frame",
    {
        Name = "DragBar",
        Size = UDim2.new(1, 0, 0, 70),
        BackgroundColor3 = Color3.fromRGB(12, 12, 14),
        BackgroundTransparency = 0.24,
        BorderSizePixel = 0,
        Active = true,
    },
    Root
)
New(
    "Frame",
    {
        Position = UDim2.new(0, 0, 1, -1),
        Size = UDim2.new(1, 0, 0, 1),
        BackgroundColor3 = Colors.Border,
        BorderSizePixel = 0,
    },
    Header
)
local Mark = Round(
    New(
        "Frame",
        {
            Position = UDim2.fromOffset(20, 16),
            Size = UDim2.fromOffset(38, 38),
            BackgroundColor3 = Colors.Selected,
            BorderSizePixel = 0,
        },
        Header
    ),
    10
)
New("ImageLabel", {
    Name = "BrandIcon",
    BackgroundTransparency = 1,
    Size = UDim2.fromOffset(30, 30),
    Position = UDim2.fromOffset(4, 4),
    Image = "rbxassetid://126329262656458",
    ScaleType = Enum.ScaleType.Fit,
}, Mark)
local Title = Label(Header, Settings.Title, UDim2.fromOffset(70, 12), UDim2.fromOffset(255, 27), 21)
Title.Font = Enum.Font.GothamBold
Label(
    Header,
    "By Stev",
    UDim2.fromOffset(71, 40),
    UDim2.fromOffset(285, 16),
    11,
    Colors.Muted
)
local Close = Button(Header, "", UDim2.fromOffset(1066, 18), UDim2.fromOffset(34, 34), false, "Close")
local Minimize = Button(Header, "", UDim2.fromOffset(1025, 18), UDim2.fromOffset(34, 34), false, "Minus")
Minimize.Name = "Minimize"
-- Compact clothing-logo button shown while the editor is minimized.
local Open = Button(Gui, "", UDim2.fromOffset(18, 120), UDim2.fromOffset(46, 46), false, "Shirt")
Open.Name = "OpenEditor"
Open.Visible = false
Open.BackgroundColor3 = Colors.Tile
local OpenIcon = Open:FindFirstChild("Icon")
if OpenIcon then
    OpenIcon.Size = UDim2.fromOffset(23, 23)
    OpenIcon.Position = UDim2.new(0.5, -11.5, 0.5, -11.5)
    OpenIcon.ImageColor3 = Colors.Text
end
local Fade
Track(Minimize.Activated, function()
    if Fade then
        Fade:Cancel()
    end
    Fade = Animate(Root, 0.18, { GroupTransparency = 1 })
    Fade.Completed:Once(function(State)
        if State == Enum.PlaybackState.Completed and Alive then
            Root.Visible = false
            Open.Visible = true
        end
    end)
end)
Track(Open.Activated, function()
    if Fade then
        Fade:Cancel()
    end
    Root.Visible = true
    Open.Visible = false
    Fade = Animate(Root, 0.24, { GroupTransparency = 0 })
end)
Fade = Animate(Root, 0.32, { GroupTransparency = 0 })

local Left = Round(
    New("Frame", {
        Name = "FittingRoom",
        Position = UDim2.fromOffset(802, 88),
        Size = UDim2.fromOffset(298, 524),
        BackgroundColor3 = Colors.Panel,
        BackgroundTransparency = 0.22,
        BorderSizePixel = 0,
    }, Root),
    12
)
Border(Left)
Icon(Left, "Scan", 17, UDim2.fromOffset(15, 16), Colors.SelectedText)
Label(Left, "Live preview", UDim2.fromOffset(43, 11), UDim2.fromOffset(180, 25), 15)
local PreviewBg = Round(
    New("Frame", {
        Position = UDim2.fromOffset(13, 46),
        Size = UDim2.fromOffset(272, 340),
        BackgroundColor3 = Colors.Preview,
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }, Left),
    10
)
New(
    "UIGradient",
    { Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(101, 116, 113)), Rotation = 90 },
    PreviewBg
)
local View = New("ViewportFrame", {
    Size = UDim2.fromScale(1, 1),
    Active = true,
    BackgroundTransparency = 1,
    Ambient = Color3.fromRGB(210, 219, 224),
    LightColor = Color3.fromRGB(255, 248, 236),
    LightDirection = Vector3.new(-1, -1, -2),
}, PreviewBg)
local World = New("WorldModel", {}, View)
local Camera = New("Camera", { FieldOfView = 35 }, View)
View.CurrentCamera = Camera
local RotateLeft = Button(Left, "", UDim2.fromOffset(14, 398), UDim2.fromOffset(48, 34), false, "RotateLeft")
local RotateRight = Button(Left, "", UDim2.fromOffset(68, 398), UDim2.fromOffset(48, 34), false, "RotateRight")
local ZoomOut = Button(Left, "", UDim2.fromOffset(180, 398), UDim2.fromOffset(48, 34), false, "ZoomOut")
local ZoomIn = Button(Left, "", UDim2.fromOffset(234, 398), UDim2.fromOffset(48, 34), false, "ZoomIn")
local Wear = Button(Left, "Equip", UDim2.fromOffset(14, 445), UDim2.fromOffset(270, 39), true, "Check")
Wear.Name = "Wear"

local SearchFrame = Round(
    New(
        "Frame",
        {
            Position = UDim2.fromOffset(238, 88),
            Size = UDim2.fromOffset(450, 42),
            BackgroundColor3 = Color3.fromRGB(12, 12, 14),
            BackgroundTransparency = 0.2,
            BorderSizePixel = 0,
        },
        Root
    ),
    9
)
local SearchBorder = Border(SearchFrame)
Icon(SearchFrame, "Search", 17, UDim2.fromOffset(13, 12))
local Search = New("TextBox", {
    Name = "CatalogSearch",
    Position = UDim2.fromOffset(40, 0),
    Size = UDim2.new(1, -48, 1, 0),
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    PlaceholderText = "Search by item name, ID, or link",
    Text = "",
    ClearTextOnFocus = false,
    Font = Enum.Font.Gotham,
    TextSize = 13,
    TextColor3 = Colors.Text,
    PlaceholderColor3 = Colors.Muted,
}, SearchFrame)
Track(Search.Focused, function()
    Animate(SearchBorder, 0.18, { Color = Settings.Accent })
end)
Track(Search.FocusLost, function()
    Animate(SearchBorder, 0.22, { Color = Colors.Border })
end)
local SearchButton = Button(Root, "Search", UDim2.fromOffset(696, 88), UDim2.fromOffset(94, 42), true)
SearchButton.Name = "Search"
local CatalogTab = Button(Root, "Catalog", UDim2.fromOffset(238, 142), UDim2.fromOffset(108, 33), true, "Grid")
local OutfitTab =
    Button(Root, "Your outfit", UDim2.fromOffset(353, 142), UDim2.fromOffset(137, 33), false, "Shirt")
local Undo = Button(Root, "Undo", UDim2.fromOffset(614, 142), UDim2.fromOffset(83, 33), false, "RotateLeft")
local Reset = Button(Root, "Reset", UDim2.fromOffset(704, 142), UDim2.fromOffset(86, 33))
local CategoryLabel = Label(Root, "All items", UDim2.fromOffset(238, 189), UDim2.fromOffset(408, 25), 17)
CategoryLabel.Font = Enum.Font.GothamBold
local EditCategory =
    Button(Root, "Edit slot", UDim2.fromOffset(682, 189), UDim2.fromOffset(108, 27), false, "Settings")
EditCategory.Visible = false
local Results = New("ScrollingFrame", {
    Name = "Results",
    Position = UDim2.fromOffset(238, 225),
    Size = UDim2.fromOffset(552, 387),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Settings.Accent,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, Root)
New("UIListLayout", { Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder }, Results)
New("UIPadding", { PaddingBottom = UDim.new(0, 8) }, Results)
local Outfit = New("ScrollingFrame", {
    Name = "Outfit",
    Position = Results.Position,
    Size = Results.Size,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    Visible = false,
}, Root)
New("UIListLayout", { Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder }, Outfit)
local Footer = New(
    "Frame",
    {
        Position = UDim2.fromOffset(20, 628),
        Size = UDim2.fromOffset(1080, 1),
        BackgroundColor3 = Colors.Border,
        BorderSizePixel = 0,
    },
    Root
)
local Status =
    Label(Root, "Loading your avatar...", UDim2.fromOffset(238, 641), UDim2.fromOffset(630, 20), 11, Colors.Muted)
local More = Button(Root, "Load more", UDim2.fromOffset(938, 635), UDim2.fromOffset(127, 32), false, "Down")
local function SetStatus(Text, Error)
    if Alive then
        Status.Text = Text
        Status.TextColor3 = Error and Color3.fromRGB(255, 153, 153) or Colors.Muted
    end
end
local function ClearOverlay()
    Wearing = false
    if OverlayWorld then
        OverlayWorld:Destroy()
        OverlayWorld = nil
    elseif Overlay then
        Overlay:Destroy()
    end
    Overlay = nil
    table.clear(Links)
    for Part, Value in pairs(Hidden) do
        if Part.Parent then
            Part.LocalTransparencyModifier = Value
        end
    end
    table.clear(Hidden)
end
local function CameraFrame()
    if not Preview then
        return
    end
    local Center = PreviewCenter
    local Radius = math.max(PreviewSize.Y * 0.64, PreviewSize.X * 0.83, 2.6)
        / math.tan(math.rad(Camera.FieldOfView / 2))
        * Distance
    local Direction =
        Vector3.new(math.sin(Angle) * math.cos(Tilt), math.sin(Tilt), -math.cos(Angle) * math.cos(Tilt))
    local Base = CFrame.lookAt(Center + Direction * Radius, Center)
    Camera.CFrame = Base + Base.RightVector * PanX + Base.UpVector * PanY
end

local function GetPreviewAttachment(Model, Part)
    if Part.Parent == Model then
        return Part, CFrame.identity
    end
    local Accessory = Part:FindFirstAncestorOfClass("Accessory")
    local Handle = Accessory and Accessory:FindFirstChild("Handle")
    if not Handle or not Handle:IsA("BasePart") then
        return
    end
    local Weld = Handle:FindFirstChild("AccessoryWeld")
    local Anchor, HandleOffset
    if Weld and Weld:IsA("JointInstance") then
        if Weld.Part0 == Handle then
            Anchor, HandleOffset = Weld.Part1, Weld.C1 * Weld.C0:Inverse()
        elseif Weld.Part1 == Handle then
            Anchor, HandleOffset = Weld.Part0, Weld.C0 * Weld.C1:Inverse()
        end
    end
    if not Anchor or Anchor.Parent ~= Model then
        for _, Attachment in ipairs(Handle:GetChildren()) do
            if Attachment:IsA("Attachment") then
                for _, Body in ipairs(Model:GetChildren()) do
                    local Match = Body:IsA("BasePart") and Body:FindFirstChild(Attachment.Name)
                    if Match and Match:IsA("Attachment") then
                        return Body,
                            Match.CFrame * Attachment.CFrame:Inverse() * Handle.CFrame:ToObjectSpace(Part.CFrame)
                    end
                end
            end
        end
        return
    end
    return Anchor, HandleOffset * Handle.CFrame:ToObjectSpace(Part.CFrame)
end

local function SetPreview(Model)
    if Preview then
        Preview:Destroy()
    end
    Preview = Model
    table.clear(PreviewLinks)
    Model:PivotTo(CFrame.new())
    local RootPart = Model:FindFirstChild("HumanoidRootPart") or Model.PrimaryPart
    local Anchors = {}
    for _, Object in ipairs(Model:GetDescendants()) do
        if Object:IsA("LuaSourceContainer") or Object:IsA("Tool") then
            Object:Destroy()
        end
    end
    for _, Part in ipairs(Model:GetDescendants()) do
        if Part:IsA("BasePart") then
            local Anchor, Offset = GetPreviewAttachment(Model, Part)
            if Anchor then
                table.insert(PreviewLinks, { Part = Part, Name = Anchor.Name, Offset = Offset })
                Anchors[Part] = Anchor
            elseif RootPart and not Part:FindFirstAncestorOfClass("Accessory") then
                table.insert(
                    PreviewLinks,
                    { Part = Part, Name = RootPart.Name, Offset = RootPart.CFrame:ToObjectSpace(Part.CFrame) }
                )
                Anchors[Part] = RootPart
            else
                Part.Transparency = 1
                if RootPart then
                    Part.CFrame = RootPart.CFrame
                end
            end
            Part.Anchored = true
            Part.CanCollide = false
            Part.LocalTransparencyModifier = 0
        end
    end
    for _, Link in ipairs(PreviewLinks) do
        Link.Part.CFrame = Anchors[Link.Part].CFrame * Link.Offset
    end
    local Frame, Size = Model:GetBoundingBox()
    PreviewCenter, PreviewSize = Frame.Position, Size
    Model.Parent = World
    -- No bloquea la vista previa: las mallas y texturas se descargan en segundo plano.
    PreloadModel(Model)
    CameraFrame()
end

local function UseLivePreview()
    local Previous = Character.Archivable
    Character.Archivable = true
    local Ok, Clone = pcall(function()
        return Character:Clone()
    end)
    Character.Archivable = Previous
    if Ok and Clone then
        SetPreview(Clone)
        return true
    end
    return false
end

local function SyncPreview()
    if not Preview or not Root.Visible then
        return
    end
    local LiveRoot = Character:FindFirstChild("HumanoidRootPart")
    if not LiveRoot then
        return
    end
    for _, Link in ipairs(PreviewLinks) do
        local Target = Character:FindFirstChild(Link.Name)
        if Target and Target:IsA("BasePart") and Link.Part.Parent then
            Link.Part.CFrame = LiveRoot.CFrame:ToObjectSpace(Target.CFrame) * Link.Offset
        end
    end
end
local function BuildOverlay()
    if not Preview or not Character or not Character.Parent then
        return
    end
    ClearOverlay()
    local Model = Preview:Clone()
    Model.Name = "LarpLocalAppearance"
    local NewLinks = {}
    -- Compatibilidad con avatares de juegos que usan nombres de piezas distintos.
    -- Primero se intenta enlazar cada pieza por su nombre normal; si no existe,
    -- se conserva su posición relativa al root del avatar y se sigue ese root.
    local CharacterRoot = Character:FindFirstChild("HumanoidRootPart") or Character.PrimaryPart
    local PreviewRoot = Model:FindFirstChild("HumanoidRootPart") or Model.PrimaryPart
    for _, Part in ipairs(Model:GetDescendants()) do
        if Part:IsA("BasePart") then
            local Anchor, Offset = GetPreviewAttachment(Model, Part)
            local RealPart = Anchor and Character:FindFirstChild(Anchor.Name)
            if RealPart and RealPart:IsA("BasePart") then
                table.insert(NewLinks, { Part = Part, Target = RealPart, Offset = Offset })
            elseif CharacterRoot and PreviewRoot then
                local RootOffset = PreviewRoot.CFrame:ToObjectSpace(Part.CFrame)
                table.insert(NewLinks, { Part = Part, Target = CharacterRoot, Offset = RootOffset })
            else
                Part.Transparency = 1
            end
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanTouch = false
            Part.CanQuery = false
            Part.CastShadow = false
        end
    end
    for _, Object in ipairs(Model:GetDescendants()) do
        if Object:IsA("LuaSourceContainer") or Object:IsA("JointInstance") or Object:IsA("Constraint") then
            Object:Destroy()
        end
    end
    local ModelHumanoid = Model:FindFirstChildOfClass("Humanoid")
    if ModelHumanoid then
        ModelHumanoid.RequiresNeck = false
        ModelHumanoid.BreakJointsOnDeath = false
        ModelHumanoid.EvaluateStateMachine = false
        ModelHumanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        for _, State in ipairs(Enum.HumanoidStateType:GetEnumItems()) do
            if State ~= Enum.HumanoidStateType.None and State ~= Enum.HumanoidStateType.Physics then
                ModelHumanoid:SetStateEnabled(State, false)
            end
        end
        ModelHumanoid:ChangeState(Enum.HumanoidStateType.Physics)
    end
    if #NewLinks == 0 then
        Model:Destroy()
        SetStatus("Local wear is unavailable for this character rig.", true)
        return
    end
    Links = NewLinks
    Overlay = Model
    for _, Link in ipairs(Links) do
        Link.Part.CFrame = Link.Target.CFrame * Link.Offset
    end
    OverlayWorld = New("WorldModel", { Name = "LarpVisualWorld" }, workspace.CurrentCamera)
    Model.Parent = OverlayWorld
    Wearing = true
    Wear.Text = "Unequip"
end
local RefreshSlots
local function RenderDescription(Candidate, PushHistory)
    if Busy or not Alive then
        Candidate:Destroy()
        return false
    end
    Busy = true
    SetStatus("Building your look...")
    local Ok, Model = pcall(function()
        return Players:CreateHumanoidModelFromDescriptionAsync(Candidate, Rig)
    end)
    if not Alive then
        if Ok then
            Model:Destroy()
        end
        Candidate:Destroy()
        return false
    end
    if not Ok then
        Candidate:Destroy()
        Busy = false
        SetStatus("Couldn't load this look. The item may be unavailable or incompatible.", true)
        return false
    end
    if PushHistory then
        table.insert(History, Description:Clone())
    end
    Description:Destroy()
    Description = Candidate
    SetPreview(Model)
    if Wearing then
        BuildOverlay()
    end
    Busy = false
    if RefreshSlots then
        RefreshSlots()
    end
    SetStatus(
        Wearing and "Equipped look updated. Only you can see these items."
            or "Preview ready. Select Equip to apply it."
    )
    return true
end
local Properties = {
    Shirt = "Shirt",
    Pants = "Pants",
    TShirt = "GraphicTShirt",
    Face = "Face",
    Head = "Head",
    DynamicHead = "Head",
    Torso = "Torso",
    LeftArm = "LeftArm",
    RightArm = "RightArm",
    LeftLeg = "LeftLeg",
    RightLeg = "RightLeg",
}
local AccessoryTypes = {
    Hat = "Hat",
    HairAccessory = "Hair",
    FaceAccessory = "Face",
    NeckAccessory = "Neck",
    ShoulderAccessory = "Shoulder",
    FrontAccessory = "Front",
    BackAccessory = "Back",
    WaistAccessory = "Waist",
    TShirtAccessory = "TShirt",
    ShirtAccessory = "Shirt",
    PantsAccessory = "Pants",
    JacketAccessory = "Jacket",
    SweaterAccessory = "Sweater",
    ShortsAccessory = "Shorts",
    LeftShoeAccessory = "LeftShoe",
    RightShoeAccessory = "RightShoe",
    DressSkirtAccessory = "DressSkirt",
    EyebrowAccessory = "Eyebrow",
    EyelashAccessory = "Eyelash",
}
local Names = {}
local function AssetTypeName(Value)
    if typeof(Value) == "EnumItem" then
        return Value.Name
    end
    if type(Value) == "string" and not tonumber(Value) then
        return Value
    end
    for _, Item in ipairs(Enum.AvatarAssetType:GetEnumItems()) do
        if Item.Value == tonumber(Value) then
            return Item.Name
        end
    end
end
local RefreshOutfit
local Keep = true
local Http = game:GetService("HttpService")
local Path = "LarpStudio.outfit.json"
local Fields = {
    "Shirt",
    "Pants",
    "GraphicTShirt",
    "Face",
    "Head",
    "Torso",
    "LeftArm",
    "RightArm",
    "LeftLeg",
    "RightLeg",
    "HeightScale",
    "WidthScale",
    "DepthScale",
    "HeadScale",
    "BodyTypeScale",
    "ProportionScale",
    "HeadColor",
    "TorsoColor",
    "LeftArmColor",
    "RightArmColor",
    "LeftLegColor",
    "RightLegColor",
}
local function AddBundle(Id)
    if Busy then
        return
    end
    Busy = true
    SetStatus("Loading bundle...")
    local Ok, Candidate = pcall(function()
        local Details = game:GetService("AssetService"):GetBundleDetailsAsync(Id)
        for _, Item in ipairs(Details.Items) do
            if Item.Type == "UserOutfit" then
                return Players:GetHumanoidDescriptionFromOutfitIdAsync(Item.Id)
            end
        end
        error("Bundle has no avatar outfit")
    end)
    Busy = false
    if Ok then
        if RenderDescription(Candidate, true) then
            RefreshOutfit()
        end
    else
        SetStatus("Bundle has no loadable avatar outfit.", true)
    end
end
local function Save()
    local Data = { Version = 1, Keep = Keep, Properties = {}, Accessories = Description:GetAccessories(true) }
    for _, Key in ipairs(Fields) do
        local Value = Description[Key]
        Data.Properties[Key] = typeof(Value) == "Color3" and { Value.R, Value.G, Value.B } or Value
    end
    for _, Item in ipairs(Data.Accessories) do
        Item.AccessoryType = Item.AccessoryType.Name
    end
    writefile(Path, Http:JSONEncode(Data))
end
local function Load()
    local Candidate = Instance.new("HumanoidDescription")
    local Ok, Data = pcall(function()
        local Saved = Http:JSONDecode(readfile(Path))
        assert(Saved.Version == 1)
        for _, Key in ipairs(Fields) do
            local Value = Saved.Properties[Key]
            if Value ~= nil then
                Candidate[Key] = type(Value) == "table" and Color3.new(table.unpack(Value)) or Value
            end
        end
        for _, Item in ipairs(Saved.Accessories) do
            Item.AccessoryType = Enum.AccessoryType[Item.AccessoryType]
        end
        Candidate:SetAccessories(Saved.Accessories, true)
        return Saved
    end)
    if not Ok then
        Candidate:Destroy()
        SetStatus("Couldn't read " .. Path, true)
        return
    end
    if RenderDescription(Candidate, true) then
        Keep = Data.Keep ~= false
        RefreshOutfit()
    end
end
local function AddItem(Id, ExpectedTypes)
    if Busy then
        SetStatus("Wait for the current preview to finish.")
        return
    end
    Busy = true
    SetStatus("Looking up item " .. Id .. "...")
    local Ok, Details = pcall(function()
        return Avatar:GetItemDetailsAsync(Id, Enum.AvatarItemType.Asset)
    end)
    Busy = false
    if not Alive then
        return
    end
    if not Ok then
        SetStatus("Item lookup failed. Use an avatar asset ID, not a bundle ID.", true)
        return
    end
    local Type = AssetTypeName(Details.AssetType)
    if ExpectedTypes and not table.find(ExpectedTypes, Type) then
        SetStatus("This asset does not fit the selected slot.", true)
        return
    end
    local Candidate = Description:Clone()
    if Properties[Type] then
        Candidate[Properties[Type]] = Id
    elseif AccessoryTypes[Type] then
        local List = Candidate:GetAccessories(true)
        for _, Item in ipairs(List) do
            if Item.AssetId == Id then
                Candidate:Destroy()
                SetStatus("That item is already in your outfit.")
                return
            end
        end
        local Kind = Enum.AccessoryType[AccessoryTypes[Type]]
        local Item = { AssetId = Id, AccessoryType = Kind }
        if
            Type:find("Accessory")
            and (
                Type:find("Shirt")
                or Type:find("Pants")
                or Type:find("Jacket")
                or Type:find("Sweater")
                or Type:find("Shorts")
                or Type:find("Shoe")
                or Type:find("Skirt")
            )
        then
            Item.IsLayered = true
            Item.Order = #List + 1
        end
        table.insert(List, Item)
        Candidate:SetAccessories(List, true)
    else
        Candidate:Destroy()
        SetStatus("This asset type isn't wearable here: " .. tostring(Type), true)
        return
    end
    Names[Id] = Details.Name or tostring(Id)
    if RenderDescription(Candidate, true) then
        RefreshOutfit()
    end
end
local function ClearRows(Container)
    for _, Object in ipairs(Container:GetChildren()) do
        if Object:IsA("GuiObject") then
            Object:Destroy()
        end
    end
end
RefreshOutfit = function()
    ClearRows(Outfit)
    local Entries = {}
    for _, Item in ipairs(Description:GetAccessories(true)) do
        table.insert(Entries, { Id = Item.AssetId, Kind = Item.AccessoryType.Name })
    end
    for _, Property in ipairs({
        "Shirt",
        "Pants",
        "GraphicTShirt",
        "Face",
        "Head",
        "Torso",
        "LeftArm",
        "RightArm",
        "LeftLeg",
        "RightLeg",
    }) do
        if Description[Property] > 0 then
            table.insert(Entries, { Id = Description[Property], Kind = Property, Property = Property })
        end
    end
    for Index, Entry in ipairs(Entries) do
        local Row = Round(
            New(
                "Frame",
                {
                    Size = UDim2.new(1, -6, 0, 58),
                    BackgroundColor3 = Colors.Panel,
                    BorderSizePixel = 0,
                    LayoutOrder = Index,
                },
                Outfit
            ),
            8
        )
        New(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(4, 4),
                Size = UDim2.fromOffset(50, 50),
                Image = "rbxthumb://type=Asset&id=" .. Entry.Id .. "&w=150&h=150",
            },
            Row
        )
        Label(
            Row,
            Names[Entry.Id] or (Entry.Kind .. " · " .. Entry.Id),
            UDim2.fromOffset(64, 8),
            UDim2.fromOffset(290, 22),
            12
        )
        Label(Row, Entry.Kind, UDim2.fromOffset(64, 31), UDim2.fromOffset(290, 16), 10, Colors.Muted)
        local Remove = Button(Row, "Remove", UDim2.new(1, -82, 0, 14), UDim2.fromOffset(72, 30))
        Remove.Activated:Connect(function()
            if Busy then
                return
            end
            task.spawn(function()
                local Candidate = Description:Clone()
                if Entry.Property then
                    Candidate[Entry.Property] = 0
                else
                    local List = Candidate:GetAccessories(true)
                    for I = #List, 1, -1 do
                        if List[I].AssetId == Entry.Id then
                            table.remove(List, I)
                        end
                    end
                    Candidate:SetAccessories(List, true)
                end
                if RenderDescription(Candidate, true) then
                    RefreshOutfit()
                end
            end)
        end)
    end
    OutfitTab.Text = "Your outfit (" .. #Entries .. ")"
end
local PlayMotion, ApplyPack
local ActiveSlot
local function ShowPage(Action)
    if not Pages then
        return
    end
    local PageThumbnails = {}
    -- Bundles fijados: aparecen siempre en la lista de Avatar Bundles.
    if ActiveSlot and ActiveSlot.Kind == "Bundle" and LoadedResults == 0 then
        local FeaturedBundles = {
            { Id = 161, Name = "Snow Shredder" },
            { Id = 117218095150645, Name = "Mega Skipper" },
            { Id = 192, Name = "Korblox Deathspeaker" },
        }
        for _, Bundle in ipairs(FeaturedBundles) do
            local Id = Bundle.Id
            Names[Id] = Bundle.Name
            LoadedResults += 1
            local Row = Round(
                New(
                    "CanvasGroup",
                    {
                        GroupTransparency = 0,
                        Name = "Result_FeaturedBundle_" .. tostring(Id),
                        Size = UDim2.new(1, -8, 0, 62),
                        BackgroundColor3 = Colors.Panel,
                        BorderSizePixel = 0,
                        LayoutOrder = LoadedResults,
                    },
                    Results
                ),
                8
            )
            local Tile = Round(
                New(
                    "Frame",
                    {
                        Position = UDim2.fromOffset(7, 5),
                        Size = UDim2.fromOffset(52, 52),
                        BackgroundColor3 = Colors.Tile,
                        BorderSizePixel = 0,
                    },
                    Row
                ),
                8
            )
            local Thumbnail = New(
                "ImageLabel",
                {
                    Size = UDim2.fromScale(1, 1),
                    BackgroundTransparency = 1,
                    Image = "rbxthumb://type=BundleThumbnail&id=" .. tostring(Id) .. "&w=150&h=150",
                },
                Tile
            )
            table.insert(PageThumbnails, Thumbnail.Image)
            Label(Row, Bundle.Name, UDim2.fromOffset(70, 8), UDim2.new(1, -176, 0, 23), 13)
            Label(Row, "Avatar Bundle  /  " .. tostring(Id), UDim2.fromOffset(70, 34), UDim2.new(1, -176, 0, 18), 11, Colors.Muted)
            local Try = Button(Row, "Try on", UDim2.new(1, -86, 0, 15), UDim2.fromOffset(76, 32))
            Try.Activated:Connect(function()
                if Alive and not Busy then
                    task.defer(AddBundle, Id)
                end
            end)
            Row.GroupTransparency = 1
            Animate(Row, 0.2, { GroupTransparency = 0 })
        end
    end
    for _, Item in ipairs(Pages:GetCurrentPage()) do
        local IsBundle = Item.ItemType == "Bundle" or Item.ItemType == Enum.AvatarItemType.Bundle
        if IsBundle or Item.ItemType == "Asset" or Item.ItemType == Enum.AvatarItemType.Asset then
            local Id = Item.Id
            if not (ActiveSlot and ActiveSlot.Kind == "Bundle" and (Id == 161 or Id == 117218095150645 or Id == 192) and LoadedResults > 0) then
            Names[Id] = Item.Name
            LoadedResults += 1
            local Row = Round(
                New(
                    "CanvasGroup",
                    {
                        GroupTransparency = 0,
                        Name = "Result_" .. Id,
                        Size = UDim2.new(1, -8, 0, 62),
                        BackgroundColor3 = Colors.Panel,
                        BorderSizePixel = 0,
                        LayoutOrder = LoadedResults,
                    },
                    Results
                ),
                8
            )
            local Tile = Round(
                New(
                    "Frame",
                    {
                        Position = UDim2.fromOffset(7, 5),
                        Size = UDim2.fromOffset(52, 52),
                        BackgroundColor3 = Colors.Tile,
                        BorderSizePixel = 0,
                    },
                    Row
                ),
                8
            )
            local Thumbnail = New(
                "ImageLabel",
                {
                    Size = UDim2.fromScale(1, 1),
                    BackgroundTransparency = 1,
                    Image = "rbxthumb://type="
                        .. (IsBundle and "BundleThumbnail" or "Asset")
                        .. "&id="
                        .. Id
                        .. "&w=150&h=150",
                },
                Tile
            )
            table.insert(PageThumbnails, Thumbnail.Image)
            Label(Row, Item.Name, UDim2.fromOffset(70, 8), UDim2.new(1, -176, 0, 23), 13)
            local Kind = IsBundle and (Item.BundleType or "Bundle") or (AssetTypeName(Item.AssetType) or "Asset")
            Label(
                Row,
                tostring(Kind) .. "  /  " .. tostring(Id),
                UDim2.fromOffset(70, 34),
                UDim2.new(1, -176, 0, 18),
                11,
                Colors.Muted
            )
            local Try = Button(Row, "Try on", UDim2.new(1, -86, 0, 15), UDim2.fromOffset(76, 32))
            if LoadedResults <= 8 then
                Row.GroupTransparency = 1
                Animate(Row, 0.2 + LoadedResults * 0.012, { GroupTransparency = 0 })
            end
            Try.Activated:Connect(function()
                if not Alive then
                    return
                end
                if Action then
                    task.defer(Action, Id)
                elseif IsBundle and Kind == "Animations" then
                    task.defer(ApplyPack, Id)
                elseif Kind == "EmoteAnimation" then
                    task.defer(PlayMotion, Id, false)
                else
                    task.defer(IsBundle and AddBundle or AddItem, Id)
                end
            end)
            end
        end
    end
    -- Precarga las miniaturas de esta página en una sola tarea, sin congelar la GUI.
    PreloadContent(PageThumbnails)
    More.Visible = not Pages.IsFinished and Results.Visible
    SetStatus(
        LoadedResults > 0 and (LoadedResults .. " items loaded")
            or "No items found. Try a different name or paste an ID."
    )
end

local function SetTab(Catalog)
    Results.Visible = Catalog
    Outfit.Visible = not Catalog
    Animate(
        CatalogTab,
        0.19,
        {
            BackgroundColor3 = Catalog and Settings.Accent or Colors.Tile,
            TextColor3 = Catalog and Colors.AccentText or Colors.Text,
        }
    )
    Animate(
        OutfitTab,
        0.19,
        {
            BackgroundColor3 = Catalog and Colors.Tile or Settings.Accent,
            TextColor3 = Catalog and Colors.Text or Colors.AccentText,
        }
    )
    CatalogTab.Icon.ImageColor3 = Catalog and Colors.AccentText or Colors.Text
    OutfitTab.Icon.ImageColor3 = Catalog and Colors.Text or Colors.AccentText
    More.Visible = Catalog and Pages ~= nil and not Pages.IsFinished
end

local ActivePageAction
local function SearchItems()
    if not Alive then
        return
    end
    SearchVersion += 1
    local Version = SearchVersion
    local Query = Search.Text:match("^%s*(.-)%s*$")
    local Types, Bundles, Action = SearchTypes, SearchBundles, SearchAction
    local BundleId = tonumber(Query:match("/bundles/(%d+)")) or tonumber(Query:lower():match("^bundle%s+(%d+)$"))
    local Id =
        tonumber(Query:match("^%d+$") or Query:match("/catalog/(%d+)") or Query:match("^rbxassetid://(%d+)$"))
    SearchInProgress = false
    More.Text = "Load more"
    if BundleId then
        task.defer(Action and Bundles and Action or AddBundle, BundleId)
        return
    end
    if Id then
        if Action then
            task.defer(Action, Id)
        elseif Bundles then
            task.defer(AddBundle, Id)
        else
            task.defer(AddItem, Id, Types)
        end
        return
    end
    Pages = nil
    LoadedResults = 0
    ClearRows(Results)
    Results.CanvasPosition = Vector2.zero
    SetTab(true)
    SetStatus("Searching the Roblox catalog...")
    task.defer(function()
        local Ok, Result = pcall(function()
            local Params = CatalogSearchParams.new()
            Params.SearchKeyword = Query
            Params.IncludeOffSale = true
            Params.Limit = 30
            if Bundles then
                Params.BundleTypes = Bundles
            end
            if Types then
                local AssetTypes = {}
                for _, Name in ipairs(Types) do
                    local Valid, AssetType = pcall(function()
                        return Enum.AvatarAssetType[Name]
                    end)
                    if Valid then
                        table.insert(AssetTypes, AssetType)
                    end
                end
                assert(#AssetTypes > 0, "No catalog types available for this category")
                Params.AssetTypes = AssetTypes
            end
            return Avatar:SearchCatalogAsync(Params)
        end)
        if not Alive or Version ~= SearchVersion then
            return
        end
        if not Ok then
            SetStatus("Roblox couldn't search this category. Try again or paste an item ID.", true)
            return
        end
        Pages = Result
        ActivePageAction = Action
        ShowPage(Action)
    end)
end

Track(SearchButton.Activated, SearchItems)
Track(Search.FocusLost, function(Enter)
    if Enter then
        SearchItems()
    end
end)
Track(CatalogTab.Activated, function()
    SetTab(true)
end)
Track(OutfitTab.Activated, function()
    RefreshOutfit()
    SetTab(false)
end)
Track(More.Activated, function()
    if SearchInProgress or not Pages or Pages.IsFinished then
        return
    end
    SearchInProgress = true
    local CurrentPages, Version = Pages, SearchVersion
    More.Text = "Loading..."
    task.defer(function()
        local Ok = pcall(function()
            CurrentPages:AdvanceToNextPageAsync()
        end)
        if not Alive or Version ~= SearchVersion then
            return
        end
        SearchInProgress = false
        More.Text = "Load more"
        if Ok then
            ShowPage(ActivePageAction)
        else
            SetStatus("Couldn't load the next page. Try again.", true)
        end
    end)
end)
Track(RotateLeft.Activated, function()
    Angle -= math.rad(30)
    CameraFrame()
end)
Track(RotateRight.Activated, function()
    Angle += math.rad(30)
    CameraFrame()
end)
Track(ZoomOut.Activated, function()
    Distance = math.min(1.5, Distance + 0.1)
    CameraFrame()
end)
Track(ZoomIn.Activated, function()
    Distance = math.max(0.65, Distance - 0.1)
    CameraFrame()
end)
Track(Wear.Activated, function()
    if Busy or not Preview then
        return
    end
    if Wearing then
        ClearOverlay()
        Wear.Text = "Equip"
        SetStatus("Original appearance restored.")
    else
        BuildOverlay()
        if Wearing then
            SetStatus("Outfit equipped locally. Only you can see these items.")
        end
    end
end)
Track(Undo.Activated, function()
    if Busy or #History == 0 then
        return
    end
    task.spawn(function()
        local Previous = table.remove(History)
        if RenderDescription(Previous, false) then
            RefreshOutfit()
        end
    end)
end)
Track(Reset.Activated, function()
    if Busy then
        return
    end
    ClearOverlay()
    Wear.Text = "Equip"
    task.spawn(function()
        if RenderDescription(Original:Clone(), true) then
            UseLivePreview()
            RefreshOutfit()
        end
    end)
end)
local RestoreOnSpawn = false
Track(Player.CharacterRemoving, function()
    RestoreOnSpawn = Keep and Wearing
    ClearOverlay()
end)
Track(Player.CharacterAdded, function(NewCharacter)
    local Restore = RestoreOnSpawn or (Keep and Wearing)
    ClearOverlay()
    Character = NewCharacter
    Humanoid = NewCharacter:WaitForChild("Humanoid")
    Rig = Humanoid.RigType
    Wear.Text = "Equip"
    RestoreOnSpawn = false
    if Restore and Alive and Character == NewCharacter then
        BuildOverlay()
    end
end)
RunService:BindToRenderStep("LarpStudioAppearance", Enum.RenderPriority.Camera.Value + 1, function()
    Resize()
    SyncPreview()
    if not Wearing or not Overlay or not Character.Parent then
        return
    end
    if OverlayWorld.Parent ~= workspace.CurrentCamera then
        OverlayWorld.Parent = workspace.CurrentCamera
    end
    local CurrentCamera = workspace.CurrentCamera
    local Head = Character:FindFirstChild("Head")
    local FirstPerson = not CurrentCamera
        or (CurrentCamera.CFrame.Position - CurrentCamera.Focus.Position).Magnitude < 1.25
        or (Head and (CurrentCamera.CFrame.Position - Head.Position).Magnitude < 2)
    if FirstPerson then
        for Part, Value in pairs(Hidden) do
            if Part.Parent then
                Part.LocalTransparencyModifier = Value
            end
        end
        table.clear(Hidden)
    end
    if not FirstPerson then
        for _, Item in ipairs(Character:GetChildren()) do
            if Item:IsA("Accessory") then
                for _, Part in ipairs(Item:GetDescendants()) do
                    if Part:IsA("BasePart") then
                        if Hidden[Part] == nil then
                            Hidden[Part] = Part.LocalTransparencyModifier
                        end
                        Part.LocalTransparencyModifier = 1
                    end
                end
            end
        end
    end
    for _, Link in ipairs(Links) do
        if Link.Target.Parent and Link.Part.Parent then
            Link.Part.CFrame = Link.Target.CFrame * Link.Offset
            Link.Part.LocalTransparencyModifier = FirstPerson and 1 or 0
            if not FirstPerson and Link.Part.Parent == Overlay and Link.Part.Name ~= "HumanoidRootPart" then
                local OriginalPart = Link.Target
                if Hidden[OriginalPart] == nil then
                    Hidden[OriginalPart] = OriginalPart.LocalTransparencyModifier
                end
                OriginalPart.LocalTransparencyModifier = 1
            end
        end
    end
end)
local Input = game:GetService("UserInputService")
local DragTweenInfo = TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local function Draggable(Handle, Target)
    local Pointer, Origin, InitialPosition, Animation, Destination
    Handle.Active = true
    Track(Handle.InputBegan, function(Event)
        local Kind = Event.UserInputType
        if Kind ~= Enum.UserInputType.MouseButton1 and Kind ~= Enum.UserInputType.Touch then
            return
        end
        if Animation then
            Animation:Cancel()
        end
        Pointer, Origin, InitialPosition = Event, Event.Position, Target.Position
        Destination = nil
    end)
    Track(Input.InputChanged, function(Event)
        if not Pointer then
            return
        end
        local MovingMouse = Pointer.UserInputType == Enum.UserInputType.MouseButton1
            and Event.UserInputType == Enum.UserInputType.MouseMovement
        if Event ~= Pointer and not MovingMouse then
            return
        end
        local Delta = Event.Position - Origin
        local Goal = InitialPosition + UDim2.fromOffset(Delta.X, Delta.Y)
        local CurrentCamera = workspace.CurrentCamera
        if Target == Root then
            Goal = BoundWindow(Goal)
        elseif CurrentCamera then
            local Viewport = CurrentCamera.ViewportSize
            local Anchor = Target.AnchorPoint
            local Size = Target.AbsoluteSize
            local LeftEdge = Goal.X.Scale * Viewport.X + Goal.X.Offset - Anchor.X * Size.X
            local TopEdge = Goal.Y.Scale * Viewport.Y + Goal.Y.Offset - Anchor.Y * Size.Y
            local X = math.clamp(LeftEdge, 100 - Size.X, math.max(100 - Size.X, Viewport.X - 100))
            local Y = math.clamp(TopEdge, 0, math.max(0, Viewport.Y - 105))
            Goal += UDim2.fromOffset(X - LeftEdge, Y - TopEdge)
        end
        if Animation then
            Animation:Cancel()
        end
        Destination = Goal
        Animation = TweenService:Create(Target, DragTweenInfo, { Position = Goal })
        Animation:Play()
    end)
    Track(Input.InputEnded, function(Event)
        if
            Pointer
            and (
                Event == Pointer
                or (
                    Pointer.UserInputType == Enum.UserInputType.MouseButton1
                    and Event.UserInputType == Enum.UserInputType.MouseButton1
                )
            )
        then
            Pointer = nil
            if Target == Root and Destination then
                SaveWindow(Destination)
            end
        end
    end)
end
Draggable(Header, Root)
-- Allow the compact clothing button to be moved while the editor is minimized.
Draggable(Open, Open)

local ResizeHandle = Button(Root, "", UDim2.fromOffset(1073, 635), UDim2.fromOffset(27, 32), false, "Resize")
ResizeHandle.Name = "ResizeHandle"
local ResizePointer, ResizeStart, StartScale, StartPosition
Track(ResizeHandle.InputBegan, function(Event)
    local Kind = Event.UserInputType
    if Kind ~= Enum.UserInputType.MouseButton1 and Kind ~= Enum.UserInputType.Touch then
        return
    end
    ResizePointer, ResizeStart = Event, Event.Position
    StartScale, StartPosition = Scale.Scale, Root.Position
end)
Track(Input.InputChanged, function(Event)
    if not ResizePointer then
        return
    end
    local MovingMouse = ResizePointer.UserInputType == Enum.UserInputType.MouseButton1
        and Event.UserInputType == Enum.UserInputType.MouseMovement
    if Event ~= ResizePointer and not MovingMouse then
        return
    end
    local Delta = Event.Position - ResizeStart
    local Maximum = MaxFit()
    PreferredScale = math.clamp(
        StartScale + (Delta.X * 1120 + Delta.Y * 680) / (1120 ^ 2 + 680 ^ 2),
        math.min(MinimumScale, Maximum),
        Maximum
    )
    Resize()
    local Change = Scale.Scale - StartScale
    Root.Position = BoundWindow(StartPosition + UDim2.fromOffset(560 * Change, 340 * Change))
end)
Track(Input.InputEnded, function(Event)
    if
        ResizePointer
        and (
            Event == ResizePointer
            or (
                ResizePointer.UserInputType == Enum.UserInputType.MouseButton1
                and Event.UserInputType == Enum.UserInputType.MouseButton1
            )
        )
    then
        ResizePointer = nil
        SaveWindow()
    end
end)

local SlotsPanel = Round(
    New("Frame", {
        Name = "CategorySidebar",
        Position = UDim2.fromOffset(20, 88),
        Size = UDim2.fromOffset(206, 524),
        BackgroundColor3 = Colors.Panel,
        BorderSizePixel = 0,
    }, Root),
    12
)
Border(SlotsPanel)
Label(SlotsPanel, "Categories", UDim2.fromOffset(15, 11), UDim2.fromOffset(140, 23), 15)
local CategoryFilterFrame = Round(
    New("Frame", {
        Position = UDim2.fromOffset(11, 43),
        Size = UDim2.fromOffset(184, 33),
        BackgroundColor3 = Colors.Tile,
        BorderSizePixel = 0,
    }, SlotsPanel),
    7
)
Icon(CategoryFilterFrame, "Search", 14, UDim2.fromOffset(9, 9))
local CategoryFilter = New("TextBox", {
    Name = "CategoryFilter",
    Position = UDim2.fromOffset(31, 0),
    Size = UDim2.new(1, -37, 1, 0),
    Text = "",
    PlaceholderText = "Find a category",
    PlaceholderColor3 = Colors.Muted,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextColor3 = Colors.Text,
    BackgroundTransparency = 1,
    ClearTextOnFocus = false,
}, CategoryFilterFrame)
local TabList = New("ScrollingFrame", {
    Name = "Tabs",
    Position = UDim2.fromOffset(10, 88),
    Size = UDim2.fromOffset(188, 425),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Colors.Muted,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, SlotsPanel)
New("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, TabList)
local Detail = Round(New("CanvasGroup", {
    GroupTransparency = 1,
    Name = "SlotEditor",
    Position = UDim2.fromOffset(368, 206),
    Size = UDim2.fromOffset(292, 408),
    BackgroundColor3 = Colors.Bg,
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 10,
}, Root))
New("UIStroke", { Color = Colors.Tile, Thickness = 1 }, Detail)
local SlotTitle = Label(Detail, "", UDim2.fromOffset(14, 12), UDim2.fromOffset(222, 28), 17)
local SlotsClose = Button(Detail, "", UDim2.fromOffset(250, 12), UDim2.fromOffset(28, 28), false, "Close")
local Hint = Label(Detail, "", UDim2.fromOffset(14, 48), UDim2.fromOffset(264, 40), 12, Colors.Muted)
Hint.TextWrapped = true
local SlotBox = Round(New("TextBox", {
    Name = "SlotValue",
    Position = UDim2.fromOffset(14, 96),
    Size = UDim2.fromOffset(264, 36),
    BorderSizePixel = 0,
    BackgroundColor3 = Colors.Tile,
    TextColor3 = Colors.Text,
    PlaceholderColor3 = Colors.Muted,
    TextSize = 13,
    ClearTextOnFocus = false,
    Text = "",
}, Detail))
local ApplySlot = Button(Detail, "Apply", UDim2.fromOffset(14, 142), UDim2.fromOffset(129, 34), true)
ApplySlot.Name = "ApplySlot"
local ResetSlot = Button(Detail, "Reset slot", UDim2.fromOffset(149, 142), UDim2.fromOffset(129, 34))
local BrowseSlot = Button(Detail, "Search this tab", UDim2.fromOffset(14, 185), UDim2.fromOffset(264, 34))
local Equipped = New("ScrollingFrame", {
    Name = "Equipped",
    Position = UDim2.fromOffset(14, 234),
    Size = UDim2.fromOffset(264, 162),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, Detail)
New("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, Equipped)

local GroupOrder = {}
local function Group(Name)
    local Data = { Name = Name, Slots = {} }
    table.insert(GroupOrder, Data)
    return Data.Slots
end
local BodySlots = Group("BODY PARTS")
local ClothesSlots = Group("CLOTHING")
local AccessorySlots = Group("ACCESSORIES")
local ColorSlots = Group("BODY COLORS")
local ScaleSlots = Group("BODY SCALES")
local AnimationSlots = Group("ANIMATIONS")
local function Slot(GroupSlots, Name, Kind, Key, Types)
    table.insert(GroupSlots, { Name = Name, Kind = Kind, Key = Key, Types = Types })
end
for _, Entry in ipairs({
    { "Head", "Head", { "Head", "DynamicHead" } },
    { "Torso", "Torso", { "Torso" } },
    { "Left Arm", "LeftArm", { "LeftArm" } },
    { "Right Arm", "RightArm", { "RightArm" } },
    { "Left Leg", "LeftLeg", { "LeftLeg" } },
    { "Right Leg", "RightLeg", { "RightLeg" } },
    { "Classic Face", "Face", { "Face" } },
    { "Dynamic Head", "Head", { "DynamicHead" } },
}) do
    Slot(BodySlots, Entry[1], "Asset", Entry[2], Entry[3])
end
Slot(BodySlots, "Avatar Bundles", "Bundle")
for _, Entry in ipairs({
    { "Classic T-Shirts", "GraphicTShirt", "TShirt" },
    { "Classic Shirts", "Shirt", "Shirt" },
    { "Classic Pants", "Pants", "Pants" },
    { "T-Shirts", "TShirt", "TShirtAccessory" },
    { "Shirts", "Shirt", "ShirtAccessory" },
    { "Pants", "Pants", "PantsAccessory" },
    { "Jackets", "Jacket", "JacketAccessory" },
    { "Sweaters", "Sweater", "SweaterAccessory" },
    { "Shorts", "Shorts", "ShortsAccessory" },
    { "Dresses & Skirts", "DressSkirt", "DressSkirtAccessory" },
    { "Left Shoes", "LeftShoe", "LeftShoeAccessory" },
    { "Right Shoes", "RightShoe", "RightShoeAccessory" },
}) do
    local Kind = Entry[1]:sub(1, 7) == "Classic" and "Asset" or "Accessory"
    Slot(ClothesSlots, Entry[1], Kind, Entry[2], { Entry[3] })
end
for _, Entry in ipairs({
    { "Hats", "Hat", "Hat" },
    { "Hair", "Hair", "HairAccessory" },
    { "Face Accessories", "Face", "FaceAccessory" },
    { "Neck Accessories", "Neck", "NeckAccessory" },
    { "Shoulder Accessories", "Shoulder", "ShoulderAccessory" },
    { "Front Accessories", "Front", "FrontAccessory" },
    { "Back Accessories", "Back", "BackAccessory" },
    { "Waist Accessories", "Waist", "WaistAccessory" },
    { "Eyebrows", "Eyebrow", "EyebrowAccessory" },
    { "Eyelashes", "Eyelash", "EyelashAccessory" },
}) do
    Slot(AccessorySlots, Entry[1], "Accessory", Entry[2], { Entry[3] })
end
for _, Entry in ipairs({
    { "Head", "Head" },
    { "Torso", "Torso" },
    { "Left Arm", "LeftArm" },
    { "Right Arm", "RightArm" },
    { "Left Leg", "LeftLeg" },
    { "Right Leg", "RightLeg" },
}) do
    Slot(ColorSlots, Entry[1] .. " Color", "Color", Entry[2] .. "Color")
end
for _, Entry in ipairs({
    { "Height", "HeightScale" },
    { "Width", "WidthScale" },
    { "Depth", "DepthScale" },
    { "Head Size", "HeadScale" },
    { "Body Type", "BodyTypeScale" },
    { "Proportions", "ProportionScale" },
}) do
    Slot(ScaleSlots, Entry[1], "Scale", Entry[2])
end
Slot(AnimationSlots, "Animation Packs", "Pack")
for _, Key in ipairs({
    "IdleAnimation",
    "WalkAnimation",
    "RunAnimation",
    "JumpAnimation",
    "FallAnimation",
    "ClimbAnimation",
    "SwimAnimation",
    "MoodAnimation",
}) do
    table.insert(Fields, Key)
    Slot(AnimationSlots, Key:gsub("Animation$", " Animation"), "Animation", Key)
end
Slot(AnimationSlots, "Emotes", "Emote")

local Demo, PreviewTrack
local function StopMotion()
    if PreviewTrack then
        PreviewTrack:Destroy()
        PreviewTrack = nil
    end
    if Demo then
        Demo:Destroy()
        Demo = nil
    end
end
Track(Gui.Destroying, StopMotion)
Track(Player.CharacterRemoving, StopMotion)
PlayMotion = function(Id, Looped)
    StopMotion()
    local Target = Character:FindFirstChild("HumanoidRootPart")
    if not Preview or not Target or not workspace.CurrentCamera or Id <= 0 then
        SetStatus("Enter an animation ID and wait for your avatar to load.", true)
        return
    end
    Demo = Preview:Clone()
    Demo.Name = "LarpAnimationPreview"
    for _, Part in ipairs(Demo:GetDescendants()) do
        if Part:IsA("BasePart") then
            Part.Anchored = Part.Name == "HumanoidRootPart"
            Part.CanCollide = false
            Part.CanTouch = false
            Part.CanQuery = false
        end
    end
    local DemoHumanoid = Demo:FindFirstChildOfClass("Humanoid")
    if DemoHumanoid then
        DemoHumanoid:Destroy()
    end
    local Controller = New("AnimationController", {}, Demo)
    New("Animator", {}, Controller)
    Demo.Parent = workspace.CurrentCamera
    Demo:PivotTo(Target.CFrame * CFrame.new(4, 0, 0))
    local Animator = Demo:FindFirstChildWhichIsA("Animator", true)
    local Clip = New("Animation", { AnimationId = "rbxassetid://" .. Id })
    local Ok, Result = pcall(function()
        return Animator:LoadAnimation(Clip)
    end)
    Clip:Destroy()
    if not Ok then
        StopMotion()
        SetStatus("Roblox couldn't load that animation.", true)
        return
    end
    PreviewTrack = Result
    Result.Looped = Looped
    Result:Play()
    if not Looped then
        Result.Ended:Once(function()
            if PreviewTrack == Result then
                StopMotion()
            end
        end)
    end
    SetStatus("Playing on the local preview beside your character.")
end

local AllItems = { Name = "All items", Kind = "All" }
ActiveSlot = AllItems
local SlotButtons = {}
local function ShowSlots(Visible)
    Detail.Visible = Visible
    if Visible then
        Detail.GroupTransparency = 1
        Animate(Detail, 0.22, { GroupTransparency = 0 })
    end
    More.Visible = not Visible and Results.Visible and Pages ~= nil and not Pages.IsFinished
end
RefreshSlots = function()
    if not Detail.Visible then
        return
    end
    local Item = ActiveSlot
    SlotTitle.Text = Item.Name
    local Kind = Item.Kind
    local IsId = Kind == "Asset"
        or Kind == "Accessory"
        or Kind == "Bundle"
        or Kind == "Pack"
        or Kind == "Animation"
        or Kind == "Emote"
    SlotBox.PlaceholderText = IsId and "Paste an ID or link" or (Kind == "Color" and "#808080" or "0 to 2")
    Hint.Text = Item.Types and "Enter an asset ID or search this category."
        or ({
            Bundle = "Enter a bundle ID or search avatar bundles.",
            Pack = "Enter an animation bundle ID. The pack updates animation slots.",
            Animation = "Enter an animation ID to save and preview it.",
            Emote = "Enter the animation ID to play it locally.",
            Color = "Enter a six-digit hex color.",
            Scale = "Enter a value from 0 to 2.",
        })[Kind]
        or ""
    local Value = Item.Key and Kind ~= "Accessory" and Description[Item.Key]
    if not SlotBox:IsFocused() then
        SlotBox.Text = typeof(Value) == "Color3" and "#" .. Value:ToHex() or (Value and tostring(Value) or "")
    end
    ApplySlot.Text = Kind == "Emote" and "Play" or (Kind == "Accessory" and "Add" or "Apply")
    ResetSlot.Visible = Kind ~= "Accessory" and Kind ~= "Bundle" and Kind ~= "Pack"
    ResetSlot.Text = Kind == "Emote" and "Stop" or "Reset slot"
    BrowseSlot.Visible = Item.Types ~= nil or Kind == "Bundle" or Kind == "Animation"
    BrowseSlot.Text = Kind == "Animation" and "Play saved animation" or "Search this tab"
    ClearRows(Equipped)
    if Kind == "Bundle" then
        for _, Bundle in ipairs({
            { Id = 161, Name = "Snow Shredder" },
            { Id = 117218095150645, Name = "Mega Skipper" },
            { Id = 192, Name = "Korblox Deathspeaker" },
        }) do
            local BundleButton = Button(
                Equipped,
                Bundle.Name .. "  •  Bundle #" .. tostring(Bundle.Id),
                UDim2.new(),
                UDim2.fromOffset(256, 34),
                false,
                "Shirt"
            )
            BundleButton.Name = "FeaturedBundle_" .. tostring(Bundle.Id)
            BundleButton.Activated:Connect(function()
                if Busy or not Alive then
                    return
                end
                task.defer(AddBundle, Bundle.Id)
            end)
        end
    end
    if Kind == "Accessory" then
        for _, Accessory in ipairs(Description:GetAccessories(true)) do
            if Accessory.AccessoryType.Name == Item.Key then
                local Remove = Button(
                    Equipped,
                    "Remove " .. tostring(Names[Accessory.AssetId] or Accessory.AssetId),
                    UDim2.new(),
                    UDim2.fromOffset(256, 31)
                )
                Remove.Activated:Connect(function()
                    if Busy or not Alive then
                        return
                    end
                    local Candidate = Description:Clone()
                    local Remaining = Candidate:GetAccessories(true)
                    for Index = #Remaining, 1, -1 do
                        if Remaining[Index].AssetId == Accessory.AssetId then
                            table.remove(Remaining, Index)
                        end
                    end
                    Candidate:SetAccessories(Remaining, true)
                    task.defer(function()
                        if RenderDescription(Candidate, true) then
                            RefreshOutfit()
                        end
                    end)
                end)
            end
        end
    end
end

local function ChangeSlot(Key, Value)
    if Busy or not Alive then
        return false
    end
    local Candidate = Description:Clone()
    Candidate[Key] = Value
    if RenderDescription(Candidate, true) then
        RefreshOutfit()
        return true
    end
    return false
end
ApplyPack = function(Id)
    Busy = true
    SetStatus("Loading animation pack...")
    local Ok, Pack = pcall(function()
        local Bundle = game:GetService("AssetService"):GetBundleDetailsAsync(Id)
        for _, Item in ipairs(Bundle.Items) do
            if Item.Type == "UserOutfit" then
                return Players:GetHumanoidDescriptionFromOutfitIdAsync(Item.Id)
            end
        end
    end)
    Busy = false
    if not Alive then
        if Ok and Pack then
            Pack:Destroy()
        end
        return
    end
    if not Ok or not Pack then
        SetStatus("This bundle has no loadable outfit.", true)
        return
    end
    local Candidate = Description:Clone()
    local HasAnimation = false
    for _, Item in ipairs(AnimationSlots) do
        if Item.Key then
            Candidate[Item.Key] = Pack[Item.Key]
            HasAnimation = HasAnimation or Pack[Item.Key] > 0
        end
    end
    Pack:Destroy()
    if not HasAnimation then
        Candidate:Destroy()
        SetStatus("This bundle contains no movement animations.", true)
        return
    end
    if RenderDescription(Candidate, true) then
        RefreshOutfit()
        if Description.IdleAnimation > 0 then
            PlayMotion(Description.IdleAnimation, true)
        end
    end
end
local function CommitSlot()
    if Busy or not Alive then
        return
    end
    local Item = ActiveSlot
    local Text = SlotBox.Text:match("^%s*(.-)%s*$")
    if Item.Kind == "Color" then
        local Hex = Text:match("^#?(%x%x%x%x%x%x)$")
        if Hex then
            ChangeSlot(Item.Key, Color3.fromHex(Hex))
        else
            SetStatus("Enter a six-digit hex color.", true)
        end
        return
    end
    if Item.Kind == "Scale" then
        local Number = tonumber(Text)
        if Number and Number >= 0 and Number <= 2 then
            ChangeSlot(Item.Key, Number)
        else
            SetStatus("Enter a scale from 0 to 2.", true)
        end
        return
    end
    local Id = tonumber(
        Text:match("^%d+$")
            or Text:match("/catalog/(%d+)")
            or Text:match("/bundles/(%d+)")
            or Text:match("^rbxassetid://(%d+)$")
    )
    if not Id or Id > 9007199254740991 or (Id == 0 and Item.Kind ~= "Asset" and Item.Kind ~= "Animation") then
        SetStatus("Enter a valid Roblox ID or link.", true)
        return
    end
    if Item.Kind == "Bundle" then
        AddBundle(Id)
    elseif Item.Kind == "Pack" then
        ApplyPack(Id)
    elseif Item.Kind == "Emote" then
        PlayMotion(Id, false)
    elseif Item.Kind == "Animation" then
        if ChangeSlot(Item.Key, Id) then
            if Id > 0 then
                PlayMotion(Id, true)
            else
                StopMotion()
            end
        end
    elseif Item.Kind == "Accessory" then
        AddItem(Id, Item.Types)
    elseif Item.Kind == "Asset" then
        ChangeSlot(Item.Key, Id)
    end
end
local function SelectSlot(Item)
    ActiveSlot = Item
    CategoryLabel.Text = Item.Name
    for Other, Tab in pairs(SlotButtons) do
        local Selected = Other == Item
        Animate(Tab, 0.2, {
            BackgroundColor3 = Selected and Colors.Selected or Colors.Panel,
            TextColor3 = Selected and Colors.SelectedText or Colors.Text,
        })
        if Tab:FindFirstChild("Icon") then
            Animate(Tab.Icon, 0.2, { ImageColor3 = Selected and Colors.SelectedText or Colors.Muted })
        end
    end

    SearchTypes, SearchBundles, SearchAction = Item.Types, nil, nil
    if Item.Kind == "Bundle" then
        SearchBundles = Enum.BundleType:GetEnumItems()
    elseif Item.Kind == "Pack" then
        SearchBundles = { Enum.BundleType.Animations }
        SearchAction = ApplyPack
    elseif Item.Kind == "Emote" then
        SearchTypes = { "EmoteAnimation" }
        SearchAction = function(Id)
            PlayMotion(Id, false)
        end
    elseif Item.Kind == "Animation" then
        SearchTypes = { Item.Key }
        SearchAction = function(Id)
            if ChangeSlot(Item.Key, Id) then
                PlayMotion(Id, true)
            end
        end
    elseif Item.Kind == "Asset" then
        SearchAction = function(Id)
            ChangeSlot(Item.Key, Id)
        end
    end

    if
        Search.Text:match("^%s*%d+%s*$")
        or Search.Text:find("://", 1, true)
        or Search.Text:match("^bundle%s+%d+$")
    then
        Search.Text = ""
    end
    Search.PlaceholderText = Item == AllItems and "Search all items or paste an ID / link"
        or ("Search " .. Item.Name)
    EditCategory.Visible = Item ~= AllItems
    if Item.Kind == "Scale" or Item.Kind == "Color" then
        SearchVersion += 1
        ShowSlots(true)
        RefreshSlots()
        return
    end
    ShowSlots(false)
    SearchItems()
end

local Order = 0
local CategoryIcons = {
    ["All items"] = 7733955179,
    ["Head"] = 7743875962,
    ["Torso"] = 7743871002,
    ["Left Arm"] = 7733673539,
    ["Right Arm"] = 7733673646,
    ["Left Leg"] = 7733672282,
    ["Right Leg"] = 7733672831,
    ["Classic Face"] = 7734059095,
    ["Dynamic Head"] = 8997386861,
    ["Avatar Bundles"] = 7734021469,
    ["Classic T-Shirts"] = 7734056672,
    ["Classic Shirts"] = 7733734762,
    ["Classic Pants"] = 7733757178,
    ["T-Shirts"] = 7734075797,
    ["Shirts"] = 7743868936,
    ["Pants"] = 7733970543,
    ["Jackets"] = 7734056608,
    ["Sweaters"] = 7733978098,
    ["Shorts"] = 7743872181,
    ["Dresses & Skirts"] = 7743874367,
    ["Left Shoes"] = 7733764385,
    ["Right Shoes"] = 7733764915,
    ["Hats"] = 7733673987,
    ["Hair"] = 7734052570,
    ["Face Accessories"] = 7733954403,
    ["Neck Accessories"] = 7733911490,
    ["Shoulder Accessories"] = 7743874820,
    ["Front Accessories"] = 7733956134,
    ["Back Accessories"] = 7733917120,
    ["Waist Accessories"] = 7743877668,
    ["Eyebrows"] = 7733774602,
    ["Eyelashes"] = 7733774495,
    ["Head Color"] = 7734021595,
    ["Torso Color"] = 7733770982,
    ["Left Arm Color"] = 7743872365,
    ["Right Arm Color"] = 7734070982,
    ["Left Leg Color"] = 7733764005,
    ["Right Leg Color"] = 7734084149,
    ["Height"] = 7743870608,
    ["Width"] = 7734016210,
    ["Depth"] = 7733752575,
    ["Head Size"] = 7733992982,
    ["Body Type"] = 7734058803,
    ["Proportions"] = 7733765140,
    ["Animation Packs"] = 7734020554,
    ["Idle Animation"] = 7734021897,
    ["Walk Animation"] = 7743871480,
    ["Run Animation"] = 7733655755,
    ["Jump Animation"] = 7733723433,
    ["Fall Animation"] = 7733720604,
    ["Climb Animation"] = 7733919605,
    ["Swim Animation"] = 7733746980,
    ["Mood Animation"] = 7743870134,
    ["Emotes"] = 7734068321,
}
local function CreateCategory(Item)
    Order += 1
    local Tab = Button(TabList, Item.Name, UDim2.new(), UDim2.fromOffset(181, 32), false, CategoryIcons[Item.Name])
    Tab.Name = Item.Name
    Tab.LayoutOrder = Order
    Tab.TextSize = 12
    Tab.BackgroundColor3 = Item == AllItems and Colors.Selected or Colors.Panel
    Tab.TextColor3 = Item == AllItems and Colors.SelectedText or Colors.Text
    if Tab:FindFirstChild("Icon") then
        Tab.Icon.ImageColor3 = Item == AllItems and Colors.SelectedText or Colors.Muted
    end
    SlotButtons[Item] = Tab
    Track(Tab.Activated, function()
        SelectSlot(Item)
    end)
end
CreateCategory(AllItems)
for _, GroupData in ipairs(GroupOrder) do
    Order += 1
    local GroupTitle = Label(TabList, GroupData.Name, UDim2.new(), UDim2.fromOffset(180, 22), 10, Colors.Muted)
    GroupTitle.LayoutOrder = Order
    New("UIPadding", { PaddingLeft = UDim.new(0, 10) }, GroupTitle)
    GroupData.Title = GroupTitle
    for _, Item in ipairs(GroupData.Slots) do
        CreateCategory(Item)
    end
end
Track(CategoryFilter:GetPropertyChangedSignal("Text"), function()
    local Query = CategoryFilter.Text:lower():match("^%s*(.-)%s*$")
    SlotButtons[AllItems].Visible = Query == "" or AllItems.Name:lower():find(Query, 1, true) ~= nil
    for _, GroupData in ipairs(GroupOrder) do
        local Matched = false
        local GroupMatch = GroupData.Name:lower():find(Query, 1, true) ~= nil
        for _, Item in ipairs(GroupData.Slots) do
            local Visible = GroupMatch or Item.Name:lower():find(Query, 1, true) ~= nil
            SlotButtons[Item].Visible = Visible
            Matched = Matched or Visible
        end
        GroupData.Title.Visible = Matched
    end
    TabList.CanvasPosition = Vector2.zero
end)
Track(ApplySlot.Activated, function()
    task.defer(CommitSlot)
end)
Track(SlotBox.FocusLost, function(Enter)
    if Enter then
        task.defer(CommitSlot)
    end
end)
Track(ResetSlot.Activated, function()
    if Busy then
        return
    end
    if ActiveSlot.Kind == "Emote" then
        StopMotion()
        return
    end
    if ActiveSlot.Key then
        task.defer(ChangeSlot, ActiveSlot.Key, Original[ActiveSlot.Key])
    end
end)
Track(BrowseSlot.Activated, function()
    if ActiveSlot.Kind == "Animation" then
        PlayMotion(Description[ActiveSlot.Key], true)
        return
    end
    ShowSlots(false)
    SearchItems()
end)
Track(EditCategory.Activated, function()
    ShowSlots(not Detail.Visible)
    if Detail.Visible then
        RefreshSlots()
    end
end)
Track(SlotsClose.Activated, function()
    ShowSlots(false)
end)
Track(Minimize.Activated, function()
    ShowSlots(false)
end)

local Gesture, LastPointer, Panning
Track(View.InputBegan, function(Event)
    local Kind = Event.UserInputType
    if
        Kind == Enum.UserInputType.MouseButton1
        or Kind == Enum.UserInputType.MouseButton2
        or Kind == Enum.UserInputType.Touch
    then
        Gesture, LastPointer = Event, Event.Position
        Panning = Kind == Enum.UserInputType.MouseButton2
    end
end)
Track(Input.InputChanged, function(Event)
    if not Gesture then
        return
    end
    local Mouse = Gesture.UserInputType ~= Enum.UserInputType.Touch
        and Event.UserInputType == Enum.UserInputType.MouseMovement
    if Event ~= Gesture and not Mouse then
        return
    end
    local Delta = Event.Position - LastPointer
    LastPointer = Event.Position
    if Panning then
        PanX = math.clamp(PanX - Delta.X * 0.018, -8, 8)
        PanY = math.clamp(PanY + Delta.Y * 0.018, -8, 8)
    else
        Angle += Delta.X * 0.012
        Tilt = math.clamp(Tilt + Delta.Y * 0.008, -1.15, 1.15)
    end
    CameraFrame()
end)
Track(Input.InputEnded, function(Event)
    if Event == Gesture then
        Gesture = nil
    end
end)
Track(View.InputChanged, function(Event)
    if Event.UserInputType == Enum.UserInputType.MouseWheel then
        Distance = math.clamp(Distance - Event.Position.Z * 0.09, 0.48, 2)
        CameraFrame()
    end
end)
local CenterView = Button(Left, "", UDim2.fromOffset(124, 398), UDim2.fromOffset(48, 34), false, "Center")
Track(CenterView.Activated, function()
    Angle, Tilt, PanX, PanY, Distance = 0, 0, 0, 0, 1
    CameraFrame()
end)

local SettingsButton =
    Button(Header, "Settings", UDim2.fromOffset(912, 18), UDim2.fromOffset(106, 34), false, "Settings")
local Panel = Round(
    New(
        "CanvasGroup",
        {
            GroupTransparency = 1,
            Position = UDim2.fromScale(0.56, 0.29),
            Size = UDim2.fromOffset(270, 183),
            BackgroundColor3 = Colors.Panel,
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = 5,
        },
        Gui
    ),
    12
)
Border(Panel)
local SettingsTitle = Label(Panel, "Settings", UDim2.fromOffset(14, 6), UDim2.fromOffset(200, 30), 14)
local SettingsClose = Button(Panel, "", UDim2.fromOffset(230, 8), UDim2.fromOffset(28, 28), false, "Close")
Track(SettingsClose.Activated, function()
    Panel.Visible = false
end)
SettingsTitle.Active = true
Draggable(SettingsTitle, Panel)
local KeepButton = Button(Panel, "Keep after respawn: On", UDim2.fromOffset(14, 43), UDim2.fromOffset(242, 32))
local SaveButton = Button(Panel, "Save outfit JSON", UDim2.fromOffset(14, 80), UDim2.fromOffset(216, 30))
local LoadButton = Button(Panel, "Load outfit JSON", UDim2.fromOffset(14, 117), UDim2.fromOffset(216, 30))
local function RefreshSettings()
    KeepButton.Text = Keep and "Keep after respawn: On" or "Keep after respawn: Off"
end
Track(SettingsButton.Activated, function()
    Panel.Visible = not Panel.Visible
    if Panel.Visible then
        Panel.GroupTransparency = 1
        Animate(Panel, 0.24, { GroupTransparency = 0 })
    end
end)
Track(Minimize.Activated, function()
    Panel.Visible = false
end)
Track(KeepButton.Activated, function()
    Keep = not Keep
    RefreshSettings()
end)
Track(SaveButton.Activated, function()
    local Ok = pcall(Save)
    SetStatus(Ok and ("Saved " .. Path) or "JSON save failed.", not Ok)
end)
Track(LoadButton.Activated, function()
    if Busy then
        return
    end
    Load()
    if Alive then
        RefreshSettings()
    end
end)
local function Cleanup()
    if not Alive then
        return
    end
    Alive = false
    StopMotion()
    RunService:UnbindFromRenderStep("LarpStudioAppearance")
    ClearOverlay()
    for _, Connection in ipairs(Connections) do
        Connection:Disconnect()
    end
    for _, Old in ipairs(History) do
        Old:Destroy()
    end
    Original:Destroy()
    Description:Destroy()
    Gui:Destroy()
    Env.LarpStudioClose = nil
end
Env.LarpStudioClose = Cleanup
local Unload = Button(Header, "Unload", UDim2.fromOffset(810, 18), UDim2.fromOffset(95, 34), false, "Power")
Unload.Name = "Unload"
Track(Unload.Activated, Cleanup)
Track(Close.Activated, Cleanup)
task.spawn(function()
    if UseLivePreview() or RenderDescription(Description:Clone(), false) then
        RefreshOutfit()
        SearchItems()
    end
end)
 end
end)