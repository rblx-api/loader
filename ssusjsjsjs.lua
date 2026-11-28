-- ╔═══════════════════════════════════╗
--    ◈ VAMPIRE HUB | USER SYNC & DUEL ◈
-- ╚═══════════════════════════════════╝

-- SERVICES --
local Players           = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextChatService   = game:GetService("TextChatService")
local UserInputService  = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

-- STATE --
local _isRunning        = true
local _onlyVampireUsers = false -- Varsayılan: Herkesi göster + Vampire kullanıcılarını en üstte rozetle işaretle
local _vampireUsers     = {}    -- [userId] = true
local _cachedTradeRem   = nil
local _cachedDuelRem    = nil
local SYNC_CODE         = "vhub_sync_991"

-- CLEANUP OLD UI --
pcall(function()
	for _, name in ipairs({"VampireHubUI"}) do
		local g1 = game.CoreGui:FindFirstChild(name)
		if g1 then g1:Destroy() end
		local g2 = PlayerGui:FindFirstChild(name)
		if g2 then g2:Destroy() end
	end
end)

-- THEME (VAMPIRE DARK & CRIMSON) --
local COLORS = {
	Window  = Color3.fromRGB(10, 6, 8),
	Card    = Color3.fromRGB(18, 10, 14),
	Control = Color3.fromRGB(28, 14, 20),
	Crimson = Color3.fromRGB(220, 20, 60),
	Purple  = Color3.fromRGB(145, 35, 220),
	Gold    = Color3.fromRGB(255, 195, 50),
	Text    = Color3.fromRGB(255, 255, 255),
	Dim     = Color3.fromRGB(165, 130, 140),
	Green   = Color3.fromRGB(40, 220, 130),
}

local function addCorner(parent, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 8)
	c.Parent = parent
	return c
end

local function addStroke(parent, color, thick, trans)
	local s = Instance.new("UIStroke")
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Color = color or COLORS.Crimson
	s.Thickness = thick or 1.5
	s.Transparency = trans or 0.25
	s.Parent = parent
	return s
end

-- REMOTE FINDERS (STEAL A BRAINROT: Packages.Net & ReplicatedStorage) --
local function findRemoteByKeywords(keywords, excludes)
	local searchRoots = {}
	local packages = ReplicatedStorage:FindFirstChild("Packages")
	if packages then
		local net = packages:FindFirstChild("Net")
		if net then table.insert(searchRoots, net) end
		table.insert(searchRoots, packages)
	end
	table.insert(searchRoots, ReplicatedStorage)

	for _, root in ipairs(searchRoots) do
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

local function getTradeRemote()
	if _cachedTradeRem and _cachedTradeRem.Parent then return _cachedTradeRem end
	_cachedTradeRem = findRemoteByKeywords(
		{"trade", "requesttrade", "sendtrade", "traderequest", "offer"},
		{"accept", "decline", "cancel", "confirm", "duel", "ready", "lock"}
	)
	return _cachedTradeRem
end

local function getDuelRemote()
	if _cachedDuelRem and _cachedDuelRem.Parent then return _cachedDuelRem end
	_cachedDuelRem = findRemoteByKeywords(
		{"duel", "requestduel", "sendduel", "challenge", "pvp", "battle", "1v1"},
		{"accept", "decline", "cancel", "confirm", "trade", "end", "win"}
	)
	return _cachedDuelRem
end

local function fireRemoteWithFormats(remote, targetPlayer)
	if remote:IsA("RemoteEvent") then
		pcall(function() remote:FireServer(targetPlayer) end)
		pcall(function() remote:FireServer("Request", targetPlayer) end)
		pcall(function() remote:FireServer("Send", targetPlayer) end)
		pcall(function() remote:FireServer(targetPlayer.UserId) end)
	elseif remote:IsA("RemoteFunction") then
		task.spawn(function()
			local ok = pcall(function() remote:InvokeServer(targetPlayer) end)
			if not ok then
				pcall(function() remote:InvokeServer("Request", targetPlayer) end)
			end
		end)
	end
end

local function triggerAction(targetPlayer, actionType)
	if not targetPlayer or targetPlayer == LocalPlayer or not targetPlayer.Parent then
		return false, "Geçersiz oyuncu"
	end

	local remote = (actionType == "TRADE") and getTradeRemote() or getDuelRemote()
	if remote then
		fireRemoteWithFormats(remote, targetPlayer)
		return true, remote.Name
	end

	-- Fallback: Oyun içi UI butonlarını tara
	local kw = actionType:lower()
	for _, gui in ipairs(PlayerGui:GetDescendants()) do
		if (gui:IsA("TextButton") or gui:IsA("ImageButton")) and gui.Visible then
			local n = gui.Name:lower()
			local txt = ""
			pcall(function() txt = (gui.Text or ""):lower() end)
			if n:find(kw, 1, true) or txt:find(kw, 1, true) then
				local parentText = ""
				if gui.Parent then
					for _, sib in ipairs(gui.Parent:GetDescendants()) do
						if sib:IsA("TextLabel") then
							parentText = parentText .. " " .. (sib.Text or ""):lower()
						end
					end
				end
				if parentText:find(targetPlayer.Name:lower(), 1, true) or parentText:find(targetPlayer.DisplayName:lower(), 1, true) then
					pcall(function()
						if typeof(firesignal) == "function" then
							firesignal(gui.MouseButton1Click)
							firesignal(gui.Activated)
						end
					end)
					return true, "UI"
				end
			end
		end
	end

	return false, actionType .. " Remote bulunamadı"
end

-- GUI CREATION --
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "VampireHubUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999
if not pcall(function() ScreenGui.Parent = game.CoreGui end) then
	ScreenGui.Parent = PlayerGui
end

local Window = Instance.new("Frame")
Window.Name = "MainWindow"
Window.Size = UDim2.fromOffset(420, 500)
Window.AnchorPoint = Vector2.new(0.5, 0.5)
Window.Position = UDim2.fromScale(0.5, 0.5)
Window.BackgroundColor3 = COLORS.Window
Window.BorderSizePixel = 0
Window.ClipsDescendants = true
Window.Parent = ScreenGui
addCorner(Window, 14)
addStroke(Window, COLORS.Crimson, 2, 0.15)

-- HEADER --
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = COLORS.Card
Header.BorderSizePixel = 0
Header.Active = true
Header.Parent = Window
addCorner(Header, 14)

local HeaderFix = Instance.new("Frame")
HeaderFix.Size = UDim2.new(1, 0, 0, 14)
HeaderFix.Position = UDim2.new(0, 0, 1, -14)
HeaderFix.BackgroundColor3 = COLORS.Card
HeaderFix.BorderSizePixel = 0
HeaderFix.Parent = Header

local HeaderLine = Instance.new("Frame")
HeaderLine.Size = UDim2.new(1, 0, 0, 1)
HeaderLine.Position = UDim2.new(0, 0, 1, 0)
HeaderLine.BackgroundColor3 = COLORS.Crimson
HeaderLine.BackgroundTransparency = 0.3
HeaderLine.BorderSizePixel = 0
HeaderLine.Parent = Header

local Badge = Instance.new("TextLabel")
Badge.Size = UDim2.fromOffset(28, 28)
Badge.Position = UDim2.fromOffset(12, 11)
Badge.BackgroundColor3 = COLORS.Crimson
Badge.Text = "VH"
Badge.TextSize = 13
Badge.TextColor3 = COLORS.Text
Badge.Font = Enum.Font.GothamBold
Badge.Parent = Header
addCorner(Badge, 8)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.fromOffset(220, 28)
Title.Position = UDim2.fromOffset(48, 11)
Title.BackgroundTransparency = 1
Title.Text = "VAMPIRE HUB"
Title.TextSize = 16
Title.TextColor3 = COLORS.Crimson
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.fromOffset(28, 28)
CloseBtn.Position = UDim2.new(1, -40, 0, 11)
CloseBtn.BackgroundColor3 = COLORS.Control
CloseBtn.Text = "X"
CloseBtn.TextSize = 13
CloseBtn.TextColor3 = COLORS.Crimson
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = Header
addCorner(CloseBtn, 8)
addStroke(CloseBtn, COLORS.Crimson, 1.2, 0.4)

CloseBtn.Activated:Connect(function()
	_isRunning = false
	ScreenGui:Destroy()
end)

-- DRAG LOGIC --
do
	local dragging, dragInput, dragStart, startPos
	Header.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = Window.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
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

-- STATUS BAR --
local StatusBar = Instance.new("Frame")
StatusBar.Size = UDim2.new(1, -24, 0, 34)
StatusBar.Position = UDim2.fromOffset(12, 60)
StatusBar.BackgroundColor3 = COLORS.Card
StatusBar.BorderSizePixel = 0
StatusBar.Parent = Window
addCorner(StatusBar, 8)
addStroke(StatusBar, COLORS.Crimson, 1.2, 0.45)

local StatusText = Instance.new("TextLabel")
StatusText.Size = UDim2.new(1, -20, 1, 0)
StatusText.Position = UDim2.fromOffset(10, 0)
StatusText.BackgroundTransparency = 1
StatusText.Text = "Durum: Hazır"
StatusText.TextSize = 12
StatusText.TextColor3 = COLORS.Text
StatusText.Font = Enum.Font.GothamSemibold
StatusText.TextXAlignment = Enum.TextXAlignment.Left
StatusText.Parent = StatusBar

local function setStatus(msg, col)
	StatusText.Text = "Durum: " .. tostring(msg)
	StatusText.TextColor3 = col or COLORS.Text
end

-- TOP ACTION BAR (FILTER + PING) --
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, -24, 0, 38)
TopBar.Position = UDim2.fromOffset(12, 102)
TopBar.BackgroundColor3 = COLORS.Card
TopBar.BorderSizePixel = 0
TopBar.Parent = Window
addCorner(TopBar, 8)
addStroke(TopBar, COLORS.Crimson, 1.2, 0.45)

local FilterBtn = Instance.new("TextButton")
FilterBtn.Size = UDim2.fromOffset(195, 26)
FilterBtn.Position = UDim2.fromOffset(8, 6)
FilterBtn.BackgroundColor3 = COLORS.Control
FilterBtn.Text = "FİLTRE: TÜM SUNUCU"
FilterBtn.TextSize = 11
FilterBtn.TextColor3 = COLORS.Text
FilterBtn.Font = Enum.Font.GothamBold
FilterBtn.Parent = TopBar
addCorner(FilterBtn, 6)
addStroke(FilterBtn, COLORS.Crimson, 1, 0.4)

local PingBtn = Instance.new("TextButton")
PingBtn.Size = UDim2.fromOffset(175, 26)
PingBtn.Position = UDim2.new(1, -183, 0, 6)
PingBtn.BackgroundColor3 = COLORS.Crimson
PingBtn.Text = "YENİLE / VAMPIRE PING"
PingBtn.TextSize = 11
PingBtn.TextColor3 = COLORS.Text
PingBtn.Font = Enum.Font.GothamBold
PingBtn.Parent = TopBar
addCorner(PingBtn, 6)

-- USER LIST SCROLL --
local ListHeader = Instance.new("TextLabel")
ListHeader.Size = UDim2.new(1, -24, 0, 20)
ListHeader.Position = UDim2.fromOffset(14, 148)
ListHeader.BackgroundTransparency = 1
ListHeader.Text = "OYUNCU LİSTESİ (Vampire Hub kullananlar [VH] rozetiyle görünür)"
ListHeader.TextSize = 11
ListHeader.TextColor3 = COLORS.Dim
ListHeader.Font = Enum.Font.GothamBold
ListHeader.TextXAlignment = Enum.TextXAlignment.Left
ListHeader.Parent = Window

local UserScroll = Instance.new("ScrollingFrame")
UserScroll.Size = UDim2.new(1, -24, 1, -182)
UserScroll.Position = UDim2.fromOffset(12, 170)
UserScroll.BackgroundColor3 = COLORS.Card
UserScroll.BorderSizePixel = 0
UserScroll.ScrollBarThickness = 4
UserScroll.ScrollBarImageColor3 = COLORS.Crimson
UserScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
UserScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
UserScroll.Parent = Window
addCorner(UserScroll, 10)
addStroke(UserScroll, COLORS.Crimson, 1.2, 0.45)

local UIList = Instance.new("UIListLayout")
UIList.Padding = UDim.new(0, 6)
UIList.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIList.Parent = UserScroll

local UIPad = Instance.new("UIPadding")
UIPad.PaddingTop = UDim.new(0, 8)
UIPad.PaddingBottom = UDim.new(0, 8)
UIPad.PaddingLeft = UDim.new(0, 8)
UIPad.PaddingRight = UDim.new(0, 8)
UIPad.Parent = UserScroll

local function rebuildUserList()
	for _, child in ipairs(UserScroll:GetChildren()) do
		if child:IsA("Frame") or child:IsA("TextLabel") then
			child:Destroy()
		end
	end

	-- Oyuncuları sırala: Vampire Hub kullanıcıları en üstte
	local playerList = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Parent then
			local isVH = (_vampireUsers[plr.UserId] == true) or (plr:GetAttribute("VampireHubActive") == true)
			if not _onlyVampireUsers or isVH then
				table.insert(playerList, {player = plr, isVH = isVH})
			end
		end
	end

	table.sort(playerList, function(a, b)
		if a.isVH ~= b.isVH then
			return a.isVH
		end
		return a.player.Name:lower() < b.player.Name:lower()
	end)

	for _, item in ipairs(playerList) do
		local plr = item.player
		local isVH = item.isVH

		local row = Instance.new("Frame")
		row.Size = UDim2.new(1, 0, 0, 42)
		row.BackgroundColor3 = isVH and Color3.fromRGB(38, 14, 24) or COLORS.Control
		row.BorderSizePixel = 0
		row.Parent = UserScroll
		addCorner(row, 8)
		addStroke(row, isVH and COLORS.Gold or COLORS.Crimson, isVH and 1.4 or 1, isVH and 0.25 or 0.6)

		local prefix = isVH and "[VH] " or ""
		local nameLbl = Instance.new("TextLabel")
		nameLbl.Size = UDim2.new(1, -152, 1, 0)
		nameLbl.Position = UDim2.fromOffset(10, 0)
		nameLbl.BackgroundTransparency = 1
		nameLbl.Text = prefix .. plr.DisplayName .. " (@" .. plr.Name .. ")"
		nameLbl.TextSize = 12
		nameLbl.TextColor3 = isVH and COLORS.Gold or COLORS.Text
		nameLbl.Font = isVH and Enum.Font.GothamBold or Enum.Font.GothamSemibold
		nameLbl.TextXAlignment = Enum.TextXAlignment.Left
		nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
		nameLbl.Parent = row

		-- TRADE BUTTON --
		local tradeBtn = Instance.new("TextButton")
		tradeBtn.Size = UDim2.fromOffset(64, 28)
		tradeBtn.Position = UDim2.new(1, -138, 0.5, -14)
		tradeBtn.BackgroundColor3 = COLORS.Crimson
		tradeBtn.Text = "TRADE"
		tradeBtn.TextSize = 11
		tradeBtn.TextColor3 = COLORS.Text
		tradeBtn.Font = Enum.Font.GothamBold
		tradeBtn.Parent = row
		addCorner(tradeBtn, 6)

		tradeBtn.Activated:Connect(function()
			local ok, info = triggerAction(plr, "TRADE")
			if ok then
				setStatus(plr.Name .. " -> Trade gönderildi (" .. tostring(info) .. ")", COLORS.Green)
			else
				setStatus("Hata: " .. tostring(info), COLORS.Crimson)
			end
		end)

		-- DUEL BUTTON --
		local duelBtn = Instance.new("TextButton")
		duelBtn.Size = UDim2.fromOffset(64, 28)
		duelBtn.Position = UDim2.new(1, -68, 0.5, -14)
		duelBtn.BackgroundColor3 = COLORS.Purple
		duelBtn.Text = "DUEL"
		duelBtn.TextSize = 11
		duelBtn.TextColor3 = COLORS.Text
		duelBtn.Font = Enum.Font.GothamBold
		duelBtn.Parent = row
		addCorner(duelBtn, 6)

		duelBtn.Activated:Connect(function()
			local ok, info = triggerAction(plr, "DUEL")
			if ok then
				setStatus(plr.Name .. " -> Duel gönderildi (" .. tostring(info) .. ")", COLORS.Green)
			else
				setStatus("Hata: " .. tostring(info), COLORS.Crimson)
			end
		end)
	end

	if #playerList == 0 then
		local emptyLbl = Instance.new("TextLabel")
		emptyLbl.Size = UDim2.new(1, 0, 0, 60)
		emptyLbl.BackgroundTransparency = 1
		emptyLbl.Text = _onlyVampireUsers
			and "Henüz Vampire Hub kullanıcısı bulunamadı.\n'FİLTRE' butonuna basarak tüm sunucuyu görebilirsin."
			or "Sunucuda başka oyuncu bulunmuyor."
		emptyLbl.TextSize = 11
		emptyLbl.TextColor3 = COLORS.Dim
		emptyLbl.Font = Enum.Font.Gotham
		emptyLbl.TextWrapped = true
		emptyLbl.Parent = UserScroll
	end
end

-- PRESENCE / DISCOVERY SYSTEM --
local function sendPresencePing(expectReply)
	pcall(function()
		LocalPlayer:SetAttribute("VampireHubActive", true)
	end)
	local payload = SYNC_CODE .. (expectReply and "_req" or "_ack")
	pcall(function()
		if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
			local channels = TextChatService:FindFirstChild("TextChannels")
			local general = channels and (channels:FindFirstChild("RBXGeneral") or channels:GetChildren()[1])
			if general and general:IsA("TextChannel") then
				general:SendAsync(payload)
			end
		end
	end)
	pcall(function()
		local chatEvents = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
		local sayMsg = chatEvents and chatEvents:FindFirstChild("SayMessageRequest")
		if sayMsg then
			sayMsg:FireServer(payload, "All")
		end
	end)
end

local function registerVampireUser(plr, replyBack)
	if not plr or plr == LocalPlayer then return end
	local isNew = (_vampireUsers[plr.UserId] ~= true)
	_vampireUsers[plr.UserId] = true
	pcall(function()
		plr:SetAttribute("VampireHubActive", true)
	end)
	if isNew then
		rebuildUserList()
		setStatus("Vampire Hub kullanıcısı bulundu: " .. plr.Name, COLORS.Gold)
	end
	if replyBack then
		task.delay(0.4, function()
			sendPresencePing(false)
		end)
	end
end

pcall(function()
	if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
		local prevHandler = TextChatService.OnIncomingMessage
		TextChatService.OnIncomingMessage = function(message)
			local props = prevHandler and prevHandler(message) or Instance.new("TextChatMessageProperties")
			if message.Text and message.Text:find(SYNC_CODE, 1, true) then
				props.Text = ""
				if message.TextSource then
					local sender = Players:GetPlayerByUserId(message.TextSource.UserId)
					if sender and sender ~= LocalPlayer then
						local isReq = message.Text:find("_req", 1, true) ~= nil
						registerVampireUser(sender, isReq)
					end
				end
			end
			return props
		end
	end
end)

local function hookPlayer(plr)
	if plr == LocalPlayer then return end
	if plr:GetAttribute("VampireHubActive") then
		registerVampireUser(plr, false)
	end
	plr:GetAttributeChangedSignal("VampireHubActive"):Connect(function()
		if plr:GetAttribute("VampireHubActive") then
			registerVampireUser(plr, false)
		end
	end)
	plr.Chatted:Connect(function(msg)
		if type(msg) == "string" and msg:find(SYNC_CODE, 1, true) then
			local isReq = msg:find("_req", 1, true) ~= nil
			registerVampireUser(plr, isReq)
		end
	end)
end

for _, plr in ipairs(Players:GetPlayers()) do
	hookPlayer(plr)
end

Players.PlayerAdded:Connect(function(plr)
	hookPlayer(plr)
	rebuildUserList()
	task.delay(1.5, function()
		if _isRunning then sendPresencePing(true) end
	end)
end)

Players.PlayerRemoving:Connect(function(plr)
	_vampireUsers[plr.UserId] = nil
	rebuildUserList()
end)

FilterBtn.Activated:Connect(function()
	_onlyVampireUsers = not _onlyVampireUsers
	FilterBtn.Text = _onlyVampireUsers and "FİLTRE: SADECE VAMPIRE" or "FİLTRE: TÜM SUNUCU"
	FilterBtn.BackgroundColor3 = _onlyVampireUsers and COLORS.Crimson or COLORS.Control
	rebuildUserList()
end)

PingBtn.Activated:Connect(function()
	sendPresencePing(true)
	rebuildUserList()
	setStatus("Liste yenilendi ve ping gönderildi!")
end)

-- BAŞLANGIÇ --
rebuildUserList()
task.delay(0.5, function()
	if _isRunning then
		sendPresencePing(true)
	end
end)

print("[VAMPIRE HUB] Loaded successfully!")