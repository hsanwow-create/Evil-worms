local v_u_1 = {}
v_u_1.__index = v_u_1
v_u_1.IN_BYTES = 44
v_u_1.RESULT_BYTES = 70
v_u_1.CAPSULE_BYTES = 40
local v_u_2 = math.sqrt
local v_u_3 = math.floor
local v_u_4 = math.min
local v_u_5 = math.abs
local v_u_6 = {}
for v7 = -1, 1 do
    for v8 = -1, 1 do
        for v9 = -1, 1 do
            if v7 <= 0 and (v7 ~= 0 or v8 <= 0 and (v8 ~= 0 or v9 <= 0)) then
                continue
            end
            table.insert(v_u_6, v9)
            table.insert(v_u_6, v8)
            table.insert(v_u_6, v7)
        end
    end
end
function v_u_1.new(p10) -- name: new
    -- upvalues: (copy) v_u_1
    local v11 = v_u_1
    local v12 = setmetatable({}, v11)
    v12.map = p10
    v12.at = {}
    v12.cn = {}
    v12.wn = {}
    v12.id = {}
    v12.worm = {}
    v12.rec = {}
    v12.cellOf = {}
    v12.slotOf = {}
    v12.occX = {}
    v12.occY = {}
    v12.occZ = {}
    v12.occN = {}
    v12.occS = {}
    local v13 = table.create(13, 0)
    local v14 = table.create(13, 0)
    local v15 = table.create(13, false)
    v12.nhS = v13
    v12.nhE = v14
    v12.nhOwn = v15
    v12.caps = {}
    v12.capPool = {}
    v12.out = nil
    v12.phase = table.create(7, 0)
    return v12
end
local function v_u_34(p16, p17) -- name: unpackCapsules
    -- upvalues: (copy) v_u_1
    local v18 = p16.caps
    local v19 = p16.capPool
    local v20 = not p17 and 0 or buffer.len(p17) // v_u_1.CAPSULE_BYTES
    for v21 = 1, v20 do
        local v22 = v19[v21]
        if v22 == nil then
            v22 = table.create(5, 0)
            v19[v21] = v22
        end
        local v23 = (v21 - 1) * v_u_1.CAPSULE_BYTES
        local v24 = buffer.readf64(p17, v23)
        local v25 = v23 + 8
        local v26 = buffer.readf64(p17, v25)
        local v27 = v23 + 16
        local v28 = buffer.readf64(p17, v27)
        v22[1] = v24
        v22[2] = v26
        v22[3] = v28
        local v29 = v23 + 24
        local v30 = buffer.readf64(p17, v29)
        local v31 = v23 + 32
        local v32 = buffer.readf64(p17, v31)
        v22[4] = v30
        v22[5] = v32
        v18[v21] = v22
    end
    for v33 = #v18, v20 + 1, -1 do
        v18[v33] = nil
    end
    return v18
end
function v_u_1.Step(p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46) -- name: Step
    -- upvalues: (copy) v_u_34, (copy) v_u_1, (copy) v_u_3, (copy) v_u_6, (copy) v_u_4, (copy) v_u_5, (copy) v_u_2
    local v47 = os.clock()
    local v48 = p35.at
    local v49 = p35.cn
    local v50 = p35.wn
    local v51 = p35.id
    local v52 = p35.worm
    local v53 = p35.rec
    local v54 = p35.map
    v54:SetCapsules((v_u_34(p35, p37)))
    local v55 = p39 * 2 * p43
    local v56 = v55 * v55
    local v57 = 1 / v55
    local v58 = v_u_1.IN_BYTES
    local v59 = p46 or buffer.len(p36) // v58
    local v60 = p35.cellOf
    local v61 = p35.slotOf
    local v62 = p35.occX
    local v63 = p35.occY
    local v64 = p35.occZ
    local v65 = p35.occN
    local v66 = p35.occS
    table.clear(v60)
    local v67 = 0
    local v68, v69, v70
    if v59 > 0 then
        v68 = buffer.readf64(p36, 4)
        v69 = buffer.readf64(p36, 12)
        v70 = buffer.readf64(p36, 20)
        if v68 ~= v68 or (v69 ~= v69 or v70 ~= v70) then
            v68 = 0
            v69 = 0
            v70 = 0
        end
    else
        v68 = 0
        v69 = 0
        v70 = 0
    end
    for v71 = 1, v59 do
        local v72 = (v71 - 1) * v58
        local v73 = v72 + 4
        local v74 = v_u_3(buffer.readf64(p36, v73) * v57)
        local v75 = v72 + 12
        local v76 = v_u_3(buffer.readf64(p36, v75) * v57)
        local v77 = v72 + 20
        local v78 = v_u_3(buffer.readf64(p36, v77) * v57)
        local v79 = v74 + 32768 + (v78 + 32768) * 65536 + (v76 + 512) * 4294967296
        local v80
        if v79 == v79 then
            v80 = v60[v79]
        else
            v80 = nil
        end
        if v80 == nil then
            v80 = v67 + 1
            if v79 == v79 then
                v60[v79] = v80
            end
            v62[v80] = v74
            v63[v80] = v76
            v64[v80] = v78
            v65[v80] = 0
            v67 = v80
        end
        v65[v80] = v65[v80] + 1
        v61[v71] = v80
    end
    local v81 = 1
    for v82 = 1, v67 do
        v81 = v81 + v65[v82]
        v66[v82] = v81
    end
    for v83 = 1, v59 do
        local v84 = (v83 - 1) * v58
        local v85 = v61[v83]
        local v86 = v66[v85] - 1
        v66[v85] = v86
        local v87 = v84 + 4
        local v88 = buffer.readf64(p36, v87) - v68
        local v89 = v84 + 12
        local v90 = buffer.readf64(p36, v89) - v69
        local v91 = v84 + 20
        local v92 = buffer.readf64(p36, v91) - v70
        v48[v86] = vector.create(v88, v90, v92)
        local v93 = buffer.readu32(p36, v84)
        local v94 = (v93 - 1) // p38
        v51[v86] = v93
        v52[v86] = v94
        v53[v86] = v84
        v49[v86] = Vector3.new(0, 0, 0)
        v50[v86] = Vector3.new(0, 0, 0)
    end
    local v95 = os.clock()
    local v96 = p35.nhS
    local v97 = p35.nhE
    local v98 = p35.nhOwn
    local v99 = 0
    for v100 = 1, v67 do
        local v101 = v62[v100]
        local v102 = v63[v100]
        local v103 = v64[v100]
        local v104
        if p41 <= v101 then
            v104 = v101 <= p42
        else
            v104 = false
        end
        local v105 = v66[v100]
        local v106 = v66[v100] + v65[v100] - 1
        if v104 then
            v99 = v99 + v65[v100]
        end
        local v107 = 0
        for v108 = 3, 39, 3 do
            local v109 = v101 + v_u_6[v108 - 2]
            local v110 = v60[v109 + 32768 + (v103 + v_u_6[v108] + 32768) * 65536 + (v102 + v_u_6[v108 - 1] + 512) * 4294967296]
            if not v110 then
                continue
            end
            local v111
            if p41 <= v109 then
                v111 = v109 <= p42
            else
                v111 = false
            end
            if not (v104 or v111) then
                continue
            end
            v107 = v107 + 1
            local v112 = v66[v110]
            local v113 = v66[v110] + v_u_4(v65[v110], 16) - 1
            v96[v107] = v112
            v97[v107] = v113
            v98[v107] = v111
        end
        if not v104 and v107 == 0 then
            break
        end
        for v114 = v105, v106 do
            local v115 = v48[v114]
            local v116 = v52[v114]
            local v117 = v51[v114]
            local v118 = Vector3.new(0, 0, 0)
            local v119 = Vector3.new(0, 0, 0)
            for v120 = 0, v107 do
                local v121, v122, v123
                if v120 == 0 then
                    if not v104 then
                        continue
                    end
                    v121 = v114 + 1
                    v122 = v_u_4(v114 + 16, v106)
                    v123 = true
                else
                    v121 = v96[v120]
                    v122 = v97[v120]
                    v123 = v98[v120]
                end
                for v124 = v121, v122 do
                    local v125 = v48[v124] - v115
                    local v126 = vector.dot(v125, v125)
                    if v126 >= v56 or v126 <= 1e-9 then
                        continue
                    end
                    local v127 = v52[v124] == v116
                    if v127 and v_u_5(v51[v124] - v117) == 1 then
                        continue
                    end
                    local v128 = v_u_2(v126)
                    local v129 = v125 * ((v55 - v128) / v128 * 0.5)
                    if v104 then
                        v115 = v115 - v129
                    end
                    if v123 then
                        v48[v124] = v48[v124] + v129
                    end
                    if v127 then
                        continue
                    end
                    local v130 = v125 * (p44 / v128)
                    local v131 = v125.y / v128
                    if v104 then
                        v118 = v118 - v130
                        if -v131 < 0.6 then
                            v119 = v119 - v130
                        end
                    end
                    if not v123 then
                        continue
                    end
                    v49[v124] = v49[v124] + v130
                    if v131 >= 0.6 then
                        continue
                    end
                    v50[v124] = v50[v124] + v130
                end
            end
            if not v104 then
                break
            end
            v48[v114] = v115
            v49[v114] = v49[v114] + v118
            v50[v114] = v50[v114] + v119
        end
    end
    local v132 = os.clock()
    local v133 = v_u_1.RESULT_BYTES
    local v134 = v99 * v133
    local v135 = p35.out
    if v135 == nil or (buffer.len(v135) < v134 or buffer.len(v135) > v134 + v134 // 4 + 64 * v133) then
        v135 = buffer.create(v134 + v134 // 16 + 16 * v133)
        p35.out = v135
    end
    local v136 = not workspace:GetAttribute("GroundOnlyOff")
    local v137 = 0
    for v138 = 1, v67 do
        if p41 > v62[v138] or v62[v138] > p42 then
            continue
        end
        for v139 = v66[v138], v66[v138] + v65[v138] - 1 do
            local v140 = v48[v139]
            local v141 = v140.x + v68
            local v142 = v140.y + v69
            local v143 = v140.z + v70
            local v144, v145, v146, v147, v148, v149, v150 = v54:Resolve(v141, v142, v143, p39, p45)
            local v151
            if v150 and v136 or (v144 - v141) ^ 2 + (v145 - v142) ^ 2 + (v146 - v143) ^ 2 <= 0.0025 then
                v151 = v149
            else
                local v152, v153
                v144, v145, v146, v152, v153, v151 = v54:Resolve(v144, v145, v146, p39, p45)
                v147 = v152 or v147
                v148 = v153 or v148
                if v151 then
                    if v151 <= 0 then
                        v151 = v149
                    end
                else
                    v151 = v149
                end
            end
            local v154 = v49[v139]
            local v155 = v50[v139]
            local v156 = v154.x
            local v157 = v154.y
            local v158 = v154.z
            local v159 = v155.x
            local v160 = v155.y
            local v161 = v155.z
            if v147 then
                v156 = v156 + v147.X
                v157 = v157 + v147.Y
                v158 = v158 + v147.Z
            end
            if v148 then
                v159 = v159 + v148.X
                v160 = v160 + v148.Y
                v161 = v161 + v148.Z
            end
            local v162 = v53[v139]
            local v163 = v162 + 28
            local v164 = buffer.readf32(p36, v163)
            local v165 = v162 + 32
            local v166 = buffer.readf32(p36, v165)
            local v167 = v162 + 36
            local v168 = buffer.readf32(p36, v167)
            local v169 = v162 + 40
            local v170 = buffer.readf32(p36, v169)
            local v171 = 0
            local v172 = v_u_2(v159 * v159 + v160 * v160 + v161 * v161)
            local v173 = 0
            local v174 = 0
            local v175 = 0
            local v176
            if v172 > 1e-6 then
                v171 = v171 + 2
                v176 = v159 / v172
                v174 = v160 / v172
                v175 = v161 / v172
                if v148 then
                    v170 = v175
                    v168 = v174
                    v166 = v176
                    v164 = 0.25
                else
                    local v177 = v166
                    v166 = v176
                    v176 = v177
                end
            elseif v164 > 0 then
                v164 = v164 - p40
                v171 = v171 + 2
                v156 = v156 + v166
                v157 = v157 + v168
                v158 = v158 + v170
                v176 = v166
                v175 = v170
                v174 = v168
            else
                v176 = v166
                v166 = v173
            end
            local v178 = v_u_2(v156 * v156 + v157 * v157 + v158 * v158)
            local v179, v180, v181
            if v178 > 1e-6 then
                v171 = v171 + 1
                v179 = v156 / v178
                v180 = v157 / v178
                v181 = v158 / v178
            else
                v180 = 0
                v181 = 0
                v179 = 0
            end
            local v182 = v51[v139]
            buffer.writeu32(v135, v137, v182)
            local v183 = v137 + 4
            buffer.writef64(v135, v183, v144)
            local v184 = v137 + 12
            buffer.writef64(v135, v184, v145)
            local v185 = v137 + 20
            buffer.writef64(v135, v185, v146)
            local v186 = v137 + 28
            buffer.writef32(v135, v186, v179)
            local v187 = v137 + 32
            buffer.writef32(v135, v187, v180)
            local v188 = v137 + 36
            buffer.writef32(v135, v188, v181)
            local v189 = v137 + 40
            buffer.writef32(v135, v189, v166)
            local v190 = v137 + 44
            buffer.writef32(v135, v190, v174)
            local v191 = v137 + 48
            buffer.writef32(v135, v191, v175)
            local v192 = v137 + 52
            buffer.writeu8(v135, v192, v171)
            local v193 = v137 + 53
            buffer.writef32(v135, v193, v164)
            local v194 = v137 + 57
            buffer.writef32(v135, v194, v176)
            local v195 = v137 + 61
            buffer.writef32(v135, v195, v168)
            local v196 = v137 + 65
            buffer.writef32(v135, v196, v170)
            local v197 = v137 + 69
            buffer.writeu8(v135, v197, v151 or 0)
            v137 = v137 + v133
        end
    end
    local v198 = os.clock()
    local v199 = p35.phase
    local v200 = (v95 - v47) * 1000
    local v201 = (v132 - v95) * 1000
    local v202 = (v198 - v132) * 1000
    v199[1] = v200
    v199[2] = v201
    v199[3] = v202
    v199[4] = v59
    v199[5] = v99
    v199[6] = p41
    v199[7] = p42
    return v135, v99
end
return v_u_1
