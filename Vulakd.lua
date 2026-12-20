-- Fіlе Dеоbfuѕсatеd Usіng LеаκD
-- https://leakd.fr

local function f1(p1, p2, key)
  local v1 = 1
  local v2

  while true do
    if v1 <= 2 then
      if v1 <= 1 then
        v2 = {}
        v1 = 2
      else
        for i = 1, p2 do
          v2[i] = {}
        end

        v1 = 3
      end
    elseif v1 <= 3 then
      for j = 1, #p1 do
        local v3 = p1[j]

        for k = 1, #v3 do
          local v4 = v3[k]
          local v5 = v4[3]

          if v4[4] then
            v5 = v2[v5]
          end

          v2[v4[1]][v4[2]] = v5
        end

        p1[j] = nil
      end

      v1 = 4
    else
      return v2[key]
    end
  end
end

local v6 = 1
local v7, f2, v8

while true do
  if v6 <= 2 then
    if v6 <= 1 then
      v6 = 2
    else
      do
        local v9 = 0
        local floor = math.floor
        local v10 = setmetatable({}, {
          __index = function(object, key2)
            local v11 = 1
            local char

            while true do
              if v11 <= 1 then
                char = string.char(key2 - 1)
                v11 = 2
              elseif v11 <= 2 then
                object[key2] = char
                v11 = 3
              else
                return char
              end
            end
          end,
        })
        local v12 = 2
        local live = {}

        local function f3()
          local v13 = 1
          local count, v14

          while true do
            if v13 <= 2 then
              if v13 <= 1 then
                if #live == 0 then
                  v9 = (v9 * 77 + 30797664768985) % 35184372088832

                  repeat
                    v12 = v12 * 97 % 257
                  until v12 ~= 1

                  local v15 = v12 % 32
                  local v16 = 13 - (v12 - v15) / 32
                  local v17 = floor(v9 / 2 ^ v16) % 4294967296 / 2 ^ v15
                  local v18 = floor(v17 % 1 * 4294967296) + floor(v17)
                  local v19 = v18 % 65536
                  local v20 = (v18 - v19) / 65536

                  live = {
                    v19 % 256, (v19 - v19 % 256) / 256, v20 % 256, (v20 - v20 % 256) / 256,
                  }
                end

                v13 = 2
              else
                count = #live
                v13 = 3
              end
            elseif v13 <= 3 then
              v14 = live[count]
              v13 = 4
            elseif v13 <= 4 then
              live[count] = nil
              v13 = 5
            else
              return v14
            end
          end
        end

        local index = {}

        v7 = setmetatable({}, { __index = index, __metatable = nil })

        function f2(p3, key3)
          local v21 = 1
          local index2

          while true do
            if v21 <= 1 then
              index2 = index
              v21 = 2
            elseif v21 <= 2 then
              if index2[key3] then
                return key3
              end

              live = {}
              v9 = key3 % 35184372088832
              v12 = key3 % 255 + 2
              local count2 = #p3
              local v22 = {}
              local v23 = 206
              local byte = string.byte

              for m = 1, count2 do
                v23 = (byte(p3, m) + f3() + v23) % 256
                v22[m] = v10[v23 + 1]
              end

              index2[key3] = table.concat(v22)
              v21 = 3
            else
              return key3
            end
          end
        end
      end

      v6 = 3
    end
  elseif v6 <= 3 then
    v8 = {
      v7[f2("\27f\7~\163\15", 35087823209689)], v7[f2("\242W#A", 30951066369231)],
      v7[f2("\7đ>\149̡", 31185473477269)], v7[f2("\238?\226\184@\216", 26135257979761)],
      v7[f2("\24\190v\226", 19313540703550)],
      v7[f2("\191b\243\26\128\141K\178\235", 26086976770984)], v7[f2("\137", 1427372572563)],
      v7[f2("\138\131b\5\250\148", 2567488392289)], v7[f2("\156", 21177175274579)],
      v7[f2("\214", 31766496137379)], v7[f2("\\r\236\183", 9710407580629)],
      v7[f2("[\137y\201", 2631019720419)], v7[f2("_\243Mܟ\18", 13663102504461)],
      v7[f2('E\232\215Mc"\22\222\17', 23837022399012)], v7[f2("", 34863764889026)],
      v7[f2("\144", 11832927861858)], v7[f2("\130", 10048691947252)],
      v7[f2("a\230\230", 19859629436905)], v7[f2("\179y\194", 5328751508400)],
      v7[f2("\156", 18969106213420)],
      v7[f2(
        "\141^\211jiHͬ\142J\n\202m\29\160Rh\179ɵ\1794\135԰\163R\210Vi\217\207\247\247\173\195",
        21800985551316
      )],
      v7[f2("qԹf;!\233\\\189\141\t\213w\168q\133\128\246\243", 5373014440294)],
      v7[f2("\19\227$\210gf/\14", 9183989505254)],
      v7[f2(
        "\160d\247|\174\8`ʷ\210ɹ\245'\203\217y%\153\211\5!\1583\15\245\246\231\222",
        32448844059846
      )],
      v7[f2(
        "$u&\20DXs\185\160\217ߧ\1462\179_\160 \253!\173j\163\254\224\21Aq\177z_\22\3\228\228\22\224\226\8\\\127\183",
        7035775370503
      )],
      v7[f2("=\150\203\228\150\194", 27427340093780)],
      v7[f2("U\238G>\6\181u\132\15\193\184{5", 7077555092337)],
      v7[f2(
        '\161\244\31g\t!J\246\196\23\194tB\214\203\18ͭ\160\136\r-i##\143"\230n\237\181\30r\144\231\153\202k\3\185\191|\127\174\203\253\149\148\213z\170',
        28870308312036
      )],
      v7[f2("\175", 34336110165143)], v7[f2("\203\237", 3491321354900)],
      v7[f2("l\128\202|N\11\233\250࣡\167\253\251ҕtq\137", 25428621688205)],
      v7[f2("\28\233\236\132u\231\186\25\231\131\236\155᨜\225\181", 19185334427849)],
      v7[f2("\141\146)\130", 8818195317401)], v7[f2("\18c\202w\240", 32427438412312)],
      v7[f2("-\252\147\28\190e\224@H̯\238Gb", 6274634682086)],
      v7[f2("\174!\183\2336\133\188G;\171\18\139\207o\169\178", 27175172470840)],
      v7[f2("\195\209ީF\168", 18836306036452)], v7[f2("2", 29865806891705)],
      v7[f2("\153", 26787820405199)], v7[f2("\225", 17939603615555)],
      v7[f2("\249\186\1630\18ɜ\167M\243\180\210@\232TC\27\\\2142\\.G", 6207789849579)],
      v7[f2("¯T", 28383326834394)], v7[f2("5\248\129\199\5\157R\158\31\141", 32118541620447)],
      v7[f2("\194\135\28\236\r\218", 5515058160882)], v7[f2("\226", 14394677615785)],
      v7[f2("䧇\235\4Ԯ", 20772559730259)], v7[f2("ފ\234\195 \158\255", 29584593516558)],
      v7[f2("e\1520\233\146\199\31\220c\251", 34579336626449)],
      v7[f2("NSW\247", 15460977673838)], v7[f2("|̖F\201", 2674037466950)],
      v7[f2("1tZ\221%i\170", 17573581318927)], v7[f2("ъ\144\3\239\178k", 17730582871796)],
      v7[f2("\128\219\254.\139", 23937435373878)], v7[f2("\243\216G\1434g", 27113588841119)],
      v7[f2("t&\189\5\242", 7935676192408)], v7[f2("\156!anY\2", 19602739418849)],
      v7[f2(
        "\197tѕ\244\192\138\1\15\175U\168Vᡏ/n\1674\18\202\236J\199;\137\246\18a\139\157)M$q\193\138\2\139\214\243\253\237\6\180\164\24!\176",
        5719826522289
      )],
      v7[f2("\183", 17099321679761)],
      v7[f2(
        "\224\0n\181\144M#\156&k\225\28\227\202\221\237V\145kdT\5q\242\234f\166\238\228$\231&\240\2\5\26Z\213\11\203r\185",
        9507692963011
      )],
      v7[f2(
        "mA\153\217/p˵\238\29in\r\198\239H\227a\221\8\27&\138!\208\0t\156\134fv\149\18\165\159\209\237f<h\205",
        10864796523992
      )],
      v7[f2("{\211\254\15\21", 23903743175499)], v7[f2("\167\0304*i\175\24", 9584266500658)],
      v7
        [f2("\127\149\144[\215h\205\19\204)\166\165x\226\158\15\15⎽i6\12mC\16", 33957430451576)],
      v7[f2("w\130\4⍗", 24230453596335)],
      v7[f2(
        "\136\158\220\29c\194F\203縃}&b\202EK\183\177\229\232\248\190K\221U\178",
        16865945354956
      )],
      v7
        [f2("\161\167\189\0\189|{\184#:\178\166L\235R\170{\8\133\21\175\1555j1\29", 2583317690678)],
      v7[f2("\141\15\250 \25?}\150", 15739703587653)],
      v7[f2(
        "\2362\7\214P\192\n\17\184/DzɆ\170\171\153\140\241\183v\2\138\196l\222-H\193\24L\2",
        31526248110298
      )],
      v7[f2("\208\0\202&^", 22673849311872)],
    }
    v6 = 4
  else
    local function f4(p4, p5, env, p6, p7, p8, p9, p10, p11, p12, p13, p14, ...)
      local v24, v25

      local function f5(...)
        while true do
          return { [-15627329] = v25(v24, ...), ... }
        end
      end

      local v26, v27, v28

      local function f6(p15)
        v27(v26 .. v28(p15), 0)
      end

      local v29, v30, v31, v32, v33

      local function f7()
        local v34 = 1
        local v35, v36

        while true do
          if v34 <= 2 then
            if v34 <= 1 then
              v35 = v31 and v31()
              v34 = 2
            else
              if not v35 then
                return v32
              end

              v34 = 3
            end
          elseif v34 <= 3 then
            v36 = v33[v35]
            v34 = 4
          elseif v34 <= 4 then
            if not v36 then
              v36 = { [v29] = 0, [v30] = 0 }
              v33[v35] = v36
            end

            v34 = 5
          else
            return v36
          end
        end
      end

      local function f8(p16, p17)
        local v37 = 1
        local v38

        while true do
          if v37 <= 2 then
            if v37 <= 1 then
              if p17 == 0 then
                return nil
              end

              v37 = 2
            else
              v38 = p16[v29] - p17 + 1
              v37 = 3
            end
          elseif v37 <= 3 then
            if v38 < 1 then
              return nil
            end

            v37 = 4
          else
            return p16[v38]
          end
        end
      end

      local v39, g

      local function f9(p18, p19)
        local v40 = 1
        local v41

        while true do
          if v40 <= 2 then
            if v40 <= 1 then
              if p19 == 0 then
                return g
              end

              v40 = 2
            else
              v41 = f8(p18, p19)
              v40 = 3
            end
          elseif v40 <= 3 then
            if v41 then
              if not v41[1] and v39 and v41[2] then
                v41[1] = v39(v41[2])
              end

              return v41[1]
            end

            v40 = 4
          else
            if v39 then
              return v39(p19 + 1)
            end

            break
          end
        end
      end

      local v42, v43, v44

      local function f10(p20, p21, ...)
        local count3

        local function f11(p22, p23)
          local v45 = 1
          local v46

          while true do
            if v45 <= 1 then
              v46 = p21(p22, p23)
              v45 = 2
            elseif v45 <= 2 then
              if #p20 ~= count3 then
                v27(v43, 2)
              end

              v45 = 3
            else
              return v46
            end
          end
        end

        local v47 = 1

        while true do
          if v47 <= 2 then
            if v47 <= 1 then
              if p21 == nil then
                return v44(p20, ...)
              end

              v47 = 2
            else
              if type(p21) ~= v42 then
                return v44(p20, p21, ...)
              end

              v47 = 3
            end
          elseif v47 <= 3 then
            count3 = #p20
            v47 = 4
          else
            return v44(p20, f11, ...)
          end
        end
      end

      local v48, v49

      local function f12(p24)
        local v50 = 1
        local v51, v52, v53, v54

        while true do
          if v50 <= 4 then
            if v50 <= 2 then
              if v50 <= 1 then
                if type(p24) == v42 then
                  if v39 then
                    return v39(p24)
                  end

                  return nil
                end

                v50 = 2
              else
                v51 = f7()
                v50 = 3
              end
            elseif v50 <= 3 then
              v52 = v49(p24) or 1
              v50 = 4
            else
              v53 = f8(v51, 1)
              v50 = 5
            end
          elseif v50 <= 6 then
            if v50 <= 5 then
              v54 = v53 and v53[5] or 0
              v50 = 6
            else
              if v54 == 0 and v51[v29] > 0 and v52 > v51[v29] then
                return v27(v48, 2)
              end

              v50 = 7
            end
          elseif v50 <= 7 then
            if v54 > 0 then
              if v52 <= v54 then
                return v39(v52 + 1)
              end

              local v55 = f8(v51, v52 - v54)

              if v55 then
                if not v55[1] and v39 and v55[2] then
                  v55[1] = v39(v55[2])
                end

                return v55[1]
              end

              return v39(v52 + 1)
            end

            v50 = 8
          else
            return f9(v51, v52)
          end
        end
      end

      local v56, v57, v58, v59, v60

      local function f13(key4, g2)
        local v61 = 1
        local v62

        while true do
          if v61 <= 3 then
            if v61 <= 1 then
              v62 = f7()
              v61 = 2
            elseif v61 <= 2 then
              if type(key4) == v56 then
                local v63 = f8(v62, 1)
                local v64 = v63 and v63[5] or 0

                if v64 > 0 then
                  if key4 <= v64 then
                    return v59(key4 + 1, g2)
                  end

                  key4 = key4 - v64
                end

                if key4 == 0 then
                  g = g2
                  return
                end

                local v65 = f8(v62, key4)

                if v65 then
                  v65[1] = g2

                  if v59 and v65[2] then
                    v59(v65[2], g2)
                  end

                  return v65[2]
                end

                if v59 then
                  return v59(key4 + 1, g2)
                end

                v27(v57, 2)
              end

              v61 = 3
            else
              if v60[key4] then
                v27(v58, 2)
              end

              v61 = 4
            end
          elseif v61 <= 4 then
            if v59 then
              v59(key4, g2)
            end

            v61 = 5
          elseif v61 <= 5 then
            for n = 1, v62[v29] do
              if v62[n][2] == key4 then
                v62[n][1] = g2
              end
            end

            v61 = 6
          else
            return key4
          end
        end
      end

      local v66

      local function f14(p25, p26)
        local v67 = 1
        local v68, v69

        while true do
          if v67 <= 1 then
            v68, v69 = v66(p25, p26)
            v67 = 2
          elseif v67 <= 2 then
            if v68 and v59 then
              v59(v68, g)
            end

            v67 = 3
          else
            return v68, v69
          end
        end
      end

      local v70, v71, v72, v73, v74

      local function f15(p27, p28)
        local v75 = 1
        local v76, v77, v78, v79, v80

        while true do
          if v75 <= 5 then
            if v75 <= 2 then
              if v75 <= 1 then
                if type(p27) ~= v70 then
                  return v27(p27, p28)
                end

                v75 = 2
              else
                v76 = f7()
                v75 = 3
              end
            elseif v75 <= 3 then
              v77 = f8(v76, 1)
              v75 = 4
            elseif v75 <= 4 then
              v78 = v77 and v77[5] or 0
              v75 = 5
            else
              v79 = v49(p28) or 1
              v75 = 6
            end
          elseif v75 <= 7 then
            if v75 <= 6 then
              if v79 == 0 then
                return v27(p27, 0)
              end

              v75 = 7
            else
              if v78 > 0 then
                return v27(p27, v79)
              end

              v75 = 8
            end
          elseif v75 <= 8 then
            v80 = f8(v76, v79)
            v75 = 9
          elseif v75 <= 9 then
            if v80 then
              local v81 = v80[4] or v80[3] and v80[3][8140995] or 0
              return v27((v74 or v72) .. v71 .. v81 .. v73 .. p27, 0)
            end

            v75 = 10
          else
            return v27(p27, v79)
          end
        end
      end

      local v82, v83

      local function f16(...)
        local v84 = 1
        local v85, v86, v87, v88, v89, v90

        while true do
          if v84 <= 5 then
            if v84 <= 2 then
              if v84 <= 1 then
                v85 = v25(v24, ...)
                v84 = 2
              else
                if v85 == 0 then
                  return v27(v82, 2)
                end

                v84 = 3
              end
            elseif v84 <= 3 then
              v86 = ...
              v84 = 4
            elseif v84 <= 4 then
              if v86 then
                return ...
              end

              v84 = 5
            else
              v87 = f7()
              v84 = 6
            end
          elseif v84 <= 7 then
            if v84 <= 6 then
              v88 = f8(v87, 1)
              v84 = 7
            else
              v89 = v88 and v88[4] or 0
              v84 = 8
            end
          elseif v84 <= 8 then
            v90 = v85 > 1 and v25(2, ...) or v83
            v84 = 9
          elseif v84 <= 9 then
            if type(v90) == v70 then
              return v27((v74 or v72) .. v71 .. v89 .. v73 .. v90, 0)
            end

            v84 = 10
          else
            return v27(v90, 0)
          end
        end
      end

      local v91, v92

      local function f17(p29, ...)
        local v93 = 1
        local live2, v94, v95, v96

        while true do
          if v93 <= 3 then
            if v93 <= 1 then
              live2 = f7()
              v93 = 2
            elseif v93 <= 2 then
              v94 = live2[v29]
              v93 = 3
            else
              v95 = live2[v30]
              v93 = 4
            end
          elseif v93 <= 4 then
            v96 = f5(v92(p29, ...))
            v93 = 5
          elseif v93 <= 5 then
            if not v96[1] then
              for i6 = v94 + 1, live2[v29] do
                live2[i6] = nil
              end

              live2[v29] = v94
              live2[v30] = v95
            end

            v93 = 6
          else
            return v91(v96, 1, v96[-15627329])
          end
        end
      end

      local v97

      local function f18(p30, p31, ...)
        local v98 = 1
        local live3, v99, v100, v101

        while true do
          if v98 <= 3 then
            if v98 <= 1 then
              live3 = f7()
              v98 = 2
            elseif v98 <= 2 then
              v99 = live3[v29]
              v98 = 3
            else
              v100 = live3[v30]
              v98 = 4
            end
          elseif v98 <= 4 then
            v101 = f5(v97(p30, p31, ...))
            v98 = 5
          elseif v98 <= 5 then
            if not v101[1] then
              for i7 = v99 + 1, live3[v29] do
                live3[i7] = nil
              end

              live3[v29] = v99
              live3[v30] = v100
            end

            v98 = 6
          else
            return v91(v101, 1, v101[-15627329])
          end
        end
      end

      local v102, v103, v104, v105

      local function f19(text)
        local v106 = 1
        local seen

        while true do
          if v106 <= 1 then
            if type(text) ~= v70 then
              return
            end

            v106 = 2
          elseif v106 <= 2 then
            seen = {}
            v106 = 3
          else
            for i8 = 1, #text do
              local sub = text:sub(i8, i8)

              if not string[v102](v103, sub, 1, true) then
                v27(v104, 2)
              end

              if seen[sub] then
                v27(v105, 2)
              end

              seen[sub] = true
            end

            break
          end
        end
      end

      local v107, v108, v109, v110, v111, v112, v113, v114, v115, v116, v117

      local function f20(key5, p32, text2)
        local v118 = 1
        local text3, v119, v120, v121, v122, live4, v123

        while true do
          if v118 <= 7 then
            if v118 <= 3 then
              if v118 <= 1 then
                if type(key5) == v110 then
                  local v124 = v33[key5]

                  if not v124 or v124[v29] == 0 then
                    return v116(key5, p32, text2)
                  end

                  local v125 = v49(p32) or 0
                  local v126

                  if v125 == 0 then
                    v126 = v124[v124[v29]]
                  else
                    v126 = v124[v124[v29] - v125 + 1]
                  end

                  if type(text2) ~= v70 then
                    return v116(key5, p32, text2)
                  end

                  f19(text2)

                  if not v126 then
                    if type(text2) ~= v70 then
                      return nil
                    end

                    local v127 = {}
                    return v91(v127, 1, #text2)
                  end

                  local v128 = v126[3]
                  local live5 = {}

                  for i9 = 1, #text2 do
                    local sub2 = text2:sub(i9, i9)

                    if sub2 == v29 then
                      live5[i9] = v128 and v128[479863] or v108
                    elseif sub2 == v109 then
                      live5[i9] = v74
                    elseif sub2 == v111 then
                      live5[i9] = v126[4] or v128 and v128[8140995] or -1
                    elseif sub2 == v112 then
                      live5[i9] = v126[2]
                    elseif sub2 == v113 then
                      live5[i9] = v128 and #(v128[12944156] or {}) or 0
                      live5[i9 + 1] = v128 and v128[5447540] or false
                    else
                      live5[i9] = nil
                    end
                  end

                  local count4 = #text2

                  if text2:find(v113) then
                    count4 = count4 + 1
                  end

                  return v91(live5, 1, count4)
                end

                v118 = 2
              elseif v118 <= 2 then
                text3 = p32
                v118 = 3
              else
                if type(key5) == v56 and key5 < 0 then
                  v27(v114, 2)
                end

                v118 = 4
              end
            elseif v118 <= 5 then
              if v118 <= 4 then
                f19(text3)
                v118 = 5
              else
                v119 = f7()
                v118 = 6
              end
            elseif v118 <= 6 then
              if type(key5) == v56 then
                local v129 = f8(v119, 1)
                local v130 = v129 and v129[5] or 0

                if v130 > 0 then
                  if key5 <= v130 then
                    return v116(key5 + 1, text3)
                  end

                  key5 = key5 - v130
                end
              end

              v118 = 7
            else
              if type(key5) == v56 then
                if key5 == 0 then
                  if type(text3) ~= v70 then
                    return v116(key5, text3)
                  end

                  local live6 = {}

                  for i10 = 1, #text3 do
                    local sub3 = text3:sub(i10, i10)

                    if sub3 == v29 then
                      live6[i10] = v107
                    elseif sub3 == v109 then
                      live6[i10] = v115
                    elseif sub3 == v111 then
                      live6[i10] = -1
                    elseif sub3 == v112 then
                      live6[i10] = f20
                    elseif sub3 == v113 then
                      live6[i10] = 0
                    else
                      live6[i10] = nil
                    end
                  end

                  return v91(live6, 1, #text3)
                end

                v120 = f8(v119, key5)

                if not v120 then
                  if v119[v29] > 0 and type(text3) == v70 then
                    local v131 = {}
                    local count5 = #text3

                    if text3:find(v113) then
                      count5 = count5 + 1
                    end

                    return v91(v131, 1, count5)
                  end

                  return v116(key5 + 1, text3)
                end

                v121 = v120[2]
              else
                if not v117[key5] then
                  return v116(key5, text3)
                end

                v121 = key5
                v120 = { [2] = key5, [3] = v117[key5] }
              end

              v118 = 8
            end
          elseif v118 <= 10 then
            if v118 <= 8 then
              if type(text3) ~= v70 then
                return v116(key5, text3)
              end

              v118 = 9
            elseif v118 <= 9 then
              v122 = v120 and v120[3]
              v118 = 10
            else
              live4 = {}
              v118 = 11
            end
          elseif v118 <= 12 then
            if v118 <= 11 then
              for i11 = 1, #text3 do
                local sub4 = text3:sub(i11, i11)

                if sub4 == v29 then
                  live4[i11] = v122 and v122[479863] or v108
                elseif sub4 == v109 then
                  live4[i11] = v74
                elseif sub4 == v111 then
                  live4[i11] = v120 and v120[4] or v122 and v122[8140995] or -1
                elseif sub4 == v112 then
                  live4[i11] = v121
                elseif sub4 == v113 then
                  live4[i11] = v122 and #(v122[12944156] or {}) or 0
                  live4[i11 + 1] = v122 and v122[5447540] or false
                else
                  live4[i11] = nil
                end
              end

              v118 = 12
            else
              v123 = #text3
              v118 = 13
            end
          elseif v118 <= 13 then
            if text3:find(v113) then
              v123 = v123 + 1
            end

            v118 = 14
          else
            return v91(live4, 1, v123)
          end
        end
      end

      local v132, v133, v134

      local function f21(...)
        local v135 = 1
        local v136, v137, v138, v139, v140, list, v141

        while true do
          if v135 <= 4 then
            if v135 <= 2 then
              if v135 <= 1 then
                v136 = f5(...)
                v135 = 2
              else
                v137 = v136[1]
                v135 = 3
              end
            elseif v135 <= 3 then
              if type(v137) == v110 then
                v138 = v33[v137] or { [v29] = 0 }
                v140 = v136[2]
                v139 = v49(v136[3]) or 0
              else
                v138 = f7()
                v140 = v137
                v139 = v49(v136[2]) or 1
              end

              v135 = 4
            else
              list = {}
              v135 = 5
            end
          elseif v135 <= 6 then
            if v135 <= 5 then
              if v140 ~= nil then
                list[#list + 1] = v28(v140)
              end

              v135 = 6
            else
              v141 = v138[v29] - v139
              v135 = 7
            end
          elseif v135 <= 7 then
            if v140 ~= nil or type(v136[1]) ~= v110 then
              v141 = v141 + 1
            end

            v135 = 8
          elseif v135 <= 8 then
            for i12 = v141, 1, -1 do
              local v142 = v138[i12]

              if v142 then
                local v143 = v142[3]
                local v144 = v143 and v143[479863] or v108
                local v145 = v142[4] or v143 and v143[8140995] or 0
                local text4 = (v74 or v72) .. v71 .. v145

                if v144 ~= v108 then
                  text4 = text4 .. v132 .. v144
                end

                list[#list + 1] = text4
              end
            end

            v135 = 9
          else
            return table[v133](list, v134) .. v134
          end
        end
      end

      local v146, v147, v148, v149, v150, v151, v152, v153, v154, v155, v156, v157, v158, v159,
            v160, v161, v162, v163, v164, v165, v166, v167, v168, v169, v170, v171, v172, f22,
            leakDLineState, v173
      local f23

      local function release(p33, p34, p35, refs, p36, p37, p38)
        local v174 = 1
        local v175, v176, v177, v178, v179, v180, v181, v182, v183, v184

        while true do
          if v174 <= 2 then
            if v174 <= 1 then
              v175, v176 = p33[12602539], p33[14407713]
              v174 = 2
            else
              v177 = 1
              v174 = 3
            end
          elseif v174 <= 3 then
            v184 = p35[4]
            v174 = 4
          else
            while true do
              local v185 = v175[v177]
              v177 = v177 + 1
              local v186 = v185[1]
              local v187 = v185[2]

              if v186 < 0 then
                v186 = -v186
                v182 = v186 % 65
                v181 = (v186 - v182) / 65
                v186 = v182

                if v181 ~= v184 then
                  v184 = v181
                  p35[4] = v181
                  leakDLineState[v147] = v181
                end
              end

              if v186 <= 20 then
                if v186 <= 7 then
                  if v186 <= 4 then
                    if v186 <= 3 then
                      if v186 <= 2 then
                        if v186 <= 1 then
                          if v186 == 1 then
                            v178 = v185[4]
                            v181 = refs[v187]

                            if v39 and v181 == v39
                              and (refs[v178[1]] == nil or refs[v178[1]] == 1) then
                              if not p35[1] then
                                p35[1] = v39(p35[2])
                              end

                              local v188 = p35[1]

                              p35[1] = nil
                              p35[2] = nil
                              p35[3] = nil

                              p37[v29] = p38
                              return v188
                            end

                            if v181 == p35[2] then
                              local v189, v190 = f22(p33, refs[v178[1]], refs[v178[2]])
                              refs, p36 = v189, v190
                              v177 = 1
                            else
                              if v117[v181] == nil and not v60[v181] then
                                p35[5] = (p35[5] or 0) + 1
                              end

                              local v191 = f5(v181(refs[v178[1]], refs[v178[2]]))

                              p35[1] = nil
                              p35[2] = nil
                              p35[3] = nil

                              p37[v29] = p38
                              return v91(v191, 1, v191[-15627329])
                            end
                          else
                            f6(v186)
                          end
                        elseif v186 == 2 then
                          v178 = v185[4]
                          v179 = v185[3]
                          refs[v187] = refs[v178] <= refs[v179]
                        else
                          f6(v186)
                        end
                      elseif v186 == 3 then
                        v178 = v185[4]
                        v179 = v185[3]
                        refs[v187] = refs[v178] ~= refs[v179]
                      else
                        f6(v186)
                      end
                    elseif v186 == 4 then
                      for i13 = 1, #v187 do
                        refs[v187[i13]] = nil
                      end
                    else
                      f6(v186)
                    end
                  elseif v186 <= 5 then
                    if v186 == 5 then
                      v178 = v185[4]
                      v181 = refs[v187]
                      refs[v187] = nil

                      if not v181 then
                        v177 = v178
                      end
                    else
                      f6(v186)
                    end
                  elseif v186 <= 6 then
                    if v186 == 6 then
                      refs[v187] = nil
                    else
                      f6(v186)
                    end
                  elseif v186 == 7 then
                    v178 = v185[4]
                    v181 = (p33[7099096] or {})[v178]
                    local v192 = v181[15794904]
                    v182 = {}

                    if v192 then
                      for i14 = 1, #v192 do
                        local v193 = v192[i14]

                        if v193 < 0 then
                          v182[i14] = p34[-v193]
                        else
                          v182[i14] = refs[v193]
                        end
                      end
                    end

                    if v39 and not p35[1] then
                      p35[1] = v39(p35[2])
                    end

                    refs[v187] = f23(v181, v182, p35[1])
                  else
                    f6(v186)
                  end
                elseif v186 <= 8 then
                  if v186 == 8 then
                    v178 = v185[4]
                    refs[v187] = v176[v178]
                  else
                    f6(v186)
                  end
                elseif v186 <= 14 then
                  if v186 <= 10 then
                    if v186 <= 9 then
                      if v186 == 9 then
                        v178 = v185[4]
                        v179 = v185[3]
                        refs[v187] = refs[v178] .. refs[v179]
                      else
                        f6(v186)
                      end
                    elseif v186 == 10 then
                      v178 = v185[4]
                      v179 = v185[3]
                      refs[v187] = refs[v178] == refs[v179]
                    else
                      f6(v186)
                    end
                  elseif v186 <= 11 then
                    if v186 == 11 then
                      v178 = v185[4]
                      v181 = refs[v187]
                      refs[v187] = nil

                      if v181 then
                        v177 = v178
                      end
                    else
                      f6(v186)
                    end
                  elseif v186 <= 12 then
                    if v186 == 12 then
                      v178 = v185[4]
                      v179 = v185[3]
                      refs[v187] = refs[v178] + refs[v179]
                    else
                      f6(v186)
                    end
                  elseif v186 <= 13 then
                    if v186 == 13 then
                      v178 = v185[4]
                      v179 = v185[3]
                      refs[v187] = refs[v178] ^ refs[v179]
                    else
                      f6(v186)
                    end
                  elseif v186 == 14 then
                    refs[v187] = v173[v146]
                  else
                    f6(v186)
                  end
                elseif v186 <= 15 then
                  if v186 == 15 then
                    v178 = v185[4]
                    v180 = v185[5]
                    v181 = refs[v178]

                    if v187 ~= 0 then
                      refs[v187] = nil
                    end

                    if v39 and v181 == v39 then
                      if not p35[1] then
                        p35[1] = v39(p35[2])
                      end

                      if v180 == -1 then
                        refs[v187] = { [-15627329] = 1, p35[1] }
                      elseif v180 == 2 then
                        refs[v187], refs[v187 + 1] = p35[1], nil
                      elseif v180 == 1 then
                        refs[v187] = p35[1]
                      end
                    else
                      local v194 = v117[v181]
                      local v195 = v194 == nil and not v60[v181]

                      if v195 then
                        p35[5] = (p35[5] or 0) + 1
                      end

                      if v180 == -1 then
                        refs[v187] = f5(v181())
                      elseif v180 == 2 then
                        refs[v187], refs[v187 + 1] = v181()
                      elseif v180 == 1 then
                        refs[v187] = v181()
                      else
                        v181()
                      end

                      if v195 then
                        p35[5] = p35[5] - 1
                      end
                    end
                  else
                    f6(v186)
                  end
                elseif v186 <= 16 then
                  if v186 == 16 then
                    p35[1] = nil
                    p35[2] = nil
                    p35[3] = nil

                    p37[v29] = p38
                    return
                  end

                  f6(v186)
                elseif v186 <= 18 then
                  if v186 <= 17 then
                    if v186 == 17 then
                      v178 = v185[4]
                      refs[v187] = p34[v178][1]
                    else
                      f6(v186)
                    end
                  elseif v186 == 18 then
                    v178 = v185[4]
                    p34[v187][1] = refs[v178]
                  else
                    f6(v186)
                  end
                elseif v186 <= 19 then
                  if v186 == 19 then
                    v178 = v185[4]
                    v179 = v185[3]
                    v180 = v185[5]

                    if refs[v180] ~= refs[v180] then
                      refs[v187] = false
                    elseif refs[v180] > 0 then
                      refs[v187] = refs[v178] <= refs[v179]
                    else
                      refs[v187] = refs[v178] >= refs[v179]
                    end
                  else
                    f6(v186)
                  end
                elseif v186 == 20 then
                  v178 = v185[4]
                  v179 = v185[3]
                  v181 = v49(refs[v187])

                  if v181 == nil then
                    v27(v156 .. type(refs[v187]) .. v157, 0)
                  end

                  refs[v187] = v181
                  v181 = v49(refs[v178])

                  if v181 == nil then
                    v27(v158 .. type(refs[v178]) .. v157, 0)
                  end

                  refs[v178] = v181
                  v181 = v49(refs[v179])

                  if v181 == nil then
                    v27(v159 .. type(refs[v179]) .. v157, 0)
                  end

                  refs[v179] = v181
                else
                  f6(v186)
                end
              elseif v186 <= 42 then
                if v186 <= 22 then
                  if v186 <= 21 then
                    if v186 == 21 then
                      v178 = v185[4]

                      if v39 and not p35[1] then
                        p35[1] = v39(p35[2])
                      end

                      v181 = p35[1][v176[v178]]

                      if v181 == v39 then
                        v181 = v173[v148]
                      elseif v181 == v59 then
                        v181 = v173[v149]
                      elseif v181 == v66 then
                        v181 = v173[v150]
                      elseif v181 == v172 then
                        v181 = v173[v151]
                      elseif v181 == v92 then
                        v181 = v173[v152]
                      elseif v181 == v97 then
                        v181 = v173[v153]
                      elseif v181 == v27 then
                        v181 = v173[v154]
                      elseif v181 == v171 then
                        v181 = v173[v155]
                      end

                      refs[v187] = v181
                    else
                      f6(v186)
                    end
                  elseif v186 == 22 then
                    v177 = v187
                  else
                    f6(v186)
                  end
                elseif v186 <= 27 then
                  if v186 <= 26 then
                    if v186 <= 24 then
                      if v186 <= 23 then
                        if v186 == 23 then
                          v178 = v185[4]
                          v181 = refs[v187]

                          if v39 and v181 == v39
                            and (refs[v178[1]] == nil or refs[v178[1]] == 1) then
                            if not p35[1] then
                              p35[1] = v39(p35[2])
                            end

                            local v196 = p35[1]

                            p35[1] = nil
                            p35[2] = nil
                            p35[3] = nil

                            p37[v29] = p38
                            return v196
                          end

                          if v181 == p35[2] then
                            local v197, v198 = f22(
                              p33, refs[v178[1]], refs[v178[2]], refs[v178[3]]
                            )
                            refs, p36 = v197, v198
                            v177 = 1
                          else
                            if v117[v181] == nil and not v60[v181] then
                              p35[5] = (p35[5] or 0) + 1
                            end

                            local v199 = f5(v181(refs[v178[1]], refs[v178[2]], refs[v178[3]]))

                            p35[1] = nil
                            p35[2] = nil
                            p35[3] = nil

                            p37[v29] = p38
                            return v91(v199, 1, v199[-15627329])
                          end
                        else
                          f6(v186)
                        end
                      else
                        if v186 == 24 then
                          v181 = refs[v187]

-- https://leakd.fr
                          p35[1] = nil
                          p35[2] = nil
                          p35[3] = nil

                          p37[v29] = p38
                          return v91(v181, 1, v181[-15627329])
                        end

                        f6(v186)
                      end
                    elseif v186 <= 25 then
                      if v186 == 25 then
                        v178 = v185[4]
                        refs[v187] = #refs[v178]
                      else
                        f6(v186)
                      end
                    elseif v186 == 26 then
                      v178 = v185[4]
                      v181 = refs[v187]

                      if v39 and v181 == v39 and (refs[v178[1]] == nil or refs[v178[1]] == 1) then
                        if not p35[1] then
                          p35[1] = v39(p35[2])
                        end

                        local v200 = p35[1]

                        p35[1] = nil
                        p35[2] = nil
                        p35[3] = nil

                        p37[v29] = p38
                        return v200
                      end

                      if v181 == p35[2] then
                        local v201, v202 = f22(p33, refs[v178[1]])
                        refs, p36 = v201, v202
                        v177 = 1
                      else
                        if v117[v181] == nil and not v60[v181] then
                          p35[5] = (p35[5] or 0) + 1
                        end

                        local v203 = f5(v181(refs[v178[1]]))

                        p35[1] = nil
                        p35[2] = nil
                        p35[3] = nil

                        p37[v29] = p38
                        return v91(v203, 1, v203[-15627329])
                      end
                    else
                      f6(v186)
                    end
                  elseif v186 == 27 then
                    v178 = v185[4]
                    v179 = v185[3]
                    v180 = v185[5]
                    v181 = refs[v178]

                    if v187 ~= 0 then
                      refs[v187] = nil
                    end

                    if v39 and v181 == v39 and (refs[v179[1]] == nil or refs[v179[1]] == 1) then
                      if not p35[1] then
                        p35[1] = v39(p35[2])
                      end

                      if v180 == -1 then
                        refs[v187] = { [-15627329] = 1, p35[1] }
                      elseif v180 == 2 then
                        refs[v187], refs[v187 + 1] = p35[1], nil
                      elseif v180 == 1 then
                        refs[v187] = p35[1]
                      end
                    else
                      local v204 = v117[v181]
                      local v205 = v204 == nil and not v60[v181]

                      if v205 then
                        p35[5] = (p35[5] or 0) + 1
                      end

                      if v180 == -1 then
                        refs[v187] = f5(v181(refs[v179[1]]))
                      elseif v180 == 2 then
                        refs[v187], refs[v187 + 1] = v181(refs[v179[1]])
                      elseif v180 == 1 then
                        refs[v187] = v181(refs[v179[1]])
                      else
                        v181(refs[v179[1]])
                      end

                      if v205 then
                        p35[5] = p35[5] - 1
                      end
                    end
                  else
                    f6(v186)
                  end
                elseif v186 <= 35 then
                  if v186 <= 31 then
                    if v186 <= 29 then
                      if v186 <= 28 then
                        if v186 == 28 then
                          refs[v187] = p36
                        else
                          f6(v186)
                        end
                      elseif v186 == 29 then
                        v178 = v185[4]
                        v179 = v185[3]
                        refs[v187] = refs[v178] % refs[v179]
                      else
                        f6(v186)
                      end
                    elseif v186 <= 30 then
                      if v186 == 30 then
                        v178 = v185[4]
                        v179 = v185[3]
                        refs[v187] = refs[v178] / refs[v179]
                      else
                        f6(v186)
                      end
                    elseif v186 == 31 then
                      v178 = v185[4]
                      v179 = v185[3]
                      refs[v187] = refs[v178] < refs[v179]
                    else
                      f6(v186)
                    end
                  elseif v186 <= 33 then
                    if v186 <= 32 then
                      if v186 == 32 then
                        v178 = v185[4]
                        v179 = v185[3]
                        refs[v187] = refs[v178] - refs[v179]
                      else
                        f6(v186)
                      end
                    elseif v186 == 33 then
                      v178 = v185[4]
                      v179 = v185[3]

                      if type(v179) == v160 then
                        for i15 = 1, #v179 do
                          refs[v187][v178 + i15 - 1] = refs[v179[i15]]
                        end
                      else
                        v181 = refs[v179]

                        for i16 = 1, v181[-15627329] do
                          refs[v187][v178 + i16 - 1] = v181[i16]
                        end
                      end
                    else
                      f6(v186)
                    end
                  elseif v186 <= 34 then
                    if v186 == 34 then
                      refs[v187] = nil
                      refs[v187] = {}
                    else
                      f6(v186)
                    end
                  elseif v186 == 35 then
                    v181 = refs[v187]
                    v182 = type(v181)

                    if v182 == v56 or v182 == v70 or v182 == v161 then
                      v27(v162 .. v182 .. v163, 2)
                    end
                  else
                    f6(v186)
                  end
                elseif v186 <= 39 then
                  if v186 <= 37 then
                    if v186 <= 36 then
                      if v186 == 36 then
                        v178 = v185[4]
                        v179 = v185[3]
                        v180 = v185[5]

                        refs[v187] = refs[v178] + refs[v179]
                        refs[v187] = refs[v187] - refs[v180]
                      else
                        f6(v186)
                      end
                    elseif v186 == 37 then
                      v178 = v185[4]

                      if v39 and not p35[1] then
                        p35[1] = v39(p35[2])
                      end

                      p35[1][v176[v187]] = refs[v178]
                    else
                      f6(v186)
                    end
                  elseif v186 <= 38 then
                    if v186 == 38 then
                      v178 = v185[4]
                      refs[v187] = not refs[v178]
                    else
                      f6(v186)
                    end
                  elseif v186 == 39 then
                    v178 = v185[4]
                    v179 = v185[3]
                    v180 = v185[5]
                    v181 = refs[v178]

                    if v187 ~= 0 then
                      refs[v187] = nil
                    end

                    if v39 and v181 == v39 and (refs[v179[1]] == nil or refs[v179[1]] == 1) then
                      if not p35[1] then
                        p35[1] = v39(p35[2])
                      end

                      if v180 == -1 then
                        refs[v187] = { [-15627329] = 1, p35[1] }
                      elseif v180 == 2 then
                        refs[v187], refs[v187 + 1] = p35[1], nil
                      elseif v180 == 1 then
                        refs[v187] = p35[1]
                      end
                    else
                      local v206 = v117[v181]
                      local v207 = v206 == nil and not v60[v181]

                      if v207 then
                        p35[5] = (p35[5] or 0) + 1
                      end

                      if v180 == -1 then
                        refs[v187] = f5(v181(refs[v179[1]], refs[v179[2]], refs[v179[3]]))
                      elseif v180 == 2 then
                        refs[v187], refs[v187 + 1] = v181(
                          refs[v179[1]], refs[v179[2]], refs[v179[3]]
                        )
                      elseif v180 == 1 then
                        refs[v187] = v181(refs[v179[1]], refs[v179[2]], refs[v179[3]])
                      else
                        v181(refs[v179[1]], refs[v179[2]], refs[v179[3]])
                      end

                      if v207 then
                        p35[5] = p35[5] - 1
                      end
                    end
                  else
                    f6(v186)
                  end
                elseif v186 <= 40 then
                  if v186 == 40 then
                    v178 = v185[4]
                    v179 = v185[3]
                    v181 = { [-15627329] = 0 }

                    local function f24(...)
                      local v208 = 1
                      local v209, v210, iter

                      while true do
                        if v208 <= 3 then
                          if v208 <= 1 then
                            v209 = ...
                            v208 = 2
                          elseif v208 <= 2 then
                            v210 = getmetatable(v209)
                            v208 = 3
                          else
                            iter = v210 and v210.__iter
                            v208 = 4
                          end
                        elseif v208 <= 4 then
                          if iter ~= nil then
                            local v211, v212, v213 = iter(v209)

                            if v211 == nil then
                              error(v164)
                            end

                            return v211, v212, v213
                          end

                          v208 = 5
                        elseif v208 <= 5 then
                          if type(v209) == v160 then
                            return next, v209, nil
                          end

                          v208 = 6
                        else
                          return ...
                        end
                      end
                    end

                    for _, v214 in f24(v170(v178)) do
                      v181[-15627329] = v181[-15627329] + 1
                      v181[v181[-15627329]] = refs[v214]
                    end

                    if v179 ~= 0 then
                      v182 = refs[v179]

                      for i17 = 1, v182[-15627329] do
                        v181[-15627329] = v181[-15627329] + 1
                        v181[v181[-15627329]] = v182[i17]
                      end
                    end

                    refs[v187] = v181
                  else
                    f6(v186)
                  end
                elseif v186 <= 41 then
                  if v186 == 41 then
                    refs[v187] = nil
                  else
                    f6(v186)
                  end
                elseif v186 == 42 then
                  v178 = v185[4]
                  v179 = v185[3]
                  v180 = v185[5]

                  if v179 == 0 then
                    v181 = refs[v187] + 1
                    refs[v187] = v181

                    if v181 <= refs[v178] then
                      v177 = v180
                    end
                  else
                    v181 = refs[v187] + refs[v179]
                    refs[v187] = v181

                    if v181 == v181 then
                      if refs[v179] == refs[v179] then
                        if refs[v179] > 0 then
                          if v181 <= refs[v178] then
                            v177 = v180
                          end
                        elseif v181 >= refs[v178] then
                          v177 = v180
                        end
                      end
                    end
                  end
                else
                  f6(v186)
                end
              elseif v186 <= 55 then
                if v186 <= 48 then
                  if v186 <= 47 then
                    if v186 <= 46 then
                      if v186 <= 44 then
                        if v186 <= 43 then
                          if v186 == 43 then
                            v178 = v185[4]
                            v179 = v185[3]
                            refs[v187] = refs[v178] > refs[v179]
                          else
                            f6(v186)
                          end
                        elseif v186 == 44 then
                          v178 = v185[4]
                          v179 = v185[3]
                          v180 = v185[5]
                          v181 = refs[v187]
                          v182 = refs[v178]
                          v183 = refs[v179]
                          local v215, v216

                          if v169 and v181 == v169 then
                            v215, v216 = v169(v182, v183)
                          elseif v39 and v181 == v39 and (v182 == nil or v182 == 1) then
                            if not p35[1] then
                              p35[1] = v39(p35[2])
                            end

                            v215, v216 = p35[1], nil
                          else
                            local v217 = v117[v181]
                            local v218 = v217 == nil and not v60[v181]
                            local v219

                            if v217 ~= nil then
                              v219 = p37[v30] or 0
                              p37[v30] = v219 + 2

                              if p37[v30] > 1000000 then
                                v27(v165, 2)
                              end
                            end

                            if v218 then
                              p35[5] = (p35[5] or 0) + 1
                            end

                            v215, v216 = v181(v182, v183)

                            if v218 then
                              p35[5] = p35[5] - 1
                            end

                            if v219 then
                              p37[v30] = v219
                            end
                          end

                          if v215 == nil then
                            v177 = v180[1]
                          else
                            refs[v179] = v215
                            v181 = v180[2]

                            if v181 < 0 then
                              refs[-v181] = { v215 }
                            else
                              refs[v181] = v215
                            end

                            v181 = v180[3]

                            if v181 < 0 then
                              refs[-v181] = { v216 }
                            else
                              refs[v181] = v216
                            end

                            if v180[4] ~= 0 then
                              v177 = v180[4]
                            end
                          end
                        else
                          f6(v186)
                        end
                      elseif v186 <= 45 then
                        if v186 == 45 then
                          v178 = v185[4]
                          v179 = v185[3]

                          p35[1] = nil
                          p35[2] = nil
                          p35[3] = nil

                          p37[v29] = p38
                          return refs[v187], refs[v178], refs[v179]
                        end

                        f6(v186)
                      elseif v186 == 46 then
                        v178 = v185[4]
                        v179 = v185[3]
                        refs[v187] = refs[v178] >= refs[v179]
                      else
                        f6(v186)
                      end
                    elseif v186 == 47 then
                      v178 = v185[4]
                      v179 = v185[3]
                      refs[v187] = refs[v178][v179]
                    else
                      f6(v186)
                    end
                  elseif v186 == 48 then
                    v178 = v185[4]
                    v179 = v185[3]

                    if v187 ~= v178 and v187 ~= v179 then
                      refs[v187] = nil
                    end

                    refs[v187] = refs[v178][refs[v179]]
                  else
                    f6(v186)
                  end
                elseif v186 <= 52 then
                  if v186 <= 50 then
                    if v186 <= 49 then
                      if v186 == 49 then
                        v178 = v185[4]
                        refs[v187] = -refs[v178]
                      else
                        f6(v186)
                      end
                    elseif v186 == 50 then
                      v178 = v185[4]
                      v181 = refs[v178]

                      refs[v187] = nil
                      refs[v187] = { v181 }
                    else
                      f6(v186)
                    end
                  elseif v186 <= 51 then
                    if v186 == 51 then
                      v178 = v185[4]

                      p35[1] = nil
                      p35[2] = nil
                      p35[3] = nil

                      p37[v29] = p38
                      return refs[v187], refs[v178]
                    end

                    f6(v186)
                  elseif v186 == 52 then
                    v178 = v185[4]
                    v179 = v185[3]
                    v180 = v185[5]
                    v181, v182 = refs[v178], refs[v179]

                    if v187 ~= 0 then
                      refs[v187] = nil
                    end

                    if v39 and v181 == v39
                      and (v182[-15627329] == 0 or v182[1] == nil or v182[1] == 1) then
                      if not p35[1] then
                        p35[1] = v39(p35[2])
                      end

                      if v180 == -1 then
                        refs[v187] = { [-15627329] = 1, p35[1] }
                      elseif v180 == 1 then
                        refs[v187] = p35[1]
                      end
                    else
                      local v220 = v117[v181] == nil and not v60[v181]
                      local v221

                      if v117[v181] ~= nil then
                        v221 = p37[v30] or 0
                        p37[v30] = v221 + v182[-15627329]

                        if p37[v30] > 1000000 then
                          v27(v165, 2)
                        end
                      end

                      if v220 then
                        p35[5] = (p35[5] or 0) + 1
                      end

                      if v180 == -1 then
                        refs[v187] = f5(v181(v91(v182, 1, v182[-15627329])))
                      elseif v180 == 1 then
                        refs[v187] = v181(v91(v182, 1, v182[-15627329]))
                      else
                        v181(v91(v182, 1, v182[-15627329]))
                      end

                      if v220 then
                        p35[5] = p35[5] - 1
                      end

                      if v221 then
                        p37[v30] = v221
                      end
                    end
                  else
                    f6(v186)
                  end
                elseif v186 <= 54 then
                  if v186 <= 53 then
                    if v186 == 53 then
                      v178 = v185[4]
                      v179 = v185[3]
                      refs[v187] = refs[v178] * refs[v179]
                    else
                      f6(v186)
                    end
                  elseif v186 == 54 then
                    v178 = v185[4]
                    v179 = v185[3]
                    refs[v187][refs[v178]] = refs[v179]
                  else
                    f6(v186)
                  end
                elseif v186 == 55 then
                  v178 = v185[4]
                  v179 = v185[3]
                  v180 = v185[5]
                  v181 = refs[v178]

                  if v187 ~= 0 then
                    refs[v187] = nil
                  end

                  if v39 and v181 == v39 and (refs[v179[1]] == nil or refs[v179[1]] == 1) then
                    if not p35[1] then
                      p35[1] = v39(p35[2])
                    end

                    if v180 == -1 then
                      refs[v187] = { [-15627329] = 1, p35[1] }
                    elseif v180 == 2 then
                      refs[v187], refs[v187 + 1] = p35[1], nil
                    elseif v180 == 1 then
                      refs[v187] = p35[1]
                    end
                  else
                    local v222 = v117[v181]
                    local v223 = v222 == nil and not v60[v181]

                    if v223 then
                      p35[5] = (p35[5] or 0) + 1
                    end

                    if v180 == -1 then
                      refs[v187] = f5(v181(refs[v179[1]], refs[v179[2]]))
                    elseif v180 == 2 then
                      refs[v187], refs[v187 + 1] = v181(refs[v179[1]], refs[v179[2]])
                    elseif v180 == 1 then
                      refs[v187] = v181(refs[v179[1]], refs[v179[2]])
                    else
                      v181(refs[v179[1]], refs[v179[2]])
                    end

                    if v223 then
                      p35[5] = p35[5] - 1
                    end
                  end
                else
                  f6(v186)
                end
              elseif v186 <= 59 then
                if v186 <= 56 then
                  if v186 == 56 then
                    v178 = v185[4]
                    refs[v187] = refs[v178]
                  else
                    f6(v186)
                  end
                elseif v186 <= 57 then
                  if v186 == 57 then
                    v178 = v185[4]
                    v181, v182 = refs[v187], refs[v178]

                    if v39 and v181 == v39
                      and (v182[-15627329] == 0 or v182[1] == nil or v182[1] == 1) then
                      if not p35[1] then
                        p35[1] = v39(p35[2])
                      end

                      local v224 = p35[1]

                      p35[1] = nil
                      p35[2] = nil
                      p35[3] = nil

                      p37[v29] = p38
                      return v224
                    end

                    if v181 == p35[2] then
                      local v225, v226 = f22(p33, v91(v182, 1, v182[-15627329]))
                      refs, p36 = v225, v226
                      v177 = 1
                    else
                      if v117[v181] == nil and not v60[v181] then
                        p35[5] = (p35[5] or 0) + 1
                      end

                      local v227 = f5(v181(v91(v182, 1, v182[-15627329])))

                      p35[1] = nil
                      p35[2] = nil
                      p35[3] = nil

                      p37[v29] = p38
                      return v91(v227, 1, v227[-15627329])
                    end
                  else
                    f6(v186)
                  end
                elseif v186 <= 58 then
                  if v186 == 58 then
                    v181 = refs[v187]

                    if v39 and v181 == v39 then
                      if not p35[1] then
                        p35[1] = v39(p35[2])
                      end

                      local v228 = p35[1]

                      p35[1] = nil
                      p35[2] = nil
                      p35[3] = nil

                      p37[v29] = p38
                      return v228
                    end

                    if v181 == p35[2] then
                      local v229, v230 = f22(p33)
                      refs, p36 = v229, v230
                      v177 = 1
                    else
                      if v117[v181] == nil and not v60[v181] then
                        p35[5] = (p35[5] or 0) + 1
                      end

                      local v231 = f5(v181())

                      p35[1] = nil
                      p35[2] = nil
                      p35[3] = nil

                      p37[v29] = p38
                      return v91(v231, 1, v231[-15627329])
                    end
                  else
                    f6(v186)
                  end
                elseif v186 == 59 then
                  v178 = v185[4]
                  refs[v187][1] = refs[v178]
                else
                  f6(v186)
                end
              elseif v186 <= 60 then
                if v186 == 60 then
                  v178 = v185[4]

                  if v39 and not p35[1] then
                    p35[1] = v39(p35[2])
                  end

                  refs[v187] = nil
                  refs[v187] = p35[1][v176[v178]]
                else
                  f6(v186)
                end
              elseif v186 <= 62 then
                if v186 <= 61 then
                  if v186 == 61 then
                    p35[1] = nil
                    p35[2] = nil
                    p35[3] = nil

                    p37[v29] = p38
                    return refs[v187]
                  end

                  f6(v186)
                elseif v186 == 62 then
                  v178 = v185[4]
                  refs[v187] = refs[v178][1]
                else
                  f6(v186)
                end
              elseif v186 <= 63 then
                if v186 == 63 then
                  v178 = v185[4]
                  v179 = v185[3]
                  refs[v187] = refs[v178] // refs[v179]
                else
                  f6(v186)
                end
              elseif v186 == 64 then
                v178 = v185[4]
                v179 = v185[3]
                v181 = refs[v187]

                if v181 == nil then
                  v182 = refs[v178]
                  v183 = refs[v179]

                  if type(v182) == v160 or type(v182) == v70 or type(v182) == v166 then
                    v27(v167 .. v183 .. v168 .. type(v182), 2)
                  end
                end
              else
                f6(v186)
              end
            end

            break
          end
        end
      end

      local v232 = 1
      local v233, v234, v235, v236, v237, v238, v239, v240, v241, v242, v243, v244, v245, v246,
            v247, v248, g3, v249

      while true do
        if v232 <= 22 then
          if v232 <= 11 then
            if v232 <= 5 then
              if v232 <= 2 then
                if v232 <= 1 then
                  v233 = v8
                  v232 = 2
                else
                  v234, v146, v235, v236, v107, v237, v24, v238, v239, v29, v30, v147, v70,
                    v240, v108, v71, v241, v242, v243, v109, v244, v26, v42, v43, v48, v56,
                    v57, v58, v72, v73, v82, v83, v102, v103, v104, v105, v110, v111, v112,
                    v113, v114, v115, v132, v133, v134, v148, v149, v150, v245, v151, v246,
                    v247, v152, v153, v154, v155, v156, v157, v158, v159, v160, v161, v162,
                    v163, v164, v165, v166, v167, v168 = v233[1], v233[2],
                    v233[3], v233[4], v233[5], v233[6], v233[7], v233[8], v233[9], v233[10],
                    v233[11], v233[12], v233[13], v233[14], v233[15], v233[16], v233[17],
                    v233[18], v233[19], v233[20], v233[21], v233[22], v233[23], v233[24],
                    v233[25], v233[26], v233[27], v233[28], v233[29], v233[30], v233[31],
                    v233[32], v233[33], v233[34], v233[35], v233[36], v233[37], v233[38],
                    v233[39], v233[40], v233[41], v233[42], v233[43], v233[44], v233[45],
                    v233[46], v233[47], v233[48], v233[49], v233[50], v233[51], v233[52],
                    v233[53], v233[54], v233[55], v233[56], v233[57], v233[58], v233[59],
                    v233[60], v233[61], v233[62], v233[63], v233[64], v233[65], v233[66],
                    v233[67], v233[68], v233[69]
                  v232 = 3
                end
              elseif v232 <= 3 then
                v39, v59 = p5, p6
                v232 = 4
              elseif v232 <= 4 then
                v91 = p7 or table[v234]
                v232 = 5
              else
                v169 = next
                v232 = 6
              end
            elseif v232 <= 8 then
              if v232 <= 6 then
                v49, v27 = p14, p8
                v232 = 7
              elseif v232 <= 7 then
                v25, v170 = p11, ipairs
                v232 = 8
              else
                v92, v97 = pcall, xpcall
                v232 = 9
              end
            elseif v232 <= 9 then
              v171 = assert
              v232 = 10
            elseif v232 <= 10 then
              v28 = tostring
              v232 = 11
            else
              v44 = table and table[v146]
              v232 = 12
            end
          elseif v232 <= 16 then
            if v232 <= 13 then
              if v232 <= 12 then
                v172 = debug
                v232 = 13
              else
                v66 = loadstring or load
                v232 = 14
              end
            elseif v232 <= 14 then
              v31 = coroutine and coroutine[v235]
              v232 = 15
            elseif v232 <= 15 then
              v248 = table[v236]
              v232 = 16
            else
              v116 = v172 and v172[v107]
              v232 = 17
            end
          elseif v232 <= 19 then
            if v232 <= 17 then
              v232 = 18
            elseif v232 <= 18 then
              v117 = p10({}, { [v238] = v239 })
              v232 = 19
            else
              v60 = {}
              v232 = 20
            end
          elseif v232 <= 20 then
            v32 = { [v29] = 0, [v30] = 0 }
            v232 = 21
          elseif v232 <= 21 then
            v33 = p10({}, { [v238] = v239 })
            v232 = 22
          else
            g = v39 and v39(1) or env or _G
            v232 = 23
          end
        elseif v232 <= 33 then
          if v232 <= 27 then
            if v232 <= 24 then
              if v232 <= 23 then
                __leakD_line_state = { [v147] = 1 }
                v232 = 24
              else
                leakDLineState = __leakD_line_state
                v232 = 25
              end
            elseif v232 <= 25 then
              function __leakD_map_error(text5)
                local v250 = 1
                local gsub

                while true do
                  if v250 <= 2 then
                    if v250 <= 1 then
                      if type(text5) ~= v70 then
                        return text5
                      end

                      v250 = 2
                    else
                      gsub = text5:gsub(v240, v108, 1)
                      v250 = 3
                    end
                  elseif v250 <= 3 then
                    if gsub == text5 then
                      return text5
                    end

                    v250 = 4
                  else
                    return chunkSource .. v71 .. leakDLineState[v147] .. v241
                      .. tostring(leakDLineState[v242]) .. v243 .. gsub
                  end
                end
              end

              v232 = 26
            elseif v232 <= 26 then
              v74 = v116 and v116(1, v109) or v244
              v232 = 27
            else
              v173 = {
                [v148] = f12,
                [v149] = f13,
                [v150] = f14,
                [v245] = f14,
                [v151] = p10({ [v107] = f20, [v237] = f21, [v246] = f20 }, { [v247] = v172 }),
                [v152] = f17,
                [v153] = f18,
                [v154] = f15,
                [v155] = f16,
                [v146] = f10,
              }
              v232 = 28
            end
          elseif v232 <= 30 then
            if v232 <= 28 then
              v60[v173[v148]] = true
              v232 = 29
            elseif v232 <= 29 then
              v60[v173[v149]] = true
              v232 = 30
            else
              v60[v173[v150]] = true
              v232 = 31
            end
          elseif v232 <= 31 then
            v60[v173[v245]] = true
            v232 = 32
          elseif v232 <= 32 then
            v60[v173[v152]] = true
            v232 = 33
          else
            v60[v173[v153]] = true
            v232 = 34
          end
        elseif v232 <= 39 then
          if v232 <= 36 then
            if v232 <= 34 then
              v60[v173[v154]] = true
              v232 = 35
            elseif v232 <= 35 then
              v60[v173[v155]] = true
              v232 = 36
            else
              v60[v173[v146]] = true
              v232 = 37
            end
          elseif v232 <= 37 then
            v60[v173[v151]] = true
            v232 = 38
          elseif v232 <= 38 then
            v60[v173[v151][v107]] = true
            v232 = 39
          else
            v60[v173[v151][v237]] = true
            v232 = 40
          end
        elseif v232 <= 42 then
          if v232 <= 40 then
            v60[v173[v151][v246]] = true
            v232 = 41
          elseif v232 <= 41 then
            function f22(p39, ...)
              local v251 = 1
              local v252, v253, v254, v255

              while true do
                if v251 <= 2 then
                  if v251 <= 1 then
                    v252 = p39[12944156]
                    v251 = 2
                  else
                    v253 = v252 and #v252 or 0
                    v251 = 3
                  end
                elseif v251 <= 3 then
                  if not p39[5447540] and v253 <= 3 then
                    v254 = v248 and v248(p39[15568132] or 0) or {}

                    if v253 == 0 then
                      return v254
                    end

                    local v256, v257, v258 = ...
                    local v259 = v252[1]

                    if v259 < 0 then
                      v254[-v259] = { v256 }
                    else
                      v254[v259] = v256
                    end

                    if v253 >= 2 then
                      local v260 = v252[2]

                      if v260 < 0 then
                        v254[-v260] = { v257 }
                      else
                        v254[v260] = v257
                      end
                    end

                    if v253 == 3 then
                      local v261 = v252[3]

                      if v261 < 0 then
                        v254[-v261] = { v258 }
                      else
                        v254[v261] = v258
                      end
                    end
                  else
                    local v262 = f5(...)
                    v254 = v248 and v248(p39[15568132] or 0) or {}

                    for i18 = 1, v253 do
                      local v263 = v252[i18]
                      local v264 = v262[i18]

                      if v263 < 0 then
                        v254[-v263] = { v264 }
                      else
                        v254[v263] = v264
                      end
                    end

                    v255 = { [-15627329] = 0 }

                    if p39[5447540] then
                      local v265 = v253 + 1

                      if v262[-15627329] > v253 then
                        v255[-15627329] = v262[-15627329] - v253
                      end

                      for i19 = 1, v255[-15627329] do
                        v255[i19] = v262[v265 + i19 - 1]
                      end
                    end

                    v262 = nil
                  end

                  v251 = 4
                else
                  return v254, v255
                end
              end
            end

            v232 = 42
          else
            function f23(p40, p41, p42)
              local v266 = 1
              local f25

              while true do
                if v266 <= 1 then
                  if v39 and v59 then
                    function f25(...)
                      local v267 = 1
                      local v268, v269, live7, v270, v271

                      while true do
                        if v267 <= 6 then
                          if v267 <= 3 then
                            if v267 <= 1 then
                              v268 = f7()
                              v267 = 2
                            elseif v267 <= 2 then
                              v269 = v268[v29]
                              v267 = 3
                            else
                              live7 = v268[v269 + 1]
                              v267 = 4
                            end
                          elseif v267 <= 4 then
                            if not live7 then
                              live7 = {}
                              v268[v269 + 1] = live7
                            end

                            v267 = 5
                          elseif v267 <= 5 then
                            live7[1] = false
                            v267 = 6
                          else
                            live7[2] = f25
                            v267 = 7
                          end
                        elseif v267 <= 9 then
                          if v267 <= 7 then
                            live7[3] = p40
                            v267 = 8
                          elseif v267 <= 8 then
                            live7[4] = nil
                            v267 = 9
                          else
                            live7[5] = nil
                            v267 = 10
                          end
                        elseif v267 <= 10 then
                          v268[v29] = v269 + 1
                          v267 = 11
                        elseif v267 <= 11 then
                          v270, v271 = f22(p40, ...)
                          v267 = 12
                        else
                          return release(p40, p41, live7, v270, v271, v268, v269)
                        end
                      end
                    end

                    if p42 ~= g then
                      v59(f25, p42)
                    end
                  else
                    function f25(...)
                      local v272 = 1
                      local v273, v274, live8, v275, v276

                      while true do
                        if v272 <= 6 then
                          if v272 <= 3 then
                            if v272 <= 1 then
                              v273 = f7()
                              v272 = 2
                            elseif v272 <= 2 then
                              v274 = v273[v29]
                              v272 = 3
                            else
                              live8 = v273[v274 + 1]
                              v272 = 4
                            end
                          elseif v272 <= 4 then
                            if not live8 then
                              live8 = {}
                              v273[v274 + 1] = live8
                            end

                            v272 = 5
                          elseif v272 <= 5 then
                            live8[1] = p42
                            v272 = 6
                          else
                            live8[2] = f25
                            v272 = 7
                          end
                        elseif v272 <= 9 then
                          if v272 <= 7 then
                            live8[3] = p40
                            v272 = 8
                          elseif v272 <= 8 then
                            live8[4] = nil
                            v272 = 9
                          else
                            live8[5] = nil
                            v272 = 10
                          end
                        elseif v272 <= 10 then
                          v273[v29] = v274 + 1
                          v272 = 11
                        elseif v272 <= 11 then
                          v275, v276 = f22(p40, ...)
                          v272 = 12
                        else
                          return release(p40, p41, live8, v275, v276, v273, v274)
                        end
                      end
                    end
                  end

                  v266 = 2
                elseif v266 <= 2 then
                  v117[f25] = p40
                  v266 = 3
                else
                  return f25
                end
              end
            end

            v232 = 43
          end
        elseif v232 <= 43 then
          g3 = v39 and v39(1) or env or _G
          v232 = 44
        elseif v232 <= 44 then
          v249 = f23(p4[1], {}, g3)
          v232 = 45
        else
          return v249(...)
        end
      end
    end

    return f4(
      f1(
        {
          {
            { 137, 160, 97, 1 }, { 218, 2, 2 }, { 137, 158, 83, 1 }, { 137, 43, 186, 1 },
            { 49, 4, 8 }, { 199, 2, 3 }, { 53, 2, 11 }, { 223, 2, 8 }, { 221, 2, 2 },
            { 5, 1, -1256 }, { 217, 2, 2 }, { 137, 110, 72, 1 }, { 137, 72, 177, 1 },
            { 149, 4, 12 }, { 144, 4, 16 }, { 102, 5, 1 }, { 137, 177, 49, 1 }, { 21, 2, 5 },
            { 143, 2, 10 }, { 151, 5, 1 }, { 125, 2, 10 }, { 157, 2, 8 }, { 137, 70, 85, 1 },
            { 83, 3, 91, 1 }, { 159, 4, 108 }, { 157, 4, 20 }, { 137, 179, 5, 1 },
            { 191, 2, 0 }, { 112, 2, 2, 1 }, { 142, 1, 3 }, { 144, 2, 2 }, { 85, 2, 2 },
            { 92, 1, 4 }, { 263, 19, 135 }, { 238, 9, 237, 1 }, { 39, 2, 10 }, { 253, 4, 5 },
            { 228, 1, 8 }, { 74, 1, 2 }, { 256, 3, 2 }, { 270, 3, 4 }, { 190, 2, 4 },
            { 261, 4, 211, 1 }, { 15, 2, 65 }, { 144, 1, 8 }, { 136, 2, 8 }, { 130, 1, 22 },
            { 7, 5, -1 }, { 137, 135, 58, 1 }, { 56, 3, 4 }, { 260, 1, 2 }, { 95, 3, 2 },
            { 137, 164, 136, 1 }, { 137, 167, 256, 1 }, { 91, 1, 2 }, { 31, 1, 27 },
            { 197, 2, 6 }, { 265, 4, 11, 1 }, { 57, 1, 4 }, { 273, 2, 4, 1 }, { 43, 4, 33 },
            { 33, 4, 11 }, { 194, 1, 5 }, { 137, 86, 188, 1 }, { 251, 2, 45, 1 }, { 51, 4, 9 },
            { 137, 130, 44, 1 }, { 72, 4, 15 }, { 110, 2, 8 }, { 137, 139, 233, 1 },
            { 137, 32, 198, 1 }, { 167, 2, 6 }, { 270, 4, 11 }, { 205, 2, 10 }, { 215, 2, 3 },
            { 135, 5, 1 }, { 236, 4, 4 }, { 183, 2, 2 }, { 33, 1, 8 }, { 158, 1, 8 },
            { 214, 1, 22 }, { 87, 4, 2 }, { 27, 1, 4 }, { 137, 105, 160, 1 },
            { 263, 12, v7[f2("\233\177F\3", 21644492661265)] }, { 137, 64, 15, 1 },
            { 154, 1, 56 }, { 218, 4, 1 }, { 2, 1, 2 }, { 216, 2, 28, 1 }, { 46, 2, 8 },
            { 238, 1, 215, 1 }, { 30, 4, 23 }, { 208, 1, 3 }, { 71, 1, 27 }, { 21, 1, 3 },
            { 56, 2, 3 }, { 205, 3, 98, 1 }, { 80, 1, -255 }, { 126, 2, 167, 1 },
            { 235, 1, 56 }, { 137, 107, 240, 1 }, { 146, 4, 1 }, { 137, 31, 117, 1 },
            { 137, 186, 7, 1 }, { 238, 8, 134, 1 }, { 134, 1, 12 }, { 157, 1, 8 }, { 1, 4, 7 },
            { 137, 120, 201, 1 }, { 137, 19, 111, 1 }, { 223, 1, 8 }, { 69, 1, 2 },
            { 29, 8140995, 1 }, { 132, 2, 8 }, { 75, 4, 8 }, { 254, 4, 3 }, { 137, 89, 96, 1 },
            { 136, 4, 2 }, { 137, 102, 205, 1 }, { 137, 8, 64, 1 }, { 137, 62, 219, 1 },
            { 21, 4, 6 }, { 263, 21, v7[f2("`\133߉\157", 4482709635728)] }, { 180, 2, 4 },
            { 227, 1, 10 }, { 145, 2, 8 }, { 197, 1, 56 }, { 11, 1, 7 }, { 181, 4, 4 },
            { 264, 2, 4 }, { 263, 5, v7[f2("V\188zL˕", 29373751711268)] }, { 47, 2, 74, 1 },
            { 151, 3, 69, 1 }, { 238, 7, 249, 1 }, { 94, 3, 4 }, { 63, 4, 2 }, { 186, 4, 67 },
            { 105, 2, 4 }, { 99, 2, 3 }, { 95, 4, 9 }, { 235, 2, 4 }, { 102, 1, 27 },
            { 136, 1, 56 }, { 129, 2, 5 }, { 202, 1, 2 }, { 9, 3, 4 }, { 150, 1, 8 },
            { 83, 2, 11 }, { 137, 69, 109, 1 }, { 77, 1, 27 }, { 177, 2, 4 },
            { 232, 2, 213, 1 }, { 184, 1, 3 }, { 137, 74, 192, 1 }, { 220, 4, 1 },
            { 137, 181, 48, 1 }, { 188, 5, 0 }, { 101, 4, 7 }, { 258, 1, 4 }, { 137, 35, 1, 1 },
            { 137, 138, 168, 1 }, { 44, 2, 10 }, { 191, 1, 27 }, { 111, 4, 28 }, { 22, 1, 5 },
            { 46, 1, 60 }, { 233, 4, 4 }, { 88, 1, 8 }, { 170, 2, 2 }, { 37, 1, 22 },
            { 151, 2, 11 }, { 137, 66, 162, 1 }, { 18, 4, 2 },
            { 263, 8, v7[f2("\n[;:", 4413376364537)] }, { 137, 59, 161, 1 }, { 101, 2, 3 },
            { 30, 1, -1113 }, { 239, 1, 8 }, { 121, 3, 11 }, { 137, 97, 46, 1 }, { 162, 2, 67 },
            { 93, 4, 2 }, { 137, 23, 6, 1 }, { 137, 188, 231, 1 }, { 137, 145, 273, 1 },
            { 137, 170, 132, 1 }, { 212, 1, 8 }, { 120, 3, 2 }, { 137, 146, 151, 1 },
            { 137, 163, 115, 1 }, { 135, 1, 27 }, { 60, 1, 8 }, { 262, 5, 0 }, { 155, 1, 21 },
          },
          {
            { 175, 1, 6 }, { 54, 1, 8 }, { 137, 108, 194, 1 }, { 78, 4, 19 },
            { 200, 479863, v7[f2("@ELQP\170\222),", 17963109444627)] },
            { 263, 1, v7[f2("\12\194Y\18", 24231450934691)] },
            {
              209, 2,
              v7[f2("F\152\136Q**6\242\141\173\24:Y!3@f\244\131\207\218\25", 26633261678167)],
            },
            { 3, 5, 110 }, { 152, 2, 3 }, { 138, 1, 2 }, { 5, 2, 8 }, { 137, 190, 38, 1 },
            { 137, 118, 143, 1 }, { 231, 1, 40 }, { 185, 1, 21 }, { 167, 3, 5 }, { 80, 2, 2 },
            { 47, 1, 4 }, { 113, 2, 4 }, { 145, 1, 48 }, { 137, 95, 114, 1 },
            { 137, 73, 251, 1 }, { 262, 3, 268, 1 }, { 249, 4, 4 }, { 252, 2, 4 },
            { 117, 2, 0 }, { 140, 4, 2 }, { 145, 4, 7 }, { 137, 180, 128, 1 }, { 178, 5, 0 },
            { 265, 2, 11 }, { 115, 4, 11 }, { 215, 1, -645 }, { 121, 2, 10 }, { 87, 1, 3 },
            { 255, 1, -840 }, { 137, 192, 156, 1 }, { 231, 2, 3 }, { 267, 1, 5 },
            { 137, 4, 106, 1 }, { 117, 3, 271, 1 }, { 217, 3, 3 }, { 170, 4, 8 }, { 139, 2, 4 },
            { 137, 68, 36, 1 }, { 54, 2, 3 }, { 116, 3, 4 }, { 258, 2, 242, 1 },
            { 29, 15568132, 12 }, { 254, 2, 2 }, { 163, 1, -515 }, { 137, 132, 255, 1 },
            { 137, 52, 164, 1 }, { 264, 1, 8 }, { 102, 3, 88, 1 }, { 262, 2, 0 }, { 182, 4, 7 },
            { 83, 1, 27 }, { 160, 2, 4 }, { 252, 3, 10 }, { 263, 20, 2084 }, { 111, 1, 11 },
            { 133, 1, 2 }, { 137, 49, 182, 1 }, { 191, 3, 247, 1 }, { 238, 3, 94, 1 },
            { 137, 88, 163, 1 }, { 153, 4, 10 }, { 94, 4, 3 }, { 41, 1, 3 }, { 135, 3, 24, 1 },
            { 170, 3, 10 }, { 97, 1, 47 }, { 190, 1, 5 }, { 65, 4, 3 }, { 125, 1, 2 },
            { 143, 4, 121 }, { 150, 2, 10 }, { 27, 2, 272, 1 }, { 225, 4, 14 }, { 185, 4, 2 },
            { 137, 22, 31, 1 }, { 23, 1, 8 }, { 241, 2, 4 }, { 147, 2, 2 }, { 274, 4, 5 },
            { 137, 14, 47, 1 }, { 71, 3, 40, 1 }, { 263, 17, 25477 }, { 250, 2, 8 },
            { 103, 1, 47 }, { 3, 3, 15 }, { 32, 4, 6 }, { 270, 2, 2 }, { 137, 45, 71, 1 },
            { 263, 3, v7[f2("\224-6\188AT\244\219", 24332297533766)] }, { 103, 2, 4 },
            { 197, 4, 4 }, { 57, 2, 222, 1 }, { 135, 4, 2 }, { 64, 2, 55, 1 }, { 234, 2, 9 },
            { 137, 27, 50, 1 }, { 11, 2, 3 }, { 65, 2, 5 }, { 31, 4, 2 }, { 199, 4, 3 },
            { 43, 1, 5 }, { 86, 1, 4 }, { 34, 1, 8 }, { 272, 1, 3 }, { 87, 2, 7 },
            { 137, 187, 216, 1 }, { 76, 2, 41, 1 }, { 117, 1, 15 }, { 137, 129, 257, 1 },
            { 181, 2, 8 }, { 148, 4, 4 }, { 76, 1, 4 }, { 75, 2, 12 }, { 137, 176, 30, 1 },
            { 217, 4, 5 }, { 137, 7, 120, 1 }, { 37, 2, 175 }, { 165, 2, 152 }, { 32, 1, 8 },
            { 97, 4, 11 }, { 134, 2, 3 }, { 230, 2, 2 },
            {
              263, 28,
              v7[f2(
                "P1\244:+(\5bݣ\190,I\181\178乁W\15\230=65\245\196\2298\148\163\249\171\147\165\131\4&\173\149\193g\187\221\215\250\179\239\172W\139\181\235\173t\160\31T\185i\6\229R6",
                14570505395906
              )],
            },
            { 179, 1, 11 }, { 169, 1, 3 }, { 150, 4, 10 }, { 137, 96, 159, 1 }, { 174, 2, 9 },
            { 148, 5, -1 }, { 137, 34, 129, 1 }, { 188, 1, 15 }, { 100, 4, 4 }, { 264, 4, 18 },
            { 22, 2, 4 }, { 137, 50, 25, 1 }, { 243, 4, 3 }, { 224, 2, 3 }, { 241, 4, 22 },
            { 263, 26, v7[f2("\247\172\177\11", 15674969092417)] }, { 221, 1, 48 },
            { 137, 18, 204, 1 }, { 191, 4, 1 }, { 137, 121, 140, 1 }, { 137, 103, 258, 1 },
            { 94, 2, 2 }, { 106, 5, 1 }, { 137, 84, 17, 1 }, { 137, 133, 155, 1 },
            { 131, 4, 170 }, { 263, 24, v7[f2("\158\147\247&\246#\202KG2", 2364988456867)] },
            { 65, 1, 56 }, { 152, 1, 11 }, { 52, 2, 90, 1 }, { 187, 2, 245, 1 },
            { 29, 12602539, 137, 1 }, { 270, 1, 48 }, { 190, 4, 152 }, { 137, 159, 124, 1 },
            { 84, 4, 88 }, { 252, 1, 48 }, { 137, 46, 54, 1 }, { 137, 113, 228, 1 },
            { 236, 1, 55 }, { 236, 3, 125, 1 }, { 137, 126, 8, 1 }, { 68, 2, 92, 1 },
            { 168, 1, 4 }, { 35, 2, 13, 1 }, { 220, 1, 60 }, { 25, 1, 11 }, { 77, 5, 1 },
            { 192, 1, 60 }, { 118, 4, 14 }, { 45, 1, 2 }, { 121, 5, 1 }, { 172, 2, 4 },
            { 218, 1, 60 }, { 137, 91, 166, 1 }, { 12, 4, 8 }, { 62, 1, 8 }, { 108, 1, 4 },
            { 30, 2, 8 }, { 134, 4, 3 }, { 274, 1, 60 }, { 266, 1, 47 }, { 96, 4, 14 },
            { 129, 1, 21 }, { 79, 4, 12 },
          },
          {
            { 115, 1, -966 }, { 109, 1, 22 }, { 71, 4, 3 }, { 259, 2, 8 }, { 164, 1, 8 },
            { 137, 171, 262, 1 }, { 54, 4, 5 }, { 237, 4, 5 }, { 9, 1, 10 },
            { 137, 147, 107, 1 }, { 259, 1, 11 }, { 68, 1, 4 }, { 55, 1, 2 }, { 17, 1, 4 },
            { 230, 4, 139, 1 }, { 102, 4, 2 }, { 116, 4, 8 }, { 124, 3, 1 },
            { 137, 116, 116, 1 }, { 160, 4, 10 }, { 89, 1, 11 }, { 137, 154, 20, 1 },
            { 137, 81, 35, 1 }, { 249, 2, 4 }, { 137, 134, 135, 1 }, { 137, 65, 63, 1 },
            { 137, 55, 101, 1 }, { 238, 10, 230, 1 }, { 247, 1, 2 }, { 261, 1, 269, 1 },
            { 195, 2, 132 }, { 121, 4, 8 }, { 149, 2, 0 }, { 255, 4, 1 }, { 73, 2, 0 },
            { 166, 2, 23, 1 }, { 5, 4, 25 }, { 148, 2, 6 }, { 151, 1, 27 }, { 107, 1, 4 },
            { 198, 1, 22 }, { 234, 1, 8 }, { 29, 5447540, true }, { 194, 2, 4 },
            { 200, 12602539, 261, 1 }, { 116, 2, 10 }, { 131, 1, 5 }, { 224, 3, 2 },
            { 12, 1, 3 }, { 60, 4, 15 }, { 7, 1, 39 }, { 163, 2, 2 }, { 25, 2, 7 },
            { 60, 2, 11 }, { 113, 3, 14, 1 }, { 226, 4, 2 }, { 266, 4, 6 }, { 261, 3, 191, 1 },
            { 174, 1, 8 }, { 7, 2, 12 }, { 137, 112, 144, 1 }, { 237, 1, 8 },
            { 106, 3, 142, 1 }, { 6, 1, 4 }, { 189, 2, 2 }, { 148, 1, 55 }, { 77, 4, 3 },
            { 148, 3, 267, 1 }, { 234, 4, 9 }, { 123, 1, 60 }, { 147, 1, 3 }, { 184, 2, 8 },
            { 137, 165, 131, 1 }, { 274, 2, 7 }, { 222, 1, 4 }, { 245, 12602539, 238, 1 },
            { 238, 4, 127, 1 }, { 263, 27, v7[f2("\146\255^fI''", 29628493917136)] },
            { 262, 1, 15 }, { 263, 2, v7[f2("\191\248u$\250", 1998183399093)] },
            { 269, 1, -151 }, { 49, 1, 37 }, { 219, 4, 10 }, { 193, 2, 202, 1 },
            { 137, 128, 178, 1 }, { 11, 3, 9 },
            { 263, 25, v7[f2("n\244\201\215s\212\217\29\0E", 981572761635)] }, { 80, 4, 1 },
            { 38, 2, 184, 1 }, { 42, 1, 60 }, { 128, 4, 26 }, { 241, 1, 8 }, { 179, 2, 4 },
            { 10, 1, 8 }, { 139, 1, 3 }, { 249, 1, 8 }, { 201, 2, 121 }, { 70, 1, 48 },
            { 137, 13, 77, 1 }, { 59, 1, 4 }, { 100, 2, 8 }, { 96, 1, 60 }, { 112, 1, 4 },
            { 231, 3, 12 }, { 174, 4, 22 }, { 99, 1, 60 }, { 245, 8140995, 9 }, { 103, 4, 6 },
            { 16, 1, 21 }, { 137, 142, 244, 1 }, { 167, 1, 1 }, { 18, 5, 1 },
            { 168, 2, 133, 1 }, { 3, 1, v7[f2("K\199%\199K", 30185584161427)] },
            { 137, 36, 148, 1 }, { 137, 172, 141, 1 }, { 231, 4, 122, 1 }, { 147, 4, 4 },
            { 132, 4, 173 }, { 86, 2, 179, 1 }, { 71, 5, 1 }, { 256, 2, 9 }, { 20, 1, 21 },
            { 137, 140, 190, 1 }, { 94, 1, 48 }, { 137, 93, 100, 1 }, { 189, 3, 7 },
            { 137, 30, 43, 1 }, { 117, 5, 0 }, { 226, 2, 4 }, { 8, 2, 19, 1 },
            { 137, 33, 93, 1 }, { 149, 5, 0 }, { 137, 151, 165, 1 }, { 137, 12, 16, 1 },
            { 77, 3, 260, 1 }, { 152, 4, 30 }, { 137, 51, 274, 1 }, { 118, 1, 60 },
            { 137, 39, 197, 1 }, { 143, 1, 5 }, { 36, 2, 0 }, { 137, 115, 264, 1 },
            { 145, 3, 3 }, { 51, 2, 2 }, { 82, 2, 3 }, { 198, 2, 33 }, { 233, 1, 56 },
            { 51, 1, 8 }, { 171, 1, 8 }, { 137, 157, 57, 1 }, { 182, 1, 56 }, { 196, 1, 22 },
            { 34, 4, 6 }, { 137, 53, 145, 1 }, { 13, 1, 10 }, { 205, 4, 8 },
            { 137, 37, 103, 1 }, { 182, 2, 2 }, { 239, 2, 2 }, { 95, 2, 3 }, { 263, 16, 22912 },
            { 193, 1, 4 }, { 160, 1, 10 }, { 121, 1, 52 }, { 59, 2, 10, 1 },
            { 137, 61, 108, 1 }, { 177, 3, 8 }, { 4, 1, 9 }, { 229, 1, 8 }, { 253, 2, 7 },
            { 137, 26, 193, 1 }, { 137, 41, 82, 1 }, { 14, 1, 8 }, { 233, 2, 8 },
            { 137, 48, 76, 1 }, { 200, 8140995, 2 }, { 63, 2, 4 }, { 62, 2, 2 },
            { 137, 25, 21, 1 }, { 70, 2, 2 }, { 137, 124, 157, 1 }, { 16, 2, 2 },
            { 137, 3, 185, 1 }, { 1, 2, 3 }, { 204, 1, 56 }, { 240, 1, 22 },
            { 137, 58, 265, 1 }, { 137, 152, 26, 1 }, { 163, 4, 1 }, { 250, 4, 9 },
            { 245, 479863, v7[f2(";\206\222֟\227\22{k", 3131844763551)] }, { 147, 3, 8 },
            { 137, 85, 84, 1 }, { 48, 4, 27 },
          },
          {
            { 263, 14, v7[f2("\215Gf\196\27", 6882799263721)] }, { 15, 1, 22 }, { 230, 1, 1 },
            { 97, 2, 2 }, { 137, 182, 95, 1 }, { 180, 1, 8 }, { 254, 1, 8 }, { 141, 1, 22 },
            { 228, 4, 17 }, { 173, 2, 2 }, { 137, 63, 39, 1 }, { 137, 191, 149, 1 },
            { 64, 1, 4 }, { 106, 4, 2 }, { 255, 2, 2 }, { 42, 2, 3 },
            { 3, 2, v7[f2("\233\r\226Q", 34462038181280)] }, { 1, 1, 8 }, { 137, 71, 33, 1 },
            { 162, 1, 22 }, { 246, 1, 41 }, { 221, 4, 10 }, { 186, 1, 11 }, { 73, 1, 15 },
            { 28, 2, 2 }, { 119, 2, 89, 1 }, { 238, 5, 180, 1 },
            { 263, 6, v7[f2("\145P\135\1\132", 3536633051165)] }, { 29, 7099096, 187, 1 },
            { 137, 29, 214, 1 }, { 42, 4, 1 }, { 137, 141, 220, 1 }, { 251, 1, 4 },
            { 227, 2, 4 }, { 90, 1, 3 }, { 109, 2, 70 }, { 3, 4, 97 }, { 257, 2, 130 },
            { 16, 4, 4 }, { 137, 79, 51, 1 }, { 84, 1, 5 }, { 137, 16, 217, 1 }, { 92, 2, 11 },
            { 245, 15568132, 4 }, { 70, 4, 11 }, { 63, 1, 56 }, { 20, 4, 21 }, { 183, 1, 8 },
            { 256, 1, 3 }, { 245, 14407713, 3, 1 }, { 98, 1, 2 }, { 228, 2, 10 }, { 166, 1, 4 },
            { 160, 3, 8 }, { 137, 82, 105, 1 }, { 137, 169, 196, 1 }, { 128, 2, 9 },
            { 129, 4, 4 }, { 127, 1, 4 }, { 114, 4, 8 }, { 192, 4, 5 }, { 194, 4, 132 },
            { 210, 1, 1 }, { 119, 1, 4 }, { 243, 2, 8 }, { 137, 21, 123, 1 }, { 204, 2, 5 },
            { 75, 3, 3 }, { 116, 1, 3 }, { 118, 2, 10 }, { 224, 4, 9 }, { 158, 4, 2 },
            { 219, 2, 2 }, { 79, 1, 8 }, { 245, 12944156, 210, 1 }, { 199, 1, 8 },
            { 263, 10, true }, { 180, 4, 3 }, { 137, 44, 99, 1 }, { 78, 2, 8 }, { 124, 2, 8 },
            { 9, 4, 11 }, { 75, 5, 1 }, { 36, 4, 1 }, { 105, 1, 8 }, { 108, 2, 259, 1 },
            { 263, 15, v7[f2("ӿl0", 32380532117235)] }, { 19, 1, 4 }, { 137, 77, 223, 1 },
            { 137, 87, 130, 1 }, { 72, 1, 8 }, { 212, 2, 4 }, { 137, 137, 227, 1 },
            { 46, 4, 1 }, { 178, 2, 0 }, { 137, 168, 250, 1 }, { 137, 40, 65, 1 },
            { 238, 6, 56, 1 }, { 137, 161, 53, 1 }, { 137, 42, 235, 1 }, { 93, 1, -281 },
            { 113, 5, 1 }, { 137, 123, 113, 1 }, { 25, 4, 65 }, { 18, 1, 27 }, { 207, 2, 2 },
            { 53, 1, 56 }, { 164, 4, 8 }, { 177, 4, 2 }, { 44, 1, 6 }, { 137, 143, 174, 1 },
            { 137, 83, 12, 1 }, { 177, 1, 48 }, { 137, 156, 270, 1 }, { 239, 4, 6 },
            { 223, 4, 13 }, { 137, 122, 78, 1 }, { 75, 1, 52 }, { 78, 1, -658 },
            { 137, 10, 152, 1 }, { 73, 3, 67, 1 }, { 141, 2, 173 }, { 137, 54, 253, 1 },
            { 196, 2, 170 }, { 149, 1, 15 }, { 263, 18, 14853 }, { 263, 9, 1 },
            { 137, 57, 150, 1 }, { 242, 1, 2 }, { 115, 2, 2 },
            { 263, 4, v7[f2("\255\247\183\28\249", 19422643696857)] }, { 79, 2, 10 },
            { 137, 94, 112, 1 }, { 127, 2, 104, 1 }, { 137, 56, 234, 1 }, { 191, 5, 0 },
            { 137, 104, 243, 1 }, { 244, 1, 21 }, { 205, 1, 27 }, { 82, 4, 6 },
            { 36, 3, 61, 1 }, { 161, 2, 176, 1 }, { 81, 1, 29, 1 }, { 97, 3, 2 }, { 186, 2, 3 },
            { 195, 1, 22 }, { 82, 1, -381 }, { 137, 47, 87, 1 }, { 137, 106, 59, 1 },
            { 200, 15568132, 2 }, { 263, 13, 110 }, { 126, 1, 4 }, { 220, 2, 4 },
            { 137, 173, 86, 1 }, { 48, 1, 8 }, { 35, 1, 4 }, { 187, 1, 200, 1 }, { 232, 1, 4 },
            { 214, 2, 30 }, { 263, 22, v7[f2("\147\154\141PQPH", 28163487388690)] },
            { 50, 1, 22 }, { 170, 1, 48 }, { 21, 3, 2 }, { 212, 4, 3 }, { 18, 3, 229, 1 },
            { 52, 1, 4 }, { 38, 1, 4 }, { 137, 155, 241, 1 }, { 154, 2, 4 }, { 124, 1, 47 },
            { 12, 2, 2 }, { 10, 2, 10 }, { 58, 1, 4 }, { 56, 4, 1 }, { 85, 1, -450 },
            { 178, 4, 1 }, { 114, 1, 56 }, { 137, 100, 221, 1 }, { 137, 15, 199, 1 },
            { 26, 1, 5 }, { 175, 2, 8 }, { 105, 4, 13 }, { 33, 2, 8 }, { 106, 2, 4 },
            { 265, 1, 40 }, { 113, 1, 27 }, { 137, 117, 232, 1 }, { 261, 2, 62, 1 },
            { 100, 1, 10 }, { 252, 4, 2 }, { 18, 2, 10 }, { 225, 1, -580 }, { 215, 4, 1 },
            { 181, 5, 1 }, { 192, 2, 8 },
          },
          {
            { 238, 2, 158, 1 }, { 262, 4, 1 }, { 137, 150, 68, 1 }, { 137, 109, 225, 1 },
            { 213, 1, 8 }, { 137, 90, 102, 1 },
            { 263, 23, v7[f2("\1555\161u\253", 31890515472829)] }, { 85, 4, 5 },
            { 140, 1, -592 }, { 137, 75, 79, 1 }, { 134, 3, 4 }, { 149, 3, 66, 1 },
            { 235, 4, 3 }, { 227, 3, 2 }, { 83, 5, -1 }, { 24, 1, 4 }, { 257, 1, 22 },
            { 107, 2, 138, 1 }, { 43, 2, 4 }, { 17, 2, 171, 1 },
            { 263, 11, v7[f2("\252\236Q\14", 32542845510920)] }, { 155, 4, 21 }, { 211, 1, 16 },
            { 267, 2, 3 }, { 137, 127, 207, 1 }, { 137, 99, 60, 1 }, { 96, 2, 8 },
            { 164, 2, 3 }, { 137, 136, 239, 1 }, { 137, 119, 73, 1 }, { 240, 2, 108 },
            { 137, 131, 195, 1 }, { 137, 144, 70, 1 }, { 137, 67, 22, 1 }, { 183, 4, 28 },
            { 137, 149, 9, 1 }, { 137, 92, 34, 1 }, { 137, 80, 181, 1 }, { 34, 2, 2 },
            { 137, 153, 110, 1 }, { 202, 2, 6 }, { 176, 2, 3 }, { 123, 2, 3 }, { 201, 1, 22 },
            { 155, 2, 4 }, { 137, 38, 266, 1 }, { 137, 2, 80, 1 }, { 269, 4, 1 }, { 48, 2, 2 },
            { 256, 4, 4 }, { 110, 4, 2 }, { 269, 2, 1 }, { 26, 2, 8 }, { 207, 4, 130 },
            { 137, 60, 121, 1 }, { 237, 2, 4 }, { 137, 5, 27, 1 }, { 266, 2, 3 }, { 93, 2, 4 },
            { 137, 24, 32, 1 }, { 188, 4, 1 }, { 248, 1, 4 }, { 8, 1, 4 }, { 137, 76, 170, 1 },
            { 204, 4, 2 }, { 137, 28, 154, 1 }, { 130, 2, 88 }, { 132, 1, 5 }, { 253, 1, 56 },
            { 137, 178, 175, 1 }, { 159, 2, 8 }, { 71, 2, 2 }, { 216, 1, 4 }, { 106, 1, 27 },
            { 36, 1, 15 }, { 137, 17, 52, 1 }, { 146, 1, -137 }, { 56, 1, 53 }, { 73, 4, 1 },
            { 224, 1, 64 }, { 181, 3, 173, 1 }, { 87, 3, 3 }, { 140, 2, 10 },
            { 188, 3, 206, 1 }, { 153, 2, 7 }, { 104, 1, 3 }, { 31, 5, 1 }, { 120, 4, 4 },
            { 53, 4, 8 }, { 154, 4, 5 }, { 158, 2, 4 }, { 36, 5, 0 }, { 137, 98, 118, 1 },
            { 117, 4, 1 }, { 103, 3, 1 }, { 28, 3, 3 },
            { 209, 1, v7[f2("\8Vٵ\247", 30096705176812)] }, { 246, 2, 2 }, { 165, 1, 22 },
            { 137, 174, 37, 1 }, { 221, 3, 11 }, { 137, 20, 218, 1 }, { 32, 2, 2 },
            { 137, 185, 153, 1 }, { 137, 101, 119, 1 }, { 173, 1, 10 }, { 72, 2, 10 },
            { 236, 5, 1 }, { 265, 3, 0 }, { 137, 166, 246, 1 }, { 172, 4, 3 }, { 40, 1, 5 },
            { 153, 1, 8 }, { 244, 2, 11 }, { 137, 183, 224, 1 }, { 31, 2, 6 }, { 243, 1, 8 },
            { 83, 4, 8 }, { 120, 1, 3 }, { 185, 2, 3 }, { 131, 2, 2 }, { 49, 2, 24 },
            { 100, 3, 2 }, { 137, 114, 236, 1 }, { 58, 2, 248, 1 }, { 31, 3, 208, 1 },
            { 95, 1, 48 }, { 135, 2, 8 }, { 11, 4, 10 }, { 137, 9, 172, 1 }, { 178, 1, 15 },
            { 137, 148, 212, 1 }, { 137, 78, 18, 1 }, { 7, 3, 189, 1 }, { 110, 1, -866 },
            { 29, 14407713, 263, 1 }, { 137, 184, 183, 1 }, { 7, 4, 3 }, { 178, 3, 203, 1 },
            { 266, 3, 2 }, { 6, 2, 169, 1 }, { 22, 4, 70 }, { 159, 1, 5 }, { 111, 2, 2 },
            { 137, 6, 254, 1 }, { 161, 1, 4 }, { 73, 5, 0 }, { 39, 1, 6 }, { 172, 1, 56 },
            { 128, 1, 60 }, { 123, 4, 5 }, { 137, 162, 226, 1 }, { 146, 2, 1 },
            { 263, 7, v7[f2("\140qt\255\156\219\192\155\1674=", 12462104577491)] },
            { 250, 1, 56 }, { 217, 1, 3 }, { 114, 2, 4 }, { 273, 1, 4 }, { 236, 2, 8 },
            { 137, 125, 147, 1 }, { 200, 14407713, 209, 1 }, { 77, 2, 5 }, { 99, 4, 1 },
            { 225, 2, 2 }, { 50, 2, 28 }, { 156, 1, 16 }, { 12, 3, 4 }, { 137, 111, 252, 1 },
            { 9, 2, 8 }, { 20, 2, 11 }, { 226, 1, 56 }, { 84, 2, 2 }, { 137, 175, 126, 1 },
            { 102, 2, 4 }, { 188, 2, 0 }, { 244, 4, 21 }, { 219, 1, 38 }, { 137, 189, 75, 1 },
            { 176, 1, 7 }, { 28, 1, 9 }, { 113, 4, 10 }, { 205, 5, 1 }, { 62, 4, 2 },
            { 137, 11, 42, 1 }, { 26, 4, 175 }, { 227, 4, 8 }, { 101, 1, 8 },
            { 137, 1, 146, 1 }, { 124, 4, 11 }, { 207, 1, 5 }, { 70, 3, 9 }, { 181, 1, 55 },
            { 189, 1, 9 }, { 151, 4, 4 }, { 120, 2, 3 },
          },
        },
        274, 81
      ),
      getfenv, getfenv() or _ENV, setfenv,
      unpack or table[v7[f2("\166$\18%BX", 15650222020010)]], error, getmetatable, setmetatable,
      select, newproxy, { [1] = select(v7[f2("\r", 33771459768765)], ...), ... }, tonumber, ...
    )
  end
end

-- https://leakd.fr