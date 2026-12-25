local v_u_1 = require(script.Parent:WaitForChild("SpikeLog"))
local v_u_2 = require(script.Parent:WaitForChild("GroupParking"))
local v_u_3 = require(script.Parent:WaitForChild("RenderGroup"))
local v_u_4 = {}
v_u_4.__index = v_u_4
local v_u_5 = {}
local v_u_6 = (1 / 0)
local v_u_7 = RaycastParams.new()
v_u_7.FilterType = Enum.RaycastFilterType.Include
local v_u_8 = nil
local v_u_9 = false
local function v_u_14(p10) -- name: setupBury
    -- upvalues: (ref) v_u_8, (ref) v_u_9, (copy) v_u_7, (ref) v_u_6
    v_u_8 = p10
    v_u_9 = p10 == nil
    local v11
    if p10 then
        v11 = p10:FindFirstChild("Ground")
    else
        v11 = p10
    end
    local v12 = v_u_7
    local v13
    if v11 then
        v13 = { workspace.Terrain, v11 }
    else
        v13 = { workspace.Terrain }
    end
    v12.FilterDescendantsInstances = v13
    if p10 then
        p10 = p10:GetAttribute("FloorY")
    end
    v_u_6 = typeof(p10) ~= "number" and (1 / 0) or p10 - 10
end
local function v_u_19() -- name: startCFrame
    local v15 = workspace:FindFirstChild("Map")
    local v16
    if v15 then
        v16 = v15:GetAttribute("FieldCenter")
    else
        v16 = v15
    end
    if v15 then
        v15 = v15:GetAttribute("FloorY")
    end
    local v17 = typeof(v16) ~= "Vector3" and Vector3.new(0, 0, 0) or v16
    local v18 = (typeof(v15) ~= "number" and 0 or v15) - 10
    return CFrame.new(v17.X, v18, v17.Z)
end
local function v_u_44(p20, p21, p22) -- name: hideWorm
    -- upvalues: (copy) v_u_7, (ref) v_u_6, (copy) v_u_1, (copy) v_u_5
    local v23 = p20.groupOf[p21]
    if not p20.hidden[p21] then
        p20.parking:Release(v23)
    end
    p20.hidden[p21] = true
    p20.hideFrame[p21] = p20.frame
    local v24 = p20.info.Cinv
    local v25 = p20.bones[p21]
    for v26 = 2, #v25 do
        v25[v26].Transform = v24[v26]
    end
    local v27 = p20.parts[p21]
    local v28 = p22 or v27.CFrame
    local v29 = v28 * p20.headOffset
    local v30 = v29.Y - 8
    local v31 = workspace
    local v32 = v29.X
    local v33 = v29.Y + 300
    local v34 = v29.Z
    local v35 = v31:Raycast(Vector3.new(v32, v33, v34), Vector3.new(0, -600, 0), v_u_7)
    if v35 then
        v30 = v35.Position.Y - 6
    end
    local v36 = v_u_6
    local v37 = math.min(v30, v36) - v29.Y
    local v38 = v28.Position + Vector3.new(0, v37, 0)
    if p20.parking:IsParked(v23) then
        v27.CFrame = v28.Rotation + v38
    else
        local v39 = p20.moveParts
        table.insert(v39, v27)
        local v40 = p20.moveCFs
        local v41 = v28.Rotation + v38
        table.insert(v40, v41)
    end
    v_u_1.Count("hide")
    local v42 = v_u_5[p21]
    if v42 then
        local v43 = (v38 - v42).Magnitude
        if v43 > 30 then
            v_u_1.Count("hideMove" .. (v43 > 100 and ">100" or ">30"))
        end
    end
    v_u_5[p21] = v38
end
local function v_u_48(p45) -- name: boneChain
    local v46 = p45:FindFirstChildWhichIsA("Bone")
    local v47 = {}
    while v46 do
        table.insert(v47, v46)
        v46 = v46:FindFirstChildWhichIsA("Bone")
    end
    return v47
end
function v_u_4.ReadTemplate(p49) -- name: ReadTemplate
    -- upvalues: (copy) v_u_48
    local v50 = v_u_48(p49)
    local v51 = #v50 >= 2
    assert(v51, "Worm template needs a chain of at least 2 bones")
    local v52 = CFrame.identity
    local v53 = {}
    local v54 = {}
    local v55 = {}
    local v56 = 0
    local v57 = {}
    local v58 = {}
    for v59, v60 in v50 do
        v53[v59] = v60.CFrame
        v54[v59] = v60.CFrame:Inverse()
        v52 = v52 * v60.CFrame
        v55[v59] = v52.Rotation
        if v59 > 1 then
            v56 = v56 + v60.CFrame.Position.Magnitude
        end
        for v61, v62 in { v54[v59]:GetComponents() } do
            v57[(v59 - 1) * 12 + v61] = v62
        end
        local v63 = { v55[v59]:GetComponents() }
        for v64 = 1, 9 do
            v58[(v59 - 1) * 9 + v64] = v63[v64 + 3]
        end
    end
    local v65 = {
        ["C"] = v53,
        ["Cinv"] = v54,
        ["LrRot"] = v55,
        ["CinvN"] = v57,
        ["LrN"] = v58,
        ["beads"] = #v50,
        ["restLength"] = v56 / (#v50 - 1)
    }
    local v66 = p49.Size.X
    local v67 = p49.Size.Y
    v65.radius = math.min(v66, v67) / 2
    local v68 = v56 / 2
    local v69 = p49.Size.X
    local v70 = p49.Size.Y
    v65.boundRadius = v68 + math.max(v69, v70)
    return v65
end
function v_u_4.new(p71, p72, p73, p74, p75, p76) -- name: new
    -- upvalues: (copy) v_u_4, (copy) v_u_2
    local v77 = v_u_4
    local v78 = setmetatable({}, v77)
    v78.info = p72
    v78.config = p75
    v78.headOffset = p72.C[1].Position
    v78.rebury = nil
    v78.buryFor = nil
    if p76 and p76.Girth ~= 1 then
        local v79 = p71:Clone()
        local v80 = p71.Size.X * p76.Girth
        local v81 = p71.Size.Y * p76.Girth
        local v82 = p71.Size.Z
        v79.Size = Vector3.new(v80, v81, v82)
        v78.thickTemplate = v79
        v78.thickEvery = p76.Every
        v78.thickLift = p72.radius * (p76.Girth - 1)
    else
        v78.thickEvery = (1 / 0)
        v78.thickLift = 0
    end
    v78.parts = {}
    v78.bones = {}
    v78.ups = {}
    v78.hidden = {}
    v78.hideFrame = {}
    v78.frame = 0
    v78.repackAt = 0
    v78.moveParts = {}
    v78.moveCFs = {}
    v78.template = p71
    v78.parent = p74
    v78.groupOf = {}
    v78.openGroup = {}
    v78.firstGroup = {}
    v78.groupCount = {}
    v78.parking = v_u_2.new(p74, p75.ParkGroupAfter or 8)
    if p75.ParkGroups == false then
        v78.parking:SetEnabled(false)
    end
    v78:Grow(p73)
    v78.foldedNow = {}
    v78.bands = {
        0,
        0,
        0,
        0
    }
    return v78
end
function v_u_4.Grow(p83, p84) -- name: Grow
    -- upvalues: (copy) v_u_19, (copy) v_u_3, (copy) v_u_48
    for v85 = #p83.parts + 1, p84 do
        local v86
        if v85 % p83.thickEvery == 0 then
            v86 = p83.thickTemplate
        else
            v86 = p83.template
        end
        local v87 = v86:Clone()
        v87.Anchored = true
        v87.CanCollide = false
        v87.CanTouch = false
        v87.CanQuery = false
        v87.CastShadow = p83.config.CastShadow
        v87.CFrame = v_u_19()
        local v88 = p83.groups
        if v88 == nil then
            v88 = {}
            p83.groups = v88
        end
        local v89 = p83.openGroup
        local v90 = v85 % p83.thickEvery == 0 and "thick" or "normal"
        local v91 = v89[v90]
        if v91 == nil or p83.groupCount[v91] >= 50 then
            local v92 = Instance.new("Model")
            v92.Name = "WormGroup" .. #v88 + 1
            if p83.config.IsolateGroups ~= false then
                v_u_3.Isolate(v92)
            end
            table.insert(v88, v92)
            v91 = #v88
            p83.groupCount[v91] = 0
            v89[v90] = v91
            p83.firstGroup[v90] = p83.firstGroup[v90] or v91
            local v93 = p83.parking:Add(v92) == #v88
            assert(v93, "Renderer: render groups and parking out of step")
        end
        v87.Parent = v88[v91]
        local v94 = p83.groupCount
        v94[v91] = v94[v91] + 1
        p83.groupOf[v85] = v91
        p83.parts[v85] = v87
        p83.bones[v85] = v_u_48(v87)
        p83.ups[v85] = Vector3.new(0, 1, 0)
        p83.hidden[v85] = true
    end
end
local function v_u_106(p95, p96) -- name: buildFree
    local v97 = p95.parking
    local v98 = p95.groupOf
    local v99 = p95.hidden
    local v100 = p95.hideFrame
    local v101 = {
        ["normal"] = {},
        ["thick"] = {}
    }
    for v102 = #p95.parts, 1, -1 do
        local v103 = v98[v102]
        if not v99[v102] or (v100[v102] == p96 or v97:IsParked(v103)) then
            continue
        end
        local v104
        if v102 % p95.thickEvery == 0 then
            v104 = v101.thick
        else
            v104 = v101.normal
        end
        local v105 = v104[v103]
        if v105 == nil then
            v105 = {}
            v104[v103] = v105
        end
        table.insert(v105, v102)
    end
    p95.free = v101
    p95.freeFrame = p96
end
local function v_u_130(p107, p108, p109) -- name: packWorm
    -- upvalues: (copy) v_u_106, (copy) v_u_5
    local v110 = p107.parking
    local v111 = p107.groupOf
    local v112 = p107.hidden
    local v113 = v111[p108]
    if v113 == p107.firstGroup[p108 % p107.thickEvery == 0 and "thick" or "normal"] and not v110:IsParked(v113) then
        return nil
    end
    if p107.freeFrame ~= p109 then
        v_u_106(p107, p109)
    end
    local v114
    if p108 % p107.thickEvery == 0 then
        v114 = p107.free.thick
    else
        v114 = p107.free.normal
    end
    local v115 = 1
    local v116
    if v110:IsParked(v113) then
        v116 = #p107.groups
    else
        v116 = v113 - 1
    end
    for v117 = v115, v116 do
        local v118 = v114[v117]
        if not v118 or #v118 <= 0 then
            continue
        end
        local v119 = table.remove(v118)
        if v119 == p108 or (not v112[v119] or v111[v119] ~= v117) then
            continue
        end
        local v120 = p107.parts
        local v121 = p107.bones
        local v122 = v120[v119]
        local v123 = v120[p108]
        v120[p108] = v122
        v120[v119] = v123
        local v124 = v121[v119]
        local v125 = v121[p108]
        v121[p108] = v124
        v121[v119] = v125
        v111[p108] = v117
        v111[v119] = v113
        local v126 = v_u_5
        local v127 = v_u_5
        local v128 = v_u_5[v119]
        local v129 = v_u_5[p108]
        v126[p108] = v128
        v127[v119] = v129
        return v119
    end
    if v110:IsParked(v113) then
        p107.freeFrame = nil
    end
    return nil
end
local function v_u_136(p131, p132, p133) -- name: repackWorm
    -- upvalues: (copy) v_u_130, (copy) v_u_44
    local v134 = p131.groupOf[p132]
    local v135 = v_u_130(p131, p132, p133)
    if v135 == nil then
        return false
    end
    p131.parking:Use(p131.groupOf[p132])
    p131.parking:Release(v134)
    v_u_44(p131, v135)
    return true
end
function v_u_4.Update(p137, p138, p139, p140, p141, p142) -- name: Update
    -- upvalues: (ref) v_u_8, (copy) v_u_14, (ref) v_u_9, (copy) v_u_7, (ref) v_u_6, (copy) v_u_19, (copy) v_u_44, (copy) v_u_1, (copy) v_u_130, (copy) v_u_5, (copy) v_u_136
    local v143 = p137.info
    local v144 = p137.config
    local v145 = v143.beads
    local v146 = v143.Cinv
    local v147 = v143.Cinv[1]
    local v148 = v143.CinvN
    local v149 = v143.LrN
    local v150 = p138.dx
    local v151 = p138.dy
    local v152 = p138.dz
    local v153 = p138.rx
    local v154 = p138.ry
    local v155 = p138.rz
    local v156 = p137.parts
    local v157 = p137.bones
    local v158 = p137.ups
    local v159 = p137.hidden
    local v160 = p137.moveParts
    local v161 = p137.moveCFs
    p137.frame = p140
    local v162 = p138.undrawn
    local v163 = v162 ~= nil
    table.clear(v160)
    table.clear(v161)
    if v_u_8 == nil or v_u_8.Parent == nil then
        p137.rebury = nil
        local v164 = workspace:FindFirstChild("Map")
        if v164 and v164:GetAttribute("Loading") == nil then
            v_u_14(v164)
        elseif not v_u_9 then
            v_u_8 = nil
            v_u_9 = true
            v_u_7.FilterDescendantsInstances = { workspace.Terrain }
            v_u_6 = (1 / 0)
        end
    end
    if v_u_8 ~= nil and (v_u_8.Parent ~= nil and p137.buryFor ~= v_u_8) then
        p137.buryFor = v_u_8
        p137.rebury = {
            ["home"] = nil,
            ["nextW"] = 1,
            ["home"] = v_u_19()
        }
    end
    local v165 = v144.RenderDistance * v144.RenderDistance
    local v166 = v144.LodDistance * v144.LodDistance
    local v167 = v144.LodSkip
    local v168 = v144.OffscreenSkip
    local v169 = v144.NearSkip or 1
    local v170 = (not v144.FarDistance or p137.parent:GetAttribute("FarTierOff")) and (1 / 0) or v144.FarDistance * v144.FarDistance
    local v171 = v144.FarSkip or v167
    local v172 = p137.parent:GetAttribute("UpdateBudgetOverride") or v144.UpdateBudget
    local v173 = 1
    local v174 = p137.lastWantedNear
    local v175 = p137.lastWantedRest
    local v176
    if v172 and (v174 and (v175 and v172 < v174 + v175)) then
        if v172 * 0.75 <= v174 then
            local v177 = (v174 + v175) / v172
            v176 = math.ceil(v177)
            v173 = v176
        else
            local v178 = v175 / (v172 - v174)
            local v179 = math.ceil(v178)
            v176 = math.min(6, v179)
        end
    else
        v176 = 1
    end
    local v180 = 0
    local v181 = 0
    for v182 = p138.W + 1, #v156 do
        if v159[v182] then
            continue
        end
        v_u_44(p137, v182)
    end
    local v183 = p139.CFrame
    local v184 = v183.Position
    local v185 = v183.LookVector
    local v186 = v183.RightVector
    local v187 = v183.UpVector
    local v188 = v184.X
    local v189 = v184.Y
    local v190 = v184.Z
    local v191 = p139.FieldOfView
    local v192 = math.rad(v191) / 2
    local v193 = math.tan(v192)
    local v194 = p139.ViewportSize
    local v195 = v193 * (v194.Y <= 0 and 1 or v194.X / v194.Y)
    local v196 = v143.boundRadius
    local v197 = (v145 + 1) // 2
    local v198 = math.abs
    local v199 = 0
    local v200 = 0
    local v201
    if type(p141) == "table" then
        v201 = p141
    else
        v201 = nil
    end
    local v202 = p137.foldedNow
    local v203 = p137.thickEvery
    local v204 = p137.thickLift
    local v205 = p137.parking
    local v206 = 0
    local v207 = 0
    local v208 = 0
    local v209 = 0
    local v210 = 0
    local v211 = p137.firstGroup.normal
    local v212 = p137.firstGroup.thick
    local v213
    if v163 then
        v213 = p137.repackAt <= p140
    else
        v213 = v163
    end
    local v214 = p138.list
    local v215 = 1
    local v216
    if v214 then
        v216 = p138.listN
    else
        v216 = p138.W
    end
    for v217 = v215, v216 do
        local v218
        if v214 then
            v218 = v214[v217]
        else
            v218 = v217
        end
        local v219 = (v218 - 1) * v145
        if p142 and p142[v218] then
            if v159[v218] then
                v_u_1.Count("showFolded")
                if v163 then
                    v_u_130(p137, v218, p140)
                end
                p137.parking:Use(p137.groupOf[v218])
                p137.hidden[v218] = false
            end
            if not v202[v218] then
                local v220 = v157[v218]
                for v221 = 2, #v220 do
                    v220[v221].Transform = v146[v221]
                end
                v202[v218] = true
                v_u_1.Count("fold")
            end
            local v222 = v219 + 1
            local v223 = v156[v218]
            table.insert(v160, v223)
            local v224 = CFrame.new(v150[v222], v151[v222], v152[v222]) * v147
            table.insert(v161, v224)
            local v225 = v150[v222]
            local v226 = v151[v222]
            local v227 = v152[v222]
            local v228 = Vector3.new(v225, v226, v227)
            local v229 = v_u_5[v218]
            if v229 then
                local v230 = (v228 - v229).Magnitude
                if v230 > 30 then
                    v_u_1.Count("foldMove" .. (v230 > 100 and ">100" or ">30"))
                end
            end
            v_u_5[v218] = v228
        else
            if v202[v218] then
                v_u_1.Count("unfold")
            end
            v202[v218] = nil
            if v162 and v162[v218] then
                if v159[v218] then
                    continue
                end
                v_u_44(p137, v218)
            else
                local v231 = v219 + v197
                local v232 = v150[v231] - v188
                local v233 = v151[v231] - v189
                local v234 = v152[v231] - v190
                local v235 = v232 * v232 + v233 * v233 + v234 * v234
                if v165 < v235 then
                    if v159[v218] then
                        continue
                    end
                    v_u_44(p137, v218)
                else
                    local v236 = v232 * v185.X + v233 * v185.Y + v234 * v185.Z
                    local v237 = v198(v232 * v186.X + v233 * v186.Y + v234 * v186.Z)
                    local v238 = v198(v232 * v187.X + v233 * v187.Y + v234 * v187.Z)
                    local v239
                    if -v196 < v236 and v237 - v196 * 1.3 < v236 * v195 then
                        v239 = v238 - v196 * 1.3 < v236 * v193
                    else
                        v239 = false
                    end
                    if v239 then
                        if v235 < 3600 then
                            v206 = v206 + 1
                        elseif v235 < 8100 then
                            v207 = v207 + 1
                        elseif v235 < 16900 then
                            v208 = v208 + 1
                        else
                            v209 = v209 + 1
                        end
                    end
                    local v240
                    if v239 then
                        v240 = v235 <= v166
                    else
                        v240 = v239
                    end
                    local v241
                    if v239 then
                        if v170 < v235 then
                            v241 = v171
                        elseif v166 < v235 then
                            v241 = v167
                        else
                            v241 = v169
                        end
                    else
                        v241 = v168
                    end
                    local v242
                    if v240 then
                        v181 = v181 + 1 / v241
                        v242 = v241 * v173
                    else
                        v180 = v180 + 1 / v241
                        v242 = v241 * v176
                    end
                    if v159[v218] or (v242 <= 1 or (p140 + v218) % v242 == 0) then
                        if v159[v218] then
                            v_u_1.Count("show")
                            if v163 then
                                v_u_130(p137, v218, p140)
                            end
                            p137.parking:Use(p137.groupOf[v218])
                            p137.hidden[v218] = false
                        elseif v213 and v210 < 6 then
                            local v243 = p137.groupOf[v218]
                            local v244
                            if v218 % v203 == 0 then
                                v244 = v212
                            else
                                v244 = v211
                            end
                            if v243 ~= v244 and v_u_136(p137, v218, p140) then
                                v210 = v210 + 1
                            end
                        end
                        v199 = v199 + 1
                        local v245 = v157[v218]
                        local v246 = v158[v218] + Vector3.new(0, 0.05, 0)
                        local v247 = Vector3.new(-0, -0, -1)
                        local v248 = 1
                        local v249 = 0
                        local v250 = 0
                        local v251 = 0
                        local v252 = 1
                        local v253 = 0
                        local v254 = 0
                        local v255 = 0
                        local v256 = 1
                        local v257 = 0
                        local v258 = 0
                        local v259 = 0
                        local v260
                        if v201 then
                            v260 = v201[v218]
                        else
                            v260 = p141
                        end
                        local v261 = v218 % v203 ~= 0 and 0 or v204
                        local v262 = v219 + 1
                        local v263 = v153[v262] + (v150[v262] - v153[v262]) * v260
                        local v264 = v154[v262] + (v151[v262] - v154[v262]) * v260
                        local v265 = v155[v262] + (v152[v262] - v155[v262]) * v260
                        for v266 = 1, v145 do
                            local v267 = v219 + v266
                            local v268 = Vector3.new(v263, v264, v265)
                            local v269, v270, v271
                            if v266 < v145 then
                                local v272 = v267 + 1
                                v269 = v153[v272] + (v150[v272] - v153[v272]) * v260
                                v270 = v154[v272] + (v151[v272] - v154[v272]) * v260
                                v271 = v155[v272] + (v152[v272] - v155[v272]) * v260
                                local v273 = v269 - v263
                                local v274 = v270 - v264
                                local v275 = v271 - v265
                                local v276 = Vector3.new(v273, v274, v275)
                                local v277 = v276.Magnitude
                                if v277 > 0.00001 then
                                    v247 = v276 / v277
                                end
                            else
                                v270 = v264
                                v269 = v263
                                v271 = v265
                            end
                            local v278 = v246 - v247 * v246:Dot(v247)
                            local v279 = v278.Magnitude
                            if v279 < 0.001 then
                                local v280 = v198(v247.Y) < 0.9 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)
                                v246 = (v280 - v247 * v280:Dot(v247)).Unit
                            else
                                v246 = v278 / v279
                            end
                            if v261 > 0 then
                                v268 = v268 + v246 * v261
                            end
                            local v281 = v247.X
                            local v282 = v247.Y
                            local v283 = v247.Z
                            local v284 = v246.X
                            local v285 = v246.Y
                            local v286 = v246.Z
                            local v287 = v282 * v286 - v283 * v285
                            local v288 = v283 * v284 - v281 * v286
                            local v289 = v281 * v285 - v282 * v284
                            local v290 = (v266 - 1) * 9
                            local v291 = v149[v290 + 1]
                            local v292 = v149[v290 + 2]
                            local v293 = v149[v290 + 3]
                            local v294 = v149[v290 + 4]
                            local v295 = v149[v290 + 5]
                            local v296 = v149[v290 + 6]
                            local v297 = v149[v290 + 7]
                            local v298 = v149[v290 + 8]
                            local v299 = v149[v290 + 9]
                            local v300 = v287 * v291 + v284 * v294 - v281 * v297
                            local v301 = v287 * v292 + v284 * v295 - v281 * v298
                            local v302 = v287 * v293 + v284 * v296 - v281 * v299
                            local v303 = v288 * v291 + v285 * v294 - v282 * v297
                            local v304 = v288 * v292 + v285 * v295 - v282 * v298
                            local v305 = v288 * v293 + v285 * v296 - v282 * v299
                            local v306 = v289 * v291 + v286 * v294 - v283 * v297
                            local v307 = v289 * v292 + v286 * v295 - v283 * v298
                            local v308 = v289 * v293 + v286 * v296 - v283 * v299
                            local v309 = v268.X
                            local v310 = v268.Y
                            local v311 = v268.Z
                            if v266 == 1 then
                                v158[v218] = v246
                                local v312 = v_u_5[v218]
                                if v312 then
                                    local v313 = (v268 - v312).Magnitude
                                    if v313 > 30 then
                                        v_u_1.Count("move" .. (v313 > 100 and ">100" or ">30"))
                                    end
                                end
                                v_u_5[v218] = v268
                                local v314 = v156[v218]
                                table.insert(v160, v314)
                                local v315 = CFrame.new(v309, v310, v311, v300, v301, v302, v303, v304, v305, v306, v307, v308) * v147
                                table.insert(v161, v315)
                            else
                                local v316 = (v266 - 1) * 12
                                local v317 = v148[v316 + 1]
                                local v318 = v148[v316 + 2]
                                local v319 = v148[v316 + 3]
                                local v320 = v148[v316 + 4]
                                local v321 = v148[v316 + 5]
                                local v322 = v148[v316 + 6]
                                local v323 = v148[v316 + 7]
                                local v324 = v148[v316 + 8]
                                local v325 = v148[v316 + 9]
                                local v326 = v148[v316 + 10]
                                local v327 = v148[v316 + 11]
                                local v328 = v148[v316 + 12]
                                local v329 = v320 * v248 + v321 * v249 + v322 * v250
                                local v330 = v320 * v251 + v321 * v252 + v322 * v253
                                local v331 = v320 * v254 + v321 * v255 + v322 * v256
                                local v332 = v323 * v248 + v324 * v249 + v325 * v250
                                local v333 = v323 * v251 + v324 * v252 + v325 * v253
                                local v334 = v323 * v254 + v324 * v255 + v325 * v256
                                local v335 = v326 * v248 + v327 * v249 + v328 * v250
                                local v336 = v326 * v251 + v327 * v252 + v328 * v253
                                local v337 = v326 * v254 + v327 * v255 + v328 * v256
                                local v338 = v309 - v257
                                local v339 = v310 - v258
                                local v340 = v311 - v259
                                v245[v266].Transform = CFrame.new(v329 * v338 + v330 * v339 + v331 * v340 + v317, v332 * v338 + v333 * v339 + v334 * v340 + v318, v335 * v338 + v336 * v339 + v337 * v340 + v319, v329 * v300 + v330 * v303 + v331 * v306, v329 * v301 + v330 * v304 + v331 * v307, v329 * v302 + v330 * v305 + v331 * v308, v332 * v300 + v333 * v303 + v334 * v306, v332 * v301 + v333 * v304 + v334 * v307, v332 * v302 + v333 * v305 + v334 * v308, v335 * v300 + v336 * v303 + v337 * v306, v335 * v301 + v336 * v304 + v337 * v307, v335 * v302 + v336 * v305 + v337 * v308)
                            end
                            v254 = v306
                            v249 = v301
                            v248 = v300
                            v259 = v311
                            v258 = v310
                            v253 = v305
                            v252 = v304
                            v251 = v303
                            v250 = v302
                            v257 = v309
                            v256 = v308
                            v255 = v307
                            v265 = v271
                            v264 = v270
                            v263 = v269
                        end
                    else
                        v200 = v200 + 1
                    end
                end
            end
        end
    end
    if v213 then
        p137.repackAt = p140 + (v210 > 0 and 4 or 60)
    end
    local v341 = p137.rebury
    if v341 then
        local v342 = #v156
        local v343 = v341.nextW
        local v344 = v343 + 50 - 1
        local v345 = math.min(v344, v342)
        for v346 = v343, v345 do
            if not v159[v346] then
                continue
            end
            v_u_44(p137, v346, v341.home)
        end
        if v342 <= v345 then
            p137.rebury = nil
        else
            v341.nextW = v345 + 1
        end
    end
    if #v160 > 0 then
        workspace:BulkMoveTo(v160, v161, Enum.BulkMoveMode.FireCFrameChanged)
    end
    v205:Step(os.clock())
    p137.lastUpdated = v199
    p137.lastCulled = v200
    p137.lastWanted = v180 + v181
    p137.lastWantedNear = v181
    p137.lastWantedRest = v180
    local v347 = p137.bands
    v347[1] = v206
    v347[2] = v207
    v347[3] = v208
    v347[4] = v209
end
return v_u_4
