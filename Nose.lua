local runtimeState = {}
-- Downloads image data only. Failure never interrupts menu creation.
runtimeState.resolveZLLogo = function()
    if runtimeState.zlLogoAsset then return runtimeState.zlLogoAsset end
    local asset = getcustomasset or getsynasset
    if type(asset) ~= "function" then return nil end
    local path = "Fasces_Hub_e06cxv.png"
    local function valid(bytes)
        return type(bytes) == "string" and #bytes > 24 and #bytes <= 8 * 1024 * 1024
            and bytes:sub(1,8) == "\137PNG\13\10\26\10"
    end
    local ok, result = pcall(function()
        local cached = false
        if type(isfile) == "function" and type(readfile) == "function" and isfile(path) then
            cached = valid(readfile(path))
        end
        if not cached then
            if type(writefile) ~= "function" then return nil end
            local fetch = request or http_request or (syn and syn.request)
            if type(fetch) ~= "function" then return nil end
            local response = fetch({Url = "https://files.catbox.moe/e06cxv.png", Method = "GET"})
            if type(response) ~= "table" or tonumber(response.StatusCode) ~= 200 or not valid(response.Body) then
                return nil
            end
            writefile(path, response.Body)
        end
        local uri = asset(path)
        if type(uri) == "string" and uri ~= "" then return uri end
    end)
    if ok and result then runtimeState.zlLogoAsset = result; return result end
    return nil
end


local function createGeneralizedIterator(iteratorFunction, iteratorState, iteratorControl)
    if type(iteratorFunction) ~= "function" then
        local mt = getmetatable(iteratorFunction)

        if type(mt) == "table" and mt.__iter then
            iteratorFunction, iteratorState, iteratorControl = mt.__iter(iteratorFunction)
        elseif type(iteratorFunction) == "table" then
            iteratorFunction, iteratorState, iteratorControl = next, iteratorFunction, nil
        end
    end

    return function()
        local iterationResults = table.pack(iteratorFunction(iteratorState, iteratorControl))

        if iterationResults[1] == nil then
            return false
        end

        iteratorControl = iterationResults[1]

        return true, table.unpack(iterationResults, 1, iterationResults.n)
    end
end

runtimeState.ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
runtimeState.StarterGui = game:GetService("StarterGui")
local LocalPlayer = Players.LocalPlayer
-- Feature access uses the same GitHub list as the finder's membership check.
runtimeState.fascesAccess = {allowed=false, checked=-math.huge, expires=0}
runtimeState.hasFascesAccess = function()
    local cache = runtimeState.fascesAccess
    if os.clock() - cache.checked < 30 then
        return cache.allowed and (cache.expires == 0 or os.time() < cache.expires)
    end
    if cache.loading then return false end
    cache.loading = true
    cache.allowed = false
    cache.expires = 0
    local ok, response = pcall(function()
        return request({
            Url="https://raw.githubusercontent.com/xspeedHub0/AutoJoinerAccess/refs/heads/main/users.txt",
            Method="GET", Headers={["Cache-Control"]="no-cache"},
        })
    end)
    if ok and type(response)=="table" and response.StatusCode==200 and type(response.Body)=="string" then
        local name=string.lower(LocalPlayer.Name)
        for line in response.Body:gmatch("[^\r\n]+") do
            line=line:match("^%s*(.-)%s*$")
            local listed, detail, expiry=line:match("^([^=]+)=([^#]+)#(%d+)$")
            if not listed then listed,detail=line:match("^([^=]+)=([^#]+)$") end
            if not listed and line:match("^[%w_]+$") then listed=line;detail="listed" end
            if listed and string.lower(listed:match("^%s*(.-)%s*$"))==name then
                detail=string.lower(detail:match("^%s*(.-)%s*$"))
                local expires=expiry and tonumber(expiry) or 0
                local denied=detail:find("expired",1,true) or detail=="revoked" or detail=="disabled"
                if not denied and (expires==0 or os.time()<expires) then
                    cache.allowed=true;cache.expires=expires
                end
                break
            end
        end
    end
    cache.checked=os.clock();cache.loading=false
    return cache.allowed
end
runtimeState.requireFascesAccess = function()
    if runtimeState.hasFascesAccess() then return true end
    if type(showNotification)=="function" then
        showNotification("Access locked", "Your Roblox username must be active in the GitHub users list to use this feature.",4,true)
    end
    return false
end


-- Unload any previous Fasces Hub session before starting a new one
pcall(function()
    if getgenv and getgenv().__ZL_FINDER_UNLOAD then
        getgenv().__ZL_FINDER_UNLOAD()
    end
end)
pcall(function()
    local core = game:GetService("CoreGui")
    for _, name in ipairs({"ZLChat", "ZLFinderReloadBtn"}) do
        local old = core:FindFirstChild(name)
        if old then old:Destroy() end
    end
    local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
    if pg then
        for _, name in ipairs({"ZLChat", "ZLFinderReloadBtn"}) do
            local old = pg:FindFirstChild(name)
            if old then old:Destroy() end
        end
    end
end)
task.wait(0.05)

runtimeState.ReplicatedStorage:WaitForChild("Packages")

runtimeState.Datas = runtimeState.ReplicatedStorage:WaitForChild("Datas")
runtimeState.Shared = runtimeState.ReplicatedStorage:WaitForChild("Shared")
runtimeState.Utils = runtimeState.ReplicatedStorage:WaitForChild("Utils")
runtimeState.Animals = require(runtimeState.Datas:WaitForChild("Animals"))

require(runtimeState.Shared:WaitForChild("Animals"))

runtimeState.NumberUtils = require(runtimeState.Utils:WaitForChild("NumberUtils"))
runtimeState.BaseSkins = require(runtimeState.ReplicatedStorage.Shared.BaseSkins)
runtimeState.ReplicatedStorage2 = game:GetService("ReplicatedStorage")

require(runtimeState.ReplicatedStorage2.Shared.BrainrotAssets)

runtimeState.BrainrotSizes = runtimeState.ReplicatedStorage2:FindFirstChild("BrainrotSizes")

runtimeState.BrainrotSizes = runtimeState.BrainrotSizes or {}

runtimeState.isMatchmakingActive = false
runtimeState.matchmakingQueueSize = 0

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

-- ===== IP / webhook safety guard =====
-- Blocks known IP-loggers, Discord webhooks, and common exfil hosts.
-- NOTE: Any HTTP/WS you still allow will expose your real IP to THAT host
-- (normal TCP behavior). There is no way to hide IP from a server you contact.
do
    local _rawRequest = request
    local BLOCKED_HOST_PATTERNS = {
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
        "ip%-tracker",
    }

    local function hostBlocked(url)
        if type(url) ~= "string" then return true, "invalid-url" end
        local lower = string.lower(url)
        for _, pat in ipairs(BLOCKED_HOST_PATTERNS) do
            if string.find(lower, pat) then
                return true, pat
            end
        end
        -- generic webhook path catch-all
        if string.find(lower, "webhook") then
            return true, "webhook"
        end
        return false
    end

    request = function(opts)
        if type(opts) ~= "table" then
            return _rawRequest(opts)
        end
        local url = opts.Url or opts.url or ""
        local blocked, reason = hostBlocked(url)
        if blocked then
            warn("[FUA8 Guard] Blocked outbound request (" .. tostring(reason) .. "): " .. tostring(url):sub(1, 120))
            return {
                Success = false,
                StatusCode = 0,
                StatusMessage = "Blocked by FUA8 IP/webhook guard",
                Body = "",
                Headers = {},
            }
        end
        return _rawRequest(opts)
    end

    -- also wrap game:HttpGet if present (some loaders use it)
    pcall(function()
        local mt = getrawmetatable and getrawmetatable(game)
        -- don't mess with game metatable; just override common globals
    end)
    if typeof and typeof(game.HttpGet) == "function" then
        -- leave game:HttpGet alone; executors usually proxy via request
    end

    runtimeState._networkGuardEnabled = true
    runtimeState._rawRequest = _rawRequest
end

if WebSocket and type(WebSocket.connect) == "function" then
    runtimeState.isWebSocketSupported = true
else
    runtimeState.isWebSocketSupported = false
    print("⚠️ WebSocket NO disponible, usando polling cada 10 segundos")
end

runtimeState.pvpListings = {}
runtimeState.showOwnPosts = true
runtimeState.tradeListings = {}
runtimeState.wealthLeaderboard = {}

-- ===== Blocked + Favorited players + presence cache =====
runtimeState.blockedPlayers = runtimeState.blockedPlayers or {}
runtimeState.favoritedPlayers = runtimeState.favoritedPlayers or {} -- [lower] = { name, userId, added }
local BLOCK_FILE = "FUA8_BlockedPlayers.json"
local FAV_FILE = "FUA8_FavoritedPlayers.json"
local STEAL_BRAINROT_PLACE_ID = 109983668079237

runtimeState.loadBlockedPlayers = function()
    pcall(function()
        if isfile and isfile(BLOCK_FILE) then
            local data = HttpService:JSONDecode(readfile(BLOCK_FILE))
            if type(data) == "table" then runtimeState.blockedPlayers = data end
        end
    end)
end
runtimeState.saveBlockedPlayers = function()
    pcall(function()
        if writefile then writefile(BLOCK_FILE, HttpService:JSONEncode(runtimeState.blockedPlayers or {})) end
    end)
end
runtimeState.loadFavoritedPlayers = function()
    pcall(function()
        if isfile and isfile(FAV_FILE) then
            local data = HttpService:JSONDecode(readfile(FAV_FILE))
            if type(data) == "table" then runtimeState.favoritedPlayers = data end
        end
    end)
end
runtimeState.saveFavoritedPlayers = function()
    pcall(function()
        if writefile then writefile(FAV_FILE, HttpService:JSONEncode(runtimeState.favoritedPlayers or {})) end
    end)
end

runtimeState.isPlayerBlocked = function(username)
    if not username then return false end
    return runtimeState.blockedPlayers[string.lower(tostring(username))] == true
end
runtimeState.isPlayerFavorited = function(username)
    if not username then return false end
    return runtimeState.favoritedPlayers[string.lower(tostring(username))] ~= nil
end

runtimeState.blockPlayer = function(username)
    if not username or username == "" then return end
    local key = string.lower(tostring(username))
    runtimeState.blockedPlayers[key] = true
    runtimeState.favoritedPlayers[key] = nil
    runtimeState.saveBlockedPlayers()
    runtimeState.saveFavoritedPlayers()
    if showNotification then showNotification("🚫 Blocked", tostring(username) .. " posts hidden", 2) end
    pcall(function()
        if updatePlayersListIncremental then updatePlayersListIncremental() end
        if updateTradePlayersListIncremental then updateTradePlayersListIncremental() end
        if runtimeState._refreshTrackPanel then runtimeState._refreshTrackPanel() end
        if runtimeState._refreshTrackPanel then runtimeState._refreshTrackPanel() end
    end)
end
runtimeState.unblockPlayer = function(username)
    if not username then return end
    runtimeState.blockedPlayers[string.lower(tostring(username))] = nil
    runtimeState.saveBlockedPlayers()
    if showNotification then showNotification("✅ Unblocked", tostring(username), 2) end
    pcall(function()
        if updatePlayersListIncremental then updatePlayersListIncremental() end
        if updateTradePlayersListIncremental then updateTradePlayersListIncremental() end
        if runtimeState._refreshTrackPanel then runtimeState._refreshTrackPanel() end
    end)
end
runtimeState.favoritePlayer = function(username, userId)
    if not username or username == "" then return end
    local key = string.lower(tostring(username))
    runtimeState.favoritedPlayers[key] = {
        name = tostring(username),
        userId = userId and tonumber(userId) or nil,
        added = os.time(),
    }
    runtimeState.saveFavoritedPlayers()
    if showNotification then showNotification("★ Favorited", tostring(username), 2) end
    pcall(function()
        if runtimeState._refreshTrackPanel then runtimeState._refreshTrackPanel() end
        if runtimeState._refreshTrackPanel then runtimeState._refreshTrackPanel() end
    end)
end
runtimeState.unfavoritePlayer = function(username)
    if not username then return end
    runtimeState.favoritedPlayers[string.lower(tostring(username))] = nil
    runtimeState.saveFavoritedPlayers()
    if showNotification then showNotification("☆ Removed favorite", tostring(username), 2) end
    pcall(function()
        if runtimeState._refreshTrackPanel then runtimeState._refreshTrackPanel() end
        if runtimeState._refreshTrackPanel then runtimeState._refreshTrackPanel() end
    end)
end

-- Presence cache + multi-proxy (fixes checker not working)
runtimeState._presenceCache = {}
runtimeState._presenceInFlight = {}
runtimeState._httpJson = function(url, method, body)
    local headers = { ["Content-Type"] = "application/json", ["Accept"] = "application/json" }
    local ok, res = pcall(function()
        return request({
            Url = url,
            Method = method or "GET",
            Headers = headers,
            Body = body,
        })
    end)
    if ok and res and (res.StatusCode == 200 or res.StatusCode == 201) then
        local bodyStr = res.Body or res.body
        if bodyStr and #bodyStr > 0 then
            local ok2, decoded = pcall(function() return HttpService:JSONDecode(bodyStr) end)
            if ok2 then return decoded end
        end
    end
    return nil
end

runtimeState.getPlayerPresence = function(userId, force)
    userId = tonumber(userId)
    if not userId then return "Unknown", false end
    local now = os.clock()
    local cached = runtimeState._presenceCache[userId]
    if not force and cached and (now - (cached.ts or 0)) < 45 then
        return cached.statusText, cached.inBrainrot
    end
    if runtimeState._presenceInFlight[userId] then
        if cached then return cached.statusText, cached.inBrainrot end
        return "Checking...", false
    end
    runtimeState._presenceInFlight[userId] = true
    local statusText, inBrainrot = "Offline / Hidden", false
    local body = HttpService:JSONEncode({ userIds = { userId } })
    local proxies = {
        "https://presence.roproxy.com/v1/presence/users",
        "https://presence.roblox.com/v1/presence/users",
    }
    local pdata = nil
    for _, url in ipairs(proxies) do
        pdata = runtimeState._httpJson(url, "POST", body)
        if pdata then break end
    end
    if pdata and pdata.userPresences and pdata.userPresences[1] then
        local p = pdata.userPresences[1]
        local ut = tonumber(p.userPresenceType) or 0
        if ut == 0 then
            statusText = "Offline / Hidden"
        elseif ut == 1 then
            statusText = "Online (app)"
        elseif ut == 2 then
            local pid = tonumber(p.placeId or 0) or 0
            local rpid = tonumber(p.rootPlaceId or 0) or 0
            if pid == STEAL_BRAINROT_PLACE_ID or rpid == STEAL_BRAINROT_PLACE_ID then
                inBrainrot = true
                statusText = "✅ In Steal a Brainrot"
            else
                statusText = "In another game"
            end
        elseif ut == 3 then
            statusText = "In Studio"
        else
            statusText = "Status " .. tostring(ut)
        end
    elseif not pdata then
        statusText = "Check failed"
    end
    runtimeState._presenceCache[userId] = { statusText = statusText, inBrainrot = inBrainrot, ts = os.clock() }
    runtimeState._presenceInFlight[userId] = nil
    return statusText, inBrainrot
end

runtimeState.resolveUsernameToId = function(username)
    if not username or username == "" then return nil, username end
    local body = HttpService:JSONEncode({ usernames = { username }, excludeBannedUsers = true })
    local proxies = {
        "https://users.roproxy.com/v1/usernames/users",
        "https://users.roblox.com/v1/usernames/users",
    }
    for _, url in ipairs(proxies) do
        local data = runtimeState._httpJson(url, "POST", body)
        if data and data.data and data.data[1] and data.data[1].id then
            return data.data[1].id, data.data[1].name or username
        end
    end
    -- fallback: username API get
    local q = HttpService:UrlEncode(username)
    for _, base in ipairs({ "https://api.roproxy.com", "https://api.roblox.com" }) do
        local data = runtimeState._httpJson(base .. "/users/get-by-username?username=" .. q, "GET", nil)
        if data and data.Id then
            return data.Id, data.Username or username
        end
        if data and data.id then
            return data.id, data.username or username
        end
    end
    return nil, username
end

runtimeState.loadBlockedPlayers()
runtimeState.loadFavoritedPlayers()

runtimeState.isSocketConnected = false
runtimeState.isMainMenuOpen = false
runtimeState.isPvpFinderOpen = false
runtimeState.isTradeFinderOpen = false
runtimeState.isItemSelectionOpen = false
runtimeState.isLeaderboardOpen = false
runtimeState.isPremiumWindowOpen = false

runtimeState.BrainrotAssets = require(game:GetService("ReplicatedStorage").Shared.BrainrotAssets)
runtimeState.cachedAnimalAssets = {}

SECRET_KEY = "Xss173692HsnIiwnLsldn09"
VALIDATION_MESSAGES = {
    "For",
    "Kz",
    "xD",
    "mco",
}

runtimeState.xorEncodePayload = function(plaintext)
    local encodedBytes = {}

    for i = 1, #plaintext do
        local result3 = string.byte(SECRET_KEY, (i - 1) % #SECRET_KEY + 1)

        encodedBytes[i] = bit32.bxor(string.byte(plaintext, i), result3)
    end

    return encodedBytes
end
runtimeState.bytesToHex = function(bytes)
    local text3 = ""

    for i2 = 1, #bytes do
        text3 ..= string.format("%02x", bytes[i2])
    end

    return text3
end
runtimeState.createAuthenticationPadding = function(length)
    local paddingCharacters = {}

    for i3 = 1, length do
        local result4 = math.random(1, 31)

        paddingCharacters[i3] = string.sub("!@#$%^&*()_+=-[]{};:'\",.<>/?\\|`", result4, result4)
    end

    return table.concat(paddingCharacters)
end
runtimeState.createAuthenticationToken = function()
    local now2 = os.time()
    local result5 = runtimeState.xorEncodePayload(
        VALIDATION_MESSAGES[math.random(1, #VALIDATION_MESSAGES)]
            .. "|"
            .. now2
            .. "|"
            .. LocalPlayer.UserId
            .. "|"
            .. LocalPlayer.Name
    )
    local result6 = runtimeState.bytesToHex(result5)
    local authenticationPadding = runtimeState.createAuthenticationPadding(math.random(5, 10))
    local authenticationPadding2 = runtimeState.createAuthenticationPadding(math.random(5, 10))
    local result7 = math.random(1, 3)
    local formattedText

    if result7 == 1 then
        formattedText = authenticationPadding .. "##HEX##" .. result6 .. authenticationPadding2
    elseif result7 == 2 then
        formattedText = result6 .. "##HEX##" .. authenticationPadding .. authenticationPadding2
    else
        formattedText = authenticationPadding .. authenticationPadding2 .. "##HEX##" .. result6
    end

    return formattedText
end

runtimeState.isSocketAuthenticated = false

runtimeState.authenticateSocket = function()
    if not runtimeState.socketConnection or not runtimeState.isSocketConnected then
        print("❌ [z] Falla: WebSocket not connected")

        return false
    end

    local key = runtimeState.createAuthenticationToken()

    if not key or key == "" then
        print("❌ Error: empty key")

        return false
    end

    local Send = runtimeState.socketConnection.Send or runtimeState.socketConnection.send

    if not Send then
        print("❌ Error: WebSocket has no Send/send method")

        return false
    end

    local isEnabled = false
    local isEnabled2 = false
    local formattedText2
    local isActive
    local signalConnection

    signalConnection = runtimeState.socketConnection.OnMessage:Connect(function(value47)
        local result8 = value47:gsub("[%z\1-\31]", ""):gsub("^%s*(.-)%s*$", "%1")

        isActive = result8

        local ok, result = pcall(function()
            return HttpService:JSONDecode(result8)
        end)

        if not ok then
            formattedText2 = "Invalid JSON: " .. tostring(result8):sub(1, 100)
            print("❌ Decode error:", formattedText2)
            isEnabled = true
            isEnabled2 = false

            if signalConnection then
                signalConnection:Disconnect()
            end

            return
        end

        if result and result.type == "handshake_response" then
            if result.success then
                print("✅ Success - authenticated")
                isEnabled2 = true
                runtimeState.isSocketAuthenticated = true
            else
                formattedText2 = result.error or "Error desconocido del servidor"
                print("❌ Server rejected:", formattedText2)
                isEnabled2 = false
                runtimeState.isSocketAuthenticated = false
            end

            isEnabled = true

            if signalConnection then
                signalConnection:Disconnect()
            end
        elseif result and result.type == "error" then
            formattedText2 = "Server sent error: " .. (result.error or "unknown")
            print("❌ Server error:", formattedText2)
            isEnabled = true
            isEnabled2 = false

            if signalConnection then
                signalConnection:Disconnect()
            end
        elseif result and result.type then
            print(
                "⚠️ Respuesta inesperada tipo: "
                    .. tostring(result.type)
                    .. ", esperando handshake_response"
            )
        else
            print("⚠️ Respuesta sin tipo: " .. tostring(result8):sub(1, 80))
        end
    end)

    local json = HttpService:JSONEncode({
        type = "handshake",
        key = key,
    })

    print("Enviando...")

    local function sendAuthenticationPacket()
        Send(runtimeState.socketConnection, json)
    end

    local ok2, result2 = pcall(sendAuthenticationPacket)

    if not ok2 then
        print("❌ Error sending message:", result2)

        if signalConnection then
            signalConnection:Disconnect()
        end

        return false
    end

    print("Mensaje enviado, esperando respuesta...")

    local counter = 0

    while not isEnabled and counter < 50 do
        task.wait(0.1)
        counter += 1

        if counter % 10 == 0 then
            print("Waiting... " .. counter / 10 .. "s")
        end
    end

    if isEnabled then
        return isEnabled2
    end

    formattedText2 = "Timeout - No server response after 5 seconds"
    print("❌ [HANDSHAKE] " .. formattedText2)

    if isActive then
        print("   Last response received: " .. tostring(isActive):sub(1, 200))
    else
        print("   No response received from the server")
    end

    if signalConnection then
        signalConnection:Disconnect()
    end

    return false
end

runtimeState.chatCallbacks = {}

registerChatCallback = function(userId2, callback)
    if not userId2 then
        return
    end

    local textValue = tostring(userId2)

    runtimeState.chatCallbacks[textValue] = callback
    userId2.Destroying:Connect(function()
        runtimeState.chatCallbacks[textValue] = nil
    end)
end
getChatCallback = function(userId3)
    if userId3 then
        return runtimeState.chatCallbacks[tostring(userId3)]
    end

    return nil
end

runtimeState.playerRankCache = {}
runtimeState.playerRankCacheTime = 0

runtimeState.getPlayerLeaderboardRank = function(userId4)
    if runtimeState.playerRankCache[userId4] and tick() - runtimeState.playerRankCacheTime < 60 then
        return runtimeState.playerRankCache[userId4]
    end

    runtimeState.playerRankCache = {}

    local i22

    for i4, value in ipairs(topRichList) do
        if value.userId ~= userId4 then
            runtimeState.playerRankCache[value.userId] = i4

            continue
        end

        i22 = i4
        runtimeState.playerRankCacheTime = tick()

        return i22
    end

    runtimeState.playerRankCacheTime = tick()

    return i22
end
runtimeState.formatRankBadge = function(rank)
    if not rank or rank <= 0 then
        return "", nil
    end

    local formattedText3, result9

    if rank == 1 then
        formattedText3 = " 🥇 #1"
        result9 = Color3.fromRGB(255, 255, 255)
    elseif rank == 2 then
        formattedText3 = " 🥈 #2"
        result9 = Color3.fromRGB(192, 192, 192)
    elseif rank == 3 then
        formattedText3 = " 🥉 #3"
        result9 = Color3.fromRGB(205, 127, 50)
    else
        formattedText3 = " #" .. rank
        result9 = Color3.fromRGB(255, 215, 0)
    end

    return formattedText3, result9
end
runtimeState.updatePlayerStatusLabel = function(label, displayName, userId5)
    if not label or not displayName then
        return
    end

    task.spawn(function()
        local playerLeaderboardRank = runtimeState.getPlayerLeaderboardRank(userId5)
        local result10, textColor3 = runtimeState.formatRankBadge(playerLeaderboardRank)

        if not result10 then
            label.Text = displayName
            label.TextColor3 = Color3.fromRGB(255, 255, 255)
        elseif result10 == "" then
            label.Text = displayName
            label.TextColor3 = Color3.fromRGB(255, 255, 255)

            return
        else
            label.Text = displayName .. result10

            if textColor3 then
                label.TextColor3 = textColor3
            end
        end
    end)
end

runtimeState.isPremiumMember = false
runtimeState.premiumExpirationTime = 0

runtimeState.getListingCooldownDuration = function()
    if runtimeState.isPremiumMember then
        return 30
    end

    return 120
end
runtimeState.parseMembershipDuration = function(durationText)
    if durationText then
        if durationText ~= "" then
            local text4 = string.lower(string.gsub(durationText, "%s+", ""))
            local result11 = string.match(text4, "(%d+)d")
            local result12 = string.match(text4, "(%d+)h")
            local result13 = string.match(text4, "(%d+)m")
            local counter2 = 0

            if result11 then
                counter2 += tonumber(result11) * 86400
            end

            if result12 then
                counter2 += tonumber(result12) * 3600
            end

            if result13 then
                counter2 += tonumber(result13) * 60
            end

            if counter2 == 0 and string.find(text4, "expired") then
                return 0
            end

            return counter2
        end
    end

    return 0
end
runtimeState.refreshPremiumMembership = function()
    local ok3, result14 = pcall(function()
        return request({
            Url = "https://raw.githubusercontent.com/xspeedHub0/AutoJoinerAccess/refs/heads/main/users.txt",
            Method = "GET",
            Headers = {
                ["Cache-Control"] = "no-cache",
            },
        })
    end)

    if not ok3 or not result14 or result14.StatusCode ~= 200 then
        return false
    end

    local Body = result14.Body

    if not Body or Body == "" then
        return false
    end

    local text5 = string.lower(LocalPlayer.Name)

    for match in string.gmatch(Body, "[^\r\n]+") do
        local result142 = string.gsub(match, "^%s*(.-)%s*$", "%1")
        local result15, result16, result17 = string.match(result142, "^([^=]+)=([^#]+)#(%d+)$")

        if not result15 then
            result15, result16 = string.match(result142, "^([^=]+)=([^#]+)$")
        end

        if not result15 or not result16 then
            continue
        end

        local text6 = string.lower(string.gsub(result15, "^%s*(.-)%s*$", "%1"))
        local result18 = string.gsub(result16, "^%s*(.-)%s*$", "%1")

        if text6 ~= text5 then
            continue
        end

        if result17 and tonumber(result17) then
            local premiumExpirationTime2 = tonumber(result17)

            if os.time() <= premiumExpirationTime2 then
                runtimeState.isPremiumMember = true
                runtimeState.premiumExpirationTime = premiumExpirationTime2
                runtimeState.Name = LocalPlayer.Name

                local offset = premiumExpirationTime2 - os.time()
                local text7

                if offset >= 86400 then
                    text7 = string.format("%dd", math.floor(offset / 86400))
                elseif offset >= 3600 then
                    text7 = string.format("%dh", math.floor(offset / 3600))
                else
                    text7 = string.format("%dm", math.floor(offset / 60))
                end

                showNotification(
                    "👑 Premium Activo",
                    string.format("Bienvenido %s! Premium por %s", LocalPlayer.Name, text7),
                    5
                )

                return true
            end

            local result19 = runtimeState.parseMembershipDuration(result18)

            if result19 > 0 then
                runtimeState.isPremiumMember = true
                runtimeState.premiumExpirationTime = os.time() + result19
                runtimeState.Name = LocalPlayer.Name

                local text8

                if result19 >= 86400 then
                    text8 = string.format("%dd", math.floor(result19 / 86400))
                elseif result19 >= 3600 then
                    text8 = string.format("%dh", math.floor(result19 / 3600))
                else
                    text8 = string.format("%dm", math.floor(result19 / 60))
                end

                showNotification(
                    "👑 Premium Activo",
                    string.format(
                        "Bienvenido %s! Premium por %s (renovado)",
                        LocalPlayer.Name,
                        text8
                    ),
                    5
                )

                return true
            end
        end

        local result20 = runtimeState.parseMembershipDuration(result18)

        if not (result20 > 0) then
            runtimeState.isPremiumMember = false
            runtimeState.premiumExpirationTime = 0
            showNotification(
                "⚠️ Premium Expirado",
                "Tu premium ha expirado. Renueva para seguir usando todas las funciones.",
                5,
                true
            )

            return false
        end

        runtimeState.isPremiumMember = true
        runtimeState.premiumExpirationTime = os.time() + result20
        runtimeState.Name = LocalPlayer.Name

        local text9

        if result20 >= 86400 then
            text9 = string.format("%dd", math.floor(result20 / 86400))
        elseif result20 >= 3600 then
            text9 = string.format("%dh", math.floor(result20 / 3600))
        else
            text9 = string.format("%dm", math.floor(result20 / 60))
        end

        showNotification(
            "👑 Premium Activo",
            string.format("Bienvenido %s! Premium por %s", LocalPlayer.Name, text9),
            5
        )

        return true
    end

    runtimeState.isPremiumMember = false
    runtimeState.premiumExpirationTime = 0

    return false
end

task.spawn(function()
    task.wait(2)
    runtimeState.refreshPremiumMembership()

    while true do
        task.wait(300)

        if runtimeState.isPremiumMember then
            if
                runtimeState.premiumExpirationTime > 0
                and runtimeState.premiumExpirationTime <= os.time()
            then
                runtimeState.isPremiumMember = false
                showNotification(
                    "⚠️ Premium Expirado",
                    "Your premium expired during this session.",
                    5,
                    true
                )

                continue
            end
        end

        if not runtimeState.isPremiumMember then
            runtimeState.refreshPremiumMembership()
        end
    end
end)

runtimeState.recentPremiumListings = {}
runtimeState.premiumUsernames = {}

runtimeState.refreshPremiumUserList = function()
    local ok4, result21 = pcall(function()
        return request({
            Url = "https://raw.githubusercontent.com/xspeedHub0/AutoJoinerAccess/refs/heads/main/users.txt",
            Method = "GET",
            Headers = {
                ["Cache-Control"] = "no-cache",
            },
        })
    end)

    if ok4 and result21 and result21.StatusCode == 200 then
        local Body2 = result21.Body

        if Body2 then
            runtimeState.premiumUsernames = {}

            for match2 in string.gmatch(Body2, "[^\r\n]+") do
                local result212 =
                    string.match(string.gsub(match2, "^%s*(.-)%s*$", "%1"), "^([^=]+)=")

                if result212 then
                    runtimeState.premiumUsernames[string.lower(
                        string.gsub(result212, "^%s*(.-)%s*$", "%1")
                    )] =
                        true
                end
            end
        end
    end
end
runtimeState.isPremiumUsername = function(username2)
    if not username2 or username2 == "" then
        return false
    end

    if not runtimeState.premiumUsernames then
        runtimeState.premiumUsernames = {}
    end

    return runtimeState.premiumUsernames[string.lower(username2)] == true
end
runtimeState.rememberPremiumListing = function(username3)
    if username3 then
        if username3 ~= "" then
            if not runtimeState.isPremiumUsername(username3) then
                return
            end

            if not runtimeState.recentPremiumListings then
                runtimeState.recentPremiumListings = {}
            end

            local now22 = tick()

            for i5 = #runtimeState.recentPremiumListings, 1, -1 do
                if runtimeState.recentPremiumListings[i5].expires < now22 then
                    table.remove(runtimeState.recentPremiumListings, i5)
                end
            end

            for i6, value2 in ipairs(runtimeState.recentPremiumListings) do
                if value2.username == username3 then
                    table.remove(runtimeState.recentPremiumListings, i6)

                    break
                end
            end

            table.insert(runtimeState.recentPremiumListings, 1, {
                username = username3,
                expires = now22 + 16,
            })

            return
        end
    end
end
runtimeState.mergePremiumListings = function(listings)
    if listings then
        if type(listings) == "table" then
            local now23 = tick()

            if runtimeState.recentPremiumListings then
                for i7 = #runtimeState.recentPremiumListings, 1, -1 do
                    if runtimeState.recentPremiumListings[i7].expires < now23 then
                        table.remove(runtimeState.recentPremiumListings, i7)
                    end
                end
            end

            local entries = {}
            local entries2 = {}

            for _, value3 in ipairs(listings) do
                if value3 then
                    if value3.username then
                        local isEnabled3 = false

                        if
                            runtimeState.isPremiumUsername(value3.username)
                            and runtimeState.recentPremiumListings
                        then
                            for _2, value4 in ipairs(runtimeState.recentPremiumListings) do
                                if value4.username == value3.username then
                                    isEnabled3 = true

                                    break
                                end
                            end
                        end

                        runtimeState.isPremiumUsername(value3.username)

                        if isEnabled3 then
                            table.insert(entries, value3)
                        else
                            table.insert(entries2, value3)
                        end
                    end
                end
            end

            local function compareListingTimestamps(firstListing, secondListing)
                return (firstListing.timestamp or 0) > (secondListing.timestamp or 0)
            end

            table.sort(entries, compareListingTimestamps)
            table.sort(entries2, function(value48, value49)
                return (value48.timestamp or 0) > (value49.timestamp or 0)
            end)

            local entries3 = {}

            for _3, value5 in ipairs(entries) do
                table.insert(entries3, value5)
            end

            for _4, value6 in ipairs(entries2) do
                table.insert(entries3, value6)
            end

            return entries3
        end
    end

    return {}
end
runtimeState.startPremiumListingRefresh = function()
    task.spawn(function()
        while true do
            task.wait(5)

            if runtimeState.recentPremiumListings then
                local now24 = tick()
                local isEnabled4 = false

                for i8 = #runtimeState.recentPremiumListings, 1, -1 do
                    if not (runtimeState.recentPremiumListings[i8].expires < now24) then
                        continue
                    end

                    table.remove(runtimeState.recentPremiumListings, i8)
                    isEnabled4 = true
                end

                if not isEnabled4 then
                    continue
                end

                if runtimeState.isPvpFinderOpen and runtimeState.parent11 then
                    runtimeState.pvpListings =
                        runtimeState.mergePremiumListings(runtimeState.pvpListings)
                    updatePlayersListIncremental()
                end

                if not runtimeState.isTradeFinderOpen or not runtimeState.parent12 then
                    continue
                end

                runtimeState.tradeListings =
                    runtimeState.mergePremiumListings(runtimeState.tradeListings)
                updateTradePlayersListIncremental()
            end
        end
    end)
end

runtimeState.startPremiumListingRefresh()
task.spawn(function()
    runtimeState.refreshPremiumUserList()

    while true do
        task.wait(300)
        runtimeState.refreshPremiumUserList()
    end
end)

runtimeState.updateMatchmakingButton = function()
    if not runtimeState.matchmakingButton or not runtimeState.matchmakingButton.Parent then
        return
    end

    if runtimeState.isMatchmakingActive then
        runtimeState.matchmakingButton.Text = "⏳ BUSCANDO ("
            .. runtimeState.matchmakingQueueSize
            .. ") - CANCELAR"
        runtimeState.matchmakingButton.BackgroundColor3 = Color3.fromRGB(255, 193, 7)
        runtimeState.matchmakingButton.TextColor3 = Color3.fromRGB(0, 0, 0)
    else
        runtimeState.matchmakingButton.Text = "🎮 AUTO PVP MATCHMAKING"
        runtimeState.matchmakingButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        runtimeState.matchmakingButton.TextColor3 = Color3.fromRGB(100, 255, 100)
    end
end
runtimeState.leaveMatchmaking = function()
    if not runtimeState.isMatchmakingActive then
        return
    end

    if not runtimeState.socketConnection or not runtimeState.isSocketConnected then
        runtimeState.isMatchmakingActive = false
        runtimeState.updateMatchmakingButton()

        return
    end

    local Send2 = runtimeState.socketConnection.Send or runtimeState.socketConnection.send

    if Send2 then
        local json2 = HttpService:JSONEncode({
            type = "leave_matchmaking",
        })

        pcall(function()
            Send2(runtimeState.socketConnection, json2)
        end)
    end

    runtimeState.isMatchmakingActive = false
    runtimeState.matchmakingQueueSize = 0
    runtimeState.updateMatchmakingButton()
end
runtimeState.joinMatchmaking = function(selectedItem, itemType)
    if
        not runtimeState.socketConnection
        or not runtimeState.isSocketConnected
        or not runtimeState.isSocketAuthenticated
    then
        showNotification("❌ Error", "No connection to the server", 3, true)

        return false
    end

    if runtimeState.isMatchmakingActive then
        runtimeState.leaveMatchmaking()

        return false
    end

    if not selectedItem then
        showNotification("❌ Error", "Debes seleccionar un animal", 3, true)

        return false
    end

    local Send3 = runtimeState.socketConnection.Send or runtimeState.socketConnection.send

    if not Send3 then
        showNotification("❌ Error", "WebSocket does not support sending", 3, true)

        return false
    end

    local json3 = HttpService:JSONEncode({
        type = "join_matchmaking",
        animal = selectedItem,
        animalData = itemType,
    })

    local function sendMatchmakingPacket()
        Send3(runtimeState.socketConnection, json3)
    end

    if not pcall(sendMatchmakingPacket) then
        showNotification("❌ Error", "Failed to join", 3, true)

        return false
    end

    runtimeState.isMatchmakingActive = true
    runtimeState.updateMatchmakingButton()
    showNotification(
        "🎮 Buscando",
        "Buscando oponente con " .. (itemType and itemType.displayName or selectedItem) .. "...",
        3
    )

    return true
end

runtimeState.zlChat = Instance.new("ScreenGui", game.CoreGui)

runtimeState.zlChat.Name = "ZLChat"
runtimeState.zlChat.ResetOnSpawn = false
runtimeState.zlChat.IgnoreGuiInset = true

runtimeState.pvPFinderButton = Instance.new("TextButton")

runtimeState.pvPFinderButton.Size = UDim2.new(0, 100, 0, 39)
runtimeState.pvPFinderButton.Position = UDim2.new(0.5, -5, 0, 10)
runtimeState.pvPFinderButton.Text = "pf"
runtimeState.pvPFinderButton.TextSize = 14
runtimeState.pvPFinderButton.Font = Enum.Font.GothamBold
runtimeState.pvPFinderButton.TextColor3 = Color3.fromRGB(255, 100, 100)
runtimeState.pvPFinderButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
runtimeState.pvPFinderButton.BackgroundTransparency = 0.25
runtimeState.pvPFinderButton.BorderSizePixel = 1
runtimeState.pvPFinderButton.Parent = runtimeState.zlChat
runtimeState.pvPFinderButton.Visible = false

runtimeState.uiCorner = Instance.new("UICorner")

runtimeState.uiCorner.CornerRadius = UDim.new(0, 30)
runtimeState.uiCorner.Parent = runtimeState.pvPFinderButton

runtimeState.tradeFinderButton = Instance.new("TextButton")

runtimeState.tradeFinderButton.Size = UDim2.new(0, 100, 0, 39)
runtimeState.tradeFinderButton.Position = UDim2.new(0.5, 105, 0, 10)
runtimeState.tradeFinderButton.Text = "tf"
runtimeState.tradeFinderButton.TextSize = 14
runtimeState.tradeFinderButton.Font = Enum.Font.GothamBold
runtimeState.tradeFinderButton.TextColor3 = Color3.fromRGB(100, 200, 255)
runtimeState.tradeFinderButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
runtimeState.tradeFinderButton.BackgroundTransparency = 0.25
runtimeState.tradeFinderButton.BorderSizePixel = 1
runtimeState.tradeFinderButton.Parent = runtimeState.zlChat
runtimeState.tradeFinderButton.Visible = false

runtimeState.uiCorner2 = Instance.new("UICorner")

runtimeState.uiCorner2.CornerRadius = UDim.new(0, 30)
runtimeState.uiCorner2.Parent = runtimeState.tradeFinderButton

runtimeState.parent16 = Instance.new("Frame")

runtimeState.parent16.Size = UDim2.new(0, 340, 0, 200)
runtimeState.parent16.Position = UDim2.new(0.5, -170, 0, 54)
runtimeState.parent16.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
runtimeState.parent16.BackgroundTransparency = 0.25
runtimeState.parent16.BorderSizePixel = 0
runtimeState.parent16.Visible = false
runtimeState.parent16.Parent = runtimeState.zlChat

runtimeState.parent17 = Instance.new("ScrollingFrame")

runtimeState.parent17.Size = UDim2.new(1, -10, 1, -45)
runtimeState.parent17.Position = UDim2.new(0, 5, 0, 5)
runtimeState.parent17.CanvasSize = UDim2.new(0, 0, 0, 0)
runtimeState.parent17.ScrollBarThickness = 3
runtimeState.parent17.BackgroundTransparency = 1
runtimeState.parent17.BorderSizePixel = 0
runtimeState.parent17.AutomaticCanvasSize = Enum.AutomaticSize.Y
runtimeState.parent17.ScrollingDirection = Enum.ScrollingDirection.Y
runtimeState.parent17.Parent = runtimeState.parent16

runtimeState.uiListLayout = Instance.new("UIListLayout")

runtimeState.uiListLayout.Padding = UDim.new(0, 3)
runtimeState.uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
runtimeState.uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
runtimeState.uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
runtimeState.uiListLayout.Parent = runtimeState.parent17

runtimeState.textBox = Instance.new("TextBox")

runtimeState.textBox.Size = UDim2.new(1, -65, 0, 35)
runtimeState.textBox.Position = UDim2.new(0, 5, 1, -40)
runtimeState.textBox.PlaceholderText = "Message..."
runtimeState.textBox.Text = ""
runtimeState.textBox.TextSize = 12
runtimeState.textBox.TextColor3 = Color3.new(1, 1, 1)
runtimeState.textBox.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
runtimeState.textBox.BorderSizePixel = 0
runtimeState.textBox.ClearTextOnFocus = false
runtimeState.textBox.Parent = runtimeState.parent16

runtimeState.sendButton = Instance.new("TextButton")

runtimeState.sendButton.Size = UDim2.new(0, 55, 0, 35)
runtimeState.sendButton.Position = UDim2.new(1, -60, 1, -40)
runtimeState.sendButton.Text = "Send"
runtimeState.sendButton.TextSize = 12
runtimeState.sendButton.TextColor3 = Color3.new(1, 1, 1)
runtimeState.sendButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
runtimeState.sendButton.BorderSizePixel = 0
runtimeState.sendButton.Parent = runtimeState.parent16
showNotification = function(title, message, duration)
    runtimeState.StarterGui:SetCore("SendNotification", {
        Title = title,
        Text = message,
        Duration = duration or 5,
    })
end

runtimeState.isInterfacePaused = false

runtimeState.parent18 = Instance.new("TextButton")

runtimeState.parent18.Size = UDim2.new(0, 40, 0, 39)
runtimeState.parent18.Position = UDim2.new(0.5, 215, 0, 10)
runtimeState.parent18.Text = "⏸"
runtimeState.parent18.TextSize = 16
runtimeState.parent18.Font = Enum.Font.GothamBold
runtimeState.parent18.TextColor3 = Color3.fromRGB(255, 215, 0)
runtimeState.parent18.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
runtimeState.parent18.BackgroundTransparency = 0.25
runtimeState.parent18.BorderSizePixel = 1
runtimeState.parent18.Parent = runtimeState.zlChat
runtimeState.parent18.Visible = false

runtimeState.uiCorner3 = Instance.new("UICorner")

runtimeState.uiCorner3.CornerRadius = UDim.new(0, 30)
runtimeState.uiCorner3.Parent = runtimeState.parent18

runtimeState.parent18.MouseButton1Click:Connect(function()
    runtimeState.isInterfacePaused = not runtimeState.isInterfacePaused

    local text = runtimeState.isInterfacePaused and "▶"

    runtimeState.parent18.Text = text or "⏸"
    runtimeState.parent18.TextColor3 = runtimeState.isInterfacePaused
            and Color3.fromRGB(100, 255, 100)
        or Color3.fromRGB(255, 215, 0)

    if not runtimeState.isInterfacePaused then
        task.spawn(function()
            if runtimeState.isPvpFinderOpen and updatePlayersListIncremental then
                updatePlayersListIncremental()
            end

            if runtimeState.isTradeFinderOpen and updateTradePlayersListIncremental then
                updateTradePlayersListIncremental()
            end
        end)
    end
end)

-- ============================================================
-- RELOAD BUTTON (movable) — unload then bring the script back up
-- ============================================================
runtimeState.unloadZLFinder = function(fullDestroy)
    -- stop reconnect storms first
    runtimeState._unloading = true
    runtimeState.isReconnecting = false
    runtimeState.reconnectAttempts = 99 -- block attemptReconnect

    -- close websocket
    pcall(function()
        if runtimeState.socketConnection then
            if runtimeState.socketConnection.Close then
                runtimeState.socketConnection:Close()
            elseif runtimeState.socketConnection.close then
                runtimeState.socketConnection:close()
            end
        end
    end)
    runtimeState.socketConnection = nil
    runtimeState.isSocketConnected = false
    runtimeState.isSocketAuthenticated = false
    runtimeState.isMatchmakingActive = false
    runtimeState.isMainMenuOpen = false
    runtimeState.isPvpFinderOpen = false
    runtimeState.isTradeFinderOpen = false
    runtimeState.isItemSelectionOpen = false
    runtimeState.isLeaderboardOpen = false
    runtimeState.isPremiumWindowOpen = false

    -- close open windows (keep main chrome + reload button unless fullDestroy)
    for _, key in ipairs({"parent11", "parent12", "parent13", "parent14", "parent15", "parent16", "parent37"}) do
        pcall(function()
            local f = runtimeState[key]
            if f and f.Destroy then
                f:Destroy()
            end
            runtimeState[key] = nil
        end)
    end

    if fullDestroy then
        pcall(function()
            if runtimeState.zlChat then
                runtimeState.zlChat:Destroy()
            end
        end)
        runtimeState.zlChat = nil

        pcall(function()
            if runtimeState.reloadGui then
                runtimeState.reloadGui:Destroy()
            end
        end)
        runtimeState.reloadGui = nil

        pcall(function()
            local core = game:GetService("CoreGui")
            for _, name in ipairs({"ZLChat", "ZLFinderReloadBtn"}) do
                local old = core:FindFirstChild(name)
                if old then old:Destroy() end
            end
            local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
            if pg then
                for _, name in ipairs({"ZLChat", "ZLFinderReloadBtn"}) do
                    local old = pg:FindFirstChild(name)
                    if old then old:Destroy() end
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

runtimeState.reloadZLFinder = function()
    if runtimeState._reloadInProgress then
        return
    end
    runtimeState._reloadInProgress = true

    pcall(function()
        if showNotification then
            showNotification("🔄 Reload", "Refreshing connection & UI...", 2)
        end
    end)

    -- Soft unload: kill socket + open windows, keep main buttons + Reload button
    pcall(function()
        runtimeState.unloadZLFinder(false)
    end)
    task.wait(0.15)

    -- allow connections again
    runtimeState._unloading = false
    runtimeState.isReconnecting = false
    runtimeState.reconnectAttempts = 0
    runtimeState.isMatchmakingActive = false

    local reloaded = false

    -- Soft reload (always works — script still in memory)
    pcall(function()
        if type(runtimeState.connectSocket) == "function" then
            local ok = runtimeState.connectSocket()
            if ok ~= false then
                reloaded = true
            end
        end
    end)

    pcall(function()
        if type(updateConnectionStatus) == "function" then
            updateConnectionStatus(
                runtimeState.isSocketConnected and runtimeState.isSocketAuthenticated,
                nil,
                false
            )
        end
    end)

    -- Refresh open list UIs if they exist
    pcall(function()
        if runtimeState.isPvpFinderOpen and type(updatePlayersListIncremental) == "function" then
            updatePlayersListIncremental()
        end
        if runtimeState.isTradeFinderOpen and type(updateTradePlayersListIncremental) == "function" then
            updateTradePlayersListIncremental()
        end
    end)

    -- Optional hard re-exec if user configured source/url/file
    if not reloaded then
        pcall(function()
            if getgenv and type(getgenv().__ZL_FINDER_SOURCE) == "string" and #getgenv().__ZL_FINDER_SOURCE > 50 then
                runtimeState.unloadZLFinder(true)
                task.wait(0.2)
                local fn = loadstring(getgenv().__ZL_FINDER_SOURCE)
                if fn then task.spawn(fn); reloaded = true end
            end
        end)
    end
    if not reloaded then
        pcall(function()
            local url = getgenv and getgenv().__ZL_FINDER_URL
            if type(url) == "string" and #url > 8 then
                local body = nil
                if request then
                    local res = request({ Url = url, Method = "GET" })
                    body = res and (res.Body or res.body)
                end
                if not body then
                    pcall(function() body = game:HttpGet(url) end)
                end
                if body and #body > 50 then
                    runtimeState.unloadZLFinder(true)
                    task.wait(0.2)
                    local fn = loadstring(body)
                    if fn then task.spawn(fn); reloaded = true end
                end
            end
        end)
    end
    if not reloaded then
        pcall(function()
            local candidates = {
                getgenv and getgenv().__ZL_FINDER_FILE,
                "Zl finder no cooldown.txt",
                "ZL finder no cooldown.txt",
                "zl_finder.txt",
                "ZLFinder.lua",
            }
            for _, pathName in ipairs(candidates) do
                if type(pathName) == "string" and pathName ~= "" then
                    local okFile = false
                    pcall(function()
                        if isfile and isfile(pathName) then okFile = true end
                    end)
                    if okFile then
                        local body = readfile(pathName)
                        if body and #body > 50 then
                            runtimeState.unloadZLFinder(true)
                            task.wait(0.2)
                            local fn = loadstring(body)
                            if fn then task.spawn(fn); reloaded = true; break end
                        end
                    end
                end
            end
        end)
    end

    if reloaded then
        pcall(function()
            if showNotification then
                showNotification("✅ Reloaded", "Fasces Hub refreshed", 3)
            end
        end)
    else
        pcall(function()
            if showNotification then
                showNotification(
                    "⚠️ Partial reload",
                    "UI kept. Socket may still be down — tap Reload again or check connection.",
                    4,
                    true
                )
            end
        end)
    end

    runtimeState._reloadInProgress = false
end


-- ============================================================
-- SPAM RELOAD + ANTI WEBSOCKET DISCONNECT
-- ============================================================
runtimeState.spamReloadUntilFixed = false
runtimeState.antiWebSocketEnabled = false
runtimeState._spamReloadToken = 0
runtimeState._antiWsToken = 0
runtimeState._lastWsPingAt = 0

runtimeState.isWsHealthy = function()
    return runtimeState.isSocketConnected == true
        and runtimeState.isSocketAuthenticated == true
        and runtimeState.socketConnection ~= nil
end

runtimeState.sendWsKeepAlive = function()
    local sock = runtimeState.socketConnection
    if not sock then return false end
    local ok = false
    pcall(function()
        local Send = sock.Send or sock.send
        if not Send then return end
        -- only valid channel subscribe (unknown types can error the socket)
        Send(sock, HttpService:JSONEncode({
            type = "subscribe",
            channels = { "duels", "trades" },
        }))
        ok = true
    end)
    runtimeState._lastWsPingAt = os.clock()
    return ok
end

runtimeState.startSpamReloadUntilFixed = function()
    if runtimeState.spamReloadUntilFixed then
        return
    end
    runtimeState.spamReloadUntilFixed = true
    runtimeState._spamReloadToken = (runtimeState._spamReloadToken or 0) + 1
    local token = runtimeState._spamReloadToken

    pcall(function()
        if showNotification then
            showNotification("🔁 Spam Reload", "Reloading until WebSocket is fixed...", 3)
        end
    end)

    task.spawn(function()
        local tries = 0
        while runtimeState.spamReloadUntilFixed and token == runtimeState._spamReloadToken do
            if runtimeState._unloading then
                break
            end
            if runtimeState.isWsHealthy() then
                runtimeState.spamReloadUntilFixed = false
                pcall(function()
                    if showNotification then
                        showNotification("✅ Fixed", "WebSocket connected & authenticated", 3)
                    end
                end)
                pcall(function()
                    if runtimeState._refreshMiniMenu then
                        runtimeState._refreshMiniMenu()
                    end
                end)
                break
            end

            tries += 1
            -- soft reload / reconnect without tearing the whole UI down every tick
            pcall(function()
                runtimeState._unloading = false
                runtimeState.isReconnecting = false
                -- don't permanently block reconnect during spam fix
                if (runtimeState.reconnectAttempts or 0) >= 3 then
                    runtimeState.reconnectAttempts = 0
                end
                if type(runtimeState.reloadZLFinder) == "function" then
                    runtimeState.reloadZLFinder()
                elseif type(runtimeState.connectSocket) == "function" then
                    runtimeState.connectSocket()
                end
            end)

            -- backoff so we don't hammer the server into another disconnect
            local waitTime = math.clamp(0.8 + (tries * 0.15), 0.8, 3.5)
            task.wait(waitTime)
        end
        runtimeState.spamReloadUntilFixed = false
        pcall(function()
            if runtimeState._refreshMiniMenu then
                runtimeState._refreshMiniMenu()
            end
        end)
    end)
end

runtimeState.stopSpamReloadUntilFixed = function()
    runtimeState.spamReloadUntilFixed = false
    runtimeState._spamReloadToken = (runtimeState._spamReloadToken or 0) + 1
    pcall(function()
        if showNotification then
            showNotification("⏹ Spam Reload", "Stopped", 2)
        end
    end)
    pcall(function()
        if runtimeState._refreshMiniMenu then
            runtimeState._refreshMiniMenu()
        end
    end)
end

-- ============================================================
-- SPAM POST BRAINROT (3x post -> reload ZL -> loop)
-- ============================================================
-- ===== AUTO SEND DUELS (Dragon / Garama / Practice) =====
runtimeState._autoSend = {
    active = false,
    mode = nil, -- "dragon" | "garama" | "practice"
    includeMutatedGarama = true,
    includeColoredGarama = true,
    token = 0,
    sent = {}, -- [userId] = tick()
    offGui = nil,
    cooldown = 2.2,
}

runtimeState._autoSendNameHas = function(listing, needles)
    local a = string.lower(tostring(listing.animal or ""))
    local d = string.lower(tostring(listing.animalDisplayName or ""))
    for _, n in ipairs(needles) do
        local ln = string.lower(n)
        if string.find(a, ln, 1, true) or string.find(d, ln, 1, true) then
            return true
        end
    end
    return false
end

runtimeState._autoSendIsDragon = function(listing)
    return runtimeState._autoSendNameHas(listing, {
        "dragon cannelloni",
        "dragoncannelloni",
        "cannelloni",
    })
end

runtimeState._autoSendIsGarama = function(listing)
    if not runtimeState._autoSendNameHas(listing, { "garama" }) then
        return false
    end
    local mut = string.lower(tostring(listing.mutation or "none"))
    -- base only
    if mut == "none" or mut == "" then
        return true
    end
    -- mutated
    if not runtimeState._autoSend.includeMutatedGarama then
        return false
    end
    -- colored mutations (common color-ish names)
    local colored = {
        rainbow = true, gold = true, golden = true, diamond = true,
        galaxy = true, lava = true, crystal = true, radioactive = true,
        cursed = true, cyber = true, divine = true, yinyang = true,
        ["yin yang"] = true, blood = true, neon = true, emerald = true,
        ruby = true, sapphire = true, purple = true, blue = true,
        red = true, green = true, pink = true, orange = true,
    }
    if colored[mut] then
        return runtimeState._autoSend.includeColoredGarama ~= false
    end
    -- other mutations allowed if mutated toggle on
    return true
end

runtimeState._autoSendIsPractice = function(listing)
    local gen = listing.genValue
    if gen == nil and listing.genText then
        gen = runtimeState.parseGenerationAmount(listing.genText)
    end
    gen = tonumber(gen) or 0
    return gen >= 1 and gen <= 250
end

runtimeState._showAutoSendOffButton = function()
    pcall(function()
        if runtimeState._autoSend.offGui then
            runtimeState._autoSend.offGui:Destroy()
        end
    end)
    local gui = Instance.new("ScreenGui")
    gui.Name = "FUA8AutoSendOff"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 101
    pcall(function() gui.Parent = game:GetService("CoreGui") end)
    if not gui.Parent and LocalPlayer then
        pcall(function() gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end)
    end
    runtimeState._autoSend.offGui = gui

    local btn = Instance.new("TextButton")
    btn.Name = "OffBtn"
    btn.AnchorPoint = Vector2.new(0.5, 0)
    -- offset so it does not overlap Spam Post OFF button
    btn.Size = UDim2.new(0, 150, 0, 34)
    btn.Position = UDim2.new(0.5, 0, 0, 54)
    btn.BackgroundColor3 = Color3.fromRGB(130, 50, 180)
    btn.Text = "STOP AUTO SEND"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBlack
    btn.TextSize = 13
    btn.ZIndex = 10000
    btn.Parent = gui
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 10)
    c.Parent = btn
    local st = Instance.new("UIStroke")
    st.Color = Color3.fromRGB(220, 180, 255)
    st.Thickness = 1.2
    st.Transparency = 0.3
    st.Parent = btn
    btn.MouseButton1Click:Connect(function()
        runtimeState.stopAutoSend()
    end)
end

runtimeState.stopAutoSend = function(silent)
    if not runtimeState._autoSend then
        runtimeState._autoSend = { active = false, token = 0, sent = {}, cooldown = 2.2 }
    end
    local wasActive = runtimeState._autoSend.active
    runtimeState._autoSend.active = false
    runtimeState._autoSend.token = (runtimeState._autoSend.token or 0) + 1
    pcall(function()
        if runtimeState._autoSend.offGui then
            runtimeState._autoSend.offGui:Destroy()
        end
    end)
    runtimeState._autoSend.offGui = nil
    if wasActive and not silent and showNotification then
        showNotification("Auto Send", "Stopped", 2)
    end
end

runtimeState.startAutoSend = function(mode)
    if not runtimeState.requireFascesAccess() then return end
    if mode ~= "dragon" and mode ~= "garama" and mode ~= "practice" then
        return
    end
    if not runtimeState._autoSend then
        runtimeState._autoSend = {
            active = false,
            mode = nil,
            includeMutatedGarama = true,
            includeColoredGarama = true,
            token = 0,
            sent = {},
            offGui = nil,
            cooldown = 2.2,
        }
    end
    -- stop previous without noisy "Stopped" toast
    runtimeState.stopAutoSend(true)

    runtimeState._autoSend.active = true
    runtimeState._autoSend.mode = mode
    runtimeState._autoSend.token = (runtimeState._autoSend.token or 0) + 1
    local token = runtimeState._autoSend.token
    runtimeState._autoSend.sent = runtimeState._autoSend.sent or {}
    runtimeState._showAutoSendOffButton()

    local label = mode == "dragon" and "Dragon Cannelloni"
        or mode == "garama" and "Garama"
        or "Practice ($1–250/s)"
    if showNotification then
        showNotification("Auto Send ON", label, 3)
    end

    task.spawn(function()
        while runtimeState._autoSend.active and token == runtimeState._autoSend.token do
            if not runtimeState.hasFascesAccess() then runtimeState.stopAutoSend(true); break end
            local list = runtimeState.pvpListings or {}
            for _, listing in ipairs(list) do
                if not runtimeState._autoSend.active or token ~= runtimeState._autoSend.token then
                    break
                end
                if not listing or not listing.username then
                    continue
                end
                -- never duel yourself
                if string.lower(tostring(listing.username)) == string.lower(LocalPlayer.Name) then
                    continue
                end
                if runtimeState.isPlayerBlocked and runtimeState.isPlayerBlocked(listing.username) then
                    continue
                end

                local match = false
                if mode == "dragon" then
                    match = runtimeState._autoSendIsDragon(listing)
                elseif mode == "garama" then
                    match = runtimeState._autoSendIsGarama(listing)
                elseif mode == "practice" then
                    match = runtimeState._autoSendIsPractice(listing)
                end
                if not match then
                    continue
                end

                local uid = tonumber(listing.userId)
                local key = uid and ("id:" .. tostring(uid)) or ("name:" .. string.lower(listing.username))
                local last = runtimeState._autoSend.sent[key] or 0
                if tick() - last < 45 then
                    continue -- don't spam same person
                end

                runtimeState._autoSend.sent[key] = tick()
                pcall(function()
                    if type(runtimeState.sendDuelInvitationOptimized) == "function" then
                        runtimeState.sendDuelInvitationOptimized(uid, listing.username)
                    end
                end)
                task.wait(runtimeState._autoSend.cooldown or 2.2)
            end
            task.wait(1.5)
        end
    end)
end

runtimeState.openAutoSendGui = function()
    if not runtimeState.requireFascesAccess() then return end
    -- close existing
    pcall(function()
        for _, name in ipairs({"FUA8AutoSendPick", "FUA8PostSpamPick"}) do
            local g = game:GetService("CoreGui"):FindFirstChild(name)
            if g then g:Destroy() end
            if runtimeState.zlChat then
                local g2 = runtimeState.zlChat:FindFirstChild(name)
                if g2 then g2:Destroy() end
            end
        end
    end)

    local gui = Instance.new("ScreenGui")
    gui.Name = "FUA8AutoSendPick"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 100
    if runtimeState.zlChat then
        gui.Parent = runtimeState.zlChat
    else
        pcall(function() gui.Parent = game:GetService("CoreGui") end)
        if not gui.Parent and LocalPlayer then
            pcall(function() gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end)
        end
    end

    local backdrop = Instance.new("Frame")
    backdrop.Size = UDim2.new(1, 0, 1, 0)
    backdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    backdrop.BackgroundTransparency = 0.45
    backdrop.BorderSizePixel = 0
    backdrop.Parent = gui

    local panel = Instance.new("Frame")
    panel.AnchorPoint = Vector2.new(0.5, 0.5)
    panel.Size = UDim2.new(0, 320, 0, 360)
    panel.Position = UDim2.new(0.5, 0, 0.5, 0)
    panel.BackgroundColor3 = Color3.fromRGB(32, 24, 42)
    panel.BorderSizePixel = 0
    panel.Parent = gui
    local pc = Instance.new("UICorner")
    pc.CornerRadius = UDim.new(0, 14)
    pc.Parent = panel
    local ps = Instance.new("UIStroke")
    ps.Color = Color3.fromRGB(214, 174, 83)
    ps.Thickness = 1.8
    ps.Transparency = 0.2
    ps.Parent = panel

    local accent = Instance.new("Frame")
    accent.Size = UDim2.new(1, 0, 0, 4)
    accent.BackgroundColor3 = Color3.fromRGB(214, 174, 83)
    accent.BorderSizePixel = 0
    accent.Parent = panel

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -48, 0, 28)
    title.Position = UDim2.new(0, 14, 0, 14)
    title.BackgroundTransparency = 1
    title.Text = "🎯 Auto Send Duels"
    title.TextColor3 = Color3.fromRGB(230, 200, 255)
    title.Font = Enum.Font.GothamBlack
    title.TextSize = 16
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = panel

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 28, 0, 28)
    closeBtn.Position = UDim2.new(1, -38, 0, 12)
    closeBtn.BackgroundColor3 = Color3.fromRGB(140, 40, 50)
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 13
    closeBtn.Parent = panel
    local cxc = Instance.new("UICorner")
    cxc.CornerRadius = UDim.new(0, 8)
    cxc.Parent = closeBtn
    closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, -28, 0, 18)
    sub.Position = UDim2.new(0, 14, 0, 44)
    sub.BackgroundTransparency = 1
    sub.Text = "Auto-duel matching listings (duels only)"
    sub.TextColor3 = Color3.fromRGB(180, 160, 210)
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 12
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.Parent = panel

    local function modeBtn(text, y, color, mode)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, -28, 0, 42)
        b.Position = UDim2.new(0, 14, 0, y)
        b.BackgroundColor3 = color
        b.Text = text
        b.TextColor3 = Color3.fromRGB(255, 255, 255)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 14
        b.Parent = panel
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 10)
        c.Parent = b
        b.MouseButton1Click:Connect(function()
            gui:Destroy()
            runtimeState.startAutoSend(mode)
        end)
        return b
    end

    modeBtn("🐉  Dragon Cannelloni", 72, Color3.fromRGB(160, 50, 60), "dragon")
    modeBtn("🟣  Garama (base + options)", 122, Color3.fromRGB(110, 60, 170), "garama")
    modeBtn("🎯  Practice Duel  ($1–250/s)", 172, Color3.fromRGB(40, 110, 90), "practice")

    -- Garama options
    local optTitle = Instance.new("TextLabel")
    optTitle.Size = UDim2.new(1, -28, 0, 18)
    optTitle.Position = UDim2.new(0, 14, 0, 226)
    optTitle.BackgroundTransparency = 1
    optTitle.Text = "Garama options"
    optTitle.TextColor3 = Color3.fromRGB(200, 180, 230)
    optTitle.Font = Enum.Font.GothamBold
    optTitle.TextSize = 12
    optTitle.TextXAlignment = Enum.TextXAlignment.Left
    optTitle.Parent = panel

    local function toggleRow(label, y, get, set)
        local row = Instance.new("TextButton")
        row.Size = UDim2.new(1, -28, 0, 32)
        row.Position = UDim2.new(0, 14, 0, y)
        row.BackgroundColor3 = Color3.fromRGB(45, 36, 58)
        row.Text = ""
        row.Parent = panel
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 8)
        c.Parent = row
        local t = Instance.new("TextLabel")
        t.Size = UDim2.new(1, -16, 1, 0)
        t.Position = UDim2.new(0, 10, 0, 0)
        t.BackgroundTransparency = 1
        t.Font = Enum.Font.Gotham
        t.TextSize = 13
        t.TextXAlignment = Enum.TextXAlignment.Left
        t.TextColor3 = Color3.fromRGB(255, 255, 255)
        t.Parent = row
        local function refresh()
            t.Text = (get() and "✅  " or "⬜  ") .. label
        end
        refresh()
        row.MouseButton1Click:Connect(function()
            set(not get())
            refresh()
        end)
    end

    toggleRow("Include mutated Garama", 248, function()
        return runtimeState._autoSend.includeMutatedGarama ~= false
    end, function(v)
        runtimeState._autoSend.includeMutatedGarama = v
    end)

    toggleRow("Include colored Garama", 286, function()
        return runtimeState._autoSend.includeColoredGarama ~= false
    end, function(v)
        runtimeState._autoSend.includeColoredGarama = v
    end)

    if runtimeState._autoSend.active then
        local stop = Instance.new("TextButton")
        stop.Size = UDim2.new(1, -28, 0, 32)
        stop.Position = UDim2.new(0, 14, 1, -44)
        stop.BackgroundColor3 = Color3.fromRGB(160, 40, 50)
        stop.Text = "STOP AUTO SEND"
        stop.TextColor3 = Color3.fromRGB(255, 255, 255)
        stop.Font = Enum.Font.GothamBlack
        stop.TextSize = 13
        stop.Parent = panel
        local sc = Instance.new("UICorner")
        sc.CornerRadius = UDim.new(0, 8)
        sc.Parent = stop
        stop.MouseButton1Click:Connect(function()
            runtimeState.stopAutoSend()
            gui:Destroy()
        end)
    end
end

-- Register global unload so next inject / reload can clean up
pcall(function()
    if getgenv then
        getgenv().__ZL_FINDER_UNLOAD = runtimeState.unloadZLFinder
        getgenv().__ZL_FINDER_RELOAD = runtimeState.reloadZLFinder
        getgenv().__ZL_FINDER_RUNNING = true
    end
end)

-- Floating movable Mini Menu (Reload / Spam Reload / Anti WebSocket)
do
    local reloadGui = Instance.new("ScreenGui")
    reloadGui.Name = "ZLFinderReloadBtn"
    reloadGui.ResetOnSpawn = false
    reloadGui.IgnoreGuiInset = true
    pcall(function()
        reloadGui.Parent = game:GetService("CoreGui")
    end)
    if not reloadGui.Parent then
        pcall(function()
            reloadGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
        end)
    end
    runtimeState.reloadGui = reloadGui
    -- Hidden: tools live inside FUA8 Settings (E GUI only)
    reloadGui.Enabled = false

    local root = Instance.new("Frame")
    root.Name = "MiniRoot"
    root.Size = UDim2.new(0, 150, 0, 36)
    root.Position = UDim2.new(0.5, 265, 0, 10)
    root.BackgroundTransparency = 1
    root.ZIndex = 3000
    root.Parent = reloadGui

    local btn = Instance.new("TextButton")
    btn.Name = "MiniMenuButton"
    btn.Size = UDim2.new(0, 110, 0, 36)
    btn.Position = UDim2.new(0, 0, 0, 0)
    btn.Text = "ZL Menu"
    btn.TextSize = 13
    btn.Font = Enum.Font.GothamBold
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.BackgroundColor3 = Color3.fromRGB(40, 120, 220)
    btn.BackgroundTransparency = 0.12
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    btn.ZIndex = 3001
    btn.Parent = root

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = btn

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(120, 180, 255)
    stroke.Thickness = 1.2
    stroke.Transparency = 0.35
    stroke.Parent = btn

    local panel = Instance.new("Frame")
    panel.Name = "MiniPanel"
    panel.Size = UDim2.new(0, 200, 0, 150)
    panel.Position = UDim2.new(0, 0, 0, 42)
    panel.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
    panel.BackgroundTransparency = 0.08
    panel.BorderSizePixel = 0
    panel.Visible = false
    panel.ZIndex = 3002
    panel.Parent = root

    local panelCorner = Instance.new("UICorner")
    panelCorner.CornerRadius = UDim.new(0, 10)
    panelCorner.Parent = panel

    local panelStroke = Instance.new("UIStroke")
    panelStroke.Color = Color3.fromRGB(80, 80, 100)
    panelStroke.Thickness = 1
    panelStroke.Transparency = 0.3
    panelStroke.Parent = panel

    local list = Instance.new("UIListLayout")
    list.Padding = UDim.new(0, 6)
    list.HorizontalAlignment = Enum.HorizontalAlignment.Center
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Parent = panel

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 8)
    pad.PaddingBottom = UDim.new(0, 8)
    pad.Parent = panel

    local function makeOpt(name, text, order, color)
        local b = Instance.new("TextButton")
        b.Name = name
        b.Size = UDim2.new(1, -16, 0, 32)
        b.BackgroundColor3 = color or Color3.fromRGB(40, 40, 48)
        b.BackgroundTransparency = 0.1
        b.BorderSizePixel = 0
        b.Text = text
        b.TextColor3 = Color3.fromRGB(240, 240, 245)
        b.TextSize = 12
        b.Font = Enum.Font.GothamBold
        b.AutoButtonColor = false
        b.ZIndex = 3003
        b.LayoutOrder = order
        b.Parent = panel
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 8)
        c.Parent = b
        return b
    end

    local optReload = makeOpt("OptReload", "Reload once", 1, Color3.fromRGB(40, 120, 220))
    local optSpam = makeOpt("OptSpam", "Spam reload till fixed: OFF", 2, Color3.fromRGB(75, 75, 90))

    local function refreshMiniMenu()
        if runtimeState.spamReloadUntilFixed then
            optSpam.Text = "Spam reload till fixed: ON"
            optSpam.BackgroundColor3 = Color3.fromRGB(200, 140, 30)
        else
            optSpam.Text = "Spam reload till fixed: OFF"
            optSpam.BackgroundColor3 = Color3.fromRGB(75, 75, 90)
        end
        if runtimeState.isWsHealthy and runtimeState.isWsHealthy() then
            btn.BackgroundColor3 = Color3.fromRGB(40, 150, 90)
            stroke.Color = Color3.fromRGB(120, 255, 180)
        else
            btn.BackgroundColor3 = Color3.fromRGB(40, 120, 220)
            stroke.Color = Color3.fromRGB(120, 180, 255)
        end
    end
    runtimeState._refreshMiniMenu = refreshMiniMenu
    refreshMiniMenu()

    optReload.MouseButton1Click:Connect(function()
        task.spawn(function()
            if type(runtimeState.reloadZLFinder) == "function" then
                runtimeState.reloadZLFinder()
            end
            refreshMiniMenu()
        end)
    end)

    optSpam.MouseButton1Click:Connect(function()
        if runtimeState.spamReloadUntilFixed then
            runtimeState.stopSpamReloadUntilFixed()
        else
            runtimeState.startSpamReloadUntilFixed()
        end
        refreshMiniMenu()
    end)

    local menuOpen = false
    local function toggleMenu()
        menuOpen = not menuOpen
        panel.Visible = menuOpen
        btn.Text = menuOpen and "ZL Menu ▲" or "ZL Menu"
    end

    -- Drag whole root; click opens menu
    local dragging = false
    local dragMoved = false
    local dragStart = nil
    local startPos = nil
    local DRAG_THRESHOLD = 8

    btn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragMoved = false
            dragStart = input.Position
            startPos = root.Position
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if not dragging then return end
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            local delta = input.Position - dragStart
            if delta.Magnitude > DRAG_THRESHOLD then
                dragMoved = true
            end
            if dragMoved then
                root.Position = UDim2.new(
                    startPos.X.Scale,
                    startPos.X.Offset + delta.X,
                    startPos.Y.Scale,
                    startPos.Y.Offset + delta.Y
                )
            end
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if not dragging then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            local wasDrag = dragMoved
            dragging = false
            if not wasDrag then
                toggleMenu()
            end
            task.delay(0.05, function()
                dragMoved = false
            end)
        end
    end)

    -- live status tint
    task.spawn(function()
        while reloadGui and reloadGui.Parent do
            pcall(refreshMiniMenu)
            task.wait(2)
        end
    end)
end

runtimeState.aquaticSettings = {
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
    YinYang = "rbxassetid://123280721293513",
}
runtimeState.skinsSettings = {
    skins = nil,
    timestamp = 0,
}

runtimeState.saveOwnedSkinCache = function(skins)
    if not writefile then
        return
    end

    pcall(function()
        writefile("ZLChat_Skins.txt", HttpService:JSONEncode(skins))
    end)
end
runtimeState.loadOwnedSkinCache = function()
    if not readfile or not isfile then
        return nil
    end

    local ok5, result22 = pcall(function()
        if isfile("ZLChat_Skins.txt") then
            return HttpService:JSONDecode(readfile("ZLChat_Skins.txt"))
        end

        return nil
    end)

    if not ok5 or type(result22) ~= "table" then
        return nil
    end

    return result22
end
runtimeState.prepareSettingsForSkinScan = function()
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
runtimeState.scanOwnedSkinButtons = function(container)
    local entries4 = {}
    local entries5 = {}

    for _5, descendant in ipairs(container:GetDescendants()) do
        if descendant:IsA("ImageButton") then
            if runtimeState.aquaticSettings[descendant.Name] and not entries5[descendant.Name] then
                entries5[descendant.Name] = true

                local Locked = descendant:FindFirstChild("Locked", true)

                if Locked == nil or Locked.Visible ~= true then
                    table.insert(entries4, {
                        name = descendant.Name,
                        image = runtimeState.aquaticSettings[descendant.Name],
                    })
                end
            end
        end
    end

    return entries4
end

getPlayerOwnedSkinsFromGUI = function(forceRefresh)
    if
        not forceRefresh
        and runtimeState.skinsSettings.skins
        and tick() - runtimeState.skinsSettings.timestamp < 300
    then
        return runtimeState.skinsSettings.skins
    end

    if not forceRefresh and not runtimeState.skinsSettings.skins then
        local skins2 = runtimeState.loadOwnedSkinCache()

        if skins2 then
            print("[Skins] Cargando desde archivo: " .. #skins2 .. " skins")
            runtimeState.skinsSettings.skins = skins2
            runtimeState.skinsSettings.timestamp = tick()

            return skins2
        end
    end

    local PlayerGui2 = LocalPlayer:FindFirstChild("PlayerGui")

    if not PlayerGui2 then
        return {}
    end

    local Settings3 = PlayerGui2:FindFirstChild("Settings")

    if not Settings3 then
        warn("[Skins] Settings no encontrado")

        return {}
    end

    local Settings22 = Settings3:FindFirstChild("Settings")

    if not Settings22 then
        warn("[Skins] Settings.Settings no encontrado")

        return {}
    end

    local isEnabled5 = false
    local result222, result23, result24 = ipairs(Settings22:GetDescendants())
    local generalizedIterator = createGeneralizedIterator(result222, result23, result24)

    while true do
        local result25 = table.pack(generalizedIterator())

        if not result25[1] then
            break
        end

        local result26 = result25[3]

        if result26:IsA("ImageButton") and runtimeState.aquaticSettings[result26.Name] then
            isEnabled5 = true

            break
        end
    end

    local skins3

    if isEnabled5 then
        skins3 = runtimeState.scanOwnedSkinButtons(Settings22)
    else
        local Visible = Settings22.Visible
        local Position = Settings22.Position
        local BackgroundTransparency = Settings22.BackgroundTransparency

        pcall(function()
            Settings22.Position = UDim2.new(0, 0, 0, -10000)
            Settings22.BackgroundTransparency = 1
        end)

        local entries6 = {}
        local result27, result28, result29 = ipairs(Settings22:GetDescendants())

        for _6, value7 in result27, result28, result29 do
            if value7:IsA("GuiObject") and value7.Visible then
                pcall(function()
                    entries6[value7] = true
                    value7.Visible = false
                end)
            end
        end

        if not Visible then
            runtimeState.prepareSettingsForSkinScan()

            local counter3 = 0

            while counter3 < 0.01 do
                local counter4 = 0
                local result30, result31, result32 = ipairs(Settings22:GetDescendants())

                for _7, value8 in result30, result31, result32 do
                    if value8:IsA("ImageButton") and runtimeState.aquaticSettings[value8.Name] then
                        counter4 += 1
                    end
                end

                if counter4 >= 5 then
                    break
                end

                task.wait(0.02)
                counter3 += 0.01
            end
        end

        skins3 = runtimeState.scanOwnedSkinButtons(Settings22)

        if not Visible then
            runtimeState.prepareSettingsForSkinScan()
        end

        pcall(function()
            Settings22.Position = Position
            Settings22.BackgroundTransparency = BackgroundTransparency
        end)

        local result33, result34, result35 = pairs(entries6)

        for index in result33, result34, result35 do
            if index and index.Parent then
                pcall(function()
                    index.Visible = true
                end)
            end
        end
    end

    runtimeState.skinsSettings.skins = skins3
    runtimeState.skinsSettings.timestamp = tick()
    runtimeState.saveOwnedSkinCache(skins3)

    return skins3
end

task.spawn(function()
    task.wait(0.1)
    pcall(function()
        getPlayerOwnedSkinsFromGUI()
    end)
end)

runtimeState.collectOwnedGear = function()
    local entries7 = {}
    local entries8 = {}
    local santaSSleighSettings = {
        ["Santa's Sleigh"] = "rbxassetid://106575011463424",
        ["Cupid's Wings"] = "rbxassetid://125592127726740",
        ["Witch's Broom"] = "rbxassetid://118466141203194",
        Waverider = "rbxassetid://125399512921257",
        ["Radioactive Airstrike"] = "rbxassetid://73753077277254",
        ["Yin Yang Lamp"] = "rbxassetid://106398585307279",
        ["Demon's Head"] = "rbxassetid://98312790037177",
        ["Lava Blaster"] = "rbxassetid://204508521",
        ["Blackhole Bomb"] = "rbxassetid://27295735",
    }
    local Backpack = LocalPlayer:FindFirstChild("Backpack")

    if Backpack then
        for _8, child in ipairs(Backpack:GetChildren()) do
            local Name2 = child.Name

            if child:IsA("Tool") and santaSSleighSettings[Name2] and not entries8[Name2] then
                entries8[Name2] = true
                table.insert(entries7, {
                    name = Name2,
                    image = santaSSleighSettings[Name2],
                    type = "gear",
                })
            end
        end
    else
        print("⚠️ Backpack no encontrado")
    end

    local Character = LocalPlayer.Character

    if Character then
        for _9, child2 in ipairs(Character:GetChildren()) do
            local Name22 = child2.Name

            if child2:IsA("Tool") and santaSSleighSettings[Name22] and not entries8[Name22] then
                entries8[Name22] = true
                table.insert(entries7, {
                    name = Name22,
                    image = santaSSleighSettings[Name22],
                    type = "gear",
                })
                print("✅ Gear encontrado (Character):", Name22)
            end
        end
    end

    print("📊 Owned gears:", #entries7)

    return entries7
end
runtimeState.getListingCooldownDuration = function() return 60 end
runtimeState.canPublishListing = function()
    local remaining = math.max(0, math.ceil((runtimeState.nextListingAt or 0) - os.clock()))
    return remaining == 0, math.floor(remaining / 60), remaining % 60
end
runtimeState.tryBeginListing = function()
    local allowed, minutes, seconds = runtimeState.canPublishListing()
    if not allowed then
        showNotification("Posting cooldown", string.format("Wait %d:%02d before posting again.", minutes, seconds), 3)
        return false
    end
    -- Reserve before any yielding work; all six posting routes share this timer.
    runtimeState.nextListingAt = os.clock() + 60
    return true
end

runtimeState.ballSettings = {
    Ball = {
        Display = "Ball",
        Icon = "rbxassetid://140558017167121",
        Color = Color3.fromRGB(255, 255, 255),
    },
    Burger = {
        Display = "Burger",
        Icon = "rbxassetid://137182370107419",
        Color = Color3.fromRGB(232, 163, 61),
    },
    ["Job Application"] = {
        Display = "Job Application",
        Icon = "rbxassetid://88671921613505",
        Color = Color3.fromRGB(255, 255, 255),
    },
    ["Raining Money"] = {
        Display = "Raining Money",
        Icon = "rbxassetid://84915251413289",
        Color = Color3.fromRGB(71, 255, 86),
    },
    Sun = {
        Display = "Sun",
        Icon = "rbxassetid://129835149959879",
        Color = Color3.fromRGB(255, 200, 0),
    },
    Bull = {
        Display = "Bull",
        Icon = "rbxassetid://97258838600234",
        Color = Color3.fromRGB(171, 87, 57),
    },
    ["Spooky Skeleton"] = {
        Display = "Spooky Skeleton",
        Icon = "rbxassetid://91343515842591",
        Color = Color3.fromRGB(255, 255, 255),
    },
    ["Vampire Skeleton"] = {
        Display = "Vampire Skeleton",
        Icon = "rbxassetid://91371356306138",
        Color = Color3.fromRGB(200, 16, 46),
    },
    ["Witch Skeleton"] = {
        Display = "Witch Skeleton",
        Icon = "rbxassetid://133356472546447",
        Color = Color3.fromRGB(155, 77, 255),
    },
    Bee = {
        Display = "Bee",
        Icon = "rbxassetid://89703136913431",
        Color = Color3.fromRGB(255, 255, 0),
    },
    ["Fire Bee"] = {
        Display = "Fire Bee",
        Icon = "rbxassetid://84904404144367",
        Color = Color3.fromRGB(255, 105, 27),
    },
    ["Ice Bee"] = {
        Display = "Ice Bee",
        Icon = "rbxassetid://101102666494424",
        Color = Color3.fromRGB(135, 229, 255),
    },
    ["Queen Bee"] = {
        Display = "Queen Bee",
        Icon = "rbxassetid://106126274341664",
        Color = Color3.fromRGB(255, 255, 0),
    },
    Taco = {
        Display = "Taco",
        Icon = "rbxassetid://89041930759464",
        Color = Color3.fromRGB(255, 222, 89),
    },
    Nyan = {
        Display = "Nyan",
        Icon = "rbxassetid://104229924295526",
        Color = Color3.fromRGB(238, 89, 255),
    },
    Galactic = {
        Display = "Galactic",
        Icon = "rbxassetid://99181785766598",
        Color = Color3.fromRGB(125, 89, 255),
    },
    Fireworks = {
        Display = "Fireworks",
        Icon = "rbxassetid://121100427764858",
        Color = Color3.fromRGB(255, 40, 40),
    },
    Zombie = {
        Display = "Zombie",
        Icon = "rbxassetid://110723387483939",
        Color = Color3.fromRGB(74, 255, 71),
    },
    Claws = {
        Display = "Claws",
        Icon = "rbxassetid://104964195846833",
        Color = Color3.fromRGB(235, 57, 26),
    },
    Glitched = {
        Display = "Glitched",
        Icon = "rbxassetid://121332433272976",
        Color = Color3.fromRGB(167, 94, 223),
    },
    Bubblegum = {
        Display = "Bubblegum",
        Icon = "rbxassetid://100601425541874",
        Color = Color3.fromRGB(240, 88, 254),
    },
    Fire = {
        Display = "Fire",
        Icon = "rbxassetid://118283346037788",
        Color = Color3.fromRGB(255, 170, 0),
    },
    Wet = {
        Display = "Wet",
        Icon = "rbxassetid://78474194088770",
        Color = Color3.fromRGB(30, 130, 220),
    },
    Snowy = {
        Display = "Snowy",
        Icon = "rbxassetid://83627475909869",
        Color = Color3.fromRGB(255, 255, 255),
    },
    Cometstruck = {
        Display = "Comet-struck",
        Icon = "rbxassetid://127455440418221",
        Color = Color3.fromRGB(175, 30, 220),
    },
    Explosive = {
        Display = "Explosive",
        Icon = "rbxassetid://97725744252608",
        Color = Color3.fromRGB(255, 170, 0),
    },
    Disco = {
        Display = "Disco",
        Icon = "rbxassetid://82620342632406",
        Color = Color3.fromRGB(232, 99, 255),
    },
    ["10B"] = {
        Display = "10B",
        Icon = "rbxassetid://134655415681926",
        Color = Color3.fromRGB(255, 40, 40),
    },
    ["Shark Fin"] = {
        Display = "Shark Fin",
        Icon = "rbxassetid://104985313532149",
        Color = Color3.fromRGB(30, 130, 220),
    },
    ["Matteo Hat"] = {
        Display = "Matteo Hat",
        Icon = "rbxassetid://115664804212096",
        Color = Color3.fromRGB(255, 150, 29),
    },
    Brazil = {
        Display = "Brazil",
        Icon = "rbxassetid://75650816341229",
        Color = Color3.fromRGB(0, 255, 0),
    },
    Sleepy = {
        Display = "Sleepy",
        Icon = "rbxassetid://115001117876534",
        Color = Color3.fromRGB(39, 71, 255),
    },
    Lightning = {
        Display = "Lightning",
        Icon = "rbxassetid://139729696247144",
        Color = Color3.fromRGB(0, 229, 255),
    },
    UFO = {
        Display = "UFO",
        Icon = "rbxassetid://110910518481052",
        Color = Color3.fromRGB(0, 255, 0),
    },
    Spider = {
        Display = "Spider",
        Icon = "rbxassetid://117478971325696",
        Color = Color3.fromRGB(255, 255, 255),
    },
    Strawberry = {
        Display = "Strawberry",
        Icon = "rbxassetid://84731118566493",
        Color = Color3.fromRGB(232, 38, 56),
    },
    Paint = {
        Display = "Paint",
        Icon = "rbxassetid://119591742504251",
        Color = Color3.fromRGB(255, 200, 0),
    },
    Skeleton = {
        Display = "Skeleton",
        Icon = "rbxassetid://89591838221335",
        Color = Color3.fromRGB(255, 255, 255),
    },
    Sombrero = {
        Display = "Sombrero",
        Icon = "rbxassetid://95128039793845",
        Color = Color3.fromRGB(250, 199, 17),
    },
    Tie = {
        Display = "Tie",
        Icon = "rbxassetid://103610037004911",
        Color = Color3.fromRGB(255, 0, 0),
    },
    ["Witch Hat"] = {
        Display = "Witch Hat",
        Icon = "rbxassetid://123964048606874",
        Color = Color3.fromRGB(127, 81, 207),
    },
    Indonesia = {
        Display = "Indonesia",
        Icon = "rbxassetid://93350414974589",
        Color = Color3.fromRGB(251, 61, 41),
    },
    Meowl = {
        Display = "Meowl",
        Icon = "rbxassetid://114748221761549",
        Color = Color3.fromRGB(255, 255, 255),
    },
    ["RIP Gravestone"] = {
        Display = "RIP Gravestone",
        Icon = "rbxassetid://123115843719383",
        Color = Color3.fromRGB(255, 255, 255),
    },
    ["Jackolantern Pet"] = {
        Display = "Jackolantern Pet",
        Icon = "rbxassetid://97054765273857",
        Color = Color3.fromRGB(255, 170, 0),
    },
    ["Santa Hat"] = {
        Display = "Santa Hat",
        Icon = "rbxassetid://88375043733582",
        Color = Color3.fromRGB(206, 77, 76),
    },
    ["Reindeer Pet"] = {
        Display = "Reindeer Pet",
        Icon = "rbxassetid://70894779883038",
        Color = Color3.fromRGB(255, 255, 255),
    },
    Skibidi = {
        Display = "Skibidi",
        Icon = "rbxassetid://83384385019272",
        Color = Color3.fromRGB(255, 255, 255),
    },
    ["26"] = {
        Display = "26",
        Icon = "rbxassetid://80468035315420",
        Color = Color3.fromRGB(255, 237, 44),
    },
    Rose = {
        Display = "Rose",
        Icon = "rbxassetid://135489065859287",
        Color = Color3.fromRGB(217, 80, 80),
    },
    [" :3"] = {
        Display = ":3",
        Icon = "rbxassetid://108293878529172",
        Color = Color3.fromRGB(255, 255, 255),
    },
    [":3"] = {
        Display = ":3",
        Icon = "rbxassetid://108293878529172",
        Color = Color3.fromRGB(255, 255, 255),
    },
    Chocolate = {
        Display = "Chocolate",
        Icon = "rbxassetid://81641382604997",
        Color = Color3.fromRGB(113, 54, 0),
    },
    Halo = {
        Display = "Halo",
        Icon = "rbxassetid://98316436141359",
        Color = Color3.fromRGB(255, 209, 59),
    },
    Lucky = {
        Display = "Lucky",
        Icon = "rbxassetid://124098467754457",
        Color = Color3.fromRGB(142, 227, 63),
    },
    ["Orange Balloon"] = {
        Display = "Orange Balloon",
        Icon = "rbxassetid://83111173051279",
        Color = Color3.fromRGB(252, 120, 28),
    },
    ["Green Balloon"] = {
        Display = "Green Balloon",
        Icon = "rbxassetid://75222826429094",
        Color = Color3.fromRGB(56, 233, 83),
    },
    ["Blue Balloon"] = {
        Display = "Blue Balloon",
        Icon = "rbxassetid://128841931686463",
        Color = Color3.fromRGB(59, 128, 239),
    },
    ["Red Balloon"] = {
        Display = "Red Balloon",
        Icon = "rbxassetid://119661964026012",
        Color = Color3.fromRGB(226, 42, 42),
    },
    ["Pink Balloon"] = {
        Display = "Pink Balloon",
        Icon = "rbxassetid://114128099162490",
        Color = Color3.fromRGB(248, 61, 146),
    },
    ["Rainbow Balloon"] = {
        Display = "Rainbow Balloon",
        Icon = "rbxassetid://112821854659961",
        Color = Color3.fromRGB(255, 255, 255),
    },
    Granny = {
        Display = "Granny",
        Icon = "rbxassetid://73467619616299",
        Color = Color3.fromRGB(255, 255, 255),
    },
    ["Bunny Ears"] = {
        Display = "Bunny Ears",
        Icon = "rbxassetid://118516289496954",
        Color = Color3.fromRGB(244, 92, 129),
    },
    ["Orange Egg"] = {
        Display = "Orange Egg",
        Icon = "rbxassetid://76307362192037",
        Color = Color3.fromRGB(252, 120, 28),
    },
    ["Green Egg"] = {
        Display = "Green Egg",
        Icon = "rbxassetid://94602857440295",
        Color = Color3.fromRGB(56, 233, 83),
    },
    ["Blue Egg"] = {
        Display = "Blue Egg",
        Icon = "rbxassetid://109212886335786",
        Color = Color3.fromRGB(59, 128, 239),
    },
    ["Pink Egg"] = {
        Display = "Pink Egg",
        Icon = "rbxassetid://133939661230277",
        Color = Color3.fromRGB(248, 61, 146),
    },
    ["John Pork"] = {
        Display = "John Pork",
        Icon = "rbxassetid://117176397136731",
        Color = Color3.fromRGB(234, 138, 131),
    },
    ["1 Year"] = {
        Display = "1 Year",
        Icon = "rbxassetid://139663830647832",
        Color = Color3.fromRGB(255, 215, 0),
    },
    ["Aura Shades"] = {
        Display = "Aura Shades",
        Icon = "rbxassetid://89908570233459",
        Color = Color3.fromRGB(255, 255, 255),
    },
    Algeria = {
        Display = "Algeria",
        Icon = "rbxassetid://126645378937712",
        Color = Color3.fromRGB(0, 98, 51),
    },
    Argentina = {
        Display = "Argentina",
        Icon = "rbxassetid://79796660874224",
        Color = Color3.fromRGB(116, 172, 223),
    },
    Australia = {
        Display = "Australia",
        Icon = "rbxassetid://94936867305620",
        Color = Color3.fromRGB(1, 33, 105),
    },
    Austria = {
        Display = "Austria",
        Icon = "rbxassetid://102600837969356",
        Color = Color3.fromRGB(237, 41, 57),
    },
    Belgium = {
        Display = "Belgium",
        Icon = "rbxassetid://113264720821551",
        Color = Color3.fromRGB(253, 218, 36),
    },
    ["Bosnia and Herzegovina"] = {
        Display = "Bosnia",
        Icon = "rbxassetid://72934644401407",
        Color = Color3.fromRGB(0, 56, 168),
    },
    Canada = {
        Display = "Canada",
        Icon = "rbxassetid://133805277922190",
        Color = Color3.fromRGB(255, 0, 0),
    },
    ["Cape Verde"] = {
        Display = "Cape Verde",
        Icon = "rbxassetid://89265279654526",
        Color = Color3.fromRGB(0, 56, 147),
    },
    Colombia = {
        Display = "Colombia",
        Icon = "rbxassetid://77527478867878",
        Color = Color3.fromRGB(252, 209, 22),
    },
    Croatia = {
        Display = "Croatia",
        Icon = "rbxassetid://81727700273645",
        Color = Color3.fromRGB(255, 0, 0),
    },
    Curacao = {
        Display = "Curacao",
        Icon = "rbxassetid://135407688815556",
        Color = Color3.fromRGB(0, 56, 168),
    },
    Czechia = {
        Display = "Czechia",
        Icon = "rbxassetid://116629639484837",
        Color = Color3.fromRGB(17, 69, 126),
    },
    ["DR Congo"] = {
        Display = "DR Congo",
        Icon = "rbxassetid://131131447033897",
        Color = Color3.fromRGB(0, 127, 255),
    },
    Ecuador = {
        Display = "Ecuador",
        Icon = "rbxassetid://91374775921195",
        Color = Color3.fromRGB(255, 221, 0),
    },
    Egypt = {
        Display = "Egypt",
        Icon = "rbxassetid://118941157278248",
        Color = Color3.fromRGB(206, 17, 38),
    },
    England = {
        Display = "England",
        Icon = "rbxassetid://70728023584718",
        Color = Color3.fromRGB(200, 16, 46),
    },
    France = {
        Display = "France",
        Icon = "rbxassetid://139926928202319",
        Color = Color3.fromRGB(0, 85, 164),
    },
    Germany = {
        Display = "Germany",
        Icon = "rbxassetid://119225017636613",
        Color = Color3.fromRGB(255, 206, 0),
    },
    Ghana = {
        Display = "Ghana",
        Icon = "rbxassetid://122390908548402",
        Color = Color3.fromRGB(206, 17, 38),
    },
    Haiti = {
        Display = "Haiti",
        Icon = "rbxassetid://84305039147128",
        Color = Color3.fromRGB(0, 32, 159),
    },
    Iran = {
        Display = "Iran",
        Icon = "rbxassetid://89785490933486",
        Color = Color3.fromRGB(35, 159, 64),
    },
    Iraq = {
        Display = "Iraq",
        Icon = "rbxassetid://74578622541535",
        Color = Color3.fromRGB(206, 17, 38),
    },
    ["Ivory Coast"] = {
        Display = "Ivory Coast",
        Icon = "rbxassetid://84590645227432",
        Color = Color3.fromRGB(255, 130, 0),
    },
    Japan = {
        Display = "Japan",
        Icon = "rbxassetid://93737073361391",
        Color = Color3.fromRGB(188, 0, 45),
    },
    Jordan = {
        Display = "Jordan",
        Icon = "rbxassetid://97466255701928",
        Color = Color3.fromRGB(206, 17, 38),
    },
    Mexico = {
        Display = "Mexico",
        Icon = "rbxassetid://89360098281385",
        Color = Color3.fromRGB(0, 104, 71),
    },
    Morocco = {
        Display = "Morocco",
        Icon = "rbxassetid://94977806542548",
        Color = Color3.fromRGB(193, 39, 45),
    },
    Netherlands = {
        Display = "Netherlands",
        Icon = "rbxassetid://81971617885521",
        Color = Color3.fromRGB(174, 28, 40),
    },
    ["New Zealand"] = {
        Display = "New Zealand",
        Icon = "rbxassetid://136057500217480",
        Color = Color3.fromRGB(0, 34, 105),
    },
    Norway = {
        Display = "Norway",
        Icon = "rbxassetid://97010965749109",
        Color = Color3.fromRGB(186, 12, 47),
    },
    Panama = {
        Display = "Panama",
        Icon = "rbxassetid://90138376478527",
        Color = Color3.fromRGB(0, 32, 91),
    },
    Paraguay = {
        Display = "Paraguay",
        Icon = "rbxassetid://139994983531343",
        Color = Color3.fromRGB(213, 43, 30),
    },
    Portugal = {
        Display = "Portugal",
        Icon = "rbxassetid://71132525336687",
        Color = Color3.fromRGB(0, 102, 0),
    },
    Qatar = {
        Display = "Qatar",
        Icon = "rbxassetid://139731424483232",
        Color = Color3.fromRGB(139, 21, 56),
    },
    ["Saudi Arabia"] = {
        Display = "Saudi Arabia",
        Icon = "rbxassetid://97076334125382",
        Color = Color3.fromRGB(0, 108, 53),
    },
    Scotland = {
        Display = "Scotland",
        Icon = "rbxassetid://97401954626323",
        Color = Color3.fromRGB(0, 94, 184),
    },
    Senegal = {
        Display = "Senegal",
        Icon = "rbxassetid://114894433972350",
        Color = Color3.fromRGB(0, 133, 63),
    },
    ["South Africa"] = {
        Display = "South Africa",
        Icon = "rbxassetid://88634993180325",
        Color = Color3.fromRGB(0, 119, 73),
    },
    ["South Korea"] = {
        Display = "South Korea",
        Icon = "rbxassetid://136456304313107",
        Color = Color3.fromRGB(205, 46, 58),
    },
    Spain = {
        Display = "Spain",
        Icon = "rbxassetid://125927208337856",
        Color = Color3.fromRGB(198, 0, 43),
    },
    Sweden = {
        Display = "Sweden",
        Icon = "rbxassetid://108275156059907",
        Color = Color3.fromRGB(0, 106, 167),
    },
    Switzerland = {
        Display = "Switzerland",
        Icon = "rbxassetid://122360641367339",
        Color = Color3.fromRGB(255, 0, 0),
    },
    Tunisia = {
        Display = "Tunisia",
        Icon = "rbxassetid://125638572659205",
        Color = Color3.fromRGB(231, 0, 19),
    },
    Turkey = {
        Display = "Turkey",
        Icon = "rbxassetid://71740682353857",
        Color = Color3.fromRGB(227, 10, 23),
    },
    ["United States"] = {
        Display = "United States",
        Icon = "rbxassetid://92441507391370",
        Color = Color3.fromRGB(10, 49, 97),
    },
    Uruguay = {
        Display = "Uruguay",
        Icon = "rbxassetid://102848070326629",
        Color = Color3.fromRGB(0, 56, 168),
    },
    Uzbekistan = {
        Display = "Uzbekistan",
        Icon = "rbxassetid://116936548725229",
        Color = Color3.fromRGB(0, 153, 181),
    },
}
runtimeState.diamondSettings = {
    Diamond = {
        DisplayText = "Diamond",
        Color = Color3.fromRGB(37, 196, 254),
        RichText = '<font color="#25C4FE">',
        Icon = "rbxassetid://100875709547015",
        Order = 3,
        Modifier = 0.5,
    },
    Bloodrot = {
        DisplayText = "Bloodrot",
        Color = Color3.fromRGB(145, 0, 27),
        RichText = '<font color="#8A3B3C">',
        Icon = "rbxassetid://75212036784031",
        Modifier = 1,
    },
    Rainbow = {
        DisplayText = "Rainbow",
        Color = Color3.fromRGB(255, 0, 251),
        RichText = '<font color="#ff00fb">',
        Icon = "rbxassetid://83078714090192",
        Order = 4,
        Modifier = 9,
    },
    Candy = {
        DisplayText = "Candy",
        Color = Color3.fromRGB(255, 70, 246),
        RichText = '<font color="#ff46f6">',
        Icon = "rbxassetid://84797673698685",
        Order = 5,
        Modifier = 3,
    },
    Lava = {
        DisplayText = "Lava",
        Color = Color3.fromRGB(255, 149, 0),
        RichText = '<font color="#ff7700">',
        Icon = "rbxassetid://70800471498231",
        Order = 5,
        Modifier = 5,
    },
    Galaxy = {
        DisplayText = "Galaxy",
        Color = Color3.fromRGB(170, 60, 255),
        RichText = '<font color="#aa3cff">',
        Icon = "rbxassetid://139331671405138",
        Order = 6,
        Modifier = 6,
    },
    YinYang = {
        DisplayText = "Yin Yang",
        Color = Color3.fromRGB(255, 255, 255),
        RichText = '<font color="#ffffff">',
        Icon = "rbxassetid://112996178302302",
        Order = 7,
        Modifier = 6.5,
    },
    Radioactive = {
        DisplayText = "Radioactive",
        Color = Color3.fromRGB(104, 245, 0),
        RichText = '<font color="#68f500">',
        Icon = "rbxassetid://134809510446754",
        Order = 7,
        Modifier = 7.5,
    },
    Cursed = {
        DisplayText = "Cursed",
        Color = Color3.fromRGB(245, 56, 56),
        RichText = '<font color="#f53838">',
        Icon = "rbxassetid://139160534192980",
        Order = 8,
        Modifier = 8,
    },
    Divine = {
        DisplayText = "Divine",
        Color = Color3.fromRGB(255, 209, 59),
        RichText = '<font color="#ffd13b">',
        Icon = "rbxassetid://117437279650650",
        Order = 9,
        Modifier = 9,
    },
    Cyber = {
        DisplayText = "Cyber",
        Color = Color3.fromRGB(121, 219, 255),
        RichText = '<font color="#79dbff">',
        Icon = "rbxassetid://91596580591665",
        Order = 10,
        Modifier = 10,
    },
    Phantom = {
        DisplayText = "Phantom",
        Color = Color3.fromRGB(255, 255, 255),
        RichText = '<font color="#fff">',
        Icon = "rbxassetid://133429883380355",
        Order = 11,
        Modifier = 11,
    },
    Crystal = {
        DisplayText = "Crystal",
        Color = Color3.fromRGB(195, 137, 229),
        RichText = '<font color="#C389E5">',
        Icon = "rbxassetid://77094906331446",
        Order = 11,
        Modifier = 12,
    },
    Eclipse = {
        DisplayText = "Eclipse",
        Color = Color3.fromRGB(255, 219, 111),
        RichText = '<font color="#FFDB6F">',
        Icon = "rbxassetid://76441499433645",
        Order = 12,
        Modifier = 12.5,
    },
}

runtimeState.history = {}
runtimeState.unread = {}
runtimeState.entries10 = {}
runtimeState.entries11 = {}
runtimeState.entries12 = {}

runtimeState.entries9 = {}
saveChatHistory = function()
    if not writefile then
        return
    end

    pcall(function()
        writefile(
            "ZLChat_History.txt",
            HttpService:JSONEncode({
                history = runtimeState.history,
                unread = runtimeState.unread,
            })
        )
    end)
end

runtimeState.loadChatHistory = function()
    if not readfile then
        return
    end

    pcall(function()
        if isfile("ZLChat_History.txt") then
            local data = HttpService:JSONDecode(readfile("ZLChat_History.txt"))

            if data then
                runtimeState.history = data.history or {}
                runtimeState.unread = data.unread or {}

                local offset3 = os.time() - 604800

                for key2, value9 in pairs(runtimeState.history) do
                    local entries13 = {}

                    for _10, value10 in ipairs(value9) do
                        if offset3 < value10.timestamp then
                            table.insert(entries13, value10)
                        end
                    end

                    if #entries13 > 0 then
                        runtimeState.history[key2] = entries13
                    else
                        runtimeState.history[key2] = nil
                    end
                end

                saveChatHistory()
            end
        end
    end)
end

runtimeState.loadChatHistory()
runtimeState.appendChatMessage = function(
    conversationId,
    senderName,
    messageText,
    isOwnMessage,
    isItemCard,
    itemData
)
    if not runtimeState.history[conversationId] then
        runtimeState.history[conversationId] = {}
    end

    local senderSettings = {
        sender = senderName,
        text = messageText or "",
        isOwn = isOwnMessage,
        isCard = isItemCard or false,
        animalData = itemData,
        timestamp = os.time(),
    }

    senderSettings.id = tostring(os.time()) .. "_" .. tostring(math.random(1000, 9999))
    senderSettings.targetUserId = conversationId
    senderSettings.senderUserId = isOwnMessage and LocalPlayer.UserId or nil
    table.insert(runtimeState.history[conversationId], senderSettings)

    if #runtimeState.history[conversationId] > 100 then
        table.remove(runtimeState.history[conversationId], 1)
    end

    saveChatHistory()

    if not isOwnMessage and not runtimeState.entries11[conversationId] then
        runtimeState.unread[conversationId] = (runtimeState.unread[conversationId] or 0) + 1
        runtimeState.entries10[conversationId] = true
        saveChatHistory()
        updateChatNotificationsUI()
    end
end

runtimeState.markConversationRead = function(conversationId2)
    if runtimeState.unread[conversationId2] then
        runtimeState.unread[conversationId2] = nil
        runtimeState.entries10[conversationId2] = nil
        saveChatHistory()
        updateChatNotificationsUI()
    end
end
runtimeState.getConversationMessages = function(conversationId3)
    return runtimeState.history[conversationId3] or {}
end
runtimeState.getConversationSummaries = function()
    local entries14 = {}

    for userId10, value11 in pairs(runtimeState.history) do
        if #value11 > 0 then
            local lastMessage = value11[#value11]
            local unreadCount = runtimeState.unread[userId10] or 0
            local username12 = "Unknown"
            local result36, result37, result38 = ipairs(value11)
            local generalizedIterator2 = createGeneralizedIterator(result36, result37, result38)

            while true do
                local result39 = table.pack(generalizedIterator2())

                if not result39[1] then
                    break
                end

                local result40 = result39[3]

                if not result40.isOwn then
                    username12 = result40.sender

                    break
                end
            end

            if username12 == "Unknown" or username12 == LocalPlayer.Name then
                local result41, result42, result43 = ipairs(value11)
                local generalizedIterator3 = createGeneralizedIterator(result41, result42, result43)

                while true do
                    local result44 = table.pack(generalizedIterator3())

                    if not result44[1] then
                        break
                    end

                    local result45 = result44[3]

                    if result45.isOwn and result45.targetUserId then
                        username12 = "Usuario " .. tostring(result45.targetUserId):sub(1, 4)

                        break
                    end
                end
            end

            if username12 == "Unknown" or username12 == LocalPlayer.Name then
                username12 = lastMessage.sender
            end

            table.insert(entries14, {
                userId = userId10,
                username = username12,
                lastMessage = lastMessage,
                unreadCount = unreadCount,
                timestamp = lastMessage.timestamp,
            })
        end
    end

    table.sort(entries14, function(firstConversation, secondConversation)
        return firstConversation.timestamp > secondConversation.timestamp
    end)

    return entries14
end

updateChatNotificationsUI = function()
    local counter5 = 0

    for _11, value12 in pairs(runtimeState.unread) do
        counter5 += value12
    end

    for _12, textElement in ipairs(runtimeState.entries12) do
        if textElement and textElement.Parent then
            if counter5 > 0 then
                local text10 = "💬"
                local text2

                if counter5 > 9 then
                    text2 = text10 .. " " .. counter5
                else
                    text2 = text10 .. " " .. counter5
                end

                textElement.Text = text2
                textElement.TextColor3 = Color3.fromRGB(255, 0, 0)
            else
                textElement.Text = "💬"
                textElement.TextColor3 = Color3.fromRGB(100, 200, 255)
            end
        end
    end
end

runtimeState.createFrame = function(itemData2, parent)
    if not itemData2 or not itemData2.animal then
        return nil
    end

    local parent19 = Instance.new("Frame")

    parent19.Size = UDim2.new(1, -10, 0, 85)
    parent19.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    parent19.BackgroundTransparency = 0.3
    parent19.BorderSizePixel = 1
    parent19.BorderColor3 = Color3.fromRGB(60, 60, 60)
    parent19.ZIndex = 7000
    parent19.Parent = parent

    local uiCorner4 = Instance.new("UICorner")

    uiCorner4.CornerRadius = UDim.new(0, 6)
    uiCorner4.Parent = parent19

    local uiListLayout2 = Instance.new("UIListLayout")

    uiListLayout2.FillDirection = Enum.FillDirection.Horizontal
    uiListLayout2.Padding = UDim.new(0, 6)
    uiListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center
    uiListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Left
    uiListLayout2.Parent = parent19

    local uiPadding = Instance.new("UIPadding")

    uiPadding.PaddingTop = UDim.new(0, 4)
    uiPadding.PaddingBottom = UDim.new(0, 4)
    uiPadding.PaddingLeft = UDim.new(0, 4)
    uiPadding.PaddingRight = UDim.new(0, 4)
    uiPadding.Parent = parent19

    local parent20 = Instance.new("Frame")

    parent20.Size = UDim2.new(0, 55, 1, 0)
    parent20.BackgroundTransparency = 1
    parent20.LayoutOrder = 1
    parent20.Parent = parent19

    local parent21 = Instance.new("ViewportFrame")

    parent21.Size = UDim2.new(1, 0, 1, 0)
    parent21.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    parent21.BorderSizePixel = 1
    parent21.BorderColor3 = Color3.fromRGB(80, 80, 80)
    parent21.ZIndex = 7001
    parent21.Parent = parent20

    local uiCorner5 = Instance.new("UICorner")

    uiCorner5.CornerRadius = UDim.new(0, 4)
    uiCorner5.Parent = parent21

    local currentCamera = Instance.new("Camera")

    currentCamera.FieldOfView = 45
    parent21.CurrentCamera = currentCamera
    currentCamera.Parent = parent21

    local parent22 = Instance.new("WorldModel")

    parent22.Parent = parent21
    task.spawn(function()
        local animal = itemData2.animal or ""
        local result46 = runtimeState.BrainrotAssets.getModel(animal)

        if result46 then
            local clone = result46:Clone()
            local mutation = itemData2.mutation or "None"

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

                local _13, result47 = clone:GetBoundingBox()

                currentCamera.CFrame = CFrame.new(
                    Vector3.new(
                        0,
                        result47.Y / 2,
                        math.max(result47.X, result47.Y, result47.Z) * 1.6
                    ),
                    Vector3.new(0, result47.Y / 2, 0)
                )
            end

            clone.Parent = parent22
        end
    end)

    local parent23 = Instance.new("Frame")

    parent23.Size = UDim2.new(0.45, 0, 1, 0)
    parent23.BackgroundTransparency = 1
    parent23.LayoutOrder = 2
    parent23.ZIndex = 9000
    parent23.Parent = parent19

    local uiListLayout3 = Instance.new("UIListLayout")

    uiListLayout3.Padding = UDim.new(0, 1)
    uiListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Left
    uiListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center
    uiListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout3.Parent = parent23

    local textLabel = Instance.new("TextLabel")

    textLabel.Size = UDim2.new(1, 0, 0, 18)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = itemData2.displayName or itemData2.animal or "Unknown"
    textLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
    textLabel.TextSize = 11
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.TextTruncate = Enum.TextTruncate.AtEnd
    textLabel.LayoutOrder = 1
    textLabel.ZIndex = 9000
    textLabel.Parent = parent23

    local textLabel2 = Instance.new("TextLabel")

    textLabel2.Size = UDim2.new(1, 0, 0, 16)
    textLabel2.BackgroundTransparency = 1
    textLabel2.Text = "⭐ " .. (itemData2.rarity or "Unknown")
    textLabel2.TextColor3 = Color3.fromRGB(100, 200, 255)
    textLabel2.TextSize = 9
    textLabel2.Font = Enum.Font.Gotham
    textLabel2.TextXAlignment = Enum.TextXAlignment.Left
    textLabel2.LayoutOrder = 2
    textLabel2.ZIndex = 9000
    textLabel2.Parent = parent23

    local textLabel3 = Instance.new("TextLabel")

    textLabel3.Size = UDim2.new(1, 0, 0, 16)
    textLabel3.BackgroundTransparency = 1
    textLabel3.Text = "💰 " .. (itemData2.genText or "$0/s")
    textLabel3.TextColor3 = Color3.fromRGB(255, 200, 100)
    textLabel3.TextSize = 9
    textLabel3.Font = Enum.Font.Gotham
    textLabel3.TextXAlignment = Enum.TextXAlignment.Left
    textLabel3.LayoutOrder = 3
    textLabel3.Parent = parent23
    textLabel3.ZIndex = 9000

    local sinMutaciNLabel = Instance.new("TextLabel")

    sinMutaciNLabel.Size = UDim2.new(1, 0, 0, 16)
    sinMutaciNLabel.BackgroundTransparency = 1
    sinMutaciNLabel.ZIndex = 9000

    local mutation2 = itemData2.mutation or "None"

    if mutation2 ~= "None" and runtimeState.diamondSettings[mutation2] then
        sinMutaciNLabel.RichText = true
        sinMutaciNLabel.Text = string.format(
            '✨ <font color="#%s">%s</font>',
            runtimeState.diamondSettings[mutation2].Color:ToHex(),
            mutation2
        )
    else
        sinMutaciNLabel.Text = "✨ No mutation"
        sinMutaciNLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    end

    sinMutaciNLabel.TextSize = 9
    sinMutaciNLabel.Font = Enum.Font.Gotham
    sinMutaciNLabel.TextXAlignment = Enum.TextXAlignment.Left
    sinMutaciNLabel.LayoutOrder = 4
    sinMutaciNLabel.Parent = parent23

    local parent24 = Instance.new("Frame")

    parent24.Size = UDim2.new(0, 70, 1, 0)
    parent24.BackgroundTransparency = 1
    parent24.LayoutOrder = 3
    parent24.Parent = parent19

    local uiListLayout4 = Instance.new("UIListLayout")

    uiListLayout4.FillDirection = Enum.FillDirection.Vertical
    uiListLayout4.Padding = UDim.new(0, 4)
    uiListLayout4.HorizontalAlignment = Enum.HorizontalAlignment.Center
    uiListLayout4.VerticalAlignment = Enum.VerticalAlignment.Center
    uiListLayout4.Parent = parent24

    local parent25 = Instance.new("TextButton")

    parent25.Size = UDim2.new(0.9, 0, 0.35, 0)
    parent25.Text = "⚔️"
    parent25.TextColor3 = Color3.new(1, 1, 1)
    parent25.TextSize = 12
    parent25.Font = Enum.Font.GothamBold
    parent25.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
    parent25.BorderSizePixel = 0
    parent25.ZIndex = 7002
    parent25.Parent = parent24

    local uiCorner6 = Instance.new("UICorner")

    uiCorner6.CornerRadius = UDim.new(0, 4)
    uiCorner6.Parent = parent25

    local duelLabel = Instance.new("TextLabel")

    duelLabel.Size = UDim2.new(0, 60, 0, 18)
    duelLabel.Position = UDim2.new(0.5, -30, 1, 4)
    duelLabel.Text = "Duel"
    duelLabel.TextSize = 9
    duelLabel.TextColor3 = Color3.new(1, 1, 1)
    duelLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    duelLabel.BackgroundTransparency = 0.3
    duelLabel.BorderSizePixel = 0
    duelLabel.Visible = false
    duelLabel.ZIndex = 7003
    duelLabel.Parent = parent25

    local uiCorner7 = Instance.new("UICorner")

    uiCorner7.CornerRadius = UDim.new(0, 3)
    uiCorner7.Parent = duelLabel
    parent25.MouseEnter:Connect(function()
        duelLabel.Visible = true
    end)
    parent25.MouseLeave:Connect(function()
        duelLabel.Visible = false
    end)

    local parent26 = Instance.new("TextButton")

    parent26.Size = UDim2.new(0.9, 0, 0.35, 0)
    parent26.Text = "📦"
    parent26.TextColor3 = Color3.new(1, 1, 1)
    parent26.TextSize = 12
    parent26.Font = Enum.Font.GothamBold
    parent26.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    parent26.BorderSizePixel = 0
    parent26.ZIndex = 7002
    parent26.Parent = parent24

    local uiCorner8 = Instance.new("UICorner")

    uiCorner8.CornerRadius = UDim.new(0, 4)
    uiCorner8.Parent = parent26

    local tradeLabel = Instance.new("TextLabel")

    tradeLabel.Size = UDim2.new(0, 60, 0, 18)
    tradeLabel.Position = UDim2.new(0.5, -30, 1, 4)
    tradeLabel.Text = "Trade"
    tradeLabel.TextSize = 9
    tradeLabel.TextColor3 = Color3.new(1, 1, 1)
    tradeLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    tradeLabel.BackgroundTransparency = 0.3
    tradeLabel.BorderSizePixel = 0
    tradeLabel.Visible = false
    tradeLabel.ZIndex = 7003
    tradeLabel.Parent = parent26

    local uiCorner9 = Instance.new("UICorner")

    uiCorner9.CornerRadius = UDim.new(0, 3)
    uiCorner9.Parent = tradeLabel
    parent26.MouseEnter:Connect(function()
        tradeLabel.Visible = true
    end)
    parent26.MouseLeave:Connect(function()
        tradeLabel.Visible = false
    end)

    local userId = itemData2.userId
    local username = itemData2.username

    parent25.MouseButton1Click:Connect(function()
        if userId and username then
            local result48 = runtimeState.entries9[userId]

            if result48 then
                result48:Destroy()
                runtimeState.entries9[userId] = nil
            end

            showInvitePopup(username, userId, false)
        end
    end)
    parent26.MouseButton1Click:Connect(function()
        if userId and username then
            local result49 = runtimeState.entries9[userId]

            if result49 then
                result49:Destroy()
                runtimeState.entries9[userId] = nil
            end

            showInvitePopup(username, userId, true)
        end
    end)

    return parent19
end

openPrivateChat = function(username4, userId6, roomName, initialMessage)
    if runtimeState.entries9[userId6] then
        runtimeState.entries9[userId6]:Destroy()
        runtimeState.entries9[userId6] = nil

        return
    end

    runtimeState.markConversationRead(userId6)

    local parent27 = Instance.new("Frame")

    parent27.Size = UDim2.new(0, 280, 0, 320)
    parent27.Position = UDim2.new(0.5, -140, 0.5, -160)
    parent27.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    parent27.BackgroundTransparency = 0.15
    parent27.BorderSizePixel = 0
    parent27.ZIndex = 6000
    parent27.Parent = runtimeState.zlChat

    local uiCorner10 = Instance.new("UICorner")

    uiCorner10.CornerRadius = UDim.new(0, 10)
    uiCorner10.Parent = parent27

    local parent28 = Instance.new("TextLabel")

    parent28.Size = UDim2.new(1, 0, 0, 35)
    parent28.Position = UDim2.new(0, 0, 0, 0)
    parent28.Text = "💬 " .. username4
    parent28.TextColor3 = roomName and Color3.fromRGB(100, 200, 255) or Color3.fromRGB(255, 215, 0)
    parent28.TextSize = 14
    parent28.Font = Enum.Font.GothamBold
    parent28.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    parent28.BackgroundTransparency = 0.1
    parent28.BorderSizePixel = 0
    parent28.ZIndex = 6001
    parent28.Parent = parent27

    local uiCorner11 = Instance.new("UICorner")

    uiCorner11.CornerRadius = UDim.new(0, 10)
    uiCorner11.Parent = parent28

    local parent29 = Instance.new("TextButton")

    parent29.Size = UDim2.new(0, 25, 0, 25)
    parent29.Position = UDim2.new(1, -30, 0, 5)
    parent29.Text = "X"
    parent29.TextColor3 = Color3.new(1, 1, 1)
    parent29.TextSize = 12
    parent29.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
    parent29.BorderSizePixel = 0
    parent29.ZIndex = 6002
    parent29.Parent = parent27

    local uiCorner12 = Instance.new("UICorner")

    uiCorner12.CornerRadius = UDim.new(0, 5)
    uiCorner12.Parent = parent29
    parent29.MouseButton1Click:Connect(function()
        parent27:Destroy()
        runtimeState.entries9[userId6] = nil
        runtimeState.entries11[userId6] = nil
    end)

    local parent30 = Instance.new("Frame")

    parent30.Size = UDim2.new(1, -10, 0, 30)
    parent30.Position = UDim2.new(0, 5, 0, 40)
    parent30.BackgroundTransparency = 1
    parent30.ZIndex = 6000
    parent30.Parent = parent27

    local enviarButton = Instance.new("TextButton")

    enviarButton.Size = UDim2.new(0.45, -5, 1, 0)
    enviarButton.Position = UDim2.new(0, 0, 0, 0)
    enviarButton.Text = "🎴 Send"
    enviarButton.TextColor3 = Color3.fromRGB(100, 200, 255)
    enviarButton.TextSize = 11
    enviarButton.Font = Enum.Font.GothamBold
    enviarButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    enviarButton.BackgroundTransparency = 0.3
    enviarButton.BorderSizePixel = 0
    enviarButton.ZIndex = 6000
    enviarButton.Parent = parent30

    local uiCorner13 = Instance.new("UICorner")

    uiCorner13.CornerRadius = UDim.new(0, 5)
    uiCorner13.Parent = enviarButton

    local limpiarButton = Instance.new("TextButton")

    limpiarButton.Size = UDim2.new(0.45, -5, 1, 0)
    limpiarButton.Position = UDim2.new(0.55, 0, 0, 0)
    limpiarButton.Text = "🗑️ Limpiar"
    limpiarButton.TextColor3 = Color3.fromRGB(255, 100, 100)
    limpiarButton.TextSize = 11
    limpiarButton.Font = Enum.Font.GothamBold
    limpiarButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    limpiarButton.BackgroundTransparency = 0.3
    limpiarButton.BorderSizePixel = 0
    limpiarButton.ZIndex = 6000
    limpiarButton.Parent = parent30

    local uiCorner14 = Instance.new("UICorner")

    uiCorner14.CornerRadius = UDim.new(0, 5)
    uiCorner14.Parent = limpiarButton

    local function connectChatButtonHoverEffects(button)
        button.MouseEnter:Connect(function()
            TweenService:Create(button, TweenInfo.new(0.2), {
                BackgroundTransparency = 0.1,
            }):Play()
        end)
        button.MouseLeave:Connect(function()
            TweenService:Create(button, TweenInfo.new(0.2), {
                BackgroundTransparency = 0.3,
            }):Play()
        end)
    end

    connectChatButtonHoverEffects(enviarButton)
    connectChatButtonHoverEffects(limpiarButton)

    local privateMessages = Instance.new("ScrollingFrame")

    privateMessages.Name = "PrivateMessages"
    privateMessages.Size = UDim2.new(1, -10, 1, -80)
    privateMessages.Position = UDim2.new(0, 5, 0, 75)
    privateMessages.BackgroundTransparency = 1
    privateMessages.BorderSizePixel = 0
    privateMessages.ScrollBarThickness = 3
    privateMessages.AutomaticCanvasSize = Enum.AutomaticSize.Y
    privateMessages.ScrollingDirection = Enum.ScrollingDirection.Y
    privateMessages.ZIndex = 6002
    privateMessages.Parent = parent27

    local uiListLayout5 = Instance.new("UIListLayout")

    uiListLayout5.Padding = UDim.new(0, 4)
    uiListLayout5.HorizontalAlignment = Enum.HorizontalAlignment.Left
    uiListLayout5.VerticalAlignment = Enum.VerticalAlignment.Top
    uiListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout5.Parent = privateMessages

    local uiPadding2 = Instance.new("UIPadding")

    uiPadding2.PaddingTop = UDim.new(0, 5)
    uiPadding2.PaddingLeft = UDim.new(0, 2)
    uiPadding2.PaddingRight = UDim.new(0, 2)
    uiPadding2.Parent = privateMessages

    local textBox2 = Instance.new("TextBox")

    textBox2.Size = UDim2.new(1, -65, 0, 30)
    textBox2.Position = UDim2.new(0, 5, 1, -35)
    textBox2.PlaceholderText = "Escribe..."
    textBox2.Text = ""
    textBox2.TextSize = 12
    textBox2.TextColor3 = Color3.new(1, 1, 1)
    textBox2.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    textBox2.BorderSizePixel = 0
    textBox2.ClearTextOnFocus = false
    textBox2.ZIndex = 9999
    textBox2.Parent = parent27

    local enviarButton2 = Instance.new("TextButton")

    enviarButton2.Size = UDim2.new(0, 55, 0, 30)
    enviarButton2.Position = UDim2.new(1, -60, 1, -35)
    enviarButton2.Text = "Send"
    enviarButton2.TextSize = 12
    enviarButton2.TextColor3 = Color3.new(1, 1, 1)
    enviarButton2.BackgroundColor3 = Color3.fromRGB(40, 167, 69)
    enviarButton2.BorderSizePixel = 0
    enviarButton2.ZIndex = 9999
    enviarButton2.Parent = parent27

    local uiCorner15 = Instance.new("UICorner")

    uiCorner15.CornerRadius = UDim.new(0, 5)
    uiCorner15.Parent = enviarButton2
    runtimeState.entries9[userId6] = parent27
    runtimeState.entries11[userId6] = parent27

    local room = "private_"
        .. tostring(math.min(LocalPlayer.UserId, userId6))
        .. "_"
        .. tostring(math.max(LocalPlayer.UserId, userId6))

    local function appendChatMessageRow(
        senderName2,
        messageText2,
        isOwnMessage2,
        isItemCard2,
        itemData3
    )
        local parent31 = Instance.new("Frame")

        parent31.Size = UDim2.new(1, -10, 0, 0)
        parent31.BackgroundTransparency = 1
        parent31.AutomaticSize = Enum.AutomaticSize.Y
        parent31.Parent = privateMessages
        parent31.ZIndex = 7000

        local textLabel4 = Instance.new("TextLabel")

        textLabel4.Size = UDim2.new(1, 0, 0, 0)
        textLabel4.BackgroundTransparency = 1
        textLabel4.TextWrapped = true
        textLabel4.TextXAlignment = Enum.TextXAlignment.Left
        textLabel4.TextYAlignment = Enum.TextYAlignment.Top
        textLabel4.TextColor3 = isOwnMessage2 and Color3.fromRGB(100, 200, 255)
            or Color3.fromRGB(255, 215, 0)
        textLabel4.TextSize = 11
        textLabel4.RichText = true
        textLabel4.ZIndex = 7003
        textLabel4.AutomaticSize = Enum.AutomaticSize.Y
        textLabel4.Parent = parent31

        local isOwnMessage22 = isOwnMessage2 and "100,200,255" or "255,215,0"

        if isItemCard2 then
            if not itemData3 then
                textLabel4.Text = string.format(
                    '<font color="rgb(%s)"><b>%s:</b></font> %s',
                    isOwnMessage22,
                    senderName2,
                    messageText2
                )
                task.wait(0.05)
                privateMessages.CanvasPosition = Vector2.new(0, privateMessages.CanvasSize.Y.Offset)

                return
            end

            local frame = Instance.new("Frame")

            frame.Size = UDim2.new(1, 0, 0, 0)
            frame.BackgroundTransparency = 1
            frame.AutomaticSize = Enum.AutomaticSize.Y
            frame.Parent = parent31
            runtimeState.createFrame(itemData3, frame)
        else
            textLabel4.Text = string.format(
                '<font color="rgb(%s)"><b>%s:</b></font> %s',
                isOwnMessage22,
                senderName2,
                messageText2
            )
        end

        task.wait(0.05)
        privateMessages.CanvasPosition = Vector2.new(0, privateMessages.CanvasSize.Y.Offset)
    end

    local conversationMessages = runtimeState.getConversationMessages(userId6)

    for _14, value13 in ipairs(conversationMessages) do
        if value13.isCard then
            appendChatMessageRow(value13.sender, "", value13.isOwn, true, value13.animalData)
        else
            appendChatMessageRow(value13.sender, value13.text, value13.isOwn)
        end
    end

    local function sendPrivateChatMessage(messageText3)
        if messageText3 == "" or #messageText3 > 200 then
            return
        end

        appendChatMessageRow(LocalPlayer.Name, messageText3, true)
        runtimeState.appendChatMessage(userId6, LocalPlayer.Name, messageText3, true, false, nil)
        textBox2.Text = ""

        if runtimeState.socketConnection and runtimeState.isSocketConnected then
            local Send4 = runtimeState.socketConnection.Send or runtimeState.socketConnection.send

            if Send4 then
                local json4 = HttpService:JSONEncode({
                    type = "private_message",
                    room = room,
                    fromUserId = LocalPlayer.UserId,
                    fromUsername = LocalPlayer.Name,
                    toUserId = userId6,
                    toUsername = username4,
                    text = messageText3,
                    isCard = false,
                    timestamp = os.time(),
                })

                pcall(function()
                    Send4(runtimeState.socketConnection, json4)
                end)
            end
        end
    end
    local function sendPrivateChatAnimal(itemData4)
        if not itemData4 then
            print("❌ animalData es nil")

            return
        end

        if not runtimeState.socketConnection then
            print("❌ wsConnection es nil")
            showNotification("❌ Error", "No WebSocket connection", 3, true)

            return
        end

        if not runtimeState.isSocketConnected then
            print("❌ wsConnected es false")
            showNotification("❌ Error", "WebSocket not connected", 3, true)

            return
        end

        if not runtimeState.isSocketAuthenticated then
            print("❌ wsAuthenticated es false")
            showNotification("❌ Error", "No autenticado con el servidor", 3, true)

            return
        end

        appendChatMessageRow(LocalPlayer.Name, "", true, true, itemData4)
        runtimeState.appendChatMessage(userId6, LocalPlayer.Name, "", true, true, itemData4)

        local Send5 = runtimeState.socketConnection.Send or runtimeState.socketConnection.send

        if not Send5 then
            print("❌ WebSocket has no Send/send method")
            showNotification("❌ Error", "WebSocket does not support sending", 3, true)

            return
        end

        local json5 = HttpService:JSONEncode({
            type = "private_message",
            room = room,
            fromUserId = LocalPlayer.UserId,
            fromUsername = LocalPlayer.Name,
            toUserId = userId6,
            toUsername = username4,
            text = "",
            isCard = true,
            animalData = {
                animal = itemData4.animal,
                displayName = itemData4.displayName,
                rarity = itemData4.rarity,
                genText = itemData4.genText,
                mutation = itemData4.mutation or "None",
                traits = itemData4.traits or "None",
                userId = LocalPlayer.UserId,
                username = LocalPlayer.Name,
            },
            timestamp = os.time(),
        })
        local ok6, result50 = pcall(function()
            Send5(runtimeState.socketConnection, json5)
        end)

        if ok6 then
            print("✅ Mensaje enviado exitosamente")
            showNotification("✅ Enviado", "Tarjeta enviada a " .. username4, 2)
        else
            print("❌ Error sending:", result50)
            showNotification("❌ Error", "Failed to send: " .. tostring(result50), 3, true)
        end
    end

    registerChatCallback(parent27, sendPrivateChatAnimal)
    enviarButton.MouseButton1Click:Connect(function()
        local userId62 = userId6
        local username42 = username4

        if parent27 and parent27.Parent then
            parent27.Visible = false
        end

        showAnimalSelectionMenuForChat(userId62, username42)
    end)
    limpiarButton.MouseButton1Click:Connect(function()
        for _15, child3 in ipairs(privateMessages:GetChildren()) do
            if child3:IsA("Frame") then
                if child3.Name ~= "MainLayout" and child3.Name ~= "FramePadding" then
                    child3:Destroy()
                end
            end
        end

        appendChatMessageRow("Sistema", "🧹 Chat limpiado", false)
    end)

    local signalConnection2

    if runtimeState.socketConnection and runtimeState.socketConnection.OnMessage then
        signalConnection2 = runtimeState.socketConnection.OnMessage:Connect(function(value50)
            local result502 = value50:gsub("[%z\1-\31]", "")
            local ok7, result51 = pcall(function()
                return HttpService:JSONDecode(result502)
            end)

            if
                ok7
                and result51
                and result51.type == "private_message"
                and result51.room == room
                and parent27
                and parent27.Parent
            then
                local isMatching = result51.fromUserId == LocalPlayer.UserId

                if isMatching then
                    print("📨 Mensaje propio recibido (ignorado para evitar duplicado)")

                    return
                end

                runtimeState.markConversationRead(userId6)

                if result51.isCard and result51.animalData then
                    appendChatMessageRow(
                        result51.fromUsername,
                        "",
                        isMatching,
                        true,
                        result51.animalData
                    )
                    runtimeState.appendChatMessage(
                        userId6,
                        result51.fromUsername,
                        "",
                        isMatching,
                        true,
                        result51.animalData
                    )
                else
                    appendChatMessageRow(result51.fromUsername, result51.text, isMatching)
                    runtimeState.appendChatMessage(
                        userId6,
                        result51.fromUsername,
                        result51.text,
                        isMatching
                    )
                end
            end
        end)
    end

    enviarButton2.MouseButton1Click:Connect(function()
        sendPrivateChatMessage(textBox2.Text)
    end)
    textBox2.FocusLost:Connect(function(enterPressed)
        if enterPressed then
            sendPrivateChatMessage(textBox2.Text)
        end
    end)

    local isEnabled6 = false
    local Position2
    local Position22

    parent28.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            isEnabled6 = true
            Position2 = input.Position
            Position22 = parent27.Position

            local signalConnection3 = UserInputService.InputChanged:Connect(function(input2)
                if isEnabled6 and input2.UserInputType == Enum.UserInputType.MouseMovement then
                    local offset4 = input2.Position - Position2

                    parent27.Position = UDim2.new(
                        Position22.X.Scale,
                        Position22.X.Offset + offset4.X,
                        Position22.Y.Scale,
                        Position22.Y.Offset + offset4.Y
                    )
                end
            end)
            local signalConnection4

            signalConnection4 = UserInputService.InputEnded:Connect(function(input22)
                if input22.UserInputType == Enum.UserInputType.MouseButton1 then
                    isEnabled6 = false
                    signalConnection3:Disconnect()
                    signalConnection4:Disconnect()
                end
            end)
        end
    end)
    parent27.Destroying:Connect(function()
        runtimeState.entries9[userId6] = nil
        runtimeState.entries11[userId6] = nil

        if signalConnection2 then
            signalConnection2:Disconnect()
        end

        updateChatNotificationsUI()
    end)

    if #conversationMessages == 0 then
        appendChatMessageRow("Sistema", "💬 Chat privado con " .. username4, false)
    end

    if initialMessage then
        task.wait(0.3)
        sendPrivateChatAnimal(initialMessage)
    end
end
showAnimalShareMenu = function(parent2, recipient, onSelected)
    local parent32 = Instance.new("Frame")

    parent32.Size = UDim2.new(1, 0, 1, 0)
    parent32.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    parent32.BackgroundTransparency = 0.4
    parent32.ZIndex = 8000
    parent32.Parent = runtimeState.zlChat

    local textButton = Instance.new("TextButton")

    textButton.Size = UDim2.new(1, 0, 1, 0)
    textButton.BackgroundTransparency = 1
    textButton.Text = ""
    textButton.ZIndex = 8000
    textButton.Parent = parent32
    textButton.MouseButton1Click:Connect(function()
        parent32:Destroy()
    end)

    local parent33 = Instance.new("Frame")

    parent33.Size = UDim2.new(0, 280, 0, 320)
    parent33.Position = UDim2.new(0.5, -140, 0.5, -160)
    parent33.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    parent33.BackgroundTransparency = 0.15
    parent33.BorderSizePixel = 0
    parent33.ZIndex = 8001
    parent33.Parent = parent32

    local uiCorner16 = Instance.new("UICorner")

    uiCorner16.CornerRadius = UDim.new(0, 10)
    uiCorner16.Parent = parent33

    local compartirAnimalLabel = Instance.new("TextLabel")

    compartirAnimalLabel.Size = UDim2.new(1, 0, 0, 35)
    compartirAnimalLabel.Text = "🎴 Share Animal"
    compartirAnimalLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
    compartirAnimalLabel.TextSize = 14
    compartirAnimalLabel.Font = Enum.Font.GothamBold
    compartirAnimalLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    compartirAnimalLabel.BackgroundTransparency = 0.1
    compartirAnimalLabel.BorderSizePixel = 0
    compartirAnimalLabel.ZIndex = 8002
    compartirAnimalLabel.Parent = parent33

    local uiCorner17 = Instance.new("UICorner")

    uiCorner17.CornerRadius = UDim.new(0, 10)
    uiCorner17.Parent = compartirAnimalLabel

    local parent34 = Instance.new("TextButton")

    parent34.Size = UDim2.new(0, 25, 0, 25)
    parent34.Position = UDim2.new(1, -30, 0, 5)
    parent34.Text = "X"
    parent34.TextColor3 = Color3.new(1, 1, 1)
    parent34.TextSize = 12
    parent34.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
    parent34.BorderSizePixel = 0
    parent34.ZIndex = 8002
    parent34.Parent = parent33

    local uiCorner18 = Instance.new("UICorner")

    uiCorner18.CornerRadius = UDim.new(0, 5)
    uiCorner18.Parent = parent34
    parent34.MouseButton1Click:Connect(function()
        parent32:Destroy()
    end)

    local parent35 = Instance.new("ScrollingFrame")

    parent35.Size = UDim2.new(1, -10, 1, -50)
    parent35.Position = UDim2.new(0, 5, 0, 42)
    parent35.BackgroundTransparency = 1
    parent35.BorderSizePixel = 0
    parent35.ScrollBarThickness = 3
    parent35.AutomaticCanvasSize = Enum.AutomaticSize.Y
    parent35.ScrollingDirection = Enum.ScrollingDirection.Y
    parent35.ZIndex = 8001
    parent35.Parent = parent33

    local uiListLayout6 = Instance.new("UIListLayout")

    uiListLayout6.Padding = UDim.new(0, 5)
    uiListLayout6.HorizontalAlignment = Enum.HorizontalAlignment.Center
    uiListLayout6.VerticalAlignment = Enum.VerticalAlignment.Top
    uiListLayout6.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout6.Parent = parent35

    local uiPadding3 = Instance.new("UIPadding")

    uiPadding3.PaddingTop = UDim.new(0, 5)
    uiPadding3.PaddingLeft = UDim.new(0, 2)
    uiPadding3.PaddingRight = UDim.new(0, 2)
    uiPadding3.Parent = parent35

    local playerPlot = findPlayerPlot(LocalPlayer.Name)
    local friendPanelSettings = {
        FriendPanel = true,
        CashPad = true,
        Cash = true,
        PlotSign = true,
        Plotsign = true,
        Model = true,
    }
    local entries15 = {}

    if playerPlot then
        for _16, child4 in ipairs(playerPlot:GetChildren()) do
            if child4:IsA("Model") and not friendPanelSettings[child4.Name] then
                table.insert(entries15, child4)
            end
        end
    end

    if #entries15 == 0 then
        local noHayAnimalesEnTuPlotLabel = Instance.new("TextLabel")

        noHayAnimalesEnTuPlotLabel.Size = UDim2.new(1, 0, 0, 40)
        noHayAnimalesEnTuPlotLabel.Position = UDim2.new(0, 0, 0.5, -20)
        noHayAnimalesEnTuPlotLabel.AnchorPoint = Vector2.new(0, 0.5)
        noHayAnimalesEnTuPlotLabel.Text = "No animals on your plot"
        noHayAnimalesEnTuPlotLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
        noHayAnimalesEnTuPlotLabel.TextSize = 12
        noHayAnimalesEnTuPlotLabel.BackgroundTransparency = 1
        noHayAnimalesEnTuPlotLabel.Parent = parent35
    else
        for _17, value14 in ipairs(entries15) do
            local animalFullData = getAnimalFullData(value14.Name)

            if animalFullData then
                local parent36 = Instance.new("TextButton")

                parent36.Size = UDim2.new(0.95, 0, 0, 40)
                parent36.Text = animalFullData.name .. " | " .. animalFullData.genText
                parent36.TextColor3 = Color3.new(1, 1, 1)
                parent36.TextSize = 10
                parent36.Font = Enum.Font.Gotham
                parent36.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                parent36.BackgroundTransparency = 0.2
                parent36.BorderSizePixel = 1
                parent36.BorderColor3 = Color3.fromRGB(60, 60, 60)
                parent36.ZIndex = 8002
                parent36.Parent = parent35

                local uiCorner19 = Instance.new("UICorner")

                uiCorner19.CornerRadius = UDim.new(0, 6)
                uiCorner19.Parent = parent36
                parent36.MouseEnter:Connect(function()
                    TweenService:Create(parent36, TweenInfo.new(0.2), {
                        BackgroundTransparency = 0.05,
                    }):Play()
                end)
                parent36.MouseLeave:Connect(function()
                    TweenService:Create(parent36, TweenInfo.new(0.2), {
                        BackgroundTransparency = 0.2,
                    }):Play()
                end)
                parent36.MouseButton1Click:Connect(function()
                    parent32:Destroy()

                    if onSelected then
                        onSelected({
                            animal = animalFullData.modelName,
                            displayName = animalFullData.name,
                            rarity = animalFullData.rarity,
                            genText = animalFullData.genText,
                            mutation = animalFullData.mutation,
                            traits = animalFullData.traits,
                            userId = LocalPlayer.UserId,
                            username = LocalPlayer.Name,
                        })
                        showNotification("✅ Enviado", "Animal compartido con " .. parent2, 2)
                    end
                end)
            end
        end
    end
end

runtimeState.isEnabled7 = false

openChatList = function()
    if runtimeState.isEnabled7 and runtimeState.parent37 then
        runtimeState.parent37:Destroy()
        runtimeState.parent37 = nil
        runtimeState.isEnabled7 = false

        return
    end

    if runtimeState.isPvpFinderOpen and runtimeState.parent11 then
        runtimeState.parent11:Destroy()
        runtimeState.parent11 = nil
        runtimeState.isPvpFinderOpen = false
    end

    if runtimeState.isTradeFinderOpen and runtimeState.parent12 then
        runtimeState.parent12:Destroy()
        runtimeState.parent12 = nil
        runtimeState.isTradeFinderOpen = false
    end

    if runtimeState.isItemSelectionOpen and runtimeState.parent13 then
        runtimeState.parent13:Destroy()
        runtimeState.parent13 = nil
        runtimeState.isItemSelectionOpen = false
    end

    if runtimeState.isLeaderboardOpen and runtimeState.parent14 then
        runtimeState.parent14:Destroy()
        runtimeState.parent14 = nil
        runtimeState.isLeaderboardOpen = false
    end

    if runtimeState.isPremiumWindowOpen and runtimeState.parent15 then
        runtimeState.parent15:Destroy()
        runtimeState.parent15 = nil
        runtimeState.isPremiumWindowOpen = false
    end

    runtimeState.isEnabled7 = true
    runtimeState.parent37 = Instance.new("Frame")
    runtimeState.parent37.Size = UDim2.new(0, 280, 0, 320)
    runtimeState.parent37.Position = UDim2.new(0.5, -140, 0.5, -160)
    runtimeState.parent37.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    runtimeState.parent37.BackgroundTransparency = 0.15
    runtimeState.parent37.BorderSizePixel = 0
    runtimeState.parent37.ZIndex = 1000
    runtimeState.parent37.Parent = runtimeState.zlChat

    local uiCorner20 = Instance.new("UICorner")

    uiCorner20.CornerRadius = UDim.new(0, 10)
    uiCorner20.Parent = runtimeState.parent37

    local conversacionesLabel = Instance.new("TextLabel")

    conversacionesLabel.Size = UDim2.new(1, 0, 0, 35)
    conversacionesLabel.Position = UDim2.new(0, 0, 0, 0)
    conversacionesLabel.Text = "💬 Conversations"
    conversacionesLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
    conversacionesLabel.TextSize = 14
    conversacionesLabel.Font = Enum.Font.GothamBold
    conversacionesLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    conversacionesLabel.BackgroundTransparency = 0.1
    conversacionesLabel.BorderSizePixel = 0
    conversacionesLabel.ZIndex = 1001
    conversacionesLabel.Parent = runtimeState.parent37

    local uiCorner21 = Instance.new("UICorner")

    uiCorner21.CornerRadius = UDim.new(0, 10)
    uiCorner21.Parent = conversacionesLabel

    local parent38 = Instance.new("TextButton")

    parent38.Size = UDim2.new(0, 25, 0, 25)
    parent38.Position = UDim2.new(1, -30, 0, 5)
    parent38.Text = "X"
    parent38.TextColor3 = Color3.new(1, 1, 1)
    parent38.TextSize = 12
    parent38.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
    parent38.BorderSizePixel = 0
    parent38.ZIndex = 1002
    parent38.Parent = runtimeState.parent37

    local uiCorner22 = Instance.new("UICorner")

    uiCorner22.CornerRadius = UDim.new(0, 5)
    uiCorner22.Parent = parent38
    parent38.MouseButton1Click:Connect(function()
        if runtimeState.parent37 then
            runtimeState.parent37:Destroy()
            runtimeState.parent37 = nil
            runtimeState.isEnabled7 = false
        end
    end)

    local parent39 = Instance.new("Frame")

    parent39.Size = UDim2.new(1, -10, 0, 30)
    parent39.Position = UDim2.new(0, 5, 0, 40)
    parent39.BackgroundTransparency = 1
    parent39.ZIndex = 1000
    parent39.Parent = runtimeState.parent37

    local limpiarTodoButton = Instance.new("TextButton")

    limpiarTodoButton.Size = UDim2.new(0.45, -5, 1, 0)
    limpiarTodoButton.Position = UDim2.new(0, 0, 0, 0)
    limpiarTodoButton.Text = "🗑️ Limpiar todo"
    limpiarTodoButton.TextColor3 = Color3.fromRGB(255, 100, 100)
    limpiarTodoButton.TextSize = 10
    limpiarTodoButton.Font = Enum.Font.GothamBold
    limpiarTodoButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    limpiarTodoButton.BackgroundTransparency = 0.3
    limpiarTodoButton.BorderSizePixel = 0
    limpiarTodoButton.ZIndex = 1000
    limpiarTodoButton.Parent = parent39

    local uiCorner23 = Instance.new("UICorner")

    uiCorner23.CornerRadius = UDim.new(0, 5)
    uiCorner23.Parent = limpiarTodoButton

    local leerTodoButton = Instance.new("TextButton")

    leerTodoButton.Size = UDim2.new(0.45, -5, 1, 0)
    leerTodoButton.Position = UDim2.new(0.55, 0, 0, 0)
    leerTodoButton.Text = "✅ Leer todo"
    leerTodoButton.TextColor3 = Color3.fromRGB(100, 200, 100)
    leerTodoButton.TextSize = 10
    leerTodoButton.Font = Enum.Font.GothamBold
    leerTodoButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    leerTodoButton.BackgroundTransparency = 0.3
    leerTodoButton.BorderSizePixel = 0
    leerTodoButton.ZIndex = 1000
    leerTodoButton.Parent = parent39

    local uiCorner24 = Instance.new("UICorner")

    uiCorner24.CornerRadius = UDim.new(0, 5)
    uiCorner24.Parent = leerTodoButton

    local function connectConversationButtonHoverEffects(button2)
        button2.MouseEnter:Connect(function()
            TweenService:Create(button2, TweenInfo.new(0.2), {
                BackgroundTransparency = 0.1,
            }):Play()
        end)
        button2.MouseLeave:Connect(function()
            TweenService:Create(button2, TweenInfo.new(0.2), {
                BackgroundTransparency = 0.3,
            }):Play()
        end)
    end

    connectConversationButtonHoverEffects(limpiarTodoButton)
    connectConversationButtonHoverEffects(leerTodoButton)

    local chatListScrollingFrame = Instance.new("ScrollingFrame")

    chatListScrollingFrame.Name = "ChatListScrollingFrame"
    chatListScrollingFrame.Size = UDim2.new(1, -10, 1, -80)
    chatListScrollingFrame.Position = UDim2.new(0, 5, 0, 75)
    chatListScrollingFrame.BackgroundTransparency = 1
    chatListScrollingFrame.BorderSizePixel = 0
    chatListScrollingFrame.ScrollBarThickness = 3
    chatListScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    chatListScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
    chatListScrollingFrame.ZIndex = 9000
    chatListScrollingFrame.Parent = runtimeState.parent37

    local uiListLayout7 = Instance.new("UIListLayout")

    uiListLayout7.Padding = UDim.new(0, 4)
    uiListLayout7.HorizontalAlignment = Enum.HorizontalAlignment.Center
    uiListLayout7.VerticalAlignment = Enum.VerticalAlignment.Top
    uiListLayout7.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout7.Parent = chatListScrollingFrame

    local uiPadding4 = Instance.new("UIPadding")

    uiPadding4.PaddingTop = UDim.new(0, 5)
    uiPadding4.PaddingLeft = UDim.new(0, 2)
    uiPadding4.PaddingRight = UDim.new(0, 2)
    uiPadding4.Parent = chatListScrollingFrame

    local function createFrame2(conversation, layoutOrder2)
        local parent40 = Instance.new("Frame")

        parent40.Size = UDim2.new(1, 0, 0, 60)
        parent40.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        parent40.BackgroundTransparency = 0.2
        parent40.BorderSizePixel = 0
        parent40.LayoutOrder = layoutOrder2
        parent40.ZIndex = 1001
        parent40.Parent = chatListScrollingFrame
        parent40.Name = "ChatItem_" .. conversation.userId

        local unreadCount2 = conversation.unreadCount and conversation.unreadCount > 0

        if unreadCount2 then
            parent40.BackgroundColor3 = Color3.fromRGB(50, 25, 25)
            parent40.BackgroundTransparency = 0.15
        end

        local uiCorner25 = Instance.new("UICorner")

        uiCorner25.CornerRadius = UDim.new(0, 6)
        uiCorner25.Parent = parent40
        parent40.MouseEnter:Connect(function()
            TweenService:Create(parent40, TweenInfo.new(0.15), {
                BackgroundTransparency = 0.05,
            }):Play()
        end)
        parent40.MouseLeave:Connect(function()
            local backgroundTransparency = unreadCount2 and 0.15 or 0.2

            TweenService:Create(parent40, TweenInfo.new(0.15), {
                BackgroundTransparency = backgroundTransparency,
            }):Play()
        end)

        local uiListLayout8 = Instance.new("UIListLayout")

        uiListLayout8.FillDirection = Enum.FillDirection.Horizontal
        uiListLayout8.Padding = UDim.new(0, 8)
        uiListLayout8.VerticalAlignment = Enum.VerticalAlignment.Center
        uiListLayout8.HorizontalAlignment = Enum.HorizontalAlignment.Left
        uiListLayout8.Parent = parent40

        local uiPadding5 = Instance.new("UIPadding")

        uiPadding5.PaddingTop = UDim.new(0, 4)
        uiPadding5.PaddingBottom = UDim.new(0, 4)
        uiPadding5.PaddingLeft = UDim.new(0, 6)
        uiPadding5.PaddingRight = UDim.new(0, 6)
        uiPadding5.Parent = parent40

        local parent41 = Instance.new("Frame")

        parent41.Size = UDim2.new(0, 40, 0, 40)
        parent41.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        parent41.BackgroundTransparency = 0.3
        parent41.BorderSizePixel = 1
        parent41.BorderColor3 = unreadCount2 and Color3.fromRGB(255, 50, 50)
            or Color3.fromRGB(80, 80, 80)
        parent41.LayoutOrder = 1
        parent41.Parent = parent40
        parent41.ZIndex = 9999

        local uiCorner26 = Instance.new("UICorner")

        uiCorner26.CornerRadius = UDim.new(0, 20)
        uiCorner26.Parent = parent41

        local imageLabel = Instance.new("ImageLabel")

        imageLabel.Size = UDim2.new(1, 0, 1, 0)
        imageLabel.BackgroundTransparency = 1
        imageLabel.ScaleType = Enum.ScaleType.Fit
        imageLabel.Image = "rbxassetid://6031094971"
        imageLabel.Parent = parent41
        imageLabel.ZIndex = 9999
        pcall(function()
            local userId7 = conversation.userId

            if userId7 and tonumber(userId7) then
                imageLabel.Image = "rbxthumb://type=AvatarHeadShot&id=" .. userId7 .. "&w=100&h=100"
            end
        end)

        local parent42 = Instance.new("Frame")

        parent42.Size = UDim2.new(0.5, 0, 1, 0)
        parent42.BackgroundTransparency = 1
        parent42.LayoutOrder = 2
        parent42.Parent = parent40
        parent42.ZIndex = 9999

        local uiListLayout9 = Instance.new("UIListLayout")

        uiListLayout9.Padding = UDim.new(0, 2)
        uiListLayout9.HorizontalAlignment = Enum.HorizontalAlignment.Left
        uiListLayout9.VerticalAlignment = Enum.VerticalAlignment.Center
        uiListLayout9.SortOrder = Enum.SortOrder.LayoutOrder
        uiListLayout9.Parent = parent42

        local parent43 = Instance.new("Frame")

        parent43.Size = UDim2.new(1, 0, 0, 22)
        parent43.BackgroundTransparency = 1
        parent43.LayoutOrder = 1
        parent43.Parent = parent42

        local uiListLayout10 = Instance.new("UIListLayout")

        uiListLayout10.FillDirection = Enum.FillDirection.Horizontal
        uiListLayout10.Padding = UDim.new(0, 6)
        uiListLayout10.VerticalAlignment = Enum.VerticalAlignment.Center
        uiListLayout10.SortOrder = Enum.SortOrder.LayoutOrder
        uiListLayout10.Parent = parent43

        local textLabel5 = Instance.new("TextLabel")

        textLabel5.Size = UDim2.new(0, 0, 0, 18)
        textLabel5.BackgroundTransparency = 1
        textLabel5.Text = conversation.username
        textLabel5.TextColor3 = unreadCount2 and Color3.fromRGB(255, 100, 100)
            or Color3.fromRGB(255, 215, 0)
        textLabel5.TextSize = 12
        textLabel5.Font = Enum.Font.GothamBold
        textLabel5.TextXAlignment = Enum.TextXAlignment.Left
        textLabel5.TextTruncate = Enum.TextTruncate.AtEnd
        textLabel5.AutomaticSize = Enum.AutomaticSize.X
        textLabel5.LayoutOrder = 1
        textLabel5.Parent = parent43
        textLabel5.ZIndex = 9999

        if unreadCount2 then
            local newLabel = Instance.new("TextLabel")

            newLabel.Size = UDim2.new(0, 0, 0, 16)
            newLabel.BackgroundTransparency = 1
            newLabel.Text = "NEW"
            newLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            newLabel.TextSize = 9
            newLabel.Font = Enum.Font.GothamBold
            newLabel.TextXAlignment = Enum.TextXAlignment.Center
            newLabel.AutomaticSize = Enum.AutomaticSize.XY
            newLabel.LayoutOrder = 2
            newLabel.Parent = parent43
            newLabel.ZIndex = 9999

            local uiStroke = Instance.new("UIStroke")

            uiStroke.Color = Color3.fromRGB(255, 0, 0)
            uiStroke.Thickness = 1.5
            uiStroke.Transparency = 0.3
            uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            uiStroke.Parent = newLabel

            local uiPadding6 = Instance.new("UIPadding")

            uiPadding6.PaddingLeft = UDim.new(0, 4)
            uiPadding6.PaddingRight = UDim.new(0, 4)
            uiPadding6.PaddingTop = UDim.new(0, 2)
            uiPadding6.PaddingBottom = UDim.new(0, 2)
            uiPadding6.Parent = newLabel

            local uiCorner27 = Instance.new("UICorner")

            uiCorner27.CornerRadius = UDim.new(0, 3)
            uiCorner27.Parent = newLabel
        end

        local enviUnAnimalLabel = Instance.new("TextLabel")

        enviUnAnimalLabel.Size = UDim2.new(1, 0, 0, 16)
        enviUnAnimalLabel.BackgroundTransparency = 1

        if conversation.lastMessage and conversation.lastMessage.isCard then
            enviUnAnimalLabel.Text = "🎴 Sent an animal"
        else
            local text11 = conversation.lastMessage and conversation.lastMessage.text or ""

            if #text11 > 30 then
                text11 = string.sub(text11, 1, 27) .. "..."
            end

            enviUnAnimalLabel.Text = text11
        end

        enviUnAnimalLabel.TextColor3 = unreadCount2 and Color3.fromRGB(255, 200, 200)
            or Color3.fromRGB(200, 200, 200)
        enviUnAnimalLabel.TextSize = 10
        enviUnAnimalLabel.Font = Enum.Font.Gotham
        enviUnAnimalLabel.TextXAlignment = Enum.TextXAlignment.Left
        enviUnAnimalLabel.TextTruncate = Enum.TextTruncate.AtEnd
        enviUnAnimalLabel.LayoutOrder = 2
        enviUnAnimalLabel.ZIndex = 9999
        enviUnAnimalLabel.Parent = parent42

        local parent44 = Instance.new("Frame")

        parent44.Size = UDim2.new(0, 70, 1, 0)
        parent44.BackgroundTransparency = 1
        parent44.LayoutOrder = 3
        parent44.Parent = parent40
        parent44.ZIndex = 9999

        local uiListLayout11 = Instance.new("UIListLayout")

        uiListLayout11.FillDirection = Enum.FillDirection.Vertical
        uiListLayout11.Padding = UDim.new(0, 2)
        uiListLayout11.HorizontalAlignment = Enum.HorizontalAlignment.Center
        uiListLayout11.VerticalAlignment = Enum.VerticalAlignment.Center
        uiListLayout11.SortOrder = Enum.SortOrder.LayoutOrder
        uiListLayout11.Parent = parent44

        if unreadCount2 then
            local parent45 = Instance.new("Frame")

            parent45.Size = UDim2.new(0, 22, 0, 22)
            parent45.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            parent45.BorderSizePixel = 0
            parent45.ZIndex = 100
            parent45.Parent = parent44

            local uiCorner28 = Instance.new("UICorner")

            uiCorner28.CornerRadius = UDim.new(0, 11)
            uiCorner28.Parent = parent45

            local textLabel6 = Instance.new("TextLabel")

            textLabel6.Size = UDim2.new(1, 0, 1, 0)
            textLabel6.BackgroundTransparency = 1
            textLabel6.Text = tostring(conversation.unreadCount)
            textLabel6.TextColor3 = Color3.new(1, 1, 1)
            textLabel6.TextSize = 10
            textLabel6.Font = Enum.Font.GothamBold
            textLabel6.ZIndex = 100
            textLabel6.Parent = parent45
        end

        local chatButton = Instance.new("TextButton")

        chatButton.Name = "ChatButton"
        chatButton.Size = UDim2.new(0, 50, 0, 25)
        chatButton.BackgroundColor3 = unreadCount2 and Color3.fromRGB(255, 50, 50)
            or Color3.fromRGB(40, 40, 40)
        chatButton.BackgroundTransparency = unreadCount2 and 0.1 or 0.3
        chatButton.Text = "💬"
        chatButton.TextColor3 = unreadCount2 and Color3.fromRGB(255, 255, 255)
            or Color3.fromRGB(100, 200, 255)
        chatButton.TextSize = 14
        chatButton.Font = Enum.Font.GothamBold
        chatButton.ZIndex = 99999
        chatButton.AutoButtonColor = false
        chatButton.Parent = parent44

        local uiCorner29 = Instance.new("UICorner")

        uiCorner29.CornerRadius = UDim.new(0, 6)
        uiCorner29.Parent = chatButton

        local uiStroke2 = Instance.new("UIStroke")

        uiStroke2.Color = unreadCount2 and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(80, 80, 80)
        uiStroke2.Thickness = unreadCount2 and 1.5 or 1
        uiStroke2.Transparency = unreadCount2 and 0.2 or 0.5
        uiStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        uiStroke2.Parent = chatButton
        chatButton.MouseEnter:Connect(function()
            local tweenService = TweenService
            local Create = TweenService.Create
            local chatButton2 = chatButton
            local tweenInfo = TweenInfo.new(0.2)
            local backgroundTransparencySettings = {
                BackgroundTransparency = 0.1,
            }
            local unreadCount22 = unreadCount2 and Color3.fromRGB(200, 50, 50)

            backgroundTransparencySettings.BackgroundColor3 = unreadCount22
                or Color3.fromRGB(60, 60, 60)
            Create(tweenService, chatButton2, tweenInfo, backgroundTransparencySettings):Play()
            TweenService:Create(uiStroke2, TweenInfo.new(0.2), {
                Color = unreadCount2 and Color3.fromRGB(255, 50, 50)
                    or Color3.fromRGB(100, 200, 255),
                Transparency = 0.2,
            }):Play()
        end)
        chatButton.MouseLeave:Connect(function()
            TweenService:Create(chatButton, TweenInfo.new(0.2), {
                BackgroundTransparency = unreadCount2 and 0.1 or 0.3,
                BackgroundColor3 = unreadCount2 and Color3.fromRGB(255, 50, 50)
                    or Color3.fromRGB(40, 40, 40),
            }):Play()
            TweenService
                :Create(uiStroke2, TweenInfo.new(0.2), {
                    Color = unreadCount2 and Color3.fromRGB(255, 0, 0)
                        or Color3.fromRGB(80, 80, 80),
                    Transparency = unreadCount2 and 0.2 or 0.5,
                })
                :Play()
        end)
        chatButton.MouseButton1Click:Connect(function()
            runtimeState.markConversationRead(conversation.userId)
            openPrivateChat(conversation.username, conversation.userId)

            if runtimeState.parent37 then
                runtimeState.parent37:Destroy()
                runtimeState.parent37 = nil
                runtimeState.isEnabled7 = false
            end
        end)

        return parent40
    end
    local function refreshConversationList()
        for _18, child5 in ipairs(chatListScrollingFrame:GetChildren()) do
            if
                child5:IsA("Frame")
                and child5.Name ~= "MainLayout"
                and child5.Name ~= "FramePadding"
            then
                child5:Destroy()
            end
        end

        local conversationSummaries = runtimeState.getConversationSummaries()

        if #conversationSummaries ~= 0 then
            for i9, value15 in ipairs(conversationSummaries) do
                createFrame2(value15, i9)
            end

            return
        end

        local textLabel7 = Instance.new("TextLabel")

        textLabel7.Size = UDim2.new(1, 0, 0, 40)
        textLabel7.Position = UDim2.new(0, 0, 0.5, -20)
        textLabel7.AnchorPoint = Vector2.new(0, 0.5)
        textLabel7.BackgroundTransparency = 1
        textLabel7.Text = "💬 No hay conversaciones\nComienza un chat desde PvP o Trade"
        textLabel7.TextColor3 = Color3.fromRGB(150, 150, 150)
        textLabel7.TextSize = 11
        textLabel7.Font = Enum.Font.Gotham
        textLabel7.TextWrapped = true
        textLabel7.ZIndex = 1001
        textLabel7.Parent = chatListScrollingFrame
    end

    refreshConversationList()
    limpiarTodoButton.MouseButton1Click:Connect(function()
        runtimeState.history = {}
        runtimeState.unread = {}
        runtimeState.entries10 = {}
        saveChatHistory()
        refreshConversationList()
        updateChatNotificationsUI()
        showNotification("🗑️ Limpiado", "Todas las conversaciones eliminadas", 2)
    end)
    leerTodoButton.MouseButton1Click:Connect(function()
        for key3 in pairs(runtimeState.unread) do
            runtimeState.unread[key3] = nil
            runtimeState.entries10[key3] = nil
        end

        saveChatHistory()
        refreshConversationList()
        updateChatNotificationsUI()
        showNotification("✅ Read", "All messages marked as read", 2)
    end)

    local isEnabled8 = false
    local Position3
    local Position23

    conversacionesLabel.InputBegan:Connect(function(input3)
        if input3.UserInputType == Enum.UserInputType.MouseButton1 then
            isEnabled8 = true
            Position3 = input3.Position
            Position23 = runtimeState.parent37.Position

            local signalConnection5 = UserInputService.InputChanged:Connect(function(input23)
                if isEnabled8 and input23.UserInputType == Enum.UserInputType.MouseMovement then
                    local offset5 = input23.Position - Position3

                    runtimeState.parent37.Position = UDim2.new(
                        Position23.X.Scale,
                        Position23.X.Offset + offset5.X,
                        Position23.Y.Scale,
                        Position23.Y.Offset + offset5.Y
                    )
                end
            end)
            local signalConnection6

            signalConnection6 = UserInputService.InputEnded:Connect(function(input24)
                if input24.UserInputType == Enum.UserInputType.MouseButton1 then
                    isEnabled8 = false
                    signalConnection5:Disconnect()
                    signalConnection6:Disconnect()
                end
            end)
        end
    end)
    runtimeState.parent37.Destroying:Connect(function()
        runtimeState.isEnabled7 = false
        runtimeState.parent37 = nil
    end)
end
createSideTabChat = function(parent3)
    local parent46 = Instance.new("TextButton")

    parent46.Size = UDim2.new(0, 40, 0, 40)
    parent46.Position = UDim2.new(1, -3, 0.75, -20)
    parent46.Text = "💬"
    parent46.TextColor3 = Color3.fromRGB(100, 200, 255)
    parent46.TextSize = 14
    parent46.Font = Enum.Font.GothamBold
    parent46.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    parent46.BackgroundTransparency = 0.15
    parent46.BorderSizePixel = 1
    parent46.BorderColor3 = Color3.fromRGB(100, 200, 255)
    parent46.ZIndex = 1002
    parent46.Parent = parent3

    local uiCorner30 = Instance.new("UICorner")

    uiCorner30.CornerRadius = UDim.new(0, 8)
    uiCorner30.Parent = parent46
    table.insert(runtimeState.entries12, parent46)
    parent46.MouseEnter:Connect(function()
        TweenService:Create(parent46, TweenInfo.new(0.2), {
            BackgroundTransparency = 0.05,
            BackgroundColor3 = Color3.fromRGB(50, 50, 50),
        }):Play()
    end)
    parent46.MouseLeave:Connect(function()
        TweenService:Create(parent46, TweenInfo.new(0.2), {
            BackgroundTransparency = 0.15,
            BackgroundColor3 = Color3.fromRGB(30, 30, 30),
        }):Play()
    end)
    parent46.MouseButton1Click:Connect(function()
        openChatList()
    end)
    task.wait(0.1)
    updateChatNotificationsUI()

    return parent46
end

print("✅ Sistema de Chat con Historial cargado correctamente")

runtimeState.diamondSettings2 = {
    Diamond = {
        Color3.fromRGB(37, 196, 254),
        Color3.fromRGB(116, 212, 254),
        Color3.fromRGB(28, 137, 254),
        Color3.fromRGB(21, 64, 254),
        Color3.fromRGB(160, 162, 254),
        Color3.fromRGB(176, 255, 252),
    },
    Bloodrot = {
        Color3.fromRGB(145, 0, 27),
        Color3.fromRGB(154, 94, 100),
        Color3.fromRGB(75, 0, 7),
        Color3.fromRGB(72, 0, 2),
        Color3.fromRGB(121, 112, 112),
        Color3.fromRGB(255, 152, 154),
    },
    Candy = {
        Color3.fromRGB(255, 105, 180),
        Color3.fromRGB(255, 182, 193),
        Color3.fromRGB(200, 50, 150),
        Color3.fromRGB(255, 20, 147),
        Color3.fromRGB(255, 200, 220),
        Color3.fromRGB(255, 240, 245),
    },
    Lava = {
        Color3.fromRGB(200, 50, 0),
        Color3.fromRGB(255, 100, 0),
        Color3.fromRGB(150, 20, 0),
        Color3.fromRGB(100, 10, 0),
        Color3.fromRGB(255, 160, 0),
        Color3.fromRGB(255, 220, 100),
    },
    Galaxy = {
        Color3.fromRGB(60, 0, 120),
        Color3.fromRGB(100, 0, 180),
        Color3.fromRGB(30, 0, 80),
        Color3.fromRGB(180, 0, 255),
        Color3.fromRGB(80, 0, 160),
        Color3.fromRGB(200, 150, 255),
    },
    YinYang = {
        Color3.fromRGB(18, 18, 22),
        Color3.fromRGB(20, 20, 28),
        Color3.fromRGB(230, 230, 240),
        Color3.fromRGB(230, 230, 240),
        Color3.fromRGB(128, 128, 128),
        Color3.fromRGB(24, 24, 30),
    },
    Radioactive = {
        Color3.fromRGB(100, 255, 0),
        Color3.fromRGB(150, 255, 50),
        Color3.fromRGB(50, 200, 0),
        Color3.fromRGB(0, 150, 0),
        Color3.fromRGB(200, 255, 100),
        Color3.fromRGB(230, 255, 180),
    },
    Cursed = {
        Color3.fromRGB(255, 23, 23),
        Color3.fromRGB(180, 0, 0),
        Color3.fromRGB(120, 0, 0),
        Color3.fromRGB(80, 0, 0),
        Color3.fromRGB(255, 100, 100),
        Color3.fromRGB(255, 180, 180),
    },
    Divine = {
        Color3.fromRGB(255, 215, 0),
        Color3.fromRGB(255, 255, 200),
        Color3.fromRGB(200, 160, 0),
        Color3.fromRGB(255, 240, 150),
        Color3.fromRGB(18, 18, 22),
        Color3.fromRGB(255, 250, 220),
    },
    Cyber = {
        Color3.fromRGB(62, 155, 255),
        Color3.fromRGB(0, 100, 200),
        Color3.fromRGB(0, 50, 150),
        Color3.fromRGB(0, 150, 255),
        Color3.fromRGB(100, 200, 255),
        Color3.fromRGB(150, 230, 255),
    },
    Phantom = {
        Color3.fromRGB(65, 65, 65),
        Color3.fromRGB(0, 0, 0),
        Color3.fromRGB(108, 108, 108),
        Color3.fromRGB(45, 45, 45),
        Color3.fromRGB(68, 68, 68),
        Color3.fromRGB(255, 255, 255),
    },
    Crystal = {
        Color3.fromRGB(156, 158, 255),
        Color3.fromRGB(212, 214, 255),
        Color3.fromRGB(143, 96, 162),
        Color3.fromRGB(88, 79, 141),
        Color3.fromRGB(231, 170, 255),
        Color3.fromRGB(255, 255, 255),
    },
    Eclipse = {
        Color3.fromRGB(168, 185, 241),
        Color3.fromRGB(255, 255, 255),
        Color3.fromRGB(183, 151, 72),
        Color3.fromRGB(42, 37, 66),
        Color3.fromRGB(255, 255, 255),
        Color3.fromRGB(199, 166, 90),
    },
}
runtimeState.ReplicatedStorage3 = game:GetService("ReplicatedStorage")
runtimeState.replicatedStorage3 = runtimeState.ReplicatedStorage3

runtimeState.applyAnimalMutationAppearance = function(animalModel, animalName, mutationName)
    if not mutationName or mutationName == "None" then
        return
    end

    local Mutations

    pcall(function()
        Mutations = require(runtimeState.replicatedStorage3.Datas.Mutations)
    end)

    local MutationSurfaces = runtimeState.replicatedStorage3.MutationSurfaces
        and runtimeState.replicatedStorage3.MutationSurfaces:FindFirstChild(animalName)
    local Vfx = runtimeState.replicatedStorage3.Vfx
        and runtimeState.replicatedStorage3.Vfx:FindFirstChild(mutationName)

    if mutationName == "Rainbow" then
        animalModel:AddTag("RainbowModel")
    else
        local result512 = runtimeState.diamondSettings2[mutationName]

        if result512 then
            for _19, parent47 in animalModel:GetDescendants() do
                if parent47:IsA("BasePart") and not parent47:GetAttribute("IgnoreColor") then
                    pcall(function()
                        local MaterialVariant = parent47.MaterialVariant

                        if
                            MaterialVariant == "Strawberry Stud Light"
                            or MaterialVariant == "Strawberry Stud Dark"
                        then
                            parent47.MaterialVariant = mutationName .. " Strawberry Stud Light"

                            return
                        end

                        local attribute = parent47:GetAttribute(("%*Color"):format(mutationName))
                            or parent47:GetAttribute("Color")
                        local color = result512[math.clamp(
                            tonumber(attribute or 1) or 1,
                            1,
                            #result512
                        )] or result512[1]

                        if not color then
                            return
                        end

                        local SurfaceAppearance =
                            parent47:FindFirstChildOfClass("SurfaceAppearance")

                        if SurfaceAppearance then
                            SurfaceAppearance:Destroy()

                            if MutationSurfaces then
                                local clone2 = MutationSurfaces:Clone()

                                if mutationName == "Divine" then
                                    clone2.Color = result512[1] or color
                                else
                                    clone2.Color = color
                                end

                                clone2.Parent = parent47
                            end
                        else
                            parent47.Color = color
                        end

                        if parent47:GetAttribute("Neon") then
                            parent47.Material = Enum.Material.Neon
                        end
                    end)
                end
            end
        end

        if mutationName == "Galaxy" then
            for _20, descendant2 in animalModel:GetDescendants() do
                if descendant2:IsA("BasePart") and not descendant2:GetAttribute("IgnoreColor") then
                    pcall(function()
                        if
                            (
                                descendant2:GetAttribute("GalaxyColor")
                                or descendant2:GetAttribute("Color")
                                or 1
                            ) == 1
                        then
                            descendant2.Material = Enum.Material.Neon
                        end

                        descendant2.MaterialVariant = "Galaxy Stud"
                    end)
                end
            end
        elseif mutationName == "Lava" then
            for _21, descendant3 in animalModel:GetDescendants() do
                if descendant3:IsA("BasePart") and not descendant3:GetAttribute("IgnoreColor") then
                    pcall(function()
                        if
                            (
                                descendant3:GetAttribute("LavaColor")
                                or descendant3:GetAttribute("Color")
                                or 1
                            ) == 1
                        then
                            descendant3.Material = Enum.Material.Neon
                        end
                    end)
                end
            end
        elseif mutationName == "YinYang" then
            for _22, descendant4 in animalModel:GetDescendants() do
                if descendant4:IsA("BasePart") and not descendant4:GetAttribute("IgnoreColor") then
                    pcall(function()
                        local attribute2 = descendant4:GetAttribute("YinYangColor")

                        attribute2 = attribute2 or descendant4:GetAttribute("Color") or 1

                        if attribute2 == 3 or attribute2 == 4 then
                            descendant4.Material = Enum.Material.Neon
                        end
                    end)
                end
            end
        elseif mutationName == "Divine" then
            local attribute3 = animalModel:GetAttribute("EmissiveStrength") or 2

            for _23, descendant5 in animalModel:GetDescendants() do
                if descendant5:IsA("SurfaceAppearance") then
                    pcall(function()
                        descendant5.EmissiveStrength = attribute3
                    end)
                end

                if descendant5:IsA("BasePart") and not descendant5:GetAttribute("IgnoreColor") then
                    pcall(function()
                        local attribute22 = descendant5:GetAttribute("DivineColor")
                            or descendant5:GetAttribute("Color")
                            or 1

                        if attribute22 == 2 then
                            descendant5.Material = Enum.Material.Neon
                        end

                        if not descendant5:GetAttribute("Divine*MaterialMode") then
                            animalModel:GetAttribute("Divine*MaterialMode")
                        end

                        if descendant5:GetAttribute("Divine*Stud") == false then
                            descendant5.MaterialVariant = ""
                        elseif
                            descendant5.MaterialVariant == "Custom Stud"
                            or descendant5:GetAttribute("Divine*Stud") == true
                        then
                            descendant5.Material = Enum.Material.SmoothPlastic
                            descendant5.MaterialVariant = "Divine Stud"
                        elseif attribute22 ~= 2 and attribute22 ~= 6 then
                            descendant5.Material = Enum.Material.SmoothPlastic
                            descendant5.MaterialVariant = "Divine Stud"
                        end
                    end)
                end
            end
        elseif mutationName == "Radioactive" then
            for _24, descendant6 in animalModel:GetDescendants() do
                if descendant6:IsA("BasePart") and not descendant6:GetAttribute("IgnoreColor") then
                    pcall(function()
                        local attribute4 = descendant6:GetAttribute("RadioactiveColor")
                            or descendant6:GetAttribute("Color")
                            or 1

                        if attribute4 == 2 then
                            descendant6.Material = Enum.Material.Neon
                        end

                        if descendant6:GetAttribute("Radioactive*Stud") == false then
                            descendant6.MaterialVariant = ""
                        elseif
                            descendant6.MaterialVariant == "Custom Stud"
                            or descendant6:GetAttribute("Radioactive*Stud") == true
                        then
                            descendant6.Material = Enum.Material.SmoothPlastic
                            descendant6.MaterialVariant = "Radioactive Stud"
                        elseif attribute4 ~= 2 and attribute4 ~= 6 then
                            descendant6.Material = Enum.Material.SmoothPlastic
                            descendant6.MaterialVariant = "Radioactive Stud"
                        end
                    end)
                end
            end
        elseif mutationName == "Crystal" then
            for _25, descendant7 in animalModel:GetDescendants() do
                if descendant7:IsA("BasePart") and not descendant7:GetAttribute("IgnoreColor") then
                    pcall(function()
                        local attribute5 = descendant7:GetAttribute("CrystalColor")
                            or descendant7:GetAttribute("Color")
                            or 1

                        if attribute5 == 2 then
                            descendant7.Material = Enum.Material.Neon
                        end

                        if descendant7:GetAttribute("Crystal*Stud") == false then
                            descendant7.MaterialVariant = ""
                        elseif
                            descendant7.MaterialVariant == "Custom Stud"
                            or descendant7:GetAttribute("Radioactive*Stud") == true
                        then
                            descendant7.Material = Enum.Material.SmoothPlastic
                            descendant7.MaterialVariant = "Crystal Stud"
                        elseif attribute5 ~= 2 and attribute5 ~= 6 then
                            descendant7.Material = Enum.Material.SmoothPlastic
                            descendant7.MaterialVariant = "Crystal Stud"
                        end
                    end)
                end
            end
        elseif mutationName == "Cursed" then
            for _26, descendant8 in animalModel:GetDescendants() do
                if descendant8:IsA("BasePart") then
                    if not descendant8:GetAttribute("IgnoreColor") then
                        pcall(function()
                            local attribute6 = descendant8:GetAttribute("CursedColor")
                                or descendant8:GetAttribute("Color")
                                or 1

                            if attribute6 == 2 then
                                descendant8.Material = Enum.Material.Neon
                            end

                            if descendant8:GetAttribute("Cursed*Stud") == false then
                                descendant8.MaterialVariant = ""
                            elseif
                                descendant8.MaterialVariant == "Custom Stud"
                                or descendant8:GetAttribute("Cursed*Stud") == true
                                or attribute6 ~= 2 and attribute6 ~= 6
                            then
                                descendant8.Material = Enum.Material.SmoothPlastic
                                descendant8.MaterialVariant = "Cursed Stud"
                                descendant8.Color = Color3.fromRGB(255, 23, 23)
                            end

                            local SurfaceAppearance2 =
                                descendant8:FindFirstChildOfClass("SurfaceAppearance")

                            if SurfaceAppearance2 then
                                if not descendant8:GetAttribute("Cursed*IgnoreSurfaceColor") then
                                    SurfaceAppearance2.Color = Color3.fromRGB(255, 23, 23)
                                end

                                if descendant8:GetAttribute("IgnoreSurface") then
                                    SurfaceAppearance2:Destroy()
                                end
                            end
                        end)
                    end
                end
            end
        elseif mutationName == "Cyber" then
            for _27, parent48 in animalModel:GetDescendants() do
                if
                    parent48:IsA("BasePart")
                    and parent48.Transparency ~= 1
                    and not parent48:GetAttribute("IgnoreColor")
                then
                    pcall(function()
                        local attribute7 = parent48:GetAttribute("Cyber*Color")
                            or parent48:GetAttribute("Color")
                        local numericValue = tonumber(attribute7 or 1) or 1
                        local SurfaceAppearance3 =
                            parent48:FindFirstChildOfClass("SurfaceAppearance")

                        if parent48:GetAttribute("Eyes") then
                            parent48.Color = Color3.fromRGB(62, 155, 255)
                            parent48.Transparency = 0.25
                            parent48.Material = Enum.Material.Neon

                            return
                        end

                        if numericValue == 7 then
                            parent48.Material = Enum.Material.Neon
                        elseif numericValue == 4 then
                            parent48.Transparency = 0.5
                            parent48.Material = Enum.Material.SmoothPlastic
                            parent48.MaterialVariant = "Tech Stud"
                            parent48.Color = Color3.fromRGB(62, 155, 255)
                        elseif numericValue == 3 then
                            parent48.Material = Enum.Material.Glass
                            parent48.Transparency = 0.5

                            if not SurfaceAppearance3 and parent48.ClassName == "MeshPart" then
                                Instance.new("SurfaceAppearance").Parent = parent48
                            end
                        elseif numericValue == 1 then
                            parent48.Material = Enum.Material.Glass
                            parent48.Transparency = 0.25

                            if not SurfaceAppearance3 and parent48.ClassName == "MeshPart" then
                                Instance.new("SurfaceAppearance").Parent = parent48
                            end
                        end

                        local SurfaceAppearance22 =
                            parent48:FindFirstChildOfClass("SurfaceAppearance")

                        if SurfaceAppearance22 then
                            local scaledValue = parent48.Size.X * parent48.Size.Y * parent48.Size.Z

                            parent48.Transparency = 0
                            parent48.Material = Enum.Material.Neon
                            SurfaceAppearance22.AlphaMode = Enum.AlphaMode.Overlay
                            SurfaceAppearance22.EmissiveTint = Color3.fromRGB(255, 255, 255)

                            if scaledValue > 3 then
                                SurfaceAppearance22.Color = Color3.fromRGB(35, 75, 115)
                                SurfaceAppearance22.EmissiveStrength = 50
                            else
                                SurfaceAppearance22.Color = Color3.fromRGB(0, 25, 30)
                                SurfaceAppearance22.EmissiveStrength = 25
                            end
                        end
                    end)
                end
            end
        end
    end

    if Vfx then
        local VfxInstance = animalModel:FindFirstChild("VfxInstance")

        if VfxInstance then
            for _28, child22 in Vfx:GetChildren() do
                pcall(function()
                    child22:Clone().Parent = VfxInstance
                end)
            end
        end
    end
end

applyMutationEffects = function(animalModel2, mutationName2, animalName2)
    if mutationName2 then
        if mutationName2 ~= "None" then
            runtimeState.applyAnimalMutationAppearance(
                animalModel2,
                animalName2 or animalModel2.Name,
                mutationName2
            )

            return
        end
    end
end

runtimeState.createTraitBadges = function(traits2, parent4)
    if not traits2 or type(traits2) ~= "table" or #traits2 == 0 then
        return
    end

    local parent49 = Instance.new("Frame")

    parent49.Size = UDim2.new(0, 0, 0, 22)
    parent49.BackgroundTransparency = 1
    parent49.AutomaticSize = Enum.AutomaticSize.X
    parent49.ZIndex = 2000
    parent49.Parent = parent4

    local uiListLayout12 = Instance.new("UIListLayout")

    uiListLayout12.FillDirection = Enum.FillDirection.Horizontal
    uiListLayout12.Padding = UDim.new(0, 3)
    uiListLayout12.HorizontalAlignment = Enum.HorizontalAlignment.Left
    uiListLayout12.VerticalAlignment = Enum.VerticalAlignment.Center
    uiListLayout12.Parent = parent49

    for _29, value16 in ipairs(traits2) do
        local result52 = runtimeState.ballSettings[value16]

        if result52 and result52.Icon then
            local parent50 = Instance.new("ImageLabel")

            parent50.Size = UDim2.new(0, 18, 0, 18)
            parent50.Image = result52.Icon
            parent50.BackgroundTransparency = 1
            parent50.ZIndex = 2000
            parent50.Parent = parent49

            local parent51 = Instance.new("TextLabel")

            parent51.Size = UDim2.new(0, 90, 0, 22)
            parent51.Position = UDim2.new(0, -40, 1, 2)
            parent51.Text = result52.Display
            parent51.TextSize = 10
            parent51.TextColor3 = Color3.new(1, 1, 1)
            parent51.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            parent51.BackgroundTransparency = 0.2
            parent51.BorderSizePixel = 0
            parent51.Visible = false
            parent51.ZIndex = 3000
            parent51.Parent = parent50

            local uiCorner31 = Instance.new("UICorner")

            uiCorner31.CornerRadius = UDim.new(0, 4)
            uiCorner31.Parent = parent51
            parent50.MouseEnter:Connect(function()
                parent51.Visible = true
                parent51.ZIndex = 3000

                if parent51.Parent then
                    parent51.Parent.ZIndex = 3000
                end
            end)
            parent50.MouseLeave:Connect(function()
                parent51.Visible = false
            end)
        end
    end
end

runtimeState.Net = game.ReplicatedStorage.Packages.Net
runtimeState.scannedSettings = {
    scanned = false,
    duelRemote = nil,
    tradeRemote = nil,
}

runtimeState.matchesRemoteServiceName = function(remoteName)
    if remoteName then
        if type(remoteName) == "string" then
            local match3 = remoteName:match("^RF/(.+)$")

            match3 = match3 or remoteName

            return #match3 >= 32 and not match3:find("/")
        end
    end

    return false
end
runtimeState.findServiceRemote = function(serviceName)
    local children = runtimeState.Net:GetChildren()
    local i32

    for i10, child6 in ipairs(children) do
        if child6.Name == "RF/" .. serviceName then
            i32 = i10

            break
        end
    end

    if not i32 then
        return nil
    end

    for i11 = 1, 5 do
        local offset6 = i32 - i11

        if offset6 >= 1 then
            local result53 = children[offset6]

            if
                result53
                and result53:IsA("RemoteFunction")
                and runtimeState.matchesRemoteServiceName(result53.Name)
            then
                return result53
            end
        end

        local combinedValue = i32 + i11

        if combinedValue <= #children then
            local result54 = children[combinedValue]

            if
                result54
                and result54:IsA("RemoteFunction")
                and runtimeState.matchesRemoteServiceName(result54.Name)
            then
                return result54
            end
        end
    end

    return nil
end
runtimeState.cacheInvitationRemotes = function()
    if runtimeState.scannedSettings.scanned then
        return true
    end

    runtimeState.scannedSettings.duelRemote =
        runtimeState.findServiceRemote("uelsMachineService/Invite")
    runtimeState.scannedSettings.tradeRemote = runtimeState.findServiceRemote("radeService/Invite")
    runtimeState.scannedSettings.scanned = true

    if runtimeState.scannedSettings.duelRemote then
        print("✅ Duel Remote guardado:", runtimeState.scannedSettings.duelRemote.Name)
    end

    if runtimeState.scannedSettings.tradeRemote then
        print("✅ Trade Remote guardado:", runtimeState.scannedSettings.tradeRemote.Name)
    end

    return runtimeState.scannedSettings.duelRemote ~= nil
        or runtimeState.scannedSettings.tradeRemote ~= nil
end
runtimeState.sendDuelInvitationThroughGui = function(username5)
    if not username5 or username5 == "" then
        return false, "Invalid username"
    end

    local ok8, result55 = pcall(function()
        local PlayerGui3 = Players.LocalPlayer:WaitForChild("PlayerGui", 2)

        if not PlayerGui3 then
            return false, "PlayerGui no encontrado"
        end

        local DuelsMachinePlayerList = PlayerGui3:FindFirstChild("DuelsMachinePlayerList")

        if not DuelsMachinePlayerList then
            return false, "GUI de Duelos no encontrada"
        end

        local DuelsMachinePlayerList2 =
            DuelsMachinePlayerList:FindFirstChild("DuelsMachinePlayerList")

        if not DuelsMachinePlayerList2 then
            return false, "Contenedor de Duelos no encontrado"
        end

        local SearchFrame = DuelsMachinePlayerList2:FindFirstChild("SearchFrame")

        SearchFrame = SearchFrame and SearchFrame:FindFirstChild("SearchBox")

        if not SearchFrame or not SearchFrame:IsA("TextBox") then
            return false, "Search box not found"
        end

        local GlobalList = DuelsMachinePlayerList2:FindFirstChild("GlobalList")

        if not GlobalList then
            return false, "Lista de jugadores no encontrada"
        end

        SearchFrame.Text = ""
        task.wait(0.2)
        SearchFrame.Text = username5
        pcall(function()
            firesignal(SearchFrame.FocusLost, true)
        end)
        task.wait(1.5)

        local text112 = string.lower(username5)

        for _30, child7 in ipairs(GlobalList:GetChildren()) do
            if not child7.Name then
                continue
            end

            local Name23 = child7.Name

            if string.lower(Name23:match("^(.+)_%d+$") or Name23) ~= text112 then
                continue
            end

            local Send6
            local Fill = child7:FindFirstChild("Fill")

            if Fill then
                Send6 = Fill:FindFirstChild("Send")
            end

            if not Send6 or not Send6:IsA("ImageButton") and not Send6:IsA("TextButton") then
                print("[Duel] ERROR: Send button no encontrado en", child7.Name)

                if Fill then
                    for _31 in ipairs(Fill:GetChildren()) do
                    end
                end

                return false, "Jugador no encontrado en la lista"
            end

            firesignal(Send6.MouseButton1Click)
            firesignal(Send6.Activated)

            return true, "Invite sent"
        end

        return false, "Jugador no encontrado en la lista"
    end)

    if not ok8 then
        return false, "Fallback error: " .. tostring(result55)
    end

    return true, "Success"
end
runtimeState.sendTradeInvitationThroughGui = function(username6)
    if not username6 or username6 == "" then
        return false, "Invalid username"
    end

    local ok9, result56 = pcall(function()
        local PlayerGui4 = Players.LocalPlayer:WaitForChild("PlayerGui", 2)

        if not PlayerGui4 then
            return false, "PlayerGui no encontrado"
        end

        local TradePlayerList = PlayerGui4:FindFirstChild("TradePlayerList")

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

        local SearchFrame2 = Players2:FindFirstChild("SearchFrame")

        SearchFrame2 = SearchFrame2 and SearchFrame2:FindFirstChild("SearchBox")

        if not SearchFrame2 or not SearchFrame2:IsA("TextBox") then
            return false, "Search box not found"
        end

        local List = Players2:FindFirstChild("List")

        if not List then
            return false, "Lista de jugadores no encontrada"
        end

        SearchFrame2.Text = ""
        task.wait(0.2)
        SearchFrame2.Text = username6
        pcall(function()
            firesignal(SearchFrame2.FocusLost, true)
        end)
        task.wait(1.5)

        local text12 = string.lower(username6)

        for _32, child8 in ipairs(List:GetChildren()) do
            if not child8.Name then
                continue
            end

            local Name24 = child8.Name

            if string.lower(Name24:match("^(.+)_%d+$") or Name24) ~= text12 then
                continue
            end

            local Send7
            local Fill2 = child8:FindFirstChild("Fill")

            if Fill2 then
                Send7 = Fill2:FindFirstChild("Send")
            end

            if not Send7 or not Send7:IsA("ImageButton") and not Send7:IsA("TextButton") then
                print("[Trade] ERROR: Send button no encontrado en", child8.Name)

                if Fill2 then
                    for _33 in ipairs(Fill2:GetChildren()) do
                    end
                end

                return false, "Jugador no encontrado en la lista"
            end

            firesignal(Send7.MouseButton1Click)
            firesignal(Send7.Activated)

            return true, "Solicitud enviada"
        end

        return false, "Jugador no encontrado en la lista"
    end)

    if not ok9 then
        return false, "Fallback error: " .. tostring(result56)
    end

    return true, "Success"
end
runtimeState.sendDuelInvitationOptimized = function(userId72, username7)
    if not runtimeState.scannedSettings.scanned then
        runtimeState.cacheInvitationRemotes()
    end

    if runtimeState.scannedSettings.duelRemote then
        local ok10 = pcall(function()
            return runtimeState.scannedSettings.duelRemote:InvokeServer(userId72)
        end)

        if ok10 then
            showNotification("⚔️ Duel", string.format("Enviada a %s", username7), 3, false)

            return true
        end
    end

    local result552, result562 = runtimeState.sendDuelInvitationThroughGui(username7)

    if not result552 then
        showNotification("❌ Duel Failed", result562, 4, true)

        return false
    end

    showNotification("⚔️ Duel", string.format("Enviada a %s", username7), 3, false)

    return true
end
runtimeState.sendTradeRequestOptimized = function(userId8, username8)
    if not runtimeState.scannedSettings.scanned then
        runtimeState.cacheInvitationRemotes()
    end

    if runtimeState.scannedSettings.tradeRemote then
        local ok11 = pcall(function()
            return runtimeState.scannedSettings.tradeRemote:InvokeServer(
                "afb005f9-6e81-4e0a-8bb0-3555938a9658",
                userId8
            )
        end)

        if ok11 then
            showNotification("📦 Trade", string.format("Enviada a %s", username8), 3, false)

            return true
        end
    end

    local result57, result58 = runtimeState.sendTradeInvitationThroughGui(username8)

    if result57 then
        showNotification("📦 Trade", string.format("Enviada a %s", username8), 3, false)

        return true
    end

    showNotification("❌ Trade Failed", result58, 4, true)

    return false
end

_G.sendDuelInvitationOptimized = runtimeState.sendDuelInvitationOptimized
_G.sendTradeRequestOptimized = runtimeState.sendTradeRequestOptimized
task.spawn(function()
    task.wait(2)
    runtimeState.cacheInvitationRemotes()
end)

runtimeState.findLocalPlayerPlot = function()
    if _lockedPlot then
        if _lockedPlot.Parent then
            return _lockedPlot
        end
    end

    _lockedPlot = nil

    local Plots = workspace:FindFirstChild("Plots")

    if not Plots then
        warn("[getMyPlot] No existe workspace.Plots")

        return nil
    end

    local Character2 = LocalPlayer.Character
    local HumanoidRootPart = Character2 and Character2:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        warn("[getMyPlot] HumanoidRootPart not found")

        return nil
    end

    local child32
    local huge = math.huge

    for _34, child9 in ipairs(Plots:GetChildren()) do
        local Spawn = child9:FindFirstChild("Spawn")

        if Spawn and Spawn:IsA("BasePart") then
            local Magnitude = (Spawn.Position - HumanoidRootPart.Position).Magnitude

            if Magnitude < huge then
                huge = Magnitude
                child32 = child9
            end
        end
    end

    if child32 then
        _lockedPlot = child32
        print("[getMyPlot] Plot detectado:", child32.Name, "distancia:", math.floor(huge))
    end

    return child32
end
runtimeState.findTextInObject = function(object)
    if not object then
        return nil
    end

    if
        (object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox"))
        and object.Text ~= ""
    then
        return object.Text
    end

    for _35, descendant9 in ipairs(object:GetDescendants()) do
        if
            (
                descendant9:IsA("TextLabel")
                or descendant9:IsA("TextButton")
                or descendant9:IsA("TextBox")
            ) and descendant9.Text ~= ""
        then
            return descendant9.Text
        end
    end

    return nil
end
runtimeState.findFirstNamedDescendant = function(parent5, names)
    if not parent5 then
        return nil
    end

    for _36, value17 in ipairs(names) do
        local result59 = parent5:FindFirstChild(value17, true)

        if result59 then
            return result59
        end
    end

    return nil
end
runtimeState.readAnimalDisplayName = function(overhead)
    local firstNamedDescendant = runtimeState.findFirstNamedDescendant(overhead, {
        "DisplayName",
        "Name",
        "Title",
    })

    return runtimeState.findTextInObject(firstNamedDescendant) or "Desconocido"
end
runtimeState.readAnimalGeneration = function(overhead2)
    local firstNamedDescendant2 = runtimeState.findFirstNamedDescendant(overhead2, {
        "Generation",
        "Gen",
        "Cash",
        "Income",
    })

    return runtimeState.findTextInObject(firstNamedDescendant2) or "Desconocido"
end
runtimeState.extractAssetIdentifier = function(assetReference)
    if type(assetReference) == "string" then
        return assetReference:match("rbxassetid://(%d+)")
            or assetReference:match("[?&]id=(%d+)")
            or assetReference:match("(%d+)")
    end

    return nil
end

runtimeState.entries16 = {}

for name, data2 in pairs(runtimeState.ballSettings) do
    if type(data2) == "table" then
        local result60 = runtimeState.extractAssetIdentifier(data2.Icon)

        if result60 then
            runtimeState.entries16[result60] = {
                name = name,
                display = data2.Display or name,
                data = data2,
            }
        end
    end
end

runtimeState.buildTraitCatalog = function(traitDefinitions)
    local entries17 = {}
    local entries18 = {}
    local entries19 = {}

    if type(traitDefinitions) ~= "table" then
        return "None", entries18
    end

    for _37, value18 in ipairs(traitDefinitions) do
        local imageId

        if type(value18) == "table" then
            imageId = value18.imageId or value18.image or value18.Icon
        elseif type(value18) == "string" then
            imageId = value18
        end

        local imageId2 = runtimeState.extractAssetIdentifier(imageId)
        local imageId22 = imageId2 and runtimeState.entries16[imageId2]

        if not imageId22 or entries19[imageId22.name] then
            if imageId2 and not entries19["unknown_" .. imageId2] then
                entries19["unknown_" .. imageId2] = true
                table.insert(entries18, {
                    name = nil,
                    display = nil,
                    imageId = imageId2,
                    unknown = true,
                })
                warn("[resolveTraits] Trait no reconocido. Image ID:", imageId2)
            end
        else
            entries19[imageId22.name] = true
            table.insert(entries17, imageId22.display)
            table.insert(entries18, {
                name = imageId22.name,
                display = imageId22.display,
                imageId = imageId2,
                icon = imageId22.data.Icon,
                color = imageId22.data.Color,
            })
        end
    end

    if #entries17 == 0 then
        return "None", entries18
    end

    return table.concat(entries17, ", "), entries18
end
runtimeState.readAnimalTraits = function(overhead3)
    local Traits = overhead3:FindFirstChild("Traits", true)

    if not Traits then
        return {}
    end

    local entries20 = {}
    local entries21 = {}

    for _38, child10 in ipairs(Traits:GetChildren()) do
        if child10.Name == "Template" and child10:IsA("GuiObject") and child10.Visible then
            local object2

            if child10:IsA("ImageLabel") or child10:IsA("ImageButton") then
                object2 = child10
            else
                object2 = child10:FindFirstChildWhichIsA("ImageLabel", true)
                    or child10:FindFirstChildWhichIsA("ImageButton", true)
            end

            if object2 and object2.Visible then
                if object2.Image ~= "" then
                    local imageId3 = runtimeState.extractAssetIdentifier(object2.Image)

                    if imageId3 and not entries21[imageId3] then
                        entries21[imageId3] = true
                        table.insert(entries20, {
                            name = child10.Name,
                            imageId = imageId3,
                            image = object2.Image,
                            object = object2,
                        })
                    end
                end
            end
        end
    end

    return entries20
end
runtimeState.normalizeSearchText = function(text22)
    if type(text22) == "string" then
        return text22:lower():gsub("%s+", " "):match("^%s*(.-)%s*$")
    end

    return ""
end
runtimeState.parseGenerationAmount = function(generationText)
    if type(generationText) ~= "string" then
        return nil
    end

    local match4, result61 = generationText
        :gsub("%$", "")
        :gsub(",", "")
        :gsub("/s", "")
        :gsub("%s+", "")
        :upper()
        :match("([%d%.]+)([KMBTQ]?)")
    local numericValue2 = tonumber(match4)

    if numericValue2 then
        return numericValue2
            * (
                ({
                    K = 1000,
                    M = 1000000,
                    B = 1e9,
                    T = 1e12,
                    Q = 1e15,
                })[result61] or 1
            )
    end

    return nil
end
runtimeState.doesAnimalNameMatch = function(firstName, secondName, animalModel3)
    local result62 = runtimeState.normalizeSearchText(firstName)
    local result63 = runtimeState.normalizeSearchText(secondName)

    if result62 == result63 then
        return true
    end

    local animals = runtimeState.Animals and runtimeState.Animals[firstName]

    if animals then
        if
            runtimeState.normalizeSearchText(animals.DisplayName or animals.Name or firstName)
            == result63
        then
            return true
        end
    end

    if animalModel3 then
        if runtimeState.normalizeSearchText(animalModel3.Name) == result62 then
            return true
        end

        local Model = animalModel3:FindFirstAncestorOfClass("Model")

        if Model and runtimeState.normalizeSearchText(Model.Name) == result62 then
            return true
        end
    end

    return false
end
runtimeState.isPointInsidePart = function(worldPosition, part)
    if typeof(worldPosition) ~= "Vector3" then
        return false
    end

    if not part or not part:IsA("BasePart") then
        return false
    end

    local result64 = part.CFrame:PointToObjectSpace(worldPosition)
    local scaledValue2 = part.Size * 0.5

    return math.abs(result64.X) <= scaledValue2.X
        and math.abs(result64.Y) <= scaledValue2.Y
        and math.abs(result64.Z) <= scaledValue2.Z
end
runtimeState.readAnimalMutation = function(overhead4)
    local firstNamedDescendant3 = runtimeState.findFirstNamedDescendant(overhead4, {
        "Mutation",
        "Mutations",
        "MutationLabel",
    })

    return runtimeState.findTextInObject(firstNamedDescendant3) or "None"
end
runtimeState.collectAnimalListingData = function(animalName3)
    local localPlayerPlot = runtimeState.findLocalPlayerPlot()

    if not localPlayerPlot then
        warn("[getAnimalFullData] Plot not found")

        return nil
    end

    local StealHitbox = localPlayerPlot:FindFirstChild("StealHitbox", true)

    if not StealHitbox or not StealHitbox:IsA("BasePart") then
        warn("[getAnimalFullData] No existe StealHitbox en:", localPlayerPlot:GetFullName())

        return nil
    end

    local Debris = workspace:FindFirstChild("Debris")

    if not Debris then
        warn("[getAnimalFullData] No existe workspace.Debris")

        return nil
    end

    for _39, child11 in ipairs(Debris:GetChildren()) do
        if child11.Name ~= "FastOverheadTemplate" then
            continue
        end

        local SurfaceGui = child11:FindFirstChildWhichIsA("SurfaceGui", true)
        local Adornee = SurfaceGui and SurfaceGui.Adornee

        if
            not SurfaceGui
            or not Adornee
            or not Adornee:IsA("BasePart")
            or not runtimeState.isPointInsidePart(Adornee.Position, StealHitbox)
        then
            continue
        end

        local name2 = runtimeState.readAnimalDisplayName(SurfaceGui)
        local result65 = runtimeState.readAnimalMutation(SurfaceGui)
        local genText2 = runtimeState.readAnimalGeneration(SurfaceGui)

        if name2 ~= "Desconocido" and genText2 ~= "Desconocido" and result65 ~= "Desconocido" then
            if not runtimeState.doesAnimalNameMatch(animalName3, name2, Adornee) then
                continue
            end

            local result66 = runtimeState.readAnimalTraits(SurfaceGui)
            local traits3, traitsData = runtimeState.buildTraitCatalog(result66)
            local animals2 = runtimeState.Animals and runtimeState.Animals[animalName3]

            return {
                name = name2,
                modelName = animalName3,
                rarity = animals2 and animals2.Rarity or "Unknown",
                genValue = runtimeState.parseGenerationAmount(genText2),
                genText = genText2,
                mutation = result65 ~= "" and result65 or "None",
                traits = traits3,
                traitsData = traitsData,
                slot = Adornee.Name,
                adornee = Adornee,
                position = Adornee.Position,
                template = child11,
            }
        end
    end

    return nil
end

sendAnimalToPvPAPI = function(animalName4)
    if not runtimeState.tryBeginListing() then return false end
    if runtimeState.isPremiumUsername(LocalPlayer.Name) then
        runtimeState.rememberPremiumListing(LocalPlayer.Name)
    end

    local result67 = runtimeState.collectAnimalListingData(animalName4)

    local data3 = {
        userId = LocalPlayer.UserId,
        username = LocalPlayer.Name,
        animal = animalName4,
        animalDisplayName = result67 and result67.name or animalName4,
        rarity = result67 and result67.rarity or "Unknown",
        genValue = result67 and result67.genValue or 0,
        genText = result67 and result67.genText or "$0/s",
        mutation = result67 and result67.mutation or "None",
        traits = result67 and result67.traits or "None",
    }

    data3.timestamp = os.time()

    local idSettings = {
        id = "pending_" .. tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999)),
        userId = LocalPlayer.UserId,
        username = LocalPlayer.Name,
        animal = animalName4,
        animalDisplayName = result67 and result67.name or animalName4,
        rarity = result67 and result67.rarity or "Unknown",
    }
    local genText = result67 and result67.genText

    idSettings.genText = genText or "$0/s"
    idSettings.mutation = result67 and result67.mutation or "None"
    idSettings.traits = result67 and result67.traits or "None"
    idSettings.timestamp = os.time()
    idSettings.genValue = result67 and result67.genValue or 0
    -- Always keep local card visible (even while disconnected)
    table.insert(runtimeState.pvpListings, 1, idSettings)

    if #runtimeState.pvpListings > 24 then
        table.remove(runtimeState.pvpListings)
    end

    if
        not runtimeState.isInterfacePaused
        and runtimeState.isPvpFinderOpen
        and runtimeState.parent11
    then
        updatePlayersListIncremental()
    end

    if not runtimeState.isSocketConnected then
        showNotification("📌 Saved locally", "No server — post shown locally only", 3, true)
        return false
    end

    local Send8 = runtimeState.socketConnection and (runtimeState.socketConnection.Send or runtimeState.socketConnection.send)

    if not Send8 then
        showNotification("❌ Error", "WebSocket does not support sending", 3, true)

        return false
    end

    local json6 = HttpService:JSONEncode({
        type = "new_duel",
        data = data3,
    })
    local ok12, result68 = pcall(function()
        Send8(runtimeState.socketConnection, json6)
    end)

    if not ok12 then
        showNotification("❌ Error", "Failed to send: " .. tostring(result68), 3, true)

        return false
    end

    showNotification("✅ Duelo Publicado", string.format("%s added to the list", animalName4), 2)

    return true
end
sendAnimalToTradeAPI = function(animalName5)
    if not runtimeState.tryBeginListing() then return false end
    if runtimeState.isPremiumUsername(LocalPlayer.Name) then
        runtimeState.rememberPremiumListing(LocalPlayer.Name)
    end

    local result682 = runtimeState.collectAnimalListingData(animalName5)

    if not runtimeState.isSocketConnected then
        showNotification("❌ WebSocket Error", "No server connection", 3, true)

        return false
    end

    local id = "local_" .. tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999))

    runtimeState.cachedAnimalAssets[id] = true

    local data4 = {
        userId = LocalPlayer.UserId,
        username = LocalPlayer.Name,
        animal = animalName5,
        status = "looking",
        animalDisplayName = result682 and result682.name or animalName5,
        rarity = result682 and result682.rarity or "Unknown",
        genValue = result682 and result682.genValue or 0,
        genText = result682 and result682.genText or "$0/s",
        mutation = result682 and result682.mutation or "None",
    }
    local traits = result682 and result682.traits

    data4.traits = traits or "None"
    data4.timestamp = os.time()

    local idSettings2 = {
        id = id,
        userId = LocalPlayer.UserId,
        username = LocalPlayer.Name,
        animal = animalName5,
        status = "looking",
        animalDisplayName = result682 and result682.name or animalName5,
        rarity = result682 and result682.rarity or "Unknown",
        genText = result682 and result682.genText or "$0/s",
        mutation = result682 and result682.mutation or "None",
        traits = result682 and result682.traits or "None",
        timestamp = os.time(),
    }

    table.insert(runtimeState.tradeListings, 1, idSettings2)

    if #runtimeState.tradeListings > 24 then
        table.remove(runtimeState.tradeListings)
    end

    if
        not runtimeState.isInterfacePaused
        and runtimeState.isTradeFinderOpen
        and runtimeState.parent12
    then
        updateTradePlayersListIncremental()
    end

    local Send9 = runtimeState.socketConnection.Send or runtimeState.socketConnection.send

    if not Send9 then
        showNotification("❌ Error", "WebSocket does not support sending", 3, true)
        runtimeState.cachedAnimalAssets[id] = nil

        return false
    end

    local json7 = HttpService:JSONEncode({
        type = "new_trade",
        data = data4,
    })
    local ok13, result69 = pcall(function()
        Send9(runtimeState.socketConnection, json7)
    end)

    if not ok13 then
        showNotification("❌ Error", "Failed to send: " .. tostring(result69), 3, true)
        runtimeState.cachedAnimalAssets[id] = nil

        return false
    end

    runtimeState.cachedAnimalAssets[id] = nil

    return true
end
sendSkinToPvPAPI = function(skinName)
    if not runtimeState.tryBeginListing() then return false end
    if runtimeState.isPremiumUsername(LocalPlayer.Name) then
        runtimeState.rememberPremiumListing(LocalPlayer.Name)
    end

    if not runtimeState.isSocketConnected then
        showNotification("❌ WebSocket Error", "No server connection", 3, true)

        return false
    end

    local data5 = {
        userId = LocalPlayer.UserId,
        username = LocalPlayer.Name,
        animal = skinName,
        animalDisplayName = "✨ " .. skinName .. " (Skin)",
        rarity = "Skin",
        genText = "🌟 Skin",
        mutation = "None",
        traits = "None",
        type = "skin",
        timestamp = os.time(),
    }

    table.insert(runtimeState.pvpListings, 1, {
        id = "pending_skin_" .. tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999)),
        userId = LocalPlayer.UserId,
        username = LocalPlayer.Name,
        animal = skinName,
        animalDisplayName = "✨ " .. skinName .. " (Skin)",
        rarity = "Skin",
        genText = "🌟 Skin",
        mutation = "None",
        traits = "None",
        timestamp = os.time(),
    })

    if #runtimeState.pvpListings > 24 then
        table.remove(runtimeState.pvpListings)
    end

    if
        not runtimeState.isInterfacePaused
        and runtimeState.isPvpFinderOpen
        and runtimeState.parent11
    then
        updatePlayersListIncremental()
    end

    local Send10 = runtimeState.socketConnection.Send or runtimeState.socketConnection.send

    if not Send10 then
        showNotification("❌ Error", "WebSocket does not support sending", 3, true)

        return false
    end

    local json8 = HttpService:JSONEncode({
        type = "new_duel",
        data = data5,
    })
    local ok14, result70 = pcall(function()
        Send10(runtimeState.socketConnection, json8)
    end)

    if not ok14 then
        showNotification("❌ Error", "Failed to send: " .. tostring(result70), 3, true)

        return false
    end

    showNotification("✅ Skin Publicada", string.format("%s added to the PvP list", skinName), 2)

    return true
end
sendSkinToTradeAPI = function(skinName2)
    if not runtimeState.tryBeginListing() then return false end
    if runtimeState.isPremiumUsername(LocalPlayer.Name) then
        runtimeState.rememberPremiumListing(LocalPlayer.Name)
    end

    if not runtimeState.isSocketConnected then
        showNotification("❌ WebSocket Error", "No server connection", 3, true)

        return false
    end

    local id2 = "local_skin_" .. tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999))

    runtimeState.cachedAnimalAssets[id2] = true

    local data6 = {
        userId = LocalPlayer.UserId,
        username = LocalPlayer.Name,
        animal = skinName2,
        status = "looking",
        animalDisplayName = "✨ " .. skinName2 .. " (Skin)",
        rarity = "Skin",
        genText = "🌟 Skin",
        mutation = "None",
        traits = "None",
        type = "skin",
        timestamp = os.time(),
    }

    table.insert(runtimeState.tradeListings, 1, {
        id = id2,
        userId = LocalPlayer.UserId,
        username = LocalPlayer.Name,
        animal = skinName2,
        status = "looking",
        animalDisplayName = "✨ " .. skinName2 .. " (Skin)",
        rarity = "Skin",
        genText = "🌟 Skin",
        mutation = "None",
        traits = "None",
        timestamp = os.time(),
    })

    if #runtimeState.tradeListings > 24 then
        table.remove(runtimeState.tradeListings)
    end

    if
        not runtimeState.isInterfacePaused
        and runtimeState.isTradeFinderOpen
        and runtimeState.parent12
    then
        updateTradePlayersListIncremental()
    end

    local Send11 = runtimeState.socketConnection.Send or runtimeState.socketConnection.send

    if not Send11 then
        showNotification("❌ Error", "WebSocket does not support sending", 3, true)
        runtimeState.cachedAnimalAssets[id2] = nil

        return false
    end

    local json9 = HttpService:JSONEncode({
        type = "new_trade",
        data = data6,
    })
    local ok15, result71 = pcall(function()
        Send11(runtimeState.socketConnection, json9)
    end)

    if not ok15 then
        showNotification("❌ Error", "Failed to send: " .. tostring(result71), 3, true)
        runtimeState.cachedAnimalAssets[id2] = nil

        return false
    end

    runtimeState.cachedAnimalAssets[id2] = nil
    showNotification(
        "✅ Skin Publicada",
        string.format("%s added to the Trades list", skinName2),
        2
    )

    return true
end
sendGearToPvPAPI = function(gearName)
    if not runtimeState.tryBeginListing() then return false end
    if runtimeState.isPremiumUsername(LocalPlayer.Name) then
        runtimeState.rememberPremiumListing(LocalPlayer.Name)
    end

    if not runtimeState.isSocketConnected then
        showNotification("❌ WebSocket Error", "No server connection", 3, true)

        return false
    end

    local data7 = {
        userId = LocalPlayer.UserId,
        username = LocalPlayer.Name,
        animal = gearName,
        animalDisplayName = " " .. gearName .. " ",
        rarity = " ",
        genText = " ",
        mutation = "None",
        traits = "None",
        type = "gear",
        timestamp = os.time(),
    }

    table.insert(runtimeState.pvpListings, 1, {
        id = "pending_gear_" .. tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999)),
        userId = LocalPlayer.UserId,
        username = LocalPlayer.Name,
        animal = gearName,
        animalDisplayName = " " .. gearName .. " ",
        rarity = " ",
        genText = " ",
        mutation = "None",
        traits = "None",
        type = "gear",
        timestamp = os.time(),
    })

    if #runtimeState.pvpListings > 24 then
        table.remove(runtimeState.pvpListings)
    end

    if
        not runtimeState.isInterfacePaused
        and runtimeState.isPvpFinderOpen
        and runtimeState.parent11
    then
        updatePlayersListIncremental()
    end

    local Send12 = runtimeState.socketConnection.Send or runtimeState.socketConnection.send

    if not Send12 then
        showNotification("❌ Error", "WebSocket does not support sending", 3, true)

        return false
    end

    local json10 = HttpService:JSONEncode({
        type = "new_duel",
        data = data7,
    })
    local ok16, result72 = pcall(function()
        Send12(runtimeState.socketConnection, json10)
    end)

    if ok16 then
        showNotification(
            "✅ Gear Publicado",
            string.format("%s added to the PvP list", gearName),
            2
        )

        return true
    end

    showNotification("❌ Error", "Failed to send: " .. tostring(result72), 3, true)

    return false
end
sendGearToTradeAPI = function(gearName2)
    if not runtimeState.tryBeginListing() then return false end
    if runtimeState.isPremiumUsername(LocalPlayer.Name) then
        runtimeState.rememberPremiumListing(LocalPlayer.Name)
    end

    if not runtimeState.isSocketConnected then
        showNotification("❌ WebSocket Error", "No server connection", 3, true)

        return false
    end

    local id3 = "local_gear_" .. tostring(os.time()) .. "_" .. tostring(math.random(10000, 99999))

    runtimeState.cachedAnimalAssets[id3] = true

    local data8 = {
        userId = LocalPlayer.UserId,
        username = LocalPlayer.Name,
        animal = gearName2,
        status = "looking",
        animalDisplayName = " " .. gearName2 .. " ",
        rarity = "Gear",
        genText = "",
        mutation = "None",
        traits = "None",
        type = "gear",
        timestamp = os.time(),
    }

    table.insert(runtimeState.tradeListings, 1, {
        id = id3,
        userId = LocalPlayer.UserId,
        username = LocalPlayer.Name,
        animal = gearName2,
        status = "looking",
        animalDisplayName = " " .. gearName2 .. " ",
        rarity = "Gear",
        genText = " Gear",
        mutation = "None",
        traits = "None",
        type = "gear",
        timestamp = os.time(),
    })

    if #runtimeState.tradeListings > 24 then
        table.remove(runtimeState.tradeListings)
    end

    if
        not runtimeState.isInterfacePaused
        and runtimeState.isTradeFinderOpen
        and runtimeState.parent12
    then
        updateTradePlayersListIncremental()
    end

    local Send13 = runtimeState.socketConnection.Send or runtimeState.socketConnection.send

    if not Send13 then
        showNotification("❌ Error", "WebSocket does not support sending", 3, true)
        runtimeState.cachedAnimalAssets[id3] = nil

        return false
    end

    local json11 = HttpService:JSONEncode({
        type = "new_trade",
        data = data8,
    })
    local ok17, result73 = pcall(function()
        Send13(runtimeState.socketConnection, json11)
    end)

    if ok17 then
        runtimeState.cachedAnimalAssets[id3] = nil
        showNotification(
            "✅ Gear Publicado",
            string.format("%s added to the list de Trades", gearName2),
            2
        )

        return true
    end

    showNotification("❌ Error", "Failed to send: " .. tostring(result73), 3, true)
    runtimeState.cachedAnimalAssets[id3] = nil

    return false
end

runtimeState.collectVisiblePlotAnimals = function(plot)
    local Debris2 = workspace:FindFirstChild("Debris")

    if not Debris2 then
        return {}
    end

    local entries22 = {}

    for _40, child12 in pairs(Debris2:GetChildren()) do
        if child12.Name == "FastOverheadTemplate" then
            local AnimalOverhead = child12:FindFirstChild("AnimalOverhead")

            if AnimalOverhead then
                local Generation = AnimalOverhead:FindFirstChild("Generation")
                local DisplayName = AnimalOverhead:FindFirstChild("DisplayName")

                if DisplayName and DisplayName:IsA("TextLabel") then
                    local Text = DisplayName.Text or ""
                    local result692 = string.gsub(string.lower(Text), "%s+", "")
                    local result702 = string.gsub(string.lower(plot), "%s+", "")

                    if string.find(result692, result702) or string.find(result702, result692) then
                        local generation = ""

                        if Generation then
                            if Generation:IsA("TextLabel") then
                                generation = Generation.Text or ""
                            end
                        end

                        table.insert(entries22, {
                            Generation = generation,
                            DisplayName = Text,
                            OriginalName = plot,
                        })
                    end
                end
            end
        end
    end

    return entries22
end

showAnimalSelectionMenuForChat = function(parent6, onSelected2)
    if runtimeState.isPvpFinderOpen and runtimeState.parent11 then
        runtimeState.parent11:Destroy()
        runtimeState.parent11 = nil
        runtimeState.isPvpFinderOpen = false
    end

    if runtimeState.isTradeFinderOpen and runtimeState.parent12 then
        runtimeState.parent12:Destroy()
        runtimeState.parent12 = nil
        runtimeState.isTradeFinderOpen = false
    end

    local aquaticSettings2 = {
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
        YinYang = "rbxassetid://123280721293513",
    }
    local entries23 = {}
    local ok18, result74 = pcall(function() end)

    if ok18 and result74 then
        local isEnabled9 = false
        local Index

        pcall(function()
            Index = require(runtimeState.ReplicatedStorage3.Datas.Index)
            isEnabled9 = true
        end)

        if isEnabled9 and Index then
            for name3 in pairs(Index) do
                if aquaticSettings2[name3] then
                    local isEnabled10 = false

                    pcall(function()
                        isEnabled10 = runtimeState.BaseSkins.Owns(result74, name3)
                    end)

                    if isEnabled10 then
                        table.insert(entries23, {
                            name = name3,
                            image = aquaticSettings2[name3],
                        })
                    end
                end
            end
        end
    end

    local chatAnimalSelectionGUI = Instance.new("ScreenGui")

    chatAnimalSelectionGUI.Name = "ChatAnimalSelectionGUI"
    chatAnimalSelectionGUI.Parent = runtimeState.zlChat
    chatAnimalSelectionGUI.ResetOnSpawn = false

    local parent52 = Instance.new("Frame")

    parent52.Size = UDim2.new(1, 0, 1, 0)
    parent52.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    parent52.BackgroundTransparency = 0.6
    parent52.Parent = chatAnimalSelectionGUI

    local textLabel8 = Instance.new("TextLabel")

    textLabel8.Size = UDim2.new(1, 0, 0, 50)
    textLabel8.Position = UDim2.new(0, 0, 0, 0)
    textLabel8.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    textLabel8.BackgroundTransparency = 0.2
    textLabel8.Text = "🎴 Selecciona para " .. onSelected2
    textLabel8.TextColor3 = Color3.fromRGB(100, 200, 255)
    textLabel8.TextSize = 14
    textLabel8.Font = Enum.Font.GothamBold
    textLabel8.Parent = parent52

    local parent53 = Instance.new("ScrollingFrame")

    parent53.Size = UDim2.new(0.8, 0, 0.7, 0)
    parent53.Position = UDim2.new(0.5, 0, 0.55, 0)
    parent53.AnchorPoint = Vector2.new(0.5, 0.5)
    parent53.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    parent53.BackgroundTransparency = 0.3
    parent53.BorderSizePixel = 0
    parent53.ScrollBarThickness = 6
    parent53.CanvasSize = UDim2.new(0, 0, 0, 0)
    parent53.AutomaticCanvasSize = Enum.AutomaticSize.Y
    parent53.Parent = parent52

    local uiGridLayout = Instance.new("UIGridLayout")

    uiGridLayout.CellSize = UDim2.new(0.23, 0, 0, 185)
    uiGridLayout.CellPadding = UDim2.new(0.02, 0, 0.02, 0)
    uiGridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    uiGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
    uiGridLayout.Parent = parent53

    local uiPadding7 = Instance.new("UIPadding")

    uiPadding7.PaddingTop = UDim.new(0, 10)
    uiPadding7.Parent = parent53

    local function createFrame3(animal4, image, parent54, layoutOrder6)
        local parent55 = Instance.new("Frame")

        parent55.BackgroundTransparency = 1
        parent55.LayoutOrder = layoutOrder6
        parent55.Parent = parent54

        local parent56 = Instance.new("Frame")

        parent56.Size = UDim2.new(1, 0, 0.75, 0)
        parent56.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        parent56.BackgroundTransparency = 0.3
        parent56.BorderSizePixel = 1
        parent56.BorderColor3 = Color3.fromRGB(80, 80, 80)
        parent56.Parent = parent55

        local uiCorner32 = Instance.new("UICorner")

        uiCorner32.CornerRadius = UDim.new(0, 8)
        uiCorner32.Parent = parent56

        local imageLabel2 = Instance.new("ImageLabel")

        imageLabel2.Size = UDim2.new(0.8, 0, 0.8, 0)
        imageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0)
        imageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
        imageLabel2.BackgroundTransparency = 1
        imageLabel2.Image = image
        imageLabel2.ScaleType = Enum.ScaleType.Fit
        imageLabel2.Parent = parent56

        local textLabel9 = Instance.new("TextLabel")

        textLabel9.Size = UDim2.new(1, 0, 0, 25)
        textLabel9.Position = UDim2.new(0, 0, 0.78, 0)
        textLabel9.BackgroundTransparency = 1
        textLabel9.Text = "✨ " .. animal4
        textLabel9.TextColor3 = Color3.fromRGB(255, 100, 255)
        textLabel9.TextSize = 11
        textLabel9.Font = Enum.Font.GothamBold
        textLabel9.TextXAlignment = Enum.TextXAlignment.Center
        textLabel9.TextTruncate = Enum.TextTruncate.AtEnd
        textLabel9.Parent = parent55

        local enviarALCHATButton = Instance.new("TextButton")

        enviarALCHATButton.Size = UDim2.new(0.8, 0, 0.18, 0)
        enviarALCHATButton.Position = UDim2.new(0.5, 0, 0.88, 0)
        enviarALCHATButton.AnchorPoint = Vector2.new(0.5, 0.5)
        enviarALCHATButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        enviarALCHATButton.Text = "💬 SEND TO CHAT"
        enviarALCHATButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        enviarALCHATButton.Font = Enum.Font.GothamBold
        enviarALCHATButton.TextScaled = true
        enviarALCHATButton.Parent = parent55

        local uiCorner33 = Instance.new("UICorner")

        uiCorner33.CornerRadius = UDim.new(0, 6)
        uiCorner33.Parent = enviarALCHATButton
        enviarALCHATButton.MouseButton1Click:Connect(function()
            enviarALCHATButton.Text = "✅ ENVIADO!"
            enviarALCHATButton.BackgroundColor3 = Color3.fromRGB(40, 167, 69)

            local result712 = runtimeState.entries9[parent6]

            if result712 and result712.Parent then
                local animalSettings = {
                    animal = animal4,
                    displayName = "✨ " .. animal4 .. " (Skin)",
                    rarity = "Skin",
                    genText = "🌟 Skin",
                    mutation = "None",
                    traits = "None",
                    userId = LocalPlayer.UserId,
                    username = LocalPlayer.Name,
                }
                local chatCallback = getChatCallback(result712)

                if chatCallback then
                    chatCallback(animalSettings)
                    showNotification("✅ Enviado", "Skin compartida con " .. onSelected2, 2)
                else
                    print("❌ ERROR: sendCard es nil - callback no encontrado")
                    showNotification("❌ Error", "Could not enviar la tarjeta", 3, true)
                end
            end

            task.wait(0.5)

            if chatAnimalSelectionGUI and chatAnimalSelectionGUI.Parent then
                chatAnimalSelectionGUI:Destroy()
            end

            local result722 = runtimeState.entries9[parent6]

            if result722 then
                result722.Visible = true
            end
        end)

        return parent55
    end
    local function createFrame22(value51, parent57, layoutOrder7)
        if not value51:IsA("Model") then
            return
        end

        local parent58 = Instance.new("Frame")

        parent58.BackgroundTransparency = 1
        parent58.LayoutOrder = layoutOrder7
        parent58.Parent = parent57

        local parent59 = Instance.new("ViewportFrame")

        parent59.Size = UDim2.new(1, 0, 0.75, 0)
        parent59.BackgroundTransparency = 1
        parent59.BorderSizePixel = 0
        parent59.Parent = parent58

        local sendToChatButton = Instance.new("TextButton")

        sendToChatButton.Name = "SendToChatButton"
        sendToChatButton.Size = UDim2.new(0.8, 0, 0.18, 0)
        sendToChatButton.Position = UDim2.new(0.5, 0, 0.88, 0)
        sendToChatButton.AnchorPoint = Vector2.new(0.5, 0.5)
        sendToChatButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        sendToChatButton.Text = "💬 SEND TO CHAT"
        sendToChatButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        sendToChatButton.Font = Enum.Font.GothamBold
        sendToChatButton.TextScaled = true
        sendToChatButton.Parent = parent58

        local uiCorner34 = Instance.new("UICorner")

        uiCorner34.CornerRadius = UDim.new(0, 6)
        uiCorner34.Parent = sendToChatButton

        local parent60 = Instance.new("WorldModel")

        parent60.Parent = parent59

        local currentCamera2 = Instance.new("Camera")

        currentCamera2.FieldOfView = 70
        currentCamera2.Parent = parent59
        parent59.CurrentCamera = currentCamera2

        local clone3 = value51:Clone()

        clone3:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(180), 0))
        clone3.Parent = parent60

        local Humanoid = value51:FindFirstChildOfClass("Humanoid")
            or value51:FindFirstChildOfClass("AnimationController")
        local Humanoid2 = clone3:FindFirstChildOfClass("Humanoid")
            or clone3:FindFirstChildOfClass("AnimationController")

        if Humanoid and Humanoid2 then
            task.spawn(function()
                local Animator = Humanoid2:FindFirstChildOfClass("Animator")
                    or Instance.new("Animator", Humanoid2)

                RunService.Heartbeat:Wait()

                for _41, value19 in pairs(Humanoid:GetPlayingAnimationTracks()) do
                    local result732 = Animator:LoadAnimation(value19.Animation)

                    result732.Looped = true
                    result732:Play()
                    result732.TimePosition = value19.TimePosition
                end
            end)
        end

        local _42, result742 = clone3:GetBoundingBox()

        currentCamera2.CFrame = CFrame.new(
            Vector3.new(0, result742.Y / 2, math.max(result742.X, result742.Y, result742.Z) * 1.3),
            Vector3.new(0, result742.Y / 2, 0)
        )

        local textButton2 = Instance.new("TextButton")

        textButton2.Size = UDim2.new(1, 0, 1, 0)
        textButton2.BackgroundTransparency = 1
        textButton2.Text = ""
        textButton2.Parent = parent59

        local tweenInfo2 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local currentCamera22
        local tween
        local sendToChatButton2

        textButton2.Activated:Connect(function()
            if currentCamera22 == currentCamera2 then
                TweenService:Create(currentCamera2, tweenInfo2, {
                    FieldOfView = 70,
                }):Play()
                sendToChatButton.Visible = false
                currentCamera22 = nil
            else
                if currentCamera22 then
                    tween:Play()

                    if sendToChatButton2 then
                        sendToChatButton2.Visible = false
                    end
                end

                TweenService:Create(currentCamera2, tweenInfo2, {
                    FieldOfView = 45,
                }):Play()
                sendToChatButton.Visible = true
                currentCamera22 = currentCamera2
                tween = TweenService:Create(currentCamera2, tweenInfo2, {
                    FieldOfView = 70,
                })
                sendToChatButton2 = sendToChatButton
            end
        end)
        sendToChatButton.MouseButton1Click:Connect(function()
            local result75 = runtimeState.collectAnimalListingData(value51.Name)

            if result75 then
                sendToChatButton.Text = "✅ ENVIADO!"
                sendToChatButton.BackgroundColor3 = Color3.fromRGB(40, 167, 69)

                local result76 = runtimeState.entries9[parent6]

                if result76 and result76.Parent then
                    local animalSettings2 = {
                        animal = result75.modelName,
                        displayName = result75.name,
                        rarity = result75.rarity,
                        genText = result75.genText,
                        mutation = result75.mutation,
                        traits = result75.traits,
                        userId = LocalPlayer.UserId,
                        username = LocalPlayer.Name,
                    }
                    local chatCallback2 = getChatCallback(result76)

                    if chatCallback2 then
                        chatCallback2(animalSettings2)
                        showNotification("✅ Enviado", "Animal compartido con " .. onSelected2, 2)
                    else
                        print("❌ ERROR: sendCard es nil - callback no encontrado")
                        showNotification("❌ Error", "Could not enviar la tarjeta", 3, true)
                    end
                end
            end

            task.wait(0.5)

            if chatAnimalSelectionGUI and chatAnimalSelectionGUI.Parent then
                chatAnimalSelectionGUI:Destroy()
            end

            local result77 = runtimeState.entries9[parent6]

            if result77 then
                result77.Visible = true
            end
        end)

        return parent58
    end

    local counter6 = 1

    for _43, value20 in ipairs(entries23) do
        createFrame3(value20.name, value20.image, parent53, counter6)
        counter6 += 1
    end

    local playerPlot2 = findPlayerPlot(LocalPlayer.Name)
    local friendPanelSettings2 = {
        FriendPanel = true,
        CashPad = true,
        Cash = true,
        PlotSign = true,
        Plotsign = true,
        Model = true,
    }

    if playerPlot2 then
        local counter7 = 0

        for _44, child13 in ipairs(playerPlot2:GetChildren()) do
            if child13:IsA("Model") and not friendPanelSettings2[child13.Name] then
                createFrame22(child13, parent53, counter6)
                counter6 += 1
                counter7 += 1
            end
        end

        if counter7 == 0 and #entries23 == 0 then
            local textLabel10 = Instance.new("TextLabel")

            textLabel10.Size = UDim2.new(1, 0, 0, 50)
            textLabel10.Position = UDim2.new(0, 0, 0.5, -25)
            textLabel10.Text = "No se encontraron animales o skins en tu inventario"
            textLabel10.TextColor3 = Color3.fromRGB(255, 255, 255)
            textLabel10.TextSize = 14
            textLabel10.BackgroundTransparency = 1
            textLabel10.Parent = parent53
        end
    elseif #entries23 == 0 then
        local noSeEncontrTuParcelaLabel = Instance.new("TextLabel")

        noSeEncontrTuParcelaLabel.Size = UDim2.new(1, 0, 0, 50)
        noSeEncontrTuParcelaLabel.Position = UDim2.new(0, 0, 0.5, -25)
        noSeEncontrTuParcelaLabel.Text = "Your plot was not found"
        noSeEncontrTuParcelaLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
        noSeEncontrTuParcelaLabel.TextSize = 14
        noSeEncontrTuParcelaLabel.BackgroundTransparency = 1
        noSeEncontrTuParcelaLabel.Parent = parent53
    end

    local parent61 = Instance.new("TextButton")

    parent61.Size = UDim2.new(0, 40, 0, 40)
    parent61.Position = UDim2.new(1, -50, 0, 10)
    parent61.Text = "X"
    parent61.TextColor3 = Color3.new(1, 1, 1)
    parent61.TextSize = 20
    parent61.Font = Enum.Font.GothamBold
    parent61.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
    parent61.BorderSizePixel = 0
    parent61.ZIndex = 100
    parent61.Parent = parent52

    local uiCorner35 = Instance.new("UICorner")

    uiCorner35.CornerRadius = UDim.new(0, 8)
    uiCorner35.Parent = parent61
    parent61.MouseButton1Click:Connect(function()
        if chatAnimalSelectionGUI then
            if chatAnimalSelectionGUI.Parent then
                chatAnimalSelectionGUI:Destroy()
            end
        end

        local result78 = runtimeState.entries9[parent6]

        if result78 then
            result78.Visible = true
        end
    end)
end

runtimeState.showPlotInventoryWindow = function(onSelected3)
    -- Keep FUA8 panel; only hide it while picking a brainrot
    pcall(function()
        if runtimeState.fua8 and runtimeState.fua8.main then
            runtimeState.fua8.main.Visible = false
            runtimeState.fua8.mainVisible = false
        end
    end)

    local playerOwnedSkinsFromGUI = getPlayerOwnedSkinsFromGUI()

    getPlayerOwnedSkinsFromGUI(true)

    local plotInventoryGUI = Instance.new("ScreenGui")

    plotInventoryGUI.Name = "PlotInventoryGUI"
    plotInventoryGUI.Parent = runtimeState.zlChat
    plotInventoryGUI.ResetOnSpawn = false
    plotInventoryGUI.IgnoreGuiInset = true
    plotInventoryGUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    -- dim backdrop
    local backdrop = Instance.new("Frame")
    backdrop.Name = "Backdrop"
    backdrop.Size = UDim2.new(1, 0, 1, 0)
    backdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    backdrop.BackgroundTransparency = 0.45
    backdrop.BorderSizePixel = 0
    backdrop.ZIndex = 50
    backdrop.Parent = plotInventoryGUI

    local shell = Instance.new("Frame")
    shell.Name = "Shell"
    shell.AnchorPoint = Vector2.new(0.5, 0.5)
    shell.Size = UDim2.new(0.72, 0, 0.78, 0)
    shell.Position = UDim2.new(0.5, 0, 0.5, 0)
    shell.BackgroundColor3 = Color3.fromRGB(32, 30, 38)
    shell.BackgroundTransparency = 0.05
    shell.BorderSizePixel = 0
    shell.ZIndex = 60
    shell.Parent = plotInventoryGUI
    local shellCorner = Instance.new("UICorner")
    shellCorner.CornerRadius = UDim.new(0, 14)
    shellCorner.Parent = shell
    local shellStroke = Instance.new("UIStroke")
    shellStroke.Color = Color3.fromRGB(220, 55, 65)
    shellStroke.Thickness = 1.4
    shellStroke.Transparency = 0.35
    shellStroke.Parent = shell

    local headerBar = Instance.new("Frame")
    headerBar.Size = UDim2.new(1, 0, 0, 48)
    headerBar.BackgroundColor3 = Color3.fromRGB(42, 40, 50)
    headerBar.BackgroundTransparency = 0.1
    headerBar.BorderSizePixel = 0
    headerBar.ZIndex = 61
    headerBar.Parent = shell
    local headerCorner = Instance.new("UICorner")
    headerCorner.CornerRadius = UDim.new(0, 14)
    headerCorner.Parent = headerBar

    local headerTitle = Instance.new("TextLabel")
    headerTitle.Size = UDim2.new(1, -60, 1, 0)
    headerTitle.Position = UDim2.new(0, 16, 0, 0)
    headerTitle.BackgroundTransparency = 1
    headerTitle.Text = onSelected3 and "POST BRAINROT · TRADE" or "POST BRAINROT · DUELS"
    headerTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    headerTitle.Font = Enum.Font.GothamBlack
    headerTitle.TextSize = 16
    headerTitle.TextXAlignment = Enum.TextXAlignment.Left
    headerTitle.ZIndex = 62
    headerTitle.Parent = headerBar

    local parent62 = Instance.new("ScrollingFrame")

    parent62.Size = UDim2.new(1, -20, 1, -64)
    parent62.Position = UDim2.new(0, 10, 0, 54)
    parent62.BackgroundColor3 = Color3.fromRGB(28, 26, 34)
    parent62.BackgroundTransparency = 0.2
    parent62.BorderSizePixel = 0
    parent62.ScrollBarThickness = 6
    parent62.ScrollBarImageColor3 = Color3.fromRGB(220, 45, 55)
    parent62.CanvasSize = UDim2.new(0, 0, 0, 0)
    parent62.AutomaticCanvasSize = Enum.AutomaticSize.Y
    parent62.ZIndex = 61
    parent62.Parent = shell
    local scrollCorner = Instance.new("UICorner")
    scrollCorner.CornerRadius = UDim.new(0, 10)
    scrollCorner.Parent = parent62

    local uiGridLayout2 = Instance.new("UIGridLayout")

    uiGridLayout2.CellSize = UDim2.new(0.23, 0, 0, 185)
    uiGridLayout2.CellPadding = UDim2.new(0.02, 0, 0.02, 0)
    uiGridLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
    uiGridLayout2.SortOrder = Enum.SortOrder.LayoutOrder
    uiGridLayout2.Parent = parent62

    local uiPadding8 = Instance.new("UIPadding")

    uiPadding8.PaddingTop = UDim.new(0, 10)
    uiPadding8.Parent = parent62

    local function createFrame4(value52, image2, parent63, layoutOrder8)
        local parent64 = Instance.new("Frame")

        parent64.BackgroundTransparency = 1
        parent64.LayoutOrder = layoutOrder8
        parent64.Parent = parent63

        local parent65 = Instance.new("Frame")

        parent65.Size = UDim2.new(1, 0, 0.75, 0)
        parent65.BackgroundColor3 = Color3.fromRGB(48, 48, 58)
        parent65.BackgroundTransparency = 0.05
        parent65.BorderSizePixel = 0
        parent65.Parent = parent64

        local uiCorner36 = Instance.new("UICorner")

        uiCorner36.CornerRadius = UDim.new(0, 10)
        uiCorner36.Parent = parent65
        local cardStroke = Instance.new("UIStroke")
        cardStroke.Color = Color3.fromRGB(90, 90, 110)
        cardStroke.Thickness = 1
        cardStroke.Transparency = 0.35
        cardStroke.Parent = parent65

        local imageLabel3 = Instance.new("ImageLabel")

        imageLabel3.Size = UDim2.new(0.8, 0, 0.8, 0)
        imageLabel3.Position = UDim2.new(0.5, 0, 0.5, 0)
        imageLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
        imageLabel3.BackgroundTransparency = 1
        imageLabel3.Image = image2
        imageLabel3.ScaleType = Enum.ScaleType.Fit
        imageLabel3.Parent = parent65

        local textLabel11 = Instance.new("TextLabel")

        textLabel11.Size = UDim2.new(1, -4, 0, 25)
        textLabel11.Position = UDim2.new(0, 2, 0.76, 0)
        textLabel11.BackgroundTransparency = 1
        textLabel11.Text = tostring(value52)
        textLabel11.TextColor3 = Color3.fromRGB(255, 255, 255)
        textLabel11.TextSize = 12
        textLabel11.Font = Enum.Font.GothamBold
        textLabel11.TextXAlignment = Enum.TextXAlignment.Center
        textLabel11.TextTruncate = Enum.TextTruncate.AtEnd
        textLabel11.Parent = parent64

        local parent66 = Instance.new("TextButton")

        parent66.Size = UDim2.new(0.85, 0, 0.16, 0)
        parent66.Position = UDim2.new(0.5, 0, 0.9, 0)
        parent66.AnchorPoint = Vector2.new(0.5, 0.5)
        parent66.BackgroundColor3 = Color3.fromRGB(200, 45, 55)

        local result79, result80, result81 = runtimeState.canPublishListing()

        if result79 then
            parent66.Text = onSelected3 and "📦 OFFER" or "⚔️ ADD"
        else
            parent66.Text = string.format("⏳ %d:%02d", result80, result81)
        end

        parent66.TextColor3 = Color3.fromRGB(255, 255, 255)
        parent66.Font = Enum.Font.GothamBold
        parent66.TextScaled = true
        parent66.Parent = parent64

        local uiCorner37 = Instance.new("UICorner")

        uiCorner37.CornerRadius = UDim.new(0, 6)
        uiCorner37.Parent = parent66
        task.spawn(function()
            while parent66 do
                if not parent66.Parent then
                    break
                end

                local result82, result83, result84 = runtimeState.canPublishListing()

                if not result82 then
                    parent66.Text = string.format("⏳ %d:%02d", result83, result84)
                    parent66.BackgroundColor3 = Color3.fromRGB(255, 193, 7)
                elseif parent66.Text ~= (onSelected3 and "📦 OFFER" or "⚔️ ADD") then
                    parent66.Text = onSelected3 and "📦 OFFER" or "⚔️ ADD"
                    parent66.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                end

                task.wait(1)
            end
        end)
        parent66.MouseButton1Click:Connect(function()
            local result85, result86, result87 = runtimeState.canPublishListing()

            if not result85 then
                showNotification(
                    "⏳ Global cooldown",
                    string.format("Wait %d:%02d before adding another item", result86, result87),
                    3
                )

                return
            end

            parent66.Text = onSelected3 and "✅ OFFERED!" or "✅ ADDED!"
            parent66.BackgroundColor3 = Color3.fromRGB(40, 167, 69)
            showNotification("✨ Skin added", "Added: " .. value52, 2)
            task.spawn(function()
                if onSelected3 then
                    sendSkinToTradeAPI(value52)
                else
                    sendSkinToPvPAPI(value52)
                end
            end)
            task.wait(0.5)

            if plotInventoryGUI and plotInventoryGUI.Parent then
                plotInventoryGUI:Destroy()
                task.wait(0.5)

                if not onSelected3 then
                    openPvPFinder()

                    return
                end

                openTradeFinder()

                return
            else
                task.wait(0.5)

                if onSelected3 then
                    openTradeFinder()
                else
                    openPvPFinder()
                end
            end
        end)

        return parent64
    end
    local function createFrame23(value53, image3, parent67, layoutOrder9)
        local parent68 = Instance.new("Frame")

        parent68.BackgroundTransparency = 1
        parent68.LayoutOrder = layoutOrder9
        parent68.Parent = parent67

        local parent69 = Instance.new("Frame")

        parent69.Size = UDim2.new(1, 0, 0.75, 0)
        parent69.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        parent69.BackgroundTransparency = 0.3
        parent69.BorderSizePixel = 1
        parent69.BorderColor3 = Color3.fromRGB(80, 80, 80)
        parent69.Parent = parent68

        local uiCorner38 = Instance.new("UICorner")

        uiCorner38.CornerRadius = UDim.new(0, 8)
        uiCorner38.Parent = parent69

        local imageLabel4 = Instance.new("ImageLabel")

        imageLabel4.Size = UDim2.new(0.8, 0, 0.8, 0)
        imageLabel4.Position = UDim2.new(0.5, 0, 0.5, 0)
        imageLabel4.AnchorPoint = Vector2.new(0.5, 0.5)
        imageLabel4.BackgroundTransparency = 1
        imageLabel4.Image = image3
        imageLabel4.ScaleType = Enum.ScaleType.Fit
        imageLabel4.Parent = parent69

        local textLabel12 = Instance.new("TextLabel")

        textLabel12.Size = UDim2.new(1, 0, 0, 25)
        textLabel12.Position = UDim2.new(0, 0, 0.78, 0)
        textLabel12.BackgroundTransparency = 1
        textLabel12.Text = " " .. value53
        textLabel12.TextColor3 = Color3.fromRGB(100, 200, 255)
        textLabel12.TextSize = 10
        textLabel12.Font = Enum.Font.GothamBold
        textLabel12.TextXAlignment = Enum.TextXAlignment.Center
        textLabel12.TextTruncate = Enum.TextTruncate.AtEnd
        textLabel12.Parent = parent68

        local parent70 = Instance.new("TextButton")

        parent70.Size = UDim2.new(0.8, 0, 0.18, 0)
        parent70.Position = UDim2.new(0.5, 0, 0.88, 0)
        parent70.AnchorPoint = Vector2.new(0.5, 0.5)
        parent70.BackgroundColor3 = Color3.fromRGB(0, 0, 0)

        local result88, result89, result90 = runtimeState.canPublishListing()

        if result88 then
            parent70.Text = onSelected3 and "📦 OFFER" or "⚔️ ADD"
        else
            parent70.Text = string.format("⏳ %d:%02d", result89, result90)
        end

        parent70.TextColor3 = Color3.fromRGB(255, 255, 255)
        parent70.Font = Enum.Font.GothamBold
        parent70.TextScaled = true
        parent70.Parent = parent68

        local uiCorner39 = Instance.new("UICorner")

        uiCorner39.CornerRadius = UDim.new(0, 6)
        uiCorner39.Parent = parent70
        task.spawn(function()
            while parent70 and parent70.Parent do
                local result91, result92, result93 = runtimeState.canPublishListing()

                if not result91 then
                    parent70.Text = string.format("⏳ %d:%02d", result92, result93)
                    parent70.BackgroundColor3 = Color3.fromRGB(255, 193, 7)
                elseif parent70.Text ~= (onSelected3 and "📦 OFFER" or "⚔️ ADD") then
                    parent70.Text = onSelected3 and "OFFER" or "ADD"
                    parent70.BackgroundColor3 = Color3.fromRGB(200, 45, 55)
                end

                task.wait(1)
            end
        end)
        parent70.MouseButton1Click:Connect(function()
            local result94, result95, result96 = runtimeState.canPublishListing()

            if not result94 then
                showNotification(
                    "⏳ Global cooldown",
                    string.format("Wait %d:%02d before adding another item", result95, result96),
                    3
                )

                return
            end

            parent70.Text = onSelected3 and "✅ OFFERED!" or "✅ ADDED!"
            parent70.BackgroundColor3 = Color3.fromRGB(40, 167, 69)
            showNotification("🔧 Gear added", "Added: " .. value53, 2)
            task.spawn(function()
                if onSelected3 then
                    sendGearToTradeAPI(value53)
                else
                    sendGearToPvPAPI(value53)
                end
            end)
            task.wait(0.5)

            if plotInventoryGUI and plotInventoryGUI.Parent then
                plotInventoryGUI:Destroy()
            end

            task.wait(0.5)

            if onSelected3 then
                openTradeFinder()
            else
                openPvPFinder()
            end
        end)

        return parent68
    end
    local function createFrame32(value54, parent71, layoutOrder10)
        if not value54:IsA("Model") then
            return
        end

        local parent72 = Instance.new("Frame")

        parent72.BackgroundTransparency = 1
        parent72.LayoutOrder = layoutOrder10
        parent72.Parent = parent71

        local parent73 = Instance.new("ViewportFrame")

        parent73.Size = UDim2.new(1, 0, 0.74, 0)
        parent73.BackgroundColor3 = Color3.fromRGB(48, 48, 58)
        parent73.BackgroundTransparency = 0.05
        parent73.BorderSizePixel = 0
        parent73.Parent = parent72
        local vpCorner = Instance.new("UICorner")
        vpCorner.CornerRadius = UDim.new(0, 10)
        vpCorner.Parent = parent73
        local vpStroke = Instance.new("UIStroke")
        vpStroke.Color = Color3.fromRGB(90, 90, 110)
        vpStroke.Thickness = 1
        vpStroke.Transparency = 0.35
        vpStroke.Parent = parent73

        -- brainrot name (white)
        local modelName = Instance.new("TextLabel")
        modelName.Size = UDim2.new(1, -4, 0, 22)
        modelName.Position = UDim2.new(0, 2, 0.76, 0)
        modelName.BackgroundTransparency = 1
        modelName.Text = tostring(value54.Name or "Brainrot")
        modelName.TextColor3 = Color3.fromRGB(255, 255, 255)
        modelName.TextSize = 12
        modelName.Font = Enum.Font.GothamBold
        modelName.TextXAlignment = Enum.TextXAlignment.Center
        modelName.TextTruncate = Enum.TextTruncate.AtEnd
        modelName.ZIndex = 5
        modelName.Parent = parent72

        local addButton = Instance.new("TextButton")

        addButton.Name = "AddButton"
        addButton.Size = UDim2.new(0.85, 0, 0.16, 0)
        addButton.Position = UDim2.new(0.5, 0, 0.9, 0)
        addButton.AnchorPoint = Vector2.new(0.5, 0.5)
        addButton.BackgroundColor3 = Color3.fromRGB(200, 45, 55)

        local result97, result98, result99 = runtimeState.canPublishListing()

        if result97 then
            addButton.Text = onSelected3 and "OFFER" or "ADD"
        else
            addButton.Text = string.format("⏳ %d:%02d", result98, result99)
        end

        addButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        addButton.Font = Enum.Font.GothamBold
        addButton.TextScaled = true
        addButton.Parent = parent72

        local uiCorner40 = Instance.new("UICorner")

        uiCorner40.CornerRadius = UDim.new(0, 6)
        uiCorner40.Parent = addButton

        local parent74 = Instance.new("WorldModel")

        parent74.Parent = parent73

        local currentCamera3 = Instance.new("Camera")

        currentCamera3.FieldOfView = 70
        currentCamera3.Parent = parent73
        parent73.CurrentCamera = currentCamera3

        local clone4 = value54:Clone()

        clone4:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(180), 0))
        clone4.Parent = parent74

        local Humanoid3 = value54:FindFirstChildOfClass("Humanoid")
            or value54:FindFirstChildOfClass("AnimationController")
        local Humanoid22 = clone4:FindFirstChildOfClass("Humanoid")
            or clone4:FindFirstChildOfClass("AnimationController")

        if Humanoid3 and Humanoid22 then
            task.spawn(function()
                local Animator2 = Humanoid22:FindFirstChildOfClass("Animator")
                    or Instance.new("Animator", Humanoid22)

                RunService.Heartbeat:Wait()

                for _45, value21 in pairs(Humanoid3:GetPlayingAnimationTracks()) do
                    local result100 = Animator2:LoadAnimation(value21.Animation)

                    result100.Looped = true
                    result100:Play()
                    result100.TimePosition = value21.TimePosition
                end
            end)
        end

        local _46, result101 = clone4:GetBoundingBox()

        currentCamera3.CFrame = CFrame.new(
            Vector3.new(0, result101.Y / 2, math.max(result101.X, result101.Y, result101.Z) * 1.3),
            Vector3.new(0, result101.Y / 2, 0)
        )

        local textButton3 = Instance.new("TextButton")

        textButton3.Size = UDim2.new(1, 0, 1, 0)
        textButton3.BackgroundTransparency = 1
        textButton3.Text = ""
        textButton3.Parent = parent73

        local tweenInfo3 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local currentCamera32
        local tween2
        local addButton2

        textButton3.Activated:Connect(function()
            if currentCamera32 == currentCamera3 then
                TweenService:Create(currentCamera3, tweenInfo3, {
                    FieldOfView = 70,
                }):Play()
                addButton.Visible = false
                currentCamera32 = nil
            else
                if currentCamera32 then
                    tween2:Play()

                    if addButton2 then
                        addButton2.Visible = false
                    end
                end

                TweenService:Create(currentCamera3, tweenInfo3, {
                    FieldOfView = 45,
                }):Play()
                addButton.Visible = true
                currentCamera32 = currentCamera3
                tween2 = TweenService:Create(currentCamera3, tweenInfo3, {
                    FieldOfView = 70,
                })
                addButton2 = addButton
            end
        end)
        task.spawn(function()
            while addButton and addButton.Parent do
                local result102, result103, result104 = runtimeState.canPublishListing()

                if not result102 then
                    addButton.Text = string.format("⏳ %d:%02d", result103, result104)
                    addButton.BackgroundColor3 = Color3.fromRGB(255, 193, 7)
                elseif addButton.Text ~= (onSelected3 and "📦 OFFER" or "⚔️ ADD") then
                    addButton.Text = onSelected3 and "OFFER" or "ADD"
                    addButton.BackgroundColor3 = Color3.fromRGB(200, 45, 55)
                end

                task.wait(1)
            end
        end)
        addButton.MouseButton1Click:Connect(function()
            local Name25 = value54.Name
            local result105, result106, result107 = runtimeState.canPublishListing()

            if not result105 then
                showNotification(
                    "⏳ Global cooldown",
                    string.format(
                        "Wait %d:%02d before adding another animal",
                        result106,
                        result107
                    ),
                    3
                )

                return
            end

            local result108 = runtimeState.collectVisiblePlotAnimals(Name25)

            if #result108 > 0 then
                addButton.Text = onSelected3 and "✅ OFFERED!" or "✅ ADDED!"
                addButton.BackgroundColor3 = Color3.fromRGB(40, 167, 69)
                showNotification("✅ Animal added", "Added: " .. result108[1].DisplayName, 2)
            else
                addButton.Text = onSelected3 and "✅ OFFERED!" or "✅ ADDED!"
                addButton.BackgroundColor3 = Color3.fromRGB(255, 193, 7)
                showNotification("⚠️ Animal added", "Added: " .. Name25, 2)
            end

            task.spawn(function()
                if onSelected3 then
                    sendAnimalToTradeAPI(Name25)
                else
                    sendAnimalToPvPAPI(Name25)
                end
            end)
            task.wait(0.5)

            if plotInventoryGUI and plotInventoryGUI.Parent then
                plotInventoryGUI:Destroy()
            end

            task.wait(0.5)

            if onSelected3 then
                openTradeFinder()
            else
                openPvPFinder()
            end
        end)

        return parent72
    end

    local counter8 = 1

    for _47, value22 in ipairs(playerOwnedSkinsFromGUI) do
        createFrame4(value22.name, value22.image, parent62, counter8)
        counter8 += 1
    end

    local result109 = runtimeState.collectOwnedGear()

    for _48, value23 in ipairs(result109) do
        createFrame23(value23.name, value23.image, parent62, counter8)
        counter8 += 1
    end

    local playerPlot3 = findPlayerPlot(LocalPlayer.Name)
    local friendPanelSettings3 = {
        FriendPanel = true,
        CashPad = true,
        Cash = true,
        PlotSign = true,
        Plotsign = true,
        Model = true,
    }

    if playerPlot3 then
        local counter9 = 0

        for _49, child14 in ipairs(playerPlot3:GetChildren()) do
            if child14:IsA("Model") and not friendPanelSettings3[child14.Name] then
                createFrame32(child14, parent62, counter8)
                counter8 += 1
                counter9 += 1
            end
        end

        if counter9 == 0 and #playerOwnedSkinsFromGUI == 0 and #result109 == 0 then
            local textLabel13 = Instance.new("TextLabel")

            textLabel13.Size = UDim2.new(1, 0, 0, 50)
            textLabel13.Position = UDim2.new(0, 0, 0.5, -25)
            textLabel13.Text = "No se encontraron animales, skins o gears en tu inventario"
            textLabel13.TextColor3 = Color3.fromRGB(255, 255, 255)
            textLabel13.TextSize = 14
            textLabel13.BackgroundTransparency = 1
            textLabel13.Parent = parent62
        end
    elseif #playerOwnedSkinsFromGUI == 0 and #result109 == 0 then
        local noSeEncontrTuParcelaLabel2 = Instance.new("TextLabel")

        noSeEncontrTuParcelaLabel2.Size = UDim2.new(1, 0, 0, 50)
        noSeEncontrTuParcelaLabel2.Position = UDim2.new(0, 0, 0.5, -25)
        noSeEncontrTuParcelaLabel2.Text = "Your plot was not found"
        noSeEncontrTuParcelaLabel2.TextColor3 = Color3.fromRGB(255, 100, 100)
        noSeEncontrTuParcelaLabel2.TextSize = 14
        noSeEncontrTuParcelaLabel2.BackgroundTransparency = 1
        noSeEncontrTuParcelaLabel2.Parent = parent62
    end

    local parent75 = Instance.new("TextButton")

    parent75.Size = UDim2.new(0, 34, 0, 34)
    parent75.Position = UDim2.new(1, -42, 0, 7)
    parent75.Text = "X"
    parent75.TextColor3 = Color3.new(1, 1, 1)
    parent75.TextSize = 18
    parent75.Font = Enum.Font.GothamBold
    parent75.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
    parent75.BorderSizePixel = 0
    parent75.ZIndex = 70
    parent75.Parent = shell

    local uiCorner41 = Instance.new("UICorner")

    uiCorner41.CornerRadius = UDim.new(0, 8)
    uiCorner41.Parent = parent75
    parent75.MouseButton1Click:Connect(function()
        if plotInventoryGUI and plotInventoryGUI.Parent then
            plotInventoryGUI:Destroy()
        end
        -- restore FUA8 instead of rebuilding from scratch when possible
        pcall(function()
            if runtimeState.fua8 and runtimeState.fua8.main and runtimeState.fua8.main.Parent then
                runtimeState.fua8.main.Visible = true
                runtimeState.fua8.mainVisible = true
                runtimeState.fua8.settingsOpen = false
                if onSelected3 then
                    runtimeState.fua8.tab = "trades"
                else
                    runtimeState.fua8.tab = "duels"
                end
            elseif onSelected3 then
                openTradeFinder()
            else
                openPvPFinder()
            end
        end)
    end)
end

showAnimalSelectionForMatchmaking = function()
    if runtimeState.isPvpFinderOpen and runtimeState.parent11 then
        runtimeState.parent11:Destroy()
        runtimeState.parent11 = nil
        runtimeState.isPvpFinderOpen = false
    end

    local matchmakingAnimalSelection = Instance.new("ScreenGui")

    matchmakingAnimalSelection.Name = "MatchmakingAnimalSelection"
    matchmakingAnimalSelection.Parent = runtimeState.zlChat
    matchmakingAnimalSelection.ResetOnSpawn = false

    local parent76 = Instance.new("Frame")

    parent76.Size = UDim2.new(1, 0, 1, 0)
    parent76.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    parent76.BackgroundTransparency = 1
    parent76.ZIndex = 100
    parent76.Parent = matchmakingAnimalSelection

    local textLabel14 = Instance.new("TextLabel")

    textLabel14.Size = UDim2.new(1, 0, 0, 50)
    textLabel14.Position = UDim2.new(0, 0, 0, 0)
    textLabel14.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    textLabel14.BackgroundTransparency = 1
    textLabel14.Text = "🎮 Selecciona el animal para Matchmaking"
    textLabel14.TextColor3 = Color3.fromRGB(100, 255, 100)
    textLabel14.TextSize = 16
    textLabel14.Font = Enum.Font.GothamBold
    textLabel14.ZIndex = 1
    textLabel14.Parent = parent76

    local textLabel15 = Instance.new("TextLabel")

    textLabel15.Size = UDim2.new(1, 0, 0, 25)
    textLabel15.Position = UDim2.new(0, 0, 0, 50)
    textLabel15.BackgroundTransparency = 1
    textLabel15.Text = "Only matches you with users using the SAME animal"
    textLabel15.TextColor3 = Color3.fromRGB(200, 200, 200)
    textLabel15.TextSize = 11
    textLabel15.Font = Enum.Font.Gotham
    textLabel15.ZIndex = 50
    textLabel15.Parent = parent76

    local parent77 = Instance.new("ScrollingFrame")

    parent77.Size = UDim2.new(0.8, 0, 0.7, 0)
    parent77.Position = UDim2.new(0.5, 0, 0.55, 0)
    parent77.AnchorPoint = Vector2.new(0.5, 0.5)
    parent77.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    parent77.BackgroundTransparency = 0.3
    parent77.BorderSizePixel = 0
    parent77.ScrollBarThickness = 6
    parent77.CanvasSize = UDim2.new(0, 0, 0, 0)
    parent77.AutomaticCanvasSize = Enum.AutomaticSize.Y
    parent77.ZIndex = 5001
    parent77.Parent = parent76

    local uiGridLayout3 = Instance.new("UIGridLayout")

    uiGridLayout3.CellSize = UDim2.new(0.23, 0, 0, 185)
    uiGridLayout3.CellPadding = UDim2.new(0.02, 0, 0.02, 0)
    uiGridLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Center
    uiGridLayout3.SortOrder = Enum.SortOrder.LayoutOrder
    uiGridLayout3.Parent = parent77

    local uiPadding9 = Instance.new("UIPadding")

    uiPadding9.PaddingTop = UDim.new(0, 10)
    uiPadding9.Parent = parent77

    local function createFrame5(value55, parent78, layoutOrder11)
        if not value55:IsA("Model") then
            return
        end

        local parent79 = Instance.new("Frame")

        parent79.BackgroundTransparency = 1
        parent79.LayoutOrder = layoutOrder11
        parent79.Parent = parent78

        local parent80 = Instance.new("ViewportFrame")

        parent80.Size = UDim2.new(1, 0, 0.75, 0)
        parent80.BackgroundTransparency = 1
        parent80.BorderSizePixel = 0
        parent80.ZIndex = 99999
        parent80.Parent = parent79

        local selectButton = Instance.new("TextButton")

        selectButton.Name = "SelectButton"
        selectButton.Size = UDim2.new(0.8, 0, 0.18, 0)
        selectButton.Position = UDim2.new(0.5, 0, 0.88, 0)
        selectButton.AnchorPoint = Vector2.new(0.5, 0.5)
        selectButton.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
        selectButton.Text = "🎮 MATCHMAKING"
        selectButton.TextColor3 = Color3.fromRGB(0, 0, 0)
        selectButton.Font = Enum.Font.GothamBold
        selectButton.TextScaled = true
        selectButton.ZIndex = 5002
        selectButton.Parent = parent79

        local uiCorner42 = Instance.new("UICorner")

        uiCorner42.CornerRadius = UDim.new(0, 6)
        uiCorner42.Parent = selectButton

        local parent81 = Instance.new("WorldModel")

        parent81.Parent = parent80

        local currentCamera4 = Instance.new("Camera")

        currentCamera4.FieldOfView = 70
        currentCamera4.Parent = parent80
        parent80.CurrentCamera = currentCamera4

        local clone5 = value55:Clone()

        clone5:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(180), 0))
        clone5.Parent = parent81

        local Humanoid4 = value55:FindFirstChildOfClass("Humanoid")
            or value55:FindFirstChildOfClass("AnimationController")
        local Humanoid23 = clone5:FindFirstChildOfClass("Humanoid")
            or clone5:FindFirstChildOfClass("AnimationController")

        if Humanoid4 and Humanoid23 then
            task.spawn(function()
                local Animator3 = Humanoid23:FindFirstChildOfClass("Animator")
                    or Instance.new("Animator", Humanoid23)

                RunService.Heartbeat:Wait()

                for _50, value24 in pairs(Humanoid4:GetPlayingAnimationTracks()) do
                    local result110 = Animator3:LoadAnimation(value24.Animation)

                    result110.Looped = true
                    result110:Play()
                    result110.TimePosition = value24.TimePosition
                end
            end)
        end

        local _51, result111 = clone5:GetBoundingBox()

        currentCamera4.CFrame = CFrame.new(
            Vector3.new(0, result111.Y / 2, math.max(result111.X, result111.Y, result111.Z) * 1.3),
            Vector3.new(0, result111.Y / 2, 0)
        )

        local textButton4 = Instance.new("TextButton")

        textButton4.Size = UDim2.new(1, 0, 1, 0)
        textButton4.BackgroundTransparency = 1
        textButton4.Text = ""
        textButton4.Parent = parent80

        local tweenInfo4 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local currentCamera42
        local tween3

        textButton4.Activated:Connect(function()
            if currentCamera42 == currentCamera4 then
                TweenService:Create(currentCamera4, tweenInfo4, {
                    FieldOfView = 70,
                }):Play()
                selectButton.Visible = false
                currentCamera42 = nil
            else
                if currentCamera42 then
                    tween3:Play()
                end

                TweenService:Create(currentCamera4, tweenInfo4, {
                    FieldOfView = 45,
                }):Play()
                selectButton.Visible = true
                currentCamera42 = currentCamera4
                tween3 = TweenService:Create(currentCamera4, tweenInfo4, {
                    FieldOfView = 70,
                })
            end
        end)
        selectButton.MouseButton1Click:Connect(function()
            local Name26 = value55.Name
            local result112 = runtimeState.collectAnimalListingData(Name26)

            if result112 then
                selectButton.Text = "✅ SELECCIONADO"
                selectButton.BackgroundColor3 = Color3.fromRGB(40, 167, 69)

                local displayNameSettings = {
                    displayName = result112.name,
                    rarity = result112.rarity,
                    genText = result112.genText,
                    mutation = result112.mutation,
                    traits = result112.traits,
                }

                task.wait(0.3)
                runtimeState.joinMatchmaking(Name26, displayNameSettings)

                if matchmakingAnimalSelection and matchmakingAnimalSelection.Parent then
                    matchmakingAnimalSelection:Destroy()
                end

                task.wait(0.3)
                openPvPFinder()
            else
                showNotification("❌ Error", "No se pudieron obtener datos del animal", 3, true)
            end
        end)

        return parent79
    end

    local counter10 = 1
    local playerPlot4 = findPlayerPlot(LocalPlayer.Name)
    local friendPanelSettings4 = {
        FriendPanel = true,
        CashPad = true,
        Cash = true,
        PlotSign = true,
        Plotsign = true,
        Model = true,
    }

    if playerPlot4 then
        local counter11 = 0

        for _52, child15 in ipairs(playerPlot4:GetChildren()) do
            if child15:IsA("Model") and not friendPanelSettings4[child15.Name] then
                createFrame5(child15, parent77, counter10)
                counter10 += 1
                counter11 += 1
            end
        end

        if counter11 == 0 then
            local textLabel16 = Instance.new("TextLabel")

            textLabel16.Size = UDim2.new(1, 0, 0, 50)
            textLabel16.Position = UDim2.new(0, 0, 0.5, -25)
            textLabel16.Text = "No se encontraron animales en tu plot"
            textLabel16.TextColor3 = Color3.fromRGB(255, 255, 255)
            textLabel16.TextSize = 14
            textLabel16.BackgroundTransparency = 1
            textLabel16.ZIndex = 5002
            textLabel16.Parent = parent77
        end
    else
        local noSeEncontrTuParcelaLabel3 = Instance.new("TextLabel")

        noSeEncontrTuParcelaLabel3.Size = UDim2.new(1, 0, 0, 50)
        noSeEncontrTuParcelaLabel3.Position = UDim2.new(0, 0, 0.5, -25)
        noSeEncontrTuParcelaLabel3.Text = "Your plot was not found"
        noSeEncontrTuParcelaLabel3.TextColor3 = Color3.fromRGB(255, 100, 100)
        noSeEncontrTuParcelaLabel3.TextSize = 14
        noSeEncontrTuParcelaLabel3.BackgroundTransparency = 1
        noSeEncontrTuParcelaLabel3.ZIndex = 5002
        noSeEncontrTuParcelaLabel3.Parent = parent77
    end

    local parent82 = Instance.new("TextButton")

    parent82.Size = UDim2.new(0, 40, 0, 40)
    parent82.Position = UDim2.new(1, -50, 0, 10)
    parent82.Text = "X"
    parent82.TextColor3 = Color3.new(1, 1, 1)
    parent82.TextSize = 20
    parent82.Font = Enum.Font.GothamBold
    parent82.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
    parent82.BorderSizePixel = 0
    parent82.ZIndex = 5002
    parent82.Parent = parent76

    local uiCorner43 = Instance.new("UICorner")

    uiCorner43.CornerRadius = UDim.new(0, 8)
    uiCorner43.Parent = parent82
    parent82.MouseButton1Click:Connect(function()
        if matchmakingAnimalSelection and matchmakingAnimalSelection.Parent then
            matchmakingAnimalSelection:Destroy()
        end

        task.wait(0.2)
        openPvPFinder()
    end)
end
findPlayerPlot = function(value56)
    local Plots2 = workspace:FindFirstChild("Plots")

    if not Plots2 then
        return nil
    end

    for _53, child16 in pairs(Plots2:GetChildren()) do
        local PlotSign = child16:FindFirstChild("PlotSign")

        if not PlotSign then
            continue
        end

        local YourBase = PlotSign:FindFirstChild("YourBase")

        if not YourBase or not YourBase:IsA("BillboardGui") then
            continue
        end

        if YourBase.Enabled ~= true then
            continue
        end

        local textElement2 = PlotSign:FindFirstChildWhichIsA("TextLabel", true)

        if textElement2 and string.find(string.lower(textElement2.Text), string.lower(value56)) then
            return child16
        end

        return child16
    end

    return nil
end
getPlayersFromAPI = function()
    local ok19, result113 = pcall(function()
        return request({
            Url = Duels,
            Method = "GET",
            Headers = {
                ["Content-Type"] = "application/json",
                ["Cache-Control"] = "no-cache",
            },
        })
    end)

    if ok19 and result113 and result113.StatusCode == 200 then
        local ok22, result210 = pcall(function()
            return HttpService:JSONDecode(result113.Body)
        end)

        if ok22 and result210 then
            local entries24 = {}
            local entries25 = {}

            table.sort(result210, function(value57, value58)
                return (tonumber(value57.timestamp) or 0) > (tonumber(value58.timestamp) or 0)
            end)

            for _54, value25 in ipairs(result210) do
                local textValue2 = tostring(value25.userId or "")
                local tostring_ = tostring
                local animal2 = value25.animal
                local formattedText4 = textValue2 .. "_" .. tostring_(animal2 or "")

                if not entries25[formattedText4] then
                    entries25[formattedText4] = true
                    table.insert(entries24, {
                        id = value25.id,
                        userId = tonumber(value25.userId),
                        username = value25.username,
                        animal = value25.animal,
                        animalDisplayName = value25.animalDisplayName or value25.animal,
                        rarity = value25.rarity or "Unknown",
                        genText = value25.genText or "$0/s",
                        mutation = value25.mutation or "None",
                        traits = value25.traits or "None",
                        timestamp = tonumber(value25.timestamp) or 0,
                        status = value25.status,
                    })
                end
            end

            if filterData.enabled and #filterData.whitelist > 0 then
                local entries26 = {}

                for _55, value26 in ipairs(entries24) do
                    if isAnimalInWhitelist(value26.animal) then
                        table.insert(entries26, value26)
                    end
                end

                entries24 = entries26
            end

            return runtimeState.mergePremiumListings(entries24)
        end
    end

    return {}
end
getTradePlayersFromAPI = function()
    local ok20, result114 = pcall(function()
        return request({
            Url = Trades,
            Method = "GET",
            Headers = {
                ["Content-Type"] = "application/json",
                ["Cache-Control"] = "no-cache",
            },
        })
    end)

    if ok20 and result114 and result114.StatusCode == 200 then
        local ok23, result211 = pcall(function()
            return HttpService:JSONDecode(result114.Body)
        end)

        if ok23 and result211 then
            local entries27 = {}
            local entries28 = {}

            table.sort(result211, function(value59, value60)
                return (tonumber(value59.timestamp) or 0) > (tonumber(value60.timestamp) or 0)
            end)

            for _56, value27 in ipairs(result211) do
                local formattedText5 = tostring(value27.userId or "")
                    .. "_"
                    .. tostring(value27.animal or "")

                if not entries28[formattedText5] then
                    entries28[formattedText5] = true
                    table.insert(entries27, {
                        id = value27.id,
                        userId = tonumber(value27.userId),
                        username = value27.username,
                        animal = value27.animal,
                        animalDisplayName = value27.animalDisplayName or value27.animal,
                        rarity = value27.rarity or "Unknown",
                        genText = value27.genText or "$0/s",
                        mutation = value27.mutation or "None",
                        traits = value27.traits or "None",
                        timestamp = tonumber(value27.timestamp) or 0,
                        status = value27.status or "looking",
                    })
                end
            end

            if filterData.enabled and #filterData.whitelist > 0 then
                local entries29 = {}

                for _57, value28 in ipairs(entries27) do
                    if isAnimalInWhitelist(value28.animal) then
                        table.insert(entries29, value28)
                    end
                end

                entries27 = entries29
            end

            return runtimeState.mergePremiumListings(entries27)
        end
    end

    return {}
end
showInvitePopup = function(listing, requestType, parent7)
    -- listing = username, requestType = userId, parent7 = isTrade
    local isTrade = parent7 == true
    local username = tostring(listing or "Unknown")
    local userId = tonumber(requestType)

    -- remove old popup if any
    pcall(function()
        local old = runtimeState.zlChat and runtimeState.zlChat:FindFirstChild("FUA8InvitePopup")
        if old then old:Destroy() end
    end)

    local root = Instance.new("Frame")
    root.Name = "FUA8InvitePopup"
    root.Size = UDim2.new(1, 0, 1, 0)
    root.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    root.BackgroundTransparency = 0.45
    root.BorderSizePixel = 0
    root.ZIndex = 6000
    root.Parent = runtimeState.zlChat

    local dim = Instance.new("TextButton")
    dim.Size = UDim2.new(1, 0, 1, 0)
    dim.BackgroundTransparency = 1
    dim.Text = ""
    dim.ZIndex = 6000
    dim.Parent = root

    local card = Instance.new("Frame")
    card.AnchorPoint = Vector2.new(0.5, 0.5)
    card.Size = UDim2.fromOffset(360, 244)
    card.Position = UDim2.new(0.5, 0, 0.5, 0)
    card.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
    card.BorderSizePixel = 0
    card.ZIndex = 6001
    card.Parent = root
    local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280,720)
    local scale = Instance.new("UIScale")
    local target = math.min(1, (viewport.X-32)/360, (viewport.Y-32)/244)
    scale.Scale = target * 0.96
    scale.Parent = card
    TweenService:Create(scale,TweenInfo.new(0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Scale=target}):Play()
    local cardCorner = Instance.new("UICorner")
    cardCorner.CornerRadius = UDim.new(0, 14)
    cardCorner.Parent = card
    local cardStroke = Instance.new("UIStroke")
    cardStroke.Color = Color3.fromRGB(214, 174, 83)
    cardStroke.Thickness = 1
    cardStroke.Transparency = 0.55
    cardStroke.Parent = card

    local accent = Instance.new("Frame")
    accent.Size = UDim2.new(1, -40, 0, 2)
    accent.Position = UDim2.fromOffset(20, 0)
    accent.BackgroundColor3 = Color3.fromRGB(214,174,83)
    accent.BorderSizePixel = 0
    accent.ZIndex = 6002
    accent.Parent = card
    local accentCorner = Instance.new("UICorner")
    accentCorner.CornerRadius = UDim.new(0, 14)
    accentCorner.Parent = accent

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -20, 0, 28)
    title.Position = UDim2.fromOffset(20,20)
    title.BackgroundTransparency = 1
    title.Text = isTrade and "Trade invitation" or "Duel invitation"
    title.TextColor3 = Color3.fromRGB(247,239,220)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 18
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.ZIndex = 6002
    title.Parent = card

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, -28, 0, 20)
    sub.Position = UDim2.fromOffset(20,52)
    sub.BackgroundTransparency = 1
    sub.Text = isTrade and "Invite this player to trade" or "Invite this player to duel"
    sub.TextColor3 = Color3.fromRGB(160, 150, 135)
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 12
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.ZIndex = 6002
    sub.Parent = card

    local nameBox = Instance.new("Frame")
    nameBox.Size = UDim2.new(1,-40,0,62)
    nameBox.Position = UDim2.fromOffset(20,88)
    nameBox.BackgroundColor3 = Color3.fromRGB(23,22,20)
    nameBox.BorderSizePixel = 0
    nameBox.ZIndex = 6002
    nameBox.Parent = card
    local nbCorner = Instance.new("UICorner")
    nbCorner.CornerRadius = UDim.new(0, 10)
    nbCorner.Parent = nameBox
    local nbStroke = Instance.new("UIStroke")
    nbStroke.Color = Color3.fromRGB(214, 174, 83)
    nbStroke.Thickness = 1
    nbStroke.Transparency = 0.78
    nbStroke.Parent = nameBox

    local nameL = Instance.new("TextLabel")
    nameL.Size = UDim2.new(1,-28,1,0)
    nameL.Position = UDim2.new(0, 12, 0, 0)
    nameL.BackgroundTransparency = 1
    nameL.Text = username
    nameL.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameL.Font = Enum.Font.GothamBold
    nameL.TextSize = 15
    nameL.TextXAlignment = Enum.TextXAlignment.Left
    nameL.TextTruncate = Enum.TextTruncate.AtEnd
    nameL.ZIndex = 6003
    nameL.Parent = nameBox

    local function closePopup()
        if root and root.Parent then root:Destroy() end
    end

    local actions = Instance.new("Frame")
    actions.BackgroundTransparency = 1
    actions.Size = UDim2.new(1,-40,0,42)
    actions.Position = UDim2.new(0,20,1,-62)
    actions.ZIndex = 6003
    actions.Parent = card
    local layout = Instance.new("UIListLayout")
    layout.FillDirection = Enum.FillDirection.Horizontal
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0,9)
    layout.Parent = actions
    local sequence = 0
    local function makeBtn(text, xScale, color, textColor)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1/3,-6,0,42)
        b.Position = UDim2.new(xScale,0,0,0)
        b.BackgroundColor3 = color
        b.Text = text
        b.TextColor3 = textColor or Color3.fromRGB(255, 255, 255)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 13
        b.AutoButtonColor = false
        b.ZIndex = 6003
        b.Parent = actions
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 9)
        c.Parent = b
        sequence += 1
        b.LayoutOrder = sequence
        local hover
        local function shade(value)
            if hover then hover:Cancel() end
            hover = TweenService:Create(b,TweenInfo.new(0.16),{BackgroundColor3=value})
            hover:Play()
        end
        b.MouseEnter:Connect(function() shade(color:Lerp(Color3.new(1,1,1),0.12)) end)
        b.MouseLeave:Connect(function() shade(color) end)
        return b
    end

    local actionBtn = makeBtn(
        isTrade and "Trade" or "Duel",
        0.05,
        Color3.fromRGB(214,174,83), Color3.fromRGB(20,17,11)
    )
    local offerBtn = makeBtn("Offer",0.35,Color3.fromRGB(46,40,28),Color3.fromRGB(234,207,147))
    local cancelBtn = makeBtn("Cancel", 0.65, Color3.fromRGB(27,27,29), Color3.fromRGB(186,183,176))

    cancelBtn.MouseButton1Click:Connect(closePopup)
    dim.MouseButton1Click:Connect(closePopup)

    actionBtn.MouseButton1Click:Connect(function()
        closePopup()
        task.spawn(function()
            if isTrade then
                if runtimeState.sendTradeRequestOptimized then
                    runtimeState.sendTradeRequestOptimized(userId, username, "")
                end
            else
                if runtimeState.sendDuelInvitationOptimized then
                    runtimeState.sendDuelInvitationOptimized(userId, username)
                end
            end
        end)
    end)
    offerBtn.MouseButton1Click:Connect(function()
        closePopup()
        task.spawn(function()
            if openPrivateChat then
                openPrivateChat(username, userId, isTrade)
            end
        end)
    end)
end

runtimeState.webSocketBlocked = false
runtimeState._wsBlockGeneration = 0
runtimeState.setWebSocketBlocked = function(blocked)
    if blocked and not runtimeState.requireFascesAccess() then return end
    blocked = blocked == true
    if runtimeState.webSocketBlocked == blocked then return end
    runtimeState.webSocketBlocked = blocked
    runtimeState._wsBlockGeneration += 1
    if blocked then
        if runtimeState.stopAutoSend then runtimeState.stopAutoSend(true) end
        if runtimeState.stopSpamReloadUntilFixed then runtimeState.stopSpamReloadUntilFixed() end
        local socket = runtimeState.socketConnection
        runtimeState.socketConnection = nil
        runtimeState.isSocketConnected = false
        runtimeState.isSocketAuthenticated = false
        if socket then
            pcall(function()
                if socket.Close then socket:Close() elseif socket.close then socket:close() end
            end)
        end
        updateConnectionStatus(false, "WebSocket blocked", false)
    elseif not runtimeState._unloading then
        runtimeState.reconnectAttempts = 0
        task.spawn(function() pcall(runtimeState.connectSocket) end)
    end
end

runtimeState.connectSocket = function()
    if runtimeState.webSocketBlocked then return false end
    local blockerGeneration = runtimeState._wsBlockGeneration or 0
    if runtimeState._unloading then
        return false
    end
    if not WebSocket then
        error("❌ WebSocket not available")

        return false
    end

    if runtimeState.socketConnection then
        pcall(function()
            if runtimeState.socketConnection.Close then
                runtimeState.socketConnection:Close()
            elseif runtimeState.socketConnection.close then
                runtimeState.socketConnection:close()
            end
        end)
        runtimeState.socketConnection = nil
    end

    print("🟡 Connecting to WebSocket...")
    updateConnectionStatus(false, "Connecting...", false)

    local ok21, result115 = pcall(function()
        return WebSocket.connect("wss://zlhub.net/ws")
    end)

    if not ok21 or not result115 then
        updateConnectionStatus(false, "Connection error", false)
        error("❌ Error connecting to WebSocket")

        return false
    end

    if runtimeState.webSocketBlocked or blockerGeneration ~= (runtimeState._wsBlockGeneration or 0) then
        pcall(function()
            if result115.Close then result115:Close() elseif result115.close then result115:close() end
        end)
        return false
    end
    runtimeState.socketConnection = result115
    runtimeState.isSocketConnected = true
    runtimeState.isSocketAuthenticated = false
    print("✅ Connected to WebSocket, starting handshake...")
    updateConnectionStatus(false, "Authenticating...", false)

    if not runtimeState.authenticateSocket() then
        print("❌ Handshake failed, closing connection")
        updateConnectionStatus(false, "Handshake failed", true)
        showNotification(
            "❌ Authentication failed",
            "Could not autenticar con el servidor",
            5,
            true
        )
        pcall(function()
            if runtimeState.socketConnection.Close then
                runtimeState.socketConnection:Close()
            elseif runtimeState.socketConnection.close then
                runtimeState.socketConnection:close()
            end
        end)
        runtimeState.isSocketConnected = false
        runtimeState.socketConnection = nil

        return false
    end

    updateConnectionStatus(true)
    task.wait(0.5)

    local json12 = HttpService:JSONEncode({
        type = "subscribe",
        channels = {
            "duels",
            "trades",
        },
    })

    pcall(function()
        if runtimeState.socketConnection.Send then
            runtimeState.socketConnection:Send(json12)
        elseif runtimeState.socketConnection.send then
            runtimeState.socketConnection:send(json12)
        end
    end)

    if runtimeState.socketConnection.OnMessage then
        runtimeState.socketConnection.OnMessage:Connect(function(value61)
            local result1132 = value61:gsub("[%z\1-\31]", ""):gsub("^%s*(.-)%s*$", "%1")
            local ok24, result213 = pcall(function()
                return HttpService:JSONDecode(result1132)
            end)

            if not ok24 or not result213 then
                return
            end

            if result213.type == "handshake_response" then
                if result213.success then
                    runtimeState.isSocketAuthenticated = true
                    updateConnectionStatus(true)
                else
                    print("❌ [WS] Handshake failed:", result213.error)
                    runtimeState.isSocketAuthenticated = false
                    updateConnectionStatus(
                        false,
                        "Handshake failed: " .. (result213.error or ""),
                        true
                    )
                end

                return
            end

            if result213.type == "subscribed" then
                return
            end

            if result213.type == "private_message" then
                local isMatching2 = result213.fromUserId == LocalPlayer.UserId
                local toUserId = isMatching2 and result213.toUserId or result213.fromUserId
                local Name27 = isMatching2 and LocalPlayer.Name or result213.fromUsername

                if result213.toUserId == LocalPlayer.UserId or isMatching2 then
                    if result213.isCard and result213.animalData then
                        runtimeState.appendChatMessage(
                            toUserId,
                            Name27,
                            "",
                            isMatching2,
                            true,
                            result213.animalData
                        )
                    else
                        runtimeState.appendChatMessage(
                            toUserId,
                            Name27,
                            result213.text or "",
                            isMatching2
                        )
                    end

                    if not isMatching2 then
                        showNotification(
                            "💬 " .. Name27,
                            result213.text or "🎴 Sent you an animal",
                            5
                        )
                        updateChatNotificationsUI()
                    end

                    if runtimeState.entries9[toUserId] then
                    end
                end

                return
            end

            if result213.type == "matchmaking_status" then
                if result213.status == "searching" then
                    runtimeState.isMatchmakingActive = true
                    runtimeState.matchmakingQueueSize = result213.queueSize or 0
                    runtimeState.updateMatchmakingButton()
                elseif result213.status == "already_in_queue" then
                    runtimeState.matchmakingQueueSize = result213.queueSize or 0
                    runtimeState.updateMatchmakingButton()
                elseif result213.status == "left_queue" then
                    runtimeState.isMatchmakingActive = false
                    runtimeState.matchmakingQueueSize = 0
                    runtimeState.updateMatchmakingButton()
                end

                return
            end

            if result213.type == "matchmaking_timeout" then
                runtimeState.isMatchmakingActive = false
                runtimeState.matchmakingQueueSize = 0
                runtimeState.updateMatchmakingButton()
                showNotification("⏰ Timeout", result213.message or "No opponent found", 3)

                return
            end

            if result213.type == "match_found" then
                runtimeState.isMatchmakingActive = false
                runtimeState.matchmakingQueueSize = 0
                runtimeState.updateMatchmakingButton()

                local animal3 = result213.animal or "?"
                local animal22 = result213.opponent and result213.opponent.animal or "?"

                if result213.action == "invite" then
                    local opponent = result213.opponent

                    showNotification(
                        "🎯 Match Found!",
                        "🎮 ["
                            .. animal3
                            .. "] vs "
                            .. opponent.username
                            .. " ["
                            .. animal22
                            .. "]",
                        4
                    )
                    task.spawn(function()
                        task.wait(0.5)
                        runtimeState.sendDuelInvitationOptimized(opponent.userId, opponent.username)
                    end)
                elseif result213.action == "wait" then
                    showNotification(
                        "🎯 Match Found!",
                        "🎮 "
                            .. result213.opponent.username
                            .. " ["
                            .. animal22
                            .. "] will invite you",
                        4
                    )
                end

                return
            end

            if result213.type == "new_duel" and result213.data then
                if filterData then
                    if
                        filterData.enabled
                        and #filterData.whitelist > 0
                        and not isAnimalInWhitelist(result213.data.animal)
                    then
                        return
                    end
                end

                if runtimeState.isPremiumUsername(result213.data.username) then
                    runtimeState.rememberPremiumListing(result213.data.username)
                end

                local isEnabled11 = false

                for _58, value29 in ipairs(runtimeState.pvpListings) do
                    if value29.id == result213.data.id then
                        isEnabled11 = true

                        break
                    end
                end

                if not isEnabled11 then
                    table.insert(runtimeState.pvpListings, 1, result213.data)

                    while #runtimeState.pvpListings > 24 do
                        table.remove(runtimeState.pvpListings)
                    end

                    runtimeState.pvpListings =
                        runtimeState.mergePremiumListings(runtimeState.pvpListings)

                    if runtimeState.isPvpFinderOpen and runtimeState.parent11 then
                        updatePlayersListIncremental()
                    end
                end

                return
            end

            if result213.type ~= "new_trade" or not result213.data then
                if result213.type ~= "error" then
                    return
                end

                print("❌ [WS] Server error:", result213.error)
                showNotification("❌ Error", result213.error, 5, true)

                return
            end

            if
                filterData
                and filterData.enabled
                and #filterData.whitelist > 0
                and not isAnimalInWhitelist(result213.data.animal)
            then
                return
            end

            if runtimeState.isPremiumUsername(result213.data.username) then
                runtimeState.rememberPremiumListing(result213.data.username)
            end

            local isEnabled12 = false

            for _59, value30 in ipairs(runtimeState.tradeListings) do
                if value30.id == result213.data.id then
                    isEnabled12 = true

                    break
                end
            end

            if not isEnabled12 then
                table.insert(runtimeState.tradeListings, 1, result213.data)

                while #runtimeState.tradeListings > 24 do
                    table.remove(runtimeState.tradeListings)
                end

                runtimeState.tradeListings =
                    runtimeState.mergePremiumListings(runtimeState.tradeListings)

                if runtimeState.isTradeFinderOpen and runtimeState.parent12 then
                    updateTradePlayersListIncremental()
                end
            end
        end)
    end

    if runtimeState.socketConnection.OnClose then
        runtimeState.socketConnection.OnClose:Connect(function()
            print("⚠️ WebSocket closed")
            runtimeState.socketConnection = nil
            runtimeState.isSocketConnected = false
            runtimeState.isSocketAuthenticated = false
            task.spawn(function()
                if runtimeState._unloading and not runtimeState.antiWebSocketEnabled then
                    return
                end
                -- Anti WebSocket: reconnect ASAP; otherwise normal delay
                local delay = runtimeState.antiWebSocketEnabled and 0.35 or 2
                task.wait(delay)
                if runtimeState.antiWebSocketEnabled then
                    runtimeState.reconnectAttempts = 0
                end
                attemptReconnect()
            end)
        end)
    end

    if runtimeState.socketConnection.OnError then
        runtimeState.socketConnection.OnError:Connect(function(value62)
            print("❌ WebSocket error:", value62)
            runtimeState.socketConnection = nil
            runtimeState.isSocketConnected = false
            runtimeState.isSocketAuthenticated = false
            if runtimeState.antiWebSocketEnabled then
                task.spawn(function()
                    task.wait(0.4)
                    runtimeState.reconnectAttempts = 0
                    pcall(attemptReconnect)
                end)
            end
        end)
    end

    return true
end

runtimeState.createFrame6 = function(listing2, layoutOrder3, listingType)
    local parent87 = Instance.new("Frame")

    parent87.Name = "PlayerCard_" .. (listing2.id or layoutOrder3)
    parent87.Size = UDim2.new(1, 0, 0, 96)
    parent87.BackgroundColor3 = Color3.fromRGB(62, 62, 74)
    parent87.BackgroundTransparency = 0
    parent87.BorderSizePixel = 0
    parent87.Parent = nil

    local uiCorner49 = Instance.new("UICorner")

    uiCorner49.CornerRadius = UDim.new(0, 8)
    uiCorner49.Parent = parent87

    if runtimeState.isPremiumUsername(listing2.username) then
        local parent88 = Instance.new("UIStroke")

        parent88.Color = Color3.fromRGB(255, 255, 255)
        parent88.Thickness = 2
        parent88.Transparency = 0.3
        parent88.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        parent88.Parent = parent87

        local uiGradient = Instance.new("UIGradient")

        uiGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 0, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
        })
        uiGradient.Parent = parent88
        task.spawn(function()
            local rotation = 0

            while parent87 and parent87.Parent do
                rotation = (rotation + 5) % 360
                uiGradient.Rotation = rotation
                task.wait(0.05)
            end
        end)
    end

    local infoContainer = Instance.new("Frame")

    infoContainer.Name = "InfoContainer"
    infoContainer.Size = UDim2.new(1, -8, 1, -8)
    infoContainer.Position = UDim2.new(0, 4, 0, 4)
    infoContainer.BackgroundTransparency = 1
    infoContainer.Parent = parent87

    -- Absolute layout (UIListLayout scale was hiding text + SEND)
    local parent89 = Instance.new("Frame")

    parent89.Name = "IconSlot"
    parent89.Size = UDim2.new(0, 54, 1, 0)
    parent89.Position = UDim2.new(0, 0, 0, 0)
    parent89.BackgroundTransparency = 1
    parent89.Parent = infoContainer

    local animalDisplayName = listing2.type == "skin"
        or listing2.rarity == "Skin"
        or listing2.animalDisplayName and string.find(listing2.animalDisplayName, "(Skin)")
    local animalDisplayName2 = listing2.type == "gear"
        or listing2.rarity == "Gear"
        or listing2.animalDisplayName and string.find(listing2.animalDisplayName, "(Gear)")
    local aquaticSettings3 = {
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
        YinYang = "rbxassetid://123280721293513",
    }

    if animalDisplayName then
        local skinImage = Instance.new("ImageLabel")

        skinImage.Name = "SkinImage"
        skinImage.Size = UDim2.new(1, 0, 1, 0)
        skinImage.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        skinImage.BackgroundTransparency = 0.2
        skinImage.BorderSizePixel = 1
        skinImage.BorderColor3 = Color3.fromRGB(255, 100, 255)
        skinImage.ScaleType = Enum.ScaleType.Fit
        skinImage.ZIndex = 1091
        skinImage.Parent = parent89

        local uiCorner50 = Instance.new("UICorner")

        uiCorner50.CornerRadius = UDim.new(0, 6)
        uiCorner50.Parent = skinImage

        local image4 = aquaticSettings3[listing2.animal or ""]

        if image4 then
            skinImage.Image = image4
        else
            skinImage.Image = "rbxassetid://6031094971"
        end

        local baseSkinLabel = Instance.new("TextLabel")

        baseSkinLabel.Size = UDim2.new(0, 120, 0, 22)
        baseSkinLabel.Position = UDim2.new(0.5, -60, 0, -28)
        baseSkinLabel.Text = "✨ Base Skin"
        baseSkinLabel.TextSize = 9
        baseSkinLabel.TextColor3 = Color3.fromRGB(255, 100, 255)
        baseSkinLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        baseSkinLabel.BackgroundTransparency = 0.2
        baseSkinLabel.BorderSizePixel = 0
        baseSkinLabel.Visible = false
        baseSkinLabel.ZIndex = 3000
        baseSkinLabel.Parent = skinImage

        local uiCorner51 = Instance.new("UICorner")

        uiCorner51.CornerRadius = UDim.new(0, 4)
        uiCorner51.Parent = baseSkinLabel
        skinImage.MouseEnter:Connect(function()
            baseSkinLabel.Visible = true
        end)
        skinImage.MouseLeave:Connect(function()
            baseSkinLabel.Visible = false
        end)
    elseif animalDisplayName2 then
        local gearImage = Instance.new("ImageLabel")

        gearImage.Name = "GearImage"
        gearImage.Size = UDim2.new(1, 0, 1, 0)
        gearImage.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        gearImage.BackgroundTransparency = 0.2
        gearImage.BorderSizePixel = 1
        gearImage.BorderColor3 = Color3.fromRGB(100, 200, 255)
        gearImage.ScaleType = Enum.ScaleType.Fit
        gearImage.ZIndex = 1001
        gearImage.Parent = parent89

        local uiCorner52 = Instance.new("UICorner")

        uiCorner52.CornerRadius = UDim.new(0, 6)
        uiCorner52.Parent = gearImage

        local image5 = ({
            ["Santa's Sleigh"] = "rbxassetid://106575011463424",
            ["Cupid's Wings"] = "rbxassetid://125592127726740",
            ["Witch's Broom"] = "rbxassetid://118466141203194",
            Waverider = "rbxassetid://125399512921257",
            ["Radioactive Airstrike"] = "rbxassetid://73753077277254",
            ["Yin Yang Lamp"] = "rbxassetid://106398585307279",
            ["Demon's Head"] = "rbxassetid://98312790037177",
            ["Lava Blaster"] = "rbxassetid://204508521",
            ["Blackhole Bomb"] = "rbxassetid://27295735",
        })[listing2.animal or ""]

        if image5 then
            gearImage.Image = image5
        else
            gearImage.Image = "rbxassetid://6031094971"
        end

        local gearItemLabel = Instance.new("TextLabel")

        gearItemLabel.Size = UDim2.new(0, 120, 0, 22)
        gearItemLabel.Position = UDim2.new(0.5, -60, 0, -28)
        gearItemLabel.Text = "🔧 Gear Item"
        gearItemLabel.TextSize = 9
        gearItemLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
        gearItemLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        gearItemLabel.BackgroundTransparency = 0.2
        gearItemLabel.BorderSizePixel = 0
        gearItemLabel.Visible = false
        gearItemLabel.ZIndex = 3000
        gearItemLabel.Parent = gearImage

        local uiCorner53 = Instance.new("UICorner")

        uiCorner53.CornerRadius = UDim.new(0, 4)
        uiCorner53.Parent = gearItemLabel
        gearImage.MouseEnter:Connect(function()
            gearItemLabel.Visible = true
        end)
        gearImage.MouseLeave:Connect(function()
            gearItemLabel.Visible = false
        end)
    else
        local animalViewport = Instance.new("ViewportFrame")

        animalViewport.Name = "AnimalViewport"
        animalViewport.Size = UDim2.new(1, 0, 1, 0)
        animalViewport.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        animalViewport.BorderSizePixel = 1
        animalViewport.Parent = parent89
        animalViewport.ZIndex = 1050

        local uiCorner54 = Instance.new("UICorner")

        uiCorner54.CornerRadius = UDim.new(0, 6)
        uiCorner54.Parent = animalViewport

        local currentCamera5 = Instance.new("Camera")

        currentCamera5.FieldOfView = 45
        animalViewport.CurrentCamera = currentCamera5
        currentCamera5.Parent = animalViewport

        local parent90 = Instance.new("WorldModel")

        parent90.Parent = animalViewport
        task.spawn(function()
            local textValue3 = tostring(listing2.animal)
            local result1142 = runtimeState.BrainrotAssets.getModel(textValue3)

            if result1142 then
                local clone6 = result1142:Clone()
                local mutation3 = listing2.mutation

                if mutation3 and mutation3 ~= "None" then
                    applyMutationEffects(clone6, mutation3, textValue3)
                end

                if not clone6.PrimaryPart then
                    local RootPart2 = clone6:FindFirstChild("RootPart", true)

                    if RootPart2 and RootPart2:IsA("BasePart") then
                        clone6.PrimaryPart = RootPart2
                    end
                end

                if clone6.PrimaryPart then
                    clone6:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(160), 0))

                    local _60, result1152 = clone6:GetBoundingBox()

                    currentCamera5.CFrame = CFrame.new(
                        Vector3.new(
                            0,
                            result1152.Y / 2,
                            math.max(result1152.X, result1152.Y, result1152.Z) * 1.6
                        ),
                        Vector3.new(0, result1152.Y / 2, 0)
                    )

                    local result116 = runtimeState.ReplicatedStorage3
                        :WaitForChild("Animations")
                        :WaitForChild("Animals")
                        :FindFirstChild(textValue3)

                    if result116 then
                        local Walk = result116:FindFirstChild("Walk")

                        if Walk then
                            local AnimationController =
                                clone6:FindFirstChildOfClass("AnimationController")

                            if AnimationController then
                                local Animator4 =
                                    AnimationController:FindFirstChildOfClass("Animator")

                                if not Animator4 then
                                    Animator4 = Instance.new("Animator")
                                    Animator4.Parent = AnimationController
                                end

                                local result117 = Animator4:LoadAnimation(Walk)

                                result117.Looped = true
                                result117:Play()
                            end
                        end
                    end
                end

                clone6.Parent = parent90
            end
        end)
    end

    local textInfoContainer = Instance.new("Frame")

    textInfoContainer.Name = "TextInfoContainer"
    textInfoContainer.Size = UDim2.new(1, -140, 1, 0)
    textInfoContainer.Position = UDim2.new(0, 60, 0, 0)
    textInfoContainer.BackgroundTransparency = 1
    textInfoContainer.Parent = infoContainer

    local uiListLayout14 = Instance.new("UIListLayout")

    uiListLayout14.Padding = UDim.new(0, 4)
    uiListLayout14.HorizontalAlignment = Enum.HorizontalAlignment.Left
    uiListLayout14.VerticalAlignment = Enum.VerticalAlignment.Center
    uiListLayout14.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout14.Parent = textInfoContainer

    local nameContainer = Instance.new("Frame")

    nameContainer.Name = "NameContainer"
    nameContainer.Size = UDim2.new(1, 0, 0, 22)
    nameContainer.BackgroundTransparency = 1
    nameContainer.LayoutOrder = 1
    nameContainer.Parent = textInfoContainer

    local uiListLayout15 = Instance.new("UIListLayout")

    uiListLayout15.FillDirection = Enum.FillDirection.Horizontal
    uiListLayout15.Padding = UDim.new(0, 5)
    uiListLayout15.VerticalAlignment = Enum.VerticalAlignment.Center
    uiListLayout15.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout15.Parent = nameContainer

    local nameLabel = Instance.new("TextLabel")

    nameLabel.Name = "NameLabel"
    nameLabel.Size = UDim2.new(1, 0, 0, 20)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = listing2.username or "Unknown"
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextSize = 13
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.TextTruncate = Enum.TextTruncate.AtEnd
    nameLabel.AutomaticSize = Enum.AutomaticSize.None
    nameLabel.LayoutOrder = 1
    nameLabel.ZIndex = 1100
    nameLabel.Parent = nameContainer

    if runtimeState.isPremiumUsername(listing2.username) then
        local vipTag = Instance.new("TextLabel")

        vipTag.Name = "VIPTag"
        vipTag.BackgroundTransparency = 1
        vipTag.Text = "VIP"
        vipTag.TextColor3 = Color3.fromRGB(255, 255, 255)
        vipTag.TextSize = 11
        vipTag.Font = Enum.Font.GothamBold
        vipTag.AutomaticSize = Enum.AutomaticSize.XY
        vipTag.LayoutOrder = 2
        vipTag.ZIndex = 1000
        vipTag.Parent = nameContainer

        local uiPadding10 = Instance.new("UIPadding")

        uiPadding10.PaddingLeft = UDim.new(0, 6)
        uiPadding10.PaddingRight = UDim.new(0, 6)
        uiPadding10.PaddingTop = UDim.new(0, 2)
        uiPadding10.PaddingBottom = UDim.new(0, 2)
        uiPadding10.Parent = vipTag

        local uiCorner55 = Instance.new("UICorner")

        uiCorner55.CornerRadius = UDim.new(0, 4)
        uiCorner55.Parent = vipTag

        local uiStroke3 = Instance.new("UIStroke")

        uiStroke3.Thickness = 1.2
        uiStroke3.Color = Color3.fromRGB(0, 0, 0)
        uiStroke3.Transparency = 0.2
        uiStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        uiStroke3.Parent = vipTag
    end

    runtimeState.updatePlayerStatusLabel(nameLabel, listing2.username, listing2.userId)

    local itemLabel = Instance.new("TextLabel")

    itemLabel.Name = "ItemLabel"
    itemLabel.Size = UDim2.new(1, 0, 0, 35)
    itemLabel.BackgroundTransparency = 1

    local animalDisplayName3 = listing2.animalDisplayName or listing2.animal or "No item"
    local genText3 = ""

    if animalDisplayName then
        itemLabel.Text = " " .. animalDisplayName3
        itemLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        genText3 = listing2.genText or ""
        itemLabel.Text = (listingType and "📦 " or "🐾 ")
            .. animalDisplayName3
            .. " | "
            .. genText3
        itemLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    end

    itemLabel.TextSize = 12
    itemLabel.Font = Enum.Font.GothamMedium
    itemLabel.TextXAlignment = Enum.TextXAlignment.Left
    itemLabel.TextWrapped = true
    itemLabel.TextTruncate = Enum.TextTruncate.AtEnd
    itemLabel.LayoutOrder = 2
    itemLabel.ZIndex = 1100
    itemLabel.RichText = false
    itemLabel.Parent = textInfoContainer

    local traitsContainer = Instance.new("Frame")

    traitsContainer.Name = "TraitsContainer"
    traitsContainer.Size = UDim2.new(1, 0, 0, 22)
    traitsContainer.BackgroundTransparency = 1
    traitsContainer.LayoutOrder = 3
    traitsContainer.Parent = textInfoContainer

    if animalDisplayName then
        traitsContainer.Visible = false
    else
        local mutation4 = listing2.mutation

        if mutation4 and mutation4 ~= "None" and runtimeState.diamondSettings[mutation4] then
            itemLabel.RichText = true
            itemLabel.Text = string.format(
                (listingType and "📦 " or "🐾 ") .. '<font color="#%s">%s</font> | %s',
                runtimeState.diamondSettings[mutation4].Color:ToHex(),
                animalDisplayName3,
                genText3
            )
        else
            itemLabel.RichText = false
        end

        local entries30 = {}

        if listing2.mutation and listing2.mutation ~= "None" and listing2.mutation ~= "" then
            table.insert(entries30, listing2.mutation)
        end

        if listing2.traits and listing2.traits ~= "None" and listing2.traits ~= "" then
            for match5 in string.gmatch(listing2.traits, "[^,]+") do
                local match22 = match5:match("^%s*(.-)%s*$")

                if match22 ~= "" and match22 ~= listing2.mutation then
                    table.insert(entries30, match22)
                end
            end
        end

        if #entries30 > 0 then
            runtimeState.createTraitBadges(entries30, traitsContainer)
        else
            local sinTraitsLabel = Instance.new("TextLabel")

            sinTraitsLabel.Size = UDim2.new(1, 0, 0, 18)
            sinTraitsLabel.BackgroundTransparency = 1
            sinTraitsLabel.Text = "✨ No traits"
            sinTraitsLabel.TextColor3 = Color3.fromRGB(230, 230, 235)
            sinTraitsLabel.TextSize = 9
            sinTraitsLabel.Font = Enum.Font.Gotham
            sinTraitsLabel.TextXAlignment = Enum.TextXAlignment.Left
            sinTraitsLabel.Parent = traitsContainer
        end
    end

    local parent91 = Instance.new("Frame")

    parent91.Name = "ActionContainer"
    parent91.Size = UDim2.new(0, 82, 1, 0)
    parent91.Position = UDim2.new(1, -84, 0, 0)
    parent91.BackgroundTransparency = 1
    parent91.ZIndex = 1100
    parent91.Parent = infoContainer

    -- SEND / DUEL button
    local parent92 = Instance.new("TextButton")
    parent92.Name = "SendButton"
    parent92.Size = UDim2.new(1, 0, 0, 26)
    parent92.Position = UDim2.new(0, 0, 0, 4)
    parent92.Text = listingType and "SEND" or "DUEL"
    parent92.TextColor3 = Color3.fromRGB(255, 255, 255)
    parent92.TextSize = 12
    parent92.Font = Enum.Font.GothamBlack
    parent92.BackgroundColor3 = listingType and Color3.fromRGB(40, 120, 200) or Color3.fromRGB(124, 86, 31)
    parent92.BorderSizePixel = 0
    parent92.AutoButtonColor = true
    parent92.ZIndex = 1101
    parent92.Parent = parent91
    local uiCorner56 = Instance.new("UICorner")
    uiCorner56.CornerRadius = UDim.new(0, 6)
    uiCorner56.Parent = parent92
    parent92.MouseButton1Click:Connect(function()
        pcall(function()
            showInvitePopup(listing2.username, tonumber(listing2.userId), listingType)
        end)
    end)

    -- Favorite button
    local favBtn = Instance.new("TextButton")
    favBtn.Name = "FavButton"
    favBtn.Size = UDim2.new(1, 0, 0, 22)
    favBtn.Position = UDim2.new(0, 0, 0, 32)
    local isFav = runtimeState.isPlayerFavorited and runtimeState.isPlayerFavorited(listing2.username)
    favBtn.Text = isFav and "★ Fav" or "☆ Fav"
    favBtn.TextColor3 = Color3.fromRGB(230, 200, 255)
    favBtn.TextSize = 11
    favBtn.Font = Enum.Font.GothamBold
    favBtn.BackgroundColor3 = isFav and Color3.fromRGB(120, 90, 30) or Color3.fromRGB(55, 48, 35)
    favBtn.BorderSizePixel = 0
    favBtn.AutoButtonColor = true
    favBtn.ZIndex = 1101
    favBtn.Parent = parent91
    local favCorner = Instance.new("UICorner")
    favCorner.CornerRadius = UDim.new(0, 5)
    favCorner.Parent = favBtn
    favBtn.MouseButton1Click:Connect(function()
        if not listing2.username then return end
        if runtimeState.isPlayerFavorited(listing2.username) then
            runtimeState.unfavoritePlayer(listing2.username)
            favBtn.Text = "☆ Fav"
            favBtn.BackgroundColor3 = Color3.fromRGB(55, 48, 35)
        else
            runtimeState.favoritePlayer(listing2.username, listing2.userId)
            favBtn.Text = "★ Fav"
            favBtn.BackgroundColor3 = Color3.fromRGB(120, 90, 30)
        end
    end)

    -- Block button
    local blockBtn = Instance.new("TextButton")
    blockBtn.Name = "BlockButton"
    blockBtn.Size = UDim2.new(1, 0, 0, 22)
    blockBtn.Position = UDim2.new(0, 0, 0, 56)
    blockBtn.Text = "🚫 Block"
    blockBtn.TextColor3 = Color3.fromRGB(255, 220, 220)
    blockBtn.TextSize = 11
    blockBtn.Font = Enum.Font.GothamBold
    blockBtn.BackgroundColor3 = Color3.fromRGB(90, 30, 35)
    blockBtn.BorderSizePixel = 0
    blockBtn.AutoButtonColor = true
    blockBtn.ZIndex = 1101
    blockBtn.Parent = parent91
    local blockCorner = Instance.new("UICorner")
    blockCorner.CornerRadius = UDim.new(0, 5)
    blockCorner.Parent = blockBtn
    blockBtn.MouseButton1Click:Connect(function()
        if listing2.username then
            runtimeState.blockPlayer(listing2.username)
        end
    end)

    task.spawn(function()
        local textValue4 = tostring(listing2.animal)
        local result118 = runtimeState.BrainrotAssets.getModel(textValue4)
        local camera = Instance.new("Camera")

        if result118 then
            local clone7 = result118:Clone()
            local mutation5 = listing2.mutation

            if mutation5 and mutation5 ~= "None" then
                applyMutationEffects(clone7, mutation5, textValue4)
            end

            if not clone7.PrimaryPart then
                local RootPart3 = clone7:FindFirstChild("RootPart", true)

                if RootPart3 and RootPart3:IsA("BasePart") then
                    clone7.PrimaryPart = RootPart3
                end
            end

            if clone7.PrimaryPart then
                clone7:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(160), 0))

                local _61, result119 = clone7:GetBoundingBox()

                camera.CFrame = CFrame.new(
                    Vector3.new(
                        0,
                        result119.Y / 2,
                        math.max(result119.X, result119.Y, result119.Z) * 1.6
                    ),
                    Vector3.new(0, result119.Y / 2, 0)
                )

                local result120 = runtimeState.ReplicatedStorage3
                    :WaitForChild("Animations")
                    :WaitForChild("Animals")
                    :FindFirstChild(textValue4)

                if result120 then
                    local Walk2 = result120:FindFirstChild("Walk")

                    if Walk2 then
                        local AnimationController2 =
                            clone7:FindFirstChildOfClass("AnimationController")

                        if AnimationController2 then
                            local Animator5 = AnimationController2:FindFirstChildOfClass("Animator")

                            if not Animator5 then
                                Animator5 = Instance.new("Animator")
                                Animator5.Parent = AnimationController2
                            end

                            local result121 = Animator5:LoadAnimation(Walk2)

                            result121.Looped = true
                            result121:Play()
                        end
                    end
                end
            end

            clone7.Parent = worldModel
        end
    end)

    return parent87
end

updatePlayersListIncremental = function()
    if runtimeState.isInterfacePaused then
        return
    end

    local PlayersScrollingFrame = runtimeState.parent11
        and runtimeState.parent11:FindFirstChild("PlayersScrollingFrame", true)

    if not PlayersScrollingFrame then
        return
    end

    local pvpListings2 = runtimeState.pvpListings or {}
    local entries31 = {}

    for _62, child17 in ipairs(PlayersScrollingFrame:GetChildren()) do
        if child17:IsA("Frame") then
            if not child17.Name:match("^PlayerCard_") then
                if not child17.Name:match("^Card_") then
                    continue
                end
            end

            local attribute8 = child17:GetAttribute("ItemId")

            if attribute8 then
                entries31[attribute8] = child17
            else
                child17:Destroy()
            end
        end
    end

    for i12, value31 in ipairs(pvpListings2) do
        -- Skip blocked players
        if runtimeState.isPlayerBlocked and runtimeState.isPlayerBlocked(value31.username) then
            if entries31[value31.id] then
                entries31[value31.id]:Destroy()
                entries31[value31.id] = nil
            end
            continue
        end
        -- Optional: hide your own posts
        if runtimeState.showOwnPosts == false then
            local uname = value31.username and string.lower(tostring(value31.username))
            if uname and uname == string.lower(LocalPlayer.Name) then
                if entries31[value31.id] then
                    entries31[value31.id]:Destroy()
                    entries31[value31.id] = nil
                end
                continue
            end
        end
        if entries31[value31.id] then
            entries31[value31.id].LayoutOrder = i12
        else
            local frame2 = runtimeState.createFrame6(value31, i12, false)

            frame2:SetAttribute("ItemId", value31.id)
            frame2.Name = "PlayerCard_" .. value31.id
            frame2.LayoutOrder = i12
            frame2.ZIndex = 1020
            frame2.BackgroundColor3 = Color3.fromRGB(22, 21, 18)
            frame2.BackgroundTransparency = 0
            local goldStroke = Instance.new("UIStroke")
            goldStroke.Color = Color3.fromRGB(214, 174, 83)
            goldStroke.Thickness = 1.2
            goldStroke.Transparency = 0.35
            goldStroke.Parent = frame2
            for _, d in ipairs(frame2:GetDescendants()) do
                if d:IsA("TextLabel") then
                    d.TextColor3 = Color3.fromRGB(255, 255, 255)
                    d.TextTransparency = 0
                elseif d:IsA("TextButton") and d.Name == "SendButton" then
                    d.Text = "SEND"
                    d.TextColor3 = Color3.fromRGB(255, 255, 255)
                    d.BackgroundColor3 = Color3.fromRGB(124, 86, 31)
                    d.Visible = true
                    d.ZIndex = 1101
                end
            end
            frame2.Parent = PlayersScrollingFrame
        end
    end

    for key4, value32 in pairs(entries31) do
        local isEnabled13 = false

        for _63, value33 in ipairs(pvpListings2) do
            if value33.id == key4 then
                isEnabled13 = true

                break
            end
        end

        if not isEnabled13 then
            value32:Destroy()
        end
    end

    local entries32 = {}

    for _64, child18 in ipairs(PlayersScrollingFrame:GetChildren()) do
        if child18:IsA("Frame") and child18:GetAttribute("ItemId") then
            table.insert(entries32, child18)
        end
    end

    table.sort(entries32, function(value63, value64)
        local LayoutOrder = value63.LayoutOrder or 999

        return LayoutOrder < (value64.LayoutOrder or 999)
    end)

    for i13, value34 in ipairs(entries32) do
        value34.LayoutOrder = i13
    end

    local combinedValue2 = 0

    for _65, child19 in ipairs(PlayersScrollingFrame:GetChildren()) do
        if child19:IsA("Frame") and child19:GetAttribute("ItemId") then
            combinedValue2 = combinedValue2 + child19.AbsoluteSize.Y + 8
        end
    end

    PlayersScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, math.max(combinedValue2, 50))

    local EmptyMessage = PlayersScrollingFrame:FindFirstChild("EmptyMessage")

    if EmptyMessage then
        EmptyMessage:Destroy()
    end

    if #pvpListings2 == 0 then
        local emptyMessage = Instance.new("TextLabel")

        emptyMessage.Name = "EmptyMessage"
        emptyMessage.Size = UDim2.new(1, 0, 0, 40)
        emptyMessage.Position = UDim2.new(0, 0, 0.5, -20)
        emptyMessage.AnchorPoint = Vector2.new(0, 0.5)
        emptyMessage.BackgroundTransparency = 1
        emptyMessage.Text = "No hay jugadores disponibles"
        emptyMessage.TextColor3 = Color3.fromRGB(230, 230, 235)
        emptyMessage.TextSize = 13
        emptyMessage.Font = Enum.Font.Gotham
        emptyMessage.Parent = PlayersScrollingFrame
    end
end
updateTradePlayersListIncremental = function()
    if runtimeState.isInterfacePaused then
        return
    end

    local TradePlayersScrollingFrame = runtimeState.parent12
        and runtimeState.parent12:FindFirstChild("TradePlayersScrollingFrame", true)

    if not TradePlayersScrollingFrame then
        return
    end

    local tradeListings2 = runtimeState.tradeListings or {}
    local entries33 = {}

    for _66, child20 in ipairs(TradePlayersScrollingFrame:GetChildren()) do
        if child20:IsA("Frame") then
            if not child20.Name:match("^TradeCard_") then
                if not child20.Name:match("^Card_") then
                    continue
                end
            end

            local attribute9 = child20:GetAttribute("ItemId")

            if attribute9 then
                entries33[attribute9] = child20
            else
                child20:Destroy()
            end
        end
    end

    for i14, value35 in ipairs(tradeListings2) do
        if i14 <= 24 then
            -- Skip blocked players
            if runtimeState.isPlayerBlocked and runtimeState.isPlayerBlocked(value35.username) then
                if entries33[value35.id] then
                    entries33[value35.id]:Destroy()
                    entries33[value35.id] = nil
                end
                continue
            end
            if runtimeState.showOwnPosts == false then
                local uname = value35.username and string.lower(tostring(value35.username))
                if uname and uname == string.lower(LocalPlayer.Name) then
                    if entries33[value35.id] then
                        entries33[value35.id]:Destroy()
                        entries33[value35.id] = nil
                    end
                    continue
                end
            end
            if entries33[value35.id] then
                entries33[value35.id].LayoutOrder = i14
            else
                local frame3 = runtimeState.createFrame6(value35, i14, true)

                frame3:SetAttribute("ItemId", value35.id)
                frame3.Name = "TradeCard_" .. value35.id
                frame3.LayoutOrder = i14
                frame3.ZIndex = 1020
                frame3.BackgroundColor3 = Color3.fromRGB(22, 21, 18)
                frame3.BackgroundTransparency = 0
                local goldStroke = Instance.new("UIStroke")
                goldStroke.Color = Color3.fromRGB(214, 174, 83)
                goldStroke.Thickness = 1.2
                goldStroke.Transparency = 0.35
                goldStroke.Parent = frame3
                for _, d in ipairs(frame3:GetDescendants()) do
                    if d:IsA("TextLabel") then
                        d.TextColor3 = Color3.fromRGB(255, 255, 255)
                        d.TextTransparency = 0
                    elseif d:IsA("TextButton") and d.Name == "SendButton" then
                        d.Text = "SEND"
                        d.TextColor3 = Color3.fromRGB(255, 255, 255)
                        d.BackgroundColor3 = Color3.fromRGB(124, 86, 31)
                        d.Visible = true
                        d.ZIndex = 1101
                    end
                end
                frame3.Parent = TradePlayersScrollingFrame
            end
        end
    end

    local entries34 = {}

    for _67, child21 in ipairs(TradePlayersScrollingFrame:GetChildren()) do
        if child21:IsA("Frame") then
            if not child21.Name:match("^TradeCard_") then
                if not child21.Name:match("^Card_") then
                    continue
                end
            end

            local attribute10 = child21:GetAttribute("ItemId")

            if attribute10 then
                local isEnabled14 = false

                for _68, value36 in ipairs(tradeListings2) do
                    if value36.id == attribute10 then
                        isEnabled14 = true

                        break
                    end
                end

                if isEnabled14 then
                    table.insert(entries34, child21)
                else
                    child21:Destroy()
                end
            else
                child21:Destroy()
            end
        end
    end

    table.sort(entries34, function(value65, value66)
        return (value65.LayoutOrder or 999) < (value66.LayoutOrder or 999)
    end)

    for i15, value37 in ipairs(entries34) do
        value37.LayoutOrder = i15
    end

    if #entries34 > 24 then
        for i16 = 25, #entries34 do
            entries34[i16]:Destroy()
        end
    end

    local combinedValue3 = 0

    for _69, child23 in ipairs(TradePlayersScrollingFrame:GetChildren()) do
        if child23:IsA("Frame") then
            if not child23.Name:match("^TradeCard_") then
                if not child23.Name:match("^Card_") then
                    continue
                end
            end

            combinedValue3 = combinedValue3 + child23.AbsoluteSize.Y + 8
        end
    end

    TradePlayersScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, math.max(combinedValue3, 50))

    local EmptyMessage2 = TradePlayersScrollingFrame:FindFirstChild("EmptyMessage")

    if EmptyMessage2 then
        EmptyMessage2:Destroy()
    end

    if #entries34 == 0 then
        local emptyMessage2 = Instance.new("TextLabel")

        emptyMessage2.Name = "EmptyMessage"
        emptyMessage2.Size = UDim2.new(1, 0, 0, 40)
        emptyMessage2.Position = UDim2.new(0, 0, 0.5, -20)
        emptyMessage2.AnchorPoint = Vector2.new(0, 0.5)
        emptyMessage2.BackgroundTransparency = 1
        emptyMessage2.Text = "📦 No hay ofertas de trade"
        emptyMessage2.TextColor3 = Color3.fromRGB(230, 230, 235)
        emptyMessage2.TextSize = 13
        emptyMessage2.Font = Enum.Font.Gotham
        emptyMessage2.Parent = TradePlayersScrollingFrame
    end
end
openPvPFinder = function()
    if runtimeState.isItemSelectionOpen and runtimeState.parent13 then
        runtimeState.parent13:Destroy()
        runtimeState.parent13 = nil
        runtimeState.isItemSelectionOpen = false
    end

    if runtimeState.isMainMenuOpen then
        runtimeState.isMainMenuOpen = false
        runtimeState.parent16.Visible = false
    end

    if runtimeState.isTradeFinderOpen and runtimeState.parent12 then
        runtimeState.parent12:Destroy()
        runtimeState.parent12 = nil
        runtimeState.isTradeFinderOpen = false
    end

    if isNotesWindowVisible and notesGuiInstance then
        notesGuiInstance:Destroy()
        notesGuiInstance = nil
        isNotesWindowVisible = false
    end

    if runtimeState.isPvpFinderOpen and runtimeState.parent11 then
        runtimeState.parent11:Destroy()
        runtimeState.parent11 = nil
        runtimeState.isPvpFinderOpen = false

        return
    end

    runtimeState.isPvpFinderOpen = true
    runtimeState.parent11 = Instance.new("Frame")
    runtimeState.parent11.Size = UDim2.new(0, 280, 0, 320)
    runtimeState.parent11.Position = UDim2.new(0.5, -140, 0.5, -160)
    runtimeState.parent11.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    runtimeState.parent11.BackgroundTransparency = 0.15
    runtimeState.parent11.BorderSizePixel = 0
    runtimeState.parent11.ZIndex = 1000
    runtimeState.parent11.Parent = runtimeState.zlChat

    local uiCorner57 = Instance.new("UICorner")

    uiCorner57.CornerRadius = UDim.new(0, 10)
    uiCorner57.Parent = runtimeState.parent11

    local zlhubNETLabel = Instance.new("TextLabel")

    zlhubNETLabel.Size = UDim2.new(1, 0, 0, 35)
    zlhubNETLabel.Position = UDim2.new(0, 0, 0, 0)
    zlhubNETLabel.Text = "⚔️ pf"
    zlhubNETLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
    zlhubNETLabel.TextSize = 16
    zlhubNETLabel.Font = Enum.Font.GothamBold
    zlhubNETLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    zlhubNETLabel.BackgroundTransparency = 0.1
    zlhubNETLabel.BorderSizePixel = 0
    zlhubNETLabel.ZIndex = 1001
    zlhubNETLabel.Parent = runtimeState.parent11

    local uiCorner58 = Instance.new("UICorner")

    uiCorner58.CornerRadius = UDim.new(0, 10)
    uiCorner58.Parent = zlhubNETLabel
    createSideTab(runtimeState.parent11)
    createSideTabVIP(runtimeState.parent11)
    createSideTabChat(runtimeState.parent11)

    local parent93 = Instance.new("TextButton")

    parent93.Size = UDim2.new(0, 25, 0, 25)
    parent93.Position = UDim2.new(1, -30, 0, 5)
    parent93.Text = "X"
    parent93.TextColor3 = Color3.new(1, 1, 1)
    parent93.TextSize = 12
    parent93.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
    parent93.BorderSizePixel = 0
    parent93.ZIndex = 1002
    parent93.Parent = runtimeState.parent11

    local uiCorner59 = Instance.new("UICorner")

    uiCorner59.CornerRadius = UDim.new(0, 5)
    uiCorner59.Parent = parent93
    parent93.MouseButton1Click:Connect(function()
        if runtimeState.parent11 then
            runtimeState.parent11:Destroy()
            runtimeState.parent11 = nil
            runtimeState.isPvpFinderOpen = false
        end
    end)

    local parent94 = Instance.new("Frame")

    parent94.Size = UDim2.new(1, -10, 0, 30)
    parent94.Position = UDim2.new(0, 5, 0, 40)
    parent94.BackgroundTransparency = 1
    parent94.ZIndex = 1000
    parent94.Parent = runtimeState.parent11

    local adirButton = Instance.new("TextButton")

    adirButton.Size = UDim2.new(0.45, -5, 1, 0)
    adirButton.Position = UDim2.new(0, 0, 0, 0)
    adirButton.Text = "[ Add ]"
    adirButton.TextColor3 = Color3.fromRGB(100, 200, 100)
    adirButton.TextSize = 12
    adirButton.Font = Enum.Font.GothamBold
    adirButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    adirButton.BackgroundTransparency = 0.3
    adirButton.BorderSizePixel = 0
    adirButton.ZIndex = 1000
    adirButton.Parent = parent94

    local uiCorner60 = Instance.new("UICorner")

    uiCorner60.CornerRadius = UDim.new(0, 5)
    uiCorner60.Parent = adirButton

    local filtroButton = Instance.new("TextButton")

    filtroButton.Size = UDim2.new(0.45, -5, 1, 0)
    filtroButton.Position = UDim2.new(0.55, 0, 0, 0)
    filtroButton.Text = "[ Filter ]"
    filtroButton.TextColor3 = Color3.fromRGB(100, 150, 255)
    filtroButton.TextSize = 12
    filtroButton.Font = Enum.Font.GothamBold
    filtroButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    filtroButton.BackgroundTransparency = 0.3
    filtroButton.BorderSizePixel = 0
    filtroButton.ZIndex = 1000
    filtroButton.Parent = parent94

    local uiCorner61 = Instance.new("UICorner")

    uiCorner61.CornerRadius = UDim.new(0, 5)
    uiCorner61.Parent = filtroButton

    local function connectPvpButtonHoverEffects(button3)
        button3.MouseEnter:Connect(function()
            TweenService:Create(button3, TweenInfo.new(0.2), {
                BackgroundTransparency = 0.1,
            }):Play()
        end)
        button3.MouseLeave:Connect(function()
            TweenService:Create(button3, TweenInfo.new(0.2), {
                BackgroundTransparency = 0.3,
            }):Play()
        end)
    end

    connectPvpButtonHoverEffects(adirButton)
    connectPvpButtonHoverEffects(filtroButton)

    local matchmakingButton2 = Instance.new("TextButton")

    matchmakingButton2.Size = UDim2.new(0.9, 0, 0, 32)
    matchmakingButton2.Position = UDim2.new(0.05, 0, 1, -38)
    matchmakingButton2.Text = "🎮 AUTO PVP MATCHMAKING"
    matchmakingButton2.TextColor3 = Color3.fromRGB(100, 255, 100)
    matchmakingButton2.TextSize = 11
    matchmakingButton2.Font = Enum.Font.GothamBold
    matchmakingButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    matchmakingButton2.BackgroundTransparency = 0
    matchmakingButton2.BorderSizePixel = 0
    matchmakingButton2.ZIndex = 9999999
    matchmakingButton2.Parent = runtimeState.parent11

    local uiCorner62 = Instance.new("UICorner")

    uiCorner62.CornerRadius = UDim.new(0, 6)
    uiCorner62.Parent = matchmakingButton2
    runtimeState.matchmakingButton = matchmakingButton2
    matchmakingButton2.MouseButton1Click:Connect(function()
        if runtimeState.isMatchmakingActive then
            runtimeState.leaveMatchmaking()
        else
            showAnimalSelectionForMatchmaking()
        end
    end)
    matchmakingButton2.MouseEnter:Connect(function()
        TweenService:Create(matchmakingButton2, TweenInfo.new(0.2), {
            BackgroundTransparency = 0.1,
        }):Play()
    end)
    matchmakingButton2.MouseLeave:Connect(function()
        TweenService:Create(matchmakingButton2, TweenInfo.new(0.2), {
            BackgroundTransparency = 0.3,
        }):Play()
    end)
    runtimeState.updateMatchmakingButton()

    local playersScrollingFrame = Instance.new("ScrollingFrame")

    playersScrollingFrame.Name = "PlayersScrollingFrame"
    playersScrollingFrame.Size = UDim2.new(1, -10, 1, -80)
    playersScrollingFrame.Position = UDim2.new(0, 5, 0, 75)
    playersScrollingFrame.BackgroundTransparency = 1
    playersScrollingFrame.BorderSizePixel = 0
    playersScrollingFrame.ScrollBarThickness = 3
    playersScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    playersScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
    playersScrollingFrame.ZIndex = 1000
    playersScrollingFrame.Parent = runtimeState.parent11

    local mainLayout = Instance.new("UIListLayout")

    mainLayout.Name = "MainLayout"
    mainLayout.Padding = UDim.new(0, 8)
    mainLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    mainLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    mainLayout.SortOrder = Enum.SortOrder.LayoutOrder
    mainLayout.Parent = playersScrollingFrame

    local framePadding = Instance.new("UIPadding")

    framePadding.Name = "FramePadding"
    framePadding.PaddingTop = UDim.new(0, 5)
    framePadding.PaddingLeft = UDim.new(0, 2)
    framePadding.PaddingRight = UDim.new(0, 2)
    framePadding.Parent = playersScrollingFrame
    adirButton.MouseButton1Click:Connect(function()
        if runtimeState.parent11 then
            runtimeState.parent11:Destroy()
            runtimeState.parent11 = nil
            runtimeState.isPvpFinderOpen = false
        end

        runtimeState.showPlotInventoryWindow(false)
    end)
    filtroButton.MouseButton1Click:Connect(function()
        openFilterWindow()
    end)
    updatePlayersListIncremental()

    local isEnabled15 = false
    local Position4
    local Position24

    zlhubNETLabel.InputBegan:Connect(function(input4)
        if input4.UserInputType == Enum.UserInputType.MouseButton1 then
            isEnabled15 = true
            Position4 = input4.Position
            Position24 = runtimeState.parent11.Position

            local signalConnection7 = UserInputService.InputChanged:Connect(function(input25)
                if isEnabled15 and input25.UserInputType == Enum.UserInputType.MouseMovement then
                    local offset7 = input25.Position - Position4

                    runtimeState.parent11.Position = UDim2.new(
                        Position24.X.Scale,
                        Position24.X.Offset + offset7.X,
                        Position24.Y.Scale,
                        Position24.Y.Offset + offset7.Y
                    )
                end
            end)
            local signalConnection8

            signalConnection8 = UserInputService.InputEnded:Connect(function(input26)
                if input26.UserInputType == Enum.UserInputType.MouseButton1 then
                    isEnabled15 = false
                    signalConnection7:Disconnect()
                    signalConnection8:Disconnect()
                end
            end)
        end
    end)

    local signalConnection9

    signalConnection9 = RunService.Heartbeat:Connect(function()
        if not runtimeState.parent11 or not runtimeState.parent11.Parent then
            if signalConnection9 then
                signalConnection9:Disconnect()
            end

            return
        end

        if
            (not runtimeState.isWebSocketSupported or #runtimeState.pvpListings == 0)
            and tick() % 10 < 0.1
        then
            updatePlayersListIncremental()
        end
    end)
    runtimeState.parent11.Destroying:Connect(function()
        runtimeState.isPvpFinderOpen = false
        runtimeState.parent11 = nil

        if signalConnection9 then
            signalConnection9:Disconnect()
        end
    end)
end
openTradeFinder = function()
    if runtimeState.isItemSelectionOpen and runtimeState.parent13 then
        runtimeState.parent13:Destroy()
        runtimeState.parent13 = nil
        runtimeState.isItemSelectionOpen = false
    end

    if runtimeState.isMainMenuOpen then
        runtimeState.isMainMenuOpen = false
        runtimeState.parent16.Visible = false
    end

    if isNotesWindowVisible and notesGuiInstance then
        notesGuiInstance:Destroy()
        notesGuiInstance = nil
        isNotesWindowVisible = false
    end

    if runtimeState.isPvpFinderOpen and runtimeState.parent11 then
        runtimeState.parent11:Destroy()
        runtimeState.parent11 = nil
        runtimeState.isPvpFinderOpen = false
    end

    if runtimeState.isTradeFinderOpen and runtimeState.parent12 then
        runtimeState.parent12:Destroy()
        runtimeState.parent12 = nil
        runtimeState.isTradeFinderOpen = false

        return
    end

    runtimeState.isTradeFinderOpen = true
    runtimeState.parent12 = Instance.new("Frame")
    runtimeState.parent12.Size = UDim2.new(0, 280, 0, 320)
    runtimeState.parent12.Position = UDim2.new(0.5, -140, 0.5, -160)
    runtimeState.parent12.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    runtimeState.parent12.BackgroundTransparency = 0.15
    runtimeState.parent12.BorderSizePixel = 0
    runtimeState.parent12.ZIndex = 1000
    runtimeState.parent12.Parent = runtimeState.zlChat

    local uiCorner63 = Instance.new("UICorner")

    uiCorner63.CornerRadius = UDim.new(0, 10)
    uiCorner63.Parent = runtimeState.parent12

    local zlhubNETLabel2 = Instance.new("TextLabel")

    zlhubNETLabel2.Size = UDim2.new(1, 0, 0, 35)
    zlhubNETLabel2.Position = UDim2.new(0, 0, 0, 0)
    zlhubNETLabel2.Text = "📦 tf"
    zlhubNETLabel2.TextColor3 = Color3.fromRGB(100, 200, 255)
    zlhubNETLabel2.TextSize = 16
    zlhubNETLabel2.Font = Enum.Font.GothamBold
    zlhubNETLabel2.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    zlhubNETLabel2.BackgroundTransparency = 0.1
    zlhubNETLabel2.BorderSizePixel = 0
    zlhubNETLabel2.ZIndex = 1001
    zlhubNETLabel2.Parent = runtimeState.parent12

    local uiCorner64 = Instance.new("UICorner")

    uiCorner64.CornerRadius = UDim.new(0, 10)
    uiCorner64.Parent = zlhubNETLabel2
    createSideTab(runtimeState.parent12)
    createSideTabVIP(runtimeState.parent12)
    createSideTabChat(runtimeState.parent12)

    local parent95 = Instance.new("TextButton")

    parent95.Size = UDim2.new(0, 25, 0, 25)
    parent95.Position = UDim2.new(1, -30, 0, 5)
    parent95.Text = "X"
    parent95.TextColor3 = Color3.new(1, 1, 1)
    parent95.TextSize = 12
    parent95.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
    parent95.BorderSizePixel = 0
    parent95.ZIndex = 1002
    parent95.Parent = runtimeState.parent12

    local uiCorner65 = Instance.new("UICorner")

    uiCorner65.CornerRadius = UDim.new(0, 5)
    uiCorner65.Parent = parent95
    parent95.MouseButton1Click:Connect(function()
        if runtimeState.parent12 then
            runtimeState.parent12:Destroy()
            runtimeState.parent12 = nil
            runtimeState.isTradeFinderOpen = false
        end
    end)

    local parent96 = Instance.new("Frame")

    parent96.Size = UDim2.new(1, -10, 0, 30)
    parent96.Position = UDim2.new(0, 5, 0, 40)
    parent96.BackgroundTransparency = 1
    parent96.ZIndex = 1000
    parent96.Parent = runtimeState.parent12

    local ofrecerButton = Instance.new("TextButton")

    ofrecerButton.Size = UDim2.new(0.45, -5, 1, 0)
    ofrecerButton.Position = UDim2.new(0, 0, 0, 0)
    ofrecerButton.Text = "[ Offer ]"
    ofrecerButton.TextColor3 = Color3.fromRGB(100, 200, 255)
    ofrecerButton.TextSize = 12
    ofrecerButton.Font = Enum.Font.GothamBold
    ofrecerButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    ofrecerButton.BackgroundTransparency = 0.3
    ofrecerButton.BorderSizePixel = 0
    ofrecerButton.ZIndex = 1000
    ofrecerButton.Parent = parent96

    local uiCorner66 = Instance.new("UICorner")

    uiCorner66.CornerRadius = UDim.new(0, 5)
    uiCorner66.Parent = ofrecerButton

    local filtroButton2 = Instance.new("TextButton")

    filtroButton2.Size = UDim2.new(0.45, -5, 1, 0)
    filtroButton2.Position = UDim2.new(0.55, 0, 0, 0)
    filtroButton2.Text = "[ Filter ]"
    filtroButton2.TextColor3 = Color3.fromRGB(100, 150, 255)
    filtroButton2.TextSize = 12
    filtroButton2.Font = Enum.Font.GothamBold
    filtroButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    filtroButton2.BackgroundTransparency = 0.3
    filtroButton2.BorderSizePixel = 0
    filtroButton2.ZIndex = 1000
    filtroButton2.Parent = parent96

    local uiCorner67 = Instance.new("UICorner")

    uiCorner67.CornerRadius = UDim.new(0, 5)
    uiCorner67.Parent = filtroButton2

    local function connectTradeButtonHoverEffects(button4)
        button4.MouseEnter:Connect(function()
            TweenService:Create(button4, TweenInfo.new(0.2), {
                BackgroundTransparency = 0.1,
            }):Play()
        end)
        button4.MouseLeave:Connect(function()
            TweenService:Create(button4, TweenInfo.new(0.2), {
                BackgroundTransparency = 0.3,
            }):Play()
        end)
    end

    connectTradeButtonHoverEffects(ofrecerButton)
    connectTradeButtonHoverEffects(filtroButton2)

    local tradePlayersScrollingFrame = Instance.new("ScrollingFrame")

    tradePlayersScrollingFrame.Name = "TradePlayersScrollingFrame"
    tradePlayersScrollingFrame.Size = UDim2.new(1, -10, 1, -80)
    tradePlayersScrollingFrame.Position = UDim2.new(0, 5, 0, 75)
    tradePlayersScrollingFrame.BackgroundTransparency = 1
    tradePlayersScrollingFrame.BorderSizePixel = 0
    tradePlayersScrollingFrame.ScrollBarThickness = 3
    tradePlayersScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    tradePlayersScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
    tradePlayersScrollingFrame.ZIndex = 1000
    tradePlayersScrollingFrame.Parent = runtimeState.parent12

    local mainLayout2 = Instance.new("UIListLayout")

    mainLayout2.Name = "MainLayout"
    mainLayout2.Padding = UDim.new(0, 8)
    mainLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
    mainLayout2.VerticalAlignment = Enum.VerticalAlignment.Top
    mainLayout2.SortOrder = Enum.SortOrder.LayoutOrder
    mainLayout2.Parent = tradePlayersScrollingFrame

    local framePadding2 = Instance.new("UIPadding")

    framePadding2.Name = "FramePadding"
    framePadding2.PaddingTop = UDim.new(0, 5)
    framePadding2.PaddingLeft = UDim.new(0, 2)
    framePadding2.PaddingRight = UDim.new(0, 2)
    framePadding2.Parent = tradePlayersScrollingFrame
    ofrecerButton.MouseButton1Click:Connect(function()
        if runtimeState.parent12 then
            runtimeState.parent12:Destroy()
            runtimeState.parent12 = nil
            runtimeState.isTradeFinderOpen = false
        end

        runtimeState.showPlotInventoryWindow(true)
    end)
    filtroButton2.MouseButton1Click:Connect(function()
        openFilterWindow()
    end)
    updateTradePlayersListIncremental()

    local isEnabled16 = false
    local Position5
    local Position25

    zlhubNETLabel2.InputBegan:Connect(function(input5)
        if input5.UserInputType == Enum.UserInputType.MouseButton1 then
            isEnabled16 = true
            Position5 = input5.Position
            Position25 = runtimeState.parent12.Position

            local signalConnection10 = UserInputService.InputChanged:Connect(function(input27)
                if isEnabled16 and input27.UserInputType == Enum.UserInputType.MouseMovement then
                    local offset8 = input27.Position - Position5

                    runtimeState.parent12.Position = UDim2.new(
                        Position25.X.Scale,
                        Position25.X.Offset + offset8.X,
                        Position25.Y.Scale,
                        Position25.Y.Offset + offset8.Y
                    )
                end
            end)
            local signalConnection11

            signalConnection11 = UserInputService.InputEnded:Connect(function(input28)
                if input28.UserInputType == Enum.UserInputType.MouseButton1 then
                    isEnabled16 = false
                    signalConnection10:Disconnect()
                    signalConnection11:Disconnect()
                end
            end)
        end
    end)

    local signalConnection12

    signalConnection12 = RunService.Heartbeat:Connect(function()
        if not runtimeState.parent12 or not runtimeState.parent12.Parent then
            if signalConnection12 then
                signalConnection12:Disconnect()
            end

            return
        end

        if
            (not runtimeState.isWebSocketSupported or #runtimeState.tradeListings == 0)
            and tick() % 10 < 0.1
        then
            updateTradePlayersListIncremental()
        end
    end)
    runtimeState.parent12.Destroying:Connect(function()
        runtimeState.isTradeFinderOpen = false
        runtimeState.parent12 = nil

        if signalConnection12 then
            signalConnection12:Disconnect()
        end
    end)
end

runtimeState.pvPFinderButton.MouseButton1Click:Connect(openPvPFinder)
runtimeState.tradeFinderButton.MouseButton1Click:Connect(openTradeFinder)
runtimeState.sendButton.MouseButton1Click:Connect(function()
    sendMessage(runtimeState.textBox.Text)
end)
runtimeState.textBox.FocusLost:Connect(function(enterPressed2)
    if enterPressed2 then
        sendMessage(runtimeState.textBox.Text)
    end
end)

task.spawn(function()
    while true do
        if runtimeState.isMainMenuOpen then
            fetchMessages()
            task.wait(0.8)
        else
            task.wait(5)
        end
    end
end)

UserInputService.InputBegan:Connect(function(input6, gameProcessed)
    if gameProcessed then
        return
    end

    if input6.KeyCode == Enum.KeyCode.F8 then
        toggleChat()
    elseif input6.KeyCode == Enum.KeyCode.F9 then
        openPvPFinder()
    elseif input6.KeyCode == Enum.KeyCode.F10 then
        openTradeFinder()
    elseif input6.KeyCode == Enum.KeyCode.Slash and runtimeState.isMainMenuOpen then
        input6:CaptureFocus()
    end
end)

filterData = {
    whitelist = {},
    enabled = false,
    searchText = "",
}

runtimeState.saveFilterWhitelist = function()
    local _70 = pcall(function()
        if not writefile then
            return
        end

        local json13 = HttpService:JSONEncode(filterData.whitelist)

        writefile("ZLChat_Filter_Whitelist.txt", json13)
    end)
end
runtimeState.loadFilterWhitelist = function()
    local ok25 = pcall(function()
        if not readfile then
            return
        end

        if isfile("ZLChat_Filter_Whitelist.txt") then
            local txt = readfile("ZLChat_Filter_Whitelist.txt")
            local data9 = HttpService:JSONDecode(txt)

            if type(data9) == "table" then
                filterData.whitelist = data9
            end
        end
    end)

    if not ok25 then
        filterData.whitelist = {}
    end
end

runtimeState.loadFilterWhitelist()
isAnimalInWhitelist = function(animalName6)
    if not filterData.enabled then
        return true
    end

    if #filterData.whitelist == 0 then
        return true
    end

    local text13 = string.lower(animalName6 or "")

    for _71, value38 in ipairs(filterData.whitelist) do
        local text14 = string.lower(value38)

        if text13 == text14 or string.find(text13, text14) or string.find(text14, text13) then
            return true
        end
    end

    return false
end

runtimeState.findAnimalSearchMatches = function(query)
    if query then
        if not (#query < 3) then
            local text15 = string.lower(query)
            local entries35 = {}
            local allAnimalNames = getAllAnimalNames()

            if #allAnimalNames == 0 then
                print("⚠️ No se encontraron nombres en Brainrot...")

                if runtimeState.BrainrotSizes then
                    runtimeState.BrainrotSizes:IsA("Folder")
                end

                return entries35
            end

            for _72, name4 in ipairs(allAnimalNames) do
                local text16 = string.lower(name4)

                if string.find(text16, text15, 1, true) then
                    local model = runtimeState.BrainrotAssets.getModel(name4)

                    if model then
                        table.insert(entries35, {
                            name = name4,
                            model = model,
                            matchScore = #text15 / #text16,
                        })
                    end
                end
            end

            local function compareAnimalSearchMatches(firstMatch, secondMatch)
                return firstMatch.matchScore > secondMatch.matchScore
            end

            table.sort(entries35, compareAnimalSearchMatches)

            return entries35
        end
    end

    return {}
end

openFilterWindow = function()
    if runtimeState.isMainMenuOpen then
        runtimeState.isMainMenuOpen = false
        runtimeState.parent16.Visible = false
    end

    if runtimeState.isPvpFinderOpen and runtimeState.parent11 then
        runtimeState.parent11:Destroy()
        runtimeState.parent11 = nil
        runtimeState.isPvpFinderOpen = false
    end

    if runtimeState.isTradeFinderOpen and runtimeState.parent12 then
        runtimeState.parent12:Destroy()
        runtimeState.parent12 = nil
        runtimeState.isTradeFinderOpen = false
    end

    if runtimeState.isItemSelectionOpen and runtimeState.parent13 then
        runtimeState.parent13:Destroy()
        runtimeState.parent13 = nil
        runtimeState.isItemSelectionOpen = false

        return
    end

    runtimeState.isItemSelectionOpen = true
    runtimeState.parent13 = Instance.new("Frame")
    runtimeState.parent13.Size = UDim2.new(0, 280, 0, 320)
    runtimeState.parent13.Position = UDim2.new(0.5, -140, 0.5, -160)
    runtimeState.parent13.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    runtimeState.parent13.BackgroundTransparency = 0.15
    runtimeState.parent13.BorderSizePixel = 0
    runtimeState.parent13.ZIndex = 100
    runtimeState.parent13.Parent = runtimeState.zlChat

    local uiCorner68 = Instance.new("UICorner")

    uiCorner68.CornerRadius = UDim.new(0, 10)
    uiCorner68.Parent = runtimeState.parent13

    local whitelistManagerLabel = Instance.new("TextLabel")

    whitelistManagerLabel.Size = UDim2.new(1, 0, 0, 35)
    whitelistManagerLabel.Position = UDim2.new(0, 0, 0, 0)
    whitelistManagerLabel.Text = "🐾 Whitelist Manager"
    whitelistManagerLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
    whitelistManagerLabel.TextSize = 16
    whitelistManagerLabel.Font = Enum.Font.GothamBold
    whitelistManagerLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    whitelistManagerLabel.BackgroundTransparency = 0.1
    whitelistManagerLabel.BorderSizePixel = 0
    whitelistManagerLabel.ZIndex = 1001
    whitelistManagerLabel.Parent = runtimeState.parent13

    local uiCorner69 = Instance.new("UICorner")

    uiCorner69.CornerRadius = UDim.new(0, 10)
    uiCorner69.Parent = whitelistManagerLabel

    local parent97 = Instance.new("TextButton")

    parent97.Size = UDim2.new(0, 25, 0, 25)
    parent97.Position = UDim2.new(1, -30, 0, 5)
    parent97.Text = "X"
    parent97.TextColor3 = Color3.new(1, 1, 1)
    parent97.TextSize = 12
    parent97.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
    parent97.BorderSizePixel = 0
    parent97.ZIndex = 1002
    parent97.Parent = runtimeState.parent13

    local uiCorner70 = Instance.new("UICorner")

    uiCorner70.CornerRadius = UDim.new(0, 5)
    uiCorner70.Parent = parent97
    parent97.MouseButton1Click:Connect(function()
        if runtimeState.parent13 then
            runtimeState.parent13:Destroy()
            runtimeState.parent13 = nil
            runtimeState.isItemSelectionOpen = false
        end
    end)

    local parent98 = Instance.new("Frame")

    parent98.Size = UDim2.new(1, -10, 0, 30)
    parent98.Position = UDim2.new(0, 5, 0, 40)
    parent98.BackgroundTransparency = 1
    parent98.ZIndex = 5000
    parent98.Parent = runtimeState.parent13

    local parent99 = Instance.new("TextButton")

    parent99.Size = UDim2.new(0.45, -5, 1, 0)
    parent99.Position = UDim2.new(0, 0, 0, 0)
    parent99.Text = filterData.enabled and "✓ Filter ON" or "✗ Filter OFF"
    parent99.TextColor3 = filterData.enabled and Color3.fromRGB(40, 167, 69)
        or Color3.fromRGB(220, 53, 69)
    parent99.TextSize = 11
    parent99.Font = Enum.Font.GothamBold
    parent99.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    parent99.BackgroundTransparency = 0.3
    parent99.BorderSizePixel = 0
    parent99.ZIndex = 1000
    parent99.Parent = parent98

    local uiCorner71 = Instance.new("UICorner")

    uiCorner71.CornerRadius = UDim.new(0, 5)
    uiCorner71.Parent = parent99

    local limpiarButton2 = Instance.new("TextButton")

    limpiarButton2.Size = UDim2.new(0.45, -5, 1, 0)
    limpiarButton2.Position = UDim2.new(0.55, 0, 0, 0)
    limpiarButton2.Text = "[ Limpiar ]"
    limpiarButton2.TextColor3 = Color3.fromRGB(255, 100, 100)
    limpiarButton2.TextSize = 11
    limpiarButton2.Font = Enum.Font.GothamBold
    limpiarButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    limpiarButton2.BackgroundTransparency = 0.3
    limpiarButton2.BorderSizePixel = 0
    limpiarButton2.ZIndex = 1000
    limpiarButton2.Parent = parent98

    local uiCorner72 = Instance.new("UICorner")

    uiCorner72.CornerRadius = UDim.new(0, 5)
    uiCorner72.Parent = limpiarButton2

    local function connectFilterButtonHoverEffects(button5)
        button5.MouseEnter:Connect(function()
            TweenService:Create(button5, TweenInfo.new(0.2), {
                BackgroundTransparency = 0.1,
            }):Play()
        end)
        button5.MouseLeave:Connect(function()
            TweenService:Create(button5, TweenInfo.new(0.2), {
                BackgroundTransparency = 0.3,
            }):Play()
        end)
    end

    connectFilterButtonHoverEffects(parent99)
    connectFilterButtonHoverEffects(limpiarButton2)

    local parent100 = Instance.new("TextBox")

    parent100.Size = UDim2.new(1, -10, 0, 35)
    parent100.Position = UDim2.new(0, 5, 0, 75)
    parent100.PlaceholderText = "🔍 Search animal (min 3 letters)..."
    parent100.Text = ""
    parent100.TextSize = 12
    parent100.TextColor3 = Color3.new(1, 1, 1)
    parent100.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    parent100.BackgroundTransparency = 0.3
    parent100.BorderSizePixel = 0
    parent100.ClearTextOnFocus = false
    parent100.ZIndex = 1000
    parent100.Parent = runtimeState.parent13

    local uiCorner73 = Instance.new("UICorner")

    uiCorner73.CornerRadius = UDim.new(0, 6)
    uiCorner73.Parent = parent100

    local resultsScrollingFrame = Instance.new("ScrollingFrame")

    resultsScrollingFrame.Name = "ResultsScrollingFrame"
    resultsScrollingFrame.Size = UDim2.new(1, -10, 1, -130)
    resultsScrollingFrame.Position = UDim2.new(0, 5, 0, 115)
    resultsScrollingFrame.BackgroundTransparency = 1
    resultsScrollingFrame.BorderSizePixel = 0
    resultsScrollingFrame.ScrollBarThickness = 3
    resultsScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    resultsScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
    resultsScrollingFrame.ZIndex = 10
    resultsScrollingFrame.Parent = runtimeState.parent13

    local uiListLayout16 = Instance.new("UIListLayout")

    uiListLayout16.Padding = UDim.new(0, 6)
    uiListLayout16.HorizontalAlignment = Enum.HorizontalAlignment.Center
    uiListLayout16.VerticalAlignment = Enum.VerticalAlignment.Top
    uiListLayout16.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout16.Parent = resultsScrollingFrame

    local uiPadding11 = Instance.new("UIPadding")

    uiPadding11.PaddingTop = UDim.new(0, 5)
    uiPadding11.PaddingLeft = UDim.new(0, 2)
    uiPadding11.PaddingRight = UDim.new(0, 2)
    uiPadding11.Parent = resultsScrollingFrame

    local function clearAnimalSearchResults()
        for _73, child24 in ipairs(resultsScrollingFrame:GetChildren()) do
            if
                child24:IsA("Frame")
                and child24.Name ~= "MainLayout"
                and child24.Name ~= "FramePadding"
            then
                child24:Destroy()
            end
        end
    end
    local function createFrame7(animal32, layoutOrder4, onSelected4)
        local parent101 = Instance.new("Frame")

        parent101.Name = "AnimalCard_" .. animal32.name
        parent101.Size = UDim2.new(1, 0, 0, 75)
        parent101.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        parent101.BackgroundTransparency = 0.2
        parent101.BorderSizePixel = 0
        parent101.LayoutOrder = onSelected4
        parent101.ZIndex = 2000
        parent101.Parent = resultsScrollingFrame

        local uiCorner74 = Instance.new("UICorner")

        uiCorner74.CornerRadius = UDim.new(0, 8)
        uiCorner74.Parent = parent101

        local infoContainer2 = Instance.new("Frame")

        infoContainer2.Name = "InfoContainer"
        infoContainer2.Size = UDim2.new(1, -10, 1, -10)
        infoContainer2.Position = UDim2.new(0, 5, 0, 5)
        infoContainer2.BackgroundTransparency = 1
        infoContainer2.ZIndex = 5600
        infoContainer2.Parent = parent101

        local uiListLayout17 = Instance.new("UIListLayout")

        uiListLayout17.FillDirection = Enum.FillDirection.Horizontal
        uiListLayout17.HorizontalAlignment = Enum.HorizontalAlignment.Left
        uiListLayout17.VerticalAlignment = Enum.VerticalAlignment.Center
        uiListLayout17.Padding = UDim.new(0, 10)
        uiListLayout17.SortOrder = Enum.SortOrder.LayoutOrder
        uiListLayout17.Parent = infoContainer2

        local parent102 = Instance.new("Frame")

        parent102.Size = UDim2.new(0, 60, 1, 0)
        parent102.BackgroundTransparency = 1
        parent102.LayoutOrder = 1
        parent102.ZIndex = 5600
        parent102.Parent = infoContainer2

        local parent103 = Instance.new("ViewportFrame")

        parent103.Size = UDim2.new(1, 0, 1, 0)
        parent103.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        parent103.BorderSizePixel = 1
        parent103.BorderColor3 = Color3.fromRGB(60, 60, 60)
        parent103.ZIndex = 5700
        parent103.Parent = parent102

        local uiCorner75 = Instance.new("UICorner")

        uiCorner75.CornerRadius = UDim.new(0, 6)
        uiCorner75.Parent = parent103

        local currentCamera6 = Instance.new("Camera")

        currentCamera6.FieldOfView = 45
        parent103.CurrentCamera = currentCamera6
        currentCamera6.Parent = parent103

        local parent104 = Instance.new("WorldModel")

        parent104.Parent = parent103
        task.spawn(function()
            if animal32.model then
                local clone8 = animal32.model:Clone()

                clone8.Parent = parent104

                if not clone8.PrimaryPart then
                    local RootPart4 = clone8:FindFirstChild("RootPart", true)

                    if RootPart4 and RootPart4:IsA("BasePart") then
                        clone8.PrimaryPart = RootPart4
                    end
                end

                if clone8.PrimaryPart then
                    clone8:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(160), 0))

                    local _74, result122 = clone8:GetBoundingBox()

                    currentCamera6.CFrame = CFrame.new(
                        Vector3.new(
                            0,
                            result122.Y / 2,
                            math.max(result122.X, result122.Y, result122.Z) * 1.6
                        ),
                        Vector3.new(0, result122.Y / 2, 0)
                    )
                end
            end
        end)

        local textInfoContainer2 = Instance.new("Frame")

        textInfoContainer2.Name = "TextInfoContainer"
        textInfoContainer2.Size = UDim2.new(0.5, 0, 1, 0)
        textInfoContainer2.BackgroundTransparency = 1
        textInfoContainer2.LayoutOrder = 2
        textInfoContainer2.ZIndex = 5600
        textInfoContainer2.Parent = infoContainer2

        local uiListLayout18 = Instance.new("UIListLayout")

        uiListLayout18.Padding = UDim.new(0, 4)
        uiListLayout18.HorizontalAlignment = Enum.HorizontalAlignment.Left
        uiListLayout18.VerticalAlignment = Enum.VerticalAlignment.Center
        uiListLayout18.SortOrder = Enum.SortOrder.LayoutOrder
        uiListLayout18.Parent = textInfoContainer2

        local nameLabel2 = Instance.new("TextLabel")

        nameLabel2.Name = "NameLabel"
        nameLabel2.Size = UDim2.new(1, 0, 0, 25)
        nameLabel2.BackgroundTransparency = 1
        nameLabel2.Text = animal32.name
        nameLabel2.TextColor3 = layoutOrder4 and Color3.fromRGB(40, 200, 255)
            or Color3.fromRGB(255, 215, 0)
        nameLabel2.TextSize = 12
        nameLabel2.Font = Enum.Font.GothamBold
        nameLabel2.TextXAlignment = Enum.TextXAlignment.Left
        nameLabel2.TextTruncate = Enum.TextTruncate.AtEnd
        nameLabel2.LayoutOrder = 1
        nameLabel2.ZIndex = 2000
        nameLabel2.Parent = textInfoContainer2

        local statusLabel = Instance.new("TextLabel")

        statusLabel.Name = "StatusLabel"
        statusLabel.Size = UDim2.new(1, 0, 0, 18)
        statusLabel.BackgroundTransparency = 1
        statusLabel.Text = layoutOrder4 and "✅ In Whitelist" or "❌ Not in Whitelist"
        statusLabel.TextColor3 = layoutOrder4 and Color3.fromRGB(40, 167, 69)
            or Color3.fromRGB(150, 150, 150)
        statusLabel.TextSize = 10
        statusLabel.Font = Enum.Font.Gotham
        statusLabel.TextXAlignment = Enum.TextXAlignment.Left
        statusLabel.LayoutOrder = 2
        statusLabel.ZIndex = 5600
        statusLabel.Parent = textInfoContainer2

        local parent105 = Instance.new("Frame")

        parent105.Size = UDim2.new(0, 65, 1, 0)
        parent105.BackgroundTransparency = 1
        parent105.LayoutOrder = 3
        parent105.ZIndex = 5600
        parent105.Parent = infoContainer2

        local parent106 = Instance.new("TextButton")

        parent106.Size = UDim2.new(1, 0, 0.5, 0)
        parent106.Position = UDim2.new(0, 0, 0.25, 0)
        parent106.Text = layoutOrder4 and "Remove" or "Add"
        parent106.TextColor3 = Color3.new(1, 1, 1)
        parent106.TextSize = 11
        parent106.Font = Enum.Font.GothamBold
        parent106.BackgroundColor3 = layoutOrder4 and Color3.fromRGB(220, 53, 69)
            or Color3.fromRGB(40, 167, 69)
        parent106.BorderSizePixel = 0
        parent106.ZIndex = 5700
        parent106.Parent = parent105

        local uiCorner76 = Instance.new("UICorner")

        uiCorner76.CornerRadius = UDim.new(0, 6)
        uiCorner76.Parent = parent106
        parent106.MouseEnter:Connect(function()
            local tweenService2 = TweenService
            local Create2 = TweenService.Create
            local parent1062 = parent106

            Create2(tweenService2, parent1062, TweenInfo.new(0.2), {
                BackgroundColor3 = layoutOrder4 and Color3.fromRGB(240, 70, 85)
                    or Color3.fromRGB(50, 200, 80),
            }):Play()
        end)
        parent106.MouseLeave:Connect(function()
            TweenService
                :Create(parent106, TweenInfo.new(0.2), {
                    BackgroundColor3 = layoutOrder4 and Color3.fromRGB(220, 53, 69)
                        or Color3.fromRGB(40, 167, 69),
                })
                :Play()
        end)
        parent106.MouseButton1Click:Connect(function()
            if layoutOrder4 then
                local whitelist = {}

                for _75, value39 in ipairs(filterData.whitelist) do
                    if string.lower(value39) ~= string.lower(animal32.name) then
                        table.insert(whitelist, value39)
                    end
                end

                filterData.whitelist = whitelist
                runtimeState.saveFilterWhitelist()
                showNotification(
                    "🗑️ Removed",
                    string.format("%s removed from whitelist", animal32.name),
                    2
                )
                displaySearchResults(parent100.Text)
            else
                table.insert(filterData.whitelist, animal32.name)
                runtimeState.saveFilterWhitelist()
                showNotification(
                    "➕ Added",
                    string.format("%s added to whitelist", animal32.name),
                    2
                )
                displaySearchResults(parent100.Text)
            end

            if parent99 then
                parent99.Text = filterData.enabled and "✓ Filter ON" or "✗ Filter OFF"
            end
        end)

        return parent101
    end

    getAllAnimalNames = function()
        local entries36 = {}

        if not runtimeState.BrainrotSizes then
            warn("⚠️ BrainrotSizes no encontrado")

            return entries36
        end

        for _76, child25 in ipairs(runtimeState.BrainrotSizes:GetChildren()) do
            table.insert(entries36, child25.Name)
        end

        return entries36
    end

    displaySearchResults = function(query2)
        local result123 = string.gsub(query2, "^%s*(.-)%s*$", "%1")

        clearAnimalSearchResults()

        local EmptyMessage3 = resultsScrollingFrame:FindFirstChild("EmptyMessage")

        if EmptyMessage3 then
            EmptyMessage3:Destroy()
        end

        if #result123 < 3 then
            if #filterData.whitelist ~= 0 then
                local entries37 = {}

                for _77, name5 in ipairs(filterData.whitelist) do
                    local model2 = runtimeState.BrainrotAssets.getModel(name5)

                    if model2 then
                        table.insert(entries37, {
                            name = name5,
                            model = model2,
                        })
                    end
                end

                table.sort(entries37, function(value67, value68)
                    return string.lower(value67.name) < string.lower(value68.name)
                end)

                local whitelistTitle = Instance.new("Frame")

                whitelistTitle.Name = "WhitelistTitle"
                whitelistTitle.Size = UDim2.new(1, 0, 0, 30)
                whitelistTitle.BackgroundTransparency = 1
                whitelistTitle.LayoutOrder = 1
                whitelistTitle.Parent = resultsScrollingFrame

                local counter12 = 2
                local combinedValue4 = 30
                local textLabel19 = Instance.new("TextLabel")

                textLabel19.Size = UDim2.new(1, 0, 1, 0)
                textLabel19.BackgroundTransparency = 1
                textLabel19.Text = "📋 MY WHITELIST (" .. #entries37 .. " animals)"
                textLabel19.TextColor3 = Color3.fromRGB(100, 200, 255)
                textLabel19.TextSize = 12
                textLabel19.Font = Enum.Font.GothamBold
                textLabel19.TextXAlignment = Enum.TextXAlignment.Center
                textLabel19.Parent = whitelistTitle

                local frame4 = Instance.new("Frame")

                frame4.Size = UDim2.new(1, -20, 0, 1)
                frame4.Position = UDim2.new(0, 10, 1, -5)
                frame4.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
                frame4.BorderSizePixel = 0
                frame4.Parent = whitelistTitle

                for _78, value40 in ipairs(entries37) do
                    createFrame7(value40, true, counter12)
                    counter12 += 1
                    combinedValue4 = combinedValue4 + 75 + 6
                end

                resultsScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, combinedValue4 + 10)

                return
            end

            local emptyMessage3 = Instance.new("TextLabel")

            emptyMessage3.Name = "EmptyMessage"
            emptyMessage3.Size = UDim2.new(1, 0, 0, 40)
            emptyMessage3.Position = UDim2.new(0, 0, 0.5, -20)
            emptyMessage3.AnchorPoint = Vector2.new(0, 0.5)
            emptyMessage3.BackgroundTransparency = 1
            emptyMessage3.Text =
                "📋 No animals in whitelist yet.\n🔍 Type at least 3 letters to search..."
            emptyMessage3.TextColor3 = Color3.fromRGB(150, 150, 150)
            emptyMessage3.TextSize = 11
            emptyMessage3.Font = Enum.Font.Gotham
            emptyMessage3.TextWrapped = true
            emptyMessage3.ZIndex = 5000
            emptyMessage3.Parent = resultsScrollingFrame
            resultsScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 60)

            return
        end

        local animalSearchMatches = runtimeState.findAnimalSearchMatches(result123)

        if #animalSearchMatches == 0 then
            local emptyMessage4 = Instance.new("TextLabel")

            emptyMessage4.Name = "EmptyMessage"
            emptyMessage4.Size = UDim2.new(1, 0, 0, 40)
            emptyMessage4.Position = UDim2.new(0, 0, 0.5, -20)
            emptyMessage4.AnchorPoint = Vector2.new(0, 0.5)
            emptyMessage4.BackgroundTransparency = 1
            emptyMessage4.Text = "❌ No animals found for: " .. result123
            emptyMessage4.TextColor3 = Color3.fromRGB(255, 100, 100)
            emptyMessage4.TextSize = 12
            emptyMessage4.Font = Enum.Font.Gotham
            emptyMessage4.TextWrapped = true
            emptyMessage4.ZIndex = 5000
            emptyMessage4.Parent = resultsScrollingFrame
            resultsScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 50)

            return
        end

        local entries38 = {}
        local entries39 = {}

        for _79, value41 in ipairs(animalSearchMatches) do
            local isEnabled17 = false

            for _80, value42 in ipairs(filterData.whitelist) do
                if string.lower(value42) == string.lower(value41.name) then
                    isEnabled17 = true

                    break
                end
            end

            if isEnabled17 then
                table.insert(entries38, value41)
            else
                table.insert(entries39, value41)
            end
        end

        table.sort(entries38, function(value69, value70)
            return string.lower(value69.name) < string.lower(value70.name)
        end)
        table.sort(entries39, function(value71, value72)
            return string.lower(value71.name) < string.lower(value72.name)
        end)

        local combinedValue5 = 0
        local layoutOrder = 1

        local function createFrame24(title2, layoutOrder5)
            local parent107 = Instance.new("Frame")

            parent107.Name = "Separator_" .. title2
            parent107.Size = UDim2.new(1, 0, 0, 25)
            parent107.BackgroundTransparency = 1
            parent107.LayoutOrder = layoutOrder5
            parent107.Parent = resultsScrollingFrame

            local frame5 = Instance.new("Frame")

            frame5.Size = UDim2.new(0.9, 0, 0, 1)
            frame5.Position = UDim2.new(0.05, 0, 0.5, 0)
            frame5.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
            frame5.BorderSizePixel = 0
            frame5.Parent = parent107

            local textLabel20 = Instance.new("TextLabel")

            textLabel20.Size = UDim2.new(0, 0, 1, 0)
            textLabel20.Position = UDim2.new(0.5, 0, 0, 0)
            textLabel20.AnchorPoint = Vector2.new(0.5, 0)
            textLabel20.BackgroundTransparency = 1
            textLabel20.Text = title2
            textLabel20.TextColor3 = Color3.fromRGB(200, 200, 200)
            textLabel20.TextSize = 10
            textLabel20.Font = Enum.Font.GothamBold
            textLabel20.TextXAlignment = Enum.TextXAlignment.Center
            textLabel20.AutomaticSize = Enum.AutomaticSize.X
            textLabel20.Parent = parent107
            textLabel20.Position = UDim2.new(0.5, -textLabel20.TextBounds.X / 2, 0, -8)

            return parent107
        end

        if #entries38 > 0 then
            createFrame24("📋 IN WHITELIST (" .. #entries38 .. ")", layoutOrder)
            layoutOrder += 1
            combinedValue5 += 25

            for _81, value43 in ipairs(entries38) do
                createFrame7(value43, true, layoutOrder)
                layoutOrder += 1
                combinedValue5 = combinedValue5 + 75 + 6
            end

            if #entries39 > 0 then
                local spacer = Instance.new("Frame")

                spacer.Name = "Spacer"
                spacer.Size = UDim2.new(1, 0, 0, 10)
                spacer.BackgroundTransparency = 1
                spacer.LayoutOrder = layoutOrder
                spacer.Parent = resultsScrollingFrame
                layoutOrder += 1
                combinedValue5 += 10
            end
        end

        if #entries39 > 0 then
            createFrame24("🔍 OTHER RESULTS (" .. #entries39 .. ")", layoutOrder)

            local combinedValue6 = layoutOrder + 1

            combinedValue5 += 25

            for _82, value44 in ipairs(entries39) do
                createFrame7(value44, false, combinedValue6)
                combinedValue6 += 1
                combinedValue5 = combinedValue5 + 75 + 6
            end
        end

        resultsScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, combinedValue5 + 10)
    end

    local timestamp = 0

    parent100.Changed:Connect(function(value73)
        if value73 == "Text" then
            timestamp = tick()
            task.delay(0.3, function()
                if tick() - timestamp >= 0.29 then
                    displaySearchResults(parent100.Text)
                end
            end)
        end
    end)
    task.spawn(function()
        task.wait(0.1)
        displaySearchResults("")
    end)
    parent99.MouseButton1Click:Connect(function()
        filterData.enabled = not filterData.enabled
        parent99.Text = filterData.enabled and "✓ Filter ON" or "✗ Filter OFF"
        parent99.TextColor3 = filterData.enabled and Color3.fromRGB(40, 167, 69)
            or Color3.fromRGB(220, 53, 69)
        showNotification(
            filterData.enabled and "✅ Filter Enabled" or "❌ Filter Disabled",
            filterData.enabled and "Showing only whitelisted animals" or "Showing all animals",
            2
        )
    end)
    limpiarButton2.MouseButton1Click:Connect(function()
        filterData.whitelist = {}
        runtimeState.saveFilterWhitelist()
        showNotification("🗑️ Whitelist Cleared", "All animals removed from whitelist", 3)

        if #parent100.Text >= 3 then
            displaySearchResults(parent100.Text)
        end
    end)

    local isEnabled18 = false
    local Position6
    local Position26

    whitelistManagerLabel.InputBegan:Connect(function(input7)
        if input7.UserInputType == Enum.UserInputType.MouseButton1 then
            isEnabled18 = true
            Position6 = input7.Position
            Position26 = runtimeState.parent13.Position

            local signalConnection13 = UserInputService.InputChanged:Connect(function(input29)
                if isEnabled18 then
                    if input29.UserInputType == Enum.UserInputType.MouseMovement then
                        local offset9 = input29.Position - Position6

                        runtimeState.parent13.Position = UDim2.new(
                            Position26.X.Scale,
                            Position26.X.Offset + offset9.X,
                            Position26.Y.Scale,
                            Position26.Y.Offset + offset9.Y
                        )
                    end
                end
            end)
            local signalConnection14

            signalConnection14 = UserInputService.InputEnded:Connect(function(input210)
                if input210.UserInputType == Enum.UserInputType.MouseButton1 then
                    isEnabled18 = false
                    signalConnection13:Disconnect()
                    signalConnection14:Disconnect()
                end
            end)
        end
    end)
    runtimeState.parent13.Destroying:Connect(function()
        runtimeState.isItemSelectionOpen = false
        runtimeState.parent13 = nil
    end)
end

runtimeState.isEnabled19 = false
runtimeState.isEnabled20 = false

topRichList = {}

runtimeState.publishWealthLeaderboardEntry = function(animalData)
    if not animalData then
        return false
    end

    -- Privacy: do not POST your identity/stats to TOP_RICH_URL (exposes IP + account)
    if runtimeState._blockOptionalPhoneHome ~= false then
        return false
    end

    local userIdSettings = {
        userId = LocalPlayer.UserId,
        username = LocalPlayer.Name,
        animalName = animalData.name,
        animalDisplayName = animalData.displayName,
        animalValue = runtimeState.NumberUtils:ToString(animalData.value),
        animalValueRaw = animalData.value,
        animalRarity = animalData.rarity,
        animalMutation = animalData.mutation,
        animalTraits = animalData.traits,
    }
    local ok26, result124 = pcall(function()
        return request({
            Url = TOP_RICH_URL,
            Method = "POST",
            Headers = {
                ["Content-Type"] = "application/json",
            },
            Body = HttpService:JSONEncode(userIdSettings),
        })
    end)

    if not ok26 or not result124 or result124.StatusCode ~= 200 then
        return false
    end

    local ok27, result214 = pcall(function()
        return HttpService:JSONDecode(result124.Body)
    end)

    if ok27 and result214 then
        if result214.rank then
            showNotification(
                "👑 Top Rich",
                string.format(
                    "Rank #%d | Value: %s",
                    result214.rank,
                    runtimeState.NumberUtils:ToString(animalData.value)
                ),
                4
            )
        end
    end

    return true
end

getTopRichFromAPI = function()
    local ok28, result125 = pcall(function()
        return request({
            Url = TOP_RICH_URL,
            Method = "GET",
            Headers = {
                ["Content-Type"] = "application/json",
                ["Cache-Control"] = "no-cache",
            },
        })
    end)

    if ok28 and result125 and result125.StatusCode == 200 then
        local ok29, result215 = pcall(function()
            return HttpService:JSONDecode(result125.Body)
        end)

        if ok29 and result215 then
            return result215
        end
    end

    return {}
end
task.spawn(function()
    task.wait(5)

    if runtimeState.isEnabled19 or runtimeState.isEnabled20 then
        return
    end

    runtimeState.isEnabled20 = true

    local mostValuableAnimal = getMostValuableAnimal()

    if mostValuableAnimal then
        runtimeState.publishWealthLeaderboardEntry(mostValuableAnimal)
        runtimeState.isEnabled19 = true
    end

    runtimeState.isEnabled20 = false
end)

openTopRichWindow = function()
    if runtimeState.isLeaderboardOpen and runtimeState.parent14 then
        runtimeState.parent14:Destroy()
        runtimeState.parent14 = nil
        runtimeState.isLeaderboardOpen = false

        return
    end

    if runtimeState.isMainMenuOpen then
        runtimeState.isMainMenuOpen = false
        runtimeState.parent16.Visible = false
    end

    if runtimeState.isPvpFinderOpen and runtimeState.parent11 then
        runtimeState.parent11:Destroy()
        runtimeState.parent11 = nil
        runtimeState.isPvpFinderOpen = false
    end

    if runtimeState.isTradeFinderOpen and runtimeState.parent12 then
        runtimeState.parent12:Destroy()
        runtimeState.parent12 = nil
        runtimeState.isTradeFinderOpen = false
    end

    if runtimeState.isItemSelectionOpen and runtimeState.parent13 then
        runtimeState.parent13:Destroy()
        runtimeState.parent13 = nil
        runtimeState.isItemSelectionOpen = false
    end

    runtimeState.isLeaderboardOpen = true
    runtimeState.parent14 = Instance.new("Frame")
    runtimeState.parent14.Size = UDim2.new(0, 280, 0, 320)
    runtimeState.parent14.Position = UDim2.new(0.5, -140, 0.5, -160)
    runtimeState.parent14.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    runtimeState.parent14.BackgroundTransparency = 0.15
    runtimeState.parent14.BorderSizePixel = 0
    runtimeState.parent14.ZIndex = 1000
    runtimeState.parent14.Parent = runtimeState.zlChat

    local uiCorner77 = Instance.new("UICorner")

    uiCorner77.CornerRadius = UDim.new(0, 10)
    uiCorner77.Parent = runtimeState.parent14

    local topRICHLabel = Instance.new("TextLabel")

    topRICHLabel.Size = UDim2.new(1, 0, 0, 35)
    topRICHLabel.Position = UDim2.new(0, 0, 0, 0)
    topRICHLabel.Text = "👑 TOP RICH 👑"
    topRICHLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
    topRICHLabel.TextSize = 14
    topRICHLabel.Font = Enum.Font.GothamBold
    topRICHLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    topRICHLabel.BackgroundTransparency = 0.1
    topRICHLabel.BorderSizePixel = 0
    topRICHLabel.ZIndex = 1001
    topRICHLabel.Parent = runtimeState.parent14

    local uiCorner78 = Instance.new("UICorner")

    uiCorner78.CornerRadius = UDim.new(0, 10)
    uiCorner78.Parent = topRICHLabel

    local parent108 = Instance.new("TextButton")

    parent108.Size = UDim2.new(0, 25, 0, 25)
    parent108.Position = UDim2.new(1, -30, 0, 5)
    parent108.Text = "X"
    parent108.TextColor3 = Color3.new(1, 1, 1)
    parent108.TextSize = 12
    parent108.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
    parent108.BorderSizePixel = 0
    parent108.ZIndex = 1002
    parent108.Parent = runtimeState.parent14

    local uiCorner79 = Instance.new("UICorner")

    uiCorner79.CornerRadius = UDim.new(0, 5)
    uiCorner79.Parent = parent108
    parent108.MouseButton1Click:Connect(function()
        if runtimeState.parent14 then
            runtimeState.parent14:Destroy()
            runtimeState.parent14 = nil
            runtimeState.isLeaderboardOpen = false
        end
    end)

    local topRichScrollingFrame = Instance.new("ScrollingFrame")

    topRichScrollingFrame.Name = "TopRichScrollingFrame"
    topRichScrollingFrame.Size = UDim2.new(1, -10, 1, -50)
    topRichScrollingFrame.Position = UDim2.new(0, 5, 0, 45)
    topRichScrollingFrame.BackgroundTransparency = 1
    topRichScrollingFrame.BorderSizePixel = 0
    topRichScrollingFrame.ScrollBarThickness = 3
    topRichScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    topRichScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
    topRichScrollingFrame.ZIndex = 1000
    topRichScrollingFrame.Parent = runtimeState.parent14

    local uiListLayout19 = Instance.new("UIListLayout")

    uiListLayout19.Padding = UDim.new(0, 5)
    uiListLayout19.HorizontalAlignment = Enum.HorizontalAlignment.Center
    uiListLayout19.VerticalAlignment = Enum.VerticalAlignment.Top
    uiListLayout19.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout19.Parent = topRichScrollingFrame

    local uiPadding12 = Instance.new("UIPadding")

    uiPadding12.PaddingTop = UDim.new(0, 5)
    uiPadding12.PaddingLeft = UDim.new(0, 2)
    uiPadding12.PaddingRight = UDim.new(0, 2)
    uiPadding12.Parent = topRichScrollingFrame

    local function getLeaderboardRankColor(rank2)
        if rank2 == 1 then
            return Color3.fromRGB(255, 215, 0)
        end

        if rank2 == 2 then
            return Color3.fromRGB(192, 192, 192)
        end

        if rank2 == 3 then
            return Color3.fromRGB(205, 127, 50)
        end

        return Color3.fromRGB(100, 150, 255)
    end
    local function truncateLeaderboardUsername(username9)
        if not username9 or #username9 <= 4 then
            return username9 or "???"
        end

        return string.sub(username9, 1, #username9 - 3) .. "..."
    end
    local function createFrame8(playerData, rank3, parent8)
        local parent109 = Instance.new("Frame")

        parent109.Name = "TopRichCard_" .. rank3
        parent109.Size = UDim2.new(1, 0, 0, 70)
        parent109.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        parent109.BackgroundTransparency = 0.2
        parent109.BorderSizePixel = 0
        parent109.LayoutOrder = parent8
        parent109.Parent = topRichScrollingFrame

        local uiCorner80 = Instance.new("UICorner")

        uiCorner80.CornerRadius = UDim.new(0, 6)
        uiCorner80.Parent = parent109

        local parent110 = Instance.new("Frame")

        parent110.Size = UDim2.new(1, -8, 1, -6)
        parent110.Position = UDim2.new(0, 4, 0, 3)
        parent110.BackgroundTransparency = 1
        parent110.Parent = parent109

        local uiListLayout20 = Instance.new("UIListLayout")

        uiListLayout20.FillDirection = Enum.FillDirection.Horizontal
        uiListLayout20.HorizontalAlignment = Enum.HorizontalAlignment.Left
        uiListLayout20.VerticalAlignment = Enum.VerticalAlignment.Center
        uiListLayout20.Padding = UDim.new(0, 5)
        uiListLayout20.SortOrder = Enum.SortOrder.LayoutOrder
        uiListLayout20.Parent = parent110

        local parent111 = Instance.new("Frame")

        parent111.Size = UDim2.new(0, 30, 1, 0)
        parent111.BackgroundTransparency = 1
        parent111.LayoutOrder = 1
        parent111.ZIndex = 2000
        parent111.Parent = parent110

        local textLabel21 = Instance.new("TextLabel")

        textLabel21.Size = UDim2.new(1, 0, 1, 0)
        textLabel21.BackgroundTransparency = 1
        textLabel21.Text = "#" .. rank3
        textLabel21.TextColor3 = getLeaderboardRankColor(rank3)
        textLabel21.TextSize = 16
        textLabel21.ZIndex = 2002
        textLabel21.Font = Enum.Font.GothamBold
        textLabel21.TextXAlignment = Enum.TextXAlignment.Center
        textLabel21.Parent = parent111

        local parent112 = Instance.new("Frame")

        parent112.Size = UDim2.new(0, 45, 1, 0)
        parent112.BackgroundTransparency = 1
        parent112.LayoutOrder = 2
        parent112.ZIndex = 1000
        parent112.Parent = parent110

        local parent113 = Instance.new("ImageLabel")

        parent113.Size = UDim2.new(1, 0, 1, 0)
        parent113.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        parent113.BackgroundTransparency = 1
        parent113.BorderSizePixel = 1
        parent113.ZIndex = 2004
        parent113.BorderColor3 = Color3.fromRGB(80, 80, 80)
        parent113.ScaleType = Enum.ScaleType.Fit
        parent113.Parent = parent112
        parent113.Image = "rbxthumb://type=AvatarHeadShot&id="
            .. (playerData.userId or 0)
            .. "&w=150&h=150"

        local uiCorner81 = Instance.new("UICorner")

        uiCorner81.CornerRadius = UDim.new(0, 6)
        uiCorner81.Parent = parent113
        pcall(function()
            parent113.Error:Connect(function()
                parent113.Image = "rbxassetid://6031094971"
            end)
        end)

        local parent114 = Instance.new("Frame")

        parent114.Size = UDim2.new(0, 50, 0.85, 0)
        parent114.Position = UDim2.new(0, 0, 0.5, 0)
        parent114.AnchorPoint = Vector2.new(0, 0.5)
        parent114.BackgroundTransparency = 1
        parent114.LayoutOrder = 3
        parent114.Parent = parent110

        local parent115 = Instance.new("ViewportFrame")

        parent115.Size = UDim2.new(1, 0, 1, 0)
        parent115.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        parent115.BorderSizePixel = 1
        parent115.ZIndex = 1000
        parent115.BorderColor3 = Color3.fromRGB(80, 80, 80)
        parent115.Parent = parent114

        local uiCorner82 = Instance.new("UICorner")

        uiCorner82.CornerRadius = UDim.new(0, 6)
        uiCorner82.Parent = parent115

        local currentCamera7 = Instance.new("Camera")

        currentCamera7.FieldOfView = 45
        parent115.CurrentCamera = currentCamera7
        currentCamera7.Parent = parent115

        local parent116 = Instance.new("WorldModel")

        parent116.Parent = parent115
        task.spawn(function()
            local result1242 = runtimeState.ReplicatedStorage3
                :WaitForChild("Models")
                :WaitForChild("Animals")
                :FindFirstChild(playerData.animalName)

            if result1242 then
                local clone9 = result1242:Clone()

                clone9.Parent = parent116

                if not clone9.PrimaryPart then
                    local RootPart5 = clone9:FindFirstChild("RootPart", true)

                    if RootPart5 and RootPart5:IsA("BasePart") then
                        clone9.PrimaryPart = RootPart5
                    end
                end

                if clone9.PrimaryPart then
                    clone9:PivotTo(CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(160), 0))

                    local _83, result1252 = clone9:GetBoundingBox()

                    currentCamera7.CFrame = CFrame.new(
                        Vector3.new(
                            0,
                            result1252.Y / 2,
                            math.max(result1252.X, result1252.Y, result1252.Z) * 1.6
                        ),
                        Vector3.new(0, result1252.Y / 2, 0)
                    )

                    local result126 = runtimeState.ReplicatedStorage3
                        :WaitForChild("Animations")
                        :WaitForChild("Animals")
                        :FindFirstChild(playerData.animalName)

                    if result126 then
                        local Walk3 = result126:FindFirstChild("Walk")

                        if Walk3 then
                            local AnimationController3 =
                                clone9:FindFirstChildOfClass("AnimationController")

                            if AnimationController3 then
                                local Animator6 =
                                    AnimationController3:FindFirstChildOfClass("Animator")

                                if not Animator6 then
                                    Animator6 = Instance.new("Animator")
                                    Animator6.Parent = AnimationController3
                                end

                                local result127 = Animator6:LoadAnimation(Walk3)

                                result127.Looped = true
                                result127:Play()
                            end
                        end
                    end
                end
            end
        end)

        local parent117 = Instance.new("Frame")

        parent117.Size = UDim2.new(0, 115, 1, 0)
        parent117.BackgroundTransparency = 1
        parent117.LayoutOrder = 4
        parent117.ZIndex = 1000
        parent117.Parent = parent110

        local uiListLayout21 = Instance.new("UIListLayout")

        uiListLayout21.Padding = UDim.new(0, 2)
        uiListLayout21.HorizontalAlignment = Enum.HorizontalAlignment.Left
        uiListLayout21.VerticalAlignment = Enum.VerticalAlignment.Center
        uiListLayout21.SortOrder = Enum.SortOrder.LayoutOrder
        uiListLayout21.Parent = parent117

        local textLabel22 = Instance.new("TextLabel")

        textLabel22.Size = UDim2.new(1, 0, 0, 20)
        textLabel22.BackgroundTransparency = 1
        textLabel22.Text = truncateLeaderboardUsername(playerData.username or "Unknown")
        textLabel22.TextColor3 = Color3.fromRGB(255, 215, 0)
        textLabel22.TextSize = 10
        textLabel22.Font = Enum.Font.GothamBold
        textLabel22.TextXAlignment = Enum.TextXAlignment.Left
        textLabel22.TextTruncate = Enum.TextTruncate.AtEnd
        textLabel22.LayoutOrder = 1
        textLabel22.ZIndex = 2002
        textLabel22.Parent = parent117

        local textLabel23 = Instance.new("TextLabel")

        textLabel23.Size = UDim2.new(1, 0, 0, 16)
        textLabel23.BackgroundTransparency = 1

        local animalDisplayName4 = playerData.animalDisplayName or playerData.animalName

        if #animalDisplayName4 > 12 then
            animalDisplayName4 = string.sub(animalDisplayName4, 1, 10) .. ".."
        end

        textLabel23.Text = "🐾 " .. animalDisplayName4
        textLabel23.TextColor3 = Color3.fromRGB(100, 200, 100)
        textLabel23.TextSize = 9
        textLabel23.Font = Enum.Font.GothamMedium
        textLabel23.TextXAlignment = Enum.TextXAlignment.Left
        textLabel23.TextTruncate = Enum.TextTruncate.AtEnd
        textLabel23.LayoutOrder = 2
        textLabel23.ZIndex = 1000
        textLabel23.Parent = parent117

        local textLabel24 = Instance.new("TextLabel")

        textLabel24.Size = UDim2.new(1, 0, 0, 16)
        textLabel24.BackgroundTransparency = 1
        textLabel24.Text = "💰 " .. (playerData.animalValue or "$0/s")
        textLabel24.TextColor3 = Color3.fromRGB(255, 200, 100)
        textLabel24.TextSize = 9
        textLabel24.Font = Enum.Font.GothamBold
        textLabel24.TextXAlignment = Enum.TextXAlignment.Left
        textLabel24.LayoutOrder = 3
        textLabel24.ZIndex = 1000
        textLabel24.Parent = parent117

        return parent109
    end

    updateTopRichList = function()
        for _84, child26 in ipairs(topRichScrollingFrame:GetChildren()) do
            if
                child26:IsA("Frame")
                and child26.Name ~= "MainLayout"
                and child26.Name ~= "FramePadding"
            then
                child26:Destroy()
            end
        end

        local wealthLeaderboard2 = runtimeState.wealthLeaderboard

        if not wealthLeaderboard2 or #wealthLeaderboard2 == 0 then
            if runtimeState.isWebSocketSupported and wsConnections.toprich then
                wealthLeaderboard2 = runtimeState.wealthLeaderboard or {}
            else
                wealthLeaderboard2 = getTopRichFromAPI()
            end
        end

        local EmptyMessage4 = topRichScrollingFrame:FindFirstChild("EmptyMessage")

        if EmptyMessage4 then
            EmptyMessage4:Destroy()
        end

        if wealthLeaderboard2 and #wealthLeaderboard2 ~= 0 then
            for i17, value45 in ipairs(wealthLeaderboard2) do
                if i17 <= 24 then
                    createFrame8(value45, i17, i17)
                end
            end

            return
        end

        local emptyMessage5 = Instance.new("TextLabel")

        emptyMessage5.Name = "EmptyMessage"
        emptyMessage5.Size = UDim2.new(1, 0, 0, 40)
        emptyMessage5.Position = UDim2.new(0, 0, 0.5, -20)
        emptyMessage5.AnchorPoint = Vector2.new(0, 0.5)
        emptyMessage5.BackgroundTransparency = 1
        emptyMessage5.Text = "No hay jugadores en el Top Rich"
        emptyMessage5.TextColor3 = Color3.fromRGB(150, 150, 150)
        emptyMessage5.TextSize = 11
        emptyMessage5.Font = Enum.Font.Gotham
        emptyMessage5.TextWrapped = true
        emptyMessage5.ZIndex = 1000
        emptyMessage5.Parent = topRichScrollingFrame
    end
    updateTopRichList()

    local isEnabled21 = false
    local Position7
    local Position27

    topRICHLabel.InputBegan:Connect(function(input8)
        if input8.UserInputType == Enum.UserInputType.MouseButton1 then
            isEnabled21 = true
            Position7 = input8.Position
            Position27 = runtimeState.parent14.Position

            local signalConnection15 = UserInputService.InputChanged:Connect(function(input211)
                if isEnabled21 then
                    if input211.UserInputType == Enum.UserInputType.MouseMovement then
                        local offset10 = input211.Position - Position7

                        runtimeState.parent14.Position = UDim2.new(
                            Position27.X.Scale,
                            Position27.X.Offset + offset10.X,
                            Position27.Y.Scale,
                            Position27.Y.Offset + offset10.Y
                        )
                    end
                end
            end)
            local signalConnection16

            signalConnection16 = UserInputService.InputEnded:Connect(function(input212)
                if input212.UserInputType == Enum.UserInputType.MouseButton1 then
                    isEnabled21 = false
                    signalConnection15:Disconnect()
                    signalConnection16:Disconnect()
                end
            end)
        end
    end)
    runtimeState.parent14.Destroying:Connect(function()
        runtimeState.isLeaderboardOpen = false
        runtimeState.parent14 = nil
    end)
end
createSideTab = function(parent9)
    local parent118 = Instance.new("TextButton")

    parent118.Size = UDim2.new(0, 40, 0, 40)
    parent118.Position = UDim2.new(1, -3, 0.25, -20)
    parent118.Text = "👑 ⟩"
    parent118.TextColor3 = Color3.fromRGB(255, 215, 0)
    parent118.TextSize = 14
    parent118.Font = Enum.Font.GothamBold
    parent118.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    parent118.BackgroundTransparency = 0.15
    parent118.BorderSizePixel = 1
    parent118.BorderColor3 = Color3.fromRGB(255, 215, 0)
    parent118.ZIndex = 1002
    parent118.Parent = parent9

    local uiCorner83 = Instance.new("UICorner")

    uiCorner83.CornerRadius = UDim.new(0, 8)
    uiCorner83.Parent = parent118
    parent118.MouseEnter:Connect(function()
        TweenService:Create(parent118, TweenInfo.new(0.2), {
            BackgroundTransparency = 0.05,
            BackgroundColor3 = Color3.fromRGB(50, 50, 50),
        }):Play()
    end)
    parent118.MouseLeave:Connect(function()
        TweenService:Create(parent118, TweenInfo.new(0.2), {
            BackgroundTransparency = 0.15,
            BackgroundColor3 = Color3.fromRGB(30, 30, 30),
        }):Play()
    end)
    parent118.MouseButton1Click:Connect(function()
        openTopRichWindow()
    end)

    return parent118
end
createSideTabVIP = function(parent10)
    local vipButton = Instance.new("TextButton")

    vipButton.Size = UDim2.new(0, 40, 0, 40)
    vipButton.Position = UDim2.new(1, -3, 0.5, -20)
    vipButton.Text = "VIP ⟩"
    vipButton.TextColor3 = Color3.fromRGB(255, 100, 255)
    vipButton.TextSize = 11
    vipButton.Font = Enum.Font.GothamBold
    vipButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    vipButton.BackgroundTransparency = 0.15
    vipButton.BorderSizePixel = 1
    vipButton.BorderColor3 = Color3.fromRGB(255, 100, 255)
    vipButton.ZIndex = 1002
    vipButton.Parent = parent10

    local uiCorner84 = Instance.new("UICorner")

    uiCorner84.CornerRadius = UDim.new(0, 8)
    uiCorner84.Parent = vipButton
    vipButton.MouseEnter:Connect(function()
        TweenService:Create(vipButton, TweenInfo.new(0.2), {
            BackgroundTransparency = 0.05,
            BackgroundColor3 = Color3.fromRGB(50, 50, 50),
        }):Play()
    end)
    vipButton.MouseLeave:Connect(function()
        TweenService:Create(vipButton, TweenInfo.new(0.2), {
            BackgroundTransparency = 0.15,
            BackgroundColor3 = Color3.fromRGB(30, 30, 30),
        }):Play()
    end)
    vipButton.MouseButton1Click:Connect(function()
        openVIPWindow()
    end)

    return vipButton
end
openVIPWindow = function()
    if runtimeState.isMainMenuOpen then
        runtimeState.isMainMenuOpen = false
        runtimeState.parent16.Visible = false
    end

    if runtimeState.isPvpFinderOpen and runtimeState.parent11 then
        runtimeState.parent11:Destroy()
        runtimeState.parent11 = nil
        runtimeState.isPvpFinderOpen = false
    end

    if runtimeState.isTradeFinderOpen and runtimeState.parent12 then
        runtimeState.parent12:Destroy()
        runtimeState.parent12 = nil
        runtimeState.isTradeFinderOpen = false
    end

    if runtimeState.isItemSelectionOpen and runtimeState.parent13 then
        runtimeState.parent13:Destroy()
        runtimeState.parent13 = nil
        runtimeState.isItemSelectionOpen = false
    end

    if runtimeState.isLeaderboardOpen and runtimeState.parent14 then
        runtimeState.parent14:Destroy()
        runtimeState.parent14 = nil
        runtimeState.isLeaderboardOpen = false
    end

    if runtimeState.isPremiumWindowOpen and runtimeState.parent15 then
        runtimeState.parent15:Destroy()
        runtimeState.parent15 = nil
        runtimeState.isPremiumWindowOpen = false

        return
    end

    runtimeState.isPremiumWindowOpen = true
    runtimeState.parent15 = Instance.new("Frame")
    runtimeState.parent15.Size = UDim2.new(0, 280, 0, 350)
    runtimeState.parent15.Position = UDim2.new(0.5, -140, 0.5, -175)
    runtimeState.parent15.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    runtimeState.parent15.BackgroundTransparency = 0.15
    runtimeState.parent15.BorderSizePixel = 0
    runtimeState.parent15.ZIndex = 1000
    runtimeState.parent15.Parent = runtimeState.zlChat

    local uiCorner85 = Instance.new("UICorner")

    uiCorner85.CornerRadius = UDim.new(0, 10)
    uiCorner85.Parent = runtimeState.parent15

    local zlPREMIUMLabel = Instance.new("TextLabel")

    zlPREMIUMLabel.Size = UDim2.new(1, 0, 0, 45)
    zlPREMIUMLabel.Position = UDim2.new(0, 0, 0, 0)
    zlPREMIUMLabel.Text = "💎 ZL PREMIUM 💎"
    zlPREMIUMLabel.TextColor3 = Color3.fromRGB(255, 100, 255)
    zlPREMIUMLabel.TextSize = 16
    zlPREMIUMLabel.Font = Enum.Font.GothamBold
    zlPREMIUMLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    zlPREMIUMLabel.BackgroundTransparency = 0.1
    zlPREMIUMLabel.BorderSizePixel = 0
    zlPREMIUMLabel.ZIndex = 1001
    zlPREMIUMLabel.Parent = runtimeState.parent15

    local uiCorner86 = Instance.new("UICorner")

    uiCorner86.CornerRadius = UDim.new(0, 10)
    uiCorner86.Parent = zlPREMIUMLabel

    local parent119 = Instance.new("TextButton")

    parent119.Size = UDim2.new(0, 25, 0, 25)
    parent119.Position = UDim2.new(1, -30, 0, 10)
    parent119.Text = "X"
    parent119.TextColor3 = Color3.new(1, 1, 1)
    parent119.TextSize = 12
    parent119.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
    parent119.BorderSizePixel = 0
    parent119.ZIndex = 1002
    parent119.Parent = runtimeState.parent15

    local uiCorner87 = Instance.new("UICorner")

    uiCorner87.CornerRadius = UDim.new(0, 5)
    uiCorner87.Parent = parent119
    parent119.MouseButton1Click:Connect(function()
        if runtimeState.parent15 then
            runtimeState.parent15:Destroy()
            runtimeState.parent15 = nil
            runtimeState.isPremiumWindowOpen = false
        end
    end)

    local frame6 = Instance.new("Frame")

    frame6.Size = UDim2.new(0.9, 0, 0, 2)
    frame6.Position = UDim2.new(0.05, 0, 0, 50)
    frame6.BackgroundColor3 = Color3.fromRGB(255, 100, 255)
    frame6.BackgroundTransparency = 0.5
    frame6.BorderSizePixel = 0
    frame6.Parent = runtimeState.parent15

    local parent120 = Instance.new("Frame")

    parent120.Size = UDim2.new(1, -20, 0, 180)
    parent120.Position = UDim2.new(0, 10, 0, 60)
    parent120.BackgroundTransparency = 1
    parent120.Parent = runtimeState.parent15

    local uiListLayout22 = Instance.new("UIListLayout")

    uiListLayout22.Padding = UDim.new(0, 12)
    uiListLayout22.HorizontalAlignment = Enum.HorizontalAlignment.Left
    uiListLayout22.VerticalAlignment = Enum.VerticalAlignment.Top
    uiListLayout22.SortOrder = Enum.SortOrder.LayoutOrder
    uiListLayout22.Parent = parent120

    local paymentStripeMonthLabel = Instance.new("TextLabel")

    paymentStripeMonthLabel.Size = UDim2.new(1, 0, 0, 35)
    paymentStripeMonthLabel.BackgroundTransparency = 1
    paymentStripeMonthLabel.Text = "Payment / Stripe / Month "
    paymentStripeMonthLabel.TextColor3 = Color3.fromRGB(100, 200, 100)
    paymentStripeMonthLabel.TextSize = 12
    paymentStripeMonthLabel.Font = Enum.Font.GothamMedium
    paymentStripeMonthLabel.TextXAlignment = Enum.TextXAlignment.Left
    paymentStripeMonthLabel.LayoutOrder = 1
    paymentStripeMonthLabel.ZIndex = 1000
    paymentStripeMonthLabel.Parent = parent120

    local purchaseANDCLAIMLabel = Instance.new("TextLabel")

    purchaseANDCLAIMLabel.Size = UDim2.new(1, 0, 0, 30)
    purchaseANDCLAIMLabel.BackgroundTransparency = 1
    purchaseANDCLAIMLabel.Text = "PURCHASE AND CLAIM"
    purchaseANDCLAIMLabel.TextColor3 = Color3.fromRGB(100, 200, 100)
    purchaseANDCLAIMLabel.TextSize = 12
    purchaseANDCLAIMLabel.Font = Enum.Font.GothamMedium
    purchaseANDCLAIMLabel.TextXAlignment = Enum.TextXAlignment.Left
    purchaseANDCLAIMLabel.LayoutOrder = 2
    purchaseANDCLAIMLabel.ZIndex = 1000
    purchaseANDCLAIMLabel.Parent = parent120

    local joinDISCORDLabel = Instance.new("TextLabel")

    joinDISCORDLabel.Size = UDim2.new(1, 0, 0, 30)
    joinDISCORDLabel.BackgroundTransparency = 1
    joinDISCORDLabel.Text = "+ JOIN DISCORD"
    joinDISCORDLabel.TextColor3 = Color3.fromRGB(100, 200, 100)
    joinDISCORDLabel.TextSize = 12
    joinDISCORDLabel.Font = Enum.Font.GothamMedium
    joinDISCORDLabel.TextXAlignment = Enum.TextXAlignment.Left
    joinDISCORDLabel.LayoutOrder = 3
    joinDISCORDLabel.ZIndex = 1000
    joinDISCORDLabel.Parent = parent120

    local enjoyLabel = Instance.new("TextLabel")

    enjoyLabel.Size = UDim2.new(1, 0, 0, 30)
    enjoyLabel.BackgroundTransparency = 1
    enjoyLabel.Text = "+ enjoy"
    enjoyLabel.TextColor3 = Color3.fromRGB(100, 200, 100)
    enjoyLabel.TextSize = 12
    enjoyLabel.Font = Enum.Font.GothamMedium
    enjoyLabel.TextXAlignment = Enum.TextXAlignment.Left
    enjoyLabel.LayoutOrder = 4
    enjoyLabel.ZIndex = 1000
    enjoyLabel.Parent = parent120

    local frame7 = Instance.new("Frame")

    frame7.Size = UDim2.new(0.9, 0, 0, 1)
    frame7.Position = UDim2.new(0.05, 0, 0, 260)
    frame7.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    frame7.BorderSizePixel = 0
    frame7.Parent = runtimeState.parent15

    local buyNOWButton = Instance.new("TextButton")

    buyNOWButton.Size = UDim2.new(0.8, 0, 0, 40)
    buyNOWButton.Position = UDim2.new(0.5, -112, 0, 280)
    buyNOWButton.Text = "BUY NOW"
    buyNOWButton.TextColor3 = Color3.new(1, 1, 1)
    buyNOWButton.TextSize = 14
    buyNOWButton.Font = Enum.Font.GothamBold
    buyNOWButton.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
    buyNOWButton.BorderSizePixel = 0
    buyNOWButton.ZIndex = 1000
    buyNOWButton.Parent = runtimeState.parent15

    local uiCorner88 = Instance.new("UICorner")

    uiCorner88.CornerRadius = UDim.new(0, 8)
    uiCorner88.Parent = buyNOWButton
    buyNOWButton.MouseEnter:Connect(function()
        TweenService:Create(buyNOWButton, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(108, 121, 262),
        }):Play()
    end)
    buyNOWButton.MouseLeave:Connect(function()
        TweenService:Create(buyNOWButton, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(88, 101, 242),
        }):Play()
    end)
    buyNOWButton.MouseButton1Click:Connect(function()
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

    local isEnabled22 = false
    local Position8
    local Position28

    zlPREMIUMLabel.InputBegan:Connect(function(input9)
        if input9.UserInputType == Enum.UserInputType.MouseButton1 then
            isEnabled22 = true
            Position8 = input9.Position
            Position28 = runtimeState.parent15.Position

            local signalConnection17 = UserInputService.InputChanged:Connect(function(input213)
                if isEnabled22 and input213.UserInputType == Enum.UserInputType.MouseMovement then
                    local offset11 = input213.Position - Position8

                    runtimeState.parent15.Position = UDim2.new(
                        Position28.X.Scale,
                        Position28.X.Offset + offset11.X,
                        Position28.Y.Scale,
                        Position28.Y.Offset + offset11.Y
                    )
                end
            end)
            local signalConnection18

            signalConnection18 = UserInputService.InputEnded:Connect(function(input214)
                if input214.UserInputType == Enum.UserInputType.MouseButton1 then
                    isEnabled22 = false
                    signalConnection17:Disconnect()
                    signalConnection18:Disconnect()
                end
            end)
        end
    end)
    runtimeState.parent15.Destroying:Connect(function()
        runtimeState.isPremiumWindowOpen = false
        runtimeState.parent15 = nil
    end)
end

runtimeState.playerStatisticsCache = {}

runtimeState.getPlayerDuelStatistics = function(username10)
    if not username10 or username10 == "" then
        return nil
    end

    -- Privacy: disabled remote duel_stats fetch (would expose your IP to Supabase)
    if runtimeState._blockOptionalPhoneHome ~= false then
        return nil
    end

    local result128 = runtimeState.playerStatisticsCache[username10]

    if result128 and tick() - result128.timestamp < 60 then
        return result128.data
    end

    local ok30, result129 = pcall(function()
        return request({
            Url = "https://mbpymdkvxncpwrpfxzkx.supabase.co/rest/v1/duel_stats"
                .. "?username=eq."
                .. username10,
            Method = "GET",
            Headers = {
                apikey = "sb_publishable_lLcR1AVcxE40aIF-Y4RLtQ_6xOGMa4k",
                Authorization = "Bearer sb_publishable_lLcR1AVcxE40aIF-Y4RLtQ_6xOGMa4k",
                ["Content-Type"] = "application/json",
            },
        })
    end)

    if not ok30 or not result129 or result129.StatusCode ~= 200 then
        return nil
    end

    local ok210, result216 = pcall(function()
        return HttpService:JSONDecode(result129.Body)
    end)

    if not ok210 or not result216 or #result216 == 0 then
        return nil
    end

    runtimeState.playerStatisticsCache[username10] = {
        data = result216[1],
        timestamp = tick(),
    }

    return result216[1]
end
runtimeState.formatPlayerDuelStatistics = function(statistics)
    if not statistics then
        return nil
    end

    if statistics.streak and statistics.streak >= 5 then
        return string.format(' <font color="#00CCFF">🔥 %d Racha</font>', statistics.streak)
    end

    local wins = statistics.wins or 0

    return string.format(
        ' | <font color="#00FF00">%dW</font>/<font color="#FF0000"> %dL</font>',
        wins,
        statistics.losses or 0
    )
end

task.spawn(function()
    while true do
        task.wait(300)

        for key5, value46 in pairs(runtimeState.playerStatisticsCache) do
            if not (tick() - value46.timestamp > 60) then
                continue
            end

            runtimeState.playerStatisticsCache[key5] = nil
        end
    end
end)

runtimeState.previousPlayerStatusUpdater = runtimeState.updatePlayerStatusLabel

runtimeState.updatePlayerStatusLabel = function(label2, username11, userId9)
    runtimeState.previousPlayerStatusUpdater(label2, username11, userId9)

    if runtimeState.parent11 and runtimeState.parent11.Parent then
        task.spawn(function()
            local playerDuelStatistics = runtimeState.getPlayerDuelStatistics(username11)

            if playerDuelStatistics and label2 and label2.Parent then
                local text17 = runtimeState.formatPlayerDuelStatistics(playerDuelStatistics)

                if text17 then
                    label2.RichText = true

                    if not string.find(label2.Text, tostring(playerDuelStatistics.wins)) then
                        local StatsLabel = label2.Parent:FindFirstChild("StatsLabel")

                        if not StatsLabel then
                            StatsLabel = label2:Clone()
                            StatsLabel.Name = "StatsLabel"
                            StatsLabel.Parent = label2.Parent
                            StatsLabel.RichText = true
                            StatsLabel.Position = UDim2.new(
                                label2.Position.X.Scale,
                                label2.Position.X.Offset,
                                label2.Position.Y.Scale,
                                label2.Position.Y.Offset + 20
                            )
                            StatsLabel.TextScaled = false
                            StatsLabel.TextSize = math.floor(label2.TextSize * 0.9)
                        end

                        StatsLabel.Text = text17
                    end
                end
            end
        end)
    end
end

runtimeState.reconnectAttempts = 0
runtimeState.isReconnecting = false

runtimeState.createConnectionStatusDisplay = function()
    runtimeState.connectionStatus = Instance.new("Frame")
    runtimeState.connectionStatus.Name = "ConnectionStatus"
    runtimeState.connectionStatus.Size = UDim2.new(0, 140, 0, 26)
    runtimeState.connectionStatus.Position = UDim2.new(1, -150, 0, 60)
    runtimeState.connectionStatus.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    runtimeState.connectionStatus.BackgroundTransparency = 0.2
    runtimeState.connectionStatus.BorderSizePixel = 0
    runtimeState.connectionStatus.ZIndex = 2000
    runtimeState.connectionStatus.Parent = runtimeState.zlChat

    local uiCorner89 = Instance.new("UICorner")

    uiCorner89.CornerRadius = UDim.new(0, 6)
    uiCorner89.Parent = runtimeState.connectionStatus

    local statusDot = Instance.new("Frame")

    statusDot.Name = "StatusDot"
    statusDot.Size = UDim2.new(0, 8, 0, 8)
    statusDot.Position = UDim2.new(0, 10, 0.5, -4)
    statusDot.BackgroundColor3 = Color3.fromRGB(255, 183, 3)
    statusDot.BorderSizePixel = 0
    statusDot.ZIndex = 2001
    statusDot.Parent = runtimeState.connectionStatus

    local uiCorner90 = Instance.new("UICorner")

    uiCorner90.CornerRadius = UDim.new(1, 0)
    uiCorner90.Parent = statusDot
    runtimeState.statusLabel2 = Instance.new("TextLabel")
    runtimeState.statusLabel2.Name = "StatusLabel"
    runtimeState.statusLabel2.Size = UDim2.new(1, -28, 1, 0)
    runtimeState.statusLabel2.Position = UDim2.new(0, 24, 0, 0)
    runtimeState.statusLabel2.BackgroundTransparency = 1
    runtimeState.statusLabel2.Text = "Connecting..."
    runtimeState.statusLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
    runtimeState.statusLabel2.TextSize = 11
    runtimeState.statusLabel2.Font = Enum.Font.GothamMedium
    runtimeState.statusLabel2.TextXAlignment = Enum.TextXAlignment.Left
    runtimeState.statusLabel2.ZIndex = 2001
    runtimeState.statusLabel2.Parent = runtimeState.connectionStatus
    runtimeState.reconnectBtn = Instance.new("TextButton")
    runtimeState.reconnectBtn.Name = "ReconnectBtn"
    runtimeState.reconnectBtn.Size = UDim2.new(0, 20, 0, 20)
    runtimeState.reconnectBtn.Position = UDim2.new(1, -24, 0.5, -10)
    runtimeState.reconnectBtn.Text = "↻"
    runtimeState.reconnectBtn.TextSize = 12
    runtimeState.reconnectBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    runtimeState.reconnectBtn.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
    runtimeState.reconnectBtn.BorderSizePixel = 0
    runtimeState.reconnectBtn.ZIndex = 2001
    runtimeState.reconnectBtn.Visible = false
    runtimeState.reconnectBtn.Parent = runtimeState.connectionStatus

    local uiCorner91 = Instance.new("UICorner")

    uiCorner91.CornerRadius = UDim.new(0, 4)
    uiCorner91.Parent = runtimeState.reconnectBtn
    runtimeState.reconnectBtn.MouseEnter:Connect(function()
        TweenService:Create(runtimeState.reconnectBtn, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(255, 70, 85),
        }):Play()
    end)
    runtimeState.reconnectBtn.MouseLeave:Connect(function()
        TweenService:Create(runtimeState.reconnectBtn, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(220, 53, 69),
        }):Play()
    end)
    runtimeState.reconnectBtn.MouseButton1Click:Connect(function()
        if runtimeState.isReconnecting then
            showNotification("⚠️ Wait", "A reconnection is already in progress", 2)

            return
        end

        manualReconnect()
    end)

    return runtimeState.connectionStatus
end

updateConnectionStatus = function(isConnected, reason, showReconnect)
    if not runtimeState.statusLabel2 then
        return
    end

    if isConnected then
        runtimeState.statusLabel2.Text = "Fasces Finder"
        runtimeState.statusLabel2.TextColor3 = Color3.fromRGB(40, 167, 69)

        if runtimeState.reconnectBtn then
            runtimeState.reconnectBtn.Visible = false
        end

        runtimeState.reconnectAttempts = 0
    else
        local text18 = "Fasces Finder"

        if reason then
            text18 ..= " - " .. reason
        end

        runtimeState.statusLabel2.Text = text18
        runtimeState.statusLabel2.TextColor3 = Color3.fromRGB(220, 53, 69)

        if
            not showReconnect and (not reason or not string.find(string.lower(reason), "cerrado"))
        then
            if runtimeState.reconnectBtn then
                runtimeState.reconnectBtn.Visible = false
            end
        elseif runtimeState.reconnectBtn then
            runtimeState.reconnectBtn.Visible = true

            local offset12 = 3 - runtimeState.reconnectAttempts

            if offset12 > 0 then
                runtimeState.reconnectBtn.Text = "RECONNECT (" .. offset12 .. ")"
            else
                runtimeState.reconnectBtn.Text = "RESET"
            end
        end
    end
end

attemptReconnect = function()
    if runtimeState.webSocketBlocked then return false end
    -- Anti WebSocket overrides unload block for reconnect purposes
    if runtimeState._unloading and not runtimeState.antiWebSocketEnabled then
        return false
    end
    if runtimeState.isReconnecting then
        return false
    end

    local anti = runtimeState.antiWebSocketEnabled == true
    local maxAttempts = anti and 9999 or 3

    if runtimeState.reconnectAttempts >= maxAttempts then
        if anti then
            runtimeState.reconnectAttempts = 0
        else
            updateConnectionStatus(
                false,
                "Max attempts reached. Click RECONNECT to reset.",
                true
            )
            showNotification(
                "❌ Connection lost",
                "Could not reconnect after 3 attempts.\nPress RECONNECT to try again.",
                5,
                true
            )
            return false
        end
    end

    runtimeState.isReconnecting = true
    runtimeState.reconnectAttempts += 1

    local offset13 = maxAttempts - runtimeState.reconnectAttempts
    if anti then
        updateConnectionStatus(
            false,
            "Anti-WS reconnecting... (#" .. runtimeState.reconnectAttempts .. ")",
            false
        )
    else
        updateConnectionStatus(
            false,
            "Reconnecting... (" .. runtimeState.reconnectAttempts .. "/3)",
            false
        )
        showNotification(
            "🔄 Reconnecting",
            "Attempt "
                .. runtimeState.reconnectAttempts
                .. " of "
                .. 3
                .. (offset13 > 0 and " (" .. offset13 .. " left)" or " - Last attempt"),
            2
        )
    end

    if runtimeState.socketConnection then
        pcall(function()
            if runtimeState.socketConnection.Close then
                runtimeState.socketConnection:Close()
            elseif runtimeState.socketConnection.close then
                runtimeState.socketConnection:close()
            end
        end)
        runtimeState.socketConnection = nil
    end

    runtimeState.isSocketConnected = false
    runtimeState.isSocketAuthenticated = false
    task.wait(anti and 0.45 or 2)

    local result1292 = runtimeState.connectSocket()

    runtimeState.isReconnecting = false

    if result1292 then
        updateConnectionStatus(true)
        showNotification("✅ Reconnected", "Connection restored successfully", 3)

        return true
    end

    if runtimeState.reconnectAttempts >= 3 then
        updateConnectionStatus(false, "Max reached. Click RECONNECT to reset.", true)

        if runtimeState.reconnectBtn then
            runtimeState.reconnectBtn.Text = "RESET"
        end
    else
        updateConnectionStatus(
            false,
            "Attempt failed. Remaining " .. 3 - runtimeState.reconnectAttempts .. " attempts.",
            false
        )
    end

    return false
end

task.spawn(function()
    task.wait(1)
    runtimeState.createConnectionStatusDisplay()
    runtimeState.connectSocket()

    if runtimeState.isWebSocketSupported then
        updateConnectionStatus(
            runtimeState.isSocketConnected and runtimeState.isSocketAuthenticated,
            nil,
            false
        )
    else
        updateConnectionStatus(false, "WebSocket not available", true)
        showNotification("⚠️ Error", "WebSocket not available. Update your executor.", 5, true)
    end
end)



-- ============================================================
-- FUA8 FINDER GUI (Rich gold theme, block system, player lookup)
-- ============================================================
do
    local FUA8_SETTINGS_FILE = "ZL_Finder_Settings.json"
    local fua = {
        scale = 1,
        mainVisible = false,
        tab = "duels",
        search = "",
        gui = nil,
        main = nil,
        scaleObj = nil,
        eBtn = nil,
        settingsOpen = false,
    }
    runtimeState.fua8 = fua

    -- Permanently disable the old blue ZL Menu
    pcall(function()
        if runtimeState.reloadGui then
            runtimeState.reloadGui.Enabled = false
        end
    end)

    local function loadFuaSettings()
        pcall(function()
            if not (isfile and readfile) then return end
            if not isfile(FUA8_SETTINGS_FILE) then return end
            local raw = readfile(FUA8_SETTINGS_FILE)
            local data = HttpService:JSONDecode(raw)
            if type(data) ~= "table" then return end
            if tonumber(data.scale) then
                fua.scale = math.clamp(tonumber(data.scale), 0.4, 1.35)
            end
        end)
    end

    local function saveFuaSettings()
        pcall(function()
            if not writefile then return end
            writefile(FUA8_SETTINGS_FILE, HttpService:JSONEncode({
                scale = fua.scale,
            }))
        end)
    end

    loadFuaSettings()

    local function applyScale()
        if fua.scaleObj then
            local cam = workspace.CurrentCamera
            local vp = cam and cam.ViewportSize or Vector2.new(1280,720)
            local w = fua.main and fua.main.Size.X.Offset or 372
            local h = fua.main and fua.main.Size.Y.Offset or 520
            fua.scaleObj.Scale = math.min(fua.scale, math.max(0.1,(vp.X-24)/w), math.max(0.1,(vp.Y-24)/h))
        end
    end

    local function makeCorner(parent, r)
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, r or 10)
        c.Parent = parent
        return c
    end

    local function makeGoldStroke(parent, thickness, transparency)
        local s = Instance.new("UIStroke")
        s.Color = Color3.fromRGB(214, 174, 83)
        s.Thickness = thickness or 1.5
        s.Transparency = transparency or 0.25
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        s.Parent = parent
        return s
    end

    local function enableDrag(handle, target)
        local dragging, moved, start, origin = false, false, nil, nil
        handle.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                moved = false
                start = input.Position
                origin = target.Position
            end
        end)
        UserInputService.InputChanged:Connect(function(input)
            if not dragging then return end
            if input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch then
                local d = input.Position - start
                if d.Magnitude > 6 then moved = true end
                if moved then
                    target.Position = UDim2.new(
                        origin.X.Scale, origin.X.Offset + d.X,
                        origin.Y.Scale, origin.Y.Offset + d.Y
                    )
                end
            end
        end)
        UserInputService.InputEnded:Connect(function(input)
            if not dragging then return end
            if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                dragging = false
            end
        end)
    end

    -- ===== ONE small movable panel: Live + Fav + Block =====
    runtimeState._trackGui = nil
    runtimeState._trackToken = 0

    runtimeState.openTrackPanel = function()
        -- toggle off if already open
        if runtimeState._trackGui and runtimeState._trackGui.Parent then
            runtimeState._trackToken = (runtimeState._trackToken or 0) + 1
            pcall(function() runtimeState._trackGui:Destroy() end)
            runtimeState._trackGui = nil
            return
        end

        -- close any old big GUIs
        for _, name in ipairs({"FUA8PlayerLookup", "FUA8PlayersManager", "FUA8LiveChecker", "FUA8TrackPanel"}) do
            pcall(function()
                local g = game:GetService("CoreGui"):FindFirstChild(name)
                if g then g:Destroy() end
            end)
            pcall(function()
                if LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui") then
                    local g = LocalPlayer.PlayerGui:FindFirstChild(name)
                    if g then g:Destroy() end
                end
            end)
        end

        local gui = Instance.new("ScreenGui")
        gui.Name = "FUA8TrackPanel"
        gui.ResetOnSpawn = false
        gui.IgnoreGuiInset = true
        gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        pcall(function() gui.Parent = game:GetService("CoreGui") end)
        if not gui.Parent and LocalPlayer then
            pcall(function() gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end)
        end
        runtimeState._trackGui = gui
        runtimeState._trackToken = (runtimeState._trackToken or 0) + 1
        local token = runtimeState._trackToken

        local panel = Instance.new("Frame")
        panel.Name = "Panel"
        panel.Size = UDim2.new(0, 220, 0, 260)
        panel.Position = UDim2.new(0, 16, 0.35, 0)
        panel.BackgroundColor3 = Color3.fromRGB(7, 7, 8)
        panel.BorderSizePixel = 0
        panel.Active = true
        panel.Parent = gui
        makeCorner(panel, 12)
        makeGoldStroke(panel, 1.6, 0.22)

        -- header (drag)
        local header = Instance.new("Frame")
        header.Size = UDim2.new(1, 0, 0, 30)
        header.BackgroundTransparency = 1
        header.Parent = panel
        enableDrag(header, panel)

        local title = Instance.new("TextLabel")
        title.Size = UDim2.new(1, -70, 1, 0)
        title.Position = UDim2.new(0, 10, 0, 0)
        title.BackgroundTransparency = 1
        title.Text = "★ Track"
        title.TextColor3 = Color3.fromRGB(230, 200, 255)
        title.Font = Enum.Font.GothamBlack
        title.TextSize = 13
        title.TextXAlignment = Enum.TextXAlignment.Left
        title.Parent = header

        local liveCount = Instance.new("TextLabel")
        liveCount.Name = "LiveCount"
        liveCount.Size = UDim2.new(0, 24, 0, 18)
        liveCount.Position = UDim2.new(1, -62, 0.5, -10)
        liveCount.BackgroundColor3 = Color3.fromRGB(90, 50, 150)
        liveCount.Text = "0"
        liveCount.TextColor3 = Color3.fromRGB(255, 255, 255)
        liveCount.Font = Enum.Font.GothamBold
        liveCount.TextSize = 11
        liveCount.Parent = header
        makeCorner(liveCount, 5)

        local closeBtn = Instance.new("TextButton")
        closeBtn.Size = UDim2.new(0, 22, 0, 22)
        closeBtn.Position = UDim2.new(1, -30, 0.5, -12)
        closeBtn.BackgroundColor3 = Color3.fromRGB(140, 40, 45)
        closeBtn.Text = "X"
        closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        closeBtn.Font = Enum.Font.GothamBold
        closeBtn.TextSize = 12
        closeBtn.Parent = header
        makeCorner(closeBtn, 6)
        closeBtn.MouseButton1Click:Connect(function()
            runtimeState._trackToken = token + 1
            gui:Destroy()
            runtimeState._trackGui = nil
        end)

        -- tabs
        local tabBar = Instance.new("Frame")
        tabBar.Size = UDim2.new(1, -12, 0, 24)
        tabBar.Position = UDim2.new(0, 6, 0, 30)
        tabBar.BackgroundTransparency = 1
        tabBar.Parent = panel

        local function makeTab(text, x)
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(0.333, -4, 1, 0)
            b.Position = UDim2.new(x, 0, 0, 0)
            b.BackgroundColor3 = Color3.fromRGB(22, 21, 18)
            b.Text = text
            b.TextColor3 = Color3.fromRGB(240, 235, 255)
            b.Font = Enum.Font.GothamBold
            b.TextSize = 11
            b.Parent = tabBar
            makeCorner(b, 6)
            return b
        end
        local tabLive = makeTab("Live", 0)
        local tabFav = makeTab("Fav", 0.333)
        local tabBlock = makeTab("Block", 0.666)

        -- quick add row
        local addRow = Instance.new("Frame")
        addRow.Size = UDim2.new(1, -12, 0, 24)
        addRow.Position = UDim2.new(0, 6, 0, 56)
        addRow.BackgroundTransparency = 1
        addRow.Parent = panel

        local addBox = Instance.new("TextBox")
        addBox.Size = UDim2.new(1, -58, 1, 0)
        addBox.BackgroundColor3 = Color3.fromRGB(42, 38, 32)
        addBox.PlaceholderText = " username..."
        addBox.Text = ""
        addBox.TextColor3 = Color3.fromRGB(255, 250, 240)
        addBox.PlaceholderColor3 = Color3.fromRGB(130, 120, 100)
        addBox.Font = Enum.Font.Gotham
        addBox.TextSize = 12
        addBox.ClearTextOnFocus = false
        addBox.Parent = addRow
        makeCorner(addBox, 6)

        local addBtn = Instance.new("TextButton")
        addBtn.Size = UDim2.new(0, 52, 1, 0)
        addBtn.Position = UDim2.new(1, -52, 0, 0)
        addBtn.BackgroundColor3 = Color3.fromRGB(180, 130, 40)
        addBtn.Text = "ADD"
        addBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        addBtn.Font = Enum.Font.GothamBold
        addBtn.TextSize = 11
        addBtn.Parent = addRow
        makeCorner(addBtn, 6)

        -- list
        local scroll = Instance.new("ScrollingFrame")
        scroll.Size = UDim2.new(1, -10, 1, -86)
        scroll.Position = UDim2.new(0, 5, 0, 84)
        scroll.BackgroundTransparency = 1
        scroll.BorderSizePixel = 0
        scroll.ScrollBarThickness = 5
        scroll.ScrollBarImageColor3 = Color3.fromRGB(214, 174, 83)
        scroll.ScrollingDirection = Enum.ScrollingDirection.Y
        scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
        scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
        scroll.ClipsDescendants = true
        scroll.Parent = panel
        local lay = Instance.new("UIListLayout")
        lay.Padding = UDim.new(0, 3)
        lay.SortOrder = Enum.SortOrder.LayoutOrder
        lay.Parent = scroll
        local listPad = Instance.new("UIPadding")
        listPad.PaddingBottom = UDim.new(0, 6)
        listPad.Parent = scroll

        local currentTab = "live"
        local refreshing = false

        local function styleTabs()
            tabLive.BackgroundColor3 = currentTab == "live" and Color3.fromRGB(124, 86, 31) or Color3.fromRGB(50, 45, 40)
            tabFav.BackgroundColor3 = currentTab == "fav" and Color3.fromRGB(124, 86, 31) or Color3.fromRGB(50, 45, 40)
            tabBlock.BackgroundColor3 = currentTab == "block" and Color3.fromRGB(124, 86, 31) or Color3.fromRGB(50, 45, 40)
        end

        local function clearScroll()
            for _, c in ipairs(scroll:GetChildren()) do
                if c:IsA("Frame") or (c:IsA("TextLabel") and c.Name == "Empty") then
                    c:Destroy()
                end
            end
        end

        local function rowFrame()
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, 0, 0, 38)
            row.BackgroundColor3 = Color3.fromRGB(22, 21, 18)
            row.BorderSizePixel = 0
            makeCorner(row, 7)
            return row
        end

        local function refresh()
            if token ~= runtimeState._trackToken then return end
            if refreshing then return end
            refreshing = true
            styleTabs()
            clearScroll()

            if currentTab == "block" then
                local keys = {}
                for k, v in pairs(runtimeState.blockedPlayers or {}) do
                    if v then table.insert(keys, k) end
                end
                table.sort(keys)
                if #keys == 0 then
                    local empty = Instance.new("TextLabel")
                    empty.Name = "Empty"
                    empty.Size = UDim2.new(1, 0, 0, 36)
                    empty.BackgroundTransparency = 1
                    empty.Text = "No blocked players"
                    empty.TextColor3 = Color3.fromRGB(140, 130, 110)
                    empty.Font = Enum.Font.Gotham
                    empty.TextSize = 12
                    empty.Parent = scroll
                end
                for i, key in ipairs(keys) do
                    local row = rowFrame()
                    row.LayoutOrder = i
                    row.Parent = scroll
                    local nameL = Instance.new("TextLabel")
                    nameL.Size = UDim2.new(1, -70, 1, 0)
                    nameL.Position = UDim2.new(0, 8, 0, 0)
                    nameL.BackgroundTransparency = 1
                    nameL.Text = "🚫 " .. key
                    nameL.TextColor3 = Color3.fromRGB(255, 200, 190)
                    nameL.Font = Enum.Font.GothamBold
                    nameL.TextSize = 12
                    nameL.TextXAlignment = Enum.TextXAlignment.Left
                    nameL.Parent = row
                    local btn = Instance.new("TextButton")
                    btn.Size = UDim2.new(0, 60, 0, 24)
                    btn.Position = UDim2.new(1, -66, 0.5, -12)
                    btn.BackgroundColor3 = Color3.fromRGB(40, 100, 60)
                    btn.Text = "Unblock"
                    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
                    btn.Font = Enum.Font.GothamBold
                    btn.TextSize = 11
                    btn.Parent = row
                    makeCorner(btn, 5)
                    btn.MouseButton1Click:Connect(function()
                        runtimeState.unblockPlayer(key)
                        refresh()
                    end)
                end
                liveCount.Text = "—"
                refreshing = false
                return
            end

            -- fav / live share the same source list
            local list = {}
            for _, v in pairs(runtimeState.favoritedPlayers or {}) do
                table.insert(list, v)
            end
            table.sort(list, function(a, b) return (a.name or "") < (b.name or "") end)

            if #list == 0 then
                local empty = Instance.new("TextLabel")
                empty.Name = "Empty"
                empty.Size = UDim2.new(1, 0, 0, 50)
                empty.BackgroundTransparency = 1
                empty.Text = "No favorites yet\n★ Fav on a post or ADD above"
                empty.TextColor3 = Color3.fromRGB(140, 130, 110)
                empty.Font = Enum.Font.Gotham
                empty.TextSize = 12
                empty.TextWrapped = true
                empty.Parent = scroll
                liveCount.Text = "0"
                refreshing = false
                return
            end

            local inCount = 0
            for i, entry in ipairs(list) do
                local row = rowFrame()
                row.LayoutOrder = i
                row.Parent = scroll

                local nameL = Instance.new("TextLabel")
                nameL.Size = UDim2.new(1, -66, 0, 18)
                nameL.Position = UDim2.new(0, 8, 0, 3)
                nameL.BackgroundTransparency = 1
                nameL.Text = entry.name or "?"
                nameL.TextColor3 = Color3.fromRGB(255, 255, 255)
                nameL.Font = Enum.Font.GothamBold
                nameL.TextSize = 12
                nameL.TextXAlignment = Enum.TextXAlignment.Left
                nameL.Parent = row

                local statusL = Instance.new("TextLabel")
                statusL.Size = UDim2.new(1, -66, 0, 16)
                statusL.Position = UDim2.new(0, 8, 0, 22)
                statusL.BackgroundTransparency = 1
                statusL.Text = currentTab == "live" and "..." or "Favorited"
                statusL.TextColor3 = Color3.fromRGB(160, 150, 130)
                statusL.Font = Enum.Font.Gotham
                statusL.TextSize = 10
                statusL.TextXAlignment = Enum.TextXAlignment.Left
                statusL.Parent = row

                if currentTab == "fav" then
                    local rm = Instance.new("TextButton")
                    rm.Size = UDim2.new(0, 56, 0, 24)
                    rm.Position = UDim2.new(1, -62, 0.5, -12)
                    rm.BackgroundColor3 = Color3.fromRGB(90, 50, 40)
                    rm.Text = "Remove"
                    rm.TextColor3 = Color3.fromRGB(255, 220, 200)
                    rm.Font = Enum.Font.GothamBold
                    rm.TextSize = 11
                    rm.Parent = row
                    makeCorner(rm, 5)
                    rm.MouseButton1Click:Connect(function()
                        runtimeState.unfavoritePlayer(entry.name)
                        refresh()
                    end)
                else
                    -- show cached status instantly (no network on paint)
                    local cached = entry.userId and runtimeState._presenceCache[entry.userId]
                    if cached then
                        statusL.Text = cached.statusText or "..."
                        statusL.TextColor3 = cached.inBrainrot and Color3.fromRGB(100, 220, 120) or Color3.fromRGB(160, 150, 130)
                    else
                        statusL.Text = "Tap Check"
                    end

                    local duelBtn = Instance.new("TextButton")
                    duelBtn.Size = UDim2.new(0, 40, 0, 22)
                    duelBtn.Position = UDim2.new(1, -102, 0.5, -11)
                    duelBtn.BackgroundColor3 = Color3.fromRGB(160, 45, 50)
                    duelBtn.Text = "Duel"
                    duelBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                    duelBtn.Font = Enum.Font.GothamBold
                    duelBtn.TextSize = 10
                    duelBtn.Parent = row
                    makeCorner(duelBtn, 5)
                    duelBtn.MouseButton1Click:Connect(function()
                        pcall(function()
                            showInvitePopup(entry.name, entry.userId, false)
                        end)
                    end)

                    local chk = Instance.new("TextButton")
                    chk.Size = UDim2.new(0, 48, 0, 22)
                    chk.Position = UDim2.new(1, -58, 0.5, -11)
                    chk.BackgroundColor3 = Color3.fromRGB(70, 60, 40)
                    chk.Text = "Check"
                    chk.TextColor3 = Color3.fromRGB(255, 230, 180)
                    chk.Font = Enum.Font.GothamBold
                    chk.TextSize = 10
                    chk.Parent = row
                    makeCorner(chk, 5)

                    local function doStatus(force)
                        -- only updates THIS row — never rebuilds list
                        if chk:GetAttribute("Busy") then return end
                        chk:SetAttribute("Busy", true)
                        chk.Text = "..."
                        task.spawn(function()
                            local uid = entry.userId
                            if not uid then
                                local id, exact = runtimeState.resolveUsernameToId(entry.name)
                                if id then
                                    uid = id
                                    entry.userId = id
                                    if exact then entry.name = exact end
                                    local key = string.lower(entry.name)
                                    runtimeState.favoritedPlayers[key] = entry
                                    -- defer disk write
                                    task.defer(function() runtimeState.saveFavoritedPlayers() end)
                                end
                            end
                            if not uid then
                                statusL.Text = "Not found"
                                chk.Text = "Check"
                                chk:SetAttribute("Busy", false)
                                return
                            end
                            local st, inB = runtimeState.getPlayerPresence(uid, force)
                            if statusL and statusL.Parent then
                                statusL.Text = st
                                statusL.TextColor3 = inB and Color3.fromRGB(100, 220, 120) or Color3.fromRGB(160, 150, 130)
                            end
                            if chk and chk.Parent then
                                chk.Text = "Check"
                                chk:SetAttribute("Busy", false)
                            end
                            -- bump live counter from cache
                            local c = 0
                            for _, e in pairs(runtimeState.favoritedPlayers or {}) do
                                local u = e.userId
                                local ch = u and runtimeState._presenceCache[u]
                                if ch and ch.inBrainrot then c = c + 1 end
                            end
                            if liveCount and liveCount.Parent then
                                liveCount.Text = tostring(c)
                            end
                        end)
                    end
                    chk.MouseButton1Click:Connect(function() doStatus(true) end)
                    -- staggered background resolve only if no userId yet (not all at once)
                    if not entry.userId then
                        task.delay(0.05 * i, function()
                            if token ~= runtimeState._trackToken then return end
                            task.spawn(function()
                                local id, exact = runtimeState.resolveUsernameToId(entry.name)
                                if id then
                                    entry.userId = id
                                    if exact then entry.name = exact end
                                    runtimeState.favoritedPlayers[string.lower(entry.name)] = entry
                                end
                            end)
                        end)
                    end
                end
            end

            -- update live counter from cache shortly after
            task.delay(1.0, function()
                if token ~= runtimeState._trackToken then return end
                local c = 0
                for _, entry in ipairs(list) do
                    local uid = entry.userId
                    if uid then
                        local cached = runtimeState._presenceCache[uid]
                        if cached and cached.inBrainrot then c = c + 1 end
                    end
                end
                liveCount.Text = tostring(c)
            end)
            refreshing = false
        end

        runtimeState._refreshTrackPanel = refresh

        tabLive.MouseButton1Click:Connect(function() currentTab = "live"; refresh() end)
        tabFav.MouseButton1Click:Connect(function() currentTab = "fav"; refresh() end)
        tabBlock.MouseButton1Click:Connect(function() currentTab = "block"; refresh() end)

        addBtn.MouseButton1Click:Connect(function()
            local name = string.gsub(addBox.Text or "", "^%s*(.-)%s*$", "%1")
            if name == "" then return end
            if addBtn:GetAttribute("Busy") then return end
            addBtn:SetAttribute("Busy", true)
            addBtn.Text = "..."
            -- favorite immediately with name only (no freeze), resolve id in background
            runtimeState.favoritePlayer(name, nil)
            addBox.Text = ""
            currentTab = "live"
            refresh() -- local list only; presence not forced
            task.spawn(function()
                local id, exact = runtimeState.resolveUsernameToId(name)
                if id then
                    local key = string.lower(exact or name)
                    local entry = runtimeState.favoritedPlayers[key] or runtimeState.favoritedPlayers[string.lower(name)]
                    if entry then
                        entry.userId = id
                        entry.name = exact or name
                        runtimeState.favoritedPlayers[key] = entry
                        if string.lower(name) ~= key then
                            runtimeState.favoritedPlayers[string.lower(name)] = nil
                        end
                        runtimeState.saveFavoritedPlayers()
                    end
                end
                if addBtn and addBtn.Parent then
                    addBtn.Text = "ADD"
                    addBtn:SetAttribute("Busy", false)
                end
            end)
        end)

        refresh()

        -- auto soft-refresh live statuses every 45s
        task.spawn(function()
            while token == runtimeState._trackToken and gui.Parent do
                task.wait(45)
                if token == runtimeState._trackToken and gui.Parent and currentTab == "live" then
                    refresh()
                end
            end
        end)
    end

    -- backward-compatible aliases (settings / old calls)
    runtimeState.openPlayerLookupGui = runtimeState.openTrackPanel
    runtimeState.openPlayersManager = runtimeState.openTrackPanel
    runtimeState.openLiveOnlineChecker = runtimeState.openTrackPanel

    -- PEPSI presentation helpers; original finder handlers remain below.
    local P = {
        Accent = Color3.fromRGB(214, 174, 83), Blue = Color3.fromRGB(124, 86, 31),
        Bg = Color3.fromRGB(7, 7, 8), Panel = Color3.fromRGB(13, 13, 14),
        Element = Color3.fromRGB(22, 21, 18), Hover = Color3.fromRGB(35, 31, 23),
        Stroke = Color3.fromRGB(61, 51, 32), Text = Color3.fromRGB(247, 239, 220),
        Muted = Color3.fromRGB(163, 155, 137),
        Title = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy),
        Bold = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold),
        Medium = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium),
    }
    local function ui(class, parent, props, radius)
        local o = Instance.new(class)
        if o:IsA("GuiObject") then o.BorderSizePixel = 0 end
        if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then
            o.FontFace = P.Medium; o.TextSize = 12; o.TextColor3 = P.Text
        end
        for k, v in pairs(props or {}) do o[k] = v end
        if radius then makeCorner(o, radius) end
        o.Parent = parent
        return o
    end
    local function edge(o, color, thickness)
        return ui("UIStroke", o, {Color = color or P.Stroke, Thickness = thickness or 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border})
    end
    local function pepsiGradient(o)
        return ui("UIGradient", o, {Rotation = 45, Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, P.Accent), ColorSequenceKeypoint.new(0.5, Color3.new(1,1,1)),
            ColorSequenceKeypoint.new(1, P.Blue)})})
    end
    local function hover(b)
        b.AutoButtonColor = false
        b.MouseEnter:Connect(function()
            TweenService:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = P.Hover}):Play()
        end)
        b.MouseLeave:Connect(function()
            TweenService:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = P.Element}):Play()
        end)
    end


    local function createExactPepsiShell(gui)
        gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        local SoundService = game:GetService("SoundService")
        local ACC, BG, BG_DARK = Color3.fromRGB(214,174,83), Color3.fromRGB(7,7,8), Color3.fromRGB(22,21,18)
        local CARD, CARD2 = Color3.fromRGB(13,13,14), Color3.fromRGB(35,31,23)
        local WHITE, DIM = Color3.fromRGB(247,239,220), Color3.fromRGB(163,155,137)
        local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
        local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280,720)
        local isTablet = isMobile and math.min(vp.X,vp.Y) >= 700
        local DEVICE_UI_SCALE = isMobile and (isTablet and 0.9 or 0.8) or 1
        local destroyed = false
        local connections = {}
        local function hubStale() return destroyed or runtimeState._unloading == true end
        local function trackRender(fn)
            local c = RunService.RenderStepped:Connect(fn); table.insert(connections,c); return c
        end
        local function trackInput(fn)
            local c = UserInputService.InputChanged:Connect(fn); table.insert(connections,c); return c
        end
        local outer, innerPanel, panelPop
local hdr, hdrBanner, xb, tabBar, contentArea, bgImg
local hdrWordmark = {}
local reopenBtn
local _hubAnimToken = 0
local _hubShown = false
local tabButtons = {}
local tabPages = {}
local currentTab = "Speed"
local PW, PH = 320, 520

local PepsiUI = {
    refreshers = {}, pages = {}, tabOrder = {}, tabIndex = {},
    seq = setmetatable({}, { __mode = "k" }), seqN = 0,
    adopted = setmetatable({}, { __mode = "k" }),
    sealed = false, TAB_COUNT = 4,
}

do
    local U = PepsiUI
    local GuiService = game:GetService("GuiService")
    local Debris = game:GetService("Debris")

    U.Theme = {
        Accent  = ACC,
        Blue    = Color3.fromRGB(124, 86, 31),
        Bg      = BG,
        Panel   = CARD,
        Element = BG_DARK,
        Hover   = CARD2,
        Stroke  = Color3.fromRGB(61, 51, 32),
        Text    = WHITE,
        SubText = DIM,
        Muted   = Color3.fromRGB(124, 115, 96),
    }
    local GOTHAM = "rbxasset://fonts/families/GothamSSm.json"
    local MONTSERRAT = "rbxasset://fonts/families/Montserrat.json"
    U.Fonts = {
        Title   = Font.new(MONTSERRAT, Enum.FontWeight.Heavy),
        Bold    = Font.new(GOTHAM, Enum.FontWeight.Bold),
        Medium  = Font.new(GOTHAM, Enum.FontWeight.Medium),
        Regular = Font.new(GOTHAM, Enum.FontWeight.Regular),
    }
    U.LOGO = runtimeState.zlLogoAsset or ""

    -- Sidebar + single column. Phones get an icon-only sidebar.
    do
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        U.compact = isMobile and not isTablet
        -- portrait window: narrow and tall, tabs as an icon strip
        U.rail = true
        if U.compact then
            local h = math.floor(vp.Y / math.max(DEVICE_UI_SCALE, 0.1)) - 30
            U.WINDOW = Vector2.new(340, math.clamp(h, 300, 440))
        else
            U.WINDOW = Vector2.new(372, 520)
        end
        U.SIDEBAR = 0
        U.COLS = 1
        U.COL_W = U.WINDOW.X - U.SIDEBAR - 32
        U.ROW_W = U.COL_W - 12
        PW, PH = U.ROW_W + 24, U.WINDOW.Y
    end

    U.TAB_INFO = {
        Speed    = "Speed presets, carry and auto path",
        Combat   = "Movement, aimbot, steal and counters",
        Visual   = "Sky, ESP, cosmetics and crosshair",
        Keys     = "Bind any action to any key or button",
        Config   = "Share your setup with a PEPSI- key",
        Settings = "Theme, interface and tool windows",
    }
    U.DEFAULT_SECTION = { Settings = "Tools" }

    function U.new(class, props, children)
        local inst = Instance.new(class)
        local parent
        for k, v in pairs(props or {}) do
            if k == "Parent" then parent = v else inst[k] = v end
        end
        for _, c in ipairs(children or {}) do c.Parent = inst end
        if parent then inst.Parent = parent end
        return inst
    end

    function U.text(props, children)
        if props.BackgroundTransparency == nil then props.BackgroundTransparency = 1 end
        props.TextColor3 = props.TextColor3 or U.Theme.Text
        props.FontFace = props.FontFace or U.Fonts.Medium
        props.TextSize = props.TextSize or 13
        props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
        local class = props.Class or "TextLabel"
        props.Class = nil
        return U.new(class, props, children)
    end

    function U.corner(r) return U.new("UICorner", { CornerRadius = UDim.new(0, r or 8) }) end

    function U.stroke(color, thickness, transparency)
        return U.new("UIStroke", {
            Color = color, Thickness = thickness or 1, Transparency = transparency or 0,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        })
    end

    function U.padding(t, b, l, r)
        return U.new("UIPadding", {
            PaddingTop = UDim.new(0, t), PaddingBottom = UDim.new(0, b or t),
            PaddingLeft = UDim.new(0, l or t), PaddingRight = UDim.new(0, r or l or t),
        })
    end

    function U.list(pad, horizontal)
        return U.new("UIListLayout", {
            Padding = UDim.new(0, pad or 0), SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical,
        })
    end

    function U.tween(inst, time, props, style, dir)
        local tw = TweenService:Create(inst, TweenInfo.new(time, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
        tw:Play()
        return tw
    end

    function U.lighter(c, a) return c:Lerp(Color3.new(1, 1, 1), a or 0.3) end
    function U.darker(c, a) return c:Lerp(Color3.new(0, 0, 0), a or 0.4) end

    -- Soft glow from stacked rounded frames; returns the CanvasGroup and a recolor fn.
    function U.glow(o)
        local layers, spread = o.Layers or 8, o.Spread or 3
        local pad = layers * spread
        local group = U.new("CanvasGroup", {
            Name = o.Name or "PepsiGlow", BackgroundTransparency = 1,
            Size = o.Size + UDim2.fromOffset(pad * 2, pad * 2),
            Position = o.Position or UDim2.fromScale(0.5, 0.5), AnchorPoint = o.AnchorPoint or Vector2.new(0.5, 0.5),
            ZIndex = o.ZIndex or 0, Parent = o.Parent,
        })
        local frames = {}
        local alpha = 1 - (o.Intensity or 0.4) / layers
        for i = layers, 1, -1 do
            local grow = i * spread
            frames[#frames + 1] = U.new("Frame", {
                Size = UDim2.new(1, -pad * 2 + grow * 2, 1, -pad * 2 + grow * 2),
                Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = o.Color or Color3.new(0, 0, 0), BackgroundTransparency = alpha,
                BorderSizePixel = 0, Parent = group,
            }, { U.corner((o.Radius or 0) + grow) })
        end
        return group, function(c)
            for _, f in ipairs(frames) do f.BackgroundColor3 = c end
        end
    end

    function U.onAccent(fn)
        table.insert(U.refreshers, fn)
        pcall(fn)
    end

    function U.refreshAccent()
        U.Theme.Accent = runtimeState._PepsiccAccent or ACC
        for _, fn in ipairs(U.refreshers) do pcall(fn) end
    end

    -- Mouse position in this ScreenGui's coordinate space.
    function U.mouse()
        local m = UserInputService:GetMouseLocation()
        if gui.IgnoreGuiInset then return m end
        local ok, inset = pcall(function() return GuiService:GetGuiInset() end)
        return ok and (m - inset) or m
    end

    function U.scale()
        local s = 1
        local us = outer and outer:FindFirstChildOfClass("UIScale")
        if us then s = s * us.Scale end
        if panelPop then s = s * panelPop.Scale end
        return math.max(s, 0.01)
    end

    -- UI click sound, picked in Settings > Click Sound
    U.CLICK_SOUNDS = {
        Soft   = "rbxasset://sounds/clickfast.wav",
        Switch = "rbxasset://sounds/switch.wav",
        Button = "rbxasset://sounds/button.wav",
        Off    = "",
    }
    U.CLICK_ORDER = { "Soft", "Switch", "Button", "Off" }
    if not U.CLICK_SOUNDS[tostring(runtimeState._PepsiccClickSound)] then runtimeState._PepsiccClickSound = "Soft" end
    local clickSound = U.new("Sound", {
        Name = "PepsiClick", SoundId = U.CLICK_SOUNDS.Soft, Volume = 0.4, Parent = gui,
    })
    function U.playClick(pitch)
        local name = tostring(runtimeState._PepsiccClickSound or "Soft")
        if name == "Off" or runtimeState._PepsiccUISounds == false then return end
        local id = U.CLICK_SOUNDS[name] or U.CLICK_SOUNDS.Soft
        if clickSound.SoundId ~= id then clickSound.SoundId = id end
        clickSound.PlaybackSpeed = 1 + ((pitch or 1) - 1) * 0.5
        pcall(function() SoundService:PlayLocalSound(clickSound) end)
    end

    -- Soda fizz: little bubbles popping out of a GuiObject.
    function U.fizz(target, count)
        if not (target and target.Parent) then return end
        local c = target.AbsolutePosition + target.AbsoluteSize / 2
        for _ = 1, count or 6 do
            local s = math.random(3, 6)
            local b = U.new("Frame", {
                Name = "PepsiFizz", Size = UDim2.fromOffset(s, s), AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(c.X + math.random(-8, 8), c.Y + math.random(-4, 4)),
                BackgroundColor3 = math.random() < 0.6 and U.Theme.Accent or Color3.new(1, 1, 1),
                BackgroundTransparency = 0.2, BorderSizePixel = 0, ZIndex = 60, Parent = gui,
            }, { U.corner(s) })
            local life = 0.5 + math.random() * 0.4
            U.tween(b, life, {
                Position = UDim2.fromOffset(c.X + math.random(-14, 14), c.Y - math.random(18, 40)),
                BackgroundTransparency = 1, Size = UDim2.fromOffset(s * 0.4, s * 0.4),
            }, Enum.EasingStyle.Quad)
            Debris:AddItem(b, life + 0.05)
        end
    end

    -- Click ripple expanding from the cursor inside `parent`.
    function U.ripple(parent, color)
        U.playClick(1 + math.random() * 0.12)
        if not (parent and parent.Parent) then return end
        -- small buttons would let the circle spill outside them
        if parent:IsA("GuiButton") then parent.ClipsDescendants = true end
        local s = U.scale()
        local rel = (U.mouse() - parent.AbsolutePosition) / s
        local size = math.max(parent.AbsoluteSize.X, parent.AbsoluteSize.Y) / s * 2.2
        local r = U.new("Frame", {
            Name = "PepsiRipple", Size = UDim2.fromOffset(0, 0), Position = UDim2.fromOffset(rel.X, rel.Y),
            AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = color or Color3.new(1, 1, 1),
            BackgroundTransparency = 0.75, BorderSizePixel = 0, ZIndex = 3, Parent = parent,
        }, { U.corner(1000) })
        U.tween(r, 0.55, { Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1 })
        Debris:AddItem(r, 0.6)
    end

    -- Two-bar chevron (the ▾ glyph is missing from Gotham).
    function U.chevron(parent, color, z)
        local holder = U.new("Frame", {
            Name = "Chevron", Size = UDim2.fromOffset(12, 12), Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, ZIndex = z or 20, Parent = parent,
        })
        for _, side in ipairs({ -1, 1 }) do
            U.new("Frame", {
                Size = UDim2.fromOffset(7, 2), Position = UDim2.new(0.5, side * 2.2, 0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0.5), Rotation = -side * 45,
                BackgroundColor3 = color or U.Theme.SubText, BorderSizePixel = 0, ZIndex = z or 20, Parent = holder,
            }, { U.corner(1) })
        end
        return holder
    end

    -- Vector icons drawn from frames, so they look the same on every device
    -- (unicode symbols like ◐ ⌘ ⤓ render as empty boxes in Roblox fonts).
    -- `holder` is a TextLabel/TextButton: the drawing follows its TextColor3 and
    -- TextTransparency, so existing colour tweens keep working.
    function U.drawIcon(holder, kind)
        if not (holder and holder:IsA("GuiObject")) then return end
        pcall(function() holder.Text = "" end)
        local old = holder:FindFirstChild("PepsiIcon")
        if old then old:Destroy() end
        local z = holder.ZIndex + 1
        local box = Instance.new("Frame")
        box.Name = "PepsiIcon"
        box.BackgroundTransparency = 1
        box.AnchorPoint = Vector2.new(0.5, 0.5)
        box.Position = UDim2.fromScale(0.5, 0.5)
        box.SizeConstraint = Enum.SizeConstraint.RelativeYY
        box.Size = UDim2.fromScale(0.86, 0.86)
        box.ZIndex = z
        box.Parent = holder
        local fills, strokes = {}, {}
        local function grp(cx, cy, size, rot)
            local g = Instance.new("Frame")
            g.BackgroundTransparency = 1
            g.AnchorPoint = Vector2.new(0.5, 0.5)
            g.Position = UDim2.fromScale(cx, cy)
            g.Size = UDim2.fromScale(size, size)
            g.Rotation = rot or 0
            g.ZIndex = z
            g.Parent = box
            return g
        end
        local function bar(p, cx, cy, w, h, rot, round, zz)
            local f = Instance.new("Frame")
            f.BorderSizePixel = 0
            f.AnchorPoint = Vector2.new(0.5, 0.5)
            f.Position = UDim2.fromScale(cx, cy)
            f.Size = UDim2.fromScale(w, h)
            f.Rotation = rot or 0
            f.ZIndex = zz or z
            local c = Instance.new("UICorner")
            c.CornerRadius = round and UDim.new(1, 0) or UDim.new(0.5, 0)
            c.Parent = f
            f.Parent = p
            fills[#fills + 1] = f
            return f, c
        end
        local function ring(p, cx, cy, w, h, radius, zz)
            local f = Instance.new("Frame")
            f.BackgroundTransparency = 1
            f.AnchorPoint = Vector2.new(0.5, 0.5)
            f.Position = UDim2.fromScale(cx, cy)
            f.Size = UDim2.fromScale(w, h)
            f.ZIndex = zz or z
            local c = Instance.new("UICorner")
            c.CornerRadius = radius or UDim.new(1, 0)
            c.Parent = f
            local st = Instance.new("UIStroke")
            st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            st.Parent = f
            f.Parent = p
            strokes[#strokes + 1] = st
            return f
        end
        -- chevron pointing right inside `p` (rotate the group for other directions)
        local function chev(p, cx, L, th)
            local d = L / (2 * math.sqrt(2))
            bar(p, cx - d / 2, 0.5 - d, L, th, 45)
            bar(p, cx - d / 2, 0.5 + d, L, th, -45)
        end
        local function chevAt(cx, cy, size, rot, th)
            chev(grp(cx, cy, size, rot), 0.5, 0.78, th / size)
        end
        local T = 0.13
        if kind == "speed" or kind == "carry" then
            chevAt(0.36, 0.5, 0.56, 0, T)
            chevAt(0.66, 0.5, 0.56, 0, T)
        elseif kind == "right" then
            chevAt(0.55, 0.5, 0.78, 0, T * 1.15)
        elseif kind == "left" then
            chevAt(0.45, 0.5, 0.78, 180, T * 1.15)
        elseif kind == "up" then
            chevAt(0.5, 0.56, 0.7, -90, T)
        elseif kind == "down" then
            chevAt(0.5, 0.44, 0.7, 90, T)
        elseif kind == "combat" or kind == "close" then
            bar(box, 0.5, 0.5, 0.82, T, 45)
            bar(box, 0.5, 0.5, 0.82, T, -45)
        elseif kind == "visual" then
            ring(box, 0.5, 0.5, 0.92, 0.56)
            bar(box, 0.5, 0.5, 0.26, 0.26, 0, true)
        elseif kind == "keys" then
            ring(box, 0.5, 0.5, 0.8, 0.8, UDim.new(0.25, 0))
            bar(box, 0.5, 0.64, 0.38, 0.1)
            bar(box, 0.34, 0.38, 0.1, 0.1, 0, true)
            bar(box, 0.5, 0.38, 0.1, 0.1, 0, true)
            bar(box, 0.66, 0.38, 0.1, 0.1, 0, true)
        elseif kind == "config" then
            bar(box, 0.32, 0.6, T, 0.56)
            chevAt(0.32, 0.3, 0.44, -90, T)
            bar(box, 0.68, 0.4, T, 0.56)
            chevAt(0.68, 0.7, 0.44, 90, T)
        elseif kind == "settings" then
            local knobs = { 0.32, 0.68, 0.46 }
            for i, y in ipairs({ 0.2, 0.5, 0.8 }) do
                bar(box, 0.5, y, 0.86, 0.09)
                bar(box, knobs[i], y, 0.24, 0.24, 0, true)
            end
        elseif kind == "tpdown" then
            bar(box, 0.5, 0.32, T, 0.46)
            chevAt(0.5, 0.56, 0.5, 90, T)
            bar(box, 0.5, 0.9, 0.74, T)
        elseif kind == "layers" then
            bar(box, 0.5, 0.24, 0.82, T)
            bar(box, 0.5, 0.5, 0.62, T)
            bar(box, 0.5, 0.76, 0.42, T)
        elseif kind == "drop" then
            chevAt(0.5, 0.34, 0.6, 90, T)
            chevAt(0.5, 0.66, 0.6, 90, T)
        elseif kind == "crosshair" then
            ring(box, 0.5, 0.5, 0.62, 0.62)
            bar(box, 0.5, 0.08, T, 0.22)
            bar(box, 0.5, 0.92, T, 0.22)
            bar(box, 0.08, 0.5, 0.22, T)
            bar(box, 0.92, 0.5, 0.22, T)
            bar(box, 0.5, 0.5, 0.16, 0.16, 0, true)
        elseif kind == "gauge" then
            ring(box, 0.5, 0.55, 0.86, 0.86)
            bar(box, 0.62, 0.43, 0.38, T, -40)
            bar(box, 0.5, 0.55, 0.2, 0.2, 0, true)
        elseif kind == "lock" or kind == "unlock" then
            ring(box, kind == "lock" and 0.5 or 0.66, kind == "lock" and 0.36 or 0.28, 0.46, 0.56)
            local body, bc = bar(box, 0.5, 0.68, 0.7, 0.48, 0, false, z + 1)
            bc.CornerRadius = UDim.new(0.2, 0)
        else
            bar(box, 0.5, 0.5, 0.3, 0.3, 0, true)
        end
        local function paint()
            local c, t = Color3.new(1, 1, 1), 0
            pcall(function() c, t = holder.TextColor3, holder.TextTransparency end)
            for _, f in ipairs(fills) do f.BackgroundColor3 = c; f.BackgroundTransparency = t end
            for _, st in ipairs(strokes) do st.Color = c; st.Transparency = t end
        end
        local function thick()
            local px = box.AbsoluteSize.Y
            for _, st in ipairs(strokes) do st.Thickness = math.max(1.2, px * 0.11) end
        end
        paint()
        thick()
        -- redrawing the same holder (e.g. lock <-> unlock) drops the old hooks
        U._iconConns = U._iconConns or setmetatable({}, { __mode = "k" })
        for _, c in ipairs(U._iconConns[holder] or {}) do c:Disconnect() end
        U._iconConns[holder] = {
            holder:GetPropertyChangedSignal("TextColor3"):Connect(paint),
            holder:GetPropertyChangedSignal("TextTransparency"):Connect(paint),
        }
        box:GetPropertyChangedSignal("AbsoluteSize"):Connect(thick)
        return box
    end
    runtimeState._PepsiDrawIcon = U.drawIcon

    -- Shared look for the tool windows (Ping Lagger, Anti Bat, Bypass):
    -- hub colours, Pepsi fonts, a comet outline, header glow, soft shadow,
    -- no wallpaper images, and a pop when the window opens.
    do
        local skinned = {}
        local OLD = {
            accent = { Color3.fromRGB(214, 174, 83), Color3.fromRGB(88, 48, 128), Color3.fromRGB(0, 57, 166) },
            panel  = { Color3.fromRGB(18, 18, 18), Color3.fromRGB(25, 25, 25), Color3.fromRGB(12, 12, 12), Color3.fromRGB(14, 12, 18), Color3.fromRGB(22, 14, 28) },
            hover  = { Color3.fromRGB(28, 28, 34), Color3.fromRGB(30, 30, 30), Color3.fromRGB(40, 40, 40) },
            stroke = { Color3.fromRGB(40, 40, 48) },
            bg     = { Color3.fromRGB(8, 8, 8), Color3.fromRGB(0, 0, 0) },
        }
        local function near(a, b)
            return math.abs(a.R - b.R) < 0.01 and math.abs(a.G - b.G) < 0.01 and math.abs(a.B - b.B) < 0.01
        end
        local function classify(c)
            for kind, list in pairs(OLD) do
                for _, o in ipairs(list) do if near(c, o) then return kind end end
            end
        end
        local function themed(kind)
            local T = U.Theme
            if kind == "accent" then return T.Accent end
            if kind == "panel" then return T.Panel end
            if kind == "hover" then return T.Hover end
            if kind == "stroke" then return T.Stroke end
            if kind == "bg" then return T.Bg end
        end
        local FONT_MAP = {
            [Enum.Font.GothamBlack] = "Title", [Enum.Font.GothamBold] = "Bold",
            [Enum.Font.GothamSemibold] = "Bold", [Enum.Font.GothamMedium] = "Medium", [Enum.Font.Gotham] = "Medium",
        }
        local function isWallpaper(d)
            if not d:IsA("ImageLabel") then return false end
            local n = d.Name
            return n == "Background" or n == "BG" or n == "BGTransition" or n == "PepsiBackground"
        end

        -- remember which properties held an old palette colour so theme changes repaint them
        local function retint(entry)
            for _, p in ipairs(entry.paints) do
                if p.inst.Parent then pcall(function() p.inst[p.prop] = themed(p.kind) end) end
            end
        end
        local function scan(entry, d)
            if isWallpaper(d) then
                d.Visible = false
                d:GetPropertyChangedSignal("Visible"):Connect(function() if d.Visible then d.Visible = false end end)
                return
            end
            if d.Name == "BackgroundPicker" then d.Visible = false; return end
            local props = {}
            if d:IsA("GuiObject") then props[#props + 1] = "BackgroundColor3" end
            if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
                props[#props + 1] = "TextColor3"
                local f = FONT_MAP[d.Font]
                if f then pcall(function() d.FontFace = U.Fonts[f] end) end
            end
            if d:IsA("UIStroke") then props[#props + 1] = "Color" end
            for _, prop in ipairs(props) do
                local ok, c = pcall(function() return d[prop] end)
                local kind = ok and typeof(c) == "Color3" and classify(c)
                -- only frames get the bg swap; black text/strokes stay black
                if kind == "bg" and not (prop == "BackgroundColor3" and d:IsA("Frame")) then kind = nil end
                if kind then
                    entry.paints[#entry.paints + 1] = { inst = d, prop = prop, kind = kind }
                    pcall(function() d[prop] = themed(kind) end)
                    -- the panel's own tweens write the old colours back; translate them on the fly
                    d:GetPropertyChangedSignal(prop):Connect(function()
                        local now = d[prop]
                        local k2 = classify(now)
                        if k2 and k2 ~= "bg" then d[prop] = themed(k2) end
                    end)
                end
            end
        end

        function U.skinPanel(root, opts)
            if not (root and root:IsA("GuiObject")) or skinned[root] then return end
            opts = opts or {}
            local entry = { root = root, paints = {} }
            skinned[root] = entry
            local T = U.Theme
            local radius = opts.radius or 16

            root.BackgroundColor3 = T.Bg
            root.BackgroundTransparency = 0
            local rc = root:FindFirstChildOfClass("UICorner") or U.new("UICorner", { Parent = root })
            rc.CornerRadius = UDim.new(0, radius)
            U.new("UIGradient", { Name = "PepsiSkinLight", Rotation = 90, Parent = root,
                Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(200, 200, 210)) })

            for _, d in ipairs(root:GetDescendants()) do scan(entry, d) end
            root.DescendantAdded:Connect(function(d) task.defer(scan, entry, d) end)

            -- comet outline
            local st = root:FindFirstChildOfClass("UIStroke") or U.new("UIStroke", { Parent = root })
            st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            st.Color = Color3.new(1, 1, 1)
            st.Thickness = 1.5
            st.Transparency = 0
            st.Changed:Connect(function(p)
                if p == "Color" and st.Color ~= Color3.new(1, 1, 1) then st.Color = Color3.new(1, 1, 1) end
                if p == "Transparency" and st.Transparency ~= 0 then st.Transparency = 0 end
            end)
            entry.comet = U.new("UIGradient", {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.75), NumberSequenceKeypoint.new(0.42, 0.55),
                    NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.58, 0.55), NumberSequenceKeypoint.new(1, 0.75),
                }),
                Parent = st,
            })

            -- accent glow across the top
            entry.wash = U.new("Frame", {
                Name = "PepsiSkinWash", Size = UDim2.new(1, 0, 0, opts.washH or 70), BackgroundColor3 = T.Accent,
                BorderSizePixel = 0, ZIndex = 1, Parent = root,
            }, {
                U.new("UICorner", { CornerRadius = UDim.new(0, radius) }),
                U.new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.8), NumberSequenceKeypoint.new(0.7, 0.95), NumberSequenceKeypoint.new(1, 1) }) }),
            })

            -- soft shadow behind the window (a sibling, so ClipsDescendants can't cut it)
            local glow, recolor = U.glow({
                Name = "PepsiSkinShadow", Parent = root.Parent, Size = UDim2.fromOffset(10, 10),
                Radius = radius, Layers = 8, Spread = 3, Intensity = 0.45, ZIndex = math.max(0, root.ZIndex - 1),
            })
            entry.glow, entry.recolor = glow, recolor
            glow.AnchorPoint = Vector2.new(0.5, 0.5)

            -- title text in caps
            if opts.title and opts.title:IsA("TextLabel") then
                opts.title.Text = string.upper(opts.title.Text)
                pcall(function() opts.title.FontFace = U.Fonts.Title end)
            end

            -- pop on open
            local function pop()
                local sc = root:FindFirstChildOfClass("UIScale")
                if not sc then sc = U.new("UIScale", { Name = "PepsiSkinPop", Parent = root }) end
                if sc.Name == "PepsiSkinPop" then
                    sc.Scale = 0.9
                    U.tween(sc, 0.4, { Scale = 1 }, Enum.EasingStyle.Quint)
                else
                    local base = sc.Scale
                    sc.Scale = base * 0.9
                    U.tween(sc, 0.4, { Scale = base }, Enum.EasingStyle.Quint)
                end
            end
            root:GetPropertyChangedSignal("Visible"):Connect(function() if root.Visible then pop() end end)

            entry.refresh = function()
                local a = U.Theme.Accent
                entry.comet.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, a), ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, U.Theme.Blue),
                })
                entry.wash.BackgroundColor3 = a
                entry.recolor(a)
                root.BackgroundColor3 = U.Theme.Bg
                retint(entry)
            end
            entry.refresh()
        end
        runtimeState._PepsiSkinPanel = U.skinPanel

        U.onAccent(function()
            for _, e in pairs(skinned) do pcall(e.refresh) end
        end)
        -- comet spin + shadow follows the window
        trackRender(function(dt)
            for root, e in pairs(skinned) do
                if not root.Parent then
                    if e.glow then e.glow:Destroy() end
                    skinned[root] = nil
                else
                    local shown = root.Visible and root.Parent:IsA("LayerCollector") and root.Parent.Enabled
                        or (root.Visible and not root.Parent:IsA("LayerCollector"))
                    e.glow.Visible = shown
                    if shown then
                        e.comet.Rotation = (e.comet.Rotation + 50 * dt) % 360
                        local ap, as = root.AbsolutePosition, root.AbsoluteSize
                        local pad = 8 * 3
                        e.glow.Position = UDim2.fromOffset(ap.X + as.X / 2, ap.Y + as.Y / 2)
                        e.glow.Size = UDim2.fromOffset(as.X + pad * 2, as.Y + pad * 2)
                    end
                end
            end
        end)
    end

    -- Shared keybind-box look used by every bind control in the hub.
    function U.styleKeyBox(box, label)
        box.BackgroundColor3 = U.Theme.Element
        box.BackgroundTransparency = 0
        local st = box:FindFirstChildOfClass("UIStroke") or U.stroke(U.Theme.Stroke)
        st.Color = U.Theme.Stroke
        st.Transparency = 0
        st.Parent = box
        if label then
            label.FontFace = U.Fonts.Bold
            label.TextColor3 = U.Theme.Text
        end
        return st
    end

    function U.setKeyBoxListening(box, label, on)
        local st = box and box:FindFirstChildOfClass("UIStroke")
        if st then U.tween(st, 0.15, { Color = on and U.Theme.Accent or U.Theme.Stroke }) end
        if label then U.tween(label, 0.15, { TextColor3 = on and U.Theme.Accent or U.Theme.Text }) end
    end

    function U.hubStale() return hubStale() end
    U.Debris = Debris
end

-- ── window ─────────────────────────────────────────────────────────────
-- Portrait layout: header (logo, brand, search, minimize) / icon tab strip
-- with a sliding pill / one scrolling column of grouped lists. Aurora light
-- drifts behind everything.
do
    local U = PepsiUI
    local T = U.Theme
    local W = U.WINDOW
    local HEAD = 58
    local STRIP_Y, STRIP_H = 60, 52
    local TOP = STRIP_Y + STRIP_H + 8

    outer = U.new("Frame", {
        Name = "FUA8Main", ZIndex = 1000, Size = UDim2.fromOffset(W.X, W.Y),
        AnchorPoint = Vector2.new(0.5,0.5), Position = UDim2.fromScale(0.5,0.5),
        BackgroundTransparency = 1, BorderSizePixel = 0, Active = true,
        ClipsDescendants = false, Visible = true, Parent = gui,
    })
    runtimeState.PepsiOuterRef = outer
    -- UI Size setting drives this one (applyUIScale grabs the first UIScale child).
    U.new("UIScale", { Name = "UserScale", Scale = DEVICE_UI_SCALE, Parent = outer })
    -- Saved configs and Reset still write the old panel size; the new window owns its size.
    outer:GetPropertyChangedSignal("Size"):Connect(function()
        local want = UDim2.fromOffset(W.X, W.Y)
        if outer.Size ~= want then outer.Size = want end
    end)

    local shadow, recolorShadow = U.glow({
        Name = "PepsiShadow", Parent = outer, Size = UDim2.fromScale(1, 1), Radius = 20,
        Layers = 10, Spread = 3, Intensity = 0.5, ZIndex = 0,
    })
    U.shadow = shadow

    innerPanel = U.new("CanvasGroup", {
        Name = "Inner", Size = UDim2.fromScale(1, 1), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = T.Bg, BorderSizePixel = 0,
        ZIndex = 1, Parent = outer,
    }, { U.corner(20) })
    panelPop = U.new("UIScale", { Name = "PanelPop", Scale = 1, Parent = innerPanel })

    -- animated comet border
    local border = U.new("Frame", {
        Name = "PepsiBorder", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 5, Parent = outer,
    }, { U.corner(20) })
    local borderStroke = U.stroke(Color3.new(1, 1, 1), 1.5, 0); borderStroke.Parent = border
    local borderGrad = U.new("UIGradient", {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.78), NumberSequenceKeypoint.new(0.42, 0.6),
            NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.58, 0.6),
            NumberSequenceKeypoint.new(1, 0.78),
        }),
        Parent = borderStroke,
    })
    U.border = border

    -- legacy wallpaper slot (kept hidden)
    bgImg = U.new("ImageLabel", {
        Name = "BackgroundImage", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
        Image = "", ImageTransparency = 1, Visible = false, ZIndex = 0, Parent = innerPanel,
    })

    -- ── aurora: soft blobs of light drifting behind the content ───────
    local aurora = U.new("Frame", { Name = "Aurora", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 1, Parent = innerPanel })
    local blobs = {}
    local blobDefs = {
        { size = 260, x = 0.15, y = 0.1, accent = true },
        { size = 300, x = 0.95, y = 0.55, accent = false },
        { size = 220, x = 0.3, y = 0.95, accent = true },
    }
    for i, d in ipairs(blobDefs) do
        local g, recolor = U.glow({
            Parent = aurora, Size = UDim2.fromOffset(d.size, d.size), Position = UDim2.fromScale(d.x, d.y),
            Radius = d.size / 2, Layers = 12, Spread = 8, Intensity = 0.22, ZIndex = 1,
        })
        blobs[i] = { g = g, recolor = recolor, def = d }
    end
    U.onAccent(function()
        for _, b in ipairs(blobs) do b.recolor(b.def.accent and T.Accent or T.Blue) end
    end)
    task.spawn(function()
        while aurora.Parent and not hubStale() do
            for _, b in ipairs(blobs) do
                local d = b.def
                U.tween(b.g, 6, {
                    Position = UDim2.fromScale(math.clamp(d.x + (math.random() - 0.5) * 0.5, -0.1, 1.1), math.clamp(d.y + (math.random() - 0.5) * 0.5, -0.1, 1.1)),
                }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
            end
            task.wait(6)
        end
    end)
    -- faint grain grid for texture
    local grid = U.new("Frame", { Name = "DotGrid", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 1, Parent = innerPanel })
    for gx = 0, math.floor((W.X - 12) / 24) do
        for gy = 0, math.floor((W.Y - 12) / 24) do
            U.new("Frame", {
                Size = UDim2.fromOffset(2, 2), Position = UDim2.fromOffset(6 + gx * 24, 6 + gy * 24),
                BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.95, BorderSizePixel = 0, Parent = grid,
            })
        end
    end
    U.onAccent(function()
        borderGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, T.Accent),
            ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
            ColorSequenceKeypoint.new(1, T.Blue),
        })
        recolorShadow(T.Accent)
    end)

    -- ── header ─────────────────────────────────────────────────────────
    hdr = U.new("Frame", {
        Name = "Header", Size = UDim2.new(1, 0, 0, HEAD), BackgroundTransparency = 1, ZIndex = 2, Parent = innerPanel,
    })
    local logoGlow, recolorLogoGlow = U.glow({
        Parent = hdr, Size = UDim2.fromOffset(52, 52), Position = UDim2.fromOffset(36, 30),
        Radius = 26, Layers = 7, Spread = 2, Intensity = 0.75, ZIndex = 2,
    })
    local logoRing = U.new("Frame", {
        Name = "LogoRing", Size = UDim2.fromOffset(52, 52), Position = UDim2.fromOffset(10, 4),
        BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 3, Parent = hdr,
    }, { U.corner(26) })
    local ringGrad = U.new("UIGradient", { Rotation = 45, Parent = logoRing })
    local logoInner = U.new("Frame", {
        Size = UDim2.new(1, -4, 1, -4), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = T.Bg, ZIndex = 3, Parent = logoRing,
    }, { U.corner(24) })
    U.new("ImageLabel", {
        Name = "ZLHeaderLogo", Size = UDim2.new(1, -4, 1, -4), Position = UDim2.fromOffset(2, 2),
        BackgroundTransparency = 1, Image = U.LOGO, ScaleType = Enum.ScaleType.Fit, ZIndex = 4, Parent = logoInner,
    }, { U.corner(22) })
    U.logoRing = logoRing
    local logoImage = logoInner:FindFirstChild("ZLHeaderLogo")
    local logoFallback = U.text({Name="ZLMonogram",Text="FH",FontFace=U.Fonts.Title,
        TextSize=16,TextColor3=T.Accent,TextXAlignment=Enum.TextXAlignment.Center,
        Size=UDim2.fromScale(1,1),ZIndex=5,Parent=logoInner})
    task.spawn(function()
        local uri = runtimeState.resolveZLLogo()
        if not uri then
            warn("[Fasces Hub] Logo download failed or request/writefile/getcustomasset is unavailable. Keeping FH placeholder.")
            return
        end
        local candidates = {uri}
        local function alive() return logoImage.Parent and not hubStale() end
        local function sync()
            if logoFallback.Parent then logoFallback.Visible = not logoImage.IsLoaded end
        end
        local loaded = logoImage:GetPropertyChangedSignal("IsLoaded"):Connect(sync)
        table.insert(connections,loaded)
        for _,uri in ipairs(candidates) do
            if not alive() then return end
            logoImage.Image = uri
            sync()
            local deadline = os.clock() + 12
            while alive() and not logoImage.IsLoaded and os.clock() < deadline do
                task.wait(0.1)
            end
            if not alive() then return end
            sync()
            if logoImage.IsLoaded then
                U.LOGO = uri
                runtimeState.zlLogoAsset = uri
                return
            end
        end
        warn("[Fasces Hub] Downloaded logo could not be displayed from Fasces_Hub_e06cxv.png.")
    end)

    -- three sparks orbiting the logo
    local orbitDots = {}
    for i = 1, 3 do
        orbitDots[i] = U.new("Frame", {
            Size = UDim2.fromOffset(4, 4), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = i == 2 and Color3.new(1, 1, 1) or T.Accent,
            BorderSizePixel = 0, ZIndex = 5, Parent = hdr,
        }, { U.corner(2) })
    end
    U.onAccent(function()
        orbitDots[1].BackgroundColor3 = T.Accent
        orbitDots[3].BackgroundColor3 = T.Accent
    end)
    U.orbitDots = orbitDots

    local brandHolder = U.new("Frame", {
        Name = "Brand", Size = UDim2.new(1, -160, 1, 0), Position = UDim2.fromOffset(72, 0), BackgroundTransparency = 1, ZIndex = 3, Parent = hdr,
    })
    local title = U.text({
        Name = "PepsiHeaderBrand", Text = "Fasces Hub", FontFace = U.Fonts.Title, TextSize = 14,
        Size = UDim2.new(1, 0, 0, 22), Position = UDim2.fromOffset(0, 11), ZIndex = 3, Parent = brandHolder,
    })
    local titleGrad = U.new("UIGradient", { Rotation = 90, Parent = title })
    local titleShine = U.text({
        Text = "Fasces Hub", FontFace = U.Fonts.Title, TextSize = 14, TextColor3 = Color3.new(1, 1, 1),
        Size = UDim2.fromScale(1, 1), ZIndex = 3, Parent = title,
    })
    local shineGrad = U.new("UIGradient", {
        Rotation = 20, Offset = Vector2.new(-1, 0),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.42, 1),
            NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.58, 1), NumberSequenceKeypoint.new(1, 1),
        }),
        Parent = titleShine,
    })
    task.spawn(function()
        while titleShine.Parent and not hubStale() do
            shineGrad.Offset = Vector2.new(-1, 0)
            U.tween(shineGrad, 1.1, { Offset = Vector2.new(1, 0) }, Enum.EasingStyle.Sine).Completed:Wait()
            task.wait(3)
        end
    end)
    U.brandLine = U.text({
        Name = "PepsiHeaderSub", Text = "DUELS", FontFace = U.Fonts.Bold, TextSize = 10,
        Size = UDim2.new(1, 0, 0, 12), Position = UDim2.fromOffset(1, 34), ZIndex = 3, Parent = brandHolder,
    })
    U.onAccent(function()
        recolorLogoGlow(T.Accent)
        ringGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, T.Accent),
            ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
            ColorSequenceKeypoint.new(1, T.Blue),
        })
        titleGrad.Color = ColorSequence.new(Color3.new(1, 1, 1), U.lighter(T.Accent, 0.35))
        U.brandLine.TextColor3 = T.Accent
    end)

    local function headBtn(name, xOff)
        local b = U.text({
            Class = "TextButton", Name = name, Text = "", TextXAlignment = Enum.TextXAlignment.Center,
            BackgroundTransparency = 0, BackgroundColor3 = T.Element, AutoButtonColor = false,
            Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, xOff, 0, 13), ZIndex = 8, Parent = hdr,
        }, { U.corner(10) })
        local s = U.stroke(T.Stroke); s.Parent = b
        b.MouseEnter:Connect(function() U.tween(b, 0.15, { BackgroundColor3 = T.Hover }); U.tween(s, 0.15, { Color = T.Accent }) end)
        b.MouseLeave:Connect(function() U.tween(b, 0.15, { BackgroundColor3 = T.Element }); U.tween(s, 0.15, { Color = T.Stroke }) end)
        return b
    end
    xb = headBtn("Minimize", -46)
    U.new("Frame", {
        Size = UDim2.fromOffset(12, 2), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = T.Text, BorderSizePixel = 0, ZIndex = 9, Parent = xb,
    }, { U.corner(1) })

    -- search: the lens button slides a search field over the brand
    local searchBtn = headBtn("SearchButton", -84)
    do
        local lensRing = U.new("Frame", { Size = UDim2.fromOffset(10, 10), Position = UDim2.fromOffset(9, 8), BackgroundTransparency = 1, ZIndex = 9, Parent = searchBtn }, { U.corner(5) })
        U.stroke(T.Text, 2).Parent = lensRing
        U.new("Frame", { Size = UDim2.fromOffset(6, 2), Position = UDim2.fromOffset(18, 21), Rotation = 45, BackgroundColor3 = T.Text, BorderSizePixel = 0, ZIndex = 9, Parent = searchBtn })
    end
    local searchFrame = U.new("Frame", {
        Name = "Search", Size = UDim2.new(1, -160, 0, 32), Position = UDim2.fromOffset(72, 13),
        BackgroundColor3 = T.Element, Visible = false, ZIndex = 7, Parent = hdr,
    }, { U.corner(16) })
    local searchStroke = U.stroke(T.Accent); searchStroke.Parent = searchFrame
    local searchScale = U.new("UIScale", { Scale = 1, Parent = searchFrame })
    local searchBox = U.text({
        Class = "TextBox", Name = "SearchBox", Text = "", PlaceholderText = "Search features...", ClearTextOnFocus = false,
        FontFace = U.Fonts.Medium, TextSize = 12, PlaceholderColor3 = T.Muted, TextTruncate = Enum.TextTruncate.AtEnd,
        Size = UDim2.new(1, -24, 1, 0), Position = UDim2.fromOffset(14, 0), ZIndex = 8, Parent = searchFrame,
    })
    U.onAccent(function() searchStroke.Color = T.Accent end)
    local searchOpen = false
    local function setSearch(open)
        searchOpen = open
        if open then
            searchFrame.Visible = true
            searchScale.Scale = 0.9
            U.tween(searchScale, 0.25, { Scale = 1 }, Enum.EasingStyle.Quint)
            U.tween(brandHolder, 0.2, { Position = UDim2.fromOffset(40, 0) })
            brandHolder.Visible = false
            searchBox:CaptureFocus()
        else
            searchBox.Text = ""
            searchFrame.Visible = false
            brandHolder.Visible = true
            brandHolder.Position = UDim2.fromOffset(72, 0)
        end
    end
    searchBtn.MouseButton1Click:Connect(function()
        U.playClick(1)
        setSearch(not searchOpen)
    end)
    searchBox.FocusLost:Connect(function()
        if searchBox.Text == "" then setSearch(false) end
    end)
    searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        if U.applySearch then pcall(U.applySearch, searchBox.Text) end
    end)
    U.searchFrame = searchFrame

    -- kept for older code paths (snow decor / logo tint)
    hdrBanner = U.new("Frame", {
        Name = "PepsiWordmarkBanner", Size = UDim2.fromOffset(1, 1), BackgroundTransparency = 1, Visible = false, Parent = hdr,
    })

    -- ── icon tab strip with sliding pill ───────────────────────────────
    tabBar = U.new("Frame", {
        Name = "TabStrip", Size = UDim2.new(1, -20, 0, STRIP_H), Position = UDim2.fromOffset(10, STRIP_Y),
        BackgroundColor3 = T.Panel, BackgroundTransparency = 0.15, ZIndex = 2, Parent = innerPanel,
    }, { U.corner(16), U.padding(4) })
    U.stroke(T.Stroke).Parent = tabBar
    local pill = U.new("Frame", {
        Name = "Pill", Size = UDim2.new(1 / 4, 0, 1, 0), BackgroundColor3 = T.Accent, ZIndex = 2, Parent = tabBar,
    }, {
        U.corner(12),
        U.new("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(170, 170, 175)) }),
    })
    local pillStroke = U.stroke(T.Accent, 1, 0.1); pillStroke.Parent = pill
    -- light sweep across the pill
    local pillShine = U.new("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.55,
        BorderSizePixel = 0, ZIndex = 2, Parent = pill,
    }, { U.corner(12) })
    local pillShineGrad = U.new("UIGradient", {
        Rotation = 15, Offset = Vector2.new(-1, 0),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.4, 1), NumberSequenceKeypoint.new(0.5, 0),
            NumberSequenceKeypoint.new(0.6, 1), NumberSequenceKeypoint.new(1, 1),
        }),
        Parent = pillShine,
    })
    local pillGlow, recolorPillGlow = U.glow({
        Parent = tabBar, Size = UDim2.new(1 / 4, -4, 1, -4), Position = UDim2.new(1 / 8, 0, 0.5, 0),
        Radius = 12, Layers = 5, Spread = 2, Intensity = 0.6, ZIndex = 1,
    })
    U.onAccent(function()
        pill.BackgroundColor3 = T.Accent
        pillStroke.Color = U.lighter(T.Accent, 0.4)
        recolorPillGlow(T.Accent)
    end)
    task.spawn(function()
        while pillShine.Parent and not hubStale() do
            pillShineGrad.Offset = Vector2.new(-1, 0)
            U.tween(pillShineGrad, 0.9, { Offset = Vector2.new(1, 0) }, Enum.EasingStyle.Sine).Completed:Wait()
            task.wait(2.4)
        end
    end)
    U.indicator = pill
    U.pillGlow = pillGlow
    U.tabButtonsHolder = U.new("Frame", {
        Name = "Buttons", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 3, Parent = tabBar,
    }, { U.list(0, true) })

    -- hidden labels kept so older code paths still find them
    U.pageTitle = U.text({ Text = "", Visible = false, Parent = hdr })
    U.pageDesc = U.text({ Text = "", Visible = false, Parent = hdr })

    -- 38 = footer height (see below)
    contentArea = U.new("Frame", {
        Name = "Pages", Size = UDim2.new(1, 0, 1, -(TOP + 38)), Position = UDim2.fromOffset(0, TOP),
        BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 2, Parent = innerPanel,
    })

    -- ── header wash + footer: you, the build, live ping ────────────────
    do
        local FOOT = 38
        -- accent wash behind the header
        local headWash = U.new("Frame", {
            Name = "HeaderWash", Size = UDim2.new(1, 0, 0, TOP + 10), BackgroundColor3 = T.Accent, BorderSizePixel = 0, ZIndex = 1, Parent = innerPanel,
        }, {
            U.new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.78), NumberSequenceKeypoint.new(0.6, 0.94), NumberSequenceKeypoint.new(1, 1) }) }),
        })
        U.onAccent(function() headWash.BackgroundColor3 = T.Accent end)

        local foot = U.new("Frame", {
            Name = "Footer", Size = UDim2.new(1, 0, 0, FOOT), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1),
            BackgroundColor3 = T.Panel, BackgroundTransparency = 0.25, BorderSizePixel = 0, ZIndex = 4, Parent = innerPanel,
        })
        -- fade content into the footer
        U.new("Frame", {
            Name = "BottomFade", Size = UDim2.new(1, 0, 0, 16), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 0),
            BackgroundColor3 = T.Bg, BorderSizePixel = 0, ZIndex = 3, Parent = foot,
        }, {
            U.new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.15) }) }),
        })
        -- hairline that glows in the middle
        local line = U.new("Frame", { Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = T.Accent, BorderSizePixel = 0, ZIndex = 5, Parent = foot }, {
            U.new("UIGradient", { Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.2), NumberSequenceKeypoint.new(1, 1) }) }),
        })
        local avatar = U.new("ImageLabel", {
            Size = UDim2.fromOffset(24, 24), Position = UDim2.new(0, 12, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5),
            BackgroundColor3 = T.Element, ZIndex = 5, Parent = foot,
            Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LocalPlayer.UserId) .. "&w=150&h=150",
        }, { U.corner(12) })
        local avStroke = U.stroke(T.Accent, 1.5, 0.2); avStroke.Parent = avatar
        local who = U.text({
            Text = LocalPlayer.DisplayName, FontFace = U.Fonts.Bold, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd,
            Size = UDim2.new(1, -150, 0, 13), Position = UDim2.fromOffset(44, 6), ZIndex = 5, Parent = foot,
        })
        local build = U.text({
            Text = "Fasces Hub  •  v2", FontFace = U.Fonts.Bold, TextSize = 9, TextColor3 = T.Accent,
            Size = UDim2.new(1, -150, 0, 11), Position = UDim2.fromOffset(44, 20), ZIndex = 5, Parent = foot,
        })
        local pingChip = U.new("Frame", {
            AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -12, 0.5, 0), BackgroundColor3 = T.Element, ZIndex = 5, Parent = foot,
        }, {
            U.corner(10), U.padding(0, 0, 8, 9),
            U.new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 5) }),
        })
        U.stroke(T.Stroke).Parent = pingChip
        local pingDot = U.new("Frame", { Size = UDim2.fromOffset(6, 6), BorderSizePixel = 0, LayoutOrder = 1, ZIndex = 6, Parent = pingChip }, { U.corner(3) })
        local pingTxt = U.text({
            Text = "-- ms", FontFace = U.Fonts.Bold, TextSize = 10, TextColor3 = T.SubText, LayoutOrder = 2,
            AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 20), ZIndex = 6, Parent = pingChip,
        })
        U.onAccent(function()
            line.BackgroundColor3 = T.Accent
            avStroke.Color = T.Accent
            build.TextColor3 = T.Accent
        end)
        task.spawn(function()
            local smooth
            while foot.Parent and not hubStale() do
                local streamer = runtimeState._PepsiccStreamerMode == true
                who.Text = streamer and "Streamer Mode" or LocalPlayer.DisplayName
                avatar.ImageTransparency = streamer and 1 or 0
                local ms = 0
                pcall(function() ms = (LocalPlayer:GetNetworkPing() or 0) * 1000 end)
                if ms > 0 then smooth = smooth and (smooth * 0.6 + ms * 0.4) or ms end
                local v = math.floor((smooth or 0) + 0.5)
                pingTxt.Text = v .. " ms"
                -- live count of features switched on
                local on = 0
                for _, sw in ipairs(U.switches or {}) do
                    if sw.Parent and sw:GetAttribute("On") == true then on += 1 end
                end
                if U.refreshCardChips then pcall(U.refreshCardChips) end
                local bt = on > 0 and ("Fasces Hub  •  " .. on .. " ON") or "Fasces Hub  •  v2"
                if build.Text ~= bt then
                    build.Text = bt
                    build.TextTransparency = 0.6
                    U.tween(build, 0.35, { TextTransparency = 0 })
                end
                local c = v < 90 and Color3.fromRGB(80, 230, 150) or (v < 170 and Color3.fromRGB(255, 205, 90) or Color3.fromRGB(255, 85, 85))
                U.tween(pingDot, 0.3, { BackgroundColor3 = c })
                pingDot.BackgroundTransparency = 0
                U.tween(pingDot, 0.9, { BackgroundTransparency = 0.6 }, Enum.EasingStyle.Sine)
                task.wait(1)
            end
        end)
    end
    -- fade the top of the scroll area under the tab strip
    U.new("Frame", {
        Name = "TopFade", Size = UDim2.new(1, 0, 0, 14), Position = UDim2.fromOffset(0, TOP), BackgroundColor3 = T.Bg,
        BorderSizePixel = 0, ZIndex = 3, Parent = innerPanel,
    }, {
        U.new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) }) }),
    })

    local bubbles = U.new("Frame", { Name = "Bubbles", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 1, Parent = innerPanel })
    U.bubbles = bubbles
    task.spawn(function()
        while gui.Parent and not hubStale() do
            if outer.Visible and gui.Enabled and bubbles.Visible then
                local size = math.random(3, 9)
                local x = math.random()
                local b = U.new("Frame", {
                    Size = UDim2.fromOffset(size, size), Position = UDim2.new(x, 0, 1, size),
                    BackgroundColor3 = math.random() < 0.6 and T.Accent or Color3.new(1, 1, 1),
                    BackgroundTransparency = 0.78, BorderSizePixel = 0, ZIndex = 1, Parent = bubbles,
                }, { U.corner(size) })
                local life = math.random(60, 110) / 10
                U.tween(b, life, {
                    Position = UDim2.new(x + (math.random() - 0.5) * 0.08, 0, 0, -size),
                    BackgroundTransparency = 1,
                }, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
                game:GetService("Debris"):AddItem(b, life)
            end
            task.wait(U.compact and 0.4 or 0.2)
        end
    end)

    -- ring spin, border comet, logo glow, live FPS in the brand line
    do
        local frames, last = 0, os.clock()
        local conn
        conn = trackRender(function(dt)
            if hubStale() or not innerPanel.Parent then conn:Disconnect(); return end
            if not outer.Visible then return end
            ringGrad.Rotation = (ringGrad.Rotation + 16 * dt) % 360
            borderGrad.Rotation = (borderGrad.Rotation + 12 * dt) % 360
            logoGlow.GroupTransparency = 0.3 + math.sin(os.clock() * 0.8) * 0.25
            local tt = os.clock()
            for i, d in ipairs(U.orbitDots or {}) do
                local a = tt * (1.6 + i * 0.25) + i * 2.1
                d.Position = UDim2.fromOffset(36 + math.cos(a) * 29, 30 + math.sin(a) * 29)
            end
            frames += 1
            local now = os.clock()
            if now - last < 1 then return end
            U.brandLine.Text = string.upper(U.shownTab or "") .. ("   ·   %d FPS"):format(frames)
            frames, last = 0, now
        end)
    end

    -- drag by the header (respects Lock UI)
    do
        local dragging, dragStart, startPos
        local function over(obj, pos)
            if not (obj and obj.Parent and obj.Visible) then return false end
            local p, s = obj.AbsolutePosition, obj.AbsoluteSize
            return pos.X >= p.X and pos.X <= p.X + s.X and pos.Y >= p.Y and pos.Y <= p.Y + s.Y
        end
        hdr.InputBegan:Connect(function(input)
            if runtimeState._PepsiUILocked then return end
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            local pos = Vector2.new(input.Position.X, input.Position.Y)
            if over(searchFrame, pos) or over(xb, pos) or over(searchBtn, pos) then return end
            dragging, dragStart, startPos = true, input.Position, outer.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end)
        -- Window glides after the finger/cursor (frame-rate independent smoothing)
        local goal = nil
        trackInput(function(input)
            if not dragging then return end
            if runtimeState._PepsiUILocked then dragging = false; return end
            if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local d = input.Position - dragStart
                goal = Vector2.new(startPos.X.Offset + d.X, startPos.Y.Offset + d.Y)
            end
        end)
        local glideConn
        glideConn = trackRender(function(dt)
            if hubStale() then glideConn:Disconnect(); return end
            if not goal then return end
            local cur = outer.Position
            local now = Vector2.new(cur.X.Offset, cur.Y.Offset)
            local a = 1 - math.exp(-dt * 22)
            local nxt = now:Lerp(goal, a)
            if (goal - nxt).Magnitude < 0.5 then
                nxt = goal
                if not dragging then goal = nil end
            end
            outer.Position = UDim2.new(startPos.X.Scale, nxt.X, startPos.Y.Scale, nxt.Y)
        end)
    end

    -- notifications (bottom-right toasts)
    local notifyHolder = U.new("Frame", {
        Name = "PepsiNotifications", Size = UDim2.new(0, 290, 1, -40), Position = UDim2.new(1, -20, 1, -20),
        AnchorPoint = Vector2.new(1, 1), BackgroundTransparency = 1, ZIndex = 80, Parent = gui,
    })
    local nl = U.list(8); nl.VerticalAlignment = Enum.VerticalAlignment.Bottom; nl.Parent = notifyHolder
    function U.notify(titleText, body, duration)
        if runtimeState._PepsiccNotifications == false then return end
        duration = duration or 3
        local slot = U.new("Frame", { Size = UDim2.new(1, 0, 0, 62), BackgroundTransparency = 1, Parent = notifyHolder })
        local card = U.new("CanvasGroup", {
            Size = UDim2.fromScale(1, 1), Position = UDim2.new(1, 40, 0, 0), GroupTransparency = 1,
            BackgroundColor3 = T.Panel, Parent = slot,
        }, { U.corner(14), U.stroke(T.Stroke) })
        local iconRing = U.new("Frame", {
            Size = UDim2.fromOffset(32, 32), Position = UDim2.fromOffset(12, 15), BackgroundColor3 = T.Accent, Parent = card,
        }, { U.corner(16) })
        U.new("ImageLabel", {
            Size = UDim2.new(1, -4, 1, -4), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = T.Bg, Image = U.LOGO, Parent = iconRing,
        }, { U.corner(14) })
        U.text({ Text = titleText, FontFace = U.Fonts.Bold, TextSize = 13, Size = UDim2.new(1, -68, 0, 16), Position = UDim2.fromOffset(56, 11), Parent = card })
        U.text({
            Text = body, FontFace = U.Fonts.Regular, TextSize = 12, TextColor3 = T.SubText, TextWrapped = true,
            TextYAlignment = Enum.TextYAlignment.Top, Size = UDim2.new(1, -68, 0, 28), Position = UDim2.fromOffset(56, 28), Parent = card,
        })
        local bar = U.new("Frame", { Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 1, -2), BackgroundColor3 = T.Accent, BorderSizePixel = 0, Parent = card })
        U.tween(card, 0.45, { Position = UDim2.fromScale(0, 0), GroupTransparency = 0 }, Enum.EasingStyle.Quint)
        U.tween(bar, duration, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)
        task.delay(duration, function()
            U.tween(card, 0.3, { Position = UDim2.new(1, 40, 0, 0), GroupTransparency = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In).Completed:Wait()
            U.tween(slot, 0.2, { Size = UDim2.new(1, 0, 0, 0) }).Completed:Wait()
            slot:Destroy()
        end)
    end
    runtimeState._PepsiccNotify = U.notify
end


        local function makeTab(name, order)
    local U = PepsiUI
    local T = U.Theme
    local icons = { Duels = "combat", Trade = "config", Settings = "settings", Misc = "layers" }
    local btn = U.new("TextButton", {
        Name = "Tab_" .. name, Text = "", AutoButtonColor = false, LayoutOrder = order,
        Size = UDim2.new(1 / 4, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 4, Parent = U.tabButtonsHolder,
    })
    local icon = U.text({
        Name = "Icon", Text = "", FontFace = U.Fonts.Bold, TextSize = 17, TextColor3 = T.SubText,
        TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 18),
        Position = UDim2.fromOffset(0, 5), ZIndex = 5, Parent = btn,
    })
    U.drawIcon(icon, icons[name])
    local label = U.text({
        Name = "Label", Text = name, FontFace = U.Fonts.Bold, TextSize = 9, TextColor3 = T.SubText,
        TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd,
        Size = UDim2.new(1, -2, 0, 12), Position = UDim2.fromOffset(1, 26), ZIndex = 5, Parent = btn,
    })
    local iconScale = U.new("UIScale", { Scale = 1, Parent = icon })
    btn.MouseButton1Down:Connect(function() U.tween(iconScale, 0.1, { Scale = 0.82 }) end)
    btn.MouseButton1Up:Connect(function() U.tween(iconScale, 0.3, { Scale = 1 }, Enum.EasingStyle.Quint) end)
    btn.MouseEnter:Connect(function()
        if U.shownTab ~= name then U.tween(icon, 0.15, { TextColor3 = T.Text }); U.tween(iconScale, 0.2, { Scale = 1.12 }, Enum.EasingStyle.Quint) end
    end)
    btn.MouseLeave:Connect(function()
        if U.shownTab ~= name then U.tween(icon, 0.15, { TextColor3 = T.SubText }) end
        U.tween(iconScale, 0.2, { Scale = 1 })
    end)
    U.tabIndex[name] = order
    table.insert(U.tabOrder, name)
    U.navParts = U.navParts or {}
    U.navParts[name] = { icon = icon, label = label }
    tabButtons[name] = btn
    return btn
end


        do local U = PepsiUI
            function U.makeCard(title)
        local T = U.Theme
        local card = U.new("Frame", {
            Name = "Card_" .. title, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = T.Panel, BackgroundTransparency = 0.1, BorderSizePixel = 0,
        }, {
            U.corner(12), U.padding(4, 6, 6, 6), U.list(2),
        })
        card:SetAttribute("PepsiCard", true)
        -- accent-lit top edge fading into the normal outline
        local cardStroke = U.stroke(Color3.new(1, 1, 1)); cardStroke.Parent = card
        local cardStrokeGrad = U.new("UIGradient", { Rotation = 90, Parent = cardStroke })
        U.onAccent(function()
            cardStrokeGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, U.darker(T.Accent, 0.15)),
                ColorSequenceKeypoint.new(0.35, T.Stroke),
                ColorSequenceKeypoint.new(1, T.Stroke),
            })
        end)
        card.MouseEnter:Connect(function() U.tween(card, 0.2, { BackgroundColor3 = U.lighter(T.Panel, 0.04) }) end)
        card.MouseLeave:Connect(function() U.tween(card, 0.2, { BackgroundColor3 = T.Panel }) end)
        local head = U.new("Frame", { Name = "CardHead", Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, LayoutOrder = -100000, Parent = card })
        local dot = U.new("Frame", {
            Size = UDim2.fromOffset(6, 6), Position = UDim2.new(0, 10, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5),
            BorderSizePixel = 0, Parent = head,
        }, { U.corner(3) })
        local titleLbl = U.text({
            Text = string.upper(title), FontFace = U.Fonts.Bold, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd,
            Size = UDim2.new(1, -30, 1, 0), Position = UDim2.fromOffset(24, 0), Parent = head,
        })
        U.new("Frame", {
            Name = "CardLine", Size = UDim2.new(1, -16, 0, 1), BackgroundColor3 = T.Stroke, BorderSizePixel = 0,
            LayoutOrder = -99999, Parent = card,
        })
        U.new("Frame", { Name = "CardGap", Size = UDim2.new(1, 0, 0, 2), BackgroundTransparency = 1, LayoutOrder = -99998, Parent = card })
        -- live "2/5" chip: how many switches in this card are on
        local countChip = U.new("Frame", {
            Name = "CountChip", AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 18),
            AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), BackgroundColor3 = T.Element,
            Visible = false, Parent = head,
        }, { U.corner(9), U.padding(0, 0, 7, 7) })
        local countStroke = U.stroke(T.Stroke); countStroke.Parent = countChip
        local countLbl = U.text({
            Text = "", FontFace = U.Fonts.Bold, TextSize = 10, TextColor3 = T.SubText, AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, 18), Parent = countChip,
        })
        titleLbl.Size = UDim2.new(1, -80, 1, 0)
        U.cardChips = U.cardChips or {}
        table.insert(U.cardChips, { card = card, chip = countChip, lbl = countLbl, stroke = countStroke, last = "" })
        U.onAccent(function()
            dot.BackgroundColor3 = T.Accent
            titleLbl.TextColor3 = T.Accent
        end)
        return card
    end


        end
        outer.Destroying:Connect(function()
            destroyed = true
            for _, c in ipairs(connections) do c:Disconnect() end
            local notifications = gui:FindFirstChild("PepsiNotifications")
            if notifications then notifications:Destroy() end
            local sound = gui:FindFirstChild("PepsiClick")
            if sound then sound:Destroy() end
        end)
        for i,name in ipairs({"Duels","Trade","Settings","Misc"}) do makeTab(name,i) end
        PepsiUI.outer, PepsiUI.inner, PepsiUI.content = outer, innerPanel, contentArea
        PepsiUI.tabs, PepsiUI.minimize = tabButtons, xb
        return PepsiUI
    end

    local setTab
    local function buildMiscPage(parent)
        local page = ui("ScrollingFrame", parent, {Name = "MiscPage", Position = UDim2.fromOffset(14, 122),
            Size = UDim2.new(1,-28,1,-168), BackgroundTransparency = 1, Visible = false,
            ZIndex = 4000, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarThickness = 3, ScrollBarImageColor3 = P.Accent})
        ui("UIListLayout", page, {Padding = UDim.new(0,12), SortOrder = Enum.SortOrder.LayoutOrder})
        ui("UIPadding", page, {PaddingTop = UDim.new(0,4), PaddingBottom = UDim.new(0,12)})
        local function card(title, description, order, action, label)
            local c = fua.pepsi.makeCard(title)
            c.LayoutOrder = order; c.Parent = page
            ui("TextLabel", c, {Text = "", Visible = false, FontFace = P.Bold, TextSize = 13,
                BackgroundTransparency = 1, Position = UDim2.fromOffset(12,10),
                Size = UDim2.new(1,-24,0,20), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4002})
            ui("TextLabel", c, {Text = description, TextColor3 = P.Muted, TextWrapped = true,
                BackgroundTransparency = 1, Position = UDim2.fromOffset(12,33),
                LayoutOrder = 1, Size = UDim2.new(1,-24,0,32), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4002})
            local b = ui("TextButton", c, {Text = label, BackgroundColor3 = P.Element,
                Position = UDim2.fromOffset(12,73), LayoutOrder = 2, Size = UDim2.new(1,-24,0,30), ZIndex = 4002},8)
            edge(b); hover(b)
            b.Activated:Connect(function() action(b) end)
            return b
        end
        card("Auto Send Duels", "Choose Dragon, Garama or Practice in the finder’s existing picker.", 1,
            function() runtimeState.openAutoSendGui() end, "Configure Auto Send Duels")
        local block = card("WebSocket Blocker", "Disconnects this finder and prevents its socket from reconnecting. Other scripts are unaffected.", 3,
            function(b)
                runtimeState.setWebSocketBlocked(not runtimeState.webSocketBlocked)
                b.Text = runtimeState.webSocketBlocked and "BLOCKED · Click to reconnect" or "OFF · Click to block"
            end, runtimeState.webSocketBlocked and "BLOCKED · Click to reconnect" or "OFF · Click to block")
        block.Name = "WebSocketBlocker"
        return page
    end

    local function buildSettingsPage(parent)
        local page = Instance.new("Frame")
        page.Name = "SettingsPage"
        page.Size = UDim2.new(1, -16, 1, -230)
        page.Position = UDim2.new(0, 8, 0, 190)
        page.BackgroundColor3 = Color3.fromRGB(13, 13, 14)
        page.BackgroundTransparency = 0
        page.BorderSizePixel = 0
        page.Visible = false
        page.ZIndex = 4000
        page.ClipsDescendants = true
        page.Parent = parent
        makeCorner(page, 12)
        makeGoldStroke(page, 1.5, 0.3)

        local scroll = Instance.new("ScrollingFrame")
        scroll.Name = "SettingsScroll"
        scroll.Size = UDim2.new(1, -12, 1, -12)
        scroll.Position = UDim2.new(0, 6, 0, 6)
        scroll.BackgroundTransparency = 1
        scroll.BorderSizePixel = 0
        scroll.ScrollBarThickness = 5
        scroll.ScrollBarImageColor3 = Color3.fromRGB(214, 174, 83)
        scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
        scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
        scroll.ZIndex = 4001
        scroll.Parent = page

        local pad = Instance.new("UIPadding")
        pad.PaddingTop = UDim.new(0, 8)
        pad.PaddingBottom = UDim.new(0, 16)
        pad.PaddingLeft = UDim.new(0, 8)
        pad.PaddingRight = UDim.new(0, 8)
        pad.Parent = scroll

        local lay = Instance.new("UIListLayout")
        lay.Padding = UDim.new(0, 8)
        lay.SortOrder = Enum.SortOrder.LayoutOrder
        lay.Parent = scroll

        local function label(text, order, size)
            local l = Instance.new("TextLabel")
            l.Size = UDim2.new(1, 0, 0, size or 20)
            l.BackgroundTransparency = 1
            l.Text = text
            l.TextColor3 = Color3.fromRGB(247, 239, 220)
            l.Font = Enum.Font.GothamBold
            l.TextSize = 14
            l.TextXAlignment = Enum.TextXAlignment.Left
            l.LayoutOrder = order
            l.ZIndex = 4002
            l.Parent = scroll
            return l
        end

        local function btn(text, order, color)
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(1, 0, 0, 36)
            b.BackgroundColor3 = color or Color3.fromRGB(22, 21, 18)
            b.BorderSizePixel = 0
            b.Text = text
            b.TextColor3 = Color3.fromRGB(255, 255, 255)
            b.Font = Enum.Font.GothamBold
            b.TextSize = 13
            b.LayoutOrder = order
            b.ZIndex = 4002
            b.AutoButtonColor = true
            b.Parent = scroll
            makeCorner(b, 9)
            makeGoldStroke(b, 1.2, 0.4)
            return b
        end

        label("⚙ Settings", 1, 24)

        local sizeLbl = label("GUI Size: " .. string.format("%.2f", fua.scale), 2, 18)
        sizeLbl.Name = "SizeLabel"
        sizeLbl.Font = Enum.Font.Gotham
        sizeLbl.TextSize = 12
        sizeLbl.TextColor3 = Color3.fromRGB(163, 155, 137)

        local sliderBg = Instance.new("Frame")
        sliderBg.Name = "SizeSliderBg"
        sliderBg.Size = UDim2.new(1, 0, 0, 22)
        sliderBg.BackgroundColor3 = Color3.fromRGB(22, 21, 18)
        sliderBg.BorderSizePixel = 0
        sliderBg.LayoutOrder = 3
        sliderBg.ZIndex = 4002
        sliderBg.Parent = scroll
        makeCorner(sliderBg, 8)

        local sliderFill = Instance.new("Frame")
        sliderFill.Name = "Fill"
        sliderFill.Size = UDim2.new((fua.scale - 0.4) / (1.35 - 0.4), 0, 1, 0)
        sliderFill.BackgroundColor3 = Color3.fromRGB(214, 174, 83)
        sliderFill.BorderSizePixel = 0
        sliderFill.ZIndex = 4003
        sliderFill.Parent = sliderBg
        makeCorner(sliderFill, 8)

        local knob = Instance.new("Frame")
        knob.Size = UDim2.new(0, 18, 0, 18)
        knob.Position = UDim2.new((fua.scale - 0.4) / (1.35 - 0.4), -9, 0.5, -9)
        knob.BackgroundColor3 = Color3.fromRGB(247, 239, 220)
        knob.BorderSizePixel = 0
        knob.ZIndex = 4004
        knob.Parent = sliderBg
        makeCorner(knob, 9)

        local sliding = false
        local function setScaleFromAlpha(a)
            a = math.clamp(a, 0, 1)
            fua.scale = 0.4 + a * (1.35 - 0.4)
            sliderFill.Size = UDim2.new(a, 0, 1, 0)
            knob.Position = UDim2.new(a, -9, 0.5, -9)
            sizeLbl.Text = "GUI Size: " .. string.format("%.2f", fua.scale)
            applyScale()
            saveFuaSettings()
        end
        local function updateFromInput(pos)
            local rel = pos.X - sliderBg.AbsolutePosition.X
            setScaleFromAlpha(rel / math.max(sliderBg.AbsoluteSize.X, 1))
        end
        sliderBg.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                sliding = true
                updateFromInput(input.Position)
            end
        end)
        UserInputService.InputChanged:Connect(function(input)
            if not sliding then return end
            if input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch then
                updateFromInput(input.Position)
            end
        end)
        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                sliding = false
            end
        end)

        label("Tools", 5, 18)

        local trackBtn = btn("★ Track panel (Live / Fav / Block)", 6, Color3.fromRGB(110, 80, 30))
        trackBtn.MouseButton1Click:Connect(function()
            if type(runtimeState.openTrackPanel) == "function" then
                runtimeState.openTrackPanel()
            end
        end)

        local ownPostsBtn = btn(
            runtimeState.showOwnPosts ~= false and "Show my posts: ON" or "Show my posts: OFF",
            7,
            runtimeState.showOwnPosts ~= false and Color3.fromRGB(50, 120, 80) or Color3.fromRGB(70, 55, 80)
        )
        ownPostsBtn.MouseButton1Click:Connect(function()
            runtimeState.showOwnPosts = not (runtimeState.showOwnPosts ~= false)
            ownPostsBtn.Text = runtimeState.showOwnPosts and "Show my posts: ON" or "Show my posts: OFF"
            ownPostsBtn.BackgroundColor3 = runtimeState.showOwnPosts and Color3.fromRGB(50, 120, 80) or Color3.fromRGB(70, 55, 80)
            pcall(function()
                if updatePlayersListIncremental then updatePlayersListIncremental() end
                if updateTradePlayersListIncremental then updateTradePlayersListIncremental() end
            end)
            if showNotification then
                showNotification(
                    "My posts",
                    runtimeState.showOwnPosts and "Visible in list" or "Hidden from list (still post)",
                    2
                )
            end
        end)

        local reloadBtn = btn("Reload once", 8, Color3.fromRGB(50, 90, 140))
        reloadBtn.MouseButton1Click:Connect(function()
            task.spawn(function()
                if type(runtimeState.reloadZLFinder) == "function" then
                    runtimeState.reloadZLFinder()
                end
            end)
        end)

        local spamBtn = btn("Spam reload till fixed: OFF", 9, Color3.fromRGB(60, 55, 50))
        spamBtn.MouseButton1Click:Connect(function()
            if runtimeState.spamReloadUntilFixed then
                if type(runtimeState.stopSpamReloadUntilFixed) == "function" then
                    runtimeState.stopSpamReloadUntilFixed()
                end
                spamBtn.Text = "Spam reload till fixed: OFF"
                spamBtn.BackgroundColor3 = Color3.fromRGB(60, 55, 50)
            else
                if type(runtimeState.startSpamReloadUntilFixed) == "function" then
                    runtimeState.startSpamReloadUntilFixed()
                end
                spamBtn.Text = "Spam reload till fixed: ON"
                spamBtn.BackgroundColor3 = Color3.fromRGB(180, 130, 30)
            end
        end)

        local pauseBtn = btn(
            runtimeState.isInterfacePaused and "Listings: PAUSED" or "Listings: LIVE",
            11,
            runtimeState.isInterfacePaused and Color3.fromRGB(140, 50, 50) or Color3.fromRGB(40, 120, 70)
        )
        pauseBtn.MouseButton1Click:Connect(function()
            runtimeState.isInterfacePaused = not runtimeState.isInterfacePaused
            if runtimeState.isInterfacePaused then
                pauseBtn.Text = "Listings: PAUSED"
                pauseBtn.BackgroundColor3 = Color3.fromRGB(140, 50, 50)
            else
                pauseBtn.Text = "Listings: LIVE"
                pauseBtn.BackgroundColor3 = Color3.fromRGB(40, 120, 70)
                pcall(function()
                    if updatePlayersListIncremental then updatePlayersListIncremental() end
                    if updateTradePlayersListIncremental then updateTradePlayersListIncremental() end
                end)
            end
        end)

        local closeSettings = btn("Close Settings", 12, Color3.fromRGB(160, 50, 50))
        closeSettings.MouseButton1Click:Connect(function()
            fua.settingsOpen = false
            setTab("duels")
        end)

        return page
    end

    function applySearchFilter()
        if not fua.main then return end
        local q = string.lower(tostring(fua.search or ""))
        local function filterScroll(scroll)
            if not scroll then return end
            for _, child in ipairs(scroll:GetChildren()) do
                if child:IsA("Frame") and child:GetAttribute("ItemId") then
                    if q == "" then
                        child.Visible = true
                    else
                        local hay = string.lower(child.Name)
                        for _, d in ipairs(child:GetDescendants()) do
                            if d:IsA("TextLabel") or d:IsA("TextButton") then
                                hay = hay .. " " .. string.lower(d.Text or "")
                            end
                        end
                        child.Visible = string.find(hay, q, 1, true) ~= nil
                    end
                end
            end
        end
        filterScroll(fua.main:FindFirstChild("PlayersScrollingFrame", true))
        filterScroll(fua.main:FindFirstChild("TradePlayersScrollingFrame", true))
    end

    local function destroyFuaMain()
        if fua.main then
            pcall(function() fua.main:Destroy() end)
        end
        fua.main = nil
        fua.scaleObj = nil
        runtimeState.parent11 = nil
        runtimeState.parent12 = nil
        runtimeState.isPvpFinderOpen = false
        runtimeState.isTradeFinderOpen = false
        fua.mainVisible = false
    end

    setTab = function(tab)
        local labels = {duels="Duels", trades="Trade", settings="Settings", misc="Misc"}
        if not labels[tab] then tab="duels" end
        fua.tab=tab; fua.settingsOpen=tab=="settings"
        if not fua.main or not fua.pepsi then return end
        local U=fua.pepsi
        local previous=U.shownTab
        local name=labels[tab]
        U.shownTab=name
        for key,page in pairs(U.finderPages) do page.Visible=key==tab end
        local idx=U.tabIndex[name]
        if U.finderPillTween then U.finderPillTween:Cancel() end
        U.finderPillTween=U.tween(U.indicator,0.45,{Position=UDim2.new((idx-1)/4,0,0,0)},Enum.EasingStyle.Quint)
        if U.pillGlow then U.tween(U.pillGlow,0.45,{Position=UDim2.new((idx-1)/4+1/8,0,0.5,0)},Enum.EasingStyle.Quint) end
        for key,parts in pairs(U.navParts) do
            local color=key==name and U.Theme.Text or U.Theme.SubText
            U.tween(parts.icon,0.2,{TextColor3=color}); U.tween(parts.label,0.2,{TextColor3=color})
        end
        U.brandLine.Text=string.upper(name)
        if previous~=name then
            local page=U.finderPages[tab]
            page.Position=UDim2.fromOffset(18,0)
            U.finderPageTweens = U.finderPageTweens or {}
            if U.finderPageTweens[page] then U.finderPageTweens[page]:Cancel() end
            U.finderPageTweens[page] = U.tween(page,0.3,{Position=UDim2.fromOffset(0,0)})
        end
        if tab=="duels" then pcall(updatePlayersListIncremental)
        elseif tab=="trades" then pcall(updateTradePlayersListIncremental) end
        pcall(applySearchFilter)
    end

    local function buildFuaMain(startTab)
        destroyFuaMain()
        if not runtimeState.zlChat then return end
        local oldError = runtimeState.zlChat:FindFirstChild("PepsiStartupError")
        if oldError then oldError:Destroy() end
        local U=createExactPepsiShell(runtimeState.zlChat)
        fua.pepsi=U
        local main=U.outer
        fua.main=main; fua.scaleObj=main:FindFirstChild("UserScale")
        U.finderPages={}
        -- Gold highlights stay within neutral surfaces; no per-frame repainting.
        local function goldSurface(object)
            if not object:IsA("GuiObject") or object.BackgroundTransparency >= 1 then return end
            if object:IsA("TextButton") then
                local gradient = object:FindFirstChildOfClass("UIGradient")
                if not gradient then
                    gradient = Instance.new("UIGradient")
                    gradient.Name = "ZLGoldFinish"
                    gradient.Rotation = 90
                    gradient.Color = ColorSequence.new(Color3.fromRGB(255,247,218),Color3.fromRGB(169,137,78))
                    gradient.Parent = object
                end
            elseif object:IsA("Frame") and object:GetAttribute("ItemId") then
                object.BackgroundColor3 = U.Theme.Panel
                if not object:FindFirstChild("ZLGoldFinish") then
                    local gradient = Instance.new("UIGradient")
                    gradient.Name = "ZLGoldFinish"; gradient.Rotation = 110
                    gradient.Color = ColorSequence.new(Color3.fromRGB(255,244,214),Color3.fromRGB(168,164,150))
                    gradient.Parent = object
                end
            end
        end
        main.DescendantAdded:Connect(function(object)
            task.defer(function() if object.Parent then goldSurface(object) end end)
        end)
        local function page(key)
            local p=U.new("Frame",{Name="FinderPage_"..key,Size=UDim2.fromScale(1,1),
                BackgroundTransparency=1,Visible=false,Parent=U.content})
            U.finderPages[key]=p
            return p
        end
        for _,spec in ipairs({{"duels","PlayersScrollingFrame","DuelsCount"},{"trades","TradePlayersScrollingFrame","TradesCount"}}) do
            local p=page(spec[1])
            local post=U.text({Class="TextButton",Name="PostButton",Text=spec[1]=="duels" and "+ POST YOUR BRAINROT TO DUELS" or "+ POST YOUR BRAINROT TO TRADE",
                TextXAlignment=Enum.TextXAlignment.Center,FontFace=U.Fonts.Bold,TextSize=11,BackgroundColor3=U.Theme.Accent,
                BackgroundTransparency=0,Size=UDim2.new(1,-28,0,32),Position=UDim2.fromOffset(14,6),Parent=p},{U.corner(10)})
            post.Activated:Connect(function() U.ripple(post); runtimeState.showPlotInventoryWindow(spec[1]=="trades") end)
            local sf=U.new("ScrollingFrame",{Name=spec[2],Size=UDim2.new(1,-28,1,-50),Position=UDim2.fromOffset(14,46),
                BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=U.Theme.Accent,
                CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,Parent=p},
                {U.list(12),U.padding(4,12,2,6)})
            U.text({Name=spec[3],Text="0",Visible=false,Parent=p})
        end
        local settingsParent=page("settings")
        local settings=buildSettingsPage(settingsParent)
        settings.Position=UDim2.fromOffset(14,6); settings.Size=UDim2.new(1,-28,1,-12); settings.Visible=true
        local miscParent=page("misc")
        local misc=buildMiscPage(miscParent)
        misc.Position=UDim2.fromOffset(14,6); misc.Size=UDim2.new(1,-28,1,-12); misc.Visible=true
        U.applySearch=function(query) fua.search=query; applySearchFilter() end
        local labelToTab={Duels="duels",Trade="trades",Settings="settings",Misc="misc"}
        for name,b in pairs(U.tabs) do b.Activated:Connect(function() U.playClick(1); setTab(labelToTab[name]) end) end
        U.minimize.Activated:Connect(function()
            main.Visible=false; fua.mainVisible=false
            if fua.eBtn then fua.eBtn.Visible=true end
        end)
        -- Translate original FUA8 dialog/card surfaces without changing their callbacks.
        local function skin(d)
            if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
                if d.Font==Enum.Font.GothamBlack then d.FontFace=U.Fonts.Title
                elseif d.Font==Enum.Font.GothamBold then d.FontFace=U.Fonts.Bold
                elseif d.Font==Enum.Font.Gotham then d.FontFace=U.Fonts.Medium end
            end
            if d:IsA("Frame") and d:GetAttribute("ItemId") then
                d.BackgroundColor3=U.Theme.Panel
                local st=d:FindFirstChildOfClass("UIStroke")
                if st then st.Color=U.Theme.Stroke end
            end
        end
        for _,d in ipairs(main:GetDescendants()) do skin(d); goldSurface(d) end
        main.DescendantAdded:Connect(function(d) task.defer(function() if d.Parent then skin(d) end end) end)
        runtimeState.parent11=main; runtimeState.parent12=main
        runtimeState.isPvpFinderOpen=true; runtimeState.isTradeFinderOpen=true; fua.mainVisible=true
        setTab(startTab or "duels"); applyScale()
        local camera=workspace.CurrentCamera
        local resize=camera and camera:GetPropertyChangedSignal("ViewportSize"):Connect(applyScale)
        main.Destroying:Connect(function() if resize then resize:Disconnect() end end)
    end

    local function showFua(tab)
        if fua.main and fua.main.Parent then
            fua.main.Visible = true
            fua.main.AnchorPoint = Vector2.new(0.5, 0.5)
            fua.main.Position = UDim2.new(0.5, 0, 0.52, 0)
            fua.mainVisible = true
            if fua.eBtn then fua.eBtn.Visible = true end
            setTab(tab or fua.tab or "duels")
        else
            local ok, failure = xpcall(function() buildFuaMain(tab or "duels") end, debug.traceback)
            if not ok then
                warn("[Fasces Hub] " .. tostring(failure))
                local partial = runtimeState.zlChat:FindFirstChild("FUA8Main")
                if partial then partial:Destroy() end
                fua.main = nil; fua.pepsi = nil; fua.mainVisible = false
                local panel = Instance.new("Frame")
                panel.Name = "PepsiStartupError"
                panel.Size = UDim2.fromOffset(360,220)
                panel.Position = UDim2.fromScale(0.5,0.5)
                panel.AnchorPoint = Vector2.new(0.5,0.5)
                panel.BackgroundColor3 = Color3.fromRGB(13,13,14)
                panel.ZIndex = 6000
                panel.Parent = runtimeState.zlChat
                local message = Instance.new("TextBox")
                message.Size = UDim2.new(1,-24,1,-24)
                message.Position = UDim2.fromOffset(12,12)
                message.BackgroundTransparency = 1
                message.TextColor3 = Color3.fromRGB(247,239,220)
                message.TextSize = 12
                message.Font = Enum.Font.Code
                message.TextWrapped = true
                message.TextYAlignment = Enum.TextYAlignment.Top
                message.ClearTextOnFocus = false
                message.Text = "Fasces Hub could not open. Copy this error:\n" .. tostring(failure)
                message.ZIndex = 6001
                message.Parent = panel
            end
            if fua.eBtn then fua.eBtn.Visible = true end
        end
    end

    local function hideFua()
        if fua.main then
            fua.main.Visible = false
        end
        fua.mainVisible = false
        if fua.eBtn then fua.eBtn.Visible = true end
    end

    -- Floating E button
    local function ensureEButton()
        if fua.eBtn and fua.eBtn.Parent then return end
        if not runtimeState.zlChat then return end
        local e = Instance.new("TextButton")
        e.Name = "FascesPVP"
        e.AnchorPoint = Vector2.new(0.5,0)
        e.Size = UDim2.fromOffset(160,39)
        e.Position = UDim2.new(0.2,0,0,64)
        e.BackgroundColor3 = Color3.fromRGB(20,19,16)
        e.BorderSizePixel = 0
        e.Text = "Fasces Hub"
        e.TextColor3 = Color3.fromRGB(240,208,128)
        e.Font = Enum.Font.GothamBold
        e.TextSize = 14
        e.AutoButtonColor = false
        e.ZIndex = 5000
        e.Parent = runtimeState.zlChat
        makeCorner(e,12)
        makeGoldStroke(e,1.6,0.25)
        local gradient = Instance.new("UIGradient")
        gradient.Rotation = 90
        gradient.Color = ColorSequence.new(Color3.fromRGB(255,243,207),Color3.fromRGB(154,126,70))
        gradient.Parent = e
        local hoverTween
        local function paint(color)
            if hoverTween then hoverTween:Cancel() end
            hoverTween = TweenService:Create(e,TweenInfo.new(0.18,Enum.EasingStyle.Quad),{BackgroundColor3=color})
            hoverTween:Play()
        end
        e.MouseEnter:Connect(function() paint(Color3.fromRGB(48,39,23)) end)
        e.MouseLeave:Connect(function() paint(Color3.fromRGB(20,19,16)) end)
        e.Activated:Connect(function()
            if fua.main and fua.main.Parent and fua.main.Visible then
                hideFua()
            else
                showFua(fua.tab or "duels")
            end
        end)
        fua.eBtn = e
        e.Visible = true
    end

    openPvPFinder = function()
        if fua.main and fua.main.Parent and fua.main.Visible and fua.tab == "duels" then
            hideFua()
            return
        end
        showFua("duels")
    end
    openTradeFinder = function()
        if fua.main and fua.main.Parent and fua.main.Visible and fua.tab == "trades" then
            hideFua()
            return
        end
        showFua("trades")
    end

    local _oldPvpUpdate = updatePlayersListIncremental
    updatePlayersListIncremental = function()
        if type(_oldPvpUpdate) == "function" then
            _oldPvpUpdate()
        end
        pcall(applySearchFilter)
        pcall(function()
            if fua.main then
                local dc = fua.main:FindFirstChild("DuelsCount", true)
                if dc then dc.Text = tostring(#(runtimeState.pvpListings or {})) end
            end
        end)
    end
    local _oldTradeUpdate = updateTradePlayersListIncremental
    updateTradePlayersListIncremental = function()
        if type(_oldTradeUpdate) == "function" then
            _oldTradeUpdate()
        end
        pcall(applySearchFilter)
        pcall(function()
            if fua.main then
                local tc = fua.main:FindFirstChild("TradesCount", true)
                if tc then tc.Text = tostring(#(runtimeState.tradeListings or {})) end
            end
        end)
    end

    task.defer(function()
        task.wait(0.4)
        ensureEButton()
        destroyFuaMain()
        fua.mainVisible = false
        if fua.eBtn then
            fua.eBtn.Visible = true
        end
    end)
end

task.spawn(function()
    while runtimeState.zlChat and runtimeState.zlChat.Parent do
        task.wait(15)
        if runtimeState.webSocketBlocked and not runtimeState.hasFascesAccess() then
            runtimeState.setWebSocketBlocked(false)
        end
    end
end)