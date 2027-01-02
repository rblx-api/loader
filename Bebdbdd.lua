-- Deobfed & Leaked By Weekly
-- discord.gg/czsources

local players = game:GetService("Players")
local tweenService = game:GetService("TweenService")
local userInputService = game:GetService("UserInputService")
local contentProvider = game:GetService("ContentProvider")
local coreGui = game:GetService("CoreGui")
local soundService = game:GetService("SoundService")
local debris = game:GetService("Debris")
local new = Instance.new
local v1 = task.delay
local v2 = task.wait
local v3 = task.spawn
local floor = math.floor
local huge = math.huge
local random = math.random
local format = string.format
local tonumber = tonumber
local tostring = tostring
local pcall = pcall
local pairs = pairs
local contentProvider2 = contentProvider
local localPlayer = players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")

local function f1()
  if typeof(gethui) == "function" then
    local v4, v5 = pcall(gethui)

    if v4 and v5 then
      return v5
    end
  end

  return coreGui
end

local v6 = 87298
local v7 = 0.3

if userInputService.TouchEnabled and not userInputService.KeyboardEnabled then
  v7 = 0.45
end

local v8 = 20
local v9 = 164 + v8
local color = Color3.fromRGB(38, 61, 143)
local color2 = Color3.fromRGB(51, 95, 255)
local v10 = 20
local v11 = 212 + v10
local text = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"

local function getJoined(p1)
  local v12 = {}

  for i = 1, p1 do
    local v13 = random(1, #text)
    v12[i] = text:sub(v13, v13)
  end

  return table.concat(v12)
end

local function getGsub(p2)
  return tostring(p2):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
end

local function f2(clone, key, p3)
  local function f3()
    clone[key] = p3
  end
end

local function f4(p4, key2)
  local v14, v15 = pcall(function() return p4[key2] end)
  return v14 and v15 or nil
end

local function f5(p5, p6)
  local v16, v17 = pcall(new, p5)

  if not v16 or not v17 then
    return nil
  end

  if p6 then
    for v18, v19 in pairs(p6) do
      f2(v17, v18, v19)
    end
  end

  return v17
end

local v20

local function f6()
  if v20 and f4(v20, "Parent") then
    f2(v20, "Text", getGsub(v6))
  end
end

local function create(p7, instance)
  local parent = f5("Frame", {
    Size = UDim2.new(v7, 0, 0, v11),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.54, 0),
    BackgroundColor3 = Color3.fromRGB(25, 26, 31),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 11,
    Name = getJoined(10),
    Parent = instance,
  })
  f5("UICorner", { CornerRadius = UDim.new(0, 10), Parent = parent })

  tweenService:Create(p7, TweenInfo.new(0.28, Enum.EasingStyle.Linear), {
    BackgroundTransparency = 0.45,
  }):Play()
  tweenService:Create(parent, TweenInfo.new(
    0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out
  ), { Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundTransparency = 0 }):Play()

  f5("TextLabel", {
    Size = UDim2.new(1, -20, 0, 52),
    Position = UDim2.new(0, 14, 0, 0),
    BackgroundTransparency = 1,
    Text = "Purchase completed",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 18,
    Font = Enum.Font.BuilderSansMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Center,
    ZIndex = 12,
    Name = getJoined(10),
    Parent = parent,
  })
  local parent2 = f5("ImageButton", {
    Size = UDim2.new(0, 44, 0, 52),
    Position = UDim2.new(1, -44, 0, 0),
    BackgroundTransparency = 1,
    Image = "",
    ZIndex = 12,
    Name = getJoined(10),
    Parent = parent,
  })

  f5("ImageLabel", {
    Size = UDim2.new(0, 22, 0, 22),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundTransparency = 1,
    Image = "rbxassetid://6031094678",
    ImageColor3 = Color3.fromRGB(210, 210, 210),
    ScaleType = Enum.ScaleType.Fit,
    ZIndex = 13,
    Name = getJoined(10),
    Parent = parent2,
  })
  f5("ImageLabel", {
    Size = UDim2.new(0, 62, 0, 62),
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, -2, 0, 66),
    BackgroundTransparency = 1,
    Image = "rbxassetid://135084016839600",
    ScaleType = Enum.ScaleType.Fit,
    ZIndex = 12,
    Name = getJoined(10),
    Parent = parent,
  })

  local v21 = 128
  f5("TextLabel", {
    Size = UDim2.new(1, -28, 0, 36),
    Position = UDim2.new(0, 14, 0, v21),
    BackgroundTransparency = 1,
    Text = 'You have successfully bought "[GIFT] Admin Commands".',
    TextColor3 = Color3.fromRGB(200, 200, 200),
    TextSize = 13,
    Font = Enum.Font.BuilderSansMedium,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Center,
    TextYAlignment = Enum.TextYAlignment.Center,
    ZIndex = 12,
    Name = getJoined(10),
    Parent = parent,
  })
  local v22 = v21 + 36 + 14
  local parent3 = f5("TextButton", {
    Size = UDim2.new(1, -28, 0, 34),
    Position = UDim2.new(0, 14, 0, v22),
    BackgroundColor3 = color,
    BorderSizePixel = 0,
    Text = "",
    ZIndex = 12,
    ClipsDescendants = true,
    Name = getJoined(10),
    Parent = parent,
  })

  f5("UICorner", { CornerRadius = UDim.new(0, 8), Parent = parent3 })
  f5("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "OK",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 15,
    Font = Enum.Font.BuilderSansMedium,
    ZIndex = 13,
    Name = getJoined(10),
    Parent = parent3,
  })

  v1(0.1, function()
    if not f4(instance, "Parent") then
      return
    end

    tweenService:Create(parent3, TweenInfo.new(
      0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
    ), { BackgroundColor3 = color2 }):Play()
  end)

  local function create2()
    local create3 = tweenService:Create(parent, TweenInfo.new(
      0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.In
    ), {
      Position = UDim2.new(0.5, 0, 0.54, 0),
      BackgroundTransparency = 1,
    })
    tweenService:Create(p7, TweenInfo.new(0.22, Enum.EasingStyle.Linear), {
      BackgroundTransparency = 1,
    }):Play()

    create3:Play()
    create3.Completed:Connect(function()
      local function destroy()
        instance:Destroy()
      end
    end)
  end

  parent3.MouseButton1Click:Connect(create2)
  parent2.MouseButton1Click:Connect(create2)
end

local instance2

local function connect()
  if instance2 then
    local function destroy2()
      instance2:Destroy()
    end

    local v23 = nil

    instance2 = v23
    v20 = nil
  end

  local v24 = f1()
  local object = f5("ScreenGui", {
    Name = getJoined(12),
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 999,
  })

  v3(function()
    v2()
    f2(object, "Parent", v24)
  end)
  instance2 = object
  object.AncestryChanged:Connect(function()
    if not f4(object, "Parent") then
      local v25 = nil
      instance2 = v25
      v20 = nil
    end
  end)
  local v26 = f5("Frame", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 10,
    Name = getJoined(10),
    Parent = object,
  })
  local parent4 = f5("Frame", {
    Size = UDim2.new(v7, 0, 0, v9),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.54, 0),
    BackgroundColor3 = Color3.fromRGB(25, 26, 31),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 11,
    Name = getJoined(10),
    Parent = object,
  })

  f5("UICorner", { CornerRadius = UDim.new(0, 10), Parent = parent4 })
  local tweenInfo = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

  tweenService:Create(v26, tweenInfo, { BackgroundTransparency = 0.45 }):Play()
  tweenService:Create(parent4, tweenInfo, {
    Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundTransparency = 0,
  }):Play()

  f5("TextLabel", {
    Size = UDim2.new(1, -120, 0, 52),
    Position = UDim2.new(0, 14, 0, 0),
    BackgroundTransparency = 1,
    Text = "Buy item",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 20,
    Font = Enum.Font.BuilderSansMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Center,
    ZIndex = 12,
    Name = getJoined(10),
    Parent = parent4,
  })
  local parent5 = f5("ImageButton", {
    Size = UDim2.new(0, 44, 0, 52),
    Position = UDim2.new(1, -44, 0, 0),
    BackgroundTransparency = 1,
    Image = "",
    ZIndex = 12,
    Name = getJoined(10),
    Parent = parent4,
  })
  f5("ImageLabel", {
    Size = UDim2.new(0, 22, 0, 22),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundTransparency = 1,
    Image = "rbxassetid://6031094678",
    ImageColor3 = Color3.fromRGB(210, 210, 210),
    ScaleType = Enum.ScaleType.Fit,
    ZIndex = 13,
    Name = getJoined(10),
    Parent = parent5,
  })
  local parent6 = f5("Frame", {
    BackgroundTransparency = 1,
    Size = UDim2.new(0, 90, 0, 52),
    Position = UDim2.new(1, -104, 0, 0),
    ZIndex = 12,
    Name = getJoined(10),
    Parent = parent4,
  })
  f5("TextLabel", {
    Size = UDim2.new(0, 20, 0, 20),
    Position = UDim2.new(0, 0, 0.5, -10),
    BackgroundTransparency = 1,
    Text = "",
    TextColor3 = Color3.fromRGB(210, 210, 210),
    TextSize = 17,
    Font = Enum.Font.BuilderSansMedium,
    TextXAlignment = Enum.TextXAlignment.Center,
    TextYAlignment = Enum.TextYAlignment.Center,
    ZIndex = 12,
    Name = getJoined(10),
    Parent = parent6,
  })
  local v27 = f5("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 22, 0, 0),
    Size = UDim2.new(0, 68, 1, 0),
    Text = getGsub(v6),
    TextColor3 = Color3.fromRGB(210, 210, 210),
    TextSize = 15,
    Font = Enum.Font.BuilderSansMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Center,
    ZIndex = 12,
    Name = getJoined(10),
    Parent = parent6,
  })
  v20 = v27
  local parent7 = f5("Frame", {
    Size = UDim2.new(1, -32, 0, 64),
    Position = UDim2.new(0, 16, 0, 62),
    BackgroundTransparency = 1,
    ZIndex = 12,
    Name = getJoined(10),
    Parent = parent4,
  })
  f5("ImageLabel", {
    Size = UDim2.new(0, 46, 0, 46),
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0, 0, 0.5, -6),
    BackgroundTransparency = 1,
    Image = "rbxassetid://107341560549618",
    ScaleType = Enum.ScaleType.Fit,
    BorderSizePixel = 0,
    ZIndex = 12,
    Name = getJoined(10),
    Parent = parent7,
  })
  local v28 = 42
  local v29 = floor((64 - v28) / 2) - 6

  f5("TextLabel", {
    Size = UDim2.new(1, -60, 0, 20),
    Position = UDim2.new(0, 58, 0, v29),
    BackgroundTransparency = 1,
    Text = "[GIFT] Admin Commands",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 14,
    Font = Enum.Font.BuilderSansMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Center,
    ZIndex = 12,
    Name = getJoined(10),
    Parent = parent7,
  })
  local parent8 = f5("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 54, 0, v29 + 24),
    Size = UDim2.new(0, 120, 0, 18),
    ZIndex = 12,
    Name = getJoined(10),
    Parent = parent7,
  })

  f5("TextLabel", {
    Size = UDim2.new(0, 18, 0, 18),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundTransparency = 1,
    Text = "",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 14,
    Font = Enum.Font.BuilderSansMedium,
    TextXAlignment = Enum.TextXAlignment.Center,
    TextYAlignment = Enum.TextYAlignment.Center,
    ZIndex = 13,
    Name = getJoined(10),
    Parent = parent8,
  })
  f5("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 20, 0, 0),
    Size = UDim2.new(0, 100, 1, 0),
    Text = "7,499",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 14,
    Font = Enum.Font.BuilderSansMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Center,
    ZIndex = 13,
    Name = getJoined(10),
    Parent = parent8,
  })

  local v30 = 140
  local v31 = f5("TextButton", {
    Size = UDim2.new(1, -28, 0, 34),
    Position = UDim2.new(0, 14, 0, v30),
    BackgroundColor3 = color,
    BorderSizePixel = 0,
    Text = "",
    ZIndex = 12,
    ClipsDescendants = true,
    Name = getJoined(10),
    Parent = parent4,
  })

  f5("UICorner", { CornerRadius = UDim.new(0, 8), Parent = v31 })
  local v32 = f5("Frame", {
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = color2,
    BorderSizePixel = 0,
    ZIndex = 13,
    Name = getJoined(10),
    Parent = v31,
  })

  f5("UICorner", { CornerRadius = UDim.new(0, 8), Parent = v32 })
  f5("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "Buy",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 15,
    Font = Enum.Font.BuilderSansMedium,
    ZIndex = 14,
    Name = getJoined(10),
    Parent = v31,
  })

-- https://leakd.fr
  f2(v31, "Active", false)
  f2(v31, "AutoButtonColor", false)
  f2(v32, "Size", UDim2.new(1, 0, 1, 0))

  v1(0.08, function()
    if not f4(object, "Parent") then
      return
    end

    f2(v32, "Size", UDim2.new(0, 0, 1, 0))

    local create4 = tweenService:Create(v32, TweenInfo.new(3, Enum.EasingStyle.Linear), {
      Size = UDim2.new(1, 0, 1, 0),
    })
    create4:Play()
    create4.Completed:Connect(function()
      if not f4(object, "Parent") then
        return
      end

      f2(v31, "Active", true)
    end)
  end)
  v31.MouseButton1Click:Connect(function()
    if not f4(v31, "Active") then
      return
    end

    f2(v31, "Active", false)
    v6 = v6 - 7499

    if v6 < 0 then
      v6 = 0
    end

    f6()

    f2(v32, "Size", UDim2.new(0, 0, 1, 0))
    f2(v31, "BackgroundColor3", color)

    v2(1)

    if not f4(object, "Parent") then
      return
    end

    local create5 = tweenService:Create(parent4, TweenInfo.new(
      0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.In
    ), {
      Position = UDim2.new(0.5, 0, 0.52, 0),
      BackgroundTransparency = 1,
    })
    create5:Play()
    create5.Completed:Connect(function()
      local function destroy3()
        parent4:Destroy()
      end

      create(v26, object)
      v1(0.35, function()
        local character = localPlayer.Character

        local humanoidRootPart = character
        humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

        local name = "someone"

        if humanoidRootPart then
          local v33
          local v34 = huge

          for _, v35 in players:GetPlayers() do
            if v35 ~= localPlayer then
              local character2 = v35.Character
              local humanoidRootPart2 = character2
                and character2:FindFirstChild("HumanoidRootPart")

              if humanoidRootPart2 then
                local magnitude = (humanoidRootPart2.Position
                  - humanoidRootPart.Position).Magnitude

                if magnitude < v34 then
                  v34 = magnitude
                  v33 = v35
                end
              end
            end
          end

          if v33 then
            name = v33.Name
          end
        end

        local notification = playerGui:FindFirstChild("Notification")

        if not notification then
          return
        end

        local notification2 = notification:FindFirstChild("Notification")

        if not notification2 then
          return
        end

        local template = notification2:FindFirstChild("Template")

        if not template then
          return
        end

        local clone2 = template:Clone()
        f2(clone2, "Visible", true)
        local v36 = format("You gifted Admin Commands to %s!", name)
        local color3 = Color3.fromRGB(56, 215, 87)

        if clone2:IsA("TextLabel") then
          f2(clone2, "RichText", true)
          f2(clone2, "TextColor3", color3)
          f2(clone2, "Text", v36)
        end

        for _, v37 in clone2:GetDescendants() do
          if v37:IsA("TextLabel") then
            f2(v37, "RichText", true)
            f2(v37, "TextColor3", color3)
            f2(v37, "Text", v36)
          end
        end

        for _, v38 in clone2:GetDescendants() do
          if v38:IsA("UIStroke") then
            f2(v38, "Color", Color3.fromRGB(0, 0, 0))
          end
        end

        f2(clone2, "Parent", notification2)
        local parent9 = soundService

        local v39 = f5("Sound", {
          SoundId = "rbxassetid://83245966620103",
          Volume = 1,
          Parent = parent9,
        })
        v39:Play()

        debris:AddItem(v39, 5)
        v1(5, function()
          local isDescendantOf = clone2 and clone2:IsDescendantOf(playerGui)

          if isDescendantOf then
            local tweenInfo2 = TweenInfo.new(1, Enum.EasingStyle.Linear)
            tweenService:Create(clone2, tweenInfo2, { BackgroundTransparency = 1 }):Play()

            for _, v40 in clone2:GetDescendants() do
              if v40:IsA("TextLabel") then
                tweenService:Create(v40, tweenInfo2, { TextTransparency = 1 }):Play()
              end

              if v40:IsA("UIStroke") then
                tweenService:Create(v40, tweenInfo2, { Transparency = 1 }):Play()
              end
            end

            v1(1, function() pcall(function() clone2:Destroy() end) end)
          end
        end)
      end)
    end)
  end)
  parent5.MouseButton1Click:Connect(function()
    v20 = nil
    local create6 = tweenService:Create(parent4, TweenInfo.new(
      0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.In
    ), {
      Position = UDim2.new(0.5, 0, 0.52, 0),
      BackgroundTransparency = 1,
    })
    tweenService:Create(v26, TweenInfo.new(0.18, Enum.EasingStyle.Linear), {
      BackgroundTransparency = 1,
    }):Play()

    create6:Play()
    create6.Completed:Connect(function()
      local function destroy4()
        object:Destroy()
      end

      instance2 = nil
    end)
  end)
end

local function connect2()
  local v41 = f1()
  local instance3 = f5("ScreenGui", {
    Name = getJoined(12),
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 1000,
  })

  v3(function()
    v2()
    f2(instance3, "Parent", v41)
  end)
  local parent10 = f5("Frame", {
    Size = UDim2.new(0, 260, 0, 126),
    Position = UDim2.new(0, 24, 0.5, -63),
    BackgroundColor3 = Color3.fromRGB(25, 26, 31),
    BorderSizePixel = 0,
    ZIndex = 20,
    ClipsDescendants = true,
    Name = getJoined(10),
    Parent = instance3,
  })

  f5("UICorner", { CornerRadius = UDim.new(0, 10), Parent = parent10 })
  f5("UIStroke", {
    Color = Color3.fromRGB(55, 60, 75),
    Thickness = 1,
    Transparency = 0.25,
    Parent = parent10,
  })

  local parent11 = f5("Frame", {
    Size = UDim2.new(1, 0, 0, 38),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = Color3.fromRGB(33, 35, 43),
    BorderSizePixel = 0,
    ZIndex = 21,
    Name = getJoined(10),
    Parent = parent10,
  })

  f5("UICorner", { CornerRadius = UDim.new(0, 10), Parent = parent11 })
  f5("TextLabel", {
    Size = UDim2.new(1, -74, 1, 0),
    Position = UDim2.new(0, 12, 0, 0),
    BackgroundTransparency = 1,
    Text = "L3D AP GIFTER (VISUAL)",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 13,
    Font = Enum.Font.BuilderSansMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Center,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 22,
    Name = getJoined(10),
    Parent = parent11,
  })

  local v42 = f5("TextButton", {
    Size = UDim2.new(0, 28, 0, 28),
    Position = UDim2.new(1, -62, 0.5, -14),
    BackgroundColor3 = Color3.fromRGB(45, 48, 59),
    BorderSizePixel = 0,
    Text = "-",
    TextColor3 = Color3.fromRGB(235, 235, 235),
    TextSize = 16,
    Font = Enum.Font.BuilderSansMedium,
    ZIndex = 22,
    Name = getJoined(10),
    Parent = parent11,
  })
  f5("UICorner", { CornerRadius = UDim.new(0, 6), Parent = v42 })
  local parent12 = f5("TextButton", {
    Size = UDim2.new(0, 28, 0, 28),
    Position = UDim2.new(1, -32, 0.5, -14),
    BackgroundColor3 = Color3.fromRGB(143, 41, 53),
    BorderSizePixel = 0,
    Text = "X",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 13,
    Font = Enum.Font.BuilderSansMedium,
    ZIndex = 22,
    Name = getJoined(10),
    Parent = parent11,
  })
  f5("UICorner", { CornerRadius = UDim.new(0, 6), Parent = parent12 })
  local parent13 = f5("Frame", {
    Size = UDim2.new(1, 0, 0, 88),
    Position = UDim2.new(0, 0, 0, 38),
    BackgroundTransparency = 1,
    ZIndex = 21,
    Name = getJoined(10),
    Parent = parent10,
  })
  local v43 = f5("TextBox", {
    Size = UDim2.new(1, -24, 0, 32),
    Position = UDim2.new(0, 12, 0, 10),
    BackgroundColor3 = Color3.fromRGB(18, 19, 23),
    BorderSizePixel = 0,
    Text = tostring(v6),
    PlaceholderText = "Enter Robux...",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    PlaceholderColor3 = Color3.fromRGB(130, 135, 150),
    TextSize = 14,
    Font = Enum.Font.BuilderSansMedium,
    ClearTextOnFocus = false,
    ZIndex = 22,
    Name = getJoined(10),
    Parent = parent13,
  })

  f5("UICorner", { CornerRadius = UDim.new(0, 6), Parent = v43 })
  f5("UIStroke", {
    Color = Color3.fromRGB(65, 72, 92),
    Thickness = 1,
    Transparency = 0.3,
    Parent = v43,
  })

  local parent14 = f5("TextButton", {
    Size = UDim2.new(1, -24, 0, 30),
    Position = UDim2.new(0, 12, 0, 49),
    BackgroundColor3 = color2,
    BorderSizePixel = 0,
    Text = "Set Robux",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 14,
    Font = Enum.Font.BuilderSansMedium,
    ZIndex = 22,
    Name = getJoined(10),
    Parent = parent13,
  })
  f5("UICorner", { CornerRadius = UDim.new(0, 6), Parent = parent14 })

  local function gsub()
    local gsub2 = tostring(f4(v43, "Text") or ""):gsub("[^0-9%-]", "")
    local v44 = tonumber(gsub2)

    if v44 then
      local v45 = floor(v44)

      if v45 < 0 then
        v45 = 0
      end

      v6 = v45
      f2(v43, "Text", tostring(v6))
      f6()
    else
      f2(v43, "Text", tostring(v6))
    end
  end

  parent14.MouseButton1Click:Connect(gsub)
  v43.FocusLost:Connect(function(p8)
    if p8 then
      gsub()
    end
  end)
  local flag = false
  v42.MouseButton1Click:Connect(function()
    flag = not flag

    f2(parent13, "Visible", not flag)
    f2(v42, "Text", flag and "+" or "-")

    tweenService:Create(parent10, TweenInfo.new(
      0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
    ), { Size = UDim2.new(0, 260, 0, flag and 38 or 126) }):Play()
  end)
  parent12.MouseButton1Click:Connect(function()
    local function destroy5()
      instance3:Destroy()
    end
  end)
  local flag2 = false
  local inputBegan = parent11.InputBegan
  local position
  local position2
  inputBegan:Connect(function(p9)
    if p9.UserInputType == Enum.UserInputType.MouseButton1
      or p9.UserInputType == Enum.UserInputType.Touch then
      flag2 = true
      position2 = p9.Position
      position = parent10.Position
      p9.Changed:Connect(function()
        if p9.UserInputState == Enum.UserInputState.End then
          flag2 = false
        end
      end)
    end
  end)
  local input
  parent11.InputChanged:Connect(function(input2)
    if input2.UserInputType == Enum.UserInputType.MouseMovement
      or input2.UserInputType == Enum.UserInputType.Touch then
      input = input2
    end
  end)
  userInputService.InputChanged:Connect(function(input3)
    if flag2 and input3 == input then
      local v46 = input3.Position - position2
      f2(parent10, "Position", UDim2.new(
        position.X.Scale, position.X.Offset + v46.X, position.Y.Scale, position.Y.Offset + v46.Y
      ))
    end
  end)
end

local function waitForChild()
  v2(3)
  local waitForChild2 = playerGui:WaitForChild("Shop", 30)

  if not waitForChild2 then
    return
  end

  local waitForChild3 = waitForChild2:WaitForChild("Shop", 10)

  if not waitForChild3 then
    return
  end

  local waitForChild4 = waitForChild3:WaitForChild("Content", 10)

  if not waitForChild4 then
    return
  end

  local waitForChild5 = waitForChild4:WaitForChild("List", 10)

  if not waitForChild5 then
    return
  end

  local waitForChild6 = waitForChild5:WaitForChild("GamepassList", 10)

  if not waitForChild6 then
    return
  end

  local waitForChild7 = waitForChild6:WaitForChild("1227013099", 10)

  if not waitForChild7 then
    return
  end

  local waitForChild8 = waitForChild7:WaitForChild("Buy", 10)

  if not waitForChild8 then
    return
  end

  local clone3 = waitForChild8:Clone()

  f2(clone3, "Name", getJoined(10))
  f2(clone3, "Parent", waitForChild8.Parent)

  local v47 = f5("TextButton", {
    Size = UDim2.new(1, 0, 1, 0),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundTransparency = 1,
    Text = "",
    ZIndex = waitForChild8.ZIndex + 1,
    Name = getJoined(10),
    Parent = waitForChild8,
  })
  v47.MouseButton1Click:Connect(function() end)

  clone3.MouseButton1Click:Connect(function()
    v2(0.5)
    connect()
  end)
end

contentProvider2:PreloadAsync({ "rbxassetid://107341560549618" })
connect2()
waitForChild()

-- https://leakd.fr