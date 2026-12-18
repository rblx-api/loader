--[[
    Tһis Fіlе Wаѕ Dеоbfuѕсаtеԁ Ву LеаκD
    https://leakd.fr
]]

local players = game:GetService("Players")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local tweenService = game:GetService("TweenService")
local httpService = game:GetService("HttpService")
local guiService = game:GetService("GuiService")
local contentProvider = game:GetService("ContentProvider")
local coreGui = game:GetService("CoreGui")
local unpack = unpack or table.unpack
local players2 = players
local runService2 = runService
local input = userInputService
local tweenService2 = tweenService
local httpService2 = httpService
local guiService2 = guiService
local contentProvider2 = contentProvider
local localPlayer = players2.LocalPlayer or players2.PlayerAdded:Wait()
local v1 = 55
local v2 = -120
local v3 = 4000
local v4 = 35
local list = { "79341683572271", "136135795510819" }
local v5 = {
  AntiBat = false,
  InfJump = false,
  Confuser = false,
  Power = 10,
  Bg = "79341683572271",
}
local antiBat = false
local v6 = 1

local function f1()
  local v7 = writefile
  local v8 = type(v7) == "function"

  if v8 then
    local v9 = readfile

    if type(v9) == "function" then
      local v10 = isfile
      v8 = type(v10) == "function"
    else
      v8 = false
    end
  end

  if not v8 then
    return
  end

  local function f2()
    if not isfile("wxzHub_config.json") then
      return
    end

    local jsonDecode = httpService2:JSONDecode(unpack({ readfile("wxzHub_config.json") }))

    if type(jsonDecode) ~= "table" then
      return
    end

    local antiBat2 = jsonDecode.AntiBat

    if type(antiBat2) == "boolean" then
      v5.AntiBat = jsonDecode.AntiBat
    end

    local infJump = jsonDecode.InfJump

    if type(infJump) == "boolean" then
      v5.InfJump = jsonDecode.InfJump
    end

    local confuser = jsonDecode.Confuser

    if type(confuser) == "boolean" then
      v5.Confuser = jsonDecode.Confuser
    end

    local power = jsonDecode.Power

    if type(power) == "number" then
      local power2 = jsonDecode.Power
      local rounded = math.floor(power2)

      v5.Power = math.clamp(rounded, 10, 300)
    end

    local bg = jsonDecode.Bg

    if type(bg) ~= "string" then
      return
    end

    v5.Bg = jsonDecode.Bg
  end

  for index, value in ipairs(list) do
    if value == v5.Bg then
      v6 = index
      return
    end
  end
end

local connect = nil

local function connect2(antiBat3)
  antiBat = antiBat3
  v5.AntiBat = antiBat3

  if connect then
    connect:Disconnect()
    connect = nil
  end

  if not antiBat3 then
    return
  end

  connect = runService2.Heartbeat:Connect(function()
    local character = localPlayer.Character
    local humanoid

    if character then
      humanoid = character:FindFirstChildOfClass("Humanoid")
    else
      humanoid = character
    end

    if character then
      character = character:FindFirstChild("HumanoidRootPart")
    end

    if not character or not humanoid or humanoid.Health <= 0 then
      return
    end

    local velocity = character.Velocity
    character.Velocity = Vector3.new(math.random(-v3, v3), velocity.Y, math.random(-v3, v3))
    runService2.RenderStepped:Wait()
    local parent

    if character then
      parent = character.Parent and humanoid.Health > 0
    else
      parent = character
    end

    if not parent then
      return
    end

    character.Velocity = Vector3.new(velocity.X, character.Velocity.Y, velocity.Z)
  end)
end

local connect3 = nil
local infJump2 = false

local function connect4(infJump3)
  infJump2 = infJump3
  v5.InfJump = infJump3

  if connect3 then
    connect3:Disconnect()
    connect3 = nil
  end

  if not infJump3 then
    return
  end

  connect3 = runService2.Heartbeat:Connect(function()
    local character2 = localPlayer.Character
    local humanoid2

    if character2 then
      humanoid2 = character2:FindFirstChildOfClass("Humanoid")
    else
      humanoid2 = character2
    end

    if character2 then
      character2 = character2:FindFirstChild("HumanoidRootPart")
    end

    if not humanoid2 or not character2 or humanoid2.Health <= 0 then
      return
    end

    local isKeyDown = input:IsKeyDown(Enum.KeyCode.Space)
      or input:IsKeyDown(Enum.KeyCode.ButtonA) or humanoid2.Jump
    local assemblyLinearVelocity = character2.AssemblyLinearVelocity

    if isKeyDown then
      isKeyDown = assemblyLinearVelocity.Y < v4
    end

    if isKeyDown then
      character2.AssemblyLinearVelocity = Vector3.new(
        assemblyLinearVelocity.X, v1, assemblyLinearVelocity.Z
      )
      return
    end

    if not (assemblyLinearVelocity.Y < v2) then
      return
    end

    character2.AssemblyLinearVelocity = Vector3.new(
      assemblyLinearVelocity.X, v2, assemblyLinearVelocity.Z
    )
  end)
end

local connect5 = nil
local confuser2 = false
local v11 = 0

local function findFirstChild(confuser3)
  confuser2 = confuser3
  v5.Confuser = confuser3

  if connect5 then
    connect5:Disconnect()
    connect5 = nil
  end

  local character3 = localPlayer.Character
  local humanoid3

  if character3 then
    humanoid3 = character3:FindFirstChildOfClass("Humanoid")
  else
    humanoid3 = character3
  end

  if character3 then
    character3 = character3:FindFirstChild("HumanoidRootPart")
  end

  if confuser3 then
    if humanoid3 then
      local flag = false
      pcall(function()
        humanoid3:SetStateEnabled(Enum.HumanoidStateType.FallingDown, flag)
        humanoid3:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, flag)
      end)
    end

    if character3 then
      local _, v12 = character3.CFrame:ToEulerAnglesYXZ()
      v11 = v12
    end

    connect5 = runService2.RenderStepped:Connect(function(delta)
      local character4 = localPlayer.Character
      local humanoid4

      if character4 then
        humanoid4 = character4:FindFirstChildOfClass("Humanoid")
      else
        humanoid4 = character4
      end

      if character4 then
        character4 = character4:FindFirstChild("HumanoidRootPart")
      end

      if not character4 or not character4.Parent or not humanoid4 or humanoid4.Health <= 0 then
        return
      end

      if humanoid4 then
        local flag2 = false
        pcall(function()
          humanoid4:SetStateEnabled(Enum.HumanoidStateType.FallingDown, flag2)
          humanoid4:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, flag2)
        end)
      end

      if not humanoid4.PlatformStand then
        v65 = math.min(delta, 0.03)
        v11 = (v11 + math.rad(v5.Power * 9 * v65)) % 6.2831853071796
        v66 = character4.Position
        v67 = character4.AssemblyLinearVelocity

        character4.CFrame = CFrame.new(v66) * CFrame.Angles(0, v11, 0)
        character4.AssemblyLinearVelocity = v67
        character4.AssemblyAngularVelocity = Vector3.zero

        return
      end

      humanoid4.PlatformStand = false
      local lowest = math.min(delta, 0.03)
      v11 = (v11 + math.rad(v5.Power * 9 * lowest)) % 6.2831853071796
      local position = character4.Position
      local assemblyLinearVelocity2 = character4.AssemblyLinearVelocity

      character4.CFrame = CFrame.new(position) * CFrame.Angles(0, v11, 0)
      character4.AssemblyLinearVelocity = assemblyLinearVelocity2
      character4.AssemblyAngularVelocity = Vector3.zero
    end)
  else
    if not humanoid3 then
      return
    end

    local flag3 = true
    pcall(function()
      humanoid3:SetStateEnabled(Enum.HumanoidStateType.FallingDown, flag3)
      humanoid3:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, flag3)
    end)
  end
end

local v13 = {
  blue = {
    base = Color3.fromRGB(8, 10, 16),
    row = Color3.fromRGB(12, 16, 26),
    tr = 0.34,
    acc = Color3.fromRGB(56, 165, 255),
    hi = Color3.fromRGB(130, 205, 255),
    off = Color3.fromRGB(255, 55, 80),
    on = Color3.fromRGB(85, 255, 165),
    tOff = Color3.fromRGB(32, 38, 52),
  },
  red = {
    base = Color3.fromRGB(18, 5, 8),
    row = Color3.fromRGB(28, 7, 12),
    tr = 0.3,
    acc = Color3.fromRGB(230, 20, 48),
    hi = Color3.fromRGB(255, 75, 100),
    off = Color3.fromRGB(255, 42, 68),
    on = Color3.fromRGB(90, 255, 175),
    tOff = Color3.fromRGB(56, 14, 24),
  },
}
local blue = v13.blue
local touchEnabled = input.TouchEnabled and not input.MouseEnabled

local function makeFolder()
  local ok, result = pcall(function() return coreGui end)

  if ok then
    ok = result
  end

  if ok and pcall(function()
    local folder = Instance.new("Folder")
    folder.Parent = result
    folder:Destroy()
  end) then
    return result
  end

  return localPlayer:WaitForChild("PlayerGui")
end

local parent2 = makeFolder()
local confuser4 = confuser2
local antiBat4 = antiBat
local v14 = v6
local infJump4 = infJump2
local v15 = touchEnabled and 196 or 236
local v16 = touchEnabled and 226 or 246

for _, value2 in ipairs({
  "WXZ Hub", "Clean Anti Bat", "Space Anti Bat", "Space X Hook Anti Bat",
}) do
  local findFirstChild2 = parent2:FindFirstChild(value2)

  if findFirstChild2 then
    findFirstChild2:Destroy()
  end
end

local wxzHub = Instance.new("ScreenGui")
wxzHub.Name = "WXZ Hub"
wxzHub.ResetOnSpawn = false
wxzHub.DisplayOrder = 10
wxzHub.IgnoreGuiInset = true
wxzHub.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
wxzHub.Parent = parent2

local function makeStroke(textButton, acc, transparency)
  local instance = Instance.new("UIStroke", textButton)
  instance.Color = acc
  instance.Thickness = 1.15
  instance.Transparency = transparency or 0.4

  return instance
end

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(v15, v16)
frame.Position = UDim2.new(0.5, -v15 / 2, 0.5, -v16 / 2)
frame.BackgroundColor3 = blue.base
frame.BorderSizePixel = 0
frame.Active = true
frame.ClipsDescendants = true
frame.Parent = wxzHub

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
local acc2 = blue.acc

local instance2 = Instance.new("UIStroke", frame)
instance2.Color = acc2
instance2.Thickness = 1.15
instance2.Transparency = 0.2
instance2.Thickness = 1.5

local imageLabel = Instance.new("ImageLabel")
imageLabel.Size = UDim2.new(1, 0, 1, 0)
imageLabel.Image = "rbxassetid://" .. v5.Bg
imageLabel.ImageTransparency = 0
imageLabel.ImageColor3 = Color3.new(1, 1, 1)
imageLabel.ScaleType = Enum.ScaleType.Crop
imageLabel.BackgroundTransparency = 1
imageLabel.ZIndex = 0
imageLabel.Parent = frame

Instance.new("UICorner", imageLabel).CornerRadius = UDim.new(0, 12)
pcall(function()
  local v17 = "79341683572271"
  local v18 = "136135795510819"

  contentProvider2:PreloadAsync({ "rbxassetid://" .. v17, "rbxassetid://" .. v18 })
end)

local frame2 = Instance.new("Frame")
frame2.Size = UDim2.new(1, 0, 0, 36)
frame2.BackgroundColor3 = blue.row
frame2.BackgroundTransparency = 0.35
frame2.Active = true
frame2.ZIndex = 5
frame2.Parent = frame

Instance.new("UICorner", frame2).CornerRadius = UDim.new(0, 12)

local function makeTextLabel(
  frame3, udim, udim2, text, gothamBlack, textSize, color, textXAlignment
)
  local textLabel = Instance.new("TextLabel")
  textLabel.Position = udim
  textLabel.Size = udim2
  textLabel.Text = text
  textLabel.Font = gothamBlack
  textLabel.TextSize = textSize
  textLabel.TextColor3 = color
  textLabel.TextXAlignment = textXAlignment or Enum.TextXAlignment.Left
  textLabel.BackgroundTransparency = 1
  textLabel.ZIndex = 6
  textLabel.Parent = frame3

  return textLabel
end

local textLabel2 = makeTextLabel(
  frame2, UDim2.new(0, 10, 0, 3), UDim2.new(1, -66, 0, 15), "WXZ HUB", Enum.Font.GothamBlack,
  touchEnabled and 12 or 14, Color3.new(1, 1, 1)
)
local udim3 = UDim2.new(0, 10, 0, 18)
local udim4 = UDim2.new(1, -66, 0, 12)
local gothamBold = Enum.Font.GothamBold
local textColor3, textXAlignment2 = Color3.new(1, 1, 1)

local textLabel3 = Instance.new("TextLabel")
textLabel3.Position = udim3
textLabel3.Size = udim4
textLabel3.Text = "Anti Bat & Inf Jump"
textLabel3.Font = gothamBold
textLabel3.TextSize = touchEnabled and 8 or 9
textLabel3.TextColor3 = textColor3
textLabel3.TextXAlignment = textXAlignment2 or Enum.TextXAlignment.Left
textLabel3.BackgroundTransparency = 1
textLabel3.ZIndex = 6
textLabel3.Parent = frame2

local function makeTextButton(p1, text2)
  local textButton2 = Instance.new("TextButton")
  textButton2.AnchorPoint = Vector2.new(1, 0.5)
  textButton2.Position = UDim2.new(1, p1, 0.5, 0)
  textButton2.Size = UDim2.fromOffset(20, 20)
  textButton2.BackgroundColor3 = blue.row
  textButton2.BackgroundTransparency = 0.25
  textButton2.Text = text2
  textButton2.Font = Enum.Font.GothamBlack
  textButton2.TextSize = text2 == "-" and 14 or 8
  textButton2.ZIndex = 6
  textButton2.Parent = frame2

  Instance.new("UICorner", textButton2).CornerRadius = UDim.new(0, 6)
  return textButton2, makeStroke(textButton2, blue.acc, 0.35)
end

local textButton3, v19 = makeTextButton(-8, "IMG")
local textButton4, v20 = makeTextButton(-32, "-")

local frame4 = Instance.new("Frame")
frame4.Position = UDim2.new(0, 8, 0, 41)
frame4.Size = UDim2.new(1, -16, 1, -46)
frame4.BackgroundTransparency = 1
frame4.ClipsDescendants = true
frame4.ZIndex = 2
frame4.Parent = frame

local flag4 = false
textButton4.MouseButton1Click:Connect(function()
  flag4 = not flag4
  tweenService2:Create(frame, TweenInfo.new(
    0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out
  ), { Size = UDim2.fromOffset(v15, flag4 and 36 or v16) }):Play()
  frame4.Visible = not flag4
  textButton4.Text = flag4 and "+" or "-"
end)

local frame5 = Instance.new("Frame")
frame5.Position = UDim2.new(0, 0, 0, 0)
frame5.Size = UDim2.new(1, 0, 0, 21)
frame5.BackgroundColor3 = blue.row
frame5.BackgroundTransparency = blue.tr
frame5.ZIndex = 4
frame5.Parent = frame4

Instance.new("UICorner", frame5).CornerRadius = UDim.new(0, 8)
local acc3 = blue.acc

local instance3 = Instance.new("UIStroke", frame5)
instance3.Color = acc3
instance3.Thickness = 1.15
instance3.Transparency = 0.45

local frame6 = Instance.new("Frame")
frame6.Position = UDim2.new(0, 8, 0.5, -3)
frame6.Size = UDim2.fromOffset(6, 6)
frame6.BackgroundColor3 = blue.off
frame6.BorderSizePixel = 0
frame6.ZIndex = 6
frame6.Parent = frame5

-- https://leakd.fr
Instance.new("UICorner", frame6).CornerRadius = UDim.new(0, 99)
local udim5 = UDim2.new(0, 18, 0, 0)
local udim6 = UDim2.new(0, 65, 1, 0)
local gothamBlack2 = Enum.Font.GothamBlack
local textColor32, textXAlignment3 = Color3.new(1, 1, 1)

local textLabel4 = Instance.new("TextLabel")
textLabel4.Position = udim5
textLabel4.Size = udim6
textLabel4.Text = "Status"
textLabel4.Font = gothamBlack2
textLabel4.TextSize = 10
textLabel4.TextColor3 = textColor32
textLabel4.TextXAlignment = textXAlignment3 or Enum.TextXAlignment.Left
textLabel4.BackgroundTransparency = 1
textLabel4.ZIndex = 6
textLabel4.Parent = frame5

local udim7 = UDim2.new(1, -64, 0, 0)
local udim8 = UDim2.new(0, 56, 1, 0)
local gothamBlack3 = Enum.Font.GothamBlack
local off = blue.off
local right = Enum.TextXAlignment.Right

local textLabel5 = Instance.new("TextLabel")
textLabel5.Position = udim7
textLabel5.Size = udim8
textLabel5.Text = "INACTIVE"
textLabel5.Font = gothamBlack3
textLabel5.TextSize = 10
textLabel5.TextColor3 = off
textLabel5.TextXAlignment = right or Enum.TextXAlignment.Left
textLabel5.BackgroundTransparency = 1
textLabel5.ZIndex = 6
textLabel5.Parent = frame5

local function f3()
  local on = antiBat4 or infJump4 or confuser4
  textLabel5.Text = on and "ACTIVE" or "INACTIVE"
  local on2

  if on then
    on2 = blue.on
  else
    on2 = on
  end

  textLabel5.TextColor3 = on2 or blue.off

  if not on then
    frame6.BackgroundColor3 = on or blue.off
    return
  end

  on = blue.on
  frame6.BackgroundColor3 = on or blue.off
end

local list2 = {}

local function makeTextButton2(p2, text3, fn, fn2)
  local frame7 = Instance.new("Frame")
  frame7.Position = UDim2.new(0, 0, 0, p2)
  frame7.Size = UDim2.new(1, 0, 0, 28)
  frame7.BackgroundColor3 = blue.row
  frame7.BackgroundTransparency = blue.tr
  frame7.ZIndex = 4
  frame7.Parent = frame4

  Instance.new("UICorner", frame7).CornerRadius = UDim.new(0, 8)
  local acc4 = blue.acc

  local instance4 = Instance.new("UIStroke", frame7)
  instance4.Color = acc4
  instance4.Thickness = 1.15
  instance4.Transparency = 0.45

  local udim9 = UDim2.new(0, 10, 0, 0)
  local udim10 = UDim2.new(0, 115, 1, 0)
  local gothamBlack4 = Enum.Font.GothamBlack
  local textColor33, textXAlignment4 = Color3.new(1, 1, 1)

  local textLabel6 = Instance.new("TextLabel")
  textLabel6.Position = udim9
  textLabel6.Size = udim10
  textLabel6.Text = text3
  textLabel6.Font = gothamBlack4
  textLabel6.TextSize = 11
  textLabel6.TextColor3 = textColor33
  textLabel6.TextXAlignment = textXAlignment4 or Enum.TextXAlignment.Left
  textLabel6.BackgroundTransparency = 1
  textLabel6.ZIndex = 6
  textLabel6.Parent = frame7

  local frame8 = Instance.new("Frame")
  frame8.Position = UDim2.new(1, -40, 0.5, -8)
  frame8.Size = UDim2.fromOffset(32, 16)
  frame8.BorderSizePixel = 0
  frame8.ZIndex = 6
  frame8.Parent = frame7

  Instance.new("UICorner", frame8).CornerRadius = UDim.new(0, 99)

  local frame9 = Instance.new("Frame")
  frame9.Size = UDim2.fromOffset(11, 11)
  frame9.BackgroundColor3 = Color3.new(1, 1, 1)
  frame9.BorderSizePixel = 0
  frame9.ZIndex = 7
  frame9.Parent = frame8

  Instance.new("UICorner", frame9).CornerRadius = UDim.new(0, 99)

  local textButton5 = Instance.new("TextButton")
  textButton5.Size = UDim2.new(1, 0, 1, 0)
  textButton5.BackgroundTransparency = 1
  textButton5.Text = ""
  textButton5.ZIndex = 10
  textButton5.Parent = frame7

  local function create(acc5)
    local tweenInfo = TweenInfo.new(0.12)
    local udim11

    if acc5 then
      udim11 = UDim2.new(1, -13.5, 0.5, -5.5)
    else
      udim11 = acc5
    end

    local create2 = tweenService2:Create(frame9, tweenInfo, {
      Position = udim11 or UDim2.new(0, 2.5, 0.5, -5.5),
    })
    create2:Play()

    local tweenInfo2 = TweenInfo.new(0.12)

    if not acc5 then
      tweenService2:Create(frame8, tweenInfo2, { BackgroundColor3 = acc5 or blue.tOff }):Play()
      return
    end

    acc5 = blue.acc
    tweenService2:Create(frame8, tweenInfo2, { BackgroundColor3 = acc5 or blue.tOff }):Play()
  end

  table.insert(list2, function()
    frame7.BackgroundColor3 = blue.row
    frame7.BackgroundTransparency = blue.tr

    instance4.Color = blue.acc
    textLabel6.TextColor3 = Color3.new(1, 1, 1)
    create(fn())
  end)
  textButton5.MouseButton1Click:Connect(function()
    fn2(not fn())
    create(fn())
    f3()
    local v21 = writefile
    local v22 = type(v21) == "function"

    if v22 then
      local v23 = readfile

      if type(v23) == "function" then
        local v24 = isfile
        v22 = type(v24) == "function"
      else
        v22 = false
      end
    end

    if not v22 then
      return
    end

    local function f4()
      writefile("wxzHub_config.json", httpService2:JSONEncode(v5))
    end
  end)
  create(fn())
  return create
end

local textButton6 = makeTextButton2(25, "Anti Bat", function() return antiBat4 end, connect2)
local textButton7 = makeTextButton2(57, "Inf Jump", function() return infJump4 end, connect4)
local textButton8 = makeTextButton2(
  89, "Confuser", function() return confuser4 end, findFirstChild
)

local frame10 = Instance.new("Frame")
frame10.Position = UDim2.new(0, 0, 0, 121)
frame10.Size = UDim2.new(1, 0, 0, 26)
frame10.BackgroundColor3 = blue.row
frame10.BackgroundTransparency = blue.tr
frame10.ZIndex = 4
frame10.Parent = frame4

Instance.new("UICorner", frame10).CornerRadius = UDim.new(0, 8)
local acc6 = blue.acc

local instance5 = Instance.new("UIStroke", frame10)
instance5.Color = acc6
instance5.Thickness = 1.15
instance5.Transparency = 0.45

local udim12 = UDim2.new(0, 10, 0, 0)
local udim13 = UDim2.new(0, 88, 1, 0)
local gothamBlack5 = Enum.Font.GothamBlack
local textColor34, textXAlignment5 = Color3.new(1, 1, 1)

local textLabel7 = Instance.new("TextLabel")
textLabel7.Position = udim12
textLabel7.Size = udim13
textLabel7.Text = "Confuser Power"
textLabel7.Font = gothamBlack5
textLabel7.TextSize = 10
textLabel7.TextColor3 = textColor34
textLabel7.TextXAlignment = textXAlignment5 or Enum.TextXAlignment.Left
textLabel7.BackgroundTransparency = 1
textLabel7.ZIndex = 6
textLabel7.Parent = frame10

local function makeTextButton3(p3, text4)
  local textButton9 = Instance.new("TextButton")
  textButton9.AnchorPoint = Vector2.new(1, 0.5)
  textButton9.Position = UDim2.new(1, p3, 0.5, 0)
  textButton9.Size = UDim2.fromOffset(17, 17)
  textButton9.BackgroundColor3 = blue.acc
  textButton9.BackgroundTransparency = 0.2
  textButton9.Text = text4
  textButton9.TextColor3 = Color3.new(1, 1, 1)
  textButton9.Font = Enum.Font.GothamBlack
  textButton9.TextSize = 12
  textButton9.ZIndex = 7
  textButton9.Parent = frame10

  Instance.new("UICorner", textButton9).CornerRadius = UDim.new(0, 5)
  return textButton9
end

local textButton10 = makeTextButton3(-63, "-")

local textBox = Instance.new("TextBox")
textBox.AnchorPoint = Vector2.new(1, 0.5)
textBox.Position = UDim2.new(1, -27, 0.5, 0)
textBox.Size = UDim2.fromOffset(32, 17)
textBox.BackgroundColor3 = blue.base
textBox.BackgroundTransparency = 0.25

local power3 = v5.Power

textBox.Text = tostring(power3)
textBox.TextColor3 = blue.hi
textBox.Font = Enum.Font.GothamBlack
textBox.TextSize = 10
textBox.ClearTextOnFocus = false
textBox.ZIndex = 7
textBox.Parent = frame10

Instance.new("UICorner", textBox).CornerRadius = UDim.new(0, 5)
local acc7 = blue.acc

local instance6 = Instance.new("UIStroke", textBox)
instance6.Color = acc7
instance6.Thickness = 1.15
instance6.Transparency = 0.45

local textButton11 = makeTextButton3(-6, "+")
textButton10.MouseButton1Click:Connect(function()
  local v25 = v5.Power - 10
  local v26 = tonumber(v25)

  if v26 then
    local rounded2 = math.floor(v26)
    v5.Power = math.clamp(rounded2, 10, 300)
  end

  local power4 = v5.Power
  textBox.Text = tostring(power4)
  local v27 = writefile
  local v28 = type(v27) == "function"

  if v28 then
    local v29 = readfile

    if type(v29) == "function" then
      local v30 = isfile
      v28 = type(v30) == "function"
    else
      v28 = false
    end
  end

  if not v28 then
    return
  end

  local function f5()
    writefile("wxzHub_config.json", httpService2:JSONEncode(v5))
  end
end)
textButton11.MouseButton1Click:Connect(function()
  local v31 = v5.Power + 10
  local v32 = tonumber(v31)

  if v32 then
    local rounded3 = math.floor(v32)
    v5.Power = math.clamp(rounded3, 10, 300)
  end

  local power5 = v5.Power
  textBox.Text = tostring(power5)
  local v33 = writefile
  local v34 = type(v33) == "function"

  if v34 then
    local v35 = readfile

    if type(v35) == "function" then
      local v36 = isfile
      v34 = type(v36) == "function"
    else
      v34 = false
    end
  end

  if not v34 then
    return
  end

  local function f6()
    writefile("wxzHub_config.json", httpService2:JSONEncode(v5))
  end
end)
textBox.FocusLost:Connect(function()
  local text5 = textBox.Text
  local v37 = tonumber(text5)

  if v37 then
    local rounded4 = math.floor(v37)
    v5.Power = math.clamp(rounded4, 10, 300)
  end

  local power6 = v5.Power
  textBox.Text = tostring(power6)
  local v38 = writefile
  local v39 = type(v38) == "function"

  if v39 then
    local v40 = readfile

    if type(v40) == "function" then
      local v41 = isfile
      v39 = type(v41) == "function"
    else
      v39 = false
    end
  end

  if not v39 then
    return
  end

  local function f7()
    writefile("wxzHub_config.json", httpService2:JSONEncode(v5))
  end
end)

local function f8(bg2)
  local v42 = tostring(bg2)
  v5.Bg = v42
  local red

  if v42 == "136135795510819" then
    red = v13.red
  else
    red = false
  end

  blue = red or v13.blue

  imageLabel.Image = "rbxassetid://" .. v42
  imageLabel.ImageTransparency = 0
  imageLabel.ImageColor3 = Color3.new(1, 1, 1)

  local function f9()
    local v43 = { imageLabel }
    contentProvider2:PreloadAsync(v43)
  end

  frame.BackgroundColor3 = blue.base
  instance2.Color = blue.acc
  frame2.BackgroundColor3 = blue.row
  textLabel2.TextColor3 = Color3.new(1, 1, 1)
  textLabel3.TextColor3 = Color3.new(1, 1, 1)

  textButton3.BackgroundColor3 = blue.row
  textButton3.TextColor3 = blue.hi

  v19.Color = blue.acc

  textButton4.BackgroundColor3 = blue.row
  textButton4.TextColor3 = Color3.new(1, 1, 1)

  v20.Color = blue.acc

  frame5.BackgroundColor3 = blue.row
  frame5.BackgroundTransparency = blue.tr

  instance3.Color = blue.acc
  textLabel4.TextColor3 = Color3.new(1, 1, 1)

  frame10.BackgroundColor3 = blue.row
  frame10.BackgroundTransparency = blue.tr

  instance5.Color = blue.acc
  textLabel7.TextColor3 = Color3.new(1, 1, 1)
  textButton10.BackgroundColor3 = blue.acc
  textButton11.BackgroundColor3 = blue.acc
  textBox.TextColor3 = blue.hi
  instance6.Color = blue.acc

  for _, value3 in ipairs(list2) do
    value3()
  end

  f3()
end

textButton3.MouseButton1Click:Connect(function()
  v14 = v14 % #list + 1
  f8(list[v14])
  local v44 = writefile
  local v45 = type(v44) == "function"

  if v45 then
    local v46 = readfile

    if type(v46) == "function" then
      local v47 = isfile
      v45 = type(v47) == "function"
    else
      v45 = false
    end
  end

  if not v45 then
    return
  end

  local function f10()
    writefile("wxzHub_config.json", httpService2:JSONEncode(v5))
  end
end)
local flag5 = false
local position2 = nil
local position3 = nil
local userInputIndex = nil

frame2.InputBegan:Connect(function(input2)
  if not (input2.UserInputType == Enum.UserInputType.MouseButton1 and true
    or input2.UserInputType == Enum.UserInputType.Touch) then
    return
  end

  flag5 = true
  local position4 = input2.Position
  local position5 = frame.Position

  position2 = position4
  position3 = position5
  userInputIndex = input2.UserInputType == Enum.UserInputType.Touch and input2.UserInputIndex
    or nil
end)

input.InputChanged:Connect(function(input3)
  if not flag5 then
    return
  end

  if not (input3.UserInputType == Enum.UserInputType.MouseMovement and true
    or input3.UserInputType == Enum.UserInputType.Touch) then
    return
  end

  local v48 = userInputIndex and input3.UserInputIndex ~= userInputIndex

  if v48 then
    return
  end

  local v49 = input3.Position - position2
  local viewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
    or Vector2.new(1280, 720)
  local getGuiInset = guiService2:GetGuiInset()
  local fromOffset = UDim2.fromOffset
  local v50 = position3.X.Offset + position3.X.Scale * viewportSize.X + v49.X
  local v51 = viewportSize.X - frame.AbsoluteSize.X
  local highest = math.max(0, v51)
  local clamped = math.clamp(v50, 0, highest)
  local v52 = position3.Y.Offset + position3.Y.Scale * (viewportSize.Y - getGuiInset.Y) + v49.Y
  local v53 = viewportSize.Y - getGuiInset.Y - frame.AbsoluteSize.Y
  local highest2 = math.max(0, v53)

  frame.Position = fromOffset(clamped, (math.clamp(v52, 0, highest2)))
end)
input.InputEnded:Connect(function(input4)
  if not ((input4.UserInputType == Enum.UserInputType.MouseButton1
      or input4.UserInputType == Enum.UserInputType.Touch)
    and (not userInputIndex or input4.UserInputIndex == userInputIndex)) then
    return
  end

  flag5 = false
  userInputIndex = nil
end)

f1()
local power7 = v5.Power
textBox.Text = tostring(power7)
f8(v5.Bg)
connect2(v5.AntiBat)
textButton6(antiBat4)
connect4(v5.InfJump)
textButton7(infJump4)
findFirstChild(v5.Confuser)
textButton8(confuser4)
f3()

-- https://leakd.fr