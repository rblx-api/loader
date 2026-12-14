local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")

local function environment()
    if type(getgenv) == "function" then
        local ok, result = pcall(getgenv)
        if ok and type(result) == "table" then return result end
    end
    return _G
end

local ENV = environment()
ENV.OrvynKey = ENV.OrvynKey or "ORVYN-477WV-VL59L-BRUEB-T4AB2"
local SITE_URL = "https://orvynauth.shop"
local SCRIPT_ID = "6f2f33bfad76be6d16d5360ee8cda887"
local PLACE_ID = 0
local MAX_ROWS = 150
local DEFAULT_INTERVAL = 1
local MIN_INTERVAL, MAX_INTERVAL = 1, 60

local THEME = {
    bg = Color3.fromRGB(8, 5, 6),
    panel = Color3.fromRGB(20, 8, 10),
    panelAlt = Color3.fromRGB(36, 11, 14),
    stroke = Color3.fromRGB(78, 19, 24),
    text = Color3.fromRGB(248, 240, 240),
    muted = Color3.fromRGB(168, 126, 130),
    accent = Color3.fromRGB(210, 26, 36),
    good = Color3.fromRGB(120, 230, 155),
    warn = Color3.fromRGB(255, 158, 120),
    bad = Color3.fromRGB(255, 36, 36)
}

local function keyValue()
    local value = ENV.OrvynKey or ENV.orvynKey
    if type(value) ~= "string" or value == "" then
        value = type(script_key) == "string" and script_key or nil
    end
    if type(value) ~= "string" then return nil end
    value = value:match("^%s*(.-)%s*$")
    return value ~= "" and value or nil
end

local function feedBase()
    local key = keyValue()
    local base = SITE_URL .. "/feed/" .. SCRIPT_ID
    if key then base = base .. "/" .. HttpService:UrlEncode(key) end
    return base
end

local function requestFunction()
    if type(syn) == "table" and type(syn.request) == "function" then return syn.request end
    if type(http) == "table" and type(http.request) == "function" then return http.request end
    if type(http_request) == "function" then return http_request end
    if type(request) == "function" then return request end
    if type(fluxus) == "table" and type(fluxus.request) == "function" then return fluxus.request end
    if type(krnl) == "table" and type(krnl.request) == "function" then return krnl.request end
    return nil
end

local function requestJson(url, method)
    local fn = requestFunction()
    if not fn then
        error("No HTTP request function. This requires an HTTP-capable client; Roblox Studio LocalScripts cannot POST to this feed directly.", 0)
    end

    local options = {
        Url = url,
        Method = method,
        Headers = { ["Accept"] = "application/json" }
    }
    if method == "POST" then
        options.Headers["Content-Type"] = "application/json"
        options.Body = "{}"
    end

    local ok, response = pcall(fn, options)
    if not ok then error("HTTP request exception: " .. tostring(response), 0) end
    if type(response) ~= "table" then error("HTTP request returned no response table.", 0) end

    local status = tonumber(response.StatusCode or response.Status or response.status or response.status_code)
    local raw = response.Body or response.body or response.ResponseBody or response.response
    local data
    if type(raw) == "table" then
        data = raw
    elseif type(raw) == "string" and raw ~= "" then
        local decodedOk, decoded = pcall(function() return HttpService:JSONDecode(raw) end)
        if decodedOk then data = decoded end
    end
    if not status and response.Success == false then status = 500 end
    if status and (status < 200 or status >= 300) then
        local message = type(data) == "table" and (data.message or data.error or data.code) or nil
        error("Feed HTTP " .. tostring(status) .. (message and (": " .. tostring(message)) or ""), 0)
    end
    if type(data) ~= "table" then
        local preview = type(raw) == "string" and raw:sub(1, 100):gsub("[%c]", " ") or "empty body"
        error("Expected JSON response; got: " .. preview, 0)
    end
    return data
end

local PREFIX = "ox1."
local ALPHABET = "QwErTyUiOpAsDfGhJkLzXcVbNmqWeRtYuIoPaSdFgHjKlZxCvBnM0123456789-_"
local INDEX = {}
for i = 1, #ALPHABET do INDEX[ALPHABET:sub(i, i)] = i - 1 end
local BIT = bit32 or bit

local function looksLikeJobId(value)
    if type(value) ~= "string" or #value ~= 36 then return false end
    return value:match("^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") ~= nil
end

local function decodeCustom64(data)
    if type(data) ~= "string" or #data == 0 or #data % 4 == 1 then return nil end
    local result = {}
    for offset = 1, #data, 4 do
        local v1 = INDEX[data:sub(offset, offset)]
        local v2 = INDEX[data:sub(offset + 1, offset + 1)]
        local v3 = INDEX[data:sub(offset + 2, offset + 2)]
        local v4 = INDEX[data:sub(offset + 3, offset + 3)]
        if not v1 or not v2 then return nil end
        local n = v1 * 262144 + v2 * 4096 + (v3 or 0) * 64 + (v4 or 0)
        result[#result + 1] = math.floor(n / 65536) % 256
        if v3 ~= nil then result[#result + 1] = math.floor(n / 256) % 256 end
        if v4 ~= nil then result[#result + 1] = n % 256 end
    end
    return result
end

local function tryDecodeJob(token, xorKey)
    if looksLikeJobId(token) then return token end
    if not BIT or type(token) ~= "string" or token:sub(1, #PREFIX) ~= PREFIX then return nil end
    if type(xorKey) ~= "string" or #xorKey ~= 32 or not xorKey:match("^%x+$") then return nil end

    local key = {}
    for i = 1, 16 do
        key[i] = tonumber(xorKey:sub(2 * i - 1, 2 * i), 16)
    end
    local framed = decodeCustom64(token:sub(#PREFIX + 1))
    if not framed or #framed ~= 37 then return nil end

    local bytes, sum, count = {}, 0, #framed - 1
    for i = 0, count - 1 do
        local c = framed[i + 1]
        local shift = (i + key[2]) % 8
        local rotated = shift == 0 and c or BIT.band(
            BIT.bor(BIT.rshift(c, shift), BIT.lshift(c, 8 - shift)), 255
        )
        local a = key[(i * 5 + key[1]) % 16 + 1]
        local b = key[(i + 7) % 16 + 1]
        local byte = BIT.bxor(rotated, (a + i * 37 + b) % 256)
        sum = (sum + byte * (i + 1)) % 256
        bytes[#bytes + 1] = string.char(byte)
    end
    local checksum = BIT.bxor(sum, key[(count + 3) % 16 + 1])
    if checksum ~= framed[#framed] then return nil end
    local decoded = table.concat(bytes)
    return looksLikeJobId(decoded) and decoded or nil
end

local function decodeTree(node, xorKey, depth, visited)
    if type(node) ~= "table" or depth > 9 or visited[node] then return end
    visited[node] = true
    for k, v in pairs(node) do
        if (k == "jobId" or k == "job_id") and type(v) == "string" then
            local decoded = tryDecodeJob(v, xorKey)
            if decoded then node[k] = decoded end
        elseif type(v) == "table" then
            decodeTree(v, xorKey, depth + 1, visited)
        end
    end
end

local function fetchOnce()
    local base = feedBase()
    local ticket = requestJson(base .. "/ticket", "POST")
    if ticket.ok == false then error(tostring(ticket.message or ticket.error or "Ticket rejected"), 0) end
    local id = ticket.id or ticket.ticketId or ticket.ticket
    if type(id) ~= "string" or id == "" then
        error("Ticket response is missing an id. The custom feed API may have changed.", 0)
    end

    local payload = requestJson(base .. "/snapshot?id=" .. HttpService:UrlEncode(id), "GET")
    if payload.ok == false then error(tostring(payload.message or payload.error or "Snapshot rejected"), 0) end
    local items = payload.items or (type(payload.data) == "table" and payload.data.items)
    if type(items) ~= "table" then
        error("Snapshot JSON has no 'items' table. The custom feed API may have changed.", 0)
    end
    local xorKey = ticket.xorKey or ticket.xor_key
    decodeTree(items, xorKey, 0, {})
    local keys = payload.keys
    for i, entry in ipairs(items) do
        if type(entry) == "string" then
            items[i] = { message = entry }
            entry = items[i]
        end
        if type(entry) == "table" and type(keys) == "table" and type(keys[i]) == "string" then
            entry.__feedKey = keys[i]
        end
    end
    return items, ticket
end

local function collectItems(payload)
    local out, visited = {}, {}
    local function visit(node, depth)
        if depth > 7 or type(node) ~= "table" or visited[node] then return end
        visited[node] = true
        if node.jobId ~= nil or node.job_id ~= nil or node.petName ~= nil
            or node.name ~= nil or node.message ~= nil or node.code ~= nil then
            out[#out + 1] = node
            return
        end
        for key, value in pairs(node) do
            if type(value) == "table" and (type(key) == "number"
                or key == "items" or key == "pets" or key == "logs" or key == "data"
                or key == "result" or key == "events" or key == "records") then
                visit(value, depth + 1)
            end
        end
    end
    visit(payload, 0)
    return out
end

local function jobOf(item)
    local value = item.jobId or item.job_id
    return type(value) == "string" and value ~= "" and value or nil
end
local function titleOf(item)
    return tostring(item.petName or item.name or item.code or item.message or "Log entry")
end
local function moneyText(value)
    if value == nil then return nil end
    local number = tonumber(value)
    if not number then return tostring(value) end
    local negative = number < 0
    number = math.abs(number)
    local suffix = ""
    if number >= 1e12 then number, suffix = number / 1e12, "T"
    elseif number >= 1e9 then number, suffix = number / 1e9, "B"
    elseif number >= 1e6 then number, suffix = number / 1e6, "M"
    elseif number >= 1e3 then number, suffix = number / 1e3, "K" end
    local digits = number >= 100 and "%.0f" or (number >= 10 and "%.1f" or "%.2f")
    local s = string.format(digits, number):gsub("(%..-)0+$", "%1"):gsub("%.$", "")
    return (negative and "-$" or "$") .. s .. suffix
end
local function timeText(value)
    if value == nil or value == "" then return "now" end
    local n = tonumber(value)
    if n then
        if n > 1e12 then n = n / 1000 end
        local ok, result = pcall(os.date, "%H:%M:%S", math.floor(n))
        if ok and type(result) == "string" then return result end
    end
    local s = tostring(value)
    return #s > 24 and (s:sub(1, 24) .. "...") or s
end
local function identityOf(item)
    if type(item.__feedKey) == "string" and item.__feedKey ~= "" then
        return "k:" .. item.__feedKey
    end
    return table.concat({jobOf(item) or "", titleOf(item),
        tostring(item.timestamp or item.at or ""), tostring(item.value or "")}, "|")
end
local function copyText(s)
    local fn = setclipboard or toclipboard
    if not fn and type(syn) == "table" then fn = syn.write_clipboard end
    return type(fn) == "function" and pcall(fn, tostring(s))
end

local player = Players.LocalPlayer
if not player then error("Run this as a client-side script after LocalPlayer exists.", 0) end
local playerGui = player:WaitForChild("PlayerGui")
for _, name in ipairs({"OrbitClient", "OrvynClient", "OrvynFeedClient"}) do
    local existing = playerGui:FindFirstChild(name)
    if existing then existing:Destroy() end
end

local connections = {}
local running, alive, busy, primed = true, true, false, false
local function connect(signal, callback)
    local connection = signal:Connect(callback)
    connections[#connections + 1] = connection
    return connection
end

local function new(class, properties, parent)
    local instance = Instance.new(class)
    for k, v in pairs(properties) do instance[k] = v end
    if parent then instance.Parent = parent end
    return instance
end
local function round(parent, pixels)
    new("UICorner", { CornerRadius = UDim.new(0, pixels or 9) }, parent)
end
local function stroke(parent, color, alpha)
    new("UIStroke", { Color = color or THEME.stroke, Thickness = 1,
        Transparency = alpha or 0 }, parent)
end
local function label(parent, text, x, y, w, h, size, color, bold, alignment)
    return new("TextLabel", {
        Position = UDim2.new(0, x, 0, y), Size = UDim2.new(1, w, 0, h),
        BackgroundTransparency = 1, Text = text, Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham,
        TextColor3 = color or THEME.text, TextSize = size or 11,
        TextXAlignment = alignment or Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd
    }, parent)
end
local function button(parent, name, text, pos, size, color, fontsize)
    local b = new("TextButton", {
        Name = name, Position = pos, Size = size, BackgroundColor3 = color or THEME.panel,
        BorderSizePixel = 0, AutoButtonColor = false, Font = Enum.Font.GothamBold,
        Text = text, TextColor3 = THEME.muted, TextSize = fontsize or 10
    }, parent)
    round(b, 8)
    return b
end

local gui = new("ScreenGui", {Name="OrvynClient", ResetOnSpawn=false,
    IgnoreGuiInset=true, ZIndexBehavior=Enum.ZIndexBehavior.Sibling}, playerGui)
local main = new("Frame", {Name="Window", AnchorPoint=Vector2.new(0.5, 0.5),
    Size=UDim2.fromOffset(480, 560), Position=UDim2.fromScale(0.5, 0.5),
    BackgroundColor3=THEME.bg, BorderSizePixel=0}, gui)
round(main, 18)
stroke(main, THEME.stroke, 0.25)
new("UIPadding", {PaddingTop=UDim.new(0,14), PaddingBottom=UDim.new(0,14),
    PaddingLeft=UDim.new(0,14), PaddingRight=UDim.new(0,14)}, main)

local scale = new("UIScale", {Scale=1}, main)
local function fitScreen()
    local camera = workspace.CurrentCamera
    local view = camera and camera.ViewportSize or Vector2.new(480, 700)
    scale.Scale = math.min(1, math.max(0.48, (view.X - 16) / 480),
        math.max(0.48, (view.Y - 16) / 560))
end
fitScreen()
connect(workspace:GetPropertyChangedSignal("CurrentCamera"), fitScreen)
if workspace.CurrentCamera then
    connect(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), fitScreen)
end

new("ImageLabel", { Name="Logo", BackgroundTransparency=1, Size=UDim2.fromScale(1,1),
    Image="rbxassetid://91426718603396", ImageTransparency=0.91,
    ScaleType=Enum.ScaleType.Crop}, main)
local header = new("Frame", {Name="Header", Size=UDim2.new(1,0,0,48),
    BackgroundTransparency=1}, main)
local avatar = new("ImageLabel", {Name="Avatar", Size=UDim2.fromOffset(40,40),
    BackgroundColor3=THEME.panel, Image="rbxassetid://91426718603396",
    ScaleType=Enum.ScaleType.Crop}, header)
round(avatar,12)
stroke(avatar)
label(header, "ORVYN", 50, 2, -164, 20, 17, THEME.text, true)
label(header, "STEAL AN EGG  ·  LIVE PET FEED", 50, 22, -164, 14, 10, THEME.muted)

local statusPill = new("Frame", {Position=UDim2.new(1,-150,0,8),
    Size=UDim2.fromOffset(92,24), BackgroundColor3=THEME.panel, BorderSizePixel=0}, header)
new("UICorner", {CornerRadius=UDim.new(1,0)}, statusPill)
stroke(statusPill)
local statusDot = new("Frame", {Position=UDim2.fromOffset(10,8),
    Size=UDim2.fromOffset(8,8), BackgroundColor3=THEME.warn, BorderSizePixel=0}, statusPill)
new("UICorner", {CornerRadius=UDim.new(1,0)}, statusDot)
local statusLabel = label(statusPill, "CONNECTING", 22, 4, -26, 16, 9, THEME.warn, true)
local minimize = button(header, "Minimize", "-", UDim2.new(1,-54,0,10), UDim2.fromOffset(24,24))
local close = button(header, "Close", "x", UDim2.new(1,-26,0,10), UDim2.fromOffset(24,24))

local body = new("Frame", {Name="Body", Position=UDim2.fromOffset(0,56),
    Size=UDim2.new(1,0,1,-164), BackgroundTransparency=1}, main)
local controls = new("Frame", {Name="Hero", Size=UDim2.new(1,0,0,86),
    BackgroundColor3=Color3.fromRGB(52,11,15), BorderSizePixel=0}, body)
round(controls,14)
stroke(controls, THEME.accent,0.35)
new("UIGradient", {Color=ColorSequence.new({
    ColorSequenceKeypoint.new(0,Color3.fromRGB(104,18,25)),
    ColorSequenceKeypoint.new(1,Color3.fromRGB(32,8,10))})}, controls)
local power = new("Frame", {Position=UDim2.fromOffset(16,22), Size=UDim2.fromOffset(42,42),
    BackgroundColor3=THEME.accent, BorderSizePixel=0}, controls)
new("UICorner", {CornerRadius=UDim.new(1,0)}, power)
local powerRing = new("Frame", {Position=UDim2.new(0.5,-9,0.5,-7),
    Size=UDim2.fromOffset(18,18), BackgroundTransparency=1}, power)
new("UICorner", {CornerRadius=UDim.new(1,0)}, powerRing)
new("UIStroke", {Color=Color3.new(1,1,1),Thickness=2}, powerRing)
new("Frame", {Position=UDim2.new(0.5,-2,0.5,-12), Size=UDim2.fromOffset(4,11),
    BorderSizePixel=0, BackgroundColor3=Color3.new(1,1,1)}, power)
local heroTitle = label(controls,"WATCHING FOR NEW LOGS",70,14,-220,20,16,THEME.text,true)
local heroSubtitle = label(controls,"Direct teleport  ·  next new job",70,37,-220,16,11,
    Color3.fromRGB(244,177,177))
local startButton = button(controls,"StartStop","PAUSE",UDim2.new(1,-92,0,26),
    UDim2.fromOffset(74,32),Color3.fromRGB(28,10,12))
startButton.TextColor3 = THEME.warn
stroke(startButton)

local searchRow = new("Frame", {Name="SearchRow", Position=UDim2.fromOffset(0,94),
    Size=UDim2.new(1,0,0,34),BackgroundTransparency=1}, body)
local searchBox = new("TextBox", {Name="Search",Size=UDim2.new(1,-164,0,34),
    BackgroundColor3=THEME.panel,BorderSizePixel=0,ClearTextOnFocus=false,
    Font=Enum.Font.Gotham,PlaceholderText="Search pets, jobs...",
    PlaceholderColor3=THEME.muted, Text="",TextColor3=THEME.text,TextSize=12,
    TextXAlignment=Enum.TextXAlignment.Left}, searchRow)
round(searchBox,9)
stroke(searchBox)
new("UIPadding", {PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12)}, searchBox)
local reconnect = button(searchRow,"Reconnect","RECONNECT",UDim2.new(1,-156,0,0),
    UDim2.fromOffset(72,34),THEME.panel,8)
stroke(reconnect)
local clearTop = button(searchRow,"Clear","CLEAR",UDim2.new(1,-78,0,0),
    UDim2.fromOffset(72,34),THEME.panel,9)
stroke(clearTop)

local sectionRow = new("Frame", {Position=UDim2.fromOffset(0,136),
    Size=UDim2.new(1,0,0,18),BackgroundTransparency=1},body)
local subtitle = label(sectionRow,"0 entries  ·  ticketed",0,0,-100,18,10,THEME.muted,true)
local foundLabel = label(sectionRow,"",0,0,0,18,9,THEME.accent,true,
    Enum.TextXAlignment.Right)
foundLabel.Position = UDim2.new(1,-100,0,0)
foundLabel.Size = UDim2.fromOffset(100,18)

local scroll = new("ScrollingFrame", {Name="Entries",Position=UDim2.fromOffset(0,160),
    Size=UDim2.new(1,0,1,-160), BackgroundTransparency=1,BorderSizePixel=0,
    CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,
    ScrollBarThickness=4,ScrollBarImageColor3=Color3.fromRGB(120,30,36),
    ScrollingDirection=Enum.ScrollingDirection.Y},body)
new("UIPadding",{PaddingRight=UDim.new(0,6)},scroll)
new("UIListLayout",{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder},scroll)

local footer = new("Frame", {Name="Footer",Position=UDim2.new(0,0,1,-98),
    Size=UDim2.new(1,0,0,32),BackgroundTransparency=1},main)
local noticeLabel = label(footer,"Requesting a ticket...",0,0,-52,16,11,THEME.muted)
local intervalBox = new("TextBox",{Name="Interval",Position=UDim2.new(1,-32,0,-1),
    Size=UDim2.fromOffset(24,18),BackgroundColor3=THEME.panel,BorderSizePixel=0,
    ClearTextOnFocus=false,Font=Enum.Font.Gotham,Text="1",TextColor3=THEME.muted,
    TextSize=10},footer)
round(intervalBox,5)
label(footer,"s",0,-1,0,18,9,THEME.muted).Position=UDim2.new(1,-7,0,-1)
label(footer,"ORVYN  ·  ONE-TIME TICKETS",0,20,-52,12,9,Color3.fromRGB(110,78,82))

local nav = new("Frame",{Name="Nav",Position=UDim2.new(0,0,1,-58),
    Size=UDim2.new(1,0,0,44),BackgroundColor3=THEME.panel,BorderSizePixel=0},main)
round(nav,12)
stroke(nav,THEME.stroke,0.3)
new("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,
    HorizontalAlignment=Enum.HorizontalAlignment.Center,
    VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,2),
    SortOrder=Enum.SortOrder.LayoutOrder},nav)
local function navButton(title,order,active)
    local b=button(nav,title,title,UDim2.new(),UDim2.fromOffset(72,32),
        active and THEME.panelAlt or THEME.panel,8)
    b.LayoutOrder=order
    b.BackgroundTransparency=active and 0 or 1
    b.TextColor3=active and THEME.accent or THEME.muted
    return b
end
local navFeed=navButton("FEED",1,true)
local navJoin=navButton("AUTO JOIN",2,false)
local navPause=navButton("PAUSE",3,false)
local navClear=navButton("CLEAR",4,false)
local navCopy=navButton("COPY",5,false)
local navExit=navButton("EXIT",6,false)

local seen, rows, entryLog = {}, {}, {}
local count, sequence, failures = 0, 0, 0
local autoJoin, teleporting, expanded = false, false, true
local filterText = ""
local lastError = nil

local function status(s, color)
    if not alive then return end
    statusLabel.Text=s
    statusLabel.TextColor3=color
    statusDot.BackgroundColor3=color
end
local function notice(s, color)
    if not alive then return end
    noticeLabel.Text=tostring(s)
    noticeLabel.TextColor3=color or THEME.muted
end
local function updateSubtitle()
    subtitle.Text=string.format("%d %s  ·  %s",count,
        count==1 and "entry" or "entries",running and "live" or "paused")
end
local function interval()
    local n=tonumber(intervalBox.Text) or DEFAULT_INTERVAL
    return math.clamp(math.floor(n),MIN_INTERVAL,MAX_INTERVAL)
end
local function sameServer(job)
    return game.JobId~="" and game.JobId==job
end

local function joinJob(job,title)
    if not looksLikeJobId(job) then
        notice("JobId is encoded or invalid. Cannot join without a valid UUID.",THEME.warn)
        return false
    end
    if sameServer(job) then notice("You are already in this server.",THEME.warn) return false end
    if teleporting then notice("A teleport is already pending.",THEME.warn) return false end
    local place=PLACE_ID~=0 and PLACE_ID or game.PlaceId
    teleporting=true
    notice("Joining " .. tostring(title or "job") .. "...",THEME.accent)
    local ok,err=pcall(function()
        TeleportService:TeleportToPlaceInstance(place,job,player)
    end)
    if not ok then
        teleporting=false
        notice("Join call failed: " .. tostring(err),THEME.bad)
        return false
    end
    task.delay(10,function() teleporting=false end)
    return true
end
connect(TeleportService.TeleportInitFailed,function(_,result,message)
    teleporting=false
    notice("Teleport failed: " .. tostring(message or result),THEME.bad)
end)

local function setAutoJoin(enabled)
    autoJoin=enabled
    navJoin.Text=enabled and "JOINING ON" or "AUTO JOIN"
    navJoin.TextColor3=enabled and THEME.accent or THEME.muted
    if enabled then
        heroTitle.Text="AUTO JOIN ARMED"
        heroSubtitle.Text="Next new valid job  ·  direct teleport"
        notice("Auto join armed for the next new valid JobId.",THEME.accent)
    else
        if running then
            heroTitle.Text="WATCHING FOR NEW LOGS"
            heroSubtitle.Text="Direct teleport  ·  next new job"
        end
        notice("Auto join off.",THEME.muted)
    end
end

local function applyFilter()
    local query=string.lower(filterText)
    local matched=0
    for _,entry in ipairs(entryLog) do
        local haystack=string.lower((entry.name or "") .. " " ..
            (entry.job or "") .. " " .. (entry.value or ""))
        local visible=query=="" or haystack:find(query,1,true)~=nil
        if entry.row then entry.row.Visible=visible end
        if visible then matched=matched+1 end
    end
    foundLabel.Text=query=="" and "" or (tostring(matched) .. " FOUND")
end

local function addRow(item)
    local id=identityOf(item)
    if seen[id] then return false end
    seen[id]=true
    count=count+1
    sequence=sequence+1
    local job=jobOf(item)
    local title=titleOf(item)
    local price=moneyText(item.value)
    local when=timeText(item.timestamp or item.at)
    local iconId=tostring(item.iconId or "")
    iconId=iconId:match("^rbxassetid://(%d+)$") or iconId:match("^(%d+)$")
    local validJob=looksLikeJobId(job)

    local row=new("Frame",{Name="Entry",Size=UDim2.new(1,-4,0,78),
        BackgroundColor3=THEME.panel,BorderSizePixel=0,ClipsDescendants=true,
        LayoutOrder=-sequence},scroll)
    round(row,10)
    stroke(row,THEME.stroke,0.4)
    new("Frame",{Size=UDim2.new(0,3,1,0),BackgroundColor3=THEME.accent,
        BorderSizePixel=0},row)
    local thumb=new("Frame",{Position=UDim2.fromOffset(12,17),Size=UDim2.fromOffset(44,44),
        BackgroundColor3=THEME.panelAlt,BorderSizePixel=0},row)
    round(thumb,10)
    new("ImageLabel",{Name="PetIcon",Position=UDim2.fromOffset(2,2),
        Size=UDim2.new(1,-4,1,-4),BackgroundTransparency=1,
        Image=iconId and ("rbxassetid://" .. iconId) or "",
        ScaleType=Enum.ScaleType.Fit},thumb)
    label(row,title,68,8,-166,18,14,THEME.text,true)
    label(row,price or "no value",68,28,-166,16,12,price and THEME.good or THEME.muted,true)
    local detail=job and (validJob and ("job "..job) or ("encoded "..job)) or "job unavailable"
    if item.executor then detail=detail .. "  ·  " .. tostring(item.executor) end
    if item.ok==false then detail=detail .. "  ·  failed" end
    label(row,detail,68,49,-166,15,10,THEME.muted)
    local timeLabel=label(row,when,0,8,0,14,9,THEME.muted,false,Enum.TextXAlignment.Right)
    timeLabel.Position=UDim2.new(1,-96,0,8)
    timeLabel.Size=UDim2.fromOffset(78,14)

    if job then
        local join=button(row,"JoinJob",validJob and "JOIN" or "LOCKED",
            UDim2.new(1,-80,0,27),UDim2.fromOffset(66,27),
            validJob and THEME.accent or THEME.panelAlt,9)
        join.TextColor3=validJob and Color3.new(1,1,1) or THEME.muted
        join.MouseButton1Click:Connect(function()
            if validJob then joinJob(job,title)
            else notice("Cannot join: ox1 JobId decoder could not verify a UUID.",THEME.warn) end
        end)
        local copy=button(row,"CopyJob","COPY",UDim2.new(1,-80,0,58),
            UDim2.fromOffset(66,16),THEME.panelAlt,8)
        stroke(copy)
        copy.MouseButton1Click:Connect(function()
            notice(copyText(job) and "Copied JobId/token." or
                "No clipboard function available.",THEME.muted)
        end)
    end

    rows[#rows+1]=row
    entryLog[#entryLog+1]={row=row,name=title,job=job,value=price,when=when}
    while #rows>MAX_ROWS do
        local old=table.remove(rows,1)
        if old then old:Destroy() end
        table.remove(entryLog,1)
        count=count-1
    end
    applyFilter()
    updateSubtitle()
    return true
end

local function clearRows()
    for _,row in ipairs(rows) do row:Destroy() end
    rows,entryLog={},{}
    count,sequence=0,0
    filterText=""
    searchBox.Text=""
    foundLabel.Text=""
    updateSubtitle()
    notice("Cleared.",THEME.muted)
end

local function pollOnce()
    if busy or not running or not alive then return end
    busy=true
    local ok,items,ticket=pcall(fetchOnce)
    if ok then
        local handled,err=pcall(function()
            failures=0
            lastError=nil
            local entries=collectItems(items)
            local firstLoad=not primed
            primed=true
            local fresh={}
            local added=0
            for _,item in ipairs(entries) do
                if type(item)=="table" and addRow(item) then
                    added=added+1
                    if not firstLoad then fresh[#fresh+1]=item end
                end
            end
            if running then
                status(ticket.ffa and "LIVE - FFA" or "LIVE",THEME.good)
                if firstLoad then
                    notice(added>0 and ("Loaded "..added.." entries. Watching for new ones...")
                        or "Feed returned no entries yet.",THEME.muted)
                elseif added>0 then
                    notice("+"..added.." new "..(added==1 and "entry" or "entries"),THEME.text)
                elseif #entries==0 then
                    notice("Feed returned no entries yet.",THEME.muted)
                end
            end
            if autoJoin and #fresh>0 then
                local target,targetTitle
                for _,item in ipairs(fresh) do
                    local candidate=jobOf(item)
                    if looksLikeJobId(candidate) and not sameServer(candidate) then
                        target,targetTitle=candidate,titleOf(item)
                        break
                    end
                end
                if target then
                    setAutoJoin(false)
                    joinJob(target,targetTitle)
                else
                    notice("New entry lacks a verified joinable JobId; still watching.",THEME.warn)
                end
            end
        end)
        if not handled then ok=false items=err end
    end
    if not ok and alive then
        failures=failures+1
        lastError=tostring(items)
        if running then
            status(failures>=3 and "ERROR" or "WAITING",
                failures>=3 and THEME.bad or THEME.warn)
            notice(lastError, failures>=3 and THEME.bad or THEME.warn)
        end
    end
    busy=false
end

local function toggleRunning()
    running=not running
    startButton.Text=running and "PAUSE" or "RESUME"
    startButton.TextColor3=running and THEME.warn or THEME.good
    navPause.Text=running and "PAUSE" or "RESUME"
    if running then
        status("CONNECTING",THEME.warn)
        heroTitle.Text=autoJoin and "AUTO JOIN ARMED" or "WATCHING FOR NEW LOGS"
        heroSubtitle.Text=autoJoin and "Next new valid job  ·  direct teleport" or
            "Direct teleport  ·  next new job"
        notice("Resuming...",THEME.muted)
        task.spawn(pollOnce)
    else
        status("PAUSED",THEME.muted)
        heroTitle.Text="FEED PAUSED"
        heroSubtitle.Text="No new tickets requested"
        notice("Paused.",THEME.muted)
    end
    updateSubtitle()
end
local function reconnectNow()
    failures=0
    if not running then toggleRunning() return end
    status("CONNECTING",THEME.warn)
    notice("Requesting a fresh one-time ticket...",THEME.muted)
    task.spawn(pollOnce)
end
local function copyAll()
    if #entryLog==0 then notice("Nothing to copy yet.",THEME.warn) return end
    local lines={}
    for _,entry in ipairs(entryLog) do
        lines[#lines+1]=entry.name .. (entry.value and ("  "..entry.value) or "")
            .. (entry.job and ("  job "..entry.job) or "") .. "  " .. entry.when
    end
    notice(copyText(table.concat(lines,"\n")) and
        ("Copied "..#entryLog.." entries.") or "No clipboard function available.",THEME.muted)
end
local function closeGui()
    if not alive then return end
    alive=false
    running=false
    for _,connection in ipairs(connections) do pcall(function() connection:Disconnect() end) end
    connections={}
    if gui.Parent then gui:Destroy() end
end

connect(startButton.MouseButton1Click,toggleRunning)
connect(navPause.MouseButton1Click,toggleRunning)
connect(navJoin.MouseButton1Click,function() setAutoJoin(not autoJoin) end)
connect(navClear.MouseButton1Click,clearRows)
connect(navCopy.MouseButton1Click,copyAll)
connect(navExit.MouseButton1Click,closeGui)
connect(navFeed.MouseButton1Click,function()
    scroll.CanvasPosition=Vector2.new(0,0)
    notice("Feed top.",THEME.muted)
end)
connect(reconnect.MouseButton1Click,reconnectNow)
connect(clearTop.MouseButton1Click,clearRows)
connect(searchBox:GetPropertyChangedSignal("Text"),function()
    filterText=searchBox.Text
    applyFilter()
end)
connect(intervalBox.FocusLost,function() intervalBox.Text=tostring(interval()) end)
connect(minimize.MouseButton1Click,function()
    expanded=not expanded
    body.Visible=expanded
    footer.Visible=expanded
    nav.Visible=expanded
    main.Size=expanded and UDim2.fromOffset(480,560) or UDim2.fromOffset(480,76)
    minimize.Text=expanded and "-" or "+"
end)
connect(close.MouseButton1Click,closeGui)

do
    local dragging=false
    local dragStart,startPosition,dragInput
    connect(header.InputBegan,function(input)
        if input.UserInputType==Enum.UserInputType.MouseButton1
            or input.UserInputType==Enum.UserInputType.Touch then
            dragging=true
            dragStart=input.Position
            startPosition=main.Position
            dragInput=input
        end
    end)
    connect(UserInputService.InputEnded,function(input)
        if input==dragInput or input.UserInputType==Enum.UserInputType.MouseButton1 then
            dragging=false
            dragInput=nil
        end
    end)
    connect(UserInputService.InputChanged,function(input)
        if not dragging or not dragStart or not startPosition then return end
        if input.UserInputType==Enum.UserInputType.MouseMovement or input==dragInput then
            local delta=(input.Position-dragStart)/scale.Scale
            main.Position=UDim2.new(startPosition.X.Scale,startPosition.X.Offset+delta.X,
                startPosition.Y.Scale,startPosition.Y.Offset+delta.Y)
        end
    end)
end

if not requestFunction() then
    running=false
    startButton.Text="RESUME"
    navPause.Text="RESUME"
    heroTitle.Text="HTTP UNAVAILABLE"
    heroSubtitle.Text="Client request() function needed"
    status("NO HTTP",THEME.bad)
    notice("Executor has no HTTP request function.",THEME.warn)
else
    status("CONNECTING",THEME.warn)
end

task.spawn(function()
    while alive and gui.Parent do
        if running then pollOnce() end
        local delaySeconds=interval()
        if failures>0 then delaySeconds=math.max(delaySeconds,math.min(20,failures*3)) end
        task.wait(delaySeconds)
    end
end)