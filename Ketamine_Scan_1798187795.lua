local v1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v4 = v_u_2:WaitForChild("Services")
local v5 = require(v_u_2:WaitForChild("WormSwarm"):WaitForChild("Config"))
local v_u_6 = require(v_u_2:WaitForChild("WormSwarm"):WaitForChild("SpineMesh"))
local v_u_7 = require(script.Parent:WaitForChild("SpitterPackets"))
local v_u_8 = require(v4:WaitForChild("CombatService"):WaitForChild("VFX"))
local v_u_9 = require(v4:WaitForChild("CombatService"):WaitForChild("Puddles"))
local v_u_10 = require(v4:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_11 = require(v4:WaitForChild("ToolService"):WaitForChild("MoveSpeed"))
local v_u_12 = require(v4:WaitForChild("UIService"):WaitForChild("BossBar"))
local v_u_13 = require(v_u_2:WaitForChild("WormSwarm"):WaitForChild("CreatureLod"))
local v_u_14 = v5.Spitter
local v_u_15 = Color3.fromRGB(196, 232, 40)
local v_u_16 = CFrame.new(0, -5000, 0)
local v17 = {}
local v_u_18 = setmetatable({}, {
    ["__mode"] = "k"
})
local v_u_19 = v1.LocalPlayer
local v_u_20 = nil
local v_u_21 = nil
local v_u_22 = {}
local v_u_23 = {}
local v_u_24 = {}
local v_u_25 = {}
local v_u_26 = false
local function v_u_30() -- name: takeVisual
    -- upvalues: (copy) v_u_23, (copy) v_u_6, (ref) v_u_21, (ref) v_u_20, (copy) v_u_16, (copy) v_u_8
    local v27 = table.remove(v_u_23)
    if v27 then
        return v27
    end
    local v28 = v_u_6.new(v_u_21, v_u_20, {
        ["Spheres"] = 7,
        ["Radius"] = 0.7,
        ["Writhe"] = "^F(%d+)_(%d+)$",
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(236, 140, 150)
    })
    local v29 = Instance.new("Part")
    v29.Name = "SpitterMouth"
    v29.Anchored = true
    v29.CanCollide = false
    v29.CanQuery = false
    v29.CanTouch = false
    v29.CastShadow = false
    v29.Transparency = 1
    v29.Size = Vector3.new(0.2, 0.2, 0.2)
    v29.CFrame = v_u_16
    v29.Parent = v_u_20
    return {
        ["Mesh"] = nil,
        ["Anchor"] = nil,
        ["Charge"] = nil,
        ["Bar"] = nil,
        ["LungeAt"] = (-1 / 0),
        ["Hiss"] = nil,
        ["Rear"] = 1,
        ["Curl"] = 0.5,
        ["Mesh"] = v28,
        ["Anchor"] = v29,
        ["Charge"] = v_u_8.Attach("AcidCharge", v29)
    }
end
local function v_u_33(p31) -- name: giveVisual
    -- upvalues: (copy) v_u_16, (copy) v_u_12, (copy) v_u_23
    p31.Mesh:SetShown(false)
    p31.Charge:SetEnabled(false)
    p31.Anchor.CFrame = v_u_16
    if p31.Hiss then
        p31.Hiss:Stop(0.1)
        p31.Hiss = nil
    end
    if p31.Bar then
        v_u_12.Release(p31.Bar)
        p31.Bar = nil
    end
    local v32 = v_u_23
    table.insert(v32, p31)
end
local function v_u_37() -- name: takeGlob
    -- upvalues: (copy) v_u_24, (copy) v_u_16, (ref) v_u_20, (copy) v_u_15, (copy) v_u_8
    local v34 = table.remove(v_u_24)
    if v34 then
        v34.Part.Transparency = 0
        return v34
    end
    local v35 = Instance.new("Part")
    v35.Name = "AcidGlob"
    v35.Anchored = true
    v35.CanCollide = false
    v35.CanQuery = false
    v35.CanTouch = false
    v35.CastShadow = false
    v35.Transparency = 1
    v35.Size = Vector3.new(0.2, 0.2, 0.2)
    v35.CFrame = v_u_16
    v35.Parent = v_u_20
    v35.Size = Vector3.new(1, 1, 1)
    v35.Color = v_u_15
    v35.Material = Enum.Material.SmoothPlastic
    v35.Reflectance = 0.15
    v35.Transparency = 0
    local v36 = Instance.new("SpecialMesh")
    v36.MeshType = Enum.MeshType.Sphere
    v36.Scale = Vector3.new(1.6, 1.6, 1.6)
    v36.Parent = v35
    return {
        ["Part"] = v35,
        ["Mesh"] = v36,
        ["Trail"] = v_u_8.Attach("AcidTrail", v35)
    }
end
local function v_u_87(p38, p39, p40, p41, p42, p43, p44, p45) -- name: pose
    -- upvalues: (copy) v_u_6
    local v46 = p39:Cross(Vector3.new(0, 1, 0))
    local v47 = p43 * 1.3 + p44
    local v48 = math.sin(v47)
    local v49 = Vector3.new(0, 1, 0) * -p40
    local v50 = p38 + Vector3.new(0, 1, 0) * (p41 * 0.5 + 5.2) + p39 * (1.2 - p41 * 1.2 + p42 * 1.5) - Vector3.new(0, 1, 0) * (p42 * 0.6) + v46 * v48 * 0.35
    local v51 = p43 * 41
    local v52 = math.sin(v51)
    local v53 = p43 * 37
    local v54 = math.cos(v53)
    local v55 = v50 + Vector3.new(v52, v54, 0) * 0.07 * p41
    local v56 = p43 * 2.4 + p44
    local v57 = {}
    local v58 = v55 + Vector3.new(0, 1, 0) * math.sin(v56) * 0.12
    local v59 = p38 + Vector3.new(0, 3.4, 0) + p39 * (0.5 - p41 * 0.6 + p42 * 0.6)
    local v60 = p43 * 1.3 + p44 - 0.6
    local v61 = v59 + v46 * math.sin(v60) * 0.2
    local v62 = p38 + Vector3.new(0, 1.3, 0) - p39 * 0.5
    local v63 = p43 * 1.1 + p44
    local v64 = v62 + v46 * math.sin(v63) * 0.15
    local v65 = p38 + Vector3.new(0, 0.7, 0) - p39 * 2.3
    local v66 = p43 * 1 + p44 - 1
    local v67 = v65 + v46 * math.sin(v66) * 0.3
    local v68 = p38 + Vector3.new(0, 0.7, 0) - p39 * 6.5
    local v69 = p43 * 0.9 + p44 - 2
    __set_list(v57, 1, {v58, v61, v64, v67, v68 + v46 * math.sin(v69) * 0.6})
    local v70 = {}
    local v71 = p38 + Vector3.new(0, 1.1, 0) + p39 * 2.2
    local v72 = p43 * 9 - 0
    local v73 = v71 + v46 * math.sin(v72) * 0.35 * 0.6
    local v74 = p38 + Vector3.new(0, 0.75, 0) + p39 * 0.2
    local v75 = p43 * 9 - 1.3
    local v76 = v74 + v46 * math.sin(v75) * 0.53
    local v77 = p38 + Vector3.new(0, 0.7, 0) - p39 * 2
    local v78 = p43 * 9 - 2.6
    local v79 = v77 + v46 * math.sin(v78) * 0.71
    local v80 = p38 + Vector3.new(0, 0.7, 0) - p39 * 4.3
    local v81 = p43 * 9 - 3.9000000000000004
    local v82 = v80 + v46 * math.sin(v81) * 0.89
    local v83 = p38 + Vector3.new(0, 0.7, 0) - p39 * 7
    local v84 = p43 * 9 - 5.2
    __set_list(v70, 1, {v73, v76, v79, v82, v83 + v46 * math.sin(v84) * 1.0699999999999998})
    local v85 = table.create(5)
    for v86 = 1, 5 do
        v85[v86] = v70[v86]:Lerp(v57[v86], p45) + v49
    end
    return v_u_6.Resample(v85, 1.4, 7)
end
local function v_u_147(p88) -- name: step
    -- upvalues: (copy) v_u_13, (copy) v_u_22, (copy) v_u_33, (copy) v_u_18, (copy) v_u_10, (copy) v_u_14, (copy) v_u_87, (copy) v_u_12, (copy) v_u_25, (copy) v_u_16, (copy) v_u_24, (copy) v_u_19, (ref) v_u_26, (copy) v_u_11
    local v89 = workspace:GetServerTimeNow()
    local v90 = os.clock()
    v_u_13.BeginFrame()
    for v91, v92 in v_u_22 do
        if v91.Parent == nil then
            v_u_22[v91] = nil
            v_u_33(v92)
        else
            local v93 = v91:GetAttribute("State")
            local v94 = v91:GetAttribute("Since") or v89
            local v95 = v89 - v94
            if v93 == "Emerging" and v_u_18[v91] ~= v94 then
                v_u_18[v91] = v94
                v_u_10.Play("Spitter.Emerge", v91.Position)
            end
            if v93 == "Dead" then
                v92.Mesh:SetShown(false)
                v92.Charge:SetEnabled(false)
                if not v92.Bar then
                    continue
                end
                v92.Bar:SetShown(false)
            else
                local v96 = v91.CFrame
                local v97 = v96.Position - Vector3.new(0, 1, 0) * (v91.Size.Y / 2)
                local v98 = v96.LookVector.X
                local v99 = v96.LookVector.Z
                local v100 = Vector3.new(v98, 0, v99)
                local v101 = v100.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or v100.Unit
                local v102 = 0
                if v93 == "Emerging" then
                    local v103 = v95 / v_u_14.EmergeTime
                    v102 = (1 - math.clamp(v103, 0, 1)) * 10
                elseif v93 == "Burrowing" then
                    local v104 = v95 / v_u_14.BurrowTime
                    v102 = math.clamp(v104, 0, 1) * 10
                end
                local v105
                if v93 == "WindUp" then
                    local v106 = v95 / v_u_14.WindUp
                    v105 = math.clamp(v106, 0, 1)
                else
                    v105 = 0
                end
                local v107 = v90 - v92.LungeAt
                local v108
                if v107 < 0.35 then
                    local v109 = v107 / 0.35
                    local v110 = math.clamp(v109, 0, 1) * 3.141592653589793
                    v108 = math.sin(v110)
                else
                    v108 = 0
                end
                local v111 = v93 == "Fleeing" and 0 or 1
                local v112 = v92.Rear
                local v113 = v111 - v92.Rear
                local v114 = math.min(p88, 0.1) * (v111 < v92.Rear and 9 or 5)
                v92.Rear = v112 + v113 * math.min(1, v114)
                local v115
                if v93 == "WindUp" then
                    v115 = -1
                elseif v107 < 0.3 then
                    v115 = 1
                else
                    local v116 = v90 * 2.4
                    v115 = math.sin(v116) * 0.3 + 0.3
                end
                local v117 = v92.Curl
                local v118 = v115 - v92.Curl
                local v119 = math.min(p88, 0.1) * (v92.Curl < v115 and 25 or 6)
                v92.Curl = v117 + v118 * math.min(1, v119)
                v92.Mesh.Curl = v92.Curl
                v92.Mesh.WritheAmp = v93 == "WindUp" and 1.8 or (v93 == "Fleeing" and 1.4 or 1)
                local v120 = v_u_13.Due(v92, v97, 8, p88, v92.Pts == nil and true or v93 ~= v92.LodState)
                local v121 = v92.Pts
                if v120 then
                    v92.LodState = v93
                    v121 = v_u_87(v97, v101, v102, v105, v108, v90, v91:GetAttribute("Phase") or 0, v92.Rear)
                    v92.Pts = v121
                    v92.Mesh:Place(v121)
                end
                v92.Mesh:SetShown(true)
                local v122 = v121[1] + (v121[1] - v121[2]).Unit * 0.6
                v92.Anchor.CFrame = CFrame.new(v122)
                local v123 = v93 == "WindUp"
                v92.Charge:SetEnabled(v123)
                if v123 and (v92.Hiss == nil and v_u_10.Has("Flame.Hiss")) then
                    v92.Hiss = v_u_10.Loop("Flame.Hiss", v92.Anchor)
                    v92.Hiss:SetPitch(1.5)
                elseif not v123 and v92.Hiss then
                    v92.Hiss:Stop(0.15)
                    v92.Hiss = nil
                end
                local v124 = v92.Bar
                if v124 == nil then
                    v124 = v_u_12.Acquire("Spitter")
                    v92.Bar = v124
                    v92.BarHp = nil
                    v92.BarMax = nil
                end
                local v125 = v91:GetAttribute("Health")
                local v126 = v91:GetAttribute("MaxHealth")
                local v127 = v102 < 3
                v124:SetShown(v127)
                if not v127 or (typeof(v125) ~= "number" or (typeof(v126) ~= "number" or v126 <= 0)) then
                    continue
                end
                v124:SetPosition(v97 + Vector3.new(0, 1, 0) * (v92.Rear * 5.2 + 3))
                if v125 == v92.BarHp and v126 == v92.BarMax then
                    continue
                end
                v92.BarHp = v125
                v92.BarMax = v126
                v124:Set(v125 / v126, ("%d / %d"):format(math.ceil(v125), v126), "")
            end
        end
    end
    local v128 = math.min(p88, 0.1)
    for v129, v130 in v_u_25 do
        v130.Age = v130.Age + v128
        local v131 = v130.Vel
        local v132 = v_u_14.Gravity * v128
        local v133 = v131 - Vector3.new(0, v132, 0)
        local v134 = (v130.Vel + v133) * 0.5 * v128
        v130.Pos = v130.Pos + v134
        v130.Vel = v133
        local v135 = v130.Vel.Magnitude <= 0.001 and Vector3.new(0, 1, 0) or v130.Vel.Unit
        local v136 = v130.Age * 18
        local v137 = math.sin(v136) * 0.12
        local v138 = v130.Glob.Mesh
        local v139 = (0.9 - v137) * 1.6
        local v140 = (v137 + 0.9) * 1.6
        local v141 = (v137 + 1.3) * 1.6
        v138.Scale = Vector3.new(v139, v140, v141)
        v130.Glob.Part.CFrame = CFrame.lookAt(v130.Pos, v130.Pos + v135)
        v130.Glob.Trail:Travel(v134.Magnitude)
        if v130.Age <= 8 and workspace:GetAttribute("RoundState") ~= "Over" then
            continue
        end
        v_u_25[v129] = nil
        local v_u_142 = v130.Glob
        v_u_142.Part.Transparency = 1
        v_u_142.Trail:SetEnabled(false)
        task.delay(1, function()
            -- upvalues: (copy) v_u_142, (ref) v_u_16, (ref) v_u_24
            v_u_142.Part.CFrame = v_u_16
            local v143 = v_u_24
            local v144 = v_u_142
            table.insert(v143, v144)
        end)
    end
    local v145 = v_u_19:GetAttribute("AcidUntil")
    local v146
    if typeof(v145) == "number" then
        v146 = v89 < v145
    else
        v146 = false
    end
    if v146 ~= v_u_26 then
        v_u_26 = v146
        if v146 then
            v_u_11.Set("Acid", v_u_14.PuddleSlow)
            return
        end
        v_u_11.Clear("Acid")
    end
end
function v17.Init() -- name: Init
    -- upvalues: (ref) v_u_20, (copy) v_u_2, (ref) v_u_21, (copy) v_u_33, (copy) v_u_30, (copy) v_u_37, (copy) v_u_16, (copy) v_u_24, (copy) v_u_22, (copy) v_u_13, (copy) v_u_7, (copy) v_u_25, (copy) v_u_8, (copy) v_u_10, (copy) v_u_9, (copy) v_u_3, (copy) v_u_147
    v_u_20 = Instance.new("Folder")
    v_u_20.Name = "Spitters_Local"
    v_u_20.Parent = workspace
    local v148 = v_u_2:WaitForChild("Assets"):FindFirstChild("Spitter")
    if v148 then
        if not v148:IsA("MeshPart") then
            v148 = v148:FindFirstChildWhichIsA("MeshPart", true)
        end
        v_u_21 = v148
    end
    if v_u_21 then
        v_u_33((v_u_30()))
        local v_u_149 = v_u_37()
        v_u_149.Part.Transparency = 1
        v_u_149.Trail:SetEnabled(false)
        task.delay(1, function()
            -- upvalues: (copy) v_u_149, (ref) v_u_16, (ref) v_u_24
            v_u_149.Part.CFrame = v_u_16
            local v150 = v_u_24
            local v151 = v_u_149
            table.insert(v150, v151)
        end)
        v_u_33((v_u_30()))
        local v_u_152 = v_u_37()
        v_u_152.Part.Transparency = 1
        v_u_152.Trail:SetEnabled(false)
        task.delay(1, function()
            -- upvalues: (copy) v_u_152, (ref) v_u_16, (ref) v_u_24
            v_u_152.Part.CFrame = v_u_16
            local v153 = v_u_24
            local v154 = v_u_152
            table.insert(v153, v154)
        end)
    end
    task.spawn(function()
        -- upvalues: (ref) v_u_22, (ref) v_u_30, (ref) v_u_13
        local v155 = workspace:WaitForChild("Spitters")
        v155.ChildAdded:Connect(function(p156)
            -- upvalues: (ref) v_u_22, (ref) v_u_30, (ref) v_u_13
            if p156:IsA("BasePart") and v_u_22[p156] == nil then
                p156:SetAttribute("Phase", math.random() * 6.28)
                local v157 = v_u_30()
                if v157 then
                    v157.LodState = nil
                    v157.Pts = nil
                    v_u_13.Reset(v157)
                end
                v_u_22[p156] = v157
            end
        end)
        for _, v158 in v155:GetChildren() do
            if not v158:IsA("BasePart") or v_u_22[v158] ~= nil then
                continue
            end
            v158:SetAttribute("Phase", math.random() * 6.28)
            local v159 = v_u_30()
            if v159 then
                v159.LodState = nil
                v159.Pts = nil
                v_u_13.Reset(v159)
            end
            v_u_22[v158] = v159
        end
    end)
    v_u_7.Spit.OnClientEvent:Connect(function(p160, p161, p162)
        -- upvalues: (ref) v_u_22, (ref) v_u_37, (ref) v_u_25, (ref) v_u_8, (ref) v_u_10
        for v163, v164 in v_u_22 do
            if (v163.Position - p161).Magnitude >= 10 then
                continue
            end
            v164.LungeAt = os.clock()
        end
        local v165 = v_u_37()
        v165.Part.CFrame = CFrame.new(p161)
        v165.Trail:SetEnabled(true)
        v_u_25[p160] = {
            ["Glob"] = nil,
            ["Pos"] = nil,
            ["Vel"] = nil,
            ["Age"] = 0,
            ["Glob"] = v165,
            ["Pos"] = p161,
            ["Vel"] = p162
        }
        v_u_8.Play("AcidLaunch", CFrame.lookAt(p161, p161 + p162), {
            ["Scale"] = 1
        })
        v_u_10.Play("GL.Fire", p161, 0.9, 1.15)
        v_u_10.Play("Worm.Hit", p161, 1, 0.85)
    end)
    v_u_7.Splash.OnClientEvent:Connect(function(p166, p167)
        -- upvalues: (ref) v_u_25, (ref) v_u_16, (ref) v_u_24, (ref) v_u_8, (ref) v_u_9, (ref) v_u_10
        local v168 = v_u_25[p166]
        if v168 then
            v_u_25[p166] = nil
            local v_u_169 = v168.Glob
            v_u_169.Part.Transparency = 1
            v_u_169.Trail:SetEnabled(false)
            task.delay(1, function()
                -- upvalues: (copy) v_u_169, (ref) v_u_16, (ref) v_u_24
                v_u_169.Part.CFrame = v_u_16
                local v170 = v_u_24
                local v171 = v_u_169
                table.insert(v170, v171)
            end)
        end
        v_u_8.Play("AcidSplash", v_u_9.GroundFrame(p167), {
            ["Scale"] = 1
        })
        v_u_10.Play("Ball.Burst", p167, 0.6, 1.35)
    end)
    v_u_7.Puddle.OnClientEvent:Connect(function(p172, p173, p174)
        -- upvalues: (ref) v_u_9
        v_u_9.Spawn("Acid", p172, p173, p174)
    end)
    v_u_7.Popped.OnClientEvent:Connect(function(p175)
        -- upvalues: (ref) v_u_8, (ref) v_u_10
        v_u_8.Play("SpitterPop", CFrame.new(p175), {
            ["Scale"] = 1
        })
        v_u_10.Play("Ball.Burst", p175, 1, 1.1)
        v_u_10.Play("Worm.Death", p175, 1, 0.8)
    end)
    v_u_3.RenderStepped:Connect(v_u_147)
end
return v17
