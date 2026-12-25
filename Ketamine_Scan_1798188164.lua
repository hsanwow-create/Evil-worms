local v_u_1 = {
    ["PenLimit"] = 0.15,
    ["SearchRadius"] = 1,
    ["Shortcut"] = true,
    ["Stats"] = nil
}
local v_u_2 = math.sqrt
local v_u_3 = math.abs
local v_u_4 = math.sin
local v_u_5 = math.cos
local v_u_6 = math.atan2
local v_u_7 = math.asin
local v_u_8 = math.round
local v_u_9 = math.clamp
local v_u_10 = math.max
v_u_1.HEADER = 24
function v_u_1.WormBytes(p11) -- name: WormBytes
    return p11 - 2 + 6
end
local function v_u_19(p12, p13, p14) -- name: octEncode
    -- upvalues: (copy) v_u_3, (copy) v_u_8, (copy) v_u_9
    local v15 = v_u_3(p12) + v_u_3(p13) + v_u_3(p14)
    local v16 = p12 / v15
    local v17 = p13 / v15
    local v18
    if p14 / v15 < 0 then
        v18 = (1 - v_u_3(v17)) * (v16 >= 0 and 1 or -1)
        v17 = (1 - v_u_3(v16)) * (v17 >= 0 and 1 or -1)
    else
        v18 = v16
    end
    return v_u_9(v_u_8((v18 * 0.5 + 0.5) * 255), 0, 255), v_u_9(v_u_8((v17 * 0.5 + 0.5) * 255), 0, 255)
end
local function v_u_27(p20, p21) -- name: octDecode
    -- upvalues: (copy) v_u_3, (copy) v_u_2
    local v22 = p20 / 255 * 2 - 1
    local v23 = p21 / 255 * 2 - 1
    local v24 = 1 - v_u_3(v22) - v_u_3(v23)
    local v25
    if v24 < 0 then
        v25 = (1 - v_u_3(v23)) * (v22 >= 0 and 1 or -1)
        v23 = (1 - v_u_3(v22)) * (v23 >= 0 and 1 or -1)
    else
        v25 = v22
    end
    local v26 = v_u_2(v25 * v25 + v23 * v23 + v24 * v24)
    return v25 / v26, v23 / v26, v24 / v26
end
local function v_u_41(p28, p29, p30) -- name: frame
    -- upvalues: (copy) v_u_3, (copy) v_u_2
    local v31, v32, v33
    if v_u_3(p29) > 0.95 then
        v31 = 0
        v32 = 0
        v33 = 1
    else
        v31 = 0
        v32 = 1
        v33 = 0
    end
    local v34 = p29 * v31 - p30 * v32
    local v35 = p30 * v33 - p28 * v31
    local v36 = p28 * v32 - p29 * v33
    local v37 = v_u_2(v34 * v34 + v35 * v35 + v36 * v36)
    local v38 = v34 / v37
    local v39 = v35 / v37
    local v40 = v36 / v37
    return v38, v39, v40, v39 * p30 - v40 * p29, v40 * p28 - v38 * p30, v38 * p29 - v39 * p28
end
local function v_u_64(p42, p43, p44, p45) -- name: bendDir
    -- upvalues: (copy) v_u_41, (copy) v_u_5, (copy) v_u_4, (copy) v_u_2
    local v46, v47, v48, v49, v50, v51 = v_u_41(p42, p43, p44)
    local v52 = p45 // 16
    local v53 = p45 % 16
    local v54 = (v52 / 15 * 2 - 1) * 1.7453292519943295
    local v55 = (v53 / 15 * 2 - 1) * 1.3962634015954636
    local v56 = v_u_5(v54)
    local v57 = v_u_4(v54)
    local v58 = v_u_5(v55)
    local v59 = v_u_4(v55)
    local v60 = p42 * v56 * v58 + v46 * v57 * v58 + v49 * v59
    local v61 = p43 * v56 * v58 + v47 * v57 * v58 + v50 * v59
    local v62 = p44 * v56 * v58 + v48 * v57 * v58 + v51 * v59
    local v63 = v_u_2(v60 * v60 + v61 * v61 + v62 * v62)
    return v60 / v63, v61 / v63, v62 / v63
end
function v_u_1.EncodeChunk(p65, p66, p67, p68, p69, p70, p71, p72) -- name: EncodeChunk
    -- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_10, (copy) v_u_8, (copy) v_u_9, (copy) v_u_2, (copy) v_u_19, (copy) v_u_27, (copy) v_u_41, (copy) v_u_7, (copy) v_u_6, (copy) v_u_64
    local v73 = p65.B
    local v74 = p65.px
    local v75 = p65.py
    local v76 = p65.pz
    local v77 = v_u_1.WormBytes(v73)
    local v78 = v_u_1.PenLimit
    local v79 = v_u_1.SearchRadius
    local v80 = v_u_1.Stats
    local v81 = buffer.create(24 + p67 * v77)
    local v82 = p65.frozen or {}
    local v83 = p71 or {}
    local v84 = (-1 / 0)
    local v85 = (1 / 0)
    local v86 = (-1 / 0)
    local v87 = (1 / 0)
    local v88 = (-1 / 0)
    local v89 = (1 / 0)
    local v90 = 0
    local v91 = p72 or {}
    for v92 = p66, p66 + p67 - 1 do
        if v82[v92] or v83[v92] then
            continue
        end
        local v93 = (v92 - 1) * v73 + 1
        local v94 = v74[v93]
        local v95 = v75[v93]
        local v96 = v76[v93]
        if v94 - v94 ~= 0 or (v95 - v95 ~= 0 or v96 - v96 ~= 0) then
            continue
        end
        if v94 < v85 then
            v85 = v94
        end
        if v86 >= v94 then
            v94 = v86
        end
        if v95 < v87 then
            v87 = v95
        end
        if v88 >= v95 then
            v95 = v88
        end
        if v96 < v89 then
            v89 = v96
        end
        if v84 >= v96 then
            v96 = v84
        end
        v90 = v90 + 1
        v88 = v95
        v86 = v94
        v84 = v96
    end
    local v97, v98, v99
    if v90 > 0 then
        v97 = (v85 + v86) * 0.5
        v98 = (v87 + v88) * 0.5
        v99 = (v89 + v84) * 0.5
    else
        v97 = 0
        v98 = 0
        v99 = 0
    end
    buffer.writef64(v81, 0, p69)
    buffer.writeu16(v81, 8, p66)
    buffer.writeu8(v81, 10, p67)
    buffer.writef32(v81, 11, v97)
    buffer.writef32(v81, 15, v98)
    buffer.writef32(v81, 19, v99)
    local v100 = buffer.readf32(v81, 11)
    local v101 = buffer.readf32(v81, 15)
    local v102 = buffer.readf32(v81, 19)
    local v103 = 0
    local v104 = 0
    for v105 = p66, p66 + p67 - 1 do
        if v82[v105] or v83[v105] then
            continue
        end
        local v106 = (v105 - 1) * v73 + 1
        local v107 = v74[v106]
        local v108 = v75[v106]
        local v109 = v76[v106]
        if v107 - v107 ~= 0 or (v108 - v108 ~= 0 or v109 - v109 ~= 0) then
            continue
        end
        v103 = v_u_10(v103, v_u_3(v107 - v100), (v_u_3(v109 - v102)))
        v104 = v_u_10(v104, (v_u_3(v108 - v101)))
    end
    local v110 = 0
    while v110 < 8 and (v103 * 16 / 2 ^ v110 > 1023 or v104 * 16 / 2 ^ v110 > 511) do
        v110 = v110 + 1
    end
    buffer.writeu8(v81, 23, v110)
    local v111 = 16 / 2 ^ v110
    local v112 = 24
    for v113 = p66, p66 + p67 - 1 do
        if v82[v113] or v83[v113] then
            v112 = v112 + v77
        else
            local v114
            if v91[v113] then
                v114 = nil
            else
                v114 = p70
            end
            local v115 = (v113 - 1) * v73
            local v116 = v_u_9(v_u_8((v74[v115 + 1] - v100) * v111), -1023, 1023)
            local v117 = v_u_9(v_u_8((v75[v115 + 1] - v101) * v111), -511, 511)
            local v118 = v_u_9(v_u_8((v76[v115 + 1] - v102) * v111), -1023, 1023)
            local v119 = v116 + 1024 + (v118 + 1024) * 2048 + (v117 + 512) * 4194304
            buffer.writeu32(v81, v112, v119)
            local v120 = v100 + v116 / v111
            local v121 = v101 + v117 / v111
            local v122 = v102 + v118 / v111
            local v123 = v74[v115 + 2]
            local v124 = v75[v115 + 2]
            local v125 = v76[v115 + 2]
            local v126 = v123 - v120
            local v127 = v124 - v121
            local v128 = v125 - v122
            local v129 = v_u_2(v126 * v126 + v127 * v127 + v128 * v128)
            local v130, v131, v132
            if v129 < 1e-6 then
                v130 = 0
                v131 = 0
                v132 = -1
            else
                v130 = v126 / v129
                v131 = v127 / v129
                v132 = v128 / v129
            end
            local v133, v134 = v_u_19(v130, v131, v132)
            local v135, v136
            if v114 then
                local v137, v138, v139 = v_u_27(v133, v134)
                local v140 = v120 + v137 * p68
                local v141 = v121 + v138 * p68
                local v142 = v122 + v139 * p68
                local v143 = v_u_1.Shortcut and (v140 - v123) ^ 2 + (v141 - v124) ^ 2 + (v142 - v125) ^ 2 <= v78 * v78 and 0 or v114(v140, v141, v142)
                if v78 < v143 and v114(v123, v124, v125) + v78 < v143 then
                    if v80 then
                        v80.searches = v80.searches + 1
                    end
                    v135 = v134
                    v136 = v133
                    local v144 = (1 / 0)
                    for v145 = -v79, v79 do
                        for v146 = -v79, v79 do
                            local v147 = v_u_9(v133 + v145, 0, 255)
                            local v148 = v_u_9(v134 + v146, 0, 255)
                            local v149, v150, v151 = v_u_27(v147, v148)
                            local v152 = v120 + v149 * p68
                            local v153 = v121 + v150 * p68
                            local v154 = v122 + v151 * p68
                            local v155 = v114(v152, v153, v154)
                            local v156 = (v152 - v123) ^ 2 + (v153 - v124) ^ 2 + (v154 - v125) ^ 2 + 9 * v155 * v155
                            if v156 >= v144 then
                                continue
                            end
                            v135 = v148
                            v136 = v147
                            v144 = v156
                        end
                    end
                else
                    v135 = v134
                    v136 = v133
                end
            else
                v135 = v134
                v136 = v133
            end
            local v157 = v112 + 4
            buffer.writeu8(v81, v157, v136)
            local v158 = v112 + 5
            buffer.writeu8(v81, v158, v135)
            local v159, v160, v161 = v_u_27(v136, v135)
            local v162 = v120 + v159 * p68
            local v163 = v121 + v160 * p68
            local v164 = v122 + v161 * p68
            for v165 = 3, v73 do
                local v166 = v115 + v165
                local v167 = v74[v166]
                local v168 = v75[v166]
                local v169 = v76[v166]
                local v170 = v167 - v162
                local v171 = v168 - v163
                local v172 = v169 - v164
                local v173 = v_u_2(v170 * v170 + v171 * v171 + v172 * v172)
                local v174, v175, v176
                if v173 < 1e-6 then
                    v174 = v161
                    v175 = v160
                    v176 = v159
                else
                    v176 = v170 / v173
                    v175 = v171 / v173
                    v174 = v172 / v173
                end
                local v177, v178, v179, v180, v181, v182 = v_u_41(v159, v160, v161)
                local v183 = v176 * v159 + v175 * v160 + v174 * v161
                local v184 = v176 * v177 + v175 * v178 + v174 * v179
                local v185 = v_u_7((v_u_9(v176 * v180 + v175 * v181 + v174 * v182, -1, 1)))
                local v186 = v_u_9(v_u_8((v_u_6(v184, v183) / 1.7453292519943295 + 1) / 2 * 15), 0, 15)
                local v187 = v_u_9(v_u_8((v185 / 1.3962634015954636 + 1) / 2 * 15), 0, 15)
                local v188 = v186 * 16 + v187
                local v189, v190, v191 = v_u_64(v159, v160, v161, v188)
                local v192 = v162 + v189 * p68
                local v193 = v163 + v190 * p68
                local v194 = v164 + v191 * p68
                local v195 = (not v114 or v_u_1.Shortcut and (v192 - v167) ^ 2 + (v193 - v168) ^ 2 + (v194 - v169) ^ 2 <= v78 * v78) and 0 or v114(v192, v193, v194)
                if v114 and (v78 < v195 and v114(v167, v168, v169) + v78 < v195) then
                    if v80 then
                        v80.searches = v80.searches + 1
                    end
                    local v196 = (1 / 0)
                    for v197 = -v79, v79 do
                        for v198 = -v79, v79 do
                            local v199 = v_u_9(v186 + v197, 0, 15)
                            local v200 = v_u_9(v187 + v198, 0, 15)
                            local v201 = v199 * 16 + v200
                            local v202, v203, v204 = v_u_64(v159, v160, v161, v201)
                            local v205 = v162 + v202 * p68
                            local v206 = v163 + v203 * p68
                            local v207 = v164 + v204 * p68
                            local v208 = v114(v205, v206, v207)
                            local v209 = (v205 - v167) ^ 2 + (v206 - v168) ^ 2 + (v207 - v169) ^ 2 + 9 * v208 * v208
                            if v209 >= v196 then
                                continue
                            end
                            v191 = v204
                            v190 = v203
                            v189 = v202
                            v188 = v201
                            v196 = v209
                        end
                    end
                end
                local v210 = v112 + 6 + (v165 - 3)
                buffer.writeu8(v81, v210, v188)
                v162 = v162 + v189 * p68
                v163 = v163 + v190 * p68
                v164 = v164 + v191 * p68
                v161 = v191
                v160 = v190
                v159 = v189
            end
            v112 = v112 + v77
        end
    end
    return v81
end
function v_u_1.DecodeChunk(p211, p212, p213, p214, p215, p216, p217) -- name: DecodeChunk
    -- upvalues: (copy) v_u_1, (copy) v_u_27, (copy) v_u_64
    local v218 = buffer.readf64(p211, 0)
    local v219 = buffer.readu16(p211, 8)
    local v220 = buffer.readu8(p211, 10)
    local v221 = buffer.readf32(p211, 11)
    local v222 = buffer.readf32(p211, 15)
    local v223 = buffer.readf32(p211, 19)
    local v224 = 16 / 2 ^ buffer.readu8(p211, 23)
    local v225 = v_u_1.WormBytes(p213)
    local v226 = 24
    for v227 = 1, v220 do
        local v228 = (v227 - 1) * p213
        local v229 = buffer.readu32(p211, v226)
        if p217 then
            p217[v227] = v229 == 0
        end
        if v229 == 0 then
            v226 = v226 + v225
        else
            local v230 = v229 % 2048 - 1024
            local v231 = v229 // 2048 % 2048 - 1024
            local v232 = v229 // 4194304 - 512
            local v233 = v221 + v230 / v224
            local v234 = v222 + v232 / v224
            local v235 = v223 + v231 / v224
            local v236 = v228 + 1
            local v237 = v228 + 1
            local v238 = v228 + 1
            p214[v236] = v233
            p215[v237] = v234
            p216[v238] = v235
            local v239 = v_u_27
            local v240 = v226 + 4
            local v241 = buffer.readu8(p211, v240)
            local v242 = v226 + 5
            local v243, v244, v245 = v239(v241, (buffer.readu8(p211, v242)))
            local v246 = v233 + v243 * p212
            local v247 = v234 + v244 * p212
            local v248 = v235 + v245 * p212
            local v249 = v228 + 2
            local v250 = v228 + 2
            local v251 = v228 + 2
            p214[v249] = v246
            p215[v250] = v247
            p216[v251] = v248
            for v252 = 3, p213 do
                local v253 = v_u_64
                local v254 = v226 + 6 + (v252 - 3)
                v243, v244, v245 = v253(v243, v244, v245, (buffer.readu8(p211, v254)))
                v246 = v246 + v243 * p212
                v247 = v247 + v244 * p212
                v248 = v248 + v245 * p212
                local v255 = v228 + v252
                local v256 = v228 + v252
                local v257 = v228 + v252
                p214[v255] = v246
                p215[v256] = v247
                p216[v257] = v248
            end
            v226 = v226 + v225
        end
    end
    return v218, v219, v220
end
return v_u_1
