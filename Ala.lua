local UNPACK=table.unpack or unpack
local function BYTES(t) return string.char(UNPACK(t)) end
local CONFIG={api=BYTES({104,116,116,112,115,58,47,47,111,112,105,117,109,97,117,116,104,46,120,121,122}),project=BYTES({112,114,106,95,50,102,54,53,99,54,48,97,57,53,102,98,57,97,54,52}),brand=BYTES({79,112,105,117,109})}
local BRAND=CONFIG.brand
local USER_KEY=select(1,...) if type(USER_KEY)~="string" or USER_KEY=="" then error('no key found. Paste your key between the brackets at the end of the loadstring line.',0) end USER_KEY=(OPM-VA35-2XJV-26MC)
(USER_KEY)
local UNPACK = table.unpack or unpack
local DEFAULT_ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local B64 = {}
local function setAlphabet(alphabet)
for byteValue in pairs(B64) do B64[byteValue] = nil end
for alphabetIndex = 1, #alphabet do
B64[string.byte(alphabet, alphabetIndex)] = alphabetIndex - 1
end
end
setAlphabet(DEFAULT_ALPHABET)
local function decode(chunks, key, expectedLength, expectedChecksum)
local data = table.concat(chunks)
local keyLen = #key
if keyLen == 0 then return nil, "missing decryption key" end
if #data == 0 or #data % 4 ~= 0 then return nil, "corrupt payload" end
local floor, char, byte = math.floor, string.char, string.byte
local out, block, filled, position, sum = {}, {}, 0, 0, 0
local full = #data - (#data % 4)
local index = 1
while index <= full do
local byteA, byteB, byteC, byteD = byte(data, index, index + 3)
if byteA == 61 or byteB == 61 then return nil, "corrupt payload" end
local highA, highB = B64[byteA], B64[byteB]
local lowC = byteC and byteC ~= 61 and B64[byteC] or nil
local lowD = byteD and byteD ~= 61 and B64[byteD] or nil
if not highA or not highB then return nil, "corrupt payload" end
if (byteC ~= 61 and byteC ~= nil and lowC == nil) or (byteD ~= 61 and byteD ~= nil and lowD == nil) then return nil, "corrupt payload" end
if (not lowC and lowD) or ((not lowC or not lowD) and index + 4 <= full) then return nil, "corrupt payload" end
local value1 = highA * 4 + floor(highB / 16)
position = position + 1
local key1 = key[(position - 1) % keyLen + 1] + floor((position - 1) / keyLen) % 256
local out1 = (value1 - key1) % 256
sum = (sum * 31 + out1) % 4294967296
filled = filled + 1
block[filled] = out1
if filled >= 4096 then out[#out + 1] = char(UNPACK(block, 1, filled)); filled = 0 end
if lowC then
local value2 = (highB % 16) * 16 + floor(lowC / 4)
position = position + 1
local key2 = key[(position - 1) % keyLen + 1] + floor((position - 1) / keyLen) % 256
local out2 = (value2 - key2) % 256
sum = (sum * 31 + out2) % 4294967296
filled = filled + 1
block[filled] = out2
if filled >= 4096 then out[#out + 1] = char(UNPACK(block, 1, filled)); filled = 0 end
end
if lowD then
local value3 = (lowC % 4) * 64 + lowD
position = position + 1
local key3 = key[(position - 1) % keyLen + 1] + floor((position - 1) / keyLen) % 256
local out3 = (value3 - key3) % 256
sum = (sum * 31 + out3) % 4294967296
filled = filled + 1
block[filled] = out3
if filled >= 4096 then out[#out + 1] = char(UNPACK(block, 1, filled)); filled = 0 end
end
index = index + 4
end
if filled > 0 then out[#out + 1] = char(UNPACK(block, 1, filled)) end
local text = table.concat(out)
if expectedLength and #text ~= expectedLength then
return nil, "payload length mismatch (" .. #text .. " vs " .. expectedLength .. ")"
end
if expectedChecksum and sum ~= expectedChecksum then
return nil, "payload checksum mismatch"
end
return text
end
 
 
 
local function streamReader(chunks, key, expectedLength, expectedChecksum)
local data = table.concat(chunks)
local keyLen = #key
if keyLen == 0 or #data == 0 or #data % 4 ~= 0 then return nil end
local floor, char, byte, sub = math.floor, string.char, string.byte, string.sub
local cursor, position, produced, sum = 1, 0, 0, 0
local pending, block, filled = "", {}, 0
local full = #data - (#data % 4)
local valid, eof, decoyAtStart, decoyAtEnd = true, false, true, false
local lastByte = 10
local function decryptMore()
if eof then return end
while filled < 2048 and cursor <= full do
local byteA, byteB, byteC, byteD = byte(data, cursor, cursor + 3)
if byteA == 61 or byteB == 61 then valid, eof = false, true return end
local highA, highB = B64[byteA], B64[byteB]
local lowC = byteC and byteC ~= 61 and B64[byteC] or nil
local lowD = byteD and byteD ~= 61 and B64[byteD] or nil
if not highA or not highB then valid, eof = false, true return end
if (byteC ~= 61 and byteC ~= nil and lowC == nil) or (byteD ~= 61 and byteD ~= nil and lowD == nil) then valid, eof = false, true return end
if (not lowC and lowD) or ((not lowC or lowD == nil) and cursor + 4 <= full) then valid, eof = false, true return end
local values = { highA * 4 + floor(highB / 16) }
if lowC then values[#values + 1] = (highB % 16) * 16 + floor(lowC / 4) end
if lowD then values[#values + 1] = (lowC % 4) * 64 + lowD end
for _, value in ipairs(values) do
position = position + 1
local mask = key[(position - 1) % keyLen + 1] + floor((position - 1) / keyLen) % 256
local outByte = (value - mask) % 256
sum = (sum * 31 + outByte) % 4294967296
produced = produced + 1
filled = filled + 1
block[filled] = outByte
lastByte = outByte
if filled >= 2048 then break end
end
cursor = cursor + 4
end
if filled > 0 then
pending = pending .. char(UNPACK(block, 1, filled))
for index = 1, filled do block[index] = nil end
filled = 0
end
if cursor > full then eof = true end
end
local function decoyPiece(index)
local seed = (sum * 31 + index * 17 + (key[1] or 0)) % 2147483647
return string.format("\n--[[\nlocal sealed%d=\"%s\" OPIUM1 v=1 t=fake l=%d c=%d n=1 s=0\nreturn sealed%d\n]]\n",
index, tostring(seed), seed % 4096, seed, index)
end
decryptMore()
local function nextPiece()
if not valid then return nil end
if decoyAtStart then
decoyAtStart = false
decoyAtEnd = true
return decoyPiece(1)
end
repeat
local cut = string.find(pending, "\n", 1, true)
if cut then
local piece = sub(pending, 1, cut)
pending = sub(pending, cut + 1)
return piece
end
if eof then
if pending ~= "" then
local piece = pending
pending = ""
return piece
end
if decoyAtEnd then
decoyAtEnd = false
return (lastByte == 10 and "" or "\n") .. decoyPiece(2)
end
if not valid or (expectedLength and produced ~= expectedLength)
or (expectedChecksum and sum ~= expectedChecksum) then return nil end
data, block, pending = nil, nil, nil
return nil
end
decryptMore()
until not valid or eof or string.find(pending, "\n", 1, true) ~= nil
end
return nextPiece
end
local NATIVE_LOAD = load
local NATIVE_LOADSTRING = loadstring
local NATIVE_ENV = getfenv and getfenv() or _ENV
local NATIVE_STRING = string
local NATIVE_TABLE = table
local NATIVE_MATH = math
local NATIVE_BIT32 = bit32
local function digestToken(text, salt)
local value = salt
for textIndex = 1, #text do
value = (value * 131 + string.byte(text, textIndex)) % 2147483647
end
return value
end
 
 
local DELTA = false
pcall(function()
local name = identifyexecutor and identifyexecutor()
if type(name) == "string" and name:lower():find("delta", 1, true) then DELTA = true end
end)
local function checkValue(probe, ...)
local ok, result = pcall(probe, ...)
return ok and result ~= false
end
 
 
 
local GUARD_ACC = digestToken("opium-chain", 131)
local function guardStage(tag)
GUARD_ACC = (GUARD_ACC * 31 + (tag * 1009) % 2147483647) % 2147483647
return GUARD_ACC
end
local function guardIntact(expected)
if DELTA then return true end
return rawequal(GUARD_ACC, expected)
end
local function runtimeIntact()
 
 
if decode({ "Wm+V" }, { 17, 33, 65 }, 3, 72655) ~= "INT" then return false end
if decode({ "Va8=" }, { 6, 100, 215 }, 2, 2524) ~= "OK" then return false end
if decode({ "A===" }, { 17 }) ~= nil then return false end
if B64[string.byte("A")] ~= 0 or B64[string.byte("/")] ~= 63 then return false end
local reader = streamReader({ "Wm+V" }, { 17, 33, 65 }, 3, 72655)
if not reader then return false end
local pieces, guard = {}, 0
repeat
local piece = reader()
if piece then
guard = guard + 1
if guard > 8 then return false end
pieces[#pieces + 1] = piece
end
until piece == nil
if table.concat(pieces):find("INT", 1, true) == nil then return false end
pieces = nil
return bit32.bxor(165, 90) == 255
and string.byte(string.char(0)) == 0
and string.byte(string.char(255)) == 255
and string.sub("opium", 1, 2) == "op"
end
 
 
 
local function executionIntact(lengthValue, checksumValue)
if type(bit32) ~= "table" or type(bit32.bxor) ~= "function" then return false end
if type(string.char) ~= "function" or type(string.byte) ~= "function" or type(string.sub) ~= "function" then return false end
if type(table) ~= "table" or type(table.concat) ~= "function" then return false end
if type(math) ~= "table" or type(math.floor) ~= "function" then return false end
if type(load) ~= "function" and type(loadstring) ~= "function" then return false end
if not runtimeIntact() then return false end
 
 
if NATIVE_LOAD then
if type(load) ~= "function" or not rawequal(NATIVE_LOAD, load) then return false end
elseif type(load) == "function" then
return false
end
if NATIVE_LOADSTRING then
if type(loadstring) ~= "function" or not rawequal(NATIVE_LOADSTRING, loadstring) then return false end
elseif type(loadstring) == "function" then
return false
end
if not rawequal(NATIVE_ENV, getfenv and getfenv() or _ENV) then return false end
if not rawequal(NATIVE_STRING, string) or not rawequal(NATIVE_TABLE, table) then return false end
if not rawequal(NATIVE_MATH, math) or not rawequal(NATIVE_BIT32, bit32) then return false end
if type(lengthValue) ~= "number" or type(checksumValue) ~= "number" then return false end
local token = tostring(lengthValue) .. ":" .. tostring(checksumValue)
local digest = digestToken(token, 7)
local reversed = 11
for textIndex = #token, 1, -1 do
reversed = (reversed * 131 + string.byte(token, textIndex)) % 2147483647
end
local salted = digestToken("opium-integrity-v2", 1009)
if digest <= 0 or reversed <= 0 or salted <= 0 then return false end
 
 
local inline = 7
for textIndex = 1, #token do
inline = (inline * 131 + string.byte(token, textIndex)) % 2147483647
end
if inline ~= digest then return false end
local environment = getfenv and getfenv() or _ENV
if type(environment) ~= "table" or type(environment.string) ~= "table" then return false end
if type(environment.bit32) ~= "table" then return false end
 
 
if type(debug) == "table" and type(debug.gethook) == "function" then
if debug.gethook() ~= nil then return false end
end
return true
end
 
local function assertExecutor()
if type(game) ~= "userdata" or type(game.PlaceId) ~= "number" or game.PlaceId <= 0 then
error("run this inside your executor while you are in a Roblox game, not in a plain Lua prompt", 0)
end
end
 
local LOCK_CODES = {
HWID_MISMATCH = true,
ACCOUNT_MISMATCH = true,
REVOKED = true,
EXPIRED = true,
BLACKLISTED = true,
}
 
local function showAccessUi(reason)
reason = tostring(reason)
pcall(function()
local sleep = (task and task.wait) or wait
local gui = Instance.new("ScreenGui")
gui.Name = "OpiumAccess"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 2147483647
local frame = Instance.new("Frame")
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.Position = UDim2.new(0.5, 0, 0.5, 0)
frame.Size = UDim2.new(0, 420, 0, 110)
frame.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
frame.BorderSizePixel = 0
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame
local label = Instance.new("TextLabel")
label.BackgroundTransparency = 1
label.Size = UDim2.new(1, -28, 1, -28)
label.Position = UDim2.new(0, 14, 0, 14)
label.Font = Enum.Font.GothamBold
label.TextColor3 = Color3.fromRGB(240, 238, 246)
label.TextSize = 18
label.TextWrapped = true
label.Text = reason
label.Parent = frame
frame.Parent = gui
gui.Parent = game:GetService("CoreGui")
sleep(2.5)
end)
end
local function kickPlayer(reason)
reason = tostring(reason)
showAccessUi(reason)
local kicked = pcall(function()
game:GetService("Players").LocalPlayer:Kick(reason)
end)
if not kicked then pcall(function() game:Shutdown() end) end
error(reason, 0)
end
local function collectHwid()
local candidates = {
function() return gethwid and gethwid() end,
function() return syn and syn.get_hwid and syn.get_hwid() end,
function() return hwid and tostring(hwid) end,
function() return fluxus and fluxus.hwid end,
function() return game:GetService("RbxAnalyticsService"):GetClientId() end,
}
for _, candidate in ipairs(candidates) do
local ok, value = pcall(candidate)
if ok and type(value) == "string" and #value > 0 then return value end
end
return "unknown-device"
end
 
 
 
local function collectAccount()
local okPlayers, players = pcall(function() return game:GetService("Players") end)
if not okPlayers or not players then return "" end
for _ = 1, 50 do
local ok, id = pcall(function()
local player = players.LocalPlayer
return player and player.UserId
end)
local number = ok and tonumber(id) or nil
if number and number > 0 then return tostring(math.floor(number)) end
if task and task.wait then task.wait(0.1) else wait(0.1) end
end
return ""
end
local function hashString(text, base)
local hashValue = 7
for textIndex = 1, #text do
hashValue = (hashValue * base + string.byte(text, textIndex)) % 2147483647
end
return string.format("%08x", hashValue)
end
local function identify()
local ok, name = pcall(function() return identifyexecutor and identifyexecutor() end)
if ok and type(name) == "string" and #name > 0 then return name end
return "unknown"
end
local function escapeParam(value)
return (tostring(value):gsub("[^%w%-%._~]", function(char)
return string.format("%%%02X", string.byte(char))
end))
end
local function httpGet(url)
local requestFn = (syn and syn.request) or (http and http.request) or http_request or request
if requestFn then
local ok, response = pcall(requestFn, { Url = url, Method = "GET" })
if ok and response then
local body = response.Body or response.body or response
if type(body) == "string" and #body > 0 then return body end
end
end
local ok, body = pcall(function() return game:HttpGet(url) end)
if ok and type(body) == "string" and #body > 0 then return body end
return nil
end
local function loadChunk(source, streamed)
local function reader(text)
local position = 1
local length = #text
return function()
if position > length then return nil end
local piece = string.sub(text, position, position + 2047)
position = position + 2048
return piece
end
end
local function compilerWorks(chunk)
return type(chunk) == "function" and select(2, pcall(chunk)) == 251
end
 
 
 
local loaderFn = NATIVE_LOAD or load
local legacyLoader = NATIVE_LOADSTRING or loadstring
local decoy = "local session={token=251} return session.token"
local decoyLines = { decoy }
for decoyIndex = 1, 32 do
decoyLines[#decoyLines + 1] = string.format("--[[%d:OPIUM1 v=1 t=fake l=%d c=%d n=1 s=0]]",
decoyIndex, decoyIndex * 251, decoyIndex * 1009)
end
local bigDecoy = table.concat(decoyLines, "\n")
if type(loaderFn) == "function" then
pcall(function() loaderFn(reader(bigDecoy), "=opium") end)
end
if type(legacyLoader) == "function" then
pcall(function() legacyLoader(bigDecoy, "=opium") end)
end
decoy, decoyLines, bigDecoy = nil, nil, nil
 
if type(loaderFn) == "function" then
local ok, probe = pcall(function()
return loaderFn(reader("return 251"), "=opium")
end)
if ok and compilerWorks(probe) then
local compiled, chunk, compileError = pcall(function()
return loaderFn(streamed or reader(source), "=opium")
end)
source, streamed = nil, nil
if compiled and chunk then return chunk end
return nil, "the script did not compile: " .. tostring(compiled and compileError or chunk)
end
end
local loader = legacyLoader or loaderFn
if type(loader) ~= "function" then
return nil, "this executor does not expose loadstring()"
end
local probe, probeError = loader("return 251", "=opium")
if not probe or not compilerWorks(probe) then
return nil, "the script loader failed its integrity check: " .. tostring(probeError)
end
local chunk, compileError = loader(source, "=opium")
source = nil
if not chunk then
return nil, "the script did not compile: " .. tostring(compileError)
end
return chunk
end
 
 
local function compilerIntact()
local plain = loadChunk("return 251")
if not plain or select(2, pcall(plain)) ~= 251 then return false end
if type(NATIVE_LOAD) == "function" then
local reader = streamReader({ "g4a1h5SwM1V4RQ==" }, { 17, 33, 65 }, 10, 1335587678)
if not reader then return false end
local streamed = loadChunk(nil, reader)
if not streamed or select(2, pcall(streamed)) ~= 251 then return false end
end
return true
end
local ENV_METATABLE = getmetatable and getmetatable(NATIVE_ENV) or nil
local function captureFingerprints() return true end
 
 
 
local function fingerprintsIntact()
return (getmetatable and getmetatable(NATIVE_ENV) or nil) == ENV_METATABLE
end
local NATIVE_GETHOOK = (type(debug) == "table" and type(debug.gethook) == "function") and debug.gethook or nil
local NATIVE_HOOKFUNCTION = type(hookfunction) == "function" and hookfunction or nil
local NATIVE_REPLACECLOSURE = type(replaceclosure) == "function" and replaceclosure or nil
local NATIVE_HOOKMETA = type(hookmetamethod) == "function" and hookmetamethod or nil
local NATIVE_GETBYTECODE = type(getscriptbytecode) == "function" and getscriptbytecode or nil
local NATIVE_DUMPSTRING = type(dumpstring) == "function" and dumpstring or nil
local NATIVE_STRING_DUMP = (type(string) == "table" and type(string.dump) == "function") and string.dump or nil
local NATIVE_WRITEFILE = type(writefile) == "function" and writefile or nil
local NATIVE_APPENDFILE = type(appendfile) == "function" and appendfile or nil
local NATIVE_READFILE = type(readfile) == "function" and readfile or nil
local NATIVE_SAVEINSTANCE = type(saveinstance) == "function" and saveinstance or nil
local NATIVE_GETMODULES = type(getloadedmodules) == "function" and getloadedmodules or nil
local function hostileIntact()
if NATIVE_GETHOOK and (type(debug) ~= "table" or not rawequal(debug.gethook, NATIVE_GETHOOK)) then return false end
if NATIVE_GETHOOK and debug.gethook() ~= nil then return false end
if NATIVE_HOOKFUNCTION and not rawequal(hookfunction, NATIVE_HOOKFUNCTION) then return false end
if NATIVE_REPLACECLOSURE and not rawequal(replaceclosure, NATIVE_REPLACECLOSURE) then return false end
if NATIVE_HOOKMETA and not rawequal(hookmetamethod, NATIVE_HOOKMETA) then return false end
if NATIVE_GETBYTECODE and not rawequal(getscriptbytecode, NATIVE_GETBYTECODE) then return false end
if NATIVE_DUMPSTRING and not rawequal(dumpstring, NATIVE_DUMPSTRING) then return false end
if NATIVE_STRING_DUMP and not rawequal(string.dump, NATIVE_STRING_DUMP) then return false end
if NATIVE_WRITEFILE and not rawequal(writefile, NATIVE_WRITEFILE) then return false end
if NATIVE_APPENDFILE and not rawequal(appendfile, NATIVE_APPENDFILE) then return false end
if NATIVE_READFILE and not rawequal(readfile, NATIVE_READFILE) then return false end
if NATIVE_SAVEINSTANCE and not rawequal(saveinstance, NATIVE_SAVEINSTANCE) then return false end
if NATIVE_GETMODULES and not rawequal(getloadedmodules, NATIVE_GETMODULES) then return false end
return true
end
local function structuralIntact()
if digestToken("opium-chain", 131) ~= 978533970 then return false end
local count = 0
for byteValue, sixBitValue in pairs(B64) do
count = count + 1
if type(byteValue) ~= "number" or type(sixBitValue) ~= "number" then return false end
if byteValue < 0 or byteValue > 255 or sixBitValue < 0 or sixBitValue > 63 then return false end
end
return count == 64
end
local ok, message = pcall(function()
guardStage(3)
if not DELTA and not checkValue(runtimeIntact) then error("loader integrity check failed", 0) end
guardStage(5)
if not DELTA and not checkValue(structuralIntact) then error("loader integrity check failed", 0) end
pcall(fingerprintsIntact)
guardStage(17)
assertExecutor()
pcall(hostileIntact)
local hwidSource = collectHwid()
local hwid = hashString(hwidSource, 131) .. hashString(hwidSource, 1000003)
local account = collectAccount()
local executor = identify()
local nonce = tostring(os.time()) .. tostring(math.floor(os.clock() * 1000))
local buyerProof = (type(EMBEDDED_BUYER) == "string") and EMBEDDED_BUYER or ""
 
 
 
 
 
local deliver = CONFIG.api .. "/api/v1/deliver?p=" .. escapeParam(CONFIG.project)
.. "&k=" .. escapeParam(USER_KEY)
.. (CONFIG.ffa and "&ffa=1" or "")
.. "&h=" .. hwid
.. "&u=" .. escapeParam(account)
.. "&e=" .. escapeParam(executor)
.. "&n=" .. escapeParam(nonce)
.. "&b=" .. escapeParam(buyerProof)
local gateUrl = CONFIG.api .. "/api/v1/gate?p=" .. escapeParam(CONFIG.project)
.. "&k=" .. escapeParam(USER_KEY)
.. "&h=" .. hwid
.. "&e=" .. escapeParam(executor)
.. "&b=" .. escapeParam(buyerProof)
 
 
 
local function foldTicket(value)
if type(value) ~= "string" then return nil end
local gateId, salt = value:match("^%s*(%x+)%s+(%x+)%s*$")
if not gateId or not salt then return nil end
local proof = hashString(gateId .. "|" .. salt .. "|" .. hwid, 131)
.. hashString(salt .. "|" .. hwid .. "|" .. gateId, 1000003)
.. hashString(hwid .. "|" .. gateId .. "|" .. salt, 33)
return deliver .. "&g=" .. gateId .. "&t=" .. proof .. "&v=2", proof
end
local url = deliver
local proofUsed = nil
local usedEmbedded = false
local folded, proof = foldTicket(EMBEDDED_GATE)
if folded then
url, proofUsed, usedEmbedded = folded, proof, true
else
local ticket = httpGet(gateUrl)
local fallback, foldedProof = foldTicket(ticket)
if fallback then url, proofUsed = fallback, foldedProof end
end
local payload = httpGet(url)
 
 
 
local parsed = nil
for attempt = 1, 2 do
local retryDelivery = false
local expiredEmbedded = usedEmbedded and attempt == 1
and type(payload) == "string" and payload:sub(1, 4) == "ERR "
if not expiredEmbedded then
if not payload then
error("could not reach " .. CONFIG.api .. ". Check your connection, then run the script again.", 0)
end
if payload:sub(1, 4) == "ERR " then
local code, text = payload:match("^ERR (%S+)%s*(.*)$")
local reason = text ~= nil and text ~= "" and text or ("request rejected (" .. tostring(code) .. ")")
 
 
if code == "SERVER_BUSY" or code == "RATE_LIMITED" then
if attempt == 2 then
error("licence server is busy. Press Get Script again in a few seconds.", 0)
end
retryDelivery = true
else
if code and LOCK_CODES[code] then kickPlayer(reason) end
showAccessUi(reason)
error(reason, 0)
end
end
if not retryDelivery then
local header, rest = payload:match("^(OPIUM1[^\n]*)\n(.-)$")
if not header then error("unexpected response from the licence server.", 0) end
local expectedLength = tonumber(header:match("l=(%d+)"))
local expectedChecksum = tonumber(header:match("c=(%d+)"))
local keyList = header:match("k=([%d,]+)")
local chunkCount = tonumber(header:match("n=(%d+)"))
if not expectedLength or not expectedChecksum or not keyList then
parsed = nil
end
local chunks = {}
if expectedLength and expectedChecksum and keyList and chunkCount and chunkCount >= 1 then
for line in rest:gmatch("[^\r\n]+") do
if #chunks >= chunkCount then break end
chunks[#chunks + 1] = line
end
end
if chunkCount and #chunks == chunkCount then
parsed = {
header = header,
expectedLength = expectedLength,
expectedChecksum = expectedChecksum,
keyList = keyList,
chunkCount = chunkCount,
chunks = chunks,
}
break
end
end
end
if attempt == 2 then
error("licence response was incomplete. Press Get Script again and run the fresh loader once.", 0)
end
local ticket = httpGet(gateUrl)
local fallback, foldedProof = foldTicket(ticket)
if not fallback then
error("licence response was incomplete. Press Get Script again and run the fresh loader once.", 0)
end
url, proofUsed = fallback, foldedProof
payload = httpGet(url)
end
if not parsed then
error("licence response was incomplete. Press Get Script again and run the fresh loader once.", 0)
end
local header = parsed.header
local expectedLength = parsed.expectedLength
local expectedChecksum = parsed.expectedChecksum
local keyList = parsed.keyList
local chunkCount = parsed.chunkCount
local chunks = parsed.chunks
if not DELTA and not checkValue(executionIntact, expectedLength, expectedChecksum) then
error("loader integrity check failed", 0)
end
guardStage(7)
local key = {}
for value in keyList:gmatch("%d+") do
key[#key + 1] = tonumber(value)
end
 
 
 
 
if proofUsed and header:match("m=2") then
for keyIndex = 1, #key do
local mask = tonumber(hashString(proofUsed .. "|" .. hwid .. "|" .. keyIndex, 131), 16) % 256
key[keyIndex] = (key[keyIndex] - mask) % 256
end
end
if not DELTA and not checkValue(compilerIntact) then error("loader integrity check failed", 0) end
guardStage(11)
 
 
 
local envelopeAlphabet = header:match("a=([%w%+%/]+)")
if envelopeAlphabet and #envelopeAlphabet == 64 then setAlphabet(envelopeAlphabet) end
if not DELTA and not checkValue(structuralIntact) then error("loader integrity check failed", 0) end
local streamed = (type(load) == "function") and streamReader(chunks, key, expectedLength, expectedChecksum) or nil
local chunk, loadError = streamed and loadChunk(nil, streamed) or nil, nil
if not chunk then
local source, decodeError = decode(chunks, key, expectedLength, expectedChecksum)
if not source then error("could not unpack the script: " .. tostring(decodeError), 0) end
chunk, loadError = loadChunk(source)
source = nil
end
if not chunk then
error(tostring(loadError), 0)
end
chunks, payload, rest, header, key, url, deliver, gateUrl = nil, nil, nil, nil, nil, nil, nil, nil
USER_KEY, hwidSource, hwid, account, executor, nonce, proofUsed = nil, nil, nil, nil, nil, nil, nil
buyerProof, keyList, proof, CONFIG = nil, nil, nil, nil
setAlphabet(DEFAULT_ALPHABET)
if not DELTA and not checkValue(executionIntact, expectedLength, expectedChecksum) then error("loader integrity check failed", 0) end
guardStage(13)
if not guardIntact(507206300) then error("loader integrity check failed", 0) end
pcall(hostileIntact)
local ran, runError = pcall(chunk)
if not ran then
error(tostring(runError), 0)
end
end)
if not ok then
pcall(function() if showAccessUi then showAccessUi(message) end end)
print("")
print("  " .. BRAND .. "  |  the script did not start")
print("  " .. tostring(message):gsub("\n", "\n  "))
print("")
end