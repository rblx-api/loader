local CONFIG = {
    TITLE             = "CHOCOLA DICE PREDICTOR",
    VERSION           = 2,
    HISTORY_MAX       = 600,
    HISTORY_FILE      = "chocola_dice_history.json",
    CONFIG_FILE       = "chocola_dice_config.json",
    DECAY             = 0.985,
    SMOOTH            = 0.75,
    THRESHOLD_DEFAULT = 70,
    AUTO_MODE         = true,
    AUTO_PICK         = false,
    FORCED_COLOR      = nil,
    CONSOLE_LOG       = true,
    FORCE_LANG        = nil,
    POLL_RATE         = 0.56,
    HELP_SCALE        = 0.8,
    MINI_SCALE        = 0.9,
    AI = {
        Enabled  = true,
        Endpoint = "https://api.openai.com/v1/chat/completions",
        ApiKey   = "",
        Model    = "gpt-4o-mini",
    },

    LANG_ES          = true,
    LANG_KEY         = "es",
    LANG_LABEL       = "ESPAÑOL",
    IS_MOBILE        = false,
    _i18n            = {},
    _lastStateSig    = nil,
    _lastColorId     = nil,
    _autoWaitId      = nil,
    _manualPickLogId = nil,
    _uniformCycleKey = nil,
    _uniformPickKey  = nil,
    _uniformPrimary  = nil,
    _uniformBackup   = nil,
}

local Players             = game:GetService("Players")
local ReplicatedStorage   = game:GetService("ReplicatedStorage")
local HttpService         = game:GetService("HttpService")
local TweenService        = game:GetService("TweenService")
local UserInputService    = game:GetService("UserInputService")
local LocalizationService = game:GetService("LocalizationService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

local DISCORD_INVITE = "discord.gg/2RTf2A2gPs"
local LOGO_URL       = "https://files.catbox.moe/tf8zm9.jpg"
local LOGO_FILE      = "chocola_logo.jpg"

local COLOR_ORDER = { "Yellow", "Red", "Blue", "Purple", "Orange", "Green" }

local COLOR_RGB = {
    Yellow = Color3.fromRGB(255, 215,   0),
    Red    = Color3.fromRGB(230,  50,  50),
    Blue   = Color3.fromRGB( 50, 120, 230),
    Purple = Color3.fromRGB(160,  80, 200),
    Orange = Color3.fromRGB(255, 140,  30),
    Green  = Color3.fromRGB( 60, 200,  80),
}

local COLOR_HEX = {
    Yellow = "#ffd700",
    Red    = "#e63232",
    Blue   = "#3278e6",
    Purple = "#a050c8",
    Orange = "#ff8c1e",
    Green  = "#3cc850",
}

local COLOR_LOWER = {}
for _, name in ipairs(COLOR_ORDER) do
    COLOR_LOWER[name] = string.lower(name)
end

local THEME = {
    Cyan       = Color3.fromRGB( 56, 217, 255),
    Magenta    = Color3.fromRGB(236,  72, 255),
    Violet     = Color3.fromRGB(139,  92, 246),
    Accent4    = Color3.fromRGB( 45, 212, 191),
    BgDeep     = Color3.fromRGB( 10,  14,  28),
    CardBg     = Color3.fromRGB( 14,  21,  42),
    PanelBg    = Color3.fromRGB( 11,  16,  33),
    TextMain   = Color3.fromRGB(240, 250, 255),
    TextSub    = Color3.fromRGB(196, 206, 232),
    TextMuted  = Color3.fromRGB(156, 170, 206),
    White      = Color3.fromRGB(250, 250, 255),
    StrokeBlue = Color3.fromRGB( 64,  82, 150),
    StrokeTile = Color3.fromRGB( 62,  82, 140),
    StrokeBtn  = Color3.fromRGB( 84, 104, 180),
}

CONFIG.IS_MOBILE = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
if CONFIG.IS_MOBILE then
    CONFIG.POLL_RATE  = 0.65
    CONFIG.HELP_SCALE = 0.72
    CONFIG.MINI_SCALE = 0.85
end

local function detectLanguage()
    if CONFIG.FORCE_LANG == "es" or CONFIG.FORCE_LANG == "en" then
        return CONFIG.FORCE_LANG
    end
    local ok, locale = pcall(function()
        return LocalizationService.RobloxLocaleId
    end)
    if ok and type(locale) == "string" and string.lower(locale):sub(1, 2) == "es" then
        return "es"
    end
    return "en"
end

local function applyLanguageKey(lang)
    CONFIG.LANG_KEY   = lang
    CONFIG.LANG_ES    = (lang == "es")
    CONFIG.LANG_LABEL = CONFIG.LANG_ES and "ESPAÑOL" or "ENGLISH"
end

applyLanguageKey(detectLanguage())

local function tr(esText, enText)
    return CONFIG.LANG_ES and esText or enText
end

local function trim(s)
    if type(s) ~= "string" then return "" end
    return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function loadCustomLogo(url, filename)
    local ok, asset = pcall(function()
        if typeof(getcustomasset) ~= "function" then return "" end
        if typeof(isfile) == "function" and typeof(writefile) == "function" then
            if not isfile(filename) then
                local body = game:HttpGet(url)
                if body and #body > 0 then
                    writefile(filename, body)
                end
            end
        end
        return getcustomasset(filename)
    end)
    return (ok and type(asset) == "string") and asset or ""
end

local logoAsset = loadCustomLogo(LOGO_URL, LOGO_FILE)

local function saveConfig()
    pcall(function()
        if typeof(writefile) ~= "function" then return end
        local data = {
            AUTO_MODE         = CONFIG.AUTO_MODE,
            AUTO_PICK         = CONFIG.AUTO_PICK,
            THRESHOLD_DEFAULT = CONFIG.THRESHOLD_DEFAULT,
            FORCED_COLOR      = CONFIG.FORCED_COLOR,
            LANG_KEY          = CONFIG.LANG_KEY,
            AI                = CONFIG.AI,
        }
        writefile(CONFIG.CONFIG_FILE, HttpService:JSONEncode(data))
    end)
end

local function loadConfig()
    pcall(function()
        if typeof(isfile) ~= "function" or typeof(readfile) ~= "function" then return end
        if not isfile(CONFIG.CONFIG_FILE) then return end
        local raw = readfile(CONFIG.CONFIG_FILE)
        local data = HttpService:JSONDecode(raw)
        if type(data) ~= "table" then return end
        if type(data.AUTO_MODE) == "boolean" then CONFIG.AUTO_MODE = data.AUTO_MODE end
        if type(data.AUTO_PICK) == "boolean" then CONFIG.AUTO_PICK = data.AUTO_PICK end
        if tonumber(data.THRESHOLD_DEFAULT) then
            CONFIG.THRESHOLD_DEFAULT = math.clamp(math.floor(tonumber(data.THRESHOLD_DEFAULT)), 10, 95)
        end
        if type(data.FORCED_COLOR) == "string" then CONFIG.FORCED_COLOR = data.FORCED_COLOR end
        if data.LANG_KEY == "es" or data.LANG_KEY == "en" then
            applyLanguageKey(data.LANG_KEY)
        end
        if type(data.AI) == "table" then
            if type(data.AI.Enabled)  == "boolean" then CONFIG.AI.Enabled  = data.AI.Enabled end
            if type(data.AI.Endpoint) == "string"  then CONFIG.AI.Endpoint = data.AI.Endpoint end
            if type(data.AI.ApiKey)   == "string"  then CONFIG.AI.ApiKey   = data.AI.ApiKey end
            if type(data.AI.Model)    == "string"  then CONFIG.AI.Model    = data.AI.Model end
        end
    end)
end

CONFIG._load = loadConfig
CONFIG._save = saveConfig
CONFIG._load()

local history    = {}
local seenRounds = {}

local function saveHistory()
    pcall(function()
        if typeof(writefile) ~= "function" then return end
        writefile(CONFIG.HISTORY_FILE, HttpService:JSONEncode(history))
    end)
end

local function loadHistory()
    pcall(function()
        if typeof(isfile) ~= "function" or typeof(readfile) ~= "function" then return end
        if not isfile(CONFIG.HISTORY_FILE) then return end
        local data = HttpService:JSONDecode(readfile(CONFIG.HISTORY_FILE))
        if type(data) ~= "table" then return end
        history = data
        for _, entry in ipairs(history) do
            if type(entry) == "table" and entry.id ~= nil and entry.round ~= nil then
                seenRounds[tostring(entry.id) .. ":" .. tostring(entry.round)] = true
            end
        end
    end)
end

loadHistory()

local threshold      = CONFIG.THRESHOLD_DEFAULT
local autoPick       = CONFIG.AUTO_PICK
local autoMode       = CONFIG.AUTO_MODE
local forcedColor    = CONFIG.FORCED_COLOR
local currentPred    = nil
local lastState      = nil
local lastManualPick = { id = nil, color = nil }
local activeTab      = "Main"
local isMinimized    = false

local diceSlots = {
    { color = nil, locked = false },
    { color = nil, locked = false },
    { color = nil, locked = false },
    { color = nil, locked = false },
}

local function isValidDiceList(colors)
    if type(colors) ~= "table" or #colors < 4 then return false end
    for i = 1, 4 do
        if not COLOR_RGB[colors[i]] then return false end
    end
    return true
end

local function evalMatchup(dists, cYou, cOpp)
    local pWin, pTie, pLose = 0, 0, 0
    local pTotal = 0
    for _, d1 in ipairs(COLOR_ORDER) do
        for _, d2 in ipairs(COLOR_ORDER) do
            for _, d3 in ipairs(COLOR_ORDER) do
                for _, d4 in ipairs(COLOR_ORDER) do
                    local prob = dists[1][d1] * dists[2][d2] * dists[3][d3] * dists[4][d4]
                    local cntYou, cntOpp = 0, 0
                    if d1 == cYou then cntYou += 1 elseif d1 == cOpp then cntOpp += 1 end
                    if d2 == cYou then cntYou += 1 elseif d2 == cOpp then cntOpp += 1 end
                    if d3 == cYou then cntYou += 1 elseif d3 == cOpp then cntOpp += 1 end
                    if d4 == cYou then cntYou += 1 elseif d4 == cOpp then cntOpp += 1 end
                    pTotal += prob
                    if cntYou > cntOpp then
                        pWin += prob
                    elseif cntYou == cntOpp then
                        pTie += prob
                    else
                        pLose += prob
                    end
                end
            end
        end
    end
    return pWin, pTie, pLose, pTotal
end

local function predictLocal(opponentColor)
    local numRounds = #history
    local totalDice = numRounds * 4

    local counts = {}
    for _, c in ipairs(COLOR_ORDER) do
        counts[c] = 0
    end
    for i = 1, numRounds do
        local entry = history[i]
        for j = 1, 4 do
            local col = entry.colors[j]
            if counts[col] ~= nil then
                counts[col] += 1
            end
        end
    end

    local chi2 = 0
    if totalDice > 0 then
        local expected = totalDice / #COLOR_ORDER
        for _, c in ipairs(COLOR_ORDER) do
            local diff = counts[c] - expected
            chi2 += (diff * diff) / expected
        end
    end
    local hasBias = (totalDice >= 48) and (chi2 > 11.07)

    local dists = {}
    for dieIdx = 1, 4 do
        local d = {}
        if not hasBias then
            local uniformP = 1 / #COLOR_ORDER
            for _, c in ipairs(COLOR_ORDER) do
                d[c] = uniformP
            end
        else
            local weighted = {}
            for _, c in ipairs(COLOR_ORDER) do
                weighted[c] = 0
            end
            for i = 1, numRounds do
                local w = CONFIG.DECAY ^ (numRounds - i)
                local col = history[i].colors[dieIdx]
                if weighted[col] ~= nil then
                    weighted[col] += w
                end
            end
            local sumW = 0
            for _, c in ipairs(COLOR_ORDER) do
                d[c] = weighted[c] + CONFIG.SMOOTH
                sumW += d[c]
            end
            for _, c in ipairs(COLOR_ORDER) do
                d[c] = d[c] / sumW
            end
        end
        dists[dieIdx] = d
    end

    for dieIdx = 1, 4 do
        local slot = diceSlots[dieIdx]
        if slot.locked and slot.color then
            for _, c in ipairs(COLOR_ORDER) do
                dists[dieIdx][c] = 0
            end
            dists[dieIdx][slot.color] = 1
        end
    end

    local forecast = {}
    for dieIdx = 1, 4 do
        local bestC, bestP = COLOR_ORDER[1], -1
        for _, c in ipairs(COLOR_ORDER) do
            if dists[dieIdx][c] > bestP then
                bestP = dists[dieIdx][c]
                bestC = c
            end
        end
        forecast[dieIdx] = bestC
    end

    local primary, backup, confidence, note

    if opponentColor and COLOR_RGB[opponentColor] then

        local stats, ranking = {}, {}
        for _, c in ipairs(COLOR_ORDER) do
            if c ~= opponentColor then
                local w, t, l, tot = evalMatchup(dists, c, opponentColor)
                local pW, pT, pL = w / tot, t / tot, l / tot
                local cond = pW / math.max(1e-9, pW + pL)
                stats[c] = { win = pW, tie = pT, lose = pL, cond = cond }
                table.insert(ranking, c)
            end
        end
        table.sort(ranking, function(a, b)
            return stats[a].cond > stats[b].cond
        end)
        primary    = ranking[1]
        backup     = ranking[2]
        confidence = stats[primary].cond
        note = string.format(
            tr("vs %s | gana %.0f%% | empate %.0f%%", "vs %s | win %.0f%% | tie %.0f%%"),
            opponentColor, stats[primary].win * 100, stats[primary].tie * 100
        )
    else

        local stats, ranking = {}, {}
        for _, c in ipairs(COLOR_ORDER) do
            local sumW, sumT, sumL, sumTot = 0, 0, 0, 0
            for _, opp in ipairs(COLOR_ORDER) do
                if opp ~= c then
                    local w, t, l, tot = evalMatchup(dists, c, opp)
                    sumW += w; sumT += t; sumL += l; sumTot += tot
                end
            end
            local pW, pT, pL = sumW / sumTot, sumT / sumTot, sumL / sumTot
            local cond = pW / math.max(1e-9, pW + pL)
            stats[c] = { win = pW, tie = pT, lose = pL, cond = cond }
            table.insert(ranking, c)
        end
        table.sort(ranking, function(a, b)
            return stats[a].cond > stats[b].cond
        end)

        local topCond = stats[ranking[1]].cond
        local tied = {}
        for _, c in ipairs(ranking) do
            if stats[c].cond >= topCond - 0.02 then
                table.insert(tied, c)
            end
        end

        local lockedSig = {}
        for _, c in ipairs(ranking) do
            table.insert(lockedSig, c)
        end
        local pickKey = tostring(CONFIG._uniformCycleKey or "none") .. "|" .. table.concat(tied, ",") .. "|" .. tostring(hasBias)
        if CONFIG._uniformPickKey ~= pickKey then
            CONFIG._uniformPickKey = pickKey
            local p = tied[math.random(1, #tied)]
            local alts = {}
            for _, c in ipairs(tied) do
                if c ~= p then table.insert(alts, c) end
            end
            if #alts == 0 then
                for _, c in ipairs(ranking) do
                    if c ~= p then table.insert(alts, c) end
                end
            end
            CONFIG._uniformPrimary = p
            CONFIG._uniformBackup  = alts[math.random(1, #alts)]
        end

        primary    = CONFIG._uniformPrimary or ranking[1]
        backup     = CONFIG._uniformBackup or ranking[2]
        confidence = stats[primary].cond

        if hasBias then
            note = string.format(
                tr("sesgo detectado | gana %.0f%% | empate %.0f%%", "bias detected | win %.0f%% | tie %.0f%%"),
                stats[primary].win * 100, stats[primary].tie * 100
            )
        else
            note = string.format(
                tr("uniforme sin sesgo | 50%% | %d dados", "uniform no bias | 50%% | %d dice"),
                totalDice
            )
        end
    end

    return {
        primary    = primary,
        backup     = backup,
        confidence = confidence,
        forecast   = forecast,
        dists      = dists,
        note       = note,
        source     = "LOCAL",
        opponent   = opponentColor,
        chi2       = chi2,
        hasBias    = hasBias,
    }
end

local function requestAIPrediction(localPred)
    if not CONFIG.AI.Enabled or trim(CONFIG.AI.ApiKey) == "" then
        return nil
    end
    local req = (typeof(request) == "function" and request)
        or (typeof(http_request) == "function" and http_request)
        or (syn and syn.request)
    if not req then return nil end

    local ok, res = pcall(function()
        return req({
            Url     = CONFIG.AI.Endpoint,
            Method  = "POST",
            Headers = {
                ["Content-Type"]  = "application/json",
                ["Authorization"] = "Bearer " .. CONFIG.AI.ApiKey,
            },
            Body = HttpService:JSONEncode({
                model = CONFIG.AI.Model,
                messages = {
                    {
                        role = "system",
                        content = "Pick one color from Yellow, Red, Blue, Purple, Orange, Green based on the dice stats.",
                    },
                    {
                        role = "user",
                        content = HttpService:JSONEncode({
                            primary  = localPred.primary,
                            backup   = localPred.backup,
                            chi2     = localPred.chi2,
                            hasBias  = localPred.hasBias,
                            rounds   = #history,
                            opponent = localPred.opponent,
                        }),
                    },
                },
                temperature = 0.2,
            }),
        })
    end)
    if not ok or not res then return nil end
    return res
end

local function addCorner(inst, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = inst
    return c
end

local function addStroke(inst, color, thickness, transp)
    local s = Instance.new("UIStroke")
    s.Color        = color
    s.Thickness    = thickness or 1
    s.Transparency = transp or 0
    s.Parent       = inst
    return s
end

local function addGradient2(parent, c0, c1, rot)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, c0),
        ColorSequenceKeypoint.new(1, c1),
    })
    g.Rotation = rot
    g.Parent   = parent
    return g
end

local function addGradient3(parent, c0, c1, c2, rot)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0,   c0),
        ColorSequenceKeypoint.new(0.5, c1),
        ColorSequenceKeypoint.new(1,   c2),
    })
    g.Rotation = rot
    g.Parent   = parent
    return g
end

local function addScale(parent, scale)
    local s = Instance.new("UIScale")
    s.Scale  = scale or 1
    s.Parent = parent
    return s
end

local function makeFrame(parent, pos, size, bg, radius)
    local f = Instance.new("Frame")
    f.Position         = pos
    f.Size             = size
    f.BackgroundColor3 = bg or THEME.BgDeep
    f.BorderSizePixel  = 0
    if radius then addCorner(f, radius) end
    f.Parent = parent
    return f
end

local function makeLabel(parent, text, pos, size, opts)
    opts = opts or {}
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Position       = pos
    l.Size           = size
    l.Text           = text
    l.Font           = opts.font   or Enum.Font.GothamBold
    l.TextSize       = opts.size   or 12
    l.TextColor3     = opts.color  or THEME.TextMain
    l.TextXAlignment = opts.xalign or Enum.TextXAlignment.Left
    l.TextYAlignment = opts.yalign or Enum.TextYAlignment.Center
    l.TextWrapped    = opts.wrap   or false
    l.Parent         = parent
    return l
end

local function makeButton(parent, text, pos, size, opts)
    opts = opts or {}
    local b = Instance.new("TextButton")
    b.Position         = pos
    b.Size             = size
    b.Text             = text
    b.Font             = opts.font  or Enum.Font.GothamBlack
    b.TextSize         = opts.size  or 11
    b.TextColor3       = opts.color or THEME.TextMain
    b.BackgroundColor3 = opts.bg    or THEME.CardBg
    b.BorderSizePixel  = 0
    b.AutoButtonColor  = false
    if opts.radius then addCorner(b, opts.radius) end
    b.Parent = parent
    return b
end

local function tweenLoop(obj, duration, startProps, endProps)
    local info = TweenInfo.new(duration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
    for k, v in pairs(startProps) do
        obj[k] = v
    end
    local tw = TweenService:Create(obj, info, endProps)
    tw:Play()
    return tw
end

local gui = Instance.new("ScreenGui")
gui.Name           = "CHOCOLA_DICE_PREDICTOR"
gui.ResetOnSpawn   = false
gui.IgnoreGuiInset = true
gui.DisplayOrder   = 999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent         = PlayerGui

local logLines = {}
local logScroll

local function addLog(msg)
    table.insert(logLines, 1, tostring(msg))
    if #logLines > 120 then
        table.remove(logLines)
    end
    if CONFIG.CONSOLE_LOG then
        print("[CHOCOLA] " .. tostring(msg))
    end
    if logScroll then
        local lbl = makeLabel(logScroll, tostring(msg), UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0, 16), {
            size   = 10,
            font   = Enum.Font.GothamBold,
            color  = THEME.TextSub,
            wrap   = true,
        })
        lbl.AutomaticSize = Enum.AutomaticSize.Y
    end
end

local mainFrame = makeFrame(gui, UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(640, 440), THEME.BgDeep, 18)
mainFrame.Name             = "Main"
mainFrame.AnchorPoint      = Vector2.new(0.5, 0.5)
mainFrame.ClipsDescendants = true
local mainScale = addScale(mainFrame, 1)

local mainStroke = addStroke(mainFrame, THEME.White, 1.4, 0.2)
local mainStrokeGrad = addGradient3(mainStroke, THEME.Cyan, THEME.Violet, THEME.Magenta, 0)
tweenLoop(mainStroke, 2.8, { Transparency = 0.08 }, { Transparency = 0.5 })
tweenLoop(mainStrokeGrad, 2.8, { Offset = Vector2.new(-0.3, 0) }, { Offset = Vector2.new(0.3, 0) })

local bgFx = Instance.new("Frame")
bgFx.Name                   = "BgFx"
bgFx.Size                   = UDim2.new(1, 0, 1, 0)
bgFx.BackgroundTransparency = 1
bgFx.ZIndex                 = 0
bgFx.Parent                 = mainFrame

local orbs = {
    { pos = UDim2.fromOffset(-70, -60),         size = 230, color = THEME.Cyan,    transp = 0.82, a = UDim2.fromOffset(150, 30),  b = UDim2.fromOffset(-30, 120), time = 6 },
    { pos = UDim2.new(1, -150, 0, -80),         size = 250, color = THEME.Magenta, transp = 0.83, a = UDim2.fromOffset(20, 70),   b = UDim2.fromOffset(-110, 10), time = 7 },
    { pos = UDim2.new(0.72, 0, 0.55, 0),        size = 270, color = THEME.Violet,  transp = 0.84, a = UDim2.fromOffset(-50, -20), b = UDim2.fromOffset(90, -80),  time = 8 },
    { pos = UDim2.new(0, 84, 0, 48),            size = 220, color = THEME.Accent4, transp = 0.90, a = UDim2.fromOffset(-120, 40), b = UDim2.fromOffset(40, -50),  time = 9 },
}
for _, orb in ipairs(orbs) do
    local f = Instance.new("Frame")
    f.Size                   = UDim2.fromOffset(orb.size, orb.size)
    f.Position               = orb.pos
    f.BackgroundColor3       = orb.color
    f.BackgroundTransparency = orb.transp
    f.BorderSizePixel        = 0
    f.ZIndex                 = 0
    addCorner(f, 9999)
    f.Parent = bgFx
    tweenLoop(f, orb.time, { Position = orb.a }, { Position = orb.b })
end

local logoWrap = makeFrame(mainFrame, UDim2.fromOffset(14, 12), UDim2.fromOffset(36, 36), THEME.White, 12)
local logoImg  = Instance.new("ImageLabel")
logoImg.Name                   = "LogoImage"
logoImg.Size                   = UDim2.fromScale(1, 1)
logoImg.Position               = UDim2.fromScale(0, 0)
logoImg.BackgroundTransparency = 1
logoImg.ScaleType              = Enum.ScaleType.Crop
logoImg.Image                  = logoAsset
logoImg.ZIndex                 = 3
addCorner(logoImg, 12)
logoImg.Parent = logoWrap
local logoScale = addScale(logoWrap, 1)
tweenLoop(logoScale, 1.8, { Scale = 1.0 }, { Scale = 1.06 })

makeLabel(mainFrame, "CHOCOLA DICE  ·  SAB RNG", UDim2.fromOffset(60, 9), UDim2.fromOffset(240, 22), {
    size  = 15,
    font  = Enum.Font.GothamBlack,
    color = THEME.TextMain,
})

local discordLbl = makeLabel(mainFrame, "PREDICTOR  ·  SAB RNG  ·  " .. DISCORD_INVITE, UDim2.fromOffset(60, 28), UDim2.fromOffset(360, 14), {
    size  = 9,
    font  = Enum.Font.GothamBold,
    color = THEME.TextSub,
})
discordLbl.Name = "DiscordLink"

local statusPill = makeFrame(mainFrame, UDim2.new(1, -190, 0, 14), UDim2.fromOffset(128, 30), THEME.PanelBg, 15)
local statusDot  = makeFrame(statusPill, UDim2.new(0, 12, 0.5, -4), UDim2.fromOffset(8, 8), THEME.White, 999)
local statusText = makeLabel(statusPill, "IDLE", UDim2.new(0, 28, 0, 0), UDim2.new(1, -32, 1, 0), {
    size  = 10,
    font  = Enum.Font.GothamBold,
    color = THEME.TextMain,
})

local function setStatus(code, _raw, detail)
    statusText.Text = code
    if detail then
        discordLbl.Text = detail
    end
end

local divider = Instance.new("Frame")
divider.Position         = UDim2.new(0, 0, 0, 44)
divider.Size             = UDim2.new(1, 0, 0, 1)
divider.BackgroundColor3 = THEME.White
divider.BorderSizePixel  = 0
divider.Parent           = mainFrame
local divGrad = addGradient3(divider, THEME.Cyan, THEME.Violet, THEME.Magenta, 0)
divGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0.35),
    NumberSequenceKeypoint.new(1, 1),
})

local tabFrames = {}
local function makeTabFrame(name)
    local f = makeFrame(mainFrame, UDim2.new(0, 14, 0, 52), UDim2.new(1, -28, 1, -100), THEME.BgDeep)
    f.Name                   = name
    f.BackgroundTransparency = 1
    f.Visible                = false
    f.Parent                 = mainFrame
    tabFrames[name]          = f
    return f
end

local mainTab     = makeTabFrame("Main")
local statsTab    = makeTabFrame("Stats")
local historyTab  = makeTabFrame("History")
local terminalTab = makeTabFrame("Terminal")

local diceCard = makeFrame(mainTab, UDim2.new(0, 0, 0, 0), UDim2.fromOffset(350, 300), THEME.BgDeep)
diceCard.BackgroundTransparency = 1

makeLabel(diceCard, tr("TUS DADOS  ·  6 COLORES", "YOUR DICE  ·  6 COLORS"), UDim2.fromOffset(18, 31), UDim2.fromOffset(360, 14), {
    size  = 8,
    font  = Enum.Font.GothamBold,
    color = THEME.TextSub,
})

local colorTiles = {}
for idx, colorName in ipairs(COLOR_ORDER) do
    local col = (idx - 1) % 3
    local row = math.floor((idx - 1) / 3)
    local x   = col * 118
    local y   = 16 + row * 68

    local tile = Instance.new("TextButton")
    tile.Name             = "Color_" .. colorName
    tile.Position         = UDim2.new(0, x, 0, y)
    tile.Size             = UDim2.fromOffset(108, 60)
    tile.BackgroundColor3 = THEME.CardBg
    tile.BorderSizePixel  = 0
    tile.AutoButtonColor  = false
    tile.Text             = ""
    addCorner(tile, 16)
    tile.Parent = diceCard

    local tint = COLOR_RGB[colorName]:Lerp(Color3.fromRGB(12, 18, 44), 0.85)
    addGradient2(tile, tint, Color3.fromRGB(8, 11, 26), 120)
    local tStroke = addStroke(tile, THEME.StrokeTile, 1.4, 0.05)

    makeLabel(tile, string.format("%02d", idx), UDim2.new(0, 7, 0, 4), UDim2.fromOffset(24, 10), {
        size  = 7,
        font  = Enum.Font.GothamBold,
        color = THEME.TextSub,
    })

    local glow = Instance.new("Frame")
    glow.Size                   = UDim2.fromOffset(40, 40)
    glow.Position               = UDim2.fromScale(0.5, 0.4)
    glow.AnchorPoint            = Vector2.new(0.5, 0.5)
    glow.BackgroundColor3       = COLOR_RGB[colorName]
    glow.BackgroundTransparency = 0.78
    glow.BorderSizePixel        = 0
    addCorner(glow, 999)
    glow.Parent = tile
    local glowScale = addScale(glow, 1)
    tweenLoop(glowScale, 1.5 + idx * 0.12, { Scale = 0.92 }, { Scale = 1.15 })

    local circle = Instance.new("Frame")
    circle.Size             = UDim2.fromOffset(26, 26)
    circle.Position         = UDim2.fromScale(0.5, 0.4)
    circle.AnchorPoint      = Vector2.new(0.5, 0.5)
    circle.BackgroundColor3 = COLOR_RGB[colorName]
    circle.BorderSizePixel  = 0
    addCorner(circle, 999)
    circle.Parent = tile

    local lbl = makeLabel(tile, string.upper(colorName), UDim2.new(0, 0, 1, -18), UDim2.new(1, 0, 0, 14), {
        size   = 9,
        font   = Enum.Font.GothamBlack,
        color  = THEME.TextMain,
        xalign = Enum.TextXAlignment.Center,
    })

    local tileScale = addScale(tile, 1)
    colorTiles[colorName] = {
        Tile   = tile,
        Circle = circle,
        Label  = lbl,
        Stroke = tStroke,
        Scale  = tileScale,
        Glow   = glow,
    }

    tile.Activated:Connect(function()
        forcedColor = (forcedColor == colorName) and nil or colorName
        CONFIG.FORCED_COLOR = forcedColor
        CONFIG._save()
    end)
    tile.MouseButton2Click:Connect(function()
        forcedColor = nil
        CONFIG.FORCED_COLOR = nil
        CONFIG._save()
    end)
end

local holoBar = makeFrame(diceCard, UDim2.new(0, 0, 0, 210), UDim2.fromOffset(344, 18), THEME.BgDeep)
holoBar.BackgroundTransparency = 1
local palette = { THEME.Cyan, THEME.Violet, THEME.Magenta, THEME.Accent4 }
for i = 1, 28 do
    local seg = Instance.new("Frame")
    seg.AnchorPoint      = Vector2.new(0, 1)
    seg.Position         = UDim2.new(0, (i - 1) * (344 / 28), 1, 0)
    seg.Size             = UDim2.fromOffset(6, 8)
    seg.BackgroundColor3 = THEME.White
    seg.BorderSizePixel  = 0
    addCorner(seg, 6)
    local sg = addGradient2(seg, palette[((i - 1) % #palette) + 1], COLOR_RGB[COLOR_ORDER[((i - 1) % #COLOR_ORDER) + 1]], 90)
    sg.Parent = seg
    seg.Parent = holoBar
end
makeLabel(diceCard, "HOLO STREAM  ·  CHOCOLA CORE", UDim2.new(0, 0, 0, 250), UDim2.new(1, 0, 0, 14), {
    size   = 9,
    font   = Enum.Font.GothamBold,
    color  = THEME.TextMuted,
    xalign = Enum.TextXAlignment.Center,
})

local rightPanel = makeFrame(mainTab, UDim2.new(0, 357, 0, 0), UDim2.fromOffset(266, 300), THEME.BgDeep)
rightPanel.BackgroundTransparency = 1

local predCard = makeFrame(rightPanel, UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0, 162), THEME.CardBg, 14)
local predStroke = addStroke(predCard, THEME.White, 1.4, 0.25)
addGradient2(predCard, Color3.fromRGB(16, 26, 60), Color3.fromRGB(29, 14, 56), 135)

local predBadge = makeFrame(predCard, UDim2.new(0, 14, 0, 9), UDim2.fromOffset(112, 22), THEME.CardBg, 14)
addStroke(predBadge, THEME.StrokeBlue, 1, 0.35)
makeLabel(predBadge, tr("PREDICCIÓN", "PREDICTION"), UDim2.new(0, 12, 0, 0), UDim2.new(1, -24, 1, 0), {
    size   = 10,
    font   = Enum.Font.GothamBlack,
    color  = THEME.TextMain,
    xalign = Enum.TextXAlignment.Center,
})

local primaryNameLbl = makeLabel(predCard, "—", UDim2.new(0, 14, 0, 38), UDim2.fromOffset(160, 28), {
    size  = 22,
    font  = Enum.Font.GothamBlack,
    color = THEME.TextMain,
})
local confLbl = makeLabel(predCard, "0%", UDim2.new(1, -90, 0, 36), UDim2.fromOffset(76, 30), {
    size   = 23,
    font   = Enum.Font.GothamBlack,
    color  = THEME.TextMain,
    xalign = Enum.TextXAlignment.Right,
})
local backupLbl = makeLabel(predCard, tr("OTRA OPCIÓN", "ALT OPTION") .. ": —", UDim2.new(0, 14, 0, 74), UDim2.new(1, -28, 0, 18), {
    size  = 11,
    font  = Enum.Font.GothamBold,
    color = THEME.TextSub,
})
local noteLbl = makeLabel(predCard, tr("Listo. Pulsa PREDICT o espera una ronda.", "Ready. Press PREDICT or wait for a round."), UDim2.new(0, 14, 0, 98), UDim2.new(1, -28, 0, 50), {
    size   = 10,
    font   = Enum.Font.GothamBold,
    color  = THEME.TextMain,
    wrap   = true,
    yalign = Enum.TextYAlignment.Top,
})

local predictBtn = makeButton(rightPanel, "PREDICT", UDim2.new(0, 0, 0, 170), UDim2.new(1, 0, 0, 36), {
    bg     = THEME.CardBg,
    color  = Color3.fromRGB(7, 10, 22),
    size   = 15,
    font   = Enum.Font.GothamBlack,
    radius = 16,
})
addGradient3(predictBtn, THEME.Cyan, THEME.Magenta, THEME.Violet, 0)

local threshBox = makeFrame(rightPanel, UDim2.new(0, 0, 0, 214), UDim2.new(1, 0, 0, 58), THEME.CardBg, 14)
makeLabel(threshBox, tr("UMBRAL", "THRESHOLD"), UDim2.new(0, 12, 0, 0), UDim2.fromOffset(80, 36), {
    size  = 10,
    font  = Enum.Font.GothamBlack,
    color = THEME.TextSub,
})
local threshValLbl = makeLabel(threshBox, tostring(threshold) .. "%", UDim2.new(1, -102, 0, 0), UDim2.fromOffset(50, 36), {
    size   = 12,
    font   = Enum.Font.GothamBold,
    color  = THEME.TextMain,
    xalign = Enum.TextXAlignment.Right,
})
local minusBtn = makeButton(threshBox, "-", UDim2.new(1, -60, 0, 14), UDim2.fromOffset(24, 24), {
    bg     = Color3.fromRGB(26, 36, 72),
    color  = THEME.TextMain,
    size   = 16,
    radius = 8,
})
local plusBtn = makeButton(threshBox, "+", UDim2.new(1, -30, 0, 14), UDim2.fromOffset(24, 24), {
    bg     = Color3.fromRGB(26, 36, 72),
    color  = THEME.TextMain,
    size   = 16,
    radius = 8,
})

local function updatePredictionUI(pred)
    if not pred then return end
    currentPred = pred
    primaryNameLbl.Text = string.upper(pred.primary)
    primaryNameLbl.TextColor3 = COLOR_RGB[pred.primary] or THEME.TextMain
    confLbl.Text = tostring(math.floor(pred.confidence * 100 + 0.5)) .. "%"
    backupLbl.Text = tr("OTRA OPCIÓN", "ALT OPTION") .. ": " .. string.upper(tostring(pred.backup))
    noteLbl.Text = pred.note or ""
    for _, name in ipairs(COLOR_ORDER) do
        local entry = colorTiles[name]
        if entry then
            if name == pred.primary then
                entry.Stroke.Color = Color3.fromRGB(60, 220, 120)
                entry.Stroke.Thickness = 2.4
            elseif name == pred.backup then
                entry.Stroke.Color = THEME.Magenta
                entry.Stroke.Thickness = 2.0
            else
                entry.Stroke.Color = THEME.StrokeTile
                entry.Stroke.Thickness = 1.4
            end
        end
    end
end

predictBtn.Activated:Connect(function()
    local opp = lastState and lastState.Opponent or nil
    local pred = predictLocal(opp)
    updatePredictionUI(pred)
    if CONFIG.AI.Enabled and trim(CONFIG.AI.ApiKey) ~= "" then
        task.spawn(function()
            requestAIPrediction(pred)
        end)
    end
end)

minusBtn.Activated:Connect(function()
    threshold = math.clamp(threshold - 5, 10, 95)
    CONFIG.THRESHOLD_DEFAULT = threshold
    threshValLbl.Text = tostring(threshold) .. "%"
    CONFIG._save()
end)

plusBtn.Activated:Connect(function()
    threshold = math.clamp(threshold + 5, 10, 95)
    CONFIG.THRESHOLD_DEFAULT = threshold
    threshValLbl.Text = tostring(threshold) .. "%"
    CONFIG._save()
end)

makeLabel(statsTab, tr("ESTADÍSTICAS DE COLORES", "COLOR STATISTICS"), UDim2.new(0, 0, 0, -2), UDim2.new(1, 0, 0, 20), {
    size  = 16,
    font  = Enum.Font.GothamBlack,
    color = THEME.TextMain,
})
local roundsCountLbl = makeLabel(statsTab, tr("Rondas: 0", "Rounds: 0"), UDim2.new(0, 0, 0, 20), UDim2.new(1, 0, 0, 16), {
    size  = 12,
    font  = Enum.Font.GothamBold,
    color = THEME.TextSub,
})

local statCards = {}
for idx, colorName in ipairs(COLOR_ORDER) do
    local col = (idx - 1) % 3
    local row = math.floor((idx - 1) / 3)
    local card = makeFrame(statsTab, UDim2.new(0, col * 213, 0, 38 + row * 92), UDim2.fromOffset(202, 82), THEME.CardBg, 16)
    addStroke(card, THEME.StrokeTile, 1, 0.35)
    makeFrame(card, UDim2.new(0, 14, 0, 14), UDim2.fromOffset(10, 10), COLOR_RGB[colorName], 999)
    makeLabel(card, string.upper(colorName), UDim2.new(0, 30, 0, 10), UDim2.fromOffset(100, 18), {
        size  = 12,
        font  = Enum.Font.GothamBlack,
        color = THEME.TextMain,
    })
    local pctLbl = makeLabel(card, "0%", UDim2.new(1, -60, 0, 10), UDim2.fromOffset(46, 18), {
        size   = 12,
        font   = Enum.Font.GothamBold,
        color  = THEME.TextSub,
        xalign = Enum.TextXAlignment.Right,
    })
    local cntLbl = makeLabel(card, tr("0 dados", "0 dice"), UDim2.new(0, 14, 0, 36), UDim2.new(1, -28, 0, 16), {
        size  = 11,
        font  = Enum.Font.GothamBold,
        color = THEME.TextMuted,
    })
    local barBg   = makeFrame(card, UDim2.new(0, 14, 1, -20), UDim2.new(1, -28, 0, 6), Color3.fromRGB(30, 40, 76), 999)
    local barFill = makeFrame(barBg, UDim2.new(0, 0, 0, 0), UDim2.new(0, 0, 1, 0), COLOR_RGB[colorName], 999)
    statCards[colorName] = { Fill = barFill, Pct = pctLbl, Count = cntLbl }
end

local function refreshStats()
    local counts = {}
    for _, c in ipairs(COLOR_ORDER) do counts[c] = 0 end
    local total = 0
    for _, entry in ipairs(history) do
        for j = 1, 4 do
            local col = entry.colors[j]
            if counts[col] ~= nil then
                counts[col] += 1
                total += 1
            end
        end
    end
    roundsCountLbl.Text = tr("Rondas: ", "Rounds: ") .. tostring(#history)
    for _, c in ipairs(COLOR_ORDER) do
        local sc = statCards[c]
        if sc then
            local p = total > 0 and (counts[c] / total) or 0
            sc.Pct.Text = string.format("%.0f%%", p * 100)
            sc.Count.Text = tostring(counts[c]) .. tr(" dados", " dice")
            sc.Fill.Size = UDim2.new(p, 0, 1, 0)
        end
    end
end

makeLabel(historyTab, tr("HISTORIAL DE RONDAS", "ROUND HISTORY"), UDim2.new(0, 0, 0, -2), UDim2.new(1, 0, 0, 20), {
    size  = 16,
    font  = Enum.Font.GothamBlack,
    color = THEME.TextMain,
})
makeLabel(historyTab, tr("Últimas 80 rondas registradas", "Last 80 recorded rounds"), UDim2.new(0, 0, 0, 20), UDim2.new(1, 0, 0, 16), {
    size  = 12,
    font  = Enum.Font.GothamBold,
    color = THEME.TextSub,
})

local historyScroll = Instance.new("ScrollingFrame")
historyScroll.Position               = UDim2.new(0, 0, 0, 38)
historyScroll.Size                   = UDim2.new(1, 0, 1, -38)
historyScroll.BackgroundColor3       = THEME.CardBg
historyScroll.BorderSizePixel        = 0
historyScroll.ScrollBarThickness     = 4
historyScroll.ScrollBarImageColor3   = THEME.Cyan
historyScroll.CanvasSize             = UDim2.new()
historyScroll.AutomaticCanvasSize    = Enum.AutomaticSize.Y
addCorner(historyScroll, 16)
addStroke(historyScroll, THEME.StrokeTile, 1, 0.35)
historyScroll.Parent = historyTab

local hList = Instance.new("UIListLayout")
hList.Padding   = UDim.new(0, 6)
hList.SortOrder = Enum.SortOrder.LayoutOrder
hList.Parent    = historyScroll

local hPad = Instance.new("UIPadding")
hPad.PaddingTop    = UDim.new(0, 8)
hPad.PaddingBottom = UDim.new(0, 8)
hPad.PaddingLeft   = UDim.new(0, 12)
hPad.PaddingRight  = UDim.new(0, 12)
hPad.Parent        = historyScroll

local function refreshHistory()
    for _, ch in ipairs(historyScroll:GetChildren()) do
        if ch:IsA("TextLabel") then ch:Destroy() end
    end
    local startIdx = math.max(1, #history - 79)
    for i = #history, startIdx, -1 do
        local e = history[i]
        local txt = string.format("#%d  ·  %s, %s, %s, %s", i, e.colors[1], e.colors[2], e.colors[3], e.colors[4])
        makeLabel(historyScroll, txt, UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0, 18), {
            size  = 11,
            font  = Enum.Font.GothamBold,
            color = THEME.TextSub,
        })
    end
end

local ctrlCol = makeFrame(terminalTab, UDim2.new(0, 0, 0, 0), UDim2.fromOffset(286, 300), THEME.BgDeep)
ctrlCol.BackgroundTransparency = 1

local aiToggleBtn = makeButton(ctrlCol,
    CONFIG.AI.Enabled and tr("IA API: ON", "AI API: ON") or tr("IA API: OFF", "AI API: OFF"),
    UDim2.new(0, 0, 0, 0), UDim2.fromOffset(138, 30),
    {
        bg     = CONFIG.AI.Enabled and Color3.fromRGB(30, 110, 70) or THEME.CardBg,
        color  = THEME.TextMain,
        size   = 11,
        radius = 10,
    }
)

local autoPickBtn = makeButton(ctrlCol,
    autoPick and "AUTO PICK: ON" or "AUTO PICK: OFF",
    UDim2.new(0, 148, 0, 0), UDim2.fromOffset(138, 30),
    {
        bg     = autoPick and Color3.fromRGB(70, 50, 150) or THEME.CardBg,
        color  = THEME.TextMain,
        size   = 11,
        radius = 10,
    }
)

local testAiBtn = makeButton(ctrlCol, tr("TEST IA", "TEST AI"), UDim2.new(0, 0, 0, 36), UDim2.fromOffset(90, 28), {
    bg = THEME.CardBg, color = THEME.TextMain, size = 11, radius = 9,
})
local applyAiBtn = makeButton(ctrlCol, tr("APLICAR", "APPLY"), UDim2.new(0, 98, 0, 36), UDim2.fromOffset(90, 28), {
    bg = THEME.CardBg, color = THEME.TextMain, size = 11, radius = 9,
})
local clearBtn = makeButton(ctrlCol, tr("BORRAR", "CLEAR"), UDim2.new(0, 196, 0, 36), UDim2.fromOffset(90, 28), {
    bg = THEME.CardBg, color = Color3.fromRGB(255, 120, 140), size = 11, radius = 9,
})

local function makeInput(parent, placeholder, value, pos, size)
    local tb = Instance.new("TextBox")
    tb.PlaceholderText  = placeholder
    tb.Text             = value or ""
    tb.Position         = pos
    tb.Size             = size
    tb.BackgroundColor3 = Color3.fromRGB(9, 13, 28)
    tb.TextColor3       = THEME.TextMain
    tb.Font             = Enum.Font.GothamBold
    tb.TextSize         = 11
    tb.ClearTextOnFocus = false
    addCorner(tb, 8)
    tb.Parent = parent
    return tb
end

local endpointBox = makeInput(ctrlCol, "Endpoint OpenAI / OpenRouter", CONFIG.AI.Endpoint, UDim2.new(0, 0, 0, 70),  UDim2.new(1, 0, 0, 30))
local apiKeyBox   = makeInput(ctrlCol, "API Key",                      CONFIG.AI.ApiKey,   UDim2.new(0, 0, 0, 106), UDim2.new(0.56, -3, 0, 30))
local modelBox    = makeInput(ctrlCol, "Model",                        CONFIG.AI.Model,    UDim2.new(0.58, 2, 0, 106), UDim2.new(0.42, -2, 0, 30))

makeLabel(terminalTab, "LOG", UDim2.new(0, 302, 0, 0), UDim2.fromOffset(100, 18), {
    size  = 14,
    font  = Enum.Font.GothamBlack,
    color = THEME.TextMain,
})

logScroll = Instance.new("ScrollingFrame")
logScroll.Position             = UDim2.new(0, 302, 0, 22)
logScroll.Size                 = UDim2.new(1, -302, 1, -22)
logScroll.BackgroundColor3     = THEME.CardBg
logScroll.BorderSizePixel      = 0
logScroll.ScrollBarThickness   = 5
logScroll.ScrollBarImageColor3 = THEME.Magenta
logScroll.CanvasSize           = UDim2.new()
logScroll.AutomaticCanvasSize  = Enum.AutomaticSize.Y
addCorner(logScroll, 14)
addStroke(logScroll, THEME.StrokeBlue, 1, 0.25)
logScroll.Parent = terminalTab

local logList = Instance.new("UIListLayout")
logList.Padding   = UDim.new(0, 4)
logList.SortOrder = Enum.SortOrder.LayoutOrder
logList.Parent    = logScroll

local logPad = Instance.new("UIPadding")
logPad.PaddingTop    = UDim.new(0, 10)
logPad.PaddingBottom = UDim.new(0, 10)
logPad.PaddingLeft   = UDim.new(0, 10)
logPad.PaddingRight  = UDim.new(0, 10)
logPad.Parent        = logScroll

aiToggleBtn.Activated:Connect(function()
    CONFIG.AI.Enabled = not CONFIG.AI.Enabled
    aiToggleBtn.Text = CONFIG.AI.Enabled and tr("IA API: ON", "AI API: ON") or tr("IA API: OFF", "AI API: OFF")
    aiToggleBtn.BackgroundColor3 = CONFIG.AI.Enabled and Color3.fromRGB(30, 110, 70) or THEME.CardBg
    CONFIG._save()
end)

autoPickBtn.Activated:Connect(function()
    autoPick = not autoPick
    CONFIG.AUTO_PICK = autoPick
    autoPickBtn.Text = autoPick and "AUTO PICK: ON" or "AUTO PICK: OFF"
    autoPickBtn.BackgroundColor3 = autoPick and Color3.fromRGB(70, 50, 150) or THEME.CardBg
    CONFIG._save()
end)

applyAiBtn.Activated:Connect(function()
    CONFIG.AI.Endpoint = trim(endpointBox.Text)
    CONFIG.AI.ApiKey   = trim(apiKeyBox.Text)
    CONFIG.AI.Model    = trim(modelBox.Text)
    CONFIG._save()
    addLog(tr("Configuración IA aplicada.", "AI config applied."))
end)

testAiBtn.Activated:Connect(function()
    task.spawn(function()
        local p = currentPred or predictLocal(nil)
        local r = requestAIPrediction(p)
        addLog(r and tr("TEST IA OK", "TEST AI OK") or tr("TEST IA falló o sin API Key", "TEST AI failed or missing API Key"))
    end)
end)

clearBtn.Activated:Connect(function()
    history    = {}
    seenRounds = {}
    saveHistory()
    refreshStats()
    refreshHistory()
    addLog(tr("Historial borrado.", "History cleared."))
end)

local navBar = makeFrame(mainFrame, UDim2.new(0, 0, 1, -44), UDim2.new(1, 0, 0, 40), THEME.BgDeep)
navBar.BackgroundTransparency = 1

local navLayout = Instance.new("UIListLayout")
navLayout.FillDirection       = Enum.FillDirection.Horizontal
navLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
navLayout.VerticalAlignment   = Enum.VerticalAlignment.Center
navLayout.Padding             = UDim.new(0, 10)
navLayout.SortOrder           = Enum.SortOrder.LayoutOrder
navLayout.Parent              = navBar

local tabsDef = {
    { "Main",     "PREDICTOR",                       118 },
    { "Stats",    tr("ESTADÍSTICAS", "STATS"),       112 },
    { "History",  tr("HISTORIAL",    "HISTORY"),     104 },
    { "Terminal", tr("CONSOLA",      "CONSOLE"),     104 },
}

local tabButtons = {}
local function selectTab(name)
    activeTab = name
    for k, frame in pairs(tabFrames) do
        frame.Visible = (k == name)
    end
    for k, btn in pairs(tabButtons) do
        btn.BackgroundTransparency = (k == name) and 0 or 1
        btn.TextColor3             = (k == name) and THEME.TextMain or THEME.TextSub
    end
    if name == "Stats"   then refreshStats()   end
    if name == "History" then refreshHistory() end
end

for idx, def in ipairs(tabsDef) do
    local key, label, width = def[1], def[2], def[3]
    local btn = makeButton(navBar, label, UDim2.new(), UDim2.fromOffset(width, 34), {
        bg     = THEME.CardBg,
        color  = THEME.TextSub,
        size   = 9,
        radius = 17,
    })
    btn.LayoutOrder            = idx
    btn.BackgroundTransparency = 1
    tabButtons[key] = btn
    btn.Activated:Connect(function()
        selectTab(key)
    end)
end
selectTab("Main")

local helpWin = makeFrame(gui, UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(640, 440), THEME.CardBg, 22)
helpWin.Name        = "ChocolaHelp"
helpWin.AnchorPoint = Vector2.new(0.5, 0.5)
helpWin.ZIndex      = 200
helpWin.Visible     = false
addGradient2(helpWin, Color3.fromRGB(10, 16, 40), Color3.fromRGB(28, 12, 48), 135)
addStroke(helpWin, THEME.White, 1.5, 0.1)
addScale(helpWin, CONFIG.HELP_SCALE)

local helpTextEs = table.concat({
    '<font color="#38d9ff"><b>ESPAÑOL</b></font>',
    '<font color="#ff6b81"><b>AVISO IMPORTANTE:</b></font> Este script NO predice al 100% ni garantiza que ganes. Los dados los genera el servidor al azar; unas veces ganas y otras pierdes. Es una ayuda estadística (historial y probabilidad), no un oráculo.',
    '<font color="#ffd166"><b>Objetivo:</b></font> Color Dice de SAB RNG. 6 colores y 4 dados; ganas si tu color sale MÁS veces que el del rival. Empate = se relanza.',
    '<font color="#ffd166"><b>AUTO: ON/OFF</b></font> — En ON predice y elige el color MÁS probable cuando quedan 6 s de la fase Color (el color del rival es secreto hasta Rolling; solo se ve si ya eligió). En OFF solo predice con PREDICT.',
    '<font color="#ffd166"><b>PREDICT</b></font> — Recalcula la predicción local; la IA API está activada por defecto y también consulta si tiene key.',
    '<font color="#ffd166"><b>Tus dados</b></font> — 6 colores. Borde verde = recomendado; magenta = backup. Si varios colores están casi empatados en probabilidad, elige al azar entre ellos para no repetir siempre el mismo. AUTO nunca usa un color forzado.',
    '<font color="#ffd166"><b>UMBRAL -/+</b></font> — Confianza mínima (10%–95%) para AUTO PICK.',
    '<font color="#ffd166"><b>AUTO PICK</b></font> — En CONSOLA; elige con el umbral cuando AUTO está OFF. OFF por defecto.',
    '<font color="#ffd166"><b>CONSOLA</b></font> — IA API (endpoint, key, modelo), Auto Pick, explorador del ColorDiceMachine/remotes y log.',
    '<font color="#ffd166"><b>Minimizar</b></font> — El botón "-" deja solo la barra superior. Pulsa la barra o RightShift para restaurar.',
    '<font color="#ffd166"><b>Discord:</b></font> <font color="#38d9ff">' .. DISCORD_INVITE .. '</font>',
}, "\n\n")

local helpTextEn = table.concat({
    '<font color="#38d9ff"><b>ENGLISH</b></font>',
    '<font color="#ff6b81"><b>IMPORTANT NOTICE:</b></font> This script does NOT predict with 100% accuracy and does NOT guarantee a win. The server rolls the dice randomly; sometimes you win and sometimes you lose. It is a statistical aid (history and probability), not an oracle.',
    '<font color="#ffd166"><b>Goal:</b></font> SAB RNG Color Dice. 6 colors, 4 dice; you win if your color rolls MORE times than the opponent. Tie = round rerolls.',
    '<font color="#ffd166"><b>AUTO: ON/OFF</b></font> — When ON, predicts and picks the MOST likely color with 6 s left in the Color phase (the opponent color is secret until Rolling; only whether they picked is shown). When OFF, only PREDICT computes.',
    '<font color="#ffd166"><b>PREDICT</b></font> — Recomputes the local prediction; AI API is enabled by default and also asks the AI if a key is set.',
    '<font color="#ffd166"><b>Your dice</b></font> — All 6 colors. Green border = recommended; magenta = backup. If several colors are nearly tied in probability, it picks randomly among them so it does not always repeat the same one. AUTO never uses a forced color.',
    '<font color="#ffd166"><b>THRESHOLD -/+</b></font> — Minimum confidence (10%–95%) for AUTO PICK.',
    '<font color="#ffd166"><b>AUTO PICK</b></font> — In CONSOLA; picks using the threshold when AUTO is OFF. Defaults to OFF.',
    '<font color="#ffd166"><b>CONSOLA</b></font> — AI API (endpoint, key, model), Auto Pick, ColorDiceMachine/remotes explorer and log.',
    '<font color="#ffd166"><b>Minimize</b></font> — The "-" button leaves only the top bar. Click the bar or RightShift to restore.',
    '<font color="#ffd166"><b>Discord:</b></font> <font color="#38d9ff">' .. DISCORD_INVITE .. '</font>',
}, "\n\n")

local helpCloseBtn = makeButton(helpWin, "CLOSE / CERRAR", UDim2.new(1, -134, 0, 12), UDim2.fromOffset(120, 28), {
    bg = Color3.fromRGB(34, 46, 96), color = THEME.TextMain, size = 9, radius = 13,
})
helpCloseBtn.Activated:Connect(function()
    helpWin.Visible = false
end)

local dragHandle = Instance.new("Frame")
dragHandle.Name                   = "DragHandle"
dragHandle.Position               = UDim2.new(0, 18, 0, 12)
dragHandle.Size                   = UDim2.new(0, 430, 0, 44)
dragHandle.BackgroundTransparency = 1
dragHandle.Active                 = true
dragHandle.ZIndex                 = 20
dragHandle.Parent                 = mainFrame

local dragging, dragStart, startPos = false, nil, nil
dragHandle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging  = true
        dragStart = input.Position
        startPos  = mainFrame.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

local miniBar = Instance.new("TextButton")
miniBar.Position         = UDim2.new(0.5, 0, 0, 12)
miniBar.Size             = UDim2.fromOffset(450, 66)
miniBar.AnchorPoint      = Vector2.new(0.5, 0)
miniBar.AutoButtonColor  = false
miniBar.ClipsDescendants = true
miniBar.Visible          = false
miniBar.ZIndex           = 100
miniBar.Text             = ""
addCorner(miniBar, 20)
addGradient2(miniBar, Color3.fromRGB(12, 18, 42), Color3.fromRGB(28, 12, 48), 135)
addStroke(miniBar, THEME.White, 1.4, 0.15)
addScale(miniBar, CONFIG.MINI_SCALE)
miniBar.Parent = gui

local function toggleMinimize()
    isMinimized       = not isMinimized
    mainFrame.Visible = not isMinimized
    miniBar.Visible   = isMinimized
end

miniBar.Activated:Connect(toggleMinimize)
UserInputService.InputBegan:Connect(function(input, gp)
    if not gp and input.KeyCode == Enum.KeyCode.RightShift then
        toggleMinimize()
    end
end)

local function onMatchState(state)
    if type(state) ~= "table" then
        lastState = nil
        return
    end
    lastState = state

    local id          = tostring(state.Id)
    local phase       = state.Phase
    local pickedYou   = state.PickedYou
    local pickedRival = state.PickedRival
    local winner      = state.Result and state.Result.Winner or nil
    local remaining   = state.PickEnds and string.format("%.1fs", math.max(0, (tonumber(state.PickEnds) or 0) - os.time())) or "nil"

    local sig = table.concat({
        tostring(phase),
        id,
        tostring(pickedYou),
        tostring(pickedRival),
        tostring(state.Same),
        tostring(winner),
    }, "|")

    if CONFIG._lastStateSig ~= sig then
        CONFIG._lastStateSig = sig
        addLog(string.format(
            tr(
                "[STATE] Fase=%s | Picked tú=%s rival=%s | Same=%s | restante=%s | Winner=%s",
                "[STATE] Phase=%s | Picked you=%s rival=%s | Same=%s | remaining=%s | Winner=%s"
            ),
            tostring(phase), tostring(pickedYou), tostring(pickedRival),
            tostring(state.Same), remaining, tostring(winner)
        ))
    end

    if phase == "Color" and CONFIG._lastColorId ~= id then
        CONFIG._lastColorId     = id
        CONFIG._autoWaitId      = nil
        CONFIG._uniformCycleKey = id
        CONFIG._uniformPickKey  = nil
        local initPred = predictLocal(state.Opponent)
        updatePredictionUI(initPred)
        addLog(string.format(
            tr(
                "[AUTO] Fase Color iniciada · predicción inicial: %s | otra opción %s | %d%% | historial %d rondas | sesgo=%s (chi2=%.2f)",
                "[AUTO] Color phase started · initial prediction: %s | alt option %s | %d%% | history %d rounds | bias=%s (chi2=%.2f)"
            ),
            tostring(initPred.primary),
            tostring(initPred.backup),
            math.floor(initPred.confidence * 100 + 0.5),
            #history,
            tostring(initPred.hasBias),
            tonumber(initPred.chi2) or 0
        ))
    end

    if state.Result and type(state.Result.Rounds) == "table" then
        for rIdx, rColors in ipairs(state.Result.Rounds) do
            local key = id .. ":" .. tostring(rIdx)
            if not seenRounds[key] and isValidDiceList(rColors) then
                seenRounds[key] = true
                local rec = {
                    id     = state.Id,
                    round  = rIdx,
                    colors = { rColors[1], rColors[2], rColors[3], rColors[4] },
                }
                table.insert(history, rec)
                while #history > CONFIG.HISTORY_MAX do
                    table.remove(history, 1)
                end
                saveHistory()
                addLog(string.format(
                    tr("Ronda nueva: %s, %s, %s, %s", "New round: %s, %s, %s, %s"),
                    rec.colors[1], rec.colors[2], rec.colors[3], rec.colors[4]
                ))
                if activeTab == "Stats"   then refreshStats()   end
                if activeTab == "History" then refreshHistory() end
            end
        end
    end

    if pickedYou then
        if CONFIG._manualPickLogId ~= id then
            CONFIG._manualPickLogId = id
            addLog(tr(
                "[AUTO] Picked tú=true: tu color ya está elegido; AUTO no toca el pick",
                "[AUTO] Picked you=true: your color is already chosen; AUTO will not touch the pick"
            ))
        end
        return
    end

    if phase == "Color" then
        if autoMode then
            local pred = predictLocal(state.Opponent)
            updatePredictionUI(pred)
            if CONFIG.AI.Enabled and trim(CONFIG.AI.ApiKey) ~= "" then
                addLog("AUTO: asking AI for duel " .. id)
                task.spawn(function()
                    requestAIPrediction(pred)
                end)
            end
            setStatus("READY", "READY", string.format("AUTO -> %s | backup %s | %d%%",
                tostring(pred.primary), tostring(pred.backup), math.floor(pred.confidence * 100 + 0.5)
            ))
        else
            setStatus("IDLE", "IDLE", tr("AUTO OFF · pulsa PREDICT", "AUTO OFF · press PREDICT"))
        end
    end
end

setStatus("READY", "READY", tr("Historial cargado: ", "History loaded: ") .. tostring(#history) .. tr(" rondas", " rounds"))
addLog(tr("Historial cargado: ", "History loaded: ") .. tostring(#history) .. tr(" rondas", " rounds"))
addLog(tr("CHOCOLA DICE PREDICTOR cargado. RightShift = minimizar/restaurar · Discord: ", "CHOCOLA DICE PREDICTOR loaded. RightShift = minimize/restore · Discord: ") .. DISCORD_INVITE)
addLog(tr("AVISO: no predice al 100% ni garantiza ganar; los dados los sortea el servidor.", "NOTICE: does not predict with 100% accuracy or guarantee a win; dice are rolled by the server."))
addLog(tr(
    "Idioma detectado: " .. CONFIG.LANG_LABEL .. ' (si no es correcto, pon CONFIG.FORCE_LANG = "es" o "en")',
    "Detected language: " .. CONFIG.LANG_LABEL .. ' (if wrong, set CONFIG.FORCE_LANG = "es" or "en")'
))

return {
    CONFIG       = CONFIG,
    predictLocal = predictLocal,
    onMatchState = onMatchState,
    GUI          = gui,
}