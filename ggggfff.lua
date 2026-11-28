-- ╔═══════════════════════════════════╗
--    ◈ VAMPIRE HUB | COMPACT SYNC ◈
-- ╚═══════════════════════════════════╝

local Players           = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextChatService   = game:GetService("TextChatService")
local UserInputService  = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

local _isRunning      = true
local _vampireUsers   = {} -- [userId] = Player
local _cachedTradeRem = nil
local _cachedDuelRem  = nil
local SYNC_CODE       = "vhub_ping_v3"

-- ESKİ UI TEMİZLE --
pcall(function()
	for _, name in ipairs({"VampireHubUI"}) do
		local g1 = game.CoreGui:FindFirstChild(name)
		if g1 then g1:Destroy() end
		local g2 = PlayerGui:FindFirstChild(name)
		if g2 then g2:Destroy() end
	end
end)

-- TEMA --
local COLORS = {
	Window  = Color3.fromRGB(10, 6, 8),
	Card    = Color3.fromRGB(18, 10, 14),
	Control = Color3.fromRGB(28, 14, 20),
	Crimson = Color3.fromRGB(220, 20, 60),
	Purple  = Color3.fromRGB(145, 35, 220),
	Gold    = Color3.fromRGB(255, 200, 60),
	Text    = Color3.fromRGB(255, 255, 255),
	Dim     = Color3.fromRGB(155, 125, 135),
	Green   = Color3.fromRGB(40, 220, 130),
}

local function addCorner(p, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 7)
	c.Parent = p
	return c
end

local function addStroke(p, col, thick, trans)
	local s = Instance.new("UIStroke")
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Color = col or COLORS.Crimson
	s.Thickness = thick or 1.3
	s.Transparency = trans or 0.3
	s.Parent = p
	return s
end

-- REMOTE BULUCU --
local function findRemote(keywords, excludes)
	local roots = {}
	local pkg = ReplicatedStorage:FindFirstChild("Packages")
	if pkg then
		if pkg:FindFirstChild("Net") then table.insert(roots, pkg.Net) end
		table.insert(roots, pkg)
	end
	table.insert(roots, ReplicatedStorage)

	for _, root in ipairs(roots) do
		for _, obj in ipairs(root:GetDescendants()) do
			if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
				local n = obj.Name:lower()
				local skip = false
				for _, ex in ipairs(excludes) do
					if n:find(ex, 1, true) then skip = true; break end
				end
				if not skip then
					for _, kw in ipairs(keywords) do
						if n:find(kw, 1, true) then
							return obj
						end
					end
				end
			end
		end
	end
	return nil
end

local function sendAction(targetPlayer, actionType)
	if not targetPlayer or targetPlayer == LocalPlayer or not targetPlayer.Parent then
		return false
	end

	local remote
	if actionType == "TRADE" then
		if not (_cachedTradeRem and _cachedTradeRem.Parent) then
			_cachedTradeRem = findRemote({"trade", "requesttrade", "sendtrade", "offer"}, {"accept", "decline", "cancel", "confirm", "duel"})
		end
		remote = _cachedTradeRem
	else
		if not (_cachedDuelRem and _cachedDuelRem.Parent) then
			_cachedDuelRem = findRemote({"duel", "requestduel", "sendduel", "challenge", "1v1", "pvp"}, {"accept", "decline", "cancel", "confirm", "trade"})
		end
		remote = _cachedDuelRem
	end

	if remote then
		if remote:IsA("RemoteEvent") then
			pcall(function() remote:FireServer(targetPlayer) end)
			pcall(function() remote:FireServer("Request", targetPlayer) end)
			pcall(function() remote:FireServer(targetPlayer.UserId) end)
		elseif remote:IsA("RemoteFunction") then
			task.spawn(function()
				local ok = pcall(function() remote:InvokeServer(targetPlayer) end)
				if not ok then pcall(function() remote:InvokeServer("Request", targetPlayer) end) end
			end)
		end
		return true
	end
	return false
end

-- KOMPAKT UI OLUŞTURMA (KÜÇÜK PENCERE: 290x260) --
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "VampireHubUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999
if not pcall(function() ScreenGui.Parent = game.CoreGui end) then
	ScreenGui.Parent = PlayerGui
end

local Window = Instance.new("Frame")
Window.Name = "CompactWindow"
Window.Size = UDim2.fromOffset(290, 260)
Window.AnchorPoint = Vector2.new(1, 0.5)
Window.Position = UDim2.new(1, -14, 0.5, 0)
Window.BackgroundColor3 = COLORS.Window
Window.BorderSizePixel = 0
Window.ClipsDescendants = true
Window.Parent = ScreenGui
addCorner(Window, 10)
addStroke(Window, COLORS.Crimson, 1.6, 0.2)

-- ÜST BAR (HEADER) --
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 34)
Header.BackgroundColor3 = COLORS.Card
Header.BorderSizePixel = 0
Header.Active = true
Header.Parent = Window

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -76, 1, 0)
Title.Position = UDim2.fromOffset(10, 0)
Title.BackgroundTransparency = 1
Title.Text = "VAMPIRE HUB"
Title.TextSize = 13
Title.TextColor3 = COLORS.Crimson
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local PingBtn = Instance.new("TextButton")
PingBtn.Size = UDim2.fromOffset(38, 22)
PingBtn.Position = UDim2.new(1, -68, 0.5, -11)
PingBtn.BackgroundColor3 = COLORS.Control
PingBtn.Text = "PING"
PingBtn.TextSize = 10
PingBtn.TextColor3 = COLORS.Gold
PingBtn.Font = Enum.Font.GothamBold
PingBtn.Parent = Header
addCorner(PingBtn, 5)
addStroke(PingBtn, COLORS.Gold, 1, 0.4)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.fromOffset(22, 22)
CloseBtn.Position = UDim2.new(1, -26, 0.5, -11)
CloseBtn.BackgroundColor3 = COLORS.Control
CloseBtn.Text = "X"
CloseBtn.TextSize = 11
CloseBtn.TextColor3 = COLORS.Crimson
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = Header
addCorner(CloseBtn, 5)

CloseBtn.Activated:Connect(function()
	_isRunning = false
	ScreenGui:Destroy()
end)

-- SÜRÜKLEME --
do
	local dragging, dragInput, dragStart, startPos
	Header.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = Window.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	Header.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			Window.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end

-- ALT DURUM ÇUBUĞU --
local StatusLbl = Instance.new("TextLabel")
StatusLbl.Size = UDim2.new(1, -16, 0, 18)
StatusLbl.Position = UDim2.new(0, 8, 1, -22)
StatusLbl.BackgroundTransparency = 1
StatusLbl.Text = "Script kullanıcıları bekleniyor..."
StatusLbl.TextSize = 10
StatusLbl.TextColor3 = COLORS.Dim
StatusLbl.Font = Enum.Font.GothamSemibold
StatusLbl.TextXAlignment = Enum.TextXAlignment.Left
StatusLbl.Parent = Window

local function setStatus(msg, col)
	StatusLbl.Text = tostring(msg)
	StatusLbl.TextColor3 = col or COLORS.Dim
end

-- KULLANICI LİSTESİ --
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -14, 1, -64)
Scroll.Position = UDim2.fromOffset(7, 39)
Scroll.BackgroundColor3 = COLORS.Card
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 3
Scroll.ScrollBarImageColor3 = COLORS.Crimson
Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Scroll.Parent = Window
addCorner(Scroll, 8)
addStroke(Scroll, COLORS.Crimson, 1, 0.5)

local UIList = Instance.new("UIListLayout")
UIList.Padding = UDim.new(0, 4)
UIList.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList.Parent = Scroll

local UIPad = Instance.new("UIPadding")
UIPad.PaddingTop = UDim.new(0, 5)
UIPad.PaddingBottom = UDim.new(0, 5)
UIPad.PaddingLeft = UDim.new(0, 5)
UIPad.PaddingRight = UDim.new(0, 5)
UIPad.Parent = Scroll

local function refreshUI()
	for _, ch in ipairs(Scroll:GetChildren()) do
		if ch:IsA("Frame") or ch:IsA("TextLabel") then
			ch:Destroy()
		end
	end

	local count = 0
	for uid, plr in pairs(_vampireUsers) do
		if plr and plr.Parent and plr ~= LocalPlayer then
			count += 1
			local row = Instance.new("Frame")
			row.Size = UDim2.new(1, 0, 0, 32)
			row.BackgroundColor3 = COLORS.Control
			row.BorderSizePixel = 0
			row.Parent = Scroll
			addCorner(row, 6)
			addStroke(row, COLORS.Crimson, 1, 0.45)

			local nameLbl = Instance.new("TextLabel")
			nameLbl.Size = UDim2.new(1, -104, 1, 0)
			nameLbl.Position = UDim2.fromOffset(8, 0)
			nameLbl.BackgroundTransparency = 1
			nameLbl.Text = plr.Name
			nameLbl.TextSize = 11
			nameLbl.TextColor3 = COLORS.Gold
			nameLbl.Font = Enum.Font.GothamBold
			nameLbl.TextXAlignment = Enum.TextXAlignment.Left
			nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
			nameLbl.Parent = row

			-- TRADE BUTONU --
			local tradeBtn = Instance.new("TextButton")
			tradeBtn.Size = UDim2.fromOffset(44, 22)
			tradeBtn.Position = UDim2.new(1, -94, 0.5, -11)
			tradeBtn.BackgroundColor3 = COLORS.Crimson
			tradeBtn.Text = "TRADE"
			tradeBtn.TextSize = 9
			tradeBtn.TextColor3 = COLORS.Text
			tradeBtn.Font = Enum.Font.GothamBold
			tradeBtn.Parent = row
			addCorner(tradeBtn, 5)

			tradeBtn.Activated:Connect(function()
				local ok = sendAction(plr, "TRADE")
				setStatus(ok and (plr.Name .. " -> Trade atıldı!") or "Trade remote bulunamadı", ok and COLORS.Green or COLORS.Crimson)
			end)

			-- DUEL BUTONU --
			local duelBtn = Instance.new("TextButton")
			duelBtn.Size = UDim2.fromOffset(42, 22)
			duelBtn.Position = UDim2.new(1, -46, 0.5, -11)
			duelBtn.BackgroundColor3 = COLORS.Purple
			duelBtn.Text = "DUEL"
			duelBtn.TextSize = 9
			duelBtn.TextColor3 = COLORS.Text
			duelBtn.Font = Enum.Font.GothamBold
			duelBtn.Parent = row
			addCorner(duelBtn, 5)

			duelBtn.Activated:Connect(function()
				local ok = sendAction(plr, "DUEL")
				setStatus(ok and (plr.Name .. " -> Duel atıldı!") or "Duel remote bulunamadı", ok and COLORS.Green or COLORS.Crimson)
			end)
		else
			_vampireUsers[uid] = nil
		end
	end

	if count == 0 then
		local empty = Instance.new("TextLabel")
		empty.Size = UDim2.new(1, 0, 0, 50)
		empty.BackgroundTransparency = 1
		empty.Text = "Henüz Vampire Hub açan kimse yok.\nBirisi scripti açınca ismi burada çıkar."
		empty.TextSize = 10
		empty.TextColor3 = COLORS.Dim
		empty.Font = Enum.Font.Gotham
		empty.TextWrapped = true
		empty.Parent = Scroll
	end
end

-- SADECE VAMPIRE HUB KULLANANLARI ALGILAMA SİSTEMİ --
local function sendPing(expectReply)
	pcall(function() LocalPlayer:SetAttribute("VampireHubActive", true) end)
	local msg = SYNC_CODE .. (expectReply and "_req" or "_ack")
	pcall(function()
		if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
			local ch = TextChatService:FindFirstChild("TextChannels")
			local gen = ch and (ch:FindFirstChild("RBXGeneral") or ch:GetChildren()[1])
			if gen and gen:IsA("TextChannel") then gen:SendAsync(msg) end
		end
	end)
	pcall(function()
		local ce = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
		local sm = ce and ce:FindFirstChild("SayMessageRequest")
		if sm then sm:FireServer(msg, "All") end
	end)
end

local function onUserDetected(plr, replyBack)
	if not plr or plr == LocalPlayer then return end
	local isNew = (_vampireUsers[plr.UserId] == nil)
	_vampireUsers[plr.UserId] = plr
	if isNew then
		refreshUI()
		setStatus(plr.Name .. " scripti açtı!", COLORS.Gold)
	end
	if replyBack then
		task.delay(0.35, function() sendPing(false) end)
	end
end

pcall(function()
	if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
		local old = TextChatService.OnIncomingMessage
		TextChatService.OnIncomingMessage = function(message)
			local props = old and old(message) or Instance.new("TextChatMessageProperties")
			if message.Text and message.Text:find(SYNC_CODE, 1, true) then
				props.Text = ""
				if message.TextSource then
					local sender = Players:GetPlayerByUserId(message.TextSource.UserId)
					if sender and sender ~= LocalPlayer then
						onUserDetected(sender, message.Text:find("_req", 1, true) ~= nil)
					end
				end
			end
			return props
		end
	end
end)

local function hookPlayer(plr)
	if plr == LocalPlayer then return end
	if plr:GetAttribute("VampireHubActive") then onUserDetected(plr, false) end
	plr:GetAttributeChangedSignal("VampireHubActive"):Connect(function()
		if plr:GetAttribute("VampireHubActive") then onUserDetected(plr, false) end
	end)
	plr.Chatted:Connect(function(m)
		if type(m) == "string" and m:find(SYNC_CODE, 1, true) then
			onUserDetected(plr, m:find("_req", 1, true) ~= nil)
		end
	end)
end

for _, plr in ipairs(Players:GetPlayers()) do hookPlayer(plr) end
Players.PlayerAdded:Connect(function(plr)
	hookPlayer(plr)
	task.delay(1.2, function() if _isRunning then sendPing(true) end end)
end)
Players.PlayerRemoving:Connect(function(plr)
	if _vampireUsers[plr.UserId] then
		_vampireUsers[plr.UserId] = nil
		refreshUI()
	end
end)

PingBtn.Activated:Connect(function()
	sendPing(true)
	refreshUI()
	setStatus("Ping gönderildi!", COLORS.Gold)
end)

refreshUI()
task.delay(0.4, function() if _isRunning then sendPing(true) end end)