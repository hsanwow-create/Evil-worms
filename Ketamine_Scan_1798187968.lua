local v1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("ContentProvider")
local v5 = v_u_2:WaitForChild("Services")
local v_u_6 = require(script.Parent:WaitForChild("BossPackets"))
local v_u_7 = require(script.Parent:WaitForChild("BossShape"))
local v_u_8 = require(script.Parent:WaitForChild("BossSockets"))
local v_u_9 = require(script.Parent:WaitForChild("BossConfig"))
local v_u_10 = require(v5:WaitForChild("CombatService"):WaitForChild("VFX"))
local v_u_11 = require(v5:WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_12 = require(v5:WaitForChild("ToolService"):WaitForChild("MoveSpeed"))
local v_u_13 = require(v5:WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_14 = require(v5:WaitForChild("UIService"):WaitForChild("BossBar"))
local v_u_15 = require(script.Parent:WaitForChild("BossFx"))
local v_u_16 = require(script.Parent:WaitForChild("BossShed"))
local v_u_17 = require(script.Parent:WaitForChild("WebDrape"))
local v_u_18 = require(v_u_2:WaitForChild("WormSwarm"):WaitForChild("BenchHooks"))
local v_u_19 = CFrame.new(0, -10000, 0)
local v_u_20 = v_u_9.Sac
local v_u_21 = v_u_9.Queen
local v_u_22 = v_u_6.ImpactKind
local v_u_23 = v_u_9.DeathPopsPerFrame
local v_u_24 = Color3.fromRGB(255, 70, 48)
local v_u_25 = Color3.fromRGB(255, 150, 70)
local v_u_26 = Color3.new(0, 0, 0)
local v_u_27 = v1.LocalPlayer
local v_u_28 = Random.new()
local v_u_29 = RaycastParams.new()
v_u_29.FilterType = Enum.RaycastFilterType.Include
v_u_29.RespectCanCollide = true
local v_u_30 = {}
local v_u_31 = {}
local v_u_32 = {
    "Coxa",
    "Trochanter",
    "Femur",
    "Patella",
    "Tibia",
    "Metatarsus",
    "Tarsus"
}
local v_u_33 = {
    ["CoxaYaw"] = { -10, 10 },
    ["Coxa"] = { 0, 15 },
    ["Trochanter"] = { -20, 30 },
    ["Femur"] = { -20, 30 },
    ["Patella"] = { -45, 50 },
    ["Tibia"] = { -65, 30 },
    ["Metatarsus"] = { -90, 30 },
    ["Tarsus"] = { -90, 50 }
}
local v_u_34 = nil
local v_u_35 = {}
local v_u_36 = {}
local v_u_37 = 0
local v_u_38 = 0
local v_u_39 = {
    0,
    0,
    28,
    40,
    20,
    10,
    0
}
local v_u_40 = {
    0,
    0,
    30,
    15,
    -20,
    -70,
    -20
}
local v_u_41 = {}
local v_u_42 = 1
local v_u_43 = {}
local v_u_44 = false
local v_u_45 = (-1 / 0)
local v_u_46 = nil
local v_u_47 = nil
local v_u_48 = {}
local v_u_49 = {}
local v_u_50 = {}
local v_u_51 = nil
local v_u_52 = nil
local v_u_53 = false
local v_u_54 = nil
local v_u_55 = nil
local v_u_56 = {}
for v57 = 1, #v_u_7.LEG_IDS do
    v_u_30[v57] = {
        ["Foot"] = Vector3.new(0, 0, 0),
        ["From"] = Vector3.new(0, 0, 0),
        ["To"] = Vector3.new(0, 0, 0),
        ["T0"] = 0,
        ["Dur"] = 0,
        ["Stepping"] = false,
        ["Planted"] = false,
        ["Heard"] = (-1 / 0)
    }
end
local function v_u_62(p58, p59, ...) -- name: guard
    -- upvalues: (ref) v_u_45
    local v60, v61 = pcall(p59, ...)
    if not v60 and os.clock() - v_u_45 > 10 then
        v_u_45 = os.clock()
        warn("BossController " .. p58 .. ": " .. tostring(v61))
    end
end
local function v_u_75(p63, p64, p65, p66) -- name: ground
    -- upvalues: (ref) v_u_52, (ref) v_u_53, (ref) v_u_54, (copy) v_u_29
    local v67 = workspace:FindFirstChild("Map")
    if v67 ~= v_u_52 or not v_u_53 then
        v_u_53 = true
        v_u_52 = v67
        local v68
        if v67 then
            v68 = v67:FindFirstChild("Border")
        else
            v68 = nil
        end
        v_u_54 = v68
        local v69 = v_u_29
        local v70
        if v67 then
            v70 = { workspace.Terrain, v67 }
        else
            v70 = { workspace.Terrain }
        end
        v69.FilterDescendantsInstances = v70
    end
    local v71 = Vector3.new(p63, p65, p64)
    for _ = 1, 4 do
        local v72 = workspace
        local v73 = -p66
        local v74 = v72:Raycast(v71, Vector3.new(0, v73, 0), v_u_29)
        if v74 == nil then
            return nil, nil
        end
        if not (v_u_54 and v74.Instance:IsDescendantOf(v_u_54)) then
            return v74.Position, v74.Normal
        end
        p66 = p66 - (v71.Y - v74.Position.Y + 0.05)
        v71 = v74.Position - Vector3.new(0, 0.05, 0)
        if p66 > 0 then
            continue
        end
        return nil, nil
    end
    return nil, nil
end
local function v_u_83(p76, p77) -- name: groundFrame
    -- upvalues: (copy) v_u_75
    local v78, v79 = v_u_75(p76.X, p76.Z, p76.Y + (p77 or 12), 40)
    local v80 = not v79 and Vector3.new(0, 1, 0) or (v79 + Vector3.new(0, 0.5, 0)).Unit
    local v81 = v80:Cross(Vector3.new(0, 0, 1))
    local v82 = v81.Magnitude <= 0.001 and Vector3.new(1, 0, 0) or v81.Unit
    return CFrame.fromMatrix(v78 or p76, v82, v80)
end
local function v_u_86(p84) -- name: restInPart
    local v85 = CFrame.identity
    while p84 and p84:IsA("Bone") do
        v85 = p84.CFrame * v85
        p84 = p84.Parent
    end
    return v85
end
local function v_u_92(p87, p88, p89) -- name: circle
    local v90 = Instance.new("Frame")
    v90.Name = p87
    v90.AnchorPoint = Vector2.new(0.5, 0.5)
    v90.Position = UDim2.fromScale(0.5, 0.5)
    v90.BorderSizePixel = 0
    v90.BackgroundTransparency = 1
    v90.ZIndex = p89
    local v91 = Instance.new("UICorner")
    v91.CornerRadius = UDim.new(0.5, 0)
    v91.Parent = v90
    v90.Parent = p88
    return v90
end
local function v_u_112(p93, p94, p95, p96) -- name: makeMark
    -- upvalues: (copy) v_u_19, (ref) v_u_55, (copy) v_u_92, (copy) v_u_26, (copy) v_u_43
    local v97 = Instance.new("Part")
    v97.Name = "BossMark_" .. p93
    local v98 = p94 + 2
    local v99 = p94 + 2
    v97.Size = Vector3.new(v98, 0.05, v99)
    v97.Transparency = 1
    v97.Anchored = true
    v97.CanCollide = false
    v97.CanQuery = false
    v97.CanTouch = false
    v97.CastShadow = false
    v97.CFrame = v_u_19
    v97.Parent = v_u_55
    local v100 = Instance.new("SurfaceGui")
    v100.Face = Enum.NormalId.Top
    v100.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    v100.PixelsPerStud = 10
    v100.LightInfluence = 0
    v100.Brightness = 1.6
    v100.ClipsDescendants = false
    v100.Adornee = v97
    v100.Enabled = false
    v100.Parent = v97
    local v101 = v_u_92("Fill", v100, 1)
    v101.Size = UDim2.fromOffset(p94 * 10, p94 * 10)
    v101.BackgroundColor3 = p95
    v101.BackgroundTransparency = 0.8
    local v102 = v_u_92("Grow", v100, 2)
    v102.Size = UDim2.fromOffset(0, 0)
    v102.BackgroundColor3 = p95
    v102.BackgroundTransparency = 0.6
    local v103 = v_u_92("Rim", v100, 3)
    v103.Size = UDim2.fromOffset((p94 + 0.8) * 10, (p94 + 0.8) * 10)
    local v104 = Instance.new("UIStroke")
    v104.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    v104.Thickness = 8
    v104.Color = v_u_26
    v104.Transparency = 0.6
    v104.Parent = v103
    local v105 = v_u_92("Ring", v100, 4)
    v105.Size = UDim2.fromOffset((p94 - 0.8) * 10, (p94 - 0.8) * 10)
    local v106 = Instance.new("UIStroke")
    v106.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    v106.Thickness = 8
    v106.Color = p95
    v106.Parent = v105
    local v107
    if p96 then
        local v108 = Instance.new("Attachment")
        v108.Parent = v97
        local v109 = Instance.new("Attachment")
        v109.Position = Vector3.new(0, 90, 0)
        v109.Parent = v97
        v107 = Instance.new("Beam")
        v107.Texture = "rbxassetid://2382169232"
        v107.TextureMode = Enum.TextureMode.Stretch
        v107.FaceCamera = true
        v107.Segments = 1
        v107.Width0 = 2.2
        v107.Width1 = 0.6
        v107.LightEmission = 0.6
        v107.LightInfluence = 0
        v107.Brightness = 1.4
        v107.Color = ColorSequence.new(p95)
        v107.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(1, 1) })
        v107.Attachment0 = v108
        v107.Attachment1 = v109
        v107.Enabled = false
        v107.Parent = v97
    else
        v107 = nil
    end
    local v110 = {
        ["Kind"] = nil,
        ["Part"] = nil,
        ["Gui"] = nil,
        ["Fill"] = nil,
        ["Grow"] = nil,
        ["Stroke"] = nil,
        ["Beam"] = nil,
        ["Diameter"] = nil,
        ["Used"] = false,
        ["Kind"] = p93,
        ["Part"] = v97,
        ["Gui"] = v100,
        ["Fill"] = v101,
        ["Grow"] = v102,
        ["Stroke"] = v106,
        ["Beam"] = v107,
        ["Diameter"] = p94
    }
    local v111 = v_u_43
    table.insert(v111, v110)
    return v110
end
local function v_u_116(p113) -- name: takeMark
    -- upvalues: (copy) v_u_43, (copy) v_u_112, (copy) v_u_9, (copy) v_u_24, (copy) v_u_21, (copy) v_u_25, (copy) v_u_20
    for _, v114 in v_u_43 do
        if v114.Used or v114.Kind ~= p113 then
            continue
        end
        v114.Used = true
        return v114
    end
    local v115
    if p113 == "Stab" then
        v115 = v_u_112("Stab", v_u_9.Stab.Radius * 2, v_u_24, false)
    elseif p113 == "Queen" then
        v115 = v_u_112("Queen", v_u_21.ImpactRadius * 2, v_u_25, true)
    else
        v115 = v_u_112("Sac", v_u_20.ImpactRadius * 2, v_u_25, true)
    end
    v115.Used = true
    return v115
end
local function v_u_125() -- name: buildChunks
    -- upvalues: (copy) v_u_56, (ref) v_u_34, (copy) v_u_19, (ref) v_u_55
    for _, v117 in v_u_56 do
        v117.Part:Destroy()
    end
    local v118 = v_u_56
    table.clear(v118)
    local v119
    if v_u_34 then
        v119 = v_u_34:FindFirstChild("PlateChunks")
    else
        v119 = nil
    end
    if v119 ~= nil then
        for _, v120 in v119:GetChildren() do
            if not v120:IsA("MeshPart") then
                continue
            end
            for _ = 1, 2 do
                local v121 = v120:Clone()
                v121.Anchored = true
                v121.CanCollide = false
                v121.CanQuery = false
                v121.CanTouch = false
                v121.Size = v120.Size * 1.6
                v121.CFrame = v_u_19
                local v122 = v121.Transparency
                v121.Transparency = 1
                v121.Parent = v_u_55
                local v123 = v_u_56
                local v124 = {
                    ["Part"] = nil,
                    ["Alpha"] = nil,
                    ["Used"] = false,
                    ["Pos"] = Vector3.new(0, 0, 0),
                    ["Vel"] = Vector3.new(0, 0, 0),
                    ["Rot"] = nil,
                    ["Axis"] = Vector3.new(0, 1, 0),
                    ["Spin"] = 0,
                    ["Floor"] = 0,
                    ["Age"] = 0,
                    ["Bounced"] = false,
                    ["Part"] = v121,
                    ["Alpha"] = v122,
                    ["Rot"] = CFrame.identity
                }
                table.insert(v123, v124)
            end
        end
    end
end
local function v_u_146(p126, p127) -- name: throwChunks
    -- upvalues: (copy) v_u_56, (copy) v_u_28, (copy) v_u_75
    local v128 = #v_u_56
    if v128 ~= 0 then
        local v129 = v_u_28:NextInteger(1, v128)
        local v130 = 0
        for v131 = 0, v128 - 1 do
            local v132 = v_u_56[(v129 + v131 - 1) % v128 + 1]
            if v132.Used then
                continue
            end
            v132.Used = true
            v132.Age = 0
            v132.Bounced = false
            v132.Pos = p126
            local v133 = v_u_28:NextNumber(0, 6.283185307179586)
            local v134 = math.cos(v133) * v_u_28:NextNumber(10, 22)
            local v135 = v_u_28:NextNumber(14, 28)
            local v136 = math.sin(v133) * v_u_28:NextNumber(10, 22)
            v132.Vel = Vector3.new(v134, v135, v136)
            v132.Rot = CFrame.Angles(v_u_28:NextNumber(0, 6.28), v_u_28:NextNumber(0, 6.28), 0)
            local v137 = v_u_28:NextNumber(-1, 1)
            local v138 = v_u_28:NextNumber(-1, 1)
            local v139 = v_u_28
            local v140 = Vector3.new(v137, v138, v139:NextNumber(-1, 1))
            v132.Axis = v140.Magnitude <= 0.001 and Vector3.new(0, 1, 0) or v140.Unit
            v132.Spin = v_u_28:NextNumber(3, 8)
            local v141 = v132.Vel.X
            local v142 = v132.Vel.Z
            local v143 = p126 + Vector3.new(v141, 0, v142) * 1.6
            local v144 = v_u_75(v143.X, v143.Z, p126.Y + 20, 200)
            local v145
            if v144 then
                v145 = v144.Y
            else
                v145 = p126.Y - 40
            end
            v132.Floor = v145
            v132.Part.Transparency = v132.Alpha
            v130 = v130 + 1
            if p127 > v130 then
                continue
            end
            return
        end
    end
end
local function v_u_162(p147) -- name: stepChunks
    -- upvalues: (copy) v_u_56, (copy) v_u_19
    local v148 = workspace.Gravity * 0.6
    for _, v149 in v_u_56 do
        if not v149.Used then
            continue
        end
        v149.Age = v149.Age + p147
        v149.Vel = v149.Vel - Vector3.new(0, 1, 0) * (v148 * p147)
        local v150 = v149.Pos + v149.Vel * p147
        if v150.Y < v149.Floor + 0.5 then
            local v151 = v150.X
            local v152 = v149.Floor + 0.5
            local v153 = v150.Z
            v150 = Vector3.new(v151, v152, v153)
            if v149.Bounced then
                v149.Vel = Vector3.new(0, 0, 0)
                v149.Spin = 0
            else
                v149.Bounced = true
                local v154 = v149.Vel.X * 0.35
                local v155 = v149.Vel.Y
                local v156 = math.abs(v155) * 0.25
                local v157 = v149.Vel.Z * 0.35
                v149.Vel = Vector3.new(v154, v156, v157)
                v149.Spin = v149.Spin * 0.4
            end
        end
        v149.Pos = v150
        if v149.Spin > 0 then
            v149.Rot = v149.Rot * CFrame.fromAxisAngle(v149.Axis, v149.Spin * p147)
        end
        v149.Part.CFrame = CFrame.new(v150) * v149.Rot
        if v149.Age > 3.8 then
            local v158 = v149.Part
            local v159 = v149.Alpha
            local v160 = 1 - v149.Alpha
            local v161 = (v149.Age - 3.8) / 1.2
            v158.Transparency = v159 + v160 * math.clamp(v161, 0, 1)
        end
        if v149.Age < 5 then
            continue
        end
        v149.Used = false
        v149.Part.Transparency = 1
        v149.Part.CFrame = v_u_19
    end
end
local v_u_163 = Color3.new(0.62, 0.67, 0.76)
local v_u_164 = {
    [Enum.Material.Snow] = true,
    [Enum.Material.Glacier] = true,
    [Enum.Material.Ice] = true
}
local v_u_165 = RaycastParams.new()
v_u_165.FilterType = Enum.RaycastFilterType.Include
v_u_165.RespectCanCollide = true
v_u_165.IgnoreWater = false
local v_u_166 = nil
local v_u_167 = false
local function v_u_175() -- name: makeWeb
    -- upvalues: (ref) v_u_34, (ref) v_u_167, (copy) v_u_19, (ref) v_u_55, (copy) v_u_17, (copy) v_u_35
    local v168 = v_u_34
    if v168 then
        v168 = v_u_34:FindFirstChild("WebPatch")
    end
    if v168 == nil then
        if not v_u_167 then
            v_u_167 = true
            warn("BossController: BossAssets.WebPatch missing: no web patch drawn")
        end
        return nil
    end
    local v169 = v168:Clone()
    for _, v170 in v169:GetDescendants() do
        if not (v170:IsA("AnimationController") or v170:IsA("Animator")) then
            continue
        end
        v170:Destroy()
    end
    local v171 = nil
    for _, v172 in v169:GetDescendants() do
        if not v172:IsA("BasePart") then
            continue
        end
        v172.Anchored = true
        v172.CanCollide = false
        v172.CanQuery = false
        v172.CanTouch = false
        v172.CastShadow = false
        v172.Transparency = 1
        if not v172:IsA("MeshPart") or v171 ~= nil then
            continue
        end
        v171 = v172
    end
    if v171 == nil then
        v169:Destroy()
        return nil
    end
    v171.CFrame = v_u_19
    v169.Parent = v_u_55
    local v173 = {
        ["Model"] = nil,
        ["Part"] = nil,
        ["Look"] = nil,
        ["Drape"] = nil,
        ["Used"] = false,
        ["Base"] = nil,
        ["Start"] = 0,
        ["Ends"] = 0,
        ["Model"] = v169,
        ["Part"] = v171,
        ["Look"] = v171:FindFirstChildWhichIsA("SurfaceAppearance"),
        ["Drape"] = v_u_17.Prepare(v171),
        ["Base"] = v_u_19
    }
    local v174 = v_u_35
    table.insert(v174, v173)
    return v173
end
local function v_u_186(p176, _, p177) -- name: showWeb
    -- upvalues: (ref) v_u_166, (copy) v_u_165, (copy) v_u_35, (copy) v_u_175, (copy) v_u_17, (copy) v_u_164, (copy) v_u_163
    local v178 = workspace:FindFirstChild("Map")
    if v178 ~= v_u_166 then
        v_u_166 = v178
        local v179 = v_u_165
        local v180
        if v178 then
            v180 = { workspace.Terrain, v178 }
        else
            v180 = { workspace.Terrain }
        end
        v179.FilterDescendantsInstances = v180
    end
    for _, v182 in v_u_35 do
        if v182.Used then
            continue
        end
        v182.Used = true
    end
    local v182 = v_u_175()
    if v182 then
        v182.Used = true
    end
    if v182 ~= nil then
        v182.Base = v_u_17.Place(v182.Drape, p176, math.random() * 3.141592653589793 * 2, v_u_165).Base
        local v183 = v182.Look
        if v183 then
            local v184 = workspace:Raycast(p176 + Vector3.new(0, 6, 0), Vector3.new(0, -20, 0), v_u_165)
            local v185
            if v184 and v_u_164[v184.Material] then
                v185 = v_u_163
            else
                v185 = Color3.new(1, 1, 1)
            end
            v183.Color = v185
        end
        v182.Start = os.clock()
        v182.Ends = v182.Start + math.max(p177, 0.5)
        v182.Part.CFrame = v182.Base * CFrame.new(0, -0, 0) * CFrame.new(-v182.Drape.Hub)
        v182.Part.Transparency = 0.02
    end
end
local function v_u_191() -- name: stepWebs
    -- upvalues: (copy) v_u_35, (copy) v_u_19, (copy) v_u_17
    local v187 = os.clock()
    for _, v188 in v_u_35 do
        if not v188.Used then
            continue
        end
        if v188.Ends <= v187 then
            v188.Used = false
            v188.Part.Transparency = 1
            v188.Part.CFrame = v_u_19
            v_u_17.Reset(v188.Drape)
        else
            if v188.Ends - 1.5 >= v187 then
                continue
            end
            local v189 = (v187 - (v188.Ends - 1.5)) / 1.5
            local v190 = 0.25 * v189
            v188.Part.CFrame = v188.Base * CFrame.new(0, -v190, 0) * CFrame.new(-v188.Drape.Hub)
            v188.Part.Transparency = v189 * 0.98 + 0.02
        end
    end
end
local function v_u_199() -- name: takeGlob
    -- upvalues: (copy) v_u_41, (copy) v_u_19, (ref) v_u_55
    for _, v192 in v_u_41 do
        if v192.Used then
            continue
        end
        v192.Used = true
        return v192
    end
    local v193 = Instance.new("Part")
    v193.Name = "WebGlob"
    v193.Shape = Enum.PartType.Ball
    v193.Size = Vector3.new(3.2, 3.2, 3.2)
    v193.Material = Enum.Material.SmoothPlastic
    v193.Color = Color3.fromRGB(235, 232, 220)
    v193.CastShadow = false
    v193.Anchored = true
    v193.CanCollide = false
    v193.CanQuery = false
    v193.CanTouch = false
    v193.Transparency = 1
    v193.CFrame = v_u_19
    v193.Parent = v_u_55
    local v194 = Instance.new("Attachment")
    v194.Position = Vector3.new(0, 1, 0)
    v194.Parent = v193
    local v195 = Instance.new("Attachment")
    v195.Position = Vector3.new(0, -1, 0)
    v195.Parent = v193
    local v196 = Instance.new("Trail")
    v196.Attachment0 = v194
    v196.Attachment1 = v195
    v196.Lifetime = 0.35
    v196.FaceCamera = true
    v196.Color = ColorSequence.new(Color3.fromRGB(240, 238, 228))
    v196.Transparency = NumberSequence.new(0.3, 1)
    v196.LightInfluence = 0.5
    v196.Enabled = false
    v196.Parent = v193
    local v197 = {
        ["Part"] = nil,
        ["Trail"] = nil,
        ["Used"] = true,
        ["From"] = Vector3.new(0, 0, 0),
        ["To"] = Vector3.new(0, 0, 0),
        ["T0"] = 0,
        ["Dur"] = 1,
        ["H"] = 0,
        ["Part"] = v193,
        ["Trail"] = v196
    }
    local v198 = v_u_41
    table.insert(v198, v197)
    return v197
end
local function v_u_203() -- name: stepGlobs
    -- upvalues: (copy) v_u_41, (copy) v_u_19
    local v200 = os.clock()
    for _, v201 in v_u_41 do
        if not v201.Used then
            continue
        end
        local v202 = (v200 - v201.T0) / v201.Dur
        if v202 >= 1 then
            v201.Used = false
            v201.Trail.Enabled = false
            v201.Part.Transparency = 1
            v201.Part.CFrame = v_u_19
        else
            v201.Part.CFrame = CFrame.new(v201.From:Lerp(v201.To, v202) + Vector3.new(0, 1, 0) * (v201.H * 4 * v202 * (1 - v202)))
        end
    end
end
local function v_u_209() -- name: stepPops
    -- upvalues: (copy) v_u_23, (ref) v_u_42, (copy) v_u_31, (copy) v_u_10, (copy) v_u_11
    local v204 = v_u_23
    while v_u_42 <= #v_u_31 and v204 > 0 do
        local v205 = v_u_31[v_u_42]
        local v206 = v_u_42 % 3 == 0
        local v207 = CFrame.new(v205)
        if v_u_10.Has("WormPop") then
            v_u_10.Play("WormPop", v207, {
                ["Scale"] = 2.2
            })
        end
        if v206 then
            v_u_11.Play("Worm.Death", v205, 0.9, 0.85)
        end
        v_u_42 = v_u_42 + 1
        v204 = v204 - 1
    end
    if v_u_42 > #v_u_31 then
        local v208 = v_u_31
        table.clear(v208)
        v_u_42 = 1
    end
end
local function v_u_252(p210, p211, p212) -- name: buildLeg
    -- upvalues: (copy) v_u_32, (copy) v_u_86, (copy) v_u_7, (copy) v_u_33
    local v213 = {}
    local v214 = {}
    for _, v215 in v_u_32 do
        local v216 = p210:FindFirstChild(p211 .. "_" .. v215, true)
        if v216 == nil or not v216:IsA("Bone") then
            warn("BossController: bone " .. p211 .. "_" .. v215 .. " missing; leg " .. p211 .. " stays at rest")
            return nil
        end
        table.insert(v213, v216)
        local v217 = v_u_86(v216)
        table.insert(v214, v217)
    end
    local v218 = v_u_7.LEGS[p211].Foot
    local v219 = v214[1].Position
    local v220 = v214[3].Position
    local v221 = v214[4].Position
    local v222 = v214[3].ZVector
    local v223 = v218.X - v219.X
    local v224 = v218.Z - v219.Z
    local v225 = Vector3.new(v223, 0, v224)
    local v226 = v225 - v222 * v225:Dot(v222)
    local v227
    if v226.Magnitude > 0.001 then
        v227 = v226.Unit
    else
        v227 = v225.Unit
    end
    local v228 = {}
    for v229, v230 in v214 do
        local v231 = v230.UpVector
        local v232 = (v230 * CFrame.Angles(0, 0, 0.01)).UpVector
        local v233 = v232.Y
        local v234 = v232:Dot(v227)
        local v235 = math.atan2(v233, v234)
        local v236 = v231.Y
        local v237 = v231:Dot(v227)
        v228[v229] = (v235 - math.atan2(v236, v237) + 3.141592653589793) % 6.283185307179586 - 3.141592653589793 > 0 and 1 or -1
    end
    local v238 = {}
    local v239 = {}
    for v240, v241 in v_u_32 do
        local v242 = v_u_33[v241]
        local v243 = v242[1] * 0.017453292519943295
        local v244 = v242[2] * 0.017453292519943295
        v238[v240] = v243
        v239[v240] = v244
    end
    local v245 = v221 - v220
    local v246 = v218 - v221
    local v247 = {
        ["Id"] = p211,
        ["Index"] = p212,
        ["Bones"] = v213,
        ["Sign"] = v228,
        ["Lo"] = v238,
        ["Hi"] = v239,
        ["YawLo"] = v_u_7.COXA_YAW[p211][1] * 0.017453292519943295,
        ["YawHi"] = v_u_7.COXA_YAW[p211][2] * 0.017453292519943295,
        ["YawAxis"] = v214[1]:VectorToObjectSpace(Vector3.new(0, 1, 0)),
        ["C"] = v219,
        ["H0"] = v220,
        ["O0"] = v227
    }
    local v248 = v245.Y
    local v249 = v245:Dot(v227)
    v247.PhiF0 = math.atan2(v248, v249)
    local v250 = v246.Y
    local v251 = v246:Dot(v227)
    v247.PhiL0 = math.atan2(v250, v251)
    v247.A = v_u_7.UPPER[p211]
    v247.B = v_u_7.LOWER[p211]
    v247.Ik = table.create(8, 0)
    v247.Alt = table.create(8, 0)
    v247.Out = table.create(8, 0)
    return v247
end
local function v_u_276(p253) -- name: buildModel
    -- upvalues: (ref) v_u_34, (copy) v_u_19, (copy) v_u_86, (copy) v_u_7, (copy) v_u_252, (ref) v_u_55
    local v254
    if v_u_34 then
        v254 = v_u_34:FindFirstChild("SpiderBoss")
    else
        v254 = nil
    end
    if v254 == nil or not v254:IsA("Model") then
        return nil
    end
    local v255 = v254:Clone()
    v255.Name = "SpiderBoss_Local"
    local v256 = v255:FindFirstChild("RootPart")
    if v256 == nil or not v256:IsA("BasePart") then
        v255:Destroy()
        warn("BossController: SpiderBoss has no RootPart")
        return nil
    end
    local v257 = v256.CFrame:Inverse()
    local v258 = {}
    local v259 = {}
    local v260 = {}
    for _, v261 in v255:GetDescendants() do
        if not v261:IsA("BasePart") then
            continue
        end
        v261.Anchored = true
        v261.CanCollide = false
        v261.CanQuery = false
        v261.CanTouch = false
        table.insert(v258, v261)
        local v262 = v257 * v261.CFrame
        table.insert(v259, v262)
        if not v261:IsA("MeshPart") then
            continue
        end
        v260[v261.Name] = v261
    end
    local v263 = v255:FindFirstChild("Body", true)
    local v264 = v255:FindFirstChild("Abdomen", true)
    if v263 == nil or (v264 == nil or not (v263:IsA("Bone") and v264:IsA("Bone"))) then
        v255:Destroy()
        warn("BossController: SpiderBoss Body / Abdomen bone missing")
        return nil
    end
    local v265 = Instance.new("Humanoid")
    v265.EvaluateStateMachine = false
    v265.RequiresNeck = false
    v265.BreakJointsOnDeath = false
    v265.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    v265.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
    v265.Parent = v255
    v255:PivotTo(v_u_19)
    local v266 = v_u_86(v264)
    local v267 = v266:VectorToObjectSpace(Vector3.new(1, 0, 0))
    local v268 = v266:VectorToWorldSpace(CFrame.fromAxisAngle(v267, 0.01).UpVector).Y
    local v269 = {}
    for v270, v271 in v_u_7.LEG_IDS do
        local v272 = v_u_252(v255, v271, v270)
        if not v272 then
            continue
        end
        table.insert(v269, v272)
    end
    v255.Parent = v_u_55
    local v273 = {
        ["Hitbox"] = p253,
        ["Model"] = v255,
        ["Parts"] = v258,
        ["Offsets"] = v259
    }
    local v274 = #v258
    local v275 = CFrame.identity
    v273.MoveCFs = table.create(v274, v275)
    v273.Body = v263
    v273.BodyRest = v_u_86(v263)
    v273.Abd = v264
    v273.AbdRest = v266
    v273.AbdPitchAxis = v267
    v273.AbdPitchSign = v268 < v266.UpVector.Y and 1 or -1
    v273.AbdYawAxis = v266:VectorToObjectSpace(Vector3.new(0, 1, 0))
    v273.AbdCurl = 0
    v273.AbdYaw = 0
    v273.Legs = v269
    v273.Meshes = v260
    v273.PlateHidden = {}
    v273.Frame = nil
    v273.BodyWorld = v_u_19
    v273.AbdWorld = v_u_19
    v273.Posed = false
    v273.SkipDt = 0
    v273.Skips = 0
    v273.LastState = nil
    v273.LaunchHeard = nil
    v273.CallShook = nil
    v273.WebHeard = nil
    v273.Stab = nil
    v273.StabMark = nil
    v273.LaunchMark = nil
    v273.PopsDone = 0
    v273.LastDrop = 0
    v273.LastPitch = 0
    v273.DeathCrash = false
    v273.Conns = {}
    v273.Speed = 0
    v273.Still = 0
    v273.Sag = 0
    v273.Sink = 0
    v273.Sway = CFrame.identity
    v273.AbdLag = 0
    v273.ProbeClock = 0
    v273.ProbeLeg = 1
    return v273
end
local function v_u_284(p277) -- name: syncBroken
    -- upvalues: (copy) v_u_7
    local v278 = p277.Hitbox:GetAttribute("Broken")
    if typeof(v278) ~= "string" then
        v278 = nil
    end
    if v278 ~= nil and v278 ~= "" then
        for v279 in string.gmatch(v278, "[^,%s]+") do
            local v280 = v_u_7.PLATE_INDEX[v279]
            if not v280 then
                continue
            end
            if p277.PlateHidden[v280] then
                continue
            end
            local v281 = v_u_7.PLATES[v280]
            if v281 == nil then
                continue
            end
            p277.PlateHidden[v280] = true
            for _, v282 in v281.Meshes do
                local v283 = p277.Meshes[v282]
                if not v283 then
                    continue
                end
                v283.Transparency = 1
            end
        end
    end
end
local function v_u_292() -- name: teardownBoss
    -- upvalues: (ref) v_u_46, (copy) v_u_19, (copy) v_u_16, (copy) v_u_30
    local v285 = v_u_46
    if v285 ~= nil then
        v_u_46 = nil
        for _, v286 in v285.Conns do
            v286:Disconnect()
        end
        local v287 = v285.StabMark
        if v287 then
            v287.Used = false
            v287.Gui.Enabled = false
            local v288 = v287.Beam
            if v288 then
                v288.Enabled = false
            end
            v287.Part.CFrame = v_u_19
        end
        local v289 = v285.LaunchMark
        if v289 then
            v289.Used = false
            v289.Gui.Enabled = false
            local v290 = v289.Beam
            if v290 then
                v290.Enabled = false
            end
            v289.Part.CFrame = v_u_19
        end
        v285.Model:Destroy()
        v_u_16.Clear()
        for _, v291 in v_u_30 do
            v291.Planted = false
            v291.Stepping = false
        end
    end
end
local function v_u_301(p_u_293) -- name: bindSpider
    -- upvalues: (ref) v_u_46, (copy) v_u_292, (copy) v_u_276, (ref) v_u_47, (copy) v_u_284
    if v_u_46 and v_u_46.Hitbox == p_u_293 then
        return
    else
        v_u_292()
        local v_u_294 = v_u_276(p_u_293)
        if v_u_294 == nil then
            v_u_47 = p_u_293
        else
            v_u_47 = nil
            v_u_46 = v_u_294
            v_u_284(v_u_294)
            local v295 = v_u_294.Conns
            local v296 = p_u_293:GetAttributeChangedSignal("Broken")
            local function v297()
                -- upvalues: (ref) v_u_284, (copy) v_u_294
                v_u_284(v_u_294)
            end
            table.insert(v295, v296:Connect(v297))
            local v298 = v_u_294.Conns
            local v299 = p_u_293.AncestryChanged
            local function v300()
                -- upvalues: (copy) p_u_293, (ref) v_u_46, (copy) v_u_294, (ref) v_u_292
                if p_u_293.Parent == nil and v_u_46 == v_u_294 then
                    v_u_292()
                end
            end
            table.insert(v298, v299:Connect(v300))
        end
    end
end
local v_u_302 = {
    ["Solves"] = 0,
    ["YawClamped"] = 0,
    ["ReachClamped"] = 0,
    ["WorstShort"] = 0,
    ["Leg"] = nil,
    ["Leg"] = {}
}
function v_u_36.IkStats(p303) -- name: IkStats
    -- upvalues: (copy) v_u_302, (copy) v_u_7
    local v304 = v_u_302.Solves
    local v305 = v_u_302.YawClamped
    local v306 = v_u_302.Solves
    local v307 = v305 / math.max(v306, 1) * 100
    local v308 = v_u_302.ReachClamped
    local v309 = v_u_302.Solves
    local v310 = ("solves %d, yaw at its limit %.1f%%, foot out of reach %.1f%%, worst miss %.1f studs"):format(v304, v307, v308 / math.max(v309, 1) * 100, v_u_302.WorstShort)
    local v311 = {}
    for _, v312 in v_u_7.LEG_IDS do
        local v313 = v_u_302.Leg[v312]
        if not v313 or v313[1] <= 0 then
            continue
        end
        local v314 = v313[2] / v313[1] * 100
        local v315 = v313[3]
        local v316 = v313[2]
        local v317 = v315 / math.max(v316, 1)
        local v318 = v313[4]
        local v319 = v313[2]
        local v320 = v318 / math.max(v319, 1)
        table.insert(v311, ("%s %.0f%% %.1fdeg %.1fst"):format(v312, v314, v317, v320))
    end
    local v321 = v310 .. " | " .. table.concat(v311, ", ")
    if p303 then
        local v322 = v_u_302
        local v323 = v_u_302
        local v324 = v_u_302
        v_u_302.Solves = 0
        v322.YawClamped = 0
        v323.ReachClamped = 0
        v324.WorstShort = 0
        local v325 = v_u_302.Leg
        table.clear(v325)
    end
    return v321
end
local function v_u_394(p326, p327, p328) -- name: solve
    -- upvalues: (copy) v_u_302
    local v329 = p326.C
    local v330 = p326.O0
    local v331 = p327.X - v329.X
    local v332 = p327.Z - v329.Z
    local v333
    if v331 * v331 + v332 * v332 > 1 then
        local v334 = v330.Z * v331 - v330.X * v332
        local v335 = v330.X * v331 + v330.Z * v332
        v333 = math.atan2(v334, v335)
    else
        v333 = 0
    end
    local v336 = v_u_302
    v336.Solves = v336.Solves + 1
    local v337 = v_u_302.Leg[p326.Id]
    if v337 == nil then
        v337 = {
            0,
            0,
            0,
            0
        }
        v_u_302.Leg[p326.Id] = v337
    end
    v337[1] = v337[1] + 1
    if v333 < p326.YawLo or p326.YawHi < v333 then
        local v338 = v_u_302
        v338.YawClamped = v338.YawClamped + 1
        local v339
        if v333 < p326.YawLo then
            v339 = p326.YawLo - v333
        else
            v339 = v333 - p326.YawHi
        end
        v337[2] = v337[2] + 1
        v337[3] = v337[3] + math.deg(v339)
        local v340 = v337[4]
        local v341 = v331 * v331 + v332 * v332
        local v342 = math.sqrt(v341)
        local v343 = math.min(v339, 1.5707963267948966)
        v337[4] = v340 + v342 * math.sin(v343)
    end
    local v344 = p326.YawLo
    local v345 = p326.YawHi
    local v346 = math.clamp(v333, v344, v345)
    local v347 = math.cos(v346)
    local v348 = math.sin(v346)
    local v349 = v330.X * v347 + v330.Z * v348
    local v350 = -v330.X * v348 + v330.Z * v347
    local v351 = p326.H0.X - v329.X
    local v352 = p326.H0.Z - v329.Z
    local v353 = v329.X + v351 * v347 + v352 * v348
    local v354 = v329.Z - v351 * v348 + v352 * v347
    local v355 = p327.X - v353
    local v356 = p327.Y - p326.H0.Y
    local v357 = p327.Z - v354
    local v358 = v355 * v349 + v357 * v350
    local v359 = p326.A
    local v360 = p326.B
    local v361 = v358 * v358 + v356 * v356
    local v362 = math.sqrt(v361)
    local v363 = v359 - v360
    local v364 = math.abs(v363) + 0.01
    local v365 = v359 + v360 - 0.01
    local v366 = math.clamp(v362, v364, v365)
    if v366 ~= v362 then
        local v367 = v_u_302
        v367.ReachClamped = v367.ReachClamped + 1
        local v368 = v_u_302
        local v369 = v_u_302.WorstShort
        local v370 = v362 - v366
        local v371 = math.abs(v370)
        v368.WorstShort = math.max(v369, v371)
    end
    local v372 = (v359 * v359 + v366 * v366 - v360 * v360) / (v359 * 2 * v366)
    local v373 = math.clamp(v372, -1, 1)
    local v374 = math.acos(v373)
    local v375 = p326.Lo
    local v376 = p326.Hi
    local v377 = (math.atan2(v356, v358) + v374 - p326.PhiF0 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
    local v378 = v375[3]
    local v379 = v376[3]
    local v380 = math.clamp(v377, v378, v379)
    local v381 = p326.PhiF0 + v380
    local v382 = v359 * math.cos(v381)
    local v383 = v356 - v359 * math.sin(v381)
    local v384 = v358 - v382
    local v385 = (math.atan2(v383, v384) - p326.PhiL0 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
    local v386 = v385 - v380
    local v387 = v375[4]
    local v388 = v376[4]
    local v389 = math.clamp(v386, v387, v388)
    local v390 = v385 - v380 - v389
    local v391 = v375[5]
    local v392 = v376[5]
    local v393 = math.clamp(v390, v391, v392)
    p328[1] = v346
    p328[2] = 0
    p328[3] = 0
    p328[4] = v380
    p328[5] = v389
    p328[6] = v393
    p328[7] = 0
    p328[8] = 0
end
local function v_u_399(p395, p396, p397) -- name: toward
    for v398 = 1, 8 do
        p395[v398] = p395[v398] + (p396[v398] - p395[v398]) * p397
    end
end
local function v_u_410(p400, p401, p402, p403) -- name: towardJoints
    for v404 = 1, 7 do
        local v405 = p402[v404] * 0.017453292519943295
        local v406 = p400.Lo[v404]
        local v407 = p400.Hi[v404]
        local v408 = math.clamp(v405, v406, v407)
        local v409 = v404 + 1
        p401[v409] = p401[v409] + (v408 - p401[v404 + 1]) * p403
    end
end
local function v_u_427(p411, p412) -- name: writeLeg
    local v413 = p411.Bones
    local v414 = p411.Sign
    local v415 = p411.Lo
    local v416 = p411.Hi
    local v417 = p412[1]
    local v418 = p411.YawLo
    local v419 = p411.YawHi
    local v420 = math.clamp(v417, v418, v419)
    for v421 = 1, 7 do
        local v422 = v414[v421]
        local v423 = p412[v421 + 1]
        local v424 = v415[v421]
        local v425 = v416[v421]
        local v426 = v422 * math.clamp(v423, v424, v425)
        if v421 == 1 then
            v413[1].Transform = CFrame.fromAxisAngle(p411.YawAxis, v420) * CFrame.Angles(0, 0, v426)
        else
            v413[v421].Transform = CFrame.Angles(0, 0, v426)
        end
    end
end
local v_u_428 = {
    ["Foot"] = {
        0.45,
        170,
        0.35,
        16
    },
    ["Stomp"] = {
        1,
        170,
        0.45,
        15
    },
    ["GuardSlam"] = {
        1.5,
        190,
        0.55,
        12
    },
    ["SacLand"] = {
        1.6,
        260,
        0.6,
        12
    },
    ["SacBurst"] = {
        0.9,
        170,
        0.4,
        14
    },
    ["Launch"] = {
        0.5,
        220,
        0.3,
        12
    },
    ["Stab"] = {
        1.5,
        210,
        0.5,
        13
    },
    ["Slam"] = {
        2,
        330,
        1,
        10
    },
    ["Collapse"] = {
        2,
        520,
        1.8,
        7
    },
    ["CollapseKick"] = {
        2,
        300,
        0.22,
        24
    },
    ["CollapseBuckle"] = {
        0.5,
        300,
        0.4,
        14
    },
    ["Recover"] = {
        0.7,
        320,
        1,
        8
    },
    ["Plate"] = {
        0.7,
        130,
        0.35,
        15
    },
    ["Call"] = {
        1,
        420,
        1.4,
        7
    },
    ["Enter"] = {
        0.8,
        450,
        1.6,
        6
    },
    ["Death"] = {
        1.7,
        480,
        2.6,
        7
    },
    ["WebLand"] = {
        0.3,
        90,
        0.25,
        16
    },
    ["ShedCrack"] = {
        1.8,
        480,
        0.5,
        13
    },
    ["ShedLand"] = {
        1.2,
        420,
        0.4,
        11
    }
}
local v_u_429 = {
    4.2,
    520,
    0.85,
    3.2
}
local v_u_430 = {
    4.5,
    700,
    1.15,
    2.7
}
local v_u_431 = {
    1.5,
    400,
    0.5,
    4
}
local v_u_432 = {
    1.6,
    130,
    0.4,
    4
}
local v_u_433 = {
    {
        1.6,
        480,
        0.5,
        3.6
    },
    {
        2.6,
        520,
        0.75,
        3.2
    }
}
local function v_u_441(p434) -- name: footFx
    -- upvalues: (ref) v_u_37, (copy) v_u_62, (copy) v_u_15, (copy) v_u_11, (copy) v_u_428, (copy) v_u_13
    if v_u_37 > 0 then
        local v435 = workspace.CurrentCamera
        if (p434 - (not v435 and Vector3.new(0, 0, 0) or v435.CFrame.Position)).Magnitude <= 260 then
            v_u_37 = v_u_37 - 1
            v_u_62("Stomp", v_u_15.Stomp, p434)
            v_u_11.Play("Thumper.Pound", p434, 0.55, 0.45)
            local v436 = v_u_428.Foot
            local v437 = (workspace.CurrentCamera.CFrame.Position - p434).Magnitude
            if v436 ~= nil then
                if v436[2] <= v437 then
                    return
                end
                local v438 = v_u_13.Impulse
                local v439 = v436[1]
                local v440 = 1 - v437 / v436[2]
                v438(v439 * math.sqrt(v440), v436[3], v436[4])
            end
            return
        end
    end
end
local function v_u_452(p442, p443) -- name: stepFeet
    -- upvalues: (copy) v_u_30, (copy) v_u_7, (copy) v_u_75, (copy) v_u_441, (ref) v_u_38, (copy) v_u_9
    for v444, v445 in v_u_30 do
        local v446 = p442 * v_u_7.LEGS[v_u_7.LEG_IDS[v444]].Foot
        if not v445.Planted then
            v445.Foot = v_u_75(v446.X, v446.Z, v446.Y + 120, 300) or v446
            local v447 = v445.Foot
            local v448 = v445.Foot
            v445.From = v447
            v445.To = v448
            v445.Planted = true
            v445.Stepping = false
            v445.Heard = p443
        end
        if v445.Stepping then
            local v449 = (p443 - v445.T0) / v445.Dur
            if v449 >= 1 then
                v445.Stepping = false
                v445.Foot = v445.To
                v_u_441(v445.To)
                v_u_38 = v_u_38 + 0.45
            else
                v445.Foot = v_u_7.Swing(v445.From, v445.To, v449, v_u_7.Lift(v_u_7.LEG_IDS[v444]))
            end
        else
            if p443 - v445.Heard <= 4 then
                continue
            end
            local v450 = v445.Foot.X - v446.X
            local v451 = v445.Foot.Z - v446.Z
            if Vector3.new(v450, 0, v451).Magnitude <= v_u_9.StepReach * 2.5 then
                continue
            end
            v445.From = v445.Foot
            v445.To = v_u_75(v446.X, v446.Z, v446.Y + 120, 300) or v446
            v445.T0 = p443
            v445.Dur = v_u_9.StepTime
            v445.Stepping = true
            v445.Heard = p443
        end
    end
end
local function v_u_467(p453, p454) -- name: stabUpdate
    -- upvalues: (copy) v_u_7, (copy) v_u_9, (copy) v_u_19
    local v455 = p453.Hitbox
    local v456 = v455:GetAttribute("Attack")
    if typeof(v456) ~= "string" then
        v456 = nil
    end
    if v456 == "Stab" then
        local v457 = v455:GetAttribute("AttackAt")
        if typeof(v457) ~= "number" then
            v457 = nil
        end
        local v458 = v455:GetAttribute("AttackLeg")
        if typeof(v458) ~= "string" then
            v458 = nil
        end
        local v459 = v455:GetAttribute("AttackTarget")
        if typeof(v459) ~= "Vector3" then
            v459 = nil
        end
        local v460
        if v458 then
            v460 = table.find(v_u_7.LEG_IDS, v458)
        else
            v460 = nil
        end
        if v457 and (v457 > 0 and (v460 and v459)) then
            local v461 = p453.Stab
            if v461 == nil or v461.At ~= v457 then
                v461 = {
                    ["Leg"] = nil,
                    ["At"] = nil,
                    ["Target"] = nil,
                    ["Locked"] = false,
                    ["Ring"] = nil,
                    ["Heard"] = false,
                    ["Leg"] = v460,
                    ["At"] = v457,
                    ["Target"] = v459
                }
                p453.Stab = v461
            end
            v461.Target = v459
            if v457 - v_u_9.Stab.Lock <= p454 then
                v461.Locked = true
            end
        end
    end
    local v462 = p453.Stab
    local v463
    if v462 == nil then
        v463 = false
    else
        v463 = false
        local v464 = v455:GetAttribute("Attack")
        if typeof(v464) ~= "string" then
            v464 = nil
        end
        if v464 ~= "Stab" then
            v463 = p454 < v462.At - 0.25
        end
    end
    if v462 and (v463 or v462.At + 0.8 < p454) then
        p453.Stab = nil
        local v465 = p453.StabMark
        if v465 then
            v465.Used = false
            v465.Gui.Enabled = false
            local v466 = v465.Beam
            if v466 then
                v466.Enabled = false
            end
            v465.Part.CFrame = v_u_19
        end
        p453.StabMark = nil
    end
end
local function v_u_486(p468, p469, p470) -- name: stabRing
    -- upvalues: (copy) v_u_9, (copy) v_u_19, (copy) v_u_116, (copy) v_u_83, (copy) v_u_11
    local v471 = p468.Stab
    if v471 == nil then
        return
    else
        local v472 = v471.At - v_u_9.Stab.Tell
        if p469 < v472 or v471.At + 0.15 < p469 then
            if p468.StabMark then
                local v473 = p468.StabMark
                if v473 then
                    v473.Used = false
                    v473.Gui.Enabled = false
                    local v474 = v473.Beam
                    if v474 then
                        v474.Enabled = false
                    end
                    v473.Part.CFrame = v_u_19
                end
                p468.StabMark = nil
            end
        else
            local v475 = p468.StabMark
            if v475 == nil then
                v475 = v_u_116("Stab")
                p468.StabMark = v475
                v471.Ring = v471.Target
            end
            local v476 = v471.Ring or v471.Target
            local v477
            if v471.Locked then
                v477 = v471.Target
            else
                local v478 = v471.Target
                local v479 = p470 * 10
                v477 = v476:Lerp(v478, (math.min(1, v479)))
            end
            v471.Ring = v477
            local v480 = v_u_83(v477, 5) * CFrame.new(0, 0.15, 0)
            v475.Part.CFrame = v480
            v475.Gui.Enabled = true
            local v481 = v475.Beam
            if v481 then
                v481.Enabled = true
            end
            local v482 = (p469 - v472) / v_u_9.Stab.Tell
            local v483 = v471.Locked
            local v484 = v475.Diameter * 10 * math.clamp(v482, 0, 1)
            local v485 = math.floor(v484)
            v475.Grow.Size = UDim2.fromOffset(v485, v485)
            v475.Stroke.Transparency = v483 and 0 or 0.25
            v475.Fill.BackgroundTransparency = v483 and 0.65 or 0.8
            if not v471.Heard and v471.At - 0.18 <= p469 then
                v471.Heard = true
                v_u_11.Play("Machete.Swing", v477, 1.2, 0.35)
            end
        end
    end
end
local function v_u_504(p487, p488) -- name: launchRing
    -- upvalues: (copy) v_u_19, (copy) v_u_116, (copy) v_u_83, (copy) v_u_20
    local v489 = p487.Hitbox
    local v490 = v489:GetAttribute("AttackAt")
    if typeof(v490) ~= "number" then
        v490 = nil
    end
    local v491 = v489:GetAttribute("AttackTarget")
    if typeof(v491) ~= "Vector3" then
        v491 = nil
    end
    local v492 = v489:GetAttribute("Attack")
    if typeof(v492) ~= "string" then
        v492 = nil
    end
    if v492 == "Launch" and (v490 ~= nil and (v491 ~= nil and v490 > p488)) then
        local v493 = v489:GetAttribute("LaunchQueen") == true and "Queen" or "Sac"
        local v494 = p487.LaunchMark
        if v494 and v494.Kind ~= v493 then
            if v494 then
                v494.Used = false
                v494.Gui.Enabled = false
                local v495 = v494.Beam
                if v495 then
                    v495.Enabled = false
                end
                v494.Part.CFrame = v_u_19
                v494 = nil
            else
                v494 = nil
            end
        end
        if v494 == nil then
            v494 = v_u_116(v493)
            p487.LaunchMark = v494
        end
        local v496 = v_u_83(v491) * CFrame.new(0, 0.15, 0)
        v494.Part.CFrame = v496
        v494.Gui.Enabled = true
        local v497 = v494.Beam
        if v497 then
            v497.Enabled = true
        end
        local v498 = 1 - (v490 - p488) / v_u_20.Tell
        local v499 = math.clamp(v498, 0, 1) * 0.5
        local v500 = v494.Diameter * 10 * math.clamp(v499, 0, 1)
        local v501 = math.floor(v500)
        v494.Grow.Size = UDim2.fromOffset(v501, v501)
        v494.Stroke.Transparency = 0.25
        v494.Fill.BackgroundTransparency = 0.8
    elseif p487.LaunchMark then
        local v502 = p487.LaunchMark
        if v502 then
            v502.Used = false
            v502.Gui.Enabled = false
            local v503 = v502.Beam
            if v503 then
                v503.Enabled = false
            end
            v502.Part.CFrame = v_u_19
        end
        p487.LaunchMark = nil
    end
end
local function v_u_542(p505, p506, p507, p508, p509) -- name: abdomenPose
    -- upvalues: (copy) v_u_20, (copy) v_u_9
    local v510 = p505.Hitbox
    local v511 = v510:GetAttribute("Attack")
    if typeof(v511) ~= "string" then
        v511 = nil
    end
    local v512 = v511 or ""
    local v513
    if p506 == "Launching" or v512 == "Launch" then
        local v514 = v510:GetAttribute("AttackAt")
        if typeof(v514) ~= "number" then
            v514 = nil
        end
        if v514 == nil or v514 <= 0 then
            v514 = p508 - p507 + v_u_20.Tell
        end
        if p505.LaunchAt ~= v514 then
            p505.PrevLaunch = p505.LaunchAt
            p505.LaunchAt = v514
        end
        v513 = p508 < v514
    else
        v513 = false
    end
    local v515
    if v513 then
        v515 = p505.PrevLaunch
    else
        v515 = p505.LaunchAt
    end
    if v515 and v515 <= p508 then
        local v516 = p508 - v515
        if v516 < 0.12 then
            return v516 / 0.12 * -28 + 20, 0
        end
        if v516 < (v513 and 0.3 or 0.9) then
            local v517 = (v516 - 0.12) / (v513 and 0.18 or 0.78)
            local v518 = math.clamp(v517, 0, 1)
            return (1 - v518 * v518 * (3 - v518 * 2)) * -8, 0
        end
    end
    if not v513 then
        if v512 ~= "Web" then
            return 0, 0
        end
        local v519 = v510:GetAttribute("AttackAt")
        if typeof(v519) ~= "number" then
            v519 = nil
        end
        local v520 = v519 or p508
        local v521 = v_u_9.Web.Tell
        local v522
        if p508 < v520 then
            local v523 = (p508 - (v520 - v521)) / (v521 * 0.7)
            local v524 = math.clamp(v523, 0, 1)
            v522 = v524 * v524 * (3 - v524 * 2)
        else
            local v525 = (p508 - v520 - 0.4) / 0.6
            local v526 = math.clamp(v525, 0, 1)
            v522 = 1 - v526 * v526 * (3 - v526 * 2)
        end
        local v527 = 0
        local v528 = v510:GetAttribute("AttackTarget")
        if typeof(v528) ~= "Vector3" then
            v528 = nil
        end
        if v528 then
            local v529 = -p505.BodyWorld:PointToObjectSpace(v528).X / 120
            v527 = math.clamp(v529, -1, 1) * 12
        end
        return -7 * v522, v527 * v522
    end
    local v530 = p505.LaunchAt
    local v531 = v530 - v_u_20.Tell
    local v532 = not v515 and 0 or v515 + 0.3
    local v533 = math.max(v531, v532)
    local v534 = p508 - v533
    local v535 = v530 - v533
    local v536 = v534 / math.max(v535, 0.05)
    local v537 = math.clamp(v536, 0, 1)
    local v538 = v537 * v537 * (3 - v537 * 2)
    local v539 = v538 * 20
    local v540 = v538 * 1.5
    local v541 = p509 * 38
    return v539 + v540 * math.sin(v541), 0
end
local function v_u_591(p543, p544, p545) -- name: deathEffects
    -- upvalues: (copy) v_u_9, (copy) v_u_7, (copy) v_u_62, (copy) v_u_15, (copy) v_u_11, (copy) v_u_428, (copy) v_u_13, (copy) v_u_430, (copy) v_u_431, (copy) v_u_23, (copy) v_u_28, (copy) v_u_10
    if p544 == "Dying" or p544 == "Dead" then
        if p544 == "Dead" and p543.PopsDone == 0 then
            p543.PopsDone = v_u_9.DeathPops
            p543.DeathCrash = true
        end
        local v546 = v_u_7.COLLAPSE_HIT
        if p544 == "Dying" and (v546 <= p545 and not p543.DeathCrash) then
            p543.DeathCrash = true
            if p545 < v546 + 1 then
                local v_u_547
                if p543.Frame then
                    v_u_547 = p543.Frame.Position
                else
                    v_u_547 = p543.BodyWorld.Position
                end
                v_u_62("Death", v_u_15.Collapse, v_u_547, 40)
                v_u_11.Play("Copter.Crash", v_u_547, 1.6, 0.65)
                v_u_11.Play("Ball.Crash", v_u_547, 1.3, 0.45)
                local v548 = v_u_428.Collapse
                local v549 = (workspace.CurrentCamera.CFrame.Position - v_u_547).Magnitude
                if v548 ~= nil and v548[2] > v549 then
                    local v550 = v_u_13.Impulse
                    local v551 = v548[1]
                    local v552 = 1 - v549 / v548[2]
                    v550(v551 * math.sqrt(v552), v548[3], v548[4])
                end
                local v553 = v_u_428.CollapseKick
                local v554 = (workspace.CurrentCamera.CFrame.Position - v_u_547).Magnitude
                if v553 ~= nil and v553[2] > v554 then
                    local v555 = v_u_13.Impulse
                    local v556 = v553[1]
                    local v557 = 1 - v554 / v553[2]
                    v555(v556 * math.sqrt(v557), v553[3], v553[4])
                end
                local v558 = v_u_430
                local v559 = (workspace.CurrentCamera.CFrame.Position - v_u_547).Magnitude
                if v559 < v558[2] then
                    local v560 = v_u_13.Thump
                    local v561 = v558[1]
                    local v562 = 1 - v559 / v558[2]
                    v560(v561 * math.sqrt(v562), v558[3], v558[4])
                end
                task.delay(0.42, function()
                    -- upvalues: (ref) v_u_62, (ref) v_u_15, (copy) v_u_547, (ref) v_u_11, (ref) v_u_431, (ref) v_u_13
                    v_u_62("CollapseBounce", v_u_15.CollapseBounce, v_u_547, 40)
                    v_u_11.Play("Thumper.Pound", v_u_547, 1.2, 0.5)
                    local v563 = v_u_431
                    local v564 = v_u_547
                    local v565 = (workspace.CurrentCamera.CFrame.Position - v564).Magnitude
                    if v565 < v563[2] then
                        local v566 = v_u_13.Thump
                        local v567 = v563[1]
                        local v568 = 1 - v565 / v563[2]
                        v566(v567 * math.sqrt(v568), v563[3], v563[4])
                    end
                end)
            end
        end
        local v569 = v_u_9.DeathPops
        local v570 = (p545 - 0.6) / 4.4
        local v571 = v569 * math.clamp(v570, 0, 1)
        local v572 = math.floor(v571)
        if v572 > p543.PopsDone then
            local v573 = p543.BodyWorld.Position
            local v574 = workspace.CurrentCamera
            local v575 = (v573 - (not v574 and Vector3.new(0, 0, 0) or v574.CFrame.Position)).Magnitude < 500
            local v576 = v_u_23
            local v577 = v572 - p543.PopsDone
            local v578 = math.min(v576, v577)
            local v579 = v_u_7.BODY_BOXES
            for v580 = 1, v578 do
                p543.PopsDone = p543.PopsDone + 1
                if not v575 then
                    continue
                end
                local v581 = v579[v_u_28:NextNumber() < 0.6 and 2 or v_u_28:NextInteger(1, #v579)]
                local v582 = v581.Centre
                local v583 = v581.Size
                local v584 = v_u_28:NextNumber(-0.45, 0.45) * v583.X
                local v585 = v_u_28:NextNumber(0, 0.5) * v583.Y
                local v586 = v_u_28:NextNumber(-0.45, 0.45) * v583.Z
                local v587 = v582 + Vector3.new(v584, v585, v586)
                local v588 = p543.BodyWorld * v587
                local v589 = v580 == 1
                local v590 = CFrame.new(v588)
                if v_u_10.Has("WormPop") then
                    v_u_10.Play("WormPop", v590, {
                        ["Scale"] = 2.2
                    })
                end
                if not v589 then
                    continue
                end
                v_u_11.Play("Worm.Death", v588, 0.9, 0.85)
            end
        end
    else
        p543.PopsDone = 0
        p543.DeathCrash = false
        return
    end
end
local function v_u_627(p592, p593, p594) -- name: stateSounds
    -- upvalues: (copy) v_u_11, (copy) v_u_428, (copy) v_u_13
    local v595 = p592.Hitbox
    if p593 ~= p592.LastState then
        p592.LastState = p593
        local v596 = p592.BodyWorld.Position
        if p593 == "Launching" then
            v_u_11.Play("Ball.Form", v596, 1.2, 0.5)
        elseif p593 == "Dying" then
            v_u_11.Play("Boss.Roar", v596, 1.2, 0.55)
            local v597 = v_u_428.Death
            local v598 = (workspace.CurrentCamera.CFrame.Position - v596).Magnitude
            if v597 ~= nil and v597[2] > v598 then
                local v599 = v_u_13.Impulse
                local v600 = v597[1]
                local v601 = 1 - v598 / v597[2]
                v599(v600 * math.sqrt(v601), v597[3], v597[4])
            end
        elseif p593 == "Entering" then
            v_u_11.Play("Boss.Roar", v596, 1, 0.7)
            local v602 = v_u_428.Enter
            local v603 = (workspace.CurrentCamera.CFrame.Position - v596).Magnitude
            if v602 ~= nil and v602[2] > v603 then
                local v604 = v_u_13.Impulse
                local v605 = v602[1]
                local v606 = 1 - v603 / v602[2]
                v604(v605 * math.sqrt(v606), v602[3], v602[4])
            end
        elseif p593 == "Recovering" then
            local v607 = v_u_428.Recover
            local v608 = (workspace.CurrentCamera.CFrame.Position - v596).Magnitude
            if v607 ~= nil and v607[2] > v608 then
                local v609 = v_u_13.Impulse
                local v610 = v607[1]
                local v611 = 1 - v608 / v607[2]
                v609(v610 * math.sqrt(v611), v607[3], v607[4])
            end
        end
    end
    local v612 = v595:GetAttribute("Attack")
    if typeof(v612) ~= "string" then
        v612 = nil
    end
    local v613 = v612 or ""
    local v614 = v595:GetAttribute("AttackAt")
    if typeof(v614) ~= "number" then
        v614 = nil
    end
    if (p593 == "Launching" or v613 == "Launch") and (v614 and (v614 > 0 and (v614 <= p594 and p592.LaunchHeard ~= v614))) then
        p592.LaunchHeard = v614
        v_u_11.Play("GL.Fire", p592.AbdWorld.Position, 1.3, 0.45)
        local v615 = p592.AbdWorld.Position
        local v616 = v_u_428.Launch
        local v617 = (workspace.CurrentCamera.CFrame.Position - v615).Magnitude
        if v616 ~= nil and v616[2] > v617 then
            local v618 = v_u_13.Impulse
            local v619 = v616[1]
            local v620 = 1 - v617 / v616[2]
            v618(v619 * math.sqrt(v620), v616[3], v616[4])
        end
    end
    if v613 == "Call" and (v614 and p592.CallShook ~= v614) then
        p592.CallShook = v614
        v_u_11.Play("Snake.Form", p592.BodyWorld.Position, 1.2, 0.6)
        local v621 = p592.BodyWorld.Position
        local v622 = v_u_428.Call
        local v623 = (workspace.CurrentCamera.CFrame.Position - v621).Magnitude
        if v622 ~= nil and v622[2] > v623 then
            local v624 = v_u_13.Impulse
            local v625 = v622[1]
            local v626 = 1 - v623 / v622[2]
            v624(v625 * math.sqrt(v626), v622[3], v622[4])
        end
    end
    if v613 == "Web" and (v614 and p592.WebHeard ~= v614) then
        p592.WebHeard = v614
        v_u_11.Play("Salt.Start", p592.AbdWorld.Position, 1.1, 0.6)
    end
end
local function v_u_735(p628, p629, p630, p631) -- name: poseBoss
    -- upvalues: (copy) v_u_467, (copy) v_u_452, (copy) v_u_7, (copy) v_u_30, (ref) v_u_38, (copy) v_u_542, (copy) v_u_394, (copy) v_u_9, (copy) v_u_410, (copy) v_u_39, (copy) v_u_399, (copy) v_u_40, (copy) v_u_427, (copy) v_u_627, (copy) v_u_591
    local v632 = p628.Hitbox
    local v633 = v632.CFrame
    local v634 = p628.Frame
    if v634 ~= nil and (v633.Position - v634.Position).Magnitude <= 60 then
        local v635 = -p629 * 8
        v633 = v634:Lerp(v633, 1 - math.exp(v635))
    end
    p628.Frame = v633
    local v636 = v632:GetAttribute("State")
    if typeof(v636) ~= "string" then
        v636 = nil
    end
    local v637 = v636 or "Roaming"
    local v638 = v632:GetAttribute("Since")
    if typeof(v638) ~= "number" then
        v638 = nil
    end
    local v639 = not v638 and 0 or p630 - v638
    v_u_467(p628, p630)
    v_u_452(v633, p631)
    local v640, v641 = v_u_7.Pose(v637, v637 == "Dead" and 1000000 or v639)
    local v642
    if v634 then
        v642 = v634.Position
    else
        v642 = v633.Position
    end
    local v643 = v633.Position.X - v642.X
    local v644 = v633.Position.Z - v642.Z
    local v645 = Vector3.new(v643, 0, v644).Magnitude / math.max(p629, 0.001)
    local v646 = p628.Speed
    local v647 = v645 - p628.Speed
    local v648 = p629 * 3
    p628.Speed = v646 + v647 * math.min(1, v648)
    local v649 = (v637 == "Roaming" or (v637 == "Crossing" or (v637 == "Launching" or (v637 == "Entering" or v637 == "Lurching")))) and true or v637 == "Ascending"
    local v650 = 0
    local v651 = 0
    local v652 = 0
    local v653 = 0
    local v654 = 0
    for v655, v656 in v_u_30 do
        if not v656.Stepping then
            continue
        end
        local v657 = (p631 - v656.T0) / v656.Dur
        local v658 = math.clamp(v657, 0, 1) * 3.141592653589793
        local v659 = math.sin(v658)
        v650 = v650 + v659
        local v660 = v_u_7.LEG_IDS[v655]
        if string.sub(v660, 1, 1) == "L" then
            v652 = v652 + v659
        else
            v651 = v651 + v659
        end
        if v660 == "L1" then
            v653 = v659
        else
            if v660 ~= "R1" then
                continue
            end
            v654 = v659
        end
    end
    local v661 = (p628.Speed - 14) / 20 * 1.3 + 1.2
    local v662 = math.clamp(v661, 0.6, 2.5)
    local v663 = p628.Sink
    local v664 = -p629 * 6
    local v665 = v663 * math.exp(v664) + v_u_38
    p628.Sink = math.min(1.2, v665)
    v_u_38 = 0
    if v649 and p628.Speed < 0.6 then
        p628.Still = p628.Still + p629
    else
        p628.Still = 0
    end
    local v666
    if v649 and p628.Still > 0.3 then
        local v667 = (p628.Still - 0.3) / 0.6
        local v668 = math.clamp(v667, 0, 1)
        v666 = v668 * v668 * (3 - v668 * 2) * 1.7
    else
        v666 = 0
    end
    local v669 = p628.Sag
    local v670 = v666 - p628.Sag
    local v671 = p629 * (p628.Sag < v666 and 3 or 5)
    p628.Sag = v669 + v670 * math.min(1, v671)
    local v672 = (v651 - v652) / 2
    local v673 = math.clamp(v672, -1, 1)
    local v674
    if v649 then
        v674 = CFrame.new(v673 * 2, 0, 0) * CFrame.Angles(0, (v654 - v653) * 0.03490658503988659, v673 * 0.026179938779914945)
    else
        v674 = CFrame.identity
    end
    local v675 = p628.Sway
    local v676 = p629 * 4
    p628.Sway = v675:Lerp(v674, (math.min(1, v676)))
    if v649 then
        local v677 = v650 / 3
        v640 = v640 + (v662 * math.clamp(v677, 0, 1) + p628.Sink + p628.Sag)
        local v678 = v653 + v654
        v641 = v641 - math.clamp(v678, 0, 1) * 0.013962634015954637
    end
    if v637 == "Dying" then
        local v679 = v639 / v_u_7.COLLAPSE_HIT
        local v680 = math.clamp(v679, 0, 1)
        local v681 = 1 - v680 * v680 * (3 - v680 * 2)
        v640 = v640 + p628.LastDrop * v681
        v641 = v641 + p628.LastPitch * v681
    elseif v637 ~= "Dead" then
        p628.LastDrop = v640
        p628.LastPitch = v641
    end
    local v682 = v_u_7.BODY_PIVOT
    local v683 = CFrame.new(0, -v640, 0) * p628.Sway * CFrame.new(v682) * CFrame.Angles(-v641, 0, 0) * CFrame.new(-v682)
    local v684 = v633 * v683
    p628.BodyWorld = v684
    p628.Body.Transform = p628.BodyRest:Inverse() * v683 * p628.BodyRest
    local v685, v686 = v_u_542(p628, v637, v639, p630, p631)
    local v687 = -p629 * 30
    local v688 = 1 - math.exp(v687)
    p628.AbdCurl = p628.AbdCurl + (v685 - p628.AbdCurl) * v688
    p628.AbdYaw = p628.AbdYaw + (v686 - p628.AbdYaw) * v688
    local _, v689 = p628.Sway:ToOrientation()
    local v690 = p628.AbdLag
    local v691 = -math.deg(v689) * 1.5 - p628.AbdLag
    local v692 = p629 / 0.15
    p628.AbdLag = v690 + v691 * math.min(1, v692)
    local v693 = p628.AbdCurl
    local v694 = p628.AbdYaw + p628.AbdLag
    local v695 = CFrame.fromAxisAngle(p628.AbdYawAxis, v694 * 0.017453292519943295) * CFrame.fromAxisAngle(p628.AbdPitchAxis, v693 * 0.017453292519943295 * p628.AbdPitchSign)
    p628.Abd.Transform = v695
    p628.AbdWorld = v684 * p628.AbdRest * v695
    p628.Posed = true
    local v696 = 0
    if v637 == "Staggered" or (v637 == "Dying" or v637 == "Dead") then
        local v697 = v_u_7.COLLAPSE_BUCKLE
        local v698 = v_u_7.COLLAPSE_HIT
        local v699
        if v637 == "Dead" then
            v699 = 1
        else
            local v700 = (v639 - v697) / (v698 - v697 + 0.08)
            local v701 = math.clamp(v700, 0, 1)
            v699 = v701 * v701 * (3 - v701 * 2)
        end
        v696 = v699 * 9
    elseif v637 == "Recovering" then
        local v702 = v639 / 1.6
        local v703 = math.clamp(v702, 0, 1)
        v696 = (1 - v703 * v703 * (3 - v703 * 2)) * 9
    end
    local v704
    if v637 == "Dying" then
        local v705 = (v639 - v_u_7.COLLAPSE_HIT - 0.3) / 2.5
        local v706 = math.clamp(v705, 0, 1)
        v704 = v706 * v706 * (3 - v706 * 2)
    else
        v704 = v637 == "Dead" and 1 or 0
    end
    local v707 = p628.Stab
    local v708 = v633.Position
    local v709 = 0
    if v649 and (p628.Still > 1 and v707 == nil) then
        p628.ProbeClock = p628.ProbeClock + p629
        local v710 = p628.ProbeClock % 2.3
        if v710 < p629 then
            p628.ProbeLeg = p628.ProbeLeg == 1 and 5 or 1
        end
        if v710 < 1 then
            local v711 = v710 / 1 * 3.141592653589793
            v709 = math.sin(v711)
        end
    else
        p628.ProbeClock = 0
    end
    for _, v712 in p628.Legs do
        local v713 = v_u_30[v712.Index].Foot
        if v709 > 0 and (v712.Index == p628.ProbeLeg and not v_u_30[v712.Index].Stepping) then
            v713 = v713:Lerp(v633 * (v_u_7.LEGS[v_u_7.LEG_IDS[v712.Index]].Foot * Vector3.new(1.08, 0, 1.12) + Vector3.new(0, 42, 0)), v709)
        end
        if v696 > 0 then
            local v714 = v713.X - v708.X
            local v715 = v713.Z - v708.Z
            local v716 = Vector3.new(v714, 0, v715)
            if v716.Magnitude > 1 then
                v713 = v713 + v716.Unit * v696
            end
        end
        local v717 = v712.Out
        v_u_394(v712, v684:PointToObjectSpace(v713), v712.Ik)
        if v707 and v707.Leg == v712.Index then
            v_u_394(v712, v684:PointToObjectSpace(v707.Target), v712.Alt)
            local v718 = v707.At - v_u_9.Stab.Tell
            if p630 < v707.At - 0.18 then
                local v719 = (p630 - v718) / 0.5
                local v720 = math.clamp(v719, 0, 1)
                local v721 = v720 * v720 * (3 - v720 * 2)
                local v722 = v712.Ik
                v717[1] = v722[1]
                v717[2] = v722[2]
                v717[3] = v722[3]
                v717[4] = v722[4]
                v717[5] = v722[5]
                v717[6] = v722[6]
                v717[7] = v722[7]
                v717[8] = v722[8]
                v717[1] = v717[1] + (v712.Alt[1] - v717[1]) * v721
                v_u_410(v712, v717, v_u_39, v721)
            elseif p630 < v707.At then
                local v723 = (p630 - (v707.At - 0.18)) / 0.18
                local v724 = v712.Alt
                v717[1] = v724[1]
                v717[2] = v724[2]
                v717[3] = v724[3]
                v717[4] = v724[4]
                v717[5] = v724[5]
                v717[6] = v724[6]
                v717[7] = v724[7]
                v717[8] = v724[8]
                v_u_410(v712, v717, v_u_39, 1)
                v_u_399(v717, v712.Alt, v723 * v723)
            elseif p630 < v707.At + 0.5 then
                local v725 = v712.Alt
                v717[1] = v725[1]
                v717[2] = v725[2]
                v717[3] = v725[3]
                v717[4] = v725[4]
                v717[5] = v725[5]
                v717[6] = v725[6]
                v717[7] = v725[7]
                v717[8] = v725[8]
            else
                local v726 = v712.Alt
                v717[1] = v726[1]
                v717[2] = v726[2]
                v717[3] = v726[3]
                v717[4] = v726[4]
                v717[5] = v726[5]
                v717[6] = v726[6]
                v717[7] = v726[7]
                v717[8] = v726[8]
                local v727 = v_u_399
                local v728 = v712.Ik
                local v729 = (p630 - v707.At - 0.5) / 0.3
                local v730 = math.clamp(v729, 0, 1)
                v727(v717, v728, v730 * v730 * (3 - v730 * 2))
            end
        else
            local v731 = v712.Ik
            v717[1] = v731[1]
            v717[2] = v731[2]
            v717[3] = v731[3]
            v717[4] = v731[4]
            v717[5] = v731[5]
            v717[6] = v731[6]
            v717[7] = v731[7]
            v717[8] = v731[8]
        end
        if v704 > 0 then
            v_u_410(v712, v717, v_u_40, v704)
            v717[1] = v717[1] * (1 - v704)
        end
        v_u_427(v712, v717)
    end
    local v732 = p628.MoveCFs
    for v733, v734 in p628.Offsets do
        v732[v733] = v633 * v734
    end
    workspace:BulkMoveTo(p628.Parts, v732, Enum.BulkMoveMode.FireCFrameChanged)
    v_u_627(p628, v637, p630)
    v_u_591(p628, v637, v639)
end
local function v_u_753(p736, p737, p738) -- name: stepBoss
    -- upvalues: (ref) v_u_46, (copy) v_u_292, (copy) v_u_735, (copy) v_u_486, (copy) v_u_504
    local v739 = v_u_46
    if v739 == nil then
        return
    elseif v739.Hitbox.Parent == nil then
        v_u_292()
    else
        local v740 = workspace.CurrentCamera
        local v741 = true
        local v742 = v739.Frame
        if v740 and v742 then
            local v743 = v742.Position + Vector3.new(0, 40, 0) - v740.CFrame.Position
            local v744 = v743.Magnitude
            if v744 > 160 then
                local v745 = v740.FieldOfView
                local v746 = math.rad(v745) * 0.85
                local v747 = 130 / v744
                local v748 = v746 + math.atan(v747)
                local v749 = v743:Dot(v740.CFrame.LookVector) / v744
                local v750 = math.min(v748, 3.141592653589793)
                v741 = math.cos(v750) < v749
            end
        end
        v739.SkipDt = v739.SkipDt + p736
        v739.Skips = v739.Skips + 1
        if v741 or (v739.Skips >= 4 or not v739.Posed) then
            local v751 = v739.SkipDt
            local v752 = math.min(v751, 0.25)
            v739.SkipDt = 0
            v739.Skips = 0
            v_u_735(v739, v752, p737, p738)
        end
        v_u_486(v739, p737, p736)
        v_u_504(v739, p737)
    end
end
local function v_u_760(p754, p755) -- name: setModelShown
    -- upvalues: (copy) v_u_19
    if p754.Shown ~= p755 then
        p754.Shown = p755
        for v756, v757 in p754.ModelParts do
            local v758 = v756 == p755
            for _, v759 in v757 do
                v759.Transparency = v758 and (not p754.Armour[v759] or p754.ArmourOn) and (p754.Alpha[v759] or 0) or 1
            end
            if v758 then
                break
            end
            p754.Models[v756]:PivotTo(v_u_19)
        end
        p754.PlacedAt = nil
    end
end
local v_u_761 = {}
local v_u_762 = {
    "Brood",
    "Thick",
    "Queen",
    "Brood",
    "Thick",
    "Spider",
    "Flyer",
    "Brood",
    "Thick"
}
local function v_u_778(p763) -- name: makeSacSet
    -- upvalues: (ref) v_u_34, (copy) v_u_19, (ref) v_u_55, (copy) v_u_15
    local v764 = v_u_34
    local v765
    if v764 then
        v765 = v764:FindFirstChild("Sacs")
    else
        v765 = nil
    end
    if v765 == nil then
        return nil
    end
    local v766 = {
        ["Models"] = {},
        ["ModelParts"] = {},
        ["Alpha"] = {},
        ["Armour"] = {}
    }
    for _, v767 in { "Intact", "Open", "Burst" } do
        local v768 = v765:FindFirstChild(p763 .. "_" .. v767)
        if v768 and v768:IsA("Model") then
            local v769 = v768:Clone()
            local v770 = v769:FindFirstChild("Armour")
            if v770 then
                for _, v771 in v770:GetDescendants() do
                    if not v771:IsA("BasePart") then
                        continue
                    end
                    v766.Armour[v771] = true
                end
            end
            local v772 = {}
            for _, v773 in v769:GetDescendants() do
                if not v773:IsA("BasePart") then
                    continue
                end
                v773.Anchored = true
                v773.CanCollide = false
                v773.CanQuery = false
                v773.CanTouch = false
                v766.Alpha[v773] = v773.Transparency
                v773.Transparency = 1
                table.insert(v772, v773)
            end
            v769:PivotTo(v_u_19)
            v769.Parent = v_u_55
            v766.Models[v767] = v769
            v766.ModelParts[v767] = v772
        else
            warn("BossController: BossAssets.Sacs." .. p763 .. "_" .. v767 .. " missing")
        end
    end
    local v774 = v766.Models.Intact
    if v774 then
        local v775 = v_u_15.SacTrail
        local v776, v777 = pcall(v775, v774)
        if v776 and v777 then
            v777.Stop()
        end
    end
    return v766
end
local function v_u_783() -- name: dropSacPool
    -- upvalues: (copy) v_u_761
    for _, v779 in v_u_761 do
        for _, v780 in v779 do
            for _, v781 in v780.Models do
                v781:Destroy()
            end
        end
    end
    local v782 = v_u_761
    table.clear(v782)
end
local function v_u_791(p784) -- name: giveSacSet
    -- upvalues: (ref) v_u_34, (copy) v_u_19, (copy) v_u_761
    if next(p784.Models) == nil then
        return
    else
        local v785 = {
            ["Models"] = p784.Models,
            ["ModelParts"] = p784.ModelParts,
            ["Alpha"] = p784.Alpha,
            ["Armour"] = p784.Armour
        }
        p784.Models = {}
        p784.ModelParts = {}
        if v_u_34 == nil then
            for _, v786 in v785.Models do
                v786:Destroy()
            end
        else
            for v787, v788 in v785.ModelParts do
                for _, v789 in v788 do
                    v789.Transparency = 1
                end
                v785.Models[v787]:PivotTo(v_u_19)
            end
            local v790 = v_u_761[p784.Type]
            if v790 == nil then
                v790 = {}
                v_u_761[p784.Type] = v790
            end
            table.insert(v790, v785)
        end
    end
end
local function v_u_805(p792) -- name: buildSac
    -- upvalues: (ref) v_u_34, (copy) v_u_761, (copy) v_u_778, (copy) v_u_8, (copy) v_u_19, (ref) v_u_55
    local v793 = v_u_34
    if p792.Built or v793 == nil then
        return
    else
        local v794 = v793:FindFirstChild("BackSacs")
        if v794 == nil then
            return
        else
            local v795 = v_u_761[p792.Type]
            local v796
            if v795 then
                v796 = table.remove(v795)
            else
                v796 = nil
            end
            local v797 = v796 or v_u_778(p792.Type)
            if v797 == nil then
                return
            else
                p792.Built = true
                local v798 = v797.Models
                local v799 = v797.ModelParts
                local v800 = v797.Alpha
                local v801 = v797.Armour
                p792.Models = v798
                p792.ModelParts = v799
                p792.Alpha = v800
                p792.Armour = v801
                local v802 = p792.Part:GetAttribute("Socket")
                if typeof(v802) ~= "number" then
                    v802 = nil
                end
                if v802 ~= 0 then
                    local v803 = v794:FindFirstChild(v_u_8.BackMesh[p792.Type] or "")
                    if v803 and v803:IsA("BasePart") then
                        local v804 = v803:Clone()
                        v804.Anchored = true
                        v804.CanCollide = false
                        v804.CanQuery = false
                        v804.CanTouch = false
                        p792.BackAlpha = v804.Transparency
                        v804.Transparency = 1
                        v804.CFrame = v_u_19
                        v804.Parent = v_u_55
                        p792.Back = v804
                    end
                end
            end
        end
    end
end
local function v_u_816(p806, p807) -- name: setSocket
    -- upvalues: (ref) v_u_46, (copy) v_u_8, (ref) v_u_34, (copy) v_u_19, (ref) v_u_55
    if p806.Socket == p807 and p806.BackLocal ~= nil then
        return
    else
        p806.Socket = p807
        local v808 = p806.Tether
        if v808 then
            v808:Destroy()
            p806.Tether = nil
        end
        p806.BackLocal = nil
        p806.TetherLocal = nil
        p806.OriginLocal = nil
        local v809 = v_u_46
        local v810
        if p807 then
            v810 = v_u_8.Sockets[p807]
        else
            v810 = nil
        end
        if v810 ~= nil and (v809 ~= nil and p807 ~= nil) then
            local v811 = v809.AbdRest:Inverse()
            local v812 = v810.CFrame * CFrame.new(0, v810.Offset[p806.Type] or 0, 0)
            p806.OriginLocal = v811 * v812
            p806.BackLocal = v811 * v812 * CFrame.new(v_u_8.BackCentre[p806.Type] or Vector3.new(0, 0, 0))
            p806.TetherLocal = v811 * v810.CFrame * CFrame.new(v_u_8.TetherCentre[p807])
            local v813
            if v_u_34 then
                v813 = v_u_34:FindFirstChild("BackSacs")
            else
                v813 = nil
            end
            local v814
            if v813 then
                v814 = v813:FindFirstChild("SacTether_" .. tostring(p807))
            else
                v814 = nil
            end
            if v814 and v814:IsA("BasePart") then
                local v815 = v814:Clone()
                v815.Anchored = true
                v815.CanCollide = false
                v815.CanQuery = false
                v815.CanTouch = false
                p806.TetherAlpha = v815.Transparency
                v815.Transparency = 1
                v815.CFrame = v_u_19
                v815.Parent = v_u_55
                p806.Tether = v815
            end
        end
    end
end
local v_u_817 = nil
local v_u_818 = false
local function v_u_824(p819) -- name: addSac
    -- upvalues: (copy) v_u_48, (copy) v_u_8, (ref) v_u_817
    if p819:IsA("BasePart") and not v_u_48[p819] then
        local v820 = p819:GetAttribute("Type")
        if typeof(v820) ~= "string" then
            v820 = nil
        end
        local v821 = v820 or p819.Name
        if v_u_8.BackMesh[v821] == nil and v821 ~= "Queen" then
            warn("BossController: unknown sac type " .. tostring(v821))
        else
            local v822 = {
                ["Part"] = nil,
                ["Type"] = nil,
                ["Built"] = false,
                ["Back"] = nil,
                ["BackAlpha"] = 0,
                ["Tether"] = nil,
                ["TetherAlpha"] = 0,
                ["Socket"] = nil,
                ["Models"] = nil,
                ["ModelParts"] = nil,
                ["Alpha"] = nil,
                ["Shown"] = nil,
                ["Armour"] = nil,
                ["ArmourOn"] = true,
                ["Part"] = p819,
                ["Type"] = v821,
                ["Models"] = {},
                ["ModelParts"] = {},
                ["Alpha"] = {},
                ["Armour"] = {}
            }
            for v823 in v_u_48 do
                if v823.Parent ~= nil then
                    continue
                end
                v_u_817(v823)
            end
            v_u_48[p819] = v822
        end
    else
        return
    end
end
v_u_817 = function(p825)
    -- upvalues: (copy) v_u_48, (copy) v_u_62, (copy) v_u_19, (copy) v_u_14, (copy) v_u_791
    local v826 = v_u_48[p825]
    if v826 ~= nil then
        v_u_48[p825] = nil
        local v827 = v826.Trail
        v826.Trail = nil
        if v827 then
            v_u_62("SacTrail.Stop", v827.Stop)
        end
        local v828 = v826.Idle
        v826.Idle = nil
        if v828 then
            v_u_62("SacIdle.Stop", v828.Stop)
        end
        local v829 = v826.Mark
        if v829 then
            v829.Used = false
            v829.Gui.Enabled = false
            local v830 = v829.Beam
            if v830 then
                v830.Enabled = false
            end
            v829.Part.CFrame = v_u_19
        end
        local v831 = v826.Bar
        if v831 then
            v_u_14.Release(v831)
        end
        v_u_791(v826)
        local v832 = v826.Back
        local v833 = v826.Tether
        if v832 then
            v832:Destroy()
        end
        if v833 then
            v833:Destroy()
        end
    end
end
local function v_u_897(p834) -- name: burstCF
    -- upvalues: (copy) v_u_20, (copy) v_u_75
    local v835 = p834.BurstCF
    if v835 then
        return v835
    end
    local v836 = p834.Part.CFrame.Position
    local v837 = p834.Part:GetAttribute("Yaw")
    if typeof(v837) ~= "number" then
        v837 = nil
    end
    local v838 = v837 or 0
    local v839 = p834.Type == "Queen" and 21 or v_u_20.Footprint
    local v840 = {}
    local v841 = v_u_75(v836.X + 0, v836.Z + 0, v836.Y + 12, 30)
    if v841 then
        local v842 = v841.Y
        local v843 = Vector3.new(0, v842, 0)
        table.insert(v840, v843)
    end
    for v844 = 0, 11 do
        local v845 = v844 / 12 * 3.141592653589793 * 2
        for _, v846 in { 0.3, 0.6, 1 } do
            local v847 = math.cos(v845) * v839 * v846
            local v848 = math.sin(v845) * v839 * v846
            local v849 = v_u_75(v836.X + v847, v836.Z + v848, v836.Y + 12, 30)
            if not v849 then
                continue
            end
            local v850 = v849.Y
            local v851 = Vector3.new(v847, v850, v848)
            table.insert(v840, v851)
        end
    end
    local v852 = CFrame.new(p834.Part.CFrame.Position)
    local v853 = CFrame.Angles
    local v854 = 0
    local v855 = p834.Part:GetAttribute("Yaw")
    if typeof(v855) ~= "number" then
        v855 = nil
    end
    local v856 = v852 * v853(v854, v855 or 0, 0)
    if #v840 >= 6 then
        local v857 = 0
        local v858 = 0
        local v859 = 0
        local v860 = 0
        local v861 = 0
        local v862 = 0
        local v863 = 0
        local v864 = 0
        local v865 = 0
        for _, v866 in v840 do
            v859 = v859 + 1
            v860 = v860 + v866.X
            v861 = v861 + v866.Z
            v862 = v862 + v866.Y
            v863 = v863 + v866.X * v866.X
            v864 = v864 + v866.Z * v866.Z
            v865 = v865 + v866.X * v866.Z
            v857 = v857 + v866.X * v866.Y
            v858 = v858 + v866.Z * v866.Y
        end
        local v867 = v860 / v859
        local v868 = v861 / v859
        local v869 = v862 / v859
        local v870 = v863 / v859 - v867 * v867
        local v871 = v864 / v859 - v868 * v868
        local v872 = v865 / v859 - v867 * v868
        local v873 = v857 / v859 - v867 * v869
        local v874 = v858 / v859 - v868 * v869
        local v875 = v870 * v871 - v872 * v872
        local v876, v877
        if math.abs(v875) > 1e-6 then
            v876 = (v873 * v871 - v874 * v872) / v875
            v877 = (v874 * v870 - v873 * v872) / v875
        else
            v876 = 0
            v877 = 0
        end
        local v878 = v869 - v876 * v867 - v877 * v868
        local v879 = -v876
        local v880 = -v877
        local v881 = Vector3.new(v879, 1, v880).Unit
        local v882 = v881.Y
        local v883 = math.clamp(v882, -1, 1)
        if math.acos(v883) > 0.24434609527920614 then
            local v884 = v881.X
            local v885 = v881.Z
            local v886 = Vector3.new(v884, 0, v885)
            v881 = v886.Magnitude <= 0.0001 and Vector3.new(0, 1, 0) or Vector3.new(0, 0.9702957, 0) + v886.Unit * 0.24192189559966773
        end
        local v887 = (-1 / 0)
        for _, v888 in v840 do
            if v888.X * v888.X + v888.Z * v888.Z > (v839 * 0.6 + 0.01) ^ 2 then
                continue
            end
            local v889 = v888.X
            local v890 = v888.Y - v878
            local v891 = v888.Z
            local v892 = Vector3.new(v889, v890, v891):Dot(v881)
            v887 = math.max(v887, v892)
        end
        local v893 = v887 == (-1 / 0) and 0 or v887
        local v894 = v836.X
        local v895 = v836.Z
        local v896 = Vector3.new(v894, v878, v895) + v881 * (v893 - 0.4 + 0.1)
        v856 = CFrame.new(v896) * CFrame.fromRotationBetweenVectors(Vector3.new(0, 1, 0), v881) * CFrame.Angles(0, v838, 0)
    end
    p834.BurstCF = v856
    return v856
end
local function v_u_907(p898, p899) -- name: sacBar
    -- upvalues: (copy) v_u_14, (copy) v_u_21, (copy) v_u_20
    if p899 then
        local v900 = p898.Bar
        if v900 == nil then
            v900 = v_u_14.Acquire("Sac")
            v900.Name.Text = ("<font color=\"#FF7FA8\">%s</font> Sac"):format(p898.Type)
            v900.Gui.AlwaysOnTop = p898.Type == "Queen"
            p898.Bar = v900
            p898.BarHp = nil
            p898.BarMax = nil
        end
        v900:SetShown(true)
        local v901 = p898.Part.CFrame.Position
        local v902 = Vector3.new(0, 1, 0)
        local v903
        if p898.Type == "Queen" then
            v903 = v_u_21.HitHeight + 14
        else
            v903 = v_u_20.HitHeight + 4
        end
        v900:SetPosition(v901 + v902 * v903)
        local v904 = p898.Part:GetAttribute("Health")
        if typeof(v904) ~= "number" then
            v904 = nil
        end
        local v905 = p898.Part:GetAttribute("MaxHealth")
        if typeof(v905) ~= "number" then
            v905 = nil
        end
        if v904 and (v905 and (v905 > 0 and (v904 ~= p898.BarHp or v905 ~= p898.BarMax))) then
            p898.BarHp = v904
            p898.BarMax = v905
            v900:Set(v904 / v905, ("%d / %d"):format(math.ceil(v904), v905), "")
        end
    else
        local v906 = p898.Bar
        if v906 then
            v_u_14.Release(v906)
            p898.Bar = nil
        end
    end
end
local function v_u_994(p908, p909) -- name: stepSac
    -- upvalues: (copy) v_u_761, (ref) v_u_818, (copy) v_u_805, (ref) v_u_46, (copy) v_u_816, (copy) v_u_49, (copy) v_u_50, (copy) v_u_19, (copy) v_u_760, (copy) v_u_14, (copy) v_u_62, (copy) v_u_20, (copy) v_u_15, (copy) v_u_116, (copy) v_u_83, (copy) v_u_897, (copy) v_u_907
    local v910 = p908.Part
    if not p908.Built then
        local v911 = v_u_761[p908.Type]
        if v911 == nil or #v911 == 0 then
            if v_u_818 then
                return
            end
            v_u_818 = true
        end
        v_u_805(p908)
        if not p908.Built then
            return
        end
    end
    local v912 = v910:GetAttribute("State")
    if typeof(v912) ~= "string" then
        v912 = nil
    end
    local v913 = v912 or "Carried"
    local v914 = v910:GetAttribute("LaunchAt")
    if typeof(v914) ~= "number" then
        v914 = nil
    end
    local v915
    if v913 == "Carried" then
        v915 = true
    elseif v913 == "Flying" and v914 ~= nil then
        v915 = p909 < v914
    else
        v915 = false
    end
    local v916 = v_u_46
    if v915 then
        if v913 == "Carried" then
            local v917 = v_u_816
            local v918 = v910:GetAttribute("Socket")
            if typeof(v918) ~= "number" then
                v918 = nil
            end
            v917(p908, v918)
        end
        local v919 = p908.Back
        local v920 = p908.Tether
        if v916 and (v916.Posed and (p908.BackLocal and p908.OriginLocal)) then
            local v921 = p908.Back
            local v922 = p908.Tether
            if v921 then
                v921.Transparency = p908.BackAlpha
            end
            if v922 then
                v922.Transparency = p908.TetherAlpha
            end
            local v923 = v916.AbdWorld
            if v919 then
                local v924 = v_u_49
                table.insert(v924, v919)
                local v925 = v_u_50
                local v926 = v923 * p908.BackLocal
                table.insert(v925, v926)
            end
            if v920 and p908.TetherLocal then
                local v927 = v_u_49
                table.insert(v927, v920)
                local v928 = v_u_50
                local v929 = v923 * p908.TetherLocal
                table.insert(v928, v929)
            end
            p908.LastOrigin = v923 * p908.OriginLocal
        else
            local v930 = p908.Back
            local v931 = p908.Tether
            if v930 then
                v930.Transparency = 1
                v930.CFrame = v_u_19
            end
            if v931 then
                v931.Transparency = 1
                v931.CFrame = v_u_19
            end
        end
        v_u_760(p908, nil)
        local v932 = p908.Mark
        if v932 then
            v932.Used = false
            v932.Gui.Enabled = false
            local v933 = v932.Beam
            if v933 then
                v933.Enabled = false
            end
            v932.Part.CFrame = v_u_19
        end
        p908.Mark = nil
        local v934 = p908.Bar
        if v934 then
            v_u_14.Release(v934)
            p908.Bar = nil
        end
        local v935 = p908.Trail
        p908.Trail = nil
        if v935 then
            v_u_62("SacTrail.Stop", v935.Stop)
        end
        return
    else
        local v936 = p908.Back
        local v937 = p908.Tether
        if v936 then
            v936.Transparency = 1
            v936.CFrame = v_u_19
        end
        if v937 then
            v937.Transparency = 1
            v937.CFrame = v_u_19
        end
        if v913 == "Flying" then
            local v938 = v910:GetAttribute("From")
            if typeof(v938) ~= "Vector3" then
                v938 = nil
            end
            local v939 = v910:GetAttribute("To")
            if typeof(v939) ~= "Vector3" then
                v939 = nil
            end
            local v940 = v910:GetAttribute("LandAt")
            if typeof(v940) ~= "number" then
                v940 = nil
            end
            if v938 ~= nil and (v939 ~= nil and (v914 ~= nil and v940 ~= nil)) then
                local v941 = CFrame.new(v939)
                local v942 = CFrame.Angles
                local v943 = 0
                local v944 = v910:GetAttribute("Yaw")
                if typeof(v944) ~= "number" then
                    v944 = nil
                end
                local v945 = v941 * v942(v943, v944 or 0, 0)
                if p908.FlyLaunch ~= v914 then
                    p908.FlyLaunch = v914
                    local v946 = p908.LastOrigin
                    if not v946 or (v946.Position - v938).Magnitude >= 40 then
                        v946 = CFrame.new(v938) * v945.Rotation
                    end
                    p908.FlyStart = v946
                end
                local v947 = p908.FlyStart
                local v948 = p909 - v914
                local v949 = v940 - v914
                local v950 = v948 / math.max(v949, 0.05)
                local v951 = math.clamp(v950, 0, 1)
                local v952 = v947.Position.Y
                local v953 = v939.Y
                local v954 = math.max(v952, v953)
                local v955 = v910:GetAttribute("Apex")
                if typeof(v955) ~= "number" then
                    v955 = nil
                end
                local v956 = v954 + (v955 or v_u_20.FlightHeight) - (v952 + v953) / 2
                local v957 = v947.Position:Lerp(v939, v951) + Vector3.new(0, 1, 0) * (4 * v956 * v951 * (1 - v951))
                v_u_760(p908, "Intact")
                local v958 = p908.Models.Intact
                if v958 and p908.Trail == nil then
                    local v959 = v_u_15.SacTrail
                    local v960, v961 = pcall(v959, v958)
                    if not v960 then
                        v961 = nil
                    end
                    p908.Trail = v961
                end
                if v958 then
                    local v962 = v951 * 3.141592653589793
                    local v963 = math.sin(v962)
                    local v964 = CFrame.new(v957)
                    local v965 = v947.Rotation
                    local v966 = v945.Rotation
                    local v967 = math.clamp(v951, 0, 1)
                    v958:PivotTo(v964 * v965:Lerp(v966, v967 * v967 * (3 - v967 * 2)) * CFrame.Angles(v963 * 0.5, 0, v963 * 0.25))
                end
                local v968 = v951 * 0.5 + 0.5
                if p909 < v940 + 0.2 then
                    local v969 = p908.Mark
                    if v969 == nil then
                        v969 = v_u_116(p908.Type == "Queen" and "Queen" or "Sac")
                        local v970 = v_u_83(v939) * CFrame.new(0, 0.15, 0)
                        v969.Part.CFrame = v970
                        v969.Gui.Enabled = true
                        local v971 = v969.Beam
                        if v971 then
                            v971.Enabled = true
                        end
                        p908.Mark = v969
                    end
                    local v972 = v968 > 0.8
                    local v973 = v969.Diameter * 10 * math.clamp(v968, 0, 1)
                    local v974 = math.floor(v973)
                    v969.Grow.Size = UDim2.fromOffset(v974, v974)
                    v969.Stroke.Transparency = v972 and 0 or 0.25
                    v969.Fill.BackgroundTransparency = v972 and 0.65 or 0.8
                else
                    local v975 = p908.Mark
                    if v975 then
                        v975.Used = false
                        v975.Gui.Enabled = false
                        local v976 = v975.Beam
                        if v976 then
                            v976.Enabled = false
                        end
                        v975.Part.CFrame = v_u_19
                    end
                    p908.Mark = nil
                end
                local v977 = p908.Bar
                if v977 then
                    v_u_14.Release(v977)
                    p908.Bar = nil
                end
            end
        else
            local v978 = p908.Mark
            if v978 then
                v978.Used = false
                v978.Gui.Enabled = false
                local v979 = v978.Beam
                if v979 then
                    v979.Enabled = false
                end
                v978.Part.CFrame = v_u_19
            end
            p908.Mark = nil
            local v980 = p908.Trail
            p908.Trail = nil
            if v980 then
                v_u_62("SacTrail.Stop", v980.Stop)
            end
            local v981 = v913 == "Open" and "Open" or (v913 == "Burst" and "Burst" or "Intact")
            local v982 = v910:GetAttribute("Armoured") ~= false
            if v982 ~= p908.ArmourOn then
                p908.ArmourOn = v982
                p908.Shown = nil
            end
            v_u_760(p908, v981)
            local v983
            if v981 == "Burst" then
                v983 = v_u_897(p908)
            else
                local v984 = CFrame.new(p908.Part.CFrame.Position)
                local v985 = CFrame.Angles
                local v986 = 0
                local v987 = p908.Part:GetAttribute("Yaw")
                if typeof(v987) ~= "number" then
                    v987 = nil
                end
                v983 = v984 * v985(v986, v987 or 0, 0)
            end
            if v981 == "Open" and p908.Idle == nil then
                local v988 = v_u_15.SacIdle
                local v989 = p908.Type
                local v990, v991 = pcall(v988, v983, v989)
                if not v990 then
                    v991 = nil
                end
                p908.Idle = v991
            elseif v981 ~= "Open" and p908.Idle then
                local v992 = p908.Idle
                p908.Idle = nil
                if v992 then
                    v_u_62("SacIdle.Stop", v992.Stop)
                end
            end
            if p908.PlacedAt == nil or p908.PlacedAt ~= v983 then
                p908.PlacedAt = v983
                local v993 = p908.Models[v981]
                if v993 then
                    v993:PivotTo(v983)
                end
            end
            v_u_907(p908, v913 == "Landed" and true or v913 == "Open")
            return
        end
    end
end
local function v_u_1000(p995) -- name: stepSacs
    -- upvalues: (ref) v_u_818, (copy) v_u_49, (copy) v_u_50, (copy) v_u_48, (ref) v_u_817, (copy) v_u_62, (copy) v_u_994
    v_u_818 = false
    local v996 = v_u_49
    table.clear(v996)
    local v997 = v_u_50
    table.clear(v997)
    for v998, v999 in v_u_48 do
        if v998.Parent == nil then
            v_u_817(v998)
        else
            v_u_62("sac", v_u_994, v999, p995)
        end
    end
    if #v_u_49 > 0 then
        workspace:BulkMoveTo(v_u_49, v_u_50, Enum.BulkMoveMode.FireCFrameChanged)
    end
end
local function v_u_1006(p1001, p1002, p1003) -- name: onFoot
    -- upvalues: (copy) v_u_30
    local v1004 = v_u_30[p1001]
    if v1004 == nil then
        return
    else
        local v1005 = os.clock()
        v1004.Heard = v1005
        if v1004.Planted and p1003 > 0.001 then
            v1004.From = v1004.Foot
            v1004.To = p1002
            v1004.T0 = v1005
            v1004.Dur = p1003
            v1004.Stepping = true
        else
            v1004.Foot = p1002
            v1004.From = p1002
            v1004.To = p1002
            v1004.Stepping = false
            v1004.Planted = true
        end
    end
end
local function v_u_1076(p1007, p_u_1008, p1009) -- name: onImpact
    -- upvalues: (copy) v_u_22, (copy) v_u_62, (copy) v_u_15, (copy) v_u_11, (copy) v_u_428, (copy) v_u_13, (copy) v_u_432, (copy) v_u_7, (copy) v_u_429, (copy) v_u_431, (copy) v_u_10
    local v_u_1010 = math.max(p1009, 1)
    if p1007 == v_u_22.SacLand then
        v_u_62("SacLand", v_u_15.SacLand, p_u_1008, v_u_1010)
        v_u_11.Play("Ball.Crash", p_u_1008, 1.1, 0.75)
        v_u_11.Play("Ball.Burst", p_u_1008, 0.9, 0.7)
        local v1011 = v_u_428.SacLand
        local v1012 = (workspace.CurrentCamera.CFrame.Position - p_u_1008).Magnitude
        if v1011 ~= nil then
            if v1011[2] > v1012 then
                local v1013 = v_u_13.Impulse
                local v1014 = v1011[1]
                local v1015 = 1 - v1012 / v1011[2]
                v1013(v1014 * math.sqrt(v1015), v1011[3], v1011[4])
            end
        end
    elseif p1007 == v_u_22.Stab then
        v_u_62("Stab", v_u_15.Stab, p_u_1008, v_u_1010)
        v_u_11.Play("Ball.Crash", p_u_1008, 1.2, 0.6)
        local v1016 = v_u_428.Stab
        local v1017 = (workspace.CurrentCamera.CFrame.Position - p_u_1008).Magnitude
        if v1016 ~= nil then
            if v1016[2] > v1017 then
                local v1018 = v_u_13.Impulse
                local v1019 = v1016[1]
                local v1020 = 1 - v1017 / v1016[2]
                v1018(v1019 * math.sqrt(v1020), v1016[3], v1016[4])
            end
        end
    elseif p1007 == v_u_22.Stomp then
        v_u_62("Stomp", v_u_15.Stomp, p_u_1008)
        v_u_11.Play("Thumper.Pound", p_u_1008, 0.9, 0.6)
        local v1021 = v_u_428.Stomp
        local v1022 = (workspace.CurrentCamera.CFrame.Position - p_u_1008).Magnitude
        if v1021 ~= nil then
            if v1021[2] > v1022 then
                local v1023 = v_u_13.Impulse
                local v1024 = v1021[1]
                local v1025 = 1 - v1022 / v1021[2]
                v1023(v1024 * math.sqrt(v1025), v1021[3], v1021[4])
            end
        end
    elseif p1007 == v_u_22.GuardSlam then
        v_u_62("GuardSlam", v_u_15.GuardSlam, p_u_1008, v_u_1010)
        v_u_11.Play("Ball.Crash", p_u_1008, 1.2, 0.55)
        v_u_11.Play("Thumper.Pound", p_u_1008, 1.1, 0.55)
        local v1026 = v_u_428.GuardSlam
        local v1027 = (workspace.CurrentCamera.CFrame.Position - p_u_1008).Magnitude
        if v1026 ~= nil and v1026[2] > v1027 then
            local v1028 = v_u_13.Impulse
            local v1029 = v1026[1]
            local v1030 = 1 - v1027 / v1026[2]
            v1028(v1029 * math.sqrt(v1030), v1026[3], v1026[4])
        end
        local v1031 = v_u_432
        local v1032 = (workspace.CurrentCamera.CFrame.Position - p_u_1008).Magnitude
        if v1032 < v1031[2] then
            local v1033 = v_u_13.Thump
            local v1034 = v1031[1]
            local v1035 = 1 - v1032 / v1031[2]
            v1033(v1034 * math.sqrt(v1035), v1031[3], v1031[4])
            return
        end
    elseif p1007 == v_u_22.Slam then
        v_u_62("Slam", v_u_15.Slam, p_u_1008, v_u_1010)
        v_u_11.Play("Copter.Crash", p_u_1008, 1.2, 0.7)
        local v1036 = v_u_428.Slam
        local v1037 = (workspace.CurrentCamera.CFrame.Position - p_u_1008).Magnitude
        if v1036 ~= nil then
            if v1036[2] > v1037 then
                local v1038 = v_u_13.Impulse
                local v1039 = v1036[1]
                local v1040 = 1 - v1037 / v1036[2]
                v1038(v1039 * math.sqrt(v1040), v1036[3], v1036[4])
            end
        end
    else
        if p1007 == v_u_22.Collapse then
            v_u_11.Play("Boss.Roar", p_u_1008, 1.1, 0.75)
            local v1041 = v_u_428.CollapseBuckle
            local v1042 = (workspace.CurrentCamera.CFrame.Position - p_u_1008).Magnitude
            if v1041 ~= nil and v1041[2] > v1042 then
                local v1043 = v_u_13.Impulse
                local v1044 = v1041[1]
                local v1045 = 1 - v1042 / v1041[2]
                v1043(v1044 * math.sqrt(v1045), v1041[3], v1041[4])
            end
            task.delay(v_u_7.COLLAPSE_HIT, function()
                -- upvalues: (ref) v_u_62, (ref) v_u_15, (copy) p_u_1008, (copy) v_u_1010, (ref) v_u_11, (ref) v_u_428, (ref) v_u_13, (ref) v_u_429, (ref) v_u_431
                v_u_62("Collapse", v_u_15.Collapse, p_u_1008, v_u_1010)
                v_u_11.Play("Copter.Crash", p_u_1008, 1.4, 0.8)
                local v1046 = p_u_1008
                local v1047 = v_u_428.Collapse
                local v1048 = (workspace.CurrentCamera.CFrame.Position - v1046).Magnitude
                if v1047 ~= nil and v1047[2] > v1048 then
                    local v1049 = v_u_13.Impulse
                    local v1050 = v1047[1]
                    local v1051 = 1 - v1048 / v1047[2]
                    v1049(v1050 * math.sqrt(v1051), v1047[3], v1047[4])
                end
                local v1052 = p_u_1008
                local v1053 = v_u_428.CollapseKick
                local v1054 = (workspace.CurrentCamera.CFrame.Position - v1052).Magnitude
                if v1053 ~= nil and v1053[2] > v1054 then
                    local v1055 = v_u_13.Impulse
                    local v1056 = v1053[1]
                    local v1057 = 1 - v1054 / v1053[2]
                    v1055(v1056 * math.sqrt(v1057), v1053[3], v1053[4])
                end
                local v1058 = v_u_429
                local v1059 = p_u_1008
                local v1060 = (workspace.CurrentCamera.CFrame.Position - v1059).Magnitude
                if v1060 < v1058[2] then
                    local v1061 = v_u_13.Thump
                    local v1062 = v1058[1]
                    local v1063 = 1 - v1060 / v1058[2]
                    v1061(v1062 * math.sqrt(v1063), v1058[3], v1058[4])
                end
                task.delay(0.42, function()
                    -- upvalues: (ref) v_u_62, (ref) v_u_15, (ref) p_u_1008, (ref) v_u_1010, (ref) v_u_431, (ref) v_u_13
                    v_u_62("CollapseBounce", v_u_15.CollapseBounce, p_u_1008, v_u_1010)
                    local v1064 = v_u_431
                    local v1065 = p_u_1008
                    local v1066 = (workspace.CurrentCamera.CFrame.Position - v1065).Magnitude
                    if v1066 < v1064[2] then
                        local v1067 = v_u_13.Thump
                        local v1068 = v1064[1]
                        local v1069 = 1 - v1066 / v1064[2]
                        v1067(v1068 * math.sqrt(v1069), v1064[3], v1064[4])
                    end
                end)
            end)
            return
        end
        if p1007 == v_u_22.WebLand then
            local v1070 = CFrame.lookAt(p_u_1008, p_u_1008 + Vector3.new(0, 1, 0))
            if v_u_10.Has("GroundHit") then
                v_u_10.Play("GroundHit", v1070, {
                    ["Scale"] = 2
                })
            end
            v_u_11.Play("Tar.Splat", p_u_1008, 0.9, 1.15)
            local v1071 = v_u_428.WebLand
            local v1072 = (workspace.CurrentCamera.CFrame.Position - p_u_1008).Magnitude
            if v1071 ~= nil then
                if v1071[2] <= v1072 then
                    return
                end
                local v1073 = v_u_13.Impulse
                local v1074 = v1071[1]
                local v1075 = 1 - v1072 / v1071[2]
                v1073(v1074 * math.sqrt(v1075), v1071[3], v1071[4])
            end
        end
    end
end
local function v_u_1091(p1077, p1078) -- name: onPlate
    -- upvalues: (ref) v_u_46, (copy) v_u_7, (copy) v_u_146, (copy) v_u_28, (copy) v_u_10, (copy) v_u_11, (copy) v_u_428, (copy) v_u_13
    local v1079 = v_u_46
    if v1079 and not v1079.PlateHidden[p1077] then
        local v1080 = v_u_7.PLATES[p1077]
        if v1080 ~= nil then
            v1079.PlateHidden[p1077] = true
            for _, v1081 in v1080.Meshes do
                local v1082 = v1079.Meshes[v1081]
                if not v1082 then
                    continue
                end
                v1082.Transparency = 1
            end
        end
    end
    v_u_146(p1078, v_u_28:NextInteger(2, 3))
    local v1083 = CFrame.lookAt
    local v1084 = workspace.CurrentCamera
    local v1085 = v1083(p1078, not v1084 and Vector3.new(0, 0, 0) or v1084.CFrame.Position)
    if v_u_10.Has("GroundHit") then
        v_u_10.Play("GroundHit", v1085, {
            ["Scale"] = 3
        })
    end
    v_u_11.Play("Ball.Crash", p1078, 1, 0.55)
    local v1086 = v_u_428.Plate
    local v1087 = (workspace.CurrentCamera.CFrame.Position - p1078).Magnitude
    if v1086 ~= nil then
        if v1086[2] <= v1087 then
            return
        end
        local v1088 = v_u_13.Impulse
        local v1089 = v1086[1]
        local v1090 = 1 - v1087 / v1086[2]
        v1088(v1089 * math.sqrt(v1090), v1086[3], v1086[4])
    end
end
local v_u_1092 = nil
local function v_u_1131(p1093, p1094) -- name: stepShed
    -- upvalues: (ref) v_u_46, (ref) v_u_55, (ref) v_u_1092, (copy) v_u_75, (copy) v_u_15, (copy) v_u_11, (copy) v_u_428, (copy) v_u_13, (copy) v_u_146, (copy) v_u_433, (copy) v_u_7, (copy) v_u_16
    local v1095 = v_u_46
    if v1095 ~= nil and (v_u_55 ~= nil and v1095.Hitbox.Parent ~= nil) then
        local v1096 = v_u_1092
        if v1096 == nil then
            local v_u_1097 = 0
            local v_u_1098 = 0
            v1096 = {
                ["Folder"] = v_u_55,
                ["Ground"] = v_u_75,
                ["Land"] = function(p1099, p1100) -- name: Land
                    -- upvalues: (ref) v_u_1097, (ref) v_u_15, (ref) v_u_1098, (ref) v_u_11, (ref) v_u_428, (ref) v_u_13
                    local v1101 = os.clock()
                    if v1101 - v_u_1097 < 0.07 then
                        return
                    else
                        v_u_1097 = v1101
                        v_u_15.ShedLand(p1099, p1100)
                        if v1101 - v_u_1098 >= 0.25 then
                            v_u_1098 = v1101
                            v_u_11.Play("Ball.Crash", p1099, 1, 0.5)
                            local v1102 = v_u_428.ShedLand
                            local v1103 = (workspace.CurrentCamera.CFrame.Position - p1099).Magnitude
                            if v1102 ~= nil then
                                if v1102[2] <= v1103 then
                                    return
                                end
                                local v1104 = v_u_13.Impulse
                                local v1105 = v1102[1]
                                local v1106 = 1 - v1103 / v1102[2]
                                v1104(v1105 * math.sqrt(v1106), v1102[3], v1102[4])
                            end
                        end
                    end
                end,
                ["Crack"] = function(p1107, p1108, p1109) -- name: Crack
                    -- upvalues: (ref) v_u_15, (ref) v_u_146, (ref) v_u_11, (ref) v_u_428, (ref) v_u_13, (ref) v_u_433
                    local v1110 = #p1107
                    local v1111 = math.min(v1110, 3)
                    for v1112 = 1, v1111 do
                        local v1113 = v_u_15.ShedBurst
                        local v1114 = v1112 * #p1107 / v1111
                        v1113(p1107[math.ceil(v1114)])
                    end
                    local v1115 = p1107[1]
                    v_u_146(v1115, 2)
                    v_u_11.Play("Ball.Crash", v1115, 0.9, 0.7)
                    if p1108 == 1 then
                        v_u_11.Play("Boss.Roar", v1115, 1.1, 0.75)
                    end
                    local v1116 = v_u_428.ShedCrack
                    local v1117 = (workspace.CurrentCamera.CFrame.Position - v1115).Magnitude
                    if v1116 ~= nil and v1116[2] > v1117 then
                        local v1118 = v_u_13.Impulse
                        local v1119 = v1116[1]
                        local v1120 = 1 - v1117 / v1116[2]
                        v1118(v1119 * math.sqrt(v1120), v1116[3], v1116[4])
                    end
                    if p1108 == 1 or p1108 == p1109 then
                        local v1121 = v_u_433[p1108 == 1 and 1 or 2]
                        local v1122 = (workspace.CurrentCamera.CFrame.Position - v1115).Magnitude
                        if v1122 < v1121[2] then
                            local v1123 = v_u_13.Thump
                            local v1124 = v1121[1]
                            local v1125 = 1 - v1122 / v1121[2]
                            v1123(v1124 * math.sqrt(v1125), v1121[3], v1121[4])
                        end
                    end
                end,
                ["Hide"] = function(p1126) -- name: Hide
                    -- upvalues: (ref) v_u_46, (ref) v_u_7
                    local v1127 = v_u_46
                    if v1127 then
                        if v1127.PlateHidden[p1126] then
                            return
                        end
                        local v1128 = v_u_7.PLATES[p1126]
                        if v1128 == nil then
                            return
                        end
                        v1127.PlateHidden[p1126] = true
                        for _, v1129 in v1128.Meshes do
                            local v1130 = v1127.Meshes[v1129]
                            if not v1130 then
                                continue
                            end
                            v1130.Transparency = 1
                        end
                    end
                end
            }
            v_u_1092 = v1096
        end
        v_u_16.Step(v1095, p1093, p1094, v1096)
    end
end
local function v_u_1146(_, p1132, p1133) -- name: onSacBurst
    -- upvalues: (copy) v_u_62, (copy) v_u_15, (copy) v_u_11, (copy) v_u_428, (copy) v_u_13, (copy) v_u_20, (copy) v_u_28, (copy) v_u_31
    v_u_62("SacBurst", v_u_15.SacBurst, p1132, p1133)
    v_u_11.Play("Ball.Burst", p1132, 1.2, 0.8)
    local v1134 = v_u_428.SacBurst
    local v1135 = (workspace.CurrentCamera.CFrame.Position - p1132).Magnitude
    if v1134 ~= nil and v1134[2] > v1135 then
        local v1136 = v_u_13.Impulse
        local v1137 = v1134[1]
        local v1138 = 1 - v1135 / v1134[2]
        v1136(v1137 * math.sqrt(v1138), v1134[3], v1134[4])
    end
    v_u_11.Play("Worm.Death", p1132, 1, 0.7)
    for _ = 1, v_u_20.BurstSpray do
        local v1139 = v_u_28:NextNumber(0, 6.283185307179586)
        local v1140 = v_u_28:NextNumber(2, 9)
        local v1141 = v_u_31
        local v1142 = math.cos(v1139) * v1140
        local v1143 = v_u_28:NextNumber(1, 7)
        local v1144 = math.sin(v1139) * v1140
        local v1145 = p1132 + Vector3.new(v1142, v1143, v1144)
        table.insert(v1141, v1145)
    end
end
local function v_u_1152(p1147, p1148, p1149) -- name: onWebShot
    -- upvalues: (copy) v_u_199, (copy) v_u_11
    local v1150 = v_u_199()
    v1150.From = p1147
    v1150.To = p1148
    v1150.T0 = os.clock()
    v1150.Dur = math.max(p1149, 0.1)
    local v1151 = (p1148 - p1147).Magnitude * 0.2
    v1150.H = math.min(30, v1151)
    v1150.Part.CFrame = CFrame.new(p1147)
    v1150.Part.Transparency = 0
    v1150.Trail:Clear()
    v1150.Trail.Enabled = true
    v_u_11.Play("Salt.Start", p1147, 1, 0.75)
end
local function v_u_1172(p_u_1153) -- name: onAssets
    -- upvalues: (ref) v_u_34, (copy) v_u_125, (copy) v_u_62, (copy) v_u_15, (ref) v_u_47, (copy) v_u_301, (copy) v_u_48, (copy) v_u_805, (copy) v_u_4, (copy) v_u_762, (copy) v_u_778, (copy) v_u_761, (copy) v_u_35, (copy) v_u_175, (copy) v_u_292, (ref) v_u_817, (copy) v_u_56, (copy) v_u_783
    local v1154 = p_u_1153:GetAttribute("Parts")
    if typeof(v1154) ~= "number" then
        v1154 = nil
    end
    local v1155 = v1154 or 0
    local v1156 = os.clock()
    local v1157 = false
    while p_u_1153.Parent ~= nil and #p_u_1153:GetDescendants() < v1155 do
        if not v1157 and os.clock() - v1156 > 30 then
            warn(("BossController: still waiting for the boss\'s models (%d of %d)"):format(#p_u_1153:GetDescendants(), v1155))
            v1157 = true
        end
        task.wait(0.1)
    end
    if p_u_1153.Parent ~= nil then
        v_u_34 = p_u_1153
        v_u_125()
        v_u_62("BossFx.Prewarm", v_u_15.Prewarm)
        local v1158 = v_u_47
        if v1158 and v1158.Parent then
            v_u_301(v1158)
        end
        for _, v1159 in v_u_48 do
            v_u_805(v1159)
        end
        task.spawn(function()
            -- upvalues: (ref) v_u_4, (copy) p_u_1153
            local v1160 = v_u_4.PreloadAsync
            local v1161 = v_u_4
            local v1162 = { p_u_1153 }
            pcall(v1160, v1161, v1162)
        end)
        task.spawn(function()
            -- upvalues: (ref) v_u_762, (ref) v_u_34, (copy) p_u_1153, (ref) v_u_778, (ref) v_u_761, (ref) v_u_35, (ref) v_u_175
            for _, v1163 in v_u_762 do
                if v_u_34 ~= p_u_1153 then
                    return
                end
                local v1164 = v_u_778(v1163)
                if v1164 then
                    local v1165 = v_u_761[v1163] or {}
                    v_u_761[v1163] = v1165
                    table.insert(v1165, v1164)
                end
                task.wait(0.25)
            end
            while v_u_34 == p_u_1153 and (#v_u_35 < 3 and v_u_175()) do
                task.wait(0.2)
            end
        end)
        local v_u_1166 = nil
        v_u_1166 = p_u_1153.AncestryChanged:Connect(function()
            -- upvalues: (copy) p_u_1153, (ref) v_u_1166, (ref) v_u_34, (ref) v_u_292, (ref) v_u_48, (ref) v_u_817, (ref) v_u_56, (ref) v_u_35, (ref) v_u_783
            if p_u_1153.Parent == nil then
                v_u_1166:Disconnect()
                if v_u_34 == p_u_1153 then
                    v_u_34 = nil
                    v_u_292()
                    for v1167 in v_u_48 do
                        v_u_817(v1167)
                    end
                    for _, v1168 in v_u_56 do
                        v1168.Part:Destroy()
                    end
                    local v1169 = v_u_56
                    table.clear(v1169)
                    for _, v1170 in v_u_35 do
                        v1170.Model:Destroy()
                    end
                    local v1171 = v_u_35
                    table.clear(v1171)
                    v_u_783()
                end
            else
                return
            end
        end)
    end
end
local function v_u_1181(p_u_1173) -- name: watchBoss
    -- upvalues: (ref) v_u_51, (copy) v_u_301, (copy) v_u_824, (ref) v_u_47, (copy) v_u_292, (copy) v_u_48, (ref) v_u_817
    if v_u_51 ~= p_u_1173 then
        v_u_51 = p_u_1173
        local function v1176(p1174) -- name: child
            -- upvalues: (ref) v_u_301, (ref) v_u_824
            if p1174.Name == "Spider" and p1174:IsA("BasePart") then
                v_u_301(p1174)
            elseif p1174.Name == "Sacs" then
                p1174.ChildAdded:Connect(v_u_824)
                for _, v1175 in p1174:GetChildren() do
                    v_u_824(v1175)
                end
            end
        end
        p_u_1173.ChildAdded:Connect(v1176)
        for _, v1177 in p_u_1173:GetChildren() do
            if v1177.Name == "Spider" and v1177:IsA("BasePart") then
                v_u_301(v1177)
            else
                if v1177.Name ~= "Sacs" then
                    continue
                end
                v1177.ChildAdded:Connect(v_u_824)
                for _, v1178 in v1177:GetChildren() do
                    v_u_824(v1178)
                end
            end
        end
        local v_u_1179 = nil
        v_u_1179 = p_u_1173.AncestryChanged:Connect(function()
            -- upvalues: (copy) p_u_1173, (ref) v_u_1179, (ref) v_u_51, (ref) v_u_47, (ref) v_u_292, (ref) v_u_48, (ref) v_u_817
            if p_u_1173.Parent == nil then
                v_u_1179:Disconnect()
                if v_u_51 == p_u_1173 then
                    v_u_51 = nil
                    v_u_47 = nil
                    v_u_292()
                    for v1180 in v_u_48 do
                        v_u_817(v1180)
                    end
                end
            end
        end)
    end
end
local function v_u_1185(p1182) -- name: stepWebSlow
    -- upvalues: (copy) v_u_27, (ref) v_u_44, (copy) v_u_12, (copy) v_u_9
    local v1183 = v_u_27:GetAttribute("WebUntil")
    local v1184
    if typeof(v1183) == "number" then
        v1184 = p1182 < v1183
    else
        v1184 = false
    end
    if v1184 ~= v_u_44 then
        v_u_44 = v1184
        if v1184 then
            v_u_12.Set("Web", v_u_9.Web.Slow)
            return
        end
        v_u_12.Clear("Web")
    end
end
local function v_u_1190(p1186) -- name: step
    -- upvalues: (ref) v_u_37, (copy) v_u_62, (copy) v_u_753, (copy) v_u_1000, (copy) v_u_1131, (copy) v_u_162, (copy) v_u_191, (copy) v_u_203, (copy) v_u_209, (copy) v_u_1185
    local v1187 = math.min(p1186, 0.1)
    local v1188 = workspace:GetServerTimeNow()
    local v1189 = os.clock()
    v_u_37 = 3
    v_u_62("boss", v_u_753, v1187, v1188, v1189)
    v_u_62("sacs", v_u_1000, v1188)
    v_u_62("shed", v_u_1131, v1187, v1188)
    v_u_62("chunks", v_u_162, v1187)
    v_u_62("webs", v_u_191)
    v_u_62("globs", v_u_203)
    v_u_62("pops", v_u_209)
    v_u_62("web slow", v_u_1185, v1188)
end
function v_u_36.Init() -- name: Init
    -- upvalues: (ref) v_u_55, (copy) v_u_6, (copy) v_u_62, (copy) v_u_1006, (copy) v_u_1076, (copy) v_u_186, (copy) v_u_1152, (copy) v_u_1091, (copy) v_u_1146, (copy) v_u_15, (copy) v_u_2, (copy) v_u_1172, (copy) v_u_1181, (copy) v_u_3, (copy) v_u_1190, (copy) v_u_18, (copy) v_u_27, (copy) v_u_36
    v_u_55 = Instance.new("Folder")
    v_u_55.Name = "Boss_Local"
    v_u_55.Parent = workspace
    v_u_6.Foot.OnClientEvent:Connect(function(p1191, p1192, p1193)
        -- upvalues: (ref) v_u_62, (ref) v_u_1006
        v_u_62("Foot", v_u_1006, p1191, p1192, p1193)
    end)
    v_u_6.Impact.OnClientEvent:Connect(function(p1194, p1195, p1196)
        -- upvalues: (ref) v_u_62, (ref) v_u_1076
        v_u_62("Impact", v_u_1076, p1194, p1195, p1196)
    end)
    v_u_6.Web.OnClientEvent:Connect(function(p1197, p1198, p1199)
        -- upvalues: (ref) v_u_62, (ref) v_u_186
        v_u_62("Web", v_u_186, p1197, p1198, p1199)
    end)
    v_u_6.WebShot.OnClientEvent:Connect(function(p1200, p1201, p1202)
        -- upvalues: (ref) v_u_62, (ref) v_u_1152
        v_u_62("WebShot", v_u_1152, p1200, p1201, p1202)
    end)
    v_u_6.Plate.OnClientEvent:Connect(function(p1203, p1204)
        -- upvalues: (ref) v_u_62, (ref) v_u_1091
        v_u_62("Plate", v_u_1091, p1203, p1204)
    end)
    v_u_6.SacBurst.OnClientEvent:Connect(function(p1205, p1206, p1207)
        -- upvalues: (ref) v_u_62, (ref) v_u_1146
        v_u_62("SacBurst", v_u_1146, p1205, p1206, p1207)
    end)
    v_u_6.Hatch.OnClientEvent:Connect(function(_, p1208)
        -- upvalues: (ref) v_u_62, (ref) v_u_15
        local v1209 = workspace.CurrentCamera
        if (p1208 - (not v1209 and Vector3.new(0, 0, 0) or v1209.CFrame.Position)).Magnitude < 400 then
            v_u_62("SacHatch", v_u_15.SacHatch, p1208)
        end
    end)
    v_u_2.ChildAdded:Connect(function(p1210)
        -- upvalues: (ref) v_u_1172
        if p1210.Name == "BossAssets" then
            v_u_1172(p1210)
        end
    end)
    local v1211 = v_u_2:FindFirstChild("BossAssets")
    if v1211 then
        task.spawn(v_u_1172, v1211)
    end
    workspace.ChildAdded:Connect(function(p1212)
        -- upvalues: (ref) v_u_1181
        if p1212.Name == "Boss" then
            v_u_1181(p1212)
        end
    end)
    local v1213 = workspace:FindFirstChild("Boss")
    if v1213 then
        v_u_1181(v1213)
    end
    v_u_3.RenderStepped:Connect(function(p1214)
        -- upvalues: (ref) v_u_1190, (ref) v_u_18
        local v1215 = os.clock()
        v_u_1190(p1214)
        v_u_18.Time_("boss", v1215)
    end)
    if v_u_3:IsStudio() then
        task.spawn(function()
            -- upvalues: (ref) v_u_27, (ref) v_u_36
            while true do
                task.wait(1)
                local v1216
                if v_u_27:GetAttribute("BossIkReset") == true then
                    v1216 = true
                else
                    v1216 = false
                end
                if v1216 then
                    v_u_27:SetAttribute("BossIkReset", nil)
                end
                v_u_27:SetAttribute("BossIk", v_u_36.IkStats(v1216))
            end
        end)
    end
end
return v_u_36
