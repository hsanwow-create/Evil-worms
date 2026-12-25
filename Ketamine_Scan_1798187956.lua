local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("UserInputService")
local v4 = game:GetService("GuiService")
local v_u_5 = game:GetService("ReplicatedStorage")
local v_u_6 = v_u_5:WaitForChild("WormSwarm")
local v7 = v_u_6:WaitForChild("Remotes")
local v8 = {}
for _, v9 in { "Snapshot", "BallSnapshot", "SnakeSnapshot" } do
    local v10 = v7:WaitForChild(v9).OnClientEvent
    table.insert(v8, v10:Connect(function() end))
end
local v_u_11 = require(v_u_6:WaitForChild("Config"))
local v12 = require(v_u_6:WaitForChild("Renderer"))
local v_u_13 = require(v_u_6:WaitForChild("Codec"))
local v_u_14 = require(v_u_6:WaitForChild("ClientState"))
local v_u_15 = require(v_u_6:WaitForChild("ClientPerf"))
local v_u_16 = require(v_u_6:WaitForChild("SpikeLog"))
local v_u_17 = require(v_u_6:WaitForChild("BenchHooks"))
local v_u_18 = require(v_u_6:WaitForChild("LowShadows"))
local v_u_19 = require(v_u_6:WaitForChild("LowFoliage"))
local v_u_20 = require(v_u_5:WaitForChild("Services"):WaitForChild("SettingsService"):WaitForChild("ClientSettings"))
local v21 = require(v_u_6:WaitForChild("BallPackets"))
local v_u_22 = require(v_u_6:WaitForChild("SnakePackets")).FIRST_ID
local v_u_23 = require(v_u_5:WaitForChild("Services"):WaitForChild("WormBallService"):WaitForChild("BallController"))
local v_u_24 = require(v_u_5:WaitForChild("Services"):WaitForChild("WormSnakeService"):WaitForChild("SnakeController"))
local v_u_25 = require(v_u_5:WaitForChild("Services"):WaitForChild("CombatService"):WaitForChild("Shared"):WaitForChild("CombatPackets"))
local v26 = require(v_u_5:WaitForChild("Services"):WaitForChild("CombatService"):WaitForChild("WormEvents"))
local v_u_27 = require(v_u_5:WaitForChild("Packages"):WaitForChild("Iris"))
local v_u_28 = require(v_u_5:WaitForChild("Services"):WaitForChild("CombatService"):WaitForChild("VFX"))
local v29 = v_u_6:WaitForChild("Remotes"):WaitForChild("Snapshot")
local v30 = v_u_6:WaitForChild("WormTemplate")
if not v30:IsA("MeshPart") then
    v30 = v30:FindFirstChildWhichIsA("MeshPart", true)
end
assert(v30, "WormSwarm: WormTemplate needs a skinned MeshPart")
local v31 = v12.ReadTemplate(v30)
local v_u_32 = Instance.new("Folder")
v_u_32.Name = "WormSwarm_Local"
v_u_32.Parent = workspace
local v_u_33 = v_u_11.WormCount
local v_u_34 = v31.beads
local v_u_35 = v_u_33 * v_u_34
local v_u_36 = v31.restLength
local v_u_37 = v31.radius
local v_u_38 = v_u_3.TouchEnabled and not v_u_3.KeyboardEnabled or v4:IsTenFootInterface()
local v_u_39 = 0
local v_u_40 = (1 / 0)
local v_u_41 = {}
local v_u_42 = 0
local v_u_43 = 0
local v_u_44 = nil
local function v_u_58(p45) -- name: setQuality
    -- upvalues: (copy) v_u_11, (ref) v_u_39, (copy) v_u_16, (ref) v_u_40, (copy) v_u_18, (copy) v_u_19, (copy) v_u_41, (ref) v_u_44, (copy) v_u_32, (ref) v_u_42, (ref) v_u_43, (copy) v_u_25
    local v46 = #v_u_11.Quality
    local v47 = math.clamp(p45, 1, v46)
    if v47 ~= v_u_39 then
        v_u_16.Count("quality")
        v_u_39 = v47
        local v48 = v_u_11.Quality[v47]
        for v49, v50 in v48 do
            if v49 == "Name" or (v49 == "MaxWorms" or (v49 == "Shadows" or v49 == "Foliage")) then
                continue
            end
            v_u_11[v49] = v50
        end
        v_u_11.RenderDistance = v48.RenderDistance or v_u_11.RenderDistance
        v_u_40 = v48.MaxWorms or (1 / 0)
        v_u_18.Set(v48.Shadows == false)
        v_u_19.Set(v48.Foliage == false)
        local v51 = v_u_41
        table.clear(v51)
        if v_u_44 then
            local v52 = v_u_44
            local v53
            if v_u_40 < (1 / 0) then
                v53 = v_u_41
            else
                v53 = nil
            end
            v52.undrawn = v53
        end
        v_u_32:SetAttribute("Quality", v48.Name)
        local v54 = v_u_11.RenderDistance or 0
        local v55 = os.clock()
        v_u_42 = v54
        v_u_43 = v55
        local v56 = v_u_25.DrawLimit
        local v57 = math.ceil(v54)
        v56:Fire((math.clamp(v57, 0, 65535)))
    end
end
local v59 = require(v_u_5:WaitForChild("Services"):WaitForChild("CombatService"):WaitForChild("Shared"):WaitForChild("CombatConfig")).ThickWorm
local v_u_60 = v12.new(v30, v31, v_u_33, v_u_32, v_u_11, v59)
local v_u_61 = nil
local v_u_62 = nil
local v_u_63 = 0
local v64 = 0
local v_u_65 = false
if v_u_2:IsStudio() then
    local v66 = Instance.new("BindableFunction")
    v66.Name = "WormRenderDebug"
    function v66.OnInvoke(p67, p68)
        -- upvalues: (copy) v_u_60, (ref) v_u_65, (ref) v_u_62, (ref) v_u_63, (ref) v_u_61
        if p67 == "parking" then
            if p68 ~= nil then
                v_u_60.parking:SetEnabled(p68 == true)
            end
            return v_u_60.parking:Stats()
        elseif p67 == "stats" then
            return {
                ["updated"] = v_u_60.lastUpdated,
                ["culled"] = v_u_60.lastCulled,
                ["wanted"] = v_u_60.lastWanted
            }
        elseif p67 == "walkall" then
            v_u_65 = p68 == true
            return v_u_65
        elseif p67 == "split" then
            local v69 = v_u_62
            local v70 = v_u_63
            local v71 = math.max(v70, 1)
            v_u_62 = table.create(9, 0)
            v_u_63 = 0
            local v72 = {}
            for v73, v74 in v69 or {} do
                local v75 = v74 / v71 * 1000000
                v72[v73] = math.round(v75) / 1000
            end
            return v72
        else
            if p67 == "drawset" and v_u_61 then
                return v_u_61(p68)
            end
            if p67 ~= "check" then
                return nil
            end
            local v76 = v_u_60.parking
            local v77 = {}
            local v78 = {}
            for v79, v80 in v_u_60.parts do
                local v81 = v_u_60.groupOf[v79]
                if v_u_60.hidden[v79] then
                    continue
                end
                v77[v81] = (v77[v81] or 0) + 1
                if not v76:IsParked(v81) and (v80.Parent ~= nil and v80.Parent.Parent ~= nil) then
                    continue
                end
                local v82 = "worm " .. v79 .. " drawn in parked group " .. v81
                table.insert(v78, v82)
            end
            for v83 in v76.models do
                if (v77[v83] or 0) == v76.inUse[v83] then
                    continue
                end
                local v84 = v76.inUse[v83]
                local v85 = v77[v83] or 0
                table.insert(v78, ("group %d inUse %d but %d drawn"):format(v83, v84, v85))
            end
            return v78
        end
    end
    v66.Parent = v_u_1.LocalPlayer
end
local v_u_86 = require(v_u_6:WaitForChild("IceShells"))
v_u_86.Init(v_u_60, v30, v_u_32, v59)
local v_u_87 = v_u_43
local v_u_88 = v_u_42
local v_u_89 = v_u_39
local v_u_90 = v_u_62
local v_u_91 = v_u_40
local v_u_92 = v64
local v_u_93 = v_u_44
local v_u_94 = {}
local v_u_95 = {}
local v_u_96 = {}
local v_u_97 = {}
for v98 = 1, 4 do
    local v99 = table.create(v_u_35, 0)
    local v100 = table.create(v_u_35, 0)
    local v101 = table.create(v_u_35, 0)
    v_u_94[v98] = v99
    v_u_95[v98] = v100
    v_u_96[v98] = v101
    v_u_97[v98] = table.create(v_u_33, (-1 / 0))
end
local v_u_102 = table.create(v_u_33, 0)
local v_u_103 = {}
local v_u_104 = {}
local v_u_105 = {}
local v_u_106 = {}
local v_u_107 = {}
local v_u_108 = {}
local v_u_109 = 0
local v_u_110 = 0
local v_u_111 = table.create(v_u_33, false)
local v_u_112 = {}
local v_u_113 = {}
local v_u_114 = {}
local v_u_115 = {}
local v_u_116 = {}
local v_u_117 = {}
local v_u_118 = {}
local v_u_119 = 0
local v_u_120 = nil
local function v_u_142(p121) -- name: ensureCapacity
    -- upvalues: (ref) v_u_33, (copy) v_u_11, (copy) v_u_34, (copy) v_u_94, (copy) v_u_95, (copy) v_u_96, (copy) v_u_97, (ref) v_u_35, (copy) v_u_102, (copy) v_u_111, (ref) v_u_120, (ref) v_u_93, (copy) v_u_60
    if p121 > v_u_33 then
        local v122 = v_u_11.WormGrowBatch or 100
        local v123 = v_u_33
        local v124 = (p121 - v_u_33) / v122
        local v125 = v123 + math.ceil(v124) * v122
        local v126 = v125 * v_u_34
        for v127 = 1, 4 do
            local v128 = v_u_94[v127]
            local v129 = v_u_95[v127]
            local v130 = v_u_96[v127]
            local v131 = v_u_97[v127]
            for v132 = v_u_35 + 1, v126 do
                v128[v132] = 0
                v129[v132] = 0
                v130[v132] = 0
            end
            for v133 = v_u_33 + 1, v125 do
                v131[v133] = (-1 / 0)
            end
        end
        for v134 = v_u_33 + 1, v125 do
            v_u_102[v134] = 0
            v_u_111[v134] = false
            v_u_120[v134] = 1
        end
        for v135 = v_u_35 + 1, v126 do
            local v136 = v_u_93.rx
            local v137 = v_u_93.ry
            local v138 = v_u_93.rz
            v136[v135] = 0
            v137[v135] = -100000
            v138[v135] = 0
            local v139 = v_u_93.dx
            local v140 = v_u_93.dy
            local v141 = v_u_93.dz
            v139[v135] = 0
            v140[v135] = -100000
            v141[v135] = 0
        end
        v_u_60:Grow(v125)
        v_u_33 = v125
        v_u_35 = v126
        v_u_93.W = v_u_33
    end
end
local v_u_143 = nil
local v_u_144 = (-1 / 0)
v29.OnClientEvent:Connect(function(p145)
    -- upvalues: (copy) v_u_15, (ref) v_u_109, (ref) v_u_110, (copy) v_u_13, (copy) v_u_36, (copy) v_u_34, (copy) v_u_103, (copy) v_u_104, (copy) v_u_105, (copy) v_u_106, (ref) v_u_144, (copy) v_u_142, (copy) v_u_111, (copy) v_u_114, (copy) v_u_118, (copy) v_u_117, (ref) v_u_143, (copy) v_u_112, (copy) v_u_102, (copy) v_u_97, (copy) v_u_94, (copy) v_u_95, (copy) v_u_96
    local v146 = v_u_15.Start()
    v_u_109 = v_u_109 + buffer.len(p145)
    v_u_110 = v_u_110 + 1
    local v147, v148, v149 = v_u_13.DecodeChunk(p145, v_u_36, v_u_34, v_u_103, v_u_104, v_u_105, v_u_106)
    if v_u_144 < v147 then
        v_u_144 = v147
    end
    for v150 = 1, v149 do
        local v151 = v148 + v150 - 1
        v_u_142(v151)
        if v_u_106[v150] then
            continue
        end
        if v_u_111[v151] and not v_u_114[v151] then
            local v152 = v_u_118[v151]
            if v152 == nil or v147 - v152 > 1.2 then
                v_u_117[v151] = v147
            end
            if v152 == nil or v152 < v147 then
                v_u_118[v151] = v147
            end
            if v147 - v_u_117[v151] < 1.5 then
                continue
            end
            v_u_143(v151)
        end
        if v_u_112[v151] and v_u_112[v151] <= v147 or v_u_114[v151] and v147 < v_u_114[v151] then
            continue
        end
        local v153 = v_u_102[v151]
        if v153 ~= 0 and v_u_97[v153][v151] >= v147 then
            continue
        end
        local v154 = v153 % 4 + 1
        local v155 = v_u_94[v154]
        local v156 = v_u_95[v154]
        local v157 = v_u_96[v154]
        local v158 = (v151 - 1) * v_u_34
        local v159 = (v150 - 1) * v_u_34
        for v160 = 1, v_u_34 do
            local v161 = v158 + v160
            local v162 = v158 + v160
            local v163 = v158 + v160
            local v164 = v_u_103[v159 + v160]
            local v165 = v_u_104[v159 + v160]
            local v166 = v_u_105[v159 + v160]
            v155[v161] = v164
            v156[v162] = v165
            v157[v163] = v166
        end
        v_u_97[v154][v151] = v147
        v_u_102[v151] = v154
    end
    v_u_15.Stop("Swarm snapshot", v146)
end)
v_u_44 = {
    ["W"] = nil,
    ["rx"] = nil,
    ["ry"] = nil,
    ["rz"] = nil,
    ["dx"] = nil,
    ["dy"] = nil,
    ["dz"] = nil,
    ["live"] = nil,
    ["liveN"] = 0,
    ["list"] = nil,
    ["listN"] = 0,
    ["W"] = v_u_33,
    ["rx"] = table.create(v_u_35, 0),
    ["ry"] = table.create(v_u_35, -100000),
    ["rz"] = table.create(v_u_35, 0),
    ["dx"] = table.create(v_u_35, 0),
    ["dy"] = table.create(v_u_35, -100000),
    ["dz"] = table.create(v_u_35, 0),
    ["live"] = table.create(v_u_33, 0),
    ["list"] = table.create(v_u_33, 0)
}
v_u_120 = table.create(v_u_33, 1)
local v167
if v_u_38 then
    v167 = v_u_11.MobileStartQuality
else
    v167 = v_u_11.StartQuality
end
v_u_58(v167)
local function v_u_174(p168) -- name: resetWorm
    -- upvalues: (copy) v_u_102, (copy) v_u_107, (copy) v_u_41, (copy) v_u_117, (copy) v_u_118, (copy) v_u_97, (copy) v_u_34, (ref) v_u_44
    v_u_102[p168] = 0
    v_u_107[p168] = nil
    v_u_41[p168] = nil
    local v169 = v_u_118
    v_u_117[p168] = nil
    v169[p168] = nil
    v_u_97[1][p168] = (-1 / 0)
    v_u_97[2][p168] = (-1 / 0)
    v_u_97[3][p168] = (-1 / 0)
    v_u_97[4][p168] = (-1 / 0)
    local v170 = (p168 - 1) * v_u_34
    for v171 = v170 + 1, v170 + v_u_34 do
        local v172 = v_u_44.ry
        local v173 = v_u_44.dy
        v172[v171] = -100000
        v173[v171] = -100000
    end
end
v_u_143 = function(p175)
    -- upvalues: (copy) v_u_174, (copy) v_u_111, (copy) v_u_116, (copy) v_u_115, (copy) v_u_114, (copy) v_u_112, (copy) v_u_113, (ref) v_u_119, (copy) v_u_32
    v_u_174(p175)
    v_u_111[p175] = false
    v_u_116[p175] = nil
    v_u_115[p175] = nil
    v_u_114[p175] = nil
    v_u_112[p175] = nil
    v_u_113[p175] = nil
    v_u_119 = v_u_119 + 1
    v_u_32:SetAttribute("GhostsRevived", v_u_119)
end
v26.Both(v_u_25.WormDied, "Died", function(p176)
    -- upvalues: (copy) v_u_142, (copy) v_u_111, (copy) v_u_174, (copy) v_u_116, (copy) v_u_115, (copy) v_u_114, (copy) v_u_112, (copy) v_u_113
    if p176 >= 1 then
        v_u_142(p176)
        v_u_111[p176] = true
        v_u_174(p176)
        v_u_116[p176] = true
        v_u_115[p176] = nil
        v_u_114[p176] = nil
        v_u_112[p176] = nil
        v_u_113[p176] = nil
    end
end)
local v_u_177 = {}
local v_u_178 = {}
v26.Both(v_u_25.WormRespawned, "Respawned", function(p179)
    -- upvalues: (copy) v_u_142, (copy) v_u_111, (copy) v_u_116, (copy) v_u_174, (copy) v_u_177, (copy) v_u_178
    if p179 >= 1 then
        v_u_142(p179)
        v_u_111[p179] = false
        v_u_116[p179] = nil
        v_u_174(p179)
        v_u_177[p179] = os.clock()
        v_u_178[p179] = nil
    end
end)
v26.Both(v_u_25.WormAppeared, "Appeared", function(p180)
    -- upvalues: (copy) v_u_142, (copy) v_u_111, (copy) v_u_116, (copy) v_u_174, (copy) v_u_177
    if p180 >= 1 then
        v_u_142(p180)
        v_u_111[p180] = false
        v_u_116[p180] = nil
        v_u_174(p180)
        v_u_177[p180] = nil
    end
end)
local function v_u_200() -- name: applyEmergence
    -- upvalues: (copy) v_u_36, (copy) v_u_34, (copy) v_u_177, (copy) v_u_111, (copy) v_u_178, (copy) v_u_102, (copy) v_u_41, (ref) v_u_44, (copy) v_u_28, (copy) v_u_107
    local v181 = os.clock()
    local v182 = v_u_36 * (v_u_34 - 1)
    local v183 = 0
    for v184, v185 in v_u_177 do
        local v186 = (v181 - v185) / 1.1
        if v186 >= 1 or v_u_111[v184] then
            v_u_177[v184] = nil
            v_u_178[v184] = nil
        else
            if v_u_102[v184] == 0 or v_u_41[v184] then
                continue
            end
            local v187 = (v184 - 1) * v_u_34 + 1
            if not v_u_178[v184] then
                v_u_178[v184] = true
                local v188 = v_u_44.dx[v187]
                local v189 = v_u_44.dy[v187]
                local v190 = v_u_44.dz[v187]
                local v191 = Vector3.new(v188, v189, v190)
                if v183 < 3 and (v191 - workspace.CurrentCamera.CFrame.Position).Magnitude < 160 then
                    v183 = v183 + 1
                    v_u_28.Play("GroundHit", CFrame.lookAt(v191, v191 + Vector3.new(0, 1, 0)), {
                        ["Scale"] = 0.8
                    })
                end
            end
            local v192 = 1 - (1 - v186) ^ 2
            local v193 = -v_u_36 + (v182 + 2 * v_u_36) * v192
            local v194 = v_u_44.ry
            local v195 = v_u_44.dy
            for v196 = 0, v_u_34 - 1 do
                local v197 = v196 * v_u_36 - v193
                if v197 <= 0 then
                    continue
                end
                local v198 = v187 + v196
                v194[v198] = v194[v198] - v197 * 0.9
                local v199 = v187 + v196
                v195[v199] = v195[v199] - v197 * 0.9
            end
            v_u_107[v184] = nil
        end
    end
end
v21.WormAbsorbed.OnClientEvent:Connect(function(p201, p202, p203)
    -- upvalues: (copy) v_u_142, (copy) v_u_114, (copy) v_u_111, (copy) v_u_174, (copy) v_u_115, (copy) v_u_112, (copy) v_u_113
    if p201 < 1 then
        return
    else
        v_u_142(p201)
        v_u_114[p201] = nil
        if p203 == 0 then
            v_u_111[p201] = true
            v_u_174(p201)
            v_u_115[p201] = p202
        else
            v_u_112[p201] = p203
            v_u_113[p201] = p202
        end
    end
end)
v21.WormReleased.OnClientEvent:Connect(function(p204, p205, p206)
    -- upvalues: (copy) v_u_142, (copy) v_u_116, (copy) v_u_112, (copy) v_u_113, (copy) v_u_111, (copy) v_u_174, (copy) v_u_115, (copy) v_u_114
    if p204 < 1 then
        return
    else
        v_u_142(p204)
        if not v_u_116[p204] then
            v_u_112[p204] = nil
            v_u_113[p204] = nil
            v_u_111[p204] = true
            v_u_174(p204)
            v_u_115[p204] = p205
            v_u_114[p204] = p206
        end
    end
end)
local v_u_207 = {}
local function v_u_225() -- name: foldIntoBalls
    -- upvalues: (copy) v_u_207, (copy) v_u_14, (ref) v_u_44, (copy) v_u_115, (copy) v_u_116, (copy) v_u_22, (ref) v_u_91, (copy) v_u_34, (ref) v_u_120, (copy) v_u_107
    local v208 = v_u_207
    table.clear(v208)
    local v209 = v_u_14.BallCenters
    if v209 ~= nil then
        local v210 = v_u_14.SnakeAnchors or {}
        local v211 = v_u_44.rx
        local v212 = v_u_44.ry
        local v213 = v_u_44.rz
        local v214 = v_u_44.dx
        local v215 = v_u_44.dy
        local v216 = v_u_44.dz
        for v217, v218 in v_u_115 do
            if v_u_116[v217] then
                v_u_115[v217] = nil
            else
                local v219
                if v_u_22 <= v218 then
                    v219 = v210[v217]
                else
                    v219 = v209[v218]
                end
                if v219 and v217 <= v_u_91 then
                    local v220 = v219.X
                    local v221 = v219.Y
                    local v222 = v219.Z
                    local v223 = (v217 - 1) * v_u_34 + 1
                    v211[v223] = v220
                    v212[v223] = v221
                    v213[v223] = v222
                    v214[v223] = v220
                    v215[v223] = v221
                    v216[v223] = v222
                    v_u_120[v217] = 1
                    v_u_207[v217] = true
                    v_u_107[v217] = nil
                else
                    if v212[(v217 - 1) * v_u_34 + 1] <= -90000 then
                        continue
                    end
                    local v224 = (v217 - 1) * v_u_34 + 1
                    v212[v224] = -100000
                    v215[v224] = -100000
                end
            end
        end
    end
end
v_u_23.Init()
v_u_24.Init()
local v_u_226 = v_u_110
local v_u_227 = v_u_109
local v_u_228 = v_u_144
local v_u_229 = v_u_120
local v_u_230 = v_u_44
local function v_u_236(p231) -- name: applyBallEvents
    -- upvalues: (copy) v_u_112, (copy) v_u_116, (copy) v_u_113, (copy) v_u_111, (copy) v_u_174, (copy) v_u_115, (copy) v_u_114, (copy) v_u_102, (copy) v_u_14
    for v232, v233 in v_u_112 do
        if v233 > p231 then
            continue
        end
        v_u_112[v232] = nil
        if v_u_116[v232] then
            v_u_113[v232] = nil
        else
            v_u_111[v232] = true
            v_u_174(v232)
            v_u_115[v232] = v_u_113[v232]
            v_u_113[v232] = nil
        end
    end
    for v234, v235 in v_u_114 do
        if v235 > p231 or v_u_102[v234] == 0 then
            continue
        end
        v_u_114[v234] = nil
        v_u_115[v234] = nil
        v_u_111[v234] = false
        if not v_u_14.SnakeAnchors then
            continue
        end
        v_u_14.SnakeAnchors[v234] = nil
    end
end
for _, v237 in v8 do
    v237:Disconnect()
end
table.clear(v8)
v_u_6:WaitForChild("Remotes"):WaitForChild("SwarmReady"):FireServer()
v_u_14.View = v_u_230
v_u_14.Alphas = v_u_229
v_u_14.Parts = v_u_60.parts
v_u_14.Dead = v_u_111
v_u_14.Undrawn = v_u_41
v_u_14.Info = v31
v_u_14.Container = v_u_32
local function v_u_251(p238, p239, p240, p241, p242) -- name: copyPose
    -- upvalues: (copy) v_u_94, (copy) v_u_95, (copy) v_u_96, (copy) v_u_34
    local v243 = v_u_94[p238]
    local v244 = v_u_95[p238]
    local v245 = v_u_96[p238]
    local v246 = (p239 - 1) * v_u_34
    for v247 = v246 + 1, v246 + v_u_34 do
        local v248 = v243[v247]
        local v249 = v244[v247]
        local v250 = v245[v247]
        p240[v247] = v248
        p241[v247] = v249
        p242[v247] = v250
    end
end
local v_u_252 = v_u_11.Extrapolate or 0.12
local v_u_253 = v_u_11.MinDrawRadius
local v_u_254 = {}
local v_u_255 = {}
local v_u_256 = {}
local v_u_257 = -1
local function v_u_297(p258) -- name: selectDrawn
    -- upvalues: (ref) v_u_91, (copy) v_u_1, (copy) v_u_11, (copy) v_u_254, (copy) v_u_34, (ref) v_u_33, (copy) v_u_102, (copy) v_u_111, (copy) v_u_94, (copy) v_u_95, (copy) v_u_96, (copy) v_u_255, (copy) v_u_256, (copy) v_u_253, (copy) v_u_41, (ref) v_u_257, (copy) v_u_32, (ref) v_u_88, (ref) v_u_87, (copy) v_u_25
    if v_u_91 ~= (1 / 0) then
        local v259 = p258.CFrame.Position
        local v260 = v_u_1.LocalPlayer.Character
        if v260 then
            v260 = v260:FindFirstChild("HumanoidRootPart")
        end
        if v260 and (v260.Position - v259).Magnitude < 40 then
            v259 = v260.Position
        end
        local v261 = v259.X
        local v262 = v259.Y
        local v263 = v259.Z
        local v264 = v_u_11.RenderDistance + 10
        local v265 = v264 / 1
        local v266 = math.ceil(v265)
        for v267 = 1, v266 do
            v_u_254[v267] = 0
        end
        local v268 = (v_u_34 + 1) // 2
        local v269 = 0
        for v270 = 1, v_u_33 do
            local v271 = v_u_102[v270]
            if v271 == 0 or v_u_111[v270] then
                continue
            end
            local v272 = (v270 - 1) * v_u_34 + v268
            local v273 = v_u_94[v271][v272] - v261
            local v274 = v_u_95[v271][v272] - v262
            local v275 = v_u_96[v271][v272] - v263
            local v276 = v273 * v273 + v274 * v274 + v275 * v275
            local v277 = math.sqrt(v276)
            v269 = v269 + 1
            local v278 = v_u_256
            v_u_255[v269] = v270
            v278[v269] = v277
            if v277 >= v264 then
                continue
            end
            local v279 = v277 // 1 + 1
            local v280 = v_u_254
            v280[v279] = v280[v279] + 1
        end
        local v281 = 0
        for v282 = 1, v266 do
            v281 = v281 + v_u_254[v282]
            if v_u_91 >= v281 then
                continue
            end
            local v283 = (v282 - 1) * 1
            local v284 = v_u_253
            v264 = math.max(v283, v284)
        end
        local v285 = v264 * 0.12
        local v286 = math.min(4, v285)
        for v287 = 1, v269 do
            local v288 = v_u_255[v287]
            local v289 = v_u_256[v287]
            if v_u_41[v288] then
                if v289 > v264 then
                    continue
                end
                v_u_41[v288] = nil
            else
                if v264 + v286 >= v289 then
                    continue
                end
                v_u_41[v288] = true
            end
        end
        local v290 = v264 + v286
        local v291 = v_u_11.RenderDistance
        local v292 = math.min(v290, v291)
        if v292 ~= v_u_257 then
            v_u_257 = v292
            v_u_32:SetAttribute("DrawRadius", v292)
        end
        local v293 = v292 - v_u_88
        if math.abs(v293) >= 8 and os.clock() - v_u_87 >= 0.5 then
            local v294 = os.clock()
            v_u_88 = v292
            v_u_87 = v294
            local v295 = v_u_25.DrawLimit
            local v296 = math.ceil(v292)
            v295:Fire((math.clamp(v296, 0, 65535)))
        end
    end
end
if v_u_2:IsStudio() then
    local function _(p298)
        -- upvalues: (copy) v_u_1, (copy) v_u_34, (ref) v_u_33, (copy) v_u_102, (copy) v_u_111, (copy) v_u_94, (copy) v_u_95, (copy) v_u_96, (copy) v_u_174, (copy) v_u_116, (ref) v_u_119, (copy) v_u_11, (ref) v_u_89, (copy) v_u_32, (ref) v_u_88, (copy) v_u_60
        local v299 = v_u_1.LocalPlayer.Character.HumanoidRootPart
        local v300 = (v_u_34 + 1) // 2
        local v301 = {}
        for v302 = 1, v_u_33 do
            local v303 = v_u_102[v302]
            if v303 == 0 or v_u_111[v302] then
                continue
            end
            local v304 = (v302 - 1) * v_u_34 + v300
            local v305 = {
                ["w"] = v302
            }
            local v306 = v_u_94[v303][v304]
            local v307 = v_u_95[v303][v304]
            local v308 = v_u_96[v303][v304]
            v305.d = (Vector3.new(v306, v307, v308) - v299.Position).Magnitude
            table.insert(v301, v305)
        end
        table.sort(v301, function(p309, p310)
            return p309.d < p310.d
        end)
        if typeof(p298) ~= "number" then
            local v311 = {
                ["alive"] = nil,
                ["drawn"] = 0,
                ["past150"] = 0,
                ["nearestHidden"] = (1 / 0),
                ["farthestDrawn"] = 0,
                ["nearHidden"] = nil,
                ["ghosts"] = nil,
                ["quality"] = nil,
                ["radius"] = nil,
                ["sent"] = nil,
                ["alive"] = #v301,
                ["nearHidden"] = {},
                ["ghosts"] = v_u_119,
                ["quality"] = v_u_11.Quality[v_u_89].Name,
                ["radius"] = v_u_32:GetAttribute("DrawRadius"),
                ["sent"] = v_u_88
            }
            for _, v312 in v301 do
                if v_u_60.hidden[v312.w] then
                    local v313 = v311.nearestHidden
                    local v314 = v312.d
                    v311.nearestHidden = math.min(v313, v314)
                    if v312.d >= 30 then
                        continue
                    end
                    local v315 = v311.nearHidden
                    local v316 = v312.w
                    table.insert(v315, v316)
                else
                    v311.drawn = v311.drawn + 1
                    local v317 = v311.farthestDrawn
                    local v318 = v312.d
                    v311.farthestDrawn = math.max(v317, v318)
                    if v312.w <= 150 then
                        continue
                    end
                    v311.past150 = v311.past150 + 1
                end
            end
            return v311
        end
        local v319 = #v301
        local v320 = {}
        for v321 = 1, math.min(p298, v319) do
            local v322 = v301[v321].w
            v_u_174(v322)
            local v323 = v_u_116
            v_u_111[v322] = true
            v323[v322] = true
            table.insert(v320, v322)
        end
        return v320
    end
end
local function v_u_355(p324) -- name: buildView
    -- upvalues: (ref) v_u_230, (copy) v_u_60, (copy) v_u_102, (copy) v_u_111, (copy) v_u_41, (copy) v_u_115, (ref) v_u_65, (copy) v_u_97, (copy) v_u_107, (copy) v_u_108, (copy) v_u_251, (copy) v_u_252, (ref) v_u_229
    local v325 = v_u_230.rx
    local v326 = v_u_230.ry
    local v327 = v_u_230.rz
    local v328 = v_u_230.dx
    local v329 = v_u_230.dy
    local v330 = v_u_230.dz
    local v331 = v_u_230.live
    local v332 = v_u_230.list
    local v333 = v_u_60.hidden
    local v334 = 0
    local v335 = 0
    for v336 = 1, v_u_230.W do
        local v337 = v_u_102[v336]
        if v337 == 0 or (v_u_111[v336] or v_u_41[v336]) then
            if v333[v336] and not (v_u_115[v336] or v_u_65) then
                continue
            end
            if v_u_65 and v337 == 0 then
                v335 = v335 + 1
                v331[v335] = v336
            end
            v334 = v334 + 1
            v332[v334] = v336
        else
            v335 = v335 + 1
            v331[v335] = v336
            v334 = v334 + 1
            v332[v334] = v336
            local v338, v339
            if p324 < v_u_97[v337][v336] then
                v338 = v337
                v339 = v338
                local v340 = v338
                v338 = v339
                v340 = v339
                for _ = 1, 3 do
                    local v341 = (v337 - 2) % 4 + 1
                    if v_u_97[v341][v336] == (-1 / 0) then
                        break
                    end
                    if v_u_97[v341][v336] <= p324 then
                        v338 = v341
                        v339 = v337
                        break
                    end
                    v338 = v341
                    v339 = v337
                    v337 = v338
                    local v342 = v338
                    v338 = v337
                    v342 = v337
                end
            else
                v338 = v337
                v339 = v338
                local v343 = v338
                v338 = v339
                v343 = v339
            end
            local v344 = v_u_97[v338][v336]
            local v345 = v_u_97[v339][v336]
            if v_u_107[v336] ~= v344 or v_u_108[v336] ~= v345 then
                v_u_251(v338, v336, v325, v326, v327)
                v_u_251(v339, v336, v328, v329, v330)
                local v346 = v_u_108
                v_u_107[v336] = v344
                v346[v336] = v345
            end
            if v344 < v345 then
                local v347 = v_u_252
                local v348 = 0.5 * (v345 - v344)
                local v349 = math.max(v347, v348)
                local v350 = math.min(v349, 0.4)
                local v351 = v_u_229
                local v352 = (p324 - v344) / (v345 - v344)
                local v353 = 1 + v350 / (v345 - v344)
                v351[v336] = math.clamp(v352, 0, v353)
            else
                v_u_229[v336] = 1
            end
        end
    end
    local v354 = v_u_230
    v_u_230.liveN = v335
    v354.listN = v334
end
local function v_u_388() -- name: pushOutOfLocalCharacter
    -- upvalues: (copy) v_u_1, (copy) v_u_11, (copy) v_u_37, (copy) v_u_36, (copy) v_u_34, (ref) v_u_230, (copy) v_u_107
    local v356 = v_u_1.LocalPlayer.Character
    local v357
    if v356 then
        v357 = v356:FindFirstChild("HumanoidRootPart")
    else
        v357 = v356
    end
    local v358
    if v356 then
        v358 = v356:FindFirstChildOfClass("Humanoid")
    else
        v358 = v356
    end
    if v357 and (v358 and not v356:GetAttribute("Ghost")) then
        local v359 = v357.Position
        local v360 = v_u_11.CharacterRadius
        local v361 = v359.Y - v357.Size.Y / 2 - v358.HipHeight
        local v362 = v359.X
        local v363 = v359.Z
        local v364 = v361 + v360
        local v365 = v359.Y + 2.5 - v360
        local v366 = v360 + v_u_37
        local v367 = v366 * v366
        local v368 = (v_u_36 * v_u_34 + v366) ^ 2
        local v369 = v_u_230.live
        for v370 = 1, 2 do
            local v371 = v_u_230.rx
            local v372 = v_u_230.ry
            local v373 = v_u_230.rz
            if v370 == 2 then
                v371 = v_u_230.dx
                v372 = v_u_230.dy
                v373 = v_u_230.dz
            end
            for v374 = 1, v_u_230.liveN do
                local v375 = v369[v374]
                local v376 = (v375 - 1) * v_u_34 + 1
                local v377 = v371[v376] - v362
                local v378 = v373[v376] - v363
                if v377 * v377 + v378 * v378 >= v368 then
                    continue
                end
                for v379 = v376, v376 + v_u_34 - 1 do
                    local v380 = v372[v379]
                    local v381 = math.clamp(v380, v364, v365)
                    local v382 = v371[v379] - v362
                    local v383 = v380 - v381
                    local v384 = v373[v379] - v363
                    local v385 = v382 * v382 + v383 * v383 + v384 * v384
                    if v385 >= v367 or v385 <= 1e-9 then
                        continue
                    end
                    local v386 = math.sqrt(v385)
                    local v387 = (v366 - v386) / v386
                    v371[v379] = v371[v379] + v382 * v387
                    v372[v379] = v372[v379] + v383 * v387
                    v373[v379] = v373[v379] + v384 * v387
                    v_u_107[v375] = nil
                end
            end
        end
    end
end
local v_u_389 = { "waiting for the first second of stats..." }
local v_u_390 = {}
local v_u_391 = {}
local v392, v_u_393 = pcall(function()
    -- upvalues: (copy) v_u_5
    return require(v_u_5:WaitForChild("Services"):WaitForChild("AdminService"):WaitForChild("DebugMenu"))
end)
if not v392 then
    warn("[Debug] the debug window is unavailable: " .. tostring(v_u_393))
end
if v_u_11.ShowStats and v392 then
    local v_u_394 = false
    local v_u_395 = nil
    local v_u_396 = false
    local function v_u_401(p397, p398) -- name: panelFailed
        -- upvalues: (copy) v_u_5, (copy) v_u_393
        warn(("[Debug] the debug window failed (%s) and was closed; the game carries on. `debug` opens it again. Error: %s"):format(p397, (tostring(p398))))
        local function v399()
            -- upvalues: (ref) v_u_5
            require(v_u_5:WaitForChild("Services"):WaitForChild("UIService"):WaitForChild("HideUi")).ShowAllParts()
        end
        pcall(v399)
        local v400 = v_u_393.SetOpen
        pcall(v400, false)
    end
    local function v_u_457() -- name: startIris
        -- upvalues: (copy) v_u_27, (copy) v_u_393, (ref) v_u_395, (copy) v_u_5, (copy) v_u_3, (copy) v_u_1, (ref) v_u_389, (ref) v_u_390, (ref) v_u_391, (ref) v_u_396, (copy) v_u_401
        v_u_27.Init()
        local v_u_402 = v_u_27.State(Vector2.new(300, 360))
        local v_u_403 = v_u_27.State(Vector2.new(12, 60))
        local v_u_404 = v_u_27.State(v_u_393.IsOpen())
        v_u_395 = v_u_404
        local v_u_405 = require(v_u_5:WaitForChild("Services"):WaitForChild("AdminService"):WaitForChild("HitboxView"))
        local v_u_406 = {}
        for _, v407 in v_u_405.Order do
            v_u_406[v407] = v_u_27.State(false)
        end
        local v_u_408 = require(v_u_5:WaitForChild("Services"):WaitForChild("UIService"):WaitForChild("HideUi"))
        local v_u_409 = v_u_27.State(v_u_408.IsHidden("debug"))
        v_u_3.InputBegan:Connect(function(p410)
            -- upvalues: (copy) v_u_408, (copy) v_u_409
            if p410.KeyCode == Enum.KeyCode.F3 then
                local function v412()
                    -- upvalues: (ref) v_u_408, (ref) v_u_409
                    local v411 = not v_u_408.IsHidden("debug")
                    v_u_408.Set("debug", v411)
                    v_u_409:set(v411)
                end
                local v413, v414 = pcall(v412)
                if not v413 then
                    warn("[Debug] F3 (hide all UI) failed: " .. tostring(v414))
                end
            end
        end)
        local v_u_415 = {}
        local v_u_416 = {}
        local v_u_417 = 0
        for _, v418 in v_u_408.Parts do
            v_u_415[v418.Id] = v_u_27.State(v_u_408.IsPartHidden(v418.Id))
            v_u_416[v418.Group] = v_u_416[v418.Group] or {}
            local v419 = v_u_416[v418.Group]
            table.insert(v419, v418)
        end
        local v_u_420 = {
            ["perf"] = v_u_27.State(true),
            ["balls"] = v_u_27.State(false),
            ["spikes"] = v_u_27.State(false),
            ["ui"] = v_u_27.State(false),
            ["spawning"] = v_u_27.State(false),
            ["hitboxes"] = v_u_27.State(false)
        }
        local v_u_421 = require(v_u_5:WaitForChild("Services"):WaitForChild("AdminService"):WaitForChild("SpawnGate"))
        local v_u_422 = {}
        local v_u_423 = {}
        for _, v424 in v_u_421.Kinds do
            v_u_422[v424.Id] = v_u_27.State(v_u_421.Allowed(v424.Id))
        end
        local v_u_425 = {}
        for _, v426 in v_u_408.PartGroups do
            v_u_425[v426] = v_u_27.State(false)
        end
        local v_u_427 = game:GetService("RunService"):IsStudio()
        local function v_u_452() -- name: buildWindow
            -- upvalues: (ref) v_u_27, (copy) v_u_402, (copy) v_u_403, (copy) v_u_404, (ref) v_u_393, (copy) v_u_420, (copy) v_u_427, (ref) v_u_1, (ref) v_u_389, (ref) v_u_390, (ref) v_u_391, (copy) v_u_409, (copy) v_u_408, (copy) v_u_416, (copy) v_u_415, (copy) v_u_425, (copy) v_u_421, (copy) v_u_422, (copy) v_u_423, (copy) v_u_405, (copy) v_u_406, (ref) v_u_417
            local v428 = {
                ["size"] = v_u_402,
                ["position"] = v_u_403,
                ["isOpened"] = v_u_404
            }
            if v_u_27.Window({ "Debug" }, v428).closed() then
                v_u_393.SetOpen(false)
            end
            v_u_27.Tree({ "Performance" }, {
                ["isUncollapsed"] = v_u_420.perf
            })
            if v_u_427 and v_u_1.LocalPlayer:GetAttribute("DebugPanelFailTest") then
                error("DebugPanelFailTest")
            end
            for _, v429 in v_u_389 do
                v_u_27.Text({ v429 })
            end
            v_u_27.End()
            v_u_27.Tree({ string.format("Worm balls (%d)", #v_u_390) }, {
                ["isUncollapsed"] = v_u_420.balls
            })
            if #v_u_390 == 0 then
                v_u_27.Text({ "no balls right now" })
            end
            for _, v430 in v_u_390 do
                v_u_27.Text({ v430 })
            end
            v_u_27.End()
            v_u_27.Tree({ string.format("Spikes > 50 ms (%d)", #v_u_391) }, {
                ["isUncollapsed"] = v_u_420.spikes
            })
            if #v_u_391 == 0 then
                v_u_27.Text({ "none kept" })
            end
            for _, v431 in v_u_391 do
                v_u_27.Text({ v431 })
            end
            v_u_27.End()
            v_u_27.Tree({ "UI" }, {
                ["isUncollapsed"] = v_u_420.ui
            })
            local v432 = {
                ["isChecked"] = v_u_409
            }
            local v433 = v_u_27.Checkbox({ "Hide all UI except the viewmodel - F3" }, v432)
            if v433.checked() then
                v_u_408.Set("debug", true)
            end
            if v433.unchecked() then
                v_u_408.Set("debug", false)
            end
            for _, v434 in v_u_408.PartGroups do
                local v435 = v_u_416[v434]
                if not v435 then
                    continue
                end
                local v436 = 0
                for _, v437 in v435 do
                    if not v_u_415[v437.Id]:get() then
                        continue
                    end
                    v436 = v436 + 1
                end
                local v438
                if v436 > 0 then
                    v438 = string.format("%s (%d hidden)", v434, v436)
                else
                    v438 = v434
                end
                v_u_27.Tree({ v438 }, {
                    ["isUncollapsed"] = v_u_425[v434]
                })
                for _, v439 in v435 do
                    local v440 = v_u_27.Checkbox({ "Hide " .. v439.Label }, {
                        ["isChecked"] = v_u_415[v439.Id]
                    })
                    if v440.checked() then
                        v_u_408.SetPart(v439.Id, true)
                    end
                    if not v440.unchecked() then
                        continue
                    end
                    v_u_408.SetPart(v439.Id, false)
                end
                v_u_27.End()
            end
            if v_u_27.Button({ "Show every part again" }).clicked() then
                v_u_408.ShowAllParts()
                for _, v441 in v_u_415 do
                    v441:set(false)
                end
            end
            v_u_27.End()
            local v442 = os.clock()
            local v443 = 0
            for _, v444 in v_u_421.Kinds do
                local v445 = v_u_421.Allowed(v444.Id)
                if not v445 then
                    v443 = v443 + 1
                end
                if v_u_422[v444.Id]:get() == v445 or (v_u_423[v444.Id] or 0) > v442 then
                    continue
                end
                v_u_422[v444.Id]:set(v445)
            end
            v_u_27.Tree({ v443 <= 0 and "Spawning" or string.format("Spawning (%d off)", v443) }, {
                ["isUncollapsed"] = v_u_420.spawning
            })
            v_u_27.Text({ "Ticked = spawns on its own. Whole server." })
            v_u_27.Text({ "Ones already out stay; sw commands still spawn." })
            for _, v446 in v_u_421.Kinds do
                local v447 = v_u_27.Checkbox({ v446.Label }, {
                    ["isChecked"] = v_u_422[v446.Id]
                })
                if v447.checked() and not v_u_421.Allowed(v446.Id) then
                    v_u_421.Set(v446.Id, true)
                    v_u_423[v446.Id] = v442 + 2
                end
                if not (v447.unchecked() and v_u_421.Allowed(v446.Id)) then
                    continue
                end
                v_u_421.Set(v446.Id, false)
                v_u_423[v446.Id] = v442 + 2
            end
            if v_u_27.Button({ "Turn every kind back on" }).clicked() then
                v_u_421.AllOn()
                for v448, v449 in v_u_422 do
                    v449:set(true)
                    v_u_423[v448] = v442 + 2
                end
            end
            v_u_27.End()
            v_u_27.Tree({ "Collision hitboxes" }, {
                ["isUncollapsed"] = v_u_420.hitboxes
            })
            for _, v450 in v_u_405.Order do
                local v451 = v_u_27.Checkbox({ v_u_405.Kinds[v450].label }, {
                    ["isChecked"] = v_u_406[v450]
                })
                if v451.checked() then
                    v_u_405.Set(v450, true)
                end
                if v451.unchecked() then
                    v_u_405.Set(v450, false)
                end
                if not v_u_405.Get(v450) then
                    continue
                end
                v_u_27.Text({ string.format("    %d parts shown", v_u_405.Count(v450)) })
            end
            v_u_27.End()
            if v_u_417 <= os.clock() then
                v_u_417 = os.clock() + 1
                v_u_405.Poll()
            end
            v_u_27.End()
        end
        v_u_27:Connect(function()
            -- upvalues: (ref) v_u_396, (copy) v_u_404, (ref) v_u_27, (copy) v_u_452, (ref) v_u_401
            if not v_u_396 and v_u_404:get() then
                local v453 = v_u_27.Internal._stackIndex
                local v454 = v_u_452
                local v455, v456 = pcall(v454)
                if not v455 then
                    while v453 < v_u_27.Internal._stackIndex do
                        v_u_27.End()
                    end
                    v_u_396 = true
                    task.defer(v_u_401, "frame", v456)
                end
            end
        end)
    end
    local function v463(p_u_458) -- name: onDebugChanged
        -- upvalues: (copy) v_u_16, (ref) v_u_396, (ref) v_u_395, (ref) v_u_394, (copy) v_u_457, (copy) v_u_401
        local function v459()
            -- upvalues: (ref) v_u_16, (copy) p_u_458
            v_u_16.SetPrinting(p_u_458)
            v_u_16.SetActive("debug", p_u_458)
        end
        pcall(v459)
        if p_u_458 then
            v_u_396 = false
        end
        if v_u_395 then
            v_u_395:set(p_u_458)
        elseif p_u_458 and not v_u_394 then
            v_u_394 = true
            local v460 = v_u_457
            local v461, v462 = pcall(v460)
            if not v461 then
                v_u_401("start", v462)
            end
        end
    end
    v_u_393.Changed:Connect(v463)
    if v_u_393.IsOpen() then
        task.spawn(v463, true)
    end
end
local v_u_464 = 0
local v_u_465 = 0
local v_u_466 = 0
local v_u_467 = 0
local v_u_468 = 0
local v_u_469 = false
local v_u_470 = 0
local v_u_471 = 0
local v_u_472 = {}
local v_u_473 = {}
local v_u_474 = true
v_u_3.WindowFocused:Connect(function()
    -- upvalues: (ref) v_u_474
    v_u_474 = true
end)
v_u_3.WindowFocusReleased:Connect(function()
    -- upvalues: (ref) v_u_474
    v_u_474 = false
end)
local v_u_475 = 0
workspace:GetAttributeChangedSignal("MapLoading"):Connect(function()
    -- upvalues: (ref) v_u_475
    v_u_475 = os.clock() + 5
end)
workspace:GetAttributeChangedSignal("MapLoaded"):Connect(function()
    -- upvalues: (ref) v_u_475
    v_u_475 = os.clock() + 5
end)
local v_u_476 = 0
local v_u_477 = 0
local function v_u_479() -- name: applyDetail
    -- upvalues: (copy) v_u_20, (ref) v_u_467, (ref) v_u_468, (copy) v_u_58, (copy) v_u_89, (ref) v_u_471, (copy) v_u_11, (copy) v_u_32
    local v478 = v_u_20.DetailLevel()
    v_u_467 = 0
    v_u_468 = 0
    if v478 then
        v_u_58(v478)
    else
        v_u_58(v_u_89)
        v_u_471 = os.clock() + (v_u_11.AdaptiveUpCooldown or 60)
    end
    v_u_32:SetAttribute("QualityPinned", v478 ~= nil)
end
v_u_20.Changed:Connect(function(p480)
    -- upvalues: (copy) v_u_479
    if p480 == "Detail" then
        v_u_479()
    end
end)
if v_u_20.DetailLevel() then
    v_u_479()
end
local v_u_481 = {}
local function v_u_487(p482, p483, ...) -- name: guard
    -- upvalues: (copy) v_u_481
    local v484, v485 = pcall(p483, ...)
    if not v484 then
        local v486 = os.clock()
        if v486 - (v_u_481[p482] or (-1 / 0)) > 10 then
            v_u_481[p482] = v486
            warn("[WormSwarmClient] " .. p482 .. " failed: " .. tostring(v485))
        end
    end
end
local function v_u_495(p488) -- name: drawCore
    -- upvalues: (copy) v_u_236, (ref) v_u_90, (ref) v_u_92, (copy) v_u_355, (copy) v_u_200, (copy) v_u_11, (copy) v_u_388
    v_u_236(p488)
    if v_u_90 then
        local v489 = os.clock()
        local v490 = v_u_90
        v490[2] = v490[2] + (v489 - v_u_92)
        v_u_92 = v489
    end
    v_u_355(p488)
    if v_u_90 then
        local v491 = os.clock()
        local v492 = v_u_90
        v492[3] = v492[3] + (v491 - v_u_92)
        v_u_92 = v491
    end
    v_u_200()
    if v_u_11.LocalPushOut then
        v_u_388()
    end
    if v_u_90 then
        local v493 = os.clock()
        local v494 = v_u_90
        v494[4] = v494[4] + (v493 - v_u_92)
        v_u_92 = v493
    end
end
v_u_2.PreRender:Connect(function(p496)
    -- upvalues: (copy) v_u_11, (copy) v_u_14, (ref) v_u_228, (copy) v_u_252, (ref) v_u_92, (ref) v_u_63, (ref) v_u_464, (copy) v_u_487, (copy) v_u_297, (ref) v_u_90, (copy) v_u_495, (copy) v_u_23, (copy) v_u_24, (copy) v_u_225, (copy) v_u_60, (ref) v_u_230, (ref) v_u_229, (copy) v_u_207, (copy) v_u_86, (copy) v_u_15, (copy) v_u_17, (ref) v_u_476, (ref) v_u_477, (ref) v_u_465, (ref) v_u_466, (ref) v_u_469, (ref) v_u_470, (copy) v_u_2, (copy) v_u_32, (copy) v_u_1, (copy) v_u_20, (ref) v_u_89, (copy) v_u_58, (ref) v_u_467, (ref) v_u_468, (ref) v_u_474, (ref) v_u_475, (copy) v_u_472, (copy) v_u_473, (ref) v_u_471, (copy) v_u_89, (ref) v_u_227, (ref) v_u_226, (ref) v_u_33, (copy) v_u_111, (copy) v_u_114, (ref) v_u_389, (copy) v_u_38, (copy) v_u_6, (ref) v_u_390, (ref) v_u_391, (copy) v_u_16
    local v497 = os.clock()
    local v498 = workspace:GetServerTimeNow() - v_u_11.InterpDelay
    local v499 = v_u_14
    local v500 = v_u_228 + v_u_252
    v499.DrawnTime = math.min(v498, v500)
    local v501 = workspace.CurrentCamera
    v_u_92 = v497
    v_u_63 = v_u_63 + 1
    if v_u_464 % 6 == 0 then
        v_u_487("select", v_u_297, v501)
    end
    if v_u_90 then
        local v502 = os.clock()
        local v503 = v_u_90
        v503[1] = v503[1] + (v502 - v_u_92)
        v_u_92 = v502
    end
    v_u_487("view", v_u_495, v498)
    v_u_487("balls", v_u_23.Update, v498, v501)
    if v_u_90 then
        local v504 = os.clock()
        local v505 = v_u_90
        v505[5] = v505[5] + (v504 - v_u_92)
        v_u_92 = v504
    end
    v_u_487("snakes", v_u_24.Update, v498, v501)
    if v_u_90 then
        local v506 = os.clock()
        local v507 = v_u_90
        v507[6] = v507[6] + (v506 - v_u_92)
        v_u_92 = v506
    end
    v_u_487("fold", v_u_225)
    if v_u_90 then
        local v508 = os.clock()
        local v509 = v_u_90
        v509[7] = v509[7] + (v508 - v_u_92)
        v_u_92 = v508
    end
    v_u_464 = v_u_464 + 1
    v_u_487("render", v_u_60.Update, v_u_60, v_u_230, v501, v_u_464, v_u_229, v_u_207)
    if v_u_90 then
        local v510 = os.clock()
        local v511 = v_u_90
        v511[8] = v511[8] + (v510 - v_u_92)
        v_u_92 = v510
    end
    v_u_487("ice", v_u_86.Update, v501)
    if v_u_90 then
        local v512 = os.clock()
        local v513 = v_u_90
        v513[9] = v513[9] + (v512 - v_u_92)
        v_u_92 = v512
    end
    v_u_15.Stop("Swarm draw (PreRender)", v497)
    local v514 = (os.clock() - v497) * 1000
    local v515 = v_u_17.Frame
    if v515 then
        local v516 = v_u_60.bands
        v515(v514, v516[1], v516[2], v516[3], v516[4])
    end
    v_u_476 = v_u_476 + v514
    local v517 = v_u_477
    v_u_477 = math.max(v517, v514)
    v_u_465 = v_u_465 + p496
    v_u_466 = v_u_466 + 1
    if p496 > 0.5 then
        v_u_469 = true
    end
    if v_u_465 >= 1 then
        v_u_470 = not v_u_469 and 0 or v_u_470 + 1
        local v_u_518 = v_u_466 / v_u_465
        local v519
        if v_u_2:IsStudio() then
            v519 = v_u_32:GetAttribute("ForceQuality")
        else
            v519 = nil
        end
        local v520 = v_u_1.LocalPlayer:GetAttribute("Deployed") == true
        local v521 = v_u_20.DetailLevel()
        if typeof(v519) == "number" then
            if v519 ~= v_u_89 then
                v_u_58(v519)
            end
        elseif v521 then
            if v521 ~= v_u_89 then
                v_u_58(v521)
            end
            v_u_467 = 0
            v_u_468 = 0
        elseif v_u_474 and (os.clock() >= v_u_475 and (not v_u_469 or v_u_470 > 2)) then
            if v_u_518 < v_u_11.AdaptiveMinFps then
                v_u_467 = v_u_467 + v_u_465
                v_u_468 = 0
                if v_u_467 >= v_u_11.AdaptiveWindow and v_u_89 < #v_u_11.Quality then
                    local v522 = os.clock()
                    local v523 = v_u_89
                    local v524 = (v_u_472[v523] or 0) + 1
                    v_u_472[v523] = v524
                    local v525 = v_u_11.AdaptiveUpCooldown or 60
                    local v526 = v_u_473
                    local v527 = v525 * 2 ^ (v524 - 1)
                    local v528 = v_u_11.AdaptiveUpCooldownMax or 300
                    v526[v523] = v522 + math.min(v527, v528)
                    v_u_471 = v522 + v525
                    v_u_58(v_u_89 + 1)
                    v_u_467 = 0
                end
            else
                v_u_467 = 0
                local v529 = os.clock()
                if v520 and ((v_u_11.AdaptiveUpFps or 57) <= v_u_518 and (v_u_89 < v_u_89 and (v_u_471 <= v529 and (v_u_473[v_u_89 - 1] or 0) <= v529))) then
                    v_u_468 = v_u_468 + v_u_465
                    if v_u_468 >= (v_u_11.AdaptiveUpWindow or 10) then
                        v_u_58(v_u_89 - 1)
                        v_u_468 = 0
                        v_u_471 = v529 + (v_u_11.AdaptiveUpCooldown or 60)
                    end
                else
                    v_u_468 = 0
                end
            end
        else
            v_u_467 = 0
            v_u_468 = 0
        end
        local v_u_530 = v_u_227 / v_u_465 / 1024
        v_u_32:SetAttribute("FPS", (math.round(v_u_518)))
        v_u_32:SetAttribute("DrawMs", v_u_476 / v_u_466)
        v_u_32:SetAttribute("WorstDrawMs", v_u_477)
        v_u_32:SetAttribute("NetKBps", v_u_530)
        v_u_32:SetAttribute("PacketsPerSec", v_u_226 / v_u_465)
        local v_u_531 = 0
        for v532 = 1, v_u_33 do
            if v_u_111[v532] then
                continue
            end
            v_u_531 = v_u_531 + 1
        end
        local v533 = 0
        for _ in v_u_114 do
            v533 = v533 + 1
        end
        v_u_32:SetAttribute("VisibleWorms", v_u_531)
        v_u_32:SetAttribute("PendingShow", v533)
        v_u_32:SetAttribute("DrawnWorms", v_u_60.lastUpdated or 0)
        v_u_32:SetAttribute("CulledWorms", v_u_60.lastCulled or 0)
        local v534 = v_u_60.parking:Stats()
        v_u_32:SetAttribute("ParkedGroups", v534.parked)
        v_u_32:SetAttribute("GroupUnparks", v534.unparks)
        v_u_32:SetAttribute("GroupParks", v534.parks)
        local function v543()
            -- upvalues: (ref) v_u_389, (copy) v_u_518, (ref) v_u_11, (ref) v_u_89, (ref) v_u_38, (ref) v_u_531, (ref) v_u_230, (ref) v_u_60, (ref) v_u_476, (ref) v_u_466, (ref) v_u_477, (copy) v_u_530, (ref) v_u_226, (ref) v_u_465, (ref) v_u_6, (ref) v_u_390, (ref) v_u_23, (ref) v_u_391, (ref) v_u_16
            local v535 = {}
            local v536 = v_u_518
            local v537 = string.format("FPS %d   quality %s%s", math.round(v536), v_u_11.Quality[v_u_89].Name, v_u_38 and " (mobile)" or "")
            local v538 = string.format("worms %d alive / %d   drawn %d", v_u_531, v_u_230.W, v_u_60.lastUpdated or 0)
            local v539 = string.format("draw %.1f ms (worst %.1f)", v_u_476 / v_u_466, v_u_477)
            local v540 = string.format
            local v541 = v_u_530
            local v542 = v_u_226 / v_u_465
            __set_list(v535, 1, {v537, v538, v539, v540("net %.1f KB/s   %d packets/s", v541, (math.round(v542))), string.format("server sim %.1f ms (worst %.1f)", v_u_6:GetAttribute("ServerSimMs") or 0, v_u_6:GetAttribute("ServerWorstMs") or 0)})
            v_u_389 = v535
            v_u_390 = v_u_23.Describe()
            v_u_391 = v_u_16.Lines()
        end
        local v544, v545 = pcall(v543)
        if not v544 then
            v_u_389 = { "stats failed: " .. tostring(v545) }
            v_u_390 = {}
            v_u_391 = {}
        end
        v_u_465 = 0
        v_u_466 = 0
        v_u_476 = 0
        v_u_477 = 0
        v_u_227 = 0
        v_u_226 = 0
        v_u_469 = false
    end
end)
