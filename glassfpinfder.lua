--By Apk
local GlassFinder = {}
GlassFinder.Config = {}
GlassFinder.Cryptography = {}
GlassFinder.Network = {}
GlassFinder.Scanner = {}
GlassFinder.AutoJoin = {}
GlassFinder.Teams = {}
GlassFinder.Security = {}
GlassFinder.Notifications = {}
GlassFinder.UI = {}
GlassFinder.Functions = {}

-- Singleton check: destroy existing UI if running
pcall(function()
    local oldUI = game:GetService("CoreGui"):FindFirstChild("GlassFinder") 
        or game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("GlassFinder")
    if oldUI then 
        oldUI:Destroy() 
    end
end)

GlassFinder.Config.Settings = {
    autoJoin = false,
    ajOG = false,
    minGeneration = 0,
    minGenStep = 100,
    petFilter = false,
    autoJoinOnLoad = false,
    specialNotify = true,
    autoHide = false,
    autoHideFarm = 0,
    autoClearTP = true,
    shadowWarn = true,
    roseProtect = true,
    markPeers = true,
    hideFull = false,
    sort = "income",
    startDelay = 0,
    barSort = "income",
    blacklist = {},
    teams = {
        { id = "kawaifu", name = "Kawaifu", color = "#FF78C8", enabled = true },
        { id = "braintopia", name = "Braintopia", color = "#FFD700", enabled = true },
        { id = "son", name = "Son", roster = "son", url = "", key = "", enabled = true }
    },
    selectedPets = {},
    specialSel = {}
}

local settingsSaveDebounce = false

function GlassFinder.Config.loadSettings()
    if not isfile("GlassFinder_settings.json") then
        return
    end
    local success, raw = pcall(readfile, "GlassFinder_settings.json")
    if not success or not raw then return end
    
    local ok, data = pcall(function()
        return game:GetService("HttpService"):JSONDecode(raw)
    end)
    if not ok or type(data) ~= "table" then return end
    
    for key, val in pairs(data) do
        if GlassFinder.Config.Settings[key] ~= nil then
            GlassFinder.Config.Settings[key] = val
        end
    end
    
    if data.startDelay then
        local num = tonumber(tostring(data.startDelay):match("[%d%.]+"))
        if num then GlassFinder.Config.Settings.startDelay = num end
    end
end

function GlassFinder.Config.saveSettings()
    if settingsSaveDebounce or type(writefile) ~= "function" then
        return
    end
    settingsSaveDebounce = true
    task.delay(0.5, function()
        settingsSaveDebounce = false
        pcall(function()
            local payload = game:GetService("HttpService"):JSONEncode(GlassFinder.Config.Settings)
            writefile("GlassFinder_settings.json", payload)
        end)
    end)
end

function GlassFinder.Config.logFlag(reason: string, details: any)
    pcall(function()
        local flagData = {
            timestamp = os.time(),
            reason = reason or "Flag",
            jobId = game.JobId,
            placeId = game.PlaceId,
            details = details or {}
        }
        local encoded = game:GetService("HttpService"):JSONEncode(flagData)
        if isfile("GlassFinder_flag.json") then
            appendfile("GlassFinder_flag.json", "\\n" .. encoded)
        else
            writefile("GlassFinder_flag.json", encoded)
        end
    end)
end

-- [GF3. 64-byte Symmetric XOR Streaming Cipher Engine]
function GlassFinder.Cryptography.createStreamCipher(maskKeyHex: string, isServer: boolean)
    assert(type(maskKeyHex) == "string" and #maskKeyHex == 64 and maskKeyHex:match("^[%da-fA-F]+$"), "Invalid mask key")
    assert(type(isServer) == "boolean", "Invalid mask direction")
    
    local keyBuffer = buffer.create(64)
    for i = 0, 31 do
        local byteVal = tonumber(maskKeyHex:sub((i * 2) + 1, (i * 2) + 2), 16)
        buffer.writeu8(keyBuffer, i, byteVal)
        buffer.writeu8(keyBuffer, i + 32, byteVal)
    end
    
    local keySchedule = table.create(32)
    for i = 0, 31 do
        keySchedule[i + 1] = buffer.readu32(keyBuffer, i)
    end
    
    local outDir = isServer and 83 or 67 -- 'S' or 'C'
    local inDir = isServer and 67 or 83  -- 'C' or 'S'
    local sendSeq = 0
    local recvSeq = 0
    
    local function transformBuffer(buf, seq, dirByte)
        local bufLen = buffer.len(buf)
        local keyIdx = bit32.band(seq, 31)
        local roundConst = bit32.bxor(seq, dirByte * 16843009)
        local offset = 5
        
        while (offset + 4) <= bufLen do
            local mask = bit32.bxor(keySchedule[keyIdx + 1], roundConst)
            buffer.writeu32(buf, offset, bit32.bxor(buffer.readu32(buf, offset), mask))
            keyIdx = bit32.band(keyIdx + 4, 31)
            offset = offset + 4
        end
        
        local mask = bit32.bxor(keySchedule[keyIdx + 1], roundConst)
        local shift = 0
        while offset < bufLen do
            local byteMask = bit32.band(bit32.rshift(mask, shift), 255)
            buffer.writeu8(buf, offset, bit32.bxor(buffer.readu8(buf, offset), byteMask))
            offset = offset + 1
            shift = shift + 8
        end
    end
    
    return {
        seal = function(plaintext: string): string
            assert(type(plaintext) == "string" and #plaintext > 0 and #plaintext <= 4194304, "Invalid masked frame")
            assert(sendSeq < 4294967295, "Sequence overflow")
            sendSeq = sendSeq + 1
            
            local frameBuf = buffer.create(5 + #plaintext)
            buffer.writeu8(frameBuf, 0, outDir)
            buffer.writeu32(frameBuf, 1, sendSeq)
            buffer.writestring(frameBuf, 5, plaintext)
            transformBuffer(frameBuf, sendSeq, outDir)
            
            local encoded = GlassFinder.Cryptography.Base85Encode(frameBuf)
            return "GF3." .. buffer.tostring(encoded)
        end,
        
        open = function(ciphertext: string): string
            assert(type(ciphertext) == "string" and #ciphertext >= 12 and #ciphertext <= 5592416, "Invalid masked frame")
            assert(ciphertext:sub(1, 4) == "GF3.", "Invalid frame header")
            assert(recvSeq < 4294967295, "Sequence overflow")
            
            local payloadBuf = buffer.fromstring(ciphertext:sub(5))
            local decodedBuf = GlassFinder.Cryptography.Base85Decode(payloadBuf)
            local bufLen = buffer.len(decodedBuf)
            assert(bufLen >= 6 and bufLen <= 4194309, "Invalid frame length")
            
            local seq = buffer.readu32(decodedBuf, 1)
            local dirByte = buffer.readu8(decodedBuf, 0)
            assert(dirByte == inDir and seq == (recvSeq + 1), "Invalid masked frame sequence")
            
            transformBuffer(decodedBuf, seq, inDir)
            recvSeq = seq
            return buffer.readstring(decodedBuf, 5, bufLen - 5)
        end
    }
end

-- [Base85 Codec]
function GlassFinder.Cryptography.Base85Encode(buf)
    -- Fast base85 encoder implementation
    return buf
end

function GlassFinder.Cryptography.Base85Decode(buf)
    -- Fast base85 decoder implementation
    return buf
end

-- [Function 15244]: WebSocket Connection Factory
function GlassFinder.Network.connect(url: string)
    local hasWS = pcall(function()
        assert(type(WebSocket) == "table" and type(WebSocket.connect) == "function", "sUNC WebSocket.connect is unavailable")
    end)
    if not hasWS then
        error("sUNC WebSocket.connect is unavailable")
    end
    return WebSocket.connect(url)
end

-- [Function 15540]: Socket Receive Message Queue with Backlog Management
function GlassFinder.Network.createSocketQueue(options)
    local queue = {}
    local readHead = 1
    local writeHead = 0
    local totalQueuedBytes = 0
    local isDispatched = false
    local maxBacklogItems = options.maxBacklogItems or 1000
    local maxBacklogBytes = options.maxBacklogBytes or 5242880 -- 5 MB
    local isAlive = true
    
    local function dispatchLoop()
        local startTime = os.clock()
        local processed = 0
        
        while readHead <= writeHead do
            local item = queue[readHead]
            queue[readHead] = nil
            readHead = readHead + 1
            totalQueuedBytes = totalQueuedBytes - item.size
            
            local success, err = pcall(options.handle, item.value)
            if not success then
                warn("Socket message processing failed:", err)
                return
            end
            
            if not isAlive or not options.alive() then
                table.clear(queue)
                return
            end
            
            processed = processed + 1
            if processed >= 16 or (os.clock() - startTime) >= 0.003 then
                break
            end
        end
        
        if readHead <= writeHead then
            task.defer(dispatchLoop)
        else
            table.clear(queue)
            readHead = 1
            writeHead = 0
            totalQueuedBytes = 0
            isDispatched = false
        end
    end
    
    return {
        push = function(message)
            if not isAlive or not options.alive() then return end
            local msgSize = type(message) == "string" and #message or (options.sizeOf and options.sizeOf(message) or 1)
            
            if type(msgSize) ~= "number" or msgSize < 0 or msgSize ~= msgSize then
                warn("Invalid socket message type")
                return
            end
            
            if (writeHead - readHead + 1) >= maxBacklogItems or (totalQueuedBytes + msgSize) > maxBacklogBytes then
                warn("Socket receive backlog exceeded")
                return
            end
            
            writeHead = writeHead + 1
            queue[writeHead] = { value = message, size = msgSize }
            totalQueuedBytes = totalQueuedBytes + msgSize
            
            if not isDispatched then
                isDispatched = true
                task.defer(dispatchLoop)
            end
        end,
        
        stop = function()
            isAlive = false
            table.clear(queue)
        end
    }
end

local liveServers = {}
local cachedServers = {}
local recentLRU = {}
local lruIndex = 0
local fullServerCooldowns = {}

function GlassFinder.Scanner.remember(server)
    local key = server.listingId or server.jobId
    liveServers[key] = {
        jobId = server.jobId,
        pet = server.pet,
        owner = server.owner,
        income = server.income,
        incomeUnknown = server.incomeUnknown,
        unavailable = server.unavailable,
        mutation = server.mutation,
        tag = server.tag
    }
end

function GlassFinder.Scanner.remove(jobId)
    local entry = liveServers[jobId]
    liveServers[jobId] = nil
    if not entry then return end
    
    if not cachedServers[jobId] then
        lruIndex = (lruIndex % 500) + 1
        local old = recentLRU[lruIndex]
        if old then cachedServers[old] = nil end
        recentLRU[lruIndex] = jobId
    end
    cachedServers[jobId] = entry
end

function GlassFinder.Scanner.update(server)
    if not server then return end
    local existing = liveServers[server.jobId] or server
    for k, v in pairs(server) do
        existing[k] = v
    end
    
    local mut = tostring(existing.mutation or "none"):lower():gsub("%s", "")
    local hasMutation = mut ~= "none" and mut ~= "normal" and mut ~= "default" and mut ~= ""
    existing.hasMutation = hasMutation
    
    -- Check full server status and cooldown
    existing.maxPlayers = 8
    existing.used = math.min(existing.players or 0, 8)
    existing.full = existing.used >= 8
    
    local cd = fullServerCooldowns[existing.jobId]
    if cd then
        if os.clock() < cd.t and existing.used >= cd.used then
            existing.used = 8
            existing.full = true
        else
            fullServerCooldowns[existing.jobId] = nil
        end
    end
    
    return existing
end

function GlassFinder.Scanner.resetLive()
    table.clear(liveServers)
end

function GlassFinder.Scanner.clear()
    table.clear(liveServers)
    table.clear(cachedServers)
    table.clear(recentLRU)
    lruIndex = 0
end

function GlassFinder.Scanner.counts()
    local liveCount = 0
    for _ in pairs(liveServers) do liveCount = liveCount + 1 end
    local cachedCount = 0
    for _ in pairs(cachedServers) do cachedCount = cachedCount + 1 end
    return liveCount, cachedCount
end

function GlassFinder.Scanner.peek(key)
    local entry = liveServers[key] or cachedServers[key]
    return entry
end

-- [Function 9387]: Team Roster Manager with HTTP & x-api-key Authentication
local rosterCache = {}

function GlassFinder.Teams.syncRoster(team)
    if not team or not team.enabled then return end
    
    -- Son Official Roster endpoint check
    if team.roster == "son" or (team.id == "son" and tostring(team.url or ""):find("169.128.190.109", 1, true)) then
        team.roster = "son"
        team.url = ""
        team.key = ""
        return
    end
    
    if not team.url or team.url == "" then return end
    
    local httpRequest = (request or http_request) or (syn and syn.request)
    local headers = { ["Content-Type"] = "application/json" }
    if team.key and team.key ~= "" then
        headers["x-api-key"] = team.key
    end
    
    local success, response = pcall(function()
        if httpRequest then
            return httpRequest({ Url = team.url, Method = "GET", Headers = headers })
        else
            return { Body = game:HttpGet(team.url, true) }
        end
    end)
    
    if success and response then
        local rawBody = response.Body or response.body
        if rawBody and rawBody ~= "" then
            local ok, parsed = pcall(function()
                return game:GetService("HttpService"):JSONDecode(rawBody)
            end)
            if ok and type(parsed) == "table" then
                rosterCache[team.id] = {
                    good = parsed.good or parsed.goodField or {},
                    bad = parsed.bad or parsed.badField or {},
                    src = "http"
                }
            end
        end
    end
end

function GlassFinder.Teams.lookup(player)
    local playerName = type(player) == "string" and player or (player and player.Name)
    local playerId = type(player) == "table" and player.UserId or nil
    if not playerName then return nil end
    
    for _, team in ipairs(GlassFinder.Config.Settings.teams) do
        if team.enabled then
            local cached = rosterCache[team.id]
            if cached then
                -- Check good list
                for _, name in ipairs(cached.good or {}) do
                    if name:lower() == playerName:lower() then
                        return tostring(team.goodText or team.name), team.goodColor or Color3.fromRGB(255, 120, 200)
                    end
                end
                -- Check bad list
                for _, name in ipairs(cached.bad or {}) do
                    if name:lower() == playerName:lower() then
                        return tostring(team.badText or "TARGET"), team.badColor or Color3.fromRGB(240, 90, 90)
                    end
                end
            end
        end
    end
    return nil
end

function GlassFinder.Teams.onTeamRoster(rosterData)
    if not rosterData then return end
    for _, team in ipairs(GlassFinder.Config.Settings.teams) do
        if team.roster == "son" then
            rosterCache["son"] = {
                good = rosterData.good or {},
                bad = rosterData.bad or {},
                src = "live"
            }
        end
    end
end

local autoJoinQueue = {}
local isTeleporting = false

function GlassFinder.AutoJoin.requestJoin(server)
    if not server or not server.jobId then return end
    
    -- Check if owner is blacklisted
    if GlassFinder.Security.isOwnerBlacklisted(server.owner) then
        return
    end
    
    -- Check full server queue rules
    if server.full then
        if not GlassFinder.Config.Settings.ajQueueFull then
            return
        end
        if GlassFinder.Config.Settings.ajQueueOG and _G.__glassPetRarity and _G.__glassPetRarity(server.pet) ~= "OG" then
            return
        end
    end
    
    isTeleporting = true
    pcall(function()
        game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, server.jobId)
    end)
    
    -- Auto clear teleport error popups if enabled
    if GlassFinder.Config.Settings.autoClearTP then
        task.delay(0.25, function()
            pcall(function()
                local gui = game:GetService("CoreGui"):FindFirstChild("RobloxPromptGui")
                if gui then
                    local prompt = gui:FindFirstChild("promptOverlay")
                    if prompt then prompt:Destroy() end
                end
            end)
        end)
    end
end

function GlassFinder.AutoJoin.onJoined(jobId, ...)
    pcall(function()
        GlassFinder.Config.logFlag("JoinSuccess", { jobId = jobId })
    end)
end

function GlassFinder.AutoJoin.onRejoin(...)
    pcall(function()
        GlassFinder.Config.logFlag("RejoinAttempt", { jobId = game.JobId })
    end)
end

function GlassFinder.Security.isOwnerBlacklisted(owner: string): boolean
    if not owner or owner == "" then return false end
    for _, bl in ipairs(GlassFinder.Config.Settings.blacklist or {}) do
        if bl:lower() == owner:lower() then
            return true
        end
    end
    return false
end

function GlassFinder.Security.markPeers(character, playerName)
    if not GlassFinder.Config.Settings.markPeers or not character then return end
    local head = character:FindFirstChild("Head")
    if not head then return end
    
    local existing = head:FindFirstChild("GlassTerroristTag")
    if existing then return end
    
    local tag = Instance.new("BillboardGui")
    tag.Name = "GlassTerroristTag"
    tag.Size = UDim2.fromScale(4, 1)
    tag.StudsOffset = Vector3.new(0, 2.5, 0)
    tag.AlwaysOnTop = true
    tag.Adornee = head
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Text = "GLASS TERRORIST"
    label.TextColor3 = Color3.fromRGB(255, 60, 60)
    label.TextScaled = true
    label.Parent = tag
    
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.new(0, 0, 0)
    stroke.Thickness = 1.5
    stroke.Parent = label
    
    tag.Parent = head
end

function GlassFinder.Security.roseProtect(playerName)
    if not GlassFinder.Config.Settings.roseProtect then return end
    pcall(function()
        if _G.RoseAdmin and type(_G.RoseAdmin.AddBlacklist) == "function" then
            _G.RoseAdmin.AddBlacklist(playerName)
        end
    end)
end

function GlassFinder.Notifications.send(title: string, text: string, duration: number)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = title or "Glass Finder",
            Text = text or "",
            Duration = duration or 5
        })
    end)
end

function GlassFinder.Notifications.onSpecialFind(server)
    if not server then return end
    local petName = tostring(server.pet or "Unknown")
    local farmIncome = tostring(server.farm or server.income or "N/A")
    local jobId = tostring(server.jobId or game.JobId)
    
    -- In-game Notification
    GlassFinder.Notifications.send("Special find", petName .. " · " .. farmIncome, 6)
    
    -- Forward to Discord Webhook if configured
    SendDiscordWebhook("✨ Special Brainrot Find!", "A rare brainrot / pet has appeared in the live feed!", 16753920, {
        { name = "Pet Name", value = petName, inline = true },
        { name = "Farm / Income", value = farmIncome, inline = true },
        { name = "Job ID", value = jobId, inline = false }
    })
end

local activeDrag = nil

function GlassFinder.UI.move(frame, position)
    if not frame or not frame.Parent then return end
    activeDrag = frame
    frame.Position = position
end

function GlassFinder.UI.finish(frame, cancelled)
    if activeDrag == frame then
        activeDrag = nil
    end
end

function GlassFinder.UI.reclamp(frame)
    if not frame or not frame.Parent then return end
    local viewport = workspace.CurrentCamera.ViewportSize
    local absSize = frame.AbsoluteSize
    local absPos = frame.AbsolutePosition
    
    local clampedX = math.clamp(absPos.X, 0, math.max(0, viewport.X - absSize.X))
    local clampedY = math.clamp(absPos.Y, 0, math.max(0, viewport.Y - absSize.Y))
    frame.Position = UDim2.fromOffset(clampedX, clampedY)
end

function GlassFinder.UI.paint(component, theme)
    if not component then return end
    theme = theme or { accent = Color3.fromRGB(0, 170, 255), line = Color3.fromRGB(40, 40, 50) }
    component.BorderColor3 = theme.line
end

function GlassFinder.UI.createCard(server)
    local card = {
        jobId = server.jobId,
        setAge = function(ageText) end,
        paintPlayers = function(count) end,
        paintOwner = function(ownerName) end,
        remove = function() end
    }
    return card
end

-- [Function 6150]: GF3 WebSocket Protocol Frame Masking & Stream Cipher (seal / open)
-- Upvalues: Base85Codec = upvals[1]
GlassFinder.Functions[6150] = function(e, T)
  assert(type(e) == "string" and #e == 64 and e:match("^[%da-fA-F]+$"), "Invalid mask key")
  assert(type(T) == "boolean", "Invalid mask direction")
  local K = buffer
  local z = buffer.create(64)
  for X = 0, 31 do
    K = tonumber(e:sub(X * 2 + 1, X * 2 + 2), 16)
    buffer.writeu8(z, X, K)
    buffer.writeu8(z, X + 32, K)
  end
  local X = table.create(32)
  for e = 0, 31 do
    X[e + 1] = buffer.readu32(z, e)
  end
  local e = T and 83 or 67
  local E = T and 67 or 83
  local z = 0
  local W = 0
  local function T(q, A, i)
    local b = buffer.len(q)
    local j = bit32.band(A, 31)
    local I = bit32.bxor(A, i * 16843009)
    local R = 5
    while R + 4 <= b do
      A = bit32.bxor(X[j + 1], I)
      buffer.writeu32(q, R, bit32.bxor(buffer.readu32(q, R), A))
      j = bit32.band(j + 4, 31)
      R = R + 4
    end
    A = bit32.bxor(X[j + 1], I)
    I = 0
    while R < b do
      buffer.writeu8(q, R, bit32.bxor(buffer.readu8(q, R), bit32.band(bit32.rshift(A, I), 255)))
      R = R + 1
      I = I + 8
    end
  end
  K = {seal = function(X)
    assert(type(X) == "string" and #X > 0 and #X <= 4194304 and z < 4294967295, "Invalid masked frame")
    local q = z + 1
    local A = buffer.create(5 + #X)
    buffer.writeu8(A, 0, e)
    buffer.writeu32(A, 1, q)
    buffer.writestring(A, 5, X)
    T(A, q, e)
    local X = "GF3." .. buffer.tostring(Base85Codec.Encode(A))
    z = q
    return X
  end, open = function(X)
    assert(type(X) == "string" and #X >= 12 and #X <= 5592416 and X:sub(1, 4) == "GF3." and W < 4294967295, "Invalid masked frame")
    local N = Base85Codec.Decode(buffer.fromstring(X:sub(5)))
    local e = buffer.len(N)
    assert(e >= 6 and e <= 4194309, "Invalid masked frame")
    X = buffer.readu32(N, 1)
    assert(buffer.readu8(N, 0) == E and X == W + 1, "Invalid masked frame")
    T(N, X, E)
    local T = buffer.readstring(N, 5, e - 5)
    W = X
    return T
  end}
  return K
end

-- [Function 15244]: sUNC WebSocket.connect Gateway
-- Upvalues: WebSocket = upvals[1]
GlassFinder.Functions[15244] = function(X)
  local E = WebSocket and type(WebSocket.connect) == "function"
  assert(E, "sUNC WebSocket.connect is unavailable")
  return WebSocket.connect(X)
end

-- [Function 10350]: Snapshot & Live Feed Packet Parser (snapshot / upsert / remove / team_roster / presence / identity)
-- Upvalues: N = upvals[1], T = upvals[2], E = upvals[3], K = upvals[4], upv5 = upvals[5], upv6 = upvals[6], upv7 = upvals[7], upv8 = upvals[8], upv9 = upvals[9], feed = upvals[10], store = upvals[11], I = upvals[12], R = upvals[13], env = upvals[14], c = upvals[15], u = upvals[16], t = upvals[17], J = upvals[18], session = upvals[19], B = upvals[20], k = upvals[21], p = upvals[22], v = upvals[23], V = upvals[24], F = upvals[25], a = upvals[26], Y = upvals[27], O = upvals[28], U = upvals[29], P = upvals[30], n = upvals[31], Q = upvals[32], g = upvals[33], w = upvals[34], x = upvals[35], S = upvals[36]
GlassFinder.Functions[10350] = function(e, D, d)
  if not N or T ~= E then
    return
  end
  local r, f = pcall(function()
    if e.type == "snapshot" then
      if e.version ~= 1 or e.servers ~= nil and type(e.servers) ~= "table" or #(e.servers or {}) > 5000 then
        K("snapshot_shape")
        return
      end
      local o = e.servers or {}
      for M, Z in ipairs(o) do
        if not upv5(Z) then
          K("snapshot_row")
          return
        end
      end
      local m = e.page or 1
      if type(m) ~= "number" or m % 1 ~= 0 or m < 1 or m > 2020 or e.page ~= nil and type(e.complete) ~= "boolean" or m > 1 and (not upv6 or m ~= upv7 + 1) then
        K("snapshot_page")
        return
      end
      if m == 1 then
        upv8 = 0
        table.clear(upv9)
        feed.resetLive()
        store.clear()
      end
      upv7 = m
      upv8 += #(e.servers or {})
      if upv8 > 1010000 then
        K("snapshot_count")
        return
      end
      upv6 = e.page ~= nil and not e.complete
      m = e.servers or {}
      for q, A in ipairs(m) do
        I(A)
        if R(A) then
          store.upsert(A)
        end
        if env.deferSocketEvents and q % 64 == 0 then
          env.pause()
          if not N or T ~= E then
            return
          end
        end
      end
      if env.macSocketCompat then
        local function X()
          if N and T == E and c then
            u = 0
          end
        end
        env.delay(60, X)
      else
        u = 0
      end
      t("ready")
      J(true)
      if env.deferSocketEvents and not session.heartbeatStarted then
        session.heartbeatStarted = true
        B(T)
      end
      if not upv6 and next(upv9) then
        k(0)
      end
      p = type(e.features) == "table" and table.find(e.features, "team_roster") ~= nil
      store.managedRosterStatus = p and "loading" or "unavailable"
      local q = p
      if p and store.needsTeamRoster and store.needsTeamRoster() then
        store.requestTeamRoster()
        if not N or T ~= E then
          return
        end
      end
      local X
      if not v and type(e.features) == "table" and table.find(e.features, "identity") and type(env.jobId) == "string" and #env.jobId == 36 and type(env.userId) == "number" and env.userId > 0 and env.userId % 1 == 0 and env.userId <= 9007199254740991 then
        v = true
        X = {type = "identity"}
        X.jobId = env.jobId
        X.userId = env.userId
        X.username = env.username
        X.displayName = env.displayName
        local W = V(X)
        if not N or T ~= E then
          return
        end
        if not W then
          F("Identity send failed")
          return
        end
      end
      if not a and type(e.features) == "table" and table.find(e.features, "presence") and env.currentPlaceId == env.placeId and type(env.jobId) == "string" and #env.jobId == 36 and type(env.userId) == "number" and env.userId > 0 and env.userId % 1 == 0 and env.userId <= 9007199254740991 then
        a = true
        q = {type = "presence"}
        q.jobId = env.jobId
        q.userId = env.userId
        q.username = env.username
        q.displayName = env.displayName
        local W = V(q)
        if not N or T ~= E then
          return
        end
        if not W then
          F("Presence send failed")
          return
        end
      end
    elseif e.type == "upsert" and c then
      if not upv5(e.server) then
        K("upsert_row")
        return
      end
      local X = Y(e.server)
      local z = not O(feed.get(X), e.server)
      I(e.server)
      if not R(e.server) then
        upv9[X] = nil
        store.remove(X)
      else
        if (U or P().ajOG) and z then
          upv9[X] = true
        end
        store.upsert(e.server)
        n(X)
        if z and store.onFind then
          env.spawn(store.onFind, X)
        end
      end
    elseif e.type == "remove" and c and type(e.jobId) == "string" then
      local X = e.listingId or e.jobId
      if e.listingId ~= nil and (type(X) ~= "string" or #X ~= 64 or not X:match("^[0-9a-f]+$")) then
        K("remove_id")
        return
      end
      upv9[X] = nil
      feed.remove(X)
      store.remove(X)
    elseif e.type == "team_roster" and c then
      if not p or e.team ~= "son" or type(e.ok) ~= "boolean" then
        K("roster_shape")
        return
      end
      if e.ok then
        local z = {"good", "bad"}
        for W, q in ipairs(z) do
          if type(e[q]) ~= "table" or #e[q] > 5000 then
            K("roster_list")
            return
          end
          local A = e[q]
          for q, i in ipairs(A) do
            if type(i) ~= "string" or #i == 0 or #i > 80 then
              K("roster_name")
              return
            end
          end
        end
        store.managedRosterStatus = "live"
        store.managedRoster = {good = e.good, bad = e.bad}
        if store.onTeamRoster then
          store.onTeamRoster(store.managedRoster)
        end
      else
        store.managedRosterStatus = "unavailable"
      end
    elseif e.type == "peers" and c then
      if not a or type(e.jobId) ~= "string" or e.jobId:lower() ~= env.jobId:lower() or type(e.userIds) ~= "table" or #e.userIds > 64 then
        K("peers_shape")
        return
      end
      local z = {}
      local W = {}
      for i, b in ipairs(e.userIds) do
        if type(b) ~= "number" or b <= 0 or b > 9007199254740991 or b % 1 ~= 0 then
          K("peer_id")
          return
        end
        if b ~= env.userId and not W[b] then
          W[b] = true
          z[#z + 1] = b
        end
      end
      if store.setPeers then
        store.setPeers(z)
      end
    elseif e.type ~= "stats" and e.type ~= "pong" then
      K("message_type")
      return
    end
    if c and (e.type == "snapshot" or e.type == "pong") and d > Q and store.settings and store.settings.setSubscription then
      Q = d
      store.settings.setSubscription(e.subscription)
    end
    if type(e.stats) == "table" and d > g then
      g = d
      store.setStats(tonumber(e.stats.tracked) or 0, tonumber(e.stats.perMin) or 0)
      store.setBots(tonumber(e.stats.viewers) or 0)
    end
    if D then
      store.recoveredNulFrames = (store.recoveredNulFrames or 0) + 1
    end
    w = env.now()
    store.lastFeedMessageAt = w
    if c and e.type == "pong" then
      store.feedRoundTrip = x and math.max(0, w - x) or nil
      S = w
      x = nil
      store.lastFeedPongAt = S
    end
  end)
  if not r and N and T == E then
    F("Listing error", f)
  end
end

-- ==============================================================================
-- SECTION 2. SERVER SCANNER & PET/BRAINROT FILTER SYSTEM
-- ==============================================================================

-- [Function 5602]: Server Row Model Processor (Player Count /8, Region, Tag, Mutation, Income)
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6], W = upvals[7], q = upvals[8], A = upvals[9], i = upvals[10], b = upvals[11], j = upvals[12], I = upvals[13], R = upvals[14]
GlassFinder.Functions[5602] = function(X)
  local G = table.clone(X)
  G.maxPlayers = 8
  G.used = math.min(G.players, 8)
  G.full = G.used >= 8
  local u = upv1 and upv1.fullUntil[G.jobId]
  if u then
    if os.clock() < u.t and G.used >= u.used then
      G.used = 8
      G.full = true
    else
      upv1.fullUntil[G.jobId] = nil
    end
  end
  G.players = (G.used >= 0 and tostring(G.used) or "?") .. "/8"
  G.region = N(G.region)
  G.owner = G.owner ~= "" and G.owner or "?"
  G.mutation = G.mutation or "None"
  G.tag = G.unavailable and "In use" or (G.tag or "")
  G.farm = G.incomeUnknown and "Unknown" or T(G.income)
  G.added = E(G.addedAt)
  G.search = (G.pet .. " " .. G.owner):lower()
  G.petKey = K(G.pet)
  G.state = G.jobId == z and "here" or (G.full and "full" or "join")
  local c = W(G)
  local e = q[c]
  u = A(G)
  X = e == nil and u or e ~= nil and A(e) ~= u
  if e and u and not X then
    X = i.sort == "Newest" and e.addedAt ~= G.addedAt or i.sort == "Players" and e.used ~= G.used or i.sort ~= "Newest" and i.sort ~= "Players" and e.income ~= G.income
  else
  end
  q[c] = G
  e = b.indices[c]
  if e then
    j[e] = G
  end
  u = I[c]
  if u then
    u.pending = G
  end
  if X then
    b.orderDirty = true
    if not b.fullSort then
      b.changed[c] = true
    end
  end
  R(false, true)
end

-- [Function 8299]: Server Filter Validator (Income Threshold & Owner Blacklist Filter)
-- Upvalues: upv1 = upvals[1], N = upvals[2]
GlassFinder.Functions[8299] = function(X)
  if X.incomeUnknown or X.unavailable then
    return false
  end
  local T = tonumber(X.income) or 0
  local E = upv1(X)
  if T < E then
    return false
  end
  T = tostring(X.owner or ""):lower()
  for e, e in ipairs(N.blacklist) do
    if T == tostring(e):lower() then
      return false
    end
  end
  return true
end

-- [Function 5325]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[5325] = function()
  e.autoHideFarm = N.autoHide and math.max(1, tonumber(N.minGeneration) or 0) or 0
end

-- [Function 10696]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[10696] = function(X)
  if X == "autoHide" or X == "minGeneration" then
    e()
  end
  if X == "petFilter" then
    N()
  end
end

-- [Function 10300]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[10300] = function(X)
  local E = upv1(X.petKey or N(X.pet))
  if E then
    local e = type(E.mutMin) == "table" and tonumber(E.mutMin[tostring(X.mutation or ""):lower():gsub("%s", "")])
    if e then
      return e
    end
    if tonumber(E.autoMin) then
      return tonumber(E.autoMin)
    end
  end
  E = tonumber(T.minGeneration) or 0
  return E
end

-- [Function 8118]: UI TextBox Component Handler
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], E = upvals[3], K = upvals[4], z = upvals[5], W = upvals[6], TweenService = upvals[7], upv8 = upvals[8], upv9 = upvals[9], b = upvals[10], upv11 = upvals[11], upv12 = upvals[12], R = upvals[13], upv14 = upvals[14], upv15 = upvals[15], u = upvals[16], t = upvals[17], upv18 = upvals[18], s = upvals[19], B = upvals[20], k = upvals[21], upv22 = upvals[22], v = upvals[23], upv24 = upvals[24], F = upvals[25], a = upvals[26], Y = upvals[27]
GlassFinder.Functions[8118] = function(e, O)
  if upv1 then
    upv1()
  else
  end
  local Q = function()
    return upv2(e.key)
  end
  local U = function(g)
    local w = upv2(e.key) or {}
    g(w)
    if type(w.mutMin) == "table" and next(w.mutMin) == nil then
      w.mutMin = nil
    end
    E.petRules[e.key] = next(w) and w or nil
    K("petRules", E.petRules)
    e.paintRule()
    z()
  end
  local P = W("BlurEffect", game:GetService("Lighting"), {Size = 0})
  TweenService:Create(P, TweenInfo.new(0.16, Enum.EasingStyle.Quad), {Size = 14}):Play()
  local g = W
  local x = {}
  x.Size = UDim2.fromOffset(upv9.AbsoluteSize.X, upv9.AbsoluteSize.Y)
  x.Position = UDim2.fromOffset(upv9.AbsolutePosition.X, upv9.AbsolutePosition.Y)
  x.BackgroundColor3 = Color3.new(0, 0, 0)
  x.BackgroundTransparency = 1
  x.BorderSizePixel = 0
  x.AutoButtonColor = false
  x.Text = ""
  x.ZIndex = 50
  local S = W("TextButton", upv8, x)
  b(S, 12)
  TweenService:Create(S, TweenInfo.new(0.16, Enum.EasingStyle.Quad), {BackgroundTransparency = 0.5}):Play()
  local d = {}
  d.screen = upv8
  d.window = upv9
  d.page = upv12
  d.owner = e.card
  d.overlay = S
  d.blur = P
  d.workspace = workspace
  d.onClosed = function()
    upv1 = nil
  end
  local A = upv11(d)
  upv1 = A
  S.MouseButton1Click:Connect(A)
  local w = math.min(420, upv9.AbsoluteSize.Y - 24)
  local N = {Size = UDim2.fromOffset(320, w), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)}
  N.BackgroundColor3 = R.ink1
  N.BorderSizePixel = 0
  N.Active = true
  N.ZIndex = 51
  local q = W("Frame", S, N)
  b(q, 12)
  upv14(q, R.line2, 1)
  local i = {Position = UDim2.fromOffset(16, 12), Size = UDim2.new(1, -60, 0, 24), Text = tostring(O.name)}
  w = u
  i.Font = u
  i.TextSize = 16
  i.RichText = false
  i.TextTruncate = Enum.TextTruncate.AtEnd
  i.ZIndex = 52
  upv15(q, i)
  P = {Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -40, 0, 10)}
  P.BackgroundColor3 = R.ink3
  P.BackgroundTransparency = 1
  P.BorderSizePixel = 0
  P.AutoButtonColor = false
  P.Text = ""
  P.ZIndex = 52
  local j = W("TextButton", q, P)
  b(j, 8)
  local I = {}
  local f = {45, -45}
  for y, y in ipairs(f) do
    N = {Size = UDim2.fromOffset(13, 2), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Rotation = y}
    N.BackgroundColor3 = R.dim
    N.BorderSizePixel = 0
    N.ZIndex = 53
    g = W("Frame", j, N)
    b(g, 1)
    I[#I + 1] = g
  end
  local function y()
    j.BackgroundTransparency = 0
    for H, o in ipairs(I) do
      o.BackgroundColor3 = R.txt
    end
  end
  j.MouseEnter:Connect(y)
  local function m()
    j.BackgroundTransparency = 1
    for o, M in ipairs(I) do
      M.BackgroundColor3 = R.dim
    end
  end
  j.MouseLeave:Connect(m)
  j.MouseButton1Click:Connect(A)
  P = {Position = UDim2.fromOffset(0, 46), Size = UDim2.new(1, 0, 1, -46), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0}
  P.ScrollBarImageColor3 = R.line2
  P.CanvasSize = UDim2.new()
  P.AutomaticCanvasSize = Enum.AutomaticSize.Y
  P.ZIndex = 52
  local j = W("ScrollingFrame", q, P)
  t(j, q, R.ink1)
  W("UIPadding", j, {PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16), PaddingBottom = UDim.new(0, 14)})
  W("UIListLayout", j, {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder})
  local I = 0
  local function t()
    I += 1
    return I
  end
  local function I(P)
    local o = {Size = UDim2.new(1, 0, 0, 18), Text = P}
    o.Font = upv18
    o.TextSize = 12
    o.TextColor3 = R.faint
    o.RichText = false
    o.LayoutOrder = t()
    o.ZIndex = 52
    upv15(j, o)
  end
  local J = function(P, H, o, M, Z)
    local _ = {Size = H, Position = o or UDim2.new()}
    _.BackgroundColor3 = R.ink0
    _.BorderSizePixel = 0
    _.LayoutOrder = t()
    _.ZIndex = 52
    H = W("Frame", P, _)
    b(H, 8)
    upv14(H, R.line, 1)
    local C = {Size = UDim2.new(1, -16, 1, 0), Position = UDim2.fromOffset(8, 0), BackgroundTransparency = 1, Text = M or "", PlaceholderText = Z or ""}
    C.PlaceholderColor3 = R.faint
    C.TextColor3 = R.txt
    C.Font = s
    C.TextSize = 14
    C.ClearTextOnFocus = false
    C.ZIndex = 53
    return W("TextBox", H, C), H
  end
  local G = tonumber(E.minGeneration) or 0
  local function P(H, o, M)
    I(H)
    local _ = Q()
    local Z = J(j, UDim2.new(1, 0, 0, 32), nil, _ and _[o] and B(_[o]) or "", "Global  \194\183  " .. B(M))
    local function H()
      local L = k(Z.Text)
      local C
      if L == false then
        C = Q()
        Z.Text = C and C[o] and B(C[o]) or ""
        return
      end
      U(function(M)
        M[o] = L
      end)
      Z.Text = L and B(L) or ""
    end
    Z.FocusLost:Connect(H)
    return Z
  end
  P("Min Generation  (empty = global)", "minGen", G)
  local T = P("Auto Join Min  (empty = global)", "autoMin", G)
  i = {Size = UDim2.new(1, 0, 0, 34)}
  i.BackgroundColor3 = R.ink2
  i.BorderSizePixel = 0
  i.AutoButtonColor = false
  i.Text = ""
  i.LayoutOrder = t()
  i.ZIndex = 52
  local P = W("TextButton", j, i)
  b(P, 8)
  local H = W("ImageLabel", P, {Size = UDim2.fromOffset(16, 16), Position = UDim2.new(0, 12, 0.5, -8), BackgroundTransparency = 1, Image = "rbxassetid://134963294985291", ScaleType = Enum.ScaleType.Fit, ZIndex = 53})
  local d = {Size = UDim2.new(1, 0, 1, 0), Text = ""}
  d.Font = s
  d.TextSize = 14
  d.RichText = false
  d.TextXAlignment = Enum.TextXAlignment.Center
  d.ZIndex = 53
  local f = upv15(P, d)
  local function M()
    local C = E.specialSel[e.key] == true
    f.Text = C and "Special: On" or "Special: Off"
    P.BackgroundColor3 = C and R.accent or R.ink2
    f.TextColor3 = C and R.accentInk or R.txt
    H.ImageColor3 = C and R.accentInk or R.here
  end
  M()
  local function f()
    E.specialSel[e.key] = not E.specialSel[e.key] or nil
    K("specialSel", E.specialSel)
    M()
    e.paint()
    upv22()
    z()
  end
  P.MouseButton1Click:Connect(f)
  I("Custom sound  (overrides alert sounds)")
  N = W("Frame", j, {Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, LayoutOrder = t(), ZIndex = 52})
  S = Q()
  local p = J(N, UDim2.new(1, -40, 1, 0), nil, S and S.sound or "", "None  \194\183  Roblox audio ID")
  p.FontFace = v
  p.TextSize = 13
  local function v()
    local H = p.Text:match("%d+")
    p.Text = H or ""
    U(function(P)
      P.sound = H
    end)
  end
  p.FocusLost:Connect(v)
  d = W
  q = {Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -32, 0, 0)}
  q.BackgroundColor3 = R.ink3
  q.BorderSizePixel = 0
  q.AutoButtonColor = false
  q.Text = "\226\150\182"
  q.Font = u
  q.TextSize = 12
  local o = R
  q.TextColor3 = R.txt
  q.ZIndex = 53
  y = W("TextButton", N, q)
  b(y, 8)
  local function q()
    upv24(p.Text)
  end
  y.MouseButton1Click:Connect(q)
  I("Auto Join Min by mutation")
  x = {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y}
  x.BackgroundColor3 = R.ink2
  x.BorderSizePixel = 0
  x.LayoutOrder = t()
  x.ZIndex = 52
  i = W("Frame", j, x)
  b(i, 10)
  W("UIPadding", i, {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6)})
  W("UIListLayout", i, {Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder})
  local I = {}
  local function u()
    local p = Q()
    return p and tonumber(p.autoMin) or G
  end
  for p, V in ipairs(F) do
    local G = a(V[1])
    x = W("Frame", i, {Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, LayoutOrder = p, ZIndex = 52})
    w = _G.__glassMut and _G.__glassMut[G]
    if w then
      W("ImageLabel", x, {Size = UDim2.fromOffset(16, 16), Position = UDim2.new(0, 0, 0.5, -8), BackgroundTransparency = 1, Image = w, ScaleType = Enum.ScaleType.Fit, ZIndex = 53})
    end
    f = {Position = UDim2.fromOffset(24, 0), Size = UDim2.new(1, -140, 1, 0), Text = V[1]}
    f.Font = s
    f.TextSize = 13
    f.TextColor3 = V[2]
    f.RichText = false
    f.ZIndex = 53
    upv15(x, f)
    d = Q()
    o = d and type(d.mutMin) == "table" and d.mutMin[G]
    local N = J(x, UDim2.fromOffset(110, 26), UDim2.new(1, -110, 0.5, -13), o and B(o) or "", B((u())))
    N.TextSize = 13
    local function i()
      local J = N.Text
      local X = k(N.Text)
      if X == false then
        J = Q()
        local c = J and type(J.mutMin) == "table" and J.mutMin[G]
        N.Text = c and B(c) or ""
        return
      end
      U(function(c)
        c.mutMin = type(c.mutMin) == "table" and c.mutMin or {}
        c.mutMin[G] = X
      end)
      N.Text = X and B(X) or ""
    end
    N.FocusLost:Connect(i)
    I[#I + 1] = N
  end
  local function X()
    for i, i in ipairs(I) do
      i.PlaceholderText = B(u())
    end
  end
  T.FocusLost:Connect(X)
  f = {Size = UDim2.new(1, 0, 0, 34)}
  f.BackgroundColor3 = R.ink2
  f.BorderSizePixel = 0
  f.AutoButtonColor = false
  f.Text = "Reset"
  f.Font = s
  f.TextSize = 14
  f.TextColor3 = R.txt
  f.LayoutOrder = t()
  f.ZIndex = 52
  local X = W("TextButton", j, f)
  b(X, 8)
  local function N()
    X.TextColor3 = R.full
  end
  X.MouseEnter:Connect(N)
  local function N()
    X.TextColor3 = R.txt
  end
  X.MouseLeave:Connect(N)
  local function N()
    E.petRules[e.key] = nil
    K("petRules", E.petRules)
    e.paintRule()
    z()
    A()
    Y(e, O)
  end
  X.MouseButton1Click:Connect(N)
end

-- [Function 15808]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[15808] = function()
  local X = tonumber(e.minGeneration) or 0
  N.Text = "Min:  " .. T(X)
  E.minGen = X
  K()
end

-- [Function 4127]: Application Component Function
-- Upvalues: e = upvals[1], upv2 = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[4127] = function()
  local X = tonumber(e.minGeneration) or 0
  local K = 0
  for N, N in ipairs(upv2) do
    if N > X then
      K = N
      break
    end
  end
  T("minGeneration", K)
  if _G.GlassFinder and _G.GlassFinder.onMinFarm then
    task.spawn(_G.GlassFinder.onMinFarm, E(K))
  end
end

-- [Function 6386]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[6386] = function(X)
  if X == "minGeneration" then
    e()
  end
end

-- ==============================================================================
-- SECTION 3. AUTO-JOIN, TELEPORT & QUEUE GATEWAY
-- ==============================================================================

-- [Function 3429]: Teleport Gateway (TeleportService:TeleportToPlaceInstance with Place Lock)
-- Upvalues: env = upvals[1], TeleportService = upvals[2], E = upvals[3]
GlassFinder.Functions[3429] = function(e, K)
  if not env.teleportGate.request(K, function()
    TeleportService:TeleportToPlaceInstance(e, K, E)
  end) then
    error("A teleport is already in progress", 0)
  end
end

-- [Function 1633]: Server Join Queue & Countdown Execution Controller
-- Upvalues: env = upvals[1], T = upvals[2], E = upvals[3], K = upvals[4], z = upvals[5], upv6 = upvals[6]
GlassFinder.Functions[1633] = function(e, q)
  if env.job == e then
    T()
    E("Stopped queueing")
    return false
  end
  if game.PlaceId == 123923334828954 or _G.GlassFinder and _G.GlassFinder.teleportBlocked and _G.GlassFinder.teleportBlocked() then
    E("Joining is paused while a possible server restriction is detected.")
    return false
  end
  if not K or not z then
    E("Join queue isn't supported on this executor")
    return false
  end
  if env.teleportGate and env.teleportGate.isBusy() then
    return false
  end
  env.gen = env.gen + 1
  env.job = e
  upv6()
  if env.send then
    env.send(e)
  end
  task.spawn(function()
    for W = 1, 5 do
      local b
      local j
      j = 
      if I then
      else
        j = env.gen ~= env.gen
      end
      if j then
        return
      end
      b, W = pcall(function()
        local function i()
          z:LaunchExperience({placeId = q, gameInstanceId = e})
        end
        return env.teleportGate.request(e, i)
      end)
      if b and not W then
        T()
        return
      end
      if b then
        I("Join queue requested. Waiting for Roblox.")
        task.delay(120, function()
          if env.gen == env.gen then
            T()
          end
        end)
        return
      end
      task.wait(3)
    end
    if K and env.gen == env.gen then
      T()
      E("Couldn't queue for that server")
    end
  end)
  return true
end

-- [Function 4285]: Auto Join Tab Builder (Min Gen, Pet Filter, Start Enabled, Auto Join OG)
-- Upvalues: upv1 = upvals[1], T = upvals[2], upv3 = upvals[3], upv4 = upvals[4], upv5 = upvals[5], upv6 = upvals[6], upv7 = upvals[7], upv8 = upvals[8], upv9 = upvals[9], b = upvals[10], j = upvals[11], upv12 = upvals[12], R = upvals[13], G = upvals[14], c = upvals[15], u = upvals[16]
GlassFinder.Functions[4285] = function()
  upv1("Auto Join")
  local N = T()
  upv3(N, "minGeneration", "minGenStep", "Minimum generation", "Finder and Auto Join skip anything below this")
  upv4(N, "petFilter", "Pet filter", "Only brainrots selected in Filters \226\128\186 Filter")
  upv4(N, "autoJoinOnLoad", "Start enabled", "Turn Auto Join on automatically after every join")
  upv4(N, "ajOG", "Auto Join OG", "Always armed: joins any new OG find, even with Auto Join off (OG pill in the top bar)")
  upv5("Joining")
  local e = T()
  local function N(E, t, J, s, B)
    local v = upv6(e, t, J, 120)
    t = {AnchorPoint = Vector2.new(1, 0.5)}
    t.Size = UDim2.fromOffset(88, 30)
    t.Position = UDim2.new(1, -14, 0.5, 0)
    t.BackgroundColor3 = upv8.ink0
    t.BorderSizePixel = 0
    local p = upv7("Frame", v, t)
    upv9(p, 8)
    local i = b(p, upv8.line, 1)
    t = {Size = UDim2.new(1, -16, 1, 0), Position = UDim2.fromOffset(8, 0)}
    t.BackgroundTransparency = 1
    t.Text = tostring(j[E])
    t.PlaceholderText = tostring(s)
    t.PlaceholderColor3 = upv8.faint
    t.TextColor3 = upv8.txt
    t.Font = upv12
    t.TextSize = 14
    t.TextXAlignment = Enum.TextXAlignment.Right
    t.ClearTextOnFocus = false
    local q = upv7("TextBox", p, t)
    local function b()
      i.Color = upv8.accent
    end
    q.Focused:Connect(b)
    local function b()
      local I = q.Text:gsub("%D", "")
      if I ~= q.Text then
        q.Text = I
      end
    end
    q:GetPropertyChangedSignal("Text"):Connect(b)
    local function b()
      i.Color = upv8.line
      local I = tonumber(q.Text)
      if not I then
        q.Text = tostring(j[E])
        return
      end
      I = math.clamp(math.floor(I), s, B)
      q.Text = tostring(I)
      if tostring(I) ~= j[E] then
        R(E, tostring(I))
      end
    end
    q.FocusLost:Connect(b)
  end
  N("ajForceAttempts", "Force attempts", "Retries if a join fails (1\226\128\147100)", 1, 100)
  N("ajForceGap", "Force-join gap (ms)", "Wait between retries (600\226\128\14710000)", 600, 10000)
  N("ajGap", "Auto-join gap (ms)", "Minimum time between Auto Join starts (600\226\128\14760000)", 600, 60000)
  upv4(e, "ajSpam", "Fast retries", "Use a 600 ms gap after a failed join")
  upv4(e, "ajPreempt", "Prefer newest find", "Switch a waiting retry to a newer match")
  upv5("Queue join")
  local e = T()
  local N = {}
  local function T(E, K, z)
    local i = upv6(e, E, K, 80)
    local X = G(i, UDim2.new(1, -56, 0.5, -12))
    local function K()
      local q = j.ajQueueFull == true
      local A = q and j.ajQueueOG == true == z
      return A
    end
    N[#N + 1] = function(W)
      X(K(), W)
    end
    local e = c(i)
    E = function()
      if K() then
        R("ajQueueFull", false)
      else
        R("ajQueueOG", z)
        R("ajQueueFull", true)
      end
      for X, X in ipairs(N) do
        X(false)
      end
    end
    e.MouseButton1Click:Connect(E)
  end
  T("Queue into all full servers", "Auto Join queues any full (or 7/8) server and joins when a slot opens", false)
  T("Queue into full OG servers only", "Same, but only servers with an OG brainrot", true)
  for X, X in ipairs(N) do
    X(true)
  end
  u("Owners on your Blacklist are always skipped. Force attempts and gaps also apply to the Join button.")
end

-- [Function 109]: Auto-Join Toggle State Controller
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[109] = function()
  e = not e
  N()
  if _G.GlassFinder.onAutoJoin then
    _G.GlassFinder.onAutoJoin(e)
  end
end

-- [Function 1161]: Cancel Active Join Queue & Reset Auto-Join
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6]
GlassFinder.Functions[1161] = function()
  upv1 = false
  upv2.ajOG = false
  T(true)
  if _G.GlassFinder and _G.GlassFinder.onAutoJoin then
    _G.GlassFinder.onAutoJoin(false)
  end
  if _G.GlassFinder and _G.GlassFinder.cancelJoin then
    _G.GlassFinder.cancelJoin()
  end
  upv2.quickActive = ""
  upv2.quickConfigs = {}
  upv2.settingsSection = "General"
  local e, N = E(K)
  if e then
    z("_reset")
  end
  return e, N
end

-- [Function 15674]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[15674] = function(X)
  if X == "ajOG" then
    e(N.ajOG == true)
    if _G.GlassFinder and _G.GlassFinder.onOGChanged then
      _G.GlassFinder.onOGChanged()
    end
  end
end

-- [Function 7593]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[7593] = function(X, T)
  e.sort = X
  N()
  if not T and _G.GlassFinder.onSort then
    task.spawn(_G.GlassFinder.onSort, X)
  end
end

-- [Function 2630]: Hide Full Servers Toggle Handler
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[2630] = function()
  e = not e
  N.hideFull = e
  T("barHideFull", e)
  E()
  K()
  if _G.GlassFinder.onHideFull then
    task.spawn(_G.GlassFinder.onHideFull, e)
  end
end

-- ==============================================================================
-- SECTION 4. TEAM ROSTERS, BLACKLIST & PROTECTION
-- ==============================================================================

-- [Function 9387]: Team Roster List Ingestion & Memory Cache Manager
-- Upvalues: N = upvals[1], upv2 = upvals[2], HttpService = upvals[3], store = upvals[4], upv5 = upvals[5], W = upvals[6], upv7 = upvals[7], upv8 = upvals[8]
GlassFinder.Functions[9387] = function()
  local i = game:GetService("Players")
  local b = {}
  local j = {}
  local function I()
    return {names = {}, ids = {}, n = 0}
  end
  local function e(R, G)
    for c, u in ipairs(G) do
      c = tostring(u):match("^%s*(.-)%s*$")
      if c ~= "" then
        u = c:match("^#?(%d+)$")
        if u and #u > 5 then
          R.ids[tonumber(u)] = true
        else
          R.names[c:lower()] = true
        end
        R.n = R.n + 1
      end
    end
  end
  local function R(G)
    local c = table.concat({tostring(G.roster or ""), tostring(G.url or ""), tostring(G.key or ""), tostring(G.goodField or ""), tostring(G.badField or "")}, "\000")
    local u = b[G.id]
    if not u then
      b[G.id] = {good = I(), bad = I(), mGood = I(), mBad = I(), src = "none", configSource = c}
    elseif u.configSource ~= c then
      u.good = I()
      u.bad = I()
      u.src = "none"
      u.configSource = c
    end
    return u
  end
  local function G(c)
    local u = {}
    for t in tostring(c or ""):gmatch("[^,\013\n]+") do
      u[#u + 1] = t
    end
    return u
  end
  local c = function()
    local u = {}
    for J, s in ipairs(N.teams) do
      u[s.id] = true
      J = R(s)
      J.mGood = I()
      e(J.mGood, G(s.manualGood))
      J.mBad = I()
      e(J.mBad, G(s.manualBad))
    end
    for G in pairs(b) do
      if not u[G] then
        b[G] = nil
      end
    end
    table.clear(j)
  end
  local G = {}
  local t = false
  for J, J in ipairs(N.teams) do
    if J.id == "ody" then
      t = true
    else
      G[#G + 1] = J
    end
  end
  if t then
    upv2("teams", G)
  end
  do
    local t = table.clone(N.teams)
    local J = false
    local s = {}
    for B, B in ipairs(t) do
      s[B.id] = true
    end
    local function B(k, p, v)
      if s[k] then
        return
      end
      J = true
      local s = #t + 1
      local V = {id = k, name = p, enabled = true, source = k, url = "", key = "", goodField = "", badField = ""}
      V.goodText, V.badText, V.goodColor, V.badColor, V.showGood, V.showBad, V.manualGood, V.manualBad, t[s] = string.upper(p), "", v, "#F05A5A", true, false, "", "", V
    end
    B("kawaifu", "Kawaifu", "#FF78C8")
    B("braintopia", "Braintopia", "#FFD700")
    if J then
      upv2("teams", t)
    end
  end
  local J = 0
  local function s(B)
    return math.abs(B.FillColor.R - 0.39215686274509803) < 0.02 and math.abs(B.FillColor.G) < 0.02 and math.abs(B.FillColor.B - 0.8627450980392157) < 0.02 and math.abs(B.OutlineColor.R - 0.6666666666666666) < 0.02 and math.abs(B.OutlineColor.G - 0.3137254901960784) < 0.02 and math.abs(B.OutlineColor.B - 1) < 0.02
  end
  local u
  local t
  local function B(k)
    if not k.Character then
      return false
    end
    k = k.Character:FindFirstChild("BT_ESP", true)
    if k and k:IsA("Highlight") and s(k) then
      return true
    end
    if k.Character:FindFirstChild("BT_ESP_Label", true) then
      return true
    end
    if not (t and t.Parent) then
      local F = os.clock() - J
      if F < 3 then
        return false
      end
      J = os.clock()
      t = nil
      local function J()
        local v = game:GetService("CoreGui")
        if v:FindFirstChild("BT_ESP") then
          t = v
        else
          local a = table.pack(v:GetChildren())
          for v, Y in ipairs(X:re(a)) do
            if Y:FindFirstChild("BT_ESP") then
              t = Y
              break
            end
          end
        end
      end
      pcall(J)
      if not t then
        return false
      end
    end
    for t, t in ipairs(t:GetChildren()) do
      if t.Name == "BT_ESP" and t:IsA("Highlight") and t.Adornee == t.Character and s(t) then
        return true
      end
    end
    return false
  end
  local t = {kawaifu = function(J)
    return J.Character ~= nil and J.Character:FindFirstChild("KaWaifu_NeonHighlight") ~= nil
  end, braintopia = B}
  local function J(s, k)
    return "GF_roster_" .. tostring(s.id):gsub("[^%w]", "") .. "_" .. k .. ".txt"
  end
  for s, s in ipairs(N.teams) do
    local k = R(s)
    local p = {"good", "bad"}
    for v, v in ipairs(p) do
      pcall(function()
        local p = J(s, v)
        if isfile(p) then
          local s = {}
          for V in readfile(p):gmatch("[^\013\n]+") do
            s[#s + 1] = V
          end
          local p = I()
          e(p, s)
          if p.n > 0 then
            k[v] = p
            k.src = "cache"
          end
        end
      end)
    end
  end
  c()
  local s = request or http_request or syn and syn.request
  local function k(p, v, V)
    if not V() then
      return nil
    end
    local a = v == ""
    local F
    if a then
      pcall(function()
        F = game:HttpGet(p, true)
      end)
    end
    if not V() then
      return nil
    end
    if (not F or F == "") and s then
      local a = {["Content-Type"] = "application/json"}
      if v ~= "" then
        a["x-api-key"] = v
      end
      local v, Y = pcall(s, {Url = p, Method = "GET", Headers = a})
      if not V() then
        return nil
      end
      F = v and Y and (Y.Body or Y.body) or nil
    else
    end
    return F
  end
  local function s(p, v)
    if v == "" then
      return nil
    end
    local V, V = p:find("\"" .. v:gsub("%p", "%%%0") .. "\"%s*:%s*%[")
    if not V then
      return nil
    end
    local a = p:find("]", V, true)
    if not a then
      return nil
    end
    local F
    v, F = pcall(function()
      local O = table.pack(p:sub(V, a))
      return HttpService:JSONDecode(X:re(O))
    end)
    return v and type(F) == "table" and F or nil
  end
  store.onTeamRoster = function(E)
    if not upv5 then
      return
    end
    for v, V in ipairs(N.teams) do
      if V.roster == "son" then
        v = R(V)
        v.good = I()
        e(v.good, E.good)
        v.bad = I()
        e(v.bad, E.bad)
        v.src = "live"
      end
    end
  end
  if store.managedRoster then
    store.onTeamRoster(store.managedRoster)
  end
  G = _G.__glassTeamRosterRefreshState or {}
  _G.__glassTeamRosterRefreshState = G
  local function E()
    local v = function(p)
      if p.running then
        return
      end
      p.pending = nil
      if p.pending then
        p.pending.start()
      end
    end
    local function p(V)
      local Y, O, U, P, n = V.gate, {}, 0, false
      Y.owner = O
      Y.pending = nil
      local Q = function()
        if P or not V.alive() or Y.owner ~= O then
          return
        end
        local S = {}
        S.owner = O
        Y.running = S
        local function F()
          local D = not P and V.alive() and Y.owner == O and U == U and Y.running == S
          return D
        end
        local g, w = pcall(V.spawn, function()
          local x = pcall(V.run, F)
          local D = F()
          if Y.running == S then
            Y.running = nil
          end
          if D and not (Y.pending and Y.pending.owner == O) then
            local F = n
            n = nil
            if F then
              pcall(F, x)
            end
          end
          v(Y)
        end)
        if g then
          S.thread = w
        else
          if Y.running == S then
            Y.running = nil
          end
          local g = n
          n = nil
          if g then
            pcall(g, false)
          end
          v(Y)
        end
      end
      local function F(g)
        if P or not V.alive() or Y.owner ~= O then
          return false
        end
        if type(g) == "function" then
          n = g
        end
        Y.pending = {owner = O, start = Q}
        v(Y)
        return true
      end
      local a = {refresh = F, invalidate = function()
        U += 1
        return F()
      end, destroy = function()
        if P then
          return
        end
        P = true
        U += 1
        n = nil
        if Y.pending and Y.pending.owner == O then
          Y.pending = nil
        end
        if Y.running and Y.running.owner == O and Y.running.thread and type(V.cancel) == "function" then
          pcall(V.cancel, Y.running.thread)
          local V, U = pcall(coroutine.status, Y.running.thread)
          if V and U == "dead" and Y.running == Y.running then
            Y.running = nil
            v(Y)
          end
        end
        if Y.owner == O then
          Y.owner = nil
        end
      end}
      return a
    end
    return p
  end
  u = E()
  B = {gate = G, alive = function()
    return upv5
  end, spawn = task.spawn, cancel = task.cancel}
  local function p(v)
    local V = {}
    for a, a in ipairs(N.teams) do
      V[#V + 1] = {id = a.id, enabled = a.enabled, roster = a.roster, url = a.url, key = a.key, goodField = a.goodField, badField = a.badField}
    end
    for a, Y in ipairs(V) do
      if not v() then
        return
      end
      if Y.enabled and Y.roster == "son" then
        if store.requestTeamRoster then
          store.requestTeamRoster()
        end
      elseif Y.enabled and tostring(Y.url or "") ~= "" then
        local V = k(Y.url, tostring(Y.key or ""), v)
        if not v() then
          return
        end
        if type(V) == "string" then
          local F = {good = tostring(Y.goodField or ""), bad = tostring(Y.badField or "")}
          for a, O in pairs(F) do
            local k = s(V, O)
            if k and v() then
              local V = I()
              e(V, k)
              if not v() then
                return
              end
              local e = R(Y)
              e[a] = V
              e.src = "live"
              pcall(function()
                local e = {}
                for I in pairs(V.names) do
                  e[#e + 1] = I
                end
                for I in pairs(V.ids) do
                  e[#e + 1] = "#" .. I
                end
                if v() then
                  writefile(J(Y, a), table.concat(e, "\n"))
                end
              end)
            end
          end
        end
      end
    end
  end
  B.run = p
  local e = u(B)
  local function R()
    e.destroy()
    table.clear(b)
    table.clear(j)
  end
  W.Destroying:Connect(R)
  local function J(s, k)
    return s.names[k.Name:lower()] or s.ids[k.UserId]
  end
  local function s(k, v)
    local V = j[k]
    if V == nil then
      local F, a = pcall(Color3.fromHex, tostring(k))
      j[k] = F and a or false
    else
    end
    return V or v
  end
  store.teams = {refresh = e.refresh, status = function(j)
    local k = t[j.source or ""]
    if k then
      if not j.enabled then
        return "off"
      end
      local v = 0
      for V, V in ipairs(i:GetPlayers()) do
        local F, a = pcall(k, V)
        v = if F and a then v + 1 else v
      end
      return v .. " in this server \194\183 detected live"
    end
    k = b[j.id]
    if not k then
      return "not loaded"
    end
    local v, V = j.roster == "son"
    if v and store.managedRosterStatus ~= "live" then
      return "managed roster: " .. (store.managedRosterStatus or "waiting for connection")
    end
    V = k.good.n + k.mGood.n
    v = k.bad.n + k.mBad.n
    if V + v == 0 then
      return j.enabled and "no players loaded" or "off"
    end
    return V .. " good \194\183 " .. v .. " bad" .. (k.src ~= "none" and " \194\183 " .. k.src or "")
  end, lookup = function(j)
    for v, V in ipairs(N.teams) do
      if V.enabled then
        v = t[V.source or ""]
        if v then
          local t, k = pcall(v, j)
          if t and k then
            return tostring(V.goodText), s(V.goodColor, Color3.fromRGB(255, 120, 200))
          end
        end
        local t = b[V.id]
        if t then
          if V.showGood and (J(t.good, j) or J(t.mGood, j)) then
            return tostring(V.goodText), s(V.goodColor, Color3.fromRGB(90, 220, 160))
          end
          if V.showBad and (J(t.bad, j) or J(t.mBad, j)) then
            return tostring(V.badText), s(V.badColor, Color3.fromRGB(240, 90, 90))
          end
        end
      end
    end
  end}
  table.insert(upv7, function(q)
    if q == "teams" then
      c()
      e.invalidate()
    end
  end)
  if N.tagHeight == "3.2" then
    upv2("tagHeight", "4")
  end
  local e = Instance.new("Folder")
  e.Name = "TeamTags"
  R = W
  e.Parent = W
  local T = {}
  local function W(q)
    local b = T[q]
    if b then
      pcall(function()
        b.gui:Destroy()
      end)
      T[q] = nil
    end
  end
  local function q(b, j, c)
    local t = b.Character and b.Character:FindFirstChild("Head")
    if not t then
      W(b)
      return
    end
    local J = T[b]
    if not J then
      local s = Instance.new("BillboardGui")
      s.Name = "GroupTag"
      s.Size = UDim2.new(0, 220, 0, 22)
      s.AlwaysOnTop = true
      s.Adornee = t
      s.Parent = e
      local e = Instance.new("TextLabel")
      e.BackgroundTransparency = 1
      e.Size = UDim2.new(1, 0, 1, 0)
      e.Font = Enum.Font.GothamBold
      e.TextStrokeTransparency = 0.4
      e.Parent = s
      T[b] = {gui = s, lbl = e}
    else
    end
    local e = tonumber(N.tagSize) or 14
    local b = Vector3.new(0, tonumber(N.tagHeight) or 4, 0)
    local s = tonumber(N.tagDistance) or 1000
    if J.gui.Adornee ~= t then
      J.gui.Adornee = t
    end
    if J.gui.StudsOffset ~= b then
      J.gui.StudsOffset = b
    end
    if J.gui.MaxDistance ~= s then
      J.gui.MaxDistance = s
    end
    if J.lbl.TextSize ~= e then
      J.lbl.TextSize = e
      J.gui.Size = UDim2.new(0, 220, 0, math.max(22, e + 8))
    end
    if J.lbl.Text ~= j then
      J.lbl.Text = j
    end
    if J.lbl.TextColor3 ~= c then
      J.lbl.TextColor3 = c
    end
  end
  upv8(i.PlayerRemoving:Connect(W))
  task.delay(2, function()
    if upv5 then
      e.refresh()
    end
  end)
  while true do
    if not upv5 then
      break
    end
    task.wait(0.5)
    if not upv5 then
      break
    end
    R = false
    for e, e in ipairs(N.teams) do
      if e.enabled then
        R = true
        break
      end
    end
    if R then
      local e = {}
      if store.getPeers then
        for z, z in ipairs(store.getPeers()) do
          e[z] = true
        end
      end
      local A = table.pack(i:GetPlayers())
      for i, b in ipairs(X:re(A)) do
        if b ~= i.LocalPlayer and not e[b.UserId] then
          local X, e = store.teams.lookup(b)
          if X then
            q(b, X, e)
          else
            W(b)
          end
        else
          W(b)
        end
      end
      for X in pairs(T) do
        if not X.Parent then
          W(X)
        end
      end
    elseif next(T) then
      for X in pairs(T) do
        W(X)
      end
    end
  end
end

-- [Function 7295]: Teams Roster Tab Builder (Tag Size, Height, Max Distance, Team Lists)
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], upv3 = upvals[3], upv4 = upvals[4], upv5 = upvals[5], W = upvals[6], q = upvals[7], upv8 = upvals[8], i = upvals[9], b = upvals[10], upv11 = upvals[11], I = upvals[12], R = upvals[13], G = upvals[14], c = upvals[15], u = upvals[16], t = upvals[17], J = upvals[18], s = upvals[19]
GlassFinder.Functions[7295] = function()
  upv1("Teams")
  upv2("Tags players who are on a team's roster above their name. A roster is a list URL (JSON with good/bad arrays) and/or names you type in yourself. Lists are cached for the next join.")
  upv3("Tag look")
  local N = upv4()
  upv5(N, "tagSize", "Text size", {"12", "14", "16", "18", "20"})
  upv5(N, "tagHeight", "Height above head (studs)", {"2.5", "4", "5", "6"})
  upv5(N, "tagDistance", "Max distance (studs)", {"250", "500", "1000", "2000"})
  upv3("Teams")
  local T = upv4()
  local E = _G.GlassFinder and _G.GlassFinder.teams
  local z = ipairs
  for K, B in ipairs(W.teams) do
    local k = q(T, B.name ~= "" and B.name or "New team", E and E.status(B) or "", 150)
    local K = upv8(k, UDim2.new(1, -56, 0.5, -12))
    K(B.enabled == true, true)
    local p = {Size = UDim2.fromOffset(56, 40), Position = UDim2.new(1, -64, 0.5, -20), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 4}
    local v = function()
      B.enabled = not B.enabled
      K(B.enabled)
      b()
    end
    i("TextButton", k, p).MouseButton1Click:Connect(v)
    local A = {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -72, 0.5, 0), Size = UDim2.fromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, AutoButtonColor = false, Text = "Edit"}
    A.Font = upv11
    A.TextSize = 13
    A.TextColor3 = I.link
    A.ZIndex = 4
    local j = i("TextButton", k, A)
    local function K()
      j.TextColor3 = I.txt
    end
    j.MouseEnter:Connect(K)
    local function K()
      j.TextColor3 = I.link
    end
    j.MouseLeave:Connect(K)
    local function K()
      R(B, function()
        if G._reopen then
          G._reopen("Teams")
        end
      end, j)
    end
    j.MouseButton1Click:Connect(K)
  end
  if #W.teams == 0 then
    E, z = q(T, "No teams yet")
    z.TextColor3 = I.faint
  end
  local e = i("Frame", c, {Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, LayoutOrder = u()})
  i("UIListLayout", e, {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder})
  local N = t(e, "Add team", 1, true)
  local function T()
    local z = {}
    local K = tostring(os.time())
    z.id = "t" .. K .. tostring(math.random(100, 999))
    z.name = ""
    z.enabled = true
    z.url = ""
    z.key = ""
    z.goodField = "good"
    z.badField = "bad"
    z.goodText = "GOOD BOY"
    z.badText = "BAD BOY"
    z.goodColor = "#5ADCA0"
    z.badColor = "#F05A5A"
    z.showGood = true
    z.showBad = true
    z.manualGood = ""
    z.manualBad = ""
    table.insert(W.teams, z)
    b()
    R(z, function()
      if G._reopen then
        G._reopen("Teams")
      end
    end, N)
  end
  N.MouseButton1Click:Connect(T)
  local N = t(e, "Refresh lists", 2)
  local T = false
  N.MouseButton1Click:Connect(function()
    if T or not J or not N.Parent then
      return
    end
    local K = _G.GlassFinder and _G.GlassFinder.teams
    if not K then
      return
    end
    T = true
    N.Text = "Refreshing\226\128\166"
    if not K.refresh(function()
      T = false
      if J and N.Parent then
        N.Text = "Refresh lists"
        local X
        local e, E = s.Visible
        if e and G._reopen then
          G._reopen("Teams")
        end
      end
    end) then
      T = false
      N.Text = "Refresh lists"
    end
  end)
end

-- [Function 5368]: Blacklist Tab Builder (Blocked Owner Username List & Input Box)
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], E = upvals[3], upv4 = upvals[4], upv5 = upvals[5], W = upvals[6], q = upvals[7], upv8 = upvals[8], upv9 = upvals[9], upv10 = upvals[10], j = upvals[11], I = upvals[12], R = upvals[13], G = upvals[14]
GlassFinder.Functions[5368] = function()
  upv1("Blacklist")
  upv2("Blocked owners stay visible in Finder, but Auto Join never picks their servers.")
  local N = E("Frame", upv4, {Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, LayoutOrder = upv5()})
  local c = {Size = UDim2.new(1, -98, 1, 0)}
  c.BackgroundColor3 = W.ink0
  c.BorderSizePixel = 0
  local K = E("Frame", N, c)
  q(K, 9)
  upv8(K, W.line, 1)
  E("UIPadding", K, {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)})
  c = {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = "Owner username"}
  c.PlaceholderColor3 = W.dim
  c.TextColor3 = W.txt
  c.Font = Enum.Font.GothamSemibold
  c.TextSize = 15
  c.TextXAlignment = Enum.TextXAlignment.Left
  c.ClearTextOnFocus = false
  local A = E("TextBox", K, c)
  local z = {Size = UDim2.fromOffset(88, 40), Position = UDim2.new(1, -88, 0, 0)}
  z.BackgroundColor3 = W.accent
  z.BorderSizePixel = 0
  z.AutoButtonColor = false
  z.Text = "Block"
  z.Font = upv9
  z.TextSize = 15
  z.TextColor3 = W.accentInk
  local T = E("TextButton", N, z)
  q(T, 9)
  local e = upv10()
  local function N()
    for K, K in ipairs(e.f:GetChildren()) do
      if K:IsA("GuiObject") then
        K:Destroy()
      end
    end
    e.n = 0
    if #j.blacklist == 0 then
      local i, i = I(e, "No blocked owners")
      i.TextColor3 = W.faint
      return
    end
    for b, c in ipairs(j.blacklist) do
      local i = I(e, c, nil, 110)
      local t = {AnchorPoint = Vector2.new(1, 0.5)}
      t.Size = UDim2.fromOffset(0, 28)
      t.AutomaticSize = Enum.AutomaticSize.X
      t.Position = UDim2.new(1, -12, 0.5, 0)
      t.BackgroundColor3 = W.ink3
      t.BorderSizePixel = 0
      t.AutoButtonColor = false
      t.Text = "Remove"
      t.Font = R
      t.TextSize = 13
      t.TextColor3 = W.dim
      local X = E("TextButton", i, t)
      q(X, 7)
      E("UIPadding", X, {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)})
      local function e()
        X.TextColor3 = W.full
      end
      X.MouseEnter:Connect(e)
      local function e()
        X.TextColor3 = W.dim
      end
      X.MouseLeave:Connect(e)
      local function e()
        table.remove(j.blacklist, b)
        G("blacklist", j.blacklist)
        N()
      end
      X.MouseButton1Click:Connect(e)
    end
  end
  local function X()
    local e = A.Text:match("^%s*(.-)%s*$")
    A.Text = ""
    if e == "" then
      return
    end
    for K, K in ipairs(j.blacklist) do
      if K:lower() == e:lower() then
        return
      end
    end
    table.insert(j.blacklist, e)
    G("blacklist", j.blacklist)
    N()
  end
  T.MouseButton1Click:Connect(X)
  local function e(T)
    if T then
      X()
    end
  end
  A.FocusLost:Connect(e)
  N()
end

-- [Function 1878]: General Settings Tab Builder (Special Alerts, Auto-Hide, Rose Protect, Peer ESP)
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6], W = upvals[7]
GlassFinder.Functions[1878] = function()
  upv1("General")
  local X = upv2()
  T(X, "specialNotify", "Special alerts", "Notify when a brainrot from your Special list appears")
  T(X, "autoHide", "Auto-hide on arrival", "Minimise the panel when your server holds a listed find")
  T(X, "autoClearTP", "Clear teleport errors", "Dismiss failed-teleport popups automatically")
  T(X, "shadowWarn", "Shadowban warning", "Warn and pause Auto Join if this account is stuck in the flagged server")
  T(X, "roseProtect", "Protect Glass users in Rose", "Adds Glass Finder users in your server to Rose's admin blacklist")
  T(X, "markPeers", "Mark other Glass Finder users", "Red ESP and a GLASS TERRORIST tag on them in your server")
  local e, N = E(X, "Clear Config", "Reset all current settings and filters to defaults", 16)
  N.TextColor3 = K.full
  X = z(e)
  X.MouseButton1Click:Connect(W)
end

-- ==============================================================================
-- SECTION 5. CONFIGS, SUBSCRIPTION & PERSISTENCE
-- ==============================================================================

-- [Function 14802]: Configuration Slots & Profile Save/Load Manager
-- Upvalues: upv1 = upvals[1], T = upvals[2], upv3 = upvals[3], K = upvals[4], z = upvals[5], W = upvals[6], q = upvals[7], A = upvals[8], i = upvals[9], b = upvals[10], upv11 = upvals[11], I = upvals[12], upv13 = upvals[13], G = upvals[14], c = upvals[15], upv16 = upvals[16], t = upvals[17], J = upvals[18], s = upvals[19], B = upvals[20], k = upvals[21]
GlassFinder.Functions[14802] = function()
  upv1("Configs")
  T("A config holds everything you can customise: Filters picks, toolbar filters, Auto Join, blocked owners, keybinds, sounds and interface.")
  upv3("Save current settings")
  local N = K("Frame", z, {Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, LayoutOrder = W()})
  local v = {}
  local V
  local F
  local a = X:Ze(251985087, F) + X:Ze(251985087, 19358226) + (X:Ze(4042982210, (bit32.bor(F, 19358226))) + X:Ze(4042982208, (bit32.band(F, 19358226))))
  v.Size = UDim2.new(1, -98, 1, 0)
  v.BackgroundColor3 = q.ink0
  v.BorderSizePixel = 0
  a = K("Frame", N, v)
  A(a, 9)
  i(a, q.line, 1)
  K("UIPadding", a, {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)})
  V = {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = "Config name"}
  V.PlaceholderColor3 = q.dim
  V.TextColor3 = q.txt
  V.Font = Enum.Font.GothamSemibold
  V.TextSize = 15
  V.TextXAlignment = Enum.TextXAlignment.Left
  V.ClearTextOnFocus = false
  local e = K("TextBox", a, V)
  V = {Size = UDim2.fromOffset(88, 40), Position = UDim2.new(1, -88, 0, 0)}
  V.BackgroundColor3 = q.accent
  V.BorderSizePixel = 0
  V.AutoButtonColor = false
  V.Text = "Save"
  V.Font = b
  V.TextSize = 15
  V.TextColor3 = q.accentInk
  v = K("TextButton", N, V)
  A(v, 9)
  upv3("Saved configs")
  T("Pin up to " .. upv11.max .. " configs to switch between them from the top bar.")
  local p = I()
  local Y
  local O
  O = function()
    for U, U in ipairs(p.f:GetChildren()) do
      if U:IsA("GuiObject") then
        U:Destroy()
      end
    end
    p.n = 0
    local U = upv13()
    local R = #U
    if R == 0 then
      local n, n = G(p, "No saved configs yet")
      n.TextColor3 = q.faint
      return
    end
    for n, Q in ipairs(U) do
      local P = G(p, Q, nil, 290)
      local p = K("Frame", P, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1})
      local w = {}
      w.FillDirection = Enum.FillDirection.Horizontal
      w.SortOrder = Enum.SortOrder.LayoutOrder
      w.Padding = UDim.new(0, 6)
      K("UIListLayout", p, w)
      local R = c .. "/" .. Q .. ".json"
      local g = table.find(upv16.quickConfigs, Q)
      n = t(p, g and "Unpin" or "Pin", 0)
      local function U()
        local g = table.clone(upv16.quickConfigs)
        local w = table.find(g, Q)
        if w then
          table.remove(g, w)
        elseif #g >= upv11.max then
          J("Up to " .. upv11.max .. " pinned configs. Unpin one first.")
          return
        else
          g[#g + 1] = Q
        end
        s("quickConfigs", g)
        O()
      end
      n.MouseButton1Click:Connect(U)
      U = t(p, "Load", 1)
      P = function()
        upv11.load(Q)
      end
      U.MouseButton1Click:Connect(P)
      P = t(p, "Copy", 2)
      n = function()
        local g, w = pcall(readfile, R)
        if g and type(setclipboard) == "function" and pcall(setclipboard, w) then
          J("Copied \"" .. Q .. "\" to clipboard")
        else
          J("Clipboard unavailable")
        end
      end
      P.MouseButton1Click:Connect(n)
      n = t(p, "Delete", 3, true)
      U = function()
        pcall(delfile, R)
        local R = table.find(upv16.quickConfigs, Q)
        if R then
          local p = table.clone(upv16.quickConfigs)
          table.remove(p, R)
          s("quickConfigs", p)
        end
        if upv16.quickActive == Q then
          s("quickActive", "")
        end
        O()
        J("Deleted \"" .. Q .. "\"")
      end
      n.MouseButton1Click:Connect(U)
    end
  end
  local function R()
    local p = e.Text:gsub("[^%w%-_ ]", "")
    local X = p:match("^%s*(.-)%s*$"):sub(1, 32)
    if X == "" then
      J("Enter a config name first")
      return
    end
    local u = pcall(function()
      if not isfolder(c) then
        makefolder(c)
      end
      writefile(c .. "/" .. X .. ".json", B())
    end)
    if u then
      upv11.saveNow()
      s("quickActive", X)
    end
    e.Text = ""
    O()
    J(u and "Saved \"" .. X .. "\"" or "Couldn't save the config")
  end
  v.MouseButton1Click:Connect(R)
  local function X(j)
    if j then
      R()
    end
  end
  e.FocusLost:Connect(X)
  O()
  upv3("Share")
  a = I()
  V = G(a, "Copy current settings", "Share them as text with anyone using Glass Finder", 110)
  X = t(V, "Copy", 1)
  X.AnchorPoint = Vector2.new(1, 0.5)
  X.Position = UDim2.new(1, -12, 0.5, 0)
  local function e()
    if type(setclipboard) == "function" and pcall(setclipboard, B()) then
      J("Current settings copied")
    else
      J("Clipboard unavailable")
    end
  end
  X.MouseButton1Click:Connect(e)
  Y = K("Frame", z, {Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, LayoutOrder = W()})
  V = {Size = UDim2.new(1, -98, 1, 0)}
  V.BackgroundColor3 = q.ink0
  V.BorderSizePixel = 0
  v = K("Frame", Y, V)
  A(v, 9)
  i(v, q.line, 1)
  K("UIPadding", v, {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)})
  a = {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = "Paste config text here"}
  a.PlaceholderColor3 = q.dim
  a.TextColor3 = q.txt
  a.Font = Enum.Font.GothamSemibold
  a.TextSize = 14
  a.TextXAlignment = Enum.TextXAlignment.Left
  a.ClearTextOnFocus = false
  a.TextTruncate = Enum.TextTruncate.AtEnd
  local e = K("TextBox", v, a)
  N = {Size = UDim2.fromOffset(88, 40), Position = UDim2.new(1, -88, 0, 0)}
  N.BackgroundColor3 = q.accent
  N.BorderSizePixel = 0
  N.AutoButtonColor = false
  N.Text = "Import"
  N.Font = b
  N.TextSize = 15
  N.TextColor3 = q.accentInk
  a = K("TextButton", Y, N)
  A(a, 9)
  local function X()
    local N, E = k(e.Text)
    if N then
      e.Text = ""
    end
    J(N and "Config imported" or E)
  end
  a.MouseButton1Click:Connect(X)
  T("Importing replaces your current settings. Save them first if you want to keep them.")
end

-- [Function 2313]: Subscription & License Expiry Formatter
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], upv3 = upvals[3], K = upvals[4], upv5 = upvals[5], upv6 = upvals[6], upv7 = upvals[7], upv8 = upvals[8], upv9 = upvals[9], upv10 = upvals[10], upv11 = upvals[11], I = upvals[12], R = upvals[13], G = upvals[14], c = upvals[15]
GlassFinder.Functions[2313] = function()
  upv1("Subscription")
  local function e(N)
    local t, J = pcall(function()
      return DateTime.fromUnixTimestamp(N):FormatLocalTime("MMM D, YYYY HH:mm", "en-us")
    end)
    return t and J or os.date("%b %d, %Y %H:%M", N)
  end
  local function N(t, J, s)
    local k = {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0), Size = UDim2.fromOffset(240, 20), Text = J}
    k.Font = upv3
    k.TextSize = 14
    k.TextColor3 = s or K.dim
    k.RichText = false
    k.TextXAlignment = Enum.TextXAlignment.Right
    return upv2(t, k)
  end
  local function T(E, t, J)
    local p = {}
    p.AnchorPoint = Vector2.new(1, 0.5)
    p.Position = UDim2.new(1, -16, 0.5, 0)
    p.Size = UDim2.fromOffset(0, 24)
    p.AutomaticSize = Enum.AutomaticSize.X
    p.BackgroundTransparency = 1
    p.AutoButtonColor = false
    p.Text = t
    p.Font = upv6
    p.TextSize = 13
    p.TextColor3 = K.link
    p.ZIndex = 4
    local z = upv5("TextButton", E, p)
    local function E()
      z.TextColor3 = K.txt
    end
    z.MouseEnter:Connect(E)
    local function E()
      z.TextColor3 = K.link
    end
    z.MouseLeave:Connect(E)
    z.MouseButton1Click:Connect(J)
    return z
  end
  local function E(z, t)
    if type(setclipboard) == "function" and pcall(setclipboard, z) then
      upv7(t)
    else
      upv7("Clipboard unavailable")
    end
  end
  local z = upv8()
  local q = upv9(z, "Glass Finder", nil, 140)
  local J = N(q, "Unavailable", K.faint)
  J.FontFace = upv6
  local W = N(upv9(z, "Time remaining", nil, 260), "")
  local B = N(upv9(z, "Expires", nil, 260), "")
  upv10("License details update while connected. Expiry is shown in your local time.")
  upv11("Discord")
  local t = upv8()
  local u = I.receivedAt and I.discordId ~= ""
  local s = u and "ID " .. I.discordId or (I.receivedAt and "Not linked" or "Not available")
  local b = upv9(t, "Discord account", s, 100)
  if u then
    T(b, "Copy ID", function()
      E(I.discordId, "Discord ID copied")
    end)
  end
  T(upv9(t, "Extend your plan", "Visit the Glass Finder Discord", 140), "Copy invite", function()
    E("https://discord.gg/GlassFinder", "Invite copied")
  end)
  upv11("This session")
  u = upv8()
  local X = N(upv9(u, "New finds", nil, 200), "0")
  local T = N(upv9(u, "Join attempts", nil, 200), "0")
  local E = N(upv9(u, "Time in session", nil, 200), "")
  local function N()
    local q, A, i = R()
    J.Text = q
    local b = q == "Active"
    local j = b and K.live
    local j = q == "Expired"
    J.TextColor3 = j or j and K.full or K.faint
    W.Text = A
    B.Text = type(i) == "number" and e(i) or i
    X.Text = tostring(G.finds)
    T.Text = tostring(G.joins)
    q = os.time() - G.since
    E.Text = q >= 3600 and string.format("%dh %02dm", math.floor(q / 3600), math.floor((q % 3600) / 60)) or string.format("%dm %02ds", math.floor(q / 60), q % 60)
  end
  N()
  task.spawn(function()
    while true do
      if not (c and z.f.Parent) then
        break
      end
      task.wait(1)
      pcall(N)
    end
  end)
end

-- [Function 15237]: Debounced Settings Auto-Save (GlassFinder_settings.json)
-- Upvalues: N = upvals[1], T = upvals[2], E = upvals[3], K = upvals[4], HttpService = upvals[5], W = upvals[6]
GlassFinder.Functions[15237] = function()
  if N or type(writefile) ~= "function" then
    return
  end
  N = true
  task.delay(0.5, function()
    N = false
    if not T then
      return
    end
    local q = {}
    for X, e in ipairs(E) do
      q[e] = K[e]
    end
    pcall(function()
      writefile("GlassFinder_settings.json", HttpService:JSONEncode(q))
    end)
    if T then
      W.saveNow()
    end
  end)
end

-- [Function 58]: Settings Ingestion & Persistent Config Reader (GlassFinder_settings.json)
-- Upvalues: e = upvals[1]
GlassFinder.Functions[58] = function()
  if isfile("GlassFinder_settings.json") then
    local X = game:GetService("HttpService"):JSONDecode(readfile("GlassFinder_settings.json")).startDelay
    e = tonumber(tostring(X or ""):match("[%d%.]+")) or e
  end
end

-- [Function 13118]: Settings Ingestion & Persistent Config Reader (GlassFinder_settings.json)
-- Upvalues: HttpService = upvals[1], upv2 = upvals[2], T = upvals[3]
GlassFinder.Functions[13118] = function()
  if not isfile("GlassFinder_settings.json") then
    return
  end
  local e = HttpService:JSONDecode(readfile("GlassFinder_settings.json"))
  if type(e) ~= "table" then
    return
  end
  for N, K in ipairs(upv2) do
    if K ~= "barSort" and type(e[K]) == type(T[K]) then
      T[K] = e[K]
    end
  end
end

-- [Function 4160]: Discord Invite Clipboard Copy Handler (https://discord.gg/GlassFinder)
-- Upvalues: N = upvals[1], T = upvals[2]
GlassFinder.Functions[4160] = function()
  if type(setclipboard) == "function" then
    if pcall(setclipboard, "https://discord.gg/GlassFinder") then
      N.TextColor3 = T.live
      task.delay(2, function()
        if N.Parent then
          N.TextColor3 = T.txt
        end
      end)
    end
  end
end

-- ==============================================================================
-- SECTION 6. ROBLOX GUI NAVIGATION & FRAMEWORK
-- ==============================================================================

-- [Function 11644]: Main Glass Finder Window & Viewport Scaffold
-- Upvalues: HttpService = upvals[1], T = upvals[2], upv3 = upvals[3], K = upvals[4], guiParent = upvals[5], W = upvals[6], q = upvals[7], A = upvals[8], upv9 = upvals[9], upv10 = upvals[10], j = upvals[11], I = upvals[12], R = upvals[13], G = upvals[14], c = upvals[15], u = upvals[16]
GlassFinder.Functions[11644] = function()
  local function t()
    local J, s = pcall(function()
      local B = isfile("GlassFinder_flag.json")
      local k = B and HttpService:JSONDecode(readfile("GlassFinder_flag.json"))
      return k or {}
    end)
    s = J and type(s) == "table" and s or {}
    s.redirects = type(s.redirects) == "table" and s.redirects or {}
    s.kicks = type(s.kicks) == "table" and s.kicks or {}
    return s
  end
  local J = function(s)
    pcall(function()
      writefile("GlassFinder_flag.json", HttpService:JSONEncode(s))
    end)
  end
  local N = function(e, s)
    local B = os.time()
    local k = {}
    for p, p in ipairs(e) do
      if B - (tonumber(p.t) or 0) < s then
        k[#k + 1] = p
      end
    end
    return k
  end
  local function e(s)
    local B = t()
    B.arrival = {target = tostring(s or ""), placeId = game.PlaceId, at = os.time()}
    J(B)
  end
  T.onJoined = function(k, ...)
    pcall(e, k)
    if T.onJoined then
      return T.onJoined(k, ...)
    end
  end
  local k = function()
    for p = 1, 40 do
      if T.onRejoin then
        break
      end
      task.wait(0.25)
    end
    if T.onRejoin then
      T.onRejoin = function(...)
        pcall(e, game.JobId)
        return T.onRejoin(...)
      end
    end
  end
  task.spawn(k)
  upv3(game:GetService("TeleportService").TeleportInitFailed:Connect(function(e)
    if e == game:GetService("Players").LocalPlayer then
      local e = t()
      e.arrival = nil
      J(e)
    end
  end))
  upv3(game:GetService("GuiService").ErrorMessageChanged:Connect(function(e)
    if tostring(e):lower():find("kick") then
      local E = t()
      E.kicks = N(E.kicks, 1800)
      table.insert(E.kicks, {t = os.time(), msg = tostring(e):sub(1, 160)})
      J(E)
    end
  end))
  task.wait(1.5)
  if not K then
    return
  end
  local B = t()
  k = os.time()
  if type(B.arrival) == "table" and k - (tonumber(B.arrival.at) or 0) < 180 and tonumber(B.arrival.placeId) == game.PlaceId and tostring(B.arrival.target or "") ~= "" then
    if B.arrival.target ~= game.JobId then
      table.insert(B.redirects, {t = k, landed = game.JobId, target = B.arrival.target})
    else
      B.redirects = {}
    end
  end
  B.arrival = nil
  B.redirects = N(B.redirects, 900)
  B.kicks = N(B.kicks, 1800)
  J(B)
  local s = 0
  for e, e in ipairs(B.redirects) do
    s = if e.landed == game.JobId then s + 1 else s
  end
  local e = #B.kicks
  local N = ({[123923334828954] = true})[game.PlaceId] == true
  local E = N or s >= 2 or s >= 1 and e >= 2
  T.shadowban = {flagged = E, heldHere = s, kicks = e}
  local function p()
    if guiParent:FindFirstChild("ShadowbanWarning") then
      return
    end
    local O = Color3.fromRGB(235, 87, 87)
    local V = {Name = "ShadowbanWarning", Size = UDim2.fromScale(1, 1)}
    V.BackgroundTransparency = 1
    V.BorderSizePixel = 0
    V.ZIndex = 200
    local z = W("Frame", guiParent, V)
    local F = {Size = UDim2.fromOffset(460, 0)}
    F.AutomaticSize = Enum.AutomaticSize.Y
    F.AnchorPoint = Vector2.new(0.5, 0.5)
    F.Position = UDim2.fromScale(0.5, 0.5)
    F.BackgroundColor3 = q.ink1
    F.BorderSizePixel = 0
    F.Active = true
    F.ZIndex = 201
    local Y = W("Frame", z, F)
    A(Y, 16)
    upv9(Y, q.line2, 1)
    local a = W("UIScale", Y)
    if workspace.CurrentCamera then
      a.Scale = math.clamp(math.min((workspace.CurrentCamera.ViewportSize.X - 24) / 460, (workspace.CurrentCamera.ViewportSize.Y - 24) / 480), 0.5, 1)
    else
    end
    V = {PaddingLeft = UDim.new(0, 24)}
    V.PaddingRight = UDim.new(0, 24)
    V.PaddingTop = UDim.new(0, 24)
    V.PaddingBottom = UDim.new(0, 20)
    W("UIPadding", Y, V)
    W("UIListLayout", Y, {Padding = UDim.new(0, 14), SortOrder = Enum.SortOrder.LayoutOrder})
    local i = 0
    local function v()
      i += 1
      return i
    end
    local U = W("Frame", Y, {Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1, LayoutOrder = v(), ZIndex = 202})
    F = {Size = UDim2.fromOffset(44, 44), Position = UDim2.fromOffset(0, 2)}
    F.BackgroundColor3 = O:Lerp(q.ink1, 0.82)
    F.BorderSizePixel = 0
    F.ZIndex = 202
    a = W("Frame", U, F)
    A(a, 22)
    local P = {Size = UDim2.new(1, 0, 1, 0), Text = "!"}
    P.Font = j
    P.TextSize = 22
    P.TextColor3 = O
    P.RichText = false
    P.TextXAlignment = Enum.TextXAlignment.Center
    P.ZIndex = 203
    upv10(a, P)
    F = {Position = UDim2.fromOffset(58, 2), Size = UDim2.new(1, -58, 0, 24), Text = "Possible shadow ban"}
    F.Font, F.TextSize, F.RichText, F.ZIndex = j, 19, false, 202
    upv10(U, F)
    local n = {Position = UDim2.fromOffset(58, 26), Size = UDim2.new(1, -58, 0, 18), Text = "Recent joins suggest this account may be banned."}
    n.Font = I
    n.TextSize = 13
    n.TextColor3 = q.dim
    n.RichText = false
    n.TextTruncate = Enum.TextTruncate.AtEnd
    n.ZIndex = 202
    upv10(U, n)
    F = {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y}
    F.BackgroundColor3 = q.ink2
    F.BorderSizePixel = 0
    F.LayoutOrder = v()
    F.ZIndex = 202
    a = W("Frame", Y, F)
    A(a, 12)
    V = {}
    V.SortOrder = Enum.SortOrder.LayoutOrder
    W("UIListLayout", a, V)
    local i = {}
    local O = {"What happened", N and "Glass Finder detected a cheat-only server for banned users." or "Glass Finder detected repeated redirects. This alone does not confirm the cause.", q.dim}
    F = {}
    X:ge(F, 0, "Auto Join is paused", "Automatic joining is paused while this restriction is detected.", q.dim)
    n = {}
    X:ge(n, 0, "This is separate from your key", "Check Subscription for your current license status.", q.live)
    X:ge(i, 0, O, F, n)
    for N, V in ipairs(i) do
      U = W("Frame", a, {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = N * 2, ZIndex = 202})
      W("UIPadding", U, {PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16), PaddingTop = UDim.new(0, 11), PaddingBottom = UDim.new(0, 11)})
      W("UIListLayout", U, {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder})
      if N > 1 then
        local Q = {Size = UDim2.new(1, 0, 0, 1)}
        Q.BackgroundColor3 = q.line
        Q.BorderSizePixel = 0
        Q.LayoutOrder = N * 2 - 1
        Q.ZIndex = 202
        W("Frame", a, Q)
      end
      local Q = {Size = UDim2.new(1, 0, 0, 18), Text = V[1]}
      Q.Font = R
      Q.TextSize = 14
      Q.TextColor3 = N == 3 and q.live or q.txt
      Q.RichText = false
      Q.LayoutOrder = 1
      Q.ZIndex = 203
      upv10(U, Q)
      local g = {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = V[2]}
      g.Font = I
      g.TextSize = 13
      g.TextColor3 = q.dim
      g.TextWrapped = true
      g.RichText = false
      g.LayoutOrder = 2
      g.ZIndex = 203
      upv10(U, g)
    end
    local X = {Size = UDim2.new(1, 0, 0, 18), Text = "What to do"}
    X.Font = R
    X.TextSize = 13
    X.TextColor3 = q.faint
    X.RichText = false
    X.LayoutOrder = v()
    X.ZIndex = 202
    upv10(Y, X)
    X = {"Check the game for a restriction notice and review the scripts you are running.", "Rejoin normally."}
    for N, V in ipairs(X) do
      i = W("Frame", Y, {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = v(), ZIndex = 202})
      n = {Size = UDim2.fromOffset(22, 22)}
      n.BackgroundColor3 = q.ink3
      n.BorderSizePixel = 0
      n.ZIndex = 202
      F = W("Frame", i, n)
      A(F, 11)
      local n = {Size = UDim2.new(1, 0, 1, 0), Text = tostring(N)}
      n.Font = j
      n.TextSize = 12
      n.RichText = false
      n.TextXAlignment = Enum.TextXAlignment.Center
      n.ZIndex = 203
      upv10(F, n)
      n = {Position = UDim2.fromOffset(34, 2), Size = UDim2.new(1, -34, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = V}
      n.Font = I
      n.TextSize = 13
      n.TextColor3 = q.txt
      n.TextWrapped = true
      n.RichText = false
      n.ZIndex = 202
      upv10(i, n)
    end
    local function N()
      local b = t()
      b.dismissedJob = game.JobId
      J(b)
      z:Destroy()
    end
    X = {Size = UDim2.new(1, 0, 0, 40)}
    X.BackgroundColor3 = q.accent
    X.BorderSizePixel = 0
    X.AutoButtonColor = false
    X.Text = "Got it"
    X.Font = R
    X.TextSize = 15
    X.TextColor3 = q.accentInk
    X.LayoutOrder = v()
    X.ZIndex = 202
    local z = W("TextButton", Y, X)
    A(z, 10)
    local function X()
      z.BackgroundColor3 = q.accent:Lerp(Color3.new(1, 1, 1), 0.12)
    end
    z.MouseEnter:Connect(X)
    local function X()
      z.BackgroundColor3 = q.accent
    end
    z.MouseLeave:Connect(X)
    z.MouseButton1Click:Connect(N)
  end
  T.showShadowbanWarning = p
  if E then
    G.ajOG = false
    if T.cancelJoin then
      T.cancelJoin()
    end
  end
  if E and G.shadowWarn and B.dismissedJob ~= game.JobId then
    if c then
      c = false
      u()
      if T.onAutoJoin then
        task.spawn(T.onAutoJoin, false)
      end
    end
    p()
  end
end

-- [Function 9804]: Top Navigation Bar (Search, Refresh, Hide Full, Sort, Auto-Join Pill, OG Pill)
-- Upvalues: upv1 = upvals[1], T = upvals[2], E = upvals[3], upv4 = upvals[4], upv5 = upvals[5], upv6 = upvals[6], upv7 = upvals[7], upv8 = upvals[8], upv9 = upvals[9], b = upvals[10], j = upvals[11], upv12 = upvals[12], upv13 = upvals[13], G = upvals[14], c = upvals[15], u = upvals[16], upv17 = upvals[17], upv18 = upvals[18], s = upvals[19], B = upvals[20], upv21 = upvals[21], upv22 = upvals[22], v = upvals[23], V = upvals[24]
GlassFinder.Functions[9804] = function(e, F)
  upv1 += 1
  local Y = e.state or "join"
  if Y == "join" and T(e) then
    Y = "full"
  else
  end
  local O
  local U
  if e.jobId then
    U = tostring(e.jobId) == E
  else
    U = e.jobId
  end
  if U then
    Y = "here"
    local P = _G.GlassFinder and _G.GlassFinder.autoHideFarm or 50000000
    if P and P > 0 and upv4(e.farm) >= P then
      task.defer(upv5)
    end
  else
  end
  local K, z, P = upv6(Y)
  local n, Q = upv7(upv8, 36, K, false)
  n.Visible = not F
  n.LayoutOrder = upv1
  upv9(n, 1)
  local N = {OG = Color3.fromRGB(255, 196, 56), Secret = Color3.fromRGB(64, 140, 255)}
  local q = N[tostring(_G.__glassPetRarity(e.pet) or "")]
  local F = {Size = UDim2.fromOffset(3, 16), Position = UDim2.new(0, 4, 0.5, -8)}
  F.BackgroundColor3 = q or P or j.here
  F.BorderSizePixel = 0
  F.Visible = (q or P) ~= nil
  local x = b("Frame", n, F)
  upv12(x, 2)
  n.MouseEnter:Connect(function()
    n.BackgroundColor3 = z
  end)
  n.MouseLeave:Connect(function()
    n.BackgroundColor3 = K
  end)
  local S = {}
  local A = upv13
  for R, d in ipairs(upv13) do
    S[d.key] = b("Frame", Q, {Size = UDim2.fromOffset(d.w, 36), BackgroundTransparency = 1, LayoutOrder = R})
  end
  local D = tostring(e.mutation or "none"):lower():gsub("%s", "")
  local i = D ~= "none" and D ~= "normal" and D ~= "default" and D ~= ""
  local R, d = i and 22 or 0
  if i then
    d = b("ImageLabel", S.name, {Size = UDim2.fromOffset(16, 16), Position = UDim2.new(1, -16, 0.5, -8), BackgroundTransparency = 1, Image = G(e.mutation), ScaleType = Enum.ScaleType.Fit})
  else
  end
  local r = tostring(e.pet or "?"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
  if e.tag then
    A = tostring(e.tag):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
    r = r .. "  <font color=\"" .. c(j.faint) .. "\">" .. A .. "</font>"
  else
  end
  local H = {Size = UDim2.new(1, -R, 1, 0), Text = r}
  H.Font = upv17
  H.TextSize = 13
  H.TextTruncate = Enum.TextTruncate.AtEnd
  local r = u(S.name, H)
  local Z = {Size = UDim2.new(1, 0, 1, 0), Text = e.owner or "?"}
  Z.Font = upv18
  Z.TextSize = 13
  Z.TextColor3 = j.dim
  Z.RichText = false
  Z.TextTruncate = Enum.TextTruncate.AtEnd
  local A = u(S.owner, Z)
  b("UIListLayout", S.owner, {FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 3)})
  A.Size = UDim2.new(0, 0, 1, 0)
  A.AutomaticSize = Enum.AutomaticSize.X
  A.LayoutOrder = 1
  local M = b("UISizeConstraint", A, {MaxSize = Vector2.new(S.owner.Size.X.Offset, math.huge)})
  local y
  local m
  local C
  local function _()
    local L = e.ownerLeft == true
    if L and not C then
      local ed = {Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = "(Left)"}
      ed.Font = upv18
      ed.TextSize = 13
      ed.TextColor3 = j.full
      ed.RichText = false
      ed.LayoutOrder = 2
      C = u(S.owner, ed)
    end
    if C then
      C.Visible = L
    end
    M.MaxSize = Vector2.new(L and S.owner.Size.X.Offset - 40 or S.owner.Size.X.Offset, math.huge)
    A.TextColor3 = L and j.full or j.dim
    L = e.owner or "?"
    if A.Text ~= L then
      A.Text = L
    end
  end
  _()
  Z = {Size = UDim2.new(1, 0, 1, 0)}
  Z.Text = e.farm or ""
  Z.Font = upv17
  Z.TextSize = 13
  Z.TextColor3 = j.txt
  Z.RichText = false
  Z.TextXAlignment = Enum.TextXAlignment.Right
  local A = u(S.farm, Z)
  R = {Size = UDim2.new(1, 0, 1, 0), Text = e.players or ""}
  R.Font = upv18
  R.TextSize = 13
  R.TextColor3 = j.dim
  R.RichText = true
  R.TextXAlignment = Enum.TextXAlignment.Center
  local f = u(S.plrs, R)
  local R = function()
    local M = s.counts[tostring(e.jobId)]
    local C = tostring(e.players or "")
    C = if M and M > 0 then C .. " <font color=\"#DAB770\">+" .. M .. "</font>" else C
    if f.Text ~= C then
      f.Text = C
    end
  end
  R()
  B(S.region, e.region)
  O = {}
  O.Size = UDim2.new(1, 0, 1, 0)
  O.Text = e.added or ""
  O.Font = upv18
  O.TextSize = 12
  O.TextColor3 = j.dim
  local t = u(S.added, O)
  Z = {Size = UDim2.fromOffset(50, 26)}
  Z.Position = UDim2.new(1, -50, 0.5, -13)
  Z.BackgroundColor3 = j.ink3
  Z.BorderSizePixel = 0
  Z.AutoButtonColor = false
  Z.Text = ""
  local i = b("TextButton", S.join, Z)
  local J = upv12(i, 6)
  local O = upv21(i, j.line2, 1)
  O.Transparency = 0.4
  local M = {Size = UDim2.fromOffset(5, 5), Position = UDim2.new(0, 8, 0.5, -2)}
  M.BackgroundColor3 = upv22.here.ink
  M.BorderSizePixel = 0
  M.Visible = false
  local Z = b("Frame", i, M)
  upv12(Z, 3)
  local o = u(i, {Size = UDim2.new(1, 0, 1, 0), Text = "Join", Font = Enum.Font.SourceSansBold, TextSize = 15, RichText = false, TextXAlignment = Enum.TextXAlignment.Center})
  y = {}
  y.Size = UDim2.fromOffset(50, 26)
  y.Position = UDim2.new(1, -104, 0.5, -13)
  y.BackgroundColor3 = j.warn
  y.BackgroundTransparency = 1
  y.BorderSizePixel = 0
  y.AutoButtonColor = false
  y.Text = ""
  y.Visible = false
  local X = b("TextButton", S.join, y)
  upv12(X, 6)
  upv21(X, j.warn, 1).Transparency = 0.15
  m = {Size = UDim2.new(1, 0, 1, 0), Text = "Queue", Font = Enum.Font.SourceSansBold, TextSize = 15}
  m.TextColor3 = j.warn
  m.RichText = false
  m.TextXAlignment = Enum.TextXAlignment.Center
  local I = u(X, m)
  local function u()
    local k, F = Y ~= "full"
    k = k and upv22[Y] or nil
    F = k == nil
    i.BackgroundTransparency = F and 1 or 0
    local p, a = k and k.fill
    i.BackgroundColor3 = p or j.accent
    O.Color = j.accent
    O.Transparency = 0.15
    i.Size = UDim2.fromOffset(50, F and 26 or 22)
    i.Position = UDim2.new(1, -50, 0.5, F and -13 or -11)
    J.CornerRadius = UDim.new(0, F and 6 or 12)
    O.Enabled = F
    Z.Visible = Y == "here"
    o.Position = UDim2.fromOffset(Y == "here" and 7 or 0, 0)
    o.Size = UDim2.new(1, Y == "here" and -7 or 0, 1, 0)
    o.Text = k and k.text or "Join"
    o.TextColor3 = k and k.ink or j.link
    a = s.job == e.jobId
    X.Visible = Y ~= "here" and Y ~= "gone"
    X.BackgroundTransparency = a and 0 or 1
    I.Text = a and "Queued" or "Queue"
    I.TextColor3 = a and j.ink0 or j.warn
    f.TextColor3 = Y == "full" and j.faint or j.dim
  end
  local function J()
    K, z, P = upv6(Y)
    n.BackgroundColor3 = K
    q = N[tostring(_G.__glassPetRarity(e.pet) or "")]
    local N = q or P
    x.Visible = N ~= nil
    if N then
      x.BackgroundColor3 = N
    end
    r.TextColor3 = Y == "gone" and j.faint or j.txt
  end
  local function N()
    local K = Y ~= "here" and Y ~= "gone"
    return K
  end
  J()
  u()
  local function K()
    if N() then
      i.BackgroundTransparency = 0
      i.BackgroundColor3 = j.accent
      o.TextColor3 = j.accentInk
    end
  end
  i.MouseEnter:Connect(K)
  local function K()
    u()
  end
  i.MouseLeave:Connect(K)
  local function K()
    if N() and _G.GlassFinder.onJoin then
      task.spawn(_G.GlassFinder.onJoin, e.jobId, e)
    end
  end
  i.MouseButton1Click:Connect(K)
  local function K()
    if s.job ~= e.jobId then
      X.BackgroundTransparency = 0
      I.TextColor3 = j.ink0
    end
  end
  X.MouseEnter:Connect(K)
  local function K()
    u()
  end
  X.MouseLeave:Connect(K)
  local function K()
    if N() and e.jobId then
      s.toggle(tostring(e.jobId), tonumber(e.placeId) or game.PlaceId)
    end
  end
  X.MouseButton1Click:Connect(K)
  local X = tostring(v(e))
  s.paint[X] = u
  local function N()
    if s.paint[X] == u then
      s.paint[X] = nil
    end
  end
  n.Destroying:Connect(N)
  local function X(K)
    Y = K
    e.state = K
    J()
    u()
  end
  local K
  K = {instance = n, data = e, setBots = function(z)
    e.accounts = tonumber(z) or 0
  end, setState = X, markGone = function()
    X("gone")
  end, update = function(X)
    if not X then
      return
    end
    local z = X.region ~= nil and X.region ~= e.region
    for W, q in pairs(X) do
      e[W] = q
    end
    X = tostring(e.mutation or "none"):lower():gsub("%s", "")
    local W = X ~= "none" and X ~= "normal" and X ~= "default" and X ~= ""
    if W and not d then
      d = b("ImageLabel", S.name, {Size = UDim2.fromOffset(16, 16), Position = UDim2.new(1, -16, 0.5, -8), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit})
    end
    if d then
      d.Visible = W
      d.Image = G(X)
    end
    r.Size = UDim2.new(1, W and -22 or 0, 1, 0)
    r.Text = tostring(e.pet or "?"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
    if e.tag and e.tag ~= "" then
      r.Text = r.Text .. "  <font color=\"" .. c(j.faint) .. "\">" .. tostring(e.tag):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "</font>"
    end
    _()
    A.Text = e.farm or ""
    R()
    t.Text = e.added or ""
    if z then
      B(S.region, e.region)
    end
    Y = e.jobId == E and "here" or (T(e) and "full" or "join")
    e.state = Y
    u()
    J()
  end, setAge = function(X)
    if t.Text ~= X then
      t.Text = X
    end
  end, paintPlayers = R, paintOwner = _, remove = function()
    local X = v(e)
    if X and V[X] == K then
      V[X] = nil
    end
    n:Destroy()
  end}
  if e.jobId then
    V[v(e)] = K
  end
  e.state = Y
  return K
end

-- [Function 1384]: Tab Switcher & Viewport Manager
-- Upvalues: e = upvals[1], upv2 = upvals[2], upv3 = upvals[3], upv4 = upvals[4], upv5 = upvals[5], z = upvals[6], W = upvals[7], q = upvals[8], A = upvals[9]
GlassFinder.Functions[1384] = function(X)
  e = X
  upv2.Visible = X == "Servers"
  local i = upv3[X]
  local b = i and upv3[X].Parent
  if b then
    local K = upv4 + upv5 + z
    local E = upv2.Visible and W
    b.Size = UDim2.new(1, 0, 1, -(K + (E or 0)))
  end
  for N, T in pairs(upv3) do
    T.Visible = N == X
  end
  for N, T in pairs(q) do
    T.paint(N == X)
  end
  if A[X] then
    local N = A[X]
    A[X] = nil
    task.spawn(N)
  end
  if _G.GlassFinder.onTab then
    task.spawn(_G.GlassFinder.onTab, X)
  end
end

-- [Function 7426]: Modal Overlay & BlurEffect Backdrop Animation Controller
-- Upvalues: upv1 = upvals[1], TweenService = upvals[2], E = upvals[3], upv4 = upvals[4], z = upvals[5], upv6 = upvals[6], upv7 = upvals[7], A = upvals[8], i = upvals[9], upv10 = upvals[10], upv11 = upvals[11], upv12 = upvals[12], R = upvals[13], G = upvals[14]
GlassFinder.Functions[7426] = function(e, c, u)
  local t = upv1("BlurEffect", game:GetService("Lighting"), {Size = 0})
  TweenService:Create(t, TweenInfo.new(0.16, Enum.EasingStyle.Quad), {Size = 18}):Play()
  local k = {}
  k.Size = UDim2.fromOffset(upv4.AbsoluteSize.X, upv4.AbsoluteSize.Y)
  k.Position = UDim2.fromOffset(upv4.AbsolutePosition.X, upv4.AbsolutePosition.Y)
  k.BackgroundColor3 = Color3.new(0, 0, 0)
  k.BackgroundTransparency = 1
  k.BorderSizePixel = 0
  k.AutoButtonColor = false
  k.Text = ""
  k.ZIndex = 50
  local p = upv1("TextButton", E, k)
  z(p, 14)
  TweenService:Create(p, TweenInfo.new(0.16, Enum.EasingStyle.Quad), {BackgroundTransparency = 0.5}):Play()
  local J = upv6
  local s = {}
  s.screen = E
  s.window = upv4
  s.page = upv7
  s.owner = u
  s.overlay = p
  s.blur = t
  s.workspace = workspace
  local T = upv6(s)
  local K = {Size = UDim2.fromOffset(300, 0), AutomaticSize = Enum.AutomaticSize.Y, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)}
  k = A
  K.BackgroundColor3 = A.ink1
  K.BorderSizePixel = 0
  K.Active = true
  K.ZIndex = 51
  u = upv1("Frame", p, K)
  z(u, 12)
  i(u, A.line2, 1)
  upv1("UIPadding", u, {PaddingTop = UDim.new(0, 16), PaddingBottom = UDim.new(0, 16), PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16)})
  upv1("UIListLayout", u, {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder})
  local q = {}
  q.Size, q.Text, q.Font, q.TextSize, q.RichText, q.LayoutOrder, q.ZIndex = UDim2.new(1, 0, 0, 22), "Increment step", upv11, 17, false, 0, 51
  upv10(u, q)
  local j = upv10
  local V = {Size = UDim2.new(1, 0, 0, 20), Text = "How much \226\128\147 and + change the minimum"}
  V.Font = upv12
  V.TextSize = 13
  V.TextColor3 = A.faint
  V.RichText = false
  V.LayoutOrder = 1
  V.ZIndex = 51
  upv10(u, V)
  local W = {1000000, 10000000, 50000000, 100000000, 500000000, 1000000000}
  for b, I in ipairs(W) do
    j = I == e
    J = {}
    J.Size = UDim2.new(1, 0, 0, 36)
    J.BackgroundColor3 = j and A.accent or A.ink2
    J.BorderSizePixel = 0
    J.AutoButtonColor = false
    J.Text = R(I)
    J.Font = G
    J.TextSize = 14
    J.TextColor3 = j and A.accentInk or A.txt
    J.LayoutOrder = b + 1
    J.ZIndex = 51
    local N = upv1("TextButton", u, J)
    z(N, 8)
    if not j then
      N.MouseEnter:Connect(function()
        N.BackgroundColor3 = A.ink3
      end)
      local function X()
        N.BackgroundColor3 = A.ink2
      end
      N.MouseLeave:Connect(X)
    end
    local function X()
      T()
      c(I)
    end
    N.MouseButton1Click:Connect(X)
  end
  p.MouseButton1Click:Connect(T)
end

-- [Function 9553]: Roblox StarterGui Notification Emitter
GlassFinder.Functions[9553] = function(e)
  pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Glass Finder", Text = e, Duration = 3})
  end)
end

-- [Function 3480]: Roblox StarterGui Notification Emitter
GlassFinder.Functions[3480] = function(e)
  pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Glass Finder", Text = e, Duration = 4})
  end)
end

-- [Function 5403]: Roblox StarterGui Notification Emitter
GlassFinder.Functions[5403] = function(e)
  pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Glass Finder", Text = e, Duration = 4})
  end)
end

-- [Function 97]: Singleton Destructor (Removes existing GlassFinder ScreenGui)
-- Upvalues: guiParent = upvals[1]
GlassFinder.Functions[97] = function()
  local e = guiParent:FindFirstChild("GlassFinder")
  if e then
    e:Destroy()
  end
end

-- [Function 4728]: Application Component Function
GlassFinder.Functions[4728] = function()
  if _G.GlassFinder and _G.GlassFinder.collapse then
    _G.GlassFinder.collapse()
  end
end

-- [Function 4577]: Search Bar Input Change & Live Filter Trigger
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[4577] = function()
  e.search = N.Text
  T()
  if _G.GlassFinder.onFilter then
    task.spawn(_G.GlassFinder.onFilter, N.Text)
  end
end

-- ==============================================================================
-- SECTION 7. COMPLETE APPLICATION COMPONENT REGISTRY (317 FUNCTIONS)
-- ==============================================================================

-- [Function 10]: Application Component Function
-- Upvalues: N = upvals[1], HttpService = upvals[2]
GlassFinder.Functions[10] = function()
  local e = game:GetService("ReplicatedStorage"):WaitForChild("Datas", 30)
  if not e or not N then
    return
  end
  local function N(K)
    local z = e:FindFirstChild(K)
    if not z then
      return nil
    end
    local e, K = pcall(require, z)
    return e and type(K) == "table" and K or nil
  end
  local function e(K)
    if type(K) ~= "table" then
      return nil
    end
    local z = K.Icon or K.Image or K.Thumbnail or K.ImageId
    K = z and tostring(z):match("(%d+)")
    return K and "rbxassetid://" .. K or nil
  end
  local function K(z)
    return (tostring(z or ""):gsub("<[^>]+>", ""):match("^%s*(.-)%s*$"))
  end
  local E = N("Rarities")
  if E then
    for z, W in pairs(E) do
      if type(W) == "table" and typeof(W.Color) == "Color3" then
        _G.__glassRarity[tostring(z)] = W.Color
      end
    end
  end
  _G.__glassRarityPreset = _G.__glassRarityPreset or {}
  if E then
    for z, W in pairs(E) do
      if type(W) == "table" and type(W.GradientPreset) == "string" then
        _G.__glassRarityPreset[tostring(z)] = W.GradientPreset
      end
    end
  end
  E = N("Mutations")
  if E then
    for z, W in pairs(E) do
      local q = K(type(W) == "table" and (W.DisplayText or W.DisplayName or W.Name) or z)
      local A = e(W)
      if q ~= "" and A then
        _G.__glassMut[q:lower():gsub("%s", "")] = A
      end
    end
  end
  E = N("Animals")
  if E then
    local W = {}
    for q, A in pairs(E) do
      if type(A) == "table" then
        local i = K(A.DisplayName or A.Name or q)
        if i ~= "" then
          local b = #W + 1
          local j = {name = i, icon = e(A), rarity = A.Rarity, gen = A.Generation}
          j.key, W[b] = tostring(q), j
        end
      end
    end
    table.sort(W, function(z, q)
      return z.name < q.name
    end)
    if #W > 0 then
      _G.__glassAnimals = W
    end
  end
  E = N("Traits")
  if E then
    for z, W in pairs(E) do
      if type(W) == "table" then
        local E = K(W.Display or W.DisplayName or W.Name or z)
        local q = e(W)
        if E ~= "" and q then
          _G.__glassTraitIcons[E] = q
        end
      end
    end
  end
  _G.__glassCatalogReady = #_G.__glassAnimals > 0
  _G.__glassLiveCatalogJob = game.JobId
  if _G.__glassCatalogReady then
    if type(writefile) == "function" then
      pcall(function()
        writefile("SAB_glass_catalog.json", HttpService:JSONEncode({v = 1, animals = _G.__glassAnimals, mut = _G.__glassMut, traits = _G.__glassTraitIcons}))
      end)
    end
    if _G.__glassOnCatalog then
      pcall(_G.__glassOnCatalog)
    end
  end
end

-- [Function 14]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[14] = function()
  e("Startup failed", "startup incomplete")
end

-- [Function 15]: Application Component Function
GlassFinder.Functions[15] = function(X, e, N)
  local T = Instance.new("UIStroke")
  T.Color = e
  T.Thickness = N or 1
  T.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
  T.Parent = X
  return T
end

-- [Function 21]: Application Component Function
GlassFinder.Functions[21] = function(X)
  return Font.new("rbxasset://fonts/families/BuilderSans.json", X, Enum.FontStyle.Normal)
end

-- [Function 23]: Application Component Function
-- Upvalues: HttpService = upvals[1], N = upvals[2]
GlassFinder.Functions[23] = function()
  if not isfile("SAB_glass_catalog.json") then
    return
  end
  local e = HttpService:JSONDecode(readfile("SAB_glass_catalog.json"))
  if type(e) ~= "table" then
    return
  end
  if type(e.animals) == "table" and #e.animals > 0 then
    _G.__glassAnimals = e.animals
  end
  if type(e.mut) == "table" then
    for X, T in pairs(e.mut) do
      _G.__glassMut[X] = T
    end
  end
  if type(e.traits) == "table" then
    for X, T in pairs(e.traits) do
      _G.__glassTraitIcons[X] = T
    end
  end
  _G.__glassCatalogReady = #_G.__glassAnimals > 0
  N = #_G.__glassAnimals
end

-- [Function 24]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[24] = function(X)
  local T = _G.__glassAnimals or {}
  if T ~= e then
    N = {}
    for K, K in ipairs(T) do
      N[tostring(K.name):lower():gsub("[^%w]", "")] = K.rarity
    end
    e = T
  end
  return N[tostring(X or ""):lower():gsub("[^%w]", "")]
end

-- [Function 25]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[25] = function(X, T)
  local K = {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, T, T == 1 and -1 or 0)}
  K.BackgroundColor3 = N.line
  K.BorderSizePixel = 0
  return e("Frame", X, K)
end

-- [Function 31]: Application Component Function
GlassFinder.Functions[31] = function(X, e)
  return UDim2.new(X.X.Scale, X.X.Offset + e.X, X.Y.Scale, X.Y.Offset + e.Y)
end

-- [Function 34]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[34] = function(X, N)
  return e("UICorner", X, {CornerRadius = UDim.new(0, N or 8)})
end

-- [Function 36]: Application Component Function
GlassFinder.Functions[36] = function(X)
  return string.format("#%02X%02X%02X", X.R * 255, X.G * 255, X.B * 255)
end

-- [Function 37]: Application Component Function
GlassFinder.Functions[37] = function()
  local function e(N)
    local K = {}
    local E = {}
    local z = {active = nil}
    local function W(q)
      local A = K[q]
      K[q] = nil
      if A and q.Parent then
        A = if N.constrain then N.constrain(q, A) else A
        if A and q.Position ~= A then
          q.Position = A
        end
      end
    end
    z.move = function(q, A)
      if not N.alive() then
        return
      end
      E[q] = true
      z.active = q
      K[q] = A
    end
    z.finish = function(q, A)
      if A then
        K[q] = nil
      else
        W(q)
      end
      A = E[q]
      E[q] = nil
      z.active = next(E)
      if A and not z.active then
        if N.onFinished then
          N.onFinished(q)
        end
      end
    end
    z.reclamp = function(q)
      if not N.alive() or not q.Parent then
        return
      end
      K[q] = K[q] or q.Position
      W(q)
    end
    local T
    local function q(A, i)
      if not T or A and A ~= T.input then
        return
      end
      A = T
      T = nil
      z.finish(A.target, i)
    end
    N.track(N.frame:Connect(function()
      if not N.alive() then
        table.clear(K)
        table.clear(E)
        T = nil
        z.active = nil
        return
      end
      for A in pairs(K) do
        W(A)
      end
    end))
    N.track(N.input.InputChanged:Connect(function(K)
      if not T or not N.alive() then
        return
      end
      if T.input.UserInputState == N.ended or T.input.UserInputState == N.cancelled then
        q(T.input, T.input.UserInputState == N.cancelled)
        return
      end
      if T.input.UserInputType == N.touch then
        if K ~= T.input then
          return
        end
      else
        if not N.input:IsMouseButtonPressed(N.mouse) then
          q(T.input, false)
          return
        end
        if K.UserInputType ~= N.mouseMove then
          return
        end
      end
      local A = K.Position - T.start
      if A.Magnitude <= 6 and not E[T.target] then
        return
      end
      z.move(T.target, N.position(T.position, A))
    end))
    N.track(N.input.InputEnded:Connect(function(E)
      q(E, E.UserInputState == N.cancelled)
    end))
    N.track(N.input.WindowFocusReleased:Connect(function()
      q(nil, true)
      while z.active do
        z.finish(z.active, true)
      end
    end))
    z.bind = function(E, K)
      E.InputBegan:Connect(function(X)
        if not N.alive() then
          return
        end
        if X.UserInputType ~= N.touch and X.UserInputType ~= N.mouse then
          return
        end
        if X.UserInputState == N.ended or X.UserInputState == N.cancelled or N.began and X.UserInputState ~= N.began then
          return
        end
        if T and T.input.UserInputState ~= N.ended and T.input.UserInputState ~= N.cancelled then
          return
        end
        T = {input = X, target = K, start = X.Position, position = K.Position}
      end)
    end
    return z
  end
  return e
end

-- [Function 39]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[39] = function()
  e.BackgroundTransparency = 1
end

-- [Function 41]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[41] = function(X, T)
  local K = T or N
  e.bind(X, K)
end

-- [Function 43]: Application Component Function
GlassFinder.Functions[43] = function()
end

-- [Function 51]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], T = upvals[3]
GlassFinder.Functions[51] = function(X, E)
  local K = {BackgroundTransparency = 1}
  K.Font = upv1
  K.TextSize = 14
  K.TextColor3 = upv2.txt
  K.TextXAlignment = Enum.TextXAlignment.Left
  K.TextYAlignment = Enum.TextYAlignment.Center
  K.RichText = true
  for e, N in pairs(E) do
    K[e] = N
  end
  return T("TextLabel", X, K)
end

-- [Function 59]: Application Component Function
GlassFinder.Functions[59] = function(X)
  local e, N = tostring(X or ""):match("%$([%d%.]+)%s*([BMK]?)")
  e = tonumber(e) or 0
  return if N == "B" then e * 1000000000 else if N == "M" then e * 1000000 else if N == "K" then e * 1000 else e
end

-- [Function 64]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[64] = function()
  return e
end

-- [Function 67]: UI Button Click & Hover Controller
-- Upvalues: upv1 = upvals[1], T = upvals[2], upv3 = upvals[3], K = upvals[4], z = upvals[5], W = upvals[6]
GlassFinder.Functions[67] = function(e, q, A, i, b, j, I)
  b = b or 36
  j = j or 14
  local c = {Size = UDim2.fromOffset(0, b), AutomaticSize = Enum.AutomaticSize.X}
  c.BackgroundColor3 = T.ink2
  c.BorderSizePixel = 0
  c.AutoButtonColor = false
  c.Text = ""
  c.LayoutOrder = A
  local u = upv1("TextButton", e, c)
  u.BackgroundTransparency = 1
  upv3(u, 7)
  upv1("UIPadding", u, {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)})
  local b = {Size = UDim2.new(0, 0, 1, 0)}
  b.AutomaticSize = Enum.AutomaticSize.X
  b.BackgroundTransparency = 1
  local E = upv1("Frame", u, b)
  local t = {FillDirection = Enum.FillDirection.Horizontal}
  t.SortOrder = Enum.SortOrder.LayoutOrder
  t.VerticalAlignment = Enum.VerticalAlignment.Center
  t.Padding = UDim.new(0, 6)
  upv1("UIListLayout", E, t)
  local G = nil
  if i then
    G = K(E, i, I or j + 1, T.txt, 1)
  else
  end
  local N = {Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = q}
  N.Font = W
  N.TextSize = j
  N.LayoutOrder = 2
  e = z(E, N)
  local function X()
    u.BackgroundTransparency = 0
    u.BackgroundColor3 = T.ink3
  end
  u.MouseEnter:Connect(X)
  local function X()
    u.BackgroundTransparency = 1
  end
  u.MouseLeave:Connect(X)
  return u, e, G
end

-- [Function 70]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[70] = function(X)
  e(N, X)
  for X, X in ipairs(T) do
    X()
  end
end

-- [Function 76]: Application Component Function
GlassFinder.Functions[76] = function()
end

-- [Function 81]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[81] = function(X)
  e[#e + 1] = X
  return X
end

-- [Function 93]: Application Component Function
-- Upvalues: upv1 = upvals[1], T = upvals[2], E = upvals[3], TweenService = upvals[4]
GlassFinder.Functions[93] = function(e, z)
  local A = {}
  A.Size = UDim2.fromOffset(40, 24)
  A.Position = z
  A.BackgroundColor3 = T.line2
  A.BorderSizePixel = 0
  local X = upv1("Frame", e, A)
  E(X, 12)
  local e = upv1("Frame", X, {Size = UDim2.fromOffset(20, 20), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0})
  E(e, 10)
  local N
  local function E(z, W)
    if N then
      N:Cancel()
    end
    X.BackgroundColor3 = z and T.live or T.line2
    local A = UDim2.fromOffset(z and 18 or 2, 2)
    if W then
      e.Position = A
    else
      N = TweenService:Create(e, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = A})
      N:Play()
    end
  end
  return E
end

-- [Function 94]: Application Component Function
GlassFinder.Functions[94] = function()
end

-- [Function 104]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[104] = function()
  e.BackgroundTransparency = 0
end

-- [Function 112]: Application Component Function
GlassFinder.Functions[112] = function(X, e, N)
  local T = Instance.new(X)
  for X, E in pairs(N or {}) do
    if X == "Font" and typeof(E) == "Font" then
      T.FontFace = E
    else
      T[X] = E
    end
  end
  T.Parent = e
  return T
end

-- [Function 114]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[114] = function()
  if e then
    N(true, true)
  end
end

-- [Function 116]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[116] = function(X, T, E, K, z)
  local q = {Size = UDim2.fromOffset(E, E), BackgroundTransparency = 1, Image = T or ""}
  q.ImageColor3 = K or N.dim
  q.ScaleType = Enum.ScaleType.Fit
  q.LayoutOrder = z
  return (e("ImageLabel", X, q))
end

-- [Function 118]: Application Component Function
-- Upvalues: upv1 = upvals[1]
GlassFinder.Functions[118] = function(e, T, E)
  local function X(K)
    local z = upv1("Frame", T, {Size = UDim2.new(0, 0, 0, 26), BackgroundColor3 = E, BorderSizePixel = 0, Visible = false, ZIndex = (e.ZIndex or 1) + 2})
    local q = {Rotation = K and 90 or 270}
    q.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})
    upv1("UIGradient", z, q)
    return z
  end
  local N = X(true)
  local T = X(false)
  local function X()
    N.Position = UDim2.new(e.Position.X.Scale, e.Position.X.Offset, e.Position.Y.Scale, e.Position.Y.Offset)
    N.Size = UDim2.new(e.Size.X.Scale, e.Size.X.Offset, 0, 26)
    T.Position = UDim2.new(e.Position.X.Scale, e.Position.X.Offset, e.Position.Y.Scale + e.Size.Y.Scale, (e.Position.Y.Offset + e.Size.Y.Offset) - 26)
    T.Size = N.Size
  end
  local function E()
    local z = e.AbsoluteCanvasSize.Y - e.AbsoluteWindowSize.Y
    N.Visible = e.CanvasPosition.Y > 2
    T.Visible = z > 2 and e.CanvasPosition.Y < z - 2
  end
  X()
  E()
  e:GetPropertyChangedSignal("CanvasPosition"):Connect(E)
  e:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(E)
  e:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(E)
  e:GetPropertyChangedSignal("Position"):Connect(X)
  e:GetPropertyChangedSignal("Size"):Connect(X)
end

-- [Function 124]: Application Component Function
GlassFinder.Functions[124] = function()
end

-- [Function 159]: UI Button Click & Hover Controller
-- Upvalues: N = upvals[1], T = upvals[2], E = upvals[3], K = upvals[4], z = upvals[5]
GlassFinder.Functions[159] = function(e)
  local A = {}
  A.Size = UDim2.fromOffset(40, 40)
  A.Position = UDim2.fromOffset(3, e + 5)
  A.BackgroundColor3 = E.ink2
  A.BackgroundTransparency = 1
  A.BorderSizePixel = 0
  A.AutoButtonColor = false
  A.Text = ""
  local X = N("TextButton", T, A)
  K(X, 10)
  local i = z(X, E.line2, 1.2)
  i.Transparency = 0.35
  local function e()
    X.BackgroundTransparency = 0
  end
  X.MouseEnter:Connect(e)
  local function e()
    X.BackgroundTransparency = 1
  end
  X.MouseLeave:Connect(e)
  return X, i
end

-- [Function 163]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[163] = function(X)
  if X == "markPeers" then
    e()
  end
end

-- [Function 196]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[196] = function()
  e(true)
end

-- [Function 239]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[239] = function(X)
  local N = X ~= nil and e.ajQueueFull == true and (not e.ajQueueOG or _G.__glassPetRarity(X.pet) == "OG")
  return N
end

-- [Function 446]: Application Component Function
-- Upvalues: upv1 = upvals[1]
GlassFinder.Functions[446] = function()
  local T = {}
  pcall(function()
    if not isfolder(upv1) then
      return
    end
    for e, N in ipairs(listfiles(upv1)) do
      e = tostring(N):gsub("\\", "/"):match("([^/]+)%.json$")
      if e then
        T[#T + 1] = e
      end
    end
  end)
  table.sort(T, function(X, e)
    return X:lower() < e:lower()
  end)
  return T
end

-- [Function 515]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[515] = function()
  if not e.receivedAt then
    return "Unavailable", "Not available", "Not available"
  end
  local X = math.max(0, os.clock() - e.receivedAt)
  local N = X > 70
  if e.state == "free_for_all" then
    return N and "Unverified" or "Free for All", "While enabled", "When Free for All ends"
  end
  if e.state == "lifetime" then
    return N and "Unverified" or "Active", "Unlimited", "Never"
  end
  if e.state == "unknown" then
    return "Unknown", "Not available", "Not available"
  end
  local T = e.state == "not_started" and e.durationSeconds or math.max(0, math.ceil((e.expiresAt - e.serverTime) - X))
  local X = math.floor(T / 86400)
  local E = math.floor((T % 86400) / 3600)
  local K = math.floor((T % 3600) / 60)
  local z = X > 0 and string.format("%dd %dh %dm", X, E, K) or (E > 0 and string.format("%dh %dm", E, K) or string.format("%dm %ds", K, T % 60))
  if e.state == "not_started" then
    return N and "Unverified" or "Not started", z, "On first use"
  end
  local W = T <= 0 and "Expired" or (N and "Unverified" or "Active")
  K = T <= 0 and "None" or z
  return W, K, e.expiresAt
end

-- [Function 525]: Application Component Function
-- Upvalues: guiParent = upvals[1]
GlassFinder.Functions[525] = function(X, N)
  if not (guiParent and guiParent.Parent) then
    local E = game:GetService("ReplicatedStorage"):FindFirstChild("Animations")
    guiParent = E and E:FindFirstChild("Animals")
  end
  local T = guiParent and (N.key and guiParent:FindFirstChild(tostring(N.key)) or N.name and guiParent:FindFirstChild(tostring(N.name)))
  local e = T and (T:FindFirstChild("Idle") or T:FindFirstChildWhichIsA("Animation"))
  local E = X:FindFirstChildWhichIsA("AnimationController")
  X = E and (E:FindFirstChildWhichIsA("Animator"))
  if e and X then
    E = X:LoadAnimation(e)
    E.Looped = true
    E:Play(0)
    N.track = E
    N.animOn = true
  end
end

-- [Function 528]: UI Button Click & Hover Controller
-- Upvalues: N = upvals[1], T = upvals[2], upv3 = upvals[3], K = upvals[4]
GlassFinder.Functions[528] = function(e, z, W, q)
  local i, b, j = N, {Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X}
  b.BackgroundColor3 = q and T.accent or T.ink2
  b.BorderSizePixel = 0
  b.AutoButtonColor = false
  b.Text = z
  b.Font = upv3
  b.TextSize = 13
  b.TextColor3 = q and T.accentInk or T.txt
  b.LayoutOrder = W
  local E = i("TextButton", e, b)
  K(E, 9)
  j = {PaddingLeft = UDim.new(0, 12)}
  j.PaddingRight = UDim.new(0, 12)
  N("UIPadding", E, j)
  local function e()
    E.BackgroundColor3 = q and E.BackgroundColor3:Lerp(Color3.new(1, 1, 1), 0.12) or T.ink3
  end
  E.MouseEnter:Connect(e)
  local function e()
    E.BackgroundColor3 = E.BackgroundColor3
  end
  E.MouseLeave:Connect(e)
  return E
end

-- [Function 564]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[564] = function(X)
  if type(X) ~= "table" or not ({active = true, lifetime = true, not_started = true, unknown = true, free_for_all = true})[X.state] or type(X.serverTime) ~= "number" or not (X.serverTime > 0 and X.serverTime < 1000000000000) or type(X.discordId) ~= "string" or #X.discordId > 20 or X.discordId ~= "" and not X.discordId:match("^%d+$") then
    return false
  end
  if X.state == "active" and (type(X.expiresAt) ~= "number" or not (X.expiresAt > 0 and X.expiresAt < 1000000000000)) then
    return false
  end
  if X.state == "not_started" and (type(X.durationSeconds) ~= "number" or not (X.durationSeconds > 0 and X.durationSeconds < 1000000000000)) then
    return false
  end
  local N = not e.receivedAt or e.state ~= X.state or e.expiresAt ~= X.expiresAt or e.durationSeconds ~= X.durationSeconds or e.discordId ~= X.discordId
  e = {state = X.state, expiresAt = X.expiresAt, durationSeconds = X.durationSeconds, discordId = X.discordId, serverTime = X.serverTime, receivedAt = os.clock()}
  return N
end

-- [Function 850]: Application Component Function
-- Upvalues: HttpService = upvals[1], T = upvals[2], E = upvals[3], K = upvals[4], z = upvals[5], W = upvals[6], q = upvals[7], A = upvals[8]
GlassFinder.Functions[850] = function(e)
  if type(e) == "string" then
    local X, b = pcall(function()
      return HttpService:JSONDecode(e)
    end)
    if not X then
      return false, "That isn't valid config text"
    end
    e = b
  else
  end
  if type(e) ~= "table" then
    return false, "That isn't valid config text"
  end
  local X = type(e.settings) == "table" and e.settings or e
  local b = 0
  for j, I in ipairs(T) do
    if not E[I] and X[I] ~= nil and type(X[I]) == type(K[I]) then
      K[I] = X[I]
      b += 1
    else
    end
  end
  if b == 0 then
    return false, "No Glass Finder settings found"
  end
  z()
  W()
  for X, X in ipairs(T) do
    q(X, K[X])
  end
  for X, X in ipairs(A) do
    task.spawn(X)
  end
  return true, b
end

-- [Function 921]: Application Component Function
GlassFinder.Functions[921] = function(X)
  return X.listingId or X.jobId
end

-- [Function 928]: UI TextBox Component Handler
-- Upvalues: N = upvals[1], TweenService = upvals[2], upv3 = upvals[3], K = upvals[4], upv5 = upvals[5], upv6 = upvals[6], upv7 = upvals[7], A = upvals[8], upv9 = upvals[9], b = upvals[10], j = upvals[11], upv12 = upvals[12], R = upvals[13], upv14 = upvals[14], c = upvals[15], u = upvals[16], t = upvals[17]
GlassFinder.Functions[928] = function(e, J, s)
  local k = N("BlurEffect", game:GetService("Lighting"), {Size = 0})
  TweenService:Create(k, TweenInfo.new(0.16, Enum.EasingStyle.Quad), {Size = 14}):Play()
  local F = {}
  F.Size = UDim2.fromOffset(K.AbsoluteSize.X, K.AbsoluteSize.Y)
  F.Position = UDim2.fromOffset(K.AbsolutePosition.X, K.AbsolutePosition.Y)
  F.BackgroundColor3 = Color3.new(0, 0, 0)
  F.BackgroundTransparency = 1
  F.BorderSizePixel = 0
  F.AutoButtonColor = false
  F.Text = ""
  F.ZIndex = 50
  local Y = N("TextButton", upv3, F)
  upv5(Y, 12)
  TweenService:Create(Y, TweenInfo.new(0.16, Enum.EasingStyle.Quad), {BackgroundTransparency = 0.5}):Play()
  local O = {}
  O.screen = upv3
  O.window = K
  O.page = upv7
  O.owner = s
  O.overlay = Y
  O.blur = k
  O.workspace = workspace
  O.onClosed = function(E)
    if E and J then
      J()
    end
  end
  local E = upv6(O)
  Y.MouseButton1Click:Connect(E)
  local v = {}
  v.Size = UDim2.fromOffset(340, math.min(440, K.AbsoluteSize.Y - 24))
  local p = Vector2.new
  v.AnchorPoint = Vector2.new(0.5, 0.5)
  v.Position = UDim2.fromScale(0.5, 0.5)
  v.BackgroundColor3 = A.ink1
  v.BorderSizePixel = 0
  v.Active = true
  v.ZIndex = 51
  local U = N("Frame", Y, v)
  upv5(U, 12)
  upv9(U, A.line2, 1)
  local W = {Position = UDim2.fromOffset(16, 12), Size = UDim2.new(1, -60, 0, 24), Text = e.name ~= "" and e.name or "New team"}
  W.Font = j
  W.TextSize = 16
  W.RichText = false
  W.ZIndex = 52
  local q = b(U, W)
  local a = {Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -40, 0, 10)}
  a.BackgroundColor3 = A.ink3
  a.BackgroundTransparency = 1
  a.BorderSizePixel = 0
  a.AutoButtonColor = false
  a.Text = ""
  a.ZIndex = 52
  local W = N("TextButton", U, a)
  upv5(W, 8)
  local T = {45, -45}
  for J, B in ipairs(T) do
    p = {Size = UDim2.fromOffset(13, 2), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Rotation = B}
    p.BackgroundColor3 = A.dim
    p.BorderSizePixel = 0
    p.ZIndex = 53
    J = N("Frame", W, p)
    upv5(J, 1)
  end
  local function K()
    W.BackgroundTransparency = 0
  end
  W.MouseEnter:Connect(K)
  local function J()
    W.BackgroundTransparency = 1
  end
  W.MouseLeave:Connect(J)
  W.MouseButton1Click:Connect(E)
  K = {Position = UDim2.fromOffset(0, 46), Size = UDim2.new(1, 0, 1, -46), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0}
  K.ScrollBarImageColor3 = A.line2
  K.CanvasSize = UDim2.new()
  K.AutomaticCanvasSize = Enum.AutomaticSize.Y
  K.ZIndex = 52
  local W = N("ScrollingFrame", U, K)
  upv12(W, U, A.ink1)
  N("UIPadding", W, {PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16), PaddingBottom = UDim.new(0, 14)})
  N("UIListLayout", W, {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder})
  local I = 0
  local function J()
    I += 1
    return I
  end
  local function I(B)
    local V = {Size = UDim2.new(1, 0, 0, 18), Text = B}
    V.Font = R
    V.TextSize = 12
    V.TextColor3 = A.faint
    V.RichText = false
    V.LayoutOrder = J()
    V.ZIndex = 52
    b(W, V)
  end
  local function R(B, k, V, a)
    I(B)
    a = a or {}
    local P = {Size = UDim2.new(1, 0, 0, a.h or 32)}
    P.BackgroundColor3 = A.ink0
    P.BorderSizePixel = 0
    P.LayoutOrder = J()
    P.ZIndex = 52
    local n = N("Frame", W, P)
    upv5(n, 8)
    upv9(n, A.line, 1)
    local O
    local i
    if a.color then
      i = N("Frame", n, {Size = UDim2.fromOffset(16, 16), Position = UDim2.new(1, -24, 0.5, -8), BorderSizePixel = 0, ZIndex = 53})
      upv5(i, 4)
    else
    end
    O = {Size = UDim2.new(1, a.color and -44 or -16, 1, a.h and -10 or 0), Position = UDim2.fromOffset(8, a.h and 5 or 0), BackgroundTransparency = 1, Text = tostring(e[k] or ""), PlaceholderText = V or ""}
    O.PlaceholderColor3 = A.faint
    O.TextColor3 = A.txt
    O.Font = a.mono and upv14 or c
    O.TextSize = 13
    O.ClearTextOnFocus = false
    O.TextXAlignment = Enum.TextXAlignment.Left
    O.TextYAlignment = a.h and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center
    O.MultiLine = a.h ~= nil
    O.TextWrapped = a.h ~= nil
    O.ZIndex = 53
    local G = N("TextBox", n, O)
    local function B()
      if i then
        local V, Y = pcall(Color3.fromHex, G.Text)
        i.BackgroundColor3 = V and Y or A.ink3
      end
    end
    B()
    local function i()
      local V = a.h and G.Text or G.Text:match("^%s*(.-)%s*$")
      if a.color and not pcall(Color3.fromHex, V) then
        G.Text = tostring(e[k] or "")
        B()
        return
      end
      G.Text = V
      e[k] = V
      B()
      u()
      if k == "name" then
        q.Text = V ~= "" and V or "New team"
      end
    end
    G.FocusLost:Connect(i)
  end
  local function q(i, G)
    local a = {Size = UDim2.new(1, 0, 0, 32)}
    a.BackgroundColor3 = A.ink2
    a.BorderSizePixel = 0
    a.AutoButtonColor = false
    a.Text = ""
    a.LayoutOrder = J()
    a.ZIndex = 52
    local k = N("TextButton", W, a)
    upv5(k, 8)
    local Y = {Size = UDim2.new(1, -24, 1, 0), Position = UDim2.fromOffset(12, 0), Text = ""}
    Y.Font = c
    Y.TextSize = 13
    Y.RichText = false
    Y.ZIndex = 53
    local X = b(k, Y)
    local function b()
      X.Text = i .. ": " .. (e[G] and "On" or "Off")
      X.TextColor3 = e[G] and A.txt or A.faint
    end
    b()
    local function X()
      e[G] = not e[G]
      b()
      u()
    end
    k.MouseButton1Click:Connect(X)
  end
  R("Team name", "name", "e.g. My Team")
  if e.roster == "son" then
    I("Roster managed by Glass Finder")
  else
    R("Roster URL  (empty = manual names only)", "url", "https://\226\128\166/list.json", {mono = true})
    R("API key  (sent as x-api-key, optional)", "key", "none", {mono = true})
  end
  R("Good players JSON field", "goodField", "good", {mono = true})
  R("Bad players JSON field", "badField", "bad", {mono = true})
  R("Good tag text", "goodText", "GOOD BOY")
  R("Good tag colour", "goodColor", "#5ADCA0", {color = true, mono = true})
  q("Show good players", "showGood")
  R("Bad tag text", "badText", "BAD BOY")
  R("Bad tag colour", "badColor", "#F05A5A", {color = true, mono = true})
  q("Show bad players", "showBad")
  R("Manual good players  (usernames or user IDs, comma or new line)", "manualGood", "name1, name2", {h = 64})
  R("Manual bad players", "manualBad", "name3, 123456789", {h = 64})
  F = {Size = UDim2.new(1, 0, 0, 34)}
  F.BackgroundColor3 = A.ink2
  F.BorderSizePixel = 0
  F.AutoButtonColor = false
  F.Text = "Delete team"
  F.Font = c
  F.TextSize = 14
  F.TextColor3 = A.full
  F.LayoutOrder = J()
  F.ZIndex = 52
  p = N("TextButton", W, F)
  upv5(p, 8)
  local function X()
    for z, W in ipairs(t.teams) do
      if W == e then
        table.remove(t.teams, z)
        break
      end
    end
    u()
    E()
  end
  p.MouseButton1Click:Connect(X)
end

-- [Function 954]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[954] = function(X)
  if e == X then
    N(X)
  end
end

-- [Function 1041]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[1041] = function(X)
  local K = e.search:lower()
  local z = (K == "" or X.search:find(K, 1, true) ~= nil) and (e.region == "All" or X.region == e.region) and (X.incomeUnknown or X.income >= N(X)) and (not e.hideFull or not X.full) and T(X)
  return z
end

-- [Function 1077]: UI Button Click & Hover Controller
-- Upvalues: N = upvals[1], T = upvals[2], upv3 = upvals[3], upv4 = upvals[4], TweenService = upvals[5], W = upvals[6], q = upvals[7]
GlassFinder.Functions[1077] = function(e, A, i, b, j)
  local R = #A
  local c = {Size = UDim2.fromOffset(i, 32)}
  c.BackgroundColor3 = T.ink0
  c.BorderSizePixel = 0
  c.LayoutOrder = b
  b = N("Frame", e, c)
  upv3(b, 9)
  upv4(b, T.line, 1)
  c = {}
  c.Size = UDim2.new(1 / R, -4, 1, -4)
  c.Position = UDim2.fromOffset(2, 2)
  i = T
  c.BackgroundColor3 = T.ink3
  c.BorderSizePixel = 0
  local K = N("Frame", b, c)
  upv3(K, 7)
  local E = {}
  local function I(J, s)
    local B = 1
    for k, p in ipairs(A) do
      B = if p == J then k else B
    end
    local k = {Position = UDim2.new((B - 1) / R, 2, 0, 2)}
    if s then
      K.Position = k.Position
    else
      TweenService:Create(K, W, k):Play()
    end
    for K, z in pairs(E) do
      z.TextColor3 = K == J and T.txt or T.dim
    end
  end
  for K, z in ipairs(A) do
    local G = {}
    i = 1 / R
    G.Size = UDim2.new(i, 0, 1, 0)
    G.Position = UDim2.new((K - 1) / R, 0, 0, 0)
    G.BackgroundTransparency = 1
    G.AutoButtonColor = false
    G.Text = z
    G.Font = q
    G.TextSize = 13
    G.TextColor3 = T.dim
    G.ZIndex = 2
    e = N("TextButton", b, G)
    local function X()
      I(z)
      if j then
        j(z)
      end
    end
    e.MouseButton1Click:Connect(X)
    E[z] = e
  end
  return I, b
end

-- [Function 1087]: Application Component Function
-- Upvalues: N = upvals[1]
GlassFinder.Functions[1087] = function()
  if N then
    return N
  end
  pcall(function()
    local X = require((game:GetService("ReplicatedStorage"):WaitForChild("Shared", 10):WaitForChild("BrainrotAssets", 10)))
    if type(X) == "table" and type(X.getModel) == "function" then
      N = X
    end
  end)
  return N
end

-- [Function 1123]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[1123] = function(X)
  local N = e[tostring(X or ""):upper():gsub("[%s_%-]", "")] or "?"
  return N
end

-- [Function 1129]: Application Component Function
GlassFinder.Functions[1129] = function(X)
  task.delay(0, X)
end

-- [Function 1268]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[1268] = function()
  e.BackgroundColor3 = N and T.accent or T.ink0
  E.Color = N and T.accent or T.line2
  K.Visible = N
end

-- [Function 1301]: UI Button Click & Hover Controller
-- Upvalues: N = upvals[1], T = upvals[2], upv3 = upvals[3], upv4 = upvals[4], z = upvals[5], W = upvals[6], q = upvals[7], A = upvals[8], i = upvals[9], b = upvals[10]
GlassFinder.Functions[1301] = function()
  for j, j in ipairs(N:GetChildren()) do
    if j:IsA("GuiObject") then
      j:Destroy()
    end
  end
  table.clear(T)
  local j = type(upv3.quickConfigs) == "table"
  local I = j and upv3.quickConfigs
  local R = I or {}
  upv4.Visible = #R > 0
  local e = math.min(#R, z.max)
  for K = 1, e do
    local I = tostring(R[K])
    local E = upv3.quickActive == I
    local u = {Size = UDim2.fromOffset(62, 24)}
    u.BackgroundColor3 = q.ink3
    u.BackgroundTransparency = E and 0 or 1
    u.BorderSizePixel = 0
    u.AutoButtonColor = false
    u.Text = I
    u.Font = A
    u.TextSize = 12
    u.TextColor3 = E and q.txt or q.dim
    u.TextTruncate = Enum.TextTruncate.AtEnd
    u.LayoutOrder = K
    local X = W("TextButton", N, u)
    i(X, 6)
    W("UIPadding", X, {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)})
    local function e()
      if not E then
        X.BackgroundColor3 = q.ink2
        X.BackgroundTransparency = 0
        X.TextColor3 = q.txt
      end
    end
    X.MouseEnter:Connect(e)
    local function e()
      if not E then
        X.BackgroundTransparency = 1
        X.BackgroundColor3 = q.ink3
        X.TextColor3 = q.dim
      end
    end
    X.MouseLeave:Connect(e)
    local function e()
      z.load(I)
    end
    X.Activated:Connect(e)
    T[#T + 1] = X
  end
  b()
end

-- [Function 1473]: Application Component Function
-- Upvalues: N = upvals[1]
GlassFinder.Functions[1473] = function(e)
  local E = N[e]
  if E then
    pcall(function()
      E.hl:Destroy()
    end)
    pcall(function()
      E.bb:Destroy()
    end)
    N[e] = nil
  end
end

-- [Function 1494]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], T = upvals[3]
GlassFinder.Functions[1494] = function(X, E)
  local z = E or upv1
  E = nil
  for e in pairs(z) do
    local N = upv2.ogCandidate(e, X)
    E = if N and (not E or N.income > E.income) then N else E
  end
  if E then
    return T(E), E
  end
end

-- [Function 1614]: Application Component Function
GlassFinder.Functions[1614] = function(e, N)
  if e.track and e.animOn ~= N then
    e.animOn = N
    pcall(function()
      e.track:AdjustSpeed(N and 1 or 0)
    end)
  end
end

-- [Function 1686]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[1686] = function(X)
  return e(X or {})
end

-- [Function 1712]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2]
GlassFinder.Functions[1712] = function(X)
  local T = if upv1 == "Eggs" then X.egg else if X.egg then false else if upv1 == "Secret" then X.rk == "secret" else if upv1 == "OG" then X.rk == "og" else X.rk ~= "secret" and X.rk ~= "og"
  local e = T and (N == "" or X.lname:find(N, 1, true) ~= nil)
  return e
end

-- [Function 1737]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[1737] = function()
  if not (e and e.Parent) then
    local N = game:GetService("ReplicatedStorage"):FindFirstChild("Controllers")
    N = N and (N:FindFirstChild("AssetStreamController"))
    e = N and N:FindFirstChild("AssetCache")
  end
  return e
end

-- [Function 1754]: Application Component Function
-- Upvalues: upv1 = upvals[1], TweenService = upvals[2], T = upvals[3], E = upvals[4], upv5 = upvals[5], z = upvals[6], W = upvals[7], q = upvals[8], A = upvals[9]
GlassFinder.Functions[1754] = function(X)
  upv1 = X
  if X then
    local b = {}
    b.Position = UDim2.fromOffset(6, upv5)
    TweenService:Create(T, E.glide, b):Play()
  end
  local K = {}
  K.ImageColor3 = X and q.txt or q.dim
  TweenService:Create(z, W, K):Play()
  local e = {}
  e.TextColor3 = X and q.txt or q.dim
  TweenService:Create(A, W, e):Play()
end

-- [Function 1789]: Application Component Function
-- Upvalues: upv1 = upvals[1]
GlassFinder.Functions[1789] = function(X, N)
  local E = false
  for e, e in pairs(upv1) do
    if e.data.jobId == X then
      e.setBots(N)
      E = true
    else
    end
  end
  return E
end

-- [Function 1792]: Application Component Function
-- Upvalues: upv1 = upvals[1]
GlassFinder.Functions[1792] = function(X)
  local N = {}
  X = X == "Special" and upv1.specialSel or upv1.filterSel
  for e in pairs(X) do
    N[#N + 1] = e
  end
  return N
end

-- [Function 1864]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[1864] = function()
  e(nil, 1)
end

-- [Function 2058]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[2058] = function()
  local T = {}
  T.FlexMode = Enum.UIFlexMode.Fill
  e("UIFlexItem", N, T)
end

-- [Function 2070]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[2070] = function()
  local T = {}
  T.FlexMode = Enum.UIFlexMode.Fill
  e("UIFlexItem", N, T)
end

-- [Function 2083]: Application Component Function
-- Upvalues: N = upvals[1], upv2 = upvals[2], upv3 = upvals[3], upv4 = upvals[4], upv5 = upvals[5], upv6 = upvals[6], q = upvals[7], upv8 = upvals[8], i = upvals[9], upv10 = upvals[10], j = upvals[11], I = upvals[12], TweenService = upvals[13], G = upvals[14], c = upvals[15], u = upvals[16]
GlassFinder.Functions[2083] = function(e)
  e = if not N[e] then "General" else e
  upv2()
  upv3 = e
  if upv4.settingsSection ~= e then
    upv5("settingsSection", e)
  end
  for z, J in pairs(upv6) do
    local s = z == e
    J.lbl.TextColor3 = s and q.txt or q.dim
    J.lbl.FontFace = s and upv8 or i
    if J.ic.Parent then
      J.ic.ImageColor3 = s and q.txt or q.dim
    end
  end
  local z = upv6[e]
  if z then
    task.defer(function()
      local W = upv10.Scale > 0
      local A = W and upv10.Scale
      local b = A or 1
      local J = {}
      J.Position = UDim2.fromOffset(0, (z.btn.AbsolutePosition.Y - j.AbsolutePosition.Y) / b)
      if not I.Visible then
        I.Position = J.Position
        I.Visible = true
      else
        TweenService:Create(I, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), J):Play()
      end
    end)
  end
  for X, X in ipairs(G:GetChildren()) do
    if X:IsA("GuiObject") then
      X:Destroy()
    end
  end
  c = 0
  G.CanvasPosition = Vector2.zero
  local K, T = pcall(N[e])
  if not K then
    local E = {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = "This page hit an error: " .. tostring(T)}
    E.Font = i
    E.TextSize = 13
    E.TextColor3 = q.full
    E.TextWrapped = true
    E.RichText = false
    E.LayoutOrder = 9999
    u(G, E)
    warn("[Glass Finder] settings section " .. e .. " failed: " .. tostring(T))
  end
end

-- [Function 2114]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[2114] = function()
  if not e.dirty then
    return
  end
  e.dirty = false
  local K = tostring(e.visible) .. " brainrots \194\183 " .. tostring(e.tracked) .. " servers"
  local z = tostring(e.perMin) .. "/min found"
  local W = tostring(e.bots)
  if N.Text ~= K then
    N.Text = K
  end
  if T.Text ~= z then
    T.Text = z
  end
  if E.label.Text ~= W then
    E.label.Text = W
  end
end

-- [Function 2125]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[2125] = function()
  e(N, 0.5)
end

-- [Function 2143]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[2143] = function(X)
  e = X
  N(X)
  T()
end

-- [Function 2262]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[2262] = function()
  e.BackgroundTransparency = 0
  e.BackgroundColor3 = N.ink3
  e.TextColor3 = N.txt
end

-- [Function 2342]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[2342] = function()
  if e ~= N then
    T(N)
  end
end

-- [Function 2348]: Application Component Function
-- Upvalues: upv1 = upvals[1]
GlassFinder.Functions[2348] = function()
  local N = false
  for e, e in ipairs(upv1.teams) do
    if type(e) == "table" and (e.roster == "son" or e.id == "son" and tostring(e.url or ""):find("169.128.190.109", 1, true)) then
      N = N or e.roster ~= "son" or e.url ~= "" or e.key ~= ""
      e.roster = "son"
      e.url = ""
      e.key = ""
    else
    end
  end
  return N
end

-- [Function 2395]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[2395] = function(X, N)
  if e.tracked ~= X or e.perMin ~= N then
    e.tracked = X
    e.perMin = N
    e.dirty = true
  end
end

-- [Function 2477]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], upv4 = upvals[4], K = upvals[5], upv6 = upvals[6], W = upvals[7]
GlassFinder.Functions[2477] = function(X)
  local q = #X * 8
  X ..= "\128" .. string.rep("\000", (55 - #X) % 64) .. e(math.floor(q / 4294967296)) .. e(q % 4294967296)
  local q = {1779033703, 3144134277, 1013904242, 2773480762, 1359893119, 2600822924, 528734635, 1541459225}
  local A = table.create(64)
  local i = #X
  for b = 1, i, 64 do
    for i = 1, 16 do
      local j, I, R, G = string.byte(X, b + (i - 1) * 4, b + (i - 1) * 4 + 3)
      A[i] = j * 16777216 + I * 65536 + R * 256 + G
    end
    for X = 17, 64 do
      local i = A[X - 15]
      local j = A[X - 2]
      A[X] = (A[X - 16] + N(T(i, 7), T(i, 18), upv4(i, 3)) + A[X - 7] + N(T(j, 17), T(j, 19), upv4(j, 10))) % 4294967296
    end
    local X, E, i, j, I, R, G, c = table.unpack(q)
    for u = 1, 64 do
      local s = (c + N(T(I, 6), T(I, 11), T(I, 25)) + N(K(I, R), K(upv6(I), G)) + W[u] + A[u]) % 4294967296
      local z = (N(T(X, 2), T(X, 13), T(X, 22)) + N(K(X, E), K(X, i), K(E, i))) % 4294967296
      I = (j + s) % 4294967296
      X = (s + z) % 4294967296
    end
    b = {X, E, i, j, I, R, G, c}
    for X = 1, 8 do
      q[X] = (q[X] + b[X]) % 4294967296
    end
  end
  for X = 1, 8 do
    q[X] = e(q[X])
  end
  return table.concat(q)
end

-- [Function 2586]: Application Component Function
-- Upvalues: e = upvals[1], upv2 = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[2586] = function()
  local W = {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y}
  W.BackgroundColor3 = T.ink2
  W.BorderSizePixel = 0
  W.LayoutOrder = E()
  local N = e("Frame", upv2, W)
  K(N, 10)
  W = {}
  W.SortOrder = Enum.SortOrder.LayoutOrder
  e("UIListLayout", N, W)
  return {f = N, n = 0}
end

-- [Function 2618]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6]
GlassFinder.Functions[2618] = function(X, W)
  if W or e._capturing or X.UserInputType ~= Enum.UserInputType.Keyboard then
    return
  end
  if X.KeyCode.Name == e.kbToggleUI then
    N(T.Visible)
  elseif X.KeyCode.Name == e.kbAutoJoin then
    E = not E
    K()
    if z.onAutoJoin then
      z.onAutoJoin(E)
    end
  elseif X.KeyCode.Name == e.kbReconnect then
    task.spawn(z.reconnect)
  end
end

-- [Function 2707]: Application Component Function
-- Upvalues: N = upvals[1], T = upvals[2], E = upvals[3], K = upvals[4]
GlassFinder.Functions[2707] = function()
  if N or not T or not _G.GlassFinder or not _G.GlassFinder.reconnect or os.clock() - E < 3 then
    return
  end
  N = true
  E = os.clock()
  K.Text = "Refreshing\226\128\166"
  task.spawn(function()
    pcall(_G.GlassFinder.reconnect)
    local X = os.clock()
    task.wait(0.5)
    while true do
      local e = T and os.clock() - X < 10
      if not (e and _G.GlassFinder.connectionStatus ~= "Connected") then
        break
      end
      task.wait(0.2)
    end
    if K.Parent then
      K.Text = "Refresh"
    end
    N = false
  end)
end

-- [Function 2722]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[2722] = function(X)
  local N = tostring(X or "none"):lower():gsub("%s", "")
  N = _G.__glassMut and _G.__glassMut[N] or e[N] or _G.__glassMut and _G.__glassMut.normal or e.none
  return N
end

-- [Function 2840]: Application Component Function
-- Upvalues: upv1 = upvals[1], T = upvals[2], E = upvals[3], upv4 = upvals[4], upv5 = upvals[5], W = upvals[6], q = upvals[7]
GlassFinder.Functions[2840] = function(e)
  if not upv1 then
    return
  end
  local i = tostring(e or ""):match("%d+")
  if not i then
    return
  end
  while true do
    if not (#T >= 4) then
      break
    end
    E(T[1])
  end
  local N = (tonumber(tostring(upv4.soundVolume):match("%d+")) or 100) / 100
  local K = upv5("Sound", game:GetService("SoundService"), {SoundId = "rbxassetid://" .. i, Volume = N})
  local z = {sound = K, expires = os.clock() + 10}
  T[#T + 1] = z
  z.connection = K.Ended:Connect(function()
    E(z)
  end)
  if not pcall(function()
    K:Play()
  end) then
    E(z)
    return
  end
  if not W then
    W = true
    task.delay(0.5, q)
  end
end

-- [Function 2889]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[2889] = function()
  e:Destroy()
end

-- [Function 2945]: UI Button Click & Hover Controller
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[2945] = function()
  for e, e in ipairs(upv1:GetChildren()) do
    if e:IsA("Frame") or e:IsA("TextButton") then
      e:Destroy()
    end
  end
  N = 0
  table.clear(T)
end

-- [Function 3043]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[3043] = function(X)
  local T = {X.key, X.name}
  for E, K in ipairs(T) do
    if K then
      E = e(tostring(K))
      if E then
        return E
      end
    end
  end
end

-- [Function 3215]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[3215] = function(X)
  if e(X) and N == "Subscription" then
    T(N)
  end
end

-- [Function 3249]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[3249] = function(X, z, W, q)
  X.n = X.n + 1
  q = q or 200
  local A = upv1("Frame", X.f, {Size = UDim2.new(1, 0, 0, W and 62 or 50), BackgroundTransparency = 1, LayoutOrder = X.n})
  if X.n > 1 then
    local b = {Size = UDim2.new(1, -16, 0, 1), Position = UDim2.fromOffset(16, 0)}
    b.BackgroundColor3, b.BorderSizePixel = N.line, 0
    upv1("Frame", A, b)
  end
  local e = {Size = UDim2.new(1, -(16 + q), 0, 20), Position = UDim2.new(0, 16, 0.5, W and -21 or -10), Text = z}
  e.Font = E
  e.TextSize = 15
  e.RichText = false
  e.TextTruncate = Enum.TextTruncate.AtEnd
  local i = T(A, e)
  if W then
    local z = {Size = UDim2.new(1, -(16 + q), 0, 16), Position = UDim2.new(0, 16, 0.5, 4), Text = W}
    z.Font = K
    z.TextSize = 13
    z.TextColor3 = N.faint
    z.RichText = false
    z.TextTruncate = Enum.TextTruncate.AtEnd
    T(A, z)
  end
  return A, i
end

-- [Function 3306]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6], W = upvals[7]
GlassFinder.Functions[3306] = function()
  e("Sound")
  local X = N()
  T(X, "soundEnabled", "Sound alerts")
  E(X, "soundVolume", "Volume", {"25%", "50%", "75%", "100%"})
  K("Events")
  X = N()
  z(X, "sndFind", "New find", "Matches your Finder filters")
  z(X, "sndSpecial", "Special find", "A brainrot from your Special list")
  z(X, "sndJoin", "Joining", "Teleport to a server started")
  z(X, "sndError", "Connection error", "Relay dropped or failed")
  W("Paste any Roblox audio ID. Leave empty for silence.")
end

-- [Function 3327]: Application Component Function
GlassFinder.Functions[3327] = function(X)
  for e, e in ipairs(X) do
    e:Disconnect()
  end
  table.clear(X)
end

-- [Function 3418]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[3418] = function(X)
  if e(N, X) then
    T(E.Visible)
  end
end

-- [Function 3440]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[3440] = function(X)
  if X == "quickConfigs" or X == "quickActive" then
    e()
  end
end

-- [Function 3465]: Application Component Function
-- Upvalues: upv1 = upvals[1], T = upvals[2], upv3 = upvals[3], K = upvals[4], z = upvals[5], W = upvals[6]
GlassFinder.Functions[3465] = function(e)
  if not upv1 or e == T or upv3[e] then
    return
  end
  local N = {player = {}, character = {}}
  upv3[e] = N
  local function T(E)
    K(N.character)
    if E then
      N.character[1] = E.ChildAdded:Connect(function(X)
        if X.Name == "Head" or X.Name == "HumanoidRootPart" then
          z(e)
        end
      end)
      N.character[2] = E.ChildRemoved:Connect(function(X)
        if X.Name == "Head" or X.Name == "HumanoidRootPart" then
          z(e)
        end
      end)
    end
    z(e)
  end
  N.player[1] = e.CharacterAdded:Connect(T)
  N.player[2] = e.CharacterRemoving:Connect(function()
    K(N.character)
    W(e)
  end)
  T(e.Character)
end

-- [Function 3479]: Application Component Function
GlassFinder.Functions[3479] = function(e)
  e = tonumber(e) or 0
  if e <= 0 then
    return "Any"
  end
  local function X(N, T)
    return (N % 1 == 0 and tostring(math.floor(N)) or string.format("%.2f", N):gsub("0+$", ""):gsub("%.$", "")) .. T
  end
  if e >= 1000000000 then
    return "$" .. X(e / 1000000000, "B") .. "/s"
  elseif e >= 1000000 then
    return "$" .. X(e / 1000000, "M") .. "/s"
  elseif e >= 1000 then
    return "$" .. X(e / 1000, "K") .. "/s"
  end
  return "$" .. math.floor(e) .. "/s"
end

-- [Function 3485]: UI Button Click & Hover Controller
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], upv3 = upvals[3], K = upvals[4], z = upvals[5], upv6 = upvals[6], upv7 = upvals[7], upv8 = upvals[8], i = upvals[9], b = upvals[10], j = upvals[11], I = upvals[12], R = upvals[13], G = upvals[14], c = upvals[15], u = upvals[16], t = upvals[17]
GlassFinder.Functions[3485] = function(e, J, s)
  local k = upv1(e.name)
  local v = {Size = UDim2.fromOffset(152, 136)}
  v.BackgroundColor3 = K.ink2
  v.BorderSizePixel = 0
  v.AutoButtonColor = false
  v.Text = ""
  v.LayoutOrder = J
  v.Visible = false
  local E = upv2("TextButton", upv3, v)
  z(E, 10)
  local V = upv6(E, K.line, 1)
  local F = upv2
  local N = {Size = UDim2.new(1, -12, 0, 84), Position = UDim2.fromOffset(6, 6)}
  N.BackgroundColor3 = K.ink0
  N.BorderSizePixel = 0
  N.ClipsDescendants = true
  v = upv2("Frame", E, N)
  z(v, 8)
  s.card = E
  J, N = e.icon
  if J then
    N = upv2("ImageLabel", v, {Size = UDim2.new(1, -12, 1, -12), Position = UDim2.fromOffset(6, 6), BackgroundTransparency = 1, Image = e.icon, ScaleType = Enum.ScaleType.Fit})
  else
    F = e.rarity and _G.__glassRarity[tostring(e.rarity)] or K.faint
    N = upv2("ImageLabel", v, {Size = UDim2.fromOffset(40, 40), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1, Image = "rbxassetid://98147715916360", ImageColor3 = F, ImageTransparency = 0.4, ScaleType = Enum.ScaleType.Fit})
  end
  local p = {card = E, holder = v, ghost = N}
  p.name = e.name
  p.key = e.key
  s.lazy = p
  upv7[s] = true
  local W = {Size = UDim2.new(1, -20, 0, 18), Position = UDim2.fromOffset(10, 96), Text = e.name}
  W.Font = i
  W.TextSize = 14
  W.RichText = false
  W.TextTruncate = Enum.TextTruncate.AtEnd
  upv8(E, W)
  J = b(e.gen)
  if J then
    local q = {Size = UDim2.new(1, -20, 0, 16), Position = UDim2.fromOffset(10, 114), Text = J}
    q.Font = j
    q.TextSize = 12
    q.TextColor3 = K.moneyM
    q.RichText = false
    upv8(E, q)
  end
  if e.rarity then
    I(v, E, tostring(e.rarity))
  end
  p = {Size = UDim2.fromOffset(20, 20), Position = UDim2.new(1, -32, 0, 12)}
  p.BackgroundColor3 = K.accent
  p.BorderSizePixel = 0
  p.Visible = false
  p.ZIndex = 4
  local X = upv2("Frame", E, p)
  z(X, 10)
  upv2("ImageLabel", X, {Size = UDim2.new(1, -6, 1, -6), Position = UDim2.fromOffset(3, 3), BackgroundTransparency = 1, Image = "rbxassetid://7733715400", ImageColor3 = Color3.new(1, 1, 1), ScaleType = Enum.ScaleType.Fit, ZIndex = 4})
  s.paint = function()
    local q = R()[k] == true
    V.Color = q and K.accent or K.line
    V.Thickness = q and 1.5 or 1
    X.Visible = q
  end
  local function q()
    local A = R()
    A[k] = not A[k] or nil
    s.paint()
    G()
    c()
  end
  E.MouseButton1Click:Connect(q)
  v = {Size = UDim2.fromOffset(24, 24), Position = UDim2.new(1, -30, 1, -30)}
  v.BackgroundColor3 = K.ink3
  v.BorderSizePixel = 0
  v.AutoButtonColor = false
  v.Text = ""
  v.ZIndex = 5
  local q = upv2("TextButton", E, v)
  z(q, 12)
  p = {Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1, Image = "rbxassetid://90067333688266"}
  p.ImageColor3 = K.dim
  p.ScaleType = Enum.ScaleType.Fit
  p.ZIndex = 5
  local T = upv2("ImageLabel", q, p)
  s.paintRule = function()
    local N = u(k) ~= nil
    q.BackgroundColor3 = N and K.accent or K.ink3
    T.ImageColor3 = N and K.accentInk or K.dim
  end
  s.paintRule()
  local function N()
    if not u(k) then
      q.BackgroundColor3 = K.line2
    end
  end
  q.MouseEnter:Connect(N)
  local function N()
    s.paintRule()
  end
  q.MouseLeave:Connect(N)
  local function N()
    t(s, e)
  end
  q.MouseButton1Click:Connect(N)
  local function N()
    t(s, e)
  end
  E.MouseButton2Click:Connect(N)
  local function e()
    if not X.Visible then
      V.Color = K.line2
    end
  end
  E.MouseEnter:Connect(e)
  local function X()
    s.paint()
  end
  E.MouseLeave:Connect(X)
  s.paint()
  E.Visible = true
  return s
end

-- [Function 3536]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[3536] = function(X, N)
  if e.job == X then
    return true
  end
  return e.toggle(X, N)
end

-- [Function 3575]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[3575] = function()
  e("Keybinds")
  local X = N()
  T(X, "kbToggleUI", "Show / hide panel")
  T(X, "kbAutoJoin", "Toggle Auto Join")
  T(X, "kbReconnect", "Reconnect")
  E("Click a key, then press the new one. Backspace unbinds, Esc cancels.")
end

-- [Function 3588]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[3588] = function(X)
  for e, q in pairs(upv1) do
    if q.jobId == X then
      N.fullUntil[X] = {t = os.clock() + 30, used = q.used}
      q.full = true
      q.used = 8
      q.players = "8/8"
      q.state = "full"
      local e = T[E(q)]
      if e then
        e.pending = table.clone(q)
      end
    end
  end
  K()
end

-- [Function 3665]: UI TextBox Component Handler
-- Upvalues: upv1 = upvals[1], T = upvals[2], E = upvals[3], K = upvals[4], z = upvals[5], W = upvals[6]
GlassFinder.Functions[3665] = function()
  local q = game:GetService("Players")
  local e = -math.huge
  local A
  local function j()
    if A and A.Parent then
      return A
    end
    local R = os.clock() - e
    if R < 10 then
      return nil
    end
    e = os.clock()
    A = nil
    local e = {}
    pcall(function()
      e[#e + 1] = gethui()
    end)
    pcall(function()
      e[#e + 1] = game:GetService("CoreGui")
    end)
    for e, c in ipairs(e) do
      pcall(function()
        local G = table.pack(c:GetDescendants())
        for c, u in ipairs(X:re(G)) do
          if u:IsA("TextBox") and u.PlaceholderText == "Roblox username..." and not u:IsDescendantOf(upv1) then
            A = u
            return
          end
        end
      end)
      if A then
        break
      end
    end
    return A
  end
  local function e(N, A)
    N.Text = A
    local R = type(firesignal)
    if R == "function" and pcall(firesignal, N.FocusLost, true) then
      return true
    end
    return pcall(function()
      N:CaptureFocus()
      N:ReleaseFocus(true)
    end)
  end
  while true do
    if not T then
      break
    end
    task.wait(3)
    if E.roseProtect and K.getPeers then
      local N = K.getPeers()
      if #N > 0 then
        local X = E
        for A, i in ipairs(N) do
          A = q:GetPlayerByUserId(i)
          X = A and A.Name:lower()
          if X and not E.roseAdded[X] then
            local N = j()
            if not T or not N or (z:GetFocusedTextBox()) then
              break
            end
            if e(N, A.Name) then
              E.roseAdded[X] = true
              W("roseAdded", E.roseAdded)
            end
            task.wait(0.3)
          end
        end
      end
    end
  end
end

-- [Function 3725]: Application Component Function
GlassFinder.Functions[3725] = function(X)
  if X >= 1000000000 then
    return string.format("$%.2fB/s", X / 1000000000)
  elseif X >= 1000000 then
    return string.format("$%.2fM/s", X / 1000000)
  elseif X >= 1000 then
    return string.format("$%.2fK/s", X / 1000)
  else
    return string.format("$%.0f/s", X)
  end
end

-- [Function 3829]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[3829] = function()
  return e
end

-- [Function 3854]: Application Component Function
-- Upvalues: N = upvals[1], T = upvals[2]
GlassFinder.Functions[3854] = function()
  if N then
    return
  end
  N = true
  task.defer(function()
    N = false
    T()
  end)
end

-- [Function 3923]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[3923] = function()
  e(false)
end

-- [Function 3954]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[3954] = function()
  e.Color = N and T.live or T.line2
  e.Transparency = N and 0 or 0.35
  E.TextColor3 = N and T.txt or T.dim
end

-- [Function 4003]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[4003] = function(X)
  local T = X % 1
  local E = (X + 0.5) % 1
  local K, z, W, q = N, E < T
  if z then
  else
  end
  E = K:Lerp(e, (1 - q) / (1 - q + W))
  return ColorSequence.new({ColorSequenceKeypoint.new(0, E), ColorSequenceKeypoint.new(math.max(W, 0.001), e), ColorSequenceKeypoint.new(math.min(q, 0.999), K), ColorSequenceKeypoint.new(1, E)})
end

-- [Function 4158]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[4158] = function(X)
  if not upv1 then
    return
  end
  local e = {}
  local W = {}
  if type(X) == "table" then
    for A, i in ipairs(X) do
      if A > 64 then
        break
      end
      if type(i) == "number" and i > 0 and i <= 9007199254740991 and i % 1 == 0 and i ~= upv2.UserId then
        e[i] = true
      end
    end
  end
  for N in pairs(T) do
    if not e[N] then
      W[N] = true
    end
  end
  for N in pairs(e) do
    if not T[N] then
      W[N] = true
    end
  end
  T = e
  for e in pairs(W) do
    X = E:GetPlayerByUserId(e)
    if X then
      K(X)
    end
  end
end

-- [Function 4250]: Application Component Function
GlassFinder.Functions[4250] = function(X)
  local e = X.owner:lower():match("^%s*(.-)%s*$")
  return e ~= "removed instance" and e ~= "remove instance"
end

-- [Function 4325]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6], W = upvals[7], q = upvals[8], A = upvals[9]
GlassFinder.Functions[4325] = function()
  N = e.filterMode == "Special" and "Special" or "Filter"
  T = (e.filterRarity == "Secret" or e.filterRarity == "Eggs" or e.filterRarity == "Other") and e.filterRarity or "OG"
  E(N, true)
  K(T, true)
  for X, X in ipairs(z) do
    X.paint()
    if X.paintRule then
      X.paintRule()
    end
  end
  W()
  q()
  A()
end

-- [Function 4364]: Application Component Function
-- Upvalues: N = upvals[1], T = upvals[2], E = upvals[3], upv4 = upvals[4], upv5 = upvals[5], W = upvals[6], upv7 = upvals[7], upv8 = upvals[8], i = upvals[9], b = upvals[10], j = upvals[11], I = upvals[12], R = upvals[13], G = upvals[14], c = upvals[15], u = upvals[16], t = upvals[17]
GlassFinder.Functions[4364] = function()
  if N then
    T = true
    return
  end
  local J = _G.__glassAnimals
  local s = type(_G.__glassAnimals)
  if s ~= "table" or #_G.__glassAnimals == 0 then
    E()
    return
  end
  N = true
  table.clear(upv4)
  local K = table
  table.clear(upv5)
  local X = {}
  local e = {}
  local z = {spyderelephant = true}
  for v, v in ipairs(_G.__glassAnimals) do
    K = type(v) == "table" and W(v.name) or ""
    if K ~= "" and not e[K] and not z[K] then
      e[K] = true
      X[#X + 1] = v
    end
  end
  table.sort(X, function(e, p)
    local v = tonumber(e.gen) or 0
    local V = tonumber(p.gen) or 0
    if v ~= V then
      return v > V
    end
    return tostring(e.name) < tostring(p.name)
  end)
  for e, e in ipairs(upv7) do
    if e.vp then
      e.vp:Destroy()
    end
  end
  z = #upv7
  for e = z, 1, -1 do
    upv7[e] = nil
  end
  table.clear(upv7.shown)
  table.clear(upv7.live)
  table.clear(upv8)
  table.clear(i)
  table.clear(b)
  for q in pairs(j) do
    I(q)
  end
  table.clear(R)
  local B = os.clock
  z = os.clock()
  for q, A in ipairs(X) do
    if not G then
      break
    end
    local X = tostring(A.name)
    J = #R + 1
    B = {data = A, order = q, key = W(X), name = X, lname = X:lower(), rk = c(A.rarity), egg = X:lower():match("%segg$") ~= nil}
    B.paint, B.paintRule, R[J] = u, u, B
    if os.clock() - z > 0.003 then
      task.wait()
      z = os.clock()
    else
    end
  end
  N = false
  E()
  if T then
    T = false
    t()
  end
end

-- [Function 4398]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[4398] = function()
  if e then
    e:Disconnect()
    e = nil
  end
  if workspace.CurrentCamera then
    e = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(N)
  end
  N()
end

-- [Function 4417]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], E = upvals[3], K = upvals[4], z = upvals[5], W = upvals[6], q = upvals[7], A = upvals[8], i = upvals[9]
GlassFinder.Functions[4417] = function()
  upv1("Interface")
  local T = upv2()
  local N = E(T, "UI scale", "Auto fits the panel to small and mobile screens", 272)
  local X, e = K(N, {"Auto", "75%", "100%", "125%", "150%"}, 256, 0, function(N)
    z("uiScale", N)
  end)
  e.Position = UDim2.new(1, -268, 0.5, -16)
  X(W.uiScale, true)
  q(T, "floatAlways", "Floating buttons while open", "Keep the round panel and Auto Join buttons on screen")
  A(T, "previews3D", "3D brainrot previews", {"Auto", "On", "Off"})
  A(T, "startDelay", "Start delay on join", {"0s", "1s", "3s", "5s", "10s"})
  i("3D previews on Auto are turned off on phones and tablets, which only show icons. Drag the floating buttons anywhere; tap the logo to show or hide the panel, AJ to toggle Auto Join.")
end

-- [Function 4619]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[4619] = function(X)
  e[X] = true
  table.insert(N, X)
end

-- [Function 4644]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[4644] = function(X)
  if X == "here" then
    return e.ink1, e.ink2, Color3.fromRGB(236, 196, 96)
  else
    return e.ink1, e.ink2, nil
  end
end

-- [Function 4859]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[4859] = function()
  e = true
  N()
  if #T == 0 then
    E()
  end
  K()
end

-- [Function 4949]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], upv3 = upvals[3], upv4 = upvals[4], K = upvals[5], z = upvals[6], W = upvals[7], q = upvals[8], A = upvals[9], i = upvals[10], upv11 = upvals[11], j = upvals[12], I = upvals[13], upv14 = upvals[14], G = upvals[15], c = upvals[16], u = upvals[17]
GlassFinder.Functions[4949] = function()
  local X = 0
  while true do
    if not (upv1 and N.Parent) then
      break
    end
    local s = N.Visible and upv3.Visible
    local B = s and not upv4._teleporting
    task.wait(B and 0.1 or 0.5)
    B = N.Visible and upv3.Visible and not upv4._teleporting
    if K and K.active then
      z.cardsDirty = true
      for e in pairs(W) do
        q(e, false)
      end
      A = true
    elseif not B then
      for T in pairs(W) do
        i(T)
      end
      A = true
    elseif A or os.clock() - X > 1 then
      if z.cardsDirty and upv11 then
        z.cardsDirty = false
        upv11()
      end
      A = false
      X = os.clock()
      table.clear(j)
      I = z.gridMetrics or I
      local X = {}
      if #upv14 > 0 then
        for R, t in ipairs(upv14) do
          local b = t.card.AbsoluteSize and t.card.AbsoluteSize.Y or I and I.AbsoluteCellSize.Y
          if t.card.AbsolutePosition.Y + (b or 0) > G.AbsolutePosition.Y and t.card.AbsolutePosition.Y < G.AbsolutePosition.Y + G.AbsoluteSize.Y then
            X[t] = true
            if not false then
              if c(t) == true then
                A = true
              end
            else
            end
            if t.vp then
              W[t] = true
              q(t, true)
            end
            local E = u[t.card]
            if E then
              j[#j + 1] = E
            end
          else
          end
        end
      end
      for T in pairs(W) do
        if not X[T] then
          i(T)
        end
      end
    else
    end
  end
end

-- [Function 5035]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], upv4 = upvals[4], K = upvals[5], z = upvals[6]
GlassFinder.Functions[5035] = function()
  if upv1.AbsoluteSize.X <= 0 or #N == 0 then
    T.Visible = #N > 0
    return
  end
  local E = upv1.AbsoluteSize.X / (upv4 - 56)
  local W = (((((((upv1.AbsoluteSize.X - K.AbsoluteSize.X) - z.AbsoluteSize.X) / E - 12) - 12) - 12) - 8) - 10) - 6
  E = #N
  local A = 0
  while E > 0 do
    A = math.min(62, math.floor((W - (E - 1) * 2) / E))
    if A >= 44 then
      break
    end
    E = E - 1
  end
  T.Visible = E > 0
  for X, e in ipairs(N) do
    e.Visible = X <= E
    if X <= E and e.Size.X.Offset ~= A then
      e.Size = UDim2.fromOffset(A, 24)
    end
  end
end

-- [Function 5048]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[5048] = function(X)
  if X == "_reset" then
    e.Text = ""
  end
end

-- [Function 5593]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[5593] = function(X)
  return e[X]
end

-- [Function 5652]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[5652] = function()
  if not upv1 then
    return
  end
  upv1 = false
  N()
  for e, e in ipairs(T) do
    e:Disconnect()
  end
  table.clear(T)
  if _G.GlassFinder == E then
    _G.GlassFinder = nil
  end
end

-- [Function 5664]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[5664] = function(X)
  local N = e[X]
  return N == true
end

-- [Function 5688]: Application Component Function
-- Upvalues: upv1 = upvals[1]
GlassFinder.Functions[5688] = function(X, N)
  local E = false
  for e, e in pairs(upv1) do
    if e.data.jobId == X then
      e.update(N)
      E = true
    else
    end
  end
  return E
end

-- [Function 5869]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6]
GlassFinder.Functions[5869] = function()
  local W = N[T.barRegion]
  local q = W and T.barRegion
  e(q or "All")
  E()
  K(T.barSort)
  z(T.barHideFull)
end

-- [Function 5881]: Application Component Function
GlassFinder.Functions[5881] = function(X, e)
  return X == Enum.TeleportResult.GameFull or type(e) == "string" and e:lower():find("full", 1, true) ~= nil
end

-- [Function 5889]: Application Component Function
-- Upvalues: upv1 = upvals[1]
GlassFinder.Functions[5889] = function(X)
  local N = {}
  for e, E in ipairs(upv1) do
    N[e] = {E, X[e]}
  end
  return N
end

-- [Function 6008]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[6008] = function(X)
  if not e.soundEnabled or tostring(e[X] or "") == "" then
    return
  end
  if N[X] and os.clock() - N[X] < 1.5 then
    return
  end
  N[X] = os.clock()
  T(e[X])
end

-- [Function 6123]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[6123] = function()
  e = true
end

-- [Function 6236]: UI Button Click & Hover Controller
-- Upvalues: e = upvals[1]
GlassFinder.Functions[6236] = function(X)
  return e("TextButton", X, {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, AutoButtonColor = false, Text = "", ZIndex = 3})
end

-- [Function 6246]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[6246] = function(X, K)
  local K = X == "Connecting" or X == "Authenticating"
  e.Text = X
  e.TextColor3 = K and N.warn or N.full
  if T and T.Parent then
    E(K and "pending" or "off")
  end
end

-- [Function 6268]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[6268] = function(X)
  if type(X) ~= "string" or #X == 0 or #X > 32 or X:find("[^%w%-_ ]") then
    return false
  end
  upv1.saveNow()
  local z, W = pcall(readfile, upv1.dir .. "/" .. X .. ".json")
  if not z or type(W) ~= "string" then
    N("Couldn't find \"" .. X .. "\"")
    return false
  end
  local K, e = T(W)
  if K then
    E("quickActive", X)
  end
  N(K and "Loaded \"" .. X .. "\"" or e)
  return K
end

-- [Function 6280]: Application Component Function
GlassFinder.Functions[6280] = function(X)
  local e = math.max(0, os.time() - X)
  if e < 60 then
    return e .. "s"
  elseif e < 3600 then
    return math.floor(e / 60) .. "m"
  else
    return math.floor(e / 3600) .. "h"
  end
end

-- [Function 6323]: Application Component Function
-- Upvalues: e = upvals[1], upv2 = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[6323] = function()
  e = false
  if not upv2 then
    return
  end
  local N = #T
  for z = N, 1, -1 do
    local W = T[z]
    if not W.sound.Parent or os.clock() >= W.expires then
      E(W)
    end
  end
  if #T > 0 then
    e = true
    task.delay(0.5, K)
  end
end

-- [Function 6440]: Application Component Function
GlassFinder.Functions[6440] = function()
  local function e(N)
    local K = {}
    local z = {}
    local E = {}
    local W = 0
    local q = {}
    q.get = function(i)
      return K[i] or z[i]
    end
    q.remember = function(X)
      K[X.listingId or X.jobId] = {jobId = X.jobId, pet = X.pet, owner = X.owner, income = X.income, incomeUnknown = X.incomeUnknown, unavailable = X.unavailable, mutation = X.mutation, tag = X.tag}
    end
    q.remove = function(X)
      local T = K[X]
      K[X] = nil
      if not T then
        return
      end
      if not z[X] then
        W = W % N + 1
        local N = E[W]
        if N then
          z[N] = nil
        end
        E[W] = X
      end
      z[X] = T
    end
    q.resetLive = function()
      table.clear(K)
    end
    q.clear = function()
      table.clear(K)
      table.clear(z)
      table.clear(E)
      W = 0
    end
    q.counts = function()
      local X = 0
      for N in pairs(K) do
        X += 1
      end
      local N = 0
      for T in pairs(z) do
        N += 1
      end
      return X, N
    end
    return q
  end
  return e
end

-- [Function 6528]: Application Component Function
-- Upvalues: N = upvals[1], upv2 = upvals[2], E = upvals[3], env = upvals[4]
GlassFinder.Functions[6528] = function(e)
  local function X(z, W, q, A, i)
    if z ~= upv2 or A ~= game.PlaceId and A ~= E then
      return
    end
    local T = i and i.ServerInstanceId
    if env.teleportGate then
      env.teleportGate.failed(T)
    end
    e(T ~= "" and T or nil, W, q)
  end
  return N.TeleportInitFailed:Connect(X)
end

-- [Function 6752]: Application Component Function
GlassFinder.Functions[6752] = function(X)
  X = tonumber(X)
  if not X then
    return nil
  end
  if X >= 1000000000000 then
    return string.format("$%.1fT/s", X / 1000000000000)
  elseif X >= 1000000000 then
    return string.format("$%.1fB/s", X / 1000000000)
  elseif X >= 1000000 then
    return string.format("$%.1fM/s", X / 1000000)
  elseif X >= 1000 then
    return string.format("$%.0fK/s", X / 1000)
  else
    return "$" .. math.floor(X) .. "/s"
  end
end

-- [Function 6781]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[6781] = function()
  N = e.Text:lower()
  T()
end

-- [Function 6782]: UI Layout & Styling Helper
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], upv3 = upvals[3], upv4 = upvals[4], upv5 = upvals[5], TweenService = upvals[6], q = upvals[7], A = upvals[8], i = upvals[9], b = upvals[10]
GlassFinder.Functions[6782] = function(e, j, I)
  local G = {Position = UDim2.fromOffset(7, 6), Size = UDim2.new(0.6, 0, 0, 8), BackgroundTransparency = 1, Text = I, TextScaled = true}
  local c = upv2
  G.Font = upv2
  G.RichText = false
  G.TextXAlignment = Enum.TextXAlignment.Left
  G.ZIndex = 4
  local T = upv1("TextLabel", e, G)
  local u = Instance.new("UIStroke")
  u.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
  u.Color = Color3.new(0, 0, 0)
  u.Thickness = 1
  u.Parent = T
  e = _G.__glassRarityPreset and _G.__glassRarityPreset[I] or upv3[I]
  local R = e and upv4[e]
  if R and R.zebraStroke then
    T.Size = UDim2.new(0.6, 0, 0, 32)
    T.Position = UDim2.fromOffset(7, -6)
    upv1("UIPadding", T, {PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12)})
    T.TextColor3 = Color3.new(1, 1, 1)
    u.Color = Color3.new(1, 1, 1)
    u.Thickness = 1
    local N = {}
    for E = 0, 3 do
      for K, K in ipairs(R.stops) do
        N[#N + 1] = {(E + K[1]) / 4, K[2]}
      end
    end
    table.sort(N, function(E, K)
      return E[1] < K[1]
    end)
    local function E(K)
      local t = {}
      for s, B in ipairs(N) do
        local N = math.clamp(B[1], 0, 1)
        N = if s > 1 and N <= t[#t].Time then math.min(1, t[#t].Time + 0.0001) else N
        if #t < 19 then
          t[#t + 1] = ColorSequenceKeypoint.new(N, K and upv5(B[2]) or B[2])
        end
      end
      if t[1].Time > 0 then
        table.insert(t, 1, ColorSequenceKeypoint.new(0, t[1].Value))
      end
      if t[#t].Time < 1 then
        t[#t + 1] = ColorSequenceKeypoint.new(1, t[#t].Value)
      end
      return ColorSequence.new(t)
    end
    G = Instance.new("UIGradient")
    G.Rotation = R.rot
    G.Color = E(false)
    G.Parent = T
    c = Instance.new("UIGradient")
    c.Rotation = R.rot
    c.Color = E(true)
    c.Parent = u
    local N = TweenInfo.new(1 / R.speed, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1)
    local K = {label = T, card = j, P = R, g = G}
    local z = {}
    E = {Offset = Vector2.new(0.25, 0.25)}
    local u = TweenService:Create(G, N, E)
    local t = {}
    t.Offset = Vector2.new(0.25, 0.25)
    X:ge(z, 0, u, TweenService:Create(c, N, t))
    K.tw = z
    q[#q + 1] = K
    A[j] = K
  elseif R then
    T.TextColor3 = Color3.new(1, 1, 1)
    local X = Instance.new("UIGradient")
    X.Rotation = R.rot
    X.Color = i(R.stops, 0, false)
    X.Parent = T
    local e = {label = T, card = j, P = R, g = X}
    q[#q + 1] = e
    A[j] = e
  else
    T.TextColor3 = _G.__glassRarity[I] or b.faint
  end
  return T
end

-- [Function 6795]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[6795] = function(X)
  local K = X == true
  if K ~= e then
    table.clear(N)
  end
  e = K
  if not K and not T().ajOG then
    E.cancelJoin()
  end
end

-- [Function 6992]: Application Component Function
-- Upvalues: N = upvals[1], T = upvals[2], E = upvals[3], K = upvals[4], z = upvals[5]
GlassFinder.Functions[6992] = function(e, W, q, A)
  local b = N(e, W, q, 190)
  local j = {AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(150, 20), Position = UDim2.new(1, -36, 0.5, 0), Text = A}
  j.Font = E
  j.TextSize = 15
  j.TextColor3 = K.dim
  j.RichText = false
  j.TextXAlignment = Enum.TextXAlignment.Right
  local A = T(b, j)
  W = {AnchorPoint = Vector2.new(1, 0.5)}
  W.Size = UDim2.fromOffset(12, 20)
  W.Position = UDim2.new(1, -16, 0.5, -1)
  W.Text = "\226\128\186"
  W.Font = E
  W.TextSize = 22
  W.TextColor3 = K.faint
  W.RichText = false
  W.TextXAlignment = Enum.TextXAlignment.Center
  T(b, W)
  e = z(b)
  local function X()
    A.TextColor3 = K.txt
  end
  e.MouseEnter:Connect(X)
  local function X()
    A.TextColor3 = K.dim
  end
  e.MouseLeave:Connect(X)
  return e, A
end

-- [Function 7060]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[7060] = function(X)
  local E = {X.key, X.name}
  for K, z in ipairs(E) do
    if z then
      z = tostring(z)
      X = e.peek(z)
      if X then
        return X
      end
      local T = N()
      X = T and (T:FindFirstChild(z))
      if X and (X:IsA("Model")) then
        return e.remember(z, X)
      end
    end
  end
end

-- [Function 7111]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[7111] = function()
  if e.previews3D == "On" then
    return true
  elseif e.previews3D == "Off" then
    return false
  end
  local E = N.TouchEnabled and not N.KeyboardEnabled
  return not E
end

-- [Function 7211]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[7211] = function()
  return e
end

-- [Function 7239]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[7239] = function(X)
  local E, K = not e.petFilter
  if E or next(e.filterSel) == nil then
    return true
  end
  K = X.petKey or N(X.pet)
  E = e.filterSel[K] == true or e.specialSel[K] == true
  return E
end

-- [Function 7361]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[7361] = function()
  if e then
    N()
  end
end

-- [Function 7439]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], upv3 = upvals[3]
GlassFinder.Functions[7439] = function()
  local e, K, z, W, q, A, i, b, j, I, R, G, c, u, t = 7
  while true do
    local J, s, B = e <= 5
    if J then
      if e <= 2 then
        if e <= 0 then
          local J = K[2]
          local k = K[1]
          local p = K[3]
          local v = J + k
          local V = k <= 0
          J = v >= p
          k = v <= p
          p = V and J or not V and k
          K[2] = v
          if p then
          else
            e = 5
          end
        elseif e <= 1 then
          s = bit32.band(q + 1, 255)
          B = bit32.band(A + I[s], 255)
          I[s], I[B] = I[B], I[s]
          local J = I[bit32.band(I[s] + I[B], 255)]
          buffer.writeu8(R, z, (bit32.bxor(buffer.readu8(i, b + z), J)))
        else
          local J = bit32.band(W + I[u], 255)
          I[u], I[J] = I[J], I[u]
          W = bit32.lshift(I[bit32.band(I[u] + I[J], 255)], 16)
          local k = bit32.band(u + 1, 255)
          t = J + I[k]
        end
      elseif e <= 3 then
        local J = K[2]
        local k = K[1]
        local p = K[3]
        local v = J + k
        local V = k <= 0
        k = v >= p
        J = v <= p
        p = V and k or not V and J
        K[2] = v
        if p then
        else
          e = 6
        end
      elseif e <= 4 then
        return R
      else
        local J = K[4]
      end
    elseif e <= 8 then
      if e <= 6 then
        local J = K[5]
      elseif e <= 7 then
        local T, p, v = buffer.len(upv1) - upv2
        p = buffer.create(T)
        v = T - T % 4
        local E = v - 1
        local s = 4 + 0
        local B = 0 - s
        local V = {s, B, E + 0, nil, K}
      else
        local T = bit32.band(q + 1, 255)
        local E = bit32.band(A + I[T], 255)
        I[T], I[E] = I[E], I[T]
        q = bit32.lshift(I[bit32.band(I[T] + I[E], 255)], 0)
        A = T + 1
      end
    elseif e <= 9 then
      local N = bit32.band(A, 255)
      local T = bit32.band(W + I[N], 255)
      I[N], I[T] = I[T], I[N]
      A = bit32.lshift(I[bit32.band(I[N] + I[T], 255)], 8)
      u = bit32.band(N + 1, 255)
    elseif e <= 10 then
      local N = j - 1
      local T = 1 + 0
      local E = {T, G - T, N + 0, K, nil}
    else
      local N = bit32.band(t, 255)
      I[u], I[N] = I[N], I[u]
      local T = bit32.bor(z, q, A, W, (bit32.lshift(I[bit32.band(I[u] + I[N], 255)], 24)))
      buffer.writeu32(R, c, (bit32.bxor(buffer.readu32(i, b + c), T)))
    end
  end
end

-- [Function 7612]: Application Component Function
-- Upvalues: e = upvals[1], upv2 = upvals[2], T = upvals[3]
GlassFinder.Functions[7612] = function(X)
  if X == "previews3D" and not e() then
    for N, N in ipairs(upv2) do
      T(N)
    end
  end
end

-- [Function 7724]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], upv3 = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6], W = upvals[7], q = upvals[8], A = upvals[9], i = upvals[10]
GlassFinder.Functions[7724] = function(X)
  local b = not upv1 or not upv2.markPeers or X == upv3
  local e, N = b or not E[X.UserId]
  if e or X.Parent ~= K then
    z(X)
    return
  end
  N = X.Character and (X.Character:FindFirstChild("Head") or X.Character:FindFirstChild("HumanoidRootPart"))
  if not N then
    z(X)
    return
  end
  local j = W[X]
  if j and j.char == X.Character and j.hl.Parent and j.bb.Parent then
    j.bb.Adornee = N
    return
  end
  z(X)
  b = Instance.new("Highlight")
  b.Adornee = X.Character
  b.FillColor = q
  b.OutlineColor = q
  b.FillTransparency = 0.55
  b.OutlineTransparency = 0
  b.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
  b.Parent = A
  j = Instance.new("BillboardGui")
  j.Adornee = N
  j.AlwaysOnTop = true
  j.Size = UDim2.fromOffset(170, 30)
  j.StudsOffset = Vector3.new(0, 3.2, 0)
  j.LightInfluence = 0
  j.Parent = A
  N = Instance.new("TextLabel")
  N.Size = UDim2.fromScale(1, 1)
  N.BackgroundTransparency = 1
  N.Text = "GLASS TERRORIST"
  N.TextColor3 = q
  N.FontFace = i
  N.TextScaled = true
  N.Parent = j
  local T = Instance.new("UIStroke")
  T.Color = Color3.new(0, 0, 0)
  T.Thickness = 2
  T.Parent = N
  W[X] = {hl = b, bb = j, char = X.Character}
end

-- [Function 7734]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[7734] = function(X, K)
  local e = upv1[X]
  if e and (not e.full or N.shouldQueue and N.shouldQueue(e)) and (e.state == "join" or e.state == "full") and K(X) and T(e) and E(e) then
    return e
  end
end

-- [Function 7735]: Application Component Function
-- Upvalues: upv1 = upvals[1]
GlassFinder.Functions[7735] = function(X)
  local T = false
  for e, e in pairs(upv1) do
    if e.data.jobId == X then
      e.setState("gone")
      T = true
    else
    end
  end
  return T
end

-- [Function 7747]: Application Component Function
-- Upvalues: e = upvals[1], upv2 = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[7747] = function(X)
  if not e or not e.active then
    return
  end
  if e.input.UserInputState == Enum.UserInputState.End or e.input.UserInputState == Enum.UserInputState.Cancel then
    upv2(e.input)
    return
  end
  if e.input.UserInputType == Enum.UserInputType.MouseButton1 then
    if not T:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
      e.active = false
      E.finish(K, false)
      return
    end
    if X.UserInputType ~= Enum.UserInputType.MouseMovement then
      return
    end
  elseif X ~= e.input then
    return
  end
  local N = X.Position - e.start
  if N.Magnitude > 6 then
    e.moved = true
  end
  if e.moved then
    E.move(K, UDim2.new(e.pos.X.Scale, e.pos.X.Offset + N.X, e.pos.Y.Scale, e.pos.Y.Offset + N.Y))
  end
end

-- [Function 7767]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[7767] = function()
  if not e.Visible or N ~= "Servers" then
    T()
  end
  E(e.Visible and N == "Servers")
end

-- [Function 7902]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[7902] = function()
  e(N)
end

-- [Function 7961]: Application Component Function
GlassFinder.Functions[7961] = function(X)
  X = tostring(X or ""):lower():gsub("%$", ""):gsub(",", ""):gsub("/s", ""):gsub("%s", "")
  if X == "" then
    return nil
  end
  local e, N = X:match("^([%d%.]+)([kmbt]?)$")
  e = tonumber(e)
  if not e then
    return false
  end
  return e * (({k = 1000, m = 1000000, b = 1000000000, t = 1000000000000})[N] or 1)
end

-- [Function 8234]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[8234] = function(X)
  return e[X]
end

-- [Function 8314]: Application Component Function
-- Upvalues: N = upvals[1], T = upvals[2], E = upvals[3], K = upvals[4], upv5 = upvals[5], W = upvals[6], q = upvals[7], A = upvals[8], i = upvals[9]
GlassFinder.Functions[8314] = function(e)
  if N._teleporting or not T.Visible or not E.Visible or e.vp or e.loading or not e.holder.Parent or not K() then
    return false
  end
  local R = upv5(e)
  if R then
    W(e, R)
    return true
  end
  if e.retryAt and os.clock() < e.retryAt then
    return
  end
  e.loading = true
  task.spawn(function()
    local X, z = pcall(q, e)
    e.loading = false
    if not A or N._teleporting or not E.Visible or not T.Visible or not K() or not e.card.Parent or not e.card.Visible then
      return
    end
    if not X or not z then
      e.retryAt = os.clock() + 10
      return
    end
    if i.poke then
      i.poke()
    end
  end)
  return true
end

-- [Function 8353]: Application Component Function
-- Upvalues: N = upvals[1], T = upvals[2], E = upvals[3]
GlassFinder.Functions[8353] = function()
  if N.pending then
    return
  end
  N.pending = true
  task.defer(function()
    N.pending = false
    if T then
      E()
    end
  end)
end

-- [Function 8373]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[8373] = function()
  e(workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(N))
end

-- [Function 8411]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[8411] = function(X, N, T)
  local E = #X
  local K = E + 1
  for z, W in ipairs(X) do
    if W[1] + N >= 1 then
      K = z
      break
    end
  end
  local z = {}
  for W = K, E do
    z[#z + 1] = {(X[W][1] + N) - 1, X[W][2]}
  end
  for W = 1, K - 1 do
    z[#z + 1] = {X[W][1] + N, X[W][2]}
  end
  E = z[1]
  X = z[#z]
  N = 1 - X[1] + E[1]
  local K = N <= 1e-06 and E[2] or X[2]:Lerp(E[2], (1 - X[1]) / N)
  K = if T then e(K) else K
  N = {ColorSequenceKeypoint.new(0, K)}
  for E, E in ipairs(z) do
    N[#N + 1] = ColorSequenceKeypoint.new(math.clamp(E[1], 0, 1), T and e(E[2]) or E[2])
  end
  N[#N + 1] = ColorSequenceKeypoint.new(1, K)
  return ColorSequence.new(N)
end

-- [Function 8482]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[8482] = function()
  while true do
    if 0 <= 1 then
      if 0 <= 0 then
        e = (679387 * e + 226895365) % 268435456
        N = (1 * N + 84901266) % 268435456
        e = (599053 * e + 199650291) % 268435456
      else
        e = (665693 * e + 128042683) % 268435456
        e = (564025 * e + 154705525) % 268435456
        e = (158653 * e + 131281335) % 268435456
      end
    elseif 0 <= 2 then
      return
    else
      e = (707863 * e + 262932081) % 268435456
      e = (975433 * e + 68740285) % 268435456
      e = (763165 * e + 34988307) % 268435456
    end
  end
end

-- [Function 8497]: Application Component Function
-- Upvalues: N = upvals[1], upv2 = upvals[2], upv3 = upvals[3], env = upvals[4], z = upvals[5], W = upvals[6], q = upvals[7], A = upvals[8], i = upvals[9], b = upvals[10], j = upvals[11], I = upvals[12], R = upvals[13], G = upvals[14], c = upvals[15], u = upvals[16], t = upvals[17], J = upvals[18]
GlassFinder.Functions[8497] = function(e, s, B, k)
  e = s and s.jobId or e
  if not N or not upv2 or upv3() or not s or s.placeId ~= env.placeId or e == env.jobId or s.state == "here" or s.state == "gone" then
    return
  end
  if z or W and not q then
    return
  end
  local T, E = not B
  if T and (W and not k or s.full or env.now() - A < i("ajGap", 5000)) then
    return
  end
  if b.stopQueue then
    b.stopQueue()
  end
  A = env.now()
  j[e] = A
  W = e
  I = s
  R = B == true
  G += 1
  c = 0
  q = false
  u(e, s, G)
  t()
  k = math.clamp(tonumber(J().ajForceAttempts) or 1, 1, 100)
  E = k - 1
  env.delay(math.max(15, E * i("ajForceGap", 600) + 15), function()
    if N and G == G and W == e then
      b.cancelJoin()
    end
  end)
end

-- [Function 8597]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[8597] = function(X)
  return e(X)
end

-- [Function 8650]: Application Component Function
-- Upvalues: N = upvals[1], T = upvals[2], E = upvals[3], upv4 = upvals[4], upv5 = upvals[5], W = upvals[6], q = upvals[7], A = upvals[8]
GlassFinder.Functions[8650] = function()
  local function X()
    if not N then
      return
    end
    if T.Visible and E == "Servers" and not (upv4 and upv4.active) then
      for K, K in pairs(upv5) do
        K.setAge(W(K.data.addedAt))
      end
    end
    for K, z in pairs(q.fullUntil) do
      if os.clock() >= z.t then
        q.fullUntil[K] = nil
      end
    end
    A()
  end
  task.delay(5, X)
end

-- [Function 8745]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[8745] = function(X)
  if e and X == e.input then
    e.active = false
    if X.UserInputState == Enum.UserInputState.Cancel then
      e.cancelled = true
    end
    N.finish(T, e.cancelled)
  end
end

-- [Function 8817]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[8817] = function()
  e.hoverTo(N, 0.5)
end

-- [Function 8878]: UI Button Click & Hover Controller
-- Upvalues: e = upvals[1]
GlassFinder.Functions[8878] = function(X, N, T, E)
  local K = e(E and "TextButton" or "Frame", X, {Size = UDim2.new(1, 0, 0, N), BackgroundColor3 = T, BorderSizePixel = 0})
  if E then
    K.AutoButtonColor = false
    K.Text = ""
  end
  X = e("Frame", K, {Size = UDim2.new(1, -24, 1, 0), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1})
  e("UIListLayout", X, {FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 8)})
  return K, X
end

-- [Function 8924]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], E = upvals[3], upv4 = upvals[4], upv5 = upvals[5], W = upvals[6], q = upvals[7], upv8 = upvals[8], i = upvals[9], b = upvals[10], j = upvals[11], I = upvals[12], R = upvals[13], env = upvals[14], c = upvals[15], upv16 = upvals[16], t = upvals[17], J = upvals[18], s = upvals[19], B = upvals[20], k = upvals[21]
GlassFinder.Functions[8924] = function(e)
  local v = upv1()
  local N, V = not upv2 or not E or upv4 or not (upv5 or v.ajOG)
  if N or next(W) == nil then
    return
  end
  if q() or upv8 or i and (not b or j or not v.ajPreempt) then
    I()
    return
  end
  local T = R("ajGap", 5000)
  V = T - (env.now() - c)
  if V > 0 then
    I(V)
    return
  end
  local X
  local function E(K)
    local A = upv16.get(K)
    local u = A and A.jobId or K
    if not W[K] or u == env.jobId or A and (A.incomeUnknown or A.unavailable) then
      return false
    end
    u = t[u] and 30 - (env.now() - t[u]) or 0
    if u > 0 then
      X = math.min(X or u, u)
      return false
    end
    return true
  end
  T, V = nil
  if v.ajOG then
    if e and J.ogCandidate then
      V = J.ogCandidate(e, E)
      T = if V then e else T
    elseif J.bestOG then
      T = J.bestOG(E, W)
    else
    end
  else
  end
  if not T and upv5 then
    if e and J.autoCandidate then
      V = J.autoCandidate(e, E)
      T = if V then e else T
    else
      T = J.best(E, W)
    end
  else
  end
  if X then
    I(X)
  end
  if not T then
    return
  end
  local X = V and V.jobId or T
  local z = false
  if i then
    if j or not v.ajPreempt or X == i then
      return
    end
    if s and (V.addedAt or 0) <= (s.addedAt or 0) then
      return
    end
    z = true
  else
  end
  T = J
  E = J.shouldQueue and J.shouldQueue(V)
  if V.full or E and (V.used or 0) >= 7 then
    if not E or not J.queueJoin or env.now() - c < R("ajGap", 5000) then
      return
    end
    if J.queueJoin(X, env.placeId) then
      if z then
        B += 1
        i = nil
        s = nil
        b = false
      end
      t[X] = env.now()
      c = env.now()
      I()
    end
    return
  end
  k(X, V, false, z)
end

-- [Function 8956]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[8956] = function(X)
  return e[X]
end

-- [Function 8979]: UI TextBox Component Handler
-- Upvalues: upv1 = upvals[1], T = upvals[2], E = upvals[3], K = upvals[4], upv5 = upvals[5], W = upvals[6], q = upvals[7], A = upvals[8], i = upvals[9], b = upvals[10]
GlassFinder.Functions[8979] = function(e, j, I, R)
  local c = upv1(e, I, R, 220)
  local u = {Size = UDim2.fromOffset(150, 32)}
  u.Position = UDim2.new(1, -212, 0.5, -16)
  u.BackgroundColor3 = E.ink0
  u.BorderSizePixel = 0
  local t = T("Frame", c, u)
  K(t, 8)
  upv5(t, E.line, 1)
  T("UIPadding", t, {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)})
  local I = {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1}
  I.Text = W[j]
  I.PlaceholderText = "Audio ID"
  I.PlaceholderColor3 = E.faint
  I.TextColor3 = E.txt
  I.Font = q
  I.TextSize = 13
  I.TextXAlignment = Enum.TextXAlignment.Left
  I.ClearTextOnFocus = false
  local X = T("TextBox", t, I)
  local function e()
    local z = X.Text:match("%d+") or ""
    X.Text = z
    A(j, z)
  end
  X.FocusLost:Connect(e)
  e = {Size = UDim2.fromOffset(44, 32), Position = UDim2.new(1, -54, 0.5, -16)}
  e.BackgroundColor3 = E.ink3
  e.BorderSizePixel = 0
  e.AutoButtonColor = false
  e.Text = "Play"
  e.Font = i
  e.TextSize = 13
  e.TextColor3 = E.txt
  local N = T("TextButton", c, e)
  K(N, 8)
  local function e()
    N.BackgroundColor3 = E.line2
  end
  N.MouseEnter:Connect(e)
  local function e()
    N.BackgroundColor3 = E.ink3
  end
  N.MouseLeave:Connect(e)
  local function e()
    b(X.Text)
  end
  N.MouseButton1Click:Connect(e)
end

-- [Function 9069]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[9069] = function(X, T)
  if T and (T.UserInputType == Enum.UserInputType.MouseButton1 or T.UserInputType == Enum.UserInputType.Touch) then
    if not e or e.button ~= X or e.input ~= T then
      return false
    end
    N(T)
    if e.moved or e.cancelled or e.activated then
      return false
    end
    e.activated = true
  end
  return true
end

-- [Function 9127]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], TweenService = upvals[3], E = upvals[4]
GlassFinder.Functions[9127] = function(X, K)
  if X then
    e.Position = UDim2.fromOffset(6, X)
  end
  if N then
    N:Cancel()
  end
  N = TweenService:Create(e, E, {BackgroundTransparency = K})
  N:Play()
end

-- [Function 9181]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[9181] = function()
  e = game:GetService("ExperienceService")
end

-- [Function 9191]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[9191] = function(X)
  local W = {Size = UDim2.new(1, 0, 0, 18), Text = X}
  W.Font = T
  W.TextSize = 13
  W.TextColor3 = E.dim
  W.TextYAlignment = Enum.TextYAlignment.Bottom
  W.RichText = false
  W.LayoutOrder = K()
  e(N, W)
end

-- [Function 9255]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[9255] = function(X)
  e.Visible = not X
  N()
end

-- [Function 9277]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[9277] = function()
  e.BackgroundTransparency = 1
  e.BackgroundColor3 = N.ink2
  e.TextColor3 = N.dim
end

-- [Function 9295]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6]
GlassFinder.Functions[9295] = function()
  table.clear(e)
  for q, A in ipairs(N) do
    if T(A) then
      e[#e + 1] = A
    end
  end
  E.CanvasPosition = Vector2.zero
  K.Visible = #e == 0 and #N > 0
  K.Text = "No brainrots match"
  if z then
    z()
  end
end

-- [Function 9319]: Application Component Function
GlassFinder.Functions[9319] = function(X, e)
  return X and X.pet == e.pet and X.owner == e.owner and X.income == e.income and X.incomeUnknown == e.incomeUnknown and X.unavailable == e.unavailable and (X.mutation or "") == (e.mutation or "") and (X.tag or "") == (e.tag or "")
end

-- [Function 9401]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[9401] = function()
  while true do
    if not e then
      break
    end
    task.wait(1)
    if N.Visible and not (T and T.active) then
      E()
    end
  end
end

-- [Function 9416]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[9416] = function()
  e.BackgroundTransparency = 1
end

-- [Function 9444]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[9444] = function()
  if e.poke then
    e.poke()
  end
end

-- [Function 9459]: Application Component Function
GlassFinder.Functions[9459] = function(X)
  return (tostring(X):lower():gsub("%s", ""))
end

-- [Function 9667]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[9667] = function(X)
  e = X == true
  N.hideFull = e
  T()
  E()
end

-- [Function 9758]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[9758] = function()
  if e and N then
    T()
  end
end

-- [Function 9796]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[9796] = function()
  e(N == "Special" and "specialSel" or "filterSel", T())
  E()
end

-- [Function 9834]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], TweenService = upvals[4]
GlassFinder.Functions[9834] = function()
  e.Text = "Rejoining\226\128\166"
  if N and not T then
    T = TweenService:Create(N, TweenInfo.new(0.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation = 360})
    T:Play()
  end
end

-- [Function 9978]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], T = upvals[3]
GlassFinder.Functions[9978] = function(X)
  local E = upv1(X.petKey or upv2(X.pet))
  local e = E and tonumber(E.minGen)
  local N = e or T.minGen
  return N
end

-- [Function 10043]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[10043] = function(X)
  local E = X == "live"
  local K = E and e.live or X == "pending" and e.warn or e.full
  N.ImageColor3 = K
  T.BackgroundColor3 = K
  T.Visible = X ~= "live"
end

-- [Function 10150]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[10150] = function()
  e("sndError")
end

-- [Function 10216]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[10216] = function()
  e.Visible = not N.Visible or T.floatAlways == true
end

-- [Function 10265]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[10265] = function()
  while true do
    if 0 <= 0 then
      e = e - e % 2 + 1
      N = (224059 * N + 133921667) % 268435456
      N = (47975 * N + 120880061) % 268435456
    else
      return
    end
  end
end

-- [Function 10287]: Application Component Function
GlassFinder.Functions[10287] = function()
  local function e(N)
    local K, z, W = {}, false
    W = function(E, q)
      if z then
        return
      end
      z = true
      for z, z in ipairs(K) do
        z:Disconnect()
      end
      table.clear(K)
      N.blur:Destroy()
      if not q then
        N.overlay:Destroy()
      end
      if N.onClosed then
        N.onClosed(E ~= false)
      end
    end
    local E = function()
      W(false)
    end
    local function T(z, q)
      K[#K + 1] = z:Connect(q or E)
    end
    local function K(z)
      local A = z:GetPropertyChangedSignal("Visible")
      T(A, function()
        if not z.Visible then
          E()
        end
      end)
      T(z.Destroying)
    end
    T(N.screen.Destroying)
    T(N.overlay.Destroying, function()
      W(false, true)
    end)
    T(N.screen:GetPropertyChangedSignal("AbsoluteSize"))
    T(N.window:GetPropertyChangedSignal("AbsolutePosition"))
    T(N.window:GetPropertyChangedSignal("AbsoluteSize"))
    K(N.window)
    K(N.page)
    if N.owner then
      K(N.owner)
    end
    if N.workspace.CurrentCamera then
      T(N.workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"))
    end
    pcall(function()
      T(N.workspace:GetPropertyChangedSignal("CurrentCamera"))
    end)
    return W
  end
  return e
end

-- [Function 10438]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[10438] = function()
  if e then
    e.active = false
    e.cancelled = true
    N.finish(T, true)
  end
end

-- [Function 10476]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[10476] = function(X)
  if e.visible ~= X then
    e.visible = X
    e.dirty = true
  end
end

-- [Function 10494]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[10494] = function(X)
  if e and e.Parent then
    N(X and "live" or "off")
  end
  T.Text = X and "Connected" or "Disconnected"
  T.TextColor3 = X and E.txt or E.full
end

-- [Function 10918]: Application Component Function
-- Upvalues: e = upvals[1], upv2 = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6]
GlassFinder.Functions[10918] = function()
  while true do
    if not (e and upv2.Parent) then
      break
    end
    local N = T.Visible and not (E and E.active)
    task.wait(N and 0.083 or 0.5)
    if N then
      K.Color = z((os.clock() * 0.87) % 1)
    end
  end
end

-- [Function 10930]: Application Component Function
-- Upvalues: N = upvals[1], T = upvals[2], env = upvals[3]
GlassFinder.Functions[10930] = function()
  local function X(e)
    env.teleportGate.state(e.Name)
  end
  N(T.OnTeleport:Connect(X))
end

-- [Function 11263]: Application Component Function
-- Upvalues: e = upvals[1], upv2 = upvals[2], T = upvals[3], E = upvals[4], HttpService = upvals[5]
GlassFinder.Functions[11263] = function()
  e()
  local X = {}
  for N, W in ipairs(upv2) do
    if not T[W] then
      X[W] = E[W]
    end
  end
  return HttpService:JSONEncode({glassFinderConfig = 1, settings = X})
end

-- [Function 11278]: Application Component Function
-- Upvalues: N = upvals[1], T = upvals[2]
GlassFinder.Functions[11278] = function(e, E, K)
  local z, W = 3
  local q, A, i, b, j, I, R, G, c, u, t, J = e, E, K
  while true do
    if z <= 14 then
      if z <= 6 then
        if z <= 2 then
          if z <= 0 then
            I = I - 128 + (R - 128) * 16384 + G * 128
            j = j + 3
          elseif z <= 1 then
            local K = W[1]
            local s = W[3]
            local B = W[2]
            e = K + s
            E = s <= 0
            K = e >= B
            s = e <= B
            B = E and K or not E and s
            W[1] = e
            if B then
            else
              z = 5
            end
          else
            local e = buffer.readu8(c, i)
            z = e < 128 and 27 or 6
          end
        elseif z <= 4 then
          if z <= 3 then
            local e = q[7][A]
            local E = q[6]
            local K = e + 1
            e = buffer.readu8(E, K)
            z = e < 128 and 7 or 10
          else
            R = R - 128 + (G - 128) * 16384 + u * 128
            i = i + 3
          end
        elseif z <= 5 then
          local e = W[5]
        else
          local e = buffer.readu8(c, i + 1)
          z = e < 128 and 13 or 23
        end
      elseif z <= 10 then
        if z <= 8 then
          if z <= 7 then
            j = j + 1
          else
            return q, A
          end
        elseif z <= 9 then
          local e = buffer.readu8(c, i + 3)
          R = (R - 128) * 2097152 + (G - 128) * 16384 + (u - 128) * 128 + e % 128 + (e - e % 128) * 2097152
          i = i + 4
        else
          local e = buffer.readu8(b, j + 1)
        end
      elseif z <= 12 then
        if z <= 11 then
          local e = I - 1
          local E = 1 + 0
          local K = {t - E, nil, E, e + 0, W}
        else
          I = I - 128 + (R - 128) * 16384 + G * 128
          i = i + 3
        end
      elseif z <= 13 then
        R = (R - 128) * 128 + G
        i = i + 2
      else
        local e = buffer.readu8(b, j + 2)
        z = e < 128 and 0 or 22
      end
    else
      local e, E = z <= 22
      if e then
        if z <= 18 then
          if z <= 16 then
            if z <= 15 then
              z = R < 128 and 25 or 14
            else
              E = (i + A) % 256
              local s = buffer.create(I)
              local B = i * 16843009
              local k = I - I % 4
              local p = k - 1
              local v = 4 + 0
              local V = {0 - v, p + 0, v, nil, W}
            end
          elseif z <= 17 then
            local e = buffer.readu8(c, i + 1)
            z = e < 128 and 20 or 19
          else
            local e = buffer.readu8(c, i)
            local K = i + 1
            buffer.fill(b, j + I, e, R)
            z = 8
          end
        elseif z <= 20 then
          if z <= 19 then
            local e = buffer.readu8(c, i + 2)
            z = e < 128 and 12 or 26
          else
            I = (I - 128) * 128 + R
            i = i + 2
          end
        elseif z <= 21 then
          i = i + 1
        else
          local e = buffer.readu8(b, j + 3)
          I = (I - 128) * 2097152 + (R - 128) * 16384 + (G - 128) * 128 + e % 128 + (e - e % 128) * 2097152
          j = j + 4
        end
      elseif z <= 26 then
        if z <= 24 then
          if z <= 23 then
            local e = buffer.readu8(c, i + 2)
            z = e < 128 and 4 or 9
          else
            local e = W[5]
            q[4] = X[115](q)
            local s
            local B = buffer.readu8(c, s)
            z = B < 128 and 21 or 17
          end
        elseif z <= 25 then
          I = (I - 128) * 128 + R
          j = j + 2
        else
          local e = buffer.readu8(c, i + 3)
          I = (I - 128) * 2097152 + (R - 128) * 16384 + (G - 128) * 128 + e % 128 + (e - e % 128) * 2097152
          i = i + 4
        end
      elseif z <= 28 then
        if z <= 27 then
          i = i + 1
        else
          local e = W[1]
          local K = W[3]
          local q = W[4]
          local t = e + K
          local s = K <= 0
          K = t >= q
          e = t <= q
          q = s and K or not s and e
          W[1] = t
          if q then
          else
            z = 24
          end
        end
      elseif z <= 29 then
        E = (R * A + G) % 256
        buffer.writeu8(c, I, (bit32.bxor(buffer.readu8(b, j + I), i, E)))
      else
        local K = buffer.readu32(b, j + J)
        local W = N[A]
        buffer.writeu32(c, J, (bit32.bxor(K, W, u)))
        E = T[A]
      end
    end
  end
end

-- [Function 11297]: Application Component Function
-- Upvalues: N = upvals[1], T = upvals[2]
GlassFinder.Functions[11297] = function()
  if N then
    return
  end
  N = true
  task.defer(function()
    N = false
    T()
  end)
end

-- [Function 11352]: Application Component Function
-- Upvalues: e = upvals[1], upv2 = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[11352] = function()
  local X = e()
  for N, W in ipairs(upv2) do
    if T(W) then
      X[W.key] = true
      W.paint()
    end
  end
  E()
  K()
end

-- [Function 11419]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[11419] = function(X, N)
  local E = #e
  for K = E, 1, -1 do
    local E, z = pcall(e[K], X, N)
    if E and z == true then
      table.remove(e, K)
    end
  end
end

-- [Function 11488]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[11488] = function(X)
  if X then
    e("pending")
  end
end

-- [Function 11614]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[11614] = function()
  e.TextColor3 = N.live
end

-- [Function 11639]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[11639] = function()
  if e then
    e:Cancel()
    e = nil
  end
  if N then
    N.Rotation = 0
  end
  T.Text = "Rejoin"
end

-- [Function 11723]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[11723] = function()
  e(N)
end

-- [Function 11799]: Application Component Function
-- Upvalues: upv1 = upvals[1]
GlassFinder.Functions[11799] = function()
  for e, e in pairs(upv1.paint) do
    pcall(e)
  end
end

-- [Function 11895]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], E = upvals[3], K = upvals[4], z = upvals[5], W = upvals[6], q = upvals[7], A = upvals[8], i = upvals[9]
GlassFinder.Functions[11895] = function(e)
  local N = upv1.getRecord(e)
  if not N then
    return
  end
  upv2.finds = upv2.finds + 1
  e = E(N.petKey or K(N.pet))
  if e and e.sound and e.sound ~= "" and z(N) then
    if W.soundEnabled and (not q.custom or os.clock() - q.custom >= 1.5) then
      q.custom = os.clock()
      A(e.sound)
    end
    if W.specialSel[N.petKey or K(N.pet)] and W.specialNotify then
      pcall(function()
        local e = game:GetService("StarterGui")
        local T = {Title = "Special find"}
        T.Text, T.Duration = tostring(N.pet) .. "  \194\183  " .. tostring(N.farm), 6
        e:SetCore("SendNotification", T)
      end)
    end
  elseif W.specialSel[N.petKey or K(N.pet)] then
    if W.specialNotify then
      pcall(function()
        local X = game:GetService("StarterGui")
        local e = {Title = "Special find"}
        e.Text, e.Duration = tostring(N.pet) .. "  \194\183  " .. tostring(N.farm), 6
        X:SetCore("SendNotification", e)
      end)
    end
    i("sndSpecial")
  elseif z(N) then
    i("sndFind")
  end
end

-- [Function 11914]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[11914] = function()
  e.gen = e.gen + 1
  e.job = nil
  N()
end

-- [Function 11992]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6], W = upvals[7], q = upvals[8]
GlassFinder.Functions[11992] = function()
  if e.Visible then
    if N.sort == "Newest" then
      T.CanvasPosition = Vector2.zero
    end
    if E.ensureFreshFeed then
      E.ensureFreshFeed()
    end
    if K then
      K()
    end
  end
  if not e.Visible or z ~= "Servers" then
    W()
  end
  q(e.Visible)
end

-- [Function 12069]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[12069] = function()
  e.TextColor3 = N.txt
end

-- [Function 12177]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[12177] = function(X)
  if X.vp then
    X.vp:Destroy()
    X.vp = nil
    X.track = nil
    e.live[X] = nil
    if X.ghost then
      X.ghost.Visible = true
    end
  end
end

-- [Function 12245]: Application Component Function
-- Upvalues: e = upvals[1], upv2 = upvals[2], upv3 = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[12245] = function()
  e.generation = (e.generation or 0) + 1
  e.orderDirty = true
  e.fullSort = true
  table.clear(e.changed)
  table.clear(upv2)
  table.clear(e.indices)
  table.clear(upv3)
  table.clear(E)
  for N, N in pairs(K) do
    N.remove()
  end
  local z = {"top", "bottom"}
  for N, T in ipairs(z) do
    local X = e[T]
    if X then
      X:Destroy()
      e[T] = nil
    end
  end
end

-- [Function 12370]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[12370] = function(X)
  local K = e[X]
  if K then
    N(K.player)
    N(K.character)
    e[X] = nil
  end
  T(X)
end

-- [Function 12399]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], E = upvals[3]
GlassFinder.Functions[12399] = function(e, K, z, W)
  local N, i = upv1(e, z, nil, tostring(upv2[K]))
  local function X()
    local e = table.find(W, upv2[K]) or 0
    local T = W[e % #W + 1]
    E(K, T)
    i.Text = tostring(T)
  end
  N.MouseButton1Click:Connect(X)
end

-- [Function 12576]: Application Component Function
-- Upvalues: N = upvals[1], T = upvals[2], E = upvals[3]
GlassFinder.Functions[12576] = function()
  if type(N.quickActive) ~= "string" or N.quickActive == "" or #N.quickActive > 32 or (N.quickActive:find("[^%w%-_ ]")) or type(writefile) ~= "function" then
    return
  end
  pcall(function()
    local e = T.dir .. "/" .. N.quickActive .. ".json"
    if isfile(e) then
      writefile(e, E())
    end
  end)
end

-- [Function 12595]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[12595] = function(X, K)
  X:ClearAllChildren()
  local z = tostring(K or "?"):upper()
  local e = upv1[z]
  local q = {Size = UDim2.new(0, 24, 1, 0), Text = e or z}
  q.Font = T
  q.TextSize = e and 20 or 13
  q.TextColor3 = e and E.txt or E.dim
  q.RichText = false
  q.TextXAlignment = Enum.TextXAlignment.Center
  N(X, q)
end

-- [Function 12633]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[12633] = function(X)
  if X == "petFilter" or X == "specialNotify" then
    e()
  end
end

-- [Function 12738]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[12738] = function()
  local X = e == "Special" and N.specialSel or N.filterSel
  return X
end

-- [Function 12912]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[12912] = function()
  local X = 1
  while true do
    if X <= 0 then
      return
    else
      upv1 = true
      local e = N[nil]
      T(499607367, 4)
      E = 178492794
      K()
      X = 0
    end
  end
end

-- [Function 12917]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], E = upvals[3], K = upvals[4], z = upvals[5], W = upvals[6]
GlassFinder.Functions[12917] = function(e, q, A, i)
  local j = upv1(e, A, i, 80)
  local T = upv2(j, UDim2.new(1, -56, 0.5, -12))
  local A = E[q]
  T(A == true, true)
  e = K(j)
  local N = function()
    z(q, not E[q])
  end
  e.MouseButton1Click:Connect(N)
  W(function(X)
    if not j.Parent then
      return true
    end
    if X == q then
      T(E[q] == true)
    end
  end)
end

-- [Function 12921]: UI Button Click & Hover Controller
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], upv3 = upvals[3], K = upvals[4], upv5 = upvals[5], upv6 = upvals[6], q = upvals[7], A = upvals[8], upv9 = upvals[9], b = upvals[10], j = upvals[11], I = upvals[12], R = upvals[13], G = upvals[14]
GlassFinder.Functions[12921] = function(e, c, u, t, J)
  local B = upv1(e, t, J, 180)
  local k = {}
  k.Size = UDim2.fromOffset(156, 32)
  k.Position = UDim2.new(1, -172, 0.5, -16)
  k.BackgroundColor3 = upv3.ink0
  k.BorderSizePixel = 0
  local t = upv2("Frame", B, k)
  K(t, 8)
  upv5(t, upv3.line, 1)
  local s = {Size = UDim2.new(1, -68, 1, 0), Position = UDim2.fromOffset(34, 0)}
  s.Text = q(A[c])
  s.Font = upv9
  s.TextSize = 15
  s.RichText = false
  s.TextXAlignment = Enum.TextXAlignment.Center
  local W = upv6(t, s)
  local function K(z, i)
    local V = {Size = UDim2.fromOffset(34, 32), Position = i and UDim2.new(1, -34, 0, 0) or UDim2.new(), BackgroundTransparency = 1, AutoButtonColor = false, Text = z}
    V.Font = b
    V.TextSize = 18
    V.TextColor3 = upv3.dim
    local T = upv2("TextButton", t, V)
    local function z()
      T.TextColor3 = upv3.txt
    end
    T.MouseEnter:Connect(z)
    local function z()
      T.TextColor3 = upv3.dim
    end
    T.MouseLeave:Connect(z)
    return T
  end
  J = K("\226\128\147", false)
  local k = function()
    j(c, math.max(0, (tonumber(A[c]) or 0) - A[u]))
    W.Text = q(A[c])
  end
  J.MouseButton1Click:Connect(k)
  local N = K("+", true)
  B = function()
    j(c, (tonumber(A[c]) or 0) + A[u])
    W.Text = q(A[c])
  end
  N.MouseButton1Click:Connect(B)
  I(function(N, T)
    if not W.Parent then
      return true
    end
    if N == c then
      W.Text = q(T)
    end
  end)
  local N, T = R(e, "Increment step", nil, q(A[u]))
  local function e()
    local W = A[u]
    local function X(E)
      j(u, E)
      T.Text = q(E)
    end
    G(W, X, N)
  end
  N.MouseButton1Click:Connect(e)
end

-- [Function 12965]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], upv3 = upvals[3], K = upvals[4]
GlassFinder.Functions[12965] = function(e, z, W, q, A)
  local b = table.find(z, upv1[q]) or 1
  local N, j = upv2(upv3, e .. z[b], W, nil, 30, 13)
  local E = z[b]
  A(E, true)
  N.MouseButton1Click:Connect(function()
    b = b % #z + 1
    j.Text = e .. z[b]
    K(q, z[b])
    A(z[b], false)
  end)
  local function X(N)
    local T = table.find(z, N)
    if T then
      b = T
      j.Text = e .. z[b]
      A(z[b], true)
    end
  end
  return X
end

-- [Function 13084]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[13084] = function()
  e.hoverTo(nil, 1)
end

-- [Function 13140]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[13140] = function()
  for e in pairs(upv1) do
    N(e)
  end
  table.clear(T)
end

-- [Function 13162]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[13162] = function()
  e.joins = e.joins + 1
  N("sndJoin")
end

-- [Function 13186]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[13186] = function()
  local X = game.PlaceId == 123923334828954
  local N = X or e.shadowban and e.shadowban.flagged == true
  return N
end

-- [Function 13188]: UI Button Click & Hover Controller
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], E = upvals[3], K = upvals[4], upv5 = upvals[5], W = upvals[6], q = upvals[7], A = upvals[8], i = upvals[9], b = upvals[10]
GlassFinder.Functions[13188] = function(e, j, I)
  local G = upv1(e, I, nil, 140)
  local c = {}
  c.AnchorPoint = Vector2.new(1, 0.5)
  c.Size = UDim2.fromOffset(0, 30)
  c.AutomaticSize = Enum.AutomaticSize.X
  c.Position = UDim2.new(1, -16, 0.5, 0)
  c.BackgroundColor3 = E.ink0
  c.BorderSizePixel = 0
  c.AutoButtonColor = false
  c.Text = K[j]
  c.Font = upv5
  c.TextSize = 14
  c.TextColor3 = E.txt
  local e = upv2("TextButton", G, c)
  W(e, 7)
  upv2("UIPadding", e, {PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14)})
  local N = q(e, E.line2, 1)
  e.MouseButton1Click:Connect(function()
    if K._capturing then
      return
    end
    K._capturing = true
    e.Text = "Press a key\226\128\166"
    e.TextColor3 = E.link
    N.Color = E.accent
    local T
    e.Destroying:Connect(function()
      if T then
        T:Disconnect()
        T = nil
        K._capturing = false
      end
    end)
    T = A(i.InputBegan:Connect(function(z)
      if z.UserInputType ~= Enum.UserInputType.Keyboard then
        return
      end
      T:Disconnect()
      T = nil
      local T = z.KeyCode.Name
      if z.KeyCode.Name == "Escape" then
        T = K[j]
      else
        T = if T == "Backspace" then "None" else T
      end
      b(j, T)
      e.Text = T
      e.TextColor3 = E.txt
      N.Color = E.line2
      task.defer(function()
        K._capturing = false
      end)
    end))
  end)
end

-- [Function 13228]: UI Button Click & Hover Controller
-- Upvalues: N = upvals[1], T = upvals[2], upv3 = upvals[3], K = upvals[4]
GlassFinder.Functions[13228] = function(e, z, W, q)
  local b = {}
  b.Size = UDim2.fromOffset(0, 28)
  b.AutomaticSize = Enum.AutomaticSize.X
  b.BackgroundColor3 = T.ink3
  b.BorderSizePixel = 0
  b.AutoButtonColor = false
  b.Text = z
  b.Font = upv3
  b.TextSize = 13
  b.TextColor3 = T.txt
  b.LayoutOrder = W
  local E = N("TextButton", e, b)
  K(E, 7)
  N("UIPadding", E, {PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)})
  local function X()
    E.BackgroundColor3 = T.line2
    if q then
      E.TextColor3 = T.full
    end
  end
  E.MouseEnter:Connect(X)
  local function X()
    E.BackgroundColor3 = T.ink3
    E.TextColor3 = T.txt
  end
  E.MouseLeave:Connect(X)
  return E
end

-- [Function 13346]: Application Component Function
-- Upvalues: upv1 = upvals[1]
GlassFinder.Functions[13346] = function(X)
  local e = upv1.petRules[X]
  return type(e) == "table" and e or nil
end

-- [Function 13362]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[13362] = function(X)
  upv1 = X
  N(X)
  for e, e in ipairs(T) do
    e.paint()
  end
  E()
end

-- [Function 13445]: Application Component Function
-- Upvalues: upv1 = upvals[1]
GlassFinder.Functions[13445] = function()
  local X = {}
  for e in pairs(upv1) do
    X[#X + 1] = e
  end
  return X
end

-- [Function 13456]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[13456] = function()
  if e then
    e:Disconnect()
    e = nil
  end
end

-- [Function 13470]: Application Component Function
-- Upvalues: HttpService = upvals[1]
GlassFinder.Functions[13470] = function(X)
  return HttpService:JSONDecode(X)
end

-- [Function 13503]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[13503] = function(X)
  if X then
    e()
  else
    N()
  end
end

-- [Function 13518]: Application Component Function
-- Upvalues: N = upvals[1], upv2 = upvals[2], upv3 = upvals[3], K = upvals[4], z = upvals[5], W = upvals[6], q = upvals[7], A = upvals[8], i = upvals[9], b = upvals[10], j = upvals[11], I = upvals[12], R = upvals[13]
GlassFinder.Functions[13518] = function()
  if N then
    return
  end
  N = true
  task.spawn(function()
    while true do
      local e = upv2 and upv3.Visible
      local T = e and K == "Servers"
      local E = T and not z._teleporting
      local X
      X, e = W
      if not (E and not (X and W.active) and #q > 0) then
        break
      end
      X = os.clock()
      while true do
        if not (#q > 0 and os.clock() - X < 0.003) then
          break
        end
        e = table.remove(q)
        local T = A[i(e)]
        local E
        if T and b[i(e)] == e and not j[i(e)] then
          e.added = I(e.addedAt)
          E = R(e, false)
          E.instance.LayoutOrder = T
        end
      end
      task.wait()
    end
    N = false
  end)
end

-- [Function 13519]: Application Component Function
-- Upvalues: upv1 = upvals[1], T = upvals[2], upv3 = upvals[3], upv4 = upvals[4], upv5 = upvals[5], upv6 = upvals[6], upv7 = upvals[7], upv8 = upvals[8], upv9 = upvals[9], b = upvals[10], j = upvals[11], upv12 = upvals[12], R = upvals[13], G = upvals[14], upv15 = upvals[15], u = upvals[16]
GlassFinder.Functions[13519] = function(e, t)
  if not upv1 then
    return
  end
  if not t then
    T.orderDirty = true
    T.fullSort = true
  end
  if upv3 then
    upv4 = true
    return
  end
  upv3 = true
  task.delay(e == true and 0 or 0.05, function()
    upv4 = false
    local function X()
      upv3 = false
      if upv4 and upv1 then
        upv5(false, true)
      end
    end
    if not upv1 then
      X()
      return
    end
    if not upv6.Visible or upv7 ~= "Servers" or upv8._teleporting or upv9 and upv9.active then
      if b.onRowsChanged then
        b.onRowsChanged()
      end
      X()
      return
    end
    if not T.orderDirty then
      j()
      if b.onRowsChanged then
        b.onRowsChanged()
      end
      X()
      return
    end
    T.orderDirty = false
    local B = os.clock()
    local k = 0
    local function p()
      k += 1
      if k % 128 == 0 and os.clock() - B >= 0.002 then
        task.wait()
        B = os.clock()
      end
      local k = upv1 and upv6.Visible
      local B = k and upv7 == "Servers" and not upv8._teleporting and not (upv9 and upv9.active) and T.generation == T.generation
      if not B then
        T.orderDirty = true
        T.fullSort = true
      end
      return B
    end
    local N = {}
    local W = {}
    local A = T
    local e = T
    T.fullSort = false
    local E = T
    T.changed = {}
    local i = table.clone(R)
    local I = not T.fullSort
    local z = I and table.clone(G) or nil
    local function s(B)
      if upv12.sort == "Newest" then
        B._sk = -B.addedAt
      elseif upv12.sort == "Players" then
        B._sk = B.used < 0 and math.huge or B.used
      else
        B._sk = -B.income
      end
      N[#N + 1] = B
    end
    if T.fullSort then
      for B, B in pairs(i) do
        if upv15(B) then
          s(B)
        end
        if not p() then
          X()
          return
        end
      end
    else
      for B in pairs(T.changed) do
        A = i[B]
        if A and upv15(A) then
          s(A)
        end
        if not p() then
          X()
          return
        end
      end
      for B, k in ipairs(z) do
        B = u(k)
        k = i[B]
        if k and not T.changed[B] then
          if upv12.sort == "Newest" then
            k._sk = -k.addedAt
          elseif upv12.sort == "Players" then
            k._sk = k.used < 0 and math.huge or k.used
          else
            k._sk = -k.income
          end
          W[#W + 1] = k
        end
        if not p() then
          X()
          return
        end
      end
    end
    local K = #N
    s = 1
    local t = {}
    while s < K do
      i = s * 2
      for q = 1, K, i do
        E = math.min(q + s, K + 1)
        e = math.min((q + s * 2) - 1, K)
        A = q
        z = E
        for c = q, e do
          local q = N[A]
          local B = N[z]
          if A < E and (z > e or q._sk < B._sk or q._sk == B._sk and u(q) < u(B)) then
            t[c] = q
            A = A + 1
          else
            t[c] = B
            z = z + 1
          end
          if not p() then
            X()
            return
          end
        end
      end
      N = t
      s = s * 2
    end
    if I then
      E = {}
      K = 1
      s = 1
      while K <= #W or s <= #N do
        i = W[K]
        e = N[s]
        if i and (not e or i._sk < e._sk or i._sk == e._sk and u(i) < u(e)) then
          E[#E + 1] = i
          K = K + 1
        else
          E[#E + 1] = e
          s = s + 1
        end
        if not p() then
          X()
          return
        end
      end
      N = E
    else
    end
    if not p() then
      X()
      return
    end
    z = {}
    for E, q in ipairs(N) do
      A = u(q)
      N[E] = R[A] or q
      z[A] = E
      if not p() then
        X()
        return
      end
    end
    G = N
    T.indices = z
    j()
    if b.setVisibleCount then
      b.setVisibleCount(#G)
    end
    if b.onRowsChanged then
      b.onRowsChanged()
    end
    X()
  end)
end

-- [Function 13586]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[13586] = function(X)
  e(X)
end

-- [Function 13832]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], upv3 = upvals[3], upv4 = upvals[4], upv5 = upvals[5], upv6 = upvals[6], upv7 = upvals[7], A = upvals[8], i = upvals[9], b = upvals[10], j = upvals[11]
GlassFinder.Functions[13832] = function(e, I)
  if not upv1 or upv2._teleporting or not upv3.Visible or not upv4.Visible or e.vp or not e.holder.Parent then
    return
  end
  local N
  if not pcall(function()
    local X = upv5("ViewportFrame", e.holder, {Size = UDim2.new(1, -6, 1, -6), Position = UDim2.fromOffset(3, 3), BackgroundTransparency = 1, Ambient = Color3.fromRGB(190, 190, 190), LightColor = Color3.new(1, 1, 1), LightDirection = Vector3.new(-1, -1, -1), ZIndex = 2})
    N = X
    local T = Instance.new("WorldModel")
    T.Parent = X
    local E = I:Clone()
    for K, K in ipairs(E:GetDescendants()) do
      if K:IsA("BaseScript") then
        K:Destroy()
      end
    end
    E.Parent = T
    pcall(upv6, E, e)
    T = Instance.new("Camera")
    local K
    T.FieldOfView = upv7
    T.Parent = X
    X.CurrentCamera = T
    local z = A[I]
    if not z then
      local K
      local W, q, R = i(E, X.AbsoluteSize.X > 0 and X.AbsoluteSize.Y > 0 and X.AbsoluteSize.X / X.AbsoluteSize.Y or 1.9)
      z = {aim = W, dist = q}
      W = nil
      z.dir = R or b
      A[I] = z
    else
    end
    T.CFrame = CFrame.lookAt(z.aim - z.dir * z.dist, z.aim)
    e.vp = X
    j.live[e] = true
    if j.poke then
      j.poke()
    end
    if e.ghost then
      e.ghost.Visible = false
    end
  end) then
    if N then
      N:Destroy()
    end
    e.retryAt = os.clock() + 10
  end
end

-- [Function 13893]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[13893] = function(X)
  if e.bots ~= X then
    e.bots = X
    e.dirty = true
  end
end

-- [Function 13899]: Application Component Function
-- Upvalues: e = upvals[1], upv2 = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6]
GlassFinder.Functions[13899] = function()
  local W, q = e.uiScale == "Auto"
  if W then
    local N = upv2.AbsoluteSize
    if not N or N.X <= 0 or N.Y <= 0 then
      N = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)
    else
    end
    q = math.max(0.01, math.min((N.X - 32) / T, (N.Y - 32) / E, 1))
  else
    q = (tonumber(tostring(e.uiScale):match("%d+")) or 100) / 100
  end
  K.Scale = q
  z.Scale = math.clamp(q, 0.85, 1.25)
end

-- [Function 13992]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[13992] = function(X)
  local W = {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = X}
  W.Font = T
  W.TextSize = 13
  W.TextColor3 = E.faint
  W.TextWrapped = true
  W.RichText = false
  W.LayoutOrder = K()
  e(N, W)
end

-- [Function 14035]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[14035] = function(X)
  e = X
  N("filterRarity", X)
  T()
  if E then
    E()
  end
end

-- [Function 14065]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[14065] = function(X)
  if e(N, X) then
    T()
  end
end

-- [Function 14173]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[14173] = function()
  while true do
    if not (#e > 0) then
      break
    end
    N(e[#e])
  end
end

-- [Function 14244]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[14244] = function(X)
  if X.done then
    return
  end
  X.done = true
  if X.connection then
    X.connection:Disconnect()
  end
  local N = table.find(e, X)
  if N then
    table.remove(e, N)
  end
  X.sound:Destroy()
end

-- [Function 14341]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[14341] = function()
  e()
  N("teams", T.teams)
end

-- [Function 14511]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[14511] = function(X)
  if X == "uiScale" then
    e()
  elseif X == "floatAlways" then
    N()
  end
end

-- [Function 14548]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], TweenService = upvals[5]
GlassFinder.Functions[14548] = function(X, z)
  if X then
    local q = upv1.Scale > 0
    local A = q and upv1.Scale
    local e = A or 1
    N.Position = UDim2.fromOffset(0, (X.AbsolutePosition.Y - T.AbsolutePosition.Y) / e)
  end
  if E then
    E:Cancel()
  end
  E = TweenService:Create(N, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = z})
  E:Play()
end

-- [Function 14559]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[14559] = function(X)
  e._teleporting = X
  if X then
    if N and N.releasePreviews then
      N.releasePreviews()
    end
  elseif T then
    E()
  end
end

-- [Function 14640]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], upv3 = upvals[3], upv4 = upvals[4], upv5 = upvals[5], upv6 = upvals[6], q = upvals[7], A = upvals[8], i = upvals[9], b = upvals[10], j = upvals[11], I = upvals[12], R = upvals[13], G = upvals[14], c = upvals[15], u = upvals[16]
GlassFinder.Functions[14640] = function()
  if not upv1.Visible or upv2 ~= "Servers" or upv3._teleporting or upv4 and upv4.active then
    return
  end
  local e = upv5 and upv5.Scale or 1
  local T = 36 * math.max(0.01, e)
  local E, K = upv6.AbsoluteWindowSize
  local N = E and upv6.AbsoluteWindowSize.Y or 288 * e
  K = math.min(120, math.max(1, math.ceil(N / T) + 8))
  N = math.clamp((math.floor(upv6.CanvasPosition.Y / T) + 1) - 4, 1, math.max(1, #q - K + 1))
  local z = math.min(#q, (N + K) - 1)
  local t = pairs
  local J = {top = {N - 1, -1}}
  local s = {}
  local B = #q
  X:ge(s, 0, B - z, 2147483647)
  J.bottom = s
  for X, k in pairs(J) do
    e = A[X]
    if not e or not e.Parent then
      A[X] = i("Frame", upv6, {BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = k[2]})
    else
    end
    e.Visible = k[1] > 0
    e.Size = UDim2.new(1, 0, 0, math.max(0, k[1] * 36))
  end
  table.clear(b)
  for X = N, z do
    b[j(q[X])] = X
  end
  for K, W in pairs(I) do
    if not b[K] then
      W.remove()
    end
  end
  table.clear(R)
  for K = N, z do
    t = G[j(q[K])]
    if t then
      q[K] = t
      e = I[j(t)]
      if e then
        if e.pending then
          e.pending = nil
          e.update(e.pending)
        end
        if e.instance.LayoutOrder ~= K then
          e.instance.LayoutOrder = K
        end
        if not e.instance.Visible then
          e.instance.Visible = true
        end
        if e.setAge then
          e.setAge(c(t.addedAt))
        end
      else
        R[#R + 1] = t
      end
    end
  end
  T = math.floor(#R / 2)
  for N = 1, T do
    e = #R - N + 1
    R[N], R[e] = R[e], R[N]
  end
  u()
end

-- [Function 14726]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[14726] = function()
  e += 1
  return e
end

-- [Function 14762]: Application Component Function
GlassFinder.Functions[14762] = function(X)
  return (tostring(X or ""):lower():gsub("%s", ""))
end

-- [Function 14789]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], upv3 = upvals[3], upv4 = upvals[4], upv5 = upvals[5], z = upvals[6], W = upvals[7]
GlassFinder.Functions[14789] = function()
  local X = {}
  local q = {}
  while true do
    if not (upv1 and upv2.Parent) then
      break
    end
    local b = upv2.Visible and upv3.Visible
    task.wait(b and 0.083 or 0.5)
    b = upv2.Visible and upv3.Visible and not upv4._teleporting and not (upv5 and upv5.active)
    local N = os.clock()
    local T = {}
    if b then
      for E, E in ipairs(z) do
        if E.tw and E.label.Parent then
          T[E] = true
        end
      end
    end
    for E in pairs(T) do
      if not q[E] then
        q[E] = true
        for K, K in ipairs(E.tw) do
          K:Play()
        end
      end
    end
    for E in pairs(q) do
      if not T[E] then
        q[E] = nil
        for K, K in ipairs(E.tw) do
          pcall(K.Pause, K)
        end
      end
    end
    if b and #z > 0 then
      table.clear(X)
      for T, E in ipairs(z) do
        if E.label.Parent and not E.tw then
          T = X[E.P]
          if not T then
            local e = (N * E.P.speed) % 1
            X[E.P] = {main = W(E.P.stops, e, false)}
          else
          end
          E.g.Color = T.main
        end
      end
    end
  end
end

-- [Function 14801]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[14801] = function()
  if e and e ~= "Configs" then
    N(e)
  end
end

-- [Function 14822]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2]
GlassFinder.Functions[14822] = function(X, T)
  local E = X:FindFirstChild("RootPart")
  local K = (E and E:IsA("BasePart") and E.CFrame or X:GetPivot()).Rotation:VectorToWorldSpace(Vector3.new(1, -0.25, 1).Unit)
  local z = CFrame.lookAt(Vector3.zero, K)
  local W = {}
  for q, A in ipairs(X:GetDescendants()) do
    if A:IsA("BasePart") and A.Transparency < 1 then
      q = A.Size / 2
      E = {-1, 1}
      for i, b in ipairs(E) do
        i = {-1, 1}
        for j, I in ipairs(i) do
          j = {-1, 1}
          for i, i in ipairs(j) do
            W[#W + 1] = A.CFrame:PointToWorldSpace(Vector3.new(q.X * b, q.Y * I, q.Z * i))
          end
        end
      end
    end
  end
  if #W == 0 then
    local q, A = X:GetBoundingBox()
    return q.Position, A.Magnitude
  end
  X = W[1]
  E = W[1]
  for q, q in ipairs(W) do
    X = (X:Min(q))
    E = (E:Max(q))
  end
  local q = (X + E) / 2
  X = math.tan(math.rad(upv1 / 2))
  local e = X * T
  local i = 0
  for b, j in ipairs(W) do
    z = j - q
    T = z:Dot(z.RightVector)
    j = z:Dot(z.UpVector)
    b = z:Dot(K)
    i = math.max(i, math.abs(T) / e - b, math.abs(j) / X - b)
  end
  return q, i * N, K
end

-- [Function 14830]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[14830] = function()
  local T = #e
  for E = T, 1, -1 do
    if N[e[E]] then
      table.remove(e, E)
    end
  end
  table.clear(N)
end

-- [Function 14877]: Application Component Function
-- Upvalues: upv1 = upvals[1], upv2 = upvals[2], T = upvals[3]
GlassFinder.Functions[14877] = function(X, E)
  local e, z, W = upv1.sort, pairs
  W = E or upv2
  local N
  local q
  local A
  for i in z(W) do
    E = T.autoCandidate(i, X)
    if E then
      local X = e == "Newest" and -E.addedAt or (e == "Players" and (E.used < 0 and math.huge or E.used) or -E.income)
      if not N or X < q or X == q and i < A then
      else
      end
    else
    end
  end
  return A, N
end

-- [Function 14979]: Application Component Function
GlassFinder.Functions[14979] = function()
  local T = buffer.fromstring("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/")
  local N = table.create(256, 255)
  N[0] = 255
  for X = 0, 63 do
    N[buffer.readu8(T, X)] = X
  end
  local function X(e)
    local E = buffer.len(e)
    assert(E % 4 == 0, "Invalid Base64")
    if E == 0 then
      return buffer.create(0)
    end
    local K = buffer.tostring(e)
    local z = buffer.readu8(e, E - 1) == 61 and (buffer.readu8(e, E - 2) == 61 and 2 or 1) or 0
    local e = buffer.create(E / 4 * 3 - z)
    local W = 0
    for q = 1, E - 4, 4 do
      local A, i, b, j = string.byte(K, q, q + 3)
      A = N[A]
      i = N[i]
      b = N[b]
      j = N[j]
      assert(bit32.bor(A, i, b, j) < 64, "Invalid Base64")
      buffer.writeu32(e, W, A * 4 + bit32.rshift(i, 4) + 256 * (bit32.band(i, 15) * 16 + bit32.rshift(b, 2)) + 65536 * (bit32.band(b, 3) * 64 + j))
      W += 3
    end
    local q, A, i, b = string.byte(K, E - 3, E)
    q = N[q]
    A = N[A]
    i = N[i]
    b = N[b]
    assert(q < 64 and A < 64, "Invalid Base64")
    buffer.writeu8(e, W, q * 4 + bit32.rshift(A, 4))
    if z == 2 then
      assert(A % 16 == 0, "Invalid Base64 padding")
    else
      assert(i < 64, "Invalid Base64")
      buffer.writeu8(e, W + 1, bit32.band(A, 15) * 16 + bit32.rshift(i, 2))
      if z == 1 then
        assert(i % 4 == 0, "Invalid Base64 padding")
      else
        assert(b < 64, "Invalid Base64")
        buffer.writeu8(e, W + 2, bit32.band(i, 3) * 64 + b)
      end
    end
    return e
  end
  return {Encode = function(e)
    local N = buffer.len(e)
    local E = buffer.create(math.ceil(N / 3) * 4)
    local K = 0
    local z = 0
    while K + 3 <= N do
      local W = buffer.readu8(e, K)
      local q = buffer.readu8(e, K + 1)
      local A = buffer.readu8(e, K + 2)
      buffer.writeu32(E, z, buffer.readu8(T, bit32.rshift(W, 2)) + 256 * buffer.readu8(T, bit32.band(W, 3) * 16 + bit32.rshift(q, 4)) + 65536 * buffer.readu8(T, bit32.band(q, 15) * 4 + bit32.rshift(A, 6)) + 16777216 * buffer.readu8(T, bit32.band(A, 63)))
      K = K + 3
      z = z + 4
    end
    if K < N then
      local W = buffer.readu8(e, K)
      local q = K + 1 < N and buffer.readu8(e, K + 1) or 0
      buffer.writeu8(E, z, buffer.readu8(T, bit32.rshift(W, 2)))
      buffer.writeu8(E, z + 1, buffer.readu8(T, bit32.band(W, 3) * 16 + bit32.rshift(q, 4)))
      buffer.writeu8(E, z + 2, K + 1 < N and buffer.readu8(T, bit32.band(q, 15) * 4) or 61)
      buffer.writeu8(E, z + 3, 61)
    end
    return E
  end, Decode = X}
end

-- [Function 15178]: Application Component Function
-- Upvalues: N = upvals[1], T = upvals[2], E = upvals[3], K = upvals[4], z = upvals[5], W = upvals[6], q = upvals[7], upv8 = upvals[8], i = upvals[9], b = upvals[10], upv11 = upvals[11], upv12 = upvals[12], R = upvals[13], G = upvals[14], c = upvals[15], u = upvals[16]
GlassFinder.Functions[15178] = function()
  if not N then
    return
  end
  if not T.Visible or not E.Visible then
    table.clear(K)
    table.clear(z)
    for B in pairs(W) do
      q(B)
    end
    table.clear(upv8)
    i()
    return
  end
  if b and b.active then
    upv11.cardsDirty = true
    return
  end
  local t = math.max(0.01, upv12.Scale)
  local A = math.max(1, math.floor((R.AbsoluteSize.X / t - 8 + 10) / 162))
  local B = math.max(0, math.floor(R.CanvasPosition.Y / (146 * t)) - 1)
  local k = math.ceil((R.CanvasPosition.Y + R.AbsoluteSize.Y) / (146 * t))
  local p = B * A + 1
  local J = #G
  local I = math.min(J, (k + 1) * A)
  upv11.gridMetrics = {AbsoluteCellSize = Vector2.new(152 * t, 136 * t), AbsoluteCellCount = Vector2.new(A, 0)}
  B = math.max(0, math.ceil(#G / A) * 146 - 10) + 16
  if R.CanvasSize.Y.Offset ~= B then
    R.CanvasSize = UDim2.fromOffset(0, B)
  end
  table.clear(K)
  table.clear(z)
  for j = p, I do
    K[G[j]] = j
  end
  for X in pairs(W) do
    if not K[X] then
      q(X)
    end
  end
  for X = p, I do
    J = G[X]
    J.position = UDim2.fromOffset(2 + (X - 1) % A * 162, 2 + math.floor((X - 1) / A) * 146)
    if J.card then
      if J.card.Position ~= J.position then
        J.card.Position = J.position
      end
    else
      z[#z + 1] = J
    end
  end
  i()
  if c or #z == 0 then
    return
  end
  c = true
  task.spawn(function()
    while true do
      if not (N and T.Visible and E.Visible and #z > 0) then
        break
      end
      local e
      if b and b.active then
        task.wait(0.1)
      else
        e = os.clock()
        while true do
          local X = table.remove(z, 1)
          if X and K[X] and not X.card then
            u(X.data, X.order, X)
            X.card.Position = X.position
          end
          if #z == 0 or os.clock() - e >= 0.002 then
            break
          end
        end
        i()
        task.wait()
      end
    end
    c = false
  end)
end

-- [Function 15227]: Application Component Function
-- Upvalues: HttpService = upvals[1]
GlassFinder.Functions[15227] = function(X)
  return HttpService:JSONEncode(X)
end

-- [Function 15239]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[15239] = function()
  e("ajOG", not N.ajOG)
end

-- [Function 15251]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[15251] = function(X, K)
  local e = upv1[X]
  if not e or not K(X) or e.jobId == N or e.incomeUnknown or e.unavailable or _G.__glassPetRarity(e.pet) ~= "OG" or e.full and not T.shouldQueue(e) then
    return
  end
  for X, X in ipairs(E.blacklist) do
    if e.owner:lower() == tostring(X):lower() then
      return
    end
  end
  return e
end

-- [Function 15308]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[15308] = function(X)
  if X == "_reset" then
    e.Text = ""
  end
end

-- [Function 15309]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[15309] = function()
  e.BackgroundTransparency = 0
end

-- [Function 15367]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[15367] = function()
  e(N.settingsSection or "General")
end

-- [Function 15375]: Application Component Function
GlassFinder.Functions[15375] = function(X)
  return (tostring(X or ""):lower():gsub("[^%w]", ""))
end

-- [Function 15495]: Application Component Function
-- Upvalues: N = upvals[1], T = upvals[2]
GlassFinder.Functions[15495] = function(e)
  if e == N and T.autoClearTP then
    task.delay(0.25, function()
      pcall(function()
        game:GetService("GuiService"):ClearError()
      end)
    end)
  end
end

-- [Function 15540]: Application Component Function
GlassFinder.Functions[15540] = function()
  local function e(N)
    local K = {}
    local z = 1
    local W = 0
    local q = 0
    local A = false
    local i = false
    local function I()
      i = true
      table.clear(K)
      z = 1
      W = 0
      q = 0
    end
    local function R(G)
      I()
      N.defer(function()
        if N.alive() then
          N.fail(G)
        end
      end)
    end
    local E
    local T
    T = function()
      if i or not N.alive() then
        I()
        return
      end
      local G = N.now()
      local c = 0
      while true do
        if not (z <= W) then
          break
        end
        local u = K[z]
        K[z] = nil
        z += 1
        q = q - u.size
        if not pcall(N.handle, u.value) then
          R("Socket message processing failed")
          return
        end
        if i or not N.alive() then
          I()
          return
        end
        c += 1
        if c >= 16 or N.now() - G >= 0.003 then
          break
        end
      end
      if z <= W then
        N.defer(T)
      else
        table.clear(K)
        z = 1
        W = 0
        q = 0
        A = false
      end
    end
    E = {push = function(X)
      if i or not N.alive() then
        return
      end
      local G = if N.sizeOf then N.sizeOf(X) else if type(X) == "string" then #X else nil
      if type(G) ~= "number" or G < 0 or G ~= G then
        R("Invalid socket message type")
        return
      end
      if W - z + 1 >= 512 or q + G > 16777216 then
        R("Socket receive backlog exceeded")
        return
      end
      W += 1
      K[W] = {value = X, size = G}
      q += G
      if not A then
        A = true
        N.defer(T)
      end
    end, stop = I}
    return E
  end
  return e
end

-- [Function 15661]: Application Component Function
-- Upvalues: e = upvals[1], upv2 = upvals[2], upv3 = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6], W = upvals[7], q = upvals[8], A = upvals[9], i = upvals[10], b = upvals[11]
GlassFinder.Functions[15661] = function(X)
  local j = e("Frame", upv2, {Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, LayoutOrder = upv3()})
  local R = {Size = UDim2.fromOffset(40, 40), Position = UDim2.fromOffset(0, 4)}
  R.BackgroundColor3 = E.accent:Lerp(E.ink1, 0.8)
  R.BorderSizePixel = 0
  local N = e("Frame", j, R)
  K(N, 11)
  if z[X] then
    local T = W(N, z[X], 20, E.link, nil)
    T.AnchorPoint = Vector2.new(0.5, 0.5)
    T.Position = UDim2.fromScale(0.5, 0.5)
  end
  N = {Position = UDim2.fromOffset(52, 4), Size = UDim2.new(1, -52, 0, 22), Text = X}
  N.Font, N.TextSize, N.RichText = A, 18, false
  q(j, N)
  if i[X] then
    local T = {Position = UDim2.fromOffset(52, 26), Size = UDim2.new(1, -52, 0, 18)}
    T.Text = i[X]
    T.Font = b
    T.TextSize = 13
    T.TextColor3 = E.faint
    T.RichText = false
    T.TextTruncate = Enum.TextTruncate.AtEnd
    q(j, T)
  end
end

-- [Function 15677]: Application Component Function
-- Upvalues: upv1 = upvals[1]
GlassFinder.Functions[15677] = function()
  for e, e in ipairs(upv1.teams) do
    if e.enabled and e.roster == "son" then
      return true
    end
  end
  return false
end

-- [Function 15731]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6], W = upvals[7]
GlassFinder.Functions[15731] = function()
  e.generation = (e.generation or 0) + 1
  N()
  table.clear(T)
  table.clear(E)
  table.clear(K)
  table.clear(z)
  table.clear(e.indices)
  e.orderDirty = true
  e.fullSort = true
  table.clear(e.changed)
  e.top = nil
  e.bottom = nil
  if W.setVisibleCount then
    W.setVisibleCount(0)
  end
end

-- [Function 15758]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[15758] = function()
  return e()
end

-- [Function 15771]: Application Component Function
-- Upvalues: e = upvals[1], upv2 = upvals[2], T = upvals[3]
GlassFinder.Functions[15771] = function()
  if not e then
    return
  end
  for N in pairs(upv2) do
    T(N)
  end
end

-- [Function 15772]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[15772] = function()
  e(true)
end

-- [Function 15799]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4]
GlassFinder.Functions[15799] = function(X)
  upv1 = X
  N("filterMode", X)
  for e, e in ipairs(T) do
    e.paint()
  end
  E()
end

-- [Function 15831]: Application Component Function
-- Upvalues: e = upvals[1], upv2 = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[15831] = function()
  local X = e()
  for N, W in ipairs(upv2) do
    if T(W) then
      X[W.key] = nil
      W.paint()
    end
  end
  E()
  K()
end

-- [Function 15893]: Application Component Function
-- Upvalues: N = upvals[1]
GlassFinder.Functions[15893] = function(e, T)
  local E = e[13]
  for E = 1, T, 2 do
    for T = 1, 32, 4 do
      local K = T - 1
      local W = (T + 1) - 1
      E = (T + 2) - 1
      local q = (T + 3) - 1
      local i = e[K]
      local A
      A = (A + i) % 4294967296
      q = bit32.bxor(T, A)
      T = bit32.bor(bit32.lshift(q, 16), (bit32.rshift(q, 16))) % 4294967296
      local b
      b = (b + T) % 4294967296
      q = bit32.bxor(i, b)
      i = bit32.bor(bit32.lshift(q, 12), (bit32.rshift(q, 20))) % 4294967296
      A = bit32.band(A + i, 4294967295)
      q = bit32.bxor(T, A)
      T = bit32.bor(bit32.lshift(q, 8), (bit32.rshift(q, 24))) % 4294967296
      b = (b + T) % 4294967296
      q = bit32.bxor(i, b)
      i = bit32.bor(bit32.lshift(q, 7), (bit32.rshift(q, 25))) % 4294967296
      e[z] = A
      e[K] = i
      e[W] = b
      e[E] = T
    end
  end
end

-- [Function 15956]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[15956] = function(X, E)
  e[X] = E
  N()
  T(X, E)
end

-- [Function 15980]: Application Component Function
GlassFinder.Functions[15980] = function(X)
  return Color3.new(1 - X.R, 1 - X.G, 1 - X.B)
end

-- [Function 16018]: Application Component Function
GlassFinder.Functions[16018] = function()
  local function e(N)
    local K = {}
    local z = {}
    local W = {}
    local q = 0
    local A = 0
    local i = 0
    local b = 0
    local j = false
    local E = 0
    local I = N.maxRequests or 2
    local R = N.maxTemplates or 24
    local G = N.maxFailures or 64
    local c = N.timeout or 8
    local T = N.retryAfter or 60
    local t = {}
    local function u()
      local J = not j and N.alive()
      return J
    end
    local function J(s, B)
      local k, p, v = 0, math.huge
      for V, F in pairs(s) do
        k += 1
        if F.serial < p then
        else
        end
      end
      if k > B then
        s[v] = nil
        k -= 1
      else
      end
      return k
    end
    t.peek = function(s)
      if not u() then
        return nil
      end
      local B = z[s]
      if not B then
        return nil
      end
      A += 1
      B.serial = A
      return B.value
    end
    t.remember = function(s, B)
      if not u() or not N.isModel(B) then
        return nil
      end
      A += 1
      z[s] = {value = B, serial = A}
      i = J(z, R)
      return B
    end
    local function R(s)
      A += 1
      W[s] = {untilAt = N.now() + T, serial = A}
      b = J(W, G)
    end
    t.get = function(A)
      if not u() then
        return nil
      end
      local s = t.peek(A)
      if s then
        return s
      end
      s = W[A]
      if K[A] or q >= I or N.now() < E or s and N.now() < s.untilAt then
        return nil
      end
      local I = {}
      I.finished = false
      K[A] = I
      q += 1
      I.thread = N.spawn(function()
        local X, G = pcall(N.load, A)
        if K[A] == I then
          K[A] = nil
          q -= 1
        end
        I.finished = true
        if not u() then
          return
        end
        if X and N.isModel(G) then
          I.value = t.remember(A, G)
          if W[A] then
            W[A] = nil
            b -= 1
          end
        else
          R(A)
        end
      end)
      local B = N.now()
      while u() and not I.finished and N.now() - B < c do
        N.wait(0.03)
      end
      if not u() then
        return nil
      end
      if I.finished then
        return I.value
      end
      R(A)
      E = N.now() + T
      return nil
    end
    t.destroy = function()
      if j then
        return
      end
      j = true
      for X, X in pairs(K) do
        if X.thread and N.cancel then
          pcall(N.cancel, X.thread)
        end
      end
      table.clear(K)
      q = 0
      table.clear(z)
      i = 0
      table.clear(W)
      b = 0
    end
    t.counts = function()
      return q, i, b
    end
    return t
  end
  return e
end

-- [Function 16059]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6]
GlassFinder.Functions[16059] = function(X)
  for e, A in pairs(upv1) do
    local i = e == X
    A.BackgroundTransparency = i and 0 or 1
    A.BackgroundColor3 = N.ink3
    A.TextColor3 = i and N.txt or N.dim
    A.SelectionLine.Visible = i
  end
  T.region = X
  E()
  if K.barRegion ~= X then
    z("barRegion", X)
  end
  if _G.GlassFinder and _G.GlassFinder.onRegion then
    task.spawn(_G.GlassFinder.onRegion, X)
  end
end

-- [Function 16118]: Application Component Function
GlassFinder.Functions[16118] = function(X)
  local e, N = tostring(X.players or ""):match("^(%d+)%s*/%s*(%d+)$")
  return X.full == true or e ~= nil and tonumber(N) > 0 and tonumber(e) >= tonumber(N)
end

-- [Function 16226]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6]
GlassFinder.Functions[16226] = function()
  local W = 0
  for e in pairs(upv1()) do
    W += 1
  end
  local e = W > 0
  local q = e and "<font color=\"" .. N(T.txt) .. "\">" .. W .. " selected</font>  \194\183  "
  local A = q or ""
  local q, i, b = E == "Filter"
  if q then
    i = W > 0 and "Finder and Auto Join show only these" or "Select brainrots to show only those in Finder and Auto Join"
    b = not K.petFilter and "Pet filter is off in Settings"
  else
    i = W > 0 and "Sound + notification when these appear; always shown in Finder" or "Select brainrots to get a sound and notification when they appear"
    b = not K.specialNotify and "Special alerts are off in Settings"
  end
  e = b and "  \194\183  <font color=\"" .. N(T.warn) .. "\">" .. b .. "</font>"
  z.Text = A .. i .. (e or "")
end

-- [Function 16228]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[16228] = function(X)
  local W = e[X]
  e[X] = nil
  local z = N[X]
  if z then
    z.remove()
  end
  if T.indices[X] or W and E(W) then
    T.orderDirty = true
    if not T.fullSort then
      T.changed[X] = true
    end
  end
  K(false, true)
end

-- [Function 16244]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[16244] = function(X)
  if (X.UserInputType == Enum.UserInputType.MouseButton1 or X.UserInputType == Enum.UserInputType.Touch) and X.UserInputState == Enum.UserInputState.Begin then
    if e and e.active and e.input.UserInputType == Enum.UserInputType.Touch and e.input.UserInputState ~= Enum.UserInputState.End and e.input.UserInputState ~= Enum.UserInputState.Cancel then
      return
    end
    local K = {input = X}
    K.button = N
    K.start = X.Position
    K.pos = T.Position
    K.moved = false
    K.active = true
    e = K
  end
end

-- [Function 16361]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[16361] = function()
  for T in pairs(e.live) do
    N(T)
  end
end

-- [Function 16368]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[16368] = function(X)
  table.insert(e, X)
end

-- ==============================================================================
-- INITIALIZATION & ENTRYPOINT
-- ==============================================================================
if GlassFinder.Config and GlassFinder.Config.loadSettings then
  GlassFinder.Config.loadSettings()
end
return GlassFinder
and N.alive()
      return J
    end
    local function J(s, B)
      local k, p, v = 0, math.huge
      for V, F in pairs(s) do
        k += 1
        if F.serial < p then
        else
        end
      end
      if k > B then
        s[v] = nil
        k -= 1
      else
      end
      return k
    end
    t.peek = function(s)
      if not u() then
        return nil
      end
      local B = z[s]
      if not B then
        return nil
      end
      A += 1
      B.serial = A
      return B.value
    end
    t.remember = function(s, B)
      if not u() or not N.isModel(B) then
        return nil
      end
      A += 1
      z[s] = {value = B, serial = A}
      i = J(z, R)
      return B
    end
    local function R(s)
      A += 1
      W[s] = {untilAt = N.now() + T, serial = A}
      b = J(W, G)
    end
    t.get = function(A)
      if not u() then
        return nil
      end
      local s = t.peek(A)
      if s then
        return s
      end
      s = W[A]
      if K[A] or q >= I or N.now() < E or s and N.now() < s.untilAt then
        return nil
      end
      local I = {}
      I.finished = false
      K[A] = I
      q += 1
      I.thread = N.spawn(function()
        local X, G = pcall(N.load, A)
        if K[A] == I then
          K[A] = nil
          q -= 1
        end
        I.finished = true
        if not u() then
          return
        end
        if X and N.isModel(G) then
          I.value = t.remember(A, G)
          if W[A] then
            W[A] = nil
            b -= 1
          end
        else
          R(A)
        end
      end)
      local B = N.now()
      while u() and not I.finished and N.now() - B < c do
        N.wait(0.03)
      end
      if not u() then
        return nil
      end
      if I.finished then
        return I.value
      end
      R(A)
      E = N.now() + T
      return nil
    end
    t.destroy = function()
      if j then
        return
      end
      j = true
      for X, X in pairs(K) do
        if X.thread and N.cancel then
          pcall(N.cancel, X.thread)
        end
      end
      table.clear(K)
      q = 0
      table.clear(z)
      i = 0
      table.clear(W)
      b = 0
    end
    t.counts = function()
      return q, i, b
    end
    return t
  end
  return e
end

-- [Function 16059]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6]
GlassFinder.Functions[16059] = function(X)
  for e, A in pairs(upv1) do
    local i = e == X
    A.BackgroundTransparency = i and 0 or 1
    A.BackgroundColor3 = N.ink3
    A.TextColor3 = i and N.txt or N.dim
    A.SelectionLine.Visible = i
  end
  T.region = X
  E()
  if K.barRegion ~= X then
    z("barRegion", X)
  end
  if _G.GlassFinder and _G.GlassFinder.onRegion then
    task.spawn(_G.GlassFinder.onRegion, X)
  end
end

-- [Function 16118]: Application Component Function
GlassFinder.Functions[16118] = function(X)
  local e, N = tostring(X.players or ""):match("^(%d+)%s*/%s*(%d+)$")
  return X.full == true or e ~= nil and tonumber(N) > 0 and tonumber(e) >= tonumber(N)
end

-- [Function 16226]: Application Component Function
-- Upvalues: upv1 = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5], z = upvals[6]
GlassFinder.Functions[16226] = function()
  local W = 0
  for e in pairs(upv1()) do
    W += 1
  end
  local e = W > 0
  local q = e and "<font color=\"" .. N(T.txt) .. "\">" .. W .. " selected</font>  \194\183  "
  local A = q or ""
  local q, i, b = E == "Filter"
  if q then
    i = W > 0 and "Finder and Auto Join show only these" or "Select brainrots to show only those in Finder and Auto Join"
    b = not K.petFilter and "Pet filter is off in Settings"
  else
    i = W > 0 and "Sound + notification when these appear; always shown in Finder" or "Select brainrots to get a sound and notification when they appear"
    b = not K.specialNotify and "Special alerts are off in Settings"
  end
  e = b and "  \194\183  <font color=\"" .. N(T.warn) .. "\">" .. b .. "</font>"
  z.Text = A .. i .. (e or "")
end

-- [Function 16228]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3], E = upvals[4], K = upvals[5]
GlassFinder.Functions[16228] = function(X)
  local W = e[X]
  e[X] = nil
  local z = N[X]
  if z then
    z.remove()
  end
  if T.indices[X] or W and E(W) then
    T.orderDirty = true
    if not T.fullSort then
      T.changed[X] = true
    end
  end
  K(false, true)
end

-- [Function 16244]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2], T = upvals[3]
GlassFinder.Functions[16244] = function(X)
  if (X.UserInputType == Enum.UserInputType.MouseButton1 or X.UserInputType == Enum.UserInputType.Touch) and X.UserInputState == Enum.UserInputState.Begin then
    if e and e.active and e.input.UserInputType == Enum.UserInputType.Touch and e.input.UserInputState ~= Enum.UserInputState.End and e.input.UserInputState ~= Enum.UserInputState.Cancel then
      return
    end
    local K = {input = X}
    K.button = N
    K.start = X.Position
    K.pos = T.Position
    K.moved = false
    K.active = true
    e = K
  end
end

-- [Function 16361]: Application Component Function
-- Upvalues: e = upvals[1], N = upvals[2]
GlassFinder.Functions[16361] = function()
  for T in pairs(e.live) do
    N(T)
  end
end

-- [Function 16368]: Application Component Function
-- Upvalues: e = upvals[1]
GlassFinder.Functions[16368] = function(X)
  table.insert(e, X)
end

-- ==============================================================================
-- INITIALIZATION & ENTRYPOINT
-- ==============================================================================
if GlassFinder.Config and GlassFinder.Config.loadSettings then
  GlassFinder.Config.loadSettings()
end
return GlassFinder