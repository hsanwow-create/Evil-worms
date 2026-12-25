local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v3 = game:GetService("RunService")
local v_u_4 = v_u_2:WaitForChild("Services")
local v5 = script.Parent
local v_u_6 = require(v5:WaitForChild("NecroConfig"))
local v_u_7 = require(v5:WaitForChild("NecroPackets"))
require(v5:WaitForChild("NecroVfx"))
local v_u_8 = require(v_u_4:WaitForChild("CombatService"):WaitForChild("VFX"))
local v_u_9 = require(v_u_4:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_10 = v_u_2:WaitForChild("WormSwarm")
local v_u_11 = require(v_u_10:WaitForChild("Renderer"))
local v_u_12 = require(v_u_10:WaitForChild("SpineMesh"))
local v_u_13 = require(v_u_10:WaitForChild("RenderGroup"))
local v_u_14 = require(v_u_4:WaitForChild("CombatService"):WaitForChild("Shared"):WaitForChild("CombatConfig"))
local v_u_15 = v_u_7.Kinds
local v_u_16 = v_u_7.States
local v_u_17 = v_u_7.STATE_BYTES
local v_u_18 = v_u_1.LocalPlayer
local v_u_19 = {}
local v_u_20 = {}
local v_u_21 = nil
local v_u_22 = nil
local v_u_23 = nil
local v_u_24 = nil
local v_u_25 = nil
local v_u_26 = {}
local v_u_27 = {}
local v_u_28 = {}
local v_u_29 = {}
local v_u_30 = nil
local v_u_31 = 7
local v_u_32 = 1
local v_u_33 = v_u_6.ServerCap
local v_u_34 = v_u_6.ServerCap
local function v_u_37() -- name: container
    -- upvalues: (ref) v_u_21, (copy) v_u_6
    if v_u_21 and v_u_21.Parent then
        return v_u_21
    end
    local v35 = Instance.new("Model")
    v35.Name = "NecroSummons"
    local v36 = Instance.new("Highlight")
    v36.Name = "SoulTint"
    v36.FillColor = v_u_6.SoulColor
    v36.FillTransparency = 0.62
    v36.OutlineColor = v_u_6.SoulColor
    v36.OutlineTransparency = 0.15
    v36.DepthMode = Enum.HighlightDepthMode.Occluded
    v36.Parent = v35
    v35.Parent = workspace
    v_u_21 = v35
    return v35
end
local v_u_38 = {
    ["RenderDistance"] = 400,
    ["LodDistance"] = 1000000000,
    ["LodSkip"] = 1,
    ["OffscreenSkip"] = 3,
    ["NearSkip"] = 1,
    ["CastShadow"] = true
}
local function v_u_59() -- name: ensureWorms
    -- upvalues: (ref) v_u_22, (copy) v_u_10, (ref) v_u_30, (copy) v_u_11, (ref) v_u_31, (ref) v_u_32, (copy) v_u_37, (copy) v_u_33, (copy) v_u_38, (ref) v_u_23, (copy) v_u_34, (copy) v_u_14, (ref) v_u_24, (ref) v_u_25, (copy) v_u_26, (copy) v_u_27
    if v_u_22 then
        return
    else
        local v39 = v_u_10:WaitForChild("WormTemplate")
        if not v39:IsA("MeshPart") then
            v39 = v39:FindFirstChildWhichIsA("MeshPart", true)
        end
        if v39 ~= nil then
            v_u_30 = v_u_11.ReadTemplate(v39)
            local v40 = v_u_30.beads
            local v41 = v_u_30.restLength
            v_u_31 = v40
            v_u_32 = v41
            local v42 = v_u_37()
            v_u_22 = v_u_11.new(v39, v_u_30, v_u_33, v42, v_u_38, nil)
            v_u_23 = v_u_11.new(v39, v_u_30, v_u_34, v42, v_u_38, {
                ["Every"] = 1,
                ["Girth"] = nil,
                ["Girth"] = v_u_14.ThickWorm.Girth
            })
            local v43 = v_u_33
            local v44 = v43 * v_u_31
            local v45 = {
                ["W"] = v43,
                ["dx"] = table.create(v44, 0),
                ["dy"] = table.create(v44, -100000),
                ["dz"] = table.create(v44, 0)
            }
            local v46 = v45.dx
            local v47 = v45.dy
            local v48 = v45.dz
            v45.rx = v46
            v45.ry = v47
            v45.rz = v48
            local v49 = v_u_34
            local v50 = v49 * v_u_31
            local v51 = {
                ["W"] = v49,
                ["dx"] = table.create(v50, 0),
                ["dy"] = table.create(v50, -100000),
                ["dz"] = table.create(v50, 0)
            }
            local v52 = v51.dx
            local v53 = v51.dy
            local v54 = v51.dz
            v51.rx = v52
            v51.ry = v53
            v51.rz = v54
            v_u_24 = v45
            v_u_25 = v51
            for v55 = v_u_33, 1, -1 do
                local v56 = v_u_26
                table.insert(v56, v55)
            end
            for v57 = v_u_34, 1, -1 do
                local v58 = v_u_27
                table.insert(v58, v57)
            end
        end
    end
end
local function v_u_76() -- name: buildFlyer
    -- upvalues: (copy) v_u_2, (copy) v_u_13, (copy) v_u_37
    local v60 = v_u_2:FindFirstChild("Assets")
    if v60 then
        v60 = v60:FindFirstChild("FlyWorm")
    end
    if v60 == nil then
        return nil
    end
    local v61 = v60:Clone()
    local v62 = v61:FindFirstChild("RootPart")
    if v62 == nil then
        return nil
    end
    local v63 = {}
    for _, v64 in v61:GetDescendants() do
        if v64:IsA("BasePart") then
            v64.CanCollide = false
            v64.CanQuery = false
            v64.CanTouch = false
            v64.Massless = true
            v64.Anchored = v64 == v62
            if v64 == v62 then
                continue
            end
            v64.Transparency = 1
            table.insert(v63, v64)
        else
            if not v64:IsA("AnimationController") then
                continue
            end
            v64:Destroy()
        end
    end
    local v65 = {}
    for _, v66 in {
        "W_FR",
        "W_FL",
        "W_HR",
        "W_HL"
    } do
        local v67 = v62:FindFirstChild(v66, true)
        if not (v67 and v67:IsA("Bone")) then
            continue
        end
        local v68 = {
            ["Bone"] = v67,
            ["Rest"] = v67.CFrame,
            ["Hind"] = string.sub(v66, 3, 3) == "H"
        }
        table.insert(v65, v68)
    end
    local v69 = v62:FindFirstChild("Head", true)
    local v70 = v62:FindFirstChild("T3", true)
    local v71 = Vector3.new(0, 0, 1)
    if v69 and (v70 and (v69:IsA("Bone") and v70:IsA("Bone"))) then
        local v72 = v62.CFrame:VectorToObjectSpace(v69.WorldPosition - v70.WorldPosition)
        local v73 = v72.X
        local v74 = v72.Z
        local v75 = Vector3.new(v73, 0, v74)
        if v75.Magnitude > 0.001 then
            v71 = v75.Unit
        end
    end
    v62.CFrame = CFrame.new(0, -100000, 0)
    v_u_13.Isolate(v61)
    v61.Parent = v_u_37()
    return {
        ["Model"] = nil,
        ["Root"] = nil,
        ["Meshes"] = nil,
        ["Wings"] = nil,
        ["Crest"] = nil,
        ["Shown"] = false,
        ["Model"] = v61,
        ["Root"] = v62,
        ["Meshes"] = v63,
        ["Wings"] = v65,
        ["Crest"] = CFrame.lookAt(Vector3.new(0, 0, 0), v71)
    }
end
local function v_u_78() -- name: buildSpitter
    -- upvalues: (copy) v_u_2, (copy) v_u_12, (copy) v_u_37
    local v77 = v_u_2:FindFirstChild("Assets")
    if v77 then
        v77 = v77:FindFirstChild("Spitter")
    end
    if v77 and not v77:IsA("MeshPart") then
        v77 = v77:FindFirstChildWhichIsA("MeshPart", true)
    end
    return {
        ["Mesh"] = v_u_12.new(v77, v_u_37(), {
            ["Spheres"] = 7,
            ["Radius"] = 0.7,
            ["Writhe"] = "^F(%d+)_(%d+)$",
            ["Color"] = nil,
            ["Color"] = Color3.fromRGB(236, 140, 150)
        })
    }
end
local function v_u_89(p79, p80) -- name: clearSlot
    -- upvalues: (ref) v_u_31
    local v81 = (p80 - 1) * v_u_31
    for v82 = 1, v_u_31 do
        local v83 = p79.dx
        local v84 = v81 + v82
        local v85 = p79.dy
        local v86 = v81 + v82
        local v87 = p79.dz
        local v88 = v81 + v82
        v83[v84] = 0
        v85[v86] = -100000
        v87[v88] = 0
    end
end
local function v_u_101(p90) -- name: release
    -- upvalues: (copy) v_u_89, (ref) v_u_24, (copy) v_u_26, (ref) v_u_25, (copy) v_u_27, (copy) v_u_28, (copy) v_u_29
    if p90.Kind == 1 and p90.Slot > 0 then
        v_u_89(v_u_24, p90.Slot)
        local v91 = v_u_26
        local v92 = p90.Slot
        table.insert(v91, v92)
    elseif p90.Kind == 2 and p90.Slot > 0 then
        v_u_89(v_u_25, p90.Slot)
        local v93 = v_u_27
        local v94 = p90.Slot
        table.insert(v93, v94)
    elseif p90.Kind == 3 and p90.Visual then
        local v95 = p90.Visual
        if v95.Shown ~= false then
            v95.Shown = false
            for _, v96 in v95.Meshes do
                v96.Transparency = 1
            end
            v95.Root.CFrame = CFrame.new(0, -100000, 0)
        end
        local v97 = v_u_28
        local v98 = p90.Visual
        table.insert(v97, v98)
    elseif p90.Kind == 4 and p90.Visual then
        p90.Visual.Mesh:SetShown(false)
        local v99 = v_u_29
        local v100 = p90.Visual
        table.insert(v99, v100)
    end
    p90.Slot = 0
    p90.Visual = nil
end
local function v_u_111(p102) -- name: acquire
    -- upvalues: (copy) v_u_59, (ref) v_u_22, (copy) v_u_26, (copy) v_u_27, (ref) v_u_31, (ref) v_u_32, (copy) v_u_28, (copy) v_u_76, (copy) v_u_29, (copy) v_u_78
    if p102.Kind == 1 or p102.Kind == 2 then
        v_u_59()
        if v_u_22 == nil then
            return false
        end
        local v103
        if p102.Kind == 1 then
            v103 = v_u_26
        else
            v103 = v_u_27
        end
        local v104 = table.remove(v103)
        if v104 == nil then
            return false
        end
        p102.Slot = v104
        p102.Beads = {}
        local v105 = p102.Yaw
        local v106 = math.sin(v105)
        local v107 = p102.Yaw
        local v108 = math.cos(v107)
        local v109 = Vector3.new(v106, 0, v108)
        for v110 = 1, v_u_31 do
            p102.Beads[v110] = p102.Pos + v109 * ((v110 - 1) * v_u_32)
        end
        return true
    elseif p102.Kind == 3 then
        p102.Visual = table.remove(v_u_28) or v_u_76()
        return p102.Visual ~= nil
    else
        p102.Visual = table.remove(v_u_29) or v_u_78()
        return p102.Visual ~= nil
    end
end
local v_u_112 = 0
local function v_u_184(p113) -- name: drawUnits
    -- upvalues: (copy) v_u_20, (ref) v_u_22, (ref) v_u_112, (copy) v_u_16, (copy) v_u_6, (ref) v_u_24, (ref) v_u_25, (ref) v_u_31, (ref) v_u_32, (copy) v_u_12, (ref) v_u_23
    if next(v_u_20) ~= nil or v_u_22 ~= nil then
        v_u_112 = v_u_112 + 1
        local v114 = os.clock()
        local v115 = workspace.CurrentCamera
        local v116 = p113 * 10
        local v117 = math.min(1, v116)
        for _, v118 in v_u_20 do
            if (v118.Target - v118.Pos).Magnitude > 30 then
                v118.Pos = v118.Target
            end
            v118.Pos = v118.Pos:Lerp(v118.Target, v117)
            local v119 = v118.DrawYaw
            local v120 = v118.Yaw
            local v121 = p113 * 8
            local v122 = math.min(1, v121)
            v118.DrawYaw = v119 + ((v120 - v119 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v122
            local v123 = v118.DrawYaw
            local v124 = -math.sin(v123)
            local v125 = v118.DrawYaw
            local v126 = -math.cos(v125)
            local v127 = Vector3.new(v124, 0, v126)
            local v128 = v127:Cross(Vector3.new(0, 1, 0))
            local v129
            if v118.State == v_u_16.Rising then
                local v130 = (v114 - v118.Born) / v_u_6.RiseTime
                v129 = 1 - math.clamp(v130, 0, 1)
            else
                v129 = 0
            end
            if v118.Kind == 1 or v118.Kind == 2 then
                local v131
                if v118.Kind == 1 then
                    v131 = v_u_24
                else
                    v131 = v_u_25
                end
                local v132 = v118.Beads
                local v133 = v118.State == v_u_16.Attacking and 1.6 or 1
                local v134 = v118.Pos
                local v135 = v114 * 8 * v133 + v118.Phase
                local v136 = v134 + v128 * math.sin(v135) * 0.3 - Vector3.new(0, 1, 0) * (v129 * 3)
                if v118.State == v_u_16.Attacking then
                    local v137 = v114 * 14 + v118.Phase
                    v136 = v136 + (v127 * (math.sin(v137) * 0.5 + 0.5) + Vector3.new(0, 0.3, 0))
                end
                v132[1] = v136
                for v138 = 2, v_u_31 do
                    local v139 = v132[v138] - v132[v138 - 1]
                    local v140 = v139.Magnitude
                    if v140 < 0.0001 then
                        v139 = -v127
                        v140 = 1
                    end
                    v132[v138] = v132[v138 - 1] + v139 / v140 * v_u_32
                end
                local v141 = (v118.Slot - 1) * v_u_31
                for v142 = 1, v_u_31 do
                    local v143 = v132[v142]
                    local v144 = v131.dx
                    local v145 = v141 + v142
                    local v146 = v131.dy
                    local v147 = v141 + v142
                    local v148 = v131.dz
                    local v149 = v141 + v142
                    local v150 = v143.X
                    local v151 = v143.Y
                    local v152 = v143.Z
                    v144[v145] = v150
                    v146[v147] = v151
                    v148[v149] = v152
                end
            elseif v118.Kind == 3 then
                local v153 = v118.Visual
                if v118.State == v_u_16.Diving then
                    v127 = (v127 * 0.6 - Vector3.new(0, 0.8, 0)).Unit
                end
                local v154 = v118.Pos
                local v155 = v114 * 3.1 + v118.Phase
                local v156 = v154 + Vector3.new(0, 1, 0) * (math.sin(v155) * 0.35 - v129 * 4)
                v153.Root.CFrame = CFrame.lookAt(v156, v156 + v127) * v153.Crest:Inverse()
                local v157 = 10
                local v158 = 0.6
                local v159 = 0.05
                if v118.State == v_u_16.Diving then
                    v157 = 5
                    v158 = 0.18
                    v159 = 0.45
                elseif v118.State == v_u_16.Climbing then
                    v157 = 12
                    v158 = 0.7
                    v159 = 0.05
                end
                v118.Beat = v118.Beat + p113 * v157 * 3.141592653589793 * 2
                for _, v160 in v153.Wings do
                    local v161 = v160.Bone
                    local v162 = CFrame.Angles
                    local v163 = v118.Beat + (v160.Hind and -1.6 or 0)
                    v161.Transform = v162(v159 + v158 * math.sin(v163), 0, 0)
                end
                if v153.Shown == true then
                    break
                end
                v153.Shown = true
                for _, v164 in v153.Meshes do
                    v164.Transparency = 0
                end
            else
                local v165 = v118.Visual
                local v166 = v118.Pos - Vector3.new(0, 1, 0) * (v129 * 6 + 0.6)
                local v167 = v118.State == v_u_16.Attacking and 1 or 0
                local v168 = v114 * 1.3 + v118.Phase
                local v169 = math.sin(v168)
                local v170 = {}
                local v171 = v166 + Vector3.new(0, 1, 0) * (5.2 - v167 * 0.6) + v127 * (v167 * 1.2 + 1.2) + v128 * v169 * 0.35
                local v172 = v166 + Vector3.new(0, 3.4, 0) + v127 * 0.5
                local v173 = v114 * 1.3 + v118.Phase - 0.6
                local v174 = v172 + v128 * math.sin(v173) * 0.2
                local v175 = v166 + Vector3.new(0, 1.3, 0) - v127 * 0.5
                local v176 = v166 + Vector3.new(0, 0.7, 0) - v127 * 2.3
                local v177 = v114 + v118.Phase - 1
                local v178 = v176 + v128 * math.sin(v177) * 0.3
                local v179 = v166 + Vector3.new(0, 0.7, 0) - v127 * 6.5
                local v180 = v114 * 0.9 + v118.Phase - 2
                __set_list(v170, 1, {v171, v174, v175, v178, v179 + v128 * math.sin(v180) * 0.6})
                local v181 = v165.Mesh
                local v182
                if v167 > 0 then
                    v182 = 1
                else
                    local v183 = v114 * 2.4
                    v182 = math.sin(v183) * 0.3 + 0.3
                end
                v181.Curl = v182
                v165.Mesh:Place(v_u_12.Resample(v170, 1.4, 7))
                v165.Mesh:SetShown(true)
            end
        end
        if v_u_22 and v115 then
            v_u_22:Update(v_u_24, v115, v_u_112, 1)
            v_u_23:Update(v_u_25, v115, v_u_112, 1)
        end
    end
end
local v_u_185 = {}
local v_u_186 = nil
local v_u_187 = 1
local v_u_188 = Color3.fromRGB(60, 170, 100)
local v_u_189 = Color3.fromRGB(170, 255, 200)
local v_u_190 = Color3.fromRGB(170, 255, 200)
local v_u_191 = Color3.fromRGB(28, 70, 42)
local v_u_192 = Color3.fromRGB(55, 215, 105)
local v_u_193 = CFrame.Angles(-1.5707963267948966, 0, 0)
local function v_u_205(p_u_194, p195) -- name: staffFor
    -- upvalues: (copy) v_u_185, (copy) v_u_6, (copy) v_u_8, (copy) v_u_193
    local v196 = v_u_185[p_u_194]
    if v196 and v196.Orb.Parent then
        return v196
    end
    local v197 = p_u_194.Parent
    local v198 = p_u_194:FindFirstChild("NecroLight")
    if v198 == nil then
        v198 = Instance.new("PointLight")
        v198.Name = "NecroLight"
        v198.Color = v_u_6.SoulColor
        v198.Range = 7
        v198.Shadows = false
        v198.Enabled = false
        v198.Parent = p_u_194
    end
    local v199 = {
        ["Orb"] = nil,
        ["Veins"] = nil,
        ["Runes"] = nil,
        ["Idle"] = nil,
        ["Full"] = nil,
        ["Light"] = nil,
        ["Driven"] = false,
        ["Orb"] = p_u_194
    }
    local v200
    if v197 then
        v200 = v197:FindFirstChild("Veins")
    else
        v200 = v197
    end
    if not (v200 and v200:IsA("BasePart")) then
        v200 = nil
    end
    v199.Veins = v200
    local v201 = {}
    local v202
    if v197 then
        v202 = v197:FindFirstChild("Rune1")
    else
        v202 = v197
    end
    if not (v202 and v202:IsA("BasePart")) then
        v202 = nil
    end
    local v203
    if v197 then
        v203 = v197:FindFirstChild("Rune2")
    else
        v203 = v197
    end
    if not (v203 and v203:IsA("BasePart")) then
        v203 = nil
    end
    local v204
    if v197 then
        v204 = v197:FindFirstChild("Rune3")
    else
        v204 = v197
    end
    if not (v204 and v204:IsA("BasePart")) then
        v204 = nil
    end
    if v197 then
        v197 = v197:FindFirstChild("Rune4")
    end
    if not (v197 and v197:IsA("BasePart")) then
        v197 = nil
    end
    __set_list(v201, 1, {v202, v203, v204, v197})
    v199.Runes = v201
    v199.Idle = v_u_8.AttachOnce("NecroOrbIdle", p_u_194, v_u_193, p195)
    v199.Full = v_u_8.AttachOnce("NecroOrbFull", p_u_194, v_u_193, p195)
    v199.Light = v198
    v_u_185[p_u_194] = v199
    p_u_194.Destroying:Once(function()
        -- upvalues: (ref) v_u_185, (copy) p_u_194
        v_u_185[p_u_194] = nil
    end)
    return v199
end
local function v_u_220(p206, p207, p208, p209) -- name: drive
    -- upvalues: (copy) v_u_6, (copy) v_u_188, (copy) v_u_189, (copy) v_u_192, (copy) v_u_190, (copy) v_u_191
    p206.Driven = true
    local v210 = v_u_6.ManaMax - 0.5 <= p208
    local v211 = p209 * (v210 and 3.4 or 2)
    local v212 = math.sin(v211) * 0.5 + 0.5
    local v213 = (v210 and 0.55 or 0.25) + (v210 and 0.45 or 0.55) * v212
    p206.Orb.Color = v_u_188:Lerp(v_u_189, v213)
    p206.Light.Enabled = true
    p206.Light.Brightness = (v210 and 1.6 or 0.8) + v212 * (v210 and 1.4 or 0.8)
    p206.Idle:SetEnabled(true)
    p206.Full:SetEnabled(v210)
    if p206.Veins then
        local v214 = math.random() < 0.08 and 0.45 or 0
        local v215 = p206.Veins
        local v216 = p209 * 5.3
        local v217 = math.sin(v216) * 0.15 + 0.15 + v214
        v215.Transparency = math.clamp(v217, 0, 0.8)
        p206.Veins.Color = v_u_192:Lerp(v_u_189, v212 * 0.3)
    end
    for v218 = 1, 4 do
        local v219 = p206.Runes[v218]
        if not v219 then
            continue
        end
        if v218 == p207 then
            v219.Color = v_u_190:Lerp(v_u_188, (1 - v212) * 0.25)
            v219.Transparency = 0
        else
            v219.Color = v_u_191
            v219.Transparency = 0.3
        end
    end
end
local v_u_221 = {}
local function v_u_248() -- name: drawStaffs
    -- upvalues: (copy) v_u_185, (ref) v_u_186, (copy) v_u_205, (copy) v_u_220, (ref) v_u_187, (copy) v_u_18, (copy) v_u_221, (copy) v_u_1, (copy) v_u_6
    local v222 = os.clock()
    for _, v223 in v_u_185 do
        v223.Driven = false
    end
    local v224 = v_u_186 and v_u_186.GetEffectPart("Orb")
    if v224 then
        local v225 = v_u_186.GetPart("Handle")
        local v226 = v_u_205(v224, not (v_u_186.IsFirstPerson() and v225) and 1 or v225.Size.X / 0.2)
        local v227 = v_u_220
        local v228 = v_u_187
        local v229 = v_u_18:GetAttribute("NecroMana")
        v227(v226, v228, typeof(v229) ~= "number" and 0 or v229, v222)
    end
    local v230 = workspace.CurrentCamera
    local v231 = not v230 and Vector3.new(0, 0, 0) or v230.CFrame.Position
    local v232 = v_u_221
    table.clear(v232)
    for _, v233 in v_u_1:GetPlayers() do
        if v233 == v_u_18 then
            continue
        end
        local v234 = v233.Character
        if v234 then
            v234 = v234:FindFirstChild("NecroStaff")
        end
        if v234 then
            v234 = v234:FindFirstChild("Orb")
        end
        if not (v234 and v234:IsA("BasePart")) then
            continue
        end
        local v235 = (v234.Position - v231).Magnitude
        if v235 >= 150 then
            continue
        end
        local v236 = v_u_221
        table.insert(v236, { v235, v234, v233 })
    end
    table.sort(v_u_221, function(p237, p238)
        return p237[1] < p238[1]
    end)
    local v239 = #v_u_221
    for v240 = 1, math.min(v239, 4) do
        local v241 = v_u_221[v240]
        local v242 = v_u_220
        local v243 = v_u_205(v241[2], 1)
        local v244 = v241[3]:GetAttribute("NecroKind")
        local v245 = (typeof(v244) ~= "number" or not v_u_6.Kinds[v244]) and 1 or v244
        local v246 = v241[3]:GetAttribute("NecroMana")
        v242(v243, v245, typeof(v246) ~= "number" and 0 or v246, v222)
    end
    for _, v247 in v_u_185 do
        if v247.Driven or not v247.Light.Enabled then
            continue
        end
        v247.Driven = false
        v247.Idle:SetEnabled(false)
        v247.Full:SetEnabled(false)
        v247.Light.Enabled = false
    end
end
local v_u_249 = 0
local v_u_250 = nil
local function v266(p251, p252, p253, p254, p255) -- name: onFx
    -- upvalues: (copy) v_u_15, (copy) v_u_8, (ref) v_u_249, (copy) v_u_9, (copy) v_u_1, (copy) v_u_4, (copy) v_u_18, (copy) v_u_20, (ref) v_u_250
    if p251 == v_u_15.Rise then
        v_u_8.Play("GroundHit", CFrame.lookAt(p253, p253 + Vector3.new(0, 1, 0)), {
            ["Scale"] = 0.8
        })
        if v_u_249 < 6 then
            v_u_249 = v_u_249 + 1
            v_u_8.Play("NecroRise", CFrame.lookAt(p253, p253 + Vector3.new(0, 1, 0)))
        end
        if v_u_249 <= 2 and v_u_9.Has("Spitter.Emerge") then
            v_u_9.Play("Spitter.Emerge", p253, 0.35, 1.3)
            return
        end
    elseif p251 == v_u_15.Cast then
        local v256 = v_u_1:GetPlayerByUserId(p252)
        if v256 and v256.Character then
            local v257 = require
            local v258 = v_u_4:WaitForChild("ViewmodelService")
            local v259, v260 = pcall(v257, v258:WaitForChild("BodyPose"))
            if v259 and (v260 and v260.Play) then
                local v261 = v260.Play
                local v262 = v256.Character
                pcall(v261, v262, "Cast")
            end
        end
        if p252 ~= v_u_18.UserId then
            local v263 = v_u_1:GetPlayerByUserId(p252)
            local v264 = v263 and (v263.Character and v263.Character:FindFirstChild("NecroStaff"))
            if v264 then
                v264 = v263.Character.NecroStaff:FindFirstChild("Orb")
            end
            if v264 and v264:IsA("BasePart") then
                p253 = v264.Position
            end
            v_u_8.Play("NecroCast", CFrame.lookAt(p253, p254))
            if v_u_9.Has("Void.Ready") then
                v_u_9.Play("Void.Ready", p253, 0.7, 0.7)
                return
            end
        end
    else
        if p251 == v_u_15.Bite then
            if v_u_249 < 6 then
                v_u_249 = v_u_249 + 1
                v_u_8.Play("NecroBite", CFrame.lookAt(p253, p253 + Vector3.new(0, 1, 0)))
            end
        end
        if p251 == v_u_15.Spit then
            if v_u_249 < 6 then
                v_u_249 = v_u_249 + 1
                v_u_8.Play("NecroBite", CFrame.lookAt(p253, p253 + Vector3.new(0, 1, 0)))
            end
            if v_u_9.Has("Spitter.Spit") then
                v_u_9.Play("Spitter.Spit", p253, 0.5, 1.2)
                return
            end
        else
            if p251 == v_u_15.Splash then
                if v_u_249 < 6 then
                    v_u_249 = v_u_249 + 1
                    v_u_8.Play("AcidSplash", CFrame.lookAt(p253, p253 + Vector3.new(0, 1, 0)), {
                        ["Scale"] = 0.6
                    })
                end
                if v_u_249 < 6 then
                    v_u_249 = v_u_249 + 1
                    v_u_8.Play("NecroBite", CFrame.lookAt(p253, p253 + Vector3.new(0, 1, 0)))
                end
            end
            if p251 == v_u_15.Gone then
                local v265 = v_u_20[p255]
                if v265 then
                    p253 = v265.Pos
                end
                if v_u_249 < 6 then
                    v_u_249 = v_u_249 + 1
                    v_u_8.Play("NecroGone", CFrame.lookAt(p253, p253 + Vector3.new(0, 1, 0)))
                end
            end
            if p251 == v_u_15.Refused and v_u_250 then
                v_u_250(p255)
            end
        end
    end
end
local v_u_267 = false
local function v_u_272() -- name: prewarm
    -- upvalues: (ref) v_u_267, (copy) v_u_59, (copy) v_u_28, (copy) v_u_6, (copy) v_u_76, (copy) v_u_29, (copy) v_u_78
    if v_u_267 then
        return
    end
    v_u_267 = true
    v_u_59()
    for _ = #v_u_28 + 1, v_u_6.Kinds[3].Count do
        local v268 = v_u_76()
        if v268 == nil then
            break
        end
        local v269 = v_u_28
        table.insert(v269, v268)
    end
    if #v_u_29 == 0 then
        local v270 = v_u_78()
        if v270 and v270.Mesh then
            v270.Mesh:SetShown(false)
            local v271 = v_u_29
            table.insert(v271, v270)
        end
    end
end
function v_u_19.SetHeld(p273) -- name: SetHeld
    -- upvalues: (ref) v_u_186, (ref) v_u_187, (copy) v_u_18, (copy) v_u_6, (ref) v_u_267, (copy) v_u_272
    v_u_186 = p273
    if p273 then
        local v274 = v_u_18:GetAttribute("NecroKind")
        v_u_187 = (typeof(v274) ~= "number" or not v_u_6.Kinds[v274]) and 1 or v274
        if not v_u_267 then
            local v275 = v_u_272
            local v276, v277 = pcall(v275)
            if not v276 then
                warn("[NecroController] prewarm: " .. tostring(v277))
            end
        end
    end
end
function v_u_19.Kind() -- name: Kind
    -- upvalues: (ref) v_u_187
    return v_u_187
end
function v_u_19.Cycle() -- name: Cycle
    -- upvalues: (ref) v_u_187, (copy) v_u_6, (copy) v_u_7
    v_u_187 = v_u_187 % #v_u_6.Kinds + 1
    v_u_7.Cycle:Fire(v_u_187)
    return v_u_187
end
function v_u_19.Summon(p278, p279) -- name: Summon
    -- upvalues: (copy) v_u_6, (ref) v_u_187, (copy) v_u_18, (copy) v_u_7
    local v280 = v_u_6.Kinds[v_u_187]
    local v281 = v_u_18:GetAttribute("NecroMana")
    if (typeof(v281) ~= "number" and 0 or v281) < v280.Cost then
        return false
    end
    v_u_7.Summon:Fire(p278, p279, v_u_187)
    return true
end
function v_u_19.CastFx(p282, p283, p284) -- name: CastFx
    -- upvalues: (copy) v_u_8
    v_u_8.Play("NecroCast", p283, {
        ["Scale"] = p284,
        ["Parent"] = p282
    })
end
function v_u_19.OnRefused(p285) -- name: OnRefused
    -- upvalues: (ref) v_u_250
    v_u_250 = p285
end
function v_u_19.Debug() -- name: Debug
    -- upvalues: (copy) v_u_20, (copy) v_u_185, (ref) v_u_186, (ref) v_u_187
    local v286 = 0
    local v287 = {
        0,
        0,
        0,
        0
    }
    for _, v288 in v_u_20 do
        v286 = v286 + 1
        local v289 = v288.Kind
        v287[v289] = v287[v289] + 1
    end
    local v290 = 0
    local v291 = 0
    for _, v292 in v_u_185 do
        if v292.Driven then
            v290 = v290 + 1
        end
        if not v292.Light.Enabled then
            continue
        end
        v291 = v291 + 1
    end
    return {
        ["units"] = v286,
        ["worms"] = v287[1],
        ["thick"] = v287[2],
        ["flyers"] = v287[3],
        ["spitters"] = v287[4],
        ["staffsDriven"] = v290,
        ["staffLights"] = v291,
        ["held"] = v_u_186 ~= nil,
        ["kind"] = v_u_187
    }
end
v_u_18:GetAttributeChangedSignal("NecroKind"):Connect(function()
    -- upvalues: (ref) v_u_187, (copy) v_u_18, (copy) v_u_6
    local v293 = v_u_18:GetAttribute("NecroKind")
    v_u_187 = (typeof(v293) ~= "number" or not v_u_6.Kinds[v293]) and 1 or v293
end)
v_u_7.State.OnClientEvent:Connect(function(p294) -- name: onState
    -- upvalues: (copy) v_u_17, (copy) v_u_20, (copy) v_u_111, (copy) v_u_101
    local v295 = os.clock()
    for v296 = 0, buffer.len(p294) // v_u_17 - 1 do
        local v297 = v296 * v_u_17
        local v298 = buffer.readu16(p294, v297)
        local v299 = v297 + 4
        local v300 = buffer.readf32(p294, v299)
        local v301 = v297 + 8
        local v302 = buffer.readf32(p294, v301)
        local v303 = v297 + 12
        local v304 = buffer.readf32(p294, v303)
        local v305 = Vector3.new(v300, v302, v304)
        local v306 = v297 + 16
        local v307 = buffer.readu8(p294, v306) / 255 * 3.141592653589793 * 2
        local v308 = v_u_20[v298]
        if v308 == nil then
            v308 = {
                ["Id"] = nil,
                ["Kind"] = nil,
                ["State"] = 0,
                ["Target"] = nil,
                ["Pos"] = nil,
                ["Yaw"] = nil,
                ["DrawYaw"] = nil,
                ["Hp"] = 1,
                ["Seen"] = nil,
                ["Born"] = nil,
                ["Slot"] = 0,
                ["Beads"] = nil,
                ["Visual"] = nil,
                ["Phase"] = nil,
                ["Beat"] = 0,
                ["Id"] = v298
            }
            local v309 = v297 + 2
            v308.Kind = buffer.readu8(p294, v309)
            v308.Target = v305
            v308.Pos = v305
            v308.Yaw = v307
            v308.DrawYaw = v307
            v308.Seen = v295
            v308.Born = v295
            v308.Phase = math.random() * 6.28
            if not v_u_111(v308) then
                continue
            end
            v_u_20[v298] = v308
        end
        local v310 = v297 + 3
        v308.State = buffer.readu8(p294, v310)
        v308.Target = v305
        v308.Yaw = v307
        local v311 = v297 + 17
        v308.Hp = buffer.readu8(p294, v311) / 255
        v308.Seen = v295
    end
    for v312, v313 in v_u_20 do
        if v313.Seen >= v295 then
            continue
        end
        v_u_101(v313)
        v_u_20[v312] = nil
    end
end)
v_u_7.Fx.OnClientEvent:Connect(v266)
v3.RenderStepped:Connect(function(p314)
    -- upvalues: (ref) v_u_249, (copy) v_u_184, (copy) v_u_248
    v_u_249 = 0
    local v315 = v_u_184
    local v316, v317 = pcall(v315, p314)
    if not v316 then
        warn("[NecroController] " .. tostring(v317))
    end
    local v318 = v_u_248
    local v319, v320 = pcall(v318)
    if not v319 then
        warn("[NecroController] staff: " .. tostring(v320))
    end
end)
task.delay(4, function()
    -- upvalues: (copy) v_u_272
    local v321 = v_u_272
    local v322, v323 = pcall(v321)
    if not v322 then
        warn("[NecroController] prewarm: " .. tostring(v323))
    end
end)
if v3:IsStudio() then
    local v324 = Instance.new("BindableFunction")
    v324.Name = "NecroClientDebug"
    function v324.OnInvoke()
        -- upvalues: (copy) v_u_19
        return v_u_19.Debug()
    end
    v324.Parent = v_u_18
end
return v_u_19
