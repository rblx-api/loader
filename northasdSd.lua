-- lph dump
local _junk = 12345; function _junkFunc() return _junk * 9 end
local v1 = function() end
local v1827 = function() end
local v3 = v4("return '\\v5\\v6\\v7\\v8\\v9\\v10\\v11\\v12\\v13\\v14\\v15'")()
do
local v16 = v17:v18(v4("return '\\v19\\v9\\v9\\v20\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v25 = v4("return '\\v5\\v6\\v7\\v8\\v9\\v10\\v11\\v12\\v13\\v14\\v15'")()
local v26
local function v4()
if v26 then return v26 end
v26 = {}
if v27 then
v28(function()
local v29 = v27(v25)
local v30 = v16:v31(v29)
if v32(v30) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v26 = v30 end
end)
end
return v26
end
v35.v36 = {
v37 = function(v38)
local v39 = v4()
if v32(v39[v38]) ~= v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v39[v38] = {} end
return v39[v38]
end,
v40 = function()
if not v41 then return end
v28(function() v41(v25, v16:v42(v4())) end)
end,
}
end
v35.v43 = nil
do
local v44 = {}
local v45 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v48 = v17:v18(v4("return '\\v49\\v8\\v10\\v11\\v50\\v7\\v20\\v14\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v51 = v17:v18(v4("return '\\v52\\v53\\v10\\v10\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v54 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
v44.v56 = {
v57 = v58.v59(0, 0, 0),
v60 = v58.v59(8, 8, 8),
v61 = v58.v59(13, 13, 13),
v62 = v58.v59(11, 11, 11),
v63 = v58.v59(16, 16, 16),
v64 = v58.v59(28, 28, 28),
v65 = v58.v59(22, 22, 22),
v66 = v58.v59(32, 32, 32),
v67 = v58.v59(255, 255, 255),
v68 = v58.v59(255, 255, 255),
v69 = v58.v59(185, 185, 185),
v70 = v58.v59(32, 32, 32),
v71 = v58.v59(245, 245, 245),
v72 = v58.v59(140, 140, 140),
v73 = v58.v59(85, 85, 85),
v74 = v58.v59(225, 55, 65),
v75 = v58.v59(220, 220, 220),
v76 = v58.v59(48, 48, 48),
v77 = v58.v59(255, 255, 255),
}
v44.v78 = v79.v80.v81
v44.v82 = v79.v80.v83
v44.v84 = v79.v80.v85
v44.v86 = 48
v44.v87 = 34
v44.v88 = 10
function v44.v89(v90, v91, v92, v93)
local v94 = v95.v96(v4("return '\\v49\\v50\\v97\\v23\\v8\\v9\\v97\\v33\\v47\\v6\\v14\\v9'")())
v94.v98 = v79.v98.v99
v94.v100 = v101.v96(0, v91 or 6)
v94.v102 = v90
local v103 = v95.v96(v4("return '\\v49\\v50\\v46\\v33\\v104\\v104\\v23\\v7\\v105'")())
v103.v106 = v101.v96(0, v92 or 4)
v103.v107 = v101.v96(0, v93 or 6)
v103.v108 = v101.v96(0, v44.v88)
v103.v109 = v101.v96(0, v44.v88)
v103.v102 = v90
local v110 = 0
return function(v111)
v110 += 1
if v111 then
v111.v99 = v110
if v111.v112 then
v111.v112 = v113.v114(0, 0)
end
if v111.v115 and v111.v115.v116.v117 == 1 and v111.v115.v116.v118 == -2 * v44.v88 then
v111.v115 = v113.v96(1, 0, v111.v115.v119.v117, v111.v115.v119.v118)
end
end
return v110
end
end
function v44.v120(v111, v121)
local v122 = v95.v96(v4("return '\\v49\\v50\\v123\\v6\\v11\\v7\\v10\\v11'")())
v122.v124 = v101.v96(0, v121 or 8)
v122.v102 = v111
return v122
end
function v44.v125(v111, v126, v30)
local v127 = v95.v96(v4("return '\\v49\\v50\\v21\\v9\\v11\\v6\\v128\\v10'")())
v127.v129 = v126 or v44.v56.v76
v127.v130 = v30 or 1
v127.v131 = v79.v131.v132
v127.v102 = v111
return v127
end
function v44.v133(v134, v135)
local v90 = (v136 and v136()) or v17:v18(v4("return '\\v123\\v6\\v11\\v10\\v137\\v14\\v23'")()) or v45.v138:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
v28(function()
local v140 = v90:v141(v134)
if v140 then v140:v142() end
local v143 = v45.v138:v141(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
local v144 = v143 and v143:v141(v134)
if v144 then v144:v142() end
end)
local v145 = v95.v96(v4("return '\\v21\\v24\\v11\\v10\\v10\\v7\\v137\\v14\\v23'")())
v145.v146 = v134
v145.v147 = false
v145.v148 = v79.v148.v149
v145.v150 = v135 or 999999
v145.v151 = true
v28(function() v145.v102 = v90 end)
if not v145.v102 then v145.v102 = v45.v138:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")()) end
return v145
end
function v44.v152(v153, v154, v155)
local v156, v157, v158
v153.v159:v160(function(v161)
if v161.v162 == v79.v162.v163 or v161.v162 == v79.v162.v164 then
v156 = true
v157 = v161.v112
v158 = v154.v112
end
end)
v153.v165:v160(function(v161)
if v161.v162 == v79.v162.v163 or v161.v162 == v79.v162.v164 then
if v156 and v155 then v28(v155, v154) end
v156 = false
end
end)
v48.v166:v160(function(v161)
if not v156 then return end
if v161.v162 == v79.v162.v167 or v161.v162 == v79.v162.v164 then
local v39 = v161.v112 - v157
v154.v112 = v113.v96(v158.v116.v117, v158.v116.v118 + v39.v116, v158.v119.v117, v158.v119.v118 + v39.v119)
end
end)
end
function v44.v168(v169)
local v170 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v170.v146 = v169.v134 or v3
v170.v172 = true
v170.v173 = 0
local v174 = v175.v176
local v177 = v174 and v174.v178 or v179.v96(1280, 720)
local v180 = v181.v182(v169.v183 or 260, v181.v184(300, v177.v116 - 28))
local v185 = v181.v182(v169.v186 or 300, v181.v184(260, v177.v119 - 36))
v170.v115 = v113.v114(v180, v185)
v170.v112 = v113.v114(
v181.v187(v169.v188 or 200, 8, v181.v184(8, v177.v116 - v180 - 8)),
v181.v187(v169.v189 or 200, 8, v181.v184(8, v177.v119 - v185 - 8))
)
v170.v190 = v44.v56.v60
v170.v191 = 0
v44.v120(v170, 10)
v44.v125(v170, v44.v56.v76, 1)
v170.v102 = v169.v90
local v192 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v170)
v192.v146 = v4("return '\\v19\\v10\\v33\\v104\\v10\\v11'")()
v192.v115 = v113.v96(1, 0, 0, 34)
v192.v190 = v44.v56.v61
v192.v173 = 0
v44.v120(v192, 10)
local v193 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v192)
v193.v115 = v113.v96(1, 0, 0, 10)
v193.v112 = v113.v96(0, 0, 1, -10)
v193.v190 = v44.v56.v61
v193.v173 = 0
local v30 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")(), v192)
v30.v115 = v113.v96(1, v169.v196 and -34 or 0, 1, 0)
v30.v112 = v113.v114(v169.v196 and 16 or 0, 0)
v30.v191 = 1
v30.v197 = v198(v169.v199 or v169.v134 or v3)
v30.v80 = v44.v84
v30.v200 = 12
v30.v201 = v44.v56.v71
v30.v202 = false
v30.v172 = true
local v203 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v170)
v203.v115 = v113.v96(0, 36, 0, 2)
v203.v112 = v113.v96(0.5, -18, 0, 31)
v203.v190 = v44.v56.v68
v203.v173 = 0
v44.v120(v203, 2)
local v204 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v170)
v204.v115 = v113.v96(1, 0, 0, 1)
v204.v112 = v113.v114(0, 34)
v204.v190 = v44.v56.v76
v204.v173 = 0
if v169.v196 then
local v188 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")(), v192)
v188.v115 = v113.v114(22, 22)
v188.v112 = v113.v96(1, -27, 0, 6)
v188.v190 = v44.v56.v65
v188.v197 = v4("return '\\v194'")()
v188.v80 = v44.v82
v188.v200 = 12
v188.v201 = v44.v56.v72
v188.v202 = false
v44.v120(v188, 6)
v44.v125(v188, v44.v56.v76, 1)
v188.v205:v160(function()
v51:v206(v188, v207.v96(0.08), { v190 = v44.v56.v74, v201 = v44.v56.v71 }):v208()
end)
v188.v209:v160(function()
v51:v206(v188, v207.v96(0.08), { v190 = v44.v56.v65, v201 = v44.v56.v72 }):v208()
end)
v188.v210:v160(function()
if v169.v211 then v169.v211() else v170.v212 = false end
end)
end
local v213 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v170)
v213.v146 = v4("return '\\v195\\v6\\v104\\v47'")()
v213.v191 = 1
v213.v173 = 0
v213.v112 = v113.v96(0, 0, 0, 38)
v213.v115 = v113.v96(1, 0, 1, -38)
v44.v152(v30, v170, v169.v155)
return v170, v213, v30
end
function v44.v38(v169)
local v214 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v214.v115 = v169.v215 or v113.v96(1, -2 * v44.v88, 0, v169.v186 or 18)
v214.v112 = v169.v216 or v113.v114(v169.v188 or v44.v88, v169.v189 or 0)
v214.v191 = 1
v214.v173 = 0
v214.v102 = v169.v90
local v217 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v214)
v217.v115 = v113.v96(0.22, 0, 0, 1)
v217.v112 = v113.v96(0, 0, 0.5, 0)
v217.v190 = v44.v56.v76
v217.v173 = 0
local v218 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v214)
v218.v115 = v113.v96(0.22, 0, 0, 1)
v218.v112 = v113.v96(0.78, 0, 0.5, 0)
v218.v190 = v44.v56.v76
v218.v173 = 0
local v219 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")(), v214)
v219.v115 = v113.v96(0.54, 0, 1, 0)
v219.v112 = v113.v96(0.23, 0, 0, 0)
v219.v191 = 1
v219.v80 = v44.v82
v219.v200 = 10
v219.v201 = v44.v56.v72
v219.v197 = v220.v221(v198(v169.v222 or v4("return ''")()))
return v214, v219
end
function v44.v223(v169)
local v224 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")())
v224.v115 = v169.v215 or v113.v96(1, -2 * v44.v88, 0, v169.v186 or 36)
v224.v112 = v169.v216 or v113.v114(v169.v188 or v44.v88, v169.v189 or 0)
v224.v190 = v44.v56.v63
v224.v197 = v4("return ''")()
v224.v202 = false
v224.v173 = 0
v224.v172 = true
v224.v225 = true
v44.v120(v224, 7)
local v226 = v44.v125(v224, v44.v56.v76, 1)
v224.v102 = v169.v90
local v219 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")(), v224)
v219.v191 = 1
v219.v112 = v113.v114(10, 0)
v219.v115 = v113.v96(1, -64, 1, 0)
v219.v80 = v44.v82
v219.v200 = 11
v219.v201 = v44.v56.v71
v219.v227 = v79.v227.v228
v219.v229 = v79.v229.v230
v219.v197 = v169.v222 or v4("return ''")()
local v231 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v224)
v231.v115 = v113.v114(34, 16)
v231.v232 = v179.v96(1, 0.5)
v231.v112 = v113.v96(1, -10, 0.5, 0)
v231.v190 = v44.v56.v70
v231.v173 = 0
v44.v120(v231, 8)
local v233 = v44.v125(v231, v44.v56.v76, 1)
local v234 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v231)
v234.v115 = v113.v114(12, 12)
v234.v232 = v179.v96(0, 0.5)
v234.v112 = v113.v96(0, 2, 0.5, 0)
v234.v190 = v44.v56.v72
v234.v173 = 0
v44.v120(v234, 6)
local v235 = false
local function v236(v237)
v235 = not not v237
v51:v206(v231, v207.v96(0.12), {
v190 = v235 and v44.v56.v67 or v44.v56.v70
}):v208()
v51:v206(v234, v207.v96(0.12), {
v112 = v235 and v113.v96(0, 20, 0.5, 0) or v113.v96(0, 2, 0.5, 0),
v190 = v235 and v44.v56.v57 or v44.v56.v72
}):v208()
v226.v129 = v235 and v44.v56.v77 or v44.v56.v76
v233.v129 = v235 and v44.v56.v77 or v44.v56.v76
end
if v169.v237 ~= nil then v236(v169.v237) end
v224.v205:v160(function()
if not v235 then v51:v206(v224, v207.v96(0.07), { v190 = v44.v56.v64 }):v208() end
end)
v224.v209:v160(function()
if not v235 then v51:v206(v224, v207.v96(0.07), { v190 = v44.v56.v63 }):v208() end
end)
if v169.v238 then v224.v210:v160(v169.v238) end
return v224, v236
end
function v44.v239(v169)
local v240 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")())
v240.v115 = v169.v215 or v113.v96(1, -2 * v44.v88, 0, v169.v186 or v44.v87)
v240.v112 = v169.v216 or v113.v114(v169.v188 or v44.v88, v169.v189 or 0)
v240.v190 = v169.v241 and v44.v56.v68 or v44.v56.v65
v240.v197 = v169.v222 or v4("return ''")()
v240.v80 = v44.v82
v240.v200 = 13
v240.v201 = v169.v241 and v58.v59(0, 0, 0) or v44.v56.v71
v240.v173 = 0
v240.v202 = false
v240.v172 = true
v240.v225 = true
v44.v120(v240, 7)
local v226 = v44.v125(v240, v44.v56.v76, 1)
v240.v102 = v169.v90
local v242 = false
local function v236(v237)
v242 = not not v237
v240.v190 = v242 and v44.v56.v67 or v44.v56.v65
v240.v201 = v242 and v58.v59(0, 0, 0) or v44.v56.v71
v226.v129 = v242 and v44.v56.v77 or v44.v56.v76
end
if v169.v237 ~= nil then v236(v169.v237) end
v240.v205:v160(function()
if not v242 then v51:v206(v240, v207.v96(0.07), { v190 = v44.v56.v66 }):v208() end
end)
v240.v209:v160(function()
if not v242 then v51:v206(v240, v207.v96(0.07), { v190 = v44.v56.v65 }):v208() end
end)
if v169.v238 then v240.v210:v160(v169.v238) end
return v240, v236
end
function v44.v243(v169)
local v240 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")())
v240.v115 = v113.v114(v169.v183 or 32, v169.v186 or 24)
v240.v112 = v169.v216 or v113.v114(v169.v188 or 0, v169.v189 or 0)
v240.v190 = v44.v56.v65
v240.v197 = v169.v222 or v4("return ''")()
v240.v80 = v44.v82
v240.v200 = v169.v244 or 12
v240.v201 = v44.v56.v71
v240.v173 = 0
v240.v202 = false
v240.v172 = true
v240.v225 = true
v44.v120(v240, 6)
v44.v125(v240, v44.v56.v76, 1)
v240.v102 = v169.v90
v240.v205:v160(function()
v51:v206(v240, v207.v96(0.07), { v190 = v44.v56.v66 }):v208()
end)
v240.v209:v160(function()
v51:v206(v240, v207.v96(0.07), { v190 = v44.v56.v65 }):v208()
end)
if v169.v238 then v240.v210:v160(v169.v238) end
return v240
end
function v44.v245(v169)
local v203 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v203.v115 = v169.v215 or v113.v96(1, -2 * v44.v88, 0, v169.v186 or 24)
v203.v112 = v169.v216 or v113.v114(v169.v188 or v44.v88, v169.v189 or 0)
v203.v191 = 1
v203.v173 = 0
v203.v102 = v169.v90
local v246 = v169.v246 or {}
local v247 = v181.v184(#v246, 1)
local v91 = v169.v91 or 4
local v248 = v91 * (v247 - 1)
local v249 = {}
for v250, v251 in v252(v246) do
local v253 = (v32(v251) == v4("return '\\v9\\v33\\v15\\v34\\v10'")()) and v251.v254 or v251
local v255 = (v32(v251) == v4("return '\\v9\\v33\\v15\\v34\\v10'")()) and (v251.v256 or v198(v253)) or v198(v253)
local v257 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")(), v203)
v257.v115 = v113.v96(1 / v247, -v248 / v247, 1, 0)
v257.v112 = v113.v96((v250 - 1) / v247, (v91 * (v250 - 1)) - (v248 * (v250 - 1)) / v247, 0, 0)
v257.v190 = v44.v56.v65
v257.v80 = v44.v82
v257.v200 = 10
v257.v201 = v44.v56.v71
v257.v197 = v255
v257.v173 = 0
v257.v202 = false
v44.v120(v257, 6)
local v226 = v44.v125(v257, v44.v56.v76, 1)
v257.v210:v160(function()
if v169.v258 then v169.v258(v253, v255) end
end)
v249[#v249 + 1] = { v257 = v257, v226 = v226, v253 = v253 }
end
local function v259()
local v260 = v169.v37 and v169.v37()
for v261, v262 in v252(v249) do
local v263 = false
if v32(v260) == v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")() and v32(v262.v253) == v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")() then
v263 = v181.v264(v260 - v262.v253) < 0.01
else
v263 = (v260 == v262.v253)
end
v262.v257.v190 = v263 and v44.v56.v67 or v44.v56.v65
v262.v257.v201 = v263 and v58.v59(0, 0, 0) or v44.v56.v71
v262.v226.v129 = v263 and v44.v56.v77 or v44.v56.v76
end
end
v259()
return v203, v259
end
function v44.v256(v169)
local v265 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")())
v265.v191 = 1
v265.v173 = 0
v265.v115 = v169.v215 or v113.v96(1, -(v169.v183 and 0 or 2 * v44.v88), 0, v169.v186 or 18)
if v169.v183 then v265.v115 = v113.v114(v169.v183, v169.v186 or 18) end
v265.v112 = v169.v216 or v113.v114(v169.v188 or v44.v88, v169.v189 or 0)
v265.v197 = v169.v222 or v4("return ''")()
v265.v80 = v169.v266 and v44.v82 or v44.v78
v265.v200 = v169.v267 or 11
v265.v201 = v169.v126 or (v169.v268 and v44.v56.v72 or v44.v56.v71)
v265.v227 = v169.v269 or v79.v227.v228
v265.v229 = v79.v229.v230
v265.v102 = v169.v90
return v265
end
function v44.v224(v169)
local v121 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v121.v115 = v169.v215 or v113.v96(1, -2 * v44.v88, 0, v169.v186 or v44.v86)
v121.v112 = v169.v216 or v113.v114(v169.v188 or v44.v88, v169.v189 or 0)
v121.v190 = v44.v56.v63
v121.v173 = 0
v44.v120(v121, 7)
local v226 = v44.v125(v121, v44.v56.v76, 1)
v121.v102 = v169.v90
local function v270(v237)
v121.v190 = v237 and v44.v56.v64 or v44.v56.v63
v226.v129 = v237 and v44.v56.v77 or v44.v56.v76
end
if v169.v271 then v270(true) end
return v121, v270
end
function v44.v272(v169)
local v127 = v95.v96(v4("return '\\v21\\v24\\v11\\v6\\v34\\v34\\v23\\v7\\v105\\v171\\v11\\v33\\v5\\v10'")())
v127.v190 = v44.v56.v57
v127.v173 = 0
v127.v112 = v113.v96(0, v44.v88 - 2, 0, v169.v189 or 0)
v127.v115 = v113.v96(1, -2 * (v44.v88 - 2), 1, -((v169.v189 or 0) + (v169.v273 or 6)))
v127.v274 = 3
v127.v275 = v44.v56.v68
v127.v276 = v113.v96(0, 0, 0, 0)
v127.v277 = v79.v278.v119
v44.v120(v127, 8)
v44.v125(v127, v44.v56.v76, 1)
v127.v102 = v169.v90
return v127
end
function v44.v279(v169)
local v182, v184, v280 = v169.v182, v169.v184, v169.v280 or 1
local v224 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v224.v115 = v169.v215 or v113.v96(1, -2 * v44.v88, 0, 42)
v224.v112 = v169.v216 or v113.v114(v169.v188 or v44.v88, v169.v189 or 0)
v224.v191 = 1
v224.v173 = 0
v224.v102 = v169.v90
local v219 = v44.v256({ v90 = v224, v188 = 2, v189 = 0, v186 = 18, v266 = true, v267 = 11 })
v219.v115 = v113.v96(1, -80, 0, 18)
local v281 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")(), v224)
v281.v115 = v113.v96(1, -4, 0, 10)
v281.v112 = v113.v114(2, 26)
v281.v190 = v44.v56.v70
v281.v197 = v4("return ''")(); v281.v202 = false
v281.v173 = 0; v281.v172 = true
v44.v120(v281, 5)
v44.v125(v281, v44.v56.v76, 1)
local v282 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v281)
v282.v115 = v113.v96(0, 0, 1, 0)
v282.v190 = v44.v56.v68
v282.v173 = 0
v44.v120(v282, 5)
local v234 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v281)
v234.v115 = v113.v114(14, 14)
v234.v232 = v179.v96(0.5, 0.5)
v234.v190 = v44.v56.v71
v234.v173 = 0
v44.v120(v234, 7)
v44.v125(v234, v44.v56.v57, 1)
local function v283(v284)
if v280 < 1 then return v220.v285(v4("return '\\v286\\v287\\v288\\v289'")(), v284) end
return v198(v181.v290(v284 + 0.5))
end
local function v259()
local v284 = v181.v187(v291(v169.v37()) or v182, v182, v184)
local v292 = (v284 - v182) / v181.v184(v184 - v182, 1e-6)
v282.v115 = v113.v96(v292, 0, 1, 0)
v234.v112 = v113.v96(v292, 0, 0.5, 0)
v219.v197 = (v169.v256 or v4("return ''")()) .. v4("return '\\v12\\v12'")() .. v283(v284)
end
local function v293(v188, v294)
local v292 = v181.v187((v188 - v281.v295.v116) / v181.v184(v281.v296.v116, 1), 0, 1)
local v284 = v182 + (v184 - v182) * v292
v284 = v181.v187(v181.v290(v284 / v280 + 0.5) * v280, v182, v184)
v169.v297(v284)
v259()
if v169.v298 then v169.v298(v284, v294) end
end
local v299 = false
v281.v159:v160(function(v161)
if v161.v162 == v79.v162.v163 or v161.v162 == v79.v162.v164 then
v299 = true
v293(v161.v112.v116, false)
end
end)
v48.v166:v160(function(v161)
if not v299 then return end
if v161.v162 == v79.v162.v167 or v161.v162 == v79.v162.v164 then
v293(v161.v112.v116, false)
end
end)
v48.v165:v160(function(v161)
if v161.v162 == v79.v162.v163 or v161.v162 == v79.v162.v164 then
if v299 then
v299 = false
local v284 = v291(v169.v37()) or v182
if v169.v298 then v169.v298(v284, true) end
end
end
end)
local function v300(v301)
local v284 = v181.v187((v291(v169.v37()) or v182) + v301 * v280, v182, v184)
v169.v297(v284)
v259()
if v169.v298 then v169.v298(v284, true) end
end
v44.v243({ v90 = v224, v216 = v113.v96(1, -62, 0, 0), v183 = 28, v186 = 18, v222 = v4("return '\\v302'")(), v238 = function() v300(-1) end })
v44.v243({ v90 = v224, v216 = v113.v96(1, -30, 0, 0), v183 = 28, v186 = 18, v222 = v4("return '\\v303'")(), v238 = function() v300(1) end })
v259()
return v224, v259
end
function v44.v304(v169)
local v305 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v6\\v194'")())
v305.v115 = v169.v215 or v113.v96(1, -2 * v44.v88, 0, v169.v186 or 26)
v305.v112 = v169.v216 or v113.v114(v169.v188 or v44.v88, v169.v189 or 0)
v305.v190 = v44.v56.v57
v305.v173 = 0
v305.v80 = v44.v78
v305.v200 = 11
v305.v201 = v44.v56.v71
v305.v306 = v169.v307 or v4("return ''")()
v305.v308 = v44.v56.v72
v305.v197 = v169.v222 or v4("return ''")()
v305.v309 = false
v305.v227 = v79.v227.v228
v44.v120(v305, 7)
v44.v125(v305, v44.v56.v76, 1)
local v103 = v95.v96(v4("return '\\v49\\v50\\v46\\v33\\v104\\v104\\v23\\v7\\v105'")(), v305)
v103.v108 = v101.v96(0, 8)
v305.v102 = v169.v90
return v305
end
do
local v145, v214
local function v310()
if v145 and v145.v102 then return end
v145 = v44.v133(v3, 1000000)
v214 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v145)
v214.v191 = 1
v214.v173 = 0
v214.v232 = v179.v96(1, 1)
v214.v112 = v113.v96(1, -16, 1, -16)
v214.v115 = v113.v114(260, 300)
local v94 = v95.v96(v4("return '\\v49\\v50\\v97\\v23\\v8\\v9\\v97\\v33\\v47\\v6\\v14\\v9'")(), v214)
v94.v98 = v79.v98.v99
v94.v311 = v79.v311.v312
v94.v313 = v79.v313.v314
v94.v100 = v101.v96(0, 6)
end
local v110 = 0
function v44.v315(v199, v222, v316)
v310()
if #v214:v317() > 6 then
for v261, v122 in v252(v214:v317()) do
if v122:v318(v4("return '\\v171\\v11\\v33\\v5\\v10'")()) then v122:v142(); break end
end
end
v110 += 1
local v319 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v319.v115 = v113.v114(260, 46)
v319.v190 = v44.v56.v60
v319.v173 = 0
v319.v99 = v110
v319.v191 = 1
v44.v120(v319, 8)
v44.v125(v319, v316 and v44.v56.v74 or v44.v56.v76)
local v203 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v319)
v203.v115 = v113.v96(0, 3, 1, -12)
v203.v112 = v113.v114(6, 6)
v203.v190 = v316 and v44.v56.v74 or v44.v56.v68
v203.v173 = 0
v44.v120(v203, 2)
local v320 = v44.v256({ v90 = v319, v188 = 16, v189 = 6, v186 = 16, v266 = true, v267 = 11, v222 = v3 })
v320.v115 = v113.v96(1, -22, 0, 16)
local v240 = v44.v256({ v90 = v319, v188 = 16, v189 = 23, v186 = 16, v267 = 11, v268 = true, v222 = v198(v222 or v4("return ''")()) })
v240.v115 = v113.v96(1, -22, 0, 16)
v319.v102 = v214
v51:v206(v319, v207.v96(0.15), { v191 = 0 }):v208()
v321.v322(3, function()
if not v319.v102 then return end
local v323 = v51:v206(v319, v207.v96(0.1), { v191 = 1 })
v323:v208()
v323.v324:v325()
if v319.v102 then v319:v142() end
end)
end
end
v35.v43 = v44
end
local v44 = v35.v43
local v326 = 0
local function v327(v328)
v326 = v326 + 1
local v329 = v326
v321.v330(function()
v321.v331(6)
for v261 = 1, v329 do v321.v331() end
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
while not v332.v138 do v321.v331() end
v328()
end)
end
local function v333(v328)
v321.v330(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
while not v332.v138 do v321.v331() end
v328()
end)
end
v333(function()
v321.v331(3)
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v335 = v332.v138
while not v335 do v321.v331() v335 = v332.v138 end
local v138 = v335
local v336 = v175
local function v337(v134)
return v17:v338(v134) or v17:v18(v134)
end
local v339 = v340(v35, v4("return '\\v341\\v34\\v47\\v8\\v23\\v14\\v5\\v50\\v7\\v22\\v23\\v8\\v123\\v6\\v7\\v289\\v23\\v105'")()) or {}
v35.v342 = v339
v339.v343 = v291(v35.v343) or v291(v339.v343) or 5
v339.v344 = v291(v35.v344) or v291(v339.v344) or 180
v339.v345 = v35.v345 == true or v339.v345 == true
if v339.v346 == nil then
v339.v346 = (v35.v347 == true)
end
if v339.v348 == nil then
local v349 = v35.v36 and v35.v36.v37(v4("return '\\v23\\v7\\v22\\v23\\v8'")()) or {}
v339.v348 = v349.v350 ~= false
end
v339.v351 = v339.v351 == true
v339.v352 = v291(v339.v352) or 0.1
local function v353()
v35.v343 = v339.v343
v35.v344 = v339.v344
v35.v345 = v339.v345 == true
v35.v347 = v339.v346 == true
v28(function()
if v35.v36 then
local v354 = v35.v36.v37(v4("return '\\v23\\v7\\v22\\v23\\v8'")())
v354.v355 = v35.v344
v354.v356 = v35.v343
v354.v357 = v35.v345
v354.v358 = v35.v347
v354.v350 = v339.v348 == true
v35.v36.v40()
end
end)
end
do
v339.v351 = v339.v351 == true
if v339.v346 == nil then
v339.v346 = true
end
if v339.v352 == nil then
v339.v352 = 0.1
end
local v359, v360 = {}, {}
local v361 = {
v362 = v363({}, {
v364 = function(v30, v365)
local v254 = v337(v365)
v366(v30, v365, v254)
return v254
end,
}),
v138 = v138,
}
v361.v367 = function()
return v32(v136) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() and v136() or v337(v4("return '\\v123\\v6\\v11\\v10\\v137\\v14\\v23'")())
end
v361.v368 = function(v254)
v360[#v360 + 1] = v254
return v254
end
v361.v160 = function(v369, v370)
local v371 = v369:v160(v370)
v359[#v359 + 1] = v371
return v371
end
v361.v372 = {
v373 = function(v261, v374)
v1827(v4("return '\\v375\\v341\\v34\\v47\\v8\\v23\\v14\\v5\\v12\\v50\\v7\\v22\\v23\\v8\\v376\\v12'")() .. v198(v374))
end,
}
local v377 = {}
local v378 = {
v379 = v4("return '\\v21\\v23\\v7\\v128\\v21\\v34\\v23\\v104\\v10\\v11\\v380\\v33\\v34\\v14\\v10'")(),
v381 = v4("return '\\v50\\v7\\v22\\v23\\v8\\v21\\v9\\v10\\v33\\v34\\v382\\v7\\v105\\v34\\v10'")(),
[v4("return '\\v382\\v14\\v9\\v6\\v12\\v6\\v7\\v12\\v8\\v9\\v10\\v33\\v34'")()] = v4("return '\\v382\\v14\\v9\\v6\\v50\\v7\\v22\\v23\\v8\\v383\\v14\\v11\\v23\\v7\\v105\\v21\\v9\\v10\\v33\\v34'")(),
[v4("return '\\v382\\v14\\v9\\v6\\v12\\v11\\v6\\v9\\v33\\v9\\v10'")()] = v4("return '\\v50\\v7\\v22\\v23\\v8\\v382\\v14\\v9\\v6\\v55\\v6\\v9\\v33\\v9\\v10'")(),
[v4("return '\\v55\\v10\\v24\\v6\\v22\\v10\\v11\\v12\\v34\\v33\\v105\\v15\\v33\\v24\\v128'")()] = v4("return '\\v50\\v7\\v22\\v23\\v8\\v55\\v10\\v24\\v6\\v22\\v10\\v11\\v97\\v33\\v105\\v15\\v33\\v24\\v128'")(),
}
local v384
local function v385(v386)
v35.v387 = v386
v35.v387 = v386
v35.v388 = v386
v35.v389 = v386 and v4("return '\\v33\\v24\\v9\\v23\\v22\\v10'")() or v4("return '\\v8\\v9\\v6\\v20\\v20\\v10\\v104'")()
if v35.v390 then
v28(v35.v390, v386)
end
end
local function v391(v392, v223)
local v365 = v393(v378[v392.v146], v4("return '\\v49\\v7\\v128\\v7\\v6\\v53\\v7\\v12\\v104\\v6\\v7\\v6\\v11\\v12\\v6\\v20\\v9\\v23\\v6\\v7'")())
if v339[v365] == nil then
v339[v365] = v223 and v392.v394 == true or v392.v394
end
local v395 = {}
v363(v395, {
v364 = function(v261, v396)
if v396 == v4("return '\\v380\\v33\\v34\\v14\\v10'")() then
return v291(v339[v365]) or v392.v394
end
if v396 == v4("return '\\v341\\v7\\v33\\v15\\v34\\v10\\v104'")() then
return v339[v365] == true
end
end,
})
function v395:v397(v254)
v339[v365] = v181.v187(v291(v254) or v392.v394, v392.v398, v392.v399)
if v35.v400 then
v35.v400()
end
end
function v395:v401(v254)
v339[v365] = v254 == true
v28(v353)
end
v377[v392.v146] = v395
return v395
end
local v402 = { v403 = { v404 = {} } }
function v402.v403.v404:v405(v392)
local v395 = { v406 = false }
function v395:v401(v254)
v407.v408 = (v407.v408 or 0) + 1
v254 = v254 == true
if v407.v406 == v254 then
return
end
v407.v406 = v254
v407.v409 = (v407.v409 or 0) + 1
local v410, v411 = v28(v392.v412, v254)
v407.v409 = v181.v184(0, v407.v409 - 1)
if not v410 then
v407.v406 = false
v385(false)
v1827(v4("return '\\v375\\v341\\v34\\v47\\v8\\v23\\v14\\v5\\v12\\v50\\v7\\v22\\v23\\v8\\v376\\v12'")() .. v198(v411))
return
end
if v254 and v407.v413 and not v407.v413() then
v407.v406 = false
end
v385(v407.v406)
end
function v395:v414(v392)
return v391(v392, false)
end
function v395:v415(v392)
return v391(v392, true)
end
v384 = v395
return v395
end
local function v416()
local v417 = v361
local v418 = v402
local v419 = v363({}, {
v364 = function(v261, v365)
if v365 == v4("return '\\v195\\v14\\v8\\v47'")() then
return v35.v420 == true or v35.v420 == true
end
end,
})
local v421 = v181.v182
local v422 = v181.v184
local v423 = v181.v187
local v424 = v181.v290
local v425 = v181.v426
local v427 = v181.v428
local v429 = v181.v430
local v431 = v181.v432
local v433 = v417.v362.v334
local v434 = v417.v362.v435
local v436 = v417.v138
local v437 =
[[v438=52E4B792-v439-4861-v440-v441&12334BC0-59C9-4397-v442-v443&v444-v445-42AF-9183-2D7E986CB6DF&9D62FD73-2CD4-4432-v446-7B0621F60FDE&v447-8E86-4A90-8F8C-v448&824365C2-3AD4-40D7-v449-560A55E94D53&v450=99304685759272]]
local v451 = 0.8
local v452
local v453
local v454
local v455
local v456
local v457
local v458 = false
local v459 = -v181.v432
local v460
local v461
local v462
local v463
local v464 = false
local v465 = 0
local v466
local v467 = {}
local v468
local v469
local v470
local v471
local v472
local v473
local v474
local v475
local v476 = {}
local v477 = {}
local v478 = {}
local v479 = {}
local v480 = 0
local function v373(v481, v482)
v417.v372.v373(v4("return '\\v50\\v7\\v22\\v23\\v8\\v23\\v15\\v34\\v10'")(), v481, v482, 2.5)
end
local function v483()
for v481, v482 in v467 do
v482:v484()
end
v485.v486(v467)
end
local function v487(v481)
local v482, v488 = v431, -v431
for v489, v490 in v481:v491() do
if v490:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) and v490 ~= v460 then
v482 = v421(v482, v490.v112.v119 - v490.v115.v119 / 2)
v488 = v422(v488, v490.v112.v119 + v490.v115.v119 / 2)
end
end
v465 = v422(v488 - v482, 0)
end
local function v492()
if not v456.v406 then
return v454.v493
end
local v481 = v453.v493 * 0.5
if v465 <= 0 or v465 <= v481 then
return 180
end
return v423(180 + v425(v429(1 - v481 / v465)) + 15, 180, 270)
end
local function v494()
for v481, v482 in v477 do
v482:v484()
end
v485.v486(v477)
if v473 then
v473:v142()
end
v473, v474, v475 = nil, nil, nil
v485.v486(v476)
v485.v486(v478)
v485.v486(v479)
end
local function v495()
v494()
if v472 then
v472:v484()
v472 = nil
end
if v470 then
v470:v496(0)
v470:v142()
v470 = nil
end
if v469 then
v469:v142()
v469 = nil
end
v471 = nil
end
local function v497(v481)
v463 = v481.v498
v464 = true
v481.v498 = false
v481:v499(v79.v500.v501, false)
v467[#v467 + 1] = v481:v502(v4("return '\\v19\\v10\\v33\\v34\\v9\\v13'")()):v160(function()
if v481.v503 <= 0 then
v481.v503 = v481.v504
end
end)
end
local function v505(v481)
local v482 = v481:v141(v4("return '\\v383\\v6\\v14\\v15\\v34\\v10\\v55\\v23\\v105'")())
if v482 then
v482:v142()
end
v467[#v467 + 1] = v481.v506:v160(function(v488)
if v488.v146 == v4("return '\\v383\\v6\\v14\\v15\\v34\\v10\\v55\\v23\\v105'")() then
v321.v507(v488.v142, v488)
end
end)
end
local function v508(v481, v482)
local v488 = v95.v96(v4("return '\\v509\\v6\\v104\\v10\\v34'")())
v481.v102 = v488
local v489, v490 = v28(v482)
v481.v102 = v175
v488:v142()
if not v489 then
v1827(v4("return '\\v23\\v7\\v22\\v23\\v8\\v23\\v15\\v34\\v10\\v12\\v8\\v53\\v33\\v20\\v12\\v289\\v33\\v23\\v34\\v10\\v104\\v510'")(), v490)
end
return v489
end
local function v511(v481, v482, v488)
if not v482 then
return
end
for v489, v490 in v481:v491() do
if v490:v318(v4("return '\\v509\\v6\\v9\\v6\\v11\\v512\\v383'")()) or v490:v318(v4("return '\\v513\\v10\\v34\\v104'")()) then
if v490.v514 == v482 then
v490.v514 = v488
end
if v490.v515 == v482 then
v490.v515 = v488
end
elseif v490:v318(v4("return '\\v123\\v6\\v7\\v8\\v9\\v11\\v33\\v23\\v7\\v9'")()) then
local v516 = v490.v517
local v518 = v490.v519
local v520 = if v516 and v516.v102 == v482 then v488:v141(v516.v146) else nil
local v521 = if v518 and v518.v102 == v482 then v488:v141(v518.v146) else nil
if v520 and v520:v318(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")()) then
v490.v517 = v520
end
if v521 and v521:v318(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")()) then
v490.v519 = v521
end
end
end
end
local function v522(v481, v482)
local v488 = (v481:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")()))
if not v488 then
return false
end
v462 = v482.v523
v461 = v488
local v489 = v488.v524
local v490 = v508(v481, function()
local v490 = v488:v525()
for v516, v518 in v490:v491() do
if v518:v318(v4("return '\\v513\\v10\\v34\\v104\\v123\\v6\\v7\\v8\\v9\\v11\\v33\\v23\\v7\\v9'")()) or v518:v318(v4("return '\\v526\\v6\\v23\\v7\\v9\\v50\\v7\\v8\\v9\\v33\\v7\\v24\\v10'")()) then
v518:v142()
end
end
v490.v102 = v481
v488.v102 = v175.v176
v490.v527 = v488.v527
v481.v528 = v490
v511(v481, v488, v490)
v460 = v490
end)
if v460 then
v460.v524 = v489
end
return v490 and v460 ~= nil and v488.v102 ~= nil
end
local function v529()
local v481 = v436.v530
local v482, v488 = v461, v460
v461, v460 = nil, nil
if not v481 then
if v488 then
v488:v142()
end
return
end
if not v482 or not v482.v102 then
if v488 then
v488:v142()
v373(v4("return '\\v97\\v6\\v8\\v9\\v12\\v9\\v13\\v10\\v12\\v11\\v10\\v33\\v34\\v12\\v11\\v6\\v6\\v9\\v531\\v12\\v11\\v10\\v8\\v20\\v33\\v53\\v7\\v12\\v9\\v6\\v12\\v289\\v23\\v194'")(), v4("return '\\v513\\v33\\v11\\v7\\v23\\v7\\v105'")())
end
if v481.v102 ~= v175 then
v481.v102 = v175
end
return
end
local v489 = if v488 and v488.v102 then v488.v527 else v482.v527
local v490 = if v488 and v488.v102 then v488.v524 else v532.v533
v508(v481, function()
v482.v102 = v481
v481.v528 = v482
v511(v481, v488, v482)
v482.v527 = v489
v482.v534 = true
end)
v482.v524 = v490
if v488 then
v488:v142()
end
local v516 = v481:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v516 then
if v462 then
v516.v523 = v462
end
if v463 ~= nil then
v516.v498 = v463
end
if v464 then
v516:v499(v79.v500.v501, true)
end
end
v463, v464 = nil, false
end
local function v535(v481)
if v481.v536 > 0 then
v481.v537 = v451
end
v481:v208(0, 1, 0)
v321.v330(function()
local v482 = v538.v539()
while v481.v536 <= 0 and v538.v539() - v482 < 5 do
v321.v331()
end
if v481 == v470 then
v481.v537 = v451
v481:v540(0)
end
end)
end
local function v541(v481)
local v482 = v481:v338(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v6\\v11'")())
if not v482 then
return
end
if v471 ~= v482 then
v495()
local v488 = v95.v96(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v23\\v6\\v7'")())
v488.v542 = v437
local v489 = v482:v543(v488)
v489.v544 = v79.v545.v546
v489.v547 = true
v469, v470, v471 = v488, v489, v482
v472 = v489.v548:v160(function()
if v489 == v470 then
v535(v489)
end
end)
end
local v488 = v470
if not v488.v549 then
v535(v488)
end
end
local function v550(v481)
local v482, v488 = v461, v481.v528
if not v482 or not v488 then
return
end
v482.v527 = (v488.v527 - v532.v96(0, v453.v493 * 0.5, 0)) * v527.v551(v427(v492()), 0, 0)
v482.v524 = v488.v524
v482.v534 = false
end
local function v552(v481, v482)
local v488 = v95.v96(v4("return '\\v509\\v6\\v104\\v10\\v34'")())
local v489 = {}
local function v553(v490)
local v516 = v489[v490.v146]
if v516 then
return v516
end
local v518 = v95.v96(v4("return '\\v46\\v33\\v11\\v9'")())
v518.v146 = v490.v146
v518.v115 = v490.v115
v518.v527 = v490.v527
v518.v554 = 1
v518.v534 = false
v518.v555 = false
v518.v556 = false
v518.v557 = true
v518.v558 = v490.v146 == v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")()
v518.v102 = v488
v489[v490.v146] = v518
return v518
end
local function v559(v490)
local v516 = v553(v490.v102)
local v518 = v516:v141(v490.v146)
if v518 and v518:v318(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")()) then
return v518
end
local v520 = v95.v96(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")())
v520.v146 = v490.v146
v520.v527 = v490.v527
v520.v102 = v516
return v520
end
for v490, v516 in v481:v491() do
local v518
if
v516:v318(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v23\\v6\\v7\\v123\\v6\\v7\\v8\\v9\\v11\\v33\\v23\\v7\\v9'")())
and v516.v560
and v516.v517
and v516.v519
and v516.v519.v102
and v516.v519.v102.v102 == v481
then
v518 = v95.v96(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v23\\v6\\v7\\v123\\v6\\v7\\v8\\v9\\v11\\v33\\v23\\v7\\v9'")())
v518.v517 = v559(v516.v517)
v518.v519 = v559(v516.v519)
v518.v560 = true
v518.v102 = v518.v519.v102
elseif v516:v318(v4("return '\\v509\\v6\\v9\\v6\\v11\\v512\\v383'")()) and v516.v514 and v516.v515 and v516.v515.v102 == v481 then
v518 = v95.v96(v4("return '\\v509\\v6\\v9\\v6\\v11\\v512\\v383'")())
v518.v514 = v553(v516.v514)
v518.v515 = v553(v516.v515)
v518.v561, v518.v562 = v516.v561, v516.v562
v518.v102 = v518.v515
end
if v518 then
v518.v146 = v516.v146
v476[#v476 + 1] = { v516, v518 }
end
end
local v490 = v95.v96(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v23\\v6\\v7\\v123\\v6\\v7\\v9\\v11\\v6\\v34\\v34\\v10\\v11'")())
v490.v102 = v488
local v516 = v95.v96(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v6\\v11'")())
v516.v102 = v490
v488.v528 = v489.v563
local v518 = v95.v96(v4("return '\\v513\\v6\\v11\\v34\\v104\\v509\\v6\\v104\\v10\\v34'")())
v488.v102 = v518
v518.v102 = v417.v367()
v473, v474 = v518, v516
v475 = v482:v338(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v6\\v11'")())
end
local function v564()
local v481, v482 = v474, v475
if not v481 or not v482 then
return
end
v480 += 1
for v488, v489 in v482:v565() do
local v490 = v489.v566
if v489 == v470 or not v490 or v490.v542 == v4("return ''")() then
v567
end
local v516 = v478[v489]
if not v516 then
local v518 = v95.v96(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v23\\v6\\v7'")())
v518.v542 = v490.v542
local v520 = v481:v543(v518)
v518:v142()
v520.v544 = v489.v544
v520.v547 = v489.v547
v520:v208(0, v489.v568, v489.v569)
v478[v489] = v520
v516 = v520
end
local v518 = v516
v479[v489] = v480
v518:v570(v489.v568, 0)
v518:v540(v489.v569)
v518.v537 = v489.v537
end
for v488, v489 in v478 do
if v479[v488] ~= v480 then
v489:v496(0)
v489:v142()
v478[v488] = nil
v479[v488] = nil
end
end
end
local function v571()
for v481, v482 in v476 do
v482[1].v572 = v482[2].v572
end
end
local function v573(v481, v482)
v373(v4("return '\\v97\\v33\\v105\\v15\\v33\\v24\\v128\\v12\\v104\\v10\\v9\\v10\\v24\\v9\\v10\\v104\\v531\\v12\\v289\\v6\\v34\\v34\\v6\\v53\\v23\\v7\\v105\\v12\\v23\\v9'")(), v4("return '\\v513\\v33\\v11\\v7\\v23\\v7\\v105'")())
v482.v527 = v482.v527.v381 + v481.v112 + v532.v96(0, v453.v493 * 0.5, 0)
v482.v524 = v532.v533
v481.v524 = v532.v533
end
local function v574()
local v481 = false
v467[#v467 + 1] = v434.v159:v160(function(v482, v488)
if not v488 and v482.v575 == v79.v575.v576 then
v481 = true
end
end)
v467[#v467 + 1] = v434.v165:v160(function(v482)
if v482.v575 == v79.v575.v576 then
v481 = false
end
end)
v467[#v467 + 1] = v433.v577:v160(function()
if not v481 then
return
end
local v482 = v436.v530
local v488 = v482 and v482:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
local v489 = v482 and v482.v528
if v488 and v489 and v488.v503 > 0 then
local v490 = v489.v524
local v578 = v181.v184(v291(v488.v579) or 0, 70)
v489.v524 = v532.v96(v490.v116, v578, v490.v580)
end
end)
local v482 = 5
local v488 = v538.v539()
v466 = nil
v467[#v467 + 1] = v433.v581:v160(function()
local v489 = v436.v530
local v490 = v489 and v489:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
local v516 = v461
local v518 = v489 and v489.v528
if not v490 or v490.v503 <= 0 or not v516 or not v518 then
return
end
local v520 = v538.v539()
local v521 = v520 - v488
v488 = v520
if v482 > 0 then
v482 -= 1
v466 = nil
elseif v419.v582 or v521 > 0.15 or v520 - v459 < 1 then
v466 = nil
elseif v466 and v457.v406 then
local v583 = 3 + v516.v524.v584 * v521 + 98.1 * v521 * v521
if (v516.v112 - v466).v584 > v583 then
v573(v516, v518)
v482 = 5
end
end
if v460 then
v460.v534 = false
end
local v583 = v492()
if v456.v406 then
local v585 = v424(0.5 + v583)
if v454.v493 ~= v585 then
v454:v397(v585)
end
end
v516.v527 = (v518.v527 - v532.v96(0, v453.v493 * 0.5, 0)) * v527.v551(v427(v583), 0, 0)
v516.v524 = v518.v524
v516.v534 = false
v466 = v516.v112
end)
end
function v468()
if v35.v586 then return end
if v458 then
return
end
local v481 = v436.v530
local v482 = v481 and v481:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v481 or not v482 or v482.v503 <= 0 then
return
end
v458 = true
v483()
v497(v482)
v505(v481)
v487(v481)
if not v522(v481, v482) then
v458 = false
v483()
v529()
return
end
v550(v481)
v541(v482)
v574()
v321.v331(0.05)
if not v458 then
return
end
if not v473 or v475 ~= v482:v338(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v6\\v11'")()) then
v494()
v552(v481, v482)
v477[#v477 + 1] = v433.v587:v160(v564)
v477[#v477 + 1] = v433.v581:v160(v571)
end
end
local function v588()
v495()
local v481 = v458 or v461 ~= nil or v460 ~= nil
v458 = false
v483()
if not v481 then
return
end
v529()
local v482 = v436.v530
if v482 and v482.v102 ~= v175 then
v482.v102 = v175
end
for v488, v489 in v175.v176:v317() do
if not (v489:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) and v489.v146 == v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")()) then
v567
end
if v482 and not v482:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")()) then
v489.v102 = v482
v482.v528 = v489
v489.v534 = true
else
v489:v142()
end
end
local v488 = v482 and v482:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v488 then
v488:v589(v79.v500.v590)
end
end
v452 = v418.v403.v404:v405({
v146 = v4("return '\\v50\\v7\\v22\\v23\\v8\\v23\\v15\\v34\\v10'")(),
v591 = true,
v592 = v4("return '\\v19\\v23\\v104\\v10\\v8\\v12\\v47\\v6\\v14\\v12\\v289\\v11\\v6\\v5\\v12\\v6\\v593\\v594\\v595\\v9\\v13\\v10\\v11\\v12\\v20\\v34\\v33\\v47\\v10\\v11\\v8'")(),
v412 = function(v481)
if v481 then
v468()
else
v588()
end
end,
})
v453 = v452:v414({ v146 = v4("return '\\v383\\v10\\v20\\v9\\v13'")(), v398 = 0.5, v399 = 10, v394 = 5, v596 = 0.1 })
v454 = v452:v414({ v146 = v4("return '\\v55\\v6\\v9\\v33\\v9\\v23\\v6\\v7'")(), v398 = 180, v399 = 360, v394 = 180 })
v455 = v452:v415({ v146 = v4("return '\\v382\\v14\\v9\\v6\\v12\\v6\\v7\\v12\\v8\\v9\\v10\\v33\\v34'")(), v592 = v4("return '\\v52\\v14\\v11\\v7\\v8\\v12\\v6\\v7\\v12\\v53\\v13\\v23\\v34\\v10\\v12\\v8\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")() })
v456 = v452:v415({ v146 = v4("return '\\v382\\v14\\v9\\v6\\v12\\v11\\v6\\v9\\v33\\v9\\v10'")(), v592 = v4("return '\\v46\\v23\\v24\\v128\\v8\\v12\\v9\\v13\\v10\\v12\\v15\\v10\\v8\\v9\\v12\\v9\\v23\\v34\\v9'")() })
v457 = v452:v415({
v592 = v4("return '\\v509\\v6\\v22\\v10\\v8\\v12\\v47\\v6\\v14\\v12\\v9\\v6\\v12\\v53\\v13\\v10\\v11\\v10\\v12\\v33\\v12\\v34\\v33\\v105\\v15\\v33\\v24\\v128\\v12\\v20\\v14\\v9\\v12\\v47\\v6\\v14\\v12\\v33\\v7\\v104\\v12\\v8\\v9\\v33\\v47\\v8\\v12\\v13\\v23\\v104\\v104\\v10\\v7'")(),
v394 = true,
v146 = v4("return '\\v55\\v10\\v24\\v6\\v22\\v10\\v11\\v12\\v34\\v33\\v105\\v15\\v33\\v24\\v128'")(),
})
v417.v160(v436.v597, function()
v483()
v495()
for v481, v482 in v175.v176:v317() do
if v482:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) and v482.v146 == v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")() then
v482:v142()
end
end
if v461 then
v461:v142()
end
if v460 then
v460:v142()
end
v461, v460, v458 = nil, nil, false
if v452.v406 then
v452:v401(false)
end
end)
v417.v160(v436.v598, function(v481)
if not (v458 or v461 or v460) then
return
end
v495()
v483()
if v461 then
v461.v102 = v481
end
if v460 then
v460:v142()
end
v461, v460, v458 = nil, nil, false
end)
v417.v160(v436:v599(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()), function()
v459 = v538.v539()
if not v436:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) then
if v452.v406 then
v452:v401(false)
end
return
end
if not v455.v406 or v452.v406 then
return
end
v321.v331(v181.v187(v291(v339.v352) or 0.1, 0, 3))
local v601 = v538.v539() + 20
while (v35.v586 or v35.v602)
and v436:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) and v538.v539() < v601 do
v321.v331(0.1)
end
if v455.v406 and v436:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) and not v452.v406 then
v452:v401(true)
end
end)
v417.v368(v495)
v452.v603 = function()
return v461
end
v452.v604 = function()
return v460
end
v452.v413 = function()
return v458
end
v452.v605 = function()
if v458 then
v494()
local v606 = v436.v530
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v606 and v607 then
v552(v606, v607)
v477[#v477 + 1] = v433.v587:v160(v564)
v477[#v477 + 1] = v433.v581:v160(v571)
end
end
end
return v452
end
local v608 = v416()
local v609, v610 = 0, 0
local v611, v612 = false, nil
local function v613()
if v609 == 0 and not v35.v602 then
v612 = v138.v530
v611 = v608.v406 == true
end
v609 = v609 + 1
v610 = v610 + 1
v35.v602 = true
v35.v586 = true
if v608.v406 or v608.v413() then v608:v401(false) end
local v614 = false
return function()
if v614 then return end
v614 = true
v609 = v181.v184(0, v609 - 1)
if v609 > 0 then return end
local v615 = v610
v35.v616 = v538.v539() + 0.5
v321.v322(0.5, function()
if v609 > 0 or v610 ~= v615 then return end
v35.v602 = false
v35.v586 = false
local v617 = v611
or (v339.v345 == true and v138:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) == true)
v611 = false
if v617 and not v608.v406 and v138.v530 == v612
and not v35.v618 then
v608:v401(true)
end
end)
end
end
v35.v619 = v613
v35.v620 = v613
function v35.v400()
v339.v343 = v181.v187(v291(v339.v343) or 5, 0.5, 10)
v339.v344 = v181.v187(v291(v339.v344) or 180, 180, 360)
v35.v621 = v339.v343
v35.v621 = v339.v343
v35.v343 = v339.v343
v35.v622 = v339.v344
v35.v622 = v339.v344
v35.v344 = v339.v344
v35.v623 = v339.v345 == true
v35.v623 = v35.v623
v35.v345 = v35.v623
end
v35.v400()
v35.v624 = function()
v608:v401(true)
return v608.v406
end
v35.v625 = function()
v608:v401(false)
end
v35.v626 = function(v254)
v608:v401(v254 == true)
return v608.v406 == (v254 == true)
end
v35.v627 = function()
if v32(v35.v628) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
v28(v35.v628)
end
v608:v401(false)
end
v35.v629 = function()
v608:v401(not v608.v406)
end
v35.v630 = v35.v629
v35.v631 = v35.v625
v35.v632 = v608.v603
v35.v633 = v608.v604
v35.v634 = function(v635)
if v635 and v635 ~= v138.v530 then
return nil
end
return v608.v603()
end
v35.v636 = function(v328)
v35.v390 = v328
if v32(v328) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
v328(v608.v406)
end
end
v35.v637 = function()
return v608.v406
end
v35.v638 = function()
v35.v400()
end
if v339.v345 and v138:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) then
v321.v507(function()
v608:v401(true)
end)
end
local function v639(v640, v641, v642, v643)
local v644
while v138.v530 == v640 and v641.v503 > 0
and v608.v408 == v642 do
if v35.v586 or v35.v602
or v35.v618 or v35.v645
or (v35.v646 and v35.v646())
or (v643 and v138:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) ~= true) then
return false
end
local v647 = v640:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
local v235 = v641:v648()
local v649 = v235 == v79.v500.v650
or v235 == v79.v500.v651
local v652 = v647 and not v647.v558 and not v641.v653
and not v641.v654 and v649
and v641.v655 ~= v79.v656.v657
and v647.v527.v658.v119 > 0.9
and v181.v264(v647.v524.v119) < 3
and (v291(v138:v600(v4("return '\\v55\\v33\\v105\\v104\\v6\\v34\\v34\\v341\\v7\\v104\\v52\\v23\\v5\\v10'")())) or 0) <= v175:v659()
if v652 then
v644 = v644 or v538.v539()
if v538.v539() - v644 >= 0.2 then return true end
else
v644 = nil
end
v334.v577:v325()
end
return false
end
local v660, v661
local function v662(v663)
if v661 then return end
if v339.v348 == true then
v660 = nil
return
end
if (v608.v409 or 0) > 0 then
v660 = nil
return
end
if not v608.v406 then
v660 = nil
return
end
if not v608.v413() then
v660 = nil
return
end
if not v660 then
v660 = v663 + 0.8
return
end
if v663 < v660 then return end
if v35.v586 or v35.v602
or v35.v618 or v35.v645
or (v35.v646 and v35.v646()) then return end
local v640 = v138.v530
local v641 = v640 and v640:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v641 or v641.v503 <= 0 or v641.v653
or (v291(v138:v600(v4("return '\\v55\\v33\\v105\\v104\\v6\\v34\\v34\\v341\\v7\\v104\\v52\\v23\\v5\\v10'")())) or 0) > v175:v659() then return end
v661 = true
v660 = v663 + 0.8
local v410, v411 = v28(function()
local v643 = v138:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) == true
v608:v401(false)
local v642 = v608.v408
v35.v389 = v4("return '\\v53\\v33\\v23\\v9\\v23\\v7\\v105\\v664\\v8\\v9\\v33\\v7\\v104\\v23\\v7\\v105'")()
if v639(v640, v641, v642, v643) then
v608:v401(true)
end
if not v608.v406 and v608.v408 == v642 then
v35.v389 = v4("return '\\v8\\v9\\v6\\v20\\v20\\v10\\v104'")()
end
end)
v660 = v608.v406 and (v538.v539() + 0.8) or nil
v661 = false
if not v410 then v1827(v4("return '\\v375\\v341\\v34\\v47\\v8\\v23\\v14\\v5\\v12\\v50\\v7\\v22\\v23\\v8\\v12\\v11\\v10\\v8\\v9\\v33\\v11\\v9\\v376\\v12'")() .. v198(v411)) end
end
v361.v160(v334.v577, function()
v35.v665 = v538.v539()
if v35.v618 or v35.v645 then
v608:v401(false)
v660 = nil
return
end
v662(v538.v539())
end)
end
v35.v666 = function()
if v35.v629 then
return v35.v629()
end
end
v35.v667 = v35.v666
if v32(v35.v626) ~= v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
v35.v626 = function(v284)
if v284 then
if v35.v624 then v35.v624() end
else
if v35.v625 then v35.v625() end
end
end
end
local v44 = v35.v43
if v44 then
local v180, v185 = 290, 300
local v668 = v175.v176
local v669 = v668 and v668.v178.v116 or 1280
local v670 = v35.v671 or v181.v184(16, v181.v290(v669 - v180 - 24))
local v672 = v35.v673 or 110
local v674
local v261, v213 = v44.v168({
v134 = v4("return '\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v12\\v50\\v676\\v380\\v50\\v21'")(),
v199 = v4("return '\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v12\\v50\\v676\\v380\\v50\\v21'")(),
v183 = v180,
v186 = v185,
v188 = v670,
v189 = v672,
v196 = true,
v90 = v44.v133(v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v50\\v7\\v22\\v23\\v8\\v341\\v34\\v47\\v8\\v23\\v14\\v5'")(), 999998),
v155 = function(v170)
v35.v671 = v181.v290(v170.v112.v116.v118)
v35.v673 = v181.v290(v170.v112.v119.v118)
v353()
end,
})
local v677 = v44.v89(v213, 6, 4, 8)
v677(v44.v38({ v90 = v213, v222 = v4("return '\\v341\\v97\\v678\\v21\\v50\\v49\\v509\\v12\\v50\\v676\\v380\\v50\\v21'")() }))
local v679, v680 = v44.v223({
v90 = v213,
v222 = v4("return '\\v509\\v382\\v676\\v49\\v382\\v97\\v12\\v50\\v676\\v380\\v50\\v21'")(),
v237 = (v35.v637 and v35.v637()) or false,
v238 = function()
if v35.v629 then v35.v629() end
if v674 then v674() end
end,
})
v677(v679)
local v681, v682 = v44.v223({
v90 = v213,
v222 = v4("return '\\v382\\v49\\v52\\v675\\v12\\v50\\v676\\v380\\v50\\v21'")(),
v237 = v339.v345 == true,
v238 = function()
v339.v345 = not v339.v345
v35.v345 = v339.v345
if v35.v400 then v35.v400() end
v353()
if v674 then v674() end
end,
})
v677(v681)
local v683, v684 = v44.v223({
v90 = v213,
v222 = v4("return '\\v382\\v49\\v52\\v675\\v12\\v55\\v341\\v123\\v675\\v380\\v341\\v55'")(),
v237 = v339.v346 ~= false,
v238 = function()
v339.v346 = not (v339.v346 ~= false)
v35.v347 = v339.v346
if v35.v400 then v35.v400() end
v353()
if v674 then v674() end
end,
})
v677(v683)
v677(v44.v38({ v90 = v213, v222 = v4("return '\\v383\\v341\\v46\\v52\\v19\\v12\\v685\\v12\\v382\\v676\\v137\\v97\\v341'")() }))
local v686, v687 = v44.v279({
v90 = v213,
v256 = v4("return '\\v55\\v675\\v52\\v382\\v52\\v50\\v675\\v676'")(),
v182 = 180,
v184 = 360,
v280 = 5,
v37 = function() return v339.v344 end,
v297 = function(v284)
v339.v344 = v284
v35.v344 = v284
end,
v298 = function(v261, v294)
if v294 then
if v35.v400 then v35.v400() end
v353()
end
end,
})
v677(v686)
local v688, v689 = v44.v279({
v90 = v213,
v256 = v4("return '\\v383\\v341\\v46\\v52\\v19'")(),
v182 = 0.5,
v184 = 10,
v280 = 0.5,
v37 = function() return v339.v343 end,
v297 = function(v284)
v339.v343 = v284
v35.v343 = v284
end,
v298 = function(v261, v294)
if v294 then
if v35.v400 then v35.v400() end
v353()
end
end,
})
v677(v688)
v674 = function()
local v237 = (v35.v637 and v35.v637()) or v35.v388
if v680 then v680(not not v237) end
if v682 then v682(v339.v345 == true) end
if v684 then v684(v339.v346 ~= false) end
if v687 then v687() end
if v689 then v689() end
end
if v35.v636 then
v35.v636(function()
if v674 then v674() end
end)
end
v674()
end
v35.v690 = v35.v690 or { v386 = false, v691 = 0 }
local v690 = v35.v690
local function v692(v237)
v237 = v237 == true
if v690.v386 == v237 then return end
v690.v386 = v237
v690.v691 = v690.v691 + 1
local v693 = v690.v691
if not v237 then
local v122 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")()).v138.v530
local v607 = v122 and v122:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v607 then v28(function() v607.v694 = 16 end) end
return
end
v321.v330(function()
local v335 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")()).v138
while v690.v386 and v693 == v690.v691 do
if v35.v695 then
v321.v331(0.1)
else
local v122 = v335.v530
local v607 = v122 and v122:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v607 or not v607.v102 or v607.v503 <= 0 then
v321.v331(0.15)
else
local v696 = v181.v187(v291(v35.v697) or 28, 15, 28)
local v698 = v699()
while v690.v386 and v693 == v690.v691 and v607.v102 and v607.v503 > 0 and (v699() - v698) < 1 do
v696 = v181.v187(v291(v35.v697) or 28, 15, 28)
if v607.v694 ~= v696 then
v28(function() v607.v694 = v696 end)
end
v321.v331()
end
if not (v690.v386 and v693 == v690.v691) then break end
v698 = v699()
while v690.v386 and v693 == v690.v691 and v607.v102 and v607.v503 > 0 and (v699() - v698) < 0.25 do
if v607.v694 ~= 23 then
v28(function() v607.v694 = 23 end)
end
v321.v331()
end
end
end
end
if v693 == v690.v691 then
local v122 = v335.v530
local v607 = v122 and v122:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v607 then v28(function() v607.v694 = 16 end) end
end
end)
end
v35.v692 = v692
local function v700(v284)
v284 = v181.v187(v181.v290((v291(v284) or 24) + 0.5), 15, 28)
v35.v697 = v284
return v284
end
v35.v700 = v700
v700(v35.v697)
local function v701()
local v702 = v175:v141(v335.v146)
if not v702 then return end
local v703 = v702:v141(v4("return '\\v383\\v6\\v14\\v15\\v34\\v10\\v55\\v23\\v105'")())
if v703 then
local v704 = v703:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")()) or v703:v705(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")())
if v704 and v706 then v707(v704.v112) end
v703:v142()
end
local v708 = v702:v141(v4("return '\\v123\\v6\\v7\\v8\\v9\\v11\\v33\\v23\\v7\\v9\\v8'")())
if v708 then v708:v142() end
v709[#v709 + 1] = v702.v506:v160(function(v710)
if v710.v146 == v4("return '\\v383\\v6\\v14\\v15\\v34\\v10\\v55\\v23\\v105'")() then
v321.v507(function()
if not v710 or not v710.v102 then return end
local v704 = v710:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")()) or v710:v705(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")())
if v704 and v706 then v707(v704.v112) end
v710:v142()
end)
elseif v710.v146 == v4("return '\\v123\\v6\\v7\\v8\\v9\\v11\\v33\\v23\\v7\\v9\\v8'")() then
v710:v142()
end
end)
end
if not v35.v711 then
local v712 = false
local v713 = {
{v4("return '\\v55\\v6\\v6\\v9'")(),v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")(),v4("return '\\v97\\v6\\v53\\v10\\v11\\v52\\v6\\v11\\v8\\v6'")()},{v4("return '\\v513\\v33\\v23\\v8\\v9'")(),v4("return '\\v97\\v6\\v53\\v10\\v11\\v52\\v6\\v11\\v8\\v6'")(),v4("return '\\v49\\v20\\v20\\v10\\v11\\v52\\v6\\v11\\v8\\v6'")()},
{v4("return '\\v676\\v10\\v24\\v128'")(),v4("return '\\v49\\v20\\v20\\v10\\v11\\v52\\v6\\v11\\v8\\v6'")(),v4("return '\\v19\\v10\\v33\\v104'")()},
{v4("return '\\v97\\v10\\v289\\v9\\v21\\v13\\v6\\v14\\v34\\v104\\v10\\v11'")(),v4("return '\\v49\\v20\\v20\\v10\\v11\\v52\\v6\\v11\\v8\\v6'")(),v4("return '\\v97\\v10\\v289\\v9\\v49\\v20\\v20\\v10\\v11\\v382\\v11\\v5'")()},{v4("return '\\v97\\v10\\v289\\v9\\v341\\v34\\v15\\v6\\v53'")(),v4("return '\\v97\\v10\\v289\\v9\\v49\\v20\\v20\\v10\\v11\\v382\\v11\\v5'")(),v4("return '\\v97\\v10\\v289\\v9\\v97\\v6\\v53\\v10\\v11\\v382\\v11\\v5'")()},
{v4("return '\\v97\\v10\\v289\\v9\\v513\\v11\\v23\\v8\\v9'")(),v4("return '\\v97\\v10\\v289\\v9\\v97\\v6\\v53\\v10\\v11\\v382\\v11\\v5'")(),v4("return '\\v97\\v10\\v289\\v9\\v19\\v33\\v7\\v104'")()},
{v4("return '\\v55\\v23\\v105\\v13\\v9\\v21\\v13\\v6\\v14\\v34\\v104\\v10\\v11'")(),v4("return '\\v49\\v20\\v20\\v10\\v11\\v52\\v6\\v11\\v8\\v6'")(),v4("return '\\v55\\v23\\v105\\v13\\v9\\v49\\v20\\v20\\v10\\v11\\v382\\v11\\v5'")()},{v4("return '\\v55\\v23\\v105\\v13\\v9\\v341\\v34\\v15\\v6\\v53'")(),v4("return '\\v55\\v23\\v105\\v13\\v9\\v49\\v20\\v20\\v10\\v11\\v382\\v11\\v5'")(),v4("return '\\v55\\v23\\v105\\v13\\v9\\v97\\v6\\v53\\v10\\v11\\v382\\v11\\v5'")()},
{v4("return '\\v55\\v23\\v105\\v13\\v9\\v513\\v11\\v23\\v8\\v9'")(),v4("return '\\v55\\v23\\v105\\v13\\v9\\v97\\v6\\v53\\v10\\v11\\v382\\v11\\v5'")(),v4("return '\\v55\\v23\\v105\\v13\\v9\\v19\\v33\\v7\\v104'")()},
{v4("return '\\v97\\v10\\v289\\v9\\v19\\v23\\v20'")(),v4("return '\\v97\\v6\\v53\\v10\\v11\\v52\\v6\\v11\\v8\\v6'")(),v4("return '\\v97\\v10\\v289\\v9\\v49\\v20\\v20\\v10\\v11\\v97\\v10\\v105'")()},{v4("return '\\v97\\v10\\v289\\v9\\v714\\v7\\v10\\v10'")(),v4("return '\\v97\\v10\\v289\\v9\\v49\\v20\\v20\\v10\\v11\\v97\\v10\\v105'")(),v4("return '\\v97\\v10\\v289\\v9\\v97\\v6\\v53\\v10\\v11\\v97\\v10\\v105'")()},
{v4("return '\\v97\\v10\\v289\\v9\\v382\\v7\\v128\\v34\\v10'")(),v4("return '\\v97\\v10\\v289\\v9\\v97\\v6\\v53\\v10\\v11\\v97\\v10\\v105'")(),v4("return '\\v97\\v10\\v289\\v9\\v171\\v6\\v6\\v9'")()},
{v4("return '\\v55\\v23\\v105\\v13\\v9\\v19\\v23\\v20'")(),v4("return '\\v97\\v6\\v53\\v10\\v11\\v52\\v6\\v11\\v8\\v6'")(),v4("return '\\v55\\v23\\v105\\v13\\v9\\v49\\v20\\v20\\v10\\v11\\v97\\v10\\v105'")()},{v4("return '\\v55\\v23\\v105\\v13\\v9\\v714\\v7\\v10\\v10'")(),v4("return '\\v55\\v23\\v105\\v13\\v9\\v49\\v20\\v20\\v10\\v11\\v97\\v10\\v105'")(),v4("return '\\v55\\v23\\v105\\v13\\v9\\v97\\v6\\v53\\v10\\v11\\v97\\v10\\v105'")()},
{v4("return '\\v55\\v23\\v105\\v13\\v9\\v382\\v7\\v128\\v34\\v10'")(),v4("return '\\v55\\v23\\v105\\v13\\v9\\v97\\v6\\v53\\v10\\v11\\v97\\v10\\v105'")(),v4("return '\\v55\\v23\\v105\\v13\\v9\\v171\\v6\\v6\\v9'")()},
}
local function v715()
local v716 = v335.v530
if not v716 then return end
local v717 = v716:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v717 or v717.v718 ~= v79.v719.v720 or v717.v503 <= 0 then return end
for v261, v721 in v252(v713) do
local v722, v122 = v716:v141(v721[2]), v716:v141(v721[3])
if v722 and v122 then
local v723 = false
for v261, v39 in v252(v122:v317()) do
if v39:v318(v4("return '\\v509\\v6\\v9\\v6\\v11\\v512\\v383'")()) and v39.v146 == v721[1] then v723 = true break end
end
if not v723 then
local v521 = v722:v141(v721[1] .. v4("return '\\v55\\v23\\v105\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")())
local v724 = v122:v141(v721[1] .. v4("return '\\v55\\v23\\v105\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")())
if v521 and v724 then
for v261, v39 in v252(v122:v317()) do
if v39:v318(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v23\\v6\\v7\\v123\\v6\\v7\\v8\\v9\\v11\\v33\\v23\\v7\\v9'")()) and v39.v146 == v721[1] then
v28(function() v39.v406 = false end)
end
end
v28(function()
local v725 = v95.v96(v4("return '\\v509\\v6\\v9\\v6\\v11\\v512\\v383'")())
v725.v146, v725.v514, v725.v515, v725.v561, v725.v562 = v721[1], v722, v122, v521.v527, v724.v527
v725.v102 = v122
end)
end
end
end
end
end
v35.v711 = function()
if v712 then return false end
v712 = true
local v410 = v28(v715)
v712 = false
return v410
end
end
local function v726()
local v122 = v335.v530
local v607 = v122 and v122:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v607 or v607.v503 <= 0 then return false end
v727 = v607.v523
v728 = v122:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v728 or not v728.v102 then return false end
for v261, v188 in v729(v728:v317()) do
if v188:v318(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")()) and (v188.v146:v730(v4("return '\\v195\\v10\\v33\\v5'")()) or v188.v146:v730(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13'")())) then v188:v142() end
end
for v261, v188 in v729(v728:v317()) do
if v188:v318(v4("return '\\v195\\v10\\v33\\v5'")()) then v188:v142() end
end
local v731 = v95.v96(v4("return '\\v509\\v6\\v104\\v10\\v34'")()); v731.v102 = v17
v122.v102 = v731
v732 = v728:v525(); v732.v102 = v122
v728.v102 = v175.v176
v732.v527 = v728.v527; v122.v528 = v732
v122.v102 = v175
for v261, v284 in v729(v122:v491()) do
if v284:v318(v4("return '\\v513\\v10\\v34\\v104'")()) or v284:v318(v4("return '\\v509\\v6\\v9\\v6\\v11\\v512\\v383'")()) then
if v284.v514 == v728 then v284.v514 = v732 end
if v284.v515 == v728 then v284.v515 = v732 end
end
end
v731:v142()
v321.v507(function() if v35.v711 then v35.v711() end end)
return true
end
local function v733()
local v122 = v335.v530
local v607 = v122 and v122:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v728 or not v728:v734(v175) or not v607 or v607.v503 <= 0 then return end
local v731 = v95.v96(v4("return '\\v509\\v6\\v104\\v10\\v34'")()); v731.v102 = v17
v122.v102 = v731
v728.v102 = v122; v122.v528 = v728
v122.v102 = v175; v728.v534 = true
for v261, v284 in v729(v122:v491()) do
if v284:v318(v4("return '\\v513\\v10\\v34\\v104'")()) or v284:v318(v4("return '\\v509\\v6\\v9\\v6\\v11\\v512\\v383'")()) then
if v284.v514 == v732 then v284.v514 = v728 end
if v284.v515 == v732 then v284.v515 = v728 end
end
end
v731:v142()
if v732 then
local v722 = v732.v527
v732:v142(); v732 = nil
v728.v527 = v722
end
v728 = nil
if v727 then v607.v523 = v727 end
v321.v507(function() if v35.v711 then v35.v711() end end)
v735()
end
local function v736()
local v122 = v335.v530
local v607 = v122 and v122:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v607 or v607.v503 <= 0 then return end
local v320 = v95.v96(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v23\\v6\\v7'")())
v320.v542 = v4("return '\\v13\\v9\\v9\\v20\\v510\\v685\\v685\\v53\\v53\\v53\\v287\\v11\\v6\\v15\\v34\\v6\\v194\\v287\\v24\\v6\\v5\\v685\\v33\\v8\\v8\\v10\\v9\\v685\\v737\\v23\\v104\\v738\\v739\\v740\\v741\\v742\\v743\\v742\\v512\\v742\\v742\\v744\\v739'")()
local v745 = v607:v338(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v6\\v11'")()) or v95.v96(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v6\\v11'")(), v607)
local v746 = v745:v543(v320)
v746.v544 = v79.v545.v546
v746:v208(0, 1, 0); v320:v142()
v747[#v747 + 1] = v746
v746.v548:v160(function() if v748 then v736() end end)
v321.v507(function()
v746.v537 = 0.7
v321.v322(0.3, function() v28(function() v746:v540(v181.v432) end) end)
end)
end
local v749 = 0
local function v750()
v735()
if not v748 then return end
v748 = false; v35.v388 = false
for v261, v30 in v729(v747) do v28(function() v30:v496(0) end) end
v747 = {}
if v751 then v751:v484(); v751 = nil end
for v261, v188 in v252(v709) do v28(function() v188:v484() end) end
v709 = {}
v733(); v735()
local v607 = v335.v530 and v335.v530:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v607 then
v28(function()
local v745 = v607:v338(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v6\\v11'")())
if v745 then
for v261, v30 in v252(v745:v565()) do
if v30.v544 == v79.v545.v546
or v30.v544 == v79.v545.v752 then v30:v496(0) end
end
end
v607:v589(v79.v500.v590)
v321.v507(function()
if v607 and v607.v102 then v607:v589(v79.v500.v650) end
end)
end)
end
if v35.v690 and v35.v690.v386 and v35.v753 then v35.v692(false) end
v749 = v699()
if v674 then v674() end
end
local function v754()
if v748 then return end
local v122 = v335.v530
if not v122 or not v122:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")()) then return end
v748 = true; v35.v388 = true
v747 = {}; v701()
if not v726() then
v748 = false; v35.v388 = false
if v674 then v674() end
return
end
v321.v331(0.05); v736()
v321.v322(1, function()
if v35.v388 and v35.v753 and not (v35.v690 and v35.v690.v386) then
v35.v692(true)
end
end)
local v755, v756 = nil, 5
v751 = v334.v757:v160(function()
local v758 = v335.v530
local v607 = v758 and v758:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v607 or v607.v503 <= 0 or not v728 then return end
local v647 = v758.v528 or v758:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v647 then return end
if v756 > 0 then
v756 = v756 - 30; v755 = nil
elseif v755 and v706 then
local v260 = v728.v112
if (v260 - v755).v584 > 6
and not v35.v759 and v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) then
v755 = nil
v707(v260)
if v35.v347 and not v339.v348 and v35.v667 then
v35.v759 = true
v321.v330(function()
v28(v35.v667); v321.v331(0.6)
if v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) then v28(v35.v667) end
v35.v759 = false
end)
end
end
end
if v732 then v732.v534 = true end
if v728 and v728.v102 then
for v261, v188 in v729(v728:v317()) do
if v188:v318(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")()) or v188:v318(v4("return '\\v195\\v10\\v33\\v5'")()) then v188:v142() end
end
local v760 = (v291(v35.v343) or 8) * 0.5
v728.v527 = v647.v527 + v532.v96(0, v760, 0)
v728.v524 = v647.v524
v728.v534 = false
v755 = v728.v112
end
end)
if v674 then v674() end
end
v35.v666 = function()
if v35.v629 then return v35.v629() end
if (v699() - v749) < 0.3 then return end
if v748 then v750() else v754() end
end
v35.v667 = function()
if v35.v629 then return v35.v629() end
if v748 then v750() else v754() end
end
local function v761()
local v758 = v335.v530
local v186 = v758 and v758:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v186 then
v186.v762:v160(function()
v763(); v735(); v764 = 1
end)
end
end
v761()
v335.v597:v160(function(v765)
v321.v331(0.2)
v763(); v735(); v764 = 1
v28(function()
for v261, v188 in v729(v175.v176:v317()) do
if v188:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) and v188.v146 == v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")() then v188:v142() end
end
end)
if v728 then v28(function() v728:v142() end); v728 = nil end
if v732 then v28(function() v732:v142() end); v732 = nil end
v748 = false; v35.v388 = false
if v751 then v751:v484(); v751 = nil end
v761()
if v674 then v674() end
v321.v331(0.2)
local v668 = v175.v176
local v186 = v765 and v765:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v668 and v186 then v668.v766 = v186; v668.v767 = v79.v767.v768 end
end)
v321.v330(function()
local v769, v770 = false, false
v321.v331(1)
while v321.v331(0.15) do
if not v35.v345 then
v769 = false; v770 = false
else
local v771 = v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")())
if v771 and not v769 and not v35.v388 then
v321.v330(function()
v321.v331(0.5)
if v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) and not v35.v388 then
v28(v35.v667); v770 = true
end
end)
end
if not v771 and v770 and v35.v388 then
v321.v331(0.3)
if not v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) then
v28(v35.v667); v770 = false
end
end
v769 = v771
end
end
end)
local v772 = (v136 and v136()) or v17:v18(v4("return '\\v123\\v6\\v11\\v10\\v137\\v14\\v23'")()) or v773
v28(function()
local v140 = v772:v141(v4("return '\\v50\\v7\\v22\\v23\\v8\\v21\\v9\\v10\\v33\\v34\\v49\\v50'")())
if v140 then v140:v142() end
end)
local v145 = v95.v96(v4("return '\\v21\\v24\\v11\\v10\\v10\\v7\\v137\\v14\\v23'")())
v145.v146 = v4("return '\\v50\\v7\\v22\\v23\\v8\\v21\\v9\\v10\\v33\\v34\\v49\\v50'")(); v145.v147 = false; v145.v150 = 131
if v35.v629 then v145.v406 = false end
v28(function() v145.v102 = v772 end)
if not v145.v102 then v145.v102 = v773 end
local v170, v213 = v44.v168({
v134 = v4("return '\\v46\\v33\\v7\\v10\\v34'")(), v199 = v4("return '\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v12\\v50\\v676\\v380\\v50\\v21'")(), v183 = 206, v186 = 36 + 312 + 8,
v188 = v291(v35.v671) or 14, v189 = v291(v35.v673) or 400,
v90 = v145,
v155 = function(v774)
v35.v671 = v774.v295.v116
v35.v673 = v774.v295.v119
v775()
end,
})
local v776 = {}
local function v777(v189, v256, v37, v297)
local v240, v236
local function v778()
local v237 = v37()
v240.v197 = v256 .. (v237 and v4("return '\\v510\\v12\\v675\\v676'")() or v4("return '\\v510\\v12\\v675\\v171\\v171'")())
v236(v237)
end
v240, v236 = v44.v239({ v90 = v213, v189 = v189, v238 = function() v297(); v778(); v775() end })
v778(); v776[#v776 + 1] = v778
end
local function v779(v189, v256, v182, v184, v280, v37, v297)
local v261, v259 = v44.v279({ v90 = v213, v189 = v189, v256 = v256, v182 = v182, v184 = v184, v280 = v280,
v37 = v37, v297 = v297,
v298 = function(v284, v294) if v294 then v775() end end })
return v259
end
v777(0, v4("return '\\v50\\v676\\v380\\v50\\v21'")(), function() return (v35.v637 and v35.v637()) or v748 end,
function() if v35.v629 then v35.v629() else v35.v666() end end)
local v780 = v779(210, v4("return '\\v513\\v33\\v34\\v128\\v21\\v20\\v10\\v10\\v104'")(), 15, 29, 1,
function()
v35.v753 = not (v35.v690 and v35.v690.v386)
v35.v692(v35.v753)
end)
v777(60, v4("return '\\v382\\v49\\v52\\v675\\v12\\v50\\v676\\v380\\v50\\v21'")(), function() return v35.v345 end,
function() v35.v345 = not v35.v345 end)
v777(90, v4("return '\\v382\\v49\\v52\\v675\\v12\\v55\\v341\\v123\\v675\\v380\\v341\\v55'")(), function() return v35.v347 end,
function() v35.v347 = not v35.v347 end)
v674 = function() for v261, v781 in v252(v776) do v28(v781) end end
local v782, v783
local v687 = v779(122, v4("return '\\v55\\v6\\v9\\v33\\v9\\v23\\v6\\v7'")(), 0, 360, 5,
function() return v35.v344 end,
function(v284) v35.v344 = v284; if v35.v342 then v35.v342.v344 = v284 end; if v35.v400 then v28(v35.v400) end; if v782 then v782() end end)
v779(166, v4("return '\\v383\\v10\\v20\\v9\\v13'")(), 0, 100, 0.1, function() return v35.v343 end, function(v284) v35.v343 = v284; if v35.v342 then v35.v342.v343 = v284 end; if v35.v400 then v28(v35.v400) end end)
local v780 = v779(210, v4("return '\\v513\\v33\\v34\\v128\\v21\\v20\\v10\\v10\\v104'")(), 15, 29, 1,
function() return v35.v697 end,
function(v284) v35.v700(v284); if v783 then v783() end end)
do
local v784, v785
v782 = function()
local v320 = v291(v35.v344) or 180
if v784 then
local v237 = v181.v264(v320 - 180) < 0.5
v784.v190 = v237 and v44.v56.v67 or v44.v56.v65
v784.v201 = v237 and v58.v59(0, 0, 0) or v44.v56.v71
end
if v785 then
local v237 = v181.v264(v320 - 220) < 0.5
v785.v190 = v237 and v44.v56.v67 or v44.v56.v65
v785.v201 = v237 and v58.v59(0, 0, 0) or v44.v56.v71
end
end
local function v786(v188, v426, v256)
return v44.v243({ v90 = v213, v188 = v188, v189 = 256, v183 = 91, v186 = 24, v222 = v256, v244 = 11,
v238 = function()
v35.v344 = v426
if v687 then v687() end
v782(); v775()
end })
end
v784 = v786(8, 180, v4("return '\\v739\\v740\\v787\\v788\\v14\\v789\\v787\\v787\\v195\\v787\\v790'")())
v785 = v786(107, 220, v4("return '\\v288\\v288\\v787\\v788\\v14\\v789\\v787\\v787\\v195\\v787\\v790'")())
v782(); v776[#v776 + 1] = v782
end
do
local v791, v792
v783 = function()
local v183 = v291(v35.v697) or 20
if v791 then
local v237 = v181.v264(v183 - 20) < 0.5
v791.v190 = v237 and v44.v56.v67 or v44.v56.v65
v791.v201 = v237 and v58.v59(0, 0, 0) or v44.v56.v71
end
if v792 then
local v237 = v181.v264(v183 - 27) < 0.5
v792.v190 = v237 and v44.v56.v67 or v44.v56.v65
v792.v201 = v237 and v58.v59(0, 0, 0) or v44.v56.v71
end
end
local function v793(v188, v253, v256)
return v44.v243({ v90 = v213, v188 = v188, v189 = 286, v183 = 91, v186 = 24, v222 = v256, v244 = 11,
v238 = function()
v35.v700(v253)
if v780 then v780() end
v783(); v775()
end })
end
v791 = v793(8, 20, v4("return '\\v288\\v787'")())
v792 = v793(107, 27, v4("return '\\v288\\v743'")())
v783(); v776[#v776 + 1] = v783
end
if v35.v753 then
v321.v507(function() v35.v692(true) end)
else
v674()
end
end)
v333(function()
v321.v331(4)
local v794, v795 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v335 = v332.v138
if v32(v35.v796) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
v1827(v4("return '\\v375\\v797\\v55\\v382\\v678\\v376\\v12\\v14\\v7\\v12\\v33\\v14\\v9\\v11\\v10\\v12\\v797\\v302\\v55\\v33\\v47\\v12\\v10\\v8\\v9\\v12\\v104\\v10\\v798\\v33\\v12\\v33\\v24\\v9\\v23\\v289\\v12\\v302\\v799\\v12\\v24\\v10\\v34\\v14\\v23\\v302\\v24\\v23\\v12\\v7\\v10\\v12\\v8\\v12\\v33\\v20\\v20\\v34\\v23\\v800\\v14\\v10\\v12\\v20\\v33\\v8\\v12\\v801\\v33\\v7\\v9\\v23\\v302\\v24\\v14\\v5\\v14\\v34\\v802'")())
return
end
v35.v803 = true
if v35.v804 == nil then
local v805
v28(function()
if v35.v36 then v805 = v291(v35.v36.v37(v4("return '\\v24\\v33\\v11\\v20\\v10\\v9'")()).v806) end
end)
v35.v804 = v181.v187(v805 or 0.60, 0, 1)
end
local v807 = v363({}, { v808 = v4("return '\\v128'")() })
local v809 = {}
local v810 = 0
local function v811(v812, v813, v450)
if not v812 then return end
if v450 and v450 ~= v810 then return end
local function v814(v815)
local v816 = v35.v817
if v816 and v816.v818 and v816.v818(v815) then
local v819 = v816.v820 and v816.v820(v815)
if v819 and v816.v821 and v816.v821(v819) then
if v816.v822 then v816.v822(v815) end
if v816.v823 then v816.v823(v815) end
end
return
end
if v815:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) then
if v807[v815] == nil then
if v815.v554 == v813 then v807[v815] = 0
else v807[v815] = v815.v554 end
end
local v824 = v807[v815]
if v824 < 1 then
local v154 = v824 + (1 - v824) * v813
if v181.v264(v815.v554 - v154) > 0.01 then v815.v554 = v154 end
end
elseif v815:v318(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")()) or v815:v318(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")()) then
if v807[v815] == nil then
local v30, v240 = v815.v825, v815.v191
if v30 == v813 then v30 = 0 end
if v240 == v813 then v240 = 0 end
v807[v815] = { v222 = v30, v826 = v240 }
end
local v824 = v807[v815]
if v824.v222 < 1 then
local v827 = v824.v222 + (1 - v824.v222) * v813
if v181.v264(v815.v825 - v827) > 0.01 then v815.v825 = v827 end
end
if v824.v826 < 1 then
local v305 = v824.v826 + (1 - v824.v826) * v813
if v181.v264(v815.v191 - v305) > 0.01 then v815.v191 = v305 end
end
elseif v815:v318(v4("return '\\v171\\v11\\v33\\v5\\v10'")()) or v815:v318(v4("return '\\v21\\v24\\v11\\v6\\v34\\v34\\v23\\v7\\v105\\v171\\v11\\v33\\v5\\v10'")()) then
if v807[v815] == nil then
if v815.v191 == v813 then v807[v815] = 0
else v807[v815] = v815.v191 end
end
local v824 = v807[v815]
if v824 < 1 then
local v154 = v824 + (1 - v824) * v813
if v181.v264(v815.v191 - v154) > 0.01 then v815.v191 = v154 end
end
elseif v815:v318(v4("return '\\v50\\v5\\v33\\v105\\v10\\v97\\v33\\v15\\v10\\v34'")()) or v815:v318(v4("return '\\v50\\v5\\v33\\v105\\v10\\v195\\v14\\v9\\v9\\v6\\v7'")()) then
if v807[v815] == nil then
local v161, v240 = v815.v828, v815.v191
if v161 == v813 then v161 = 0 end
if v240 == v813 then v240 = 0 end
v807[v815] = { v829 = v161, v826 = v240 }
end
local v824 = v807[v815]
if v824.v829 < 1 then
local v830 = v824.v829 + (1 - v824.v829) * v813
if v181.v264(v815.v828 - v830) > 0.01 then v815.v828 = v830 end
end
if v824.v826 < 1 then
local v305 = v824.v826 + (1 - v824.v826) * v813
if v181.v264(v815.v191 - v305) > 0.01 then v815.v191 = v305 end
end
end
end
v814(v812)
local v831 = v812:v491()
for v161, v710 in v252(v831) do
v814(v710)
if v161 % 300 == 0 then
v321.v331()
if v450 and v450 ~= v810 then return end
end
end
end
local v832 = { v4("return '\\v195\\v33\\v8\\v10'")(), v4("return '\\v46\\v34\\v6\\v9\\v21\\v23\\v105\\v7'")(), v4("return '\\v171\\v11\\v23\\v10\\v7\\v104\\v46\\v33\\v7\\v10\\v34'")(), v4("return '\\v123\\v33\\v8\\v13'")(),
v4("return '\\v383\\v10\\v24\\v6\\v11\\v33\\v9\\v23\\v6\\v7\\v8'")(), v4("return '\\v21\\v128\\v23\\v7'")(), v4("return '\\v49\\v7\\v34\\v6\\v24\\v128'")(), v4("return '\\v46\\v14\\v11\\v24\\v13\\v33\\v8\\v10\\v8'")() }
local function v833(v647, v813, v450)
if not v647 then return end
if v450 ~= v810 then return end
v811(v647, v813, v450)
if v450 ~= v810 then return end
v809[#v809 + 1] = v647.v834:v160(function(v815)
if v450 ~= v810 then return end
v811(v815, v813, v450)
end)
end
local function v835(v819, v813, v450)
if not v819 then return end
if v450 ~= v810 then return end
for v261, v836 in v252(v832) do
if v450 ~= v810 then return end
v833(v819:v141(v836), v813, v450)
end
if v450 ~= v810 then return end
v809[#v809 + 1] = v819.v506:v160(function(v710)
if v450 ~= v810 then return end
for v261, v836 in v252(v832) do
if v710.v146 == v836 then v833(v710, v813, v450); break end
end
end)
local v837 = v819:v141(v4("return '\\v382\\v7\\v23\\v5\\v33\\v34\\v46\\v6\\v104\\v23\\v14\\v5\\v8'")())
if v837 then
local function v838(v839)
for v261, v710 in v252(v839:v317()) do
if v710.v146 == v4("return '\\v123\\v34\\v33\\v23\\v5'")() then
v833(v710, v813, v450)
elseif v710.v146 == v4("return '\\v195\\v33\\v8\\v10'")() then
v833(v710:v141(v4("return '\\v383\\v10\\v24\\v6\\v11\\v33\\v9\\v23\\v6\\v7\\v8'")()), v813, v450)
elseif v710:v318(v4("return '\\v509\\v6\\v104\\v10\\v34'")()) and v710.v146 ~= v4("return '\\v383\\v10\\v24\\v6\\v11\\v33\\v9\\v23\\v6\\v7\\v8'")() then
v833(v710, v813, v450)
end
end
end
for v261, v839 in v252(v837:v317()) do v838(v839) end
v809[#v809 + 1] = v837.v506:v160(function(v839)
if v450 ~= v810 then return end
v321.v331(0.1)
if v450 ~= v810 then return end
v838(v839)
end)
end
end
local function v840(v813, v450)
local v841 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
if not v841 then return end
for v261, v819 in v252(v841:v317()) do
if v450 ~= v810 then return end
v835(v819, v813, v450)
end
v809[#v809 + 1] = v841.v506:v160(function(v819)
if v450 ~= v810 then return end
v321.v331(0.2)
v835(v819, v813, v450)
end)
end
local function v796(v386)
v35.v803 = v386
for v261, v122 in v252(v809) do
if v842(v122) == v4("return '\\v55\\v195\\v797\\v21\\v24\\v11\\v23\\v20\\v9\\v123\\v6\\v7\\v7\\v10\\v24\\v9\\v23\\v6\\v7'")() then v122:v484() end
end
v809 = {}
v810 = v810 + 1
local v450 = v810
if v386 then
local v813 = v181.v187(v291(v35.v804) or 0.60, 0, 1)
v321.v330(function()
while v450 == v810 and not v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")()) do
v321.v331()
end
if v450 ~= v810 then return end
v28(v840, v813, v450)
end)
else
local v843 = v807
v807 = v363({}, { v808 = v4("return '\\v128'")() })
for v815, v824 in v729(v843) do
v28(function()
if v815:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) then
v815.v554 = v824
elseif v815:v318(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")()) or v815:v318(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")()) then
v815.v825 = v824.v222
v815.v191 = v824.v826
elseif v815:v318(v4("return '\\v171\\v11\\v33\\v5\\v10'")()) or v815:v318(v4("return '\\v21\\v24\\v11\\v6\\v34\\v34\\v23\\v7\\v105\\v171\\v11\\v33\\v5\\v10'")()) then
v815.v191 = v824
elseif v815:v318(v4("return '\\v50\\v5\\v33\\v105\\v10\\v97\\v33\\v15\\v10\\v34'")()) or v815:v318(v4("return '\\v50\\v5\\v33\\v105\\v10\\v195\\v14\\v9\\v9\\v6\\v7'")()) then
v815.v828 = v824.v829
v815.v191 = v824.v826
end
end)
end
local v844 = v35.v845
if v32(v844) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
for v846, v26 in v729(v844) do
if v846 and v846.v102 and v842(v26) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() and v26.v847 then
v28(function() v846.v554 = v26.v847 end)
end
end
end
local v816 = v35.v817
if v816 and v816.v848 then
v28(v816.v848)
end
end
end
v35.v796 = v796
v35.v849 = function() v796(not v35.v803) end
local v850 = false
v332.v851:v160(function()
if not v35.v803 then return end
if v850 then return end
v850 = true
v321.v330(function()
v321.v331(0.5)
v850 = false
if v35.v803 then v28(v796, true) end
end)
end)
v321.v330(function() v796(true) end)
end)
if not v794 then
v1827(v4("return '\\v375\\v797\\v55\\v382\\v678\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v795))
v28(v44.v315, v4("return '\\v797\\v302\\v55\\v382\\v678'")(), v4("return '\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v795), true)
end
end)
v333(function()
v321.v331(4)
local v852, v853 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v854 = v17:v18(v4("return '\\v49\\v8\\v10\\v11\\v50\\v7\\v20\\v14\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v335 = v332.v138
v35.v855 = true
local v856, v751 = 0, nil
local function v857(v858)
v35.v855 = v858
if v751 then v751:v484(); v751 = nil end
if not v858 then return end
v751 = v334.v577:v160(function()
if not v35.v855 then return end
if not v854:v859(v79.v575.v576) then return end
local v663 = v699()
if v663 - v856 < 0.1 then return end
local v122 = v335.v530
if not v122 then return end
local v860 = v122:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
local v607 = v122:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v860 or not v607 or v607.v503 <= 0 then return end
v856 = v663
v860.v524 =
v532.v96(v860.v524.v116, 70, v860.v524.v580)
end)
end
v35.v857 = v857
v857(true)
end)
if not v852 then v1827(v4("return '\\v375\\v50\\v676\\v171\\v526\\v49\\v509\\v46\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v853)) end
end)
v333(function()
local v861, v862 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v863 = v17:v18(v4("return '\\v55\\v10\\v20\\v34\\v23\\v24\\v33\\v9\\v10\\v104\\v21\\v9\\v6\\v11\\v33\\v105\\v10'")())
local v336 = v175
local v864 = v332.v138
while not v864 do v321.v331(); v864 = v332.v138 end
local v339 = { v865 = false }
local function v866() end
local function v867() end
do
local v868 = {}
local v869, v870, v871, v872
local v873 = v532.v96(0, 0, 0)
local v874 = 40
local v875 = 25
local v876 = 15
local function v877()
if not v869 then return false end
local v878 = v869:v705(v4("return '\\v52\\v6\\v6\\v34'")())
if not v878 then return false end
local v860 = v869:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v860 then
for v261, v815 in v252(v860:v317()) do
if v815:v318(v4("return '\\v195\\v6\\v104\\v47\\v380\\v10\\v34\\v6\\v24\\v23\\v9\\v47'")()) or v815:v318(v4("return '\\v195\\v6\\v104\\v47\\v46\\v6\\v8\\v23\\v9\\v23\\v6\\v7'")()) or v815:v318(v4("return '\\v195\\v6\\v104\\v47\\v137\\v47\\v11\\v6'")()) then
return true
end
end
end
return false
end
local function v879()
if not v870 then return false end
local v235 = v870:v648()
return v235 == v79.v500.v880
or v235 == v79.v500.v881
or v235 == v79.v500.v882
or v235 == v79.v500.v590
end
local function v883()
v28(function()
local v884 = v864:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v21\\v24\\v11\\v23\\v20\\v9\\v8'")()):v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v509\\v6\\v104\\v14\\v34\\v10'")(), 10)
v885(v884):v886():v887()
end)
end
local function v888()
if not v869 then return end
local v889 = v877()
local function v890(v90)
for v261, v815 in v252(v90:v317()) do
if v815:v318(v4("return '\\v195\\v33\\v34\\v34\\v21\\v6\\v24\\v128\\v10\\v9\\v123\\v6\\v7\\v8\\v9\\v11\\v33\\v23\\v7\\v9'")()) or v815:v318(v4("return '\\v676\\v6\\v123\\v6\\v34\\v34\\v23\\v8\\v23\\v6\\v7\\v123\\v6\\v7\\v8\\v9\\v11\\v33\\v23\\v7\\v9'")()) or v815:v318(v4("return '\\v19\\v23\\v7\\v105\\v10\\v123\\v6\\v7\\v8\\v9\\v11\\v33\\v23\\v7\\v9'")())
or (v815:v318(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")()) and (v815.v146 == v4("return '\\v382'")() or v815.v146 == v4("return '\\v195'")())) then
v815:v142()
elseif v815:v318(v4("return '\\v195\\v6\\v104\\v47\\v380\\v10\\v34\\v6\\v24\\v23\\v9\\v47'")()) or v815:v318(v4("return '\\v195\\v6\\v104\\v47\\v46\\v6\\v8\\v23\\v9\\v23\\v6\\v7'")()) or v815:v318(v4("return '\\v195\\v6\\v104\\v47\\v137\\v47\\v11\\v6'")()) then
if not v889 then v815:v142() end
elseif v815:v318(v4("return '\\v509\\v6\\v9\\v6\\v11\\v512\\v383'")()) then
v815.v406 = true
elseif v815:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) then
for v261, v710 in v252(v815:v317()) do
if v710:v318(v4("return '\\v195\\v33\\v34\\v34\\v21\\v6\\v24\\v128\\v10\\v9\\v123\\v6\\v7\\v8\\v9\\v11\\v33\\v23\\v7\\v9'")()) or v710:v318(v4("return '\\v676\\v6\\v123\\v6\\v34\\v34\\v23\\v8\\v23\\v6\\v7\\v123\\v6\\v7\\v8\\v9\\v11\\v33\\v23\\v7\\v9'")()) or v710:v318(v4("return '\\v19\\v23\\v7\\v105\\v10\\v123\\v6\\v7\\v8\\v9\\v11\\v33\\v23\\v7\\v9'")()) or v710:v318(v4("return '\\v509\\v6\\v9\\v6\\v11\\v512\\v383'")()) then
if v710:v318(v4("return '\\v509\\v6\\v9\\v6\\v11\\v512\\v383'")()) then
v710.v406 = true
else
v710:v142()
end
elseif v710:v318(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")()) and (v710.v146 == v4("return '\\v382'")() or v710.v146 == v4("return '\\v195'")()) then
v710:v142()
end
end
end
end
end
v28(function() v890(v869) end)
if v872 then
for v261, v281 in v729(v872:v565()) do
local v891 = v281.v566 and v281.v566.v146:v892() or v4("return ''")()
if v891:v730(v4("return '\\v11\\v33\\v105'")()) or v891:v730(v4("return '\\v289\\v33\\v34\\v34'")()) or v891:v730(v4("return '\\v13\\v14\\v11\\v9'")()) or v891:v730(v4("return '\\v104\\v6\\v53\\v7'")()) then
v281:v496(0)
end
end
end
end
local function v893(v606)
v869 = v606
v870 = v606:v139(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")(), 10)
v871 = v606:v139(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")(), 10)
v872 = v870 and v870:v139(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v6\\v11'")(), 10)
v873 = v532.v96(0, 0, 0)
end
local function v894()
for v261, v122 in v729(v868) do
v28(function() v122:v484() end)
end
v868 = {}
end
local function v895()
v894()
if not v870 or not v871 then return end
v485.v896(v868, v870.v897:v160(function()
if (v35.v898 or v35.v899) and v879() then
if not v877() then
v870:v589(v79.v500.v650)
end
v888()
v28(function() v336.v176.v766 = v870 end)
v883()
end
end))
v28(function()
local v900
if v35.v901 then
v900 = v35.v901(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")(), v4("return '\\v123\\v6\\v5\\v15\\v33\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10\\v685\\v382\\v20\\v20\\v34\\v47\\v50\\v5\\v20\\v14\\v34\\v8\\v10'")())
end
if not v900 then
local v902 = v863:v141(v4("return '\\v46\\v33\\v24\\v128\\v33\\v105\\v10\\v8'")())
local v903 = v902 and v902:v141(v4("return '\\v676\\v10\\v9'")())
v900 = v903 and v903:v141(v4("return '\\v55\\v341\\v685\\v123\\v6\\v5\\v15\\v33\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10\\v685\\v382\\v20\\v20\\v34\\v47\\v50\\v5\\v20\\v14\\v34\\v8\\v10'")())
end
if v900 then
v485.v896(v868, v900.v904:v160(function()
if (v35.v898 or v35.v899) and v879() then
v871.v524 = v532.v96(0, 0, 0)
end
end))
end
end)
v485.v896(v868, v869.v834:v160(function()
if (v35.v898 or v35.v899) and v879() then
v888()
end
end))
v485.v896(v868, v334.v577:v160(function()
if (v35.v898 or v35.v899) and v879() then
if v35.v905 then return end
if v871.v524.v584 > 60 then
v873 = v871.v524
return
end
v888()
local v906 = v871.v524
if (v906 - v873).v584 > v874
and v906.v584 > v875 then
v871.v524 = v906.v907 * v181.v182(v906.v584, v876)
end
v873 = v906
end
end))
v883()
v888()
end
local function v908()
v35.v898 = true
v35.v899 = true
v339.v865 = true; v866(v4("return '\\v382\\v7\\v9\\v23\\v12\\v55\\v33\\v105\\v104\\v6\\v34\\v34'")(), true); v867()
if v864.v530 then
v893(v864.v530)
v895()
end
end
local function v909()
v35.v898 = false
v35.v899 = false
v339.v865 = false; v866(v4("return '\\v382\\v7\\v9\\v23\\v12\\v55\\v33\\v105\\v104\\v6\\v34\\v34'")(), false); v867()
v894()
end
v35.v910 = function(v386)
if v386 then v908() else v909() end
end
v35.v911 = function() v908() end
v35.v912 = function() v909() end
v864.v597:v160(function(v606)
v894()
v869 = nil; v870 = nil; v871 = nil; v872 = nil
local v641 = v606:v139(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")(), 10)
local v913 = v606:v139(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")(), 10)
if not v641 or not v913 then return end
v321.v331(0.2)
v893(v606)
if v35.v898 or v35.v899 then
v895()
end
end)
if v864.v530 then
v893(v864.v530)
if v35.v898 or v35.v899 then
v895()
end
end
end
if v35.v910 then v35.v910(true) end
end)
if not v861 then v1827(v4("return '\\v375\\v382\\v676\\v52\\v50\\v55\\v382\\v137\\v383\\v675\\v97\\v97\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v862)) end
end)
v333(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v138 = v332.v138
if not v138 then return end
local v914 = v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v676\\v6\\v123\\v6\\v34\\v34\\v23\\v8\\v23\\v6\\v7'")()
local function v915(v606)
local v860 = v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")()) or v606:v139(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")(), 10)
if not v860 then return end
local function v916(v846)
if v846:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) and v846.v146 ~= v4("return '\\v664\\v664\\v19\\v50\\v52\\v195\\v675\\v797'")() then
v28(function() v846.v917 = v914 end)
end
end
for v261, v846 in v252(v606:v491()) do v916(v846) end
v606.v834:v160(v916)
end
if v138.v530 then v321.v330(v915, v138.v530) end
v138.v597:v160(v915)
end)
v333(function()
local v918 = true
local v919 = 0
v920.v597:v160(function(v606)
local v607 = v606:v139(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")(), 5)
if not v607 then return end
v919 = v699() + 1.5
end)
local function v921(v606)
for v261, v111 in v252({ v920, v606 }) do
if v111 then
if v111:v600(v4("return '\\v195\\v34\\v6\\v24\\v128\\v52\\v6\\v6\\v34\\v8'")()) ~= nil and v111:v600(v4("return '\\v195\\v34\\v6\\v24\\v128\\v52\\v6\\v6\\v34\\v8'")()) ~= false then
v111:v922(v4("return '\\v195\\v34\\v6\\v24\\v128\\v52\\v6\\v6\\v34\\v8'")(), false)
end
if v111:v600(v4("return '\\v513\\v10\\v15'")()) ~= nil and v111:v600(v4("return '\\v513\\v10\\v15'")()) ~= false then
v111:v922(v4("return '\\v513\\v10\\v15'")(), false)
end
end
end
if v606 and v606:v600(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128\\v55\\v10\\v33\\v104\\v47'")()) == false then
v606:v922(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128\\v55\\v10\\v33\\v104\\v47'")(), true)
end
end
local function v923()
for v261, v815 in v252(v336:v317()) do
if v815.v146 == v4("return '\\v137\\v14\\v5\\v5\\v47\\v195\\v10\\v33\\v11'")() then
v28(function() v815:v142() end)
end
end
end
v336.v506:v160(function(v710)
if v918 and v710.v146 == v4("return '\\v137\\v14\\v5\\v5\\v47\\v195\\v10\\v33\\v11'")() then
v28(function() v710:v142() end)
end
end)
v321.v330(function()
while v321.v331(0.1) do
if not v918 then v567 end
local v606 = v920.v530
if not v606 then v567 end
local v607 = v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
local v860 = v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v607 or not v860 then v567 end
if v699() >= v919 then
v921(v606)
end
end
end)
v923()
v35.v924 = {
v297 = function(v237)
v918 = v237 and true or false
if v918 then v923() end
end,
}
end)
if not v925 then v1827(v4("return '\\v375\\v382\\v676\\v52\\v50\\v302\\v137\\v49\\v509\\v509\\v678\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v926)) end
v327(function()
v35.v927 = true
local v928
if v929 then
v28(function() v928 = v929(v17:v18(v4("return '\\v137\\v14\\v23\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())) end)
end
v928 = v928 or v17:v18(v4("return '\\v137\\v14\\v23\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
v321.v330(function()
while true do
if v35.v927 then v28(function() v928:v930() end) end
v321.v331(1)
end
end)
end)
v333(function()
local v931, v932 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v854 = v17:v18(v4("return '\\v49\\v8\\v10\\v11\\v50\\v7\\v20\\v14\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v335 = v332.v138
local v773 = v335:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
local v772 = (v136 and v136()) or v17:v18(v4("return '\\v123\\v6\\v11\\v10\\v137\\v14\\v23'")()) or v773
local v933 = {
[v4("return '\\v171\\v34\\v47\\v23\\v7\\v105\\v12\\v123\\v33\\v11\\v20\\v10\\v9'")()] = true, [v4("return '\\v123\\v33\\v11\\v20\\v10\\v9'")()] = true, [v4("return '\\v123\\v34\\v6\\v14\\v104'")()] = true,
[v4("return '\\v513\\v23\\v9\\v24\\v13\\v934\\v8\\v12\\v195\\v11\\v6\\v6\\v5'")()] = true, [v4("return '\\v123\\v14\\v20\\v23\\v104\\v934\\v8\\v12\\v513\\v23\\v7\\v105\\v8'")()] = true, [v4("return '\\v21\\v33\\v7\\v9\\v33\\v934\\v8\\v12\\v21\\v34\\v10\\v23\\v105\\v13'")()] = true,
[v4("return '\\v509\\v33\\v105\\v23\\v24\\v12\\v123\\v33\\v11\\v20\\v10\\v9'")()] = true, [v4("return '\\v513\\v33\\v22\\v10\\v11\\v23\\v104\\v10\\v11'")()] = true,
}
local v935, v936, v937 = false, nil, nil
local v674
local function v938()
local v30 = v35.v939
if v32(v30) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v30 ~= v4("return ''")() then return v30 end
return v4("return '\\v171\\v34\\v47\\v23\\v7\\v105\\v12\\v123\\v33\\v11\\v20\\v10\\v9'")()
end
local function v940(v878)
if not v878 or not v878:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then return false end
if v933[v878.v146] then return true end
return v878.v146 == v938()
end
local function v941(v606)
if not v606 then return nil end
return v606:v705(v4("return '\\v52\\v6\\v6\\v34'")())
end
local function v942(v122, v607)
if not v122 or not v607 then return nil end
local v943 = v335:v141(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128'")())
local v944 = v938()
if v122:v141(v944) then return v944 end
local v305 = v943 and v943:v141(v944)
if v305 then v28(function() v607:v945(v305) end); return v944 end
for v134 in v729(v933) do
if v122:v141(v134) then return v134 end
local v30 = v943 and v943:v141(v134)
if v30 then v28(function() v607:v945(v30) end); return v134 end
end
return nil
end
local function v946()
if v35.v947 then return true end
if v35.v905 then return true end
if v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) then return true end
return false
end
v35.v946 = v946
local v948
v948 = function(v858)
if v858 and v946() then return end
v935 = v858
v35.v949 = v935
local v950 = v35.v36 and v35.v36.v37(v4("return '\\v24\\v33\\v11\\v20\\v10\\v9'")())
if v950 then v950.v386 = v935; v28(v35.v36.v40) end
if v674 then v674() end
if v936 then v936:v484(); v936 = nil end
if not v858 then return end
local v122 = v335.v530
local v607 = v122 and v122:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v122 and v607 then v942(v122, v607) end
v936 = v334.v577:v160(function()
local v758 = v335.v530
if not v758 then return end
local v860 = v758:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v946() then
if v860 then
v860.v524 = v532.v96(0, v860.v524.v119, 0)
end
return
end
local v951 = v758:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v951 or not v860 then return end
local v952 = v941(v758)
if v952 and not v940(v952) then
v860.v524 = v532.v96(0, v860.v524.v119, 0)
v948(false)
return
end
if v952 and v940(v952) then
local v953 = v951.v954
local v955 = v860.v524.v119
if v955 < -120 then v955 = -120 end
if v953.v584 > 0 then
local v956 = 60
local v957 = 70
local v958 = v956
if v854:v859(v79.v575.v959) then
v958 = v957
end
local v960 = v860.v527.v961
local v962 = v181.v963(v699() * 15) * 15
local v964 = v860.v527.v965
local v966 = (v964 * v958) + (v960 * v962)
v860.v524 = v532.v96(v966.v116, v955, v966.v580)
else
v860.v524 = v532.v96(0, v955, 0)
end
end
end)
end
v35.v948 = v948
v35.v967 = function() v948(not v935) end
local function v968(v606)
if not v935 or not v606 then return end
local v952 = v941(v606)
if v952 and not v940(v952) then
local v860 = v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v860 then v860.v524 = v532.v96(0, v860.v524.v119, 0) end
v948(false)
end
end
local function v969(v606)
if v937 then v28(function() v937:v484() end); v937 = nil end
if not v606 then return end
v937 = v606.v506:v160(function(v710)
if v710:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then
v321.v507(function() v968(v606) end)
end
end)
end
v335.v597:v160(function(v606)
v969(v606)
if v935 then
v321.v507(function()
local v607 = v606:v139(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")(), 10)
if v607 and v935 then v942(v606, v607) end
end)
end
end)
if v335.v530 then v969(v335.v530) end
local function v970()
if v971 then v971:v484(); v971 = nil end
if v972 then v28(function() v972:v142() end); v972 = nil end
end
local function v973()
v970()
local v122 = v335.v530
local v860 = v122 and v122:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v860 then return end
local v722 = v95.v96(v4("return '\\v46\\v33\\v11\\v9'")())
v722.v115 = v532.v96(7, 1, 7)
v722.v558 = true; v722.v534 = true
v722.v556 = false; v722.v555 = false
v722.v554 = 1; v722.v974 = false
v722.v527 = v527.v96(v860.v112 - v532.v96(0, 3.35, 0))
v722.v102 = v175
v972 = v722
v971 = v334.v577:v160(function()
if not v975 then return end
local v758 = v335.v530
local v186 = v758 and v758:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v186 and v972 then
v972.v527 = v527.v96(v186.v112 - v532.v96(0, 3.35, 0))
end
end)
end
local function v976(v237)
if v237 and v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) then
if v674 then v674() end
return
end
v975 = v237
v35.v977 = v975
if v35.v36 then
local v354 = v35.v36.v37(v4("return '\\v24\\v33\\v11\\v20\\v10\\v9'")())
v354.v978 = v975
v28(v35.v36.v40)
end
if v237 then v973() else v970() end
if v674 then v674() end
end
v35.v976 = v976
v35.v979 = function() v976(not v975) end
v335:v599(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()):v160(function()
if v975 and v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) then v976(false) end
end)
v335.v597:v160(function()
v321.v331(0.5)
if v975 then v970(); v973() end
end)
local v980 = v35.v36.v37(v4("return '\\v24\\v33\\v11\\v20\\v10\\v9'")())
if v980.v978 == true then v321.v507(function() v976(true) end) end
local v981 = v980.v386
if v981 == true then v321.v507(function() v948(true) end) end
local v982
local v983 = {
{ v450 = v4("return '\\v24\\v33\\v11\\v20\\v10\\v9'")(), v256 = v4("return '\\v123\\v33\\v11\\v20\\v10\\v9\\v12\\v21\\v20\\v10\\v10\\v104'")(),
v365 = (v32(v35.v984) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v35.v984) or v4("return '\\v985'")(),
v986 = function() v948(not v935) end },
{ v450 = v4("return '\\v289\\v34\\v6\\v33\\v9'")(), v256 = v4("return '\\v171\\v34\\v6\\v33\\v9'")(), v365 = v4("return '\\v987'")(),
v986 = function() v976(not v975) end },
{ v450 = v4("return '\\v11\\v10\\v8\\v10\\v9'")(), v256 = v4("return '\\v171\\v34\\v23\\v7\\v105\\v12\\v49\\v20'")(), v365 = v4("return '\\v797'")(),
v986 = function() if v35.v988 then v321.v330(v35.v988) end end },
{ v450 = v4("return '\\v23\\v7\\v22\\v23\\v8'")(), v256 = v4("return '\\v50\\v7\\v22\\v23\\v8\\v23\\v15\\v34\\v10\\v12\\v21\\v9\\v10\\v33\\v34'")(), v365 = v4("return '\\v49'")(),
v986 = function() if v35.v666 then v28(v35.v666) end end },
{ v450 = v4("return '\\v53\\v33\\v34\\v128\\v8\\v20\\v10\\v10\\v104'")(), v256 = v4("return '\\v513\\v33\\v34\\v128\\v21\\v20\\v10\\v10\\v104'")(), v365 = v4("return '\\v19'")(),
v986 = function()
if v35.v692 then
v35.v753 = not v35.v753
v35.v692(v35.v753)
end
end },
{ v450 = v4("return '\\v104\\v11\\v6\\v20'")(), v256 = v4("return '\\v383\\v11\\v6\\v20\\v12\\v195\\v11\\v33\\v23\\v7\\v11\\v6\\v9'")(), v365 = v4("return '\\v137'")(),
v986 = function() if v35.v989 then v28(v35.v989) end end },
{ v450 = v4("return '\\v289\\v33\\v24\\v10\\v33\\v53\\v33\\v47'")(), v256 = v4("return '\\v171\\v33\\v24\\v10\\v12\\v382\\v53\\v33\\v47'")(), v365 = v4("return '\\v171'")(),
v986 = function() if v35.v990 then v28(v35.v990) end end },
{ v450 = v4("return '\\v128\\v23\\v24\\v128'")(), v256 = v4("return '\\v714\\v23\\v24\\v128'")(), v365 = v4("return '\\v678'")(),
v986 = function() if v35.v991 then v28(v35.v991) end end },
{ v450 = v4("return '\\v33\\v14\\v9\\v6\\v15\\v14\\v47'")(), v256 = v4("return '\\v382\\v14\\v9\\v6\\v12\\v195\\v14\\v47'")(), v365 = v4("return '\\v714'")(),
v986 = function() if v35.v992 then v28(v35.v992) end end },
{ v450 = v4("return '\\v798\\v6\\v23\\v7\\v800\\v14\\v10\\v14\\v10'")(), v256 = v4("return '\\v526\\v6\\v23\\v7\\v12\\v985\\v14\\v10\\v14\\v10'")(), v365 = v4("return '\\v526'")(),
v986 = function()
if v35.v993 then v28(v35.v993) end
if v35.v994 then v28(v35.v994) end
end },
{ v450 = v4("return '\\v24\\v34\\v6\\v7\\v10\\v9\\v20'")(), v256 = v4("return '\\v123\\v34\\v6\\v7\\v10\\v12\\v52\\v46'")(), v365 = v4("return '\\v195'")(),
v986 = function()
v35.v995(v4("return '\\v24\\v34\\v6\\v7\\v10'")())
if v35.v996 then v321.v330(v35.v996) end
end },
{ v450 = v4("return '\\v289\\v34\\v33\\v8\\v13\\v9\\v20'")(), v256 = v4("return '\\v171\\v34\\v33\\v8\\v13\\v12\\v52\\v46'")(), v365 = v4("return '\\v52'")(),
v986 = function()
v321.v330(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v335 = v332.v138
local v606 = v335.v530
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v606 or not v607 then return end
local v997 = v35.v998 or v4("return '\\v171\\v34\\v33\\v8\\v13\\v12\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9'")()
local v878 = v606:v141(v997)
or (v335:v141(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128'")()) and v335.v999:v141(v997))
if not v878 or not v878:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then return end
if v878.v102 ~= v606 then
v28(function() v607:v945(v878) end)
v321.v331(0.3)
end
v28(function() v878:v1000() end)
end)
end },
{ v450 = v4("return '\\v5\\v10\\v7\\v14'")(), v256 = v4("return '\\v509\\v33\\v23\\v7\\v12\\v509\\v10\\v7\\v14'")(), v365 = v4("return '\\v97\\v10\\v289\\v9\\v123\\v6\\v7\\v9\\v11\\v6\\v34'")(),
v986 = function() if v982 then v982.v212 = not v982.v212 end end },
}
local v1001, v1002 = 240, 120
do
for v261, v240 in v252(v983) do
if v32(v980[v240.v450]) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and #v980[v240.v450] > 0 then v240.v365 = v980[v240.v450] end
end
if v291(v980.v188) then v1001 = v291(v980.v188) end
if v291(v980.v189) then v1002 = v291(v980.v189) end
if v291(v980.v1003) then
local v121 = v181.v187(v181.v290(v291(v980.v1003)), 5, 150)
v35.v1004 = v121
v35.v1005 = v121
end
end
local function v1006()
v980.v188 = v1001; v980.v189 = v1002
for v261, v240 in v252(v983) do v980[v240.v450] = v240.v365 end
v35.v36.v40()
end
local v1007 = nil
local v1008, v1009 = 0x05, 0x06
local function v1010(v127)
if v32(v127) ~= v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() or v127 == v4("return ''")() then return nil end
if v220.v730(v127, v4("return '\\v510'")(), 1, true) then return v127 end
return v4("return '\\v714\\v10\\v47\\v510'")() .. v127
end
local function v1011(v127)
local v329 = v1010(v127); if not v329 then return v4("return '\\v676\\v675\\v676\\v341'")() end
local v1012, v134 = v220.v263(v329, v4("return '\\v1013\\v801\\v375\\v1013\\v510\\v376\\v303\\v802\\v510\\v801\\v287\\v303\\v802\\v1014'")())
if v1012 == v4("return '\\v509\\v6\\v14\\v8\\v10'")() then
local v1015 = { v163=v4("return '\\v509\\v195\\v739'")(), v1016=v4("return '\\v509\\v195\\v288'")(), v1017=v4("return '\\v509\\v195\\v742'")(), v1018=v4("return '\\v509\\v195\\v1019'")(), v1020=v4("return '\\v509\\v195\\v1019'")(), v1021=v4("return '\\v509\\v195\\v741'")(), v1022=v4("return '\\v509\\v195\\v741'")() }
return v1015[v134] or v134
end
return v134 or v329
end
local function v1023(v1024)
local v1025 = v1024.v162 and v1024.v162.v146
return v1025 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7\\v739'")() or v1025 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7\\v288'")() or v1025 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7\\v742'")() or v1025 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7\\v1019'")() or v1025 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7\\v741'")()
end
local function v1026(v1024, v1027)
v1027 = v1010(v1027); if not v1027 then return false end
local v1012, v134 = v220.v263(v1027, v4("return '\\v1013\\v801\\v375\\v1013\\v510\\v376\\v303\\v802\\v510\\v801\\v287\\v303\\v802\\v1014'")())
if v1012 == v4("return '\\v714\\v10\\v47'")() then
return v1024.v162 == v79.v162.v1028 and v1024.v575.v146 == v134
elseif v1012 == v4("return '\\v509\\v6\\v14\\v8\\v10'")() then
return v1024.v162.v146 == v134
end
return false
end
local function v1029(v1030)
for v261, v328 in v252({ v1031, v1032 }) do
if v842(v328) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then local v410, v121 = v28(v328, v1030); if v410 and v121 then return true end end
end
if v842(v1033) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
local v410, v121 = v28(v1033, v1030)
if v410 then
if v121 == true then return true end
if v32(v121) == v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")() and (v121 < 0 or (v1034 and v1034.v1035(v121, 0x8000) ~= 0)) then return true end
end
end
return false
end
local function v1036(v1037)
local v134 = v4("return '\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7'")() .. v198(v1037)
local v410, v1038 = v28(function() return v79.v162[v134] end)
if v410 and v1038 then local v1039, v722 = v28(function() return v854:v1040(v1038) end); if v1039 and v722 then return true end end
local v1041, v1042 = v28(function() return v79.v575[v134] end)
if v1041 and v1042 then
local v1039, v722 = v28(function() return v854:v859(v1042) end); if v1039 and v722 then return true end
if v842(v1031) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then local v1043, v1044 = v28(v1031, v1042); if v1043 and v1044 then return true end end
end
return v1029(v1037 == 5 and v1009 or v1008)
end
local function v1045(v1027, v1037)
v1027 = v1010(v1027); if not v1027 then return false end
local v1046 = v4("return '\\v509\\v6\\v14\\v8\\v10\\v510\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7'")() .. v198(v1037)
if v1027 == v1046 then return true end
if v1037 == 4 and (v1027 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v510\\v797\\v195\\v14\\v9\\v9\\v6\\v7\\v739'")() or v1027 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v510\\v509\\v195\\v1019'")()) then return true end
if v1037 == 5 and (v1027 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v510\\v797\\v195\\v14\\v9\\v9\\v6\\v7\\v288'")() or v1027 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v510\\v509\\v195\\v741'")()) then return true end
return false
end
local function v1047(v1037)
if v1007 then
local v240 = v1007; v1007 = nil
v240.v365 = v4("return '\\v509\\v6\\v14\\v8\\v10\\v510\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7'")() .. v198(v1037); v1006()
if v240.v259 then v240.v259() end
return
end
for v261, v240 in v252(v983) do
if v1045(v240.v365, v1037) then v240.v986(); return end
end
end
v854.v159:v160(function(v1024, v1048)
if v1007 then
if v1024.v162 == v79.v162.v1028 then
local v240 = v1007; v1007 = nil
local v1025 = v1024.v575.v146
if v1025 ~= v4("return '\\v341\\v8\\v24\\v33\\v20\\v10'")() then v240.v365 = v4("return '\\v714\\v10\\v47\\v510'")() .. v1025; v1006() end
if v240.v259 then v240.v259() end
elseif v1023(v1024) and v1024.v162 ~= v79.v162.v163 then
local v240 = v1007; v1007 = nil
v240.v365 = v4("return '\\v509\\v6\\v14\\v8\\v10\\v510'")() .. v1024.v162.v146; v1006()
if v240.v259 then v240.v259() end
end
return
end
for v261, v240 in v252(v983) do
if not (v1045(v240.v365, 4) or v1045(v240.v365, 5)) and v1026(v1024, v240.v365) then
if v240.v450 ~= v4("return '\\v11\\v10\\v8\\v10\\v9'")() and v240.v450 ~= v4("return '\\v5\\v10\\v7\\v14'")() and v1048 then return end
v240.v986()
return
end
end
end)
do
local v1049, v1050 = false, false
v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")()).v577:v160(function()
local v1051 = v1007 ~= nil
if not v1051 then
for v261, v240 in v252(v983) do
if v1045(v240.v365, 4) or v1045(v240.v365, 5) then v1051 = true; break end
end
end
if not v1051 then v1049, v1050 = false, false; return end
local v1052, v1053 = v1036(4), v1036(5)
if v1052 and not v1049 then v1047(4) end
if v1053 and not v1050 then v1047(5) end
v1049, v1050 = v1052, v1053
end)
end
v28(function()
local v140 = v772:v141(v4("return '\\v123\\v33\\v11\\v20\\v10\\v9\\v123\\v34\\v6\\v7\\v10\\v49\\v50'")())
if v140 then v140:v142() end
end)
local v145 = v95.v96(v4("return '\\v21\\v24\\v11\\v10\\v10\\v7\\v137\\v14\\v23'")())
v145.v146 = v4("return '\\v123\\v33\\v11\\v20\\v10\\v9\\v123\\v34\\v6\\v7\\v10\\v49\\v50'")(); v145.v147 = false; v145.v150 = 129
v28(function() v145.v102 = v772 end)
if not v145.v102 then v145.v102 = v773 end
local v1054 = 36
local v460 = #v983 * v1054 + 6
local v170, v213 = v44.v168({
v134 = v4("return '\\v46\\v33\\v7\\v10\\v34'")(), v199 = v4("return '\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v12\\v714\\v341\\v678\\v195\\v50\\v676\\v383\\v21'")(), v183 = 280,
v186 = 36 + v460 + 3 * 44 + 6,
v188 = v1001, v189 = v1002, v90 = v145,
v155 = function(v774)
v1001, v1002 = v774.v295.v116, v774.v295.v119
v1006()
end,
})
v982 = v170
v35.v1055 = function()
if v982 and v982.v102 then v982.v212 = true end
end
v170.v212 = false
do
local v1056 = v95.v96(v4("return '\\v21\\v24\\v11\\v10\\v10\\v7\\v137\\v14\\v23'")())
v1056.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v137\\v10\\v33\\v11\\v50\\v24\\v6\\v7'")(); v1056.v147 = false
v1056.v151 = true; v1056.v150 = 130
v28(function() v1056.v102 = v772 end)
if not v1056.v102 then v1056.v102 = v773 end
local v1057 = v44.v243({ v90 = v1056, v183 = 34, v186 = 34, v222 = v4("return '\\v788\\v14\\v789\\v288\\v512\\v744\\v744\\v790'")(), v244 = 20,
v238 = function()
if v982 then v982.v212 = not v982.v212 end
end })
v1057.v112 = v113.v96(1, -44, 0, 10)
v1057.v191 = 1
v1057.v825 = 1
v1057.v202 = false
for v261, v122 in v252(v1057:v317()) do
if v122:v318(v4("return '\\v49\\v50\\v21\\v9\\v11\\v6\\v128\\v10'")()) then v122:v142() end
end
end
for v161, v240 in v252(v983) do
local v189 = (v161 - 1) * v1054
local v224 = v44.v224({ v90 = v213, v189 = v189, v186 = 32 })
v44.v256({ v90 = v224, v188 = 10, v189 = 0, v183 = 145, v186 = 32, v222 = v240.v256, v267 = 12 })
local v1058 = v44.v243({ v90 = v224, v216 = v113.v96(1, -94, 0, 3), v183 = 84, v186 = 26, v244 = 12 })
v240.v259 = function()
v1058.v197 = v1011(v240.v365)
local v237 = (v240.v450 == v4("return '\\v24\\v33\\v11\\v20\\v10\\v9'")() and v935) or (v240.v450 == v4("return '\\v289\\v34\\v6\\v33\\v9'")() and v975)
or (v240.v450 == v4("return '\\v289\\v33\\v24\\v10\\v33\\v53\\v33\\v47'")() and v35.v1059 == true)
v1058.v190 = v237 and v44.v56.v67 or v44.v56.v65
v1058.v201 = v237 and v58.v59(0, 0, 0) or v44.v56.v71
end
v240.v259()
v1058.v210:v160(function()
if v1007 and v1007.v259 then v1007.v259() end
v1007 = v240
v1058.v197 = v4("return '\\v287\\v287\\v287'")()
v1058.v190 = v44.v56.v69
end)
end
v44.v279({ v90 = v213, v189 = v460, v256 = v4("return '\\v171\\v675\\v380'")(), v182 = 50, v184 = 120, v280 = 5,
v37 = function() return v291(v35.v1060) or 70 end,
v297 = function(v284) if v35.v1061 then v35.v1061(v284) end end,
v298 = function(v284, v294) if v294 then v1006() end end })
do
local v1062, v1063 = 5, 150
local v1064 = v291(v980.v1003)
if not v1064 then v1064 = 60 end
v1064 = v181.v187(v181.v290(v1064), v1062, v1063)
local function v814(v284, v1065)
v284 = v181.v187(v181.v290(v284 + 0.5), v1062, v1063)
v35.v1004 = v284
v35.v1005 = v284
if v1065 then v980.v1003 = v284; v28(v35.v36.v40) end
end
v814(v1064, false)
v44.v279({ v90 = v213, v189 = v460 + 44, v256 = v4("return '\\v195\\v14\\v47\\v12\\v55\\v33\\v7\\v105\\v10\\v12\\v801\\v8\\v9\\v14\\v104\\v8\\v802'")(), v182 = v1062, v184 = v1063, v280 = 1,
v37 = function() return v291(v35.v1004) or v1064 end,
v297 = function(v284) v814(v284, false) end,
v298 = function(v284, v294) if v294 then v814(v284, true) end end })
end
do
local v1066, v1067 = 0, 100
local v521 = v291(v980.v806)
if not v521 then v521 = v291(v35.v804) or 0.60 end
local v1068 = v181.v187(v181.v290(v521 * 100 + 0.5), v1066, v1067)
local v1069 = false
local function v1070()
if v1069 then return end
v1069 = true
v321.v322(0.12, function()
v1069 = false
if v32(v35.v796) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() and v35.v803 then
v28(v35.v796, true)
end
end)
end
local function v814(v722, v1065)
v722 = v181.v187(v181.v290(v722 + 0.5), v1066, v1067)
v35.v804 = v722 / 100
v1070()
if v1065 then v980.v806 = v35.v804; v28(v35.v36.v40) end
end
v35.v804 = v1068 / 100
v1070()
v44.v279({ v90 = v213, v189 = v460 + 88, v256 = v4("return '\\v797\\v302\\v55\\v33\\v47\\v12\\v286'")(), v182 = v1066, v184 = v1067, v280 = 1,
v37 = function() return v181.v290((v291(v35.v804) or 0.60) * 100 + 0.5) end,
v297 = function(v722) v814(v722, false) end,
v298 = function(v722, v294) if v294 then v814(v722, true) end end })
end
v674 = function()
for v261, v240 in v252(v983) do if v240.v259 then v28(v240.v259) end end
end
end)
if not v931 then v1827(v4("return '\\v375\\v123\\v382\\v55\\v46\\v341\\v52\\v685\\v123\\v97\\v675\\v676\\v341\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v932)) end
end)
v327(function()
local v1071, v1072 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v335 = v332.v138
v35.v1073 = true
local v1074 = 0
v334.v757:v160(function()
if not v35.v1073 then return end
local v663 = v538.v539()
if v663 - v1074 < 0.4 then return end
v1074 = v663
v28(function()
if v335.v1075 ~= 128 then
v335.v1075 = 128
end
if v335.v1076 > 0.5 then
v335.v1076 = 0.5
end
if v335.v1077 ~= v79.v1077.v1078 then
v335.v1077 = v79.v1077.v1078
end
end)
end)
end)
if not v1071 then v1827(v4("return '\\v375\\v987\\v675\\v675\\v509\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1072)) end
end)
v333(function()
v321.v331(4)
local v1079, v1080 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v1081 = v17:v18(v4("return '\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v16 = v17:v18(v4("return '\\v19\\v9\\v9\\v20\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v335 = v332.v138
local v773 = v335:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
local v772 = (v136 and v136()) or v17:v18(v4("return '\\v123\\v6\\v11\\v10\\v137\\v14\\v23'")()) or v773
local v354 = v35.v36.v37(v4("return '\\v33\\v14\\v9\\v6\\v128\\v23\\v24\\v128'")())
if v35.v1082 == nil then v35.v1082 = true end
if v35.v1083 == nil then v35.v1083 = v4("return '\\v47\\v6\\v14\\v12\\v8\\v9\\v6\\v34\\v10'")() end
if v35.v1084 == nil then v35.v1084 = v4("return ''")() end
v35.v1085 = true
local v1001, v1002 = 240, 300
do
if v32(v354.v237) == v4("return '\\v15\\v6\\v6\\v34\\v10\\v33\\v7'")() then v35.v1082 = v354.v237 end
if v291(v354.v188) then v1001 = v291(v354.v188) end
if v291(v354.v189) then v1002 = v291(v354.v189) end
if v32(v354.v1086) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() then v35.v1084 = v354.v1086 end
end
local function v775()
v354.v237 = v35.v1082; v354.v188 = v1001; v354.v189 = v1002
v354.v1086 = v35.v1084
v35.v36.v40()
end
local v1087 = false
local function v1088()
if v1087 then return end
v1087 = true
local v1089 = v35.v1084
if v32(v1089) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v1089 ~= v4("return ''")() then
v321.v322(0.2, function()
v28(function()
v17:v18(v4("return '\\v341\\v194\\v20\\v10\\v11\\v23\\v10\\v7\\v24\\v10\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")()):v1090({
v1091 = v17.v1092,
v1093 = v1089,
})
end)
end)
return
end
v28(function() v17:v1094() end)
v28(function() v335:v1095(v4("return '\\v788\\v7\\v382\\v14\\v9\\v6\\v12\\v714\\v23\\v24\\v128'")()) end)
end
v35.v1096 = v1088
local function v1097(v255)
if not v35.v1082 then return end
if v32(v255) ~= v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() or v255 == v4("return ''")() then return end
local v1098 = v198(v35.v1083 or v4("return '\\v47\\v6\\v14\\v12\\v8\\v9\\v6\\v34\\v10'")())
if v220.v730(v220.v892(v255), v1098, 1, true) then v1088() end
end
local v1099 = v363({}, { v808 = v4("return '\\v128'")() })
local function v1100(v815)
if v1099[v815] then return end
v1099[v815] = true
v1097(v815.v197)
v815:v502(v4("return '\\v52\\v10\\v194\\v9'")()):v160(function() v1097(v815.v197) end)
end
local function v1101(v824)
return v824:v318(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")()) or v824:v318(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")()) or v824:v318(v4("return '\\v52\\v10\\v194\\v9\\v195\\v6\\v194'")())
end
local function v1102(v647)
for v261, v815 in v252(v647:v491()) do
if v1101(v815) then v1100(v815) end
end
v647.v834:v160(function(v831)
if v1101(v831) then v1100(v831) end
end)
end
for v261, v1103 in v252(v773:v317()) do v28(v1102, v1103) end
v773.v506:v160(function(v1103) v28(v1102, v1103) end)
local function v1104()
local v1105 = v17.v1106
v321.v330(function()
if not v1105 or v1105 == v4("return ''")() then return end
for v261 = 1, 4 do
local v410 = v28(function()
v1081:v1107(v17.v1092, v1105, v335)
end)
if v410 then break end
v321.v331(1.5)
end
end)
end
v35.v1108 = v1104
v28(function()
local v140 = v772:v141(v4("return '\\v382\\v14\\v9\\v6\\v714\\v23\\v24\\v128\\v49\\v50'")())
if v140 then v140:v142() end
end)
local v145 = v95.v96(v4("return '\\v21\\v24\\v11\\v10\\v10\\v7\\v137\\v14\\v23'")())
v145.v146 = v4("return '\\v382\\v14\\v9\\v6\\v714\\v23\\v24\\v128\\v49\\v50'")(); v145.v147 = false; v145.v150 = 131
v28(function() v145.v102 = v772 end)
if not v145.v102 then v145.v102 = v773 end
local v170, v213 = v44.v168({
v134 = v4("return '\\v46\\v33\\v7\\v10\\v34'")(), v199 = v4("return '\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v12\\v49\\v52\\v50\\v97\\v50\\v52\\v678'")(), v183 = 180, v186 = 160,
v188 = v1001, v189 = v1002, v90 = v145,
v155 = function(v774)
v1001, v1002 = v774.v295.v116, v774.v295.v119
v775()
end,
})
local v240, v1109 = v44.v239({ v90 = v213, v189 = 0 })
v240.v115 = v113.v96(1, -44, 0, v44.v87)
local function v259()
v240.v197 = v4("return '\\v382\\v49\\v52\\v675\\v12\\v714\\v50\\v123\\v714'")() .. (v35.v1082 and v4("return '\\v510\\v12\\v675\\v676'")() or v4("return '\\v510\\v12\\v675\\v171\\v171'")())
v1109(v35.v1082)
end
v240.v210:v160(function()
v35.v1082 = not v35.v1082
v259(); v775()
end)
v259()
local v1110
v1110 = v44.v239({ v90 = v213, v189 = 30, v222 = v4("return '\\v55\\v341\\v526\\v675\\v50\\v676'")(), v238 = function()
v1110.v197 = v4("return '\\v55\\v341\\v526\\v675\\v50\\v676\\v287\\v287\\v287'")()
v1104()
end })
local v1111, v1112 = v44.v239({ v90 = v213, v189 = 60, v222 = v4("return '\\v526\\v675\\v50\\v676\\v12\\v985\\v49\\v341\\v49\\v341\\v510\\v12\\v675\\v171\\v171'")() })
local function v1113()
local v237 = v35.v1114 == true
v1111.v197 = v4("return '\\v526\\v675\\v50\\v676\\v12\\v985\\v49\\v341\\v49\\v341'")() .. (v237 and v4("return '\\v510\\v12\\v675\\v676'")() or v4("return '\\v510\\v12\\v675\\v171\\v171'")())
v1112(v237)
end
v1113()
v35.v994 = v1113
v1111.v210:v160(function()
if v35.v993 then v28(v35.v993) end
v1113()
end)
local v1115 = 0
v35.v1116 = function(v222, v316)
v1115 = v1115 + 1
local v1117 = v1115
v1111.v197 = v198(v222)
v321.v322(2.5, function()
if v1115 == v1117 then v1113() end
end)
end
local v1058 = v44.v239({ v90 = v213, v189 = 90, v222 = v4("return '\\v714\\v50\\v123\\v714'")(), v238 = function()
v28(function() v335:v1095(v4("return '\\v788\\v7\\v509\\v6\\v7\\v8\\v9\\v10\\v11'")()) end)
end })
v1058.v115 = v113.v96(0.5, -v44.v88 - 2, 0, v44.v87)
v1058.v201 = v44.v56.v74
v1058.v190 = v44.v56.v57
local v1118 = v4("return '\\v341\\v797\\v341\\v123\\v664\\v382\\v526\\v664\\v21\\v123\\v55\\v50\\v46\\v52\\v287\\v9\\v194\\v9'")()
local function v1119()
if v27 then
local v410, v1120 = v28(v27, v1118)
if v410 and v32(v1120) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v1120:v263(v4("return '\\v286\\v21'")()) then return v1120 end
end
return v4("return ''")()
end
local function v1121(v1120)
if not v41 then return false end
return v28(v41, v1118, v1120)
end
local v1122 = v1119()
local v1123, v1124 = false, false
local v429
v429 = v44.v239({ v90 = v213, v189 = 90, v222 = v4("return '\\v382\\v526'")(), v238 = function()
if v1123 or v1124 then return end
v1123 = true
v429.v197 = v4("return '\\v97\\v675\\v382\\v383\\v50\\v676\\v137\\v287\\v287\\v287'")()
v321.v330(function()
local v410, v411 = v28(function()
if v32(v1122) ~= v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() or not v1122:v263(v4("return '\\v286\\v21'")()) then
v1125(v4("return '\\v7\\v6\\v12\\v8\\v33\\v22\\v10\\v104\\v12\\v8\\v24\\v11\\v23\\v20\\v9\\v12\\v801\\v105\\v10\\v33\\v11\\v12\\v302\\v799\\v12\\v382\\v526\\v12\\v21\\v123\\v55\\v50\\v46\\v52\\v802'")())
end
local v1126, v1127 = v1128(v1122)
if not v1126 then v1125(v1127 or v4("return '\\v24\\v6\\v5\\v20\\v23\\v34\\v10\\v12\\v10\\v11\\v11\\v6\\v11'")()) end
v1126()
end)
v1123 = false
if v410 then
v1124 = true
v429.v197 = v4("return '\\v382\\v526\\v510\\v12\\v382\\v123\\v52\\v50\\v380\\v341'")()
v429.v190 = v44.v56.v67
v429.v201 = v58.v59(0, 0, 0)
else
v429.v197 = v4("return '\\v382\\v526\\v510\\v12\\v55\\v341\\v52\\v55\\v678'")()
v429.v190 = v44.v56.v74
v44.v315(v4("return '\\v382\\v526'")(), v198(v411), true)
v321.v322(1.5, function()
if not v1124 and v429.v102 then
v429.v197 = v4("return '\\v382\\v526'")(); v429.v190 = v44.v56.v65
end
end)
end
end)
end })
v429.v115 = v113.v96(0.5, -v44.v88 - 2, 0, v44.v87)
v429.v112 = v113.v96(0.5, 2, 0, 90)
local v1129 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v170)
v1129.v115 = v113.v114(180, 196)
v1129.v112 = v113.v114(0, 164)
v1129.v190 = v44.v56.v60
v1129.v173 = 0; v1129.v172 = true; v1129.v212 = false
v44.v120(v1129, 10); v44.v125(v1129)
local v1130 = v44.v256({ v90 = v1129, v188 = 0, v189 = 4, v186 = 20, v266 = true, v267 = 11,
v222 = v4("return '\\v46\\v55\\v50\\v380\\v382\\v52\\v341\\v12\\v21\\v341\\v55\\v380\\v341\\v55\\v12\\v123\\v675\\v383\\v341'")(), v269 = v79.v227.v1131 })
v1130.v115 = v113.v96(1, 0, 0, 20)
local v305 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v6\\v194'")(), v1129)
v305.v115 = v113.v114(134, 24); v305.v112 = v113.v114(8, 26)
v305.v190 = v44.v56.v57
v305.v201 = v44.v56.v71; v305.v173 = 0
v305.v80 = v44.v78; v305.v200 = 11
v305.v309 = false
v305.v227 = v79.v227.v228
v305.v306 = v4("return '\\v382\\v288\\v739\\v744\\v787\\v739\\v288\\v383\\v526\\v171'")()
v305.v308 = v44.v56.v72
v305.v197 = v35.v1084 or v4("return ''")()
v44.v120(v305, 6); v44.v125(v305)
do
local v722 = v95.v96(v4("return '\\v49\\v50\\v46\\v33\\v104\\v104\\v23\\v7\\v105'")(), v305)
v722.v108 = v101.v96(0, 6); v722.v109 = v101.v96(0, 6)
end
local v1132 = false
local v1133 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")(), v1129)
v1133.v115 = v305.v115; v1133.v112 = v305.v112
v1133.v191 = 1
v1133.v80 = v305.v80; v1133.v200 = v305.v200
v1133.v201 = v305.v201
v1133.v227 = v79.v227.v228
v1133.v197 = v4("return ''")()
do
local v722 = v95.v96(v4("return '\\v49\\v50\\v46\\v33\\v104\\v104\\v23\\v7\\v105'")(), v1133)
v722.v108 = v101.v96(0, 6); v722.v109 = v101.v96(0, 6)
end
local function v1134()
local v1135 = #v305.v197 > 0
if v1132 or not v1135 then
v305.v825 = 0
v1133.v212 = false
else
v305.v825 = 1
v1133.v212 = true
v1133.v197 = v220.v1136(v4("return '\\v788\\v14\\v789\\v288\\v787\\v288\\v288\\v790'")(), #v305.v197)
end
end
v305:v502(v4("return '\\v52\\v10\\v194\\v9'")()):v160(v1134)
v1134()
local v1137 = v44.v243({ v90 = v1129, v188 = 146, v189 = 26, v183 = 26, v186 = 24, v222 = v4("return '\\v788\\v14\\v789\\v739\\v171\\v1019\\v1019\\v739\\v790'")(), v244 = 13 })
v1137.v210:v160(function()
v1132 = not v1132
v1137.v190 = v1132 and v44.v56.v67 or v44.v56.v65
v1137.v201 = v1132 and v58.v59(0, 0, 0) or v44.v56.v71
v1134()
end)
v305.v1138:v160(function()
v35.v1084 = v305.v197
v775()
end)
local v204 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v1129)
v204.v115 = v113.v96(1, -16, 0, 1); v204.v112 = v113.v114(8, 58)
v204.v190 = v44.v56.v76; v204.v173 = 0
local v455 = v44.v256({ v90 = v1129, v188 = 0, v189 = 62, v186 = 20, v266 = true, v267 = 11,
v222 = v4("return '\\v382\\v526\\v12\\v21\\v123\\v55\\v50\\v46\\v52'")(), v269 = v79.v227.v1131 })
v455.v115 = v113.v96(1, 0, 0, 20)
local v1139 = v44.v304({ v90 = v1129, v188 = 8, v189 = 84, v186 = 72, v307 = v4("return '\\v20\\v33\\v8\\v9\\v10\\v12\\v47\\v6\\v14\\v11\\v12\\v8\\v24\\v11\\v23\\v20\\v9\\v12\\v685\\v12\\v128\\v10\\v47\\v12\\v13\\v10\\v11\\v10\\v287\\v287\\v287'")(),
v222 = v1122 })
v1139.v115 = v113.v114(164, 72)
v1139.v1140 = true; v1139.v1141 = true
v1139.v1142 = v79.v1142.v1143
v1139.v80 = v79.v80.v1144; v1139.v200 = 10
do
local v722 = v1139:v338(v4("return '\\v49\\v50\\v46\\v33\\v104\\v104\\v23\\v7\\v105'")())
if v722 then v722.v106 = v101.v96(0, 5); v722.v109 = v101.v96(0, 6) end
end
v44.v243({ v90 = v1129, v188 = 8, v189 = 162, v183 = 164, v186 = 24, v222 = v4("return '\\v21\\v382\\v380\\v341'")(), v244 = 11,
v238 = function()
local v1120 = v198(v1139.v197 or v4("return ''")())
if not v1120:v263(v4("return '\\v286\\v21'")()) then
v44.v315(v4("return '\\v382\\v526'")(), v4("return '\\v8\\v24\\v11\\v23\\v20\\v9\\v12\\v23\\v8\\v12\\v10\\v5\\v20\\v9\\v47'")(), true)
return
end
if v1121(v1120) then
v1122 = v1120
v44.v315(v4("return '\\v382\\v526'")(), v4("return '\\v8\\v33\\v22\\v10\\v104'")())
else
v44.v315(v4("return '\\v382\\v526'")(), v4("return '\\v8\\v33\\v22\\v10\\v12\\v10\\v11\\v11\\v6\\v11'")(), true)
end
end })
v44.v243({ v90 = v213, v188 = 148, v189 = 0, v183 = 24, v186 = v44.v87, v222 = v4("return '\\v593\\v1145\\v1146\\v1147\\v1148\\v1149'")(), v244 = 14,
v238 = function() v1129.v212 = not v1129.v212 end })
end)
if not v1079 then v1827(v4("return '\\v375\\v382\\v49\\v52\\v675\\v714\\v50\\v123\\v714\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1080)) end
end)
v333(function()
v321.v331(4)
local v1150, v1151 = v28(function()
local v1081 = v17:v18(v4("return '\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v1152, v1153 = v28(function() return v17:v18(v4("return '\\v341\\v194\\v20\\v10\\v11\\v23\\v10\\v7\\v24\\v10\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")()) end)
if not v1152 then v1153 = nil end
local v1154 = 5
local v1155 = 3
local v1156 = 3
local v1157 = 2
local v386 = false
local v1099 = false
local v1158 = false
local v1159 = 0
local v1160 = nil
local v1161 = 0
local v1162 = 0
local v1163
local v1164
local function v1165(v222, v316)
if v32(v35.v1116) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
v28(v35.v1116, v198(v222), v316 and true or false)
end
end
local function v1166(v1105)
v1105 = v198(v1105 or v4("return ''")())
return (v1105:v1167(v4("return '\\v375\\v286\\v8\\v788'")()'{}%[%]]", v4("return ''")()))
end
local function v1168()
if v538.v539() - v1162 < v1157 then return true end
v1162 = v538.v539()
return false
end
local function v1169(v1091, v1105)
v1158 = true
local v410, v411 = v28(function()
if v1164 then
v1164(v1081, v1091, v1105, v332.v138)
else
v1081:v1107(v1091, v1105, v332.v138)
end
end)
v1158 = false
return v410, v411
end
local function v1170(v1091, v1105)
if v1153 then
return v28(function()
return v1153:v1090({ v1091 = v1091, v1171 = v1105 })
end)
end
return v1169(v1091, v1105)
end
local function v1172(v1091, v1105)
v1091 = v291(v1091)
v1105 = v1166(v1105)
if not v1091 or v1091 == 0 then v1091 = v17.v1092 end
if v1105 == v4("return ''")() then v1165(v4("return '\\v676\\v6\\v12\\v526\\v6\\v15\\v50\\v104\\v12\\v105\\v23\\v22\\v10\\v7'")(), true); return false end
if v1105 == v1160 then return true end
v1160 = v1105
v1159 = v1159 + 1
local v693 = v1159
v321.v330(function()
for v1173 = 1, v1154 do
if v1159 ~= v693 then return end
local v1174 = v1156 - (v538.v539() - v1161)
if v1174 > 0 then v321.v331(v1174) end
if v1159 ~= v693 then return end
v1161 = v538.v539()
v1165((v4("return '\\v97\\v33\\v14\\v7\\v24\\v13\\v23\\v7\\v105\\v287\\v287\\v287\\v12\\v801\\v286\\v104\\v685\\v286\\v104\\v802'")()):v285(v1173, v1154), false)
local v410, v411 = v1170(v1091, v1105)
if v410 then v1165(v4("return '\\v985\\v14\\v10\\v14\\v10\\v104\\v12\\v685\\v12\\v34\\v33\\v14\\v7\\v24\\v13\\v23\\v7\\v105'")(), false); return end
v1827(v4("return '\\v375\\v526\\v6\\v23\\v7\\v985\\v14\\v10\\v14\\v10\\v376\\v12\\v33\\v9\\v9\\v10\\v5\\v20\\v9\\v12'")() .. v1173 .. v4("return '\\v12\\v289\\v33\\v23\\v34\\v10\\v104\\v510\\v12'")() .. v198(v411))
v1165(v198(v411), true)
v321.v331(v1155)
end
if v1159 ~= v693 then return end
v1165(v4("return '\\v137\\v33\\v22\\v10\\v12\\v14\\v20\\v531\\v12\\v53\\v33\\v23\\v9\\v23\\v7\\v105\\v12\\v7\\v10\\v194\\v9\\v12\\v23\\v104'")(), true)
v1160 = nil
end)
return true
end
v1081.v1175:v160(function(v261, v1176, v374)
v1827(v4("return '\\v375\\v526\\v6\\v23\\v7\\v985\\v14\\v10\\v14\\v10\\v376\\v12\\v9\\v10\\v34\\v10\\v20\\v6\\v11\\v9\\v12\\v289\\v33\\v23\\v34\\v10\\v104\\v510\\v12'")() .. v198(v1176) .. v4("return '\\v12\\v302\\v12'")() .. v198(v374))
v1165(v198(v1176) .. v4("return '\\v510\\v12'")() .. v198(v374), true)
end)
local function v1177()
if v1099 then return end
v1099 = true
if v1178 then
v1164 = v1178(
v1081.v1107,
v1179(function(v407, v1091, v1105, ...)
if v386 and not v1158 then v1172(v1091, v1105); return end
return v1164(v407, v1091, v1105, ...)
end)
)
end
if v1180 and v1181 then
v1163 = v1180(v17, v4("return '\\v664\\v664\\v7\\v33\\v5\\v10\\v24\\v33\\v34\\v34'")(), v1179(function(v407, ...)
local v1182 = v1181()
if v386 and not v1158 and v407 == v1081
and (v1182 == v4("return '\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9\\v52\\v6\\v46\\v34\\v33\\v24\\v10\\v50\\v7\\v8\\v9\\v33\\v7\\v24\\v10'")() or v1182 == v4("return '\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9\\v382\\v8\\v47\\v7\\v24'")()) then
local v1183 = { ... }
if v1182 == v4("return '\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9\\v52\\v6\\v46\\v34\\v33\\v24\\v10\\v50\\v7\\v8\\v9\\v33\\v7\\v24\\v10'")() then
v1172(v1183[1], v1183[2]); return
end
local v377 = v1183[3]
local v1105 = v377 and v377.v1184
if v1105 and v1105 ~= v4("return ''")() then v1172(v1183[1], v1105); return end
end
return v1163(v407, ...)
end))
end
end
v35.v1114 = false
local function v1185(v235)
v386 = v235 and true or false
v35.v1114 = v386
if v386 then
v1177()
else
v1159 = v1159 + 1; v1160 = nil
end
end
v35.v1186 = v1185
v35.v993 = function()
v1185(not v386); return v386 end
end)
if not v1150 then v1827(v4("return '\\v375\\v526\\v675\\v50\\v676\\v985\\v49\\v341\\v49\\v341\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1151)) end
end)
v327(function()
local v1187, v1188 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v335 = v332.v138
if v35.v1189 == nil then v35.v1189 = true end
local function v1190()
local v122 = v335.v530
if not v122 then return end
return v122:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")()) or v122:v141(v4("return '\\v49\\v20\\v20\\v10\\v11\\v52\\v6\\v11\\v8\\v6'")())
end
local function v1191(v1192)
local v860 = v1190()
if not v860 then return end
local v841 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
if not v841 then return end
local v1193, v1194 = nil, 40
for v261, v819 in v729(v841:v317()) do
local v410, v1195 = v28(function()
if v819:v318(v4("return '\\v509\\v6\\v104\\v10\\v34'")()) then
return v819.v528 and v819.v528.v112 or v819:v1196().v112
else
return v819.v112
end
end)
if v410 and v1195 then
local v1197 = (v860.v112 - v1195).v584
if v1197 < v1194 then
v1193 = v819; v1194 = v1197
end
end
end
if v1193 and v1193:v141(v4("return '\\v49\\v7\\v34\\v6\\v24\\v128'")()) then
local v246 = {}
for v261, v251 in v729(v1193.v1198:v317()) do
local v216 = v251:v318(v4("return '\\v509\\v6\\v104\\v10\\v34'")()) and v251:v1196().v112 or v251.v112
v485.v896(v246, { v1199 = v251, v119 = v216.v119 })
end
v485.v1200(v246, function(v320, v240) return v320.v119 < v240.v119 end)
if v246[v1192] then
for v261, v1201 in v729(v246[v1192].v1199:v491()) do
if v1201:v318(v4("return '\\v46\\v11\\v6\\v194\\v23\\v5\\v23\\v9\\v47\\v46\\v11\\v6\\v5\\v20\\v9'")()) then
v28(function() v1202(v1201) end)
end
end
end
end
end
local function v1203()
local v860 = v1190()
if not v860 then return 1 end
return (v860.v112.v119 < 12) and 1 or 2
end
v335:v599(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()):v160(function()
if not v35.v1189 then return end
if v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) ~= true then return end
local v860 = v335.v530 and v335.v530:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v860 then return end
local v290 = v1203()
v321.v330(function()
v321.v331(0.1)
v28(v1191, v290)
end)
end)
end)
if not v1187 then v1827(v4("return '\\v375\\v382\\v49\\v52\\v675\\v49\\v676\\v97\\v675\\v123\\v714\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1188)) end
end)
v327(function()
local v1204, v1205 = v28(function()
if v35.v1206 == nil then v35.v1206 = true end
local v1207 = {}
local function v1208()
local v1209 = v175:v141(v4("return '\\v52\\v6\\v6\\v34\\v8\\v382\\v104\\v104\\v8'")())
if not v1209 then return end
local v1210 = {}
for v261, v815 in v252(v1209:v317()) do
if v815:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) and v815.v146:v263(v4("return '\\v21\\v14\\v15\\v8\\v20\\v33\\v24\\v10\\v52\\v11\\v23\\v20\\v5\\v23\\v7\\v10'")()) then
v1210[v815] = true
if not v1207[v815] then
local v1211 = v815.v146:v263(v4("return '\\v21\\v14\\v15\\v8\\v20\\v33\\v24\\v10\\v52\\v11\\v23\\v20\\v5\\v23\\v7\\v10\\v801\\v287\\v303\\v802'")()) or v4("return '\\v49\\v7\\v128\\v7\\v6\\v53\\v7'")()
local v1212 = v95.v96(v4("return '\\v21\\v10\\v34\\v10\\v24\\v9\\v23\\v6\\v7\\v195\\v6\\v194'")(), v815)
v1212.v58 = v58.v59(220, 220, 220)
v1212.v1213 = 0.05
local v1214 = v95.v96(v4("return '\\v195\\v23\\v34\\v34\\v15\\v6\\v33\\v11\\v104\\v137\\v14\\v23'")(), v815)
v1214.v115 = v113.v96(0, 250, 0, 50)
v1214.v1215 = v532.v96(0, 2.5, 0)
v1214.v1216 = false
local v219 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")(), v1214)
v219.v115 = v113.v96(1, 0, 1, 0)
v219.v191 = 1
v219.v197 = v1211 .. v4("return '\\v934\\v8\\v12\\v21\\v14\\v15\\v8\\v20\\v33\\v24\\v10\\v12\\v509\\v23\\v7\\v10'")()
v219.v201 = v58.v59(220, 220, 220)
v219.v1217 = 0
v219.v80 = v79.v80.v83
v219.v200 = 16
v1207[v815] = { v1212 = v1212, v1214 = v1214 }
end
end
end
for v815, v39 in v729(v1207) do
if not v1210[v815] or not v815.v102 then
v28(function() v39.v1212:v142() end)
v28(function() v39.v1214:v142() end)
v1207[v815] = nil
end
end
end
local function v1218()
for v815, v39 in v729(v1207) do
v28(function() v39.v1212:v142() end)
v28(function() v39.v1214:v142() end)
v1207[v815] = nil
end
end
if v35.v1219 == nil then v35.v1219 = true end
local v1220 = v58.v59(255, 215, 0)
local function v1221()
local v841 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
if not v841 then return end
for v261, v819 in v252(v841:v317()) do
for v261, v831 in v252(v819:v491()) do
if v831.v146 == v4("return '\\v52\\v23\\v5\\v10\\v11\\v341\\v21\\v46'")() and v831:v318(v4("return '\\v195\\v23\\v34\\v34\\v15\\v6\\v33\\v11\\v104\\v137\\v14\\v23'")()) then
v28(function() v831:v142() end)
end
end
end
end
v35.v1221 = v1221
local function v1222()
local v841 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
if not v841 then return end
for v261, v819 in v252(v841:v317()) do
local v1223, v1224 = {}, v181.v432
for v261, v1103 in v252(v819:v491()) do
if v1103:v318(v4("return '\\v195\\v23\\v34\\v34\\v15\\v6\\v33\\v11\\v104\\v137\\v14\\v23'")()) and v1103:v141(v4("return '\\v55\\v10\\v5\\v33\\v23\\v7\\v23\\v7\\v105\\v52\\v23\\v5\\v10'")()) then
local v1225 = v1103.v1226 or v1103.v102
if v1225 and v1225:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) then
v1223[#v1223 + 1] = { v1103 = v1103, v1225 = v1225, v189 = v1225.v112.v119 }
if v1225.v112.v119 < v1224 then v1224 = v1225.v112.v119 end
end
end
end
for v261, v251 in v252(v1223) do
local v1225, v1103 = v251.v1225, v251.v1103
local v1227 = v1225:v141(v4("return '\\v52\\v23\\v5\\v10\\v11\\v341\\v21\\v46'")())
if v251.v189 <= v1224 + 4 then
local v1228 = v1103:v141(v4("return '\\v55\\v10\\v5\\v33\\v23\\v7\\v23\\v7\\v105\\v52\\v23\\v5\\v10'")())
if v1228 then
if not v1227 then
local v1214 = v95.v96(v4("return '\\v195\\v23\\v34\\v34\\v15\\v6\\v33\\v11\\v104\\v137\\v14\\v23'")())
v1214.v146 = v4("return '\\v52\\v23\\v5\\v10\\v11\\v341\\v21\\v46'")()
v1214.v1226 = v1225
v1214.v115 = v113.v96(0, 98, 0, 26)
v1214.v1216 = true
v1214.v1229 = v532.v96(0, 1.6, 0)
local v219 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")(), v1214)
v219.v115 = v113.v96(1, 0, 1, 0)
v219.v191 = 1
v219.v197 = v1228.v197
v219.v80 = v79.v80.v83
v219.v200 = 15
v219.v201 = v1220
v219.v1217 = 0
v219.v1230 = v58.v59(0, 0, 0)
v1214.v102 = v1225
else
local v265 = v1227:v338(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")())
if v265 then
v265.v197 = v1228.v197
if v265.v201 ~= v1220 then
v265.v201 = v1220
v265.v1217 = 0
end
end
end
end
elseif v1227 then
v28(function() v1227:v142() end)
end
end
end
end
v321.v330(function()
while true do
if not (v35.v947 or v35.v905) then
if v35.v1219 then v28(v1222) else v28(v1221) end
if v35.v1206 then v28(v1208) else v28(v1218) end
end
v321.v331(6)
end
end)
end)
if not v1204 then v1827(v4("return '\\v375\\v341\\v21\\v46\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1205)) end
end)
v333(function()
local v1231, v1232 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v335 = v332.v138
local v773 = v335:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
local v1233 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v1234 = v4("return '\\v11\\v33\\v7\\v104\\v6\\v5\\v8\\v9\\v11\\v23\\v7\\v105'")()
local v1235, v1236 = nil, false
v28(function() v332.v1237 = 0 end)
local function v1238(v134)
if v32(v134) ~= v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() or v134 == v4("return ''")() then return nil end
local v1239 = v35.v1239
if not v1239 then return nil end
local v410, v121 = v28(function() return v1239:v1240(v134) end)
if v410 and v842(v121) == v4("return '\\v50\\v7\\v8\\v9\\v33\\v7\\v24\\v10'")() and v121:v318(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")()) then return v121 end
return nil
end
local function v1241(v127)
if v32(v127) ~= v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() then return false end
local v1242 = v127:v892()
return (v1242:v730(v4("return '\\v33\\v24\\v9\\v23\\v22'")()) or v1242:v730(v4("return '\\v11\\v10\\v8\\v10\\v9'")()) or v1242:v730(v4("return '\\v11\\v10\\v8\\v20\\v33\\v53\\v7'")())
or v1242:v730(v4("return '\\v11\\v33\\v105\\v104\\v6\\v34\\v34'")()) or v1242:v730(v4("return '\\v15\\v33\\v34\\v34\\v6\\v6\\v7'")())) ~= nil
end
local function v1243(v284)
return v842(v284) == v4("return '\\v50\\v7\\v8\\v9\\v33\\v7\\v24\\v10'")() and v284:v318(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")())
and v32(v284.v146) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v284.v146:v263(v4("return '\\v1013\\v55\\v341\\v685\\v286\\v194'")()) ~= nil
end
local function v1244(v170)
local v1245 = v1246 or {}
local v1120
if v1245.v1247 then local v410, v127 = v28(v1245.v1247, v170, v4("return '\\v8'")()); if v410 and v32(v127) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() then v1120 = v127 end end
if (not v1120) and v1245.v1248 then local v410, v1247 = v28(v1245.v1248, v170); if v410 and v32(v1247) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v1120 = v1247.v1249 or v1247.v1250 end end
if not v1120 then
local v1251; v28(function() v1251 = v1252(v170) end)
if v32(v1251) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then local v1253; v28(function() v1253 = v1251.v1254 end); if v842(v1253) == v4("return '\\v50\\v7\\v8\\v9\\v33\\v7\\v24\\v10'")() then v1120 = v1253.v146 end end
end
if v32(v1120) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() then return v1120:v263(v4("return '\\v375\\v286\\v287\\v799\\v685\\v788\\v788\\v376\\v801\\v375\\v286\\v53\\v664\\v12\\v376\\v303\\v802\\v1014'")()) or v1120 end
return nil
end
local function v1255(v134)
if v32(v134) ~= v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() then return false end
return v134 == v4("return '\\v52\\v6\\v6\\v34\\v382\\v24\\v9\\v23\\v22\\v33\\v9\\v23\\v6\\v7\\v123\\v6\\v7\\v9\\v11\\v6\\v34\\v34\\v10\\v11'")() or v134:v730(v4("return '\\v52\\v6\\v6\\v34\\v382\\v24\\v9\\v23\\v22'")()) ~= nil
or v134:v730(v4("return '\\v382\\v24\\v9\\v23\\v22\\v33\\v9\\v23\\v6\\v7'")()) ~= nil or v134:v730(v4("return '\\v52\\v6\\v6\\v34\\v123\\v6\\v7\\v9\\v11\\v6\\v34\\v34\\v10\\v11'")()) ~= nil
end
local function v1256(v127)
return v32(v127) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and #v127 >= 2 and #v127 <= 60 and v127:v263(v4("return '\\v1013\\v375\\v286\\v53\\v664\\v685\\v376\\v303\\v1014'")()) ~= nil
end
local v1257 = -1e9
local function v1258(v1259)
local v1260 = v1238(v35.v1261)
if v1260 then v35.v1262 = v35.v1261; return v1260 end
if not v1263 then return nil end
if (not v1259) and (v538.v539() - v1257) < 5 then return nil end
v1257 = v538.v539()
local v1245 = v1246 or {}
local v1264, v1265 = v1245.v1266, v1245.v1267
local v1268
local v1269 = {}
v28(function()
local v1270 = v1263(true)
for v161 = 1, #v1270 do
local v170 = v1270[v161]
if v32(v170) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() and (not v1271 or not v1271(v170)) then
local v1120 = v1244(v170)
if v1255(v1120) then
if v1264 then
local v708; v28(function() v708 = v1264(v170) end)
if v32(v708) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
for v261, v122 in v729(v708) do
if v1256(v122) and v1241(v122) then v1269[v122] = true end
end
end
end
if v1265 and not v1268 then
local v776; v28(function() v776 = v1265(v170) end)
if v32(v776) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
for v261, v781 in v729(v776) do
if v1243(v781) then v1268 = v781; break end
if v32(v781) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
local v329 = 0
for v261, v1272 in v729(v781) do
if v1243(v1272) then v1268 = v1272; break end
v329 = v329 + 1; if v329 >= 200 then break end
end
if v1268 then break end
end
end
end
end
end
end
if (v161 % 2000) == 0 then v1233.v577:v325() end
end
end)
if v1268 then v35.v1262 = v1268.v146; return v1268 end
local v1273 = {}
for v1025 in v729(v1269) do v1273[#v1273 + 1] = v1025 end
v485.v1200(v1273)
for v261, v1025 in v252(v1273) do
local v121 = v1238(v1025)
if v121 then v35.v1262 = v1025; return v121 end
end
return nil
end
v321.v330(function()
local v1274 = 0
while not v1235 do
local v121 = v1258(true)
if v121 then v1235 = v121; break end
v1274 = v1274 + 1
v321.v331(v1274 < 8 and 3 or 30)
end
end)
local function v1275(v1276)
local v698 = v538.v539()
local v1277 = v291(v175.v1278) or -500
while v335.v530 == v1276 and (v538.v539() - v698) < 6 do
local v186 = v1276 and v1276:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v186 or not v186.v102 then break end
v28(function()
v186.v558 = false
v186.v527 = v527.v96(v186.v112.v116, v1277 - 60, v186.v112.v580)
v186.v524 = v532.v96(0, -400, 0)
end)
v321.v331()
end
end
local function v1279()
if v1236 then return end
local v1280 = v335
if not v1280 then return end
local v606 = v1280.v530
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v607 then return end
v1236 = true
v35.v1281 = v538.v539()
local v1282 = v35.v1283
v35.v1283 = true
v28(function() v607.v498 = true end)
v28(function() v607:v499(v79.v500.v501, true) end)
v28(function() v607.v503 = 0 end)
v321.v330(function()
local v1284 = false
local v419
v419 = v1280.v597:v160(function()
v1284 = true
if v419 then v419:v484() v419 = nil end
end)
local v698 = v538.v539()
while not v1284 and v538.v539() - v698 < 5 do v321.v331(0.05) end
if v419 then v419:v484() v419 = nil end
v35.v1283 = v1282
v1236 = false
end)
end
v35.v1285 = v1279
v35.v1286 = v1279
if v35.v1287 == nil then v35.v1287 = false end
local v1288 = 99999999
local v1289 = 0.15
local function v1290()
local v1291 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v606 = v335.v530
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
local v860 = v606 and (v606.v528 or v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")()))
if not v860 or not v607 or v607.v503 <= 0 then return end
v35.v695 = true
v28(function()
v607.v654 = false
v607.v653 = true
if v860.v558 then v860.v558 = false end
end)
local v778 = v532.v96(0, v1288, 0)
local v698 = v538.v539()
while v538.v539() - v698 < v1289 do
v606 = v335.v530
v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
v860 = v606 and (v606.v528 or v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")()))
if not v860 or not v607 or v607.v503 <= 0 then break end
if v860.v558 then v860.v558 = false end
v860.v524 = v778
v860.v1292 = v778
v1291.v577:v325()
end
v28(function()
if v607 and v607.v102 then
v607.v653 = false
v607:v589(v79.v500.v590)
end
end)
v35.v695 = false
end
v35.v988 = v1290
local v1293 = v95.v96(v4("return '\\v195\\v23\\v7\\v104\\v33\\v15\\v34\\v10\\v341\\v22\\v10\\v7\\v9'")())
v1293.v1294:v160(function()
if v35.v1287 then
v28(v1290)
else
v28(v1279)
end
end)
v321.v330(function()
for v261 = 1, 12 do
local v410 = v28(function()
v17:v18(v4("return '\\v21\\v9\\v33\\v11\\v9\\v10\\v11\\v137\\v14\\v23'")()):v1295(v4("return '\\v55\\v10\\v8\\v10\\v9\\v195\\v14\\v9\\v9\\v6\\v7\\v123\\v33\\v34\\v34\\v15\\v33\\v24\\v128'")(), v1293)
end)
if v410 then break end
v321.v331(1)
end
end)
local v1296 = 0
local function v1297(v1298)
if v1298 then
if v699() - v1296 < 20 then return end
v1296 = v699()
end
v1279()
end
v35.v1297 = v1297
if v35.v1299 == nil then v35.v1299 = true end
do
local v354 = v35.v36.v37(v4("return '\\v11\\v10\\v8\\v10\\v9'")())
if v32(v354.v1300) == v4("return '\\v15\\v6\\v6\\v34\\v10\\v33\\v7'")() then v35.v1299 = v354.v1300 end
end
v35.v1301 = function(v237)
v35.v1299 = v237 and true or false
local v354 = v35.v36.v37(v4("return '\\v11\\v10\\v8\\v10\\v9'")())
v354.v1300 = v35.v1299
v35.v36.v40()
end
v321.v330(function()
while true do
v321.v331(6)
if v35.v1299 and not (v35.v947 or v35.v905) then
v28(function()
for v261, v1103 in v252(v773:v491()) do
if v1103:v318(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")()) or v1103:v318(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")()) then
local v30 = v1103.v197
if v30 and v220.v730(v30, 'v1302 v4("return '\\v15\\v33\\v34\\v34\\v6\\v6\\v7'")() v237 v1303', 1, true) then
v1297(true)
break
end
end
end
end)
end
end
end)
end)
if not v1231 then v1827(v4("return '\\v375\\v55\\v341\\v21\\v341\\v52\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1232)) end
end)
v327(function()
local v1304, v1305 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v335 = v332.v138
local v1306 = v4("return '\\v46\\v34\\v6\\v9\\v195\\v10\\v33\\v5'")()
local v1307 = v4("return '\\v46\\v34\\v6\\v9\\v195\\v10\\v33\\v5\\v382\\v9\\v9\\v33\\v24\\v13\\v664\\v46\\v34\\v33\\v47\\v10\\v11'")()
local v1308 = v4("return '\\v46\\v34\\v6\\v9\\v195\\v10\\v33\\v5\\v382\\v9\\v9\\v33\\v24\\v13\\v664\\v46\\v34\\v6\\v9'")()
local v1309 = v58.v59(255, 255, 255)
if v35.v1310 == nil then v35.v1310 = true end
local v1311, v1312, v1313
local v1314, v1315
local function v1316()
local v186 = v175:v141(v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v195\\v10\\v33\\v5\\v19\\v6\\v34\\v104\\v10\\v11'")())
if not v186 or not v186:v318(v4("return '\\v171\\v6\\v34\\v104\\v10\\v11'")()) then
if v186 then v28(function() v186:v142() end) end
v186 = v95.v96(v4("return '\\v171\\v6\\v34\\v104\\v10\\v11'")())
v186.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v195\\v10\\v33\\v5\\v19\\v6\\v34\\v104\\v10\\v11'")()
v186.v102 = v175
end
return v186
end
local function v1317()
if v1314 and v1314.v102 then return v1314 end
if v1314 then v28(function() v1314:v142() end) end
local v722 = v95.v96(v4("return '\\v46\\v33\\v11\\v9'")())
v722.v146 = v4("return '\\v46\\v34\\v6\\v9\\v195\\v10\\v33\\v5\\v382\\v7\\v24\\v13\\v6\\v11'")(); v722.v558 = true
v722.v534 = false; v722.v555 = false; v722.v556 = false
v722.v554 = 1; v722.v974 = false; v722.v115 = v532.v96(1, 1, 1)
v722.v102 = v1316()
v1314 = v722
return v722
end
local function v1318(v1319)
if not v1319 then return end
v1319.v1320 = true
v1319.v1321 = 1
v1319.v129 = v1322.v96(v1309)
v1319.v554 = v1323.v96(0)
v1319.v1324 = 0.45
v1319.v1325 = 0.45
v1319.v1326 = v79.v1326.v1327
v1319.v1328 = 0
v1319.v406 = true
end
local function v1329()
if v1311 then v28(function() v1311:v142() end) end
local v860 = v335.v530 and v335.v530:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v860 then
local v140 = v860:v141(v4("return '\\v46\\v34\\v6\\v9\\v195\\v10\\v33\\v5\\v137\\v34\\v6\\v53'")())
if v140 then v28(function() v140:v142() end) end
end
if v1312 then v28(function() v1312:v142() end) end
if v1313 then v28(function() v1313:v142() end) end
if v1314 then v28(function() v1314:v142() end) end
v1311, v1312, v1313, v1314, v1315 = nil, nil, nil, nil, nil
end
local v1330, v1331 = nil, 0
local function v1332()
local v841 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
if not v841 then return nil end
for v261, v819 in v252(v841:v317()) do
local v1333 = v819:v141(v4("return '\\v46\\v34\\v6\\v9\\v21\\v23\\v105\\v7'")())
if v1333 then
local v1334 = v1333:v141(v4("return '\\v678\\v6\\v14\\v11\\v195\\v33\\v8\\v10'")())
if v1334 and v1334:v318(v4("return '\\v195\\v23\\v34\\v34\\v15\\v6\\v33\\v11\\v104\\v137\\v14\\v23'")()) and v1334.v406 then return v819 end
local v145 = v1333:v705(v4("return '\\v21\\v14\\v11\\v289\\v33\\v24\\v10\\v137\\v14\\v23'")(), true)
if v145 then
local v256 = v145:v705(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")(), true)
if v256 and v256.v197 then
local v30 = v256.v197:v892()
if v30:v730(v335.v1335:v892(), 1, true)
or v30:v730(v335.v146:v892(), 1, true) then
return v819
end
end
end
end
end
return nil
end
local function v1336()
if v1330 and v1330.v102 and (v538.v539() - v1331) < 1.5 then
return v1330
end
v1330 = v1332()
v1331 = v538.v539()
return v1330
end
v35.v1337 = v1336
local function v1338(v819)
if not v819 then return nil end
local v1333 = v819:v141(v4("return '\\v46\\v34\\v6\\v9\\v21\\v23\\v105\\v7'")())
if v1333 then
if v1333:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) then return v1333 end
local v846 = v1333:v705(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")(), true)
if v846 then return v846 end
end
local v1339 = v819:v141(v4("return '\\v509\\v33\\v23\\v7\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v1339 and v1339:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) then return v1339 end
return v819:v705(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")())
end
local function v1340(v860, v1195)
if not v860 or not v860.v102 or not v1195 then return end
v1317()
v1314.v112 = v1195
if not v1312 or not v1312.v102 or v1312.v102 ~= v860 then
if v1312 then v28(function() v1312:v142() end) end
v1312 = v95.v96(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")())
v1312.v146 = v1307
v1312.v102 = v860
end
if not v1313 or not v1313.v102 or v1313.v102 ~= v1314 then
if v1313 then v28(function() v1313:v142() end) end
v1313 = v95.v96(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")())
v1313.v146 = v1308
v1313.v112 = v532.v96(0, 4, 0)
v1313.v102 = v1314
end
if not v1311 or not v1311.v102 then
if v1311 then v28(function() v1311:v142() end) end
local v1341 = v860:v141(v4("return '\\v46\\v34\\v6\\v9\\v195\\v10\\v33\\v5\\v137\\v34\\v6\\v53'")())
if v1341 then v28(function() v1341:v142() end) end
v1311 = v95.v96(v4("return '\\v195\\v10\\v33\\v5'")())
v1311.v146 = v1306
v1318(v1311)
v1311.v102 = v860
end
v1311.v517 = v1312
v1311.v519 = v1313
end
local v1097 = 10
v334.v577:v160(function()
if not v35.v1310 then
if v1311 or v1312 or v1313 or v1314 then v1329() end
return
end
local v606 = v335.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v860 then
if v1311 then v28(function() v1311:v142() end); v1311 = nil end
if v1312 then v28(function() v1312:v142() end); v1312 = nil end
return
end
v1097 = v1097 + 1
if v1097 >= 10 then
v1097 = 0
local v1342 = v1336()
if v1342 then
local v1343 = v1338(v1342)
if v1343 and v1343.v102 then
v1315 = v1343.v112
end
end
end
if v1315 then
v28(v1340, v860, v1315)
end
end)
v335.v597:v160(function()
v1311, v1312 = nil, nil
v1097 = 10
end)
v35.v1344 = function(v237)
v35.v1310 = (v237 == nil) and (not v35.v1310) or (v237 and true or false)
if not v35.v1310 then v1329() end
end
end)
if not v1304 then v1827(v4("return '\\v375\\v97\\v50\\v676\\v341\\v52\\v675\\v195\\v382\\v21\\v341\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1305)) end
end)
v333(function()
local v1345, v1346 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v1347 = v17:v18(v4("return '\\v97\\v23\\v105\\v13\\v9\\v23\\v7\\v105'")())
local v138 = v332.v138
if v35.v1348 == nil then v35.v1348 = true end
local v1349 = {
v1350 = false,
v1351 = {},
v1352 = nil,
v1353 = false,
v1354 = { v1355 = true, v1356 = true, v1357 = true, v1358 = true },
v1359 = {
v1360 = true,
v1361 = true,
v1362 = true,
v1363 = true,
v1364 = true,
},
}
v1349.v1365 = function(v815)
if not v815 or not v815.v102 then return end
if v1349.v1354[v815.v146] then
v28(function() v815:v142() end)
return
end
if v1349.v1359[v815.v1366] then
v28(function() v815.v406 = false end)
end
end
v1349.v1367 = function()
for v261, v751 in v252(v1349.v1351) do
if v842(v751) == v4("return '\\v55\\v195\\v797\\v21\\v24\\v11\\v23\\v20\\v9\\v123\\v6\\v7\\v7\\v10\\v24\\v9\\v23\\v6\\v7'")() then v751:v484() end
end
v1349.v1351 = {}
end
v1349.v1368 = function()
if v1349.v1353 then return end
v321.v330(function()
local v1369 = v138:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v21\\v24\\v11\\v23\\v20\\v9\\v8'")(), 60)
local v1370 = v1369 and v1369:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v509\\v6\\v104\\v14\\v34\\v10'")(), 60)
if not v1370 then return end
local v1371
for v261 = 1, 300 do
local v410, v122 = v28(function() return v885(v1370):v886() end)
if v410 and v122 and v32(v122.v1372) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then v1371 = v122 break end
v321.v331(0.1)
end
if not v1371 or v1349.v1353 then return end
if not v1349.v1352 then v1349.v1352 = v1371.v1372 end
local function v1373(v407, v1374, v1375)
if v1349.v1352 then v1349.v1352(v407, v1374, v1375) end
end
v485.v896(v1349.v1351, v334.v577:v160(function()
if not v1349.v1350 or not v35.v1348 then return end
if v35.v947 then return end
if v1371.v1372 ~= v1373 then
v1371.v1372 = v1373
end
end))
v1371.v1372 = v1373
v1349.v1353 = true
end)
end
v1349.v1376 = function()
if not v1349.v1353 then return end
v28(function()
local v1377 = v138:v141(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v21\\v24\\v11\\v23\\v20\\v9\\v8'")())
local v884 = v1377 and v1377:v141(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v509\\v6\\v104\\v14\\v34\\v10'")())
if not v884 then return end
local v1371 = v885(v884):v886()
if v1371 and v1349.v1352 then
v1371.v1372 = v1349.v1352
v1349.v1353 = false
end
end)
end
v1349.v1378 = function()
v28(function()
local v1377 = v138:v141(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v21\\v24\\v11\\v23\\v20\\v9\\v8'")())
local v1379 = v1377 and v1377:v141(v4("return '\\v195\\v10\\v10'")(), true)
if v1379 then
local v1380 = v1379:v141(v4("return '\\v195\\v14\\v1381\\v1381\\v23\\v7\\v105'")())
if v1380 and v1380:v318(v4("return '\\v21\\v6\\v14\\v7\\v104'")()) then
v1380:v496()
v1380.v1382 = 0
end
end
end)
end
v1349.v887 = function()
if v1349.v1350 then return end
v1349.v1350 = true
v35.v1348 = true
for v261, v111 in v252(v1347:v491()) do v1349.v1365(v111) end
v485.v896(v1349.v1351, v1347.v834:v160(function(v815)
if not v1349.v1350 or not v35.v1348 then return end
v1349.v1365(v815)
end))
v1349.v1368()
v485.v896(v1349.v1351, v334.v577:v160(function()
if not v1349.v1350 or not v35.v1348 then return end
v1349.v1378()
end))
end
v1349.v1383 = function()
if not v1349.v1350 then return end
v1349.v1350 = false
v35.v1348 = false
v1349.v1376()
v1349.v1367()
end
v35.v1384 = v1349
v35.v1385 = function(v237)
if v237 then v1349.v887() else v1349.v1383() end
end
if v35.v1348 then v1349.v887() end
end)
if not v1345 then v1827(v4("return '\\v375\\v382\\v676\\v52\\v50\\v195\\v341\\v341\\v383\\v50\\v21\\v123\\v675\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1346)) end
end)
v333(function()
local v1386, v1387 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v854 = v17:v18(v4("return '\\v49\\v8\\v10\\v11\\v50\\v7\\v20\\v14\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v335 = v332.v138
local v773 = v335:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
local v772 = (v136 and v136()) or v17:v18(v4("return '\\v123\\v6\\v11\\v10\\v137\\v14\\v23'")()) or v773
local v1388, v1389, v1390 = 50, 120, 70
local v354 = v35.v36.v37(v4("return '\\v33\\v24\\v9\\v23\\v6\\v7\\v8'")())
if v35.v1060 == nil then v35.v1060 = v1390 end
if v35.v1391 == nil then v35.v1391 = true end
local v1001, v1002 = 240, 470
do
if v291(v354.v1392) then v35.v1060 = v181.v187(v291(v354.v1392), v1388, v1389) end
if v291(v354.v188) then v1001 = v291(v354.v188) end
if v291(v354.v189) then v1002 = v291(v354.v189) end
end
local function v775()
v354.v1392 = v35.v1060
v354.v188 = v1001; v354.v189 = v1002
v35.v36.v40()
end
local function v1393(v284)
v284 = v181.v187(v181.v290((v291(v284) or v1390) + 0.5), v1388, v1389)
v35.v1060 = v284
v28(function()
v354.v1392 = v284
local v1394 = v35.v36.v37(v4("return '\\v22\\v23\\v8\\v14\\v33\\v34'")())
v1394.v1392 = v284
v35.v36.v40()
end)
return v284
end
v35.v1061 = v1393
v1393(v35.v1060)
v334.v757:v160(function()
if not v35.v1391 then return end
local v668 = v175.v176
if v668 then
local v154 = v291(v35.v1060) or v1390
if v181.v264(v668.v1395 - v154) > 0.01 then
v668.v1395 = v154
end
end
end)
end)
if not v1386 then v1827(v4("return '\\v375\\v382\\v123\\v52\\v50\\v675\\v676\\v21\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1387)) end
end)
v327(function()
local v1396, v1397 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v335 = v332.v138
local v772 = (v136 and v136()) or v17:v18(v4("return '\\v123\\v6\\v11\\v10\\v137\\v14\\v23'")())
local v354 = v35.v36.v37(v4("return '\\v10\\v8\\v20'")())
if v35.v1398 == nil then v35.v1398 = true end
if v35.v1399 == nil then v35.v1399 = true end
do
if v32(v354.v864) == v4("return '\\v15\\v6\\v6\\v34\\v10\\v33\\v7'")() then v35.v1398 = v354.v864 end
if v32(v354.v1211) == v4("return '\\v15\\v6\\v6\\v34\\v10\\v33\\v7'")() then v35.v1399 = v354.v1211 end
end
local function v775()
v354.v864 = v35.v1398
v354.v1211 = v35.v1399
v35.v36.v40()
end
local function v1400(v216)
local v841 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
if not v841 then return nil end
local v1193, v1194 = nil, v181.v432
for v261, v819 in v252(v841:v317()) do
local v1195
if v819:v318(v4("return '\\v509\\v6\\v104\\v10\\v34'")()) then
v1195 = v819.v528 and v819.v528.v112 or v819:v1196().v112
else
v1195 = v819.v112
end
if v1195 then
local v1401 = v181.v1402((v216.v116 - v1195.v116)^2 + (v216.v580 - v1195.v580)^2)
if v1401 < v1194 then v1194 = v1401; v1193 = v819 end
end
end
if v1193 and v1194 < 72 then return v1193 end
return nil
end
local function v1403(v819)
if not v819 then return nil end
local v1333 = v819:v141(v4("return '\\v46\\v34\\v6\\v9\\v21\\v23\\v105\\v7'")())
local v1404 = v1333
and v1333:v141(v4("return '\\v21\\v14\\v11\\v289\\v33\\v24\\v10\\v137\\v14\\v23'")())
and v1333.v1405:v141(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
and v1333.v1405.v1406:v141(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")())
if v1404 then
local v1407 = v1404.v197
local v1408 = (v1407 and v1407:v263(v4("return '\\v1013\\v801\\v287\\v302\\v802\\v934'")())) or v1407
if v1408 and v1408 ~= v4("return ''")() then
for v261, v722 in v252(v332:v1409()) do
if (v722.v1335 == v1408) or (v722.v146 == v1408) then return v722 end
end
end
end
return nil
end
local v1410 = {}
local v1411 = { [v4("return '\\v195\\v6\\v6\\v105\\v23\\v10\\v12\\v195\\v6\\v5\\v15'")()]=true, [v4("return '\\v509\\v10\\v104\\v14\\v8\\v33\\v934\\v8\\v12\\v19\\v10\\v33\\v104'")()]=true, [v4("return '\\v195\\v6\\v104\\v47\\v12\\v21\\v53\\v33\\v20\\v12\\v46\\v6\\v9\\v23\\v6\\v7'")()]=true,
[v4("return '\\v97\\v33\\v8\\v10\\v11\\v12\\v123\\v33\\v20\\v10'")()]=true, [v4("return '\\v55\\v33\\v23\\v7\\v15\\v6\\v53\\v11\\v33\\v9\\v13\\v12\\v21\\v53\\v6\\v11\\v104'")()]=true, [v4("return '\\v137\\v14\\v5\\v5\\v47\\v12\\v195\\v10\\v33\\v11'")()]=true }
local function v1412(v722)
local v122 = v722.v530; if not v122 then return nil end
for v261, v824 in v252(v122:v317()) do if v824:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then return v824.v146 end end
return nil
end
local function v1413(v1280)
local v1214 = v95.v96(v4("return '\\v195\\v23\\v34\\v34\\v15\\v6\\v33\\v11\\v104\\v137\\v14\\v23'")())
v1214.v146 = v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v341\\v21\\v46\\v664'")() .. v198(v1280.v1414); v1214.v115 = v113.v96(0, 170, 0, 48)
v1214.v1229 = v532.v96(0, 2.8, 0); v1214.v1216 = true
v1214.v1415 = 0; v1214.v147 = false
local v1416 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")(), v1214); v1416.v115 = v113.v96(1, 0, 0, 18)
v1416.v191 = 1; v1416.v80 = v79.v80.v83; v1416.v200 = 14
v1416.v201 = v58.v59(255, 255, 255); v1416.v1217 = 0.4
v1416.v1230 = v58.v59(0, 0, 0); v1416.v197 = v1280.v146
local v1417 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")(), v1214); v1417.v146 = v4("return '\\v52\\v6\\v6\\v34\\v97\\v33\\v15\\v10\\v34'")()
v1417.v115 = v113.v96(1, 0, 0, 13); v1417.v112 = v113.v96(0, 0, 0, 18)
v1417.v191 = 1; v1417.v80 = v79.v80.v81; v1417.v200 = 11
v1417.v201 = v58.v59(100, 220, 255); v1417.v1217 = 0.4
v1417.v1230 = v58.v59(0, 0, 0); v1417.v197 = v1412(v1280) or v4("return ''")()
local v1418 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")(), v1214); v1418.v146 = v4("return '\\v21\\v9\\v10\\v33\\v34\\v97\\v33\\v15\\v10\\v34'")()
v1418.v115 = v113.v96(1, 0, 0, 13); v1418.v112 = v113.v96(0, 0, 0, 31)
v1418.v191 = 1; v1418.v80 = v79.v80.v83; v1418.v200 = 11
v1418.v201 = v58.v59(255, 60, 60); v1418.v1217 = 0.4
v1418.v1230 = v58.v59(0, 0, 0); v1418.v197 = v4("return ''")()
return v1214, v1416
end
local function v1419(v1280)
if v1280 == v335 then return end
local v860 = v1280.v530 and v1280.v530:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v860 then return end
local v607 = v1280.v530:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v607 then v607.v1420 = v79.v1421.v1422 end
local v1423 = v1280.v1414; local v262 = v1410[v1423]
if not v262 or not v262.v1214 or not v262.v1214.v102 then
if v262 and v262.v1214 then v28(function() v262.v1214:v142() end) end
local v1214, v1416 = v1413(v1280)
v1214.v1226 = v860; v1214.v102 = v860
v1410[v1423] = { v1214 = v1214, v1416 = v1416, v864 = v1280 }
elseif v262.v1214.v1226 ~= v860 then
v262.v1214.v1226 = v860; v262.v1214.v102 = v860
end
end
local function v1424()
for v1423, v262 in v729(v1410) do
if v262.v1214 then v28(v262.v1214.v142, v262.v1214) end
v1410[v1423] = nil
end
end
v35.v1425 = function(v237)
v35.v1398 = v237 and true or false
if not v35.v1398 then v1424() end
v775()
end
v321.v330(function()
while true do
v321.v331(6)
if v35.v947 or v35.v905 then v567 end
if v35.v1398 then
for v261, v1280 in v252(v332:v1409()) do
if v1280 ~= v335 then v28(v1419, v1280) end
end
for v261, v262 in v729(v1410) do
if v262.v1214 and v262.v1214.v102 then
v28(function()
local v1426 = v262.v1214:v141(v4("return '\\v52\\v6\\v6\\v34\\v97\\v33\\v15\\v10\\v34'")())
if v1426 then
local v1427 = v1412(v262.v864)
v1426.v197 = v1427 or v4("return ''")()
if v262.v1416 then
v262.v1416.v201 = (v1427 and v1411[v1427])
and v58.v59(255, 60, 60) or v58.v59(255, 255, 255)
end
end
end)
v28(function()
local v1428 = v262.v1214:v141(v4("return '\\v21\\v9\\v10\\v33\\v34\\v97\\v33\\v15\\v10\\v34'")())
if v1428 then
v1428.v197 = v262.v864:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) and v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105\\v287\\v287\\v287'")() or v4("return ''")()
end
end)
end
end
else
v1424()
end
end
end)
local v1429 = {}
local function v1430(v1431)
if not v1431 then return end
if v1431.v1432 then v28(function() v1431.v1432:v142() end) end
if v1431.v1214 then v28(function() v1431.v1214:v142() end) end
end
local function v1433()
for v1423, v1431 in v729(v1429) do v1430(v1431); v1429[v1423] = nil end
end
local function v1434()
local v1214 = v95.v96(v4("return '\\v195\\v23\\v34\\v34\\v15\\v6\\v33\\v11\\v104\\v137\\v14\\v23'")())
v1214.v146 = v4("return '\\v195\\v33\\v8\\v10\\v675\\v53\\v7\\v10\\v11\\v52\\v33\\v105'")(); v1214.v115 = v113.v96(0, 160, 0, 34)
v1214.v1229 = v532.v96(0, 3.6, 0); v1214.v1216 = true; v1214.v1415 = 0
local v219 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")(), v1214)
v219.v115 = v113.v1435(1, 1); v219.v191 = 1
v219.v80 = v79.v80.v85; v219.v200 = 18
v219.v201 = v58.v59(255, 60, 60)
v219.v1217 = 0; v219.v1230 = v58.v59(0, 0, 0)
v219.v197 = v4("return '\\v195\\v382\\v21\\v341\\v12\\v675\\v513\\v676\\v341\\v55'")()
return v1214
end
local function v1436(v1280)
for v1423, v1431 in v729(v1429) do
if not v1280 or v1423 ~= v1280.v1414 then v1430(v1431); v1429[v1423] = nil end
end
if not v1280 or not v1280.v530 then return end
local v1423 = v1280.v1414
local v1431 = v1429[v1423]; if not v1431 then v1431 = {}; v1429[v1423] = v1431 end
if not v1431.v1432 or not v1431.v1432.v102 then
if v1431.v1432 then v28(function() v1431.v1432:v142() end) end
local v1432 = v95.v96(v4("return '\\v19\\v23\\v105\\v13\\v34\\v23\\v105\\v13\\v9'")())
v1432.v146 = v4("return '\\v195\\v33\\v8\\v10\\v675\\v53\\v7\\v10\\v11\\v341\\v21\\v46'")()
v1432.v1437 = v58.v59(255, 0, 0); v1432.v1438 = 0.6
v1432.v1439 = v58.v59(255, 0, 0); v1432.v1440 = 0
v1432.v1441 = v79.v1442.v1216
v1432.v102 = v772
v1431.v1432 = v1432
end
if v1431.v1432.v1226 ~= v1280.v530 then v1431.v1432.v1226 = v1280.v530 end
if not v1431.v1214 or not v1431.v1214.v102 then
if v1431.v1214 then v28(function() v1431.v1214:v142() end) end
v1431.v1214 = v1434(); v1431.v1214.v102 = v772
end
local v1443 = v1280.v530:v141(v4("return '\\v19\\v10\\v33\\v104'")()) or v1280.v530:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v1443 and v1431.v1214.v1226 ~= v1443 then v1431.v1214.v1226 = v1443 end
end
local function v1444()
local v606 = v335.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v860 then v1436(nil); return end
local v819 = v1400(v860.v112)
local v1211 = v819 and v1403(v819)
if v1211 == v335 then v1211 = nil end
v1436(v1211)
end
v35.v1445 = function(v237)
v35.v1399 = v237 and true or false
if v35.v1399 then v28(v1444) else v1433() end
v775()
end
v35.v1446 = v1433
v321.v330(function()
while true do
v321.v331(6)
if v35.v1399 and not (v35.v947 or v35.v905) then v28(v1444)
elseif v1447(v1429) then v1433() end
end
end)
end)
if not v1396 then v1827(v4("return '\\v375\\v341\\v21\\v46\\v288\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1397)) end
end)
v333(function()
v321.v331(4)
local v1448, v1449 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v1450 = v17:v18(v4("return '\\v21\\v9\\v33\\v9\\v8'")())
local v335 = v332.v138
local v773 = v335:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
local v1451 = v95.v96(v4("return '\\v21\\v24\\v11\\v10\\v10\\v7\\v137\\v14\\v23'")())
v1451.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v513\\v33\\v9\\v10\\v11\\v5\\v33\\v11\\v128'")()
v1451.v147 = false
v1451.v151 = true
v1451.v148 = v79.v148.v1452
v1451.v150 = 999998
v28(function() if v1453 and v1453.v1454 then v1453.v1454(v1451) end end)
v1451.v102 = v773
local v1455 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v1455.v232 = v179.v96(0.5, 0)
v1455.v112 = v113.v96(0.5, 0, 0, 6)
v1455.v115 = v113.v96(0, 190, 0, 24)
v1455.v190 = v44.v56.v60
v1455.v191 = 0.15
v1455.v173 = 0
v1455.v102 = v1451
v44.v120(v1455, 8)
v44.v125(v1455).v554 = 0.35
local v241 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v1455)
v241.v115 = v113.v96(0, 3, 1, -8); v241.v112 = v113.v114(5, 4)
v241.v190 = v44.v56.v68; v241.v173 = 0
v44.v120(v241, 2)
local v256 = v44.v256({ v90 = v1455, v266 = true, v267 = 12,
v269 = v79.v227.v1131, v222 = "v1456:
v256.v115 = v113.v96(1, -18, 1, 0)
v256.v112 = v113.v96(0, 12, 0, 0)
v256.v1217 = 0.4
v256.v1230 = v58.v59(0, 0, 0)
local v1457, v1458, v1459 = 0, 0, 0
v334.v757:v160(function(v1460)
v1457 = v1457 + 1; v1458 = v1458 + v1460
if v1458 >= 0.5 then v1459 = v181.v290(v1457 / v1458 + 0.5); v1457 = 0; v1458 = 0 end
end)
v321.v330(function()
while v1455.v102 do
local v1461 = 0
v28(function() v1461 = v181.v290(v1450.v1462.v1463[v4("return '\\v383\\v33\\v9\\v33\\v12\\v46\\v23\\v7\\v105'")()]:v1464() + 0.5) end)
local v127 = v220.v285(v4("return '\\v171\\v46\\v21\\v510\\v12\\v286\\v104\\v12\\v12\\v1465\\v12\\v12\\v46\\v50\\v676\\v137\\v510\\v12\\v286\\v104\\v5\\v8'")(), v1459, v1461)
if v256.v197 ~= v127 then v256.v197 = v127 end
v321.v331(0.5)
end
end)
end)
if not v1448 then v1827(v4("return '\\v375\\v513\\v382\\v52\\v341\\v55\\v509\\v382\\v55\\v714\\v12\\v171\\v46\\v21\\v685\\v46\\v50\\v676\\v137\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1449)) end
end)
v333(function()
v321.v331(4)
local v1466, v1467 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v336 = v17:v18(v4("return '\\v513\\v6\\v11\\v128\\v8\\v20\\v33\\v24\\v10'")())
local v335 = v332.v138
local v773 = v335:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
local v1451 = v95.v96(v4("return '\\v21\\v24\\v11\\v10\\v10\\v7\\v137\\v14\\v23'")())
v1451.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v195\\v33\\v8\\v10\\v52\\v23\\v5\\v10\\v11'")()
v1451.v147 = false
v1451.v151 = true
v1451.v148 = v79.v148.v1452
v1451.v150 = 999998
v28(function() if v1453 and v1453.v1454 then v1453.v1454(v1451) end end)
v1451.v102 = v773
local v1455 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v1455.v232 = v179.v96(0.5, 0)
v1455.v112 = v113.v96(0.5, 0, 0, 54)
v1455.v115 = v113.v96(0, 120, 0, 52)
v1455.v191 = 1
v1455.v173 = 0
v1455.v212 = false
v1455.v102 = v1451
local v256 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")())
v256.v191 = 1
v256.v115 = v113.v96(1, 0, 1, 0)
v256.v112 = v113.v96(0, 0, 0, 0)
v256.v80 = v44.v84
v256.v200 = 38
v256.v201 = v44.v56.v71
v256.v1217 = 0.5
v256.v1230 = v58.v59(0, 0, 0)
v256.v227 = v79.v227.v1131
v256.v197 = "
v256.v102 = v1455
local function v1468(v216)
local v841 = v336:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
if not v841 then return nil end
local v1469, v1470 = nil, 80 * 80
for v261, v819 in v252(v841:v317()) do
local v1471
if v819:v318(v4("return '\\v509\\v6\\v104\\v10\\v34'")()) then
v1471 = v819.v528 and v819.v528.v112 or v819:v1196().v112
elseif v819:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) then
v1471 = v819.v112
end
if v1471 then
local v1472, v1473 = v216.v116 - v1471.v116, v216.v580 - v1471.v580
local v1474 = v1472 * v1472 + v1473 * v1473
if v1474 < v1470 then v1470 = v1474; v1469 = v819 end
end
end
return v1469
end
local function v1475(v819)
local v1476, v1477 = v181.v432, nil
for v261, v1103 in v252(v819:v491()) do
if v1103:v318(v4("return '\\v195\\v23\\v34\\v34\\v15\\v6\\v33\\v11\\v104\\v137\\v14\\v23'")()) then
local v1228 = v1103:v141(v4("return '\\v55\\v10\\v5\\v33\\v23\\v7\\v23\\v7\\v105\\v52\\v23\\v5\\v10'")())
if v1228 then
local v1225 = v1103.v1226 or v1103.v102
local v189 = (v1225 and v1225:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")())) and v1225.v112.v119 or v181.v432
if v189 < v1476 then v1476 = v189; v1477 = v1228.v197 end
end
end
end
return v1477
end
v321.v330(function()
while v1451.v102 do
v321.v331(0.5)
if not v35.v947 then
local v606 = v335.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
local v819 = v860 and v1468(v860.v112)
local v255 = v819 and v1475(v819)
if v255 and v255 ~= v4("return ''")() then
if v256.v197 ~= v255 then v256.v197 = v255 end
if not v1455.v212 then v1455.v212 = true end
elseif v1455.v212 then
v1455.v212 = false
end
end
end
end)
end)
if not v1466 then v1827(v4("return '\\v375\\v195\\v382\\v21\\v341\\v12\\v52\\v50\\v509\\v341\\v55\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1467)) end
end)
if v35.v1283 == nil then v35.v1283 = false end
v333(function()
local v1478, v1479 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v335 = v332.v138
local v1480, v1481, v1482
local function v1483(v607)
v28(function() v607.v498 = false end)
v28(function() v607.v1484 = false end)
v28(function() v607:v499(v79.v500.v501, false) end)
v28(function() v607:v499(v79.v500.v881, false) end)
v28(function() v607:v499(v79.v500.v882, false) end)
v28(function() v607:v499(v79.v500.v880, false) end)
end
local function v1485(v607)
v28(function() v607.v503 = v607.v504 end)
v28(function() v607:v589(v79.v500.v650) end)
end
local function v1486()
local v606 = v335.v530
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v607 then return end
v1483(v607)
if v1480 then v28(function() v1480:v484() end) end
if v1481 then v28(function() v1481:v484() end) end
if v1482 then v28(function() v1482:v484() end) end
v1480 = v607:v502(v4("return '\\v19\\v10\\v33\\v34\\v9\\v13'")()):v160(function()
if v35.v1283 then return end
if v607.v503 <= 0 then v1485(v607) end
end)
v1481 = v607.v762:v160(function()
if v35.v1283 then return end
v1485(v607)
end)
local v1487 = 0
v1482 = v334.v577:v160(function()
if v35.v1283 or not v607 or not v607.v102 then return end
local v663 = v538.v539()
if v663 - v1487 >= 0.5 then v1487 = v663; v1483(v607) end
if v607.v503 <= 0 then v1485(v607) end
if v35.v1488 and v607.v503 < v607.v504 then
v28(function() v607.v503 = v607.v504 end)
end
local v235 = v607:v648()
if v235 == v79.v500.v501 or v235 == v79.v500.v881
or v235 == v79.v500.v882 then
v28(function() v607:v589(v79.v500.v650) end)
end
end)
end
v1486()
v335.v597:v160(function(v606)
local v607 = v606:v139(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")(), 5)
if v607 then v1483(v607) end
v321.v331(0.1)
v1486()
end)
end)
if not v1478 then v1827(v4("return '\\v375\\v382\\v676\\v52\\v50\\v302\\v383\\v50\\v341\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1479)) end
end)
v327(function()
local v1489, v1490 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v335 = v332.v138
local v1491, v1492 = {}, false
local function v1493()
v1492 = false
for v261, v122 in v252(v1491) do
if v842(v122) == v4("return '\\v55\\v195\\v797\\v21\\v24\\v11\\v23\\v20\\v9\\v123\\v6\\v7\\v7\\v10\\v24\\v9\\v23\\v6\\v7'")() then v122:v484() end
end
v1491 = {}
end
local function v1494()
v1492 = true
local v758 = v335.v530; if not v758 then return end
local v704 = v758:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
for v261, v824 in v729(v175.v176:v317()) do
if v824.v146 == v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")() then v704 = v824; break end
end
if not v704 then return end
v485.v896(v1491, v334.v1495:v160(function()
if not v1492 then return end
for v261, v722 in v252(v332:v1409()) do
if v722 ~= v335 and v722.v530 then
for v261, v1130 in v252(v722.v530:v317()) do
if v1130:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) then v1130.v534 = false end
end
end
end
end))
local v1496 = v1497.v1498(function()
if v35.v388 then v704.v527 = v704.v527 * v527.v96(0, 3, 0) end
while v1492 do
v334.v577:v325(); if not v704 or not v704.v102 then break end
local v284 = v704.v1292; v704.v1292 = v284 * 10000 + v532.v96(0, 10000, 0)
v334.v757:v325(); if v704 then v704.v1292 = v284 end
v334.v1495:v325(); if v704 then v704.v1292 = v284 + v532.v96(0, 0.1, 0) end
end
end)
v1497.v1499(v1496); v485.v896(v1491, v1496)
end
v35.v989 = function()
if v1492 then return end
v1494()
v321.v322(0.4, v1493)
end
v35.v991 = function()
v28(function() v17:v1094() end)
v28(function() v335:v1095(v4("return ''")()) end)
end
end)
if not v1489 then v1827(v4("return '\\v375\\v383\\v55\\v675\\v46\\v685\\v714\\v50\\v123\\v714\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1490)) end
end)
v333(function()
v321.v331(4)
local v1500, v1501 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v863 = v17:v18(v4("return '\\v55\\v10\\v20\\v34\\v23\\v24\\v33\\v9\\v10\\v104\\v21\\v9\\v6\\v11\\v33\\v105\\v10'")())
local v336 = v175
local v138 = v332.v138
if v35.v1005 == nil then v35.v1005 = 60 end
if v35.v1004 == nil then v35.v1004 = 150 end
local v339 = v363({
v1502 = false, v1503 = 17, v1082 = false, v1504 = {},
}, { v364 = function(v261, v1505)
if v1505 == v4("return '\\v382\\v14\\v9\\v6\\v195\\v14\\v47\\v55\\v33\\v7\\v105\\v10'")() then return v291(v35.v1005) or 60 end
return nil
end })
local function v867() end
local function v866() end
local function v1506() end
local v1507 = { v1508 = {} }
local function v1509(v328) return v328 end
local function v1510()
if v35.v1096 then v28(v35.v1096)
elseif v35.v991 then v28(v35.v991) end
end
local v1511 = nil
local function v948() end
local v1512, v1513, v1514
local v1515
local function v1516()
local v1517 = false
v28(function()
local v1431 = v336:v141(v4("return '\\v797\\v23\\v382\\v14\\v9\\v6\\v195\\v14\\v47\\v55\\v23\\v7\\v105'")())
if v1431 then v1431:v142() end
end)
v1515 = function(v237)
if v237 ~= nil then
v1517 = v237
else
v1517 = not v1517
end
v339.v1502 = v1517
v28(v867)
v28(v866, v4("return '\\v382\\v14\\v9\\v6\\v12\\v195\\v14\\v47'")(), v1517)
if not v1517 then
v28(function() local v1431 = v336:v141(v4("return '\\v797\\v23\\v382\\v14\\v9\\v6\\v195\\v14\\v47\\v55\\v23\\v7\\v105'")()); if v1431 then v1431:v142() end end)
end
v28(v1506, v4("return '\\v382\\v49\\v52\\v675\\v12\\v195\\v49\\v678'")(), v1517 and v4("return '\\v341\\v676\\v382\\v195\\v97\\v341\\v383'")() or v4("return '\\v383\\v50\\v21\\v382\\v195\\v97\\v341\\v383'")())
if v35.v1518 then
v28(v35.v1518, v1517)
end
end
local v1519 = {
v1520 = true, v1521 = true, v1522 = true, v1523 = true,
v1524 = true, v1525 = true, v1526 = true, v1527 = true,
v1528 = true, v1529 = true, v1530 = true,
}
local function v1531(v1532)
if not v1532 then return v4("return '\\v195\\v11\\v33\\v23\\v7\\v11\\v6\\v9'")(), v4("return ''")() end
local v1533, v1534 = v4("return ''")(), v4("return ''")()
for v261, v1214 in v252(v1532:v491()) do
if v1214:v318(v4("return '\\v195\\v23\\v34\\v34\\v15\\v6\\v33\\v11\\v104\\v137\\v14\\v23'")()) then
for v261, v219 in v252(v1214:v491()) do
if v219:v318(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")()) and v219.v197 and v219.v197 ~= v4("return ''")() then
local v30 = v219.v197:v263(v4("return '\\v1013\\v286\\v8\\v1535\\v801\\v287\\v302\\v802\\v286\\v8\\v1535\\v1014'")())
local v1426 = v30:v892()
if v1519[v1426] then v567 end
if v30:v263(v4("return '\\v1013\\v286\\v1014\\v375\\v286\\v104\\v286\\v287\\v376\\v303\\v375\\v714\\v128\\v509\\v5\\v195\\v15\\v376\\v737\\v685\\v8\\v1014'")()) then
if v1534 == v4("return ''")() then v1534 = v30 end
v567
end
if v30:v263(v4("return '\\v1013\\v286\\v1014\\v375\\v286\\v104\\v286\\v287\\v376\\v303\\v375\\v714\\v128\\v509\\v5\\v195\\v15\\v376\\v737\\v1014'")()) then v567 end
if v30:v263(v4("return '\\v1013\\v375\\v286\\v104\\v286\\v287\\v376\\v303\\v375\\v714\\v128\\v509\\v5\\v195\\v15\\v376\\v737\\v1014'")()) then v567 end
if v1533 == v4("return ''")() and #v30 > 1 then v1533 = v30 end
end
end
end
end
if v1533 == v4("return ''")() then
v28(function()
local v1247 = v1512[v1532.v146]
if v1247 and v1247.v1335 then
v1533 = v1247.v1335
local v1536 = v1513:v1537(v1532.v146, nil, nil, nil)
local v1538 = v4("return '\\v1014'")() .. v1514:v1539(v1536) .. v4("return '\\v685\\v8'")()
v1534 = v1538
end
end)
end
if v1533 == v4("return ''")() then v1533 = v1532.v146 ~= v4("return ''")() and v1532.v146 or v4("return '\\v195\\v11\\v33\\v23\\v7\\v11\\v6\\v9'")() end
return v1533, v1534
end
local function v1540()
local v1541 = {}
for v261, v815 in v252(v336:v491()) do
if not (v815:v318(v4("return '\\v46\\v11\\v6\\v194\\v23\\v5\\v23\\v9\\v47\\v46\\v11\\v6\\v5\\v20\\v9'")()) and v815.v406) then v567 end
local v255 = v815.v1542 or v4("return ''")()
if not (v255 == v4("return '\\v46\\v14\\v11\\v24\\v13\\v33\\v8\\v10'")() or v255:v892():v730(v4("return '\\v20\\v14\\v11\\v24\\v13\\v33\\v8\\v10'")()) or v255:v892():v730(v4("return '\\v24\\v6\\v5\\v20\\v11\\v33\\v11'")())) then v567 end
local v846 = v815.v102
if not v846 then v567 end
local v1543 = (v846:v318(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")()) and v846.v102) or v846
if not (v1543 and v1543:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")())) then v567 end
v1541[#v1541 + 1] = { v1544 = v815, v846 = v1543, v1532 = v1543.v102 }
end
return v1541
end
v1507.v1508 = {}
local function v1545()
local v410, v1223 = v28(v1540)
if v410 and v1223 then
v1507.v1508 = v1223
end
end
v35.v1545 = v1545
local v1546 = nil
local function v1547()
if v1546 and v1546.v102 then return v1546 end
v28(function()
local v903 = v863:v141(v4("return '\\v46\\v33\\v24\\v128\\v33\\v105\\v10\\v8'")()) and v863.v1548:v141(v4("return '\\v676\\v10\\v9'")())
if not v903 then return end
local v1549 = {"v1550("return '\\v531\\v12'")()v1551("return '\\v531\\v12'")()v1552("return '\\v531\\v12'")()v1553("return '\\v531\\v12'")()v1554("return '\\v531\\v12'")()v1555"}
for v261, v284 in v252(v903:v317()) do
local v1556 = (v284.v146 or v4("return ''")()):v892()
for v261, v1098 in v252(v1549) do
if v1556:v730(v1098) then
v1546 = v284
return
end
end
end
end)
return v1546
end
local v1557 = v363({}, {v808 = v4("return '\\v128'")()})
local v1558 = v363({}, {v808 = v4("return '\\v128'")()})
local v1559 = 0.03
local function v1560(v1544)
if not v1544 or not v1544.v102 or not v1544.v406 then return end
local v663 = v538.v539()
local v1561 = v1557[v1544]
if v1561 and (v663 - v1561) < v1559 then return end
v1557[v1544] = v663
v28(function()
if v1202 then v1202(v1544) end
end)
if v35.v1562 then
if v1558[v1544] then return end
v1558[v1544] = true
v321.v330(function()
local v1563 = v1547()
if v1563 then
v28(function()
if v1563:v318(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v171\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")()) then
v1563:v1564(v1544.v102)
elseif v1563:v318(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")()) then
v1563:v1565(v1544.v102)
end
end)
end
v1558[v1544] = nil
end)
end
end
local v1566 = nil
local v1567 = false
local v1568 = { v4("return '\\v171\\v34\\v47\\v23\\v7\\v105\\v12\\v123\\v33\\v11\\v20\\v10\\v9'")(), v4("return '\\v123\\v33\\v11\\v20\\v10\\v9'")(), v4("return '\\v123\\v34\\v6\\v14\\v104'")(), v4("return '\\v513\\v23\\v9\\v24\\v13\\v934\\v8\\v12\\v195\\v11\\v6\\v6\\v5'")(), v4("return '\\v123\\v14\\v20\\v23\\v104\\v934\\v8\\v12\\v513\\v23\\v7\\v105\\v8'")(), v4("return '\\v21\\v33\\v7\\v9\\v33\\v934\\v8\\v12\\v21\\v34\\v10\\v23\\v105\\v13'")(), v4("return '\\v509\\v33\\v105\\v23\\v24\\v12\\v123\\v33\\v11\\v20\\v10\\v9'")(), v4("return '\\v513\\v33\\v22\\v10\\v11\\v23\\v104\\v10\\v11'")() }
local function v1569(v30)
if not (v30 and v30:v318(v4("return '\\v52\\v6\\v6\\v34'")())) then return false end
local v1570 = (v339.v1504 and v339.v1504.v1571) or v4("return ''")()
if v1570 ~= v4("return ''")() and v30.v146 == v1570 then return true end
local v1025 = v30.v146 or v4("return ''")()
for v261, v329 in v252(v1568) do if v1025 == v329 then return true end end
local v1556 = v1025:v892()
return v1556:v730(v4("return '\\v24\\v33\\v11\\v20\\v10\\v9'")()) ~= nil or v1556:v730(v4("return '\\v15\\v11\\v6\\v6\\v5'")()) ~= nil or v1556:v730(v4("return '\\v105\\v34\\v23\\v104\\v10\\v11'")()) ~= nil or v1556:v730(v4("return '\\v53\\v23\\v7\\v105\\v8'")()) ~= nil
end
local function v1572()
v28(function()
local v606 = v138.v530
local v943 = v138:v141(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128'")())
if not v606 or not v943 then return end
for v261, v30 in v252(v606:v317()) do
if v1569(v30) then v30.v102 = v943 end
end
end)
end
local function v1573()
v28(function()
local v606 = v138.v530
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v606 or not v607 then return end
for v261, v30 in v252(v606:v317()) do if v1569(v30) then return end end
local v943 = v138:v141(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128'")())
if v943 then
for v261, v30 in v252(v943:v317()) do
if v1569(v30) then v607:v945(v30); return end
end
end
end)
end
local function v1574()
if v35.v1575 == false then return end
v28(function()
local v606 = v138.v530
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v606 or not v607 then return end
for v261, v30 in v252(v606:v317()) do
if v30:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then return end
end
local v943 = v138:v141(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128'")())
if v943 then
for v261, v30 in v252(v943:v317()) do
if v1569(v30) then v607:v945(v30); return end
end
end
end)
end
local function v1576()
if v1566 then v1566:v484(); v1566 = nil end
if v35.v1575 == false then return end
v1573()
end
local function v1577()
if v1566 then v1566:v484(); v1566 = nil end
end
local v1578 = 6.0
local v1579 = 0.03
local v1580 = 17
local v1581 = nil
local v1582 = nil
local v1583 = nil
local v1584 = false
local v1585 = 2
local v1586 = nil
local v1587 = 0
local function v1588()
return v1582 and v1582.v102 and v1583 and v1583.v102
end
local function v1589()
return v1581 and v1581.v1544 and v1581.v1544.v102 and v1581.v1544.v406
end
local v1590 = nil
local function v1591(v860)
local v958 = v181.v187(v339.v1503 or 17, 5, 100)
local v1592 = 8000 + v958 * 300
local v1593 = v860.v1594
if not v1593 or v1593 <= 0 then v1593 = 14 end
local v1595 = 2 * v181.v1402(v1592 * v1593)
local v1596 = v1593 * 60000
if v1590 and v1590.v102 == v860 then
v1590.v1597 = v532.v96(v1596, v1596, v1596)
v1590.v1592 = v1592
v1590.v1595 = v1595
return v1590
end
if v1590 then v1590:v142() end
local v943 = v95.v96(v4("return '\\v195\\v6\\v104\\v47\\v46\\v6\\v8\\v23\\v9\\v23\\v6\\v7'")())
v943.v1597 = v532.v96(v1596, v1596, v1596)
v943.v1592 = v1592
v943.v1595 = v1595
v943.v112 = v860.v112
v943.v102 = v860
v1590 = v943
return v943
end
local function v1598()
if v1590 then v1590:v142(); v1590 = nil end
end
local v1599 = 220
v334.v581:v160(v1509(function()
if not v1517 then
v1598()
v1567 = false
return
end
local v606 = v138.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v860 then v1598(); return end
if v860.v558 then v860.v558 = false end
if v607 then
if v607.v653 then v607.v653 = false end
local v226 = v607:v648()
if v226 == v79.v500.v881 or v226 == v79.v500.v882 or v226 == v79.v500.v880 then
v28(function() v607:v589(v79.v500.v590) end)
end
end
if not v1588() then
if v1586 and (v538.v539() - v1587) < 0.7 then
local v943 = v1591(v860)
v943.v112 = v1586
local v1600 = v860.v524
if v1600.v584 > 250 then v860.v524 = v1600.v907 * 250 end
else
v1598()
end
v1567 = false
return
end
local v1601 = v532.v96(v1582.v112.v116, v1582.v112.v119 + v1585 + v1578, v1582.v112.v580)
v1586 = v1601
v1587 = v538.v539()
local v1197 = (v860.v112 - v1601).v584
if v1567 then
if v1197 < 10 then v1567 = false end
elseif v1197 > 30 then
v1567 = true
end
if v1567 then
v1598()
v1573()
local v39 = v1601 - v860.v112
if v39.v584 > 0.1 then v860.v524 = v39.v907 * v1599 end
v860.v1602 = v532.v96(0, 0, 0)
else
local v943 = v1591(v860)
v943.v112 = v1601
local v1600 = v860.v524
if v1600.v584 > 250 then v860.v524 = v1600.v907 * 250 end
end
end))
v321.v330(v1509(function()
while true do
if not v1517 then v321.v331(0.05); v567 end
if v1589() then v1560(v1581.v1544); v1584 = true end
v334.v577:v325()
end
end))
local v1603 = 0
v321.v330(function()
while true do
v321.v331(0.1)
if not v1517 then
v1581 = nil
v1582 = nil
v1583 = nil
v1584 = false
v1577()
v1598()
v567
end
v1574()
if v1582 or v1583 then
if v1588() then
v567
end
v28(v1545)
v1603 = v538.v539()
v1581 = nil
v1582 = nil
v1583 = nil
v1584 = false
end
if v538.v539() - v1603 > 0.35 then
v1603 = v538.v539()
v28(v1545)
end
local v606 = v138.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v860 then v567 end
local v1604 = v339.v1605 or v1580
local v1469, v1606 = nil, v181.v432
for v261, v262 in v252(v1507.v1508) do
if v262.v1544 and v262.v1544.v102 and v262.v1544.v406 and v262.v846 and v262.v846.v102 then
local v39 = (v860.v112 - v262.v846.v112).v584
if v39 <= v1604 and v39 < v1606 then
v1606 = v39
v1469 = v262
end
end
end
if v1469 then
v1581 = v1469
v1582 = v1469.v846
v1583 = v1469.v1532 or v1469.v846.v102
v1584 = false
v1585 = v181.v184(v1582.v115.v119 * 0.5, 3)
v28(function()
local v725 = v1582
for v261 = 1, 6 do
if v725 and v725:v318(v4("return '\\v509\\v6\\v104\\v10\\v34'")()) then break end
v725 = v725 and v725.v102
end
if v725 and v725:v318(v4("return '\\v509\\v6\\v104\\v10\\v34'")()) then
local v1607, v267 = v725:v1608()
local v1609 = (v1607.v112.v119 + v267.v119 * 0.5) - v1582.v112.v119
if v1609 > v1585 then v1585 = v1609 end
end
end)
if v1585 > 14 then v1585 = 14 end
v1506("v1610 v1611("return '\\v531\\v12'")()v1612")
v1576()
end
end
end)
v35.v1518 = function(v242)
if v242 then
if v35.v1545 then v28(v35.v1545) end
if v1511 and v1511.v386 then v28(v948, false) end
v1576()
else
v1577()
v1598()
end
end
end
v1516()
v35.v992 = function() if v1515 then v28(v1515) end end
v35.v1613 = function(v237) if v1515 then v28(v1515, v237) end end
local v1614 = v35.v1518
v35.v1518 = function(v242)
v35.v1615 = v242 and true or false
if v1614 then v28(v1614, v242) end
end
end)
if not v1500 then v1827(v4("return '\\v375\\v382\\v49\\v52\\v675\\v195\\v49\\v678\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1501)) end
end)
v333(function()
v321.v331(4)
local v1616, v1617 = v28(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v435 = v17:v18(v4("return '\\v49\\v8\\v10\\v11\\v50\\v7\\v20\\v14\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v1618 = v17:v18(v4("return '\\v52\\v53\\v10\\v10\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v1619 = v332.v138
local v1620 = v1619:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")(), 30)
if not v1620 then return end
if v35.v1621 then return end
v35.v1621 = true
local v1622 = nil
local v1623 = v79.v575.v1624
local v1625 = 0
local v1626 = 120
local v354 = v35.v36.v37(v4("return '\\v289\\v34\\v33\\v8\\v13\\v10\\v11'")())
local v1001 = v291(v354.v1001) or 460
local v1002 = v291(v354.v1002) or 120
local function v775()
v354.v1001 = v1001; v354.v1002 = v1002
v35.v36.v40()
end
local v386 = false
local v1627 = nil
local v1628 = false
local v1629 = true
local v1630 = nil
local v1631 = false
local v1632 = v4("return ''")()
local v1633 = {}
local v63 = v44.v56.v63
local v1634 = v44.v56.v67
local v68 = v58.v59(88, 140, 255)
local function v1400(v216)
local v841 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
if not v841 then return nil end
local v1469, v1606 = nil, v181.v432
for v261, v819 in v252(v841:v317()) do
local v1471
if v819:v318(v4("return '\\v509\\v6\\v104\\v10\\v34'")()) then
v1471 = (v819.v528 and v819.v528.v112) or v819:v1196().v112
else
v1471 = v819.v112
end
if v1471 then
local v39 = v181.v1402((v216.v116 - v1471.v116)^2 + (v216.v580 - v1471.v580)^2)
if v39 < v1606 then v1606 = v39; v1469 = v819 end
end
end
return (v1469 and v1606 < 72) and v1469 or nil
end
local function v1403(v819)
if not v819 then return nil end
local v1333 = v819:v141(v4("return '\\v46\\v34\\v6\\v9\\v21\\v23\\v105\\v7'")())
local v219 = v1333
and v1333:v141(v4("return '\\v21\\v14\\v11\\v289\\v33\\v24\\v10\\v137\\v14\\v23'")())
and v1333.v1405:v141(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
and v1333.v1405.v1406:v141(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")())
if v219 then
local v1635 = (v219.v197 and v219.v197:v263(v4("return '\\v1013\\v801\\v287\\v302\\v802\\v934'")())) or v219.v197
if v1635 and v1635 ~= v4("return ''")() then
for v261, v722 in v252(v332:v1409()) do
if v722.v1335 == v1635 or v722.v146 == v1635 then return v722 end
end
end
end
return nil
end
local function v1636()
local v606 = v1619.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v860 then return nil end
local v1211 = v1403(v1400(v860.v112))
return (v1211 ~= v1619) and v1211 or nil
end
local function v1637(v864)
local v122 = v864 and v864.v530
return v122 and v122:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
end
local function v1638(v1639)
local v1640, v1641 = nil, v181.v432
for v261, v864 in v252(v332:v1409()) do
if v864 ~= v1619 then
local v647 = v1637(v864)
if v647 then
local v1197 = (v647.v112 - v1639.v112).v584
if v1197 < v1641 then v1640, v1641 = v864, v1197 end
end
end
end
return v1640
end
local v772 = (v136 and v136()) or v17:v18(v4("return '\\v123\\v6\\v11\\v10\\v137\\v14\\v23'")()) or v1620
v28(function()
local v140 = v772:v141(v4("return '\\v171\\v34\\v33\\v8\\v13\\v10\\v11\\v49\\v50'")())
if v140 then v140:v142() end
end)
local v1451 = v95.v96(v4("return '\\v21\\v24\\v11\\v10\\v10\\v7\\v137\\v14\\v23'")())
v1451.v146 = v4("return '\\v171\\v34\\v33\\v8\\v13\\v10\\v11\\v49\\v50'")(); v1451.v147 = false
v1451.v148 = v79.v148.v149; v1451.v150 = 131
v28(function() v1451.v102 = v772 end)
if not v1451.v102 then v1451.v102 = v1620 end
local v1339, v213 = v44.v168({
v134 = v4("return '\\v509\\v33\\v23\\v7'")(), v199 = v4("return '\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v12\\v171\\v382\\v123\\v341\\v12\\v382\\v513\\v382\\v678'")(), v183 = 210, v186 = 132,
v188 = v1001, v189 = v1002, v90 = v1451,
v155 = function(v774)
v1001, v1002 = v774.v295.v116, v774.v295.v119
v775()
end,
})
local v1642, v1643, v1644, v1645, v1646
local v776 = {}
local function v1647(v189, v256, v37, v297)
local v240, v236
local function v778()
local v237 = v37()
v240.v197 = v256 .. (v237 and v4("return '\\v510\\v12\\v675\\v676'")() or v4("return '\\v510\\v12\\v675\\v171\\v171'")())
v236(v237)
end
v240, v236 = v44.v239({ v90 = v213, v189 = v189, v238 = function() v297(); v778() end })
v778(); v776[#v776 + 1] = v778
return v240
end
local function v1648() for v261, v781 in v252(v776) do v28(v781) end end
local function v1185(v235)
v386 = v235
v35.v1059 = v386
local v606 = v1619.v530
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v607 then v607.v1649 = not v386 end
v1648()
if v1642 then v1642() end
end
v35.v990 = function() v1185(not v386) end
local function v1650(v235)
v1631 = v235
if not v235 then
v1630 = nil
if v1643 then v1643() end
if v1642 then v1642() end
end
v1648()
end
v1647(0, v4("return '\\v171\\v33\\v24\\v10\\v12\\v382\\v53\\v33\\v47'")(),
function() return v386 end,
function() v1185(not v386) end)
v1647(30, v4("return '\\v195\\v382\\v21\\v341\\v12\\v675\\v513\\v676\\v341\\v55'")(),
function() return v1629 end,
function()
v1630 = nil
v1629 = true; v1628 = false; v1627 = nil
v1648()
if v1643 then v1643() end
if v1642 then v1642() end
end)
v1647(60, v4("return '\\v676\\v341\\v382\\v55\\v341\\v21\\v52'")(),
function() return v1628 end,
function()
v1630 = nil
v1629 = false; v1628 = true; v1627 = nil
v1648()
if v1643 then v1643() end
if v1642 then v1642() end
end)
function v1642() end
function v1643()
for v365, v239 in v729(v1633) do
local v1212 = (not v1628 and not v1629 and not v1630
and v365 == v1627)
v239.v190 = v1212 and v1634 or v63
end
end
function v1644()
v1643()
end
v435.v159:v160(function(v1024, v1048)
if v1048 then return end
if v1024.v575 == v1622 then v1185(not v386)
elseif v1024.v575 == v1623 then v1339.v212 = not v1339.v212 end
end)
v332.v851:v160(function() v321.v507(v1644) end)
v332.v1651:v160(function(v864)
if v864 == v1627 then v1627 = nil; v1629 = true end
if v864 == v1630 then v1630 = nil end
v321.v507(v1644); v321.v507(v1642)
end)
v1619.v597:v160(function()
v321.v331(0.2); v1185(v386)
end)
local v1652 = v58.v59(255, 170, 60)
local v1653 = v95.v96(v4("return '\\v19\\v23\\v105\\v13\\v34\\v23\\v105\\v13\\v9'")())
v1653.v146 = v4("return '\\v171\\v34\\v33\\v8\\v13\\v10\\v11\\v52\\v33\\v11\\v105\\v10\\v9\\v19\\v23\\v105\\v13\\v34\\v23\\v105\\v13\\v9'")()
v1653.v1438 = 0.6
v1653.v1440 = 0
v1653.v1441 = v79.v1442.v1216
v1653.v406 = false
v1653.v102 = v1451
function v1645(v1654)
local v606 = v1654 and v1654.v530
if v606 and (v386 or v1630) then
local v126 = (v1654 == v1630) and v1652 or v68
if v1653.v1226 ~= v606 then v1653.v1226 = v606 end
v1653.v1437 = v126
v1653.v1439 = v126
v1653.v406 = true
else
v1653.v406 = false
v1653.v1226 = nil
end
end
function v1646()
v1653.v1438 = 0.05
v1618:v206(v1653,
v207.v96(0.45, v79.v1655.v1656, v79.v1657.v1658),
{ v1438 = 0.6 }):v208()
end
local function v1659()
local v174 = v175.v176
if not v174 then return nil end
local v1660 = v435:v1661()
local v1469, v1606 = nil, v1626
for v261, v864 in v252(v332:v1409()) do
local v606 = v864 ~= v1619 and v864.v530
if v606 then
for v261, v1662 in v252({ v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")(), v4("return '\\v19\\v10\\v33\\v104'")() }) do
local v846 = v606:v141(v1662)
if v846 then
local v1663, v1664 = v174:v1665(v846.v112)
if v1664 then
local v39 = (v179.v96(v1663.v116, v1663.v119) - v1660).v584
if v39 < v1606 then v1469, v1606 = v864, v39 end
end
end
end
end
end
return v1469
end
local function v1666(v1639)
if v1630 and v1630.v102 then return v1630 end
if v1629 then return v1636() end
if not v1628 then return v1627 end
return v1638(v1639)
end
local function v1667(v1460)
local v1639 = v1637(v1619)
local v154 = v1639 and v1666(v1639) or v1630
v1645(v154)
if not v386 or not v1639 then return end
local v606 = v1619.v530
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v607 and v607.v1649 then v607.v1649 = false end
local v1668 = v1637(v154)
if not v1668 then return end
local v1669 = v532.v96(
v1668.v112.v116 - v1639.v112.v116,
0,
v1668.v112.v580 - v1639.v112.v580
)
if v1669.v584 < 0.05 then return end
local v1670 = v527.v1671(v1639.v112, v1639.v112 - v1669.v907)
if v1625 <= 0 then
v1639.v527 = v1670
else
v1639.v527 = v1639.v527:v1672(v1670, 1 - v181.v1673(-v1625 * v1460))
end
local v457 = v1639.v1602
if v457.v119 ~= 0 then
v1639.v1602 = v532.v96(v457.v116, 0, v457.v580)
end
end
v334.v757:v160(v1667)
v334.v577:v160(v1667)
v1644()
v1642()
v1185(false)
end)
if not v1616 then v1827(v4("return '\\v375\\v171\\v97\\v382\\v21\\v19\\v341\\v55\\v376\\v12\\v195\\v97\\v675\\v123\\v12\\v341\\v676\\v12\\v341\\v55\\v55\\v341\\v49\\v55\\v510\\v12'")() .. v198(v1617)) end
end)
local v1 = function() end
local v1827 = function() end
v35.v1674 = false
v35.v1675 = false
v35.v1615 = false
if v35.v1676 == nil then v35.v1676 = v4("return '\\v20\\v11\\v23\\v6\\v11\\v23\\v9\\v47'")() end
if not v17:v1677() then v17.v1678:v325() end
v35.v1679 = v35.v1679 or 0
if v32(v35.v1680) ~= v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v35.v1680 = {} end
if v32(v35.v1681) ~= v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v35.v1681 = {} end
v35.v1682 = v35.v1682 or 0
if v32(v35.v1683) ~= v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
v35.v1683 = {
"v1684("return '\\v531\\v12'")()v1685("return '\\v531\\v12'")()v1686("return '\\v531\\v12'")()v1687("return '\\v531\\v12'")()v1688("return '\\v531\\v12'")()v1689",
"v1690("return '\\v531\\v12'")()v1691("return '\\v531\\v12'")()v1692("return '\\v531\\v12'")()v1693("return '\\v531\\v12'")()v1694("return '\\v531\\v12'")()v1695",
"v1696("return '\\v531\\v12'")()v1697("return '\\v531\\v12'")()v1698",
}
end
if v32(v35.v1699) ~= v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
v35.v1699 = {}
for v161 = 1, #v35.v1683 do v35.v1699[v161] = v35.v1683[v161] end
end
if v1700 == nil then
local v1251 = v1252()
v1251[v4("return '\\v97\\v46\\v19\\v664\\v676\\v675\\v664'")() .. v4("return '\\v380\\v50\\v55\\v52\\v49\\v382\\v97\\v50\\v987\\v341'")()] = function(...) return ... end
v1251[v4("return '\\v97\\v46\\v19\\v664\\v526\\v50\\v52\\v664'")() .. v4("return '\\v509\\v382\\v797'")()] = function(...) return ... end
end
do
local v1701 = v17:v18(v4("return '\\v19\\v9\\v9\\v20\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v51 = v17:v18(v4("return '\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v1702, v1703
if v27 then
v28(function()
local v29 = v27(v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v52\\v46\\v287\\v798\\v8\\v6\\v7'")())
if v32(v29) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and #v29 > 0 then v1702 = v1701:v31(v29) end
end)
end
v28(function()
local v1704 = v51:v1705()
if v1704 and v1704.v1706 then v1703 = v1704.v1706 end
end)
local v1707 = {}
if v32(v1703) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then for v1505, v284 in v729(v1703) do v1707[v1505] = v284 end end
if v32(v1702) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then for v1505, v284 in v729(v1702) do v1707[v1505] = v284 end end
local v1708 = {
{ v1505 = v4("return '\\v9\\v20\\v380\\v10\\v34\\v6\\v24\\v23\\v9\\v47'")(), v1103 = v4("return '\\v52\\v46\\v380\\v10\\v34\\v6\\v24\\v23\\v9\\v47'")(), v30 = v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")(), v1709 = 80, v182 = 40, v184 = 1000 },
{ v1505 = v4("return '\\v24\\v34\\v23\\v5\\v15\\v21\\v20\\v10\\v10\\v104'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v123\\v34\\v23\\v5\\v15'")(), v30 = v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")(), v1709 = 160, v182 = 100, v184 = 250 },
{ v1505 = v4("return '\\v24\\v289\\v11\\v33\\v5\\v10\\v21\\v20\\v10\\v10\\v104'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v123\\v171\\v11\\v33\\v5\\v10\\v21\\v20\\v10\\v10\\v104'")(), v30 = v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")(), v1709 = 450, v182 = 100, v184 = 900 },
{ v1505 = v4("return '\\v53\\v33\\v34\\v128\\v21\\v20\\v10\\v10\\v104'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v513\\v33\\v34\\v128\\v21\\v20\\v10\\v10\\v104'")(), v30 = v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")(), v1709 = 20, v182 = 16, v184 = 27 },
{ v1505 = v4("return '\\v34\\v33\\v7\\v104\\v23\\v7\\v105\\v383\\v10\\v34\\v33\\v47'")(), v1103 = v4("return '\\v97\\v33\\v7\\v104\\v23\\v7\\v105\\v383\\v10\\v34\\v33\\v47'")(), v30 = v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")(), v1709 = 0.1, v182 = 0.05, v184 = 0.75 },
{ v1505 = v4("return '\\v24\\v34\\v6\\v8\\v10\\v21\\v20\\v10\\v10\\v104'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v123\\v34\\v6\\v8\\v10\\v21\\v20\\v10\\v10\\v104'")(), v30 = v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")(), v1709 = 80, v182 = 20, v184 = 400 },
{ v1505 = v4("return '\\v13\\v6\\v34\\v104\\v55\\v10\\v34\\v10\\v33\\v8\\v10'")(), v1103 = v4("return '\\v21\\v9\\v10\\v33\\v34\\v19\\v6\\v34\\v104\\v55\\v10\\v34\\v10\\v33\\v8\\v10\\v21\\v9\\v14\\v104\\v8'")(), v30 = v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")(), v1709 = 13, v182 = 0, v184 = 60 },
{ v1505 = v4("return '\\v9\\v20\\v383\\v10\\v34\\v33\\v47'")(), v1103 = v4("return '\\v664\\v8\\v9\\v20\\v664\\v9\\v20\\v383\\v10\\v34\\v33\\v47'")(), v30 = v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")(), v1709 = 0, v182 = 0, v184 = 10 },
{ v1505 = v4("return '\\v9\\v20\\v509\\v6\\v104\\v10'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v52\\v46\\v509\\v6\\v104\\v10'")(), v30 = v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")(), v1709 = v4("return '\\v289\\v34\\v33\\v8\\v13'")() },
{ v1505 = v4("return '\\v33\\v14\\v9\\v6\\v52\\v20'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v382\\v14\\v9\\v6\\v52\\v46'")(), v30 = v4("return '\\v15\\v6\\v6\\v34\\v10\\v33\\v7'")(), v1709 = true },
{ v1505 = v4("return '\\v9\\v20\\v714\\v10\\v47'")(), v1103 = v4("return '\\v664\\v8\\v9\\v20\\v664\\v9\\v20\\v714\\v10\\v47\\v676\\v33\\v5\\v10'")(), v30 = v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")(), v1709 = v4("return '\\v714\\v10\\v47\\v510\\v52'")() },
{ v1505 = v4("return '\\v7\\v10\\v33\\v11\\v10\\v8\\v9\\v714\\v10\\v47'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v676\\v10\\v33\\v11\\v10\\v8\\v9\\v714\\v10\\v47'")(), v30 = v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")(), v1709 = v4("return '\\v714\\v10\\v47\\v510\\v676'")() },
{ v1505 = v4("return '\\v20\\v11\\v23\\v6\\v11\\v23\\v9\\v47\\v21\\v6\\v14\\v7\\v104\\v50\\v383'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v46\\v11\\v23\\v6\\v11\\v23\\v9\\v47\\v21\\v6\\v14\\v7\\v104\\v50\\v383'")(), v30 = v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")(), v1709 = v4("return ''")() },
{ v1505 = v4("return '\\v24\\v33\\v11\\v20\\v10\\v9\\v52\\v6\\v6\\v34'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v123\\v33\\v11\\v20\\v10\\v9\\v52\\v6\\v6\\v34'")(), v30 = v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")(), v1709 = v4("return '\\v171\\v34\\v47\\v23\\v7\\v105\\v12\\v123\\v33\\v11\\v20\\v10\\v9'")() },
{ v1505 = v4("return '\\v23\\v7\\v22\\v23\\v8\\v382\\v14\\v9\\v6'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v50\\v7\\v22\\v23\\v8\\v382\\v14\\v9\\v6'")(), v30 = v4("return '\\v15\\v6\\v6\\v34\\v10\\v33\\v7'")(), v1710 = true },
{ v1505 = v4("return '\\v23\\v7\\v22\\v23\\v8\\v383\\v10\\v20\\v9\\v13'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v50\\v7\\v22\\v23\\v8\\v383\\v10\\v20\\v9\\v13'")(), v30 = v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")(), v1710 = true, v182 = 0, v184 = 10 },
{ v1505 = v4("return '\\v23\\v7\\v22\\v23\\v8\\v382\\v7\\v105\\v34\\v10'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v50\\v7\\v22\\v23\\v8\\v382\\v7\\v105\\v34\\v10'")(), v30 = v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")(), v1710 = true, v182 = 0, v184 = 360 },
{ v1505 = v4("return '\\v33\\v14\\v9\\v6\\v195\\v14\\v47'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v382\\v14\\v9\\v6\\v195\\v14\\v47'")(), v30 = v4("return '\\v15\\v6\\v6\\v34\\v10\\v33\\v7'")(), v1710 = true },
{ v1505 = v4("return '\\v33\\v14\\v9\\v6\\v195\\v14\\v47\\v55\\v33\\v7\\v105\\v10'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v382\\v14\\v9\\v6\\v195\\v14\\v47\\v55\\v33\\v7\\v105\\v10'")(), v30 = v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")(), v1710 = true, v182 = 5, v184 = 40 },
{ v1505 = v4("return '\\v33\\v14\\v9\\v6\\v714\\v23\\v24\\v128\\v675\\v7\\v21\\v9\\v10\\v33\\v34'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v382\\v14\\v9\\v6\\v714\\v23\\v24\\v128\\v675\\v7\\v21\\v9\\v10\\v33\\v34'")(), v30 = v4("return '\\v15\\v6\\v6\\v34\\v10\\v33\\v7'")(), v1710 = true },
{ v1505 = v4("return '\\v11\\v10\\v8\\v10\\v9\\v714\\v10\\v47'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v55\\v10\\v8\\v10\\v9\\v714\\v10\\v47\\v676\\v33\\v5\\v10'")(), v30 = v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")(), v1710 = true },
{ v1505 = v4("return '\\v24\\v34\\v6\\v7\\v10\\v714\\v10\\v47'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v123\\v34\\v6\\v7\\v10\\v714\\v10\\v47\\v676\\v33\\v5\\v10'")(), v30 = v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")(), v1710 = true },
{ v1505 = v4("return '\\v24\\v33\\v11\\v20\\v10\\v9\\v21\\v20\\v10\\v10\\v104\\v714\\v10\\v47'")(), v1103 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v123\\v33\\v11\\v20\\v10\\v9\\v21\\v20\\v10\\v10\\v104\\v714\\v10\\v47\\v676\\v33\\v5\\v10'")(), v30 = v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")(), v1710 = true },
}
v35.v1711 = v1708
v35.v1712 = v1707
local v1713 = (v32(v1702) == v4("return '\\v9\\v33\\v15\\v34\\v10'")()) and v1702 or {}
local v1714 = false
for v261, v1431 in v252(v1708) do
local v284 = v1707[v1431.v1505]
if v32(v284) == v1431.v30 then
if v1431.v30 == v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")() and v1431.v182 then v284 = v181.v187(v284, v1431.v182, v1431.v184) end
v35[v1431.v1103] = v284
elseif v1431.v1709 ~= nil then
v35[v1431.v1103] = v1431.v1709
v1707[v1431.v1505] = v1431.v1709
v1713[v1431.v1505] = v1431.v1709
v1714 = true
end
end
v35.v1715 = 80
v1707.v1716 = 80
v1713.v1716 = 80
v1714 = true
v35.v1715 = 80
v1707.v1716 = 80
v1713.v1716 = 80
v1714 = true
if v1714 and v41 then
v28(function() v41(v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v52\\v46\\v287\\v798\\v8\\v6\\v7'")(), v1701:v42(v1713)) end)
end
v35.v1676 = v4("return '\\v20\\v11\\v23\\v6\\v11\\v23\\v9\\v47'")()
v35.v1717 = false
if v32(v1707.v1718) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
local v1719 = {}
for v261, v284 in v252(v1707.v1718) do
if v32(v284) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v284 ~= v4("return ''")() then v1719[#v1719 + 1] = v284 end
end
if #v1719 > 0 then
local v1720 = v35.v1681
v485.v486(v1720)
for v161 = 1, #v1719 do v1720[v161] = v1719[v161] end
v35.v1679 = v35.v1679 + 1
end
end
if v32(v1707.v1721) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
local v39 = {}
for v261, v284 in v252(v1707.v1721) do
if v32(v284) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v284 ~= v4("return ''")() then v39[#v39 + 1] = v284 end
end
if #v39 > 0 then v35.v1680 = v39 end
end
if v32(v1707.v1722) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
local v1719 = {}
for v261, v284 in v252(v1707.v1722) do
if v32(v284) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v284 ~= v4("return ''")() then v1719[#v1719 + 1] = v284 end
end
if #v1719 > 0 then
local v1720 = v35.v1699
v485.v486(v1720)
for v161 = 1, #v1719 do v1720[v161] = v1719[v161] end
v35.v1682 = v35.v1682 + 1
end
end
if v32(v1707.v1723) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
local v39 = {}
for v261, v284 in v252(v1707.v1723) do
if v32(v284) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v284 ~= v4("return ''")() then v39[#v39 + 1] = v284 end
end
if #v39 > 0 then v35.v1683 = v39 end
end
if v32(v1707.v1001) == v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")() then v35.v1724 = v1707.v1001 end
if v32(v1707.v1002) == v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")() then v35.v1725 = v1707.v1002 end
if v32(v1707.v1726) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v35.v1727 = v1707.v1726 end
end
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v854 = v17:v18(v4("return '\\v49\\v8\\v10\\v11\\v50\\v7\\v20\\v14\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v1291 = v17:v18(v4("return '\\v55\\v10\\v20\\v34\\v23\\v24\\v33\\v9\\v10\\v104\\v21\\v9\\v6\\v11\\v33\\v105\\v10'")())
local v335 = v332.v138
if not v35.v43 then
local v44 = {}
local v45 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v48 = v17:v18(v4("return '\\v49\\v8\\v10\\v11\\v50\\v7\\v20\\v14\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v51 = v17:v18(v4("return '\\v52\\v53\\v10\\v10\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v54 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
v44.v56 = {
v57 = v58.v59(0, 0, 0),
v60 = v58.v59(8, 8, 8),
v63 = v58.v59(16, 16, 16),
v64 = v58.v59(28, 28, 28),
v65 = v58.v59(22, 22, 22),
v67 = v58.v59(255, 255, 255),
v68 = v58.v59(255, 255, 255),
v69 = v58.v59(180, 180, 180),
v70 = v58.v59(30, 30, 30),
v71 = v58.v59(245, 245, 245),
v72 = v58.v59(140, 140, 140),
v74 = v58.v59(220, 50, 60),
v76 = v58.v59(45, 45, 45),
}
v44.v78 = v79.v80.v81
v44.v82 = v79.v80.v83
v44.v84 = v79.v80.v85
v44.v86 = 44
v44.v87 = 26
v44.v88 = 8
function v44.v120(v111, v121)
local v122 = v95.v96(v4("return '\\v49\\v50\\v123\\v6\\v11\\v7\\v10\\v11'")()); v122.v124 = v101.v96(0, v121 or 8); v122.v102 = v111; return v122
end
function v44.v125(v111, v126, v30)
local v127 = v95.v96(v4("return '\\v49\\v50\\v21\\v9\\v11\\v6\\v128\\v10'")()); v127.v129 = v126 or v44.v56.v76; v127.v130 = v30 or 1
v127.v131 = v79.v131.v132; v127.v102 = v111; return v127
end
function v44.v133(v134, v135)
local v90 = (v136 and v136()) or v17:v18(v4("return '\\v123\\v6\\v11\\v10\\v137\\v14\\v23'")()) or v45.v138:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
v28(function()
local v140 = v90:v141(v134); if v140 then v140:v142() end
local v143 = v45.v138:v141(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
local v144 = v143 and v143:v141(v134); if v144 then v144:v142() end
end)
local v145 = v95.v96(v4("return '\\v21\\v24\\v11\\v10\\v10\\v7\\v137\\v14\\v23'")())
v145.v146 = v134; v145.v147 = false
v145.v148 = v79.v148.v149
v145.v150 = v135 or 999999
v145.v151 = true
v28(function() v145.v102 = v90 end)
if not v145.v102 then v145.v102 = v45.v138:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")()) end
return v145
end
function v44.v152(v153, v154, v155)
local v156, v157, v158
v153.v159:v160(function(v161)
if v161.v162 == v79.v162.v163 or v161.v162 == v79.v162.v164 then
v156 = true; v157 = v161.v112; v158 = v154.v112
end
end)
v153.v165:v160(function(v161)
if v161.v162 == v79.v162.v163 or v161.v162 == v79.v162.v164 then
if v156 and v155 then v28(v155, v154) end
v156 = false
end
end)
v48.v166:v160(function(v161)
if not v156 then return end
if v161.v162 == v79.v162.v167 or v161.v162 == v79.v162.v164 then
local v39 = v161.v112 - v157
v154.v112 = v113.v96(v158.v116.v117, v158.v116.v118 + v39.v116, v158.v119.v117, v158.v119.v118 + v39.v119)
end
end)
end
function v44.v168(v169)
local v170 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v170.v146 = v169.v134 or v4("return '\\v46\\v33\\v7\\v10\\v34'")(); v170.v172 = true; v170.v173 = 0
v170.v115 = v113.v114(v169.v183 or 260, v169.v186 or 300)
v170.v112 = v113.v114(v169.v188 or 200, v169.v189 or 200)
v170.v190 = v44.v56.v60
v170.v191 = 0
v44.v120(v170, 10); v44.v125(v170)
v170.v102 = v169.v90
local v30 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")(), v170)
v30.v115 = v113.v96(1, -48, 0, 42); v30.v112 = v113.v114(14, 0)
v30.v191 = 1
v30.v197 = v169.v199 or v4("return ''")(); v30.v80 = v44.v84; v30.v200 = 15
v30.v201 = v44.v56.v71; v30.v202 = false; v30.v172 = true
local v203 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v170)
v203.v115 = v113.v96(0, 46, 0, 3); v203.v112 = v113.v96(0, 14, 0, 38)
v203.v190 = v44.v56.v68; v203.v173 = 0
v44.v120(v203, 2)
if v169.v196 then
local v188 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")(), v170)
v188.v115 = v113.v114(32, 32); v188.v112 = v113.v96(1, -38, 0, 5)
v188.v190 = v44.v56.v65; v188.v197 = v4("return '\\v194'")(); v188.v80 = v44.v82; v188.v200 = 12
v188.v201 = v44.v56.v72; v188.v202 = false
v44.v120(v188, 6)
v188.v210:v160(function()
if v169.v211 then v169.v211() else v170.v212 = false end
end)
end
local v213 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v170)
v213.v146 = v4("return '\\v195\\v6\\v104\\v47'")(); v213.v191 = 1; v213.v173 = 0
v213.v112 = v113.v96(0, 0, 0, 48); v213.v115 = v113.v96(1, 0, 1, -48)
v44.v152(v30, v170, v169.v155)
return v170, v213, v30
end
function v44.v239(v169)
local v240 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")())
v240.v115 = v169.v215 or v113.v96(1, -2 * v44.v88, 0, v169.v186 or 42)
v240.v112 = v169.v216 or v113.v114(v44.v88, v169.v189 or 0)
v240.v190 = v169.v241 and v44.v56.v68 or v44.v56.v65
v240.v197 = v169.v222 or v4("return ''")(); v240.v80 = v44.v82; v240.v200 = 13
v240.v201 = v44.v56.v71; v240.v173 = 0; v240.v202 = false
v240.v172 = true; v240.v225 = true
v44.v120(v240, 9)
v44.v125(v240, v44.v56.v76, 1)
v240.v102 = v169.v90
local function v236(v237)
v240.v190 = v237 and v44.v56.v67 or v44.v56.v65
v240.v201 = v237 and v58.v59(0, 0, 0) or v44.v56.v71
end
if v169.v237 ~= nil then v236(v169.v237) end
v240.v205:v160(function() v51:v206(v240, v207.v96(0.08), { v191 = 0.15 }):v208() end)
v240.v209:v160(function() v51:v206(v240, v207.v96(0.08), { v191 = 0 }):v208() end)
if v169.v238 then v240.v210:v160(v169.v238) end
return v240, v236
end
function v44.v243(v169)
local v240 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")())
v240.v115 = v113.v114(v169.v183 or 36, v169.v186 or 32)
v240.v112 = v169.v216 or v113.v114(v169.v188 or 0, v169.v189 or 0)
v240.v190 = v44.v56.v65; v240.v197 = v169.v222 or v4("return ''")()
v240.v80 = v44.v82; v240.v200 = v169.v244 or 13
v240.v201 = v44.v56.v71; v240.v173 = 0; v240.v202 = false
v240.v172 = true; v240.v225 = true
v44.v120(v240, 8)
v44.v125(v240, v44.v56.v76, 1)
v240.v102 = v169.v90
if v169.v238 then v240.v210:v160(v169.v238) end
return v240
end
function v44.v256(v169)
local v265 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")())
v265.v191 = 1; v265.v173 = 0
v265.v115 = v169.v215 or v113.v96(1, -(v169.v183 and 0 or 2 * v44.v88), 0, v169.v186 or 18)
if v169.v183 then v265.v115 = v113.v114(v169.v183, v169.v186 or 18) end
v265.v112 = v169.v216 or v113.v114(v169.v188 or v44.v88, v169.v189 or 0)
v265.v197 = v169.v222 or v4("return ''")(); v265.v80 = v169.v266 and v44.v82 or v44.v78
v265.v200 = v169.v267 or 11
v265.v201 = v169.v126 or (v169.v268 and v44.v56.v72 or v44.v56.v71)
v265.v227 = v169.v269 or v79.v227.v228
v265.v229 = v79.v229.v230
v265.v102 = v169.v90
return v265
end
function v44.v224(v169)
local v121 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v121.v115 = v113.v96(1, -2 * v44.v88, 0, v169.v186 or v44.v86)
v121.v112 = v113.v114(v44.v88, v169.v189 or 0)
v121.v190 = v44.v56.v63; v121.v173 = 0
v44.v120(v121, 7)
local v226 = v44.v125(v121, v44.v56.v63, 1)
v121.v102 = v169.v90
local function v270(v237)
v121.v190 = v237 and v44.v56.v64 or v44.v56.v63
v226.v129 = v237 and v44.v56.v68 or v44.v56.v63
end
if v169.v271 then v270(true) end
return v121, v270
end
function v44.v272(v169)
local v127 = v95.v96(v4("return '\\v21\\v24\\v11\\v6\\v34\\v34\\v23\\v7\\v105\\v171\\v11\\v33\\v5\\v10'")())
v127.v190 = v44.v56.v57; v127.v173 = 0
v127.v112 = v113.v96(0, v44.v88 - 2, 0, v169.v189 or 0)
v127.v115 = v113.v96(1, -2 * (v44.v88 - 2), 1, -((v169.v189 or 0) + (v169.v273 or 6)))
v127.v274 = 6; v127.v275 = v44.v56.v68
v127.v1728 = 0.12
v127.v172 = true
v127.v1729 = v79.v1729.v119
v127.v1730 = v79.v1730.v1731
v127.v276 = v113.v96(0, 0, 0, 0)
v127.v277 = v79.v278.v119
v44.v120(v127, 8)
v127.v102 = v169.v90
return v127
end
function v44.v279(v169)
local v182, v184, v280 = v169.v182, v169.v184, v169.v280 or 1
local v224 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v224.v115 = v113.v96(1, -2 * v44.v88, 0, 42); v224.v112 = v113.v114(v44.v88, v169.v189 or 0)
v224.v191 = 1; v224.v173 = 0
v224.v102 = v169.v90
local v219 = v44.v256({ v90 = v224, v188 = 2, v189 = 0, v186 = 18, v266 = true, v267 = 11 })
v219.v115 = v113.v96(1, -80, 0, 18)
local v281 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")(), v224)
v281.v115 = v113.v96(1, -4, 0, 10); v281.v112 = v113.v114(2, 26)
v281.v190 = v44.v56.v70; v281.v197 = v4("return ''")(); v281.v202 = false
v281.v173 = 0; v281.v172 = true
v44.v120(v281, 5)
local v282 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v281)
v282.v115 = v113.v96(0, 0, 1, 0); v282.v190 = v44.v56.v68; v282.v173 = 0
v44.v120(v282, 5)
local v234 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v281)
v234.v115 = v113.v114(14, 14); v234.v232 = v179.v96(0.5, 0.5)
v234.v190 = v44.v56.v71; v234.v173 = 0
v44.v120(v234, 7)
local function v283(v284)
if v280 < 1 then return v220.v285(v4("return '\\v286\\v287\\v288\\v289'")(), v284) end
return v198(v181.v290(v284 + 0.5))
end
local function v259()
local v284 = v181.v187(v291(v169.v37()) or v182, v182, v184)
local v292 = (v284 - v182) / v181.v184(v184 - v182, 1e-6)
v282.v115 = v113.v96(v292, 0, 1, 0)
v234.v112 = v113.v96(v292, 0, 0.5, 0)
v219.v197 = v169.v256 .. v4("return '\\v12\\v12'")() .. v283(v284)
end
local function v293(v188, v294)
local v292 = v181.v187((v188 - v281.v295.v116) / v181.v184(v281.v296.v116, 1), 0, 1)
local v284 = v182 + (v184 - v182) * v292
v284 = v181.v187(v181.v290(v284 / v280 + 0.5) * v280, v182, v184)
v169.v297(v284); v259()
if v169.v298 then v169.v298(v284, v294) end
end
local v299 = false
v281.v159:v160(function(v161)
if v161.v162 == v79.v162.v163 or v161.v162 == v79.v162.v164 then
v299 = true; v293(v161.v112.v116, false)
end
end)
v48.v166:v160(function(v161)
if not v299 then return end
if v161.v162 == v79.v162.v167 or v161.v162 == v79.v162.v164 then
v293(v161.v112.v116, false)
end
end)
v48.v165:v160(function(v161)
if v161.v162 == v79.v162.v163 or v161.v162 == v79.v162.v164 then
if v299 then
v299 = false
local v284 = v291(v169.v37()) or v182
if v169.v298 then v169.v298(v284, true) end
end
end
end)
local function v300(v301)
local v284 = v181.v187((v291(v169.v37()) or v182) + v301 * v280, v182, v184)
v169.v297(v284); v259()
if v169.v298 then v169.v298(v284, true) end
end
v44.v243({ v90 = v224, v216 = v113.v96(1, -62, 0, 0), v183 = 28, v186 = 18, v222 = v4("return '\\v302'")(), v238 = function() v300(-1) end })
v44.v243({ v90 = v224, v216 = v113.v96(1, -30, 0, 0), v183 = 28, v186 = 18, v222 = v4("return '\\v303'")(), v238 = function() v300(1) end })
v259()
return v224, v259
end
function v44.v304(v169)
local v305 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v6\\v194'")())
v305.v115 = v169.v215 or v113.v96(1, -2 * v44.v88, 0, v169.v186 or 26)
v305.v112 = v169.v216 or v113.v114(v169.v188 or v44.v88, v169.v189 or 0)
v305.v190 = v44.v56.v57; v305.v173 = 0
v305.v80 = v44.v78; v305.v200 = 11; v305.v201 = v44.v56.v71
v305.v306 = v169.v307 or v4("return ''")(); v305.v308 = v44.v56.v72
v305.v197 = v169.v222 or v4("return ''")(); v305.v309 = false
v305.v227 = v79.v227.v228
v44.v120(v305, 7); v44.v125(v305)
local v103 = v95.v96(v4("return '\\v49\\v50\\v46\\v33\\v104\\v104\\v23\\v7\\v105'")(), v305); v103.v108 = v101.v96(0, 8)
v305.v102 = v169.v90
return v305
end
do
local v145, v214
local function v310()
if v145 and v145.v102 then return end
v145 = v44.v133(v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v676\\v6\\v9\\v23\\v289'")(), 1000000)
v214 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v145)
v214.v191 = 1; v214.v173 = 0
v214.v232 = v179.v96(1, 1)
v214.v112 = v113.v96(1, -16, 1, -16); v214.v115 = v113.v114(260, 300)
local v94 = v95.v96(v4("return '\\v49\\v50\\v97\\v23\\v8\\v9\\v97\\v33\\v47\\v6\\v14\\v9'")(), v214)
v94.v98 = v79.v98.v99
v94.v311 = v79.v311.v312
v94.v313 = v79.v313.v314
v94.v100 = v101.v96(0, 6)
end
local v110 = 0
function v44.v315(v199, v222, v316)
v310()
if #v214:v317() > 6 then
for v261, v122 in v252(v214:v317()) do
if v122:v318(v4("return '\\v171\\v11\\v33\\v5\\v10'")()) then v122:v142(); break end
end
end
v110 += 1
local v319 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v319.v115 = v113.v114(260, 46); v319.v190 = v44.v56.v60
v319.v173 = 0; v319.v99 = v110; v319.v191 = 1
v44.v120(v319, 8); v44.v125(v319, v316 and v44.v56.v74 or v44.v56.v76)
local v203 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v319)
v203.v115 = v113.v96(0, 3, 1, -12); v203.v112 = v113.v114(6, 6)
v203.v190 = v316 and v44.v56.v74 or v44.v56.v68; v203.v173 = 0
v44.v120(v203, 2)
local v320 = v44.v256({ v90 = v319, v188 = 16, v189 = 6, v186 = 16, v266 = true, v267 = 11, v222 = v198(v199 or v4("return ''")()) })
v320.v115 = v113.v96(1, -22, 0, 16)
local v240 = v44.v256({ v90 = v319, v188 = 16, v189 = 23, v186 = 16, v267 = 11, v268 = true, v222 = v198(v222 or v4("return ''")()) })
v240.v115 = v113.v96(1, -22, 0, 16)
v319.v102 = v214
v51:v206(v319, v207.v96(0.15), { v191 = 0 }):v208()
v321.v322(3, function()
if not v319.v102 then return end
local v323 = v51:v206(v319, v207.v96(0.2), { v191 = 1 })
v323:v208(); v323.v324:v325()
if v319.v102 then v319:v142() end
end)
end
end
v35.v43 = v44
end
local v44 = v35.v43
local v1732 = {
v1733 = true,
v1734 = true,
v1735 = true,
v1736 = true,
}
local function v1737(v1738)
if v32(v1738) ~= v4("return '\\v9\\v33\\v15\\v34\\v10'")() then return false end
local v725 = v1738.v1739
if v32(v725) ~= v4("return '\\v9\\v33\\v15\\v34\\v10'")() then return false end
return v1732[v725.v1740] == true
end
do
local v1741=v17:v18(v4("return '\\v55\\v10\\v20\\v34\\v23\\v24\\v33\\v9\\v10\\v104\\v21\\v9\\v6\\v11\\v33\\v105\\v10'")()):v139(v4("return '\\v46\\v33\\v24\\v128\\v33\\v105\\v10\\v8'")()):v139(v4("return '\\v676\\v10\\v9'")())
local v1742
local function v1743()
if v1742 then return v1742 end
local v410,v1744=v28(v885,v1741)
if v410 and v32(v1744)==v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v1742=v1744 end
return v1742
end
local v1745=v1246.v1267 or v1267
local v1746=v4("return '\\v1013\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v302\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v302\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v302\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v302\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v286\\v194\\v1014'")()
local v1747
local function v1748()
local v1239=v1743()
if not v1239 or not v1745 then return nil end
local v1749,v1223={},nil
local v1750=v17.v1106
local function v1751(v30,v356)
if v356>4 or v1223 or v1749[v30] then return end
v1749[v30]=true
for v261,v284 in v729(v30) do
if v1223 then return end
local v1752=v842(v284)
if v1752==v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and #v284==36 and v284~=v1750 and v284:v263(v1746) then
v1223=v284
return
elseif v1752==v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
v1751(v284,v356+1)
elseif v1752==v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
local v410,v781=v28(v1745,v284)
if v410 and v32(v781)==v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v1751(v781,v356+1) end
end
end
end
for v261,v1505 in v252({v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")(),v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v171\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")(),v4("return '\\v49\\v7\\v11\\v10\\v34\\v23\\v33\\v15\\v34\\v10\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")()}) do
local v170=v340(v1239,v1505)
if v32(v170)==v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
local v410,v781=v28(v1745,v170)
if v410 and v32(v781)==v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v1751(v781,0) end
end
if v1223 then break end
end
return v1223
end
local function v1753(v134)
local v1750=v17.v1106
local v1754,v250={},1
for v161=1,#v134 do
local v758=v134:v1755(v161)
if v758==0x2F then
v1754[#v1754+1]=v4("return '\\v685'")()
else
local v127=v1750:v1755(((v250-1)%36)+1)%95
v1754[#v1754+1]=v220.v606(((v758-0x20+v127)%95)+0x20)
v250=v250+1
end
end
return v485.v1756(v1754)
end
local v1757 do
local v1758=v1034
local v1035,v1759,v1760,v1761,v1762,v1763,v1764=v1758.v1035,v1758.v1759,v1758.v1760,v1758.v1761,v1758.v1762,v1758.v1763,v1758.v1764
local v1765={
0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,
0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,
0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,
0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,
0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,
0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,
0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,
0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}
local function v1766(v188) return v1035(v188,0xFFFFFFFF) end
local function v1767(v1768)
local v186={0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19}
local v1769=#v1768
v1768=v1768..v4("return '\\v788\\v739\\v288\\v740'")()
while #v1768%64~=56 do v1768=v1768..v4("return '\\v788\\v787'")() end
local v1770=v1769*8
local v1771={}
for v161=8,1,-1 do v1771[v161]=v220.v606(v1770%256) v1770=v181.v290(v1770/256) end
v1768=v1768..v485.v1756(v1771)
for v708=1,#v1768,64 do
local v183={}
for v161=0,15 do
local v320,v240,v122,v39=v220.v1755(v1768,v708+v161*4,v708+v161*4+3)
v183[v161]=v1759(v1764(v320,24),v1764(v240,16),v1764(v122,8),v39)
end
for v161=16,63 do
local v188=v183[v161-15]
local v1772=v1760(v1762(v188,7),v1762(v188,18),v1763(v188,3))
local v189=v183[v161-2]
local v1773=v1760(v1762(v189,17),v1762(v189,19),v1763(v189,10))
v183[v161]=v1766(v183[v161-16]+v1772+v183[v161-7]+v1773)
end
local v320,v240,v122,v39,v1431,v170,v1103,v1774=v186[1],v186[2],v186[3],v186[4],v186[5],v186[6],v186[7],v186[8]
for v161=0,63 do
local v1775=v1760(v1762(v1431,6),v1762(v1431,11),v1762(v1431,25))
local v758=v1760(v1035(v1431,v170),v1035(v1761(v1431),v1103))
local v1776=v1766(v1774+v1775+v758+v1765[v161+1]+v183[v161])
local v1777=v1760(v1762(v320,2),v1762(v320,13),v1762(v320,22))
local v1778=v1760(v1035(v320,v240),v1035(v320,v122),v1035(v240,v122))
local v1779=v1766(v1777+v1778)
v1774=v1103 v1103=v170 v170=v1431 v1431=v1766(v39+v1776) v39=v122 v122=v240 v240=v320 v320=v1766(v1776+v1779)
end
v186[1]=v1766(v186[1]+v320) v186[2]=v1766(v186[2]+v240) v186[3]=v1766(v186[3]+v122) v186[4]=v1766(v186[4]+v39)
v186[5]=v1766(v186[5]+v1431) v186[6]=v1766(v186[6]+v170) v186[7]=v1766(v186[7]+v1103) v186[8]=v1766(v186[8]+v1774)
end
local v1754={}
for v161=1,8 do
local v188=v186[v161]
v1754[v161]=v220.v606(v1035(v1763(v188,24),255),v1035(v1763(v188,16),255),v1035(v1763(v188,8),255),v1035(v188,255))
end
return v485.v1756(v1754)
end
local v1780={}
v1757=function(v127)
local v122=v1780[v127]
if v122 then return v122 end
local v410,v240=v28(v1767,v127)
if not v410 or v32(v240)~=v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() then return nil end
local v1781=(v240:v1167(v4("return '\\v287'")(),function(v758) return v220.v285(v4("return '\\v286\\v787\\v288\\v194'")(),v220.v1755(v758)) end))
v1780[v127]=v1781
return v1781
end
end
local function v1782(v134)
if not v1747 then return nil end
return v1757(v1753(v134)..v1747..v17.v1106)
end
v1747=v1748()
local v1783={}
local function v1784(v134,v1012)
v1012=(v1012==v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v171\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() and v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v171\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")())or(v1012==v4("return '\\v49\\v7\\v11\\v10\\v34\\v23\\v33\\v15\\v34\\v10\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")() and v4("return '\\v49\\v7\\v11\\v10\\v34\\v23\\v33\\v15\\v34\\v10\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")())v1785("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")()
if v32(v134)~=v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() or v134==v4("return ''")() then return nil end
local v1786=v134:v263(v4("return '\\v1013\\v55\\v375\\v341\\v171\\v376\\v685\\v801\\v287\\v303\\v802\\v1014'")())or v134:v263(v4("return '\\v1013\\v49\\v55\\v341\\v685\\v801\\v287\\v303\\v802\\v1014'")())or v134
local v1787=v1012..v4("return '\\v1465'")()..v1786
local v1788=v1783[v1787]
if v1788 and v1788.v102 then return v1788 end
v1783[v1787]=nil
if not v1747 then v1747=v1748() end
local v186=v1782(v1786)
if not v186 then return nil end
local v722=(v1012==v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v171\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() and v4("return '\\v55\\v171\\v685'")())or(v1012==v4("return '\\v49\\v7\\v11\\v10\\v34\\v23\\v33\\v15\\v34\\v10\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")() and v4("return '\\v49\\v55\\v341\\v685'")())v1785("return '\\v55\\v341\\v685'")()
local v111=v1741:v141(v722..v186)
if v111 then
v1783[v1787]=v111
return v111
end
return nil
end
v35.v1789={
v1240=function(v261,v134)return v1784(v134,v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")())end,
v1790=function(v261,v134)return v1784(v134,v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v171\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")())end,
v1791=function(v261,v134)return v1784(v134,v4("return '\\v49\\v7\\v11\\v10\\v34\\v23\\v33\\v15\\v34\\v10\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")())end,
}
v35.v1792=v1784
v35.v1793=v1784
v35.v1794=v1782
v35.v1795=function()return v1747 end
v35.v1796=function(v1182,v134) return v1784(v134,v1182) end
do
local v1797=v95.v96(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")())
local v1798=v1799(v1797.v1565)
v35.v1800=function(v134,...)
local v121=v1784(v134)
if not v121 then return false end
v1798(v121,...)
return true
end
end
v321.v330(function()
while true do
v321.v331(10)
if not(v1747 and v1784(v4("return '\\v49\\v8\\v10\\v50\\v9\\v10\\v5'")())) then
v1747=v1748()
v1783={}
end
end
end)
end
do
local v1801
local v1802
local v1803 = 0
local v1804 = true
local v1805 = 0.5
local function v1806()
if v1802 then return v1802 end
local v410, v122 = v28(function()
return v885(v17:v18(v4("return '\\v55\\v10\\v20\\v34\\v23\\v24\\v33\\v9\\v10\\v104\\v21\\v9\\v6\\v11\\v33\\v105\\v10'")())
:v139(v4("return '\\v46\\v33\\v24\\v128\\v33\\v105\\v10\\v8'")())
:v139(v4("return '\\v21\\v47\\v7\\v24\\v13\\v11\\v6\\v7\\v23\\v1381\\v10\\v11'")())
:v139(v4("return '\\v123\\v13\\v33\\v7\\v7\\v10\\v34'")()))
end)
if v410 and v32(v122) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v1802 = v122 end
return v1802
end
local function v1807()
local v1808 = v1806()
if not v1808 or v32(v1263) ~= v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
v35.v1809 = v1808 and v4("return '\\v105\\v10\\v9\\v105\\v24\\v12\\v14\\v7\\v33\\v22\\v33\\v23\\v34\\v33\\v15\\v34\\v10'")() or v4("return '\\v123\\v13\\v33\\v7\\v7\\v10\\v34\\v12\\v24\\v34\\v33\\v8\\v8\\v12\\v7\\v6\\v9\\v12\\v289\\v6\\v14\\v7\\v104'")()
return
end
v1803 = v538.v539()
v1804 = false
local v1810, v329 = {}, 0
local v1270 = v1263(true)
for v161 = 1, #v1270 do
local v284 = v1270[v161]
if v32(v284) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() and v1811(v284) == v1808 then
local v250 = v340(v284, v4("return '\\v50\\v7\\v104\\v10\\v194'")())
if v250 ~= nil then v1810[v250] = v284; v329 = v329 + 1 end
end
end
v1801 = v1810
v35.v1809 = v220.v285(v4("return '\\v13\\v10\\v33\\v20\\v12\\v23\\v104\\v10\\v7\\v9\\v23\\v9\\v47\\v12\\v302\\v12\\v286\\v104\\v12\\v24\\v13\\v33\\v7\\v7\\v10\\v34\\v8'")(), v329)
end
local function v1812()
if not v1801 then return true end
if v1804 then return true end
local v1813 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
if v1813 then
for v261, v722 in v252(v1813:v317()) do
if v1801[v722.v146] == nil then return true end
end
end
return false
end
do
local v1813 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
if v1813 then
v1813.v506:v160(function() v1804 = true end)
v1813.v1814:v160(function() v1804 = true end)
end
end
local function v1815()
if v1812() and (v538.v539() - v1803) > v1805 then v1807() end
return v1801
end
v35.v1816 = v1815
v35.v1817=function()return v1815()end
v35.v1818=function(v250)
local v30=v1815()
if not v30 or v250==nil then return nil end
local v410,v1819=v28(v340,v30,v250)
if v410 and v32(v1819)==v4("return '\\v9\\v33\\v15\\v34\\v10'")() then return v1819 end
local v1039,v1820=v28(function() return v30[v250] end)
if v1039 and v32(v1820)==v4("return '\\v9\\v33\\v15\\v34\\v10'")() then return v1820 end
return nil
end
v35.v1821=function(v758,v365)
if v32(v758)~=v4("return '\\v9\\v33\\v15\\v34\\v10'")() or v365==nil then return nil end
local v1822=v340(v758,v4("return '\\v123\\v33\\v24\\v13\\v10\\v52\\v33\\v15\\v34\\v10'")())
if v32(v1822)~=v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
local v1823,v1824=v28(function() return v758.v1825 end)
if v1823 and v32(v1824)==v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v1822=v1824 end
end
if v32(v1822)~=v4("return '\\v9\\v33\\v15\\v34\\v10'")() then return nil end
local v284=v340(v1822,v365)
if v284~=nil then return v284 end
local v1826,v1827=v28(function() return v1822[v365] end)
if v1826 then return v1827 end
return nil
end
v35.v1828=function(v1829)
local v122=v35.v1818(v1829)
if not v122 then return nil end
return v340(v122,v4("return '\\v123\\v33\\v24\\v13\\v10\\v52\\v33\\v15\\v34\\v10'")())
end
local v1830,v1831,v1832
local function v1833()
if v1830 then return true end
local v410=v28(function()
local v39=v17:v18(v4("return '\\v55\\v10\\v20\\v34\\v23\\v24\\v33\\v9\\v10\\v104\\v21\\v9\\v6\\v11\\v33\\v105\\v10'")()):v139(v4("return '\\v383\\v33\\v9\\v33\\v8'")())
v1830=v885(v39:v139(v4("return '\\v382\\v7\\v23\\v5\\v33\\v34\\v8'")()))
v1831=v885(v39:v139(v4("return '\\v509\\v14\\v9\\v33\\v9\\v23\\v6\\v7\\v8'")()))
v1832=v885(v39:v139(v4("return '\\v52\\v11\\v33\\v23\\v9\\v8'")()))
end)
return v410 and v1830~=nil
end
v35.v1834=function(v1835,v1836,v1837)
if not v1833() then return 0 end
local v1247=v1830[v1835]
if not v1247 or not v1247.v1838 then return 0 end
local v1839=1
if v1836 and v1836~=v4("return '\\v676\\v6\\v7\\v10'")() and v1836~=v4("return ''")() then
local v725=v1831[v1836]
if v725 and v725.v1840 then v1839=v1839+v725.v1840 end
end
if v32(v1837)==v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
for v261,v746 in v252(v1837)do
local v30=v1832[v746]
if v30 and v30.v1841 then v1839=v1839+v30.v1841 end
end
end
return v1247.v1838*v1839
end
v35.v1842=v363({v1537=function(v261,v1835,v1836,v1837)return v35.v1834(v1835,v1836,v1837)end},{
v364=function(v261,v1505)
local v410,v1843=v28(function()return v885(v17:v18(v4("return '\\v55\\v10\\v20\\v34\\v23\\v24\\v33\\v9\\v10\\v104\\v21\\v9\\v6\\v11\\v33\\v105\\v10'")()):v139(v4("return '\\v21\\v13\\v33\\v11\\v10\\v104'")()):v139(v4("return '\\v382\\v7\\v23\\v5\\v33\\v34\\v8'")()))end)
if v410 and v32(v1843)==v4("return '\\v9\\v33\\v15\\v34\\v10'")() then return v340(v1843,v1505) end
return nil
end})
v35.v1844=function(v1829)return v35.v1818(v1829)end
v35.v1845=function()return v35.v1817() or {} end
v35.v1846=function(v1829)
local v1822=v35.v1828(v1829)
local v433=v1822 and v1822.v1847
return v32(v433)==v4("return '\\v9\\v33\\v15\\v34\\v10'")() and v433 or nil
end
end
v35.v1817 = v35.v1817
v35.v1818 = v35.v1818
v35.v1848 = v35.v1828
v35.v1849 = v35.v1834
v35.v1850 = v35.v1842
v35.v1851 = function(v329) return v35.v1818(v329) end
v35.v1852 = {v1853={},v1833=nil}
v321.v330(function()
for v261 = 1, 150 do
local v30 = v35.v1817()
if v32(v30) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
local v1788 = false
for v261, v284 in v1447, v30 do
if v32(v284) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() and v32(v340(v284, v4("return '\\v123\\v33\\v24\\v13\\v10\\v52\\v33\\v15\\v34\\v10'")())) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
v1788 = true
break
end
end
if v1788 then break end
end
v321.v331(0.03)
end
end)
v35.v1854 = v35.v1854 or function(v819)
local v1829 = v32(v819) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v819 or (v819 and v819.v146)
if not v1829 then return nil end
local v1855 = v17:v18(v4("return '\\v55\\v10\\v20\\v34\\v23\\v24\\v33\\v9\\v10\\v104\\v21\\v9\\v6\\v11\\v33\\v105\\v10'")()):v141(v4("return '\\v46\\v33\\v24\\v128\\v33\\v105\\v10\\v8'")())
local v1856 = v1855 and v1855:v141(v4("return '\\v21\\v47\\v7\\v24\\v13\\v11\\v6\\v7\\v23\\v1381\\v10\\v11'")())
if not v1856 then return nil end
local v1857, v1744 = v28(v885, v1856)
if not v1857 or v32(v1744) ~= v4("return '\\v9\\v33\\v15\\v34\\v10'")() then return nil end
local v1858, v26 = v28(function() return v35.v1848(v1829) end)
if v1858 and v32(v26) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then return v26 end
local v1823, v758 = v28(function() return v35.v1818(v1829) end)
if v1823 and v758 then
local v1859 = { v1860 = v758 }
v28(function() local v1822 = v340(v758, v4("return '\\v123\\v33\\v24\\v13\\v10\\v52\\v33\\v15\\v34\\v10'")()); if v32(v1822)==v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v1859.v1847 = v1822.v1847; v1859.v1861 = v1822.v1861 end end)
return v1859
end
return nil
end
local v1862, v1512, v1513, v1514
local function v1863()
if v1862 then return true end
local v410 = v28(function()
local v1548 = v1291:v139(v4("return '\\v46\\v33\\v24\\v128\\v33\\v105\\v10\\v8'")(), 5)
local v1864 = v1291:v139(v4("return '\\v383\\v33\\v9\\v33\\v8'")(), 5)
local v1865 = v1291:v139(v4("return '\\v21\\v13\\v33\\v11\\v10\\v104'")(), 5)
local v1866 = v1291:v139(v4("return '\\v49\\v9\\v23\\v34\\v8'")(), 5)
v1862 = v885(v1548:v139(v4("return '\\v21\\v47\\v7\\v24\\v13\\v11\\v6\\v7\\v23\\v1381\\v10\\v11'")()))
v1512 = v885(v1864:v139(v4("return '\\v382\\v7\\v23\\v5\\v33\\v34\\v8'")()))
v1513 = v35.v1850
v1514 = v885(v1866:v139(v4("return '\\v676\\v14\\v5\\v15\\v10\\v11\\v49\\v9\\v23\\v34\\v8'")()))
end)
return v410 and v1862 ~= nil
end
do
local function v1867()
v35.v1868 = v35.v1868 or {}
local v1869 = { v1291, v175, v17:v18(v4("return '\\v55\\v10\\v20\\v34\\v23\\v24\\v33\\v9\\v10\\v104\\v171\\v23\\v11\\v8\\v9'")()) }
for v261, v647 in v252(v1869) do
v28(function()
for v261, v39 in v252(v647:v491()) do
if v39:v318(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")()) and v39.v146:v1870(1, 3) == v4("return '\\v55\\v341\\v685'")() then
if not v35.v1871 then v35.v1871 = v39 end
v35.v1868[v39] = true
end
end
end)
end
end
v321.v330(function()
for v261 = 1, 6 do
v1867()
v321.v331(1)
end
end)
v35.v1872 = v1867
end
local v1873
local function v1874() return false end
local function v1875(v1182, v134)
return v35.v1796(v1182, v134)
end
v35.v901 = v1875
local v1876 = 0.8
v35.v1877 = function()
v28(function()
local v1878=v17:v18(v4("return '\\v55\\v10\\v20\\v34\\v23\\v24\\v33\\v9\\v10\\v104\\v21\\v9\\v6\\v11\\v33\\v105\\v10'")()):v139(v4("return '\\v46\\v33\\v24\\v128\\v33\\v105\\v10\\v8'")()):v139(v4("return '\\v676\\v10\\v9'")())
local v1879=v1878:v317()[v291(v35.v1880) or 6]
if v1879 and v1879:v318(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")()) then v1879:v1565(0.8) end
end)
end
local function v1881()
local v606 = v335.v530
if not v606 then return end
if not v606:v141(v4("return '\\v137\\v11\\v33\\v20\\v20\\v34\\v10\\v12\\v19\\v6\\v6\\v128'")()) then
local v943 = v335:v141(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128'")())
local v878 = v943 and v943:v141(v4("return '\\v137\\v11\\v33\\v20\\v20\\v34\\v10\\v12\\v19\\v6\\v6\\v128'")())
local v607 = v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v878 and v607 then v28(function() v607:v945(v878) end) end
end
if not v606:v141(v4("return '\\v137\\v11\\v33\\v20\\v20\\v34\\v10\\v12\\v19\\v6\\v6\\v128'")()) then return end
return v35.v1877()
end
v35.v1882 = v1881
local v1883 = 80
local v1884 = 0.35
local v1885 = { v4("return '\\v171\\v34\\v47\\v23\\v7\\v105\\v12\\v123\\v33\\v11\\v20\\v10\\v9'")(), v4("return '\\v513\\v33\\v22\\v10\\v11\\v23\\v104\\v10\\v11'")(), v4("return '\\v21\\v33\\v7\\v9\\v33\\v934\\v8\\v12\\v21\\v34\\v10\\v23\\v105\\v13'")(), v4("return '\\v513\\v23\\v9\\v24\\v13\\v934\\v8\\v12\\v195\\v11\\v6\\v6\\v5'")(), v4("return '\\v123\\v14\\v20\\v23\\v104\\v934\\v8\\v12\\v513\\v23\\v7\\v105\\v8'")() }
local function v1886(v134)
local v606 = v335.v530
local v943 = v335:v141(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128'")())
return (v606 and v606:v141(v134)) or (v943 and v943:v141(v134))
end
local v1887 = { "v1888 v1889("return '\\v531\\v12'")()v1890 v1889("return '\\v531\\v12'")()v1891("return '\\v531\\v12'")()v1889("return '\\v531\\v12'")()v1892 v1893("return '\\v531\\v12'")()v1888 v1894("return '\\v531\\v12'")()v1895" }
local function v1896()
for v261, v329 in v252(v1887) do
local v30 = v1886(v329)
if v30 and v30:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then return v30, v329 end
end
return nil
end
local function v1897()
local v1754, v606, v943 = {}, v335.v530, v335:v141(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128'")())
if v606 then for v261, v30 in v252(v606:v317()) do if v30:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then v1754[#v1754 + 1] = v30.v146 end end end
if v943 then for v261, v30 in v252(v943:v317()) do if v30:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then v1754[#v1754 + 1] = v30.v146 end end end
return v485.v1756(v1754, v4("return '\\v531\\v12'")())
end
local v1898 = 0
local function v1899()
local v606 = v335.v530
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v607 then return nil end
for v261, v329 in v252(v1885) do
local v30 = v606:v141(v329)
if v30 and v30:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then return v329 end
end
local v663 = v538.v539()
if v663 - v1898 < 0.3 then return nil end
v1898 = v663
for v261, v329 in v252(v1885) do
local v30 = v1886(v329)
if v30 and v30:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then
if v30.v102 ~= v606 then v28(function() v607:v945(v30) end) end
return v329
end
end
return nil
end
if v35.v1900 == nil then v35.v1900 = false end
if v35.v1901 == nil then v35.v1901 = false end
local function v1902(v134)
if v32(v134) ~= v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() or v134 == v4("return ''")() then return end
v35.v939 = v134
for v161 = #v1885, 1, -1 do
if v1885[v161] == v134 then v485.v1903(v1885, v161) end
end
v485.v896(v1885, 1, v134)
end
v35.v1904 = v1902
if v32(v35.v939) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v35.v939 ~= v4("return ''")() then
v1902(v35.v939)
end
local v1905 = false
local function v1906(v1259)
if not v1259 then
local v122 = v335.v530
if v122 then
for v261, v329 in v252(v1885) do
local v30 = v122:v141(v329)
if v30 and v30:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then
v35.v1907 = v4("return '\\v24\\v33\\v11\\v20\\v10\\v9\\v738'")() .. v198(v329)
return v329
end
end
end
end
if v1905 then
local v1908 = v538.v539()
repeat v334.v577:v325() until (not v1905) or v538.v539() - v1908 > 6
local v122 = v335.v530
if v122 then
for v261, v329 in v252(v1885) do
local v30 = v122:v141(v329)
if v30 and v30:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then return v329 end
end
end
end
v1905 = true
local v1909 = v538.v539()
while not v1886(v4("return '\\v137\\v11\\v33\\v20\\v20\\v34\\v10\\v12\\v19\\v6\\v6\\v128'")()) and v538.v539() - v1909 < 5 do
v334.v577:v325()
end
local v606 = v335.v530
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v606 or not v607 then v1905 = false; return nil end
if not v606:v141(v4("return '\\v137\\v11\\v33\\v20\\v20\\v34\\v10\\v12\\v19\\v6\\v6\\v128'")()) then
local v1103 = v1886(v4("return '\\v137\\v11\\v33\\v20\\v20\\v34\\v10\\v12\\v19\\v6\\v6\\v128'")())
if v1103 then v28(function() v607:v945(v1103) end) end
end
v321.v331(0.01)
if v335.v530 and v335.v530:v141(v4("return '\\v137\\v11\\v33\\v20\\v20\\v34\\v10\\v12\\v19\\v6\\v6\\v128'")()) then
for v261 = 1, 3 do
v35.v1877()
v321.v331(0.05)
end
end
v321.v331(0.05)
local v186 = v335.v530 and v335.v530:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v186 then v28(function() v186:v1910() end) end
v321.v331(0.05)
local v1911
local v1912 = v538.v539()
repeat
v1911 = v1899()
local v122 = v335.v530
if v1911 and v122 and v122:v141(v1911) then break end
v334.v577:v325()
until v538.v539() - v1912 > 1
v35.v1907 = v4("return '\\v24\\v33\\v11\\v20\\v10\\v9\\v738'")() .. v198(v1911)
v1905 = false
return v1911
end
local v1913 = {
[1] = { v1914 = {v4("return '\\v19\\v10\\v33\\v104\\v34\\v10\\v8\\v8\\v12\\v19\\v6\\v11\\v8\\v10\\v5\\v33\\v7'")()}, v1915 = 0 },
[2] = { v1914 = {v4("return '\\v21\\v23\\v105\\v7\\v6\\v11\\v10\\v12\\v123\\v33\\v11\\v33\\v20\\v33\\v24\\v10'")()}, v1915 = 0 },
[3] = { v1914 = {v4("return '\\v526\\v6\\v13\\v7\\v12\\v46\\v6\\v11\\v128'")()}, v1915 = 0 },
[4] = { v1914 = {v4("return '\\v21\\v9\\v11\\v33\\v53\\v15\\v10\\v11\\v11\\v47\\v12\\v341\\v34\\v10\\v20\\v13\\v33\\v7\\v9'")()}, v1915 = 0 },
[5] = { v1914 = {v4("return '\\v382\\v11\\v24\\v33\\v104\\v11\\v33\\v105\\v6\\v7'")()}, v1915 = 5e9 },
[6] = { v1914 = {v4("return '\\v341\\v34\\v10\\v289\\v33\\v7\\v9\\v6\\v12\\v171\\v11\\v23\\v105\\v6'")()}, v1915 = 10e9 },
[7] = { v1914 = {v4("return '\\v509\\v10\\v6\\v53\\v34'")()}, v1915 = 5e9 },
[8] = { v1914 = {v4("return '\\v21\\v128\\v23\\v15\\v23\\v104\\v23\\v12\\v52\\v6\\v23\\v34\\v10\\v9'")()}, v1915 = 5e9 },
[9] = { v1914 = {v4("return '\\v97\\v6\\v22\\v10\\v12\\v97\\v6\\v22\\v10\\v12\\v195\\v10\\v33\\v11'")()}, v1915 = 0 },
[10] = { v1914 = {v4("return '\\v382\\v7\\v9\\v6\\v7\\v23\\v6'")()}, v1915 = 0 },
[11] = { v1914 = {v4("return '\\v46\\v33\\v7\\v24\\v33\\v128\\v10\\v12\\v33\\v7\\v104\\v12\\v21\\v47\\v11\\v14\\v20'")()}, v1915 = 0 },
[12] = { v1914 = {v4("return '\\v137\\v11\\v23\\v289\\v289\\v23\\v7'")()}, v1915 = 0 },
[13] = { v1914 = {v4("return '\\v137\\v34\\v6\\v15\\v33\\v12\\v21\\v9\\v10\\v20\\v20\\v33'")(),v4("return '\\v97\\v33\\v12\\v21\\v14\\v20\\v11\\v10\\v5\\v10\\v12\\v123\\v6\\v5\\v15\\v23\\v7\\v33\\v8\\v23\\v6\\v7'")(),v4("return '\\v171\\v23\\v8\\v13\\v23\\v7\\v6\\v12\\v123\\v34\\v6\\v53\\v7\\v23\\v7\\v6'")(),v4("return '\\v383\\v11\\v33\\v105\\v6\\v7\\v12\\v137\\v23\\v7\\v105\\v10\\v11\\v23\\v7\\v23'")(),v4("return '\\v52\\v23\\v11\\v23\\v34\\v23\\v128\\v33\\v34\\v23\\v128\\v33\\v12\\v52\\v23\\v11\\v23\\v34\\v23\\v128\\v33\\v34\\v33\\v128\\v6'")()}, v1915 = 5e9 },
[14] = { v1914 = {v4("return '\\v137\\v23\\v7\\v105\\v10\\v11\\v12\\v137\\v10\\v11\\v33\\v9'")(),v4("return '\\v46\\v10\\v9'")()}, v1915 = 10e9 },
[15] = { v1914 = {v4("return '\\v19\\v47\\v104\\v11\\v33\\v12\\v195\\v14\\v7\\v7\\v47'")(),v4("return '\\v383\\v23\\v105\\v23\\v12\\v676\\v33\\v11\\v53\\v13\\v33\\v34'")(),v4("return '\\v714\\v33\\v34\\v23\\v128\\v33\\v12\\v195\\v11\\v6\\v8'")()}, v1915 = 3e9 },
[16] = { v1914 = {v4("return '\\v19\\v47\\v104\\v11\\v33\\v12\\v383\\v11\\v33\\v105\\v6\\v7\\v12\\v123\\v33\\v7\\v7\\v10\\v34\\v34\\v6\\v7\\v23'")(),v4("return '\\v383\\v11\\v33\\v105\\v6\\v7\\v12\\v123\\v33\\v7\\v7\\v10\\v34\\v34\\v6\\v7\\v23'")(),v4("return '\\v195\\v14\\v7\\v7\\v47\\v12\\v33\\v7\\v104\\v12\\v341\\v105\\v105\\v47'")()}, v1915 = 3e9 },
[17] = { v1914 = {v4("return '\\v714\\v10\\v9\\v14\\v20\\v33\\v9\\v12\\v195\\v11\\v6\\v8'")(),v4("return '\\v55\\v6\\v8\\v10\\v47\\v12\\v33\\v7\\v104\\v12\\v52\\v10\\v104\\v104\\v47'")(),v4("return '\\v97\\v33\\v12\\v123\\v33\\v8\\v33\\v12\\v195\\v6\\v6'")(),v4("return '\\v171\\v11\\v33\\v105\\v6\\v34\\v33\\v12\\v34\\v33\\v12\\v34\\v33'")()}, v1915 = 3e9 },
[18] = { v1914 = {v4("return '\\v171\\v11\\v33\\v105\\v6\\v34\\v33\\v12\\v97\\v33\\v12\\v97\\v33\\v12\\v97\\v33'")(),v4("return '\\v123\\v10\\v11\\v15\\v10\\v11\\v14\\v8'")(),v4("return '\\v137\\v14\\v10\\v8\\v9\\v12\\v512\\v512\\v512'")(),v4("return '\\v97\\v6\\v8\\v12\\v19\\v33\\v24\\v128\\v10\\v11\\v8'")()}, v1915 = 1e9 },
[19] = { v1914 = {v4("return '\\v137\\v33\\v11\\v33\\v5\\v33\\v12\\v33\\v7\\v104\\v12\\v509\\v33\\v104\\v14\\v7\\v14\\v7\\v105'")(),v4("return '\\v21\\v20\\v6\\v6\\v128\\v47\\v12\\v33\\v7\\v104\\v12\\v46\\v14\\v5\\v20\\v128\\v47'")(),v4("return '\\v55\\v10\\v23\\v7\\v23\\v9\\v6\\v12\\v21\\v34\\v10\\v23\\v105\\v13\\v23\\v9\\v6'")(),v4("return '\\v195\\v14\\v11\\v105\\v14\\v11\\v6\\v12\\v382\\v7\\v104\\v12\\v171\\v11\\v47\\v14\\v11\\v6'")(),v4("return '\\v123\\v6\\v6\\v128\\v23\\v12\\v33\\v7\\v104\\v12\\v509\\v23\\v34\\v128\\v23'")(),v4("return '\\v171\\v11\\v33\\v105\\v11\\v33\\v5\\v33\\v12\\v33\\v7\\v104\\v12\\v123\\v13\\v6\\v24\\v11\\v33\\v5\\v33'")(),v4("return '\\v97\\v33\\v12\\v171\\v6\\v6\\v104\\v12\\v123\\v6\\v5\\v15\\v23\\v7\\v33\\v8\\v23\\v6\\v7'")(),v4("return '\\v97\\v6\\v8\\v12\\v382\\v5\\v23\\v105\\v6\\v8'")(),v4("return '\\v171\\v6\\v194\\v23\\v7\\v23\\v12\\v97\\v33\\v7\\v9\\v10\\v11\\v7\\v23\\v7\\v23'")(),v4("return '\\v123\\v33\\v20\\v23\\v9\\v33\\v7\\v6\\v12\\v509\\v6\\v15\\v47'")(),v4("return '\\v171\\v6\\v11\\v9\\v14\\v7\\v14\\v12\\v33\\v7\\v104\\v12\\v123\\v33\\v8\\v13\\v14\\v11\\v14'")(),v4("return '\\v97\\v6\\v8\\v12\\v21\\v10\\v128\\v6\\v34\\v33\\v13\\v8'")(),v4("return '\\v123\\v10\\v34\\v10\\v8\\v9\\v23\\v33\\v34\\v12\\v46\\v10\\v105\\v33\\v8\\v14\\v8'")()}, v1915 = 750e6 },
[20] = { v1914 = {v4("return '\\v97\\v33\\v12\\v21\\v10\\v24\\v11\\v10\\v9\\v12\\v123\\v6\\v5\\v15\\v23\\v7\\v33\\v8\\v23\\v6\\v7'")(),v4("return '\\v21\\v33\\v5\\v5\\v47\\v7\\v23\\v12\\v171\\v33\\v9\\v9\\v23\\v7\\v23'")(),v4("return '\\v123\\v34\\v6\\v22\\v10\\v11\\v33\\v9\\v12\\v123\\v34\\v33\\v20\\v33\\v9'")(),v4("return '\\v46\\v6\\v20\\v24\\v14\\v11\\v14\\v12\\v33\\v7\\v104\\v12\\v171\\v23\\v1381\\v1381\\v14\\v11\\v14'")()}, v1915 = 1e9 },
}
local v1916 = {}
for v1917, v26 in v729(v1913) do
for v261, v134 in v252(v26.v1914) do v1916[v134] = v1917 end
end
local v1918 = { [1]=true, [2]=true, [3]=true, [4]=true }
local v1919 = {
[3] = { [4] = 10e9 },
[4] = {},
[5] = { [6] = v181.v432 },
[6] = { [9] = v181.v432, [10] = v181.v432, [12] = 15e9 },
[10] = { [12] = 20e9 },
[11] = { [12] = 10e9 },
}
local v1920 = {
[v4("return '\\v137\\v33\\v34\\v33\\v194\\v47'")()]=1,[v4("return '\\v123\\v33\\v7\\v104\\v47'")()]=1,[v4("return '\\v678\\v23\\v7\\v12\\v678\\v33\\v7\\v105'")()]=1,[v4("return '\\v678\\v23\\v7\\v678\\v33\\v7\\v105'")()]=1,[v4("return '\\v383\\v23\\v22\\v23\\v7\\v10'")()]=1,
[v4("return '\\v123\\v14\\v11\\v8\\v10\\v104'")()]=1,[v4("return '\\v97\\v33\\v22\\v33'")()]=1,[v4("return '\\v55\\v33\\v104\\v23\\v6\\v33\\v24\\v9\\v23\\v22\\v10'")()]=1,[v4("return '\\v123\\v47\\v15\\v10\\v11'")()]=1,[v4("return '\\v55\\v33\\v23\\v7\\v15\\v6\\v53'")()]=1,[v4("return '\\v195\\v34\\v6\\v6\\v104\\v11\\v6\\v9'")()]=2,
}
local v1921 = {
[v4("return '\\v171\\v23\\v8\\v13\\v23\\v7\\v6\\v12\\v123\\v34\\v6\\v53\\v7\\v23\\v7\\v6'")()]=true,[v4("return '\\v137\\v34\\v6\\v15\\v33\\v12\\v21\\v9\\v10\\v20\\v20\\v33'")()]=true,
[v4("return '\\v97\\v33\\v12\\v21\\v14\\v20\\v11\\v10\\v5\\v10\\v12\\v123\\v6\\v5\\v15\\v23\\v7\\v33\\v8\\v23\\v6\\v7'")()]=true,[v4("return '\\v52\\v23\\v11\\v23\\v34\\v23\\v128\\v33\\v34\\v23\\v128\\v33\\v12\\v52\\v23\\v11\\v23\\v34\\v23\\v128\\v33\\v34\\v33\\v128\\v6'")()]=true,
}
local function v1922(v725)
if not v725 or v725 == v4("return ''")() or v725 == v4("return '\\v676\\v6\\v7\\v10'")() then return 0 end
if v1920[v725] then return v1920[v725] end
local v329 = v198(v725):v892():v1167(v4("return '\\v375\\v286\\v8\\v286\\v302\\v664\\v376'")(),v4("return ''")())
if v329 == v4("return '\\v15\\v34\\v6\\v6\\v104\\v11\\v6\\v9'")() then return 2 end
if v329 == v4("return '\\v47\\v23\\v7\\v47\\v33\\v7\\v105'")() or v329 == v4("return '\\v105\\v33\\v34\\v33\\v194\\v47'")() or v329 == v4("return '\\v24\\v33\\v7\\v104\\v47'")() or v329 == v4("return '\\v104\\v23\\v22\\v23\\v7\\v10'")()
or v329 == v4("return '\\v24\\v14\\v11\\v8\\v10\\v104'")() or v329 == v4("return '\\v34\\v33\\v22\\v33'")() or v329 == v4("return '\\v11\\v33\\v104\\v23\\v6\\v33\\v24\\v9\\v23\\v22\\v10'")() or v329 == v4("return '\\v24\\v47\\v15\\v10\\v11'")()
or v329 == v4("return '\\v11\\v33\\v23\\v7\\v15\\v6\\v53'")() then return 1 end
return 0
end
local function v1923(v1924, v1925)
if v1919[v1924] and v1919[v1924][v1925] then return v1919[v1924][v1925] end
if v1918[v1924] then return v181.v432 end
local v1926 = 0
for v30 = v1924 + 1, v1925 do
local v1704 = v1913[v30]
if v1704 and v1704.v1915 > 0 then v1926 = v1926 + v1704.v1915 end
end
return v1926
end
local function v1927(v127)
return v198(v127):v892():v1167(v4("return '\\v375\\v286\\v8\\v286\\v302\\v664\\v934\\v286\\v287\\v376'")(), v4("return ''")())
end
local v1928, v1929 = -1, {}
local function v1930()
local v1931 = v35.v1679 or 0
if v1928 ~= v1931 then
v485.v486(v1929)
local v1932 = v35.v1681
if v32(v1932) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
for v161 = #v1932, 1, -1 do v1929[v1927(v1932[v161])] = v161 end
end
v1928 = v1931
end
return v1929
end
v35.v1933 = v1930
local function v1934(v134)
if not v134 then return nil end
return v1930()[v1927(v134)]
end
local v1935, v1936 = -1, {}
local function v1937()
local v1931 = v35.v1682 or 0
if v1935 ~= v1931 then
v485.v486(v1936)
local v1938 = v35.v1699
if v32(v1938) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
for v161 = #v1938, 1, -1 do v1936[v1927(v1938[v161])] = v161 end
end
v1935 = v1931
end
return v1936
end
v35.v1939 = v1937
local function v1940(v1941)
local v1942 = v1937()
local v1943 = v1942[v1927(v4("return '\\v676\\v6\\v11\\v5\\v33\\v34'")())] or v181.v432
if not v1941 or v1941 == v4("return ''")() or v1941 == v4("return '\\v676\\v6\\v7\\v10'")() then return v1943 end
return v1942[v1927(v1941)] or v1943
end
v35.v1944 = v1940
local function v1945(v1946, v1947, v1948, v1949, v1950, v1951)
local v1952 = v1934(v1946)
local v1953 = v1934(v1947)
if v1952 ~= nil and v1953 ~= nil then return v1952 < v1953 end
if (v1952 ~= nil) ~= (v1953 ~= nil) then return v1952 ~= nil end
return (v1950 or 0) > (v1951 or 0)
end
local function v1954(v1829)
local v1955
v28(function() v1955 = v35.v1818(v1829) end)
return v1955
end
local function v1956(v1955, v365)
if not v1955 then return nil end
local v284
v28(function() local v1822 = v340(v1955, v4("return '\\v123\\v33\\v24\\v13\\v10\\v52\\v33\\v15\\v34\\v10'")()); if v32(v1822) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v284 = v1822[v365] end end)
return v284
end
local function v1957(v1211)
if v1211 == nil then return nil end
local v1280
v28(function()
if v842(v1211) == v4("return '\\v50\\v7\\v8\\v9\\v33\\v7\\v24\\v10'")() then
v1280 = v1211:v318(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11'")()) and v1211 or v332:v141(v1211.v146)
elseif v32(v1211) == v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")() then
v1280 = v332:v1958(v1211)
elseif v32(v1211) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() then
if v291(v1211) then v1280 = v332:v1958(v291(v1211)) end
if not v1280 then
for v261, v722 in v252(v332:v1409()) do
if v722.v146:v892() == v1211:v892() or v722.v1335:v892() == v1211:v892() then
v1280 = v722; break
end
end
end
elseif v32(v1211) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
if v1211.v1414 then v1280 = v332:v1958(v1211.v1414) end
if not v1280 and v1211.v146 then v1280 = v332:v141(v198(v1211.v146)) end
end
end)
return v1280
end
local function v1959(v1955)
if not v1955 then return false end
local v1211 = v1956(v1955, v4("return '\\v675\\v53\\v7\\v10\\v11'")())
if not v1211 then return false end
local v1280 = v1957(v1211)
if v1280 then return v1280.v1414 == v335.v1414 end
if v32(v1211) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() then
local v824 = v1211:v892()
return v824 == v335.v146:v892() or v824 == v335.v1335:v892()
end
return false
end
local function v1960(v1955)
if not v1955 then return false end
local v1211 = v1956(v1955, v4("return '\\v675\\v53\\v7\\v10\\v11'")())
if not v1211 then return false end
if v1957(v1211) then return true end
if v842(v1211) == v4("return '\\v50\\v7\\v8\\v9\\v33\\v7\\v24\\v10'")() or v32(v1211) == v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")()
or (v32(v1211) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() and (v1211.v1414 or v1211.v146)) then
return false
end
return true
end
local function v1961(v819, v1962)
v35.v1963 = v35.v1963 or {}
local v1853 = v35.v1963
local v1964 = v819.v146 .. v4("return '\\v1465'")() .. v198(v1962)
local v1965 = v1853[v1964]
local v1966 = v538.v539()
if v1965 and v1966 < v1965.v1673 then return v1965.v216 end
local function v1967()
local v837 = v819:v141(v4("return '\\v382\\v7\\v23\\v5\\v33\\v34\\v46\\v6\\v104\\v23\\v14\\v5\\v8'")())
if not v837 then return nil end
local v839 = v837:v141(v198(v1962))
if not v839 then return nil end
for v261, v831 in v252(v839:v491()) do
if v831:v318(v4("return '\\v509\\v6\\v104\\v10\\v34'")()) and v831.v146 ~= v4("return '\\v123\\v34\\v33\\v23\\v5'")() and v831.v146 ~= v4("return '\\v195\\v33\\v8\\v10'")() and v831.v146 ~= v4("return '\\v383\\v10\\v24\\v6\\v11\\v33\\v9\\v23\\v6\\v7\\v8'")() then
local v1968 = false
for v261, v122 in v252(v831:v491()) do
if v122:v318(v4("return '\\v509\\v10\\v8\\v13\\v46\\v33\\v11\\v9'")()) then v1968 = true; break end
end
if v1968 then
local v410, v1607 = v28(function() return v831:v1608() end)
if v410 then return v1607.v112 end
end
end
end
local v410, v1607 = v28(function() return v839:v1196() end)
if v410 then return v1607.v112 end
return v839.v112
end
local v1969 = v1967()
if v1969 then v1853[v1964] = { v216 = v1969, v1673 = v1966 + 12 + v181.v1970() * 8 } end
return v1969
end
local function v1971()
local v1914 = {}
if not v1863() then return v1914 end
local v1972 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
if not v1972 then return v1914 end
for v261, v819 in v252(v1972:v317()) do
local v1955 = v1954(v819.v146)
if not v1955 then v567 end
if v1959(v1955) then v567 end
if not v1960(v1955) then v567 end
local v1973 = v1956(v1955, v4("return '\\v382\\v7\\v23\\v5\\v33\\v34\\v97\\v23\\v8\\v9'")())
if not v1973 then v567 end
for v1962, v1738 in v729(v1973) do
if v32(v1738) ~= v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v567 end
local v1974 = v1738.v1975
if not v1974 then v567 end
local v1976 = v1512 and v1512[v1974]
if not v1976 then v567 end
if v1737(v1738) then v567 end
local v1836 = v1738.v1977 or v4("return '\\v676\\v6\\v7\\v10'")()
local v1978 = 0
v28(function()
v1978 = v1513:v1537(v1974, v1738.v1977, v1738.v1979, nil)
end)
local v1980 = (v1976 and v1976.v1335) or v1974
local v216 = v1961(v819, v1962)
if v216 then
v485.v896(v1914, {
v134 = v1980,
v1835 = v1974,
v1981 = v1978,
v1836 = v1836,
v1982 = v216,
v819 = v819.v146,
v1962 = v198(v1962),
})
end
end
end
local v1983 = v1930()
local v1984 = false
for v261, v722 in v252(v1914) do
v722.v1985 = v1983[v1927(v722.v134)] or (v722.v1835 and v1983[v1927(v722.v1835)]) or nil
v722.v1986 = v1940(v722.v1836)
if v722.v1985 ~= nil then v1984 = true end
end
local v1987 = v35.v1676
if v1987 == v4("return '\\v13\\v23\\v105\\v13\\v10\\v8\\v9'")() or not v1984 then
v485.v1200(v1914, function(v320, v240) return (v320.v1981 or 0) > (v240.v1981 or 0) end)
return v1914
end
v485.v1200(v1914, function(v320, v240)
local v1988, v1989 = v320.v1985, v240.v1985
if (v1988 ~= nil) ~= (v1989 ~= nil) then return v1988 ~= nil end
if v1988 and v1989 and v1988 ~= v1989 then return v1988 < v1989 end
local v1990, v1991 = v320.v1986 or v181.v432, v240.v1986 or v181.v432
if v1990 ~= v1991 then return v1990 < v1991 end
return (v320.v1981 or 0) > (v240.v1981 or 0)
end)
return v1914
end
local function v1992()
if v35.v1993 then
local v410, v1914 = v28(v35.v1993)
if v410 and v32(v1914) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then return v1914 end
end
return v1971()
end
local function v1994(v722)
if not v722 then return nil end
return v198(v722.v819) .. v4("return '\\v664'")() .. v198(v722.v1962)
end
local function v1995(v1914, v1996)
if not v1914 or #v1914 == 0 then return nil end
local v1469
if v35.v1676 == v4("return '\\v7\\v10\\v33\\v11\\v10\\v8\\v9'")() and v1996 then
local v1470 = v181.v432
for v261, v722 in v252(v1914) do
if not v722.v1555 and v722.v1982 then
local v39 = (v722.v1982 - v1996).v584
if v39 < v1470 then v1470 = v39; v1469 = v722 end
end
end
else
for v261, v722 in v252(v1914) do
if not v722.v1555 then v1469 = v722; break end
end
end
return v1469 or v1914[1]
end
local function v1997(v1914)
local v1423 = v35.v1998
if v32(v1423) ~= v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() or v1423 == v4("return ''")() then return nil end
for v261, v722 in v252(v1914) do
if v1994(v722) == v1423 then return v722 end
end
return nil
end
local function v1999()
v35.v2000 = false
v35.v1998 = nil
v35.v2001 = nil
end
local function v2002(v2003)
if not v2003 then return end
v35.v1998 = v1994(v2003)
v35.v2001 = v2003
v35.v2000 = true
local v691 = (v35.v2004 or 0) + 1
v35.v2004 = v691
v321.v322(12, function()
if v35.v2004 == v691 then v1999() end
end)
end
v35.v2005 = v1999
local function v2006(v1914)
if not v35.v2000 then return nil end
return v1997(v1914)
end
local function v2007(v2003)
if not v2003 then return end
v35.v1998 = v1994(v2003)
v35.v2001 = v2003
end
local v2008 = {
v2009 = {{v2010=v532.v96(-487.921448,16.850713,-75.768013),v2011=v4("return '\\v676\\v675\\v55\\v52\\v19'")()},{v2010=v532.v96(-332.379730,16.850722,-75.762100),v2011=v4("return '\\v676\\v675\\v55\\v52\\v19'")()},{v2010=v532.v96(-487.134918,16.850713,-18.094154),v2011=v4("return '\\v21\\v675\\v49\\v52\\v19'")()},{v2010=v532.v96(-316.300171,16.850713,-17.845898),v2011=v4("return '\\v21\\v675\\v49\\v52\\v19'")()}},
v56 = {{v2010=v532.v96(-330.765381,16.850713,31.424425),v2011=v4("return '\\v676\\v675\\v55\\v52\\v19'")()},{v2010=v532.v96(-502.989349,16.850713,31.172430),v2011=v4("return '\\v676\\v675\\v55\\v52\\v19'")()},{v2010=v532.v96(-489.077087,16.850713,89.010147),v2011=v4("return '\\v21\\v675\\v49\\v52\\v19'")()},{v2010=v532.v96(-330.908936,16.850713,88.930145),v2011=v4("return '\\v21\\v675\\v49\\v52\\v19'")()}},
v1595 = {{v2010=v532.v96(-331.264893,16.850713,138.209167),v2011=v4("return '\\v676\\v675\\v55\\v52\\v19'")()},{v2010=v532.v96(-487.935181,16.850713,138.026321),v2011=v4("return '\\v676\\v675\\v55\\v52\\v19'")()},{v2010=v532.v96(-487.774933,16.850713,195.882538),v2011=v4("return '\\v21\\v675\\v49\\v52\\v19'")()},{v2010=v532.v96(-330.799133,16.850575,196.022354),v2011=v4("return '\\v21\\v675\\v49\\v52\\v19'")()}},
}
local v2012 = {
v2009 = {{v2010=v532.v96(-335.725586,-3.048217,-74.984589),v2011=v4("return '\\v676\\v675\\v55\\v52\\v19'")()},{v2010=v532.v96(-503.214233,-3.048217,-75.043137),v2011=v4("return '\\v676\\v675\\v55\\v52\\v19'")()},{v2010=v532.v96(-483.619385,-3.718430,-18.844337),v2011=v4("return '\\v21\\v675\\v49\\v52\\v19'")()},{v2010=v532.v96(-316.147095,-3.048218,-18.818844),v2011=v4("return '\\v21\\v675\\v49\\v52\\v19'")()}},
v56 = {{v2010=v532.v96(-335.985413,-3.048218,32.051426),v2011=v4("return '\\v676\\v675\\v55\\v52\\v19'")()},{v2010=v532.v96(-503.277008,-3.048217,31.956175),v2011=v4("return '\\v676\\v675\\v55\\v52\\v19'")()},{v2010=v532.v96(-483.749390,-3.048218,88.147003),v2011=v4("return '\\v21\\v675\\v49\\v52\\v19'")()},{v2010=v532.v96(-315.793823,-3.048217,88.163979),v2011=v4("return '\\v21\\v675\\v49\\v52\\v19'")()}},
v1595 = {{v2010=v532.v96(-335.476654,-3.048218,139.001083),v2011=v4("return '\\v676\\v675\\v55\\v52\\v19'")()},{v2010=v532.v96(-503.710083,-3.048218,138.989883),v2011=v4("return '\\v676\\v675\\v55\\v52\\v19'")()},{v2010=v532.v96(-315.654938,-3.048218,195.302444),v2011=v4("return '\\v21\\v675\\v49\\v52\\v19'")()},{v2010=v532.v96(-483.859253,-3.048218,195.269043),v2011=v4("return '\\v21\\v675\\v49\\v52\\v19'")()}},
}
local v2013 = 7
local v2014 = { [v4("return '\\v97\\v33\\v12\\v21\\v10\\v24\\v11\\v10\\v9\\v12\\v123\\v6\\v5\\v15\\v23\\v7\\v33\\v8\\v23\\v6\\v7'")()]=true, [v4("return '\\v97\\v33\\v12\\v526\\v6\\v34\\v34\\v47\\v12\\v137\\v11\\v33\\v7\\v104\\v10'")()]=true }
local v2015 = 3
local v2016 = {
[1] = v532.v96(-476.52, -2, 220.94090270996094),
[2] = v532.v96(-476.52, -2, 113.77315521240234),
[3] = v532.v96(-476.52, -2, 6.178487777709961),
[4] = v532.v96(-476.52, -2, -101.07275390625),
[5] = v532.v96(-342.66, -2, 221.44737243652344),
[6] = v532.v96(-342.66, -2, 113.41409301757812),
[7] = v532.v96(-342.66, -2, 6.249461650848389),
[8] = v532.v96(-342.66, -2, -99.73458862304688),
}
local v2017 = {
[1] = v532.v96(-479.51, 18, 220.94090270996094),
[2] = v532.v96(-479.51, 18, 113.77315521240234),
[3] = v532.v96(-479.51, 18, 6.178487777709961),
[4] = v532.v96(-479.51, 18, -101.07275390625),
[5] = v532.v96(-339.48, 18, 221.44737243652344),
[6] = v532.v96(-339.48, 18, 113.41409301757812),
[7] = v532.v96(-339.48, 18, 6.249461650848389),
[8] = v532.v96(-339.48, 18, -99.73458862304688),
}
local v2018 = -3.048217
local v2019 = 16.850713
local v2020 = -410
local v2021 = 18
local v2022 = 45
local function v2023(v216)
local v1640, v1197 = 1, v181.v432
for v161 = 1, 8 do
local v240 = v2016[v161]
local v39 = (v216.v116 - v240.v116)^2 + (v216.v580 - v240.v580)^2
if v39 < v1197 then v1197 = v39; v1640 = v161 end
end
return v1640
end
local function v2024(v250, v2025, v2026)
local v1225 = v2025 and v2017[v250] or v2016[v250]
local v2027 = v2025 and v2019 or v2018
local v2028 = v181.v187(v2026 - v1225.v580, -v2021, v2021) + v1225.v580
local v2010 = v532.v96(v1225.v116, v2027, v2028)
local v2029 = (v250 <= 4) and v532.v96(-1, 0, 0) or v532.v96(1, 0, 0)
return v2010, v2029
end
local function v2030(v2031, v250)
local v1225 = v2016[v250]
local v2032 = v250 <= 4
local v1754 = {}
for v261, v2033 in v729(v2031) do
for v261, v26 in v252(v2033) do
if ((v26.v2010.v116 < v2020) == v2032)
and v181.v264(v26.v2010.v580 - v1225.v580) < v2022 then
v1754[#v1754 + 1] = v26
end
end
end
return v1754
end
local function v2034(v1829)
local v2035 = false
v28(function()
local v1972 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
local v819 = v1972 and v1972:v141(v1829)
if not v819 then return end
for v261, v39 in v252(v819:v491()) do
if v39:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) and (v39.v146 == v4("return '\\v97\\v33\\v8\\v10\\v11\\v19\\v23\\v9\\v15\\v6\\v194'")() or v39.v146 == v4("return '\\v97\\v33\\v8\\v10\\v11'")())
and v39.v534 and v39.v112.v119 <= 9 then
v2035 = true
break
end
end
end)
return v2035
end
local function v2036(v1829)
local v410, v2037 = v28(function()
local v1955 = v1954(v1829)
if not v1955 then return false end
if v1956(v1955, v4("return '\\v195\\v34\\v6\\v24\\v128\\v341\\v7\\v104\\v52\\v23\\v5\\v10\\v171\\v23\\v11\\v8\\v9\\v171\\v34\\v6\\v6\\v11'")()) ~= nil then return false end
return not v2034(v1829)
end)
return v410 and (v2037 == true)
end
local function v2038(v2039, v2031)
local v1469, v2040, v1606 = nil, nil, v181.v432
for v2041, v2033 in v729(v2031) do
for v261, v26 in v252(v2033) do
local v122 = v26.v2010
local v39 = v181.v1402((v2039.v116 - v122.v116)^2 + (v2039.v580 - v122.v580)^2)
if v39 < v1606 then v1606 = v39; v1469 = v26; v2040 = v2041 end
end
end
return v1469, v2040
end
local v2042, v2043, v2044
do
local v2045 = {}
v2042 = 0
local v2046, v2047
local function v2048()
if v2046 and v2046.v102 then return end
v2046 = v95.v96(v4("return '\\v171\\v6\\v34\\v104\\v10\\v11'")())
v2046.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v46\\v33\\v9\\v13\\v380\\v23\\v1381'")()
v2046.v102 = v175
v2047 = v95.v96(v4("return '\\v46\\v33\\v11\\v9'")())
v2047.v146 = v4("return '\\v382\\v7\\v24\\v13\\v6\\v11'")()
v2047.v558 = true; v2047.v534 = false; v2047.v555 = false
v2047.v556 = false; v2047.v554 = 1; v2047.v115 = v532.v2049
v2047.v527 = v527.v96()
v2047.v102 = v2046
end
v2043 = function()
if v2046 then v28(function() v2046:v142() end) end
v2046, v2047 = nil, nil
v485.v486(v2045)
end
local function v2050(v1607, v267, v126, v2051)
v2048()
local v320 = v95.v96(v4("return '\\v195\\v6\\v194\\v19\\v33\\v7\\v104\\v34\\v10\\v382\\v104\\v6\\v11\\v7\\v5\\v10\\v7\\v9'")())
v320.v1226 = v2047
v320.v1216 = true
v320.v2052 = 0
v28(function() v320.v2053 = v79.v2054.v2055 end)
v320.v58 = v126
v320.v554 = 1 - v2051
v320.v115 = v267
v320.v527 = v1607
v320.v102 = v2047
end
local function v2056(v1607, v267, v126, v2057)
v2048()
local v722 = v95.v96(v4("return '\\v46\\v33\\v11\\v9'")())
v722.v558 = true; v722.v534 = false; v722.v555 = false; v722.v556 = false; v722.v974 = false
v722.v656 = v79.v656.v2058; v722.v129 = v126
if v2057 then v722.v2059 = v79.v2060.v2061 end
v722.v115 = v267; v722.v527 = v1607; v722.v102 = v2046
end
local function v2062(v320, v240, v126)
local v39 = v240 - v320
if v39.v584 < 0.05 then return end
v2056(v527.v1671((v320 + v240) * 0.5, v240), v532.v96(0.35, 0.35, v39.v584), v126, false)
end
local function v2063(v216, v126, v2064)
v2056(v527.v96(v216), v532.v96(v2064, v2064, v2064), v126, true)
end
v2044 = function(v2065, v2066)
if v35.v2067 ~= true then return end
if #v2066 == 0 then return end
local v2068 = v58.v59(255, 220, 70)
local v2069 = v58.v59(90, 255, 235)
v2063(v2065, v2068, 2.4)
local v2070, v329 = v2065, #v2066
for v161, v2071 in v252(v2066) do
v2062(v2070, v2071, v2069)
if v161 < v329 and (v2071 - v2070).v584 > 12 then
v2063(v2071, v2068, 1.4)
end
v2070 = v2071
end
v2063(v2066[v329], v2068, 2.6)
end
end
local v2072 = 125
local v2073 = 3
local v2074 = (v32(v2075) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")())
local function v2076()
local v284 = v181.v187(v291(v35.v2077) or v35.v1712.v2078, 100, 250)
if not v2074 then v284 = 55 end
return v284
end
local function v2079(v860)
if v860 then v860.v524 = v532.v533; v860.v1602 = v532.v533 end
end
do
function v35.v2080(v860, v301, v2081)
if not v860 or not v860.v102 or not v301 then return end
if v301.v584 < 0.05 then return end
v301 = v301.v907
v2081 = v2081 or 0.14
local v698 = v538.v539()
while v860.v102 and v538.v539() - v698 < v2081 do
v860.v527 = v860.v527:v1672(v527.v1671(v860.v112, v860.v112 + v301), 0.45)
v860.v524 = v532.v533
v860.v1602 = v532.v533
v334.v577:v325()
end
if v860.v102 then
v28(function() v860.v527 = v527.v1671(v860.v112, v860.v112 + v301) end)
end
end
end
local function v2082(v860, v2066, v2083, v2084, v2085)
if not v860 or not v860.v102 or #v2066 == 0 then return end
local v2086 = v1883
v2044(v860.v112, v2066)
local v2087 = 1
local v2088 = false
local v751
local function v2089()
if v2088 then return end
v2088 = true
if v751 then v751:v484() end
if not v860 or not v860.v102 then return end
local v1561 = v2066[#v2066]
v321.v330(function()
local v698 = v538.v539()
while v860 and v860.v102 and v538.v539() - v698 < 0.6 do
local v39 = v1561 - v860.v112
local v725 = v39.v584
if v725 < 1.2 then break end
v860.v524 = v39.v907 * v181.v187(v725 * 6, 4, v1883)
v860.v1602 = v532.v533
v334.v577:v325()
end
if v860 and v860.v102 then
v860.v524 = v532.v533
v860.v1602 = v532.v533
end
end)
end
local v2090, v2091 = v181.v432, 0
local v2092 = v538.v539()
local v261 = v2085
v751 = v334.v577:v160(v1509(function()
if not v860 or not v860.v102 or v2088 then
if v751 then v751:v484() end
return
end
if v35.v2093 then v2089() return end
v1899()
local v154 = v2066[v2087]
local v2094 = v154 - v860.v112
local v2095 = v2094.v584
local v2096 = v2086
do
local v2097 = v538.v539() - v2092
local v2098 = v181.v290(v2097 / 0.5)
if (v2097 - v2098 * 0.5) < 0.15 then
v2096 = v181.v184(20, v2086 * 0.85)
end
end
if v2087 < #v2066 and v2095 < 26 then
local v2099 = v2066[v2087 + 1]
local v240 = v2099 - v154
if v2095 > 0.1 and v240.v584 > 0.1 and v2094.v907:v2100(v240.v907) < 0.9 then
v2096 = v2096 * 0.7
end
end
local v2101 = v181.v184(v2073, v2096 / 60 * 1.25)
if v2095 < v2101 then
v2087 = v2087 + 1
if v2087 > #v2066 then v2089() return end
v2090, v2091 = v181.v432, 0
v154 = v2066[v2087]
v2094 = v154 - v860.v112
v2095 = v2094.v584
end
if v2095 > v2090 - 0.05 then v2091 = v2091 + 1 else v2091 = 0 end
v2090 = v2095
if v2091 >= 18 then
if v35.v1900 then
v1827(v220.v285(v4("return '\\v375\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v52\\v46\\v376\\v12\\v21\\v52\\v382\\v97\\v97\\v12\\v8\\v7\\v33\\v20\\v12\\v302\\v799\\v12\\v53\\v20\\v12\\v286\\v104\\v685\\v286\\v104\\v531\\v12\\v286\\v287\\v787\\v289\\v12\\v8\\v9\\v14\\v104\\v8\\v12\\v34\\v10\\v289\\v9\\v12\\v801\\v7\\v6\\v12\\v20\\v11\\v6\\v105\\v11\\v10\\v8\\v8\\v12\\v739\\v740\\v289\\v802'")(), v2087, #v2066, v2095))
end
v2089() return
end
if v2095 >= 0.1 then
local v301 = v2094.v907
if (v2084 or v2094.v119 > 10) and v2094.v119 > 5 and v2087 < #v2066 then
local v607 = v860.v102 and v860.v102:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v607 then
local v226 = v607:v648()
if v226 ~= v79.v500.v2102 and v226 ~= v79.v500.v2103 then
v28(function() v607:v589(v79.v500.v2102) end)
v28(function() v607.v2104 = true end)
end
end
end
local v2105 = v2096
local v2106 = v2076()
if v301.v119 > 0 and v301.v119 * v2105 > v2106 then
v2105 = v2106 / v301.v119
end
if v2095 < 14 then v2105 = v181.v184(6, v2105 * (v2095 / 14)) end
local v2107 = v532.v96(v301.v116 * v2105, v301.v119 * v2105, v301.v580 * v2105)
if v2095 > 18 and v181.v264(v301.v119) < 0.6 then
v2107 = v2107 + v532.v96(0, v181.v182(7, v2095 * 0.04), 0)
end
v860.v524 = v860.v524:v1672(v2107, 0.35)
end
end))
local v2108 = 0
local v2070 = v860.v112
for v261, v2071 in v252(v2066) do
v2108 = v2108 + (v2070 - v2071).v584
v2070 = v2071
end
local v2109 = v2108 / v181.v182(v2072, v2086) + 2
local v2110 = 0
while not v2088 and v2110 < v2109 do
v321.v331(0.05)
v2110 = v2110 + 0.05
end
if not v2088 and v35.v1900 then
local v2111 = (v860 and v860.v102) and (v2066[#v2066] - v860.v112).v584 or -1
v1827(v220.v285("[v2112] v2113 v843 v2114 %.1fs (v2115 %.1fs), %.0f v2116 v217
end
v2089()
end
local v2117 = {}
do
local v2118 = v198(v335.v1414) .. v4("return '\\v664\\v123\\v34\\v6\\v7\\v10'")()
local v2119 = {}
local function v2120(v329)
return v32(v329) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v329 ~= v2118 and v329:v263(v4("return '\\v1013\\v286\\v104\\v303\\v664\\v123\\v34\\v6\\v7\\v10\\v1014'")()) ~= nil
end
local function v2121(v111)
if not v111 or v2119[v111] then return end
v2119[v111] = true
v2117[#v2117 + 1] = v111
local function v2122(v39)
if v39:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) and v39.v534 then v28(function() v39.v534 = false end) end
end
for v261, v39 in v252(v111:v491()) do v2122(v39) end
v111.v834:v160(v2122)
v111.v2123:v160(function()
v2119[v111] = nil
for v161 = #v2117, 1, -1 do
if v2117[v161] == v111 then v485.v1903(v2117, v161); break end
end
end)
end
local function v2124(v111)
if v2120(v111.v146) then v2121(v111) end
end
for v261, v122 in v252(v175:v317()) do v2124(v122) end
v175.v506:v160(function(v122)
v2124(v122)
v321.v507(function() if v122 and v122.v102 == v175 then v2124(v122) end end)
end)
end
do
local v2125 = v363({}, { v808 = v4("return '\\v128'")() })
local function v2126(v39)
if v39:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) and v39.v534 then v28(function() v39.v534 = false end) end
end
local function v2127(v606)
if not v606 then return end
for v261, v39 in v252(v606:v491()) do v2126(v39) end
if not v2125[v606] then
v2125[v606] = true
v606.v834:v160(v2126)
end
end
local function v2128(v1813)
if v1813 == v335 then return end
if v1813.v530 then v2127(v1813.v530) end
v1813.v597:v160(function(v122) v321.v331(0.15); v2127(v122) end)
end
for v261, v1813 in v252(v332:v1409()) do v2128(v1813) end
v332.v851:v160(v2128)
v321.v330(function()
while true do
v321.v331(5)
for v261, v1813 in v252(v332:v1409()) do
if v1813 ~= v335 and v1813.v530 then
for v261, v39 in v252(v1813.v530:v491()) do v2126(v39) end
end
end
end
end)
end
local v2129, v2130
do
local v2131 = { v532.v96(1,0,0), v532.v96(-1,0,0), v532.v96(0,0,1), v532.v96(0,0,-1) }
local v2132 = { [v4("return '\\v8\\v9\\v11\\v14\\v24\\v9\\v14\\v11\\v10\\v12\\v15\\v33\\v8\\v10\\v12\\v13\\v6\\v5\\v10'")()] = true, [v4("return '\\v513\\v33\\v34\\v34'")()] = true, [v4("return '\\v171\\v34\\v6\\v6\\v11'")()] = true, [v4("return '\\v55\\v6\\v6\\v289'")()] = true }
local v2133 = { [v4("return '\\v383\\v10\\v34\\v23\\v22\\v10\\v11\\v47\\v19\\v23\\v9\\v15\\v6\\v194'")()]=true, [v4("return '\\v21\\v9\\v10\\v33\\v34\\v19\\v23\\v9\\v15\\v6\\v194'")()]=true, [v4("return '\\v97\\v33\\v8\\v10\\v11\\v19\\v23\\v9\\v15\\v6\\v194'")()]=true,
[v4("return '\\v382\\v7\\v23\\v5\\v33\\v34\\v52\\v33\\v11\\v105\\v10\\v9'")()]=true, [v4("return '\\v509\\v14\\v34\\v9\\v23\\v20\\v34\\v23\\v10\\v11'")()]=true, [v4("return '\\v97\\v33\\v8\\v10\\v11'")()]=true, [v4("return '\\v19\\v23\\v9\\v15\\v6\\v194'")()]=true,
[v4("return '\\v21\\v20\\v33\\v53\\v7'")()]=true, [v4("return '\\v509\\v33\\v23\\v7\\v55\\v6\\v6\\v9'")()]=true, [v4("return '\\v21\\v10\\v24\\v6\\v7\\v104\\v171\\v34\\v6\\v6\\v11'")()]=true, [v4("return '\\v52\\v13\\v23\\v11\\v104\\v171\\v34\\v6\\v6\\v11'")()]=true, [v4("return '\\v21\\v34\\v6\\v20\\v10'")()]=true }
local function v2134(v111)
if not v111 then return false end
if v2133[v111.v146] then return false end
if v111.v534 then return true end
if v2132[v111.v146] then return true end
local v127 = v111.v115
if v127 and v181.v184(v127.v116 * v127.v119, v127.v116 * v127.v580, v127.v119 * v127.v580) > 150 then return true end
return false
end
local function v2135(v111)
if not v111 then return false end
if v2133[v111.v146] then return false end
if v111.v534 then return true end
if v2132[v111.v146] then return true end
local v127 = v111.v115
if v127 and v181.v184(v127.v116 * v127.v119, v127.v116 * v127.v580, v127.v119 * v127.v580) > 30 then return true end
return false
end
local function v2136(v2137, v154, v2138)
v2138 = v2138 or v2134
local v2139 = v2140.v96()
v2139.v2141 = v79.v2142.v2143
v2139.v2144 = true
local v2145 = {}
for v261, v1813 in v252(v332:v1409()) do
if v1813.v530 then v2145[#v2145 + 1] = v1813.v530 end
end
for v261, v2146 in v252(v2117) do v2145[#v2145 + 1] = v2146 end
local v824 = v2137
for v261 = 1, 16 do
v2139.v2147 = v2145
local v39 = v154 - v824
if v39.v584 < 0.05 then return nil end
local v2037 = v175:v2148(v824, v39, v2139)
if not v2037 then return nil end
if v2138(v2037.v95) then return v2037 end
v2145[#v2145 + 1] = v2037.v95
v824 = v2037.v112 + v39.v907 * 0.3
end
return nil
end
local function v2149(v320, v240) return v2136(v320, v240) == nil end
local function v2150(v2137, v301, v2151)
local v2037 = v2136(v2137, v2137 + v301.v907 * v2151)
if not v2037 then return v2151 end
return (v2037.v112 - v2137).v584
end
function v2130(v2152)
local v127, v2070 = 0, v2152[1]
for v1505 = 2, #v2152 do v127 = v127 + (v2152[v1505] - v2070).v584; v2070 = v2152[v1505] end
return v127
end
local function v2153(v2152)
if #v2152 <= 2 then return v2152 end
local v1754 = { v2152[1] }
local v161 = 1
while v161 < #v2152 do
local v721 = #v2152
while v721 > v161 + 1 and not v2149(v1754[#v1754], v2152[v721]) do v721 = v721 - 1 end
v1754[#v1754 + 1] = v2152[v721]
v161 = v721
end
return v1754
end
local function v2154(v2155)
local v226 = {}
for v261, v703 in v252(v2131) do
local v1819 = v2150(v2155, v703, 46)
if v1819 >= 12 then v226[#v226 + 1] = v2155 + v703 * v181.v182(v1819 - 5, 38) end
end
return v226
end
local function v2156(v2152)
for v161 = 1, #v2152 - 1 do
if not v2149(v2152[v161], v2152[v161 + 1]) then return false end
end
return true
end
local function v2157(v2152)
local v725 = -v181.v432
for v261, v722 in v252(v2152) do if v722.v119 > v725 then v725 = v722.v119 end end
return v725
end
local function v2158(v2065)
local v2152 = { v2065 }
if v2136(v2065, v2065 + v532.v96(0, 40, 0)) then
for v261, v703 in v252(v2131) do
local v1819 = v2150(v2065, v703, 40)
if v1819 >= 12 then v2152[#v2152 + 1] = v2065 + v703 * v181.v182(v1819 - 5, 34) end
end
end
return v2152
end
local function v2159(v2160, v2161, v2155)
local v2162 = {}
local function v677(v2163)
if v2163 then v2162[#v2162 + 1] = { v2160, v2163, v2161, v2155 }
else v2162[#v2162 + 1] = { v2160, v2161, v2155 } end
end
v677(nil)
v677(v532.v96(v2161.v116, v2160.v119, v2161.v580))
v677(v532.v96(v2160.v116, v2161.v119, v2160.v580))
local v301 = v532.v96(v2161.v116 - v2160.v116, 0, v2161.v580 - v2160.v580)
if v301.v584 > 0.1 then
v301 = v301.v907
local v2164 = v532.v96(-v301.v580, 0, v301.v116)
for v261, v1609 in v252({ 20, -20, 40, -40 }) do
v677(v2160 + v2164 * v1609)
end
end
return v2162
end
local v2165 = v17:v18(v4("return '\\v46\\v33\\v9\\v13\\v289\\v23\\v7\\v104\\v23\\v7\\v105\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v2166 = 16
local function v2167(v320, v240)
return v2136(v320, v240, v2135) == nil
end
local v2168 = 4
local v2169 = 6
local v2170 = nil
local function v2171(v111)
if v35.v2172 == false then return v2134(v111) end
return v2135(v111)
end
local function v2173(v320, v240)
local v2139 = v2140.v96()
v2139.v2141 = v79.v2142.v2143
v2139.v2144 = true
local v2145 = {}
for v261, v1813 in v252(v332:v1409()) do
if v1813.v530 then v2145[#v2145 + 1] = v1813.v530 end
end
for v261, v2146 in v252(v2117) do v2145[#v2145 + 1] = v2146 end
local v824 = v320
for v261 = 1, 24 do
v2139.v2147 = v2145
local v39 = v240 - v824
if v39.v584 < 0.05 then return false end
local v2037
local v410 = v28(function() v2037 = v175:v2174(v824, v2168, v39, v2139) end)
if not v410 then v2170 = false; return nil end
if not v2037 then return false end
if v2171(v2037.v95) then return true end
v2145[#v2145 + 1] = v2037.v95
local v2175 = (v2037.v2176 or 0) - 0.05
if v2175 > 0 then v824 = v824 + v39.v907 * v181.v182(v2175, v39.v584) end
end
return true
end
local function v2177(v320, v240, v2178, v2179)
if v2170 == nil then
v2170 = v28(function()
v175:v2174(v532.v96(0, 10000, 0), 1, v532.v96(0, -1, 0), v2140.v96())
end)
end
if not v2170 then return nil end
local v39 = v240 - v320
local v1769 = v39.v584
if v1769 < 0.1 then return false end
local v781 = v39 / v1769
local v583 = v320 + v781 * v181.v182(v2178 or v2169, v1769 * 0.4)
local v2180 = v240 - v781 * v181.v182(v2179 or v2169, v1769 * 0.4)
local v2181 = v2173(v583, v2180)
if v2181 == nil then return nil end
if v2181 then return true end
local v2182 = v2173(v2180, v583)
if v2182 == nil then return nil end
return v2182
end
local function v2183(v320, v240, v2178, v2179)
if not v2149(v320, v240) then return false end
local v2184 = v2177(v320, v240, v2178, v2179)
if v2184 ~= nil then return not v2184 end
local v39 = v532.v96(v240.v116 - v320.v116, 0, v240.v580 - v320.v580)
if v39.v584 < 0.1 then
local v2185 = v532.v96(v2166, 0, 0)
local v2186 = v532.v96(0, 0, v2166)
return v2167(v320 + v2185, v240 + v2185) and v2167(v320 - v2185, v240 - v2185)
and v2167(v320 + v2186, v240 + v2186) and v2167(v320 - v2186, v240 - v2186)
end
local v2164 = v532.v96(-v39.v580, 0, v39.v116).v907 * v2166
local v778 = v532.v96(0, v2166, 0)
return v2167(v320 + v2164, v240 + v2164)
and v2167(v320 - v2164, v240 - v2164)
and v2167(v320 + v778, v240 + v778)
and v2167(v320 - v778, v240 - v778)
end
local function v2187(v2152)
if #v2152 <= 2 then return v2152 end
local v1754 = { v2152[1] }
local v161 = 1
local v329 = #v2152
while v161 < v329 do
local v721 = v329
while v721 > v161 + 1 do
local v320, v240 = v1754[#v1754], v2152[v721]
local v2188 = (v161 == 1) and v2169 or 0
local v2189 = (v721 == v329) and v2169 or 0
if v2183(v320, v240, v2188, v2189) then break end
v721 = v721 - 1
end
v1754[#v1754 + 1] = v2152[v721]
v161 = v721
end
return v1754
end
local function v2190(v2152)
if #v2152 <= 2 then return v2152 end
local v2191 = 8
local v2192 = 12
local v1754 = { v2152[1] }
for v161 = 2, #v2152 - 1 do
local v722 = v2152[v161]
local v2193 = v532.v533
for v261, v703 in v252(v2131) do
local v2037 = v2136(v722, v722 + v703 * v2191, v2134)
if v2037 then
local v1197 = (v2037.v112 - v722).v584
if v1197 < v2191 then
v2193 = v2193 - v703 * (v2191 - v1197)
end
end
end
do
local v2194 = v2136(v722, v722 + v532.v96(0, v2191, 0), v2134)
if v2194 then
local v1197 = (v2194.v112 - v722).v584
if v1197 < 4 then v2193 = v2193 + v532.v96(0, -(4 - v1197), 0) end
end
end
if v2193.v584 > 0.1 then
if v2193.v584 > v2192 then v2193 = v2193.v907 * v2192 end
local v2195 = v722 + v2193
if v2149(v1754[#v1754], v2195) then
v1754[#v1754 + 1] = v2195
else
v1754[#v1754 + 1] = v722
end
else
v1754[#v1754 + 1] = v722
end
end
v1754[#v1754 + 1] = v2152[#v2152]
return v1754
end
local v2196
do
local v2197, v2198 = v181.v290, v181.v1402
local v2199, v2200 = v181.v182, v181.v184
local function v2201(v329) return v329 < 0 and -v329 or v329 end
local v2202 = v2203.v96()
v2202.v2141 = v79.v2142.v2143
v2202.v2204 = true
local v2205 = v2140.v96()
v2205.v2141 = v79.v2142.v2143
v2205.v2204 = true
v2205.v2144 = true
local v2206
local v2207, v2208, v2209 = 0, 0, 0
local v2210, v2211 = 4, 2.5
local v2212 = {}
local v2213 = 5
local function v2214(v2064, v188, v189, v2215)
local v186 = v2064 * 0.5
return v532.v96(v2206.v116 + v188 * v2064 + v186, v2206.v119 + v189 * v2064 + v186, v2206.v580 + v2215 * v2064 + v186)
end
local function v2216(v188, v189, v2215) return v188 + v189 * 1024 + v2215 * 1048576 end
local function v2217(v188, v189, v2215)
if v188 < 0 or v189 < 0 or v2215 < 0 or v188 >= v2207 or v189 >= v2208 or v2215 >= v2209 then return true end
local v1505 = v2216(v188, v189, v2215)
local v122 = v2212[v1505]
if v122 ~= nil then return v122 end
local v186 = v2210 * 0.5
local v2218 = v2206.v116 + v188 * v2210 + v186
local v2219 = v2206.v119 + v189 * v2210 + v186
local v2220 = v2206.v580 + v2215 * v2210 + v186
local v2221 = v2210 + v2211
local v955 = v2213 > v2210 and v2213 or v2210
local v2222 = v2219 - v186 + v955 * 0.5
local v2223 = v175:v2224(v527.v96(v2218, v2222, v2220), v532.v96(v2221, v955, v2221), v2202)
local v2035 = #v2223 > 0
v2212[v1505] = v2035
return v2035
end
local function v2225(v2226, v2227, v1604, v2228, v2229)
local v301 = v2227 - v2226
local v2095 = v301.v584
if v2095 < 0.05 then return true end
if v175:v2148(v2226, v301, v2205) then return false end
local v121 = v1604 > 1 and v1604 or 1
if v175:v2230(v527.v96(v2226), v532.v96(v121 * 2, v2228, v121 * 2), v301, v2205) ~= nil then return false end
local v329 = v2197(v2095)
if v2229 ~= false and v329 >= 2 then
local v280 = v301 / v329
local v2231 = v532.v96(v121 * 2, 3, v121 * 2)
for v161 = 1, v329 - 1 do
local v1130 = v2226 + v280 * v161
if #v175:v2224(v527.v96(v1130), v2231, v2202) > 0 then return false end
end
end
return true
end
local v2232 = {}
do
for v1472 = -1, 1 do
for v2233 = -1, 1 do
for v1473 = -1, 1 do
if v1472 ~= 0 or v2233 ~= 0 or v1473 ~= 0 then
local v2234 = (v1472 ~= 0 and 1 or 0) + (v2233 ~= 0 and 1 or 0) + (v1473 ~= 0 and 1 or 0)
local v2235 = v1472 + v2233 * 1024 + v1473 * 1048576
v2232[#v2232 + 1] = { v1472, v2233, v1473, v2198(v1472 * v1472 + v2233 * v2233 + v1473 * v1473), v2234, v2235 }
end
end
end
end
end
local function v2236(v2218, v2219, v2220, v1609)
if v1609[5] < 2 then return true end
if v1609[1] ~= 0 and v2217(v2218 + v1609[1], v2219, v2220) then return false end
if v1609[2] ~= 0 and v2217(v2218, v2219 + v1609[2], v2220) then return false end
if v1609[3] ~= 0 and v2217(v2218, v2219, v2220 + v1609[3]) then return false end
return true
end
local function v2237(v2238, v188, v189, v2215)
if not v2217(v188, v189, v2215) then return v188, v189, v2215 end
for v121 = 1, 16 do
for v1472 = -v121, v121 do
for v2233 = -v121, v121 do
for v1473 = -v121, v121 do
if v2200(v2201(v1472), v2201(v2233), v2201(v1473)) == v121 then
local v2239, v2240, v2234 = v188 + v1472, v189 + v2233, v2215 + v1473
if not v2217(v2239, v2240, v2234) and (v2214(v2210, v2239, v2240, v2234) - v2238).v584 <= 8 then
return v2239, v2240, v2234
end
end
end
end
end
end
return v188, v189, v2215
end
local function v2241(v216, v188, v189, v2215)
if not v2217(v188, v189, v2215) then return v188, v189, v2215 end
for v121 = 1, 16 do
for v1472 = -v121, v121 do
for v2233 = -v121, v121 do
for v1473 = -v121, v121 do
if v2200(v2201(v1472), v2201(v2233), v2201(v1473)) == v121 then
local v2239, v2240, v2234 = v188 + v1472, v189 + v2233, v2215 + v1473
if not v2217(v2239, v2240, v2234) and not v175:v2148(v216, v2214(v2210, v2239, v2240, v2234) - v216, v2205) then
return v2239, v2240, v2234
end
end
end
end
end
end
return v188, v189, v2215
end
local function v2242(v186, v170, v365)
local v161 = #v186 + 1
v186[v161] = { v170, v365 }
while v161 > 1 do
local v722 = v2197(v161 * 0.5)
if v186[v722][1] <= v186[v161][1] then break end
v186[v722], v186[v161] = v186[v161], v186[v722]
v161 = v722
end
end
local function v2243(v186)
local v329 = #v186
if v329 == 0 then return nil end
local v2244 = v186[1]
v186[1] = v186[v329]
v186[v329] = nil
v329 -= 1
local v161 = 1
while true do
local v265, v121, v127 = v161 + v161, v161 + v161 + 1, v161
if v265 <= v329 and v186[v265][1] < v186[v127][1] then v127 = v265 end
if v121 <= v329 and v186[v121][1] < v186[v127][1] then v127 = v121 end
if v127 == v161 then break end
v186[v161], v186[v127] = v186[v127], v186[v161]
v161 = v127
end
return v2244[2]
end
local v2245 = 2
local function v2246(v2064, v2247, v2248, v2249, v2238)
local v2250, v2251, v2252 = v2241(v2249, v2247.v188, v2247.v189, v2247.v2215)
local v2253, v2254, v2255 = v2237(v2238, v2248.v188, v2248.v189, v2248.v2215)
local v2256 = v2216(v2253, v2254, v2255)
local v2257 = v2216(v2250, v2251, v2252)
local v2258 = { [v2257] = { v188 = v2250, v189 = v2251, v2215 = v2252, v1103 = 0, v90 = nil } }
local v2259 = {}
local v2260 = {}
v2242(v2260, 0, v2257)
local function v2261(v188, v189, v2215)
local v459, v460, v461 = v188 - v2253, v189 - v2254, v2215 - v2255
return v2198(v459 * v459 + v460 * v460 + v461 * v461)
end
local v2262 = 0
while #v2260 > 0 do
local v2263 = v2243(v2260)
if v2259[v2263] then v567 end
v2259[v2263] = true
v2262 += 1
if v2262 > 300000 then break end
local v260 = v2258[v2263]
if v2263 == v2256 then
local v2264 = {}
local v329 = v260
while v329 do
v2264[#v2264 + 1] = v2214(v2064, v329.v188, v329.v189, v329.v2215)
v329 = v329.v90 and v2258[v329.v90]
end
local v2182 = {}
for v161 = #v2264, 1, -1 do v2182[#v2182 + 1] = v2264[v161] end
return v2182
end
local v2218, v2219, v2220 = v260.v188, v260.v189, v260.v2215
local v2265 = v260.v1103
for v261, v1609 in v2232 do
local v2266 = v2263 + v1609[6]
if v2259[v2266] then v567 end
local v2239, v2240, v2234 = v2218 + v1609[1], v2219 + v1609[2], v2220 + v1609[3]
if v2217(v2239, v2240, v2234) then v567 end
if not v2236(v2218, v2219, v2220, v1609) then v567 end
local v2267 = v2265 + v1609[4]
local v2268 = v2258[v2266]
if not v2268 or v2267 < v2268.v1103 then
if v2268 then
v2268.v1103, v2268.v90, v2268.v188, v2268.v189, v2268.v2215 = v2267, v2263, v2239, v2240, v2234
else
v2258[v2266] = { v188 = v2239, v189 = v2240, v2215 = v2234, v1103 = v2267, v90 = v2263 }
end
v2242(v2260, v2267 + v2245 * v2261(v2239, v2240, v2234), v2266)
end
end
end
return nil
end
local function v2269(v2264, v1604, v2228)
if not v2264 or #v2264 < 3 then return v2264 end
local v1754 = { v2264[1] }
local v2270 = 1
local v161 = 2
while v161 <= #v2264 do
if not v2225(v2264[v2270], v2264[v161 + 1] or v2264[v161], v1604, v2228, false) then
v1754[#v1754 + 1] = v2264[v161]
v2270 = v161
end
v161 += 1
end
v1754[#v1754 + 1] = v2264[#v2264]
return v1754
end
v2196 = function(v2065, v2155)
local v606 = v335.v530
local v2271 = v606 and { v606 } or {}
for v261, v2146 in v252(v2117) do v2271[#v2271 + 1] = v2146 end
v2202.v2147 = v2271
v2205.v2147 = v2271
local v2064 = v291(v35.v2272) or 4
local v2273 = v291(v35.v2274) or 2.5
local v2228 = v291(v35.v2275) or 5
local v103 = v291(v35.v2276) or 40
v2210, v2211, v2213 = v2064, v2273, v2228
v485.v486(v2212)
local v2277 = v532.v96(v2199(v2065.v116, v2155.v116), v2199(v2065.v119, v2155.v119), v2199(v2065.v580, v2155.v580)) - v532.v96(v103, v103, v103)
local v2278 = v532.v96(v2200(v2065.v116, v2155.v116), v2200(v2065.v119, v2155.v119), v2200(v2065.v580, v2155.v580)) + v532.v96(v103, v103, v103)
v2206 = v2277
local v267 = v2278 - v2277
v2207 = v2197(v267.v116 / v2064) + 1
v2208 = v2197(v267.v119 / v2064) + 1
v2209 = v2197(v267.v580 / v2064) + 1
if v2207 * v2208 * v2209 > 200000 then return nil end
local v2247 = {
v188 = v2197((v2065.v116 - v2206.v116) / v2064),
v189 = v2197((v2065.v119 - v2206.v119) / v2064),
v2215 = v2197((v2065.v580 - v2206.v580) / v2064),
}
local v2248 = {
v188 = v2197((v2155.v116 - v2206.v116) / v2064),
v189 = v2197((v2155.v119 - v2206.v119) / v2064),
v2215 = v2197((v2155.v580 - v2206.v580) / v2064),
}
local v2264 = v2246(v2064, v2247, v2248, v2065, v2155)
if not v2264 then return nil end
v2264 = v2269(v2264, v2273, v2228)
if not v2264 or #v2264 == 0 then return nil end
local v2279 = {}
for v250 = 2, #v2264 do v2279[#v2279 + 1] = v2264[v250] end
if #v2279 == 0 or (v2279[#v2279] - v2155).v584 > 0.5 then
v2279[#v2279 + 1] = v2155
end
return v2279
end
end
v35.v2280 = v2196
local v2281 = { v2282 = -458, v2283 = -362, v2284 = -40, v2285 = 185 }
local v2286, v2287 = 205, -95
local v2288, v2289 = -525, -295
local function v2290(v188, v2215)
return v188 >= v2281.v2282 and v188 <= v2281.v2283
and v2215 >= v2281.v2284 and v2215 <= v2281.v2285
end
local function v2291(v320, v240)
if v2290(v320.v116, v320.v580) or v2290(v240.v116, v240.v580) then return true end
for v161 = 1, 10 do
local v30 = v161 / 11
if v2290(v320.v116 + (v240.v116 - v320.v116) * v30, v320.v580 + (v240.v580 - v320.v580) * v30) then return true end
end
return false
end
local function v2292(v2065, v2155, v189)
local v2293 = {
{ v532.v96(v2065.v116, v189, v2286), v532.v96(v2155.v116, v189, v2286) },
{ v532.v96(v2065.v116, v189, v2287), v532.v96(v2155.v116, v189, v2287) },
{ v532.v96(v2288, v189, v2065.v580), v532.v96(v2288, v189, v2155.v580) },
{ v532.v96(v2289, v189, v2065.v580), v532.v96(v2289, v189, v2155.v580) },
}
local v1469, v2294 = nil, v181.v432
for v261, v2295 in v252(v2293) do
local v2296, v2297 = v2295[1], v2295[2]
if v2183(v2065, v2296) and v2183(v2296, v2297) and v2183(v2297, v2155) then
local v1769 = (v2065 - v2296).v584 + (v2296 - v2297).v584 + (v2297 - v2155).v584
if v1769 < v2294 then v2294 = v1769; v1469 = { v2296, v2297 } end
end
end
return v1469
end
v35.v2298 = v2291
v35.v2299 = v2292
local function v2300() return v291(v35.v2301) or 26 end
local function v2302() return v291(v35.v2303) or 30 end
local function v2304() return v291(v35.v2305) or 30 end
local function v2306(v722)
local v2307, v2308 = nil, v181.v432
for v161 = 1, 8 do
local v240 = v2016[v161]
local v39 = (v722.v116 - v240.v116) ^ 2 + (v722.v580 - v240.v580) ^ 2
if v39 < v2308 then v2308 = v39; v2307 = v161 end
end
if v2308 > 70 * 70 then return nil end
return v2307
end
local function v2309(v320, v240, v2310, v2311)
local v2312, v2313 = v2300(), v2302()
for v161 = 0, 24 do
local v30 = v161 / 24
local v2314 = v320.v116 + (v240.v116 - v320.v116) * v30
local v2315 = v320.v580 + (v240.v580 - v320.v580) * v30
for v1505 = 1, 8 do
if v1505 ~= v2310 and v1505 ~= v2311 then
local v2316 = v2016[v1505]
if v181.v264(v2314 - v2316.v116) <= v2312 and v181.v264(v2315 - v2316.v580) <= v2313 then
return true
end
end
end
end
return false
end
local function v2317(v2065, v2155, v189)
local v2318, v2319 = v2306(v2065), v2306(v2155)
if not v2309(v2065, v2155, v2318, v2319) then return nil end
local v2320 = v2016[v2319 or 1].v116
local v1609 = v2304()
local v2321 = {}
local v2322 = (v2320 < v2020) and (v2320 - v1609) or (v2320 + v1609)
v2321[#v2321 + 1] = v2322
local v2323 = (v2320 < v2020) and (v2320 + v1609) or (v2320 - v1609)
if not v2290(v2323, (v2065.v580 + v2155.v580) * 0.5) then
v2321[#v2321 + 1] = v2323
end
local v1469, v2294 = nil, v181.v432
for v261, v2324 in v252(v2321) do
local v2296 = v532.v96(v2324, v189, v2065.v580)
local v2297 = v532.v96(v2324, v189, v2155.v580)
if v2183(v2065, v2296) and v2183(v2296, v2297) and v2183(v2297, v2155)
and not v2309(v2296, v2297, v2318, v2319) then
local v1769 = (v2065 - v2296).v584 + (v2296 - v2297).v584 + (v2297 - v2155).v584
if v1769 < v2294 then v2294 = v1769; v1469 = { v2296, v2297 } end
end
end
return v1469
end
v35.v2325 = v2317
local function v2326(v320, v240)
local v698, v1776 = nil, nil
for v161 = 0, 40 do
local v30 = v161 / 40
local v188 = v320.v116 + (v240.v116 - v320.v116) * v30
local v2215 = v320.v580 + (v240.v580 - v320.v580) * v30
if v2290(v188, v2215) then
if not v698 then v698 = v30 end
v1776 = v30
end
end
return v698, v1776
end
local function v2327(v320, v240)
local v2139 = v2140.v96()
v2139.v2141 = v79.v2142.v2143
v2139.v2144 = true
local v2145 = {}
for v261, v1813 in v252(v332:v1409()) do
if v1813.v530 then v2145[#v2145 + 1] = v1813.v530 end
end
for v261, v2146 in v252(v2117) do v2145[#v2145 + 1] = v2146 end
v2139.v2147 = v2145
local v698, v1776 = nil, nil
local v329, v2328 = 28, 0.1
for v161 = 0, v329 - 1 do
local v2329, v2330 = v161 / v329, (v161 + 1) / v329
if v2330 > v2328 and v2329 < (1 - v2328) then
local v2331, v2332 = v320:v1672(v240, v2329), v320:v1672(v240, v2330)
local v39 = v2332 - v2331
if v39.v584 > 0.05 then
local v1788 = v175:v2148(v2331, v39, v2139)
if v1788 and v2135(v1788.v95) then
if not v698 then v698 = v181.v184(v2329, v2328) end
v1776 = v181.v182(v2330, 1 - v2328)
end
end
end
end
return v698, v1776
end
local function v2333(v2065, v2155, v2334, v2335)
local v2336 = v291(v35.v2337) or 10
local v103 = v291(v35.v2338) or 0.12
local v698 = v181.v187(v2334 or 0.35, 0.08, 0.85)
local v1776 = v181.v187(v2335 or 0.65, v698 + 0.04, 0.92)
local v2339 = v181.v184(0.04, v698 - v103)
local v2340, v2341, v2342 = v698, v1776, v181.v182(0.94, v1776 + v103)
local function v455(v30, v2343)
local v722 = v2065:v1672(v2155, v30)
local v2254 = v2065.v119 + (v2155.v119 - v2065.v119) * v30
return v532.v96(v722.v116, v2254 + (v2343 or 0), v722.v580)
end
local v2279 = { v2065 }
local function v2344(v722)
if (v2279[#v2279] - v722).v584 > 0.6 then v2279[#v2279 + 1] = v722 end
end
v2344(v455(v2339, 0))
v2344(v455((v2339 + v2340) * 0.5, v2336 * 0.5))
v2344(v455(v2340, v2336))
v2344(v455((v2340 + v2341) * 0.5, v2336))
v2344(v455(v2341, v2336))
v2344(v455((v2341 + v2342) * 0.5, v2336 * 0.5))
v2344(v455(v2342, 0))
v2344(v2155)
return v2279
end
function v2129(v2065, v2155, v2345, v2346, v2347)
if v35.v2348 ~= false then
if v842(v2155) == v4("return '\\v380\\v10\\v24\\v9\\v6\\v11\\v742'")() then
return { v2155 }
end
end
local v261 = v2346
if v2183(v2065, v2155) then return { v2155 } end
if v2291(v2065, v2155) then
local v2349, v2350 = v2326(v2065, v2155)
local v2351, v2352 = v2327(v2065, v2155)
if v2349 and v2351 and v2352 and v2352 >= v2349 and v2351 <= (v2350 or 1) then
local v698 = v181.v184(v2351, v2349)
local v1776 = v181.v182(v2352, v2350 or v2352)
if (v1776 - v698) > 0.02 then
return v2333(v2065, v2155, v698, v1776)
end
end
end
local v2353 = nil
local v2354 = v2317(v2065, v2155, v2065.v119)
if v2354 and #v2354 > 0 then
v2065 = v2354[#v2354]
end
local function v2355(v2279)
if (not v2353 or #v2353 == 0)
and (not v2354 or #v2354 == 0) then return v2279 end
local v1707 = {}
if v2353 then for v261, v722 in v252(v2353) do v1707[#v1707 + 1] = v722 end end
if v2354 then for v261, v722 in v252(v2354) do v1707[#v1707 + 1] = v722 end end
for v261, v722 in v252(v2279) do v1707[#v1707 + 1] = v722 end
return v1707
end
if v2183(v2065, v2155) then return v2355({ v2155 }) end
if v2347 then
local v2356 = v181.v184(v2065.v119, v2155.v119, 20) + 8
local v778 = v532.v96(v2065.v116, v2356, v2065.v580)
local v2357 = v532.v96(v2155.v116, v2356, v2155.v580)
local v2358 = { v2065, v778, v2357, v2155 }
local v410 = true
for v161 = 1, #v2358 - 1 do
local v320, v240 = v2358[v161], v2358[v161 + 1]
if (v320 - v240).v584 > 0.5 then
local v2188 = (v161 == 1) and v2169 or 0
local v2189 = (v161 == #v2358 - 1) and v2169 or 0
if not v2183(v320, v240, v2188, v2189) then v410 = false; break end
end
end
if v410 then return v2355(v2358) end
end
do
local v2359 = v2196(v2065, v2155)
if v2359 and #v2359 > 0 then return v2355(v2359) end
end
local v262 = v2345 and (v2155 - v2345 * 14) or v2155
local v1469, v2294 = nil, v181.v432
local function v2360(v2152)
if not v2152 or #v2152 < 2 then return end
local v329 = #v2152
for v161 = 1, v329 - 1 do
local v320, v240 = v2152[v161], v2152[v161 + 1]
if (v320 - v240).v584 > 0.5 then
local v2188 = (v161 == 1) and v2169 or 0
local v2189 = (v161 == v329 - 1) and v2169 or 0
if not v2183(v320, v240, v2188, v2189) then return end
end
end
local v2361 = v2187(v2152)
local v1720 = v2130(v2361)
if v1720 < v2294 then v1469, v2294 = v2361, v1720 end
end
do
local v2362 = v532.v96(v262.v116 - v2065.v116, 0, v262.v580 - v2065.v580)
if v2362.v584 > 0.1 then
v2362 = v2362.v907
local v2164 = v532.v96(-v2362.v580, 0, v2362.v116)
local v2363 = (v2065 + v262) * 0.5
for v261, v1609 in v252({ 14, -14, 24, -24, 38, -38, 56, -56, 76, -76 }) do
v2360({ v2065, v2363 + v2164 * v1609, v262 })
v2360({ v2065, v2065 + v2164 * v1609, v262 + v2164 * v1609, v262 })
end
end
end
local v2364
if not v1469 then
local v2365 = v532.v96(v262.v116, v2065.v119, v262.v580)
local v2264 = v2165:v2366({
v2367 = 16, v2368 = 5, v2369 = true, v2370 = 10, v2371 = 89,
})
local v2372 = 5
local v2373 = { v2065 }
local v410 = v28(function()
v2264:v2374(v532.v96(v2065.v116, v2065.v119, v2065.v580), v2365)
end)
if v410 and v2264.v2375 == v79.v2376.v2377 then
local v1561 = v2065
for v261, v2071 in v252(v2264:v2378()) do
if (v2071.v112 - v1561).v584 >= 8 then
v2373[#v2373 + 1] = v2071.v112 + v532.v96(0, v2372, 0)
v1561 = v2071.v112
end
end
end
v2373[#v2373 + 1] = v262 + v532.v96(0, v2372, 0)
v2373 = v2190(v2373)
v2364 = v2373
v2360(v2373)
end
local v2279 = v1469
if not v2279 and v2149(v2065, v2155) then v2279 = { v2155 } end
if not v2279 and v2364 then v2279 = v2187(v2364) end
if not v2279 then v2279 = { v2155 } end
if (v2279[#v2279] - v2155).v584 > 0.5 then
v2279[#v2279 + 1] = v2155
end
return v2355(v2279)
end
end
local function v2379(v134)
local v606 = v335.v530
if not v606 or v606:v141(v134) then return v606 ~= nil end
local v943 = v335:v141(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128'")())
if not v943 then return false end
local v878 = v943:v141(v134)
if v878 and v878:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then v878.v102 = v606; return true end
return false
end
local function v2380()
local v606, v943 = v335.v530, v335.v999
if not v606 or not v943 then return end
for v261, v30 in v729(v606:v317()) do
if v30:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then v30.v102 = v943 end
end
end
local v2381 = { "v2382("return '\\v531\\v12'")()v2383/v2382("return '\\v531\\v12'")()v2384/v2385" }
local v2386 = {
v4("return '\\v985\\v14\\v33\\v7\\v9\\v14\\v5\\v123\\v34\\v6\\v7\\v10\\v11\\v685\\v675\\v7\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9'")(),
v4("return '\\v985\\v14\\v33\\v7\\v9\\v14\\v5\\v123\\v34\\v6\\v7\\v10\\v11\\v685\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9\\v52\\v6\\v123\\v34\\v6\\v7\\v10'")(),
v4("return '\\v985\\v14\\v33\\v7\\v9\\v14\\v5\\v123\\v34\\v6\\v7\\v10\\v11\\v685\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9'")(),
v4("return '\\v985\\v14\\v33\\v7\\v9\\v14\\v5\\v123\\v34\\v6\\v7\\v10\\v11\\v685\\v382\\v24\\v9\\v23\\v22\\v33\\v9\\v10'")(),
}
local function v2387()
local v2388, v2389 = nil, {}
for v261, v329 in v252(v2381) do
local v121 = v1875(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")(), v329)
if v121 then v2388 = v121 break end
end
for v261, v329 in v252(v2386) do
local v121 = v1875(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")(), v329)
if v121 and v121 ~= v2388 then v2389[#v2389 + 1] = v121 end
end
return v2388, v2389
end
local function v2390()
local v1754, v1749 = {}, {}
if v32(v1263) ~= v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then return v1754 end
local v1245 = v1246 or {}
local v1265 = v1245.v1267
if not v1265 then return v1754 end
local function v2344(v284)
if v842(v284) == v4("return '\\v50\\v7\\v8\\v9\\v33\\v7\\v24\\v10'")() and v284:v318(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")()) and not v1749[v284] then
v1749[v284] = true
v1754[#v1754 + 1] = v284
end
end
local v1270 = v1263(true)
for v161 = 1, #v1270 do
local v170 = v1270[v161]
if v32(v170) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() and not (v1271 and v1271(v170)) then
local v1120
if v1245.v1247 then
local v410, v127 = v28(v1245.v1247, v170, v4("return '\\v8'")())
if v410 and v32(v127) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() then v1120 = v127 end
end
if v32(v1120) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and (v1120:v730(v4("return '\\v985\\v14\\v33\\v7\\v9\\v14\\v5\\v123\\v34\\v6\\v7\\v10\\v11'")()) or v1120:v730(v4("return '\\v123\\v34\\v6\\v7\\v10\\v11'")())) then
local v410, v776 = v28(v1265, v170)
if v410 and v32(v776) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
for v261, v781 in v729(v776) do
v2344(v781)
if v32(v781) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
local v329 = 0
for v261, v284 in v729(v781) do
v2344(v284)
v329 = v329 + 1
if v329 >= 120 then break end
end
end
end
end
end
end
if v161 % 2000 == 0 then v334.v577:v325() end
end
return v1754
end
local function v2391()
local v2388, v2389 = v2387()
local v1087 = 0
if v2388 then v28(function() v2388:v1565() end); v1087 += 1 end
if #v2389 == 0 then v2389 = v2390() end
for v261, v121 in v252(v2389) do
if v121 and v121.v102 then v28(function() v121:v1565() end); v1087 += 1 end
v321.v331(0.05)
end
return v1087
end
do
local v2392 = { "v2382("return '\\v531\\v12'")()v2383/v2382("return '\\v531\\v12'")()v2384/v2385" }
local v2393 = {
v4("return '\\v985\\v14\\v33\\v7\\v9\\v14\\v5\\v123\\v34\\v6\\v7\\v10\\v11\\v685\\v675\\v7\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9'")(),
v4("return '\\v985\\v14\\v33\\v7\\v9\\v14\\v5\\v123\\v34\\v6\\v7\\v10\\v11\\v685\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9\\v52\\v6\\v123\\v34\\v6\\v7\\v10'")(),
v4("return '\\v985\\v14\\v33\\v7\\v9\\v14\\v5\\v123\\v34\\v6\\v7\\v10\\v11\\v685\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9'")(),
v4("return '\\v985\\v14\\v33\\v7\\v9\\v14\\v5\\v123\\v34\\v6\\v7\\v10\\v11\\v685\\v382\\v24\\v9\\v23\\v22\\v33\\v9\\v10'")(),
}
local function v2394()
local v2388, v2389 = nil, {}
for v261, v329 in v252(v2392) do
local v121 = v1875(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")(), v329)
if v121 then v2388 = v121 break end
end
for v261, v329 in v252(v2393) do
local v121 = v1875(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")(), v329)
if v121 and v121 ~= v2388 then v2389[#v2389 + 1] = v121 end
end
return v2388, v2389
end
local function v2260()
local v1754, v1749 = {}, {}
if v32(v1263) ~= v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then return v1754 end
local v1245 = v1246 or {}
local v1265 = v1245.v1267
if not v1265 then return v1754 end
local function v2344(v284)
if v842(v284) == v4("return '\\v50\\v7\\v8\\v9\\v33\\v7\\v24\\v10'")() and v284:v318(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")()) and not v1749[v284] then
v1749[v284] = true
v1754[#v1754 + 1] = v284
end
end
local v1270 = v1263(true)
for v161 = 1, #v1270 do
local v170 = v1270[v161]
if v32(v170) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() and not (v1271 and v1271(v170)) then
local v1120
if v1245.v1247 then
local v410, v127 = v28(v1245.v1247, v170, v4("return '\\v8'")())
if v410 and v32(v127) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() then v1120 = v127 end
end
if v32(v1120) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and (v1120:v730(v4("return '\\v985\\v14\\v33\\v7\\v9\\v14\\v5\\v123\\v34\\v6\\v7\\v10\\v11'")()) or v1120:v730(v4("return '\\v123\\v34\\v6\\v7\\v10\\v11'")())) then
local v410, v776 = v28(v1265, v170)
if v410 and v32(v776) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
for v261, v781 in v729(v776) do
v2344(v781)
if v32(v781) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
local v329 = 0
for v261, v284 in v729(v781) do
v2344(v284)
v329 = v329 + 1
if v329 >= 120 then break end
end
end
end
end
end
end
if v161 % 2000 == 0 then v334.v577:v325() end
end
return v1754
end
v35.v2395 = v2394
v35.v2396 = v2260
v35.v2397 = function()
local v2388, v2389 = v2394()
local v1087 = 0
if v2388 then v28(function() v2388:v1565() end); v1087 += 1 end
if #v2389 == 0 then v2389 = v2260() end
for v261, v121 in v252(v2389) do
if v121 and v121.v102 then v28(function() v121:v1565() end); v1087 += 1 end
v321.v331(0.05)
end
return v1087
end
end
local function v2398()
if v198(v35.v2399 or v4("return '\\v289\\v34\\v33\\v8\\v13'")()):v892() ~= v4("return '\\v24\\v34\\v6\\v7\\v10'")() then
return false
end
local v606 = v335.v530 or v335.v597:v325()
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v606 or not v607 then return false end
local v2400 = (v335:v141(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128'")()) and v335.v999:v141(v4("return '\\v985\\v14\\v33\\v7\\v9\\v14\\v5\\v12\\v123\\v34\\v6\\v7\\v10\\v11'")()))
or v606:v141(v4("return '\\v985\\v14\\v33\\v7\\v9\\v14\\v5\\v12\\v123\\v34\\v6\\v7\\v10\\v11'")())
if not v2400 then return false end
if v2400.v102 ~= v606 then
v28(function() v607:v945(v2400) end)
v321.v331(0.08)
end
if v2400.v102 ~= v606 then return false end
local v2401
do
local v186 = v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
v2401 = v186 and v186.v112
end
local v2402 = v606
v35.v2403 = true
v28(function() v2400:v1000() end)
v321.v331(0.06)
local v143 = v335:v141(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
for v261, v2264 in v252({
{ "v2404("return '\\v531\\v12'")()v2405("return '\\v531\\v12'")()v2406" },
{ "v2404("return '\\v531\\v12'")()v2405("return '\\v531\\v12'")()v2407" },
{ "v2404("return '\\v531\\v12'")()v2408" },
}) do
local v2409 = v143
for v261, v329 in v252(v2264) do v2409 = v2409 and v2409:v141(v329) end
if v2409 and v2409:v318(v4("return '\\v137\\v14\\v23\\v195\\v14\\v9\\v9\\v6\\v7'")()) then
v28(function() v2409.v212 = true end)
v28(function() v2410(v2409.v210) end)
v28(function() v2410(v2409.v2411) end)
v28(function() v2410(v2409.v2412) end)
break
end
end
local v1087 = v35.v2397() > 0
v321.v330(function()
v321.v331(0.5)
if v35.v2093 then return end
if v335.v530 ~= v2402 then return end
local v186 = v335.v530 and v335.v530:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v186 or not v2401 then return end
if (v186.v112 - v2401).v584 > 6 then return end
local v261, v2389 = v35.v2395()
if #v2389 == 0 then v2389 = v35.v2396() end
for v261, v121 in v252(v2389) do
if v121 and v121.v102 then v28(function() v121:v1565() end) end
v321.v331(0.04)
end
end)
v321.v322(0.7, function() v35.v2403 = false end)
return v1087
end
local v2413 = v17:v18(v4("return '\\v52\\v53\\v10\\v10\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local function v2414(v913, v607, v2415, v2416)
if not v913 or not v913.v102 then return end
local v2417 = 20
local v958 = (v35.v2418 or 100)
local v2419 = v2416 ~= nil and v2416.v584 > 0.001
local v2420 = v913.v558
v913.v524 = v532.v533
v913.v1602 = v532.v533
v28(function() v913.v558 = true end)
local v2421 = v538.v539() + 12
while v913 and v913.v102 and v538.v539() < v2421 do
local v216 = v913.v112
local v2422 = v2415 - v216
local v39 = v2422.v584
if v39 < 0.5 then break end
local v2423 = v181.v182(v2417, v39)
local v2424 = v216 + v2422.v907 * v2423
local v2425
if v2419 then
v2425 = v527.v1671(v2424, v2424 + v2416)
else
v2425 = (v913.v527 - v913.v527.v112) + v2424
end
local v2081 = v181.v187(v2423 / v958, 0.02, 1)
local v323 = v2413:v206(v913, v207.v96(v2081, v79.v1655.v2426), { v527 = v2425 })
v323:v208()
v323.v324:v325()
end
v28(function() v913.v558 = v2420 end)
if v913 and v913.v102 then v913.v524 = v532.v533 end
end
local function v2427(v2428)
if not v2428 then return end
local v2429
local v2430 = nil
v2429 = v334.v1495:v160(function()
if not v2428 or not v2428.v102 then
if v2429 then v2429:v484() end
return
end
local v606 = v335.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v860 then
local v2431 = v860.v112.v119
if not v2430 then v2430 = v2431 end
local v2432 = v2431 - v2430
local v2433 = (v860.v524.v119 > 1) or (v2432 > 0.01 and v2432 < 5)
if v2433 then
v2428.v534 = false
else
v2428.v534 = (v2431 > v2428.v112.v119 + 0.1)
end
v2430 = v2431
end
end)
end
if v35.v2434 == nil then v35.v2434 = true end
local function v2435(v189)
v189 = v291(v189) or 0
if v189 > 18 then return 3 end
if v189 > 10 then return 2 end
return 1
end
local function v2436(v1962, v189)
local v127 = v291(v1962)
if v127 then
if v127 >= 19 then return 3 end
if v127 >= 11 then return 2 end
if v127 >= 1 then return 1 end
end
return v2435(v189)
end
local function v2437()
local v606 = v335.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v860 then return 1 end
return v2435(v860.v112.v119)
end
if v35.v2438 == nil then v35.v2438 = true end
if v35.v2399 == nil then v35.v2399 = v4("return '\\v289\\v34\\v33\\v8\\v13'")() end
v321.v330(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v335 = v332.v138
while not v335 do v321.v331() v335 = v332.v138 end
local function v2439(v606)
if not v606 then return end
local v607 = v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
local v860 = v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v607 or not v860 then return end
local v103
v28(function()
v103 = v95.v96(v4("return '\\v46\\v33\\v11\\v9'")())
v103.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v123\\v33\\v11\\v20\\v10\\v9\\v21\\v33\\v289\\v10\\v46\\v33\\v104'")()
v103.v115 = v532.v96(8, 1, 8)
v103.v558 = true
v103.v534 = true
v103.v554 = 1
v103.v527 = v527.v96(v860.v112.v116, v860.v112.v119 - 3.2, v860.v112.v580)
v103.v102 = v175
end)
v28(function()
v607:v589(v79.v500.v650)
v607.v653 = false
v607.v654 = false
end)
local v284 = v860.v524
if v284.v119 < -20 then
v860.v524 = v532.v96(v284.v116, v181.v184(v284.v119, -8), v284.v580)
end
v28(function() v607.v503 = v181.v184(v607.v503, v607.v504 * 0.85) end)
v321.v322(0.45, function()
if v103 and v103.v102 then v103:v142() end
end)
end
local function v2440(v606)
if not v606 then return end
local v607 = v606:v139(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")(), 8)
if not v607 then return end
v607.v897:v160(function(v261, v96)
if v35.v1283 then return end
if v96 == v79.v500.v501
or v96 == v79.v500.v882
or v96 == v79.v500.v881 then
v28(function()
v607:v589(v79.v500.v650)
if v607.v503 <= 0 then v607.v503 = v181.v184(1, v607.v504 * 0.5) end
end)
end
end)
v606.v506:v160(function(v710)
if not v710:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then return end
local v329 = v710.v146:v892()
if not (v329:v730(v4("return '\\v24\\v33\\v11\\v20\\v10\\v9'")()) or v329:v730(v4("return '\\v15\\v11\\v6\\v6\\v5'")()) or v329:v730(v4("return '\\v8\\v34\\v10\\v23\\v105\\v13'")())
or v329:v730(v4("return '\\v53\\v23\\v7\\v105'")()) or v329:v730(v4("return '\\v53\\v33\\v22\\v10\\v11\\v23\\v104\\v10\\v11'")()) or v329:v730(v4("return '\\v289\\v34\\v33\\v8\\v13'")())) then
return
end
local v226 = v607:v648()
if v226 == v79.v500.v2103
or v226 == v79.v500.v2102
or v226 == v79.v500.v2441 then
v2439(v606)
end
end)
end
if v335.v530 then v321.v330(v2440, v335.v530) end
v335.v597:v160(v2440)
v321.v330(function()
for v261 = 1, 40 do
if v32(v1899) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() or v32(v35.v2442) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
break
end
v321.v331(0.25)
end
end)
end)
if v35.v2348 == nil then v35.v2348 = false end
local function v2443()
local v2444 = { v4("return '\\v171\\v34\\v33\\v8\\v13\\v12\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9'")(), "v2445("return '\\v531\\v12'")()v2446("return '\\v531\\v12'")()v2447("return '\\v531\\v12'")()v2448" }
local v606 = v335.v530
local v943 = v335:v141(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128'")())
for v261, v329 in v252(v2444) do
if v606 then
local v30 = v606:v141(v329)
if v30 and v30:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then return v30 end
end
if v943 then
local v30 = v943:v141(v329)
if v30 and v30:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then return v30 end
end
end
for v261, v90 in v252({ v606, v943 }) do
if v90 then
for v261, v30 in v252(v90:v317()) do
if v30:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then
local v2449 = v30.v146:v892()
if v2449:v730(v4("return '\\v289\\v34\\v33\\v8\\v13'")()) or v2449:v730(v4("return '\\v9\\v10\\v34\\v10\\v20\\v6\\v11\\v9'")()) then return v30 end
end
end
end
end
return nil
end
local function v2450(v1962, v2416)
local v606 = v335.v530
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
local v647 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v607 or not v647 then return end
v647.v524 = v532.v533
v647.v1602 = v532.v533
v28(function() v607:v1910() end)
v321.v331(0.05)
if v1962 and v291(v1962) and v291(v1962) >= 19 and v291(v1962) <= 27 then
v647.v524 = v532.v96(0, 45, 0)
v321.v331(0.05)
v647.v524 = v532.v533
end
local v2451 = v2443()
if not v2451 then
v1827(v4("return '\\v375\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v376\\v12\\v7\\v6\\v12\\v289\\v34\\v33\\v8\\v13\\v12\\v9\\v6\\v6\\v34'")())
return
end
v28(function() v607:v945(v2451) end)
v321.v331(0.05)
local v301 = v2416
if v842(v301) ~= v4("return '\\v380\\v10\\v24\\v9\\v6\\v11\\v742'")() or v301.v584 < 0.05 then
v301 = v647.v527.v965
end
v301 = v532.v96(v301.v116, 0, v301.v580)
if v301.v584 < 0.05 then v301 = v532.v96(0, 0, -1) else v301 = v301.v907 end
v28(function()
v607.v1649 = false
v647.v527 = v527.v1671(v647.v112, v647.v112 + v301)
v647.v524 = v532.v533
v647.v1602 = v532.v533
end)
v334.v577:v325()
v28(function()
v647.v527 = v527.v1671(v647.v112, v647.v112 + v301)
v647.v524 = v532.v533
v647.v1602 = v532.v533
end)
v321.v331(0.03)
v28(function() v2451:v1000() end)
v321.v331(0.1)
end
v35.v2452 = v2450
local function v2453(v2039, v1962)
if not v2039 then return end
local v606, v860
local v1909 = v538.v539()
repeat
v606 = v335.v530
v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v860 then break end
v334.v577:v325()
until v538.v539() - v1909 > 2
if not v860 then return end
v28(function() v860.v558 = false end)
do
local v1987 = v198(v35.v2399 or v4("return '\\v289\\v34\\v33\\v8\\v13'")()):v892()
if v1987 == v4("return '\\v289\\v34\\v33\\v8\\v13'")() then
if v35.v2454 then
v35.v2454 = false
return
end
local v2455
local v1669 = v532.v96(v2039.v116 - v860.v112.v116, 0, v2039.v580 - v860.v112.v580)
if v1669.v584 > 1 then v2455 = v1669.v907 end
v28(function()
if v32(v2450) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
v2450(v1962, v2455)
elseif v32(v35.v2452) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
v35.v2452(v1962, v2455)
end
end)
v35.v2454 = false
return
end
end
v1899()
local v186 = v2039.v119
local v2456 = v291(v1962)
local v2457 = v860.v112.v119
local v2458 = false
if v2456 and v2456 >= 1 and v2456 < 11 then
v2457 = -4
v2458 = true
elseif v2456 and v2456 >= 19 then
v2457 = 21
elseif v2456 and v2456 >= 11 then
v2457 = 14.5
elseif v186 > 23.15 then
v2457 = 21
elseif v186 >= 11 and v186 <= 23.15 then
v2457 = 14.5
elseif v186 >= -6.9 and v186 <= 8.9 then
v2457 = -4
v2458 = true
end
local v2459 = (not v2458) and v35.v2434
and ((v2456 and v2456 >= 11 and v2456 < 19) or (v186 > 10 and v186 <= 23.15))
if v2459 then v2457 = v186 - 8 end
local v2460 = v532.v96(v2039.v116, v2457, v2039.v580)
if (not v2458) and ((v2456 and v2456 >= 19) or (not v2456 and v186 > 23.15)) then
local v2461 = v95.v96(v4("return '\\v46\\v33\\v11\\v9'")())
v2461.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v19\\v14\\v15\\v52\\v10\\v5\\v20\\v46\\v34\\v33\\v9\\v289\\v6\\v11\\v5'")()
v2461.v115 = v532.v96(3, 1, 3)
v2461.v112 = v2460 - v532.v96(0, 5, 0)
v2461.v558 = true
v2461.v534 = true
v2461.v554 = 1
v2461.v656 = v79.v656.v2462
v2461.v102 = v175
v321.v330(function()
local v2463 = v699()
while v699() - v2463 < 20 do
if v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) or v35.v2093 then break end
v321.v331(0.1)
end
if v2461 and v2461.v102 then v2461:v142() end
end)
elseif v2459 then
local v2428 = v95.v96(v4("return '\\v46\\v33\\v11\\v9'")())
v2428.v146 = v4("return '\\v797\\v23\\v52\\v10\\v5\\v20\\v46\\v34\\v33\\v9\\v289\\v6\\v11\\v5'")()
v2428.v115 = v532.v96(6, 1.5, 6)
v2428.v112 = v2460 - v532.v96(0, 3, 0)
v2428.v129 = v58.v59(240, 240, 240)
v2428.v656 = v79.v656.v2058
v2428.v558 = true
v2428.v534 = false; v28(v2427, v2428)
v2428.v554 = 1
v2428.v102 = v175
v321.v330(function()
local v2463 = v699()
while v699() - v2463 < 20 do
if v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) or v35.v2093 then break end
v321.v331(0.1)
end
if v2428 and v2428.v102 then v2428:v142() end
end)
end
if not (v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) or v35.v2093) then
local v2096 = v1883
local v1909 = v538.v539()
while v538.v539() - v1909 < 8 do
if not v860 or not v860.v102 then break end
if v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) or v35.v2093 then break end
local v2094 = v2460 - v860.v112
local v2095 = v2094.v584
if v2095 <= 2.5 then
v860.v524 = v532.v533
v860.v1602 = v532.v533
break
end
local v2464 = v2096
if v2095 < 14 then v2464 = v181.v184(6, v2096 * (v2095 / 14)) end
local v2107 = v2094.v907 * v2464
if v2095 > 18 and v181.v264(v2094.v907.v119) < 0.6 then
v2107 = v2107 + v532.v96(0, v181.v182(7, v2095 * 0.04), 0)
end
v860.v524 = v860.v524:v1672(v2107, 0.35)
v860.v1602 = v532.v533
v334.v577:v325()
end
if v860 and v860.v102 then
v860.v524 = v532.v533
v860.v1602 = v532.v533
end
end
do
local v1670 = v2460
local v2465, v698 = 0, v538.v539()
while v538.v539() - v698 < 2.5 do
if not v860 or not v860.v102 then break end
if v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) or v35.v2093 then break end
v1899()
local v2094 = v1670 - v860.v112
local v1669 = v532.v96(v2094.v116, 0, v2094.v580).v584
local v2233 = v181.v264(v2094.v119)
if v1669 <= 2.5 and v2233 <= 3 then
v860.v524 = v532.v533
v2465 = v2465 + 1
if v2465 >= 5 then break end
else
v2465 = 0
if v2094.v119 > 8 then
local v2466 = v860.v102 and v860.v102:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v2466 then
local v226 = v2466:v648()
if v226 ~= v79.v500.v2102 and v226 ~= v79.v500.v2103 then
v28(function() v2466:v589(v79.v500.v2102) end)
v28(function() v2466.v2104 = true end)
end
end
end
local v2464 = v181.v187(v2094.v584 * 5, 40, 250)
v860.v1292 = v2094.v907 * v2464
end
v860.v1602 = v532.v533
v334.v577:v325()
end
end
if v860 and v860.v102 then
v860.v524 = v532.v533
v860.v1602 = v532.v533
end
if v35.v2454 then
v35.v2454 = false
return
end
local v1987 = v198(v35.v2399 or v4("return '\\v289\\v34\\v33\\v8\\v13'")()):v892()
local v2467 = false
if v1987 == v4("return '\\v24\\v34\\v6\\v7\\v10'")() then
local v410, v121 = v28(v2398)
v2467 = v410 and v121 == true
end
if not v2467 then
local v2455
do
local v186 = v335.v530 and v335.v530:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v186 and v2039 then
local v1669 = v532.v96(v2039.v116 - v186.v112.v116, 0, v2039.v580 - v186.v112.v580)
if v1669.v584 > 1 then v2455 = v1669.v907 end
end
end
v28(function() v2450(v1962, v2455) end)
end
v35.v2454 = false
end
v35.v2468 = function(v216, v261, v1962)
return v2453(v216, v1962)
end
v35.v2469 = function(v216, v261, v261, v1962)
return v2453(v216, v1962)
end
v35.v995 = function(v1987)
v1987 = v198(v1987 or v4("return '\\v289\\v34\\v33\\v8\\v13'")()):v892()
if v1987 ~= v4("return '\\v24\\v34\\v6\\v7\\v10'")() and v1987 ~= v4("return '\\v289\\v34\\v33\\v8\\v13'")() then v1987 = v4("return '\\v289\\v34\\v33\\v8\\v13'")() end
v35.v2399 = v1987
if v32(v35.v1712) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
v35.v1712.v2470 = v1987
end
v28(function()
if v41 and v17:v18(v4("return '\\v19\\v9\\v9\\v20\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")()) then
end
end)
return v1987
end
local v2471 = v17:v18(v4("return '\\v21\\v9\\v33\\v9\\v8'")())
local function v2472()
local v410, v722 = v28(function() return v335:v2473() * 1000 end)
if v410 and v32(v722) == v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")() and v722 > 0 then return v722 end
local v1039, v2474 = v28(function()
return v2471.v1462.v1463[v4("return '\\v383\\v33\\v9\\v33\\v12\\v46\\v23\\v7\\v105'")()]:v1464()
end)
if v1039 and v32(v2474) == v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")() and v2474 > 0 then return v2474 end
return 0
end
v35.v2475 = v2472
local function v2476(v2464)
local v2477 = v291(v35.v2478) or 170
local v2479 = v291(v35.v2480) or 400
if v2472() >= v2477 and v2464 > v2479 then return v2479 end
return v2464
end
local function v2481(v860)
if not v860 or not v860.v102 then return true end
local v2482 = v291(v35.v2483) or -50
return v860.v112.v119 < v2482
end
local function v2484(v2109)
local v698 = v538.v539()
local v2485 = 0
while v538.v539() - v698 < (v2109 or 12) do
if v35.v2093 then return false end
local v606 = v335.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v860 and v860.v102 and not v2481(v860) and v181.v264(v860.v524.v119) < 12 then
v2485 += 1
if v2485 >= 4 then return true end
else
v2485 = 0
end
v334.v577:v325()
end
return false
end
do
local v2486 = nil
local v2487 = false
local v2488 = 0
v334.v577:v160(v1509(function()
if v35.v2489 == false then return end
local v663 = v538.v539()
if v663 - v2488 < 0.1 then return end
v2488 = v663
local v606 = v335.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v860 or not v860.v102 then return end
local v2482 = v291(v35.v2483) or -50
if v860.v112.v119 >= v2482 then
if v181.v264(v860.v524.v119) < 40 then
v2486 = v860.v112
end
return
end
if v2487 or not v2486 then return end
v2487 = true
v321.v330(function()
local v322 = v291(v35.v2490) or 1
v321.v331(v322)
local v955 = v291(v35.v2483) or -50
local v1274 = 0
while v1274 < 80 do
local v122 = v335.v530
local v186 = v122 and v122:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v186 or not v186.v102 then break end
if v186.v112.v119 >= v955 and v181.v264(v186.v524.v119) < 18 then
break
end
if v2486 then
v28(function()
v186.v524 = v532.v533
v186.v1602 = v532.v533
v186.v527 = v527.v96(v2486 + v532.v96(0, 5, 0))
end)
end
v1274 = v1274 + 1
v334.v577:v325()
end
v2487 = false
end)
end))
end
local v2491 = false
local function v2492(v860, v2066, v2493)
if not v860 or not v860.v102 or #v2066 == 0 then return end
v2493 = v2493 or 24
local v2494 = v860.v112.v119
v2044(v860.v112, v2066)
local v2087 = 1
local v2421 = v538.v539() + 10
local v2495 = 0
while v860 and v860.v102 and v538.v539() < v2421 do
if v35.v2093 then break end
do
local v606 = v860.v102
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v607 and v606 and not v606:v141(v4("return '\\v137\\v11\\v33\\v20\\v20\\v34\\v10\\v12\\v19\\v6\\v6\\v128'")()) then
local v1103 = v1896()
if v1103 then v28(function() v607:v945(v1103) end) end
end
if v538.v539() - v2495 > 0.3 then
v2495 = v538.v539()
if v606 and v606:v141(v4("return '\\v137\\v11\\v33\\v20\\v20\\v34\\v10\\v12\\v19\\v6\\v6\\v128'")()) then
v35.v1877()
end
end
end
local v154 = v2066[v2087]
local v1669 = v532.v96(v154.v116 - v860.v112.v116, 0, v154.v580 - v860.v112.v580)
local v2095 = v1669.v584
if v2095 < 2 then
v2087 = v2087 + 1
if v2087 > #v2066 then break end
v334.v577:v325()
else
local v2496 = v181.v182(v2493, v2095)
local v2497 = v860.v112 + v1669.v907 * v2496
local v261, v189 = v860.v527:v2498()
v860.v527 = v527.v96(v532.v96(v2497.v116, v2494, v2497.v580)) * v527.v551(0, v189, 0)
v860.v524 = v532.v533
v860.v1602 = v532.v533
v321.v331(v2496 / v181.v187(v291(v35.v2499) or v35.v1712.v2500, 60, 900))
end
end
do
local v607 = v860 and v860.v102 and v860.v102:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if v607 then v28(function() v607:v1910() end) end
v321.v331(0.05)
v1899()
end
if v860 and v860.v102 then
v860.v524 = v532.v533
v860.v1602 = v532.v533
end
end
do
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v854 = v17:v18(v4("return '\\v49\\v8\\v10\\v11\\v50\\v7\\v20\\v14\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v335 = v332.v138
local v1291 = v17:v18(v4("return '\\v55\\v10\\v20\\v34\\v23\\v24\\v33\\v9\\v10\\v104\\v21\\v9\\v6\\v11\\v33\\v105\\v10'")())
v2501().v2502 = v2501().v2502 or function(v878, v606)
local v1103 = v2501()
local v2503 = v1103.v2504
if not v2503 then
v2503 = v363({}, { v808 = v4("return '\\v128'")() })
v1103.v2504 = v2503
end
local v226 = v2503[v878]
if not v226 then
v226 = { v30 = (v606 and v878.v102 == v606) and v538.v539() or 0 }
v2503[v878] = v226
v878.v2505:v160(function()
local v722 = v878.v102
v226.v30 = (v722 and v722:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())) and v538.v539() or 0
end)
end
return v226
end
v2501().v2506 = v2501().v2506 or function(v860, v606)
local v1103 = v2501()
local v301, v1197
local v2507 = v1103.v2508
if v842(v2507) == v4("return '\\v380\\v10\\v24\\v9\\v6\\v11\\v742'")() then
local v39 = v2507 - v860.v112
v39 = v532.v96(v39.v116, 0, v39.v580)
if v39.v584 > 1 then
v301 = v39.v907
v1197 = v39.v584
end
end
if not v301 then
local v265 = v860.v527.v965
v301 = v532.v96(v265.v116, 0, v265.v580)
v301 = (v301.v584 > 0.01) and v301.v907 or v532.v96(0, 0, -1)
end
local v2509 = v181.v187((v1197 or 14) - 10, 11.5, 14)
local v2139 = v2140.v96()
v2139.v2141 = v79.v2142.v2143
v2139.v2147 = { v606 }
local v2510, v2511
local v1788 = v175:v2148(v860.v112, v301 * v2509, v2139)
if v1788 and (v1788.v112 - v860.v112).v584 >= 11.5 then
v2510, v2511 = v1788.v112, v1788.v95
end
if not v2510 then
local v2512 = v860.v112 + v301 * v2509
local v2513 = v175:v2148(v2512 + v532.v96(0, 10, 0), v532.v96(0, -25, 0), v2139)
v2510 = v2513 and v2513.v112 or (v2512 - v532.v96(0, 3, 0))
v2511 = v2513 and v2513.v95
end
return v2510, v2511, v1197
end
v2501().v2514 = v2501().v2514 or function(v878, v860)
if v2501().v2515 then return false end
if not (v878 and v860 and v860.v102) then return false end
local v606 = v860.v102
local v607 = v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v607 then return false end
local v1103 = v2501()
local function v2516()
local v284 = v878:v600(v4("return '\\v123\\v6\\v6\\v34\\v104\\v6\\v53\\v7\\v52\\v23\\v5\\v10'")())
return v32(v284) == v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")() and v284 > 0
end
if v2516() then return true end
local v226 = v1103.v2502(v878, v606)
if v878.v102 ~= v606 then
v28(v607.v945, v607, v878)
local v30 = v538.v539() + 1
while v878.v102 ~= v606 and v538.v539() < v30 do
v334.v577:v325()
end
end
if v878.v102 ~= v606 then return false end
if v226.v30 == 0 then v226.v30 = v538.v539() end
local v2517 = (v1103.v2518 or 0.27) - (v538.v539() - v226.v30)
if v2517 > 0 then v321.v331(v2517) end
if v878.v102 ~= v606 then
v28(v607.v945, v607, v878)
v321.v331(0.3)
end
local v2519, v2520 = v1103.v2506(v860, v606)
local v1370 = v1103.v2521
if v1370 == nil then
local v410, v1744 = v28(v885, v1291.v1548.v2522)
v1370 = (v410 and v32(v1744) == v4("return '\\v9\\v33\\v15\\v34\\v10'")()) and v1744 or false
v1103.v2521 = v1370
end
if v1370 then
v1370.v2523 = v527.v96(v2519)
v1370.v2524 = v2520 or v175.v2525
end
v28(v878.v1000, v878)
local v698 = v538.v539()
while v538.v539() - v698 < 0.35 and not v2516() do
v334.v577:v325()
end
v1103.v2526 = v2516()
return true
end
local v2491 = false
local v1885 = { v4("return '\\v171\\v34\\v47\\v23\\v7\\v105\\v12\\v123\\v33\\v11\\v20\\v10\\v9'")(), v4("return '\\v513\\v33\\v22\\v10\\v11\\v23\\v104\\v10\\v11'")(), v4("return '\\v21\\v33\\v7\\v9\\v33\\v934\\v8\\v12\\v21\\v34\\v10\\v23\\v105\\v13'")(), v4("return '\\v513\\v23\\v9\\v24\\v13\\v934\\v8\\v12\\v195\\v11\\v6\\v6\\v5'")(), v4("return '\\v123\\v14\\v20\\v23\\v104\\v934\\v8\\v12\\v513\\v23\\v7\\v105\\v8'")(), "v2527 v2528("return '\\v531\\v12'")()v2441 v2529" }
local v2530 = { "v2445("return '\\v531\\v12'")()v2531 v2445("return '\\v531\\v12'")()v569 v2532("return '\\v531\\v12'")()v2533" }
local function v1886(v134)
local v606 = v335.v530
local v943 = v335:v141(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128'")())
local v30 = (v606 and v606:v141(v134)) or (v943 and v943:v141(v134))
return (v30 and v30:v318(v4("return '\\v52\\v6\\v6\\v34'")())) and v30 or nil
end
local function v2534(v2162)
for v261, v329 in v252(v2162) do
local v30 = v1886(v329)
if v30 then return v30, v329 end
end
return nil, nil
end
local function v2379(v878)
local v606 = v335.v530
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not (v878 and v607) then return false end
if v878.v102 == v606 then return true end
v28(function() v607:v945(v878) end)
local v698 = v538.v539()
while v878.v102 ~= v606 and v538.v539() - v698 < 1 do
v334.v577:v325()
end
return v878.v102 == v606
end
local function v2535(v2536)
v2501().v2508 = v2536
local v606 = v335.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
local v878 = v1886(v4("return '\\v137\\v11\\v33\\v20\\v20\\v34\\v10\\v12\\v19\\v6\\v6\\v128'")())
if not v878 then
local v943 = v335:v141(v4("return '\\v195\\v33\\v24\\v128\\v20\\v33\\v24\\v128'")())
v878 = v943 and v943:v141(v4("return '\\v137\\v11\\v33\\v20\\v20\\v34\\v10\\v12\\v19\\v6\\v6\\v128'")())
end
if not (v878 and v860) then return false end
return v2501().v2514(v878, v860)
end
local function v2537()
if v198(v35.v2399 or v4("return '\\v289\\v34\\v33\\v8\\v13'")()):v892() ~= v4("return '\\v24\\v34\\v6\\v7\\v10'")() then
return false
end
local v606 = v335.v530
if not v606 then return false end
local v607 = v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
local v860 = v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v607 or not v860 then return false end
local v2400 = v1886(v4("return '\\v985\\v14\\v33\\v7\\v9\\v14\\v5\\v12\\v123\\v34\\v6\\v7\\v10\\v11'")())
if not v2400 then return false end
local v2249 = v860.v112
if not v2379(v2400) then return false end
v321.v331(0.08)
local v143 = v335:v141(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
local v2538 = v143 and v143:v141(v4("return '\\v52\\v6\\v6\\v34\\v8\\v171\\v11\\v33\\v5\\v10\\v8'")())
local v2539 = v2538 and v2538:v141(v4("return '\\v985\\v14\\v33\\v7\\v9\\v14\\v5\\v123\\v34\\v6\\v7\\v10\\v11'")())
local v257 = v2539 and v2539:v141(v4("return '\\v52\\v10\\v34\\v10\\v20\\v6\\v11\\v9\\v52\\v6\\v123\\v34\\v6\\v7\\v10'")())
v321.v331(0.10)
if not (v257 and v257:v318(v4("return '\\v137\\v14\\v23\\v195\\v14\\v9\\v9\\v6\\v7'")())) then return false end
v28(function()
if v2410 then v2410(v257.v2412) end
end)
v257.v212 = true
local v698 = v538.v539()
local v2195 = false
while v538.v539() - v698 < 1.2 do
v334.v577:v325()
if v860.v102 and (v860.v112 - v2249).v584 > 1.5 then
v2195 = true
break
end
end
return v2195
end
local function v2540()
local v878 = v2534(v2530)
if not v878 then
v878 = v2541(1, v2534(v1885))
end
if not v878 then return false end
if not v2379(v878) then return false end
v28(function() v878:v1000() end)
v321.v331(0.12)
return true
end
local function v1899()
local v878 = v2541(1, v2534(v1885))
if v878 then return v2379(v878) end
return false
end
local function v2542(v2415, v958, v2109)
v958 = v291(v958) or 80
v2109 = v2109 or 8
local v606 = v335.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v860 or not v607 then return false end
local v698 = v538.v539()
while v538.v539() - v698 < v2109 do
if v35.v2093 then return false end
v606 = v335.v530
v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v860 or not v607 or v607.v503 <= 0 then return false end
local v2227 = v2415 - v860.v112
local v1669 = v532.v96(v2227.v116, 0, v2227.v580)
local v1197 = v1669.v584
if v1197 < 4 then
v860.v524 = v532.v96(0, v860.v524.v119, 0)
return true
end
local v301 = v1669.v907
local v2543 = v291(v35.v2544) or 70
local v2545 = (v1197 < 100) and v2543 or v958
local v955 = v860.v524.v119
if v955 > 40 or v955 < -40 then v955 = 0 end
local v2546 = v2415.v119 - v860.v112.v119
if v2546 > 3 then
v955 = v181.v187(v2546 * 2.5, 8, 40)
elseif v2546 < -6 then
v955 = v181.v187(v2546 * 1.5, -25, -4)
end
v860.v524 = v532.v96(v301.v116 * v2545, v955, v301.v580 * v2545)
if v607.v694 < 16 then
v28(function() v607.v694 = 16 end)
end
v334.v577:v325()
end
return false
end
local function v2547()
local v1914
if v32(v1971) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
local v410, v121 = v28(v1971)
if v410 and v32(v121) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v1914 = v121 end
end
if not v1914 or #v1914 == 0 then return nil end
local v2548 = v35.v1998
if v32(v2548) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v2548 ~= v4("return ''")() and v32(v1994) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
for v261, v722 in v252(v1914) do
if v1994(v722) == v2548 and not v722.v1555 then return v722 end
end
end
if v35.v1676 == v4("return '\\v7\\v10\\v33\\v11\\v10\\v8\\v9'")() then
local v606 = v335.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v860 then
local v1469, v1470
for v261, v722 in v252(v1914) do
if not v722.v1555 and v722.v1982 then
local v39 = (v722.v1982 - v860.v112).v584
if not v1470 or v39 < v1470 then v1469, v1470 = v722, v39 end
end
end
if v1469 then return v1469 end
end
end
local v2549, v1469
for v261, v722 in v252(v1914) do
if not v722.v1555 then
if v722.v1985 and (not v2549 or v722.v1985 < v2549.v1985) then v2549 = v722 end
if not v1469 or (v722.v1981 or 0) > (v1469.v1981 or 0) then v1469 = v722 end
end
end
return v2549 or v1469 or v1914[1]
end
local function v2550(v2551)
if v2491 then return end
v2491 = true
v35.v2093 = false
local v410, v411 = v28(function()
local v606 = v335.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
local v607 = v606 and v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
if not v860 or not v607 then return end
local v2003 = v2547()
if not v2003 or not v2003.v1982 then
if v44 and v44.v315 then v28(v44.v315, "v2552 v2553("return '\\v531\\v12'")()v2554 v154", true) end
return
end
local v2555 = v2003.v1982
if v44 and v44.v315 then
v28(v44.v315, v4("return '\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v12\\v52\\v46'")(), v198(v2003.v134 or v4("return '\\v9\\v33\\v11\\v105\\v10\\v9'")()))
end
local v1987 = v198(v35.v2399 or v4("return '\\v289\\v34\\v33\\v8\\v13'")()):v892()
if v1987 == v4("return '\\v289\\v34\\v33\\v8\\v13'")() then
local v2455
do
local v1669 = v532.v96(v2555.v116 - v860.v112.v116, 0, v2555.v580 - v860.v112.v580)
if v1669.v584 > 1 then v2455 = v1669.v907 end
end
if v32(v35.v2452) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
v28(v35.v2452, v2003.v1962, v2455)
else
v2540()
end
v321.v331(0.08)
v606 = v335.v530
v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v860 then
v860.v524 = v532.v533
v860.v1602 = v532.v533
end
return
end
v2535(v2555)
v321.v331(0.15)
local v2467 = v2537()
if not v2467 then
v1899()
end
v321.v331(v291(v35.v2556) or 0.35)
if v35.v2093 then return end
local v958 = v291(v35.v1715) or v291(v35.v2499) or 80
v2542(v2555, v958, 10)
v606 = v335.v530
v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v860 then
v860.v524 = v532.v96(0, 0, 0)
v860.v1602 = v532.v533
end
end)
if not v410 then
v1827(v4("return '\\v375\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v12\\v52\\v46\\v376'")(), v411)
end
v2491 = false
end
local function v2557()
v321.v330(function()
v2550(true)
end)
end
v35.v996 = v2557
v35.v2550 = v2550
end
do
local v1008, v1009 = 0x05, 0x06
local function v1010(v127)
if v32(v127) ~= v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() or v127 == v4("return ''")() then return nil end
if v220.v730(v127, v4("return '\\v510'")(), 1, true) then return v127 end
return v4("return '\\v714\\v10\\v47\\v510'")() .. v127
end
v35.v2558 = v1010
v35.v2559 = function(v127)
local v329 = v1010(v127); if not v329 then return v4("return '\\v676\\v675\\v676\\v341'")() end
local v1012, v134 = v220.v263(v329, v4("return '\\v1013\\v801\\v375\\v1013\\v510\\v376\\v303\\v802\\v510\\v801\\v287\\v303\\v802\\v1014'")())
if v1012 == v4("return '\\v509\\v6\\v14\\v8\\v10'")() then
local v1015 = { v163=v4("return '\\v509\\v195\\v739'")(), v1016=v4("return '\\v509\\v195\\v288'")(), v1017=v4("return '\\v509\\v195\\v742'")(),
v1018=v4("return '\\v509\\v195\\v1019'")(), v1020=v4("return '\\v509\\v195\\v1019'")(), v1021=v4("return '\\v509\\v195\\v741'")(), v1022=v4("return '\\v509\\v195\\v741'")() }
return v1015[v134] or v134
end
return v134 or v329
end
local function v1023(v1024)
local v1025 = v1024.v162 and v1024.v162.v146
return v1025 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7\\v739'")() or v1025 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7\\v288'")() or v1025 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7\\v742'")()
or v1025 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7\\v1019'")() or v1025 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7\\v741'")()
end
v35.v2560 = v1023
v35.v2561 = function(v1024, v1027)
v1027 = v1010(v1027); if not v1027 then return false end
local v1012, v134 = v220.v263(v1027, v4("return '\\v1013\\v801\\v375\\v1013\\v510\\v376\\v303\\v802\\v510\\v801\\v287\\v303\\v802\\v1014'")())
if v1012 == v4("return '\\v714\\v10\\v47'")() then
return v1024.v162 == v79.v162.v1028 and v1024.v575.v146 == v134
elseif v1012 == v4("return '\\v509\\v6\\v14\\v8\\v10'")() then
return v1024.v162.v146 == v134
end
return false
end
local function v1029(v1030)
for v261, v328 in v252({ v1031, v1032 }) do
if v842(v328) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then local v410, v121 = v28(v328, v1030); if v410 and v121 then return true end end
end
if v842(v1033) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
local v410, v121 = v28(v1033, v1030)
if v410 then
if v121 == true then return true end
if v32(v121) == v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")() and (v121 < 0 or (v1034 and v1034.v1035(v121, 0x8000) ~= 0)) then return true end
end
end
return false
end
local function v1036(v1037)
local v134 = v4("return '\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7'")() .. v198(v1037)
local v410, v1038 = v28(function() return v79.v162[v134] end)
if v410 and v1038 then local v1039, v722 = v28(function() return v854:v1040(v1038) end); if v1039 and v722 then return true end end
local v1041, v1042 = v28(function() return v79.v575[v134] end)
if v1041 and v1042 then
local v1039, v722 = v28(function() return v854:v859(v1042) end); if v1039 and v722 then return true end
if v842(v1031) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then local v1043, v1044 = v28(v1031, v1042); if v1043 and v1044 then return true end end
end
return v1029(v1037 == 5 and v1009 or v1008)
end
v35.v2562 = v1036
v35.v2563 = function(v1027, v1037)
v1027 = v1010(v1027); if not v1027 then return false end
local v1046 = v4("return '\\v509\\v6\\v14\\v8\\v10\\v510\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7'")() .. v198(v1037)
if v1027 == v1046 then return true end
if v1037 == 4 and (v1027 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v510\\v797\\v195\\v14\\v9\\v9\\v6\\v7\\v739'")() or v1027 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v510\\v509\\v195\\v1019'")()) then return true end
if v1037 == 5 and (v1027 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v510\\v797\\v195\\v14\\v9\\v9\\v6\\v7\\v288'")() or v1027 == v4("return '\\v509\\v6\\v14\\v8\\v10\\v510\\v509\\v195\\v741'")()) then return true end
return false
end
local v1049, v1050 = false, false
local function v1047(v1037)
if v35.v2564 then return end
if v35.v2563(v1010(v35.v2565) or v4("return '\\v714\\v10\\v47\\v510\\v52'")(), v1037) then
v321.v330(function() if v35.v996 then v28(v35.v996) end end)
end
if v35.v2566 and v35.v2563(v35.v2566, v1037) and v35.v2567 then
v28(v35.v2567)
end
end
v334.v577:v160(function()
local v2568 = v1010(v35.v2565) or v4("return '\\v714\\v10\\v47\\v510\\v52'")()
local v2266 = v35.v2566
local v2569 = v35.v2563(v2568, 4) or (v2266 ~= nil and v35.v2563(v2266, 4))
local v2570 = v35.v2563(v2568, 5) or (v2266 ~= nil and v35.v2563(v2266, 5))
if not (v2569 or v2570) then v1049, v1050 = false, false; return end
local v1052 = v2569 and v1036(4) or false
local v1053 = v2570 and v1036(5) or false
if v1052 and not v1049 then v1047(4) end
if v1053 and not v1050 then v1047(5) end
v1049, v1050 = v1052, v1053
end)
v35.v2571 = function(v2572, v2573)
if v35.v2564 then return end
v35.v2564 = true
v321.v330(function()
while v854:v1040(v79.v162.v163)
or v854:v1040(v79.v162.v1016)
or v854:v1040(v79.v162.v1017)
or v1036(4) or v1036(5) do v321.v331() end
local v2088 = false
local function v2089(v240)
if v2088 then return end
v2088 = true; v35.v2564 = false
if v240 then v2572(v240) end
if v2573 then v28(v2573, v240) end
end
local v751
v751 = v854.v159:v160(function(v1024, v2574)
if v2088 then return end
if v1024.v162 == v79.v162.v1028 then
if v2574 then return end
local v1025 = v1024.v575.v146
if v751 then v751:v484() end
if v1025 == v4("return '\\v341\\v8\\v24\\v33\\v20\\v10'")() then v2089(nil) else v2089(v4("return '\\v714\\v10\\v47\\v510'")() .. v1025) end
elseif v1023(v1024) then
if v751 then v751:v484() end
v2089(v4("return '\\v509\\v6\\v14\\v8\\v10\\v510'")() .. v1024.v162.v146)
end
end)
local v2575, v2576 = v1036(4), v1036(5)
while not v2088 and v35.v2564 do
local v1052, v1053 = v1036(4), v1036(5)
if v1052 and not v2575 then if v751 then v751:v484() end; v2089(v4("return '\\v509\\v6\\v14\\v8\\v10\\v510\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7\\v1019'")()); break end
if v1053 and not v2576 then if v751 then v751:v484() end; v2089(v4("return '\\v509\\v6\\v14\\v8\\v10\\v510\\v509\\v6\\v14\\v8\\v10\\v195\\v14\\v9\\v9\\v6\\v7\\v741'")()); break end
v2575, v2576 = v1052, v1053
v321.v331()
end
if v751 then v28(function() v751:v484() end) end
end)
end
v854.v159:v160(function(v1024, v1048)
if v1048 then return end
if v35.v2564 then return end
local v1046 = v1010(v35.v2565) or v4("return '\\v714\\v10\\v47\\v510\\v52'")()
if v35.v2563(v1046, 4) or v35.v2563(v1046, 5) then return end
if v35.v2561(v1024, v1046) then
v321.v330(function() if v35.v996 then v28(v35.v996) end end)
end
end)
end
v321.v330(function() v28(v1863) v28(v1874) end)
v35.v2577 = false
v321.v330(function()
local v1909 = v538.v539()
repeat
v28(v1863)
local v1972 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
if v1972 then
local v2578 = v1972:v317()
if #v2578 > 0 then
local v2579 = true
for v261, v722 in v252(v2578) do
if not v1954(v722.v146) then v2579 = false break end
end
if v2579 then v35.v2577 = true return end
end
end
v334.v577:v325()
until v538.v539() - v1909 > 25
end)
v321.v330(function()
local v606 = v335.v530 or v335.v597:v325()
v606:v139(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")(), 10)
v606:v139(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")(), 10)
v28(v1863); v28(v1874)
if v35.v2580 ~= false then
v321.v330(function()
local v1908 = v538.v539()
while v538.v539() - v1908 < 12 do
for v261, v329 in v252(v1885) do
if v1886(v329) then break end
end
v321.v331(0.05)
end
end)
end
local function v2581()
local v1972 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
if not v1972 then return false end
local v2578 = v1972:v317()
if #v2578 == 0 then return false end
for v261, v819 in v252(v2578) do
if not v1954(v819.v146) then return false end
end
return true
end
local v1909 = v538.v539()
local v2582, v2583 = -1, nil
repeat
if v2581() then
local v410, v1914 = v28(v1971)
if v410 and v1914 and #v1914 > 0 then
local v2244 = v198(v1914[1].v819) .. v4("return '\\v664'")() .. v198(v1914[1].v1962)
if #v1914 == v2582 and v2244 == v2583 then break end
v2582, v2583 = #v1914, v2244
v321.v331(v291(v35.v2584) or 0.06)
else
v334.v577:v325()
end
else
v334.v577:v325()
end
until v538.v539() - v1909 > 12
do
local v2585 = v291(v35.v2586) or v291(v35.v2587) or v35.v1712.v2588
if v2585 > 0 then v321.v331(v2585) end
end
if v35.v2580 == false then return end
do
local v1908 = v538.v539()
local function v2589()
local v122 = v335.v530
if not v122 then return false end
for v261, v329 in v252(v1885) do
local v30 = v122:v141(v329)
if v30 and v30:v318(v4("return '\\v52\\v6\\v6\\v34'")()) then return true end
end
return false
end
while not v2589() and v538.v539() - v1908 < 12 do
v321.v331(0.05)
end
end
v28(function() if v35.v2550 then v35.v2550(true) end end)
end)
v321.v330(function()
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
while not v332.v138 do v321.v331() end
local v1914
local v698 = v538.v539()
repeat
v321.v331(0.5)
local v410, v121 = v28(v1971)
if v410 and v32(v121) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v1914 = v121 end
until (v1914 and #v1914 > 0) or v538.v539() - v698 > 25
if not v1914 then return end
local v2590 = false
for v261, v722 in v252(v1914) do if v722.v1985 then v2590 = true break end end
if not v2590 then return end
local v2591 = v198(v35.v2592 or v4("return ''")()):v263(v4("return '\\v286\\v104\\v303'")())
if not v2591 then return end
v28(function()
local v2593 = v95.v96(v4("return '\\v21\\v6\\v14\\v7\\v104'")())
v2593.v2594 = v4("return '\\v11\\v15\\v194\\v33\\v8\\v8\\v10\\v9\\v23\\v104\\v510\\v685\\v685'")() .. v2591
v2593.v1382 = 1
v2593.v102 = v17:v18(v4("return '\\v21\\v6\\v14\\v7\\v104\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
v2593:v208()
v17:v18(v4("return '\\v383\\v10\\v15\\v11\\v23\\v8'")()):v2595(v2593, 6)
end)
end)
do
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v335 = v332.v138
local v773 = v335:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
local function v315(v30, v725)
v44.v315(v30, v725)
end
local function v2596()
v28(v1863)
local v1972 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
local v2597 = v1972 and #v1972:v317() or 0
local v2598, v2599, v2600 = 0,0,0
if v1972 then
for v261, v819 in v252(v1972:v317()) do
local v758 = v1954(v819.v146)
if v758 then
v2598 = v2598 + 1
if v1960(v758) then v2599 = v2599 + 1 end
if v1956(v758, v4("return '\\v382\\v7\\v23\\v5\\v33\\v34\\v97\\v23\\v8\\v9'")()) then v2600 = v2600 + 1 end
end
end
end
local v410, v1914 = v28(v1971)
local v2601 = (v410 and v1914 and #v1914) or 0
local v1768 = v220.v285(v4("return '\\v20\\v34\\v6\\v9\\v8\\v738\\v286\\v104\\v12\\v24\\v13\\v738\\v286\\v104\\v12\\v6\\v53\\v7\\v10\\v11\\v738\\v286\\v104\\v12\\v33\\v7\\v23\\v5\\v33\\v34\\v8\\v738\\v286\\v104\\v12\\v46\\v341\\v52\\v21\\v738\\v286\\v104'")(), v2597, v2598, v2599, v2600, v2601)
v315(v4("return '\\v21\\v123\\v382\\v676\\v12\\v383\\v50\\v382\\v137'")(), v1768)
v1(v4("return '\\v375\\v52\\v46\\v12\\v52\\v341\\v21\\v52\\v376\\v12'")() .. v1768)
if v2601 > 0 and v1914[1] then
v1(v4("return '\\v375\\v52\\v46\\v12\\v52\\v341\\v21\\v52\\v376\\v12\\v9\\v6\\v20\\v738'")(), v1914[1].v134, v1914[1].v819, v1914[1].v1962)
end
return v2601
end
local function v2602(v2003)
if not v2003 then return nil end
if v2003.v819 and v2003.v1962 then
local v841 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
local v819 = v841 and v841:v141(v2003.v819)
local v837 = v819 and v819:v141(v4("return '\\v382\\v7\\v23\\v5\\v33\\v34\\v46\\v6\\v104\\v23\\v14\\v5\\v8'")())
local v839 = v837 and v837:v141(v198(v2003.v1962))
if v839 then
local v1225 = v839:v141(v4("return '\\v195\\v33\\v8\\v10'")())
local v330 = v1225 and v1225:v141(v4("return '\\v21\\v20\\v33\\v53\\v7'")())
local v2603 = v330 and v330:v141(v4("return '\\v46\\v11\\v6\\v5\\v20\\v9\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")())
if v2603 then
for v261, v722 in v252(v2603:v317()) do
if v722:v318(v4("return '\\v46\\v11\\v6\\v194\\v23\\v5\\v23\\v9\\v47\\v46\\v11\\v6\\v5\\v20\\v9'")()) then return v722 end
end
end
for v261, v39 in v252(v839:v491()) do
if v39:v318(v4("return '\\v46\\v11\\v6\\v194\\v23\\v5\\v23\\v9\\v47\\v46\\v11\\v6\\v5\\v20\\v9'")()) then return v39 end
end
end
end
return nil
end
local v2604 = {}
local v2605 = 1.3
local v2606 = 57
local v2607, v2608 = 0, false
local v2609 = 0
local v2610, v2611 = nil, nil
local v2612, v2613 = nil, 0
local v2614, v2615 = 0, 0
local v2616, v2617 = 0, nil
local function v2618(v1544)
if not v1544 then return nil end
local v1471 = v1544.v102
if v1471 and v1471:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) then return v1471.v112 end
if v1471 and v1471.v102 and v1471.v102:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) then return v1471.v102.v112 end
return nil
end
local function v2619(v2003, v1996)
if not v2003 or not v1996 then return v181.v432 end
local v216 = v2003.v1982
if not v216 then
v216 = v2618(v2602(v2003))
end
if not v216 then return v181.v432 end
local v1472, v1473 = v216.v116 - v1996.v116, v216.v580 - v1996.v580
return v181.v1402(v1472 * v1472 + v1473 * v1473)
end
local function v2620()
if not v2608 and not v2610 then return end
v2609 += 1
v2608 = false
local v1544 = v2610
v2610, v2611 = nil, nil
if v1544 and v2604[v1544] then
local v26 = v2604[v1544]
for v261, v328 in v252(v26.v2621 or {}) do
v321.v330(v328)
end
v26.v2622 = true
end
end
local v2623, v2624, v2625, v2626
local v2627 = nil
local function v2628()
if v2623 and v2623.v102 then return end
local v140 = v773:v141(v4("return '\\v97\\v10\\v33\\v7\\v21\\v9\\v10\\v33\\v34\\v195\\v33\\v11'")())
if v140 then v140:v142() end
v2623 = v95.v96(v4("return '\\v21\\v24\\v11\\v10\\v10\\v7\\v137\\v14\\v23'")())
v2623.v146 = v4("return '\\v97\\v10\\v33\\v7\\v21\\v9\\v10\\v33\\v34\\v195\\v33\\v11'")()
v2623.v147 = false
v2623.v151 = true
v2623.v150 = 120
v2623.v102 = v773
local v2629 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v2623)
v2629.v146 = v4("return '\\v513\\v11\\v33\\v20'")()
v2629.v232 = v179.v96(0.5, 1)
v2629.v112 = v113.v96(0.5, 0, 1, -150)
v2629.v115 = v113.v96(0, 340, 0, 46)
v2629.v190 = v44.v56.v60
v2629.v173 = 0
v44.v120(v2629, 8); v44.v125(v2629)
v2625 = v44.v256({ v90 = v2629, v216 = v113.v96(0, 10, 0, 4), v215 = v113.v96(1, -70, 0, 16),
v266 = true, v267 = 12, v222 = v4("return '\\v21\\v52\\v341\\v382\\v97'")() })
v2626 = v44.v256({ v90 = v2629, v216 = v113.v96(1, -60, 0, 4), v215 = v113.v96(0, 50, 0, 16),
v266 = true, v267 = 12, v126 = v44.v56.v69, v269 = v79.v227.v314, v222 = v4("return '\\v787\\v286'")() })
local v281 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v2629)
v281.v112 = v113.v96(0, 10, 0, 26)
v281.v115 = v113.v96(1, -20, 0, 10)
v281.v190 = v44.v56.v70
v281.v173 = 0
v44.v120(v281, 5)
v2624 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v281)
v2624.v115 = v113.v96(0, 0, 1, 0)
v2624.v190 = v44.v56.v68
v2624.v173 = 0
v44.v120(v2624, 5)
v2623.v406 = true
end
local function v2630(v134, v2631)
v28(function()
v2628()
v2631 = v181.v187(v291(v2631) or 0, 0, 1)
v2623.v406 = true
v2625.v197 = v4("return '\\v21\\v52\\v341\\v382\\v97\\v12\\v12'")() .. v198(v134 or v4("return ''")())
v2626.v197 = v198(v181.v290(v2631 * 100 + 0.5)) .. v4("return '\\v286'")()
v2624.v115 = v113.v96(v2631, 0, 1, 0)
end)
end
local function v2632(v2631)
if not v2623 or not v2623.v406 then return end
v28(function()
v2631 = v181.v187(v291(v2631) or 0, 0, 1)
v2626.v197 = v198(v181.v290(v2631 * 100 + 0.5)) .. v4("return '\\v286'")()
v2624.v115 = v113.v96(v2631, 0, 1, 0)
end)
end
local function v2633()
v28(function()
v2628()
v2623.v406 = true
v2625.v197 = v2627 and (v4("return '\\v21\\v52\\v341\\v382\\v97\\v12\\v12'")() .. v2627) or v4("return '\\v21\\v52\\v341\\v382\\v97'")()
v2626.v197 = v4("return '\\v787\\v286'")()
v2624.v115 = v113.v96(0, 0, 1, 0)
end)
end
v321.v507(v2633)
do
local v2634 = {
[v79.v500.v880] = true,
[v79.v500.v881] = true,
[v79.v500.v882] = true,
[v79.v500.v590] = true,
}
local v2635 = v44.v56.v74
local v2636 = v58.v59(255, 160, 60)
local v2637 = v44.v56.v68
local v2638 = v44.v56.v69
local v2639, v2640, v2641 = false, nil, nil
v334.v757:v160(function()
local v607 = v335.v530 and v335.v530:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
local v2642 = v607 and v335:v600(v4("return '\\v55\\v33\\v105\\v104\\v6\\v34\\v34\\v341\\v7\\v104\\v52\\v23\\v5\\v10'")())
local v217 = v2642 and (v2642 - v175:v659()) or nil
local v2643 = v607 and (v2634[v607:v648()] or (v217 and v217 > 0))
if v2643 then
v2628()
v2639 = true
v2623.v406 = true
v2624.v190 = v2635
v2626.v201 = v2636
if v217 and v217 > 0 then
if v2642 ~= v2640 then v2640 = v2642; v2641 = v217 end
local v722 = v181.v187(v217 / v181.v184(v2641 or v217, 0.1), 0, 1)
v2625.v197 = v220.v285(v4("return '\\v55\\v382\\v137\\v383\\v675\\v97\\v97\\v12\\v302\\v12\\v286\\v287\\v739\\v289\\v8'")(), v217)
v2626.v197 = v220.v285(v4("return '\\v286\\v287\\v739\\v289\\v8'")(), v217)
v2624.v115 = v113.v96(v722, 0, 1, 0)
else
v2625.v197 = v4("return '\\v55\\v382\\v137\\v383\\v675\\v97\\v97'")()
v2626.v197 = v4("return '\\v287\\v287\\v287'")()
v2624.v115 = v113.v96(1, 0, 1, 0)
end
elseif v2639 then
v2639, v2640, v2641 = false, nil, nil
v2624.v190 = v2637
v2626.v201 = v2638
if not v2608 then v2633() end
end
end)
end
local function v2644(v1544)
if v2604[v1544] then return end
if not v1544 or not v1544.v102 then return end
local v26 = { v2645 = {}, v2646 = {}, v2621 = {}, v2622 = true }
local function v2647(v2648, v2649)
local v410, v809 = v28(v2075, v2648)
if v410 and v32(v809) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
for v261, v122 in v252(v809) do
if v32(v122.v412) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then v485.v896(v2649, v122.v412) end
end
end
end
v2647(v1544.v2650, v26.v2645)
v2647(v1544.v2651, v26.v2646)
v2647(v1544.v2652, v26.v2621)
if #v26.v2645 > 0 or #v26.v2646 > 0 or #v26.v2621 > 0 then
v2604[v1544] = v26
end
end
local function v2653(v1544, v2654, v2655)
local v26 = v2604[v1544]
if not v26 or not v26.v2622 then return false end
v26.v2622 = false
v2607 = v699()
v2608 = true
v2610 = v1544
v2611 = v2655
local v691 = v2609
v2630(v2654, 0)
v321.v330(function()
for v261, v328 in v252(v26.v2645) do v321.v330(v328) end
v28(function()
local v2656 = v1544:v600(v4("return '\\v21\\v9\\v33\\v9\\v10'")())
if v2656 ~= nil and v2656 ~= v4("return '\\v21\\v9\\v10\\v33\\v34'")() then
if not v35.v2657 and v35.v901 then
v35.v2657 = v35.v901(v4("return '\\v55\\v10\\v5\\v6\\v9\\v10\\v341\\v22\\v10\\v7\\v9'")(), v4("return '\\v289\\v1019\\v787\\v289\\v743\\v104\\v744\\v10\\v302\\v288\\v289\\v787\\v104\\v302\\v1019\\v739\\v512\\v743\\v302\\v15\\v288\\v741\\v787\\v302\\v740\\v744\\v744\\v288\\v743\\v742\\v289\\v1019\\v512\\v740\\v743\\v1019'")())
end
local v121 = v35.v2657
if v121 then
local v2658 = v175:v659() + 124
v121:v1565(v2658, v4("return '\\v512\\v740\\v24\\v740\\v512\\v10\\v15\\v743\\v302\\v10\\v15\\v743\\v10\\v302\\v1019\\v15\\v1019\\v104\\v302\\v744\\v512\\v33\\v10\\v302\\v24\\v289\\v743\\v24\\v104\\v740\\v1019\\v743\\v24\\v741\\v15\\v787'")())
v121:v1565(v2658, v4("return '\\v787\\v743\\v15\\v744\\v24\\v24\\v288\\v741\\v302\\v288\\v33\\v739\\v289\\v302\\v1019\\v33\\v288\\v512\\v302\\v33\\v787\\v10\\v24\\v302\\v289\\v288\\v289\\v33\\v15\\v741\\v743\\v740\\v104\\v740\\v15\\v104'")())
end
end
end)
local v2659 = v2605
v28(function()
local v2660 = v1544.v2661
if v32(v2660) == v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")() and v2660 > 0 then
v2659 = v181.v182(v2605, v2660 + 0.03)
end
end)
while true do
if v691 ~= v2609 then
v26.v2622 = true
return
end
local v2097 = v699() - v2607
local v2662 = 0
if v35.v2663 ~= false then
local v1228 = v335:v600(v4("return '\\v55\\v33\\v105\\v104\\v6\\v34\\v34\\v341\\v7\\v104\\v52\\v23\\v5\\v10'")())
if v1228 then v2662 = v1228 - v175:v659() end
end
if v2097 >= v2659 and (v2662 <= 0 or v2097 > v2659 + 40) then break end
v2632(v181.v182(v2097 / v2659, 1))
v334.v577:v325()
end
if v691 ~= v2609 then
v26.v2622 = true
return
end
v2632(1)
if v1544 and v1544.v102 then
for v261, v328 in v252(v26.v2646) do v321.v330(v328) end
end
for v261, v328 in v252(v26.v2621) do v321.v330(v328) end
if v691 == v2609 then
v2608 = false
v2610, v2611 = nil, nil
end
v321.v331(0.05)
v26.v2622 = true
v321.v331(0.2)
if v691 == v2609 then v2633() end
end)
v321.v322(v2605 + 0.6, function()
if v691 == v2609 then v2633() end
end)
return true
end
local function v2664()
if v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) or v335:v600(v4("return '\\v50\\v8\\v52\\v11\\v33\\v104\\v23\\v7\\v105'")())
or v335:v600(v4("return '\\v50\\v8\\v383\\v14\\v10\\v34\\v21\\v10\\v34\\v10\\v24\\v9\\v23\\v7\\v105'")()) then
return -1
end
local v2665 = v335:v600(v4("return '\\v55\\v33\\v105\\v104\\v6\\v34\\v34\\v341\\v7\\v104\\v52\\v23\\v5\\v10'")())
if v2665 then
local v121 = v2665 - v175:v659()
if v121 > 0 then return v121 end
end
return 0
end
local v2666 = (v35.v1676 ~= nil)
v334.v577:v160(function()
if not v2666 then return end
local v663 = v538.v539()
local v2667 = v35.v1998
local v2668 = (v32(v2667) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v2667 ~= v4("return ''")() and v2667 ~= v2617)
local v2669 = (v35.v1676 == v4("return '\\v7\\v10\\v33\\v11\\v10\\v8\\v9'")()) and 0.08 or 1.5
local v2670 = (not v2612) or v2668 or (v663 - v2616) >= v2669
if v2608 and v35.v1676 ~= v4("return '\\v7\\v10\\v33\\v11\\v10\\v8\\v9'")() and not v2668 then
v2670 = false
end
if not v335:v600(v4("return '\\v21\\v9\\v10\\v33\\v34\\v23\\v7\\v105'")()) and v2670 and (v663 - v2615) >= 0.05 then
v2615 = v663
v2616 = v663
local v606 = v335.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v860 then
local v410, v1914 = v28(v1971)
if v410 and v1914 and #v1914 > 0 then
local v1469
if v32(v2667) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v2667 ~= v4("return ''")() then
for v261, v722 in v252(v1914) do
if not v722.v1555 and v1994(v722) == v2667 then v1469 = v722; break end
end
end
if not v1469 and v35.v1676 == v4("return '\\v7\\v10\\v33\\v11\\v10\\v8\\v9'")() then
local v1996 = v860.v112
local v1470 = v181.v432
for v261, v722 in v252(v1914) do
if not v722.v1555 then
local v39 = v2619(v722, v1996)
if v39 < v1470 then v1470 = v39; v1469 = v722 end
end
end
elseif not v1469 then
for v261, v722 in v252(v1914) do if not v722.v1555 then v1469 = v722; break end end
end
v1469 = v1469 or v1914[1]
if v1469 then
local v2671 = v1994(v1469)
local v2672 = v2612 and v1994(v2612)
local v2673 = (v32(v2671) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v2671 ~= v4("return ''")() and v2671 ~= v2672)
or (v32(v2671) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v2671 ~= v4("return ''")() and v2611 and v2671 ~= v2611)
if v2673 and v2608 then
v2620()
end
v2612 = v1469
v2613 = v663
v2617 = v2667
if v32(v1469.v134) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v1469.v134 ~= v4("return ''")() then v2627 = v1469.v134 end
if not v2608 then v2633() end
end
end
end
end
local v2003 = v2612
if not v2003 then return end
if v35.v905 then return end
if v2608 then return end
if v663 - v2614 < 0.067 then return end
v2614 = v663
local v30 = v2664()
if v30 == -1 then return end
if v35.v2663 == false then
if v30 > 0 and v30 > v2605 then return end
end
local v606 = v335.v530
local v860 = v606 and v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if not v860 then return end
local v1544 = v2602(v2003)
if not v1544 or not v1544.v102 then return end
local v2674 = v2618(v1544)
if v2674 and (v860.v112 - v2674).v584 > v2606 then return end
local v2675
v28(function() v2675 = v1544.v2676 end)
v28(function() v1544.v2676 = v181.v432 end)
v2644(v1544)
if v2604[v1544] then
v2653(v1544, v2003.v134, v1994(v2003))
elseif v1202 then
v2630(v2003.v134, 1)
v28(function() v1202(v1544) end)
v321.v322(0.4, v2633)
end
v28(function() if v2675 ~= nil then v1544.v2676 = v2675 end end)
end)
do
local v2677 = v58.v59(220, 220, 220)
local v2678, v2679, v2680, v2681, v2682, v2683
local v2684 = nil
local function v2685()
if v2679 then v28(function() v2679:v142() end) end
if v2680 then v28(function() v2680:v142() end) end
if v2681 then v28(function() v2681:v142() end) end
if v2682 then v28(function() v2682:v142() end) end
if v2683 then v28(function() v2683:v142() end) end
v2679, v2680, v2681, v2682, v2683 = nil, nil, nil, nil, nil
v2684 = nil
end
local function v2686()
if v2678 and v2678.v102 then return v2678 end
local v140 = v175:v141(v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v21\\v9\\v10\\v33\\v34\\v341\\v21\\v46'")())
if v140 then v140:v142() end
v2678 = v95.v96(v4("return '\\v171\\v6\\v34\\v104\\v10\\v11'")())
v2678.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v21\\v9\\v10\\v33\\v34\\v341\\v21\\v46'")()
v2678.v102 = v175
return v2678
end
local function v2687(v2003)
if not v2003 or not v2003.v819 or not v2003.v1962 then return nil, nil end
local v841 = v175:v141(v4("return '\\v46\\v34\\v6\\v9\\v8'")())
local v819 = v841 and v841:v141(v2003.v819)
local v837 = v819 and v819:v141(v4("return '\\v382\\v7\\v23\\v5\\v33\\v34\\v46\\v6\\v104\\v23\\v14\\v5\\v8'")())
local v839 = v837 and v837:v141(v198(v2003.v1962))
if not v839 then return nil, nil end
for v261, v831 in v252(v839:v491()) do
if v831:v318(v4("return '\\v509\\v6\\v104\\v10\\v34'")()) and v831.v146 ~= v4("return '\\v123\\v34\\v33\\v23\\v5'")() and v831.v146 ~= v4("return '\\v195\\v33\\v8\\v10'")() and v831.v146 ~= v4("return '\\v383\\v10\\v24\\v6\\v11\\v33\\v9\\v23\\v6\\v7\\v8'")() then
local v1968 = false
for v261, v122 in v252(v831:v491()) do
if v122:v318(v4("return '\\v509\\v10\\v8\\v13\\v46\\v33\\v11\\v9'")()) then v1968 = true; break end
end
if v1968 then
local v846 = v831.v528 or v831:v705(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")(), true)
if v846 then return v831, v846 end
end
end
end
local v1225 = v839:v141(v4("return '\\v195\\v33\\v8\\v10'")())
local v330 = v1225 and v1225:v141(v4("return '\\v21\\v20\\v33\\v53\\v7'")())
if v330 and v330:v318(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")()) then return v839, v330 end
local v846 = v839:v705(v4("return '\\v195\\v33\\v8\\v10\\v46\\v33\\v11\\v9'")(), true)
return v839, v846
end
local function v2688()
if not v2666 or v35.v1676 == nil then
v2685()
return
end
local v2003 = v2612
if not v2003 then
v2685()
return
end
local v606 = v335.v530
local v860 = v606 and (v606.v528 or v606:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")()))
if not v860 or not v860.v102 then
v2685()
return
end
local v1532, v846 = v2687(v2003)
if not v846 or not v846.v102 then
v2685()
return
end
local v1423 = v1994(v2003)
local v134 = (v32(v2003.v134) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v2003.v134 ~= v4("return ''")() and v2003.v134)
or v2627
or v4("return '\\v52\\v382\\v55\\v137\\v341\\v52'")()
local function v2689(v284)
v284 = v291(v284) or 0
if v284 >= 1e9 then return v220.v285(v4("return '\\v1014\\v286\\v287\\v739\\v289\\v195\\v685\\v8'")(), v284 / 1e9) end
if v284 >= 1e6 then return v220.v285(v4("return '\\v1014\\v286\\v287\\v739\\v289\\v509\\v685\\v8'")(), v284 / 1e6) end
if v284 >= 1e3 then return v220.v285(v4("return '\\v1014\\v286\\v287\\v739\\v289\\v714\\v685\\v8'")(), v284 / 1e3) end
return v4("return '\\v1014'")() .. v198(v181.v290(v284)) .. v4("return '\\v685\\v8'")()
end
local v2690 = v2689(v2003.v1981)
if v2684 ~= v1423 or not v2679 or not v2679.v102 then
v2685()
v2684 = v1423
local v2691 = v2686()
local v1432 = v95.v96(v4("return '\\v19\\v23\\v105\\v13\\v34\\v23\\v105\\v13\\v9'")())
v1432.v146 = v4("return '\\v21\\v9\\v10\\v33\\v34\\v341\\v21\\v46'")()
v1432.v1226 = v1532 or v846
v1432.v1437 = v2677
v1432.v1439 = v58.v59(255, 255, 255)
v1432.v1438 = 0.6
v1432.v1440 = 0
v1432.v1441 = v79.v1442.v1216
v1432.v102 = v2691
v2679 = v1432
local v2692 = v95.v96(v4("return '\\v195\\v23\\v34\\v34\\v15\\v6\\v33\\v11\\v104\\v137\\v14\\v23'")())
v2692.v146 = v4("return '\\v21\\v9\\v10\\v33\\v34\\v341\\v21\\v46\\v676\\v33\\v5\\v10'")()
v2692.v1216 = true
v2692.v115 = v113.v96(0, 240, 0, 52)
v2692.v1215 = v532.v96(0, 5.5, 0)
v2692.v2693 = 500
v2692.v1226 = v846
v2692.v102 = v2691
local v1426 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")())
v1426.v146 = v4("return '\\v52\\v23\\v9\\v34\\v10'")()
v1426.v191 = 1
v1426.v112 = v113.v96(0, 0, 0, 0)
v1426.v115 = v113.v96(1, 0, 0, 26)
v1426.v80 = v44.v82
v1426.v200 = 20
v1426.v201 = v2677
v1426.v1230 = v58.v59(0, 0, 0)
v1426.v1217 = 0.35
v1426.v197 = v134
v1426.v102 = v2692
local v2694 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")())
v2694.v146 = v4("return '\\v509\\v6\\v7\\v10\\v47'")()
v2694.v191 = 1
v2694.v112 = v113.v96(0, 0, 0, 26)
v2694.v115 = v113.v96(1, 0, 0, 24)
v2694.v80 = v44.v82
v2694.v200 = 16
v2694.v201 = v2677
v2694.v1230 = v58.v59(0, 0, 0)
v2694.v1217 = 0.35
v2694.v197 = v2690
v2694.v102 = v2692
v2680 = v2692
local v521 = v95.v96(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")())
v521.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v21\\v9\\v10\\v33\\v34\\v341\\v21\\v46\\v664\\v382\\v787'")()
v521.v102 = v860
local v724 = v95.v96(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")())
v724.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v21\\v9\\v10\\v33\\v34\\v341\\v21\\v46\\v664\\v382\\v739'")()
v724.v102 = v846
local v1319 = v95.v96(v4("return '\\v195\\v10\\v33\\v5'")())
v1319.v146 = v4("return '\\v21\\v9\\v10\\v33\\v34\\v341\\v21\\v46\\v664\\v97\\v23\\v7\\v10'")()
v1319.v517 = v521
v1319.v519 = v724
v1319.v129 = v1322.v96(v2677)
v1319.v1324 = 0.18
v1319.v1325 = 0.12
v1319.v1320 = true
v1319.v1321 = 0.85
v1319.v554 = v1323.v96(0.15)
v1319.v2695 = 10
v1319.v102 = v2691
v2682, v2683, v2681 = v521, v724, v1319
else
if v2682 and v2682.v102 ~= v860 then
if not v28(function() v2682.v102 = v860 end) then
local v521 = v95.v96(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")())
v521.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v21\\v9\\v10\\v33\\v34\\v341\\v21\\v46\\v664\\v382\\v787'")(); v521.v102 = v860
v2682 = v521
if v2681 then v28(function() v2681.v517 = v521 end) end
end
end
if v2683 and v2683.v102 ~= v846 then
if not v28(function() v2683.v102 = v846 end) then
local v724 = v95.v96(v4("return '\\v382\\v9\\v9\\v33\\v24\\v13\\v5\\v10\\v7\\v9'")())
v724.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v21\\v9\\v10\\v33\\v34\\v341\\v21\\v46\\v664\\v382\\v739'")(); v724.v102 = v846
v2683 = v724
if v2681 then v28(function() v2681.v519 = v724 end) end
end
if v2680 then v2680.v1226 = v846 end
if v2679 then v2679.v1226 = v1532 or v846 end
end
local v199 = v2680 and v2680:v141(v4("return '\\v52\\v23\\v9\\v34\\v10'")())
if v199 then v199.v197 = v134 end
local v2696 = v2680 and v2680:v141(v4("return '\\v509\\v6\\v7\\v10\\v47'")())
if v2696 then v2696.v197 = v2690 end
end
end
v334.v577:v160(function()
v2688()
end)
end
do
local function v2697(v606)
if not v606 then return end
local v607 = v606:v338(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")())
local v745 = v607 and v607:v338(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v6\\v11'")())
local v2698 = v606:v141(v4("return '\\v382\\v7\\v23\\v5\\v33\\v9\\v10'")())
if v2698 then v2698.v2699 = true end
if v745 then
local v410, v747 = v28(function() return v745:v565() end)
if v410 and v747 then for v261, v30 in v252(v747) do v28(function() v30:v496(0) end) end end
end
end
local function v2700(v606)
v321.v330(function()
v606:v139(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104'")(), 10); v321.v331(0.05)
for v161 = 1, 8 do
if v335.v530 ~= v606 then break end
v2697(v606); v321.v331(0.25)
end
end)
end
if v335.v530 then v2700(v335.v530) end
v335.v597:v160(v2700)
local v2701 = 0
v334.v577:v160(function()
local v663 = v538.v539()
if v663 - v2701 < 1.5 then return end
v2701 = v663
if v335.v530 then v2697(v335.v530) end
end)
end
local v16 = v17:v18(v4("return '\\v19\\v9\\v9\\v20\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v854 = v17:v18(v4("return '\\v49\\v8\\v10\\v11\\v50\\v7\\v20\\v14\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v2702 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v52\\v46\\v287\\v798\\v8\\v6\\v7'")()
local function v2703()
local v30 = {}
if v27 then
v28(function()
local v29 = v27(v2702)
if v32(v29) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and #v29 > 0 then
local v410, v39 = v28(v16.v31, v16, v29)
if v410 and v32(v39) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v30 = v39 end
end
end)
end
return v30
end
local function v2704()
if not v41 then return end
local v30 = v2703()
for v261, v1431 in v252(v35.v1711 or {}) do
if not v1431.v1710 then
local v284 = v35[v1431.v1103]
if v32(v284) == v1431.v30 then
if v1431.v30 == v4("return '\\v7\\v14\\v5\\v15\\v10\\v11'")() and v1431.v182 then v284 = v181.v187(v284, v1431.v182, v1431.v184) end
v30[v1431.v1505] = v284
end
end
end
v30.v2705 = v2666
v30.v2706 = v35.v1676
v30.v1718 = v35.v1681
v30.v1721 = v35.v1680
v30.v1722 = v35.v1699
v30.v1723 = v35.v1683
v30.v1001 = v291(v35.v1724)
v30.v1002 = v291(v35.v1725)
v30.v1726 = v35.v1727
v28(function() v41(v2702, v16:v42(v30)) end)
v35.v1712 = v30
end
v35.v2707 = v2704
v321.v330(function()
while true do
v321.v331(0.4)
local v354 = v35.v1712
if v32(v354) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
local v1714 = false
for v261, v1431 in v252(v35.v1711 or {}) do
if not v1431.v1710 and v35[v1431.v1103] ~= nil and v35[v1431.v1103] ~= v354[v1431.v1505] then
v1714 = true
break
end
end
if v1714 or v354.v2470 ~= v35.v2399 or v354.v2705 ~= v2666 then
v28(v2704)
end
else
v28(v2704)
end
end
end)
local v145 = v44.v133(v4("return '\\v52\\v46\\v21\\v9\\v10\\v33\\v34\\v52\\v10\\v8\\v9\\v49\\v50'")())
v35.v1727 = v35.v1727 or {}
local function v2708(v2709, v154)
if v2709 == true then
v35.v1724 = v154.v112.v116.v118
v35.v1725 = v154.v112.v119.v118
elseif v32(v2709) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() then
v35.v1727[v2709] = {
v188 = v154.v112.v116.v118,
v189 = v154.v112.v119.v118,
}
else
return
end
v2704()
end
local function v2710(v365, v154, v1472, v2233)
local v722 = v35.v1727[v365]
if v32(v722) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() and v291(v722.v188) and v291(v722.v189) then
v154.v112 = v113.v114(v722.v188, v722.v189)
return true
end
if v1472 and v2233 then v154.v112 = v113.v114(v1472, v2233) end
return false
end
local function v2711(v153, v154, v2709)
v153.v172 = true
local v156, v2712, v2713, v2714
v153.v159:v160(function(v1024)
if v1024.v162 ~= v79.v162.v163
and v1024.v162 ~= v79.v162.v164 then return end
v156 = true
v2712 = v1024.v112
v2713 = v154.v112.v116.v118
v2714 = v154.v112.v119.v118
end)
v153.v165:v160(function(v1024)
if v1024.v162 ~= v79.v162.v163
and v1024.v162 ~= v79.v162.v164 then return end
if not v156 then return end
v156 = false
v2708(v2709, v154)
end)
v854.v166:v160(function(v1024)
if not v156 then return end
if v1024.v162 ~= v79.v162.v167
and v1024.v162 ~= v79.v162.v164 then return end
local v39 = v1024.v112 - v2712
v154.v112 = v113.v114(v2713 + v39.v116, v2714 + v39.v119)
end)
v854.v165:v160(function(v1024)
if v1024.v162 == v79.v162.v163
or v1024.v162 == v79.v162.v164 then
if v156 then
v156 = false
v2708(v2709, v154)
end
end
end)
end
local v170 = v44.v168({
v134 = v4("return '\\v509\\v33\\v23\\v7'")(), v199 = v4("return '\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v12\\v52\\v46'")(), v183 = 270, v186 = 280, v90 = v145,
v155 = function(v154) v2708(true, v154) end,
})
do
local v2314 = v291(v35.v1724) or 20
local v2715 = v291(v35.v1725) or 200
v170.v112 = v113.v114(v2314, v2715)
end
v2711(v170, v170, true)
local function v257(v255, v189, v90, v328)
local v240 = v44.v239({ v222 = v255, v189 = v189, v186 = 36, v90 = v90, v238 = v328 })
return v240
end
local function v2716(v90, v189, v255, v244)
return v44.v243({ v90 = v90, v222 = v255, v216 = v113.v96(1, -48, 0, v189), v183 = 40, v186 = 36, v244 = v244 or 12 })
end
local v2717 = v257(v4("return '\\v509\\v382\\v676\\v49\\v382\\v97\\v12\\v52\\v46'")(), 42, v170, function()
v321.v330(function()
if v35.v996 then
v28(v35.v996)
elseif v35.v2550 then
v28(v35.v2550, true)
end
end)
end)
do
v2717.v115 = v113.v96(1, -66, 0, 36)
local v2718 = v2716(v170, 42, (v35.v2559 and v35.v2559(v35.v2565)) or v35.v2565)
v2718.v210:v160(function()
if not v35.v2571 then return end
v2718.v197 = v4("return '\\v287\\v287\\v287'")(); v2718.v190 = v44.v56.v68
v35.v2571(
function(v240) v35.v2565 = v240 end,
function()
v2718.v197 = v35.v2559(v35.v2565)
v2718.v190 = v44.v56.v65
v28(v2704)
end)
end)
end
local v2719, v2720, v2721
local function v2722()
local v725 = v2666 and v35.v1676 or nil
if v2719 then
local v237 = (v725 == v4("return '\\v20\\v11\\v23\\v6\\v11\\v23\\v9\\v47'")())
v2719.v197 = v4("return '\\v46\\v55\\v50\\v675\\v55\\v50\\v52\\v678\\v510\\v12'")() .. (v237 and v4("return '\\v675\\v676'")() or v4("return '\\v675\\v171\\v171'")())
v2719.v190 = v237 and v44.v56.v67 or v44.v56.v65
v2719.v201 = v237 and v58.v59(0, 0, 0) or v44.v56.v71
end
if v2720 then
local v237 = (v725 == v4("return '\\v7\\v10\\v33\\v11\\v10\\v8\\v9'")())
v2720.v197 = v4("return '\\v676\\v341\\v382\\v55\\v341\\v21\\v52\\v510\\v12'")() .. (v237 and v4("return '\\v675\\v676'")() or v4("return '\\v675\\v171\\v171'")())
v2720.v190 = v237 and v44.v56.v67 or v44.v56.v65
v2720.v201 = v237 and v58.v59(0, 0, 0) or v44.v56.v71
end
end
local function v2723(v1987)
if v1987 == v4("return '\\v7\\v10\\v33\\v11\\v10\\v8\\v9'")() then
if v2666 and v35.v1676 == v4("return '\\v7\\v10\\v33\\v11\\v10\\v8\\v9'")() then
v2666 = true
v35.v1676 = v4("return '\\v20\\v11\\v23\\v6\\v11\\v23\\v9\\v47'")()
else
v2666 = true
v35.v1676 = v4("return '\\v7\\v10\\v33\\v11\\v10\\v8\\v9'")()
end
else
if v2666 and v35.v1676 == v1987 then
v2666 = false
v35.v1676 = nil
else
v2666 = true
v35.v1676 = v1987
end
end
v2722()
v2704()
v315(v4("return '\\v382\\v49\\v52\\v675\\v12\\v21\\v52\\v341\\v382\\v97'")(), v2666 and v220.v221(v35.v1676) or v4("return '\\v675\\v171\\v171'")())
end
v2719 = v257(v4("return '\\v46\\v55\\v50\\v675\\v55\\v50\\v52\\v678\\v510\\v12\\v675\\v171\\v171'")(), 86, v170, function() v2723(v4("return '\\v20\\v11\\v23\\v6\\v11\\v23\\v9\\v47'")()) end)
do
v2719.v115 = v113.v96(1, -66, 0, 36)
local v1057 = v2716(v170, 86, v4("return '\\v788\\v14\\v789\\v288\\v512\\v744\\v744\\v790'")(), 16)
v1057.v210:v160(function()
if v2721 then v2721() end
end)
end
v2720 = v257(v4("return '\\v676\\v341\\v382\\v55\\v341\\v21\\v52\\v510\\v12\\v675\\v171\\v171'")(), 130, v170, function() v2723(v4("return '\\v7\\v10\\v33\\v11\\v10\\v8\\v9'")()) end)
do
v35.v2567 = function() v2723(v4("return '\\v7\\v10\\v33\\v11\\v10\\v8\\v9'")()) end
v2720.v115 = v113.v96(1, -66, 0, 36)
local v2718 = v2716(v170, 130, (v35.v2559 and v35.v2559(v35.v2566)) or v35.v2566)
v2718.v210:v160(function()
if not v35.v2571 then return end
v2718.v197 = v4("return '\\v287\\v287\\v287'")(); v2718.v190 = v44.v56.v68
v35.v2571(
function(v240) v35.v2566 = v240 end,
function()
v2718.v197 = v35.v2559(v35.v2566)
v2718.v190 = v44.v56.v65
v28(v2704)
end)
end)
v854.v159:v160(function(v1024, v2574)
if v2574 or v35.v2564 then return end
local v2266 = v35.v2566
if not v2266 or v35.v2563(v2266, 4) or v35.v2563(v2266, 5) then return end
if v35.v2561(v1024, v2266) then v2723(v4("return '\\v7\\v10\\v33\\v11\\v10\\v8\\v9'")()) end
end)
end
v2722()
local v2724
local function v2725(v90, v256, v189, v182, v184, v2726, v2727, v280)
v280 = v280 or 1
local function v283(v284)
if v280 < 1 then return v220.v285(v4("return '\\v286\\v287\\v288\\v289'")(), v284) end
return v198(v181.v290(v284 + 0.5))
end
return v44.v279({
v90 = v90, v256 = v256, v189 = v189, v182 = v182, v184 = v184, v280 = v280,
v37 = v2726, v297 = v2727,
v298 = function(v284, v294)
if v294 then v2704(); v315(v256, v283(v284)) end
end,
})
end
local function v2728()
if v2724 and v2724.v102 then
v2724.v212 = not v2724.v212
if v2724.v212 and not v35.v1727[v4("return '\\v8\\v10\\v9\\v9\\v23\\v7\\v105\\v8'")()] then
v2724.v112 = v113.v114(v170.v295.v116 + v170.v296.v116 + 10, v170.v295.v119)
end
return
end
local v213
v2724, v213 = v44.v168({
v134 = v4("return '\\v52\\v46\\v21\\v10\\v9\\v9\\v23\\v7\\v105\\v8'")(), v199 = v4("return '\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v12\\v52\\v46\\v12\\v21\\v341\\v52\\v52\\v50\\v676\\v137\\v21'")(), v183 = 270, v186 = 480, v90 = v145,
v155 = function(v154) v2708(v4("return '\\v8\\v10\\v9\\v9\\v23\\v7\\v105\\v8'")(), v154) end,
})
v2710(v4("return '\\v8\\v10\\v9\\v9\\v23\\v7\\v105\\v8'")(), v2724,
v170.v295.v116 + v170.v296.v116 + 10, v170.v295.v119)
v2725(v213, v4("return '\\v52\\v46\\v12\\v21\\v20\\v10\\v10\\v104\\v12\\v801\\v289\\v23\\v194\\v10\\v104\\v802'")(), 0, 40, 200,
function() return 80 end, function(v284) v35.v1715 = 80 end, 5)
v2725(v213, v4("return '\\v123\\v34\\v23\\v5\\v15\\v12\\v21\\v20\\v10\\v10\\v104'")(), 48, 100, 250,
function() return v35.v2077 end, function(v284) v35.v2077 = v284 end, 5)
v2725(v213, v4("return '\\v123\\v171\\v11\\v33\\v5\\v10\\v12\\v21\\v20\\v10\\v10\\v104'")(), 96, 100, 900,
function() return v35.v2499 end, function(v284) v35.v2499 = v284 end, 10)
v2725(v213, v4("return '\\v123\\v34\\v6\\v7\\v10\\v12\\v383\\v10\\v34\\v33\\v47'")(), 144, 0.05, 0.75,
function() return v35.v2556 end, function(v284) v35.v2556 = v284 end, 0.05)
v2725(v213, v4("return '\\v739\\v787\\v787\\v12\\v21\\v9\\v14\\v104\\v8\\v12\\v195\\v33\\v8\\v10\\v12\\v21\\v20\\v10\\v10\\v104'")(), 192, 20, 400,
function() return v35.v2544 end, function(v284) v35.v2544 = v284 end, 5)
v2725(v213, v4("return '\\v382\\v14\\v9\\v6\\v12\\v21\\v9\\v10\\v33\\v34\\v12\\v52\\v23\\v5\\v23\\v7\\v105'")(), 240, 0, 60,
function() return v35.v2729 end, function(v284) v35.v2729 = v284 end, 1)
local v2730, v2731
local function v2732()
local v725 = v198(v35.v2399 or v4("return '\\v289\\v34\\v33\\v8\\v13'")()):v892()
if v2730 then
local v237 = (v725 ~= v4("return '\\v24\\v34\\v6\\v7\\v10'")())
v2730.v197 = v237 and v4("return '\\v171\\v97\\v382\\v21\\v19\\v12\\v52\\v46\\v12\\v593\\v2733\\v2734\\v12\\v55\\v341\\v123\\v675\\v509\\v509\\v341\\v676\\v383\\v341\\v383'")() or v4("return '\\v171\\v97\\v382\\v21\\v19\\v12\\v52\\v46'")()
v2730.v190 = v237 and v44.v56.v67 or v44.v56.v65
v2730.v201 = v237 and v58.v59(0, 0, 0) or v44.v56.v71
end
if v2731 then
local v237 = (v725 == v4("return '\\v24\\v34\\v6\\v7\\v10'")())
v2731.v197 = v237 and v4("return '\\v123\\v97\\v675\\v676\\v341\\v12\\v52\\v46\\v510\\v12\\v675\\v676'")() or v4("return '\\v123\\v97\\v675\\v676\\v341\\v12\\v52\\v46'")()
v2731.v190 = v237 and v44.v56.v67 or v44.v56.v65
v2731.v201 = v237 and v58.v59(0, 0, 0) or v44.v56.v71
end
end
v2730 = v257(v4("return '\\v171\\v97\\v382\\v21\\v19\\v12\\v52\\v46\\v12\\v593\\v2733\\v2734\\v12\\v55\\v341\\v123\\v675\\v509\\v509\\v341\\v676\\v383\\v341\\v383'")(), 250, v213, function()
v35.v2399 = v4("return '\\v289\\v34\\v33\\v8\\v13'")()
if v32(v35.v1712) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v35.v1712.v2470 = v4("return '\\v289\\v34\\v33\\v8\\v13'")() end
v2732()
v2704()
v315("v2735 v2736("return '\\v531\\v12'")()v2737 v2735 (v2738)")
end)
v2731 = v257(v4("return '\\v123\\v97\\v675\\v676\\v341\\v12\\v52\\v46'")(), 278, v213, function()
v35.v2399 = v4("return '\\v24\\v34\\v6\\v7\\v10'")()
if v32(v35.v1712) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v35.v1712.v2470 = v4("return '\\v24\\v34\\v6\\v7\\v10'")() end
v2732()
v2704()
v315(v4("return '\\v52\\v46\\v12\\v509\\v675\\v383\\v341'")(), v4("return '\\v123\\v34\\v6\\v7\\v10\\v12\\v52\\v46'")())
end)
v35.v2399 = v198(v35.v2399 or v4("return '\\v289\\v34\\v33\\v8\\v13'")()):v892()
if v35.v2399 ~= v4("return '\\v24\\v34\\v6\\v7\\v10'")() and v35.v2399 ~= v4("return '\\v289\\v34\\v33\\v8\\v13'")() then
v35.v2399 = v4("return '\\v289\\v34\\v33\\v8\\v13'")()
end
v2732()
local v2739
v2739 = v257(v4("return '\\v382\\v49\\v52\\v675\\v12\\v52\\v46\\v510\\v12'")() .. ((v35.v2580 ~= false) and v4("return '\\v675\\v676'")() or v4("return '\\v675\\v171\\v171'")()), 306, v213, function()
v35.v2580 = not (v35.v2580 ~= false)
v2739.v197 = v4("return '\\v382\\v49\\v52\\v675\\v12\\v52\\v46\\v510\\v12'")() .. ((v35.v2580 ~= false) and v4("return '\\v675\\v676'")() or v4("return '\\v675\\v171\\v171'")())
v2704()
v315(v4("return '\\v382\\v49\\v52\\v675\\v12\\v52\\v46'")(), (v35.v2580 ~= false) and v4("return '\\v675\\v676'")() or v4("return '\\v675\\v171\\v171'")())
end)
local v2740 = { v4("return '\\v171\\v34\\v47\\v23\\v7\\v105\\v12\\v123\\v33\\v11\\v20\\v10\\v9'")(), v4("return '\\v123\\v14\\v20\\v23\\v104\\v934\\v8\\v12\\v513\\v23\\v7\\v105\\v8'")(), v4("return '\\v21\\v33\\v7\\v9\\v33\\v934\\v8\\v12\\v21\\v34\\v10\\v23\\v105\\v13'")(), v4("return '\\v513\\v23\\v9\\v24\\v13\\v934\\v8\\v12\\v195\\v11\\v6\\v6\\v5'")(), v4("return '\\v513\\v33\\v22\\v10\\v11\\v23\\v104\\v10\\v11'")() }
local function v2741()
local v122 = v35.v939
if v32(v122) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v122 ~= v4("return ''")() then return v122 end
return v2740[1]
end
local v2742
v2742 = v257(v4("return '\\v52\\v46\\v12\\v52\\v675\\v675\\v97\\v510\\v12'")() .. v2741(), 338, v213, function()
local v260, v250 = v2741(), 1
for v161, v329 in v252(v2740) do if v329 == v260 then v250 = v161; break end end
local v2743 = v2740[(v250 % #v2740) + 1]
if v35.v1904 then v28(v35.v1904, v2743)
else v35.v939 = v2743 end
v2742.v197 = v4("return '\\v52\\v46\\v12\\v52\\v675\\v675\\v97\\v510\\v12'")() .. v2743
v2704()
v315(v4("return '\\v52\\v46\\v12\\v52\\v675\\v675\\v97'")(), v2743)
end)
local v2744 = v44.v304({
v90 = v213, v189 = 374, v186 = 26,
v307 = v4("return '\\v46\\v11\\v23\\v6\\v11\\v23\\v9\\v47\\v12\\v21\\v6\\v14\\v7\\v104\\v12\\v50\\v383\\v287\\v287\\v287'")(), v222 = v198(v35.v2592 or v4("return ''")()),
})
v2744.v1138:v160(function()
v35.v2592 = v2744.v197
v2704()
v315(v4("return '\\v21\\v675\\v49\\v676\\v383\\v12\\v50\\v383'")(), (v2744.v197 ~= v4("return ''")() and v2744.v197) or v4("return '\\v24\\v34\\v10\\v33\\v11\\v10\\v104'")())
end)
end
do
local v2745 = v44.v133(v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v21\\v9\\v10\\v33\\v34\\v52\\v33\\v11\\v105\\v10\\v9\\v49\\v50'")())
v2745.v151 = false
v2745.v150 = 0
local v2746, v2747 = v44.v168({
v134 = v4("return '\\v21\\v9\\v10\\v33\\v34\\v52\\v33\\v11\\v105\\v10\\v9'")(), v199 = v4("return '\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v12\\v52\\v382\\v55\\v137\\v341\\v52'")(), v183 = 262, v186 = 360, v90 = v2745,
v155 = function(v154) v2708(v4("return '\\v8\\v9\\v10\\v33\\v34\\v9\\v33\\v11\\v105\\v10\\v9'")(), v154) end,
})
v2710(v4("return '\\v8\\v9\\v10\\v33\\v34\\v9\\v33\\v11\\v105\\v10\\v9'")(), v2746, 300, 200)
v2711(v2746, v2746, v4("return '\\v8\\v9\\v10\\v33\\v34\\v9\\v33\\v11\\v105\\v10\\v9'")())
local v272 = v44.v272({ v90 = v2747, v189 = 0, v273 = 6 })
local v2748 = v95.v96(v4("return '\\v49\\v50\\v97\\v23\\v8\\v9\\v97\\v33\\v47\\v6\\v14\\v9'")(), v272)
v2748.v98 = v79.v98.v99
v2748.v100 = v101.v96(0, 4)
local v2749 = v95.v96(v4("return '\\v49\\v50\\v46\\v33\\v104\\v104\\v23\\v7\\v105'")(), v272)
v2749.v106 = v101.v96(0, 4); v2749.v107 = v101.v96(0, 4)
v2749.v108 = v101.v96(0, 4); v2749.v109 = v101.v96(0, 4)
v2748:v502(v4("return '\\v382\\v15\\v8\\v6\\v34\\v14\\v9\\v10\\v123\\v6\\v7\\v9\\v10\\v7\\v9\\v21\\v23\\v1381\\v10'")()):v160(function()
v272.v276 = v113.v96(0, 0, 0, v2748.v2750.v119 + 8)
end)
local v2751, v2752 = {}, nil
local function v2753()
local v2754 = v35.v1998
for v1423, v1431 in v729(v2751) do
if v1431.v224.v102 then
v1431.v1212(v1423 == v2754)
end
end
end
local function v2755(v1914)
local function v2756(v284)
v284 = v291(v284) or 0
if v284 >= 1e9 then return v220.v285(v4("return '\\v286\\v287\\v739\\v289\\v195'")(), v284 / 1e9) end
if v284 >= 1e6 then return v220.v285(v4("return '\\v286\\v287\\v739\\v289\\v509'")(), v284 / 1e6) end
if v284 >= 1e3 then return v220.v285(v4("return '\\v286\\v287\\v739\\v289\\v714'")(), v284 / 1e3) end
return v198(v181.v290(v284))
end
for v261, v122 in v252(v272:v317()) do
if v122:v318(v4("return '\\v171\\v11\\v33\\v5\\v10'")()) then v122:v142() end
end
v2751 = {}
for v161, v722 in v252(v1914) do
local v1423 = v1994(v722)
local v224, v2757 = v44.v224({ v90 = v272, v186 = 36 })
v224.v115 = v113.v96(1, -4, 0, 36)
v224.v99 = v161
v2751[v1423] = { v224 = v224, v1212 = v2757 }
local v2758 = v44.v256({ v90 = v224, v188 = 0, v189 = 3, v183 = 34, v186 = 17, v266 = true, v267 = 12,
v269 = v79.v227.v1131,
v126 = v722.v1985 and v44.v56.v68 or v44.v56.v69, v222 = v4("return '\\v2759'")() .. v161 })
v44.v256({ v90 = v224, v216 = v113.v114(38, 3), v215 = v113.v96(1, -44, 0, 17),
v266 = true, v267 = 13, v222 = v722.v134 or v4("return '\\v737'")() })
local v1941 = (v722.v1836 and v722.v1836 ~= v4("return '\\v676\\v6\\v7\\v10'")()) and v722.v1836 or nil
local v1870 = v44.v256({ v90 = v224, v216 = v113.v114(38, 20), v215 = v113.v96(1, -44, 0, 13),
v267 = 11, v268 = true, v222 = v2756(v722.v1981) .. v4("return '\\v685\\v8'")() })
if v1941 then
v1870.v2760 = true
local v122 = v44.v56.v69
v1870.v197 = v220.v285(v4("return '\\v286\\v8\\v685\\v8\\v12\\v12\\v2761\\v289\\v6\\v7\\v9\\v12\\v24\\v6\\v34\\v6\\v11\\v738\\v2762\\v11\\v105\\v15\\v801\\v286\\v104\\v531\\v286\\v104\\v531\\v286\\v104\\v802\\v2762\\v799\\v2761\\v15\\v799\\v286\\v8\\v2761\\v685\\v15\\v799\\v2761\\v685\\v289\\v6\\v7\\v9\\v799'")(),
v2756(v722.v1981), v181.v290(v122.v2763 * 255), v181.v290(v122.v2764 * 255), v181.v290(v122.v2009 * 255), v1941)
end
local v2765 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")(), v224)
v2765.v115 = v113.v96(1, 0, 1, 0)
v2765.v191 = 1
v2765.v197 = v4("return ''")()
v2765.v210:v160(function()
if v35.v1998 == v1423 then
v1999()
v315("v2766("return '\\v531\\v12'")()v2767")
else
v35.v1998 = v1423
v35.v2001 = v722
v35.v2000 = true
v315(v4("return '\\v52\\v382\\v55\\v137\\v341\\v52'")(), v722.v134 or v4("return '\\v737'")())
v321.v330(function()
local v702 = v2437()
local v2768 = v2436(v722.v1962, v722.v1982 and v722.v1982.v119)
if v2768 > v702 + 1 then return end
if v722.v1982 then
local v2769 = v335.v530
local v2770 = v2769 and v2769:v141(v4("return '\\v19\\v14\\v5\\v33\\v7\\v6\\v23\\v104\\v55\\v6\\v6\\v9\\v46\\v33\\v11\\v9'")())
if v2770 and (v722.v1982 - v2770.v112).v584 > 35 then return end
v28(v2453, v722.v1982, v722.v1962)
end
end)
end
v2753()
end)
end
end
v259 = function()
if not (v2746 and v2746.v212) then return end
local v410, v1914 = v28(v1971)
if not v410 or v32(v1914) ~= v4("return '\\v9\\v33\\v15\\v34\\v10'")() then return end
local v2754, v2771, v2648 = v35.v1998, false, v4("return ''")()
for v261, v722 in v252(v1914) do
local v781 = v1994(v722)
v2648 = v2648 .. v781 .. v4("return '\\v1465'")()
if v781 == v2754 then v2771 = true end
end
if v2754 and v2754 ~= v4("return ''")() and not v2771 then v1999() end
if v2648 ~= v2752 then v2752 = v2648; v2755(v1914) end
v2753()
end
v321.v330(function()
while v2746 and v2746.v102 do
v28(v259)
v321.v331(0.4)
end
end)
end
local v2772
v2721 = function()
if v2772 and v2772.v102 then
v2772.v212 = not v2772.v212
if v2772.v212 and not v35.v1727[v4("return '\\v20\\v11\\v23\\v6\\v11\\v23\\v9\\v47'")()] then
v2772.v112 = v113.v114(v170.v295.v116 + v170.v296.v116 + 10, v170.v295.v119)
end
return
end
local function v2773(v127) return v198(v127):v892():v1167(v4("return '\\v375\\v286\\v8\\v286\\v302\\v664\\v934\\v286\\v287\\v376'")(), v4("return ''")()) end
local v2774 = v4("return '\\v15\\v11\\v33\\v23\\v7\\v11\\v6\\v9'")()
local function v2775()
if v2774 == v4("return '\\v5\\v14\\v9\\v33\\v9\\v23\\v6\\v7'")() then
if v32(v35.v1699) ~= v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v35.v1699 = {} end
return v35.v1699
end
if v32(v35.v1681) ~= v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v35.v1681 = {} end
return v35.v1681
end
local function v2776()
if v2774 == v4("return '\\v5\\v14\\v9\\v33\\v9\\v23\\v6\\v7'")() then return v35.v1683 or {} end
return v35.v1680 or {}
end
local function v2777()
local v1720 = v2775()
if #v1720 == 0 then
local v39 = v2776()
for v161 = 1, #v39 do v1720[v161] = v39[v161] end
end
return v1720
end
local function v2778()
if v2774 == v4("return '\\v5\\v14\\v9\\v33\\v9\\v23\\v6\\v7'")() then
v35.v1682 = (v35.v1682 or 0) + 1
else
v35.v1679 = (v35.v1679 or 0) + 1
end
v2704()
end
local function v2779(v2780, v2781)
local v1720 = v2777()
v485.v486(v1720)
local v1749 = {}
for v261, v284 in v252(v2780) do
if v32(v284) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() then
local v127 = v284:v1167(v4("return '\\v1013\\v286\\v8\\v303'")(), v4("return ''")()):v1167(v4("return '\\v286\\v8\\v303\\v1014'")(), v4("return ''")()):v892()
local v1505 = v2773(v127)
if v127 ~= v4("return ''")() and not v1749[v1505] then v1749[v1505] = true; v1720[#v1720 + 1] = v127 end
end
end
if v2781 then
local v39 = {}
for v161 = 1, #v1720 do v39[v161] = v1720[v161] end
if v2774 == v4("return '\\v5\\v14\\v9\\v33\\v9\\v23\\v6\\v7'")() then v35.v1683 = v39
else v35.v1680 = v39 end
end
v2778()
end
local function v2782(v222)
if v32(v222) ~= v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() or v222 == v4("return ''")() then return nil end
local v1754 = {}
local v410, v2783 = v28(function() return v16:v31(v222) end)
if v410 and v32(v2783) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
for v261, v284 in v252(v2783) do
if v32(v284) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v284 ~= v4("return ''")() then v1754[#v1754 + 1] = v284 end
end
if #v1754 > 0 then return v1754 end
end
for v127 in v222:v2784(v4("return '\\v2762\\v801\\v375\\v1013\\v2762\\v376\\v1535\\v802\\v2762'")()) do
if v127 ~= v4("return ''")() then v1754[#v1754 + 1] = v127 end
end
if #v1754 > 0 then return v1754 end
for v127 in v222:v2784(v4("return '\\v375\\v1013\\v531\\v788\\v11\\v788\\v7\\v376\\v303'")()) do
v127 = v127:v1167(v4("return '\\v1013\\v286\\v8\\v303'")(), v4("return ''")()):v1167(v4("return '\\v286\\v8\\v303\\v1014'")(), v4("return ''")())
if v127 ~= v4("return ''")() then v1754[#v1754 + 1] = v127 end
end
return (#v1754 > 0) and v1754 or nil
end
local function v2785()
for v261, v328 in v252({ v2786, v2787, v2788 }) do
if v32(v328) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
local v410, v121 = v28(v328)
if v410 and v32(v121) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v121 ~= v4("return ''")() then return v121 end
end
end
return nil
end
local v2789 = {}
local function v2790()
if v2789[v2774] then return v2789[v2774] end
local v297, v1754 = {}, {}
local function v677(v329)
if v32(v329) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and v329 ~= v4("return ''")() then
local v1505 = v329:v892()
if not v297[v1505] then v297[v1505] = true; v1754[#v1754 + 1] = v1505 end
end
end
if v2774 == v4("return '\\v5\\v14\\v9\\v33\\v9\\v23\\v6\\v7'")() then
for v261, v329 in v252(v35.v1683 or {}) do v677(v329) end
else
for v261, v329 in v252(v35.v1680 or {}) do v677(v329) end
v28(function()
local v1864 = v1291:v141(v4("return '\\v383\\v33\\v9\\v33\\v8'")())
local v2791 = v1864 and v1864:v141(v4("return '\\v382\\v7\\v23\\v5\\v33\\v34\\v8'")())
if not v2791 then return end
local v26 = v885(v2791)
if v32(v26) ~= v4("return '\\v9\\v33\\v15\\v34\\v10'")() then return end
for v365, v1247 in v729(v26) do
if v32(v1247) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v677(v1247.v1335 or v365)
elseif v32(v365) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() then v677(v365) end
end
end)
end
v485.v1200(v1754)
v2789[v2774] = v1754
return v1754
end
local v2755, v2792, v2793, v2794
local v2795, v2796
local v2797, v2798
v2772 = v44.v168({
v134 = v4("return '\\v46\\v11\\v23\\v6\\v11\\v23\\v9\\v47\\v97\\v23\\v8\\v9'")(), v199 = v4("return '\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v12\\v46\\v55\\v50\\v675\\v55\\v50\\v52\\v678'")(), v183 = 262, v186 = 360, v90 = v145,
v155 = function(v154) v2708(v4("return '\\v20\\v11\\v23\\v6\\v11\\v23\\v9\\v47'")(), v154) end,
})
v2710(v4("return '\\v20\\v11\\v23\\v6\\v11\\v23\\v9\\v47'")(), v2772,
v170.v295.v116 + v170.v296.v116 + 10, v170.v295.v119)
v2711(v2772, v2772, v4("return '\\v20\\v11\\v23\\v6\\v11\\v23\\v9\\v47'")())
v2797 = v44.v243({ v90 = v2772, v222 = v4("return '\\v195\\v55\\v382\\v50\\v676\\v55\\v675\\v52'")(), v216 = v113.v114(8, 38), v244 = 11 })
v2797.v115 = v113.v96(0.5, -10, 0, 22)
v2798 = v44.v243({ v90 = v2772, v222 = v4("return '\\v509\\v49\\v52\\v382\\v52\\v50\\v675\\v676\\v21'")(), v216 = v113.v96(0.5, 2, 0, 38), v244 = 11 })
v2798.v115 = v113.v96(0.5, -10, 0, 22)
v2796 = function()
local v2799 = (v2774 == v4("return '\\v15\\v11\\v33\\v23\\v7\\v11\\v6\\v9'")())
v2797.v190 = v2799 and v44.v56.v67 or v44.v56.v65
v2797.v201 = v2799 and v58.v59(0, 0, 0) or v44.v56.v71
local v2800 = (v2774 == v4("return '\\v5\\v14\\v9\\v33\\v9\\v23\\v6\\v7'")())
v2798.v190 = v2800 and v44.v56.v67 or v44.v56.v65
v2798.v201 = v2800 and v58.v59(0, 0, 0) or v44.v56.v71
end
local v2801 = v44.v304({ v90 = v2772, v216 = v113.v96(0, 8, 0, 68), v215 = v113.v96(1, -74, 0, 26),
v307 = v4("return '\\v33\\v104\\v104\\v12\\v33\\v12\\v15\\v11\\v33\\v23\\v7\\v11\\v6\\v9\\v287\\v287\\v287'")(), v222 = v4("return ''")() })
v2801.v2802 = true
v2801.v2052 = 3
local v2803 = v44.v243({ v90 = v2772, v222 = v4("return '\\v382\\v383\\v383'")(), v216 = v113.v96(1, -64, 0, 68), v183 = 56, v186 = 26 })
v2803.v190 = v44.v56.v68
v2803.v2052 = 3
local v2804 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v2772)
v2804.v112 = v113.v96(0, 8, 0, 96)
v2804.v115 = v113.v96(1, -74, 0, 0)
v2804.v190 = v44.v56.v63
v2804.v173 = 0
v2804.v212 = false
v2804.v2052 = 5
v2804.v2802 = true
v44.v120(v2804, 7); v44.v125(v2804)
local v2805 = v95.v96(v4("return '\\v49\\v50\\v97\\v23\\v8\\v9\\v97\\v33\\v47\\v6\\v14\\v9'")(), v2804)
v2805.v98 = v79.v98.v99
v2794 = function()
v2804.v212 = false
for v261, v122 in v252(v2804:v317()) do
if v122:v318(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")()) then v122:v142() end
end
end
v2793 = function()
for v261, v122 in v252(v2804:v317()) do
if v122:v318(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")()) then v122:v142() end
end
local v2806 = v2773(v2801.v197)
if v2806 == v4("return ''")() then v2804.v212 = false; return end
local v1120 = v2790()
local v329, v2807 = 0, 6
for v261, v134 in v252(v1120) do
if v2773(v134):v730(v2806, 1, true) then
v329 = v329 + 1
local v240 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v14\\v9\\v9\\v6\\v7'")(), v2804)
v240.v115 = v113.v96(1, 0, 0, 22)
v240.v190 = v44.v56.v63
v240.v173 = 0
v240.v202 = true
v240.v197 = v4("return '\\v12\\v12'")() .. v134
v240.v227 = v79.v227.v228
v240.v201 = v44.v56.v71
v240.v80 = v44.v78
v240.v200 = 12
v240.v2052 = 6
v240.v99 = v329
v240.v210:v160(function()
v2801.v197 = v134
v2794()
v2792()
end)
if v329 >= v2807 then break end
end
end
if v329 == 0 then v2804.v212 = false
else v2804.v212 = true; v2804.v115 = v113.v96(1, -74, 0, v329 * 22) end
end
local v2808 = v44.v256({ v90 = v2772, v216 = v113.v96(0, 10, 1, -30), v183 = 60, v186 = 24, v267 = 11, v268 = true })
local v2809 = v44.v243({ v90 = v2772, v222 = v4("return '\\v50\\v509\\v46\\v675\\v55\\v52'")(), v216 = v113.v96(1, -162, 1, -30), v183 = 78, v186 = 24, v244 = 11 })
local v2810 = v44.v243({ v90 = v2772, v222 = v4("return '\\v55\\v341\\v21\\v341\\v52'")(), v216 = v113.v96(1, -80, 1, -30), v183 = 72, v186 = 24, v244 = 11 })
v2810.v190 = v44.v56.v74
local v272 = v44.v272({ v90 = v2772, v189 = 100, v273 = 38 })
local v2748 = v95.v96(v4("return '\\v49\\v50\\v97\\v23\\v8\\v9\\v97\\v33\\v47\\v6\\v14\\v9'")(), v272)
v2748.v98 = v79.v98.v99
v2748.v100 = v101.v96(0, 3)
local v2749 = v95.v96(v4("return '\\v49\\v50\\v46\\v33\\v104\\v104\\v23\\v7\\v105'")(), v272)
v2749.v106 = v101.v96(0, 4); v2749.v107 = v101.v96(0, 4)
v2749.v108 = v101.v96(0, 4); v2749.v109 = v101.v96(0, 4)
v2748:v502(v4("return '\\v382\\v15\\v8\\v6\\v34\\v14\\v9\\v10\\v123\\v6\\v7\\v9\\v10\\v7\\v9\\v21\\v23\\v1381\\v10'")()):v160(function()
v272.v276 = v113.v96(0, 0, 0, v2748.v2750.v119 + 8)
end)
v2755 = function()
for v261, v122 in v252(v272:v317()) do
if v122:v318(v4("return '\\v171\\v11\\v33\\v5\\v10'")()) then v122:v142() end
end
local v2162 = v2777()
v2808.v197 = #v2162 .. v4("return '\\v12\\v23\\v9\\v10\\v5\\v8'")()
for v161, v134 in v252(v2162) do
local v224 = v44.v224({ v90 = v272, v186 = 26 })
v224.v115 = v113.v96(1, -4, 0, 26)
v224.v99 = v161
v44.v256({ v90 = v224, v188 = 0, v189 = 0, v183 = 26, v186 = 26, v266 = true, v267 = 10,
v269 = v79.v227.v1131, v126 = v44.v56.v69, v222 = v198(v161) })
v44.v256({ v90 = v224, v216 = v113.v114(28, 0), v215 = v113.v96(1, -112, 1, 0),
v267 = 11, v222 = v134 })
local function v2811(v255, v2812, v2813)
local v240 = v44.v243({ v90 = v224, v222 = v255, v216 = v113.v96(1, v2812, 0.5, -10), v183 = 24, v186 = 20, v244 = 13 })
v240.v190 = v2813
return v240
end
local v778 = v2811(v4("return '\\v788\\v14\\v789\\v288\\v741\\v195\\v288\\v790'")(), -82, v44.v56.v65)
local v2814 = v2811(v4("return '\\v788\\v14\\v789\\v288\\v741\\v195\\v123\\v790'")(), -56, v44.v56.v65)
local v2815 = v2811(v4("return '\\v788\\v14\\v789\\v787\\v787\\v383\\v743\\v790'")(), -28, v44.v56.v74)
v2815.v200 = 18
v778.v210:v160(function()
if v161 > 1 then
v2162[v161], v2162[v161 - 1] = v2162[v161 - 1], v2162[v161]
v2778(); v2755()
end
end)
v2814.v210:v160(function()
if v161 < #v2162 then
v2162[v161], v2162[v161 + 1] = v2162[v161 + 1], v2162[v161]
v2778(); v2755()
end
end)
v2815.v210:v160(function()
v485.v1903(v2162, v161)
v2778(); v2755()
end)
end
end
v2792 = function()
local v284 = v2801.v197
if v32(v284) ~= v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() then return end
v284 = v284:v1167(v4("return '\\v1013\\v286\\v8\\v303'")(), v4("return ''")()):v1167(v4("return '\\v286\\v8\\v303\\v1014'")(), v4("return ''")())
if v284 == v4("return ''")() then return end
local v2162 = v2777()
local v365 = v2773(v284)
for v261, v1431 in v252(v2162) do
if v2773(v1431) == v365 then
v315("v2816("return '\\v531\\v12'")()v2817 in v2162"); v2801.v197 = v4("return ''")(); v2794(); return
end
end
v2162[#v2162 + 1] = v284:v892()
v2801.v197 = v4("return ''")()
v2794()
v2778(); v2755()
v315("v2816("return '\\v531\\v12'")()+ " .. v284)
end
v2803.v210:v160(v2792)
v2801:v502(v4("return '\\v52\\v10\\v194\\v9'")()):v160(v2793)
v2801.v1138:v160(function(v2818)
if v2818 then v2792() end
v321.v322(0.15, function() if v2794 then v2794() end end)
end)
v2810.v210:v160(function()
local v2162 = v2777()
v485.v486(v2162)
for v161 = 1, #(v35.v1680 or {}) do v2162[v161] = v35.v1680[v161] end
v2778(); v2755()
v315("v2816("return '\\v531\\v12'")()v2819 v2162")
end)
v2809.v210:v160(function()
local v1260 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v2772)
v1260.v115 = v113.v96(1, -12, 1, -82)
v1260.v112 = v113.v96(0, 6, 0, 76)
v1260.v190 = v44.v56.v60
v1260.v173 = 0
v1260.v2052 = 10
v44.v120(v1260, 8); v44.v125(v1260, v44.v56.v68)
local v1989 = v44.v304({ v90 = v1260, v216 = v113.v96(0, 6, 0, 6), v215 = v113.v96(1, -12, 1, -44),
v307 = v4("return '\\v20\\v33\\v8\\v9\\v10\\v12\\v526\\v21\\v675\\v676\\v510\\v12\\v375\\v2762\\v13\\v10\\v33\\v104\\v34\\v10\\v8\\v8\\v12\\v13\\v6\\v11\\v8\\v10\\v5\\v33\\v7\\v2762\\v531\\v12\\v287\\v287\\v287\\v376'")(), v222 = v2785() or v4("return ''")() })
v1989.v1140 = true
v1989.v1142 = v79.v1142.v1143
v1989.v1141 = true
v1989.v80 = v79.v80.v1144
v1989.v2052 = 11
local v2820 = v1989:v338(v4("return '\\v49\\v50\\v46\\v33\\v104\\v104\\v23\\v7\\v105'")())
if v2820 then v2820.v109 = v101.v96(0, 6); v2820.v106 = v101.v96(0, 4) end
local function v777(v255, v2812, v2813)
local v240 = v44.v243({ v90 = v1260, v222 = v255, v216 = v113.v96(0, v2812, 1, -36), v183 = 112, v186 = 30 })
v240.v190 = v2813
v240.v2052 = 11
return v240
end
local v2821 = v777(v4("return '\\v50\\v509\\v46\\v675\\v55\\v52'")(), 6, v44.v56.v68)
local v2822 = v777(v4("return '\\v123\\v382\\v676\\v123\\v341\\v97'")(), 122, v44.v56.v65)
v2821.v210:v160(function()
local v2823 = v2782(v1989.v197)
if not v2823 or #v2823 == 0 then
v315("v2824("return '\\v531\\v12'")()v2554 v2825 v2444"); return
end
v2779(v2823, true)
v2755()
v1260:v142()
v315(v4("return '\\v50\\v509\\v46\\v675\\v55\\v52'")(), #v2777() .. v4("return '\\v12\\v23\\v9\\v10\\v5\\v8\\v12\\v34\\v6\\v33\\v104\\v10\\v104'")())
end)
v2822.v210:v160(function() v1260:v142() end)
end)
v2795 = function(v2826)
if v2826 == v2774 then return end
v2774 = v2826
v2801.v197 = v4("return ''")()
v2801.v306 = (v2826 == v4("return '\\v5\\v14\\v9\\v33\\v9\\v23\\v6\\v7'")()) and v4("return '\\v33\\v104\\v104\\v12\\v33\\v12\\v5\\v14\\v9\\v33\\v9\\v23\\v6\\v7\\v287\\v287\\v287'")() or v4("return '\\v33\\v104\\v104\\v12\\v33\\v12\\v15\\v11\\v33\\v23\\v7\\v11\\v6\\v9\\v287\\v287\\v287'")()
if v2794 then v2794() end
v2796()
v2755()
end
v2797.v210:v160(function() v2795(v4("return '\\v15\\v11\\v33\\v23\\v7\\v11\\v6\\v9'")()) end)
v2798.v210:v160(function() v2795(v4("return '\\v5\\v14\\v9\\v33\\v9\\v23\\v6\\v7'")()) end)
v2796()
v2755()
end
do
local v2827
local function v2828()
local v1987 = v198(v35.v2399 or v4("return '\\v289\\v34\\v33\\v8\\v13'")()):v892()
v2827.v197 = (v1987 == v4("return '\\v24\\v34\\v6\\v7\\v10'")()) and v4("return '\\v137\\v341\\v382\\v55\\v510\\v12\\v123\\v97\\v675\\v676\\v341'")() or v4("return '\\v137\\v341\\v382\\v55\\v510\\v12\\v171\\v97\\v382\\v21\\v19'")()
v2827.v190 = v44.v56.v67
v2827.v201 = v58.v59(0, 0, 0)
end
v2827 = v257(v4("return '\\v137\\v341\\v382\\v55\\v510\\v12\\v171\\v97\\v382\\v21\\v19'")(), 174, v170, function()
local v1987 = v198(v35.v2399 or v4("return '\\v289\\v34\\v33\\v8\\v13'")()):v892()
v35.v2399 = (v1987 == v4("return '\\v24\\v34\\v6\\v7\\v10'")()) and v4("return '\\v289\\v34\\v33\\v8\\v13'")() or v4("return '\\v24\\v34\\v6\\v7\\v10'")()
if v32(v35.v1712) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() then v35.v1712.v2470 = v35.v2399 end
v2828()
v28(v2704)
v315(v4("return '\\v52\\v46\\v12\\v137\\v341\\v382\\v55'")(), v220.v221(v35.v2399))
end)
v2828()
end
v257(v4("return '\\v52\\v46\\v12\\v21\\v341\\v52\\v52\\v50\\v676\\v137\\v21'")(), 218, v170, function()
v2728()
end)
v321.v322(1.5, function()
v2596()
end)
end
v321.v330(function()
v321.v331(5)
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v335 = v332.v138
while not v335 do v321.v331(); v335 = v332.v138 end
local v773 = v335:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
local v44 = v35.v43
if not v44 then return end
local v772 = (v136 and v136()) or v17:v18(v4("return '\\v123\\v6\\v11\\v10\\v137\\v14\\v23'")()) or v773
v28(function()
local v140 = v772:v141(v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v509\\v33\\v23\\v7\\v21\\v10\\v9\\v9\\v23\\v7\\v105\\v8'")())
if v140 then v140:v142() end
end)
local v145 = v95.v96(v4("return '\\v21\\v24\\v11\\v10\\v10\\v7\\v137\\v14\\v23'")())
v145.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v509\\v33\\v23\\v7\\v21\\v10\\v9\\v9\\v23\\v7\\v105\\v8'")()
v145.v147 = false
v145.v151 = true
v145.v150 = 140
v28(function() v145.v102 = v772 end)
if not v145.v102 then v145.v102 = v773 end
local v170, v213 = v44.v168({
v134 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v21\\v10\\v9\\v9\\v23\\v7\\v105\\v8'")(),
v199 = v4("return '\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v12\\v19\\v49\\v195'")(),
v183 = 390,
v186 = 620,
v188 = 24,
v189 = 54,
v90 = v145,
v196 = true,
v211 = function()
v170.v212 = false
end,
})
v170.v191 = 0
v170.v190 = v58.v59(0, 0, 0)
v170.v212 = false
local v2829 = v4("return '\\v382\\v97\\v97'")()
local v1632 = v4("return ''")()
local v2830 = {}
local v2373 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v213)
v2373.v191 = 1
v2373.v115 = v113.v96(1, -12, 0, 76)
v2373.v112 = v113.v114(6, 2)
local v2831 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v195\\v6\\v194'")(), v2373)
v2831.v115 = v113.v96(1, 0, 0, 30)
v2831.v112 = v113.v114(0, 0)
v2831.v190 = v44.v56.v63
v2831.v173 = 0
v2831.v80 = v44.v78
v2831.v200 = 13
v2831.v201 = v44.v56.v71
v2831.v308 = v44.v56.v72
v2831.v306 = v4("return '\\v21\\v10\\v33\\v11\\v24\\v13\\v12\\v8\\v10\\v9\\v9\\v23\\v7\\v105\\v8\\v287\\v287\\v287'")()
v2831.v309 = false
v2831.v197 = v4("return ''")()
v44.v120(v2831, 7)
v44.v125(v2831, v44.v56.v76, 1)
local v2832 = v95.v96(v4("return '\\v49\\v50\\v46\\v33\\v104\\v104\\v23\\v7\\v105'")(), v2831)
v2832.v108 = v101.v96(0, 10)
local v2833 = {}
local v2834 = {"v2835("return '\\v531\\v12'")()v2836("return '\\v531\\v12'")()v2837("return '\\v531\\v12'")()v2838("return '\\v531\\v12'")()v2839("return '\\v531\\v12'")()v2840("return '\\v531\\v12'")()v2841("return '\\v531\\v12'")()v2842"}
local v2843 = v95.v96(v4("return '\\v21\\v24\\v11\\v6\\v34\\v34\\v23\\v7\\v105\\v171\\v11\\v33\\v5\\v10'")(), v2373)
v2843.v191 = 1
v2843.v173 = 0
v2843.v112 = v113.v114(0, 36)
v2843.v115 = v113.v96(1, 0, 0, 36)
v2843.v274 = 3
v2843.v1729 = v79.v1729.v116
v2843.v276 = v113.v114(#v2834 * 94, 0)
local v2844 = v95.v96(v4("return '\\v49\\v50\\v97\\v23\\v8\\v9\\v97\\v33\\v47\\v6\\v14\\v9'")(), v2843)
v2844.v2845 = v79.v2845.v2846
v2844.v100 = v101.v96(0, 5)
v2844.v98 = v79.v98.v99
local function v2847()
for v261, v262 in v252(v2830) do
local v2848 = v2829 == v4("return '\\v382\\v97\\v97'")() or v262.v2829 == v2829
local v2849 = v1632 == v4("return ''")() or v220.v730(v220.v892(v262.v222), v1632, 1, true) ~= nil
v262.v2850.v212 = v2848 and v2849
end
for v261, v262 in v252(v2833) do
local v271 = v262.v134 == v2829
v262.v239.v190 = v271 and v44.v56.v67 or v44.v56.v65
v262.v239.v201 = v271 and v44.v56.v57 or v44.v56.v71
end
end
for v261, v134 in v252(v2834) do
local v240 = v44.v243({v90 = v2843, v183 = 88, v186 = 30, v222 = v134, v244 = 10})
v2833[#v2833 + 1] = {v134 = v134, v239 = v240}
v240.v210:v160(function()
v2829 = v134
v2847()
end)
end
v2831:v502(v4("return '\\v52\\v10\\v194\\v9'")()):v160(function()
v1632 = v220.v892(v2831.v197 or v4("return ''")())
v2847()
end)
local v272 = v44.v272({ v90 = v213, v189 = 82, v273 = 40 })
v272.v190 = v58.v59(0, 0, 0)
v272.v191 = 0
local v94 = v95.v96(v4("return '\\v49\\v50\\v97\\v23\\v8\\v9\\v97\\v33\\v47\\v6\\v14\\v9'")(), v272)
v94.v98 = v79.v98.v99
v94.v100 = v101.v96(0, 7)
local v103 = v95.v96(v4("return '\\v49\\v50\\v46\\v33\\v104\\v104\\v23\\v7\\v105'")(), v272)
v103.v106 = v101.v96(0, 4)
v103.v107 = v101.v96(0, 8)
v103.v108 = v101.v96(0, 2)
v103.v109 = v101.v96(0, 2)
local v2851 = v35.v36 and v35.v36.v37(v4("return '\\v5\\v33\\v23\\v7\\v21\\v10\\v9\\v9\\v23\\v7\\v105\\v8'")()) or {}
v2851.v2852 = v32(v2851.v2852) == v4("return '\\v9\\v33\\v15\\v34\\v10'")() and v2851.v2852 or {}
local v2853 = {}
local function v2854()
if v35.v36 then v28(function() v35.v36.v40() end) end
end
local v110 = 0
local v2855 = v4("return '\\v509\\v675\\v380\\v341\\v509\\v341\\v676\\v52'")()
local function v2856(v2850, v256)
v2830[#v2830 + 1] = {
v2850 = v2850,
v2829 = v2855,
v222 = v220.v892(v198(v256 or v4("return ''")()))
}
v2847()
end
local function v2857()
v110 = v110 + 1
return (v110 - 1) * 48
end
local function v38(v255)
local v265 = v44.v256({
v90 = v272,
v222 = v255,
v266 = true,
v267 = 12,
v186 = 30,
v189 = v2857(),
v126 = v44.v56.v68,
})
v265.v99 = v110
v265.v115 = v113.v96(1, -12, 0, 30)
v265.v200 = 13
v2856(v265, v255)
return v265
end
local function v2858(v256, v37, v297)
local v2859 = v2851.v2852[v256]
local v2860 = { v256 = v256, v37 = v37, v297 = v297, v2861 = false }
v2853[#v2853 + 1] = v2860
if v32(v2859) == v4("return '\\v15\\v6\\v6\\v34\\v10\\v33\\v7'")() then
local v1210
local v410 = v28(function() v1210 = v37() end)
if v410 and v32(v1210) == v4("return '\\v15\\v6\\v6\\v34\\v10\\v33\\v7'")() and v1210 ~= v2859 then v28(v297) end
end
local v189 = v2857()
local v240, v236
local function v259()
local v237 = false
v28(function() v237 = v37() and true or false end)
v240.v197 = v256 .. (v237 and v4("return '\\v12\\v12\\v2862\\v2863\\v12\\v675\\v676'")() or v4("return '\\v12\\v12\\v2862\\v2863\\v12\\v675\\v171\\v171'")())
v236(v237)
v240.v201 = v237 and v58.v59(0, 0, 0) or v44.v56.v71
end
v240, v236 = v44.v239({
v90 = v272,
v189 = 0,
v186 = 42,
v222 = v256,
v238 = function()
v2860.v2861 = true
v28(v297)
local v410, v235 = v28(v37)
if v410 and v32(v235) == v4("return '\\v15\\v6\\v6\\v34\\v10\\v33\\v7'")() then
v2851.v2852[v256] = v235
v2854()
end
v259()
end,
})
v240.v99 = v110
v240.v115 = v113.v96(1, -12, 0, 42)
v240.v200 = 13
v259()
v2856(v240, v256)
return v240, v259
end
v2855 = v4("return '\\v509\\v675\\v380\\v341\\v509\\v341\\v676\\v52'")()
v38(v4("return '\\v593\\v2864\\v2865\\v593\\v2864\\v2865\\v12\\v509\\v675\\v380\\v341\\v509\\v341\\v676\\v52\\v12\\v593\\v2864\\v2865\\v593\\v2864\\v2865'")())
v2858(v4("return '\\v513\\v33\\v34\\v128\\v21\\v20\\v10\\v10\\v104\\v12\\v46\\v33\\v9\\v9\\v10\\v11\\v7'")(),
function() return v35.v753 end,
function()
v35.v753 = not v35.v753
if v35.v692 then v35.v692(v35.v753) end
end)
v2858(v4("return '\\v50\\v7\\v289\\v23\\v7\\v23\\v9\\v10\\v12\\v526\\v14\\v5\\v20'")(),
function() return v35.v855 end,
function()
if v35.v857 then v35.v857(not v35.v855) end
end)
v2858(v4("return '\\v123\\v33\\v11\\v20\\v10\\v9\\v12\\v21\\v20\\v10\\v10\\v104'")(),
function() return v35.v949 == true end,
function() if v35.v967 then v35.v967() end end)
v2858(v4("return '\\v171\\v34\\v6\\v33\\v9\\v12\\v46\\v34\\v33\\v9\\v289\\v6\\v11\\v5'")(),
function() return v35.v977 == true end,
function() if v35.v979 then v35.v979() end end)
v2858(v4("return '\\v49\\v7\\v34\\v6\\v24\\v128\\v12\\v987\\v6\\v6\\v5'")(),
function() return v35.v1073 end,
function() v35.v1073 = not v35.v1073 end)
v2855 = v4("return '\\v21\\v52\\v341\\v382\\v97'")()
v38(v4("return '\\v593\\v2864\\v2865\\v593\\v2864\\v2865\\v12\\v21\\v52\\v341\\v382\\v97\\v12\\v685\\v12\\v50\\v676\\v380\\v50\\v21\\v12\\v593\\v2864\\v2865\\v593\\v2864\\v2865'")())
v2858(v4("return '\\v50\\v7\\v22\\v23\\v8\\v23\\v15\\v34\\v10\\v12\\v21\\v9\\v10\\v33\\v34'")(),
function() return v35.v388 end,
function() if v35.v629 then v35.v629() elseif v35.v666 then v35.v666() end end)
v2858(v4("return '\\v382\\v14\\v9\\v6\\v12\\v50\\v7\\v22\\v23\\v8\\v12\\v6\\v7\\v12\\v21\\v9\\v10\\v33\\v34'")(),
function() return v35.v345 end,
function() v35.v345 = not v35.v345 end)
v2858(v4("return '\\v382\\v14\\v9\\v6\\v12\\v55\\v10\\v24\\v6\\v22\\v10\\v11\\v12\\v97\\v33\\v105\\v15\\v33\\v24\\v128'")(),
function() return v35.v347 == true end,
function()
v35.v347 = not (v35.v347 == true)
local v2866 = v35.v342
if v2866 then v2866.v346 = v35.v347 end
if v35.v36 then
local v805 = v35.v36.v37(v4("return '\\v23\\v7\\v22\\v23\\v8'")())
v805.v358 = v35.v347
v35.v36.v40()
end
end)
v2858(v4("return '\\v509\\v33\\v7\\v14\\v33\\v34\\v12\\v21\\v9\\v33\\v7\\v104\\v12\\v49\\v20\\v12\\v801\\v50\\v7\\v22\\v23\\v8\\v802'")(),
function() return v35.v342 and v35.v342.v348 == true end,
function()
local v2866 = v35.v342
if v2866 then
v2866.v348 = not (v2866.v348 == true)
if v35.v36 then
local v805 = v35.v36.v37(v4("return '\\v23\\v7\\v22\\v23\\v8'")())
v805.v350 = v2866.v348
v35.v36.v40()
end
end
end)
v2858(v4("return '\\v382\\v14\\v9\\v6\\v12\\v49\\v7\\v34\\v6\\v24\\v128\\v12\\v6\\v7\\v12\\v21\\v9\\v10\\v33\\v34'")(),
function() return v35.v1189 end,
function() v35.v1189 = not v35.v1189 end)
v2858(v4("return '\\v171\\v33\\v24\\v10\\v12\\v382\\v53\\v33\\v47'")(),
function() return v35.v1059 end,
function() if v35.v990 then v35.v990() end end)
v2855 = v4("return '\\v21\\v49\\v55\\v380\\v50\\v380\\v382\\v97'")()
v38(v4("return '\\v593\\v2864\\v2865\\v593\\v2864\\v2865\\v12\\v123\\v675\\v509\\v195\\v382\\v52\\v12\\v685\\v12\\v21\\v49\\v55\\v380\\v50\\v380\\v382\\v97\\v12\\v593\\v2864\\v2865\\v593\\v2864\\v2865'")())
v2858(v4("return '\\v382\\v7\\v9\\v23\\v12\\v55\\v33\\v105\\v104\\v6\\v34\\v34\\v12\\v685\\v12\\v714\\v7\\v6\\v24\\v128\\v15\\v33\\v24\\v128'")(),
function() return v35.v898 end,
function()
if v35.v910 then
v35.v910(not v35.v898)
end
end)
v2858(v4("return '\\v382\\v7\\v9\\v23\\v12\\v137\\v14\\v5\\v5\\v47'")(),
function() return true end,
function()
if v35.v924 and v35.v924.v297 then
end
end)
v2858(v4("return '\\v341\\v289\\v289\\v10\\v24\\v9\\v8\\v12\\v55\\v10\\v5\\v6\\v22\\v10\\v11'")(),
function() return v35.v1348 end,
function()
if v35.v1385 then v35.v1385(not v35.v1348) end
end)
v2858(v4("return '\\v382\\v14\\v9\\v6\\v12\\v55\\v10\\v8\\v10\\v9\\v12\\v195\\v33\\v34\\v34\\v6\\v6\\v7'")(),
function() return v35.v1299 end,
function()
if v35.v1301 then v35.v1301(not v35.v1299) end
end)
v2855 = v4("return '\\v380\\v50\\v21\\v49\\v382\\v97'")()
v38(v4("return '\\v593\\v2864\\v2865\\v593\\v2864\\v2865\\v12\\v380\\v50\\v21\\v49\\v382\\v97\\v12\\v593\\v2864\\v2865\\v593\\v2864\\v2865'")())
v2858(v4("return '\\v797\\v302\\v55\\v33\\v47'")(),
function() return v35.v803 end,
function() if v35.v849 then v35.v849() end end)
v2858(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v12\\v341\\v21\\v46'")(),
function() return v35.v1398 end,
function() if v35.v1425 then v35.v1425(not v35.v1398) end end)
v2858(v4("return '\\v195\\v33\\v8\\v10\\v12\\v675\\v53\\v7\\v10\\v11\\v12\\v341\\v21\\v46'")(),
function() return v35.v1399 end,
function() if v35.v1445 then v35.v1445(not v35.v1399) end end)
v2858(v4("return '\\v52\\v23\\v5\\v10\\v11\\v12\\v341\\v21\\v46'")(),
function() return v35.v1219 end,
function() v35.v1219 = not v35.v1219 end)
v2858(v4("return '\\v21\\v14\\v15\\v8\\v20\\v33\\v24\\v10\\v12\\v509\\v23\\v7\\v10\\v12\\v341\\v21\\v46'")(),
function() return v35.v1206 end,
function() v35.v1206 = not v35.v1206 end)
v2858(v4("return '\\v97\\v23\\v7\\v10\\v12\\v52\\v6\\v12\\v195\\v33\\v8\\v10'")(),
function() return v35.v1310 end,
function() if v35.v1344 then v35.v1344() end end)
do
local v1394 = v35.v36 and v35.v36.v37(v4("return '\\v22\\v23\\v8\\v14\\v33\\v34'")()) or {}
local v2867 = v44.v279({ v90 = v272, v189 = v2857(), v256 = v4("return '\\v46\\v675\\v380\\v12\\v685\\v12\\v171\\v23\\v10\\v34\\v104\\v12\\v6\\v289\\v12\\v380\\v23\\v10\\v53'")(), v182 = 50, v184 = 120, v280 = 1,
v37 = function() return v291(v35.v1060) or v291(v1394.v1392) or 70 end,
v297 = function(v284)
v35.v1060 = v284
if v35.v1061 then v35.v1061(v284) end
end,
v298 = function(v284, v294)
if v294 then v1394.v1392 = v284; v2854() end
end })
v2867.v99 = v110
v2867.v115 = v113.v96(1, -12, 0, 42)
v2856(v2867, v4("return '\\v46\\v675\\v380\\v12\\v171\\v23\\v10\\v34\\v104\\v12\\v6\\v289\\v12\\v380\\v23\\v10\\v53'")())
local v2868 = v44.v279({ v90 = v272, v189 = v2857(), v256 = v4("return '\\v797\\v302\\v55\\v33\\v47\\v12\\v46\\v10\\v11\\v24\\v10\\v7\\v9\\v33\\v105\\v10'")(), v182 = 0, v184 = 100, v280 = 1,
v37 = function() return v181.v290((v291(v35.v804) or 0.60) * 100 + 0.5) end,
v297 = function(v284)
v35.v804 = v181.v187(v284, 0, 100) / 100
if v35.v796 and v35.v803 then v321.v507(function() v28(v35.v796, true) end) end
end,
v298 = function(v284, v294)
if v294 then
v1394.v2869 = v284
local v950 = v35.v36 and v35.v36.v37(v4("return '\\v24\\v33\\v11\\v20\\v10\\v9'")())
if v950 then v950.v806 = v284 / 100 end
v2854()
end
end })
v2868.v99 = v110
v2868.v115 = v113.v96(1, -12, 0, 42)
v2856(v2868, v4("return '\\v797\\v302\\v55\\v33\\v47\\v12\\v46\\v10\\v11\\v24\\v10\\v7\\v9\\v33\\v105\\v10\\v12\\v52\\v11\\v33\\v7\\v8\\v20\\v33\\v11\\v10\\v7\\v24\\v47'")())
local v2870 = v291(v1394.v2869)
if v2870 then
v35.v804 = v181.v187(v2870, 0, 100) / 100
if v35.v796 and v35.v803 then v321.v507(function() v28(v35.v796, true) end) end
end
end
v2855 = v4("return '\\v714\\v341\\v678\\v195\\v50\\v676\\v383\\v21'")()
v38(v4("return '\\v593\\v2864\\v2865\\v593\\v2864\\v2865\\v12\\v714\\v341\\v678\\v195\\v50\\v676\\v383\\v21\\v12\\v593\\v2864\\v2865\\v593\\v2864\\v2865'")())
do
local v2871 = v44.v239({ v90 = v272, v189 = v2857(), v186 = 42, v222 = v4("return '\\v675\\v46\\v341\\v676\\v12\\v714\\v341\\v678\\v195\\v50\\v676\\v383\\v12\\v341\\v383\\v50\\v52\\v675\\v55'")(),
v238 = function()
if v35.v1055 then v35.v1055() end
end })
v2871.v99 = v110
v2871.v115 = v113.v96(1, -12, 0, 42)
v2856(v2871, v4("return '\\v675\\v20\\v10\\v7\\v12\\v714\\v10\\v47\\v15\\v23\\v7\\v104\\v12\\v341\\v104\\v23\\v9\\v6\\v11'")())
end
v2855 = v4("return '\\v49\\v52\\v50\\v97\\v50\\v52\\v678'")()
v38(v4("return '\\v593\\v2864\\v2865\\v593\\v2864\\v2865\\v12\\v49\\v52\\v50\\v97\\v50\\v52\\v678\\v12\\v593\\v2864\\v2865\\v593\\v2864\\v2865'")())
v2858(v4("return '\\v382\\v14\\v9\\v6\\v12\\v714\\v23\\v24\\v128\\v12\\v6\\v7\\v12\\v21\\v9\\v10\\v33\\v34'")(),
function() return v35.v1082 end,
function() v35.v1082 = not v35.v1082 end)
v2858(v4("return '\\v526\\v6\\v23\\v7\\v12\\v985\\v14\\v10\\v14\\v10'")(),
function() return v35.v1114 end,
function() if v35.v993 then v35.v993() end end)
v2858(v4("return '\\v382\\v14\\v9\\v6\\v12\\v195\\v14\\v47'")(),
function() return v35.v1615 end,
function() if v35.v992 then v35.v992() end end)
v2858(v4("return '\\v123\\v34\\v10\\v33\\v7\\v12\\v341\\v11\\v11\\v6\\v11\\v12\\v137\\v49\\v50\\v8'")(),
function() return v35.v927 end,
function() v35.v927 = not v35.v927 end)
v2855 = v4("return '\\v52\\v341\\v97\\v341\\v46\\v675\\v55\\v52'")()
v38(v4("return '\\v593\\v2864\\v2865\\v593\\v2864\\v2865\\v12\\v52\\v341\\v97\\v341\\v46\\v675\\v55\\v52\\v12\\v593\\v2864\\v2865\\v593\\v2864\\v2865'")())
v2858(v4("return '\\v382\\v14\\v9\\v6\\v12\\v52\\v46'")(),
function() return v35.v2580 end,
function() v35.v2580 = not (v35.v2580 ~= false) end)
v321.v322(15, function()
for v261, v262 in v252(v2853) do
if not v262.v2861 then
local v805 = v2851.v2852[v262.v256]
if v32(v805) == v4("return '\\v15\\v6\\v6\\v34\\v10\\v33\\v7'")() then
local v410, v1210 = v28(v262.v37)
if v410 and v32(v1210) == v4("return '\\v15\\v6\\v6\\v34\\v10\\v33\\v7'")() and v1210 ~= v805 then
v28(v262.v297)
end
end
end
end
end)
local v273 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")(), v170)
v273.v115 = v113.v96(1, -24, 0, 44)
v273.v112 = v113.v96(0, 12, 1, -52)
v273.v191 = 1
v273.v173 = 0
v44.v239({
v90 = v273,
v189 = 0,
v186 = 40,
v222 = v4("return '\\v675\\v46\\v341\\v676\\v12\\v52\\v46\\v12\\v46\\v382\\v676\\v341\\v97'")(),
v238 = function()
local v2568 = v772:v141(v4("return '\\v52\\v46\\v21\\v9\\v10\\v33\\v34\\v52\\v10\\v8\\v9\\v49\\v50'")())
or v773:v141(v4("return '\\v52\\v46\\v21\\v9\\v10\\v33\\v34\\v52\\v10\\v8\\v9\\v49\\v50'")())
if v2568 then
for v261, v122 in v252(v2568:v317()) do
if v122:v318(v4("return '\\v171\\v11\\v33\\v5\\v10'")()) then v122.v212 = true end
end
end
end,
}).v115 = v113.v96(0.48, -4, 0, 40)
local v2872 = v44.v239({
v90 = v273,
v189 = 0,
v186 = 40,
v222 = v4("return '\\v19\\v50\\v383\\v341'")(),
v238 = function() v170.v212 = false end,
})
v2872.v115 = v113.v96(0.48, -4, 0, 40)
v2872.v112 = v113.v96(0.52, 4, 0, 0)
local v1056 = v95.v96(v4("return '\\v21\\v24\\v11\\v10\\v10\\v7\\v137\\v14\\v23'")())
v1056.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v21\\v10\\v9\\v9\\v23\\v7\\v105\\v8\\v137\\v10\\v33\\v11'")()
v1056.v147 = false
v1056.v151 = true
v1056.v150 = 141
v28(function() v1056.v102 = v772 end)
if not v1056.v102 then v1056.v102 = v773 end
local v1057 = v44.v243({
v90 = v1056,
v183 = 52, v186 = 52,
v222 = v4("return '\\v593\\v1145\\v1146'")(),
v244 = 18,
v238 = function()
v170.v212 = not v170.v212
end,
})
v1057.v112 = v113.v96(0, 14, 0.5, -26)
v1057.v190 = v58.v59(0, 0, 0)
v1057.v191 = 0
v44.v125(v1057, v44.v56.v76, 1)
v35.v2873 = function()
v170.v212 = true
end
v35.v2874 = function()
v170.v212 = not v170.v212
end
end)
v321.v330(function()
v321.v331(2.5)
local v332 = v17:v18(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v8'")())
local v334 = v17:v18(v4("return '\\v55\\v14\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v1618 = v17:v18(v4("return '\\v52\\v53\\v10\\v10\\v7\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v854 = v17:v18(v4("return '\\v49\\v8\\v10\\v11\\v50\\v7\\v20\\v14\\v9\\v21\\v10\\v11\\v22\\v23\\v24\\v10'")())
local v335 = v332.v138
while not v335 do
v321.v331()
v335 = v332.v138
end
local v773 = v335:v139(v4("return '\\v46\\v34\\v33\\v47\\v10\\v11\\v137\\v14\\v23'")())
local v772 = (v136 and v136()) or v17:v18(v4("return '\\v123\\v6\\v11\\v10\\v137\\v14\\v23'")()) or v773
local v2875 = v4("return '\\v13\\v9\\v9\\v20\\v8\\v510\\v685\\v685\\v5\\v10\\v104\\v23\\v33\\v287\\v15\\v33\\v8\\v10\\v1019\\v1019\\v287\\v24\\v6\\v5\\v685\\v23\\v5\\v33\\v105\\v10\\v8\\v685\\v20\\v14\\v15\\v34\\v23\\v24\\v685\\v512\\v33\\v10\\v104\\v289\\v33\\v15\\v10\\v33\\v24\\v15\\v740\\v104\\v740\\v739\\v1019\\v744\\v742\\v289\\v741\\v104\\v744\\v1019\\v741\\v685\\v1019\\v740\\v24\\v288\\v24\\v512\\v744\\v289\\v787\\v664\\v21\\v24\\v11\\v10\\v10\\v7\\v8\\v13\\v6\\v9\\v288\\v787\\v288\\v512\\v302\\v739\\v739\\v302\\v787\\v512\\v288\\v787\\v739\\v787\\v1019\\v1019\\v287\\v20\\v7\\v105'")()
local v2876 = v4("return '\\v5\\v6\\v7\\v8\\v9\\v10\\v11\\v664\\v13\\v14\\v15\\v664\\v34\\v6\\v105\\v6\\v287\\v20\\v7\\v105'")()
local function v2877()
if v2878 and v2878(v2876) then
local v410, v26 = v28(v27, v2876)
if v410 and v32(v26) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and #v26 > 5000 then
return true
end
end
local v2879 = (v32(v2880) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() and v2880)
or (v32(v2881) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() and v2881)
or (v1453 and v32(v1453.v2880) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() and v1453.v2880)
or (v438 and v32(v438.v2880) == v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() and v438.v2880)
if not v2879 then
return false
end
local v410, v2037 = v28(v2879, { v2882 = v2875, v2883 = v4("return '\\v137\\v341\\v52'")() })
if not v410 or v32(v2037) ~= v4("return '\\v9\\v33\\v15\\v34\\v10'")() then
return false
end
local v213 = v2037.v2884 or v2037.v213
if v32(v213) ~= v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() or #v213 < 5000 then
return false
end
if v41 then
v28(v41, v2876, v213)
return true
end
return false
end
local function v2885()
if v32(v2886) ~= v4("return '\\v289\\v14\\v7\\v24\\v9\\v23\\v6\\v7'")() then
return nil
end
if not v2877() then
return nil
end
local v410, v2887 = v28(v2886, v2876)
if v410 and v32(v2887) == v4("return '\\v8\\v9\\v11\\v23\\v7\\v105'")() and #v2887 > 0 then
return v2887
end
return nil
end
v28(function()
local v140 = v772:v141(v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v97\\v6\\v105\\v6\\v49\\v50'")())
if v140 then
v140:v142()
end
end)
local v145 = v95.v96(v4("return '\\v21\\v24\\v11\\v10\\v10\\v7\\v137\\v14\\v23'")())
v145.v146 = v4("return '\\v509\\v6\\v7\\v8\\v9\\v10\\v11\\v97\\v6\\v105\\v6\\v49\\v50'")()
v145.v147 = false
v145.v151 = true
v145.v150 = 999999
v145.v148 = v79.v148.v149
v28(function()
v145.v102 = v772
end)
if not v145.v102 then
v145.v102 = v773
end
local v319 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v319.v146 = v4("return '\\v97\\v6\\v105\\v6\\v123\\v33\\v11\\v104'")()
v319.v232 = v179.v96(0.5, 1)
v319.v112 = v113.v96(0.5, 0, 1, -18)
v319.v115 = v113.v114(380, 130)
v319.v190 = v58.v59(0, 0, 0)
v319.v191 = 0
v319.v173 = 0
v319.v102 = v145
v95.v96(v4("return '\\v49\\v50\\v123\\v6\\v11\\v7\\v10\\v11'")(), v319).v124 = v101.v96(0, 14)
local v125 = v95.v96(v4("return '\\v49\\v50\\v21\\v9\\v11\\v6\\v128\\v10'")(), v319)
v125.v130 = 2
v125.v554 = 0.15
local v2888 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v2888.v190 = v58.v59(10, 10, 10)
v2888.v173 = 0
v2888.v115 = v113.v114(100, 110)
v2888.v112 = v113.v114(10, 10)
v2888.v2802 = true
v2888.v102 = v319
v95.v96(v4("return '\\v49\\v50\\v123\\v6\\v11\\v7\\v10\\v11'")(), v2888).v124 = v101.v96(0, 12)
local v2889 = v95.v96(v4("return '\\v49\\v50\\v21\\v9\\v11\\v6\\v128\\v10'")(), v2888)
v2889.v130 = 2
v2889.v554 = 0.1
local v829 = v95.v96(v4("return '\\v50\\v5\\v33\\v105\\v10\\v97\\v33\\v15\\v10\\v34'")())
v829.v146 = v4("return '\\v97\\v6\\v105\\v6'")()
v829.v191 = 1
v829.v115 = v113.v1435(1, 1)
v829.v112 = v113.v1435(0, 0)
v829.v2890 = v79.v2890.v2891
v829.v102 = v2888
v321.v330(function()
local v2887 = v2885()
if v2887 then
v829.v2892 = v2887
else
v28(function()
v829.v2892 = v2875
end)
end
end)
local v199 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")())
v199.v146 = v4("return '\\v52\\v23\\v9\\v34\\v10'")()
v199.v191 = 1
v199.v112 = v113.v114(122, 16)
v199.v115 = v113.v96(1, -134, 0, 38)
v199.v80 = v79.v80.v85
v199.v200 = 28
v199.v197 = v4("return '\\v509\\v675\\v676\\v21\\v52\\v341\\v55\\v12\\v19\\v49\\v195'")()
v199.v227 = v79.v227.v228
v199.v1142 = v79.v1142.v1131
v199.v201 = v58.v59(255, 255, 255)
v199.v1217 = 0.35
v199.v1230 = v58.v59(0, 0, 0)
v199.v102 = v319
local v2893 = v199:v525()
v2893.v146 = v4("return '\\v52\\v23\\v9\\v34\\v10\\v137\\v34\\v6\\v53'")()
v2893.v825 = 0.5
v2893.v1217 = 1
v2893.v2052 = v199.v2052 - 1
v2893.v112 = v199.v112 + v113.v114(0, 2)
v2893.v102 = v319
local v2894 = v95.v96(v4("return '\\v52\\v10\\v194\\v9\\v97\\v33\\v15\\v10\\v34'")())
v2894.v146 = v4("return '\\v123\\v11\\v10\\v104\\v23\\v9\\v8'")()
v2894.v191 = 1
v2894.v112 = v113.v114(122, 58)
v2894.v115 = v113.v96(1, -134, 0, 36)
v2894.v80 = v79.v80.v81
v2894.v200 = 13
v2894.v227 = v79.v227.v228
v2894.v1142 = v79.v1142.v1143
v2894.v201 = v58.v59(190, 190, 200)
v2894.v1217 = 0.55
v2894.v1230 = v58.v59(0, 0, 0)
v2894.v1141 = true
v2894.v197 = v4("return '\\v13\\v9\\v9\\v20\\v8\\v510\\v685\\v685\\v104\\v23\\v8\\v24\\v6\\v11\\v104\\v287\\v105\\v105\\v685\\v714\\v513\\v5\\v797\\v49\\v8\\v714\\v20\\v128'")()
v2894.v102 = v319
local v2895 = v95.v96(v4("return '\\v171\\v11\\v33\\v5\\v10'")())
v2895.v115 = v113.v96(1, -134, 0, 3)
v2895.v112 = v113.v114(122, 108)
v2895.v173 = 0
v2895.v102 = v319
v95.v96(v4("return '\\v49\\v50\\v123\\v6\\v11\\v7\\v10\\v11'")(), v2895).v124 = v101.v96(1, 0)
local v2896 = 0
v334.v757:v160(function(v1460)
if not v319.v102 then
return
end
v2896 = (v2896 + v1460 * 0.32) % 1
local v122 = v58.v2897(v2896, 0.9, 1)
local v1824 = v58.v2897((v2896 + 0.12) % 1, 0.85, 1)
v199.v201 = v122
v2893.v201 = v1824
v125.v129 = v122
v2889.v129 = v122
v2895.v190 = v122
end)
local v2898 = v319.v112
v319.v112 = v113.v96(0.5, 0, 1, 40)
v319.v191 = 1
v1618:v206(v319, v207.v96(0.4, v79.v1655.v2899, v79.v1657.v1658), {
v112 = v2898,
v191 = 0,
}):v208()
do
local v156, v2900, v2901
v319.v172 = true
v319.v159:v160(function(v161)
if v161.v162 == v79.v162.v163 or v161.v162 == v79.v162.v164 then
v156 = true
v2900 = v161.v112
v2901 = v319.v112
end
end)
v319.v165:v160(function(v161)
if v161.v162 == v79.v162.v163 or v161.v162 == v79.v162.v164 then
v156 = false
end
end)
v854.v166:v160(function(v161)
if not v156 then
return
end
if v161.v162 == v79.v162.v167 or v161.v162 == v79.v162.v164 then
local v39 = v161.v112 - v2900
v319.v112 = v113.v96(v2901.v116.v117, v2901.v116.v118 + v39.v116, v2901.v119.v117, v2901.v119.v118 + v39.v119)
end
end)
end
end)