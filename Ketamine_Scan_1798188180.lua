local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v4 = script.Parent:WaitForChild("Shared")
local v_u_5 = require(script.Parent:WaitForChild("Puddles"))
local v6 = require(v4:WaitForChild("CombatConfig"))
local v_u_7 = require(game:GetService("ReplicatedStorage"):WaitForChild("Services"):WaitForChild("ViewmodelService"):WaitForChild("CameraShake"))
local v_u_8 = require(v4:WaitForChild("CombatPackets"))
local v_u_9 = require(v4:WaitForChild("PlayBounds"))
local v_u_10 = require(script.Parent:WaitForChild("VFX"))
local v_u_11 = require(v_u_2:WaitForChild("Services"):WaitForChild("AudioService"):WaitForChild("Sfx"))
local v_u_12 = v6.GrenadeLauncher
local v_u_13 = v6.GrenadeKinds
local v_u_14 = v6.Molotov
local v_u_15 = {
    "Grenade",
    "FragGrenade",
    "MolotovBottle",
    "ClusterCanister"
}
local v_u_16 = {
    Color3.fromRGB(78, 84, 52),
    Color3.fromRGB(70, 78, 50),
    Color3.fromRGB(70, 110, 60),
    Color3.fromRGB(105, 108, 99)
}
local v_u_17 = CFrame.new(0, -400, 0)
local v_u_18 = {
    4,
    2,
    2,
    2
}
local v19 = {}
local v_u_20 = nil
local v_u_21 = {}
local v_u_22 = {}
local v_u_23 = {
    {},
    {},
    {},
    {}
}
local v_u_24 = RaycastParams.new()
v_u_24.FilterType = Enum.RaycastFilterType.Exclude
v_u_24.IgnoreWater = true
local v_u_25 = {}
local v_u_26 = 0
local v_u_27 = { "WormSwarm_Local", "WormBalls_Local", "WormSnakes_Local" }
local function v_u_31(p28) -- name: newFallback
    -- upvalues: (copy) v_u_15, (copy) v_u_13, (copy) v_u_16
    local v29 = Instance.new("Model")
    v29.Name = v_u_15[p28]
    local v30 = Instance.new("Part")
    v30.Name = "Body"
    v30.Shape = Enum.PartType.Ball
    v30.Size = Vector3.new(1, 1, 1) * (v_u_13[p28].Radius * 2)
    v30.Color = v_u_16[p28]
    v30.Material = Enum.Material.SmoothPlastic
    v30.Parent = v29
    v29.PrimaryPart = v30
    return v29
end
local function v_u_36(p32) -- name: newModel
    -- upvalues: (copy) v_u_21, (copy) v_u_31, (copy) v_u_15
    local v33 = v_u_21[p32]
    if v33 == nil then
        return v_u_31(p32)
    end
    if v33:IsA("Model") then
        return v33:Clone()
    end
    local v34 = Instance.new("Model")
    v34.Name = v_u_15[p32]
    local v35 = v33:Clone()
    v35.Parent = v34
    v34.PrimaryPart = v35
    return v34
end
local function v_u_51(p37) -- name: buildPooled
    -- upvalues: (copy) v_u_36, (copy) v_u_21, (copy) v_u_17, (ref) v_u_20, (copy) v_u_10, (copy) v_u_23
    local v38 = v_u_36(p37)
    local v39 = {}
    local v40 = {}
    local v41 = nil
    for _, v42 in v38:GetDescendants() do
        if v42:IsA("BasePart") then
            v42.Anchored = true
            v42.CanCollide = false
            v42.CanQuery = false
            v42.CanTouch = false
            table.insert(v39, v42)
            local v43 = v42.Transparency
            table.insert(v40, v43)
        else
            if not v42:IsA("Attachment") or v42.Name ~= "Flame" then
                continue
            end
            v41 = v42
        end
    end
    local v44 = {
        ["Kind"] = nil,
        ["Model"] = nil,
        ["Flame"] = nil,
        ["Parts"] = nil,
        ["Rest"] = nil,
        ["Fallback"] = nil,
        ["Busy"] = false,
        ["Kind"] = p37,
        ["Model"] = v38,
        ["Parts"] = v39,
        ["Rest"] = v40,
        ["Fallback"] = v_u_21[p37] == nil
    }
    v38:PivotTo(v_u_17)
    v38.Parent = v_u_20.GetEffectsFolder()
    if p37 == 3 then
        local v45
        if v41 then
            v45 = v41.Parent
        else
            v45 = v38.PrimaryPart or v39[1]
        end
        if v45 and v45:IsA("BasePart") then
            local v46 = v_u_10.Attach
            local v47 = "RagFlame"
            local v48
            if v41 then
                v48 = v41.CFrame
            else
                v48 = CFrame.new(0, 0.6, 0)
            end
            v44.Flame = v46(v47, v45, v48)
        end
    end
    for _, v49 in v44.Parts do
        v49.Transparency = 1
    end
    if v44.Flame then
        v44.Flame:SetEnabled(false)
    end
    local v50 = v_u_23[p37]
    table.insert(v50, v44)
    return v44
end
local function v_u_57(p52, p53) -- name: useTemplate
    -- upvalues: (copy) v_u_21, (copy) v_u_23, (copy) v_u_18, (copy) v_u_51
    v_u_21[p52] = p53
    local v54 = v_u_23[p52]
    for v55 = #v54, 1, -1 do
        local v56 = v54[v55]
        if not v56.Fallback or v56.Busy then
            continue
        end
        if v56.Flame then
            v56.Flame:Destroy()
        end
        v56.Model:Destroy()
        table.remove(v54, v55)
    end
    while #v54 < v_u_18[p52] do
        v_u_51(p52)
    end
end
local function v_u_61(p58) -- name: acquire
    -- upvalues: (copy) v_u_21, (copy) v_u_2, (copy) v_u_15, (copy) v_u_57, (copy) v_u_23, (copy) v_u_51
    if v_u_21[p58] == nil then
        local v59 = v_u_2:FindFirstChild("Assets")
        if v59 then
            v59 = v59:FindFirstChild(v_u_15[p58])
        end
        if not (v59 and (v59:IsA("Model") or v59:IsA("BasePart"))) then
            v59 = nil
        end
        if v59 then
            v_u_57(p58, v59)
        end
    end
    for _, v60 in v_u_23[p58] do
        if v60.Busy then
            continue
        end
        return v60
    end
    return v_u_51(p58)
end
local function v_u_67(p62) -- name: release
    -- upvalues: (copy) v_u_21, (copy) v_u_23
    local v63 = p62.Pooled
    for _, v64 in v63.Parts do
        v64.Transparency = 1
    end
    if v63.Flame then
        v63.Flame:SetEnabled(false)
    end
    v63.Busy = false
    if v63.Fallback and v_u_21[v63.Kind] ~= nil then
        local v65 = v_u_23[v63.Kind]
        local v66 = table.find(v65, v63)
        if v66 then
            table.remove(v65, v66)
        end
        if v63.Flame then
            v63.Flame:Destroy()
        end
        v63.Model:Destroy()
    end
end
local function v_u_82(p68) -- name: refreshFilter
    -- upvalues: (copy) v_u_25, (ref) v_u_20, (copy) v_u_27, (copy) v_u_1, (copy) v_u_9, (copy) v_u_24, (ref) v_u_26
    local v69 = v_u_25
    table.clear(v69)
    local v70 = v_u_25
    local v71 = v_u_20.GetEffectsFolder
    table.insert(v70, v71())
    local v72 = v_u_25
    local v73 = workspace.CurrentCamera
    table.insert(v72, v73)
    for _, v74 in v_u_27 do
        local v75 = workspace:FindFirstChild(v74)
        if not v75 then
            continue
        end
        local v76 = v_u_25
        table.insert(v76, v75)
    end
    for _, v77 in v_u_1:GetPlayers() do
        if not v77.Character then
            continue
        end
        local v78 = v_u_25
        local v79 = v77.Character
        table.insert(v78, v79)
    end
    local v80 = v_u_9.Border()
    if v80 then
        local v81 = v_u_25
        table.insert(v81, v80)
    end
    v_u_24.FilterDescendantsInstances = v_u_25
    v_u_26 = p68 + 0.5
end
local function v_u_97(p83, p84, p85, p86) -- name: cast
    -- upvalues: (copy) v_u_24
    local v87 = p84 / p85
    local v88 = p86.Radius
    local v89 = p86.Gap
    local v90 = workspace:Spherecast(p83, v88, p84, v_u_24)
    if v90 and (v90.Distance >= 0.001 or p84:Dot(v90.Normal) < 0) then
        local v91 = v90.Normal
        if v91 ~= v91 or v91.Magnitude < 0.5 then
            v91 = -v87
        end
        local v92 = v90.Distance
        local v93 = math.clamp(v92, 0, p85)
        return v93, p83 + v87 * v93 + v91 * v89, v91
    end
    local v94 = workspace:Raycast(p83, p84 + v87 * v88, v_u_24)
    if not v94 then
        return nil, p83, v87
    end
    local v95 = v94.Normal
    if v95.Magnitude < 0.5 then
        v95 = -v87
    end
    local v96 = v94.Distance - v88
    return math.clamp(v96, 0, p85), v94.Position + v95 * (v88 + v89), v95
end
local function v_u_110(p98, p99, p100) -- name: touch
    local v101 = p98.Cfg
    p98.Pos = p99
    p98.TouchAge = 0
    p98.Normal = p100
    local v102 = p98.Vel
    local v103 = v102:Dot(p100)
    if v103 >= 0 then
        return
    else
        local v104 = v102 - p100 * v103
        local v105 = -v103 * v101.Restitution
        if v101.RestSpeed <= v105 then
            p98.Vel = v104 * v101.Friction + p100 * v105
            p98.Rolling = false
            return
        else
            if not p98.Rolling then
                v104 = v104 * v101.Friction
            end
            local v106 = v101.Gravity
            local v107 = 1 - p100.Y * p100.Y
            local v108 = math.max(v107, 0)
            local v109 = v106 * math.sqrt(v108)
            if v104.Magnitude < v101.RestSpeed and (p100.Y > 0 and v109 <= v101.RollDecel) then
                p98.Vel = Vector3.new(0, 0, 0)
                p98.Rolling = false
                p98.Resting = true
            else
                p98.Vel = v104
                p98.Rolling = true
            end
        end
    end
end
local function v_u_126(p111, p112) -- name: physics
    -- upvalues: (copy) v_u_97, (ref) v_u_20, (copy) v_u_110
    local v113 = p111.Cfg
    local v114 = v113.Radius
    p111.TouchAge = p111.TouchAge + p112
    if p111.Rolling then
        if p111.TouchAge > v113.RollMemory then
            p111.Rolling = false
        else
            local v115 = p111.Vel.Magnitude
            if v115 > 1e-6 then
                local v116 = p111.Vel
                local v117 = v115 - v113.RollDecel * p112
                p111.Vel = v116 * (math.max(v117, 0) / v115)
            end
        end
    end
    local v118 = p111.Vel
    local v119 = -v113.Gravity
    p111.Vel = v118 + Vector3.new(0, v119, 0) * p112
    for _ = 1, 3 do
        local v120 = p111.Vel * p112
        local v121 = v120.Magnitude
        if v121 >= 0.00001 then
            local v122, v123, v124 = v_u_97(p111.Pos, v120, v121, v113)
            if p111.Ahead and v113.ContactFuse ~= false then
                local _, v125 = v_u_20.RaycastWorms(p111.Pos, v120 / v121, (v122 or v121) + v114)
                if v125 then
                    p111.Pos = v125
                    p111.Frozen = true
                    return
                end
            end
            if v122 == nil then
                p111.Pos = p111.Pos + v120
                return
            end
            p112 = p112 * (1 - v122 / v121)
            if v113.Shatter then
                p111.Pos = v123
                p111.Frozen = true
                return
            end
            v_u_110(p111, v123, v124)
            if not p111.Resting then
                continue
            end
        end
        return
    end
end
local function v_u_134(p127, p128) -- name: spin
    local v129 = p127.Vel
    local v130 = v129.Magnitude
    if v130 >= 0.05 then
        local v131, v132
        if p127.Rolling then
            v131 = p127.Normal:Cross(v129)
            v132 = v130 / p127.Cfg.Radius
        else
            v131 = (Vector3.new(0, 1, 0)):Cross(v129)
            v132 = 9
        end
        local v133 = v131.Magnitude
        if v133 > 0.0001 then
            p127.Rot = CFrame.fromAxisAngle(v131 / v133, v132 * p128) * p127.Rot
        end
    end
end
local function v_u_148(p135, p136, p137, p138, p139, p140) -- name: spawn
    -- upvalues: (copy) v_u_22, (copy) v_u_67, (copy) v_u_61, (copy) v_u_13, (copy) v_u_82
    local v141 = v_u_22[p135]
    if v141 then
        v_u_67(v141)
    end
    local v142 = v_u_61(p136)
    v142.Busy = true
    local v143
    if p138.Magnitude > 0.001 then
        v143 = CFrame.lookAt(Vector3.new(0, 0, 0), p138)
    else
        v143 = CFrame.identity
    end
    local v144 = not p139 and Vector3.new(0, 0, 0) or p139 - p137
    local v145 = {
        ["Pooled"] = nil,
        ["Kind"] = nil,
        ["Cfg"] = nil,
        ["Pos"] = nil,
        ["Vel"] = nil,
        ["Rot"] = nil,
        ["Age"] = 0,
        ["Offset"] = nil,
        ["Blend"] = 0.15,
        ["Normal"] = Vector3.new(0, 1, 0),
        ["TouchAge"] = (1 / 0),
        ["Rolling"] = false,
        ["Resting"] = false,
        ["Frozen"] = false,
        ["Local"] = nil,
        ["Ahead"] = nil,
        ["Settled"] = false,
        ["LastSound"] = 0,
        ["Pooled"] = v142,
        ["Kind"] = p136,
        ["Cfg"] = v_u_13[p136],
        ["Pos"] = p137,
        ["Vel"] = p138,
        ["Rot"] = v143,
        ["Offset"] = v144,
        ["Local"] = p140,
        ["Ahead"] = p140
    }
    v142.Model:PivotTo(v143 + (p137 + v144))
    for v146, v147 in v142.Parts do
        v147.Transparency = v142.Rest[v146]
    end
    if v142.Flame then
        v142.Flame:SetEnabled(true)
    end
    v_u_22[p135] = v145
    v_u_82(os.clock())
    return v145
end
local function v_u_164(p149, p150, p151, p152, p153, p154) -- name: onBounce
    -- upvalues: (copy) v_u_13, (copy) v_u_22, (copy) v_u_148, (copy) v_u_11
    if v_u_13[p154] ~= nil then
        local v155 = v_u_13[p154]
        local v156 = ("%*:%*:%*"):format(p149, p150, p154)
        local v157 = v_u_22[v156]
        if v157 == nil then
            v157 = v_u_148(v156, p154, p151, p152, nil, false)
        else
            local v158 = v157.Pos + v157.Offset - p151
            v157.Offset = v158.Magnitude >= 25 and Vector3.new(0, 0, 0) or v158
            v157.Blend = 0.1
            v157.Pos = p151
            v157.Vel = p152
            v157.Ahead = false
            v157.Frozen = false
            v157.Settled = false
            v157.Rot = v157.Rot:Orthonormalize()
        end
        v157.Resting = false
        v157.Rolling = false
        local v159 = p152.Magnitude
        if v159 < v155.RestSpeed then
            v157.Vel = Vector3.new(0, 0, 0)
            v157.Rolling = false
            v157.Resting = true
        else
            if p152:Dot(p153) < v155.RestSpeed then
                v157.Rolling = true
                v157.Normal = p153
            end
            v157.TouchAge = 0
        end
        local v160 = v157.Rolling
        local v161 = os.clock()
        if v159 >= v157.Cfg.RestSpeed then
            if v161 - v157.LastSound < 0.1 then
                return
            end
            v157.LastSound = v161
            local v162 = v159 / 40
            local v163 = math.clamp(v162, 0.15, 1) * (v160 and 0.5 or 1)
            v_u_11.Play("Grenade.Bounce", p151, v163)
        end
    end
end
local function v_u_167(p165) -- name: molotovEffect
    -- upvalues: (copy) v_u_5, (copy) v_u_10, (copy) v_u_14, (copy) v_u_11
    local v166 = v_u_5.GroundFrame(p165)
    v_u_10.Play("MolotovBurst", CFrame.lookAt(v166.Position, v166.Position + v166.UpVector))
    v_u_5.Spawn("Fire", v166.Position, v_u_14.FireRadius, v_u_14.FireTime)
    v_u_11.Play(v_u_11.Has("Molotov.Shatter") and "Molotov.Shatter" or "Grenade.Bounce", p165)
    if v_u_11.Has("Molotov.Ignite") then
        v_u_11.Play("Molotov.Ignite", p165)
    end
end
local function v_u_169(p168) -- name: fragEffect
    -- upvalues: (copy) v_u_11, (copy) v_u_10, (copy) v_u_7
    if (workspace.CurrentCamera.CFrame.Position - p168).Magnitude > 160 then
        v_u_11.Play(v_u_11.Has("Grenade.Explode.Distant") and "Grenade.Explode.Distant" or "Explosion.Distant", p168)
    else
        v_u_11.Play(v_u_11.Has("Frag.Explode") and "Frag.Explode" or (v_u_11.Has("Grenade.Explode") and "Grenade.Explode" or "Explosion"), p168)
    end
    v_u_10.Play("FragExplosion", CFrame.lookAt(p168, p168 + Vector3.new(0, 1, 0)))
    v_u_7.Blast(p168, 0.9750000000000001, 34, 0.3)
end
local function v_u_171(p170) -- name: explosionEffect
    -- upvalues: (copy) v_u_11, (copy) v_u_10, (copy) v_u_7
    if (workspace.CurrentCamera.CFrame.Position - p170).Magnitude > 160 then
        if v_u_11.Has("Grenade.Explode.Distant") then
            v_u_11.Play("Grenade.Explode.Distant", p170)
        else
            v_u_11.Play("Explosion.Distant", p170, 0.7)
        end
    elseif v_u_11.Has("Grenade.Explode") then
        v_u_11.Play("Grenade.Explode", p170)
    else
        v_u_11.Play("Explosion", p170, 0.8)
    end
    v_u_10.Play("GrenadeExplosion", CFrame.lookAt(p170, p170 + Vector3.new(0, 1, 0)))
    v_u_7.Blast(p170, 0.52, 22, 0.3)
end
local function v_u_185(p172) -- name: step
    -- upvalues: (copy) v_u_22, (ref) v_u_26, (copy) v_u_82, (copy) v_u_67, (copy) v_u_126, (copy) v_u_134
    if next(v_u_22) ~= nil then
        local v173 = os.clock()
        if v_u_26 <= v173 then
            v_u_82(v173)
        end
        for v174, v175 in v_u_22 do
            v175.Age = v175.Age + p172
            if v175.Age > v175.Cfg.MaxLifetime + 1 then
                v_u_67(v175)
                v_u_22[v174] = nil
            else
                local v176 = not (v175.Resting or v175.Frozen)
                if v176 then
                    local v177 = v175.Vel.Magnitude * p172 / v175.Cfg.MaxMove
                    local v178 = math.ceil(v177)
                    local v179 = v175.Cfg.MaxSubsteps
                    local v180 = math.clamp(v178, 1, v179)
                    local v181 = p172 / v180
                    for _ = 1, v180 do
                        v_u_126(v175, v181)
                        if not (v175.Resting or v175.Frozen) then
                            continue
                        end
                    end
                    v_u_134(v175, p172)
                end
                if v175.Offset == Vector3.new(0, 0, 0) then
                    if v175.Settled then
                        continue
                    end
                else
                    local v182 = v175.Offset
                    local v183 = p172 / v175.Blend
                    v175.Offset = v182 * (1 - math.clamp(v183, 0, 1))
                    if v175.Offset:Dot(v175.Offset) < 0.0001 then
                        v175.Offset = Vector3.new(0, 0, 0)
                    end
                end
                v175.Pooled.Model:PivotTo(v175.Rot + (v175.Pos + v175.Offset))
                local v184 = not v176
                if v184 then
                    v184 = v175.Offset == Vector3.new(0, 0, 0)
                end
                v175.Settled = v184
            end
        end
    end
end
function v19.Init(p186) -- name: Init
    -- upvalues: (ref) v_u_20, (copy) v_u_13, (copy) v_u_21, (copy) v_u_2, (copy) v_u_15, (copy) v_u_18, (copy) v_u_51, (copy) v_u_57, (copy) v_u_10, (copy) v_u_5, (copy) v_u_8, (copy) v_u_1, (copy) v_u_22, (copy) v_u_148, (copy) v_u_11, (copy) v_u_164, (copy) v_u_67, (copy) v_u_167, (copy) v_u_169, (copy) v_u_171, (copy) v_u_3, (copy) v_u_185
    v_u_20 = p186
    for v_u_187 in v_u_13 do
        local v188 = v_u_21
        local v189 = v_u_2:FindFirstChild("Assets")
        if v189 then
            v189 = v189:FindFirstChild(v_u_15[v_u_187])
        end
        if not (v189 and (v189:IsA("Model") or v189:IsA("BasePart"))) then
            v189 = nil
        end
        v188[v_u_187] = v189
        for _ = 1, v_u_18[v_u_187] do
            v_u_51(v_u_187)
        end
        if v_u_21[v_u_187] ~= nil then
            break
        end
        task.spawn(function()
            -- upvalues: (ref) v_u_2, (ref) v_u_15, (copy) v_u_187, (ref) v_u_21, (ref) v_u_57
            local v190 = v_u_2:WaitForChild("Assets", 10)
            if v190 then
                v190 = v190:WaitForChild(v_u_15[v_u_187], 10)
            end
            if v190 and (v_u_21[v_u_187] == nil and (v190:IsA("Model") or v190:IsA("BasePart"))) then
                v_u_57(v_u_187, v190)
            end
        end)
    end
    v_u_10.Reserve("GrenadeExplosion", 4)
    v_u_10.Reserve("FragExplosion", 2)
    v_u_10.Reserve("MolotovBurst", 2)
    v_u_5.Prewarm("Fire", 3)
    v_u_8.GrenadeFired.OnClientEvent:Connect(function(p191, p192, p193, p194, p195)
        -- upvalues: (ref) v_u_13, (ref) v_u_1, (ref) v_u_20, (ref) v_u_22, (ref) v_u_148, (ref) v_u_10, (ref) v_u_11
        local v196 = v_u_13[p195]
        if v196 == nil then
            return
        else
            local v197 = v_u_1:GetPlayerByUserId(p191)
            if p195 == 1 and (v197 and v197 ~= v_u_1.LocalPlayer) then
                v_u_20.OtherFired:Fire(v197, "GrenadeLauncher")
            end
            local v198 = ("%*:%*:%*"):format(p191, p192, p195)
            local v199 = v_u_22[v198]
            if not (v199 and v199.Local) then
                v_u_148(v198, p195, p193, p194 * v196.Speed, nil, false)
                if p195 == 1 then
                    local v200 = p193 + p194 * 2.5
                    v_u_10.Play("Muzzle", CFrame.lookAt(v200, v200 + p194))
                    v_u_11.Play("GL.Fire", p193)
                end
            end
        end
    end)
    v_u_8.GrenadeBounce.OnClientEvent:Connect(v_u_164)
    v_u_8.GrenadeExploded.OnClientEvent:Connect(function(p201, p202, p203, p204)
        -- upvalues: (ref) v_u_22, (ref) v_u_67, (ref) v_u_167, (ref) v_u_11, (ref) v_u_169, (ref) v_u_171
        local v205 = ("%*:%*:%*"):format(p201, p202, p204)
        local v206 = v_u_22[v205]
        if v206 then
            v_u_67(v206)
            v_u_22[v205] = nil
        end
        if p203.Y > -1000 then
            if p204 == 3 then
                v_u_167(p203)
                return
            end
            if p204 == 4 then
                v_u_11.Play(v_u_11.Has("Cluster.Burst") and "Cluster.Burst" or "Grenade.Bounce", p203)
                return
            end
            if p204 == 2 then
                v_u_169(p203)
                return
            end
            v_u_171(p203)
        end
    end)
    v_u_3.RenderStepped:Connect(v_u_185)
end
function v19.FireLocal(p207, p208, p209, p210) -- name: FireLocal
    -- upvalues: (copy) v_u_148, (copy) v_u_1, (copy) v_u_12, (copy) v_u_11
    v_u_148(("%*:%*:%*"):format(v_u_1.LocalPlayer.UserId, p207, 1), 1, p208, p209 * v_u_12.Speed, p210, true)
    v_u_11.Play("GL.Fire")
end
function v19.ThrowLocal(p211, p212, p213, p214, p215) -- name: ThrowLocal
    -- upvalues: (copy) v_u_13, (copy) v_u_148, (copy) v_u_1
    local v216 = v_u_13[p211]
    if v216 then
        v_u_148(("%*:%*:%*"):format(v_u_1.LocalPlayer.UserId, p212, p211), p211, p213, p214 * v216.Speed, p215, true)
    end
end
return v19
