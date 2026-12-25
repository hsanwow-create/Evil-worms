local v_u_1 = game:GetService("CollectionService")
local v_u_2 = game:GetService("Players")
local v_u_3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("RunService")
local v5 = script.Parent:WaitForChild("Shared")
local v6 = require(v5:WaitForChild("CombatConfig"))
local v_u_7 = require(v5:WaitForChild("ArsenalPackets"))
local v_u_8 = require(v5:WaitForChild("PrismSplit"))
local v_u_9 = require(v5:WaitForChild("PrismStreaks"))
local v_u_10 = require(script.Parent:WaitForChild("VFX"))
local v_u_11 = require(v_u_3:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_12 = v_u_7.Kinds
local v_u_13 = v6.Prism
local v_u_14 = CFrame.new(0, -400, 0)
local v_u_15 = {
    { "PrismRed", "PrismOrange", "PrismYellow" },
    { "PrismGreen", "PrismCyan" },
    { "PrismBlue", "PrismViolet" }
}
local v_u_16 = {
    ["Fired"] = nil
}
local _ = Vector3.new
local v_u_17 = {
    {
        ["Pivot"] = Vector3.new(0.059, 1.092, 1.415),
        ["Axis"] = Vector3.new(-0.866, 0, -0.5),
        ["Rod"] = Vector3.new(-0.415, 0.559, 0.718),
        ["Head"] = Vector3.new(-0.755, 2.191, 2.825),
        ["HeadAxis"] = Vector3.new(-0.908, -0.201, -0.368),
        ["Tip"] = Vector3.new(-0.683, 2.347, 2.562),
        ["Meets"] = Vector3.new(-0.238, 3.31, 0.939)
    },
    {
        ["Pivot"] = Vector3.new(1.196, 1.092, -0.759),
        ["Axis"] = Vector3.new(0, 0, 1),
        ["Rod"] = Vector3.new(0.829, 0.559, 0),
        ["Head"] = Vector3.new(2.824, 2.191, -0.759),
        ["HeadAxis"] = Vector3.new(0.135, -0.201, 0.97),
        ["Tip"] = Vector3.new(2.56, 2.347, -0.69),
        ["Meets"] = Vector3.new(1.734, 2.836, -0.473)
    },
    {
        ["Pivot"] = Vector3.new(-1.255, 1.092, -0.656),
        ["Axis"] = Vector3.new(0.866, 0, -0.5),
        ["Rod"] = Vector3.new(-0.415, 0.559, -0.718),
        ["Head"] = Vector3.new(-2.07, 2.191, -2.066),
        ["HeadAxis"] = Vector3.new(0.773, -0.201, -0.602),
        ["Tip"] = Vector3.new(-1.878, 2.347, -1.872),
        ["Meets"] = Vector3.new(-0.955, 3.098, -0.939)
    }
}
local v_u_18 = {}
local v_u_19 = {}
local v_u_20 = nil
local function v_u_34() -- name: newRig
    -- upvalues: (copy) v_u_3, (copy) v_u_17, (copy) v_u_10, (copy) v_u_9, (copy) v_u_14, (ref) v_u_20, (copy) v_u_18
    local v21 = v_u_3:FindFirstChild("Assets")
    if v21 then
        v21 = v21:FindFirstChild("Batch4")
    end
    if v21 then
        v21 = v21:FindFirstChild("PrismField")
    end
    if v21 == nil or not v21:IsA("Model") then
        return nil
    end
    local v22 = v21:Clone()
    local v23 = {}
    for _, v24 in v22:GetChildren() do
        if not v24:IsA("BasePart") then
            continue
        end
        v24.Anchored = true
        v24.CanCollide = false
        v24.CanQuery = false
        v24.CanTouch = false
        v23[v24.Name] = {
            ["Part"] = v24,
            ["Rest"] = v22.WorldPivot:ToObjectSpace(v24.CFrame),
            ["Size"] = v24.Size
        }
    end
    local v25 = {}
    local v26 = {}
    for v27 in v_u_17 do
        v25[v27] = {
            ["Arm"] = v23["Arm" .. v27],
            ["Rod"] = v23["Rod" .. v27],
            ["Heads"] = { v23["Head" .. v27], v23["Lens" .. v27] }
        }
        v26[v27] = v_u_10.Beams("PrismHold")
    end
    local v28 = {}
    for v29, v30 in v23 do
        if v29 ~= "Crystal" and (v29 ~= "Facets" and (v29 ~= "Core" and not (v29:find("^Spectrum") or (v29:find("^Streak") or v30.Part:GetAttribute("CrystalSet"))))) then
            continue
        end
        table.insert(v28, v30)
    end
    local v31
    if v23.Crystal then
        v31 = v_u_9.Build(v23.Crystal.Part, v23.Crystal.Rest:Inverse() * CFrame.new(Vector3.new(0, 3.86, 0)), 1)
    else
        v31 = nil
    end
    local v32 = {
        ["Model"] = nil,
        ["Busy"] = false,
        ["Marker"] = nil,
        ["At"] = nil,
        ["Born"] = 0,
        ["Ends"] = 0,
        ["Seed"] = 0,
        ["Settled"] = false,
        ["Closing"] = false,
        ["Scale"] = 1,
        ["Arms"] = nil,
        ["Crystal"] = nil,
        ["Ring"] = nil,
        ["Pinion"] = nil,
        ["Holds"] = nil,
        ["HoldOn"] = 0,
        ["Streaks"] = nil,
        ["FlashAt"] = -1,
        ["GlowAt"] = 0,
        ["Parts"] = nil,
        ["Frames"] = nil,
        ["Model"] = v22,
        ["At"] = v_u_14,
        ["Arms"] = v25,
        ["Crystal"] = v28,
        ["Ring"] = v23.Ring,
        ["Pinion"] = v23.Pinion,
        ["Holds"] = v26,
        ["Streaks"] = v31,
        ["Parts"] = {},
        ["Frames"] = {}
    }
    if v31 then
        v_u_9.Glow(v31, 0, 0, 0, 0)
    end
    v22:PivotTo(v_u_14)
    v22.Parent = v_u_20
    local v33 = v_u_18
    table.insert(v33, v32)
    return v32
end
local function v_u_76(p35, p36) -- name: poseArms
    -- upvalues: (copy) v_u_17
    local v37 = (p36 - 0) / 0.4
    local v38 = math.clamp(v37, 0, 1)
    local v39 = 1 - v38 * v38 * (3 - v38 * 2)
    local v40 = (p36 - 0.35) / 0.15000000000000002
    local v41 = math.clamp(v40, 0, 1)
    local v42 = 1 - v41 * v41 * (3 - v41 * 2)
    local v43 = (p36 - 0.42) / 0.2
    local v44 = math.clamp(v43, 0, 1)
    local v45 = 1 - v44 * v44 * (3 - v44 * 2)
    for v46, v47 in v_u_17 do
        local v48 = p35.Arms[v46]
        local v49 = v47.Pivot
        local v50 = v47.Axis
        local v51 = v39 * 146
        local v52 = CFrame.new(v49) * CFrame.fromAxisAngle(v50.Unit, (math.rad(v51))) * CFrame.new(-v49)
        local v53 = v48.Arm
        local v54
        if v48.Arm then
            v54 = v52 * v48.Arm.Rest
        else
            v54 = CFrame.identity
        end
        if v53 ~= nil then
            local v55 = p35.Parts
            local v56 = v53.Part
            table.insert(v55, v56)
            local v57 = p35.Frames
            local v58 = p35.At * v54
            table.insert(v57, v58)
        end
        local v59 = v52 * CFrame.new(-v47.Rod * 0.184 * v42)
        local v60 = v48.Rod
        local v61
        if v48.Rod then
            v61 = v59 * v48.Rod.Rest
        else
            v61 = CFrame.identity
        end
        if v60 ~= nil then
            local v62 = p35.Parts
            local v63 = v60.Part
            table.insert(v62, v63)
            local v64 = p35.Frames
            local v65 = p35.At * v61
            table.insert(v64, v65)
        end
        local v66 = v47.Head
        local v67 = v47.HeadAxis
        local v68 = v45 * -114.7
        local v69 = v59 * (CFrame.new(v66) * CFrame.fromAxisAngle(v67.Unit, (math.rad(v68))) * CFrame.new(-v66))
        for _, v70 in v48.Heads do
            local v71 = v69 * v70.Rest
            if v70 == nil then
                continue
            end
            local v72 = p35.Parts
            local v73 = v70.Part
            table.insert(v72, v73)
            local v74 = p35.Frames
            local v75 = p35.At * v71
            table.insert(v74, v75)
        end
    end
end
local v_u_77 = {
    ["Low"] = true,
    ["Minimum"] = true
}
local function v_u_127(p78, p79, p80) -- name: poseCrystal
    -- upvalues: (copy) v_u_9, (copy) v_u_77
    local v81 = (p79 - 0.45) / 0.2
    local v82 = math.clamp(v81, 0, 1)
    local v83 = v82 * v82 * (3 - v82 * 2)
    local v84 = (p79 - 0.6) / 0.18000000000000005
    local v85 = math.clamp(v84, 0, 1)
    local v86 = v85 * v85 * (3 - v85 * 2)
    local v87 = (p79 - 0.75) / 0.25
    local v88 = math.clamp(v87, 0, 1)
    local v89 = v88 * v88 * (3 - v88 * 2)
    local v90 = v89 * 0.5840000000000001 + 0.416
    local v91 = p80 - p78.Born + p78.Seed
    local v92 = v83 * 1.257 + 1.293 + v89 * 1.3099998950958254
    local v93 = v91 * 1.7
    local v94 = v92 + (math.sin(v93) * 0.2 + 0.1) * v89
    local v95 = CFrame.new(0, v94, 0)
    local v96 = CFrame.Angles
    local v97 = v91 * 0.8
    local v98 = v95 * v96(0, math.sin(v97) * 0.6108652381980153 * v89, 0) * CFrame.Angles((1 - v86) * 1.5707963267948966, 0, 0)
    local v99 = v90 - p78.Scale
    local v100 = math.abs(v99) > 0.0001
    p78.Scale = v90
    if p78.Streaks and v100 then
        v_u_9.Fit(p78.Streaks, v90)
    end
    if p78.Streaks and os.clock() - p78.GlowAt >= 0.05 then
        p78.GlowAt = os.clock()
        local v101 = (workspace.CurrentCamera.CFrame.Position - p78.At.Position).Magnitude
        local v102 = v_u_9.Glow
        local v103 = p78.Streaks
        local v104 = workspace:FindFirstChild("WormSwarm_Local")
        if v104 then
            v104 = v104:GetAttribute("Quality")
        end
        local v105 = type(v104) == "string" and v_u_77[v104] and 1 or (v101 < 30 and 3 or (v101 < 70 and 2 or 1))
        local v106 = 1 - (os.clock() - p78.FlashAt) / 0.25
        v102(v103, v105, math.clamp(v106, 0, 1), v91, v101)
    end
    for _, v107 in p78.Crystal do
        if v100 then
            v107.Part.Size = v107.Size * v90
        end
        local v108 = v98 * CFrame.new((v107.Rest.Position - Vector3.new(0, 3.86, 0)) * v90) * v107.Rest.Rotation
        if v107 == nil then
            continue
        end
        local v109 = p78.Parts
        local v110 = v107.Part
        table.insert(v109, v110)
        local v111 = p78.Frames
        local v112 = p78.At * v108
        table.insert(v111, v112)
    end
    local v113 = v91 * 40
    if p78.Ring then
        local v114 = p78.Ring
        local v115 = CFrame.new(Vector3.new(0, 0.796, 0)) * CFrame.fromAxisAngle((Vector3.new(0, 1, 0)).Unit, (math.rad(v113))) * CFrame.new(Vector3.new(-0, -0.796, -0)) * p78.Ring.Rest
        if v114 ~= nil then
            local v116 = p78.Parts
            local v117 = v114.Part
            table.insert(v116, v117)
            local v118 = p78.Frames
            local v119 = p78.At * v115
            table.insert(v118, v119)
        end
    end
    if p78.Pinion then
        local v120 = p78.Pinion
        local v121 = v113 * -3
        local v122 = CFrame.new(Vector3.new(0, 0.796, 0.828)) * CFrame.fromAxisAngle((Vector3.new(0, 1, 0)).Unit, (math.rad(v121))) * CFrame.new(Vector3.new(-0, -0.796, -0.828)) * p78.Pinion.Rest
        if v120 == nil then
            return
        end
        local v123 = p78.Parts
        local v124 = v120.Part
        table.insert(v123, v124)
        local v125 = p78.Frames
        local v126 = p78.At * v122
        table.insert(v125, v126)
    end
end
local function v_u_142(p_u_128) -- name: plant
    -- upvalues: (copy) v_u_18, (copy) v_u_34, (copy) v_u_17, (copy) v_u_19, (copy) v_u_13, (copy) v_u_11
    local v_u_129 = p_u_128:GetAttribute("At")
    local v130 = p_u_128:GetAttribute("Facing")
    local v131 = p_u_128:GetAttribute("Born")
    local v132 = p_u_128:GetAttribute("Ends")
    if typeof(v_u_129) == "Vector3" and (typeof(v130) == "Vector3" and (typeof(v131) == "number" and typeof(v132) == "number")) then
        local v_u_133 = nil
        for _, v134 in v_u_18 do
            if v134.Busy then
                continue
            end
            v_u_133 = v134
        end
        if v_u_133 == nil then
            v_u_133 = v_u_34()
            v_u_34()
        end
        if v_u_133 ~= nil then
            v_u_133.Busy = true
            v_u_133.Marker = p_u_128
            v_u_133.Settled = false
            v_u_133.Closing = false
            local v135 = CFrame.lookAt(v_u_129, v_u_129 + v130)
            local v136 = math.random() * 6
            v_u_133.At = v135
            v_u_133.Born = v131
            v_u_133.Ends = v132
            v_u_133.Seed = v136
            v_u_133.Model:PivotTo(v_u_133.At)
            for v137, v138 in v_u_17 do
                v_u_133.Holds[v137]:Place(v_u_133.At * v138.Tip, v_u_133.At * v138.Meets)
            end
            local v139 = v_u_19
            local v140 = {}
            local v141 = v_u_13.Height
            v140.At = v_u_129 + Vector3.new(0, v141, 0)
            v140.From = v131 + v_u_13.OpenTime
            v139[v_u_133] = v140
            if workspace:GetServerTimeNow() - v131 < 1 then
                v_u_11.Play("Prism.Plant", v_u_129)
                task.delay(v_u_13.OpenTime * 0.45, function()
                    -- upvalues: (ref) v_u_133, (copy) p_u_128, (ref) v_u_11, (copy) v_u_129
                    if v_u_133.Marker == p_u_128 then
                        v_u_11.Play("Prism.Rise", v_u_129)
                    end
                end)
            end
        end
    else
        return
    end
end
local function v_u_156() -- name: step
    -- upvalues: (copy) v_u_18, (copy) v_u_19, (copy) v_u_11, (copy) v_u_9, (copy) v_u_14, (copy) v_u_13, (copy) v_u_76, (copy) v_u_127
    local v143 = workspace:GetServerTimeNow()
    local v144 = workspace.CurrentCamera.CFrame.Position
    for _, v145 in v_u_18 do
        if not v145.Busy then
            continue
        end
        if (v145.Marker == nil and true or v145.Marker.Parent == nil) and not v145.Closing then
            v145.Closing = true
            local v146 = v145.Ends
            v145.Ends = math.min(v146, v143)
            v_u_19[v145] = nil
            v_u_11.Play("Prism.Fold", v145.At.Position)
        end
        if v145.Closing and v145.Ends + 0.5 < v143 then
            v145.Busy = false
            v145.Marker = nil
            v_u_19[v145] = nil
            if v145.HoldOn ~= 0 then
                v145.HoldOn = 0
                for _, v147 in v145.Holds do
                    v147:Show(0)
                end
            end
            if v145.Streaks then
                v_u_9.Glow(v145.Streaks, 0, 0, 0, 0)
            end
            v145.Model:PivotTo(v_u_14)
        else
            local v148 = (v143 - v145.Born) / v_u_13.OpenTime
            local v149 = math.clamp(v148, 0, 1)
            if v145.Closing then
                local v150 = (v143 - v145.Ends) / 0.5
                local v151 = 1 - math.clamp(v150, 0, 1)
                v149 = math.min(v149, v151)
            end
            local v152 = v145.Parts
            table.clear(v152)
            local v153 = v145.Frames
            table.clear(v153)
            if v149 < 1 or not v145.Settled then
                v_u_76(v145, v149)
                v145.Settled = v149 >= 1
            end
            if not v145.Settled or (v144 - v145.At.Position).Magnitude < 250 then
                v_u_127(v145, v149, v143)
            end
            local v154 = v149 >= 1 and 1 or 0
            if v154 ~= v145.HoldOn then
                v145.HoldOn = v154
                for _, v155 in v145.Holds do
                    v155:Show(v154)
                end
            end
            if #v145.Parts <= 0 then
                continue
            end
            workspace:BulkMoveTo(v145.Parts, v145.Frames, Enum.BulkMoveMode.FireCFrameChanged)
        end
    end
end
local v_u_157 = {}
local v_u_158 = 0
local function v_u_170() -- name: stepHeld
    -- upvalues: (copy) v_u_157, (ref) v_u_158, (copy) v_u_9, (copy) v_u_77
    if next(v_u_157) ~= nil and os.clock() - v_u_158 >= 0.05 then
        v_u_158 = os.clock()
        local v159 = workspace.CurrentCamera.CFrame.Position
        for v160, v161 in v_u_157 do
            if not v160:IsDescendantOf(workspace) then
                continue
            end
            local v162 = v160.Parent
            if v162 then
                v162 = v160.Parent:FindFirstChild("Base")
            end
            local v163 = (v160.Position - v159).Magnitude
            local v164 = v162 ~= nil and v162:IsA("BasePart")
            if v164 then
                if v162.Transparency < 1 and v162.LocalTransparencyModifier < 1 then
                    v164 = v163 < 60
                else
                    v164 = false
                end
            end
            local v165 = v_u_9.Glow
            local v166
            if v164 then
                if v163 < 8 then
                    local v167 = 2
                    local v168 = workspace:FindFirstChild("WormSwarm_Local")
                    if v168 then
                        v168 = v168:GetAttribute("Quality")
                    end
                    local v169 = type(v168) == "string" and v_u_77[v168] and 1 or 3
                    v166 = math.min(v167, v169)
                else
                    v166 = 1
                end
            else
                v166 = 0
            end
            v165(v161, v166, 0, v_u_158, v163)
        end
    end
end
local function v_u_172(p171) -- name: addHeld
    -- upvalues: (copy) v_u_157, (copy) v_u_9
    if p171:IsA("BasePart") then
        v_u_157[p171] = v_u_9.Find(p171, v_u_9.HeldScale)
    end
end
function v_u_16.Cross(p173, p174, p175) -- name: Cross
    -- upvalues: (copy) v_u_19, (copy) v_u_8, (copy) v_u_13
    if next(v_u_19) == nil then
        return nil, p174, p174
    end
    local v176, v177 = v_u_8.First(v_u_19, p173, p174, p175, v_u_13.HitRadius, workspace:GetServerTimeNow())
    if v176 == nil then
        return nil, p174, p174
    end
    local v178, v179 = v_u_8.Sides(p174, v_u_13.Angle)
    return p173 + p174 * v177, v178, v179
end
local v_u_180 = 0
local v_u_181 = 0
function v_u_16.Burst(p182, p183, p184, p185) -- name: Burst
    -- upvalues: (ref) v_u_181, (copy) v_u_15, (copy) v_u_10, (copy) v_u_19, (copy) v_u_13, (ref) v_u_180, (copy) v_u_11
    if (p182 - workspace.CurrentCamera.CFrame.Position).Magnitude <= 300 then
        v_u_181 = v_u_181 + 1
        for v186, v187 in { p183, p184, p185 } do
            local v188 = v_u_15[v186]
            v_u_10.Laser(v188[v_u_181 % #v188 + 1], p182, v187)
        end
        for v189, v190 in v_u_19 do
            if (v190.At - p182).Magnitude > v_u_13.HitRadius + 1 then
                continue
            end
            v189.FlashAt = os.clock()
        end
        local v191 = os.clock()
        if v191 - v_u_180 >= 0.06 then
            v_u_180 = v191
            local v192 = p184 - p182
            local v193 = v_u_10.Play
            local v194 = "PrismBurst"
            local v195
            if v192.Magnitude > 0.1 then
                v195 = CFrame.lookAt(p182, p184)
            else
                v195 = CFrame.new(p182)
            end
            v193(v194, v195)
            v_u_11.Play("Prism.Split", p182, 0.35, 1.2 + math.random() * 0.25)
        end
    end
end
function v_u_16.OnFx(p196, p197, _, _, _, _) -- name: OnFx
    -- upvalues: (copy) v_u_12, (copy) v_u_2, (copy) v_u_16
    if p196 == v_u_12.PrismUp then
        local v198 = v_u_2:GetPlayerByUserId(p197)
        if v198 and (v198 ~= v_u_2.LocalPlayer and v_u_16.Fired) then
            v_u_16.Fired:Fire(v198, "Prism")
        end
    end
end
function v_u_16.Init(p199) -- name: Init
    -- upvalues: (ref) v_u_20, (copy) v_u_34, (copy) v_u_15, (copy) v_u_10, (copy) v_u_1, (copy) v_u_9, (copy) v_u_172, (copy) v_u_157, (copy) v_u_7, (copy) v_u_16, (copy) v_u_3, (copy) v_u_142, (copy) v_u_4, (copy) v_u_156, (copy) v_u_170
    v_u_20 = Instance.new("Folder")
    v_u_20.Name = "Prism"
    v_u_20.Parent = p199
    v_u_34()
    v_u_34()
    v_u_34()
    for _, v200 in v_u_15 do
        for _, v201 in v200 do
            v_u_10.ReserveLaser(v201)
        end
    end
    v_u_1:GetInstanceAddedSignal(v_u_9.Tag):Connect(v_u_172)
    v_u_1:GetInstanceRemovedSignal(v_u_9.Tag):Connect(function(p202)
        -- upvalues: (ref) v_u_157
        v_u_157[p202] = nil
    end)
    for _, v203 in v_u_1:GetTagged(v_u_9.Tag) do
        if not v203:IsA("BasePart") then
            continue
        end
        v_u_157[v203] = v_u_9.Find(v203, v_u_9.HeldScale)
    end
    v_u_10.Reserve("PrismBurst", 4)
    v_u_7.PrismSplit.OnClientEvent:Connect(function(p204, p205, p206, p207)
        -- upvalues: (ref) v_u_16
        v_u_16.Burst(p204, p205, p206, p207)
    end)
    task.spawn(function()
        -- upvalues: (ref) v_u_3, (ref) v_u_142
        local v208 = v_u_3:WaitForChild("PrismFields")
        v208.ChildAdded:Connect(v_u_142)
        for _, v209 in v208:GetChildren() do
            v_u_142(v209)
        end
    end)
    local v_u_210 = (-1 / 0)
    v_u_4.RenderStepped:Connect(function()
        -- upvalues: (ref) v_u_156, (ref) v_u_170, (ref) v_u_210
        local v211 = v_u_156
        local v212, v213 = pcall(v211)
        if v212 then
            local v214 = v_u_170
            v212, v213 = pcall(v214)
        end
        if not v212 and os.clock() - v_u_210 > 10 then
            v_u_210 = os.clock()
            warn("PrismFx step failed: " .. tostring(v213))
        end
    end)
end
return v_u_16
